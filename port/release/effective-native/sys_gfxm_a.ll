; ModuleID = '/src/port/build/gen/src/src/sys/gfxm_a.c'
source_filename = "/src/port/build/gen/src/src/sys/gfxm_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.Vec4 = type { float, float, float, float }
%struct.StgGlare = type { %struct.GfxPostClut, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [8 x i8] }
%struct.GfxPostClut = type { [1168 x i8], i32, [32 x i8], i16, [10 x i8] }
%struct.StgDepthTint = type { %struct.GfxPostClut, float, float, float, float, %struct.StgCurve, i32, i32, i32, [20 x i8] }
%struct.StgCurve = type { [3 x %struct.StgCurveKey], i32, [3 x i32] }
%struct.StgCurveKey = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.StgPanBlurView = type { %struct.Mtx44, %struct.Mtx44, float, float, float, i32, i32, i32, i32, i32, i32, [12 x i8], [2 x %struct.StgPanBlurLayer] }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.StgPanBlurLayer = type { %struct.Vec4, %struct.Vec4, float, [12 x i8] }
%struct.GfxPostSpritePkt = type { %union.anon, i32, i32, i32, i64, i64, i64, i64, %struct.anon.0, %struct.anon.1, %struct.anon.2, %struct.anon.3, %struct.anon.4, i64 }
%union.anon = type { i32 }
%struct.anon.0 = type { i8, i8, i8, i8, float }
%struct.anon.1 = type { i16, i16, i32 }
%struct.anon.2 = type { i64 }
%struct.anon.3 = type { i16, i16, i32 }
%struct.anon.4 = type { i64 }
%struct.BtlCamView = type { %struct.View, %struct.Vec4, %struct.Vec4, i32, i32, i32, i32 }
%struct.View = type { %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, i32, i32, i32, i32, %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.GfxPostPkt40 = type { [16 x i32] }

@gStgPanBlur = external local_unnamed_addr global i32, align 4
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@sStoryFocusBlurDraw = internal unnamed_addr global i1 false, align 4, !dbg !0
@__const.StgPanBlur_UpdateView.dirPrev = private unnamed_addr constant %struct.Vec4 { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 4
@gBtlCam = external local_unnamed_addr global i32, align 4
@gObjOutline = external local_unnamed_addr global i32, align 4
@gStgGlare = external global %struct.StgGlare, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gStgDepthTint = external global [2 x %struct.StgDepthTint], align 16
@gObjGlow = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgPanBlur_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !51 {
    #dbg_value(i32 %0, !56, !DIExpression(), !57)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 1792, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !58
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !59
  store ptr addrspace(271) %3, ptr @gStgPanBlur, align 4, !dbg !60
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 1792) #13, !dbg !61
  %5 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !62
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !63
  %7 = trunc i32 %0 to i16, !dbg !64
  tail call void @GfxClut_InitPacket(ptr noundef %6, i16 noundef %7) #13, !dbg !65
  %8 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !66
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1168, !dbg !67
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !67
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !66
    #dbg_value(ptr %11, !68, !DIExpression(), !79)
    #dbg_value(i32 0, !74, !DIExpression(), !79)
  br label %12, !dbg !81

12:                                               ; preds = %12, %1
  %13 = phi i32 [ 0, %1 ], [ %30, %12 ]
    #dbg_value(i32 %13, !74, !DIExpression(), !79)
  %14 = and i32 %13, 231, !dbg !82
  %15 = shl nuw nsw i32 %13, 1, !dbg !83
  %16 = and i32 %15, 16, !dbg !83
  %17 = or disjoint i32 %14, %16, !dbg !84
  %18 = lshr i32 %13, 1, !dbg !85
  %19 = and i32 %18, 8, !dbg !85
  %20 = or disjoint i32 %17, %19, !dbg !86
  %21 = shl nuw nsw i32 %20, 2, !dbg !87
  %22 = zext nneg i32 %21 to i64, !dbg !88
  %23 = getelementptr inbounds nuw i8, ptr %11, i64 %22, !dbg !89
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !90
    #dbg_value(ptr addrspace(271) %24, !75, !DIExpression(), !91)
  store i8 -128, ptr addrspace(271) %24, align 1, !dbg !92
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1, !dbg !93
  store i8 -128, ptr addrspace(271) %25, align 1, !dbg !94
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2, !dbg !95
  store i8 -128, ptr addrspace(271) %26, align 1, !dbg !96
    #dbg_value(!DIArgList(i32 128, i32 %18), !78, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !91)
  %27 = trunc nuw nsw i32 %18 to i8, !dbg !97
  %28 = sub nuw i8 -128, %27, !dbg !97
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 3, !dbg !100
  store i8 %28, ptr addrspace(271) %29, align 1, !dbg !101
  %30 = add nuw nsw i32 %13, 1, !dbg !102
    #dbg_value(i32 %30, !74, !DIExpression(), !79)
  %31 = icmp eq i32 %30, 256, !dbg !103
  br i1 %31, label %32, label %12, !dbg !104, !llvm.loop !105

32:                                               ; preds = %12
  %33 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !108
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1344, !dbg !109
  store float 1.010000e+02, ptr addrspace(271) %34, align 4, !dbg !110
  %35 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !111
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1616, !dbg !112
  store float 1.010000e+02, ptr addrspace(271) %36, align 4, !dbg !113
  %37 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !114
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1360, !dbg !115
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !116
  %39 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !117
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1632, !dbg !118
  store i32 1, ptr addrspace(271) %40, align 4, !dbg !119
  %41 = tail call i32 @Battle_IsSplitScreen() #13, !dbg !120
  %42 = icmp ne i32 %41, 0, !dbg !122
  %43 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1760, !dbg !123
  %45 = zext i1 %42 to i32
  %46 = select i1 %42, i32 256, i32 512
  %47 = select i1 %42, i32 256, i32 0
  store i32 %45, ptr addrspace(271) %44, align 4, !dbg !123
  %48 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1364, !dbg !123
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !123
  %50 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1368, !dbg !123
  store i32 0, ptr addrspace(271) %51, align 4, !dbg !123
  %52 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 1372, !dbg !123
  store i32 %46, ptr addrspace(271) %53, align 4, !dbg !123
  %54 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1376, !dbg !123
  store i32 448, ptr addrspace(271) %55, align 4, !dbg !123
  %56 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1636, !dbg !123
  store i32 %47, ptr addrspace(271) %57, align 4, !dbg !123
  %58 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1640, !dbg !123
  store i32 0, ptr addrspace(271) %59, align 4, !dbg !123
  %60 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1644, !dbg !123
  store i32 %46, ptr addrspace(271) %61, align 4, !dbg !123
  %62 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !123
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1648, !dbg !123
  store i32 448, ptr addrspace(271) %63, align 4, !dbg !123
  ret void, !dbg !124
}

; Function Attrs: noimplicitfloat
declare !dbg !125 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !130 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !133 dso_local void @GfxClut_InitPacket(ptr noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @StgPanBlur_BuildClut(ptr noundef writeonly captures(none) %0) local_unnamed_addr #2 !dbg !69 {
    #dbg_value(ptr %0, !68, !DIExpression(), !157)
    #dbg_value(i32 0, !74, !DIExpression(), !157)
  br label %2, !dbg !158

2:                                                ; preds = %1, %2
  %3 = phi i32 [ 0, %1 ], [ %20, %2 ]
    #dbg_value(i32 %3, !74, !DIExpression(), !157)
  %4 = and i32 %3, 231, !dbg !159
  %5 = shl nuw nsw i32 %3, 1, !dbg !160
  %6 = and i32 %5, 16, !dbg !160
  %7 = or disjoint i32 %4, %6, !dbg !161
  %8 = lshr i32 %3, 1, !dbg !162
  %9 = and i32 %8, 8, !dbg !162
  %10 = or disjoint i32 %7, %9, !dbg !163
  %11 = shl nuw nsw i32 %10, 2, !dbg !164
  %12 = zext nneg i32 %11 to i64, !dbg !165
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 %12, !dbg !166
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !167
    #dbg_value(ptr addrspace(271) %14, !75, !DIExpression(), !168)
  store i8 -128, ptr addrspace(271) %14, align 1, !dbg !169
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1, !dbg !170
  store i8 -128, ptr addrspace(271) %15, align 1, !dbg !171
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 2, !dbg !172
  store i8 -128, ptr addrspace(271) %16, align 1, !dbg !173
    #dbg_value(!DIArgList(i32 128, i32 %8), !78, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !168)
  %17 = trunc nuw nsw i32 %8 to i8, !dbg !174
  %18 = sub nuw i8 -128, %17, !dbg !174
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 3, !dbg !175
  store i8 %18, ptr addrspace(271) %19, align 1, !dbg !176
  %20 = add nuw nsw i32 %3, 1, !dbg !177
    #dbg_value(i32 %20, !74, !DIExpression(), !157)
  %21 = icmp eq i32 %20, 256, !dbg !178
  br i1 %21, label %22, label %2, !dbg !179, !llvm.loop !180

22:                                               ; preds = %2
  ret void, !dbg !183
}

; Function Attrs: noimplicitfloat
declare !dbg !184 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgPanBlur_Draw() local_unnamed_addr #0 !dbg !188 {
  %1 = alloca %struct.StgPanBlurView, align 4, !DIAssignID !235
    #dbg_assign(i1 poison, !194, !DIExpression(), !235, ptr %1, !DIExpression(), !236)
    #dbg_value(i32 1, !192, !DIExpression(), !237)
    #dbg_value(i32 1, !193, !DIExpression(), !237)
  %2 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !238
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !239
  br i1 %3, label %66, label %4, !dbg !240

4:                                                ; preds = %0
  %5 = tail call i32 @Port_StoryFocusBlur() #13, !dbg !241
  %6 = icmp eq i32 %5, 0, !dbg !242
  br i1 %6, label %66, label %7, !dbg !243

7:                                                ; preds = %4
  %8 = tail call i32 @Port_FxOff(i32 noundef 32) #13, !dbg !244
  %9 = icmp eq i32 %8, 0, !dbg !245
  br i1 %9, label %10, label %66, !dbg !246

10:                                               ; preds = %7
  %11 = tail call i32 @Battle_IsSplitScreen() #13, !dbg !247
  %12 = icmp eq i32 %11, 0, !dbg !248
  br i1 %12, label %13, label %66, !dbg !249

13:                                               ; preds = %10
  call void @llvm.lifetime.start.p0(ptr nonnull %1), !dbg !250
  %14 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !251
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1216, !dbg !252
  %p32fix.1 = addrspacecast ptr addrspace(271) %15 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(272) %1, ptr noundef nonnull align 4 dereferenceable(272) %p32fix.1, i64 272, i1 false), !dbg !253, !DIAssignID !254
    #dbg_assign(i1 poison, !194, !DIExpression(), !254, ptr %1, !DIExpression(), !236)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1348, !dbg !255
  store float 0x3FEB333320000000, ptr addrspace(271) %16, align 4, !dbg !256
    #dbg_value(i32 0, !234, !DIExpression(), !236)
  %17 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !257
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1392, !dbg !260
  store float 3.000000e+00, ptr addrspace(271) %18, align 4, !dbg !261
  %19 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !262
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1396, !dbg !263
  store float 0.000000e+00, ptr addrspace(271) %20, align 4, !dbg !264
  %21 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !265
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1420, !dbg !266
  store float 7.200000e+01, ptr addrspace(271) %22, align 4, !dbg !267
    #dbg_value(i32 1, !234, !DIExpression(), !236)
  %23 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !257
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1440, !dbg !257
  store float -5.000000e+00, ptr addrspace(271) %24, align 4, !dbg !268
  %25 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !262
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 1444, !dbg !263
  store float 0.000000e+00, ptr addrspace(271) %26, align 4, !dbg !269
  %27 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !265
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1468, !dbg !266
  store float 4.800000e+01, ptr addrspace(271) %28, align 4, !dbg !270
    #dbg_value(i32 2, !234, !DIExpression(), !236)
  tail call void @Gfx_AddDefaultEnv() #13, !dbg !271
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #13, !dbg !272
  %29 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !273
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1172, !dbg !274
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !273
  tail call void @Dma_AddData(ptr noundef %31, i32 noundef 16) #13, !dbg !275
  tail call void @Dma_AddTexFlush() #13, !dbg !276
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !277
  %33 = and i32 %32, 1, !dbg !278
  %34 = icmp eq i32 %33, 0, !dbg !279
  %35 = select i1 %34, i32 112, i32 0, !dbg !279
  tail call void @Dma_AddFrame(i32 noundef %35, i32 noundef 8, i32 noundef 16777215) #13, !dbg !280
  %36 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !281
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1204, !dbg !282
  %38 = load i16, ptr addrspace(271) %37, align 4, !dbg !282
  %39 = zext i16 %38 to i32, !dbg !281
  tail call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %39, i64 noundef 68) #13, !dbg !283
  tail call void @StgPanBlur_CopyScreen() #14, !dbg !284
  store i1 true, ptr @sStoryFocusBlurDraw, align 4, !dbg !285
  %40 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !286
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1216, !dbg !287
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !288
  tail call void @StgPanBlur_DrawView(ptr noundef %42, i32 noundef 0) #14, !dbg !289
  store i1 false, ptr @sStoryFocusBlurDraw, align 4, !dbg !290
  %43 = tail call ptr @Dma_BeginDirect() #13, !dbg !291
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !296
    #dbg_value(ptr addrspace(271) %44, !294, !DIExpression(), !297)
  store i64 1152921504606879750, ptr addrspace(271) %44, align 8, !dbg !298
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !299
  store i64 14, ptr addrspace(271) %45, align 8, !dbg !300
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !301
    #dbg_value(ptr addrspace(271) %46, !294, !DIExpression(), !297)
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !302
  %48 = and i32 %47, 1, !dbg !303
  %49 = icmp eq i32 %48, 0, !dbg !304
  %50 = select i1 %49, i64 524400, i64 524288, !dbg !305
  store i64 %50, ptr addrspace(271) %46, align 8, !dbg !306
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !307
  store i64 76, ptr addrspace(271) %51, align 8, !dbg !308
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !309
    #dbg_value(ptr addrspace(271) %52, !294, !DIExpression(), !297)
  store i64 125344325595136, ptr addrspace(271) %52, align 8, !dbg !310
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 40, !dbg !311
  store i64 24, ptr addrspace(271) %53, align 8, !dbg !312
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !313
    #dbg_value(ptr addrspace(271) %54, !294, !DIExpression(), !297)
  store i64 125819314623152128, ptr addrspace(271) %54, align 8, !dbg !314
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 56, !dbg !315
  store i64 64, ptr addrspace(271) %55, align 8, !dbg !316
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !317
    #dbg_value(ptr addrspace(271) %56, !294, !DIExpression(), !297)
  store i64 458752, ptr addrspace(271) %56, align 8, !dbg !318
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 72, !dbg !319
  store i64 71, ptr addrspace(271) %57, align 8, !dbg !320
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 80, !dbg !321
    #dbg_value(ptr addrspace(271) %58, !294, !DIExpression(), !297)
  store i64 822083808, ptr addrspace(271) %58, align 8, !dbg !322
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 88, !dbg !323
  store i64 78, ptr addrspace(271) %59, align 8, !dbg !324
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 96, !dbg !325
    #dbg_value(ptr addrspace(271) %60, !294, !DIExpression(), !297)
  store i64 0, ptr addrspace(271) %60, align 8, !dbg !326
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 104, !dbg !327
  store i64 8, ptr addrspace(271) %61, align 8, !dbg !328
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 112, !dbg !329
    #dbg_value(ptr addrspace(271) %62, !294, !DIExpression(), !297)
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !330
  tail call void @Dma_EndDirect(ptr noundef %63) #13, !dbg !331
  %64 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !332
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1216, !dbg !333
  %p32fix.2 = addrspacecast ptr addrspace(271) %65 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(272) %p32fix.2, ptr noundef nonnull align 4 dereferenceable(272) %1, i64 272, i1 false), !dbg !334
  call void @llvm.lifetime.end.p0(ptr nonnull %1), !dbg !335
  br label %190

66:                                               ; preds = %10, %7, %4, %0
  tail call void @Gfx_AddDefaultEnv() #13, !dbg !336
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #13, !dbg !337
  %67 = tail call i32 @Battle_IsSplitScreen() #13, !dbg !338
  %68 = icmp eq i32 %67, 0, !dbg !340
  %69 = tail call ptr @Battle_GetWork() #13, !dbg !341
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 6640, !dbg !341
  %71 = load i64, ptr %70, align 8, !dbg !341
  %72 = and i64 %71, 256, !dbg !341
  %73 = icmp eq i64 %72, 0, !dbg !341
  br i1 %68, label %140, label %74, !dbg !342

74:                                               ; preds = %66
  br i1 %73, label %75, label %86, !dbg !343

75:                                               ; preds = %74
  %76 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !346
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 1216, !dbg !348
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !349
  %79 = tail call i32 @StgPanBlur_UpdateView(ptr noundef %78) #14, !dbg !350
    #dbg_value(i32 %79, !192, !DIExpression(), !237)
  %80 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !351
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1488, !dbg !351
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !352
  %83 = tail call i32 @StgPanBlur_UpdateView(ptr noundef %82) #14, !dbg !353
    #dbg_value(i32 %83, !193, !DIExpression(), !237)
  %84 = icmp ne i32 %79, 0, !dbg !354
  %85 = icmp ne i32 %83, 0
  br label %86, !dbg !356

86:                                               ; preds = %75, %74
  %87 = phi i1 [ true, %74 ], [ %84, %75 ], !dbg !237
  %88 = phi i1 [ true, %74 ], [ %85, %75 ], !dbg !237
    #dbg_value(i32 poison, !193, !DIExpression(), !237)
    #dbg_value(i32 poison, !192, !DIExpression(), !237)
  %89 = tail call i32 @Port_FxOff(i32 noundef 32) #13, !dbg !357
  %90 = icmp eq i32 %89, 0, !dbg !359
  %91 = select i1 %87, i1 true, i1 %88, !dbg !360
  %92 = select i1 %90, i1 %91, i1 false, !dbg !360
  br i1 %92, label %93, label %190, !dbg !360

93:                                               ; preds = %86
  %94 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !361
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1172, !dbg !363
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !361
  tail call void @Dma_AddData(ptr noundef %96, i32 noundef 16) #13, !dbg !364
  tail call void @Dma_AddTexFlush() #13, !dbg !365
  %97 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !366
  %98 = and i32 %97, 1, !dbg !367
  %99 = icmp eq i32 %98, 0, !dbg !368
  %100 = select i1 %99, i32 112, i32 0, !dbg !368
  tail call void @Dma_AddFrame(i32 noundef %100, i32 noundef 8, i32 noundef 16777215) #13, !dbg !369
  %101 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !370
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 1204, !dbg !371
  %103 = load i16, ptr addrspace(271) %102, align 4, !dbg !371
  %104 = zext i16 %103 to i32, !dbg !370
  tail call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %104, i64 noundef 68) #13, !dbg !372
  tail call void @StgPanBlur_CopyScreen() #14, !dbg !373
  br i1 %87, label %105, label %111, !dbg !374

105:                                              ; preds = %93
  %106 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !376
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 1216, !dbg !378
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !379
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 1760, !dbg !380
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !380
  tail call void @StgPanBlur_DrawView(ptr noundef %108, i32 noundef %110) #14, !dbg !381
  br label %111, !dbg !382

111:                                              ; preds = %105, %93
  br i1 %88, label %112, label %118, !dbg !383

112:                                              ; preds = %111
  %113 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !385
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1488, !dbg !385
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !387
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1760, !dbg !388
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !388
  tail call void @StgPanBlur_DrawView(ptr noundef %115, i32 noundef %117) #14, !dbg !389
  br label %118, !dbg !390

118:                                              ; preds = %112, %111
  %119 = tail call ptr @Dma_BeginDirect() #13, !dbg !391
  %120 = addrspacecast ptr %119 to ptr addrspace(271), !dbg !393
    #dbg_value(ptr addrspace(271) %120, !294, !DIExpression(), !394)
  store i64 1152921504606879750, ptr addrspace(271) %120, align 8, !dbg !395
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 8, !dbg !396
  store i64 14, ptr addrspace(271) %121, align 8, !dbg !397
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 16, !dbg !398
    #dbg_value(ptr addrspace(271) %122, !294, !DIExpression(), !394)
  %123 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !399
  %124 = and i32 %123, 1, !dbg !400
  %125 = icmp eq i32 %124, 0, !dbg !401
  %126 = select i1 %125, i64 524400, i64 524288, !dbg !402
  store i64 %126, ptr addrspace(271) %122, align 8, !dbg !403
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 24, !dbg !404
  store i64 76, ptr addrspace(271) %127, align 8, !dbg !405
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 32, !dbg !406
    #dbg_value(ptr addrspace(271) %128, !294, !DIExpression(), !394)
  store i64 125344325595136, ptr addrspace(271) %128, align 8, !dbg !407
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 40, !dbg !408
  store i64 24, ptr addrspace(271) %129, align 8, !dbg !409
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 48, !dbg !410
    #dbg_value(ptr addrspace(271) %130, !294, !DIExpression(), !394)
  store i64 125819314623152128, ptr addrspace(271) %130, align 8, !dbg !411
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 56, !dbg !412
  store i64 64, ptr addrspace(271) %131, align 8, !dbg !413
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 64, !dbg !414
    #dbg_value(ptr addrspace(271) %132, !294, !DIExpression(), !394)
  store i64 458752, ptr addrspace(271) %132, align 8, !dbg !415
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 72, !dbg !416
  store i64 71, ptr addrspace(271) %133, align 8, !dbg !417
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 80, !dbg !418
    #dbg_value(ptr addrspace(271) %134, !294, !DIExpression(), !394)
  store i64 822083808, ptr addrspace(271) %134, align 8, !dbg !419
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 88, !dbg !420
  store i64 78, ptr addrspace(271) %135, align 8, !dbg !421
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 96, !dbg !422
    #dbg_value(ptr addrspace(271) %136, !294, !DIExpression(), !394)
  store i64 0, ptr addrspace(271) %136, align 8, !dbg !423
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 104, !dbg !424
  store i64 8, ptr addrspace(271) %137, align 8, !dbg !425
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 112, !dbg !426
    #dbg_value(ptr addrspace(271) %138, !294, !DIExpression(), !394)
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !427
  tail call void @Dma_EndDirect(ptr noundef %139) #13, !dbg !428
  br label %190, !dbg !429

140:                                              ; preds = %66
  br i1 %73, label %141, label %147, !dbg !430

141:                                              ; preds = %140
  %142 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !433
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 1216, !dbg !435
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !436
  %145 = tail call i32 @StgPanBlur_UpdateView(ptr noundef %144) #14, !dbg !437
    #dbg_value(i32 %145, !192, !DIExpression(), !237)
  %146 = icmp eq i32 %145, 0, !dbg !438
  br label %147, !dbg !440

147:                                              ; preds = %141, %140
  %148 = phi i1 [ false, %140 ], [ %146, %141 ], !dbg !237
    #dbg_value(i32 poison, !192, !DIExpression(), !237)
  %149 = tail call i32 @Port_FxOff(i32 noundef 32) #13, !dbg !441
  %150 = icmp ne i32 %149, 0, !dbg !443
  %151 = select i1 %150, i1 true, i1 %148, !dbg !438
  br i1 %151, label %190, label %152, !dbg !444

152:                                              ; preds = %147
  %153 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !445
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 1172, !dbg !447
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !445
  tail call void @Dma_AddData(ptr noundef %155, i32 noundef 16) #13, !dbg !448
  tail call void @Dma_AddTexFlush() #13, !dbg !449
  %156 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !450
  %157 = and i32 %156, 1, !dbg !451
  %158 = icmp eq i32 %157, 0, !dbg !452
  %159 = select i1 %158, i32 112, i32 0, !dbg !452
  tail call void @Dma_AddFrame(i32 noundef %159, i32 noundef 8, i32 noundef 16777215) #13, !dbg !453
  %160 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !454
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1204, !dbg !455
  %162 = load i16, ptr addrspace(271) %161, align 4, !dbg !455
  %163 = zext i16 %162 to i32, !dbg !454
  tail call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %163, i64 noundef 68) #13, !dbg !456
  tail call void @StgPanBlur_CopyScreen() #14, !dbg !457
  %164 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !458
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 1216, !dbg !459
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !460
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 1760, !dbg !461
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !461
  tail call void @StgPanBlur_DrawView(ptr noundef %166, i32 noundef %168) #14, !dbg !462
  %169 = tail call ptr @Dma_BeginDirect() #13, !dbg !463
  %170 = addrspacecast ptr %169 to ptr addrspace(271), !dbg !465
    #dbg_value(ptr addrspace(271) %170, !294, !DIExpression(), !466)
  store i64 1152921504606879750, ptr addrspace(271) %170, align 8, !dbg !467
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 8, !dbg !468
  store i64 14, ptr addrspace(271) %171, align 8, !dbg !469
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 16, !dbg !470
    #dbg_value(ptr addrspace(271) %172, !294, !DIExpression(), !466)
  %173 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !471
  %174 = and i32 %173, 1, !dbg !472
  %175 = icmp eq i32 %174, 0, !dbg !473
  %176 = select i1 %175, i64 524400, i64 524288, !dbg !474
  store i64 %176, ptr addrspace(271) %172, align 8, !dbg !475
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 24, !dbg !476
  store i64 76, ptr addrspace(271) %177, align 8, !dbg !477
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 32, !dbg !478
    #dbg_value(ptr addrspace(271) %178, !294, !DIExpression(), !466)
  store i64 125344325595136, ptr addrspace(271) %178, align 8, !dbg !479
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 40, !dbg !480
  store i64 24, ptr addrspace(271) %179, align 8, !dbg !481
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 48, !dbg !482
    #dbg_value(ptr addrspace(271) %180, !294, !DIExpression(), !466)
  store i64 125819314623152128, ptr addrspace(271) %180, align 8, !dbg !483
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 56, !dbg !484
  store i64 64, ptr addrspace(271) %181, align 8, !dbg !485
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 64, !dbg !486
    #dbg_value(ptr addrspace(271) %182, !294, !DIExpression(), !466)
  store i64 458752, ptr addrspace(271) %182, align 8, !dbg !487
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 72, !dbg !488
  store i64 71, ptr addrspace(271) %183, align 8, !dbg !489
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 80, !dbg !490
    #dbg_value(ptr addrspace(271) %184, !294, !DIExpression(), !466)
  store i64 822083808, ptr addrspace(271) %184, align 8, !dbg !491
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 88, !dbg !492
  store i64 78, ptr addrspace(271) %185, align 8, !dbg !493
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 96, !dbg !494
    #dbg_value(ptr addrspace(271) %186, !294, !DIExpression(), !466)
  store i64 0, ptr addrspace(271) %186, align 8, !dbg !495
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 104, !dbg !496
  store i64 8, ptr addrspace(271) %187, align 8, !dbg !497
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 112, !dbg !498
    #dbg_value(ptr addrspace(271) %188, !294, !DIExpression(), !466)
  %189 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !499
  tail call void @Dma_EndDirect(ptr noundef %189) #13, !dbg !500
  br label %190, !dbg !501

190:                                              ; preds = %86, %118, %152, %147, %13
  ret void, !dbg !502
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !503 dso_local i32 @Port_StoryFocusBlur() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !506 dso_local i32 @Port_FxOff(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !509 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !511 dso_local void @Dma_AddZbuf(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !515 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !518 dso_local void @Dma_AddTexFlush() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !519 dso_local void @Dma_AddFrame(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !522 dso_local void @GfxPost_DrawDepthClut(i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgPanBlur_CopyScreen() local_unnamed_addr #0 !dbg !525 {
  %1 = tail call ptr @Dma_BeginDirect() #13, !dbg !530
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !531
    #dbg_value(ptr addrspace(271) %2, !527, !DIExpression(), !532)
  store i64 1152921504606846985, ptr addrspace(271) %2, align 8, !dbg !533
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !534
  store i64 14, ptr addrspace(271) %3, align 8, !dbg !535
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !536
    #dbg_value(ptr addrspace(271) %4, !527, !DIExpression(), !532)
  store i64 1, ptr addrspace(271) %4, align 8, !dbg !537
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !538
  store i64 70, ptr addrspace(271) %5, align 8, !dbg !539
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !540
    #dbg_value(ptr addrspace(271) %6, !527, !DIExpression(), !532)
  store i64 0, ptr addrspace(271) %6, align 8, !dbg !541
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !542
  store i64 74, ptr addrspace(271) %7, align 8, !dbg !543
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !544
    #dbg_value(ptr addrspace(271) %8, !527, !DIExpression(), !532)
  store i64 262480, ptr addrspace(271) %8, align 8, !dbg !545
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !546
  store i64 76, ptr addrspace(271) %9, align 8, !dbg !547
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !548
    #dbg_value(ptr addrspace(271) %10, !527, !DIExpression(), !532)
  store i64 5117051104, ptr addrspace(271) %10, align 8, !dbg !549
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 72, !dbg !550
  store i64 78, ptr addrspace(271) %11, align 8, !dbg !551
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 80, !dbg !552
    #dbg_value(ptr addrspace(271) %12, !527, !DIExpression(), !532)
  store i64 131941395363840, ptr addrspace(271) %12, align 8, !dbg !553
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !554
  store i64 24, ptr addrspace(271) %13, align 8, !dbg !555
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !556
    #dbg_value(ptr addrspace(271) %14, !527, !DIExpression(), !532)
  store i64 71776119077928960, ptr addrspace(271) %14, align 8, !dbg !557
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !558
  store i64 64, ptr addrspace(271) %15, align 8, !dbg !559
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !560
    #dbg_value(ptr addrspace(271) %16, !527, !DIExpression(), !532)
  store i64 7679409897482, ptr addrspace(271) %16, align 8, !dbg !561
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !562
  store i64 8, ptr addrspace(271) %17, align 8, !dbg !563
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 128, !dbg !564
    #dbg_value(ptr addrspace(271) %18, !527, !DIExpression(), !532)
  store i64 96, ptr addrspace(271) %18, align 8, !dbg !565
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !566
  store i64 20, ptr addrspace(271) %19, align 8, !dbg !567
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !568
    #dbg_value(ptr addrspace(271) %20, !527, !DIExpression(), !532)
  store i64 196608, ptr addrspace(271) %20, align 8, !dbg !569
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 152, !dbg !570
  store i64 71, ptr addrspace(271) %21, align 8, !dbg !571
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 160, !dbg !572
    #dbg_value(ptr addrspace(271) %22, !527, !DIExpression(), !532)
  store i64 1152921504606846982, ptr addrspace(271) %22, align 8, !dbg !573
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !574
  store i64 14, ptr addrspace(271) %23, align 8, !dbg !575
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !576
    #dbg_value(ptr addrspace(271) %24, !527, !DIExpression(), !532)
  store i64 0, ptr addrspace(271) %24, align 8, !dbg !577
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 184, !dbg !578
  store i64 63, ptr addrspace(271) %25, align 8, !dbg !579
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 192, !dbg !580
    #dbg_value(ptr addrspace(271) %26, !527, !DIExpression(), !532)
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !581
  %28 = and i32 %27, 1, !dbg !582
  %29 = icmp eq i32 %28, 0, !dbg !583
  %30 = select i1 %29, i64 2305843036661353984, i64 2305843036661350400, !dbg !584
  store i64 %30, ptr addrspace(271) %26, align 8, !dbg !585
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 200, !dbg !586
  store i64 6, ptr addrspace(271) %31, align 8, !dbg !587
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 208, !dbg !588
    #dbg_value(ptr addrspace(271) %32, !527, !DIExpression(), !532)
  store i64 68, ptr addrspace(271) %32, align 8, !dbg !589
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 216, !dbg !590
  store i64 66, ptr addrspace(271) %33, align 8, !dbg !591
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 224, !dbg !592
    #dbg_value(ptr addrspace(271) %34, !527, !DIExpression(), !532)
  store i64 196608, ptr addrspace(271) %34, align 8, !dbg !593
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 232, !dbg !594
  store i64 71, ptr addrspace(271) %35, align 8, !dbg !595
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 240, !dbg !596
    #dbg_value(ptr addrspace(271) %36, !527, !DIExpression(), !532)
  store i64 278, ptr addrspace(271) %36, align 8, !dbg !597
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 248, !dbg !598
  store i64 0, ptr addrspace(271) %37, align 8, !dbg !599
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 256, !dbg !600
    #dbg_value(ptr addrspace(271) %38, !527, !DIExpression(), !532)
  store i64 4575657223564329088, ptr addrspace(271) %38, align 8, !dbg !601
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 264, !dbg !602
  store i64 1, ptr addrspace(271) %39, align 8, !dbg !603
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 272, !dbg !604
    #dbg_value(ptr addrspace(271) %40, !527, !DIExpression(), !532)
  store i64 4899916394579099664, ptr addrspace(271) %40, align 8, !dbg !605
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 280, !dbg !606
  store i64 21331, ptr addrspace(271) %41, align 8, !dbg !607
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 288, !dbg !608
    #dbg_value(ptr addrspace(271) %42, !527, !DIExpression(), !532)
    #dbg_value(i32 0, !529, !DIExpression(), !532)
    #dbg_value(i32 0, !528, !DIExpression(), !532)
  br label %43, !dbg !609

43:                                               ; preds = %0, %43
  %44 = phi i64 [ 0, %0 ], [ %55, %43 ]
  %45 = phi i64 [ 0, %0 ], [ %62, %43 ]
  %46 = phi ptr addrspace(271) [ %42, %0 ], [ %61, %43 ]
    #dbg_value(i64 %45, !529, !DIExpression(), !532)
    #dbg_value(i64 %44, !528, !DIExpression(), !532)
    #dbg_value(ptr addrspace(271) %46, !527, !DIExpression(), !532)
  %47 = shl nuw nsw i64 %44, 9, !dbg !610
  store i64 %47, ptr addrspace(271) %46, align 8, !dbg !613
  %48 = shl i64 %45, 4, !dbg !614
  %49 = shl i64 %45, 36, !dbg !615
  %50 = add i64 %49, 131941395333120, !dbg !615
  %51 = ashr exact i64 %50, 32, !dbg !615
  %52 = or i64 %51, 2013265920, !dbg !615
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8, !dbg !616
  store i64 %52, ptr addrspace(271) %53, align 8, !dbg !617
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !618
    #dbg_value(ptr addrspace(271) %54, !527, !DIExpression(), !532)
  %55 = add nuw nsw i64 %44, 1, !dbg !619
  %56 = shl nuw nsw i64 %55, 9, !dbg !620
  %57 = add nuw nsw i64 %56, 469762048, !dbg !621
  store i64 %57, ptr addrspace(271) %54, align 8, !dbg !622
  %58 = add nuw nsw i64 %48, 30976, !dbg !623
  %59 = or i64 %58, 2281701376, !dbg !624
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 24, !dbg !625
  store i64 %59, ptr addrspace(271) %60, align 8, !dbg !626
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 32, !dbg !627
    #dbg_value(ptr addrspace(271) %61, !527, !DIExpression(), !532)
  %62 = add nuw nsw i64 %45, 16, !dbg !628
    #dbg_value(i64 %62, !529, !DIExpression(), !532)
    #dbg_value(i64 %55, !528, !DIExpression(), !532)
  %63 = icmp eq i64 %55, 16, !dbg !629
  br i1 %63, label %64, label %43, !dbg !630, !llvm.loop !631

64:                                               ; preds = %43
  %65 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !634
  tail call void @Dma_EndDirect(ptr noundef %65) #13, !dbg !635
  ret void, !dbg !636
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgPanBlur_DrawView(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !637 {
  %3 = alloca %struct.GfxPostSpritePkt, align 8, !DIAssignID !732
    #dbg_assign(i1 poison, !644, !DIExpression(), !732, ptr %3, !DIExpression(), !733)
    #dbg_value(ptr %0, !642, !DIExpression(), !733)
    #dbg_value(i32 %1, !643, !DIExpression(), !733)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !734
    #dbg_value(i32 0, !701, !DIExpression(), !733)
    #dbg_value(i32 0, !702, !DIExpression(), !733)
  %4 = icmp eq i32 %1, 0, !dbg !735
  br i1 %4, label %10, label %5, !dbg !737

5:                                                ; preds = %2
    #dbg_value(i32 128, !702, !DIExpression(), !733)
    #dbg_value(i32 1, !701, !DIExpression(), !733)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !738
  %7 = load i32, ptr %6, align 4, !dbg !738
  %8 = icmp eq i32 %7, 0, !dbg !741
  %9 = select i1 %8, i32 0, i32 128, !dbg !742
  br label %10, !dbg !742

10:                                               ; preds = %5, %2
  %11 = phi i32 [ 0, %2 ], [ %9, %5 ], !dbg !733
  %12 = phi i32 [ 0, %2 ], [ 1, %5 ], !dbg !733
    #dbg_value(i32 %12, !701, !DIExpression(), !733)
    #dbg_value(i32 %11, !702, !DIExpression(), !733)
  %13 = tail call ptr @Dma_BeginDirect() #13, !dbg !743
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !744
    #dbg_value(ptr addrspace(271) %14, !700, !DIExpression(), !733)
  store i64 1152921504606846985, ptr addrspace(271) %14, align 8, !dbg !745
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !746
  store i64 14, ptr addrspace(271) %15, align 8, !dbg !747
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !748
    #dbg_value(ptr addrspace(271) %16, !700, !DIExpression(), !733)
  store i64 5117051104, ptr addrspace(271) %16, align 8, !dbg !749
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !750
  store i64 78, ptr addrspace(271) %17, align 8, !dbg !751
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 32, !dbg !752
    #dbg_value(ptr addrspace(271) %18, !700, !DIExpression(), !733)
  store i64 131440, ptr addrspace(271) %18, align 8, !dbg !753
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 40, !dbg !754
  store i64 76, ptr addrspace(271) %19, align 8, !dbg !755
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !756
    #dbg_value(ptr addrspace(271) %20, !700, !DIExpression(), !733)
  store i64 136339441875968, ptr addrspace(271) %20, align 8, !dbg !757
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !758
  store i64 24, ptr addrspace(271) %21, align 8, !dbg !759
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !760
    #dbg_value(ptr addrspace(271) %22, !700, !DIExpression(), !733)
  store i64 35747322050576384, ptr addrspace(271) %22, align 8, !dbg !761
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 72, !dbg !762
  store i64 64, ptr addrspace(271) %23, align 8, !dbg !763
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !764
    #dbg_value(ptr addrspace(271) %24, !700, !DIExpression(), !733)
  store i64 4380870819850, ptr addrspace(271) %24, align 8, !dbg !765
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 88, !dbg !766
  store i64 8, ptr addrspace(271) %25, align 8, !dbg !767
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !768
    #dbg_value(ptr addrspace(271) %26, !700, !DIExpression(), !733)
  store i64 0, ptr addrspace(271) %26, align 8, !dbg !769
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 104, !dbg !770
  store i64 63, ptr addrspace(271) %27, align 8, !dbg !771
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 112, !dbg !772
    #dbg_value(ptr addrspace(271) %28, !700, !DIExpression(), !733)
  %29 = tail call i32 @Tex_Log2Size(i32 noundef 256) #13, !dbg !773
  %30 = sext i32 %29 to i64, !dbg !774
  %31 = shl nsw i64 %30, 26, !dbg !775
  %32 = tail call i32 @Tex_Log2Size(i32 noundef 256) #13, !dbg !776
  %33 = sext i32 %32 to i64, !dbg !777
  %34 = shl nsw i64 %33, 30, !dbg !778
  %35 = or i64 %31, %34, !dbg !779
  %36 = or i64 %35, 17179945472, !dbg !779
  store i64 %36, ptr addrspace(271) %28, align 8, !dbg !780
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 120, !dbg !781
  store i64 6, ptr addrspace(271) %37, align 8, !dbg !782
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 128, !dbg !783
    #dbg_value(ptr addrspace(271) %38, !700, !DIExpression(), !733)
  store i64 278, ptr addrspace(271) %38, align 8, !dbg !784
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 136, !dbg !785
  store i64 0, ptr addrspace(271) %39, align 8, !dbg !786
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 144, !dbg !787
    #dbg_value(ptr addrspace(271) %40, !700, !DIExpression(), !733)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !788
  %42 = load float, ptr %41, align 4, !dbg !788
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !789
  %44 = load float, ptr %43, align 4, !dbg !789
  %45 = fmul float %42, %44, !dbg !790
  %46 = fptoui float %45 to i32, !dbg !791
  %47 = zext i32 %46 to i64, !dbg !792
  %48 = shl nuw nsw i64 %47, 24, !dbg !793
  %49 = or i64 %48, 4575657221416845440, !dbg !794
  store i64 %49, ptr addrspace(271) %40, align 8, !dbg !795
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 152, !dbg !796
  store i64 1, ptr addrspace(271) %50, align 8, !dbg !797
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 160, !dbg !798
    #dbg_value(ptr addrspace(271) %51, !700, !DIExpression(), !733)
  %52 = lshr exact i32 8, %12, !dbg !799
    #dbg_value(i32 %52, !703, !DIExpression(), !800)
    #dbg_value(!DIArgList(i32 128, i32 %12), !705, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 3, DW_OP_xor, DW_OP_shr, DW_OP_stack_value), !800)
  %53 = zext nneg i32 %52 to i64, !dbg !801
  %54 = or disjoint i64 %53, 4899916394579099648, !dbg !802
  store i64 %54, ptr addrspace(271) %51, align 8, !dbg !803
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 168, !dbg !804
  store i64 21331, ptr addrspace(271) %55, align 8, !dbg !805
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 176, !dbg !806
    #dbg_value(ptr addrspace(271) %56, !700, !DIExpression(), !733)
    #dbg_value(i32 0, !706, !DIExpression(), !800)
  %57 = shl nuw nsw i32 %11, 4
  %58 = or disjoint i32 %12, 4
  %59 = zext nneg i32 %57 to i64, !dbg !807
  br label %60, !dbg !807

60:                                               ; preds = %10, %60
  %61 = phi i64 [ 0, %10 ], [ %73, %60 ]
  %62 = phi ptr addrspace(271) [ %56, %10 ], [ %86, %60 ]
    #dbg_value(ptr addrspace(271) %62, !700, !DIExpression(), !733)
    #dbg_value(i64 %61, !706, !DIExpression(), !800)
  %63 = shl i64 %61, 9, !dbg !808
  %64 = add nuw nsw i64 %63, %59, !dbg !808
  store i64 %64, ptr addrspace(271) %62, align 8, !dbg !811
  %65 = trunc nuw nsw i64 %61 to i32, !dbg !812
  %66 = shl i32 %65, %58, !dbg !812
  %67 = shl i32 %66, 4, !dbg !813
  %68 = add nsw i32 %67, 31744, !dbg !814
  %69 = or i32 %68, 2080374784, !dbg !815
  %70 = sext i32 %69 to i64, !dbg !816
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 8, !dbg !817
  store i64 %70, ptr addrspace(271) %71, align 8, !dbg !818
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !819
    #dbg_value(ptr addrspace(271) %72, !700, !DIExpression(), !733)
  %73 = add nuw nsw i64 %61, 1, !dbg !820
  %74 = trunc i64 %73 to i32, !dbg !821
  %75 = shl i32 %74, 9, !dbg !821
  %76 = add i32 %75, %57, !dbg !821
  %77 = or i32 %76, 268435456, !dbg !821
  %78 = sext i32 %77 to i64, !dbg !822
  store i64 %78, ptr addrspace(271) %72, align 8, !dbg !823
  %79 = trunc nuw nsw i64 %73 to i32, !dbg !824
  %80 = shl i32 %79, %58, !dbg !824
  %81 = shl i32 %80, 4, !dbg !825
  %82 = add nsw i32 %81, 31744, !dbg !826
  %83 = sext i32 %82 to i64, !dbg !827
  %84 = or i64 %83, 2214592512, !dbg !828
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 24, !dbg !829
  store i64 %84, ptr addrspace(271) %85, align 8, !dbg !830
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 32, !dbg !831
    #dbg_value(ptr addrspace(271) %86, !700, !DIExpression(), !733)
    #dbg_value(i64 %73, !706, !DIExpression(), !800)
  %87 = icmp eq i64 %73, %53, !dbg !832
  br i1 %87, label %88, label %60, !dbg !833, !llvm.loop !834

88:                                               ; preds = %60
  %89 = lshr exact i32 256, %12, !dbg !837
    #dbg_value(i32 %89, !707, !DIExpression(), !838)
  store i64 1152921504606846977, ptr addrspace(271) %86, align 8, !dbg !839
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 40, !dbg !840
  store i64 14, ptr addrspace(271) %90, align 8, !dbg !841
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 48, !dbg !842
    #dbg_value(ptr addrspace(271) %91, !700, !DIExpression(), !733)
  store i64 -72057594037796496, ptr addrspace(271) %91, align 8, !dbg !843
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 56, !dbg !844
  store i64 76, ptr addrspace(271) %92, align 8, !dbg !845
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 64, !dbg !846
    #dbg_value(ptr addrspace(271) %93, !700, !DIExpression(), !733)
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !847
  %95 = addrspacecast ptr %94 to ptr addrspace(271), !dbg !848
    #dbg_value(ptr addrspace(271) %95, !711, !DIExpression(), !838)
    #dbg_value(i32 1, !709, !DIExpression(), !838)
    #dbg_value(i32 128, !710, !DIExpression(), !838)
    #dbg_value(i32 0, !713, !DIExpression(), !838)
  %96 = or disjoint i32 %57, 524296
  %97 = zext nneg i32 %96 to i64
  %98 = add nuw nsw i32 %89, %11
  %99 = shl nuw nsw i32 %98, 4
  %100 = or disjoint i32 %99, 268959752
  %101 = zext nneg i32 %100 to i64
  store i64 2594073385365438465, ptr addrspace(271) %93, align 8, !dbg !849
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 72, !dbg !850
  store i64 16, ptr addrspace(271) %102, align 8, !dbg !851
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 80, !dbg !852
    #dbg_value(ptr addrspace(271) %103, !700, !DIExpression(), !733)
  store i64 342, ptr addrspace(271) %103, align 8, !dbg !853
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 28, !dbg !854
  %105 = load float, ptr addrspace(271) %104, align 4, !dbg !854
  %106 = fptoui float %105 to i32, !dbg !855
  %107 = zext i32 %106 to i64, !dbg !856
  %108 = shl nuw nsw i64 %107, 24, !dbg !857
  %109 = or i64 %108, 4575657221416845440, !dbg !858
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 88, !dbg !859
  store i64 %109, ptr addrspace(271) %110, align 8, !dbg !860
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 96, !dbg !861
    #dbg_value(ptr addrspace(271) %111, !700, !DIExpression(), !733)
  store i64 4899916394579099649, ptr addrspace(271) %111, align 8, !dbg !862
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 104, !dbg !863
  store i64 21331, ptr addrspace(271) %112, align 8, !dbg !864
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 112, !dbg !865
    #dbg_value(ptr addrspace(271) %113, !700, !DIExpression(), !733)
  %114 = load float, ptr addrspace(271) %95, align 4, !dbg !866
  %115 = fptosi float %114 to i32, !dbg !867
    #dbg_value(i32 %115, !714, !DIExpression(), !868)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 4, !dbg !869
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !870
  %118 = fptosi float %117 to i32, !dbg !871
    #dbg_value(i32 %118, !717, !DIExpression(), !868)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 32, !dbg !872
  %120 = load float, ptr addrspace(271) %119, align 4, !dbg !873
  %121 = fptosi float %120 to i32, !dbg !874
    #dbg_value(i32 %121, !718, !DIExpression(), !868)
    #dbg_value(i32 poison, !719, !DIExpression(), !868)
  %122 = sub nsw i32 %115, %121
  %123 = shl i32 %122, 4
  %124 = add nsw i32 %123, 31744
  %125 = sext i32 %124 to i64
  %126 = sub nsw i32 %118, %121
  %127 = shl i32 %126, 4
  %128 = add nsw i32 %127, 31744
  %129 = sext i32 %128 to i64
  %130 = shl nsw i64 %129, 16
  %131 = or i64 %130, %125
  %132 = add i32 %115, 128
  %133 = add i32 %132, %121
  %134 = shl i32 %133, 4
  %135 = add nsw i32 %134, 31744
  %136 = sext i32 %135 to i64
  %137 = add nsw i32 %121, %118
  %138 = shl i32 %137, 4
  %139 = add i32 %138, 33792
  %140 = sext i32 %139 to i64
  %141 = shl nsw i64 %140, 16
  %142 = or i64 %141, %136
  store i64 %97, ptr addrspace(271) %113, align 8, !dbg !875
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 120, !dbg !878
  store i64 %131, ptr addrspace(271) %143, align 8, !dbg !879
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 128, !dbg !880
    #dbg_value(ptr addrspace(271) %144, !700, !DIExpression(), !733)
  store i64 %101, ptr addrspace(271) %144, align 8, !dbg !881
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 136, !dbg !882
  store i64 %142, ptr addrspace(271) %145, align 8, !dbg !883
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 144, !dbg !884
    #dbg_value(ptr addrspace(271) %146, !700, !DIExpression(), !733)
    #dbg_value(i32 1, !713, !DIExpression(), !838)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 48, !dbg !885
    #dbg_value(ptr addrspace(271) %147, !711, !DIExpression(), !838)
  store i64 2594073385365438465, ptr addrspace(271) %146, align 8, !dbg !886
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 152, !dbg !850
  store i64 16, ptr addrspace(271) %148, align 8, !dbg !887
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 160, !dbg !888
    #dbg_value(ptr addrspace(271) %149, !700, !DIExpression(), !733)
  store i64 342, ptr addrspace(271) %149, align 8, !dbg !889
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 76, !dbg !854
  %151 = load float, ptr addrspace(271) %150, align 4, !dbg !854
  %152 = fptoui float %151 to i32, !dbg !855
  %153 = zext i32 %152 to i64, !dbg !856
  %154 = shl nuw nsw i64 %153, 24, !dbg !857
  %155 = or i64 %154, 4575657221416845440, !dbg !890
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 168, !dbg !859
  store i64 %155, ptr addrspace(271) %156, align 8, !dbg !891
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 176, !dbg !892
    #dbg_value(ptr addrspace(271) %157, !700, !DIExpression(), !733)
  store i64 4899916394579099649, ptr addrspace(271) %157, align 8, !dbg !893
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 184, !dbg !863
  store i64 21331, ptr addrspace(271) %158, align 8, !dbg !894
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 192, !dbg !895
    #dbg_value(ptr addrspace(271) %159, !700, !DIExpression(), !733)
  %160 = load float, ptr addrspace(271) %147, align 4, !dbg !896
  %161 = fptosi float %160 to i32, !dbg !897
    #dbg_value(i32 %161, !714, !DIExpression(), !868)
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 52, !dbg !869
  %163 = load float, ptr addrspace(271) %162, align 4, !dbg !898
  %164 = fptosi float %163 to i32, !dbg !899
    #dbg_value(i32 %164, !717, !DIExpression(), !868)
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 80, !dbg !872
  %166 = load float, ptr addrspace(271) %165, align 4, !dbg !900
  %167 = fptosi float %166 to i32, !dbg !901
    #dbg_value(i32 %167, !718, !DIExpression(), !868)
  %168 = sub nsw i32 %161, %167
  %169 = shl i32 %168, 4
  %170 = add nsw i32 %169, 31744
  %171 = sext i32 %170 to i64
  %172 = sub nsw i32 %164, %167
  %173 = shl i32 %172, 4
  %174 = add nsw i32 %173, 31744
  %175 = sext i32 %174 to i64
  %176 = shl nsw i64 %175, 16
  %177 = or i64 %176, %171
  %178 = add i32 %161, 128
  %179 = add i32 %178, %167
  %180 = shl i32 %179, 4
  %181 = add nsw i32 %180, 31744
  %182 = sext i32 %181 to i64
  %183 = add nsw i32 %167, %164
  %184 = shl i32 %183, 4
  %185 = add i32 %184, 33792
  %186 = sext i32 %185 to i64
  %187 = shl nsw i64 %186, 16
  %188 = or i64 %187, %182
  store i64 %97, ptr addrspace(271) %159, align 8, !dbg !902
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 200, !dbg !878
  store i64 %177, ptr addrspace(271) %189, align 8, !dbg !903
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 208, !dbg !904
    #dbg_value(ptr addrspace(271) %190, !700, !DIExpression(), !733)
  store i64 %101, ptr addrspace(271) %190, align 8, !dbg !905
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 216, !dbg !882
  store i64 %188, ptr addrspace(271) %191, align 8, !dbg !906
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 224, !dbg !907
    #dbg_value(ptr addrspace(271) %192, !700, !DIExpression(), !733)
    #dbg_value(i32 2, !713, !DIExpression(), !838)
    #dbg_value(ptr addrspace(271) %147, !711, !DIExpression(DW_OP_plus_uconst, 48, DW_OP_stack_value), !838)
  store i64 1152921504606846984, ptr addrspace(271) %192, align 8, !dbg !908
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 232, !dbg !909
  store i64 14, ptr addrspace(271) %193, align 8, !dbg !910
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 240, !dbg !911
    #dbg_value(ptr addrspace(271) %194, !700, !DIExpression(), !733)
  %195 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !912
  %196 = and i32 %195, 1, !dbg !913
  %197 = icmp eq i32 %196, 0, !dbg !914
  %198 = select i1 %197, i64 -72057594037403536, i64 -72057594037403648, !dbg !915
  store i64 %198, ptr addrspace(271) %194, align 8, !dbg !916
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 248, !dbg !917
  store i64 76, ptr addrspace(271) %199, align 8, !dbg !918
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 256, !dbg !919
    #dbg_value(ptr addrspace(271) %200, !700, !DIExpression(), !733)
  store i64 125344325595136, ptr addrspace(271) %200, align 8, !dbg !920
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 264, !dbg !921
  store i64 24, ptr addrspace(271) %201, align 8, !dbg !922
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 272, !dbg !923
    #dbg_value(ptr addrspace(271) %202, !700, !DIExpression(), !733)
  store i64 68, ptr addrspace(271) %202, align 8, !dbg !924
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 280, !dbg !925
  store i64 66, ptr addrspace(271) %203, align 8, !dbg !926
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 288, !dbg !927
    #dbg_value(ptr addrspace(271) %204, !700, !DIExpression(), !733)
  store i64 4575657223564329088, ptr addrspace(271) %204, align 8, !dbg !928
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 296, !dbg !929
  store i64 1, ptr addrspace(271) %205, align 8, !dbg !930
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 304, !dbg !931
    #dbg_value(ptr addrspace(271) %206, !700, !DIExpression(), !733)
  store i64 0, ptr addrspace(271) %206, align 8, !dbg !932
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 312, !dbg !933
  store i64 63, ptr addrspace(271) %207, align 8, !dbg !934
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 320, !dbg !935
    #dbg_value(ptr addrspace(271) %208, !700, !DIExpression(), !733)
  store i64 25165868544, ptr addrspace(271) %208, align 8, !dbg !936
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 328, !dbg !937
  store i64 6, ptr addrspace(271) %209, align 8, !dbg !938
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 336, !dbg !939
    #dbg_value(ptr addrspace(271) %210, !700, !DIExpression(), !733)
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !940
  %212 = load i32, ptr %211, align 4, !dbg !940
  %213 = sext i32 %212 to i64, !dbg !941
  %214 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !942
  %215 = load i32, ptr %214, align 4, !dbg !942
  %216 = add i32 %212, -1, !dbg !943
  %217 = add i32 %216, %215, !dbg !944
  %218 = sext i32 %217 to i64, !dbg !945
  %219 = shl nsw i64 %218, 16, !dbg !946
  %220 = or i64 %219, %213, !dbg !947
  %221 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !948
  %222 = load i32, ptr %221, align 4, !dbg !948
  %223 = sext i32 %222 to i64, !dbg !949
  %224 = shl nsw i64 %223, 32, !dbg !950
  %225 = or i64 %220, %224, !dbg !951
  %226 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !952
  %227 = load i32, ptr %226, align 4, !dbg !952
  %228 = add i32 %222, 65535, !dbg !953
  %229 = add i32 %228, %227, !dbg !954
  %230 = zext i32 %229 to i64, !dbg !955
  %231 = shl i64 %230, 48, !dbg !956
  %232 = or i64 %225, %231, !dbg !957
  store i64 %232, ptr addrspace(271) %210, align 8, !dbg !958
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 344, !dbg !959
  store i64 64, ptr addrspace(271) %233, align 8, !dbg !960
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 352, !dbg !961
    #dbg_value(ptr addrspace(271) %234, !700, !DIExpression(), !733)
  store i64 342, ptr addrspace(271) %234, align 8, !dbg !962
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 360, !dbg !963
  store i64 0, ptr addrspace(271) %235, align 8, !dbg !964
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 368, !dbg !965
    #dbg_value(ptr addrspace(271) %236, !700, !DIExpression(), !733)
  %237 = load i32, ptr %214, align 4, !dbg !966
  %238 = sdiv i32 %237, 32, !dbg !967
    #dbg_value(i32 %238, !720, !DIExpression(), !968)
  %239 = load i32, ptr %211, align 4, !dbg !969
    #dbg_value(i32 %239, !722, !DIExpression(), !968)
  %240 = sdiv i32 128, %238, !dbg !970
    #dbg_value(i32 %240, !723, !DIExpression(), !968)
    #dbg_value(i32 0, !724, !DIExpression(), !968)
  %241 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !971
  store i64 342, ptr %241, align 8, !dbg !972, !DIAssignID !973
    #dbg_assign(i64 342, !644, !DIExpression(DW_OP_LLVM_fragment, 256, 64), !973, ptr %241, !DIExpression(), !733)
  store i32 536870917, ptr %3, align 8, !dbg !974, !DIAssignID !975
    #dbg_assign(i32 536870917, !644, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !975, ptr %3, !DIExpression(), !733)
  %242 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !976
  store ptr addrspace(271) null, ptr %242, align 4, !dbg !977, !DIAssignID !978
    #dbg_assign(ptr addrspace(271) null, !644, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !978, ptr %242, !DIExpression(), !733)
  %243 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !979
  store i32 268435456, ptr %243, align 8, !dbg !980, !DIAssignID !981
    #dbg_assign(i32 268435456, !644, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !981, ptr %243, !DIExpression(), !733)
  %244 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !982
  store i32 1342177285, ptr %244, align 4, !dbg !983, !DIAssignID !984
    #dbg_assign(i32 1342177285, !644, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !984, ptr %244, !DIExpression(), !733)
  %245 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !985
  store i64 -8935141660703031295, ptr %245, align 8, !dbg !986, !DIAssignID !987
    #dbg_assign(i64 -8935141660703031295, !644, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !987, ptr %245, !DIExpression(), !733)
  %246 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !988
  store i64 4097061216, ptr %246, align 8, !dbg !989, !DIAssignID !990
    #dbg_assign(i64 4097061216, !644, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !990, ptr %246, !DIExpression(), !733)
  %247 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !991
  store i64 25165868544, ptr %247, align 8, !dbg !992, !DIAssignID !993
    #dbg_assign(i64 25165868544, !644, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !993, ptr %247, !DIExpression(), !733)
  %248 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !994
  store i8 -128, ptr %248, align 8, !dbg !995, !DIAssignID !996
    #dbg_assign(i8 -128, !644, !DIExpression(DW_OP_LLVM_fragment, 384, 8), !996, ptr %248, !DIExpression(), !733)
  %249 = getelementptr inbounds nuw i8, ptr %3, i64 49, !dbg !997
  store i8 -128, ptr %249, align 1, !dbg !998, !DIAssignID !999
    #dbg_assign(i8 -128, !644, !DIExpression(DW_OP_LLVM_fragment, 392, 8), !999, ptr %249, !DIExpression(), !733)
  %250 = getelementptr inbounds nuw i8, ptr %3, i64 50, !dbg !1000
  store i8 -128, ptr %250, align 2, !dbg !1001, !DIAssignID !1002
    #dbg_assign(i8 -128, !644, !DIExpression(DW_OP_LLVM_fragment, 400, 8), !1002, ptr %250, !DIExpression(), !733)
  %251 = getelementptr inbounds nuw i8, ptr %3, i64 51, !dbg !1003
  store i8 -128, ptr %251, align 1, !dbg !1004, !DIAssignID !1005
    #dbg_assign(i8 -128, !644, !DIExpression(DW_OP_LLVM_fragment, 408, 8), !1005, ptr %251, !DIExpression(), !733)
  %252 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !1006
  store float 1.000000e+00, ptr %252, align 4, !dbg !1007, !DIAssignID !1008
    #dbg_assign(float 1.000000e+00, !644, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1008, ptr %252, !DIExpression(), !733)
    #dbg_value(i32 0, !726, !DIExpression(), !968)
  %253 = icmp sgt i32 %237, 31, !dbg !1009
  br i1 %253, label %254, label %308, !dbg !1010

254:                                              ; preds = %88
  %255 = lshr i32 %237, 6
  %256 = getelementptr inbounds nuw i8, ptr %3, i64 56
  %257 = getelementptr inbounds nuw i8, ptr %3, i64 58
  %258 = getelementptr inbounds nuw i8, ptr %3, i64 72
  %259 = getelementptr inbounds nuw i8, ptr %3, i64 74
  %260 = getelementptr inbounds nuw i8, ptr %3, i64 64
  %261 = getelementptr inbounds nuw i8, ptr %3, i64 80
  br label %262, !dbg !1010

262:                                              ; preds = %254, %279
  %263 = phi i16 [ 5, %254 ], [ %302, %279 ]
  %264 = phi ptr addrspace(271) [ %236, %254 ], [ %305, %279 ]
  %265 = phi i32 [ 0, %254 ], [ %306, %279 ]
  %266 = phi i32 [ 0, %254 ], [ %280, %279 ]
  %267 = phi i32 [ %239, %254 ], [ %292, %279 ]
    #dbg_value(ptr addrspace(271) %264, !700, !DIExpression(), !733)
    #dbg_value(i32 %265, !726, !DIExpression(), !968)
    #dbg_value(i32 %266, !724, !DIExpression(), !968)
    #dbg_value(i32 %267, !722, !DIExpression(), !968)
  %268 = load i1, ptr @sStoryFocusBlurDraw, align 4, !dbg !1011
  br i1 %268, label %269, label %279, !dbg !1012

269:                                              ; preds = %262
  %270 = icmp samesign ult i32 %265, %255, !dbg !1013
  %271 = xor i32 %265, -1, !dbg !1014
  %272 = add nsw i32 %238, %271, !dbg !1014
  %273 = select i1 %270, i32 %265, i32 %272, !dbg !1014
    #dbg_value(i32 %273, !727, !DIExpression(), !1015)
  %274 = icmp slt i32 %273, 4, !dbg !1016
  %275 = trunc i32 %273 to i8, !dbg !1017
  %276 = sub i8 4, %275, !dbg !1017
  %277 = mul i8 %276, 28, !dbg !1017
  %278 = select i1 %274, i8 %277, i8 0, !dbg !1018
  store i8 %278, ptr %251, align 1, !dbg !1019, !DIAssignID !1020
    #dbg_assign(i8 %278, !644, !DIExpression(DW_OP_LLVM_fragment, 408, 8), !1020, ptr %251, !DIExpression(), !733)
  br label %279, !dbg !1021

279:                                              ; preds = %269, %262
  %280 = add nuw nsw i32 %266, %240, !dbg !1022
    #dbg_value(i32 %280, !725, !DIExpression(), !968)
  %281 = trunc i32 %266 to i16, !dbg !1023
  %282 = shl i16 %281, 4, !dbg !1023
  %283 = or disjoint i16 %282, 8, !dbg !1023
  store i16 %283, ptr %256, align 8, !dbg !1024, !DIAssignID !1025
    #dbg_assign(i16 %283, !644, !DIExpression(DW_OP_LLVM_fragment, 448, 16), !1025, ptr %256, !DIExpression(), !733)
  store i16 8, ptr %257, align 2, !dbg !1026, !DIAssignID !1027
    #dbg_assign(i16 8, !644, !DIExpression(DW_OP_LLVM_fragment, 464, 16), !1027, ptr %257, !DIExpression(), !733)
  %284 = trunc i32 %280 to i16, !dbg !1028
  %285 = shl i16 %284, 4, !dbg !1028
  %286 = or disjoint i16 %285, 8, !dbg !1028
  store i16 %286, ptr %258, align 8, !dbg !1029, !DIAssignID !1030
    #dbg_assign(i16 %286, !644, !DIExpression(DW_OP_LLVM_fragment, 576, 16), !1030, ptr %258, !DIExpression(), !733)
  store i16 2040, ptr %259, align 2, !dbg !1031, !DIAssignID !1032
    #dbg_assign(i16 2040, !644, !DIExpression(DW_OP_LLVM_fragment, 592, 16), !1032, ptr %259, !DIExpression(), !733)
  %287 = shl i32 %267, 4, !dbg !1033
  %288 = add nsw i32 %287, 28672, !dbg !1034
    #dbg_assign(!DIArgList(i64 poison, i64 poison), !644, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744069414584320, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 512, 64), !1035, ptr %260, !DIExpression(), !733)
  %289 = and i32 %288, 65520, !dbg !1036
  %290 = zext nneg i32 %289 to i64, !dbg !1037
    #dbg_assign(i32 %289, !644, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 1912602624, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 512, 64), !1038, ptr %260, !DIExpression(), !733)
  %291 = or disjoint i64 %290, -72057592125325312, !dbg !1039
  store i64 %291, ptr %260, align 8, !dbg !1040, !DIAssignID !1041
    #dbg_assign(i64 %291, !644, !DIExpression(DW_OP_LLVM_fragment, 512, 64), !1041, ptr %260, !DIExpression(), !733)
  %292 = add nsw i32 %267, 32, !dbg !1042
  %293 = shl i32 %292, 4, !dbg !1043
  %294 = add nsw i32 %293, 28672, !dbg !1044
    #dbg_assign(!DIArgList(i64 poison, i64 poison), !644, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 18446744069414584320, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 640, 64), !1045, ptr %261, !DIExpression(), !733)
  %295 = and i32 %294, 65520, !dbg !1046
  %296 = zext nneg i32 %295 to i64, !dbg !1047
    #dbg_assign(i32 %295, !644, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 2382364672, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 640, 64), !1048, ptr %261, !DIExpression(), !733)
  %297 = or disjoint i64 %296, -72057591655563264, !dbg !1049
  store i64 %297, ptr %261, align 8, !dbg !1050, !DIAssignID !1051
    #dbg_assign(i64 %297, !644, !DIExpression(DW_OP_LLVM_fragment, 640, 64), !1051, ptr %261, !DIExpression(), !733)
    #dbg_value(i32 %280, !724, !DIExpression(), !968)
    #dbg_value(i32 %292, !722, !DIExpression(), !968)
  %298 = addrspacecast ptr addrspace(271) %264 to ptr, !dbg !1052
  %299 = zext i16 %263 to i32, !dbg !1053
  %300 = shl nuw nsw i32 %299, 4, !dbg !1054
  %301 = call ptr @memcpy(ptr noundef %298, ptr noundef nonnull %245, i32 noundef %300) #13, !dbg !1055
  %302 = load i16, ptr %3, align 8, !dbg !1056
  %303 = zext i16 %302 to i32, !dbg !1057
  %304 = shl nuw nsw i32 %303, 4, !dbg !1058
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 %304, !dbg !1059
    #dbg_value(ptr addrspace(271) %305, !700, !DIExpression(), !733)
  %306 = add nuw nsw i32 %265, 1, !dbg !1060
    #dbg_value(i32 %306, !726, !DIExpression(), !968)
  %307 = icmp eq i32 %306, %238, !dbg !1061
  br i1 %307, label %308, label %262, !dbg !1062, !llvm.loop !1063

308:                                              ; preds = %279, %88
  %309 = phi ptr addrspace(271) [ %236, %88 ], [ %305, %279 ], !dbg !733
  %310 = addrspacecast ptr addrspace(271) %309 to ptr, !dbg !1066
  call void @Dma_EndDirect(ptr noundef %310) #13, !dbg !1067
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1068
  ret void, !dbg !1069
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgPanBlur_RestoreEnv() local_unnamed_addr #0 !dbg !292 {
  %1 = tail call ptr @Dma_BeginDirect() #13, !dbg !1070
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1071
    #dbg_value(ptr addrspace(271) %2, !294, !DIExpression(), !1072)
  store i64 1152921504606879750, ptr addrspace(271) %2, align 8, !dbg !1073
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !1074
  store i64 14, ptr addrspace(271) %3, align 8, !dbg !1075
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !1076
    #dbg_value(ptr addrspace(271) %4, !294, !DIExpression(), !1072)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1077
  %6 = and i32 %5, 1, !dbg !1078
  %7 = icmp eq i32 %6, 0, !dbg !1079
  %8 = select i1 %7, i64 524400, i64 524288, !dbg !1080
  store i64 %8, ptr addrspace(271) %4, align 8, !dbg !1081
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !1082
  store i64 76, ptr addrspace(271) %9, align 8, !dbg !1083
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !1084
    #dbg_value(ptr addrspace(271) %10, !294, !DIExpression(), !1072)
  store i64 125344325595136, ptr addrspace(271) %10, align 8, !dbg !1085
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !1086
  store i64 24, ptr addrspace(271) %11, align 8, !dbg !1087
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !1088
    #dbg_value(ptr addrspace(271) %12, !294, !DIExpression(), !1072)
  store i64 125819314623152128, ptr addrspace(271) %12, align 8, !dbg !1089
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !1090
  store i64 64, ptr addrspace(271) %13, align 8, !dbg !1091
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1092
    #dbg_value(ptr addrspace(271) %14, !294, !DIExpression(), !1072)
  store i64 458752, ptr addrspace(271) %14, align 8, !dbg !1093
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 72, !dbg !1094
  store i64 71, ptr addrspace(271) %15, align 8, !dbg !1095
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 80, !dbg !1096
    #dbg_value(ptr addrspace(271) %16, !294, !DIExpression(), !1072)
  store i64 822083808, ptr addrspace(271) %16, align 8, !dbg !1097
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !1098
  store i64 78, ptr addrspace(271) %17, align 8, !dbg !1099
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !1100
    #dbg_value(ptr addrspace(271) %18, !294, !DIExpression(), !1072)
  store i64 0, ptr addrspace(271) %18, align 8, !dbg !1101
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !1102
  store i64 8, ptr addrspace(271) %19, align 8, !dbg !1103
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !1104
    #dbg_value(ptr addrspace(271) %20, !294, !DIExpression(), !1072)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1105
  tail call void @Dma_EndDirect(ptr noundef %21) #13, !dbg !1106
  ret void, !dbg !1107
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !1108 dso_local ptr @Battle_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @StgPanBlur_UpdateView(ptr noundef %0) local_unnamed_addr #0 !dbg !1266 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1323
    #dbg_assign(i1 poison, !1271, !DIExpression(), !1323, ptr %2, !DIExpression(), !1324)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1325
    #dbg_assign(i1 poison, !1273, !DIExpression(), !1325, ptr %3, !DIExpression(), !1324)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1326
    #dbg_assign(i1 poison, !1274, !DIExpression(), !1326, ptr %4, !DIExpression(), !1324)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1327
    #dbg_assign(i1 poison, !1275, !DIExpression(), !1327, ptr %5, !DIExpression(), !1324)
    #dbg_value(ptr %0, !1270, !DIExpression(), !1324)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #15, !dbg !1328
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(16) @__const.StgPanBlur_UpdateView.dirPrev, i64 16, i1 false), !dbg !1329, !DIAssignID !1330
    #dbg_assign(i1 poison, !1271, !DIExpression(), !1330, ptr %2, !DIExpression(), !1324)
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1331
    #dbg_value(ptr addrspace(271) %6, !1272, !DIExpression(), !1324)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !1332
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) @__const.StgPanBlur_UpdateView.dirPrev, i64 16, i1 false), !dbg !1333, !DIAssignID !1334
    #dbg_assign(i1 poison, !1273, !DIExpression(), !1334, ptr %3, !DIExpression(), !1324)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !1335
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, ptr noundef nonnull align 4 dereferenceable(16) @__const.StgPanBlur_UpdateView.dirPrev, i64 16, i1 false), !dbg !1336, !DIAssignID !1337
    #dbg_assign(i1 poison, !1274, !DIExpression(), !1337, ptr %4, !DIExpression(), !1324)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !1338
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %5, ptr noundef nonnull align 4 dereferenceable(16) @__const.StgPanBlur_UpdateView.dirPrev, i64 16, i1 false), !dbg !1339, !DIAssignID !1340
    #dbg_assign(i1 poison, !1275, !DIExpression(), !1340, ptr %5, !DIExpression(), !1324)
  %7 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1341
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1342
  %9 = load i32, ptr %8, align 4, !dbg !1342
  %10 = getelementptr %struct.BtlCamView, ptr addrspace(271) %7, i32 %9, !dbg !1343
    #dbg_value(ptr addrspace(271) %10, !1276, !DIExpression(), !1324)
    #dbg_value(float 0.000000e+00, !1318, !DIExpression(), !1324)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1344
  tail call void @Mtx_Copy(ptr noundef nonnull %11, ptr noundef %0) #13, !dbg !1345
  %12 = getelementptr i8, ptr addrspace(271) %10, i32 1888, !dbg !1346
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1347
  tail call void @Mtx_InverseRT(ptr noundef %0, ptr noundef %13) #13, !dbg !1348
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1349
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1349
  store float 0.000000e+00, ptr %15, align 4, !dbg !1350
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !1351
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !1351
  store float 0.000000e+00, ptr %17, align 4, !dbg !1352
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %14) #13, !dbg !1353
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %16) #13, !dbg !1354
  call void @Vec3_Cross(ptr noundef nonnull %2, ptr noundef nonnull %5, ptr noundef nonnull %4) #13, !dbg !1355
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %16, ptr noundef nonnull %14) #13, !dbg !1356
  %18 = call float @Vec3_Length(ptr noundef nonnull %3) #13, !dbg !1357
    #dbg_value(float %18, !1318, !DIExpression(), !1324)
  %19 = fcmp ult float %18, 1.000000e+00, !dbg !1359
  br i1 %19, label %40, label %20, !dbg !1361

20:                                               ; preds = %1
  %21 = fcmp olt float %18, 2.500000e+00, !dbg !1362
  br i1 %21, label %22, label %26, !dbg !1365

22:                                               ; preds = %20
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1366
  %24 = load float, ptr %23, align 4, !dbg !1368
  %25 = fadd float %24, 0x3FB9999980000000, !dbg !1369
  store float %25, ptr %23, align 4, !dbg !1370
  br label %26, !dbg !1371

26:                                               ; preds = %22, %20
  %27 = fcmp oge float %18, 2.500000e+00, !dbg !1372
  %28 = fcmp olt float %18, 4.000000e+00
  %29 = and i1 %27, %28, !dbg !1374
  br i1 %29, label %30, label %34, !dbg !1374

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1375
  %32 = load float, ptr %31, align 4, !dbg !1377
  %33 = fadd float %32, 0xBFC3333320000000, !dbg !1378
  store float %33, ptr %31, align 4, !dbg !1379
  br label %34, !dbg !1380

34:                                               ; preds = %30, %26
  %35 = fcmp ogt float %18, 4.000000e+00, !dbg !1381
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 132
  %37 = load float, ptr %36, align 4, !dbg !1324
  br i1 %35, label %38, label %44, !dbg !1383

38:                                               ; preds = %34
  %39 = fadd float %37, 0x3FB9999980000000, !dbg !1384
  store float %39, ptr %36, align 4, !dbg !1386
  br label %44, !dbg !1387

40:                                               ; preds = %1
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1388
  %42 = load float, ptr %41, align 4, !dbg !1390
  %43 = fadd float %42, 0xBFC3333320000000, !dbg !1391
  store float %43, ptr %41, align 4, !dbg !1392
  br label %44

44:                                               ; preds = %34, %38, %40
  %45 = phi float [ %43, %40 ], [ %39, %38 ], [ %37, %34 ], !dbg !1393
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1393
  %47 = fcmp ogt float %45, 1.000000e+00, !dbg !1395
  br i1 %47, label %48, label %49, !dbg !1396

48:                                               ; preds = %44
  store float 1.000000e+00, ptr %46, align 4, !dbg !1397
  br label %52, !dbg !1399

49:                                               ; preds = %44
  %50 = fcmp olt float %45, 0.000000e+00, !dbg !1401
  br i1 %50, label %51, label %52, !dbg !1402

51:                                               ; preds = %49
  store float 0.000000e+00, ptr %46, align 4, !dbg !1403
  br label %94, !dbg !1405

52:                                               ; preds = %48, %49
  %53 = phi float [ 1.000000e+00, %48 ], [ %45, %49 ], !dbg !1406
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !1407
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !1407
  %56 = fmul float %55, 1.000000e+02, !dbg !1408
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !1409
  %58 = fcmp ogt float %56, 1.000000e+00, !dbg !1410
  %59 = select i1 %58, float 1.000000e+00, float %56, !dbg !1412
  %60 = fcmp olt float %59, -1.000000e+00, !dbg !1413
  %61 = select i1 %60, float -1.000000e+00, float %59, !dbg !1415
  store float %61, ptr %57, align 4, !dbg !1324
    #dbg_value(i32 0, !1319, !DIExpression(), !1324)
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 128
  %63 = addrspacecast ptr %0 to ptr addrspace(271)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 176
    #dbg_value(i32 0, !1319, !DIExpression(), !1324)
    #dbg_value(i32 0, !1319, !DIExpression(), !1324)
  %65 = load float, ptr %62, align 4, !dbg !1416
  %66 = fmul float %65, %53, !dbg !1417
  %67 = fptosi float %66 to i32, !dbg !1418
    #dbg_value(i32 %67, !1320, !DIExpression(), !1419)
  %68 = call i32 @llvm.smax.i32(i32 %67, i32 0), !dbg !1420
    #dbg_value(i32 %68, !1320, !DIExpression(), !1419)
  store float %61, ptr addrspace(271) %64, align 4, !dbg !1422
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 180, !dbg !1423
  store float 0.000000e+00, ptr addrspace(271) %69, align 4, !dbg !1424
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 184, !dbg !1425
  store float 0.000000e+00, ptr addrspace(271) %70, align 4, !dbg !1426
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 188, !dbg !1427
  store float 1.000000e+00, ptr addrspace(271) %71, align 4, !dbg !1428
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 192, !dbg !1429
  store float 1.280000e+02, ptr addrspace(271) %72, align 4, !dbg !1430
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 196, !dbg !1431
  store float 1.280000e+02, ptr addrspace(271) %73, align 4, !dbg !1432
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 200, !dbg !1433
  store float 1.280000e+02, ptr addrspace(271) %74, align 4, !dbg !1434
  %75 = uitofp nneg i32 %68 to float, !dbg !1435
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 204, !dbg !1436
  store float %75, ptr addrspace(271) %76, align 4, !dbg !1437
    #dbg_value(i32 1, !1319, !DIExpression(), !1324)
  %77 = load float, ptr %62, align 4, !dbg !1416
  %78 = load float, ptr %46, align 4, !dbg !1406
  %79 = fmul float %77, %78, !dbg !1417
  %80 = fadd float %79, -3.200000e+01, !dbg !1438
  %81 = fptosi float %80 to i32, !dbg !1439
    #dbg_value(i32 %81, !1320, !DIExpression(), !1419)
  %82 = call i32 @llvm.smax.i32(i32 %81, i32 0), !dbg !1440
    #dbg_value(i32 %82, !1320, !DIExpression(), !1419)
  %83 = load float, ptr %57, align 4, !dbg !1441
  %84 = fmul float %83, 2.000000e+00, !dbg !1442
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 224, !dbg !1443
  store float %84, ptr addrspace(271) %85, align 4, !dbg !1444
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 228, !dbg !1423
  store float 0.000000e+00, ptr addrspace(271) %86, align 4, !dbg !1445
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 232, !dbg !1425
  store float 0.000000e+00, ptr addrspace(271) %87, align 4, !dbg !1446
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 236, !dbg !1427
  store float 1.000000e+00, ptr addrspace(271) %88, align 4, !dbg !1447
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 240, !dbg !1429
  store float 1.280000e+02, ptr addrspace(271) %89, align 4, !dbg !1448
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 244, !dbg !1431
  store float 1.280000e+02, ptr addrspace(271) %90, align 4, !dbg !1449
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 248, !dbg !1433
  store float 1.280000e+02, ptr addrspace(271) %91, align 4, !dbg !1450
  %92 = uitofp nneg i32 %82 to float, !dbg !1451
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 252, !dbg !1436
  store float %92, ptr addrspace(271) %93, align 4, !dbg !1452
    #dbg_value(i32 2, !1319, !DIExpression(), !1324)
  br label %94, !dbg !1453

94:                                               ; preds = %52, %51
  %95 = phi i32 [ 0, %51 ], [ 1, %52 ], !dbg !1324
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !1453
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !1453
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1453
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #15, !dbg !1453
  ret i32 %95, !dbg !1454
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgPanBlur_Term() local_unnamed_addr #0 !dbg !1455 {
  %1 = load ptr addrspace(271), ptr @gStgPanBlur, align 4, !dbg !1456
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1456
  tail call void @Heap_Free(ptr noundef %2) #13, !dbg !1457
  ret void, !dbg !1458
}

; Function Attrs: noimplicitfloat
declare !dbg !1459 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1462 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1466 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1467 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1471 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1474 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1475 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1478 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1482 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1485 dso_local i32 @Tex_Log2Size(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1488 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_DrawGlow(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1493 {
    #dbg_value(i32 %1, !1498, !DIExpression(), !1515)
    #dbg_value(i32 %2, !1499, !DIExpression(), !1515)
    #dbg_value(i32 %145, !1497, !DIExpression(), !1515)
  tail call void @Gfx_AddDefaultEnv() #13, !dbg !1516
  %4 = tail call ptr @Dma_BeginDirect() #13, !dbg !1517
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1518
    #dbg_value(ptr addrspace(271) %5, !1500, !DIExpression(), !1515)
  store i64 1152921504606846989, ptr addrspace(271) %5, align 8, !dbg !1519
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1520
  store i64 14, ptr addrspace(271) %6, align 8, !dbg !1521
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1522
    #dbg_value(ptr addrspace(271) %7, !1500, !DIExpression(), !1515)
  store i64 1, ptr addrspace(271) %7, align 8, !dbg !1523
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !1524
  store i64 70, ptr addrspace(271) %8, align 8, !dbg !1525
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !1526
    #dbg_value(ptr addrspace(271) %9, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %9, align 8, !dbg !1527
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !1528
  store i64 74, ptr addrspace(271) %10, align 8, !dbg !1529
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !1530
    #dbg_value(ptr addrspace(271) %11, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %11, align 8, !dbg !1531
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !1532
  store i64 75, ptr addrspace(271) %12, align 8, !dbg !1533
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !1534
    #dbg_value(ptr addrspace(271) %13, !1500, !DIExpression(), !1515)
  store i64 262480, ptr addrspace(271) %13, align 8, !dbg !1535
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !1536
  store i64 76, ptr addrspace(271) %14, align 8, !dbg !1537
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !1538
    #dbg_value(ptr addrspace(271) %15, !1500, !DIExpression(), !1515)
  store i64 5117051104, ptr addrspace(271) %15, align 8, !dbg !1539
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88, !dbg !1540
  store i64 78, ptr addrspace(271) %16, align 8, !dbg !1541
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !1542
    #dbg_value(ptr addrspace(271) %17, !1500, !DIExpression(), !1515)
  store i64 131941395363840, ptr addrspace(271) %17, align 8, !dbg !1543
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !1544
  store i64 24, ptr addrspace(271) %18, align 8, !dbg !1545
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !1546
    #dbg_value(ptr addrspace(271) %19, !1500, !DIExpression(), !1515)
  store i64 71776119077928960, ptr addrspace(271) %19, align 8, !dbg !1547
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 120, !dbg !1548
  store i64 64, ptr addrspace(271) %20, align 8, !dbg !1549
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !1550
    #dbg_value(ptr addrspace(271) %21, !1500, !DIExpression(), !1515)
  store i64 7679409897482, ptr addrspace(271) %21, align 8, !dbg !1551
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !1552
  store i64 8, ptr addrspace(271) %22, align 8, !dbg !1553
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !1554
    #dbg_value(ptr addrspace(271) %23, !1500, !DIExpression(), !1515)
  store i64 549755813988, ptr addrspace(271) %23, align 8, !dbg !1555
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 152, !dbg !1556
  store i64 66, ptr addrspace(271) %24, align 8, !dbg !1557
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 160, !dbg !1558
    #dbg_value(ptr addrspace(271) %25, !1500, !DIExpression(), !1515)
  store i64 96, ptr addrspace(271) %25, align 8, !dbg !1559
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 168, !dbg !1560
  store i64 20, ptr addrspace(271) %26, align 8, !dbg !1561
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 176, !dbg !1562
    #dbg_value(ptr addrspace(271) %27, !1500, !DIExpression(), !1515)
  store i64 196608, ptr addrspace(271) %27, align 8, !dbg !1563
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 184, !dbg !1564
  store i64 71, ptr addrspace(271) %28, align 8, !dbg !1565
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192, !dbg !1566
    #dbg_value(ptr addrspace(271) %29, !1500, !DIExpression(), !1515)
  store i64 70, ptr addrspace(271) %29, align 8, !dbg !1567
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 200, !dbg !1568
  store i64 0, ptr addrspace(271) %30, align 8, !dbg !1569
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208, !dbg !1570
    #dbg_value(ptr addrspace(271) %31, !1500, !DIExpression(), !1515)
  store i64 4575657223555907584, ptr addrspace(271) %31, align 8, !dbg !1571
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 216, !dbg !1572
  store i64 1, ptr addrspace(271) %32, align 8, !dbg !1573
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 224, !dbg !1574
    #dbg_value(ptr addrspace(271) %33, !1500, !DIExpression(), !1515)
  store i64 2594073385365405697, ptr addrspace(271) %33, align 8, !dbg !1575
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 232, !dbg !1576
  store i64 85, ptr addrspace(271) %34, align 8, !dbg !1577
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240, !dbg !1578
    #dbg_value(ptr addrspace(271) %35, !1500, !DIExpression(), !1515)
  store i64 2013296640, ptr addrspace(271) %35, align 8, !dbg !1579
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !1580
  store i64 2281736192, ptr addrspace(271) %36, align 8, !dbg !1581
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 256, !dbg !1582
    #dbg_value(ptr addrspace(271) %37, !1500, !DIExpression(), !1515)
  store i64 1152921504606846982, ptr addrspace(271) %37, align 8, !dbg !1583
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 264, !dbg !1584
  store i64 14, ptr addrspace(271) %38, align 8, !dbg !1585
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 272, !dbg !1586
    #dbg_value(ptr addrspace(271) %39, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %39, align 8, !dbg !1587
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 280, !dbg !1588
  store i64 63, ptr addrspace(271) %40, align 8, !dbg !1589
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288, !dbg !1590
    #dbg_value(ptr addrspace(271) %41, !1500, !DIExpression(), !1515)
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1591
  %43 = and i32 %42, 1, !dbg !1592
  %44 = icmp eq i32 %43, 0, !dbg !1593
  %45 = select i1 %44, i64 2305843036661353984, i64 2305843036661350400, !dbg !1594
  store i64 %45, ptr addrspace(271) %41, align 8, !dbg !1595
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 296, !dbg !1596
  store i64 6, ptr addrspace(271) %46, align 8, !dbg !1597
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 304, !dbg !1598
    #dbg_value(ptr addrspace(271) %47, !1500, !DIExpression(), !1515)
  store i64 68, ptr addrspace(271) %47, align 8, !dbg !1599
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !1600
  store i64 66, ptr addrspace(271) %48, align 8, !dbg !1601
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 320, !dbg !1602
    #dbg_value(ptr addrspace(271) %49, !1500, !DIExpression(), !1515)
  store i64 196608, ptr addrspace(271) %49, align 8, !dbg !1603
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 328, !dbg !1604
  store i64 71, ptr addrspace(271) %50, align 8, !dbg !1605
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 336, !dbg !1606
    #dbg_value(ptr addrspace(271) %51, !1500, !DIExpression(), !1515)
  store i64 342, ptr addrspace(271) %51, align 8, !dbg !1607
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 344, !dbg !1608
  store i64 0, ptr addrspace(271) %52, align 8, !dbg !1609
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 352, !dbg !1610
    #dbg_value(ptr addrspace(271) %53, !1500, !DIExpression(), !1515)
  %54 = zext i32 %1 to i64, !dbg !1611
  %55 = or disjoint i64 %54, 4575657221408423936, !dbg !1612
  store i64 %55, ptr addrspace(271) %53, align 8, !dbg !1613
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 360, !dbg !1614
  store i64 1, ptr addrspace(271) %56, align 8, !dbg !1615
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 368, !dbg !1616
    #dbg_value(ptr addrspace(271) %57, !1500, !DIExpression(), !1515)
  store i64 4899916394579099664, ptr addrspace(271) %57, align 8, !dbg !1617
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 376, !dbg !1618
  store i64 21331, ptr addrspace(271) %58, align 8, !dbg !1619
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 384, !dbg !1620
    #dbg_value(ptr addrspace(271) %59, !1500, !DIExpression(), !1515)
    #dbg_value(i32 0, !1502, !DIExpression(), !1515)
    #dbg_value(i32 0, !1501, !DIExpression(), !1515)
  br label %60, !dbg !1621

60:                                               ; preds = %3, %60
  %61 = phi i64 [ 0, %3 ], [ %79, %60 ]
  %62 = phi i64 [ 0, %3 ], [ %72, %60 ]
  %63 = phi ptr addrspace(271) [ %59, %3 ], [ %78, %60 ]
    #dbg_value(ptr addrspace(271) %63, !1500, !DIExpression(), !1515)
    #dbg_value(i64 %62, !1501, !DIExpression(), !1515)
    #dbg_value(i64 %61, !1502, !DIExpression(), !1515)
  %64 = shl nuw nsw i64 %62, 9, !dbg !1622
  store i64 %64, ptr addrspace(271) %63, align 8, !dbg !1625
  %65 = shl i64 %61, 4, !dbg !1626
  %66 = shl i64 %61, 36, !dbg !1627
  %67 = add i64 %66, 131941395333120, !dbg !1627
  %68 = ashr exact i64 %67, 32, !dbg !1627
  %69 = or i64 %68, 2013265920, !dbg !1627
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 8, !dbg !1628
  store i64 %69, ptr addrspace(271) %70, align 8, !dbg !1629
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !1630
    #dbg_value(ptr addrspace(271) %71, !1500, !DIExpression(), !1515)
  %72 = add nuw nsw i64 %62, 1, !dbg !1631
  %73 = shl nuw nsw i64 %72, 9, !dbg !1632
  %74 = add nuw nsw i64 %73, 469762048, !dbg !1633
  store i64 %74, ptr addrspace(271) %71, align 8, !dbg !1634
  %75 = add nuw nsw i64 %65, 30976, !dbg !1635
  %76 = or i64 %75, 2281701376, !dbg !1636
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 24, !dbg !1637
  store i64 %76, ptr addrspace(271) %77, align 8, !dbg !1638
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 32, !dbg !1639
    #dbg_value(ptr addrspace(271) %78, !1500, !DIExpression(), !1515)
  %79 = add nuw nsw i64 %61, 16, !dbg !1640
    #dbg_value(i64 %72, !1501, !DIExpression(), !1515)
    #dbg_value(i64 %79, !1502, !DIExpression(), !1515)
  %80 = icmp eq i64 %72, 16, !dbg !1641
  br i1 %80, label %81, label %60, !dbg !1642, !llvm.loop !1643

81:                                               ; preds = %60
  store i64 1152921504606846985, ptr addrspace(271) %78, align 8, !dbg !1646
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 40, !dbg !1647
  store i64 14, ptr addrspace(271) %82, align 8, !dbg !1648
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 48, !dbg !1649
    #dbg_value(ptr addrspace(271) %83, !1500, !DIExpression(), !1515)
  store i64 5117051104, ptr addrspace(271) %83, align 8, !dbg !1650
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 56, !dbg !1651
  store i64 78, ptr addrspace(271) %84, align 8, !dbg !1652
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 64, !dbg !1653
    #dbg_value(ptr addrspace(271) %85, !1500, !DIExpression(), !1515)
  store i64 131440, ptr addrspace(271) %85, align 8, !dbg !1654
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 72, !dbg !1655
  store i64 76, ptr addrspace(271) %86, align 8, !dbg !1656
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 80, !dbg !1657
    #dbg_value(ptr addrspace(271) %87, !1500, !DIExpression(), !1515)
  store i64 136339441875968, ptr addrspace(271) %87, align 8, !dbg !1658
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 88, !dbg !1659
  store i64 24, ptr addrspace(271) %88, align 8, !dbg !1660
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 96, !dbg !1661
    #dbg_value(ptr addrspace(271) %89, !1500, !DIExpression(), !1515)
  store i64 35747322050576384, ptr addrspace(271) %89, align 8, !dbg !1662
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 104, !dbg !1663
  store i64 64, ptr addrspace(271) %90, align 8, !dbg !1664
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 112, !dbg !1665
    #dbg_value(ptr addrspace(271) %91, !1500, !DIExpression(), !1515)
  store i64 4380870819850, ptr addrspace(271) %91, align 8, !dbg !1666
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 120, !dbg !1667
  store i64 8, ptr addrspace(271) %92, align 8, !dbg !1668
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 128, !dbg !1669
    #dbg_value(ptr addrspace(271) %93, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %93, align 8, !dbg !1670
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 136, !dbg !1671
  store i64 63, ptr addrspace(271) %94, align 8, !dbg !1672
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 144, !dbg !1673
    #dbg_value(ptr addrspace(271) %95, !1500, !DIExpression(), !1515)
  %96 = tail call i32 @Tex_Log2Size(i32 noundef 256) #13, !dbg !1674
  %97 = sext i32 %96 to i64, !dbg !1675
  %98 = shl nsw i64 %97, 26, !dbg !1676
  %99 = tail call i32 @Tex_Log2Size(i32 noundef 256) #13, !dbg !1677
  %100 = sext i32 %99 to i64, !dbg !1678
  %101 = shl nsw i64 %100, 30, !dbg !1679
  %102 = or i64 %98, %101, !dbg !1680
  %103 = or disjoint i64 %102, 76288, !dbg !1680
  store i64 %103, ptr addrspace(271) %95, align 8, !dbg !1681
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 152, !dbg !1682
  store i64 6, ptr addrspace(271) %104, align 8, !dbg !1683
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 160, !dbg !1684
    #dbg_value(ptr addrspace(271) %105, !1500, !DIExpression(), !1515)
  store i64 342, ptr addrspace(271) %105, align 8, !dbg !1685
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 168, !dbg !1686
  store i64 0, ptr addrspace(271) %106, align 8, !dbg !1687
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 176, !dbg !1688
    #dbg_value(ptr addrspace(271) %107, !1500, !DIExpression(), !1515)
  store i64 4575657223564329088, ptr addrspace(271) %107, align 8, !dbg !1689
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 184, !dbg !1690
  store i64 1, ptr addrspace(271) %108, align 8, !dbg !1691
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 192, !dbg !1692
    #dbg_value(ptr addrspace(271) %109, !1500, !DIExpression(), !1515)
  store i64 4899916394579099656, ptr addrspace(271) %109, align 8, !dbg !1693
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 200, !dbg !1694
  store i64 21331, ptr addrspace(271) %110, align 8, !dbg !1695
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 208, !dbg !1696
    #dbg_value(ptr addrspace(271) %111, !1500, !DIExpression(), !1515)
    #dbg_value(i64 0, !1501, !DIExpression(), !1515)
    #dbg_value(i64 0, !1502, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %111, align 8, !dbg !1697
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 216, !dbg !1700
  store i64 2080406528, ptr addrspace(271) %112, align 8, !dbg !1701
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 224, !dbg !1702
    #dbg_value(ptr addrspace(271) %113, !1500, !DIExpression(), !1515)
  store i64 268435968, ptr addrspace(271) %113, align 8, !dbg !1703
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 232, !dbg !1704
  store i64 2214624512, ptr addrspace(271) %114, align 8, !dbg !1705
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 240, !dbg !1706
    #dbg_value(ptr addrspace(271) %115, !1500, !DIExpression(), !1515)
    #dbg_value(i64 1, !1501, !DIExpression(), !1515)
    #dbg_value(i64 16, !1502, !DIExpression(), !1515)
  store i64 512, ptr addrspace(271) %115, align 8, !dbg !1707
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 248, !dbg !1700
  store i64 2080406784, ptr addrspace(271) %116, align 8, !dbg !1708
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 256, !dbg !1709
    #dbg_value(ptr addrspace(271) %117, !1500, !DIExpression(), !1515)
  store i64 268436480, ptr addrspace(271) %117, align 8, !dbg !1710
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 264, !dbg !1704
  store i64 2214624768, ptr addrspace(271) %118, align 8, !dbg !1711
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 272, !dbg !1712
    #dbg_value(ptr addrspace(271) %119, !1500, !DIExpression(), !1515)
    #dbg_value(i64 2, !1501, !DIExpression(), !1515)
    #dbg_value(i64 32, !1502, !DIExpression(), !1515)
  store i64 1024, ptr addrspace(271) %119, align 8, !dbg !1713
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 280, !dbg !1700
  store i64 2080407040, ptr addrspace(271) %120, align 8, !dbg !1714
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 288, !dbg !1715
    #dbg_value(ptr addrspace(271) %121, !1500, !DIExpression(), !1515)
  store i64 268436992, ptr addrspace(271) %121, align 8, !dbg !1716
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 296, !dbg !1704
  store i64 2214625024, ptr addrspace(271) %122, align 8, !dbg !1717
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 304, !dbg !1718
    #dbg_value(ptr addrspace(271) %123, !1500, !DIExpression(), !1515)
    #dbg_value(i64 3, !1501, !DIExpression(), !1515)
    #dbg_value(i64 48, !1502, !DIExpression(), !1515)
  store i64 1536, ptr addrspace(271) %123, align 8, !dbg !1719
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 312, !dbg !1700
  store i64 2080407296, ptr addrspace(271) %124, align 8, !dbg !1720
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 320, !dbg !1721
    #dbg_value(ptr addrspace(271) %125, !1500, !DIExpression(), !1515)
  store i64 268437504, ptr addrspace(271) %125, align 8, !dbg !1722
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 328, !dbg !1704
  store i64 2214625280, ptr addrspace(271) %126, align 8, !dbg !1723
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 336, !dbg !1724
    #dbg_value(ptr addrspace(271) %127, !1500, !DIExpression(), !1515)
    #dbg_value(i64 4, !1501, !DIExpression(), !1515)
    #dbg_value(i64 64, !1502, !DIExpression(), !1515)
  store i64 2048, ptr addrspace(271) %127, align 8, !dbg !1725
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 344, !dbg !1700
  store i64 2080407552, ptr addrspace(271) %128, align 8, !dbg !1726
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 352, !dbg !1727
    #dbg_value(ptr addrspace(271) %129, !1500, !DIExpression(), !1515)
  store i64 268438016, ptr addrspace(271) %129, align 8, !dbg !1728
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 360, !dbg !1704
  store i64 2214625536, ptr addrspace(271) %130, align 8, !dbg !1729
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 368, !dbg !1730
    #dbg_value(ptr addrspace(271) %131, !1500, !DIExpression(), !1515)
    #dbg_value(i64 5, !1501, !DIExpression(), !1515)
    #dbg_value(i64 80, !1502, !DIExpression(), !1515)
  store i64 2560, ptr addrspace(271) %131, align 8, !dbg !1731
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 376, !dbg !1700
  store i64 2080407808, ptr addrspace(271) %132, align 8, !dbg !1732
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 384, !dbg !1733
    #dbg_value(ptr addrspace(271) %133, !1500, !DIExpression(), !1515)
  store i64 268438528, ptr addrspace(271) %133, align 8, !dbg !1734
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 392, !dbg !1704
  store i64 2214625792, ptr addrspace(271) %134, align 8, !dbg !1735
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 400, !dbg !1736
    #dbg_value(ptr addrspace(271) %135, !1500, !DIExpression(), !1515)
    #dbg_value(i64 6, !1501, !DIExpression(), !1515)
    #dbg_value(i64 96, !1502, !DIExpression(), !1515)
  store i64 3072, ptr addrspace(271) %135, align 8, !dbg !1737
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 408, !dbg !1700
  store i64 2080408064, ptr addrspace(271) %136, align 8, !dbg !1738
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 416, !dbg !1739
    #dbg_value(ptr addrspace(271) %137, !1500, !DIExpression(), !1515)
  store i64 268439040, ptr addrspace(271) %137, align 8, !dbg !1740
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 424, !dbg !1704
  store i64 2214626048, ptr addrspace(271) %138, align 8, !dbg !1741
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 432, !dbg !1742
    #dbg_value(ptr addrspace(271) %139, !1500, !DIExpression(), !1515)
    #dbg_value(i64 7, !1501, !DIExpression(), !1515)
    #dbg_value(i64 112, !1502, !DIExpression(), !1515)
  store i64 3584, ptr addrspace(271) %139, align 8, !dbg !1743
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 440, !dbg !1700
  store i64 2080408320, ptr addrspace(271) %140, align 8, !dbg !1744
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 448, !dbg !1745
    #dbg_value(ptr addrspace(271) %141, !1500, !DIExpression(), !1515)
  store i64 268439552, ptr addrspace(271) %141, align 8, !dbg !1746
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 456, !dbg !1704
  store i64 2214626304, ptr addrspace(271) %142, align 8, !dbg !1747
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 464, !dbg !1748
    #dbg_value(ptr addrspace(271) %143, !1500, !DIExpression(), !1515)
    #dbg_value(i64 8, !1501, !DIExpression(), !1515)
    #dbg_value(i64 128, !1502, !DIExpression(), !1515)
  %144 = and i32 %0, 1, !dbg !1749
  %145 = add i32 %144, %0, !dbg !1750
  store i64 1152921504606846986, ptr addrspace(271) %143, align 8, !dbg !1751
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 472, !dbg !1752
  store i64 14, ptr addrspace(271) %146, align 8, !dbg !1753
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 480, !dbg !1754
    #dbg_value(ptr addrspace(271) %147, !1500, !DIExpression(), !1515)
  store i64 5117051104, ptr addrspace(271) %147, align 8, !dbg !1755
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 488, !dbg !1756
  store i64 78, ptr addrspace(271) %148, align 8, !dbg !1757
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 496, !dbg !1758
    #dbg_value(ptr addrspace(271) %149, !1500, !DIExpression(), !1515)
  store i64 66038, ptr addrspace(271) %149, align 8, !dbg !1759
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 504, !dbg !1760
  store i64 76, ptr addrspace(271) %150, align 8, !dbg !1761
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 512, !dbg !1762
    #dbg_value(ptr addrspace(271) %151, !1500, !DIExpression(), !1515)
  store i64 138538465132032, ptr addrspace(271) %151, align 8, !dbg !1763
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 520, !dbg !1764
  store i64 24, ptr addrspace(271) %152, align 8, !dbg !1765
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 528, !dbg !1766
    #dbg_value(ptr addrspace(271) %153, !1500, !DIExpression(), !1515)
  store i64 17732923536900096, ptr addrspace(271) %153, align 8, !dbg !1767
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 536, !dbg !1768
  store i64 64, ptr addrspace(271) %154, align 8, !dbg !1769
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 544, !dbg !1770
    #dbg_value(ptr addrspace(271) %155, !1500, !DIExpression(), !1515)
  store i64 2181845467146, ptr addrspace(271) %155, align 8, !dbg !1771
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 552, !dbg !1772
  store i64 8, ptr addrspace(271) %156, align 8, !dbg !1773
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 560, !dbg !1774
    #dbg_value(ptr addrspace(271) %157, !1500, !DIExpression(), !1515)
  store i64 68, ptr addrspace(271) %157, align 8, !dbg !1775
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 568, !dbg !1776
  store i64 66, ptr addrspace(271) %158, align 8, !dbg !1777
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 576, !dbg !1778
    #dbg_value(ptr addrspace(271) %159, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %159, align 8, !dbg !1779
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 584, !dbg !1780
  store i64 63, ptr addrspace(271) %160, align 8, !dbg !1781
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 592, !dbg !1782
    #dbg_value(ptr addrspace(271) %161, !1500, !DIExpression(), !1515)
  %162 = tail call i32 @Tex_Log2Size(i32 noundef 128) #13, !dbg !1783
  %163 = sext i32 %162 to i64, !dbg !1784
  %164 = shl nsw i64 %163, 26, !dbg !1785
  %165 = tail call i32 @Tex_Log2Size(i32 noundef 128) #13, !dbg !1786
  %166 = sext i32 %165 to i64, !dbg !1787
  %167 = shl nsw i64 %166, 30, !dbg !1788
  %168 = or i64 %164, %167, !dbg !1789
  %169 = or disjoint i64 %168, 44544, !dbg !1789
  store i64 %169, ptr addrspace(271) %161, align 8, !dbg !1790
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 600, !dbg !1791
  store i64 6, ptr addrspace(271) %170, align 8, !dbg !1792
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 608, !dbg !1793
    #dbg_value(ptr addrspace(271) %171, !1500, !DIExpression(), !1515)
  store i64 342, ptr addrspace(271) %171, align 8, !dbg !1794
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 616, !dbg !1795
  store i64 0, ptr addrspace(271) %172, align 8, !dbg !1796
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 624, !dbg !1797
    #dbg_value(ptr addrspace(271) %173, !1500, !DIExpression(), !1515)
  store i64 4575657223564329088, ptr addrspace(271) %173, align 8, !dbg !1798
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 632, !dbg !1799
  store i64 1, ptr addrspace(271) %174, align 8, !dbg !1800
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 640, !dbg !1801
    #dbg_value(ptr addrspace(271) %175, !1500, !DIExpression(), !1515)
  store i64 4899916394579099650, ptr addrspace(271) %175, align 8, !dbg !1802
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 648, !dbg !1803
  store i64 21331, ptr addrspace(271) %176, align 8, !dbg !1804
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 656, !dbg !1805
    #dbg_value(ptr addrspace(271) %177, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %177, align 8, !dbg !1806
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 664, !dbg !1807
  store i64 2113961472, ptr addrspace(271) %178, align 8, !dbg !1808
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 672, !dbg !1809
    #dbg_value(ptr addrspace(271) %179, !1500, !DIExpression(), !1515)
  store i64 134219776, ptr addrspace(271) %179, align 8, !dbg !1810
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 680, !dbg !1811
  store i64 2181071360, ptr addrspace(271) %180, align 8, !dbg !1812
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 688, !dbg !1813
    #dbg_value(ptr addrspace(271) %181, !1500, !DIExpression(), !1515)
  store i64 1048592, ptr addrspace(271) %181, align 8, !dbg !1814
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 696, !dbg !1815
  store i64 2113961472, ptr addrspace(271) %182, align 8, !dbg !1816
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 704, !dbg !1817
    #dbg_value(ptr addrspace(271) %183, !1500, !DIExpression(), !1515)
  store i64 135268368, ptr addrspace(271) %183, align 8, !dbg !1818
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 712, !dbg !1819
  store i64 2181071360, ptr addrspace(271) %184, align 8, !dbg !1820
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 720, !dbg !1821
    #dbg_value(ptr addrspace(271) %185, !1500, !DIExpression(), !1515)
  store i64 1152921504606846991, ptr addrspace(271) %185, align 8, !dbg !1822
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 728, !dbg !1823
  store i64 14, ptr addrspace(271) %186, align 8, !dbg !1824
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 736, !dbg !1825
    #dbg_value(ptr addrspace(271) %187, !1500, !DIExpression(), !1515)
  store i64 66040, ptr addrspace(271) %187, align 8, !dbg !1826
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 744, !dbg !1827
  store i64 77, ptr addrspace(271) %188, align 8, !dbg !1828
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 752, !dbg !1829
    #dbg_value(ptr addrspace(271) %189, !1500, !DIExpression(), !1515)
  store i64 5117051104, ptr addrspace(271) %189, align 8, !dbg !1830
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 760, !dbg !1831
  store i64 79, ptr addrspace(271) %190, align 8, !dbg !1832
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 768, !dbg !1833
    #dbg_value(ptr addrspace(271) %191, !1500, !DIExpression(), !1515)
  store i64 17732923536900096, ptr addrspace(271) %191, align 8, !dbg !1834
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 776, !dbg !1835
  store i64 65, ptr addrspace(271) %192, align 8, !dbg !1836
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 784, !dbg !1837
    #dbg_value(ptr addrspace(271) %193, !1500, !DIExpression(), !1515)
  store i64 138538465132032, ptr addrspace(271) %193, align 8, !dbg !1838
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 792, !dbg !1839
  store i64 25, ptr addrspace(271) %194, align 8, !dbg !1840
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 800, !dbg !1841
    #dbg_value(ptr addrspace(271) %195, !1500, !DIExpression(), !1515)
  store i64 549755813988, ptr addrspace(271) %195, align 8, !dbg !1842
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 808, !dbg !1843
  store i64 67, ptr addrspace(271) %196, align 8, !dbg !1844
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 816, !dbg !1845
    #dbg_value(ptr addrspace(271) %197, !1500, !DIExpression(), !1515)
  %198 = tail call i32 @Tex_Log2Size(i32 noundef 64) #13, !dbg !1846
  %199 = sext i32 %198 to i64, !dbg !1847
  %200 = shl nsw i64 %199, 26, !dbg !1848
  %201 = tail call i32 @Tex_Log2Size(i32 noundef 64) #13, !dbg !1849
  %202 = sext i32 %201 to i64, !dbg !1850
  %203 = shl nsw i64 %202, 30, !dbg !1851
  %204 = or i64 %200, %203, !dbg !1852
  %205 = or disjoint i64 %204, 32512, !dbg !1852
  store i64 %205, ptr addrspace(271) %197, align 8, !dbg !1853
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 824, !dbg !1854
  store i64 6, ptr addrspace(271) %206, align 8, !dbg !1855
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 832, !dbg !1856
    #dbg_value(ptr addrspace(271) %207, !1500, !DIExpression(), !1515)
  %208 = tail call i32 @Tex_Log2Size(i32 noundef 64) #13, !dbg !1857
  %209 = sext i32 %208 to i64, !dbg !1858
  %210 = shl nsw i64 %209, 26, !dbg !1859
  %211 = tail call i32 @Tex_Log2Size(i32 noundef 64) #13, !dbg !1860
  %212 = sext i32 %211 to i64, !dbg !1861
  %213 = shl nsw i64 %212, 30, !dbg !1862
  %214 = or i64 %210, %213, !dbg !1863
  %215 = or disjoint i64 %214, 32448, !dbg !1863
  store i64 %215, ptr addrspace(271) %207, align 8, !dbg !1864
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 840, !dbg !1865
  store i64 7, ptr addrspace(271) %216, align 8, !dbg !1866
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 848, !dbg !1867
    #dbg_value(ptr addrspace(271) %217, !1500, !DIExpression(), !1515)
  store i64 1082332790794, ptr addrspace(271) %217, align 8, !dbg !1868
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 856, !dbg !1869
  store i64 8, ptr addrspace(271) %218, align 8, !dbg !1870
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 864, !dbg !1871
    #dbg_value(ptr addrspace(271) %219, !1500, !DIExpression(), !1515)
  store i64 1082332790794, ptr addrspace(271) %219, align 8, !dbg !1872
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 872, !dbg !1873
  store i64 9, ptr addrspace(271) %220, align 8, !dbg !1874
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 880, !dbg !1875
    #dbg_value(ptr addrspace(271) %221, !1500, !DIExpression(), !1515)
  store i64 96, ptr addrspace(271) %221, align 8, !dbg !1876
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 888, !dbg !1877
  store i64 21, ptr addrspace(271) %222, align 8, !dbg !1878
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 896, !dbg !1879
    #dbg_value(ptr addrspace(271) %223, !1500, !DIExpression(), !1515)
  store i64 96, ptr addrspace(271) %223, align 8, !dbg !1880
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 904, !dbg !1881
  store i64 20, ptr addrspace(271) %224, align 8, !dbg !1882
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 912, !dbg !1883
    #dbg_value(ptr addrspace(271) %225, !1500, !DIExpression(), !1515)
  store i64 549755813988, ptr addrspace(271) %225, align 8, !dbg !1884
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 920, !dbg !1885
  store i64 66, ptr addrspace(271) %226, align 8, !dbg !1886
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 928, !dbg !1887
    #dbg_value(ptr addrspace(271) %227, !1500, !DIExpression(), !1515)
  store i64 549755813988, ptr addrspace(271) %227, align 8, !dbg !1888
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 936, !dbg !1889
  store i64 67, ptr addrspace(271) %228, align 8, !dbg !1890
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 944, !dbg !1891
    #dbg_value(ptr addrspace(271) %229, !1500, !DIExpression(), !1515)
  store i64 196608, ptr addrspace(271) %229, align 8, !dbg !1892
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 952, !dbg !1893
  store i64 71, ptr addrspace(271) %230, align 8, !dbg !1894
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 960, !dbg !1895
    #dbg_value(ptr addrspace(271) %231, !1500, !DIExpression(), !1515)
  store i64 196608, ptr addrspace(271) %231, align 8, !dbg !1896
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 968, !dbg !1897
  store i64 72, ptr addrspace(271) %232, align 8, !dbg !1898
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 976, !dbg !1899
    #dbg_value(ptr addrspace(271) %233, !1500, !DIExpression(), !1515)
  %234 = sext i32 %145 to i64, !dbg !1900
  %235 = or i64 %234, 7205759403792793600, !dbg !1901
  store i64 %235, ptr addrspace(271) %233, align 8, !dbg !1902
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 984, !dbg !1903
  store i64 5460752, ptr addrspace(271) %236, align 8, !dbg !1904
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 992, !dbg !1905
    #dbg_value(ptr addrspace(271) %237, !1500, !DIExpression(), !1515)
    #dbg_value(i32 0, !1501, !DIExpression(), !1515)
  %238 = icmp sgt i32 %145, 0, !dbg !1906
  br i1 %238, label %239, label %283, !dbg !1907

239:                                              ; preds = %81
  %240 = add i32 %0, %144, !dbg !1908
  %241 = and i32 %145, 1, !dbg !1908
  %242 = icmp eq i32 %240, 1, !dbg !1908
  br i1 %242, label %266, label %243, !dbg !1908

243:                                              ; preds = %239
  %244 = and i32 %145, 2147483646, !dbg !1908
  br label %245, !dbg !1908

245:                                              ; preds = %245, %243
  %246 = phi ptr addrspace(271) [ %237, %243 ], [ %260, %245 ]
  %247 = phi i32 [ 0, %243 ], [ %261, %245 ]
  %248 = phi i32 [ 0, %243 ], [ %262, %245 ]
    #dbg_value(ptr addrspace(271) %246, !1500, !DIExpression(), !1515)
    #dbg_value(i32 %247, !1501, !DIExpression(), !1515)
    #dbg_value(i32 poison, !1506, !DIExpression(), !1909)
    #dbg_value(i32 poison, !1503, !DIExpression(), !1909)
  store i64 854, ptr addrspace(271) %246, align 8, !dbg !1910
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 8, !dbg !1911
  store i64 4575657223564329088, ptr addrspace(271) %249, align 8, !dbg !1912
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 16, !dbg !1913
    #dbg_value(ptr addrspace(271) %250, !1500, !DIExpression(), !1515)
  store i64 1048592, ptr addrspace(271) %250, align 8, !dbg !1914
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 24, !dbg !1915
  store i64 2113961472, ptr addrspace(271) %251, align 8, !dbg !1916
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 32, !dbg !1917
    #dbg_value(ptr addrspace(271) %252, !1500, !DIExpression(), !1515)
  store i64 68158480, ptr addrspace(271) %252, align 8, !dbg !1918
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 40, !dbg !1919
  store i64 2181071360, ptr addrspace(271) %253, align 8, !dbg !1920
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 48, !dbg !1921
    #dbg_value(ptr addrspace(271) %254, !1500, !DIExpression(), !1515)
    #dbg_value(i32 %247, !1501, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1515)
  store i64 342, ptr addrspace(271) %254, align 8, !dbg !1922
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 56, !dbg !1911
  store i64 4575657223564329088, ptr addrspace(271) %255, align 8, !dbg !1923
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 64, !dbg !1924
    #dbg_value(ptr addrspace(271) %256, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %256, align 8, !dbg !1925
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 72, !dbg !1915
  store i64 2113961472, ptr addrspace(271) %257, align 8, !dbg !1926
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 80, !dbg !1927
    #dbg_value(ptr addrspace(271) %258, !1500, !DIExpression(), !1515)
  store i64 67109888, ptr addrspace(271) %258, align 8, !dbg !1928
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 88, !dbg !1919
  store i64 2181071360, ptr addrspace(271) %259, align 8, !dbg !1929
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 96, !dbg !1930
    #dbg_value(ptr addrspace(271) %260, !1500, !DIExpression(), !1515)
  %261 = add nuw nsw i32 %247, 2, !dbg !1931
    #dbg_value(i32 %261, !1501, !DIExpression(), !1515)
  %262 = add i32 %248, 2, !dbg !1932
  %263 = icmp eq i32 %262, %244, !dbg !1932
  br i1 %263, label %264, label %245, !dbg !1932, !llvm.loop !1933

264:                                              ; preds = %245
  %265 = icmp eq i32 %241, 0, !dbg !1908
  br i1 %265, label %283, label %266, !dbg !1908

266:                                              ; preds = %264, %239
  %267 = phi ptr addrspace(271) [ %237, %239 ], [ %260, %264 ]
  %268 = phi i32 [ 0, %239 ], [ %261, %264 ]
  %269 = icmp ne i32 %241, 0, !dbg !1935
  tail call void @llvm.assume(i1 %269), !dbg !1935
    #dbg_value(ptr addrspace(271) %267, !1500, !DIExpression(), !1515)
    #dbg_value(i32 %268, !1501, !DIExpression(), !1515)
  %270 = and i32 %268, 1, !dbg !1936
  %271 = icmp eq i32 %270, 0, !dbg !1938
  %272 = select i1 %271, i64 854, i64 342
    #dbg_value(i32 poison, !1506, !DIExpression(), !1909)
    #dbg_value(i32 poison, !1503, !DIExpression(), !1909)
  store i64 %272, ptr addrspace(271) %267, align 8, !dbg !1939
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 8, !dbg !1911
  store i64 4575657223564329088, ptr addrspace(271) %273, align 8, !dbg !1940
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 16, !dbg !1941
    #dbg_value(ptr addrspace(271) %274, !1500, !DIExpression(), !1515)
  %275 = select i1 %271, i32 1048592, i32 0, !dbg !1942
  %276 = zext nneg i32 %275 to i64, !dbg !1942
  store i64 %276, ptr addrspace(271) %274, align 8, !dbg !1943
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 24, !dbg !1915
  store i64 2113961472, ptr addrspace(271) %277, align 8, !dbg !1944
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 32, !dbg !1945
    #dbg_value(ptr addrspace(271) %278, !1500, !DIExpression(), !1515)
  %279 = or disjoint i32 %275, 67109888, !dbg !1946
  %280 = zext nneg i32 %279 to i64, !dbg !1946
  store i64 %280, ptr addrspace(271) %278, align 8, !dbg !1947
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 40, !dbg !1919
  store i64 2181071360, ptr addrspace(271) %281, align 8, !dbg !1948
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 48, !dbg !1949
    #dbg_value(ptr addrspace(271) %282, !1500, !DIExpression(), !1515)
    #dbg_value(i32 %268, !1501, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1515)
  br label %283, !dbg !1950

283:                                              ; preds = %266, %264, %81
  %284 = phi ptr addrspace(271) [ %237, %81 ], [ %260, %264 ], [ %282, %266 ], !dbg !1515
  store i64 1152921504606846986, ptr addrspace(271) %284, align 8, !dbg !1950
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 8, !dbg !1951
  store i64 14, ptr addrspace(271) %285, align 8, !dbg !1952
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 16, !dbg !1953
    #dbg_value(ptr addrspace(271) %286, !1500, !DIExpression(), !1515)
  store i64 131440, ptr addrspace(271) %286, align 8, !dbg !1954
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 24, !dbg !1955
  store i64 76, ptr addrspace(271) %287, align 8, !dbg !1956
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 32, !dbg !1957
    #dbg_value(ptr addrspace(271) %288, !1500, !DIExpression(), !1515)
  store i64 5117051104, ptr addrspace(271) %288, align 8, !dbg !1958
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 40, !dbg !1959
  store i64 78, ptr addrspace(271) %289, align 8, !dbg !1960
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 48, !dbg !1961
    #dbg_value(ptr addrspace(271) %290, !1500, !DIExpression(), !1515)
  store i64 136339441875968, ptr addrspace(271) %290, align 8, !dbg !1962
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 56, !dbg !1963
  store i64 24, ptr addrspace(271) %291, align 8, !dbg !1964
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 64, !dbg !1965
    #dbg_value(ptr addrspace(271) %292, !1500, !DIExpression(), !1515)
  store i64 35747322050576384, ptr addrspace(271) %292, align 8, !dbg !1966
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 72, !dbg !1967
  store i64 64, ptr addrspace(271) %293, align 8, !dbg !1968
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 80, !dbg !1969
    #dbg_value(ptr addrspace(271) %294, !1500, !DIExpression(), !1515)
  store i64 1082332790794, ptr addrspace(271) %294, align 8, !dbg !1970
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 88, !dbg !1971
  store i64 8, ptr addrspace(271) %295, align 8, !dbg !1972
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 96, !dbg !1973
    #dbg_value(ptr addrspace(271) %296, !1500, !DIExpression(), !1515)
  store i64 196608, ptr addrspace(271) %296, align 8, !dbg !1974
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 104, !dbg !1975
  store i64 71, ptr addrspace(271) %297, align 8, !dbg !1976
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 112, !dbg !1977
    #dbg_value(ptr addrspace(271) %298, !1500, !DIExpression(), !1515)
  store i64 549755813988, ptr addrspace(271) %298, align 8, !dbg !1978
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 120, !dbg !1979
  store i64 66, ptr addrspace(271) %299, align 8, !dbg !1980
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 128, !dbg !1981
    #dbg_value(ptr addrspace(271) %300, !1500, !DIExpression(), !1515)
  %301 = zext i32 %2 to i64, !dbg !1982
  %302 = or disjoint i64 %301, 4575657221408423936, !dbg !1983
  store i64 %302, ptr addrspace(271) %300, align 8, !dbg !1984
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 136, !dbg !1985
  store i64 1, ptr addrspace(271) %303, align 8, !dbg !1986
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 144, !dbg !1987
    #dbg_value(ptr addrspace(271) %304, !1500, !DIExpression(), !1515)
  store i64 96, ptr addrspace(271) %304, align 8, !dbg !1988
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 152, !dbg !1989
  store i64 20, ptr addrspace(271) %305, align 8, !dbg !1990
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 160, !dbg !1991
    #dbg_value(ptr addrspace(271) %306, !1500, !DIExpression(), !1515)
  store i64 342, ptr addrspace(271) %306, align 8, !dbg !1992
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 168, !dbg !1993
  store i64 0, ptr addrspace(271) %307, align 8, !dbg !1994
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 176, !dbg !1995
    #dbg_value(ptr addrspace(271) %308, !1500, !DIExpression(), !1515)
  store i64 4899916394579099649, ptr addrspace(271) %308, align 8, !dbg !1996
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 184, !dbg !1997
  store i64 21331, ptr addrspace(271) %309, align 8, !dbg !1998
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 192, !dbg !1999
    #dbg_value(ptr addrspace(271) %310, !1500, !DIExpression(), !1515)
  store i64 262148, ptr addrspace(271) %310, align 8, !dbg !2000
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 200, !dbg !2001
  store i64 2080406528, ptr addrspace(271) %311, align 8, !dbg !2002
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 208, !dbg !2003
    #dbg_value(ptr addrspace(271) %312, !1500, !DIExpression(), !1515)
  store i64 67372036, ptr addrspace(271) %312, align 8, !dbg !2004
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 216, !dbg !2005
  store i64 2214626304, ptr addrspace(271) %313, align 8, !dbg !2006
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 224, !dbg !2007
    #dbg_value(ptr addrspace(271) %314, !1500, !DIExpression(), !1515)
  store i64 1152921504606846988, ptr addrspace(271) %314, align 8, !dbg !2008
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 232, !dbg !2009
  store i64 14, ptr addrspace(271) %315, align 8, !dbg !2010
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 240, !dbg !2011
    #dbg_value(ptr addrspace(271) %316, !1500, !DIExpression(), !1515)
  store i64 262480, ptr addrspace(271) %316, align 8, !dbg !2012
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 248, !dbg !2013
  store i64 76, ptr addrspace(271) %317, align 8, !dbg !2014
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 256, !dbg !2015
    #dbg_value(ptr addrspace(271) %318, !1500, !DIExpression(), !1515)
  store i64 5117051104, ptr addrspace(271) %318, align 8, !dbg !2016
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 264, !dbg !2017
  store i64 78, ptr addrspace(271) %319, align 8, !dbg !2018
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 272, !dbg !2019
    #dbg_value(ptr addrspace(271) %320, !1500, !DIExpression(), !1515)
  store i64 131941395363840, ptr addrspace(271) %320, align 8, !dbg !2020
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 280, !dbg !2021
  store i64 24, ptr addrspace(271) %321, align 8, !dbg !2022
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 288, !dbg !2023
    #dbg_value(ptr addrspace(271) %322, !1500, !DIExpression(), !1515)
  store i64 71776119077928960, ptr addrspace(271) %322, align 8, !dbg !2024
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 296, !dbg !2025
  store i64 64, ptr addrspace(271) %323, align 8, !dbg !2026
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 304, !dbg !2027
    #dbg_value(ptr addrspace(271) %324, !1500, !DIExpression(), !1515)
  store i64 2181845467146, ptr addrspace(271) %324, align 8, !dbg !2028
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 312, !dbg !2029
  store i64 8, ptr addrspace(271) %325, align 8, !dbg !2030
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 320, !dbg !2031
    #dbg_value(ptr addrspace(271) %326, !1500, !DIExpression(), !1515)
  store i64 196608, ptr addrspace(271) %326, align 8, !dbg !2032
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 328, !dbg !2033
  store i64 71, ptr addrspace(271) %327, align 8, !dbg !2034
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 336, !dbg !2035
    #dbg_value(ptr addrspace(271) %328, !1500, !DIExpression(), !1515)
  store i64 549755813988, ptr addrspace(271) %328, align 8, !dbg !2036
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 344, !dbg !2037
  store i64 66, ptr addrspace(271) %329, align 8, !dbg !2038
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 352, !dbg !2039
    #dbg_value(ptr addrspace(271) %330, !1500, !DIExpression(), !1515)
  store i64 4575657223564329088, ptr addrspace(271) %330, align 8, !dbg !2040
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 360, !dbg !2041
  store i64 1, ptr addrspace(271) %331, align 8, !dbg !2042
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 368, !dbg !2043
    #dbg_value(ptr addrspace(271) %332, !1500, !DIExpression(), !1515)
  store i64 96, ptr addrspace(271) %332, align 8, !dbg !2044
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 376, !dbg !2045
  store i64 20, ptr addrspace(271) %333, align 8, !dbg !2046
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 384, !dbg !2047
    #dbg_value(ptr addrspace(271) %334, !1500, !DIExpression(), !1515)
  store i64 342, ptr addrspace(271) %334, align 8, !dbg !2048
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 392, !dbg !2049
  store i64 0, ptr addrspace(271) %335, align 8, !dbg !2050
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 400, !dbg !2051
    #dbg_value(ptr addrspace(271) %336, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %336, align 8, !dbg !2052
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 408, !dbg !2053
  store i64 63, ptr addrspace(271) %337, align 8, !dbg !2054
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 416, !dbg !2055
    #dbg_value(ptr addrspace(271) %338, !1500, !DIExpression(), !1515)
  %339 = tail call i32 @Tex_Log2Size(i32 noundef 128) #13, !dbg !2056
  %340 = sext i32 %339 to i64, !dbg !2057
  %341 = shl nsw i64 %340, 26, !dbg !2058
  %342 = tail call i32 @Tex_Log2Size(i32 noundef 128) #13, !dbg !2059
  %343 = sext i32 %342 to i64, !dbg !2060
  %344 = shl nsw i64 %343, 30, !dbg !2061
  %345 = or i64 %341, %344, !dbg !2062
  %346 = or disjoint i64 %345, 44544, !dbg !2062
  store i64 %346, ptr addrspace(271) %338, align 8, !dbg !2063
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 424, !dbg !2064
  store i64 6, ptr addrspace(271) %347, align 8, !dbg !2065
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 432, !dbg !2066
    #dbg_value(ptr addrspace(271) %348, !1500, !DIExpression(), !1515)
  store i64 4899916394579099652, ptr addrspace(271) %348, align 8, !dbg !2067
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 440, !dbg !2068
  store i64 21331, ptr addrspace(271) %349, align 8, !dbg !2069
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 448, !dbg !2070
    #dbg_value(ptr addrspace(271) %350, !1500, !DIExpression(), !1515)
    #dbg_value(i64 0, !1501, !DIExpression(), !1515)
    #dbg_value(i64 0, !1502, !DIExpression(), !1515)
    #dbg_value(i64 0, !1507, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2071)
    #dbg_value(i64 512, !1510, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2071)
  store i64 524296, ptr addrspace(271) %350, align 8, !dbg !2072
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 456, !dbg !2073
  store i64 2013296640, ptr addrspace(271) %351, align 8, !dbg !2074
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 464, !dbg !2075
    #dbg_value(ptr addrspace(271) %352, !1500, !DIExpression(), !1515)
  store i64 134742536, ptr addrspace(271) %352, align 8, !dbg !2076
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 472, !dbg !2077
  store i64 2281733120, ptr addrspace(271) %353, align 8, !dbg !2078
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 480, !dbg !2079
    #dbg_value(ptr addrspace(271) %354, !1500, !DIExpression(), !1515)
    #dbg_value(i64 32, !1502, !DIExpression(), !1515)
    #dbg_value(i64 1, !1501, !DIExpression(), !1515)
    #dbg_value(i64 512, !1507, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2071)
    #dbg_value(i64 1024, !1510, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2071)
  store i64 524808, ptr addrspace(271) %354, align 8, !dbg !2080
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 488, !dbg !2073
  store i64 2013297664, ptr addrspace(271) %355, align 8, !dbg !2081
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 496, !dbg !2082
    #dbg_value(ptr addrspace(271) %356, !1500, !DIExpression(), !1515)
  store i64 134743048, ptr addrspace(271) %356, align 8, !dbg !2083
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 504, !dbg !2077
  store i64 2281734144, ptr addrspace(271) %357, align 8, !dbg !2084
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 512, !dbg !2085
    #dbg_value(ptr addrspace(271) %358, !1500, !DIExpression(), !1515)
    #dbg_value(i64 64, !1502, !DIExpression(), !1515)
    #dbg_value(i64 2, !1501, !DIExpression(), !1515)
    #dbg_value(i64 1024, !1507, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2071)
    #dbg_value(i64 1536, !1510, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2071)
  store i64 525320, ptr addrspace(271) %358, align 8, !dbg !2086
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 520, !dbg !2073
  store i64 2013298688, ptr addrspace(271) %359, align 8, !dbg !2087
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 528, !dbg !2088
    #dbg_value(ptr addrspace(271) %360, !1500, !DIExpression(), !1515)
  store i64 134743560, ptr addrspace(271) %360, align 8, !dbg !2089
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 536, !dbg !2077
  store i64 2281735168, ptr addrspace(271) %361, align 8, !dbg !2090
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 544, !dbg !2091
    #dbg_value(ptr addrspace(271) %362, !1500, !DIExpression(), !1515)
    #dbg_value(i64 96, !1502, !DIExpression(), !1515)
    #dbg_value(i64 3, !1501, !DIExpression(), !1515)
    #dbg_value(i64 1536, !1507, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2071)
    #dbg_value(i64 2048, !1510, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2071)
  store i64 525832, ptr addrspace(271) %362, align 8, !dbg !2092
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 552, !dbg !2073
  store i64 2013299712, ptr addrspace(271) %363, align 8, !dbg !2093
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 560, !dbg !2094
    #dbg_value(ptr addrspace(271) %364, !1500, !DIExpression(), !1515)
  store i64 134744072, ptr addrspace(271) %364, align 8, !dbg !2095
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 568, !dbg !2077
  store i64 2281736192, ptr addrspace(271) %365, align 8, !dbg !2096
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 576, !dbg !2097
    #dbg_value(ptr addrspace(271) %366, !1500, !DIExpression(), !1515)
    #dbg_value(i64 128, !1502, !DIExpression(), !1515)
    #dbg_value(i64 4, !1501, !DIExpression(), !1515)
  store i64 1152921504606846986, ptr addrspace(271) %366, align 8, !dbg !2098
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 584, !dbg !2099
  store i64 14, ptr addrspace(271) %367, align 8, !dbg !2100
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 592, !dbg !2101
    #dbg_value(ptr addrspace(271) %368, !1500, !DIExpression(), !1515)
  store i64 4575657223564329088, ptr addrspace(271) %368, align 8, !dbg !2102
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 600, !dbg !2103
  store i64 1, ptr addrspace(271) %369, align 8, !dbg !2104
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 608, !dbg !2105
    #dbg_value(ptr addrspace(271) %370, !1500, !DIExpression(), !1515)
  %371 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2106
  %372 = and i32 %371, 1, !dbg !2107
  %373 = icmp eq i32 %372, 0, !dbg !2108
  %374 = select i1 %373, i64 524400, i64 524288, !dbg !2109
  store i64 %374, ptr addrspace(271) %370, align 8, !dbg !2110
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 616, !dbg !2111
  store i64 76, ptr addrspace(271) %375, align 8, !dbg !2112
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 624, !dbg !2113
    #dbg_value(ptr addrspace(271) %376, !1500, !DIExpression(), !1515)
  store i64 5117051104, ptr addrspace(271) %376, align 8, !dbg !2114
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 632, !dbg !2115
  store i64 78, ptr addrspace(271) %377, align 8, !dbg !2116
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 640, !dbg !2117
    #dbg_value(ptr addrspace(271) %378, !1500, !DIExpression(), !1515)
  store i64 125344325595136, ptr addrspace(271) %378, align 8, !dbg !2118
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 648, !dbg !2119
  store i64 24, ptr addrspace(271) %379, align 8, !dbg !2120
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 656, !dbg !2121
    #dbg_value(ptr addrspace(271) %380, !1500, !DIExpression(), !1515)
  store i64 125819314623152128, ptr addrspace(271) %380, align 8, !dbg !2122
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 664, !dbg !2123
  store i64 64, ptr addrspace(271) %381, align 8, !dbg !2124
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 672, !dbg !2125
    #dbg_value(ptr addrspace(271) %382, !1500, !DIExpression(), !1515)
  store i64 196608, ptr addrspace(271) %382, align 8, !dbg !2126
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 680, !dbg !2127
  store i64 71, ptr addrspace(271) %383, align 8, !dbg !2128
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 688, !dbg !2129
    #dbg_value(ptr addrspace(271) %384, !1500, !DIExpression(), !1515)
  store i64 4380870819850, ptr addrspace(271) %384, align 8, !dbg !2130
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 696, !dbg !2131
  store i64 8, ptr addrspace(271) %385, align 8, !dbg !2132
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 704, !dbg !2133
    #dbg_value(ptr addrspace(271) %386, !1500, !DIExpression(), !1515)
  %387 = tail call i32 @Tex_Log2Size(i32 noundef 256) #13, !dbg !2134
  %388 = sext i32 %387 to i64, !dbg !2135
  %389 = shl nsw i64 %388, 26, !dbg !2136
  %390 = tail call i32 @Tex_Log2Size(i32 noundef 256) #13, !dbg !2137
  %391 = sext i32 %390 to i64, !dbg !2138
  %392 = shl nsw i64 %391, 30, !dbg !2139
  %393 = or i64 %389, %392, !dbg !2140
  %394 = or disjoint i64 %393, 76288, !dbg !2140
  store i64 %394, ptr addrspace(271) %386, align 8, !dbg !2141
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 712, !dbg !2142
  store i64 6, ptr addrspace(271) %395, align 8, !dbg !2143
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 720, !dbg !2144
    #dbg_value(ptr addrspace(271) %396, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %396, align 8, !dbg !2145
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 728, !dbg !2146
  store i64 63, ptr addrspace(271) %397, align 8, !dbg !2147
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 736, !dbg !2148
    #dbg_value(ptr addrspace(271) %398, !1500, !DIExpression(), !1515)
  store i64 549755813992, ptr addrspace(271) %398, align 8, !dbg !2149
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 744, !dbg !2150
  store i64 66, ptr addrspace(271) %399, align 8, !dbg !2151
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 752, !dbg !2152
    #dbg_value(ptr addrspace(271) %400, !1500, !DIExpression(), !1515)
  store i64 4899916394579099656, ptr addrspace(271) %400, align 8, !dbg !2153
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 760, !dbg !2154
  store i64 21331, ptr addrspace(271) %401, align 8, !dbg !2155
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 768, !dbg !2156
    #dbg_value(ptr addrspace(271) %402, !1500, !DIExpression(), !1515)
    #dbg_value(i64 0, !1501, !DIExpression(), !1515)
    #dbg_value(i64 0, !1502, !DIExpression(), !1515)
    #dbg_value(i64 0, !1511, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
    #dbg_value(i64 512, !1514, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
  store i64 524296, ptr addrspace(271) %402, align 8, !dbg !2158
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 776, !dbg !2159
  store i64 1912631296, ptr addrspace(271) %403, align 8, !dbg !2160
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 784, !dbg !2161
    #dbg_value(ptr addrspace(271) %404, !1500, !DIExpression(), !1515)
  store i64 268960264, ptr addrspace(271) %404, align 8, !dbg !2162
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 792, !dbg !2163
  store i64 2382394368, ptr addrspace(271) %405, align 8, !dbg !2164
  %406 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 800, !dbg !2165
    #dbg_value(ptr addrspace(271) %406, !1500, !DIExpression(), !1515)
    #dbg_value(i64 32, !1502, !DIExpression(), !1515)
    #dbg_value(i64 1, !1501, !DIExpression(), !1515)
    #dbg_value(i64 512, !1511, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
    #dbg_value(i64 1024, !1514, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
  store i64 524808, ptr addrspace(271) %406, align 8, !dbg !2166
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 808, !dbg !2159
  store i64 1912632320, ptr addrspace(271) %407, align 8, !dbg !2167
  %408 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 816, !dbg !2168
    #dbg_value(ptr addrspace(271) %408, !1500, !DIExpression(), !1515)
  store i64 268960776, ptr addrspace(271) %408, align 8, !dbg !2169
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 824, !dbg !2163
  store i64 2382395392, ptr addrspace(271) %409, align 8, !dbg !2170
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 832, !dbg !2171
    #dbg_value(ptr addrspace(271) %410, !1500, !DIExpression(), !1515)
    #dbg_value(i64 64, !1502, !DIExpression(), !1515)
    #dbg_value(i64 2, !1501, !DIExpression(), !1515)
    #dbg_value(i64 1024, !1511, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
    #dbg_value(i64 1536, !1514, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
  store i64 525320, ptr addrspace(271) %410, align 8, !dbg !2172
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 840, !dbg !2159
  store i64 1912633344, ptr addrspace(271) %411, align 8, !dbg !2173
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 848, !dbg !2174
    #dbg_value(ptr addrspace(271) %412, !1500, !DIExpression(), !1515)
  store i64 268961288, ptr addrspace(271) %412, align 8, !dbg !2175
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 856, !dbg !2163
  store i64 2382396416, ptr addrspace(271) %413, align 8, !dbg !2176
  %414 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 864, !dbg !2177
    #dbg_value(ptr addrspace(271) %414, !1500, !DIExpression(), !1515)
    #dbg_value(i64 96, !1502, !DIExpression(), !1515)
    #dbg_value(i64 3, !1501, !DIExpression(), !1515)
    #dbg_value(i64 1536, !1511, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
    #dbg_value(i64 2048, !1514, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
  store i64 525832, ptr addrspace(271) %414, align 8, !dbg !2178
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 872, !dbg !2159
  store i64 1912634368, ptr addrspace(271) %415, align 8, !dbg !2179
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 880, !dbg !2180
    #dbg_value(ptr addrspace(271) %416, !1500, !DIExpression(), !1515)
  store i64 268961800, ptr addrspace(271) %416, align 8, !dbg !2181
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 888, !dbg !2163
  store i64 2382397440, ptr addrspace(271) %417, align 8, !dbg !2182
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 896, !dbg !2183
    #dbg_value(ptr addrspace(271) %418, !1500, !DIExpression(), !1515)
    #dbg_value(i64 128, !1502, !DIExpression(), !1515)
    #dbg_value(i64 4, !1501, !DIExpression(), !1515)
    #dbg_value(i64 2048, !1511, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
    #dbg_value(i64 2560, !1514, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
  store i64 526344, ptr addrspace(271) %418, align 8, !dbg !2184
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 904, !dbg !2159
  store i64 1912635392, ptr addrspace(271) %419, align 8, !dbg !2185
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 912, !dbg !2186
    #dbg_value(ptr addrspace(271) %420, !1500, !DIExpression(), !1515)
  store i64 268962312, ptr addrspace(271) %420, align 8, !dbg !2187
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 920, !dbg !2163
  store i64 2382398464, ptr addrspace(271) %421, align 8, !dbg !2188
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 928, !dbg !2189
    #dbg_value(ptr addrspace(271) %422, !1500, !DIExpression(), !1515)
    #dbg_value(i64 160, !1502, !DIExpression(), !1515)
    #dbg_value(i64 5, !1501, !DIExpression(), !1515)
    #dbg_value(i64 2560, !1511, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
    #dbg_value(i64 3072, !1514, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
  store i64 526856, ptr addrspace(271) %422, align 8, !dbg !2190
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 936, !dbg !2159
  store i64 1912636416, ptr addrspace(271) %423, align 8, !dbg !2191
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 944, !dbg !2192
    #dbg_value(ptr addrspace(271) %424, !1500, !DIExpression(), !1515)
  store i64 268962824, ptr addrspace(271) %424, align 8, !dbg !2193
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 952, !dbg !2163
  store i64 2382399488, ptr addrspace(271) %425, align 8, !dbg !2194
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 960, !dbg !2195
    #dbg_value(ptr addrspace(271) %426, !1500, !DIExpression(), !1515)
    #dbg_value(i64 192, !1502, !DIExpression(), !1515)
    #dbg_value(i64 6, !1501, !DIExpression(), !1515)
    #dbg_value(i64 3072, !1511, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
    #dbg_value(i64 3584, !1514, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
  store i64 527368, ptr addrspace(271) %426, align 8, !dbg !2196
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 968, !dbg !2159
  store i64 1912637440, ptr addrspace(271) %427, align 8, !dbg !2197
  %428 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 976, !dbg !2198
    #dbg_value(ptr addrspace(271) %428, !1500, !DIExpression(), !1515)
  store i64 268963336, ptr addrspace(271) %428, align 8, !dbg !2199
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 984, !dbg !2163
  store i64 2382400512, ptr addrspace(271) %429, align 8, !dbg !2200
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 992, !dbg !2201
    #dbg_value(ptr addrspace(271) %430, !1500, !DIExpression(), !1515)
    #dbg_value(i64 224, !1502, !DIExpression(), !1515)
    #dbg_value(i64 7, !1501, !DIExpression(), !1515)
    #dbg_value(i64 3584, !1511, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
    #dbg_value(i64 4096, !1514, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2157)
  store i64 527880, ptr addrspace(271) %430, align 8, !dbg !2202
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1000, !dbg !2159
  store i64 1912638464, ptr addrspace(271) %431, align 8, !dbg !2203
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1008, !dbg !2204
    #dbg_value(ptr addrspace(271) %432, !1500, !DIExpression(), !1515)
  store i64 268963848, ptr addrspace(271) %432, align 8, !dbg !2205
  %433 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1016, !dbg !2163
  store i64 2382401536, ptr addrspace(271) %433, align 8, !dbg !2206
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1024, !dbg !2207
    #dbg_value(ptr addrspace(271) %434, !1500, !DIExpression(), !1515)
    #dbg_value(i64 256, !1502, !DIExpression(), !1515)
    #dbg_value(i64 8, !1501, !DIExpression(), !1515)
  store i64 1152921504606879750, ptr addrspace(271) %434, align 8, !dbg !2208
  %435 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1032, !dbg !2209
  store i64 14, ptr addrspace(271) %435, align 8, !dbg !2210
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1040, !dbg !2211
    #dbg_value(ptr addrspace(271) %436, !1500, !DIExpression(), !1515)
  %437 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2212
  %438 = and i32 %437, 1, !dbg !2213
  %439 = icmp eq i32 %438, 0, !dbg !2214
  %440 = select i1 %439, i64 524400, i64 524288, !dbg !2215
  store i64 %440, ptr addrspace(271) %436, align 8, !dbg !2216
  %441 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1048, !dbg !2217
  store i64 76, ptr addrspace(271) %441, align 8, !dbg !2218
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1056, !dbg !2219
    #dbg_value(ptr addrspace(271) %442, !1500, !DIExpression(), !1515)
  store i64 125344325595136, ptr addrspace(271) %442, align 8, !dbg !2220
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1064, !dbg !2221
  store i64 24, ptr addrspace(271) %443, align 8, !dbg !2222
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1072, !dbg !2223
    #dbg_value(ptr addrspace(271) %444, !1500, !DIExpression(), !1515)
  store i64 125819314623152128, ptr addrspace(271) %444, align 8, !dbg !2224
  %445 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1080, !dbg !2225
  store i64 64, ptr addrspace(271) %445, align 8, !dbg !2226
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1088, !dbg !2227
    #dbg_value(ptr addrspace(271) %446, !1500, !DIExpression(), !1515)
  store i64 458752, ptr addrspace(271) %446, align 8, !dbg !2228
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1096, !dbg !2229
  store i64 71, ptr addrspace(271) %447, align 8, !dbg !2230
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1104, !dbg !2231
    #dbg_value(ptr addrspace(271) %448, !1500, !DIExpression(), !1515)
  store i64 5117051104, ptr addrspace(271) %448, align 8, !dbg !2232
  %449 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1112, !dbg !2233
  store i64 78, ptr addrspace(271) %449, align 8, !dbg !2234
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1120, !dbg !2235
    #dbg_value(ptr addrspace(271) %450, !1500, !DIExpression(), !1515)
  store i64 0, ptr addrspace(271) %450, align 8, !dbg !2236
  %451 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1128, !dbg !2237
  store i64 8, ptr addrspace(271) %451, align 8, !dbg !2238
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1136, !dbg !2239
    #dbg_value(ptr addrspace(271) %452, !1500, !DIExpression(), !1515)
  %453 = addrspacecast ptr addrspace(271) %452 to ptr, !dbg !2240
  tail call void @Dma_EndDirect(ptr noundef %453) #13, !dbg !2241
  ret void, !dbg !2242
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_DrawTex16(i32 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !2243 {
    #dbg_value(ptr poison, !2280, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2297)
    #dbg_value(ptr poison, !2280, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2297)
    #dbg_value(i32 %0, !2247, !DIExpression(), !2301)
    #dbg_value(i64 %1, !2248, !DIExpression(), !2301)
    #dbg_value(i32 32, !2273, !DIExpression(), !2301)
    #dbg_value(i32 0, !2274, !DIExpression(), !2301)
    #dbg_value(i32 0, !2275, !DIExpression(), !2301)
    #dbg_value(i32 1, !2276, !DIExpression(), !2301)
    #dbg_value(i32 32, !2277, !DIExpression(), !2301)
    #dbg_value(i32 448, !2278, !DIExpression(), !2301)
    #dbg_value(i32 16, !2279, !DIExpression(), !2301)
  %3 = tail call ptr @Dma_BeginDirect() #13, !dbg !2302
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2303
    #dbg_value(ptr addrspace(271) %4, !2269, !DIExpression(), !2301)
  store i64 1152921504606879752, ptr addrspace(271) %4, align 8, !dbg !2304
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2305
  store i64 14, ptr addrspace(271) %5, align 8, !dbg !2306
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2307
    #dbg_value(ptr addrspace(271) %6, !2269, !DIExpression(), !2301)
  store i64 196608, ptr addrspace(271) %6, align 8, !dbg !2308
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !2309
  store i64 71, ptr addrspace(271) %7, align 8, !dbg !2310
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !2311
    #dbg_value(ptr addrspace(271) %8, !2269, !DIExpression(), !2301)
  store i64 %1, ptr addrspace(271) %8, align 8, !dbg !2312
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !2313
  store i64 66, ptr addrspace(271) %9, align 8, !dbg !2314
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2315
    #dbg_value(ptr addrspace(271) %10, !2269, !DIExpression(), !2301)
  store i64 0, ptr addrspace(271) %10, align 8, !dbg !2316
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2317
  store i64 63, ptr addrspace(271) %11, align 8, !dbg !2318
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2319
    #dbg_value(ptr addrspace(271) %12, !2269, !DIExpression(), !2301)
  store i64 549755814016, ptr addrspace(271) %12, align 8, !dbg !2320
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !2321
  store i64 59, ptr addrspace(271) %13, align 8, !dbg !2322
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2323
    #dbg_value(ptr addrspace(271) %14, !2269, !DIExpression(), !2301)
  store i64 0, ptr addrspace(271) %14, align 8, !dbg !2324
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !2325
  store i64 20, ptr addrspace(271) %15, align 8, !dbg !2326
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2327
    #dbg_value(ptr addrspace(271) %16, !2269, !DIExpression(), !2301)
  %17 = zext i32 %0 to i64, !dbg !2328
  %18 = or i64 %17, 61809491968, !dbg !2329
  store i64 %18, ptr addrspace(271) %16, align 8, !dbg !2330
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !2331
  store i64 6, ptr addrspace(271) %19, align 8, !dbg !2332
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !2333
    #dbg_value(ptr addrspace(271) %20, !2269, !DIExpression(), !2301)
  store i64 342, ptr addrspace(271) %20, align 8, !dbg !2334
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !2335
  store i64 0, ptr addrspace(271) %21, align 8, !dbg !2336
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !2337
    #dbg_value(ptr addrspace(271) %22, !2269, !DIExpression(), !2301)
  store i64 4575657223564329088, ptr addrspace(271) %22, align 8, !dbg !2338
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !2339
  store i64 1, ptr addrspace(271) %23, align 8, !dbg !2340
    #dbg_value(ptr addrspace(271) %4, !2269, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !2301)
    #dbg_value(ptr addrspace(271) %4, !2270, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !2301)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !2341
    #dbg_value(ptr addrspace(271) %24, !2269, !DIExpression(), !2301)
    #dbg_value(i32 0, !2271, !DIExpression(), !2301)
    #dbg_value(i32 0, !2274, !DIExpression(), !2301)
    #dbg_value(i32 0, !2275, !DIExpression(), !2301)
  br label %25, !dbg !2342

25:                                               ; preds = %2, %25
  %26 = phi i64 [ 0, %2 ], [ %30, %25 ]
  %27 = phi ptr addrspace(271) [ %24, %2 ], [ %50, %25 ]
  %28 = phi i32 [ 0, %2 ], [ %51, %25 ]
  %29 = trunc i64 %26 to i32
    #dbg_value(ptr addrspace(271) %27, !2269, !DIExpression(), !2301)
    #dbg_value(i32 %28, !2271, !DIExpression(), !2301)
    #dbg_value(i32 %29, !2274, !DIExpression(), !2301)
    #dbg_value(i64 %26, !2275, !DIExpression(), !2301)
  %30 = add nuw nsw i64 %26, 32, !dbg !2343
  %31 = trunc i64 %30 to i32, !dbg !2344
    #dbg_value(i32 %31, !2272, !DIExpression(), !2301)
    #dbg_value(ptr undef, !2280, !DIExpression(), !2297)
    #dbg_value(i32 1792, !2286, !DIExpression(), !2297)
    #dbg_value(i32 1824, !2287, !DIExpression(), !2297)
    #dbg_value(i32 %29, !2288, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !2297)
    #dbg_value(i16 0, !2289, !DIExpression(), !2297)
    #dbg_value(i32 %31, !2290, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !2297)
    #dbg_value(i16 448, !2291, !DIExpression(), !2297)
    #dbg_value(i64 %26, !2292, !DIExpression(), !2297)
    #dbg_value(i32 0, !2293, !DIExpression(), !2297)
    #dbg_value(i32 32, !2294, !DIExpression(), !2297)
    #dbg_value(i32 448, !2295, !DIExpression(), !2297)
    #dbg_value(i16 1, !2296, !DIExpression(), !2297)
  %32 = shl i32 %29, 16, !dbg !2345
  %33 = ashr exact i32 %32, 12, !dbg !2346
    #dbg_value(i32 %33, !2249, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2301)
    #dbg_value(i32 0, !2249, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2301)
  %34 = shl i32 %31, 16, !dbg !2347
  %35 = ashr exact i32 %34, 12, !dbg !2348
    #dbg_value(i32 %33, !2249, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2301)
    #dbg_value(i32 %35, !2249, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 320, 32), !2301)
    #dbg_value(i32 8, !2249, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2301)
    #dbg_value(i32 7176, !2249, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2301)
    #dbg_value(i64 %26, !2249, !DIExpression(DW_OP_constu, 4, DW_OP_shl, DW_OP_stack_value, DW_OP_LLVM_fragment, 448, 32), !2301)
    #dbg_value(i32 0, !2249, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2301)
    #dbg_value(i32 512, !2249, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2301)
    #dbg_value(i32 7168, !2249, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2301)
  %36 = shl i64 %26, 4, !dbg !2349
    #dbg_value(i64 %36, !2249, !DIExpression(DW_OP_plus_uconst, 28672, DW_OP_stack_value, DW_OP_LLVM_fragment, 128, 32), !2301)
    #dbg_value(i32 29184, !2249, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2301)
  %37 = add nuw nsw i64 %36, 29184, !dbg !2350
    #dbg_value(i64 %37, !2249, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2301)
    #dbg_value(i32 36352, !2249, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2301)
    #dbg_value(i32 128, !2249, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2301)
    #dbg_value(i32 128, !2249, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2301)
    #dbg_value(i32 128, !2249, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2301)
    #dbg_value(i32 128, !2249, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2301)
  %38 = or i32 %33, 524296, !dbg !2351
  %39 = sext i32 %38 to i64, !dbg !2351
  store i64 %39, ptr addrspace(271) %27, align 8, !dbg !2352
  %40 = shl i64 %26, 36, !dbg !2353
  %41 = add i64 %40, 123145302310912, !dbg !2353
  %42 = ashr exact i64 %41, 32, !dbg !2353
  %43 = or i64 %42, 1911554048, !dbg !2353
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !2354
  store i64 %43, ptr addrspace(271) %44, align 8, !dbg !2355
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !2356
    #dbg_value(ptr addrspace(271) %45, !2269, !DIExpression(), !2301)
  %46 = or i32 %35, 470286344, !dbg !2357
  %47 = sext i32 %46 to i64, !dbg !2357
  store i64 %47, ptr addrspace(271) %45, align 8, !dbg !2358
  %48 = or i64 %37, 2381316096, !dbg !2359
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !2360
  store i64 %48, ptr addrspace(271) %49, align 8, !dbg !2361
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 32, !dbg !2362
    #dbg_value(ptr addrspace(271) %50, !2269, !DIExpression(), !2301)
    #dbg_value(i32 %31, !2274, !DIExpression(), !2301)
    #dbg_value(i64 %30, !2275, !DIExpression(), !2301)
  %51 = add nuw nsw i32 %28, 1, !dbg !2363
    #dbg_value(i32 %51, !2271, !DIExpression(), !2301)
  %52 = icmp eq i32 %51, 16, !dbg !2364
  br i1 %52, label %53, label %25, !dbg !2365, !llvm.loop !2366

53:                                               ; preds = %25
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !2369
    #dbg_value(ptr addrspace(271) %54, !2269, !DIExpression(), !2301)
    #dbg_value(ptr addrspace(271) %54, !2270, !DIExpression(), !2301)
  store i64 4899916394579132432, ptr addrspace(271) %54, align 8, !dbg !2370
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !2371
  store i64 21331, ptr addrspace(271) %55, align 8, !dbg !2372
  %56 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2373
  tail call void @Dma_EndDirect(ptr noundef %56) #13, !dbg !2374
  ret void, !dbg !2375
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @GfxPostQuad_Set(ptr noundef writeonly captures(none) initializes((0, 64)) %0, i32 noundef %1, i32 noundef %2, i16 noundef %3, i16 noundef %4, i16 noundef %5, i16 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i16 noundef %11) local_unnamed_addr #5 !dbg !2281 {
    #dbg_value(ptr %0, !2280, !DIExpression(), !2376)
    #dbg_value(i32 %1, !2286, !DIExpression(), !2376)
    #dbg_value(i32 %2, !2287, !DIExpression(), !2376)
    #dbg_value(i16 %3, !2288, !DIExpression(), !2376)
    #dbg_value(i16 %4, !2289, !DIExpression(), !2376)
    #dbg_value(i16 %5, !2290, !DIExpression(), !2376)
    #dbg_value(i16 %6, !2291, !DIExpression(), !2376)
    #dbg_value(i32 %7, !2292, !DIExpression(), !2376)
    #dbg_value(i32 %8, !2293, !DIExpression(), !2376)
    #dbg_value(i32 %9, !2294, !DIExpression(), !2376)
    #dbg_value(i32 %10, !2295, !DIExpression(), !2376)
    #dbg_value(i16 %11, !2296, !DIExpression(), !2376)
  %13 = sext i16 %3 to i32, !dbg !2377
  %14 = shl nsw i32 %13, 4, !dbg !2378
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2379
  store i32 %14, ptr %15, align 4, !dbg !2380
  %16 = sext i16 %4 to i32, !dbg !2381
  %17 = shl nsw i32 %16, 4, !dbg !2382
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2383
  store i32 %17, ptr %18, align 4, !dbg !2384
  %19 = sext i16 %5 to i32, !dbg !2385
  %20 = shl nsw i32 %19, 4, !dbg !2386
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2387
  store i32 %20, ptr %21, align 4, !dbg !2388
  %22 = sext i16 %6 to i32, !dbg !2389
  %23 = shl nsw i32 %22, 4, !dbg !2390
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2391
  store i32 %23, ptr %24, align 4, !dbg !2392
  %25 = icmp eq i16 %11, 0, !dbg !2393
  br i1 %25, label %31, label %26, !dbg !2395

26:                                               ; preds = %12
  %27 = or disjoint i32 %14, 8, !dbg !2396
  store i32 %27, ptr %15, align 4, !dbg !2398
  %28 = or disjoint i32 %20, 8, !dbg !2399
  store i32 %28, ptr %21, align 4, !dbg !2400
  %29 = or disjoint i32 %17, 8, !dbg !2401
  store i32 %29, ptr %18, align 4, !dbg !2402
  %30 = or disjoint i32 %23, 8, !dbg !2403
  store i32 %30, ptr %24, align 4, !dbg !2404
  br label %31, !dbg !2405

31:                                               ; preds = %26, %12
  %32 = shl i32 %7, 4, !dbg !2406
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2407
  store i32 %32, ptr %33, align 4, !dbg !2408
  %34 = shl i32 %8, 4, !dbg !2409
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2410
  store i32 %34, ptr %35, align 4, !dbg !2411
  %36 = shl i32 %9, 4, !dbg !2412
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2413
  store i32 %36, ptr %37, align 4, !dbg !2414
  %38 = shl i32 %10, 4, !dbg !2415
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2416
  store i32 %38, ptr %39, align 4, !dbg !2417
  %40 = add i32 %7, %1, !dbg !2418
  %41 = shl i32 %40, 4, !dbg !2418
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2419
  store i32 %41, ptr %42, align 4, !dbg !2420
  %43 = add i32 %8, %2, !dbg !2421
  %44 = shl i32 %43, 4, !dbg !2421
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2422
  store i32 %44, ptr %45, align 4, !dbg !2423
  %46 = add nsw i32 %36, %41, !dbg !2424
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2425
  store i32 %46, ptr %47, align 4, !dbg !2426
  %48 = add nsw i32 %38, %44, !dbg !2427
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2428
  store i32 %48, ptr %49, align 4, !dbg !2429
  store i32 128, ptr %0, align 4, !dbg !2430
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2431
  store i32 128, ptr %50, align 4, !dbg !2432
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2433
  store i32 128, ptr %51, align 4, !dbg !2434
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2435
  store i32 128, ptr %52, align 4, !dbg !2436
  ret void, !dbg !2437
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_AddFrame16(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2438 {
  %3 = alloca [12 x i32], align 16, !DIAssignID !2445
    #dbg_assign(i1 poison, !2443, !DIExpression(), !2445, ptr %3, !DIExpression(), !2446)
    #dbg_value(i32 %0, !2440, !DIExpression(), !2446)
    #dbg_value(i32 %1, !2441, !DIExpression(), !2446)
  %4 = or i32 %0, 34078720, !dbg !2447
    #dbg_value(i32 %0, !2442, !DIExpression(DW_OP_constu, 34078720, DW_OP_or, DW_OP_stack_value), !2446)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !2448
  store i32 268435458, ptr %3, align 16, !dbg !2449, !DIAssignID !2450
    #dbg_assign(i32 268435458, !2443, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2450, ptr %3, !DIExpression(), !2446)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2451
  store i32 0, ptr %5, align 4, !dbg !2449, !DIAssignID !2452
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2452, ptr %5, !DIExpression(), !2446)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2451
  store i32 268435456, ptr %6, align 8, !dbg !2449, !DIAssignID !2453
    #dbg_assign(i32 268435456, !2443, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2453, ptr %6, !DIExpression(), !2446)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2451
  store i32 1342177282, ptr %7, align 4, !dbg !2449, !DIAssignID !2454
    #dbg_assign(i32 1342177282, !2443, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2454, ptr %7, !DIExpression(), !2446)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2451
  store i32 32769, ptr %8, align 16, !dbg !2449, !DIAssignID !2455
    #dbg_assign(i32 32769, !2443, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2455, ptr %8, !DIExpression(), !2446)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !2451
  store i32 268435456, ptr %9, align 4, !dbg !2449, !DIAssignID !2456
    #dbg_assign(i32 268435456, !2443, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2456, ptr %9, !DIExpression(), !2446)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2451
  store i32 14, ptr %10, align 8, !dbg !2449, !DIAssignID !2457
    #dbg_assign(i32 14, !2443, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2457, ptr %10, !DIExpression(), !2446)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !2451
  store i32 0, ptr %11, align 4, !dbg !2449, !DIAssignID !2458
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2458, ptr %11, !DIExpression(), !2446)
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2451
  store i32 %4, ptr %12, align 16, !dbg !2449, !DIAssignID !2459
    #dbg_assign(i32 %0, !2443, !DIExpression(DW_OP_constu, 34078720, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2459, ptr %12, !DIExpression(), !2446)
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !2451
  %14 = sext i32 %0 to i64, !dbg !2460
  %15 = sext i32 %1 to i64, !dbg !2461
  %16 = shl nsw i64 %15, 32, !dbg !2462
  %17 = or i64 %16, %14, !dbg !2463
  %18 = lshr i64 %17, 32, !dbg !2464
  %19 = trunc nuw i64 %18 to i32, !dbg !2465
  store i32 %19, ptr %13, align 4, !dbg !2449, !DIAssignID !2466
    #dbg_assign(i32 %19, !2443, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2466, ptr %13, !DIExpression(), !2446)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !2451
  store i32 76, ptr %20, align 8, !dbg !2449, !DIAssignID !2467
    #dbg_assign(i32 76, !2443, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2467, ptr %20, !DIExpression(), !2446)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !2451
  store i32 0, ptr %21, align 4, !dbg !2449, !DIAssignID !2468
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2468, ptr %21, !DIExpression(), !2446)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 48) #13, !dbg !2469
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !2470
  ret void, !dbg !2471
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_AddScreenFrame() local_unnamed_addr #0 !dbg !2472 {
  %1 = alloca %struct.GfxPostPkt40, align 4, !DIAssignID !2482
    #dbg_assign(i1 poison, !2474, !DIExpression(), !2482, ptr %1, !DIExpression(), !2483)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #15, !dbg !2484
  store i32 268435459, ptr %1, align 4, !dbg !2485, !DIAssignID !2486
    #dbg_assign(i32 268435459, !2474, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2486, ptr %1, !DIExpression(), !2483)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2487
  store i32 0, ptr %2, align 4, !dbg !2485, !DIAssignID !2488
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2488, ptr %2, !DIExpression(), !2483)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2487
  store i32 268435456, ptr %3, align 4, !dbg !2485, !DIAssignID !2489
    #dbg_assign(i32 268435456, !2474, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2489, ptr %3, !DIExpression(), !2483)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2487
  store i32 1342177283, ptr %4, align 4, !dbg !2485, !DIAssignID !2490
    #dbg_assign(i32 1342177283, !2474, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2490, ptr %4, !DIExpression(), !2483)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2487
  store i32 32770, ptr %5, align 4, !dbg !2485, !DIAssignID !2491
    #dbg_assign(i32 32770, !2474, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2491, ptr %5, !DIExpression(), !2483)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !2487
  store i32 268435456, ptr %6, align 4, !dbg !2485, !DIAssignID !2492
    #dbg_assign(i32 268435456, !2474, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2492, ptr %6, !DIExpression(), !2483)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !2487
  store i32 14, ptr %7, align 4, !dbg !2485, !DIAssignID !2493
    #dbg_assign(i32 14, !2474, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2493, ptr %7, !DIExpression(), !2483)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !2487
  store i32 0, ptr %8, align 4, !dbg !2485, !DIAssignID !2494
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2494, ptr %8, !DIExpression(), !2483)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2487
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2495
  %11 = and i32 %10, 1, !dbg !2496
  %12 = icmp eq i32 %11, 0, !dbg !2497
  %13 = select i1 %12, i32 524400, i32 524288, !dbg !2498
  store i32 %13, ptr %9, align 4, !dbg !2485, !DIAssignID !2499
    #dbg_assign(i32 %13, !2474, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2499, ptr %9, !DIExpression(), !2483)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !2487
  store i32 0, ptr %14, align 4, !dbg !2485, !DIAssignID !2500
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2500, ptr %14, !DIExpression(), !2483)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !2487
  store i32 76, ptr %15, align 4, !dbg !2485, !DIAssignID !2501
    #dbg_assign(i32 76, !2474, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2501, ptr %15, !DIExpression(), !2483)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !2487
  store i32 0, ptr %16, align 4, !dbg !2485, !DIAssignID !2502
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2502, ptr %16, !DIExpression(), !2483)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2487
  store i32 28672, ptr %17, align 4, !dbg !2485, !DIAssignID !2503
    #dbg_assign(i32 28672, !2474, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2503, ptr %17, !DIExpression(), !2483)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2487
  store i32 29184, ptr %18, align 4, !dbg !2485, !DIAssignID !2504
    #dbg_assign(i32 29184, !2474, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2504, ptr %18, !DIExpression(), !2483)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2487
  store i32 24, ptr %19, align 4, !dbg !2485, !DIAssignID !2505
    #dbg_assign(i32 24, !2474, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2505, ptr %19, !DIExpression(), !2483)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !2487
  store i32 0, ptr %20, align 4, !dbg !2485, !DIAssignID !2506
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2506, ptr %20, !DIExpression(), !2483)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 64) #13, !dbg !2507
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #15, !dbg !2508
  ret void, !dbg !2509
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @ObjOutline_BuildClut(ptr noundef writeonly captures(none) %0) local_unnamed_addr #2 !dbg !2510 {
    #dbg_value(ptr %0, !2512, !DIExpression(), !2520)
    #dbg_value(i32 0, !2513, !DIExpression(), !2520)
  br label %2, !dbg !2521

2:                                                ; preds = %1, %2
  %3 = phi i32 [ 0, %1 ], [ %21, %2 ]
    #dbg_value(i32 %3, !2513, !DIExpression(), !2520)
    #dbg_value(!DIArgList(i32 %3, i32 %3, i32 %3), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2522)
  %4 = shl nuw nsw i32 %3, 1, !dbg !2523
    #dbg_value(!DIArgList(i32 %4, i32 %3, i32 %3), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2522)
  %5 = and i32 %4, 16, !dbg !2523
    #dbg_value(!DIArgList(i32 %5, i32 %3, i32 %3), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2522)
  %6 = and i32 %3, 231, !dbg !2524
    #dbg_value(!DIArgList(i32 %5, i32 %3, i32 %6), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2522)
  %7 = or disjoint i32 %5, %6, !dbg !2525
    #dbg_value(!DIArgList(i32 %7, i32 %3), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2522)
  %8 = lshr i32 %3, 1, !dbg !2526
    #dbg_value(!DIArgList(i32 %7, i32 %8), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2522)
  %9 = and i32 %8, 8, !dbg !2526
    #dbg_value(!DIArgList(i32 %7, i32 %9), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2522)
  %10 = or disjoint i32 %7, %9, !dbg !2527
    #dbg_value(i32 %10, !2514, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2522)
  %11 = shl nuw nsw i32 %10, 2, !dbg !2528
    #dbg_value(i32 %11, !2514, !DIExpression(), !2522)
  %12 = trunc nuw i32 %3 to i8, !dbg !2529
  %13 = shl i8 %12, 3, !dbg !2529
    #dbg_value(i8 %13, !2517, !DIExpression(), !2530)
  %14 = icmp eq i8 %13, 0, !dbg !2531
  %15 = select i1 %14, i8 -128, i8 %13, !dbg !2533
    #dbg_value(i8 %15, !2517, !DIExpression(), !2530)
  %16 = zext nneg i32 %11 to i64, !dbg !2534
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 %16, !dbg !2534
  store i8 %15, ptr %17, align 1, !dbg !2535
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 1, !dbg !2536
  store i8 %15, ptr %18, align 1, !dbg !2537
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 2, !dbg !2538
  store i8 0, ptr %19, align 1, !dbg !2539
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 3, !dbg !2540
  store i8 -128, ptr %20, align 1, !dbg !2541
  %21 = add nuw nsw i32 %3, 1, !dbg !2542
    #dbg_value(i32 %21, !2513, !DIExpression(), !2520)
  %22 = icmp eq i32 %21, 255, !dbg !2543
  br i1 %22, label %23, label %2, !dbg !2544, !llvm.loop !2545

23:                                               ; preds = %2
    #dbg_value(i32 255, !2513, !DIExpression(), !2520)
    #dbg_value(i32 1020, !2514, !DIExpression(), !2522)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 1020, !dbg !2549
  store i8 0, ptr %24, align 1, !dbg !2551
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 1021, !dbg !2552
  store i8 0, ptr %25, align 1, !dbg !2553
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 1022, !dbg !2554
  store i8 0, ptr %26, align 1, !dbg !2555
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 1023, !dbg !2556
  store i8 0, ptr %27, align 1, !dbg !2557
    #dbg_value(i32 256, !2513, !DIExpression(), !2520)
  ret void, !dbg !2558
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_DrawDepthClutAt(i32 noundef %0, i32 noundef %1, i32 noundef %2, i64 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !2559 {
    #dbg_value(ptr poison, !2280, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2580)
    #dbg_value(ptr poison, !2280, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2580)
    #dbg_value(i32 %0, !2563, !DIExpression(), !2584)
    #dbg_value(i32 %1, !2564, !DIExpression(), !2584)
    #dbg_value(i32 %2, !2565, !DIExpression(), !2584)
    #dbg_value(i64 %3, !2566, !DIExpression(), !2584)
    #dbg_value(i32 %4, !2567, !DIExpression(), !2584)
    #dbg_value(i32 %5, !2568, !DIExpression(), !2584)
    #dbg_value(i32 32, !2574, !DIExpression(), !2584)
    #dbg_value(i32 0, !2575, !DIExpression(), !2584)
    #dbg_value(i32 0, !2576, !DIExpression(), !2584)
    #dbg_value(i32 32, !2577, !DIExpression(), !2584)
    #dbg_value(i32 448, !2578, !DIExpression(), !2584)
    #dbg_value(i32 16, !2579, !DIExpression(), !2584)
  %7 = tail call ptr @Dma_BeginDirect() #13, !dbg !2585
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !2586
    #dbg_value(ptr addrspace(271) %8, !2570, !DIExpression(), !2584)
  store i64 1152921504606879754, ptr addrspace(271) %8, align 8, !dbg !2587
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2588
  store i64 14, ptr addrspace(271) %9, align 8, !dbg !2589
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2590
    #dbg_value(ptr addrspace(271) %10, !2570, !DIExpression(), !2584)
  store i64 196608, ptr addrspace(271) %10, align 8, !dbg !2591
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !2592
  store i64 71, ptr addrspace(271) %11, align 8, !dbg !2593
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !2594
    #dbg_value(ptr addrspace(271) %12, !2570, !DIExpression(), !2584)
  store i64 0, ptr addrspace(271) %12, align 8, !dbg !2595
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !2596
  store i64 70, ptr addrspace(271) %13, align 8, !dbg !2597
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !2598
    #dbg_value(ptr addrspace(271) %14, !2570, !DIExpression(), !2584)
  store i64 %3, ptr addrspace(271) %14, align 8, !dbg !2599
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !2600
  store i64 66, ptr addrspace(271) %15, align 8, !dbg !2601
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !2602
    #dbg_value(ptr addrspace(271) %16, !2570, !DIExpression(), !2584)
  store i64 0, ptr addrspace(271) %16, align 8, !dbg !2603
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !2604
  store i64 63, ptr addrspace(271) %17, align 8, !dbg !2605
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !2606
    #dbg_value(ptr addrspace(271) %18, !2570, !DIExpression(), !2584)
  store i64 32768, ptr addrspace(271) %18, align 8, !dbg !2607
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 88, !dbg !2608
  store i64 59, ptr addrspace(271) %19, align 8, !dbg !2609
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !2610
    #dbg_value(ptr addrspace(271) %20, !2570, !DIExpression(), !2584)
  %21 = add nsw i32 %4, 28672, !dbg !2611
  %22 = sext i32 %21 to i64, !dbg !2612
  %23 = add nsw i32 %5, 29184, !dbg !2613
  %24 = sext i32 %23 to i64, !dbg !2614
  %25 = shl nsw i64 %24, 32, !dbg !2615
  %26 = or i64 %25, %22, !dbg !2616
  store i64 %26, ptr addrspace(271) %20, align 8, !dbg !2617
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 104, !dbg !2618
  store i64 24, ptr addrspace(271) %27, align 8, !dbg !2619
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112, !dbg !2620
    #dbg_value(ptr addrspace(271) %28, !2570, !DIExpression(), !2584)
  %29 = icmp eq i32 %0, 0, !dbg !2621
  %30 = select i1 %29, i64 0, i64 96, !dbg !2623
  store i64 %30, ptr addrspace(271) %28, align 8, !dbg !2624
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 120, !dbg !2624
  store i64 20, ptr addrspace(271) %31, align 8, !dbg !2624
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 128, !dbg !2624
    #dbg_value(ptr addrspace(271) %32, !2570, !DIExpression(), !2584)
  %33 = or i32 %1, 632422400, !dbg !2625
  %34 = zext i32 %33 to i64, !dbg !2626
  %35 = zext i32 %2 to i64, !dbg !2627
  %36 = shl i64 %35, 37, !dbg !2628
  %37 = or disjoint i64 %36, %34, !dbg !2629
  %38 = or i64 %37, 2305843070416977920, !dbg !2630
  store i64 %38, ptr addrspace(271) %32, align 8, !dbg !2631
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 136, !dbg !2632
  store i64 6, ptr addrspace(271) %39, align 8, !dbg !2633
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 144, !dbg !2634
    #dbg_value(ptr addrspace(271) %40, !2570, !DIExpression(), !2584)
  store i64 342, ptr addrspace(271) %40, align 8, !dbg !2635
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 152, !dbg !2636
  store i64 0, ptr addrspace(271) %41, align 8, !dbg !2637
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 160, !dbg !2638
    #dbg_value(ptr addrspace(271) %42, !2570, !DIExpression(), !2584)
  store i64 4575657223564329088, ptr addrspace(271) %42, align 8, !dbg !2639
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 168, !dbg !2640
  store i64 1, ptr addrspace(271) %43, align 8, !dbg !2641
    #dbg_value(ptr addrspace(271) %8, !2570, !DIExpression(DW_OP_plus_uconst, 176, DW_OP_stack_value), !2584)
    #dbg_value(ptr addrspace(271) %8, !2571, !DIExpression(DW_OP_plus_uconst, 176, DW_OP_stack_value), !2584)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 192, !dbg !2642
    #dbg_value(ptr addrspace(271) %44, !2570, !DIExpression(), !2584)
    #dbg_value(i32 0, !2572, !DIExpression(), !2584)
  %45 = and i32 %0, 65535
  %46 = icmp eq i32 %45, 0
    #dbg_value(i32 0, !2575, !DIExpression(), !2584)
    #dbg_value(i32 0, !2576, !DIExpression(), !2584)
  br label %47, !dbg !2643

47:                                               ; preds = %6, %61
  %48 = phi i64 [ 0, %6 ], [ %52, %61 ]
  %49 = phi ptr addrspace(271) [ %44, %6 ], [ %80, %61 ]
  %50 = phi i32 [ 0, %6 ], [ %81, %61 ]
  %51 = trunc i64 %48 to i32
    #dbg_value(ptr addrspace(271) %49, !2570, !DIExpression(), !2584)
    #dbg_value(i32 %50, !2572, !DIExpression(), !2584)
    #dbg_value(i32 %51, !2575, !DIExpression(), !2584)
    #dbg_value(i64 %48, !2576, !DIExpression(), !2584)
  %52 = add nuw nsw i64 %48, 32, !dbg !2644
  %53 = trunc i64 %52 to i32, !dbg !2645
    #dbg_value(i32 %53, !2573, !DIExpression(), !2584)
    #dbg_value(ptr undef, !2280, !DIExpression(), !2580)
    #dbg_value(i32 1792, !2286, !DIExpression(), !2580)
    #dbg_value(i32 1824, !2287, !DIExpression(), !2580)
    #dbg_value(i32 %51, !2288, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !2580)
    #dbg_value(i16 0, !2289, !DIExpression(), !2580)
    #dbg_value(i32 %53, !2290, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !2580)
    #dbg_value(i16 448, !2291, !DIExpression(), !2580)
    #dbg_value(i64 %48, !2292, !DIExpression(), !2580)
    #dbg_value(i32 0, !2293, !DIExpression(), !2580)
    #dbg_value(i32 32, !2294, !DIExpression(), !2580)
    #dbg_value(i32 448, !2295, !DIExpression(), !2580)
    #dbg_value(i32 %0, !2296, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !2580)
  %54 = shl i32 %51, 16, !dbg !2646
  %55 = ashr exact i32 %54, 12, !dbg !2647
    #dbg_value(i32 %55, !2569, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2584)
    #dbg_value(i32 0, !2569, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2584)
  %56 = shl i32 %53, 16, !dbg !2648
  %57 = ashr exact i32 %56, 12, !dbg !2649
    #dbg_value(i32 %57, !2569, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2584)
    #dbg_value(i32 7168, !2569, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2584)
  br i1 %46, label %61, label %58, !dbg !2650

58:                                               ; preds = %47
  %59 = or disjoint i32 %55, 8, !dbg !2651
    #dbg_value(i32 %59, !2569, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2584)
  %60 = or disjoint i32 %57, 8, !dbg !2652
    #dbg_value(i32 %60, !2569, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2584)
    #dbg_value(i32 8, !2569, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2584)
    #dbg_value(i32 7176, !2569, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2584)
  br label %61, !dbg !2653

61:                                               ; preds = %47, %58
  %62 = phi i32 [ %55, %47 ], [ %59, %58 ], !dbg !2580
  %63 = phi i64 [ 0, %47 ], [ 524288, %58 ], !dbg !2580
  %64 = phi i32 [ %57, %47 ], [ %60, %58 ], !dbg !2580
  %65 = phi i64 [ 469762048, %47 ], [ 470286336, %58 ], !dbg !2580
    #dbg_value(i64 %65, !2569, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2584)
    #dbg_value(i32 %64, !2569, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2584)
    #dbg_value(i64 %63, !2569, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2584)
    #dbg_value(i32 %62, !2569, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2584)
    #dbg_value(i64 %48, !2569, !DIExpression(DW_OP_constu, 4, DW_OP_shl, DW_OP_stack_value, DW_OP_LLVM_fragment, 448, 32), !2584)
    #dbg_value(i32 0, !2569, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2584)
    #dbg_value(i32 512, !2569, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2584)
    #dbg_value(i32 7168, !2569, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2584)
  %66 = shl i64 %48, 4, !dbg !2654
    #dbg_value(i64 %66, !2569, !DIExpression(DW_OP_plus_uconst, 28672, DW_OP_stack_value, DW_OP_LLVM_fragment, 128, 32), !2584)
    #dbg_value(i32 29184, !2569, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2584)
  %67 = add nuw nsw i64 %66, 29184, !dbg !2655
    #dbg_value(i64 %67, !2569, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2584)
    #dbg_value(i32 36352, !2569, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2584)
    #dbg_value(i32 128, !2569, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2584)
    #dbg_value(i32 128, !2569, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2584)
    #dbg_value(i32 128, !2569, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2584)
    #dbg_value(i32 128, !2569, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2584)
  %68 = sext i32 %62 to i64, !dbg !2656
  %69 = or i64 %63, %68, !dbg !2657
  store i64 %69, ptr addrspace(271) %49, align 8, !dbg !2658
  %70 = shl i64 %48, 36, !dbg !2659
  %71 = add i64 %70, 123145302310912, !dbg !2659
  %72 = ashr exact i64 %71, 32, !dbg !2659
  %73 = or i64 %72, 1912602624, !dbg !2659
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 8, !dbg !2660
  store i64 %73, ptr addrspace(271) %74, align 8, !dbg !2661
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !2662
    #dbg_value(ptr addrspace(271) %75, !2570, !DIExpression(), !2584)
  %76 = sext i32 %64 to i64, !dbg !2663
  %77 = or i64 %65, %76, !dbg !2664
  store i64 %77, ptr addrspace(271) %75, align 8, !dbg !2665
  %78 = or i64 %67, 2382364672, !dbg !2666
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 24, !dbg !2667
  store i64 %78, ptr addrspace(271) %79, align 8, !dbg !2668
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 32, !dbg !2669
    #dbg_value(ptr addrspace(271) %80, !2570, !DIExpression(), !2584)
    #dbg_value(i32 %53, !2575, !DIExpression(), !2584)
    #dbg_value(i64 %52, !2576, !DIExpression(), !2584)
  %81 = add nuw nsw i32 %50, 1, !dbg !2670
    #dbg_value(i32 %81, !2572, !DIExpression(), !2584)
  %82 = icmp eq i32 %81, 16, !dbg !2671
  br i1 %82, label %83, label %47, !dbg !2672, !llvm.loop !2673

83:                                               ; preds = %61
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 176, !dbg !2676
    #dbg_value(ptr addrspace(271) %84, !2570, !DIExpression(), !2584)
    #dbg_value(ptr addrspace(271) %84, !2571, !DIExpression(), !2584)
  store i64 4899916394579132432, ptr addrspace(271) %84, align 8, !dbg !2677
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 184, !dbg !2678
  store i64 21331, ptr addrspace(271) %85, align 8, !dbg !2679
  %86 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !2680
  tail call void @Dma_EndDirect(ptr noundef %86) #13, !dbg !2681
  ret void, !dbg !2682
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_DrawTex16Texa(i32 noundef %0, i64 noundef %1, i8 noundef %2) local_unnamed_addr #0 !dbg !2683 {
    #dbg_value(ptr poison, !2280, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2702)
    #dbg_value(ptr poison, !2280, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2702)
    #dbg_value(i32 %0, !2687, !DIExpression(), !2706)
    #dbg_value(i64 %1, !2688, !DIExpression(), !2706)
    #dbg_value(i8 %2, !2689, !DIExpression(), !2706)
    #dbg_value(i32 32, !2695, !DIExpression(), !2706)
    #dbg_value(i32 0, !2696, !DIExpression(), !2706)
    #dbg_value(i32 0, !2697, !DIExpression(), !2706)
    #dbg_value(i32 1, !2698, !DIExpression(), !2706)
    #dbg_value(i32 32, !2699, !DIExpression(), !2706)
    #dbg_value(i32 448, !2700, !DIExpression(), !2706)
    #dbg_value(i32 16, !2701, !DIExpression(), !2706)
  %4 = tail call ptr @Dma_BeginDirect() #13, !dbg !2707
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2708
    #dbg_value(ptr addrspace(271) %5, !2691, !DIExpression(), !2706)
  store i64 1152921504606879752, ptr addrspace(271) %5, align 8, !dbg !2709
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2710
  store i64 14, ptr addrspace(271) %6, align 8, !dbg !2711
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !2712
    #dbg_value(ptr addrspace(271) %7, !2691, !DIExpression(), !2706)
  store i64 196623, ptr addrspace(271) %7, align 8, !dbg !2713
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !2714
  store i64 71, ptr addrspace(271) %8, align 8, !dbg !2715
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !2716
    #dbg_value(ptr addrspace(271) %9, !2691, !DIExpression(), !2706)
  store i64 %1, ptr addrspace(271) %9, align 8, !dbg !2717
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !2718
  store i64 66, ptr addrspace(271) %10, align 8, !dbg !2719
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !2720
    #dbg_value(ptr addrspace(271) %11, !2691, !DIExpression(), !2706)
  store i64 0, ptr addrspace(271) %11, align 8, !dbg !2721
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !2722
  store i64 63, ptr addrspace(271) %12, align 8, !dbg !2723
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !2724
    #dbg_value(ptr addrspace(271) %13, !2691, !DIExpression(), !2706)
  %14 = zext i8 %2 to i64, !dbg !2725
  %15 = or disjoint i64 %14, 32768, !dbg !2726
  store i64 %15, ptr addrspace(271) %13, align 8, !dbg !2727
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !2728
  store i64 59, ptr addrspace(271) %16, align 8, !dbg !2729
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !2730
    #dbg_value(ptr addrspace(271) %17, !2691, !DIExpression(), !2706)
  store i64 96, ptr addrspace(271) %17, align 8, !dbg !2731
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88, !dbg !2732
  store i64 20, ptr addrspace(271) %18, align 8, !dbg !2733
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !2734
    #dbg_value(ptr addrspace(271) %19, !2691, !DIExpression(), !2706)
  %20 = zext i32 %0 to i64, !dbg !2735
  %21 = or i64 %20, 61809491968, !dbg !2736
  store i64 %21, ptr addrspace(271) %19, align 8, !dbg !2737
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !2738
  store i64 6, ptr addrspace(271) %22, align 8, !dbg !2739
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !2740
    #dbg_value(ptr addrspace(271) %23, !2691, !DIExpression(), !2706)
  store i64 342, ptr addrspace(271) %23, align 8, !dbg !2741
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 120, !dbg !2742
  store i64 0, ptr addrspace(271) %24, align 8, !dbg !2743
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !2744
    #dbg_value(ptr addrspace(271) %25, !2691, !DIExpression(), !2706)
  store i64 4575657223564329088, ptr addrspace(271) %25, align 8, !dbg !2745
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !2746
  store i64 1, ptr addrspace(271) %26, align 8, !dbg !2747
    #dbg_value(ptr addrspace(271) %5, !2691, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !2706)
    #dbg_value(ptr addrspace(271) %5, !2692, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !2706)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 160, !dbg !2748
    #dbg_value(ptr addrspace(271) %27, !2691, !DIExpression(), !2706)
    #dbg_value(i32 0, !2693, !DIExpression(), !2706)
    #dbg_value(i32 0, !2696, !DIExpression(), !2706)
    #dbg_value(i32 0, !2697, !DIExpression(), !2706)
  br label %28, !dbg !2749

28:                                               ; preds = %3, %28
  %29 = phi i64 [ 0, %3 ], [ %33, %28 ]
  %30 = phi ptr addrspace(271) [ %27, %3 ], [ %53, %28 ]
  %31 = phi i32 [ 0, %3 ], [ %54, %28 ]
  %32 = trunc i64 %29 to i32
    #dbg_value(ptr addrspace(271) %30, !2691, !DIExpression(), !2706)
    #dbg_value(i32 %31, !2693, !DIExpression(), !2706)
    #dbg_value(i32 %32, !2696, !DIExpression(), !2706)
    #dbg_value(i64 %29, !2697, !DIExpression(), !2706)
  %33 = add nuw nsw i64 %29, 32, !dbg !2750
  %34 = trunc i64 %33 to i32, !dbg !2751
    #dbg_value(i32 %34, !2694, !DIExpression(), !2706)
    #dbg_value(ptr undef, !2280, !DIExpression(), !2702)
    #dbg_value(i32 1792, !2286, !DIExpression(), !2702)
    #dbg_value(i32 1824, !2287, !DIExpression(), !2702)
    #dbg_value(i32 %32, !2288, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !2702)
    #dbg_value(i16 0, !2289, !DIExpression(), !2702)
    #dbg_value(i32 %34, !2290, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_stack_value), !2702)
    #dbg_value(i16 448, !2291, !DIExpression(), !2702)
    #dbg_value(i64 %29, !2292, !DIExpression(), !2702)
    #dbg_value(i32 0, !2293, !DIExpression(), !2702)
    #dbg_value(i32 32, !2294, !DIExpression(), !2702)
    #dbg_value(i32 448, !2295, !DIExpression(), !2702)
    #dbg_value(i16 1, !2296, !DIExpression(), !2702)
  %35 = shl i32 %32, 16, !dbg !2752
  %36 = ashr exact i32 %35, 12, !dbg !2753
    #dbg_value(i32 %36, !2690, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2706)
    #dbg_value(i32 0, !2690, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2706)
  %37 = shl i32 %34, 16, !dbg !2754
  %38 = ashr exact i32 %37, 12, !dbg !2755
    #dbg_value(i32 %36, !2690, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !2706)
    #dbg_value(i32 %38, !2690, !DIExpression(DW_OP_constu, 8, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 320, 32), !2706)
    #dbg_value(i32 8, !2690, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2706)
    #dbg_value(i32 7176, !2690, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2706)
    #dbg_value(i64 %29, !2690, !DIExpression(DW_OP_constu, 4, DW_OP_shl, DW_OP_stack_value, DW_OP_LLVM_fragment, 448, 32), !2706)
    #dbg_value(i32 0, !2690, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2706)
    #dbg_value(i32 512, !2690, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2706)
    #dbg_value(i32 7168, !2690, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2706)
  %39 = shl i64 %29, 4, !dbg !2756
    #dbg_value(i64 %39, !2690, !DIExpression(DW_OP_plus_uconst, 28672, DW_OP_stack_value, DW_OP_LLVM_fragment, 128, 32), !2706)
    #dbg_value(i32 29184, !2690, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2706)
  %40 = add nuw nsw i64 %39, 29184, !dbg !2757
    #dbg_value(i64 %40, !2690, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2706)
    #dbg_value(i32 36352, !2690, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2706)
    #dbg_value(i32 128, !2690, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2706)
    #dbg_value(i32 128, !2690, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2706)
    #dbg_value(i32 128, !2690, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2706)
    #dbg_value(i32 128, !2690, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2706)
  %41 = or i32 %36, 524296, !dbg !2758
  %42 = sext i32 %41 to i64, !dbg !2758
  store i64 %42, ptr addrspace(271) %30, align 8, !dbg !2759
  %43 = shl i64 %29, 36, !dbg !2760
  %44 = add i64 %43, 123145302310912, !dbg !2760
  %45 = ashr exact i64 %44, 32, !dbg !2760
  %46 = or i64 %45, 1911554048, !dbg !2760
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !2761
  store i64 %46, ptr addrspace(271) %47, align 8, !dbg !2762
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !2763
    #dbg_value(ptr addrspace(271) %48, !2691, !DIExpression(), !2706)
  %49 = or i32 %38, 470286344, !dbg !2764
  %50 = sext i32 %49 to i64, !dbg !2764
  store i64 %50, ptr addrspace(271) %48, align 8, !dbg !2765
  %51 = or i64 %40, 2381316096, !dbg !2766
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24, !dbg !2767
  store i64 %51, ptr addrspace(271) %52, align 8, !dbg !2768
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !2769
    #dbg_value(ptr addrspace(271) %53, !2691, !DIExpression(), !2706)
    #dbg_value(i32 %34, !2696, !DIExpression(), !2706)
    #dbg_value(i64 %33, !2697, !DIExpression(), !2706)
  %54 = add nuw nsw i32 %31, 1, !dbg !2770
    #dbg_value(i32 %54, !2693, !DIExpression(), !2706)
  %55 = icmp eq i32 %54, 16, !dbg !2771
  br i1 %55, label %56, label %28, !dbg !2772, !llvm.loop !2773

56:                                               ; preds = %28
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !2776
    #dbg_value(ptr addrspace(271) %57, !2691, !DIExpression(), !2706)
    #dbg_value(ptr addrspace(271) %57, !2692, !DIExpression(), !2706)
  store i64 4899916394579132432, ptr addrspace(271) %57, align 8, !dbg !2777
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 152, !dbg !2778
  store i64 21331, ptr addrspace(271) %58, align 8, !dbg !2779
  %59 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !2780
  tail call void @Dma_EndDirect(ptr noundef %59) #13, !dbg !2781
  ret void, !dbg !2782
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_FillBlend(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !2783 {
    #dbg_value(i64 %0, !2787, !DIExpression(), !2793)
    #dbg_value(i64 %1, !2788, !DIExpression(), !2793)
  %3 = tail call ptr @Dma_BeginDirect() #13, !dbg !2794
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2795
    #dbg_value(ptr addrspace(271) %4, !2789, !DIExpression(), !2793)
  store i64 1152921504606846982, ptr addrspace(271) %4, align 8, !dbg !2796
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2797
  store i64 14, ptr addrspace(271) %5, align 8, !dbg !2798
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2799
    #dbg_value(ptr addrspace(271) %6, !2789, !DIExpression(), !2793)
  store i64 1, ptr addrspace(271) %6, align 8, !dbg !2800
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !2801
  store i64 70, ptr addrspace(271) %7, align 8, !dbg !2802
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !2803
    #dbg_value(ptr addrspace(271) %8, !2789, !DIExpression(), !2793)
  store i64 %0, ptr addrspace(271) %8, align 8, !dbg !2804
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !2805
  store i64 66, ptr addrspace(271) %9, align 8, !dbg !2806
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2807
    #dbg_value(ptr addrspace(271) %10, !2789, !DIExpression(), !2793)
  store i64 196608, ptr addrspace(271) %10, align 8, !dbg !2808
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2809
  store i64 71, ptr addrspace(271) %11, align 8, !dbg !2810
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2811
    #dbg_value(ptr addrspace(271) %12, !2789, !DIExpression(), !2793)
  store i64 0, ptr addrspace(271) %12, align 8, !dbg !2812
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !2813
  store i64 74, ptr addrspace(271) %13, align 8, !dbg !2814
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2815
    #dbg_value(ptr addrspace(271) %14, !2789, !DIExpression(), !2793)
  store i64 70, ptr addrspace(271) %14, align 8, !dbg !2816
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !2817
  store i64 0, ptr addrspace(271) %15, align 8, !dbg !2818
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2819
    #dbg_value(ptr addrspace(271) %16, !2789, !DIExpression(), !2793)
  store i64 %1, ptr addrspace(271) %16, align 8, !dbg !2820
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !2821
  store i64 1, ptr addrspace(271) %17, align 8, !dbg !2822
    #dbg_value(ptr addrspace(271) %4, !2789, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !2793)
    #dbg_value(ptr addrspace(271) %4, !2790, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !2793)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !2823
    #dbg_value(ptr addrspace(271) %18, !2789, !DIExpression(), !2793)
    #dbg_value(i32 0, !2792, !DIExpression(), !2793)
    #dbg_value(i32 0, !2791, !DIExpression(), !2793)
  br label %19, !dbg !2824

19:                                               ; preds = %19, %2
  %20 = phi i64 [ 0, %2 ], [ %42, %19 ]
  %21 = phi i32 [ 0, %2 ], [ %43, %19 ]
  %22 = phi ptr addrspace(271) [ %18, %2 ], [ %41, %19 ]
    #dbg_value(i64 %20, !2792, !DIExpression(), !2793)
    #dbg_value(i32 %21, !2791, !DIExpression(), !2793)
    #dbg_value(ptr addrspace(271) %22, !2789, !DIExpression(), !2793)
  %23 = shl i64 %20, 4, !dbg !2825
  %24 = shl i64 %20, 36, !dbg !2828
  %25 = add nuw nsw i64 %24, 123145302310912, !dbg !2828
  %26 = ashr exact i64 %25, 32, !dbg !2828
  %27 = or i64 %26, 1912602624, !dbg !2828
  store i64 %27, ptr addrspace(271) %22, align 8, !dbg !2829
  %28 = add nuw nsw i64 %23, 29184, !dbg !2830
  %29 = or i64 %28, 2382364672, !dbg !2831
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !2832
  store i64 %29, ptr addrspace(271) %30, align 8, !dbg !2833
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !2834
    #dbg_value(ptr addrspace(271) %31, !2789, !DIExpression(), !2793)
  %32 = or disjoint i64 %20, 32, !dbg !2835
    #dbg_value(i64 %32, !2792, !DIExpression(), !2793)
    #dbg_value(i32 %21, !2791, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2793)
  %33 = shl i64 %32, 4, !dbg !2825
  %34 = shl i64 %32, 36, !dbg !2836
  %35 = add nuw nsw i64 %34, 123145302310912, !dbg !2836
  %36 = ashr exact i64 %35, 32, !dbg !2836
  %37 = or i64 %36, 1912602624, !dbg !2836
  store i64 %37, ptr addrspace(271) %31, align 8, !dbg !2837
  %38 = add nuw nsw i64 %33, 29184, !dbg !2830
  %39 = or i64 %38, 2382364672, !dbg !2838
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 24, !dbg !2832
  store i64 %39, ptr addrspace(271) %40, align 8, !dbg !2839
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 32, !dbg !2840
    #dbg_value(ptr addrspace(271) %41, !2789, !DIExpression(), !2793)
  %42 = add nuw nsw i64 %20, 64, !dbg !2841
    #dbg_value(i64 %42, !2792, !DIExpression(), !2793)
  %43 = add nuw nsw i32 %21, 2, !dbg !2842
    #dbg_value(i32 %43, !2791, !DIExpression(), !2793)
  %44 = icmp eq i32 %43, 16, !dbg !2843
  br i1 %44, label %45, label %19, !dbg !2844, !llvm.loop !2845

45:                                               ; preds = %19
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !2848
    #dbg_value(ptr addrspace(271) %46, !2789, !DIExpression(), !2793)
    #dbg_value(ptr addrspace(271) %46, !2790, !DIExpression(), !2793)
  store i64 2594073385365438480, ptr addrspace(271) %46, align 8, !dbg !2849
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !2850
  store i64 85, ptr addrspace(271) %47, align 8, !dbg !2851
  %48 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2852
  tail call void @Dma_EndDirect(ptr noundef %48) #13, !dbg !2853
  ret void, !dbg !2854
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_ClearWork(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2855 {
    #dbg_value(i32 %0, !2857, !DIExpression(), !2863)
    #dbg_value(i32 %1, !2858, !DIExpression(), !2863)
  %3 = tail call ptr @Dma_BeginDirect() #13, !dbg !2864
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2865
    #dbg_value(ptr addrspace(271) %4, !2859, !DIExpression(), !2863)
  store i64 1152921504606846984, ptr addrspace(271) %4, align 8, !dbg !2866
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2867
  store i64 14, ptr addrspace(271) %5, align 8, !dbg !2868
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2869
    #dbg_value(ptr addrspace(271) %6, !2859, !DIExpression(), !2863)
  %7 = or i32 %0, 34078720, !dbg !2870
  %8 = sext i32 %7 to i64, !dbg !2871
  store i64 %8, ptr addrspace(271) %6, align 8, !dbg !2872
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !2873
  store i64 76, ptr addrspace(271) %9, align 8, !dbg !2874
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !2875
    #dbg_value(ptr addrspace(271) %10, !2859, !DIExpression(), !2863)
  store i64 5117051104, ptr addrspace(271) %10, align 8, !dbg !2876
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !2877
  store i64 78, ptr addrspace(271) %11, align 8, !dbg !2878
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !2879
    #dbg_value(ptr addrspace(271) %12, !2859, !DIExpression(), !2863)
  store i64 125344325595136, ptr addrspace(271) %12, align 8, !dbg !2880
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !2881
  store i64 24, ptr addrspace(271) %13, align 8, !dbg !2882
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2883
    #dbg_value(ptr addrspace(271) %14, !2859, !DIExpression(), !2863)
  store i64 549755813988, ptr addrspace(271) %14, align 8, !dbg !2884
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !2885
  store i64 66, ptr addrspace(271) %15, align 8, !dbg !2886
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2887
    #dbg_value(ptr addrspace(271) %16, !2859, !DIExpression(), !2863)
  store i64 196608, ptr addrspace(271) %16, align 8, !dbg !2888
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !2889
  store i64 71, ptr addrspace(271) %17, align 8, !dbg !2890
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !2891
    #dbg_value(ptr addrspace(271) %18, !2859, !DIExpression(), !2863)
  store i64 0, ptr addrspace(271) %18, align 8, !dbg !2892
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !2893
  store i64 74, ptr addrspace(271) %19, align 8, !dbg !2894
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !2895
    #dbg_value(ptr addrspace(271) %20, !2859, !DIExpression(), !2863)
  store i64 70, ptr addrspace(271) %20, align 8, !dbg !2896
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 120, !dbg !2897
  store i64 0, ptr addrspace(271) %21, align 8, !dbg !2898
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !2899
    #dbg_value(ptr addrspace(271) %22, !2859, !DIExpression(), !2863)
  store i64 4575657221408423936, ptr addrspace(271) %22, align 8, !dbg !2900
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !2901
  store i64 1, ptr addrspace(271) %23, align 8, !dbg !2902
    #dbg_value(ptr addrspace(271) %4, !2859, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !2863)
    #dbg_value(ptr addrspace(271) %4, !2860, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !2863)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !2903
    #dbg_value(ptr addrspace(271) %24, !2859, !DIExpression(), !2863)
    #dbg_value(i32 0, !2862, !DIExpression(), !2863)
    #dbg_value(i32 0, !2861, !DIExpression(), !2863)
  br label %25, !dbg !2904

25:                                               ; preds = %25, %2
  %26 = phi i64 [ 0, %2 ], [ %48, %25 ]
  %27 = phi i32 [ 0, %2 ], [ %49, %25 ]
  %28 = phi ptr addrspace(271) [ %24, %2 ], [ %47, %25 ]
    #dbg_value(i64 %26, !2862, !DIExpression(), !2863)
    #dbg_value(i32 %27, !2861, !DIExpression(), !2863)
    #dbg_value(ptr addrspace(271) %28, !2859, !DIExpression(), !2863)
  %29 = shl i64 %26, 4, !dbg !2905
  %30 = shl i64 %26, 36, !dbg !2908
  %31 = add nuw nsw i64 %30, 123145302310912, !dbg !2908
  %32 = ashr exact i64 %31, 32, !dbg !2908
  %33 = or i64 %32, 1912602624, !dbg !2908
  store i64 %33, ptr addrspace(271) %28, align 8, !dbg !2909
  %34 = add nuw nsw i64 %29, 29184, !dbg !2910
  %35 = or i64 %34, 2382364672, !dbg !2911
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !2912
  store i64 %35, ptr addrspace(271) %36, align 8, !dbg !2913
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !2914
    #dbg_value(ptr addrspace(271) %37, !2859, !DIExpression(), !2863)
  %38 = or disjoint i64 %26, 32, !dbg !2915
    #dbg_value(i64 %38, !2862, !DIExpression(), !2863)
    #dbg_value(i32 %27, !2861, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2863)
  %39 = shl i64 %38, 4, !dbg !2905
  %40 = shl i64 %38, 36, !dbg !2916
  %41 = add nuw nsw i64 %40, 123145302310912, !dbg !2916
  %42 = ashr exact i64 %41, 32, !dbg !2916
  %43 = or i64 %42, 1912602624, !dbg !2916
  store i64 %43, ptr addrspace(271) %37, align 8, !dbg !2917
  %44 = add nuw nsw i64 %39, 29184, !dbg !2910
  %45 = or i64 %44, 2382364672, !dbg !2918
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 24, !dbg !2912
  store i64 %45, ptr addrspace(271) %46, align 8, !dbg !2919
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 32, !dbg !2920
    #dbg_value(ptr addrspace(271) %47, !2859, !DIExpression(), !2863)
  %48 = add nuw nsw i64 %26, 64, !dbg !2921
    #dbg_value(i64 %48, !2862, !DIExpression(), !2863)
  %49 = add nuw nsw i32 %27, 2, !dbg !2922
    #dbg_value(i32 %49, !2861, !DIExpression(), !2863)
  %50 = icmp eq i32 %49, 16, !dbg !2923
  br i1 %50, label %51, label %25, !dbg !2924, !llvm.loop !2925

51:                                               ; preds = %25
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !2928
    #dbg_value(ptr addrspace(271) %52, !2859, !DIExpression(), !2863)
    #dbg_value(ptr addrspace(271) %52, !2860, !DIExpression(), !2863)
  store i64 2594073385365438480, ptr addrspace(271) %52, align 8, !dbg !2929
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !2930
  store i64 85, ptr addrspace(271) %53, align 8, !dbg !2931
  store i64 1152921504606846977, ptr addrspace(271) %47, align 8, !dbg !2932
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 40, !dbg !2933
  store i64 14, ptr addrspace(271) %54, align 8, !dbg !2934
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 48, !dbg !2935
    #dbg_value(ptr addrspace(271) %55, !2859, !DIExpression(), !2863)
  %56 = sext i32 %1 to i64, !dbg !2936
  %57 = shl nsw i64 %56, 32, !dbg !2937
  %58 = or i64 %57, %8, !dbg !2938
  store i64 %58, ptr addrspace(271) %55, align 8, !dbg !2939
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 56, !dbg !2940
  store i64 76, ptr addrspace(271) %59, align 8, !dbg !2941
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 64, !dbg !2942
    #dbg_value(ptr addrspace(271) %60, !2859, !DIExpression(), !2863)
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !2943
  tail call void @Dma_EndDirect(ptr noundef %61) #13, !dbg !2944
  ret void, !dbg !2945
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_AddXyOffset(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2946 {
  %3 = alloca [12 x i32], align 16, !DIAssignID !2951
    #dbg_assign(i1 poison, !2950, !DIExpression(), !2951, ptr %3, !DIExpression(), !2952)
    #dbg_value(i32 %0, !2948, !DIExpression(), !2952)
    #dbg_value(i32 %1, !2949, !DIExpression(), !2952)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !2953
  store i32 268435458, ptr %3, align 16, !dbg !2954, !DIAssignID !2955
    #dbg_assign(i32 268435458, !2950, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2955, ptr %3, !DIExpression(), !2952)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2956
  store i32 0, ptr %4, align 4, !dbg !2954, !DIAssignID !2957
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2957, ptr %4, !DIExpression(), !2952)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2956
  store i32 268435456, ptr %5, align 8, !dbg !2954, !DIAssignID !2958
    #dbg_assign(i32 268435456, !2950, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2958, ptr %5, !DIExpression(), !2952)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2956
  store i32 1342177282, ptr %6, align 4, !dbg !2954, !DIAssignID !2959
    #dbg_assign(i32 1342177282, !2950, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2959, ptr %6, !DIExpression(), !2952)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2956
  store i32 32769, ptr %7, align 16, !dbg !2954, !DIAssignID !2960
    #dbg_assign(i32 32769, !2950, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2960, ptr %7, !DIExpression(), !2952)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !2956
  store i32 268435456, ptr %8, align 4, !dbg !2954, !DIAssignID !2961
    #dbg_assign(i32 268435456, !2950, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2961, ptr %8, !DIExpression(), !2952)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2956
  store i32 14, ptr %9, align 8, !dbg !2954, !DIAssignID !2962
    #dbg_assign(i32 14, !2950, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2962, ptr %9, !DIExpression(), !2952)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !2956
  store i32 0, ptr %10, align 4, !dbg !2954, !DIAssignID !2963
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2963, ptr %10, !DIExpression(), !2952)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2956
  store i32 %0, ptr %11, align 16, !dbg !2954, !DIAssignID !2964
    #dbg_assign(i32 %0, !2950, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2964, ptr %11, !DIExpression(), !2952)
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !2956
  %13 = sext i32 %0 to i64, !dbg !2965
  %14 = sext i32 %1 to i64, !dbg !2966
  %15 = shl nsw i64 %14, 32, !dbg !2967
  %16 = or i64 %15, %13, !dbg !2968
  %17 = lshr i64 %16, 32, !dbg !2969
  %18 = trunc nuw i64 %17 to i32, !dbg !2970
  store i32 %18, ptr %12, align 4, !dbg !2954, !DIAssignID !2971
    #dbg_assign(i32 %18, !2950, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2971, ptr %12, !DIExpression(), !2952)
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !2956
  store i32 24, ptr %19, align 8, !dbg !2954, !DIAssignID !2972
    #dbg_assign(i32 24, !2950, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2972, ptr %19, !DIExpression(), !2952)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !2956
  store i32 0, ptr %20, align 4, !dbg !2954, !DIAssignID !2973
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2973, ptr %20, !DIExpression(), !2952)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 48) #13, !dbg !2974
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !2975
  ret void, !dbg !2976
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjOutline_Init() local_unnamed_addr #0 !dbg !2977 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 1280, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !2978
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2979
  store ptr addrspace(271) %2, ptr @gObjOutline, align 4, !dbg !2980
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 1280) #13, !dbg !2981
  %4 = load ptr addrspace(271), ptr @gObjOutline, align 4, !dbg !2982
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !2983
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2984
  tail call void @GfxClut_InitPacket(ptr noundef %6, i16 noundef 16012) #13, !dbg !2985
  %7 = load ptr addrspace(271), ptr @gObjOutline, align 4, !dbg !2986
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1232, !dbg !2987
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2987
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2986
    #dbg_value(ptr %10, !2512, !DIExpression(), !2988)
    #dbg_value(i32 0, !2513, !DIExpression(), !2988)
  br label %11, !dbg !2990

11:                                               ; preds = %11, %0
  %12 = phi i32 [ 0, %0 ], [ %30, %11 ]
    #dbg_value(i32 %12, !2513, !DIExpression(), !2988)
    #dbg_value(!DIArgList(i32 %12, i32 %12, i32 %12), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2991)
  %13 = shl nuw nsw i32 %12, 1, !dbg !2992
    #dbg_value(!DIArgList(i32 %13, i32 %12, i32 %12), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2991)
  %14 = and i32 %13, 16, !dbg !2992
    #dbg_value(!DIArgList(i32 %14, i32 %12, i32 %12), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2991)
  %15 = and i32 %12, 231, !dbg !2993
    #dbg_value(!DIArgList(i32 %14, i32 %12, i32 %15), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2991)
  %16 = or disjoint i32 %15, %14, !dbg !2994
    #dbg_value(!DIArgList(i32 %16, i32 %12), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2991)
  %17 = lshr i32 %12, 1, !dbg !2995
    #dbg_value(!DIArgList(i32 %16, i32 %17), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2991)
  %18 = and i32 %17, 8, !dbg !2995
    #dbg_value(!DIArgList(i32 %16, i32 %18), !2514, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2991)
  %19 = or disjoint i32 %16, %18, !dbg !2996
    #dbg_value(i32 %19, !2514, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !2991)
  %20 = shl nuw nsw i32 %19, 2, !dbg !2997
    #dbg_value(i32 %20, !2514, !DIExpression(), !2991)
  %21 = trunc nuw i32 %12 to i8, !dbg !2998
  %22 = shl i8 %21, 3, !dbg !2998
    #dbg_value(i8 %22, !2517, !DIExpression(), !2999)
  %23 = icmp eq i8 %22, 0, !dbg !3000
  %24 = select i1 %23, i8 -128, i8 %22, !dbg !3001
    #dbg_value(i8 %24, !2517, !DIExpression(), !2999)
  %25 = zext nneg i32 %20 to i64, !dbg !3002
  %26 = getelementptr inbounds nuw i8, ptr %10, i64 %25, !dbg !3002
  store i8 %24, ptr %26, align 1, !dbg !3003
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 1, !dbg !3004
  store i8 %24, ptr %27, align 1, !dbg !3005
  %28 = getelementptr inbounds nuw i8, ptr %26, i64 2, !dbg !3006
  store i8 0, ptr %28, align 1, !dbg !3007
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 3, !dbg !3008
  store i8 -128, ptr %29, align 1, !dbg !3009
  %30 = add nuw nsw i32 %12, 1, !dbg !3010
    #dbg_value(i32 %30, !2513, !DIExpression(), !2988)
  %31 = icmp eq i32 %30, 255, !dbg !3011
  br i1 %31, label %32, label %11, !dbg !3012, !llvm.loop !3013

32:                                               ; preds = %11
    #dbg_value(i32 255, !2513, !DIExpression(), !2988)
    #dbg_value(i32 1020, !2514, !DIExpression(), !2991)
  %33 = getelementptr inbounds nuw i8, ptr %10, i64 1020, !dbg !3016
  store i8 0, ptr %33, align 1, !dbg !3017
  %34 = getelementptr inbounds nuw i8, ptr %10, i64 1021, !dbg !3018
  store i8 0, ptr %34, align 1, !dbg !3019
  %35 = getelementptr inbounds nuw i8, ptr %10, i64 1022, !dbg !3020
  store i8 0, ptr %35, align 1, !dbg !3021
  %36 = getelementptr inbounds nuw i8, ptr %10, i64 1023, !dbg !3022
  store i8 0, ptr %36, align 1, !dbg !3023
    #dbg_value(i32 256, !2513, !DIExpression(), !2988)
  ret void, !dbg !3024
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjOutline_Term() local_unnamed_addr #0 !dbg !3025 {
  %1 = load ptr addrspace(271), ptr @gObjOutline, align 4, !dbg !3026
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !3026
  tail call void @Heap_Free(ptr noundef %2) #13, !dbg !3027
  store ptr addrspace(271) null, ptr @gObjOutline, align 4, !dbg !3028
  ret void, !dbg !3029
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjOutline_Draw() local_unnamed_addr #0 !dbg !3030 {
  %1 = alloca [12 x i32], align 16, !DIAssignID !3031
  %2 = alloca [12 x i32], align 16, !DIAssignID !3032
  %3 = alloca [12 x i32], align 16, !DIAssignID !3033
  %4 = alloca %struct.GfxPostPkt40, align 4, !DIAssignID !3034
  %5 = alloca [12 x i32], align 16, !DIAssignID !3035
  %6 = alloca [12 x i32], align 16, !DIAssignID !3036
  tail call void @Port_GsMarker(i32 noundef 1) #13, !dbg !3037
  %7 = load ptr addrspace(271), ptr @gObjOutline, align 4, !dbg !3038
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1236, !dbg !3039
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3038
  tail call void @Dma_AddData(ptr noundef %9, i32 noundef 16) #13, !dbg !3040
  tail call void @Dma_AddTexFlush() #13, !dbg !3041
    #dbg_value(i32 336, !2857, !DIExpression(), !3042)
    #dbg_value(i32 -16777216, !2858, !DIExpression(), !3042)
  %10 = tail call ptr @Dma_BeginDirect() #13, !dbg !3044
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !3045
    #dbg_value(ptr addrspace(271) %11, !2859, !DIExpression(), !3042)
  store i64 1152921504606846984, ptr addrspace(271) %11, align 8, !dbg !3046
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !3047
  store i64 14, ptr addrspace(271) %12, align 8, !dbg !3048
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !3049
    #dbg_value(ptr addrspace(271) %13, !2859, !DIExpression(), !3042)
  store i64 34079056, ptr addrspace(271) %13, align 8, !dbg !3050
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !3051
  store i64 76, ptr addrspace(271) %14, align 8, !dbg !3052
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !3053
    #dbg_value(ptr addrspace(271) %15, !2859, !DIExpression(), !3042)
  store i64 5117051104, ptr addrspace(271) %15, align 8, !dbg !3054
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 40, !dbg !3055
  store i64 78, ptr addrspace(271) %16, align 8, !dbg !3056
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !3057
    #dbg_value(ptr addrspace(271) %17, !2859, !DIExpression(), !3042)
  store i64 125344325595136, ptr addrspace(271) %17, align 8, !dbg !3058
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !3059
  store i64 24, ptr addrspace(271) %18, align 8, !dbg !3060
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !3061
    #dbg_value(ptr addrspace(271) %19, !2859, !DIExpression(), !3042)
  store i64 549755813988, ptr addrspace(271) %19, align 8, !dbg !3062
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 72, !dbg !3063
  store i64 66, ptr addrspace(271) %20, align 8, !dbg !3064
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 80, !dbg !3065
    #dbg_value(ptr addrspace(271) %21, !2859, !DIExpression(), !3042)
  store i64 196608, ptr addrspace(271) %21, align 8, !dbg !3066
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 88, !dbg !3067
  store i64 71, ptr addrspace(271) %22, align 8, !dbg !3068
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 96, !dbg !3069
    #dbg_value(ptr addrspace(271) %23, !2859, !DIExpression(), !3042)
  store i64 0, ptr addrspace(271) %23, align 8, !dbg !3070
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 104, !dbg !3071
  store i64 74, ptr addrspace(271) %24, align 8, !dbg !3072
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 112, !dbg !3073
    #dbg_value(ptr addrspace(271) %25, !2859, !DIExpression(), !3042)
  store i64 70, ptr addrspace(271) %25, align 8, !dbg !3074
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 120, !dbg !3075
  store i64 0, ptr addrspace(271) %26, align 8, !dbg !3076
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 128, !dbg !3077
    #dbg_value(ptr addrspace(271) %27, !2859, !DIExpression(), !3042)
  store i64 4575657221408423936, ptr addrspace(271) %27, align 8, !dbg !3078
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 136, !dbg !3079
  store i64 1, ptr addrspace(271) %28, align 8, !dbg !3080
    #dbg_value(ptr addrspace(271) %11, !2859, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !3042)
    #dbg_value(ptr addrspace(271) %11, !2860, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !3042)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 160, !dbg !3081
    #dbg_value(ptr addrspace(271) %29, !2859, !DIExpression(), !3042)
    #dbg_value(i32 0, !2862, !DIExpression(), !3042)
    #dbg_value(i32 0, !2861, !DIExpression(), !3042)
  br label %30, !dbg !3082

30:                                               ; preds = %30, %0
  %31 = phi i64 [ 0, %0 ], [ %53, %30 ]
  %32 = phi i32 [ 0, %0 ], [ %54, %30 ]
  %33 = phi ptr addrspace(271) [ %29, %0 ], [ %52, %30 ]
    #dbg_value(i64 %31, !2862, !DIExpression(), !3042)
    #dbg_value(i32 %32, !2861, !DIExpression(), !3042)
    #dbg_value(ptr addrspace(271) %33, !2859, !DIExpression(), !3042)
  %34 = shl i64 %31, 4, !dbg !3083
  %35 = shl i64 %31, 36, !dbg !3084
  %36 = add nuw nsw i64 %35, 123145302310912, !dbg !3084
  %37 = ashr exact i64 %36, 32, !dbg !3084
  %38 = or i64 %37, 1912602624, !dbg !3084
  store i64 %38, ptr addrspace(271) %33, align 8, !dbg !3085
  %39 = add nuw nsw i64 %34, 29184, !dbg !3086
  %40 = or i64 %39, 2382364672, !dbg !3087
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8, !dbg !3088
  store i64 %40, ptr addrspace(271) %41, align 8, !dbg !3089
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !3090
    #dbg_value(ptr addrspace(271) %42, !2859, !DIExpression(), !3042)
  %43 = or disjoint i64 %31, 32, !dbg !3091
    #dbg_value(i64 %43, !2862, !DIExpression(), !3042)
    #dbg_value(i32 %32, !2861, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3042)
  %44 = shl i64 %43, 4, !dbg !3083
  %45 = shl i64 %43, 36, !dbg !3092
  %46 = add nuw nsw i64 %45, 123145302310912, !dbg !3092
  %47 = ashr exact i64 %46, 32, !dbg !3092
  %48 = or i64 %47, 1912602624, !dbg !3092
  store i64 %48, ptr addrspace(271) %42, align 8, !dbg !3093
  %49 = add nuw nsw i64 %44, 29184, !dbg !3086
  %50 = or i64 %49, 2382364672, !dbg !3094
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !3088
  store i64 %50, ptr addrspace(271) %51, align 8, !dbg !3095
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !3096
    #dbg_value(ptr addrspace(271) %52, !2859, !DIExpression(), !3042)
  %53 = add nuw nsw i64 %31, 64, !dbg !3097
    #dbg_value(i64 %53, !2862, !DIExpression(), !3042)
  %54 = add nuw nsw i32 %32, 2, !dbg !3098
    #dbg_value(i32 %54, !2861, !DIExpression(), !3042)
  %55 = icmp eq i32 %54, 16, !dbg !3099
  br i1 %55, label %56, label %30, !dbg !3100, !llvm.loop !3101

56:                                               ; preds = %30
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 144, !dbg !3104
    #dbg_value(ptr addrspace(271) %57, !2859, !DIExpression(), !3042)
    #dbg_value(ptr addrspace(271) %57, !2860, !DIExpression(), !3042)
  store i64 2594073385365438480, ptr addrspace(271) %57, align 8, !dbg !3105
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 152, !dbg !3106
  store i64 85, ptr addrspace(271) %58, align 8, !dbg !3107
  store i64 1152921504606846977, ptr addrspace(271) %52, align 8, !dbg !3108
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 40, !dbg !3109
  store i64 14, ptr addrspace(271) %59, align 8, !dbg !3110
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 48, !dbg !3111
    #dbg_value(ptr addrspace(271) %60, !2859, !DIExpression(), !3042)
  store i64 -72057594003848880, ptr addrspace(271) %60, align 8, !dbg !3112
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 56, !dbg !3113
  store i64 76, ptr addrspace(271) %61, align 8, !dbg !3114
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 64, !dbg !3115
    #dbg_value(ptr addrspace(271) %62, !2859, !DIExpression(), !3042)
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !3116
  tail call void @Dma_EndDirect(ptr noundef %63) #13, !dbg !3117
  %64 = load ptr addrspace(271), ptr @gObjOutline, align 4, !dbg !3118
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1268, !dbg !3119
  %66 = load i16, ptr addrspace(271) %65, align 4, !dbg !3119
  %67 = zext i16 %66 to i32, !dbg !3118
  tail call void @GfxPost_DrawDepthClutAt(i32 noundef 0, i32 noundef 7168, i32 noundef %67, i64 noundef 549755813956, i32 noundef 0, i32 noundef 0) #14, !dbg !3120
    #dbg_assign(i1 poison, !2443, !DIExpression(), !3036, ptr %6, !DIExpression(), !3121)
    #dbg_value(i32 336, !2440, !DIExpression(), !3121)
    #dbg_value(i32 -256, !2441, !DIExpression(), !3121)
    #dbg_value(i32 336, !2442, !DIExpression(DW_OP_constu, 34078720, DW_OP_or, DW_OP_stack_value), !3121)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #15, !dbg !3123
  store i32 268435458, ptr %6, align 16, !dbg !3124, !DIAssignID !3125
    #dbg_assign(i32 268435458, !2443, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3125, ptr %6, !DIExpression(), !3121)
  %68 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3126
  store i32 0, ptr %68, align 4, !dbg !3124, !DIAssignID !3127
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3127, ptr %68, !DIExpression(), !3121)
  %69 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !3126
  store i32 268435456, ptr %69, align 8, !dbg !3124, !DIAssignID !3128
    #dbg_assign(i32 268435456, !2443, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3128, ptr %69, !DIExpression(), !3121)
  %70 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !3126
  store i32 1342177282, ptr %70, align 4, !dbg !3124, !DIAssignID !3129
    #dbg_assign(i32 1342177282, !2443, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3129, ptr %70, !DIExpression(), !3121)
  %71 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !3126
  store i32 32769, ptr %71, align 16, !dbg !3124, !DIAssignID !3130
    #dbg_assign(i32 32769, !2443, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3130, ptr %71, !DIExpression(), !3121)
  %72 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !3126
  store i32 268435456, ptr %72, align 4, !dbg !3124, !DIAssignID !3131
    #dbg_assign(i32 268435456, !2443, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3131, ptr %72, !DIExpression(), !3121)
  %73 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !3126
  store i32 14, ptr %73, align 8, !dbg !3124, !DIAssignID !3132
    #dbg_assign(i32 14, !2443, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3132, ptr %73, !DIExpression(), !3121)
  %74 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !3126
  store i32 0, ptr %74, align 4, !dbg !3124, !DIAssignID !3133
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3133, ptr %74, !DIExpression(), !3121)
  %75 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !3126
  store i32 34079056, ptr %75, align 16, !dbg !3124, !DIAssignID !3134
    #dbg_assign(i32 336, !2443, !DIExpression(DW_OP_constu, 34078720, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !3134, ptr %75, !DIExpression(), !3121)
  %76 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !3126
  store i32 -256, ptr %76, align 4, !dbg !3124, !DIAssignID !3135
    #dbg_assign(i32 -256, !2443, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3135, ptr %76, !DIExpression(), !3121)
  %77 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !3126
  store i32 76, ptr %77, align 8, !dbg !3124, !DIAssignID !3136
    #dbg_assign(i32 76, !2443, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3136, ptr %77, !DIExpression(), !3121)
  %78 = getelementptr inbounds nuw i8, ptr %6, i64 44, !dbg !3126
  store i32 0, ptr %78, align 4, !dbg !3124, !DIAssignID !3137
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3137, ptr %78, !DIExpression(), !3121)
  call void @Dma_AddData(ptr noundef nonnull %6, i32 noundef 48) #13, !dbg !3138
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #15, !dbg !3139
  %79 = load ptr addrspace(271), ptr @gObjOutline, align 4, !dbg !3140
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1268, !dbg !3141
  %81 = load i16, ptr addrspace(271) %80, align 4, !dbg !3141
  %82 = zext i16 %81 to i32, !dbg !3140
  call void @GfxPost_DrawDepthClutAt(i32 noundef 0, i32 noundef 7168, i32 noundef %82, i64 noundef 549755813986, i32 noundef 0, i32 noundef 8) #14, !dbg !3142
    #dbg_assign(i1 poison, !2443, !DIExpression(), !3035, ptr %5, !DIExpression(), !3143)
    #dbg_value(i32 336, !2440, !DIExpression(), !3143)
    #dbg_value(i32 -65281, !2441, !DIExpression(), !3143)
    #dbg_value(i32 336, !2442, !DIExpression(DW_OP_constu, 34078720, DW_OP_or, DW_OP_stack_value), !3143)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !3145
  store i32 268435458, ptr %5, align 16, !dbg !3146, !DIAssignID !3147
    #dbg_assign(i32 268435458, !2443, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3147, ptr %5, !DIExpression(), !3143)
  %83 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3148
  store i32 0, ptr %83, align 4, !dbg !3146, !DIAssignID !3149
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3149, ptr %83, !DIExpression(), !3143)
  %84 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3148
  store i32 268435456, ptr %84, align 8, !dbg !3146, !DIAssignID !3150
    #dbg_assign(i32 268435456, !2443, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3150, ptr %84, !DIExpression(), !3143)
  %85 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !3148
  store i32 1342177282, ptr %85, align 4, !dbg !3146, !DIAssignID !3151
    #dbg_assign(i32 1342177282, !2443, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3151, ptr %85, !DIExpression(), !3143)
  %86 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !3148
  store i32 32769, ptr %86, align 16, !dbg !3146, !DIAssignID !3152
    #dbg_assign(i32 32769, !2443, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3152, ptr %86, !DIExpression(), !3143)
  %87 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !3148
  store i32 268435456, ptr %87, align 4, !dbg !3146, !DIAssignID !3153
    #dbg_assign(i32 268435456, !2443, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3153, ptr %87, !DIExpression(), !3143)
  %88 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !3148
  store i32 14, ptr %88, align 8, !dbg !3146, !DIAssignID !3154
    #dbg_assign(i32 14, !2443, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3154, ptr %88, !DIExpression(), !3143)
  %89 = getelementptr inbounds nuw i8, ptr %5, i64 28, !dbg !3148
  store i32 0, ptr %89, align 4, !dbg !3146, !DIAssignID !3155
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3155, ptr %89, !DIExpression(), !3143)
  %90 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !3148
  store i32 34079056, ptr %90, align 16, !dbg !3146, !DIAssignID !3156
    #dbg_assign(i32 336, !2443, !DIExpression(DW_OP_constu, 34078720, DW_OP_or, DW_OP_stack_value, DW_OP_LLVM_fragment, 256, 32), !3156, ptr %90, !DIExpression(), !3143)
  %91 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !3148
  store i32 -65281, ptr %91, align 4, !dbg !3146, !DIAssignID !3157
    #dbg_assign(i32 -65281, !2443, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3157, ptr %91, !DIExpression(), !3143)
  %92 = getelementptr inbounds nuw i8, ptr %5, i64 40, !dbg !3148
  store i32 76, ptr %92, align 8, !dbg !3146, !DIAssignID !3158
    #dbg_assign(i32 76, !2443, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3158, ptr %92, !DIExpression(), !3143)
  %93 = getelementptr inbounds nuw i8, ptr %5, i64 44, !dbg !3148
  store i32 0, ptr %93, align 4, !dbg !3146, !DIAssignID !3159
    #dbg_assign(i32 0, !2443, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3159, ptr %93, !DIExpression(), !3143)
  call void @Dma_AddData(ptr noundef nonnull %5, i32 noundef 48) #13, !dbg !3160
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !3161
  %94 = load ptr addrspace(271), ptr @gObjOutline, align 4, !dbg !3162
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1268, !dbg !3163
  %96 = load i16, ptr addrspace(271) %95, align 4, !dbg !3163
  %97 = zext i16 %96 to i32, !dbg !3162
  call void @GfxPost_DrawDepthClutAt(i32 noundef 0, i32 noundef 7168, i32 noundef %97, i64 noundef 549755813986, i32 noundef 16, i32 noundef 0) #14, !dbg !3164
    #dbg_assign(i1 poison, !2474, !DIExpression(), !3034, ptr %4, !DIExpression(), !3165)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !3167
  store i32 268435459, ptr %4, align 4, !dbg !3168, !DIAssignID !3169
    #dbg_assign(i32 268435459, !2474, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3169, ptr %4, !DIExpression(), !3165)
  %98 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3170
  store i32 0, ptr %98, align 4, !dbg !3168, !DIAssignID !3171
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3171, ptr %98, !DIExpression(), !3165)
  %99 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3170
  store i32 268435456, ptr %99, align 4, !dbg !3168, !DIAssignID !3172
    #dbg_assign(i32 268435456, !2474, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3172, ptr %99, !DIExpression(), !3165)
  %100 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !3170
  store i32 1342177283, ptr %100, align 4, !dbg !3168, !DIAssignID !3173
    #dbg_assign(i32 1342177283, !2474, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3173, ptr %100, !DIExpression(), !3165)
  %101 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !3170
  store i32 32770, ptr %101, align 4, !dbg !3168, !DIAssignID !3174
    #dbg_assign(i32 32770, !2474, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3174, ptr %101, !DIExpression(), !3165)
  %102 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !3170
  store i32 268435456, ptr %102, align 4, !dbg !3168, !DIAssignID !3175
    #dbg_assign(i32 268435456, !2474, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3175, ptr %102, !DIExpression(), !3165)
  %103 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !3170
  store i32 14, ptr %103, align 4, !dbg !3168, !DIAssignID !3176
    #dbg_assign(i32 14, !2474, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3176, ptr %103, !DIExpression(), !3165)
  %104 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !3170
  store i32 0, ptr %104, align 4, !dbg !3168, !DIAssignID !3177
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3177, ptr %104, !DIExpression(), !3165)
  %105 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !3170
  %106 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3178
  %107 = and i32 %106, 1, !dbg !3179
  %108 = icmp eq i32 %107, 0, !dbg !3180
  %109 = select i1 %108, i32 524400, i32 524288, !dbg !3181
  store i32 %109, ptr %105, align 4, !dbg !3168, !DIAssignID !3182
    #dbg_assign(i32 %109, !2474, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3182, ptr %105, !DIExpression(), !3165)
  %110 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !3170
  store i32 0, ptr %110, align 4, !dbg !3168, !DIAssignID !3183
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3183, ptr %110, !DIExpression(), !3165)
  %111 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !3170
  store i32 76, ptr %111, align 4, !dbg !3168, !DIAssignID !3184
    #dbg_assign(i32 76, !2474, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3184, ptr %111, !DIExpression(), !3165)
  %112 = getelementptr inbounds nuw i8, ptr %4, i64 44, !dbg !3170
  store i32 0, ptr %112, align 4, !dbg !3168, !DIAssignID !3185
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3185, ptr %112, !DIExpression(), !3165)
  %113 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !3170
  store i32 28672, ptr %113, align 4, !dbg !3168, !DIAssignID !3186
    #dbg_assign(i32 28672, !2474, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3186, ptr %113, !DIExpression(), !3165)
  %114 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !3170
  store i32 29184, ptr %114, align 4, !dbg !3168, !DIAssignID !3187
    #dbg_assign(i32 29184, !2474, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3187, ptr %114, !DIExpression(), !3165)
  %115 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !3170
  store i32 24, ptr %115, align 4, !dbg !3168, !DIAssignID !3188
    #dbg_assign(i32 24, !2474, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3188, ptr %115, !DIExpression(), !3165)
  %116 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !3170
  store i32 0, ptr %116, align 4, !dbg !3168, !DIAssignID !3189
    #dbg_assign(i32 0, !2474, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !3189, ptr %116, !DIExpression(), !3165)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 64) #13, !dbg !3190
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !3191
  call void @Gfx_ClearScreen(i32 noundef 16777215, i32 noundef 0) #13, !dbg !3192
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #13, !dbg !3193
  %117 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3194
  %118 = and i32 %117, 1, !dbg !3195
  %119 = icmp eq i32 %118, 0, !dbg !3196
  %120 = select i1 %119, i32 112, i32 0, !dbg !3196
  call void @Dma_AddFrame(i32 noundef %120, i32 noundef 8, i32 noundef 16777215) #13, !dbg !3197
  call void @Dma_AddColClamp(i64 noundef 1) #13, !dbg !3198
    #dbg_assign(i1 poison, !2950, !DIExpression(), !3033, ptr %3, !DIExpression(), !3199)
    #dbg_value(i32 28672, !2948, !DIExpression(), !3199)
    #dbg_value(i32 29200, !2949, !DIExpression(), !3199)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !3201
  store i32 268435458, ptr %3, align 16, !dbg !3202, !DIAssignID !3203
    #dbg_assign(i32 268435458, !2950, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3203, ptr %3, !DIExpression(), !3199)
  %121 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3204
  store i32 0, ptr %121, align 4, !dbg !3202, !DIAssignID !3205
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3205, ptr %121, !DIExpression(), !3199)
  %122 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3204
  store i32 268435456, ptr %122, align 8, !dbg !3202, !DIAssignID !3206
    #dbg_assign(i32 268435456, !2950, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3206, ptr %122, !DIExpression(), !3199)
  %123 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !3204
  store i32 1342177282, ptr %123, align 4, !dbg !3202, !DIAssignID !3207
    #dbg_assign(i32 1342177282, !2950, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3207, ptr %123, !DIExpression(), !3199)
  %124 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3204
  store i32 32769, ptr %124, align 16, !dbg !3202, !DIAssignID !3208
    #dbg_assign(i32 32769, !2950, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3208, ptr %124, !DIExpression(), !3199)
  %125 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !3204
  store i32 268435456, ptr %125, align 4, !dbg !3202, !DIAssignID !3209
    #dbg_assign(i32 268435456, !2950, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3209, ptr %125, !DIExpression(), !3199)
  %126 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !3204
  store i32 14, ptr %126, align 8, !dbg !3202, !DIAssignID !3210
    #dbg_assign(i32 14, !2950, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3210, ptr %126, !DIExpression(), !3199)
  %127 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !3204
  store i32 0, ptr %127, align 4, !dbg !3202, !DIAssignID !3211
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3211, ptr %127, !DIExpression(), !3199)
  %128 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !3204
  store i32 28672, ptr %128, align 16, !dbg !3202, !DIAssignID !3212
    #dbg_assign(i32 28672, !2950, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3212, ptr %128, !DIExpression(), !3199)
  %129 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !3204
  store i32 29200, ptr %129, align 4, !dbg !3202, !DIAssignID !3213
    #dbg_assign(i32 29200, !2950, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3213, ptr %129, !DIExpression(), !3199)
  %130 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !3204
  store i32 24, ptr %130, align 8, !dbg !3202, !DIAssignID !3214
    #dbg_assign(i32 24, !2950, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3214, ptr %130, !DIExpression(), !3199)
  %131 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !3204
  store i32 0, ptr %131, align 4, !dbg !3202, !DIAssignID !3215
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3215, ptr %131, !DIExpression(), !3199)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 48) #13, !dbg !3216
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !3217
  call void @GfxPost_DrawTex16Texa(i32 noundef 10752, i64 noundef 549755813988, i8 noundef 48) #14, !dbg !3218
    #dbg_assign(i1 poison, !2950, !DIExpression(), !3032, ptr %2, !DIExpression(), !3219)
    #dbg_value(i32 28672, !2948, !DIExpression(), !3219)
    #dbg_value(i32 29168, !2949, !DIExpression(), !3219)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #15, !dbg !3221
  store i32 268435458, ptr %2, align 16, !dbg !3222, !DIAssignID !3223
    #dbg_assign(i32 268435458, !2950, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3223, ptr %2, !DIExpression(), !3219)
  %132 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3224
  store i32 0, ptr %132, align 4, !dbg !3222, !DIAssignID !3225
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3225, ptr %132, !DIExpression(), !3219)
  %133 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3224
  store i32 268435456, ptr %133, align 8, !dbg !3222, !DIAssignID !3226
    #dbg_assign(i32 268435456, !2950, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3226, ptr %133, !DIExpression(), !3219)
  %134 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3224
  store i32 1342177282, ptr %134, align 4, !dbg !3222, !DIAssignID !3227
    #dbg_assign(i32 1342177282, !2950, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3227, ptr %134, !DIExpression(), !3219)
  %135 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3224
  store i32 32769, ptr %135, align 16, !dbg !3222, !DIAssignID !3228
    #dbg_assign(i32 32769, !2950, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3228, ptr %135, !DIExpression(), !3219)
  %136 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !3224
  store i32 268435456, ptr %136, align 4, !dbg !3222, !DIAssignID !3229
    #dbg_assign(i32 268435456, !2950, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3229, ptr %136, !DIExpression(), !3219)
  %137 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !3224
  store i32 14, ptr %137, align 8, !dbg !3222, !DIAssignID !3230
    #dbg_assign(i32 14, !2950, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3230, ptr %137, !DIExpression(), !3219)
  %138 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !3224
  store i32 0, ptr %138, align 4, !dbg !3222, !DIAssignID !3231
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3231, ptr %138, !DIExpression(), !3219)
  %139 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !3224
  store i32 28672, ptr %139, align 16, !dbg !3222, !DIAssignID !3232
    #dbg_assign(i32 28672, !2950, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3232, ptr %139, !DIExpression(), !3219)
  %140 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !3224
  store i32 29168, ptr %140, align 4, !dbg !3222, !DIAssignID !3233
    #dbg_assign(i32 29168, !2950, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3233, ptr %140, !DIExpression(), !3219)
  %141 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !3224
  store i32 24, ptr %141, align 8, !dbg !3222, !DIAssignID !3234
    #dbg_assign(i32 24, !2950, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3234, ptr %141, !DIExpression(), !3219)
  %142 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !3224
  store i32 0, ptr %142, align 4, !dbg !3222, !DIAssignID !3235
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3235, ptr %142, !DIExpression(), !3219)
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 48) #13, !dbg !3236
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #15, !dbg !3237
  call void @GfxPost_DrawTex16Texa(i32 noundef 10752, i64 noundef 549755813988, i8 noundef 48) #14, !dbg !3238
    #dbg_assign(i1 poison, !2950, !DIExpression(), !3031, ptr %1, !DIExpression(), !3239)
    #dbg_value(i32 28672, !2948, !DIExpression(), !3239)
    #dbg_value(i32 29184, !2949, !DIExpression(), !3239)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #15, !dbg !3241
  store i32 268435458, ptr %1, align 16, !dbg !3242, !DIAssignID !3243
    #dbg_assign(i32 268435458, !2950, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3243, ptr %1, !DIExpression(), !3239)
  %143 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3244
  store i32 0, ptr %143, align 4, !dbg !3242, !DIAssignID !3245
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3245, ptr %143, !DIExpression(), !3239)
  %144 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3244
  store i32 268435456, ptr %144, align 8, !dbg !3242, !DIAssignID !3246
    #dbg_assign(i32 268435456, !2950, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3246, ptr %144, !DIExpression(), !3239)
  %145 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3244
  store i32 1342177282, ptr %145, align 4, !dbg !3242, !DIAssignID !3247
    #dbg_assign(i32 1342177282, !2950, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3247, ptr %145, !DIExpression(), !3239)
  %146 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3244
  store i32 32769, ptr %146, align 16, !dbg !3242, !DIAssignID !3248
    #dbg_assign(i32 32769, !2950, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3248, ptr %146, !DIExpression(), !3239)
  %147 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !3244
  store i32 268435456, ptr %147, align 4, !dbg !3242, !DIAssignID !3249
    #dbg_assign(i32 268435456, !2950, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3249, ptr %147, !DIExpression(), !3239)
  %148 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !3244
  store i32 14, ptr %148, align 8, !dbg !3242, !DIAssignID !3250
    #dbg_assign(i32 14, !2950, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3250, ptr %148, !DIExpression(), !3239)
  %149 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3244
  store i32 0, ptr %149, align 4, !dbg !3242, !DIAssignID !3251
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3251, ptr %149, !DIExpression(), !3239)
  %150 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3244
  store i32 28672, ptr %150, align 16, !dbg !3242, !DIAssignID !3252
    #dbg_assign(i32 28672, !2950, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3252, ptr %150, !DIExpression(), !3239)
  %151 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3244
  store i32 29184, ptr %151, align 4, !dbg !3242, !DIAssignID !3253
    #dbg_assign(i32 29184, !2950, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3253, ptr %151, !DIExpression(), !3239)
  %152 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3244
  store i32 24, ptr %152, align 8, !dbg !3242, !DIAssignID !3254
    #dbg_assign(i32 24, !2950, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3254, ptr %152, !DIExpression(), !3239)
  %153 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !3244
  store i32 0, ptr %153, align 4, !dbg !3242, !DIAssignID !3255
    #dbg_assign(i32 0, !2950, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !3255, ptr %153, !DIExpression(), !3239)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 48) #13, !dbg !3256
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #15, !dbg !3257
  call void @GfxPost_DrawTex16Texa(i32 noundef 10752, i64 noundef 68, i8 noundef -128) #14, !dbg !3258
  %154 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3259
  %155 = and i32 %154, 1, !dbg !3260
  %156 = icmp eq i32 %155, 0, !dbg !3261
  %157 = select i1 %156, i32 112, i32 0, !dbg !3261
  call void @Dma_AddFrame(i32 noundef %157, i32 noundef 8, i32 noundef 0) #13, !dbg !3262
    #dbg_value(i64 82, !2787, !DIExpression(), !3263)
    #dbg_value(i64 4575657223562486884, !2788, !DIExpression(), !3263)
  %158 = call ptr @Dma_BeginDirect() #13, !dbg !3265
  %159 = addrspacecast ptr %158 to ptr addrspace(271), !dbg !3266
    #dbg_value(ptr addrspace(271) %159, !2789, !DIExpression(), !3263)
  store i64 1152921504606846982, ptr addrspace(271) %159, align 8, !dbg !3267
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 8, !dbg !3268
  store i64 14, ptr addrspace(271) %160, align 8, !dbg !3269
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 16, !dbg !3270
    #dbg_value(ptr addrspace(271) %161, !2789, !DIExpression(), !3263)
  store i64 1, ptr addrspace(271) %161, align 8, !dbg !3271
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 24, !dbg !3272
  store i64 70, ptr addrspace(271) %162, align 8, !dbg !3273
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 32, !dbg !3274
    #dbg_value(ptr addrspace(271) %163, !2789, !DIExpression(), !3263)
  store i64 82, ptr addrspace(271) %163, align 8, !dbg !3275
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 40, !dbg !3276
  store i64 66, ptr addrspace(271) %164, align 8, !dbg !3277
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 48, !dbg !3278
    #dbg_value(ptr addrspace(271) %165, !2789, !DIExpression(), !3263)
  store i64 196608, ptr addrspace(271) %165, align 8, !dbg !3279
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 56, !dbg !3280
  store i64 71, ptr addrspace(271) %166, align 8, !dbg !3281
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 64, !dbg !3282
    #dbg_value(ptr addrspace(271) %167, !2789, !DIExpression(), !3263)
  store i64 0, ptr addrspace(271) %167, align 8, !dbg !3283
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 72, !dbg !3284
  store i64 74, ptr addrspace(271) %168, align 8, !dbg !3285
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 80, !dbg !3286
    #dbg_value(ptr addrspace(271) %169, !2789, !DIExpression(), !3263)
  store i64 70, ptr addrspace(271) %169, align 8, !dbg !3287
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 88, !dbg !3288
  store i64 0, ptr addrspace(271) %170, align 8, !dbg !3289
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 96, !dbg !3290
    #dbg_value(ptr addrspace(271) %171, !2789, !DIExpression(), !3263)
  store i64 4575657223562486884, ptr addrspace(271) %171, align 8, !dbg !3291
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 104, !dbg !3292
  store i64 1, ptr addrspace(271) %172, align 8, !dbg !3293
    #dbg_value(ptr addrspace(271) %159, !2789, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !3263)
    #dbg_value(ptr addrspace(271) %159, !2790, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !3263)
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 128, !dbg !3294
    #dbg_value(ptr addrspace(271) %173, !2789, !DIExpression(), !3263)
    #dbg_value(i32 0, !2792, !DIExpression(), !3263)
    #dbg_value(i32 0, !2791, !DIExpression(), !3263)
  br label %174, !dbg !3295

174:                                              ; preds = %174, %56
  %175 = phi i64 [ 0, %56 ], [ %197, %174 ]
  %176 = phi i32 [ 0, %56 ], [ %198, %174 ]
  %177 = phi ptr addrspace(271) [ %173, %56 ], [ %196, %174 ]
    #dbg_value(i64 %175, !2792, !DIExpression(), !3263)
    #dbg_value(i32 %176, !2791, !DIExpression(), !3263)
    #dbg_value(ptr addrspace(271) %177, !2789, !DIExpression(), !3263)
  %178 = shl i64 %175, 4, !dbg !3296
  %179 = shl i64 %175, 36, !dbg !3297
  %180 = add nuw nsw i64 %179, 123145302310912, !dbg !3297
  %181 = ashr exact i64 %180, 32, !dbg !3297
  %182 = or i64 %181, 1912602624, !dbg !3297
  store i64 %182, ptr addrspace(271) %177, align 8, !dbg !3298
  %183 = add nuw nsw i64 %178, 29184, !dbg !3299
  %184 = or i64 %183, 2382364672, !dbg !3300
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 8, !dbg !3301
  store i64 %184, ptr addrspace(271) %185, align 8, !dbg !3302
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !3303
    #dbg_value(ptr addrspace(271) %186, !2789, !DIExpression(), !3263)
  %187 = or disjoint i64 %175, 32, !dbg !3304
    #dbg_value(i64 %187, !2792, !DIExpression(), !3263)
    #dbg_value(i32 %176, !2791, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3263)
  %188 = shl i64 %187, 4, !dbg !3296
  %189 = shl i64 %187, 36, !dbg !3305
  %190 = add nuw nsw i64 %189, 123145302310912, !dbg !3305
  %191 = ashr exact i64 %190, 32, !dbg !3305
  %192 = or i64 %191, 1912602624, !dbg !3305
  store i64 %192, ptr addrspace(271) %186, align 8, !dbg !3306
  %193 = add nuw nsw i64 %188, 29184, !dbg !3299
  %194 = or i64 %193, 2382364672, !dbg !3307
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 24, !dbg !3301
  store i64 %194, ptr addrspace(271) %195, align 8, !dbg !3308
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 32, !dbg !3309
    #dbg_value(ptr addrspace(271) %196, !2789, !DIExpression(), !3263)
  %197 = add nuw nsw i64 %175, 64, !dbg !3310
    #dbg_value(i64 %197, !2792, !DIExpression(), !3263)
  %198 = add nuw nsw i32 %176, 2, !dbg !3311
    #dbg_value(i32 %198, !2791, !DIExpression(), !3263)
  %199 = icmp eq i32 %198, 16, !dbg !3312
  br i1 %199, label %200, label %174, !dbg !3313, !llvm.loop !3314

200:                                              ; preds = %174
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 112, !dbg !3317
    #dbg_value(ptr addrspace(271) %201, !2789, !DIExpression(), !3263)
    #dbg_value(ptr addrspace(271) %201, !2790, !DIExpression(), !3263)
  store i64 2594073385365438480, ptr addrspace(271) %201, align 8, !dbg !3318
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 120, !dbg !3319
  store i64 85, ptr addrspace(271) %202, align 8, !dbg !3320
  %203 = addrspacecast ptr addrspace(271) %196 to ptr, !dbg !3321
  call void @Dma_EndDirect(ptr noundef %203) #13, !dbg !3322
  ret void, !dbg !3323
}

; Function Attrs: noimplicitfloat
declare !dbg !3324 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3325 dso_local void @Gfx_ClearScreen(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3328 dso_local void @Dma_AddColClamp(i64 noundef) local_unnamed_addr #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgGlare_BuildClut(ptr noundef writeonly captures(none) %0) local_unnamed_addr #6 !dbg !3331 {
    #dbg_value(ptr %0, !3333, !DIExpression(), !3338)
    #dbg_value(i32 0, !3334, !DIExpression(), !3338)
  br label %2, !dbg !3339

2:                                                ; preds = %1, %2
  %3 = phi i32 [ 0, %1 ], [ %19, %2 ]
    #dbg_value(i32 %3, !3334, !DIExpression(), !3338)
    #dbg_value(!DIArgList(i32 %3, i32 %3, i32 %3), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3340)
  %4 = shl nuw nsw i32 %3, 1, !dbg !3341
    #dbg_value(!DIArgList(i32 %4, i32 %3, i32 %3), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3340)
  %5 = and i32 %4, 16, !dbg !3341
    #dbg_value(!DIArgList(i32 %5, i32 %3, i32 %3), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3340)
  %6 = and i32 %3, 231, !dbg !3342
    #dbg_value(!DIArgList(i32 %5, i32 %3, i32 %6), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3340)
  %7 = or disjoint i32 %5, %6, !dbg !3343
    #dbg_value(!DIArgList(i32 %7, i32 %3), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3340)
  %8 = lshr i32 %3, 1, !dbg !3344
    #dbg_value(!DIArgList(i32 %7, i32 %8), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3340)
  %9 = and i32 %8, 8, !dbg !3344
    #dbg_value(!DIArgList(i32 %7, i32 %9), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3340)
  %10 = or disjoint i32 %7, %9, !dbg !3345
    #dbg_value(i32 %10, !3335, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3340)
  %11 = shl nuw nsw i32 %10, 2, !dbg !3346
    #dbg_value(i32 %11, !3335, !DIExpression(), !3340)
  %12 = zext nneg i32 %11 to i64, !dbg !3347
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 %12, !dbg !3347
  store i8 -1, ptr %13, align 1, !dbg !3350
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1, !dbg !3351
  store i8 -1, ptr %14, align 1, !dbg !3352
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 2, !dbg !3353
  store i8 -1, ptr %15, align 1, !dbg !3354
  %16 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1268), align 4, !dbg !3355
  %17 = trunc i32 %16 to i8, !dbg !3356
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 3, !dbg !3357
  store i8 %17, ptr %18, align 1, !dbg !3358
  %19 = add nuw nsw i32 %3, 1, !dbg !3359
    #dbg_value(i32 %19, !3334, !DIExpression(), !3338)
  %20 = icmp eq i32 %19, 255, !dbg !3360
  br i1 %20, label %21, label %2, !dbg !3361, !llvm.loop !3362

21:                                               ; preds = %2
    #dbg_value(i32 255, !3334, !DIExpression(), !3338)
    #dbg_value(i32 1020, !3335, !DIExpression(), !3340)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 1020, !dbg !3365
  store i8 -1, ptr %22, align 1, !dbg !3367
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 1021, !dbg !3368
  store i8 -1, ptr %23, align 1, !dbg !3369
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 1022, !dbg !3370
  store i8 -1, ptr %24, align 1, !dbg !3371
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 1023, !dbg !3372
  store i8 -128, ptr %25, align 1, !dbg !3373
    #dbg_value(i32 256, !3334, !DIExpression(), !3338)
  ret void, !dbg !3374
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @StgGlare_Nop() local_unnamed_addr #7 !dbg !3375 {
  ret void, !dbg !3376
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgGlare_Update() local_unnamed_addr #0 !dbg !3377 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !3388
    #dbg_assign(i1 poison, !3379, !DIExpression(), !3388, ptr %1, !DIExpression(), !3389)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3390
    #dbg_assign(i1 poison, !3380, !DIExpression(), !3390, ptr %2, !DIExpression(), !3389)
  %3 = alloca [4 x i32], align 16, !DIAssignID !3391
    #dbg_assign(i1 poison, !3381, !DIExpression(), !3391, ptr %3, !DIExpression(), !3389)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #15, !dbg !3392
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #15, !dbg !3393
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !3394
  %4 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3395
    #dbg_value(ptr addrspace(271) %4, !3386, !DIExpression(), !3389)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1220), align 4, !dbg !3396
  %6 = icmp eq i32 %5, 0, !dbg !3398
  br i1 %6, label %74, label %7, !dbg !3399

7:                                                ; preds = %0
  %8 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1224), align 4, !dbg !3400
  %9 = icmp eq i32 %8, 0, !dbg !3403
  br i1 %9, label %65, label %10, !dbg !3404

10:                                               ; preds = %7
  call void @BtlStage_GetLightVecA(ptr noundef nonnull %2) #13, !dbg !3405
  call void @Vu0Screen_StoreMtx(ptr noundef nonnull %1) #13, !dbg !3407
  call void @Mtx_ProjectInt(ptr noundef nonnull %3, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !3408
  %11 = load i32, ptr %3, align 16, !dbg !3409
  %12 = sitofp i32 %11 to float, !dbg !3409
  %13 = fadd float %12, -1.792000e+03, !dbg !3410
  %14 = fptosi float %13 to i32, !dbg !3411
    #dbg_value(i32 %14, !3382, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3389)
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3412
  %16 = load i32, ptr %15, align 4, !dbg !3412
  %17 = sitofp i32 %16 to float, !dbg !3412
  %18 = fadd float %17, -1.824000e+03, !dbg !3413
  %19 = fptosi float %18 to i32, !dbg !3414
    #dbg_value(i32 %19, !3382, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3389)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3415
  %21 = load i32, ptr %20, align 8, !dbg !3416
    #dbg_value(i32 %21, !3382, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3389)
  %22 = icmp sgt i32 %21, 0, !dbg !3417
  br i1 %22, label %23, label %57, !dbg !3419

23:                                               ; preds = %10
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 512, !dbg !3420
  %25 = load i32, ptr addrspace(271) %24, align 16, !dbg !3420
  %26 = icmp sgt i32 %25, %14, !dbg !3421
  br i1 %26, label %57, label %27, !dbg !3422

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 516, !dbg !3423
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !3423
  %30 = add nsw i32 %29, 1, !dbg !3424
  %31 = icmp slt i32 %30, %14, !dbg !3425
  br i1 %31, label %57, label %32, !dbg !3426

32:                                               ; preds = %27
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 520, !dbg !3427
  %34 = load i32, ptr addrspace(271) %33, align 8, !dbg !3427
  %35 = icmp sgt i32 %34, %19, !dbg !3428
  br i1 %35, label %57, label %36, !dbg !3429

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 524, !dbg !3430
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !3430
  %39 = add nsw i32 %38, 1, !dbg !3431
  %40 = icmp slt i32 %39, %19, !dbg !3432
  br i1 %40, label %57, label %41, !dbg !3433

41:                                               ; preds = %36
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1248), align 4, !dbg !3434
  %43 = icmp ult i32 %42, 2, !dbg !3437
  br i1 %43, label %44, label %51, !dbg !3438

44:                                               ; preds = %41
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1248), align 4, !dbg !3439
  %45 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1264), align 4, !dbg !3441
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3442
  %47 = add nsw i32 %46, %45, !dbg !3443
  store i32 %47, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3444
  %48 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1252), align 4, !dbg !3445
  %49 = icmp sgt i32 %47, %48, !dbg !3447
  br i1 %49, label %50, label %68, !dbg !3448

50:                                               ; preds = %44
  store i32 %48, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3449
  store i32 2, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1248), align 4, !dbg !3451
  br label %68, !dbg !3452

51:                                               ; preds = %41
  %52 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1264), align 4, !dbg !3453
  %53 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3455
  %54 = sub nsw i32 %53, %52, !dbg !3456
  %55 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1256), align 4, !dbg !3457
  %56 = call i32 @llvm.smax.i32(i32 %54, i32 %55), !dbg !3459
  store i32 %56, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3460
  br label %68, !dbg !3459

57:                                               ; preds = %36, %32, %27, %23, %10
  %58 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3461
  %59 = add nsw i32 %58, -1, !dbg !3463
  store i32 %59, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3464
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1248), align 4, !dbg !3465
  %60 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1260), align 4, !dbg !3466
  %61 = icmp sgt i32 %58, %60, !dbg !3468
  br i1 %61, label %63, label %62, !dbg !3469

62:                                               ; preds = %57
  store i32 %60, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3470
  br label %63, !dbg !3472

63:                                               ; preds = %62, %57
  %64 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1264), align 4, !dbg !3473
  store i32 %64, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1244), align 4, !dbg !3474
  br label %68

65:                                               ; preds = %7
  %66 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1252), align 4, !dbg !3475
  store i32 %66, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3477
  %67 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1264), align 4, !dbg !3478
  store i32 %67, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1244), align 4, !dbg !3479
  br label %68

68:                                               ; preds = %51, %63, %44, %50, %65
  %69 = phi i32 [ %52, %51 ], [ %64, %63 ], [ %45, %44 ], [ %45, %50 ], [ %67, %65 ]
  %70 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1232), align 4, !dbg !3480
  %71 = icmp eq i32 %70, 0, !dbg !3482
  br i1 %71, label %74, label %72, !dbg !3483

72:                                               ; preds = %68
  %73 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1252), align 4, !dbg !3484
  store i32 %73, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3486
  store i32 %69, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1244), align 4, !dbg !3487
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1232), align 4, !dbg !3488
  br label %74, !dbg !3489

74:                                               ; preds = %68, %72, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !3490
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #15, !dbg !3490
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #15, !dbg !3490
  ret void, !dbg !3491
}

; Function Attrs: noimplicitfloat
declare !dbg !3492 dso_local void @BtlStage_GetLightVecA(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3495 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3498 dso_local void @Mtx_ProjectInt(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgGlare_Reset() local_unnamed_addr #8 !dbg !3502 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1220), align 4, !dbg !3503
  %2 = icmp eq i32 %1, 0, !dbg !3505
  br i1 %2, label %3, label %5, !dbg !3506

3:                                                ; preds = %0
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1232), align 4, !dbg !3507
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1248), align 4, !dbg !3509
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1264), align 4, !dbg !3510
  store i32 %4, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3511
  br label %5, !dbg !3512

5:                                                ; preds = %3, %0
  ret void, !dbg !3513
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgGlare_Init(i16 noundef %0) local_unnamed_addr #0 !dbg !3514 {
    #dbg_value(i16 %0, !3518, !DIExpression(), !3519)
  %2 = tail call ptr @memset(ptr noundef nonnull @gStgGlare, i32 noundef 0, i32 noundef 1280) #13, !dbg !3520
  tail call void @GfxClut_InitPacket(ptr noundef nonnull @gStgGlare, i16 noundef %0) #13, !dbg !3521
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1220), align 4, !dbg !3522
  %4 = icmp eq i32 %3, 0, !dbg !3524
  br i1 %4, label %5, label %7, !dbg !3525

5:                                                ; preds = %1
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1232), align 4, !dbg !3526
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1248), align 4, !dbg !3527
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1264), align 4, !dbg !3528
  store i32 %6, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3529
  br label %7, !dbg !3530

7:                                                ; preds = %1, %5
  ret void, !dbg !3531
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @StgGlare_Term() local_unnamed_addr #7 !dbg !3532 {
  ret void, !dbg !3533
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgGlare_Draw() local_unnamed_addr #0 !dbg !3534 {
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1220), align 4, !dbg !3535
  %2 = icmp eq i32 %1, 0, !dbg !3537
  br i1 %2, label %19, label %3, !dbg !3538

3:                                                ; preds = %0
  tail call void @Gfx_AddDefaultEnv() #13, !dbg !3539
  tail call void @Dma_AddData(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1172), i32 noundef 16) #13, !dbg !3541
  tail call void @Dma_AddTexFlush() #13, !dbg !3542
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #13, !dbg !3543
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3544
  %5 = and i32 %4, 1, !dbg !3545
  %6 = icmp eq i32 %5, 0, !dbg !3546
  %7 = select i1 %6, i32 112, i32 0, !dbg !3546
  tail call void @Dma_AddFrame(i32 noundef %7, i32 noundef 8, i32 noundef 16777215) #13, !dbg !3547
  tail call void @Dma_AddFillRect(i32 noundef 1792, i32 noundef 1824, i32 noundef 512, i32 noundef 448, i32 noundef 0) #13, !dbg !3548
  %8 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3549
  %9 = and i32 %8, 1, !dbg !3550
  %10 = icmp eq i32 %9, 0, !dbg !3551
  %11 = select i1 %10, i32 112, i32 0, !dbg !3551
  tail call void @Dma_AddFrame(i32 noundef %11, i32 noundef 8, i32 noundef 16777215) #13, !dbg !3552
  %12 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1204), align 4, !dbg !3553
  %13 = zext i16 %12 to i32, !dbg !3554
  tail call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %13, i64 noundef 68) #13, !dbg !3555
  tail call void @Dma_AddTexFlush() #13, !dbg !3556
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1236), align 4, !dbg !3557
  %15 = shl i32 %14, 16, !dbg !3558
  %16 = shl i32 %14, 8, !dbg !3559
  %17 = or i32 %16, %15, !dbg !3560
  %18 = or i32 %17, %14, !dbg !3560
  tail call void @GfxPost_DrawGlow(i32 noundef 10, i32 noundef -2139062144, i32 noundef %18) #14, !dbg !3561
  br label %19, !dbg !3562

19:                                               ; preds = %3, %0
  ret void, !dbg !3563
}

; Function Attrs: noimplicitfloat
declare !dbg !3564 dso_local void @Dma_AddFillRect(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgGlare_LoadParams() local_unnamed_addr #0 !dbg !3567 {
  %1 = tail call ptr @BtlStage_GetList48() #13, !dbg !3580
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3581
    #dbg_value(ptr addrspace(271) %2, !3569, !DIExpression(), !3582)
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3583
  br i1 %3, label %4, label %5, !dbg !3585

4:                                                ; preds = %0
  store i32 32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1264), align 4, !dbg !3586
  store i32 128, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1252), align 4, !dbg !3588
  store i32 80, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1256), align 4, !dbg !3589
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1260), align 4, !dbg !3590
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1224), align 4, !dbg !3591
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1220), align 4, !dbg !3592
  br label %25, !dbg !3593

5:                                                ; preds = %0
  %6 = load i32, ptr addrspace(271) %2, align 4, !dbg !3594
  %7 = and i32 %6, 1, !dbg !3596
  store i32 %7, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1220), align 4, !dbg !3597
  %8 = load i32, ptr addrspace(271) %2, align 4, !dbg !3598
  %9 = lshr i32 %8, 1, !dbg !3599
  %10 = and i32 %9, 1, !dbg !3600
  store i32 %10, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1224), align 4, !dbg !3601
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !3602
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3603
  store i32 %12, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1264), align 4, !dbg !3604
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !3605
  %14 = load i8, ptr addrspace(271) %13, align 4, !dbg !3606
  %15 = zext i8 %14 to i32, !dbg !3607
  store i32 %15, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1252), align 4, !dbg !3608
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 9, !dbg !3609
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !3610
  %18 = zext i8 %17 to i32, !dbg !3611
  store i32 %18, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1256), align 4, !dbg !3612
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10, !dbg !3613
  %20 = load i8, ptr addrspace(271) %19, align 2, !dbg !3614
  %21 = zext i8 %20 to i32, !dbg !3615
  store i32 %21, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1260), align 4, !dbg !3616
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 11, !dbg !3617
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !3618
  %24 = zext i8 %23 to i32, !dbg !3619
  br label %25

25:                                               ; preds = %5, %4
  %26 = phi i32 [ 64, %4 ], [ %24, %5 ], !dbg !3620
  store i32 %26, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1268), align 4, !dbg !3620
  %27 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1168), align 4, !dbg !3621
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !3622
    #dbg_value(ptr %28, !3333, !DIExpression(), !3623)
    #dbg_value(i32 0, !3334, !DIExpression(), !3623)
  br label %29, !dbg !3625

29:                                               ; preds = %29, %25
  %30 = phi i32 [ 0, %25 ], [ %46, %29 ]
    #dbg_value(i32 %30, !3334, !DIExpression(), !3623)
    #dbg_value(!DIArgList(i32 %30, i32 %30, i32 %30), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3626)
  %31 = shl nuw nsw i32 %30, 1, !dbg !3627
    #dbg_value(!DIArgList(i32 %31, i32 %30, i32 %30), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3626)
  %32 = and i32 %31, 16, !dbg !3627
    #dbg_value(!DIArgList(i32 %32, i32 %30, i32 %30), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3626)
  %33 = and i32 %30, 231, !dbg !3628
    #dbg_value(!DIArgList(i32 %32, i32 %30, i32 %33), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3626)
  %34 = or disjoint i32 %33, %32, !dbg !3629
    #dbg_value(!DIArgList(i32 %34, i32 %30), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3626)
  %35 = lshr i32 %30, 1, !dbg !3630
    #dbg_value(!DIArgList(i32 %34, i32 %35), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3626)
  %36 = and i32 %35, 8, !dbg !3630
    #dbg_value(!DIArgList(i32 %34, i32 %36), !3335, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3626)
  %37 = or disjoint i32 %34, %36, !dbg !3631
    #dbg_value(i32 %37, !3335, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3626)
  %38 = shl nuw nsw i32 %37, 2, !dbg !3632
    #dbg_value(i32 %38, !3335, !DIExpression(), !3626)
  %39 = zext nneg i32 %38 to i64, !dbg !3633
  %40 = getelementptr inbounds nuw i8, ptr %28, i64 %39, !dbg !3633
  store i8 -1, ptr %40, align 1, !dbg !3634
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 1, !dbg !3635
  store i8 -1, ptr %41, align 1, !dbg !3636
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 2, !dbg !3637
  store i8 -1, ptr %42, align 1, !dbg !3638
  %43 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gStgGlare, i64 1268), align 4, !dbg !3639
  %44 = trunc i32 %43 to i8, !dbg !3640
  %45 = getelementptr inbounds nuw i8, ptr %40, i64 3, !dbg !3641
  store i8 %44, ptr %45, align 1, !dbg !3642
  %46 = add nuw nsw i32 %30, 1, !dbg !3643
    #dbg_value(i32 %46, !3334, !DIExpression(), !3623)
  %47 = icmp eq i32 %46, 255, !dbg !3644
  br i1 %47, label %48, label %29, !dbg !3645, !llvm.loop !3646

48:                                               ; preds = %29
    #dbg_value(i32 255, !3334, !DIExpression(), !3623)
    #dbg_value(i32 1020, !3335, !DIExpression(), !3626)
  %49 = getelementptr inbounds nuw i8, ptr %28, i64 1020, !dbg !3649
  store i8 -1, ptr %49, align 1, !dbg !3650
  %50 = getelementptr inbounds nuw i8, ptr %28, i64 1021, !dbg !3651
  store i8 -1, ptr %50, align 1, !dbg !3652
  %51 = getelementptr inbounds nuw i8, ptr %28, i64 1022, !dbg !3653
  store i8 -1, ptr %51, align 1, !dbg !3654
  %52 = getelementptr inbounds nuw i8, ptr %28, i64 1023, !dbg !3655
  store i8 -128, ptr %52, align 1, !dbg !3656
    #dbg_value(i32 256, !3334, !DIExpression(), !3623)
  ret void, !dbg !3657
}

; Function Attrs: noimplicitfloat
declare !dbg !3658 dso_local ptr @BtlStage_GetList48() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDepthTint_BuildClut(ptr noundef writeonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3662 {
  %3 = alloca [256 x float], align 16, !DIAssignID !3721
    #dbg_assign(i1 poison, !3700, !DIExpression(), !3721, ptr %3, !DIExpression(), !3722)
    #dbg_value(ptr %0, !3698, !DIExpression(), !3722)
    #dbg_value(ptr %1, !3699, !DIExpression(), !3722)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !3723
  %4 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 1024) #13, !dbg !3724
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 1232, !dbg !3725
  call void @StgCurve_Build(ptr noundef nonnull %5, ptr noundef nonnull %3) #13, !dbg !3726
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 1448, !dbg !3727
  %7 = load i32, ptr %6, align 4, !dbg !3727
  %8 = icmp eq i32 %7, 0, !dbg !3728
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 1444
    #dbg_value(i32 0, !3705, !DIExpression(), !3722)
    #dbg_value(i32 0, !3705, !DIExpression(), !3722)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 1216
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 1220
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 1224
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 1228
  br i1 %8, label %51, label %14, !dbg !3729

14:                                               ; preds = %2, %14
  %15 = phi i64 [ %49, %14 ], [ 0, %2 ]
    #dbg_value(i64 %15, !3705, !DIExpression(), !3722)
    #dbg_value(!DIArgList(i64 %15, i64 %15, i64 %15), !3706, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3730)
  %16 = shl nuw i64 %15, 1, !dbg !3731
  %17 = and i64 %16, 16, !dbg !3731
  %18 = and i64 %15, 231, !dbg !3732
  %19 = or disjoint i64 %17, %18, !dbg !3733
  %20 = lshr i64 %15, 1, !dbg !3734
  %21 = and i64 %20, 8, !dbg !3734
  %22 = or disjoint i64 %19, %21, !dbg !3735
  %23 = shl nuw nsw i64 %22, 2, !dbg !3736
  %24 = load float, ptr %10, align 4, !dbg !3737
    #dbg_value(float %24, !3711, !DIExpression(), !3738)
  %25 = load float, ptr %11, align 4, !dbg !3739
    #dbg_value(float %25, !3714, !DIExpression(), !3738)
  %26 = load float, ptr %12, align 4, !dbg !3740
    #dbg_value(float %26, !3715, !DIExpression(), !3738)
  %27 = load float, ptr %13, align 4, !dbg !3741
    #dbg_value(float %27, !3716, !DIExpression(), !3738)
  %28 = getelementptr inbounds nuw float, ptr %3, i64 %15, !dbg !3742
  %29 = load float, ptr %28, align 4, !dbg !3742
  %30 = fmul float %24, %29, !dbg !3743
  %31 = fmul float %30, 1.280000e+02, !dbg !3744
  %32 = fmul float %27, %31, !dbg !3745
  %33 = fptosi float %32 to i32, !dbg !3746
    #dbg_value(i32 %33, !3704, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3722)
  %34 = trunc i32 %33 to i8, !dbg !3747
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 %23, !dbg !3748
  store i8 %34, ptr %35, align 1, !dbg !3749
  %36 = fmul float %25, %29, !dbg !3750
  %37 = fmul float %36, 1.280000e+02, !dbg !3751
  %38 = fmul float %27, %37, !dbg !3752
  %39 = fptosi float %38 to i32, !dbg !3753
    #dbg_value(i32 %39, !3704, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3722)
  %40 = trunc i32 %39 to i8, !dbg !3754
  %41 = getelementptr inbounds nuw i8, ptr %35, i64 1, !dbg !3755
  store i8 %40, ptr %41, align 1, !dbg !3756
  %42 = fmul float %26, %29, !dbg !3757
  %43 = fmul float %42, 1.280000e+02, !dbg !3758
  %44 = fmul float %27, %43, !dbg !3759
  %45 = fptosi float %44 to i32, !dbg !3760
    #dbg_value(i32 %45, !3704, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3722)
  %46 = trunc i32 %45 to i8, !dbg !3761
  %47 = getelementptr inbounds nuw i8, ptr %35, i64 2, !dbg !3762
  store i8 %46, ptr %47, align 1, !dbg !3763
  %48 = getelementptr inbounds nuw i8, ptr %35, i64 3, !dbg !3764
  store i8 -128, ptr %48, align 1, !dbg !3765
  %49 = add nuw nsw i64 %15, 1, !dbg !3766
    #dbg_value(i64 %49, !3705, !DIExpression(), !3722)
  %50 = icmp eq i64 %49, 255, !dbg !3767
  br i1 %50, label %116, label %14, !dbg !3768, !llvm.loop !3769

51:                                               ; preds = %2, %51
  %52 = phi i64 [ %84, %51 ], [ 0, %2 ]
    #dbg_value(i64 %52, !3705, !DIExpression(), !3722)
    #dbg_value(!DIArgList(i64 %52, i64 %52, i64 %52), !3717, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 16, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 231, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 8, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_stack_value), !3772)
  %53 = shl nuw i64 %52, 1, !dbg !3773
  %54 = and i64 %53, 16, !dbg !3773
  %55 = and i64 %52, 231, !dbg !3774
  %56 = or disjoint i64 %54, %55, !dbg !3775
  %57 = lshr i64 %52, 1, !dbg !3776
  %58 = and i64 %57, 8, !dbg !3776
  %59 = or disjoint i64 %56, %58, !dbg !3777
  %60 = shl nuw nsw i64 %59, 2, !dbg !3778
  %61 = load float, ptr %10, align 4, !dbg !3779
  %62 = fmul float %61, 2.550000e+02, !dbg !3782
  %63 = fptosi float %62 to i32, !dbg !3783
    #dbg_value(i32 %63, !3704, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3722)
  %64 = load float, ptr %11, align 4, !dbg !3784
  %65 = fmul float %64, 2.550000e+02, !dbg !3785
  %66 = fptosi float %65 to i32, !dbg !3786
    #dbg_value(i32 %66, !3704, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3722)
  %67 = load float, ptr %12, align 4, !dbg !3787
  %68 = fmul float %67, 2.550000e+02, !dbg !3788
  %69 = fptosi float %68 to i32, !dbg !3789
    #dbg_value(i32 %69, !3704, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3722)
  %70 = trunc i32 %63 to i8, !dbg !3790
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 %60, !dbg !3791
  store i8 %70, ptr %71, align 1, !dbg !3792
  %72 = trunc i32 %66 to i8, !dbg !3793
  %73 = getelementptr inbounds nuw i8, ptr %71, i64 1, !dbg !3794
  store i8 %72, ptr %73, align 1, !dbg !3795
  %74 = trunc i32 %69 to i8, !dbg !3796
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 2, !dbg !3797
  store i8 %74, ptr %75, align 1, !dbg !3798
  %76 = getelementptr inbounds nuw float, ptr %3, i64 %52, !dbg !3799
  %77 = load float, ptr %76, align 4, !dbg !3799
  %78 = fmul float %77, 1.280000e+02, !dbg !3800
  %79 = load float, ptr %13, align 4, !dbg !3801
  %80 = fmul float %78, %79, !dbg !3802
  %81 = fptoui float %80 to i32, !dbg !3803
  %82 = trunc i32 %81 to i8, !dbg !3804
  %83 = getelementptr inbounds nuw i8, ptr %71, i64 3, !dbg !3805
  store i8 %82, ptr %83, align 1, !dbg !3806
  %84 = add nuw nsw i64 %52, 1, !dbg !3807
    #dbg_value(i64 %84, !3705, !DIExpression(), !3722)
  %85 = icmp eq i64 %84, 255, !dbg !3808
  br i1 %85, label %86, label %51, !dbg !3809, !llvm.loop !3810

86:                                               ; preds = %51
    #dbg_value(i64 255, !3705, !DIExpression(), !3722)
    #dbg_value(i32 1020, !3717, !DIExpression(), !3772)
  %87 = load i32, ptr %9, align 4, !dbg !3813
  %88 = icmp eq i32 %87, 0, !dbg !3814
  br i1 %88, label %89, label %112, !dbg !3815

89:                                               ; preds = %86
  %90 = load float, ptr %10, align 4, !dbg !3779
  %91 = fmul float %90, 2.550000e+02, !dbg !3816
  %92 = fptosi float %91 to i32, !dbg !3817
    #dbg_value(i32 %92, !3704, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3722)
  %93 = load float, ptr %11, align 4, !dbg !3784
  %94 = fmul float %93, 2.550000e+02, !dbg !3818
  %95 = fptosi float %94 to i32, !dbg !3819
    #dbg_value(i32 %95, !3704, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3722)
  %96 = load float, ptr %12, align 4, !dbg !3787
  %97 = fmul float %96, 2.550000e+02, !dbg !3820
  %98 = fptosi float %97 to i32, !dbg !3821
    #dbg_value(i32 %98, !3704, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3722)
  %99 = trunc i32 %92 to i8, !dbg !3822
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 1020, !dbg !3791
  store i8 %99, ptr %100, align 1, !dbg !3823
  %101 = trunc i32 %95 to i8, !dbg !3824
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 1021, !dbg !3794
  store i8 %101, ptr %102, align 1, !dbg !3825
  %103 = trunc i32 %98 to i8, !dbg !3826
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 1022, !dbg !3797
  store i8 %103, ptr %104, align 1, !dbg !3827
  %105 = getelementptr inbounds nuw i8, ptr %3, i64 1020, !dbg !3799
  %106 = load float, ptr %105, align 4, !dbg !3799
  %107 = fmul float %106, 1.280000e+02, !dbg !3800
  %108 = load float, ptr %13, align 4, !dbg !3801
  %109 = fmul float %107, %108, !dbg !3828
  %110 = fptoui float %109 to i32, !dbg !3829
  %111 = trunc i32 %110 to i8, !dbg !3830
  br label %148

112:                                              ; preds = %86
  %113 = getelementptr inbounds nuw i8, ptr %0, i64 1020, !dbg !3831
  store i8 0, ptr %113, align 1, !dbg !3833
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 1021, !dbg !3834
  store i8 0, ptr %114, align 1, !dbg !3835
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 1022, !dbg !3836
  store i8 0, ptr %115, align 1, !dbg !3837
  br label %148, !dbg !3838

116:                                              ; preds = %14
    #dbg_value(i64 255, !3705, !DIExpression(), !3722)
    #dbg_value(i32 1020, !3706, !DIExpression(), !3730)
  %117 = load i32, ptr %9, align 4, !dbg !3839
  %118 = icmp eq i32 %117, 0, !dbg !3840
  br i1 %118, label %119, label %144, !dbg !3841

119:                                              ; preds = %116
  %120 = load float, ptr %10, align 4, !dbg !3842
    #dbg_value(float %120, !3711, !DIExpression(), !3738)
  %121 = load float, ptr %11, align 4, !dbg !3843
    #dbg_value(float %121, !3714, !DIExpression(), !3738)
  %122 = load float, ptr %12, align 4, !dbg !3844
    #dbg_value(float %122, !3715, !DIExpression(), !3738)
  %123 = load float, ptr %13, align 4, !dbg !3845
    #dbg_value(float %123, !3716, !DIExpression(), !3738)
  %124 = getelementptr inbounds nuw i8, ptr %3, i64 1020, !dbg !3742
  %125 = load float, ptr %124, align 4, !dbg !3742
  %126 = fmul float %120, %125, !dbg !3743
  %127 = fmul float %126, 1.280000e+02, !dbg !3744
  %128 = fmul float %123, %127, !dbg !3846
  %129 = fptosi float %128 to i32, !dbg !3847
    #dbg_value(i32 %129, !3704, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3722)
  %130 = trunc i32 %129 to i8, !dbg !3848
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 1020, !dbg !3748
  store i8 %130, ptr %131, align 1, !dbg !3849
  %132 = fmul float %121, %125, !dbg !3750
  %133 = fmul float %132, 1.280000e+02, !dbg !3751
  %134 = fmul float %123, %133, !dbg !3850
  %135 = fptosi float %134 to i32, !dbg !3851
    #dbg_value(i32 %135, !3704, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3722)
  %136 = trunc i32 %135 to i8, !dbg !3852
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 1021, !dbg !3755
  store i8 %136, ptr %137, align 1, !dbg !3853
  %138 = fmul float %122, %125, !dbg !3757
  %139 = fmul float %138, 1.280000e+02, !dbg !3758
  %140 = fmul float %123, %139, !dbg !3854
  %141 = fptosi float %140 to i32, !dbg !3855
    #dbg_value(i32 %141, !3704, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3722)
  %142 = trunc i32 %141 to i8, !dbg !3856
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 1022, !dbg !3762
  store i8 %142, ptr %143, align 1, !dbg !3857
  br label %148

144:                                              ; preds = %116
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 1020, !dbg !3858
  store i8 0, ptr %145, align 1, !dbg !3860
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 1021, !dbg !3861
  store i8 0, ptr %146, align 1, !dbg !3862
  %147 = getelementptr inbounds nuw i8, ptr %0, i64 1022, !dbg !3863
  store i8 0, ptr %147, align 1, !dbg !3864
  br label %148, !dbg !3865

148:                                              ; preds = %119, %144, %89, %112
  %149 = phi i8 [ -128, %119 ], [ 0, %144 ], [ %111, %89 ], [ 0, %112 ]
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 1023, !dbg !3866
  store i8 %149, ptr %150, align 1, !dbg !3866
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !3867
  ret void, !dbg !3868
}

; Function Attrs: noimplicitfloat
declare !dbg !3869 dso_local void @StgCurve_Build(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDepthTint_Rebuild() local_unnamed_addr #0 !dbg !3874 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgDepthTint to ptr addrspace(271)), !3876, !DIExpression(), !3879)
    #dbg_value(i32 0, !3878, !DIExpression(), !3879)
    #dbg_value(i32 0, !3878, !DIExpression(), !3879)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgDepthTint to ptr addrspace(271)), !3876, !DIExpression(), !3879)
  %1 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgDepthTint to ptr addrspace(271)), i32 1168), align 4, !dbg !3880
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !3883
  tail call void @StgDepthTint_BuildClut(ptr noundef %2, ptr noundef nonnull @gStgDepthTint) #14, !dbg !3884
    #dbg_value(i32 1, !3878, !DIExpression(), !3879)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgDepthTint to ptr addrspace(271)), i32 1472), !3876, !DIExpression(), !3879)
  %3 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgDepthTint to ptr addrspace(271)), i32 2640), align 4, !dbg !3880
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3883
  tail call void @StgDepthTint_BuildClut(ptr noundef %4, ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgDepthTint to ptr addrspace(271)), i32 1472) to ptr)) #14, !dbg !3884
    #dbg_value(i32 2, !3878, !DIExpression(), !3879)
    #dbg_value(ptr addrspace(271) poison, !3876, !DIExpression(), !3879)
  ret void, !dbg !3885
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDepthTint_Init(i16 noundef %0) local_unnamed_addr #0 !dbg !3886 {
    #dbg_value(i16 %0, !3888, !DIExpression(), !3890)
    #dbg_value(i32 0, !3889, !DIExpression(), !3890)
  %2 = add i16 %0, 4
    #dbg_value(i64 0, !3889, !DIExpression(), !3890)
  %3 = tail call ptr @memset(ptr noundef nonnull @gStgDepthTint, i32 noundef 0, i32 noundef 1472) #13, !dbg !3891
  tail call void @GfxClut_InitPacket(ptr noundef nonnull @gStgDepthTint, i16 noundef %2) #13, !dbg !3894
    #dbg_value(i64 1, !3889, !DIExpression(), !3890)
  %4 = tail call ptr @memset(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgDepthTint, i64 1472), i32 noundef 0, i32 noundef 1472) #13, !dbg !3891
  tail call void @GfxClut_InitPacket(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gStgDepthTint, i64 1472), i16 noundef %2) #13, !dbg !3894
    #dbg_value(i64 2, !3889, !DIExpression(), !3890)
  ret void, !dbg !3895
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @StgDepthTint_Term() local_unnamed_addr #7 !dbg !3896 {
  ret void, !dbg !3897
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDepthTint_Draw() local_unnamed_addr #0 !dbg !3898 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !3906
    #dbg_assign(i1 poison, !3900, !DIExpression(), !3906, ptr %1, !DIExpression(), !3907)
  %2 = alloca float, align 4, !DIAssignID !3908
    #dbg_assign(i1 poison, !3901, !DIExpression(), !3908, ptr %2, !DIExpression(), !3907)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #15, !dbg !3909
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #15, !dbg !3910
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3911
    #dbg_value(ptr addrspace(271) %3, !3902, !DIExpression(), !3907)
    #dbg_value(i32 0, !3904, !DIExpression(), !3907)
  %4 = tail call i32 @Battle_IsSplitScreen() #13, !dbg !3912
  %5 = icmp eq i32 %4, 0, !dbg !3914
  br i1 %5, label %6, label %17, !dbg !3915

6:                                                ; preds = %0
  %7 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #13, !dbg !3916
  %8 = icmp eq i32 %7, 0, !dbg !3919
  br i1 %8, label %17, label %9, !dbg !3920

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3921
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3923
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %11) #13, !dbg !3924
    #dbg_value(i32 0, !3904, !DIExpression(), !3907)
  %12 = load float, ptr %2, align 4, !dbg !3925
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3927
  %14 = load float, ptr %13, align 4, !dbg !3927
  %15 = fcmp olt float %12, %14, !dbg !3928
  br i1 %15, label %16, label %17, !dbg !3929

16:                                               ; preds = %9
    #dbg_value(i32 1, !3904, !DIExpression(), !3907)
  br label %17, !dbg !3930

17:                                               ; preds = %6, %16, %9, %0
  %18 = phi i64 [ 0, %0 ], [ 1, %16 ], [ 0, %9 ], [ 0, %6 ], !dbg !3907
    #dbg_value(i64 %18, !3904, !DIExpression(), !3907)
  %19 = getelementptr inbounds nuw %struct.StgDepthTint, ptr @gStgDepthTint, i64 %18, !dbg !3932
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !3933
    #dbg_value(ptr addrspace(271) %20, !3903, !DIExpression(), !3907)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1440, !dbg !3934
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3934
  %23 = icmp eq i32 %22, 0, !dbg !3936
  br i1 %23, label %34, label %24, !dbg !3937

24:                                               ; preds = %17
  call void @Gfx_AddDefaultEnv() #13, !dbg !3938
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1172, !dbg !3940
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !3941
  call void @Dma_AddData(ptr noundef %26, i32 noundef 16) #13, !dbg !3942
  call void @Dma_AddTexFlush() #13, !dbg !3943
  call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #13, !dbg !3944
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1448, !dbg !3945
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !3945
  %29 = icmp eq i32 %28, 0, !dbg !3947
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1204, !dbg !3948
  %31 = load i16, ptr addrspace(271) %30, align 4, !dbg !3948
  %32 = zext i16 %31 to i32, !dbg !3948
  %33 = select i1 %29, i64 68, i64 72
  call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %32, i64 noundef %33) #13, !dbg !3948
  br label %34, !dbg !3949

34:                                               ; preds = %24, %17
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #15, !dbg !3949
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #15, !dbg !3949
  ret void, !dbg !3950
}

; Function Attrs: noimplicitfloat
declare !dbg !3951 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgDepthTint_LoadParams() local_unnamed_addr #0 !dbg !3954 {
    #dbg_value(i32 0, !3956, !DIExpression(), !3973)
  br label %1, !dbg !3974

1:                                                ; preds = %0, %87
  %2 = phi i1 [ true, %0 ], [ false, %87 ]
  %3 = phi i64 [ 0, %0 ], [ 1, %87 ]
    #dbg_value(i64 %3, !3956, !DIExpression(), !3973)
  %4 = getelementptr inbounds nuw %struct.StgDepthTint, ptr @gStgDepthTint, i64 %3, !dbg !3975
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3976
    #dbg_value(ptr addrspace(271) %5, !3957, !DIExpression(), !3977)
  %6 = trunc nuw nsw i64 %3 to i32, !dbg !3978
  %7 = tail call ptr @BtlStage_GetList40(i32 noundef %6) #13, !dbg !3978
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3979
    #dbg_value(ptr addrspace(271) %8, !3960, !DIExpression(), !3977)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3980
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1440, !dbg !3982
  br i1 %9, label %11, label %28, !dbg !3983

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1448, !dbg !3984
  store i32 1, ptr addrspace(271) %12, align 4, !dbg !3986
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !3987
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1444, !dbg !3988
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !3989
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1216, !dbg !3990
  store float 5.000000e-01, ptr addrspace(271) %14, align 4, !dbg !3991
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1220, !dbg !3992
  store float 5.000000e-01, ptr addrspace(271) %15, align 4, !dbg !3993
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1224, !dbg !3994
  store float 5.000000e-01, ptr addrspace(271) %16, align 4, !dbg !3995
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1228, !dbg !3996
  store float 1.000000e+00, ptr addrspace(271) %17, align 4, !dbg !3997
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1232, !dbg !3998
  store float 0.000000e+00, ptr addrspace(271) %18, align 4, !dbg !3999
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1236, !dbg !4000
  store float 0.000000e+00, ptr addrspace(271) %19, align 4, !dbg !4001
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1240, !dbg !4002
  store float 0.000000e+00, ptr addrspace(271) %20, align 4, !dbg !4003
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1244, !dbg !4004
  store float 1.000000e+00, ptr addrspace(271) %21, align 4, !dbg !4005
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1296, !dbg !4006
  store float 1.280000e+02, ptr addrspace(271) %22, align 4, !dbg !4007
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1300, !dbg !4008
  store float 0.000000e+00, ptr addrspace(271) %23, align 4, !dbg !4009
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1304, !dbg !4010
  store float 1.280000e+02, ptr addrspace(271) %24, align 4, !dbg !4011
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1308, !dbg !4012
  store float 1.000000e+00, ptr addrspace(271) %25, align 4, !dbg !4013
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360, !dbg !4014
  store float 2.550000e+02, ptr addrspace(271) %26, align 4, !dbg !4015
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1364, !dbg !4016
  store float 0.000000e+00, ptr addrspace(271) %27, align 4, !dbg !4017
  br label %87, !dbg !4018

28:                                               ; preds = %1
  %29 = load i32, ptr addrspace(271) %8, align 4, !dbg !4019
  %30 = and i32 %29, 1, !dbg !4021
  store i32 %30, ptr addrspace(271) %10, align 4, !dbg !4022
  %31 = load i32, ptr addrspace(271) %8, align 4, !dbg !4023
  %32 = lshr i32 %31, 1, !dbg !4024
  %33 = and i32 %32, 1, !dbg !4025
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1448, !dbg !4026
  store i32 %33, ptr addrspace(271) %34, align 4, !dbg !4027
  %35 = load i32, ptr addrspace(271) %8, align 4, !dbg !4028
  %36 = lshr i32 %35, 2, !dbg !4029
  %37 = and i32 %36, 1, !dbg !4030
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1444, !dbg !4031
  store i32 %37, ptr addrspace(271) %38, align 4, !dbg !4032
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !4033
  %40 = load i8, ptr addrspace(271) %39, align 4, !dbg !4033
  %41 = uitofp i8 %40 to float, !dbg !4034
  %42 = fdiv float %41, 2.550000e+02, !dbg !4035
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1216, !dbg !4036
  store float %42, ptr addrspace(271) %43, align 4, !dbg !4037
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5, !dbg !4038
  %45 = load i8, ptr addrspace(271) %44, align 1, !dbg !4038
  %46 = uitofp i8 %45 to float, !dbg !4039
  %47 = fdiv float %46, 2.550000e+02, !dbg !4040
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1220, !dbg !4041
  store float %47, ptr addrspace(271) %48, align 4, !dbg !4042
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 6, !dbg !4043
  %50 = load i8, ptr addrspace(271) %49, align 2, !dbg !4043
  %51 = uitofp i8 %50 to float, !dbg !4044
  %52 = fdiv float %51, 2.550000e+02, !dbg !4045
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1224, !dbg !4046
  store float %52, ptr addrspace(271) %53, align 4, !dbg !4047
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 7, !dbg !4048
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !4048
  %56 = uitofp i8 %55 to float, !dbg !4049
  %57 = fdiv float %56, 2.550000e+02, !dbg !4050
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1228, !dbg !4051
  store float %57, ptr addrspace(271) %58, align 4, !dbg !4052
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !4053
  %60 = load i8, ptr addrspace(271) %59, align 4, !dbg !4054
  %61 = uitofp i8 %60 to float, !dbg !4055
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1232, !dbg !4056
  store float %61, ptr addrspace(271) %62, align 4, !dbg !4057
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1236, !dbg !4058
  store float 0.000000e+00, ptr addrspace(271) %63, align 4, !dbg !4059
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 9, !dbg !4060
  %65 = load i8, ptr addrspace(271) %64, align 1, !dbg !4061
  %66 = uitofp i8 %65 to float, !dbg !4062
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1240, !dbg !4063
  store float %66, ptr addrspace(271) %67, align 4, !dbg !4064
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1244, !dbg !4065
  store float 1.000000e+00, ptr addrspace(271) %68, align 4, !dbg !4066
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 10, !dbg !4067
  %70 = load i8, ptr addrspace(271) %69, align 2, !dbg !4068
  %71 = uitofp i8 %70 to float, !dbg !4069
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1296, !dbg !4070
  store float %71, ptr addrspace(271) %72, align 4, !dbg !4071
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1300, !dbg !4072
  store float 0.000000e+00, ptr addrspace(271) %73, align 4, !dbg !4073
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11, !dbg !4074
  %75 = load i8, ptr addrspace(271) %74, align 1, !dbg !4075
  %76 = uitofp i8 %75 to float, !dbg !4076
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1304, !dbg !4077
  store float %76, ptr addrspace(271) %77, align 4, !dbg !4078
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1308, !dbg !4079
  store float 1.000000e+00, ptr addrspace(271) %78, align 4, !dbg !4080
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !4081
  %80 = load i8, ptr addrspace(271) %79, align 4, !dbg !4082
  %81 = uitofp i8 %80 to float, !dbg !4083
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1360, !dbg !4084
  store float %81, ptr addrspace(271) %82, align 4, !dbg !4085
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1364, !dbg !4086
  store float 0.000000e+00, ptr addrspace(271) %83, align 4, !dbg !4087
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 13, !dbg !4088
  %85 = load i8, ptr addrspace(271) %84, align 1, !dbg !4089
  %86 = uitofp i8 %85 to float, !dbg !4090
  br label %87

87:                                               ; preds = %28, %11
  %88 = phi float [ 2.550000e+02, %11 ], [ %86, %28 ], !dbg !3982
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1368, !dbg !3982
  store float %88, ptr addrspace(271) %89, align 4, !dbg !3982
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1372, !dbg !3982
  store float 1.000000e+00, ptr addrspace(271) %90, align 4, !dbg !3982
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1168, !dbg !4091
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !4091
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !4092
  tail call void @StgDepthTint_BuildClut(ptr noundef %93, ptr noundef nonnull %4) #14, !dbg !4093
    #dbg_value(i64 %3, !3956, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3973)
  br i1 %2, label %1, label %94, !dbg !4094, !llvm.loop !4095

94:                                               ; preds = %87
  ret void, !dbg !4098
}

; Function Attrs: noimplicitfloat
declare !dbg !4099 dso_local ptr @BtlStage_GetList40(i32 noundef) local_unnamed_addr #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ObjGlow_BuildClut() local_unnamed_addr #9 !dbg !4103 {
  %1 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4111
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2496, !dbg !4112
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !4112
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1168, !dbg !4113
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4114
    #dbg_value(ptr addrspace(271) %5, !4105, !DIExpression(), !4115)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2504, !dbg !4116
    #dbg_value(ptr addrspace(271) %6, !4106, !DIExpression(), !4115)
    #dbg_value(i32 0, !4107, !DIExpression(), !4115)
  br label %7, !dbg !4117

7:                                                ; preds = %0, %7
  %8 = phi i32 [ 0, %0 ], [ %23, %7 ]
    #dbg_value(i32 %8, !4107, !DIExpression(), !4115)
  %9 = and i32 %8, 231, !dbg !4118
  %10 = shl nuw nsw i32 %8, 1, !dbg !4119
  %11 = and i32 %10, 16, !dbg !4119
  %12 = or disjoint i32 %9, %11, !dbg !4120
  %13 = lshr i32 %8, 1, !dbg !4121
  %14 = and i32 %13, 8, !dbg !4121
  %15 = or disjoint i32 %12, %14, !dbg !4122
  %16 = shl nuw nsw i32 %15, 2, !dbg !4123
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %16, !dbg !4124
    #dbg_value(ptr addrspace(271) %17, !4108, !DIExpression(), !4125)
  store i8 -1, ptr addrspace(271) %17, align 1, !dbg !4126
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1, !dbg !4127
  store i8 -1, ptr addrspace(271) %18, align 1, !dbg !4128
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2, !dbg !4129
  store i8 -1, ptr addrspace(271) %19, align 1, !dbg !4130
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %8, !dbg !4131
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !4132
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 3, !dbg !4133
  store i8 %21, ptr addrspace(271) %22, align 1, !dbg !4134
  %23 = add nuw nsw i32 %8, 1, !dbg !4135
    #dbg_value(i32 %23, !4107, !DIExpression(), !4115)
  %24 = icmp eq i32 %23, 256, !dbg !4136
  br i1 %24, label %25, label %7, !dbg !4137, !llvm.loop !4138

25:                                               ; preds = %7
  ret void, !dbg !4141
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGlow_Init() local_unnamed_addr #0 !dbg !4142 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 2816, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !4143
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !4144
  store ptr addrspace(271) %2, ptr @gObjGlow, align 4, !dbg !4145
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 2816) #13, !dbg !4146
  %4 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4147
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !4148
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4149
  tail call void @GfxClut_InitPacket(ptr noundef %6, i16 noundef 16016) #13, !dbg !4150
  %7 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4151
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1280, !dbg !4151
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4152
  tail call void @GfxClut_InitPacket(ptr noundef %9, i16 noundef 16016) #13, !dbg !4153
  %10 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4154
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !4155
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2500, !dbg !4156
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !4156
  %14 = getelementptr inbounds %struct.GfxPostClut, ptr addrspace(271) %11, i32 %13, !dbg !4157
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2496, !dbg !4158
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 4, !dbg !4159
  %16 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4160
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 2500, !dbg !4161
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !4162
  %19 = xor i32 %18, 1, !dbg !4163
  store i32 %19, ptr addrspace(271) %17, align 4, !dbg !4164
  %20 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4165
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !4166
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 2500, !dbg !4167
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !4167
  %24 = getelementptr inbounds %struct.GfxPostClut, ptr addrspace(271) %21, i32 %23, !dbg !4168
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 2496, !dbg !4169
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 4, !dbg !4170
  %26 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4171
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 2496, !dbg !4173
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !4173
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1168, !dbg !4174
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !4175
    #dbg_value(ptr addrspace(271) %30, !4105, !DIExpression(), !4176)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 2504, !dbg !4177
    #dbg_value(ptr addrspace(271) %31, !4106, !DIExpression(), !4176)
    #dbg_value(i32 0, !4107, !DIExpression(), !4176)
  br label %32, !dbg !4178

32:                                               ; preds = %32, %0
  %33 = phi i32 [ 0, %0 ], [ %48, %32 ]
    #dbg_value(i32 %33, !4107, !DIExpression(), !4176)
  %34 = and i32 %33, 231, !dbg !4179
  %35 = shl nuw nsw i32 %33, 1, !dbg !4180
  %36 = and i32 %35, 16, !dbg !4180
  %37 = or disjoint i32 %34, %36, !dbg !4181
  %38 = lshr i32 %33, 1, !dbg !4182
  %39 = and i32 %38, 8, !dbg !4182
  %40 = or disjoint i32 %37, %39, !dbg !4183
  %41 = shl nuw nsw i32 %40, 2, !dbg !4184
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 %41, !dbg !4185
    #dbg_value(ptr addrspace(271) %42, !4108, !DIExpression(), !4186)
  store i8 -1, ptr addrspace(271) %42, align 1, !dbg !4187
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 1, !dbg !4188
  store i8 -1, ptr addrspace(271) %43, align 1, !dbg !4189
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 2, !dbg !4190
  store i8 -1, ptr addrspace(271) %44, align 1, !dbg !4191
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 %33, !dbg !4192
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !4193
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 3, !dbg !4194
  store i8 %46, ptr addrspace(271) %47, align 1, !dbg !4195
  %48 = add nuw nsw i32 %33, 1, !dbg !4196
    #dbg_value(i32 %48, !4107, !DIExpression(), !4176)
  %49 = icmp eq i32 %48, 256, !dbg !4197
  br i1 %49, label %50, label %32, !dbg !4198, !llvm.loop !4199

50:                                               ; preds = %32
  ret void, !dbg !4202
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGlow_Term() local_unnamed_addr #0 !dbg !4203 {
  %1 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4204
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !4204
  tail call void @Heap_Free(ptr noundef %2) #13, !dbg !4205
  store ptr addrspace(271) null, ptr @gObjGlow, align 4, !dbg !4206
  ret void, !dbg !4207
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ObjGlow_SetAlphaTable(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 !dbg !4208 {
    #dbg_value(ptr %0, !4218, !DIExpression(), !4219)
  %2 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4220
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2504, !dbg !4221
  %p32fix.3 = addrspacecast ptr addrspace(271) %3 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(256) %p32fix.3, ptr noundef nonnull align 1 dereferenceable(256) %0, i64 256, i1 false), !dbg !4222
  ret void, !dbg !4223
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGlow_Draw() local_unnamed_addr #0 !dbg !4224 {
  %1 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4225
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2496, !dbg !4227
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !4227
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1168, !dbg !4228
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !4229
    #dbg_value(ptr addrspace(271) %5, !4105, !DIExpression(), !4230)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2504, !dbg !4231
    #dbg_value(ptr addrspace(271) %6, !4106, !DIExpression(), !4230)
    #dbg_value(i32 0, !4107, !DIExpression(), !4230)
  br label %7, !dbg !4232

7:                                                ; preds = %7, %0
  %8 = phi i32 [ 0, %0 ], [ %23, %7 ]
    #dbg_value(i32 %8, !4107, !DIExpression(), !4230)
  %9 = and i32 %8, 231, !dbg !4233
  %10 = shl nuw nsw i32 %8, 1, !dbg !4234
  %11 = and i32 %10, 16, !dbg !4234
  %12 = or disjoint i32 %9, %11, !dbg !4235
  %13 = lshr i32 %8, 1, !dbg !4236
  %14 = and i32 %13, 8, !dbg !4236
  %15 = or disjoint i32 %12, %14, !dbg !4237
  %16 = shl nuw nsw i32 %15, 2, !dbg !4238
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %16, !dbg !4239
    #dbg_value(ptr addrspace(271) %17, !4108, !DIExpression(), !4240)
  store i8 -1, ptr addrspace(271) %17, align 1, !dbg !4241
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1, !dbg !4242
  store i8 -1, ptr addrspace(271) %18, align 1, !dbg !4243
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2, !dbg !4244
  store i8 -1, ptr addrspace(271) %19, align 1, !dbg !4245
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %8, !dbg !4246
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !4247
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 3, !dbg !4248
  store i8 %21, ptr addrspace(271) %22, align 1, !dbg !4249
  %23 = add nuw nsw i32 %8, 1, !dbg !4250
    #dbg_value(i32 %23, !4107, !DIExpression(), !4230)
  %24 = icmp eq i32 %23, 256, !dbg !4251
  br i1 %24, label %25, label %7, !dbg !4252, !llvm.loop !4253

25:                                               ; preds = %7
  %26 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4256
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 2496, !dbg !4257
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !4257
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1172, !dbg !4258
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !4256
  tail call void @Dma_AddData(ptr noundef %30, i32 noundef 16) #13, !dbg !4259
  tail call void @Dma_AddTexFlush() #13, !dbg !4260
  %31 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !4261
  %32 = and i32 %31, 1, !dbg !4262
  %33 = icmp eq i32 %32, 0, !dbg !4263
  %34 = select i1 %33, i32 112, i32 0, !dbg !4263
  tail call void @Dma_AddFrame(i32 noundef %34, i32 noundef 8, i32 noundef 16777215) #13, !dbg !4264
  %35 = load ptr addrspace(271), ptr @gObjGlow, align 4, !dbg !4265
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 2496, !dbg !4266
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !4266
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1204, !dbg !4267
  %39 = load i16, ptr addrspace(271) %38, align 4, !dbg !4267
  %40 = zext i16 %39 to i32, !dbg !4265
  tail call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %40, i64 noundef 68) #13, !dbg !4268
  %41 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !4269
  %42 = and i32 %41, 1, !dbg !4270
  %43 = icmp eq i32 %42, 0, !dbg !4271
  %44 = select i1 %43, i32 112, i32 0, !dbg !4271
  tail call void @Dma_AddFrame(i32 noundef %44, i32 noundef 8, i32 noundef 0) #13, !dbg !4272
  tail call void @GfxPost_DrawGlow(i32 noundef 10, i32 noundef -2139062144, i32 noundef -2139062144) #14, !dbg !4273
  ret void, !dbg !4274
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @GfxPost_InitNop() local_unnamed_addr #7 !dbg !4275 {
  ret void, !dbg !4276
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @GfxPost_TermNop() local_unnamed_addr #7 !dbg !4277 {
  ret void, !dbg !4278
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @GfxPost_Nop106C70() local_unnamed_addr #7 !dbg !4279 {
  ret void, !dbg !4280
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @GfxPost_Stub106C78() local_unnamed_addr #7 !dbg !4281 {
  ret i32 0, !dbg !4282
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @GfxPostQuad_SetColor(ptr noundef writeonly captures(none) initializes((0, 16)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #5 !dbg !4283 {
    #dbg_value(ptr %0, !4287, !DIExpression(), !4292)
    #dbg_value(i32 %1, !4288, !DIExpression(), !4292)
    #dbg_value(i32 %2, !4289, !DIExpression(), !4292)
    #dbg_value(i32 %3, !4290, !DIExpression(), !4292)
    #dbg_value(i32 %4, !4291, !DIExpression(), !4292)
  store i32 %1, ptr %0, align 4, !dbg !4293
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4294
  store i32 %2, ptr %6, align 4, !dbg !4295
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4296
  store i32 %3, ptr %7, align 4, !dbg !4297
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4298
  store i32 %4, ptr %8, align 4, !dbg !4299
  ret void, !dbg !4300
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #12

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #13 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #15 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!43, !44, !45, !46, !47, !48, !49}
!llvm.ident = !{!50}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!1 = distinct !DIGlobalVariable(name: "sStoryFocusBlurDraw", scope: !2, file: !17, line: 128, type: !42, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !40, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/build/gen/src/src/sys/gfxm_a.c", directory: "/src")
!4 = !{!5, !15, !32, !34, !36, !38, !39}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !7, line: 13, baseType: !8)
!7 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !7, line: 8, size: 128, elements: !9)
!9 = !{!10, !12, !13, !14}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !8, file: !7, line: 9, baseType: !11, size: 32)
!11 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !8, file: !7, line: 10, baseType: !11, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !8, file: !7, line: 11, baseType: !11, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !8, file: !7, line: 12, baseType: !11, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPanBlurViewF", file: !17, line: 254, baseType: !18)
!17 = !DIFile(filename: "port/build/gen/src/src/sys/gfxm_a.c", directory: "/src")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPanBlurViewF", file: !17, line: 251, size: 2176, elements: !19)
!19 = !{!20, !27}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !18, file: !17, line: 252, baseType: !21, size: 1408)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1408, elements: !25)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !23, line: 14, baseType: !24)
!23 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!24 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!25 = !{!26}
!26 = !DISubrange(count: 176)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !18, file: !17, line: 253, baseType: !28, size: 768, offset: 1408)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 768, elements: !30)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !23, line: 21, baseType: !11)
!30 = !{!31}
!31 = !DISubrange(count: 24)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !23, line: 20, baseType: !33)
!33 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !23, line: 19, baseType: !35)
!35 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !23, line: 18, baseType: !37)
!37 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!40 = !{!41}
!41 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!42 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!43 = !{i32 7, !"Dwarf Version", i32 4}
!44 = !{i32 2, !"Debug Info Version", i32 3}
!45 = !{i32 1, !"wchar_size", i32 2}
!46 = !{i32 8, !"PIC Level", i32 2}
!47 = !{i32 7, !"uwtable", i32 2}
!48 = !{i32 1, !"MaxTLSAlign", i32 65536}
!49 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!50 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!51 = distinct !DISubprogram(name: "StgPanBlur_Init", scope: !17, file: !17, line: 90, type: !52, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !55, keyInstructions: true)
!52 = !DISubroutineType(types: !53)
!53 = !{null, !54}
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !23, line: 17, baseType: !42)
!55 = !{!56}
!56 = !DILocalVariable(name: "cbp", arg: 1, scope: !51, file: !17, line: 90, type: !54)
!57 = !DILocation(line: 0, scope: !51)
!58 = !DILocation(line: 91, column: 19, scope: !51, atomGroup: 1, atomRank: 3)
!59 = !DILocation(line: 91, column: 19, scope: !51, atomGroup: 1, atomRank: 2)
!60 = !DILocation(line: 91, column: 17, scope: !51, atomGroup: 1, atomRank: 1)
!61 = !DILocation(line: 92, column: 5, scope: !51)
!62 = !DILocation(line: 93, column: 25, scope: !51)
!63 = !DILocation(line: 93, column: 24, scope: !51)
!64 = !DILocation(line: 93, column: 43, scope: !51)
!65 = !DILocation(line: 93, column: 5, scope: !51)
!66 = !DILocation(line: 94, column: 26, scope: !51)
!67 = !DILocation(line: 94, column: 43, scope: !51)
!68 = !DILocalVariable(name: "clut", arg: 1, scope: !69, file: !17, line: 200, type: !72)
!69 = distinct !DISubprogram(name: "StgPanBlur_BuildClut", scope: !17, file: !17, line: 200, type: !70, scopeLine: 200, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !73, keyInstructions: true)
!70 = !DISubroutineType(types: !71)
!71 = !{null, !72}
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!73 = !{!68, !74, !75, !78}
!74 = !DILocalVariable(name: "i", scope: !69, file: !17, line: 201, type: !54)
!75 = !DILocalVariable(name: "e", scope: !76, file: !17, line: 204, type: !39)
!76 = distinct !DILexicalBlock(scope: !77, file: !17, line: 203, column: 33)
!77 = distinct !DILexicalBlock(scope: !69, file: !17, line: 203, column: 5)
!78 = !DILocalVariable(name: "a", scope: !76, file: !17, line: 205, type: !54)
!79 = !DILocation(line: 0, scope: !69, inlinedAt: !80)
!80 = distinct !DILocation(line: 94, column: 5, scope: !51)
!81 = !DILocation(line: 203, column: 5, scope: !69, inlinedAt: !80, atomGroup: 425, atomRank: 1)
!82 = !DILocation(line: 204, column: 46, scope: !76, inlinedAt: !80)
!83 = !DILocation(line: 204, column: 67, scope: !76, inlinedAt: !80)
!84 = !DILocation(line: 204, column: 54, scope: !76, inlinedAt: !80)
!85 = !DILocation(line: 204, column: 89, scope: !76, inlinedAt: !80)
!86 = !DILocation(line: 204, column: 73, scope: !76, inlinedAt: !80)
!87 = !DILocation(line: 204, column: 96, scope: !76, inlinedAt: !80)
!88 = !DILocation(line: 204, column: 38, scope: !76, inlinedAt: !80)
!89 = !DILocation(line: 204, column: 38, scope: !76, inlinedAt: !80, atomGroup: 4, atomRank: 3)
!90 = !DILocation(line: 204, column: 33, scope: !76, inlinedAt: !80, atomGroup: 4, atomRank: 2)
!91 = !DILocation(line: 0, scope: !76, inlinedAt: !80)
!92 = !DILocation(line: 207, column: 14, scope: !76, inlinedAt: !80, atomGroup: 5, atomRank: 1)
!93 = !DILocation(line: 208, column: 9, scope: !76, inlinedAt: !80)
!94 = !DILocation(line: 208, column: 14, scope: !76, inlinedAt: !80, atomGroup: 6, atomRank: 1)
!95 = !DILocation(line: 209, column: 9, scope: !76, inlinedAt: !80)
!96 = !DILocation(line: 209, column: 14, scope: !76, inlinedAt: !80, atomGroup: 7, atomRank: 1)
!97 = !DILocation(line: 214, column: 20, scope: !98, inlinedAt: !80, atomGroup: 11, atomRank: 2)
!98 = distinct !DILexicalBlock(scope: !99, file: !17, line: 213, column: 16)
!99 = distinct !DILexicalBlock(scope: !76, file: !17, line: 211, column: 13)
!100 = !DILocation(line: 214, column: 13, scope: !98, inlinedAt: !80)
!101 = !DILocation(line: 214, column: 18, scope: !98, inlinedAt: !80, atomGroup: 11, atomRank: 1)
!102 = !DILocation(line: 203, column: 29, scope: !77, inlinedAt: !80, atomGroup: 12, atomRank: 2)
!103 = !DILocation(line: 203, column: 19, scope: !77, inlinedAt: !80, atomGroup: 2, atomRank: 1)
!104 = !DILocation(line: 203, column: 5, scope: !69, inlinedAt: !80, atomGroup: 3, atomRank: 1)
!105 = distinct !{!105, !106, !107}
!106 = !DILocation(line: 203, column: 5, scope: !69, inlinedAt: !80)
!107 = !DILocation(line: 216, column: 5, scope: !69, inlinedAt: !80)
!108 = !DILocation(line: 95, column: 5, scope: !51)
!109 = !DILocation(line: 95, column: 26, scope: !51)
!110 = !DILocation(line: 95, column: 35, scope: !51, atomGroup: 2, atomRank: 1)
!111 = !DILocation(line: 96, column: 5, scope: !51)
!112 = !DILocation(line: 96, column: 26, scope: !51)
!113 = !DILocation(line: 96, column: 35, scope: !51, atomGroup: 3, atomRank: 1)
!114 = !DILocation(line: 97, column: 5, scope: !51)
!115 = !DILocation(line: 97, column: 26, scope: !51)
!116 = !DILocation(line: 97, column: 32, scope: !51, atomGroup: 4, atomRank: 1)
!117 = !DILocation(line: 98, column: 5, scope: !51)
!118 = !DILocation(line: 98, column: 26, scope: !51)
!119 = !DILocation(line: 98, column: 32, scope: !51, atomGroup: 5, atomRank: 1)
!120 = !DILocation(line: 99, column: 9, scope: !121)
!121 = distinct !DILexicalBlock(scope: !51, file: !17, line: 99, column: 9)
!122 = !DILocation(line: 99, column: 9, scope: !121, atomGroup: 6, atomRank: 2)
!123 = !DILocation(line: 0, scope: !121)
!124 = !DILocation(line: 120, column: 1, scope: !51, atomGroup: 25, atomRank: 1)
!125 = !DISubprogram(name: "Heap_Alloc", scope: !126, file: !126, line: 23, type: !127, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!126 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!127 = !DISubroutineType(types: !128)
!128 = !{!129, !54, !36, !54, !54}
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!130 = !DISubprogram(name: "memset", scope: !17, file: !17, line: 19, type: !131, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!131 = !DISubroutineType(types: !132)
!132 = !{!129, !129, !54, !36}
!133 = !DISubprogram(name: "GfxClut_InitPacket", scope: !17, file: !17, line: 30, type: !134, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!134 = !DISubroutineType(types: !135)
!135 = !{null, !136, !151}
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !137, size: 64)
!137 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxPostClut", file: !138, line: 32, baseType: !139)
!138 = !DIFile(filename: "include/sys/gfxm_a.h", directory: "/src")
!139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxPostClut", file: !138, line: 26, size: 9728, elements: !140)
!140 = !{!141, !145, !146, !150, !153}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "packet", scope: !139, file: !138, line: 27, baseType: !142, size: 9344)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 9344, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 1168)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !139, file: !138, line: 28, baseType: !39, size: 32, offset: 9344)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "upload", scope: !139, file: !138, line: 29, baseType: !147, size: 256, offset: 9376)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 256, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 32)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !139, file: !138, line: 30, baseType: !151, size: 16, offset: 9632)
!151 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !23, line: 16, baseType: !152)
!152 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "pad4B6", scope: !139, file: !138, line: 31, baseType: !154, size: 80, offset: 9648)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 80, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 10)
!157 = !DILocation(line: 0, scope: !69)
!158 = !DILocation(line: 203, column: 5, scope: !69, atomGroup: 425, atomRank: 1)
!159 = !DILocation(line: 204, column: 46, scope: !76)
!160 = !DILocation(line: 204, column: 67, scope: !76)
!161 = !DILocation(line: 204, column: 54, scope: !76)
!162 = !DILocation(line: 204, column: 89, scope: !76)
!163 = !DILocation(line: 204, column: 73, scope: !76)
!164 = !DILocation(line: 204, column: 96, scope: !76)
!165 = !DILocation(line: 204, column: 38, scope: !76)
!166 = !DILocation(line: 204, column: 38, scope: !76, atomGroup: 4, atomRank: 3)
!167 = !DILocation(line: 204, column: 33, scope: !76, atomGroup: 4, atomRank: 2)
!168 = !DILocation(line: 0, scope: !76)
!169 = !DILocation(line: 207, column: 14, scope: !76, atomGroup: 5, atomRank: 1)
!170 = !DILocation(line: 208, column: 9, scope: !76)
!171 = !DILocation(line: 208, column: 14, scope: !76, atomGroup: 6, atomRank: 1)
!172 = !DILocation(line: 209, column: 9, scope: !76)
!173 = !DILocation(line: 209, column: 14, scope: !76, atomGroup: 7, atomRank: 1)
!174 = !DILocation(line: 214, column: 20, scope: !98, atomGroup: 11, atomRank: 2)
!175 = !DILocation(line: 214, column: 13, scope: !98)
!176 = !DILocation(line: 214, column: 18, scope: !98, atomGroup: 11, atomRank: 1)
!177 = !DILocation(line: 203, column: 29, scope: !77, atomGroup: 12, atomRank: 2)
!178 = !DILocation(line: 203, column: 19, scope: !77, atomGroup: 2, atomRank: 1)
!179 = !DILocation(line: 203, column: 5, scope: !69, atomGroup: 3, atomRank: 1)
!180 = distinct !{!180, !181, !182}
!181 = !DILocation(line: 203, column: 5, scope: !69)
!182 = !DILocation(line: 216, column: 5, scope: !69)
!183 = !DILocation(line: 217, column: 1, scope: !69, atomGroup: 14, atomRank: 1)
!184 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !185, file: !185, line: 269, type: !186, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!185 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!186 = !DISubroutineType(types: !187)
!187 = !{!54}
!188 = distinct !DISubprogram(name: "StgPanBlur_Draw", scope: !17, file: !17, line: 130, type: !189, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !191, keyInstructions: true)
!189 = !DISubroutineType(types: !190)
!190 = !{null}
!191 = !{!192, !193, !194, !234}
!192 = !DILocalVariable(name: "on0", scope: !188, file: !17, line: 131, type: !54)
!193 = !DILocalVariable(name: "on1", scope: !188, file: !17, line: 132, type: !54)
!194 = !DILocalVariable(name: "saved", scope: !195, file: !17, line: 136, type: !198)
!195 = distinct !DILexicalBlock(scope: !196, file: !17, line: 135, column: 86)
!196 = distinct !DILexicalBlock(scope: !197, file: !17, line: 135, column: 9)
!197 = distinct !DILexicalBlock(scope: !188, file: !17, line: 134, column: 5)
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPanBlurView", file: !138, line: 71, baseType: !199)
!199 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPanBlurView", file: !138, line: 57, size: 2176, elements: !200)
!200 = !{!201, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !223}
!201 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !199, file: !138, line: 58, baseType: !202, size: 512)
!202 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !7, line: 27, baseType: !203)
!203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !7, line: 25, size: 512, elements: !204)
!204 = !{!205}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !203, file: !7, line: 26, baseType: !206, size: 512)
!206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 512, elements: !207)
!207 = !{!208, !208}
!208 = !DISubrange(count: 4)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !199, file: !138, line: 59, baseType: !202, size: 512, offset: 512)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "maxAlpha", scope: !199, file: !138, line: 60, baseType: !29, size: 32, offset: 1024)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "strength", scope: !199, file: !138, line: 61, baseType: !29, size: 32, offset: 1056)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !199, file: !138, line: 62, baseType: !29, size: 32, offset: 1088)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !199, file: !138, line: 63, baseType: !54, size: 32, offset: 1120)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !199, file: !138, line: 64, baseType: !54, size: 32, offset: 1152)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !199, file: !138, line: 65, baseType: !54, size: 32, offset: 1184)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !199, file: !138, line: 66, baseType: !54, size: 32, offset: 1216)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !199, file: !138, line: 67, baseType: !54, size: 32, offset: 1248)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !199, file: !138, line: 68, baseType: !54, size: 32, offset: 1280)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "padA4", scope: !199, file: !138, line: 69, baseType: !220, size: 96, offset: 1312)
!220 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !221)
!221 = !{!222}
!222 = !DISubrange(count: 12)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !199, file: !138, line: 70, baseType: !224, size: 768, offset: 1408)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !225, size: 768, elements: !232)
!225 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgPanBlurLayer", file: !138, line: 54, baseType: !226)
!226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgPanBlurLayer", file: !138, line: 49, size: 384, elements: !227)
!227 = !{!228, !229, !230, !231}
!228 = !DIDerivedType(tag: DW_TAG_member, name: "ofs", scope: !226, file: !138, line: 50, baseType: !6, size: 128)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !226, file: !138, line: 51, baseType: !6, size: 128, offset: 128)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !226, file: !138, line: 52, baseType: !29, size: 32, offset: 256)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "pad24", scope: !226, file: !138, line: 53, baseType: !220, size: 96, offset: 288)
!232 = !{!233}
!233 = !DISubrange(count: 2)
!234 = !DILocalVariable(name: "k", scope: !195, file: !17, line: 136, type: !42)
!235 = distinct !DIAssignID()
!236 = !DILocation(line: 0, scope: !195)
!237 = !DILocation(line: 0, scope: !188)
!238 = !DILocation(line: 135, column: 9, scope: !196)
!239 = !DILocation(line: 135, column: 9, scope: !196, atomGroup: 3, atomRank: 2)
!240 = !DILocation(line: 135, column: 20, scope: !196, atomGroup: 3, atomRank: 1)
!241 = !DILocation(line: 135, column: 22, scope: !196)
!242 = !DILocation(line: 135, column: 22, scope: !196, atomGroup: 4, atomRank: 2)
!243 = !DILocation(line: 135, column: 43, scope: !196, atomGroup: 4, atomRank: 1)
!244 = !DILocation(line: 135, column: 46, scope: !196)
!245 = !DILocation(line: 135, column: 46, scope: !196, atomGroup: 5, atomRank: 2)
!246 = !DILocation(line: 135, column: 60, scope: !196, atomGroup: 5, atomRank: 1)
!247 = !DILocation(line: 135, column: 63, scope: !196)
!248 = !DILocation(line: 135, column: 63, scope: !196, atomGroup: 6, atomRank: 2)
!249 = !DILocation(line: 135, column: 60, scope: !196, atomGroup: 6, atomRank: 1)
!250 = !DILocation(line: 136, column: 7, scope: !195)
!251 = !DILocation(line: 136, column: 28, scope: !195)
!252 = !DILocation(line: 136, column: 41, scope: !195)
!253 = !DILocation(line: 136, column: 28, scope: !195, atomGroup: 7, atomRank: 1)
!254 = distinct !DIAssignID()
!255 = !DILocation(line: 137, column: 28, scope: !195)
!256 = !DILocation(line: 137, column: 36, scope: !195, atomGroup: 8, atomRank: 1)
!257 = !DILocation(line: 138, column: 24, scope: !258)
!258 = distinct !DILexicalBlock(scope: !259, file: !17, line: 138, column: 23)
!259 = distinct !DILexicalBlock(scope: !195, file: !17, line: 138, column: 7)
!260 = !DILocation(line: 138, column: 45, scope: !258)
!261 = !DILocation(line: 138, column: 59, scope: !258, atomGroup: 12, atomRank: 1)
!262 = !DILocation(line: 138, column: 93, scope: !258)
!263 = !DILocation(line: 138, column: 127, scope: !258)
!264 = !DILocation(line: 138, column: 128, scope: !258, atomGroup: 13, atomRank: 1)
!265 = !DILocation(line: 139, column: 8, scope: !258)
!266 = !DILocation(line: 139, column: 44, scope: !258)
!267 = !DILocation(line: 139, column: 45, scope: !258, atomGroup: 14, atomRank: 1)
!268 = !DILocation(line: 138, column: 59, scope: !258, atomGroup: 474, atomRank: 1)
!269 = !DILocation(line: 138, column: 128, scope: !258, atomGroup: 475, atomRank: 1)
!270 = !DILocation(line: 139, column: 45, scope: !258, atomGroup: 476, atomRank: 1)
!271 = !DILocation(line: 140, column: 7, scope: !195)
!272 = !DILocation(line: 140, column: 27, scope: !195)
!273 = !DILocation(line: 140, column: 59, scope: !195)
!274 = !DILocation(line: 140, column: 76, scope: !195)
!275 = !DILocation(line: 140, column: 47, scope: !195)
!276 = !DILocation(line: 140, column: 89, scope: !195)
!277 = !DILocation(line: 141, column: 26, scope: !195)
!278 = !DILocation(line: 141, column: 31, scope: !195)
!279 = !DILocation(line: 141, column: 20, scope: !195)
!280 = !DILocation(line: 141, column: 7, scope: !195)
!281 = !DILocation(line: 142, column: 38, scope: !195)
!282 = !DILocation(line: 142, column: 55, scope: !195)
!283 = !DILocation(line: 142, column: 7, scope: !195)
!284 = !DILocation(line: 142, column: 65, scope: !195)
!285 = !DILocation(line: 143, column: 26, scope: !195, atomGroup: 17, atomRank: 1)
!286 = !DILocation(line: 143, column: 50, scope: !195)
!287 = !DILocation(line: 143, column: 63, scope: !195)
!288 = !DILocation(line: 143, column: 49, scope: !195)
!289 = !DILocation(line: 143, column: 29, scope: !195)
!290 = !DILocation(line: 143, column: 93, scope: !195, atomGroup: 18, atomRank: 1)
!291 = !DILocation(line: 606, column: 9, scope: !292, inlinedAt: !295, atomGroup: 1, atomRank: 3)
!292 = distinct !DISubprogram(name: "StgPanBlur_RestoreEnv", scope: !17, file: !17, line: 603, type: !189, scopeLine: 603, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !293, keyInstructions: true)
!293 = !{!294}
!294 = !DILocalVariable(name: "p", scope: !292, file: !17, line: 604, type: !38)
!295 = distinct !DILocation(line: 144, column: 7, scope: !195)
!296 = !DILocation(line: 606, column: 9, scope: !292, inlinedAt: !295, atomGroup: 1, atomRank: 2)
!297 = !DILocation(line: 0, scope: !292, inlinedAt: !295)
!298 = !DILocation(line: 607, column: 10, scope: !292, inlinedAt: !295, atomGroup: 2, atomRank: 1)
!299 = !DILocation(line: 608, column: 5, scope: !292, inlinedAt: !295)
!300 = !DILocation(line: 608, column: 10, scope: !292, inlinedAt: !295, atomGroup: 3, atomRank: 1)
!301 = !DILocation(line: 609, column: 7, scope: !292, inlinedAt: !295, atomGroup: 4, atomRank: 2)
!302 = !DILocation(line: 610, column: 19, scope: !292, inlinedAt: !295)
!303 = !DILocation(line: 610, column: 25, scope: !292, inlinedAt: !295)
!304 = !DILocation(line: 610, column: 12, scope: !292, inlinedAt: !295)
!305 = !DILocation(line: 610, column: 12, scope: !292, inlinedAt: !295, atomGroup: 5, atomRank: 3)
!306 = !DILocation(line: 610, column: 10, scope: !292, inlinedAt: !295, atomGroup: 5, atomRank: 1)
!307 = !DILocation(line: 611, column: 5, scope: !292, inlinedAt: !295)
!308 = !DILocation(line: 611, column: 10, scope: !292, inlinedAt: !295, atomGroup: 6, atomRank: 1)
!309 = !DILocation(line: 612, column: 7, scope: !292, inlinedAt: !295, atomGroup: 7, atomRank: 2)
!310 = !DILocation(line: 613, column: 10, scope: !292, inlinedAt: !295, atomGroup: 8, atomRank: 1)
!311 = !DILocation(line: 614, column: 5, scope: !292, inlinedAt: !295)
!312 = !DILocation(line: 614, column: 10, scope: !292, inlinedAt: !295, atomGroup: 9, atomRank: 1)
!313 = !DILocation(line: 615, column: 7, scope: !292, inlinedAt: !295, atomGroup: 10, atomRank: 2)
!314 = !DILocation(line: 616, column: 10, scope: !292, inlinedAt: !295, atomGroup: 11, atomRank: 1)
!315 = !DILocation(line: 617, column: 5, scope: !292, inlinedAt: !295)
!316 = !DILocation(line: 617, column: 10, scope: !292, inlinedAt: !295, atomGroup: 12, atomRank: 1)
!317 = !DILocation(line: 618, column: 7, scope: !292, inlinedAt: !295, atomGroup: 13, atomRank: 2)
!318 = !DILocation(line: 619, column: 10, scope: !292, inlinedAt: !295, atomGroup: 14, atomRank: 1)
!319 = !DILocation(line: 620, column: 5, scope: !292, inlinedAt: !295)
!320 = !DILocation(line: 620, column: 10, scope: !292, inlinedAt: !295, atomGroup: 15, atomRank: 1)
!321 = !DILocation(line: 621, column: 7, scope: !292, inlinedAt: !295, atomGroup: 16, atomRank: 2)
!322 = !DILocation(line: 622, column: 10, scope: !292, inlinedAt: !295, atomGroup: 17, atomRank: 1)
!323 = !DILocation(line: 623, column: 5, scope: !292, inlinedAt: !295)
!324 = !DILocation(line: 623, column: 10, scope: !292, inlinedAt: !295, atomGroup: 18, atomRank: 1)
!325 = !DILocation(line: 624, column: 7, scope: !292, inlinedAt: !295, atomGroup: 19, atomRank: 2)
!326 = !DILocation(line: 625, column: 10, scope: !292, inlinedAt: !295, atomGroup: 20, atomRank: 1)
!327 = !DILocation(line: 626, column: 5, scope: !292, inlinedAt: !295)
!328 = !DILocation(line: 626, column: 10, scope: !292, inlinedAt: !295, atomGroup: 21, atomRank: 1)
!329 = !DILocation(line: 627, column: 7, scope: !292, inlinedAt: !295, atomGroup: 22, atomRank: 2)
!330 = !DILocation(line: 628, column: 19, scope: !292, inlinedAt: !295)
!331 = !DILocation(line: 628, column: 5, scope: !292, inlinedAt: !295)
!332 = !DILocation(line: 144, column: 31, scope: !195)
!333 = !DILocation(line: 144, column: 44, scope: !195)
!334 = !DILocation(line: 144, column: 52, scope: !195, atomGroup: 19, atomRank: 1)
!335 = !DILocation(line: 145, column: 6, scope: !196)
!336 = !DILocation(line: 147, column: 5, scope: !188)
!337 = !DILocation(line: 148, column: 5, scope: !188)
!338 = !DILocation(line: 149, column: 9, scope: !339)
!339 = distinct !DILexicalBlock(scope: !188, file: !17, line: 149, column: 9)
!340 = !DILocation(line: 149, column: 9, scope: !339, atomGroup: 21, atomRank: 2)
!341 = !DILocation(line: 0, scope: !339)
!342 = !DILocation(line: 149, column: 9, scope: !339, atomGroup: 21, atomRank: 1)
!343 = !DILocation(line: 150, column: 13, scope: !344, atomGroup: 22, atomRank: 1)
!344 = distinct !DILexicalBlock(scope: !345, file: !17, line: 150, column: 13)
!345 = distinct !DILexicalBlock(scope: !339, file: !17, line: 149, column: 33)
!346 = !DILocation(line: 151, column: 42, scope: !347)
!347 = distinct !DILexicalBlock(scope: !344, file: !17, line: 150, column: 49)
!348 = !DILocation(line: 151, column: 55, scope: !347)
!349 = !DILocation(line: 151, column: 41, scope: !347)
!350 = !DILocation(line: 151, column: 19, scope: !347, atomGroup: 23, atomRank: 2)
!351 = !DILocation(line: 152, column: 42, scope: !347)
!352 = !DILocation(line: 152, column: 41, scope: !347)
!353 = !DILocation(line: 152, column: 19, scope: !347, atomGroup: 24, atomRank: 2)
!354 = !DILocation(line: 159, column: 17, scope: !355, atomGroup: 28, atomRank: 2)
!355 = distinct !DILexicalBlock(scope: !345, file: !17, line: 159, column: 13)
!356 = !DILocation(line: 153, column: 9, scope: !347)
!357 = !DILocation(line: 155, column: 13, scope: !358)
!358 = distinct !DILexicalBlock(scope: !345, file: !17, line: 155, column: 13)
!359 = !DILocation(line: 155, column: 13, scope: !358, atomGroup: 25, atomRank: 2)
!360 = !DILocation(line: 159, column: 22, scope: !355, atomGroup: 28, atomRank: 1)
!361 = !DILocation(line: 160, column: 25, scope: !362)
!362 = distinct !DILexicalBlock(scope: !355, file: !17, line: 159, column: 35)
!363 = !DILocation(line: 160, column: 42, scope: !362)
!364 = !DILocation(line: 160, column: 13, scope: !362)
!365 = !DILocation(line: 161, column: 13, scope: !362)
!366 = !DILocation(line: 162, column: 32, scope: !362)
!367 = !DILocation(line: 162, column: 38, scope: !362)
!368 = !DILocation(line: 162, column: 26, scope: !362)
!369 = !DILocation(line: 162, column: 13, scope: !362)
!370 = !DILocation(line: 163, column: 46, scope: !362)
!371 = !DILocation(line: 163, column: 63, scope: !362)
!372 = !DILocation(line: 163, column: 13, scope: !362)
!373 = !DILocation(line: 164, column: 13, scope: !362)
!374 = !DILocation(line: 165, column: 21, scope: !375, atomGroup: 30, atomRank: 1)
!375 = distinct !DILexicalBlock(scope: !362, file: !17, line: 165, column: 17)
!376 = !DILocation(line: 166, column: 38, scope: !377)
!377 = distinct !DILexicalBlock(scope: !375, file: !17, line: 165, column: 27)
!378 = !DILocation(line: 166, column: 51, scope: !377)
!379 = !DILocation(line: 166, column: 37, scope: !377)
!380 = !DILocation(line: 166, column: 73, scope: !377)
!381 = !DILocation(line: 166, column: 17, scope: !377)
!382 = !DILocation(line: 167, column: 13, scope: !377)
!383 = !DILocation(line: 168, column: 21, scope: !384, atomGroup: 31, atomRank: 1)
!384 = distinct !DILexicalBlock(scope: !362, file: !17, line: 168, column: 17)
!385 = !DILocation(line: 169, column: 38, scope: !386)
!386 = distinct !DILexicalBlock(scope: !384, file: !17, line: 168, column: 27)
!387 = !DILocation(line: 169, column: 37, scope: !386)
!388 = !DILocation(line: 169, column: 73, scope: !386)
!389 = !DILocation(line: 169, column: 17, scope: !386)
!390 = !DILocation(line: 170, column: 13, scope: !386)
!391 = !DILocation(line: 606, column: 9, scope: !292, inlinedAt: !392, atomGroup: 1, atomRank: 3)
!392 = distinct !DILocation(line: 171, column: 13, scope: !362)
!393 = !DILocation(line: 606, column: 9, scope: !292, inlinedAt: !392, atomGroup: 1, atomRank: 2)
!394 = !DILocation(line: 0, scope: !292, inlinedAt: !392)
!395 = !DILocation(line: 607, column: 10, scope: !292, inlinedAt: !392, atomGroup: 2, atomRank: 1)
!396 = !DILocation(line: 608, column: 5, scope: !292, inlinedAt: !392)
!397 = !DILocation(line: 608, column: 10, scope: !292, inlinedAt: !392, atomGroup: 3, atomRank: 1)
!398 = !DILocation(line: 609, column: 7, scope: !292, inlinedAt: !392, atomGroup: 4, atomRank: 2)
!399 = !DILocation(line: 610, column: 19, scope: !292, inlinedAt: !392)
!400 = !DILocation(line: 610, column: 25, scope: !292, inlinedAt: !392)
!401 = !DILocation(line: 610, column: 12, scope: !292, inlinedAt: !392)
!402 = !DILocation(line: 610, column: 12, scope: !292, inlinedAt: !392, atomGroup: 5, atomRank: 3)
!403 = !DILocation(line: 610, column: 10, scope: !292, inlinedAt: !392, atomGroup: 5, atomRank: 1)
!404 = !DILocation(line: 611, column: 5, scope: !292, inlinedAt: !392)
!405 = !DILocation(line: 611, column: 10, scope: !292, inlinedAt: !392, atomGroup: 6, atomRank: 1)
!406 = !DILocation(line: 612, column: 7, scope: !292, inlinedAt: !392, atomGroup: 7, atomRank: 2)
!407 = !DILocation(line: 613, column: 10, scope: !292, inlinedAt: !392, atomGroup: 8, atomRank: 1)
!408 = !DILocation(line: 614, column: 5, scope: !292, inlinedAt: !392)
!409 = !DILocation(line: 614, column: 10, scope: !292, inlinedAt: !392, atomGroup: 9, atomRank: 1)
!410 = !DILocation(line: 615, column: 7, scope: !292, inlinedAt: !392, atomGroup: 10, atomRank: 2)
!411 = !DILocation(line: 616, column: 10, scope: !292, inlinedAt: !392, atomGroup: 11, atomRank: 1)
!412 = !DILocation(line: 617, column: 5, scope: !292, inlinedAt: !392)
!413 = !DILocation(line: 617, column: 10, scope: !292, inlinedAt: !392, atomGroup: 12, atomRank: 1)
!414 = !DILocation(line: 618, column: 7, scope: !292, inlinedAt: !392, atomGroup: 13, atomRank: 2)
!415 = !DILocation(line: 619, column: 10, scope: !292, inlinedAt: !392, atomGroup: 14, atomRank: 1)
!416 = !DILocation(line: 620, column: 5, scope: !292, inlinedAt: !392)
!417 = !DILocation(line: 620, column: 10, scope: !292, inlinedAt: !392, atomGroup: 15, atomRank: 1)
!418 = !DILocation(line: 621, column: 7, scope: !292, inlinedAt: !392, atomGroup: 16, atomRank: 2)
!419 = !DILocation(line: 622, column: 10, scope: !292, inlinedAt: !392, atomGroup: 17, atomRank: 1)
!420 = !DILocation(line: 623, column: 5, scope: !292, inlinedAt: !392)
!421 = !DILocation(line: 623, column: 10, scope: !292, inlinedAt: !392, atomGroup: 18, atomRank: 1)
!422 = !DILocation(line: 624, column: 7, scope: !292, inlinedAt: !392, atomGroup: 19, atomRank: 2)
!423 = !DILocation(line: 625, column: 10, scope: !292, inlinedAt: !392, atomGroup: 20, atomRank: 1)
!424 = !DILocation(line: 626, column: 5, scope: !292, inlinedAt: !392)
!425 = !DILocation(line: 626, column: 10, scope: !292, inlinedAt: !392, atomGroup: 21, atomRank: 1)
!426 = !DILocation(line: 627, column: 7, scope: !292, inlinedAt: !392, atomGroup: 22, atomRank: 2)
!427 = !DILocation(line: 628, column: 19, scope: !292, inlinedAt: !392)
!428 = !DILocation(line: 628, column: 5, scope: !292, inlinedAt: !392)
!429 = !DILocation(line: 172, column: 9, scope: !362)
!430 = !DILocation(line: 174, column: 13, scope: !431, atomGroup: 32, atomRank: 1)
!431 = distinct !DILexicalBlock(scope: !432, file: !17, line: 174, column: 13)
!432 = distinct !DILexicalBlock(scope: !339, file: !17, line: 173, column: 12)
!433 = !DILocation(line: 175, column: 42, scope: !434)
!434 = distinct !DILexicalBlock(scope: !431, file: !17, line: 174, column: 49)
!435 = !DILocation(line: 175, column: 55, scope: !434)
!436 = !DILocation(line: 175, column: 41, scope: !434)
!437 = !DILocation(line: 175, column: 19, scope: !434, atomGroup: 33, atomRank: 2)
!438 = !DILocation(line: 182, column: 17, scope: !439, atomGroup: 36, atomRank: 2)
!439 = distinct !DILexicalBlock(scope: !432, file: !17, line: 182, column: 13)
!440 = !DILocation(line: 176, column: 9, scope: !434)
!441 = !DILocation(line: 178, column: 13, scope: !442)
!442 = distinct !DILexicalBlock(scope: !432, file: !17, line: 178, column: 13)
!443 = !DILocation(line: 178, column: 13, scope: !442, atomGroup: 34, atomRank: 2)
!444 = !DILocation(line: 182, column: 17, scope: !439, atomGroup: 36, atomRank: 1)
!445 = !DILocation(line: 183, column: 25, scope: !446)
!446 = distinct !DILexicalBlock(scope: !439, file: !17, line: 182, column: 23)
!447 = !DILocation(line: 183, column: 42, scope: !446)
!448 = !DILocation(line: 183, column: 13, scope: !446)
!449 = !DILocation(line: 184, column: 13, scope: !446)
!450 = !DILocation(line: 185, column: 32, scope: !446)
!451 = !DILocation(line: 185, column: 38, scope: !446)
!452 = !DILocation(line: 185, column: 26, scope: !446)
!453 = !DILocation(line: 185, column: 13, scope: !446)
!454 = !DILocation(line: 186, column: 46, scope: !446)
!455 = !DILocation(line: 186, column: 63, scope: !446)
!456 = !DILocation(line: 186, column: 13, scope: !446)
!457 = !DILocation(line: 187, column: 13, scope: !446)
!458 = !DILocation(line: 188, column: 34, scope: !446)
!459 = !DILocation(line: 188, column: 47, scope: !446)
!460 = !DILocation(line: 188, column: 33, scope: !446)
!461 = !DILocation(line: 188, column: 69, scope: !446)
!462 = !DILocation(line: 188, column: 13, scope: !446)
!463 = !DILocation(line: 606, column: 9, scope: !292, inlinedAt: !464, atomGroup: 1, atomRank: 3)
!464 = distinct !DILocation(line: 189, column: 13, scope: !446)
!465 = !DILocation(line: 606, column: 9, scope: !292, inlinedAt: !464, atomGroup: 1, atomRank: 2)
!466 = !DILocation(line: 0, scope: !292, inlinedAt: !464)
!467 = !DILocation(line: 607, column: 10, scope: !292, inlinedAt: !464, atomGroup: 2, atomRank: 1)
!468 = !DILocation(line: 608, column: 5, scope: !292, inlinedAt: !464)
!469 = !DILocation(line: 608, column: 10, scope: !292, inlinedAt: !464, atomGroup: 3, atomRank: 1)
!470 = !DILocation(line: 609, column: 7, scope: !292, inlinedAt: !464, atomGroup: 4, atomRank: 2)
!471 = !DILocation(line: 610, column: 19, scope: !292, inlinedAt: !464)
!472 = !DILocation(line: 610, column: 25, scope: !292, inlinedAt: !464)
!473 = !DILocation(line: 610, column: 12, scope: !292, inlinedAt: !464)
!474 = !DILocation(line: 610, column: 12, scope: !292, inlinedAt: !464, atomGroup: 5, atomRank: 3)
!475 = !DILocation(line: 610, column: 10, scope: !292, inlinedAt: !464, atomGroup: 5, atomRank: 1)
!476 = !DILocation(line: 611, column: 5, scope: !292, inlinedAt: !464)
!477 = !DILocation(line: 611, column: 10, scope: !292, inlinedAt: !464, atomGroup: 6, atomRank: 1)
!478 = !DILocation(line: 612, column: 7, scope: !292, inlinedAt: !464, atomGroup: 7, atomRank: 2)
!479 = !DILocation(line: 613, column: 10, scope: !292, inlinedAt: !464, atomGroup: 8, atomRank: 1)
!480 = !DILocation(line: 614, column: 5, scope: !292, inlinedAt: !464)
!481 = !DILocation(line: 614, column: 10, scope: !292, inlinedAt: !464, atomGroup: 9, atomRank: 1)
!482 = !DILocation(line: 615, column: 7, scope: !292, inlinedAt: !464, atomGroup: 10, atomRank: 2)
!483 = !DILocation(line: 616, column: 10, scope: !292, inlinedAt: !464, atomGroup: 11, atomRank: 1)
!484 = !DILocation(line: 617, column: 5, scope: !292, inlinedAt: !464)
!485 = !DILocation(line: 617, column: 10, scope: !292, inlinedAt: !464, atomGroup: 12, atomRank: 1)
!486 = !DILocation(line: 618, column: 7, scope: !292, inlinedAt: !464, atomGroup: 13, atomRank: 2)
!487 = !DILocation(line: 619, column: 10, scope: !292, inlinedAt: !464, atomGroup: 14, atomRank: 1)
!488 = !DILocation(line: 620, column: 5, scope: !292, inlinedAt: !464)
!489 = !DILocation(line: 620, column: 10, scope: !292, inlinedAt: !464, atomGroup: 15, atomRank: 1)
!490 = !DILocation(line: 621, column: 7, scope: !292, inlinedAt: !464, atomGroup: 16, atomRank: 2)
!491 = !DILocation(line: 622, column: 10, scope: !292, inlinedAt: !464, atomGroup: 17, atomRank: 1)
!492 = !DILocation(line: 623, column: 5, scope: !292, inlinedAt: !464)
!493 = !DILocation(line: 623, column: 10, scope: !292, inlinedAt: !464, atomGroup: 18, atomRank: 1)
!494 = !DILocation(line: 624, column: 7, scope: !292, inlinedAt: !464, atomGroup: 19, atomRank: 2)
!495 = !DILocation(line: 625, column: 10, scope: !292, inlinedAt: !464, atomGroup: 20, atomRank: 1)
!496 = !DILocation(line: 626, column: 5, scope: !292, inlinedAt: !464)
!497 = !DILocation(line: 626, column: 10, scope: !292, inlinedAt: !464, atomGroup: 21, atomRank: 1)
!498 = !DILocation(line: 627, column: 7, scope: !292, inlinedAt: !464, atomGroup: 22, atomRank: 2)
!499 = !DILocation(line: 628, column: 19, scope: !292, inlinedAt: !464)
!500 = !DILocation(line: 628, column: 5, scope: !292, inlinedAt: !464)
!501 = !DILocation(line: 190, column: 9, scope: !446)
!502 = !DILocation(line: 192, column: 1, scope: !188, atomGroup: 37, atomRank: 1)
!503 = !DISubprogram(name: "Port_StoryFocusBlur", scope: !17, file: !17, line: 134, type: !504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!504 = !DISubroutineType(types: !505)
!505 = !{!42}
!506 = !DISubprogram(name: "Port_FxOff", scope: !17, file: !17, line: 123, type: !507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!507 = !DISubroutineType(types: !508)
!508 = !{!42, !42}
!509 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !510, file: !510, line: 121, type: !189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!510 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!511 = !DISubprogram(name: "Dma_AddZbuf", scope: !512, file: !512, line: 155, type: !513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!512 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!513 = !DISubroutineType(types: !514)
!514 = !{null, !54, !54}
!515 = !DISubprogram(name: "Dma_AddData", scope: !512, file: !512, line: 120, type: !516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!516 = !DISubroutineType(types: !517)
!517 = !{null, !129, !54}
!518 = !DISubprogram(name: "Dma_AddTexFlush", scope: !512, file: !512, line: 146, type: !189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!519 = !DISubprogram(name: "Dma_AddFrame", scope: !512, file: !512, line: 147, type: !520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!520 = !DISubroutineType(types: !521)
!521 = !{null, !54, !54, !54}
!522 = !DISubprogram(name: "GfxPost_DrawDepthClut", scope: !17, file: !17, line: 32, type: !523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!523 = !DISubroutineType(types: !524)
!524 = !{null, !54, !54, !54, !32}
!525 = distinct !DISubprogram(name: "StgPanBlur_CopyScreen", scope: !17, file: !17, line: 326, type: !189, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !526, keyInstructions: true)
!526 = !{!527, !528, !529}
!527 = !DILocalVariable(name: "p", scope: !525, file: !17, line: 327, type: !38)
!528 = !DILocalVariable(name: "i", scope: !525, file: !17, line: 328, type: !54)
!529 = !DILocalVariable(name: "x0", scope: !525, file: !17, line: 329, type: !54)
!530 = !DILocation(line: 331, column: 9, scope: !525, atomGroup: 1, atomRank: 3)
!531 = !DILocation(line: 331, column: 9, scope: !525, atomGroup: 1, atomRank: 2)
!532 = !DILocation(line: 0, scope: !525)
!533 = !DILocation(line: 332, column: 10, scope: !525, atomGroup: 2, atomRank: 1)
!534 = !DILocation(line: 333, column: 5, scope: !525)
!535 = !DILocation(line: 333, column: 10, scope: !525, atomGroup: 3, atomRank: 1)
!536 = !DILocation(line: 334, column: 7, scope: !525, atomGroup: 4, atomRank: 2)
!537 = !DILocation(line: 335, column: 10, scope: !525, atomGroup: 5, atomRank: 1)
!538 = !DILocation(line: 336, column: 5, scope: !525)
!539 = !DILocation(line: 336, column: 10, scope: !525, atomGroup: 6, atomRank: 1)
!540 = !DILocation(line: 337, column: 7, scope: !525, atomGroup: 7, atomRank: 2)
!541 = !DILocation(line: 338, column: 10, scope: !525, atomGroup: 8, atomRank: 1)
!542 = !DILocation(line: 339, column: 5, scope: !525)
!543 = !DILocation(line: 339, column: 10, scope: !525, atomGroup: 9, atomRank: 1)
!544 = !DILocation(line: 340, column: 7, scope: !525, atomGroup: 10, atomRank: 2)
!545 = !DILocation(line: 341, column: 10, scope: !525, atomGroup: 11, atomRank: 1)
!546 = !DILocation(line: 342, column: 5, scope: !525)
!547 = !DILocation(line: 342, column: 10, scope: !525, atomGroup: 12, atomRank: 1)
!548 = !DILocation(line: 343, column: 7, scope: !525, atomGroup: 13, atomRank: 2)
!549 = !DILocation(line: 344, column: 10, scope: !525, atomGroup: 14, atomRank: 1)
!550 = !DILocation(line: 345, column: 5, scope: !525)
!551 = !DILocation(line: 345, column: 10, scope: !525, atomGroup: 15, atomRank: 1)
!552 = !DILocation(line: 346, column: 7, scope: !525, atomGroup: 16, atomRank: 2)
!553 = !DILocation(line: 347, column: 10, scope: !525, atomGroup: 17, atomRank: 1)
!554 = !DILocation(line: 348, column: 5, scope: !525)
!555 = !DILocation(line: 348, column: 10, scope: !525, atomGroup: 18, atomRank: 1)
!556 = !DILocation(line: 349, column: 7, scope: !525, atomGroup: 19, atomRank: 2)
!557 = !DILocation(line: 350, column: 10, scope: !525, atomGroup: 20, atomRank: 1)
!558 = !DILocation(line: 351, column: 5, scope: !525)
!559 = !DILocation(line: 351, column: 10, scope: !525, atomGroup: 21, atomRank: 1)
!560 = !DILocation(line: 352, column: 7, scope: !525, atomGroup: 22, atomRank: 2)
!561 = !DILocation(line: 353, column: 10, scope: !525, atomGroup: 23, atomRank: 1)
!562 = !DILocation(line: 354, column: 5, scope: !525)
!563 = !DILocation(line: 354, column: 10, scope: !525, atomGroup: 24, atomRank: 1)
!564 = !DILocation(line: 355, column: 7, scope: !525, atomGroup: 25, atomRank: 2)
!565 = !DILocation(line: 356, column: 10, scope: !525, atomGroup: 26, atomRank: 1)
!566 = !DILocation(line: 357, column: 5, scope: !525)
!567 = !DILocation(line: 357, column: 10, scope: !525, atomGroup: 27, atomRank: 1)
!568 = !DILocation(line: 358, column: 7, scope: !525, atomGroup: 28, atomRank: 2)
!569 = !DILocation(line: 359, column: 10, scope: !525, atomGroup: 29, atomRank: 1)
!570 = !DILocation(line: 360, column: 5, scope: !525)
!571 = !DILocation(line: 360, column: 10, scope: !525, atomGroup: 30, atomRank: 1)
!572 = !DILocation(line: 361, column: 7, scope: !525, atomGroup: 31, atomRank: 2)
!573 = !DILocation(line: 362, column: 10, scope: !525, atomGroup: 32, atomRank: 1)
!574 = !DILocation(line: 363, column: 5, scope: !525)
!575 = !DILocation(line: 363, column: 10, scope: !525, atomGroup: 33, atomRank: 1)
!576 = !DILocation(line: 364, column: 7, scope: !525, atomGroup: 34, atomRank: 2)
!577 = !DILocation(line: 365, column: 10, scope: !525, atomGroup: 35, atomRank: 1)
!578 = !DILocation(line: 366, column: 5, scope: !525)
!579 = !DILocation(line: 366, column: 10, scope: !525, atomGroup: 36, atomRank: 1)
!580 = !DILocation(line: 367, column: 7, scope: !525, atomGroup: 37, atomRank: 2)
!581 = !DILocation(line: 368, column: 19, scope: !525)
!582 = !DILocation(line: 368, column: 25, scope: !525)
!583 = !DILocation(line: 368, column: 12, scope: !525)
!584 = !DILocation(line: 368, column: 12, scope: !525, atomGroup: 38, atomRank: 2)
!585 = !DILocation(line: 368, column: 10, scope: !525, atomGroup: 38, atomRank: 1)
!586 = !DILocation(line: 369, column: 5, scope: !525)
!587 = !DILocation(line: 369, column: 10, scope: !525, atomGroup: 39, atomRank: 1)
!588 = !DILocation(line: 370, column: 7, scope: !525, atomGroup: 40, atomRank: 2)
!589 = !DILocation(line: 371, column: 10, scope: !525, atomGroup: 41, atomRank: 1)
!590 = !DILocation(line: 372, column: 5, scope: !525)
!591 = !DILocation(line: 372, column: 10, scope: !525, atomGroup: 42, atomRank: 1)
!592 = !DILocation(line: 373, column: 7, scope: !525, atomGroup: 43, atomRank: 2)
!593 = !DILocation(line: 374, column: 10, scope: !525, atomGroup: 44, atomRank: 1)
!594 = !DILocation(line: 375, column: 5, scope: !525)
!595 = !DILocation(line: 375, column: 10, scope: !525, atomGroup: 45, atomRank: 1)
!596 = !DILocation(line: 376, column: 7, scope: !525, atomGroup: 46, atomRank: 2)
!597 = !DILocation(line: 377, column: 10, scope: !525, atomGroup: 47, atomRank: 1)
!598 = !DILocation(line: 378, column: 5, scope: !525)
!599 = !DILocation(line: 378, column: 10, scope: !525, atomGroup: 48, atomRank: 1)
!600 = !DILocation(line: 379, column: 7, scope: !525, atomGroup: 49, atomRank: 2)
!601 = !DILocation(line: 380, column: 10, scope: !525, atomGroup: 50, atomRank: 1)
!602 = !DILocation(line: 381, column: 5, scope: !525)
!603 = !DILocation(line: 381, column: 10, scope: !525, atomGroup: 51, atomRank: 1)
!604 = !DILocation(line: 382, column: 7, scope: !525, atomGroup: 52, atomRank: 2)
!605 = !DILocation(line: 383, column: 10, scope: !525, atomGroup: 53, atomRank: 1)
!606 = !DILocation(line: 384, column: 5, scope: !525)
!607 = !DILocation(line: 384, column: 10, scope: !525, atomGroup: 54, atomRank: 1)
!608 = !DILocation(line: 385, column: 7, scope: !525, atomGroup: 55, atomRank: 2)
!609 = !DILocation(line: 387, column: 5, scope: !525, atomGroup: 427, atomRank: 1)
!610 = !DILocation(line: 388, column: 19, scope: !611)
!611 = distinct !DILexicalBlock(scope: !612, file: !17, line: 387, column: 30)
!612 = distinct !DILexicalBlock(scope: !525, file: !17, line: 387, column: 5)
!613 = !DILocation(line: 388, column: 14, scope: !611, atomGroup: 60, atomRank: 1)
!614 = !DILocation(line: 389, column: 30, scope: !611)
!615 = !DILocation(line: 389, column: 16, scope: !611, atomGroup: 61, atomRank: 2)
!616 = !DILocation(line: 389, column: 9, scope: !611)
!617 = !DILocation(line: 389, column: 14, scope: !611, atomGroup: 61, atomRank: 1)
!618 = !DILocation(line: 390, column: 11, scope: !611, atomGroup: 62, atomRank: 2)
!619 = !DILocation(line: 391, column: 21, scope: !611)
!620 = !DILocation(line: 391, column: 26, scope: !611)
!621 = !DILocation(line: 391, column: 38, scope: !611, atomGroup: 63, atomRank: 3)
!622 = !DILocation(line: 391, column: 14, scope: !611, atomGroup: 63, atomRank: 1)
!623 = !DILocation(line: 392, column: 35, scope: !611)
!624 = !DILocation(line: 392, column: 41, scope: !611, atomGroup: 64, atomRank: 2)
!625 = !DILocation(line: 392, column: 9, scope: !611)
!626 = !DILocation(line: 392, column: 14, scope: !611, atomGroup: 64, atomRank: 1)
!627 = !DILocation(line: 393, column: 11, scope: !611, atomGroup: 65, atomRank: 2)
!628 = !DILocation(line: 394, column: 12, scope: !611, atomGroup: 66, atomRank: 2)
!629 = !DILocation(line: 387, column: 19, scope: !612, atomGroup: 58, atomRank: 1)
!630 = !DILocation(line: 387, column: 5, scope: !525, atomGroup: 59, atomRank: 1)
!631 = distinct !{!631, !632, !633}
!632 = !DILocation(line: 387, column: 5, scope: !525)
!633 = !DILocation(line: 395, column: 5, scope: !525)
!634 = !DILocation(line: 396, column: 19, scope: !525)
!635 = !DILocation(line: 396, column: 5, scope: !525)
!636 = !DILocation(line: 397, column: 1, scope: !525, atomGroup: 69, atomRank: 1)
!637 = distinct !DISubprogram(name: "StgPanBlur_DrawView", scope: !17, file: !17, line: 408, type: !638, scopeLine: 408, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !641, keyInstructions: true)
!638 = !DISubroutineType(types: !639)
!639 = !{null, !640, !54}
!640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !198, size: 64)
!641 = !{!642, !643, !644, !700, !701, !702, !703, !705, !706, !707, !709, !710, !711, !713, !714, !717, !718, !719, !720, !722, !723, !724, !725, !726, !727}
!642 = !DILocalVariable(name: "view", arg: 1, scope: !637, file: !17, line: 408, type: !640)
!643 = !DILocalVariable(name: "split", arg: 2, scope: !637, file: !17, line: 408, type: !54)
!644 = !DILocalVariable(name: "pkt", scope: !637, file: !17, line: 409, type: !645)
!645 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxPostSpritePkt", file: !17, line: 85, baseType: !646)
!646 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxPostSpritePkt", file: !17, line: 45, size: 768, elements: !647)
!647 = !{!648, !657, !659, !660, !661, !662, !663, !664, !665, !673, !679, !686, !692, !699}
!648 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !646, file: !17, line: 52, baseType: !649, size: 32)
!649 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !646, file: !17, line: 46, size: 32, elements: !650)
!650 = !{!651, !652}
!651 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !649, file: !17, line: 47, baseType: !36, size: 32)
!652 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !649, file: !17, line: 51, baseType: !653, size: 32)
!653 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !649, file: !17, line: 48, size: 32, elements: !654)
!654 = !{!655, !656}
!655 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !653, file: !17, line: 49, baseType: !151, size: 16)
!656 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !653, file: !17, line: 50, baseType: !151, size: 16, offset: 16)
!657 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !646, file: !17, line: 53, baseType: !658, size: 32, offset: 32)
!658 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!659 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !646, file: !17, line: 54, baseType: !36, size: 32, offset: 64)
!660 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !646, file: !17, line: 55, baseType: !36, size: 32, offset: 96)
!661 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !646, file: !17, line: 56, baseType: !32, size: 64, offset: 128)
!662 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !646, file: !17, line: 57, baseType: !32, size: 64, offset: 192)
!663 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !646, file: !17, line: 58, baseType: !32, size: 64, offset: 256)
!664 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !646, file: !17, line: 59, baseType: !32, size: 64, offset: 320)
!665 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !646, file: !17, line: 63, baseType: !666, size: 64, offset: 384)
!666 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !646, file: !17, line: 60, size: 64, elements: !667)
!667 = !{!668, !669, !670, !671, !672}
!668 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !666, file: !17, line: 61, baseType: !22, size: 8)
!669 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !666, file: !17, line: 61, baseType: !22, size: 8, offset: 8)
!670 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !666, file: !17, line: 61, baseType: !22, size: 8, offset: 16)
!671 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !666, file: !17, line: 61, baseType: !22, size: 8, offset: 24)
!672 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !666, file: !17, line: 62, baseType: !29, size: 32, offset: 32)
!673 = !DIDerivedType(tag: DW_TAG_member, name: "uv0", scope: !646, file: !17, line: 67, baseType: !674, size: 64, offset: 448)
!674 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !646, file: !17, line: 64, size: 64, elements: !675)
!675 = !{!676, !677, !678}
!676 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !674, file: !17, line: 65, baseType: !151, size: 16)
!677 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !674, file: !17, line: 65, baseType: !151, size: 16, offset: 16)
!678 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !674, file: !17, line: 66, baseType: !36, size: 32, offset: 32)
!679 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !646, file: !17, line: 73, baseType: !680, size: 64, offset: 512)
!680 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !646, file: !17, line: 68, size: 64, elements: !681)
!681 = !{!682, !683, !684, !685}
!682 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !680, file: !17, line: 69, baseType: !32, size: 16, flags: DIFlagBitField, extraData: i64 0)
!683 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !680, file: !17, line: 70, baseType: !32, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!684 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !680, file: !17, line: 71, baseType: !32, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !680, file: !17, line: 72, baseType: !32, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!686 = !DIDerivedType(tag: DW_TAG_member, name: "uv1", scope: !646, file: !17, line: 77, baseType: !687, size: 64, offset: 576)
!687 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !646, file: !17, line: 74, size: 64, elements: !688)
!688 = !{!689, !690, !691}
!689 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !687, file: !17, line: 75, baseType: !151, size: 16)
!690 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !687, file: !17, line: 75, baseType: !151, size: 16, offset: 16)
!691 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !687, file: !17, line: 76, baseType: !36, size: 32, offset: 32)
!692 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !646, file: !17, line: 83, baseType: !693, size: 64, offset: 640)
!693 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !646, file: !17, line: 78, size: 64, elements: !694)
!694 = !{!695, !696, !697, !698}
!695 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !693, file: !17, line: 79, baseType: !32, size: 16, flags: DIFlagBitField, extraData: i64 0)
!696 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !693, file: !17, line: 80, baseType: !32, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!697 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !693, file: !17, line: 81, baseType: !32, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!698 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !693, file: !17, line: 82, baseType: !32, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!699 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !646, file: !17, line: 84, baseType: !32, size: 64, offset: 704)
!700 = !DILocalVariable(name: "p", scope: !637, file: !17, line: 410, type: !38)
!701 = !DILocalVariable(name: "shift", scope: !637, file: !17, line: 411, type: !54)
!702 = !DILocalVariable(name: "srcX", scope: !637, file: !17, line: 412, type: !54)
!703 = !DILocalVariable(name: "n", scope: !704, file: !17, line: 460, type: !54)
!704 = distinct !DILexicalBlock(scope: !637, file: !17, line: 459, column: 5)
!705 = !DILocalVariable(name: "step", scope: !704, file: !17, line: 461, type: !54)
!706 = !DILocalVariable(name: "i", scope: !704, file: !17, line: 462, type: !54)
!707 = !DILocalVariable(name: "size", scope: !708, file: !17, line: 477, type: !54)
!708 = distinct !DILexicalBlock(scope: !637, file: !17, line: 476, column: 5)
!709 = !DILocalVariable(name: "n", scope: !708, file: !17, line: 478, type: !54)
!710 = !DILocalVariable(name: "step", scope: !708, file: !17, line: 479, type: !54)
!711 = !DILocalVariable(name: "layer", scope: !708, file: !17, line: 480, type: !712)
!712 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !225, size: 32)
!713 = !DILocalVariable(name: "k", scope: !708, file: !17, line: 481, type: !54)
!714 = !DILocalVariable(name: "x", scope: !715, file: !17, line: 493, type: !54)
!715 = distinct !DILexicalBlock(scope: !716, file: !17, line: 492, column: 38)
!716 = distinct !DILexicalBlock(scope: !708, file: !17, line: 492, column: 5)
!717 = !DILocalVariable(name: "y", scope: !715, file: !17, line: 494, type: !54)
!718 = !DILocalVariable(name: "r", scope: !715, file: !17, line: 495, type: !54)
!719 = !DILocalVariable(name: "i", scope: !715, file: !17, line: 496, type: !54)
!720 = !DILocalVariable(name: "n", scope: !721, file: !17, line: 553, type: !54)
!721 = distinct !DILexicalBlock(scope: !637, file: !17, line: 552, column: 5)
!722 = !DILocalVariable(name: "x", scope: !721, file: !17, line: 554, type: !54)
!723 = !DILocalVariable(name: "step", scope: !721, file: !17, line: 555, type: !54)
!724 = !DILocalVariable(name: "u", scope: !721, file: !17, line: 556, type: !54)
!725 = !DILocalVariable(name: "u1", scope: !721, file: !17, line: 557, type: !54)
!726 = !DILocalVariable(name: "i", scope: !721, file: !17, line: 558, type: !54)
!727 = !DILocalVariable(name: "edge", scope: !728, file: !17, line: 577, type: !42)
!728 = distinct !DILexicalBlock(scope: !729, file: !17, line: 577, column: 32)
!729 = distinct !DILexicalBlock(scope: !730, file: !17, line: 577, column: 12)
!730 = distinct !DILexicalBlock(scope: !731, file: !17, line: 573, column: 29)
!731 = distinct !DILexicalBlock(scope: !721, file: !17, line: 573, column: 5)
!732 = distinct !DIAssignID()
!733 = !DILocation(line: 0, scope: !637)
!734 = !DILocation(line: 409, column: 5, scope: !637)
!735 = !DILocation(line: 414, column: 15, scope: !736, atomGroup: 3, atomRank: 2)
!736 = distinct !DILexicalBlock(scope: !637, file: !17, line: 414, column: 9)
!737 = !DILocation(line: 414, column: 15, scope: !736, atomGroup: 3, atomRank: 1)
!738 = !DILocation(line: 417, column: 19, scope: !739)
!739 = distinct !DILexicalBlock(scope: !740, file: !17, line: 417, column: 13)
!740 = distinct !DILexicalBlock(scope: !736, file: !17, line: 414, column: 21)
!741 = !DILocation(line: 417, column: 25, scope: !739, atomGroup: 6, atomRank: 2)
!742 = !DILocation(line: 417, column: 25, scope: !739, atomGroup: 6, atomRank: 1)
!743 = !DILocation(line: 421, column: 9, scope: !637, atomGroup: 8, atomRank: 3)
!744 = !DILocation(line: 421, column: 9, scope: !637, atomGroup: 8, atomRank: 2)
!745 = !DILocation(line: 422, column: 10, scope: !637, atomGroup: 9, atomRank: 1)
!746 = !DILocation(line: 423, column: 5, scope: !637)
!747 = !DILocation(line: 423, column: 10, scope: !637, atomGroup: 10, atomRank: 1)
!748 = !DILocation(line: 424, column: 7, scope: !637, atomGroup: 11, atomRank: 2)
!749 = !DILocation(line: 425, column: 10, scope: !637, atomGroup: 12, atomRank: 1)
!750 = !DILocation(line: 426, column: 5, scope: !637)
!751 = !DILocation(line: 426, column: 10, scope: !637, atomGroup: 13, atomRank: 1)
!752 = !DILocation(line: 427, column: 7, scope: !637, atomGroup: 14, atomRank: 2)
!753 = !DILocation(line: 428, column: 10, scope: !637, atomGroup: 15, atomRank: 1)
!754 = !DILocation(line: 429, column: 5, scope: !637)
!755 = !DILocation(line: 429, column: 10, scope: !637, atomGroup: 16, atomRank: 1)
!756 = !DILocation(line: 430, column: 7, scope: !637, atomGroup: 17, atomRank: 2)
!757 = !DILocation(line: 431, column: 10, scope: !637, atomGroup: 18, atomRank: 1)
!758 = !DILocation(line: 432, column: 5, scope: !637)
!759 = !DILocation(line: 432, column: 10, scope: !637, atomGroup: 19, atomRank: 1)
!760 = !DILocation(line: 433, column: 7, scope: !637, atomGroup: 20, atomRank: 2)
!761 = !DILocation(line: 434, column: 10, scope: !637, atomGroup: 21, atomRank: 1)
!762 = !DILocation(line: 435, column: 5, scope: !637)
!763 = !DILocation(line: 435, column: 10, scope: !637, atomGroup: 22, atomRank: 1)
!764 = !DILocation(line: 436, column: 7, scope: !637, atomGroup: 23, atomRank: 2)
!765 = !DILocation(line: 437, column: 10, scope: !637, atomGroup: 24, atomRank: 1)
!766 = !DILocation(line: 438, column: 5, scope: !637)
!767 = !DILocation(line: 438, column: 10, scope: !637, atomGroup: 25, atomRank: 1)
!768 = !DILocation(line: 439, column: 7, scope: !637, atomGroup: 26, atomRank: 2)
!769 = !DILocation(line: 440, column: 10, scope: !637, atomGroup: 27, atomRank: 1)
!770 = !DILocation(line: 441, column: 5, scope: !637)
!771 = !DILocation(line: 441, column: 10, scope: !637, atomGroup: 28, atomRank: 1)
!772 = !DILocation(line: 442, column: 7, scope: !637, atomGroup: 29, atomRank: 2)
!773 = !DILocation(line: 443, column: 18, scope: !637)
!774 = !DILocation(line: 443, column: 13, scope: !637)
!775 = !DILocation(line: 443, column: 38, scope: !637)
!776 = !DILocation(line: 443, column: 53, scope: !637)
!777 = !DILocation(line: 443, column: 48, scope: !637)
!778 = !DILocation(line: 443, column: 73, scope: !637)
!779 = !DILocation(line: 443, column: 80, scope: !637, atomGroup: 30, atomRank: 2)
!780 = !DILocation(line: 443, column: 10, scope: !637, atomGroup: 30, atomRank: 1)
!781 = !DILocation(line: 444, column: 5, scope: !637)
!782 = !DILocation(line: 444, column: 10, scope: !637, atomGroup: 31, atomRank: 1)
!783 = !DILocation(line: 445, column: 7, scope: !637, atomGroup: 32, atomRank: 2)
!784 = !DILocation(line: 446, column: 10, scope: !637, atomGroup: 33, atomRank: 1)
!785 = !DILocation(line: 447, column: 5, scope: !637)
!786 = !DILocation(line: 447, column: 10, scope: !637, atomGroup: 34, atomRank: 1)
!787 = !DILocation(line: 448, column: 7, scope: !637, atomGroup: 35, atomRank: 2)
!788 = !DILocation(line: 453, column: 30, scope: !637)
!789 = !DILocation(line: 453, column: 47, scope: !637)
!790 = !DILocation(line: 453, column: 39, scope: !637)
!791 = !DILocation(line: 453, column: 18, scope: !637)
!792 = !DILocation(line: 453, column: 13, scope: !637)
!793 = !DILocation(line: 453, column: 57, scope: !637)
!794 = !DILocation(line: 453, column: 64, scope: !637, atomGroup: 36, atomRank: 2)
!795 = !DILocation(line: 453, column: 10, scope: !637, atomGroup: 36, atomRank: 1)
!796 = !DILocation(line: 457, column: 5, scope: !637)
!797 = !DILocation(line: 457, column: 10, scope: !637, atomGroup: 37, atomRank: 1)
!798 = !DILocation(line: 458, column: 7, scope: !637, atomGroup: 38, atomRank: 2)
!799 = !DILocation(line: 460, column: 34, scope: !704, atomGroup: 39, atomRank: 2)
!800 = !DILocation(line: 0, scope: !704)
!801 = !DILocation(line: 464, column: 17, scope: !704)
!802 = !DILocation(line: 464, column: 64, scope: !704, atomGroup: 41, atomRank: 2)
!803 = !DILocation(line: 464, column: 14, scope: !704, atomGroup: 41, atomRank: 1)
!804 = !DILocation(line: 465, column: 9, scope: !704)
!805 = !DILocation(line: 465, column: 14, scope: !704, atomGroup: 42, atomRank: 1)
!806 = !DILocation(line: 466, column: 11, scope: !704, atomGroup: 43, atomRank: 2)
!807 = !DILocation(line: 467, column: 9, scope: !704, atomGroup: 429, atomRank: 1)
!808 = !DILocation(line: 468, column: 36, scope: !809, atomGroup: 47, atomRank: 3)
!809 = distinct !DILexicalBlock(scope: !810, file: !17, line: 467, column: 33)
!810 = distinct !DILexicalBlock(scope: !704, file: !17, line: 467, column: 9)
!811 = !DILocation(line: 468, column: 18, scope: !809, atomGroup: 47, atomRank: 1)
!812 = !DILocation(line: 469, column: 34, scope: !809)
!813 = !DILocation(line: 469, column: 42, scope: !809)
!814 = !DILocation(line: 469, column: 28, scope: !809)
!815 = !DILocation(line: 469, column: 49, scope: !809, atomGroup: 48, atomRank: 3)
!816 = !DILocation(line: 469, column: 20, scope: !809, atomGroup: 48, atomRank: 2)
!817 = !DILocation(line: 469, column: 13, scope: !809)
!818 = !DILocation(line: 469, column: 18, scope: !809, atomGroup: 48, atomRank: 1)
!819 = !DILocation(line: 470, column: 15, scope: !809, atomGroup: 49, atomRank: 2)
!820 = !DILocation(line: 471, column: 32, scope: !809)
!821 = !DILocation(line: 471, column: 49, scope: !809, atomGroup: 50, atomRank: 3)
!822 = !DILocation(line: 471, column: 20, scope: !809, atomGroup: 50, atomRank: 2)
!823 = !DILocation(line: 471, column: 18, scope: !809, atomGroup: 50, atomRank: 1)
!824 = !DILocation(line: 472, column: 45, scope: !809)
!825 = !DILocation(line: 472, column: 53, scope: !809)
!826 = !DILocation(line: 472, column: 33, scope: !809)
!827 = !DILocation(line: 472, column: 20, scope: !809)
!828 = !DILocation(line: 472, column: 60, scope: !809, atomGroup: 51, atomRank: 2)
!829 = !DILocation(line: 472, column: 13, scope: !809)
!830 = !DILocation(line: 472, column: 18, scope: !809, atomGroup: 51, atomRank: 1)
!831 = !DILocation(line: 473, column: 15, scope: !809, atomGroup: 52, atomRank: 2)
!832 = !DILocation(line: 467, column: 23, scope: !810, atomGroup: 45, atomRank: 1)
!833 = !DILocation(line: 467, column: 9, scope: !704, atomGroup: 46, atomRank: 1)
!834 = distinct !{!834, !835, !836}
!835 = !DILocation(line: 467, column: 9, scope: !704)
!836 = !DILocation(line: 474, column: 9, scope: !704)
!837 = !DILocation(line: 460, column: 24, scope: !704)
!838 = !DILocation(line: 0, scope: !708)
!839 = !DILocation(line: 483, column: 10, scope: !708, atomGroup: 56, atomRank: 1)
!840 = !DILocation(line: 484, column: 5, scope: !708)
!841 = !DILocation(line: 484, column: 10, scope: !708, atomGroup: 57, atomRank: 1)
!842 = !DILocation(line: 485, column: 7, scope: !708, atomGroup: 58, atomRank: 2)
!843 = !DILocation(line: 486, column: 10, scope: !708, atomGroup: 59, atomRank: 1)
!844 = !DILocation(line: 487, column: 5, scope: !708)
!845 = !DILocation(line: 487, column: 10, scope: !708, atomGroup: 60, atomRank: 1)
!846 = !DILocation(line: 488, column: 7, scope: !708, atomGroup: 61, atomRank: 2)
!847 = !DILocation(line: 489, column: 19, scope: !708)
!848 = !DILocation(line: 489, column: 13, scope: !708, atomGroup: 62, atomRank: 2)
!849 = !DILocation(line: 498, column: 14, scope: !715, atomGroup: 68, atomRank: 1)
!850 = !DILocation(line: 499, column: 9, scope: !715)
!851 = !DILocation(line: 499, column: 14, scope: !715, atomGroup: 69, atomRank: 1)
!852 = !DILocation(line: 500, column: 11, scope: !715, atomGroup: 70, atomRank: 2)
!853 = !DILocation(line: 501, column: 14, scope: !715, atomGroup: 71, atomRank: 1)
!854 = !DILocation(line: 503, column: 40, scope: !715)
!855 = !DILocation(line: 503, column: 22, scope: !715)
!856 = !DILocation(line: 503, column: 17, scope: !715)
!857 = !DILocation(line: 503, column: 42, scope: !715)
!858 = !DILocation(line: 503, column: 49, scope: !715, atomGroup: 72, atomRank: 2)
!859 = !DILocation(line: 503, column: 9, scope: !715)
!860 = !DILocation(line: 503, column: 14, scope: !715, atomGroup: 72, atomRank: 1)
!861 = !DILocation(line: 507, column: 11, scope: !715, atomGroup: 73, atomRank: 2)
!862 = !DILocation(line: 508, column: 14, scope: !715, atomGroup: 74, atomRank: 1)
!863 = !DILocation(line: 509, column: 9, scope: !715)
!864 = !DILocation(line: 509, column: 14, scope: !715, atomGroup: 75, atomRank: 1)
!865 = !DILocation(line: 510, column: 11, scope: !715, atomGroup: 76, atomRank: 2)
!866 = !DILocation(line: 511, column: 24, scope: !715, atomGroup: 77, atomRank: 3)
!867 = !DILocation(line: 511, column: 13, scope: !715, atomGroup: 77, atomRank: 2)
!868 = !DILocation(line: 0, scope: !715)
!869 = !DILocation(line: 512, column: 24, scope: !715)
!870 = !DILocation(line: 512, column: 24, scope: !715, atomGroup: 78, atomRank: 3)
!871 = !DILocation(line: 512, column: 13, scope: !715, atomGroup: 78, atomRank: 2)
!872 = !DILocation(line: 513, column: 20, scope: !715)
!873 = !DILocation(line: 513, column: 20, scope: !715, atomGroup: 79, atomRank: 3)
!874 = !DILocation(line: 513, column: 13, scope: !715, atomGroup: 79, atomRank: 2)
!875 = !DILocation(line: 515, column: 18, scope: !876, atomGroup: 83, atomRank: 1)
!876 = distinct !DILexicalBlock(scope: !877, file: !17, line: 514, column: 33)
!877 = distinct !DILexicalBlock(scope: !715, file: !17, line: 514, column: 9)
!878 = !DILocation(line: 516, column: 13, scope: !876)
!879 = !DILocation(line: 516, column: 18, scope: !876, atomGroup: 84, atomRank: 1)
!880 = !DILocation(line: 517, column: 15, scope: !876, atomGroup: 85, atomRank: 2)
!881 = !DILocation(line: 518, column: 18, scope: !876, atomGroup: 86, atomRank: 1)
!882 = !DILocation(line: 519, column: 13, scope: !876)
!883 = !DILocation(line: 519, column: 18, scope: !876, atomGroup: 87, atomRank: 1)
!884 = !DILocation(line: 520, column: 15, scope: !876, atomGroup: 88, atomRank: 2)
!885 = !DILocation(line: 492, column: 34, scope: !716, atomGroup: 92, atomRank: 2)
!886 = !DILocation(line: 498, column: 14, scope: !715, atomGroup: 435, atomRank: 1)
!887 = !DILocation(line: 499, column: 14, scope: !715, atomGroup: 436, atomRank: 1)
!888 = !DILocation(line: 500, column: 11, scope: !715, atomGroup: 437, atomRank: 2)
!889 = !DILocation(line: 501, column: 14, scope: !715, atomGroup: 438, atomRank: 1)
!890 = !DILocation(line: 503, column: 49, scope: !715, atomGroup: 439, atomRank: 2)
!891 = !DILocation(line: 503, column: 14, scope: !715, atomGroup: 439, atomRank: 1)
!892 = !DILocation(line: 507, column: 11, scope: !715, atomGroup: 440, atomRank: 2)
!893 = !DILocation(line: 508, column: 14, scope: !715, atomGroup: 441, atomRank: 1)
!894 = !DILocation(line: 509, column: 14, scope: !715, atomGroup: 442, atomRank: 1)
!895 = !DILocation(line: 510, column: 11, scope: !715, atomGroup: 443, atomRank: 2)
!896 = !DILocation(line: 511, column: 24, scope: !715, atomGroup: 444, atomRank: 3)
!897 = !DILocation(line: 511, column: 13, scope: !715, atomGroup: 444, atomRank: 2)
!898 = !DILocation(line: 512, column: 24, scope: !715, atomGroup: 445, atomRank: 3)
!899 = !DILocation(line: 512, column: 13, scope: !715, atomGroup: 445, atomRank: 2)
!900 = !DILocation(line: 513, column: 20, scope: !715, atomGroup: 446, atomRank: 3)
!901 = !DILocation(line: 513, column: 13, scope: !715, atomGroup: 446, atomRank: 2)
!902 = !DILocation(line: 515, column: 18, scope: !876, atomGroup: 447, atomRank: 1)
!903 = !DILocation(line: 516, column: 18, scope: !876, atomGroup: 448, atomRank: 1)
!904 = !DILocation(line: 517, column: 15, scope: !876, atomGroup: 449, atomRank: 2)
!905 = !DILocation(line: 518, column: 18, scope: !876, atomGroup: 450, atomRank: 1)
!906 = !DILocation(line: 519, column: 18, scope: !876, atomGroup: 451, atomRank: 1)
!907 = !DILocation(line: 520, column: 15, scope: !876, atomGroup: 452, atomRank: 2)
!908 = !DILocation(line: 524, column: 10, scope: !637, atomGroup: 94, atomRank: 1)
!909 = !DILocation(line: 525, column: 5, scope: !637)
!910 = !DILocation(line: 525, column: 10, scope: !637, atomGroup: 95, atomRank: 1)
!911 = !DILocation(line: 526, column: 7, scope: !637, atomGroup: 96, atomRank: 2)
!912 = !DILocation(line: 527, column: 19, scope: !637)
!913 = !DILocation(line: 527, column: 25, scope: !637)
!914 = !DILocation(line: 527, column: 12, scope: !637)
!915 = !DILocation(line: 527, column: 12, scope: !637, atomGroup: 97, atomRank: 2)
!916 = !DILocation(line: 527, column: 10, scope: !637, atomGroup: 97, atomRank: 1)
!917 = !DILocation(line: 528, column: 5, scope: !637)
!918 = !DILocation(line: 528, column: 10, scope: !637, atomGroup: 98, atomRank: 1)
!919 = !DILocation(line: 529, column: 7, scope: !637, atomGroup: 99, atomRank: 2)
!920 = !DILocation(line: 530, column: 10, scope: !637, atomGroup: 100, atomRank: 1)
!921 = !DILocation(line: 531, column: 5, scope: !637)
!922 = !DILocation(line: 531, column: 10, scope: !637, atomGroup: 101, atomRank: 1)
!923 = !DILocation(line: 532, column: 7, scope: !637, atomGroup: 102, atomRank: 2)
!924 = !DILocation(line: 533, column: 10, scope: !637, atomGroup: 103, atomRank: 1)
!925 = !DILocation(line: 534, column: 5, scope: !637)
!926 = !DILocation(line: 534, column: 10, scope: !637, atomGroup: 104, atomRank: 1)
!927 = !DILocation(line: 535, column: 7, scope: !637, atomGroup: 105, atomRank: 2)
!928 = !DILocation(line: 536, column: 10, scope: !637, atomGroup: 106, atomRank: 1)
!929 = !DILocation(line: 537, column: 5, scope: !637)
!930 = !DILocation(line: 537, column: 10, scope: !637, atomGroup: 107, atomRank: 1)
!931 = !DILocation(line: 538, column: 7, scope: !637, atomGroup: 108, atomRank: 2)
!932 = !DILocation(line: 539, column: 10, scope: !637, atomGroup: 109, atomRank: 1)
!933 = !DILocation(line: 540, column: 5, scope: !637)
!934 = !DILocation(line: 540, column: 10, scope: !637, atomGroup: 110, atomRank: 1)
!935 = !DILocation(line: 541, column: 7, scope: !637, atomGroup: 111, atomRank: 2)
!936 = !DILocation(line: 542, column: 10, scope: !637, atomGroup: 112, atomRank: 1)
!937 = !DILocation(line: 543, column: 5, scope: !637)
!938 = !DILocation(line: 543, column: 10, scope: !637, atomGroup: 113, atomRank: 1)
!939 = !DILocation(line: 544, column: 7, scope: !637, atomGroup: 114, atomRank: 2)
!940 = !DILocation(line: 545, column: 23, scope: !637)
!941 = !DILocation(line: 545, column: 12, scope: !637)
!942 = !DILocation(line: 545, column: 50, scope: !637)
!943 = !DILocation(line: 545, column: 42, scope: !637)
!944 = !DILocation(line: 545, column: 52, scope: !637)
!945 = !DILocation(line: 545, column: 28, scope: !637)
!946 = !DILocation(line: 545, column: 57, scope: !637)
!947 = !DILocation(line: 545, column: 25, scope: !637)
!948 = !DILocation(line: 545, column: 78, scope: !637)
!949 = !DILocation(line: 545, column: 67, scope: !637)
!950 = !DILocation(line: 545, column: 80, scope: !637)
!951 = !DILocation(line: 545, column: 64, scope: !637)
!952 = !DILocation(line: 546, column: 35, scope: !637)
!953 = !DILocation(line: 546, column: 27, scope: !637)
!954 = !DILocation(line: 546, column: 37, scope: !637)
!955 = !DILocation(line: 546, column: 13, scope: !637)
!956 = !DILocation(line: 546, column: 42, scope: !637)
!957 = !DILocation(line: 545, column: 87, scope: !637, atomGroup: 115, atomRank: 2)
!958 = !DILocation(line: 545, column: 10, scope: !637, atomGroup: 115, atomRank: 1)
!959 = !DILocation(line: 547, column: 5, scope: !637)
!960 = !DILocation(line: 547, column: 10, scope: !637, atomGroup: 116, atomRank: 1)
!961 = !DILocation(line: 548, column: 7, scope: !637, atomGroup: 117, atomRank: 2)
!962 = !DILocation(line: 549, column: 10, scope: !637, atomGroup: 118, atomRank: 1)
!963 = !DILocation(line: 550, column: 5, scope: !637)
!964 = !DILocation(line: 550, column: 10, scope: !637, atomGroup: 119, atomRank: 1)
!965 = !DILocation(line: 551, column: 7, scope: !637, atomGroup: 120, atomRank: 2)
!966 = !DILocation(line: 553, column: 19, scope: !721)
!967 = !DILocation(line: 553, column: 21, scope: !721, atomGroup: 121, atomRank: 2)
!968 = !DILocation(line: 0, scope: !721)
!969 = !DILocation(line: 554, column: 19, scope: !721, atomGroup: 122, atomRank: 2)
!970 = !DILocation(line: 555, column: 21, scope: !721, atomGroup: 123, atomRank: 2)
!971 = !DILocation(line: 560, column: 9, scope: !721)
!972 = !DILocation(line: 560, column: 14, scope: !721, atomGroup: 125, atomRank: 1)
!973 = distinct !DIAssignID()
!974 = !DILocation(line: 561, column: 15, scope: !721, atomGroup: 126, atomRank: 1)
!975 = distinct !DIAssignID()
!976 = !DILocation(line: 562, column: 9, scope: !721)
!977 = !DILocation(line: 562, column: 14, scope: !721, atomGroup: 127, atomRank: 1)
!978 = distinct !DIAssignID()
!979 = !DILocation(line: 563, column: 9, scope: !721)
!980 = !DILocation(line: 563, column: 14, scope: !721, atomGroup: 128, atomRank: 1)
!981 = distinct !DIAssignID()
!982 = !DILocation(line: 564, column: 9, scope: !721)
!983 = !DILocation(line: 564, column: 14, scope: !721, atomGroup: 129, atomRank: 1)
!984 = distinct !DIAssignID()
!985 = !DILocation(line: 565, column: 9, scope: !721)
!986 = !DILocation(line: 565, column: 16, scope: !721, atomGroup: 130, atomRank: 1)
!987 = distinct !DIAssignID()
!988 = !DILocation(line: 566, column: 9, scope: !721)
!989 = !DILocation(line: 566, column: 14, scope: !721, atomGroup: 131, atomRank: 1)
!990 = distinct !DIAssignID()
!991 = !DILocation(line: 567, column: 9, scope: !721)
!992 = !DILocation(line: 567, column: 14, scope: !721, atomGroup: 132, atomRank: 1)
!993 = distinct !DIAssignID()
!994 = !DILocation(line: 568, column: 9, scope: !721)
!995 = !DILocation(line: 568, column: 17, scope: !721, atomGroup: 133, atomRank: 1)
!996 = distinct !DIAssignID()
!997 = !DILocation(line: 569, column: 15, scope: !721)
!998 = !DILocation(line: 569, column: 17, scope: !721, atomGroup: 134, atomRank: 1)
!999 = distinct !DIAssignID()
!1000 = !DILocation(line: 570, column: 15, scope: !721)
!1001 = !DILocation(line: 570, column: 17, scope: !721, atomGroup: 135, atomRank: 1)
!1002 = distinct !DIAssignID()
!1003 = !DILocation(line: 571, column: 15, scope: !721)
!1004 = !DILocation(line: 571, column: 17, scope: !721, atomGroup: 136, atomRank: 1)
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 572, column: 15, scope: !721)
!1007 = !DILocation(line: 572, column: 17, scope: !721, atomGroup: 137, atomRank: 1)
!1008 = distinct !DIAssignID()
!1009 = !DILocation(line: 573, column: 19, scope: !731, atomGroup: 433, atomRank: 1)
!1010 = !DILocation(line: 573, column: 5, scope: !721, atomGroup: 434, atomRank: 1)
!1011 = !DILocation(line: 577, column: 12, scope: !729)
!1012 = !DILocation(line: 577, column: 12, scope: !729, atomGroup: 141, atomRank: 1)
!1013 = !DILocation(line: 577, column: 43, scope: !728, atomGroup: 143, atomRank: 2)
!1014 = !DILocation(line: 577, column: 42, scope: !728, atomGroup: 143, atomRank: 1)
!1015 = !DILocation(line: 0, scope: !728)
!1016 = !DILocation(line: 577, column: 72, scope: !728, atomGroup: 145, atomRank: 2)
!1017 = !DILocation(line: 577, column: 68, scope: !728, atomGroup: 144, atomRank: 2)
!1018 = !DILocation(line: 577, column: 68, scope: !728, atomGroup: 145, atomRank: 1)
!1019 = !DILocation(line: 577, column: 67, scope: !728, atomGroup: 144, atomRank: 1)
!1020 = distinct !DIAssignID()
!1021 = !DILocation(line: 577, column: 89, scope: !728)
!1022 = !DILocation(line: 579, column: 16, scope: !730, atomGroup: 146, atomRank: 2)
!1023 = !DILocation(line: 580, column: 21, scope: !730, atomGroup: 147, atomRank: 2)
!1024 = !DILocation(line: 580, column: 19, scope: !730, atomGroup: 147, atomRank: 1)
!1025 = distinct !DIAssignID()
!1026 = !DILocation(line: 581, column: 19, scope: !730, atomGroup: 148, atomRank: 1)
!1027 = distinct !DIAssignID()
!1028 = !DILocation(line: 582, column: 21, scope: !730, atomGroup: 149, atomRank: 2)
!1029 = !DILocation(line: 582, column: 19, scope: !730, atomGroup: 149, atomRank: 1)
!1030 = distinct !DIAssignID()
!1031 = !DILocation(line: 583, column: 19, scope: !730, atomGroup: 150, atomRank: 1)
!1032 = distinct !DIAssignID()
!1033 = !DILocation(line: 584, column: 25, scope: !730)
!1034 = !DILocation(line: 584, column: 31, scope: !730)
!1035 = distinct !DIAssignID()
!1036 = !DILocation(line: 585, column: 20, scope: !730)
!1037 = !DILocation(line: 585, column: 20, scope: !730, atomGroup: 152, atomRank: 2)
!1038 = distinct !DIAssignID()
!1039 = !DILocation(line: 587, column: 20, scope: !730, atomGroup: 154, atomRank: 2)
!1040 = !DILocation(line: 587, column: 20, scope: !730, atomGroup: 154, atomRank: 1)
!1041 = distinct !DIAssignID()
!1042 = !DILocation(line: 588, column: 26, scope: !730)
!1043 = !DILocation(line: 588, column: 32, scope: !730)
!1044 = !DILocation(line: 588, column: 38, scope: !730)
!1045 = distinct !DIAssignID()
!1046 = !DILocation(line: 589, column: 20, scope: !730)
!1047 = !DILocation(line: 589, column: 20, scope: !730, atomGroup: 156, atomRank: 2)
!1048 = distinct !DIAssignID()
!1049 = !DILocation(line: 591, column: 20, scope: !730, atomGroup: 158, atomRank: 2)
!1050 = !DILocation(line: 591, column: 20, scope: !730, atomGroup: 158, atomRank: 1)
!1051 = distinct !DIAssignID()
!1052 = !DILocation(line: 594, column: 16, scope: !730)
!1053 = !DILocation(line: 594, column: 32, scope: !730)
!1054 = !DILocation(line: 594, column: 46, scope: !730)
!1055 = !DILocation(line: 594, column: 9, scope: !730)
!1056 = !DILocation(line: 595, column: 74, scope: !730)
!1057 = !DILocation(line: 595, column: 64, scope: !730)
!1058 = !DILocation(line: 595, column: 78, scope: !730)
!1059 = !DILocation(line: 595, column: 61, scope: !730, atomGroup: 161, atomRank: 2)
!1060 = !DILocation(line: 573, column: 25, scope: !731, atomGroup: 162, atomRank: 2)
!1061 = !DILocation(line: 573, column: 19, scope: !731, atomGroup: 139, atomRank: 1)
!1062 = !DILocation(line: 573, column: 5, scope: !721, atomGroup: 140, atomRank: 1)
!1063 = distinct !{!1063, !1064, !1065}
!1064 = !DILocation(line: 573, column: 5, scope: !721)
!1065 = !DILocation(line: 596, column: 5, scope: !721)
!1066 = !DILocation(line: 598, column: 19, scope: !637)
!1067 = !DILocation(line: 598, column: 5, scope: !637)
!1068 = !DILocation(line: 599, column: 1, scope: !637)
!1069 = !DILocation(line: 599, column: 1, scope: !637, atomGroup: 164, atomRank: 1)
!1070 = !DILocation(line: 606, column: 9, scope: !292, atomGroup: 1, atomRank: 3)
!1071 = !DILocation(line: 606, column: 9, scope: !292, atomGroup: 1, atomRank: 2)
!1072 = !DILocation(line: 0, scope: !292)
!1073 = !DILocation(line: 607, column: 10, scope: !292, atomGroup: 2, atomRank: 1)
!1074 = !DILocation(line: 608, column: 5, scope: !292)
!1075 = !DILocation(line: 608, column: 10, scope: !292, atomGroup: 3, atomRank: 1)
!1076 = !DILocation(line: 609, column: 7, scope: !292, atomGroup: 4, atomRank: 2)
!1077 = !DILocation(line: 610, column: 19, scope: !292)
!1078 = !DILocation(line: 610, column: 25, scope: !292)
!1079 = !DILocation(line: 610, column: 12, scope: !292)
!1080 = !DILocation(line: 610, column: 12, scope: !292, atomGroup: 5, atomRank: 3)
!1081 = !DILocation(line: 610, column: 10, scope: !292, atomGroup: 5, atomRank: 1)
!1082 = !DILocation(line: 611, column: 5, scope: !292)
!1083 = !DILocation(line: 611, column: 10, scope: !292, atomGroup: 6, atomRank: 1)
!1084 = !DILocation(line: 612, column: 7, scope: !292, atomGroup: 7, atomRank: 2)
!1085 = !DILocation(line: 613, column: 10, scope: !292, atomGroup: 8, atomRank: 1)
!1086 = !DILocation(line: 614, column: 5, scope: !292)
!1087 = !DILocation(line: 614, column: 10, scope: !292, atomGroup: 9, atomRank: 1)
!1088 = !DILocation(line: 615, column: 7, scope: !292, atomGroup: 10, atomRank: 2)
!1089 = !DILocation(line: 616, column: 10, scope: !292, atomGroup: 11, atomRank: 1)
!1090 = !DILocation(line: 617, column: 5, scope: !292)
!1091 = !DILocation(line: 617, column: 10, scope: !292, atomGroup: 12, atomRank: 1)
!1092 = !DILocation(line: 618, column: 7, scope: !292, atomGroup: 13, atomRank: 2)
!1093 = !DILocation(line: 619, column: 10, scope: !292, atomGroup: 14, atomRank: 1)
!1094 = !DILocation(line: 620, column: 5, scope: !292)
!1095 = !DILocation(line: 620, column: 10, scope: !292, atomGroup: 15, atomRank: 1)
!1096 = !DILocation(line: 621, column: 7, scope: !292, atomGroup: 16, atomRank: 2)
!1097 = !DILocation(line: 622, column: 10, scope: !292, atomGroup: 17, atomRank: 1)
!1098 = !DILocation(line: 623, column: 5, scope: !292)
!1099 = !DILocation(line: 623, column: 10, scope: !292, atomGroup: 18, atomRank: 1)
!1100 = !DILocation(line: 624, column: 7, scope: !292, atomGroup: 19, atomRank: 2)
!1101 = !DILocation(line: 625, column: 10, scope: !292, atomGroup: 20, atomRank: 1)
!1102 = !DILocation(line: 626, column: 5, scope: !292)
!1103 = !DILocation(line: 626, column: 10, scope: !292, atomGroup: 21, atomRank: 1)
!1104 = !DILocation(line: 627, column: 7, scope: !292, atomGroup: 22, atomRank: 2)
!1105 = !DILocation(line: 628, column: 19, scope: !292)
!1106 = !DILocation(line: 628, column: 5, scope: !292)
!1107 = !DILocation(line: 629, column: 1, scope: !292, atomGroup: 23, atomRank: 1)
!1108 = !DISubprogram(name: "Battle_GetWork", scope: !185, file: !185, line: 263, type: !1109, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{!1111}
!1111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1112, size: 64)
!1112 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !185, line: 260, baseType: !1113)
!1113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !185, line: 252, size: 53248, elements: !1114)
!1114 = !{!1115, !1208, !1218, !1246, !1263, !1264, !1265}
!1115 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !1113, file: !185, line: 253, baseType: !1116, size: 11584)
!1116 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !185, line: 210, baseType: !1117)
!1117 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !185, line: 201, size: 11584, elements: !1118)
!1118 = !{!1119, !1122, !1123, !1136, !1149, !1150, !1206, !1207}
!1119 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1117, file: !185, line: 202, baseType: !1120, size: 32)
!1120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 32, elements: !1121)
!1121 = !{!208}
!1122 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1117, file: !185, line: 203, baseType: !54, size: 32, offset: 32)
!1123 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1117, file: !185, line: 204, baseType: !1124, size: 288, offset: 64)
!1124 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !185, line: 189, baseType: !1125)
!1125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !185, line: 179, size: 288, elements: !1126)
!1126 = !{!1127, !1128, !1129, !1130, !1131, !1132, !1133, !1134, !1135}
!1127 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1125, file: !185, line: 180, baseType: !54, size: 32)
!1128 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1125, file: !185, line: 181, baseType: !54, size: 32, offset: 32)
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1125, file: !185, line: 182, baseType: !54, size: 32, offset: 64)
!1130 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1125, file: !185, line: 183, baseType: !54, size: 32, offset: 96)
!1131 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1125, file: !185, line: 184, baseType: !54, size: 32, offset: 128)
!1132 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1125, file: !185, line: 185, baseType: !54, size: 32, offset: 160)
!1133 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1125, file: !185, line: 186, baseType: !54, size: 32, offset: 192)
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1125, file: !185, line: 187, baseType: !54, size: 32, offset: 224)
!1135 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1125, file: !185, line: 188, baseType: !54, size: 32, offset: 256)
!1136 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1117, file: !185, line: 205, baseType: !1137, size: 1152, offset: 352)
!1137 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !185, line: 198, baseType: !1138)
!1138 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !185, line: 192, size: 1152, elements: !1139)
!1139 = !{!1140, !1141, !1143, !1144, !1145}
!1140 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1138, file: !185, line: 193, baseType: !54, size: 32)
!1141 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1138, file: !185, line: 194, baseType: !1142, size: 64, offset: 32)
!1142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 64, elements: !232)
!1143 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1138, file: !185, line: 195, baseType: !1142, size: 64, offset: 96)
!1144 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1138, file: !185, line: 196, baseType: !54, size: 32, offset: 160)
!1145 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1138, file: !185, line: 197, baseType: !1146, size: 960, offset: 192)
!1146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 960, elements: !1147)
!1147 = !{!1148}
!1148 = !DISubrange(count: 120)
!1149 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1117, file: !185, line: 206, baseType: !54, size: 32, offset: 1504)
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1117, file: !185, line: 207, baseType: !1151, size: 9984, offset: 1536)
!1151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1152, size: 9984, elements: !232)
!1152 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !185, line: 176, baseType: !1153)
!1153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !185, line: 162, size: 4992, elements: !1154)
!1154 = !{!1155, !1156, !1184, !1185, !1186, !1187, !1188, !1189, !1190, !1196, !1203, !1204, !1205}
!1155 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1153, file: !185, line: 163, baseType: !54, size: 32)
!1156 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1153, file: !185, line: 164, baseType: !1157, size: 4000, offset: 32)
!1157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1158, size: 4000, elements: !1182)
!1158 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !185, line: 147, baseType: !1159)
!1159 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !185, line: 132, size: 800, elements: !1160)
!1160 = !{!1161, !1162, !1163, !1164, !1165, !1166, !1174, !1176, !1177, !1179, !1180}
!1161 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1159, file: !185, line: 133, baseType: !54, size: 32)
!1162 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1159, file: !185, line: 134, baseType: !54, size: 32, offset: 32)
!1163 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1159, file: !185, line: 135, baseType: !54, size: 32, offset: 64)
!1164 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1159, file: !185, line: 136, baseType: !54, size: 32, offset: 96)
!1165 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1159, file: !185, line: 137, baseType: !29, size: 32, offset: 128)
!1166 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1159, file: !185, line: 138, baseType: !1167, size: 128, offset: 160)
!1167 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !185, line: 129, baseType: !1168)
!1168 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !185, line: 127, size: 128, elements: !1169)
!1169 = !{!1170}
!1170 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1168, file: !185, line: 128, baseType: !1171, size: 128)
!1171 = !DICompositeType(tag: DW_TAG_array_type, baseType: !151, size: 128, elements: !1172)
!1172 = !{!1173}
!1173 = !DISubrange(count: 8)
!1174 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1159, file: !185, line: 139, baseType: !1175, size: 256, offset: 288)
!1175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 256, elements: !1172)
!1176 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1159, file: !185, line: 141, baseType: !54, size: 32, offset: 544)
!1177 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1159, file: !185, line: 143, baseType: !1178, size: 128, offset: 576)
!1178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 128, elements: !1121)
!1179 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1159, file: !185, line: 144, baseType: !658, size: 32, offset: 704)
!1180 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1159, file: !185, line: 146, baseType: !1181, size: 64, offset: 736)
!1181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !658, size: 64, elements: !232)
!1182 = !{!1183}
!1183 = !DISubrange(count: 5)
!1184 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1153, file: !185, line: 165, baseType: !54, size: 32, offset: 4032)
!1185 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1153, file: !185, line: 166, baseType: !54, size: 32, offset: 4064)
!1186 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1153, file: !185, line: 167, baseType: !54, size: 32, offset: 4096)
!1187 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1153, file: !185, line: 168, baseType: !54, size: 32, offset: 4128)
!1188 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1153, file: !185, line: 169, baseType: !54, size: 32, offset: 4160)
!1189 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1153, file: !185, line: 170, baseType: !54, size: 32, offset: 4192)
!1190 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1153, file: !185, line: 171, baseType: !1191, size: 512, offset: 4224)
!1191 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !185, line: 159, baseType: !1192)
!1192 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !185, line: 157, size: 512, elements: !1193)
!1193 = !{!1194}
!1194 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1192, file: !185, line: 158, baseType: !1195, size: 512)
!1195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 512, elements: !1172)
!1196 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1153, file: !185, line: 172, baseType: !1197, size: 96, offset: 4736)
!1197 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !185, line: 154, baseType: !1198)
!1198 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !185, line: 150, size: 96, elements: !1199)
!1199 = !{!1200, !1201, !1202}
!1200 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1198, file: !185, line: 151, baseType: !54, size: 32)
!1201 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1198, file: !185, line: 152, baseType: !54, size: 32, offset: 32)
!1202 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1198, file: !185, line: 153, baseType: !54, size: 32, offset: 64)
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1153, file: !185, line: 173, baseType: !1197, size: 96, offset: 4832)
!1204 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1153, file: !185, line: 174, baseType: !54, size: 32, offset: 4928)
!1205 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1153, file: !185, line: 175, baseType: !54, size: 32, offset: 4960)
!1206 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1117, file: !185, line: 208, baseType: !54, size: 32, offset: 11520)
!1207 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1117, file: !185, line: 209, baseType: !54, size: 32, offset: 11552)
!1208 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1113, file: !185, line: 254, baseType: !1209, size: 40064, offset: 11584)
!1209 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !185, line: 217, baseType: !1210)
!1210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !185, line: 213, size: 40064, elements: !1211)
!1211 = !{!1212, !1213, !1214}
!1212 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1210, file: !185, line: 214, baseType: !54, size: 32)
!1213 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1210, file: !185, line: 215, baseType: !54, size: 32, offset: 32)
!1214 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1210, file: !185, line: 216, baseType: !1215, size: 40000, offset: 64)
!1215 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1158, size: 40000, elements: !1216)
!1216 = !{!1217}
!1217 = !DISubrange(count: 50)
!1218 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1113, file: !185, line: 255, baseType: !1219, size: 576, offset: 51648)
!1219 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !185, line: 233, baseType: !1220)
!1220 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !185, line: 221, size: 576, elements: !1221)
!1221 = !{!1222, !1223, !1224, !1225, !1226, !1227, !1228, !1229, !1230, !1232, !1245}
!1222 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1220, file: !185, line: 222, baseType: !54, size: 32)
!1223 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1220, file: !185, line: 223, baseType: !54, size: 32, offset: 32)
!1224 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1220, file: !185, line: 224, baseType: !54, size: 32, offset: 64)
!1225 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1220, file: !185, line: 225, baseType: !54, size: 32, offset: 96)
!1226 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1220, file: !185, line: 226, baseType: !32, size: 64, offset: 128)
!1227 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1220, file: !185, line: 227, baseType: !54, size: 32, offset: 192)
!1228 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1220, file: !185, line: 228, baseType: !1142, size: 64, offset: 224)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1220, file: !185, line: 229, baseType: !1142, size: 64, offset: 288)
!1230 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1220, file: !185, line: 230, baseType: !1231, size: 64, offset: 352)
!1231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 64, elements: !232)
!1232 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1220, file: !185, line: 231, baseType: !1233, size: 128, offset: 416)
!1233 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !185, line: 124, baseType: !1234)
!1234 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !185, line: 116, size: 128, elements: !1235)
!1235 = !{!1236, !1237, !1240, !1241, !1242, !1243, !1244}
!1236 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1234, file: !185, line: 117, baseType: !36, size: 32)
!1237 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1234, file: !185, line: 118, baseType: !1238, size: 16, offset: 32)
!1238 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !23, line: 15, baseType: !1239)
!1239 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1240 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1234, file: !185, line: 119, baseType: !1238, size: 16, offset: 48)
!1241 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1234, file: !185, line: 120, baseType: !1238, size: 16, offset: 64)
!1242 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1234, file: !185, line: 121, baseType: !1238, size: 16, offset: 80)
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1234, file: !185, line: 122, baseType: !1238, size: 16, offset: 96)
!1244 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1234, file: !185, line: 123, baseType: !1238, size: 16, offset: 112)
!1245 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1220, file: !185, line: 232, baseType: !54, size: 32, offset: 544)
!1246 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1113, file: !185, line: 256, baseType: !1247, size: 896, offset: 52224)
!1247 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !185, line: 249, baseType: !1248)
!1248 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !185, line: 243, size: 896, elements: !1249)
!1249 = !{!1250, !1251, !1252, !1261, !1262}
!1250 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1248, file: !185, line: 244, baseType: !54, size: 32)
!1251 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1248, file: !185, line: 245, baseType: !54, size: 32, offset: 32)
!1252 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1248, file: !185, line: 246, baseType: !1253, size: 768, offset: 64)
!1253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1254, size: 768, elements: !232)
!1254 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !185, line: 240, baseType: !1255)
!1255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !185, line: 236, size: 384, elements: !1256)
!1256 = !{!1257, !1259, !1260}
!1257 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1255, file: !185, line: 237, baseType: !1258, size: 128)
!1258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 128, elements: !232)
!1259 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1255, file: !185, line: 238, baseType: !1258, size: 128, offset: 128)
!1260 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1255, file: !185, line: 239, baseType: !1258, size: 128, offset: 256)
!1261 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1248, file: !185, line: 247, baseType: !54, size: 32, offset: 832)
!1262 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1248, file: !185, line: 248, baseType: !54, size: 32, offset: 864)
!1263 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1113, file: !185, line: 257, baseType: !32, size: 64, offset: 53120)
!1264 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1113, file: !185, line: 258, baseType: !54, size: 32, offset: 53184)
!1265 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !1113, file: !185, line: 259, baseType: !54, size: 32, offset: 53216)
!1266 = distinct !DISubprogram(name: "StgPanBlur_UpdateView", scope: !17, file: !17, line: 256, type: !1267, scopeLine: 256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1269, keyInstructions: true)
!1267 = !DISubroutineType(types: !1268)
!1268 = !{!54, !640}
!1269 = !{!1270, !1271, !1272, !1273, !1274, !1275, !1276, !1318, !1319, !1320}
!1270 = !DILocalVariable(name: "view", arg: 1, scope: !1266, file: !17, line: 256, type: !640)
!1271 = !DILocalVariable(name: "side", scope: !1266, file: !17, line: 257, type: !6)
!1272 = !DILocalVariable(name: "sp", scope: !1266, file: !17, line: 258, type: !5)
!1273 = !DILocalVariable(name: "move", scope: !1266, file: !17, line: 259, type: !6)
!1274 = !DILocalVariable(name: "dirCur", scope: !1266, file: !17, line: 260, type: !6)
!1275 = !DILocalVariable(name: "dirPrev", scope: !1266, file: !17, line: 261, type: !6)
!1276 = !DILocalVariable(name: "cam", scope: !1266, file: !17, line: 262, type: !1277)
!1277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1278, size: 32)
!1278 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCamView", file: !1279, line: 108, baseType: !1280)
!1279 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!1280 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCamView", file: !1279, line: 100, size: 5248, elements: !1281)
!1281 = !{!1282, !1312, !1313, !1314, !1315, !1316, !1317}
!1282 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !1280, file: !1279, line: 101, baseType: !1283, size: 4864, align: 128)
!1283 = !DIDerivedType(tag: DW_TAG_typedef, name: "View", file: !1279, line: 92, baseType: !1284)
!1284 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "View", file: !1279, line: 65, size: 4864, align: 128, elements: !1285)
!1285 = !{!1286, !1287, !1288, !1289, !1290, !1291, !1292, !1293, !1294, !1295, !1296, !1297, !1298, !1299, !1300, !1301, !1302, !1303, !1304, !1305, !1306, !1307, !1308, !1309, !1310, !1311}
!1286 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !1284, file: !1279, line: 66, baseType: !202, size: 512)
!1287 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !1284, file: !1279, line: 67, baseType: !202, size: 512, offset: 512)
!1288 = !DIDerivedType(tag: DW_TAG_member, name: "view2screen", scope: !1284, file: !1279, line: 68, baseType: !202, size: 512, offset: 1024)
!1289 = !DIDerivedType(tag: DW_TAG_member, name: "view2clip", scope: !1284, file: !1279, line: 69, baseType: !202, size: 512, offset: 1536)
!1290 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !1284, file: !1279, line: 70, baseType: !202, size: 512, offset: 2048)
!1291 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !1284, file: !1279, line: 71, baseType: !202, size: 512, offset: 2560)
!1292 = !DIDerivedType(tag: DW_TAG_member, name: "world2clip", scope: !1284, file: !1279, line: 72, baseType: !202, size: 512, offset: 3072)
!1293 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C0", scope: !1284, file: !1279, line: 73, baseType: !202, size: 512, offset: 3584)
!1294 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !1284, file: !1279, line: 74, baseType: !54, size: 32, offset: 4096)
!1295 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !1284, file: !1279, line: 75, baseType: !54, size: 32, offset: 4128)
!1296 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !1284, file: !1279, line: 76, baseType: !54, size: 32, offset: 4160)
!1297 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !1284, file: !1279, line: 77, baseType: !54, size: 32, offset: 4192)
!1298 = !DIDerivedType(tag: DW_TAG_member, name: "screenSize", scope: !1284, file: !1279, line: 78, baseType: !6, size: 128, offset: 4224)
!1299 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1284, file: !1279, line: 79, baseType: !6, size: 128, offset: 4352)
!1300 = !DIDerivedType(tag: DW_TAG_member, name: "aspect", scope: !1284, file: !1279, line: 80, baseType: !29, size: 32, offset: 4480)
!1301 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !1284, file: !1279, line: 81, baseType: !29, size: 32, offset: 4512)
!1302 = !DIDerivedType(tag: DW_TAG_member, name: "aspectX", scope: !1284, file: !1279, line: 82, baseType: !29, size: 32, offset: 4544)
!1303 = !DIDerivedType(tag: DW_TAG_member, name: "aspectY", scope: !1284, file: !1279, line: 83, baseType: !29, size: 32, offset: 4576)
!1304 = !DIDerivedType(tag: DW_TAG_member, name: "centerX", scope: !1284, file: !1279, line: 84, baseType: !29, size: 32, offset: 4608)
!1305 = !DIDerivedType(tag: DW_TAG_member, name: "centerY", scope: !1284, file: !1279, line: 85, baseType: !29, size: 32, offset: 4640)
!1306 = !DIDerivedType(tag: DW_TAG_member, name: "zMin", scope: !1284, file: !1279, line: 86, baseType: !29, size: 32, offset: 4672)
!1307 = !DIDerivedType(tag: DW_TAG_member, name: "zMax", scope: !1284, file: !1279, line: 87, baseType: !29, size: 32, offset: 4704)
!1308 = !DIDerivedType(tag: DW_TAG_member, name: "nearZ", scope: !1284, file: !1279, line: 88, baseType: !29, size: 32, offset: 4736)
!1309 = !DIDerivedType(tag: DW_TAG_member, name: "farZ", scope: !1284, file: !1279, line: 89, baseType: !29, size: 32, offset: 4768)
!1310 = !DIDerivedType(tag: DW_TAG_member, name: "unk258", scope: !1284, file: !1279, line: 90, baseType: !29, size: 32, offset: 4800)
!1311 = !DIDerivedType(tag: DW_TAG_member, name: "unk25C", scope: !1284, file: !1279, line: 91, baseType: !29, size: 32, offset: 4832)
!1312 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1280, file: !1279, line: 102, baseType: !6, size: 128, offset: 4864)
!1313 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !1280, file: !1279, line: 103, baseType: !6, size: 128, offset: 4992)
!1314 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !1280, file: !1279, line: 104, baseType: !54, size: 32, offset: 5120)
!1315 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !1280, file: !1279, line: 105, baseType: !54, size: 32, offset: 5152)
!1316 = !DIDerivedType(tag: DW_TAG_member, name: "priority", scope: !1280, file: !1279, line: 106, baseType: !54, size: 32, offset: 5184)
!1317 = !DIDerivedType(tag: DW_TAG_member, name: "unk28C", scope: !1280, file: !1279, line: 107, baseType: !54, size: 32, offset: 5216)
!1318 = !DILocalVariable(name: "dist", scope: !1266, file: !17, line: 263, type: !29)
!1319 = !DILocalVariable(name: "i", scope: !1266, file: !17, line: 264, type: !54)
!1320 = !DILocalVariable(name: "a", scope: !1321, file: !17, line: 307, type: !54)
!1321 = distinct !DILexicalBlock(scope: !1322, file: !17, line: 306, column: 29)
!1322 = distinct !DILexicalBlock(scope: !1266, file: !17, line: 306, column: 5)
!1323 = distinct !DIAssignID()
!1324 = !DILocation(line: 0, scope: !1266)
!1325 = distinct !DIAssignID()
!1326 = distinct !DIAssignID()
!1327 = distinct !DIAssignID()
!1328 = !DILocation(line: 257, column: 5, scope: !1266)
!1329 = !DILocation(line: 257, column: 10, scope: !1266, atomGroup: 1, atomRank: 1)
!1330 = distinct !DIAssignID()
!1331 = !DILocation(line: 258, column: 32, scope: !1266, atomGroup: 2, atomRank: 2)
!1332 = !DILocation(line: 259, column: 5, scope: !1266)
!1333 = !DILocation(line: 259, column: 10, scope: !1266, atomGroup: 3, atomRank: 1)
!1334 = distinct !DIAssignID()
!1335 = !DILocation(line: 260, column: 5, scope: !1266)
!1336 = !DILocation(line: 260, column: 10, scope: !1266, atomGroup: 4, atomRank: 1)
!1337 = distinct !DIAssignID()
!1338 = !DILocation(line: 261, column: 5, scope: !1266)
!1339 = !DILocation(line: 261, column: 10, scope: !1266, atomGroup: 5, atomRank: 1)
!1340 = distinct !DIAssignID()
!1341 = !DILocation(line: 266, column: 12, scope: !1266)
!1342 = !DILocation(line: 266, column: 33, scope: !1266)
!1343 = !DILocation(line: 266, column: 12, scope: !1266, atomGroup: 6, atomRank: 2)
!1344 = !DILocation(line: 268, column: 21, scope: !1266)
!1345 = !DILocation(line: 268, column: 5, scope: !1266)
!1346 = !DILocation(line: 269, column: 42, scope: !1266)
!1347 = !DILocation(line: 269, column: 31, scope: !1266)
!1348 = !DILocation(line: 269, column: 5, scope: !1266)
!1349 = !DILocation(line: 270, column: 5, scope: !1266)
!1350 = !DILocation(line: 270, column: 23, scope: !1266, atomGroup: 8, atomRank: 1)
!1351 = !DILocation(line: 271, column: 5, scope: !1266)
!1352 = !DILocation(line: 271, column: 24, scope: !1266, atomGroup: 9, atomRank: 1)
!1353 = !DILocation(line: 272, column: 5, scope: !1266)
!1354 = !DILocation(line: 273, column: 5, scope: !1266)
!1355 = !DILocation(line: 274, column: 5, scope: !1266)
!1356 = !DILocation(line: 275, column: 5, scope: !1266)
!1357 = !DILocation(line: 277, column: 16, scope: !1358, atomGroup: 10, atomRank: 2)
!1358 = distinct !DILexicalBlock(scope: !1266, file: !17, line: 276, column: 8)
!1359 = !DILocation(line: 279, column: 14, scope: !1360, atomGroup: 11, atomRank: 2)
!1360 = distinct !DILexicalBlock(scope: !1266, file: !17, line: 279, column: 9)
!1361 = !DILocation(line: 279, column: 14, scope: !1360, atomGroup: 11, atomRank: 1)
!1362 = !DILocation(line: 280, column: 18, scope: !1363, atomGroup: 12, atomRank: 2)
!1363 = distinct !DILexicalBlock(scope: !1364, file: !17, line: 280, column: 13)
!1364 = distinct !DILexicalBlock(scope: !1360, file: !17, line: 279, column: 32)
!1365 = !DILocation(line: 280, column: 18, scope: !1363, atomGroup: 12, atomRank: 1)
!1366 = !DILocation(line: 281, column: 19, scope: !1367)
!1367 = distinct !DILexicalBlock(scope: !1363, file: !17, line: 280, column: 35)
!1368 = !DILocation(line: 281, column: 28, scope: !1367)
!1369 = !DILocation(line: 281, column: 28, scope: !1367, atomGroup: 13, atomRank: 2)
!1370 = !DILocation(line: 281, column: 28, scope: !1367, atomGroup: 13, atomRank: 1)
!1371 = !DILocation(line: 282, column: 9, scope: !1367)
!1372 = !DILocation(line: 283, column: 18, scope: !1373, atomGroup: 14, atomRank: 2)
!1373 = distinct !DILexicalBlock(scope: !1364, file: !17, line: 283, column: 13)
!1374 = !DILocation(line: 283, column: 35, scope: !1373, atomGroup: 14, atomRank: 1)
!1375 = !DILocation(line: 284, column: 19, scope: !1376)
!1376 = distinct !DILexicalBlock(scope: !1373, file: !17, line: 283, column: 60)
!1377 = !DILocation(line: 284, column: 28, scope: !1376)
!1378 = !DILocation(line: 284, column: 28, scope: !1376, atomGroup: 16, atomRank: 2)
!1379 = !DILocation(line: 284, column: 28, scope: !1376, atomGroup: 16, atomRank: 1)
!1380 = !DILocation(line: 285, column: 9, scope: !1376)
!1381 = !DILocation(line: 286, column: 18, scope: !1382, atomGroup: 17, atomRank: 2)
!1382 = distinct !DILexicalBlock(scope: !1364, file: !17, line: 286, column: 13)
!1383 = !DILocation(line: 286, column: 18, scope: !1382, atomGroup: 17, atomRank: 1)
!1384 = !DILocation(line: 287, column: 28, scope: !1385, atomGroup: 18, atomRank: 2)
!1385 = distinct !DILexicalBlock(scope: !1382, file: !17, line: 286, column: 35)
!1386 = !DILocation(line: 287, column: 28, scope: !1385, atomGroup: 18, atomRank: 1)
!1387 = !DILocation(line: 288, column: 9, scope: !1385)
!1388 = !DILocation(line: 290, column: 15, scope: !1389)
!1389 = distinct !DILexicalBlock(scope: !1360, file: !17, line: 289, column: 12)
!1390 = !DILocation(line: 290, column: 24, scope: !1389)
!1391 = !DILocation(line: 290, column: 24, scope: !1389, atomGroup: 19, atomRank: 2)
!1392 = !DILocation(line: 290, column: 24, scope: !1389, atomGroup: 19, atomRank: 1)
!1393 = !DILocation(line: 292, column: 15, scope: !1394)
!1394 = distinct !DILexicalBlock(scope: !1266, file: !17, line: 292, column: 9)
!1395 = !DILocation(line: 292, column: 24, scope: !1394, atomGroup: 20, atomRank: 2)
!1396 = !DILocation(line: 292, column: 24, scope: !1394, atomGroup: 20, atomRank: 1)
!1397 = !DILocation(line: 293, column: 24, scope: !1398, atomGroup: 21, atomRank: 1)
!1398 = distinct !DILexicalBlock(scope: !1394, file: !17, line: 292, column: 41)
!1399 = !DILocation(line: 295, column: 24, scope: !1400, atomGroup: 457, atomRank: 1)
!1400 = distinct !DILexicalBlock(scope: !1266, file: !17, line: 295, column: 9)
!1401 = !DILocation(line: 295, column: 24, scope: !1400, atomGroup: 22, atomRank: 2)
!1402 = !DILocation(line: 295, column: 24, scope: !1400, atomGroup: 22, atomRank: 1)
!1403 = !DILocation(line: 296, column: 24, scope: !1404, atomGroup: 23, atomRank: 1)
!1404 = distinct !DILexicalBlock(scope: !1400, file: !17, line: 295, column: 34)
!1405 = !DILocation(line: 297, column: 9, scope: !1404, atomGroup: 24, atomRank: 1)
!1406 = !DILocation(line: 307, column: 40, scope: !1321)
!1407 = !DILocation(line: 299, column: 22, scope: !1266)
!1408 = !DILocation(line: 299, column: 24, scope: !1266, atomGroup: 25, atomRank: 2)
!1409 = !DILocation(line: 299, column: 11, scope: !1266)
!1410 = !DILocation(line: 300, column: 20, scope: !1411, atomGroup: 26, atomRank: 2)
!1411 = distinct !DILexicalBlock(scope: !1266, file: !17, line: 300, column: 9)
!1412 = !DILocation(line: 300, column: 20, scope: !1411, atomGroup: 26, atomRank: 1)
!1413 = !DILocation(line: 303, column: 20, scope: !1414, atomGroup: 28, atomRank: 2)
!1414 = distinct !DILexicalBlock(scope: !1266, file: !17, line: 303, column: 9)
!1415 = !DILocation(line: 303, column: 20, scope: !1414, atomGroup: 28, atomRank: 1)
!1416 = !DILocation(line: 307, column: 23, scope: !1321)
!1417 = !DILocation(line: 307, column: 32, scope: !1321)
!1418 = !DILocation(line: 307, column: 17, scope: !1321, atomGroup: 33, atomRank: 2)
!1419 = !DILocation(line: 0, scope: !1321)
!1420 = !DILocation(line: 309, column: 15, scope: !1421, atomGroup: 34, atomRank: 1)
!1421 = distinct !DILexicalBlock(scope: !1321, file: !17, line: 309, column: 13)
!1422 = !DILocation(line: 312, column: 74, scope: !1321, atomGroup: 36, atomRank: 1)
!1423 = !DILocation(line: 313, column: 9, scope: !1321)
!1424 = !DILocation(line: 313, column: 74, scope: !1321, atomGroup: 37, atomRank: 1)
!1425 = !DILocation(line: 314, column: 9, scope: !1321)
!1426 = !DILocation(line: 314, column: 74, scope: !1321, atomGroup: 38, atomRank: 1)
!1427 = !DILocation(line: 315, column: 9, scope: !1321)
!1428 = !DILocation(line: 315, column: 74, scope: !1321, atomGroup: 39, atomRank: 1)
!1429 = !DILocation(line: 316, column: 9, scope: !1321)
!1430 = !DILocation(line: 316, column: 74, scope: !1321, atomGroup: 40, atomRank: 1)
!1431 = !DILocation(line: 317, column: 9, scope: !1321)
!1432 = !DILocation(line: 317, column: 74, scope: !1321, atomGroup: 41, atomRank: 1)
!1433 = !DILocation(line: 318, column: 9, scope: !1321)
!1434 = !DILocation(line: 318, column: 74, scope: !1321, atomGroup: 42, atomRank: 1)
!1435 = !DILocation(line: 319, column: 76, scope: !1321, atomGroup: 43, atomRank: 2)
!1436 = !DILocation(line: 319, column: 9, scope: !1321)
!1437 = !DILocation(line: 319, column: 74, scope: !1321, atomGroup: 43, atomRank: 1)
!1438 = !DILocation(line: 307, column: 49, scope: !1321, atomGroup: 460, atomRank: 3)
!1439 = !DILocation(line: 307, column: 17, scope: !1321, atomGroup: 460, atomRank: 2)
!1440 = !DILocation(line: 309, column: 15, scope: !1421, atomGroup: 461, atomRank: 1)
!1441 = !DILocation(line: 312, column: 92, scope: !1321)
!1442 = !DILocation(line: 312, column: 84, scope: !1321, atomGroup: 462, atomRank: 2)
!1443 = !DILocation(line: 312, column: 9, scope: !1321)
!1444 = !DILocation(line: 312, column: 74, scope: !1321, atomGroup: 462, atomRank: 1)
!1445 = !DILocation(line: 313, column: 74, scope: !1321, atomGroup: 463, atomRank: 1)
!1446 = !DILocation(line: 314, column: 74, scope: !1321, atomGroup: 464, atomRank: 1)
!1447 = !DILocation(line: 315, column: 74, scope: !1321, atomGroup: 465, atomRank: 1)
!1448 = !DILocation(line: 316, column: 74, scope: !1321, atomGroup: 466, atomRank: 1)
!1449 = !DILocation(line: 317, column: 74, scope: !1321, atomGroup: 467, atomRank: 1)
!1450 = !DILocation(line: 318, column: 74, scope: !1321, atomGroup: 468, atomRank: 1)
!1451 = !DILocation(line: 319, column: 76, scope: !1321, atomGroup: 469, atomRank: 2)
!1452 = !DILocation(line: 319, column: 74, scope: !1321, atomGroup: 469, atomRank: 1)
!1453 = !DILocation(line: 322, column: 1, scope: !1266)
!1454 = !DILocation(line: 322, column: 1, scope: !1266, atomGroup: 47, atomRank: 1)
!1455 = distinct !DISubprogram(name: "StgPanBlur_Term", scope: !17, file: !17, line: 195, type: !189, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1456 = !DILocation(line: 196, column: 15, scope: !1455)
!1457 = !DILocation(line: 196, column: 5, scope: !1455)
!1458 = !DILocation(line: 197, column: 1, scope: !1455, atomGroup: 1, atomRank: 1)
!1459 = !DISubprogram(name: "Heap_Free", scope: !126, file: !126, line: 24, type: !1460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1460 = !DISubroutineType(types: !1461)
!1461 = !{null, !129}
!1462 = !DISubprogram(name: "Mtx_Copy", scope: !17, file: !17, line: 21, type: !1463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1463 = !DISubroutineType(types: !1464)
!1464 = !{null, !1465, !1465}
!1465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 64)
!1466 = !DISubprogram(name: "Mtx_InverseRT", scope: !17, file: !17, line: 22, type: !1463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1467 = !DISubprogram(name: "Vec3_Normalize", scope: !17, file: !17, line: 23, type: !1468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1468 = !DISubroutineType(types: !1469)
!1469 = !{null, !1470, !1470}
!1470 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!1471 = !DISubprogram(name: "Vec3_Cross", scope: !17, file: !17, line: 24, type: !1472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1472 = !DISubroutineType(types: !1473)
!1473 = !{null, !1470, !1470, !1470}
!1474 = !DISubprogram(name: "Vec4_Sub", scope: !17, file: !17, line: 25, type: !1472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1475 = !DISubprogram(name: "Vec3_Length", scope: !17, file: !17, line: 26, type: !1476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1476 = !DISubroutineType(types: !1477)
!1477 = !{!29, !1470}
!1478 = !DISubprogram(name: "Dma_BeginDirect", scope: !512, file: !512, line: 125, type: !1479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1479 = !DISubroutineType(types: !1480)
!1480 = !{!1481}
!1481 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!1482 = !DISubprogram(name: "Dma_EndDirect", scope: !512, file: !512, line: 126, type: !1483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1483 = !DISubroutineType(types: !1484)
!1484 = !{null, !1481}
!1485 = !DISubprogram(name: "Tex_Log2Size", scope: !17, file: !17, line: 31, type: !1486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1486 = !DISubroutineType(types: !1487)
!1487 = !{!54, !54}
!1488 = !DISubprogram(name: "memcpy", scope: !17, file: !17, line: 20, type: !1489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1489 = !DISubroutineType(types: !1490)
!1490 = !{!129, !129, !1491, !36}
!1491 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1492, size: 64)
!1492 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1493 = distinct !DISubprogram(name: "GfxPost_DrawGlow", scope: !17, file: !17, line: 645, type: !1494, scopeLine: 645, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1496, keyInstructions: true)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{null, !54, !36, !36}
!1496 = !{!1497, !1498, !1499, !1500, !1501, !1502, !1503, !1506, !1507, !1510, !1511, !1514}
!1497 = !DILocalVariable(name: "passes", arg: 1, scope: !1493, file: !17, line: 645, type: !54)
!1498 = !DILocalVariable(name: "color", arg: 2, scope: !1493, file: !17, line: 645, type: !36)
!1499 = !DILocalVariable(name: "glow", arg: 3, scope: !1493, file: !17, line: 645, type: !36)
!1500 = !DILocalVariable(name: "p", scope: !1493, file: !17, line: 646, type: !38)
!1501 = !DILocalVariable(name: "i", scope: !1493, file: !17, line: 647, type: !54)
!1502 = !DILocalVariable(name: "x", scope: !1493, file: !17, line: 648, type: !54)
!1503 = !DILocalVariable(name: "u", scope: !1504, file: !17, line: 878, type: !54)
!1504 = distinct !DILexicalBlock(scope: !1505, file: !17, line: 877, column: 34)
!1505 = distinct !DILexicalBlock(scope: !1493, file: !17, line: 877, column: 5)
!1506 = !DILocalVariable(name: "v", scope: !1504, file: !17, line: 879, type: !54)
!1507 = !DILocalVariable(name: "u0", scope: !1508, file: !17, line: 984, type: !34)
!1508 = distinct !DILexicalBlock(scope: !1509, file: !17, line: 983, column: 29)
!1509 = distinct !DILexicalBlock(scope: !1493, file: !17, line: 983, column: 5)
!1510 = !DILocalVariable(name: "u1", scope: !1508, file: !17, line: 985, type: !34)
!1511 = !DILocalVariable(name: "u0", scope: !1512, file: !17, line: 1033, type: !34)
!1512 = distinct !DILexicalBlock(scope: !1513, file: !17, line: 1032, column: 29)
!1513 = distinct !DILexicalBlock(scope: !1493, file: !17, line: 1032, column: 5)
!1514 = !DILocalVariable(name: "u1", scope: !1512, file: !17, line: 1034, type: !34)
!1515 = !DILocation(line: 0, scope: !1493)
!1516 = !DILocation(line: 651, column: 5, scope: !1493)
!1517 = !DILocation(line: 652, column: 9, scope: !1493, atomGroup: 2, atomRank: 3)
!1518 = !DILocation(line: 652, column: 9, scope: !1493, atomGroup: 2, atomRank: 2)
!1519 = !DILocation(line: 653, column: 10, scope: !1493, atomGroup: 3, atomRank: 1)
!1520 = !DILocation(line: 654, column: 5, scope: !1493)
!1521 = !DILocation(line: 654, column: 10, scope: !1493, atomGroup: 4, atomRank: 1)
!1522 = !DILocation(line: 655, column: 7, scope: !1493, atomGroup: 5, atomRank: 2)
!1523 = !DILocation(line: 656, column: 10, scope: !1493, atomGroup: 6, atomRank: 1)
!1524 = !DILocation(line: 657, column: 5, scope: !1493)
!1525 = !DILocation(line: 657, column: 10, scope: !1493, atomGroup: 7, atomRank: 1)
!1526 = !DILocation(line: 658, column: 7, scope: !1493, atomGroup: 8, atomRank: 2)
!1527 = !DILocation(line: 659, column: 10, scope: !1493, atomGroup: 9, atomRank: 1)
!1528 = !DILocation(line: 660, column: 5, scope: !1493)
!1529 = !DILocation(line: 660, column: 10, scope: !1493, atomGroup: 10, atomRank: 1)
!1530 = !DILocation(line: 661, column: 7, scope: !1493, atomGroup: 11, atomRank: 2)
!1531 = !DILocation(line: 662, column: 10, scope: !1493, atomGroup: 12, atomRank: 1)
!1532 = !DILocation(line: 663, column: 5, scope: !1493)
!1533 = !DILocation(line: 663, column: 10, scope: !1493, atomGroup: 13, atomRank: 1)
!1534 = !DILocation(line: 664, column: 7, scope: !1493, atomGroup: 14, atomRank: 2)
!1535 = !DILocation(line: 665, column: 10, scope: !1493, atomGroup: 15, atomRank: 1)
!1536 = !DILocation(line: 666, column: 5, scope: !1493)
!1537 = !DILocation(line: 666, column: 10, scope: !1493, atomGroup: 16, atomRank: 1)
!1538 = !DILocation(line: 667, column: 7, scope: !1493, atomGroup: 17, atomRank: 2)
!1539 = !DILocation(line: 668, column: 10, scope: !1493, atomGroup: 18, atomRank: 1)
!1540 = !DILocation(line: 669, column: 5, scope: !1493)
!1541 = !DILocation(line: 669, column: 10, scope: !1493, atomGroup: 19, atomRank: 1)
!1542 = !DILocation(line: 670, column: 7, scope: !1493, atomGroup: 20, atomRank: 2)
!1543 = !DILocation(line: 671, column: 10, scope: !1493, atomGroup: 21, atomRank: 1)
!1544 = !DILocation(line: 672, column: 5, scope: !1493)
!1545 = !DILocation(line: 672, column: 10, scope: !1493, atomGroup: 22, atomRank: 1)
!1546 = !DILocation(line: 673, column: 7, scope: !1493, atomGroup: 23, atomRank: 2)
!1547 = !DILocation(line: 674, column: 10, scope: !1493, atomGroup: 24, atomRank: 1)
!1548 = !DILocation(line: 675, column: 5, scope: !1493)
!1549 = !DILocation(line: 675, column: 10, scope: !1493, atomGroup: 25, atomRank: 1)
!1550 = !DILocation(line: 676, column: 7, scope: !1493, atomGroup: 26, atomRank: 2)
!1551 = !DILocation(line: 677, column: 10, scope: !1493, atomGroup: 27, atomRank: 1)
!1552 = !DILocation(line: 678, column: 5, scope: !1493)
!1553 = !DILocation(line: 678, column: 10, scope: !1493, atomGroup: 28, atomRank: 1)
!1554 = !DILocation(line: 679, column: 7, scope: !1493, atomGroup: 29, atomRank: 2)
!1555 = !DILocation(line: 680, column: 10, scope: !1493, atomGroup: 30, atomRank: 1)
!1556 = !DILocation(line: 681, column: 5, scope: !1493)
!1557 = !DILocation(line: 681, column: 10, scope: !1493, atomGroup: 31, atomRank: 1)
!1558 = !DILocation(line: 682, column: 7, scope: !1493, atomGroup: 32, atomRank: 2)
!1559 = !DILocation(line: 683, column: 10, scope: !1493, atomGroup: 33, atomRank: 1)
!1560 = !DILocation(line: 684, column: 5, scope: !1493)
!1561 = !DILocation(line: 684, column: 10, scope: !1493, atomGroup: 34, atomRank: 1)
!1562 = !DILocation(line: 685, column: 7, scope: !1493, atomGroup: 35, atomRank: 2)
!1563 = !DILocation(line: 686, column: 10, scope: !1493, atomGroup: 36, atomRank: 1)
!1564 = !DILocation(line: 687, column: 5, scope: !1493)
!1565 = !DILocation(line: 687, column: 10, scope: !1493, atomGroup: 37, atomRank: 1)
!1566 = !DILocation(line: 688, column: 7, scope: !1493, atomGroup: 38, atomRank: 2)
!1567 = !DILocation(line: 689, column: 10, scope: !1493, atomGroup: 39, atomRank: 1)
!1568 = !DILocation(line: 690, column: 5, scope: !1493)
!1569 = !DILocation(line: 690, column: 10, scope: !1493, atomGroup: 40, atomRank: 1)
!1570 = !DILocation(line: 691, column: 7, scope: !1493, atomGroup: 41, atomRank: 2)
!1571 = !DILocation(line: 692, column: 10, scope: !1493, atomGroup: 42, atomRank: 1)
!1572 = !DILocation(line: 693, column: 5, scope: !1493)
!1573 = !DILocation(line: 693, column: 10, scope: !1493, atomGroup: 43, atomRank: 1)
!1574 = !DILocation(line: 694, column: 7, scope: !1493, atomGroup: 44, atomRank: 2)
!1575 = !DILocation(line: 695, column: 10, scope: !1493, atomGroup: 45, atomRank: 1)
!1576 = !DILocation(line: 696, column: 5, scope: !1493)
!1577 = !DILocation(line: 696, column: 10, scope: !1493, atomGroup: 46, atomRank: 1)
!1578 = !DILocation(line: 697, column: 7, scope: !1493, atomGroup: 47, atomRank: 2)
!1579 = !DILocation(line: 698, column: 10, scope: !1493, atomGroup: 48, atomRank: 1)
!1580 = !DILocation(line: 699, column: 5, scope: !1493)
!1581 = !DILocation(line: 699, column: 10, scope: !1493, atomGroup: 49, atomRank: 1)
!1582 = !DILocation(line: 700, column: 7, scope: !1493, atomGroup: 50, atomRank: 2)
!1583 = !DILocation(line: 701, column: 10, scope: !1493, atomGroup: 51, atomRank: 1)
!1584 = !DILocation(line: 702, column: 5, scope: !1493)
!1585 = !DILocation(line: 702, column: 10, scope: !1493, atomGroup: 52, atomRank: 1)
!1586 = !DILocation(line: 703, column: 7, scope: !1493, atomGroup: 53, atomRank: 2)
!1587 = !DILocation(line: 704, column: 10, scope: !1493, atomGroup: 54, atomRank: 1)
!1588 = !DILocation(line: 705, column: 5, scope: !1493)
!1589 = !DILocation(line: 705, column: 10, scope: !1493, atomGroup: 55, atomRank: 1)
!1590 = !DILocation(line: 706, column: 7, scope: !1493, atomGroup: 56, atomRank: 2)
!1591 = !DILocation(line: 707, column: 19, scope: !1493)
!1592 = !DILocation(line: 707, column: 25, scope: !1493)
!1593 = !DILocation(line: 707, column: 12, scope: !1493)
!1594 = !DILocation(line: 707, column: 12, scope: !1493, atomGroup: 57, atomRank: 2)
!1595 = !DILocation(line: 707, column: 10, scope: !1493, atomGroup: 57, atomRank: 1)
!1596 = !DILocation(line: 708, column: 5, scope: !1493)
!1597 = !DILocation(line: 708, column: 10, scope: !1493, atomGroup: 58, atomRank: 1)
!1598 = !DILocation(line: 709, column: 7, scope: !1493, atomGroup: 59, atomRank: 2)
!1599 = !DILocation(line: 710, column: 10, scope: !1493, atomGroup: 60, atomRank: 1)
!1600 = !DILocation(line: 711, column: 5, scope: !1493)
!1601 = !DILocation(line: 711, column: 10, scope: !1493, atomGroup: 61, atomRank: 1)
!1602 = !DILocation(line: 712, column: 7, scope: !1493, atomGroup: 62, atomRank: 2)
!1603 = !DILocation(line: 713, column: 10, scope: !1493, atomGroup: 63, atomRank: 1)
!1604 = !DILocation(line: 714, column: 5, scope: !1493)
!1605 = !DILocation(line: 714, column: 10, scope: !1493, atomGroup: 64, atomRank: 1)
!1606 = !DILocation(line: 715, column: 7, scope: !1493, atomGroup: 65, atomRank: 2)
!1607 = !DILocation(line: 716, column: 10, scope: !1493, atomGroup: 66, atomRank: 1)
!1608 = !DILocation(line: 717, column: 5, scope: !1493)
!1609 = !DILocation(line: 717, column: 10, scope: !1493, atomGroup: 67, atomRank: 1)
!1610 = !DILocation(line: 718, column: 7, scope: !1493, atomGroup: 68, atomRank: 2)
!1611 = !DILocation(line: 719, column: 12, scope: !1493)
!1612 = !DILocation(line: 719, column: 23, scope: !1493, atomGroup: 69, atomRank: 2)
!1613 = !DILocation(line: 719, column: 10, scope: !1493, atomGroup: 69, atomRank: 1)
!1614 = !DILocation(line: 720, column: 5, scope: !1493)
!1615 = !DILocation(line: 720, column: 10, scope: !1493, atomGroup: 70, atomRank: 1)
!1616 = !DILocation(line: 721, column: 7, scope: !1493, atomGroup: 71, atomRank: 2)
!1617 = !DILocation(line: 722, column: 10, scope: !1493, atomGroup: 72, atomRank: 1)
!1618 = !DILocation(line: 723, column: 5, scope: !1493)
!1619 = !DILocation(line: 723, column: 10, scope: !1493, atomGroup: 73, atomRank: 1)
!1620 = !DILocation(line: 724, column: 7, scope: !1493, atomGroup: 74, atomRank: 2)
!1621 = !DILocation(line: 726, column: 5, scope: !1493, atomGroup: 481, atomRank: 1)
!1622 = !DILocation(line: 727, column: 19, scope: !1623)
!1623 = distinct !DILexicalBlock(scope: !1624, file: !17, line: 726, column: 30)
!1624 = distinct !DILexicalBlock(scope: !1493, file: !17, line: 726, column: 5)
!1625 = !DILocation(line: 727, column: 14, scope: !1623, atomGroup: 79, atomRank: 1)
!1626 = !DILocation(line: 728, column: 29, scope: !1623)
!1627 = !DILocation(line: 728, column: 16, scope: !1623, atomGroup: 80, atomRank: 2)
!1628 = !DILocation(line: 728, column: 9, scope: !1623)
!1629 = !DILocation(line: 728, column: 14, scope: !1623, atomGroup: 80, atomRank: 1)
!1630 = !DILocation(line: 729, column: 11, scope: !1623, atomGroup: 81, atomRank: 2)
!1631 = !DILocation(line: 730, column: 21, scope: !1623)
!1632 = !DILocation(line: 730, column: 26, scope: !1623)
!1633 = !DILocation(line: 730, column: 38, scope: !1623, atomGroup: 82, atomRank: 3)
!1634 = !DILocation(line: 730, column: 14, scope: !1623, atomGroup: 82, atomRank: 1)
!1635 = !DILocation(line: 731, column: 34, scope: !1623)
!1636 = !DILocation(line: 731, column: 40, scope: !1623, atomGroup: 83, atomRank: 2)
!1637 = !DILocation(line: 731, column: 9, scope: !1623)
!1638 = !DILocation(line: 731, column: 14, scope: !1623, atomGroup: 83, atomRank: 1)
!1639 = !DILocation(line: 732, column: 11, scope: !1623, atomGroup: 84, atomRank: 2)
!1640 = !DILocation(line: 733, column: 11, scope: !1623, atomGroup: 85, atomRank: 2)
!1641 = !DILocation(line: 726, column: 19, scope: !1624, atomGroup: 77, atomRank: 1)
!1642 = !DILocation(line: 726, column: 5, scope: !1493, atomGroup: 78, atomRank: 1)
!1643 = distinct !{!1643, !1644, !1645}
!1644 = !DILocation(line: 726, column: 5, scope: !1493)
!1645 = !DILocation(line: 734, column: 5, scope: !1493)
!1646 = !DILocation(line: 735, column: 10, scope: !1493, atomGroup: 88, atomRank: 1)
!1647 = !DILocation(line: 736, column: 5, scope: !1493)
!1648 = !DILocation(line: 736, column: 10, scope: !1493, atomGroup: 89, atomRank: 1)
!1649 = !DILocation(line: 737, column: 7, scope: !1493, atomGroup: 90, atomRank: 2)
!1650 = !DILocation(line: 738, column: 10, scope: !1493, atomGroup: 91, atomRank: 1)
!1651 = !DILocation(line: 739, column: 5, scope: !1493)
!1652 = !DILocation(line: 739, column: 10, scope: !1493, atomGroup: 92, atomRank: 1)
!1653 = !DILocation(line: 740, column: 7, scope: !1493, atomGroup: 93, atomRank: 2)
!1654 = !DILocation(line: 741, column: 10, scope: !1493, atomGroup: 94, atomRank: 1)
!1655 = !DILocation(line: 742, column: 5, scope: !1493)
!1656 = !DILocation(line: 742, column: 10, scope: !1493, atomGroup: 95, atomRank: 1)
!1657 = !DILocation(line: 743, column: 7, scope: !1493, atomGroup: 96, atomRank: 2)
!1658 = !DILocation(line: 744, column: 10, scope: !1493, atomGroup: 97, atomRank: 1)
!1659 = !DILocation(line: 745, column: 5, scope: !1493)
!1660 = !DILocation(line: 745, column: 10, scope: !1493, atomGroup: 98, atomRank: 1)
!1661 = !DILocation(line: 746, column: 7, scope: !1493, atomGroup: 99, atomRank: 2)
!1662 = !DILocation(line: 747, column: 10, scope: !1493, atomGroup: 100, atomRank: 1)
!1663 = !DILocation(line: 748, column: 5, scope: !1493)
!1664 = !DILocation(line: 748, column: 10, scope: !1493, atomGroup: 101, atomRank: 1)
!1665 = !DILocation(line: 749, column: 7, scope: !1493, atomGroup: 102, atomRank: 2)
!1666 = !DILocation(line: 750, column: 10, scope: !1493, atomGroup: 103, atomRank: 1)
!1667 = !DILocation(line: 751, column: 5, scope: !1493)
!1668 = !DILocation(line: 751, column: 10, scope: !1493, atomGroup: 104, atomRank: 1)
!1669 = !DILocation(line: 752, column: 7, scope: !1493, atomGroup: 105, atomRank: 2)
!1670 = !DILocation(line: 753, column: 10, scope: !1493, atomGroup: 106, atomRank: 1)
!1671 = !DILocation(line: 754, column: 5, scope: !1493)
!1672 = !DILocation(line: 754, column: 10, scope: !1493, atomGroup: 107, atomRank: 1)
!1673 = !DILocation(line: 755, column: 7, scope: !1493, atomGroup: 108, atomRank: 2)
!1674 = !DILocation(line: 756, column: 18, scope: !1493)
!1675 = !DILocation(line: 756, column: 13, scope: !1493)
!1676 = !DILocation(line: 756, column: 38, scope: !1493)
!1677 = !DILocation(line: 756, column: 53, scope: !1493)
!1678 = !DILocation(line: 756, column: 48, scope: !1493)
!1679 = !DILocation(line: 756, column: 73, scope: !1493)
!1680 = !DILocation(line: 756, column: 80, scope: !1493, atomGroup: 109, atomRank: 2)
!1681 = !DILocation(line: 756, column: 10, scope: !1493, atomGroup: 109, atomRank: 1)
!1682 = !DILocation(line: 757, column: 5, scope: !1493)
!1683 = !DILocation(line: 757, column: 10, scope: !1493, atomGroup: 110, atomRank: 1)
!1684 = !DILocation(line: 758, column: 7, scope: !1493, atomGroup: 111, atomRank: 2)
!1685 = !DILocation(line: 759, column: 10, scope: !1493, atomGroup: 112, atomRank: 1)
!1686 = !DILocation(line: 760, column: 5, scope: !1493)
!1687 = !DILocation(line: 760, column: 10, scope: !1493, atomGroup: 113, atomRank: 1)
!1688 = !DILocation(line: 761, column: 7, scope: !1493, atomGroup: 114, atomRank: 2)
!1689 = !DILocation(line: 762, column: 10, scope: !1493, atomGroup: 115, atomRank: 1)
!1690 = !DILocation(line: 763, column: 5, scope: !1493)
!1691 = !DILocation(line: 763, column: 10, scope: !1493, atomGroup: 116, atomRank: 1)
!1692 = !DILocation(line: 764, column: 7, scope: !1493, atomGroup: 117, atomRank: 2)
!1693 = !DILocation(line: 765, column: 10, scope: !1493, atomGroup: 118, atomRank: 1)
!1694 = !DILocation(line: 766, column: 5, scope: !1493)
!1695 = !DILocation(line: 766, column: 10, scope: !1493, atomGroup: 119, atomRank: 1)
!1696 = !DILocation(line: 767, column: 7, scope: !1493, atomGroup: 120, atomRank: 2)
!1697 = !DILocation(line: 770, column: 14, scope: !1698, atomGroup: 125, atomRank: 1)
!1698 = distinct !DILexicalBlock(scope: !1699, file: !17, line: 769, column: 29)
!1699 = distinct !DILexicalBlock(scope: !1493, file: !17, line: 769, column: 5)
!1700 = !DILocation(line: 771, column: 9, scope: !1698)
!1701 = !DILocation(line: 771, column: 14, scope: !1698, atomGroup: 126, atomRank: 1)
!1702 = !DILocation(line: 772, column: 11, scope: !1698, atomGroup: 127, atomRank: 2)
!1703 = !DILocation(line: 773, column: 14, scope: !1698, atomGroup: 128, atomRank: 1)
!1704 = !DILocation(line: 774, column: 9, scope: !1698)
!1705 = !DILocation(line: 774, column: 14, scope: !1698, atomGroup: 129, atomRank: 1)
!1706 = !DILocation(line: 775, column: 11, scope: !1698, atomGroup: 130, atomRank: 2)
!1707 = !DILocation(line: 770, column: 14, scope: !1698, atomGroup: 490, atomRank: 1)
!1708 = !DILocation(line: 771, column: 14, scope: !1698, atomGroup: 491, atomRank: 1)
!1709 = !DILocation(line: 772, column: 11, scope: !1698, atomGroup: 492, atomRank: 2)
!1710 = !DILocation(line: 773, column: 14, scope: !1698, atomGroup: 493, atomRank: 1)
!1711 = !DILocation(line: 774, column: 14, scope: !1698, atomGroup: 494, atomRank: 1)
!1712 = !DILocation(line: 775, column: 11, scope: !1698, atomGroup: 495, atomRank: 2)
!1713 = !DILocation(line: 770, column: 14, scope: !1698, atomGroup: 499, atomRank: 1)
!1714 = !DILocation(line: 771, column: 14, scope: !1698, atomGroup: 500, atomRank: 1)
!1715 = !DILocation(line: 772, column: 11, scope: !1698, atomGroup: 501, atomRank: 2)
!1716 = !DILocation(line: 773, column: 14, scope: !1698, atomGroup: 502, atomRank: 1)
!1717 = !DILocation(line: 774, column: 14, scope: !1698, atomGroup: 503, atomRank: 1)
!1718 = !DILocation(line: 775, column: 11, scope: !1698, atomGroup: 504, atomRank: 2)
!1719 = !DILocation(line: 770, column: 14, scope: !1698, atomGroup: 508, atomRank: 1)
!1720 = !DILocation(line: 771, column: 14, scope: !1698, atomGroup: 509, atomRank: 1)
!1721 = !DILocation(line: 772, column: 11, scope: !1698, atomGroup: 510, atomRank: 2)
!1722 = !DILocation(line: 773, column: 14, scope: !1698, atomGroup: 511, atomRank: 1)
!1723 = !DILocation(line: 774, column: 14, scope: !1698, atomGroup: 512, atomRank: 1)
!1724 = !DILocation(line: 775, column: 11, scope: !1698, atomGroup: 513, atomRank: 2)
!1725 = !DILocation(line: 770, column: 14, scope: !1698, atomGroup: 517, atomRank: 1)
!1726 = !DILocation(line: 771, column: 14, scope: !1698, atomGroup: 518, atomRank: 1)
!1727 = !DILocation(line: 772, column: 11, scope: !1698, atomGroup: 519, atomRank: 2)
!1728 = !DILocation(line: 773, column: 14, scope: !1698, atomGroup: 520, atomRank: 1)
!1729 = !DILocation(line: 774, column: 14, scope: !1698, atomGroup: 521, atomRank: 1)
!1730 = !DILocation(line: 775, column: 11, scope: !1698, atomGroup: 522, atomRank: 2)
!1731 = !DILocation(line: 770, column: 14, scope: !1698, atomGroup: 526, atomRank: 1)
!1732 = !DILocation(line: 771, column: 14, scope: !1698, atomGroup: 527, atomRank: 1)
!1733 = !DILocation(line: 772, column: 11, scope: !1698, atomGroup: 528, atomRank: 2)
!1734 = !DILocation(line: 773, column: 14, scope: !1698, atomGroup: 529, atomRank: 1)
!1735 = !DILocation(line: 774, column: 14, scope: !1698, atomGroup: 530, atomRank: 1)
!1736 = !DILocation(line: 775, column: 11, scope: !1698, atomGroup: 531, atomRank: 2)
!1737 = !DILocation(line: 770, column: 14, scope: !1698, atomGroup: 535, atomRank: 1)
!1738 = !DILocation(line: 771, column: 14, scope: !1698, atomGroup: 536, atomRank: 1)
!1739 = !DILocation(line: 772, column: 11, scope: !1698, atomGroup: 537, atomRank: 2)
!1740 = !DILocation(line: 773, column: 14, scope: !1698, atomGroup: 538, atomRank: 1)
!1741 = !DILocation(line: 774, column: 14, scope: !1698, atomGroup: 539, atomRank: 1)
!1742 = !DILocation(line: 775, column: 11, scope: !1698, atomGroup: 540, atomRank: 2)
!1743 = !DILocation(line: 770, column: 14, scope: !1698, atomGroup: 544, atomRank: 1)
!1744 = !DILocation(line: 771, column: 14, scope: !1698, atomGroup: 545, atomRank: 1)
!1745 = !DILocation(line: 772, column: 11, scope: !1698, atomGroup: 546, atomRank: 2)
!1746 = !DILocation(line: 773, column: 14, scope: !1698, atomGroup: 547, atomRank: 1)
!1747 = !DILocation(line: 774, column: 14, scope: !1698, atomGroup: 548, atomRank: 1)
!1748 = !DILocation(line: 775, column: 11, scope: !1698, atomGroup: 549, atomRank: 2)
!1749 = !DILocation(line: 650, column: 22, scope: !1493)
!1750 = !DILocation(line: 650, column: 12, scope: !1493, atomGroup: 1, atomRank: 2)
!1751 = !DILocation(line: 778, column: 10, scope: !1493, atomGroup: 134, atomRank: 1)
!1752 = !DILocation(line: 779, column: 5, scope: !1493)
!1753 = !DILocation(line: 779, column: 10, scope: !1493, atomGroup: 135, atomRank: 1)
!1754 = !DILocation(line: 780, column: 7, scope: !1493, atomGroup: 136, atomRank: 2)
!1755 = !DILocation(line: 781, column: 10, scope: !1493, atomGroup: 137, atomRank: 1)
!1756 = !DILocation(line: 782, column: 5, scope: !1493)
!1757 = !DILocation(line: 782, column: 10, scope: !1493, atomGroup: 138, atomRank: 1)
!1758 = !DILocation(line: 783, column: 7, scope: !1493, atomGroup: 139, atomRank: 2)
!1759 = !DILocation(line: 784, column: 10, scope: !1493, atomGroup: 140, atomRank: 1)
!1760 = !DILocation(line: 785, column: 5, scope: !1493)
!1761 = !DILocation(line: 785, column: 10, scope: !1493, atomGroup: 141, atomRank: 1)
!1762 = !DILocation(line: 786, column: 7, scope: !1493, atomGroup: 142, atomRank: 2)
!1763 = !DILocation(line: 787, column: 10, scope: !1493, atomGroup: 143, atomRank: 1)
!1764 = !DILocation(line: 788, column: 5, scope: !1493)
!1765 = !DILocation(line: 788, column: 10, scope: !1493, atomGroup: 144, atomRank: 1)
!1766 = !DILocation(line: 789, column: 7, scope: !1493, atomGroup: 145, atomRank: 2)
!1767 = !DILocation(line: 790, column: 10, scope: !1493, atomGroup: 146, atomRank: 1)
!1768 = !DILocation(line: 791, column: 5, scope: !1493)
!1769 = !DILocation(line: 791, column: 10, scope: !1493, atomGroup: 147, atomRank: 1)
!1770 = !DILocation(line: 792, column: 7, scope: !1493, atomGroup: 148, atomRank: 2)
!1771 = !DILocation(line: 793, column: 10, scope: !1493, atomGroup: 149, atomRank: 1)
!1772 = !DILocation(line: 794, column: 5, scope: !1493)
!1773 = !DILocation(line: 794, column: 10, scope: !1493, atomGroup: 150, atomRank: 1)
!1774 = !DILocation(line: 795, column: 7, scope: !1493, atomGroup: 151, atomRank: 2)
!1775 = !DILocation(line: 796, column: 10, scope: !1493, atomGroup: 152, atomRank: 1)
!1776 = !DILocation(line: 797, column: 5, scope: !1493)
!1777 = !DILocation(line: 797, column: 10, scope: !1493, atomGroup: 153, atomRank: 1)
!1778 = !DILocation(line: 798, column: 7, scope: !1493, atomGroup: 154, atomRank: 2)
!1779 = !DILocation(line: 799, column: 10, scope: !1493, atomGroup: 155, atomRank: 1)
!1780 = !DILocation(line: 800, column: 5, scope: !1493)
!1781 = !DILocation(line: 800, column: 10, scope: !1493, atomGroup: 156, atomRank: 1)
!1782 = !DILocation(line: 801, column: 7, scope: !1493, atomGroup: 157, atomRank: 2)
!1783 = !DILocation(line: 802, column: 18, scope: !1493)
!1784 = !DILocation(line: 802, column: 13, scope: !1493)
!1785 = !DILocation(line: 802, column: 37, scope: !1493)
!1786 = !DILocation(line: 802, column: 52, scope: !1493)
!1787 = !DILocation(line: 802, column: 47, scope: !1493)
!1788 = !DILocation(line: 802, column: 71, scope: !1493)
!1789 = !DILocation(line: 802, column: 78, scope: !1493, atomGroup: 158, atomRank: 2)
!1790 = !DILocation(line: 802, column: 10, scope: !1493, atomGroup: 158, atomRank: 1)
!1791 = !DILocation(line: 803, column: 5, scope: !1493)
!1792 = !DILocation(line: 803, column: 10, scope: !1493, atomGroup: 159, atomRank: 1)
!1793 = !DILocation(line: 804, column: 7, scope: !1493, atomGroup: 160, atomRank: 2)
!1794 = !DILocation(line: 805, column: 10, scope: !1493, atomGroup: 161, atomRank: 1)
!1795 = !DILocation(line: 806, column: 5, scope: !1493)
!1796 = !DILocation(line: 806, column: 10, scope: !1493, atomGroup: 162, atomRank: 1)
!1797 = !DILocation(line: 807, column: 7, scope: !1493, atomGroup: 163, atomRank: 2)
!1798 = !DILocation(line: 808, column: 10, scope: !1493, atomGroup: 164, atomRank: 1)
!1799 = !DILocation(line: 809, column: 5, scope: !1493)
!1800 = !DILocation(line: 809, column: 10, scope: !1493, atomGroup: 165, atomRank: 1)
!1801 = !DILocation(line: 810, column: 7, scope: !1493, atomGroup: 166, atomRank: 2)
!1802 = !DILocation(line: 811, column: 10, scope: !1493, atomGroup: 167, atomRank: 1)
!1803 = !DILocation(line: 812, column: 5, scope: !1493)
!1804 = !DILocation(line: 812, column: 10, scope: !1493, atomGroup: 168, atomRank: 1)
!1805 = !DILocation(line: 813, column: 7, scope: !1493, atomGroup: 169, atomRank: 2)
!1806 = !DILocation(line: 814, column: 10, scope: !1493, atomGroup: 170, atomRank: 1)
!1807 = !DILocation(line: 815, column: 5, scope: !1493)
!1808 = !DILocation(line: 815, column: 10, scope: !1493, atomGroup: 171, atomRank: 1)
!1809 = !DILocation(line: 816, column: 7, scope: !1493, atomGroup: 172, atomRank: 2)
!1810 = !DILocation(line: 817, column: 10, scope: !1493, atomGroup: 173, atomRank: 1)
!1811 = !DILocation(line: 818, column: 5, scope: !1493)
!1812 = !DILocation(line: 818, column: 10, scope: !1493, atomGroup: 174, atomRank: 1)
!1813 = !DILocation(line: 819, column: 7, scope: !1493, atomGroup: 175, atomRank: 2)
!1814 = !DILocation(line: 820, column: 10, scope: !1493, atomGroup: 176, atomRank: 1)
!1815 = !DILocation(line: 821, column: 5, scope: !1493)
!1816 = !DILocation(line: 821, column: 10, scope: !1493, atomGroup: 177, atomRank: 1)
!1817 = !DILocation(line: 822, column: 7, scope: !1493, atomGroup: 178, atomRank: 2)
!1818 = !DILocation(line: 823, column: 10, scope: !1493, atomGroup: 179, atomRank: 1)
!1819 = !DILocation(line: 824, column: 5, scope: !1493)
!1820 = !DILocation(line: 824, column: 10, scope: !1493, atomGroup: 180, atomRank: 1)
!1821 = !DILocation(line: 825, column: 7, scope: !1493, atomGroup: 181, atomRank: 2)
!1822 = !DILocation(line: 826, column: 10, scope: !1493, atomGroup: 182, atomRank: 1)
!1823 = !DILocation(line: 827, column: 5, scope: !1493)
!1824 = !DILocation(line: 827, column: 10, scope: !1493, atomGroup: 183, atomRank: 1)
!1825 = !DILocation(line: 828, column: 7, scope: !1493, atomGroup: 184, atomRank: 2)
!1826 = !DILocation(line: 829, column: 10, scope: !1493, atomGroup: 185, atomRank: 1)
!1827 = !DILocation(line: 830, column: 5, scope: !1493)
!1828 = !DILocation(line: 830, column: 10, scope: !1493, atomGroup: 186, atomRank: 1)
!1829 = !DILocation(line: 831, column: 7, scope: !1493, atomGroup: 187, atomRank: 2)
!1830 = !DILocation(line: 832, column: 10, scope: !1493, atomGroup: 188, atomRank: 1)
!1831 = !DILocation(line: 833, column: 5, scope: !1493)
!1832 = !DILocation(line: 833, column: 10, scope: !1493, atomGroup: 189, atomRank: 1)
!1833 = !DILocation(line: 834, column: 7, scope: !1493, atomGroup: 190, atomRank: 2)
!1834 = !DILocation(line: 835, column: 10, scope: !1493, atomGroup: 191, atomRank: 1)
!1835 = !DILocation(line: 836, column: 5, scope: !1493)
!1836 = !DILocation(line: 836, column: 10, scope: !1493, atomGroup: 192, atomRank: 1)
!1837 = !DILocation(line: 837, column: 7, scope: !1493, atomGroup: 193, atomRank: 2)
!1838 = !DILocation(line: 838, column: 10, scope: !1493, atomGroup: 194, atomRank: 1)
!1839 = !DILocation(line: 839, column: 5, scope: !1493)
!1840 = !DILocation(line: 839, column: 10, scope: !1493, atomGroup: 195, atomRank: 1)
!1841 = !DILocation(line: 840, column: 7, scope: !1493, atomGroup: 196, atomRank: 2)
!1842 = !DILocation(line: 841, column: 10, scope: !1493, atomGroup: 197, atomRank: 1)
!1843 = !DILocation(line: 842, column: 5, scope: !1493)
!1844 = !DILocation(line: 842, column: 10, scope: !1493, atomGroup: 198, atomRank: 1)
!1845 = !DILocation(line: 843, column: 7, scope: !1493, atomGroup: 199, atomRank: 2)
!1846 = !DILocation(line: 844, column: 18, scope: !1493)
!1847 = !DILocation(line: 844, column: 13, scope: !1493)
!1848 = !DILocation(line: 844, column: 37, scope: !1493)
!1849 = !DILocation(line: 844, column: 52, scope: !1493)
!1850 = !DILocation(line: 844, column: 47, scope: !1493)
!1851 = !DILocation(line: 844, column: 71, scope: !1493)
!1852 = !DILocation(line: 844, column: 78, scope: !1493, atomGroup: 200, atomRank: 2)
!1853 = !DILocation(line: 844, column: 10, scope: !1493, atomGroup: 200, atomRank: 1)
!1854 = !DILocation(line: 845, column: 5, scope: !1493)
!1855 = !DILocation(line: 845, column: 10, scope: !1493, atomGroup: 201, atomRank: 1)
!1856 = !DILocation(line: 846, column: 7, scope: !1493, atomGroup: 202, atomRank: 2)
!1857 = !DILocation(line: 847, column: 18, scope: !1493)
!1858 = !DILocation(line: 847, column: 13, scope: !1493)
!1859 = !DILocation(line: 847, column: 37, scope: !1493)
!1860 = !DILocation(line: 847, column: 52, scope: !1493)
!1861 = !DILocation(line: 847, column: 47, scope: !1493)
!1862 = !DILocation(line: 847, column: 71, scope: !1493)
!1863 = !DILocation(line: 847, column: 78, scope: !1493, atomGroup: 203, atomRank: 2)
!1864 = !DILocation(line: 847, column: 10, scope: !1493, atomGroup: 203, atomRank: 1)
!1865 = !DILocation(line: 848, column: 5, scope: !1493)
!1866 = !DILocation(line: 848, column: 10, scope: !1493, atomGroup: 204, atomRank: 1)
!1867 = !DILocation(line: 849, column: 7, scope: !1493, atomGroup: 205, atomRank: 2)
!1868 = !DILocation(line: 850, column: 10, scope: !1493, atomGroup: 206, atomRank: 1)
!1869 = !DILocation(line: 851, column: 5, scope: !1493)
!1870 = !DILocation(line: 851, column: 10, scope: !1493, atomGroup: 207, atomRank: 1)
!1871 = !DILocation(line: 852, column: 7, scope: !1493, atomGroup: 208, atomRank: 2)
!1872 = !DILocation(line: 853, column: 10, scope: !1493, atomGroup: 209, atomRank: 1)
!1873 = !DILocation(line: 854, column: 5, scope: !1493)
!1874 = !DILocation(line: 854, column: 10, scope: !1493, atomGroup: 210, atomRank: 1)
!1875 = !DILocation(line: 855, column: 7, scope: !1493, atomGroup: 211, atomRank: 2)
!1876 = !DILocation(line: 856, column: 10, scope: !1493, atomGroup: 212, atomRank: 1)
!1877 = !DILocation(line: 857, column: 5, scope: !1493)
!1878 = !DILocation(line: 857, column: 10, scope: !1493, atomGroup: 213, atomRank: 1)
!1879 = !DILocation(line: 858, column: 7, scope: !1493, atomGroup: 214, atomRank: 2)
!1880 = !DILocation(line: 859, column: 10, scope: !1493, atomGroup: 215, atomRank: 1)
!1881 = !DILocation(line: 860, column: 5, scope: !1493)
!1882 = !DILocation(line: 860, column: 10, scope: !1493, atomGroup: 216, atomRank: 1)
!1883 = !DILocation(line: 861, column: 7, scope: !1493, atomGroup: 217, atomRank: 2)
!1884 = !DILocation(line: 862, column: 10, scope: !1493, atomGroup: 218, atomRank: 1)
!1885 = !DILocation(line: 863, column: 5, scope: !1493)
!1886 = !DILocation(line: 863, column: 10, scope: !1493, atomGroup: 219, atomRank: 1)
!1887 = !DILocation(line: 864, column: 7, scope: !1493, atomGroup: 220, atomRank: 2)
!1888 = !DILocation(line: 865, column: 10, scope: !1493, atomGroup: 221, atomRank: 1)
!1889 = !DILocation(line: 866, column: 5, scope: !1493)
!1890 = !DILocation(line: 866, column: 10, scope: !1493, atomGroup: 222, atomRank: 1)
!1891 = !DILocation(line: 867, column: 7, scope: !1493, atomGroup: 223, atomRank: 2)
!1892 = !DILocation(line: 868, column: 10, scope: !1493, atomGroup: 224, atomRank: 1)
!1893 = !DILocation(line: 869, column: 5, scope: !1493)
!1894 = !DILocation(line: 869, column: 10, scope: !1493, atomGroup: 225, atomRank: 1)
!1895 = !DILocation(line: 870, column: 7, scope: !1493, atomGroup: 226, atomRank: 2)
!1896 = !DILocation(line: 871, column: 10, scope: !1493, atomGroup: 227, atomRank: 1)
!1897 = !DILocation(line: 872, column: 5, scope: !1493)
!1898 = !DILocation(line: 872, column: 10, scope: !1493, atomGroup: 228, atomRank: 1)
!1899 = !DILocation(line: 873, column: 7, scope: !1493, atomGroup: 229, atomRank: 2)
!1900 = !DILocation(line: 874, column: 13, scope: !1493)
!1901 = !DILocation(line: 874, column: 65, scope: !1493, atomGroup: 230, atomRank: 2)
!1902 = !DILocation(line: 874, column: 10, scope: !1493, atomGroup: 230, atomRank: 1)
!1903 = !DILocation(line: 875, column: 5, scope: !1493)
!1904 = !DILocation(line: 875, column: 10, scope: !1493, atomGroup: 231, atomRank: 1)
!1905 = !DILocation(line: 876, column: 7, scope: !1493, atomGroup: 232, atomRank: 2)
!1906 = !DILocation(line: 877, column: 19, scope: !1505, atomGroup: 484, atomRank: 1)
!1907 = !DILocation(line: 877, column: 5, scope: !1493, atomGroup: 485, atomRank: 1)
!1908 = !DILocation(line: 877, column: 5, scope: !1493)
!1909 = !DILocation(line: 0, scope: !1504)
!1910 = !DILocation(line: 888, column: 14, scope: !1504, atomGroup: 241, atomRank: 1)
!1911 = !DILocation(line: 889, column: 9, scope: !1504)
!1912 = !DILocation(line: 889, column: 14, scope: !1504, atomGroup: 242, atomRank: 1)
!1913 = !DILocation(line: 890, column: 11, scope: !1504, atomGroup: 243, atomRank: 2)
!1914 = !DILocation(line: 891, column: 14, scope: !1504, atomGroup: 244, atomRank: 1)
!1915 = !DILocation(line: 892, column: 9, scope: !1504)
!1916 = !DILocation(line: 892, column: 14, scope: !1504, atomGroup: 245, atomRank: 1)
!1917 = !DILocation(line: 893, column: 11, scope: !1504, atomGroup: 246, atomRank: 2)
!1918 = !DILocation(line: 894, column: 14, scope: !1504, atomGroup: 247, atomRank: 1)
!1919 = !DILocation(line: 895, column: 9, scope: !1504)
!1920 = !DILocation(line: 895, column: 14, scope: !1504, atomGroup: 248, atomRank: 1)
!1921 = !DILocation(line: 896, column: 11, scope: !1504, atomGroup: 249, atomRank: 2)
!1922 = !DILocation(line: 888, column: 14, scope: !1504, atomGroup: 757, atomRank: 1)
!1923 = !DILocation(line: 889, column: 14, scope: !1504, atomGroup: 758, atomRank: 1)
!1924 = !DILocation(line: 890, column: 11, scope: !1504, atomGroup: 759, atomRank: 2)
!1925 = !DILocation(line: 891, column: 14, scope: !1504, atomGroup: 760, atomRank: 1)
!1926 = !DILocation(line: 892, column: 14, scope: !1504, atomGroup: 761, atomRank: 1)
!1927 = !DILocation(line: 893, column: 11, scope: !1504, atomGroup: 762, atomRank: 2)
!1928 = !DILocation(line: 894, column: 14, scope: !1504, atomGroup: 763, atomRank: 1)
!1929 = !DILocation(line: 895, column: 14, scope: !1504, atomGroup: 764, atomRank: 1)
!1930 = !DILocation(line: 896, column: 11, scope: !1504, atomGroup: 765, atomRank: 2)
!1931 = !DILocation(line: 877, column: 30, scope: !1505, atomGroup: 766, atomRank: 2)
!1932 = !DILocation(line: 877, column: 5, scope: !1493, atomGroup: 768, atomRank: 1)
!1933 = distinct !{!1933, !1908, !1934}
!1934 = !DILocation(line: 897, column: 5, scope: !1493)
!1935 = !DILocation(line: 877, column: 5, scope: !1493, atomGroup: 235, atomRank: 1)
!1936 = !DILocation(line: 881, column: 15, scope: !1937)
!1937 = distinct !DILexicalBlock(scope: !1504, file: !17, line: 881, column: 13)
!1938 = !DILocation(line: 881, column: 15, scope: !1937, atomGroup: 743, atomRank: 2)
!1939 = !DILocation(line: 888, column: 14, scope: !1504, atomGroup: 744, atomRank: 1)
!1940 = !DILocation(line: 889, column: 14, scope: !1504, atomGroup: 745, atomRank: 1)
!1941 = !DILocation(line: 890, column: 11, scope: !1504, atomGroup: 746, atomRank: 2)
!1942 = !DILocation(line: 891, column: 18, scope: !1504, atomGroup: 747, atomRank: 2)
!1943 = !DILocation(line: 891, column: 14, scope: !1504, atomGroup: 747, atomRank: 1)
!1944 = !DILocation(line: 892, column: 14, scope: !1504, atomGroup: 748, atomRank: 1)
!1945 = !DILocation(line: 893, column: 11, scope: !1504, atomGroup: 749, atomRank: 2)
!1946 = !DILocation(line: 894, column: 28, scope: !1504, atomGroup: 750, atomRank: 2)
!1947 = !DILocation(line: 894, column: 14, scope: !1504, atomGroup: 750, atomRank: 1)
!1948 = !DILocation(line: 895, column: 14, scope: !1504, atomGroup: 751, atomRank: 1)
!1949 = !DILocation(line: 896, column: 11, scope: !1504, atomGroup: 752, atomRank: 2)
!1950 = !DILocation(line: 898, column: 10, scope: !1493, atomGroup: 252, atomRank: 1)
!1951 = !DILocation(line: 899, column: 5, scope: !1493)
!1952 = !DILocation(line: 899, column: 10, scope: !1493, atomGroup: 253, atomRank: 1)
!1953 = !DILocation(line: 900, column: 7, scope: !1493, atomGroup: 254, atomRank: 2)
!1954 = !DILocation(line: 901, column: 10, scope: !1493, atomGroup: 255, atomRank: 1)
!1955 = !DILocation(line: 902, column: 5, scope: !1493)
!1956 = !DILocation(line: 902, column: 10, scope: !1493, atomGroup: 256, atomRank: 1)
!1957 = !DILocation(line: 903, column: 7, scope: !1493, atomGroup: 257, atomRank: 2)
!1958 = !DILocation(line: 904, column: 10, scope: !1493, atomGroup: 258, atomRank: 1)
!1959 = !DILocation(line: 905, column: 5, scope: !1493)
!1960 = !DILocation(line: 905, column: 10, scope: !1493, atomGroup: 259, atomRank: 1)
!1961 = !DILocation(line: 906, column: 7, scope: !1493, atomGroup: 260, atomRank: 2)
!1962 = !DILocation(line: 907, column: 10, scope: !1493, atomGroup: 261, atomRank: 1)
!1963 = !DILocation(line: 908, column: 5, scope: !1493)
!1964 = !DILocation(line: 908, column: 10, scope: !1493, atomGroup: 262, atomRank: 1)
!1965 = !DILocation(line: 909, column: 7, scope: !1493, atomGroup: 263, atomRank: 2)
!1966 = !DILocation(line: 910, column: 10, scope: !1493, atomGroup: 264, atomRank: 1)
!1967 = !DILocation(line: 911, column: 5, scope: !1493)
!1968 = !DILocation(line: 911, column: 10, scope: !1493, atomGroup: 265, atomRank: 1)
!1969 = !DILocation(line: 912, column: 7, scope: !1493, atomGroup: 266, atomRank: 2)
!1970 = !DILocation(line: 913, column: 10, scope: !1493, atomGroup: 267, atomRank: 1)
!1971 = !DILocation(line: 914, column: 5, scope: !1493)
!1972 = !DILocation(line: 914, column: 10, scope: !1493, atomGroup: 268, atomRank: 1)
!1973 = !DILocation(line: 915, column: 7, scope: !1493, atomGroup: 269, atomRank: 2)
!1974 = !DILocation(line: 916, column: 10, scope: !1493, atomGroup: 270, atomRank: 1)
!1975 = !DILocation(line: 917, column: 5, scope: !1493)
!1976 = !DILocation(line: 917, column: 10, scope: !1493, atomGroup: 271, atomRank: 1)
!1977 = !DILocation(line: 918, column: 7, scope: !1493, atomGroup: 272, atomRank: 2)
!1978 = !DILocation(line: 919, column: 10, scope: !1493, atomGroup: 273, atomRank: 1)
!1979 = !DILocation(line: 920, column: 5, scope: !1493)
!1980 = !DILocation(line: 920, column: 10, scope: !1493, atomGroup: 274, atomRank: 1)
!1981 = !DILocation(line: 921, column: 7, scope: !1493, atomGroup: 275, atomRank: 2)
!1982 = !DILocation(line: 922, column: 12, scope: !1493)
!1983 = !DILocation(line: 922, column: 22, scope: !1493, atomGroup: 276, atomRank: 2)
!1984 = !DILocation(line: 922, column: 10, scope: !1493, atomGroup: 276, atomRank: 1)
!1985 = !DILocation(line: 923, column: 5, scope: !1493)
!1986 = !DILocation(line: 923, column: 10, scope: !1493, atomGroup: 277, atomRank: 1)
!1987 = !DILocation(line: 924, column: 7, scope: !1493, atomGroup: 278, atomRank: 2)
!1988 = !DILocation(line: 925, column: 10, scope: !1493, atomGroup: 279, atomRank: 1)
!1989 = !DILocation(line: 926, column: 5, scope: !1493)
!1990 = !DILocation(line: 926, column: 10, scope: !1493, atomGroup: 280, atomRank: 1)
!1991 = !DILocation(line: 927, column: 7, scope: !1493, atomGroup: 281, atomRank: 2)
!1992 = !DILocation(line: 928, column: 10, scope: !1493, atomGroup: 282, atomRank: 1)
!1993 = !DILocation(line: 929, column: 5, scope: !1493)
!1994 = !DILocation(line: 929, column: 10, scope: !1493, atomGroup: 283, atomRank: 1)
!1995 = !DILocation(line: 930, column: 7, scope: !1493, atomGroup: 284, atomRank: 2)
!1996 = !DILocation(line: 931, column: 10, scope: !1493, atomGroup: 285, atomRank: 1)
!1997 = !DILocation(line: 932, column: 5, scope: !1493)
!1998 = !DILocation(line: 932, column: 10, scope: !1493, atomGroup: 286, atomRank: 1)
!1999 = !DILocation(line: 933, column: 7, scope: !1493, atomGroup: 287, atomRank: 2)
!2000 = !DILocation(line: 934, column: 10, scope: !1493, atomGroup: 288, atomRank: 1)
!2001 = !DILocation(line: 935, column: 5, scope: !1493)
!2002 = !DILocation(line: 935, column: 10, scope: !1493, atomGroup: 289, atomRank: 1)
!2003 = !DILocation(line: 936, column: 7, scope: !1493, atomGroup: 290, atomRank: 2)
!2004 = !DILocation(line: 937, column: 10, scope: !1493, atomGroup: 291, atomRank: 1)
!2005 = !DILocation(line: 938, column: 5, scope: !1493)
!2006 = !DILocation(line: 938, column: 10, scope: !1493, atomGroup: 292, atomRank: 1)
!2007 = !DILocation(line: 939, column: 7, scope: !1493, atomGroup: 293, atomRank: 2)
!2008 = !DILocation(line: 940, column: 10, scope: !1493, atomGroup: 294, atomRank: 1)
!2009 = !DILocation(line: 941, column: 5, scope: !1493)
!2010 = !DILocation(line: 941, column: 10, scope: !1493, atomGroup: 295, atomRank: 1)
!2011 = !DILocation(line: 942, column: 7, scope: !1493, atomGroup: 296, atomRank: 2)
!2012 = !DILocation(line: 943, column: 10, scope: !1493, atomGroup: 297, atomRank: 1)
!2013 = !DILocation(line: 944, column: 5, scope: !1493)
!2014 = !DILocation(line: 944, column: 10, scope: !1493, atomGroup: 298, atomRank: 1)
!2015 = !DILocation(line: 945, column: 7, scope: !1493, atomGroup: 299, atomRank: 2)
!2016 = !DILocation(line: 946, column: 10, scope: !1493, atomGroup: 300, atomRank: 1)
!2017 = !DILocation(line: 947, column: 5, scope: !1493)
!2018 = !DILocation(line: 947, column: 10, scope: !1493, atomGroup: 301, atomRank: 1)
!2019 = !DILocation(line: 948, column: 7, scope: !1493, atomGroup: 302, atomRank: 2)
!2020 = !DILocation(line: 949, column: 10, scope: !1493, atomGroup: 303, atomRank: 1)
!2021 = !DILocation(line: 950, column: 5, scope: !1493)
!2022 = !DILocation(line: 950, column: 10, scope: !1493, atomGroup: 304, atomRank: 1)
!2023 = !DILocation(line: 951, column: 7, scope: !1493, atomGroup: 305, atomRank: 2)
!2024 = !DILocation(line: 952, column: 10, scope: !1493, atomGroup: 306, atomRank: 1)
!2025 = !DILocation(line: 953, column: 5, scope: !1493)
!2026 = !DILocation(line: 953, column: 10, scope: !1493, atomGroup: 307, atomRank: 1)
!2027 = !DILocation(line: 954, column: 7, scope: !1493, atomGroup: 308, atomRank: 2)
!2028 = !DILocation(line: 955, column: 10, scope: !1493, atomGroup: 309, atomRank: 1)
!2029 = !DILocation(line: 956, column: 5, scope: !1493)
!2030 = !DILocation(line: 956, column: 10, scope: !1493, atomGroup: 310, atomRank: 1)
!2031 = !DILocation(line: 957, column: 7, scope: !1493, atomGroup: 311, atomRank: 2)
!2032 = !DILocation(line: 958, column: 10, scope: !1493, atomGroup: 312, atomRank: 1)
!2033 = !DILocation(line: 959, column: 5, scope: !1493)
!2034 = !DILocation(line: 959, column: 10, scope: !1493, atomGroup: 313, atomRank: 1)
!2035 = !DILocation(line: 960, column: 7, scope: !1493, atomGroup: 314, atomRank: 2)
!2036 = !DILocation(line: 961, column: 10, scope: !1493, atomGroup: 315, atomRank: 1)
!2037 = !DILocation(line: 962, column: 5, scope: !1493)
!2038 = !DILocation(line: 962, column: 10, scope: !1493, atomGroup: 316, atomRank: 1)
!2039 = !DILocation(line: 963, column: 7, scope: !1493, atomGroup: 317, atomRank: 2)
!2040 = !DILocation(line: 964, column: 10, scope: !1493, atomGroup: 318, atomRank: 1)
!2041 = !DILocation(line: 965, column: 5, scope: !1493)
!2042 = !DILocation(line: 965, column: 10, scope: !1493, atomGroup: 319, atomRank: 1)
!2043 = !DILocation(line: 966, column: 7, scope: !1493, atomGroup: 320, atomRank: 2)
!2044 = !DILocation(line: 967, column: 10, scope: !1493, atomGroup: 321, atomRank: 1)
!2045 = !DILocation(line: 968, column: 5, scope: !1493)
!2046 = !DILocation(line: 968, column: 10, scope: !1493, atomGroup: 322, atomRank: 1)
!2047 = !DILocation(line: 969, column: 7, scope: !1493, atomGroup: 323, atomRank: 2)
!2048 = !DILocation(line: 970, column: 10, scope: !1493, atomGroup: 324, atomRank: 1)
!2049 = !DILocation(line: 971, column: 5, scope: !1493)
!2050 = !DILocation(line: 971, column: 10, scope: !1493, atomGroup: 325, atomRank: 1)
!2051 = !DILocation(line: 972, column: 7, scope: !1493, atomGroup: 326, atomRank: 2)
!2052 = !DILocation(line: 973, column: 10, scope: !1493, atomGroup: 327, atomRank: 1)
!2053 = !DILocation(line: 974, column: 5, scope: !1493)
!2054 = !DILocation(line: 974, column: 10, scope: !1493, atomGroup: 328, atomRank: 1)
!2055 = !DILocation(line: 975, column: 7, scope: !1493, atomGroup: 329, atomRank: 2)
!2056 = !DILocation(line: 976, column: 18, scope: !1493)
!2057 = !DILocation(line: 976, column: 13, scope: !1493)
!2058 = !DILocation(line: 976, column: 37, scope: !1493)
!2059 = !DILocation(line: 976, column: 52, scope: !1493)
!2060 = !DILocation(line: 976, column: 47, scope: !1493)
!2061 = !DILocation(line: 976, column: 71, scope: !1493)
!2062 = !DILocation(line: 976, column: 78, scope: !1493, atomGroup: 330, atomRank: 2)
!2063 = !DILocation(line: 976, column: 10, scope: !1493, atomGroup: 330, atomRank: 1)
!2064 = !DILocation(line: 977, column: 5, scope: !1493)
!2065 = !DILocation(line: 977, column: 10, scope: !1493, atomGroup: 331, atomRank: 1)
!2066 = !DILocation(line: 978, column: 7, scope: !1493, atomGroup: 332, atomRank: 2)
!2067 = !DILocation(line: 979, column: 10, scope: !1493, atomGroup: 333, atomRank: 1)
!2068 = !DILocation(line: 980, column: 5, scope: !1493)
!2069 = !DILocation(line: 980, column: 10, scope: !1493, atomGroup: 334, atomRank: 1)
!2070 = !DILocation(line: 981, column: 7, scope: !1493, atomGroup: 335, atomRank: 2)
!2071 = !DILocation(line: 0, scope: !1508)
!2072 = !DILocation(line: 987, column: 14, scope: !1508, atomGroup: 342, atomRank: 1)
!2073 = !DILocation(line: 988, column: 9, scope: !1508)
!2074 = !DILocation(line: 988, column: 14, scope: !1508, atomGroup: 343, atomRank: 1)
!2075 = !DILocation(line: 989, column: 11, scope: !1508, atomGroup: 344, atomRank: 2)
!2076 = !DILocation(line: 990, column: 14, scope: !1508, atomGroup: 345, atomRank: 1)
!2077 = !DILocation(line: 991, column: 9, scope: !1508)
!2078 = !DILocation(line: 991, column: 14, scope: !1508, atomGroup: 346, atomRank: 1)
!2079 = !DILocation(line: 992, column: 11, scope: !1508, atomGroup: 347, atomRank: 2)
!2080 = !DILocation(line: 987, column: 14, scope: !1508, atomGroup: 553, atomRank: 1)
!2081 = !DILocation(line: 988, column: 14, scope: !1508, atomGroup: 554, atomRank: 1)
!2082 = !DILocation(line: 989, column: 11, scope: !1508, atomGroup: 555, atomRank: 2)
!2083 = !DILocation(line: 990, column: 14, scope: !1508, atomGroup: 556, atomRank: 1)
!2084 = !DILocation(line: 991, column: 14, scope: !1508, atomGroup: 557, atomRank: 1)
!2085 = !DILocation(line: 992, column: 11, scope: !1508, atomGroup: 558, atomRank: 2)
!2086 = !DILocation(line: 987, column: 14, scope: !1508, atomGroup: 562, atomRank: 1)
!2087 = !DILocation(line: 988, column: 14, scope: !1508, atomGroup: 563, atomRank: 1)
!2088 = !DILocation(line: 989, column: 11, scope: !1508, atomGroup: 564, atomRank: 2)
!2089 = !DILocation(line: 990, column: 14, scope: !1508, atomGroup: 565, atomRank: 1)
!2090 = !DILocation(line: 991, column: 14, scope: !1508, atomGroup: 566, atomRank: 1)
!2091 = !DILocation(line: 992, column: 11, scope: !1508, atomGroup: 567, atomRank: 2)
!2092 = !DILocation(line: 987, column: 14, scope: !1508, atomGroup: 571, atomRank: 1)
!2093 = !DILocation(line: 988, column: 14, scope: !1508, atomGroup: 572, atomRank: 1)
!2094 = !DILocation(line: 989, column: 11, scope: !1508, atomGroup: 573, atomRank: 2)
!2095 = !DILocation(line: 990, column: 14, scope: !1508, atomGroup: 574, atomRank: 1)
!2096 = !DILocation(line: 991, column: 14, scope: !1508, atomGroup: 575, atomRank: 1)
!2097 = !DILocation(line: 992, column: 11, scope: !1508, atomGroup: 576, atomRank: 2)
!2098 = !DILocation(line: 995, column: 10, scope: !1493, atomGroup: 351, atomRank: 1)
!2099 = !DILocation(line: 996, column: 5, scope: !1493)
!2100 = !DILocation(line: 996, column: 10, scope: !1493, atomGroup: 352, atomRank: 1)
!2101 = !DILocation(line: 997, column: 7, scope: !1493, atomGroup: 353, atomRank: 2)
!2102 = !DILocation(line: 998, column: 10, scope: !1493, atomGroup: 354, atomRank: 1)
!2103 = !DILocation(line: 999, column: 5, scope: !1493)
!2104 = !DILocation(line: 999, column: 10, scope: !1493, atomGroup: 355, atomRank: 1)
!2105 = !DILocation(line: 1000, column: 7, scope: !1493, atomGroup: 356, atomRank: 2)
!2106 = !DILocation(line: 1001, column: 19, scope: !1493)
!2107 = !DILocation(line: 1001, column: 25, scope: !1493)
!2108 = !DILocation(line: 1001, column: 12, scope: !1493)
!2109 = !DILocation(line: 1001, column: 12, scope: !1493, atomGroup: 357, atomRank: 3)
!2110 = !DILocation(line: 1001, column: 10, scope: !1493, atomGroup: 357, atomRank: 1)
!2111 = !DILocation(line: 1002, column: 5, scope: !1493)
!2112 = !DILocation(line: 1002, column: 10, scope: !1493, atomGroup: 358, atomRank: 1)
!2113 = !DILocation(line: 1003, column: 7, scope: !1493, atomGroup: 359, atomRank: 2)
!2114 = !DILocation(line: 1004, column: 10, scope: !1493, atomGroup: 360, atomRank: 1)
!2115 = !DILocation(line: 1005, column: 5, scope: !1493)
!2116 = !DILocation(line: 1005, column: 10, scope: !1493, atomGroup: 361, atomRank: 1)
!2117 = !DILocation(line: 1006, column: 7, scope: !1493, atomGroup: 362, atomRank: 2)
!2118 = !DILocation(line: 1007, column: 10, scope: !1493, atomGroup: 363, atomRank: 1)
!2119 = !DILocation(line: 1008, column: 5, scope: !1493)
!2120 = !DILocation(line: 1008, column: 10, scope: !1493, atomGroup: 364, atomRank: 1)
!2121 = !DILocation(line: 1009, column: 7, scope: !1493, atomGroup: 365, atomRank: 2)
!2122 = !DILocation(line: 1010, column: 10, scope: !1493, atomGroup: 366, atomRank: 1)
!2123 = !DILocation(line: 1011, column: 5, scope: !1493)
!2124 = !DILocation(line: 1011, column: 10, scope: !1493, atomGroup: 367, atomRank: 1)
!2125 = !DILocation(line: 1012, column: 7, scope: !1493, atomGroup: 368, atomRank: 2)
!2126 = !DILocation(line: 1013, column: 10, scope: !1493, atomGroup: 369, atomRank: 1)
!2127 = !DILocation(line: 1014, column: 5, scope: !1493)
!2128 = !DILocation(line: 1014, column: 10, scope: !1493, atomGroup: 370, atomRank: 1)
!2129 = !DILocation(line: 1015, column: 7, scope: !1493, atomGroup: 371, atomRank: 2)
!2130 = !DILocation(line: 1016, column: 10, scope: !1493, atomGroup: 372, atomRank: 1)
!2131 = !DILocation(line: 1017, column: 5, scope: !1493)
!2132 = !DILocation(line: 1017, column: 10, scope: !1493, atomGroup: 373, atomRank: 1)
!2133 = !DILocation(line: 1018, column: 7, scope: !1493, atomGroup: 374, atomRank: 2)
!2134 = !DILocation(line: 1019, column: 18, scope: !1493)
!2135 = !DILocation(line: 1019, column: 13, scope: !1493)
!2136 = !DILocation(line: 1019, column: 38, scope: !1493)
!2137 = !DILocation(line: 1019, column: 53, scope: !1493)
!2138 = !DILocation(line: 1019, column: 48, scope: !1493)
!2139 = !DILocation(line: 1019, column: 73, scope: !1493)
!2140 = !DILocation(line: 1019, column: 80, scope: !1493, atomGroup: 375, atomRank: 2)
!2141 = !DILocation(line: 1019, column: 10, scope: !1493, atomGroup: 375, atomRank: 1)
!2142 = !DILocation(line: 1020, column: 5, scope: !1493)
!2143 = !DILocation(line: 1020, column: 10, scope: !1493, atomGroup: 376, atomRank: 1)
!2144 = !DILocation(line: 1021, column: 7, scope: !1493, atomGroup: 377, atomRank: 2)
!2145 = !DILocation(line: 1022, column: 10, scope: !1493, atomGroup: 378, atomRank: 1)
!2146 = !DILocation(line: 1023, column: 5, scope: !1493)
!2147 = !DILocation(line: 1023, column: 10, scope: !1493, atomGroup: 379, atomRank: 1)
!2148 = !DILocation(line: 1024, column: 7, scope: !1493, atomGroup: 380, atomRank: 2)
!2149 = !DILocation(line: 1025, column: 10, scope: !1493, atomGroup: 381, atomRank: 1)
!2150 = !DILocation(line: 1026, column: 5, scope: !1493)
!2151 = !DILocation(line: 1026, column: 10, scope: !1493, atomGroup: 382, atomRank: 1)
!2152 = !DILocation(line: 1027, column: 7, scope: !1493, atomGroup: 383, atomRank: 2)
!2153 = !DILocation(line: 1028, column: 10, scope: !1493, atomGroup: 384, atomRank: 1)
!2154 = !DILocation(line: 1029, column: 5, scope: !1493)
!2155 = !DILocation(line: 1029, column: 10, scope: !1493, atomGroup: 385, atomRank: 1)
!2156 = !DILocation(line: 1030, column: 7, scope: !1493, atomGroup: 386, atomRank: 2)
!2157 = !DILocation(line: 0, scope: !1512)
!2158 = !DILocation(line: 1036, column: 14, scope: !1512, atomGroup: 393, atomRank: 1)
!2159 = !DILocation(line: 1037, column: 9, scope: !1512)
!2160 = !DILocation(line: 1037, column: 14, scope: !1512, atomGroup: 394, atomRank: 1)
!2161 = !DILocation(line: 1038, column: 11, scope: !1512, atomGroup: 395, atomRank: 2)
!2162 = !DILocation(line: 1039, column: 14, scope: !1512, atomGroup: 396, atomRank: 1)
!2163 = !DILocation(line: 1040, column: 9, scope: !1512)
!2164 = !DILocation(line: 1040, column: 14, scope: !1512, atomGroup: 397, atomRank: 1)
!2165 = !DILocation(line: 1041, column: 11, scope: !1512, atomGroup: 398, atomRank: 2)
!2166 = !DILocation(line: 1036, column: 14, scope: !1512, atomGroup: 580, atomRank: 1)
!2167 = !DILocation(line: 1037, column: 14, scope: !1512, atomGroup: 581, atomRank: 1)
!2168 = !DILocation(line: 1038, column: 11, scope: !1512, atomGroup: 582, atomRank: 2)
!2169 = !DILocation(line: 1039, column: 14, scope: !1512, atomGroup: 583, atomRank: 1)
!2170 = !DILocation(line: 1040, column: 14, scope: !1512, atomGroup: 584, atomRank: 1)
!2171 = !DILocation(line: 1041, column: 11, scope: !1512, atomGroup: 585, atomRank: 2)
!2172 = !DILocation(line: 1036, column: 14, scope: !1512, atomGroup: 589, atomRank: 1)
!2173 = !DILocation(line: 1037, column: 14, scope: !1512, atomGroup: 590, atomRank: 1)
!2174 = !DILocation(line: 1038, column: 11, scope: !1512, atomGroup: 591, atomRank: 2)
!2175 = !DILocation(line: 1039, column: 14, scope: !1512, atomGroup: 592, atomRank: 1)
!2176 = !DILocation(line: 1040, column: 14, scope: !1512, atomGroup: 593, atomRank: 1)
!2177 = !DILocation(line: 1041, column: 11, scope: !1512, atomGroup: 594, atomRank: 2)
!2178 = !DILocation(line: 1036, column: 14, scope: !1512, atomGroup: 598, atomRank: 1)
!2179 = !DILocation(line: 1037, column: 14, scope: !1512, atomGroup: 599, atomRank: 1)
!2180 = !DILocation(line: 1038, column: 11, scope: !1512, atomGroup: 600, atomRank: 2)
!2181 = !DILocation(line: 1039, column: 14, scope: !1512, atomGroup: 601, atomRank: 1)
!2182 = !DILocation(line: 1040, column: 14, scope: !1512, atomGroup: 602, atomRank: 1)
!2183 = !DILocation(line: 1041, column: 11, scope: !1512, atomGroup: 603, atomRank: 2)
!2184 = !DILocation(line: 1036, column: 14, scope: !1512, atomGroup: 607, atomRank: 1)
!2185 = !DILocation(line: 1037, column: 14, scope: !1512, atomGroup: 608, atomRank: 1)
!2186 = !DILocation(line: 1038, column: 11, scope: !1512, atomGroup: 609, atomRank: 2)
!2187 = !DILocation(line: 1039, column: 14, scope: !1512, atomGroup: 610, atomRank: 1)
!2188 = !DILocation(line: 1040, column: 14, scope: !1512, atomGroup: 611, atomRank: 1)
!2189 = !DILocation(line: 1041, column: 11, scope: !1512, atomGroup: 612, atomRank: 2)
!2190 = !DILocation(line: 1036, column: 14, scope: !1512, atomGroup: 616, atomRank: 1)
!2191 = !DILocation(line: 1037, column: 14, scope: !1512, atomGroup: 617, atomRank: 1)
!2192 = !DILocation(line: 1038, column: 11, scope: !1512, atomGroup: 618, atomRank: 2)
!2193 = !DILocation(line: 1039, column: 14, scope: !1512, atomGroup: 619, atomRank: 1)
!2194 = !DILocation(line: 1040, column: 14, scope: !1512, atomGroup: 620, atomRank: 1)
!2195 = !DILocation(line: 1041, column: 11, scope: !1512, atomGroup: 621, atomRank: 2)
!2196 = !DILocation(line: 1036, column: 14, scope: !1512, atomGroup: 625, atomRank: 1)
!2197 = !DILocation(line: 1037, column: 14, scope: !1512, atomGroup: 626, atomRank: 1)
!2198 = !DILocation(line: 1038, column: 11, scope: !1512, atomGroup: 627, atomRank: 2)
!2199 = !DILocation(line: 1039, column: 14, scope: !1512, atomGroup: 628, atomRank: 1)
!2200 = !DILocation(line: 1040, column: 14, scope: !1512, atomGroup: 629, atomRank: 1)
!2201 = !DILocation(line: 1041, column: 11, scope: !1512, atomGroup: 630, atomRank: 2)
!2202 = !DILocation(line: 1036, column: 14, scope: !1512, atomGroup: 634, atomRank: 1)
!2203 = !DILocation(line: 1037, column: 14, scope: !1512, atomGroup: 635, atomRank: 1)
!2204 = !DILocation(line: 1038, column: 11, scope: !1512, atomGroup: 636, atomRank: 2)
!2205 = !DILocation(line: 1039, column: 14, scope: !1512, atomGroup: 637, atomRank: 1)
!2206 = !DILocation(line: 1040, column: 14, scope: !1512, atomGroup: 638, atomRank: 1)
!2207 = !DILocation(line: 1041, column: 11, scope: !1512, atomGroup: 639, atomRank: 2)
!2208 = !DILocation(line: 1044, column: 10, scope: !1493, atomGroup: 402, atomRank: 1)
!2209 = !DILocation(line: 1045, column: 5, scope: !1493)
!2210 = !DILocation(line: 1045, column: 10, scope: !1493, atomGroup: 403, atomRank: 1)
!2211 = !DILocation(line: 1046, column: 7, scope: !1493, atomGroup: 404, atomRank: 2)
!2212 = !DILocation(line: 1047, column: 19, scope: !1493)
!2213 = !DILocation(line: 1047, column: 25, scope: !1493)
!2214 = !DILocation(line: 1047, column: 12, scope: !1493)
!2215 = !DILocation(line: 1047, column: 12, scope: !1493, atomGroup: 405, atomRank: 3)
!2216 = !DILocation(line: 1047, column: 10, scope: !1493, atomGroup: 405, atomRank: 1)
!2217 = !DILocation(line: 1048, column: 5, scope: !1493)
!2218 = !DILocation(line: 1048, column: 10, scope: !1493, atomGroup: 406, atomRank: 1)
!2219 = !DILocation(line: 1049, column: 7, scope: !1493, atomGroup: 407, atomRank: 2)
!2220 = !DILocation(line: 1050, column: 10, scope: !1493, atomGroup: 408, atomRank: 1)
!2221 = !DILocation(line: 1051, column: 5, scope: !1493)
!2222 = !DILocation(line: 1051, column: 10, scope: !1493, atomGroup: 409, atomRank: 1)
!2223 = !DILocation(line: 1052, column: 7, scope: !1493, atomGroup: 410, atomRank: 2)
!2224 = !DILocation(line: 1053, column: 10, scope: !1493, atomGroup: 411, atomRank: 1)
!2225 = !DILocation(line: 1054, column: 5, scope: !1493)
!2226 = !DILocation(line: 1054, column: 10, scope: !1493, atomGroup: 412, atomRank: 1)
!2227 = !DILocation(line: 1055, column: 7, scope: !1493, atomGroup: 413, atomRank: 2)
!2228 = !DILocation(line: 1056, column: 10, scope: !1493, atomGroup: 414, atomRank: 1)
!2229 = !DILocation(line: 1057, column: 5, scope: !1493)
!2230 = !DILocation(line: 1057, column: 10, scope: !1493, atomGroup: 415, atomRank: 1)
!2231 = !DILocation(line: 1058, column: 7, scope: !1493, atomGroup: 416, atomRank: 2)
!2232 = !DILocation(line: 1059, column: 10, scope: !1493, atomGroup: 417, atomRank: 1)
!2233 = !DILocation(line: 1060, column: 5, scope: !1493)
!2234 = !DILocation(line: 1060, column: 10, scope: !1493, atomGroup: 418, atomRank: 1)
!2235 = !DILocation(line: 1061, column: 7, scope: !1493, atomGroup: 419, atomRank: 2)
!2236 = !DILocation(line: 1062, column: 10, scope: !1493, atomGroup: 420, atomRank: 1)
!2237 = !DILocation(line: 1063, column: 5, scope: !1493)
!2238 = !DILocation(line: 1063, column: 10, scope: !1493, atomGroup: 421, atomRank: 1)
!2239 = !DILocation(line: 1064, column: 7, scope: !1493, atomGroup: 422, atomRank: 2)
!2240 = !DILocation(line: 1065, column: 19, scope: !1493)
!2241 = !DILocation(line: 1065, column: 5, scope: !1493)
!2242 = !DILocation(line: 1066, column: 1, scope: !1493, atomGroup: 423, atomRank: 1)
!2243 = distinct !DISubprogram(name: "GfxPost_DrawTex16", scope: !17, file: !17, line: 1069, type: !2244, scopeLine: 1069, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2246, keyInstructions: true)
!2244 = !DISubroutineType(types: !2245)
!2245 = !{null, !54, !32}
!2246 = !{!2247, !2248, !2249, !2269, !2270, !2271, !2272, !2273, !2274, !2275, !2276, !2277, !2278, !2279}
!2247 = !DILocalVariable(name: "tbp", arg: 1, scope: !2243, file: !17, line: 1069, type: !54)
!2248 = !DILocalVariable(name: "alpha", arg: 2, scope: !2243, file: !17, line: 1069, type: !32)
!2249 = !DILocalVariable(name: "q", scope: !2243, file: !17, line: 1070, type: !2250)
!2250 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxPostQuad", file: !138, line: 46, baseType: !2251)
!2251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxPostQuad", file: !138, line: 38, size: 512, elements: !2252)
!2252 = !{!2253, !2254, !2255, !2256, !2257, !2258, !2259, !2260, !2261, !2262, !2263, !2264, !2265, !2266, !2267, !2268}
!2253 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !2251, file: !138, line: 39, baseType: !54, size: 32)
!2254 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !2251, file: !138, line: 39, baseType: !54, size: 32, offset: 32)
!2255 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !2251, file: !138, line: 39, baseType: !54, size: 32, offset: 64)
!2256 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !2251, file: !138, line: 39, baseType: !54, size: 32, offset: 96)
!2257 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !2251, file: !138, line: 40, baseType: !54, size: 32, offset: 128)
!2258 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !2251, file: !138, line: 40, baseType: !54, size: 32, offset: 160)
!2259 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !2251, file: !138, line: 41, baseType: !54, size: 32, offset: 192)
!2260 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !2251, file: !138, line: 41, baseType: !54, size: 32, offset: 224)
!2261 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !2251, file: !138, line: 42, baseType: !54, size: 32, offset: 256)
!2262 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !2251, file: !138, line: 42, baseType: !54, size: 32, offset: 288)
!2263 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !2251, file: !138, line: 43, baseType: !54, size: 32, offset: 320)
!2264 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !2251, file: !138, line: 43, baseType: !54, size: 32, offset: 352)
!2265 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2251, file: !138, line: 44, baseType: !54, size: 32, offset: 384)
!2266 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !2251, file: !138, line: 44, baseType: !54, size: 32, offset: 416)
!2267 = !DIDerivedType(tag: DW_TAG_member, name: "dx", scope: !2251, file: !138, line: 45, baseType: !54, size: 32, offset: 448)
!2268 = !DIDerivedType(tag: DW_TAG_member, name: "dy", scope: !2251, file: !138, line: 45, baseType: !54, size: 32, offset: 480)
!2269 = !DILocalVariable(name: "p", scope: !2243, file: !17, line: 1071, type: !38)
!2270 = !DILocalVariable(name: "tag", scope: !2243, file: !17, line: 1072, type: !38)
!2271 = !DILocalVariable(name: "i", scope: !2243, file: !17, line: 1073, type: !54)
!2272 = !DILocalVariable(name: "u1", scope: !2243, file: !17, line: 1074, type: !54)
!2273 = !DILocalVariable(name: "step", scope: !2243, file: !17, line: 1075, type: !54)
!2274 = !DILocalVariable(name: "u", scope: !2243, file: !17, line: 1076, type: !54)
!2275 = !DILocalVariable(name: "x", scope: !2243, file: !17, line: 1077, type: !54)
!2276 = !DILocalVariable(name: "half", scope: !2243, file: !17, line: 1078, type: !54)
!2277 = !DILocalVariable(name: "w", scope: !2243, file: !17, line: 1079, type: !54)
!2278 = !DILocalVariable(name: "h", scope: !2243, file: !17, line: 1080, type: !54)
!2279 = !DILocalVariable(name: "n", scope: !2243, file: !17, line: 1081, type: !54)
!2280 = !DILocalVariable(name: "q", arg: 1, scope: !2281, file: !17, line: 1882, type: !2284)
!2281 = distinct !DISubprogram(name: "GfxPostQuad_Set", scope: !17, file: !17, line: 1882, type: !2282, scopeLine: 1883, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2285, keyInstructions: true)
!2282 = !DISubroutineType(types: !2283)
!2283 = !{null, !2284, !54, !54, !1238, !1238, !1238, !1238, !54, !54, !54, !54, !1238}
!2284 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2250, size: 64)
!2285 = !{!2280, !2286, !2287, !2288, !2289, !2290, !2291, !2292, !2293, !2294, !2295, !2296}
!2286 = !DILocalVariable(name: "baseX", arg: 2, scope: !2281, file: !17, line: 1882, type: !54)
!2287 = !DILocalVariable(name: "baseY", arg: 3, scope: !2281, file: !17, line: 1882, type: !54)
!2288 = !DILocalVariable(name: "u0", arg: 4, scope: !2281, file: !17, line: 1882, type: !1238)
!2289 = !DILocalVariable(name: "v0", arg: 5, scope: !2281, file: !17, line: 1882, type: !1238)
!2290 = !DILocalVariable(name: "u1", arg: 6, scope: !2281, file: !17, line: 1882, type: !1238)
!2291 = !DILocalVariable(name: "v1", arg: 7, scope: !2281, file: !17, line: 1882, type: !1238)
!2292 = !DILocalVariable(name: "dx", arg: 8, scope: !2281, file: !17, line: 1882, type: !54)
!2293 = !DILocalVariable(name: "dy", arg: 9, scope: !2281, file: !17, line: 1882, type: !54)
!2294 = !DILocalVariable(name: "w", arg: 10, scope: !2281, file: !17, line: 1882, type: !54)
!2295 = !DILocalVariable(name: "h", arg: 11, scope: !2281, file: !17, line: 1882, type: !54)
!2296 = !DILocalVariable(name: "half", arg: 12, scope: !2281, file: !17, line: 1883, type: !1238)
!2297 = !DILocation(line: 0, scope: !2281, inlinedAt: !2298)
!2298 = distinct !DILocation(line: 1116, column: 9, scope: !2299)
!2299 = distinct !DILexicalBlock(scope: !2300, file: !17, line: 1113, column: 29)
!2300 = distinct !DILexicalBlock(scope: !2243, file: !17, line: 1113, column: 5)
!2301 = !DILocation(line: 0, scope: !2243)
!2302 = !DILocation(line: 1083, column: 9, scope: !2243, atomGroup: 8, atomRank: 3)
!2303 = !DILocation(line: 1083, column: 9, scope: !2243, atomGroup: 8, atomRank: 2)
!2304 = !DILocation(line: 1084, column: 10, scope: !2243, atomGroup: 9, atomRank: 1)
!2305 = !DILocation(line: 1085, column: 5, scope: !2243)
!2306 = !DILocation(line: 1085, column: 10, scope: !2243, atomGroup: 10, atomRank: 1)
!2307 = !DILocation(line: 1086, column: 7, scope: !2243, atomGroup: 11, atomRank: 2)
!2308 = !DILocation(line: 1087, column: 10, scope: !2243, atomGroup: 12, atomRank: 1)
!2309 = !DILocation(line: 1088, column: 5, scope: !2243)
!2310 = !DILocation(line: 1088, column: 10, scope: !2243, atomGroup: 13, atomRank: 1)
!2311 = !DILocation(line: 1089, column: 7, scope: !2243, atomGroup: 14, atomRank: 2)
!2312 = !DILocation(line: 1090, column: 10, scope: !2243, atomGroup: 15, atomRank: 1)
!2313 = !DILocation(line: 1091, column: 5, scope: !2243)
!2314 = !DILocation(line: 1091, column: 10, scope: !2243, atomGroup: 16, atomRank: 1)
!2315 = !DILocation(line: 1092, column: 7, scope: !2243, atomGroup: 17, atomRank: 2)
!2316 = !DILocation(line: 1093, column: 10, scope: !2243, atomGroup: 18, atomRank: 1)
!2317 = !DILocation(line: 1094, column: 5, scope: !2243)
!2318 = !DILocation(line: 1094, column: 10, scope: !2243, atomGroup: 19, atomRank: 1)
!2319 = !DILocation(line: 1095, column: 7, scope: !2243, atomGroup: 20, atomRank: 2)
!2320 = !DILocation(line: 1096, column: 10, scope: !2243, atomGroup: 21, atomRank: 1)
!2321 = !DILocation(line: 1097, column: 5, scope: !2243)
!2322 = !DILocation(line: 1097, column: 10, scope: !2243, atomGroup: 22, atomRank: 1)
!2323 = !DILocation(line: 1098, column: 7, scope: !2243, atomGroup: 23, atomRank: 2)
!2324 = !DILocation(line: 1099, column: 10, scope: !2243, atomGroup: 24, atomRank: 1)
!2325 = !DILocation(line: 1100, column: 5, scope: !2243)
!2326 = !DILocation(line: 1100, column: 10, scope: !2243, atomGroup: 25, atomRank: 1)
!2327 = !DILocation(line: 1101, column: 7, scope: !2243, atomGroup: 26, atomRank: 2)
!2328 = !DILocation(line: 1102, column: 12, scope: !2243)
!2329 = !DILocation(line: 1102, column: 36, scope: !2243, atomGroup: 27, atomRank: 2)
!2330 = !DILocation(line: 1102, column: 10, scope: !2243, atomGroup: 27, atomRank: 1)
!2331 = !DILocation(line: 1103, column: 5, scope: !2243)
!2332 = !DILocation(line: 1103, column: 10, scope: !2243, atomGroup: 28, atomRank: 1)
!2333 = !DILocation(line: 1104, column: 7, scope: !2243, atomGroup: 29, atomRank: 2)
!2334 = !DILocation(line: 1105, column: 10, scope: !2243, atomGroup: 30, atomRank: 1)
!2335 = !DILocation(line: 1106, column: 5, scope: !2243)
!2336 = !DILocation(line: 1106, column: 10, scope: !2243, atomGroup: 31, atomRank: 1)
!2337 = !DILocation(line: 1107, column: 7, scope: !2243, atomGroup: 32, atomRank: 2)
!2338 = !DILocation(line: 1108, column: 10, scope: !2243, atomGroup: 33, atomRank: 1)
!2339 = !DILocation(line: 1109, column: 5, scope: !2243)
!2340 = !DILocation(line: 1109, column: 10, scope: !2243, atomGroup: 34, atomRank: 1)
!2341 = !DILocation(line: 1112, column: 7, scope: !2243, atomGroup: 37, atomRank: 2)
!2342 = !DILocation(line: 1113, column: 5, scope: !2243, atomGroup: 644, atomRank: 1)
!2343 = !DILocation(line: 1124, column: 11, scope: !2299, atomGroup: 49, atomRank: 2)
!2344 = !DILocation(line: 1115, column: 16, scope: !2299, atomGroup: 41, atomRank: 2)
!2345 = !DILocation(line: 1884, column: 13, scope: !2281, inlinedAt: !2298)
!2346 = !DILocation(line: 1884, column: 16, scope: !2281, inlinedAt: !2298, atomGroup: 1, atomRank: 2)
!2347 = !DILocation(line: 1886, column: 13, scope: !2281, inlinedAt: !2298)
!2348 = !DILocation(line: 1886, column: 16, scope: !2281, inlinedAt: !2298, atomGroup: 3, atomRank: 2)
!2349 = !DILocation(line: 1898, column: 26, scope: !2281, inlinedAt: !2298, atomGroup: 14, atomRank: 2)
!2350 = !DILocation(line: 1900, column: 38, scope: !2281, inlinedAt: !2298, atomGroup: 16, atomRank: 2)
!2351 = !DILocation(line: 1117, column: 26, scope: !2299, atomGroup: 42, atomRank: 2)
!2352 = !DILocation(line: 1117, column: 14, scope: !2299, atomGroup: 42, atomRank: 1)
!2353 = !DILocation(line: 1118, column: 26, scope: !2299, atomGroup: 43, atomRank: 2)
!2354 = !DILocation(line: 1118, column: 9, scope: !2299)
!2355 = !DILocation(line: 1118, column: 14, scope: !2299, atomGroup: 43, atomRank: 1)
!2356 = !DILocation(line: 1119, column: 11, scope: !2299, atomGroup: 44, atomRank: 2)
!2357 = !DILocation(line: 1120, column: 26, scope: !2299, atomGroup: 45, atomRank: 2)
!2358 = !DILocation(line: 1120, column: 14, scope: !2299, atomGroup: 45, atomRank: 1)
!2359 = !DILocation(line: 1121, column: 26, scope: !2299, atomGroup: 46, atomRank: 2)
!2360 = !DILocation(line: 1121, column: 9, scope: !2299)
!2361 = !DILocation(line: 1121, column: 14, scope: !2299, atomGroup: 46, atomRank: 1)
!2362 = !DILocation(line: 1122, column: 11, scope: !2299, atomGroup: 47, atomRank: 2)
!2363 = !DILocation(line: 1113, column: 25, scope: !2300, atomGroup: 50, atomRank: 2)
!2364 = !DILocation(line: 1113, column: 19, scope: !2300, atomGroup: 39, atomRank: 1)
!2365 = !DILocation(line: 1113, column: 5, scope: !2243, atomGroup: 40, atomRank: 1)
!2366 = distinct !{!2366, !2367, !2368}
!2367 = !DILocation(line: 1113, column: 5, scope: !2243)
!2368 = !DILocation(line: 1125, column: 5, scope: !2243)
!2369 = !DILocation(line: 1110, column: 7, scope: !2243, atomGroup: 35, atomRank: 2)
!2370 = !DILocation(line: 1126, column: 12, scope: !2243, atomGroup: 52, atomRank: 1)
!2371 = !DILocation(line: 1127, column: 5, scope: !2243)
!2372 = !DILocation(line: 1127, column: 12, scope: !2243, atomGroup: 53, atomRank: 1)
!2373 = !DILocation(line: 1128, column: 19, scope: !2243)
!2374 = !DILocation(line: 1128, column: 5, scope: !2243)
!2375 = !DILocation(line: 1129, column: 1, scope: !2243, atomGroup: 54, atomRank: 1)
!2376 = !DILocation(line: 0, scope: !2281)
!2377 = !DILocation(line: 1884, column: 13, scope: !2281)
!2378 = !DILocation(line: 1884, column: 16, scope: !2281, atomGroup: 1, atomRank: 2)
!2379 = !DILocation(line: 1884, column: 8, scope: !2281)
!2380 = !DILocation(line: 1884, column: 11, scope: !2281, atomGroup: 1, atomRank: 1)
!2381 = !DILocation(line: 1885, column: 13, scope: !2281)
!2382 = !DILocation(line: 1885, column: 16, scope: !2281, atomGroup: 2, atomRank: 2)
!2383 = !DILocation(line: 1885, column: 8, scope: !2281)
!2384 = !DILocation(line: 1885, column: 11, scope: !2281, atomGroup: 2, atomRank: 1)
!2385 = !DILocation(line: 1886, column: 13, scope: !2281)
!2386 = !DILocation(line: 1886, column: 16, scope: !2281, atomGroup: 3, atomRank: 2)
!2387 = !DILocation(line: 1886, column: 8, scope: !2281)
!2388 = !DILocation(line: 1886, column: 11, scope: !2281, atomGroup: 3, atomRank: 1)
!2389 = !DILocation(line: 1887, column: 13, scope: !2281)
!2390 = !DILocation(line: 1887, column: 16, scope: !2281, atomGroup: 4, atomRank: 2)
!2391 = !DILocation(line: 1887, column: 8, scope: !2281)
!2392 = !DILocation(line: 1887, column: 11, scope: !2281, atomGroup: 4, atomRank: 1)
!2393 = !DILocation(line: 1888, column: 14, scope: !2394, atomGroup: 5, atomRank: 2)
!2394 = distinct !DILexicalBlock(scope: !2281, file: !17, line: 1888, column: 9)
!2395 = !DILocation(line: 1888, column: 14, scope: !2394, atomGroup: 5, atomRank: 1)
!2396 = !DILocation(line: 1889, column: 27, scope: !2397, atomGroup: 6, atomRank: 2)
!2397 = distinct !DILexicalBlock(scope: !2394, file: !17, line: 1888, column: 20)
!2398 = !DILocation(line: 1889, column: 15, scope: !2397, atomGroup: 6, atomRank: 1)
!2399 = !DILocation(line: 1890, column: 27, scope: !2397, atomGroup: 7, atomRank: 2)
!2400 = !DILocation(line: 1890, column: 15, scope: !2397, atomGroup: 7, atomRank: 1)
!2401 = !DILocation(line: 1891, column: 27, scope: !2397, atomGroup: 8, atomRank: 2)
!2402 = !DILocation(line: 1891, column: 15, scope: !2397, atomGroup: 8, atomRank: 1)
!2403 = !DILocation(line: 1892, column: 27, scope: !2397, atomGroup: 9, atomRank: 2)
!2404 = !DILocation(line: 1892, column: 15, scope: !2397, atomGroup: 9, atomRank: 1)
!2405 = !DILocation(line: 1893, column: 5, scope: !2397)
!2406 = !DILocation(line: 1894, column: 16, scope: !2281, atomGroup: 10, atomRank: 2)
!2407 = !DILocation(line: 1894, column: 8, scope: !2281)
!2408 = !DILocation(line: 1894, column: 11, scope: !2281, atomGroup: 10, atomRank: 1)
!2409 = !DILocation(line: 1895, column: 16, scope: !2281, atomGroup: 11, atomRank: 2)
!2410 = !DILocation(line: 1895, column: 8, scope: !2281)
!2411 = !DILocation(line: 1895, column: 11, scope: !2281, atomGroup: 11, atomRank: 1)
!2412 = !DILocation(line: 1896, column: 14, scope: !2281, atomGroup: 12, atomRank: 2)
!2413 = !DILocation(line: 1896, column: 8, scope: !2281)
!2414 = !DILocation(line: 1896, column: 10, scope: !2281, atomGroup: 12, atomRank: 1)
!2415 = !DILocation(line: 1897, column: 14, scope: !2281, atomGroup: 13, atomRank: 2)
!2416 = !DILocation(line: 1897, column: 8, scope: !2281)
!2417 = !DILocation(line: 1897, column: 10, scope: !2281, atomGroup: 13, atomRank: 1)
!2418 = !DILocation(line: 1898, column: 26, scope: !2281, atomGroup: 14, atomRank: 2)
!2419 = !DILocation(line: 1898, column: 8, scope: !2281)
!2420 = !DILocation(line: 1898, column: 11, scope: !2281, atomGroup: 14, atomRank: 1)
!2421 = !DILocation(line: 1899, column: 26, scope: !2281, atomGroup: 15, atomRank: 2)
!2422 = !DILocation(line: 1899, column: 8, scope: !2281)
!2423 = !DILocation(line: 1899, column: 11, scope: !2281, atomGroup: 15, atomRank: 1)
!2424 = !DILocation(line: 1900, column: 38, scope: !2281, atomGroup: 16, atomRank: 2)
!2425 = !DILocation(line: 1900, column: 8, scope: !2281)
!2426 = !DILocation(line: 1900, column: 11, scope: !2281, atomGroup: 16, atomRank: 1)
!2427 = !DILocation(line: 1901, column: 38, scope: !2281, atomGroup: 17, atomRank: 2)
!2428 = !DILocation(line: 1901, column: 8, scope: !2281)
!2429 = !DILocation(line: 1901, column: 11, scope: !2281, atomGroup: 17, atomRank: 1)
!2430 = !DILocation(line: 1902, column: 10, scope: !2281, atomGroup: 18, atomRank: 1)
!2431 = !DILocation(line: 1903, column: 8, scope: !2281)
!2432 = !DILocation(line: 1903, column: 10, scope: !2281, atomGroup: 19, atomRank: 1)
!2433 = !DILocation(line: 1904, column: 8, scope: !2281)
!2434 = !DILocation(line: 1904, column: 10, scope: !2281, atomGroup: 20, atomRank: 1)
!2435 = !DILocation(line: 1905, column: 8, scope: !2281)
!2436 = !DILocation(line: 1905, column: 10, scope: !2281, atomGroup: 21, atomRank: 1)
!2437 = !DILocation(line: 1906, column: 1, scope: !2281, atomGroup: 22, atomRank: 1)
!2438 = distinct !DISubprogram(name: "GfxPost_AddFrame16", scope: !17, file: !17, line: 1132, type: !513, scopeLine: 1132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2439, keyInstructions: true)
!2439 = !{!2440, !2441, !2442, !2443}
!2440 = !DILocalVariable(name: "fbp", arg: 1, scope: !2438, file: !17, line: 1132, type: !54)
!2441 = !DILocalVariable(name: "fbmsk", arg: 2, scope: !2438, file: !17, line: 1132, type: !54)
!2442 = !DILocalVariable(name: "lo", scope: !2438, file: !17, line: 1133, type: !54)
!2443 = !DILocalVariable(name: "pkt", scope: !2438, file: !17, line: 1134, type: !2444)
!2444 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 384, elements: !221)
!2445 = distinct !DIAssignID()
!2446 = !DILocation(line: 0, scope: !2438)
!2447 = !DILocation(line: 1133, column: 18, scope: !2438, atomGroup: 1, atomRank: 2)
!2448 = !DILocation(line: 1134, column: 5, scope: !2438)
!2449 = !DILocation(line: 1134, column: 19, scope: !2438, atomGroup: 2, atomRank: 1)
!2450 = distinct !DIAssignID()
!2451 = !DILocation(line: 1134, column: 19, scope: !2438)
!2452 = distinct !DIAssignID()
!2453 = distinct !DIAssignID()
!2454 = distinct !DIAssignID()
!2455 = distinct !DIAssignID()
!2456 = distinct !DIAssignID()
!2457 = distinct !DIAssignID()
!2458 = distinct !DIAssignID()
!2459 = distinct !DIAssignID()
!2460 = !DILocation(line: 1137, column: 19, scope: !2438)
!2461 = !DILocation(line: 1137, column: 25, scope: !2438)
!2462 = !DILocation(line: 1137, column: 36, scope: !2438)
!2463 = !DILocation(line: 1137, column: 22, scope: !2438)
!2464 = !DILocation(line: 1137, column: 44, scope: !2438, atomGroup: 2, atomRank: 3)
!2465 = !DILocation(line: 1137, column: 13, scope: !2438, atomGroup: 2, atomRank: 2)
!2466 = distinct !DIAssignID()
!2467 = distinct !DIAssignID()
!2468 = distinct !DIAssignID()
!2469 = !DILocation(line: 1140, column: 5, scope: !2438)
!2470 = !DILocation(line: 1141, column: 1, scope: !2438)
!2471 = !DILocation(line: 1141, column: 1, scope: !2438, atomGroup: 3, atomRank: 1)
!2472 = distinct !DISubprogram(name: "GfxPost_AddScreenFrame", scope: !17, file: !17, line: 1148, type: !189, scopeLine: 1148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2473, keyInstructions: true)
!2473 = !{!2474}
!2474 = !DILocalVariable(name: "pkt", scope: !2472, file: !17, line: 1149, type: !2475)
!2475 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxPostPkt40", file: !17, line: 1145, baseType: !2476)
!2476 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxPostPkt40", file: !17, line: 1143, size: 512, elements: !2477)
!2477 = !{!2478}
!2478 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !2476, file: !17, line: 1144, baseType: !2479, size: 512)
!2479 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 512, elements: !2480)
!2480 = !{!2481}
!2481 = !DISubrange(count: 16)
!2482 = distinct !DIAssignID()
!2483 = !DILocation(line: 0, scope: !2472)
!2484 = !DILocation(line: 1149, column: 5, scope: !2472)
!2485 = !DILocation(line: 1149, column: 25, scope: !2472, atomGroup: 1, atomRank: 1)
!2486 = distinct !DIAssignID()
!2487 = !DILocation(line: 1149, column: 25, scope: !2472)
!2488 = distinct !DIAssignID()
!2489 = distinct !DIAssignID()
!2490 = distinct !DIAssignID()
!2491 = distinct !DIAssignID()
!2492 = distinct !DIAssignID()
!2493 = distinct !DIAssignID()
!2494 = distinct !DIAssignID()
!2495 = !DILocation(line: 1152, column: 16, scope: !2472)
!2496 = !DILocation(line: 1152, column: 22, scope: !2472)
!2497 = !DILocation(line: 1152, column: 9, scope: !2472)
!2498 = !DILocation(line: 1152, column: 9, scope: !2472, atomGroup: 1, atomRank: 2)
!2499 = distinct !DIAssignID()
!2500 = distinct !DIAssignID()
!2501 = distinct !DIAssignID()
!2502 = distinct !DIAssignID()
!2503 = distinct !DIAssignID()
!2504 = distinct !DIAssignID()
!2505 = distinct !DIAssignID()
!2506 = distinct !DIAssignID()
!2507 = !DILocation(line: 1156, column: 5, scope: !2472)
!2508 = !DILocation(line: 1157, column: 1, scope: !2472)
!2509 = !DILocation(line: 1157, column: 1, scope: !2472, atomGroup: 2, atomRank: 1)
!2510 = distinct !DISubprogram(name: "ObjOutline_BuildClut", scope: !17, file: !17, line: 1160, type: !70, scopeLine: 1160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2511, keyInstructions: true)
!2511 = !{!2512, !2513, !2514, !2517}
!2512 = !DILocalVariable(name: "clut", arg: 1, scope: !2510, file: !17, line: 1160, type: !72)
!2513 = !DILocalVariable(name: "i", scope: !2510, file: !17, line: 1161, type: !54)
!2514 = !DILocalVariable(name: "k", scope: !2515, file: !17, line: 1164, type: !54)
!2515 = distinct !DILexicalBlock(scope: !2516, file: !17, line: 1163, column: 33)
!2516 = distinct !DILexicalBlock(scope: !2510, file: !17, line: 1163, column: 5)
!2517 = !DILocalVariable(name: "c", scope: !2518, file: !17, line: 1173, type: !22)
!2518 = distinct !DILexicalBlock(scope: !2519, file: !17, line: 1172, column: 16)
!2519 = distinct !DILexicalBlock(scope: !2515, file: !17, line: 1167, column: 13)
!2520 = !DILocation(line: 0, scope: !2510)
!2521 = !DILocation(line: 1163, column: 5, scope: !2510, atomGroup: 646, atomRank: 1)
!2522 = !DILocation(line: 0, scope: !2515)
!2523 = !DILocation(line: 1164, column: 44, scope: !2515)
!2524 = !DILocation(line: 1164, column: 23, scope: !2515)
!2525 = !DILocation(line: 1164, column: 31, scope: !2515)
!2526 = !DILocation(line: 1164, column: 66, scope: !2515)
!2527 = !DILocation(line: 1164, column: 50, scope: !2515, atomGroup: 4, atomRank: 2)
!2528 = !DILocation(line: 1166, column: 11, scope: !2515, atomGroup: 5, atomRank: 2)
!2529 = !DILocation(line: 1173, column: 20, scope: !2518, atomGroup: 11, atomRank: 2)
!2530 = !DILocation(line: 0, scope: !2518)
!2531 = !DILocation(line: 1175, column: 19, scope: !2532, atomGroup: 12, atomRank: 2)
!2532 = distinct !DILexicalBlock(scope: !2518, file: !17, line: 1175, column: 17)
!2533 = !DILocation(line: 1175, column: 19, scope: !2532, atomGroup: 12, atomRank: 1)
!2534 = !DILocation(line: 1178, column: 13, scope: !2518)
!2535 = !DILocation(line: 1178, column: 25, scope: !2518, atomGroup: 14, atomRank: 1)
!2536 = !DILocation(line: 1179, column: 13, scope: !2518)
!2537 = !DILocation(line: 1179, column: 25, scope: !2518, atomGroup: 15, atomRank: 1)
!2538 = !DILocation(line: 1180, column: 13, scope: !2518)
!2539 = !DILocation(line: 1180, column: 25, scope: !2518, atomGroup: 16, atomRank: 1)
!2540 = !DILocation(line: 1181, column: 13, scope: !2518)
!2541 = !DILocation(line: 1181, column: 25, scope: !2518, atomGroup: 17, atomRank: 1)
!2542 = !DILocation(line: 1163, column: 29, scope: !2516, atomGroup: 18, atomRank: 2)
!2543 = !DILocation(line: 1163, column: 19, scope: !2516, atomGroup: 2, atomRank: 1)
!2544 = !DILocation(line: 1163, column: 5, scope: !2510, atomGroup: 3, atomRank: 1)
!2545 = distinct !{!2545, !2546, !2547, !2548}
!2546 = !DILocation(line: 1163, column: 5, scope: !2510)
!2547 = !DILocation(line: 1183, column: 5, scope: !2510)
!2548 = !{!"llvm.loop.peeled.count", i32 1}
!2549 = !DILocation(line: 1168, column: 13, scope: !2550)
!2550 = distinct !DILexicalBlock(scope: !2519, file: !17, line: 1167, column: 24)
!2551 = !DILocation(line: 1168, column: 25, scope: !2550, atomGroup: 656, atomRank: 1)
!2552 = !DILocation(line: 1169, column: 13, scope: !2550)
!2553 = !DILocation(line: 1169, column: 25, scope: !2550, atomGroup: 657, atomRank: 1)
!2554 = !DILocation(line: 1170, column: 13, scope: !2550)
!2555 = !DILocation(line: 1170, column: 25, scope: !2550, atomGroup: 658, atomRank: 1)
!2556 = !DILocation(line: 1171, column: 13, scope: !2550)
!2557 = !DILocation(line: 1171, column: 25, scope: !2550, atomGroup: 659, atomRank: 1)
!2558 = !DILocation(line: 1184, column: 1, scope: !2510, atomGroup: 20, atomRank: 1)
!2559 = distinct !DISubprogram(name: "GfxPost_DrawDepthClutAt", scope: !17, file: !17, line: 1187, type: !2560, scopeLine: 1187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2562, keyInstructions: true)
!2560 = !DISubroutineType(types: !2561)
!2561 = !{null, !54, !54, !54, !32, !54, !54}
!2562 = !{!2563, !2564, !2565, !2566, !2567, !2568, !2569, !2570, !2571, !2572, !2573, !2574, !2575, !2576, !2577, !2578, !2579}
!2563 = !DILocalVariable(name: "half", arg: 1, scope: !2559, file: !17, line: 1187, type: !54)
!2564 = !DILocalVariable(name: "tbp", arg: 2, scope: !2559, file: !17, line: 1187, type: !54)
!2565 = !DILocalVariable(name: "cbp", arg: 3, scope: !2559, file: !17, line: 1187, type: !54)
!2566 = !DILocalVariable(name: "alpha", arg: 4, scope: !2559, file: !17, line: 1187, type: !32)
!2567 = !DILocalVariable(name: "dx", arg: 5, scope: !2559, file: !17, line: 1187, type: !54)
!2568 = !DILocalVariable(name: "dy", arg: 6, scope: !2559, file: !17, line: 1187, type: !54)
!2569 = !DILocalVariable(name: "q", scope: !2559, file: !17, line: 1188, type: !2250)
!2570 = !DILocalVariable(name: "p", scope: !2559, file: !17, line: 1189, type: !38)
!2571 = !DILocalVariable(name: "tag", scope: !2559, file: !17, line: 1190, type: !38)
!2572 = !DILocalVariable(name: "i", scope: !2559, file: !17, line: 1191, type: !54)
!2573 = !DILocalVariable(name: "u1", scope: !2559, file: !17, line: 1192, type: !54)
!2574 = !DILocalVariable(name: "step", scope: !2559, file: !17, line: 1193, type: !54)
!2575 = !DILocalVariable(name: "u", scope: !2559, file: !17, line: 1194, type: !54)
!2576 = !DILocalVariable(name: "x", scope: !2559, file: !17, line: 1195, type: !54)
!2577 = !DILocalVariable(name: "w", scope: !2559, file: !17, line: 1196, type: !54)
!2578 = !DILocalVariable(name: "h", scope: !2559, file: !17, line: 1197, type: !54)
!2579 = !DILocalVariable(name: "n", scope: !2559, file: !17, line: 1198, type: !54)
!2580 = !DILocation(line: 0, scope: !2281, inlinedAt: !2581)
!2581 = distinct !DILocation(line: 1245, column: 9, scope: !2582)
!2582 = distinct !DILexicalBlock(scope: !2583, file: !17, line: 1242, column: 29)
!2583 = distinct !DILexicalBlock(scope: !2559, file: !17, line: 1242, column: 5)
!2584 = !DILocation(line: 0, scope: !2559)
!2585 = !DILocation(line: 1200, column: 9, scope: !2559, atomGroup: 7, atomRank: 3)
!2586 = !DILocation(line: 1200, column: 9, scope: !2559, atomGroup: 7, atomRank: 2)
!2587 = !DILocation(line: 1201, column: 10, scope: !2559, atomGroup: 8, atomRank: 1)
!2588 = !DILocation(line: 1202, column: 5, scope: !2559)
!2589 = !DILocation(line: 1202, column: 10, scope: !2559, atomGroup: 9, atomRank: 1)
!2590 = !DILocation(line: 1203, column: 7, scope: !2559, atomGroup: 10, atomRank: 2)
!2591 = !DILocation(line: 1204, column: 10, scope: !2559, atomGroup: 11, atomRank: 1)
!2592 = !DILocation(line: 1205, column: 5, scope: !2559)
!2593 = !DILocation(line: 1205, column: 10, scope: !2559, atomGroup: 12, atomRank: 1)
!2594 = !DILocation(line: 1206, column: 7, scope: !2559, atomGroup: 13, atomRank: 2)
!2595 = !DILocation(line: 1207, column: 10, scope: !2559, atomGroup: 14, atomRank: 1)
!2596 = !DILocation(line: 1208, column: 5, scope: !2559)
!2597 = !DILocation(line: 1208, column: 10, scope: !2559, atomGroup: 15, atomRank: 1)
!2598 = !DILocation(line: 1209, column: 7, scope: !2559, atomGroup: 16, atomRank: 2)
!2599 = !DILocation(line: 1210, column: 10, scope: !2559, atomGroup: 17, atomRank: 1)
!2600 = !DILocation(line: 1211, column: 5, scope: !2559)
!2601 = !DILocation(line: 1211, column: 10, scope: !2559, atomGroup: 18, atomRank: 1)
!2602 = !DILocation(line: 1212, column: 7, scope: !2559, atomGroup: 19, atomRank: 2)
!2603 = !DILocation(line: 1213, column: 10, scope: !2559, atomGroup: 20, atomRank: 1)
!2604 = !DILocation(line: 1214, column: 5, scope: !2559)
!2605 = !DILocation(line: 1214, column: 10, scope: !2559, atomGroup: 21, atomRank: 1)
!2606 = !DILocation(line: 1215, column: 7, scope: !2559, atomGroup: 22, atomRank: 2)
!2607 = !DILocation(line: 1216, column: 10, scope: !2559, atomGroup: 23, atomRank: 1)
!2608 = !DILocation(line: 1217, column: 5, scope: !2559)
!2609 = !DILocation(line: 1217, column: 10, scope: !2559, atomGroup: 24, atomRank: 1)
!2610 = !DILocation(line: 1218, column: 7, scope: !2559, atomGroup: 25, atomRank: 2)
!2611 = !DILocation(line: 1219, column: 22, scope: !2559)
!2612 = !DILocation(line: 1219, column: 13, scope: !2559)
!2613 = !DILocation(line: 1219, column: 44, scope: !2559)
!2614 = !DILocation(line: 1219, column: 35, scope: !2559)
!2615 = !DILocation(line: 1219, column: 54, scope: !2559)
!2616 = !DILocation(line: 1219, column: 32, scope: !2559, atomGroup: 26, atomRank: 2)
!2617 = !DILocation(line: 1219, column: 10, scope: !2559, atomGroup: 26, atomRank: 1)
!2618 = !DILocation(line: 1220, column: 5, scope: !2559)
!2619 = !DILocation(line: 1220, column: 10, scope: !2559, atomGroup: 27, atomRank: 1)
!2620 = !DILocation(line: 1221, column: 7, scope: !2559, atomGroup: 28, atomRank: 2)
!2621 = !DILocation(line: 1222, column: 14, scope: !2622, atomGroup: 29, atomRank: 2)
!2622 = distinct !DILexicalBlock(scope: !2559, file: !17, line: 1222, column: 9)
!2623 = !DILocation(line: 1222, column: 14, scope: !2622, atomGroup: 29, atomRank: 1)
!2624 = !DILocation(line: 0, scope: !2622)
!2625 = !DILocation(line: 1231, column: 22, scope: !2559)
!2626 = !DILocation(line: 1231, column: 12, scope: !2559)
!2627 = !DILocation(line: 1231, column: 39, scope: !2559)
!2628 = !DILocation(line: 1231, column: 48, scope: !2559)
!2629 = !DILocation(line: 1231, column: 36, scope: !2559)
!2630 = !DILocation(line: 1231, column: 55, scope: !2559, atomGroup: 36, atomRank: 2)
!2631 = !DILocation(line: 1231, column: 10, scope: !2559, atomGroup: 36, atomRank: 1)
!2632 = !DILocation(line: 1232, column: 5, scope: !2559)
!2633 = !DILocation(line: 1232, column: 10, scope: !2559, atomGroup: 37, atomRank: 1)
!2634 = !DILocation(line: 1233, column: 7, scope: !2559, atomGroup: 38, atomRank: 2)
!2635 = !DILocation(line: 1234, column: 10, scope: !2559, atomGroup: 39, atomRank: 1)
!2636 = !DILocation(line: 1235, column: 5, scope: !2559)
!2637 = !DILocation(line: 1235, column: 10, scope: !2559, atomGroup: 40, atomRank: 1)
!2638 = !DILocation(line: 1236, column: 7, scope: !2559, atomGroup: 41, atomRank: 2)
!2639 = !DILocation(line: 1237, column: 10, scope: !2559, atomGroup: 42, atomRank: 1)
!2640 = !DILocation(line: 1238, column: 5, scope: !2559)
!2641 = !DILocation(line: 1238, column: 10, scope: !2559, atomGroup: 43, atomRank: 1)
!2642 = !DILocation(line: 1241, column: 7, scope: !2559, atomGroup: 46, atomRank: 2)
!2643 = !DILocation(line: 1242, column: 5, scope: !2559, atomGroup: 664, atomRank: 1)
!2644 = !DILocation(line: 1253, column: 11, scope: !2582, atomGroup: 58, atomRank: 2)
!2645 = !DILocation(line: 1244, column: 16, scope: !2582, atomGroup: 50, atomRank: 2)
!2646 = !DILocation(line: 1884, column: 13, scope: !2281, inlinedAt: !2581)
!2647 = !DILocation(line: 1884, column: 16, scope: !2281, inlinedAt: !2581, atomGroup: 1, atomRank: 2)
!2648 = !DILocation(line: 1886, column: 13, scope: !2281, inlinedAt: !2581)
!2649 = !DILocation(line: 1886, column: 16, scope: !2281, inlinedAt: !2581, atomGroup: 3, atomRank: 2)
!2650 = !DILocation(line: 1888, column: 14, scope: !2394, inlinedAt: !2581, atomGroup: 5, atomRank: 1)
!2651 = !DILocation(line: 1889, column: 27, scope: !2397, inlinedAt: !2581, atomGroup: 6, atomRank: 2)
!2652 = !DILocation(line: 1890, column: 27, scope: !2397, inlinedAt: !2581, atomGroup: 7, atomRank: 2)
!2653 = !DILocation(line: 1893, column: 5, scope: !2397, inlinedAt: !2581)
!2654 = !DILocation(line: 1898, column: 26, scope: !2281, inlinedAt: !2581, atomGroup: 14, atomRank: 2)
!2655 = !DILocation(line: 1900, column: 38, scope: !2281, inlinedAt: !2581, atomGroup: 16, atomRank: 2)
!2656 = !DILocation(line: 1246, column: 16, scope: !2582)
!2657 = !DILocation(line: 1246, column: 26, scope: !2582, atomGroup: 51, atomRank: 2)
!2658 = !DILocation(line: 1246, column: 14, scope: !2582, atomGroup: 51, atomRank: 1)
!2659 = !DILocation(line: 1247, column: 26, scope: !2582, atomGroup: 52, atomRank: 2)
!2660 = !DILocation(line: 1247, column: 9, scope: !2582)
!2661 = !DILocation(line: 1247, column: 14, scope: !2582, atomGroup: 52, atomRank: 1)
!2662 = !DILocation(line: 1248, column: 11, scope: !2582, atomGroup: 53, atomRank: 2)
!2663 = !DILocation(line: 1249, column: 16, scope: !2582)
!2664 = !DILocation(line: 1249, column: 26, scope: !2582, atomGroup: 54, atomRank: 2)
!2665 = !DILocation(line: 1249, column: 14, scope: !2582, atomGroup: 54, atomRank: 1)
!2666 = !DILocation(line: 1250, column: 26, scope: !2582, atomGroup: 55, atomRank: 2)
!2667 = !DILocation(line: 1250, column: 9, scope: !2582)
!2668 = !DILocation(line: 1250, column: 14, scope: !2582, atomGroup: 55, atomRank: 1)
!2669 = !DILocation(line: 1251, column: 11, scope: !2582, atomGroup: 56, atomRank: 2)
!2670 = !DILocation(line: 1242, column: 25, scope: !2583, atomGroup: 59, atomRank: 2)
!2671 = !DILocation(line: 1242, column: 19, scope: !2583, atomGroup: 48, atomRank: 1)
!2672 = !DILocation(line: 1242, column: 5, scope: !2559, atomGroup: 49, atomRank: 1)
!2673 = distinct !{!2673, !2674, !2675}
!2674 = !DILocation(line: 1242, column: 5, scope: !2559)
!2675 = !DILocation(line: 1254, column: 5, scope: !2559)
!2676 = !DILocation(line: 1239, column: 7, scope: !2559, atomGroup: 44, atomRank: 2)
!2677 = !DILocation(line: 1255, column: 12, scope: !2559, atomGroup: 61, atomRank: 1)
!2678 = !DILocation(line: 1256, column: 5, scope: !2559)
!2679 = !DILocation(line: 1256, column: 12, scope: !2559, atomGroup: 62, atomRank: 1)
!2680 = !DILocation(line: 1257, column: 19, scope: !2559)
!2681 = !DILocation(line: 1257, column: 5, scope: !2559)
!2682 = !DILocation(line: 1258, column: 1, scope: !2559, atomGroup: 63, atomRank: 1)
!2683 = distinct !DISubprogram(name: "GfxPost_DrawTex16Texa", scope: !17, file: !17, line: 1262, type: !2684, scopeLine: 1262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2686, keyInstructions: true)
!2684 = !DISubroutineType(types: !2685)
!2685 = !{null, !54, !32, !22}
!2686 = !{!2687, !2688, !2689, !2690, !2691, !2692, !2693, !2694, !2695, !2696, !2697, !2698, !2699, !2700, !2701}
!2687 = !DILocalVariable(name: "tbp", arg: 1, scope: !2683, file: !17, line: 1262, type: !54)
!2688 = !DILocalVariable(name: "alpha", arg: 2, scope: !2683, file: !17, line: 1262, type: !32)
!2689 = !DILocalVariable(name: "ta0", arg: 3, scope: !2683, file: !17, line: 1262, type: !22)
!2690 = !DILocalVariable(name: "q", scope: !2683, file: !17, line: 1263, type: !2250)
!2691 = !DILocalVariable(name: "p", scope: !2683, file: !17, line: 1264, type: !38)
!2692 = !DILocalVariable(name: "tag", scope: !2683, file: !17, line: 1265, type: !38)
!2693 = !DILocalVariable(name: "i", scope: !2683, file: !17, line: 1266, type: !54)
!2694 = !DILocalVariable(name: "u1", scope: !2683, file: !17, line: 1267, type: !54)
!2695 = !DILocalVariable(name: "step", scope: !2683, file: !17, line: 1268, type: !54)
!2696 = !DILocalVariable(name: "u", scope: !2683, file: !17, line: 1269, type: !54)
!2697 = !DILocalVariable(name: "x", scope: !2683, file: !17, line: 1270, type: !54)
!2698 = !DILocalVariable(name: "half", scope: !2683, file: !17, line: 1271, type: !54)
!2699 = !DILocalVariable(name: "w", scope: !2683, file: !17, line: 1272, type: !54)
!2700 = !DILocalVariable(name: "h", scope: !2683, file: !17, line: 1273, type: !54)
!2701 = !DILocalVariable(name: "n", scope: !2683, file: !17, line: 1274, type: !54)
!2702 = !DILocation(line: 0, scope: !2281, inlinedAt: !2703)
!2703 = distinct !DILocation(line: 1309, column: 9, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2705, file: !17, line: 1306, column: 29)
!2705 = distinct !DILexicalBlock(scope: !2683, file: !17, line: 1306, column: 5)
!2706 = !DILocation(line: 0, scope: !2683)
!2707 = !DILocation(line: 1276, column: 9, scope: !2683, atomGroup: 8, atomRank: 3)
!2708 = !DILocation(line: 1276, column: 9, scope: !2683, atomGroup: 8, atomRank: 2)
!2709 = !DILocation(line: 1277, column: 10, scope: !2683, atomGroup: 9, atomRank: 1)
!2710 = !DILocation(line: 1278, column: 5, scope: !2683)
!2711 = !DILocation(line: 1278, column: 10, scope: !2683, atomGroup: 10, atomRank: 1)
!2712 = !DILocation(line: 1279, column: 7, scope: !2683, atomGroup: 11, atomRank: 2)
!2713 = !DILocation(line: 1280, column: 10, scope: !2683, atomGroup: 12, atomRank: 1)
!2714 = !DILocation(line: 1281, column: 5, scope: !2683)
!2715 = !DILocation(line: 1281, column: 10, scope: !2683, atomGroup: 13, atomRank: 1)
!2716 = !DILocation(line: 1282, column: 7, scope: !2683, atomGroup: 14, atomRank: 2)
!2717 = !DILocation(line: 1283, column: 10, scope: !2683, atomGroup: 15, atomRank: 1)
!2718 = !DILocation(line: 1284, column: 5, scope: !2683)
!2719 = !DILocation(line: 1284, column: 10, scope: !2683, atomGroup: 16, atomRank: 1)
!2720 = !DILocation(line: 1285, column: 7, scope: !2683, atomGroup: 17, atomRank: 2)
!2721 = !DILocation(line: 1286, column: 10, scope: !2683, atomGroup: 18, atomRank: 1)
!2722 = !DILocation(line: 1287, column: 5, scope: !2683)
!2723 = !DILocation(line: 1287, column: 10, scope: !2683, atomGroup: 19, atomRank: 1)
!2724 = !DILocation(line: 1288, column: 7, scope: !2683, atomGroup: 20, atomRank: 2)
!2725 = !DILocation(line: 1289, column: 13, scope: !2683)
!2726 = !DILocation(line: 1289, column: 24, scope: !2683)
!2727 = !DILocation(line: 1289, column: 10, scope: !2683, atomGroup: 21, atomRank: 1)
!2728 = !DILocation(line: 1290, column: 5, scope: !2683)
!2729 = !DILocation(line: 1290, column: 10, scope: !2683, atomGroup: 22, atomRank: 1)
!2730 = !DILocation(line: 1291, column: 7, scope: !2683, atomGroup: 23, atomRank: 2)
!2731 = !DILocation(line: 1292, column: 10, scope: !2683, atomGroup: 24, atomRank: 1)
!2732 = !DILocation(line: 1293, column: 5, scope: !2683)
!2733 = !DILocation(line: 1293, column: 10, scope: !2683, atomGroup: 25, atomRank: 1)
!2734 = !DILocation(line: 1294, column: 7, scope: !2683, atomGroup: 26, atomRank: 2)
!2735 = !DILocation(line: 1295, column: 12, scope: !2683)
!2736 = !DILocation(line: 1295, column: 36, scope: !2683, atomGroup: 27, atomRank: 2)
!2737 = !DILocation(line: 1295, column: 10, scope: !2683, atomGroup: 27, atomRank: 1)
!2738 = !DILocation(line: 1296, column: 5, scope: !2683)
!2739 = !DILocation(line: 1296, column: 10, scope: !2683, atomGroup: 28, atomRank: 1)
!2740 = !DILocation(line: 1297, column: 7, scope: !2683, atomGroup: 29, atomRank: 2)
!2741 = !DILocation(line: 1298, column: 10, scope: !2683, atomGroup: 30, atomRank: 1)
!2742 = !DILocation(line: 1299, column: 5, scope: !2683)
!2743 = !DILocation(line: 1299, column: 10, scope: !2683, atomGroup: 31, atomRank: 1)
!2744 = !DILocation(line: 1300, column: 7, scope: !2683, atomGroup: 32, atomRank: 2)
!2745 = !DILocation(line: 1301, column: 10, scope: !2683, atomGroup: 33, atomRank: 1)
!2746 = !DILocation(line: 1302, column: 5, scope: !2683)
!2747 = !DILocation(line: 1302, column: 10, scope: !2683, atomGroup: 34, atomRank: 1)
!2748 = !DILocation(line: 1305, column: 7, scope: !2683, atomGroup: 37, atomRank: 2)
!2749 = !DILocation(line: 1306, column: 5, scope: !2683, atomGroup: 666, atomRank: 1)
!2750 = !DILocation(line: 1317, column: 11, scope: !2704, atomGroup: 49, atomRank: 2)
!2751 = !DILocation(line: 1308, column: 16, scope: !2704, atomGroup: 41, atomRank: 2)
!2752 = !DILocation(line: 1884, column: 13, scope: !2281, inlinedAt: !2703)
!2753 = !DILocation(line: 1884, column: 16, scope: !2281, inlinedAt: !2703, atomGroup: 1, atomRank: 2)
!2754 = !DILocation(line: 1886, column: 13, scope: !2281, inlinedAt: !2703)
!2755 = !DILocation(line: 1886, column: 16, scope: !2281, inlinedAt: !2703, atomGroup: 3, atomRank: 2)
!2756 = !DILocation(line: 1898, column: 26, scope: !2281, inlinedAt: !2703, atomGroup: 14, atomRank: 2)
!2757 = !DILocation(line: 1900, column: 38, scope: !2281, inlinedAt: !2703, atomGroup: 16, atomRank: 2)
!2758 = !DILocation(line: 1310, column: 26, scope: !2704, atomGroup: 42, atomRank: 2)
!2759 = !DILocation(line: 1310, column: 14, scope: !2704, atomGroup: 42, atomRank: 1)
!2760 = !DILocation(line: 1311, column: 26, scope: !2704, atomGroup: 43, atomRank: 2)
!2761 = !DILocation(line: 1311, column: 9, scope: !2704)
!2762 = !DILocation(line: 1311, column: 14, scope: !2704, atomGroup: 43, atomRank: 1)
!2763 = !DILocation(line: 1312, column: 11, scope: !2704, atomGroup: 44, atomRank: 2)
!2764 = !DILocation(line: 1313, column: 26, scope: !2704, atomGroup: 45, atomRank: 2)
!2765 = !DILocation(line: 1313, column: 14, scope: !2704, atomGroup: 45, atomRank: 1)
!2766 = !DILocation(line: 1314, column: 26, scope: !2704, atomGroup: 46, atomRank: 2)
!2767 = !DILocation(line: 1314, column: 9, scope: !2704)
!2768 = !DILocation(line: 1314, column: 14, scope: !2704, atomGroup: 46, atomRank: 1)
!2769 = !DILocation(line: 1315, column: 11, scope: !2704, atomGroup: 47, atomRank: 2)
!2770 = !DILocation(line: 1306, column: 25, scope: !2705, atomGroup: 50, atomRank: 2)
!2771 = !DILocation(line: 1306, column: 19, scope: !2705, atomGroup: 39, atomRank: 1)
!2772 = !DILocation(line: 1306, column: 5, scope: !2683, atomGroup: 40, atomRank: 1)
!2773 = distinct !{!2773, !2774, !2775}
!2774 = !DILocation(line: 1306, column: 5, scope: !2683)
!2775 = !DILocation(line: 1318, column: 5, scope: !2683)
!2776 = !DILocation(line: 1303, column: 7, scope: !2683, atomGroup: 35, atomRank: 2)
!2777 = !DILocation(line: 1319, column: 12, scope: !2683, atomGroup: 52, atomRank: 1)
!2778 = !DILocation(line: 1320, column: 5, scope: !2683)
!2779 = !DILocation(line: 1320, column: 12, scope: !2683, atomGroup: 53, atomRank: 1)
!2780 = !DILocation(line: 1321, column: 19, scope: !2683)
!2781 = !DILocation(line: 1321, column: 5, scope: !2683)
!2782 = !DILocation(line: 1322, column: 1, scope: !2683, atomGroup: 54, atomRank: 1)
!2783 = distinct !DISubprogram(name: "GfxPost_FillBlend", scope: !17, file: !17, line: 1325, type: !2784, scopeLine: 1325, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2786, keyInstructions: true)
!2784 = !DISubroutineType(types: !2785)
!2785 = !{null, !32, !32}
!2786 = !{!2787, !2788, !2789, !2790, !2791, !2792}
!2787 = !DILocalVariable(name: "alpha", arg: 1, scope: !2783, file: !17, line: 1325, type: !32)
!2788 = !DILocalVariable(name: "rgbaq", arg: 2, scope: !2783, file: !17, line: 1325, type: !32)
!2789 = !DILocalVariable(name: "p", scope: !2783, file: !17, line: 1326, type: !38)
!2790 = !DILocalVariable(name: "tag", scope: !2783, file: !17, line: 1327, type: !38)
!2791 = !DILocalVariable(name: "i", scope: !2783, file: !17, line: 1328, type: !54)
!2792 = !DILocalVariable(name: "x0", scope: !2783, file: !17, line: 1329, type: !54)
!2793 = !DILocation(line: 0, scope: !2783)
!2794 = !DILocation(line: 1331, column: 9, scope: !2783, atomGroup: 1, atomRank: 3)
!2795 = !DILocation(line: 1331, column: 9, scope: !2783, atomGroup: 1, atomRank: 2)
!2796 = !DILocation(line: 1332, column: 10, scope: !2783, atomGroup: 2, atomRank: 1)
!2797 = !DILocation(line: 1333, column: 5, scope: !2783)
!2798 = !DILocation(line: 1333, column: 10, scope: !2783, atomGroup: 3, atomRank: 1)
!2799 = !DILocation(line: 1334, column: 7, scope: !2783, atomGroup: 4, atomRank: 2)
!2800 = !DILocation(line: 1335, column: 10, scope: !2783, atomGroup: 5, atomRank: 1)
!2801 = !DILocation(line: 1336, column: 5, scope: !2783)
!2802 = !DILocation(line: 1336, column: 10, scope: !2783, atomGroup: 6, atomRank: 1)
!2803 = !DILocation(line: 1337, column: 7, scope: !2783, atomGroup: 7, atomRank: 2)
!2804 = !DILocation(line: 1338, column: 10, scope: !2783, atomGroup: 8, atomRank: 1)
!2805 = !DILocation(line: 1339, column: 5, scope: !2783)
!2806 = !DILocation(line: 1339, column: 10, scope: !2783, atomGroup: 9, atomRank: 1)
!2807 = !DILocation(line: 1340, column: 7, scope: !2783, atomGroup: 10, atomRank: 2)
!2808 = !DILocation(line: 1341, column: 10, scope: !2783, atomGroup: 11, atomRank: 1)
!2809 = !DILocation(line: 1342, column: 5, scope: !2783)
!2810 = !DILocation(line: 1342, column: 10, scope: !2783, atomGroup: 12, atomRank: 1)
!2811 = !DILocation(line: 1343, column: 7, scope: !2783, atomGroup: 13, atomRank: 2)
!2812 = !DILocation(line: 1344, column: 10, scope: !2783, atomGroup: 14, atomRank: 1)
!2813 = !DILocation(line: 1345, column: 5, scope: !2783)
!2814 = !DILocation(line: 1345, column: 10, scope: !2783, atomGroup: 15, atomRank: 1)
!2815 = !DILocation(line: 1346, column: 7, scope: !2783, atomGroup: 16, atomRank: 2)
!2816 = !DILocation(line: 1347, column: 10, scope: !2783, atomGroup: 17, atomRank: 1)
!2817 = !DILocation(line: 1348, column: 5, scope: !2783)
!2818 = !DILocation(line: 1348, column: 10, scope: !2783, atomGroup: 18, atomRank: 1)
!2819 = !DILocation(line: 1349, column: 7, scope: !2783, atomGroup: 19, atomRank: 2)
!2820 = !DILocation(line: 1350, column: 10, scope: !2783, atomGroup: 20, atomRank: 1)
!2821 = !DILocation(line: 1351, column: 5, scope: !2783)
!2822 = !DILocation(line: 1351, column: 10, scope: !2783, atomGroup: 21, atomRank: 1)
!2823 = !DILocation(line: 1354, column: 7, scope: !2783, atomGroup: 24, atomRank: 2)
!2824 = !DILocation(line: 1356, column: 5, scope: !2783, atomGroup: 668, atomRank: 1)
!2825 = !DILocation(line: 1357, column: 30, scope: !2826)
!2826 = distinct !DILexicalBlock(scope: !2827, file: !17, line: 1356, column: 30)
!2827 = distinct !DILexicalBlock(scope: !2783, file: !17, line: 1356, column: 5)
!2828 = !DILocation(line: 1357, column: 16, scope: !2826, atomGroup: 29, atomRank: 2)
!2829 = !DILocation(line: 1357, column: 14, scope: !2826, atomGroup: 29, atomRank: 1)
!2830 = !DILocation(line: 1358, column: 35, scope: !2826)
!2831 = !DILocation(line: 1358, column: 41, scope: !2826, atomGroup: 30, atomRank: 2)
!2832 = !DILocation(line: 1358, column: 9, scope: !2826)
!2833 = !DILocation(line: 1358, column: 14, scope: !2826, atomGroup: 30, atomRank: 1)
!2834 = !DILocation(line: 1359, column: 11, scope: !2826, atomGroup: 31, atomRank: 2)
!2835 = !DILocation(line: 1360, column: 12, scope: !2826, atomGroup: 32, atomRank: 2)
!2836 = !DILocation(line: 1357, column: 16, scope: !2826, atomGroup: 769, atomRank: 2)
!2837 = !DILocation(line: 1357, column: 14, scope: !2826, atomGroup: 769, atomRank: 1)
!2838 = !DILocation(line: 1358, column: 41, scope: !2826, atomGroup: 770, atomRank: 2)
!2839 = !DILocation(line: 1358, column: 14, scope: !2826, atomGroup: 770, atomRank: 1)
!2840 = !DILocation(line: 1359, column: 11, scope: !2826, atomGroup: 771, atomRank: 2)
!2841 = !DILocation(line: 1360, column: 12, scope: !2826, atomGroup: 772, atomRank: 2)
!2842 = !DILocation(line: 1356, column: 26, scope: !2827, atomGroup: 773, atomRank: 2)
!2843 = !DILocation(line: 1356, column: 19, scope: !2827, atomGroup: 774, atomRank: 1)
!2844 = !DILocation(line: 1356, column: 5, scope: !2783, atomGroup: 775, atomRank: 1)
!2845 = distinct !{!2845, !2846, !2847}
!2846 = !DILocation(line: 1356, column: 5, scope: !2783)
!2847 = !DILocation(line: 1361, column: 5, scope: !2783)
!2848 = !DILocation(line: 1352, column: 7, scope: !2783, atomGroup: 22, atomRank: 2)
!2849 = !DILocation(line: 1362, column: 12, scope: !2783, atomGroup: 35, atomRank: 1)
!2850 = !DILocation(line: 1363, column: 5, scope: !2783)
!2851 = !DILocation(line: 1363, column: 12, scope: !2783, atomGroup: 36, atomRank: 1)
!2852 = !DILocation(line: 1364, column: 19, scope: !2783)
!2853 = !DILocation(line: 1364, column: 5, scope: !2783)
!2854 = !DILocation(line: 1365, column: 1, scope: !2783, atomGroup: 37, atomRank: 1)
!2855 = distinct !DISubprogram(name: "GfxPost_ClearWork", scope: !17, file: !17, line: 1368, type: !513, scopeLine: 1368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2856, keyInstructions: true)
!2856 = !{!2857, !2858, !2859, !2860, !2861, !2862}
!2857 = !DILocalVariable(name: "fbp", arg: 1, scope: !2855, file: !17, line: 1368, type: !54)
!2858 = !DILocalVariable(name: "fbmsk", arg: 2, scope: !2855, file: !17, line: 1368, type: !54)
!2859 = !DILocalVariable(name: "p", scope: !2855, file: !17, line: 1369, type: !38)
!2860 = !DILocalVariable(name: "tag", scope: !2855, file: !17, line: 1370, type: !38)
!2861 = !DILocalVariable(name: "i", scope: !2855, file: !17, line: 1371, type: !54)
!2862 = !DILocalVariable(name: "x0", scope: !2855, file: !17, line: 1372, type: !54)
!2863 = !DILocation(line: 0, scope: !2855)
!2864 = !DILocation(line: 1374, column: 9, scope: !2855, atomGroup: 1, atomRank: 3)
!2865 = !DILocation(line: 1374, column: 9, scope: !2855, atomGroup: 1, atomRank: 2)
!2866 = !DILocation(line: 1375, column: 10, scope: !2855, atomGroup: 2, atomRank: 1)
!2867 = !DILocation(line: 1376, column: 5, scope: !2855)
!2868 = !DILocation(line: 1376, column: 10, scope: !2855, atomGroup: 3, atomRank: 1)
!2869 = !DILocation(line: 1377, column: 7, scope: !2855, atomGroup: 4, atomRank: 2)
!2870 = !DILocation(line: 1378, column: 16, scope: !2855, atomGroup: 5, atomRank: 3)
!2871 = !DILocation(line: 1378, column: 12, scope: !2855, atomGroup: 5, atomRank: 2)
!2872 = !DILocation(line: 1378, column: 10, scope: !2855, atomGroup: 5, atomRank: 1)
!2873 = !DILocation(line: 1379, column: 5, scope: !2855)
!2874 = !DILocation(line: 1379, column: 10, scope: !2855, atomGroup: 6, atomRank: 1)
!2875 = !DILocation(line: 1380, column: 7, scope: !2855, atomGroup: 7, atomRank: 2)
!2876 = !DILocation(line: 1381, column: 10, scope: !2855, atomGroup: 8, atomRank: 1)
!2877 = !DILocation(line: 1382, column: 5, scope: !2855)
!2878 = !DILocation(line: 1382, column: 10, scope: !2855, atomGroup: 9, atomRank: 1)
!2879 = !DILocation(line: 1383, column: 7, scope: !2855, atomGroup: 10, atomRank: 2)
!2880 = !DILocation(line: 1384, column: 10, scope: !2855, atomGroup: 11, atomRank: 1)
!2881 = !DILocation(line: 1385, column: 5, scope: !2855)
!2882 = !DILocation(line: 1385, column: 10, scope: !2855, atomGroup: 12, atomRank: 1)
!2883 = !DILocation(line: 1386, column: 7, scope: !2855, atomGroup: 13, atomRank: 2)
!2884 = !DILocation(line: 1387, column: 10, scope: !2855, atomGroup: 14, atomRank: 1)
!2885 = !DILocation(line: 1388, column: 5, scope: !2855)
!2886 = !DILocation(line: 1388, column: 10, scope: !2855, atomGroup: 15, atomRank: 1)
!2887 = !DILocation(line: 1389, column: 7, scope: !2855, atomGroup: 16, atomRank: 2)
!2888 = !DILocation(line: 1390, column: 10, scope: !2855, atomGroup: 17, atomRank: 1)
!2889 = !DILocation(line: 1391, column: 5, scope: !2855)
!2890 = !DILocation(line: 1391, column: 10, scope: !2855, atomGroup: 18, atomRank: 1)
!2891 = !DILocation(line: 1392, column: 7, scope: !2855, atomGroup: 19, atomRank: 2)
!2892 = !DILocation(line: 1393, column: 10, scope: !2855, atomGroup: 20, atomRank: 1)
!2893 = !DILocation(line: 1394, column: 5, scope: !2855)
!2894 = !DILocation(line: 1394, column: 10, scope: !2855, atomGroup: 21, atomRank: 1)
!2895 = !DILocation(line: 1395, column: 7, scope: !2855, atomGroup: 22, atomRank: 2)
!2896 = !DILocation(line: 1396, column: 10, scope: !2855, atomGroup: 23, atomRank: 1)
!2897 = !DILocation(line: 1397, column: 5, scope: !2855)
!2898 = !DILocation(line: 1397, column: 10, scope: !2855, atomGroup: 24, atomRank: 1)
!2899 = !DILocation(line: 1398, column: 7, scope: !2855, atomGroup: 25, atomRank: 2)
!2900 = !DILocation(line: 1399, column: 10, scope: !2855, atomGroup: 26, atomRank: 1)
!2901 = !DILocation(line: 1400, column: 5, scope: !2855)
!2902 = !DILocation(line: 1400, column: 10, scope: !2855, atomGroup: 27, atomRank: 1)
!2903 = !DILocation(line: 1403, column: 7, scope: !2855, atomGroup: 30, atomRank: 2)
!2904 = !DILocation(line: 1405, column: 5, scope: !2855, atomGroup: 670, atomRank: 1)
!2905 = !DILocation(line: 1406, column: 30, scope: !2906)
!2906 = distinct !DILexicalBlock(scope: !2907, file: !17, line: 1405, column: 30)
!2907 = distinct !DILexicalBlock(scope: !2855, file: !17, line: 1405, column: 5)
!2908 = !DILocation(line: 1406, column: 16, scope: !2906, atomGroup: 35, atomRank: 2)
!2909 = !DILocation(line: 1406, column: 14, scope: !2906, atomGroup: 35, atomRank: 1)
!2910 = !DILocation(line: 1407, column: 35, scope: !2906)
!2911 = !DILocation(line: 1407, column: 41, scope: !2906, atomGroup: 36, atomRank: 2)
!2912 = !DILocation(line: 1407, column: 9, scope: !2906)
!2913 = !DILocation(line: 1407, column: 14, scope: !2906, atomGroup: 36, atomRank: 1)
!2914 = !DILocation(line: 1408, column: 11, scope: !2906, atomGroup: 37, atomRank: 2)
!2915 = !DILocation(line: 1409, column: 12, scope: !2906, atomGroup: 38, atomRank: 2)
!2916 = !DILocation(line: 1406, column: 16, scope: !2906, atomGroup: 776, atomRank: 2)
!2917 = !DILocation(line: 1406, column: 14, scope: !2906, atomGroup: 776, atomRank: 1)
!2918 = !DILocation(line: 1407, column: 41, scope: !2906, atomGroup: 777, atomRank: 2)
!2919 = !DILocation(line: 1407, column: 14, scope: !2906, atomGroup: 777, atomRank: 1)
!2920 = !DILocation(line: 1408, column: 11, scope: !2906, atomGroup: 778, atomRank: 2)
!2921 = !DILocation(line: 1409, column: 12, scope: !2906, atomGroup: 779, atomRank: 2)
!2922 = !DILocation(line: 1405, column: 26, scope: !2907, atomGroup: 780, atomRank: 2)
!2923 = !DILocation(line: 1405, column: 19, scope: !2907, atomGroup: 781, atomRank: 1)
!2924 = !DILocation(line: 1405, column: 5, scope: !2855, atomGroup: 782, atomRank: 1)
!2925 = distinct !{!2925, !2926, !2927}
!2926 = !DILocation(line: 1405, column: 5, scope: !2855)
!2927 = !DILocation(line: 1410, column: 5, scope: !2855)
!2928 = !DILocation(line: 1401, column: 7, scope: !2855, atomGroup: 28, atomRank: 2)
!2929 = !DILocation(line: 1411, column: 12, scope: !2855, atomGroup: 41, atomRank: 1)
!2930 = !DILocation(line: 1412, column: 5, scope: !2855)
!2931 = !DILocation(line: 1412, column: 12, scope: !2855, atomGroup: 42, atomRank: 1)
!2932 = !DILocation(line: 1413, column: 10, scope: !2855, atomGroup: 43, atomRank: 1)
!2933 = !DILocation(line: 1414, column: 5, scope: !2855)
!2934 = !DILocation(line: 1414, column: 10, scope: !2855, atomGroup: 44, atomRank: 1)
!2935 = !DILocation(line: 1415, column: 7, scope: !2855, atomGroup: 45, atomRank: 2)
!2936 = !DILocation(line: 1416, column: 33, scope: !2855)
!2937 = !DILocation(line: 1416, column: 44, scope: !2855)
!2938 = !DILocation(line: 1416, column: 30, scope: !2855, atomGroup: 46, atomRank: 2)
!2939 = !DILocation(line: 1416, column: 10, scope: !2855, atomGroup: 46, atomRank: 1)
!2940 = !DILocation(line: 1417, column: 5, scope: !2855)
!2941 = !DILocation(line: 1417, column: 10, scope: !2855, atomGroup: 47, atomRank: 1)
!2942 = !DILocation(line: 1418, column: 7, scope: !2855, atomGroup: 48, atomRank: 2)
!2943 = !DILocation(line: 1419, column: 19, scope: !2855)
!2944 = !DILocation(line: 1419, column: 5, scope: !2855)
!2945 = !DILocation(line: 1420, column: 1, scope: !2855, atomGroup: 49, atomRank: 1)
!2946 = distinct !DISubprogram(name: "GfxPost_AddXyOffset", scope: !17, file: !17, line: 1423, type: !513, scopeLine: 1423, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2947, keyInstructions: true)
!2947 = !{!2948, !2949, !2950}
!2948 = !DILocalVariable(name: "x", arg: 1, scope: !2946, file: !17, line: 1423, type: !54)
!2949 = !DILocalVariable(name: "y", arg: 2, scope: !2946, file: !17, line: 1423, type: !54)
!2950 = !DILocalVariable(name: "pkt", scope: !2946, file: !17, line: 1424, type: !2444)
!2951 = distinct !DIAssignID()
!2952 = !DILocation(line: 0, scope: !2946)
!2953 = !DILocation(line: 1424, column: 5, scope: !2946)
!2954 = !DILocation(line: 1424, column: 19, scope: !2946, atomGroup: 1, atomRank: 1)
!2955 = distinct !DIAssignID()
!2956 = !DILocation(line: 1424, column: 19, scope: !2946)
!2957 = distinct !DIAssignID()
!2958 = distinct !DIAssignID()
!2959 = distinct !DIAssignID()
!2960 = distinct !DIAssignID()
!2961 = distinct !DIAssignID()
!2962 = distinct !DIAssignID()
!2963 = distinct !DIAssignID()
!2964 = distinct !DIAssignID()
!2965 = !DILocation(line: 1427, column: 18, scope: !2946)
!2966 = !DILocation(line: 1427, column: 23, scope: !2946)
!2967 = !DILocation(line: 1427, column: 30, scope: !2946)
!2968 = !DILocation(line: 1427, column: 20, scope: !2946)
!2969 = !DILocation(line: 1427, column: 38, scope: !2946, atomGroup: 1, atomRank: 3)
!2970 = !DILocation(line: 1427, column: 12, scope: !2946, atomGroup: 1, atomRank: 2)
!2971 = distinct !DIAssignID()
!2972 = distinct !DIAssignID()
!2973 = distinct !DIAssignID()
!2974 = !DILocation(line: 1430, column: 5, scope: !2946)
!2975 = !DILocation(line: 1431, column: 1, scope: !2946)
!2976 = !DILocation(line: 1431, column: 1, scope: !2946, atomGroup: 2, atomRank: 1)
!2977 = distinct !DISubprogram(name: "ObjOutline_Init", scope: !17, file: !17, line: 1434, type: !189, scopeLine: 1434, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2978 = !DILocation(line: 1435, column: 19, scope: !2977, atomGroup: 1, atomRank: 3)
!2979 = !DILocation(line: 1435, column: 19, scope: !2977, atomGroup: 1, atomRank: 2)
!2980 = !DILocation(line: 1435, column: 17, scope: !2977, atomGroup: 1, atomRank: 1)
!2981 = !DILocation(line: 1436, column: 5, scope: !2977)
!2982 = !DILocation(line: 1437, column: 25, scope: !2977)
!2983 = !DILocation(line: 1437, column: 38, scope: !2977)
!2984 = !DILocation(line: 1437, column: 24, scope: !2977)
!2985 = !DILocation(line: 1437, column: 5, scope: !2977)
!2986 = !DILocation(line: 1438, column: 26, scope: !2977)
!2987 = !DILocation(line: 1438, column: 43, scope: !2977)
!2988 = !DILocation(line: 0, scope: !2510, inlinedAt: !2989)
!2989 = distinct !DILocation(line: 1438, column: 5, scope: !2977)
!2990 = !DILocation(line: 1163, column: 5, scope: !2510, inlinedAt: !2989, atomGroup: 646, atomRank: 1)
!2991 = !DILocation(line: 0, scope: !2515, inlinedAt: !2989)
!2992 = !DILocation(line: 1164, column: 44, scope: !2515, inlinedAt: !2989)
!2993 = !DILocation(line: 1164, column: 23, scope: !2515, inlinedAt: !2989)
!2994 = !DILocation(line: 1164, column: 31, scope: !2515, inlinedAt: !2989)
!2995 = !DILocation(line: 1164, column: 66, scope: !2515, inlinedAt: !2989)
!2996 = !DILocation(line: 1164, column: 50, scope: !2515, inlinedAt: !2989, atomGroup: 4, atomRank: 2)
!2997 = !DILocation(line: 1166, column: 11, scope: !2515, inlinedAt: !2989, atomGroup: 5, atomRank: 2)
!2998 = !DILocation(line: 1173, column: 20, scope: !2518, inlinedAt: !2989, atomGroup: 11, atomRank: 2)
!2999 = !DILocation(line: 0, scope: !2518, inlinedAt: !2989)
!3000 = !DILocation(line: 1175, column: 19, scope: !2532, inlinedAt: !2989, atomGroup: 12, atomRank: 2)
!3001 = !DILocation(line: 1175, column: 19, scope: !2532, inlinedAt: !2989, atomGroup: 12, atomRank: 1)
!3002 = !DILocation(line: 1178, column: 13, scope: !2518, inlinedAt: !2989)
!3003 = !DILocation(line: 1178, column: 25, scope: !2518, inlinedAt: !2989, atomGroup: 14, atomRank: 1)
!3004 = !DILocation(line: 1179, column: 13, scope: !2518, inlinedAt: !2989)
!3005 = !DILocation(line: 1179, column: 25, scope: !2518, inlinedAt: !2989, atomGroup: 15, atomRank: 1)
!3006 = !DILocation(line: 1180, column: 13, scope: !2518, inlinedAt: !2989)
!3007 = !DILocation(line: 1180, column: 25, scope: !2518, inlinedAt: !2989, atomGroup: 16, atomRank: 1)
!3008 = !DILocation(line: 1181, column: 13, scope: !2518, inlinedAt: !2989)
!3009 = !DILocation(line: 1181, column: 25, scope: !2518, inlinedAt: !2989, atomGroup: 17, atomRank: 1)
!3010 = !DILocation(line: 1163, column: 29, scope: !2516, inlinedAt: !2989, atomGroup: 18, atomRank: 2)
!3011 = !DILocation(line: 1163, column: 19, scope: !2516, inlinedAt: !2989, atomGroup: 2, atomRank: 1)
!3012 = !DILocation(line: 1163, column: 5, scope: !2510, inlinedAt: !2989, atomGroup: 3, atomRank: 1)
!3013 = distinct !{!3013, !3014, !3015, !2548}
!3014 = !DILocation(line: 1163, column: 5, scope: !2510, inlinedAt: !2989)
!3015 = !DILocation(line: 1183, column: 5, scope: !2510, inlinedAt: !2989)
!3016 = !DILocation(line: 1168, column: 13, scope: !2550, inlinedAt: !2989)
!3017 = !DILocation(line: 1168, column: 25, scope: !2550, inlinedAt: !2989, atomGroup: 656, atomRank: 1)
!3018 = !DILocation(line: 1169, column: 13, scope: !2550, inlinedAt: !2989)
!3019 = !DILocation(line: 1169, column: 25, scope: !2550, inlinedAt: !2989, atomGroup: 657, atomRank: 1)
!3020 = !DILocation(line: 1170, column: 13, scope: !2550, inlinedAt: !2989)
!3021 = !DILocation(line: 1170, column: 25, scope: !2550, inlinedAt: !2989, atomGroup: 658, atomRank: 1)
!3022 = !DILocation(line: 1171, column: 13, scope: !2550, inlinedAt: !2989)
!3023 = !DILocation(line: 1171, column: 25, scope: !2550, inlinedAt: !2989, atomGroup: 659, atomRank: 1)
!3024 = !DILocation(line: 1439, column: 1, scope: !2977, atomGroup: 2, atomRank: 1)
!3025 = distinct !DISubprogram(name: "ObjOutline_Term", scope: !17, file: !17, line: 1442, type: !189, scopeLine: 1442, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3026 = !DILocation(line: 1443, column: 15, scope: !3025)
!3027 = !DILocation(line: 1443, column: 5, scope: !3025)
!3028 = !DILocation(line: 1444, column: 17, scope: !3025, atomGroup: 1, atomRank: 1)
!3029 = !DILocation(line: 1445, column: 1, scope: !3025, atomGroup: 2, atomRank: 1)
!3030 = distinct !DISubprogram(name: "ObjOutline_Draw", scope: !17, file: !17, line: 1454, type: !189, scopeLine: 1454, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3031 = distinct !DIAssignID()
!3032 = distinct !DIAssignID()
!3033 = distinct !DIAssignID()
!3034 = distinct !DIAssignID()
!3035 = distinct !DIAssignID()
!3036 = distinct !DIAssignID()
!3037 = !DILocation(line: 1456, column: 5, scope: !3030)
!3038 = !DILocation(line: 1458, column: 17, scope: !3030)
!3039 = !DILocation(line: 1458, column: 34, scope: !3030)
!3040 = !DILocation(line: 1458, column: 5, scope: !3030)
!3041 = !DILocation(line: 1459, column: 5, scope: !3030)
!3042 = !DILocation(line: 0, scope: !2855, inlinedAt: !3043)
!3043 = distinct !DILocation(line: 1460, column: 5, scope: !3030)
!3044 = !DILocation(line: 1374, column: 9, scope: !2855, inlinedAt: !3043, atomGroup: 1, atomRank: 3)
!3045 = !DILocation(line: 1374, column: 9, scope: !2855, inlinedAt: !3043, atomGroup: 1, atomRank: 2)
!3046 = !DILocation(line: 1375, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 2, atomRank: 1)
!3047 = !DILocation(line: 1376, column: 5, scope: !2855, inlinedAt: !3043)
!3048 = !DILocation(line: 1376, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 3, atomRank: 1)
!3049 = !DILocation(line: 1377, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 4, atomRank: 2)
!3050 = !DILocation(line: 1378, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 5, atomRank: 1)
!3051 = !DILocation(line: 1379, column: 5, scope: !2855, inlinedAt: !3043)
!3052 = !DILocation(line: 1379, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 6, atomRank: 1)
!3053 = !DILocation(line: 1380, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 7, atomRank: 2)
!3054 = !DILocation(line: 1381, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 8, atomRank: 1)
!3055 = !DILocation(line: 1382, column: 5, scope: !2855, inlinedAt: !3043)
!3056 = !DILocation(line: 1382, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 9, atomRank: 1)
!3057 = !DILocation(line: 1383, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 10, atomRank: 2)
!3058 = !DILocation(line: 1384, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 11, atomRank: 1)
!3059 = !DILocation(line: 1385, column: 5, scope: !2855, inlinedAt: !3043)
!3060 = !DILocation(line: 1385, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 12, atomRank: 1)
!3061 = !DILocation(line: 1386, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 13, atomRank: 2)
!3062 = !DILocation(line: 1387, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 14, atomRank: 1)
!3063 = !DILocation(line: 1388, column: 5, scope: !2855, inlinedAt: !3043)
!3064 = !DILocation(line: 1388, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 15, atomRank: 1)
!3065 = !DILocation(line: 1389, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 16, atomRank: 2)
!3066 = !DILocation(line: 1390, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 17, atomRank: 1)
!3067 = !DILocation(line: 1391, column: 5, scope: !2855, inlinedAt: !3043)
!3068 = !DILocation(line: 1391, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 18, atomRank: 1)
!3069 = !DILocation(line: 1392, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 19, atomRank: 2)
!3070 = !DILocation(line: 1393, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 20, atomRank: 1)
!3071 = !DILocation(line: 1394, column: 5, scope: !2855, inlinedAt: !3043)
!3072 = !DILocation(line: 1394, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 21, atomRank: 1)
!3073 = !DILocation(line: 1395, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 22, atomRank: 2)
!3074 = !DILocation(line: 1396, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 23, atomRank: 1)
!3075 = !DILocation(line: 1397, column: 5, scope: !2855, inlinedAt: !3043)
!3076 = !DILocation(line: 1397, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 24, atomRank: 1)
!3077 = !DILocation(line: 1398, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 25, atomRank: 2)
!3078 = !DILocation(line: 1399, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 26, atomRank: 1)
!3079 = !DILocation(line: 1400, column: 5, scope: !2855, inlinedAt: !3043)
!3080 = !DILocation(line: 1400, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 27, atomRank: 1)
!3081 = !DILocation(line: 1403, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 30, atomRank: 2)
!3082 = !DILocation(line: 1405, column: 5, scope: !2855, inlinedAt: !3043, atomGroup: 670, atomRank: 1)
!3083 = !DILocation(line: 1406, column: 30, scope: !2906, inlinedAt: !3043)
!3084 = !DILocation(line: 1406, column: 16, scope: !2906, inlinedAt: !3043, atomGroup: 35, atomRank: 2)
!3085 = !DILocation(line: 1406, column: 14, scope: !2906, inlinedAt: !3043, atomGroup: 35, atomRank: 1)
!3086 = !DILocation(line: 1407, column: 35, scope: !2906, inlinedAt: !3043)
!3087 = !DILocation(line: 1407, column: 41, scope: !2906, inlinedAt: !3043, atomGroup: 36, atomRank: 2)
!3088 = !DILocation(line: 1407, column: 9, scope: !2906, inlinedAt: !3043)
!3089 = !DILocation(line: 1407, column: 14, scope: !2906, inlinedAt: !3043, atomGroup: 36, atomRank: 1)
!3090 = !DILocation(line: 1408, column: 11, scope: !2906, inlinedAt: !3043, atomGroup: 37, atomRank: 2)
!3091 = !DILocation(line: 1409, column: 12, scope: !2906, inlinedAt: !3043, atomGroup: 38, atomRank: 2)
!3092 = !DILocation(line: 1406, column: 16, scope: !2906, inlinedAt: !3043, atomGroup: 783, atomRank: 2)
!3093 = !DILocation(line: 1406, column: 14, scope: !2906, inlinedAt: !3043, atomGroup: 783, atomRank: 1)
!3094 = !DILocation(line: 1407, column: 41, scope: !2906, inlinedAt: !3043, atomGroup: 784, atomRank: 2)
!3095 = !DILocation(line: 1407, column: 14, scope: !2906, inlinedAt: !3043, atomGroup: 784, atomRank: 1)
!3096 = !DILocation(line: 1408, column: 11, scope: !2906, inlinedAt: !3043, atomGroup: 785, atomRank: 2)
!3097 = !DILocation(line: 1409, column: 12, scope: !2906, inlinedAt: !3043, atomGroup: 786, atomRank: 2)
!3098 = !DILocation(line: 1405, column: 26, scope: !2907, inlinedAt: !3043, atomGroup: 787, atomRank: 2)
!3099 = !DILocation(line: 1405, column: 19, scope: !2907, inlinedAt: !3043, atomGroup: 788, atomRank: 1)
!3100 = !DILocation(line: 1405, column: 5, scope: !2855, inlinedAt: !3043, atomGroup: 789, atomRank: 1)
!3101 = distinct !{!3101, !3102, !3103}
!3102 = !DILocation(line: 1405, column: 5, scope: !2855, inlinedAt: !3043)
!3103 = !DILocation(line: 1410, column: 5, scope: !2855, inlinedAt: !3043)
!3104 = !DILocation(line: 1401, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 28, atomRank: 2)
!3105 = !DILocation(line: 1411, column: 12, scope: !2855, inlinedAt: !3043, atomGroup: 41, atomRank: 1)
!3106 = !DILocation(line: 1412, column: 5, scope: !2855, inlinedAt: !3043)
!3107 = !DILocation(line: 1412, column: 12, scope: !2855, inlinedAt: !3043, atomGroup: 42, atomRank: 1)
!3108 = !DILocation(line: 1413, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 43, atomRank: 1)
!3109 = !DILocation(line: 1414, column: 5, scope: !2855, inlinedAt: !3043)
!3110 = !DILocation(line: 1414, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 44, atomRank: 1)
!3111 = !DILocation(line: 1415, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 45, atomRank: 2)
!3112 = !DILocation(line: 1416, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 46, atomRank: 1)
!3113 = !DILocation(line: 1417, column: 5, scope: !2855, inlinedAt: !3043)
!3114 = !DILocation(line: 1417, column: 10, scope: !2855, inlinedAt: !3043, atomGroup: 47, atomRank: 1)
!3115 = !DILocation(line: 1418, column: 7, scope: !2855, inlinedAt: !3043, atomGroup: 48, atomRank: 2)
!3116 = !DILocation(line: 1419, column: 19, scope: !2855, inlinedAt: !3043)
!3117 = !DILocation(line: 1419, column: 5, scope: !2855, inlinedAt: !3043)
!3118 = !DILocation(line: 1461, column: 40, scope: !3030)
!3119 = !DILocation(line: 1461, column: 57, scope: !3030)
!3120 = !DILocation(line: 1461, column: 5, scope: !3030)
!3121 = !DILocation(line: 0, scope: !2438, inlinedAt: !3122)
!3122 = distinct !DILocation(line: 1462, column: 5, scope: !3030)
!3123 = !DILocation(line: 1134, column: 5, scope: !2438, inlinedAt: !3122)
!3124 = !DILocation(line: 1134, column: 19, scope: !2438, inlinedAt: !3122, atomGroup: 2, atomRank: 1)
!3125 = distinct !DIAssignID()
!3126 = !DILocation(line: 1134, column: 19, scope: !2438, inlinedAt: !3122)
!3127 = distinct !DIAssignID()
!3128 = distinct !DIAssignID()
!3129 = distinct !DIAssignID()
!3130 = distinct !DIAssignID()
!3131 = distinct !DIAssignID()
!3132 = distinct !DIAssignID()
!3133 = distinct !DIAssignID()
!3134 = distinct !DIAssignID()
!3135 = distinct !DIAssignID()
!3136 = distinct !DIAssignID()
!3137 = distinct !DIAssignID()
!3138 = !DILocation(line: 1140, column: 5, scope: !2438, inlinedAt: !3122)
!3139 = !DILocation(line: 1141, column: 1, scope: !2438, inlinedAt: !3122)
!3140 = !DILocation(line: 1463, column: 40, scope: !3030)
!3141 = !DILocation(line: 1463, column: 57, scope: !3030)
!3142 = !DILocation(line: 1463, column: 5, scope: !3030)
!3143 = !DILocation(line: 0, scope: !2438, inlinedAt: !3144)
!3144 = distinct !DILocation(line: 1464, column: 5, scope: !3030)
!3145 = !DILocation(line: 1134, column: 5, scope: !2438, inlinedAt: !3144)
!3146 = !DILocation(line: 1134, column: 19, scope: !2438, inlinedAt: !3144, atomGroup: 2, atomRank: 1)
!3147 = distinct !DIAssignID()
!3148 = !DILocation(line: 1134, column: 19, scope: !2438, inlinedAt: !3144)
!3149 = distinct !DIAssignID()
!3150 = distinct !DIAssignID()
!3151 = distinct !DIAssignID()
!3152 = distinct !DIAssignID()
!3153 = distinct !DIAssignID()
!3154 = distinct !DIAssignID()
!3155 = distinct !DIAssignID()
!3156 = distinct !DIAssignID()
!3157 = distinct !DIAssignID()
!3158 = distinct !DIAssignID()
!3159 = distinct !DIAssignID()
!3160 = !DILocation(line: 1140, column: 5, scope: !2438, inlinedAt: !3144)
!3161 = !DILocation(line: 1141, column: 1, scope: !2438, inlinedAt: !3144)
!3162 = !DILocation(line: 1465, column: 40, scope: !3030)
!3163 = !DILocation(line: 1465, column: 57, scope: !3030)
!3164 = !DILocation(line: 1465, column: 5, scope: !3030)
!3165 = !DILocation(line: 0, scope: !2472, inlinedAt: !3166)
!3166 = distinct !DILocation(line: 1466, column: 5, scope: !3030)
!3167 = !DILocation(line: 1149, column: 5, scope: !2472, inlinedAt: !3166)
!3168 = !DILocation(line: 1149, column: 25, scope: !2472, inlinedAt: !3166, atomGroup: 1, atomRank: 1)
!3169 = distinct !DIAssignID()
!3170 = !DILocation(line: 1149, column: 25, scope: !2472, inlinedAt: !3166)
!3171 = distinct !DIAssignID()
!3172 = distinct !DIAssignID()
!3173 = distinct !DIAssignID()
!3174 = distinct !DIAssignID()
!3175 = distinct !DIAssignID()
!3176 = distinct !DIAssignID()
!3177 = distinct !DIAssignID()
!3178 = !DILocation(line: 1152, column: 16, scope: !2472, inlinedAt: !3166)
!3179 = !DILocation(line: 1152, column: 22, scope: !2472, inlinedAt: !3166)
!3180 = !DILocation(line: 1152, column: 9, scope: !2472, inlinedAt: !3166)
!3181 = !DILocation(line: 1152, column: 9, scope: !2472, inlinedAt: !3166, atomGroup: 1, atomRank: 2)
!3182 = distinct !DIAssignID()
!3183 = distinct !DIAssignID()
!3184 = distinct !DIAssignID()
!3185 = distinct !DIAssignID()
!3186 = distinct !DIAssignID()
!3187 = distinct !DIAssignID()
!3188 = distinct !DIAssignID()
!3189 = distinct !DIAssignID()
!3190 = !DILocation(line: 1156, column: 5, scope: !2472, inlinedAt: !3166)
!3191 = !DILocation(line: 1157, column: 1, scope: !2472, inlinedAt: !3166)
!3192 = !DILocation(line: 1467, column: 5, scope: !3030)
!3193 = !DILocation(line: 1468, column: 5, scope: !3030)
!3194 = !DILocation(line: 1469, column: 24, scope: !3030)
!3195 = !DILocation(line: 1469, column: 30, scope: !3030)
!3196 = !DILocation(line: 1469, column: 18, scope: !3030)
!3197 = !DILocation(line: 1469, column: 5, scope: !3030)
!3198 = !DILocation(line: 1470, column: 5, scope: !3030)
!3199 = !DILocation(line: 0, scope: !2946, inlinedAt: !3200)
!3200 = distinct !DILocation(line: 1471, column: 5, scope: !3030)
!3201 = !DILocation(line: 1424, column: 5, scope: !2946, inlinedAt: !3200)
!3202 = !DILocation(line: 1424, column: 19, scope: !2946, inlinedAt: !3200, atomGroup: 1, atomRank: 1)
!3203 = distinct !DIAssignID()
!3204 = !DILocation(line: 1424, column: 19, scope: !2946, inlinedAt: !3200)
!3205 = distinct !DIAssignID()
!3206 = distinct !DIAssignID()
!3207 = distinct !DIAssignID()
!3208 = distinct !DIAssignID()
!3209 = distinct !DIAssignID()
!3210 = distinct !DIAssignID()
!3211 = distinct !DIAssignID()
!3212 = distinct !DIAssignID()
!3213 = distinct !DIAssignID()
!3214 = distinct !DIAssignID()
!3215 = distinct !DIAssignID()
!3216 = !DILocation(line: 1430, column: 5, scope: !2946, inlinedAt: !3200)
!3217 = !DILocation(line: 1431, column: 1, scope: !2946, inlinedAt: !3200)
!3218 = !DILocation(line: 1472, column: 5, scope: !3030)
!3219 = !DILocation(line: 0, scope: !2946, inlinedAt: !3220)
!3220 = distinct !DILocation(line: 1473, column: 5, scope: !3030)
!3221 = !DILocation(line: 1424, column: 5, scope: !2946, inlinedAt: !3220)
!3222 = !DILocation(line: 1424, column: 19, scope: !2946, inlinedAt: !3220, atomGroup: 1, atomRank: 1)
!3223 = distinct !DIAssignID()
!3224 = !DILocation(line: 1424, column: 19, scope: !2946, inlinedAt: !3220)
!3225 = distinct !DIAssignID()
!3226 = distinct !DIAssignID()
!3227 = distinct !DIAssignID()
!3228 = distinct !DIAssignID()
!3229 = distinct !DIAssignID()
!3230 = distinct !DIAssignID()
!3231 = distinct !DIAssignID()
!3232 = distinct !DIAssignID()
!3233 = distinct !DIAssignID()
!3234 = distinct !DIAssignID()
!3235 = distinct !DIAssignID()
!3236 = !DILocation(line: 1430, column: 5, scope: !2946, inlinedAt: !3220)
!3237 = !DILocation(line: 1431, column: 1, scope: !2946, inlinedAt: !3220)
!3238 = !DILocation(line: 1474, column: 5, scope: !3030)
!3239 = !DILocation(line: 0, scope: !2946, inlinedAt: !3240)
!3240 = distinct !DILocation(line: 1475, column: 5, scope: !3030)
!3241 = !DILocation(line: 1424, column: 5, scope: !2946, inlinedAt: !3240)
!3242 = !DILocation(line: 1424, column: 19, scope: !2946, inlinedAt: !3240, atomGroup: 1, atomRank: 1)
!3243 = distinct !DIAssignID()
!3244 = !DILocation(line: 1424, column: 19, scope: !2946, inlinedAt: !3240)
!3245 = distinct !DIAssignID()
!3246 = distinct !DIAssignID()
!3247 = distinct !DIAssignID()
!3248 = distinct !DIAssignID()
!3249 = distinct !DIAssignID()
!3250 = distinct !DIAssignID()
!3251 = distinct !DIAssignID()
!3252 = distinct !DIAssignID()
!3253 = distinct !DIAssignID()
!3254 = distinct !DIAssignID()
!3255 = distinct !DIAssignID()
!3256 = !DILocation(line: 1430, column: 5, scope: !2946, inlinedAt: !3240)
!3257 = !DILocation(line: 1431, column: 1, scope: !2946, inlinedAt: !3240)
!3258 = !DILocation(line: 1476, column: 5, scope: !3030)
!3259 = !DILocation(line: 1477, column: 24, scope: !3030)
!3260 = !DILocation(line: 1477, column: 30, scope: !3030)
!3261 = !DILocation(line: 1477, column: 18, scope: !3030)
!3262 = !DILocation(line: 1477, column: 5, scope: !3030)
!3263 = !DILocation(line: 0, scope: !2783, inlinedAt: !3264)
!3264 = distinct !DILocation(line: 1478, column: 5, scope: !3030)
!3265 = !DILocation(line: 1331, column: 9, scope: !2783, inlinedAt: !3264, atomGroup: 1, atomRank: 3)
!3266 = !DILocation(line: 1331, column: 9, scope: !2783, inlinedAt: !3264, atomGroup: 1, atomRank: 2)
!3267 = !DILocation(line: 1332, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 2, atomRank: 1)
!3268 = !DILocation(line: 1333, column: 5, scope: !2783, inlinedAt: !3264)
!3269 = !DILocation(line: 1333, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 3, atomRank: 1)
!3270 = !DILocation(line: 1334, column: 7, scope: !2783, inlinedAt: !3264, atomGroup: 4, atomRank: 2)
!3271 = !DILocation(line: 1335, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 5, atomRank: 1)
!3272 = !DILocation(line: 1336, column: 5, scope: !2783, inlinedAt: !3264)
!3273 = !DILocation(line: 1336, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 6, atomRank: 1)
!3274 = !DILocation(line: 1337, column: 7, scope: !2783, inlinedAt: !3264, atomGroup: 7, atomRank: 2)
!3275 = !DILocation(line: 1338, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 8, atomRank: 1)
!3276 = !DILocation(line: 1339, column: 5, scope: !2783, inlinedAt: !3264)
!3277 = !DILocation(line: 1339, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 9, atomRank: 1)
!3278 = !DILocation(line: 1340, column: 7, scope: !2783, inlinedAt: !3264, atomGroup: 10, atomRank: 2)
!3279 = !DILocation(line: 1341, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 11, atomRank: 1)
!3280 = !DILocation(line: 1342, column: 5, scope: !2783, inlinedAt: !3264)
!3281 = !DILocation(line: 1342, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 12, atomRank: 1)
!3282 = !DILocation(line: 1343, column: 7, scope: !2783, inlinedAt: !3264, atomGroup: 13, atomRank: 2)
!3283 = !DILocation(line: 1344, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 14, atomRank: 1)
!3284 = !DILocation(line: 1345, column: 5, scope: !2783, inlinedAt: !3264)
!3285 = !DILocation(line: 1345, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 15, atomRank: 1)
!3286 = !DILocation(line: 1346, column: 7, scope: !2783, inlinedAt: !3264, atomGroup: 16, atomRank: 2)
!3287 = !DILocation(line: 1347, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 17, atomRank: 1)
!3288 = !DILocation(line: 1348, column: 5, scope: !2783, inlinedAt: !3264)
!3289 = !DILocation(line: 1348, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 18, atomRank: 1)
!3290 = !DILocation(line: 1349, column: 7, scope: !2783, inlinedAt: !3264, atomGroup: 19, atomRank: 2)
!3291 = !DILocation(line: 1350, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 20, atomRank: 1)
!3292 = !DILocation(line: 1351, column: 5, scope: !2783, inlinedAt: !3264)
!3293 = !DILocation(line: 1351, column: 10, scope: !2783, inlinedAt: !3264, atomGroup: 21, atomRank: 1)
!3294 = !DILocation(line: 1354, column: 7, scope: !2783, inlinedAt: !3264, atomGroup: 24, atomRank: 2)
!3295 = !DILocation(line: 1356, column: 5, scope: !2783, inlinedAt: !3264, atomGroup: 668, atomRank: 1)
!3296 = !DILocation(line: 1357, column: 30, scope: !2826, inlinedAt: !3264)
!3297 = !DILocation(line: 1357, column: 16, scope: !2826, inlinedAt: !3264, atomGroup: 29, atomRank: 2)
!3298 = !DILocation(line: 1357, column: 14, scope: !2826, inlinedAt: !3264, atomGroup: 29, atomRank: 1)
!3299 = !DILocation(line: 1358, column: 35, scope: !2826, inlinedAt: !3264)
!3300 = !DILocation(line: 1358, column: 41, scope: !2826, inlinedAt: !3264, atomGroup: 30, atomRank: 2)
!3301 = !DILocation(line: 1358, column: 9, scope: !2826, inlinedAt: !3264)
!3302 = !DILocation(line: 1358, column: 14, scope: !2826, inlinedAt: !3264, atomGroup: 30, atomRank: 1)
!3303 = !DILocation(line: 1359, column: 11, scope: !2826, inlinedAt: !3264, atomGroup: 31, atomRank: 2)
!3304 = !DILocation(line: 1360, column: 12, scope: !2826, inlinedAt: !3264, atomGroup: 32, atomRank: 2)
!3305 = !DILocation(line: 1357, column: 16, scope: !2826, inlinedAt: !3264, atomGroup: 790, atomRank: 2)
!3306 = !DILocation(line: 1357, column: 14, scope: !2826, inlinedAt: !3264, atomGroup: 790, atomRank: 1)
!3307 = !DILocation(line: 1358, column: 41, scope: !2826, inlinedAt: !3264, atomGroup: 791, atomRank: 2)
!3308 = !DILocation(line: 1358, column: 14, scope: !2826, inlinedAt: !3264, atomGroup: 791, atomRank: 1)
!3309 = !DILocation(line: 1359, column: 11, scope: !2826, inlinedAt: !3264, atomGroup: 792, atomRank: 2)
!3310 = !DILocation(line: 1360, column: 12, scope: !2826, inlinedAt: !3264, atomGroup: 793, atomRank: 2)
!3311 = !DILocation(line: 1356, column: 26, scope: !2827, inlinedAt: !3264, atomGroup: 794, atomRank: 2)
!3312 = !DILocation(line: 1356, column: 19, scope: !2827, inlinedAt: !3264, atomGroup: 795, atomRank: 1)
!3313 = !DILocation(line: 1356, column: 5, scope: !2783, inlinedAt: !3264, atomGroup: 796, atomRank: 1)
!3314 = distinct !{!3314, !3315, !3316}
!3315 = !DILocation(line: 1356, column: 5, scope: !2783, inlinedAt: !3264)
!3316 = !DILocation(line: 1361, column: 5, scope: !2783, inlinedAt: !3264)
!3317 = !DILocation(line: 1352, column: 7, scope: !2783, inlinedAt: !3264, atomGroup: 22, atomRank: 2)
!3318 = !DILocation(line: 1362, column: 12, scope: !2783, inlinedAt: !3264, atomGroup: 35, atomRank: 1)
!3319 = !DILocation(line: 1363, column: 5, scope: !2783, inlinedAt: !3264)
!3320 = !DILocation(line: 1363, column: 12, scope: !2783, inlinedAt: !3264, atomGroup: 36, atomRank: 1)
!3321 = !DILocation(line: 1364, column: 19, scope: !2783, inlinedAt: !3264)
!3322 = !DILocation(line: 1364, column: 5, scope: !2783, inlinedAt: !3264)
!3323 = !DILocation(line: 1479, column: 1, scope: !3030, atomGroup: 1, atomRank: 1)
!3324 = !DISubprogram(name: "Port_GsMarker", scope: !17, file: !17, line: 1450, type: !52, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3325 = !DISubprogram(name: "Gfx_ClearScreen", scope: !510, file: !510, line: 120, type: !3326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3326 = !DISubroutineType(types: !3327)
!3327 = !{null, !54, !36}
!3328 = !DISubprogram(name: "Dma_AddColClamp", scope: !512, file: !512, line: 152, type: !3329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3329 = !DISubroutineType(types: !3330)
!3330 = !{null, !32}
!3331 = distinct !DISubprogram(name: "StgGlare_BuildClut", scope: !17, file: !17, line: 1482, type: !70, scopeLine: 1482, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3332, keyInstructions: true)
!3332 = !{!3333, !3334, !3335}
!3333 = !DILocalVariable(name: "clut", arg: 1, scope: !3331, file: !17, line: 1482, type: !72)
!3334 = !DILocalVariable(name: "i", scope: !3331, file: !17, line: 1483, type: !54)
!3335 = !DILocalVariable(name: "k", scope: !3336, file: !17, line: 1486, type: !54)
!3336 = distinct !DILexicalBlock(scope: !3337, file: !17, line: 1485, column: 33)
!3337 = distinct !DILexicalBlock(scope: !3331, file: !17, line: 1485, column: 5)
!3338 = !DILocation(line: 0, scope: !3331)
!3339 = !DILocation(line: 1485, column: 5, scope: !3331, atomGroup: 672, atomRank: 1)
!3340 = !DILocation(line: 0, scope: !3336)
!3341 = !DILocation(line: 1486, column: 44, scope: !3336)
!3342 = !DILocation(line: 1486, column: 23, scope: !3336)
!3343 = !DILocation(line: 1486, column: 31, scope: !3336)
!3344 = !DILocation(line: 1486, column: 66, scope: !3336)
!3345 = !DILocation(line: 1486, column: 50, scope: !3336)
!3346 = !DILocation(line: 1486, column: 73, scope: !3336, atomGroup: 4, atomRank: 2)
!3347 = !DILocation(line: 1494, column: 13, scope: !3348)
!3348 = distinct !DILexicalBlock(scope: !3349, file: !17, line: 1493, column: 16)
!3349 = distinct !DILexicalBlock(scope: !3336, file: !17, line: 1488, column: 13)
!3350 = !DILocation(line: 1494, column: 25, scope: !3348, atomGroup: 10, atomRank: 1)
!3351 = !DILocation(line: 1495, column: 13, scope: !3348)
!3352 = !DILocation(line: 1495, column: 25, scope: !3348, atomGroup: 11, atomRank: 1)
!3353 = !DILocation(line: 1496, column: 13, scope: !3348)
!3354 = !DILocation(line: 1496, column: 25, scope: !3348, atomGroup: 12, atomRank: 1)
!3355 = !DILocation(line: 1497, column: 37, scope: !3348, atomGroup: 13, atomRank: 3)
!3356 = !DILocation(line: 1497, column: 27, scope: !3348, atomGroup: 13, atomRank: 2)
!3357 = !DILocation(line: 1497, column: 13, scope: !3348)
!3358 = !DILocation(line: 1497, column: 25, scope: !3348, atomGroup: 13, atomRank: 1)
!3359 = !DILocation(line: 1485, column: 29, scope: !3337, atomGroup: 14, atomRank: 2)
!3360 = !DILocation(line: 1485, column: 19, scope: !3337, atomGroup: 2, atomRank: 1)
!3361 = !DILocation(line: 1485, column: 5, scope: !3331, atomGroup: 3, atomRank: 1)
!3362 = distinct !{!3362, !3363, !3364, !2548}
!3363 = !DILocation(line: 1485, column: 5, scope: !3331)
!3364 = !DILocation(line: 1499, column: 5, scope: !3331)
!3365 = !DILocation(line: 1489, column: 13, scope: !3366)
!3366 = distinct !DILexicalBlock(scope: !3349, file: !17, line: 1488, column: 24)
!3367 = !DILocation(line: 1489, column: 25, scope: !3366, atomGroup: 679, atomRank: 1)
!3368 = !DILocation(line: 1490, column: 13, scope: !3366)
!3369 = !DILocation(line: 1490, column: 25, scope: !3366, atomGroup: 680, atomRank: 1)
!3370 = !DILocation(line: 1491, column: 13, scope: !3366)
!3371 = !DILocation(line: 1491, column: 25, scope: !3366, atomGroup: 681, atomRank: 1)
!3372 = !DILocation(line: 1492, column: 13, scope: !3366)
!3373 = !DILocation(line: 1492, column: 25, scope: !3366, atomGroup: 682, atomRank: 1)
!3374 = !DILocation(line: 1500, column: 1, scope: !3331, atomGroup: 16, atomRank: 1)
!3375 = distinct !DISubprogram(name: "StgGlare_Nop", scope: !17, file: !17, line: 1503, type: !189, scopeLine: 1503, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3376 = !DILocation(line: 1504, column: 1, scope: !3375, atomGroup: 1, atomRank: 1)
!3377 = distinct !DISubprogram(name: "StgGlare_Update", scope: !17, file: !17, line: 1507, type: !189, scopeLine: 1507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3378, keyInstructions: true)
!3378 = !{!3379, !3380, !3381, !3382, !3386}
!3379 = !DILocalVariable(name: "m", scope: !3377, file: !17, line: 1508, type: !202)
!3380 = !DILocalVariable(name: "light", scope: !3377, file: !17, line: 1509, type: !6)
!3381 = !DILocalVariable(name: "scr", scope: !3377, file: !17, line: 1510, type: !1178)
!3382 = !DILocalVariable(name: "pt", scope: !3377, file: !17, line: 1511, type: !3383)
!3383 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 96, elements: !3384)
!3384 = !{!3385}
!3385 = !DISubrange(count: 3)
!3386 = !DILocalVariable(name: "view", scope: !3377, file: !17, line: 1512, type: !3387)
!3387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1283, size: 32)
!3388 = distinct !DIAssignID()
!3389 = !DILocation(line: 0, scope: !3377)
!3390 = distinct !DIAssignID()
!3391 = distinct !DIAssignID()
!3392 = !DILocation(line: 1508, column: 5, scope: !3377)
!3393 = !DILocation(line: 1509, column: 5, scope: !3377)
!3394 = !DILocation(line: 1510, column: 5, scope: !3377)
!3395 = !DILocation(line: 1512, column: 34, scope: !3377, atomGroup: 1, atomRank: 2)
!3396 = !DILocation(line: 1514, column: 19, scope: !3397)
!3397 = distinct !DILexicalBlock(scope: !3377, file: !17, line: 1514, column: 9)
!3398 = !DILocation(line: 1514, column: 27, scope: !3397, atomGroup: 2, atomRank: 2)
!3399 = !DILocation(line: 1514, column: 27, scope: !3397, atomGroup: 2, atomRank: 1)
!3400 = !DILocation(line: 1515, column: 23, scope: !3401)
!3401 = distinct !DILexicalBlock(scope: !3402, file: !17, line: 1515, column: 13)
!3402 = distinct !DILexicalBlock(scope: !3397, file: !17, line: 1514, column: 33)
!3403 = !DILocation(line: 1515, column: 29, scope: !3401, atomGroup: 3, atomRank: 2)
!3404 = !DILocation(line: 1515, column: 29, scope: !3401, atomGroup: 3, atomRank: 1)
!3405 = !DILocation(line: 1516, column: 13, scope: !3406)
!3406 = distinct !DILexicalBlock(scope: !3401, file: !17, line: 1515, column: 35)
!3407 = !DILocation(line: 1517, column: 13, scope: !3406)
!3408 = !DILocation(line: 1518, column: 13, scope: !3406)
!3409 = !DILocation(line: 1519, column: 21, scope: !3406)
!3410 = !DILocation(line: 1519, column: 28, scope: !3406, atomGroup: 4, atomRank: 3)
!3411 = !DILocation(line: 1519, column: 21, scope: !3406, atomGroup: 4, atomRank: 2)
!3412 = !DILocation(line: 1520, column: 21, scope: !3406)
!3413 = !DILocation(line: 1520, column: 28, scope: !3406, atomGroup: 5, atomRank: 3)
!3414 = !DILocation(line: 1520, column: 21, scope: !3406, atomGroup: 5, atomRank: 2)
!3415 = !DILocation(line: 1521, column: 21, scope: !3406)
!3416 = !DILocation(line: 1521, column: 21, scope: !3406, atomGroup: 6, atomRank: 2)
!3417 = !DILocation(line: 1522, column: 23, scope: !3418, atomGroup: 7, atomRank: 2)
!3418 = distinct !DILexicalBlock(scope: !3406, file: !17, line: 1522, column: 17)
!3419 = !DILocation(line: 1522, column: 27, scope: !3418, atomGroup: 7, atomRank: 1)
!3420 = !DILocation(line: 1522, column: 45, scope: !3418)
!3421 = !DILocation(line: 1522, column: 36, scope: !3418, atomGroup: 8, atomRank: 2)
!3422 = !DILocation(line: 1522, column: 55, scope: !3418, atomGroup: 8, atomRank: 1)
!3423 = !DILocation(line: 1522, column: 73, scope: !3418)
!3424 = !DILocation(line: 1522, column: 83, scope: !3418)
!3425 = !DILocation(line: 1522, column: 64, scope: !3418, atomGroup: 9, atomRank: 2)
!3426 = !DILocation(line: 1522, column: 87, scope: !3418, atomGroup: 9, atomRank: 1)
!3427 = !DILocation(line: 1522, column: 105, scope: !3418)
!3428 = !DILocation(line: 1522, column: 96, scope: !3418, atomGroup: 10, atomRank: 2)
!3429 = !DILocation(line: 1522, column: 115, scope: !3418, atomGroup: 10, atomRank: 1)
!3430 = !DILocation(line: 1523, column: 32, scope: !3418)
!3431 = !DILocation(line: 1523, column: 42, scope: !3418)
!3432 = !DILocation(line: 1523, column: 23, scope: !3418, atomGroup: 11, atomRank: 2)
!3433 = !DILocation(line: 1522, column: 115, scope: !3418, atomGroup: 11, atomRank: 1)
!3434 = !DILocation(line: 1524, column: 36, scope: !3435)
!3435 = distinct !DILexicalBlock(scope: !3436, file: !17, line: 1524, column: 21)
!3436 = distinct !DILexicalBlock(scope: !3418, file: !17, line: 1523, column: 47)
!3437 = !DILocation(line: 1524, column: 42, scope: !3435, atomGroup: 12, atomRank: 2)
!3438 = !DILocation(line: 1524, column: 42, scope: !3435, atomGroup: 12, atomRank: 1)
!3439 = !DILocation(line: 1525, column: 37, scope: !3440, atomGroup: 13, atomRank: 1)
!3440 = distinct !DILexicalBlock(scope: !3435, file: !17, line: 1524, column: 47)
!3441 = !DILocation(line: 1526, column: 50, scope: !3440)
!3442 = !DILocation(line: 1526, column: 37, scope: !3440)
!3443 = !DILocation(line: 1526, column: 37, scope: !3440, atomGroup: 14, atomRank: 2)
!3444 = !DILocation(line: 1526, column: 37, scope: !3440, atomGroup: 14, atomRank: 1)
!3445 = !DILocation(line: 1527, column: 53, scope: !3446)
!3446 = distinct !DILexicalBlock(scope: !3440, file: !17, line: 1527, column: 25)
!3447 = !DILocation(line: 1527, column: 41, scope: !3446, atomGroup: 15, atomRank: 2)
!3448 = !DILocation(line: 1527, column: 41, scope: !3446, atomGroup: 15, atomRank: 1)
!3449 = !DILocation(line: 1528, column: 41, scope: !3450, atomGroup: 16, atomRank: 1)
!3450 = distinct !DILexicalBlock(scope: !3446, file: !17, line: 1527, column: 58)
!3451 = !DILocation(line: 1529, column: 41, scope: !3450, atomGroup: 17, atomRank: 1)
!3452 = !DILocation(line: 1530, column: 21, scope: !3450)
!3453 = !DILocation(line: 1532, column: 50, scope: !3454)
!3454 = distinct !DILexicalBlock(scope: !3435, file: !17, line: 1531, column: 24)
!3455 = !DILocation(line: 1532, column: 37, scope: !3454)
!3456 = !DILocation(line: 1532, column: 37, scope: !3454, atomGroup: 18, atomRank: 2)
!3457 = !DILocation(line: 1533, column: 53, scope: !3458)
!3458 = distinct !DILexicalBlock(scope: !3454, file: !17, line: 1533, column: 25)
!3459 = !DILocation(line: 1533, column: 41, scope: !3458, atomGroup: 19, atomRank: 1)
!3460 = !DILocation(line: 0, scope: !3458)
!3461 = !DILocation(line: 1538, column: 32, scope: !3462)
!3462 = distinct !DILexicalBlock(scope: !3418, file: !17, line: 1537, column: 20)
!3463 = !DILocation(line: 1538, column: 32, scope: !3462, atomGroup: 21, atomRank: 2)
!3464 = !DILocation(line: 1538, column: 32, scope: !3462, atomGroup: 21, atomRank: 1)
!3465 = !DILocation(line: 1539, column: 33, scope: !3462, atomGroup: 22, atomRank: 1)
!3466 = !DILocation(line: 1540, column: 49, scope: !3467)
!3467 = distinct !DILexicalBlock(scope: !3462, file: !17, line: 1540, column: 21)
!3468 = !DILocation(line: 1540, column: 37, scope: !3467, atomGroup: 23, atomRank: 2)
!3469 = !DILocation(line: 1540, column: 37, scope: !3467, atomGroup: 23, atomRank: 1)
!3470 = !DILocation(line: 1541, column: 37, scope: !3471, atomGroup: 24, atomRank: 1)
!3471 = distinct !DILexicalBlock(scope: !3467, file: !17, line: 1540, column: 54)
!3472 = !DILocation(line: 1542, column: 17, scope: !3471)
!3473 = !DILocation(line: 1543, column: 46, scope: !3462, atomGroup: 25, atomRank: 2)
!3474 = !DILocation(line: 1543, column: 34, scope: !3462, atomGroup: 25, atomRank: 1)
!3475 = !DILocation(line: 1546, column: 41, scope: !3476, atomGroup: 26, atomRank: 2)
!3476 = distinct !DILexicalBlock(scope: !3401, file: !17, line: 1545, column: 16)
!3477 = !DILocation(line: 1546, column: 29, scope: !3476, atomGroup: 26, atomRank: 1)
!3478 = !DILocation(line: 1547, column: 42, scope: !3476, atomGroup: 27, atomRank: 2)
!3479 = !DILocation(line: 1547, column: 30, scope: !3476, atomGroup: 27, atomRank: 1)
!3480 = !DILocation(line: 1549, column: 23, scope: !3481)
!3481 = distinct !DILexicalBlock(scope: !3402, file: !17, line: 1549, column: 13)
!3482 = !DILocation(line: 1549, column: 29, scope: !3481, atomGroup: 28, atomRank: 2)
!3483 = !DILocation(line: 1549, column: 29, scope: !3481, atomGroup: 28, atomRank: 1)
!3484 = !DILocation(line: 1550, column: 41, scope: !3485, atomGroup: 29, atomRank: 2)
!3485 = distinct !DILexicalBlock(scope: !3481, file: !17, line: 1549, column: 35)
!3486 = !DILocation(line: 1550, column: 29, scope: !3485, atomGroup: 29, atomRank: 1)
!3487 = !DILocation(line: 1551, column: 30, scope: !3485, atomGroup: 30, atomRank: 1)
!3488 = !DILocation(line: 1552, column: 29, scope: !3485, atomGroup: 31, atomRank: 1)
!3489 = !DILocation(line: 1553, column: 9, scope: !3485)
!3490 = !DILocation(line: 1557, column: 1, scope: !3377)
!3491 = !DILocation(line: 1557, column: 1, scope: !3377, atomGroup: 33, atomRank: 1)
!3492 = !DISubprogram(name: "BtlStage_GetLightVecA", scope: !17, file: !17, line: 35, type: !3493, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3493 = !DISubroutineType(types: !3494)
!3494 = !{null, !1470}
!3495 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !17, file: !17, line: 27, type: !3496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3496 = !DISubroutineType(types: !3497)
!3497 = !{null, !1465}
!3498 = !DISubprogram(name: "Mtx_ProjectInt", scope: !17, file: !17, line: 28, type: !3499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3499 = !DISubroutineType(types: !3500)
!3500 = !{null, !3501, !1465, !1470}
!3501 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 64)
!3502 = distinct !DISubprogram(name: "StgGlare_Reset", scope: !17, file: !17, line: 1560, type: !189, scopeLine: 1560, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3503 = !DILocation(line: 1561, column: 19, scope: !3504)
!3504 = distinct !DILexicalBlock(scope: !3502, file: !17, line: 1561, column: 9)
!3505 = !DILocation(line: 1561, column: 27, scope: !3504, atomGroup: 1, atomRank: 2)
!3506 = !DILocation(line: 1561, column: 27, scope: !3504, atomGroup: 1, atomRank: 1)
!3507 = !DILocation(line: 1562, column: 25, scope: !3508, atomGroup: 2, atomRank: 1)
!3508 = distinct !DILexicalBlock(scope: !3504, file: !17, line: 1561, column: 33)
!3509 = !DILocation(line: 1563, column: 25, scope: !3508, atomGroup: 3, atomRank: 1)
!3510 = !DILocation(line: 1564, column: 37, scope: !3508, atomGroup: 4, atomRank: 2)
!3511 = !DILocation(line: 1564, column: 25, scope: !3508, atomGroup: 4, atomRank: 1)
!3512 = !DILocation(line: 1565, column: 5, scope: !3508)
!3513 = !DILocation(line: 1566, column: 1, scope: !3502, atomGroup: 5, atomRank: 1)
!3514 = distinct !DISubprogram(name: "StgGlare_Init", scope: !17, file: !17, line: 1569, type: !3515, scopeLine: 1569, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3517, keyInstructions: true)
!3515 = !DISubroutineType(types: !3516)
!3516 = !{null, !151}
!3517 = !{!3518}
!3518 = !DILocalVariable(name: "cbp", arg: 1, scope: !3514, file: !17, line: 1569, type: !151)
!3519 = !DILocation(line: 0, scope: !3514)
!3520 = !DILocation(line: 1570, column: 5, scope: !3514)
!3521 = !DILocation(line: 1571, column: 5, scope: !3514)
!3522 = !DILocation(line: 1561, column: 19, scope: !3504, inlinedAt: !3523)
!3523 = distinct !DILocation(line: 1572, column: 5, scope: !3514)
!3524 = !DILocation(line: 1561, column: 27, scope: !3504, inlinedAt: !3523, atomGroup: 1, atomRank: 2)
!3525 = !DILocation(line: 1561, column: 27, scope: !3504, inlinedAt: !3523, atomGroup: 1, atomRank: 1)
!3526 = !DILocation(line: 1562, column: 25, scope: !3508, inlinedAt: !3523, atomGroup: 2, atomRank: 1)
!3527 = !DILocation(line: 1563, column: 25, scope: !3508, inlinedAt: !3523, atomGroup: 3, atomRank: 1)
!3528 = !DILocation(line: 1564, column: 37, scope: !3508, inlinedAt: !3523, atomGroup: 4, atomRank: 2)
!3529 = !DILocation(line: 1564, column: 25, scope: !3508, inlinedAt: !3523, atomGroup: 4, atomRank: 1)
!3530 = !DILocation(line: 1565, column: 5, scope: !3508, inlinedAt: !3523)
!3531 = !DILocation(line: 1573, column: 1, scope: !3514, atomGroup: 1, atomRank: 1)
!3532 = distinct !DISubprogram(name: "StgGlare_Term", scope: !17, file: !17, line: 1576, type: !189, scopeLine: 1576, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3533 = !DILocation(line: 1577, column: 1, scope: !3532, atomGroup: 1, atomRank: 1)
!3534 = distinct !DISubprogram(name: "StgGlare_Draw", scope: !17, file: !17, line: 1580, type: !189, scopeLine: 1580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3535 = !DILocation(line: 1581, column: 19, scope: !3536)
!3536 = distinct !DILexicalBlock(scope: !3534, file: !17, line: 1581, column: 9)
!3537 = !DILocation(line: 1581, column: 27, scope: !3536, atomGroup: 1, atomRank: 2)
!3538 = !DILocation(line: 1581, column: 27, scope: !3536, atomGroup: 1, atomRank: 1)
!3539 = !DILocation(line: 1582, column: 9, scope: !3540)
!3540 = distinct !DILexicalBlock(scope: !3536, file: !17, line: 1581, column: 33)
!3541 = !DILocation(line: 1583, column: 9, scope: !3540)
!3542 = !DILocation(line: 1584, column: 9, scope: !3540)
!3543 = !DILocation(line: 1585, column: 9, scope: !3540)
!3544 = !DILocation(line: 1586, column: 28, scope: !3540)
!3545 = !DILocation(line: 1586, column: 34, scope: !3540)
!3546 = !DILocation(line: 1586, column: 22, scope: !3540)
!3547 = !DILocation(line: 1586, column: 9, scope: !3540)
!3548 = !DILocation(line: 1587, column: 9, scope: !3540)
!3549 = !DILocation(line: 1588, column: 28, scope: !3540)
!3550 = !DILocation(line: 1588, column: 34, scope: !3540)
!3551 = !DILocation(line: 1588, column: 22, scope: !3540)
!3552 = !DILocation(line: 1588, column: 9, scope: !3540)
!3553 = !DILocation(line: 1589, column: 56, scope: !3540)
!3554 = !DILocation(line: 1589, column: 42, scope: !3540)
!3555 = !DILocation(line: 1589, column: 9, scope: !3540)
!3556 = !DILocation(line: 1590, column: 9, scope: !3540)
!3557 = !DILocation(line: 1591, column: 53, scope: !3540)
!3558 = !DILocation(line: 1591, column: 59, scope: !3540)
!3559 = !DILocation(line: 1591, column: 85, scope: !3540)
!3560 = !DILocation(line: 1591, column: 91, scope: !3540)
!3561 = !DILocation(line: 1591, column: 9, scope: !3540)
!3562 = !DILocation(line: 1592, column: 5, scope: !3540)
!3563 = !DILocation(line: 1593, column: 1, scope: !3534, atomGroup: 2, atomRank: 1)
!3564 = !DISubprogram(name: "Dma_AddFillRect", scope: !512, file: !512, line: 158, type: !3565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3565 = !DISubroutineType(types: !3566)
!3566 = !{null, !54, !54, !54, !54, !36}
!3567 = distinct !DISubprogram(name: "StgGlare_LoadParams", scope: !17, file: !17, line: 1596, type: !189, scopeLine: 1596, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3568, keyInstructions: true)
!3568 = !{!3569}
!3569 = !DILocalVariable(name: "param", scope: !3567, file: !17, line: 1597, type: !3570)
!3570 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3571, size: 32)
!3571 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgGlareParam", file: !138, line: 113, baseType: !3572)
!3572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgGlareParam", file: !138, line: 106, size: 96, elements: !3573)
!3573 = !{!3574, !3575, !3576, !3577, !3578, !3579}
!3574 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3572, file: !138, line: 107, baseType: !54, size: 32)
!3575 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !3572, file: !138, line: 108, baseType: !54, size: 32, offset: 32)
!3576 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !3572, file: !138, line: 109, baseType: !22, size: 8, offset: 64)
!3577 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !3572, file: !138, line: 110, baseType: !22, size: 8, offset: 72)
!3578 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !3572, file: !138, line: 111, baseType: !22, size: 8, offset: 80)
!3579 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !3572, file: !138, line: 112, baseType: !22, size: 8, offset: 88)
!3580 = !DILocation(line: 1597, column: 44, scope: !3567, atomGroup: 1, atomRank: 3)
!3581 = !DILocation(line: 1597, column: 44, scope: !3567, atomGroup: 1, atomRank: 2)
!3582 = !DILocation(line: 0, scope: !3567)
!3583 = !DILocation(line: 1599, column: 15, scope: !3584, atomGroup: 2, atomRank: 2)
!3584 = distinct !DILexicalBlock(scope: !3567, file: !17, line: 1599, column: 9)
!3585 = !DILocation(line: 1599, column: 15, scope: !3584, atomGroup: 2, atomRank: 1)
!3586 = !DILocation(line: 1601, column: 24, scope: !3587, atomGroup: 4, atomRank: 1)
!3587 = distinct !DILexicalBlock(scope: !3584, file: !17, line: 1599, column: 21)
!3588 = !DILocation(line: 1602, column: 23, scope: !3587, atomGroup: 5, atomRank: 1)
!3589 = !DILocation(line: 1603, column: 24, scope: !3587, atomGroup: 6, atomRank: 1)
!3590 = !DILocation(line: 1604, column: 23, scope: !3587, atomGroup: 7, atomRank: 1)
!3591 = !DILocation(line: 1605, column: 25, scope: !3587, atomGroup: 8, atomRank: 1)
!3592 = !DILocation(line: 1606, column: 27, scope: !3587, atomGroup: 9, atomRank: 1)
!3593 = !DILocation(line: 1607, column: 5, scope: !3587)
!3594 = !DILocation(line: 1608, column: 36, scope: !3595)
!3595 = distinct !DILexicalBlock(scope: !3584, file: !17, line: 1607, column: 12)
!3596 = !DILocation(line: 1608, column: 42, scope: !3595, atomGroup: 10, atomRank: 2)
!3597 = !DILocation(line: 1608, column: 27, scope: !3595, atomGroup: 10, atomRank: 1)
!3598 = !DILocation(line: 1609, column: 35, scope: !3595)
!3599 = !DILocation(line: 1609, column: 41, scope: !3595)
!3600 = !DILocation(line: 1609, column: 47, scope: !3595, atomGroup: 11, atomRank: 2)
!3601 = !DILocation(line: 1609, column: 25, scope: !3595, atomGroup: 11, atomRank: 1)
!3602 = !DILocation(line: 1610, column: 33, scope: !3595)
!3603 = !DILocation(line: 1610, column: 33, scope: !3595, atomGroup: 12, atomRank: 2)
!3604 = !DILocation(line: 1610, column: 24, scope: !3595, atomGroup: 12, atomRank: 1)
!3605 = !DILocation(line: 1611, column: 32, scope: !3595)
!3606 = !DILocation(line: 1611, column: 32, scope: !3595, atomGroup: 13, atomRank: 3)
!3607 = !DILocation(line: 1611, column: 25, scope: !3595, atomGroup: 13, atomRank: 2)
!3608 = !DILocation(line: 1611, column: 23, scope: !3595, atomGroup: 13, atomRank: 1)
!3609 = !DILocation(line: 1612, column: 33, scope: !3595)
!3610 = !DILocation(line: 1612, column: 33, scope: !3595, atomGroup: 14, atomRank: 3)
!3611 = !DILocation(line: 1612, column: 26, scope: !3595, atomGroup: 14, atomRank: 2)
!3612 = !DILocation(line: 1612, column: 24, scope: !3595, atomGroup: 14, atomRank: 1)
!3613 = !DILocation(line: 1613, column: 32, scope: !3595)
!3614 = !DILocation(line: 1613, column: 32, scope: !3595, atomGroup: 15, atomRank: 3)
!3615 = !DILocation(line: 1613, column: 25, scope: !3595, atomGroup: 15, atomRank: 2)
!3616 = !DILocation(line: 1613, column: 23, scope: !3595, atomGroup: 15, atomRank: 1)
!3617 = !DILocation(line: 1614, column: 34, scope: !3595)
!3618 = !DILocation(line: 1614, column: 34, scope: !3595, atomGroup: 16, atomRank: 3)
!3619 = !DILocation(line: 1614, column: 27, scope: !3595, atomGroup: 16, atomRank: 2)
!3620 = !DILocation(line: 0, scope: !3584)
!3621 = !DILocation(line: 1616, column: 38, scope: !3567)
!3622 = !DILocation(line: 1616, column: 24, scope: !3567)
!3623 = !DILocation(line: 0, scope: !3331, inlinedAt: !3624)
!3624 = distinct !DILocation(line: 1616, column: 5, scope: !3567)
!3625 = !DILocation(line: 1485, column: 5, scope: !3331, inlinedAt: !3624, atomGroup: 672, atomRank: 1)
!3626 = !DILocation(line: 0, scope: !3336, inlinedAt: !3624)
!3627 = !DILocation(line: 1486, column: 44, scope: !3336, inlinedAt: !3624)
!3628 = !DILocation(line: 1486, column: 23, scope: !3336, inlinedAt: !3624)
!3629 = !DILocation(line: 1486, column: 31, scope: !3336, inlinedAt: !3624)
!3630 = !DILocation(line: 1486, column: 66, scope: !3336, inlinedAt: !3624)
!3631 = !DILocation(line: 1486, column: 50, scope: !3336, inlinedAt: !3624)
!3632 = !DILocation(line: 1486, column: 73, scope: !3336, inlinedAt: !3624, atomGroup: 4, atomRank: 2)
!3633 = !DILocation(line: 1494, column: 13, scope: !3348, inlinedAt: !3624)
!3634 = !DILocation(line: 1494, column: 25, scope: !3348, inlinedAt: !3624, atomGroup: 10, atomRank: 1)
!3635 = !DILocation(line: 1495, column: 13, scope: !3348, inlinedAt: !3624)
!3636 = !DILocation(line: 1495, column: 25, scope: !3348, inlinedAt: !3624, atomGroup: 11, atomRank: 1)
!3637 = !DILocation(line: 1496, column: 13, scope: !3348, inlinedAt: !3624)
!3638 = !DILocation(line: 1496, column: 25, scope: !3348, inlinedAt: !3624, atomGroup: 12, atomRank: 1)
!3639 = !DILocation(line: 1497, column: 37, scope: !3348, inlinedAt: !3624, atomGroup: 13, atomRank: 3)
!3640 = !DILocation(line: 1497, column: 27, scope: !3348, inlinedAt: !3624, atomGroup: 13, atomRank: 2)
!3641 = !DILocation(line: 1497, column: 13, scope: !3348, inlinedAt: !3624)
!3642 = !DILocation(line: 1497, column: 25, scope: !3348, inlinedAt: !3624, atomGroup: 13, atomRank: 1)
!3643 = !DILocation(line: 1485, column: 29, scope: !3337, inlinedAt: !3624, atomGroup: 14, atomRank: 2)
!3644 = !DILocation(line: 1485, column: 19, scope: !3337, inlinedAt: !3624, atomGroup: 2, atomRank: 1)
!3645 = !DILocation(line: 1485, column: 5, scope: !3331, inlinedAt: !3624, atomGroup: 3, atomRank: 1)
!3646 = distinct !{!3646, !3647, !3648, !2548}
!3647 = !DILocation(line: 1485, column: 5, scope: !3331, inlinedAt: !3624)
!3648 = !DILocation(line: 1499, column: 5, scope: !3331, inlinedAt: !3624)
!3649 = !DILocation(line: 1489, column: 13, scope: !3366, inlinedAt: !3624)
!3650 = !DILocation(line: 1489, column: 25, scope: !3366, inlinedAt: !3624, atomGroup: 679, atomRank: 1)
!3651 = !DILocation(line: 1490, column: 13, scope: !3366, inlinedAt: !3624)
!3652 = !DILocation(line: 1490, column: 25, scope: !3366, inlinedAt: !3624, atomGroup: 680, atomRank: 1)
!3653 = !DILocation(line: 1491, column: 13, scope: !3366, inlinedAt: !3624)
!3654 = !DILocation(line: 1491, column: 25, scope: !3366, inlinedAt: !3624, atomGroup: 681, atomRank: 1)
!3655 = !DILocation(line: 1492, column: 13, scope: !3366, inlinedAt: !3624)
!3656 = !DILocation(line: 1492, column: 25, scope: !3366, inlinedAt: !3624, atomGroup: 682, atomRank: 1)
!3657 = !DILocation(line: 1617, column: 1, scope: !3567, atomGroup: 17, atomRank: 1)
!3658 = !DISubprogram(name: "BtlStage_GetList48", scope: !17, file: !17, line: 38, type: !3659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3659 = !DISubroutineType(types: !3660)
!3660 = !{!3661}
!3661 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3571, size: 64)
!3662 = distinct !DISubprogram(name: "StgDepthTint_BuildClut", scope: !17, file: !17, line: 1620, type: !3663, scopeLine: 1620, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3697, keyInstructions: true)
!3663 = !DISubroutineType(types: !3664)
!3664 = !{null, !72, !3665}
!3665 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3666, size: 64)
!3666 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgDepthTint", file: !138, line: 127, baseType: !3667)
!3667 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgDepthTint", file: !138, line: 116, size: 11776, elements: !3668)
!3668 = !{!3669, !3670, !3671, !3672, !3673, !3674, !3690, !3691, !3692, !3693}
!3669 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !3667, file: !138, line: 117, baseType: !137, size: 9728)
!3670 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !3667, file: !138, line: 118, baseType: !29, size: 32, offset: 9728)
!3671 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !3667, file: !138, line: 119, baseType: !29, size: 32, offset: 9760)
!3672 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !3667, file: !138, line: 120, baseType: !29, size: 32, offset: 9792)
!3673 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !3667, file: !138, line: 121, baseType: !29, size: 32, offset: 9824)
!3674 = !DIDerivedType(tag: DW_TAG_member, name: "curve", scope: !3667, file: !138, line: 122, baseType: !3675, size: 1664, offset: 9856)
!3675 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgCurve", file: !3676, line: 51, baseType: !3677)
!3676 = !DIFile(filename: "include/battle/stg_c.h", directory: "/src")
!3677 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgCurve", file: !3676, line: 47, size: 1664, elements: !3678)
!3678 = !{!3679, !3688, !3689}
!3679 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !3677, file: !3676, line: 48, baseType: !3680, size: 1536)
!3680 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3681, size: 1536, elements: !3384)
!3681 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgCurveKey", file: !3676, line: 44, baseType: !3682)
!3682 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgCurveKey", file: !3676, line: 39, size: 512, elements: !3683)
!3683 = !{!3684, !3685, !3686, !3687}
!3684 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3682, file: !3676, line: 40, baseType: !6, size: 128)
!3685 = !DIDerivedType(tag: DW_TAG_member, name: "tanOut", scope: !3682, file: !3676, line: 41, baseType: !6, size: 128, offset: 128)
!3686 = !DIDerivedType(tag: DW_TAG_member, name: "tanIn", scope: !3682, file: !3676, line: 42, baseType: !6, size: 128, offset: 256)
!3687 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !3682, file: !3676, line: 43, baseType: !6, size: 128, offset: 384)
!3688 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !3677, file: !3676, line: 49, baseType: !54, size: 32, offset: 1536)
!3689 = !DIDerivedType(tag: DW_TAG_member, name: "padC4", scope: !3677, file: !3676, line: 50, baseType: !3383, size: 96, offset: 1568)
!3690 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !3667, file: !138, line: 123, baseType: !54, size: 32, offset: 11520)
!3691 = !DIDerivedType(tag: DW_TAG_member, name: "clearLast", scope: !3667, file: !138, line: 124, baseType: !54, size: 32, offset: 11552)
!3692 = !DIDerivedType(tag: DW_TAG_member, name: "additive", scope: !3667, file: !138, line: 125, baseType: !54, size: 32, offset: 11584)
!3693 = !DIDerivedType(tag: DW_TAG_member, name: "pad5AC", scope: !3667, file: !138, line: 126, baseType: !3694, size: 160, offset: 11616)
!3694 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 160, elements: !3695)
!3695 = !{!3696}
!3696 = !DISubrange(count: 20)
!3697 = !{!3698, !3699, !3700, !3704, !3705, !3706, !3711, !3714, !3715, !3716, !3717}
!3698 = !DILocalVariable(name: "clut", arg: 1, scope: !3662, file: !17, line: 1620, type: !72)
!3699 = !DILocalVariable(name: "tint", arg: 2, scope: !3662, file: !17, line: 1620, type: !3665)
!3700 = !DILocalVariable(name: "table", scope: !3662, file: !17, line: 1621, type: !3701)
!3701 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 8192, elements: !3702)
!3702 = !{!3703}
!3703 = !DISubrange(count: 256)
!3704 = !DILocalVariable(name: "c", scope: !3662, file: !17, line: 1622, type: !3383)
!3705 = !DILocalVariable(name: "i", scope: !3662, file: !17, line: 1623, type: !54)
!3706 = !DILocalVariable(name: "k", scope: !3707, file: !17, line: 1629, type: !54)
!3707 = distinct !DILexicalBlock(scope: !3708, file: !17, line: 1628, column: 37)
!3708 = distinct !DILexicalBlock(scope: !3709, file: !17, line: 1628, column: 9)
!3709 = distinct !DILexicalBlock(scope: !3710, file: !17, line: 1627, column: 30)
!3710 = distinct !DILexicalBlock(scope: !3662, file: !17, line: 1627, column: 9)
!3711 = !DILocalVariable(name: "r", scope: !3712, file: !17, line: 1638, type: !29)
!3712 = distinct !DILexicalBlock(scope: !3713, file: !17, line: 1637, column: 20)
!3713 = distinct !DILexicalBlock(scope: !3707, file: !17, line: 1632, column: 17)
!3714 = !DILocalVariable(name: "g", scope: !3712, file: !17, line: 1639, type: !29)
!3715 = !DILocalVariable(name: "b", scope: !3712, file: !17, line: 1640, type: !29)
!3716 = !DILocalVariable(name: "a", scope: !3712, file: !17, line: 1641, type: !29)
!3717 = !DILocalVariable(name: "k", scope: !3718, file: !17, line: 1654, type: !54)
!3718 = distinct !DILexicalBlock(scope: !3719, file: !17, line: 1653, column: 37)
!3719 = distinct !DILexicalBlock(scope: !3720, file: !17, line: 1653, column: 9)
!3720 = distinct !DILexicalBlock(scope: !3710, file: !17, line: 1652, column: 12)
!3721 = distinct !DIAssignID()
!3722 = !DILocation(line: 0, scope: !3662)
!3723 = !DILocation(line: 1621, column: 5, scope: !3662)
!3724 = !DILocation(line: 1625, column: 5, scope: !3662)
!3725 = !DILocation(line: 1626, column: 27, scope: !3662)
!3726 = !DILocation(line: 1626, column: 5, scope: !3662)
!3727 = !DILocation(line: 1627, column: 15, scope: !3710)
!3728 = !DILocation(line: 1627, column: 24, scope: !3710, atomGroup: 1, atomRank: 2)
!3729 = !DILocation(line: 1627, column: 24, scope: !3710, atomGroup: 1, atomRank: 1)
!3730 = !DILocation(line: 0, scope: !3707)
!3731 = !DILocation(line: 1629, column: 48, scope: !3707)
!3732 = !DILocation(line: 1629, column: 27, scope: !3707)
!3733 = !DILocation(line: 1629, column: 35, scope: !3707)
!3734 = !DILocation(line: 1629, column: 70, scope: !3707)
!3735 = !DILocation(line: 1629, column: 54, scope: !3707, atomGroup: 5, atomRank: 2)
!3736 = !DILocation(line: 1631, column: 15, scope: !3707, atomGroup: 6, atomRank: 2)
!3737 = !DILocation(line: 1638, column: 31, scope: !3712, atomGroup: 13, atomRank: 2)
!3738 = !DILocation(line: 0, scope: !3712)
!3739 = !DILocation(line: 1639, column: 31, scope: !3712, atomGroup: 14, atomRank: 2)
!3740 = !DILocation(line: 1640, column: 31, scope: !3712, atomGroup: 15, atomRank: 2)
!3741 = !DILocation(line: 1641, column: 31, scope: !3712, atomGroup: 16, atomRank: 2)
!3742 = !DILocation(line: 1643, column: 24, scope: !3712)
!3743 = !DILocation(line: 1643, column: 33, scope: !3712)
!3744 = !DILocation(line: 1643, column: 37, scope: !3712)
!3745 = !DILocation(line: 1643, column: 53, scope: !3712, atomGroup: 17, atomRank: 3)
!3746 = !DILocation(line: 1643, column: 24, scope: !3712, atomGroup: 17, atomRank: 2)
!3747 = !DILocation(line: 1644, column: 31, scope: !3712, atomGroup: 18, atomRank: 2)
!3748 = !DILocation(line: 1644, column: 17, scope: !3712)
!3749 = !DILocation(line: 1644, column: 29, scope: !3712, atomGroup: 18, atomRank: 1)
!3750 = !DILocation(line: 1645, column: 33, scope: !3712)
!3751 = !DILocation(line: 1645, column: 37, scope: !3712)
!3752 = !DILocation(line: 1645, column: 53, scope: !3712, atomGroup: 19, atomRank: 3)
!3753 = !DILocation(line: 1645, column: 24, scope: !3712, atomGroup: 19, atomRank: 2)
!3754 = !DILocation(line: 1646, column: 31, scope: !3712, atomGroup: 20, atomRank: 2)
!3755 = !DILocation(line: 1646, column: 17, scope: !3712)
!3756 = !DILocation(line: 1646, column: 29, scope: !3712, atomGroup: 20, atomRank: 1)
!3757 = !DILocation(line: 1647, column: 33, scope: !3712)
!3758 = !DILocation(line: 1647, column: 37, scope: !3712)
!3759 = !DILocation(line: 1647, column: 53, scope: !3712, atomGroup: 21, atomRank: 3)
!3760 = !DILocation(line: 1647, column: 24, scope: !3712, atomGroup: 21, atomRank: 2)
!3761 = !DILocation(line: 1648, column: 31, scope: !3712, atomGroup: 22, atomRank: 2)
!3762 = !DILocation(line: 1648, column: 17, scope: !3712)
!3763 = !DILocation(line: 1648, column: 29, scope: !3712, atomGroup: 22, atomRank: 1)
!3764 = !DILocation(line: 1649, column: 17, scope: !3712)
!3765 = !DILocation(line: 1649, column: 29, scope: !3712, atomGroup: 23, atomRank: 1)
!3766 = !DILocation(line: 1628, column: 33, scope: !3708, atomGroup: 24, atomRank: 2)
!3767 = !DILocation(line: 1628, column: 23, scope: !3708, atomGroup: 3, atomRank: 1)
!3768 = !DILocation(line: 1628, column: 9, scope: !3709, atomGroup: 4, atomRank: 1)
!3769 = distinct !{!3769, !3770, !3771, !2548}
!3770 = !DILocation(line: 1628, column: 9, scope: !3709)
!3771 = !DILocation(line: 1651, column: 9, scope: !3709)
!3772 = !DILocation(line: 0, scope: !3718)
!3773 = !DILocation(line: 1654, column: 48, scope: !3718)
!3774 = !DILocation(line: 1654, column: 27, scope: !3718)
!3775 = !DILocation(line: 1654, column: 35, scope: !3718)
!3776 = !DILocation(line: 1654, column: 70, scope: !3718)
!3777 = !DILocation(line: 1654, column: 54, scope: !3718, atomGroup: 29, atomRank: 2)
!3778 = !DILocation(line: 1656, column: 15, scope: !3718, atomGroup: 30, atomRank: 2)
!3779 = !DILocation(line: 1663, column: 30, scope: !3780)
!3780 = distinct !DILexicalBlock(scope: !3781, file: !17, line: 1662, column: 20)
!3781 = distinct !DILexicalBlock(scope: !3718, file: !17, line: 1657, column: 17)
!3782 = !DILocation(line: 1663, column: 32, scope: !3780, atomGroup: 37, atomRank: 3)
!3783 = !DILocation(line: 1663, column: 24, scope: !3780, atomGroup: 37, atomRank: 2)
!3784 = !DILocation(line: 1664, column: 30, scope: !3780)
!3785 = !DILocation(line: 1664, column: 32, scope: !3780, atomGroup: 38, atomRank: 3)
!3786 = !DILocation(line: 1664, column: 24, scope: !3780, atomGroup: 38, atomRank: 2)
!3787 = !DILocation(line: 1665, column: 30, scope: !3780)
!3788 = !DILocation(line: 1665, column: 32, scope: !3780, atomGroup: 39, atomRank: 3)
!3789 = !DILocation(line: 1665, column: 24, scope: !3780, atomGroup: 39, atomRank: 2)
!3790 = !DILocation(line: 1666, column: 31, scope: !3780, atomGroup: 40, atomRank: 2)
!3791 = !DILocation(line: 1666, column: 17, scope: !3780)
!3792 = !DILocation(line: 1666, column: 29, scope: !3780, atomGroup: 40, atomRank: 1)
!3793 = !DILocation(line: 1667, column: 31, scope: !3780, atomGroup: 41, atomRank: 2)
!3794 = !DILocation(line: 1667, column: 17, scope: !3780)
!3795 = !DILocation(line: 1667, column: 29, scope: !3780, atomGroup: 41, atomRank: 1)
!3796 = !DILocation(line: 1668, column: 31, scope: !3780, atomGroup: 42, atomRank: 2)
!3797 = !DILocation(line: 1668, column: 17, scope: !3780)
!3798 = !DILocation(line: 1668, column: 29, scope: !3780, atomGroup: 42, atomRank: 1)
!3799 = !DILocation(line: 1669, column: 37, scope: !3780)
!3800 = !DILocation(line: 1669, column: 46, scope: !3780)
!3801 = !DILocation(line: 1669, column: 70, scope: !3780)
!3802 = !DILocation(line: 1669, column: 62, scope: !3780, atomGroup: 43, atomRank: 4)
!3803 = !DILocation(line: 1669, column: 31, scope: !3780, atomGroup: 43, atomRank: 3)
!3804 = !DILocation(line: 1669, column: 31, scope: !3780, atomGroup: 43, atomRank: 2)
!3805 = !DILocation(line: 1669, column: 17, scope: !3780)
!3806 = !DILocation(line: 1669, column: 29, scope: !3780, atomGroup: 43, atomRank: 1)
!3807 = !DILocation(line: 1653, column: 33, scope: !3719, atomGroup: 44, atomRank: 2)
!3808 = !DILocation(line: 1653, column: 23, scope: !3719, atomGroup: 27, atomRank: 1)
!3809 = !DILocation(line: 1653, column: 9, scope: !3720, atomGroup: 28, atomRank: 1)
!3810 = distinct !{!3810, !3811, !3812, !2548}
!3811 = !DILocation(line: 1653, column: 9, scope: !3720)
!3812 = !DILocation(line: 1671, column: 9, scope: !3720)
!3813 = !DILocation(line: 1657, column: 23, scope: !3781)
!3814 = !DILocation(line: 1657, column: 33, scope: !3781, atomGroup: 713, atomRank: 2)
!3815 = !DILocation(line: 1657, column: 38, scope: !3781, atomGroup: 713, atomRank: 1)
!3816 = !DILocation(line: 1663, column: 32, scope: !3780, atomGroup: 714, atomRank: 3)
!3817 = !DILocation(line: 1663, column: 24, scope: !3780, atomGroup: 714, atomRank: 2)
!3818 = !DILocation(line: 1664, column: 32, scope: !3780, atomGroup: 715, atomRank: 3)
!3819 = !DILocation(line: 1664, column: 24, scope: !3780, atomGroup: 715, atomRank: 2)
!3820 = !DILocation(line: 1665, column: 32, scope: !3780, atomGroup: 716, atomRank: 3)
!3821 = !DILocation(line: 1665, column: 24, scope: !3780, atomGroup: 716, atomRank: 2)
!3822 = !DILocation(line: 1666, column: 31, scope: !3780, atomGroup: 717, atomRank: 2)
!3823 = !DILocation(line: 1666, column: 29, scope: !3780, atomGroup: 717, atomRank: 1)
!3824 = !DILocation(line: 1667, column: 31, scope: !3780, atomGroup: 718, atomRank: 2)
!3825 = !DILocation(line: 1667, column: 29, scope: !3780, atomGroup: 718, atomRank: 1)
!3826 = !DILocation(line: 1668, column: 31, scope: !3780, atomGroup: 719, atomRank: 2)
!3827 = !DILocation(line: 1668, column: 29, scope: !3780, atomGroup: 719, atomRank: 1)
!3828 = !DILocation(line: 1669, column: 62, scope: !3780, atomGroup: 720, atomRank: 4)
!3829 = !DILocation(line: 1669, column: 31, scope: !3780, atomGroup: 720, atomRank: 3)
!3830 = !DILocation(line: 1669, column: 31, scope: !3780, atomGroup: 720, atomRank: 2)
!3831 = !DILocation(line: 1658, column: 17, scope: !3832)
!3832 = distinct !DILexicalBlock(scope: !3781, file: !17, line: 1657, column: 52)
!3833 = !DILocation(line: 1658, column: 29, scope: !3832, atomGroup: 721, atomRank: 1)
!3834 = !DILocation(line: 1659, column: 17, scope: !3832)
!3835 = !DILocation(line: 1659, column: 29, scope: !3832, atomGroup: 722, atomRank: 1)
!3836 = !DILocation(line: 1660, column: 17, scope: !3832)
!3837 = !DILocation(line: 1660, column: 29, scope: !3832, atomGroup: 723, atomRank: 1)
!3838 = !DILocation(line: 1662, column: 13, scope: !3832)
!3839 = !DILocation(line: 1632, column: 23, scope: !3713)
!3840 = !DILocation(line: 1632, column: 33, scope: !3713, atomGroup: 692, atomRank: 2)
!3841 = !DILocation(line: 1632, column: 38, scope: !3713, atomGroup: 692, atomRank: 1)
!3842 = !DILocation(line: 1638, column: 31, scope: !3712, atomGroup: 693, atomRank: 2)
!3843 = !DILocation(line: 1639, column: 31, scope: !3712, atomGroup: 694, atomRank: 2)
!3844 = !DILocation(line: 1640, column: 31, scope: !3712, atomGroup: 695, atomRank: 2)
!3845 = !DILocation(line: 1641, column: 31, scope: !3712, atomGroup: 696, atomRank: 2)
!3846 = !DILocation(line: 1643, column: 53, scope: !3712, atomGroup: 697, atomRank: 3)
!3847 = !DILocation(line: 1643, column: 24, scope: !3712, atomGroup: 697, atomRank: 2)
!3848 = !DILocation(line: 1644, column: 31, scope: !3712, atomGroup: 698, atomRank: 2)
!3849 = !DILocation(line: 1644, column: 29, scope: !3712, atomGroup: 698, atomRank: 1)
!3850 = !DILocation(line: 1645, column: 53, scope: !3712, atomGroup: 699, atomRank: 3)
!3851 = !DILocation(line: 1645, column: 24, scope: !3712, atomGroup: 699, atomRank: 2)
!3852 = !DILocation(line: 1646, column: 31, scope: !3712, atomGroup: 700, atomRank: 2)
!3853 = !DILocation(line: 1646, column: 29, scope: !3712, atomGroup: 700, atomRank: 1)
!3854 = !DILocation(line: 1647, column: 53, scope: !3712, atomGroup: 701, atomRank: 3)
!3855 = !DILocation(line: 1647, column: 24, scope: !3712, atomGroup: 701, atomRank: 2)
!3856 = !DILocation(line: 1648, column: 31, scope: !3712, atomGroup: 702, atomRank: 2)
!3857 = !DILocation(line: 1648, column: 29, scope: !3712, atomGroup: 702, atomRank: 1)
!3858 = !DILocation(line: 1633, column: 17, scope: !3859)
!3859 = distinct !DILexicalBlock(scope: !3713, file: !17, line: 1632, column: 52)
!3860 = !DILocation(line: 1633, column: 29, scope: !3859, atomGroup: 704, atomRank: 1)
!3861 = !DILocation(line: 1634, column: 17, scope: !3859)
!3862 = !DILocation(line: 1634, column: 29, scope: !3859, atomGroup: 705, atomRank: 1)
!3863 = !DILocation(line: 1635, column: 17, scope: !3859)
!3864 = !DILocation(line: 1635, column: 29, scope: !3859, atomGroup: 706, atomRank: 1)
!3865 = !DILocation(line: 1637, column: 13, scope: !3859)
!3866 = !DILocation(line: 0, scope: !3710)
!3867 = !DILocation(line: 1673, column: 1, scope: !3662)
!3868 = !DILocation(line: 1673, column: 1, scope: !3662, atomGroup: 46, atomRank: 1)
!3869 = !DISubprogram(name: "StgCurve_Build", scope: !3676, file: !3676, line: 159, type: !3870, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3870 = !DISubroutineType(types: !3871)
!3871 = !{null, !3872, !3873}
!3872 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3675, size: 64)
!3873 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!3874 = distinct !DISubprogram(name: "StgDepthTint_Rebuild", scope: !17, file: !17, line: 1676, type: !189, scopeLine: 1676, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3875, keyInstructions: true)
!3875 = !{!3876, !3878}
!3876 = !DILocalVariable(name: "tint", scope: !3874, file: !17, line: 1677, type: !3877)
!3877 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3666, size: 32)
!3878 = !DILocalVariable(name: "i", scope: !3874, file: !17, line: 1678, type: !54)
!3879 = !DILocation(line: 0, scope: !3874)
!3880 = !DILocation(line: 1681, column: 42, scope: !3881)
!3881 = distinct !DILexicalBlock(scope: !3882, file: !17, line: 1680, column: 37)
!3882 = distinct !DILexicalBlock(scope: !3874, file: !17, line: 1680, column: 5)
!3883 = !DILocation(line: 1681, column: 32, scope: !3881)
!3884 = !DILocation(line: 1681, column: 9, scope: !3881)
!3885 = !DILocation(line: 1683, column: 1, scope: !3874, atomGroup: 8, atomRank: 1)
!3886 = distinct !DISubprogram(name: "StgDepthTint_Init", scope: !17, file: !17, line: 1686, type: !3515, scopeLine: 1686, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3887, keyInstructions: true)
!3887 = !{!3888, !3889}
!3888 = !DILocalVariable(name: "cbp", arg: 1, scope: !3886, file: !17, line: 1686, type: !151)
!3889 = !DILocalVariable(name: "i", scope: !3886, file: !17, line: 1687, type: !54)
!3890 = !DILocation(line: 0, scope: !3886)
!3891 = !DILocation(line: 1690, column: 9, scope: !3892)
!3892 = distinct !DILexicalBlock(scope: !3893, file: !17, line: 1689, column: 29)
!3893 = distinct !DILexicalBlock(scope: !3886, file: !17, line: 1689, column: 5)
!3894 = !DILocation(line: 1691, column: 9, scope: !3892)
!3895 = !DILocation(line: 1693, column: 1, scope: !3886, atomGroup: 6, atomRank: 1)
!3896 = distinct !DISubprogram(name: "StgDepthTint_Term", scope: !17, file: !17, line: 1696, type: !189, scopeLine: 1696, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3897 = !DILocation(line: 1697, column: 1, scope: !3896, atomGroup: 1, atomRank: 1)
!3898 = distinct !DISubprogram(name: "StgDepthTint_Draw", scope: !17, file: !17, line: 1717, type: !189, scopeLine: 1717, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3899, keyInstructions: true)
!3899 = !{!3900, !3901, !3902, !3903, !3904, !3905}
!3900 = !DILocalVariable(name: "m", scope: !3898, file: !17, line: 1718, type: !202)
!3901 = !DILocalVariable(name: "level", scope: !3898, file: !17, line: 1719, type: !29)
!3902 = !DILocalVariable(name: "view", scope: !3898, file: !17, line: 1720, type: !3387)
!3903 = !DILocalVariable(name: "tint", scope: !3898, file: !17, line: 1721, type: !3877)
!3904 = !DILocalVariable(name: "medium", scope: !3898, file: !17, line: 1722, type: !54)
!3905 = !DILocalVariable(name: "idx", scope: !3898, file: !17, line: 1723, type: !54)
!3906 = distinct !DIAssignID()
!3907 = !DILocation(line: 0, scope: !3898)
!3908 = distinct !DIAssignID()
!3909 = !DILocation(line: 1718, column: 5, scope: !3898)
!3910 = !DILocation(line: 1719, column: 5, scope: !3898)
!3911 = !DILocation(line: 1720, column: 34, scope: !3898, atomGroup: 1, atomRank: 2)
!3912 = !DILocation(line: 1725, column: 10, scope: !3913)
!3913 = distinct !DILexicalBlock(scope: !3898, file: !17, line: 1725, column: 9)
!3914 = !DILocation(line: 1725, column: 10, scope: !3913, atomGroup: 3, atomRank: 2)
!3915 = !DILocation(line: 1725, column: 9, scope: !3913, atomGroup: 3, atomRank: 1)
!3916 = !DILocation(line: 1726, column: 13, scope: !3917)
!3917 = distinct !DILexicalBlock(scope: !3918, file: !17, line: 1726, column: 13)
!3918 = distinct !DILexicalBlock(scope: !3913, file: !17, line: 1725, column: 34)
!3919 = !DILocation(line: 1726, column: 13, scope: !3917, atomGroup: 4, atomRank: 2)
!3920 = !DILocation(line: 1726, column: 13, scope: !3917, atomGroup: 4, atomRank: 1)
!3921 = !DILocation(line: 1727, column: 38, scope: !3922)
!3922 = distinct !DILexicalBlock(scope: !3917, file: !17, line: 1726, column: 45)
!3923 = !DILocation(line: 1727, column: 31, scope: !3922)
!3924 = !DILocation(line: 1727, column: 13, scope: !3922)
!3925 = !DILocation(line: 1729, column: 17, scope: !3926)
!3926 = distinct !DILexicalBlock(scope: !3922, file: !17, line: 1729, column: 17)
!3927 = !DILocation(line: 1729, column: 25, scope: !3926)
!3928 = !DILocation(line: 1729, column: 23, scope: !3926, atomGroup: 6, atomRank: 2)
!3929 = !DILocation(line: 1729, column: 23, scope: !3926, atomGroup: 6, atomRank: 1)
!3930 = !DILocation(line: 1731, column: 13, scope: !3931)
!3931 = distinct !DILexicalBlock(scope: !3926, file: !17, line: 1729, column: 36)
!3932 = !DILocation(line: 1736, column: 13, scope: !3898, atomGroup: 9, atomRank: 3)
!3933 = !DILocation(line: 1736, column: 12, scope: !3898, atomGroup: 9, atomRank: 2)
!3934 = !DILocation(line: 1737, column: 15, scope: !3935)
!3935 = distinct !DILexicalBlock(scope: !3898, file: !17, line: 1737, column: 9)
!3936 = !DILocation(line: 1737, column: 23, scope: !3935, atomGroup: 10, atomRank: 2)
!3937 = !DILocation(line: 1737, column: 23, scope: !3935, atomGroup: 10, atomRank: 1)
!3938 = !DILocation(line: 1738, column: 9, scope: !3939)
!3939 = distinct !DILexicalBlock(scope: !3935, file: !17, line: 1737, column: 29)
!3940 = !DILocation(line: 1739, column: 31, scope: !3939)
!3941 = !DILocation(line: 1739, column: 21, scope: !3939)
!3942 = !DILocation(line: 1739, column: 9, scope: !3939)
!3943 = !DILocation(line: 1740, column: 9, scope: !3939)
!3944 = !DILocation(line: 1741, column: 9, scope: !3939)
!3945 = !DILocation(line: 1742, column: 19, scope: !3946)
!3946 = distinct !DILexicalBlock(scope: !3939, file: !17, line: 1742, column: 13)
!3947 = !DILocation(line: 1742, column: 28, scope: !3946, atomGroup: 11, atomRank: 2)
!3948 = !DILocation(line: 0, scope: !3946)
!3949 = !DILocation(line: 1748, column: 1, scope: !3898)
!3950 = !DILocation(line: 1748, column: 1, scope: !3898, atomGroup: 12, atomRank: 1)
!3951 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !17, file: !17, line: 36, type: !3952, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3952 = !DISubroutineType(types: !3953)
!3953 = !{!54, !3873}
!3954 = distinct !DISubprogram(name: "StgDepthTint_LoadParams", scope: !17, file: !17, line: 1753, type: !189, scopeLine: 1753, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3955, keyInstructions: true)
!3955 = !{!3956, !3957, !3960}
!3956 = !DILocalVariable(name: "i", scope: !3954, file: !17, line: 1754, type: !54)
!3957 = !DILocalVariable(name: "tint", scope: !3958, file: !17, line: 1757, type: !3877)
!3958 = distinct !DILexicalBlock(scope: !3959, file: !17, line: 1756, column: 29)
!3959 = distinct !DILexicalBlock(scope: !3954, file: !17, line: 1756, column: 5)
!3960 = !DILocalVariable(name: "param", scope: !3958, file: !17, line: 1758, type: !3961)
!3961 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3962, size: 32)
!3962 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgDepthTintParam", file: !138, line: 134, baseType: !3963)
!3963 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgDepthTintParam", file: !138, line: 130, size: 128, elements: !3964)
!3964 = !{!3965, !3966, !3967, !3968, !3969, !3970}
!3965 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3963, file: !138, line: 131, baseType: !54, size: 32)
!3966 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !3963, file: !138, line: 132, baseType: !22, size: 8, offset: 32)
!3967 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !3963, file: !138, line: 132, baseType: !22, size: 8, offset: 40)
!3968 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !3963, file: !138, line: 132, baseType: !22, size: 8, offset: 48)
!3969 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !3963, file: !138, line: 132, baseType: !22, size: 8, offset: 56)
!3970 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !3963, file: !138, line: 133, baseType: !3971, size: 48, offset: 64)
!3971 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 48, elements: !3972)
!3972 = !{!3385, !233}
!3973 = !DILocation(line: 0, scope: !3954)
!3974 = !DILocation(line: 1756, column: 5, scope: !3954, atomGroup: 740, atomRank: 1)
!3975 = !DILocation(line: 1757, column: 47, scope: !3958, atomGroup: 4, atomRank: 3)
!3976 = !DILocation(line: 1757, column: 46, scope: !3958, atomGroup: 4, atomRank: 2)
!3977 = !DILocation(line: 0, scope: !3958)
!3978 = !DILocation(line: 1758, column: 52, scope: !3958, atomGroup: 5, atomRank: 3)
!3979 = !DILocation(line: 1758, column: 52, scope: !3958, atomGroup: 5, atomRank: 2)
!3980 = !DILocation(line: 1760, column: 19, scope: !3981, atomGroup: 6, atomRank: 2)
!3981 = distinct !DILexicalBlock(scope: !3958, file: !17, line: 1760, column: 13)
!3982 = !DILocation(line: 0, scope: !3981)
!3983 = !DILocation(line: 1760, column: 19, scope: !3981, atomGroup: 6, atomRank: 1)
!3984 = !DILocation(line: 1761, column: 19, scope: !3985)
!3985 = distinct !DILexicalBlock(scope: !3981, file: !17, line: 1760, column: 25)
!3986 = !DILocation(line: 1761, column: 28, scope: !3985, atomGroup: 7, atomRank: 1)
!3987 = !DILocation(line: 1762, column: 27, scope: !3985, atomGroup: 8, atomRank: 1)
!3988 = !DILocation(line: 1763, column: 19, scope: !3985)
!3989 = !DILocation(line: 1763, column: 29, scope: !3985, atomGroup: 9, atomRank: 1)
!3990 = !DILocation(line: 1764, column: 19, scope: !3985)
!3991 = !DILocation(line: 1764, column: 21, scope: !3985, atomGroup: 10, atomRank: 1)
!3992 = !DILocation(line: 1765, column: 19, scope: !3985)
!3993 = !DILocation(line: 1765, column: 21, scope: !3985, atomGroup: 11, atomRank: 1)
!3994 = !DILocation(line: 1766, column: 19, scope: !3985)
!3995 = !DILocation(line: 1766, column: 21, scope: !3985, atomGroup: 12, atomRank: 1)
!3996 = !DILocation(line: 1767, column: 19, scope: !3985)
!3997 = !DILocation(line: 1767, column: 21, scope: !3985, atomGroup: 13, atomRank: 1)
!3998 = !DILocation(line: 1768, column: 19, scope: !3985)
!3999 = !DILocation(line: 1768, column: 38, scope: !3985, atomGroup: 14, atomRank: 1)
!4000 = !DILocation(line: 1769, column: 36, scope: !3985)
!4001 = !DILocation(line: 1769, column: 38, scope: !3985, atomGroup: 15, atomRank: 1)
!4002 = !DILocation(line: 1770, column: 36, scope: !3985)
!4003 = !DILocation(line: 1770, column: 38, scope: !3985, atomGroup: 16, atomRank: 1)
!4004 = !DILocation(line: 1771, column: 36, scope: !3985)
!4005 = !DILocation(line: 1771, column: 38, scope: !3985, atomGroup: 17, atomRank: 1)
!4006 = !DILocation(line: 1772, column: 13, scope: !3985)
!4007 = !DILocation(line: 1772, column: 38, scope: !3985, atomGroup: 18, atomRank: 1)
!4008 = !DILocation(line: 1773, column: 36, scope: !3985)
!4009 = !DILocation(line: 1773, column: 38, scope: !3985, atomGroup: 19, atomRank: 1)
!4010 = !DILocation(line: 1774, column: 36, scope: !3985)
!4011 = !DILocation(line: 1774, column: 38, scope: !3985, atomGroup: 20, atomRank: 1)
!4012 = !DILocation(line: 1775, column: 36, scope: !3985)
!4013 = !DILocation(line: 1775, column: 38, scope: !3985, atomGroup: 21, atomRank: 1)
!4014 = !DILocation(line: 1776, column: 13, scope: !3985)
!4015 = !DILocation(line: 1776, column: 38, scope: !3985, atomGroup: 22, atomRank: 1)
!4016 = !DILocation(line: 1777, column: 36, scope: !3985)
!4017 = !DILocation(line: 1777, column: 38, scope: !3985, atomGroup: 23, atomRank: 1)
!4018 = !DILocation(line: 1780, column: 9, scope: !3985)
!4019 = !DILocation(line: 1781, column: 36, scope: !4020)
!4020 = distinct !DILexicalBlock(scope: !3981, file: !17, line: 1780, column: 16)
!4021 = !DILocation(line: 1781, column: 42, scope: !4020, atomGroup: 26, atomRank: 2)
!4022 = !DILocation(line: 1781, column: 27, scope: !4020, atomGroup: 26, atomRank: 1)
!4023 = !DILocation(line: 1782, column: 38, scope: !4020)
!4024 = !DILocation(line: 1782, column: 44, scope: !4020)
!4025 = !DILocation(line: 1782, column: 50, scope: !4020, atomGroup: 27, atomRank: 2)
!4026 = !DILocation(line: 1782, column: 19, scope: !4020)
!4027 = !DILocation(line: 1782, column: 28, scope: !4020, atomGroup: 27, atomRank: 1)
!4028 = !DILocation(line: 1783, column: 39, scope: !4020)
!4029 = !DILocation(line: 1783, column: 45, scope: !4020)
!4030 = !DILocation(line: 1783, column: 51, scope: !4020, atomGroup: 28, atomRank: 2)
!4031 = !DILocation(line: 1783, column: 19, scope: !4020)
!4032 = !DILocation(line: 1783, column: 29, scope: !4020, atomGroup: 28, atomRank: 1)
!4033 = !DILocation(line: 1784, column: 30, scope: !4020)
!4034 = !DILocation(line: 1784, column: 23, scope: !4020)
!4035 = !DILocation(line: 1784, column: 32, scope: !4020, atomGroup: 29, atomRank: 2)
!4036 = !DILocation(line: 1784, column: 19, scope: !4020)
!4037 = !DILocation(line: 1784, column: 21, scope: !4020, atomGroup: 29, atomRank: 1)
!4038 = !DILocation(line: 1785, column: 30, scope: !4020)
!4039 = !DILocation(line: 1785, column: 23, scope: !4020)
!4040 = !DILocation(line: 1785, column: 32, scope: !4020, atomGroup: 30, atomRank: 2)
!4041 = !DILocation(line: 1785, column: 19, scope: !4020)
!4042 = !DILocation(line: 1785, column: 21, scope: !4020, atomGroup: 30, atomRank: 1)
!4043 = !DILocation(line: 1786, column: 30, scope: !4020)
!4044 = !DILocation(line: 1786, column: 23, scope: !4020)
!4045 = !DILocation(line: 1786, column: 32, scope: !4020, atomGroup: 31, atomRank: 2)
!4046 = !DILocation(line: 1786, column: 19, scope: !4020)
!4047 = !DILocation(line: 1786, column: 21, scope: !4020, atomGroup: 31, atomRank: 1)
!4048 = !DILocation(line: 1787, column: 30, scope: !4020)
!4049 = !DILocation(line: 1787, column: 23, scope: !4020)
!4050 = !DILocation(line: 1787, column: 32, scope: !4020, atomGroup: 32, atomRank: 2)
!4051 = !DILocation(line: 1787, column: 19, scope: !4020)
!4052 = !DILocation(line: 1787, column: 21, scope: !4020, atomGroup: 32, atomRank: 1)
!4053 = !DILocation(line: 1788, column: 47, scope: !4020)
!4054 = !DILocation(line: 1788, column: 40, scope: !4020, atomGroup: 33, atomRank: 3)
!4055 = !DILocation(line: 1788, column: 40, scope: !4020, atomGroup: 33, atomRank: 2)
!4056 = !DILocation(line: 1788, column: 19, scope: !4020)
!4057 = !DILocation(line: 1788, column: 38, scope: !4020, atomGroup: 33, atomRank: 1)
!4058 = !DILocation(line: 1789, column: 36, scope: !4020)
!4059 = !DILocation(line: 1789, column: 38, scope: !4020, atomGroup: 34, atomRank: 1)
!4060 = !DILocation(line: 1790, column: 40, scope: !4020)
!4061 = !DILocation(line: 1790, column: 40, scope: !4020, atomGroup: 35, atomRank: 3)
!4062 = !DILocation(line: 1790, column: 40, scope: !4020, atomGroup: 35, atomRank: 2)
!4063 = !DILocation(line: 1790, column: 36, scope: !4020)
!4064 = !DILocation(line: 1790, column: 38, scope: !4020, atomGroup: 35, atomRank: 1)
!4065 = !DILocation(line: 1791, column: 36, scope: !4020)
!4066 = !DILocation(line: 1791, column: 38, scope: !4020, atomGroup: 36, atomRank: 1)
!4067 = !DILocation(line: 1792, column: 40, scope: !4020)
!4068 = !DILocation(line: 1792, column: 40, scope: !4020, atomGroup: 37, atomRank: 3)
!4069 = !DILocation(line: 1792, column: 40, scope: !4020, atomGroup: 37, atomRank: 2)
!4070 = !DILocation(line: 1792, column: 13, scope: !4020)
!4071 = !DILocation(line: 1792, column: 38, scope: !4020, atomGroup: 37, atomRank: 1)
!4072 = !DILocation(line: 1793, column: 36, scope: !4020)
!4073 = !DILocation(line: 1793, column: 38, scope: !4020, atomGroup: 38, atomRank: 1)
!4074 = !DILocation(line: 1794, column: 40, scope: !4020)
!4075 = !DILocation(line: 1794, column: 40, scope: !4020, atomGroup: 39, atomRank: 3)
!4076 = !DILocation(line: 1794, column: 40, scope: !4020, atomGroup: 39, atomRank: 2)
!4077 = !DILocation(line: 1794, column: 36, scope: !4020)
!4078 = !DILocation(line: 1794, column: 38, scope: !4020, atomGroup: 39, atomRank: 1)
!4079 = !DILocation(line: 1795, column: 36, scope: !4020)
!4080 = !DILocation(line: 1795, column: 38, scope: !4020, atomGroup: 40, atomRank: 1)
!4081 = !DILocation(line: 1796, column: 40, scope: !4020)
!4082 = !DILocation(line: 1796, column: 40, scope: !4020, atomGroup: 41, atomRank: 3)
!4083 = !DILocation(line: 1796, column: 40, scope: !4020, atomGroup: 41, atomRank: 2)
!4084 = !DILocation(line: 1796, column: 13, scope: !4020)
!4085 = !DILocation(line: 1796, column: 38, scope: !4020, atomGroup: 41, atomRank: 1)
!4086 = !DILocation(line: 1797, column: 36, scope: !4020)
!4087 = !DILocation(line: 1797, column: 38, scope: !4020, atomGroup: 42, atomRank: 1)
!4088 = !DILocation(line: 1798, column: 40, scope: !4020)
!4089 = !DILocation(line: 1798, column: 40, scope: !4020, atomGroup: 43, atomRank: 3)
!4090 = !DILocation(line: 1798, column: 40, scope: !4020, atomGroup: 43, atomRank: 2)
!4091 = !DILocation(line: 1801, column: 42, scope: !3958)
!4092 = !DILocation(line: 1801, column: 32, scope: !3958)
!4093 = !DILocation(line: 1801, column: 9, scope: !3958)
!4094 = !DILocation(line: 1756, column: 5, scope: !3954, atomGroup: 3, atomRank: 1)
!4095 = distinct !{!4095, !4096, !4097}
!4096 = !DILocation(line: 1756, column: 5, scope: !3954)
!4097 = !DILocation(line: 1802, column: 5, scope: !3954)
!4098 = !DILocation(line: 1803, column: 1, scope: !3954, atomGroup: 47, atomRank: 1)
!4099 = !DISubprogram(name: "BtlStage_GetList40", scope: !17, file: !17, line: 37, type: !4100, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4100 = !DISubroutineType(types: !4101)
!4101 = !{!4102, !54}
!4102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3962, size: 64)
!4103 = distinct !DISubprogram(name: "ObjGlow_BuildClut", scope: !17, file: !17, line: 1806, type: !189, scopeLine: 1806, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4104, keyInstructions: true)
!4104 = !{!4105, !4106, !4107, !4108}
!4105 = !DILocalVariable(name: "clut", scope: !4103, file: !17, line: 1807, type: !39)
!4106 = !DILocalVariable(name: "alpha", scope: !4103, file: !17, line: 1808, type: !39)
!4107 = !DILocalVariable(name: "i", scope: !4103, file: !17, line: 1809, type: !54)
!4108 = !DILocalVariable(name: "e", scope: !4109, file: !17, line: 1812, type: !39)
!4109 = distinct !DILexicalBlock(scope: !4110, file: !17, line: 1811, column: 33)
!4110 = distinct !DILexicalBlock(scope: !4103, file: !17, line: 1811, column: 5)
!4111 = !DILocation(line: 1807, column: 32, scope: !4103)
!4112 = !DILocation(line: 1807, column: 42, scope: !4103)
!4113 = !DILocation(line: 1807, column: 47, scope: !4103)
!4114 = !DILocation(line: 1807, column: 47, scope: !4103, atomGroup: 1, atomRank: 2)
!4115 = !DILocation(line: 0, scope: !4103)
!4116 = !DILocation(line: 1808, column: 43, scope: !4103)
!4117 = !DILocation(line: 1811, column: 5, scope: !4103, atomGroup: 742, atomRank: 1)
!4118 = !DILocation(line: 1812, column: 46, scope: !4109)
!4119 = !DILocation(line: 1812, column: 67, scope: !4109)
!4120 = !DILocation(line: 1812, column: 54, scope: !4109)
!4121 = !DILocation(line: 1812, column: 89, scope: !4109)
!4122 = !DILocation(line: 1812, column: 73, scope: !4109)
!4123 = !DILocation(line: 1812, column: 96, scope: !4109)
!4124 = !DILocation(line: 1812, column: 38, scope: !4109, atomGroup: 6, atomRank: 2)
!4125 = !DILocation(line: 0, scope: !4109)
!4126 = !DILocation(line: 1814, column: 14, scope: !4109, atomGroup: 7, atomRank: 1)
!4127 = !DILocation(line: 1815, column: 9, scope: !4109)
!4128 = !DILocation(line: 1815, column: 14, scope: !4109, atomGroup: 8, atomRank: 1)
!4129 = !DILocation(line: 1816, column: 9, scope: !4109)
!4130 = !DILocation(line: 1816, column: 14, scope: !4109, atomGroup: 9, atomRank: 1)
!4131 = !DILocation(line: 1817, column: 16, scope: !4109)
!4132 = !DILocation(line: 1817, column: 16, scope: !4109, atomGroup: 10, atomRank: 2)
!4133 = !DILocation(line: 1817, column: 9, scope: !4109)
!4134 = !DILocation(line: 1817, column: 14, scope: !4109, atomGroup: 10, atomRank: 1)
!4135 = !DILocation(line: 1811, column: 29, scope: !4110, atomGroup: 11, atomRank: 2)
!4136 = !DILocation(line: 1811, column: 19, scope: !4110, atomGroup: 4, atomRank: 1)
!4137 = !DILocation(line: 1811, column: 5, scope: !4103, atomGroup: 5, atomRank: 1)
!4138 = distinct !{!4138, !4139, !4140}
!4139 = !DILocation(line: 1811, column: 5, scope: !4103)
!4140 = !DILocation(line: 1818, column: 5, scope: !4103)
!4141 = !DILocation(line: 1819, column: 1, scope: !4103, atomGroup: 13, atomRank: 1)
!4142 = distinct !DISubprogram(name: "ObjGlow_Init", scope: !17, file: !17, line: 1822, type: !189, scopeLine: 1822, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4143 = !DILocation(line: 1823, column: 16, scope: !4142, atomGroup: 1, atomRank: 3)
!4144 = !DILocation(line: 1823, column: 16, scope: !4142, atomGroup: 1, atomRank: 2)
!4145 = !DILocation(line: 1823, column: 14, scope: !4142, atomGroup: 1, atomRank: 1)
!4146 = !DILocation(line: 1824, column: 5, scope: !4142)
!4147 = !DILocation(line: 1825, column: 25, scope: !4142)
!4148 = !DILocation(line: 1825, column: 35, scope: !4142)
!4149 = !DILocation(line: 1825, column: 24, scope: !4142)
!4150 = !DILocation(line: 1825, column: 5, scope: !4142)
!4151 = !DILocation(line: 1826, column: 25, scope: !4142)
!4152 = !DILocation(line: 1826, column: 24, scope: !4142)
!4153 = !DILocation(line: 1826, column: 5, scope: !4142)
!4154 = !DILocation(line: 1827, column: 22, scope: !4142)
!4155 = !DILocation(line: 1827, column: 32, scope: !4142)
!4156 = !DILocation(line: 1827, column: 46, scope: !4142)
!4157 = !DILocation(line: 1827, column: 22, scope: !4142, atomGroup: 2, atomRank: 2)
!4158 = !DILocation(line: 1827, column: 15, scope: !4142)
!4159 = !DILocation(line: 1827, column: 19, scope: !4142, atomGroup: 2, atomRank: 1)
!4160 = !DILocation(line: 1828, column: 5, scope: !4142)
!4161 = !DILocation(line: 1828, column: 15, scope: !4142)
!4162 = !DILocation(line: 1828, column: 21, scope: !4142)
!4163 = !DILocation(line: 1828, column: 21, scope: !4142, atomGroup: 3, atomRank: 2)
!4164 = !DILocation(line: 1828, column: 21, scope: !4142, atomGroup: 3, atomRank: 1)
!4165 = !DILocation(line: 1829, column: 22, scope: !4142)
!4166 = !DILocation(line: 1829, column: 32, scope: !4142)
!4167 = !DILocation(line: 1829, column: 46, scope: !4142)
!4168 = !DILocation(line: 1829, column: 22, scope: !4142, atomGroup: 4, atomRank: 2)
!4169 = !DILocation(line: 1829, column: 15, scope: !4142)
!4170 = !DILocation(line: 1829, column: 19, scope: !4142, atomGroup: 4, atomRank: 1)
!4171 = !DILocation(line: 1807, column: 32, scope: !4103, inlinedAt: !4172)
!4172 = distinct !DILocation(line: 1830, column: 5, scope: !4142)
!4173 = !DILocation(line: 1807, column: 42, scope: !4103, inlinedAt: !4172)
!4174 = !DILocation(line: 1807, column: 47, scope: !4103, inlinedAt: !4172)
!4175 = !DILocation(line: 1807, column: 47, scope: !4103, inlinedAt: !4172, atomGroup: 1, atomRank: 2)
!4176 = !DILocation(line: 0, scope: !4103, inlinedAt: !4172)
!4177 = !DILocation(line: 1808, column: 43, scope: !4103, inlinedAt: !4172)
!4178 = !DILocation(line: 1811, column: 5, scope: !4103, inlinedAt: !4172, atomGroup: 742, atomRank: 1)
!4179 = !DILocation(line: 1812, column: 46, scope: !4109, inlinedAt: !4172)
!4180 = !DILocation(line: 1812, column: 67, scope: !4109, inlinedAt: !4172)
!4181 = !DILocation(line: 1812, column: 54, scope: !4109, inlinedAt: !4172)
!4182 = !DILocation(line: 1812, column: 89, scope: !4109, inlinedAt: !4172)
!4183 = !DILocation(line: 1812, column: 73, scope: !4109, inlinedAt: !4172)
!4184 = !DILocation(line: 1812, column: 96, scope: !4109, inlinedAt: !4172)
!4185 = !DILocation(line: 1812, column: 38, scope: !4109, inlinedAt: !4172, atomGroup: 6, atomRank: 2)
!4186 = !DILocation(line: 0, scope: !4109, inlinedAt: !4172)
!4187 = !DILocation(line: 1814, column: 14, scope: !4109, inlinedAt: !4172, atomGroup: 7, atomRank: 1)
!4188 = !DILocation(line: 1815, column: 9, scope: !4109, inlinedAt: !4172)
!4189 = !DILocation(line: 1815, column: 14, scope: !4109, inlinedAt: !4172, atomGroup: 8, atomRank: 1)
!4190 = !DILocation(line: 1816, column: 9, scope: !4109, inlinedAt: !4172)
!4191 = !DILocation(line: 1816, column: 14, scope: !4109, inlinedAt: !4172, atomGroup: 9, atomRank: 1)
!4192 = !DILocation(line: 1817, column: 16, scope: !4109, inlinedAt: !4172)
!4193 = !DILocation(line: 1817, column: 16, scope: !4109, inlinedAt: !4172, atomGroup: 10, atomRank: 2)
!4194 = !DILocation(line: 1817, column: 9, scope: !4109, inlinedAt: !4172)
!4195 = !DILocation(line: 1817, column: 14, scope: !4109, inlinedAt: !4172, atomGroup: 10, atomRank: 1)
!4196 = !DILocation(line: 1811, column: 29, scope: !4110, inlinedAt: !4172, atomGroup: 11, atomRank: 2)
!4197 = !DILocation(line: 1811, column: 19, scope: !4110, inlinedAt: !4172, atomGroup: 4, atomRank: 1)
!4198 = !DILocation(line: 1811, column: 5, scope: !4103, inlinedAt: !4172, atomGroup: 5, atomRank: 1)
!4199 = distinct !{!4199, !4200, !4201}
!4200 = !DILocation(line: 1811, column: 5, scope: !4103, inlinedAt: !4172)
!4201 = !DILocation(line: 1818, column: 5, scope: !4103, inlinedAt: !4172)
!4202 = !DILocation(line: 1831, column: 1, scope: !4142, atomGroup: 5, atomRank: 1)
!4203 = distinct !DISubprogram(name: "ObjGlow_Term", scope: !17, file: !17, line: 1834, type: !189, scopeLine: 1834, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4204 = !DILocation(line: 1835, column: 15, scope: !4203)
!4205 = !DILocation(line: 1835, column: 5, scope: !4203)
!4206 = !DILocation(line: 1836, column: 14, scope: !4203, atomGroup: 1, atomRank: 1)
!4207 = !DILocation(line: 1837, column: 1, scope: !4203, atomGroup: 2, atomRank: 1)
!4208 = distinct !DISubprogram(name: "ObjGlow_SetAlphaTable", scope: !17, file: !17, line: 1840, type: !4209, scopeLine: 1840, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4217, keyInstructions: true)
!4209 = !DISubroutineType(types: !4210)
!4210 = !{null, !4211}
!4211 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4212, size: 64)
!4212 = !DIDerivedType(tag: DW_TAG_typedef, name: "ObjGlowTable", file: !138, line: 139, baseType: !4213)
!4213 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ObjGlowTable", file: !138, line: 137, size: 2048, elements: !4214)
!4214 = !{!4215}
!4215 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !4213, file: !138, line: 138, baseType: !4216, size: 2048)
!4216 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 2048, elements: !3702)
!4217 = !{!4218}
!4218 = !DILocalVariable(name: "table", arg: 1, scope: !4208, file: !17, line: 1840, type: !4211)
!4219 = !DILocation(line: 0, scope: !4208)
!4220 = !DILocation(line: 1841, column: 5, scope: !4208)
!4221 = !DILocation(line: 1841, column: 15, scope: !4208)
!4222 = !DILocation(line: 1841, column: 23, scope: !4208, atomGroup: 1, atomRank: 1)
!4223 = !DILocation(line: 1842, column: 1, scope: !4208, atomGroup: 2, atomRank: 1)
!4224 = distinct !DISubprogram(name: "ObjGlow_Draw", scope: !17, file: !17, line: 1845, type: !189, scopeLine: 1845, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4225 = !DILocation(line: 1807, column: 32, scope: !4103, inlinedAt: !4226)
!4226 = distinct !DILocation(line: 1846, column: 5, scope: !4224)
!4227 = !DILocation(line: 1807, column: 42, scope: !4103, inlinedAt: !4226)
!4228 = !DILocation(line: 1807, column: 47, scope: !4103, inlinedAt: !4226)
!4229 = !DILocation(line: 1807, column: 47, scope: !4103, inlinedAt: !4226, atomGroup: 1, atomRank: 2)
!4230 = !DILocation(line: 0, scope: !4103, inlinedAt: !4226)
!4231 = !DILocation(line: 1808, column: 43, scope: !4103, inlinedAt: !4226)
!4232 = !DILocation(line: 1811, column: 5, scope: !4103, inlinedAt: !4226, atomGroup: 742, atomRank: 1)
!4233 = !DILocation(line: 1812, column: 46, scope: !4109, inlinedAt: !4226)
!4234 = !DILocation(line: 1812, column: 67, scope: !4109, inlinedAt: !4226)
!4235 = !DILocation(line: 1812, column: 54, scope: !4109, inlinedAt: !4226)
!4236 = !DILocation(line: 1812, column: 89, scope: !4109, inlinedAt: !4226)
!4237 = !DILocation(line: 1812, column: 73, scope: !4109, inlinedAt: !4226)
!4238 = !DILocation(line: 1812, column: 96, scope: !4109, inlinedAt: !4226)
!4239 = !DILocation(line: 1812, column: 38, scope: !4109, inlinedAt: !4226, atomGroup: 6, atomRank: 2)
!4240 = !DILocation(line: 0, scope: !4109, inlinedAt: !4226)
!4241 = !DILocation(line: 1814, column: 14, scope: !4109, inlinedAt: !4226, atomGroup: 7, atomRank: 1)
!4242 = !DILocation(line: 1815, column: 9, scope: !4109, inlinedAt: !4226)
!4243 = !DILocation(line: 1815, column: 14, scope: !4109, inlinedAt: !4226, atomGroup: 8, atomRank: 1)
!4244 = !DILocation(line: 1816, column: 9, scope: !4109, inlinedAt: !4226)
!4245 = !DILocation(line: 1816, column: 14, scope: !4109, inlinedAt: !4226, atomGroup: 9, atomRank: 1)
!4246 = !DILocation(line: 1817, column: 16, scope: !4109, inlinedAt: !4226)
!4247 = !DILocation(line: 1817, column: 16, scope: !4109, inlinedAt: !4226, atomGroup: 10, atomRank: 2)
!4248 = !DILocation(line: 1817, column: 9, scope: !4109, inlinedAt: !4226)
!4249 = !DILocation(line: 1817, column: 14, scope: !4109, inlinedAt: !4226, atomGroup: 10, atomRank: 1)
!4250 = !DILocation(line: 1811, column: 29, scope: !4110, inlinedAt: !4226, atomGroup: 11, atomRank: 2)
!4251 = !DILocation(line: 1811, column: 19, scope: !4110, inlinedAt: !4226, atomGroup: 4, atomRank: 1)
!4252 = !DILocation(line: 1811, column: 5, scope: !4103, inlinedAt: !4226, atomGroup: 5, atomRank: 1)
!4253 = distinct !{!4253, !4254, !4255}
!4254 = !DILocation(line: 1811, column: 5, scope: !4103, inlinedAt: !4226)
!4255 = !DILocation(line: 1818, column: 5, scope: !4103, inlinedAt: !4226)
!4256 = !DILocation(line: 1847, column: 17, scope: !4224)
!4257 = !DILocation(line: 1847, column: 27, scope: !4224)
!4258 = !DILocation(line: 1847, column: 32, scope: !4224)
!4259 = !DILocation(line: 1847, column: 5, scope: !4224)
!4260 = !DILocation(line: 1848, column: 5, scope: !4224)
!4261 = !DILocation(line: 1849, column: 24, scope: !4224)
!4262 = !DILocation(line: 1849, column: 30, scope: !4224)
!4263 = !DILocation(line: 1849, column: 18, scope: !4224)
!4264 = !DILocation(line: 1849, column: 5, scope: !4224)
!4265 = !DILocation(line: 1850, column: 38, scope: !4224)
!4266 = !DILocation(line: 1850, column: 48, scope: !4224)
!4267 = !DILocation(line: 1850, column: 53, scope: !4224)
!4268 = !DILocation(line: 1850, column: 5, scope: !4224)
!4269 = !DILocation(line: 1851, column: 24, scope: !4224)
!4270 = !DILocation(line: 1851, column: 30, scope: !4224)
!4271 = !DILocation(line: 1851, column: 18, scope: !4224)
!4272 = !DILocation(line: 1851, column: 5, scope: !4224)
!4273 = !DILocation(line: 1852, column: 5, scope: !4224)
!4274 = !DILocation(line: 1853, column: 1, scope: !4224, atomGroup: 1, atomRank: 1)
!4275 = distinct !DISubprogram(name: "GfxPost_InitNop", scope: !17, file: !17, line: 1856, type: !189, scopeLine: 1856, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4276 = !DILocation(line: 1857, column: 1, scope: !4275, atomGroup: 1, atomRank: 1)
!4277 = distinct !DISubprogram(name: "GfxPost_TermNop", scope: !17, file: !17, line: 1860, type: !189, scopeLine: 1860, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4278 = !DILocation(line: 1861, column: 1, scope: !4277, atomGroup: 1, atomRank: 1)
!4279 = distinct !DISubprogram(name: "GfxPost_Nop106C70", scope: !17, file: !17, line: 1864, type: !189, scopeLine: 1864, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4280 = !DILocation(line: 1865, column: 1, scope: !4279, atomGroup: 1, atomRank: 1)
!4281 = distinct !DISubprogram(name: "GfxPost_Stub106C78", scope: !17, file: !17, line: 1868, type: !186, scopeLine: 1868, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4282 = !DILocation(line: 1869, column: 5, scope: !4281, atomGroup: 1, atomRank: 1)
!4283 = distinct !DISubprogram(name: "GfxPostQuad_SetColor", scope: !17, file: !17, line: 1873, type: !4284, scopeLine: 1873, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4286, keyInstructions: true)
!4284 = !DISubroutineType(types: !4285)
!4285 = !{null, !2284, !54, !54, !54, !54}
!4286 = !{!4287, !4288, !4289, !4290, !4291}
!4287 = !DILocalVariable(name: "q", arg: 1, scope: !4283, file: !17, line: 1873, type: !2284)
!4288 = !DILocalVariable(name: "r", arg: 2, scope: !4283, file: !17, line: 1873, type: !54)
!4289 = !DILocalVariable(name: "g", arg: 3, scope: !4283, file: !17, line: 1873, type: !54)
!4290 = !DILocalVariable(name: "b", arg: 4, scope: !4283, file: !17, line: 1873, type: !54)
!4291 = !DILocalVariable(name: "a", arg: 5, scope: !4283, file: !17, line: 1873, type: !54)
!4292 = !DILocation(line: 0, scope: !4283)
!4293 = !DILocation(line: 1874, column: 10, scope: !4283, atomGroup: 1, atomRank: 1)
!4294 = !DILocation(line: 1875, column: 8, scope: !4283)
!4295 = !DILocation(line: 1875, column: 10, scope: !4283, atomGroup: 2, atomRank: 1)
!4296 = !DILocation(line: 1876, column: 8, scope: !4283)
!4297 = !DILocation(line: 1876, column: 10, scope: !4283, atomGroup: 3, atomRank: 1)
!4298 = !DILocation(line: 1877, column: 8, scope: !4283)
!4299 = !DILocation(line: 1877, column: 10, scope: !4283, atomGroup: 4, atomRank: 1)
!4300 = !DILocation(line: 1878, column: 1, scope: !4283, atomGroup: 5, atomRank: 1)
