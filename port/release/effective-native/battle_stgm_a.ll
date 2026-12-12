; ModuleID = '/tmp/bt3/src/battle/stgm_a.c'
source_filename = "/tmp/bt3/src/battle/stgm_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.TdState = type { i32, i32, i32, i32, [64 x %struct.TdScar] }
%struct.TdScar = type { float, float, float, float, float, float, float, float, float, i32, i32, i32 }
%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.GcGroundProfile = type { i32, i32, i32, i32, [3 x i32] }
%struct.Vec4 = type { float, float, float, float }
%struct.StgMFrustum = type { [208 x i8] }
%struct.StgMPart = type { i16, i16, i32, i32, float, float, float, float, i32 }
%struct.StgMMat = type { i16, i16, i32, i32, i16, i16 }
%struct.StgMMesh = type { i16, i8, i8, i8, [3 x i8], i32, i32 }
%struct.StgMObj = type { i32, [8 x i8], [6 x i32], i32, i32, i32, i32, [28 x i8] }
%struct.TexEntry = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [8 x i8], i64, i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.StgMGroup = type { i16, i16, i32 }

@gStgAnimTable = external local_unnamed_addr global i32, align 4
@gBtlStage = external local_unnamed_addr global i32, align 4
@sLiquidActive = internal unnamed_addr global i32 0, align 4, !dbg !0
@sLiquidLavaTexture = internal unnamed_addr global i32 0, align 4, !dbg !74
@sTdVisibility = internal global %struct.TdState zeroinitializer, align 4, !dbg !81
@sTdVisible = internal global [8192 x i8] zeroinitializer, align 16, !dbg !76
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@__const.StgModel_SetBlendEnv.pkt = private unnamed_addr constant [20 x i32] [i32 268435460, i32 0, i32 268435456, i32 1342177284, i32 32771, i32 268435456, i32 14, i32 0, i32 822083808, i32 1, i32 78, i32 0, i32 344064, i32 0, i32 71, i32 0, i32 1, i32 0, i32 74, i32 0], align 16
@__const.StgModel_SetTestOpaque.pkt = private unnamed_addr constant [12 x i32] [i32 268435458, i32 0, i32 268435456, i32 1342177282, i32 32769, i32 268435456, i32 14, i32 0, i32 329723, i32 0, i32 71, i32 0], align 16
@__const.StgModel_SetTestDebris.pkt = private unnamed_addr constant [12 x i32] [i32 268435458, i32 0, i32 268435456, i32 1342177282, i32 32769, i32 268435456, i32 14, i32 0, i32 333833, i32 0, i32 71, i32 0], align 16
@__const.StgModel_SetTestDefault.pkt = private unnamed_addr constant [12 x i32] [i32 268435458, i32 0, i32 268435456, i32 1342177282, i32 32769, i32 268435456, i32 14, i32 0, i32 327707, i32 0, i32 71, i32 0], align 16
@sGcProfileTex = internal unnamed_addr global i32 0, align 4, !dbg !110
@sGcProfileStage = internal unnamed_addr global i32 -1, align 4, !dbg !229
@sGcProfileCount = internal unnamed_addr global i32 0, align 4, !dbg !144
@sGcProfile = internal unnamed_addr global i32 0, align 4, !dbg !146
@sTdEligible = internal global [8192 x i8] zeroinitializer, align 16, !dbg !227
@sGcGroundProfiles = internal constant [81 x %struct.GcGroundProfile] [%struct.GcGroundProfile { i32 0, i32 25, i32 1, i32 -806500501, [3 x i32] [i32 8, i32 7, i32 13] }, %struct.GcGroundProfile { i32 0, i32 25, i32 1, i32 1189838752, [3 x i32] [i32 8, i32 7, i32 13] }, %struct.GcGroundProfile { i32 1, i32 28, i32 3, i32 -1247521320, [3 x i32] [i32 4, i32 3, i32 3] }, %struct.GcGroundProfile { i32 1, i32 28, i32 3, i32 807384033, [3 x i32] [i32 4, i32 3, i32 3] }, %struct.GcGroundProfile { i32 2, i32 41, i32 7, i32 825151410, [3 x i32] [i32 18, i32 10, i32 14] }, %struct.GcGroundProfile { i32 2, i32 39, i32 7, i32 736734091, [3 x i32] [i32 18, i32 10, i32 14] }, %struct.GcGroundProfile { i32 3, i32 25, i32 6, i32 -230249363, [3 x i32] [i32 11, i32 2, i32 1] }, %struct.GcGroundProfile { i32 3, i32 22, i32 6, i32 725492075, [3 x i32] [i32 9, i32 10, i32 3] }, %struct.GcGroundProfile { i32 4, i32 106, i32 2, i32 -1511411427, [3 x i32] [i32 37, i32 37, i32 37] }, %struct.GcGroundProfile { i32 4, i32 103, i32 2, i32 1281914865, [3 x i32] [i32 33, i32 33, i32 33] }, %struct.GcGroundProfile { i32 5, i32 70, i32 2, i32 -162672936, [3 x i32] [i32 10, i32 10, i32 10] }, %struct.GcGroundProfile { i32 5, i32 70, i32 2, i32 405549742, [3 x i32] [i32 10, i32 10, i32 10] }, %struct.GcGroundProfile { i32 6, i32 53, i32 1, i32 -1401286518, [3 x i32] [i32 17, i32 12, i32 16] }, %struct.GcGroundProfile { i32 6, i32 53, i32 1, i32 -1480334516, [3 x i32] [i32 17, i32 12, i32 16] }, %struct.GcGroundProfile { i32 7, i32 34, i32 1, i32 2147105300, [3 x i32] [i32 14, i32 8, i32 17] }, %struct.GcGroundProfile { i32 7, i32 32, i32 1, i32 924284442, [3 x i32] [i32 14, i32 8, i32 17] }, %struct.GcGroundProfile { i32 8, i32 110, i32 2, i32 1830456675, [3 x i32] [i32 1, i32 4, i32 4] }, %struct.GcGroundProfile { i32 8, i32 110, i32 2, i32 296312935, [3 x i32] [i32 1, i32 4, i32 4] }, %struct.GcGroundProfile { i32 9, i32 61, i32 2, i32 1056707120, [3 x i32] [i32 0, i32 33, i32 32] }, %struct.GcGroundProfile { i32 9, i32 61, i32 2, i32 314386955, [3 x i32] [i32 0, i32 33, i32 32] }, %struct.GcGroundProfile { i32 10, i32 54, i32 1, i32 1070197897, [3 x i32] [i32 21, i32 18, i32 4] }, %struct.GcGroundProfile { i32 10, i32 52, i32 1, i32 1349690492, [3 x i32] [i32 21, i32 18, i32 4] }, %struct.GcGroundProfile { i32 11, i32 33, i32 1, i32 673881958, [3 x i32] [i32 2, i32 1, i32 5] }, %struct.GcGroundProfile { i32 11, i32 33, i32 1, i32 -1606183908, [3 x i32] [i32 5, i32 2, i32 32] }, %struct.GcGroundProfile { i32 12, i32 78, i32 1, i32 859488025, [3 x i32] [i32 2, i32 38, i32 30] }, %struct.GcGroundProfile { i32 12, i32 77, i32 1, i32 -1789103162, [3 x i32] [i32 15, i32 16, i32 7] }, %struct.GcGroundProfile { i32 13, i32 32, i32 7, i32 1839195813, [3 x i32] [i32 19, i32 15, i32 10] }, %struct.GcGroundProfile { i32 13, i32 32, i32 7, i32 789744004, [3 x i32] [i32 11, i32 10, i32 2] }, %struct.GcGroundProfile { i32 14, i32 25, i32 4, i32 -1401939486, [3 x i32] [i32 10, i32 2, i32 2] }, %struct.GcGroundProfile { i32 14, i32 21, i32 4, i32 -1140674044, [3 x i32] [i32 2, i32 1, i32 1] }, %struct.GcGroundProfile { i32 15, i32 18, i32 2, i32 -2144980881, [3 x i32] [i32 11, i32 13, i32 3] }, %struct.GcGroundProfile { i32 15, i32 18, i32 2, i32 -1234186760, [3 x i32] [i32 11, i32 13, i32 3] }, %struct.GcGroundProfile { i32 17, i32 82, i32 1, i32 -1702010598, [3 x i32] [i32 58, i32 56, i32 61] }, %struct.GcGroundProfile { i32 17, i32 82, i32 1, i32 -1613170923, [3 x i32] [i32 58, i32 56, i32 61] }, %struct.GcGroundProfile { i32 18, i32 28, i32 2, i32 707998397, [3 x i32] [i32 1, i32 5, i32 6] }, %struct.GcGroundProfile { i32 18, i32 28, i32 2, i32 -4940, [3 x i32] [i32 1, i32 5, i32 6] }, %struct.GcGroundProfile { i32 19, i32 55, i32 3, i32 1080424360, [3 x i32] [i32 3, i32 1, i32 1] }, %struct.GcGroundProfile { i32 19, i32 55, i32 3, i32 -759736985, [3 x i32] [i32 3, i32 1, i32 1] }, %struct.GcGroundProfile { i32 20, i32 51, i32 1, i32 515561768, [3 x i32] [i32 17, i32 18, i32 17] }, %struct.GcGroundProfile { i32 20, i32 51, i32 1, i32 472580314, [3 x i32] [i32 8, i32 23, i32 8] }, %struct.GcGroundProfile { i32 21, i32 61, i32 4, i32 -106290959, [3 x i32] [i32 8, i32 1, i32 1] }, %struct.GcGroundProfile { i32 21, i32 61, i32 4, i32 -1463406051, [3 x i32] [i32 8, i32 1, i32 1] }, %struct.GcGroundProfile { i32 22, i32 45, i32 1, i32 376037279, [3 x i32] [i32 20, i32 18, i32 23] }, %struct.GcGroundProfile { i32 22, i32 44, i32 1, i32 -964785765, [3 x i32] [i32 20, i32 18, i32 23] }, %struct.GcGroundProfile { i32 23, i32 25, i32 1, i32 1684491066, [3 x i32] [i32 16, i32 1, i32 18] }, %struct.GcGroundProfile { i32 23, i32 25, i32 1, i32 1450581890, [3 x i32] [i32 16, i32 1, i32 18] }, %struct.GcGroundProfile { i32 24, i32 29, i32 1, i32 -376135794, [3 x i32] [i32 15, i32 7, i32 16] }, %struct.GcGroundProfile { i32 24, i32 29, i32 1, i32 -655587572, [3 x i32] [i32 15, i32 7, i32 16] }, %struct.GcGroundProfile { i32 25, i32 27, i32 3, i32 -1799707664, [3 x i32] [i32 4, i32 3, i32 3] }, %struct.GcGroundProfile { i32 25, i32 27, i32 3, i32 469587011, [3 x i32] [i32 4, i32 3, i32 3] }, %struct.GcGroundProfile { i32 26, i32 28, i32 3, i32 -1852052999, [3 x i32] [i32 5, i32 4, i32 4] }, %struct.GcGroundProfile { i32 26, i32 28, i32 3, i32 -1378635053, [3 x i32] [i32 5, i32 4, i32 4] }, %struct.GcGroundProfile { i32 27, i32 104, i32 2, i32 -180378827, [3 x i32] [i32 29, i32 29, i32 29] }, %struct.GcGroundProfile { i32 27, i32 102, i32 2, i32 -1702199406, [3 x i32] [i32 33, i32 33, i32 33] }, %struct.GcGroundProfile { i32 28, i32 52, i32 1, i32 -508346534, [3 x i32] [i32 16, i32 8, i32 4] }, %struct.GcGroundProfile { i32 28, i32 52, i32 1, i32 632967647, [3 x i32] [i32 16, i32 8, i32 4] }, %struct.GcGroundProfile { i32 29, i32 61, i32 3, i32 838833106, [3 x i32] [i32 12, i32 13, i32 12] }, %struct.GcGroundProfile { i32 29, i32 61, i32 1, i32 -409992374, [3 x i32] [i32 3, i32 13, i32 3] }, %struct.GcGroundProfile { i32 30, i32 61, i32 1, i32 504539568, [3 x i32] [i32 3, i32 13, i32 3] }, %struct.GcGroundProfile { i32 30, i32 61, i32 1, i32 1707429952, [3 x i32] [i32 3, i32 13, i32 3] }, %struct.GcGroundProfile { i32 31, i32 54, i32 3, i32 515995834, [3 x i32] [i32 16, i32 18, i32 18] }, %struct.GcGroundProfile { i32 31, i32 54, i32 3, i32 1326438083, [3 x i32] [i32 16, i32 18, i32 18] }, %struct.GcGroundProfile { i32 32, i32 61, i32 3, i32 1558144441, [3 x i32] [i32 10, i32 12, i32 12] }, %struct.GcGroundProfile { i32 32, i32 59, i32 3, i32 -507096956, [3 x i32] [i32 7, i32 9, i32 9] }, %struct.GcGroundProfile { i32 33, i32 106, i32 3, i32 2070578337, [3 x i32] [i32 6, i32 2, i32 2] }, %struct.GcGroundProfile { i32 33, i32 54, i32 1, i32 433161844, [3 x i32] [i32 21, i32 18, i32 4] }, %struct.GcGroundProfile { i32 34, i32 31, i32 7, i32 1211582895, [3 x i32] [i32 18, i32 14, i32 18] }, %struct.GcGroundProfile { i32 34, i32 31, i32 7, i32 1066118609, [3 x i32] [i32 18, i32 14, i32 18] }, %struct.GcGroundProfile { i32 39, i32 16, i32 6, i32 700315941, [3 x i32] [i32 12, i32 12, i32 12] }, %struct.GcGroundProfile { i32 40, i32 36, i32 2, i32 -442733489, [3 x i32] [i32 1, i32 1, i32 1] }, %struct.GcGroundProfile { i32 -3, i32 22, i32 1, i32 -1758092578, [3 x i32] [i32 18, i32 18, i32 18] }, %struct.GcGroundProfile { i32 -5, i32 120, i32 2, i32 1926113697, [3 x i32] [i32 119, i32 119, i32 119] }, %struct.GcGroundProfile { i32 -4, i32 19, i32 6, i32 -1336251263, [3 x i32] [i32 16, i32 16, i32 16] }, %struct.GcGroundProfile { i32 42, i32 26, i32 1, i32 -1496659099, [3 x i32] [i32 2, i32 1, i32 2] }, %struct.GcGroundProfile { i32 42, i32 27, i32 1, i32 647575584, [3 x i32] [i32 2, i32 1, i32 2] }, %struct.GcGroundProfile { i32 43, i32 45, i32 2, i32 -1851266058, [3 x i32] [i32 11, i32 9, i32 9] }, %struct.GcGroundProfile { i32 44, i32 240, i32 8, i32 1654077481, [3 x i32] zeroinitializer }, %struct.GcGroundProfile { i32 44, i32 239, i32 8, i32 1741849910, [3 x i32] zeroinitializer }, %struct.GcGroundProfile { i32 -2, i32 24, i32 2, i32 158376738, [3 x i32] [i32 0, i32 0, i32 2] }, %struct.GcGroundProfile { i32 -1, i32 46, i32 2, i32 1873825565, [3 x i32] [i32 2, i32 2, i32 7] }, %struct.GcGroundProfile { i32 -1, i32 46, i32 2, i32 -785765850, [3 x i32] [i32 2, i32 2, i32 7] }], align 16, !dbg !237
@.str = private unnamed_addr constant [57 x i8] c"profile(stage,count,signature,materialMinus1Unsupported)\00", align 1, !dbg !231

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_DrawAnims() local_unnamed_addr #0 !dbg !250 {
  %1 = alloca [40 x i32], align 16, !DIAssignID !320
  %2 = alloca [16 x float], align 16, !DIAssignID !321
    #dbg_assign(i1 poison, !254, !DIExpression(), !321, ptr %2, !DIExpression(), !322)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !323
    #dbg_assign(i1 poison, !255, !DIExpression(), !323, ptr %3, !DIExpression(), !322)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !324
    #dbg_assign(i1 poison, !264, !DIExpression(), !324, ptr %4, !DIExpression(), !322)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !325
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !326
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !327
  %5 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !328
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !330
  br i1 %6, label %152, label %7, !dbg !331

7:                                                ; preds = %0
  %8 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !332
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !334
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !334
  %11 = and i32 %10, 1, !dbg !335
  %12 = icmp eq i32 %11, 0, !dbg !336
  br i1 %12, label %13, label %152, !dbg !337

13:                                               ; preds = %7
  %14 = tail call ptr @Vu1Pkt_LoadProg8() #6, !dbg !338
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !339
    #dbg_value(ptr addrspace(271) %15, !270, !DIExpression(), !322)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 176, !dbg !340
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !341
  tail call void @Vu0Screen_StoreMtx(ptr noundef %17) #6, !dbg !342
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 240, !dbg !343
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !344
  tail call void @Vu0Clip_StoreMtx(ptr noundef %19) #6, !dbg !345
    #dbg_assign(i1 poison, !346, !DIExpression(), !320, ptr %1, !DIExpression(), !352)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !354
  store i32 268435465, ptr %1, align 16, !dbg !355, !DIAssignID !356
    #dbg_assign(i32 268435465, !346, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !356, ptr %1, !DIExpression(), !352)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !357
  store i32 0, ptr %20, align 4, !dbg !355, !DIAssignID !358
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !358, ptr %20, !DIExpression(), !352)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !357
  store i32 268435456, ptr %21, align 8, !dbg !355, !DIAssignID !359
    #dbg_assign(i32 268435456, !346, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !359, ptr %21, !DIExpression(), !352)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !357
  store i32 1342177289, ptr %22, align 4, !dbg !355, !DIAssignID !360
    #dbg_assign(i32 1342177289, !346, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !360, ptr %22, !DIExpression(), !352)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !357
  store i32 32776, ptr %23, align 16, !dbg !355, !DIAssignID !361
    #dbg_assign(i32 32776, !346, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !361, ptr %23, !DIExpression(), !352)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !357
  store i32 268435456, ptr %24, align 4, !dbg !355, !DIAssignID !362
    #dbg_assign(i32 268435456, !346, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !362, ptr %24, !DIExpression(), !352)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !357
  store i32 14, ptr %25, align 8, !dbg !355, !DIAssignID !363
    #dbg_assign(i32 14, !346, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !363, ptr %25, !DIExpression(), !352)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !357
  store i32 0, ptr %26, align 4, !dbg !355, !DIAssignID !364
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !364, ptr %26, !DIExpression(), !352)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !357
  %28 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !365
  %29 = and i32 %28, 1, !dbg !366
  %30 = icmp eq i32 %29, 0, !dbg !367
  %31 = select i1 %30, i32 524400, i32 524288, !dbg !368
  store i32 %31, ptr %27, align 16, !dbg !355, !DIAssignID !369
    #dbg_assign(i32 %31, !346, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !369, ptr %27, !DIExpression(), !352)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !357
  store i32 0, ptr %32, align 4, !dbg !355, !DIAssignID !370
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !370, ptr %32, !DIExpression(), !352)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !357
  store i32 76, ptr %33, align 8, !dbg !355, !DIAssignID !371
    #dbg_assign(i32 76, !346, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !371, ptr %33, !DIExpression(), !352)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !357
  store i32 0, ptr %34, align 4, !dbg !355, !DIAssignID !372
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !372, ptr %34, !DIExpression(), !352)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !357
  store i32 822083808, ptr %35, align 16, !dbg !355, !DIAssignID !373
    #dbg_assign(i32 822083808, !346, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !373, ptr %35, !DIExpression(), !352)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !357
  store i32 0, ptr %36, align 4, !dbg !355, !DIAssignID !374
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !374, ptr %36, !DIExpression(), !352)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !357
  store i32 78, ptr %37, align 8, !dbg !355, !DIAssignID !375
    #dbg_assign(i32 78, !346, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !375, ptr %37, !DIExpression(), !352)
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !357
  store i32 0, ptr %38, align 4, !dbg !355, !DIAssignID !376
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !376, ptr %38, !DIExpression(), !352)
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !357
  store i32 68, ptr %39, align 16, !dbg !355, !DIAssignID !377
    #dbg_assign(i32 68, !346, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !377, ptr %39, !DIExpression(), !352)
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !357
  store i32 0, ptr %40, align 4, !dbg !355, !DIAssignID !378
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !378, ptr %40, !DIExpression(), !352)
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !357
  store i32 66, ptr %41, align 8, !dbg !355, !DIAssignID !379
    #dbg_assign(i32 66, !346, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !379, ptr %41, !DIExpression(), !352)
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !357
  store i32 0, ptr %42, align 4, !dbg !355, !DIAssignID !380
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !380, ptr %42, !DIExpression(), !352)
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !357
  store i32 329723, ptr %43, align 16, !dbg !355, !DIAssignID !381
    #dbg_assign(i32 329723, !346, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !381, ptr %43, !DIExpression(), !352)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !357
  store i32 0, ptr %44, align 4, !dbg !355, !DIAssignID !382
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !382, ptr %44, !DIExpression(), !352)
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !357
  store i32 71, ptr %45, align 8, !dbg !355, !DIAssignID !383
    #dbg_assign(i32 71, !346, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !383, ptr %45, !DIExpression(), !352)
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !357
  store i32 0, ptr %46, align 4, !dbg !355, !DIAssignID !384
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !384, ptr %46, !DIExpression(), !352)
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !357
  store i32 96, ptr %47, align 16, !dbg !355, !DIAssignID !385
    #dbg_assign(i32 96, !346, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !385, ptr %47, !DIExpression(), !352)
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !357
  store i32 0, ptr %48, align 4, !dbg !355, !DIAssignID !386
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !386, ptr %48, !DIExpression(), !352)
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !357
  store i32 20, ptr %49, align 8, !dbg !355, !DIAssignID !387
    #dbg_assign(i32 20, !346, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !387, ptr %49, !DIExpression(), !352)
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !357
  store i32 0, ptr %50, align 4, !dbg !355, !DIAssignID !388
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !388, ptr %50, !DIExpression(), !352)
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !357
  store i32 0, ptr %51, align 16, !dbg !355, !DIAssignID !389
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !389, ptr %51, !DIExpression(), !352)
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !357
  store i32 0, ptr %52, align 4, !dbg !355, !DIAssignID !390
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !390, ptr %52, !DIExpression(), !352)
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !357
  store i32 74, ptr %53, align 8, !dbg !355, !DIAssignID !391
    #dbg_assign(i32 74, !346, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !391, ptr %53, !DIExpression(), !352)
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !357
  store i32 0, ptr %54, align 4, !dbg !355, !DIAssignID !392
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !392, ptr %54, !DIExpression(), !352)
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !357
  store i32 0, ptr %55, align 16, !dbg !355, !DIAssignID !393
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !393, ptr %55, !DIExpression(), !352)
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !357
  store i32 0, ptr %56, align 4, !dbg !355, !DIAssignID !394
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !394, ptr %56, !DIExpression(), !352)
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !357
  store i32 8, ptr %57, align 8, !dbg !355, !DIAssignID !395
    #dbg_assign(i32 8, !346, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !395, ptr %57, !DIExpression(), !352)
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !357
  store i32 0, ptr %58, align 4, !dbg !355, !DIAssignID !396
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !396, ptr %58, !DIExpression(), !352)
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !357
  store i32 1, ptr %59, align 16, !dbg !355, !DIAssignID !397
    #dbg_assign(i32 1, !346, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !397, ptr %59, !DIExpression(), !352)
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !357
  store i32 0, ptr %60, align 4, !dbg !355, !DIAssignID !398
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !398, ptr %60, !DIExpression(), !352)
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !357
  store i32 70, ptr %61, align 8, !dbg !355, !DIAssignID !399
    #dbg_assign(i32 70, !346, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !399, ptr %61, !DIExpression(), !352)
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !357
  store i32 0, ptr %62, align 4, !dbg !355, !DIAssignID !400
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !400, ptr %62, !DIExpression(), !352)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 160) #6, !dbg !401
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !402
  %63 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !403
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !403
  %65 = call i32 @StgOfsTable_GetCount(ptr noundef %64) #6, !dbg !404
    #dbg_value(i32 %65, !265, !DIExpression(), !322)
    #dbg_value(ptr addrspace(271) poison, !271, !DIExpression(), !322)
    #dbg_value(i32 1, !268, !DIExpression(), !322)
    #dbg_value(i32 0, !266, !DIExpression(), !322)
  %66 = icmp sgt i32 %65, 0, !dbg !405
  br i1 %66, label %67, label %152, !dbg !407

67:                                               ; preds = %13
  %68 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !408
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 4, !dbg !409
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !410
    #dbg_value(ptr addrspace(271) %70, !271, !DIExpression(), !322)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 12
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %75 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %76 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %77 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %78 = getelementptr inbounds nuw i8, ptr %3, i64 12
  br label %79, !dbg !407

79:                                               ; preds = %67, %148
  %80 = phi i32 [ 0, %67 ], [ %149, %148 ]
  %81 = phi i32 [ 1, %67 ], [ %150, %148 ]
    #dbg_value(i32 %80, !266, !DIExpression(), !322)
    #dbg_value(i32 %81, !268, !DIExpression(), !322)
    #dbg_value(i32 0, !269, !DIExpression(), !322)
  %82 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !411
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !411
  %84 = call ptr @StgOfsTable_Get(ptr noundef %83, i32 noundef %80) #6, !dbg !413
    #dbg_value(ptr addrspace(271) poison, !296, !DIExpression(), !322)
  %85 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !414
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !414
  %87 = add nuw nsw i32 %80, 1, !dbg !415
  %88 = call ptr @StgOfsTable_Get(ptr noundef %86, i32 noundef %87) #6, !dbg !416
  %89 = addrspacecast ptr %88 to ptr addrspace(271), !dbg !417
    #dbg_value(ptr addrspace(271) %89, !297, !DIExpression(), !322)
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !418
    #dbg_value(!DIArgList(ptr addrspace(271) %89, i32 %90), !299, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 18446744073709551612, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !322)
  %91 = load ptr addrspace(271), ptr @gStgAnimTable, align 4, !dbg !419
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !419
  %93 = add nuw nsw i32 %80, 2, !dbg !420
  %94 = call ptr @StgOfsTable_Get(ptr noundef %92, i32 noundef %93) #6, !dbg !421
    #dbg_value(ptr addrspace(271) poison, !300, !DIExpression(), !322)
    #dbg_value(i32 0, !267, !DIExpression(), !322)
    #dbg_value(ptr addrspace(271) poison, !295, !DIExpression(), !322)
  %95 = load i32, ptr addrspace(271) %72, align 4, !dbg !422
  %96 = icmp sgt i32 %95, 0, !dbg !424
  br i1 %96, label %97, label %148, !dbg !425

97:                                               ; preds = %79
  %98 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !426
    #dbg_value(ptr addrspace(271) %98, !295, !DIExpression(), !322)
  %99 = and i32 %90, -4, !dbg !427
    #dbg_value(!DIArgList(ptr addrspace(271) %89, i32 %99), !299, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !322)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 %99, !dbg !428
    #dbg_value(ptr addrspace(271) %100, !299, !DIExpression(), !322)
  %101 = addrspacecast ptr addrspace(271) %100 to ptr
  br label %102, !dbg !425

102:                                              ; preds = %97, %142
  %103 = phi i32 [ 0, %97 ], [ %145, %142 ]
  %104 = phi i32 [ 0, %97 ], [ %143, %142 ]
  %105 = phi ptr addrspace(271) [ %98, %97 ], [ %144, %142 ]
    #dbg_value(i32 %103, !267, !DIExpression(), !322)
    #dbg_value(i32 %104, !269, !DIExpression(), !322)
    #dbg_value(ptr addrspace(271) %105, !295, !DIExpression(), !322)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 8, !dbg !429
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !429
  %108 = icmp eq i32 %107, %81, !dbg !432
  br i1 %108, label %109, label %142, !dbg !433

109:                                              ; preds = %102
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 4, !dbg !434
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !434
  %112 = and i32 %111, 1073741824, !dbg !436
  %113 = icmp eq i32 %112, 0, !dbg !437
  br i1 %113, label %114, label %117, !dbg !438

114:                                              ; preds = %109
  %115 = call i32 @BtlStage_IsObjBroken(i32 noundef %103) #6, !dbg !439
  %116 = icmp eq i32 %115, 0, !dbg !440
  br i1 %116, label %117, label %142, !dbg !441

117:                                              ; preds = %114, %109
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 48, !dbg !442
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !443
  %120 = fmul float %119, 0x400921FB40000000, !dbg !444
  %121 = fdiv float %120, 1.800000e+02, !dbg !445
  store float %121, ptr %4, align 4, !dbg !446, !DIAssignID !447
    #dbg_assign(float %121, !264, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !447, ptr %4, !DIExpression(), !322)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 52, !dbg !448
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !448
  %124 = fmul float %123, 0x400921FB40000000, !dbg !449
  %125 = fdiv float %124, 1.800000e+02, !dbg !450
  store float %125, ptr %73, align 4, !dbg !451, !DIAssignID !452
    #dbg_assign(float %125, !264, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !452, ptr %73, !DIExpression(), !322)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 56, !dbg !453
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !453
  %128 = fmul float %127, 0x400921FB40000000, !dbg !454
  %129 = fdiv float %128, 1.800000e+02, !dbg !455
  store float %129, ptr %74, align 4, !dbg !456, !DIAssignID !457
    #dbg_assign(float %129, !264, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !457, ptr %74, !DIExpression(), !322)
  store float 1.000000e+00, ptr %75, align 4, !dbg !458, !DIAssignID !459
    #dbg_assign(float 1.000000e+00, !264, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !459, ptr %75, !DIExpression(), !322)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 32, !dbg !460
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !461
  store float %131, ptr %3, align 4, !dbg !462, !DIAssignID !463
    #dbg_assign(float %131, !255, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !463, ptr %3, !DIExpression(), !322)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 36, !dbg !464
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !465
  store float %133, ptr %76, align 4, !dbg !466, !DIAssignID !467
    #dbg_assign(float %133, !255, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !467, ptr %76, !DIExpression(), !322)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 40, !dbg !468
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !469
  store float %135, ptr %77, align 4, !dbg !470, !DIAssignID !471
    #dbg_assign(float %135, !255, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !471, ptr %77, !DIExpression(), !322)
  store float 1.000000e+00, ptr %78, align 4, !dbg !472, !DIAssignID !473
    #dbg_assign(float 1.000000e+00, !255, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !473, ptr %78, !DIExpression(), !322)
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 44, !dbg !474
  store float 1.000000e+00, ptr addrspace(271) %136, align 4, !dbg !475
  call void @Vu0Cur_LoadIdentity() #6, !dbg !476
  call void @Vu0Cur_RotateZXY(ptr noundef nonnull %4) #6, !dbg !477
  call void @Vu0Cur_Translate(ptr noundef nonnull %3) #6, !dbg !478
  call void @Vu0Cur_StoreMtx(ptr noundef nonnull %2) #6, !dbg !479
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 28, !dbg !480
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !480
  call void @Vu1Node_Animate(ptr noundef %101, ptr noundef %94, ptr noundef nonnull %2, float noundef %138) #6, !dbg !481
    #dbg_value(ptr addrspace(271) %105, !295, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !322)
  %139 = icmp eq i32 %104, 0, !dbg !482
  br i1 %139, label %140, label %141, !dbg !484

140:                                              ; preds = %117
  call void @TexFile_UploadPacked(ptr noundef %84, i32 noundef 13440, i32 noundef 14080) #6, !dbg !485
    #dbg_value(i32 1, !269, !DIExpression(), !322)
  br label %141, !dbg !487

141:                                              ; preds = %140, %117
    #dbg_value(i32 1, !269, !DIExpression(), !322)
  call void @Vu1Node_Draw(ptr noundef %101) #6, !dbg !488
  br label %142, !dbg !489

142:                                              ; preds = %114, %102, %141
  %143 = phi i32 [ %104, %102 ], [ 1, %141 ], [ %104, %114 ], !dbg !490
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 64, !dbg !491
    #dbg_value(i32 %143, !269, !DIExpression(), !322)
    #dbg_value(ptr addrspace(271) %144, !295, !DIExpression(), !322)
  %145 = add nuw nsw i32 %103, 1, !dbg !492
    #dbg_value(i32 %145, !267, !DIExpression(), !322)
  %146 = load i32, ptr addrspace(271) %72, align 4, !dbg !422
  %147 = icmp slt i32 %145, %146, !dbg !493
  br i1 %147, label %102, label %148, !dbg !494, !llvm.loop !495

148:                                              ; preds = %142, %79
  %149 = add nuw nsw i32 %80, 3, !dbg !498
    #dbg_value(i32 %149, !266, !DIExpression(), !322)
  %150 = add nuw nsw i32 %81, 1, !dbg !499
    #dbg_value(i32 %150, !268, !DIExpression(), !322)
  %151 = icmp slt i32 %149, %65, !dbg !500
  br i1 %151, label %79, label %152, !dbg !501, !llvm.loop !502

152:                                              ; preds = %148, %13, %7, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !505
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !505
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !505
  ret void, !dbg !506
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !507 dso_local ptr @Vu1Pkt_LoadProg8() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !511 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !515 dso_local void @Vu0Clip_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_SetAnimDrawEnv() local_unnamed_addr #0 !dbg !347 {
  %1 = alloca [40 x i32], align 16, !DIAssignID !516
    #dbg_assign(i1 poison, !346, !DIExpression(), !516, ptr %1, !DIExpression(), !517)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !518
  store i32 268435465, ptr %1, align 16, !dbg !519, !DIAssignID !520
    #dbg_assign(i32 268435465, !346, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !520, ptr %1, !DIExpression(), !517)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !521
  store i32 0, ptr %2, align 4, !dbg !519, !DIAssignID !522
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !522, ptr %2, !DIExpression(), !517)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !521
  store i32 268435456, ptr %3, align 8, !dbg !519, !DIAssignID !523
    #dbg_assign(i32 268435456, !346, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !523, ptr %3, !DIExpression(), !517)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !521
  store i32 1342177289, ptr %4, align 4, !dbg !519, !DIAssignID !524
    #dbg_assign(i32 1342177289, !346, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !524, ptr %4, !DIExpression(), !517)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !521
  store i32 32776, ptr %5, align 16, !dbg !519, !DIAssignID !525
    #dbg_assign(i32 32776, !346, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !525, ptr %5, !DIExpression(), !517)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !521
  store i32 268435456, ptr %6, align 4, !dbg !519, !DIAssignID !526
    #dbg_assign(i32 268435456, !346, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !526, ptr %6, !DIExpression(), !517)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !521
  store i32 14, ptr %7, align 8, !dbg !519, !DIAssignID !527
    #dbg_assign(i32 14, !346, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !527, ptr %7, !DIExpression(), !517)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !521
  store i32 0, ptr %8, align 4, !dbg !519, !DIAssignID !528
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !528, ptr %8, !DIExpression(), !517)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !521
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !529
  %11 = and i32 %10, 1, !dbg !530
  %12 = icmp eq i32 %11, 0, !dbg !531
  %13 = select i1 %12, i32 524400, i32 524288, !dbg !532
  store i32 %13, ptr %9, align 16, !dbg !519, !DIAssignID !533
    #dbg_assign(i32 %13, !346, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !533, ptr %9, !DIExpression(), !517)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !521
  store i32 0, ptr %14, align 4, !dbg !519, !DIAssignID !534
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !534, ptr %14, !DIExpression(), !517)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !521
  store i32 76, ptr %15, align 8, !dbg !519, !DIAssignID !535
    #dbg_assign(i32 76, !346, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !535, ptr %15, !DIExpression(), !517)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !521
  store i32 0, ptr %16, align 4, !dbg !519, !DIAssignID !536
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !536, ptr %16, !DIExpression(), !517)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !521
  store i32 822083808, ptr %17, align 16, !dbg !519, !DIAssignID !537
    #dbg_assign(i32 822083808, !346, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !537, ptr %17, !DIExpression(), !517)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !521
  store i32 0, ptr %18, align 4, !dbg !519, !DIAssignID !538
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !538, ptr %18, !DIExpression(), !517)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !521
  store i32 78, ptr %19, align 8, !dbg !519, !DIAssignID !539
    #dbg_assign(i32 78, !346, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !539, ptr %19, !DIExpression(), !517)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !521
  store i32 0, ptr %20, align 4, !dbg !519, !DIAssignID !540
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !540, ptr %20, !DIExpression(), !517)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !521
  store i32 68, ptr %21, align 16, !dbg !519, !DIAssignID !541
    #dbg_assign(i32 68, !346, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !541, ptr %21, !DIExpression(), !517)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !521
  store i32 0, ptr %22, align 4, !dbg !519, !DIAssignID !542
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !542, ptr %22, !DIExpression(), !517)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !521
  store i32 66, ptr %23, align 8, !dbg !519, !DIAssignID !543
    #dbg_assign(i32 66, !346, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !543, ptr %23, !DIExpression(), !517)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !521
  store i32 0, ptr %24, align 4, !dbg !519, !DIAssignID !544
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !544, ptr %24, !DIExpression(), !517)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !521
  store i32 329723, ptr %25, align 16, !dbg !519, !DIAssignID !545
    #dbg_assign(i32 329723, !346, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !545, ptr %25, !DIExpression(), !517)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !521
  store i32 0, ptr %26, align 4, !dbg !519, !DIAssignID !546
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !546, ptr %26, !DIExpression(), !517)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !521
  store i32 71, ptr %27, align 8, !dbg !519, !DIAssignID !547
    #dbg_assign(i32 71, !346, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !547, ptr %27, !DIExpression(), !517)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !521
  store i32 0, ptr %28, align 4, !dbg !519, !DIAssignID !548
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !548, ptr %28, !DIExpression(), !517)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !521
  store i32 96, ptr %29, align 16, !dbg !519, !DIAssignID !549
    #dbg_assign(i32 96, !346, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !549, ptr %29, !DIExpression(), !517)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !521
  store i32 0, ptr %30, align 4, !dbg !519, !DIAssignID !550
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !550, ptr %30, !DIExpression(), !517)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !521
  store i32 20, ptr %31, align 8, !dbg !519, !DIAssignID !551
    #dbg_assign(i32 20, !346, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !551, ptr %31, !DIExpression(), !517)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !521
  store i32 0, ptr %32, align 4, !dbg !519, !DIAssignID !552
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !552, ptr %32, !DIExpression(), !517)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !521
  store i32 0, ptr %33, align 16, !dbg !519, !DIAssignID !553
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !553, ptr %33, !DIExpression(), !517)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !521
  store i32 0, ptr %34, align 4, !dbg !519, !DIAssignID !554
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !554, ptr %34, !DIExpression(), !517)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !521
  store i32 74, ptr %35, align 8, !dbg !519, !DIAssignID !555
    #dbg_assign(i32 74, !346, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !555, ptr %35, !DIExpression(), !517)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !521
  store i32 0, ptr %36, align 4, !dbg !519, !DIAssignID !556
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !556, ptr %36, !DIExpression(), !517)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !521
  store i32 0, ptr %37, align 16, !dbg !519, !DIAssignID !557
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !557, ptr %37, !DIExpression(), !517)
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !521
  store i32 0, ptr %38, align 4, !dbg !519, !DIAssignID !558
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !558, ptr %38, !DIExpression(), !517)
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !521
  store i32 8, ptr %39, align 8, !dbg !519, !DIAssignID !559
    #dbg_assign(i32 8, !346, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !559, ptr %39, !DIExpression(), !517)
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !521
  store i32 0, ptr %40, align 4, !dbg !519, !DIAssignID !560
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !560, ptr %40, !DIExpression(), !517)
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !521
  store i32 1, ptr %41, align 16, !dbg !519, !DIAssignID !561
    #dbg_assign(i32 1, !346, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !561, ptr %41, !DIExpression(), !517)
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !521
  store i32 0, ptr %42, align 4, !dbg !519, !DIAssignID !562
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !562, ptr %42, !DIExpression(), !517)
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !521
  store i32 70, ptr %43, align 8, !dbg !519, !DIAssignID !563
    #dbg_assign(i32 70, !346, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !563, ptr %43, !DIExpression(), !517)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !521
  store i32 0, ptr %44, align 4, !dbg !519, !DIAssignID !564
    #dbg_assign(i32 0, !346, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !564, ptr %44, !DIExpression(), !517)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 160) #6, !dbg !565
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !566
  ret void, !dbg !567
}

; Function Attrs: noimplicitfloat
declare !dbg !568 dso_local i32 @StgOfsTable_GetCount(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !574 dso_local ptr @StgOfsTable_Get(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !577 dso_local i32 @BtlStage_IsObjBroken(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !580 dso_local void @Vu0Cur_LoadIdentity() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !581 dso_local void @Vu0Cur_RotateZXY(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !585 dso_local void @Vu0Cur_Translate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !586 dso_local void @Vu0Cur_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !587 dso_local void @Vu1Node_Animate(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !592 dso_local void @TexFile_UploadPacked(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !596 dso_local void @Vu1Node_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_CullCell(ptr noundef captures(none) initializes((36, 40)) %0, float noundef %1, i32 noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !599 {
  br label %5

5:                                                ; preds = %158, %4
  %6 = phi ptr [ %0, %4 ], [ %159, %158 ]
  %7 = phi i32 [ %2, %4 ], [ %27, %158 ]
    #dbg_value(ptr %6, !646, !DIExpression(), !660)
    #dbg_value(float %1, !647, !DIExpression(), !660)
    #dbg_value(i32 %7, !648, !DIExpression(), !660)
    #dbg_value(ptr %3, !649, !DIExpression(), !660)
  %8 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !661
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !662
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !663
    #dbg_value(ptr addrspace(271) %10, !650, !DIExpression(), !660)
    #dbg_value(float poison, !651, !DIExpression(), !660)
  %11 = icmp eq i32 %7, 1, !dbg !664
  br i1 %11, label %12, label %26, !dbg !666

12:                                               ; preds = %5
  %13 = fadd float %1, %1, !dbg !667
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 52, !dbg !668
  %15 = load i32, ptr %14, align 4, !dbg !668
  %16 = shl nuw i32 1, %15, !dbg !669
  %17 = sitofp i32 %16 to float, !dbg !670
  %18 = fdiv float %13, %17, !dbg !671
    #dbg_value(float %18, !651, !DIExpression(), !660)
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !672
  %20 = load float, ptr %19, align 4, !dbg !672
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 44, !dbg !674
  %22 = load float, ptr %21, align 4, !dbg !674
  %23 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !675
  %24 = load float, ptr %23, align 4, !dbg !675
  %25 = tail call i32 @StgFrustum_TestBox(ptr noundef %3, float noundef %20, float noundef %22, float noundef %24, float noundef %18) #6, !dbg !676
    #dbg_value(i32 %25, !648, !DIExpression(), !660)
  br label %26, !dbg !677

26:                                               ; preds = %12, %5
  %27 = phi i32 [ %25, %12 ], [ %7, %5 ]
    #dbg_value(i32 %27, !648, !DIExpression(), !660)
  %28 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !678
  store i32 %27, ptr %28, align 4, !dbg !679
  switch i32 %27, label %35 [
    i32 2, label %160
    i32 0, label %29
  ], !dbg !680

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr %6, i64 56
    #dbg_value(i32 0, !652, !DIExpression(), !660)
  %31 = load i32, ptr %30, align 4, !dbg !682
  %32 = icmp sgt i32 %31, 0, !dbg !684
  br i1 %32, label %33, label %112, !dbg !685

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr %6, i64 60
  br label %41, !dbg !685

35:                                               ; preds = %26
  %36 = getelementptr inbounds nuw i8, ptr %6, i64 56
    #dbg_value(i32 0, !652, !DIExpression(), !660)
  %37 = load i32, ptr %36, align 4, !dbg !686
  %38 = icmp sgt i32 %37, 0, !dbg !688
  br i1 %38, label %39, label %112, !dbg !689

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %6, i64 60
  br label %76, !dbg !689

41:                                               ; preds = %33, %72
  %42 = phi i32 [ %31, %33 ], [ %73, %72 ]
  %43 = phi i32 [ 0, %33 ], [ %74, %72 ]
    #dbg_value(i32 %43, !652, !DIExpression(), !660)
  %44 = load ptr addrspace(271), ptr %34, align 4, !dbg !690
  %45 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %44, i32 %43, !dbg !692
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !693
    #dbg_value(ptr addrspace(271) %46, !655, !DIExpression(), !694)
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !695
  br i1 %47, label %72, label %48, !dbg !697

48:                                               ; preds = %41
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 2, !dbg !698
  %50 = load i16, ptr addrspace(271) %49, align 2, !dbg !698
  %51 = and i16 %50, 1, !dbg !700
  %52 = icmp eq i16 %51, 0, !dbg !701
  br i1 %52, label %72, label %53, !dbg !702

53:                                               ; preds = %48
    #dbg_value(i32 0, !653, !DIExpression(), !660)
  %54 = load i16, ptr addrspace(271) %46, align 4, !dbg !703
  %55 = icmp eq i16 %54, 0, !dbg !705
  br i1 %55, label %72, label %56, !dbg !706

56:                                               ; preds = %53
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4
  br label %58, !dbg !706

58:                                               ; preds = %56, %58
  %59 = phi i32 [ 0, %56 ], [ %66, %58 ]
    #dbg_value(i32 %59, !653, !DIExpression(), !660)
  %60 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !707
  %61 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %60, i32 %59, !dbg !709
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !709
  %63 = load i16, ptr addrspace(271) %62, align 4, !dbg !710
  %64 = zext i16 %63 to i32, !dbg !711
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %64, !dbg !711
  store i8 1, ptr addrspace(271) %65, align 1, !dbg !712
  %66 = add nuw nsw i32 %59, 1, !dbg !713
    #dbg_value(i32 %66, !653, !DIExpression(), !660)
  %67 = load i16, ptr addrspace(271) %46, align 4, !dbg !703
  %68 = zext i16 %67 to i32, !dbg !714
  %69 = icmp samesign ult i32 %66, %68, !dbg !715
  br i1 %69, label %58, label %70, !dbg !716, !llvm.loop !717

70:                                               ; preds = %58
  %71 = load i32, ptr %30, align 4, !dbg !682
  br label %72, !dbg !720

72:                                               ; preds = %70, %53, %48, %41
  %73 = phi i32 [ %71, %70 ], [ %42, %53 ], [ %42, %48 ], [ %42, %41 ], !dbg !682
  %74 = add nuw nsw i32 %43, 1, !dbg !720
    #dbg_value(i32 %74, !652, !DIExpression(), !660)
  %75 = icmp slt i32 %74, %73, !dbg !721
  br i1 %75, label %41, label %112, !dbg !722, !llvm.loop !723

76:                                               ; preds = %39, %108
  %77 = phi i32 [ 0, %39 ], [ %109, %108 ]
    #dbg_value(i32 %77, !652, !DIExpression(), !660)
  %78 = load ptr addrspace(271), ptr %40, align 4, !dbg !726
  %79 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %78, i32 %77, !dbg !728
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !729
    #dbg_value(ptr addrspace(271) %80, !658, !DIExpression(), !730)
  %81 = icmp eq ptr addrspace(271) %80, null, !dbg !731
  br i1 %81, label %108, label %82, !dbg !733

82:                                               ; preds = %76
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 2, !dbg !734
  %84 = load i16, ptr addrspace(271) %83, align 2, !dbg !734
  %85 = and i16 %84, 1, !dbg !736
  %86 = icmp eq i16 %85, 0, !dbg !737
  br i1 %86, label %108, label %87, !dbg !738

87:                                               ; preds = %82
  %88 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !739
  %89 = tail call i32 @StgFrustum_TestPart(ptr noundef %88, ptr noundef %3) #6, !dbg !741
  %90 = icmp eq i32 %89, 2, !dbg !742
  br i1 %90, label %108, label %91, !dbg !743

91:                                               ; preds = %87
    #dbg_value(i32 0, !653, !DIExpression(), !660)
  %92 = load i16, ptr addrspace(271) %80, align 4, !dbg !744
  %93 = icmp eq i16 %92, 0, !dbg !746
  br i1 %93, label %108, label %94, !dbg !747

94:                                               ; preds = %91
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4
  br label %96, !dbg !747

96:                                               ; preds = %94, %96
  %97 = phi i32 [ 0, %94 ], [ %104, %96 ]
    #dbg_value(i32 %97, !653, !DIExpression(), !660)
  %98 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !748
  %99 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %98, i32 %97, !dbg !750
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !750
  %101 = load i16, ptr addrspace(271) %100, align 4, !dbg !751
  %102 = zext i16 %101 to i32, !dbg !752
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %102, !dbg !752
  store i8 1, ptr addrspace(271) %103, align 1, !dbg !753
  %104 = add nuw nsw i32 %97, 1, !dbg !754
    #dbg_value(i32 %104, !653, !DIExpression(), !660)
  %105 = load i16, ptr addrspace(271) %80, align 4, !dbg !744
  %106 = zext i16 %105 to i32, !dbg !755
  %107 = icmp samesign ult i32 %104, %106, !dbg !756
  br i1 %107, label %96, label %108, !dbg !757, !llvm.loop !758

108:                                              ; preds = %96, %91, %87, %82, %76
  %109 = add nuw nsw i32 %77, 1, !dbg !761
    #dbg_value(i32 %109, !652, !DIExpression(), !660)
  %110 = load i32, ptr %36, align 4, !dbg !686
  %111 = icmp slt i32 %109, %110, !dbg !762
  br i1 %111, label %76, label %112, !dbg !763, !llvm.loop !764

112:                                              ; preds = %72, %108, %29, %35
    #dbg_value(i32 0, !654, !DIExpression(), !660)
  %113 = getelementptr inbounds nuw i8, ptr %6, i64 4
    #dbg_value(i64 0, !654, !DIExpression(), !660)
    #dbg_value(i64 0, !653, !DIExpression(), !660)
    #dbg_value(i64 0, !652, !DIExpression(), !660)
  %114 = load ptr addrspace(271), ptr %113, align 4, !dbg !767
  %115 = icmp eq ptr addrspace(271) %114, null, !dbg !775
  br i1 %115, label %118, label %116, !dbg !776

116:                                              ; preds = %112
  %117 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !777
  tail call void @StgModel_CullCell(ptr noundef %117, float noundef %1, i32 noundef %27, ptr noundef %3) #7, !dbg !779
  br label %118, !dbg !780

118:                                              ; preds = %112, %116
    #dbg_value(i64 1, !652, !DIExpression(), !660)
  %119 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !767
  %120 = load ptr addrspace(271), ptr %119, align 4, !dbg !767
  %121 = icmp eq ptr addrspace(271) %120, null, !dbg !781
  br i1 %121, label %124, label %122, !dbg !782

122:                                              ; preds = %118
  %123 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !777
  tail call void @StgModel_CullCell(ptr noundef %123, float noundef %1, i32 noundef %27, ptr noundef %3) #7, !dbg !779
  br label %124, !dbg !780

124:                                              ; preds = %122, %118
    #dbg_value(i64 2, !652, !DIExpression(), !660)
    #dbg_value(i64 1, !653, !DIExpression(), !660)
  %125 = getelementptr inbounds nuw i8, ptr %6, i64 12
    #dbg_value(i64 0, !652, !DIExpression(), !660)
  %126 = load ptr addrspace(271), ptr %125, align 4, !dbg !767
  %127 = icmp eq ptr addrspace(271) %126, null, !dbg !783
  br i1 %127, label %130, label %128, !dbg !784

128:                                              ; preds = %124
  %129 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !777
  tail call void @StgModel_CullCell(ptr noundef %129, float noundef %1, i32 noundef %27, ptr noundef %3) #7, !dbg !779
  br label %130, !dbg !780

130:                                              ; preds = %128, %124
    #dbg_value(i64 1, !652, !DIExpression(), !660)
  %131 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !767
  %132 = load ptr addrspace(271), ptr %131, align 4, !dbg !767
  %133 = icmp eq ptr addrspace(271) %132, null, !dbg !785
  br i1 %133, label %136, label %134, !dbg !786

134:                                              ; preds = %130
  %135 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !777
  tail call void @StgModel_CullCell(ptr noundef %135, float noundef %1, i32 noundef %27, ptr noundef %3) #7, !dbg !779
  br label %136, !dbg !780

136:                                              ; preds = %134, %130
    #dbg_value(i64 2, !652, !DIExpression(), !660)
    #dbg_value(i64 2, !653, !DIExpression(), !660)
    #dbg_value(i64 1, !654, !DIExpression(), !660)
  %137 = getelementptr inbounds nuw i8, ptr %6, i64 20
    #dbg_value(i64 0, !653, !DIExpression(), !660)
    #dbg_value(i64 0, !652, !DIExpression(), !660)
  %138 = load ptr addrspace(271), ptr %137, align 4, !dbg !767
  %139 = icmp eq ptr addrspace(271) %138, null, !dbg !787
  br i1 %139, label %142, label %140, !dbg !788

140:                                              ; preds = %136
  %141 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !777
  tail call void @StgModel_CullCell(ptr noundef %141, float noundef %1, i32 noundef %27, ptr noundef %3) #7, !dbg !779
  br label %142, !dbg !780

142:                                              ; preds = %140, %136
    #dbg_value(i64 1, !652, !DIExpression(), !660)
  %143 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !767
  %144 = load ptr addrspace(271), ptr %143, align 4, !dbg !767
  %145 = icmp eq ptr addrspace(271) %144, null, !dbg !789
  br i1 %145, label %148, label %146, !dbg !790

146:                                              ; preds = %142
  %147 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !777
  tail call void @StgModel_CullCell(ptr noundef %147, float noundef %1, i32 noundef %27, ptr noundef %3) #7, !dbg !779
  br label %148, !dbg !780

148:                                              ; preds = %146, %142
    #dbg_value(i64 2, !652, !DIExpression(), !660)
    #dbg_value(i64 1, !653, !DIExpression(), !660)
  %149 = getelementptr inbounds nuw i8, ptr %6, i64 28
    #dbg_value(i64 0, !652, !DIExpression(), !660)
  %150 = load ptr addrspace(271), ptr %149, align 4, !dbg !767
  %151 = icmp eq ptr addrspace(271) %150, null, !dbg !791
  br i1 %151, label %154, label %152, !dbg !792

152:                                              ; preds = %148
  %153 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !777
  tail call void @StgModel_CullCell(ptr noundef %153, float noundef %1, i32 noundef %27, ptr noundef %3) #7, !dbg !779
  br label %154, !dbg !780

154:                                              ; preds = %152, %148
    #dbg_value(i64 1, !652, !DIExpression(), !660)
  %155 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !767
  %156 = load ptr addrspace(271), ptr %155, align 4, !dbg !767
  %157 = icmp eq ptr addrspace(271) %156, null, !dbg !793
  br i1 %157, label %160, label %158, !dbg !794

158:                                              ; preds = %154
  %159 = addrspacecast ptr addrspace(271) %156 to ptr, !dbg !777
  br label %5, !dbg !779

160:                                              ; preds = %154, %26
  ret void, !dbg !795
}

; Function Attrs: noimplicitfloat
declare !dbg !796 dso_local i32 @StgFrustum_TestBox(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !800 dso_local i32 @StgFrustum_TestPart(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_Cull(ptr noundef %0) local_unnamed_addr #0 !dbg !804 {
  %2 = alloca %struct.StgMFrustum, align 1, !DIAssignID !824
    #dbg_assign(i1 poison, !807, !DIExpression(), !824, ptr %2, !DIExpression(), !825)
    #dbg_value(ptr %0, !806, !DIExpression(), !825)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !826
  %3 = tail call ptr @Battle_GetWork() #6, !dbg !827
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 6640, !dbg !829
  %5 = load i64, ptr %4, align 8, !dbg !829
  %6 = and i64 %5, 8192, !dbg !830
  %7 = icmp eq i64 %6, 0, !dbg !831
  br i1 %7, label %8, label %131, !dbg !832

8:                                                ; preds = %1
  %9 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !833
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !834
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !835
    #dbg_value(ptr addrspace(271) %11, !808, !DIExpression(), !825)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 36, !dbg !836
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !837
    #dbg_value(ptr addrspace(271) %13, !809, !DIExpression(), !825)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !838
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !839
    #dbg_value(ptr addrspace(271) %15, !816, !DIExpression(), !825)
  %16 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !840
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !841
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !841
  %19 = tail call ptr @memset(ptr noundef %16, i32 noundef 0, i32 noundef %18) #6, !dbg !842
  %20 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !843
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !845
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !845
  %23 = and i32 %22, 1, !dbg !846
  %24 = icmp eq i32 %23, 0, !dbg !847
  br i1 %24, label %25, label %131, !dbg !848

25:                                               ; preds = %8
  call void @StgFrustum_Build(ptr noundef %0, ptr noundef nonnull %2) #6, !dbg !849
  %26 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !850
  %27 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !851
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 76, !dbg !852
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !852
  call void @StgModel_CullCell(ptr noundef %26, float noundef %29, i32 noundef 1, ptr noundef nonnull %2) #7, !dbg !853
  %30 = load i32, ptr addrspace(271) %13, align 4, !dbg !854
  %31 = icmp eq i32 %30, 0, !dbg !855
  br i1 %31, label %61, label %32, !dbg !856

32:                                               ; preds = %25
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !857
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !858
    #dbg_value(ptr addrspace(271) %34, !821, !DIExpression(), !859)
    #dbg_value(i32 0, !819, !DIExpression(), !825)
  br label %35, !dbg !860

35:                                               ; preds = %32, %57
  %36 = phi i32 [ %58, %57 ], [ %30, %32 ]
  %37 = phi i32 [ %59, %57 ], [ 0, %32 ]
    #dbg_value(i32 %37, !819, !DIExpression(), !825)
  %38 = getelementptr inbounds nuw %struct.StgMPart, ptr addrspace(271) %34, i32 %37, !dbg !861
    #dbg_value(ptr addrspace(271) %38, !818, !DIExpression(), !825)
    #dbg_value(i32 0, !820, !DIExpression(), !825)
  %39 = load i16, ptr addrspace(271) %38, align 4, !dbg !864
  %40 = icmp eq i16 %39, 0, !dbg !866
  br i1 %40, label %57, label %41, !dbg !867

41:                                               ; preds = %35
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4
  br label %43, !dbg !867

43:                                               ; preds = %41, %43
  %44 = phi i32 [ 0, %41 ], [ %51, %43 ]
    #dbg_value(i32 %44, !820, !DIExpression(), !825)
  %45 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !868
  %46 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %45, i32 %44, !dbg !870
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !870
  %48 = load i16, ptr addrspace(271) %47, align 4, !dbg !871
  %49 = zext i16 %48 to i32, !dbg !872
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %49, !dbg !872
  store i8 1, ptr addrspace(271) %50, align 1, !dbg !873
  %51 = add nuw nsw i32 %44, 1, !dbg !874
    #dbg_value(i32 %51, !820, !DIExpression(), !825)
  %52 = load i16, ptr addrspace(271) %38, align 4, !dbg !864
  %53 = zext i16 %52 to i32, !dbg !875
  %54 = icmp samesign ult i32 %51, %53, !dbg !876
  br i1 %54, label %43, label %55, !dbg !877, !llvm.loop !878

55:                                               ; preds = %43
  %56 = load i32, ptr addrspace(271) %13, align 4, !dbg !881
  br label %57, !dbg !882

57:                                               ; preds = %55, %35
  %58 = phi i32 [ %56, %55 ], [ %36, %35 ], !dbg !881
  %59 = add nuw i32 %37, 1, !dbg !882
    #dbg_value(i32 %59, !819, !DIExpression(), !825)
  %60 = icmp ult i32 %59, %58, !dbg !883
  br i1 %60, label %35, label %61, !dbg !884, !llvm.loop !885

61:                                               ; preds = %57, %25
    #dbg_value(ptr %0, !170, !DIExpression(), !887)
    #dbg_value(ptr %16, !171, !DIExpression(), !887)
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !889
  %63 = addrspacecast ptr %62 to ptr addrspace(271), !dbg !890
    #dbg_value(ptr addrspace(271) %63, !211, !DIExpression(), !887)
  %64 = call i32 @Battle_GetStage() #6, !dbg !891
  %65 = call i32 @PortStages_ImportedArena(i32 noundef %64) #6, !dbg !893
  %66 = icmp eq i32 %65, 2, !dbg !894
  br i1 %66, label %67, label %130, !dbg !895

67:                                               ; preds = %61
  %68 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !896
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 28, !dbg !897
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !897
    #dbg_value(ptr addrspace(271) %70, !172, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !887)
  %71 = call float @BtlStage_GetRadius() #6, !dbg !898
    #dbg_value(float poison, !214, !DIExpression(), !887)
    #dbg_value(i32 0, !215, !DIExpression(), !887)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 18
  %73 = load i16, ptr addrspace(271) %72, align 2, !dbg !899
  %74 = icmp eq i16 %73, 0, !dbg !900
  br i1 %74, label %130, label %75, !dbg !901

75:                                               ; preds = %67
  %76 = fdiv float %71, 8.600000e+02, !dbg !902
    #dbg_value(float %76, !214, !DIExpression(), !887)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 20
  %78 = fmul float %76, -7.200000e+02
  %79 = fmul float %76, 7.200000e+02
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 8
  %81 = fmul float %76, 1.220000e+03
  %82 = fmul float %76, -1.220000e+03
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 4
  %84 = fmul float %76, -1.060000e+03
  br label %85, !dbg !901

85:                                               ; preds = %125, %75
  %86 = phi i16 [ %73, %75 ], [ %126, %125 ]
  %87 = phi i32 [ 0, %75 ], [ %127, %125 ]
    #dbg_value(i32 %87, !215, !DIExpression(), !887)
  %88 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !903
  %89 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %88, i32 %87, !dbg !904
    #dbg_value(ptr addrspace(271) %89, !218, !DIExpression(), !905)
    #dbg_value(i32 0, !217, !DIExpression(), !887)
  %90 = load i16, ptr addrspace(271) %89, align 4
    #dbg_value(i64 0, !217, !DIExpression(), !887)
  switch i16 %90, label %125 [
    i16 17, label %91
    i16 18, label %94
    i16 19, label %97
    i16 20, label %100
    i16 21, label %103
    i16 22, label %91
    i16 23, label %94
  ], !dbg !906

91:                                               ; preds = %85, %85
  %92 = load float, ptr addrspace(271) %63, align 4, !dbg !907
  %93 = fcmp olt float %92, %78, !dbg !909
  br i1 %93, label %106, label %125, !dbg !910

94:                                               ; preds = %85, %85
  %95 = load float, ptr addrspace(271) %63, align 4, !dbg !911
  %96 = fcmp ogt float %95, %79, !dbg !912
  br i1 %96, label %106, label %125, !dbg !913

97:                                               ; preds = %85
  %98 = load float, ptr addrspace(271) %80, align 4, !dbg !914
  %99 = fcmp olt float %98, %82, !dbg !915
  br i1 %99, label %106, label %125, !dbg !916

100:                                              ; preds = %85
  %101 = load float, ptr addrspace(271) %80, align 4, !dbg !917
  %102 = fcmp ogt float %101, %81, !dbg !918
  br i1 %102, label %106, label %125, !dbg !919

103:                                              ; preds = %85
  %104 = load float, ptr addrspace(271) %83, align 4, !dbg !920
  %105 = fcmp olt float %104, %84, !dbg !921
  br i1 %105, label %106, label %125, !dbg !922

106:                                              ; preds = %103, %100, %97, %94, %91
    #dbg_value(i32 0, !216, !DIExpression(), !887)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 2
  %108 = load i16, ptr addrspace(271) %107, align 2, !dbg !923
  %109 = icmp eq i16 %108, 0, !dbg !926
  br i1 %109, label %125, label %110, !dbg !927

110:                                              ; preds = %106
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4
  br label %112, !dbg !927

112:                                              ; preds = %112, %110
  %113 = phi i32 [ 0, %110 ], [ %119, %112 ]
    #dbg_value(i32 %113, !216, !DIExpression(), !887)
  %114 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !928
  %115 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %114, i32 %113, !dbg !930
  %116 = load i16, ptr addrspace(271) %115, align 4, !dbg !931
  %117 = zext i16 %116 to i64, !dbg !932
  %118 = getelementptr inbounds nuw i8, ptr %16, i64 %117, !dbg !932
  store i8 0, ptr %118, align 1, !dbg !933
  %119 = add nuw nsw i32 %113, 1, !dbg !934
    #dbg_value(i32 %119, !216, !DIExpression(), !887)
  %120 = load i16, ptr addrspace(271) %107, align 2, !dbg !923
  %121 = zext i16 %120 to i32, !dbg !935
  %122 = icmp samesign ult i32 %119, %121, !dbg !936
  br i1 %122, label %112, label %123, !dbg !937, !llvm.loop !938

123:                                              ; preds = %112
  %124 = load i16, ptr addrspace(271) %72, align 2, !dbg !899
  br label %125, !dbg !941

125:                                              ; preds = %123, %106, %103, %100, %97, %94, %91, %85
  %126 = phi i16 [ %124, %123 ], [ %86, %106 ], [ %86, %100 ], [ %86, %97 ], [ %86, %103 ], [ %86, %85 ], [ %86, %91 ], [ %86, %94 ], !dbg !899
  %127 = add nuw nsw i32 %87, 1, !dbg !941
    #dbg_value(i32 %127, !215, !DIExpression(), !887)
  %128 = zext i16 %126 to i32, !dbg !942
  %129 = icmp samesign ult i32 %127, %128, !dbg !943
  br i1 %129, label %85, label %130, !dbg !944, !llvm.loop !945

130:                                              ; preds = %125, %61, %67
  call void @StgModel_FadeDebris() #7, !dbg !948
  br label %131, !dbg !949

131:                                              ; preds = %8, %1, %130
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !949
  ret void, !dbg !950
}

; Function Attrs: noimplicitfloat
declare !dbg !951 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !963 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !966 dso_local void @StgFrustum_Build(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_FadeDebris() local_unnamed_addr #0 !dbg !969 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1002
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 72, !dbg !1003
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1004
    #dbg_value(ptr addrspace(271) %3, !971, !DIExpression(), !1005)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 44, !dbg !1006
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1007
    #dbg_value(ptr addrspace(271) %5, !990, !DIExpression(), !1005)
    #dbg_value(i32 0, !996, !DIExpression(), !1005)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 68, !dbg !1008
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1008
  %8 = icmp eq i32 %7, 0, !dbg !1010
  br i1 %8, label %78, label %9, !dbg !1011

9:                                                ; preds = %0, %72
  %10 = phi i32 [ %73, %72 ], [ 0, %0 ]
    #dbg_value(i32 %10, !996, !DIExpression(), !1005)
  %11 = getelementptr inbounds nuw %struct.StgMObj, ptr addrspace(271) %3, i32 %10, !dbg !1012
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1015
  %13 = and i32 %12, 2, !dbg !1016
  %14 = icmp eq i32 %13, 0, !dbg !1017
  br i1 %14, label %72, label %15, !dbg !1018

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !1019
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1019
  %18 = sitofp i32 %17 to float, !dbg !1020
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !1021
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1021
  %21 = sitofp i32 %20 to float, !dbg !1022
  %22 = tail call float @Stg_FadeRatio(float noundef %18, float noundef %21) #6, !dbg !1023
    #dbg_value(float %22, !999, !DIExpression(), !1005)
    #dbg_value(i32 0, !997, !DIExpression(), !1005)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1024
  %25 = icmp eq i32 %24, 0, !dbg !1026
  br i1 %25, label %72, label %26, !dbg !1027

26:                                               ; preds = %15
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 40
  br label %28, !dbg !1027

28:                                               ; preds = %26, %68
  %29 = phi i32 [ 0, %26 ], [ %69, %68 ]
    #dbg_value(i32 %29, !997, !DIExpression(), !1005)
  %30 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1028
  %31 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %30, i32 %29, !dbg !1030
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1031
    #dbg_value(ptr addrspace(271) %32, !992, !DIExpression(), !1005)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 8, !dbg !1032
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !1033
    #dbg_value(ptr addrspace(271) %34, !993, !DIExpression(), !1005)
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !1034
  br i1 %35, label %68, label %36, !dbg !1036

36:                                               ; preds = %28
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 76, !dbg !1037
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1037
  %39 = icmp slt i32 %38, 0, !dbg !1039
  br i1 %39, label %68, label %40, !dbg !1040

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 48, !dbg !1041
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1042
  %43 = tail call float @Stg_FadeByCamDist(ptr noundef %42, float noundef %22) #6, !dbg !1043
    #dbg_value(float %43, !1000, !DIExpression(), !1005)
  %44 = fcmp olt float %43, 1.000000e+00, !dbg !1044
  %45 = fmul float %43, 1.280000e+02, !dbg !1046
  %46 = fptoui float %45 to i32, !dbg !1046
  %47 = trunc i32 %46 to i8, !dbg !1046
  %48 = select i1 %44, i8 %47, i8 -128, !dbg !1046
    #dbg_value(i8 %48, !1001, !DIExpression(), !1005)
  %49 = icmp eq i8 %48, 0, !dbg !1047
  br i1 %49, label %68, label %50, !dbg !1049

50:                                               ; preds = %40
    #dbg_value(i32 0, !998, !DIExpression(), !1005)
  %51 = load i16, ptr addrspace(271) %32, align 4, !dbg !1050
  %52 = icmp eq i16 %51, 0, !dbg !1052
  br i1 %52, label %68, label %53, !dbg !1053

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4
  br label %55, !dbg !1053

55:                                               ; preds = %53, %55
  %56 = phi i32 [ 0, %53 ], [ %64, %55 ]
    #dbg_value(i32 %56, !998, !DIExpression(), !1005)
  %57 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !1054
  %58 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %57, i32 %56, !dbg !1056
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !1057
    #dbg_value(ptr addrspace(271) %59, !991, !DIExpression(), !1005)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !1058
  store i8 %48, ptr addrspace(271) %60, align 4, !dbg !1059
  %61 = load i16, ptr addrspace(271) %59, align 4, !dbg !1060
  %62 = zext i16 %61 to i32, !dbg !1061
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %62, !dbg !1061
  store i8 1, ptr addrspace(271) %63, align 1, !dbg !1062
  %64 = add nuw nsw i32 %56, 1, !dbg !1063
    #dbg_value(i32 %64, !998, !DIExpression(), !1005)
  %65 = load i16, ptr addrspace(271) %32, align 4, !dbg !1050
  %66 = zext i16 %65 to i32, !dbg !1064
  %67 = icmp samesign ult i32 %64, %66, !dbg !1065
  br i1 %67, label %55, label %68, !dbg !1066, !llvm.loop !1067

68:                                               ; preds = %55, %50, %40, %36, %28
  %69 = add nuw i32 %29, 1, !dbg !1070
    #dbg_value(i32 %69, !997, !DIExpression(), !1005)
  %70 = load i32, ptr addrspace(271) %23, align 4, !dbg !1024
  %71 = icmp ult i32 %69, %70, !dbg !1071
  br i1 %71, label %28, label %72, !dbg !1072, !llvm.loop !1073

72:                                               ; preds = %68, %15, %9
  %73 = add nuw i32 %10, 1, !dbg !1076
    #dbg_value(i32 %73, !996, !DIExpression(), !1005)
  %74 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1077
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 68, !dbg !1008
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1008
  %77 = icmp ult i32 %73, %76, !dbg !1078
  br i1 %77, label %9, label %78, !dbg !1079, !llvm.loop !1080

78:                                               ; preds = %72, %0
  ret void, !dbg !1083
}

; Function Attrs: noimplicitfloat
declare !dbg !1084 dso_local float @Stg_FadeRatio(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1087 dso_local float @Stg_FadeByCamDist(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_SetTexture(i32 noundef %0) local_unnamed_addr #0 !dbg !1090 {
    #dbg_value(i32 %0, !1094, !DIExpression(), !1095)
  %2 = tail call i32 @BtlStage_GetId() #6, !dbg !1096
  %3 = icmp eq i32 %2, 3, !dbg !1098
  br i1 %3, label %4, label %17, !dbg !1099

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1100
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88, !dbg !1103
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1103
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1104
  %9 = icmp eq i32 %8, 25, !dbg !1105
  %10 = icmp eq i32 %0, 10
  %11 = and i1 %10, %9, !dbg !1106
  br i1 %11, label %17, label %12, !dbg !1106

12:                                               ; preds = %4
  %13 = icmp eq i32 %8, 22, !dbg !1107
  %14 = icmp eq i32 %0, 8
  %15 = and i1 %14, %13, !dbg !1109
  %16 = select i1 %15, i32 18, i32 %0, !dbg !1109
    #dbg_value(i32 %16, !1094, !DIExpression(), !1095)
  br label %17, !dbg !1109

17:                                               ; preds = %4, %12, %1
  %18 = phi i32 [ %0, %1 ], [ %16, %12 ], [ 19, %4 ]
    #dbg_value(i32 %18, !1094, !DIExpression(), !1095)
  tail call void @Dma_AddTexFlush() #6, !dbg !1110
  %19 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1111
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 88, !dbg !1112
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1112
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1111
  tail call void @TexFile_UploadOne(ptr noundef %22, i32 noundef %18, i32 noundef 10752, i32 noundef 12992) #6, !dbg !1113
  %23 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1114
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 88, !dbg !1115
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !1115
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !1116
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !1116
  %28 = getelementptr inbounds %struct.TexEntry, ptr addrspace(271) %27, i32 %18, !dbg !1114
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 48, !dbg !1117
  %30 = load i64, ptr addrspace(271) %29, align 8, !dbg !1117
  %31 = or i64 %30, 1785624063388160, !dbg !1118
  tail call void @Dma_AddTex0(i64 noundef %31) #6, !dbg !1119
  ret void, !dbg !1120
}

; Function Attrs: noimplicitfloat
declare !dbg !1121 dso_local i32 @BtlStage_GetId() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1124 dso_local void @Dma_AddTexFlush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1126 dso_local void @TexFile_UploadOne(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1129 dso_local void @Dma_AddTex0(i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @StgModel_DrawDebris(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1132 {
  %3 = alloca [12 x i32], align 16, !DIAssignID !1151
  %4 = alloca [12 x i32], align 16, !DIAssignID !1152
  %5 = alloca [40 x i32], align 16, !DIAssignID !1153
    #dbg_value(i32 %0, !1136, !DIExpression(), !1154)
    #dbg_value(ptr %1, !1137, !DIExpression(), !1154)
  %6 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1155
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !1156
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1157
    #dbg_value(ptr addrspace(271) %8, !1138, !DIExpression(), !1154)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 50, !dbg !1158
  %10 = load i16, ptr addrspace(271) %9, align 2, !dbg !1158
  %11 = icmp eq i16 %10, 0, !dbg !1160
  br i1 %11, label %140, label %12, !dbg !1161

12:                                               ; preds = %2
  %13 = tail call ptr @Vu1Pkt_LoadProg7() #6, !dbg !1162
    #dbg_assign(i1 poison, !1164, !DIExpression(), !1153, ptr %5, !DIExpression(), !1167)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1169
  store i32 268435465, ptr %5, align 16, !dbg !1170, !DIAssignID !1171
    #dbg_assign(i32 268435465, !1164, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1171, ptr %5, !DIExpression(), !1167)
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1172
  store i32 0, ptr %14, align 4, !dbg !1170, !DIAssignID !1173
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1173, ptr %14, !DIExpression(), !1167)
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1172
  store i32 268435456, ptr %15, align 8, !dbg !1170, !DIAssignID !1174
    #dbg_assign(i32 268435456, !1164, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1174, ptr %15, !DIExpression(), !1167)
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1172
  store i32 1342177289, ptr %16, align 4, !dbg !1170, !DIAssignID !1175
    #dbg_assign(i32 1342177289, !1164, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1175, ptr %16, !DIExpression(), !1167)
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !1172
  store i32 32776, ptr %17, align 16, !dbg !1170, !DIAssignID !1176
    #dbg_assign(i32 32776, !1164, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1176, ptr %17, !DIExpression(), !1167)
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !1172
  store i32 268435456, ptr %18, align 4, !dbg !1170, !DIAssignID !1177
    #dbg_assign(i32 268435456, !1164, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1177, ptr %18, !DIExpression(), !1167)
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !1172
  store i32 14, ptr %19, align 8, !dbg !1170, !DIAssignID !1178
    #dbg_assign(i32 14, !1164, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1178, ptr %19, !DIExpression(), !1167)
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 28, !dbg !1172
  store i32 0, ptr %20, align 4, !dbg !1170, !DIAssignID !1179
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1179, ptr %20, !DIExpression(), !1167)
  %21 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !1172
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1180
  %23 = and i32 %22, 1, !dbg !1181
  %24 = icmp eq i32 %23, 0, !dbg !1182
  %25 = select i1 %24, i32 524400, i32 524288, !dbg !1183
  store i32 %25, ptr %21, align 16, !dbg !1170, !DIAssignID !1184
    #dbg_assign(i32 %25, !1164, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1184, ptr %21, !DIExpression(), !1167)
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !1172
  store i32 0, ptr %26, align 4, !dbg !1170, !DIAssignID !1185
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1185, ptr %26, !DIExpression(), !1167)
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 40, !dbg !1172
  store i32 76, ptr %27, align 8, !dbg !1170, !DIAssignID !1186
    #dbg_assign(i32 76, !1164, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1186, ptr %27, !DIExpression(), !1167)
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 44, !dbg !1172
  store i32 0, ptr %28, align 4, !dbg !1170, !DIAssignID !1187
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1187, ptr %28, !DIExpression(), !1167)
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !1172
  store i32 822083808, ptr %29, align 16, !dbg !1170, !DIAssignID !1188
    #dbg_assign(i32 822083808, !1164, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1188, ptr %29, !DIExpression(), !1167)
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 52, !dbg !1172
  store i32 0, ptr %30, align 4, !dbg !1170, !DIAssignID !1189
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1189, ptr %30, !DIExpression(), !1167)
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 56, !dbg !1172
  store i32 78, ptr %31, align 8, !dbg !1170, !DIAssignID !1190
    #dbg_assign(i32 78, !1164, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1190, ptr %31, !DIExpression(), !1167)
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 60, !dbg !1172
  store i32 0, ptr %32, align 4, !dbg !1170, !DIAssignID !1191
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1191, ptr %32, !DIExpression(), !1167)
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 64, !dbg !1172
  store i32 68, ptr %33, align 16, !dbg !1170, !DIAssignID !1192
    #dbg_assign(i32 68, !1164, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1192, ptr %33, !DIExpression(), !1167)
  %34 = getelementptr inbounds nuw i8, ptr %5, i64 68, !dbg !1172
  store i32 0, ptr %34, align 4, !dbg !1170, !DIAssignID !1193
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1193, ptr %34, !DIExpression(), !1167)
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 72, !dbg !1172
  store i32 66, ptr %35, align 8, !dbg !1170, !DIAssignID !1194
    #dbg_assign(i32 66, !1164, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1194, ptr %35, !DIExpression(), !1167)
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 76, !dbg !1172
  store i32 0, ptr %36, align 4, !dbg !1170, !DIAssignID !1195
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1195, ptr %36, !DIExpression(), !1167)
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 80, !dbg !1172
  store i32 327707, ptr %37, align 16, !dbg !1170, !DIAssignID !1196
    #dbg_assign(i32 327707, !1164, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1196, ptr %37, !DIExpression(), !1167)
  %38 = getelementptr inbounds nuw i8, ptr %5, i64 84, !dbg !1172
  store i32 0, ptr %38, align 4, !dbg !1170, !DIAssignID !1197
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1197, ptr %38, !DIExpression(), !1167)
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 88, !dbg !1172
  store i32 71, ptr %39, align 8, !dbg !1170, !DIAssignID !1198
    #dbg_assign(i32 71, !1164, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1198, ptr %39, !DIExpression(), !1167)
  %40 = getelementptr inbounds nuw i8, ptr %5, i64 92, !dbg !1172
  store i32 0, ptr %40, align 4, !dbg !1170, !DIAssignID !1199
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1199, ptr %40, !DIExpression(), !1167)
  %41 = getelementptr inbounds nuw i8, ptr %5, i64 96, !dbg !1172
  store i32 96, ptr %41, align 16, !dbg !1170, !DIAssignID !1200
    #dbg_assign(i32 96, !1164, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !1200, ptr %41, !DIExpression(), !1167)
  %42 = getelementptr inbounds nuw i8, ptr %5, i64 100, !dbg !1172
  store i32 0, ptr %42, align 4, !dbg !1170, !DIAssignID !1201
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !1201, ptr %42, !DIExpression(), !1167)
  %43 = getelementptr inbounds nuw i8, ptr %5, i64 104, !dbg !1172
  store i32 20, ptr %43, align 8, !dbg !1170, !DIAssignID !1202
    #dbg_assign(i32 20, !1164, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !1202, ptr %43, !DIExpression(), !1167)
  %44 = getelementptr inbounds nuw i8, ptr %5, i64 108, !dbg !1172
  store i32 0, ptr %44, align 4, !dbg !1170, !DIAssignID !1203
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !1203, ptr %44, !DIExpression(), !1167)
  %45 = getelementptr inbounds nuw i8, ptr %5, i64 112, !dbg !1172
  store i32 0, ptr %45, align 16, !dbg !1170, !DIAssignID !1204
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1204, ptr %45, !DIExpression(), !1167)
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 116, !dbg !1172
  store i32 0, ptr %46, align 4, !dbg !1170, !DIAssignID !1205
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !1205, ptr %46, !DIExpression(), !1167)
  %47 = getelementptr inbounds nuw i8, ptr %5, i64 120, !dbg !1172
  store i32 74, ptr %47, align 8, !dbg !1170, !DIAssignID !1206
    #dbg_assign(i32 74, !1164, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !1206, ptr %47, !DIExpression(), !1167)
  %48 = getelementptr inbounds nuw i8, ptr %5, i64 124, !dbg !1172
  store i32 0, ptr %48, align 4, !dbg !1170, !DIAssignID !1207
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !1207, ptr %48, !DIExpression(), !1167)
  %49 = getelementptr inbounds nuw i8, ptr %5, i64 128, !dbg !1172
  store i32 0, ptr %49, align 16, !dbg !1170, !DIAssignID !1208
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !1208, ptr %49, !DIExpression(), !1167)
  %50 = getelementptr inbounds nuw i8, ptr %5, i64 132, !dbg !1172
  store i32 0, ptr %50, align 4, !dbg !1170, !DIAssignID !1209
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !1209, ptr %50, !DIExpression(), !1167)
  %51 = getelementptr inbounds nuw i8, ptr %5, i64 136, !dbg !1172
  store i32 8, ptr %51, align 8, !dbg !1170, !DIAssignID !1210
    #dbg_assign(i32 8, !1164, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !1210, ptr %51, !DIExpression(), !1167)
  %52 = getelementptr inbounds nuw i8, ptr %5, i64 140, !dbg !1172
  store i32 0, ptr %52, align 4, !dbg !1170, !DIAssignID !1211
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !1211, ptr %52, !DIExpression(), !1167)
  %53 = getelementptr inbounds nuw i8, ptr %5, i64 144, !dbg !1172
  store i32 1, ptr %53, align 16, !dbg !1170, !DIAssignID !1212
    #dbg_assign(i32 1, !1164, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !1212, ptr %53, !DIExpression(), !1167)
  %54 = getelementptr inbounds nuw i8, ptr %5, i64 148, !dbg !1172
  store i32 0, ptr %54, align 4, !dbg !1170, !DIAssignID !1213
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !1213, ptr %54, !DIExpression(), !1167)
  %55 = getelementptr inbounds nuw i8, ptr %5, i64 152, !dbg !1172
  store i32 70, ptr %55, align 8, !dbg !1170, !DIAssignID !1214
    #dbg_assign(i32 70, !1164, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !1214, ptr %55, !DIExpression(), !1167)
  %56 = getelementptr inbounds nuw i8, ptr %5, i64 156, !dbg !1172
  store i32 0, ptr %56, align 4, !dbg !1170, !DIAssignID !1215
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !1215, ptr %56, !DIExpression(), !1167)
  call void @Dma_AddData(ptr noundef nonnull %5, i32 noundef 160) #6, !dbg !1216
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1217
    #dbg_assign(i1 poison, !1218, !DIExpression(), !1152, ptr %4, !DIExpression(), !1222)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1224
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %4, ptr noundef nonnull align 16 dereferenceable(48) @__const.StgModel_SetTestDebris.pkt, i64 48, i1 false), !dbg !1225, !DIAssignID !1226
    #dbg_assign(i1 poison, !1218, !DIExpression(), !1226, ptr %4, !DIExpression(), !1222)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 48) #6, !dbg !1227
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1228
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 52, !dbg !1229
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !1230
    #dbg_value(ptr addrspace(271) %58, !1145, !DIExpression(), !1154)
    #dbg_value(i32 0, !1136, !DIExpression(), !1154)
    #dbg_value(i32 0, !1148, !DIExpression(), !1154)
  %59 = load i16, ptr addrspace(271) %9, align 2, !dbg !1231
  %60 = icmp eq i16 %59, 0, !dbg !1233
  br i1 %60, label %139, label %61, !dbg !1234

61:                                               ; preds = %12, %134
  %62 = phi i16 [ %135, %134 ], [ %59, %12 ]
  %63 = phi i32 [ %136, %134 ], [ 0, %12 ]
    #dbg_value(i32 %63, !1148, !DIExpression(), !1154)
    #dbg_value(i32 0, !1150, !DIExpression(), !1154)
  %64 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %58, i32 %63, !dbg !1235
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 4, !dbg !1237
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !1238
    #dbg_value(ptr addrspace(271) %66, !1147, !DIExpression(), !1154)
    #dbg_value(i32 0, !1149, !DIExpression(), !1154)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 2
  %68 = load i16, ptr addrspace(271) %67, align 2, !dbg !1239
  %69 = icmp eq i16 %68, 0, !dbg !1241
  br i1 %69, label %134, label %70, !dbg !1242

70:                                               ; preds = %61, %126
  %71 = phi i16 [ %127, %126 ], [ %68, %61 ]
  %72 = phi i32 [ %128, %126 ], [ 0, %61 ]
  %73 = phi i32 [ %129, %126 ], [ 0, %61 ]
    #dbg_value(i32 %72, !1150, !DIExpression(), !1154)
    #dbg_value(i32 %73, !1149, !DIExpression(), !1154)
  %74 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %66, i32 %73, !dbg !1243
  %75 = load i16, ptr addrspace(271) %74, align 4, !dbg !1246
  %76 = zext i16 %75 to i64, !dbg !1247
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 %76, !dbg !1247
  %78 = load i8, ptr %77, align 1, !dbg !1247
  %79 = icmp eq i8 %78, 0, !dbg !1248
  br i1 %79, label %126, label %80, !dbg !1249

80:                                               ; preds = %70
  %81 = icmp eq i32 %72, 0, !dbg !1250
  br i1 %81, label %82, label %115, !dbg !1253

82:                                               ; preds = %80
  %83 = load i16, ptr addrspace(271) %64, align 4, !dbg !1254
  %84 = zext i16 %83 to i32, !dbg !1256
    #dbg_value(i32 %84, !1094, !DIExpression(), !1257)
  %85 = call i32 @BtlStage_GetId() #6, !dbg !1259
  %86 = icmp eq i32 %85, 3, !dbg !1260
  br i1 %86, label %87, label %100, !dbg !1261

87:                                               ; preds = %82
  %88 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1262
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 88, !dbg !1263
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !1263
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1264
  %92 = icmp eq i32 %91, 25, !dbg !1265
  %93 = icmp eq i16 %83, 10
  %94 = and i1 %93, %92, !dbg !1266
  br i1 %94, label %100, label %95, !dbg !1266

95:                                               ; preds = %87
  %96 = icmp eq i32 %91, 22, !dbg !1267
  %97 = icmp eq i16 %83, 8
  %98 = and i1 %97, %96, !dbg !1268
  %99 = select i1 %98, i32 18, i32 %84, !dbg !1268
    #dbg_value(i32 %99, !1094, !DIExpression(), !1257)
  br label %100, !dbg !1268

100:                                              ; preds = %82, %87, %95
  %101 = phi i32 [ %84, %82 ], [ %99, %95 ], [ 19, %87 ]
    #dbg_value(i32 %101, !1094, !DIExpression(), !1257)
  call void @Dma_AddTexFlush() #6, !dbg !1269
  %102 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1270
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 88, !dbg !1271
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !1271
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1270
  call void @TexFile_UploadOne(ptr noundef %105, i32 noundef %101, i32 noundef 10752, i32 noundef 12992) #6, !dbg !1272
  %106 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1273
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 88, !dbg !1274
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !1274
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 16, !dbg !1275
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !1275
  %111 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %110, i32 %101, !dbg !1273
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 48, !dbg !1276
  %113 = load i64, ptr addrspace(271) %112, align 8, !dbg !1276
  %114 = or i64 %113, 1785624063388160, !dbg !1277
  call void @Dma_AddTex0(i64 noundef %114) #6, !dbg !1278
  br label %115, !dbg !1279

115:                                              ; preds = %100, %80
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 8, !dbg !1280
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1281
    #dbg_value(i32 %117, !1150, !DIExpression(), !1154)
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 12, !dbg !1282
  %119 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !1282
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !1283
  call void @Vu0Cur_LoadMtx(ptr noundef %120) #6, !dbg !1284
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 4, !dbg !1285
  %122 = load i8, ptr addrspace(271) %121, align 4, !dbg !1285
  %123 = uitofp i8 %122 to float, !dbg !1286
  %124 = call ptr @Vu1Pkt_CallProg7(i32 noundef %117, float noundef %123) #6, !dbg !1287
  %125 = load i16, ptr addrspace(271) %67, align 2, !dbg !1239
  br label %126, !dbg !1288

126:                                              ; preds = %70, %115
  %127 = phi i16 [ %125, %115 ], [ %71, %70 ], !dbg !1239
  %128 = phi i32 [ %117, %115 ], [ %72, %70 ], !dbg !1289
    #dbg_value(i32 %128, !1150, !DIExpression(), !1154)
  %129 = add nuw nsw i32 %73, 1, !dbg !1290
    #dbg_value(i32 %129, !1149, !DIExpression(), !1154)
  %130 = zext i16 %127 to i32, !dbg !1291
  %131 = icmp samesign ult i32 %129, %130, !dbg !1292
  br i1 %131, label %70, label %132, !dbg !1293, !llvm.loop !1294

132:                                              ; preds = %126
  %133 = load i16, ptr addrspace(271) %9, align 2, !dbg !1231
  br label %134, !dbg !1297

134:                                              ; preds = %132, %61
  %135 = phi i16 [ %133, %132 ], [ %62, %61 ], !dbg !1231
  %136 = add nuw nsw i32 %63, 1, !dbg !1297
    #dbg_value(i32 %136, !1148, !DIExpression(), !1154)
  %137 = zext i16 %135 to i32, !dbg !1298
  %138 = icmp samesign ult i32 %136, %137, !dbg !1299
  br i1 %138, label %61, label %139, !dbg !1300, !llvm.loop !1301

139:                                              ; preds = %134, %12
    #dbg_assign(i1 poison, !1304, !DIExpression(), !1151, ptr %3, !DIExpression(), !1307)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1309
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %3, ptr noundef nonnull align 16 dereferenceable(48) @__const.StgModel_SetTestDefault.pkt, i64 48, i1 false), !dbg !1310, !DIAssignID !1311
    #dbg_assign(i1 poison, !1304, !DIExpression(), !1311, ptr %3, !DIExpression(), !1307)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 48) #6, !dbg !1312
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1313
  br label %140, !dbg !1314

140:                                              ; preds = %139, %2
  %141 = phi i32 [ 0, %139 ], [ %0, %2 ]
    #dbg_value(i32 %141, !1136, !DIExpression(), !1154)
  ret i32 %141, !dbg !1315
}

; Function Attrs: noimplicitfloat
declare !dbg !1316 dso_local ptr @Vu1Pkt_LoadProg7() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_SetDrawEnv() local_unnamed_addr #0 !dbg !1165 {
  %1 = alloca [40 x i32], align 16, !DIAssignID !1317
    #dbg_assign(i1 poison, !1164, !DIExpression(), !1317, ptr %1, !DIExpression(), !1318)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !1319
  store i32 268435465, ptr %1, align 16, !dbg !1320, !DIAssignID !1321
    #dbg_assign(i32 268435465, !1164, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1321, ptr %1, !DIExpression(), !1318)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1322
  store i32 0, ptr %2, align 4, !dbg !1320, !DIAssignID !1323
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1323, ptr %2, !DIExpression(), !1318)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1322
  store i32 268435456, ptr %3, align 8, !dbg !1320, !DIAssignID !1324
    #dbg_assign(i32 268435456, !1164, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1324, ptr %3, !DIExpression(), !1318)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1322
  store i32 1342177289, ptr %4, align 4, !dbg !1320, !DIAssignID !1325
    #dbg_assign(i32 1342177289, !1164, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1325, ptr %4, !DIExpression(), !1318)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1322
  store i32 32776, ptr %5, align 16, !dbg !1320, !DIAssignID !1326
    #dbg_assign(i32 32776, !1164, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1326, ptr %5, !DIExpression(), !1318)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1322
  store i32 268435456, ptr %6, align 4, !dbg !1320, !DIAssignID !1327
    #dbg_assign(i32 268435456, !1164, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1327, ptr %6, !DIExpression(), !1318)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1322
  store i32 14, ptr %7, align 8, !dbg !1320, !DIAssignID !1328
    #dbg_assign(i32 14, !1164, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1328, ptr %7, !DIExpression(), !1318)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1322
  store i32 0, ptr %8, align 4, !dbg !1320, !DIAssignID !1329
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1329, ptr %8, !DIExpression(), !1318)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1322
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1330
  %11 = and i32 %10, 1, !dbg !1331
  %12 = icmp eq i32 %11, 0, !dbg !1332
  %13 = select i1 %12, i32 524400, i32 524288, !dbg !1333
  store i32 %13, ptr %9, align 16, !dbg !1320, !DIAssignID !1334
    #dbg_assign(i32 %13, !1164, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1334, ptr %9, !DIExpression(), !1318)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1322
  store i32 0, ptr %14, align 4, !dbg !1320, !DIAssignID !1335
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1335, ptr %14, !DIExpression(), !1318)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1322
  store i32 76, ptr %15, align 8, !dbg !1320, !DIAssignID !1336
    #dbg_assign(i32 76, !1164, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1336, ptr %15, !DIExpression(), !1318)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1322
  store i32 0, ptr %16, align 4, !dbg !1320, !DIAssignID !1337
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1337, ptr %16, !DIExpression(), !1318)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1322
  store i32 822083808, ptr %17, align 16, !dbg !1320, !DIAssignID !1338
    #dbg_assign(i32 822083808, !1164, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1338, ptr %17, !DIExpression(), !1318)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1322
  store i32 0, ptr %18, align 4, !dbg !1320, !DIAssignID !1339
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1339, ptr %18, !DIExpression(), !1318)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1322
  store i32 78, ptr %19, align 8, !dbg !1320, !DIAssignID !1340
    #dbg_assign(i32 78, !1164, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1340, ptr %19, !DIExpression(), !1318)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1322
  store i32 0, ptr %20, align 4, !dbg !1320, !DIAssignID !1341
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1341, ptr %20, !DIExpression(), !1318)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !1322
  store i32 68, ptr %21, align 16, !dbg !1320, !DIAssignID !1342
    #dbg_assign(i32 68, !1164, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1342, ptr %21, !DIExpression(), !1318)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !1322
  store i32 0, ptr %22, align 4, !dbg !1320, !DIAssignID !1343
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1343, ptr %22, !DIExpression(), !1318)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !1322
  store i32 66, ptr %23, align 8, !dbg !1320, !DIAssignID !1344
    #dbg_assign(i32 66, !1164, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1344, ptr %23, !DIExpression(), !1318)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !1322
  store i32 0, ptr %24, align 4, !dbg !1320, !DIAssignID !1345
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1345, ptr %24, !DIExpression(), !1318)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !1322
  store i32 327707, ptr %25, align 16, !dbg !1320, !DIAssignID !1346
    #dbg_assign(i32 327707, !1164, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1346, ptr %25, !DIExpression(), !1318)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !1322
  store i32 0, ptr %26, align 4, !dbg !1320, !DIAssignID !1347
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1347, ptr %26, !DIExpression(), !1318)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !1322
  store i32 71, ptr %27, align 8, !dbg !1320, !DIAssignID !1348
    #dbg_assign(i32 71, !1164, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1348, ptr %27, !DIExpression(), !1318)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !1322
  store i32 0, ptr %28, align 4, !dbg !1320, !DIAssignID !1349
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1349, ptr %28, !DIExpression(), !1318)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !1322
  store i32 96, ptr %29, align 16, !dbg !1320, !DIAssignID !1350
    #dbg_assign(i32 96, !1164, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !1350, ptr %29, !DIExpression(), !1318)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !1322
  store i32 0, ptr %30, align 4, !dbg !1320, !DIAssignID !1351
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !1351, ptr %30, !DIExpression(), !1318)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !1322
  store i32 20, ptr %31, align 8, !dbg !1320, !DIAssignID !1352
    #dbg_assign(i32 20, !1164, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !1352, ptr %31, !DIExpression(), !1318)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !1322
  store i32 0, ptr %32, align 4, !dbg !1320, !DIAssignID !1353
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !1353, ptr %32, !DIExpression(), !1318)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !1322
  store i32 0, ptr %33, align 16, !dbg !1320, !DIAssignID !1354
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1354, ptr %33, !DIExpression(), !1318)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !1322
  store i32 0, ptr %34, align 4, !dbg !1320, !DIAssignID !1355
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !1355, ptr %34, !DIExpression(), !1318)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !1322
  store i32 74, ptr %35, align 8, !dbg !1320, !DIAssignID !1356
    #dbg_assign(i32 74, !1164, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !1356, ptr %35, !DIExpression(), !1318)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !1322
  store i32 0, ptr %36, align 4, !dbg !1320, !DIAssignID !1357
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !1357, ptr %36, !DIExpression(), !1318)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !1322
  store i32 0, ptr %37, align 16, !dbg !1320, !DIAssignID !1358
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !1358, ptr %37, !DIExpression(), !1318)
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !1322
  store i32 0, ptr %38, align 4, !dbg !1320, !DIAssignID !1359
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !1359, ptr %38, !DIExpression(), !1318)
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !1322
  store i32 8, ptr %39, align 8, !dbg !1320, !DIAssignID !1360
    #dbg_assign(i32 8, !1164, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !1360, ptr %39, !DIExpression(), !1318)
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !1322
  store i32 0, ptr %40, align 4, !dbg !1320, !DIAssignID !1361
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !1361, ptr %40, !DIExpression(), !1318)
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !1322
  store i32 1, ptr %41, align 16, !dbg !1320, !DIAssignID !1362
    #dbg_assign(i32 1, !1164, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !1362, ptr %41, !DIExpression(), !1318)
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !1322
  store i32 0, ptr %42, align 4, !dbg !1320, !DIAssignID !1363
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !1363, ptr %42, !DIExpression(), !1318)
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !1322
  store i32 70, ptr %43, align 8, !dbg !1320, !DIAssignID !1364
    #dbg_assign(i32 70, !1164, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !1364, ptr %43, !DIExpression(), !1318)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !1322
  store i32 0, ptr %44, align 4, !dbg !1320, !DIAssignID !1365
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !1365, ptr %44, !DIExpression(), !1318)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 160) #6, !dbg !1366
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !1367
  ret void, !dbg !1368
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_SetTestDebris() local_unnamed_addr #0 !dbg !1219 {
  %1 = alloca [12 x i32], align 16, !DIAssignID !1369
    #dbg_assign(i1 poison, !1218, !DIExpression(), !1369, ptr %1, !DIExpression(), !1370)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !1371
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %1, ptr noundef nonnull align 16 dereferenceable(48) @__const.StgModel_SetTestDebris.pkt, i64 48, i1 false), !dbg !1372, !DIAssignID !1373
    #dbg_assign(i1 poison, !1218, !DIExpression(), !1373, ptr %1, !DIExpression(), !1370)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 48) #6, !dbg !1374
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !1375
  ret void, !dbg !1376
}

; Function Attrs: noimplicitfloat
declare !dbg !1377 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1378 dso_local ptr @Vu1Pkt_CallProg7(i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_SetTestDefault() local_unnamed_addr #0 !dbg !1305 {
  %1 = alloca [12 x i32], align 16, !DIAssignID !1381
    #dbg_assign(i1 poison, !1304, !DIExpression(), !1381, ptr %1, !DIExpression(), !1382)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !1383
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %1, ptr noundef nonnull align 16 dereferenceable(48) @__const.StgModel_SetTestDefault.pkt, i64 48, i1 false), !dbg !1384, !DIAssignID !1385
    #dbg_assign(i1 poison, !1304, !DIExpression(), !1385, ptr %1, !DIExpression(), !1382)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 48) #6, !dbg !1386
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !1387
  ret void, !dbg !1388
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_Draw(ptr noundef %0) local_unnamed_addr #0 !dbg !1389 {
  %2 = alloca [40 x i32], align 16, !DIAssignID !1447
  %3 = alloca [20 x i32], align 16, !DIAssignID !1448
  %4 = alloca [20 x i32], align 16, !DIAssignID !1449
  %5 = alloca [20 x i32], align 16, !DIAssignID !1450
  %6 = alloca [12 x i32], align 16, !DIAssignID !1451
  %7 = alloca [40 x i32], align 16, !DIAssignID !1452
  %8 = alloca %struct.Mtx44, align 4, !DIAssignID !1453
    #dbg_assign(i1 poison, !1405, !DIExpression(), !1453, ptr %8, !DIExpression(), !1454)
  %9 = alloca %struct.Mtx44, align 4, !DIAssignID !1455
    #dbg_assign(i1 poison, !1412, !DIExpression(), !1455, ptr %9, !DIExpression(), !1454)
  %10 = alloca float, align 4, !DIAssignID !1456
    #dbg_assign(i1 poison, !1416, !DIExpression(), !1456, ptr %10, !DIExpression(), !1457)
    #dbg_value(ptr %0, !1391, !DIExpression(), !1454)
    #dbg_value(i32 -1, !1393, !DIExpression(), !1454)
    #dbg_value(i32 0, !1394, !DIExpression(), !1454)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !1458
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !1458
    #dbg_value(i32 -1, !1413, !DIExpression(), !1454)
  %11 = tail call ptr @Battle_GetWork() #6, !dbg !1459
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 6640, !dbg !1461
  %13 = load i64, ptr %12, align 8, !dbg !1461
  %14 = and i64 %13, 8192, !dbg !1462
  %15 = icmp eq i64 %14, 0, !dbg !1463
  br i1 %15, label %16, label %1038, !dbg !1464

16:                                               ; preds = %1
  %17 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1465
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !1467
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1467
  %20 = and i32 %19, 1, !dbg !1468
  %21 = icmp eq i32 %20, 0, !dbg !1469
  br i1 %21, label %22, label %1038, !dbg !1470

22:                                               ; preds = %16
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 28, !dbg !1471
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !1472
    #dbg_value(ptr addrspace(271) %24, !1396, !DIExpression(), !1454)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 44, !dbg !1473
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1474
    #dbg_value(ptr addrspace(271) %26, !1392, !DIExpression(), !1454)
  %27 = tail call ptr @memset(ptr noundef nonnull @sTdVisible, i32 noundef 0, i32 noundef 8192) #6, !dbg !1475
  %28 = tail call ptr @memset(ptr noundef nonnull @sTdEligible, i32 noundef 0, i32 noundef 8192) #6, !dbg !1480
  %29 = tail call i32 @Port_TerrainSnapshot(ptr noundef nonnull @sTdVisibility) #6, !dbg !1481
  %30 = icmp eq i32 %29, 0, !dbg !1483
  br i1 %30, label %56, label %31, !dbg !1484

31:                                               ; preds = %22
  %32 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1485
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 80, !dbg !1486
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !1486
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1485
  tail call fastcc void @td_static_cell(ptr noundef %35, i32 noundef 0) #7, !dbg !1487
  %36 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1488
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 36, !dbg !1490
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !1490
  %39 = icmp eq ptr addrspace(271) %38, null, !dbg !1491
  br i1 %39, label %56, label %40, !dbg !1492

40:                                               ; preds = %31
    #dbg_value(i32 0, !1478, !DIExpression(), !1493)
  %41 = load i32, ptr addrspace(271) %38, align 4, !dbg !1494
  %42 = icmp eq i32 %41, 0, !dbg !1496
  br i1 %42, label %56, label %43, !dbg !1497

43:                                               ; preds = %40, %43
  %44 = phi ptr addrspace(271) [ %53, %43 ], [ %38, %40 ]
  %45 = phi i32 [ %50, %43 ], [ 0, %40 ]
    #dbg_value(i32 %45, !1478, !DIExpression(), !1493)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !1498
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !1498
  %48 = getelementptr inbounds nuw %struct.StgMPart, ptr addrspace(271) %47, i32 %45, !dbg !1499
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1500
  tail call fastcc void @td_static_part(ptr noundef %49) #7, !dbg !1501
  %50 = add nuw nsw i32 %45, 1, !dbg !1502
    #dbg_value(i32 %50, !1478, !DIExpression(), !1493)
  %51 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1503
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 36, !dbg !1504
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1504
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1494
  %55 = icmp ult i32 %50, %54, !dbg !1505
  br i1 %55, label %43, label %56, !dbg !1506, !llvm.loop !1507

56:                                               ; preds = %43, %22, %31, %40
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !1510
  store float 0.000000e+00, ptr %10, align 4, !dbg !1511, !DIAssignID !1512
    #dbg_assign(float 0.000000e+00, !1416, !DIExpression(), !1512, ptr %10, !DIExpression(), !1457)
  %57 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %10) #6, !dbg !1513
    #dbg_value(i32 %57, !1418, !DIExpression(), !1457)
    #dbg_value(ptr poison, !1419, !DIExpression(), !1514)
  %58 = call float @BtlStage_GetRadius() #6, !dbg !1515
    #dbg_value(float %58, !1422, !DIExpression(), !1514)
  %59 = load float, ptr %10, align 4, !dbg !1516
    #dbg_value(float %59, !1423, !DIExpression(), !1514)
    #dbg_value(i32 %57, !1424, !DIExpression(), !1514)
  %60 = call i32 @BtlStage_GetId() #6, !dbg !1517
    #dbg_value(i32 %60, !1425, !DIExpression(), !1514)
    #dbg_value(i32 %60, !1518, !DIExpression(), !1528)
    #dbg_value(i32 %57, !1524, !DIExpression(), !1528)
    #dbg_value(float %59, !1525, !DIExpression(), !1528)
    #dbg_value(float %58, !1526, !DIExpression(), !1528)
    #dbg_value(ptr poison, !1527, !DIExpression(), !1528)
  %61 = icmp eq i32 %60, 3, !dbg !1530
  br i1 %61, label %62, label %67, !dbg !1532

62:                                               ; preds = %56
  %63 = fcmp oeq float %58, 1.200000e+03, !dbg !1533
  %64 = select i1 %63, float 3.000000e+01, float 6.000000e+01, !dbg !1536
  %65 = fcmp oeq float %58, 4.800000e+03, !dbg !1537
  %66 = select i1 %65, float 1.200000e+02, float %64, !dbg !1539
  br label %69, !dbg !1540

67:                                               ; preds = %56
  %68 = icmp eq i32 %57, 0, !dbg !1541
  br i1 %68, label %78, label %69, !dbg !1543

69:                                               ; preds = %67, %62
  %70 = phi float [ %66, %62 ], [ %59, %67 ]
    #dbg_value(float %70, !1414, !DIExpression(), !1544)
  %71 = call i32 @__fpclassifyf(float noundef %70) #6, !dbg !1545
  %72 = and i32 %71, 256, !dbg !1546
  %73 = icmp eq i32 %72, 0, !dbg !1547
  br i1 %73, label %74, label %78, !dbg !1548

74:                                               ; preds = %69
  %75 = call float @Port_fabsf(float noundef %70) #6, !dbg !1549
  %76 = fcmp olt float %75, 1.000000e+06, !dbg !1550
  %77 = zext i1 %76 to i32, !dbg !1551
  br label %78

78:                                               ; preds = %67, %74, %69
  %79 = phi float [ %70, %69 ], [ %70, %74 ], [ undef, %67 ]
  %80 = phi i32 [ 0, %69 ], [ %77, %74 ], [ 0, %67 ], !dbg !1457
  store i32 %80, ptr @sLiquidActive, align 4, !dbg !1552
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !1553
  %81 = call i32 @BtlStage_GetId() #6, !dbg !1554
  %82 = icmp eq i32 %81, 3, !dbg !1555
  br i1 %82, label %83, label %87, !dbg !1556

83:                                               ; preds = %78
  %84 = call i32 @Battle_IsSplitScreen() #6, !dbg !1557
  %85 = icmp eq i32 %84, 0, !dbg !1557
  %86 = select i1 %85, i32 10, i32 8, !dbg !1557
  br label %87, !dbg !1554

87:                                               ; preds = %78, %83
  %88 = phi i32 [ %86, %83 ], [ -1, %78 ], !dbg !1558
  store i32 %88, ptr @sLiquidLavaTexture, align 4, !dbg !1559
  %89 = load i32, ptr @sLiquidActive, align 4, !dbg !1560
  %90 = icmp eq i32 %89, 0, !dbg !1561
  br i1 %90, label %149, label %91, !dbg !1562

91:                                               ; preds = %87
  %92 = fmul float %79, 1.000000e+02, !dbg !1563
  %93 = fptosi float %92 to i32, !dbg !1564
  %94 = and i32 %93, 268435455, !dbg !1565
  %95 = or disjoint i32 %94, 1610612736, !dbg !1566
  call void @Port_GsMarker(i32 noundef %95) #6, !dbg !1567
    #dbg_value(i32 2, !1426, !DIExpression(), !1568)
  %96 = load i32, ptr @sLiquidLavaTexture, align 4
  br label %97, !dbg !1569

97:                                               ; preds = %91, %146
  %98 = phi i32 [ 2, %91 ], [ %147, %146 ]
    #dbg_value(i32 %98, !1426, !DIExpression(), !1568)
  %99 = getelementptr inbounds nuw %struct.StgMGroup, ptr addrspace(271) %24, i32 %98
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 2
    #dbg_value(i32 0, !1429, !DIExpression(), !1568)
  %101 = load i16, ptr addrspace(271) %100, align 2, !dbg !1570
  %102 = icmp eq i16 %101, 0, !dbg !1571
  br i1 %102, label %146, label %103, !dbg !1572

103:                                              ; preds = %97
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 4
  %105 = icmp ne i32 %98, 2
  br label %106, !dbg !1572

106:                                              ; preds = %103, %141
  %107 = phi i16 [ %101, %103 ], [ %142, %141 ]
  %108 = phi i32 [ 0, %103 ], [ %143, %141 ]
    #dbg_value(i32 %108, !1429, !DIExpression(), !1568)
  %109 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !1573
  %110 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %109, i32 %108, !dbg !1574
    #dbg_value(ptr addrspace(271) %110, !1431, !DIExpression(), !1575)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 8, !dbg !1576
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !1576
  %113 = icmp eq ptr addrspace(271) %112, null, !dbg !1578
  br i1 %113, label %114, label %122, !dbg !1579

114:                                              ; preds = %106
  %115 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTdVisibility, i64 4), align 4, !dbg !1580
  %116 = icmp eq i32 %115, 0, !dbg !1581
  br i1 %116, label %141, label %117, !dbg !1582

117:                                              ; preds = %114
  %118 = load i16, ptr addrspace(271) %110, align 4, !dbg !1583
  %119 = zext i16 %118 to i32, !dbg !1584
    #dbg_value(i32 %98, !1585, !DIExpression(), !1591)
    #dbg_value(i32 %119, !1590, !DIExpression(), !1591)
  %120 = icmp ne i32 %96, %119, !dbg !1593
  %121 = select i1 %105, i1 true, i1 %120, !dbg !1594
  br i1 %121, label %141, label %122, !dbg !1595

122:                                              ; preds = %117, %106
    #dbg_value(i32 0, !1430, !DIExpression(), !1568)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 2
  %124 = load i16, ptr addrspace(271) %123, align 2, !dbg !1596
  %125 = icmp eq i16 %124, 0, !dbg !1599
  br i1 %125, label %141, label %126, !dbg !1600

126:                                              ; preds = %122
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 4
  br label %128, !dbg !1600

128:                                              ; preds = %126, %128
  %129 = phi i32 [ 0, %126 ], [ %135, %128 ]
    #dbg_value(i32 %129, !1430, !DIExpression(), !1568)
  %130 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !1601
  %131 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %130, i32 %129, !dbg !1602
  %132 = load i16, ptr addrspace(271) %131, align 4, !dbg !1603
  %133 = zext i16 %132 to i32, !dbg !1604
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %133, !dbg !1604
  store i8 1, ptr addrspace(271) %134, align 1, !dbg !1605
  %135 = add nuw nsw i32 %129, 1, !dbg !1606
    #dbg_value(i32 %135, !1430, !DIExpression(), !1568)
  %136 = load i16, ptr addrspace(271) %123, align 2, !dbg !1596
  %137 = zext i16 %136 to i32, !dbg !1607
  %138 = icmp samesign ult i32 %135, %137, !dbg !1608
  br i1 %138, label %128, label %139, !dbg !1609, !llvm.loop !1610

139:                                              ; preds = %128
  %140 = load i16, ptr addrspace(271) %100, align 2, !dbg !1570
  br label %141, !dbg !1613

141:                                              ; preds = %139, %122, %117, %114
  %142 = phi i16 [ %140, %139 ], [ %107, %122 ], [ %107, %117 ], [ %107, %114 ], !dbg !1570
  %143 = add nuw nsw i32 %108, 1, !dbg !1613
    #dbg_value(i32 %143, !1429, !DIExpression(), !1568)
  %144 = zext i16 %142 to i32, !dbg !1614
  %145 = icmp samesign ult i32 %143, %144, !dbg !1615
  br i1 %145, label %106, label %146, !dbg !1616, !llvm.loop !1617

146:                                              ; preds = %141, %97
  %147 = add nuw nsw i32 %98, 1, !dbg !1620
    #dbg_value(i32 %147, !1426, !DIExpression(), !1568)
  %148 = icmp eq i32 %147, 6, !dbg !1621
  br i1 %148, label %150, label %97, !dbg !1622, !llvm.loop !1623

149:                                              ; preds = %87
  call void @Port_GsMarker(i32 noundef 32004) #6, !dbg !1626
  br label %150

150:                                              ; preds = %146, %149
    #dbg_assign(i1 poison, !1164, !DIExpression(), !1452, ptr %7, !DIExpression(), !1627)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !1629
  store i32 268435465, ptr %7, align 16, !dbg !1630, !DIAssignID !1631
    #dbg_assign(i32 268435465, !1164, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1631, ptr %7, !DIExpression(), !1627)
  %151 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1632
  store i32 0, ptr %151, align 4, !dbg !1630, !DIAssignID !1633
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1633, ptr %151, !DIExpression(), !1627)
  %152 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1632
  store i32 268435456, ptr %152, align 8, !dbg !1630, !DIAssignID !1634
    #dbg_assign(i32 268435456, !1164, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1634, ptr %152, !DIExpression(), !1627)
  %153 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !1632
  store i32 1342177289, ptr %153, align 4, !dbg !1630, !DIAssignID !1635
    #dbg_assign(i32 1342177289, !1164, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1635, ptr %153, !DIExpression(), !1627)
  %154 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !1632
  store i32 32776, ptr %154, align 16, !dbg !1630, !DIAssignID !1636
    #dbg_assign(i32 32776, !1164, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1636, ptr %154, !DIExpression(), !1627)
  %155 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !1632
  store i32 268435456, ptr %155, align 4, !dbg !1630, !DIAssignID !1637
    #dbg_assign(i32 268435456, !1164, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1637, ptr %155, !DIExpression(), !1627)
  %156 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !1632
  store i32 14, ptr %156, align 8, !dbg !1630, !DIAssignID !1638
    #dbg_assign(i32 14, !1164, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1638, ptr %156, !DIExpression(), !1627)
  %157 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !1632
  store i32 0, ptr %157, align 4, !dbg !1630, !DIAssignID !1639
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1639, ptr %157, !DIExpression(), !1627)
  %158 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !1632
  %159 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1640
  %160 = and i32 %159, 1, !dbg !1641
  %161 = icmp eq i32 %160, 0, !dbg !1642
  %162 = select i1 %161, i32 524400, i32 524288, !dbg !1643
  store i32 %162, ptr %158, align 16, !dbg !1630, !DIAssignID !1644
    #dbg_assign(i32 %162, !1164, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1644, ptr %158, !DIExpression(), !1627)
  %163 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !1632
  store i32 0, ptr %163, align 4, !dbg !1630, !DIAssignID !1645
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1645, ptr %163, !DIExpression(), !1627)
  %164 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !1632
  store i32 76, ptr %164, align 8, !dbg !1630, !DIAssignID !1646
    #dbg_assign(i32 76, !1164, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1646, ptr %164, !DIExpression(), !1627)
  %165 = getelementptr inbounds nuw i8, ptr %7, i64 44, !dbg !1632
  store i32 0, ptr %165, align 4, !dbg !1630, !DIAssignID !1647
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1647, ptr %165, !DIExpression(), !1627)
  %166 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !1632
  store i32 822083808, ptr %166, align 16, !dbg !1630, !DIAssignID !1648
    #dbg_assign(i32 822083808, !1164, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1648, ptr %166, !DIExpression(), !1627)
  %167 = getelementptr inbounds nuw i8, ptr %7, i64 52, !dbg !1632
  store i32 0, ptr %167, align 4, !dbg !1630, !DIAssignID !1649
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1649, ptr %167, !DIExpression(), !1627)
  %168 = getelementptr inbounds nuw i8, ptr %7, i64 56, !dbg !1632
  store i32 78, ptr %168, align 8, !dbg !1630, !DIAssignID !1650
    #dbg_assign(i32 78, !1164, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1650, ptr %168, !DIExpression(), !1627)
  %169 = getelementptr inbounds nuw i8, ptr %7, i64 60, !dbg !1632
  store i32 0, ptr %169, align 4, !dbg !1630, !DIAssignID !1651
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1651, ptr %169, !DIExpression(), !1627)
  %170 = getelementptr inbounds nuw i8, ptr %7, i64 64, !dbg !1632
  store i32 68, ptr %170, align 16, !dbg !1630, !DIAssignID !1652
    #dbg_assign(i32 68, !1164, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1652, ptr %170, !DIExpression(), !1627)
  %171 = getelementptr inbounds nuw i8, ptr %7, i64 68, !dbg !1632
  store i32 0, ptr %171, align 4, !dbg !1630, !DIAssignID !1653
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1653, ptr %171, !DIExpression(), !1627)
  %172 = getelementptr inbounds nuw i8, ptr %7, i64 72, !dbg !1632
  store i32 66, ptr %172, align 8, !dbg !1630, !DIAssignID !1654
    #dbg_assign(i32 66, !1164, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1654, ptr %172, !DIExpression(), !1627)
  %173 = getelementptr inbounds nuw i8, ptr %7, i64 76, !dbg !1632
  store i32 0, ptr %173, align 4, !dbg !1630, !DIAssignID !1655
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1655, ptr %173, !DIExpression(), !1627)
  %174 = getelementptr inbounds nuw i8, ptr %7, i64 80, !dbg !1632
  store i32 327707, ptr %174, align 16, !dbg !1630, !DIAssignID !1656
    #dbg_assign(i32 327707, !1164, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1656, ptr %174, !DIExpression(), !1627)
  %175 = getelementptr inbounds nuw i8, ptr %7, i64 84, !dbg !1632
  store i32 0, ptr %175, align 4, !dbg !1630, !DIAssignID !1657
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1657, ptr %175, !DIExpression(), !1627)
  %176 = getelementptr inbounds nuw i8, ptr %7, i64 88, !dbg !1632
  store i32 71, ptr %176, align 8, !dbg !1630, !DIAssignID !1658
    #dbg_assign(i32 71, !1164, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1658, ptr %176, !DIExpression(), !1627)
  %177 = getelementptr inbounds nuw i8, ptr %7, i64 92, !dbg !1632
  store i32 0, ptr %177, align 4, !dbg !1630, !DIAssignID !1659
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1659, ptr %177, !DIExpression(), !1627)
  %178 = getelementptr inbounds nuw i8, ptr %7, i64 96, !dbg !1632
  store i32 96, ptr %178, align 16, !dbg !1630, !DIAssignID !1660
    #dbg_assign(i32 96, !1164, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !1660, ptr %178, !DIExpression(), !1627)
  %179 = getelementptr inbounds nuw i8, ptr %7, i64 100, !dbg !1632
  store i32 0, ptr %179, align 4, !dbg !1630, !DIAssignID !1661
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !1661, ptr %179, !DIExpression(), !1627)
  %180 = getelementptr inbounds nuw i8, ptr %7, i64 104, !dbg !1632
  store i32 20, ptr %180, align 8, !dbg !1630, !DIAssignID !1662
    #dbg_assign(i32 20, !1164, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !1662, ptr %180, !DIExpression(), !1627)
  %181 = getelementptr inbounds nuw i8, ptr %7, i64 108, !dbg !1632
  store i32 0, ptr %181, align 4, !dbg !1630, !DIAssignID !1663
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !1663, ptr %181, !DIExpression(), !1627)
  %182 = getelementptr inbounds nuw i8, ptr %7, i64 112, !dbg !1632
  store i32 0, ptr %182, align 16, !dbg !1630, !DIAssignID !1664
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1664, ptr %182, !DIExpression(), !1627)
  %183 = getelementptr inbounds nuw i8, ptr %7, i64 116, !dbg !1632
  store i32 0, ptr %183, align 4, !dbg !1630, !DIAssignID !1665
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !1665, ptr %183, !DIExpression(), !1627)
  %184 = getelementptr inbounds nuw i8, ptr %7, i64 120, !dbg !1632
  store i32 74, ptr %184, align 8, !dbg !1630, !DIAssignID !1666
    #dbg_assign(i32 74, !1164, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !1666, ptr %184, !DIExpression(), !1627)
  %185 = getelementptr inbounds nuw i8, ptr %7, i64 124, !dbg !1632
  store i32 0, ptr %185, align 4, !dbg !1630, !DIAssignID !1667
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !1667, ptr %185, !DIExpression(), !1627)
  %186 = getelementptr inbounds nuw i8, ptr %7, i64 128, !dbg !1632
  store i32 0, ptr %186, align 16, !dbg !1630, !DIAssignID !1668
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !1668, ptr %186, !DIExpression(), !1627)
  %187 = getelementptr inbounds nuw i8, ptr %7, i64 132, !dbg !1632
  store i32 0, ptr %187, align 4, !dbg !1630, !DIAssignID !1669
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !1669, ptr %187, !DIExpression(), !1627)
  %188 = getelementptr inbounds nuw i8, ptr %7, i64 136, !dbg !1632
  store i32 8, ptr %188, align 8, !dbg !1630, !DIAssignID !1670
    #dbg_assign(i32 8, !1164, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !1670, ptr %188, !DIExpression(), !1627)
  %189 = getelementptr inbounds nuw i8, ptr %7, i64 140, !dbg !1632
  store i32 0, ptr %189, align 4, !dbg !1630, !DIAssignID !1671
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !1671, ptr %189, !DIExpression(), !1627)
  %190 = getelementptr inbounds nuw i8, ptr %7, i64 144, !dbg !1632
  store i32 1, ptr %190, align 16, !dbg !1630, !DIAssignID !1672
    #dbg_assign(i32 1, !1164, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !1672, ptr %190, !DIExpression(), !1627)
  %191 = getelementptr inbounds nuw i8, ptr %7, i64 148, !dbg !1632
  store i32 0, ptr %191, align 4, !dbg !1630, !DIAssignID !1673
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !1673, ptr %191, !DIExpression(), !1627)
  %192 = getelementptr inbounds nuw i8, ptr %7, i64 152, !dbg !1632
  store i32 70, ptr %192, align 8, !dbg !1630, !DIAssignID !1674
    #dbg_assign(i32 70, !1164, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !1674, ptr %192, !DIExpression(), !1627)
  %193 = getelementptr inbounds nuw i8, ptr %7, i64 156, !dbg !1632
  store i32 0, ptr %193, align 4, !dbg !1630, !DIAssignID !1675
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !1675, ptr %193, !DIExpression(), !1627)
  call void @Dma_AddData(ptr noundef nonnull %7, i32 noundef 160) #6, !dbg !1676
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !1677
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2, !dbg !1678
  %195 = load i16, ptr addrspace(271) %194, align 2, !dbg !1678
  %196 = icmp eq i16 %195, 0, !dbg !1680
  br i1 %196, label %282, label %197, !dbg !1681

197:                                              ; preds = %150
    #dbg_value(i32 0, !1393, !DIExpression(), !1454)
  %198 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1682
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 256, !dbg !1684
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !1685
  call void @Vu1Pkt_LoadProg4(ptr noundef %200) #6, !dbg !1686
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !1687
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !1688
    #dbg_value(ptr addrspace(271) %202, !1397, !DIExpression(), !1454)
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #6, !dbg !1689
    #dbg_value(i32 0, !1401, !DIExpression(), !1454)
  %203 = load i16, ptr addrspace(271) %194, align 2, !dbg !1690
  %204 = icmp eq i16 %203, 0, !dbg !1692
  br i1 %204, label %281, label %205, !dbg !1693

205:                                              ; preds = %197, %276
  %206 = phi i16 [ %277, %276 ], [ %203, %197 ]
  %207 = phi i32 [ %278, %276 ], [ 0, %197 ]
    #dbg_value(i32 %207, !1401, !DIExpression(), !1454)
    #dbg_value(i32 0, !1404, !DIExpression(), !1454)
  %208 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %202, i32 %207, !dbg !1694
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 4, !dbg !1696
  %210 = load ptr addrspace(271), ptr addrspace(271) %209, align 4, !dbg !1697
    #dbg_value(ptr addrspace(271) %210, !1398, !DIExpression(), !1454)
    #dbg_value(i32 0, !1402, !DIExpression(), !1454)
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 2
  %212 = load i16, ptr addrspace(271) %211, align 2, !dbg !1698
  %213 = icmp eq i16 %212, 0, !dbg !1700
  br i1 %213, label %276, label %214, !dbg !1701

214:                                              ; preds = %205, %268
  %215 = phi i16 [ %269, %268 ], [ %212, %205 ]
  %216 = phi i32 [ %271, %268 ], [ 0, %205 ]
  %217 = phi i32 [ %270, %268 ], [ 0, %205 ]
    #dbg_value(i32 %216, !1402, !DIExpression(), !1454)
    #dbg_value(i32 %217, !1404, !DIExpression(), !1454)
  %218 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %210, i32 %216, !dbg !1702
  %219 = load i16, ptr addrspace(271) %218, align 4, !dbg !1705
  %220 = zext i16 %219 to i32, !dbg !1706
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %220, !dbg !1706
  %222 = load i8, ptr addrspace(271) %221, align 1, !dbg !1706
  %223 = icmp eq i8 %222, 0, !dbg !1707
  br i1 %223, label %268, label %224, !dbg !1708

224:                                              ; preds = %214
  %225 = icmp eq i32 %217, 0, !dbg !1709
  br i1 %225, label %226, label %261, !dbg !1712

226:                                              ; preds = %224
  %227 = load i16, ptr addrspace(271) %208, align 4, !dbg !1713
  %228 = zext i16 %227 to i32, !dbg !1715
    #dbg_value(i32 %228, !1094, !DIExpression(), !1716)
  %229 = call i32 @BtlStage_GetId() #6, !dbg !1718
  %230 = icmp eq i32 %229, 3, !dbg !1719
  br i1 %230, label %231, label %244, !dbg !1720

231:                                              ; preds = %226
  %232 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1721
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 88, !dbg !1722
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !1722
  %235 = load i32, ptr addrspace(271) %234, align 4, !dbg !1723
  %236 = icmp eq i32 %235, 25, !dbg !1724
  %237 = icmp eq i16 %227, 10
  %238 = and i1 %237, %236, !dbg !1725
  br i1 %238, label %244, label %239, !dbg !1725

239:                                              ; preds = %231
  %240 = icmp eq i32 %235, 22, !dbg !1726
  %241 = icmp eq i16 %227, 8
  %242 = and i1 %241, %240, !dbg !1727
  %243 = select i1 %242, i32 18, i32 %228, !dbg !1727
    #dbg_value(i32 %243, !1094, !DIExpression(), !1716)
  br label %244, !dbg !1727

244:                                              ; preds = %226, %231, %239
  %245 = phi i32 [ %228, %226 ], [ %243, %239 ], [ 19, %231 ]
    #dbg_value(i32 %245, !1094, !DIExpression(), !1716)
  call void @Dma_AddTexFlush() #6, !dbg !1728
  %246 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1729
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 88, !dbg !1730
  %248 = load ptr addrspace(271), ptr addrspace(271) %247, align 4, !dbg !1730
  %249 = addrspacecast ptr addrspace(271) %248 to ptr, !dbg !1729
  call void @TexFile_UploadOne(ptr noundef %249, i32 noundef %245, i32 noundef 10752, i32 noundef 12992) #6, !dbg !1731
  %250 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1732
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 88, !dbg !1733
  %252 = load ptr addrspace(271), ptr addrspace(271) %251, align 4, !dbg !1733
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 16, !dbg !1734
  %254 = load ptr addrspace(271), ptr addrspace(271) %253, align 4, !dbg !1734
  %255 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %254, i32 %245, !dbg !1732
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 48, !dbg !1735
  %257 = load i64, ptr addrspace(271) %256, align 8, !dbg !1735
  %258 = or i64 %257, 1785624063388160, !dbg !1736
  call void @Dma_AddTex0(i64 noundef %258) #6, !dbg !1737
  %259 = load i16, ptr addrspace(271) %218, align 4, !dbg !1738
  %260 = zext i16 %259 to i32, !dbg !1739
  br label %261, !dbg !1740

261:                                              ; preds = %244, %224
  %262 = phi i32 [ %260, %244 ], [ %220, %224 ], !dbg !1739
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 8, !dbg !1741
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !1742
    #dbg_value(i32 %264, !1404, !DIExpression(), !1454)
  %265 = load i16, ptr addrspace(271) %208, align 4, !dbg !1743
  %266 = zext i16 %265 to i32, !dbg !1744
  call fastcc void @td_group_call4(i32 noundef %264, i32 noundef %262, i32 noundef 0, i32 noundef %266) #7, !dbg !1745
  %267 = load i16, ptr addrspace(271) %211, align 2, !dbg !1698
  br label %268, !dbg !1746

268:                                              ; preds = %214, %261
  %269 = phi i16 [ %267, %261 ], [ %215, %214 ], !dbg !1698
  %270 = phi i32 [ %264, %261 ], [ %217, %214 ], !dbg !1747
    #dbg_value(i32 %270, !1404, !DIExpression(), !1454)
  %271 = add nuw nsw i32 %216, 1, !dbg !1748
    #dbg_value(i32 %271, !1402, !DIExpression(), !1454)
  %272 = zext i16 %269 to i32, !dbg !1749
  %273 = icmp samesign ult i32 %271, %272, !dbg !1750
  br i1 %273, label %214, label %274, !dbg !1751, !llvm.loop !1752

274:                                              ; preds = %268
  %275 = load i16, ptr addrspace(271) %194, align 2, !dbg !1690
  br label %276, !dbg !1755

276:                                              ; preds = %274, %205
  %277 = phi i16 [ %275, %274 ], [ %206, %205 ], !dbg !1690
  %278 = add nuw nsw i32 %207, 1, !dbg !1755
    #dbg_value(i32 %278, !1401, !DIExpression(), !1454)
  %279 = zext i16 %277 to i32, !dbg !1756
  %280 = icmp samesign ult i32 %278, %279, !dbg !1757
  br i1 %280, label %205, label %281, !dbg !1758, !llvm.loop !1759

281:                                              ; preds = %276, %197
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #6, !dbg !1762
  br label %282, !dbg !1763

282:                                              ; preds = %281, %150
  %283 = phi i32 [ 0, %281 ], [ -1, %150 ], !dbg !1454
    #dbg_value(i32 %283, !1393, !DIExpression(), !1454)
  %284 = call ptr @Battle_GetWork() #6, !dbg !1764
  %285 = getelementptr inbounds nuw i8, ptr %284, i64 6640, !dbg !1766
  %286 = load i64, ptr %285, align 8, !dbg !1766
  %287 = and i64 %286, 36028797018963968, !dbg !1767
  %288 = icmp eq i64 %287, 0, !dbg !1768
  br i1 %288, label %289, label %290, !dbg !1769

289:                                              ; preds = %282
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #6, !dbg !1770
  call void @EftStageScroll_Draw() #6, !dbg !1772
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #6, !dbg !1773
  br label %290, !dbg !1774

290:                                              ; preds = %289, %282
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 10, !dbg !1775
  %292 = load i16, ptr addrspace(271) %291, align 2, !dbg !1775
  %293 = icmp eq i16 %292, 0, !dbg !1777
  br i1 %293, label %380, label %294, !dbg !1778

294:                                              ; preds = %290
  br i1 %196, label %295, label %299, !dbg !1779

295:                                              ; preds = %294
    #dbg_value(i32 0, !1393, !DIExpression(), !1454)
  %296 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1782
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 256, !dbg !1784
  %298 = addrspacecast ptr addrspace(271) %297 to ptr, !dbg !1785
  call void @Vu1Pkt_LoadProg4(ptr noundef %298) #6, !dbg !1786
  br label %299, !dbg !1787

299:                                              ; preds = %295, %294
    #dbg_value(i32 0, !1393, !DIExpression(), !1454)
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !1788
  %301 = load ptr addrspace(271), ptr addrspace(271) %300, align 4, !dbg !1789
    #dbg_value(ptr addrspace(271) %301, !1397, !DIExpression(), !1454)
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #6, !dbg !1790
    #dbg_value(i32 0, !1401, !DIExpression(), !1454)
  %302 = load i16, ptr addrspace(271) %291, align 2, !dbg !1791
  %303 = icmp eq i16 %302, 0, !dbg !1793
  br i1 %303, label %380, label %304, !dbg !1794

304:                                              ; preds = %299, %375
  %305 = phi i16 [ %376, %375 ], [ %302, %299 ]
  %306 = phi i32 [ %377, %375 ], [ 0, %299 ]
    #dbg_value(i32 %306, !1401, !DIExpression(), !1454)
    #dbg_value(i32 0, !1404, !DIExpression(), !1454)
  %307 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %301, i32 %306, !dbg !1795
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 4, !dbg !1797
  %309 = load ptr addrspace(271), ptr addrspace(271) %308, align 4, !dbg !1798
    #dbg_value(ptr addrspace(271) %309, !1398, !DIExpression(), !1454)
    #dbg_value(i32 0, !1402, !DIExpression(), !1454)
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 2
  %311 = load i16, ptr addrspace(271) %310, align 2, !dbg !1799
  %312 = icmp eq i16 %311, 0, !dbg !1801
  br i1 %312, label %375, label %313, !dbg !1802

313:                                              ; preds = %304, %367
  %314 = phi i16 [ %368, %367 ], [ %311, %304 ]
  %315 = phi i32 [ %370, %367 ], [ 0, %304 ]
  %316 = phi i32 [ %369, %367 ], [ 0, %304 ]
    #dbg_value(i32 %315, !1402, !DIExpression(), !1454)
    #dbg_value(i32 %316, !1404, !DIExpression(), !1454)
  %317 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %309, i32 %315, !dbg !1803
  %318 = load i16, ptr addrspace(271) %317, align 4, !dbg !1806
  %319 = zext i16 %318 to i32, !dbg !1807
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %319, !dbg !1807
  %321 = load i8, ptr addrspace(271) %320, align 1, !dbg !1807
  %322 = icmp eq i8 %321, 0, !dbg !1808
  br i1 %322, label %367, label %323, !dbg !1809

323:                                              ; preds = %313
  %324 = icmp eq i32 %316, 0, !dbg !1810
  br i1 %324, label %325, label %360, !dbg !1813

325:                                              ; preds = %323
  %326 = load i16, ptr addrspace(271) %307, align 4, !dbg !1814
  %327 = zext i16 %326 to i32, !dbg !1816
    #dbg_value(i32 %327, !1094, !DIExpression(), !1817)
  %328 = call i32 @BtlStage_GetId() #6, !dbg !1819
  %329 = icmp eq i32 %328, 3, !dbg !1820
  br i1 %329, label %330, label %343, !dbg !1821

330:                                              ; preds = %325
  %331 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1822
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 88, !dbg !1823
  %333 = load ptr addrspace(271), ptr addrspace(271) %332, align 4, !dbg !1823
  %334 = load i32, ptr addrspace(271) %333, align 4, !dbg !1824
  %335 = icmp eq i32 %334, 25, !dbg !1825
  %336 = icmp eq i16 %326, 10
  %337 = and i1 %336, %335, !dbg !1826
  br i1 %337, label %343, label %338, !dbg !1826

338:                                              ; preds = %330
  %339 = icmp eq i32 %334, 22, !dbg !1827
  %340 = icmp eq i16 %326, 8
  %341 = and i1 %340, %339, !dbg !1828
  %342 = select i1 %341, i32 18, i32 %327, !dbg !1828
    #dbg_value(i32 %342, !1094, !DIExpression(), !1817)
  br label %343, !dbg !1828

343:                                              ; preds = %325, %330, %338
  %344 = phi i32 [ %327, %325 ], [ %342, %338 ], [ 19, %330 ]
    #dbg_value(i32 %344, !1094, !DIExpression(), !1817)
  call void @Dma_AddTexFlush() #6, !dbg !1829
  %345 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1830
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 88, !dbg !1831
  %347 = load ptr addrspace(271), ptr addrspace(271) %346, align 4, !dbg !1831
  %348 = addrspacecast ptr addrspace(271) %347 to ptr, !dbg !1830
  call void @TexFile_UploadOne(ptr noundef %348, i32 noundef %344, i32 noundef 10752, i32 noundef 12992) #6, !dbg !1832
  %349 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1833
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 88, !dbg !1834
  %351 = load ptr addrspace(271), ptr addrspace(271) %350, align 4, !dbg !1834
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 16, !dbg !1835
  %353 = load ptr addrspace(271), ptr addrspace(271) %352, align 4, !dbg !1835
  %354 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %353, i32 %344, !dbg !1833
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %354, i32 48, !dbg !1836
  %356 = load i64, ptr addrspace(271) %355, align 8, !dbg !1836
  %357 = or i64 %356, 1785624063388160, !dbg !1837
  call void @Dma_AddTex0(i64 noundef %357) #6, !dbg !1838
  %358 = load i16, ptr addrspace(271) %317, align 4, !dbg !1839
  %359 = zext i16 %358 to i32, !dbg !1840
  br label %360, !dbg !1841

360:                                              ; preds = %343, %323
  %361 = phi i32 [ %359, %343 ], [ %319, %323 ], !dbg !1840
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 8, !dbg !1842
  %363 = load i32, ptr addrspace(271) %362, align 4, !dbg !1843
    #dbg_value(i32 %363, !1404, !DIExpression(), !1454)
  %364 = load i16, ptr addrspace(271) %307, align 4, !dbg !1844
  %365 = zext i16 %364 to i32, !dbg !1845
  call fastcc void @td_group_call4(i32 noundef %363, i32 noundef %361, i32 noundef 1, i32 noundef %365) #7, !dbg !1846
  %366 = load i16, ptr addrspace(271) %310, align 2, !dbg !1799
  br label %367, !dbg !1847

367:                                              ; preds = %313, %360
  %368 = phi i16 [ %366, %360 ], [ %314, %313 ], !dbg !1799
  %369 = phi i32 [ %363, %360 ], [ %316, %313 ], !dbg !1848
    #dbg_value(i32 %369, !1404, !DIExpression(), !1454)
  %370 = add nuw nsw i32 %315, 1, !dbg !1849
    #dbg_value(i32 %370, !1402, !DIExpression(), !1454)
  %371 = zext i16 %368 to i32, !dbg !1850
  %372 = icmp samesign ult i32 %370, %371, !dbg !1851
  br i1 %372, label %313, label %373, !dbg !1852, !llvm.loop !1853

373:                                              ; preds = %367
  %374 = load i16, ptr addrspace(271) %291, align 2, !dbg !1791
  br label %375, !dbg !1856

375:                                              ; preds = %373, %304
  %376 = phi i16 [ %374, %373 ], [ %305, %304 ], !dbg !1791
  %377 = add nuw nsw i32 %306, 1, !dbg !1856
    #dbg_value(i32 %377, !1401, !DIExpression(), !1454)
  %378 = zext i16 %376 to i32, !dbg !1857
  %379 = icmp samesign ult i32 %377, %378, !dbg !1858
  br i1 %379, label %304, label %380, !dbg !1859, !llvm.loop !1860

380:                                              ; preds = %375, %299, %290
  %381 = phi i32 [ %283, %290 ], [ 0, %299 ], [ 0, %375 ], !dbg !1454
    #dbg_value(i32 %381, !1393, !DIExpression(), !1454)
    #dbg_assign(i1 poison, !1863, !DIExpression(), !1451, ptr %6, !DIExpression(), !1866)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !1868
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %6, ptr noundef nonnull align 16 dereferenceable(48) @__const.StgModel_SetTestOpaque.pkt, i64 48, i1 false), !dbg !1869, !DIAssignID !1870
    #dbg_assign(i1 poison, !1863, !DIExpression(), !1870, ptr %6, !DIExpression(), !1866)
  call void @Dma_AddData(ptr noundef nonnull %6, i32 noundef 48) #6, !dbg !1871
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !1872
  %382 = call i32 @Port_StoryCh9PodMatrix(ptr noundef nonnull %8, ptr noundef nonnull %9) #6, !dbg !1873
  %383 = icmp eq i32 %382, 0, !dbg !1875
  br i1 %383, label %388, label %384, !dbg !1876

384:                                              ; preds = %380
  %385 = call i32 @BtlStage_GetId() #6, !dbg !1877
  %386 = icmp eq i32 %385, 26, !dbg !1878
  %387 = select i1 %386, i32 449, i32 448, !dbg !1879
    #dbg_value(i32 %387, !1413, !DIExpression(), !1454)
  br label %388, !dbg !1880

388:                                              ; preds = %384, %380
  %389 = phi i32 [ %387, %384 ], [ -1, %380 ], !dbg !1454
    #dbg_value(i32 %389, !1413, !DIExpression(), !1454)
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 18, !dbg !1881
  %391 = load i16, ptr addrspace(271) %390, align 2, !dbg !1881
  %392 = icmp eq i16 %391, 0, !dbg !1883
  br i1 %392, label %604, label %393, !dbg !1884

393:                                              ; preds = %388
  %394 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1885
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 256, !dbg !1887
    #dbg_value(ptr addrspace(271) %395, !1395, !DIExpression(), !1454)
  %396 = addrspacecast ptr addrspace(271) %395 to ptr, !dbg !1888
  call void @Vu1Pkt_LoadProg4(ptr noundef %396) #6, !dbg !1889
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 20, !dbg !1890
  %398 = load ptr addrspace(271), ptr addrspace(271) %397, align 4, !dbg !1891
    #dbg_value(ptr addrspace(271) %398, !1397, !DIExpression(), !1454)
    #dbg_value(i32 0, !1401, !DIExpression(), !1454)
    #dbg_value(i32 %381, !1393, !DIExpression(), !1454)
  %399 = load i16, ptr addrspace(271) %390, align 2, !dbg !1892
  %400 = icmp eq i16 %399, 0, !dbg !1894
  br i1 %400, label %604, label %401, !dbg !1895

401:                                              ; preds = %393
  %402 = icmp sgt i32 %389, -1
  %403 = add nuw nsw i32 %389, 8
  br label %404, !dbg !1895

404:                                              ; preds = %401, %598
  %405 = phi i16 [ %399, %401 ], [ %599, %598 ]
  %406 = phi i32 [ %381, %401 ], [ %600, %598 ]
  %407 = phi i32 [ 0, %401 ], [ %601, %598 ]
    #dbg_value(i32 %406, !1393, !DIExpression(), !1454)
    #dbg_value(i32 %407, !1401, !DIExpression(), !1454)
    #dbg_value(i32 0, !1404, !DIExpression(), !1454)
  %408 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %398, i32 %407, !dbg !1896
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 4, !dbg !1898
  %410 = load ptr addrspace(271), ptr addrspace(271) %409, align 4, !dbg !1899
    #dbg_value(ptr addrspace(271) %410, !1398, !DIExpression(), !1454)
    #dbg_value(i32 0, !1402, !DIExpression(), !1454)
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 2
  %412 = load i16, ptr addrspace(271) %411, align 2, !dbg !1900
  %413 = icmp eq i16 %412, 0, !dbg !1902
  br i1 %413, label %598, label %414, !dbg !1903

414:                                              ; preds = %404
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 8
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 12
  br label %417, !dbg !1903

417:                                              ; preds = %414, %589
  %418 = phi i32 [ %406, %414 ], [ %591, %589 ]
  %419 = phi i32 [ 0, %414 ], [ %592, %589 ]
  %420 = phi i32 [ 0, %414 ], [ %590, %589 ]
    #dbg_value(i32 %418, !1393, !DIExpression(), !1454)
    #dbg_value(i32 %419, !1402, !DIExpression(), !1454)
    #dbg_value(i32 %420, !1404, !DIExpression(), !1454)
  %421 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %410, i32 %419
  %422 = load i16, ptr addrspace(271) %421, align 4, !dbg !1904
  %423 = zext i16 %422 to i32, !dbg !1904
  br i1 %402, label %424, label %428, !dbg !1906

424:                                              ; preds = %417
  %425 = icmp samesign ule i32 %389, %423, !dbg !1908
  %426 = icmp samesign ugt i32 %403, %423
  %427 = select i1 %425, i1 %426, i1 false, !dbg !1909
  br i1 %427, label %589, label %428, !dbg !1909

428:                                              ; preds = %417, %424
  %429 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %410, i32 %419, !dbg !1910
  %430 = zext i16 %422 to i64, !dbg !1912
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %423, !dbg !1912
  %432 = load i8, ptr addrspace(271) %431, align 1, !dbg !1912
  %433 = icmp eq i8 %432, 0, !dbg !1913
  br i1 %433, label %434, label %440, !dbg !1914

434:                                              ; preds = %428
  %435 = icmp ult i16 %422, 8192, !dbg !1915
  br i1 %435, label %436, label %589, !dbg !1918

436:                                              ; preds = %434
  %437 = getelementptr inbounds nuw i8, ptr @sTdVisible, i64 %430, !dbg !1919
  %438 = load i8, ptr %437, align 1, !dbg !1919
  %439 = icmp eq i8 %438, 0, !dbg !1920
  br i1 %439, label %589, label %440, !dbg !1921

440:                                              ; preds = %436, %428
  %441 = icmp eq i32 %420, 0, !dbg !1922
  br i1 %441, label %442, label %568, !dbg !1924

442:                                              ; preds = %440
  %443 = load ptr addrspace(271), ptr addrspace(271) %415, align 4, !dbg !1925
    #dbg_value(ptr addrspace(271) %443, !1399, !DIExpression(), !1454)
  %444 = icmp eq ptr addrspace(271) %443, null, !dbg !1927
  br i1 %444, label %535, label %445, !dbg !1929

445:                                              ; preds = %442
  %446 = load i16, ptr addrspace(271) %443, align 4, !dbg !1930
  %447 = and i16 %446, 4, !dbg !1933
  %448 = icmp eq i16 %447, 0, !dbg !1934
  br i1 %448, label %517, label %449, !dbg !1935

449:                                              ; preds = %445
  %450 = call ptr @Battle_GetWork() #6, !dbg !1936
  %451 = getelementptr inbounds nuw i8, ptr %450, i64 6640, !dbg !1937
  %452 = load i64, ptr %451, align 8, !dbg !1937
  %453 = and i64 %452, 256, !dbg !1938
  %454 = icmp eq i64 %453, 0, !dbg !1939
  br i1 %454, label %455, label %517, !dbg !1940

455:                                              ; preds = %449
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 4, !dbg !1941
  %457 = load ptr addrspace(271), ptr addrspace(271) %456, align 4, !dbg !1943
    #dbg_value(ptr addrspace(271) %457, !1400, !DIExpression(), !1454)
    #dbg_value(i32 0, !1403, !DIExpression(), !1454)
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 2
  %459 = load i16, ptr addrspace(271) %458, align 2
  %460 = zext i16 %459 to i32
  %461 = icmp eq i16 %459, 0, !dbg !1944
  br i1 %461, label %517, label %462, !dbg !1946

462:                                              ; preds = %455
  %463 = load i16, ptr addrspace(271) %416, align 4
  %464 = and i16 %463, 32767
  %465 = zext nneg i16 %464 to i32
  br label %466, !dbg !1946

466:                                              ; preds = %462, %512
  %467 = phi i32 [ 0, %462 ], [ %513, %512 ]
    #dbg_value(i32 %467, !1403, !DIExpression(), !1454)
  %468 = getelementptr inbounds nuw i32, ptr addrspace(271) %457, i32 %467, !dbg !1947
  %469 = load i32, ptr addrspace(271) %468, align 4, !dbg !1947
  %470 = icmp eq i32 %469, %465, !dbg !1950
  br i1 %470, label %471, label %512, !dbg !1951

471:                                              ; preds = %466
  %472 = getelementptr inbounds nuw i32, ptr addrspace(271) %457, i32 %467
  %473 = load i16, ptr addrspace(271) %443, align 4, !dbg !1952
  %474 = and i16 %473, 1, !dbg !1955
  %475 = icmp eq i16 %474, 0, !dbg !1956
  br i1 %475, label %486, label %476, !dbg !1957

476:                                              ; preds = %471
  %477 = add nsw i32 %460, -1, !dbg !1958
  %478 = icmp eq i32 %467, %477, !dbg !1961
  br i1 %478, label %479, label %482, !dbg !1962

479:                                              ; preds = %476
  %480 = load i32, ptr addrspace(271) %457, align 4, !dbg !1963
  %481 = trunc i32 %480 to i16, !dbg !1965
  br label %515, !dbg !1966

482:                                              ; preds = %476
  %483 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 4, !dbg !1967
  %484 = load i32, ptr addrspace(271) %483, align 4, !dbg !1969
  %485 = trunc i32 %484 to i16, !dbg !1970
  br label %515

486:                                              ; preds = %471
  %487 = icmp sgt i16 %463, -1, !dbg !1971
  br i1 %487, label %499, label %488, !dbg !1973

488:                                              ; preds = %486
  %489 = icmp eq i32 %467, 0, !dbg !1974
  br i1 %489, label %490, label %494, !dbg !1977

490:                                              ; preds = %488
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 4, !dbg !1978
  %492 = load i32, ptr addrspace(271) %491, align 4, !dbg !1980
  %493 = trunc i32 %492 to i16, !dbg !1981
  br label %515, !dbg !1982

494:                                              ; preds = %488
  %495 = getelementptr i8, ptr addrspace(271) %472, i32 -4, !dbg !1983
  %496 = load i32, ptr addrspace(271) %495, align 4, !dbg !1983
  %497 = trunc i32 %496 to i16, !dbg !1985
  %498 = or i16 %497, -32768, !dbg !1985
  br label %515

499:                                              ; preds = %486
  %500 = add nsw i32 %460, -1, !dbg !1986
  %501 = icmp eq i32 %467, %500, !dbg !1989
  br i1 %501, label %502, label %508, !dbg !1990

502:                                              ; preds = %499
  %503 = getelementptr i32, ptr addrspace(271) %457, i32 %460, !dbg !1991
  %504 = getelementptr i8, ptr addrspace(271) %503, i32 -8, !dbg !1991
  %505 = load i32, ptr addrspace(271) %504, align 4, !dbg !1991
  %506 = trunc i32 %505 to i16, !dbg !1993
  %507 = or i16 %506, -32768, !dbg !1993
  br label %515, !dbg !1994

508:                                              ; preds = %499
  %509 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 4, !dbg !1995
  %510 = load i32, ptr addrspace(271) %509, align 4, !dbg !1997
  %511 = trunc i32 %510 to i16, !dbg !1998
  br label %515

512:                                              ; preds = %466
  %513 = add nuw nsw i32 %467, 1, !dbg !1999
    #dbg_value(i32 %513, !1403, !DIExpression(), !1454)
  %514 = icmp eq i32 %513, %460, !dbg !2000
  br i1 %514, label %517, label %466, !dbg !2001, !llvm.loop !2002

515:                                              ; preds = %482, %479, %502, %508, %490, %494
  %516 = phi i16 [ %498, %494 ], [ %493, %490 ], [ %511, %508 ], [ %507, %502 ], [ %481, %479 ], [ %485, %482 ]
  store i16 %516, ptr addrspace(271) %416, align 4, !dbg !2005
  br label %517, !dbg !2006

517:                                              ; preds = %512, %515, %455, %449, %445
  %518 = load i8, ptr addrspace(271) %416, align 4, !dbg !2006
  %519 = zext i8 %518 to i32, !dbg !2006
    #dbg_value(i32 %519, !1094, !DIExpression(), !2007)
  %520 = call i32 @BtlStage_GetId() #6, !dbg !2009
  %521 = icmp eq i32 %520, 3, !dbg !2010
  br i1 %521, label %522, label %553, !dbg !2011

522:                                              ; preds = %517
  %523 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2012
  %524 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 88, !dbg !2013
  %525 = load ptr addrspace(271), ptr addrspace(271) %524, align 4, !dbg !2013
  %526 = load i32, ptr addrspace(271) %525, align 4, !dbg !2014
  %527 = icmp eq i32 %526, 25, !dbg !2015
  %528 = icmp eq i8 %518, 10
  %529 = and i1 %528, %527, !dbg !2016
  br i1 %529, label %553, label %530, !dbg !2016

530:                                              ; preds = %522
  %531 = icmp eq i32 %526, 22, !dbg !2017
  %532 = icmp eq i8 %518, 8
  %533 = and i1 %532, %531, !dbg !2018
  %534 = select i1 %533, i32 18, i32 %519, !dbg !2018
    #dbg_value(i32 %534, !1094, !DIExpression(), !2007)
  br label %553, !dbg !2018

535:                                              ; preds = %442
  %536 = load i16, ptr addrspace(271) %408, align 4, !dbg !2019
  %537 = zext i16 %536 to i32, !dbg !2021
    #dbg_value(i32 %537, !1094, !DIExpression(), !2022)
  %538 = call i32 @BtlStage_GetId() #6, !dbg !2024
  %539 = icmp eq i32 %538, 3, !dbg !2025
  br i1 %539, label %540, label %553, !dbg !2026

540:                                              ; preds = %535
  %541 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2027
  %542 = getelementptr inbounds nuw i8, ptr addrspace(271) %541, i32 88, !dbg !2028
  %543 = load ptr addrspace(271), ptr addrspace(271) %542, align 4, !dbg !2028
  %544 = load i32, ptr addrspace(271) %543, align 4, !dbg !2029
  %545 = icmp eq i32 %544, 25, !dbg !2030
  %546 = icmp eq i16 %536, 10
  %547 = and i1 %546, %545, !dbg !2031
  br i1 %547, label %553, label %548, !dbg !2031

548:                                              ; preds = %540
  %549 = icmp eq i32 %544, 22, !dbg !2032
  %550 = icmp eq i16 %536, 8
  %551 = and i1 %550, %549, !dbg !2033
  %552 = select i1 %551, i32 18, i32 %537, !dbg !2033
    #dbg_value(i32 %552, !1094, !DIExpression(), !2022)
  br label %553, !dbg !2033

553:                                              ; preds = %548, %540, %535, %530, %522, %517
  %554 = phi i32 [ 19, %522 ], [ %519, %517 ], [ %534, %530 ], [ %537, %535 ], [ %552, %548 ], [ 19, %540 ]
  call void @Dma_AddTexFlush() #6, !dbg !2034
  %555 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2036
  %556 = getelementptr inbounds nuw i8, ptr addrspace(271) %555, i32 88, !dbg !2037
  %557 = load ptr addrspace(271), ptr addrspace(271) %556, align 4, !dbg !2037
  %558 = addrspacecast ptr addrspace(271) %557 to ptr, !dbg !2036
  call void @TexFile_UploadOne(ptr noundef %558, i32 noundef %554, i32 noundef 10752, i32 noundef 12992) #6, !dbg !2038
  %559 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2039
  %560 = getelementptr inbounds nuw i8, ptr addrspace(271) %559, i32 88, !dbg !2040
  %561 = load ptr addrspace(271), ptr addrspace(271) %560, align 4, !dbg !2040
  %562 = getelementptr inbounds nuw i8, ptr addrspace(271) %561, i32 16, !dbg !2041
  %563 = load ptr addrspace(271), ptr addrspace(271) %562, align 4, !dbg !2041
  %564 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %563, i32 %554, !dbg !2039
  %565 = getelementptr inbounds nuw i8, ptr addrspace(271) %564, i32 48, !dbg !2042
  %566 = load i64, ptr addrspace(271) %565, align 8, !dbg !2042
  %567 = or i64 %566, 1785624063388160, !dbg !2043
  call void @Dma_AddTex0(i64 noundef %567) #6, !dbg !2044
  br label %568, !dbg !2045

568:                                              ; preds = %553, %440
  %569 = getelementptr inbounds nuw i8, ptr addrspace(271) %429, i32 8, !dbg !2045
  %570 = load i32, ptr addrspace(271) %569, align 4, !dbg !2046
    #dbg_value(i32 %570, !1404, !DIExpression(), !1454)
  %571 = getelementptr inbounds nuw i8, ptr addrspace(271) %429, i32 3, !dbg !2047
  %572 = load i8, ptr addrspace(271) %571, align 1, !dbg !2047
  %573 = zext i8 %572 to i32, !dbg !2049
  %574 = icmp eq i32 %418, %573, !dbg !2050
  br i1 %574, label %580, label %575, !dbg !2051

575:                                              ; preds = %568
  %576 = icmp eq i8 %572, 0, !dbg !2052
  br i1 %576, label %577, label %589, !dbg !2052

577:                                              ; preds = %575
  call void @Vu1Pkt_LoadProg4(ptr noundef %396) #6, !dbg !2054
  %578 = load i8, ptr addrspace(271) %571, align 1, !dbg !2056
  %579 = zext i8 %578 to i32, !dbg !2057
  br label %580, !dbg !2058

580:                                              ; preds = %577, %568
  %581 = phi i8 [ %572, %568 ], [ %578, %577 ], !dbg !2059
  %582 = phi i32 [ %418, %568 ], [ %579, %577 ], !dbg !1454
    #dbg_value(i32 %582, !1393, !DIExpression(), !1454)
  %583 = icmp eq i8 %581, 0, !dbg !2061
  br i1 %583, label %584, label %589, !dbg !2062

584:                                              ; preds = %580
  %585 = load i16, ptr addrspace(271) %429, align 4, !dbg !2063
  %586 = zext i16 %585 to i32, !dbg !2065
  %587 = load i16, ptr addrspace(271) %408, align 4, !dbg !2066
  %588 = zext i16 %587 to i32, !dbg !2067
  call fastcc void @td_group_call4(i32 noundef %570, i32 noundef %586, i32 noundef 2, i32 noundef %588) #7, !dbg !2068
  br label %589, !dbg !2069

589:                                              ; preds = %575, %424, %580, %584, %434, %436
  %590 = phi i32 [ %420, %424 ], [ %570, %584 ], [ %570, %580 ], [ %420, %436 ], [ %420, %434 ], [ %570, %575 ], !dbg !2070
  %591 = phi i32 [ %418, %424 ], [ %582, %584 ], [ %582, %580 ], [ %418, %436 ], [ %418, %434 ], [ %573, %575 ], !dbg !1454
    #dbg_value(i32 %591, !1393, !DIExpression(), !1454)
    #dbg_value(i32 %590, !1404, !DIExpression(), !1454)
  %592 = add nuw nsw i32 %419, 1, !dbg !2071
    #dbg_value(i32 %592, !1402, !DIExpression(), !1454)
  %593 = load i16, ptr addrspace(271) %411, align 2, !dbg !1900
  %594 = zext i16 %593 to i32, !dbg !2072
  %595 = icmp samesign ult i32 %592, %594, !dbg !2073
  br i1 %595, label %417, label %596, !dbg !2074, !llvm.loop !2075

596:                                              ; preds = %589
  %597 = load i16, ptr addrspace(271) %390, align 2, !dbg !1892
  br label %598, !dbg !2078

598:                                              ; preds = %596, %404
  %599 = phi i16 [ %405, %404 ], [ %597, %596 ], !dbg !1892
  %600 = phi i32 [ %406, %404 ], [ %591, %596 ], !dbg !2079
  %601 = add nuw nsw i32 %407, 1, !dbg !2078
    #dbg_value(i32 %600, !1393, !DIExpression(), !1454)
    #dbg_value(i32 %601, !1401, !DIExpression(), !1454)
  %602 = zext i16 %599 to i32, !dbg !2080
  %603 = icmp samesign ult i32 %601, %602, !dbg !2081
  br i1 %603, label %404, label %604, !dbg !2082, !llvm.loop !2083

604:                                              ; preds = %598, %393, %388
  %605 = phi i16 [ 0, %388 ], [ 0, %393 ], [ %599, %598 ]
  %606 = icmp sgt i32 %389, -1, !dbg !2086
  br i1 %606, label %607, label %705, !dbg !2087

607:                                              ; preds = %604
    #dbg_value(ptr addrspace(271) null, !1436, !DIExpression(), !2088)
  %608 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 20, !dbg !2089
  %609 = load ptr addrspace(271), ptr addrspace(271) %608, align 4, !dbg !2090
    #dbg_value(ptr addrspace(271) %609, !1397, !DIExpression(), !1454)
    #dbg_value(i32 0, !1401, !DIExpression(), !1454)
  %610 = icmp eq i16 %605, 0, !dbg !2091
  br i1 %610, label %701, label %611, !dbg !2092

611:                                              ; preds = %607
  %612 = addrspacecast ptr %0 to ptr addrspace(271)
  %613 = getelementptr inbounds nuw i8, ptr addrspace(271) %612, i32 256
  %614 = addrspacecast ptr addrspace(271) %613 to ptr
  br label %615, !dbg !2092

615:                                              ; preds = %611, %695
  %616 = phi i16 [ %605, %611 ], [ %696, %695 ]
  %617 = phi ptr addrspace(271) [ null, %611 ], [ %697, %695 ]
  %618 = phi i32 [ 0, %611 ], [ %698, %695 ]
    #dbg_value(ptr addrspace(271) %617, !1436, !DIExpression(), !2088)
    #dbg_value(i32 %618, !1401, !DIExpression(), !1454)
    #dbg_value(i32 0, !1440, !DIExpression(), !2093)
  %619 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %609, i32 %618, !dbg !2094
  %620 = getelementptr inbounds nuw i8, ptr addrspace(271) %619, i32 4, !dbg !2095
  %621 = load ptr addrspace(271), ptr addrspace(271) %620, align 4, !dbg !2096
    #dbg_value(ptr addrspace(271) %621, !1398, !DIExpression(), !1454)
    #dbg_value(i32 0, !1402, !DIExpression(), !1454)
  %622 = getelementptr inbounds nuw i8, ptr addrspace(271) %619, i32 2
  %623 = load i16, ptr addrspace(271) %622, align 2, !dbg !2097
  %624 = icmp eq i16 %623, 0, !dbg !2098
  br i1 %624, label %695, label %625, !dbg !2099

625:                                              ; preds = %615, %686
  %626 = phi i16 [ %687, %686 ], [ %623, %615 ]
  %627 = phi i32 [ %689, %686 ], [ 0, %615 ]
  %628 = phi ptr addrspace(271) [ %688, %686 ], [ %617, %615 ]
  %629 = phi i32 [ %690, %686 ], [ 0, %615 ]
    #dbg_value(i32 %627, !1440, !DIExpression(), !2093)
    #dbg_value(ptr addrspace(271) %628, !1436, !DIExpression(), !2088)
    #dbg_value(i32 %629, !1402, !DIExpression(), !1454)
  %630 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %621, i32 %629, !dbg !2100
  %631 = load i16, ptr addrspace(271) %630, align 4, !dbg !2101
  %632 = zext i16 %631 to i32, !dbg !2100
  %633 = sub nsw i32 %632, %389, !dbg !2102
    #dbg_value(i32 %633, !1443, !DIExpression(), !2103)
  %634 = getelementptr inbounds nuw i8, ptr addrspace(271) %630, i32 3, !dbg !2104
  %635 = load i8, ptr addrspace(271) %634, align 1, !dbg !2104
  %636 = icmp ne i8 %635, 0, !dbg !2106
  %637 = icmp ugt i32 %633, 7, !dbg !2107
  %638 = select i1 %636, i1 true, i1 %637, !dbg !2107
  br i1 %638, label %686, label %639, !dbg !2107

639:                                              ; preds = %625
  %640 = add nsw i32 %633, -6, !dbg !2108
  %641 = icmp ult i32 %640, -4, !dbg !2108
  %642 = select i1 %641, ptr %9, ptr %8, !dbg !2108
  %643 = addrspacecast ptr %642 to ptr addrspace(271), !dbg !2109
    #dbg_value(ptr addrspace(271) %643, !1446, !DIExpression(), !2103)
  %644 = icmp eq ptr addrspace(271) %628, %643, !dbg !2110
  br i1 %644, label %646, label %645, !dbg !2112

645:                                              ; preds = %639
  call void @Vu1Pkt_LoadProg4Prop(ptr noundef %614, ptr noundef nonnull %642) #6, !dbg !2113
    #dbg_value(ptr addrspace(271) %643, !1436, !DIExpression(), !2088)
  br label %646, !dbg !2115

646:                                              ; preds = %645, %639
  %647 = phi ptr addrspace(271) [ %643, %645 ], [ %628, %639 ], !dbg !2088
    #dbg_value(ptr addrspace(271) %647, !1436, !DIExpression(), !2088)
  %648 = icmp eq i32 %627, 0, !dbg !2116
  br i1 %648, label %649, label %682, !dbg !2118

649:                                              ; preds = %646
  %650 = load i16, ptr addrspace(271) %619, align 4, !dbg !2119
  %651 = zext i16 %650 to i32, !dbg !2121
    #dbg_value(i32 %651, !1094, !DIExpression(), !2122)
  %652 = call i32 @BtlStage_GetId() #6, !dbg !2124
  %653 = icmp eq i32 %652, 3, !dbg !2125
  br i1 %653, label %654, label %667, !dbg !2126

654:                                              ; preds = %649
  %655 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2127
  %656 = getelementptr inbounds nuw i8, ptr addrspace(271) %655, i32 88, !dbg !2128
  %657 = load ptr addrspace(271), ptr addrspace(271) %656, align 4, !dbg !2128
  %658 = load i32, ptr addrspace(271) %657, align 4, !dbg !2129
  %659 = icmp eq i32 %658, 25, !dbg !2130
  %660 = icmp eq i16 %650, 10
  %661 = and i1 %660, %659, !dbg !2131
  br i1 %661, label %667, label %662, !dbg !2131

662:                                              ; preds = %654
  %663 = icmp eq i32 %658, 22, !dbg !2132
  %664 = icmp eq i16 %650, 8
  %665 = and i1 %664, %663, !dbg !2133
  %666 = select i1 %665, i32 18, i32 %651, !dbg !2133
    #dbg_value(i32 %666, !1094, !DIExpression(), !2122)
  br label %667, !dbg !2133

667:                                              ; preds = %649, %654, %662
  %668 = phi i32 [ %651, %649 ], [ %666, %662 ], [ 19, %654 ]
    #dbg_value(i32 %668, !1094, !DIExpression(), !2122)
  call void @Dma_AddTexFlush() #6, !dbg !2134
  %669 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2135
  %670 = getelementptr inbounds nuw i8, ptr addrspace(271) %669, i32 88, !dbg !2136
  %671 = load ptr addrspace(271), ptr addrspace(271) %670, align 4, !dbg !2136
  %672 = addrspacecast ptr addrspace(271) %671 to ptr, !dbg !2135
  call void @TexFile_UploadOne(ptr noundef %672, i32 noundef %668, i32 noundef 10752, i32 noundef 12992) #6, !dbg !2137
  %673 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2138
  %674 = getelementptr inbounds nuw i8, ptr addrspace(271) %673, i32 88, !dbg !2139
  %675 = load ptr addrspace(271), ptr addrspace(271) %674, align 4, !dbg !2139
  %676 = getelementptr inbounds nuw i8, ptr addrspace(271) %675, i32 16, !dbg !2140
  %677 = load ptr addrspace(271), ptr addrspace(271) %676, align 4, !dbg !2140
  %678 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %677, i32 %668, !dbg !2138
  %679 = getelementptr inbounds nuw i8, ptr addrspace(271) %678, i32 48, !dbg !2141
  %680 = load i64, ptr addrspace(271) %679, align 8, !dbg !2141
  %681 = or i64 %680, 1785624063388160, !dbg !2142
  call void @Dma_AddTex0(i64 noundef %681) #6, !dbg !2143
    #dbg_value(i32 1, !1440, !DIExpression(), !2093)
  br label %682, !dbg !2144

682:                                              ; preds = %667, %646
    #dbg_value(i32 1, !1440, !DIExpression(), !2093)
  %683 = getelementptr inbounds nuw i8, ptr addrspace(271) %630, i32 8, !dbg !2145
  %684 = load i32, ptr addrspace(271) %683, align 4, !dbg !2145
  call void @Vu1Pkt_CallProg4(i32 noundef %684) #6, !dbg !2146
  %685 = load i16, ptr addrspace(271) %622, align 2, !dbg !2097
  br label %686, !dbg !2147

686:                                              ; preds = %625, %682
  %687 = phi i16 [ %685, %682 ], [ %626, %625 ], !dbg !2097
  %688 = phi ptr addrspace(271) [ %647, %682 ], [ %628, %625 ], !dbg !2088
  %689 = phi i32 [ 1, %682 ], [ %627, %625 ], !dbg !2148
    #dbg_value(i32 %689, !1440, !DIExpression(), !2093)
    #dbg_value(ptr addrspace(271) %688, !1436, !DIExpression(), !2088)
  %690 = add nuw nsw i32 %629, 1, !dbg !2149
    #dbg_value(i32 %690, !1402, !DIExpression(), !1454)
  %691 = zext i16 %687 to i32, !dbg !2150
  %692 = icmp samesign ult i32 %690, %691, !dbg !2151
  br i1 %692, label %625, label %693, !dbg !2152, !llvm.loop !2153

693:                                              ; preds = %686
  %694 = load i16, ptr addrspace(271) %390, align 2, !dbg !2156
  br label %695, !dbg !2157

695:                                              ; preds = %693, %615
  %696 = phi i16 [ %616, %615 ], [ %694, %693 ], !dbg !2156
  %697 = phi ptr addrspace(271) [ %617, %615 ], [ %688, %693 ], !dbg !2158
  %698 = add nuw nsw i32 %618, 1, !dbg !2157
    #dbg_value(ptr addrspace(271) %697, !1436, !DIExpression(), !2088)
    #dbg_value(i32 %698, !1401, !DIExpression(), !1454)
  %699 = zext i16 %696 to i32, !dbg !2159
  %700 = icmp samesign ult i32 %698, %699, !dbg !2160
  br i1 %700, label %615, label %701, !dbg !2161, !llvm.loop !2162

701:                                              ; preds = %695, %607
  %702 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2165
  %703 = getelementptr inbounds nuw i8, ptr addrspace(271) %702, i32 256, !dbg !2166
  %704 = addrspacecast ptr addrspace(271) %703 to ptr, !dbg !2167
  call void @Vu1Pkt_LoadProg4(ptr noundef %704) #6, !dbg !2168
    #dbg_value(i32 0, !1393, !DIExpression(), !1454)
  br label %705, !dbg !2169

705:                                              ; preds = %701, %604
  call void @StgModel_DrawAnims() #7, !dbg !2170
  %706 = call i32 @BtlStage_GetId() #6, !dbg !2171
  %707 = icmp eq i32 %706, 8, !dbg !2173
  br i1 %707, label %708, label %711, !dbg !2174

708:                                              ; preds = %705
  %709 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2175
  %710 = call i32 @StgModel_DrawDebris(i32 noundef 0, ptr noundef %709) #7, !dbg !2177
    #dbg_value(i32 %710, !1394, !DIExpression(), !1454)
  br label %711, !dbg !2178

711:                                              ; preds = %708, %705
  %712 = phi i32 [ %710, %708 ], [ 0, %705 ], !dbg !1454
    #dbg_value(i32 %712, !1394, !DIExpression(), !1454)
  %713 = call i32 @BtlStage_GetId() #6, !dbg !2179
  %714 = icmp eq i32 %713, 5, !dbg !2181
  br i1 %714, label %804, label %715, !dbg !2182

715:                                              ; preds = %711
  %716 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 26, !dbg !2183
  %717 = load i16, ptr addrspace(271) %716, align 2, !dbg !2183
  %718 = icmp eq i16 %717, 0, !dbg !2184
  br i1 %718, label %804, label %719, !dbg !2185

719:                                              ; preds = %715
    #dbg_value(i32 1, !1394, !DIExpression(), !1454)
  %720 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2186
  %721 = getelementptr inbounds nuw i8, ptr addrspace(271) %720, i32 256, !dbg !2188
  %722 = addrspacecast ptr addrspace(271) %721 to ptr, !dbg !2189
  call void @Vu1Pkt_LoadProg4(ptr noundef %722) #6, !dbg !2190
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #6, !dbg !2191
  call void @Dma_AddFillRect(i32 noundef 1792, i32 noundef 1824, i32 noundef 512, i32 noundef 448, i32 noundef 0) #6, !dbg !2192
  %723 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 28, !dbg !2193
  %724 = load ptr addrspace(271), ptr addrspace(271) %723, align 4, !dbg !2194
    #dbg_value(ptr addrspace(271) %724, !1397, !DIExpression(), !1454)
    #dbg_assign(i1 poison, !2195, !DIExpression(), !1450, ptr %5, !DIExpression(), !2201)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !2203
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %5, ptr noundef nonnull align 16 dereferenceable(80) @__const.StgModel_SetBlendEnv.pkt, i64 80, i1 false), !dbg !2204, !DIAssignID !2205
    #dbg_assign(i1 poison, !2195, !DIExpression(), !2205, ptr %5, !DIExpression(), !2201)
  call void @Dma_AddData(ptr noundef nonnull %5, i32 noundef 80) #6, !dbg !2206
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !2207
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #6, !dbg !2208
    #dbg_value(i32 0, !1401, !DIExpression(), !1454)
  %725 = load i16, ptr addrspace(271) %716, align 2, !dbg !2209
  %726 = icmp eq i16 %725, 0, !dbg !2211
  br i1 %726, label %803, label %727, !dbg !2212

727:                                              ; preds = %719, %798
  %728 = phi i16 [ %799, %798 ], [ %725, %719 ]
  %729 = phi i32 [ %800, %798 ], [ 0, %719 ]
    #dbg_value(i32 %729, !1401, !DIExpression(), !1454)
    #dbg_value(i32 0, !1404, !DIExpression(), !1454)
  %730 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %724, i32 %729, !dbg !2213
  %731 = getelementptr inbounds nuw i8, ptr addrspace(271) %730, i32 4, !dbg !2215
  %732 = load ptr addrspace(271), ptr addrspace(271) %731, align 4, !dbg !2216
    #dbg_value(ptr addrspace(271) %732, !1398, !DIExpression(), !1454)
    #dbg_value(i32 0, !1402, !DIExpression(), !1454)
  %733 = getelementptr inbounds nuw i8, ptr addrspace(271) %730, i32 2
  %734 = load i16, ptr addrspace(271) %733, align 2, !dbg !2217
  %735 = icmp eq i16 %734, 0, !dbg !2219
  br i1 %735, label %798, label %736, !dbg !2220

736:                                              ; preds = %727, %790
  %737 = phi i16 [ %791, %790 ], [ %734, %727 ]
  %738 = phi i32 [ %793, %790 ], [ 0, %727 ]
  %739 = phi i32 [ %792, %790 ], [ 0, %727 ]
    #dbg_value(i32 %738, !1402, !DIExpression(), !1454)
    #dbg_value(i32 %739, !1404, !DIExpression(), !1454)
  %740 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %732, i32 %738, !dbg !2221
  %741 = load i16, ptr addrspace(271) %740, align 4, !dbg !2224
  %742 = zext i16 %741 to i32, !dbg !2225
  %743 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %742, !dbg !2225
  %744 = load i8, ptr addrspace(271) %743, align 1, !dbg !2225
  %745 = icmp eq i8 %744, 0, !dbg !2226
  br i1 %745, label %790, label %746, !dbg !2227

746:                                              ; preds = %736
  %747 = icmp eq i32 %739, 0, !dbg !2228
  br i1 %747, label %748, label %783, !dbg !2231

748:                                              ; preds = %746
  %749 = load i16, ptr addrspace(271) %730, align 4, !dbg !2232
  %750 = zext i16 %749 to i32, !dbg !2234
    #dbg_value(i32 %750, !1094, !DIExpression(), !2235)
  %751 = call i32 @BtlStage_GetId() #6, !dbg !2237
  %752 = icmp eq i32 %751, 3, !dbg !2238
  br i1 %752, label %753, label %766, !dbg !2239

753:                                              ; preds = %748
  %754 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2240
  %755 = getelementptr inbounds nuw i8, ptr addrspace(271) %754, i32 88, !dbg !2241
  %756 = load ptr addrspace(271), ptr addrspace(271) %755, align 4, !dbg !2241
  %757 = load i32, ptr addrspace(271) %756, align 4, !dbg !2242
  %758 = icmp eq i32 %757, 25, !dbg !2243
  %759 = icmp eq i16 %749, 10
  %760 = and i1 %759, %758, !dbg !2244
  br i1 %760, label %766, label %761, !dbg !2244

761:                                              ; preds = %753
  %762 = icmp eq i32 %757, 22, !dbg !2245
  %763 = icmp eq i16 %749, 8
  %764 = and i1 %763, %762, !dbg !2246
  %765 = select i1 %764, i32 18, i32 %750, !dbg !2246
    #dbg_value(i32 %765, !1094, !DIExpression(), !2235)
  br label %766, !dbg !2246

766:                                              ; preds = %748, %753, %761
  %767 = phi i32 [ %750, %748 ], [ %765, %761 ], [ 19, %753 ]
    #dbg_value(i32 %767, !1094, !DIExpression(), !2235)
  call void @Dma_AddTexFlush() #6, !dbg !2247
  %768 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2248
  %769 = getelementptr inbounds nuw i8, ptr addrspace(271) %768, i32 88, !dbg !2249
  %770 = load ptr addrspace(271), ptr addrspace(271) %769, align 4, !dbg !2249
  %771 = addrspacecast ptr addrspace(271) %770 to ptr, !dbg !2248
  call void @TexFile_UploadOne(ptr noundef %771, i32 noundef %767, i32 noundef 10752, i32 noundef 12992) #6, !dbg !2250
  %772 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2251
  %773 = getelementptr inbounds nuw i8, ptr addrspace(271) %772, i32 88, !dbg !2252
  %774 = load ptr addrspace(271), ptr addrspace(271) %773, align 4, !dbg !2252
  %775 = getelementptr inbounds nuw i8, ptr addrspace(271) %774, i32 16, !dbg !2253
  %776 = load ptr addrspace(271), ptr addrspace(271) %775, align 4, !dbg !2253
  %777 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %776, i32 %767, !dbg !2251
  %778 = getelementptr inbounds nuw i8, ptr addrspace(271) %777, i32 48, !dbg !2254
  %779 = load i64, ptr addrspace(271) %778, align 8, !dbg !2254
  %780 = or i64 %779, 1785624063388160, !dbg !2255
  call void @Dma_AddTex0(i64 noundef %780) #6, !dbg !2256
  %781 = load i16, ptr addrspace(271) %740, align 4, !dbg !2257
  %782 = zext i16 %781 to i32, !dbg !2258
  br label %783, !dbg !2259

783:                                              ; preds = %766, %746
  %784 = phi i32 [ %782, %766 ], [ %742, %746 ], !dbg !2258
  %785 = getelementptr inbounds nuw i8, ptr addrspace(271) %740, i32 8, !dbg !2260
  %786 = load i32, ptr addrspace(271) %785, align 4, !dbg !2261
    #dbg_value(i32 %786, !1404, !DIExpression(), !1454)
  %787 = load i16, ptr addrspace(271) %730, align 4, !dbg !2262
  %788 = zext i16 %787 to i32, !dbg !2263
  call fastcc void @td_group_call4(i32 noundef %786, i32 noundef %784, i32 noundef 3, i32 noundef %788) #7, !dbg !2264
  %789 = load i16, ptr addrspace(271) %733, align 2, !dbg !2217
  br label %790, !dbg !2265

790:                                              ; preds = %736, %783
  %791 = phi i16 [ %789, %783 ], [ %737, %736 ], !dbg !2217
  %792 = phi i32 [ %786, %783 ], [ %739, %736 ], !dbg !2266
    #dbg_value(i32 %792, !1404, !DIExpression(), !1454)
  %793 = add nuw nsw i32 %738, 1, !dbg !2267
    #dbg_value(i32 %793, !1402, !DIExpression(), !1454)
  %794 = zext i16 %791 to i32, !dbg !2268
  %795 = icmp samesign ult i32 %793, %794, !dbg !2269
  br i1 %795, label %736, label %796, !dbg !2270, !llvm.loop !2271

796:                                              ; preds = %790
  %797 = load i16, ptr addrspace(271) %716, align 2, !dbg !2209
  br label %798, !dbg !2274

798:                                              ; preds = %796, %727
  %799 = phi i16 [ %797, %796 ], [ %728, %727 ], !dbg !2209
  %800 = add nuw nsw i32 %729, 1, !dbg !2274
    #dbg_value(i32 %800, !1401, !DIExpression(), !1454)
  %801 = zext i16 %799 to i32, !dbg !2275
  %802 = icmp samesign ult i32 %800, %801, !dbg !2276
  br i1 %802, label %727, label %803, !dbg !2277, !llvm.loop !2278

803:                                              ; preds = %798, %719
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #6, !dbg !2281
  br label %804, !dbg !2282

804:                                              ; preds = %803, %715, %711
  %805 = phi i32 [ 1, %803 ], [ %712, %715 ], [ %712, %711 ], !dbg !1454
    #dbg_value(i32 %805, !1394, !DIExpression(), !1454)
  %806 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 34, !dbg !2283
  %807 = load i16, ptr addrspace(271) %806, align 2, !dbg !2283
  %808 = icmp eq i16 %807, 0, !dbg !2285
  br i1 %808, label %894, label %809, !dbg !2286

809:                                              ; preds = %804
    #dbg_value(i32 1, !1394, !DIExpression(), !1454)
  %810 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2287
  %811 = getelementptr inbounds nuw i8, ptr addrspace(271) %810, i32 256, !dbg !2289
  %812 = addrspacecast ptr addrspace(271) %811 to ptr, !dbg !2290
  call void @Vu1Pkt_LoadProg4(ptr noundef %812) #6, !dbg !2291
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #6, !dbg !2292
  call void @Dma_AddFillRect(i32 noundef 1792, i32 noundef 1824, i32 noundef 512, i32 noundef 448, i32 noundef 0) #6, !dbg !2293
  %813 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 36, !dbg !2294
  %814 = load ptr addrspace(271), ptr addrspace(271) %813, align 4, !dbg !2295
    #dbg_value(ptr addrspace(271) %814, !1397, !DIExpression(), !1454)
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #6, !dbg !2296
    #dbg_assign(i1 poison, !2195, !DIExpression(), !1449, ptr %4, !DIExpression(), !2297)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !2299
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %4, ptr noundef nonnull align 16 dereferenceable(80) @__const.StgModel_SetBlendEnv.pkt, i64 80, i1 false), !dbg !2300, !DIAssignID !2301
    #dbg_assign(i1 poison, !2195, !DIExpression(), !2301, ptr %4, !DIExpression(), !2297)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 80) #6, !dbg !2302
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !2303
    #dbg_value(i32 0, !1401, !DIExpression(), !1454)
  %815 = load i16, ptr addrspace(271) %806, align 2, !dbg !2304
  %816 = icmp eq i16 %815, 0, !dbg !2306
  br i1 %816, label %893, label %817, !dbg !2307

817:                                              ; preds = %809, %888
  %818 = phi i16 [ %889, %888 ], [ %815, %809 ]
  %819 = phi i32 [ %890, %888 ], [ 0, %809 ]
    #dbg_value(i32 %819, !1401, !DIExpression(), !1454)
    #dbg_value(i32 0, !1404, !DIExpression(), !1454)
  %820 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %814, i32 %819, !dbg !2308
  %821 = getelementptr inbounds nuw i8, ptr addrspace(271) %820, i32 4, !dbg !2310
  %822 = load ptr addrspace(271), ptr addrspace(271) %821, align 4, !dbg !2311
    #dbg_value(ptr addrspace(271) %822, !1398, !DIExpression(), !1454)
    #dbg_value(i32 0, !1402, !DIExpression(), !1454)
  %823 = getelementptr inbounds nuw i8, ptr addrspace(271) %820, i32 2
  %824 = load i16, ptr addrspace(271) %823, align 2, !dbg !2312
  %825 = icmp eq i16 %824, 0, !dbg !2314
  br i1 %825, label %888, label %826, !dbg !2315

826:                                              ; preds = %817, %880
  %827 = phi i16 [ %881, %880 ], [ %824, %817 ]
  %828 = phi i32 [ %883, %880 ], [ 0, %817 ]
  %829 = phi i32 [ %882, %880 ], [ 0, %817 ]
    #dbg_value(i32 %828, !1402, !DIExpression(), !1454)
    #dbg_value(i32 %829, !1404, !DIExpression(), !1454)
  %830 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %822, i32 %828, !dbg !2316
  %831 = load i16, ptr addrspace(271) %830, align 4, !dbg !2319
  %832 = zext i16 %831 to i32, !dbg !2320
  %833 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %832, !dbg !2320
  %834 = load i8, ptr addrspace(271) %833, align 1, !dbg !2320
  %835 = icmp eq i8 %834, 0, !dbg !2321
  br i1 %835, label %880, label %836, !dbg !2322

836:                                              ; preds = %826
  %837 = icmp eq i32 %829, 0, !dbg !2323
  br i1 %837, label %838, label %873, !dbg !2326

838:                                              ; preds = %836
  %839 = load i16, ptr addrspace(271) %820, align 4, !dbg !2327
  %840 = zext i16 %839 to i32, !dbg !2329
    #dbg_value(i32 %840, !1094, !DIExpression(), !2330)
  %841 = call i32 @BtlStage_GetId() #6, !dbg !2332
  %842 = icmp eq i32 %841, 3, !dbg !2333
  br i1 %842, label %843, label %856, !dbg !2334

843:                                              ; preds = %838
  %844 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2335
  %845 = getelementptr inbounds nuw i8, ptr addrspace(271) %844, i32 88, !dbg !2336
  %846 = load ptr addrspace(271), ptr addrspace(271) %845, align 4, !dbg !2336
  %847 = load i32, ptr addrspace(271) %846, align 4, !dbg !2337
  %848 = icmp eq i32 %847, 25, !dbg !2338
  %849 = icmp eq i16 %839, 10
  %850 = and i1 %849, %848, !dbg !2339
  br i1 %850, label %856, label %851, !dbg !2339

851:                                              ; preds = %843
  %852 = icmp eq i32 %847, 22, !dbg !2340
  %853 = icmp eq i16 %839, 8
  %854 = and i1 %853, %852, !dbg !2341
  %855 = select i1 %854, i32 18, i32 %840, !dbg !2341
    #dbg_value(i32 %855, !1094, !DIExpression(), !2330)
  br label %856, !dbg !2341

856:                                              ; preds = %838, %843, %851
  %857 = phi i32 [ %840, %838 ], [ %855, %851 ], [ 19, %843 ]
    #dbg_value(i32 %857, !1094, !DIExpression(), !2330)
  call void @Dma_AddTexFlush() #6, !dbg !2342
  %858 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2343
  %859 = getelementptr inbounds nuw i8, ptr addrspace(271) %858, i32 88, !dbg !2344
  %860 = load ptr addrspace(271), ptr addrspace(271) %859, align 4, !dbg !2344
  %861 = addrspacecast ptr addrspace(271) %860 to ptr, !dbg !2343
  call void @TexFile_UploadOne(ptr noundef %861, i32 noundef %857, i32 noundef 10752, i32 noundef 12992) #6, !dbg !2345
  %862 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2346
  %863 = getelementptr inbounds nuw i8, ptr addrspace(271) %862, i32 88, !dbg !2347
  %864 = load ptr addrspace(271), ptr addrspace(271) %863, align 4, !dbg !2347
  %865 = getelementptr inbounds nuw i8, ptr addrspace(271) %864, i32 16, !dbg !2348
  %866 = load ptr addrspace(271), ptr addrspace(271) %865, align 4, !dbg !2348
  %867 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %866, i32 %857, !dbg !2346
  %868 = getelementptr inbounds nuw i8, ptr addrspace(271) %867, i32 48, !dbg !2349
  %869 = load i64, ptr addrspace(271) %868, align 8, !dbg !2349
  %870 = or i64 %869, 1785624063388160, !dbg !2350
  call void @Dma_AddTex0(i64 noundef %870) #6, !dbg !2351
  %871 = load i16, ptr addrspace(271) %830, align 4, !dbg !2352
  %872 = zext i16 %871 to i32, !dbg !2353
  br label %873, !dbg !2354

873:                                              ; preds = %856, %836
  %874 = phi i32 [ %872, %856 ], [ %832, %836 ], !dbg !2353
  %875 = getelementptr inbounds nuw i8, ptr addrspace(271) %830, i32 8, !dbg !2355
  %876 = load i32, ptr addrspace(271) %875, align 4, !dbg !2356
    #dbg_value(i32 %876, !1404, !DIExpression(), !1454)
  %877 = load i16, ptr addrspace(271) %820, align 4, !dbg !2357
  %878 = zext i16 %877 to i32, !dbg !2358
  call fastcc void @td_group_call4(i32 noundef %876, i32 noundef %874, i32 noundef 4, i32 noundef %878) #7, !dbg !2359
  %879 = load i16, ptr addrspace(271) %823, align 2, !dbg !2312
  br label %880, !dbg !2360

880:                                              ; preds = %826, %873
  %881 = phi i16 [ %879, %873 ], [ %827, %826 ], !dbg !2312
  %882 = phi i32 [ %876, %873 ], [ %829, %826 ], !dbg !2361
    #dbg_value(i32 %882, !1404, !DIExpression(), !1454)
  %883 = add nuw nsw i32 %828, 1, !dbg !2362
    #dbg_value(i32 %883, !1402, !DIExpression(), !1454)
  %884 = zext i16 %881 to i32, !dbg !2363
  %885 = icmp samesign ult i32 %883, %884, !dbg !2364
  br i1 %885, label %826, label %886, !dbg !2365, !llvm.loop !2366

886:                                              ; preds = %880
  %887 = load i16, ptr addrspace(271) %806, align 2, !dbg !2304
  br label %888, !dbg !2369

888:                                              ; preds = %886, %817
  %889 = phi i16 [ %887, %886 ], [ %818, %817 ], !dbg !2304
  %890 = add nuw nsw i32 %819, 1, !dbg !2369
    #dbg_value(i32 %890, !1401, !DIExpression(), !1454)
  %891 = zext i16 %889 to i32, !dbg !2370
  %892 = icmp samesign ult i32 %890, %891, !dbg !2371
  br i1 %892, label %817, label %893, !dbg !2372, !llvm.loop !2373

893:                                              ; preds = %888, %809
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #6, !dbg !2376
  br label %894, !dbg !2377

894:                                              ; preds = %893, %804
  %895 = phi i32 [ 1, %893 ], [ %805, %804 ], !dbg !1454
    #dbg_value(i32 %895, !1394, !DIExpression(), !1454)
  %896 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 42, !dbg !2378
  %897 = load i16, ptr addrspace(271) %896, align 2, !dbg !2378
  %898 = icmp eq i16 %897, 0, !dbg !2380
  br i1 %898, label %984, label %899, !dbg !2381

899:                                              ; preds = %894
    #dbg_value(i32 1, !1394, !DIExpression(), !1454)
  %900 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2382
  %901 = getelementptr inbounds nuw i8, ptr addrspace(271) %900, i32 256, !dbg !2384
  %902 = addrspacecast ptr addrspace(271) %901 to ptr, !dbg !2385
  call void @Vu1Pkt_LoadProg4(ptr noundef %902) #6, !dbg !2386
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #6, !dbg !2387
  call void @Dma_AddFillRect(i32 noundef 1792, i32 noundef 1824, i32 noundef 512, i32 noundef 448, i32 noundef 0) #6, !dbg !2388
  %903 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 44, !dbg !2389
  %904 = load ptr addrspace(271), ptr addrspace(271) %903, align 4, !dbg !2390
    #dbg_value(ptr addrspace(271) %904, !1397, !DIExpression(), !1454)
    #dbg_assign(i1 poison, !2195, !DIExpression(), !1448, ptr %3, !DIExpression(), !2391)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !2393
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %3, ptr noundef nonnull align 16 dereferenceable(80) @__const.StgModel_SetBlendEnv.pkt, i64 80, i1 false), !dbg !2394, !DIAssignID !2395
    #dbg_assign(i1 poison, !2195, !DIExpression(), !2395, ptr %3, !DIExpression(), !2391)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 80) #6, !dbg !2396
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !2397
    #dbg_value(i32 0, !1401, !DIExpression(), !1454)
  %905 = load i16, ptr addrspace(271) %896, align 2, !dbg !2398
  %906 = icmp eq i16 %905, 0, !dbg !2400
  br i1 %906, label %983, label %907, !dbg !2401

907:                                              ; preds = %899, %978
  %908 = phi i16 [ %979, %978 ], [ %905, %899 ]
  %909 = phi i32 [ %980, %978 ], [ 0, %899 ]
    #dbg_value(i32 %909, !1401, !DIExpression(), !1454)
    #dbg_value(i32 0, !1404, !DIExpression(), !1454)
  %910 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %904, i32 %909, !dbg !2402
  %911 = getelementptr inbounds nuw i8, ptr addrspace(271) %910, i32 4, !dbg !2404
  %912 = load ptr addrspace(271), ptr addrspace(271) %911, align 4, !dbg !2405
    #dbg_value(ptr addrspace(271) %912, !1398, !DIExpression(), !1454)
    #dbg_value(i32 0, !1402, !DIExpression(), !1454)
  %913 = getelementptr inbounds nuw i8, ptr addrspace(271) %910, i32 2
  %914 = load i16, ptr addrspace(271) %913, align 2, !dbg !2406
  %915 = icmp eq i16 %914, 0, !dbg !2408
  br i1 %915, label %978, label %916, !dbg !2409

916:                                              ; preds = %907, %970
  %917 = phi i16 [ %971, %970 ], [ %914, %907 ]
  %918 = phi i32 [ %973, %970 ], [ 0, %907 ]
  %919 = phi i32 [ %972, %970 ], [ 0, %907 ]
    #dbg_value(i32 %918, !1402, !DIExpression(), !1454)
    #dbg_value(i32 %919, !1404, !DIExpression(), !1454)
  %920 = getelementptr inbounds nuw %struct.StgMMesh, ptr addrspace(271) %912, i32 %918, !dbg !2410
  %921 = load i16, ptr addrspace(271) %920, align 4, !dbg !2413
  %922 = zext i16 %921 to i32, !dbg !2414
  %923 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %922, !dbg !2414
  %924 = load i8, ptr addrspace(271) %923, align 1, !dbg !2414
  %925 = icmp eq i8 %924, 0, !dbg !2415
  br i1 %925, label %970, label %926, !dbg !2416

926:                                              ; preds = %916
  %927 = icmp eq i32 %919, 0, !dbg !2417
  br i1 %927, label %928, label %963, !dbg !2420

928:                                              ; preds = %926
  %929 = load i16, ptr addrspace(271) %910, align 4, !dbg !2421
  %930 = zext i16 %929 to i32, !dbg !2423
    #dbg_value(i32 %930, !1094, !DIExpression(), !2424)
  %931 = call i32 @BtlStage_GetId() #6, !dbg !2426
  %932 = icmp eq i32 %931, 3, !dbg !2427
  br i1 %932, label %933, label %946, !dbg !2428

933:                                              ; preds = %928
  %934 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2429
  %935 = getelementptr inbounds nuw i8, ptr addrspace(271) %934, i32 88, !dbg !2430
  %936 = load ptr addrspace(271), ptr addrspace(271) %935, align 4, !dbg !2430
  %937 = load i32, ptr addrspace(271) %936, align 4, !dbg !2431
  %938 = icmp eq i32 %937, 25, !dbg !2432
  %939 = icmp eq i16 %929, 10
  %940 = and i1 %939, %938, !dbg !2433
  br i1 %940, label %946, label %941, !dbg !2433

941:                                              ; preds = %933
  %942 = icmp eq i32 %937, 22, !dbg !2434
  %943 = icmp eq i16 %929, 8
  %944 = and i1 %943, %942, !dbg !2435
  %945 = select i1 %944, i32 18, i32 %930, !dbg !2435
    #dbg_value(i32 %945, !1094, !DIExpression(), !2424)
  br label %946, !dbg !2435

946:                                              ; preds = %928, %933, %941
  %947 = phi i32 [ %930, %928 ], [ %945, %941 ], [ 19, %933 ]
    #dbg_value(i32 %947, !1094, !DIExpression(), !2424)
  call void @Dma_AddTexFlush() #6, !dbg !2436
  %948 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2437
  %949 = getelementptr inbounds nuw i8, ptr addrspace(271) %948, i32 88, !dbg !2438
  %950 = load ptr addrspace(271), ptr addrspace(271) %949, align 4, !dbg !2438
  %951 = addrspacecast ptr addrspace(271) %950 to ptr, !dbg !2437
  call void @TexFile_UploadOne(ptr noundef %951, i32 noundef %947, i32 noundef 10752, i32 noundef 12992) #6, !dbg !2439
  %952 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2440
  %953 = getelementptr inbounds nuw i8, ptr addrspace(271) %952, i32 88, !dbg !2441
  %954 = load ptr addrspace(271), ptr addrspace(271) %953, align 4, !dbg !2441
  %955 = getelementptr inbounds nuw i8, ptr addrspace(271) %954, i32 16, !dbg !2442
  %956 = load ptr addrspace(271), ptr addrspace(271) %955, align 4, !dbg !2442
  %957 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %956, i32 %947, !dbg !2440
  %958 = getelementptr inbounds nuw i8, ptr addrspace(271) %957, i32 48, !dbg !2443
  %959 = load i64, ptr addrspace(271) %958, align 8, !dbg !2443
  %960 = or i64 %959, 1785624063388160, !dbg !2444
  call void @Dma_AddTex0(i64 noundef %960) #6, !dbg !2445
  %961 = load i16, ptr addrspace(271) %920, align 4, !dbg !2446
  %962 = zext i16 %961 to i32, !dbg !2447
  br label %963, !dbg !2448

963:                                              ; preds = %946, %926
  %964 = phi i32 [ %962, %946 ], [ %922, %926 ], !dbg !2447
  %965 = getelementptr inbounds nuw i8, ptr addrspace(271) %920, i32 8, !dbg !2449
  %966 = load i32, ptr addrspace(271) %965, align 4, !dbg !2450
    #dbg_value(i32 %966, !1404, !DIExpression(), !1454)
  %967 = load i16, ptr addrspace(271) %910, align 4, !dbg !2451
  %968 = zext i16 %967 to i32, !dbg !2452
  call fastcc void @td_group_call4(i32 noundef %966, i32 noundef %964, i32 noundef 5, i32 noundef %968) #7, !dbg !2453
  %969 = load i16, ptr addrspace(271) %913, align 2, !dbg !2406
  br label %970, !dbg !2454

970:                                              ; preds = %916, %963
  %971 = phi i16 [ %969, %963 ], [ %917, %916 ], !dbg !2406
  %972 = phi i32 [ %966, %963 ], [ %919, %916 ], !dbg !2455
    #dbg_value(i32 %972, !1404, !DIExpression(), !1454)
  %973 = add nuw nsw i32 %918, 1, !dbg !2456
    #dbg_value(i32 %973, !1402, !DIExpression(), !1454)
  %974 = zext i16 %971 to i32, !dbg !2457
  %975 = icmp samesign ult i32 %973, %974, !dbg !2458
  br i1 %975, label %916, label %976, !dbg !2459, !llvm.loop !2460

976:                                              ; preds = %970
  %977 = load i16, ptr addrspace(271) %896, align 2, !dbg !2398
  br label %978, !dbg !2463

978:                                              ; preds = %976, %907
  %979 = phi i16 [ %977, %976 ], [ %908, %907 ], !dbg !2398
  %980 = add nuw nsw i32 %909, 1, !dbg !2463
    #dbg_value(i32 %980, !1401, !DIExpression(), !1454)
  %981 = zext i16 %979 to i32, !dbg !2464
  %982 = icmp samesign ult i32 %980, %981, !dbg !2465
  br i1 %982, label %907, label %983, !dbg !2466, !llvm.loop !2467

983:                                              ; preds = %978, %899
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #6, !dbg !2470
  br label %984, !dbg !2471

984:                                              ; preds = %983, %894
  %985 = phi i32 [ 1, %983 ], [ %895, %894 ], !dbg !1454
    #dbg_value(i32 %985, !1394, !DIExpression(), !1454)
  %986 = call i32 @BtlStage_GetId() #6, !dbg !2472
  %987 = icmp eq i32 %986, 8, !dbg !2474
  br i1 %987, label %991, label %988, !dbg !2475

988:                                              ; preds = %984
  %989 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2476
  %990 = call i32 @StgModel_DrawDebris(i32 noundef %985, ptr noundef %989) #7, !dbg !2478
    #dbg_value(i32 %990, !1394, !DIExpression(), !1454)
  br label %991, !dbg !2479

991:                                              ; preds = %988, %984
  %992 = phi i32 [ %990, %988 ], [ %985, %984 ], !dbg !1454
    #dbg_value(i32 %992, !1394, !DIExpression(), !1454)
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #6, !dbg !2480
  %993 = icmp eq i32 %992, 0, !dbg !2481
  br i1 %993, label %1038, label %994, !dbg !2483

994:                                              ; preds = %991
    #dbg_assign(i1 poison, !1164, !DIExpression(), !1447, ptr %2, !DIExpression(), !2484)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !2487
  store i32 268435465, ptr %2, align 16, !dbg !2488, !DIAssignID !2489
    #dbg_assign(i32 268435465, !1164, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2489, ptr %2, !DIExpression(), !2484)
  %995 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2490
  store i32 0, ptr %995, align 4, !dbg !2488, !DIAssignID !2491
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2491, ptr %995, !DIExpression(), !2484)
  %996 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2490
  store i32 268435456, ptr %996, align 8, !dbg !2488, !DIAssignID !2492
    #dbg_assign(i32 268435456, !1164, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2492, ptr %996, !DIExpression(), !2484)
  %997 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2490
  store i32 1342177289, ptr %997, align 4, !dbg !2488, !DIAssignID !2493
    #dbg_assign(i32 1342177289, !1164, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2493, ptr %997, !DIExpression(), !2484)
  %998 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2490
  store i32 32776, ptr %998, align 16, !dbg !2488, !DIAssignID !2494
    #dbg_assign(i32 32776, !1164, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2494, ptr %998, !DIExpression(), !2484)
  %999 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !2490
  store i32 268435456, ptr %999, align 4, !dbg !2488, !DIAssignID !2495
    #dbg_assign(i32 268435456, !1164, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2495, ptr %999, !DIExpression(), !2484)
  %1000 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !2490
  store i32 14, ptr %1000, align 8, !dbg !2488, !DIAssignID !2496
    #dbg_assign(i32 14, !1164, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2496, ptr %1000, !DIExpression(), !2484)
  %1001 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !2490
  store i32 0, ptr %1001, align 4, !dbg !2488, !DIAssignID !2497
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2497, ptr %1001, !DIExpression(), !2484)
  %1002 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2490
  %1003 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2498
  %1004 = and i32 %1003, 1, !dbg !2499
  %1005 = icmp eq i32 %1004, 0, !dbg !2500
  %1006 = select i1 %1005, i32 524400, i32 524288, !dbg !2501
  store i32 %1006, ptr %1002, align 16, !dbg !2488, !DIAssignID !2502
    #dbg_assign(i32 %1006, !1164, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2502, ptr %1002, !DIExpression(), !2484)
  %1007 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !2490
  store i32 0, ptr %1007, align 4, !dbg !2488, !DIAssignID !2503
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2503, ptr %1007, !DIExpression(), !2484)
  %1008 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !2490
  store i32 76, ptr %1008, align 8, !dbg !2488, !DIAssignID !2504
    #dbg_assign(i32 76, !1164, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2504, ptr %1008, !DIExpression(), !2484)
  %1009 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !2490
  store i32 0, ptr %1009, align 4, !dbg !2488, !DIAssignID !2505
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2505, ptr %1009, !DIExpression(), !2484)
  %1010 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !2490
  store i32 822083808, ptr %1010, align 16, !dbg !2488, !DIAssignID !2506
    #dbg_assign(i32 822083808, !1164, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2506, ptr %1010, !DIExpression(), !2484)
  %1011 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !2490
  store i32 0, ptr %1011, align 4, !dbg !2488, !DIAssignID !2507
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2507, ptr %1011, !DIExpression(), !2484)
  %1012 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !2490
  store i32 78, ptr %1012, align 8, !dbg !2488, !DIAssignID !2508
    #dbg_assign(i32 78, !1164, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2508, ptr %1012, !DIExpression(), !2484)
  %1013 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !2490
  store i32 0, ptr %1013, align 4, !dbg !2488, !DIAssignID !2509
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2509, ptr %1013, !DIExpression(), !2484)
  %1014 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !2490
  store i32 68, ptr %1014, align 16, !dbg !2488, !DIAssignID !2510
    #dbg_assign(i32 68, !1164, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2510, ptr %1014, !DIExpression(), !2484)
  %1015 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !2490
  store i32 0, ptr %1015, align 4, !dbg !2488, !DIAssignID !2511
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2511, ptr %1015, !DIExpression(), !2484)
  %1016 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !2490
  store i32 66, ptr %1016, align 8, !dbg !2488, !DIAssignID !2512
    #dbg_assign(i32 66, !1164, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2512, ptr %1016, !DIExpression(), !2484)
  %1017 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !2490
  store i32 0, ptr %1017, align 4, !dbg !2488, !DIAssignID !2513
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2513, ptr %1017, !DIExpression(), !2484)
  %1018 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !2490
  store i32 327707, ptr %1018, align 16, !dbg !2488, !DIAssignID !2514
    #dbg_assign(i32 327707, !1164, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2514, ptr %1018, !DIExpression(), !2484)
  %1019 = getelementptr inbounds nuw i8, ptr %2, i64 84, !dbg !2490
  store i32 0, ptr %1019, align 4, !dbg !2488, !DIAssignID !2515
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !2515, ptr %1019, !DIExpression(), !2484)
  %1020 = getelementptr inbounds nuw i8, ptr %2, i64 88, !dbg !2490
  store i32 71, ptr %1020, align 8, !dbg !2488, !DIAssignID !2516
    #dbg_assign(i32 71, !1164, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !2516, ptr %1020, !DIExpression(), !2484)
  %1021 = getelementptr inbounds nuw i8, ptr %2, i64 92, !dbg !2490
  store i32 0, ptr %1021, align 4, !dbg !2488, !DIAssignID !2517
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !2517, ptr %1021, !DIExpression(), !2484)
  %1022 = getelementptr inbounds nuw i8, ptr %2, i64 96, !dbg !2490
  store i32 96, ptr %1022, align 16, !dbg !2488, !DIAssignID !2518
    #dbg_assign(i32 96, !1164, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2518, ptr %1022, !DIExpression(), !2484)
  %1023 = getelementptr inbounds nuw i8, ptr %2, i64 100, !dbg !2490
  store i32 0, ptr %1023, align 4, !dbg !2488, !DIAssignID !2519
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !2519, ptr %1023, !DIExpression(), !2484)
  %1024 = getelementptr inbounds nuw i8, ptr %2, i64 104, !dbg !2490
  store i32 20, ptr %1024, align 8, !dbg !2488, !DIAssignID !2520
    #dbg_assign(i32 20, !1164, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !2520, ptr %1024, !DIExpression(), !2484)
  %1025 = getelementptr inbounds nuw i8, ptr %2, i64 108, !dbg !2490
  store i32 0, ptr %1025, align 4, !dbg !2488, !DIAssignID !2521
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !2521, ptr %1025, !DIExpression(), !2484)
  %1026 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !2490
  store i32 0, ptr %1026, align 16, !dbg !2488, !DIAssignID !2522
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !2522, ptr %1026, !DIExpression(), !2484)
  %1027 = getelementptr inbounds nuw i8, ptr %2, i64 116, !dbg !2490
  store i32 0, ptr %1027, align 4, !dbg !2488, !DIAssignID !2523
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !2523, ptr %1027, !DIExpression(), !2484)
  %1028 = getelementptr inbounds nuw i8, ptr %2, i64 120, !dbg !2490
  store i32 74, ptr %1028, align 8, !dbg !2488, !DIAssignID !2524
    #dbg_assign(i32 74, !1164, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !2524, ptr %1028, !DIExpression(), !2484)
  %1029 = getelementptr inbounds nuw i8, ptr %2, i64 124, !dbg !2490
  store i32 0, ptr %1029, align 4, !dbg !2488, !DIAssignID !2525
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !2525, ptr %1029, !DIExpression(), !2484)
  %1030 = getelementptr inbounds nuw i8, ptr %2, i64 128, !dbg !2490
  store i32 0, ptr %1030, align 16, !dbg !2488, !DIAssignID !2526
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !2526, ptr %1030, !DIExpression(), !2484)
  %1031 = getelementptr inbounds nuw i8, ptr %2, i64 132, !dbg !2490
  store i32 0, ptr %1031, align 4, !dbg !2488, !DIAssignID !2527
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !2527, ptr %1031, !DIExpression(), !2484)
  %1032 = getelementptr inbounds nuw i8, ptr %2, i64 136, !dbg !2490
  store i32 8, ptr %1032, align 8, !dbg !2488, !DIAssignID !2528
    #dbg_assign(i32 8, !1164, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !2528, ptr %1032, !DIExpression(), !2484)
  %1033 = getelementptr inbounds nuw i8, ptr %2, i64 140, !dbg !2490
  store i32 0, ptr %1033, align 4, !dbg !2488, !DIAssignID !2529
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !2529, ptr %1033, !DIExpression(), !2484)
  %1034 = getelementptr inbounds nuw i8, ptr %2, i64 144, !dbg !2490
  store i32 1, ptr %1034, align 16, !dbg !2488, !DIAssignID !2530
    #dbg_assign(i32 1, !1164, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !2530, ptr %1034, !DIExpression(), !2484)
  %1035 = getelementptr inbounds nuw i8, ptr %2, i64 148, !dbg !2490
  store i32 0, ptr %1035, align 4, !dbg !2488, !DIAssignID !2531
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !2531, ptr %1035, !DIExpression(), !2484)
  %1036 = getelementptr inbounds nuw i8, ptr %2, i64 152, !dbg !2490
  store i32 70, ptr %1036, align 8, !dbg !2488, !DIAssignID !2532
    #dbg_assign(i32 70, !1164, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !2532, ptr %1036, !DIExpression(), !2484)
  %1037 = getelementptr inbounds nuw i8, ptr %2, i64 156, !dbg !2490
  store i32 0, ptr %1037, align 4, !dbg !2488, !DIAssignID !2533
    #dbg_assign(i32 0, !1164, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !2533, ptr %1037, !DIExpression(), !2484)
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 160) #6, !dbg !2534
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !2535
  br label %1038, !dbg !2536

1038:                                             ; preds = %991, %994, %16, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !2537
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !2537
  ret void, !dbg !2538
}

; Function Attrs: noimplicitfloat
declare !dbg !2539 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2542 dso_local float @BtlStage_GetRadius() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2545 dso_local i32 @__fpclassifyf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2549 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2552 dso_local i32 @Battle_IsSplitScreen(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2555 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2558 dso_local void @Vu1Pkt_LoadProg4(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2559 dso_local void @Dma_AddZbuf(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @td_group_call4(i32 noundef %0, i32 noundef range(i32 0, 65536) %1, i32 noundef range(i32 0, 6) %2, i32 noundef range(i32 0, 65536) %3) unnamed_addr #0 !dbg !2562 {
    #dbg_value(i32 %0, !2566, !DIExpression(), !2571)
    #dbg_value(i32 %1, !2567, !DIExpression(), !2571)
    #dbg_value(i32 %2, !2568, !DIExpression(), !2571)
    #dbg_value(i32 %3, !2569, !DIExpression(), !2571)
  %5 = load i32, ptr @sLiquidActive, align 4, !dbg !2572
  %6 = icmp eq i32 %5, 0, !dbg !2573
  br i1 %6, label %15, label %7, !dbg !2574

7:                                                ; preds = %4
  %8 = load i32, ptr @sLiquidLavaTexture, align 4, !dbg !2575
  %9 = icmp slt i32 %8, 0, !dbg !2576
  br i1 %9, label %14, label %10, !dbg !2577

10:                                               ; preds = %7
    #dbg_value(i32 %2, !1585, !DIExpression(), !2578)
    #dbg_value(i32 %3, !1590, !DIExpression(), !2578)
  %11 = icmp eq i32 %2, 2, !dbg !2580
  %12 = icmp eq i32 %3, %8, !dbg !2581
  %13 = and i1 %11, %12, !dbg !2581
    #dbg_value(i1 %13, !2570, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2571)
  br i1 %13, label %14, label %15, !dbg !2582

14:                                               ; preds = %7, %10
  tail call void @Port_GsMarker(i32 noundef 32002) #6, !dbg !2584
  br label %15, !dbg !2584

15:                                               ; preds = %4, %14, %10
  %16 = phi i1 [ true, %14 ], [ false, %10 ], [ false, %4 ]
  %17 = icmp samesign ult i32 %1, 8192, !dbg !2585
  br i1 %17, label %18, label %24, !dbg !2587

18:                                               ; preds = %15
  %19 = zext nneg i32 %1 to i64, !dbg !2588
  %20 = getelementptr inbounds nuw i8, ptr @sTdEligible, i64 %19, !dbg !2588
  %21 = load i8, ptr %20, align 1, !dbg !2588
  %22 = icmp eq i8 %21, 0, !dbg !2589
  br i1 %22, label %24, label %23, !dbg !2590

23:                                               ; preds = %18
    #dbg_value(i32 %0, !2591, !DIExpression(), !2596)
  tail call void @Port_GsMarker(i32 noundef 32000) #6, !dbg !2598
  tail call void @Vu1Pkt_CallProg4(i32 noundef %0) #6, !dbg !2599
  tail call void @Port_GsMarker(i32 noundef 32001) #6, !dbg !2600
  br label %25, !dbg !2601

24:                                               ; preds = %18, %15
  tail call void @Vu1Pkt_CallProg4(i32 noundef %0) #6, !dbg !2602
  br label %25

25:                                               ; preds = %24, %23
  br i1 %16, label %26, label %27, !dbg !2603

26:                                               ; preds = %25
  tail call void @Port_GsMarker(i32 noundef 32003) #6, !dbg !2605
  br label %27, !dbg !2605

27:                                               ; preds = %26, %25
  ret void, !dbg !2606
}

; Function Attrs: noimplicitfloat
declare !dbg !2607 dso_local void @EftStageScroll_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_SetTestOpaque() local_unnamed_addr #0 !dbg !1864 {
  %1 = alloca [12 x i32], align 16, !DIAssignID !2608
    #dbg_assign(i1 poison, !1863, !DIExpression(), !2608, ptr %1, !DIExpression(), !2609)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !2610
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %1, ptr noundef nonnull align 16 dereferenceable(48) @__const.StgModel_SetTestOpaque.pkt, i64 48, i1 false), !dbg !2611, !DIAssignID !2612
    #dbg_assign(i1 poison, !1863, !DIExpression(), !2612, ptr %1, !DIExpression(), !2609)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 48) #6, !dbg !2613
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !2614
  ret void, !dbg !2615
}

; Function Attrs: noimplicitfloat
declare !dbg !2616 dso_local i32 @Port_StoryCh9PodMatrix(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2620 dso_local void @Vu1Pkt_LoadProg4Prop(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2623 dso_local void @Vu1Pkt_CallProg4(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2624 dso_local void @Dma_AddFillRect(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgModel_SetBlendEnv() local_unnamed_addr #0 !dbg !2196 {
  %1 = alloca [20 x i32], align 16, !DIAssignID !2627
    #dbg_assign(i1 poison, !2195, !DIExpression(), !2627, ptr %1, !DIExpression(), !2628)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !2629
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(80) %1, ptr noundef nonnull align 16 dereferenceable(80) @__const.StgModel_SetBlendEnv.pkt, i64 80, i1 false), !dbg !2630, !DIAssignID !2631
    #dbg_assign(i1 poison, !2195, !DIExpression(), !2631, ptr %1, !DIExpression(), !2628)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 80) #6, !dbg !2632
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !2633
  ret void, !dbg !2634
}

; Function Attrs: noimplicitfloat
declare !dbg !2635 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_GroundMaterialReset() local_unnamed_addr #4 !dbg !2638 {
  store ptr addrspace(271) null, ptr @sGcProfileTex, align 4, !dbg !2639
  store i32 -1, ptr @sGcProfileStage, align 4, !dbg !2640
  store i32 0, ptr @sGcProfileCount, align 4, !dbg !2641
  store ptr addrspace(271) null, ptr @sGcProfile, align 4, !dbg !2642
  ret void, !dbg !2643
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_GroundStageMaterial(i32 noundef %0) local_unnamed_addr #0 !dbg !2644 {
    #dbg_value(i32 %0, !2648, !DIExpression(), !2650)
  %2 = tail call fastcc ptr @gc_material_profile(i32 noundef %0) #7, !dbg !2651
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2652
    #dbg_value(ptr addrspace(271) %3, !2649, !DIExpression(), !2650)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2653
  br i1 %4, label %8, label %5, !dbg !2654

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !2655
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2655
  br label %8, !dbg !2656

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ -1, %1 ], !dbg !2657
  ret i32 %9, !dbg !2658
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc ptr @gc_material_profile(i32 noundef %0) unnamed_addr #0 !dbg !2659 {
    #dbg_value(i32 %0, !2664, !DIExpression(), !2672)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2673
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !2675
  br i1 %3, label %173, label %4, !dbg !2676

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !2677
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2677
  %7 = and i32 %6, 1, !dbg !2678
  %8 = icmp eq i32 %7, 0, !dbg !2679
  br i1 %8, label %9, label %173, !dbg !2680

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !2681
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2681
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !2682
  br i1 %12, label %173, label %13, !dbg !2683

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !2684
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2684
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !2685
  br i1 %16, label %173, label %17, !dbg !2686

17:                                               ; preds = %13
    #dbg_value(ptr addrspace(271) %11, !2665, !DIExpression(), !2672)
  %18 = load i32, ptr addrspace(271) %11, align 4, !dbg !2687
  %19 = add i32 %18, -256, !dbg !2689
  %20 = icmp ult i32 %19, -255, !dbg !2689
  br i1 %20, label %173, label %21, !dbg !2689

21:                                               ; preds = %17
  %22 = load ptr addrspace(271), ptr @sGcProfileTex, align 4, !dbg !2690
  %23 = icmp eq ptr addrspace(271) %22, %11, !dbg !2692
  %24 = load i32, ptr @sGcProfileStage, align 4
  %25 = icmp eq i32 %24, %0
  %26 = select i1 %23, i1 %25, i1 false, !dbg !2693
  %27 = load i32, ptr @sGcProfileCount, align 4
  %28 = icmp eq i32 %27, %18
  %29 = select i1 %26, i1 %28, i1 false, !dbg !2693
  br i1 %29, label %30, label %33, !dbg !2693

30:                                               ; preds = %21
  %31 = load ptr addrspace(271), ptr @sGcProfile, align 4, !dbg !2694
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !2695
  br label %173, !dbg !2696

33:                                               ; preds = %21
  store ptr addrspace(271) %11, ptr @sGcProfileTex, align 4, !dbg !2697
  store i32 %0, ptr @sGcProfileStage, align 4, !dbg !2698
  store i32 %18, ptr @sGcProfileCount, align 4, !dbg !2699
  store ptr addrspace(271) null, ptr @sGcProfile, align 4, !dbg !2700
    #dbg_value(ptr poison, !2701, !DIExpression(), !2713)
    #dbg_value(i32 -2128831035, !2715, !DIExpression(), !2721)
    #dbg_value(i32 %18, !2720, !DIExpression(), !2721)
  %34 = xor i32 %18, -2128831035, !dbg !2723
  %35 = mul i32 %34, 16777619, !dbg !2724
    #dbg_value(i32 %35, !2706, !DIExpression(), !2713)
    #dbg_value(i32 0, !2707, !DIExpression(), !2713)
  %36 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2725
    #dbg_value(ptr %36, !2701, !DIExpression(), !2713)
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 16
  %38 = load ptr addrspace(271), ptr %37, align 4
  br label %39, !dbg !2726

39:                                               ; preds = %129, %33
  %40 = phi i32 [ %35, %33 ], [ %130, %129 ]
  %41 = phi i32 [ 0, %33 ], [ %131, %129 ]
    #dbg_value(i32 %40, !2706, !DIExpression(), !2713)
    #dbg_value(i32 %41, !2707, !DIExpression(), !2713)
  %42 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %38, i32 %41, !dbg !2727
    #dbg_value(ptr addrspace(271) %42, !2709, !DIExpression(), !2728)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !2729
  %44 = load i32, ptr addrspace(271) %43, align 8, !dbg !2729
    #dbg_value(i32 %40, !2715, !DIExpression(), !2730)
    #dbg_value(i32 %44, !2720, !DIExpression(), !2730)
  %45 = xor i32 %44, %40, !dbg !2732
  %46 = mul i32 %45, 16777619, !dbg !2733
    #dbg_value(i32 %46, !2706, !DIExpression(), !2713)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !2734
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !2734
    #dbg_value(i32 %46, !2715, !DIExpression(), !2735)
    #dbg_value(i32 %48, !2720, !DIExpression(), !2735)
  %49 = xor i32 %46, %48, !dbg !2737
  %50 = mul i32 %49, 16777619, !dbg !2738
    #dbg_value(i32 %50, !2706, !DIExpression(), !2713)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !2739
  %52 = load i32, ptr addrspace(271) %51, align 8, !dbg !2739
    #dbg_value(i32 %50, !2715, !DIExpression(), !2740)
    #dbg_value(i32 %52, !2720, !DIExpression(), !2740)
  %53 = xor i32 %50, %52, !dbg !2742
  %54 = mul i32 %53, 16777619, !dbg !2743
    #dbg_value(i32 %54, !2706, !DIExpression(), !2713)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 20, !dbg !2744
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2744
    #dbg_value(i32 %54, !2715, !DIExpression(), !2745)
    #dbg_value(i32 %56, !2720, !DIExpression(), !2745)
  %57 = xor i32 %54, %56, !dbg !2747
  %58 = mul i32 %57, 16777619, !dbg !2748
    #dbg_value(i32 %58, !2706, !DIExpression(), !2713)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !2749
  %60 = load i32, ptr addrspace(271) %59, align 8, !dbg !2749
    #dbg_value(i32 %58, !2715, !DIExpression(), !2750)
    #dbg_value(i32 %60, !2720, !DIExpression(), !2750)
  %61 = xor i32 %58, %60, !dbg !2752
  %62 = mul i32 %61, 16777619, !dbg !2753
    #dbg_value(i32 %62, !2706, !DIExpression(), !2713)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 28, !dbg !2754
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !2754
    #dbg_value(i32 %62, !2715, !DIExpression(), !2755)
    #dbg_value(i32 %64, !2720, !DIExpression(), !2755)
  %65 = xor i32 %62, %64, !dbg !2757
  %66 = mul i32 %65, 16777619, !dbg !2758
    #dbg_value(i32 %66, !2706, !DIExpression(), !2713)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 48, !dbg !2759
  %68 = load i64, ptr addrspace(271) %67, align 8, !dbg !2759
  %69 = trunc i64 %68 to i32, !dbg !2760
    #dbg_value(i32 %66, !2715, !DIExpression(), !2761)
    #dbg_value(i32 %69, !2720, !DIExpression(), !2761)
  %70 = xor i32 %66, %69, !dbg !2763
  %71 = mul i32 %70, 16777619, !dbg !2764
    #dbg_value(i32 %71, !2706, !DIExpression(), !2713)
  %72 = lshr i64 %68, 32, !dbg !2765
  %73 = trunc nuw i64 %72 to i32, !dbg !2766
    #dbg_value(i32 %71, !2715, !DIExpression(), !2767)
    #dbg_value(i32 %73, !2720, !DIExpression(), !2767)
  %74 = xor i32 %71, %73, !dbg !2769
  %75 = mul i32 %74, 16777619, !dbg !2770
    #dbg_value(i32 %75, !2706, !DIExpression(), !2713)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !2771
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !2771
  %78 = icmp eq i32 %77, 0, !dbg !2773
  br i1 %78, label %102, label %79, !dbg !2774

79:                                               ; preds = %39
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 60, !dbg !2775
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !2775
  %82 = icmp ne ptr addrspace(271) %81, null, !dbg !2776
  %83 = icmp sgt i32 %48, 111
  %84 = select i1 %82, i1 %83, i1 false, !dbg !2777
  br i1 %84, label %85, label %102, !dbg !2777

85:                                               ; preds = %79
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 96, !dbg !2778
    #dbg_value(ptr addrspace(271) %86, !2712, !DIExpression(), !2728)
    #dbg_value(i32 %75, !2706, !DIExpression(), !2713)
    #dbg_value(i32 0, !2708, !DIExpression(), !2713)
  %87 = load i32, ptr addrspace(271) %86, align 1, !dbg !2780
    #dbg_value(i32 %75, !2715, !DIExpression(), !2782)
    #dbg_value(i32 %87, !2720, !DIExpression(), !2782)
  %88 = xor i32 %87, %75, !dbg !2784
  %89 = mul i32 %88, 16777619, !dbg !2785
    #dbg_value(i32 %89, !2706, !DIExpression(), !2713)
    #dbg_value(i32 1, !2708, !DIExpression(), !2713)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 100, !dbg !2780
  %91 = load i32, ptr addrspace(271) %90, align 1, !dbg !2780
    #dbg_value(i32 %89, !2715, !DIExpression(), !2782)
    #dbg_value(i32 %91, !2720, !DIExpression(), !2782)
  %92 = xor i32 %89, %91, !dbg !2784
  %93 = mul i32 %92, 16777619, !dbg !2786
    #dbg_value(i32 %93, !2706, !DIExpression(), !2713)
    #dbg_value(i32 2, !2708, !DIExpression(), !2713)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 104, !dbg !2780
  %95 = load i32, ptr addrspace(271) %94, align 1, !dbg !2780
    #dbg_value(i32 %93, !2715, !DIExpression(), !2782)
    #dbg_value(i32 %95, !2720, !DIExpression(), !2782)
  %96 = xor i32 %93, %95, !dbg !2784
  %97 = mul i32 %96, 16777619, !dbg !2787
    #dbg_value(i32 %97, !2706, !DIExpression(), !2713)
    #dbg_value(i32 3, !2708, !DIExpression(), !2713)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 108, !dbg !2780
  %99 = load i32, ptr addrspace(271) %98, align 1, !dbg !2780
    #dbg_value(i32 %97, !2715, !DIExpression(), !2782)
    #dbg_value(i32 %99, !2720, !DIExpression(), !2782)
  %100 = xor i32 %97, %99, !dbg !2784
  %101 = mul i32 %100, 16777619, !dbg !2788
    #dbg_value(i32 %101, !2706, !DIExpression(), !2713)
    #dbg_value(i32 4, !2708, !DIExpression(), !2713)
  br label %102, !dbg !2789

102:                                              ; preds = %85, %79, %39
  %103 = phi i32 [ %75, %79 ], [ %75, %39 ], [ %101, %85 ], !dbg !2791
    #dbg_value(i32 %103, !2706, !DIExpression(), !2713)
  %104 = load i32, ptr addrspace(271) %42, align 8, !dbg !2789
  %105 = icmp eq i32 %104, 0, !dbg !2792
  br i1 %105, label %129, label %106, !dbg !2793

106:                                              ; preds = %102
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 56, !dbg !2794
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 8, !dbg !2794
  %109 = icmp ne ptr addrspace(271) %108, null, !dbg !2795
  %110 = icmp sgt i32 %44, 111
  %111 = select i1 %109, i1 %110, i1 false, !dbg !2796
  br i1 %111, label %112, label %129, !dbg !2796

112:                                              ; preds = %106
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 96, !dbg !2797
    #dbg_value(ptr addrspace(271) %113, !2712, !DIExpression(), !2728)
    #dbg_value(i32 %103, !2706, !DIExpression(), !2713)
    #dbg_value(i32 0, !2708, !DIExpression(), !2713)
  %114 = load i32, ptr addrspace(271) %113, align 1, !dbg !2799
    #dbg_value(i32 %103, !2715, !DIExpression(), !2801)
    #dbg_value(i32 %114, !2720, !DIExpression(), !2801)
  %115 = xor i32 %114, %103, !dbg !2803
  %116 = mul i32 %115, 16777619, !dbg !2804
    #dbg_value(i32 %116, !2706, !DIExpression(), !2713)
    #dbg_value(i32 1, !2708, !DIExpression(), !2713)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 100, !dbg !2799
  %118 = load i32, ptr addrspace(271) %117, align 1, !dbg !2799
    #dbg_value(i32 %116, !2715, !DIExpression(), !2801)
    #dbg_value(i32 %118, !2720, !DIExpression(), !2801)
  %119 = xor i32 %116, %118, !dbg !2803
  %120 = mul i32 %119, 16777619, !dbg !2805
    #dbg_value(i32 %120, !2706, !DIExpression(), !2713)
    #dbg_value(i32 2, !2708, !DIExpression(), !2713)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 104, !dbg !2799
  %122 = load i32, ptr addrspace(271) %121, align 1, !dbg !2799
    #dbg_value(i32 %120, !2715, !DIExpression(), !2801)
    #dbg_value(i32 %122, !2720, !DIExpression(), !2801)
  %123 = xor i32 %120, %122, !dbg !2803
  %124 = mul i32 %123, 16777619, !dbg !2806
    #dbg_value(i32 %124, !2706, !DIExpression(), !2713)
    #dbg_value(i32 3, !2708, !DIExpression(), !2713)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 108, !dbg !2799
  %126 = load i32, ptr addrspace(271) %125, align 1, !dbg !2799
    #dbg_value(i32 %124, !2715, !DIExpression(), !2801)
    #dbg_value(i32 %126, !2720, !DIExpression(), !2801)
  %127 = xor i32 %124, %126, !dbg !2803
  %128 = mul i32 %127, 16777619, !dbg !2807
    #dbg_value(i32 %128, !2706, !DIExpression(), !2713)
    #dbg_value(i32 4, !2708, !DIExpression(), !2713)
  br label %129, !dbg !2808

129:                                              ; preds = %112, %106, %102
  %130 = phi i32 [ %103, %106 ], [ %103, %102 ], [ %128, %112 ], !dbg !2791
    #dbg_value(i32 %130, !2706, !DIExpression(), !2713)
  %131 = add nuw nsw i32 %41, 1, !dbg !2808
    #dbg_value(i32 %131, !2707, !DIExpression(), !2713)
  %132 = icmp eq i32 %131, %18, !dbg !2809
  br i1 %132, label %133, label %39, !dbg !2810, !llvm.loop !2811

133:                                              ; preds = %129
    #dbg_value(i32 %130, !2666, !DIExpression(), !2672)
  %134 = tail call i32 @PortStages_ImportedArena(i32 noundef %0) #6, !dbg !2814
    #dbg_value(i32 %134, !2668, !DIExpression(), !2672)
    #dbg_value(i32 0, !2667, !DIExpression(), !2672)
  %135 = icmp ne i32 %134, 0
  %136 = sub nsw i32 0, %134
  br label %137, !dbg !2815

137:                                              ; preds = %133, %156
  %138 = phi i64 [ 0, %133 ], [ %157, %156 ]
    #dbg_value(i64 %138, !2667, !DIExpression(), !2672)
  %139 = getelementptr inbounds nuw %struct.GcGroundProfile, ptr @sGcGroundProfiles, i64 %138, !dbg !2816
  %140 = addrspacecast ptr %139 to ptr addrspace(271), !dbg !2817
    #dbg_value(ptr addrspace(271) %140, !2669, !DIExpression(), !2818)
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !2819
  %142 = icmp eq i32 %141, %0, !dbg !2821
  %143 = icmp eq i32 %141, %136
  %144 = select i1 %135, i1 %143, i1 false
  %145 = select i1 %142, i1 true, i1 %144, !dbg !2822
  br i1 %145, label %146, label %156, !dbg !2822

146:                                              ; preds = %137
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 4, !dbg !2823
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !2823
  %149 = load i32, ptr addrspace(271) %11, align 4, !dbg !2824
  %150 = icmp eq i32 %148, %149, !dbg !2825
  br i1 %150, label %151, label %156, !dbg !2826

151:                                              ; preds = %146
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 12, !dbg !2827
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !2827
  %154 = icmp eq i32 %153, %130, !dbg !2828
  br i1 %154, label %155, label %156, !dbg !2829

155:                                              ; preds = %151
  store ptr addrspace(271) %140, ptr @sGcProfile, align 4, !dbg !2830
  br label %162

156:                                              ; preds = %137, %151, %146
  %157 = add nuw nsw i64 %138, 1, !dbg !2832
    #dbg_value(i64 %157, !2667, !DIExpression(), !2672)
  %158 = icmp eq i64 %157, 81, !dbg !2833
  br i1 %158, label %159, label %137, !dbg !2834, !llvm.loop !2835

159:                                              ; preds = %156
  %160 = load ptr addrspace(271), ptr @sGcProfile, align 4, !dbg !2838
  %161 = load i32, ptr addrspace(271) %11, align 4, !dbg !2839
  br label %162, !dbg !2839

162:                                              ; preds = %159, %155
  %163 = phi i32 [ %161, %159 ], [ %148, %155 ], !dbg !2839
  %164 = phi ptr addrspace(271) [ %160, %159 ], [ %140, %155 ], !dbg !2838
  %165 = icmp eq ptr addrspace(271) %164, null, !dbg !2840
  br i1 %165, label %169, label %166, !dbg !2841

166:                                              ; preds = %162
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 8, !dbg !2842
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !2842
  br label %169, !dbg !2838

169:                                              ; preds = %162, %166
  %170 = phi i32 [ %168, %166 ], [ -1, %162 ], !dbg !2838
  tail call void @Port_GroundTrace(ptr noundef nonnull @.str, i32 noundef %0, i32 noundef %163, i32 noundef %130, i32 noundef %170) #6, !dbg !2843
  %171 = load ptr addrspace(271), ptr @sGcProfile, align 4, !dbg !2844
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !2845
  br label %173, !dbg !2846

173:                                              ; preds = %17, %1, %4, %9, %13, %169, %30
  %174 = phi ptr [ %172, %169 ], [ null, %1 ], [ %32, %30 ], [ null, %13 ], [ null, %9 ], [ null, %4 ], [ null, %17 ], !dbg !2672
  ret ptr %174, !dbg !2847
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_GroundStageTexture(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2848 {
    #dbg_value(i32 %0, !2852, !DIExpression(), !2857)
    #dbg_value(i32 %1, !2853, !DIExpression(), !2857)
  %3 = tail call fastcc ptr @gc_material_profile(i32 noundef %0) #7, !dbg !2858
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2859
    #dbg_value(ptr addrspace(271) %4, !2854, !DIExpression(), !2857)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2860
  %6 = icmp ugt i32 %1, 2, !dbg !2862
  %7 = or i1 %6, %5, !dbg !2862
  br i1 %7, label %45, label %8, !dbg !2862

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2863
  %10 = getelementptr inbounds nuw i32, ptr addrspace(271) %9, i32 %1, !dbg !2864
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2865
    #dbg_value(i32 %11, !2856, !DIExpression(), !2857)
  %12 = icmp slt i32 %11, 0, !dbg !2866
  br i1 %12, label %45, label %13, !dbg !2868

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2869
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2869
  %16 = icmp slt i32 %11, %15, !dbg !2870
  br i1 %16, label %17, label %45, !dbg !2871

17:                                               ; preds = %13
  %18 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !2872
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 88, !dbg !2873
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !2873
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !2874
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2874
  %23 = getelementptr inbounds nuw %struct.TexEntry, ptr addrspace(271) %22, i32 %11, !dbg !2875
    #dbg_value(ptr addrspace(271) %23, !2855, !DIExpression(), !2857)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 56, !dbg !2876
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 8, !dbg !2876
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !2878
  br i1 %26, label %45, label %27, !dbg !2879

27:                                               ; preds = %17
  %28 = load i32, ptr addrspace(271) %23, align 8, !dbg !2880
  %29 = icmp eq i32 %28, 0, !dbg !2881
  br i1 %29, label %45, label %30, !dbg !2882

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !2883
  %32 = load i32, ptr addrspace(271) %31, align 8, !dbg !2883
  %33 = icmp slt i32 %32, 1, !dbg !2884
  br i1 %33, label %45, label %34, !dbg !2885

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !2886
  %36 = load i32, ptr addrspace(271) %35, align 8, !dbg !2886
  %37 = add i32 %36, -1025, !dbg !2887
  %38 = icmp ult i32 %37, -1024, !dbg !2887
  br i1 %38, label %45, label %39, !dbg !2887

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !2888
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !2888
  %42 = icmp ugt i32 %41, 16, !dbg !2889
  %43 = addrspacecast ptr addrspace(271) %23 to ptr
  %44 = select i1 %42, ptr null, ptr %43, !dbg !2889
  br label %45, !dbg !2889

45:                                               ; preds = %39, %17, %27, %30, %34, %8, %13, %2
  %46 = phi ptr [ null, %17 ], [ null, %2 ], [ null, %8 ], [ null, %13 ], [ %44, %39 ], [ null, %34 ], [ null, %30 ], [ null, %27 ], !dbg !2857
  ret ptr %46, !dbg !2890
}

; Function Attrs: noimplicitfloat
declare !dbg !2891 dso_local i32 @PortStages_ImportedArena(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2892 dso_local i32 @Battle_GetStage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2893 dso_local i32 @Port_TerrainSnapshot(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @td_static_cell(ptr noundef readonly captures(address_is_null) %0, i32 noundef %1) unnamed_addr #0 !dbg !2897 {
  br label %3

3:                                                ; preds = %15, %2
  %4 = phi ptr [ %0, %2 ], [ %40, %15 ]
  %5 = phi i32 [ %1, %2 ], [ %17, %15 ]
    #dbg_value(ptr %4, !2901, !DIExpression(), !2907)
    #dbg_value(i32 %5, !2902, !DIExpression(), !2907)
  %6 = icmp eq ptr %4, null, !dbg !2908
  %7 = icmp sgt i32 %5, 20
  %8 = or i1 %6, %7, !dbg !2910
  br i1 %8, label %50, label %9, !dbg !2910

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 56
    #dbg_value(i32 0, !2903, !DIExpression(), !2907)
  %11 = load i32, ptr %10, align 4, !dbg !2911
  %12 = icmp sgt i32 %11, 0, !dbg !2913
  br i1 %12, label %13, label %15, !dbg !2914

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 60
  br label %41, !dbg !2914

15:                                               ; preds = %41, %9
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %17 = add nsw i32 %5, 1
    #dbg_value(i64 0, !2904, !DIExpression(), !2907)
    #dbg_value(i64 0, !2905, !DIExpression(), !2907)
    #dbg_value(i64 0, !2906, !DIExpression(), !2907)
  %18 = load ptr addrspace(271), ptr %16, align 4, !dbg !2915
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2915
  tail call fastcc void @td_static_cell(ptr noundef %19, i32 noundef %17) #7, !dbg !2919
    #dbg_value(i64 1, !2906, !DIExpression(), !2907)
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2915
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !2915
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2915
  tail call fastcc void @td_static_cell(ptr noundef %22, i32 noundef %17) #7, !dbg !2919
    #dbg_value(i64 2, !2906, !DIExpression(), !2907)
    #dbg_value(i64 1, !2905, !DIExpression(), !2907)
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 12
    #dbg_value(i64 0, !2906, !DIExpression(), !2907)
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !2915
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2915
  tail call fastcc void @td_static_cell(ptr noundef %25, i32 noundef %17) #7, !dbg !2919
    #dbg_value(i64 1, !2906, !DIExpression(), !2907)
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2915
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !2915
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2915
  tail call fastcc void @td_static_cell(ptr noundef %28, i32 noundef %17) #7, !dbg !2919
    #dbg_value(i64 2, !2906, !DIExpression(), !2907)
    #dbg_value(i64 2, !2905, !DIExpression(), !2907)
    #dbg_value(i64 1, !2904, !DIExpression(), !2907)
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 20
    #dbg_value(i64 0, !2905, !DIExpression(), !2907)
    #dbg_value(i64 0, !2906, !DIExpression(), !2907)
  %30 = load ptr addrspace(271), ptr %29, align 4, !dbg !2915
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2915
  tail call fastcc void @td_static_cell(ptr noundef %31, i32 noundef %17) #7, !dbg !2919
    #dbg_value(i64 1, !2906, !DIExpression(), !2907)
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !2915
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !2915
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !2915
  tail call fastcc void @td_static_cell(ptr noundef %34, i32 noundef %17) #7, !dbg !2919
    #dbg_value(i64 2, !2906, !DIExpression(), !2907)
    #dbg_value(i64 1, !2905, !DIExpression(), !2907)
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 28
    #dbg_value(i64 0, !2906, !DIExpression(), !2907)
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !2915
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !2915
  tail call fastcc void @td_static_cell(ptr noundef %37, i32 noundef %17) #7, !dbg !2919
    #dbg_value(i64 1, !2906, !DIExpression(), !2907)
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !2915
  %39 = load ptr addrspace(271), ptr %38, align 4, !dbg !2915
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !2915
    #dbg_value(i64 2, !2906, !DIExpression(), !2907)
    #dbg_value(i64 2, !2905, !DIExpression(), !2907)
    #dbg_value(i64 2, !2904, !DIExpression(), !2907)
  br label %3, !dbg !2919

41:                                               ; preds = %13, %41
  %42 = phi i32 [ 0, %13 ], [ %47, %41 ]
    #dbg_value(i32 %42, !2903, !DIExpression(), !2907)
  %43 = load ptr addrspace(271), ptr %14, align 4, !dbg !2920
  %44 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %43, i32 %42, !dbg !2921
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !2921
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2921
  tail call fastcc void @td_static_part(ptr noundef %46) #7, !dbg !2922
  %47 = add nuw nsw i32 %42, 1, !dbg !2923
    #dbg_value(i32 %47, !2903, !DIExpression(), !2907)
  %48 = load i32, ptr %10, align 4, !dbg !2911
  %49 = icmp slt i32 %47, %48, !dbg !2924
  br i1 %49, label %41, label %15, !dbg !2925, !llvm.loop !2926

50:                                               ; preds = %3
  ret void, !dbg !2929
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @td_static_part(ptr noundef readonly captures(address) %0) unnamed_addr #0 !dbg !2930 {
    #dbg_value(ptr poison, !2947, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2955)
    #dbg_value(ptr poison, !2947, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2955)
    #dbg_value(ptr %0, !2934, !DIExpression(), !2957)
    #dbg_value(i32 0, !2937, !DIExpression(), !2957)
  %2 = icmp eq ptr %0, null, !dbg !2958
  br i1 %2, label %328, label %3, !dbg !2960

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !2961
  %5 = load i16, ptr %4, align 2, !dbg !2961
  %6 = and i16 %5, 1, !dbg !2962
  %7 = icmp eq i16 %6, 0, !dbg !2963
  br i1 %7, label %328, label %8, !dbg !2964

8:                                                ; preds = %3
    #dbg_value(ptr %0, !2965, !DIExpression(), !2975)
    #dbg_value(i32 0, !2970, !DIExpression(), !2975)
  %9 = load ptr addrspace(271), ptr @gBtlStage, align 4
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68
  %11 = load i32, ptr addrspace(271) %10, align 4
  %12 = icmp eq i32 %11, 0, !dbg !2977
  br i1 %12, label %74, label %13, !dbg !2978

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4
  %16 = addrspacecast ptr %0 to ptr addrspace(271)
  br label %17, !dbg !2978

17:                                               ; preds = %71, %13
  %18 = phi i32 [ 0, %13 ], [ %72, %71 ]
    #dbg_value(i32 %18, !2970, !DIExpression(), !2975)
  %19 = getelementptr inbounds nuw %struct.StgMObj, ptr addrspace(271) %15, i32 %18, !dbg !2979
    #dbg_value(ptr addrspace(271) %19, !2972, !DIExpression(), !2980)
    #dbg_value(i32 0, !2971, !DIExpression(), !2975)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2981
  %22 = icmp eq ptr addrspace(271) %21, %16, !dbg !2984
  br i1 %22, label %23, label %32, !dbg !2985

23:                                               ; preds = %48, %44, %40, %36, %32, %17
  %24 = phi i32 [ 0, %17 ], [ 1, %32 ], [ 0, %36 ], [ 1, %40 ], [ 0, %44 ], [ 1, %48 ]
  %25 = load i32, ptr addrspace(271) %19, align 4, !dbg !2986
  %26 = and i32 %25, %24, !dbg !2987
  %27 = icmp eq i32 %26, 0, !dbg !2987
  br i1 %27, label %328, label %28, !dbg !2987

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2988
  %30 = load ptr addrspace(271), ptr %29, align 4, !dbg !2988
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !2989
  br i1 %31, label %74, label %328, !dbg !2990

32:                                               ; preds = %17
    #dbg_value(i32 1, !2971, !DIExpression(), !2975)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !2981
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !2981
  %35 = icmp eq ptr addrspace(271) %34, %16, !dbg !2991
  br i1 %35, label %23, label %36, !dbg !2992

36:                                               ; preds = %32
    #dbg_value(i32 2, !2971, !DIExpression(), !2975)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 20, !dbg !2981
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !2981
  %39 = icmp eq ptr addrspace(271) %38, %16, !dbg !2993
  br i1 %39, label %23, label %40, !dbg !2994

40:                                               ; preds = %36
    #dbg_value(i32 3, !2971, !DIExpression(), !2975)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 24, !dbg !2981
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !2981
  %43 = icmp eq ptr addrspace(271) %42, %16, !dbg !2995
  br i1 %43, label %23, label %44, !dbg !2996

44:                                               ; preds = %40
    #dbg_value(i32 4, !2971, !DIExpression(), !2975)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 28, !dbg !2981
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !2981
  %47 = icmp eq ptr addrspace(271) %46, %16, !dbg !2997
  br i1 %47, label %23, label %48, !dbg !2998

48:                                               ; preds = %44
    #dbg_value(i32 5, !2971, !DIExpression(), !2975)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !2981
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !2981
  %51 = icmp eq ptr addrspace(271) %50, %16, !dbg !2999
  br i1 %51, label %23, label %52, !dbg !3000

52:                                               ; preds = %48
    #dbg_value(i32 6, !2971, !DIExpression(), !2975)
  %53 = load i32, ptr addrspace(271) %19, align 4, !dbg !3001
  %54 = and i32 %53, 2, !dbg !3003
  %55 = icmp eq i32 %54, 0, !dbg !3004
  br i1 %55, label %71, label %56, !dbg !3005

56:                                               ; preds = %52
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 36
  %58 = load i32, ptr addrspace(271) %57, align 4
    #dbg_value(i32 0, !2971, !DIExpression(), !2975)
  %59 = icmp eq i32 %58, 0, !dbg !3006
  br i1 %59, label %71, label %60, !dbg !3008

60:                                               ; preds = %56
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 40
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4
  br label %66, !dbg !3008

63:                                               ; preds = %66
  %64 = add nuw i32 %67, 1, !dbg !3009
    #dbg_value(i32 poison, !2971, !DIExpression(), !2975)
  %65 = icmp eq i32 %64, %58, !dbg !3010
  br i1 %65, label %71, label %66, !dbg !3011, !llvm.loop !3012

66:                                               ; preds = %63, %60
  %67 = phi i32 [ 0, %60 ], [ %64, %63 ]
    #dbg_value(i32 %67, !2971, !DIExpression(), !2975)
  %68 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %62, i32 %67, !dbg !3015
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !3015
  %70 = icmp eq ptr addrspace(271) %69, %16, !dbg !3017
    #dbg_value(i32 %67, !2971, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2975)
  br i1 %70, label %328, label %63, !dbg !3018

71:                                               ; preds = %63, %56, %52
  %72 = add nuw i32 %18, 1, !dbg !3019
    #dbg_value(i32 %72, !2970, !DIExpression(), !2975)
  %73 = icmp eq i32 %72, %11, !dbg !3020
  br i1 %73, label %74, label %17, !dbg !3021, !llvm.loop !3022

74:                                               ; preds = %71, %8, %28
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3025
    #dbg_value(i32 0, !2936, !DIExpression(), !2957)
    #dbg_value(i32 0, !2937, !DIExpression(), !2957)
  %76 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTdVisibility, i64 4), align 4, !dbg !3027
  %77 = icmp sgt i32 %76, 0, !dbg !3028
  br i1 %77, label %78, label %147, !dbg !3029

78:                                               ; preds = %74
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %82 = load float, ptr %80, align 4, !dbg !3030
  br label %83, !dbg !3029

83:                                               ; preds = %78, %141
  %84 = phi i32 [ %76, %78 ], [ %142, %141 ]
  %85 = phi float [ %82, %78 ], [ %143, %141 ], !dbg !3030
  %86 = phi i64 [ 0, %78 ], [ %144, %141 ]
    #dbg_value(i64 %86, !2936, !DIExpression(), !2957)
  %87 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTdVisibility, i64 16), i64 %86, !dbg !3031
  %88 = addrspacecast ptr %87 to ptr addrspace(271), !dbg !3032
    #dbg_value(ptr addrspace(271) %88, !2938, !DIExpression(), !3033)
    #dbg_value(ptr %87, !2954, !DIExpression(), !2955)
    #dbg_value(ptr undef, !2947, !DIExpression(), !2955)
  %89 = load float, ptr %87, align 4, !dbg !3034
  %90 = getelementptr inbounds nuw i8, ptr %87, i64 12, !dbg !3035
  %91 = load float, ptr %90, align 4, !dbg !3035
    #dbg_value(float %89, !3036, !DIExpression(), !3042)
    #dbg_value(float %91, !3041, !DIExpression(), !3042)
  %92 = fcmp olt float %89, %91, !dbg !3044
  %93 = select i1 %92, float %89, float %91, !dbg !3045
  %94 = getelementptr inbounds nuw i8, ptr %87, i64 20, !dbg !3046
  %95 = load float, ptr %94, align 4, !dbg !3046
  %96 = fsub float %93, %95, !dbg !3047
    #dbg_value(float %96, !2942, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3033)
    #dbg_value(float poison, !3036, !DIExpression(), !3048)
    #dbg_value(float poison, !3041, !DIExpression(), !3048)
    #dbg_value(float poison, !2942, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3033)
    #dbg_value(float %89, !3050, !DIExpression(), !3054)
    #dbg_value(float %91, !3053, !DIExpression(), !3054)
  %97 = fcmp ogt float %89, %91, !dbg !3056
  %98 = select i1 %97, float %89, float %91, !dbg !3057
  %99 = fadd float %95, %98, !dbg !3058
    #dbg_value(float %99, !2942, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3033)
    #dbg_value(float poison, !3050, !DIExpression(), !3059)
    #dbg_value(float poison, !3053, !DIExpression(), !3059)
    #dbg_value(float poison, !2942, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3033)
  %100 = load float, ptr %79, align 4, !dbg !3061
  %101 = fadd float %100, %85, !dbg !3062
  %102 = fcmp ult float %101, %96, !dbg !3063
  %103 = fsub float %100, %85
  %104 = fcmp ugt float %103, %99
  %105 = or i1 %102, %104, !dbg !3064
  br i1 %105, label %141, label %106, !dbg !3064

106:                                              ; preds = %83
  %107 = getelementptr inbounds nuw i8, ptr %87, i64 8, !dbg !3065
  %108 = load float, ptr %107, align 4, !dbg !3065
    #dbg_value(float %108, !3036, !DIExpression(), !3048)
    #dbg_value(float %108, !3050, !DIExpression(), !3059)
  %109 = getelementptr inbounds nuw i8, ptr %87, i64 16, !dbg !3066
  %110 = load float, ptr %109, align 4, !dbg !3066
    #dbg_value(float %110, !3041, !DIExpression(), !3048)
    #dbg_value(float %110, !3053, !DIExpression(), !3059)
  %111 = fcmp ogt float %108, %110, !dbg !3067
  %112 = select i1 %111, float %108, float %110, !dbg !3068
  %113 = fadd float %95, %112, !dbg !3069
    #dbg_value(float %113, !2942, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3033)
  %114 = fcmp olt float %108, %110, !dbg !3070
  %115 = select i1 %114, float %108, float %110, !dbg !3071
  %116 = fsub float %115, %95, !dbg !3072
    #dbg_value(float %116, !2942, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3033)
  %117 = load float, ptr %81, align 4, !dbg !3073
  %118 = fadd float %85, %117, !dbg !3074
  %119 = fcmp ult float %118, %116, !dbg !3075
  %120 = fsub float %117, %85
  %121 = fcmp ugt float %120, %113
  %122 = or i1 %119, %121, !dbg !3076
  br i1 %122, label %141, label %123, !dbg !3076

123:                                              ; preds = %106
  %124 = load float, ptr %75, align 4, !dbg !3025
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 4, !dbg !3077
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !3077
  %127 = fsub float %124, %126, !dbg !3078
  %128 = tail call float @Port_fabsf(float noundef %127) #6, !dbg !3079
  %129 = load float, ptr %80, align 4, !dbg !3080
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 20, !dbg !3081
  %131 = load float, ptr addrspace(271) %130, align 4, !dbg !3081
  %132 = fmul float %131, 0x3FF3333320000000, !dbg !3082
  %133 = fadd float %129, %132, !dbg !3083
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 24, !dbg !3084
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !3084
  %136 = fadd float %135, %133, !dbg !3085
  %137 = fadd float %136, 8.000000e+00, !dbg !3086
  %138 = fcmp olt float %128, %137, !dbg !3087
  br i1 %138, label %147, label %139, !dbg !3088

139:                                              ; preds = %123
  %140 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTdVisibility, i64 4), align 4, !dbg !3027
  br label %141, !dbg !3088

141:                                              ; preds = %139, %83, %106
  %142 = phi i32 [ %84, %83 ], [ %84, %106 ], [ %140, %139 ], !dbg !3027
  %143 = phi float [ %85, %83 ], [ %85, %106 ], [ %129, %139 ]
    #dbg_value(i32 0, !2937, !DIExpression(), !2957)
  %144 = add nuw nsw i64 %86, 1, !dbg !3089
    #dbg_value(i64 %144, !2936, !DIExpression(), !2957)
  %145 = sext i32 %142 to i64, !dbg !3090
  %146 = icmp slt i64 %144, %145, !dbg !3090
  br i1 %146, label %83, label %147, !dbg !3091, !llvm.loop !3092

147:                                              ; preds = %141, %123, %74
  %148 = phi i1 [ false, %74 ], [ true, %123 ], [ false, %141 ], !dbg !3090
    #dbg_value(i32 poison, !2937, !DIExpression(), !2957)
    #dbg_value(i32 0, !2935, !DIExpression(), !2957)
  %149 = load i16, ptr %0, align 4, !dbg !3095
  %150 = icmp eq i16 %149, 0, !dbg !3096
  br i1 %150, label %328, label %151, !dbg !3097

151:                                              ; preds = %147
  %152 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %153 = load ptr addrspace(271), ptr @gBtlStage, align 4
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 28
  br label %155, !dbg !3097

155:                                              ; preds = %151, %323
  %156 = phi i32 [ 0, %151 ], [ %324, %323 ]
    #dbg_value(i32 %156, !2935, !DIExpression(), !2957)
  %157 = load ptr addrspace(271), ptr %152, align 4, !dbg !3098
  %158 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %157, i32 %156, !dbg !3099
  %159 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !3100
    #dbg_value(ptr addrspace(271) %159, !2944, !DIExpression(), !3101)
  %160 = icmp eq ptr addrspace(271) %159, null, !dbg !3102
  br i1 %160, label %323, label %161, !dbg !3104

161:                                              ; preds = %155
  %162 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !3105
    #dbg_value(ptr %162, !3106, !DIExpression(), !3123)
    #dbg_value(i32 1, !3113, !DIExpression(), !3123)
  %163 = load ptr addrspace(271), ptr addrspace(271) %154, align 4
  %164 = ptrtoint ptr %162 to i64
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3125)
    #dbg_value(i32 0, !3112, !DIExpression(), !3123)
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 10
  %166 = load i16, ptr addrspace(271) %165, align 2
  %167 = zext i16 %166 to i32
  %168 = icmp eq i16 %166, 0, !dbg !3126
  br i1 %168, label %193, label %169, !dbg !3127

169:                                              ; preds = %161
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !3125)
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 12
  %171 = load ptr addrspace(271), ptr addrspace(271) %170, align 4
  br label %172, !dbg !3127

172:                                              ; preds = %190, %169
  %173 = phi i32 [ 0, %169 ], [ %191, %190 ]
    #dbg_value(i32 %173, !3112, !DIExpression(), !3123)
    #dbg_value(i64 %164, !3118, !DIExpression(), !3128)
  %174 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %171, i32 %173, !dbg !3129
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 4, !dbg !3130
  %176 = load ptr addrspace(271), ptr addrspace(271) %175, align 4, !dbg !3131
  %177 = ptrtoint ptr addrspace(271) %176 to i32, !dbg !3132
  %178 = zext i32 %177 to i64, !dbg !3132
    #dbg_value(i64 %178, !3121, !DIExpression(), !3128)
    #dbg_value(i16 poison, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %179 = icmp ult i64 %164, %178, !dbg !3133
  br i1 %179, label %190, label %180, !dbg !3135

180:                                              ; preds = %172
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 2, !dbg !3136
  %182 = load i16, ptr addrspace(271) %181, align 2, !dbg !3136
    #dbg_value(i16 %182, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %183 = zext i16 %182 to i64, !dbg !3137
    #dbg_value(i64 %183, !3122, !DIExpression(DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %184 = shl nuw nsw i64 %183, 4, !dbg !3138
    #dbg_value(i64 %184, !3122, !DIExpression(), !3128)
  %185 = sub nuw i64 %164, %178, !dbg !3139
  %186 = icmp ult i64 %185, %184, !dbg !3140
  %187 = and i64 %185, 15
  %188 = icmp eq i64 %187, 0
  %189 = and i1 %188, %186, !dbg !3141
  br i1 %189, label %309, label %190, !dbg !3141

190:                                              ; preds = %180, %172
  %191 = add nuw nsw i32 %173, 1, !dbg !3142
    #dbg_value(i32 %191, !3112, !DIExpression(), !3123)
  %192 = icmp eq i32 %191, %167, !dbg !3143
  br i1 %192, label %193, label %172, !dbg !3144, !llvm.loop !3145

193:                                              ; preds = %190, %161
    #dbg_value(i32 2, !3113, !DIExpression(), !3123)
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !3125)
    #dbg_value(i32 0, !3112, !DIExpression(), !3123)
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 18
  %195 = load i16, ptr addrspace(271) %194, align 2
  %196 = zext i16 %195 to i32
  %197 = icmp eq i16 %195, 0, !dbg !3148
  br i1 %197, label %222, label %198, !dbg !3149

198:                                              ; preds = %193
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !3125)
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 20
  %200 = load ptr addrspace(271), ptr addrspace(271) %199, align 4
  br label %201, !dbg !3150

201:                                              ; preds = %219, %198
  %202 = phi i32 [ 0, %198 ], [ %220, %219 ]
    #dbg_value(i32 %202, !3112, !DIExpression(), !3123)
    #dbg_value(i64 %164, !3118, !DIExpression(), !3128)
  %203 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %200, i32 %202, !dbg !3129
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 4, !dbg !3130
  %205 = load ptr addrspace(271), ptr addrspace(271) %204, align 4, !dbg !3151
  %206 = ptrtoint ptr addrspace(271) %205 to i32, !dbg !3152
  %207 = zext i32 %206 to i64, !dbg !3152
    #dbg_value(i64 %207, !3121, !DIExpression(), !3128)
    #dbg_value(i16 poison, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %208 = icmp ult i64 %164, %207, !dbg !3153
  br i1 %208, label %219, label %209, !dbg !3154

209:                                              ; preds = %201
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 2, !dbg !3136
  %211 = load i16, ptr addrspace(271) %210, align 2, !dbg !3136
    #dbg_value(i16 %211, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %212 = zext i16 %211 to i64, !dbg !3137
    #dbg_value(i64 %212, !3122, !DIExpression(DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %213 = shl nuw nsw i64 %212, 4, !dbg !3155
    #dbg_value(i64 %213, !3122, !DIExpression(), !3128)
  %214 = sub nuw i64 %164, %207, !dbg !3139
  %215 = icmp ult i64 %214, %213, !dbg !3156
  %216 = and i64 %214, 15
  %217 = icmp eq i64 %216, 0
  %218 = and i1 %217, %215, !dbg !3157
  br i1 %218, label %309, label %219, !dbg !3157

219:                                              ; preds = %209, %201
  %220 = add nuw nsw i32 %202, 1, !dbg !3158
    #dbg_value(i32 %220, !3112, !DIExpression(), !3123)
  %221 = icmp eq i32 %220, %196, !dbg !3159
  br i1 %221, label %222, label %201, !dbg !3160, !llvm.loop !3161

222:                                              ; preds = %219, %193
    #dbg_value(i32 3, !3113, !DIExpression(), !3123)
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 24, DW_OP_stack_value), !3125)
    #dbg_value(i32 0, !3112, !DIExpression(), !3123)
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 26
  %224 = load i16, ptr addrspace(271) %223, align 2
  %225 = zext i16 %224 to i32
  %226 = icmp eq i16 %224, 0, !dbg !3162
  br i1 %226, label %251, label %227, !dbg !3163

227:                                              ; preds = %222
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 24, DW_OP_stack_value), !3125)
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 28
  %229 = load ptr addrspace(271), ptr addrspace(271) %228, align 4
  br label %230, !dbg !3164

230:                                              ; preds = %248, %227
  %231 = phi i32 [ 0, %227 ], [ %249, %248 ]
    #dbg_value(i32 %231, !3112, !DIExpression(), !3123)
    #dbg_value(i64 %164, !3118, !DIExpression(), !3128)
  %232 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %229, i32 %231, !dbg !3129
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 4, !dbg !3130
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !3165
  %235 = ptrtoint ptr addrspace(271) %234 to i32, !dbg !3166
  %236 = zext i32 %235 to i64, !dbg !3166
    #dbg_value(i64 %236, !3121, !DIExpression(), !3128)
    #dbg_value(i16 poison, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %237 = icmp ult i64 %164, %236, !dbg !3167
  br i1 %237, label %248, label %238, !dbg !3168

238:                                              ; preds = %230
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 2, !dbg !3136
  %240 = load i16, ptr addrspace(271) %239, align 2, !dbg !3136
    #dbg_value(i16 %240, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %241 = zext i16 %240 to i64, !dbg !3137
    #dbg_value(i64 %241, !3122, !DIExpression(DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %242 = shl nuw nsw i64 %241, 4, !dbg !3169
    #dbg_value(i64 %242, !3122, !DIExpression(), !3128)
  %243 = sub nuw i64 %164, %236, !dbg !3139
  %244 = icmp ult i64 %243, %242, !dbg !3170
  %245 = and i64 %243, 15
  %246 = icmp eq i64 %245, 0
  %247 = and i1 %246, %244, !dbg !3171
  br i1 %247, label %309, label %248, !dbg !3171

248:                                              ; preds = %238, %230
  %249 = add nuw nsw i32 %231, 1, !dbg !3172
    #dbg_value(i32 %249, !3112, !DIExpression(), !3123)
  %250 = icmp eq i32 %249, %225, !dbg !3173
  br i1 %250, label %251, label %230, !dbg !3174, !llvm.loop !3175

251:                                              ; preds = %248, %222
    #dbg_value(i32 4, !3113, !DIExpression(), !3123)
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !3125)
    #dbg_value(i32 0, !3112, !DIExpression(), !3123)
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 34
  %253 = load i16, ptr addrspace(271) %252, align 2
  %254 = zext i16 %253 to i32
  %255 = icmp eq i16 %253, 0, !dbg !3176
  br i1 %255, label %280, label %256, !dbg !3177

256:                                              ; preds = %251
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !3125)
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 36
  %258 = load ptr addrspace(271), ptr addrspace(271) %257, align 4
  br label %259, !dbg !3178

259:                                              ; preds = %277, %256
  %260 = phi i32 [ 0, %256 ], [ %278, %277 ]
    #dbg_value(i32 %260, !3112, !DIExpression(), !3123)
    #dbg_value(i64 %164, !3118, !DIExpression(), !3128)
  %261 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %258, i32 %260, !dbg !3129
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 4, !dbg !3130
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !3179
  %264 = ptrtoint ptr addrspace(271) %263 to i32, !dbg !3180
  %265 = zext i32 %264 to i64, !dbg !3180
    #dbg_value(i64 %265, !3121, !DIExpression(), !3128)
    #dbg_value(i16 poison, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %266 = icmp ult i64 %164, %265, !dbg !3181
  br i1 %266, label %277, label %267, !dbg !3182

267:                                              ; preds = %259
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 2, !dbg !3136
  %269 = load i16, ptr addrspace(271) %268, align 2, !dbg !3136
    #dbg_value(i16 %269, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %270 = zext i16 %269 to i64, !dbg !3137
    #dbg_value(i64 %270, !3122, !DIExpression(DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %271 = shl nuw nsw i64 %270, 4, !dbg !3183
    #dbg_value(i64 %271, !3122, !DIExpression(), !3128)
  %272 = sub nuw i64 %164, %265, !dbg !3139
  %273 = icmp ult i64 %272, %271, !dbg !3184
  %274 = and i64 %272, 15
  %275 = icmp eq i64 %274, 0
  %276 = and i1 %275, %273, !dbg !3185
  br i1 %276, label %309, label %277, !dbg !3185

277:                                              ; preds = %267, %259
  %278 = add nuw nsw i32 %260, 1, !dbg !3186
    #dbg_value(i32 %278, !3112, !DIExpression(), !3123)
  %279 = icmp eq i32 %278, %254, !dbg !3187
  br i1 %279, label %280, label %259, !dbg !3188, !llvm.loop !3189

280:                                              ; preds = %277, %251
    #dbg_value(i32 5, !3113, !DIExpression(), !3123)
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !3125)
    #dbg_value(i32 0, !3112, !DIExpression(), !3123)
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 42
  %282 = load i16, ptr addrspace(271) %281, align 2
  %283 = zext i16 %282 to i32
  %284 = icmp eq i16 %282, 0, !dbg !3190
  br i1 %284, label %323, label %285, !dbg !3191

285:                                              ; preds = %280
    #dbg_value(ptr addrspace(271) %163, !3114, !DIExpression(DW_OP_plus_uconst, 40, DW_OP_stack_value), !3125)
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 44
  %287 = load ptr addrspace(271), ptr addrspace(271) %286, align 4
  br label %288, !dbg !3192

288:                                              ; preds = %306, %285
  %289 = phi i32 [ 0, %285 ], [ %307, %306 ]
    #dbg_value(i32 %289, !3112, !DIExpression(), !3123)
    #dbg_value(i64 %164, !3118, !DIExpression(), !3128)
  %290 = getelementptr inbounds nuw %struct.StgMMat, ptr addrspace(271) %287, i32 %289, !dbg !3129
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 4, !dbg !3130
  %292 = load ptr addrspace(271), ptr addrspace(271) %291, align 4, !dbg !3193
  %293 = ptrtoint ptr addrspace(271) %292 to i32, !dbg !3194
  %294 = zext i32 %293 to i64, !dbg !3194
    #dbg_value(i64 %294, !3121, !DIExpression(), !3128)
    #dbg_value(i16 poison, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %295 = icmp ult i64 %164, %294, !dbg !3195
  br i1 %295, label %306, label %296, !dbg !3196

296:                                              ; preds = %288
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 2, !dbg !3136
  %298 = load i16, ptr addrspace(271) %297, align 2, !dbg !3136
    #dbg_value(i16 %298, !3122, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %299 = zext i16 %298 to i64, !dbg !3137
    #dbg_value(i64 %299, !3122, !DIExpression(DW_OP_constu, 16, DW_OP_mul, DW_OP_stack_value), !3128)
  %300 = shl nuw nsw i64 %299, 4, !dbg !3197
    #dbg_value(i64 %300, !3122, !DIExpression(), !3128)
  %301 = sub nuw i64 %164, %294, !dbg !3139
  %302 = icmp ult i64 %301, %300, !dbg !3198
  %303 = and i64 %301, 15
  %304 = icmp eq i64 %303, 0
  %305 = and i1 %304, %302, !dbg !3199
  br i1 %305, label %309, label %306, !dbg !3199

306:                                              ; preds = %296, %288
  %307 = add nuw nsw i32 %289, 1, !dbg !3200
    #dbg_value(i32 %307, !3112, !DIExpression(), !3123)
  %308 = icmp eq i32 %307, %283, !dbg !3201
  br i1 %308, label %323, label %288, !dbg !3202, !llvm.loop !3203

309:                                              ; preds = %180, %209, %238, %267, %296
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 3, !dbg !3204
  %311 = load i8, ptr addrspace(271) %310, align 1, !dbg !3204
  %312 = icmp eq i8 %311, 0, !dbg !3205
  br i1 %312, label %313, label %323, !dbg !3206

313:                                              ; preds = %309
  %314 = load i16, ptr addrspace(271) %159, align 4, !dbg !3207
  %315 = icmp ult i16 %314, 8192, !dbg !3208
  br i1 %315, label %316, label %323, !dbg !3209

316:                                              ; preds = %313
  %317 = zext nneg i16 %314 to i64, !dbg !3210
  %318 = getelementptr inbounds nuw i8, ptr @sTdEligible, i64 %317, !dbg !3210
  store i8 1, ptr %318, align 1, !dbg !3212
  br i1 %148, label %319, label %323, !dbg !3213

319:                                              ; preds = %316
  %320 = load i16, ptr addrspace(271) %159, align 4, !dbg !3215
  %321 = zext i16 %320 to i64, !dbg !3216
  %322 = getelementptr inbounds nuw i8, ptr @sTdVisible, i64 %321, !dbg !3216
  store i8 1, ptr %322, align 1, !dbg !3217
  br label %323, !dbg !3216

323:                                              ; preds = %306, %280, %316, %319, %313, %309, %155
  %324 = add nuw nsw i32 %156, 1, !dbg !3218
    #dbg_value(i32 %324, !2935, !DIExpression(), !2957)
  %325 = load i16, ptr %0, align 4, !dbg !3095
  %326 = zext i16 %325 to i32, !dbg !3219
  %327 = icmp samesign ult i32 %324, %326, !dbg !3220
  br i1 %327, label %155, label %328, !dbg !3221, !llvm.loop !3222

328:                                              ; preds = %66, %323, %147, %23, %1, %3, %28
  ret void, !dbg !3225
}

; Function Attrs: noimplicitfloat
declare !dbg !3226 dso_local void @Port_GroundTrace(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!242, !243, !244, !245, !246, !247, !248}
!llvm.ident = !{!249}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sLiquidActive", scope: !2, file: !44, line: 314, type: !16, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !73, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/battle/stgm_a.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5, !9, !22, !42, !51, !53, !56, !38, !16, !71, !72, !39}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!8 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vu1Node", file: !11, line: 48, baseType: !12)
!11 = !DIFile(filename: "include/sys/vu1_packet.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vu1Node", file: !11, line: 34, size: 1952, elements: !13)
!13 = !{!14, !17, !18, !19, !20, !26, !27, !28, !29, !33, !34, !35, !36}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !12, file: !11, line: 35, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !16)
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "popCount", scope: !12, file: !11, line: 36, baseType: !15, size: 32, offset: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !12, file: !11, line: 37, baseType: !15, size: 32, offset: 64)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "hasMesh", scope: !12, file: !11, line: 38, baseType: !15, size: 32, offset: 96)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !12, file: !11, line: 39, baseType: !21, size: 128, offset: 128)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !24)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !23)
!23 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!24 = !{!25}
!25 = !DISubrange(count: 4)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !12, file: !11, line: 40, baseType: !21, size: 128, offset: 256)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !12, file: !11, line: 41, baseType: !21, size: 128, offset: 384)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !12, file: !11, line: 42, baseType: !21, size: 128, offset: 512)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !12, file: !11, line: 43, baseType: !30, size: 512, offset: 640)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 512, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 16)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "world", scope: !12, file: !11, line: 44, baseType: !30, size: 512, offset: 1152)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !12, file: !11, line: 45, baseType: !21, size: 128, offset: 1664)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0", scope: !12, file: !11, line: 46, baseType: !21, size: 128, offset: 1792)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !12, file: !11, line: 47, baseType: !37, size: 32, offset: 1920)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 32, elements: !40)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !39)
!39 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!40 = !{!41}
!41 = !DISubrange(count: 1)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMFrustum", file: !44, line: 39, baseType: !45)
!44 = !DIFile(filename: "bt3/src/battle/stgm_a.c", directory: "/tmp")
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMFrustum", file: !44, line: 37, size: 1664, elements: !46)
!46 = !{!47}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !45, file: !44, line: 38, baseType: !48, size: 1664)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 1664, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 208)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !52)
!52 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!54 = !DICompositeType(tag: DW_TAG_structure_type, name: "StgFrustum", file: !55, line: 155, flags: DIFlagFwdDecl)
!55 = !DIFile(filename: "include/battle/stgm_a.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !58)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMView", file: !44, line: 35, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMView", file: !44, line: 30, size: 4480, elements: !60)
!60 = !{!61, !65, !66, !70}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !59, file: !44, line: 31, baseType: !62, size: 2048)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 2048, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 256)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "mtx100", scope: !59, file: !44, line: 32, baseType: !30, size: 512, offset: 2048)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "pad140", scope: !59, file: !44, line: 33, baseType: !67, size: 1792, offset: 2560)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 1792, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 224)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "camera", scope: !59, file: !44, line: 34, baseType: !21, size: 128, offset: 4352)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!72 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!73 = !{!0, !74, !76, !81, !110, !144, !146, !162, !227, !229, !231, !237}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "sLiquidLavaTexture", scope: !2, file: !44, line: 315, type: !16, isLocal: true, isDefinition: true)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(name: "sTdVisible", scope: !2, file: !44, line: 321, type: !78, isLocal: true, isDefinition: true)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 65536, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 8192)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(name: "sTdVisibility", scope: !2, file: !44, line: 321, type: !83, isLocal: true, isDefinition: true)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdState", file: !84, line: 27, baseType: !85)
!84 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !84, line: 27, size: 24704, elements: !86)
!86 = !{!87, !88, !89, !90, !91}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !85, file: !84, line: 27, baseType: !16, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !85, file: !84, line: 27, baseType: !16, size: 32, offset: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "serial", scope: !85, file: !84, line: 27, baseType: !16, size: 32, offset: 64)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !85, file: !84, line: 27, baseType: !16, size: 32, offset: 96)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "scars", scope: !85, file: !84, line: 27, baseType: !92, size: 24576, offset: 128)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !93, size: 24576, elements: !108)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdScar", file: !84, line: 26, baseType: !94)
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !84, line: 26, size: 384, elements: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !94, file: !84, line: 26, baseType: !23, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !94, file: !84, line: 26, baseType: !23, size: 32, offset: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !94, file: !84, line: 26, baseType: !23, size: 32, offset: 64)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !94, file: !84, line: 26, baseType: !23, size: 32, offset: 96)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !94, file: !84, line: 26, baseType: !23, size: 32, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !94, file: !84, line: 26, baseType: !23, size: 32, offset: 160)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !94, file: !84, line: 26, baseType: !23, size: 32, offset: 192)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !94, file: !84, line: 26, baseType: !23, size: 32, offset: 224)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !94, file: !84, line: 26, baseType: !23, size: 32, offset: 256)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !94, file: !84, line: 26, baseType: !16, size: 32, offset: 288)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !94, file: !84, line: 26, baseType: !16, size: 32, offset: 320)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !94, file: !84, line: 26, baseType: !16, size: 32, offset: 352)
!108 = !{!109}
!109 = !DISubrange(count: 64)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(name: "sGcProfileTex", scope: !2, file: !44, line: 742, type: !112, isLocal: true, isDefinition: true)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 32)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexFile", file: !114, line: 52, baseType: !115)
!114 = !DIFile(filename: "include/sys/gfxm_b_b.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexFile", file: !114, line: 47, size: 160, elements: !116)
!116 = !{!117, !118, !119, !123}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !115, file: !114, line: 48, baseType: !38, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "entOfs", scope: !115, file: !114, line: 49, baseType: !38, size: 32, offset: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !115, file: !114, line: 50, baseType: !120, size: 64, offset: 64)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 64, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 8)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !115, file: !114, line: 51, baseType: !124, size: 32, offset: 128)
!124 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !125, size: 32)
!125 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexEntry", file: !114, line: 44, baseType: !126)
!126 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexEntry", file: !114, line: 29, size: 512, elements: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !141, !143}
!128 = !DIDerivedType(tag: DW_TAG_member, name: "pixOfs", scope: !126, file: !114, line: 30, baseType: !38, size: 32)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "clutOfs", scope: !126, file: !114, line: 31, baseType: !38, size: 32, offset: 32)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "pixSize", scope: !126, file: !114, line: 32, baseType: !15, size: 32, offset: 64)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !126, file: !114, line: 33, baseType: !15, size: 32, offset: 96)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "tbpStep", scope: !126, file: !114, line: 34, baseType: !15, size: 32, offset: 128)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "cbpStep", scope: !126, file: !114, line: 35, baseType: !15, size: 32, offset: 160)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "pixBlt", scope: !126, file: !114, line: 36, baseType: !38, size: 32, offset: 192)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlt", scope: !126, file: !114, line: 37, baseType: !38, size: 32, offset: 224)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !126, file: !114, line: 38, baseType: !15, size: 32, offset: 256)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !126, file: !114, line: 39, baseType: !15, size: 32, offset: 288)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !126, file: !114, line: 40, baseType: !120, size: 64, offset: 320)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !126, file: !114, line: 41, baseType: !140, size: 64, offset: 384)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !72)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "pix", scope: !126, file: !114, line: 42, baseType: !142, size: 32, offset: 448)
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !126, file: !114, line: 43, baseType: !142, size: 32, offset: 480)
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(name: "sGcProfileCount", scope: !2, file: !44, line: 742, type: !16, isLocal: true, isDefinition: true)
!146 = !DIGlobalVariableExpression(var: !147, expr: !DIExpression())
!147 = distinct !DIGlobalVariable(name: "sGcProfile", scope: !2, file: !44, line: 742, type: !148, isLocal: true, isDefinition: true)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !150)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "GcGroundProfile", file: !151, line: 4, baseType: !152)
!151 = !DIFile(filename: "port/include/mod_ground_materials.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!152 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !151, line: 4, size: 224, elements: !153)
!153 = !{!154, !155, !156, !157, !158}
!154 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !152, file: !151, line: 4, baseType: !16, size: 32)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !152, file: !151, line: 4, baseType: !16, size: 32, offset: 32)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "material", scope: !152, file: !151, line: 4, baseType: !16, size: 32, offset: 64)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "signature", scope: !152, file: !151, line: 4, baseType: !39, size: 32, offset: 96)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !152, file: !151, line: 4, baseType: !159, size: 96, offset: 128)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 96, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 3)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(name: "shellTextures", scope: !164, file: !44, line: 201, type: !223, isLocal: true, isDefinition: true)
!164 = distinct !DISubprogram(name: "StgModel_CullRedRibbonShell", scope: !44, file: !44, line: 198, type: !165, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !169, keyInstructions: true)
!165 = !DISubroutineType(types: !166)
!166 = !{null, !167, !168}
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!169 = !{!170, !171, !172, !211, !214, !215, !216, !217, !218}
!170 = !DILocalVariable(name: "view", arg: 1, scope: !164, file: !44, line: 198, type: !167)
!171 = !DILocalVariable(name: "vis", arg: 2, scope: !164, file: !44, line: 198, type: !168)
!172 = !DILocalVariable(name: "group", scope: !164, file: !44, line: 202, type: !173)
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !174, size: 32)
!174 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !175)
!175 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMGroup", file: !55, line: 50, baseType: !176)
!176 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMGroup", file: !55, line: 46, size: 64, elements: !177)
!177 = !{!178, !179, !180}
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !176, file: !55, line: 47, baseType: !51, size: 16)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !176, file: !55, line: 48, baseType: !51, size: 16, offset: 16)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "mats", scope: !176, file: !55, line: 49, baseType: !181, size: 32, offset: 32)
!181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !182, size: 32)
!182 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMMat", file: !55, line: 43, baseType: !183)
!183 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMMat", file: !55, line: 36, size: 128, elements: !184)
!184 = !{!185, !186, !187, !200, !209, !210}
!185 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !183, file: !55, line: 37, baseType: !51, size: 16)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !183, file: !55, line: 38, baseType: !51, size: 16, offset: 16)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "meshes", scope: !183, file: !55, line: 39, baseType: !188, size: 32, offset: 32)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !189, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMMesh", file: !55, line: 26, baseType: !190)
!190 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMMesh", file: !55, line: 18, size: 128, elements: !191)
!191 = !{!192, !193, !194, !195, !196, !198, !199}
!192 = !DIDerivedType(tag: DW_TAG_member, name: "visIdx", scope: !190, file: !55, line: 19, baseType: !51, size: 16)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !190, file: !55, line: 20, baseType: !6, size: 8, offset: 16)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "prog", scope: !190, file: !55, line: 21, baseType: !6, size: 8, offset: 24)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !190, file: !55, line: 22, baseType: !6, size: 8, offset: 32)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !190, file: !55, line: 23, baseType: !197, size: 24, offset: 40)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 24, elements: !160)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "chain", scope: !190, file: !55, line: 24, baseType: !38, size: 32, offset: 64)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !190, file: !55, line: 25, baseType: !142, size: 32, offset: 96)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !183, file: !55, line: 40, baseType: !201, size: 32, offset: 64)
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 32)
!202 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMTexAnim", file: !55, line: 33, baseType: !203)
!203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMTexAnim", file: !55, line: 29, size: 64, elements: !204)
!204 = !{!205, !206, !207}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !203, file: !55, line: 30, baseType: !51, size: 16)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !203, file: !55, line: 31, baseType: !51, size: 16, offset: 16)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !203, file: !55, line: 32, baseType: !208, size: 32, offset: 32)
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !183, file: !55, line: 41, baseType: !51, size: 16, offset: 96)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !183, file: !55, line: 42, baseType: !51, size: 16, offset: 112)
!211 = !DILocalVariable(name: "eye", scope: !164, file: !44, line: 203, type: !212)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !213, size: 32)
!213 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!214 = !DILocalVariable(name: "scale", scope: !164, file: !44, line: 204, type: !23)
!215 = !DILocalVariable(name: "i", scope: !164, file: !44, line: 205, type: !16)
!216 = !DILocalVariable(name: "j", scope: !164, file: !44, line: 205, type: !16)
!217 = !DILocalVariable(name: "k", scope: !164, file: !44, line: 205, type: !16)
!218 = !DILocalVariable(name: "mat", scope: !219, file: !44, line: 212, type: !221)
!219 = distinct !DILexicalBlock(scope: !220, file: !44, line: 211, column: 40)
!220 = distinct !DILexicalBlock(scope: !164, file: !44, line: 211, column: 5)
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 32)
!222 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !182)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !224, size: 112, elements: !225)
!224 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !51)
!225 = !{!226}
!226 = !DISubrange(count: 7)
!227 = !DIGlobalVariableExpression(var: !228, expr: !DIExpression())
!228 = distinct !DIGlobalVariable(name: "sTdEligible", scope: !2, file: !44, line: 321, type: !78, isLocal: true, isDefinition: true)
!229 = !DIGlobalVariableExpression(var: !230, expr: !DIExpression())
!230 = distinct !DIGlobalVariable(name: "sGcProfileStage", scope: !2, file: !44, line: 742, type: !16, isLocal: true, isDefinition: true)
!231 = !DIGlobalVariableExpression(var: !232, expr: !DIExpression())
!232 = distinct !DIGlobalVariable(scope: null, file: !44, line: 758, type: !233, isLocal: true, isDefinition: true)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !234, size: 456, elements: !235)
!234 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!235 = !{!236}
!236 = !DISubrange(count: 57)
!237 = !DIGlobalVariableExpression(var: !238, expr: !DIExpression())
!238 = distinct !DIGlobalVariable(name: "sGcGroundProfiles", scope: !2, file: !151, line: 5, type: !239, isLocal: true, isDefinition: true)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !149, size: 18144, elements: !240)
!240 = !{!241}
!241 = !DISubrange(count: 81)
!242 = !{i32 7, !"Dwarf Version", i32 4}
!243 = !{i32 2, !"Debug Info Version", i32 3}
!244 = !{i32 1, !"wchar_size", i32 2}
!245 = !{i32 8, !"PIC Level", i32 2}
!246 = !{i32 7, !"uwtable", i32 2}
!247 = !{i32 1, !"MaxTLSAlign", i32 65536}
!248 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!249 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!250 = distinct !DISubprogram(name: "StgModel_DrawAnims", scope: !44, file: !44, line: 65, type: !251, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !253, keyInstructions: true)
!251 = !DISubroutineType(types: !252)
!252 = !{null}
!253 = !{!254, !255, !264, !265, !266, !267, !268, !269, !270, !271, !295, !296, !297, !299, !300}
!254 = !DILocalVariable(name: "mtx", scope: !250, file: !44, line: 66, type: !30)
!255 = !DILocalVariable(name: "pos", scope: !250, file: !44, line: 67, type: !256)
!256 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !257, line: 13, baseType: !258)
!257 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !257, line: 8, size: 128, elements: !259)
!259 = !{!260, !261, !262, !263}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !258, file: !257, line: 9, baseType: !23, size: 32)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !258, file: !257, line: 10, baseType: !23, size: 32, offset: 32)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !258, file: !257, line: 11, baseType: !23, size: 32, offset: 64)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !258, file: !257, line: 12, baseType: !23, size: 32, offset: 96)
!264 = !DILocalVariable(name: "rot", scope: !250, file: !44, line: 68, type: !256)
!265 = !DILocalVariable(name: "count", scope: !250, file: !44, line: 69, type: !15)
!266 = !DILocalVariable(name: "i", scope: !250, file: !44, line: 70, type: !15)
!267 = !DILocalVariable(name: "j", scope: !250, file: !44, line: 71, type: !15)
!268 = !DILocalVariable(name: "anim", scope: !250, file: !44, line: 72, type: !15)
!269 = !DILocalVariable(name: "uploaded", scope: !250, file: !44, line: 73, type: !15)
!270 = !DILocalVariable(name: "pkt", scope: !250, file: !44, line: 74, type: !5)
!271 = !DILocalVariable(name: "data", scope: !250, file: !44, line: 75, type: !272)
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !273, size: 32)
!273 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMData", file: !55, line: 133, baseType: !274)
!274 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMData", file: !55, line: 128, size: 128, elements: !275)
!275 = !{!276, !277, !278, !279}
!276 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !274, file: !55, line: 129, baseType: !15, size: 32)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !274, file: !55, line: 130, baseType: !15, size: 32, offset: 32)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "objCount", scope: !274, file: !55, line: 131, baseType: !15, size: 32, offset: 64)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "objDefs", scope: !274, file: !55, line: 132, baseType: !280, size: 32, offset: 96)
!280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !281, size: 32)
!281 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMObjDef", file: !55, line: 126, baseType: !282)
!282 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMObjDef", file: !55, line: 117, size: 512, elements: !283)
!283 = !{!284, !285, !286, !287, !288, !292, !293, !294}
!284 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !282, file: !55, line: 118, baseType: !15, size: 32)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !282, file: !55, line: 119, baseType: !15, size: 32, offset: 32)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !282, file: !55, line: 120, baseType: !15, size: 32, offset: 64)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "parent", scope: !282, file: !55, line: 121, baseType: !15, size: 32, offset: 96)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !282, file: !55, line: 122, baseType: !289, size: 96, offset: 128)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 96, elements: !290)
!290 = !{!291}
!291 = !DISubrange(count: 12)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !282, file: !55, line: 123, baseType: !22, size: 32, offset: 224)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !282, file: !55, line: 124, baseType: !256, size: 128, offset: 256)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !282, file: !55, line: 125, baseType: !256, size: 128, offset: 384)
!295 = !DILocalVariable(name: "def", scope: !250, file: !44, line: 76, type: !280)
!296 = !DILocalVariable(name: "tex", scope: !250, file: !44, line: 77, type: !112)
!297 = !DILocalVariable(name: "node", scope: !250, file: !44, line: 78, type: !298)
!298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!299 = !DILocalVariable(name: "mdl", scope: !250, file: !44, line: 79, type: !9)
!300 = !DILocalVariable(name: "track", scope: !250, file: !44, line: 80, type: !301)
!301 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !302, size: 32)
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vu1Track", file: !11, line: 63, baseType: !303)
!303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vu1Track", file: !11, line: 58, size: 384, elements: !304)
!304 = !{!305, !309, !310, !311}
!305 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !303, file: !11, line: 59, baseType: !306, size: 80)
!306 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 80, elements: !307)
!307 = !{!308}
!308 = !DISubrange(count: 10)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "keyCount", scope: !303, file: !11, line: 60, baseType: !51, size: 16, offset: 80)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !303, file: !11, line: 61, baseType: !38, size: 32, offset: 96)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !303, file: !11, line: 62, baseType: !312, size: 256, offset: 128)
!312 = !DICompositeType(tag: DW_TAG_array_type, baseType: !313, size: 256, elements: !40)
!313 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vu1Key", file: !11, line: 55, baseType: !314)
!314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vu1Key", file: !11, line: 51, size: 256, elements: !315)
!315 = !{!316, !318, !319}
!316 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !314, file: !11, line: 52, baseType: !317, size: 96)
!317 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !160)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !314, file: !11, line: 53, baseType: !38, size: 32, offset: 96)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !314, file: !11, line: 54, baseType: !21, size: 128, offset: 128)
!320 = distinct !DIAssignID()
!321 = distinct !DIAssignID()
!322 = !DILocation(line: 0, scope: !250)
!323 = distinct !DIAssignID()
!324 = distinct !DIAssignID()
!325 = !DILocation(line: 66, column: 5, scope: !250)
!326 = !DILocation(line: 67, column: 5, scope: !250)
!327 = !DILocation(line: 68, column: 5, scope: !250)
!328 = !DILocation(line: 82, column: 9, scope: !329)
!329 = distinct !DILexicalBlock(scope: !250, file: !44, line: 82, column: 9)
!330 = !DILocation(line: 82, column: 23, scope: !329, atomGroup: 1, atomRank: 2)
!331 = !DILocation(line: 82, column: 23, scope: !329, atomGroup: 1, atomRank: 1)
!332 = !DILocation(line: 85, column: 9, scope: !333)
!333 = distinct !DILexicalBlock(scope: !250, file: !44, line: 85, column: 9)
!334 = !DILocation(line: 85, column: 20, scope: !333)
!335 = !DILocation(line: 85, column: 26, scope: !333)
!336 = !DILocation(line: 85, column: 26, scope: !333, atomGroup: 3, atomRank: 2)
!337 = !DILocation(line: 85, column: 26, scope: !333, atomGroup: 3, atomRank: 1)
!338 = !DILocation(line: 88, column: 33, scope: !250, atomGroup: 5, atomRank: 3)
!339 = !DILocation(line: 88, column: 11, scope: !250, atomGroup: 5, atomRank: 2)
!340 = !DILocation(line: 89, column: 28, scope: !250)
!341 = !DILocation(line: 89, column: 24, scope: !250)
!342 = !DILocation(line: 89, column: 5, scope: !250)
!343 = !DILocation(line: 90, column: 26, scope: !250)
!344 = !DILocation(line: 90, column: 22, scope: !250)
!345 = !DILocation(line: 90, column: 5, scope: !250)
!346 = !DILocalVariable(name: "pkt", scope: !347, file: !44, line: 723, type: !349)
!347 = distinct !DISubprogram(name: "StgModel_SetAnimDrawEnv", scope: !44, file: !44, line: 722, type: !251, scopeLine: 722, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !348, keyInstructions: true)
!348 = !{!346}
!349 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 1280, elements: !350)
!350 = !{!351}
!351 = !DISubrange(count: 40)
!352 = !DILocation(line: 0, scope: !347, inlinedAt: !353)
!353 = distinct !DILocation(line: 91, column: 5, scope: !250)
!354 = !DILocation(line: 723, column: 5, scope: !347, inlinedAt: !353)
!355 = !DILocation(line: 723, column: 19, scope: !347, inlinedAt: !353, atomGroup: 1, atomRank: 1)
!356 = distinct !DIAssignID()
!357 = !DILocation(line: 723, column: 19, scope: !347, inlinedAt: !353)
!358 = distinct !DIAssignID()
!359 = distinct !DIAssignID()
!360 = distinct !DIAssignID()
!361 = distinct !DIAssignID()
!362 = distinct !DIAssignID()
!363 = distinct !DIAssignID()
!364 = distinct !DIAssignID()
!365 = !DILocation(line: 726, column: 16, scope: !347, inlinedAt: !353)
!366 = !DILocation(line: 726, column: 22, scope: !347, inlinedAt: !353)
!367 = !DILocation(line: 726, column: 9, scope: !347, inlinedAt: !353)
!368 = !DILocation(line: 726, column: 9, scope: !347, inlinedAt: !353, atomGroup: 1, atomRank: 2)
!369 = distinct !DIAssignID()
!370 = distinct !DIAssignID()
!371 = distinct !DIAssignID()
!372 = distinct !DIAssignID()
!373 = distinct !DIAssignID()
!374 = distinct !DIAssignID()
!375 = distinct !DIAssignID()
!376 = distinct !DIAssignID()
!377 = distinct !DIAssignID()
!378 = distinct !DIAssignID()
!379 = distinct !DIAssignID()
!380 = distinct !DIAssignID()
!381 = distinct !DIAssignID()
!382 = distinct !DIAssignID()
!383 = distinct !DIAssignID()
!384 = distinct !DIAssignID()
!385 = distinct !DIAssignID()
!386 = distinct !DIAssignID()
!387 = distinct !DIAssignID()
!388 = distinct !DIAssignID()
!389 = distinct !DIAssignID()
!390 = distinct !DIAssignID()
!391 = distinct !DIAssignID()
!392 = distinct !DIAssignID()
!393 = distinct !DIAssignID()
!394 = distinct !DIAssignID()
!395 = distinct !DIAssignID()
!396 = distinct !DIAssignID()
!397 = distinct !DIAssignID()
!398 = distinct !DIAssignID()
!399 = distinct !DIAssignID()
!400 = distinct !DIAssignID()
!401 = !DILocation(line: 736, column: 5, scope: !347, inlinedAt: !353)
!402 = !DILocation(line: 737, column: 1, scope: !347, inlinedAt: !353)
!403 = !DILocation(line: 92, column: 34, scope: !250)
!404 = !DILocation(line: 92, column: 13, scope: !250, atomGroup: 6, atomRank: 2)
!405 = !DILocation(line: 95, column: 19, scope: !406, atomGroup: 227, atomRank: 1)
!406 = distinct !DILexicalBlock(scope: !250, file: !44, line: 95, column: 5)
!407 = !DILocation(line: 95, column: 5, scope: !250, atomGroup: 228, atomRank: 1)
!408 = !DILocation(line: 93, column: 12, scope: !250)
!409 = !DILocation(line: 93, column: 23, scope: !250)
!410 = !DILocation(line: 93, column: 23, scope: !250, atomGroup: 7, atomRank: 2)
!411 = !DILocation(line: 97, column: 31, scope: !412)
!412 = distinct !DILexicalBlock(scope: !406, file: !44, line: 95, column: 44)
!413 = !DILocation(line: 97, column: 15, scope: !412, atomGroup: 13, atomRank: 3)
!414 = !DILocation(line: 98, column: 32, scope: !412)
!415 = !DILocation(line: 98, column: 49, scope: !412)
!416 = !DILocation(line: 98, column: 16, scope: !412, atomGroup: 14, atomRank: 3)
!417 = !DILocation(line: 98, column: 16, scope: !412, atomGroup: 14, atomRank: 2)
!418 = !DILocation(line: 99, column: 72, scope: !412)
!419 = !DILocation(line: 100, column: 33, scope: !412)
!420 = !DILocation(line: 100, column: 50, scope: !412)
!421 = !DILocation(line: 100, column: 17, scope: !412, atomGroup: 16, atomRank: 3)
!422 = !DILocation(line: 102, column: 31, scope: !423)
!423 = distinct !DILexicalBlock(scope: !412, file: !44, line: 102, column: 9)
!424 = !DILocation(line: 102, column: 23, scope: !423, atomGroup: 225, atomRank: 1)
!425 = !DILocation(line: 102, column: 9, scope: !412, atomGroup: 226, atomRank: 1)
!426 = !DILocation(line: 101, column: 21, scope: !412, atomGroup: 17, atomRank: 2)
!427 = !DILocation(line: 99, column: 84, scope: !412)
!428 = !DILocation(line: 99, column: 70, scope: !412, atomGroup: 15, atomRank: 2)
!429 = !DILocation(line: 103, column: 22, scope: !430)
!430 = distinct !DILexicalBlock(scope: !431, file: !44, line: 103, column: 17)
!431 = distinct !DILexicalBlock(scope: !423, file: !44, line: 102, column: 46)
!432 = !DILocation(line: 103, column: 27, scope: !430, atomGroup: 21, atomRank: 2)
!433 = !DILocation(line: 103, column: 27, scope: !430, atomGroup: 21, atomRank: 1)
!434 = !DILocation(line: 107, column: 24, scope: !435)
!435 = distinct !DILexicalBlock(scope: !431, file: !44, line: 107, column: 17)
!436 = !DILocation(line: 107, column: 29, scope: !435)
!437 = !DILocation(line: 107, column: 29, scope: !435, atomGroup: 24, atomRank: 2)
!438 = !DILocation(line: 107, column: 43, scope: !435, atomGroup: 24, atomRank: 1)
!439 = !DILocation(line: 107, column: 46, scope: !435)
!440 = !DILocation(line: 107, column: 46, scope: !435, atomGroup: 25, atomRank: 2)
!441 = !DILocation(line: 107, column: 43, scope: !435, atomGroup: 25, atomRank: 1)
!442 = !DILocation(line: 111, column: 26, scope: !431)
!443 = !DILocation(line: 111, column: 30, scope: !431)
!444 = !DILocation(line: 111, column: 32, scope: !431)
!445 = !DILocation(line: 111, column: 48, scope: !431, atomGroup: 28, atomRank: 2)
!446 = !DILocation(line: 111, column: 19, scope: !431, atomGroup: 28, atomRank: 1)
!447 = distinct !DIAssignID()
!448 = !DILocation(line: 112, column: 30, scope: !431)
!449 = !DILocation(line: 112, column: 32, scope: !431)
!450 = !DILocation(line: 112, column: 48, scope: !431, atomGroup: 29, atomRank: 2)
!451 = !DILocation(line: 112, column: 19, scope: !431, atomGroup: 29, atomRank: 1)
!452 = distinct !DIAssignID()
!453 = !DILocation(line: 113, column: 30, scope: !431)
!454 = !DILocation(line: 113, column: 32, scope: !431)
!455 = !DILocation(line: 113, column: 48, scope: !431, atomGroup: 30, atomRank: 2)
!456 = !DILocation(line: 113, column: 19, scope: !431, atomGroup: 30, atomRank: 1)
!457 = distinct !DIAssignID()
!458 = !DILocation(line: 114, column: 19, scope: !431, atomGroup: 31, atomRank: 1)
!459 = distinct !DIAssignID()
!460 = !DILocation(line: 115, column: 26, scope: !431)
!461 = !DILocation(line: 115, column: 30, scope: !431, atomGroup: 32, atomRank: 2)
!462 = !DILocation(line: 115, column: 19, scope: !431, atomGroup: 32, atomRank: 1)
!463 = distinct !DIAssignID()
!464 = !DILocation(line: 116, column: 30, scope: !431)
!465 = !DILocation(line: 116, column: 30, scope: !431, atomGroup: 33, atomRank: 2)
!466 = !DILocation(line: 116, column: 19, scope: !431, atomGroup: 33, atomRank: 1)
!467 = distinct !DIAssignID()
!468 = !DILocation(line: 117, column: 30, scope: !431)
!469 = !DILocation(line: 117, column: 30, scope: !431, atomGroup: 34, atomRank: 2)
!470 = !DILocation(line: 117, column: 19, scope: !431, atomGroup: 34, atomRank: 1)
!471 = distinct !DIAssignID()
!472 = !DILocation(line: 118, column: 19, scope: !431, atomGroup: 35, atomRank: 1)
!473 = distinct !DIAssignID()
!474 = !DILocation(line: 119, column: 22, scope: !431)
!475 = !DILocation(line: 119, column: 24, scope: !431, atomGroup: 36, atomRank: 1)
!476 = !DILocation(line: 120, column: 13, scope: !431)
!477 = !DILocation(line: 121, column: 13, scope: !431)
!478 = !DILocation(line: 122, column: 13, scope: !431)
!479 = !DILocation(line: 123, column: 13, scope: !431)
!480 = !DILocation(line: 124, column: 51, scope: !431)
!481 = !DILocation(line: 124, column: 13, scope: !431)
!482 = !DILocation(line: 126, column: 18, scope: !483, atomGroup: 38, atomRank: 2)
!483 = distinct !DILexicalBlock(scope: !431, file: !44, line: 126, column: 17)
!484 = !DILocation(line: 126, column: 17, scope: !483, atomGroup: 38, atomRank: 1)
!485 = !DILocation(line: 127, column: 17, scope: !486)
!486 = distinct !DILexicalBlock(scope: !483, file: !44, line: 126, column: 28)
!487 = !DILocation(line: 129, column: 13, scope: !486)
!488 = !DILocation(line: 130, column: 13, scope: !431)
!489 = !DILocation(line: 131, column: 9, scope: !431, atomGroup: 41, atomRank: 1)
!490 = !DILocation(line: 96, column: 18, scope: !412, atomGroup: 12, atomRank: 1)
!491 = !DILocation(line: 0, scope: !431)
!492 = !DILocation(line: 102, column: 42, scope: !423, atomGroup: 40, atomRank: 2)
!493 = !DILocation(line: 102, column: 23, scope: !423, atomGroup: 19, atomRank: 1)
!494 = !DILocation(line: 102, column: 9, scope: !412, atomGroup: 20, atomRank: 1)
!495 = distinct !{!495, !496, !497}
!496 = !DILocation(line: 102, column: 9, scope: !412)
!497 = !DILocation(line: 131, column: 9, scope: !412)
!498 = !DILocation(line: 95, column: 30, scope: !406, atomGroup: 42, atomRank: 2)
!499 = !DILocation(line: 95, column: 40, scope: !406, atomGroup: 43, atomRank: 2)
!500 = !DILocation(line: 95, column: 19, scope: !406, atomGroup: 10, atomRank: 1)
!501 = !DILocation(line: 95, column: 5, scope: !250, atomGroup: 11, atomRank: 1)
!502 = distinct !{!502, !503, !504}
!503 = !DILocation(line: 95, column: 5, scope: !250)
!504 = !DILocation(line: 132, column: 5, scope: !250)
!505 = !DILocation(line: 133, column: 1, scope: !250)
!506 = !DILocation(line: 133, column: 1, scope: !250, atomGroup: 45, atomRank: 1)
!507 = !DISubprogram(name: "Vu1Pkt_LoadProg8", scope: !11, file: !11, line: 88, type: !508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!508 = !DISubroutineType(types: !509)
!509 = !{!510}
!510 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!511 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !44, file: !44, line: 55, type: !512, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!512 = !DISubroutineType(types: !513)
!513 = !{null, !514}
!514 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!515 = !DISubprogram(name: "Vu0Clip_StoreMtx", scope: !44, file: !44, line: 56, type: !512, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!516 = distinct !DIAssignID()
!517 = !DILocation(line: 0, scope: !347)
!518 = !DILocation(line: 723, column: 5, scope: !347)
!519 = !DILocation(line: 723, column: 19, scope: !347, atomGroup: 1, atomRank: 1)
!520 = distinct !DIAssignID()
!521 = !DILocation(line: 723, column: 19, scope: !347)
!522 = distinct !DIAssignID()
!523 = distinct !DIAssignID()
!524 = distinct !DIAssignID()
!525 = distinct !DIAssignID()
!526 = distinct !DIAssignID()
!527 = distinct !DIAssignID()
!528 = distinct !DIAssignID()
!529 = !DILocation(line: 726, column: 16, scope: !347)
!530 = !DILocation(line: 726, column: 22, scope: !347)
!531 = !DILocation(line: 726, column: 9, scope: !347)
!532 = !DILocation(line: 726, column: 9, scope: !347, atomGroup: 1, atomRank: 2)
!533 = distinct !DIAssignID()
!534 = distinct !DIAssignID()
!535 = distinct !DIAssignID()
!536 = distinct !DIAssignID()
!537 = distinct !DIAssignID()
!538 = distinct !DIAssignID()
!539 = distinct !DIAssignID()
!540 = distinct !DIAssignID()
!541 = distinct !DIAssignID()
!542 = distinct !DIAssignID()
!543 = distinct !DIAssignID()
!544 = distinct !DIAssignID()
!545 = distinct !DIAssignID()
!546 = distinct !DIAssignID()
!547 = distinct !DIAssignID()
!548 = distinct !DIAssignID()
!549 = distinct !DIAssignID()
!550 = distinct !DIAssignID()
!551 = distinct !DIAssignID()
!552 = distinct !DIAssignID()
!553 = distinct !DIAssignID()
!554 = distinct !DIAssignID()
!555 = distinct !DIAssignID()
!556 = distinct !DIAssignID()
!557 = distinct !DIAssignID()
!558 = distinct !DIAssignID()
!559 = distinct !DIAssignID()
!560 = distinct !DIAssignID()
!561 = distinct !DIAssignID()
!562 = distinct !DIAssignID()
!563 = distinct !DIAssignID()
!564 = distinct !DIAssignID()
!565 = !DILocation(line: 736, column: 5, scope: !347)
!566 = !DILocation(line: 737, column: 1, scope: !347)
!567 = !DILocation(line: 737, column: 1, scope: !347, atomGroup: 2, atomRank: 1)
!568 = !DISubprogram(name: "StgOfsTable_GetCount", scope: !44, file: !44, line: 48, type: !569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!569 = !DISubroutineType(types: !570)
!570 = !{!15, !571}
!571 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !572, size: 64)
!572 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMOfsTable", file: !44, line: 21, baseType: !573)
!573 = !DICompositeType(tag: DW_TAG_structure_type, name: "StgMOfsTable", file: !44, line: 21, flags: DIFlagFwdDecl)
!574 = !DISubprogram(name: "StgOfsTable_Get", scope: !44, file: !44, line: 47, type: !575, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!575 = !DISubroutineType(types: !576)
!576 = !{!514, !571, !15}
!577 = !DISubprogram(name: "BtlStage_IsObjBroken", scope: !44, file: !44, line: 45, type: !578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!578 = !DISubroutineType(types: !579)
!579 = !{!15, !15}
!580 = !DISubprogram(name: "Vu0Cur_LoadIdentity", scope: !44, file: !44, line: 57, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!581 = !DISubprogram(name: "Vu0Cur_RotateZXY", scope: !44, file: !44, line: 58, type: !582, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!582 = !DISubroutineType(types: !583)
!583 = !{null, !584}
!584 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !256, size: 64)
!585 = !DISubprogram(name: "Vu0Cur_Translate", scope: !44, file: !44, line: 59, type: !582, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!586 = !DISubprogram(name: "Vu0Cur_StoreMtx", scope: !44, file: !44, line: 60, type: !512, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!587 = !DISubprogram(name: "Vu1Node_Animate", scope: !11, file: !11, line: 85, type: !588, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!588 = !DISubroutineType(types: !589)
!589 = !{null, !590, !591, !514, !22}
!590 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!591 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !302, size: 64)
!592 = !DISubprogram(name: "TexFile_UploadPacked", scope: !114, file: !114, line: 68, type: !593, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!593 = !DISubroutineType(types: !594)
!594 = !{null, !595, !15, !15}
!595 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!596 = !DISubprogram(name: "Vu1Node_Draw", scope: !11, file: !11, line: 86, type: !597, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!597 = !DISubroutineType(types: !598)
!598 = !{null, !590}
!599 = distinct !DISubprogram(name: "StgModel_CullCell", scope: !44, file: !44, line: 136, type: !600, scopeLine: 136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !645, keyInstructions: true)
!600 = !DISubroutineType(types: !601)
!601 = !{null, !602, !22, !15, !644}
!602 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !603, size: 64)
!603 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMCell", file: !55, line: 102, baseType: !604)
!604 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMCell", file: !55, line: 94, size: 512, elements: !605)
!605 = !{!606, !607, !612, !613, !614, !615, !616, !617, !618}
!606 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !604, file: !55, line: 95, baseType: !15, size: 32)
!607 = !DIDerivedType(tag: DW_TAG_member, name: "child", scope: !604, file: !55, line: 96, baseType: !608, size: 256, offset: 32)
!608 = !DICompositeType(tag: DW_TAG_array_type, baseType: !609, size: 256, elements: !610)
!609 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !604, size: 32)
!610 = !{!611, !611, !611}
!611 = !DISubrange(count: 2)
!612 = !DIDerivedType(tag: DW_TAG_member, name: "vis", scope: !604, file: !55, line: 97, baseType: !15, size: 32, offset: 288)
!613 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !604, file: !55, line: 98, baseType: !22, size: 32, offset: 320)
!614 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !604, file: !55, line: 98, baseType: !22, size: 32, offset: 352)
!615 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !604, file: !55, line: 98, baseType: !22, size: 32, offset: 384)
!616 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !604, file: !55, line: 99, baseType: !15, size: 32, offset: 416)
!617 = !DIDerivedType(tag: DW_TAG_member, name: "partCount", scope: !604, file: !55, line: 100, baseType: !15, size: 32, offset: 448)
!618 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !604, file: !55, line: 101, baseType: !619, size: 32, offset: 480)
!619 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !620, size: 32)
!620 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !621, size: 32)
!621 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMPart", file: !55, line: 75, baseType: !622)
!622 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMPart", file: !55, line: 67, size: 256, elements: !623)
!623 = !{!624, !625, !626, !628, !639, !640, !641, !642, !643}
!624 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !622, file: !55, line: 68, baseType: !51, size: 16)
!625 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !622, file: !55, line: 69, baseType: !51, size: 16, offset: 16)
!626 = !DIDerivedType(tag: DW_TAG_member, name: "meshes", scope: !622, file: !55, line: 70, baseType: !627, size: 32, offset: 32)
!627 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !188, size: 32)
!628 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !622, file: !55, line: 71, baseType: !629, size: 32, offset: 64)
!629 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !630, size: 32)
!630 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMNode", file: !55, line: 78, size: 640, elements: !631)
!631 = !{!632, !634, !635, !636, !637, !638}
!632 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !630, file: !55, line: 79, baseType: !633, size: 384)
!633 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 384, elements: !290)
!634 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !630, file: !55, line: 80, baseType: !256, size: 128, offset: 384)
!635 = !DIDerivedType(tag: DW_TAG_member, name: "keyCount", scope: !630, file: !55, line: 81, baseType: !15, size: 32, offset: 512)
!636 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !630, file: !55, line: 82, baseType: !142, size: 32, offset: 544)
!637 = !DIDerivedType(tag: DW_TAG_member, name: "endFrame", scope: !630, file: !55, line: 83, baseType: !15, size: 32, offset: 576)
!638 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !630, file: !55, line: 84, baseType: !15, size: 32, offset: 608)
!639 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !622, file: !55, line: 72, baseType: !22, size: 32, offset: 96)
!640 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !622, file: !55, line: 73, baseType: !22, size: 32, offset: 128)
!641 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !622, file: !55, line: 73, baseType: !22, size: 32, offset: 160)
!642 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !622, file: !55, line: 73, baseType: !22, size: 32, offset: 192)
!643 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !622, file: !55, line: 74, baseType: !15, size: 32, offset: 224)
!644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 64)
!645 = !{!646, !647, !648, !649, !650, !651, !652, !653, !654, !655, !658}
!646 = !DILocalVariable(name: "cell", arg: 1, scope: !599, file: !44, line: 136, type: !602)
!647 = !DILocalVariable(name: "size", arg: 2, scope: !599, file: !44, line: 136, type: !22)
!648 = !DILocalVariable(name: "vis", arg: 3, scope: !599, file: !44, line: 136, type: !15)
!649 = !DILocalVariable(name: "fr", arg: 4, scope: !599, file: !44, line: 136, type: !644)
!650 = !DILocalVariable(name: "tbl", scope: !599, file: !44, line: 137, type: !5)
!651 = !DILocalVariable(name: "half", scope: !599, file: !44, line: 138, type: !22)
!652 = !DILocalVariable(name: "i", scope: !599, file: !44, line: 139, type: !15)
!653 = !DILocalVariable(name: "j", scope: !599, file: !44, line: 140, type: !15)
!654 = !DILocalVariable(name: "k", scope: !599, file: !44, line: 141, type: !15)
!655 = !DILocalVariable(name: "part", scope: !656, file: !44, line: 151, type: !620)
!656 = distinct !DILexicalBlock(scope: !657, file: !44, line: 150, column: 19)
!657 = distinct !DILexicalBlock(scope: !599, file: !44, line: 150, column: 9)
!658 = !DILocalVariable(name: "part", scope: !659, file: !44, line: 166, type: !620)
!659 = distinct !DILexicalBlock(scope: !657, file: !44, line: 165, column: 12)
!660 = !DILocation(line: 0, scope: !599)
!661 = !DILocation(line: 137, column: 31, scope: !599)
!662 = !DILocation(line: 137, column: 42, scope: !599)
!663 = !DILocation(line: 137, column: 42, scope: !599, atomGroup: 1, atomRank: 2)
!664 = !DILocation(line: 143, column: 13, scope: !665, atomGroup: 3, atomRank: 2)
!665 = distinct !DILexicalBlock(scope: !599, file: !44, line: 143, column: 9)
!666 = !DILocation(line: 143, column: 13, scope: !665, atomGroup: 3, atomRank: 1)
!667 = !DILocation(line: 138, column: 22, scope: !599)
!668 = !DILocation(line: 138, column: 49, scope: !599)
!669 = !DILocation(line: 138, column: 40, scope: !599)
!670 = !DILocation(line: 138, column: 32, scope: !599)
!671 = !DILocation(line: 138, column: 30, scope: !599, atomGroup: 2, atomRank: 2)
!672 = !DILocation(line: 144, column: 75, scope: !673)
!673 = distinct !DILexicalBlock(scope: !665, file: !44, line: 143, column: 19)
!674 = !DILocation(line: 144, column: 84, scope: !673)
!675 = !DILocation(line: 144, column: 93, scope: !673)
!676 = !DILocation(line: 144, column: 15, scope: !673, atomGroup: 4, atomRank: 2)
!677 = !DILocation(line: 145, column: 5, scope: !673)
!678 = !DILocation(line: 146, column: 11, scope: !599)
!679 = !DILocation(line: 146, column: 15, scope: !599, atomGroup: 5, atomRank: 1)
!680 = !DILocation(line: 147, column: 13, scope: !681, atomGroup: 6, atomRank: 1)
!681 = distinct !DILexicalBlock(scope: !599, file: !44, line: 147, column: 9)
!682 = !DILocation(line: 153, column: 31, scope: !683)
!683 = distinct !DILexicalBlock(scope: !656, file: !44, line: 153, column: 9)
!684 = !DILocation(line: 153, column: 23, scope: !683, atomGroup: 231, atomRank: 1)
!685 = !DILocation(line: 153, column: 9, scope: !656, atomGroup: 232, atomRank: 1)
!686 = !DILocation(line: 168, column: 31, scope: !687)
!687 = distinct !DILexicalBlock(scope: !659, file: !44, line: 168, column: 9)
!688 = !DILocation(line: 168, column: 23, scope: !687, atomGroup: 235, atomRank: 1)
!689 = !DILocation(line: 168, column: 9, scope: !659, atomGroup: 236, atomRank: 1)
!690 = !DILocation(line: 154, column: 26, scope: !691)
!691 = distinct !DILexicalBlock(scope: !683, file: !44, line: 153, column: 47)
!692 = !DILocation(line: 154, column: 20, scope: !691)
!693 = !DILocation(line: 154, column: 20, scope: !691, atomGroup: 12, atomRank: 2)
!694 = !DILocation(line: 0, scope: !656)
!695 = !DILocation(line: 155, column: 22, scope: !696, atomGroup: 13, atomRank: 2)
!696 = distinct !DILexicalBlock(scope: !691, file: !44, line: 155, column: 17)
!697 = !DILocation(line: 155, column: 22, scope: !696, atomGroup: 13, atomRank: 1)
!698 = !DILocation(line: 158, column: 30, scope: !699)
!699 = distinct !DILexicalBlock(scope: !691, file: !44, line: 158, column: 17)
!700 = !DILocation(line: 158, column: 36, scope: !699)
!701 = !DILocation(line: 158, column: 18, scope: !699, atomGroup: 15, atomRank: 2)
!702 = !DILocation(line: 158, column: 17, scope: !699, atomGroup: 15, atomRank: 1)
!703 = !DILocation(line: 161, column: 35, scope: !704)
!704 = distinct !DILexicalBlock(scope: !691, file: !44, line: 161, column: 13)
!705 = !DILocation(line: 161, column: 27, scope: !704, atomGroup: 229, atomRank: 1)
!706 = !DILocation(line: 161, column: 13, scope: !691, atomGroup: 230, atomRank: 1)
!707 = !DILocation(line: 162, column: 27, scope: !708)
!708 = distinct !DILexicalBlock(scope: !704, file: !44, line: 161, column: 47)
!709 = !DILocation(line: 162, column: 21, scope: !708)
!710 = !DILocation(line: 162, column: 38, scope: !708)
!711 = !DILocation(line: 162, column: 17, scope: !708)
!712 = !DILocation(line: 162, column: 46, scope: !708, atomGroup: 20, atomRank: 1)
!713 = !DILocation(line: 161, column: 43, scope: !704, atomGroup: 21, atomRank: 2)
!714 = !DILocation(line: 161, column: 29, scope: !704)
!715 = !DILocation(line: 161, column: 27, scope: !704, atomGroup: 18, atomRank: 1)
!716 = !DILocation(line: 161, column: 13, scope: !691, atomGroup: 19, atomRank: 1)
!717 = distinct !{!717, !718, !719}
!718 = !DILocation(line: 161, column: 13, scope: !691)
!719 = !DILocation(line: 163, column: 13, scope: !691)
!720 = !DILocation(line: 153, column: 43, scope: !683, atomGroup: 23, atomRank: 2)
!721 = !DILocation(line: 153, column: 23, scope: !683, atomGroup: 10, atomRank: 1)
!722 = !DILocation(line: 153, column: 9, scope: !656, atomGroup: 11, atomRank: 1)
!723 = distinct !{!723, !724, !725}
!724 = !DILocation(line: 153, column: 9, scope: !656)
!725 = !DILocation(line: 164, column: 9, scope: !656)
!726 = !DILocation(line: 169, column: 26, scope: !727)
!727 = distinct !DILexicalBlock(scope: !687, file: !44, line: 168, column: 47)
!728 = !DILocation(line: 169, column: 20, scope: !727)
!729 = !DILocation(line: 169, column: 20, scope: !727, atomGroup: 28, atomRank: 2)
!730 = !DILocation(line: 0, scope: !659)
!731 = !DILocation(line: 170, column: 22, scope: !732, atomGroup: 29, atomRank: 2)
!732 = distinct !DILexicalBlock(scope: !727, file: !44, line: 170, column: 17)
!733 = !DILocation(line: 170, column: 22, scope: !732, atomGroup: 29, atomRank: 1)
!734 = !DILocation(line: 173, column: 30, scope: !735)
!735 = distinct !DILexicalBlock(scope: !727, file: !44, line: 173, column: 17)
!736 = !DILocation(line: 173, column: 36, scope: !735)
!737 = !DILocation(line: 173, column: 18, scope: !735, atomGroup: 31, atomRank: 2)
!738 = !DILocation(line: 173, column: 17, scope: !735, atomGroup: 31, atomRank: 1)
!739 = !DILocation(line: 176, column: 37, scope: !740)
!740 = distinct !DILexicalBlock(scope: !727, file: !44, line: 176, column: 17)
!741 = !DILocation(line: 176, column: 17, scope: !740)
!742 = !DILocation(line: 176, column: 78, scope: !740, atomGroup: 33, atomRank: 2)
!743 = !DILocation(line: 176, column: 78, scope: !740, atomGroup: 33, atomRank: 1)
!744 = !DILocation(line: 179, column: 35, scope: !745)
!745 = distinct !DILexicalBlock(scope: !727, file: !44, line: 179, column: 13)
!746 = !DILocation(line: 179, column: 27, scope: !745, atomGroup: 233, atomRank: 1)
!747 = !DILocation(line: 179, column: 13, scope: !727, atomGroup: 234, atomRank: 1)
!748 = !DILocation(line: 180, column: 27, scope: !749)
!749 = distinct !DILexicalBlock(scope: !745, file: !44, line: 179, column: 47)
!750 = !DILocation(line: 180, column: 21, scope: !749)
!751 = !DILocation(line: 180, column: 38, scope: !749)
!752 = !DILocation(line: 180, column: 17, scope: !749)
!753 = !DILocation(line: 180, column: 46, scope: !749, atomGroup: 38, atomRank: 1)
!754 = !DILocation(line: 179, column: 43, scope: !745, atomGroup: 39, atomRank: 2)
!755 = !DILocation(line: 179, column: 29, scope: !745)
!756 = !DILocation(line: 179, column: 27, scope: !745, atomGroup: 36, atomRank: 1)
!757 = !DILocation(line: 179, column: 13, scope: !727, atomGroup: 37, atomRank: 1)
!758 = distinct !{!758, !759, !760}
!759 = !DILocation(line: 179, column: 13, scope: !727)
!760 = !DILocation(line: 181, column: 13, scope: !727)
!761 = !DILocation(line: 168, column: 43, scope: !687, atomGroup: 41, atomRank: 2)
!762 = !DILocation(line: 168, column: 23, scope: !687, atomGroup: 26, atomRank: 1)
!763 = !DILocation(line: 168, column: 9, scope: !659, atomGroup: 27, atomRank: 1)
!764 = distinct !{!764, !765, !766}
!765 = !DILocation(line: 168, column: 9, scope: !659)
!766 = !DILocation(line: 182, column: 9, scope: !659)
!767 = !DILocation(line: 187, column: 21, scope: !768)
!768 = distinct !DILexicalBlock(scope: !769, file: !44, line: 187, column: 21)
!769 = distinct !DILexicalBlock(scope: !770, file: !44, line: 186, column: 37)
!770 = distinct !DILexicalBlock(scope: !771, file: !44, line: 186, column: 13)
!771 = distinct !DILexicalBlock(scope: !772, file: !44, line: 185, column: 33)
!772 = distinct !DILexicalBlock(scope: !773, file: !44, line: 185, column: 9)
!773 = distinct !DILexicalBlock(scope: !774, file: !44, line: 184, column: 29)
!774 = distinct !DILexicalBlock(scope: !599, file: !44, line: 184, column: 5)
!775 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 52, atomRank: 2)
!776 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 52, atomRank: 1)
!777 = !DILocation(line: 188, column: 39, scope: !778)
!778 = distinct !DILexicalBlock(scope: !768, file: !44, line: 187, column: 48)
!779 = !DILocation(line: 188, column: 21, scope: !778)
!780 = !DILocation(line: 189, column: 17, scope: !778)
!781 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 243, atomRank: 2)
!782 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 243, atomRank: 1)
!783 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 248, atomRank: 2)
!784 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 248, atomRank: 1)
!785 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 249, atomRank: 2)
!786 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 249, atomRank: 1)
!787 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 255, atomRank: 2)
!788 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 255, atomRank: 1)
!789 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 256, atomRank: 2)
!790 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 256, atomRank: 1)
!791 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 258, atomRank: 2)
!792 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 258, atomRank: 1)
!793 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 259, atomRank: 2)
!794 = !DILocation(line: 187, column: 42, scope: !768, atomGroup: 259, atomRank: 1)
!795 = !DILocation(line: 193, column: 1, scope: !599, atomGroup: 59, atomRank: 1)
!796 = !DISubprogram(name: "StgFrustum_TestBox", scope: !44, file: !44, line: 50, type: !797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!797 = !DISubroutineType(types: !798)
!798 = !{!15, !799, !22, !22, !22, !22}
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!800 = !DISubprogram(name: "StgFrustum_TestPart", scope: !44, file: !44, line: 51, type: !801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!801 = !DISubroutineType(types: !802)
!802 = !{!15, !803, !799}
!803 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !621, size: 64)
!804 = distinct !DISubprogram(name: "StgModel_Cull", scope: !44, file: !44, line: 228, type: !512, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !805, keyInstructions: true)
!805 = !{!806, !807, !808, !809, !816, !818, !819, !820, !821}
!806 = !DILocalVariable(name: "view", arg: 1, scope: !804, file: !44, line: 228, type: !514)
!807 = !DILocalVariable(name: "fr", scope: !804, file: !44, line: 229, type: !43)
!808 = !DILocalVariable(name: "tbl", scope: !804, file: !44, line: 230, type: !5)
!809 = !DILocalVariable(name: "list", scope: !804, file: !44, line: 231, type: !810)
!810 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !811, size: 32)
!811 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMPartList", file: !55, line: 91, baseType: !812)
!812 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMPartList", file: !55, line: 88, size: 64, elements: !813)
!813 = !{!814, !815}
!814 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !812, file: !55, line: 89, baseType: !38, size: 32)
!815 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !812, file: !55, line: 90, baseType: !620, size: 32, offset: 32)
!816 = !DILocalVariable(name: "root", scope: !804, file: !44, line: 232, type: !817)
!817 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !603, size: 32)
!818 = !DILocalVariable(name: "part", scope: !804, file: !44, line: 233, type: !620)
!819 = !DILocalVariable(name: "i", scope: !804, file: !44, line: 234, type: !38)
!820 = !DILocalVariable(name: "j", scope: !804, file: !44, line: 235, type: !15)
!821 = !DILocalVariable(name: "parts", scope: !822, file: !44, line: 250, type: !620)
!822 = distinct !DILexicalBlock(scope: !823, file: !44, line: 249, column: 27)
!823 = distinct !DILexicalBlock(scope: !804, file: !44, line: 249, column: 9)
!824 = distinct !DIAssignID()
!825 = !DILocation(line: 0, scope: !804)
!826 = !DILocation(line: 229, column: 5, scope: !804)
!827 = !DILocation(line: 237, column: 9, scope: !828)
!828 = distinct !DILexicalBlock(scope: !804, file: !44, line: 237, column: 9)
!829 = !DILocation(line: 237, column: 27, scope: !828)
!830 = !DILocation(line: 237, column: 33, scope: !828)
!831 = !DILocation(line: 237, column: 33, scope: !828, atomGroup: 1, atomRank: 2)
!832 = !DILocation(line: 237, column: 33, scope: !828, atomGroup: 1, atomRank: 1)
!833 = !DILocation(line: 240, column: 11, scope: !804)
!834 = !DILocation(line: 240, column: 22, scope: !804)
!835 = !DILocation(line: 240, column: 22, scope: !804, atomGroup: 3, atomRank: 2)
!836 = !DILocation(line: 241, column: 23, scope: !804)
!837 = !DILocation(line: 241, column: 23, scope: !804, atomGroup: 4, atomRank: 2)
!838 = !DILocation(line: 242, column: 23, scope: !804)
!839 = !DILocation(line: 242, column: 23, scope: !804, atomGroup: 5, atomRank: 2)
!840 = !DILocation(line: 243, column: 12, scope: !804)
!841 = !DILocation(line: 243, column: 31, scope: !804)
!842 = !DILocation(line: 243, column: 5, scope: !804)
!843 = !DILocation(line: 244, column: 9, scope: !844)
!844 = distinct !DILexicalBlock(scope: !804, file: !44, line: 244, column: 9)
!845 = !DILocation(line: 244, column: 20, scope: !844)
!846 = !DILocation(line: 244, column: 26, scope: !844)
!847 = !DILocation(line: 244, column: 26, scope: !844, atomGroup: 6, atomRank: 2)
!848 = !DILocation(line: 244, column: 26, scope: !844, atomGroup: 6, atomRank: 1)
!849 = !DILocation(line: 247, column: 5, scope: !804)
!850 = !DILocation(line: 248, column: 23, scope: !804)
!851 = !DILocation(line: 248, column: 29, scope: !804)
!852 = !DILocation(line: 248, column: 40, scope: !804)
!853 = !DILocation(line: 248, column: 5, scope: !804)
!854 = !DILocation(line: 249, column: 15, scope: !823)
!855 = !DILocation(line: 249, column: 21, scope: !823, atomGroup: 8, atomRank: 2)
!856 = !DILocation(line: 249, column: 21, scope: !823, atomGroup: 8, atomRank: 1)
!857 = !DILocation(line: 250, column: 49, scope: !822)
!858 = !DILocation(line: 250, column: 49, scope: !822, atomGroup: 9, atomRank: 2)
!859 = !DILocation(line: 0, scope: !822)
!860 = !DILocation(line: 252, column: 9, scope: !822)
!861 = !DILocation(line: 253, column: 21, scope: !862, atomGroup: 13, atomRank: 2)
!862 = distinct !DILexicalBlock(scope: !863, file: !44, line: 252, column: 43)
!863 = distinct !DILexicalBlock(scope: !822, file: !44, line: 252, column: 9)
!864 = !DILocation(line: 254, column: 35, scope: !865)
!865 = distinct !DILexicalBlock(scope: !862, file: !44, line: 254, column: 13)
!866 = !DILocation(line: 254, column: 27, scope: !865, atomGroup: 297, atomRank: 1)
!867 = !DILocation(line: 254, column: 13, scope: !862, atomGroup: 298, atomRank: 1)
!868 = !DILocation(line: 255, column: 27, scope: !869)
!869 = distinct !DILexicalBlock(scope: !865, file: !44, line: 254, column: 47)
!870 = !DILocation(line: 255, column: 21, scope: !869)
!871 = !DILocation(line: 255, column: 38, scope: !869)
!872 = !DILocation(line: 255, column: 17, scope: !869)
!873 = !DILocation(line: 255, column: 46, scope: !869, atomGroup: 17, atomRank: 1)
!874 = !DILocation(line: 254, column: 43, scope: !865, atomGroup: 18, atomRank: 2)
!875 = !DILocation(line: 254, column: 29, scope: !865)
!876 = !DILocation(line: 254, column: 27, scope: !865, atomGroup: 15, atomRank: 1)
!877 = !DILocation(line: 254, column: 13, scope: !862, atomGroup: 16, atomRank: 1)
!878 = distinct !{!878, !879, !880}
!879 = !DILocation(line: 254, column: 13, scope: !862)
!880 = !DILocation(line: 256, column: 13, scope: !862)
!881 = !DILocation(line: 252, column: 31, scope: !863)
!882 = !DILocation(line: 252, column: 39, scope: !863, atomGroup: 20, atomRank: 2)
!883 = !DILocation(line: 252, column: 23, scope: !863, atomGroup: 11, atomRank: 1)
!884 = !DILocation(line: 252, column: 9, scope: !822, atomGroup: 12, atomRank: 1)
!885 = distinct !{!885, !860, !886}
!886 = !DILocation(line: 257, column: 9, scope: !822)
!887 = !DILocation(line: 0, scope: !164, inlinedAt: !888)
!888 = distinct !DILocation(line: 260, column: 5, scope: !804)
!889 = !DILocation(line: 203, column: 46, scope: !164, inlinedAt: !888)
!890 = !DILocation(line: 203, column: 40, scope: !164, inlinedAt: !888, atomGroup: 1, atomRank: 2)
!891 = !DILocation(line: 206, column: 34, scope: !892, inlinedAt: !888)
!892 = distinct !DILexicalBlock(scope: !164, file: !44, line: 206, column: 9)
!893 = !DILocation(line: 206, column: 9, scope: !892, inlinedAt: !888)
!894 = !DILocation(line: 206, column: 53, scope: !892, inlinedAt: !888, atomGroup: 2, atomRank: 2)
!895 = !DILocation(line: 206, column: 53, scope: !892, inlinedAt: !888, atomGroup: 2, atomRank: 1)
!896 = !DILocation(line: 209, column: 14, scope: !164, inlinedAt: !888)
!897 = !DILocation(line: 209, column: 25, scope: !164, inlinedAt: !888)
!898 = !DILocation(line: 210, column: 13, scope: !164, inlinedAt: !888)
!899 = !DILocation(line: 211, column: 28, scope: !220, inlinedAt: !888)
!900 = !DILocation(line: 211, column: 19, scope: !220, inlinedAt: !888, atomGroup: 266, atomRank: 1)
!901 = !DILocation(line: 211, column: 5, scope: !164, inlinedAt: !888, atomGroup: 267, atomRank: 1)
!902 = !DILocation(line: 210, column: 34, scope: !164, inlinedAt: !888, atomGroup: 5, atomRank: 2)
!903 = !DILocation(line: 212, column: 54, scope: !219, inlinedAt: !888)
!904 = !DILocation(line: 212, column: 47, scope: !219, inlinedAt: !888, atomGroup: 9, atomRank: 2)
!905 = !DILocation(line: 0, scope: !219, inlinedAt: !888)
!906 = !DILocation(line: 213, column: 9, scope: !219, inlinedAt: !888, atomGroup: 12, atomRank: 1)
!907 = !DILocation(line: 214, column: 36, scope: !908, inlinedAt: !888)
!908 = distinct !DILexicalBlock(scope: !219, file: !44, line: 214, column: 13)
!909 = !DILocation(line: 214, column: 43, scope: !908, inlinedAt: !888, atomGroup: 17, atomRank: 2)
!910 = !DILocation(line: 215, column: 13, scope: !908, inlinedAt: !888, atomGroup: 17, atomRank: 1)
!911 = !DILocation(line: 215, column: 39, scope: !908, inlinedAt: !888)
!912 = !DILocation(line: 215, column: 46, scope: !908, inlinedAt: !888, atomGroup: 20, atomRank: 2)
!913 = !DILocation(line: 216, column: 13, scope: !908, inlinedAt: !888, atomGroup: 20, atomRank: 1)
!914 = !DILocation(line: 216, column: 27, scope: !908, inlinedAt: !888)
!915 = !DILocation(line: 216, column: 34, scope: !908, inlinedAt: !888, atomGroup: 22, atomRank: 2)
!916 = !DILocation(line: 217, column: 13, scope: !908, inlinedAt: !888, atomGroup: 22, atomRank: 1)
!917 = !DILocation(line: 217, column: 27, scope: !908, inlinedAt: !888)
!918 = !DILocation(line: 217, column: 34, scope: !908, inlinedAt: !888, atomGroup: 24, atomRank: 2)
!919 = !DILocation(line: 218, column: 13, scope: !908, inlinedAt: !888, atomGroup: 24, atomRank: 1)
!920 = !DILocation(line: 218, column: 27, scope: !908, inlinedAt: !888)
!921 = !DILocation(line: 218, column: 34, scope: !908, inlinedAt: !888, atomGroup: 26, atomRank: 2)
!922 = !DILocation(line: 218, column: 13, scope: !908, inlinedAt: !888, atomGroup: 26, atomRank: 1)
!923 = !DILocation(line: 219, column: 34, scope: !924, inlinedAt: !888)
!924 = distinct !DILexicalBlock(scope: !925, file: !44, line: 219, column: 13)
!925 = distinct !DILexicalBlock(scope: !908, file: !44, line: 218, column: 61)
!926 = !DILocation(line: 219, column: 27, scope: !924, inlinedAt: !888, atomGroup: 264, atomRank: 1)
!927 = !DILocation(line: 219, column: 13, scope: !925, inlinedAt: !888, atomGroup: 265, atomRank: 1)
!928 = !DILocation(line: 220, column: 26, scope: !929, inlinedAt: !888)
!929 = distinct !DILexicalBlock(scope: !924, file: !44, line: 219, column: 46)
!930 = !DILocation(line: 220, column: 21, scope: !929, inlinedAt: !888)
!931 = !DILocation(line: 220, column: 36, scope: !929, inlinedAt: !888)
!932 = !DILocation(line: 220, column: 17, scope: !929, inlinedAt: !888)
!933 = !DILocation(line: 220, column: 44, scope: !929, inlinedAt: !888, atomGroup: 30, atomRank: 1)
!934 = !DILocation(line: 219, column: 41, scope: !924, inlinedAt: !888, atomGroup: 31, atomRank: 2)
!935 = !DILocation(line: 219, column: 29, scope: !924, inlinedAt: !888)
!936 = !DILocation(line: 219, column: 27, scope: !924, inlinedAt: !888, atomGroup: 28, atomRank: 1)
!937 = !DILocation(line: 219, column: 13, scope: !925, inlinedAt: !888, atomGroup: 29, atomRank: 1)
!938 = distinct !{!938, !939, !940}
!939 = !DILocation(line: 219, column: 13, scope: !925, inlinedAt: !888)
!940 = !DILocation(line: 221, column: 13, scope: !925, inlinedAt: !888)
!941 = !DILocation(line: 211, column: 35, scope: !220, inlinedAt: !888, atomGroup: 33, atomRank: 2)
!942 = !DILocation(line: 211, column: 21, scope: !220, inlinedAt: !888)
!943 = !DILocation(line: 211, column: 19, scope: !220, inlinedAt: !888, atomGroup: 7, atomRank: 1)
!944 = !DILocation(line: 211, column: 5, scope: !164, inlinedAt: !888, atomGroup: 8, atomRank: 1)
!945 = distinct !{!945, !946, !947}
!946 = !DILocation(line: 211, column: 5, scope: !164, inlinedAt: !888)
!947 = !DILocation(line: 223, column: 5, scope: !164, inlinedAt: !888)
!948 = !DILocation(line: 262, column: 5, scope: !804)
!949 = !DILocation(line: 263, column: 1, scope: !804)
!950 = !DILocation(line: 263, column: 1, scope: !804, atomGroup: 22, atomRank: 1)
!951 = !DISubprogram(name: "Battle_GetWork", scope: !44, file: !44, line: 44, type: !952, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!952 = !DISubroutineType(types: !953)
!953 = !{!954}
!954 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !955, size: 64)
!955 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMWork", file: !44, line: 27, baseType: !956)
!956 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMWork", file: !44, line: 24, size: 53184, elements: !957)
!957 = !{!958, !962}
!958 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !956, file: !44, line: 25, baseType: !959, size: 53120)
!959 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 53120, elements: !960)
!960 = !{!961}
!961 = !DISubrange(count: 6640)
!962 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !956, file: !44, line: 26, baseType: !140, size: 64, offset: 53120)
!963 = !DISubprogram(name: "memset", scope: !44, file: !44, line: 62, type: !964, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!964 = !DISubroutineType(types: !965)
!965 = !{!514, !514, !15, !38}
!966 = !DISubprogram(name: "StgFrustum_Build", scope: !44, file: !44, line: 49, type: !967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!967 = !DISubroutineType(types: !968)
!968 = !{null, !514, !799}
!969 = distinct !DISubprogram(name: "StgModel_FadeDebris", scope: !44, file: !44, line: 266, type: !251, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !970, keyInstructions: true)
!970 = !{!971, !990, !991, !992, !993, !996, !997, !998, !999, !1000, !1001}
!971 = !DILocalVariable(name: "objs", scope: !969, file: !44, line: 267, type: !972)
!972 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !973, size: 32)
!973 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMObj", file: !55, line: 114, baseType: !974)
!974 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMObj", file: !55, line: 105, size: 640, elements: !975)
!975 = !{!976, !977, !978, !982, !983, !984, !985, !986}
!976 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !974, file: !55, line: 106, baseType: !15, size: 32)
!977 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !974, file: !55, line: 107, baseType: !120, size: 64, offset: 32)
!978 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !974, file: !55, line: 108, baseType: !979, size: 192, offset: 96)
!979 = !DICompositeType(tag: DW_TAG_array_type, baseType: !620, size: 192, elements: !980)
!980 = !{!981}
!981 = !DISubrange(count: 6)
!982 = !DIDerivedType(tag: DW_TAG_member, name: "pieceCount", scope: !974, file: !55, line: 109, baseType: !38, size: 32, offset: 288)
!983 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !974, file: !55, line: 110, baseType: !619, size: 32, offset: 320)
!984 = !DIDerivedType(tag: DW_TAG_member, name: "animEnd", scope: !974, file: !55, line: 111, baseType: !15, size: 32, offset: 352)
!985 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !974, file: !55, line: 112, baseType: !15, size: 32, offset: 384)
!986 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !974, file: !55, line: 113, baseType: !987, size: 224, offset: 416)
!987 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 224, elements: !988)
!988 = !{!989}
!989 = !DISubrange(count: 28)
!990 = !DILocalVariable(name: "tbl", scope: !969, file: !44, line: 268, type: !5)
!991 = !DILocalVariable(name: "mesh", scope: !969, file: !44, line: 269, type: !188)
!992 = !DILocalVariable(name: "piece", scope: !969, file: !44, line: 270, type: !620)
!993 = !DILocalVariable(name: "node", scope: !969, file: !44, line: 271, type: !994)
!994 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !995, size: 32)
!995 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMNode", file: !55, line: 85, baseType: !630)
!996 = !DILocalVariable(name: "i", scope: !969, file: !44, line: 272, type: !38)
!997 = !DILocalVariable(name: "j", scope: !969, file: !44, line: 273, type: !38)
!998 = !DILocalVariable(name: "k", scope: !969, file: !44, line: 274, type: !15)
!999 = !DILocalVariable(name: "ratio", scope: !969, file: !44, line: 275, type: !22)
!1000 = !DILocalVariable(name: "a", scope: !969, file: !44, line: 276, type: !22)
!1001 = !DILocalVariable(name: "alpha", scope: !969, file: !44, line: 277, type: !6)
!1002 = !DILocation(line: 267, column: 37, scope: !969)
!1003 = !DILocation(line: 267, column: 48, scope: !969)
!1004 = !DILocation(line: 267, column: 48, scope: !969, atomGroup: 1, atomRank: 2)
!1005 = !DILocation(line: 0, scope: !969)
!1006 = !DILocation(line: 268, column: 42, scope: !969)
!1007 = !DILocation(line: 268, column: 42, scope: !969, atomGroup: 2, atomRank: 2)
!1008 = !DILocation(line: 279, column: 32, scope: !1009)
!1009 = distinct !DILexicalBlock(scope: !969, file: !44, line: 279, column: 5)
!1010 = !DILocation(line: 279, column: 19, scope: !1009, atomGroup: 295, atomRank: 1)
!1011 = !DILocation(line: 279, column: 5, scope: !969, atomGroup: 296, atomRank: 1)
!1012 = !DILocation(line: 280, column: 15, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !1014, file: !44, line: 280, column: 13)
!1014 = distinct !DILexicalBlock(scope: !1009, file: !44, line: 279, column: 47)
!1015 = !DILocation(line: 280, column: 23, scope: !1013)
!1016 = !DILocation(line: 280, column: 29, scope: !1013)
!1017 = !DILocation(line: 280, column: 29, scope: !1013, atomGroup: 6, atomRank: 2)
!1018 = !DILocation(line: 280, column: 13, scope: !1013, atomGroup: 6, atomRank: 1)
!1019 = !DILocation(line: 283, column: 44, scope: !1014)
!1020 = !DILocation(line: 283, column: 31, scope: !1014)
!1021 = !DILocation(line: 283, column: 64, scope: !1014)
!1022 = !DILocation(line: 283, column: 51, scope: !1014)
!1023 = !DILocation(line: 283, column: 17, scope: !1014, atomGroup: 8, atomRank: 2)
!1024 = !DILocation(line: 284, column: 33, scope: !1025)
!1025 = distinct !DILexicalBlock(scope: !1014, file: !44, line: 284, column: 9)
!1026 = !DILocation(line: 284, column: 23, scope: !1025, atomGroup: 293, atomRank: 1)
!1027 = !DILocation(line: 284, column: 9, scope: !1014, atomGroup: 294, atomRank: 1)
!1028 = !DILocation(line: 285, column: 29, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !1025, file: !44, line: 284, column: 50)
!1030 = !DILocation(line: 285, column: 21, scope: !1029)
!1031 = !DILocation(line: 285, column: 21, scope: !1029, atomGroup: 12, atomRank: 2)
!1032 = !DILocation(line: 286, column: 27, scope: !1029)
!1033 = !DILocation(line: 286, column: 27, scope: !1029, atomGroup: 13, atomRank: 2)
!1034 = !DILocation(line: 287, column: 22, scope: !1035, atomGroup: 14, atomRank: 2)
!1035 = distinct !DILexicalBlock(scope: !1029, file: !44, line: 287, column: 17)
!1036 = !DILocation(line: 287, column: 22, scope: !1035, atomGroup: 14, atomRank: 1)
!1037 = !DILocation(line: 290, column: 23, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1029, file: !44, line: 290, column: 17)
!1039 = !DILocation(line: 290, column: 28, scope: !1038, atomGroup: 16, atomRank: 2)
!1040 = !DILocation(line: 290, column: 28, scope: !1038, atomGroup: 16, atomRank: 1)
!1041 = !DILocation(line: 293, column: 42, scope: !1029)
!1042 = !DILocation(line: 293, column: 35, scope: !1029)
!1043 = !DILocation(line: 293, column: 17, scope: !1029, atomGroup: 18, atomRank: 2)
!1044 = !DILocation(line: 294, column: 19, scope: !1045, atomGroup: 19, atomRank: 2)
!1045 = distinct !DILexicalBlock(scope: !1029, file: !44, line: 294, column: 17)
!1046 = !DILocation(line: 294, column: 19, scope: !1045, atomGroup: 19, atomRank: 1)
!1047 = !DILocation(line: 299, column: 23, scope: !1048, atomGroup: 22, atomRank: 2)
!1048 = distinct !DILexicalBlock(scope: !1029, file: !44, line: 299, column: 17)
!1049 = !DILocation(line: 299, column: 23, scope: !1048, atomGroup: 22, atomRank: 1)
!1050 = !DILocation(line: 302, column: 36, scope: !1051)
!1051 = distinct !DILexicalBlock(scope: !1029, file: !44, line: 302, column: 13)
!1052 = !DILocation(line: 302, column: 27, scope: !1051, atomGroup: 291, atomRank: 1)
!1053 = !DILocation(line: 302, column: 13, scope: !1029, atomGroup: 292, atomRank: 1)
!1054 = !DILocation(line: 303, column: 31, scope: !1055)
!1055 = distinct !DILexicalBlock(scope: !1051, file: !44, line: 302, column: 48)
!1056 = !DILocation(line: 303, column: 24, scope: !1055)
!1057 = !DILocation(line: 303, column: 24, scope: !1055, atomGroup: 27, atomRank: 2)
!1058 = !DILocation(line: 304, column: 23, scope: !1055)
!1059 = !DILocation(line: 304, column: 29, scope: !1055, atomGroup: 28, atomRank: 1)
!1060 = !DILocation(line: 305, column: 27, scope: !1055)
!1061 = !DILocation(line: 305, column: 17, scope: !1055)
!1062 = !DILocation(line: 305, column: 35, scope: !1055, atomGroup: 29, atomRank: 1)
!1063 = !DILocation(line: 302, column: 44, scope: !1051, atomGroup: 30, atomRank: 2)
!1064 = !DILocation(line: 302, column: 29, scope: !1051)
!1065 = !DILocation(line: 302, column: 27, scope: !1051, atomGroup: 25, atomRank: 1)
!1066 = !DILocation(line: 302, column: 13, scope: !1029, atomGroup: 26, atomRank: 1)
!1067 = distinct !{!1067, !1068, !1069}
!1068 = !DILocation(line: 302, column: 13, scope: !1029)
!1069 = !DILocation(line: 306, column: 13, scope: !1029)
!1070 = !DILocation(line: 284, column: 46, scope: !1025, atomGroup: 32, atomRank: 2)
!1071 = !DILocation(line: 284, column: 23, scope: !1025, atomGroup: 10, atomRank: 1)
!1072 = !DILocation(line: 284, column: 9, scope: !1014, atomGroup: 11, atomRank: 1)
!1073 = distinct !{!1073, !1074, !1075}
!1074 = !DILocation(line: 284, column: 9, scope: !1014)
!1075 = !DILocation(line: 307, column: 9, scope: !1014)
!1076 = !DILocation(line: 279, column: 43, scope: !1009, atomGroup: 34, atomRank: 2)
!1077 = !DILocation(line: 279, column: 21, scope: !1009)
!1078 = !DILocation(line: 279, column: 19, scope: !1009, atomGroup: 4, atomRank: 1)
!1079 = !DILocation(line: 279, column: 5, scope: !969, atomGroup: 5, atomRank: 1)
!1080 = distinct !{!1080, !1081, !1082}
!1081 = !DILocation(line: 279, column: 5, scope: !969)
!1082 = !DILocation(line: 308, column: 5, scope: !969)
!1083 = !DILocation(line: 309, column: 1, scope: !969, atomGroup: 36, atomRank: 1)
!1084 = !DISubprogram(name: "Stg_FadeRatio", scope: !44, file: !44, line: 52, type: !1085, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{!22, !22, !22}
!1087 = !DISubprogram(name: "Stg_FadeByCamDist", scope: !44, file: !44, line: 53, type: !1088, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{!22, !584, !22}
!1090 = distinct !DISubprogram(name: "StgModel_SetTexture", scope: !44, file: !44, line: 355, type: !1091, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1093, keyInstructions: true)
!1091 = !DISubroutineType(types: !1092)
!1092 = !{null, !15}
!1093 = !{!1094}
!1094 = !DILocalVariable(name: "index", arg: 1, scope: !1090, file: !44, line: 355, type: !15)
!1095 = !DILocation(line: 0, scope: !1090)
!1096 = !DILocation(line: 359, column: 9, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1090, file: !44, line: 359, column: 9)
!1098 = !DILocation(line: 359, column: 26, scope: !1097, atomGroup: 1, atomRank: 2)
!1099 = !DILocation(line: 359, column: 26, scope: !1097, atomGroup: 1, atomRank: 1)
!1100 = !DILocation(line: 360, column: 13, scope: !1101)
!1101 = distinct !DILexicalBlock(scope: !1102, file: !44, line: 360, column: 13)
!1102 = distinct !DILexicalBlock(scope: !1097, file: !44, line: 359, column: 32)
!1103 = !DILocation(line: 360, column: 24, scope: !1101)
!1104 = !DILocation(line: 360, column: 29, scope: !1101)
!1105 = !DILocation(line: 360, column: 35, scope: !1101, atomGroup: 2, atomRank: 2)
!1106 = !DILocation(line: 360, column: 41, scope: !1101, atomGroup: 2, atomRank: 1)
!1107 = !DILocation(line: 361, column: 40, scope: !1108, atomGroup: 5, atomRank: 2)
!1108 = distinct !DILexicalBlock(scope: !1101, file: !44, line: 361, column: 18)
!1109 = !DILocation(line: 361, column: 46, scope: !1108, atomGroup: 5, atomRank: 1)
!1110 = !DILocation(line: 364, column: 5, scope: !1090)
!1111 = !DILocation(line: 365, column: 23, scope: !1090)
!1112 = !DILocation(line: 365, column: 34, scope: !1090)
!1113 = !DILocation(line: 365, column: 5, scope: !1090)
!1114 = !DILocation(line: 366, column: 17, scope: !1090)
!1115 = !DILocation(line: 366, column: 28, scope: !1090)
!1116 = !DILocation(line: 366, column: 33, scope: !1090)
!1117 = !DILocation(line: 366, column: 44, scope: !1090)
!1118 = !DILocation(line: 366, column: 49, scope: !1090)
!1119 = !DILocation(line: 366, column: 5, scope: !1090)
!1120 = !DILocation(line: 367, column: 1, scope: !1090, atomGroup: 8, atomRank: 1)
!1121 = !DISubprogram(name: "BtlStage_GetId", scope: !44, file: !44, line: 46, type: !1122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1122 = !DISubroutineType(types: !1123)
!1123 = !{!15}
!1124 = !DISubprogram(name: "Dma_AddTexFlush", scope: !1125, file: !1125, line: 146, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1125 = !DIFile(filename: "include/sys/dma.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1126 = !DISubprogram(name: "TexFile_UploadOne", scope: !114, file: !114, line: 69, type: !1127, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1127 = !DISubroutineType(types: !1128)
!1128 = !{null, !595, !15, !15, !15}
!1129 = !DISubprogram(name: "Dma_AddTex0", scope: !1125, file: !1125, line: 150, type: !1130, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1130 = !DISubroutineType(types: !1131)
!1131 = !{null, !140}
!1132 = distinct !DISubprogram(name: "StgModel_DrawDebris", scope: !44, file: !44, line: 370, type: !1133, scopeLine: 370, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1135, keyInstructions: true)
!1133 = !DISubroutineType(types: !1134)
!1134 = !{!15, !15, !168}
!1135 = !{!1136, !1137, !1138, !1145, !1146, !1147, !1148, !1149, !1150}
!1136 = !DILocalVariable(name: "drawn", arg: 1, scope: !1132, file: !44, line: 370, type: !15)
!1137 = !DILocalVariable(name: "vis", arg: 2, scope: !1132, file: !44, line: 370, type: !168)
!1138 = !DILocalVariable(name: "mdl", scope: !1132, file: !44, line: 371, type: !1139)
!1139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1140, size: 32)
!1140 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgMModel", file: !55, line: 64, baseType: !1141)
!1141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgMModel", file: !55, line: 62, size: 448, elements: !1142)
!1142 = !{!1143}
!1143 = !DIDerivedType(tag: DW_TAG_member, name: "grp", scope: !1141, file: !55, line: 63, baseType: !1144, size: 448)
!1144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !175, size: 448, elements: !225)
!1145 = !DILocalVariable(name: "mats", scope: !1132, file: !44, line: 372, type: !181)
!1146 = !DILocalVariable(name: "mat", scope: !1132, file: !44, line: 373, type: !181)
!1147 = !DILocalVariable(name: "mesh", scope: !1132, file: !44, line: 374, type: !188)
!1148 = !DILocalVariable(name: "i", scope: !1132, file: !44, line: 375, type: !15)
!1149 = !DILocalVariable(name: "j", scope: !1132, file: !44, line: 376, type: !15)
!1150 = !DILocalVariable(name: "chain", scope: !1132, file: !44, line: 377, type: !38)
!1151 = distinct !DIAssignID()
!1152 = distinct !DIAssignID()
!1153 = distinct !DIAssignID()
!1154 = !DILocation(line: 0, scope: !1132)
!1155 = !DILocation(line: 371, column: 38, scope: !1132)
!1156 = !DILocation(line: 371, column: 49, scope: !1132)
!1157 = !DILocation(line: 371, column: 49, scope: !1132, atomGroup: 1, atomRank: 2)
!1158 = !DILocation(line: 379, column: 21, scope: !1159)
!1159 = distinct !DILexicalBlock(scope: !1132, file: !44, line: 379, column: 9)
!1160 = !DILocation(line: 379, column: 27, scope: !1159, atomGroup: 2, atomRank: 2)
!1161 = !DILocation(line: 379, column: 27, scope: !1159, atomGroup: 2, atomRank: 1)
!1162 = !DILocation(line: 380, column: 9, scope: !1163)
!1163 = distinct !DILexicalBlock(scope: !1159, file: !44, line: 379, column: 33)
!1164 = !DILocalVariable(name: "pkt", scope: !1165, file: !44, line: 659, type: !349)
!1165 = distinct !DISubprogram(name: "StgModel_SetDrawEnv", scope: !44, file: !44, line: 658, type: !251, scopeLine: 658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1166, keyInstructions: true)
!1166 = !{!1164}
!1167 = !DILocation(line: 0, scope: !1165, inlinedAt: !1168)
!1168 = distinct !DILocation(line: 381, column: 9, scope: !1163)
!1169 = !DILocation(line: 659, column: 5, scope: !1165, inlinedAt: !1168)
!1170 = !DILocation(line: 659, column: 19, scope: !1165, inlinedAt: !1168, atomGroup: 1, atomRank: 1)
!1171 = distinct !DIAssignID()
!1172 = !DILocation(line: 659, column: 19, scope: !1165, inlinedAt: !1168)
!1173 = distinct !DIAssignID()
!1174 = distinct !DIAssignID()
!1175 = distinct !DIAssignID()
!1176 = distinct !DIAssignID()
!1177 = distinct !DIAssignID()
!1178 = distinct !DIAssignID()
!1179 = distinct !DIAssignID()
!1180 = !DILocation(line: 662, column: 16, scope: !1165, inlinedAt: !1168)
!1181 = !DILocation(line: 662, column: 22, scope: !1165, inlinedAt: !1168)
!1182 = !DILocation(line: 662, column: 9, scope: !1165, inlinedAt: !1168)
!1183 = !DILocation(line: 662, column: 9, scope: !1165, inlinedAt: !1168, atomGroup: 1, atomRank: 2)
!1184 = distinct !DIAssignID()
!1185 = distinct !DIAssignID()
!1186 = distinct !DIAssignID()
!1187 = distinct !DIAssignID()
!1188 = distinct !DIAssignID()
!1189 = distinct !DIAssignID()
!1190 = distinct !DIAssignID()
!1191 = distinct !DIAssignID()
!1192 = distinct !DIAssignID()
!1193 = distinct !DIAssignID()
!1194 = distinct !DIAssignID()
!1195 = distinct !DIAssignID()
!1196 = distinct !DIAssignID()
!1197 = distinct !DIAssignID()
!1198 = distinct !DIAssignID()
!1199 = distinct !DIAssignID()
!1200 = distinct !DIAssignID()
!1201 = distinct !DIAssignID()
!1202 = distinct !DIAssignID()
!1203 = distinct !DIAssignID()
!1204 = distinct !DIAssignID()
!1205 = distinct !DIAssignID()
!1206 = distinct !DIAssignID()
!1207 = distinct !DIAssignID()
!1208 = distinct !DIAssignID()
!1209 = distinct !DIAssignID()
!1210 = distinct !DIAssignID()
!1211 = distinct !DIAssignID()
!1212 = distinct !DIAssignID()
!1213 = distinct !DIAssignID()
!1214 = distinct !DIAssignID()
!1215 = distinct !DIAssignID()
!1216 = !DILocation(line: 672, column: 5, scope: !1165, inlinedAt: !1168)
!1217 = !DILocation(line: 673, column: 1, scope: !1165, inlinedAt: !1168)
!1218 = !DILocalVariable(name: "pkt", scope: !1219, file: !44, line: 701, type: !1221)
!1219 = distinct !DISubprogram(name: "StgModel_SetTestDebris", scope: !44, file: !44, line: 700, type: !251, scopeLine: 700, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1220, keyInstructions: true)
!1220 = !{!1218}
!1221 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 384, elements: !290)
!1222 = !DILocation(line: 0, scope: !1219, inlinedAt: !1223)
!1223 = distinct !DILocation(line: 382, column: 9, scope: !1163)
!1224 = !DILocation(line: 701, column: 5, scope: !1219, inlinedAt: !1223)
!1225 = !DILocation(line: 701, column: 9, scope: !1219, inlinedAt: !1223, atomGroup: 1, atomRank: 1)
!1226 = distinct !DIAssignID()
!1227 = !DILocation(line: 707, column: 5, scope: !1219, inlinedAt: !1223)
!1228 = !DILocation(line: 708, column: 1, scope: !1219, inlinedAt: !1223)
!1229 = !DILocation(line: 383, column: 28, scope: !1163)
!1230 = !DILocation(line: 383, column: 28, scope: !1163, atomGroup: 3, atomRank: 2)
!1231 = !DILocation(line: 385, column: 37, scope: !1232)
!1232 = distinct !DILexicalBlock(scope: !1163, file: !44, line: 385, column: 9)
!1233 = !DILocation(line: 385, column: 23, scope: !1232, atomGroup: 303, atomRank: 1)
!1234 = !DILocation(line: 385, column: 9, scope: !1163, atomGroup: 304, atomRank: 1)
!1235 = !DILocation(line: 387, column: 20, scope: !1236)
!1236 = distinct !DILexicalBlock(scope: !1232, file: !44, line: 385, column: 49)
!1237 = !DILocation(line: 387, column: 28, scope: !1236)
!1238 = !DILocation(line: 387, column: 28, scope: !1236, atomGroup: 9, atomRank: 2)
!1239 = !DILocation(line: 388, column: 37, scope: !1240)
!1240 = distinct !DILexicalBlock(scope: !1236, file: !44, line: 388, column: 13)
!1241 = !DILocation(line: 388, column: 27, scope: !1240, atomGroup: 301, atomRank: 1)
!1242 = !DILocation(line: 388, column: 13, scope: !1236, atomGroup: 302, atomRank: 1)
!1243 = !DILocation(line: 389, column: 25, scope: !1244)
!1244 = distinct !DILexicalBlock(scope: !1245, file: !44, line: 389, column: 21)
!1245 = distinct !DILexicalBlock(scope: !1240, file: !44, line: 388, column: 49)
!1246 = !DILocation(line: 389, column: 33, scope: !1244)
!1247 = !DILocation(line: 389, column: 21, scope: !1244)
!1248 = !DILocation(line: 389, column: 41, scope: !1244, atomGroup: 13, atomRank: 2)
!1249 = !DILocation(line: 389, column: 41, scope: !1244, atomGroup: 13, atomRank: 1)
!1250 = !DILocation(line: 390, column: 31, scope: !1251, atomGroup: 14, atomRank: 2)
!1251 = distinct !DILexicalBlock(scope: !1252, file: !44, line: 390, column: 25)
!1252 = distinct !DILexicalBlock(scope: !1244, file: !44, line: 389, column: 47)
!1253 = !DILocation(line: 390, column: 31, scope: !1251, atomGroup: 14, atomRank: 1)
!1254 = !DILocation(line: 391, column: 53, scope: !1255)
!1255 = distinct !DILexicalBlock(scope: !1251, file: !44, line: 390, column: 37)
!1256 = !DILocation(line: 391, column: 45, scope: !1255)
!1257 = !DILocation(line: 0, scope: !1090, inlinedAt: !1258)
!1258 = distinct !DILocation(line: 391, column: 25, scope: !1255)
!1259 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !1258)
!1260 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !1258, atomGroup: 1, atomRank: 2)
!1261 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !1258, atomGroup: 1, atomRank: 1)
!1262 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !1258)
!1263 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !1258)
!1264 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !1258)
!1265 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !1258, atomGroup: 2, atomRank: 2)
!1266 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !1258, atomGroup: 2, atomRank: 1)
!1267 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !1258, atomGroup: 5, atomRank: 2)
!1268 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !1258, atomGroup: 5, atomRank: 1)
!1269 = !DILocation(line: 364, column: 5, scope: !1090, inlinedAt: !1258)
!1270 = !DILocation(line: 365, column: 23, scope: !1090, inlinedAt: !1258)
!1271 = !DILocation(line: 365, column: 34, scope: !1090, inlinedAt: !1258)
!1272 = !DILocation(line: 365, column: 5, scope: !1090, inlinedAt: !1258)
!1273 = !DILocation(line: 366, column: 17, scope: !1090, inlinedAt: !1258)
!1274 = !DILocation(line: 366, column: 28, scope: !1090, inlinedAt: !1258)
!1275 = !DILocation(line: 366, column: 33, scope: !1090, inlinedAt: !1258)
!1276 = !DILocation(line: 366, column: 44, scope: !1090, inlinedAt: !1258)
!1277 = !DILocation(line: 366, column: 49, scope: !1090, inlinedAt: !1258)
!1278 = !DILocation(line: 366, column: 5, scope: !1090, inlinedAt: !1258)
!1279 = !DILocation(line: 392, column: 21, scope: !1255)
!1280 = !DILocation(line: 393, column: 37, scope: !1252)
!1281 = !DILocation(line: 393, column: 37, scope: !1252, atomGroup: 15, atomRank: 2)
!1282 = !DILocation(line: 394, column: 44, scope: !1252)
!1283 = !DILocation(line: 394, column: 36, scope: !1252)
!1284 = !DILocation(line: 394, column: 21, scope: !1252)
!1285 = !DILocation(line: 395, column: 58, scope: !1252)
!1286 = !DILocation(line: 395, column: 45, scope: !1252)
!1287 = !DILocation(line: 395, column: 21, scope: !1252)
!1288 = !DILocation(line: 396, column: 17, scope: !1252)
!1289 = !DILocation(line: 0, scope: !1236)
!1290 = !DILocation(line: 388, column: 45, scope: !1240, atomGroup: 16, atomRank: 2)
!1291 = !DILocation(line: 388, column: 29, scope: !1240)
!1292 = !DILocation(line: 388, column: 27, scope: !1240, atomGroup: 11, atomRank: 1)
!1293 = !DILocation(line: 388, column: 13, scope: !1236, atomGroup: 12, atomRank: 1)
!1294 = distinct !{!1294, !1295, !1296}
!1295 = !DILocation(line: 388, column: 13, scope: !1236)
!1296 = !DILocation(line: 397, column: 13, scope: !1236)
!1297 = !DILocation(line: 385, column: 45, scope: !1232, atomGroup: 18, atomRank: 2)
!1298 = !DILocation(line: 385, column: 25, scope: !1232)
!1299 = !DILocation(line: 385, column: 23, scope: !1232, atomGroup: 6, atomRank: 1)
!1300 = !DILocation(line: 385, column: 9, scope: !1163, atomGroup: 7, atomRank: 1)
!1301 = distinct !{!1301, !1302, !1303}
!1302 = !DILocation(line: 385, column: 9, scope: !1163)
!1303 = !DILocation(line: 398, column: 9, scope: !1163)
!1304 = !DILocalVariable(name: "pkt", scope: !1305, file: !44, line: 712, type: !1221)
!1305 = distinct !DISubprogram(name: "StgModel_SetTestDefault", scope: !44, file: !44, line: 711, type: !251, scopeLine: 711, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1306, keyInstructions: true)
!1306 = !{!1304}
!1307 = !DILocation(line: 0, scope: !1305, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 399, column: 9, scope: !1163)
!1309 = !DILocation(line: 712, column: 5, scope: !1305, inlinedAt: !1308)
!1310 = !DILocation(line: 712, column: 9, scope: !1305, inlinedAt: !1308, atomGroup: 1, atomRank: 1)
!1311 = distinct !DIAssignID()
!1312 = !DILocation(line: 718, column: 5, scope: !1305, inlinedAt: !1308)
!1313 = !DILocation(line: 719, column: 1, scope: !1305, inlinedAt: !1308)
!1314 = !DILocation(line: 400, column: 5, scope: !1163)
!1315 = !DILocation(line: 401, column: 5, scope: !1132, atomGroup: 21, atomRank: 1)
!1316 = !DISubprogram(name: "Vu1Pkt_LoadProg7", scope: !11, file: !11, line: 70, type: !508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1317 = distinct !DIAssignID()
!1318 = !DILocation(line: 0, scope: !1165)
!1319 = !DILocation(line: 659, column: 5, scope: !1165)
!1320 = !DILocation(line: 659, column: 19, scope: !1165, atomGroup: 1, atomRank: 1)
!1321 = distinct !DIAssignID()
!1322 = !DILocation(line: 659, column: 19, scope: !1165)
!1323 = distinct !DIAssignID()
!1324 = distinct !DIAssignID()
!1325 = distinct !DIAssignID()
!1326 = distinct !DIAssignID()
!1327 = distinct !DIAssignID()
!1328 = distinct !DIAssignID()
!1329 = distinct !DIAssignID()
!1330 = !DILocation(line: 662, column: 16, scope: !1165)
!1331 = !DILocation(line: 662, column: 22, scope: !1165)
!1332 = !DILocation(line: 662, column: 9, scope: !1165)
!1333 = !DILocation(line: 662, column: 9, scope: !1165, atomGroup: 1, atomRank: 2)
!1334 = distinct !DIAssignID()
!1335 = distinct !DIAssignID()
!1336 = distinct !DIAssignID()
!1337 = distinct !DIAssignID()
!1338 = distinct !DIAssignID()
!1339 = distinct !DIAssignID()
!1340 = distinct !DIAssignID()
!1341 = distinct !DIAssignID()
!1342 = distinct !DIAssignID()
!1343 = distinct !DIAssignID()
!1344 = distinct !DIAssignID()
!1345 = distinct !DIAssignID()
!1346 = distinct !DIAssignID()
!1347 = distinct !DIAssignID()
!1348 = distinct !DIAssignID()
!1349 = distinct !DIAssignID()
!1350 = distinct !DIAssignID()
!1351 = distinct !DIAssignID()
!1352 = distinct !DIAssignID()
!1353 = distinct !DIAssignID()
!1354 = distinct !DIAssignID()
!1355 = distinct !DIAssignID()
!1356 = distinct !DIAssignID()
!1357 = distinct !DIAssignID()
!1358 = distinct !DIAssignID()
!1359 = distinct !DIAssignID()
!1360 = distinct !DIAssignID()
!1361 = distinct !DIAssignID()
!1362 = distinct !DIAssignID()
!1363 = distinct !DIAssignID()
!1364 = distinct !DIAssignID()
!1365 = distinct !DIAssignID()
!1366 = !DILocation(line: 672, column: 5, scope: !1165)
!1367 = !DILocation(line: 673, column: 1, scope: !1165)
!1368 = !DILocation(line: 673, column: 1, scope: !1165, atomGroup: 2, atomRank: 1)
!1369 = distinct !DIAssignID()
!1370 = !DILocation(line: 0, scope: !1219)
!1371 = !DILocation(line: 701, column: 5, scope: !1219)
!1372 = !DILocation(line: 701, column: 9, scope: !1219, atomGroup: 1, atomRank: 1)
!1373 = distinct !DIAssignID()
!1374 = !DILocation(line: 707, column: 5, scope: !1219)
!1375 = !DILocation(line: 708, column: 1, scope: !1219)
!1376 = !DILocation(line: 708, column: 1, scope: !1219, atomGroup: 2, atomRank: 1)
!1377 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !44, file: !44, line: 61, type: !512, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1378 = !DISubprogram(name: "Vu1Pkt_CallProg7", scope: !11, file: !11, line: 69, type: !1379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1379 = !DISubroutineType(types: !1380)
!1380 = !{!510, !38, !22}
!1381 = distinct !DIAssignID()
!1382 = !DILocation(line: 0, scope: !1305)
!1383 = !DILocation(line: 712, column: 5, scope: !1305)
!1384 = !DILocation(line: 712, column: 9, scope: !1305, atomGroup: 1, atomRank: 1)
!1385 = distinct !DIAssignID()
!1386 = !DILocation(line: 718, column: 5, scope: !1305)
!1387 = !DILocation(line: 719, column: 1, scope: !1305)
!1388 = !DILocation(line: 719, column: 1, scope: !1305, atomGroup: 2, atomRank: 1)
!1389 = distinct !DISubprogram(name: "StgModel_Draw", scope: !44, file: !44, line: 426, type: !512, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1390, keyInstructions: true)
!1390 = !{!1391, !1392, !1393, !1394, !1395, !1396, !1397, !1398, !1399, !1400, !1401, !1402, !1403, !1404, !1405, !1412, !1413, !1414, !1416, !1418, !1419, !1422, !1423, !1424, !1425, !1426, !1429, !1430, !1431, !1436, !1440, !1443, !1446}
!1391 = !DILocalVariable(name: "view", arg: 1, scope: !1389, file: !44, line: 426, type: !514)
!1392 = !DILocalVariable(name: "vis", scope: !1389, file: !44, line: 427, type: !5)
!1393 = !DILocalVariable(name: "prog", scope: !1389, file: !44, line: 428, type: !15)
!1394 = !DILocalVariable(name: "blend", scope: !1389, file: !44, line: 429, type: !15)
!1395 = !DILocalVariable(name: "mtx", scope: !1389, file: !44, line: 430, type: !142)
!1396 = !DILocalVariable(name: "mdl", scope: !1389, file: !44, line: 431, type: !1139)
!1397 = !DILocalVariable(name: "mats", scope: !1389, file: !44, line: 432, type: !181)
!1398 = !DILocalVariable(name: "mesh", scope: !1389, file: !44, line: 433, type: !188)
!1399 = !DILocalVariable(name: "anim", scope: !1389, file: !44, line: 434, type: !201)
!1400 = !DILocalVariable(name: "frames", scope: !1389, file: !44, line: 435, type: !208)
!1401 = !DILocalVariable(name: "i", scope: !1389, file: !44, line: 436, type: !15)
!1402 = !DILocalVariable(name: "j", scope: !1389, file: !44, line: 437, type: !15)
!1403 = !DILocalVariable(name: "k", scope: !1389, file: !44, line: 438, type: !15)
!1404 = !DILocalVariable(name: "chain", scope: !1389, file: !44, line: 439, type: !38)
!1405 = !DILocalVariable(name: "pod", scope: !1389, file: !44, line: 441, type: !1406)
!1406 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !257, line: 27, baseType: !1407)
!1407 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !257, line: 25, size: 512, elements: !1408)
!1408 = !{!1409}
!1409 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1407, file: !257, line: 26, baseType: !1410, size: 512)
!1410 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 512, elements: !1411)
!1411 = !{!25, !25}
!1412 = !DILocalVariable(name: "door", scope: !1389, file: !44, line: 441, type: !1406)
!1413 = !DILocalVariable(name: "podStart", scope: !1389, file: !44, line: 442, type: !16)
!1414 = !DILocalVariable(name: "level", scope: !1415, file: !44, line: 456, type: !23)
!1415 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 456, column: 5)
!1416 = !DILocalVariable(name: "native", scope: !1417, file: !44, line: 457, type: !23)
!1417 = distinct !DILexicalBlock(scope: !1415, file: !44, line: 457, column: 6)
!1418 = !DILocalVariable(name: "has", scope: !1417, file: !44, line: 457, type: !16)
!1419 = !DILocalVariable(name: "__r2l1", scope: !1420, file: !44, line: 457, type: !1421)
!1420 = distinct !DILexicalBlock(scope: !1417, file: !44, line: 457, column: 115)
!1421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!1422 = !DILocalVariable(name: "__r2l2", scope: !1420, file: !44, line: 457, type: !23)
!1423 = !DILocalVariable(name: "__r2l3", scope: !1420, file: !44, line: 457, type: !23)
!1424 = !DILocalVariable(name: "__r2l4", scope: !1420, file: !44, line: 457, type: !16)
!1425 = !DILocalVariable(name: "__r2l5", scope: !1420, file: !44, line: 457, type: !15)
!1426 = !DILocalVariable(name: "g", scope: !1427, file: !44, line: 459, type: !16)
!1427 = distinct !DILexicalBlock(scope: !1428, file: !44, line: 459, column: 23)
!1428 = distinct !DILexicalBlock(scope: !1415, file: !44, line: 459, column: 9)
!1429 = !DILocalVariable(name: "m", scope: !1427, file: !44, line: 459, type: !16)
!1430 = !DILocalVariable(name: "j", scope: !1427, file: !44, line: 459, type: !16)
!1431 = !DILocalVariable(name: "material", scope: !1432, file: !44, line: 463, type: !181)
!1432 = distinct !DILexicalBlock(scope: !1433, file: !44, line: 462, column: 45)
!1433 = distinct !DILexicalBlock(scope: !1434, file: !44, line: 462, column: 11)
!1434 = distinct !DILexicalBlock(scope: !1435, file: !44, line: 461, column: 26)
!1435 = distinct !DILexicalBlock(scope: !1427, file: !44, line: 461, column: 7)
!1436 = !DILocalVariable(name: "current", scope: !1437, file: !44, line: 584, type: !1439)
!1437 = distinct !DILexicalBlock(scope: !1438, file: !44, line: 583, column: 20)
!1438 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 583, column: 8)
!1439 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1406, size: 32)
!1440 = !DILocalVariable(name: "set", scope: !1441, file: !44, line: 587, type: !16)
!1441 = distinct !DILexicalBlock(scope: !1442, file: !44, line: 586, column: 41)
!1442 = distinct !DILexicalBlock(scope: !1437, file: !44, line: 586, column: 9)
!1443 = !DILocalVariable(name: "offset", scope: !1444, file: !44, line: 590, type: !16)
!1444 = distinct !DILexicalBlock(scope: !1445, file: !44, line: 589, column: 41)
!1445 = distinct !DILexicalBlock(scope: !1441, file: !44, line: 589, column: 13)
!1446 = !DILocalVariable(name: "part", scope: !1444, file: !44, line: 591, type: !1439)
!1447 = distinct !DIAssignID()
!1448 = distinct !DIAssignID()
!1449 = distinct !DIAssignID()
!1450 = distinct !DIAssignID()
!1451 = distinct !DIAssignID()
!1452 = distinct !DIAssignID()
!1453 = distinct !DIAssignID()
!1454 = !DILocation(line: 0, scope: !1389)
!1455 = distinct !DIAssignID()
!1456 = distinct !DIAssignID()
!1457 = !DILocation(line: 0, scope: !1417)
!1458 = !DILocation(line: 441, column: 5, scope: !1389)
!1459 = !DILocation(line: 446, column: 9, scope: !1460)
!1460 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 446, column: 9)
!1461 = !DILocation(line: 446, column: 27, scope: !1460)
!1462 = !DILocation(line: 446, column: 33, scope: !1460)
!1463 = !DILocation(line: 446, column: 33, scope: !1460, atomGroup: 4, atomRank: 2)
!1464 = !DILocation(line: 446, column: 33, scope: !1460, atomGroup: 4, atomRank: 1)
!1465 = !DILocation(line: 449, column: 9, scope: !1466)
!1466 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 449, column: 9)
!1467 = !DILocation(line: 449, column: 20, scope: !1466)
!1468 = !DILocation(line: 449, column: 26, scope: !1466)
!1469 = !DILocation(line: 449, column: 26, scope: !1466, atomGroup: 6, atomRank: 2)
!1470 = !DILocation(line: 449, column: 26, scope: !1466, atomGroup: 6, atomRank: 1)
!1471 = !DILocation(line: 452, column: 22, scope: !1389)
!1472 = !DILocation(line: 452, column: 22, scope: !1389, atomGroup: 8, atomRank: 2)
!1473 = !DILocation(line: 453, column: 22, scope: !1389)
!1474 = !DILocation(line: 453, column: 22, scope: !1389, atomGroup: 9, atomRank: 2)
!1475 = !DILocation(line: 333, column: 47, scope: !1476, inlinedAt: !1479)
!1476 = distinct !DISubprogram(name: "td_visibility_prepare", scope: !44, file: !44, line: 333, type: !251, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1477, keyInstructions: true)
!1477 = !{!1478}
!1478 = !DILocalVariable(name: "i", scope: !1476, file: !44, line: 333, type: !16)
!1479 = distinct !DILocation(line: 455, column: 5, scope: !1389)
!1480 = !DILocation(line: 333, column: 87, scope: !1476, inlinedAt: !1479)
!1481 = !DILocation(line: 333, column: 133, scope: !1482, inlinedAt: !1479)
!1482 = distinct !DILexicalBlock(scope: !1476, file: !44, line: 333, column: 132)
!1483 = !DILocation(line: 333, column: 133, scope: !1482, inlinedAt: !1479, atomGroup: 1, atomRank: 2)
!1484 = !DILocation(line: 333, column: 132, scope: !1482, inlinedAt: !1479, atomGroup: 1, atomRank: 1)
!1485 = !DILocation(line: 334, column: 17, scope: !1476, inlinedAt: !1479)
!1486 = !DILocation(line: 334, column: 28, scope: !1476, inlinedAt: !1479)
!1487 = !DILocation(line: 334, column: 2, scope: !1476, inlinedAt: !1479)
!1488 = !DILocation(line: 334, column: 39, scope: !1489, inlinedAt: !1479)
!1489 = distinct !DILexicalBlock(scope: !1476, file: !44, line: 334, column: 39)
!1490 = !DILocation(line: 334, column: 50, scope: !1489, inlinedAt: !1479)
!1491 = !DILocation(line: 334, column: 39, scope: !1489, inlinedAt: !1479, atomGroup: 3, atomRank: 2)
!1492 = !DILocation(line: 334, column: 39, scope: !1489, inlinedAt: !1479, atomGroup: 3, atomRank: 1)
!1493 = !DILocation(line: 0, scope: !1476, inlinedAt: !1479)
!1494 = !DILocation(line: 334, column: 86, scope: !1495, inlinedAt: !1479)
!1495 = distinct !DILexicalBlock(scope: !1489, file: !44, line: 334, column: 57)
!1496 = !DILocation(line: 334, column: 66, scope: !1495, inlinedAt: !1479, atomGroup: 424, atomRank: 1)
!1497 = !DILocation(line: 334, column: 57, scope: !1489, inlinedAt: !1479, atomGroup: 425, atomRank: 1)
!1498 = !DILocation(line: 334, column: 130, scope: !1495, inlinedAt: !1479)
!1499 = !DILocation(line: 334, column: 135, scope: !1495, inlinedAt: !1479)
!1500 = !DILocation(line: 334, column: 111, scope: !1495, inlinedAt: !1479)
!1501 = !DILocation(line: 334, column: 96, scope: !1495, inlinedAt: !1479)
!1502 = !DILocation(line: 334, column: 93, scope: !1495, inlinedAt: !1479, atomGroup: 7, atomRank: 2)
!1503 = !DILocation(line: 334, column: 67, scope: !1495, inlinedAt: !1479)
!1504 = !DILocation(line: 334, column: 78, scope: !1495, inlinedAt: !1479)
!1505 = !DILocation(line: 334, column: 66, scope: !1495, inlinedAt: !1479, atomGroup: 5, atomRank: 1)
!1506 = !DILocation(line: 334, column: 57, scope: !1489, inlinedAt: !1479, atomGroup: 6, atomRank: 1)
!1507 = distinct !{!1507, !1508, !1509}
!1508 = !DILocation(line: 334, column: 57, scope: !1489, inlinedAt: !1479)
!1509 = !DILocation(line: 334, column: 137, scope: !1489, inlinedAt: !1479)
!1510 = !DILocation(line: 457, column: 45, scope: !1417)
!1511 = !DILocation(line: 457, column: 51, scope: !1417, atomGroup: 10, atomRank: 1)
!1512 = distinct !DIAssignID()
!1513 = !DILocation(line: 457, column: 68, scope: !1417, atomGroup: 11, atomRank: 2)
!1514 = !DILocation(line: 0, scope: !1420)
!1515 = !DILocation(line: 457, column: 170, scope: !1420, atomGroup: 14, atomRank: 2)
!1516 = !DILocation(line: 457, column: 215, scope: !1420, atomGroup: 15, atomRank: 2)
!1517 = !DILocation(line: 457, column: 274, scope: !1420, atomGroup: 17, atomRank: 2)
!1518 = !DILocalVariable(name: "stage", arg: 1, scope: !1519, file: !1520, line: 7, type: !16)
!1519 = distinct !DISubprogram(name: "ENV_Liquid", scope: !1520, file: !1520, line: 7, type: !1521, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1523, keyInstructions: true)
!1520 = !DIFile(filename: "port/include/mod_environment_rules.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1521 = !DISubroutineType(types: !1522)
!1522 = !{!16, !16, !16, !23, !23, !1421}
!1523 = !{!1518, !1524, !1525, !1526, !1527}
!1524 = !DILocalVariable(name: "has", arg: 2, scope: !1519, file: !1520, line: 7, type: !16)
!1525 = !DILocalVariable(name: "native", arg: 3, scope: !1519, file: !1520, line: 7, type: !23)
!1526 = !DILocalVariable(name: "radius", arg: 4, scope: !1519, file: !1520, line: 7, type: !23)
!1527 = !DILocalVariable(name: "out", arg: 5, scope: !1519, file: !1520, line: 7, type: !1421)
!1528 = !DILocation(line: 0, scope: !1519, inlinedAt: !1529)
!1529 = distinct !DILocation(line: 457, column: 293, scope: !1420)
!1530 = !DILocation(line: 8, column: 10, scope: !1531, inlinedAt: !1529, atomGroup: 1, atomRank: 2)
!1531 = distinct !DILexicalBlock(scope: !1519, file: !1520, line: 8, column: 5)
!1532 = !DILocation(line: 8, column: 10, scope: !1531, inlinedAt: !1529, atomGroup: 1, atomRank: 1)
!1533 = !DILocation(line: 10, column: 12, scope: !1534, inlinedAt: !1529, atomGroup: 3, atomRank: 2)
!1534 = distinct !DILexicalBlock(scope: !1535, file: !1520, line: 10, column: 6)
!1535 = distinct !DILexicalBlock(scope: !1531, file: !1520, line: 8, column: 14)
!1536 = !DILocation(line: 10, column: 12, scope: !1534, inlinedAt: !1529, atomGroup: 3, atomRank: 1)
!1537 = !DILocation(line: 11, column: 12, scope: !1538, inlinedAt: !1529, atomGroup: 5, atomRank: 2)
!1538 = distinct !DILexicalBlock(scope: !1535, file: !1520, line: 11, column: 6)
!1539 = !DILocation(line: 11, column: 12, scope: !1538, inlinedAt: !1529, atomGroup: 5, atomRank: 1)
!1540 = !DILocation(line: 12, column: 3, scope: !1535, inlinedAt: !1529, atomGroup: 7, atomRank: 1)
!1541 = !DILocation(line: 14, column: 6, scope: !1542, inlinedAt: !1529, atomGroup: 8, atomRank: 2)
!1542 = distinct !DILexicalBlock(scope: !1519, file: !1520, line: 14, column: 5)
!1543 = !DILocation(line: 14, column: 5, scope: !1542, inlinedAt: !1529, atomGroup: 8, atomRank: 1)
!1544 = !DILocation(line: 0, scope: !1415)
!1545 = !DILocation(line: 457, column: 537, scope: !1417)
!1546 = !DILocation(line: 457, column: 693, scope: !1417)
!1547 = !DILocation(line: 457, column: 703, scope: !1417, atomGroup: 19, atomRank: 2)
!1548 = !DILocation(line: 457, column: 708, scope: !1417, atomGroup: 19, atomRank: 1)
!1549 = !DILocation(line: 457, column: 710, scope: !1417)
!1550 = !DILocation(line: 457, column: 727, scope: !1417)
!1551 = !DILocation(line: 457, column: 708, scope: !1417, atomGroup: 12, atomRank: 2)
!1552 = !DILocation(line: 457, column: 113, scope: !1417, atomGroup: 12, atomRank: 1)
!1553 = !DILocation(line: 457, column: 741, scope: !1415)
!1554 = !DILocation(line: 458, column: 27, scope: !1415)
!1555 = !DILocation(line: 458, column: 44, scope: !1415, atomGroup: 21, atomRank: 2)
!1556 = !DILocation(line: 458, column: 27, scope: !1415, atomGroup: 21, atomRank: 1)
!1557 = !DILocation(line: 458, column: 52, scope: !1415)
!1558 = !DILocation(line: 458, column: 27, scope: !1415, atomGroup: 20, atomRank: 2)
!1559 = !DILocation(line: 458, column: 25, scope: !1415, atomGroup: 20, atomRank: 1)
!1560 = !DILocation(line: 459, column: 9, scope: !1428)
!1561 = !DILocation(line: 459, column: 9, scope: !1428, atomGroup: 22, atomRank: 2)
!1562 = !DILocation(line: 459, column: 9, scope: !1428, atomGroup: 22, atomRank: 1)
!1563 = !DILocation(line: 459, column: 71, scope: !1427)
!1564 = !DILocation(line: 459, column: 60, scope: !1427)
!1565 = !DILocation(line: 459, column: 86, scope: !1427)
!1566 = !DILocation(line: 459, column: 58, scope: !1427)
!1567 = !DILocation(line: 459, column: 34, scope: !1427)
!1568 = !DILocation(line: 0, scope: !1427)
!1569 = !DILocation(line: 461, column: 7, scope: !1427, atomGroup: 432, atomRank: 1)
!1570 = !DILocation(line: 462, column: 34, scope: !1433)
!1571 = !DILocation(line: 462, column: 21, scope: !1433, atomGroup: 429, atomRank: 1)
!1572 = !DILocation(line: 462, column: 11, scope: !1434, atomGroup: 430, atomRank: 1)
!1573 = !DILocation(line: 463, column: 64, scope: !1432)
!1574 = !DILocation(line: 463, column: 52, scope: !1432, atomGroup: 29, atomRank: 2)
!1575 = !DILocation(line: 0, scope: !1432)
!1576 = !DILocation(line: 464, column: 29, scope: !1577)
!1577 = distinct !DILexicalBlock(scope: !1432, file: !44, line: 464, column: 19)
!1578 = !DILocation(line: 464, column: 19, scope: !1577, atomGroup: 30, atomRank: 2)
!1579 = !DILocation(line: 464, column: 34, scope: !1577, atomGroup: 30, atomRank: 1)
!1580 = !DILocation(line: 464, column: 52, scope: !1577)
!1581 = !DILocation(line: 464, column: 38, scope: !1577, atomGroup: 31, atomRank: 2)
!1582 = !DILocation(line: 464, column: 58, scope: !1577, atomGroup: 31, atomRank: 1)
!1583 = !DILocation(line: 464, column: 91, scope: !1577)
!1584 = !DILocation(line: 464, column: 81, scope: !1577)
!1585 = !DILocalVariable(name: "group", arg: 1, scope: !1586, file: !44, line: 317, type: !16)
!1586 = distinct !DISubprogram(name: "td_lava_material", scope: !44, file: !44, line: 317, type: !1587, scopeLine: 317, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1589, keyInstructions: true)
!1587 = !DISubroutineType(types: !1588)
!1588 = !{!16, !16, !39}
!1589 = !{!1585, !1590}
!1590 = !DILocalVariable(name: "texture", arg: 2, scope: !1586, file: !44, line: 317, type: !39)
!1591 = !DILocation(line: 0, scope: !1586, inlinedAt: !1592)
!1592 = distinct !DILocation(line: 464, column: 61, scope: !1577)
!1593 = !DILocation(line: 318, column: 23, scope: !1586, inlinedAt: !1592, atomGroup: 2, atomRank: 1)
!1594 = !DILocation(line: 464, column: 61, scope: !1577, atomGroup: 32, atomRank: 2)
!1595 = !DILocation(line: 464, column: 34, scope: !1577, atomGroup: 32, atomRank: 1)
!1596 = !DILocation(line: 465, column: 40, scope: !1597)
!1597 = distinct !DILexicalBlock(scope: !1598, file: !44, line: 465, column: 19)
!1598 = distinct !DILexicalBlock(scope: !1577, file: !44, line: 464, column: 98)
!1599 = !DILocation(line: 465, column: 29, scope: !1597, atomGroup: 427, atomRank: 1)
!1600 = !DILocation(line: 465, column: 19, scope: !1598, atomGroup: 428, atomRank: 1)
!1601 = !DILocation(line: 465, column: 65, scope: !1597)
!1602 = !DILocation(line: 465, column: 55, scope: !1597)
!1603 = !DILocation(line: 465, column: 75, scope: !1597)
!1604 = !DILocation(line: 465, column: 51, scope: !1597)
!1605 = !DILocation(line: 465, column: 82, scope: !1597, atomGroup: 36, atomRank: 1)
!1606 = !DILocation(line: 465, column: 47, scope: !1597, atomGroup: 37, atomRank: 2)
!1607 = !DILocation(line: 465, column: 30, scope: !1597)
!1608 = !DILocation(line: 465, column: 29, scope: !1597, atomGroup: 34, atomRank: 1)
!1609 = !DILocation(line: 465, column: 19, scope: !1598, atomGroup: 35, atomRank: 1)
!1610 = distinct !{!1610, !1611, !1612}
!1611 = !DILocation(line: 465, column: 19, scope: !1598)
!1612 = !DILocation(line: 465, column: 83, scope: !1598)
!1613 = !DILocation(line: 462, column: 41, scope: !1433, atomGroup: 39, atomRank: 2)
!1614 = !DILocation(line: 462, column: 22, scope: !1433)
!1615 = !DILocation(line: 462, column: 21, scope: !1433, atomGroup: 27, atomRank: 1)
!1616 = !DILocation(line: 462, column: 11, scope: !1434, atomGroup: 28, atomRank: 1)
!1617 = distinct !{!1617, !1618, !1619}
!1618 = !DILocation(line: 462, column: 11, scope: !1434)
!1619 = !DILocation(line: 467, column: 11, scope: !1434)
!1620 = !DILocation(line: 461, column: 22, scope: !1435, atomGroup: 41, atomRank: 2)
!1621 = !DILocation(line: 461, column: 17, scope: !1435, atomGroup: 24, atomRank: 1)
!1622 = !DILocation(line: 461, column: 7, scope: !1427, atomGroup: 25, atomRank: 1)
!1623 = distinct !{!1623, !1624, !1625}
!1624 = !DILocation(line: 461, column: 7, scope: !1427)
!1625 = !DILocation(line: 468, column: 7, scope: !1427)
!1626 = !DILocation(line: 469, column: 12, scope: !1428)
!1627 = !DILocation(line: 0, scope: !1165, inlinedAt: !1628)
!1628 = distinct !DILocation(line: 471, column: 5, scope: !1389)
!1629 = !DILocation(line: 659, column: 5, scope: !1165, inlinedAt: !1628)
!1630 = !DILocation(line: 659, column: 19, scope: !1165, inlinedAt: !1628, atomGroup: 1, atomRank: 1)
!1631 = distinct !DIAssignID()
!1632 = !DILocation(line: 659, column: 19, scope: !1165, inlinedAt: !1628)
!1633 = distinct !DIAssignID()
!1634 = distinct !DIAssignID()
!1635 = distinct !DIAssignID()
!1636 = distinct !DIAssignID()
!1637 = distinct !DIAssignID()
!1638 = distinct !DIAssignID()
!1639 = distinct !DIAssignID()
!1640 = !DILocation(line: 662, column: 16, scope: !1165, inlinedAt: !1628)
!1641 = !DILocation(line: 662, column: 22, scope: !1165, inlinedAt: !1628)
!1642 = !DILocation(line: 662, column: 9, scope: !1165, inlinedAt: !1628)
!1643 = !DILocation(line: 662, column: 9, scope: !1165, inlinedAt: !1628, atomGroup: 1, atomRank: 2)
!1644 = distinct !DIAssignID()
!1645 = distinct !DIAssignID()
!1646 = distinct !DIAssignID()
!1647 = distinct !DIAssignID()
!1648 = distinct !DIAssignID()
!1649 = distinct !DIAssignID()
!1650 = distinct !DIAssignID()
!1651 = distinct !DIAssignID()
!1652 = distinct !DIAssignID()
!1653 = distinct !DIAssignID()
!1654 = distinct !DIAssignID()
!1655 = distinct !DIAssignID()
!1656 = distinct !DIAssignID()
!1657 = distinct !DIAssignID()
!1658 = distinct !DIAssignID()
!1659 = distinct !DIAssignID()
!1660 = distinct !DIAssignID()
!1661 = distinct !DIAssignID()
!1662 = distinct !DIAssignID()
!1663 = distinct !DIAssignID()
!1664 = distinct !DIAssignID()
!1665 = distinct !DIAssignID()
!1666 = distinct !DIAssignID()
!1667 = distinct !DIAssignID()
!1668 = distinct !DIAssignID()
!1669 = distinct !DIAssignID()
!1670 = distinct !DIAssignID()
!1671 = distinct !DIAssignID()
!1672 = distinct !DIAssignID()
!1673 = distinct !DIAssignID()
!1674 = distinct !DIAssignID()
!1675 = distinct !DIAssignID()
!1676 = !DILocation(line: 672, column: 5, scope: !1165, inlinedAt: !1628)
!1677 = !DILocation(line: 673, column: 1, scope: !1165, inlinedAt: !1628)
!1678 = !DILocation(line: 473, column: 21, scope: !1679)
!1679 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 473, column: 9)
!1680 = !DILocation(line: 473, column: 27, scope: !1679, atomGroup: 43, atomRank: 2)
!1681 = !DILocation(line: 473, column: 27, scope: !1679, atomGroup: 43, atomRank: 1)
!1682 = !DILocation(line: 475, column: 27, scope: !1683)
!1683 = distinct !DILexicalBlock(scope: !1679, file: !44, line: 473, column: 33)
!1684 = !DILocation(line: 475, column: 62, scope: !1683)
!1685 = !DILocation(line: 475, column: 26, scope: !1683)
!1686 = !DILocation(line: 475, column: 9, scope: !1683)
!1687 = !DILocation(line: 476, column: 28, scope: !1683)
!1688 = !DILocation(line: 476, column: 28, scope: !1683, atomGroup: 45, atomRank: 2)
!1689 = !DILocation(line: 477, column: 9, scope: !1683)
!1690 = !DILocation(line: 478, column: 37, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1683, file: !44, line: 478, column: 9)
!1692 = !DILocation(line: 478, column: 23, scope: !1691, atomGroup: 435, atomRank: 1)
!1693 = !DILocation(line: 478, column: 9, scope: !1683, atomGroup: 436, atomRank: 1)
!1694 = !DILocation(line: 478, column: 69, scope: !1695)
!1695 = distinct !DILexicalBlock(scope: !1691, file: !44, line: 478, column: 49)
!1696 = !DILocation(line: 478, column: 77, scope: !1695)
!1697 = !DILocation(line: 478, column: 77, scope: !1695, atomGroup: 50, atomRank: 2)
!1698 = !DILocation(line: 478, column: 109, scope: !1699)
!1699 = distinct !DILexicalBlock(scope: !1695, file: !44, line: 478, column: 85)
!1700 = !DILocation(line: 478, column: 99, scope: !1699, atomGroup: 433, atomRank: 1)
!1701 = !DILocation(line: 478, column: 85, scope: !1695, atomGroup: 434, atomRank: 1)
!1702 = !DILocation(line: 478, column: 131, scope: !1703)
!1703 = distinct !DILexicalBlock(scope: !1704, file: !44, line: 478, column: 127)
!1704 = distinct !DILexicalBlock(scope: !1699, file: !44, line: 478, column: 121)
!1705 = !DILocation(line: 478, column: 139, scope: !1703)
!1706 = !DILocation(line: 478, column: 127, scope: !1703)
!1707 = !DILocation(line: 478, column: 147, scope: !1703, atomGroup: 54, atomRank: 2)
!1708 = !DILocation(line: 478, column: 147, scope: !1703, atomGroup: 54, atomRank: 1)
!1709 = !DILocation(line: 478, column: 165, scope: !1710, atomGroup: 55, atomRank: 2)
!1710 = distinct !DILexicalBlock(scope: !1711, file: !44, line: 478, column: 159)
!1711 = distinct !DILexicalBlock(scope: !1703, file: !44, line: 478, column: 153)
!1712 = !DILocation(line: 478, column: 165, scope: !1710, atomGroup: 55, atomRank: 1)
!1713 = !DILocation(line: 478, column: 201, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1710, file: !44, line: 478, column: 171)
!1715 = !DILocation(line: 478, column: 193, scope: !1714)
!1716 = !DILocation(line: 0, scope: !1090, inlinedAt: !1717)
!1717 = distinct !DILocation(line: 478, column: 173, scope: !1714)
!1718 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !1717)
!1719 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !1717, atomGroup: 1, atomRank: 2)
!1720 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !1717, atomGroup: 1, atomRank: 1)
!1721 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !1717)
!1722 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !1717)
!1723 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !1717)
!1724 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !1717, atomGroup: 2, atomRank: 2)
!1725 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !1717, atomGroup: 2, atomRank: 1)
!1726 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !1717, atomGroup: 5, atomRank: 2)
!1727 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !1717, atomGroup: 5, atomRank: 1)
!1728 = !DILocation(line: 364, column: 5, scope: !1090, inlinedAt: !1717)
!1729 = !DILocation(line: 365, column: 23, scope: !1090, inlinedAt: !1717)
!1730 = !DILocation(line: 365, column: 34, scope: !1090, inlinedAt: !1717)
!1731 = !DILocation(line: 365, column: 5, scope: !1090, inlinedAt: !1717)
!1732 = !DILocation(line: 366, column: 17, scope: !1090, inlinedAt: !1717)
!1733 = !DILocation(line: 366, column: 28, scope: !1090, inlinedAt: !1717)
!1734 = !DILocation(line: 366, column: 33, scope: !1090, inlinedAt: !1717)
!1735 = !DILocation(line: 366, column: 44, scope: !1090, inlinedAt: !1717)
!1736 = !DILocation(line: 366, column: 49, scope: !1090, inlinedAt: !1717)
!1737 = !DILocation(line: 366, column: 5, scope: !1090, inlinedAt: !1717)
!1738 = !DILocation(line: 478, column: 262, scope: !1711)
!1739 = !DILocation(line: 478, column: 254, scope: !1711)
!1740 = !DILocation(line: 478, column: 207, scope: !1714)
!1741 = !DILocation(line: 478, column: 225, scope: !1711)
!1742 = !DILocation(line: 478, column: 225, scope: !1711, atomGroup: 56, atomRank: 2)
!1743 = !DILocation(line: 478, column: 281, scope: !1711)
!1744 = !DILocation(line: 478, column: 273, scope: !1711)
!1745 = !DILocation(line: 478, column: 232, scope: !1711)
!1746 = !DILocation(line: 478, column: 287, scope: !1711)
!1747 = !DILocation(line: 478, scope: !1695, atomGroup: 49, atomRank: 1)
!1748 = !DILocation(line: 478, column: 117, scope: !1699, atomGroup: 57, atomRank: 2)
!1749 = !DILocation(line: 478, column: 101, scope: !1699)
!1750 = !DILocation(line: 478, column: 99, scope: !1699, atomGroup: 52, atomRank: 1)
!1751 = !DILocation(line: 478, column: 85, scope: !1695, atomGroup: 53, atomRank: 1)
!1752 = distinct !{!1752, !1753, !1754}
!1753 = !DILocation(line: 478, column: 85, scope: !1695)
!1754 = !DILocation(line: 478, column: 289, scope: !1695)
!1755 = !DILocation(line: 478, column: 45, scope: !1691, atomGroup: 59, atomRank: 2)
!1756 = !DILocation(line: 478, column: 25, scope: !1691)
!1757 = !DILocation(line: 478, column: 23, scope: !1691, atomGroup: 47, atomRank: 1)
!1758 = !DILocation(line: 478, column: 9, scope: !1683, atomGroup: 48, atomRank: 1)
!1759 = distinct !{!1759, !1760, !1761}
!1760 = !DILocation(line: 478, column: 9, scope: !1683)
!1761 = !DILocation(line: 478, column: 291, scope: !1683)
!1762 = !DILocation(line: 479, column: 9, scope: !1683)
!1763 = !DILocation(line: 480, column: 5, scope: !1683)
!1764 = !DILocation(line: 482, column: 11, scope: !1765)
!1765 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 482, column: 9)
!1766 = !DILocation(line: 482, column: 29, scope: !1765)
!1767 = !DILocation(line: 482, column: 35, scope: !1765)
!1768 = !DILocation(line: 482, column: 35, scope: !1765, atomGroup: 61, atomRank: 2)
!1769 = !DILocation(line: 482, column: 9, scope: !1765, atomGroup: 61, atomRank: 1)
!1770 = !DILocation(line: 483, column: 9, scope: !1771)
!1771 = distinct !DILexicalBlock(scope: !1765, file: !44, line: 482, column: 58)
!1772 = !DILocation(line: 484, column: 9, scope: !1771)
!1773 = !DILocation(line: 485, column: 9, scope: !1771)
!1774 = !DILocation(line: 486, column: 5, scope: !1771)
!1775 = !DILocation(line: 488, column: 21, scope: !1776)
!1776 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 488, column: 9)
!1777 = !DILocation(line: 488, column: 27, scope: !1776, atomGroup: 62, atomRank: 2)
!1778 = !DILocation(line: 488, column: 27, scope: !1776, atomGroup: 62, atomRank: 1)
!1779 = !DILocation(line: 489, column: 18, scope: !1780, atomGroup: 63, atomRank: 1)
!1780 = distinct !DILexicalBlock(scope: !1781, file: !44, line: 489, column: 13)
!1781 = distinct !DILexicalBlock(scope: !1776, file: !44, line: 488, column: 33)
!1782 = !DILocation(line: 491, column: 31, scope: !1783)
!1783 = distinct !DILexicalBlock(scope: !1780, file: !44, line: 489, column: 24)
!1784 = !DILocation(line: 491, column: 66, scope: !1783)
!1785 = !DILocation(line: 491, column: 30, scope: !1783)
!1786 = !DILocation(line: 491, column: 13, scope: !1783)
!1787 = !DILocation(line: 492, column: 9, scope: !1783)
!1788 = !DILocation(line: 493, column: 28, scope: !1781)
!1789 = !DILocation(line: 493, column: 28, scope: !1781, atomGroup: 65, atomRank: 2)
!1790 = !DILocation(line: 494, column: 9, scope: !1781)
!1791 = !DILocation(line: 495, column: 37, scope: !1792)
!1792 = distinct !DILexicalBlock(scope: !1781, file: !44, line: 495, column: 9)
!1793 = !DILocation(line: 495, column: 23, scope: !1792, atomGroup: 439, atomRank: 1)
!1794 = !DILocation(line: 495, column: 9, scope: !1781, atomGroup: 440, atomRank: 1)
!1795 = !DILocation(line: 495, column: 69, scope: !1796)
!1796 = distinct !DILexicalBlock(scope: !1792, file: !44, line: 495, column: 49)
!1797 = !DILocation(line: 495, column: 77, scope: !1796)
!1798 = !DILocation(line: 495, column: 77, scope: !1796, atomGroup: 70, atomRank: 2)
!1799 = !DILocation(line: 495, column: 109, scope: !1800)
!1800 = distinct !DILexicalBlock(scope: !1796, file: !44, line: 495, column: 85)
!1801 = !DILocation(line: 495, column: 99, scope: !1800, atomGroup: 437, atomRank: 1)
!1802 = !DILocation(line: 495, column: 85, scope: !1796, atomGroup: 438, atomRank: 1)
!1803 = !DILocation(line: 495, column: 131, scope: !1804)
!1804 = distinct !DILexicalBlock(scope: !1805, file: !44, line: 495, column: 127)
!1805 = distinct !DILexicalBlock(scope: !1800, file: !44, line: 495, column: 121)
!1806 = !DILocation(line: 495, column: 139, scope: !1804)
!1807 = !DILocation(line: 495, column: 127, scope: !1804)
!1808 = !DILocation(line: 495, column: 147, scope: !1804, atomGroup: 74, atomRank: 2)
!1809 = !DILocation(line: 495, column: 147, scope: !1804, atomGroup: 74, atomRank: 1)
!1810 = !DILocation(line: 495, column: 165, scope: !1811, atomGroup: 75, atomRank: 2)
!1811 = distinct !DILexicalBlock(scope: !1812, file: !44, line: 495, column: 159)
!1812 = distinct !DILexicalBlock(scope: !1804, file: !44, line: 495, column: 153)
!1813 = !DILocation(line: 495, column: 165, scope: !1811, atomGroup: 75, atomRank: 1)
!1814 = !DILocation(line: 495, column: 201, scope: !1815)
!1815 = distinct !DILexicalBlock(scope: !1811, file: !44, line: 495, column: 171)
!1816 = !DILocation(line: 495, column: 193, scope: !1815)
!1817 = !DILocation(line: 0, scope: !1090, inlinedAt: !1818)
!1818 = distinct !DILocation(line: 495, column: 173, scope: !1815)
!1819 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !1818)
!1820 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !1818, atomGroup: 1, atomRank: 2)
!1821 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !1818, atomGroup: 1, atomRank: 1)
!1822 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !1818)
!1823 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !1818)
!1824 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !1818)
!1825 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !1818, atomGroup: 2, atomRank: 2)
!1826 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !1818, atomGroup: 2, atomRank: 1)
!1827 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !1818, atomGroup: 5, atomRank: 2)
!1828 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !1818, atomGroup: 5, atomRank: 1)
!1829 = !DILocation(line: 364, column: 5, scope: !1090, inlinedAt: !1818)
!1830 = !DILocation(line: 365, column: 23, scope: !1090, inlinedAt: !1818)
!1831 = !DILocation(line: 365, column: 34, scope: !1090, inlinedAt: !1818)
!1832 = !DILocation(line: 365, column: 5, scope: !1090, inlinedAt: !1818)
!1833 = !DILocation(line: 366, column: 17, scope: !1090, inlinedAt: !1818)
!1834 = !DILocation(line: 366, column: 28, scope: !1090, inlinedAt: !1818)
!1835 = !DILocation(line: 366, column: 33, scope: !1090, inlinedAt: !1818)
!1836 = !DILocation(line: 366, column: 44, scope: !1090, inlinedAt: !1818)
!1837 = !DILocation(line: 366, column: 49, scope: !1090, inlinedAt: !1818)
!1838 = !DILocation(line: 366, column: 5, scope: !1090, inlinedAt: !1818)
!1839 = !DILocation(line: 495, column: 262, scope: !1812)
!1840 = !DILocation(line: 495, column: 254, scope: !1812)
!1841 = !DILocation(line: 495, column: 207, scope: !1815)
!1842 = !DILocation(line: 495, column: 225, scope: !1812)
!1843 = !DILocation(line: 495, column: 225, scope: !1812, atomGroup: 76, atomRank: 2)
!1844 = !DILocation(line: 495, column: 281, scope: !1812)
!1845 = !DILocation(line: 495, column: 273, scope: !1812)
!1846 = !DILocation(line: 495, column: 232, scope: !1812)
!1847 = !DILocation(line: 495, column: 287, scope: !1812)
!1848 = !DILocation(line: 495, scope: !1796, atomGroup: 69, atomRank: 1)
!1849 = !DILocation(line: 495, column: 117, scope: !1800, atomGroup: 77, atomRank: 2)
!1850 = !DILocation(line: 495, column: 101, scope: !1800)
!1851 = !DILocation(line: 495, column: 99, scope: !1800, atomGroup: 72, atomRank: 1)
!1852 = !DILocation(line: 495, column: 85, scope: !1796, atomGroup: 73, atomRank: 1)
!1853 = distinct !{!1853, !1854, !1855}
!1854 = !DILocation(line: 495, column: 85, scope: !1796)
!1855 = !DILocation(line: 495, column: 289, scope: !1796)
!1856 = !DILocation(line: 495, column: 45, scope: !1792, atomGroup: 79, atomRank: 2)
!1857 = !DILocation(line: 495, column: 25, scope: !1792)
!1858 = !DILocation(line: 495, column: 23, scope: !1792, atomGroup: 67, atomRank: 1)
!1859 = !DILocation(line: 495, column: 9, scope: !1781, atomGroup: 68, atomRank: 1)
!1860 = distinct !{!1860, !1861, !1862}
!1861 = !DILocation(line: 495, column: 9, scope: !1781)
!1862 = !DILocation(line: 495, column: 291, scope: !1781)
!1863 = !DILocalVariable(name: "pkt", scope: !1864, file: !44, line: 690, type: !1221)
!1864 = distinct !DISubprogram(name: "StgModel_SetTestOpaque", scope: !44, file: !44, line: 689, type: !251, scopeLine: 689, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1865, keyInstructions: true)
!1865 = !{!1863}
!1866 = !DILocation(line: 0, scope: !1864, inlinedAt: !1867)
!1867 = distinct !DILocation(line: 498, column: 5, scope: !1389)
!1868 = !DILocation(line: 690, column: 5, scope: !1864, inlinedAt: !1867)
!1869 = !DILocation(line: 690, column: 9, scope: !1864, inlinedAt: !1867, atomGroup: 1, atomRank: 1)
!1870 = distinct !DIAssignID()
!1871 = !DILocation(line: 696, column: 5, scope: !1864, inlinedAt: !1867)
!1872 = !DILocation(line: 697, column: 1, scope: !1864, inlinedAt: !1867)
!1873 = !DILocation(line: 500, column: 8, scope: !1874)
!1874 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 500, column: 8)
!1875 = !DILocation(line: 500, column: 8, scope: !1874, atomGroup: 81, atomRank: 2)
!1876 = !DILocation(line: 500, column: 8, scope: !1874, atomGroup: 81, atomRank: 1)
!1877 = !DILocation(line: 500, column: 52, scope: !1874)
!1878 = !DILocation(line: 500, column: 68, scope: !1874)
!1879 = !DILocation(line: 500, column: 52, scope: !1874, atomGroup: 82, atomRank: 2)
!1880 = !DILocation(line: 500, column: 43, scope: !1874)
!1881 = !DILocation(line: 503, column: 21, scope: !1882)
!1882 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 503, column: 9)
!1883 = !DILocation(line: 503, column: 27, scope: !1882, atomGroup: 83, atomRank: 2)
!1884 = !DILocation(line: 503, column: 27, scope: !1882, atomGroup: 83, atomRank: 1)
!1885 = !DILocation(line: 504, column: 16, scope: !1886)
!1886 = distinct !DILexicalBlock(scope: !1882, file: !44, line: 503, column: 33)
!1887 = !DILocation(line: 504, column: 51, scope: !1886)
!1888 = !DILocation(line: 505, column: 26, scope: !1886)
!1889 = !DILocation(line: 505, column: 9, scope: !1886)
!1890 = !DILocation(line: 506, column: 28, scope: !1886)
!1891 = !DILocation(line: 506, column: 28, scope: !1886, atomGroup: 85, atomRank: 2)
!1892 = !DILocation(line: 507, column: 37, scope: !1893)
!1893 = distinct !DILexicalBlock(scope: !1886, file: !44, line: 507, column: 9)
!1894 = !DILocation(line: 507, column: 23, scope: !1893, atomGroup: 445, atomRank: 1)
!1895 = !DILocation(line: 507, column: 9, scope: !1886, atomGroup: 446, atomRank: 1)
!1896 = !DILocation(line: 509, column: 20, scope: !1897)
!1897 = distinct !DILexicalBlock(scope: !1893, file: !44, line: 507, column: 49)
!1898 = !DILocation(line: 509, column: 28, scope: !1897)
!1899 = !DILocation(line: 509, column: 28, scope: !1897, atomGroup: 90, atomRank: 2)
!1900 = !DILocation(line: 510, column: 37, scope: !1901)
!1901 = distinct !DILexicalBlock(scope: !1897, file: !44, line: 510, column: 13)
!1902 = !DILocation(line: 510, column: 27, scope: !1901, atomGroup: 443, atomRank: 1)
!1903 = !DILocation(line: 510, column: 13, scope: !1897, atomGroup: 444, atomRank: 1)
!1904 = !DILocation(line: 0, scope: !1905)
!1905 = distinct !DILexicalBlock(scope: !1901, file: !44, line: 510, column: 49)
!1906 = !DILocation(line: 513, column: 31, scope: !1907, atomGroup: 94, atomRank: 1)
!1907 = distinct !DILexicalBlock(scope: !1905, file: !44, line: 513, column: 20)
!1908 = !DILocation(line: 513, column: 47, scope: !1907, atomGroup: 95, atomRank: 2)
!1909 = !DILocation(line: 513, column: 57, scope: !1907, atomGroup: 95, atomRank: 1)
!1910 = !DILocation(line: 515, column: 25, scope: !1911)
!1911 = distinct !DILexicalBlock(scope: !1905, file: !44, line: 515, column: 21)
!1912 = !DILocation(line: 515, column: 21, scope: !1911)
!1913 = !DILocation(line: 515, column: 41, scope: !1911, atomGroup: 98, atomRank: 2)
!1914 = !DILocation(line: 515, column: 41, scope: !1911, atomGroup: 98, atomRank: 1)
!1915 = !DILocation(line: 519, column: 40, scope: !1916, atomGroup: 99, atomRank: 2)
!1916 = distinct !DILexicalBlock(scope: !1917, file: !44, line: 519, column: 24)
!1917 = distinct !DILexicalBlock(scope: !1911, file: !44, line: 515, column: 47)
!1918 = !DILocation(line: 519, column: 45, scope: !1916, atomGroup: 99, atomRank: 1)
!1919 = !DILocation(line: 519, column: 47, scope: !1916)
!1920 = !DILocation(line: 519, column: 47, scope: !1916, atomGroup: 100, atomRank: 2)
!1921 = !DILocation(line: 519, column: 24, scope: !1916, atomGroup: 100, atomRank: 1)
!1922 = !DILocation(line: 523, column: 27, scope: !1923, atomGroup: 102, atomRank: 2)
!1923 = distinct !DILexicalBlock(scope: !1905, file: !44, line: 523, column: 21)
!1924 = !DILocation(line: 523, column: 27, scope: !1923, atomGroup: 102, atomRank: 1)
!1925 = !DILocation(line: 524, column: 36, scope: !1926, atomGroup: 103, atomRank: 2)
!1926 = distinct !DILexicalBlock(scope: !1923, file: !44, line: 523, column: 33)
!1927 = !DILocation(line: 525, column: 30, scope: !1928, atomGroup: 104, atomRank: 2)
!1928 = distinct !DILexicalBlock(scope: !1926, file: !44, line: 525, column: 25)
!1929 = !DILocation(line: 525, column: 30, scope: !1928, atomGroup: 104, atomRank: 1)
!1930 = !DILocation(line: 526, column: 36, scope: !1931)
!1931 = distinct !DILexicalBlock(scope: !1932, file: !44, line: 526, column: 29)
!1932 = distinct !DILexicalBlock(scope: !1928, file: !44, line: 525, column: 36)
!1933 = !DILocation(line: 526, column: 42, scope: !1931)
!1934 = !DILocation(line: 526, column: 42, scope: !1931, atomGroup: 105, atomRank: 2)
!1935 = !DILocation(line: 526, column: 47, scope: !1931, atomGroup: 105, atomRank: 1)
!1936 = !DILocation(line: 526, column: 52, scope: !1931)
!1937 = !DILocation(line: 526, column: 70, scope: !1931)
!1938 = !DILocation(line: 526, column: 76, scope: !1931)
!1939 = !DILocation(line: 526, column: 76, scope: !1931, atomGroup: 106, atomRank: 2)
!1940 = !DILocation(line: 526, column: 47, scope: !1931, atomGroup: 106, atomRank: 1)
!1941 = !DILocation(line: 528, column: 44, scope: !1942)
!1942 = distinct !DILexicalBlock(scope: !1931, file: !44, line: 526, column: 86)
!1943 = !DILocation(line: 528, column: 44, scope: !1942, atomGroup: 107, atomRank: 2)
!1944 = !DILocation(line: 529, column: 43, scope: !1945, atomGroup: 441, atomRank: 1)
!1945 = distinct !DILexicalBlock(scope: !1942, file: !44, line: 529, column: 29)
!1946 = !DILocation(line: 529, column: 29, scope: !1942, atomGroup: 442, atomRank: 1)
!1947 = !DILocation(line: 530, column: 37, scope: !1948)
!1948 = distinct !DILexicalBlock(scope: !1949, file: !44, line: 530, column: 37)
!1949 = distinct !DILexicalBlock(scope: !1945, file: !44, line: 529, column: 63)
!1950 = !DILocation(line: 530, column: 47, scope: !1948, atomGroup: 111, atomRank: 2)
!1951 = !DILocation(line: 530, column: 47, scope: !1948, atomGroup: 111, atomRank: 1)
!1952 = !DILocation(line: 531, column: 53, scope: !1953)
!1953 = distinct !DILexicalBlock(scope: !1954, file: !44, line: 531, column: 41)
!1954 = distinct !DILexicalBlock(scope: !1948, file: !44, line: 530, column: 78)
!1955 = !DILocation(line: 531, column: 59, scope: !1953)
!1956 = !DILocation(line: 531, column: 41, scope: !1953, atomGroup: 112, atomRank: 2)
!1957 = !DILocation(line: 531, column: 41, scope: !1953, atomGroup: 112, atomRank: 1)
!1958 = !DILocation(line: 532, column: 62, scope: !1959)
!1959 = distinct !DILexicalBlock(scope: !1960, file: !44, line: 532, column: 45)
!1960 = distinct !DILexicalBlock(scope: !1953, file: !44, line: 531, column: 65)
!1961 = !DILocation(line: 532, column: 47, scope: !1959, atomGroup: 113, atomRank: 2)
!1962 = !DILocation(line: 532, column: 47, scope: !1959, atomGroup: 113, atomRank: 1)
!1963 = !DILocation(line: 533, column: 59, scope: !1964, atomGroup: 114, atomRank: 3)
!1964 = distinct !DILexicalBlock(scope: !1959, file: !44, line: 532, column: 67)
!1965 = !DILocation(line: 533, column: 59, scope: !1964, atomGroup: 114, atomRank: 2)
!1966 = !DILocation(line: 534, column: 41, scope: !1964)
!1967 = !DILocation(line: 535, column: 59, scope: !1968)
!1968 = distinct !DILexicalBlock(scope: !1959, file: !44, line: 534, column: 48)
!1969 = !DILocation(line: 535, column: 59, scope: !1968, atomGroup: 115, atomRank: 3)
!1970 = !DILocation(line: 535, column: 59, scope: !1968, atomGroup: 115, atomRank: 2)
!1971 = !DILocation(line: 537, column: 60, scope: !1972, atomGroup: 116, atomRank: 2)
!1972 = distinct !DILexicalBlock(scope: !1953, file: !44, line: 537, column: 48)
!1973 = !DILocation(line: 537, column: 60, scope: !1972, atomGroup: 116, atomRank: 1)
!1974 = !DILocation(line: 538, column: 47, scope: !1975, atomGroup: 117, atomRank: 2)
!1975 = distinct !DILexicalBlock(scope: !1976, file: !44, line: 538, column: 45)
!1976 = distinct !DILexicalBlock(scope: !1972, file: !44, line: 537, column: 70)
!1977 = !DILocation(line: 538, column: 47, scope: !1975, atomGroup: 117, atomRank: 1)
!1978 = !DILocation(line: 539, column: 59, scope: !1979)
!1979 = distinct !DILexicalBlock(scope: !1975, file: !44, line: 538, column: 53)
!1980 = !DILocation(line: 539, column: 59, scope: !1979, atomGroup: 118, atomRank: 3)
!1981 = !DILocation(line: 539, column: 59, scope: !1979, atomGroup: 118, atomRank: 2)
!1982 = !DILocation(line: 540, column: 41, scope: !1979)
!1983 = !DILocation(line: 541, column: 64, scope: !1984)
!1984 = distinct !DILexicalBlock(scope: !1975, file: !44, line: 540, column: 48)
!1985 = !DILocation(line: 541, column: 59, scope: !1984, atomGroup: 119, atomRank: 2)
!1986 = !DILocation(line: 544, column: 62, scope: !1987)
!1987 = distinct !DILexicalBlock(scope: !1988, file: !44, line: 544, column: 45)
!1988 = distinct !DILexicalBlock(scope: !1972, file: !44, line: 543, column: 44)
!1989 = !DILocation(line: 544, column: 47, scope: !1987, atomGroup: 120, atomRank: 2)
!1990 = !DILocation(line: 544, column: 47, scope: !1987, atomGroup: 120, atomRank: 1)
!1991 = !DILocation(line: 545, column: 64, scope: !1992)
!1992 = distinct !DILexicalBlock(scope: !1987, file: !44, line: 544, column: 67)
!1993 = !DILocation(line: 545, column: 59, scope: !1992, atomGroup: 121, atomRank: 2)
!1994 = !DILocation(line: 546, column: 41, scope: !1992)
!1995 = !DILocation(line: 547, column: 59, scope: !1996)
!1996 = distinct !DILexicalBlock(scope: !1987, file: !44, line: 546, column: 48)
!1997 = !DILocation(line: 547, column: 59, scope: !1996, atomGroup: 122, atomRank: 3)
!1998 = !DILocation(line: 547, column: 59, scope: !1996, atomGroup: 122, atomRank: 2)
!1999 = !DILocation(line: 529, column: 59, scope: !1945, atomGroup: 124, atomRank: 2)
!2000 = !DILocation(line: 529, column: 43, scope: !1945, atomGroup: 109, atomRank: 1)
!2001 = !DILocation(line: 529, column: 29, scope: !1942, atomGroup: 110, atomRank: 1)
!2002 = distinct !{!2002, !2003, !2004}
!2003 = !DILocation(line: 529, column: 29, scope: !1942)
!2004 = !DILocation(line: 552, column: 29, scope: !1942)
!2005 = !DILocation(line: 0, scope: !1953)
!2006 = !DILocation(line: 554, column: 45, scope: !1932)
!2007 = !DILocation(line: 0, scope: !1090, inlinedAt: !2008)
!2008 = distinct !DILocation(line: 554, column: 25, scope: !1932)
!2009 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !2008)
!2010 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2008, atomGroup: 1, atomRank: 2)
!2011 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2008, atomGroup: 1, atomRank: 1)
!2012 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !2008)
!2013 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !2008)
!2014 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !2008)
!2015 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !2008, atomGroup: 2, atomRank: 2)
!2016 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !2008, atomGroup: 2, atomRank: 1)
!2017 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !2008, atomGroup: 5, atomRank: 2)
!2018 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !2008, atomGroup: 5, atomRank: 1)
!2019 = !DILocation(line: 556, column: 53, scope: !2020)
!2020 = distinct !DILexicalBlock(scope: !1928, file: !44, line: 555, column: 28)
!2021 = !DILocation(line: 556, column: 45, scope: !2020)
!2022 = !DILocation(line: 0, scope: !1090, inlinedAt: !2023)
!2023 = distinct !DILocation(line: 556, column: 25, scope: !2020)
!2024 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !2023)
!2025 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2023, atomGroup: 1, atomRank: 2)
!2026 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2023, atomGroup: 1, atomRank: 1)
!2027 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !2023)
!2028 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !2023)
!2029 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !2023)
!2030 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !2023, atomGroup: 2, atomRank: 2)
!2031 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !2023, atomGroup: 2, atomRank: 1)
!2032 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !2023, atomGroup: 5, atomRank: 2)
!2033 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !2023, atomGroup: 5, atomRank: 1)
!2034 = !DILocation(line: 364, column: 5, scope: !1090, inlinedAt: !2035)
!2035 = !DILocation(line: 0, scope: !1928)
!2036 = !DILocation(line: 365, column: 23, scope: !1090, inlinedAt: !2035)
!2037 = !DILocation(line: 365, column: 34, scope: !1090, inlinedAt: !2035)
!2038 = !DILocation(line: 365, column: 5, scope: !1090, inlinedAt: !2035)
!2039 = !DILocation(line: 366, column: 17, scope: !1090, inlinedAt: !2035)
!2040 = !DILocation(line: 366, column: 28, scope: !1090, inlinedAt: !2035)
!2041 = !DILocation(line: 366, column: 33, scope: !1090, inlinedAt: !2035)
!2042 = !DILocation(line: 366, column: 44, scope: !1090, inlinedAt: !2035)
!2043 = !DILocation(line: 366, column: 49, scope: !1090, inlinedAt: !2035)
!2044 = !DILocation(line: 366, column: 5, scope: !1090, inlinedAt: !2035)
!2045 = !DILocation(line: 559, column: 33, scope: !1905)
!2046 = !DILocation(line: 559, column: 33, scope: !1905, atomGroup: 126, atomRank: 2)
!2047 = !DILocation(line: 560, column: 29, scope: !2048)
!2048 = distinct !DILexicalBlock(scope: !1905, file: !44, line: 560, column: 21)
!2049 = !DILocation(line: 560, column: 21, scope: !2048)
!2050 = !DILocation(line: 560, column: 34, scope: !2048, atomGroup: 127, atomRank: 2)
!2051 = !DILocation(line: 560, column: 34, scope: !2048, atomGroup: 127, atomRank: 1)
!2052 = !DILocation(line: 561, column: 21, scope: !2053, atomGroup: 128, atomRank: 1)
!2053 = distinct !DILexicalBlock(scope: !2048, file: !44, line: 560, column: 43)
!2054 = !DILocation(line: 563, column: 25, scope: !2055)
!2055 = distinct !DILexicalBlock(scope: !2053, file: !44, line: 561, column: 43)
!2056 = !DILocation(line: 568, column: 36, scope: !2053, atomGroup: 130, atomRank: 3)
!2057 = !DILocation(line: 568, column: 28, scope: !2053, atomGroup: 130, atomRank: 2)
!2058 = !DILocation(line: 564, column: 25, scope: !2055, atomGroup: 129, atomRank: 1)
!2059 = !DILocation(line: 570, column: 29, scope: !2060)
!2060 = distinct !DILexicalBlock(scope: !1905, file: !44, line: 570, column: 21)
!2061 = !DILocation(line: 570, column: 34, scope: !2060, atomGroup: 131, atomRank: 2)
!2062 = !DILocation(line: 570, column: 34, scope: !2060, atomGroup: 131, atomRank: 1)
!2063 = !DILocation(line: 572, column: 51, scope: !2064)
!2064 = distinct !DILexicalBlock(scope: !2060, file: !44, line: 570, column: 40)
!2065 = !DILocation(line: 572, column: 43, scope: !2064)
!2066 = !DILocation(line: 572, column: 70, scope: !2064)
!2067 = !DILocation(line: 572, column: 62, scope: !2064)
!2068 = !DILocation(line: 572, column: 21, scope: !2064)
!2069 = !DILocation(line: 576, column: 17, scope: !2064)
!2070 = !DILocation(line: 0, scope: !1897)
!2071 = !DILocation(line: 510, column: 45, scope: !1901, atomGroup: 132, atomRank: 2)
!2072 = !DILocation(line: 510, column: 29, scope: !1901)
!2073 = !DILocation(line: 510, column: 27, scope: !1901, atomGroup: 92, atomRank: 1)
!2074 = !DILocation(line: 510, column: 13, scope: !1897, atomGroup: 93, atomRank: 1)
!2075 = distinct !{!2075, !2076, !2077}
!2076 = !DILocation(line: 510, column: 13, scope: !1897)
!2077 = !DILocation(line: 577, column: 13, scope: !1897)
!2078 = !DILocation(line: 507, column: 45, scope: !1893, atomGroup: 134, atomRank: 2)
!2079 = !DILocation(line: 490, column: 18, scope: !1783, atomGroup: 64, atomRank: 1)
!2080 = !DILocation(line: 507, column: 25, scope: !1893)
!2081 = !DILocation(line: 507, column: 23, scope: !1893, atomGroup: 87, atomRank: 1)
!2082 = !DILocation(line: 507, column: 9, scope: !1886, atomGroup: 88, atomRank: 1)
!2083 = distinct !{!2083, !2084, !2085}
!2084 = !DILocation(line: 507, column: 9, scope: !1886)
!2085 = !DILocation(line: 578, column: 9, scope: !1886)
!2086 = !DILocation(line: 583, column: 16, scope: !1438, atomGroup: 136, atomRank: 2)
!2087 = !DILocation(line: 583, column: 16, scope: !1438, atomGroup: 136, atomRank: 1)
!2088 = !DILocation(line: 0, scope: !1437)
!2089 = !DILocation(line: 585, column: 26, scope: !1437)
!2090 = !DILocation(line: 585, column: 26, scope: !1437, atomGroup: 138, atomRank: 2)
!2091 = !DILocation(line: 586, column: 18, scope: !1442, atomGroup: 449, atomRank: 1)
!2092 = !DILocation(line: 586, column: 9, scope: !1437, atomGroup: 450, atomRank: 1)
!2093 = !DILocation(line: 0, scope: !1441)
!2094 = !DILocation(line: 588, column: 18, scope: !1441)
!2095 = !DILocation(line: 588, column: 26, scope: !1441)
!2096 = !DILocation(line: 588, column: 26, scope: !1441, atomGroup: 143, atomRank: 2)
!2097 = !DILocation(line: 589, column: 31, scope: !1445)
!2098 = !DILocation(line: 589, column: 22, scope: !1445, atomGroup: 447, atomRank: 1)
!2099 = !DILocation(line: 589, column: 13, scope: !1441, atomGroup: 448, atomRank: 1)
!2100 = !DILocation(line: 590, column: 28, scope: !1444)
!2101 = !DILocation(line: 590, column: 36, scope: !1444)
!2102 = !DILocation(line: 590, column: 42, scope: !1444, atomGroup: 147, atomRank: 2)
!2103 = !DILocation(line: 0, scope: !1444)
!2104 = !DILocation(line: 592, column: 28, scope: !2105)
!2105 = distinct !DILexicalBlock(scope: !1444, file: !44, line: 592, column: 20)
!2106 = !DILocation(line: 592, column: 32, scope: !2105, atomGroup: 148, atomRank: 2)
!2107 = !DILocation(line: 592, column: 35, scope: !2105, atomGroup: 148, atomRank: 1)
!2108 = !DILocation(line: 594, column: 32, scope: !1444, atomGroup: 153, atomRank: 1)
!2109 = !DILocation(line: 594, column: 22, scope: !1444, atomGroup: 152, atomRank: 2)
!2110 = !DILocation(line: 595, column: 24, scope: !2111, atomGroup: 155, atomRank: 2)
!2111 = distinct !DILexicalBlock(scope: !1444, file: !44, line: 595, column: 20)
!2112 = !DILocation(line: 595, column: 24, scope: !2111, atomGroup: 155, atomRank: 1)
!2113 = !DILocation(line: 596, column: 21, scope: !2114)
!2114 = distinct !DILexicalBlock(scope: !2111, file: !44, line: 595, column: 34)
!2115 = !DILocation(line: 598, column: 17, scope: !2114)
!2116 = !DILocation(line: 599, column: 21, scope: !2117, atomGroup: 157, atomRank: 2)
!2117 = distinct !DILexicalBlock(scope: !1444, file: !44, line: 599, column: 20)
!2118 = !DILocation(line: 599, column: 20, scope: !2117, atomGroup: 157, atomRank: 1)
!2119 = !DILocation(line: 599, column: 54, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !2117, file: !44, line: 599, column: 25)
!2121 = !DILocation(line: 599, column: 46, scope: !2120)
!2122 = !DILocation(line: 0, scope: !1090, inlinedAt: !2123)
!2123 = distinct !DILocation(line: 599, column: 26, scope: !2120)
!2124 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !2123)
!2125 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2123, atomGroup: 1, atomRank: 2)
!2126 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2123, atomGroup: 1, atomRank: 1)
!2127 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !2123)
!2128 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !2123)
!2129 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !2123)
!2130 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !2123, atomGroup: 2, atomRank: 2)
!2131 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !2123, atomGroup: 2, atomRank: 1)
!2132 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !2123, atomGroup: 5, atomRank: 2)
!2133 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !2123, atomGroup: 5, atomRank: 1)
!2134 = !DILocation(line: 364, column: 5, scope: !1090, inlinedAt: !2123)
!2135 = !DILocation(line: 365, column: 23, scope: !1090, inlinedAt: !2123)
!2136 = !DILocation(line: 365, column: 34, scope: !1090, inlinedAt: !2123)
!2137 = !DILocation(line: 365, column: 5, scope: !1090, inlinedAt: !2123)
!2138 = !DILocation(line: 366, column: 17, scope: !1090, inlinedAt: !2123)
!2139 = !DILocation(line: 366, column: 28, scope: !1090, inlinedAt: !2123)
!2140 = !DILocation(line: 366, column: 33, scope: !1090, inlinedAt: !2123)
!2141 = !DILocation(line: 366, column: 44, scope: !1090, inlinedAt: !2123)
!2142 = !DILocation(line: 366, column: 49, scope: !1090, inlinedAt: !2123)
!2143 = !DILocation(line: 366, column: 5, scope: !1090, inlinedAt: !2123)
!2144 = !DILocation(line: 599, column: 65, scope: !2120)
!2145 = !DILocation(line: 600, column: 42, scope: !1444)
!2146 = !DILocation(line: 600, column: 17, scope: !1444)
!2147 = !DILocation(line: 601, column: 13, scope: !1445)
!2148 = !DILocation(line: 587, column: 17, scope: !1441, atomGroup: 142, atomRank: 1)
!2149 = !DILocation(line: 589, column: 38, scope: !1445, atomGroup: 159, atomRank: 2)
!2150 = !DILocation(line: 589, column: 23, scope: !1445)
!2151 = !DILocation(line: 589, column: 22, scope: !1445, atomGroup: 145, atomRank: 1)
!2152 = !DILocation(line: 589, column: 13, scope: !1441, atomGroup: 146, atomRank: 1)
!2153 = distinct !{!2153, !2154, !2155}
!2154 = !DILocation(line: 589, column: 13, scope: !1441)
!2155 = !DILocation(line: 601, column: 13, scope: !1441)
!2156 = !DILocation(line: 586, column: 31, scope: !1442)
!2157 = !DILocation(line: 586, column: 38, scope: !1442, atomGroup: 161, atomRank: 2)
!2158 = !DILocation(line: 584, column: 32, scope: !1437, atomGroup: 137, atomRank: 1)
!2159 = !DILocation(line: 586, column: 19, scope: !1442)
!2160 = !DILocation(line: 586, column: 18, scope: !1442, atomGroup: 140, atomRank: 1)
!2161 = !DILocation(line: 586, column: 9, scope: !1437, atomGroup: 141, atomRank: 1)
!2162 = distinct !{!2162, !2163, !2164}
!2163 = !DILocation(line: 586, column: 9, scope: !1437)
!2164 = !DILocation(line: 602, column: 9, scope: !1437)
!2165 = !DILocation(line: 603, column: 27, scope: !1437)
!2166 = !DILocation(line: 603, column: 61, scope: !1437)
!2167 = !DILocation(line: 603, column: 26, scope: !1437)
!2168 = !DILocation(line: 603, column: 9, scope: !1437)
!2169 = !DILocation(line: 605, column: 5, scope: !1437)
!2170 = !DILocation(line: 607, column: 5, scope: !1389)
!2171 = !DILocation(line: 609, column: 9, scope: !2172)
!2172 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 609, column: 9)
!2173 = !DILocation(line: 609, column: 26, scope: !2172, atomGroup: 164, atomRank: 2)
!2174 = !DILocation(line: 609, column: 26, scope: !2172, atomGroup: 164, atomRank: 1)
!2175 = !DILocation(line: 610, column: 40, scope: !2176)
!2176 = distinct !DILexicalBlock(scope: !2172, file: !44, line: 609, column: 32)
!2177 = !DILocation(line: 610, column: 17, scope: !2176, atomGroup: 165, atomRank: 2)
!2178 = !DILocation(line: 611, column: 5, scope: !2176)
!2179 = !DILocation(line: 613, column: 9, scope: !2180)
!2180 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 613, column: 9)
!2181 = !DILocation(line: 613, column: 26, scope: !2180, atomGroup: 166, atomRank: 2)
!2182 = !DILocation(line: 613, column: 31, scope: !2180, atomGroup: 166, atomRank: 1)
!2183 = !DILocation(line: 613, column: 46, scope: !2180)
!2184 = !DILocation(line: 613, column: 52, scope: !2180, atomGroup: 167, atomRank: 2)
!2185 = !DILocation(line: 613, column: 31, scope: !2180, atomGroup: 167, atomRank: 1)
!2186 = !DILocation(line: 615, column: 27, scope: !2187)
!2187 = distinct !DILexicalBlock(scope: !2180, file: !44, line: 613, column: 58)
!2188 = !DILocation(line: 615, column: 62, scope: !2187)
!2189 = !DILocation(line: 615, column: 26, scope: !2187)
!2190 = !DILocation(line: 615, column: 9, scope: !2187)
!2191 = !DILocation(line: 616, column: 9, scope: !2187)
!2192 = !DILocation(line: 617, column: 9, scope: !2187)
!2193 = !DILocation(line: 618, column: 28, scope: !2187)
!2194 = !DILocation(line: 618, column: 28, scope: !2187, atomGroup: 169, atomRank: 2)
!2195 = !DILocalVariable(name: "pkt", scope: !2196, file: !44, line: 677, type: !2198)
!2196 = distinct !DISubprogram(name: "StgModel_SetBlendEnv", scope: !44, file: !44, line: 676, type: !251, scopeLine: 676, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2197, keyInstructions: true)
!2197 = !{!2195}
!2198 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 640, elements: !2199)
!2199 = !{!2200}
!2200 = !DISubrange(count: 20)
!2201 = !DILocation(line: 0, scope: !2196, inlinedAt: !2202)
!2202 = distinct !DILocation(line: 619, column: 9, scope: !2187)
!2203 = !DILocation(line: 677, column: 5, scope: !2196, inlinedAt: !2202)
!2204 = !DILocation(line: 677, column: 9, scope: !2196, inlinedAt: !2202, atomGroup: 1, atomRank: 1)
!2205 = distinct !DIAssignID()
!2206 = !DILocation(line: 685, column: 5, scope: !2196, inlinedAt: !2202)
!2207 = !DILocation(line: 686, column: 1, scope: !2196, inlinedAt: !2202)
!2208 = !DILocation(line: 620, column: 9, scope: !2187)
!2209 = !DILocation(line: 621, column: 37, scope: !2210)
!2210 = distinct !DILexicalBlock(scope: !2187, file: !44, line: 621, column: 9)
!2211 = !DILocation(line: 621, column: 23, scope: !2210, atomGroup: 453, atomRank: 1)
!2212 = !DILocation(line: 621, column: 9, scope: !2187, atomGroup: 454, atomRank: 1)
!2213 = !DILocation(line: 621, column: 69, scope: !2214)
!2214 = distinct !DILexicalBlock(scope: !2210, file: !44, line: 621, column: 49)
!2215 = !DILocation(line: 621, column: 77, scope: !2214)
!2216 = !DILocation(line: 621, column: 77, scope: !2214, atomGroup: 174, atomRank: 2)
!2217 = !DILocation(line: 621, column: 109, scope: !2218)
!2218 = distinct !DILexicalBlock(scope: !2214, file: !44, line: 621, column: 85)
!2219 = !DILocation(line: 621, column: 99, scope: !2218, atomGroup: 451, atomRank: 1)
!2220 = !DILocation(line: 621, column: 85, scope: !2214, atomGroup: 452, atomRank: 1)
!2221 = !DILocation(line: 621, column: 131, scope: !2222)
!2222 = distinct !DILexicalBlock(scope: !2223, file: !44, line: 621, column: 127)
!2223 = distinct !DILexicalBlock(scope: !2218, file: !44, line: 621, column: 121)
!2224 = !DILocation(line: 621, column: 139, scope: !2222)
!2225 = !DILocation(line: 621, column: 127, scope: !2222)
!2226 = !DILocation(line: 621, column: 147, scope: !2222, atomGroup: 178, atomRank: 2)
!2227 = !DILocation(line: 621, column: 147, scope: !2222, atomGroup: 178, atomRank: 1)
!2228 = !DILocation(line: 621, column: 165, scope: !2229, atomGroup: 179, atomRank: 2)
!2229 = distinct !DILexicalBlock(scope: !2230, file: !44, line: 621, column: 159)
!2230 = distinct !DILexicalBlock(scope: !2222, file: !44, line: 621, column: 153)
!2231 = !DILocation(line: 621, column: 165, scope: !2229, atomGroup: 179, atomRank: 1)
!2232 = !DILocation(line: 621, column: 201, scope: !2233)
!2233 = distinct !DILexicalBlock(scope: !2229, file: !44, line: 621, column: 171)
!2234 = !DILocation(line: 621, column: 193, scope: !2233)
!2235 = !DILocation(line: 0, scope: !1090, inlinedAt: !2236)
!2236 = distinct !DILocation(line: 621, column: 173, scope: !2233)
!2237 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !2236)
!2238 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2236, atomGroup: 1, atomRank: 2)
!2239 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2236, atomGroup: 1, atomRank: 1)
!2240 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !2236)
!2241 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !2236)
!2242 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !2236)
!2243 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !2236, atomGroup: 2, atomRank: 2)
!2244 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !2236, atomGroup: 2, atomRank: 1)
!2245 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !2236, atomGroup: 5, atomRank: 2)
!2246 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !2236, atomGroup: 5, atomRank: 1)
!2247 = !DILocation(line: 364, column: 5, scope: !1090, inlinedAt: !2236)
!2248 = !DILocation(line: 365, column: 23, scope: !1090, inlinedAt: !2236)
!2249 = !DILocation(line: 365, column: 34, scope: !1090, inlinedAt: !2236)
!2250 = !DILocation(line: 365, column: 5, scope: !1090, inlinedAt: !2236)
!2251 = !DILocation(line: 366, column: 17, scope: !1090, inlinedAt: !2236)
!2252 = !DILocation(line: 366, column: 28, scope: !1090, inlinedAt: !2236)
!2253 = !DILocation(line: 366, column: 33, scope: !1090, inlinedAt: !2236)
!2254 = !DILocation(line: 366, column: 44, scope: !1090, inlinedAt: !2236)
!2255 = !DILocation(line: 366, column: 49, scope: !1090, inlinedAt: !2236)
!2256 = !DILocation(line: 366, column: 5, scope: !1090, inlinedAt: !2236)
!2257 = !DILocation(line: 621, column: 262, scope: !2230)
!2258 = !DILocation(line: 621, column: 254, scope: !2230)
!2259 = !DILocation(line: 621, column: 207, scope: !2233)
!2260 = !DILocation(line: 621, column: 225, scope: !2230)
!2261 = !DILocation(line: 621, column: 225, scope: !2230, atomGroup: 180, atomRank: 2)
!2262 = !DILocation(line: 621, column: 281, scope: !2230)
!2263 = !DILocation(line: 621, column: 273, scope: !2230)
!2264 = !DILocation(line: 621, column: 232, scope: !2230)
!2265 = !DILocation(line: 621, column: 287, scope: !2230)
!2266 = !DILocation(line: 621, scope: !2214, atomGroup: 173, atomRank: 1)
!2267 = !DILocation(line: 621, column: 117, scope: !2218, atomGroup: 181, atomRank: 2)
!2268 = !DILocation(line: 621, column: 101, scope: !2218)
!2269 = !DILocation(line: 621, column: 99, scope: !2218, atomGroup: 176, atomRank: 1)
!2270 = !DILocation(line: 621, column: 85, scope: !2214, atomGroup: 177, atomRank: 1)
!2271 = distinct !{!2271, !2272, !2273}
!2272 = !DILocation(line: 621, column: 85, scope: !2214)
!2273 = !DILocation(line: 621, column: 289, scope: !2214)
!2274 = !DILocation(line: 621, column: 45, scope: !2210, atomGroup: 183, atomRank: 2)
!2275 = !DILocation(line: 621, column: 25, scope: !2210)
!2276 = !DILocation(line: 621, column: 23, scope: !2210, atomGroup: 171, atomRank: 1)
!2277 = !DILocation(line: 621, column: 9, scope: !2187, atomGroup: 172, atomRank: 1)
!2278 = distinct !{!2278, !2279, !2280}
!2279 = !DILocation(line: 621, column: 9, scope: !2187)
!2280 = !DILocation(line: 621, column: 291, scope: !2187)
!2281 = !DILocation(line: 622, column: 9, scope: !2187)
!2282 = !DILocation(line: 623, column: 5, scope: !2187)
!2283 = !DILocation(line: 625, column: 21, scope: !2284)
!2284 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 625, column: 9)
!2285 = !DILocation(line: 625, column: 27, scope: !2284, atomGroup: 185, atomRank: 2)
!2286 = !DILocation(line: 625, column: 27, scope: !2284, atomGroup: 185, atomRank: 1)
!2287 = !DILocation(line: 627, column: 27, scope: !2288)
!2288 = distinct !DILexicalBlock(scope: !2284, file: !44, line: 625, column: 33)
!2289 = !DILocation(line: 627, column: 62, scope: !2288)
!2290 = !DILocation(line: 627, column: 26, scope: !2288)
!2291 = !DILocation(line: 627, column: 9, scope: !2288)
!2292 = !DILocation(line: 628, column: 9, scope: !2288)
!2293 = !DILocation(line: 629, column: 9, scope: !2288)
!2294 = !DILocation(line: 630, column: 28, scope: !2288)
!2295 = !DILocation(line: 630, column: 28, scope: !2288, atomGroup: 187, atomRank: 2)
!2296 = !DILocation(line: 631, column: 9, scope: !2288)
!2297 = !DILocation(line: 0, scope: !2196, inlinedAt: !2298)
!2298 = distinct !DILocation(line: 632, column: 9, scope: !2288)
!2299 = !DILocation(line: 677, column: 5, scope: !2196, inlinedAt: !2298)
!2300 = !DILocation(line: 677, column: 9, scope: !2196, inlinedAt: !2298, atomGroup: 1, atomRank: 1)
!2301 = distinct !DIAssignID()
!2302 = !DILocation(line: 685, column: 5, scope: !2196, inlinedAt: !2298)
!2303 = !DILocation(line: 686, column: 1, scope: !2196, inlinedAt: !2298)
!2304 = !DILocation(line: 633, column: 37, scope: !2305)
!2305 = distinct !DILexicalBlock(scope: !2288, file: !44, line: 633, column: 9)
!2306 = !DILocation(line: 633, column: 23, scope: !2305, atomGroup: 457, atomRank: 1)
!2307 = !DILocation(line: 633, column: 9, scope: !2288, atomGroup: 458, atomRank: 1)
!2308 = !DILocation(line: 633, column: 69, scope: !2309)
!2309 = distinct !DILexicalBlock(scope: !2305, file: !44, line: 633, column: 49)
!2310 = !DILocation(line: 633, column: 77, scope: !2309)
!2311 = !DILocation(line: 633, column: 77, scope: !2309, atomGroup: 192, atomRank: 2)
!2312 = !DILocation(line: 633, column: 109, scope: !2313)
!2313 = distinct !DILexicalBlock(scope: !2309, file: !44, line: 633, column: 85)
!2314 = !DILocation(line: 633, column: 99, scope: !2313, atomGroup: 455, atomRank: 1)
!2315 = !DILocation(line: 633, column: 85, scope: !2309, atomGroup: 456, atomRank: 1)
!2316 = !DILocation(line: 633, column: 131, scope: !2317)
!2317 = distinct !DILexicalBlock(scope: !2318, file: !44, line: 633, column: 127)
!2318 = distinct !DILexicalBlock(scope: !2313, file: !44, line: 633, column: 121)
!2319 = !DILocation(line: 633, column: 139, scope: !2317)
!2320 = !DILocation(line: 633, column: 127, scope: !2317)
!2321 = !DILocation(line: 633, column: 147, scope: !2317, atomGroup: 196, atomRank: 2)
!2322 = !DILocation(line: 633, column: 147, scope: !2317, atomGroup: 196, atomRank: 1)
!2323 = !DILocation(line: 633, column: 165, scope: !2324, atomGroup: 197, atomRank: 2)
!2324 = distinct !DILexicalBlock(scope: !2325, file: !44, line: 633, column: 159)
!2325 = distinct !DILexicalBlock(scope: !2317, file: !44, line: 633, column: 153)
!2326 = !DILocation(line: 633, column: 165, scope: !2324, atomGroup: 197, atomRank: 1)
!2327 = !DILocation(line: 633, column: 201, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2324, file: !44, line: 633, column: 171)
!2329 = !DILocation(line: 633, column: 193, scope: !2328)
!2330 = !DILocation(line: 0, scope: !1090, inlinedAt: !2331)
!2331 = distinct !DILocation(line: 633, column: 173, scope: !2328)
!2332 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !2331)
!2333 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2331, atomGroup: 1, atomRank: 2)
!2334 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2331, atomGroup: 1, atomRank: 1)
!2335 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !2331)
!2336 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !2331)
!2337 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !2331)
!2338 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !2331, atomGroup: 2, atomRank: 2)
!2339 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !2331, atomGroup: 2, atomRank: 1)
!2340 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !2331, atomGroup: 5, atomRank: 2)
!2341 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !2331, atomGroup: 5, atomRank: 1)
!2342 = !DILocation(line: 364, column: 5, scope: !1090, inlinedAt: !2331)
!2343 = !DILocation(line: 365, column: 23, scope: !1090, inlinedAt: !2331)
!2344 = !DILocation(line: 365, column: 34, scope: !1090, inlinedAt: !2331)
!2345 = !DILocation(line: 365, column: 5, scope: !1090, inlinedAt: !2331)
!2346 = !DILocation(line: 366, column: 17, scope: !1090, inlinedAt: !2331)
!2347 = !DILocation(line: 366, column: 28, scope: !1090, inlinedAt: !2331)
!2348 = !DILocation(line: 366, column: 33, scope: !1090, inlinedAt: !2331)
!2349 = !DILocation(line: 366, column: 44, scope: !1090, inlinedAt: !2331)
!2350 = !DILocation(line: 366, column: 49, scope: !1090, inlinedAt: !2331)
!2351 = !DILocation(line: 366, column: 5, scope: !1090, inlinedAt: !2331)
!2352 = !DILocation(line: 633, column: 262, scope: !2325)
!2353 = !DILocation(line: 633, column: 254, scope: !2325)
!2354 = !DILocation(line: 633, column: 207, scope: !2328)
!2355 = !DILocation(line: 633, column: 225, scope: !2325)
!2356 = !DILocation(line: 633, column: 225, scope: !2325, atomGroup: 198, atomRank: 2)
!2357 = !DILocation(line: 633, column: 281, scope: !2325)
!2358 = !DILocation(line: 633, column: 273, scope: !2325)
!2359 = !DILocation(line: 633, column: 232, scope: !2325)
!2360 = !DILocation(line: 633, column: 287, scope: !2325)
!2361 = !DILocation(line: 633, scope: !2309, atomGroup: 191, atomRank: 1)
!2362 = !DILocation(line: 633, column: 117, scope: !2313, atomGroup: 199, atomRank: 2)
!2363 = !DILocation(line: 633, column: 101, scope: !2313)
!2364 = !DILocation(line: 633, column: 99, scope: !2313, atomGroup: 194, atomRank: 1)
!2365 = !DILocation(line: 633, column: 85, scope: !2309, atomGroup: 195, atomRank: 1)
!2366 = distinct !{!2366, !2367, !2368}
!2367 = !DILocation(line: 633, column: 85, scope: !2309)
!2368 = !DILocation(line: 633, column: 289, scope: !2309)
!2369 = !DILocation(line: 633, column: 45, scope: !2305, atomGroup: 201, atomRank: 2)
!2370 = !DILocation(line: 633, column: 25, scope: !2305)
!2371 = !DILocation(line: 633, column: 23, scope: !2305, atomGroup: 189, atomRank: 1)
!2372 = !DILocation(line: 633, column: 9, scope: !2288, atomGroup: 190, atomRank: 1)
!2373 = distinct !{!2373, !2374, !2375}
!2374 = !DILocation(line: 633, column: 9, scope: !2288)
!2375 = !DILocation(line: 633, column: 291, scope: !2288)
!2376 = !DILocation(line: 634, column: 9, scope: !2288)
!2377 = !DILocation(line: 635, column: 5, scope: !2288)
!2378 = !DILocation(line: 637, column: 21, scope: !2379)
!2379 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 637, column: 9)
!2380 = !DILocation(line: 637, column: 27, scope: !2379, atomGroup: 203, atomRank: 2)
!2381 = !DILocation(line: 637, column: 27, scope: !2379, atomGroup: 203, atomRank: 1)
!2382 = !DILocation(line: 639, column: 27, scope: !2383)
!2383 = distinct !DILexicalBlock(scope: !2379, file: !44, line: 637, column: 33)
!2384 = !DILocation(line: 639, column: 62, scope: !2383)
!2385 = !DILocation(line: 639, column: 26, scope: !2383)
!2386 = !DILocation(line: 639, column: 9, scope: !2383)
!2387 = !DILocation(line: 640, column: 9, scope: !2383)
!2388 = !DILocation(line: 641, column: 9, scope: !2383)
!2389 = !DILocation(line: 642, column: 28, scope: !2383)
!2390 = !DILocation(line: 642, column: 28, scope: !2383, atomGroup: 205, atomRank: 2)
!2391 = !DILocation(line: 0, scope: !2196, inlinedAt: !2392)
!2392 = distinct !DILocation(line: 643, column: 9, scope: !2383)
!2393 = !DILocation(line: 677, column: 5, scope: !2196, inlinedAt: !2392)
!2394 = !DILocation(line: 677, column: 9, scope: !2196, inlinedAt: !2392, atomGroup: 1, atomRank: 1)
!2395 = distinct !DIAssignID()
!2396 = !DILocation(line: 685, column: 5, scope: !2196, inlinedAt: !2392)
!2397 = !DILocation(line: 686, column: 1, scope: !2196, inlinedAt: !2392)
!2398 = !DILocation(line: 644, column: 37, scope: !2399)
!2399 = distinct !DILexicalBlock(scope: !2383, file: !44, line: 644, column: 9)
!2400 = !DILocation(line: 644, column: 23, scope: !2399, atomGroup: 461, atomRank: 1)
!2401 = !DILocation(line: 644, column: 9, scope: !2383, atomGroup: 462, atomRank: 1)
!2402 = !DILocation(line: 644, column: 69, scope: !2403)
!2403 = distinct !DILexicalBlock(scope: !2399, file: !44, line: 644, column: 49)
!2404 = !DILocation(line: 644, column: 77, scope: !2403)
!2405 = !DILocation(line: 644, column: 77, scope: !2403, atomGroup: 210, atomRank: 2)
!2406 = !DILocation(line: 644, column: 109, scope: !2407)
!2407 = distinct !DILexicalBlock(scope: !2403, file: !44, line: 644, column: 85)
!2408 = !DILocation(line: 644, column: 99, scope: !2407, atomGroup: 459, atomRank: 1)
!2409 = !DILocation(line: 644, column: 85, scope: !2403, atomGroup: 460, atomRank: 1)
!2410 = !DILocation(line: 644, column: 131, scope: !2411)
!2411 = distinct !DILexicalBlock(scope: !2412, file: !44, line: 644, column: 127)
!2412 = distinct !DILexicalBlock(scope: !2407, file: !44, line: 644, column: 121)
!2413 = !DILocation(line: 644, column: 139, scope: !2411)
!2414 = !DILocation(line: 644, column: 127, scope: !2411)
!2415 = !DILocation(line: 644, column: 147, scope: !2411, atomGroup: 214, atomRank: 2)
!2416 = !DILocation(line: 644, column: 147, scope: !2411, atomGroup: 214, atomRank: 1)
!2417 = !DILocation(line: 644, column: 165, scope: !2418, atomGroup: 215, atomRank: 2)
!2418 = distinct !DILexicalBlock(scope: !2419, file: !44, line: 644, column: 159)
!2419 = distinct !DILexicalBlock(scope: !2411, file: !44, line: 644, column: 153)
!2420 = !DILocation(line: 644, column: 165, scope: !2418, atomGroup: 215, atomRank: 1)
!2421 = !DILocation(line: 644, column: 201, scope: !2422)
!2422 = distinct !DILexicalBlock(scope: !2418, file: !44, line: 644, column: 171)
!2423 = !DILocation(line: 644, column: 193, scope: !2422)
!2424 = !DILocation(line: 0, scope: !1090, inlinedAt: !2425)
!2425 = distinct !DILocation(line: 644, column: 173, scope: !2422)
!2426 = !DILocation(line: 359, column: 9, scope: !1097, inlinedAt: !2425)
!2427 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2425, atomGroup: 1, atomRank: 2)
!2428 = !DILocation(line: 359, column: 26, scope: !1097, inlinedAt: !2425, atomGroup: 1, atomRank: 1)
!2429 = !DILocation(line: 360, column: 13, scope: !1101, inlinedAt: !2425)
!2430 = !DILocation(line: 360, column: 24, scope: !1101, inlinedAt: !2425)
!2431 = !DILocation(line: 360, column: 29, scope: !1101, inlinedAt: !2425)
!2432 = !DILocation(line: 360, column: 35, scope: !1101, inlinedAt: !2425, atomGroup: 2, atomRank: 2)
!2433 = !DILocation(line: 360, column: 41, scope: !1101, inlinedAt: !2425, atomGroup: 2, atomRank: 1)
!2434 = !DILocation(line: 361, column: 40, scope: !1108, inlinedAt: !2425, atomGroup: 5, atomRank: 2)
!2435 = !DILocation(line: 361, column: 46, scope: !1108, inlinedAt: !2425, atomGroup: 5, atomRank: 1)
!2436 = !DILocation(line: 364, column: 5, scope: !1090, inlinedAt: !2425)
!2437 = !DILocation(line: 365, column: 23, scope: !1090, inlinedAt: !2425)
!2438 = !DILocation(line: 365, column: 34, scope: !1090, inlinedAt: !2425)
!2439 = !DILocation(line: 365, column: 5, scope: !1090, inlinedAt: !2425)
!2440 = !DILocation(line: 366, column: 17, scope: !1090, inlinedAt: !2425)
!2441 = !DILocation(line: 366, column: 28, scope: !1090, inlinedAt: !2425)
!2442 = !DILocation(line: 366, column: 33, scope: !1090, inlinedAt: !2425)
!2443 = !DILocation(line: 366, column: 44, scope: !1090, inlinedAt: !2425)
!2444 = !DILocation(line: 366, column: 49, scope: !1090, inlinedAt: !2425)
!2445 = !DILocation(line: 366, column: 5, scope: !1090, inlinedAt: !2425)
!2446 = !DILocation(line: 644, column: 262, scope: !2419)
!2447 = !DILocation(line: 644, column: 254, scope: !2419)
!2448 = !DILocation(line: 644, column: 207, scope: !2422)
!2449 = !DILocation(line: 644, column: 225, scope: !2419)
!2450 = !DILocation(line: 644, column: 225, scope: !2419, atomGroup: 216, atomRank: 2)
!2451 = !DILocation(line: 644, column: 281, scope: !2419)
!2452 = !DILocation(line: 644, column: 273, scope: !2419)
!2453 = !DILocation(line: 644, column: 232, scope: !2419)
!2454 = !DILocation(line: 644, column: 287, scope: !2419)
!2455 = !DILocation(line: 644, scope: !2403, atomGroup: 209, atomRank: 1)
!2456 = !DILocation(line: 644, column: 117, scope: !2407, atomGroup: 217, atomRank: 2)
!2457 = !DILocation(line: 644, column: 101, scope: !2407)
!2458 = !DILocation(line: 644, column: 99, scope: !2407, atomGroup: 212, atomRank: 1)
!2459 = !DILocation(line: 644, column: 85, scope: !2403, atomGroup: 213, atomRank: 1)
!2460 = distinct !{!2460, !2461, !2462}
!2461 = !DILocation(line: 644, column: 85, scope: !2403)
!2462 = !DILocation(line: 644, column: 289, scope: !2403)
!2463 = !DILocation(line: 644, column: 45, scope: !2399, atomGroup: 219, atomRank: 2)
!2464 = !DILocation(line: 644, column: 25, scope: !2399)
!2465 = !DILocation(line: 644, column: 23, scope: !2399, atomGroup: 207, atomRank: 1)
!2466 = !DILocation(line: 644, column: 9, scope: !2383, atomGroup: 208, atomRank: 1)
!2467 = distinct !{!2467, !2468, !2469}
!2468 = !DILocation(line: 644, column: 9, scope: !2383)
!2469 = !DILocation(line: 644, column: 291, scope: !2383)
!2470 = !DILocation(line: 645, column: 9, scope: !2383)
!2471 = !DILocation(line: 646, column: 5, scope: !2383)
!2472 = !DILocation(line: 648, column: 9, scope: !2473)
!2473 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 648, column: 9)
!2474 = !DILocation(line: 648, column: 26, scope: !2473, atomGroup: 221, atomRank: 2)
!2475 = !DILocation(line: 648, column: 26, scope: !2473, atomGroup: 221, atomRank: 1)
!2476 = !DILocation(line: 649, column: 44, scope: !2477)
!2477 = distinct !DILexicalBlock(scope: !2473, file: !44, line: 648, column: 32)
!2478 = !DILocation(line: 649, column: 17, scope: !2477, atomGroup: 222, atomRank: 2)
!2479 = !DILocation(line: 650, column: 5, scope: !2477)
!2480 = !DILocation(line: 651, column: 5, scope: !1389)
!2481 = !DILocation(line: 652, column: 15, scope: !2482, atomGroup: 223, atomRank: 2)
!2482 = distinct !DILexicalBlock(scope: !1389, file: !44, line: 652, column: 9)
!2483 = !DILocation(line: 652, column: 15, scope: !2482, atomGroup: 223, atomRank: 1)
!2484 = !DILocation(line: 0, scope: !1165, inlinedAt: !2485)
!2485 = distinct !DILocation(line: 653, column: 9, scope: !2486)
!2486 = distinct !DILexicalBlock(scope: !2482, file: !44, line: 652, column: 21)
!2487 = !DILocation(line: 659, column: 5, scope: !1165, inlinedAt: !2485)
!2488 = !DILocation(line: 659, column: 19, scope: !1165, inlinedAt: !2485, atomGroup: 1, atomRank: 1)
!2489 = distinct !DIAssignID()
!2490 = !DILocation(line: 659, column: 19, scope: !1165, inlinedAt: !2485)
!2491 = distinct !DIAssignID()
!2492 = distinct !DIAssignID()
!2493 = distinct !DIAssignID()
!2494 = distinct !DIAssignID()
!2495 = distinct !DIAssignID()
!2496 = distinct !DIAssignID()
!2497 = distinct !DIAssignID()
!2498 = !DILocation(line: 662, column: 16, scope: !1165, inlinedAt: !2485)
!2499 = !DILocation(line: 662, column: 22, scope: !1165, inlinedAt: !2485)
!2500 = !DILocation(line: 662, column: 9, scope: !1165, inlinedAt: !2485)
!2501 = !DILocation(line: 662, column: 9, scope: !1165, inlinedAt: !2485, atomGroup: 1, atomRank: 2)
!2502 = distinct !DIAssignID()
!2503 = distinct !DIAssignID()
!2504 = distinct !DIAssignID()
!2505 = distinct !DIAssignID()
!2506 = distinct !DIAssignID()
!2507 = distinct !DIAssignID()
!2508 = distinct !DIAssignID()
!2509 = distinct !DIAssignID()
!2510 = distinct !DIAssignID()
!2511 = distinct !DIAssignID()
!2512 = distinct !DIAssignID()
!2513 = distinct !DIAssignID()
!2514 = distinct !DIAssignID()
!2515 = distinct !DIAssignID()
!2516 = distinct !DIAssignID()
!2517 = distinct !DIAssignID()
!2518 = distinct !DIAssignID()
!2519 = distinct !DIAssignID()
!2520 = distinct !DIAssignID()
!2521 = distinct !DIAssignID()
!2522 = distinct !DIAssignID()
!2523 = distinct !DIAssignID()
!2524 = distinct !DIAssignID()
!2525 = distinct !DIAssignID()
!2526 = distinct !DIAssignID()
!2527 = distinct !DIAssignID()
!2528 = distinct !DIAssignID()
!2529 = distinct !DIAssignID()
!2530 = distinct !DIAssignID()
!2531 = distinct !DIAssignID()
!2532 = distinct !DIAssignID()
!2533 = distinct !DIAssignID()
!2534 = !DILocation(line: 672, column: 5, scope: !1165, inlinedAt: !2485)
!2535 = !DILocation(line: 673, column: 1, scope: !1165, inlinedAt: !2485)
!2536 = !DILocation(line: 654, column: 5, scope: !2486)
!2537 = !DILocation(line: 655, column: 1, scope: !1389)
!2538 = !DILocation(line: 655, column: 1, scope: !1389, atomGroup: 224, atomRank: 1)
!2539 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !44, file: !44, line: 456, type: !2540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2540 = !DISubroutineType(types: !2541)
!2541 = !{!16, !1421}
!2542 = !DISubprogram(name: "BtlStage_GetRadius", scope: !44, file: !44, line: 457, type: !2543, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2543 = !DISubroutineType(types: !2544)
!2544 = !{!23}
!2545 = !DISubprogram(name: "__fpclassifyf", scope: !2546, file: !2546, line: 398, type: !2547, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2546 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!2547 = !DISubroutineType(types: !2548)
!2548 = !{!16, !23}
!2549 = !DISubprogram(name: "Port_fabsf", scope: !2546, file: !2546, line: 192, type: !2550, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2550 = !DISubroutineType(types: !2551)
!2551 = !{!23, !23}
!2552 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !44, file: !44, line: 458, type: !2553, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!2553 = !DISubroutineType(types: !2554)
!2554 = !{!16}
!2555 = !DISubprogram(name: "Port_GsMarker", scope: !44, file: !44, line: 456, type: !2556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2556 = !DISubroutineType(types: !2557)
!2557 = !{null, !16}
!2558 = !DISubprogram(name: "Vu1Pkt_LoadProg4", scope: !11, file: !11, line: 78, type: !512, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2559 = !DISubprogram(name: "Dma_AddZbuf", scope: !1125, file: !1125, line: 155, type: !2560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2560 = !DISubroutineType(types: !2561)
!2561 = !{null, !15, !15}
!2562 = distinct !DISubprogram(name: "td_group_call4", scope: !44, file: !44, line: 342, type: !2563, scopeLine: 342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2565, keyInstructions: true)
!2563 = !DISubroutineType(types: !2564)
!2564 = !{null, !38, !39, !16, !39}
!2565 = !{!2566, !2567, !2568, !2569, !2570}
!2566 = !DILocalVariable(name: "chain", arg: 1, scope: !2562, file: !44, line: 342, type: !38)
!2567 = !DILocalVariable(name: "index", arg: 2, scope: !2562, file: !44, line: 342, type: !39)
!2568 = !DILocalVariable(name: "group", arg: 3, scope: !2562, file: !44, line: 342, type: !16)
!2569 = !DILocalVariable(name: "texture", arg: 4, scope: !2562, file: !44, line: 342, type: !39)
!2570 = !DILocalVariable(name: "liquid", scope: !2562, file: !44, line: 344, type: !16)
!2571 = !DILocation(line: 0, scope: !2562)
!2572 = !DILocation(line: 344, column: 18, scope: !2562)
!2573 = !DILocation(line: 344, column: 18, scope: !2562, atomGroup: 2, atomRank: 2)
!2574 = !DILocation(line: 344, column: 32, scope: !2562, atomGroup: 2, atomRank: 1)
!2575 = !DILocation(line: 344, column: 36, scope: !2562)
!2576 = !DILocation(line: 344, column: 55, scope: !2562, atomGroup: 3, atomRank: 2)
!2577 = !DILocation(line: 344, column: 59, scope: !2562, atomGroup: 3, atomRank: 1)
!2578 = !DILocation(line: 0, scope: !1586, inlinedAt: !2579)
!2579 = distinct !DILocation(line: 344, column: 62, scope: !2562)
!2580 = !DILocation(line: 318, column: 18, scope: !1586, inlinedAt: !2579, atomGroup: 2, atomRank: 2)
!2581 = !DILocation(line: 318, column: 23, scope: !1586, inlinedAt: !2579, atomGroup: 2, atomRank: 1)
!2582 = !DILocation(line: 345, column: 9, scope: !2583, atomGroup: 4, atomRank: 1)
!2583 = distinct !DILexicalBlock(scope: !2562, file: !44, line: 345, column: 9)
!2584 = !DILocation(line: 345, column: 17, scope: !2583)
!2585 = !DILocation(line: 346, column: 15, scope: !2586, atomGroup: 5, atomRank: 2)
!2586 = distinct !DILexicalBlock(scope: !2562, file: !44, line: 346, column: 9)
!2587 = !DILocation(line: 346, column: 22, scope: !2586, atomGroup: 5, atomRank: 1)
!2588 = !DILocation(line: 346, column: 25, scope: !2586)
!2589 = !DILocation(line: 346, column: 25, scope: !2586, atomGroup: 6, atomRank: 2)
!2590 = !DILocation(line: 346, column: 22, scope: !2586, atomGroup: 6, atomRank: 1)
!2591 = !DILocalVariable(name: "chain", arg: 1, scope: !2592, file: !44, line: 336, type: !38)
!2592 = distinct !DISubprogram(name: "td_stage_call4", scope: !44, file: !44, line: 336, type: !2593, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2595, keyInstructions: true)
!2593 = !DISubroutineType(types: !2594)
!2594 = !{null, !38}
!2595 = !{!2591}
!2596 = !DILocation(line: 0, scope: !2592, inlinedAt: !2597)
!2597 = distinct !DILocation(line: 346, column: 45, scope: !2586)
!2598 = !DILocation(line: 336, column: 70, scope: !2592, inlinedAt: !2597)
!2599 = !DILocation(line: 336, column: 92, scope: !2592, inlinedAt: !2597)
!2600 = !DILocation(line: 336, column: 116, scope: !2592, inlinedAt: !2597)
!2601 = !DILocation(line: 346, column: 45, scope: !2586)
!2602 = !DILocation(line: 347, column: 10, scope: !2586)
!2603 = !DILocation(line: 348, column: 9, scope: !2604, atomGroup: 7, atomRank: 1)
!2604 = distinct !DILexicalBlock(scope: !2562, file: !44, line: 348, column: 9)
!2605 = !DILocation(line: 348, column: 17, scope: !2604)
!2606 = !DILocation(line: 349, column: 1, scope: !2562, atomGroup: 8, atomRank: 1)
!2607 = !DISubprogram(name: "EftStageScroll_Draw", scope: !44, file: !44, line: 54, type: !251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2608 = distinct !DIAssignID()
!2609 = !DILocation(line: 0, scope: !1864)
!2610 = !DILocation(line: 690, column: 5, scope: !1864)
!2611 = !DILocation(line: 690, column: 9, scope: !1864, atomGroup: 1, atomRank: 1)
!2612 = distinct !DIAssignID()
!2613 = !DILocation(line: 696, column: 5, scope: !1864)
!2614 = !DILocation(line: 697, column: 1, scope: !1864)
!2615 = !DILocation(line: 697, column: 1, scope: !1864, atomGroup: 2, atomRank: 1)
!2616 = !DISubprogram(name: "Port_StoryCh9PodMatrix", scope: !44, file: !44, line: 443, type: !2617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2617 = !DISubroutineType(types: !2618)
!2618 = !{!16, !2619, !2619}
!2619 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1406, size: 64)
!2620 = !DISubprogram(name: "Vu1Pkt_LoadProg4Prop", scope: !11, file: !11, line: 80, type: !2621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2621 = !DISubroutineType(types: !2622)
!2622 = !{null, !514, !514}
!2623 = !DISubprogram(name: "Vu1Pkt_CallProg4", scope: !11, file: !11, line: 77, type: !2593, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2624 = !DISubprogram(name: "Dma_AddFillRect", scope: !1125, file: !1125, line: 158, type: !2625, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2625 = !DISubroutineType(types: !2626)
!2626 = !{null, !15, !15, !15, !15, !38}
!2627 = distinct !DIAssignID()
!2628 = !DILocation(line: 0, scope: !2196)
!2629 = !DILocation(line: 677, column: 5, scope: !2196)
!2630 = !DILocation(line: 677, column: 9, scope: !2196, atomGroup: 1, atomRank: 1)
!2631 = distinct !DIAssignID()
!2632 = !DILocation(line: 685, column: 5, scope: !2196)
!2633 = !DILocation(line: 686, column: 1, scope: !2196)
!2634 = !DILocation(line: 686, column: 1, scope: !2196, atomGroup: 2, atomRank: 1)
!2635 = !DISubprogram(name: "Dma_AddData", scope: !1125, file: !1125, line: 120, type: !2636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2636 = !DISubroutineType(types: !2637)
!2637 = !{null, !514, !15}
!2638 = distinct !DISubprogram(name: "Port_GroundMaterialReset", scope: !44, file: !44, line: 743, type: !251, scopeLine: 743, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2639 = !DILocation(line: 743, column: 50, scope: !2638, atomGroup: 1, atomRank: 1)
!2640 = !DILocation(line: 743, column: 68, scope: !2638, atomGroup: 2, atomRank: 1)
!2641 = !DILocation(line: 743, column: 87, scope: !2638, atomGroup: 3, atomRank: 1)
!2642 = !DILocation(line: 743, column: 100, scope: !2638, atomGroup: 4, atomRank: 1)
!2643 = !DILocation(line: 743, column: 103, scope: !2638, atomGroup: 5, atomRank: 1)
!2644 = distinct !DISubprogram(name: "Port_GroundStageMaterial", scope: !44, file: !44, line: 760, type: !2645, scopeLine: 760, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2647, keyInstructions: true)
!2645 = !DISubroutineType(types: !2646)
!2646 = !{!16, !16}
!2647 = !{!2648, !2649}
!2648 = !DILocalVariable(name: "stage", arg: 1, scope: !2644, file: !44, line: 760, type: !16)
!2649 = !DILocalVariable(name: "p", scope: !2644, file: !44, line: 760, type: !148)
!2650 = !DILocation(line: 0, scope: !2644)
!2651 = !DILocation(line: 760, column: 81, scope: !2644, atomGroup: 1, atomRank: 3)
!2652 = !DILocation(line: 760, column: 81, scope: !2644, atomGroup: 1, atomRank: 2)
!2653 = !DILocation(line: 760, column: 115, scope: !2644, atomGroup: 3, atomRank: 2)
!2654 = !DILocation(line: 760, column: 115, scope: !2644, atomGroup: 3, atomRank: 1)
!2655 = !DILocation(line: 760, column: 120, scope: !2644)
!2656 = !DILocation(line: 760, column: 115, scope: !2644)
!2657 = !DILocation(line: 760, column: 115, scope: !2644, atomGroup: 4, atomRank: 2)
!2658 = !DILocation(line: 760, column: 108, scope: !2644, atomGroup: 4, atomRank: 1)
!2659 = distinct !DISubprogram(name: "gc_material_profile", scope: !44, file: !44, line: 752, type: !2660, scopeLine: 752, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2663, keyInstructions: true)
!2660 = !DISubroutineType(types: !2661)
!2661 = !{!2662, !16}
!2662 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 64)
!2663 = !{!2664, !2665, !2666, !2667, !2668, !2669}
!2664 = !DILocalVariable(name: "stage", arg: 1, scope: !2659, file: !44, line: 752, type: !16)
!2665 = !DILocalVariable(name: "t", scope: !2659, file: !44, line: 752, type: !112)
!2666 = !DILocalVariable(name: "sig", scope: !2659, file: !44, line: 752, type: !38)
!2667 = !DILocalVariable(name: "i", scope: !2659, file: !44, line: 752, type: !16)
!2668 = !DILocalVariable(name: "arena", scope: !2659, file: !44, line: 752, type: !16)
!2669 = !DILocalVariable(name: "p", scope: !2670, file: !44, line: 757, type: !148)
!2670 = distinct !DILexicalBlock(scope: !2671, file: !44, line: 757, column: 71)
!2671 = distinct !DILexicalBlock(scope: !2659, file: !44, line: 757, column: 2)
!2672 = !DILocation(line: 0, scope: !2659)
!2673 = !DILocation(line: 753, column: 6, scope: !2674)
!2674 = distinct !DILexicalBlock(scope: !2659, file: !44, line: 753, column: 5)
!2675 = !DILocation(line: 753, column: 6, scope: !2674, atomGroup: 1, atomRank: 2)
!2676 = !DILocation(line: 753, column: 15, scope: !2674, atomGroup: 1, atomRank: 1)
!2677 = !DILocation(line: 753, column: 29, scope: !2674)
!2678 = !DILocation(line: 753, column: 34, scope: !2674)
!2679 = !DILocation(line: 753, column: 34, scope: !2674, atomGroup: 2, atomRank: 2)
!2680 = !DILocation(line: 753, column: 37, scope: !2674, atomGroup: 2, atomRank: 1)
!2681 = !DILocation(line: 753, column: 51, scope: !2674)
!2682 = !DILocation(line: 753, column: 40, scope: !2674, atomGroup: 3, atomRank: 2)
!2683 = !DILocation(line: 753, column: 54, scope: !2674, atomGroup: 3, atomRank: 1)
!2684 = !DILocation(line: 753, column: 73, scope: !2674)
!2685 = !DILocation(line: 753, column: 57, scope: !2674, atomGroup: 4, atomRank: 2)
!2686 = !DILocation(line: 753, column: 54, scope: !2674, atomGroup: 4, atomRank: 1)
!2687 = !DILocation(line: 754, column: 25, scope: !2688)
!2688 = distinct !DILexicalBlock(scope: !2659, file: !44, line: 754, column: 22)
!2689 = !DILocation(line: 754, column: 32, scope: !2688, atomGroup: 7, atomRank: 1)
!2690 = !DILocation(line: 755, column: 5, scope: !2691)
!2691 = distinct !DILexicalBlock(scope: !2659, file: !44, line: 755, column: 5)
!2692 = !DILocation(line: 755, column: 18, scope: !2691, atomGroup: 10, atomRank: 2)
!2693 = !DILocation(line: 755, column: 21, scope: !2691, atomGroup: 10, atomRank: 1)
!2694 = !DILocation(line: 755, column: 80, scope: !2691, atomGroup: 13, atomRank: 3)
!2695 = !DILocation(line: 755, column: 80, scope: !2691, atomGroup: 13, atomRank: 2)
!2696 = !DILocation(line: 755, column: 73, scope: !2691, atomGroup: 13, atomRank: 1)
!2697 = !DILocation(line: 756, column: 15, scope: !2659, atomGroup: 14, atomRank: 1)
!2698 = !DILocation(line: 756, column: 33, scope: !2659, atomGroup: 15, atomRank: 1)
!2699 = !DILocation(line: 756, column: 55, scope: !2659, atomGroup: 16, atomRank: 1)
!2700 = !DILocation(line: 756, column: 75, scope: !2659, atomGroup: 17, atomRank: 1)
!2701 = !DILocalVariable(name: "t", arg: 1, scope: !2702, file: !44, line: 745, type: !595)
!2702 = distinct !DISubprogram(name: "gc_material_signature", scope: !44, file: !44, line: 745, type: !2703, scopeLine: 745, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2705, keyInstructions: true)
!2703 = !DISubroutineType(types: !2704)
!2704 = !{!38, !595}
!2705 = !{!2701, !2706, !2707, !2708, !2709, !2712}
!2706 = !DILocalVariable(name: "h", scope: !2702, file: !44, line: 745, type: !38)
!2707 = !DILocalVariable(name: "i", scope: !2702, file: !44, line: 745, type: !16)
!2708 = !DILocalVariable(name: "j", scope: !2702, file: !44, line: 745, type: !16)
!2709 = !DILocalVariable(name: "e", scope: !2710, file: !44, line: 746, type: !124)
!2710 = distinct !DILexicalBlock(scope: !2711, file: !44, line: 746, column: 25)
!2711 = distinct !DILexicalBlock(scope: !2702, file: !44, line: 746, column: 2)
!2712 = !DILocalVariable(name: "p", scope: !2710, file: !44, line: 746, type: !5)
!2713 = !DILocation(line: 0, scope: !2702, inlinedAt: !2714)
!2714 = distinct !DILocation(line: 756, column: 82, scope: !2659)
!2715 = !DILocalVariable(name: "h", arg: 1, scope: !2716, file: !44, line: 744, type: !38)
!2716 = distinct !DISubprogram(name: "gc_material_mix", scope: !44, file: !44, line: 744, type: !2717, scopeLine: 744, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2719, keyInstructions: true)
!2717 = !DISubroutineType(types: !2718)
!2718 = !{!38, !38, !38}
!2719 = !{!2715, !2720}
!2720 = !DILocalVariable(name: "v", arg: 2, scope: !2716, file: !44, line: 744, type: !38)
!2721 = !DILocation(line: 0, scope: !2716, inlinedAt: !2722)
!2722 = distinct !DILocation(line: 745, column: 51, scope: !2702, inlinedAt: !2714)
!2723 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2722)
!2724 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2722, atomGroup: 1, atomRank: 2)
!2725 = !DILocation(line: 756, column: 104, scope: !2659)
!2726 = !DILocation(line: 746, column: 2, scope: !2702, inlinedAt: !2714, atomGroup: 469, atomRank: 1)
!2727 = !DILocation(line: 746, column: 54, scope: !2710, inlinedAt: !2714, atomGroup: 5, atomRank: 2)
!2728 = !DILocation(line: 0, scope: !2710, inlinedAt: !2714)
!2729 = !DILocation(line: 747, column: 25, scope: !2710, inlinedAt: !2714)
!2730 = !DILocation(line: 0, scope: !2716, inlinedAt: !2731)
!2731 = distinct !DILocation(line: 747, column: 4, scope: !2710, inlinedAt: !2714)
!2732 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2731)
!2733 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2731, atomGroup: 1, atomRank: 2)
!2734 = !DILocation(line: 747, column: 57, scope: !2710, inlinedAt: !2714)
!2735 = !DILocation(line: 0, scope: !2716, inlinedAt: !2736)
!2736 = distinct !DILocation(line: 747, column: 36, scope: !2710, inlinedAt: !2714)
!2737 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2736)
!2738 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2736, atomGroup: 1, atomRank: 2)
!2739 = !DILocation(line: 747, column: 90, scope: !2710, inlinedAt: !2714)
!2740 = !DILocation(line: 0, scope: !2716, inlinedAt: !2741)
!2741 = distinct !DILocation(line: 747, column: 69, scope: !2710, inlinedAt: !2714)
!2742 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2741)
!2743 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2741, atomGroup: 1, atomRank: 2)
!2744 = !DILocation(line: 747, column: 122, scope: !2710, inlinedAt: !2714)
!2745 = !DILocation(line: 0, scope: !2716, inlinedAt: !2746)
!2746 = distinct !DILocation(line: 747, column: 101, scope: !2710, inlinedAt: !2714)
!2747 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2746)
!2748 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2746, atomGroup: 1, atomRank: 2)
!2749 = !DILocation(line: 747, column: 154, scope: !2710, inlinedAt: !2714)
!2750 = !DILocation(line: 0, scope: !2716, inlinedAt: !2751)
!2751 = distinct !DILocation(line: 747, column: 133, scope: !2710, inlinedAt: !2714)
!2752 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2751)
!2753 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2751, atomGroup: 1, atomRank: 2)
!2754 = !DILocation(line: 747, column: 185, scope: !2710, inlinedAt: !2714)
!2755 = !DILocation(line: 0, scope: !2716, inlinedAt: !2756)
!2756 = distinct !DILocation(line: 747, column: 164, scope: !2710, inlinedAt: !2714)
!2757 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2756)
!2758 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2756, atomGroup: 1, atomRank: 2)
!2759 = !DILocation(line: 747, column: 222, scope: !2710, inlinedAt: !2714)
!2760 = !DILocation(line: 747, column: 214, scope: !2710, inlinedAt: !2714)
!2761 = !DILocation(line: 0, scope: !2716, inlinedAt: !2762)
!2762 = distinct !DILocation(line: 747, column: 196, scope: !2710, inlinedAt: !2714)
!2763 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2762)
!2764 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2762, atomGroup: 1, atomRank: 2)
!2765 = !DILocation(line: 747, column: 261, scope: !2710, inlinedAt: !2714)
!2766 = !DILocation(line: 747, column: 248, scope: !2710, inlinedAt: !2714)
!2767 = !DILocation(line: 0, scope: !2716, inlinedAt: !2768)
!2768 = distinct !DILocation(line: 747, column: 230, scope: !2710, inlinedAt: !2714)
!2769 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2768)
!2770 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2768, atomGroup: 1, atomRank: 2)
!2771 = !DILocation(line: 748, column: 8, scope: !2772, inlinedAt: !2714)
!2772 = distinct !DILexicalBlock(scope: !2710, file: !44, line: 748, column: 5)
!2773 = !DILocation(line: 748, column: 5, scope: !2772, inlinedAt: !2714, atomGroup: 14, atomRank: 2)
!2774 = !DILocation(line: 748, column: 15, scope: !2772, inlinedAt: !2714, atomGroup: 14, atomRank: 1)
!2775 = !DILocation(line: 748, column: 20, scope: !2772, inlinedAt: !2714)
!2776 = !DILocation(line: 748, column: 17, scope: !2772, inlinedAt: !2714, atomGroup: 15, atomRank: 2)
!2777 = !DILocation(line: 748, column: 24, scope: !2772, inlinedAt: !2714, atomGroup: 15, atomRank: 1)
!2778 = !DILocation(line: 748, column: 75, scope: !2779, inlinedAt: !2714, atomGroup: 17, atomRank: 2)
!2779 = distinct !DILexicalBlock(scope: !2772, file: !44, line: 748, column: 44)
!2780 = !DILocation(line: 748, column: 122, scope: !2781, inlinedAt: !2714)
!2781 = distinct !DILexicalBlock(scope: !2779, file: !44, line: 748, column: 81)
!2782 = !DILocation(line: 0, scope: !2716, inlinedAt: !2783)
!2783 = distinct !DILocation(line: 748, column: 99, scope: !2781, inlinedAt: !2714)
!2784 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2783)
!2785 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2783, atomGroup: 1, atomRank: 2)
!2786 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2783, atomGroup: 470, atomRank: 2)
!2787 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2783, atomGroup: 474, atomRank: 2)
!2788 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2783, atomGroup: 478, atomRank: 2)
!2789 = !DILocation(line: 749, column: 8, scope: !2790, inlinedAt: !2714)
!2790 = distinct !DILexicalBlock(scope: !2710, file: !44, line: 749, column: 5)
!2791 = !DILocation(line: 747, column: 229, scope: !2710, inlinedAt: !2714, atomGroup: 13, atomRank: 1)
!2792 = !DILocation(line: 749, column: 5, scope: !2790, inlinedAt: !2714, atomGroup: 24, atomRank: 2)
!2793 = !DILocation(line: 749, column: 14, scope: !2790, inlinedAt: !2714, atomGroup: 24, atomRank: 1)
!2794 = !DILocation(line: 749, column: 19, scope: !2790, inlinedAt: !2714)
!2795 = !DILocation(line: 749, column: 16, scope: !2790, inlinedAt: !2714, atomGroup: 25, atomRank: 2)
!2796 = !DILocation(line: 749, column: 22, scope: !2790, inlinedAt: !2714, atomGroup: 25, atomRank: 1)
!2797 = !DILocation(line: 749, column: 71, scope: !2798, inlinedAt: !2714, atomGroup: 27, atomRank: 2)
!2798 = distinct !DILexicalBlock(scope: !2790, file: !44, line: 749, column: 41)
!2799 = !DILocation(line: 749, column: 118, scope: !2800, inlinedAt: !2714)
!2800 = distinct !DILexicalBlock(scope: !2798, file: !44, line: 749, column: 77)
!2801 = !DILocation(line: 0, scope: !2716, inlinedAt: !2802)
!2802 = distinct !DILocation(line: 749, column: 95, scope: !2800, inlinedAt: !2714)
!2803 = !DILocation(line: 744, column: 50, scope: !2716, inlinedAt: !2802)
!2804 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2802, atomGroup: 1, atomRank: 2)
!2805 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2802, atomGroup: 482, atomRank: 2)
!2806 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2802, atomGroup: 486, atomRank: 2)
!2807 = !DILocation(line: 744, column: 53, scope: !2716, inlinedAt: !2802, atomGroup: 490, atomRank: 2)
!2808 = !DILocation(line: 746, column: 22, scope: !2711, inlinedAt: !2714, atomGroup: 34, atomRank: 2)
!2809 = !DILocation(line: 746, column: 11, scope: !2711, inlinedAt: !2714, atomGroup: 3, atomRank: 1)
!2810 = !DILocation(line: 746, column: 2, scope: !2702, inlinedAt: !2714, atomGroup: 4, atomRank: 1)
!2811 = distinct !{!2811, !2812, !2813}
!2812 = !DILocation(line: 746, column: 2, scope: !2702, inlinedAt: !2714)
!2813 = !DILocation(line: 750, column: 2, scope: !2702, inlinedAt: !2714)
!2814 = !DILocation(line: 756, column: 113, scope: !2659, atomGroup: 19, atomRank: 2)
!2815 = !DILocation(line: 757, column: 2, scope: !2659, atomGroup: 495, atomRank: 1)
!2816 = !DILocation(line: 757, column: 113, scope: !2670, atomGroup: 23, atomRank: 3)
!2817 = !DILocation(line: 757, column: 112, scope: !2670, atomGroup: 23, atomRank: 2)
!2818 = !DILocation(line: 0, scope: !2670)
!2819 = !DILocation(line: 757, column: 141, scope: !2820)
!2820 = distinct !DILexicalBlock(scope: !2670, file: !44, line: 757, column: 137)
!2821 = !DILocation(line: 757, column: 146, scope: !2820, atomGroup: 24, atomRank: 2)
!2822 = !DILocation(line: 757, column: 153, scope: !2820, atomGroup: 24, atomRank: 1)
!2823 = !DILocation(line: 757, column: 186, scope: !2820)
!2824 = !DILocation(line: 757, column: 196, scope: !2820)
!2825 = !DILocation(line: 757, column: 191, scope: !2820, atomGroup: 27, atomRank: 2)
!2826 = !DILocation(line: 757, column: 201, scope: !2820, atomGroup: 27, atomRank: 1)
!2827 = !DILocation(line: 757, column: 206, scope: !2820)
!2828 = !DILocation(line: 757, column: 215, scope: !2820, atomGroup: 28, atomRank: 2)
!2829 = !DILocation(line: 757, column: 201, scope: !2820, atomGroup: 28, atomRank: 1)
!2830 = !DILocation(line: 757, column: 232, scope: !2831, atomGroup: 29, atomRank: 1)
!2831 = distinct !DILexicalBlock(scope: !2820, file: !44, line: 757, column: 221)
!2832 = !DILocation(line: 757, column: 68, scope: !2671, atomGroup: 31, atomRank: 2)
!2833 = !DILocation(line: 757, column: 11, scope: !2671, atomGroup: 21, atomRank: 1)
!2834 = !DILocation(line: 757, column: 2, scope: !2659, atomGroup: 22, atomRank: 1)
!2835 = distinct !{!2835, !2836, !2837}
!2836 = !DILocation(line: 757, column: 2, scope: !2659)
!2837 = !DILocation(line: 757, column: 242, scope: !2659)
!2838 = !DILocation(line: 758, column: 102, scope: !2659)
!2839 = !DILocation(line: 758, column: 87, scope: !2659)
!2840 = !DILocation(line: 758, column: 102, scope: !2659, atomGroup: 33, atomRank: 2)
!2841 = !DILocation(line: 758, column: 102, scope: !2659, atomGroup: 33, atomRank: 1)
!2842 = !DILocation(line: 758, column: 125, scope: !2659)
!2843 = !DILocation(line: 758, column: 2, scope: !2659)
!2844 = !DILocation(line: 758, column: 145, scope: !2659, atomGroup: 34, atomRank: 3)
!2845 = !DILocation(line: 758, column: 145, scope: !2659, atomGroup: 34, atomRank: 2)
!2846 = !DILocation(line: 758, column: 138, scope: !2659, atomGroup: 34, atomRank: 1)
!2847 = !DILocation(line: 759, column: 1, scope: !2659, atomGroup: 35, atomRank: 1)
!2848 = distinct !DISubprogram(name: "Port_GroundStageTexture", scope: !44, file: !44, line: 761, type: !2849, scopeLine: 761, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2851, keyInstructions: true)
!2849 = !DISubroutineType(types: !2850)
!2850 = !{!514, !15, !15}
!2851 = !{!2852, !2853, !2854, !2855, !2856}
!2852 = !DILocalVariable(name: "stage", arg: 1, scope: !2848, file: !44, line: 761, type: !15)
!2853 = !DILocalVariable(name: "kind", arg: 2, scope: !2848, file: !44, line: 761, type: !15)
!2854 = !DILocalVariable(name: "p", scope: !2848, file: !44, line: 761, type: !148)
!2855 = !DILocalVariable(name: "e", scope: !2848, file: !44, line: 761, type: !124)
!2856 = !DILocalVariable(name: "index", scope: !2848, file: !44, line: 761, type: !16)
!2857 = !DILocation(line: 0, scope: !2848)
!2858 = !DILocation(line: 761, column: 91, scope: !2848, atomGroup: 1, atomRank: 3)
!2859 = !DILocation(line: 761, column: 91, scope: !2848, atomGroup: 1, atomRank: 2)
!2860 = !DILocation(line: 762, column: 6, scope: !2861, atomGroup: 2, atomRank: 2)
!2861 = distinct !DILexicalBlock(scope: !2848, file: !44, line: 762, column: 5)
!2862 = !DILocation(line: 762, column: 7, scope: !2861, atomGroup: 2, atomRank: 1)
!2863 = !DILocation(line: 762, column: 42, scope: !2848)
!2864 = !DILocation(line: 762, column: 39, scope: !2848)
!2865 = !DILocation(line: 762, column: 39, scope: !2848, atomGroup: 6, atomRank: 2)
!2866 = !DILocation(line: 762, column: 60, scope: !2867, atomGroup: 7, atomRank: 2)
!2867 = distinct !DILexicalBlock(scope: !2848, file: !44, line: 762, column: 55)
!2868 = !DILocation(line: 762, column: 62, scope: !2867, atomGroup: 7, atomRank: 1)
!2869 = !DILocation(line: 762, column: 74, scope: !2867)
!2870 = !DILocation(line: 762, column: 69, scope: !2867, atomGroup: 8, atomRank: 2)
!2871 = !DILocation(line: 762, column: 62, scope: !2867, atomGroup: 8, atomRank: 1)
!2872 = !DILocation(line: 763, column: 5, scope: !2848)
!2873 = !DILocation(line: 763, column: 16, scope: !2848)
!2874 = !DILocation(line: 763, column: 21, scope: !2848)
!2875 = !DILocation(line: 763, column: 5, scope: !2848, atomGroup: 10, atomRank: 2)
!2876 = !DILocation(line: 763, column: 39, scope: !2877)
!2877 = distinct !DILexicalBlock(scope: !2848, file: !44, line: 763, column: 35)
!2878 = !DILocation(line: 763, column: 36, scope: !2877, atomGroup: 11, atomRank: 2)
!2879 = !DILocation(line: 763, column: 42, scope: !2877, atomGroup: 11, atomRank: 1)
!2880 = !DILocation(line: 763, column: 48, scope: !2877)
!2881 = !DILocation(line: 763, column: 45, scope: !2877, atomGroup: 12, atomRank: 2)
!2882 = !DILocation(line: 763, column: 54, scope: !2877, atomGroup: 12, atomRank: 1)
!2883 = !DILocation(line: 763, column: 59, scope: !2877)
!2884 = !DILocation(line: 763, column: 66, scope: !2877, atomGroup: 13, atomRank: 2)
!2885 = !DILocation(line: 763, column: 69, scope: !2877, atomGroup: 13, atomRank: 1)
!2886 = !DILocation(line: 763, column: 74, scope: !2877)
!2887 = !DILocation(line: 763, column: 84, scope: !2877, atomGroup: 14, atomRank: 1)
!2888 = !DILocation(line: 763, column: 106, scope: !2877)
!2889 = !DILocation(line: 763, column: 115, scope: !2877, atomGroup: 16, atomRank: 1)
!2890 = !DILocation(line: 764, column: 1, scope: !2848, atomGroup: 20, atomRank: 1)
!2891 = !DISubprogram(name: "PortStages_ImportedArena", scope: !44, file: !44, line: 199, type: !2645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2892 = !DISubprogram(name: "Battle_GetStage", scope: !44, file: !44, line: 199, type: !2553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2893 = !DISubprogram(name: "Port_TerrainSnapshot", scope: !2894, file: !2894, line: 6, type: !2895, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2894 = !DIFile(filename: "port/include/mod_terrain_bridge.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!2895 = !DISubroutineType(types: !2896)
!2896 = !{!16, !514}
!2897 = distinct !DISubprogram(name: "td_static_cell", scope: !44, file: !44, line: 332, type: !2898, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2900, keyInstructions: true)
!2898 = !DISubroutineType(types: !2899)
!2899 = !{null, !602, !16}
!2900 = !{!2901, !2902, !2903, !2904, !2905, !2906}
!2901 = !DILocalVariable(name: "c", arg: 1, scope: !2897, file: !44, line: 332, type: !602)
!2902 = !DILocalVariable(name: "depth", arg: 2, scope: !2897, file: !44, line: 332, type: !16)
!2903 = !DILocalVariable(name: "i", scope: !2897, file: !44, line: 332, type: !16)
!2904 = !DILocalVariable(name: "a", scope: !2897, file: !44, line: 332, type: !16)
!2905 = !DILocalVariable(name: "b", scope: !2897, file: !44, line: 332, type: !16)
!2906 = !DILocalVariable(name: "d", scope: !2897, file: !44, line: 332, type: !16)
!2907 = !DILocation(line: 0, scope: !2897)
!2908 = !DILocation(line: 332, column: 66, scope: !2909, atomGroup: 1, atomRank: 2)
!2909 = distinct !DILexicalBlock(scope: !2897, file: !44, line: 332, column: 65)
!2910 = !DILocation(line: 332, column: 67, scope: !2909, atomGroup: 1, atomRank: 1)
!2911 = !DILocation(line: 332, column: 98, scope: !2912)
!2912 = distinct !DILexicalBlock(scope: !2897, file: !44, line: 332, column: 85)
!2913 = !DILocation(line: 332, column: 94, scope: !2912, atomGroup: 403, atomRank: 1)
!2914 = !DILocation(line: 332, column: 85, scope: !2897, atomGroup: 404, atomRank: 1)
!2915 = !DILocation(line: 332, column: 203, scope: !2916)
!2916 = distinct !DILexicalBlock(scope: !2917, file: !44, line: 332, column: 172)
!2917 = distinct !DILexicalBlock(scope: !2918, file: !44, line: 332, column: 156)
!2918 = distinct !DILexicalBlock(scope: !2897, file: !44, line: 332, column: 140)
!2919 = !DILocation(line: 332, column: 188, scope: !2916)
!2920 = !DILocation(line: 332, column: 130, scope: !2912)
!2921 = !DILocation(line: 332, column: 127, scope: !2912)
!2922 = !DILocation(line: 332, column: 112, scope: !2912)
!2923 = !DILocation(line: 332, column: 109, scope: !2912, atomGroup: 7, atomRank: 2)
!2924 = !DILocation(line: 332, column: 94, scope: !2912, atomGroup: 5, atomRank: 1)
!2925 = !DILocation(line: 332, column: 85, scope: !2897, atomGroup: 6, atomRank: 1)
!2926 = distinct !{!2926, !2927, !2928}
!2927 = !DILocation(line: 332, column: 85, scope: !2897)
!2928 = !DILocation(line: 332, column: 138, scope: !2897)
!2929 = !DILocation(line: 332, column: 230, scope: !2897, atomGroup: 24, atomRank: 1)
!2930 = distinct !DISubprogram(name: "td_static_part", scope: !44, file: !44, line: 328, type: !2931, scopeLine: 328, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2933, keyInstructions: true)
!2931 = !DISubroutineType(types: !2932)
!2932 = !{null, !803}
!2933 = !{!2934, !2935, !2936, !2937, !2938, !2942, !2944}
!2934 = !DILocalVariable(name: "p", arg: 1, scope: !2930, file: !44, line: 328, type: !803)
!2935 = !DILocalVariable(name: "j", scope: !2930, file: !44, line: 328, type: !16)
!2936 = !DILocalVariable(name: "k", scope: !2930, file: !44, line: 328, type: !16)
!2937 = !DILocalVariable(name: "hit", scope: !2930, file: !44, line: 328, type: !16)
!2938 = !DILocalVariable(name: "t", scope: !2939, file: !44, line: 329, type: !2941)
!2939 = distinct !DILexicalBlock(scope: !2940, file: !44, line: 329, column: 36)
!2940 = distinct !DILexicalBlock(scope: !2930, file: !44, line: 329, column: 2)
!2941 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!2942 = !DILocalVariable(name: "bb", scope: !2939, file: !44, line: 329, type: !2943)
!2943 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 128, elements: !24)
!2944 = !DILocalVariable(name: "m", scope: !2945, file: !44, line: 330, type: !188)
!2945 = distinct !DILexicalBlock(scope: !2946, file: !44, line: 330, column: 25)
!2946 = distinct !DILexicalBlock(scope: !2930, file: !44, line: 330, column: 2)
!2947 = !DILocalVariable(name: "b", arg: 2, scope: !2948, file: !84, line: 43, type: !1421)
!2948 = distinct !DISubprogram(name: "td_bounds", scope: !84, file: !84, line: 43, type: !2949, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2953, keyInstructions: true)
!2949 = !DISubroutineType(types: !2950)
!2950 = !{null, !2951, !1421}
!2951 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2952, size: 64)
!2952 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !93)
!2953 = !{!2954, !2947}
!2954 = !DILocalVariable(name: "s", arg: 1, scope: !2948, file: !84, line: 43, type: !2951)
!2955 = !DILocation(line: 0, scope: !2948, inlinedAt: !2956)
!2956 = distinct !DILocation(line: 329, column: 96, scope: !2939)
!2957 = !DILocation(line: 0, scope: !2930)
!2958 = !DILocation(line: 328, column: 58, scope: !2959, atomGroup: 2, atomRank: 2)
!2959 = distinct !DILexicalBlock(scope: !2930, file: !44, line: 328, column: 57)
!2960 = !DILocation(line: 328, column: 59, scope: !2959, atomGroup: 2, atomRank: 1)
!2961 = !DILocation(line: 328, column: 66, scope: !2959)
!2962 = !DILocation(line: 328, column: 71, scope: !2959)
!2963 = !DILocation(line: 328, column: 71, scope: !2959, atomGroup: 3, atomRank: 2)
!2964 = !DILocation(line: 328, column: 74, scope: !2959, atomGroup: 3, atomRank: 1)
!2965 = !DILocalVariable(name: "p", arg: 1, scope: !2966, file: !44, line: 324, type: !803)
!2966 = distinct !DISubprogram(name: "td_object_part", scope: !44, file: !44, line: 324, type: !2967, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2969, keyInstructions: true)
!2967 = !DISubroutineType(types: !2968)
!2968 = !{!16, !803}
!2969 = !{!2965, !2970, !2971, !2972}
!2970 = !DILocalVariable(name: "i", scope: !2966, file: !44, line: 324, type: !16)
!2971 = !DILocalVariable(name: "j", scope: !2966, file: !44, line: 324, type: !16)
!2972 = !DILocalVariable(name: "o", scope: !2973, file: !44, line: 324, type: !972)
!2973 = distinct !DILexicalBlock(scope: !2974, file: !44, line: 324, column: 81)
!2974 = distinct !DILexicalBlock(scope: !2966, file: !44, line: 324, column: 47)
!2975 = !DILocation(line: 0, scope: !2966, inlinedAt: !2976)
!2976 = distinct !DILocation(line: 328, column: 76, scope: !2959)
!2977 = !DILocation(line: 324, column: 56, scope: !2974, inlinedAt: !2976, atomGroup: 309, atomRank: 1)
!2978 = !DILocation(line: 324, column: 47, scope: !2966, inlinedAt: !2976, atomGroup: 310, atomRank: 1)
!2979 = !DILocation(line: 324, column: 123, scope: !2973, inlinedAt: !2976, atomGroup: 4, atomRank: 2)
!2980 = !DILocation(line: 0, scope: !2973, inlinedAt: !2976)
!2981 = !DILocation(line: 324, column: 145, scope: !2982, inlinedAt: !2976)
!2982 = distinct !DILexicalBlock(scope: !2983, file: !44, line: 324, column: 145)
!2983 = distinct !DILexicalBlock(scope: !2973, file: !44, line: 324, column: 126)
!2984 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 8, atomRank: 2)
!2985 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 8, atomRank: 1)
!2986 = !DILocation(line: 324, column: 172, scope: !2982, inlinedAt: !2976)
!2987 = !DILocation(line: 324, column: 180, scope: !2982, inlinedAt: !2976, atomGroup: 10, atomRank: 1)
!2988 = !DILocation(line: 324, column: 193, scope: !2982, inlinedAt: !2976)
!2989 = !DILocation(line: 324, column: 197, scope: !2982, inlinedAt: !2976)
!2990 = !DILocation(line: 328, column: 74, scope: !2959, atomGroup: 4, atomRank: 1)
!2991 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 311, atomRank: 2)
!2992 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 311, atomRank: 1)
!2993 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 315, atomRank: 2)
!2994 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 315, atomRank: 1)
!2995 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 319, atomRank: 2)
!2996 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 319, atomRank: 1)
!2997 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 323, atomRank: 2)
!2998 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 323, atomRank: 1)
!2999 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 327, atomRank: 2)
!3000 = !DILocation(line: 324, column: 156, scope: !2982, inlinedAt: !2976, atomGroup: 327, atomRank: 1)
!3001 = !DILocation(line: 324, column: 207, scope: !3002, inlinedAt: !2976)
!3002 = distinct !DILexicalBlock(scope: !2973, file: !44, line: 324, column: 204)
!3003 = !DILocation(line: 324, column: 212, scope: !3002, inlinedAt: !2976)
!3004 = !DILocation(line: 324, column: 212, scope: !3002, inlinedAt: !2976, atomGroup: 14, atomRank: 2)
!3005 = !DILocation(line: 324, column: 212, scope: !3002, inlinedAt: !2976, atomGroup: 14, atomRank: 1)
!3006 = !DILocation(line: 324, column: 224, scope: !3007, inlinedAt: !2976, atomGroup: 307, atomRank: 1)
!3007 = distinct !DILexicalBlock(scope: !3002, file: !44, line: 324, column: 215)
!3008 = !DILocation(line: 324, column: 215, scope: !3002, inlinedAt: !2976, atomGroup: 308, atomRank: 1)
!3009 = !DILocation(line: 324, column: 240, scope: !3007, inlinedAt: !2976, atomGroup: 20, atomRank: 2)
!3010 = !DILocation(line: 324, column: 224, scope: !3007, inlinedAt: !2976, atomGroup: 16, atomRank: 1)
!3011 = !DILocation(line: 324, column: 215, scope: !3002, inlinedAt: !2976, atomGroup: 17, atomRank: 1)
!3012 = distinct !{!3012, !3013, !3014}
!3013 = !DILocation(line: 324, column: 215, scope: !3002, inlinedAt: !2976)
!3014 = !DILocation(line: 324, column: 269, scope: !3002, inlinedAt: !2976)
!3015 = !DILocation(line: 324, column: 246, scope: !3016, inlinedAt: !2976)
!3016 = distinct !DILexicalBlock(scope: !3007, file: !44, line: 324, column: 246)
!3017 = !DILocation(line: 324, column: 258, scope: !3016, inlinedAt: !2976, atomGroup: 18, atomRank: 2)
!3018 = !DILocation(line: 324, column: 258, scope: !3016, inlinedAt: !2976, atomGroup: 18, atomRank: 1)
!3019 = !DILocation(line: 324, column: 78, scope: !2974, inlinedAt: !2976, atomGroup: 22, atomRank: 2)
!3020 = !DILocation(line: 324, column: 56, scope: !2974, inlinedAt: !2976, atomGroup: 2, atomRank: 1)
!3021 = !DILocation(line: 324, column: 47, scope: !2966, inlinedAt: !2976, atomGroup: 3, atomRank: 1)
!3022 = distinct !{!3022, !3023, !3024}
!3023 = !DILocation(line: 324, column: 47, scope: !2966, inlinedAt: !2976)
!3024 = !DILocation(line: 324, column: 271, scope: !2966, inlinedAt: !2976)
!3025 = !DILocation(line: 329, column: 221, scope: !3026)
!3026 = distinct !DILexicalBlock(scope: !2939, file: !44, line: 329, column: 115)
!3027 = !DILocation(line: 329, column: 26, scope: !2940)
!3028 = !DILocation(line: 329, column: 11, scope: !2940, atomGroup: 399, atomRank: 1)
!3029 = !DILocation(line: 329, column: 2, scope: !2930, atomGroup: 400, atomRank: 1)
!3030 = !DILocation(line: 329, column: 123, scope: !3026)
!3031 = !DILocation(line: 329, column: 81, scope: !2939, atomGroup: 9, atomRank: 3)
!3032 = !DILocation(line: 329, column: 62, scope: !2939, atomGroup: 9, atomRank: 2)
!3033 = !DILocation(line: 0, scope: !2939)
!3034 = !DILocation(line: 44, column: 17, scope: !2948, inlinedAt: !2956)
!3035 = !DILocation(line: 44, column: 23, scope: !2948, inlinedAt: !2956)
!3036 = !DILocalVariable(name: "a", arg: 1, scope: !3037, file: !84, line: 34, type: !23)
!3037 = distinct !DISubprogram(name: "td_min", scope: !84, file: !84, line: 34, type: !3038, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3040, keyInstructions: true)
!3038 = !DISubroutineType(types: !3039)
!3039 = !{!23, !23, !23}
!3040 = !{!3036, !3041}
!3041 = !DILocalVariable(name: "b", arg: 2, scope: !3037, file: !84, line: 34, type: !23)
!3042 = !DILocation(line: 0, scope: !3037, inlinedAt: !3043)
!3043 = distinct !DILocation(line: 44, column: 7, scope: !2948, inlinedAt: !2956)
!3044 = !DILocation(line: 34, column: 46, scope: !3037, inlinedAt: !3043, atomGroup: 2, atomRank: 2)
!3045 = !DILocation(line: 34, column: 45, scope: !3037, inlinedAt: !3043, atomGroup: 2, atomRank: 1)
!3046 = !DILocation(line: 44, column: 30, scope: !2948, inlinedAt: !2956)
!3047 = !DILocation(line: 44, column: 26, scope: !2948, inlinedAt: !2956, atomGroup: 1, atomRank: 2)
!3048 = !DILocation(line: 0, scope: !3037, inlinedAt: !3049)
!3049 = distinct !DILocation(line: 44, column: 37, scope: !2948, inlinedAt: !2956)
!3050 = !DILocalVariable(name: "a", arg: 1, scope: !3051, file: !84, line: 35, type: !23)
!3051 = distinct !DISubprogram(name: "td_max", scope: !84, file: !84, line: 35, type: !3038, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3052, keyInstructions: true)
!3052 = !{!3050, !3053}
!3053 = !DILocalVariable(name: "b", arg: 2, scope: !3051, file: !84, line: 35, type: !23)
!3054 = !DILocation(line: 0, scope: !3051, inlinedAt: !3055)
!3055 = distinct !DILocation(line: 44, column: 67, scope: !2948, inlinedAt: !2956)
!3056 = !DILocation(line: 35, column: 46, scope: !3051, inlinedAt: !3055, atomGroup: 2, atomRank: 2)
!3057 = !DILocation(line: 35, column: 45, scope: !3051, inlinedAt: !3055, atomGroup: 2, atomRank: 1)
!3058 = !DILocation(line: 44, column: 86, scope: !2948, inlinedAt: !2956, atomGroup: 3, atomRank: 2)
!3059 = !DILocation(line: 0, scope: !3051, inlinedAt: !3060)
!3060 = distinct !DILocation(line: 44, column: 97, scope: !2948, inlinedAt: !2956)
!3061 = !DILocation(line: 329, column: 118, scope: !3026)
!3062 = !DILocation(line: 329, column: 119, scope: !3026)
!3063 = !DILocation(line: 329, column: 129, scope: !3026, atomGroup: 10, atomRank: 2)
!3064 = !DILocation(line: 329, column: 136, scope: !3026, atomGroup: 10, atomRank: 1)
!3065 = !DILocation(line: 44, column: 47, scope: !2948, inlinedAt: !2956)
!3066 = !DILocation(line: 44, column: 53, scope: !2948, inlinedAt: !2956)
!3067 = !DILocation(line: 35, column: 46, scope: !3051, inlinedAt: !3060, atomGroup: 2, atomRank: 2)
!3068 = !DILocation(line: 35, column: 45, scope: !3051, inlinedAt: !3060, atomGroup: 2, atomRank: 1)
!3069 = !DILocation(line: 44, column: 116, scope: !2948, inlinedAt: !2956, atomGroup: 4, atomRank: 2)
!3070 = !DILocation(line: 34, column: 46, scope: !3037, inlinedAt: !3049, atomGroup: 2, atomRank: 2)
!3071 = !DILocation(line: 34, column: 45, scope: !3037, inlinedAt: !3049, atomGroup: 2, atomRank: 1)
!3072 = !DILocation(line: 44, column: 56, scope: !2948, inlinedAt: !2956, atomGroup: 2, atomRank: 2)
!3073 = !DILocation(line: 329, column: 164, scope: !3026)
!3074 = !DILocation(line: 329, column: 165, scope: !3026)
!3075 = !DILocation(line: 329, column: 175, scope: !3026, atomGroup: 12, atomRank: 2)
!3076 = !DILocation(line: 329, column: 182, scope: !3026, atomGroup: 12, atomRank: 1)
!3077 = !DILocation(line: 329, column: 226, scope: !3026)
!3078 = !DILocation(line: 329, column: 222, scope: !3026)
!3079 = !DILocation(line: 329, column: 207, scope: !3026)
!3080 = !DILocation(line: 329, column: 233, scope: !3026)
!3081 = !DILocation(line: 329, column: 243, scope: !3026)
!3082 = !DILocation(line: 329, column: 244, scope: !3026)
!3083 = !DILocation(line: 329, column: 239, scope: !3026)
!3084 = !DILocation(line: 329, column: 262, scope: !3026)
!3085 = !DILocation(line: 329, column: 258, scope: !3026)
!3086 = !DILocation(line: 329, column: 267, scope: !3026)
!3087 = !DILocation(line: 329, column: 229, scope: !3026, atomGroup: 14, atomRank: 2)
!3088 = !DILocation(line: 329, column: 205, scope: !3026, atomGroup: 14, atomRank: 1)
!3089 = !DILocation(line: 329, column: 33, scope: !2940, atomGroup: 17, atomRank: 2)
!3090 = !DILocation(line: 329, column: 11, scope: !2940, atomGroup: 7, atomRank: 1)
!3091 = !DILocation(line: 329, column: 2, scope: !2930, atomGroup: 8, atomRank: 1)
!3092 = distinct !{!3092, !3093, !3094}
!3093 = !DILocation(line: 329, column: 2, scope: !2930)
!3094 = !DILocation(line: 329, column: 284, scope: !2930)
!3095 = !DILocation(line: 330, column: 15, scope: !2946)
!3096 = !DILocation(line: 330, column: 11, scope: !2946, atomGroup: 401, atomRank: 1)
!3097 = !DILocation(line: 330, column: 2, scope: !2930, atomGroup: 402, atomRank: 1)
!3098 = !DILocation(line: 330, column: 56, scope: !2945)
!3099 = !DILocation(line: 330, column: 53, scope: !2945)
!3100 = !DILocation(line: 330, column: 53, scope: !2945, atomGroup: 22, atomRank: 2)
!3101 = !DILocation(line: 0, scope: !2945)
!3102 = !DILocation(line: 330, column: 69, scope: !3103, atomGroup: 23, atomRank: 2)
!3103 = distinct !DILexicalBlock(scope: !2945, file: !44, line: 330, column: 69)
!3104 = !DILocation(line: 330, column: 70, scope: !3103, atomGroup: 23, atomRank: 1)
!3105 = !DILocation(line: 330, column: 85, scope: !3103)
!3106 = !DILocalVariable(name: "m", arg: 1, scope: !3107, file: !44, line: 327, type: !3110)
!3107 = distinct !DISubprogram(name: "td_main_mesh", scope: !44, file: !44, line: 327, type: !3108, scopeLine: 327, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3111, keyInstructions: true)
!3108 = !DISubroutineType(types: !3109)
!3109 = !{!16, !3110}
!3110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !189, size: 64)
!3111 = !{!3106, !3112, !3113, !3114, !3118, !3121, !3122}
!3112 = !DILocalVariable(name: "i", scope: !3107, file: !44, line: 327, type: !16)
!3113 = !DILocalVariable(name: "k", scope: !3107, file: !44, line: 327, type: !16)
!3114 = !DILocalVariable(name: "g", scope: !3115, file: !44, line: 327, type: !3117)
!3115 = distinct !DILexicalBlock(scope: !3116, file: !44, line: 327, column: 62)
!3116 = distinct !DILexicalBlock(scope: !3107, file: !44, line: 327, column: 45)
!3117 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !175, size: 32)
!3118 = !DILocalVariable(name: "a", scope: !3119, file: !44, line: 327, type: !72)
!3119 = distinct !DILexicalBlock(scope: !3120, file: !44, line: 327, column: 138)
!3120 = distinct !DILexicalBlock(scope: !3115, file: !44, line: 327, column: 115)
!3121 = !DILocalVariable(name: "b", scope: !3119, file: !44, line: 327, type: !72)
!3122 = !DILocalVariable(name: "n", scope: !3119, file: !44, line: 327, type: !72)
!3123 = !DILocation(line: 0, scope: !3107, inlinedAt: !3124)
!3124 = distinct !DILocation(line: 330, column: 72, scope: !3103)
!3125 = !DILocation(line: 0, scope: !3115, inlinedAt: !3124)
!3126 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 331, atomRank: 1)
!3127 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 332, atomRank: 1)
!3128 = !DILocation(line: 0, scope: !3119, inlinedAt: !3124)
!3129 = !DILocation(line: 327, column: 204, scope: !3119, inlinedAt: !3124)
!3130 = !DILocation(line: 327, column: 215, scope: !3119, inlinedAt: !3124)
!3131 = !DILocation(line: 327, column: 215, scope: !3119, inlinedAt: !3124, atomGroup: 9, atomRank: 3)
!3132 = !DILocation(line: 327, column: 184, scope: !3119, inlinedAt: !3124, atomGroup: 9, atomRank: 2)
!3133 = !DILocation(line: 327, column: 282, scope: !3134, inlinedAt: !3124, atomGroup: 11, atomRank: 2)
!3134 = distinct !DILexicalBlock(scope: !3119, file: !44, line: 327, column: 281)
!3135 = !DILocation(line: 327, column: 285, scope: !3134, inlinedAt: !3124, atomGroup: 11, atomRank: 1)
!3136 = !DILocation(line: 327, column: 255, scope: !3119, inlinedAt: !3124)
!3137 = !DILocation(line: 327, column: 224, scope: !3119, inlinedAt: !3124)
!3138 = !DILocation(line: 327, column: 260, scope: !3119, inlinedAt: !3124, atomGroup: 10, atomRank: 2)
!3139 = !DILocation(line: 327, column: 288, scope: !3134, inlinedAt: !3124)
!3140 = !DILocation(line: 327, column: 290, scope: !3134, inlinedAt: !3124, atomGroup: 12, atomRank: 2)
!3141 = !DILocation(line: 327, column: 292, scope: !3134, inlinedAt: !3124, atomGroup: 12, atomRank: 1)
!3142 = !DILocation(line: 327, column: 135, scope: !3120, inlinedAt: !3124, atomGroup: 15, atomRank: 2)
!3143 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 6, atomRank: 1)
!3144 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 7, atomRank: 1)
!3145 = distinct !{!3145, !3146, !3147}
!3146 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124)
!3147 = !DILocation(line: 327, column: 329, scope: !3115, inlinedAt: !3124)
!3148 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 336, atomRank: 1)
!3149 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 337, atomRank: 1)
!3150 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 338, atomRank: 1)
!3151 = !DILocation(line: 327, column: 215, scope: !3119, inlinedAt: !3124, atomGroup: 339, atomRank: 3)
!3152 = !DILocation(line: 327, column: 184, scope: !3119, inlinedAt: !3124, atomGroup: 339, atomRank: 2)
!3153 = !DILocation(line: 327, column: 282, scope: !3134, inlinedAt: !3124, atomGroup: 340, atomRank: 2)
!3154 = !DILocation(line: 327, column: 285, scope: !3134, inlinedAt: !3124, atomGroup: 340, atomRank: 1)
!3155 = !DILocation(line: 327, column: 260, scope: !3119, inlinedAt: !3124, atomGroup: 341, atomRank: 2)
!3156 = !DILocation(line: 327, column: 290, scope: !3134, inlinedAt: !3124, atomGroup: 342, atomRank: 2)
!3157 = !DILocation(line: 327, column: 292, scope: !3134, inlinedAt: !3124, atomGroup: 342, atomRank: 1)
!3158 = !DILocation(line: 327, column: 135, scope: !3120, inlinedAt: !3124, atomGroup: 343, atomRank: 2)
!3159 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 344, atomRank: 1)
!3160 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 345, atomRank: 1)
!3161 = distinct !{!3161, !3146, !3147}
!3162 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 351, atomRank: 1)
!3163 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 352, atomRank: 1)
!3164 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 353, atomRank: 1)
!3165 = !DILocation(line: 327, column: 215, scope: !3119, inlinedAt: !3124, atomGroup: 354, atomRank: 3)
!3166 = !DILocation(line: 327, column: 184, scope: !3119, inlinedAt: !3124, atomGroup: 354, atomRank: 2)
!3167 = !DILocation(line: 327, column: 282, scope: !3134, inlinedAt: !3124, atomGroup: 355, atomRank: 2)
!3168 = !DILocation(line: 327, column: 285, scope: !3134, inlinedAt: !3124, atomGroup: 355, atomRank: 1)
!3169 = !DILocation(line: 327, column: 260, scope: !3119, inlinedAt: !3124, atomGroup: 356, atomRank: 2)
!3170 = !DILocation(line: 327, column: 290, scope: !3134, inlinedAt: !3124, atomGroup: 357, atomRank: 2)
!3171 = !DILocation(line: 327, column: 292, scope: !3134, inlinedAt: !3124, atomGroup: 357, atomRank: 1)
!3172 = !DILocation(line: 327, column: 135, scope: !3120, inlinedAt: !3124, atomGroup: 358, atomRank: 2)
!3173 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 359, atomRank: 1)
!3174 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 360, atomRank: 1)
!3175 = distinct !{!3175, !3146, !3147}
!3176 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 366, atomRank: 1)
!3177 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 367, atomRank: 1)
!3178 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 368, atomRank: 1)
!3179 = !DILocation(line: 327, column: 215, scope: !3119, inlinedAt: !3124, atomGroup: 369, atomRank: 3)
!3180 = !DILocation(line: 327, column: 184, scope: !3119, inlinedAt: !3124, atomGroup: 369, atomRank: 2)
!3181 = !DILocation(line: 327, column: 282, scope: !3134, inlinedAt: !3124, atomGroup: 370, atomRank: 2)
!3182 = !DILocation(line: 327, column: 285, scope: !3134, inlinedAt: !3124, atomGroup: 370, atomRank: 1)
!3183 = !DILocation(line: 327, column: 260, scope: !3119, inlinedAt: !3124, atomGroup: 371, atomRank: 2)
!3184 = !DILocation(line: 327, column: 290, scope: !3134, inlinedAt: !3124, atomGroup: 372, atomRank: 2)
!3185 = !DILocation(line: 327, column: 292, scope: !3134, inlinedAt: !3124, atomGroup: 372, atomRank: 1)
!3186 = !DILocation(line: 327, column: 135, scope: !3120, inlinedAt: !3124, atomGroup: 373, atomRank: 2)
!3187 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 374, atomRank: 1)
!3188 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 375, atomRank: 1)
!3189 = distinct !{!3189, !3146, !3147}
!3190 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 381, atomRank: 1)
!3191 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 382, atomRank: 1)
!3192 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 383, atomRank: 1)
!3193 = !DILocation(line: 327, column: 215, scope: !3119, inlinedAt: !3124, atomGroup: 384, atomRank: 3)
!3194 = !DILocation(line: 327, column: 184, scope: !3119, inlinedAt: !3124, atomGroup: 384, atomRank: 2)
!3195 = !DILocation(line: 327, column: 282, scope: !3134, inlinedAt: !3124, atomGroup: 385, atomRank: 2)
!3196 = !DILocation(line: 327, column: 285, scope: !3134, inlinedAt: !3124, atomGroup: 385, atomRank: 1)
!3197 = !DILocation(line: 327, column: 260, scope: !3119, inlinedAt: !3124, atomGroup: 386, atomRank: 2)
!3198 = !DILocation(line: 327, column: 290, scope: !3134, inlinedAt: !3124, atomGroup: 387, atomRank: 2)
!3199 = !DILocation(line: 327, column: 292, scope: !3134, inlinedAt: !3124, atomGroup: 387, atomRank: 1)
!3200 = !DILocation(line: 327, column: 135, scope: !3120, inlinedAt: !3124, atomGroup: 388, atomRank: 2)
!3201 = !DILocation(line: 327, column: 124, scope: !3120, inlinedAt: !3124, atomGroup: 389, atomRank: 1)
!3202 = !DILocation(line: 327, column: 115, scope: !3115, inlinedAt: !3124, atomGroup: 390, atomRank: 1)
!3203 = distinct !{!3203, !3146, !3147}
!3204 = !DILocation(line: 330, column: 92, scope: !3103)
!3205 = !DILocation(line: 330, column: 96, scope: !3103, atomGroup: 25, atomRank: 2)
!3206 = !DILocation(line: 330, column: 99, scope: !3103, atomGroup: 25, atomRank: 1)
!3207 = !DILocation(line: 330, column: 104, scope: !3103)
!3208 = !DILocation(line: 330, column: 110, scope: !3103, atomGroup: 26, atomRank: 2)
!3209 = !DILocation(line: 330, column: 99, scope: !3103, atomGroup: 26, atomRank: 1)
!3210 = !DILocation(line: 330, column: 117, scope: !3211)
!3211 = distinct !DILexicalBlock(scope: !3103, file: !44, line: 330, column: 116)
!3212 = !DILocation(line: 330, column: 139, scope: !3211, atomGroup: 27, atomRank: 1)
!3213 = !DILocation(line: 330, column: 145, scope: !3214, atomGroup: 28, atomRank: 1)
!3214 = distinct !DILexicalBlock(scope: !3211, file: !44, line: 330, column: 145)
!3215 = !DILocation(line: 330, column: 163, scope: !3214)
!3216 = !DILocation(line: 330, column: 149, scope: !3214)
!3217 = !DILocation(line: 330, column: 170, scope: !3214, atomGroup: 29, atomRank: 1)
!3218 = !DILocation(line: 330, column: 22, scope: !2946, atomGroup: 30, atomRank: 2)
!3219 = !DILocation(line: 330, column: 12, scope: !2946)
!3220 = !DILocation(line: 330, column: 11, scope: !2946, atomGroup: 20, atomRank: 1)
!3221 = !DILocation(line: 330, column: 2, scope: !2930, atomGroup: 21, atomRank: 1)
!3222 = distinct !{!3222, !3223, !3224}
!3223 = !DILocation(line: 330, column: 2, scope: !2930)
!3224 = !DILocation(line: 330, column: 174, scope: !2930)
!3225 = !DILocation(line: 331, column: 1, scope: !2930, atomGroup: 32, atomRank: 1)
!3226 = !DISubprogram(name: "Port_GroundTrace", scope: !44, file: !44, line: 752, type: !3227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3227 = !DISubroutineType(types: !3228)
!3228 = !{null, !3229, !16, !16, !16, !16}
!3229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3230, size: 64)
!3230 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !234)
