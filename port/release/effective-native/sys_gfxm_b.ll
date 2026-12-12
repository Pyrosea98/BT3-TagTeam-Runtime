; ModuleID = '/src/port/build/gen/src/src/sys/gfxm_b.c'
source_filename = "/src/port/build/gen/src/src/sys/gfxm_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.GfxLensWork = type { [8 x %struct.GfxLens], i32, [3 x i32] }
%struct.GfxLens = type { %struct.Vec4, i32, i32, i32, float, i32, i32, [2 x i32] }
%struct.Vec4 = type { float, float, float, float }
%struct.GfxClutWork = type { [1168 x i8], i32, [4 x i32], [4 x i32], i16, [10 x i8] }
%struct.GfxPostQuad = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.GfxWaterLayer = type { float, float, float, float, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }

@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@gGfxLens = external global %struct.GfxLensWork, align 4
@__const.GfxLens_DrawAll.offs = private unnamed_addr constant [7 x [4 x float]] [[4 x float] [float -1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float -1.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] zeroinitializer, [4 x float] [float -1.000000e+00, float -1.000000e+00, float 0.000000e+00, float 0.000000e+00], [4 x float] [float 1.000000e+00, float 1.000000e+00, float 0.000000e+00, float 0.000000e+00]], align 16
@gBtlCam = external local_unnamed_addr global i32, align 4
@__const.GfxAlphaKey_BuildClut.rgb = private unnamed_addr constant [33 x i8] c"??\FF\80\00\FF\FF\FF \FF\00\00\00\FF\00T\FD\FF\FF\00\FF@\00\FF\FF\FF \FF\FF*\FF\FF4", align 16
@gGfxAlphaKey = external local_unnamed_addr global i32, align 4
@gGfxWater = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gGfxDepthFog = external global %struct.GfxClutWork, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_DrawDepthClut(i32 noundef %0, i32 noundef %1, i32 noundef %2, i64 noundef %3) local_unnamed_addr #0 !dbg !53 {
  %5 = alloca %struct.GfxPostQuad, align 4, !DIAssignID !96
    #dbg_assign(i1 poison, !62, !DIExpression(), !96, ptr %5, !DIExpression(), !97)
    #dbg_value(i32 %0, !58, !DIExpression(), !97)
    #dbg_value(i32 %1, !59, !DIExpression(), !97)
    #dbg_value(i32 %2, !60, !DIExpression(), !97)
    #dbg_value(i64 %3, !61, !DIExpression(), !97)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !98
    #dbg_value(i32 32, !90, !DIExpression(), !97)
    #dbg_value(i32 32, !91, !DIExpression(), !97)
    #dbg_value(i32 0, !92, !DIExpression(), !97)
    #dbg_value(i32 0, !93, !DIExpression(), !97)
    #dbg_value(i32 448, !94, !DIExpression(), !97)
    #dbg_value(i32 16, !95, !DIExpression(), !97)
  %6 = tail call ptr @Dma_BeginDirect() #12, !dbg !99
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !100
    #dbg_value(ptr addrspace(271) %7, !84, !DIExpression(), !97)
  store i64 1152921504606879752, ptr addrspace(271) %7, align 8, !dbg !101
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !102
  store i64 14, ptr addrspace(271) %8, align 8, !dbg !103
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !104
    #dbg_value(ptr addrspace(271) %9, !84, !DIExpression(), !97)
    #dbg_value(i32 65448, !87, !DIExpression(), !97)
  %10 = icmp eq i32 %0, 0, !dbg !105
  %11 = select i1 %10, i64 196608, i64 458752
  %12 = select i1 %10, i64 0, i64 281097019588608
  store i64 %11, ptr addrspace(271) %9, align 8, !dbg !107
    #dbg_value(i64 %12, !87, !DIExpression(), !97)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !108
  store i64 71, ptr addrspace(271) %13, align 8, !dbg !109
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !110
    #dbg_value(ptr addrspace(271) %14, !84, !DIExpression(), !97)
  store i64 %3, ptr addrspace(271) %14, align 8, !dbg !111
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !112
  store i64 66, ptr addrspace(271) %15, align 8, !dbg !113
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !114
    #dbg_value(ptr addrspace(271) %16, !84, !DIExpression(), !97)
  store i64 0, ptr addrspace(271) %16, align 8, !dbg !115
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !116
  store i64 63, ptr addrspace(271) %17, align 8, !dbg !117
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !118
    #dbg_value(ptr addrspace(271) %18, !84, !DIExpression(), !97)
  store i64 549755813888, ptr addrspace(271) %18, align 8, !dbg !119
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !120
  store i64 59, ptr addrspace(271) %19, align 8, !dbg !121
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !122
    #dbg_value(ptr addrspace(271) %20, !84, !DIExpression(), !97)
  store i64 0, ptr addrspace(271) %20, align 8, !dbg !123
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 88, !dbg !124
  store i64 20, ptr addrspace(271) %21, align 8, !dbg !125
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 96, !dbg !126
    #dbg_value(ptr addrspace(271) %22, !84, !DIExpression(), !97)
  %23 = or i32 %1, 632422400, !dbg !127
  %24 = zext i32 %23 to i64, !dbg !128
  %25 = zext i32 %2 to i64, !dbg !129
  %26 = shl i64 %25, 37, !dbg !130
  %27 = or disjoint i64 %26, %24, !dbg !131
  %28 = or i64 %27, 2305843070416977920, !dbg !132
  store i64 %28, ptr addrspace(271) %22, align 8, !dbg !133
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 104, !dbg !134
  store i64 6, ptr addrspace(271) %29, align 8, !dbg !135
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 112, !dbg !136
    #dbg_value(ptr addrspace(271) %30, !84, !DIExpression(), !97)
  store i64 342, ptr addrspace(271) %30, align 8, !dbg !137
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 120, !dbg !138
  store i64 0, ptr addrspace(271) %31, align 8, !dbg !139
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 128, !dbg !140
    #dbg_value(ptr addrspace(271) %32, !84, !DIExpression(), !97)
  store i64 4575657223564329088, ptr addrspace(271) %32, align 8, !dbg !141
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 136, !dbg !142
  store i64 1, ptr addrspace(271) %33, align 8, !dbg !143
    #dbg_value(ptr addrspace(271) %7, !84, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !97)
    #dbg_value(ptr addrspace(271) %7, !86, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !97)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !144
    #dbg_value(ptr addrspace(271) %34, !84, !DIExpression(), !97)
    #dbg_value(i32 0, !88, !DIExpression(), !97)
    #dbg_value(i32 0, !93, !DIExpression(), !97)
    #dbg_value(i32 0, !92, !DIExpression(), !97)
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 32
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 36
  %37 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %38 = getelementptr inbounds nuw i8, ptr %5, i64 20
  %39 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %40 = getelementptr inbounds nuw i8, ptr %5, i64 44
  %41 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %42 = getelementptr inbounds nuw i8, ptr %5, i64 28
  br label %43, !dbg !145

43:                                               ; preds = %4, %43
  %44 = phi ptr addrspace(271) [ %34, %4 ], [ %79, %43 ]
  %45 = phi i32 [ 0, %4 ], [ %47, %43 ]
  %46 = phi i32 [ 0, %4 ], [ %80, %43 ]
    #dbg_value(ptr addrspace(271) %44, !84, !DIExpression(), !97)
    #dbg_value(i32 %45, !93, !DIExpression(), !97)
    #dbg_value(i32 %45, !92, !DIExpression(), !97)
    #dbg_value(i32 %46, !88, !DIExpression(), !97)
  %47 = add nuw nsw i32 %45, 32, !dbg !146
    #dbg_value(i32 %47, !89, !DIExpression(), !97)
  %48 = trunc i32 %45 to i16, !dbg !149
  %49 = trunc i32 %47 to i16, !dbg !150
  call void @GfxPostQuad_Set(ptr noundef nonnull %5, i32 noundef 1792, i32 noundef 1824, i16 noundef %48, i16 noundef 0, i16 noundef %49, i16 noundef 448, i32 noundef %45, i32 noundef 0, i32 noundef 32, i32 noundef 448, i16 noundef 1) #12, !dbg !151
  %50 = load i32, ptr %35, align 4, !dbg !152
  %51 = sext i32 %50 to i64, !dbg !153
  %52 = load i32, ptr %36, align 4, !dbg !154
  %53 = sext i32 %52 to i64, !dbg !155
  %54 = shl nsw i64 %53, 16, !dbg !156
  %55 = or i64 %54, %51, !dbg !157
  store i64 %55, ptr addrspace(271) %44, align 8, !dbg !158
  %56 = load i32, ptr %37, align 4, !dbg !159
  %57 = sext i32 %56 to i64, !dbg !160
  %58 = load i32, ptr %38, align 4, !dbg !161
  %59 = sext i32 %58 to i64, !dbg !162
  %60 = shl nsw i64 %59, 16, !dbg !163
  %61 = or i64 %60, %57, !dbg !164
  %62 = or i64 %61, %12, !dbg !164
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !165
  store i64 %62, ptr addrspace(271) %63, align 8, !dbg !166
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !167
    #dbg_value(ptr addrspace(271) %64, !84, !DIExpression(), !97)
  %65 = load i32, ptr %39, align 4, !dbg !168
  %66 = sext i32 %65 to i64, !dbg !169
  %67 = load i32, ptr %40, align 4, !dbg !170
  %68 = sext i32 %67 to i64, !dbg !171
  %69 = shl nsw i64 %68, 16, !dbg !172
  %70 = or i64 %69, %66, !dbg !173
  store i64 %70, ptr addrspace(271) %64, align 8, !dbg !174
  %71 = load i32, ptr %41, align 4, !dbg !175
  %72 = sext i32 %71 to i64, !dbg !176
  %73 = load i32, ptr %42, align 4, !dbg !177
  %74 = sext i32 %73 to i64, !dbg !178
  %75 = shl nsw i64 %74, 16, !dbg !179
  %76 = or i64 %75, %72, !dbg !180
  %77 = or i64 %76, %12, !dbg !180
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !181
  store i64 %77, ptr addrspace(271) %78, align 8, !dbg !182
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !183
    #dbg_value(ptr addrspace(271) %79, !84, !DIExpression(), !97)
    #dbg_value(i32 %47, !92, !DIExpression(), !97)
    #dbg_value(i32 %47, !93, !DIExpression(), !97)
  %80 = add nuw nsw i32 %46, 1, !dbg !184
    #dbg_value(i32 %80, !88, !DIExpression(), !97)
  %81 = icmp eq i32 %80, 16, !dbg !185
  br i1 %81, label %82, label %43, !dbg !186, !llvm.loop !187

82:                                               ; preds = %43
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !190
    #dbg_value(ptr addrspace(271) %83, !84, !DIExpression(), !97)
    #dbg_value(ptr addrspace(271) %83, !86, !DIExpression(), !97)
  store i64 4899916394579132432, ptr addrspace(271) %83, align 8, !dbg !191
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !192
  store i64 21331, ptr addrspace(271) %84, align 8, !dbg !193
  %85 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !194
  call void @Dma_EndDirect(ptr noundef %85) #12, !dbg !195
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !196
  ret void, !dbg !197
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !198 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !203 dso_local void @GfxPostQuad_Set(ptr noundef, i32 noundef, i32 noundef, i16 noundef, i16 noundef, i16 noundef, i16 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i16 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !209 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_CopyAlphaToDepth() local_unnamed_addr #0 !dbg !212 {
  %1 = alloca %struct.GfxPostQuad, align 4, !DIAssignID !227
    #dbg_assign(i1 poison, !216, !DIExpression(), !227, ptr %1, !DIExpression(), !228)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #11, !dbg !229
    #dbg_value(i32 32, !221, !DIExpression(), !228)
    #dbg_value(i32 32, !222, !DIExpression(), !228)
    #dbg_value(i32 0, !223, !DIExpression(), !228)
    #dbg_value(i32 0, !224, !DIExpression(), !228)
    #dbg_value(i32 448, !225, !DIExpression(), !228)
    #dbg_value(i32 16, !226, !DIExpression(), !228)
  %2 = tail call ptr @Dma_BeginDirect() #12, !dbg !230
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !231
    #dbg_value(ptr addrspace(271) %3, !217, !DIExpression(), !228)
  store i64 1152921504606879753, ptr addrspace(271) %3, align 8, !dbg !232
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !233
  store i64 14, ptr addrspace(271) %4, align 8, !dbg !234
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !235
    #dbg_value(ptr addrspace(271) %5, !217, !DIExpression(), !228)
  store i64 72057589743485152, ptr addrspace(271) %5, align 8, !dbg !236
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !237
  store i64 76, ptr addrspace(271) %6, align 8, !dbg !238
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !239
    #dbg_value(ptr addrspace(271) %7, !217, !DIExpression(), !228)
  store i64 5117051104, ptr addrspace(271) %7, align 8, !dbg !240
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !241
  store i64 78, ptr addrspace(271) %8, align 8, !dbg !242
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !243
    #dbg_value(ptr addrspace(271) %9, !217, !DIExpression(), !228)
  store i64 196608, ptr addrspace(271) %9, align 8, !dbg !244
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !245
  store i64 71, ptr addrspace(271) %10, align 8, !dbg !246
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !247
    #dbg_value(ptr addrspace(271) %11, !217, !DIExpression(), !228)
  store i64 549755813956, ptr addrspace(271) %11, align 8, !dbg !248
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !249
  store i64 66, ptr addrspace(271) %12, align 8, !dbg !250
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !251
    #dbg_value(ptr addrspace(271) %13, !217, !DIExpression(), !228)
  store i64 0, ptr addrspace(271) %13, align 8, !dbg !252
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !253
  store i64 20, ptr addrspace(271) %14, align 8, !dbg !254
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !255
    #dbg_value(ptr addrspace(271) %15, !217, !DIExpression(), !228)
  store i64 0, ptr addrspace(271) %15, align 8, !dbg !256
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !257
  store i64 63, ptr addrspace(271) %16, align 8, !dbg !258
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !259
    #dbg_value(ptr addrspace(271) %17, !217, !DIExpression(), !228)
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !260
  %19 = and i32 %18, 1, !dbg !261
  %20 = icmp eq i32 %19, 0, !dbg !262
  %21 = select i1 %20, i64 61807398400, i64 61807394816, !dbg !263
  store i64 %21, ptr addrspace(271) %17, align 8, !dbg !264
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !265
  store i64 6, ptr addrspace(271) %22, align 8, !dbg !266
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !267
    #dbg_value(ptr addrspace(271) %23, !217, !DIExpression(), !228)
  store i64 342, ptr addrspace(271) %23, align 8, !dbg !268
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 136, !dbg !269
  store i64 0, ptr addrspace(271) %24, align 8, !dbg !270
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !271
    #dbg_value(ptr addrspace(271) %25, !217, !DIExpression(), !228)
  store i64 4575657223564329088, ptr addrspace(271) %25, align 8, !dbg !272
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152, !dbg !273
  store i64 1, ptr addrspace(271) %26, align 8, !dbg !274
    #dbg_value(ptr addrspace(271) %3, !217, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !228)
    #dbg_value(ptr addrspace(271) %3, !218, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !228)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !275
    #dbg_value(ptr addrspace(271) %27, !217, !DIExpression(), !228)
    #dbg_value(i32 0, !219, !DIExpression(), !228)
    #dbg_value(i32 0, !224, !DIExpression(), !228)
    #dbg_value(i32 0, !223, !DIExpression(), !228)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 36
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 28
  br label %36, !dbg !276

36:                                               ; preds = %0, %36
  %37 = phi ptr addrspace(271) [ %27, %0 ], [ %70, %36 ]
  %38 = phi i32 [ 0, %0 ], [ %71, %36 ]
  %39 = phi i32 [ 0, %0 ], [ %40, %36 ]
    #dbg_value(ptr addrspace(271) %37, !217, !DIExpression(), !228)
    #dbg_value(i32 %38, !219, !DIExpression(), !228)
    #dbg_value(i32 %39, !224, !DIExpression(), !228)
    #dbg_value(i32 %39, !223, !DIExpression(), !228)
  %40 = add nuw nsw i32 %39, 32, !dbg !277
    #dbg_value(i32 %40, !220, !DIExpression(), !228)
  %41 = trunc i32 %39 to i16, !dbg !280
  %42 = trunc i32 %40 to i16, !dbg !281
  call void @GfxPostQuad_Set(ptr noundef nonnull %1, i32 noundef 1792, i32 noundef 1824, i16 noundef %41, i16 noundef 0, i16 noundef %42, i16 noundef 448, i32 noundef %39, i32 noundef 0, i32 noundef 32, i32 noundef 448, i16 noundef 1) #12, !dbg !282
  %43 = load i32, ptr %28, align 4, !dbg !283
  %44 = sext i32 %43 to i64, !dbg !284
  %45 = load i32, ptr %29, align 4, !dbg !285
  %46 = sext i32 %45 to i64, !dbg !286
  %47 = shl nsw i64 %46, 16, !dbg !287
  %48 = or i64 %47, %44, !dbg !288
  store i64 %48, ptr addrspace(271) %37, align 8, !dbg !289
  %49 = load i32, ptr %30, align 4, !dbg !290
  %50 = sext i32 %49 to i64, !dbg !291
  %51 = load i32, ptr %31, align 4, !dbg !292
  %52 = sext i32 %51 to i64, !dbg !293
  %53 = shl nsw i64 %52, 16, !dbg !294
  %54 = or i64 %53, %50, !dbg !295
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8, !dbg !296
  store i64 %54, ptr addrspace(271) %55, align 8, !dbg !297
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 16, !dbg !298
    #dbg_value(ptr addrspace(271) %56, !217, !DIExpression(), !228)
  %57 = load i32, ptr %32, align 4, !dbg !299
  %58 = sext i32 %57 to i64, !dbg !300
  %59 = load i32, ptr %33, align 4, !dbg !301
  %60 = sext i32 %59 to i64, !dbg !302
  %61 = shl nsw i64 %60, 16, !dbg !303
  %62 = or i64 %61, %58, !dbg !304
  store i64 %62, ptr addrspace(271) %56, align 8, !dbg !305
  %63 = load i32, ptr %34, align 4, !dbg !306
  %64 = sext i32 %63 to i64, !dbg !307
  %65 = load i32, ptr %35, align 4, !dbg !308
  %66 = sext i32 %65 to i64, !dbg !309
  %67 = shl nsw i64 %66, 16, !dbg !310
  %68 = or i64 %67, %64, !dbg !311
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 24, !dbg !312
  store i64 %68, ptr addrspace(271) %69, align 8, !dbg !313
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 32, !dbg !314
    #dbg_value(ptr addrspace(271) %70, !217, !DIExpression(), !228)
    #dbg_value(i32 %40, !223, !DIExpression(), !228)
    #dbg_value(i32 %40, !224, !DIExpression(), !228)
  %71 = add nuw nsw i32 %38, 1, !dbg !315
    #dbg_value(i32 %71, !219, !DIExpression(), !228)
  %72 = icmp eq i32 %71, 16, !dbg !316
  br i1 %72, label %73, label %36, !dbg !317, !llvm.loop !318

73:                                               ; preds = %36
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !321
    #dbg_value(ptr addrspace(271) %74, !217, !DIExpression(), !228)
    #dbg_value(ptr addrspace(271) %74, !218, !DIExpression(), !228)
  store i64 4899916394579132432, ptr addrspace(271) %74, align 8, !dbg !322
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !323
  store i64 21331, ptr addrspace(271) %75, align 8, !dbg !324
  store i64 1152921504606879745, ptr addrspace(271) %70, align 8, !dbg !325
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 40, !dbg !326
  store i64 14, ptr addrspace(271) %76, align 8, !dbg !327
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 48, !dbg !328
    #dbg_value(ptr addrspace(271) %77, !217, !DIExpression(), !228)
  %78 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !329
  %79 = and i32 %78, 1, !dbg !330
  %80 = icmp eq i32 %79, 0, !dbg !331
  %81 = select i1 %80, i64 524400, i64 524288, !dbg !332
  store i64 %81, ptr addrspace(271) %77, align 8, !dbg !333
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 56, !dbg !334
  store i64 76, ptr addrspace(271) %82, align 8, !dbg !335
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 64, !dbg !336
    #dbg_value(ptr addrspace(271) %83, !217, !DIExpression(), !228)
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !337
  call void @Dma_EndDirect(ptr noundef %84) #12, !dbg !338
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !339
  ret void, !dbg !340
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_DrawTexRect(i64 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !341 {
  %7 = alloca %struct.GfxPostQuad, align 4, !DIAssignID !371
    #dbg_assign(i1 poison, !351, !DIExpression(), !371, ptr %7, !DIExpression(), !372)
    #dbg_value(i64 %0, !345, !DIExpression(), !372)
    #dbg_value(i32 %1, !346, !DIExpression(), !372)
    #dbg_value(i32 %2, !347, !DIExpression(), !372)
    #dbg_value(i32 %3, !348, !DIExpression(), !372)
    #dbg_value(i32 %4, !349, !DIExpression(), !372)
    #dbg_value(i32 %5, !350, !DIExpression(), !372)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !373
  %8 = tail call ptr @Dma_BeginDirect() #12, !dbg !374
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !375
    #dbg_value(ptr addrspace(271) %9, !352, !DIExpression(), !372)
  store i64 1152921504606846984, ptr addrspace(271) %9, align 8, !dbg !376
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !377
  store i64 14, ptr addrspace(271) %10, align 8, !dbg !378
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !379
    #dbg_value(ptr addrspace(271) %11, !352, !DIExpression(), !372)
  store i64 549755813988, ptr addrspace(271) %11, align 8, !dbg !380
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !381
  store i64 66, ptr addrspace(271) %12, align 8, !dbg !382
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !383
    #dbg_value(ptr addrspace(271) %13, !352, !DIExpression(), !372)
  store i64 196608, ptr addrspace(271) %13, align 8, !dbg !384
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !385
  store i64 71, ptr addrspace(271) %14, align 8, !dbg !386
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !387
    #dbg_value(ptr addrspace(271) %15, !352, !DIExpression(), !372)
  store i64 0, ptr addrspace(271) %15, align 8, !dbg !388
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !389
  store i64 74, ptr addrspace(271) %16, align 8, !dbg !390
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !391
    #dbg_value(ptr addrspace(271) %17, !352, !DIExpression(), !372)
  store i64 342, ptr addrspace(271) %17, align 8, !dbg !392
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !393
  store i64 0, ptr addrspace(271) %18, align 8, !dbg !394
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !395
    #dbg_value(ptr addrspace(271) %19, !352, !DIExpression(), !372)
  store i64 0, ptr addrspace(271) %19, align 8, !dbg !396
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !397
  store i64 20, ptr addrspace(271) %20, align 8, !dbg !398
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 96, !dbg !399
    #dbg_value(ptr addrspace(271) %21, !352, !DIExpression(), !372)
  store i64 4575657223564329088, ptr addrspace(271) %21, align 8, !dbg !400
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !401
  store i64 1, ptr addrspace(271) %22, align 8, !dbg !402
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !403
    #dbg_value(ptr addrspace(271) %23, !352, !DIExpression(), !372)
  store i64 0, ptr addrspace(271) %23, align 8, !dbg !404
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 120, !dbg !405
  store i64 63, ptr addrspace(271) %24, align 8, !dbg !406
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 128, !dbg !407
    #dbg_value(ptr addrspace(271) %25, !352, !DIExpression(), !372)
  store i64 %0, ptr addrspace(271) %25, align 8, !dbg !408
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 136, !dbg !409
  store i64 6, ptr addrspace(271) %26, align 8, !dbg !410
    #dbg_value(ptr addrspace(271) %25, !352, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !372)
    #dbg_value(!DIArgList(i32 1, i64 %0), !353, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 26, DW_OP_shr, DW_OP_constu, 15, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !372)
  %27 = icmp eq i32 %5, 0, !dbg !411
  %28 = lshr i64 %0, 30, !dbg !413
  %29 = trunc i64 %28 to i16, !dbg !413
  %30 = and i16 %29, 15, !dbg !413
  %31 = shl nuw i16 1, %30, !dbg !413
  %32 = select i1 %27, i16 %31, i16 448, !dbg !413
  %33 = trunc i64 %0 to i32, !dbg !414
    #dbg_value(!DIArgList(i32 1, i32 %33), !353, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 26, DW_OP_shr, DW_OP_constu, 15, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !372)
  %34 = lshr i32 %33, 26, !dbg !414
    #dbg_value(!DIArgList(i32 1, i32 %34), !353, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 15, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !372)
  %35 = and i32 %34, 15, !dbg !415
    #dbg_value(!DIArgList(i32 1, i32 %35), !353, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_stack_value), !372)
  %36 = shl nuw nsw i32 1, %35, !dbg !416
    #dbg_value(i32 %36, !353, !DIExpression(), !372)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 144, !dbg !417
    #dbg_value(ptr addrspace(271) %37, !352, !DIExpression(), !372)
    #dbg_value(i32 poison, !354, !DIExpression(), !372)
  %38 = trunc nuw i32 %36 to i16, !dbg !418
  call void @GfxPostQuad_Set(ptr noundef nonnull %7, i32 noundef 1792, i32 noundef 1824, i16 noundef 0, i16 noundef 0, i16 noundef %38, i16 noundef %32, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i16 noundef 0) #12, !dbg !419
  store i64 2594073385365438466, ptr addrspace(271) %37, align 8, !dbg !420
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 152, !dbg !421
  store i64 83, ptr addrspace(271) %39, align 8, !dbg !422
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 160, !dbg !423
    #dbg_value(ptr addrspace(271) %40, !352, !DIExpression(), !372)
  %41 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !424
  %42 = load i32, ptr %41, align 4, !dbg !424
  %43 = sext i32 %42 to i64, !dbg !425
  %44 = getelementptr inbounds nuw i8, ptr %7, i64 36, !dbg !426
  %45 = load i32, ptr %44, align 4, !dbg !426
  %46 = sext i32 %45 to i64, !dbg !427
  %47 = shl nsw i64 %46, 16, !dbg !428
  %48 = or i64 %47, %43, !dbg !429
  store i64 %48, ptr addrspace(271) %40, align 8, !dbg !430
  %49 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !431
  %50 = load i32, ptr %49, align 4, !dbg !431
  %51 = sext i32 %50 to i64, !dbg !432
  %52 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !433
  %53 = load i32, ptr %52, align 4, !dbg !433
  %54 = sext i32 %53 to i64, !dbg !434
  %55 = shl nsw i64 %54, 16, !dbg !435
  %56 = or i64 %55, %51, !dbg !436
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 168, !dbg !437
  store i64 %56, ptr addrspace(271) %57, align 8, !dbg !438
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 176, !dbg !439
    #dbg_value(ptr addrspace(271) %58, !352, !DIExpression(), !372)
  %59 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !440
  %60 = load i32, ptr %59, align 4, !dbg !440
  %61 = sext i32 %60 to i64, !dbg !441
  %62 = getelementptr inbounds nuw i8, ptr %7, i64 44, !dbg !442
  %63 = load i32, ptr %62, align 4, !dbg !442
  %64 = sext i32 %63 to i64, !dbg !443
  %65 = shl nsw i64 %64, 16, !dbg !444
  %66 = or i64 %65, %61, !dbg !445
  store i64 %66, ptr addrspace(271) %58, align 8, !dbg !446
  %67 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !447
  %68 = load i32, ptr %67, align 4, !dbg !447
  %69 = sext i32 %68 to i64, !dbg !448
  %70 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !449
  %71 = load i32, ptr %70, align 4, !dbg !449
  %72 = sext i32 %71 to i64, !dbg !450
  %73 = shl nsw i64 %72, 16, !dbg !451
  %74 = or i64 %73, %69, !dbg !452
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 184, !dbg !453
  store i64 %74, ptr addrspace(271) %75, align 8, !dbg !454
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 192, !dbg !455
    #dbg_value(ptr addrspace(271) %76, !352, !DIExpression(), !372)
  store i64 1152921504606879745, ptr addrspace(271) %76, align 8, !dbg !456
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 200, !dbg !457
  store i64 14, ptr addrspace(271) %77, align 8, !dbg !458
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 208, !dbg !459
    #dbg_value(ptr addrspace(271) %78, !352, !DIExpression(), !372)
  store i64 327680, ptr addrspace(271) %78, align 8, !dbg !460
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 216, !dbg !461
  store i64 71, ptr addrspace(271) %79, align 8, !dbg !462
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 224, !dbg !463
    #dbg_value(ptr addrspace(271) %80, !352, !DIExpression(), !372)
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !464
  call void @Dma_EndDirect(ptr noundef %81) #12, !dbg !465
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !466
  ret void, !dbg !467
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_DrawTintRect(i64 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !468 {
    #dbg_value(i64 %0, !473, !DIExpression(), !479)
    #dbg_value(ptr %1, !474, !DIExpression(), !479)
    #dbg_value(i32 0, !478, !DIExpression(), !479)
  tail call void @Gfx_AddDefaultEnv() #12, !dbg !480
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #12, !dbg !481
  %3 = tail call ptr @Dma_BeginDirect() #12, !dbg !482
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !483
    #dbg_value(ptr addrspace(271) %4, !475, !DIExpression(), !479)
  store i64 1152921504606846981, ptr addrspace(271) %4, align 8, !dbg !484
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !485
  store i64 14, ptr addrspace(271) %5, align 8, !dbg !486
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !487
    #dbg_value(ptr addrspace(271) %6, !475, !DIExpression(), !479)
  store i64 %0, ptr addrspace(271) %6, align 8, !dbg !488
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !489
  store i64 66, ptr addrspace(271) %7, align 8, !dbg !490
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !491
    #dbg_value(ptr addrspace(271) %8, !475, !DIExpression(), !479)
  store i64 196608, ptr addrspace(271) %8, align 8, !dbg !492
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !493
  store i64 71, ptr addrspace(271) %9, align 8, !dbg !494
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !495
    #dbg_value(ptr addrspace(271) %10, !475, !DIExpression(), !479)
  store i64 0, ptr addrspace(271) %10, align 8, !dbg !496
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !497
  store i64 74, ptr addrspace(271) %11, align 8, !dbg !498
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !499
    #dbg_value(ptr addrspace(271) %12, !475, !DIExpression(), !479)
  store i64 70, ptr addrspace(271) %12, align 8, !dbg !500
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !501
  store i64 0, ptr addrspace(271) %13, align 8, !dbg !502
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !503
    #dbg_value(ptr addrspace(271) %14, !475, !DIExpression(), !479)
  %15 = load float, ptr %1, align 4, !dbg !504
  %16 = fptoui float %15 to i32, !dbg !505
  %17 = and i32 %16, 255, !dbg !506
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !507
  %19 = load float, ptr %18, align 4, !dbg !507
  %20 = fptoui float %19 to i32, !dbg !508
  %21 = shl i32 %20, 8, !dbg !509
  %22 = and i32 %21, 65280, !dbg !509
  %23 = or disjoint i32 %22, %17, !dbg !510
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !511
  %25 = load float, ptr %24, align 4, !dbg !511
  %26 = fptoui float %25 to i32, !dbg !512
  %27 = shl i32 %26, 16, !dbg !513
  %28 = and i32 %27, 16711680, !dbg !513
  %29 = or disjoint i32 %23, %28, !dbg !514
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !515
  %31 = load float, ptr %30, align 4, !dbg !515
  %32 = fptoui float %31 to i32, !dbg !516
  %33 = shl i32 %32, 24, !dbg !517
  %34 = or disjoint i32 %29, %33, !dbg !518
  %35 = zext i32 %34 to i64, !dbg !518
  %36 = or disjoint i64 %35, 4575657221408423936, !dbg !519
  store i64 %36, ptr addrspace(271) %14, align 8, !dbg !520
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !521
  store i64 1, ptr addrspace(271) %37, align 8, !dbg !522
    #dbg_value(ptr addrspace(271) %4, !475, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !479)
    #dbg_value(ptr addrspace(271) %4, !476, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !479)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !523
    #dbg_value(ptr addrspace(271) %38, !475, !DIExpression(), !479)
    #dbg_value(i32 0, !477, !DIExpression(), !479)
    #dbg_value(i32 0, !478, !DIExpression(), !479)
  br label %39, !dbg !524

39:                                               ; preds = %39, %2
  %40 = phi i64 [ 0, %2 ], [ %59, %39 ]
  %41 = phi i32 [ 0, %2 ], [ %65, %39 ]
  %42 = phi ptr addrspace(271) [ %38, %2 ], [ %64, %39 ]
    #dbg_value(i64 %40, !478, !DIExpression(), !479)
    #dbg_value(i32 %41, !477, !DIExpression(), !479)
    #dbg_value(ptr addrspace(271) %42, !475, !DIExpression(), !479)
  %43 = trunc i64 %40 to i32, !dbg !525
  %44 = shl i32 %43, 4, !dbg !525
  %45 = add nuw nsw i32 %44, 28672, !dbg !525
  %46 = or i32 %45, 1912602624, !dbg !525
  %47 = sext i32 %46 to i64, !dbg !525
  store i64 %47, ptr addrspace(271) %42, align 8, !dbg !528
  %48 = or disjoint i64 %40, 32, !dbg !529
  %49 = shl i64 %48, 4, !dbg !530
  %50 = add nuw nsw i64 %49, 28672, !dbg !531
  %51 = or i64 %50, 2382364672, !dbg !532
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !533
  store i64 %51, ptr addrspace(271) %52, align 8, !dbg !534
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !535
    #dbg_value(ptr addrspace(271) %53, !475, !DIExpression(), !479)
    #dbg_value(i64 %48, !478, !DIExpression(), !479)
    #dbg_value(i32 %41, !477, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !479)
  %54 = trunc i64 %48 to i32, !dbg !536
  %55 = shl i32 %54, 4, !dbg !536
  %56 = add nuw nsw i32 %55, 28672, !dbg !536
  %57 = or i32 %56, 1912602624, !dbg !536
  %58 = sext i32 %57 to i64, !dbg !536
  store i64 %58, ptr addrspace(271) %53, align 8, !dbg !537
  %59 = add nuw nsw i64 %40, 64, !dbg !529
  %60 = shl i64 %59, 4, !dbg !530
  %61 = add nuw nsw i64 %60, 28672, !dbg !531
  %62 = or i64 %61, 2382364672, !dbg !538
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !533
  store i64 %62, ptr addrspace(271) %63, align 8, !dbg !539
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 32, !dbg !540
    #dbg_value(ptr addrspace(271) %64, !475, !DIExpression(), !479)
    #dbg_value(i64 %59, !478, !DIExpression(), !479)
  %65 = add nuw nsw i32 %41, 2, !dbg !541
    #dbg_value(i32 %65, !477, !DIExpression(), !479)
  %66 = icmp eq i32 %65, 16, !dbg !542
  br i1 %66, label %67, label %39, !dbg !543, !llvm.loop !544

67:                                               ; preds = %39
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !547
    #dbg_value(ptr addrspace(271) %68, !475, !DIExpression(), !479)
    #dbg_value(ptr addrspace(271) %68, !476, !DIExpression(), !479)
  store i64 2594073385365438480, ptr addrspace(271) %68, align 8, !dbg !548
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 104, !dbg !549
  store i64 85, ptr addrspace(271) %69, align 8, !dbg !550
  %70 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !551
  tail call void @Dma_EndDirect(ptr noundef %70) #12, !dbg !552
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #12, !dbg !553
  ret void, !dbg !554
}

; Function Attrs: noimplicitfloat
declare !dbg !555 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !557 dso_local void @Dma_AddZbuf(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxLens_Init() local_unnamed_addr #0 !dbg !560 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gGfxLens, i32 noundef 0, i32 noundef 400) #12, !dbg !561
  ret void, !dbg !562
}

; Function Attrs: noimplicitfloat
declare !dbg !563 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @GfxLens_Stub107758() local_unnamed_addr #3 !dbg !567 {
  ret void, !dbg !568
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxLens_Clear() local_unnamed_addr #0 !dbg !569 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gGfxLens, i32 noundef 0, i32 noundef 384) #12, !dbg !570
  ret void, !dbg !571
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 8) i32 @GfxLens_Start(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !572 {
    #dbg_value(ptr %0, !576, !DIExpression(), !583)
    #dbg_value(i32 %1, !577, !DIExpression(), !583)
    #dbg_value(i32 %2, !578, !DIExpression(), !583)
    #dbg_value(i32 %3, !579, !DIExpression(), !583)
    #dbg_value(float %4, !580, !DIExpression(), !583)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), !582, !DIExpression(), !583)
    #dbg_value(i32 0, !581, !DIExpression(), !583)
  %6 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 16), align 4, !dbg !584
  %7 = icmp eq i32 %6, 0, !dbg !588
  br i1 %7, label %8, label %17, !dbg !589

8:                                                ; preds = %35, %32, %29, %26, %23, %20, %17, %5
  %9 = phi ptr addrspace(271) [ addrspacecast (ptr @gGfxLens to ptr addrspace(271)), %5 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 48), %17 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 96), %20 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 144), %23 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 192), %26 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 240), %29 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 288), %32 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 336), %35 ]
  %10 = phi i32 [ 0, %5 ], [ 1, %17 ], [ 2, %20 ], [ 3, %23 ], [ 4, %26 ], [ 5, %29 ], [ 6, %32 ], [ 7, %35 ]
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !590
  store i32 %1, ptr addrspace(271) %12, align 4, !dbg !592
  store i32 %1, ptr addrspace(271) %11, align 4, !dbg !593
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !594
  store i32 %2, ptr addrspace(271) %13, align 4, !dbg !595
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !596
  store i32 %3, ptr addrspace(271) %14, align 4, !dbg !597
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !598
  store float %4, ptr addrspace(271) %15, align 4, !dbg !599
  %16 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !600
  tail call void @Vec4_Copy(ptr noundef %16, ptr noundef %0) #12, !dbg !601
  br label %38, !dbg !602

17:                                               ; preds = %5
    #dbg_value(i32 1, !581, !DIExpression(), !583)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 48), !582, !DIExpression(), !583)
  %18 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 64), align 4, !dbg !584
  %19 = icmp eq i32 %18, 0, !dbg !603
  br i1 %19, label %8, label %20, !dbg !604

20:                                               ; preds = %17
    #dbg_value(i32 2, !581, !DIExpression(), !583)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 96), !582, !DIExpression(), !583)
  %21 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 112), align 4, !dbg !584
  %22 = icmp eq i32 %21, 0, !dbg !605
  br i1 %22, label %8, label %23, !dbg !606

23:                                               ; preds = %20
    #dbg_value(i32 3, !581, !DIExpression(), !583)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 144), !582, !DIExpression(), !583)
  %24 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 160), align 4, !dbg !584
  %25 = icmp eq i32 %24, 0, !dbg !607
  br i1 %25, label %8, label %26, !dbg !608

26:                                               ; preds = %23
    #dbg_value(i32 4, !581, !DIExpression(), !583)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 192), !582, !DIExpression(), !583)
  %27 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 208), align 4, !dbg !584
  %28 = icmp eq i32 %27, 0, !dbg !609
  br i1 %28, label %8, label %29, !dbg !610

29:                                               ; preds = %26
    #dbg_value(i32 5, !581, !DIExpression(), !583)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 240), !582, !DIExpression(), !583)
  %30 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 256), align 4, !dbg !584
  %31 = icmp eq i32 %30, 0, !dbg !611
  br i1 %31, label %8, label %32, !dbg !612

32:                                               ; preds = %29
    #dbg_value(i32 6, !581, !DIExpression(), !583)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 288), !582, !DIExpression(), !583)
  %33 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 304), align 4, !dbg !584
  %34 = icmp eq i32 %33, 0, !dbg !613
  br i1 %34, label %8, label %35, !dbg !614

35:                                               ; preds = %32
    #dbg_value(i32 7, !581, !DIExpression(), !583)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 336), !582, !DIExpression(), !583)
  %36 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 352), align 4, !dbg !584
  %37 = icmp eq i32 %36, 0, !dbg !615
  br i1 %37, label %8, label %38, !dbg !616

38:                                               ; preds = %35, %8
  %39 = phi i32 [ %10, %8 ], [ -1, %35 ], !dbg !583
  ret i32 %39, !dbg !617
}

; Function Attrs: noimplicitfloat
declare !dbg !618 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @GfxLens_Stop(i32 noundef %0) local_unnamed_addr #4 !dbg !621 {
    #dbg_value(i32 %0, !625, !DIExpression(), !626)
  %2 = icmp ult i32 %0, 8, !dbg !627
  br i1 %2, label %3, label %7, !dbg !629

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !630
  %5 = getelementptr inbounds nuw %struct.GfxLens, ptr @gGfxLens, i64 %4, !dbg !630
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !632
  store i32 0, ptr %6, align 4, !dbg !633
  br label %7, !dbg !634

7:                                                ; preds = %3, %1
  ret void, !dbg !635
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @GfxLens_SetHold(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !636 {
    #dbg_value(i32 %0, !640, !DIExpression(), !642)
    #dbg_value(i32 %1, !641, !DIExpression(), !642)
  %3 = icmp ult i32 %0, 8, !dbg !643
  br i1 %3, label %4, label %8, !dbg !645

4:                                                ; preds = %2
  %5 = zext nneg i32 %0 to i64, !dbg !646
  %6 = getelementptr inbounds nuw %struct.GfxLens, ptr @gGfxLens, i64 %5, !dbg !646
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !648
  store i32 %1, ptr %7, align 4, !dbg !649
  br label %8, !dbg !650

8:                                                ; preds = %4, %2
  ret void, !dbg !651
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxLens_SetPos(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !652 {
    #dbg_value(i32 %0, !656, !DIExpression(), !658)
    #dbg_value(ptr %1, !657, !DIExpression(), !658)
  %3 = icmp ult i32 %0, 8, !dbg !659
  br i1 %3, label %4, label %7, !dbg !661

4:                                                ; preds = %2
  %5 = zext nneg i32 %0 to i64, !dbg !662
  %6 = getelementptr inbounds nuw %struct.GfxLens, ptr @gGfxLens, i64 %5, !dbg !662
  tail call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %1) #12, !dbg !664
  br label %7, !dbg !665

7:                                                ; preds = %4, %2
  ret void, !dbg !666
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxLens_DrawOne(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !667 {
    #dbg_value(ptr %0, !672, !DIExpression(), !681)
    #dbg_value(i32 %1, !673, !DIExpression(), !681)
    #dbg_value(i32 %2, !674, !DIExpression(), !681)
    #dbg_value(i32 %3, !675, !DIExpression(), !681)
    #dbg_value(i32 %4, !676, !DIExpression(), !681)
  tail call void @Gfx_AddDefaultEnv() #12, !dbg !682
  %6 = tail call ptr @Dma_BeginDirect() #12, !dbg !683
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !684
    #dbg_value(ptr addrspace(271) %7, !677, !DIExpression(), !681)
  store i64 1152921504606879745, ptr addrspace(271) %7, align 8, !dbg !685
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !686
  store i64 14, ptr addrspace(271) %8, align 8, !dbg !687
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !688
    #dbg_value(ptr addrspace(271) %9, !677, !DIExpression(), !681)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !689
    #dbg_value(ptr addrspace(271) %7, !677, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !681)
    #dbg_value(ptr addrspace(271) %7, !677, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !681)
    #dbg_value(ptr addrspace(271) %7, !677, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !681)
  %11 = icmp eq i32 %4, 1, !dbg !691
  %12 = select i1 %11, i64 88, i64 84, !dbg !691
  %13 = icmp eq i32 %4, 2, !dbg !691
  %14 = select i1 %13, i64 82, i64 %12, !dbg !691
  store i64 %14, ptr addrspace(271) %9, align 8, !dbg !689
  store i64 66, ptr addrspace(271) %10, align 8, !dbg !689
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !689
    #dbg_value(ptr addrspace(271) %15, !677, !DIExpression(), !681)
  store i64 4899916394579132417, ptr addrspace(271) %15, align 8, !dbg !692
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !693
  store i64 21776, ptr addrspace(271) %16, align 8, !dbg !694
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !695
    #dbg_value(ptr addrspace(271) %17, !677, !DIExpression(), !681)
  store i64 582, ptr addrspace(271) %17, align 8, !dbg !696
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 56, !dbg !697
  store i64 4575657221408423936, ptr addrspace(271) %18, align 8, !dbg !698
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !699
    #dbg_value(ptr addrspace(271) %19, !677, !DIExpression(), !681)
  store i64 1912631296, ptr addrspace(271) %19, align 8, !dbg !700
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !701
  store i64 2382401536, ptr addrspace(271) %20, align 8, !dbg !702
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !703
    #dbg_value(ptr addrspace(271) %21, !677, !DIExpression(), !681)
  store i64 7205759403792826372, ptr addrspace(271) %21, align 8, !dbg !704
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 88, !dbg !705
  store i64 5460752, ptr addrspace(271) %22, align 8, !dbg !706
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 96, !dbg !707
    #dbg_value(ptr addrspace(271) %23, !677, !DIExpression(), !681)
    #dbg_value(i32 0, !678, !DIExpression(), !681)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 68
    #dbg_value(i32 0, !678, !DIExpression(), !681)
    #dbg_value(ptr addrspace(271) %23, !677, !DIExpression(), !681)
    #dbg_value(i64 0, !678, !DIExpression(), !681)
    #dbg_value(ptr addrspace(271) %23, !677, !DIExpression(), !681)
  store i64 854, ptr addrspace(271) %23, align 8, !dbg !708
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 104, !dbg !711
  store i64 4575657221953716352, ptr addrspace(271) %26, align 8, !dbg !712
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 112, !dbg !713
    #dbg_value(ptr addrspace(271) %27, !677, !DIExpression(), !681)
  store i64 0, ptr addrspace(271) %27, align 8, !dbg !714
  %28 = load i32, ptr %0, align 4, !dbg !715
  %29 = sext i32 %28 to i64, !dbg !716
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !717
  %31 = load i32, ptr %30, align 4, !dbg !717
  %32 = sext i32 %31 to i64, !dbg !718
  %33 = shl nsw i64 %32, 16, !dbg !719
  %34 = or i64 %33, %29, !dbg !720
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 120, !dbg !721
  store i64 %34, ptr addrspace(271) %35, align 8, !dbg !722
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 128, !dbg !723
    #dbg_value(ptr addrspace(271) %36, !677, !DIExpression(), !681)
  store i64 267390960, ptr addrspace(271) %36, align 8, !dbg !724
  %37 = load i32, ptr %24, align 4, !dbg !725
  %38 = sext i32 %37 to i64, !dbg !726
  %39 = load i32, ptr %25, align 4, !dbg !727
  %40 = sext i32 %39 to i64, !dbg !728
  %41 = shl nsw i64 %40, 16, !dbg !729
  %42 = or i64 %41, %38, !dbg !730
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 136, !dbg !731
  store i64 %42, ptr addrspace(271) %43, align 8, !dbg !732
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !733
    #dbg_value(ptr addrspace(271) %44, !677, !DIExpression(), !681)
    #dbg_value(i64 1, !678, !DIExpression(), !681)
  store i64 854, ptr addrspace(271) %44, align 8, !dbg !734
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !711
  store i64 4575657221953716352, ptr addrspace(271) %45, align 8, !dbg !735
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !736
    #dbg_value(ptr addrspace(271) %46, !677, !DIExpression(), !681)
  store i64 0, ptr addrspace(271) %46, align 8, !dbg !737
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !738
  %48 = load i32, ptr %47, align 4, !dbg !715
  %49 = sext i32 %48 to i64, !dbg !716
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !717
  %51 = load i32, ptr %50, align 4, !dbg !717
  %52 = sext i32 %51 to i64, !dbg !718
  %53 = shl nsw i64 %52, 16, !dbg !719
  %54 = or i64 %53, %49, !dbg !739
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 168, !dbg !721
  store i64 %54, ptr addrspace(271) %55, align 8, !dbg !740
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 176, !dbg !741
    #dbg_value(ptr addrspace(271) %56, !677, !DIExpression(), !681)
  store i64 267390960, ptr addrspace(271) %56, align 8, !dbg !742
  %57 = load i32, ptr %24, align 4, !dbg !725
  %58 = sext i32 %57 to i64, !dbg !726
  %59 = load i32, ptr %25, align 4, !dbg !727
  %60 = sext i32 %59 to i64, !dbg !728
  %61 = shl nsw i64 %60, 16, !dbg !729
  %62 = or i64 %61, %58, !dbg !743
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 184, !dbg !731
  store i64 %62, ptr addrspace(271) %63, align 8, !dbg !744
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 192, !dbg !745
    #dbg_value(ptr addrspace(271) %64, !677, !DIExpression(), !681)
    #dbg_value(i64 2, !678, !DIExpression(), !681)
  store i64 854, ptr addrspace(271) %64, align 8, !dbg !746
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 200, !dbg !711
  store i64 4575657221953716352, ptr addrspace(271) %65, align 8, !dbg !747
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 208, !dbg !748
    #dbg_value(ptr addrspace(271) %66, !677, !DIExpression(), !681)
  store i64 0, ptr addrspace(271) %66, align 8, !dbg !749
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !738
  %68 = load i32, ptr %67, align 4, !dbg !715
  %69 = sext i32 %68 to i64, !dbg !716
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !717
  %71 = load i32, ptr %70, align 4, !dbg !717
  %72 = sext i32 %71 to i64, !dbg !718
  %73 = shl nsw i64 %72, 16, !dbg !719
  %74 = or i64 %73, %69, !dbg !750
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 216, !dbg !721
  store i64 %74, ptr addrspace(271) %75, align 8, !dbg !751
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 224, !dbg !752
    #dbg_value(ptr addrspace(271) %76, !677, !DIExpression(), !681)
  store i64 267390960, ptr addrspace(271) %76, align 8, !dbg !753
  %77 = load i32, ptr %24, align 4, !dbg !725
  %78 = sext i32 %77 to i64, !dbg !726
  %79 = load i32, ptr %25, align 4, !dbg !727
  %80 = sext i32 %79 to i64, !dbg !728
  %81 = shl nsw i64 %80, 16, !dbg !729
  %82 = or i64 %81, %78, !dbg !754
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 232, !dbg !731
  store i64 %82, ptr addrspace(271) %83, align 8, !dbg !755
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 240, !dbg !756
    #dbg_value(ptr addrspace(271) %84, !677, !DIExpression(), !681)
    #dbg_value(i64 3, !678, !DIExpression(), !681)
  store i64 854, ptr addrspace(271) %84, align 8, !dbg !757
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 248, !dbg !711
  store i64 4575657221953716352, ptr addrspace(271) %85, align 8, !dbg !758
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 256, !dbg !759
    #dbg_value(ptr addrspace(271) %86, !677, !DIExpression(), !681)
  store i64 0, ptr addrspace(271) %86, align 8, !dbg !760
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !738
  %88 = load i32, ptr %87, align 4, !dbg !715
  %89 = sext i32 %88 to i64, !dbg !716
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !717
  %91 = load i32, ptr %90, align 4, !dbg !717
  %92 = sext i32 %91 to i64, !dbg !718
  %93 = shl nsw i64 %92, 16, !dbg !719
  %94 = or i64 %93, %89, !dbg !761
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 264, !dbg !721
  store i64 %94, ptr addrspace(271) %95, align 8, !dbg !762
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 272, !dbg !763
    #dbg_value(ptr addrspace(271) %96, !677, !DIExpression(), !681)
  store i64 267390960, ptr addrspace(271) %96, align 8, !dbg !764
  %97 = load i32, ptr %24, align 4, !dbg !725
  %98 = sext i32 %97 to i64, !dbg !726
  %99 = load i32, ptr %25, align 4, !dbg !727
  %100 = sext i32 %99 to i64, !dbg !728
  %101 = shl nsw i64 %100, 16, !dbg !729
  %102 = or i64 %101, %98, !dbg !765
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 280, !dbg !731
  store i64 %102, ptr addrspace(271) %103, align 8, !dbg !766
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 288, !dbg !767
    #dbg_value(ptr addrspace(271) %104, !677, !DIExpression(), !681)
    #dbg_value(i64 4, !678, !DIExpression(), !681)
  store i64 7205759403792826369, ptr addrspace(271) %104, align 8, !dbg !768
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 296, !dbg !769
  store i64 5394960, ptr addrspace(271) %105, align 8, !dbg !770
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 304, !dbg !771
    #dbg_value(ptr addrspace(271) %106, !677, !DIExpression(), !681)
  store i64 86, ptr addrspace(271) %106, align 8, !dbg !772
  %107 = zext i32 %3 to i64, !dbg !773
  %108 = or disjoint i64 %107, 4575657221408423936, !dbg !774
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 312, !dbg !775
  store i64 %108, ptr addrspace(271) %109, align 8, !dbg !776
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 320, !dbg !777
    #dbg_value(ptr addrspace(271) %110, !677, !DIExpression(), !681)
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !778
  %112 = load i32, ptr %111, align 4, !dbg !779
  %113 = add nsw i32 %112, -28672, !dbg !780
  %114 = sitofp i32 %113 to float, !dbg !781
  %115 = fmul float %114, 0x3F60000000000000, !dbg !782
  %116 = fmul float %115, 6.250000e-02, !dbg !783
    #dbg_value(float %116, !679, !DIExpression(), !681)
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !784
  %118 = load i32, ptr %117, align 4, !dbg !784
  %119 = add nsw i32 %118, -29184, !dbg !785
  %120 = sitofp i32 %119 to float, !dbg !786
  %121 = fmul float %120, 0x3F62492480000000, !dbg !787
  %122 = fmul float %121, 6.250000e-02, !dbg !788
    #dbg_value(float %122, !680, !DIExpression(), !681)
  %123 = icmp eq i32 %1, 0, !dbg !789
  %124 = fadd float %116, %116, !dbg !791
  %125 = icmp eq i32 %2, 0, !dbg !791
  %126 = fadd float %124, -1.000000e+00, !dbg !791
  %127 = select i1 %125, float %124, float %126, !dbg !791
  %128 = select i1 %123, float %116, float %127, !dbg !791
    #dbg_value(float %128, !679, !DIExpression(), !681)
  %129 = bitcast float %128 to i32, !dbg !792
  %130 = zext i32 %129 to i64, !dbg !793
  %131 = bitcast float %122 to i32, !dbg !794
  %132 = zext i32 %131 to i64, !dbg !795
  %133 = shl nuw i64 %132, 32, !dbg !796
  %134 = or disjoint i64 %133, %130, !dbg !797
  store i64 %134, ptr addrspace(271) %110, align 8, !dbg !798
  %135 = load i32, ptr %0, align 4, !dbg !799
  %136 = sext i32 %135 to i64, !dbg !800
  %137 = load i32, ptr %30, align 4, !dbg !801
  %138 = sext i32 %137 to i64, !dbg !802
  %139 = shl nsw i64 %138, 16, !dbg !803
  %140 = or i64 %139, %136, !dbg !804
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 328, !dbg !805
  store i64 %140, ptr addrspace(271) %141, align 8, !dbg !806
    #dbg_value(ptr addrspace(271) %110, !677, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !681)
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !807
  %143 = load i32, ptr %142, align 4, !dbg !808
  %144 = add nsw i32 %143, -28672, !dbg !809
  %145 = sitofp i32 %144 to float, !dbg !810
  %146 = fmul float %145, 0x3F60000000000000, !dbg !811
  %147 = fmul float %146, 6.250000e-02, !dbg !812
    #dbg_value(float %147, !679, !DIExpression(), !681)
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !813
  %149 = load i32, ptr %148, align 4, !dbg !813
    #dbg_value(float poison, !680, !DIExpression(), !681)
  %150 = fadd float %147, %147, !dbg !814
  %151 = fadd float %150, -1.000000e+00, !dbg !814
  %152 = select i1 %125, float %150, float %151, !dbg !814
  %153 = select i1 %123, float %147, float %152, !dbg !814
  %154 = add nsw i32 %149, -29184, !dbg !816
  %155 = sitofp i32 %154 to float, !dbg !817
  %156 = fmul float %155, 0x3F62492480000000, !dbg !818
  %157 = fmul float %156, 6.250000e-02, !dbg !819
    #dbg_value(float %157, !680, !DIExpression(), !681)
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 336, !dbg !820
    #dbg_value(ptr addrspace(271) %158, !677, !DIExpression(), !681)
    #dbg_value(float %153, !679, !DIExpression(), !681)
  %159 = bitcast float %153 to i32, !dbg !821
  %160 = zext i32 %159 to i64, !dbg !822
  %161 = bitcast float %157 to i32, !dbg !823
  %162 = zext i32 %161 to i64, !dbg !824
  %163 = shl nuw i64 %162, 32, !dbg !825
  %164 = or disjoint i64 %163, %160, !dbg !826
  store i64 %164, ptr addrspace(271) %158, align 8, !dbg !827
  %165 = load i32, ptr %87, align 4, !dbg !828
  %166 = sext i32 %165 to i64, !dbg !829
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !830
  %168 = load i32, ptr %167, align 4, !dbg !830
  %169 = sext i32 %168 to i64, !dbg !831
  %170 = shl nsw i64 %169, 16, !dbg !832
  %171 = or i64 %170, %166, !dbg !833
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 344, !dbg !834
  store i64 %171, ptr addrspace(271) %172, align 8, !dbg !835
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 352, !dbg !836
    #dbg_value(ptr addrspace(271) %173, !677, !DIExpression(), !681)
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !837
  tail call void @Dma_EndDirect(ptr noundef %174) #12, !dbg !838
  ret void, !dbg !839
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxLens_DrawAll(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !840 {
  %4 = alloca [4 x [4 x float]], align 16, !DIAssignID !891
    #dbg_assign(i1 poison, !865, !DIExpression(), !891, ptr %4, !DIExpression(), !892)
  %5 = alloca [7 x [4 x float]], align 16, !DIAssignID !893
    #dbg_assign(i1 poison, !868, !DIExpression(), !893, ptr %5, !DIExpression(), !892)
  %6 = alloca [7 x [4 x float]], align 16, !DIAssignID !894
    #dbg_assign(i1 poison, !875, !DIExpression(), !894, ptr %6, !DIExpression(), !892)
  %7 = alloca [7 x [4 x i32]], align 16, !DIAssignID !895
    #dbg_assign(i1 poison, !876, !DIExpression(), !895, ptr %7, !DIExpression(), !892)
  %8 = alloca [4 x float], align 16, !DIAssignID !896
    #dbg_assign(i1 poison, !880, !DIExpression(), !896, ptr %8, !DIExpression(), !892)
  %9 = alloca [4 x [4 x float]], align 16, !DIAssignID !897
    #dbg_assign(i1 poison, !881, !DIExpression(), !897, ptr %9, !DIExpression(), !892)
    #dbg_value(ptr %0, !862, !DIExpression(), !892)
    #dbg_value(i32 %1, !863, !DIExpression(), !892)
    #dbg_value(i32 %2, !864, !DIExpression(), !892)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !898
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !899
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(112) %5, ptr noundef nonnull align 16 dereferenceable(112) @__const.GfxLens_DrawAll.offs, i64 112, i1 false), !dbg !900, !DIAssignID !901
    #dbg_assign(i1 poison, !868, !DIExpression(), !901, ptr %5, !DIExpression(), !892)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !902
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !903
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !904
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !905
  call void @Vu0Screen_StoreMtx(ptr noundef nonnull %9) #12, !dbg !906
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !907
  call void @Mtx_Transpose(ptr noundef nonnull %4, ptr noundef nonnull %10) #12, !dbg !908
    #dbg_value(i32 0, !883, !DIExpression(), !892)
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %12 = addrspacecast ptr %11 to ptr addrspace(271)
  %13 = addrspacecast ptr %6 to ptr addrspace(271)
  %14 = addrspacecast ptr %5 to ptr addrspace(271)
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 12
  %16 = getelementptr inbounds nuw i8, ptr %7, i64 72
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 48
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %19 = getelementptr inbounds nuw i8, ptr %7, i64 52
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %21 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %23 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %24 = getelementptr inbounds nuw i8, ptr %6, i64 48
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 64
  %26 = getelementptr inbounds nuw i8, ptr %7, i64 64
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 80
  %28 = getelementptr inbounds nuw i8, ptr %7, i64 80
  %29 = getelementptr inbounds nuw i8, ptr %6, i64 96
  %30 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16
  %32 = addrspacecast ptr addrspace(271) %31 to ptr
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16
  %34 = addrspacecast ptr addrspace(271) %33 to ptr
  %35 = addrspacecast ptr addrspace(271) %31 to ptr
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32
  %38 = addrspacecast ptr addrspace(271) %37 to ptr
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 32
  %40 = addrspacecast ptr addrspace(271) %39 to ptr
  %41 = addrspacecast ptr addrspace(271) %37 to ptr
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48
  %44 = addrspacecast ptr addrspace(271) %43 to ptr
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48
  %46 = addrspacecast ptr addrspace(271) %45 to ptr
  %47 = addrspacecast ptr addrspace(271) %43 to ptr
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64
  %50 = addrspacecast ptr addrspace(271) %49 to ptr
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64
  %52 = addrspacecast ptr addrspace(271) %51 to ptr
  %53 = addrspacecast ptr addrspace(271) %49 to ptr
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80
  %56 = addrspacecast ptr addrspace(271) %55 to ptr
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80
  %58 = addrspacecast ptr addrspace(271) %57 to ptr
  %59 = addrspacecast ptr addrspace(271) %55 to ptr
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96
  %62 = addrspacecast ptr addrspace(271) %61 to ptr
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96
  %64 = addrspacecast ptr addrspace(271) %63 to ptr
  %65 = addrspacecast ptr addrspace(271) %61 to ptr
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96
  br label %67, !dbg !909

67:                                               ; preds = %3, %143
  %68 = phi i64 [ 0, %3 ], [ %144, %143 ]
    #dbg_value(i64 %68, !883, !DIExpression(), !892)
  %69 = getelementptr inbounds nuw %struct.GfxLens, ptr @gGfxLens, i64 %68, !dbg !910
  %70 = addrspacecast ptr %69 to ptr addrspace(271), !dbg !913
    #dbg_value(ptr addrspace(271) %70, !884, !DIExpression(), !892)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 16, !dbg !914
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !914
  %73 = icmp eq i32 %72, 0, !dbg !916
  br i1 %73, label %143, label %74, !dbg !917

74:                                               ; preds = %67
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 36, !dbg !918
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !918
  %77 = icmp eq i32 %76, 0, !dbg !920
  br i1 %77, label %78, label %80, !dbg !921

78:                                               ; preds = %74
  %79 = add nsw i32 %72, -1, !dbg !922
  store i32 %79, ptr addrspace(271) %71, align 4, !dbg !924
  br label %80, !dbg !925

80:                                               ; preds = %74, %78
  %81 = phi i32 [ %79, %78 ], [ %72, %74 ], !dbg !926
    #dbg_value(float poison, !885, !DIExpression(), !892)
    #dbg_value(float poison, !886, !DIExpression(), !892)
    #dbg_value(i32 0, !882, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) %12, !890, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) %13, !887, !DIExpression(), !892)
    #dbg_value(i32 0, !889, !DIExpression(), !892)
    #dbg_value(i32 0, !882, !DIExpression(), !892)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 28, !dbg !927
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !927
  %84 = fmul float %83, 5.000000e-01, !dbg !928
    #dbg_value(float %84, !886, !DIExpression(), !892)
  %85 = sitofp i32 %81 to float, !dbg !929
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 20, !dbg !930
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !930
  %88 = sitofp i32 %87 to float, !dbg !931
  %89 = fdiv float %85, %88, !dbg !932
  %90 = fmul float %83, %89, !dbg !933
    #dbg_value(float %90, !885, !DIExpression(), !892)
  %91 = fmul float %90, 5.000000e-01
  %92 = fadd float %84, %91
    #dbg_value(i32 0, !882, !DIExpression(), !892)
    #dbg_value(i32 0, !889, !DIExpression(), !892)
    #dbg_value(ptr addrspace(271) %13, !887, !DIExpression(), !892)
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %5, float noundef %90) #12, !dbg !934
  call void @Mtx_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull %6) #12, !dbg !938
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef nonnull %69, ptr noundef nonnull %6) #12, !dbg !939
  store float 1.000000e+00, ptr addrspace(271) %12, align 4, !dbg !940
    #dbg_value(ptr addrspace(271) %31, !887, !DIExpression(), !892)
    #dbg_value(i32 1, !882, !DIExpression(), !892)
    #dbg_value(i32 16, !889, !DIExpression(), !892)
  call void @Vec4_Scale(ptr noundef %32, ptr noundef %34, float noundef %90) #12, !dbg !934
  call void @Mtx_MulVec4(ptr noundef %35, ptr noundef nonnull %4, ptr noundef %35) #12, !dbg !938
  call void @Vec4_Add(ptr noundef %35, ptr noundef nonnull %69, ptr noundef %35) #12, !dbg !939
  store float 1.000000e+00, ptr addrspace(271) %36, align 4, !dbg !941
    #dbg_value(ptr addrspace(271) %37, !887, !DIExpression(), !892)
    #dbg_value(i32 2, !882, !DIExpression(), !892)
    #dbg_value(i32 32, !889, !DIExpression(), !892)
  call void @Vec4_Scale(ptr noundef %38, ptr noundef %40, float noundef %90) #12, !dbg !934
  call void @Mtx_MulVec4(ptr noundef %41, ptr noundef nonnull %4, ptr noundef %41) #12, !dbg !938
  call void @Vec4_Add(ptr noundef %41, ptr noundef nonnull %69, ptr noundef %41) #12, !dbg !939
  store float 1.000000e+00, ptr addrspace(271) %42, align 4, !dbg !942
    #dbg_value(ptr addrspace(271) %43, !887, !DIExpression(), !892)
    #dbg_value(i32 3, !882, !DIExpression(), !892)
    #dbg_value(i32 48, !889, !DIExpression(), !892)
  call void @Vec4_Scale(ptr noundef %44, ptr noundef %46, float noundef %90) #12, !dbg !934
  call void @Mtx_MulVec4(ptr noundef %47, ptr noundef nonnull %4, ptr noundef %47) #12, !dbg !938
  call void @Vec4_Add(ptr noundef %47, ptr noundef nonnull %69, ptr noundef %47) #12, !dbg !939
  store float 1.000000e+00, ptr addrspace(271) %48, align 4, !dbg !943
    #dbg_value(ptr addrspace(271) %49, !887, !DIExpression(), !892)
    #dbg_value(i32 4, !882, !DIExpression(), !892)
    #dbg_value(i32 64, !889, !DIExpression(), !892)
  call void @Vec4_Scale(ptr noundef %50, ptr noundef %52, float noundef %90) #12, !dbg !934
  call void @Mtx_MulVec4(ptr noundef %53, ptr noundef nonnull %4, ptr noundef %53) #12, !dbg !938
  call void @Vec4_Add(ptr noundef %53, ptr noundef nonnull %69, ptr noundef %53) #12, !dbg !939
  store float 1.000000e+00, ptr addrspace(271) %54, align 4, !dbg !944
    #dbg_value(ptr addrspace(271) %55, !887, !DIExpression(), !892)
    #dbg_value(i32 5, !882, !DIExpression(), !892)
    #dbg_value(i32 80, !889, !DIExpression(), !892)
  call void @Vec4_Scale(ptr noundef %56, ptr noundef %58, float noundef %92) #12, !dbg !934
  call void @Mtx_MulVec4(ptr noundef %59, ptr noundef nonnull %4, ptr noundef %59) #12, !dbg !938
  call void @Vec4_Add(ptr noundef %59, ptr noundef nonnull %69, ptr noundef %59) #12, !dbg !939
  store float 1.000000e+00, ptr addrspace(271) %60, align 4, !dbg !945
    #dbg_value(ptr addrspace(271) %61, !887, !DIExpression(), !892)
    #dbg_value(i32 6, !882, !DIExpression(), !892)
    #dbg_value(i32 96, !889, !DIExpression(), !892)
  call void @Vec4_Scale(ptr noundef %62, ptr noundef %64, float noundef %92) #12, !dbg !934
  call void @Mtx_MulVec4(ptr noundef %65, ptr noundef nonnull %4, ptr noundef %65) #12, !dbg !938
  call void @Vec4_Add(ptr noundef %65, ptr noundef nonnull %69, ptr noundef %65) #12, !dbg !939
  store float 1.000000e+00, ptr addrspace(271) %66, align 4, !dbg !946
    #dbg_value(ptr addrspace(271) %61, !887, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !892)
    #dbg_value(i32 7, !882, !DIExpression(), !892)
    #dbg_value(i32 112, !889, !DIExpression(), !892)
    #dbg_value(i64 0, !882, !DIExpression(), !892)
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %6) #12, !dbg !947
  %93 = load float, ptr %15, align 4, !dbg !950
  call void @Vec4_Div(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %93) #12, !dbg !951
  call void @Vec4_ToFixed4(ptr noundef nonnull %7, ptr noundef nonnull %8) #12, !dbg !952
    #dbg_value(i64 1, !882, !DIExpression(), !892)
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %20) #12, !dbg !947
  %94 = load float, ptr %15, align 4, !dbg !950
  call void @Vec4_Div(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %94) #12, !dbg !951
  call void @Vec4_ToFixed4(ptr noundef nonnull %21, ptr noundef nonnull %8) #12, !dbg !952
    #dbg_value(i64 2, !882, !DIExpression(), !892)
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %22) #12, !dbg !947
  %95 = load float, ptr %15, align 4, !dbg !950
  call void @Vec4_Div(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %95) #12, !dbg !951
  call void @Vec4_ToFixed4(ptr noundef nonnull %23, ptr noundef nonnull %8) #12, !dbg !952
    #dbg_value(i64 3, !882, !DIExpression(), !892)
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %24) #12, !dbg !947
  %96 = load float, ptr %15, align 4, !dbg !950
  call void @Vec4_Div(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %96) #12, !dbg !951
  call void @Vec4_ToFixed4(ptr noundef nonnull %17, ptr noundef nonnull %8) #12, !dbg !952
    #dbg_value(i64 4, !882, !DIExpression(), !892)
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %25) #12, !dbg !947
  %97 = load float, ptr %15, align 4, !dbg !950
  call void @Vec4_Div(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %97) #12, !dbg !951
  call void @Vec4_ToFixed4(ptr noundef nonnull %26, ptr noundef nonnull %8) #12, !dbg !952
    #dbg_value(i64 5, !882, !DIExpression(), !892)
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %27) #12, !dbg !947
  %98 = load float, ptr %15, align 4, !dbg !950
  call void @Vec4_Div(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %98) #12, !dbg !951
  call void @Vec4_ToFixed4(ptr noundef nonnull %28, ptr noundef nonnull %8) #12, !dbg !952
    #dbg_value(i64 6, !882, !DIExpression(), !892)
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %29) #12, !dbg !947
  %99 = load float, ptr %15, align 4, !dbg !950
  call void @Vec4_Div(ptr noundef nonnull %8, ptr noundef nonnull %8, float noundef %99) #12, !dbg !951
  call void @Vec4_ToFixed4(ptr noundef nonnull %30, ptr noundef nonnull %8) #12, !dbg !952
    #dbg_value(i64 7, !882, !DIExpression(), !892)
    #dbg_value(ptr %7, !953, !DIExpression(), !960)
  %100 = load i32, ptr %16, align 8, !dbg !963
  %101 = icmp slt i32 %100, 1, !dbg !965
  br i1 %101, label %143, label %102, !dbg !966

102:                                              ; preds = %80
  %103 = load i32, ptr %7, align 16, !dbg !967
  %104 = add i32 %103, -28672, !dbg !968
  %105 = icmp ult i32 %104, 8193, !dbg !968
  %106 = load i32, ptr %17, align 16, !dbg !969
  %107 = add i32 %106, -28672, !dbg !970
  %108 = icmp ult i32 %107, 8193, !dbg !970
  %109 = or i1 %105, %108, !dbg !971
    #dbg_value(i1 %109, !959, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !960)
  %110 = icmp slt i32 %103, 28673, !dbg !972
  %111 = icmp sgt i32 %106, 36863, !dbg !974
  %112 = select i1 %110, i1 %111, i1 false, !dbg !974
  %113 = select i1 %112, i1 true, i1 %109, !dbg !974
    #dbg_value(i1 %113, !959, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !960)
  %114 = icmp slt i32 %106, 28673, !dbg !975
  %115 = icmp sgt i32 %103, 36863, !dbg !977
  %116 = select i1 %114, i1 %115, i1 false, !dbg !977
  %117 = or i1 %116, %113, !dbg !977
  %118 = zext i1 %117 to i32, !dbg !977
    #dbg_value(i32 %118, !959, !DIExpression(), !960)
  %119 = load i32, ptr %18, align 4, !dbg !978
  %120 = add i32 %119, -29184, !dbg !980
  %121 = icmp ult i32 %120, 7169, !dbg !980
  %122 = or disjoint i32 %118, 2, !dbg !980
    #dbg_value(i32 poison, !959, !DIExpression(), !960)
  %123 = load i32, ptr %19, align 4, !dbg !981
  %124 = add i32 %123, -29184, !dbg !983
  %125 = icmp ult i32 %124, 7169, !dbg !983
  %126 = icmp slt i32 %119, 29185, !dbg !984
  %127 = icmp sgt i32 %123, 36351, !dbg !986
  %128 = and i1 %126, %127, !dbg !986
  %129 = or i1 %128, %125, !dbg !986
  %130 = or i1 %121, %129, !dbg !986
  %131 = select i1 %130, i32 %122, i32 %118, !dbg !986
    #dbg_value(i32 %131, !959, !DIExpression(), !960)
  %132 = icmp slt i32 %123, 29185, !dbg !987
  %133 = icmp sgt i32 %119, 36351, !dbg !989
  %134 = or i32 %131, 2, !dbg !989
  %135 = and i1 %133, %132, !dbg !989
  %136 = select i1 %135, i32 %134, i32 %131, !dbg !989
    #dbg_value(i32 %136, !959, !DIExpression(), !960)
  %137 = icmp eq i32 %136, 3, !dbg !990
  br i1 %137, label %138, label %143, !dbg !991

138:                                              ; preds = %102
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 24, !dbg !992
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !992
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 32, !dbg !994
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !994
  call void @GfxLens_DrawOne(ptr noundef nonnull %7, i32 noundef %1, i32 noundef %2, i32 noundef %140, i32 noundef %142) #13, !dbg !995
  br label %143, !dbg !996

143:                                              ; preds = %80, %102, %138, %67
  %144 = add nuw nsw i64 %68, 1, !dbg !997
    #dbg_value(i64 %144, !883, !DIExpression(), !892)
  %145 = icmp eq i64 %144, 8, !dbg !998
  br i1 %145, label %146, label %67, !dbg !999, !llvm.loop !1000

146:                                              ; preds = %143
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !1003
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1003
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1003
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1003
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1003
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1003
  ret void, !dbg !1004
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !1005 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1009 dso_local void @Mtx_Transpose(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1012 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1015 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1018 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1021 dso_local void @Vec4_Div(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1022 dso_local void @Vec4_ToFixed4(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @GfxLens_PutCapture(ptr noundef writeonly initializes((0, 384)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #6 !dbg !1025 {
    #dbg_value(ptr %0, !1029, !DIExpression(), !1037)
    #dbg_value(i32 %1, !1030, !DIExpression(), !1037)
    #dbg_value(i32 %2, !1031, !DIExpression(), !1037)
  store i64 1152921504606879757, ptr %0, align 8, !dbg !1038
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1039
  store i64 14, ptr %4, align 8, !dbg !1040
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1041
    #dbg_value(ptr %5, !1029, !DIExpression(), !1037)
  store i64 1, ptr %5, align 8, !dbg !1042
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1043
  store i64 70, ptr %6, align 8, !dbg !1044
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1045
    #dbg_value(ptr %7, !1029, !DIExpression(), !1037)
  store i64 0, ptr %7, align 8, !dbg !1046
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1047
  store i64 74, ptr %8, align 8, !dbg !1048
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1049
    #dbg_value(ptr %9, !1029, !DIExpression(), !1037)
  store i64 0, ptr %9, align 8, !dbg !1050
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1051
  store i64 75, ptr %10, align 8, !dbg !1052
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1053
    #dbg_value(ptr %11, !1029, !DIExpression(), !1037)
  store i64 262480, ptr %11, align 8, !dbg !1054
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1055
  store i64 76, ptr %12, align 8, !dbg !1056
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1057
    #dbg_value(ptr %13, !1029, !DIExpression(), !1037)
  store i64 5117051104, ptr %13, align 8, !dbg !1058
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !1059
  store i64 78, ptr %14, align 8, !dbg !1060
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1061
    #dbg_value(ptr %15, !1029, !DIExpression(), !1037)
  store i64 131941395363840, ptr %15, align 8, !dbg !1062
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !1063
  store i64 24, ptr %16, align 8, !dbg !1064
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !1065
    #dbg_value(ptr %17, !1029, !DIExpression(), !1037)
  store i64 71776119077928960, ptr %17, align 8, !dbg !1066
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !1067
  store i64 64, ptr %18, align 8, !dbg !1068
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1069
    #dbg_value(ptr %19, !1029, !DIExpression(), !1037)
  store i64 7679409897482, ptr %19, align 8, !dbg !1070
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !1071
  store i64 8, ptr %20, align 8, !dbg !1072
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1073
    #dbg_value(ptr %21, !1029, !DIExpression(), !1037)
  store i64 549755813988, ptr %21, align 8, !dbg !1074
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !1075
  store i64 66, ptr %22, align 8, !dbg !1076
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1077
    #dbg_value(ptr %23, !1029, !DIExpression(), !1037)
  store i64 96, ptr %23, align 8, !dbg !1078
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !1079
  store i64 20, ptr %24, align 8, !dbg !1080
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1081
    #dbg_value(ptr %25, !1029, !DIExpression(), !1037)
  store i64 131072, ptr %25, align 8, !dbg !1082
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !1083
  store i64 71, ptr %26, align 8, !dbg !1084
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1085
    #dbg_value(ptr %27, !1029, !DIExpression(), !1037)
  store i64 70, ptr %27, align 8, !dbg !1086
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1087
  store i64 0, ptr %28, align 8, !dbg !1088
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1089
    #dbg_value(ptr %29, !1029, !DIExpression(), !1037)
  store i64 4575657223555907584, ptr %29, align 8, !dbg !1090
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1091
  store i64 1, ptr %30, align 8, !dbg !1092
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1093
    #dbg_value(ptr %31, !1029, !DIExpression(), !1037)
  store i64 1152921504606879750, ptr %31, align 8, !dbg !1094
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !1095
  store i64 14, ptr %32, align 8, !dbg !1096
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !1097
    #dbg_value(ptr %33, !1029, !DIExpression(), !1037)
  store i64 0, ptr %33, align 8, !dbg !1098
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !1099
  store i64 63, ptr %34, align 8, !dbg !1100
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !1101
    #dbg_value(ptr %35, !1029, !DIExpression(), !1037)
  %36 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1102
  %37 = and i32 %36, 1, !dbg !1103
  %38 = icmp eq i32 %37, 0, !dbg !1104
  %39 = select i1 %38, i64 2305843036661353984, i64 2305843036661350400, !dbg !1105
  store i64 %39, ptr %35, align 8, !dbg !1106
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !1107
  store i64 6, ptr %40, align 8, !dbg !1108
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !1109
    #dbg_value(ptr %41, !1029, !DIExpression(), !1037)
  store i64 68, ptr %41, align 8, !dbg !1110
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !1111
  store i64 66, ptr %42, align 8, !dbg !1112
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !1113
    #dbg_value(ptr %43, !1029, !DIExpression(), !1037)
  store i64 0, ptr %43, align 8, !dbg !1114
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !1115
  store i64 71, ptr %44, align 8, !dbg !1116
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !1117
    #dbg_value(ptr %45, !1029, !DIExpression(), !1037)
  store i64 278, ptr %45, align 8, !dbg !1118
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !1119
  store i64 0, ptr %46, align 8, !dbg !1120
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !1121
    #dbg_value(ptr %47, !1029, !DIExpression(), !1037)
  store i64 4575657223564329088, ptr %47, align 8, !dbg !1122
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !1123
  store i64 1, ptr %48, align 8, !dbg !1124
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !1125
    #dbg_value(ptr %49, !1029, !DIExpression(), !1037)
    #dbg_value(i32 0, !1036, !DIExpression(), !1037)
    #dbg_value(i32 4, !1034, !DIExpression(), !1037)
  %50 = icmp eq i32 %1, 0, !dbg !1126
  %51 = icmp eq i32 %2, 1, !dbg !1128
  %52 = select i1 %51, i32 512, i32 0, !dbg !1128
  %53 = select i1 %50, i32 4, i32 3, !dbg !1128
  %54 = select i1 %50, i32 0, i32 %52, !dbg !1128
    #dbg_value(i32 %54, !1036, !DIExpression(), !1037)
    #dbg_value(i32 %53, !1034, !DIExpression(), !1037)
    #dbg_value(i32 %54, !1035, !DIExpression(), !1037)
  store i64 4899916394579132432, ptr %49, align 8, !dbg !1129
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 344, !dbg !1130
  store i64 21331, ptr %55, align 8, !dbg !1131
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 352, !dbg !1132
    #dbg_value(ptr %56, !1029, !DIExpression(), !1037)
    #dbg_value(i32 0, !1032, !DIExpression(), !1037)
  %57 = or disjoint i32 %54, 3
  %58 = or disjoint i32 %54, 32
  %59 = shl nuw nsw i32 %58, %53
  %60 = or disjoint i32 %59, 469762048
  %61 = zext nneg i32 %60 to i64
  %62 = zext nneg i32 %54 to i64, !dbg !1133
    #dbg_value(i64 0, !1032, !DIExpression(), !1037)
  %63 = select i1 %51, i32 %57, i32 0, !dbg !1134
  %64 = shl nuw nsw i32 %63, %53
  %65 = zext nneg i32 %64 to i64, !dbg !1140
  store i64 %65, ptr %56, align 8, !dbg !1140
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 360, !dbg !1140
  store i64 2013296640, ptr %66, align 8, !dbg !1140
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 368, !dbg !1140
    #dbg_value(ptr %67, !1029, !DIExpression(), !1037)
  store i64 %61, ptr %67, align 8, !dbg !1141
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 376, !dbg !1142
  store i64 2281732352, ptr %68, align 8, !dbg !1143
    #dbg_value(ptr %56, !1029, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !1037)
    #dbg_value(i64 1, !1032, !DIExpression(), !1037)
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !1144
    #dbg_value(ptr %69, !1029, !DIExpression(), !1037)
    #dbg_value(i64 1, !1032, !DIExpression(), !1037)
  %70 = or disjoint i64 %62, 32, !dbg !1145
  br label %71, !dbg !1147

71:                                               ; preds = %3, %71
  %72 = phi i64 [ %70, %3 ], [ %92, %71 ]
  %73 = phi ptr [ %69, %3 ], [ %89, %71 ]
  %74 = phi i64 [ 1, %3 ], [ %90, %71 ]
    #dbg_value(ptr %73, !1029, !DIExpression(), !1037)
    #dbg_value(i64 %74, !1032, !DIExpression(), !1037)
  %75 = trunc nuw nsw i64 %72 to i32, !dbg !1149
  %76 = shl nuw nsw i32 %75, %53, !dbg !1149
  %77 = zext nneg i32 %76 to i64, !dbg !1151
  store i64 %77, ptr %73, align 8, !dbg !1152
  %78 = shl nuw nsw i64 %74, 8, !dbg !1153
  %79 = add nuw nsw i64 %78, 2013296640
  %80 = getelementptr inbounds nuw i8, ptr %73, i64 8, !dbg !1154
  store i64 %79, ptr %80, align 8, !dbg !1155
  %81 = getelementptr inbounds nuw i8, ptr %73, i64 16, !dbg !1156
    #dbg_value(ptr %81, !1029, !DIExpression(), !1037)
  %82 = trunc i64 %72 to i32, !dbg !1157
  %83 = add i32 %82, 32, !dbg !1157
  %84 = shl nuw nsw i32 %83, %53, !dbg !1157
  %85 = add nuw nsw i32 %84, 469762048, !dbg !1158
  %86 = zext nneg i32 %85 to i64, !dbg !1159
  store i64 %86, ptr %81, align 8, !dbg !1160
  %87 = add nuw nsw i64 %78, 2281732352
  %88 = getelementptr inbounds nuw i8, ptr %73, i64 24, !dbg !1161
  store i64 %87, ptr %88, align 8, !dbg !1162
  %89 = getelementptr inbounds nuw i8, ptr %73, i64 32, !dbg !1144
    #dbg_value(ptr %89, !1029, !DIExpression(), !1037)
  %90 = add nuw nsw i64 %74, 1, !dbg !1163
    #dbg_value(i64 %90, !1032, !DIExpression(), !1037)
  %91 = shl nuw nsw i64 %90, 5, !dbg !1164
  %92 = add nuw nsw i64 %91, %62, !dbg !1165
    #dbg_value(i64 %92, !1033, !DIExpression(), !1037)
  %93 = icmp eq i64 %90, 15, !dbg !1166
  br i1 %93, label %94, label %71, !dbg !1167

94:                                               ; preds = %71
  %95 = trunc nuw nsw i64 %92 to i32, !dbg !1168
  %96 = shl nuw nsw i32 %95, %53, !dbg !1168
  %97 = zext nneg i32 %96 to i64, !dbg !1170
  store i64 %97, ptr %89, align 8, !dbg !1171
  %98 = getelementptr inbounds nuw i8, ptr %73, i64 40, !dbg !1172
  store i64 2013300480, ptr %98, align 8, !dbg !1173
  %99 = getelementptr inbounds nuw i8, ptr %73, i64 48, !dbg !1174
    #dbg_value(ptr %99, !1029, !DIExpression(), !1037)
  %100 = trunc nuw i64 %92 to i32, !dbg !1175
  %101 = or disjoint i32 %100, 31, !dbg !1175
  %102 = shl nuw nsw i32 %101, %53, !dbg !1175
  %103 = or disjoint i32 %102, 469762048, !dbg !1176
  %104 = zext nneg i32 %103 to i64, !dbg !1177
  store i64 %104, ptr %99, align 8, !dbg !1178
  %105 = getelementptr inbounds nuw i8, ptr %73, i64 56, !dbg !1179
  store i64 2281736192, ptr %105, align 8, !dbg !1180
  %106 = getelementptr inbounds nuw i8, ptr %73, i64 64, !dbg !1144
    #dbg_value(ptr %106, !1029, !DIExpression(), !1037)
    #dbg_value(i64 poison, !1032, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1037)
  store i64 1152921504606879750, ptr %106, align 8, !dbg !1181
  %107 = getelementptr inbounds nuw i8, ptr %73, i64 72, !dbg !1182
  store i64 14, ptr %107, align 8, !dbg !1183
  %108 = getelementptr inbounds nuw i8, ptr %73, i64 80, !dbg !1184
    #dbg_value(ptr %108, !1029, !DIExpression(), !1037)
  %109 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1185
  %110 = and i32 %109, 1, !dbg !1186
  %111 = icmp eq i32 %110, 0, !dbg !1187
  %112 = select i1 %111, i64 524400, i64 524288, !dbg !1188
  store i64 %112, ptr %108, align 8, !dbg !1189
  %113 = getelementptr inbounds nuw i8, ptr %73, i64 88, !dbg !1190
  store i64 76, ptr %113, align 8, !dbg !1191
  %114 = getelementptr inbounds nuw i8, ptr %73, i64 96, !dbg !1192
    #dbg_value(ptr %114, !1029, !DIExpression(), !1037)
  store i64 125344325595136, ptr %114, align 8, !dbg !1193
  %115 = getelementptr inbounds nuw i8, ptr %73, i64 104, !dbg !1194
  store i64 24, ptr %115, align 8, !dbg !1195
  %116 = getelementptr inbounds nuw i8, ptr %73, i64 112, !dbg !1196
    #dbg_value(ptr %116, !1029, !DIExpression(), !1037)
  %117 = getelementptr inbounds nuw i8, ptr %73, i64 120, !dbg !1197
  %118 = icmp eq i32 %2, 0, !dbg !1199
  %119 = select i1 %118, i64 125819314606440448, i64 125819314623152384, !dbg !1199
  %120 = select i1 %50, i64 125819314623152128, i64 %119, !dbg !1199
  store i64 %120, ptr %116, align 8, !dbg !1197
  store i64 64, ptr %117, align 8, !dbg !1197
  %121 = getelementptr inbounds nuw i8, ptr %73, i64 128, !dbg !1197
    #dbg_value(ptr %121, !1029, !DIExpression(), !1037)
  store i64 458752, ptr %121, align 8, !dbg !1200
  %122 = getelementptr inbounds nuw i8, ptr %73, i64 136, !dbg !1201
  store i64 71, ptr %122, align 8, !dbg !1202
  %123 = getelementptr inbounds nuw i8, ptr %73, i64 144, !dbg !1203
    #dbg_value(ptr %123, !1029, !DIExpression(), !1037)
  store i64 5117051104, ptr %123, align 8, !dbg !1204
  %124 = getelementptr inbounds nuw i8, ptr %73, i64 152, !dbg !1205
  store i64 78, ptr %124, align 8, !dbg !1206
  %125 = getelementptr inbounds nuw i8, ptr %73, i64 160, !dbg !1207
    #dbg_value(ptr %125, !1029, !DIExpression(), !1037)
  store i64 0, ptr %125, align 8, !dbg !1208
  %126 = getelementptr inbounds nuw i8, ptr %73, i64 168, !dbg !1209
  store i64 8, ptr %126, align 8, !dbg !1210
  %127 = getelementptr inbounds nuw i8, ptr %73, i64 176, !dbg !1211
    #dbg_value(ptr %127, !1029, !DIExpression(), !1037)
  ret ptr %127, !dbg !1212
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxLens_Draw(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1213 {
    #dbg_value(i32 %0, !1215, !DIExpression(), !1236)
    #dbg_value(i32 %1, !1216, !DIExpression(), !1236)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), !1235, !DIExpression(), !1236)
    #dbg_value(i32 0, !1218, !DIExpression(), !1236)
  %3 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 16), align 4, !dbg !1237
  %4 = icmp eq i32 %3, 0, !dbg !1241
    #dbg_value(i32 1, !1218, !DIExpression(), !1236)
  %5 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 64), align 4
  %6 = icmp eq i32 %5, 0, !dbg !1242
  %7 = select i1 %4, i1 %6, i1 false, !dbg !1243
    #dbg_value(i32 2, !1218, !DIExpression(), !1236)
  %8 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 112), align 4
  %9 = icmp eq i32 %8, 0, !dbg !1244
  %10 = select i1 %7, i1 %9, i1 false, !dbg !1243
    #dbg_value(i32 3, !1218, !DIExpression(), !1236)
  %11 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 160), align 4
  %12 = icmp eq i32 %11, 0, !dbg !1245
  %13 = select i1 %10, i1 %12, i1 false, !dbg !1243
    #dbg_value(i32 4, !1218, !DIExpression(), !1236)
  %14 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 208), align 4
  %15 = icmp eq i32 %14, 0, !dbg !1246
  %16 = select i1 %13, i1 %15, i1 false, !dbg !1243
    #dbg_value(i32 5, !1218, !DIExpression(), !1236)
  %17 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 256), align 4
  %18 = icmp eq i32 %17, 0, !dbg !1247
  %19 = select i1 %16, i1 %18, i1 false, !dbg !1243
    #dbg_value(i32 6, !1218, !DIExpression(), !1236)
  %20 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 304), align 4
  %21 = icmp eq i32 %20, 0, !dbg !1248
  %22 = select i1 %19, i1 %21, i1 false, !dbg !1243
    #dbg_value(i32 7, !1218, !DIExpression(), !1236)
  %23 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gGfxLens to ptr addrspace(271)), i32 352), align 4
  %24 = icmp eq i32 %23, 0, !dbg !1249
  %25 = select i1 %22, i1 %24, i1 false, !dbg !1243
  br i1 %25, label %73, label %26, !dbg !1243

26:                                               ; preds = %2
  %27 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gGfxLens, i64 384), align 4, !dbg !1250
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1251
  tail call void @TexFile_UploadPacked(ptr noundef %28, i32 noundef 12032, i32 noundef 11776) #12, !dbg !1252
  tail call void @Dma_AddTexFlush() #12, !dbg !1253
  %29 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gGfxLens, i64 384), align 4, !dbg !1254
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !1255
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !1256
    #dbg_value(ptr addrspace(271) %31, !1219, !DIExpression(), !1236)
  tail call void @Gfx_AddDefaultEnv() #12, !dbg !1257
  %32 = tail call ptr @Dma_BeginDirect() #12, !dbg !1258
    #dbg_value(ptr addrspace(271) poison, !1217, !DIExpression(), !1236)
  %33 = tail call ptr @GfxLens_PutCapture(ptr noundef %32, i32 noundef %0, i32 noundef %1) #13, !dbg !1259
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !1260
    #dbg_value(ptr addrspace(271) %34, !1217, !DIExpression(), !1236)
  store i64 1152921504606879754, ptr addrspace(271) %34, align 8, !dbg !1261
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !1262
  store i64 14, ptr addrspace(271) %35, align 8, !dbg !1263
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !1264
    #dbg_value(ptr addrspace(271) %36, !1217, !DIExpression(), !1236)
  store i64 84, ptr addrspace(271) %36, align 8, !dbg !1265
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 24, !dbg !1266
  store i64 66, ptr addrspace(271) %37, align 8, !dbg !1267
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 32, !dbg !1268
    #dbg_value(ptr addrspace(271) %38, !1217, !DIExpression(), !1236)
  store i64 74, ptr addrspace(271) %38, align 8, !dbg !1269
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 40, !dbg !1270
  store i64 67, ptr addrspace(271) %39, align 8, !dbg !1271
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 48, !dbg !1272
    #dbg_value(ptr addrspace(271) %40, !1217, !DIExpression(), !1236)
  store i64 0, ptr addrspace(271) %40, align 8, !dbg !1273
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 56, !dbg !1274
  store i64 74, ptr addrspace(271) %41, align 8, !dbg !1275
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 64, !dbg !1276
    #dbg_value(ptr addrspace(271) %42, !1217, !DIExpression(), !1236)
  store i64 0, ptr addrspace(271) %42, align 8, !dbg !1277
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 72, !dbg !1278
  store i64 75, ptr addrspace(271) %43, align 8, !dbg !1279
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 80, !dbg !1280
    #dbg_value(ptr addrspace(271) %44, !1217, !DIExpression(), !1236)
  store i64 131084, ptr addrspace(271) %44, align 8, !dbg !1281
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 88, !dbg !1282
  store i64 71, ptr addrspace(271) %45, align 8, !dbg !1283
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 96, !dbg !1284
    #dbg_value(ptr addrspace(271) %46, !1217, !DIExpression(), !1236)
  store i64 131084, ptr addrspace(271) %46, align 8, !dbg !1285
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 104, !dbg !1286
  store i64 72, ptr addrspace(271) %47, align 8, !dbg !1287
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 112, !dbg !1288
    #dbg_value(ptr addrspace(271) %48, !1217, !DIExpression(), !1236)
  store i64 5, ptr addrspace(271) %48, align 8, !dbg !1289
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 120, !dbg !1290
  store i64 8, ptr addrspace(271) %49, align 8, !dbg !1291
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 128, !dbg !1292
    #dbg_value(ptr addrspace(271) %50, !1217, !DIExpression(), !1236)
  store i64 5, ptr addrspace(271) %50, align 8, !dbg !1293
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 136, !dbg !1294
  store i64 9, ptr addrspace(271) %51, align 8, !dbg !1295
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 144, !dbg !1296
    #dbg_value(ptr addrspace(271) %52, !1217, !DIExpression(), !1236)
  %53 = tail call i32 @Tex_Log2Size(i32 noundef 256) #12, !dbg !1297
    #dbg_value(i32 %53, !1233, !DIExpression(), !1236)
  %54 = tail call i32 @Tex_Log2Size(i32 noundef 256) #12, !dbg !1298
    #dbg_value(i32 %54, !1234, !DIExpression(), !1236)
  %55 = sext i32 %53 to i64, !dbg !1299
  %56 = shl nsw i64 %55, 26, !dbg !1300
  %57 = sext i32 %54 to i64, !dbg !1301
  %58 = shl nsw i64 %57, 30, !dbg !1302
  %59 = or i64 %56, %58, !dbg !1303
  %60 = or disjoint i64 %59, 76288, !dbg !1303
  store i64 %60, ptr addrspace(271) %52, align 8, !dbg !1304
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 152, !dbg !1305
  store i64 6, ptr addrspace(271) %61, align 8, !dbg !1306
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 160, !dbg !1307
    #dbg_value(ptr addrspace(271) %62, !1217, !DIExpression(), !1236)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 48, !dbg !1308
  %64 = load i64, ptr addrspace(271) %63, align 8, !dbg !1308
  %65 = or i64 %64, 1618498295967488, !dbg !1309
  store i64 %65, ptr addrspace(271) %62, align 8, !dbg !1310
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 168, !dbg !1311
  store i64 7, ptr addrspace(271) %66, align 8, !dbg !1312
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 176, !dbg !1313
    #dbg_value(ptr addrspace(271) %67, !1217, !DIExpression(), !1236)
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1314
  tail call void @Dma_EndDirect(ptr noundef %68) #12, !dbg !1315
  %69 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1316
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 3136, !dbg !1317
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !1317
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !1316
  tail call void @GfxLens_DrawAll(ptr noundef %72, i32 noundef %0, i32 noundef %1) #13, !dbg !1318
  br label %73, !dbg !1319

73:                                               ; preds = %2, %26
  ret void, !dbg !1320
}

; Function Attrs: noimplicitfloat
declare !dbg !1321 dso_local void @TexFile_UploadPacked(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1333 dso_local void @Dma_AddTexFlush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1334 dso_local i32 @Tex_Log2Size(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxLens_DrawFull() local_unnamed_addr #0 !dbg !1337 {
  tail call void @GfxLens_Draw(i32 noundef 0, i32 noundef 0) #13, !dbg !1338
  ret void, !dbg !1339
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @GfxAlphaKey_BuildClut(ptr noundef writeonly captures(none) initializes((0, 4)) %0) local_unnamed_addr #7 !dbg !1340 {
    #dbg_value(ptr %0, !1345, !DIExpression(), !1352)
  store i8 0, ptr %0, align 1, !dbg !1353
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !1354
  store i8 0, ptr %2, align 1, !dbg !1355
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !1356
  store i8 0, ptr %3, align 1, !dbg !1357
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3, !dbg !1358
  store i8 0, ptr %4, align 1, !dbg !1359
    #dbg_value(i32 0, !1350, !DIExpression(), !1352)
  br label %5, !dbg !1360

5:                                                ; preds = %1, %34
  %6 = phi i64 [ 0, %1 ], [ %40, %34 ]
    #dbg_value(i64 %6, !1350, !DIExpression(), !1352)
  %7 = trunc nuw nsw i64 %6 to i32, !dbg !1361
  %8 = and i32 %7, 231, !dbg !1361
  %9 = trunc i64 %6 to i32, !dbg !1364
  %10 = shl i32 %9, 1, !dbg !1364
  %11 = and i32 %10, 16, !dbg !1364
  %12 = or disjoint i32 %11, %8, !dbg !1365
  %13 = lshr i32 %7, 1, !dbg !1366
  %14 = and i32 %13, 8, !dbg !1366
  %15 = or disjoint i32 %12, %14, !dbg !1367
  %16 = shl nuw nsw i32 %15, 2, !dbg !1368
    #dbg_value(i32 %16, !1351, !DIExpression(), !1352)
  %17 = icmp samesign ugt i64 %6, 243, !dbg !1369
  br i1 %17, label %18, label %30, !dbg !1371

18:                                               ; preds = %5
  %19 = mul nuw nsw i64 %6, 3, !dbg !1372
  %20 = getelementptr i8, ptr @__const.GfxAlphaKey_BuildClut.rgb, i64 %19, !dbg !1374
  %21 = getelementptr i8, ptr %20, i64 -732, !dbg !1374
  %22 = load i8, ptr %21, align 1, !dbg !1375
  %23 = zext nneg i32 %16 to i64, !dbg !1376
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 %23, !dbg !1376
  store i8 %22, ptr %24, align 1, !dbg !1377
  %25 = getelementptr i8, ptr %20, i64 -731, !dbg !1378
  %26 = load i8, ptr %25, align 1, !dbg !1379
  %27 = getelementptr inbounds nuw i8, ptr %24, i64 1, !dbg !1380
  store i8 %26, ptr %27, align 1, !dbg !1381
  %28 = getelementptr i8, ptr %20, i64 -730, !dbg !1382
  %29 = load i8, ptr %28, align 1, !dbg !1383
  br label %34, !dbg !1384

30:                                               ; preds = %5
  %31 = zext nneg i32 %16 to i64, !dbg !1385
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 %31, !dbg !1385
  store i8 0, ptr %32, align 1, !dbg !1387
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 1, !dbg !1388
  store i8 0, ptr %33, align 1, !dbg !1389
  br label %34

34:                                               ; preds = %18, %30
  %35 = phi ptr [ %24, %18 ], [ %32, %30 ]
  %36 = phi i8 [ %29, %18 ], [ 0, %30 ]
  %37 = phi i8 [ 48, %18 ], [ 0, %30 ]
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 2, !dbg !1390
  store i8 %36, ptr %38, align 1, !dbg !1390
  %39 = getelementptr inbounds nuw i8, ptr %35, i64 3, !dbg !1390
  store i8 %37, ptr %39, align 1, !dbg !1390
  %40 = add nuw nsw i64 %6, 1, !dbg !1391
    #dbg_value(i64 %40, !1350, !DIExpression(), !1352)
  %41 = icmp eq i64 %40, 255, !dbg !1392
  br i1 %41, label %42, label %5, !dbg !1393, !llvm.loop !1394

42:                                               ; preds = %34
    #dbg_value(i64 255, !1350, !DIExpression(), !1352)
    #dbg_value(i32 1020, !1351, !DIExpression(), !1352)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 1020, !dbg !1385
  store i8 0, ptr %43, align 1, !dbg !1398
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 1021, !dbg !1388
  store i8 0, ptr %44, align 1, !dbg !1399
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 1022, !dbg !1400
  store i8 0, ptr %45, align 1, !dbg !1401
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 1023, !dbg !1402
  store i8 0, ptr %46, align 1, !dbg !1403
    #dbg_value(i64 256, !1350, !DIExpression(), !1352)
  ret void, !dbg !1404
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxAlphaKey_Init() local_unnamed_addr #0 !dbg !1405 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 1216, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !1406
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1407
  store ptr addrspace(271) %2, ptr @gGfxAlphaKey, align 4, !dbg !1408
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 1216) #12, !dbg !1409
  %4 = load ptr addrspace(271), ptr @gGfxAlphaKey, align 4, !dbg !1410
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1410
  tail call void @GfxClut_InitPacket(ptr noundef %5, i16 noundef 16020) #12, !dbg !1411
  %6 = load ptr addrspace(271), ptr @gGfxAlphaKey, align 4, !dbg !1412
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1168, !dbg !1413
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1413
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1412
    #dbg_value(ptr %9, !1345, !DIExpression(), !1414)
  store i8 0, ptr %9, align 1, !dbg !1416
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 1, !dbg !1417
  store i8 0, ptr %10, align 1, !dbg !1418
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 2, !dbg !1419
  store i8 0, ptr %11, align 1, !dbg !1420
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 3, !dbg !1421
  store i8 0, ptr %12, align 1, !dbg !1422
    #dbg_value(i32 0, !1350, !DIExpression(), !1414)
  br label %13, !dbg !1423

13:                                               ; preds = %41, %0
  %14 = phi i64 [ 0, %0 ], [ %47, %41 ]
    #dbg_value(i64 %14, !1350, !DIExpression(), !1414)
  %15 = trunc i64 %14 to i32, !dbg !1424
  %16 = and i32 %15, 231, !dbg !1424
  %17 = shl i32 %15, 1, !dbg !1425
  %18 = and i32 %17, 16, !dbg !1425
  %19 = or disjoint i32 %18, %16, !dbg !1426
  %20 = lshr i32 %15, 1, !dbg !1427
  %21 = and i32 %20, 8, !dbg !1427
  %22 = or disjoint i32 %19, %21, !dbg !1428
  %23 = shl nuw nsw i32 %22, 2, !dbg !1429
    #dbg_value(i32 %23, !1351, !DIExpression(), !1414)
  %24 = icmp samesign ugt i64 %14, 243, !dbg !1430
  br i1 %24, label %25, label %37, !dbg !1431

25:                                               ; preds = %13
  %26 = mul nuw nsw i64 %14, 3, !dbg !1432
  %27 = getelementptr i8, ptr @__const.GfxAlphaKey_BuildClut.rgb, i64 %26, !dbg !1433
  %28 = getelementptr i8, ptr %27, i64 -732, !dbg !1433
  %29 = load i8, ptr %28, align 1, !dbg !1434
  %30 = zext nneg i32 %23 to i64, !dbg !1435
  %31 = getelementptr inbounds nuw i8, ptr %9, i64 %30, !dbg !1435
  store i8 %29, ptr %31, align 1, !dbg !1436
  %32 = getelementptr i8, ptr %27, i64 -731, !dbg !1437
  %33 = load i8, ptr %32, align 1, !dbg !1438
  %34 = getelementptr inbounds nuw i8, ptr %31, i64 1, !dbg !1439
  store i8 %33, ptr %34, align 1, !dbg !1440
  %35 = getelementptr i8, ptr %27, i64 -730, !dbg !1441
  %36 = load i8, ptr %35, align 1, !dbg !1442
  br label %41, !dbg !1443

37:                                               ; preds = %13
  %38 = zext nneg i32 %23 to i64, !dbg !1444
  %39 = getelementptr inbounds nuw i8, ptr %9, i64 %38, !dbg !1444
  store i8 0, ptr %39, align 1, !dbg !1445
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 1, !dbg !1446
  store i8 0, ptr %40, align 1, !dbg !1447
  br label %41

41:                                               ; preds = %37, %25
  %42 = phi ptr [ %31, %25 ], [ %39, %37 ]
  %43 = phi i8 [ %36, %25 ], [ 0, %37 ]
  %44 = phi i8 [ 48, %25 ], [ 0, %37 ]
  %45 = getelementptr inbounds nuw i8, ptr %42, i64 2, !dbg !1448
  store i8 %43, ptr %45, align 1, !dbg !1448
  %46 = getelementptr inbounds nuw i8, ptr %42, i64 3, !dbg !1448
  store i8 %44, ptr %46, align 1, !dbg !1448
  %47 = add nuw nsw i64 %14, 1, !dbg !1449
    #dbg_value(i64 %47, !1350, !DIExpression(), !1414)
  %48 = icmp eq i64 %47, 255, !dbg !1450
  br i1 %48, label %49, label %13, !dbg !1451, !llvm.loop !1452

49:                                               ; preds = %41
    #dbg_value(i64 255, !1350, !DIExpression(), !1414)
    #dbg_value(i32 1020, !1351, !DIExpression(), !1414)
  %50 = getelementptr inbounds nuw i8, ptr %9, i64 1020, !dbg !1444
  store i8 0, ptr %50, align 1, !dbg !1455
  %51 = getelementptr inbounds nuw i8, ptr %9, i64 1021, !dbg !1446
  store i8 0, ptr %51, align 1, !dbg !1456
  %52 = getelementptr inbounds nuw i8, ptr %9, i64 1022, !dbg !1457
  store i8 0, ptr %52, align 1, !dbg !1458
  %53 = getelementptr inbounds nuw i8, ptr %9, i64 1023, !dbg !1459
  store i8 0, ptr %53, align 1, !dbg !1460
    #dbg_value(i64 256, !1350, !DIExpression(), !1414)
  ret void, !dbg !1461
}

; Function Attrs: noimplicitfloat
declare !dbg !1462 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1466 dso_local void @GfxClut_InitPacket(ptr noundef, i16 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxAlphaKey_Term() local_unnamed_addr #0 !dbg !1488 {
  %1 = load ptr addrspace(271), ptr @gGfxAlphaKey, align 4, !dbg !1489
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1489
  tail call void @Heap_Free(ptr noundef %2) #12, !dbg !1490
  store ptr addrspace(271) null, ptr @gGfxAlphaKey, align 4, !dbg !1491
  ret void, !dbg !1492
}

; Function Attrs: noimplicitfloat
declare !dbg !1493 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxAlphaKey_Draw() local_unnamed_addr #0 !dbg !1496 {
  tail call void @Port_GsMarker(i32 noundef 2) #12, !dbg !1497
  %1 = load ptr addrspace(271), ptr @gGfxAlphaKey, align 4, !dbg !1498
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1172, !dbg !1499
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1498
  tail call void @Dma_AddData(ptr noundef %3, i32 noundef 16) #12, !dbg !1500
  tail call void @Dma_AddTexFlush() #12, !dbg !1501
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #12, !dbg !1502
  %4 = load ptr addrspace(271), ptr @gGfxAlphaKey, align 4, !dbg !1503
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1204, !dbg !1504
  %6 = load i16, ptr addrspace(271) %5, align 4, !dbg !1504
  %7 = zext i16 %6 to i32, !dbg !1503
  tail call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %7, i64 noundef 68) #13, !dbg !1505
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #12, !dbg !1506
  ret void, !dbg !1507
}

; Function Attrs: noimplicitfloat
declare !dbg !1508 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1511 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @GfxWater_Reset() local_unnamed_addr #8 !dbg !1514 {
    #dbg_value(i32 0, !1516, !DIExpression(), !1517)
    #dbg_value(i32 0, !1516, !DIExpression(), !1517)
  %1 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1518
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !1521
  store float 0x3FAEB851E0000000, ptr addrspace(271) %2, align 4, !dbg !1522
  %3 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1523
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1524
  store float 0x3FA47AE140000000, ptr addrspace(271) %4, align 4, !dbg !1525
    #dbg_value(i32 0, !1526, !DIExpression(), !1535)
    #dbg_value(i8 92, !1531, !DIExpression(), !1535)
    #dbg_value(i8 92, !1532, !DIExpression(), !1535)
    #dbg_value(i8 -128, !1533, !DIExpression(), !1535)
    #dbg_value(i32 128, !1534, !DIExpression(), !1535)
  %5 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1537
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1538
  store i32 -2139071396, ptr addrspace(271) %6, align 4, !dbg !1539
    #dbg_value(i32 1, !1516, !DIExpression(), !1517)
  %7 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1518
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !1521
  store float 0x3FAEB851E0000000, ptr addrspace(271) %8, align 4, !dbg !1540
  %9 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1523
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !1524
  store float 0x3FA47AE140000000, ptr addrspace(271) %10, align 4, !dbg !1541
    #dbg_value(i32 1, !1526, !DIExpression(), !1535)
  %11 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1537
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !1538
  store i32 -2139071396, ptr addrspace(271) %12, align 4, !dbg !1542
    #dbg_value(i32 2, !1516, !DIExpression(), !1517)
  ret void, !dbg !1543
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @GfxWater_SetColor(i32 noundef %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, i32 noundef %4) local_unnamed_addr #8 !dbg !1527 {
    #dbg_value(i32 %0, !1526, !DIExpression(), !1544)
    #dbg_value(i8 %1, !1531, !DIExpression(), !1544)
    #dbg_value(i8 %2, !1532, !DIExpression(), !1544)
    #dbg_value(i8 %3, !1533, !DIExpression(), !1544)
    #dbg_value(i32 %4, !1534, !DIExpression(), !1544)
  %6 = zext i8 %1 to i32, !dbg !1545
  %7 = shl i32 %4, 24, !dbg !1546
  %8 = or disjoint i32 %7, %6, !dbg !1547
  %9 = zext i8 %3 to i32, !dbg !1548
  %10 = shl nuw nsw i32 %9, 16, !dbg !1549
  %11 = zext i8 %2 to i32, !dbg !1550
  %12 = shl nuw nsw i32 %11, 8, !dbg !1551
  %13 = or disjoint i32 %10, %12, !dbg !1552
  %14 = or disjoint i32 %8, %13, !dbg !1553
  %15 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1554
  %16 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %15, i32 %0, !dbg !1554
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !1555
  store i32 %14, ptr addrspace(271) %17, align 4, !dbg !1556
  ret void, !dbg !1557
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxWater_Init() local_unnamed_addr #0 !dbg !1558 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 40, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !1559
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1560
  store ptr addrspace(271) %2, ptr @gGfxWater, align 4, !dbg !1561
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 40) #12, !dbg !1562
    #dbg_value(i32 0, !1516, !DIExpression(), !1563)
    #dbg_value(i32 0, !1516, !DIExpression(), !1563)
  %4 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1565
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1566
  store float 0x3FAEB851E0000000, ptr addrspace(271) %5, align 4, !dbg !1567
  %6 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1568
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !1569
  store float 0x3FA47AE140000000, ptr addrspace(271) %7, align 4, !dbg !1570
    #dbg_value(i32 0, !1526, !DIExpression(), !1571)
    #dbg_value(i8 92, !1531, !DIExpression(), !1571)
    #dbg_value(i8 92, !1532, !DIExpression(), !1571)
    #dbg_value(i8 -128, !1533, !DIExpression(), !1571)
    #dbg_value(i32 128, !1534, !DIExpression(), !1571)
  %8 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1573
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !1574
  store i32 -2139071396, ptr addrspace(271) %9, align 4, !dbg !1575
    #dbg_value(i32 1, !1516, !DIExpression(), !1563)
  %10 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1565
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !1566
  store float 0x3FAEB851E0000000, ptr addrspace(271) %11, align 4, !dbg !1576
  %12 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1568
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !1569
  store float 0x3FA47AE140000000, ptr addrspace(271) %13, align 4, !dbg !1577
    #dbg_value(i32 1, !1526, !DIExpression(), !1571)
  %14 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1573
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 36, !dbg !1574
  store i32 -2139071396, ptr addrspace(271) %15, align 4, !dbg !1578
    #dbg_value(i32 2, !1516, !DIExpression(), !1563)
  ret void, !dbg !1579
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxWater_Term() local_unnamed_addr #0 !dbg !1580 {
  %1 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1581
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1583
  br i1 %2, label %5, label %3, !dbg !1584

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1585
  tail call void @Heap_Free(ptr noundef %4) #12, !dbg !1587
  store ptr addrspace(271) null, ptr @gGfxWater, align 4, !dbg !1588
  br label %5, !dbg !1589

5:                                                ; preds = %3, %0
  ret void, !dbg !1590
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxWater_LoadStageColor() local_unnamed_addr #0 !dbg !1591 {
  %1 = tail call ptr @BtlStage_GetList90() #12, !dbg !1603
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1604
    #dbg_value(ptr addrspace(271) %2, !1593, !DIExpression(), !1605)
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1606
  br i1 %3, label %36, label %4, !dbg !1608

4:                                                ; preds = %0
  %5 = load i32, ptr addrspace(271) %2, align 4, !dbg !1609
  %6 = and i32 %5, 1, !dbg !1612
  %7 = icmp eq i32 %6, 0, !dbg !1613
  br i1 %7, label %36, label %8, !dbg !1614

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !1615
  %10 = load i8, ptr addrspace(271) %9, align 4, !dbg !1615
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5, !dbg !1617
  %12 = load i16, ptr addrspace(271) %11, align 1, !dbg !1617
  %13 = zext i16 %12 to i32, !dbg !1617
  %14 = shl nuw nsw i32 %13, 8, !dbg !1617
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 7, !dbg !1618
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !1618
  %17 = zext i8 %16 to i32, !dbg !1619
    #dbg_value(i32 0, !1526, !DIExpression(), !1620)
    #dbg_value(i8 %10, !1531, !DIExpression(), !1620)
    #dbg_value(i8 poison, !1532, !DIExpression(), !1620)
    #dbg_value(i8 poison, !1533, !DIExpression(), !1620)
    #dbg_value(i32 %17, !1534, !DIExpression(), !1620)
  %18 = zext i8 %10 to i32, !dbg !1622
  %19 = shl nuw i32 %17, 24, !dbg !1623
  %20 = or disjoint i32 %14, %18, !dbg !1624
  %21 = or disjoint i32 %20, %19, !dbg !1625
  %22 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1626
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !1627
  store i32 %21, ptr addrspace(271) %23, align 4, !dbg !1628
  %24 = load i8, ptr addrspace(271) %9, align 4, !dbg !1629
  %25 = load i16, ptr addrspace(271) %11, align 1, !dbg !1630
  %26 = zext i16 %25 to i32, !dbg !1630
  %27 = shl nuw nsw i32 %26, 8, !dbg !1630
  %28 = load i8, ptr addrspace(271) %15, align 1, !dbg !1631
  %29 = zext i8 %28 to i32, !dbg !1632
    #dbg_value(i32 1, !1526, !DIExpression(), !1633)
    #dbg_value(i8 %24, !1531, !DIExpression(), !1633)
    #dbg_value(i8 poison, !1532, !DIExpression(), !1633)
    #dbg_value(i8 poison, !1533, !DIExpression(), !1633)
    #dbg_value(i32 %29, !1534, !DIExpression(), !1633)
  %30 = zext i8 %24 to i32, !dbg !1635
  %31 = shl nuw i32 %29, 24, !dbg !1636
  %32 = or disjoint i32 %27, %30, !dbg !1637
  %33 = or disjoint i32 %32, %31, !dbg !1638
  %34 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1639
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 36, !dbg !1640
  store i32 %33, ptr addrspace(271) %35, align 4, !dbg !1641
  br label %36, !dbg !1642

36:                                               ; preds = %4, %8, %0
  ret void, !dbg !1643
}

; Function Attrs: noimplicitfloat
declare !dbg !1644 dso_local ptr @BtlStage_GetList90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxWater_DrawView(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1648 {
  %3 = alloca [6 x [10 x i32]], align 16, !DIAssignID !1682
    #dbg_assign(i1 poison, !1652, !DIExpression(), !1682, ptr %3, !DIExpression(), !1683)
  %4 = alloca [6 x [10 x i32]], align 16, !DIAssignID !1684
    #dbg_assign(i1 poison, !1656, !DIExpression(), !1684, ptr %4, !DIExpression(), !1683)
    #dbg_value(i32 %0, !1650, !DIExpression(), !1683)
    #dbg_value(i32 %1, !1651, !DIExpression(), !1683)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1685
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1686
    #dbg_value(i32 224, !1680, !DIExpression(), !1683)
    #dbg_value(i32 448, !1681, !DIExpression(), !1683)
  %5 = tail call ptr @Battle_GetWork() #12, !dbg !1687
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 6640, !dbg !1689
  %7 = load i64, ptr %6, align 8, !dbg !1689
  %8 = and i64 %7, 8192, !dbg !1690
  %9 = icmp eq i64 %8, 0, !dbg !1691
  br i1 %9, label %10, label %336, !dbg !1692

10:                                               ; preds = %2
  %11 = tail call ptr @BtlStage_GetList90() #12, !dbg !1693
  %12 = load i32, ptr %11, align 4, !dbg !1695
  %13 = and i32 %12, 1, !dbg !1696
  %14 = icmp eq i32 %13, 0, !dbg !1697
  br i1 %14, label %336, label %15, !dbg !1698

15:                                               ; preds = %10
  %16 = tail call ptr @Battle_GetWork() #12, !dbg !1699
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 6640, !dbg !1701
  %18 = load i64, ptr %17, align 8, !dbg !1701
  %19 = and i64 %18, 256, !dbg !1702
  %20 = icmp eq i64 %19, 0, !dbg !1703
  br i1 %20, label %21, label %50, !dbg !1704

21:                                               ; preds = %15
  %22 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1705
  %23 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %22, i32 %1, !dbg !1705
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !1707
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !1707
  %26 = load float, ptr addrspace(271) %23, align 4, !dbg !1708
  %27 = fadd float %25, %26, !dbg !1709
  store float %27, ptr addrspace(271) %23, align 4, !dbg !1710
  %28 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1711
  %29 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %28, i32 %1, !dbg !1711
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !1713
  %31 = fcmp ogt float %30, 0x400921FB40000000, !dbg !1714
  br i1 %31, label %32, label %35, !dbg !1715

32:                                               ; preds = %21
  %33 = fadd float %30, 0xC01921FB40000000, !dbg !1716
  store float %33, ptr addrspace(271) %29, align 4, !dbg !1718
  %34 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1719
  br label %35, !dbg !1720

35:                                               ; preds = %32, %21
  %36 = phi ptr addrspace(271) [ %34, %32 ], [ %28, %21 ], !dbg !1719
  %37 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %36, i32 %1, !dbg !1719
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !1721
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !1721
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !1722
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !1723
  %42 = fadd float %39, %41, !dbg !1724
  store float %42, ptr addrspace(271) %40, align 4, !dbg !1725
  %43 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1726
  %44 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %43, i32 %1, !dbg !1726
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !1728
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !1728
  %47 = fcmp ogt float %46, 0x400921FB40000000, !dbg !1729
  br i1 %47, label %48, label %50, !dbg !1730

48:                                               ; preds = %35
  %49 = fadd float %46, 0xC01921FB40000000, !dbg !1731
  store float %49, ptr addrspace(271) %45, align 4, !dbg !1733
  br label %50, !dbg !1734

50:                                               ; preds = %35, %48, %15
  %51 = icmp eq i32 %0, 0, !dbg !1735
  br i1 %51, label %56, label %52, !dbg !1737

52:                                               ; preds = %50
    #dbg_value(i32 256, !1657, !DIExpression(), !1683)
    #dbg_value(i32 256, !1658, !DIExpression(), !1683)
    #dbg_value(i32 5, !1661, !DIExpression(), !1683)
  %53 = icmp eq i32 %1, 0, !dbg !1738
  %54 = select i1 %53, i32 256, i32 512
  %55 = select i1 %53, i32 0, i32 256
  br label %56

56:                                               ; preds = %50, %52
  %57 = phi i32 [ 5, %52 ], [ 10, %50 ], !dbg !1741
  %58 = phi i32 [ %54, %52 ], [ 512, %50 ], !dbg !1741
  %59 = phi i32 [ %55, %52 ], [ 0, %50 ], !dbg !1741
  %60 = phi i32 [ 256, %52 ], [ 512, %50 ], !dbg !1741
    #dbg_value(i32 %60, !1657, !DIExpression(), !1683)
    #dbg_value(i32 %60, !1658, !DIExpression(), !1683)
    #dbg_value(i32 %59, !1659, !DIExpression(), !1683)
    #dbg_value(i32 %58, !1660, !DIExpression(), !1683)
    #dbg_value(i32 %57, !1661, !DIExpression(), !1683)
    #dbg_value(i32 0, !1662, !DIExpression(), !1683)
  %61 = add nsw i32 %57, -1
  %62 = uitofp nneg i32 %60 to float
  %63 = fmul float %62, 0x3FC9999980000000
  %64 = fmul float %62, 0x3FE9999980000000
  %65 = shl nuw nsw i32 %60, 4
    #dbg_value(i32 0, !1662, !DIExpression(), !1683)
  %66 = zext nneg i32 %57 to i64
  br label %67, !dbg !1742

67:                                               ; preds = %56, %156
  %68 = phi i64 [ 0, %56 ], [ %157, %156 ]
    #dbg_value(i64 %68, !1662, !DIExpression(), !1683)
  %69 = trunc i64 %68 to i32
  %70 = mul i32 %69, 224
  %71 = udiv i32 %70, 5
  %72 = getelementptr inbounds nuw [10 x i32], ptr %3, i64 %68
  %73 = shl nuw nsw i32 %71, 4
  %74 = getelementptr inbounds nuw [10 x i32], ptr %4, i64 %68
  %75 = icmp eq i64 %68, 0
    #dbg_value(i32 0, !1663, !DIExpression(), !1683)
  %76 = uitofp nneg i32 %71 to float
  %77 = fadd float %76, 0xC046666640000000
  %78 = fmul float %77, %77
  %79 = fadd float %76, 0xC066666640000000
  %80 = fmul float %79, %79
  br label %81, !dbg !1743

81:                                               ; preds = %67, %148
  %82 = phi i64 [ 0, %67 ], [ %154, %148 ]
    #dbg_value(i64 %82, !1663, !DIExpression(), !1683)
  %83 = trunc i64 %82 to i32, !dbg !1746
  %84 = mul i32 %60, %83, !dbg !1746
  %85 = udiv i32 %84, %61, !dbg !1746
    #dbg_value(i32 %85, !1664, !DIExpression(), !1683)
    #dbg_value(i32 %71, !1665, !DIExpression(), !1683)
  %86 = shl i32 %85, 4, !dbg !1749
  %87 = getelementptr inbounds nuw i32, ptr %72, i64 %82, !dbg !1750
  %88 = getelementptr inbounds nuw i32, ptr %74, i64 %82, !dbg !1751
  br i1 %75, label %148, label %89, !dbg !1752

89:                                               ; preds = %81
    #dbg_value(float %62, !1672, !DIExpression(), !1683)
  %90 = uitofp nneg i32 %85 to float, !dbg !1754
    #dbg_value(float %90, !1673, !DIExpression(), !1683)
    #dbg_value(float %76, !1674, !DIExpression(), !1683)
    #dbg_value(float 2.240000e+02, !1675, !DIExpression(), !1683)
  %91 = fsub float %90, %63, !dbg !1756
    #dbg_value(float %91, !1676, !DIExpression(), !1683)
    #dbg_value(float %77, !1677, !DIExpression(), !1683)
  %92 = fmul float %91, %91, !dbg !1757
  %93 = fadd float %78, %92, !dbg !1758
  %94 = tail call float @Port_sqrtf(float noundef %93) #12, !dbg !1759
    #dbg_value(float %94, !1678, !DIExpression(), !1683)
  %95 = fmul float %94, 0x3FC9999980000000, !dbg !1760
    #dbg_value(float %95, !1679, !DIExpression(), !1683)
  %96 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1761
  %97 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %96, i32 %1, !dbg !1761
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !1762
  %99 = fadd float %95, %98, !dbg !1763
  %100 = tail call float @Port_cosf(float noundef %99) #12, !dbg !1764
  %101 = fdiv float %91, %94, !dbg !1765
  %102 = fmul float %101, %100, !dbg !1766
  %103 = fmul float %102, 3.000000e+00, !dbg !1767
  %104 = fmul float %103, 1.600000e+01, !dbg !1768
  %105 = fptosi float %104 to i32, !dbg !1769
  %106 = add nsw i32 %86, %105, !dbg !1770
  %107 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1771
  %108 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %107, i32 %1, !dbg !1771
  %109 = load float, ptr addrspace(271) %108, align 4, !dbg !1772
  %110 = fadd float %95, %109, !dbg !1773
  %111 = tail call float @Port_cosf(float noundef %110) #12, !dbg !1774
  %112 = fdiv float %77, %94, !dbg !1775
  %113 = fmul float %112, %111, !dbg !1776
  %114 = fmul float %113, 3.000000e+00, !dbg !1777
  %115 = fmul float %114, 1.600000e+01, !dbg !1778
  %116 = fptosi float %115 to i32, !dbg !1779
  %117 = add nsw i32 %73, %116, !dbg !1780
  %118 = fsub float %90, %64, !dbg !1781
    #dbg_value(float %118, !1676, !DIExpression(), !1683)
    #dbg_value(float %79, !1677, !DIExpression(), !1683)
  %119 = fmul float %118, %118, !dbg !1782
  %120 = fadd float %80, %119, !dbg !1783
  %121 = tail call float @Port_sqrtf(float noundef %120) #12, !dbg !1784
    #dbg_value(float %121, !1678, !DIExpression(), !1683)
  %122 = fmul float %121, 0x3FC9999980000000, !dbg !1785
    #dbg_value(float %122, !1679, !DIExpression(), !1683)
  %123 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1786
  %124 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %123, i32 %1, !dbg !1786
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 4, !dbg !1787
  %126 = load float, ptr addrspace(271) %125, align 4, !dbg !1787
  %127 = fadd float %122, %126, !dbg !1788
  %128 = tail call float @Port_cosf(float noundef %127) #12, !dbg !1789
  %129 = fdiv float %118, %121, !dbg !1790
  %130 = fmul float %129, %128, !dbg !1791
  %131 = fmul float %130, 3.000000e+00, !dbg !1792
  %132 = fmul float %131, 1.600000e+01, !dbg !1793
  %133 = fptosi float %132 to i32, !dbg !1794
  %134 = add nsw i32 %106, %133, !dbg !1795
  %135 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1796
  %136 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %135, i32 %1, !dbg !1796
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 4, !dbg !1797
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !1797
  %139 = fadd float %122, %138, !dbg !1798
  %140 = tail call float @Port_cosf(float noundef %139) #12, !dbg !1799
  %141 = fdiv float %79, %121, !dbg !1800
  %142 = fmul float %141, %140, !dbg !1801
  %143 = fmul float %142, 3.000000e+00, !dbg !1802
  %144 = fmul float %143, 1.600000e+01, !dbg !1803
  %145 = fptosi float %144 to i32, !dbg !1804
  %146 = add nsw i32 %117, %145, !dbg !1805
  %147 = tail call i32 @llvm.smax.i32(i32 %146, i32 0), !dbg !1806
  br label %148, !dbg !1808

148:                                              ; preds = %89, %81
  %149 = phi i32 [ %147, %89 ], [ %73, %81 ], !dbg !1809
  %150 = phi i32 [ %134, %89 ], [ %86, %81 ], !dbg !1810
  %151 = tail call i32 @llvm.smax.i32(i32 %150, i32 0), !dbg !1812
  %152 = tail call i32 @llvm.umin.i32(i32 %151, i32 %65), !dbg !1813
  store i32 %152, ptr %87, align 4, !dbg !1815
  %153 = tail call i32 @llvm.umin.i32(i32 %149, i32 3584), !dbg !1816
  store i32 %153, ptr %88, align 4, !dbg !1818
  %154 = add nuw nsw i64 %82, 1, !dbg !1819
    #dbg_value(i64 %154, !1663, !DIExpression(), !1683)
  %155 = icmp eq i64 %154, %66, !dbg !1820
  br i1 %155, label %156, label %81, !dbg !1821, !llvm.loop !1822

156:                                              ; preds = %148
  %157 = add nuw nsw i64 %68, 1, !dbg !1825
    #dbg_value(i64 %157, !1662, !DIExpression(), !1683)
  %158 = icmp eq i64 %157, 6, !dbg !1826
  br i1 %158, label %159, label %67, !dbg !1827, !llvm.loop !1828

159:                                              ; preds = %156
  tail call void @Gfx_AddDefaultEnv() #12, !dbg !1831
  %160 = tail call ptr @Dma_BeginDirect() #12, !dbg !1832
  %161 = addrspacecast ptr %160 to ptr addrspace(271), !dbg !1833
    #dbg_value(ptr addrspace(271) %161, !1671, !DIExpression(), !1683)
  store i64 1152921504606846985, ptr addrspace(271) %161, align 8, !dbg !1834
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 8, !dbg !1835
  store i64 14, ptr addrspace(271) %162, align 8, !dbg !1836
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 16, !dbg !1837
    #dbg_value(ptr addrspace(271) %163, !1671, !DIExpression(), !1683)
  store i64 196608, ptr addrspace(271) %163, align 8, !dbg !1838
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 24, !dbg !1839
  store i64 71, ptr addrspace(271) %164, align 8, !dbg !1840
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 32, !dbg !1841
    #dbg_value(ptr addrspace(271) %165, !1671, !DIExpression(), !1683)
  store i64 0, ptr addrspace(271) %165, align 8, !dbg !1842
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 40, !dbg !1843
  store i64 74, ptr addrspace(271) %166, align 8, !dbg !1844
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 48, !dbg !1845
    #dbg_value(ptr addrspace(271) %167, !1671, !DIExpression(), !1683)
  store i64 96, ptr addrspace(271) %167, align 8, !dbg !1846
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 56, !dbg !1847
  store i64 20, ptr addrspace(271) %168, align 8, !dbg !1848
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 64, !dbg !1849
    #dbg_value(ptr addrspace(271) %169, !1671, !DIExpression(), !1683)
  %170 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1850
  %171 = and i32 %170, 1, !dbg !1851
  %172 = icmp eq i32 %171, 0, !dbg !1852
  %173 = select i1 %172, i64 10267790848, i64 10267787264, !dbg !1853
  store i64 %173, ptr addrspace(271) %169, align 8, !dbg !1854
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 72, !dbg !1855
  store i64 6, ptr addrspace(271) %174, align 8, !dbg !1856
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 80, !dbg !1857
    #dbg_value(ptr addrspace(271) %175, !1671, !DIExpression(), !1683)
  store i64 524624, ptr addrspace(271) %175, align 8, !dbg !1858
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 88, !dbg !1859
  store i64 76, ptr addrspace(271) %176, align 8, !dbg !1860
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 96, !dbg !1861
    #dbg_value(ptr addrspace(271) %177, !1671, !DIExpression(), !1683)
  store i64 5117051104, ptr addrspace(271) %177, align 8, !dbg !1862
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 104, !dbg !1863
  store i64 78, ptr addrspace(271) %178, align 8, !dbg !1864
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 112, !dbg !1865
    #dbg_value(ptr addrspace(271) %179, !1671, !DIExpression(), !1683)
  %180 = add nsw i32 %60, -1, !dbg !1866
  %181 = zext nneg i32 %180 to i64, !dbg !1867
  %182 = shl nuw nsw i64 %181, 16, !dbg !1868
  %183 = or disjoint i64 %182, 62768919806476288, !dbg !1869
  store i64 %183, ptr addrspace(271) %179, align 8, !dbg !1870
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 120, !dbg !1871
  store i64 64, ptr addrspace(271) %184, align 8, !dbg !1872
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 128, !dbg !1873
    #dbg_value(ptr addrspace(271) %185, !1671, !DIExpression(), !1683)
  %186 = zext nneg i32 %59 to i64, !dbg !1874
  %187 = shl nuw nsw i64 %186, 4, !dbg !1875
  %188 = shl nuw nsw i32 %58, 14, !dbg !1876
  %189 = zext nneg i32 %188 to i64, !dbg !1876
  %190 = or disjoint i64 %187, %189, !dbg !1877
  %191 = or disjoint i64 %190, 7696581394442, !dbg !1878
  store i64 %191, ptr addrspace(271) %185, align 8, !dbg !1879
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 136, !dbg !1880
  store i64 8, ptr addrspace(271) %192, align 8, !dbg !1881
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 144, !dbg !1882
    #dbg_value(ptr addrspace(271) %193, !1671, !DIExpression(), !1683)
  store i64 68, ptr addrspace(271) %193, align 8, !dbg !1883
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 152, !dbg !1884
  store i64 66, ptr addrspace(271) %194, align 8, !dbg !1885
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 160, !dbg !1886
    #dbg_value(ptr addrspace(271) %195, !1671, !DIExpression(), !1683)
  store i64 1152921504606846978, ptr addrspace(271) %195, align 8, !dbg !1887
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 168, !dbg !1888
  store i64 14, ptr addrspace(271) %196, align 8, !dbg !1889
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 176, !dbg !1890
    #dbg_value(ptr addrspace(271) %197, !1671, !DIExpression(), !1683)
  store i64 278, ptr addrspace(271) %197, align 8, !dbg !1891
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 184, !dbg !1892
  store i64 0, ptr addrspace(271) %198, align 8, !dbg !1893
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 192, !dbg !1894
    #dbg_value(ptr addrspace(271) %199, !1671, !DIExpression(), !1683)
  store i64 4575657223564329088, ptr addrspace(271) %199, align 8, !dbg !1895
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 200, !dbg !1896
  store i64 1, ptr addrspace(271) %200, align 8, !dbg !1897
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 208, !dbg !1898
    #dbg_value(ptr addrspace(271) %201, !1671, !DIExpression(), !1683)
  %202 = lshr exact i32 %60, 5, !dbg !1899
    #dbg_value(i32 %202, !1667, !DIExpression(), !1683)
  %203 = tail call range(i32 3, 33) i32 @llvm.cttz.i32(i32 %202, i1 true), !dbg !1900
  %204 = lshr i32 %60, %203, !dbg !1900
    #dbg_value(i32 %204, !1668, !DIExpression(), !1683)
  %205 = zext nneg i32 %202 to i64, !dbg !1901
  %206 = or disjoint i64 %205, 4899916394579099648, !dbg !1902
  store i64 %206, ptr addrspace(271) %201, align 8, !dbg !1903
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 216, !dbg !1904
  store i64 21331, ptr addrspace(271) %207, align 8, !dbg !1905
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 224, !dbg !1906
    #dbg_value(ptr addrspace(271) %208, !1671, !DIExpression(), !1683)
    #dbg_value(i32 0, !1662, !DIExpression(), !1683)
  %209 = shl nuw nsw i32 %59, 4
  %210 = shl nuw nsw i32 %204, 4
    #dbg_value(i32 0, !1662, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %208, !1671, !DIExpression(), !1683)
  %211 = zext nneg i32 %210 to i64, !dbg !1907
  %212 = zext nneg i32 %209 to i64, !dbg !1907
  br label %213, !dbg !1907

213:                                              ; preds = %159, %213
  %214 = phi i64 [ 0, %159 ], [ %225, %213 ]
  %215 = phi ptr addrspace(271) [ %208, %159 ], [ %235, %213 ]
    #dbg_value(i64 %214, !1662, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %215, !1671, !DIExpression(), !1683)
  %216 = shl i64 %214, 9, !dbg !1908
  %217 = add nuw nsw i64 %216, %212, !dbg !1908
  store i64 %217, ptr addrspace(271) %215, align 8, !dbg !1911
  %218 = trunc i64 %214 to i32, !dbg !1912
  %219 = mul i32 %210, %218, !dbg !1912
  %220 = add i32 %219, 28672, !dbg !1912
  %221 = or i32 %220, 1912602624, !dbg !1912
  %222 = sext i32 %221 to i64, !dbg !1913
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 8, !dbg !1914
  store i64 %222, ptr addrspace(271) %223, align 8, !dbg !1915
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 16, !dbg !1916
    #dbg_value(ptr addrspace(271) %224, !1671, !DIExpression(), !1683)
  %225 = add nuw nsw i64 %214, 1, !dbg !1917
  %226 = trunc i64 %225 to i32, !dbg !1918
  %227 = shl i32 %226, 9, !dbg !1918
  %228 = add i32 %227, %209, !dbg !1918
  %229 = or i32 %228, 469762048, !dbg !1918
  %230 = sext i32 %229 to i64, !dbg !1919
  store i64 %230, ptr addrspace(271) %224, align 8, !dbg !1920
  %231 = mul nuw nsw i64 %225, %211, !dbg !1921
  %232 = add nuw nsw i64 %231, 28672, !dbg !1922
  %233 = or i64 %232, 2147483648, !dbg !1923
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 24, !dbg !1924
  store i64 %233, ptr addrspace(271) %234, align 8, !dbg !1925
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 32, !dbg !1926
    #dbg_value(i64 %225, !1662, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %235, !1671, !DIExpression(), !1683)
  %236 = icmp eq i64 %225, %205, !dbg !1927
  br i1 %236, label %237, label %213, !dbg !1928, !llvm.loop !1929

237:                                              ; preds = %213
  store i64 1152921504606846980, ptr addrspace(271) %235, align 8, !dbg !1932
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 40, !dbg !1933
  store i64 14, ptr addrspace(271) %238, align 8, !dbg !1934
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 48, !dbg !1935
    #dbg_value(ptr addrspace(271) %239, !1671, !DIExpression(), !1683)
  store i64 10267798016, ptr addrspace(271) %239, align 8, !dbg !1936
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 56, !dbg !1937
  store i64 6, ptr addrspace(271) %240, align 8, !dbg !1938
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 64, !dbg !1939
    #dbg_value(ptr addrspace(271) %241, !1671, !DIExpression(), !1683)
  %242 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1940
  %243 = and i32 %242, 1, !dbg !1941
  %244 = icmp eq i32 %243, 0, !dbg !1942
  %245 = select i1 %244, i64 524400, i64 524288, !dbg !1943
  store i64 %245, ptr addrspace(271) %241, align 8, !dbg !1944
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 72, !dbg !1945
  store i64 76, ptr addrspace(271) %246, align 8, !dbg !1946
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 80, !dbg !1947
    #dbg_value(ptr addrspace(271) %247, !1671, !DIExpression(), !1683)
  %248 = add nsw i32 %58, -1, !dbg !1948
  %249 = zext nneg i32 %248 to i64, !dbg !1949
  %250 = shl nuw nsw i64 %249, 16, !dbg !1950
  %251 = or disjoint i64 %250, %186, !dbg !1951
  %252 = or disjoint i64 %251, 125819314589663232, !dbg !1952
  store i64 %252, ptr addrspace(271) %247, align 8, !dbg !1953
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 88, !dbg !1954
  store i64 64, ptr addrspace(271) %253, align 8, !dbg !1955
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 96, !dbg !1956
    #dbg_value(ptr addrspace(271) %254, !1671, !DIExpression(), !1683)
  %255 = shl nuw nsw i32 %60, 14, !dbg !1957
  %256 = zext nneg i32 %255 to i64, !dbg !1957
  %257 = or disjoint i64 %256, 3848290697226, !dbg !1958
  store i64 %257, ptr addrspace(271) %254, align 8, !dbg !1959
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 104, !dbg !1960
  store i64 8, ptr addrspace(271) %258, align 8, !dbg !1961
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 112, !dbg !1962
    #dbg_value(ptr addrspace(271) %259, !1671, !DIExpression(), !1683)
    #dbg_value(i32 0, !1662, !DIExpression(), !1683)
  %260 = or disjoint i64 %66, 4899916394579099648
    #dbg_value(i32 0, !1662, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %259, !1671, !DIExpression(), !1683)
  br label %261, !dbg !1963

261:                                              ; preds = %237, %326
  %262 = phi i64 [ 0, %237 ], [ %283, %326 ]
  %263 = phi ptr addrspace(271) [ %259, %237 ], [ %323, %326 ]
    #dbg_value(i64 %262, !1662, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %263, !1671, !DIExpression(), !1683)
  store i64 2594073385365405697, ptr addrspace(271) %263, align 8, !dbg !1964
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 8, !dbg !1967
  store i64 16, ptr addrspace(271) %264, align 8, !dbg !1968
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 16, !dbg !1969
    #dbg_value(ptr addrspace(271) %265, !1671, !DIExpression(), !1683)
  store i64 276, ptr addrspace(271) %265, align 8, !dbg !1970
  %266 = load ptr addrspace(271), ptr @gGfxWater, align 4, !dbg !1971
  %267 = getelementptr inbounds %struct.GfxWaterLayer, ptr addrspace(271) %266, i32 %1, !dbg !1971
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 16, !dbg !1972
  %269 = load i32, ptr addrspace(271) %268, align 4, !dbg !1973
    #dbg_value(i32 %269, !1670, !DIExpression(), !1683)
  %270 = zext i32 %269 to i64, !dbg !1974
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 24, !dbg !1975
  store i64 %270, ptr addrspace(271) %271, align 8, !dbg !1976
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 32, !dbg !1977
    #dbg_value(ptr addrspace(271) %272, !1671, !DIExpression(), !1683)
  store i64 %260, ptr addrspace(271) %272, align 8, !dbg !1978
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 40, !dbg !1979
  store i64 21331, ptr addrspace(271) %273, align 8, !dbg !1980
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 48, !dbg !1981
    #dbg_value(ptr addrspace(271) %274, !1671, !DIExpression(), !1683)
    #dbg_value(i32 0, !1663, !DIExpression(), !1683)
  %275 = getelementptr inbounds nuw [10 x i32], ptr %3, i64 %262
  %276 = getelementptr inbounds nuw [10 x i32], ptr %4, i64 %262
  %277 = trunc i64 %262 to i32
  %278 = mul i32 %277, 448
  %279 = udiv i32 %278, 5
  %280 = shl nuw nsw i32 %279, 20
  %281 = add nuw i32 %280, 1912602624
  %282 = zext i32 %281 to i64
  %283 = add nuw nsw i64 %262, 1, !dbg !1982
  %284 = getelementptr inbounds nuw [10 x i32], ptr %3, i64 %283
  %285 = getelementptr inbounds nuw [10 x i32], ptr %4, i64 %283
  %286 = trunc i64 %283 to i32
  %287 = mul i32 %286, 448
  %288 = udiv i32 %287, 5
  %289 = shl nuw nsw i32 %288, 20
  %290 = add nuw i32 %289, 1912602624
  %291 = zext i32 %290 to i64
    #dbg_value(i32 0, !1663, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %274, !1671, !DIExpression(), !1683)
  br label %292, !dbg !1983

292:                                              ; preds = %261, %292
  %293 = phi i64 [ 0, %261 ], [ %324, %292 ]
  %294 = phi ptr addrspace(271) [ %274, %261 ], [ %323, %292 ]
    #dbg_value(i64 %293, !1663, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %294, !1671, !DIExpression(), !1683)
  %295 = trunc i64 %293 to i32, !dbg !1984
  %296 = mul i32 %60, %295, !dbg !1984
  %297 = udiv i32 %296, %61, !dbg !1984
  %298 = add nuw nsw i32 %297, %59, !dbg !1987
  %299 = shl i32 %298, 4, !dbg !1988
  %300 = add nsw i32 %299, 28672, !dbg !1989
    #dbg_value(i32 %300, !1669, !DIExpression(), !1683)
  %301 = getelementptr inbounds nuw i32, ptr %275, i64 %293, !dbg !1990
  %302 = load i32, ptr %301, align 4, !dbg !1990
  %303 = sext i32 %302 to i64, !dbg !1991
  %304 = getelementptr inbounds nuw i32, ptr %276, i64 %293, !dbg !1992
  %305 = load i32, ptr %304, align 4, !dbg !1992
  %306 = sext i32 %305 to i64, !dbg !1993
  %307 = shl nsw i64 %306, 16, !dbg !1994
  %308 = or i64 %307, %303, !dbg !1995
  store i64 %308, ptr addrspace(271) %294, align 8, !dbg !1996
  %309 = sext i32 %300 to i64, !dbg !1997
  %310 = or i64 %309, %282, !dbg !1998
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 8, !dbg !1999
  store i64 %310, ptr addrspace(271) %311, align 8, !dbg !2000
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 16, !dbg !2001
    #dbg_value(ptr addrspace(271) %312, !1671, !DIExpression(), !1683)
  %313 = getelementptr inbounds nuw i32, ptr %284, i64 %293, !dbg !2002
  %314 = load i32, ptr %313, align 4, !dbg !2002
  %315 = sext i32 %314 to i64, !dbg !2003
  %316 = getelementptr inbounds nuw i32, ptr %285, i64 %293, !dbg !2004
  %317 = load i32, ptr %316, align 4, !dbg !2004
  %318 = sext i32 %317 to i64, !dbg !2005
  %319 = shl nsw i64 %318, 16, !dbg !2006
  %320 = or i64 %319, %315, !dbg !2007
  store i64 %320, ptr addrspace(271) %312, align 8, !dbg !2008
  %321 = or i64 %309, %291, !dbg !2009
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 24, !dbg !2010
  store i64 %321, ptr addrspace(271) %322, align 8, !dbg !2011
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 32, !dbg !2012
    #dbg_value(ptr addrspace(271) %323, !1671, !DIExpression(), !1683)
  %324 = add nuw nsw i64 %293, 1, !dbg !2013
    #dbg_value(i64 %324, !1663, !DIExpression(), !1683)
  %325 = icmp eq i64 %324, %66, !dbg !2014
  br i1 %325, label %326, label %292, !dbg !2015, !llvm.loop !2016

326:                                              ; preds = %292
    #dbg_value(i64 %283, !1662, !DIExpression(), !1683)
    #dbg_value(ptr addrspace(271) %323, !1671, !DIExpression(), !1683)
  %327 = icmp eq i64 %283, 5, !dbg !2019
  br i1 %327, label %328, label %261, !dbg !2020, !llvm.loop !2021

328:                                              ; preds = %326
  store i64 1152921504606879746, ptr addrspace(271) %323, align 8, !dbg !2024
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 40, !dbg !2025
  store i64 14, ptr addrspace(271) %329, align 8, !dbg !2026
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 48, !dbg !2027
    #dbg_value(ptr addrspace(271) %330, !1671, !DIExpression(), !1683)
  store i64 822083808, ptr addrspace(271) %330, align 8, !dbg !2028
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 56, !dbg !2029
  store i64 78, ptr addrspace(271) %331, align 8, !dbg !2030
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 64, !dbg !2031
    #dbg_value(ptr addrspace(271) %332, !1671, !DIExpression(), !1683)
  store i64 125819314623152128, ptr addrspace(271) %332, align 8, !dbg !2032
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 72, !dbg !2033
  store i64 64, ptr addrspace(271) %333, align 8, !dbg !2034
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 80, !dbg !2035
    #dbg_value(ptr addrspace(271) %334, !1671, !DIExpression(), !1683)
  %335 = addrspacecast ptr addrspace(271) %334 to ptr, !dbg !2036
  tail call void @Dma_EndDirect(ptr noundef %335) #12, !dbg !2037
  br label %336, !dbg !2038

336:                                              ; preds = %10, %2, %328
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2038
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2038
  ret void, !dbg !2039
}

; Function Attrs: noimplicitfloat
declare !dbg !2040 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2052 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2055 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxWater_Draw() local_unnamed_addr #0 !dbg !2056 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !2081
    #dbg_assign(i1 poison, !2058, !DIExpression(), !2081, ptr %1, !DIExpression(), !2082)
  %2 = alloca float, align 4, !DIAssignID !2083
    #dbg_assign(i1 poison, !2059, !DIExpression(), !2083, ptr %2, !DIExpression(), !2082)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #11, !dbg !2084
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2085
    #dbg_value(i32 1, !2060, !DIExpression(), !2082)
    #dbg_value(i32 0, !2061, !DIExpression(), !2082)
  %3 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2086
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2088
  br i1 %4, label %53, label %5, !dbg !2089

5:                                                ; preds = %0
  %6 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !2090
  %7 = icmp eq i32 %6, 0, !dbg !2092
  br i1 %7, label %41, label %8, !dbg !2093

8:                                                ; preds = %5
  %9 = tail call i32 @DemoCam_IsActive() #12, !dbg !2094
  %10 = icmp eq i32 %9, 0, !dbg !2095
  br i1 %10, label %11, label %41, !dbg !2096

11:                                               ; preds = %8
  %12 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2097
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3136, !dbg !2098
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2098
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 640, !dbg !2099
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2099
  %17 = icmp ne i32 %16, 0, !dbg !2100
  %18 = zext i1 %17 to i32, !dbg !2101
    #dbg_value(i32 poison, !2060, !DIExpression(), !2082)
    #dbg_value(i32 %18, !2061, !DIExpression(), !2082)
  br i1 %17, label %19, label %41, !dbg !2102

19:                                               ; preds = %11
    #dbg_value(i32 0, !2062, !DIExpression(), !2082)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 52
    #dbg_value(ptr addrspace(271) %12, !2065, !DIExpression(), !2103)
  %21 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !2104
  %22 = icmp eq i32 %21, 0, !dbg !2106
  br i1 %22, label %30, label %23, !dbg !2107

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1888, !dbg !2108
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2110
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %25) #12, !dbg !2111
  %26 = load float, ptr %2, align 4, !dbg !2112
  %27 = load float, ptr %20, align 4, !dbg !2114
  %28 = fcmp olt float %26, %27, !dbg !2115
  br i1 %28, label %29, label %30, !dbg !2116

29:                                               ; preds = %23
  call void @GfxWater_DrawView(i32 noundef %18, i32 noundef 0) #13, !dbg !2117
  br label %30, !dbg !2119

30:                                               ; preds = %23, %29, %19
    #dbg_value(i32 1, !2062, !DIExpression(), !2082)
  %31 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2120
    #dbg_value(ptr addrspace(271) %31, !2065, !DIExpression(), !2103)
  %32 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !2104
  %33 = icmp eq i32 %32, 0, !dbg !2121
  br i1 %33, label %53, label %34, !dbg !2122

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 2544, !dbg !2108
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2110
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %36) #12, !dbg !2111
  %37 = load float, ptr %2, align 4, !dbg !2112
  %38 = load float, ptr %20, align 4, !dbg !2114
  %39 = fcmp olt float %37, %38, !dbg !2123
  br i1 %39, label %40, label %53, !dbg !2124

40:                                               ; preds = %34
  call void @GfxWater_DrawView(i32 noundef %18, i32 noundef 1) #13, !dbg !2117
  br label %53, !dbg !2119

41:                                               ; preds = %5, %8, %11
  %42 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !2125
    #dbg_value(ptr addrspace(271) %42, !2063, !DIExpression(), !2082)
  %43 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !2127
  %44 = icmp eq i32 %43, 0, !dbg !2129
  br i1 %44, label %53, label %45, !dbg !2130

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 64, !dbg !2131
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2133
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %47) #12, !dbg !2134
  %48 = load float, ptr %2, align 4, !dbg !2135
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2137
  %50 = load float, ptr %49, align 4, !dbg !2137
  %51 = fcmp olt float %48, %50, !dbg !2138
  br i1 %51, label %52, label %53, !dbg !2139

52:                                               ; preds = %45
  call void @GfxWater_DrawView(i32 noundef 0, i32 noundef 0) #13, !dbg !2140
  br label %53, !dbg !2142

53:                                               ; preds = %30, %34, %40, %45, %52, %41, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2143
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !2143
  ret void, !dbg !2144
}

; Function Attrs: noimplicitfloat
declare !dbg !2145 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2148 dso_local i32 @DemoCam_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2149 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2153 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @GfxDepthFog_BuildClut(ptr noundef writeonly captures(none) %0) local_unnamed_addr #7 !dbg !2154 {
    #dbg_value(ptr %0, !2156, !DIExpression(), !2159)
    #dbg_value(i32 0, !2157, !DIExpression(), !2159)
  br label %2, !dbg !2160

2:                                                ; preds = %1, %2
  %3 = phi i32 [ 0, %1 ], [ %19, %2 ]
    #dbg_value(i32 %3, !2157, !DIExpression(), !2159)
  %4 = and i32 %3, 231, !dbg !2161
  %5 = shl nuw nsw i32 %3, 1, !dbg !2164
  %6 = and i32 %5, 16, !dbg !2164
  %7 = or disjoint i32 %4, %6, !dbg !2165
  %8 = lshr i32 %3, 1, !dbg !2166
  %9 = and i32 %8, 8, !dbg !2166
  %10 = or disjoint i32 %7, %9, !dbg !2167
  %11 = shl nuw nsw i32 %10, 2, !dbg !2168
    #dbg_value(i32 %11, !2158, !DIExpression(), !2159)
  %12 = zext nneg i32 %11 to i64, !dbg !2169
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 %12, !dbg !2169
  store i8 0, ptr %13, align 1, !dbg !2170
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 1, !dbg !2171
  store i8 0, ptr %14, align 1, !dbg !2172
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 2, !dbg !2173
  store i8 0, ptr %15, align 1, !dbg !2174
  %16 = trunc nuw i32 %3 to i8, !dbg !2175
  %17 = xor i8 %16, -1, !dbg !2175
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 3, !dbg !2176
  store i8 %17, ptr %18, align 1, !dbg !2177
  %19 = add nuw nsw i32 %3, 1, !dbg !2178
    #dbg_value(i32 %19, !2157, !DIExpression(), !2159)
  %20 = icmp eq i32 %19, 256, !dbg !2179
  br i1 %20, label %21, label %2, !dbg !2180, !llvm.loop !2181

21:                                               ; preds = %2
  ret void, !dbg !2184
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxPost_ShiftHighWord(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2185 {
  %4 = alloca %struct.GfxPostQuad, align 4, !DIAssignID !2202
    #dbg_assign(i1 poison, !2192, !DIExpression(), !2202, ptr %4, !DIExpression(), !2203)
    #dbg_value(i32 %0, !2189, !DIExpression(), !2203)
    #dbg_value(i32 %1, !2190, !DIExpression(), !2203)
    #dbg_value(i32 %2, !2191, !DIExpression(), !2203)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2204
    #dbg_value(i32 8, !2196, !DIExpression(), !2203)
    #dbg_value(i32 8, !2197, !DIExpression(), !2203)
  %5 = tail call ptr @Dma_BeginDirect() #12, !dbg !2205
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2206
    #dbg_value(ptr addrspace(271) %6, !2193, !DIExpression(), !2203)
  store i64 1152921504606879755, ptr addrspace(271) %6, align 8, !dbg !2207
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !2208
  store i64 14, ptr addrspace(271) %7, align 8, !dbg !2209
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2210
    #dbg_value(ptr addrspace(271) %8, !2193, !DIExpression(), !2203)
  %9 = or i32 %0, 34078720, !dbg !2211
  %10 = sext i32 %9 to i64, !dbg !2212
  %11 = or i64 %10, 70364449210368, !dbg !2213
  store i64 %11, ptr addrspace(271) %8, align 8, !dbg !2214
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !2215
  store i64 76, ptr addrspace(271) %12, align 8, !dbg !2216
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !2217
    #dbg_value(ptr addrspace(271) %13, !2193, !DIExpression(), !2203)
  store i64 196608, ptr addrspace(271) %13, align 8, !dbg !2218
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40, !dbg !2219
  store i64 71, ptr addrspace(271) %14, align 8, !dbg !2220
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !2221
    #dbg_value(ptr addrspace(271) %15, !2193, !DIExpression(), !2203)
  %16 = add i32 %2, 65535, !dbg !2222
  %17 = zext i32 %16 to i64, !dbg !2223
  %18 = shl i64 %17, 48, !dbg !2224
  %19 = or disjoint i64 %18, 33488896, !dbg !2225
  store i64 %19, ptr addrspace(271) %15, align 8, !dbg !2226
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !2227
  store i64 64, ptr addrspace(271) %20, align 8, !dbg !2228
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !2229
    #dbg_value(ptr addrspace(271) %21, !2193, !DIExpression(), !2203)
  store i64 0, ptr addrspace(271) %21, align 8, !dbg !2230
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !2231
  store i64 63, ptr addrspace(271) %22, align 8, !dbg !2232
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !2233
    #dbg_value(ptr addrspace(271) %23, !2193, !DIExpression(), !2203)
  store i64 549755813888, ptr addrspace(271) %23, align 8, !dbg !2234
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 88, !dbg !2235
  store i64 59, ptr addrspace(271) %24, align 8, !dbg !2236
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !2237
    #dbg_value(ptr addrspace(271) %25, !2193, !DIExpression(), !2203)
  store i64 0, ptr addrspace(271) %25, align 8, !dbg !2238
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !2239
  store i64 20, ptr addrspace(271) %26, align 8, !dbg !2240
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !2241
    #dbg_value(ptr addrspace(271) %27, !2193, !DIExpression(), !2203)
  %28 = or i32 %1, 723648512, !dbg !2242
  %29 = sext i32 %28 to i64, !dbg !2243
  %30 = or i64 %29, 62277025792, !dbg !2244
  store i64 %30, ptr addrspace(271) %27, align 8, !dbg !2245
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 120, !dbg !2246
  store i64 6, ptr addrspace(271) %31, align 8, !dbg !2247
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 128, !dbg !2248
    #dbg_value(ptr addrspace(271) %32, !2193, !DIExpression(), !2203)
  store i64 278, ptr addrspace(271) %32, align 8, !dbg !2249
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 136, !dbg !2250
  store i64 0, ptr addrspace(271) %33, align 8, !dbg !2251
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !2252
    #dbg_value(ptr addrspace(271) %34, !2193, !DIExpression(), !2203)
  store i64 4575657223564329088, ptr addrspace(271) %34, align 8, !dbg !2253
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 152, !dbg !2254
  store i64 1, ptr addrspace(271) %35, align 8, !dbg !2255
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 160, !dbg !2256
    #dbg_value(ptr addrspace(271) %36, !2193, !DIExpression(), !2203)
  store i64 0, ptr addrspace(271) %36, align 8, !dbg !2257
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 168, !dbg !2258
  store i64 74, ptr addrspace(271) %37, align 8, !dbg !2259
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 176, !dbg !2260
    #dbg_value(ptr addrspace(271) %38, !2193, !DIExpression(), !2203)
  store i64 125378685333504, ptr addrspace(271) %38, align 8, !dbg !2261
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 184, !dbg !2262
  store i64 24, ptr addrspace(271) %39, align 8, !dbg !2263
    #dbg_value(ptr addrspace(271) %6, !2193, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !2203)
    #dbg_value(ptr addrspace(271) %6, !2194, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !2203)
    #dbg_value(i32 64, !2198, !DIExpression(), !2203)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 208, !dbg !2264
    #dbg_value(ptr addrspace(271) %40, !2193, !DIExpression(), !2203)
    #dbg_value(i32 0, !2195, !DIExpression(), !2203)
  %41 = trunc i32 %2 to i16
    #dbg_value(ptr addrspace(271) %40, !2193, !DIExpression(), !2203)
    #dbg_value(i32 0, !2195, !DIExpression(), !2203)
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 36
  %44 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %45 = getelementptr inbounds nuw i8, ptr %4, i64 20
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %47 = getelementptr inbounds nuw i8, ptr %4, i64 44
  %48 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %49 = getelementptr inbounds nuw i8, ptr %4, i64 28
  br label %50, !dbg !2265

50:                                               ; preds = %3, %50
  %51 = phi ptr addrspace(271) [ %40, %3 ], [ %84, %50 ]
  %52 = phi i32 [ 0, %3 ], [ %85, %50 ]
    #dbg_value(ptr addrspace(271) %51, !2193, !DIExpression(), !2203)
    #dbg_value(i32 %52, !2195, !DIExpression(), !2203)
  %53 = shl nuw nsw i32 %52, 3, !dbg !2266
  %54 = or disjoint i32 %53, 8, !dbg !2266
    #dbg_value(i32 %54, !2199, !DIExpression(), !2267)
  %55 = trunc nuw nsw i32 %53 to i16, !dbg !2268
  %56 = or disjoint i16 %55, 8, !dbg !2269
  call void @GfxPostQuad_Set(ptr noundef nonnull %4, i32 noundef 1792, i32 noundef 1824, i16 noundef %55, i16 noundef 0, i16 noundef %56, i16 noundef %41, i32 noundef %54, i32 noundef 0, i32 noundef 8, i32 noundef %2, i16 noundef 0) #12, !dbg !2270
  %57 = load i32, ptr %42, align 4, !dbg !2271
  %58 = sext i32 %57 to i64, !dbg !2272
  %59 = load i32, ptr %43, align 4, !dbg !2273
  %60 = sext i32 %59 to i64, !dbg !2274
  %61 = shl nsw i64 %60, 16, !dbg !2275
  %62 = or i64 %61, %58, !dbg !2276
  store i64 %62, ptr addrspace(271) %51, align 8, !dbg !2277
  %63 = load i32, ptr %44, align 4, !dbg !2278
  %64 = sext i32 %63 to i64, !dbg !2279
  %65 = load i32, ptr %45, align 4, !dbg !2280
  %66 = sext i32 %65 to i64, !dbg !2281
  %67 = shl nsw i64 %66, 16, !dbg !2282
  %68 = or i64 %67, %64, !dbg !2283
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !2284
  store i64 %68, ptr addrspace(271) %69, align 8, !dbg !2285
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !2286
    #dbg_value(ptr addrspace(271) %70, !2193, !DIExpression(), !2203)
  %71 = load i32, ptr %46, align 4, !dbg !2287
  %72 = sext i32 %71 to i64, !dbg !2288
  %73 = load i32, ptr %47, align 4, !dbg !2289
  %74 = sext i32 %73 to i64, !dbg !2290
  %75 = shl nsw i64 %74, 16, !dbg !2291
  %76 = or i64 %75, %72, !dbg !2292
  store i64 %76, ptr addrspace(271) %70, align 8, !dbg !2293
  %77 = load i32, ptr %48, align 4, !dbg !2294
  %78 = sext i32 %77 to i64, !dbg !2295
  %79 = load i32, ptr %49, align 4, !dbg !2296
  %80 = sext i32 %79 to i64, !dbg !2297
  %81 = shl nsw i64 %80, 16, !dbg !2298
  %82 = or i64 %81, %78, !dbg !2299
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 24, !dbg !2300
  store i64 %82, ptr addrspace(271) %83, align 8, !dbg !2301
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 32, !dbg !2302
    #dbg_value(ptr addrspace(271) %84, !2193, !DIExpression(), !2203)
  %85 = add nuw nsw i32 %52, 2, !dbg !2303
    #dbg_value(i32 %85, !2195, !DIExpression(), !2203)
  %86 = icmp samesign ult i32 %52, 62, !dbg !2304
  br i1 %86, label %50, label %87, !dbg !2305, !llvm.loop !2306

87:                                               ; preds = %50
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !2309
    #dbg_value(ptr addrspace(271) %88, !2193, !DIExpression(), !2203)
    #dbg_value(ptr addrspace(271) %88, !2194, !DIExpression(), !2203)
  store i64 2594073385365438528, ptr addrspace(271) %88, align 8, !dbg !2310
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !2311
  store i64 83, ptr addrspace(271) %89, align 8, !dbg !2312
  store i64 1152921504606879746, ptr addrspace(271) %84, align 8, !dbg !2313
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 40, !dbg !2314
  store i64 14, ptr addrspace(271) %90, align 8, !dbg !2315
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 48, !dbg !2316
    #dbg_value(ptr addrspace(271) %91, !2193, !DIExpression(), !2203)
  store i64 125819314623152128, ptr addrspace(271) %91, align 8, !dbg !2317
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 56, !dbg !2318
  store i64 64, ptr addrspace(271) %92, align 8, !dbg !2319
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 64, !dbg !2320
    #dbg_value(ptr addrspace(271) %93, !2193, !DIExpression(), !2203)
  store i64 125344325595136, ptr addrspace(271) %93, align 8, !dbg !2321
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 72, !dbg !2322
  store i64 24, ptr addrspace(271) %94, align 8, !dbg !2323
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 80, !dbg !2324
    #dbg_value(ptr addrspace(271) %95, !2193, !DIExpression(), !2203)
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !2325
  call void @Dma_EndDirect(ptr noundef %96) #12, !dbg !2326
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2327
  ret void, !dbg !2328
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxDepthFog_Init(i16 noundef %0) local_unnamed_addr #0 !dbg !2329 {
    #dbg_value(i16 %0, !2333, !DIExpression(), !2334)
  %2 = tail call ptr @memset(ptr noundef nonnull @gGfxDepthFog, i32 noundef 0, i32 noundef 1216) #12, !dbg !2335
  tail call void @GfxClut_InitPacket(ptr noundef nonnull @gGfxDepthFog, i16 noundef %0) #12, !dbg !2336
  %3 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gGfxDepthFog, i64 1168), align 4, !dbg !2337
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2338
    #dbg_value(ptr %4, !2156, !DIExpression(), !2339)
    #dbg_value(i32 0, !2157, !DIExpression(), !2339)
  br label %5, !dbg !2341

5:                                                ; preds = %5, %1
  %6 = phi i32 [ 0, %1 ], [ %22, %5 ]
    #dbg_value(i32 %6, !2157, !DIExpression(), !2339)
  %7 = and i32 %6, 231, !dbg !2342
  %8 = shl nuw nsw i32 %6, 1, !dbg !2343
  %9 = and i32 %8, 16, !dbg !2343
  %10 = or disjoint i32 %7, %9, !dbg !2344
  %11 = lshr i32 %6, 1, !dbg !2345
  %12 = and i32 %11, 8, !dbg !2345
  %13 = or disjoint i32 %10, %12, !dbg !2346
  %14 = shl nuw nsw i32 %13, 2, !dbg !2347
    #dbg_value(i32 %14, !2158, !DIExpression(), !2339)
  %15 = zext nneg i32 %14 to i64, !dbg !2348
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 %15, !dbg !2348
  store i8 0, ptr %16, align 1, !dbg !2349
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 1, !dbg !2350
  store i8 0, ptr %17, align 1, !dbg !2351
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 2, !dbg !2352
  store i8 0, ptr %18, align 1, !dbg !2353
  %19 = trunc nuw i32 %6 to i8, !dbg !2354
  %20 = xor i8 %19, -1, !dbg !2354
  %21 = getelementptr inbounds nuw i8, ptr %16, i64 3, !dbg !2355
  store i8 %20, ptr %21, align 1, !dbg !2356
  %22 = add nuw nsw i32 %6, 1, !dbg !2357
    #dbg_value(i32 %22, !2157, !DIExpression(), !2339)
  %23 = icmp eq i32 %22, 256, !dbg !2358
  br i1 %23, label %24, label %5, !dbg !2359, !llvm.loop !2360

24:                                               ; preds = %5
  ret void, !dbg !2363
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GfxDepthFog_Draw() local_unnamed_addr #0 !dbg !2364 {
  tail call void @Dma_AddData(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gGfxDepthFog, i64 1172), i32 noundef 16) #12, !dbg !2365
  tail call void @Dma_AddTexFlush() #12, !dbg !2366
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #12, !dbg !2367
  %1 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2368
  %2 = and i32 %1, 1, !dbg !2369
  %3 = icmp eq i32 %2, 0, !dbg !2370
  %4 = select i1 %3, i32 112, i32 0, !dbg !2370
  tail call void @GfxPost_ShiftHighWord(i32 noundef %4, i32 noundef 7168, i32 noundef 896) #13, !dbg !2371
  tail call void @Dma_AddFrame(i32 noundef 224, i32 noundef 8, i32 noundef 16777215) #12, !dbg !2372
  tail call void @Dma_AddFillRect(i32 noundef 1792, i32 noundef 1824, i32 noundef 512, i32 noundef 448, i32 noundef 0) #12, !dbg !2373
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2374
  %6 = and i32 %5, 1, !dbg !2375
  %7 = icmp eq i32 %6, 0, !dbg !2376
  %8 = select i1 %7, i32 3584, i32 0, !dbg !2376
  %9 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gGfxDepthFog, i64 1204), align 4, !dbg !2377
  %10 = zext i16 %9 to i32, !dbg !2378
  tail call void @GfxPost_DrawDepthClut(i32 noundef 1, i32 noundef %8, i32 noundef %10, i64 noundef 68) #13, !dbg !2379
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2380
  %12 = and i32 %11, 1, !dbg !2381
  %13 = icmp eq i32 %12, 0, !dbg !2382
  %14 = select i1 %13, i32 112, i32 0, !dbg !2382
  tail call void @Dma_AddFrame(i32 noundef %14, i32 noundef 8, i32 noundef 0) #12, !dbg !2383
  ret void, !dbg !2384
}

; Function Attrs: noimplicitfloat
declare !dbg !2385 dso_local void @Dma_AddFrame(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2386 dso_local void @Dma_AddFillRect(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @GfxDepthFog_Stub109928() local_unnamed_addr #3 !dbg !2389 {
  ret void, !dbg !2390
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @GfxDepthFog_Stub109930() local_unnamed_addr #3 !dbg !2391 {
  ret void, !dbg !2392
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.cttz.i32(i32, i1 immarg) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!45, !46, !47, !48, !49, !50, !51}
!llvm.ident = !{!52}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/sys/gfxm_b.c", directory: "/src")
!2 = !{!3, !6, !8, !10, !12, !14, !16, !17, !26, !34, !35, !36}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !7)
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !4, line: 19, baseType: !9)
!9 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !11)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !13)
!13 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !15)
!15 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !19, line: 27, baseType: !20)
!19 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !19, line: 25, size: 512, elements: !21)
!21 = !{!22}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !20, file: !19, line: 26, baseType: !23, size: 512)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 512, elements: !24)
!24 = !{!25, !25}
!25 = !DISubrange(count: 4)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !19, line: 13, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !19, line: 8, size: 128, elements: !29)
!29 = !{!30, !31, !32, !33}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !28, file: !19, line: 9, baseType: !15, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !28, file: !19, line: 10, baseType: !15, size: 32, offset: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !28, file: !19, line: 11, baseType: !15, size: 32, offset: 64)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !28, file: !19, line: 12, baseType: !15, size: 32, offset: 96)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "IVec4", file: !38, line: 16, baseType: !39)
!38 = !DIFile(filename: "include/sys/gfxm_b.h", directory: "/src")
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "IVec4", file: !38, line: 14, size: 128, elements: !40)
!40 = !{!41, !42, !43, !44}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !39, file: !38, line: 15, baseType: !10, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !39, file: !38, line: 15, baseType: !10, size: 32, offset: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !39, file: !38, line: 15, baseType: !10, size: 32, offset: 64)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !39, file: !38, line: 15, baseType: !10, size: 32, offset: 96)
!45 = !{i32 7, !"Dwarf Version", i32 4}
!46 = !{i32 2, !"Debug Info Version", i32 3}
!47 = !{i32 1, !"wchar_size", i32 2}
!48 = !{i32 8, !"PIC Level", i32 2}
!49 = !{i32 7, !"uwtable", i32 2}
!50 = !{i32 1, !"MaxTLSAlign", i32 65536}
!51 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!52 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!53 = distinct !DISubprogram(name: "GfxPost_DrawDepthClut", scope: !54, file: !54, line: 60, type: !55, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !57, keyInstructions: true)
!54 = !DIFile(filename: "port/build/gen/src/src/sys/gfxm_b.c", directory: "/src")
!55 = !DISubroutineType(types: !56)
!56 = !{null, !10, !10, !10, !3}
!57 = !{!58, !59, !60, !61, !62, !84, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95}
!58 = !DILocalVariable(name: "mode", arg: 1, scope: !53, file: !54, line: 60, type: !10)
!59 = !DILocalVariable(name: "tbp", arg: 2, scope: !53, file: !54, line: 60, type: !10)
!60 = !DILocalVariable(name: "cbp", arg: 3, scope: !53, file: !54, line: 60, type: !10)
!61 = !DILocalVariable(name: "alpha", arg: 4, scope: !53, file: !54, line: 60, type: !3)
!62 = !DILocalVariable(name: "q", scope: !53, file: !54, line: 61, type: !63)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxQuad", file: !38, line: 11, baseType: !64)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxPostQuad", file: !65, line: 46, baseType: !66)
!65 = !DIFile(filename: "include/sys/gfxm_a.h", directory: "/src")
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxPostQuad", file: !65, line: 38, size: 512, elements: !67)
!67 = !{!68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83}
!68 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !66, file: !65, line: 39, baseType: !10, size: 32)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !66, file: !65, line: 39, baseType: !10, size: 32, offset: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !66, file: !65, line: 39, baseType: !10, size: 32, offset: 64)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !66, file: !65, line: 39, baseType: !10, size: 32, offset: 96)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !66, file: !65, line: 40, baseType: !10, size: 32, offset: 128)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !66, file: !65, line: 40, baseType: !10, size: 32, offset: 160)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !66, file: !65, line: 41, baseType: !10, size: 32, offset: 192)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !66, file: !65, line: 41, baseType: !10, size: 32, offset: 224)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !66, file: !65, line: 42, baseType: !10, size: 32, offset: 256)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !66, file: !65, line: 42, baseType: !10, size: 32, offset: 288)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !66, file: !65, line: 43, baseType: !10, size: 32, offset: 320)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !66, file: !65, line: 43, baseType: !10, size: 32, offset: 352)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !66, file: !65, line: 44, baseType: !10, size: 32, offset: 384)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !66, file: !65, line: 44, baseType: !10, size: 32, offset: 416)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "dx", scope: !66, file: !65, line: 45, baseType: !10, size: 32, offset: 448)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "dy", scope: !66, file: !65, line: 45, baseType: !10, size: 32, offset: 480)
!84 = !DILocalVariable(name: "p", scope: !53, file: !54, line: 62, type: !85)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!86 = !DILocalVariable(name: "tag", scope: !53, file: !54, line: 63, type: !85)
!87 = !DILocalVariable(name: "z", scope: !53, file: !54, line: 64, type: !6)
!88 = !DILocalVariable(name: "i", scope: !53, file: !54, line: 65, type: !10)
!89 = !DILocalVariable(name: "u1", scope: !53, file: !54, line: 66, type: !10)
!90 = !DILocalVariable(name: "w", scope: !53, file: !54, line: 67, type: !10)
!91 = !DILocalVariable(name: "tw", scope: !53, file: !54, line: 68, type: !10)
!92 = !DILocalVariable(name: "u", scope: !53, file: !54, line: 69, type: !10)
!93 = !DILocalVariable(name: "x", scope: !53, file: !54, line: 70, type: !10)
!94 = !DILocalVariable(name: "h", scope: !53, file: !54, line: 71, type: !10)
!95 = !DILocalVariable(name: "n", scope: !53, file: !54, line: 72, type: !10)
!96 = distinct !DIAssignID()
!97 = !DILocation(line: 0, scope: !53)
!98 = !DILocation(line: 61, column: 5, scope: !53)
!99 = !DILocation(line: 74, column: 9, scope: !53, atomGroup: 7, atomRank: 3)
!100 = !DILocation(line: 74, column: 9, scope: !53, atomGroup: 7, atomRank: 2)
!101 = !DILocation(line: 75, column: 10, scope: !53, atomGroup: 8, atomRank: 1)
!102 = !DILocation(line: 76, column: 5, scope: !53)
!103 = !DILocation(line: 76, column: 10, scope: !53, atomGroup: 9, atomRank: 1)
!104 = !DILocation(line: 77, column: 7, scope: !53, atomGroup: 10, atomRank: 2)
!105 = !DILocation(line: 79, column: 14, scope: !106, atomGroup: 12, atomRank: 2)
!106 = distinct !DILexicalBlock(scope: !53, file: !54, line: 79, column: 9)
!107 = !DILocation(line: 0, scope: !106)
!108 = !DILocation(line: 85, column: 5, scope: !53)
!109 = !DILocation(line: 85, column: 10, scope: !53, atomGroup: 16, atomRank: 1)
!110 = !DILocation(line: 86, column: 7, scope: !53, atomGroup: 17, atomRank: 2)
!111 = !DILocation(line: 87, column: 10, scope: !53, atomGroup: 18, atomRank: 1)
!112 = !DILocation(line: 88, column: 5, scope: !53)
!113 = !DILocation(line: 88, column: 10, scope: !53, atomGroup: 19, atomRank: 1)
!114 = !DILocation(line: 89, column: 7, scope: !53, atomGroup: 20, atomRank: 2)
!115 = !DILocation(line: 90, column: 10, scope: !53, atomGroup: 21, atomRank: 1)
!116 = !DILocation(line: 91, column: 5, scope: !53)
!117 = !DILocation(line: 91, column: 10, scope: !53, atomGroup: 22, atomRank: 1)
!118 = !DILocation(line: 92, column: 7, scope: !53, atomGroup: 23, atomRank: 2)
!119 = !DILocation(line: 93, column: 10, scope: !53, atomGroup: 24, atomRank: 1)
!120 = !DILocation(line: 94, column: 5, scope: !53)
!121 = !DILocation(line: 94, column: 10, scope: !53, atomGroup: 25, atomRank: 1)
!122 = !DILocation(line: 95, column: 7, scope: !53, atomGroup: 26, atomRank: 2)
!123 = !DILocation(line: 96, column: 10, scope: !53, atomGroup: 27, atomRank: 1)
!124 = !DILocation(line: 97, column: 5, scope: !53)
!125 = !DILocation(line: 97, column: 10, scope: !53, atomGroup: 28, atomRank: 1)
!126 = !DILocation(line: 98, column: 7, scope: !53, atomGroup: 29, atomRank: 2)
!127 = !DILocation(line: 99, column: 22, scope: !53)
!128 = !DILocation(line: 99, column: 12, scope: !53)
!129 = !DILocation(line: 99, column: 39, scope: !53)
!130 = !DILocation(line: 99, column: 48, scope: !53)
!131 = !DILocation(line: 99, column: 36, scope: !53)
!132 = !DILocation(line: 99, column: 55, scope: !53, atomGroup: 30, atomRank: 2)
!133 = !DILocation(line: 99, column: 10, scope: !53, atomGroup: 30, atomRank: 1)
!134 = !DILocation(line: 100, column: 5, scope: !53)
!135 = !DILocation(line: 100, column: 10, scope: !53, atomGroup: 31, atomRank: 1)
!136 = !DILocation(line: 101, column: 7, scope: !53, atomGroup: 32, atomRank: 2)
!137 = !DILocation(line: 102, column: 10, scope: !53, atomGroup: 33, atomRank: 1)
!138 = !DILocation(line: 103, column: 5, scope: !53)
!139 = !DILocation(line: 103, column: 10, scope: !53, atomGroup: 34, atomRank: 1)
!140 = !DILocation(line: 104, column: 7, scope: !53, atomGroup: 35, atomRank: 2)
!141 = !DILocation(line: 105, column: 10, scope: !53, atomGroup: 36, atomRank: 1)
!142 = !DILocation(line: 106, column: 5, scope: !53)
!143 = !DILocation(line: 106, column: 10, scope: !53, atomGroup: 37, atomRank: 1)
!144 = !DILocation(line: 109, column: 7, scope: !53, atomGroup: 40, atomRank: 2)
!145 = !DILocation(line: 110, column: 5, scope: !53, atomGroup: 177, atomRank: 1)
!146 = !DILocation(line: 120, column: 11, scope: !147, atomGroup: 52, atomRank: 2)
!147 = distinct !DILexicalBlock(scope: !148, file: !54, line: 110, column: 29)
!148 = distinct !DILexicalBlock(scope: !53, file: !54, line: 110, column: 5)
!149 = !DILocation(line: 112, column: 43, scope: !147)
!150 = !DILocation(line: 112, column: 49, scope: !147)
!151 = !DILocation(line: 112, column: 9, scope: !147)
!152 = !DILocation(line: 113, column: 23, scope: !147)
!153 = !DILocation(line: 113, column: 16, scope: !147)
!154 = !DILocation(line: 113, column: 36, scope: !147)
!155 = !DILocation(line: 113, column: 29, scope: !147)
!156 = !DILocation(line: 113, column: 39, scope: !147)
!157 = !DILocation(line: 113, column: 26, scope: !147, atomGroup: 45, atomRank: 2)
!158 = !DILocation(line: 113, column: 14, scope: !147, atomGroup: 45, atomRank: 1)
!159 = !DILocation(line: 114, column: 23, scope: !147)
!160 = !DILocation(line: 114, column: 16, scope: !147)
!161 = !DILocation(line: 114, column: 36, scope: !147)
!162 = !DILocation(line: 114, column: 29, scope: !147)
!163 = !DILocation(line: 114, column: 39, scope: !147)
!164 = !DILocation(line: 114, column: 46, scope: !147, atomGroup: 46, atomRank: 2)
!165 = !DILocation(line: 114, column: 9, scope: !147)
!166 = !DILocation(line: 114, column: 14, scope: !147, atomGroup: 46, atomRank: 1)
!167 = !DILocation(line: 115, column: 11, scope: !147, atomGroup: 47, atomRank: 2)
!168 = !DILocation(line: 116, column: 23, scope: !147)
!169 = !DILocation(line: 116, column: 16, scope: !147)
!170 = !DILocation(line: 116, column: 36, scope: !147)
!171 = !DILocation(line: 116, column: 29, scope: !147)
!172 = !DILocation(line: 116, column: 39, scope: !147)
!173 = !DILocation(line: 116, column: 26, scope: !147, atomGroup: 48, atomRank: 2)
!174 = !DILocation(line: 116, column: 14, scope: !147, atomGroup: 48, atomRank: 1)
!175 = !DILocation(line: 117, column: 23, scope: !147)
!176 = !DILocation(line: 117, column: 16, scope: !147)
!177 = !DILocation(line: 117, column: 36, scope: !147)
!178 = !DILocation(line: 117, column: 29, scope: !147)
!179 = !DILocation(line: 117, column: 39, scope: !147)
!180 = !DILocation(line: 117, column: 46, scope: !147, atomGroup: 49, atomRank: 2)
!181 = !DILocation(line: 117, column: 9, scope: !147)
!182 = !DILocation(line: 117, column: 14, scope: !147, atomGroup: 49, atomRank: 1)
!183 = !DILocation(line: 118, column: 11, scope: !147, atomGroup: 50, atomRank: 2)
!184 = !DILocation(line: 110, column: 25, scope: !148, atomGroup: 53, atomRank: 2)
!185 = !DILocation(line: 110, column: 19, scope: !148, atomGroup: 42, atomRank: 1)
!186 = !DILocation(line: 110, column: 5, scope: !53, atomGroup: 43, atomRank: 1)
!187 = distinct !{!187, !188, !189}
!188 = !DILocation(line: 110, column: 5, scope: !53)
!189 = !DILocation(line: 121, column: 5, scope: !53)
!190 = !DILocation(line: 107, column: 7, scope: !53, atomGroup: 38, atomRank: 2)
!191 = !DILocation(line: 122, column: 12, scope: !53, atomGroup: 55, atomRank: 1)
!192 = !DILocation(line: 123, column: 5, scope: !53)
!193 = !DILocation(line: 123, column: 12, scope: !53, atomGroup: 56, atomRank: 1)
!194 = !DILocation(line: 124, column: 19, scope: !53)
!195 = !DILocation(line: 124, column: 5, scope: !53)
!196 = !DILocation(line: 125, column: 1, scope: !53)
!197 = !DILocation(line: 125, column: 1, scope: !53, atomGroup: 57, atomRank: 1)
!198 = !DISubprogram(name: "Dma_BeginDirect", scope: !199, file: !199, line: 125, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!199 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!200 = !DISubroutineType(types: !201)
!201 = !{!202}
!202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64)
!203 = !DISubprogram(name: "GfxPostQuad_Set", scope: !54, file: !54, line: 15, type: !204, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!204 = !DISubroutineType(types: !205)
!205 = !{null, !206, !10, !10, !207, !207, !207, !207, !10, !10, !10, !10, !207}
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!207 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !208)
!208 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!209 = !DISubprogram(name: "Dma_EndDirect", scope: !199, file: !199, line: 126, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!210 = !DISubroutineType(types: !211)
!211 = !{null, !202}
!212 = distinct !DISubprogram(name: "GfxPost_CopyAlphaToDepth", scope: !54, file: !54, line: 128, type: !213, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !215, keyInstructions: true)
!213 = !DISubroutineType(types: !214)
!214 = !{null}
!215 = !{!216, !217, !218, !219, !220, !221, !222, !223, !224, !225, !226}
!216 = !DILocalVariable(name: "q", scope: !212, file: !54, line: 129, type: !63)
!217 = !DILocalVariable(name: "p", scope: !212, file: !54, line: 130, type: !85)
!218 = !DILocalVariable(name: "tag", scope: !212, file: !54, line: 131, type: !85)
!219 = !DILocalVariable(name: "i", scope: !212, file: !54, line: 132, type: !10)
!220 = !DILocalVariable(name: "u1", scope: !212, file: !54, line: 133, type: !10)
!221 = !DILocalVariable(name: "w", scope: !212, file: !54, line: 134, type: !10)
!222 = !DILocalVariable(name: "tw", scope: !212, file: !54, line: 135, type: !10)
!223 = !DILocalVariable(name: "u", scope: !212, file: !54, line: 136, type: !10)
!224 = !DILocalVariable(name: "x", scope: !212, file: !54, line: 137, type: !10)
!225 = !DILocalVariable(name: "h", scope: !212, file: !54, line: 138, type: !10)
!226 = !DILocalVariable(name: "n", scope: !212, file: !54, line: 139, type: !10)
!227 = distinct !DIAssignID()
!228 = !DILocation(line: 0, scope: !212)
!229 = !DILocation(line: 129, column: 5, scope: !212)
!230 = !DILocation(line: 141, column: 9, scope: !212, atomGroup: 7, atomRank: 3)
!231 = !DILocation(line: 141, column: 9, scope: !212, atomGroup: 7, atomRank: 2)
!232 = !DILocation(line: 142, column: 10, scope: !212, atomGroup: 8, atomRank: 1)
!233 = !DILocation(line: 143, column: 5, scope: !212)
!234 = !DILocation(line: 143, column: 10, scope: !212, atomGroup: 9, atomRank: 1)
!235 = !DILocation(line: 144, column: 7, scope: !212, atomGroup: 10, atomRank: 2)
!236 = !DILocation(line: 145, column: 10, scope: !212, atomGroup: 11, atomRank: 1)
!237 = !DILocation(line: 146, column: 5, scope: !212)
!238 = !DILocation(line: 146, column: 10, scope: !212, atomGroup: 12, atomRank: 1)
!239 = !DILocation(line: 147, column: 7, scope: !212, atomGroup: 13, atomRank: 2)
!240 = !DILocation(line: 148, column: 10, scope: !212, atomGroup: 14, atomRank: 1)
!241 = !DILocation(line: 149, column: 5, scope: !212)
!242 = !DILocation(line: 149, column: 10, scope: !212, atomGroup: 15, atomRank: 1)
!243 = !DILocation(line: 150, column: 7, scope: !212, atomGroup: 16, atomRank: 2)
!244 = !DILocation(line: 151, column: 10, scope: !212, atomGroup: 17, atomRank: 1)
!245 = !DILocation(line: 152, column: 5, scope: !212)
!246 = !DILocation(line: 152, column: 10, scope: !212, atomGroup: 18, atomRank: 1)
!247 = !DILocation(line: 153, column: 7, scope: !212, atomGroup: 19, atomRank: 2)
!248 = !DILocation(line: 154, column: 10, scope: !212, atomGroup: 20, atomRank: 1)
!249 = !DILocation(line: 155, column: 5, scope: !212)
!250 = !DILocation(line: 155, column: 10, scope: !212, atomGroup: 21, atomRank: 1)
!251 = !DILocation(line: 156, column: 7, scope: !212, atomGroup: 22, atomRank: 2)
!252 = !DILocation(line: 157, column: 10, scope: !212, atomGroup: 23, atomRank: 1)
!253 = !DILocation(line: 158, column: 5, scope: !212)
!254 = !DILocation(line: 158, column: 10, scope: !212, atomGroup: 24, atomRank: 1)
!255 = !DILocation(line: 159, column: 7, scope: !212, atomGroup: 25, atomRank: 2)
!256 = !DILocation(line: 160, column: 10, scope: !212, atomGroup: 26, atomRank: 1)
!257 = !DILocation(line: 161, column: 5, scope: !212)
!258 = !DILocation(line: 161, column: 10, scope: !212, atomGroup: 27, atomRank: 1)
!259 = !DILocation(line: 162, column: 7, scope: !212, atomGroup: 28, atomRank: 2)
!260 = !DILocation(line: 163, column: 19, scope: !212)
!261 = !DILocation(line: 163, column: 25, scope: !212)
!262 = !DILocation(line: 163, column: 12, scope: !212)
!263 = !DILocation(line: 163, column: 12, scope: !212, atomGroup: 29, atomRank: 2)
!264 = !DILocation(line: 163, column: 10, scope: !212, atomGroup: 29, atomRank: 1)
!265 = !DILocation(line: 164, column: 5, scope: !212)
!266 = !DILocation(line: 164, column: 10, scope: !212, atomGroup: 30, atomRank: 1)
!267 = !DILocation(line: 165, column: 7, scope: !212, atomGroup: 31, atomRank: 2)
!268 = !DILocation(line: 166, column: 10, scope: !212, atomGroup: 32, atomRank: 1)
!269 = !DILocation(line: 167, column: 5, scope: !212)
!270 = !DILocation(line: 167, column: 10, scope: !212, atomGroup: 33, atomRank: 1)
!271 = !DILocation(line: 168, column: 7, scope: !212, atomGroup: 34, atomRank: 2)
!272 = !DILocation(line: 169, column: 10, scope: !212, atomGroup: 35, atomRank: 1)
!273 = !DILocation(line: 170, column: 5, scope: !212)
!274 = !DILocation(line: 170, column: 10, scope: !212, atomGroup: 36, atomRank: 1)
!275 = !DILocation(line: 173, column: 7, scope: !212, atomGroup: 39, atomRank: 2)
!276 = !DILocation(line: 174, column: 5, scope: !212, atomGroup: 179, atomRank: 1)
!277 = !DILocation(line: 184, column: 11, scope: !278, atomGroup: 51, atomRank: 2)
!278 = distinct !DILexicalBlock(scope: !279, file: !54, line: 174, column: 29)
!279 = distinct !DILexicalBlock(scope: !212, file: !54, line: 174, column: 5)
!280 = !DILocation(line: 176, column: 43, scope: !278)
!281 = !DILocation(line: 176, column: 49, scope: !278)
!282 = !DILocation(line: 176, column: 9, scope: !278)
!283 = !DILocation(line: 177, column: 23, scope: !278)
!284 = !DILocation(line: 177, column: 16, scope: !278)
!285 = !DILocation(line: 177, column: 36, scope: !278)
!286 = !DILocation(line: 177, column: 29, scope: !278)
!287 = !DILocation(line: 177, column: 39, scope: !278)
!288 = !DILocation(line: 177, column: 26, scope: !278, atomGroup: 44, atomRank: 2)
!289 = !DILocation(line: 177, column: 14, scope: !278, atomGroup: 44, atomRank: 1)
!290 = !DILocation(line: 178, column: 23, scope: !278)
!291 = !DILocation(line: 178, column: 16, scope: !278)
!292 = !DILocation(line: 178, column: 36, scope: !278)
!293 = !DILocation(line: 178, column: 29, scope: !278)
!294 = !DILocation(line: 178, column: 39, scope: !278)
!295 = !DILocation(line: 178, column: 26, scope: !278, atomGroup: 45, atomRank: 2)
!296 = !DILocation(line: 178, column: 9, scope: !278)
!297 = !DILocation(line: 178, column: 14, scope: !278, atomGroup: 45, atomRank: 1)
!298 = !DILocation(line: 179, column: 11, scope: !278, atomGroup: 46, atomRank: 2)
!299 = !DILocation(line: 180, column: 23, scope: !278)
!300 = !DILocation(line: 180, column: 16, scope: !278)
!301 = !DILocation(line: 180, column: 36, scope: !278)
!302 = !DILocation(line: 180, column: 29, scope: !278)
!303 = !DILocation(line: 180, column: 39, scope: !278)
!304 = !DILocation(line: 180, column: 26, scope: !278, atomGroup: 47, atomRank: 2)
!305 = !DILocation(line: 180, column: 14, scope: !278, atomGroup: 47, atomRank: 1)
!306 = !DILocation(line: 181, column: 23, scope: !278)
!307 = !DILocation(line: 181, column: 16, scope: !278)
!308 = !DILocation(line: 181, column: 36, scope: !278)
!309 = !DILocation(line: 181, column: 29, scope: !278)
!310 = !DILocation(line: 181, column: 39, scope: !278)
!311 = !DILocation(line: 181, column: 26, scope: !278, atomGroup: 48, atomRank: 2)
!312 = !DILocation(line: 181, column: 9, scope: !278)
!313 = !DILocation(line: 181, column: 14, scope: !278, atomGroup: 48, atomRank: 1)
!314 = !DILocation(line: 182, column: 11, scope: !278, atomGroup: 49, atomRank: 2)
!315 = !DILocation(line: 174, column: 25, scope: !279, atomGroup: 52, atomRank: 2)
!316 = !DILocation(line: 174, column: 19, scope: !279, atomGroup: 41, atomRank: 1)
!317 = !DILocation(line: 174, column: 5, scope: !212, atomGroup: 42, atomRank: 1)
!318 = distinct !{!318, !319, !320}
!319 = !DILocation(line: 174, column: 5, scope: !212)
!320 = !DILocation(line: 185, column: 5, scope: !212)
!321 = !DILocation(line: 171, column: 7, scope: !212, atomGroup: 37, atomRank: 2)
!322 = !DILocation(line: 186, column: 12, scope: !212, atomGroup: 54, atomRank: 1)
!323 = !DILocation(line: 187, column: 5, scope: !212)
!324 = !DILocation(line: 187, column: 12, scope: !212, atomGroup: 55, atomRank: 1)
!325 = !DILocation(line: 188, column: 10, scope: !212, atomGroup: 56, atomRank: 1)
!326 = !DILocation(line: 189, column: 5, scope: !212)
!327 = !DILocation(line: 189, column: 10, scope: !212, atomGroup: 57, atomRank: 1)
!328 = !DILocation(line: 190, column: 7, scope: !212, atomGroup: 58, atomRank: 2)
!329 = !DILocation(line: 191, column: 19, scope: !212)
!330 = !DILocation(line: 191, column: 25, scope: !212)
!331 = !DILocation(line: 191, column: 12, scope: !212)
!332 = !DILocation(line: 191, column: 12, scope: !212, atomGroup: 59, atomRank: 3)
!333 = !DILocation(line: 191, column: 10, scope: !212, atomGroup: 59, atomRank: 1)
!334 = !DILocation(line: 192, column: 5, scope: !212)
!335 = !DILocation(line: 192, column: 10, scope: !212, atomGroup: 60, atomRank: 1)
!336 = !DILocation(line: 193, column: 7, scope: !212, atomGroup: 61, atomRank: 2)
!337 = !DILocation(line: 194, column: 19, scope: !212)
!338 = !DILocation(line: 194, column: 5, scope: !212)
!339 = !DILocation(line: 195, column: 1, scope: !212)
!340 = !DILocation(line: 195, column: 1, scope: !212, atomGroup: 62, atomRank: 1)
!341 = distinct !DISubprogram(name: "GfxPost_DrawTexRect", scope: !54, file: !54, line: 198, type: !342, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !344, keyInstructions: true)
!342 = !DISubroutineType(types: !343)
!343 = !{null, !3, !10, !10, !10, !10, !10}
!344 = !{!345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !355}
!345 = !DILocalVariable(name: "tex0", arg: 1, scope: !341, file: !54, line: 198, type: !3)
!346 = !DILocalVariable(name: "x", arg: 2, scope: !341, file: !54, line: 198, type: !10)
!347 = !DILocalVariable(name: "y", arg: 3, scope: !341, file: !54, line: 198, type: !10)
!348 = !DILocalVariable(name: "w", arg: 4, scope: !341, file: !54, line: 198, type: !10)
!349 = !DILocalVariable(name: "h", arg: 5, scope: !341, file: !54, line: 198, type: !10)
!350 = !DILocalVariable(name: "fullHeight", arg: 6, scope: !341, file: !54, line: 198, type: !10)
!351 = !DILocalVariable(name: "q", scope: !341, file: !54, line: 199, type: !63)
!352 = !DILocalVariable(name: "p", scope: !341, file: !54, line: 200, type: !85)
!353 = !DILocalVariable(name: "tw", scope: !341, file: !54, line: 201, type: !10)
!354 = !DILocalVariable(name: "th", scope: !341, file: !54, line: 202, type: !10)
!355 = !DILocalVariable(name: "f", scope: !341, file: !54, line: 203, type: !356)
!356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !357, size: 32)
!357 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxLens", file: !38, line: 66, baseType: !358)
!358 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxLens", file: !38, line: 57, size: 384, elements: !359)
!359 = !{!360, !361, !362, !363, !364, !365, !366, !367}
!360 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !358, file: !38, line: 58, baseType: !27, size: 128)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !358, file: !38, line: 59, baseType: !10, size: 32, offset: 128)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "lifeMax", scope: !358, file: !38, line: 60, baseType: !10, size: 32, offset: 160)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !358, file: !38, line: 61, baseType: !6, size: 32, offset: 192)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !358, file: !38, line: 62, baseType: !14, size: 32, offset: 224)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !358, file: !38, line: 63, baseType: !10, size: 32, offset: 256)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !358, file: !38, line: 64, baseType: !10, size: 32, offset: 288)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !358, file: !38, line: 65, baseType: !368, size: 64, offset: 320)
!368 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !369)
!369 = !{!370}
!370 = !DISubrange(count: 2)
!371 = distinct !DIAssignID()
!372 = !DILocation(line: 0, scope: !341)
!373 = !DILocation(line: 199, column: 5, scope: !341)
!374 = !DILocation(line: 205, column: 9, scope: !341, atomGroup: 1, atomRank: 3)
!375 = !DILocation(line: 205, column: 9, scope: !341, atomGroup: 1, atomRank: 2)
!376 = !DILocation(line: 206, column: 10, scope: !341, atomGroup: 2, atomRank: 1)
!377 = !DILocation(line: 207, column: 5, scope: !341)
!378 = !DILocation(line: 207, column: 10, scope: !341, atomGroup: 3, atomRank: 1)
!379 = !DILocation(line: 208, column: 7, scope: !341, atomGroup: 4, atomRank: 2)
!380 = !DILocation(line: 209, column: 10, scope: !341, atomGroup: 5, atomRank: 1)
!381 = !DILocation(line: 210, column: 5, scope: !341)
!382 = !DILocation(line: 210, column: 10, scope: !341, atomGroup: 6, atomRank: 1)
!383 = !DILocation(line: 211, column: 7, scope: !341, atomGroup: 7, atomRank: 2)
!384 = !DILocation(line: 212, column: 10, scope: !341, atomGroup: 8, atomRank: 1)
!385 = !DILocation(line: 213, column: 5, scope: !341)
!386 = !DILocation(line: 213, column: 10, scope: !341, atomGroup: 9, atomRank: 1)
!387 = !DILocation(line: 214, column: 7, scope: !341, atomGroup: 10, atomRank: 2)
!388 = !DILocation(line: 215, column: 10, scope: !341, atomGroup: 11, atomRank: 1)
!389 = !DILocation(line: 216, column: 5, scope: !341)
!390 = !DILocation(line: 216, column: 10, scope: !341, atomGroup: 12, atomRank: 1)
!391 = !DILocation(line: 217, column: 7, scope: !341, atomGroup: 13, atomRank: 2)
!392 = !DILocation(line: 218, column: 10, scope: !341, atomGroup: 14, atomRank: 1)
!393 = !DILocation(line: 219, column: 5, scope: !341)
!394 = !DILocation(line: 219, column: 10, scope: !341, atomGroup: 15, atomRank: 1)
!395 = !DILocation(line: 220, column: 7, scope: !341, atomGroup: 16, atomRank: 2)
!396 = !DILocation(line: 221, column: 10, scope: !341, atomGroup: 17, atomRank: 1)
!397 = !DILocation(line: 222, column: 5, scope: !341)
!398 = !DILocation(line: 222, column: 10, scope: !341, atomGroup: 18, atomRank: 1)
!399 = !DILocation(line: 223, column: 7, scope: !341, atomGroup: 19, atomRank: 2)
!400 = !DILocation(line: 224, column: 10, scope: !341, atomGroup: 20, atomRank: 1)
!401 = !DILocation(line: 225, column: 5, scope: !341)
!402 = !DILocation(line: 225, column: 10, scope: !341, atomGroup: 21, atomRank: 1)
!403 = !DILocation(line: 226, column: 7, scope: !341, atomGroup: 22, atomRank: 2)
!404 = !DILocation(line: 227, column: 10, scope: !341, atomGroup: 23, atomRank: 1)
!405 = !DILocation(line: 228, column: 5, scope: !341)
!406 = !DILocation(line: 228, column: 10, scope: !341, atomGroup: 24, atomRank: 1)
!407 = !DILocation(line: 229, column: 7, scope: !341, atomGroup: 25, atomRank: 2)
!408 = !DILocation(line: 230, column: 10, scope: !341, atomGroup: 26, atomRank: 1)
!409 = !DILocation(line: 231, column: 5, scope: !341)
!410 = !DILocation(line: 231, column: 10, scope: !341, atomGroup: 27, atomRank: 1)
!411 = !DILocation(line: 234, column: 20, scope: !412, atomGroup: 30, atomRank: 2)
!412 = distinct !DILexicalBlock(scope: !341, file: !54, line: 234, column: 9)
!413 = !DILocation(line: 234, column: 20, scope: !412, atomGroup: 30, atomRank: 1)
!414 = !DILocation(line: 233, column: 16, scope: !341)
!415 = !DILocation(line: 233, column: 34, scope: !341)
!416 = !DILocation(line: 233, column: 12, scope: !341, atomGroup: 29, atomRank: 2)
!417 = !DILocation(line: 232, column: 7, scope: !341, atomGroup: 28, atomRank: 2)
!418 = !DILocation(line: 239, column: 45, scope: !341)
!419 = !DILocation(line: 239, column: 5, scope: !341)
!420 = !DILocation(line: 240, column: 10, scope: !341, atomGroup: 33, atomRank: 1)
!421 = !DILocation(line: 241, column: 5, scope: !341)
!422 = !DILocation(line: 241, column: 10, scope: !341, atomGroup: 34, atomRank: 1)
!423 = !DILocation(line: 242, column: 7, scope: !341, atomGroup: 35, atomRank: 2)
!424 = !DILocation(line: 243, column: 19, scope: !341)
!425 = !DILocation(line: 243, column: 12, scope: !341)
!426 = !DILocation(line: 243, column: 32, scope: !341)
!427 = !DILocation(line: 243, column: 25, scope: !341)
!428 = !DILocation(line: 243, column: 35, scope: !341)
!429 = !DILocation(line: 243, column: 22, scope: !341, atomGroup: 36, atomRank: 2)
!430 = !DILocation(line: 243, column: 10, scope: !341, atomGroup: 36, atomRank: 1)
!431 = !DILocation(line: 244, column: 19, scope: !341)
!432 = !DILocation(line: 244, column: 12, scope: !341)
!433 = !DILocation(line: 244, column: 32, scope: !341)
!434 = !DILocation(line: 244, column: 25, scope: !341)
!435 = !DILocation(line: 244, column: 35, scope: !341)
!436 = !DILocation(line: 244, column: 22, scope: !341, atomGroup: 37, atomRank: 2)
!437 = !DILocation(line: 244, column: 5, scope: !341)
!438 = !DILocation(line: 244, column: 10, scope: !341, atomGroup: 37, atomRank: 1)
!439 = !DILocation(line: 245, column: 7, scope: !341, atomGroup: 38, atomRank: 2)
!440 = !DILocation(line: 246, column: 19, scope: !341)
!441 = !DILocation(line: 246, column: 12, scope: !341)
!442 = !DILocation(line: 246, column: 32, scope: !341)
!443 = !DILocation(line: 246, column: 25, scope: !341)
!444 = !DILocation(line: 246, column: 35, scope: !341)
!445 = !DILocation(line: 246, column: 22, scope: !341, atomGroup: 39, atomRank: 2)
!446 = !DILocation(line: 246, column: 10, scope: !341, atomGroup: 39, atomRank: 1)
!447 = !DILocation(line: 247, column: 19, scope: !341)
!448 = !DILocation(line: 247, column: 12, scope: !341)
!449 = !DILocation(line: 247, column: 32, scope: !341)
!450 = !DILocation(line: 247, column: 25, scope: !341)
!451 = !DILocation(line: 247, column: 35, scope: !341)
!452 = !DILocation(line: 247, column: 22, scope: !341, atomGroup: 40, atomRank: 2)
!453 = !DILocation(line: 247, column: 5, scope: !341)
!454 = !DILocation(line: 247, column: 10, scope: !341, atomGroup: 40, atomRank: 1)
!455 = !DILocation(line: 248, column: 7, scope: !341, atomGroup: 41, atomRank: 2)
!456 = !DILocation(line: 249, column: 10, scope: !341, atomGroup: 42, atomRank: 1)
!457 = !DILocation(line: 250, column: 5, scope: !341)
!458 = !DILocation(line: 250, column: 10, scope: !341, atomGroup: 43, atomRank: 1)
!459 = !DILocation(line: 251, column: 7, scope: !341, atomGroup: 44, atomRank: 2)
!460 = !DILocation(line: 252, column: 10, scope: !341, atomGroup: 45, atomRank: 1)
!461 = !DILocation(line: 253, column: 5, scope: !341)
!462 = !DILocation(line: 253, column: 10, scope: !341, atomGroup: 46, atomRank: 1)
!463 = !DILocation(line: 254, column: 7, scope: !341, atomGroup: 47, atomRank: 2)
!464 = !DILocation(line: 255, column: 19, scope: !341)
!465 = !DILocation(line: 255, column: 5, scope: !341)
!466 = !DILocation(line: 256, column: 1, scope: !341)
!467 = !DILocation(line: 256, column: 1, scope: !341, atomGroup: 48, atomRank: 1)
!468 = distinct !DISubprogram(name: "GfxPost_DrawTintRect", scope: !54, file: !54, line: 261, type: !469, scopeLine: 261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !472, keyInstructions: true)
!469 = !DISubroutineType(types: !470)
!470 = !{null, !3, !471}
!471 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!472 = !{!473, !474, !475, !476, !477, !478}
!473 = !DILocalVariable(name: "alpha", arg: 1, scope: !468, file: !54, line: 261, type: !3)
!474 = !DILocalVariable(name: "color", arg: 2, scope: !468, file: !54, line: 261, type: !471)
!475 = !DILocalVariable(name: "p", scope: !468, file: !54, line: 262, type: !85)
!476 = !DILocalVariable(name: "tag", scope: !468, file: !54, line: 263, type: !85)
!477 = !DILocalVariable(name: "i", scope: !468, file: !54, line: 264, type: !10)
!478 = !DILocalVariable(name: "x", scope: !468, file: !54, line: 265, type: !10)
!479 = !DILocation(line: 0, scope: !468)
!480 = !DILocation(line: 267, column: 5, scope: !468)
!481 = !DILocation(line: 268, column: 5, scope: !468)
!482 = !DILocation(line: 269, column: 9, scope: !468, atomGroup: 2, atomRank: 3)
!483 = !DILocation(line: 269, column: 9, scope: !468, atomGroup: 2, atomRank: 2)
!484 = !DILocation(line: 270, column: 10, scope: !468, atomGroup: 3, atomRank: 1)
!485 = !DILocation(line: 271, column: 5, scope: !468)
!486 = !DILocation(line: 271, column: 10, scope: !468, atomGroup: 4, atomRank: 1)
!487 = !DILocation(line: 272, column: 7, scope: !468, atomGroup: 5, atomRank: 2)
!488 = !DILocation(line: 273, column: 10, scope: !468, atomGroup: 6, atomRank: 1)
!489 = !DILocation(line: 274, column: 5, scope: !468)
!490 = !DILocation(line: 274, column: 10, scope: !468, atomGroup: 7, atomRank: 1)
!491 = !DILocation(line: 275, column: 7, scope: !468, atomGroup: 8, atomRank: 2)
!492 = !DILocation(line: 276, column: 10, scope: !468, atomGroup: 9, atomRank: 1)
!493 = !DILocation(line: 277, column: 5, scope: !468)
!494 = !DILocation(line: 277, column: 10, scope: !468, atomGroup: 10, atomRank: 1)
!495 = !DILocation(line: 278, column: 7, scope: !468, atomGroup: 11, atomRank: 2)
!496 = !DILocation(line: 279, column: 10, scope: !468, atomGroup: 12, atomRank: 1)
!497 = !DILocation(line: 280, column: 5, scope: !468)
!498 = !DILocation(line: 280, column: 10, scope: !468, atomGroup: 13, atomRank: 1)
!499 = !DILocation(line: 281, column: 7, scope: !468, atomGroup: 14, atomRank: 2)
!500 = !DILocation(line: 282, column: 10, scope: !468, atomGroup: 15, atomRank: 1)
!501 = !DILocation(line: 283, column: 5, scope: !468)
!502 = !DILocation(line: 283, column: 10, scope: !468, atomGroup: 16, atomRank: 1)
!503 = !DILocation(line: 284, column: 7, scope: !468, atomGroup: 17, atomRank: 2)
!504 = !DILocation(line: 285, column: 33, scope: !468)
!505 = !DILocation(line: 285, column: 21, scope: !468)
!506 = !DILocation(line: 285, column: 12, scope: !468)
!507 = !DILocation(line: 285, column: 59, scope: !468)
!508 = !DILocation(line: 285, column: 47, scope: !468)
!509 = !DILocation(line: 285, column: 61, scope: !468)
!510 = !DILocation(line: 285, column: 35, scope: !468)
!511 = !DILocation(line: 285, column: 91, scope: !468)
!512 = !DILocation(line: 285, column: 79, scope: !468)
!513 = !DILocation(line: 285, column: 93, scope: !468)
!514 = !DILocation(line: 285, column: 67, scope: !468)
!515 = !DILocation(line: 286, column: 34, scope: !468)
!516 = !DILocation(line: 286, column: 22, scope: !468)
!517 = !DILocation(line: 286, column: 36, scope: !468)
!518 = !DILocation(line: 285, column: 100, scope: !468)
!519 = !DILocation(line: 286, column: 43, scope: !468, atomGroup: 18, atomRank: 2)
!520 = !DILocation(line: 285, column: 10, scope: !468, atomGroup: 18, atomRank: 1)
!521 = !DILocation(line: 287, column: 5, scope: !468)
!522 = !DILocation(line: 287, column: 10, scope: !468, atomGroup: 19, atomRank: 1)
!523 = !DILocation(line: 290, column: 7, scope: !468, atomGroup: 22, atomRank: 2)
!524 = !DILocation(line: 291, column: 5, scope: !468, atomGroup: 181, atomRank: 1)
!525 = !DILocation(line: 292, column: 41, scope: !526, atomGroup: 26, atomRank: 2)
!526 = distinct !DILexicalBlock(scope: !527, file: !54, line: 291, column: 30)
!527 = distinct !DILexicalBlock(scope: !468, file: !54, line: 291, column: 5)
!528 = !DILocation(line: 292, column: 14, scope: !526, atomGroup: 26, atomRank: 1)
!529 = !DILocation(line: 293, column: 26, scope: !526)
!530 = !DILocation(line: 293, column: 32, scope: !526)
!531 = !DILocation(line: 293, column: 38, scope: !526)
!532 = !DILocation(line: 293, column: 48, scope: !526, atomGroup: 27, atomRank: 2)
!533 = !DILocation(line: 293, column: 9, scope: !526)
!534 = !DILocation(line: 293, column: 14, scope: !526, atomGroup: 27, atomRank: 1)
!535 = !DILocation(line: 294, column: 11, scope: !526, atomGroup: 28, atomRank: 2)
!536 = !DILocation(line: 292, column: 41, scope: !526, atomGroup: 392, atomRank: 2)
!537 = !DILocation(line: 292, column: 14, scope: !526, atomGroup: 392, atomRank: 1)
!538 = !DILocation(line: 293, column: 48, scope: !526, atomGroup: 393, atomRank: 2)
!539 = !DILocation(line: 293, column: 14, scope: !526, atomGroup: 393, atomRank: 1)
!540 = !DILocation(line: 294, column: 11, scope: !526, atomGroup: 394, atomRank: 2)
!541 = !DILocation(line: 291, column: 26, scope: !527, atomGroup: 395, atomRank: 2)
!542 = !DILocation(line: 291, column: 19, scope: !527, atomGroup: 396, atomRank: 1)
!543 = !DILocation(line: 291, column: 5, scope: !468, atomGroup: 397, atomRank: 1)
!544 = distinct !{!544, !545, !546}
!545 = !DILocation(line: 291, column: 5, scope: !468)
!546 = !DILocation(line: 296, column: 5, scope: !468)
!547 = !DILocation(line: 288, column: 7, scope: !468, atomGroup: 20, atomRank: 2)
!548 = !DILocation(line: 297, column: 12, scope: !468, atomGroup: 32, atomRank: 1)
!549 = !DILocation(line: 298, column: 5, scope: !468)
!550 = !DILocation(line: 298, column: 12, scope: !468, atomGroup: 33, atomRank: 1)
!551 = !DILocation(line: 299, column: 19, scope: !468)
!552 = !DILocation(line: 299, column: 5, scope: !468)
!553 = !DILocation(line: 300, column: 5, scope: !468)
!554 = !DILocation(line: 301, column: 1, scope: !468, atomGroup: 34, atomRank: 1)
!555 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !556, file: !556, line: 121, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!556 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!557 = !DISubprogram(name: "Dma_AddZbuf", scope: !199, file: !199, line: 155, type: !558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!558 = !DISubroutineType(types: !559)
!559 = !{null, !10, !10}
!560 = distinct !DISubprogram(name: "GfxLens_Init", scope: !54, file: !54, line: 304, type: !213, scopeLine: 304, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!561 = !DILocation(line: 305, column: 5, scope: !560)
!562 = !DILocation(line: 306, column: 1, scope: !560, atomGroup: 1, atomRank: 1)
!563 = !DISubprogram(name: "memset", scope: !54, file: !54, line: 14, type: !564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!564 = !DISubroutineType(types: !565)
!565 = !{!566, !566, !10, !6}
!566 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!567 = distinct !DISubprogram(name: "GfxLens_Stub107758", scope: !54, file: !54, line: 309, type: !213, scopeLine: 309, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!568 = !DILocation(line: 310, column: 1, scope: !567, atomGroup: 1, atomRank: 1)
!569 = distinct !DISubprogram(name: "GfxLens_Clear", scope: !54, file: !54, line: 313, type: !213, scopeLine: 313, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!570 = !DILocation(line: 314, column: 5, scope: !569)
!571 = !DILocation(line: 315, column: 1, scope: !569, atomGroup: 1, atomRank: 1)
!572 = distinct !DISubprogram(name: "GfxLens_Start", scope: !54, file: !54, line: 318, type: !573, scopeLine: 318, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !575, keyInstructions: true)
!573 = !DISubroutineType(types: !574)
!574 = !{!10, !471, !10, !6, !10, !14}
!575 = !{!576, !577, !578, !579, !580, !581, !582}
!576 = !DILocalVariable(name: "pos", arg: 1, scope: !572, file: !54, line: 318, type: !471)
!577 = !DILocalVariable(name: "life", arg: 2, scope: !572, file: !54, line: 318, type: !10)
!578 = !DILocalVariable(name: "rgba", arg: 3, scope: !572, file: !54, line: 318, type: !6)
!579 = !DILocalVariable(name: "blend", arg: 4, scope: !572, file: !54, line: 318, type: !10)
!580 = !DILocalVariable(name: "size", arg: 5, scope: !572, file: !54, line: 318, type: !14)
!581 = !DILocalVariable(name: "i", scope: !572, file: !54, line: 319, type: !10)
!582 = !DILocalVariable(name: "f", scope: !572, file: !54, line: 320, type: !356)
!583 = !DILocation(line: 0, scope: !572)
!584 = !DILocation(line: 323, column: 16, scope: !585)
!585 = distinct !DILexicalBlock(scope: !586, file: !54, line: 323, column: 13)
!586 = distinct !DILexicalBlock(scope: !587, file: !54, line: 322, column: 53)
!587 = distinct !DILexicalBlock(scope: !572, file: !54, line: 322, column: 5)
!588 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 5, atomRank: 2)
!589 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 5, atomRank: 1)
!590 = !DILocation(line: 324, column: 16, scope: !591)
!591 = distinct !DILexicalBlock(scope: !585, file: !54, line: 323, column: 27)
!592 = !DILocation(line: 324, column: 24, scope: !591, atomGroup: 6, atomRank: 1)
!593 = !DILocation(line: 325, column: 21, scope: !591, atomGroup: 7, atomRank: 1)
!594 = !DILocation(line: 326, column: 16, scope: !591)
!595 = !DILocation(line: 326, column: 21, scope: !591, atomGroup: 8, atomRank: 1)
!596 = !DILocation(line: 327, column: 16, scope: !591)
!597 = !DILocation(line: 327, column: 22, scope: !591, atomGroup: 9, atomRank: 1)
!598 = !DILocation(line: 328, column: 16, scope: !591)
!599 = !DILocation(line: 328, column: 21, scope: !591, atomGroup: 10, atomRank: 1)
!600 = !DILocation(line: 329, column: 23, scope: !591)
!601 = !DILocation(line: 329, column: 13, scope: !591)
!602 = !DILocation(line: 330, column: 13, scope: !591, atomGroup: 11, atomRank: 1)
!603 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 184, atomRank: 2)
!604 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 184, atomRank: 1)
!605 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 189, atomRank: 2)
!606 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 189, atomRank: 1)
!607 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 194, atomRank: 2)
!608 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 194, atomRank: 1)
!609 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 199, atomRank: 2)
!610 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 199, atomRank: 1)
!611 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 204, atomRank: 2)
!612 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 204, atomRank: 1)
!613 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 209, atomRank: 2)
!614 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 209, atomRank: 1)
!615 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 214, atomRank: 2)
!616 = !DILocation(line: 323, column: 21, scope: !585, atomGroup: 214, atomRank: 1)
!617 = !DILocation(line: 334, column: 1, scope: !572, atomGroup: 16, atomRank: 1)
!618 = !DISubprogram(name: "Vec4_Copy", scope: !54, file: !54, line: 18, type: !619, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!619 = !DISubroutineType(types: !620)
!620 = !{null, !471, !471}
!621 = distinct !DISubprogram(name: "GfxLens_Stop", scope: !54, file: !54, line: 337, type: !622, scopeLine: 337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !624, keyInstructions: true)
!622 = !DISubroutineType(types: !623)
!623 = !{null, !6}
!624 = !{!625}
!625 = !DILocalVariable(name: "slot", arg: 1, scope: !621, file: !54, line: 337, type: !6)
!626 = !DILocation(line: 0, scope: !621)
!627 = !DILocation(line: 338, column: 14, scope: !628, atomGroup: 1, atomRank: 2)
!628 = distinct !DILexicalBlock(scope: !621, file: !54, line: 338, column: 9)
!629 = !DILocation(line: 338, column: 14, scope: !628, atomGroup: 1, atomRank: 1)
!630 = !DILocation(line: 339, column: 9, scope: !631)
!631 = distinct !DILexicalBlock(scope: !628, file: !54, line: 338, column: 19)
!632 = !DILocation(line: 339, column: 29, scope: !631)
!633 = !DILocation(line: 339, column: 34, scope: !631, atomGroup: 2, atomRank: 1)
!634 = !DILocation(line: 340, column: 5, scope: !631)
!635 = !DILocation(line: 341, column: 1, scope: !621, atomGroup: 3, atomRank: 1)
!636 = distinct !DISubprogram(name: "GfxLens_SetHold", scope: !54, file: !54, line: 344, type: !637, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !639, keyInstructions: true)
!637 = !DISubroutineType(types: !638)
!638 = !{null, !6, !10}
!639 = !{!640, !641}
!640 = !DILocalVariable(name: "slot", arg: 1, scope: !636, file: !54, line: 344, type: !6)
!641 = !DILocalVariable(name: "hold", arg: 2, scope: !636, file: !54, line: 344, type: !10)
!642 = !DILocation(line: 0, scope: !636)
!643 = !DILocation(line: 345, column: 14, scope: !644, atomGroup: 1, atomRank: 2)
!644 = distinct !DILexicalBlock(scope: !636, file: !54, line: 345, column: 9)
!645 = !DILocation(line: 345, column: 14, scope: !644, atomGroup: 1, atomRank: 1)
!646 = !DILocation(line: 346, column: 9, scope: !647)
!647 = distinct !DILexicalBlock(scope: !644, file: !54, line: 345, column: 19)
!648 = !DILocation(line: 346, column: 29, scope: !647)
!649 = !DILocation(line: 346, column: 34, scope: !647, atomGroup: 2, atomRank: 1)
!650 = !DILocation(line: 347, column: 5, scope: !647)
!651 = !DILocation(line: 348, column: 1, scope: !636, atomGroup: 3, atomRank: 1)
!652 = distinct !DISubprogram(name: "GfxLens_SetPos", scope: !54, file: !54, line: 351, type: !653, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !655, keyInstructions: true)
!653 = !DISubroutineType(types: !654)
!654 = !{null, !6, !471}
!655 = !{!656, !657}
!656 = !DILocalVariable(name: "slot", arg: 1, scope: !652, file: !54, line: 351, type: !6)
!657 = !DILocalVariable(name: "pos", arg: 2, scope: !652, file: !54, line: 351, type: !471)
!658 = !DILocation(line: 0, scope: !652)
!659 = !DILocation(line: 352, column: 14, scope: !660, atomGroup: 1, atomRank: 2)
!660 = distinct !DILexicalBlock(scope: !652, file: !54, line: 352, column: 9)
!661 = !DILocation(line: 352, column: 14, scope: !660, atomGroup: 1, atomRank: 1)
!662 = !DILocation(line: 353, column: 20, scope: !663)
!663 = distinct !DILexicalBlock(scope: !660, file: !54, line: 352, column: 19)
!664 = !DILocation(line: 353, column: 9, scope: !663)
!665 = !DILocation(line: 354, column: 5, scope: !663)
!666 = !DILocation(line: 355, column: 1, scope: !652, atomGroup: 2, atomRank: 1)
!667 = distinct !DISubprogram(name: "GfxLens_DrawOne", scope: !54, file: !54, line: 359, type: !668, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !671, keyInstructions: true)
!668 = !DISubroutineType(types: !669)
!669 = !{null, !670, !10, !10, !6, !10}
!670 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!671 = !{!672, !673, !674, !675, !676, !677, !678, !679, !680}
!672 = !DILocalVariable(name: "pt", arg: 1, scope: !667, file: !54, line: 359, type: !670)
!673 = !DILocalVariable(name: "split", arg: 2, scope: !667, file: !54, line: 359, type: !10)
!674 = !DILocalVariable(name: "side", arg: 3, scope: !667, file: !54, line: 359, type: !10)
!675 = !DILocalVariable(name: "rgba", arg: 4, scope: !667, file: !54, line: 359, type: !6)
!676 = !DILocalVariable(name: "blend", arg: 5, scope: !667, file: !54, line: 359, type: !10)
!677 = !DILocalVariable(name: "p", scope: !667, file: !54, line: 360, type: !85)
!678 = !DILocalVariable(name: "i", scope: !667, file: !54, line: 361, type: !10)
!679 = !DILocalVariable(name: "s", scope: !667, file: !54, line: 362, type: !14)
!680 = !DILocalVariable(name: "t", scope: !667, file: !54, line: 363, type: !14)
!681 = !DILocation(line: 0, scope: !667)
!682 = !DILocation(line: 365, column: 5, scope: !667)
!683 = !DILocation(line: 366, column: 9, scope: !667, atomGroup: 1, atomRank: 3)
!684 = !DILocation(line: 366, column: 9, scope: !667, atomGroup: 1, atomRank: 2)
!685 = !DILocation(line: 367, column: 10, scope: !667, atomGroup: 2, atomRank: 1)
!686 = !DILocation(line: 368, column: 5, scope: !667)
!687 = !DILocation(line: 368, column: 10, scope: !667, atomGroup: 3, atomRank: 1)
!688 = !DILocation(line: 369, column: 7, scope: !667, atomGroup: 4, atomRank: 2)
!689 = !DILocation(line: 0, scope: !690)
!690 = distinct !DILexicalBlock(scope: !667, file: !54, line: 370, column: 20)
!691 = !DILocation(line: 370, column: 5, scope: !667, atomGroup: 5, atomRank: 1)
!692 = !DILocation(line: 388, column: 10, scope: !667, atomGroup: 18, atomRank: 1)
!693 = !DILocation(line: 389, column: 5, scope: !667)
!694 = !DILocation(line: 389, column: 10, scope: !667, atomGroup: 19, atomRank: 1)
!695 = !DILocation(line: 390, column: 7, scope: !667, atomGroup: 20, atomRank: 2)
!696 = !DILocation(line: 391, column: 10, scope: !667, atomGroup: 21, atomRank: 1)
!697 = !DILocation(line: 392, column: 5, scope: !667)
!698 = !DILocation(line: 392, column: 10, scope: !667, atomGroup: 22, atomRank: 1)
!699 = !DILocation(line: 393, column: 7, scope: !667, atomGroup: 23, atomRank: 2)
!700 = !DILocation(line: 394, column: 10, scope: !667, atomGroup: 24, atomRank: 1)
!701 = !DILocation(line: 395, column: 5, scope: !667)
!702 = !DILocation(line: 395, column: 10, scope: !667, atomGroup: 25, atomRank: 1)
!703 = !DILocation(line: 396, column: 7, scope: !667, atomGroup: 26, atomRank: 2)
!704 = !DILocation(line: 397, column: 10, scope: !667, atomGroup: 27, atomRank: 1)
!705 = !DILocation(line: 398, column: 5, scope: !667)
!706 = !DILocation(line: 398, column: 10, scope: !667, atomGroup: 28, atomRank: 1)
!707 = !DILocation(line: 399, column: 7, scope: !667, atomGroup: 29, atomRank: 2)
!708 = !DILocation(line: 401, column: 14, scope: !709, atomGroup: 33, atomRank: 1)
!709 = distinct !DILexicalBlock(scope: !710, file: !54, line: 400, column: 29)
!710 = distinct !DILexicalBlock(scope: !667, file: !54, line: 400, column: 5)
!711 = !DILocation(line: 402, column: 9, scope: !709)
!712 = !DILocation(line: 402, column: 14, scope: !709, atomGroup: 34, atomRank: 1)
!713 = !DILocation(line: 403, column: 11, scope: !709, atomGroup: 35, atomRank: 2)
!714 = !DILocation(line: 404, column: 14, scope: !709, atomGroup: 36, atomRank: 1)
!715 = !DILocation(line: 405, column: 27, scope: !709)
!716 = !DILocation(line: 405, column: 16, scope: !709)
!717 = !DILocation(line: 405, column: 43, scope: !709)
!718 = !DILocation(line: 405, column: 32, scope: !709)
!719 = !DILocation(line: 405, column: 45, scope: !709)
!720 = !DILocation(line: 405, column: 29, scope: !709, atomGroup: 37, atomRank: 2)
!721 = !DILocation(line: 405, column: 9, scope: !709)
!722 = !DILocation(line: 405, column: 14, scope: !709, atomGroup: 37, atomRank: 1)
!723 = !DILocation(line: 406, column: 11, scope: !709, atomGroup: 38, atomRank: 2)
!724 = !DILocation(line: 407, column: 14, scope: !709, atomGroup: 39, atomRank: 1)
!725 = !DILocation(line: 408, column: 27, scope: !709)
!726 = !DILocation(line: 408, column: 16, scope: !709)
!727 = !DILocation(line: 408, column: 43, scope: !709)
!728 = !DILocation(line: 408, column: 32, scope: !709)
!729 = !DILocation(line: 408, column: 45, scope: !709)
!730 = !DILocation(line: 408, column: 29, scope: !709, atomGroup: 40, atomRank: 2)
!731 = !DILocation(line: 408, column: 9, scope: !709)
!732 = !DILocation(line: 408, column: 14, scope: !709, atomGroup: 40, atomRank: 1)
!733 = !DILocation(line: 409, column: 11, scope: !709, atomGroup: 41, atomRank: 2)
!734 = !DILocation(line: 401, column: 14, scope: !709, atomGroup: 221, atomRank: 1)
!735 = !DILocation(line: 402, column: 14, scope: !709, atomGroup: 222, atomRank: 1)
!736 = !DILocation(line: 403, column: 11, scope: !709, atomGroup: 223, atomRank: 2)
!737 = !DILocation(line: 404, column: 14, scope: !709, atomGroup: 224, atomRank: 1)
!738 = !DILocation(line: 405, column: 21, scope: !709)
!739 = !DILocation(line: 405, column: 29, scope: !709, atomGroup: 225, atomRank: 2)
!740 = !DILocation(line: 405, column: 14, scope: !709, atomGroup: 225, atomRank: 1)
!741 = !DILocation(line: 406, column: 11, scope: !709, atomGroup: 226, atomRank: 2)
!742 = !DILocation(line: 407, column: 14, scope: !709, atomGroup: 227, atomRank: 1)
!743 = !DILocation(line: 408, column: 29, scope: !709, atomGroup: 228, atomRank: 2)
!744 = !DILocation(line: 408, column: 14, scope: !709, atomGroup: 228, atomRank: 1)
!745 = !DILocation(line: 409, column: 11, scope: !709, atomGroup: 229, atomRank: 2)
!746 = !DILocation(line: 401, column: 14, scope: !709, atomGroup: 233, atomRank: 1)
!747 = !DILocation(line: 402, column: 14, scope: !709, atomGroup: 234, atomRank: 1)
!748 = !DILocation(line: 403, column: 11, scope: !709, atomGroup: 235, atomRank: 2)
!749 = !DILocation(line: 404, column: 14, scope: !709, atomGroup: 236, atomRank: 1)
!750 = !DILocation(line: 405, column: 29, scope: !709, atomGroup: 237, atomRank: 2)
!751 = !DILocation(line: 405, column: 14, scope: !709, atomGroup: 237, atomRank: 1)
!752 = !DILocation(line: 406, column: 11, scope: !709, atomGroup: 238, atomRank: 2)
!753 = !DILocation(line: 407, column: 14, scope: !709, atomGroup: 239, atomRank: 1)
!754 = !DILocation(line: 408, column: 29, scope: !709, atomGroup: 240, atomRank: 2)
!755 = !DILocation(line: 408, column: 14, scope: !709, atomGroup: 240, atomRank: 1)
!756 = !DILocation(line: 409, column: 11, scope: !709, atomGroup: 241, atomRank: 2)
!757 = !DILocation(line: 401, column: 14, scope: !709, atomGroup: 245, atomRank: 1)
!758 = !DILocation(line: 402, column: 14, scope: !709, atomGroup: 246, atomRank: 1)
!759 = !DILocation(line: 403, column: 11, scope: !709, atomGroup: 247, atomRank: 2)
!760 = !DILocation(line: 404, column: 14, scope: !709, atomGroup: 248, atomRank: 1)
!761 = !DILocation(line: 405, column: 29, scope: !709, atomGroup: 249, atomRank: 2)
!762 = !DILocation(line: 405, column: 14, scope: !709, atomGroup: 249, atomRank: 1)
!763 = !DILocation(line: 406, column: 11, scope: !709, atomGroup: 250, atomRank: 2)
!764 = !DILocation(line: 407, column: 14, scope: !709, atomGroup: 251, atomRank: 1)
!765 = !DILocation(line: 408, column: 29, scope: !709, atomGroup: 252, atomRank: 2)
!766 = !DILocation(line: 408, column: 14, scope: !709, atomGroup: 252, atomRank: 1)
!767 = !DILocation(line: 409, column: 11, scope: !709, atomGroup: 253, atomRank: 2)
!768 = !DILocation(line: 411, column: 10, scope: !667, atomGroup: 44, atomRank: 1)
!769 = !DILocation(line: 412, column: 5, scope: !667)
!770 = !DILocation(line: 412, column: 10, scope: !667, atomGroup: 45, atomRank: 1)
!771 = !DILocation(line: 413, column: 7, scope: !667, atomGroup: 46, atomRank: 2)
!772 = !DILocation(line: 414, column: 10, scope: !667, atomGroup: 47, atomRank: 1)
!773 = !DILocation(line: 415, column: 12, scope: !667)
!774 = !DILocation(line: 415, column: 22, scope: !667, atomGroup: 48, atomRank: 2)
!775 = !DILocation(line: 415, column: 5, scope: !667)
!776 = !DILocation(line: 415, column: 10, scope: !667, atomGroup: 48, atomRank: 1)
!777 = !DILocation(line: 416, column: 7, scope: !667, atomGroup: 49, atomRank: 2)
!778 = !DILocation(line: 417, column: 15, scope: !667)
!779 = !DILocation(line: 417, column: 21, scope: !667)
!780 = !DILocation(line: 417, column: 23, scope: !667)
!781 = !DILocation(line: 417, column: 9, scope: !667)
!782 = !DILocation(line: 417, column: 33, scope: !667)
!783 = !DILocation(line: 417, column: 49, scope: !667, atomGroup: 50, atomRank: 2)
!784 = !DILocation(line: 418, column: 21, scope: !667)
!785 = !DILocation(line: 418, column: 23, scope: !667)
!786 = !DILocation(line: 418, column: 9, scope: !667)
!787 = !DILocation(line: 418, column: 33, scope: !667)
!788 = !DILocation(line: 418, column: 49, scope: !667, atomGroup: 51, atomRank: 2)
!789 = !DILocation(line: 419, column: 15, scope: !790, atomGroup: 52, atomRank: 2)
!790 = distinct !DILexicalBlock(scope: !667, file: !54, line: 419, column: 9)
!791 = !DILocation(line: 419, column: 15, scope: !790, atomGroup: 52, atomRank: 1)
!792 = !DILocation(line: 425, column: 18, scope: !667)
!793 = !DILocation(line: 425, column: 12, scope: !667)
!794 = !DILocation(line: 425, column: 55, scope: !667)
!795 = !DILocation(line: 425, column: 49, scope: !667)
!796 = !DILocation(line: 425, column: 83, scope: !667)
!797 = !DILocation(line: 425, column: 46, scope: !667, atomGroup: 56, atomRank: 2)
!798 = !DILocation(line: 425, column: 10, scope: !667, atomGroup: 56, atomRank: 1)
!799 = !DILocation(line: 426, column: 23, scope: !667)
!800 = !DILocation(line: 426, column: 12, scope: !667)
!801 = !DILocation(line: 426, column: 39, scope: !667)
!802 = !DILocation(line: 426, column: 28, scope: !667)
!803 = !DILocation(line: 426, column: 41, scope: !667)
!804 = !DILocation(line: 426, column: 25, scope: !667, atomGroup: 57, atomRank: 2)
!805 = !DILocation(line: 426, column: 5, scope: !667)
!806 = !DILocation(line: 426, column: 10, scope: !667, atomGroup: 57, atomRank: 1)
!807 = !DILocation(line: 428, column: 15, scope: !667)
!808 = !DILocation(line: 428, column: 21, scope: !667)
!809 = !DILocation(line: 428, column: 23, scope: !667)
!810 = !DILocation(line: 428, column: 9, scope: !667)
!811 = !DILocation(line: 428, column: 33, scope: !667)
!812 = !DILocation(line: 428, column: 49, scope: !667, atomGroup: 59, atomRank: 2)
!813 = !DILocation(line: 429, column: 21, scope: !667)
!814 = !DILocation(line: 430, column: 15, scope: !815, atomGroup: 61, atomRank: 1)
!815 = distinct !DILexicalBlock(scope: !667, file: !54, line: 430, column: 9)
!816 = !DILocation(line: 429, column: 23, scope: !667)
!817 = !DILocation(line: 429, column: 9, scope: !667)
!818 = !DILocation(line: 429, column: 33, scope: !667)
!819 = !DILocation(line: 429, column: 49, scope: !667, atomGroup: 60, atomRank: 2)
!820 = !DILocation(line: 427, column: 7, scope: !667, atomGroup: 58, atomRank: 2)
!821 = !DILocation(line: 436, column: 18, scope: !667)
!822 = !DILocation(line: 436, column: 12, scope: !667)
!823 = !DILocation(line: 436, column: 55, scope: !667)
!824 = !DILocation(line: 436, column: 49, scope: !667)
!825 = !DILocation(line: 436, column: 83, scope: !667)
!826 = !DILocation(line: 436, column: 46, scope: !667, atomGroup: 65, atomRank: 2)
!827 = !DILocation(line: 436, column: 10, scope: !667, atomGroup: 65, atomRank: 1)
!828 = !DILocation(line: 437, column: 23, scope: !667)
!829 = !DILocation(line: 437, column: 12, scope: !667)
!830 = !DILocation(line: 437, column: 39, scope: !667)
!831 = !DILocation(line: 437, column: 28, scope: !667)
!832 = !DILocation(line: 437, column: 41, scope: !667)
!833 = !DILocation(line: 437, column: 25, scope: !667, atomGroup: 66, atomRank: 2)
!834 = !DILocation(line: 437, column: 5, scope: !667)
!835 = !DILocation(line: 437, column: 10, scope: !667, atomGroup: 66, atomRank: 1)
!836 = !DILocation(line: 438, column: 7, scope: !667, atomGroup: 67, atomRank: 2)
!837 = !DILocation(line: 439, column: 19, scope: !667)
!838 = !DILocation(line: 439, column: 5, scope: !667)
!839 = !DILocation(line: 440, column: 1, scope: !667, atomGroup: 68, atomRank: 1)
!840 = distinct !DISubprogram(name: "GfxLens_DrawAll", scope: !54, file: !54, line: 479, type: !841, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !861, keyInstructions: true)
!841 = !DISubroutineType(types: !842)
!842 = !{null, !843, !10, !10}
!843 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !844, size: 64)
!844 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxLensView", file: !38, line: 38, baseType: !845)
!845 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxLensView", file: !38, line: 32, size: 5248, elements: !846)
!846 = !{!847, !851, !852, !856, !857}
!847 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !845, file: !38, line: 33, baseType: !848, size: 512)
!848 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 512, elements: !849)
!849 = !{!850}
!850 = !DISubrange(count: 64)
!851 = !DIDerivedType(tag: DW_TAG_member, name: "mtx40", scope: !845, file: !38, line: 34, baseType: !18, size: 512, offset: 512)
!852 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !845, file: !38, line: 35, baseType: !853, size: 4096, offset: 1024)
!853 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 4096, elements: !854)
!854 = !{!855}
!855 = !DISubrange(count: 512)
!856 = !DIDerivedType(tag: DW_TAG_member, name: "unk280", scope: !845, file: !38, line: 36, baseType: !10, size: 32, offset: 5120)
!857 = !DIDerivedType(tag: DW_TAG_member, name: "unk284", scope: !845, file: !38, line: 37, baseType: !858, size: 96, offset: 5152)
!858 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 96, elements: !859)
!859 = !{!860}
!860 = !DISubrange(count: 12)
!861 = !{!862, !863, !864, !865, !868, !875, !876, !880, !881, !882, !883, !884, !885, !886, !887, !889, !890}
!862 = !DILocalVariable(name: "view", arg: 1, scope: !840, file: !54, line: 479, type: !843)
!863 = !DILocalVariable(name: "split", arg: 2, scope: !840, file: !54, line: 479, type: !10)
!864 = !DILocalVariable(name: "side", arg: 3, scope: !840, file: !54, line: 479, type: !10)
!865 = !DILocalVariable(name: "rot", scope: !840, file: !54, line: 480, type: !866)
!866 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxFMtx", file: !54, line: 49, baseType: !867, align: 128)
!867 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 512, elements: !24)
!868 = !DILocalVariable(name: "offs", scope: !840, file: !54, line: 481, type: !869)
!869 = !DICompositeType(tag: DW_TAG_array_type, baseType: !870, size: 896, align: 128, elements: !873)
!870 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxFVec", file: !54, line: 47, baseType: !871, align: 128)
!871 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 128, elements: !872)
!872 = !{!25}
!873 = !{!874}
!874 = !DISubrange(count: 7)
!875 = !DILocalVariable(name: "pos", scope: !840, file: !54, line: 485, type: !869)
!876 = !DILocalVariable(name: "scr", scope: !840, file: !54, line: 486, type: !877)
!877 = !DICompositeType(tag: DW_TAG_array_type, baseType: !878, size: 896, align: 128, elements: !873)
!878 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxIVec", file: !54, line: 48, baseType: !879, align: 128)
!879 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !872)
!880 = !DILocalVariable(name: "tmp", scope: !840, file: !54, line: 487, type: !870)
!881 = !DILocalVariable(name: "w2s", scope: !840, file: !54, line: 488, type: !866)
!882 = !DILocalVariable(name: "i", scope: !840, file: !54, line: 489, type: !10)
!883 = !DILocalVariable(name: "j", scope: !840, file: !54, line: 490, type: !10)
!884 = !DILocalVariable(name: "f", scope: !840, file: !54, line: 491, type: !356)
!885 = !DILocalVariable(name: "t", scope: !840, file: !54, line: 492, type: !14)
!886 = !DILocalVariable(name: "half", scope: !840, file: !54, line: 493, type: !14)
!887 = !DILocalVariable(name: "v", scope: !840, file: !54, line: 494, type: !888)
!888 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !870, size: 32)
!889 = !DILocalVariable(name: "o", scope: !840, file: !54, line: 495, type: !10)
!890 = !DILocalVariable(name: "w", scope: !840, file: !54, line: 496, type: !35)
!891 = distinct !DIAssignID()
!892 = !DILocation(line: 0, scope: !840)
!893 = distinct !DIAssignID()
!894 = distinct !DIAssignID()
!895 = distinct !DIAssignID()
!896 = distinct !DIAssignID()
!897 = distinct !DIAssignID()
!898 = !DILocation(line: 480, column: 5, scope: !840)
!899 = !DILocation(line: 481, column: 5, scope: !840)
!900 = !DILocation(line: 481, column: 13, scope: !840, atomGroup: 1, atomRank: 1)
!901 = distinct !DIAssignID()
!902 = !DILocation(line: 485, column: 5, scope: !840)
!903 = !DILocation(line: 486, column: 5, scope: !840)
!904 = !DILocation(line: 487, column: 5, scope: !840)
!905 = !DILocation(line: 488, column: 5, scope: !840)
!906 = !DILocation(line: 498, column: 5, scope: !840)
!907 = !DILocation(line: 499, column: 56, scope: !840)
!908 = !DILocation(line: 499, column: 5, scope: !840)
!909 = !DILocation(line: 500, column: 5, scope: !840, atomGroup: 263, atomRank: 1)
!910 = !DILocation(line: 501, column: 14, scope: !911, atomGroup: 5, atomRank: 3)
!911 = distinct !DILexicalBlock(scope: !912, file: !54, line: 500, column: 29)
!912 = distinct !DILexicalBlock(scope: !840, file: !54, line: 500, column: 5)
!913 = !DILocation(line: 501, column: 13, scope: !911, atomGroup: 5, atomRank: 2)
!914 = !DILocation(line: 502, column: 16, scope: !915)
!915 = distinct !DILexicalBlock(scope: !911, file: !54, line: 502, column: 13)
!916 = !DILocation(line: 502, column: 21, scope: !915, atomGroup: 6, atomRank: 2)
!917 = !DILocation(line: 502, column: 21, scope: !915, atomGroup: 6, atomRank: 1)
!918 = !DILocation(line: 505, column: 16, scope: !919)
!919 = distinct !DILexicalBlock(scope: !911, file: !54, line: 505, column: 13)
!920 = !DILocation(line: 505, column: 21, scope: !919, atomGroup: 8, atomRank: 2)
!921 = !DILocation(line: 505, column: 21, scope: !919, atomGroup: 8, atomRank: 1)
!922 = !DILocation(line: 506, column: 20, scope: !923, atomGroup: 9, atomRank: 2)
!923 = distinct !DILexicalBlock(scope: !919, file: !54, line: 505, column: 27)
!924 = !DILocation(line: 506, column: 20, scope: !923, atomGroup: 9, atomRank: 1)
!925 = !DILocation(line: 507, column: 9, scope: !923)
!926 = !DILocation(line: 508, column: 21, scope: !911)
!927 = !DILocation(line: 508, column: 49, scope: !911)
!928 = !DILocation(line: 509, column: 24, scope: !911, atomGroup: 11, atomRank: 2)
!929 = !DILocation(line: 508, column: 13, scope: !911)
!930 = !DILocation(line: 508, column: 36, scope: !911)
!931 = !DILocation(line: 508, column: 28, scope: !911)
!932 = !DILocation(line: 508, column: 26, scope: !911)
!933 = !DILocation(line: 508, column: 44, scope: !911, atomGroup: 10, atomRank: 2)
!934 = !DILocation(line: 0, scope: !935)
!935 = distinct !DILexicalBlock(scope: !936, file: !54, line: 511, column: 17)
!936 = distinct !DILexicalBlock(scope: !937, file: !54, line: 510, column: 76)
!937 = distinct !DILexicalBlock(scope: !911, file: !54, line: 510, column: 9)
!938 = !DILocation(line: 516, column: 13, scope: !936)
!939 = !DILocation(line: 517, column: 13, scope: !936)
!940 = !DILocation(line: 518, column: 67, scope: !936, atomGroup: 19, atomRank: 1)
!941 = !DILocation(line: 518, column: 67, scope: !936, atomGroup: 399, atomRank: 1)
!942 = !DILocation(line: 518, column: 67, scope: !936, atomGroup: 406, atomRank: 1)
!943 = !DILocation(line: 518, column: 67, scope: !936, atomGroup: 413, atomRank: 1)
!944 = !DILocation(line: 518, column: 67, scope: !936, atomGroup: 420, atomRank: 1)
!945 = !DILocation(line: 518, column: 67, scope: !936, atomGroup: 427, atomRank: 1)
!946 = !DILocation(line: 518, column: 67, scope: !936, atomGroup: 434, atomRank: 1)
!947 = !DILocation(line: 522, column: 13, scope: !948)
!948 = distinct !DILexicalBlock(scope: !949, file: !54, line: 521, column: 33)
!949 = distinct !DILexicalBlock(scope: !911, file: !54, line: 521, column: 9)
!950 = !DILocation(line: 523, column: 80, scope: !948)
!951 = !DILocation(line: 523, column: 13, scope: !948)
!952 = !DILocation(line: 524, column: 13, scope: !948)
!953 = !DILocalVariable(name: "scr", arg: 1, scope: !954, file: !54, line: 443, type: !957)
!954 = distinct !DISubprogram(name: "GfxLens_IsOnScreen", scope: !54, file: !54, line: 443, type: !955, scopeLine: 443, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !958, keyInstructions: true)
!955 = !DISubroutineType(types: !956)
!956 = !{!10, !957}
!957 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !878, size: 64)
!958 = !{!953, !959}
!959 = !DILocalVariable(name: "flags", scope: !954, file: !54, line: 444, type: !10)
!960 = !DILocation(line: 0, scope: !954, inlinedAt: !961)
!961 = distinct !DILocation(line: 526, column: 13, scope: !962)
!962 = distinct !DILexicalBlock(scope: !911, file: !54, line: 526, column: 13)
!963 = !DILocation(line: 446, column: 9, scope: !964, inlinedAt: !961)
!964 = distinct !DILexicalBlock(scope: !954, file: !54, line: 446, column: 9)
!965 = !DILocation(line: 446, column: 19, scope: !964, inlinedAt: !961, atomGroup: 1, atomRank: 2)
!966 = !DILocation(line: 446, column: 19, scope: !964, inlinedAt: !961, atomGroup: 1, atomRank: 1)
!967 = !DILocation(line: 449, column: 14, scope: !954, inlinedAt: !961)
!968 = !DILocation(line: 449, column: 34, scope: !954, inlinedAt: !961, atomGroup: 4, atomRank: 1)
!969 = !DILocation(line: 449, column: 61, scope: !954, inlinedAt: !961)
!970 = !DILocation(line: 449, column: 81, scope: !954, inlinedAt: !961, atomGroup: 5, atomRank: 1)
!971 = !DILocation(line: 449, column: 58, scope: !954, inlinedAt: !961, atomGroup: 3, atomRank: 2)
!972 = !DILocation(line: 450, column: 19, scope: !973, inlinedAt: !961, atomGroup: 6, atomRank: 2)
!973 = distinct !DILexicalBlock(scope: !954, file: !54, line: 450, column: 9)
!974 = !DILocation(line: 450, column: 29, scope: !973, inlinedAt: !961, atomGroup: 6, atomRank: 1)
!975 = !DILocation(line: 453, column: 19, scope: !976, inlinedAt: !961, atomGroup: 9, atomRank: 2)
!976 = distinct !DILexicalBlock(scope: !954, file: !54, line: 453, column: 9)
!977 = !DILocation(line: 453, column: 19, scope: !976, inlinedAt: !961, atomGroup: 9, atomRank: 1)
!978 = !DILocation(line: 456, column: 9, scope: !979, inlinedAt: !961)
!979 = distinct !DILexicalBlock(scope: !954, file: !54, line: 456, column: 9)
!980 = !DILocation(line: 456, column: 29, scope: !979, inlinedAt: !961, atomGroup: 11, atomRank: 1)
!981 = !DILocation(line: 459, column: 9, scope: !982, inlinedAt: !961)
!982 = distinct !DILexicalBlock(scope: !954, file: !54, line: 459, column: 9)
!983 = !DILocation(line: 459, column: 29, scope: !982, inlinedAt: !961, atomGroup: 14, atomRank: 1)
!984 = !DILocation(line: 462, column: 19, scope: !985, inlinedAt: !961, atomGroup: 17, atomRank: 2)
!985 = distinct !DILexicalBlock(scope: !954, file: !54, line: 462, column: 9)
!986 = !DILocation(line: 462, column: 29, scope: !985, inlinedAt: !961, atomGroup: 17, atomRank: 1)
!987 = !DILocation(line: 465, column: 19, scope: !988, inlinedAt: !961, atomGroup: 20, atomRank: 2)
!988 = distinct !DILexicalBlock(scope: !954, file: !54, line: 465, column: 9)
!989 = !DILocation(line: 465, column: 29, scope: !988, inlinedAt: !961, atomGroup: 20, atomRank: 1)
!990 = !DILocation(line: 468, column: 18, scope: !954, inlinedAt: !961, atomGroup: 23, atomRank: 3)
!991 = !DILocation(line: 526, column: 13, scope: !962, atomGroup: 29, atomRank: 1)
!992 = !DILocation(line: 527, column: 75, scope: !993)
!993 = distinct !DILexicalBlock(scope: !962, file: !54, line: 526, column: 38)
!994 = !DILocation(line: 527, column: 84, scope: !993)
!995 = !DILocation(line: 527, column: 13, scope: !993)
!996 = !DILocation(line: 528, column: 9, scope: !993)
!997 = !DILocation(line: 500, column: 25, scope: !912, atomGroup: 30, atomRank: 2)
!998 = !DILocation(line: 500, column: 19, scope: !912, atomGroup: 3, atomRank: 1)
!999 = !DILocation(line: 500, column: 5, scope: !840, atomGroup: 4, atomRank: 1)
!1000 = distinct !{!1000, !1001, !1002}
!1001 = !DILocation(line: 500, column: 5, scope: !840)
!1002 = !DILocation(line: 529, column: 5, scope: !840)
!1003 = !DILocation(line: 530, column: 1, scope: !840)
!1004 = !DILocation(line: 530, column: 1, scope: !840, atomGroup: 32, atomRank: 1)
!1005 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !54, file: !54, line: 25, type: !1006, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1006 = !DISubroutineType(types: !1007)
!1007 = !{null, !1008}
!1008 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!1009 = !DISubprogram(name: "Mtx_Transpose", scope: !54, file: !54, line: 24, type: !1010, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1010 = !DISubroutineType(types: !1011)
!1011 = !{null, !1008, !1008}
!1012 = !DISubprogram(name: "Vec4_Scale", scope: !54, file: !54, line: 19, type: !1013, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1013 = !DISubroutineType(types: !1014)
!1014 = !{null, !471, !471, !14}
!1015 = !DISubprogram(name: "Mtx_MulVec4", scope: !54, file: !54, line: 23, type: !1016, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1016 = !DISubroutineType(types: !1017)
!1017 = !{null, !471, !1008, !471}
!1018 = !DISubprogram(name: "Vec4_Add", scope: !54, file: !54, line: 20, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1019 = !DISubroutineType(types: !1020)
!1020 = !{null, !471, !471, !471}
!1021 = !DISubprogram(name: "Vec4_Div", scope: !54, file: !54, line: 21, type: !1013, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1022 = !DISubprogram(name: "Vec4_ToFixed4", scope: !54, file: !54, line: 22, type: !1023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1023 = !DISubroutineType(types: !1024)
!1024 = !{null, !670, !471}
!1025 = distinct !DISubprogram(name: "GfxLens_PutCapture", scope: !54, file: !54, line: 542, type: !1026, scopeLine: 542, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1028, keyInstructions: true)
!1026 = !DISubroutineType(types: !1027)
!1027 = !{!202, !202, !10, !10}
!1028 = !{!1029, !1030, !1031, !1032, !1033, !1034, !1035, !1036}
!1029 = !DILocalVariable(name: "p", arg: 1, scope: !1025, file: !54, line: 542, type: !202)
!1030 = !DILocalVariable(name: "split", arg: 2, scope: !1025, file: !54, line: 542, type: !10)
!1031 = !DILocalVariable(name: "side", arg: 3, scope: !1025, file: !54, line: 542, type: !10)
!1032 = !DILocalVariable(name: "i", scope: !1025, file: !54, line: 543, type: !10)
!1033 = !DILocalVariable(name: "u", scope: !1025, file: !54, line: 544, type: !10)
!1034 = !DILocalVariable(name: "sh", scope: !1025, file: !54, line: 545, type: !10)
!1035 = !DILocalVariable(name: "x", scope: !1025, file: !54, line: 546, type: !10)
!1036 = !DILocalVariable(name: "col", scope: !1025, file: !54, line: 547, type: !10)
!1037 = !DILocation(line: 0, scope: !1025)
!1038 = !DILocation(line: 549, column: 10, scope: !1025, atomGroup: 1, atomRank: 1)
!1039 = !DILocation(line: 550, column: 5, scope: !1025)
!1040 = !DILocation(line: 550, column: 10, scope: !1025, atomGroup: 2, atomRank: 1)
!1041 = !DILocation(line: 551, column: 7, scope: !1025, atomGroup: 3, atomRank: 2)
!1042 = !DILocation(line: 552, column: 10, scope: !1025, atomGroup: 4, atomRank: 1)
!1043 = !DILocation(line: 553, column: 5, scope: !1025)
!1044 = !DILocation(line: 553, column: 10, scope: !1025, atomGroup: 5, atomRank: 1)
!1045 = !DILocation(line: 554, column: 7, scope: !1025, atomGroup: 6, atomRank: 2)
!1046 = !DILocation(line: 555, column: 10, scope: !1025, atomGroup: 7, atomRank: 1)
!1047 = !DILocation(line: 556, column: 5, scope: !1025)
!1048 = !DILocation(line: 556, column: 10, scope: !1025, atomGroup: 8, atomRank: 1)
!1049 = !DILocation(line: 557, column: 7, scope: !1025, atomGroup: 9, atomRank: 2)
!1050 = !DILocation(line: 558, column: 10, scope: !1025, atomGroup: 10, atomRank: 1)
!1051 = !DILocation(line: 559, column: 5, scope: !1025)
!1052 = !DILocation(line: 559, column: 10, scope: !1025, atomGroup: 11, atomRank: 1)
!1053 = !DILocation(line: 560, column: 7, scope: !1025, atomGroup: 12, atomRank: 2)
!1054 = !DILocation(line: 561, column: 10, scope: !1025, atomGroup: 13, atomRank: 1)
!1055 = !DILocation(line: 562, column: 5, scope: !1025)
!1056 = !DILocation(line: 562, column: 10, scope: !1025, atomGroup: 14, atomRank: 1)
!1057 = !DILocation(line: 563, column: 7, scope: !1025, atomGroup: 15, atomRank: 2)
!1058 = !DILocation(line: 564, column: 10, scope: !1025, atomGroup: 16, atomRank: 1)
!1059 = !DILocation(line: 565, column: 5, scope: !1025)
!1060 = !DILocation(line: 565, column: 10, scope: !1025, atomGroup: 17, atomRank: 1)
!1061 = !DILocation(line: 566, column: 7, scope: !1025, atomGroup: 18, atomRank: 2)
!1062 = !DILocation(line: 567, column: 10, scope: !1025, atomGroup: 19, atomRank: 1)
!1063 = !DILocation(line: 568, column: 5, scope: !1025)
!1064 = !DILocation(line: 568, column: 10, scope: !1025, atomGroup: 20, atomRank: 1)
!1065 = !DILocation(line: 569, column: 7, scope: !1025, atomGroup: 21, atomRank: 2)
!1066 = !DILocation(line: 570, column: 10, scope: !1025, atomGroup: 22, atomRank: 1)
!1067 = !DILocation(line: 571, column: 5, scope: !1025)
!1068 = !DILocation(line: 571, column: 10, scope: !1025, atomGroup: 23, atomRank: 1)
!1069 = !DILocation(line: 572, column: 7, scope: !1025, atomGroup: 24, atomRank: 2)
!1070 = !DILocation(line: 573, column: 10, scope: !1025, atomGroup: 25, atomRank: 1)
!1071 = !DILocation(line: 574, column: 5, scope: !1025)
!1072 = !DILocation(line: 574, column: 10, scope: !1025, atomGroup: 26, atomRank: 1)
!1073 = !DILocation(line: 575, column: 7, scope: !1025, atomGroup: 27, atomRank: 2)
!1074 = !DILocation(line: 576, column: 10, scope: !1025, atomGroup: 28, atomRank: 1)
!1075 = !DILocation(line: 577, column: 5, scope: !1025)
!1076 = !DILocation(line: 577, column: 10, scope: !1025, atomGroup: 29, atomRank: 1)
!1077 = !DILocation(line: 578, column: 7, scope: !1025, atomGroup: 30, atomRank: 2)
!1078 = !DILocation(line: 579, column: 10, scope: !1025, atomGroup: 31, atomRank: 1)
!1079 = !DILocation(line: 580, column: 5, scope: !1025)
!1080 = !DILocation(line: 580, column: 10, scope: !1025, atomGroup: 32, atomRank: 1)
!1081 = !DILocation(line: 581, column: 7, scope: !1025, atomGroup: 33, atomRank: 2)
!1082 = !DILocation(line: 582, column: 10, scope: !1025, atomGroup: 34, atomRank: 1)
!1083 = !DILocation(line: 583, column: 5, scope: !1025)
!1084 = !DILocation(line: 583, column: 10, scope: !1025, atomGroup: 35, atomRank: 1)
!1085 = !DILocation(line: 584, column: 7, scope: !1025, atomGroup: 36, atomRank: 2)
!1086 = !DILocation(line: 585, column: 10, scope: !1025, atomGroup: 37, atomRank: 1)
!1087 = !DILocation(line: 586, column: 5, scope: !1025)
!1088 = !DILocation(line: 586, column: 10, scope: !1025, atomGroup: 38, atomRank: 1)
!1089 = !DILocation(line: 587, column: 7, scope: !1025, atomGroup: 39, atomRank: 2)
!1090 = !DILocation(line: 588, column: 10, scope: !1025, atomGroup: 40, atomRank: 1)
!1091 = !DILocation(line: 589, column: 5, scope: !1025)
!1092 = !DILocation(line: 589, column: 10, scope: !1025, atomGroup: 41, atomRank: 1)
!1093 = !DILocation(line: 590, column: 7, scope: !1025, atomGroup: 42, atomRank: 2)
!1094 = !DILocation(line: 591, column: 10, scope: !1025, atomGroup: 43, atomRank: 1)
!1095 = !DILocation(line: 592, column: 5, scope: !1025)
!1096 = !DILocation(line: 592, column: 10, scope: !1025, atomGroup: 44, atomRank: 1)
!1097 = !DILocation(line: 593, column: 7, scope: !1025, atomGroup: 45, atomRank: 2)
!1098 = !DILocation(line: 594, column: 10, scope: !1025, atomGroup: 46, atomRank: 1)
!1099 = !DILocation(line: 595, column: 5, scope: !1025)
!1100 = !DILocation(line: 595, column: 10, scope: !1025, atomGroup: 47, atomRank: 1)
!1101 = !DILocation(line: 596, column: 7, scope: !1025, atomGroup: 48, atomRank: 2)
!1102 = !DILocation(line: 597, column: 19, scope: !1025)
!1103 = !DILocation(line: 597, column: 25, scope: !1025)
!1104 = !DILocation(line: 597, column: 12, scope: !1025)
!1105 = !DILocation(line: 597, column: 12, scope: !1025, atomGroup: 49, atomRank: 2)
!1106 = !DILocation(line: 597, column: 10, scope: !1025, atomGroup: 49, atomRank: 1)
!1107 = !DILocation(line: 598, column: 5, scope: !1025)
!1108 = !DILocation(line: 598, column: 10, scope: !1025, atomGroup: 50, atomRank: 1)
!1109 = !DILocation(line: 599, column: 7, scope: !1025, atomGroup: 51, atomRank: 2)
!1110 = !DILocation(line: 600, column: 10, scope: !1025, atomGroup: 52, atomRank: 1)
!1111 = !DILocation(line: 601, column: 5, scope: !1025)
!1112 = !DILocation(line: 601, column: 10, scope: !1025, atomGroup: 53, atomRank: 1)
!1113 = !DILocation(line: 602, column: 7, scope: !1025, atomGroup: 54, atomRank: 2)
!1114 = !DILocation(line: 603, column: 10, scope: !1025, atomGroup: 55, atomRank: 1)
!1115 = !DILocation(line: 604, column: 5, scope: !1025)
!1116 = !DILocation(line: 604, column: 10, scope: !1025, atomGroup: 56, atomRank: 1)
!1117 = !DILocation(line: 605, column: 7, scope: !1025, atomGroup: 57, atomRank: 2)
!1118 = !DILocation(line: 606, column: 10, scope: !1025, atomGroup: 58, atomRank: 1)
!1119 = !DILocation(line: 607, column: 5, scope: !1025)
!1120 = !DILocation(line: 607, column: 10, scope: !1025, atomGroup: 59, atomRank: 1)
!1121 = !DILocation(line: 608, column: 7, scope: !1025, atomGroup: 60, atomRank: 2)
!1122 = !DILocation(line: 609, column: 10, scope: !1025, atomGroup: 61, atomRank: 1)
!1123 = !DILocation(line: 610, column: 5, scope: !1025)
!1124 = !DILocation(line: 610, column: 10, scope: !1025, atomGroup: 62, atomRank: 1)
!1125 = !DILocation(line: 611, column: 7, scope: !1025, atomGroup: 63, atomRank: 2)
!1126 = !DILocation(line: 614, column: 15, scope: !1127, atomGroup: 66, atomRank: 2)
!1127 = distinct !DILexicalBlock(scope: !1025, file: !54, line: 614, column: 9)
!1128 = !DILocation(line: 614, column: 15, scope: !1127, atomGroup: 66, atomRank: 1)
!1129 = !DILocation(line: 619, column: 10, scope: !1025, atomGroup: 70, atomRank: 1)
!1130 = !DILocation(line: 620, column: 5, scope: !1025)
!1131 = !DILocation(line: 620, column: 10, scope: !1025, atomGroup: 71, atomRank: 1)
!1132 = !DILocation(line: 621, column: 7, scope: !1025, atomGroup: 72, atomRank: 2)
!1133 = !DILocation(line: 622, column: 5, scope: !1025, atomGroup: 283, atomRank: 1)
!1134 = !DILocation(line: 624, column: 22, scope: !1135, atomGroup: 297, atomRank: 1)
!1135 = distinct !DILexicalBlock(scope: !1136, file: !54, line: 624, column: 17)
!1136 = distinct !DILexicalBlock(scope: !1137, file: !54, line: 623, column: 21)
!1137 = distinct !DILexicalBlock(scope: !1138, file: !54, line: 623, column: 13)
!1138 = distinct !DILexicalBlock(scope: !1139, file: !54, line: 622, column: 30)
!1139 = distinct !DILexicalBlock(scope: !1025, file: !54, line: 622, column: 5)
!1140 = !DILocation(line: 0, scope: !1135)
!1141 = !DILocation(line: 633, column: 18, scope: !1136, atomGroup: 302, atomRank: 1)
!1142 = !DILocation(line: 634, column: 13, scope: !1136)
!1143 = !DILocation(line: 634, column: 18, scope: !1136, atomGroup: 303, atomRank: 1)
!1144 = !DILocation(line: 0, scope: !1137)
!1145 = !DILocation(line: 637, column: 19, scope: !1146, atomGroup: 440, atomRank: 2)
!1146 = distinct !DILexicalBlock(scope: !1137, file: !54, line: 636, column: 16)
!1147 = !DILocation(line: 638, column: 19, scope: !1148, atomGroup: 441, atomRank: 1)
!1148 = distinct !DILexicalBlock(scope: !1146, file: !54, line: 638, column: 17)
!1149 = !DILocation(line: 645, column: 26, scope: !1150, atomGroup: 94, atomRank: 3)
!1150 = distinct !DILexicalBlock(scope: !1148, file: !54, line: 644, column: 20)
!1151 = !DILocation(line: 645, column: 24, scope: !1150, atomGroup: 94, atomRank: 2)
!1152 = !DILocation(line: 645, column: 22, scope: !1150, atomGroup: 94, atomRank: 1)
!1153 = !DILocation(line: 646, column: 36, scope: !1150)
!1154 = !DILocation(line: 646, column: 17, scope: !1150)
!1155 = !DILocation(line: 646, column: 22, scope: !1150, atomGroup: 95, atomRank: 1)
!1156 = !DILocation(line: 647, column: 19, scope: !1150, atomGroup: 96, atomRank: 2)
!1157 = !DILocation(line: 648, column: 34, scope: !1150)
!1158 = !DILocation(line: 648, column: 41, scope: !1150, atomGroup: 97, atomRank: 3)
!1159 = !DILocation(line: 648, column: 24, scope: !1150, atomGroup: 97, atomRank: 2)
!1160 = !DILocation(line: 648, column: 22, scope: !1150, atomGroup: 97, atomRank: 1)
!1161 = !DILocation(line: 649, column: 17, scope: !1150)
!1162 = !DILocation(line: 649, column: 22, scope: !1150, atomGroup: 98, atomRank: 1)
!1163 = !DILocation(line: 622, column: 26, scope: !1139, atomGroup: 100, atomRank: 2)
!1164 = !DILocation(line: 637, column: 23, scope: !1146)
!1165 = !DILocation(line: 637, column: 19, scope: !1146, atomGroup: 87, atomRank: 2)
!1166 = !DILocation(line: 638, column: 19, scope: !1148, atomGroup: 88, atomRank: 2)
!1167 = !DILocation(line: 638, column: 19, scope: !1148, atomGroup: 88, atomRank: 1)
!1168 = !DILocation(line: 639, column: 26, scope: !1169, atomGroup: 89, atomRank: 3)
!1169 = distinct !DILexicalBlock(scope: !1148, file: !54, line: 638, column: 26)
!1170 = !DILocation(line: 639, column: 24, scope: !1169, atomGroup: 89, atomRank: 2)
!1171 = !DILocation(line: 639, column: 22, scope: !1169, atomGroup: 89, atomRank: 1)
!1172 = !DILocation(line: 640, column: 17, scope: !1169)
!1173 = !DILocation(line: 640, column: 22, scope: !1169, atomGroup: 90, atomRank: 1)
!1174 = !DILocation(line: 641, column: 19, scope: !1169, atomGroup: 91, atomRank: 2)
!1175 = !DILocation(line: 642, column: 34, scope: !1169)
!1176 = !DILocation(line: 642, column: 41, scope: !1169, atomGroup: 92, atomRank: 3)
!1177 = !DILocation(line: 642, column: 24, scope: !1169, atomGroup: 92, atomRank: 2)
!1178 = !DILocation(line: 642, column: 22, scope: !1169, atomGroup: 92, atomRank: 1)
!1179 = !DILocation(line: 643, column: 17, scope: !1169)
!1180 = !DILocation(line: 643, column: 22, scope: !1169, atomGroup: 93, atomRank: 1)
!1181 = !DILocation(line: 654, column: 10, scope: !1025, atomGroup: 102, atomRank: 1)
!1182 = !DILocation(line: 655, column: 5, scope: !1025)
!1183 = !DILocation(line: 655, column: 10, scope: !1025, atomGroup: 103, atomRank: 1)
!1184 = !DILocation(line: 656, column: 7, scope: !1025, atomGroup: 104, atomRank: 2)
!1185 = !DILocation(line: 657, column: 19, scope: !1025)
!1186 = !DILocation(line: 657, column: 25, scope: !1025)
!1187 = !DILocation(line: 657, column: 12, scope: !1025)
!1188 = !DILocation(line: 657, column: 12, scope: !1025, atomGroup: 105, atomRank: 3)
!1189 = !DILocation(line: 657, column: 10, scope: !1025, atomGroup: 105, atomRank: 1)
!1190 = !DILocation(line: 658, column: 5, scope: !1025)
!1191 = !DILocation(line: 658, column: 10, scope: !1025, atomGroup: 106, atomRank: 1)
!1192 = !DILocation(line: 659, column: 7, scope: !1025, atomGroup: 107, atomRank: 2)
!1193 = !DILocation(line: 660, column: 10, scope: !1025, atomGroup: 108, atomRank: 1)
!1194 = !DILocation(line: 661, column: 5, scope: !1025)
!1195 = !DILocation(line: 661, column: 10, scope: !1025, atomGroup: 109, atomRank: 1)
!1196 = !DILocation(line: 662, column: 7, scope: !1025, atomGroup: 110, atomRank: 2)
!1197 = !DILocation(line: 0, scope: !1198)
!1198 = distinct !DILexicalBlock(scope: !1025, file: !54, line: 663, column: 9)
!1199 = !DILocation(line: 663, column: 15, scope: !1198, atomGroup: 111, atomRank: 1)
!1200 = !DILocation(line: 678, column: 10, scope: !1025, atomGroup: 122, atomRank: 1)
!1201 = !DILocation(line: 679, column: 5, scope: !1025)
!1202 = !DILocation(line: 679, column: 10, scope: !1025, atomGroup: 123, atomRank: 1)
!1203 = !DILocation(line: 680, column: 7, scope: !1025, atomGroup: 124, atomRank: 2)
!1204 = !DILocation(line: 681, column: 10, scope: !1025, atomGroup: 125, atomRank: 1)
!1205 = !DILocation(line: 682, column: 5, scope: !1025)
!1206 = !DILocation(line: 682, column: 10, scope: !1025, atomGroup: 126, atomRank: 1)
!1207 = !DILocation(line: 683, column: 7, scope: !1025, atomGroup: 127, atomRank: 2)
!1208 = !DILocation(line: 684, column: 10, scope: !1025, atomGroup: 128, atomRank: 1)
!1209 = !DILocation(line: 685, column: 5, scope: !1025)
!1210 = !DILocation(line: 685, column: 10, scope: !1025, atomGroup: 129, atomRank: 1)
!1211 = !DILocation(line: 686, column: 7, scope: !1025, atomGroup: 130, atomRank: 2)
!1212 = !DILocation(line: 687, column: 5, scope: !1025, atomGroup: 132, atomRank: 1)
!1213 = distinct !DISubprogram(name: "GfxLens_Draw", scope: !54, file: !54, line: 692, type: !558, scopeLine: 692, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1214, keyInstructions: true)
!1214 = !{!1215, !1216, !1217, !1218, !1219, !1233, !1234, !1235}
!1215 = !DILocalVariable(name: "split", arg: 1, scope: !1213, file: !54, line: 692, type: !10)
!1216 = !DILocalVariable(name: "side", arg: 2, scope: !1213, file: !54, line: 692, type: !10)
!1217 = !DILocalVariable(name: "p", scope: !1213, file: !54, line: 693, type: !85)
!1218 = !DILocalVariable(name: "i", scope: !1213, file: !54, line: 694, type: !10)
!1219 = !DILocalVariable(name: "ent", scope: !1213, file: !54, line: 695, type: !1220)
!1220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1221, size: 32)
!1221 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxTexEntry", file: !38, line: 23, baseType: !1222)
!1222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxTexEntry", file: !38, line: 19, size: 512, elements: !1223)
!1223 = !{!1224, !1228, !1229}
!1224 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !1222, file: !38, line: 20, baseType: !1225, size: 384)
!1225 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 384, elements: !1226)
!1226 = !{!1227}
!1227 = !DISubrange(count: 48)
!1228 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !1222, file: !38, line: 21, baseType: !3, size: 64, offset: 384)
!1229 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !1222, file: !38, line: 22, baseType: !1230, size: 64, offset: 448)
!1230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 64, elements: !1231)
!1231 = !{!1232}
!1232 = !DISubrange(count: 8)
!1233 = !DILocalVariable(name: "tw", scope: !1213, file: !54, line: 696, type: !10)
!1234 = !DILocalVariable(name: "th", scope: !1213, file: !54, line: 697, type: !10)
!1235 = !DILocalVariable(name: "f", scope: !1213, file: !54, line: 698, type: !356)
!1236 = !DILocation(line: 0, scope: !1213)
!1237 = !DILocation(line: 702, column: 18, scope: !1238)
!1238 = distinct !DILexicalBlock(scope: !1239, file: !54, line: 702, column: 13)
!1239 = distinct !DILexicalBlock(scope: !1240, file: !54, line: 701, column: 29)
!1240 = distinct !DILexicalBlock(scope: !1213, file: !54, line: 701, column: 5)
!1241 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 5, atomRank: 2)
!1242 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 340, atomRank: 2)
!1243 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 5, atomRank: 1)
!1244 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 341, atomRank: 2)
!1245 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 342, atomRank: 2)
!1246 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 343, atomRank: 2)
!1247 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 344, atomRank: 2)
!1248 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 345, atomRank: 2)
!1249 = !DILocation(line: 702, column: 23, scope: !1238, atomGroup: 346, atomRank: 2)
!1250 = !DILocation(line: 709, column: 35, scope: !1213)
!1251 = !DILocation(line: 709, column: 26, scope: !1213)
!1252 = !DILocation(line: 709, column: 5, scope: !1213)
!1253 = !DILocation(line: 710, column: 5, scope: !1213)
!1254 = !DILocation(line: 711, column: 20, scope: !1213)
!1255 = !DILocation(line: 711, column: 25, scope: !1213)
!1256 = !DILocation(line: 711, column: 25, scope: !1213, atomGroup: 11, atomRank: 2)
!1257 = !DILocation(line: 712, column: 5, scope: !1213)
!1258 = !DILocation(line: 713, column: 9, scope: !1213, atomGroup: 12, atomRank: 3)
!1259 = !DILocation(line: 714, column: 9, scope: !1213, atomGroup: 13, atomRank: 3)
!1260 = !DILocation(line: 714, column: 9, scope: !1213, atomGroup: 13, atomRank: 2)
!1261 = !DILocation(line: 715, column: 10, scope: !1213, atomGroup: 14, atomRank: 1)
!1262 = !DILocation(line: 716, column: 5, scope: !1213)
!1263 = !DILocation(line: 716, column: 10, scope: !1213, atomGroup: 15, atomRank: 1)
!1264 = !DILocation(line: 717, column: 7, scope: !1213, atomGroup: 16, atomRank: 2)
!1265 = !DILocation(line: 718, column: 10, scope: !1213, atomGroup: 17, atomRank: 1)
!1266 = !DILocation(line: 719, column: 5, scope: !1213)
!1267 = !DILocation(line: 719, column: 10, scope: !1213, atomGroup: 18, atomRank: 1)
!1268 = !DILocation(line: 720, column: 7, scope: !1213, atomGroup: 19, atomRank: 2)
!1269 = !DILocation(line: 721, column: 10, scope: !1213, atomGroup: 20, atomRank: 1)
!1270 = !DILocation(line: 722, column: 5, scope: !1213)
!1271 = !DILocation(line: 722, column: 10, scope: !1213, atomGroup: 21, atomRank: 1)
!1272 = !DILocation(line: 723, column: 7, scope: !1213, atomGroup: 22, atomRank: 2)
!1273 = !DILocation(line: 724, column: 10, scope: !1213, atomGroup: 23, atomRank: 1)
!1274 = !DILocation(line: 725, column: 5, scope: !1213)
!1275 = !DILocation(line: 725, column: 10, scope: !1213, atomGroup: 24, atomRank: 1)
!1276 = !DILocation(line: 726, column: 7, scope: !1213, atomGroup: 25, atomRank: 2)
!1277 = !DILocation(line: 727, column: 10, scope: !1213, atomGroup: 26, atomRank: 1)
!1278 = !DILocation(line: 728, column: 5, scope: !1213)
!1279 = !DILocation(line: 728, column: 10, scope: !1213, atomGroup: 27, atomRank: 1)
!1280 = !DILocation(line: 729, column: 7, scope: !1213, atomGroup: 28, atomRank: 2)
!1281 = !DILocation(line: 730, column: 10, scope: !1213, atomGroup: 29, atomRank: 1)
!1282 = !DILocation(line: 731, column: 5, scope: !1213)
!1283 = !DILocation(line: 731, column: 10, scope: !1213, atomGroup: 30, atomRank: 1)
!1284 = !DILocation(line: 732, column: 7, scope: !1213, atomGroup: 31, atomRank: 2)
!1285 = !DILocation(line: 733, column: 10, scope: !1213, atomGroup: 32, atomRank: 1)
!1286 = !DILocation(line: 734, column: 5, scope: !1213)
!1287 = !DILocation(line: 734, column: 10, scope: !1213, atomGroup: 33, atomRank: 1)
!1288 = !DILocation(line: 735, column: 7, scope: !1213, atomGroup: 34, atomRank: 2)
!1289 = !DILocation(line: 736, column: 10, scope: !1213, atomGroup: 35, atomRank: 1)
!1290 = !DILocation(line: 737, column: 5, scope: !1213)
!1291 = !DILocation(line: 737, column: 10, scope: !1213, atomGroup: 36, atomRank: 1)
!1292 = !DILocation(line: 738, column: 7, scope: !1213, atomGroup: 37, atomRank: 2)
!1293 = !DILocation(line: 739, column: 10, scope: !1213, atomGroup: 38, atomRank: 1)
!1294 = !DILocation(line: 740, column: 5, scope: !1213)
!1295 = !DILocation(line: 740, column: 10, scope: !1213, atomGroup: 39, atomRank: 1)
!1296 = !DILocation(line: 741, column: 7, scope: !1213, atomGroup: 40, atomRank: 2)
!1297 = !DILocation(line: 742, column: 10, scope: !1213, atomGroup: 41, atomRank: 2)
!1298 = !DILocation(line: 743, column: 10, scope: !1213, atomGroup: 42, atomRank: 2)
!1299 = !DILocation(line: 744, column: 13, scope: !1213)
!1300 = !DILocation(line: 744, column: 21, scope: !1213)
!1301 = !DILocation(line: 744, column: 31, scope: !1213)
!1302 = !DILocation(line: 744, column: 39, scope: !1213)
!1303 = !DILocation(line: 744, column: 46, scope: !1213, atomGroup: 43, atomRank: 2)
!1304 = !DILocation(line: 744, column: 10, scope: !1213, atomGroup: 43, atomRank: 1)
!1305 = !DILocation(line: 745, column: 5, scope: !1213)
!1306 = !DILocation(line: 745, column: 10, scope: !1213, atomGroup: 44, atomRank: 1)
!1307 = !DILocation(line: 746, column: 7, scope: !1213, atomGroup: 45, atomRank: 2)
!1308 = !DILocation(line: 747, column: 17, scope: !1213)
!1309 = !DILocation(line: 747, column: 22, scope: !1213, atomGroup: 46, atomRank: 2)
!1310 = !DILocation(line: 747, column: 10, scope: !1213, atomGroup: 46, atomRank: 1)
!1311 = !DILocation(line: 748, column: 5, scope: !1213)
!1312 = !DILocation(line: 748, column: 10, scope: !1213, atomGroup: 47, atomRank: 1)
!1313 = !DILocation(line: 749, column: 7, scope: !1213, atomGroup: 48, atomRank: 2)
!1314 = !DILocation(line: 750, column: 19, scope: !1213)
!1315 = !DILocation(line: 750, column: 5, scope: !1213)
!1316 = !DILocation(line: 751, column: 21, scope: !1213)
!1317 = !DILocation(line: 751, column: 30, scope: !1213)
!1318 = !DILocation(line: 751, column: 5, scope: !1213)
!1319 = !DILocation(line: 752, column: 1, scope: !1213)
!1320 = !DILocation(line: 752, column: 1, scope: !1213, atomGroup: 49, atomRank: 1)
!1321 = !DISubprogram(name: "TexFile_UploadPacked", scope: !54, file: !54, line: 27, type: !1322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1322 = !DISubroutineType(types: !1323)
!1323 = !{null, !1324, !10, !10}
!1324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1325, size: 64)
!1325 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxTexFile", file: !38, line: 29, baseType: !1326)
!1326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxTexFile", file: !38, line: 26, size: 160, elements: !1327)
!1327 = !{!1328, !1332}
!1328 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !1326, file: !38, line: 27, baseType: !1329, size: 128)
!1329 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !1330)
!1330 = !{!1331}
!1331 = !DISubrange(count: 16)
!1332 = !DIDerivedType(tag: DW_TAG_member, name: "entries", scope: !1326, file: !38, line: 28, baseType: !1220, size: 32, offset: 128)
!1333 = !DISubprogram(name: "Dma_AddTexFlush", scope: !199, file: !199, line: 146, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1334 = !DISubprogram(name: "Tex_Log2Size", scope: !54, file: !54, line: 28, type: !1335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1335 = !DISubroutineType(types: !1336)
!1336 = !{!10, !10}
!1337 = distinct !DISubprogram(name: "GfxLens_DrawFull", scope: !54, file: !54, line: 755, type: !213, scopeLine: 755, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1338 = !DILocation(line: 756, column: 5, scope: !1337)
!1339 = !DILocation(line: 757, column: 1, scope: !1337, atomGroup: 1, atomRank: 1)
!1340 = distinct !DISubprogram(name: "GfxAlphaKey_BuildClut", scope: !54, file: !54, line: 761, type: !1341, scopeLine: 761, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1344, keyInstructions: true)
!1341 = !DISubroutineType(types: !1342)
!1342 = !{null, !1343}
!1343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!1344 = !{!1345, !1346, !1350, !1351}
!1345 = !DILocalVariable(name: "clut", arg: 1, scope: !1340, file: !54, line: 761, type: !1343)
!1346 = !DILocalVariable(name: "rgb", scope: !1340, file: !54, line: 762, type: !1347)
!1347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 264, elements: !1348)
!1348 = !{!1349}
!1349 = !DISubrange(count: 33)
!1350 = !DILocalVariable(name: "i", scope: !1340, file: !54, line: 775, type: !10)
!1351 = !DILocalVariable(name: "n", scope: !1340, file: !54, line: 776, type: !10)
!1352 = !DILocation(line: 0, scope: !1340)
!1353 = !DILocation(line: 778, column: 13, scope: !1340, atomGroup: 2, atomRank: 1)
!1354 = !DILocation(line: 779, column: 5, scope: !1340)
!1355 = !DILocation(line: 779, column: 13, scope: !1340, atomGroup: 3, atomRank: 1)
!1356 = !DILocation(line: 780, column: 5, scope: !1340)
!1357 = !DILocation(line: 780, column: 13, scope: !1340, atomGroup: 4, atomRank: 1)
!1358 = !DILocation(line: 781, column: 5, scope: !1340)
!1359 = !DILocation(line: 781, column: 13, scope: !1340, atomGroup: 5, atomRank: 1)
!1360 = !DILocation(line: 782, column: 5, scope: !1340, atomGroup: 348, atomRank: 1)
!1361 = !DILocation(line: 783, column: 17, scope: !1362)
!1362 = distinct !DILexicalBlock(scope: !1363, file: !54, line: 782, column: 31)
!1363 = distinct !DILexicalBlock(scope: !1340, file: !54, line: 782, column: 5)
!1364 = !DILocation(line: 783, column: 36, scope: !1362)
!1365 = !DILocation(line: 783, column: 25, scope: !1362)
!1366 = !DILocation(line: 783, column: 56, scope: !1362)
!1367 = !DILocation(line: 783, column: 42, scope: !1362)
!1368 = !DILocation(line: 783, column: 63, scope: !1362, atomGroup: 9, atomRank: 2)
!1369 = !DILocation(line: 784, column: 15, scope: !1370, atomGroup: 10, atomRank: 2)
!1370 = distinct !DILexicalBlock(scope: !1362, file: !54, line: 784, column: 13)
!1371 = !DILocation(line: 784, column: 23, scope: !1370, atomGroup: 10, atomRank: 1)
!1372 = !DILocation(line: 785, column: 42, scope: !1373)
!1373 = distinct !DILexicalBlock(scope: !1370, file: !54, line: 784, column: 37)
!1374 = !DILocation(line: 785, column: 27, scope: !1373)
!1375 = !DILocation(line: 785, column: 27, scope: !1373, atomGroup: 12, atomRank: 2)
!1376 = !DILocation(line: 785, column: 13, scope: !1373)
!1377 = !DILocation(line: 785, column: 25, scope: !1373, atomGroup: 12, atomRank: 1)
!1378 = !DILocation(line: 786, column: 27, scope: !1373)
!1379 = !DILocation(line: 786, column: 27, scope: !1373, atomGroup: 13, atomRank: 2)
!1380 = !DILocation(line: 786, column: 13, scope: !1373)
!1381 = !DILocation(line: 786, column: 25, scope: !1373, atomGroup: 13, atomRank: 1)
!1382 = !DILocation(line: 787, column: 27, scope: !1373)
!1383 = !DILocation(line: 787, column: 27, scope: !1373, atomGroup: 14, atomRank: 2)
!1384 = !DILocation(line: 789, column: 9, scope: !1373)
!1385 = !DILocation(line: 790, column: 13, scope: !1386)
!1386 = distinct !DILexicalBlock(scope: !1370, file: !54, line: 789, column: 16)
!1387 = !DILocation(line: 790, column: 25, scope: !1386, atomGroup: 16, atomRank: 1)
!1388 = !DILocation(line: 791, column: 13, scope: !1386)
!1389 = !DILocation(line: 791, column: 25, scope: !1386, atomGroup: 17, atomRank: 1)
!1390 = !DILocation(line: 0, scope: !1370)
!1391 = !DILocation(line: 782, column: 27, scope: !1363, atomGroup: 20, atomRank: 2)
!1392 = !DILocation(line: 782, column: 19, scope: !1363, atomGroup: 7, atomRank: 1)
!1393 = !DILocation(line: 782, column: 5, scope: !1340, atomGroup: 8, atomRank: 1)
!1394 = distinct !{!1394, !1395, !1396, !1397}
!1395 = !DILocation(line: 782, column: 5, scope: !1340)
!1396 = !DILocation(line: 795, column: 5, scope: !1340)
!1397 = !{!"llvm.loop.peeled.count", i32 1}
!1398 = !DILocation(line: 790, column: 25, scope: !1386, atomGroup: 351, atomRank: 1)
!1399 = !DILocation(line: 791, column: 25, scope: !1386, atomGroup: 352, atomRank: 1)
!1400 = !DILocation(line: 792, column: 13, scope: !1386)
!1401 = !DILocation(line: 792, column: 25, scope: !1386, atomGroup: 353, atomRank: 1)
!1402 = !DILocation(line: 793, column: 13, scope: !1386)
!1403 = !DILocation(line: 793, column: 25, scope: !1386, atomGroup: 354, atomRank: 1)
!1404 = !DILocation(line: 796, column: 1, scope: !1340, atomGroup: 22, atomRank: 1)
!1405 = distinct !DISubprogram(name: "GfxAlphaKey_Init", scope: !54, file: !54, line: 799, type: !213, scopeLine: 799, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1406 = !DILocation(line: 800, column: 20, scope: !1405, atomGroup: 1, atomRank: 3)
!1407 = !DILocation(line: 800, column: 20, scope: !1405, atomGroup: 1, atomRank: 2)
!1408 = !DILocation(line: 800, column: 18, scope: !1405, atomGroup: 1, atomRank: 1)
!1409 = !DILocation(line: 801, column: 5, scope: !1405)
!1410 = !DILocation(line: 802, column: 24, scope: !1405)
!1411 = !DILocation(line: 802, column: 5, scope: !1405)
!1412 = !DILocation(line: 803, column: 27, scope: !1405)
!1413 = !DILocation(line: 803, column: 41, scope: !1405)
!1414 = !DILocation(line: 0, scope: !1340, inlinedAt: !1415)
!1415 = distinct !DILocation(line: 803, column: 5, scope: !1405)
!1416 = !DILocation(line: 778, column: 13, scope: !1340, inlinedAt: !1415, atomGroup: 2, atomRank: 1)
!1417 = !DILocation(line: 779, column: 5, scope: !1340, inlinedAt: !1415)
!1418 = !DILocation(line: 779, column: 13, scope: !1340, inlinedAt: !1415, atomGroup: 3, atomRank: 1)
!1419 = !DILocation(line: 780, column: 5, scope: !1340, inlinedAt: !1415)
!1420 = !DILocation(line: 780, column: 13, scope: !1340, inlinedAt: !1415, atomGroup: 4, atomRank: 1)
!1421 = !DILocation(line: 781, column: 5, scope: !1340, inlinedAt: !1415)
!1422 = !DILocation(line: 781, column: 13, scope: !1340, inlinedAt: !1415, atomGroup: 5, atomRank: 1)
!1423 = !DILocation(line: 782, column: 5, scope: !1340, inlinedAt: !1415, atomGroup: 348, atomRank: 1)
!1424 = !DILocation(line: 783, column: 17, scope: !1362, inlinedAt: !1415)
!1425 = !DILocation(line: 783, column: 36, scope: !1362, inlinedAt: !1415)
!1426 = !DILocation(line: 783, column: 25, scope: !1362, inlinedAt: !1415)
!1427 = !DILocation(line: 783, column: 56, scope: !1362, inlinedAt: !1415)
!1428 = !DILocation(line: 783, column: 42, scope: !1362, inlinedAt: !1415)
!1429 = !DILocation(line: 783, column: 63, scope: !1362, inlinedAt: !1415, atomGroup: 9, atomRank: 2)
!1430 = !DILocation(line: 784, column: 15, scope: !1370, inlinedAt: !1415, atomGroup: 10, atomRank: 2)
!1431 = !DILocation(line: 784, column: 23, scope: !1370, inlinedAt: !1415, atomGroup: 10, atomRank: 1)
!1432 = !DILocation(line: 785, column: 42, scope: !1373, inlinedAt: !1415)
!1433 = !DILocation(line: 785, column: 27, scope: !1373, inlinedAt: !1415)
!1434 = !DILocation(line: 785, column: 27, scope: !1373, inlinedAt: !1415, atomGroup: 12, atomRank: 2)
!1435 = !DILocation(line: 785, column: 13, scope: !1373, inlinedAt: !1415)
!1436 = !DILocation(line: 785, column: 25, scope: !1373, inlinedAt: !1415, atomGroup: 12, atomRank: 1)
!1437 = !DILocation(line: 786, column: 27, scope: !1373, inlinedAt: !1415)
!1438 = !DILocation(line: 786, column: 27, scope: !1373, inlinedAt: !1415, atomGroup: 13, atomRank: 2)
!1439 = !DILocation(line: 786, column: 13, scope: !1373, inlinedAt: !1415)
!1440 = !DILocation(line: 786, column: 25, scope: !1373, inlinedAt: !1415, atomGroup: 13, atomRank: 1)
!1441 = !DILocation(line: 787, column: 27, scope: !1373, inlinedAt: !1415)
!1442 = !DILocation(line: 787, column: 27, scope: !1373, inlinedAt: !1415, atomGroup: 14, atomRank: 2)
!1443 = !DILocation(line: 789, column: 9, scope: !1373, inlinedAt: !1415)
!1444 = !DILocation(line: 790, column: 13, scope: !1386, inlinedAt: !1415)
!1445 = !DILocation(line: 790, column: 25, scope: !1386, inlinedAt: !1415, atomGroup: 16, atomRank: 1)
!1446 = !DILocation(line: 791, column: 13, scope: !1386, inlinedAt: !1415)
!1447 = !DILocation(line: 791, column: 25, scope: !1386, inlinedAt: !1415, atomGroup: 17, atomRank: 1)
!1448 = !DILocation(line: 0, scope: !1370, inlinedAt: !1415)
!1449 = !DILocation(line: 782, column: 27, scope: !1363, inlinedAt: !1415, atomGroup: 20, atomRank: 2)
!1450 = !DILocation(line: 782, column: 19, scope: !1363, inlinedAt: !1415, atomGroup: 7, atomRank: 1)
!1451 = !DILocation(line: 782, column: 5, scope: !1340, inlinedAt: !1415, atomGroup: 8, atomRank: 1)
!1452 = distinct !{!1452, !1453, !1454, !1397}
!1453 = !DILocation(line: 782, column: 5, scope: !1340, inlinedAt: !1415)
!1454 = !DILocation(line: 795, column: 5, scope: !1340, inlinedAt: !1415)
!1455 = !DILocation(line: 790, column: 25, scope: !1386, inlinedAt: !1415, atomGroup: 351, atomRank: 1)
!1456 = !DILocation(line: 791, column: 25, scope: !1386, inlinedAt: !1415, atomGroup: 352, atomRank: 1)
!1457 = !DILocation(line: 792, column: 13, scope: !1386, inlinedAt: !1415)
!1458 = !DILocation(line: 792, column: 25, scope: !1386, inlinedAt: !1415, atomGroup: 353, atomRank: 1)
!1459 = !DILocation(line: 793, column: 13, scope: !1386, inlinedAt: !1415)
!1460 = !DILocation(line: 793, column: 25, scope: !1386, inlinedAt: !1415, atomGroup: 354, atomRank: 1)
!1461 = !DILocation(line: 804, column: 1, scope: !1405, atomGroup: 2, atomRank: 1)
!1462 = !DISubprogram(name: "Heap_Alloc", scope: !1463, file: !1463, line: 23, type: !1464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1463 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!1464 = !DISubroutineType(types: !1465)
!1465 = !{!566, !10, !6, !10, !10}
!1466 = !DISubprogram(name: "GfxClut_InitPacket", scope: !54, file: !54, line: 29, type: !1467, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1467 = !DISubroutineType(types: !1468)
!1468 = !{null, !1469, !1482}
!1469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1470, size: 64)
!1470 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxClutWork", file: !38, line: 54, baseType: !1471)
!1471 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxClutWork", file: !38, line: 47, size: 9728, elements: !1472)
!1472 = !{!1473, !1477, !1478, !1480, !1481, !1484}
!1473 = !DIDerivedType(tag: DW_TAG_member, name: "packet", scope: !1471, file: !38, line: 48, baseType: !1474, size: 9344)
!1474 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 9344, elements: !1475)
!1475 = !{!1476}
!1476 = !DISubrange(count: 1168)
!1477 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !1471, file: !38, line: 49, baseType: !34, size: 32, offset: 9344)
!1478 = !DIDerivedType(tag: DW_TAG_member, name: "ref", scope: !1471, file: !38, line: 50, baseType: !1479, size: 128, offset: 9376)
!1479 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 128, elements: !872)
!1480 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !1471, file: !38, line: 51, baseType: !1479, size: 128, offset: 9504)
!1481 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !1471, file: !38, line: 52, baseType: !1482, size: 16, offset: 9632)
!1482 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !1483)
!1483 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1484 = !DIDerivedType(tag: DW_TAG_member, name: "unk4B6", scope: !1471, file: !38, line: 53, baseType: !1485, size: 80, offset: 9648)
!1485 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 80, elements: !1486)
!1486 = !{!1487}
!1487 = !DISubrange(count: 10)
!1488 = distinct !DISubprogram(name: "GfxAlphaKey_Term", scope: !54, file: !54, line: 807, type: !213, scopeLine: 807, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1489 = !DILocation(line: 808, column: 15, scope: !1488)
!1490 = !DILocation(line: 808, column: 5, scope: !1488)
!1491 = !DILocation(line: 809, column: 18, scope: !1488, atomGroup: 1, atomRank: 1)
!1492 = !DILocation(line: 810, column: 1, scope: !1488, atomGroup: 2, atomRank: 1)
!1493 = !DISubprogram(name: "Heap_Free", scope: !1463, file: !1463, line: 24, type: !1494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{null, !566}
!1496 = distinct !DISubprogram(name: "GfxAlphaKey_Draw", scope: !54, file: !54, line: 819, type: !213, scopeLine: 819, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1497 = !DILocation(line: 821, column: 5, scope: !1496)
!1498 = !DILocation(line: 823, column: 17, scope: !1496)
!1499 = !DILocation(line: 823, column: 31, scope: !1496)
!1500 = !DILocation(line: 823, column: 5, scope: !1496)
!1501 = !DILocation(line: 824, column: 5, scope: !1496)
!1502 = !DILocation(line: 825, column: 5, scope: !1496)
!1503 = !DILocation(line: 826, column: 41, scope: !1496)
!1504 = !DILocation(line: 826, column: 55, scope: !1496)
!1505 = !DILocation(line: 826, column: 5, scope: !1496)
!1506 = !DILocation(line: 827, column: 5, scope: !1496)
!1507 = !DILocation(line: 828, column: 1, scope: !1496, atomGroup: 1, atomRank: 1)
!1508 = !DISubprogram(name: "Port_GsMarker", scope: !54, file: !54, line: 815, type: !1509, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1509 = !DISubroutineType(types: !1510)
!1510 = !{null, !10}
!1511 = !DISubprogram(name: "Dma_AddData", scope: !199, file: !199, line: 120, type: !1512, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1512 = !DISubroutineType(types: !1513)
!1513 = !{null, !566, !10}
!1514 = distinct !DISubprogram(name: "GfxWater_Reset", scope: !54, file: !54, line: 831, type: !213, scopeLine: 831, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1515, keyInstructions: true)
!1515 = !{!1516}
!1516 = !DILocalVariable(name: "i", scope: !1514, file: !54, line: 832, type: !10)
!1517 = !DILocation(line: 0, scope: !1514)
!1518 = !DILocation(line: 835, column: 9, scope: !1519)
!1519 = distinct !DILexicalBlock(scope: !1520, file: !54, line: 834, column: 29)
!1520 = distinct !DILexicalBlock(scope: !1514, file: !54, line: 834, column: 5)
!1521 = !DILocation(line: 835, column: 22, scope: !1519)
!1522 = !DILocation(line: 835, column: 29, scope: !1519, atomGroup: 4, atomRank: 1)
!1523 = !DILocation(line: 836, column: 9, scope: !1519)
!1524 = !DILocation(line: 836, column: 22, scope: !1519)
!1525 = !DILocation(line: 836, column: 29, scope: !1519, atomGroup: 5, atomRank: 1)
!1526 = !DILocalVariable(name: "view", arg: 1, scope: !1527, file: !54, line: 1145, type: !10)
!1527 = distinct !DISubprogram(name: "GfxWater_SetColor", scope: !54, file: !54, line: 1145, type: !1528, scopeLine: 1145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1530, keyInstructions: true)
!1528 = !DISubroutineType(types: !1529)
!1529 = !{null, !10, !12, !12, !12, !10}
!1530 = !{!1526, !1531, !1532, !1533, !1534}
!1531 = !DILocalVariable(name: "r", arg: 2, scope: !1527, file: !54, line: 1145, type: !12)
!1532 = !DILocalVariable(name: "g", arg: 3, scope: !1527, file: !54, line: 1145, type: !12)
!1533 = !DILocalVariable(name: "b", arg: 4, scope: !1527, file: !54, line: 1145, type: !12)
!1534 = !DILocalVariable(name: "a", arg: 5, scope: !1527, file: !54, line: 1145, type: !10)
!1535 = !DILocation(line: 0, scope: !1527, inlinedAt: !1536)
!1536 = distinct !DILocation(line: 837, column: 9, scope: !1519)
!1537 = !DILocation(line: 1146, column: 5, scope: !1527, inlinedAt: !1536)
!1538 = !DILocation(line: 1146, column: 21, scope: !1527, inlinedAt: !1536)
!1539 = !DILocation(line: 1146, column: 26, scope: !1527, inlinedAt: !1536, atomGroup: 1, atomRank: 1)
!1540 = !DILocation(line: 835, column: 29, scope: !1519, atomGroup: 364, atomRank: 1)
!1541 = !DILocation(line: 836, column: 29, scope: !1519, atomGroup: 365, atomRank: 1)
!1542 = !DILocation(line: 1146, column: 26, scope: !1527, inlinedAt: !1536, atomGroup: 366, atomRank: 1)
!1543 = !DILocation(line: 839, column: 1, scope: !1514, atomGroup: 8, atomRank: 1)
!1544 = !DILocation(line: 0, scope: !1527)
!1545 = !DILocation(line: 1146, column: 28, scope: !1527)
!1546 = !DILocation(line: 1146, column: 35, scope: !1527)
!1547 = !DILocation(line: 1146, column: 30, scope: !1527)
!1548 = !DILocation(line: 1146, column: 46, scope: !1527)
!1549 = !DILocation(line: 1146, column: 48, scope: !1527)
!1550 = !DILocation(line: 1146, column: 58, scope: !1527)
!1551 = !DILocation(line: 1146, column: 60, scope: !1527)
!1552 = !DILocation(line: 1146, column: 55, scope: !1527)
!1553 = !DILocation(line: 1146, column: 42, scope: !1527, atomGroup: 1, atomRank: 2)
!1554 = !DILocation(line: 1146, column: 5, scope: !1527)
!1555 = !DILocation(line: 1146, column: 21, scope: !1527)
!1556 = !DILocation(line: 1146, column: 26, scope: !1527, atomGroup: 1, atomRank: 1)
!1557 = !DILocation(line: 1147, column: 1, scope: !1527, atomGroup: 2, atomRank: 1)
!1558 = distinct !DISubprogram(name: "GfxWater_Init", scope: !54, file: !54, line: 842, type: !213, scopeLine: 842, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1559 = !DILocation(line: 843, column: 17, scope: !1558, atomGroup: 1, atomRank: 3)
!1560 = !DILocation(line: 843, column: 17, scope: !1558, atomGroup: 1, atomRank: 2)
!1561 = !DILocation(line: 843, column: 15, scope: !1558, atomGroup: 1, atomRank: 1)
!1562 = !DILocation(line: 844, column: 5, scope: !1558)
!1563 = !DILocation(line: 0, scope: !1514, inlinedAt: !1564)
!1564 = distinct !DILocation(line: 845, column: 5, scope: !1558)
!1565 = !DILocation(line: 835, column: 9, scope: !1519, inlinedAt: !1564)
!1566 = !DILocation(line: 835, column: 22, scope: !1519, inlinedAt: !1564)
!1567 = !DILocation(line: 835, column: 29, scope: !1519, inlinedAt: !1564, atomGroup: 4, atomRank: 1)
!1568 = !DILocation(line: 836, column: 9, scope: !1519, inlinedAt: !1564)
!1569 = !DILocation(line: 836, column: 22, scope: !1519, inlinedAt: !1564)
!1570 = !DILocation(line: 836, column: 29, scope: !1519, inlinedAt: !1564, atomGroup: 5, atomRank: 1)
!1571 = !DILocation(line: 0, scope: !1527, inlinedAt: !1572)
!1572 = distinct !DILocation(line: 837, column: 9, scope: !1519, inlinedAt: !1564)
!1573 = !DILocation(line: 1146, column: 5, scope: !1527, inlinedAt: !1572)
!1574 = !DILocation(line: 1146, column: 21, scope: !1527, inlinedAt: !1572)
!1575 = !DILocation(line: 1146, column: 26, scope: !1527, inlinedAt: !1572, atomGroup: 1, atomRank: 1)
!1576 = !DILocation(line: 835, column: 29, scope: !1519, inlinedAt: !1564, atomGroup: 364, atomRank: 1)
!1577 = !DILocation(line: 836, column: 29, scope: !1519, inlinedAt: !1564, atomGroup: 365, atomRank: 1)
!1578 = !DILocation(line: 1146, column: 26, scope: !1527, inlinedAt: !1572, atomGroup: 366, atomRank: 1)
!1579 = !DILocation(line: 846, column: 1, scope: !1558, atomGroup: 2, atomRank: 1)
!1580 = distinct !DISubprogram(name: "GfxWater_Term", scope: !54, file: !54, line: 849, type: !213, scopeLine: 849, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1581 = !DILocation(line: 850, column: 9, scope: !1582)
!1582 = distinct !DILexicalBlock(scope: !1580, file: !54, line: 850, column: 9)
!1583 = !DILocation(line: 850, column: 19, scope: !1582, atomGroup: 1, atomRank: 2)
!1584 = !DILocation(line: 850, column: 19, scope: !1582, atomGroup: 1, atomRank: 1)
!1585 = !DILocation(line: 851, column: 19, scope: !1586)
!1586 = distinct !DILexicalBlock(scope: !1582, file: !54, line: 850, column: 25)
!1587 = !DILocation(line: 851, column: 9, scope: !1586)
!1588 = !DILocation(line: 852, column: 19, scope: !1586, atomGroup: 2, atomRank: 1)
!1589 = !DILocation(line: 853, column: 5, scope: !1586)
!1590 = !DILocation(line: 854, column: 1, scope: !1580, atomGroup: 3, atomRank: 1)
!1591 = distinct !DISubprogram(name: "GfxWater_LoadStageColor", scope: !54, file: !54, line: 857, type: !213, scopeLine: 857, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1592, keyInstructions: true)
!1592 = !{!1593}
!1593 = !DILocalVariable(name: "st", scope: !1591, file: !54, line: 858, type: !1594)
!1594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1595, size: 32)
!1595 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxWaterStage", file: !38, line: 87, baseType: !1596)
!1596 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxWaterStage", file: !38, line: 84, size: 64, elements: !1597)
!1597 = !{!1598, !1599, !1600, !1601, !1602}
!1598 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1596, file: !38, line: 85, baseType: !6, size: 32)
!1599 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !1596, file: !38, line: 86, baseType: !12, size: 8, offset: 32)
!1600 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !1596, file: !38, line: 86, baseType: !12, size: 8, offset: 40)
!1601 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1596, file: !38, line: 86, baseType: !12, size: 8, offset: 48)
!1602 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !1596, file: !38, line: 86, baseType: !12, size: 8, offset: 56)
!1603 = !DILocation(line: 858, column: 41, scope: !1591, atomGroup: 1, atomRank: 3)
!1604 = !DILocation(line: 858, column: 41, scope: !1591, atomGroup: 1, atomRank: 2)
!1605 = !DILocation(line: 0, scope: !1591)
!1606 = !DILocation(line: 860, column: 12, scope: !1607, atomGroup: 2, atomRank: 2)
!1607 = distinct !DILexicalBlock(scope: !1591, file: !54, line: 860, column: 9)
!1608 = !DILocation(line: 860, column: 12, scope: !1607, atomGroup: 2, atomRank: 1)
!1609 = !DILocation(line: 861, column: 17, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1611, file: !54, line: 861, column: 13)
!1611 = distinct !DILexicalBlock(scope: !1607, file: !54, line: 860, column: 18)
!1612 = !DILocation(line: 861, column: 23, scope: !1610)
!1613 = !DILocation(line: 861, column: 23, scope: !1610, atomGroup: 3, atomRank: 2)
!1614 = !DILocation(line: 861, column: 23, scope: !1610, atomGroup: 3, atomRank: 1)
!1615 = !DILocation(line: 862, column: 38, scope: !1616)
!1616 = distinct !DILexicalBlock(scope: !1610, file: !54, line: 861, column: 28)
!1617 = !DILocation(line: 862, column: 45, scope: !1616)
!1618 = !DILocation(line: 862, column: 59, scope: !1616)
!1619 = !DILocation(line: 862, column: 55, scope: !1616)
!1620 = !DILocation(line: 0, scope: !1527, inlinedAt: !1621)
!1621 = distinct !DILocation(line: 862, column: 13, scope: !1616)
!1622 = !DILocation(line: 1146, column: 28, scope: !1527, inlinedAt: !1621)
!1623 = !DILocation(line: 1146, column: 35, scope: !1527, inlinedAt: !1621)
!1624 = !DILocation(line: 1146, column: 30, scope: !1527, inlinedAt: !1621)
!1625 = !DILocation(line: 1146, column: 42, scope: !1527, inlinedAt: !1621, atomGroup: 1, atomRank: 2)
!1626 = !DILocation(line: 1146, column: 5, scope: !1527, inlinedAt: !1621)
!1627 = !DILocation(line: 1146, column: 21, scope: !1527, inlinedAt: !1621)
!1628 = !DILocation(line: 1146, column: 26, scope: !1527, inlinedAt: !1621, atomGroup: 1, atomRank: 1)
!1629 = !DILocation(line: 863, column: 38, scope: !1616)
!1630 = !DILocation(line: 863, column: 45, scope: !1616)
!1631 = !DILocation(line: 863, column: 59, scope: !1616)
!1632 = !DILocation(line: 863, column: 55, scope: !1616)
!1633 = !DILocation(line: 0, scope: !1527, inlinedAt: !1634)
!1634 = distinct !DILocation(line: 863, column: 13, scope: !1616)
!1635 = !DILocation(line: 1146, column: 28, scope: !1527, inlinedAt: !1634)
!1636 = !DILocation(line: 1146, column: 35, scope: !1527, inlinedAt: !1634)
!1637 = !DILocation(line: 1146, column: 30, scope: !1527, inlinedAt: !1634)
!1638 = !DILocation(line: 1146, column: 42, scope: !1527, inlinedAt: !1634, atomGroup: 1, atomRank: 2)
!1639 = !DILocation(line: 1146, column: 5, scope: !1527, inlinedAt: !1634)
!1640 = !DILocation(line: 1146, column: 21, scope: !1527, inlinedAt: !1634)
!1641 = !DILocation(line: 1146, column: 26, scope: !1527, inlinedAt: !1634, atomGroup: 1, atomRank: 1)
!1642 = !DILocation(line: 864, column: 9, scope: !1616)
!1643 = !DILocation(line: 866, column: 1, scope: !1591, atomGroup: 4, atomRank: 1)
!1644 = !DISubprogram(name: "BtlStage_GetList90", scope: !54, file: !54, line: 30, type: !1645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1645 = !DISubroutineType(types: !1646)
!1646 = !{!1647}
!1647 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1595, size: 64)
!1648 = distinct !DISubprogram(name: "GfxWater_DrawView", scope: !54, file: !54, line: 899, type: !558, scopeLine: 899, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1649, keyInstructions: true)
!1649 = !{!1650, !1651, !1652, !1656, !1657, !1658, !1659, !1660, !1661, !1662, !1663, !1664, !1665, !1666, !1667, !1668, !1669, !1670, !1671, !1672, !1673, !1674, !1675, !1676, !1677, !1678, !1679, !1680, !1681}
!1650 = !DILocalVariable(name: "split", arg: 1, scope: !1648, file: !54, line: 899, type: !10)
!1651 = !DILocalVariable(name: "view", arg: 2, scope: !1648, file: !54, line: 899, type: !10)
!1652 = !DILocalVariable(name: "gu", scope: !1648, file: !54, line: 900, type: !1653)
!1653 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1920, elements: !1654)
!1654 = !{!1655, !1487}
!1655 = !DISubrange(count: 6)
!1656 = !DILocalVariable(name: "gv", scope: !1648, file: !54, line: 901, type: !1653)
!1657 = !DILocalVariable(name: "srcW", scope: !1648, file: !54, line: 902, type: !10)
!1658 = !DILocalVariable(name: "w", scope: !1648, file: !54, line: 903, type: !10)
!1659 = !DILocalVariable(name: "x0", scope: !1648, file: !54, line: 904, type: !10)
!1660 = !DILocalVariable(name: "x1", scope: !1648, file: !54, line: 905, type: !10)
!1661 = !DILocalVariable(name: "cols", scope: !1648, file: !54, line: 906, type: !10)
!1662 = !DILocalVariable(name: "row", scope: !1648, file: !54, line: 907, type: !10)
!1663 = !DILocalVariable(name: "col", scope: !1648, file: !54, line: 908, type: !10)
!1664 = !DILocalVariable(name: "cx", scope: !1648, file: !54, line: 909, type: !10)
!1665 = !DILocalVariable(name: "cy", scope: !1648, file: !54, line: 910, type: !10)
!1666 = !DILocalVariable(name: "i", scope: !1648, file: !54, line: 911, type: !10)
!1667 = !DILocalVariable(name: "n", scope: !1648, file: !54, line: 912, type: !10)
!1668 = !DILocalVariable(name: "step", scope: !1648, file: !54, line: 913, type: !10)
!1669 = !DILocalVariable(name: "sx", scope: !1648, file: !54, line: 914, type: !10)
!1670 = !DILocalVariable(name: "rgba", scope: !1648, file: !54, line: 915, type: !6)
!1671 = !DILocalVariable(name: "p", scope: !1648, file: !54, line: 916, type: !85)
!1672 = !DILocalVariable(name: "fw", scope: !1648, file: !54, line: 917, type: !14)
!1673 = !DILocalVariable(name: "fx", scope: !1648, file: !54, line: 918, type: !14)
!1674 = !DILocalVariable(name: "fy", scope: !1648, file: !54, line: 919, type: !14)
!1675 = !DILocalVariable(name: "fh", scope: !1648, file: !54, line: 920, type: !14)
!1676 = !DILocalVariable(name: "dx", scope: !1648, file: !54, line: 921, type: !14)
!1677 = !DILocalVariable(name: "dy", scope: !1648, file: !54, line: 922, type: !14)
!1678 = !DILocalVariable(name: "d", scope: !1648, file: !54, line: 923, type: !14)
!1679 = !DILocalVariable(name: "ph", scope: !1648, file: !54, line: 924, type: !14)
!1680 = !DILocalVariable(name: "h", scope: !1648, file: !54, line: 925, type: !10)
!1681 = !DILocalVariable(name: "srcH", scope: !1648, file: !54, line: 926, type: !10)
!1682 = distinct !DIAssignID()
!1683 = !DILocation(line: 0, scope: !1648)
!1684 = distinct !DIAssignID()
!1685 = !DILocation(line: 900, column: 5, scope: !1648)
!1686 = !DILocation(line: 901, column: 5, scope: !1648)
!1687 = !DILocation(line: 928, column: 9, scope: !1688)
!1688 = distinct !DILexicalBlock(scope: !1648, file: !54, line: 928, column: 9)
!1689 = !DILocation(line: 928, column: 27, scope: !1688)
!1690 = !DILocation(line: 928, column: 33, scope: !1688)
!1691 = !DILocation(line: 928, column: 33, scope: !1688, atomGroup: 3, atomRank: 2)
!1692 = !DILocation(line: 928, column: 33, scope: !1688, atomGroup: 3, atomRank: 1)
!1693 = !DILocation(line: 931, column: 11, scope: !1694)
!1694 = distinct !DILexicalBlock(scope: !1648, file: !54, line: 931, column: 9)
!1695 = !DILocation(line: 931, column: 33, scope: !1694)
!1696 = !DILocation(line: 931, column: 39, scope: !1694)
!1697 = !DILocation(line: 931, column: 39, scope: !1694, atomGroup: 5, atomRank: 2)
!1698 = !DILocation(line: 931, column: 9, scope: !1694, atomGroup: 5, atomRank: 1)
!1699 = !DILocation(line: 934, column: 11, scope: !1700)
!1700 = distinct !DILexicalBlock(scope: !1648, file: !54, line: 934, column: 9)
!1701 = !DILocation(line: 934, column: 29, scope: !1700)
!1702 = !DILocation(line: 934, column: 35, scope: !1700)
!1703 = !DILocation(line: 934, column: 35, scope: !1700, atomGroup: 7, atomRank: 2)
!1704 = !DILocation(line: 934, column: 9, scope: !1700, atomGroup: 7, atomRank: 1)
!1705 = !DILocation(line: 935, column: 35, scope: !1706)
!1706 = distinct !DILexicalBlock(scope: !1700, file: !54, line: 934, column: 45)
!1707 = !DILocation(line: 935, column: 51, scope: !1706)
!1708 = !DILocation(line: 935, column: 32, scope: !1706)
!1709 = !DILocation(line: 935, column: 32, scope: !1706, atomGroup: 8, atomRank: 2)
!1710 = !DILocation(line: 935, column: 32, scope: !1706, atomGroup: 8, atomRank: 1)
!1711 = !DILocation(line: 936, column: 13, scope: !1712)
!1712 = distinct !DILexicalBlock(scope: !1706, file: !54, line: 936, column: 13)
!1713 = !DILocation(line: 936, column: 29, scope: !1712)
!1714 = !DILocation(line: 936, column: 36, scope: !1712, atomGroup: 9, atomRank: 2)
!1715 = !DILocation(line: 936, column: 36, scope: !1712, atomGroup: 9, atomRank: 1)
!1716 = !DILocation(line: 937, column: 36, scope: !1717, atomGroup: 10, atomRank: 2)
!1717 = distinct !DILexicalBlock(scope: !1712, file: !54, line: 936, column: 53)
!1718 = !DILocation(line: 937, column: 36, scope: !1717, atomGroup: 10, atomRank: 1)
!1719 = !DILocation(line: 939, column: 35, scope: !1706)
!1720 = !DILocation(line: 938, column: 9, scope: !1717)
!1721 = !DILocation(line: 939, column: 51, scope: !1706)
!1722 = !DILocation(line: 939, column: 25, scope: !1706)
!1723 = !DILocation(line: 939, column: 32, scope: !1706)
!1724 = !DILocation(line: 939, column: 32, scope: !1706, atomGroup: 11, atomRank: 2)
!1725 = !DILocation(line: 939, column: 32, scope: !1706, atomGroup: 11, atomRank: 1)
!1726 = !DILocation(line: 940, column: 13, scope: !1727)
!1727 = distinct !DILexicalBlock(scope: !1706, file: !54, line: 940, column: 13)
!1728 = !DILocation(line: 940, column: 29, scope: !1727)
!1729 = !DILocation(line: 940, column: 36, scope: !1727, atomGroup: 12, atomRank: 2)
!1730 = !DILocation(line: 940, column: 36, scope: !1727, atomGroup: 12, atomRank: 1)
!1731 = !DILocation(line: 941, column: 36, scope: !1732, atomGroup: 13, atomRank: 2)
!1732 = distinct !DILexicalBlock(scope: !1727, file: !54, line: 940, column: 53)
!1733 = !DILocation(line: 941, column: 36, scope: !1732, atomGroup: 13, atomRank: 1)
!1734 = !DILocation(line: 942, column: 9, scope: !1732)
!1735 = !DILocation(line: 944, column: 15, scope: !1736, atomGroup: 14, atomRank: 2)
!1736 = distinct !DILexicalBlock(scope: !1648, file: !54, line: 944, column: 9)
!1737 = !DILocation(line: 944, column: 15, scope: !1736, atomGroup: 14, atomRank: 1)
!1738 = !DILocation(line: 948, column: 18, scope: !1739, atomGroup: 18, atomRank: 2)
!1739 = distinct !DILexicalBlock(scope: !1740, file: !54, line: 948, column: 13)
!1740 = distinct !DILexicalBlock(scope: !1736, file: !54, line: 944, column: 21)
!1741 = !DILocation(line: 0, scope: !1736)
!1742 = !DILocation(line: 962, column: 5, scope: !1648, atomGroup: 373, atomRank: 1)
!1743 = !DILocation(line: 963, column: 9, scope: !1744, atomGroup: 371, atomRank: 1)
!1744 = distinct !DILexicalBlock(scope: !1745, file: !54, line: 962, column: 35)
!1745 = distinct !DILexicalBlock(scope: !1648, file: !54, line: 962, column: 5)
!1746 = !DILocation(line: 964, column: 26, scope: !1747, atomGroup: 34, atomRank: 2)
!1747 = distinct !DILexicalBlock(scope: !1748, file: !54, line: 963, column: 42)
!1748 = distinct !DILexicalBlock(scope: !1744, file: !54, line: 963, column: 9)
!1749 = !DILocation(line: 966, column: 31, scope: !1747, atomGroup: 36, atomRank: 2)
!1750 = !DILocation(line: 966, column: 13, scope: !1747)
!1751 = !DILocation(line: 967, column: 13, scope: !1747)
!1752 = !DILocation(line: 968, column: 26, scope: !1753, atomGroup: 38, atomRank: 1)
!1753 = distinct !DILexicalBlock(scope: !1747, file: !54, line: 968, column: 17)
!1754 = !DILocation(line: 970, column: 22, scope: !1755, atomGroup: 41, atomRank: 2)
!1755 = distinct !DILexicalBlock(scope: !1753, file: !54, line: 968, column: 39)
!1756 = !DILocation(line: 973, column: 25, scope: !1755, atomGroup: 44, atomRank: 2)
!1757 = !DILocation(line: 975, column: 35, scope: !1755)
!1758 = !DILocation(line: 975, column: 40, scope: !1755)
!1759 = !DILocation(line: 975, column: 21, scope: !1755, atomGroup: 46, atomRank: 2)
!1760 = !DILocation(line: 976, column: 24, scope: !1755, atomGroup: 47, atomRank: 2)
!1761 = !DILocation(line: 977, column: 49, scope: !1755)
!1762 = !DILocation(line: 977, column: 65, scope: !1755)
!1763 = !DILocation(line: 977, column: 72, scope: !1755)
!1764 = !DILocation(line: 977, column: 39, scope: !1755)
!1765 = !DILocation(line: 977, column: 84, scope: !1755)
!1766 = !DILocation(line: 977, column: 78, scope: !1755)
!1767 = !DILocation(line: 977, column: 89, scope: !1755)
!1768 = !DILocation(line: 977, column: 105, scope: !1755)
!1769 = !DILocation(line: 977, column: 33, scope: !1755)
!1770 = !DILocation(line: 977, column: 30, scope: !1755, atomGroup: 48, atomRank: 2)
!1771 = !DILocation(line: 978, column: 49, scope: !1755)
!1772 = !DILocation(line: 978, column: 65, scope: !1755)
!1773 = !DILocation(line: 978, column: 72, scope: !1755)
!1774 = !DILocation(line: 978, column: 39, scope: !1755)
!1775 = !DILocation(line: 978, column: 84, scope: !1755)
!1776 = !DILocation(line: 978, column: 78, scope: !1755)
!1777 = !DILocation(line: 978, column: 89, scope: !1755)
!1778 = !DILocation(line: 978, column: 105, scope: !1755)
!1779 = !DILocation(line: 978, column: 33, scope: !1755)
!1780 = !DILocation(line: 978, column: 30, scope: !1755, atomGroup: 49, atomRank: 2)
!1781 = !DILocation(line: 979, column: 25, scope: !1755, atomGroup: 50, atomRank: 2)
!1782 = !DILocation(line: 981, column: 35, scope: !1755)
!1783 = !DILocation(line: 981, column: 40, scope: !1755)
!1784 = !DILocation(line: 981, column: 21, scope: !1755, atomGroup: 52, atomRank: 2)
!1785 = !DILocation(line: 982, column: 24, scope: !1755, atomGroup: 53, atomRank: 2)
!1786 = !DILocation(line: 983, column: 49, scope: !1755)
!1787 = !DILocation(line: 983, column: 65, scope: !1755)
!1788 = !DILocation(line: 983, column: 72, scope: !1755)
!1789 = !DILocation(line: 983, column: 39, scope: !1755)
!1790 = !DILocation(line: 983, column: 84, scope: !1755)
!1791 = !DILocation(line: 983, column: 78, scope: !1755)
!1792 = !DILocation(line: 983, column: 89, scope: !1755)
!1793 = !DILocation(line: 983, column: 105, scope: !1755)
!1794 = !DILocation(line: 983, column: 33, scope: !1755)
!1795 = !DILocation(line: 983, column: 30, scope: !1755, atomGroup: 54, atomRank: 2)
!1796 = !DILocation(line: 984, column: 49, scope: !1755)
!1797 = !DILocation(line: 984, column: 65, scope: !1755)
!1798 = !DILocation(line: 984, column: 72, scope: !1755)
!1799 = !DILocation(line: 984, column: 39, scope: !1755)
!1800 = !DILocation(line: 984, column: 84, scope: !1755)
!1801 = !DILocation(line: 984, column: 78, scope: !1755)
!1802 = !DILocation(line: 984, column: 89, scope: !1755)
!1803 = !DILocation(line: 984, column: 105, scope: !1755)
!1804 = !DILocation(line: 984, column: 33, scope: !1755)
!1805 = !DILocation(line: 984, column: 30, scope: !1755, atomGroup: 55, atomRank: 2)
!1806 = !DILocation(line: 992, column: 30, scope: !1807, atomGroup: 60, atomRank: 1)
!1807 = distinct !DILexicalBlock(scope: !1747, file: !54, line: 992, column: 17)
!1808 = !DILocation(line: 985, column: 13, scope: !1755)
!1809 = !DILocation(line: 992, column: 17, scope: !1807)
!1810 = !DILocation(line: 986, column: 17, scope: !1811)
!1811 = distinct !DILexicalBlock(scope: !1747, file: !54, line: 986, column: 17)
!1812 = !DILocation(line: 986, column: 30, scope: !1811, atomGroup: 56, atomRank: 1)
!1813 = !DILocation(line: 989, column: 30, scope: !1814, atomGroup: 58, atomRank: 1)
!1814 = distinct !DILexicalBlock(scope: !1747, file: !54, line: 989, column: 17)
!1815 = !DILocation(line: 0, scope: !1814)
!1816 = !DILocation(line: 995, column: 30, scope: !1817, atomGroup: 62, atomRank: 1)
!1817 = distinct !DILexicalBlock(scope: !1747, file: !54, line: 995, column: 17)
!1818 = !DILocation(line: 0, scope: !1817)
!1819 = !DILocation(line: 963, column: 38, scope: !1748, atomGroup: 64, atomRank: 2)
!1820 = !DILocation(line: 963, column: 27, scope: !1748, atomGroup: 32, atomRank: 1)
!1821 = !DILocation(line: 963, column: 9, scope: !1744, atomGroup: 33, atomRank: 1)
!1822 = distinct !{!1822, !1823, !1824}
!1823 = !DILocation(line: 963, column: 9, scope: !1744)
!1824 = !DILocation(line: 998, column: 9, scope: !1744)
!1825 = !DILocation(line: 962, column: 31, scope: !1745, atomGroup: 66, atomRank: 2)
!1826 = !DILocation(line: 962, column: 23, scope: !1745, atomGroup: 29, atomRank: 1)
!1827 = !DILocation(line: 962, column: 5, scope: !1648, atomGroup: 30, atomRank: 1)
!1828 = distinct !{!1828, !1829, !1830}
!1829 = !DILocation(line: 962, column: 5, scope: !1648)
!1830 = !DILocation(line: 999, column: 5, scope: !1648)
!1831 = !DILocation(line: 1000, column: 5, scope: !1648)
!1832 = !DILocation(line: 1001, column: 9, scope: !1648, atomGroup: 68, atomRank: 3)
!1833 = !DILocation(line: 1001, column: 9, scope: !1648, atomGroup: 68, atomRank: 2)
!1834 = !DILocation(line: 1002, column: 10, scope: !1648, atomGroup: 69, atomRank: 1)
!1835 = !DILocation(line: 1003, column: 5, scope: !1648)
!1836 = !DILocation(line: 1003, column: 10, scope: !1648, atomGroup: 70, atomRank: 1)
!1837 = !DILocation(line: 1004, column: 7, scope: !1648, atomGroup: 71, atomRank: 2)
!1838 = !DILocation(line: 1005, column: 10, scope: !1648, atomGroup: 72, atomRank: 1)
!1839 = !DILocation(line: 1006, column: 5, scope: !1648)
!1840 = !DILocation(line: 1006, column: 10, scope: !1648, atomGroup: 73, atomRank: 1)
!1841 = !DILocation(line: 1007, column: 7, scope: !1648, atomGroup: 74, atomRank: 2)
!1842 = !DILocation(line: 1008, column: 10, scope: !1648, atomGroup: 75, atomRank: 1)
!1843 = !DILocation(line: 1009, column: 5, scope: !1648)
!1844 = !DILocation(line: 1009, column: 10, scope: !1648, atomGroup: 76, atomRank: 1)
!1845 = !DILocation(line: 1010, column: 7, scope: !1648, atomGroup: 77, atomRank: 2)
!1846 = !DILocation(line: 1011, column: 10, scope: !1648, atomGroup: 78, atomRank: 1)
!1847 = !DILocation(line: 1012, column: 5, scope: !1648)
!1848 = !DILocation(line: 1012, column: 10, scope: !1648, atomGroup: 79, atomRank: 1)
!1849 = !DILocation(line: 1013, column: 7, scope: !1648, atomGroup: 80, atomRank: 2)
!1850 = !DILocation(line: 1014, column: 19, scope: !1648)
!1851 = !DILocation(line: 1014, column: 25, scope: !1648)
!1852 = !DILocation(line: 1014, column: 12, scope: !1648)
!1853 = !DILocation(line: 1014, column: 12, scope: !1648, atomGroup: 81, atomRank: 2)
!1854 = !DILocation(line: 1014, column: 10, scope: !1648, atomGroup: 81, atomRank: 1)
!1855 = !DILocation(line: 1015, column: 5, scope: !1648)
!1856 = !DILocation(line: 1015, column: 10, scope: !1648, atomGroup: 82, atomRank: 1)
!1857 = !DILocation(line: 1016, column: 7, scope: !1648, atomGroup: 83, atomRank: 2)
!1858 = !DILocation(line: 1017, column: 10, scope: !1648, atomGroup: 84, atomRank: 1)
!1859 = !DILocation(line: 1018, column: 5, scope: !1648)
!1860 = !DILocation(line: 1018, column: 10, scope: !1648, atomGroup: 85, atomRank: 1)
!1861 = !DILocation(line: 1019, column: 7, scope: !1648, atomGroup: 86, atomRank: 2)
!1862 = !DILocation(line: 1020, column: 10, scope: !1648, atomGroup: 87, atomRank: 1)
!1863 = !DILocation(line: 1021, column: 5, scope: !1648)
!1864 = !DILocation(line: 1021, column: 10, scope: !1648, atomGroup: 88, atomRank: 1)
!1865 = !DILocation(line: 1022, column: 7, scope: !1648, atomGroup: 89, atomRank: 2)
!1866 = !DILocation(line: 1023, column: 21, scope: !1648)
!1867 = !DILocation(line: 1023, column: 13, scope: !1648)
!1868 = !DILocation(line: 1023, column: 26, scope: !1648)
!1869 = !DILocation(line: 1023, column: 33, scope: !1648, atomGroup: 90, atomRank: 2)
!1870 = !DILocation(line: 1023, column: 10, scope: !1648, atomGroup: 90, atomRank: 1)
!1871 = !DILocation(line: 1024, column: 5, scope: !1648)
!1872 = !DILocation(line: 1024, column: 10, scope: !1648, atomGroup: 91, atomRank: 1)
!1873 = !DILocation(line: 1025, column: 7, scope: !1648, atomGroup: 92, atomRank: 2)
!1874 = !DILocation(line: 1026, column: 13, scope: !1648)
!1875 = !DILocation(line: 1026, column: 21, scope: !1648)
!1876 = !DILocation(line: 1026, column: 59, scope: !1648)
!1877 = !DILocation(line: 1026, column: 48, scope: !1648)
!1878 = !DILocation(line: 1026, column: 66, scope: !1648, atomGroup: 93, atomRank: 2)
!1879 = !DILocation(line: 1026, column: 10, scope: !1648, atomGroup: 93, atomRank: 1)
!1880 = !DILocation(line: 1027, column: 5, scope: !1648)
!1881 = !DILocation(line: 1027, column: 10, scope: !1648, atomGroup: 94, atomRank: 1)
!1882 = !DILocation(line: 1028, column: 7, scope: !1648, atomGroup: 95, atomRank: 2)
!1883 = !DILocation(line: 1029, column: 10, scope: !1648, atomGroup: 96, atomRank: 1)
!1884 = !DILocation(line: 1030, column: 5, scope: !1648)
!1885 = !DILocation(line: 1030, column: 10, scope: !1648, atomGroup: 97, atomRank: 1)
!1886 = !DILocation(line: 1031, column: 7, scope: !1648, atomGroup: 98, atomRank: 2)
!1887 = !DILocation(line: 1032, column: 10, scope: !1648, atomGroup: 99, atomRank: 1)
!1888 = !DILocation(line: 1033, column: 5, scope: !1648)
!1889 = !DILocation(line: 1033, column: 10, scope: !1648, atomGroup: 100, atomRank: 1)
!1890 = !DILocation(line: 1034, column: 7, scope: !1648, atomGroup: 101, atomRank: 2)
!1891 = !DILocation(line: 1035, column: 10, scope: !1648, atomGroup: 102, atomRank: 1)
!1892 = !DILocation(line: 1036, column: 5, scope: !1648)
!1893 = !DILocation(line: 1036, column: 10, scope: !1648, atomGroup: 103, atomRank: 1)
!1894 = !DILocation(line: 1037, column: 7, scope: !1648, atomGroup: 104, atomRank: 2)
!1895 = !DILocation(line: 1038, column: 10, scope: !1648, atomGroup: 105, atomRank: 1)
!1896 = !DILocation(line: 1039, column: 5, scope: !1648)
!1897 = !DILocation(line: 1039, column: 10, scope: !1648, atomGroup: 106, atomRank: 1)
!1898 = !DILocation(line: 1040, column: 7, scope: !1648, atomGroup: 107, atomRank: 2)
!1899 = !DILocation(line: 1041, column: 19, scope: !1648, atomGroup: 108, atomRank: 2)
!1900 = !DILocation(line: 1042, column: 14, scope: !1648, atomGroup: 109, atomRank: 2)
!1901 = !DILocation(line: 1043, column: 13, scope: !1648)
!1902 = !DILocation(line: 1043, column: 60, scope: !1648, atomGroup: 110, atomRank: 2)
!1903 = !DILocation(line: 1043, column: 10, scope: !1648, atomGroup: 110, atomRank: 1)
!1904 = !DILocation(line: 1044, column: 5, scope: !1648)
!1905 = !DILocation(line: 1044, column: 10, scope: !1648, atomGroup: 111, atomRank: 1)
!1906 = !DILocation(line: 1045, column: 7, scope: !1648, atomGroup: 112, atomRank: 2)
!1907 = !DILocation(line: 1046, column: 5, scope: !1648, atomGroup: 375, atomRank: 1)
!1908 = !DILocation(line: 1047, column: 32, scope: !1909, atomGroup: 116, atomRank: 3)
!1909 = distinct !DILexicalBlock(scope: !1910, file: !54, line: 1046, column: 35)
!1910 = distinct !DILexicalBlock(scope: !1648, file: !54, line: 1046, column: 5)
!1911 = !DILocation(line: 1047, column: 14, scope: !1909, atomGroup: 116, atomRank: 1)
!1912 = !DILocation(line: 1048, column: 47, scope: !1909, atomGroup: 117, atomRank: 3)
!1913 = !DILocation(line: 1048, column: 16, scope: !1909, atomGroup: 117, atomRank: 2)
!1914 = !DILocation(line: 1048, column: 9, scope: !1909)
!1915 = !DILocation(line: 1048, column: 14, scope: !1909, atomGroup: 117, atomRank: 1)
!1916 = !DILocation(line: 1049, column: 11, scope: !1909, atomGroup: 118, atomRank: 2)
!1917 = !DILocation(line: 1050, column: 28, scope: !1909)
!1918 = !DILocation(line: 1050, column: 45, scope: !1909, atomGroup: 119, atomRank: 3)
!1919 = !DILocation(line: 1050, column: 16, scope: !1909, atomGroup: 119, atomRank: 2)
!1920 = !DILocation(line: 1050, column: 14, scope: !1909, atomGroup: 119, atomRank: 1)
!1921 = !DILocation(line: 1051, column: 51, scope: !1909)
!1922 = !DILocation(line: 1051, column: 29, scope: !1909)
!1923 = !DILocation(line: 1051, column: 58, scope: !1909, atomGroup: 120, atomRank: 2)
!1924 = !DILocation(line: 1051, column: 9, scope: !1909)
!1925 = !DILocation(line: 1051, column: 14, scope: !1909, atomGroup: 120, atomRank: 1)
!1926 = !DILocation(line: 1052, column: 11, scope: !1909, atomGroup: 121, atomRank: 2)
!1927 = !DILocation(line: 1046, column: 23, scope: !1910, atomGroup: 114, atomRank: 1)
!1928 = !DILocation(line: 1046, column: 5, scope: !1648, atomGroup: 115, atomRank: 1)
!1929 = distinct !{!1929, !1930, !1931}
!1930 = !DILocation(line: 1046, column: 5, scope: !1648)
!1931 = !DILocation(line: 1053, column: 5, scope: !1648)
!1932 = !DILocation(line: 1054, column: 10, scope: !1648, atomGroup: 124, atomRank: 1)
!1933 = !DILocation(line: 1055, column: 5, scope: !1648)
!1934 = !DILocation(line: 1055, column: 10, scope: !1648, atomGroup: 125, atomRank: 1)
!1935 = !DILocation(line: 1056, column: 7, scope: !1648, atomGroup: 126, atomRank: 2)
!1936 = !DILocation(line: 1057, column: 10, scope: !1648, atomGroup: 127, atomRank: 1)
!1937 = !DILocation(line: 1058, column: 5, scope: !1648)
!1938 = !DILocation(line: 1058, column: 10, scope: !1648, atomGroup: 128, atomRank: 1)
!1939 = !DILocation(line: 1059, column: 7, scope: !1648, atomGroup: 129, atomRank: 2)
!1940 = !DILocation(line: 1060, column: 19, scope: !1648)
!1941 = !DILocation(line: 1060, column: 25, scope: !1648)
!1942 = !DILocation(line: 1060, column: 12, scope: !1648)
!1943 = !DILocation(line: 1060, column: 12, scope: !1648, atomGroup: 130, atomRank: 3)
!1944 = !DILocation(line: 1060, column: 10, scope: !1648, atomGroup: 130, atomRank: 1)
!1945 = !DILocation(line: 1061, column: 5, scope: !1648)
!1946 = !DILocation(line: 1061, column: 10, scope: !1648, atomGroup: 131, atomRank: 1)
!1947 = !DILocation(line: 1062, column: 7, scope: !1648, atomGroup: 132, atomRank: 2)
!1948 = !DILocation(line: 1063, column: 32, scope: !1648)
!1949 = !DILocation(line: 1063, column: 23, scope: !1648)
!1950 = !DILocation(line: 1063, column: 37, scope: !1648)
!1951 = !DILocation(line: 1063, column: 20, scope: !1648)
!1952 = !DILocation(line: 1063, column: 44, scope: !1648, atomGroup: 133, atomRank: 2)
!1953 = !DILocation(line: 1063, column: 10, scope: !1648, atomGroup: 133, atomRank: 1)
!1954 = !DILocation(line: 1064, column: 5, scope: !1648)
!1955 = !DILocation(line: 1064, column: 10, scope: !1648, atomGroup: 134, atomRank: 1)
!1956 = !DILocation(line: 1065, column: 7, scope: !1648, atomGroup: 135, atomRank: 2)
!1957 = !DILocation(line: 1066, column: 20, scope: !1648)
!1958 = !DILocation(line: 1066, column: 44, scope: !1648, atomGroup: 136, atomRank: 2)
!1959 = !DILocation(line: 1066, column: 10, scope: !1648, atomGroup: 136, atomRank: 1)
!1960 = !DILocation(line: 1067, column: 5, scope: !1648)
!1961 = !DILocation(line: 1067, column: 10, scope: !1648, atomGroup: 137, atomRank: 1)
!1962 = !DILocation(line: 1068, column: 7, scope: !1648, atomGroup: 138, atomRank: 2)
!1963 = !DILocation(line: 1069, column: 5, scope: !1648, atomGroup: 379, atomRank: 1)
!1964 = !DILocation(line: 1070, column: 14, scope: !1965, atomGroup: 142, atomRank: 1)
!1965 = distinct !DILexicalBlock(scope: !1966, file: !54, line: 1069, column: 35)
!1966 = distinct !DILexicalBlock(scope: !1648, file: !54, line: 1069, column: 5)
!1967 = !DILocation(line: 1071, column: 9, scope: !1965)
!1968 = !DILocation(line: 1071, column: 14, scope: !1965, atomGroup: 143, atomRank: 1)
!1969 = !DILocation(line: 1072, column: 11, scope: !1965, atomGroup: 144, atomRank: 2)
!1970 = !DILocation(line: 1073, column: 14, scope: !1965, atomGroup: 145, atomRank: 1)
!1971 = !DILocation(line: 1074, column: 16, scope: !1965)
!1972 = !DILocation(line: 1074, column: 32, scope: !1965)
!1973 = !DILocation(line: 1074, column: 32, scope: !1965, atomGroup: 146, atomRank: 2)
!1974 = !DILocation(line: 1075, column: 107, scope: !1965, atomGroup: 147, atomRank: 2)
!1975 = !DILocation(line: 1075, column: 9, scope: !1965)
!1976 = !DILocation(line: 1075, column: 14, scope: !1965, atomGroup: 147, atomRank: 1)
!1977 = !DILocation(line: 1077, column: 11, scope: !1965, atomGroup: 148, atomRank: 2)
!1978 = !DILocation(line: 1078, column: 14, scope: !1965, atomGroup: 149, atomRank: 1)
!1979 = !DILocation(line: 1079, column: 9, scope: !1965)
!1980 = !DILocation(line: 1079, column: 14, scope: !1965, atomGroup: 150, atomRank: 1)
!1981 = !DILocation(line: 1080, column: 11, scope: !1965, atomGroup: 151, atomRank: 2)
!1982 = !DILocation(line: 1069, column: 31, scope: !1966, atomGroup: 164, atomRank: 2)
!1983 = !DILocation(line: 1081, column: 9, scope: !1965, atomGroup: 377, atomRank: 1)
!1984 = !DILocation(line: 1082, column: 36, scope: !1985)
!1985 = distinct !DILexicalBlock(scope: !1986, file: !54, line: 1081, column: 42)
!1986 = distinct !DILexicalBlock(scope: !1965, file: !54, line: 1081, column: 9)
!1987 = !DILocation(line: 1082, column: 23, scope: !1985)
!1988 = !DILocation(line: 1082, column: 50, scope: !1985)
!1989 = !DILocation(line: 1082, column: 56, scope: !1985, atomGroup: 155, atomRank: 2)
!1990 = !DILocation(line: 1083, column: 25, scope: !1985)
!1991 = !DILocation(line: 1083, column: 20, scope: !1985)
!1992 = !DILocation(line: 1083, column: 46, scope: !1985)
!1993 = !DILocation(line: 1083, column: 41, scope: !1985)
!1994 = !DILocation(line: 1083, column: 59, scope: !1985)
!1995 = !DILocation(line: 1083, column: 38, scope: !1985, atomGroup: 156, atomRank: 2)
!1996 = !DILocation(line: 1083, column: 18, scope: !1985, atomGroup: 156, atomRank: 1)
!1997 = !DILocation(line: 1084, column: 20, scope: !1985)
!1998 = !DILocation(line: 1084, column: 28, scope: !1985, atomGroup: 157, atomRank: 2)
!1999 = !DILocation(line: 1084, column: 13, scope: !1985)
!2000 = !DILocation(line: 1084, column: 18, scope: !1985, atomGroup: 157, atomRank: 1)
!2001 = !DILocation(line: 1085, column: 15, scope: !1985, atomGroup: 158, atomRank: 2)
!2002 = !DILocation(line: 1086, column: 25, scope: !1985)
!2003 = !DILocation(line: 1086, column: 20, scope: !1985)
!2004 = !DILocation(line: 1086, column: 50, scope: !1985)
!2005 = !DILocation(line: 1086, column: 45, scope: !1985)
!2006 = !DILocation(line: 1086, column: 67, scope: !1985)
!2007 = !DILocation(line: 1086, column: 42, scope: !1985, atomGroup: 159, atomRank: 2)
!2008 = !DILocation(line: 1086, column: 18, scope: !1985, atomGroup: 159, atomRank: 1)
!2009 = !DILocation(line: 1087, column: 28, scope: !1985, atomGroup: 160, atomRank: 2)
!2010 = !DILocation(line: 1087, column: 13, scope: !1985)
!2011 = !DILocation(line: 1087, column: 18, scope: !1985, atomGroup: 160, atomRank: 1)
!2012 = !DILocation(line: 1088, column: 15, scope: !1985, atomGroup: 161, atomRank: 2)
!2013 = !DILocation(line: 1081, column: 38, scope: !1986, atomGroup: 162, atomRank: 2)
!2014 = !DILocation(line: 1081, column: 27, scope: !1986, atomGroup: 153, atomRank: 1)
!2015 = !DILocation(line: 1081, column: 9, scope: !1965, atomGroup: 154, atomRank: 1)
!2016 = distinct !{!2016, !2017, !2018}
!2017 = !DILocation(line: 1081, column: 9, scope: !1965)
!2018 = !DILocation(line: 1089, column: 9, scope: !1965)
!2019 = !DILocation(line: 1069, column: 23, scope: !1966, atomGroup: 140, atomRank: 1)
!2020 = !DILocation(line: 1069, column: 5, scope: !1648, atomGroup: 141, atomRank: 1)
!2021 = distinct !{!2021, !2022, !2023}
!2022 = !DILocation(line: 1069, column: 5, scope: !1648)
!2023 = !DILocation(line: 1090, column: 5, scope: !1648)
!2024 = !DILocation(line: 1091, column: 10, scope: !1648, atomGroup: 166, atomRank: 1)
!2025 = !DILocation(line: 1092, column: 5, scope: !1648)
!2026 = !DILocation(line: 1092, column: 10, scope: !1648, atomGroup: 167, atomRank: 1)
!2027 = !DILocation(line: 1093, column: 7, scope: !1648, atomGroup: 168, atomRank: 2)
!2028 = !DILocation(line: 1094, column: 10, scope: !1648, atomGroup: 169, atomRank: 1)
!2029 = !DILocation(line: 1095, column: 5, scope: !1648)
!2030 = !DILocation(line: 1095, column: 10, scope: !1648, atomGroup: 170, atomRank: 1)
!2031 = !DILocation(line: 1096, column: 7, scope: !1648, atomGroup: 171, atomRank: 2)
!2032 = !DILocation(line: 1097, column: 10, scope: !1648, atomGroup: 172, atomRank: 1)
!2033 = !DILocation(line: 1098, column: 5, scope: !1648)
!2034 = !DILocation(line: 1098, column: 10, scope: !1648, atomGroup: 173, atomRank: 1)
!2035 = !DILocation(line: 1099, column: 7, scope: !1648, atomGroup: 174, atomRank: 2)
!2036 = !DILocation(line: 1100, column: 19, scope: !1648)
!2037 = !DILocation(line: 1100, column: 5, scope: !1648)
!2038 = !DILocation(line: 1101, column: 1, scope: !1648)
!2039 = !DILocation(line: 1101, column: 1, scope: !1648, atomGroup: 175, atomRank: 1)
!2040 = !DISubprogram(name: "Battle_GetWork", scope: !54, file: !54, line: 44, type: !2041, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2041 = !DISubroutineType(types: !2042)
!2042 = !{!2043}
!2043 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2044, size: 64)
!2044 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxBattleWork", file: !54, line: 43, baseType: !2045)
!2045 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxBattleWork", file: !54, line: 40, size: 53184, elements: !2046)
!2046 = !{!2047, !2051}
!2047 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2045, file: !54, line: 41, baseType: !2048, size: 53120)
!2048 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 53120, elements: !2049)
!2049 = !{!2050}
!2050 = !DISubrange(count: 6640)
!2051 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2045, file: !54, line: 42, baseType: !3, size: 64, offset: 53120)
!2052 = !DISubprogram(name: "Port_sqrtf", scope: !54, file: !54, line: 36, type: !2053, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2053 = !DISubroutineType(types: !2054)
!2054 = !{!15, !14}
!2055 = !DISubprogram(name: "Port_cosf", scope: !54, file: !54, line: 37, type: !2053, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2056 = distinct !DISubprogram(name: "GfxWater_Draw", scope: !54, file: !54, line: 1107, type: !213, scopeLine: 1107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2057, keyInstructions: true)
!2057 = !{!2058, !2059, !2060, !2061, !2062, !2063, !2065}
!2058 = !DILocalVariable(name: "cam", scope: !2056, file: !54, line: 1108, type: !18)
!2059 = !DILocalVariable(name: "level", scope: !2056, file: !54, line: 1109, type: !14)
!2060 = !DILocalVariable(name: "views", scope: !2056, file: !54, line: 1110, type: !10)
!2061 = !DILocalVariable(name: "split", scope: !2056, file: !54, line: 1111, type: !10)
!2062 = !DILocalVariable(name: "i", scope: !2056, file: !54, line: 1112, type: !10)
!2063 = !DILocalVariable(name: "v", scope: !2056, file: !54, line: 1113, type: !2064)
!2064 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !844, size: 32)
!2065 = !DILocalVariable(name: "c", scope: !2066, file: !54, line: 1124, type: !2070)
!2066 = distinct !DILexicalBlock(scope: !2067, file: !54, line: 1123, column: 37)
!2067 = distinct !DILexicalBlock(scope: !2068, file: !54, line: 1123, column: 9)
!2068 = distinct !DILexicalBlock(scope: !2069, file: !54, line: 1122, column: 21)
!2069 = distinct !DILexicalBlock(scope: !2056, file: !54, line: 1122, column: 9)
!2070 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2071, size: 32)
!2071 = !DIDerivedType(tag: DW_TAG_typedef, name: "GfxLensCam", file: !38, line: 44, baseType: !2072)
!2072 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GfxLensCam", file: !38, line: 40, size: 25120, elements: !2073)
!2073 = !{!2074, !2078, !2080}
!2074 = !DIDerivedType(tag: DW_TAG_member, name: "unk000", scope: !2072, file: !38, line: 41, baseType: !2075, size: 14592)
!2075 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 14592, elements: !2076)
!2076 = !{!2077}
!2077 = !DISubrange(count: 1824)
!2078 = !DIDerivedType(tag: DW_TAG_member, name: "views", scope: !2072, file: !38, line: 42, baseType: !2079, size: 10496, offset: 14592)
!2079 = !DICompositeType(tag: DW_TAG_array_type, baseType: !844, size: 10496, elements: !369)
!2080 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !2072, file: !38, line: 43, baseType: !2064, size: 32, offset: 25088)
!2081 = distinct !DIAssignID()
!2082 = !DILocation(line: 0, scope: !2056)
!2083 = distinct !DIAssignID()
!2084 = !DILocation(line: 1108, column: 5, scope: !2056)
!2085 = !DILocation(line: 1109, column: 5, scope: !2056)
!2086 = !DILocation(line: 1115, column: 9, scope: !2087)
!2087 = distinct !DILexicalBlock(scope: !2056, file: !54, line: 1115, column: 9)
!2088 = !DILocation(line: 1115, column: 17, scope: !2087, atomGroup: 3, atomRank: 2)
!2089 = !DILocation(line: 1115, column: 17, scope: !2087, atomGroup: 3, atomRank: 1)
!2090 = !DILocation(line: 1118, column: 9, scope: !2091)
!2091 = distinct !DILexicalBlock(scope: !2056, file: !54, line: 1118, column: 9)
!2092 = !DILocation(line: 1118, column: 9, scope: !2091, atomGroup: 5, atomRank: 2)
!2093 = !DILocation(line: 1118, column: 32, scope: !2091, atomGroup: 5, atomRank: 1)
!2094 = !DILocation(line: 1118, column: 36, scope: !2091)
!2095 = !DILocation(line: 1118, column: 36, scope: !2091, atomGroup: 6, atomRank: 2)
!2096 = !DILocation(line: 1118, column: 55, scope: !2091, atomGroup: 6, atomRank: 1)
!2097 = !DILocation(line: 1118, column: 58, scope: !2091)
!2098 = !DILocation(line: 1118, column: 67, scope: !2091)
!2099 = !DILocation(line: 1118, column: 73, scope: !2091)
!2100 = !DILocation(line: 1118, column: 80, scope: !2091, atomGroup: 7, atomRank: 2)
!2101 = !DILocation(line: 1118, column: 55, scope: !2091, atomGroup: 7, atomRank: 1)
!2102 = !DILocation(line: 1122, column: 15, scope: !2069, atomGroup: 10, atomRank: 1)
!2103 = !DILocation(line: 0, scope: !2066)
!2104 = !DILocation(line: 1126, column: 17, scope: !2105)
!2105 = distinct !DILexicalBlock(scope: !2066, file: !54, line: 1126, column: 17)
!2106 = !DILocation(line: 1126, column: 17, scope: !2105, atomGroup: 15, atomRank: 2)
!2107 = !DILocation(line: 1126, column: 17, scope: !2105, atomGroup: 15, atomRank: 1)
!2108 = !DILocation(line: 1127, column: 50, scope: !2109)
!2109 = distinct !DILexicalBlock(scope: !2105, file: !54, line: 1126, column: 49)
!2110 = !DILocation(line: 1127, column: 37, scope: !2109)
!2111 = !DILocation(line: 1127, column: 17, scope: !2109)
!2112 = !DILocation(line: 1128, column: 21, scope: !2113)
!2113 = distinct !DILexicalBlock(scope: !2109, file: !54, line: 1128, column: 21)
!2114 = !DILocation(line: 1128, column: 29, scope: !2113)
!2115 = !DILocation(line: 1128, column: 27, scope: !2113, atomGroup: 16, atomRank: 2)
!2116 = !DILocation(line: 1128, column: 27, scope: !2113, atomGroup: 16, atomRank: 1)
!2117 = !DILocation(line: 1129, column: 21, scope: !2118)
!2118 = distinct !DILexicalBlock(scope: !2113, file: !54, line: 1128, column: 42)
!2119 = !DILocation(line: 1130, column: 17, scope: !2118)
!2120 = !DILocation(line: 1124, column: 45, scope: !2066, atomGroup: 382, atomRank: 2)
!2121 = !DILocation(line: 1126, column: 17, scope: !2105, atomGroup: 383, atomRank: 2)
!2122 = !DILocation(line: 1126, column: 17, scope: !2105, atomGroup: 383, atomRank: 1)
!2123 = !DILocation(line: 1128, column: 27, scope: !2113, atomGroup: 384, atomRank: 2)
!2124 = !DILocation(line: 1128, column: 27, scope: !2113, atomGroup: 384, atomRank: 1)
!2125 = !DILocation(line: 1134, column: 13, scope: !2126, atomGroup: 19, atomRank: 2)
!2126 = distinct !DILexicalBlock(scope: !2069, file: !54, line: 1133, column: 12)
!2127 = !DILocation(line: 1135, column: 13, scope: !2128)
!2128 = distinct !DILexicalBlock(scope: !2126, file: !54, line: 1135, column: 13)
!2129 = !DILocation(line: 1135, column: 13, scope: !2128, atomGroup: 20, atomRank: 2)
!2130 = !DILocation(line: 1135, column: 13, scope: !2128, atomGroup: 20, atomRank: 1)
!2131 = !DILocation(line: 1136, column: 37, scope: !2132)
!2132 = distinct !DILexicalBlock(scope: !2128, file: !54, line: 1135, column: 45)
!2133 = !DILocation(line: 1136, column: 33, scope: !2132)
!2134 = !DILocation(line: 1136, column: 13, scope: !2132)
!2135 = !DILocation(line: 1137, column: 17, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2132, file: !54, line: 1137, column: 17)
!2137 = !DILocation(line: 1137, column: 25, scope: !2136)
!2138 = !DILocation(line: 1137, column: 23, scope: !2136, atomGroup: 21, atomRank: 2)
!2139 = !DILocation(line: 1137, column: 23, scope: !2136, atomGroup: 21, atomRank: 1)
!2140 = !DILocation(line: 1138, column: 17, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2136, file: !54, line: 1137, column: 38)
!2142 = !DILocation(line: 1139, column: 13, scope: !2141)
!2143 = !DILocation(line: 1142, column: 1, scope: !2056)
!2144 = !DILocation(line: 1142, column: 1, scope: !2056, atomGroup: 22, atomRank: 1)
!2145 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !54, file: !54, line: 33, type: !2146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2146 = !DISubroutineType(types: !2147)
!2147 = !{!10}
!2148 = !DISubprogram(name: "DemoCam_IsActive", scope: !54, file: !54, line: 34, type: !2146, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2149 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !54, file: !54, line: 32, type: !2150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2150 = !DISubroutineType(types: !2151)
!2151 = !{!10, !2152}
!2152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!2153 = !DISubprogram(name: "Mtx_InverseRT", scope: !54, file: !54, line: 35, type: !1010, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2154 = distinct !DISubprogram(name: "GfxDepthFog_BuildClut", scope: !54, file: !54, line: 1150, type: !1341, scopeLine: 1150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2155, keyInstructions: true)
!2155 = !{!2156, !2157, !2158}
!2156 = !DILocalVariable(name: "clut", arg: 1, scope: !2154, file: !54, line: 1150, type: !1343)
!2157 = !DILocalVariable(name: "i", scope: !2154, file: !54, line: 1151, type: !10)
!2158 = !DILocalVariable(name: "n", scope: !2154, file: !54, line: 1152, type: !10)
!2159 = !DILocation(line: 0, scope: !2154)
!2160 = !DILocation(line: 1154, column: 5, scope: !2154, atomGroup: 389, atomRank: 1)
!2161 = !DILocation(line: 1155, column: 17, scope: !2162)
!2162 = distinct !DILexicalBlock(scope: !2163, file: !54, line: 1154, column: 31)
!2163 = distinct !DILexicalBlock(scope: !2154, file: !54, line: 1154, column: 5)
!2164 = !DILocation(line: 1155, column: 36, scope: !2162)
!2165 = !DILocation(line: 1155, column: 25, scope: !2162)
!2166 = !DILocation(line: 1155, column: 56, scope: !2162)
!2167 = !DILocation(line: 1155, column: 42, scope: !2162)
!2168 = !DILocation(line: 1155, column: 63, scope: !2162, atomGroup: 4, atomRank: 2)
!2169 = !DILocation(line: 1156, column: 9, scope: !2162)
!2170 = !DILocation(line: 1156, column: 21, scope: !2162, atomGroup: 5, atomRank: 1)
!2171 = !DILocation(line: 1157, column: 9, scope: !2162)
!2172 = !DILocation(line: 1157, column: 21, scope: !2162, atomGroup: 6, atomRank: 1)
!2173 = !DILocation(line: 1158, column: 9, scope: !2162)
!2174 = !DILocation(line: 1158, column: 21, scope: !2162, atomGroup: 7, atomRank: 1)
!2175 = !DILocation(line: 1159, column: 23, scope: !2162, atomGroup: 8, atomRank: 2)
!2176 = !DILocation(line: 1159, column: 9, scope: !2162)
!2177 = !DILocation(line: 1159, column: 21, scope: !2162, atomGroup: 8, atomRank: 1)
!2178 = !DILocation(line: 1154, column: 27, scope: !2163, atomGroup: 9, atomRank: 2)
!2179 = !DILocation(line: 1154, column: 19, scope: !2163, atomGroup: 2, atomRank: 1)
!2180 = !DILocation(line: 1154, column: 5, scope: !2154, atomGroup: 3, atomRank: 1)
!2181 = distinct !{!2181, !2182, !2183}
!2182 = !DILocation(line: 1154, column: 5, scope: !2154)
!2183 = !DILocation(line: 1160, column: 5, scope: !2154)
!2184 = !DILocation(line: 1161, column: 1, scope: !2154, atomGroup: 11, atomRank: 1)
!2185 = distinct !DISubprogram(name: "GfxPost_ShiftHighWord", scope: !54, file: !54, line: 1167, type: !2186, scopeLine: 1167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2188, keyInstructions: true)
!2186 = !DISubroutineType(types: !2187)
!2187 = !{null, !10, !10, !10}
!2188 = !{!2189, !2190, !2191, !2192, !2193, !2194, !2195, !2196, !2197, !2198, !2199}
!2189 = !DILocalVariable(name: "fbp", arg: 1, scope: !2185, file: !54, line: 1167, type: !10)
!2190 = !DILocalVariable(name: "tbp", arg: 2, scope: !2185, file: !54, line: 1167, type: !10)
!2191 = !DILocalVariable(name: "h", arg: 3, scope: !2185, file: !54, line: 1167, type: !10)
!2192 = !DILocalVariable(name: "q", scope: !2185, file: !54, line: 1168, type: !63)
!2193 = !DILocalVariable(name: "p", scope: !2185, file: !54, line: 1169, type: !85)
!2194 = !DILocalVariable(name: "tag", scope: !2185, file: !54, line: 1170, type: !85)
!2195 = !DILocalVariable(name: "i", scope: !2185, file: !54, line: 1171, type: !10)
!2196 = !DILocalVariable(name: "w", scope: !2185, file: !54, line: 1172, type: !10)
!2197 = !DILocalVariable(name: "tw", scope: !2185, file: !54, line: 1173, type: !10)
!2198 = !DILocalVariable(name: "n", scope: !2185, file: !54, line: 1174, type: !10)
!2199 = !DILocalVariable(name: "u", scope: !2200, file: !54, line: 1217, type: !10)
!2200 = distinct !DILexicalBlock(scope: !2201, file: !54, line: 1216, column: 32)
!2201 = distinct !DILexicalBlock(scope: !2185, file: !54, line: 1216, column: 5)
!2202 = distinct !DIAssignID()
!2203 = !DILocation(line: 0, scope: !2185)
!2204 = !DILocation(line: 1168, column: 5, scope: !2185)
!2205 = !DILocation(line: 1176, column: 9, scope: !2185, atomGroup: 3, atomRank: 3)
!2206 = !DILocation(line: 1176, column: 9, scope: !2185, atomGroup: 3, atomRank: 2)
!2207 = !DILocation(line: 1177, column: 10, scope: !2185, atomGroup: 4, atomRank: 1)
!2208 = !DILocation(line: 1178, column: 5, scope: !2185)
!2209 = !DILocation(line: 1178, column: 10, scope: !2185, atomGroup: 5, atomRank: 1)
!2210 = !DILocation(line: 1179, column: 7, scope: !2185, atomGroup: 6, atomRank: 2)
!2211 = !DILocation(line: 1180, column: 22, scope: !2185)
!2212 = !DILocation(line: 1180, column: 12, scope: !2185)
!2213 = !DILocation(line: 1180, column: 36, scope: !2185, atomGroup: 7, atomRank: 2)
!2214 = !DILocation(line: 1180, column: 10, scope: !2185, atomGroup: 7, atomRank: 1)
!2215 = !DILocation(line: 1181, column: 5, scope: !2185)
!2216 = !DILocation(line: 1181, column: 10, scope: !2185, atomGroup: 8, atomRank: 1)
!2217 = !DILocation(line: 1182, column: 7, scope: !2185, atomGroup: 9, atomRank: 2)
!2218 = !DILocation(line: 1183, column: 10, scope: !2185, atomGroup: 10, atomRank: 1)
!2219 = !DILocation(line: 1184, column: 5, scope: !2185)
!2220 = !DILocation(line: 1184, column: 10, scope: !2185, atomGroup: 11, atomRank: 1)
!2221 = !DILocation(line: 1185, column: 7, scope: !2185, atomGroup: 12, atomRank: 2)
!2222 = !DILocation(line: 1186, column: 21, scope: !2185)
!2223 = !DILocation(line: 1186, column: 13, scope: !2185)
!2224 = !DILocation(line: 1186, column: 26, scope: !2185)
!2225 = !DILocation(line: 1186, column: 33, scope: !2185, atomGroup: 13, atomRank: 2)
!2226 = !DILocation(line: 1186, column: 10, scope: !2185, atomGroup: 13, atomRank: 1)
!2227 = !DILocation(line: 1187, column: 5, scope: !2185)
!2228 = !DILocation(line: 1187, column: 10, scope: !2185, atomGroup: 14, atomRank: 1)
!2229 = !DILocation(line: 1188, column: 7, scope: !2185, atomGroup: 15, atomRank: 2)
!2230 = !DILocation(line: 1189, column: 10, scope: !2185, atomGroup: 16, atomRank: 1)
!2231 = !DILocation(line: 1190, column: 5, scope: !2185)
!2232 = !DILocation(line: 1190, column: 10, scope: !2185, atomGroup: 17, atomRank: 1)
!2233 = !DILocation(line: 1191, column: 7, scope: !2185, atomGroup: 18, atomRank: 2)
!2234 = !DILocation(line: 1192, column: 10, scope: !2185, atomGroup: 19, atomRank: 1)
!2235 = !DILocation(line: 1193, column: 5, scope: !2185)
!2236 = !DILocation(line: 1193, column: 10, scope: !2185, atomGroup: 20, atomRank: 1)
!2237 = !DILocation(line: 1194, column: 7, scope: !2185, atomGroup: 21, atomRank: 2)
!2238 = !DILocation(line: 1195, column: 10, scope: !2185, atomGroup: 22, atomRank: 1)
!2239 = !DILocation(line: 1196, column: 5, scope: !2185)
!2240 = !DILocation(line: 1196, column: 10, scope: !2185, atomGroup: 23, atomRank: 1)
!2241 = !DILocation(line: 1197, column: 7, scope: !2185, atomGroup: 24, atomRank: 2)
!2242 = !DILocation(line: 1198, column: 22, scope: !2185)
!2243 = !DILocation(line: 1198, column: 12, scope: !2185)
!2244 = !DILocation(line: 1198, column: 36, scope: !2185, atomGroup: 25, atomRank: 2)
!2245 = !DILocation(line: 1198, column: 10, scope: !2185, atomGroup: 25, atomRank: 1)
!2246 = !DILocation(line: 1199, column: 5, scope: !2185)
!2247 = !DILocation(line: 1199, column: 10, scope: !2185, atomGroup: 26, atomRank: 1)
!2248 = !DILocation(line: 1200, column: 7, scope: !2185, atomGroup: 27, atomRank: 2)
!2249 = !DILocation(line: 1201, column: 10, scope: !2185, atomGroup: 28, atomRank: 1)
!2250 = !DILocation(line: 1202, column: 5, scope: !2185)
!2251 = !DILocation(line: 1202, column: 10, scope: !2185, atomGroup: 29, atomRank: 1)
!2252 = !DILocation(line: 1203, column: 7, scope: !2185, atomGroup: 30, atomRank: 2)
!2253 = !DILocation(line: 1204, column: 10, scope: !2185, atomGroup: 31, atomRank: 1)
!2254 = !DILocation(line: 1205, column: 5, scope: !2185)
!2255 = !DILocation(line: 1205, column: 10, scope: !2185, atomGroup: 32, atomRank: 1)
!2256 = !DILocation(line: 1206, column: 7, scope: !2185, atomGroup: 33, atomRank: 2)
!2257 = !DILocation(line: 1207, column: 10, scope: !2185, atomGroup: 34, atomRank: 1)
!2258 = !DILocation(line: 1208, column: 5, scope: !2185)
!2259 = !DILocation(line: 1208, column: 10, scope: !2185, atomGroup: 35, atomRank: 1)
!2260 = !DILocation(line: 1209, column: 7, scope: !2185, atomGroup: 36, atomRank: 2)
!2261 = !DILocation(line: 1210, column: 10, scope: !2185, atomGroup: 37, atomRank: 1)
!2262 = !DILocation(line: 1211, column: 5, scope: !2185)
!2263 = !DILocation(line: 1211, column: 10, scope: !2185, atomGroup: 38, atomRank: 1)
!2264 = !DILocation(line: 1215, column: 7, scope: !2185, atomGroup: 42, atomRank: 2)
!2265 = !DILocation(line: 1216, column: 5, scope: !2185, atomGroup: 391, atomRank: 1)
!2266 = !DILocation(line: 1217, column: 25, scope: !2200, atomGroup: 46, atomRank: 2)
!2267 = !DILocation(line: 0, scope: !2200)
!2268 = !DILocation(line: 1219, column: 43, scope: !2200)
!2269 = !DILocation(line: 1219, column: 53, scope: !2200)
!2270 = !DILocation(line: 1219, column: 9, scope: !2200)
!2271 = !DILocation(line: 1220, column: 23, scope: !2200)
!2272 = !DILocation(line: 1220, column: 16, scope: !2200)
!2273 = !DILocation(line: 1220, column: 36, scope: !2200)
!2274 = !DILocation(line: 1220, column: 29, scope: !2200)
!2275 = !DILocation(line: 1220, column: 39, scope: !2200)
!2276 = !DILocation(line: 1220, column: 26, scope: !2200, atomGroup: 47, atomRank: 2)
!2277 = !DILocation(line: 1220, column: 14, scope: !2200, atomGroup: 47, atomRank: 1)
!2278 = !DILocation(line: 1221, column: 23, scope: !2200)
!2279 = !DILocation(line: 1221, column: 16, scope: !2200)
!2280 = !DILocation(line: 1221, column: 36, scope: !2200)
!2281 = !DILocation(line: 1221, column: 29, scope: !2200)
!2282 = !DILocation(line: 1221, column: 39, scope: !2200)
!2283 = !DILocation(line: 1221, column: 26, scope: !2200, atomGroup: 48, atomRank: 2)
!2284 = !DILocation(line: 1221, column: 9, scope: !2200)
!2285 = !DILocation(line: 1221, column: 14, scope: !2200, atomGroup: 48, atomRank: 1)
!2286 = !DILocation(line: 1222, column: 11, scope: !2200, atomGroup: 49, atomRank: 2)
!2287 = !DILocation(line: 1223, column: 23, scope: !2200)
!2288 = !DILocation(line: 1223, column: 16, scope: !2200)
!2289 = !DILocation(line: 1223, column: 36, scope: !2200)
!2290 = !DILocation(line: 1223, column: 29, scope: !2200)
!2291 = !DILocation(line: 1223, column: 39, scope: !2200)
!2292 = !DILocation(line: 1223, column: 26, scope: !2200, atomGroup: 50, atomRank: 2)
!2293 = !DILocation(line: 1223, column: 14, scope: !2200, atomGroup: 50, atomRank: 1)
!2294 = !DILocation(line: 1224, column: 23, scope: !2200)
!2295 = !DILocation(line: 1224, column: 16, scope: !2200)
!2296 = !DILocation(line: 1224, column: 36, scope: !2200)
!2297 = !DILocation(line: 1224, column: 29, scope: !2200)
!2298 = !DILocation(line: 1224, column: 39, scope: !2200)
!2299 = !DILocation(line: 1224, column: 26, scope: !2200, atomGroup: 51, atomRank: 2)
!2300 = !DILocation(line: 1224, column: 9, scope: !2200)
!2301 = !DILocation(line: 1224, column: 14, scope: !2200, atomGroup: 51, atomRank: 1)
!2302 = !DILocation(line: 1225, column: 11, scope: !2200, atomGroup: 52, atomRank: 2)
!2303 = !DILocation(line: 1216, column: 26, scope: !2201, atomGroup: 53, atomRank: 2)
!2304 = !DILocation(line: 1216, column: 19, scope: !2201, atomGroup: 44, atomRank: 1)
!2305 = !DILocation(line: 1216, column: 5, scope: !2185, atomGroup: 45, atomRank: 1)
!2306 = distinct !{!2306, !2307, !2308}
!2307 = !DILocation(line: 1216, column: 5, scope: !2185)
!2308 = !DILocation(line: 1226, column: 5, scope: !2185)
!2309 = !DILocation(line: 1212, column: 7, scope: !2185, atomGroup: 39, atomRank: 2)
!2310 = !DILocation(line: 1227, column: 12, scope: !2185, atomGroup: 55, atomRank: 1)
!2311 = !DILocation(line: 1228, column: 5, scope: !2185)
!2312 = !DILocation(line: 1228, column: 12, scope: !2185, atomGroup: 56, atomRank: 1)
!2313 = !DILocation(line: 1229, column: 10, scope: !2185, atomGroup: 57, atomRank: 1)
!2314 = !DILocation(line: 1230, column: 5, scope: !2185)
!2315 = !DILocation(line: 1230, column: 10, scope: !2185, atomGroup: 58, atomRank: 1)
!2316 = !DILocation(line: 1231, column: 7, scope: !2185, atomGroup: 59, atomRank: 2)
!2317 = !DILocation(line: 1232, column: 10, scope: !2185, atomGroup: 60, atomRank: 1)
!2318 = !DILocation(line: 1233, column: 5, scope: !2185)
!2319 = !DILocation(line: 1233, column: 10, scope: !2185, atomGroup: 61, atomRank: 1)
!2320 = !DILocation(line: 1234, column: 7, scope: !2185, atomGroup: 62, atomRank: 2)
!2321 = !DILocation(line: 1235, column: 10, scope: !2185, atomGroup: 63, atomRank: 1)
!2322 = !DILocation(line: 1236, column: 5, scope: !2185)
!2323 = !DILocation(line: 1236, column: 10, scope: !2185, atomGroup: 64, atomRank: 1)
!2324 = !DILocation(line: 1237, column: 7, scope: !2185, atomGroup: 65, atomRank: 2)
!2325 = !DILocation(line: 1238, column: 19, scope: !2185)
!2326 = !DILocation(line: 1238, column: 5, scope: !2185)
!2327 = !DILocation(line: 1239, column: 1, scope: !2185)
!2328 = !DILocation(line: 1239, column: 1, scope: !2185, atomGroup: 66, atomRank: 1)
!2329 = distinct !DISubprogram(name: "GfxDepthFog_Init", scope: !54, file: !54, line: 1242, type: !2330, scopeLine: 1242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2332, keyInstructions: true)
!2330 = !DISubroutineType(types: !2331)
!2331 = !{null, !1482}
!2332 = !{!2333}
!2333 = !DILocalVariable(name: "cbp", arg: 1, scope: !2329, file: !54, line: 1242, type: !1482)
!2334 = !DILocation(line: 0, scope: !2329)
!2335 = !DILocation(line: 1243, column: 5, scope: !2329)
!2336 = !DILocation(line: 1244, column: 5, scope: !2329)
!2337 = !DILocation(line: 1245, column: 40, scope: !2329)
!2338 = !DILocation(line: 1245, column: 27, scope: !2329)
!2339 = !DILocation(line: 0, scope: !2154, inlinedAt: !2340)
!2340 = distinct !DILocation(line: 1245, column: 5, scope: !2329)
!2341 = !DILocation(line: 1154, column: 5, scope: !2154, inlinedAt: !2340, atomGroup: 389, atomRank: 1)
!2342 = !DILocation(line: 1155, column: 17, scope: !2162, inlinedAt: !2340)
!2343 = !DILocation(line: 1155, column: 36, scope: !2162, inlinedAt: !2340)
!2344 = !DILocation(line: 1155, column: 25, scope: !2162, inlinedAt: !2340)
!2345 = !DILocation(line: 1155, column: 56, scope: !2162, inlinedAt: !2340)
!2346 = !DILocation(line: 1155, column: 42, scope: !2162, inlinedAt: !2340)
!2347 = !DILocation(line: 1155, column: 63, scope: !2162, inlinedAt: !2340, atomGroup: 4, atomRank: 2)
!2348 = !DILocation(line: 1156, column: 9, scope: !2162, inlinedAt: !2340)
!2349 = !DILocation(line: 1156, column: 21, scope: !2162, inlinedAt: !2340, atomGroup: 5, atomRank: 1)
!2350 = !DILocation(line: 1157, column: 9, scope: !2162, inlinedAt: !2340)
!2351 = !DILocation(line: 1157, column: 21, scope: !2162, inlinedAt: !2340, atomGroup: 6, atomRank: 1)
!2352 = !DILocation(line: 1158, column: 9, scope: !2162, inlinedAt: !2340)
!2353 = !DILocation(line: 1158, column: 21, scope: !2162, inlinedAt: !2340, atomGroup: 7, atomRank: 1)
!2354 = !DILocation(line: 1159, column: 23, scope: !2162, inlinedAt: !2340, atomGroup: 8, atomRank: 2)
!2355 = !DILocation(line: 1159, column: 9, scope: !2162, inlinedAt: !2340)
!2356 = !DILocation(line: 1159, column: 21, scope: !2162, inlinedAt: !2340, atomGroup: 8, atomRank: 1)
!2357 = !DILocation(line: 1154, column: 27, scope: !2163, inlinedAt: !2340, atomGroup: 9, atomRank: 2)
!2358 = !DILocation(line: 1154, column: 19, scope: !2163, inlinedAt: !2340, atomGroup: 2, atomRank: 1)
!2359 = !DILocation(line: 1154, column: 5, scope: !2154, inlinedAt: !2340, atomGroup: 3, atomRank: 1)
!2360 = distinct !{!2360, !2361, !2362}
!2361 = !DILocation(line: 1154, column: 5, scope: !2154, inlinedAt: !2340)
!2362 = !DILocation(line: 1160, column: 5, scope: !2154, inlinedAt: !2340)
!2363 = !DILocation(line: 1246, column: 1, scope: !2329, atomGroup: 1, atomRank: 1)
!2364 = distinct !DISubprogram(name: "GfxDepthFog_Draw", scope: !54, file: !54, line: 1250, type: !213, scopeLine: 1250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2365 = !DILocation(line: 1251, column: 5, scope: !2364)
!2366 = !DILocation(line: 1252, column: 5, scope: !2364)
!2367 = !DILocation(line: 1253, column: 5, scope: !2364)
!2368 = !DILocation(line: 1254, column: 33, scope: !2364)
!2369 = !DILocation(line: 1254, column: 39, scope: !2364)
!2370 = !DILocation(line: 1254, column: 27, scope: !2364)
!2371 = !DILocation(line: 1254, column: 5, scope: !2364)
!2372 = !DILocation(line: 1255, column: 5, scope: !2364)
!2373 = !DILocation(line: 1256, column: 5, scope: !2364)
!2374 = !DILocation(line: 1257, column: 36, scope: !2364)
!2375 = !DILocation(line: 1257, column: 42, scope: !2364)
!2376 = !DILocation(line: 1257, column: 30, scope: !2364)
!2377 = !DILocation(line: 1257, column: 85, scope: !2364)
!2378 = !DILocation(line: 1257, column: 72, scope: !2364)
!2379 = !DILocation(line: 1257, column: 5, scope: !2364)
!2380 = !DILocation(line: 1258, column: 24, scope: !2364)
!2381 = !DILocation(line: 1258, column: 30, scope: !2364)
!2382 = !DILocation(line: 1258, column: 18, scope: !2364)
!2383 = !DILocation(line: 1258, column: 5, scope: !2364)
!2384 = !DILocation(line: 1259, column: 1, scope: !2364, atomGroup: 1, atomRank: 1)
!2385 = !DISubprogram(name: "Dma_AddFrame", scope: !199, file: !199, line: 147, type: !2186, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2386 = !DISubprogram(name: "Dma_AddFillRect", scope: !199, file: !199, line: 158, type: !2387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2387 = !DISubroutineType(types: !2388)
!2388 = !{null, !10, !10, !10, !10, !6}
!2389 = distinct !DISubprogram(name: "GfxDepthFog_Stub109928", scope: !54, file: !54, line: 1262, type: !213, scopeLine: 1262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2390 = !DILocation(line: 1263, column: 1, scope: !2389, atomGroup: 1, atomRank: 1)
!2391 = distinct !DISubprogram(name: "GfxDepthFog_Stub109930", scope: !54, file: !54, line: 1266, type: !213, scopeLine: 1266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!2392 = !DILocation(line: 1267, column: 1, scope: !2391, atomGroup: 1, atomRank: 1)
