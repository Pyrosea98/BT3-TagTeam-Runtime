; ModuleID = '/src/src/battle/btl_cam.c'
source_filename = "/src/src/battle/btl_cam.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlCamView = type { %struct.View, %struct.Vec4, %struct.Vec4, i32, i32, i32, i32 }
%struct.View = type { %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, i32, i32, i32, i32, %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.Vec4 = type { float, float, float, float }
%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.anon = type { %struct.Vec4, %struct.Vec4, float }

@gBtlCamView = external local_unnamed_addr global i32, align 4
@gBtlCam = external local_unnamed_addr global i32, align 4
@Port_QuarterProject.tmp = internal global %struct.BtlCamView zeroinitializer, align 16, !dbg !0
@gPortViewPass = common dso_local local_unnamed_addr global i32 0, align 4, !dbg !143
@sPortViewObj = internal unnamed_addr global [2 x i32] [i32 -1, i32 -1], align 4, !dbg !160
@gPortExtraObjs = external local_unnamed_addr global i32, align 4
@BtlCam_UpdateView.trace = internal unnamed_addr global i32 -1, align 4, !dbg !42
@BtlCam_UpdateView.ticks = internal unnamed_addr global [2 x i32] zeroinitializer, align 4, !dbg !114
@.str = private unnamed_addr constant [21 x i8] c"BT3_STORY_CAMERA_LOG\00", align 1, !dbg !119
@.str.1 = private unnamed_addr constant [19 x i8] c"story view subject\00", align 1, !dbg !125
@.str.2 = private unnamed_addr constant [20 x i8] c"story view position\00", align 1, !dbg !130
@D_002FF280 = external local_unnamed_addr global [2 x i32], align 4
@BtlCam_ApplyView.impact = internal global %struct.View zeroinitializer, align 16, !dbg !135
@gDemoCam = external local_unnamed_addr global i32, align 4
@gDbgCamView = external global %struct.View, align 16
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gDbgCamLocked = external local_unnamed_addr global i32, align 4
@sModHudCameraMask = internal unnamed_addr global i32 0, align 4, !dbg !151
@sModHudCameraCount = internal unnamed_addr global i32 0, align 4, !dbg !149
@sModHudMatrices = internal global [4 x %struct.Mtx44] zeroinitializer, align 16, !dbg !145
@sPortQuadAspect = internal unnamed_addr global i32 -1, align 4, !dbg !153
@sPortQuad = internal global [5 x %struct.View] zeroinitializer, align 16, !dbg !155

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @View_BuildProjection(ptr noundef %0) local_unnamed_addr #0 !dbg !182 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !200
    #dbg_assign(i1 poison, !188, !DIExpression(), !200, ptr %2, !DIExpression(), !201)
    #dbg_value(ptr %0, !187, !DIExpression(), !201)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !202
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !203
  %4 = load float, ptr %3, align 4, !dbg !203
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !204
  %6 = load float, ptr %5, align 16, !dbg !204
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !205
  %8 = load float, ptr %7, align 8, !dbg !205
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !206
  %10 = load float, ptr %9, align 4, !dbg !206
  %11 = fmul float %8, %10, !dbg !207
  %12 = fmul float %4, %6, !dbg !208
  %13 = fsub float %11, %12, !dbg !208
  %14 = fsub float %10, %6, !dbg !209
  %15 = fdiv float %13, %14, !dbg !210
    #dbg_value(float %15, !190, !DIExpression(), !201)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !211
  %17 = load float, ptr %16, align 16, !dbg !212
  %18 = fmul float %6, %17, !dbg !213
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !214
  %20 = load float, ptr %19, align 4, !dbg !214
  %21 = fdiv float %18, %20, !dbg !215
    #dbg_value(float %21, !191, !DIExpression(), !201)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 532, !dbg !216
  %23 = load float, ptr %22, align 4, !dbg !216
  %24 = fmul float %6, %23, !dbg !217
  %25 = fdiv float %24, %20, !dbg !218
    #dbg_value(float %25, !192, !DIExpression(), !201)
  %26 = fmul float %6, %10, !dbg !219
  %27 = fsub float %4, %8, !dbg !220
  %28 = fmul float %27, %26, !dbg !221
  %29 = fdiv float %28, %14, !dbg !222
    #dbg_value(float %29, !189, !DIExpression(), !201)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !223
  %31 = load float, ptr %30, align 16, !dbg !223
  %32 = fadd float %31, -2.048000e+03, !dbg !224
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !225
  %34 = load float, ptr %33, align 8, !dbg !225
  %35 = fmul float %17, %34, !dbg !226
  %36 = fdiv float %32, %35, !dbg !227
    #dbg_value(float %36, !193, !DIExpression(), !201)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !228
  %38 = load float, ptr %37, align 4, !dbg !228
  %39 = fadd float %38, -2.048000e+03, !dbg !229
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 572, !dbg !230
  %41 = load float, ptr %40, align 4, !dbg !230
  %42 = fmul float %23, %41, !dbg !231
  %43 = fdiv float %39, %42, !dbg !232
    #dbg_value(float %43, !194, !DIExpression(), !201)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !233
  tail call void @Mtx_StoreIdentity(ptr noundef nonnull %44) #12, !dbg !234
  %45 = load float, ptr %19, align 4, !dbg !235
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !236
  %47 = load float, ptr %46, align 8, !dbg !236
  %48 = fmul float %45, %47, !dbg !237
  store float %48, ptr %44, align 16, !dbg !238
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !239
  store float %48, ptr %49, align 4, !dbg !240
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !241
  store float 0.000000e+00, ptr %50, align 8, !dbg !242
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !243
  store float 1.000000e+00, ptr %51, align 8, !dbg !244
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !245
  store float 1.000000e+00, ptr %52, align 4, !dbg !246
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !247
  store float 0.000000e+00, ptr %53, align 4, !dbg !248
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #12, !dbg !249
  %54 = load float, ptr %33, align 8, !dbg !250
  store float %54, ptr %2, align 4, !dbg !251, !DIAssignID !252
    #dbg_assign(float %54, !188, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !252, ptr %2, !DIExpression(), !201)
  %55 = load float, ptr %40, align 4, !dbg !253
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !254
  store float %55, ptr %56, align 4, !dbg !255, !DIAssignID !256
    #dbg_assign(float %55, !188, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !256, ptr %56, !DIExpression(), !201)
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !257
  store float %29, ptr %57, align 4, !dbg !258, !DIAssignID !259
    #dbg_assign(float %29, !188, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !259, ptr %57, !DIExpression(), !201)
  %58 = load float, ptr %30, align 16, !dbg !260
  %59 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !261
  store float %58, ptr %59, align 4, !dbg !262, !DIAssignID !263
    #dbg_assign(float %58, !188, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !263, ptr %59, !DIExpression(), !201)
  %60 = load float, ptr %37, align 4, !dbg !264
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !265
  store float %60, ptr %61, align 4, !dbg !266, !DIAssignID !267
    #dbg_assign(float %60, !188, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !267, ptr %61, !DIExpression(), !201)
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !268
  store float %15, ptr %62, align 4, !dbg !269, !DIAssignID !270
    #dbg_assign(float %15, !188, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !270, ptr %62, !DIExpression(), !201)
  call void @Mtx_Mul(ptr noundef nonnull %44, ptr noundef nonnull %2, ptr noundef nonnull %44) #12, !dbg !271
  %63 = load float, ptr %5, align 16, !dbg !272
  %64 = load float, ptr %19, align 4, !dbg !273
  %65 = fdiv float %63, %64, !dbg !274
    #dbg_value(float %65, !199, !DIExpression(), !201)
  %66 = load float, ptr %30, align 16, !dbg !275
  %67 = fadd float %66, -2.048000e+03, !dbg !276
  %68 = fsub float -2.560000e+02, %67, !dbg !277
  %69 = load float, ptr %33, align 8, !dbg !278
  %70 = fdiv float %68, %69, !dbg !279
  %71 = fmul float %65, %70, !dbg !280
    #dbg_value(float %71, !195, !DIExpression(), !201)
  %72 = fsub float 2.560000e+02, %67, !dbg !281
  %73 = fdiv float %72, %69, !dbg !282
  %74 = fmul float %65, %73, !dbg !283
    #dbg_value(float %74, !196, !DIExpression(), !201)
  %75 = load float, ptr %37, align 4, !dbg !284
  %76 = fadd float %75, -2.048000e+03, !dbg !285
  %77 = fsub float -2.240000e+02, %76, !dbg !286
  %78 = load float, ptr %40, align 4, !dbg !287
  %79 = fdiv float %77, %78, !dbg !288
  %80 = fneg float %65, !dbg !289
  %81 = fmul float %79, %80, !dbg !290
    #dbg_value(float %81, !198, !DIExpression(), !201)
  %82 = fsub float 2.240000e+02, %76, !dbg !291
  %83 = fdiv float %82, %78, !dbg !292
  %84 = fmul float %83, %80, !dbg !293
    #dbg_value(float %84, !197, !DIExpression(), !201)
  %85 = fsub float %74, %71, !dbg !294
  %86 = fdiv float 1.000000e+00, %85, !dbg !295
    #dbg_value(float %86, !199, !DIExpression(), !201)
  %87 = fmul float %63, 2.000000e+00, !dbg !296
  %88 = fmul float %87, %86, !dbg !297
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 448, !dbg !298
  store float %88, ptr %89, align 16, !dbg !299
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 452, !dbg !300
  store float 0.000000e+00, ptr %90, align 4, !dbg !301
  %91 = fadd float %74, %71, !dbg !302
  %92 = fmul float %91, %86, !dbg !303
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 456, !dbg !304
  store float %92, ptr %93, align 8, !dbg !305
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 460, !dbg !306
  store float 0.000000e+00, ptr %94, align 4, !dbg !307
  %95 = fsub float %81, %84, !dbg !308
  %96 = fdiv float 1.000000e+00, %95, !dbg !309
    #dbg_value(float %96, !199, !DIExpression(), !201)
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 464, !dbg !310
  store float 0.000000e+00, ptr %97, align 16, !dbg !311
  %98 = fmul float %87, %96, !dbg !312
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 468, !dbg !313
  store float %98, ptr %99, align 4, !dbg !314
  %100 = fadd float %81, %84, !dbg !315
  %101 = fmul float %100, %96, !dbg !316
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 472, !dbg !317
  store float %101, ptr %102, align 8, !dbg !318
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 476, !dbg !319
  store float 0.000000e+00, ptr %103, align 4, !dbg !320
  %104 = load float, ptr %9, align 4, !dbg !321
  %105 = fsub float %104, %63, !dbg !322
  %106 = fdiv float 1.000000e+00, %105, !dbg !323
    #dbg_value(float %106, !199, !DIExpression(), !201)
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !324
  store float 0.000000e+00, ptr %107, align 16, !dbg !325
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 484, !dbg !326
  store float 0.000000e+00, ptr %108, align 4, !dbg !327
  %109 = fneg float %63, !dbg !328
  %110 = fmul float %106, %109, !dbg !329
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 488, !dbg !330
  store float %110, ptr %111, align 8, !dbg !331
  %112 = fmul float %104, %109, !dbg !332
  %113 = fmul float %112, %106, !dbg !333
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 492, !dbg !334
  store float %113, ptr %114, align 4, !dbg !335
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 496, !dbg !336
  store float 0.000000e+00, ptr %115, align 16, !dbg !337
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 500, !dbg !338
  store float 0.000000e+00, ptr %116, align 4, !dbg !339
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 504, !dbg !340
  store float -1.000000e+00, ptr %117, align 8, !dbg !341
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 508, !dbg !342
  store float 0.000000e+00, ptr %118, align 4, !dbg !343
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !344
  call void @Mtx_StoreIdentity(ptr noundef nonnull %119) #12, !dbg !345
  %120 = load float, ptr %5, align 16, !dbg !346
  %121 = fmul float %120, 2.000000e+00, !dbg !347
  %122 = fmul float %21, 2.000000e+00, !dbg !348
  %123 = fdiv float %121, %122, !dbg !349
  %124 = load float, ptr %46, align 8, !dbg !350
  %125 = fmul float %124, %123, !dbg !351
  store float %125, ptr %119, align 16, !dbg !352
  %126 = fmul float %25, 2.000000e+00, !dbg !353
  %127 = fdiv float %121, %126, !dbg !354
  %128 = fmul float %124, %127, !dbg !355
  %129 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !356
  store float %128, ptr %129, align 4, !dbg !357
  %130 = load float, ptr %9, align 4, !dbg !358
  %131 = fadd float %120, %130, !dbg !359
  %132 = fsub float %130, %120, !dbg !360
  %133 = fdiv float %131, %132, !dbg !361
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !362
  store float %133, ptr %134, align 8, !dbg !363
  %135 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !364
  store float 1.000000e+00, ptr %135, align 4, !dbg !365
  %136 = fmul float %120, %130, !dbg !366
  %137 = fmul float %136, -2.000000e+00, !dbg !367
  %138 = fdiv float %137, %132, !dbg !368
  %139 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !369
  store float %138, ptr %139, align 8, !dbg !370
  %140 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !371
  store float 0.000000e+00, ptr %140, align 4, !dbg !372
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #12, !dbg !373
  store float %36, ptr %59, align 4, !dbg !374, !DIAssignID !375
    #dbg_assign(float %36, !188, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !375, ptr %59, !DIExpression(), !201)
  store float %43, ptr %61, align 4, !dbg !376, !DIAssignID !377
    #dbg_assign(float %43, !188, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !377, ptr %61, !DIExpression(), !201)
  call void @Mtx_Mul(ptr noundef nonnull %119, ptr noundef nonnull %2, ptr noundef nonnull %119) #12, !dbg !378
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !379
  call void @Mtx_StoreIdentity(ptr noundef nonnull %141) #12, !dbg !380
  %142 = load float, ptr %19, align 4, !dbg !381
  %143 = load float, ptr %33, align 8, !dbg !382
  %144 = fmul float %142, %143, !dbg !383
  %145 = fmul float %21, %144, !dbg !384
  %146 = load float, ptr %5, align 16, !dbg !385
  %147 = fdiv float %145, %146, !dbg !386
  store float %147, ptr %141, align 16, !dbg !387
  %148 = load float, ptr %40, align 4, !dbg !388
  %149 = fmul float %142, %148, !dbg !389
  %150 = fmul float %25, %149, !dbg !390
  %151 = fdiv float %150, %146, !dbg !391
  %152 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !392
  store float %151, ptr %152, align 4, !dbg !393
  %153 = load float, ptr %7, align 8, !dbg !394
  %154 = load float, ptr %3, align 4, !dbg !395
  %155 = fsub float %153, %154, !dbg !396
  %156 = fmul float %155, 5.000000e-01, !dbg !397
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !398
  store float %156, ptr %157, align 8, !dbg !399
  %158 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !400
  store float 2.048000e+03, ptr %158, align 16, !dbg !401
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !402
  store float 2.048000e+03, ptr %159, align 4, !dbg !403
  %160 = fadd float %153, %154, !dbg !404
  %161 = fmul float %160, 5.000000e-01, !dbg !405
  %162 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !406
  store float %161, ptr %162, align 8, !dbg !407
  %163 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !408
  store float 1.000000e+00, ptr %163, align 4, !dbg !409
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !410
  ret void, !dbg !411
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !412 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @View_SetProjection(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11) local_unnamed_addr #0 !dbg !419 {
    #dbg_value(ptr %0, !423, !DIExpression(), !439)
    #dbg_value(ptr %1, !424, !DIExpression(), !439)
    #dbg_value(float %2, !425, !DIExpression(), !439)
    #dbg_value(float %3, !426, !DIExpression(), !439)
    #dbg_value(float %4, !427, !DIExpression(), !439)
    #dbg_value(float %5, !428, !DIExpression(), !439)
    #dbg_value(float %6, !429, !DIExpression(), !439)
    #dbg_value(float %7, !430, !DIExpression(), !439)
    #dbg_value(float %8, !431, !DIExpression(), !439)
    #dbg_value(float %9, !432, !DIExpression(), !439)
    #dbg_value(float %10, !433, !DIExpression(), !439)
    #dbg_value(float %11, !434, !DIExpression(), !439)
  %13 = tail call float @Port_WideFactor() #12, !dbg !440
  %14 = fmul float %4, %13, !dbg !441
    #dbg_value(float %14, !427, !DIExpression(), !439)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !442
  tail call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %1) #12, !dbg !443
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !444
  store float %2, ptr %16, align 4, !dbg !445
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !446
  store float %5, ptr %17, align 16, !dbg !447
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !448
  store float %6, ptr %18, align 4, !dbg !449
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !450
  store float %7, ptr %19, align 8, !dbg !451
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !452
  store float %8, ptr %20, align 4, !dbg !453
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !454
  store float %9, ptr %21, align 16, !dbg !455
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !456
  store float %10, ptr %22, align 4, !dbg !457
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !458
  store float %11, ptr %23, align 8, !dbg !459
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !460
  store float %3, ptr %24, align 8, !dbg !461
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 572, !dbg !462
  store float %14, ptr %25, align 4, !dbg !463
  %26 = fcmp ogt float %3, 1.000000e+00, !dbg !464
  br i1 %26, label %27, label %29, !dbg !466

27:                                               ; preds = %12
  store float 1.000000e+00, ptr %24, align 8, !dbg !467
  %28 = fdiv float %14, %3, !dbg !469
  store float %28, ptr %25, align 4, !dbg !470
  br label %29, !dbg !471

29:                                               ; preds = %27, %12
  %30 = phi float [ 1.000000e+00, %27 ], [ %3, %12 ]
  %31 = phi float [ %28, %27 ], [ %14, %12 ], !dbg !472
  %32 = fcmp ogt float %31, 1.000000e+00, !dbg !473
  br i1 %32, label %33, label %35, !dbg !474

33:                                               ; preds = %29
    #dbg_value(float %31, !435, !DIExpression(), !475)
    #dbg_value(float %30, !438, !DIExpression(), !475)
  store float 1.000000e+00, ptr %25, align 4, !dbg !476
  %34 = fdiv float %30, %31, !dbg !477
  store float %34, ptr %24, align 8, !dbg !478
  br label %35, !dbg !479

35:                                               ; preds = %33, %29
  tail call void @View_BuildProjection(ptr noundef nonnull %0) #13, !dbg !480
  ret void, !dbg !481
}

; Function Attrs: noimplicitfloat
declare !dbg !482 dso_local float @Port_WideFactor() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !485 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @View_UpdateMatrices(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !488 {
    #dbg_value(ptr %0, !492, !DIExpression(), !499)
    #dbg_value(ptr %1, !493, !DIExpression(), !499)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 560, !dbg !500
  %4 = load float, ptr %3, align 16, !dbg !500
  %5 = tail call float @Port_WideFactor() #12, !dbg !501
    #dbg_value(float poison, !494, !DIExpression(), !502)
    #dbg_value(float 1.000000e+00, !496, !DIExpression(), !502)
  %6 = load float, ptr %3, align 16, !dbg !503
  %7 = fcmp ogt float %6, 0.000000e+00, !dbg !505
  br i1 %7, label %8, label %26, !dbg !506

8:                                                ; preds = %2
  %9 = fmul float %4, %5, !dbg !507
    #dbg_value(float %9, !494, !DIExpression(), !502)
  %10 = fcmp ogt float %9, 1.000000e+00, !dbg !508
  %11 = fdiv float 1.000000e+00, %9, !dbg !511
  %12 = select i1 %10, float %11, float 1.000000e+00, !dbg !511
  %13 = select i1 %10, float 1.000000e+00, float %9, !dbg !511
    #dbg_value(float %13, !494, !DIExpression(), !502)
    #dbg_value(float %12, !496, !DIExpression(), !502)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !512
  %15 = load float, ptr %14, align 8, !dbg !512
  %16 = fsub float %15, %12, !dbg !513
    #dbg_value(float %16, !497, !DIExpression(), !502)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 572, !dbg !514
  %18 = load float, ptr %17, align 4, !dbg !514
  %19 = fsub float %18, %13, !dbg !515
    #dbg_value(float %19, !498, !DIExpression(), !502)
  %20 = tail call float @llvm.fabs.f32(float %16), !dbg !516
  %21 = fcmp ogt float %20, 0x3F40624DC0000000, !dbg !516
  %22 = tail call float @llvm.fabs.f32(float %19), !dbg !516
  %23 = fcmp ogt float %22, 0x3F40624DC0000000, !dbg !516
  %24 = select i1 %21, i1 true, i1 %23, !dbg !516
  br i1 %24, label %25, label %26, !dbg !516

25:                                               ; preds = %8
  store float %12, ptr %14, align 8, !dbg !518
  store float %13, ptr %17, align 4, !dbg !520
  tail call void @View_BuildProjection(ptr noundef nonnull %0) #13, !dbg !521
  br label %26, !dbg !522

26:                                               ; preds = %25, %8, %2
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !523
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !524
  tail call void @Vu0Screen_SetMulMtx(ptr noundef nonnull %27, ptr noundef nonnull %28) #12, !dbg !525
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !526
  tail call void @Vu0Screen_StoreMtx(ptr noundef nonnull %29) #12, !dbg !527
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !528
  tail call void @Vu0Clip_SetMulMtx(ptr noundef nonnull %30, ptr noundef nonnull %28) #12, !dbg !529
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !530
  tail call void @Vu0Clip_StoreMtx(ptr noundef nonnull %31) #12, !dbg !531
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 544, !dbg !532
  tail call void @Vec4_Copy(ptr noundef nonnull %32, ptr noundef %1) #12, !dbg !533
  %33 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !534
  store ptr addrspace(271) %33, ptr @gBtlCamView, align 4, !dbg !535
  ret void, !dbg !536
}

; Function Attrs: noimplicitfloat
declare !dbg !537 dso_local void @Vu0Screen_SetMulMtx(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !540 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !541 dso_local void @Vu0Clip_SetMulMtx(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !542 dso_local void @Vu0Clip_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @View_SetTransform(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2, ptr noundef initializes((12, 16)) %3) local_unnamed_addr #0 !dbg !543 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !553
    #dbg_assign(i1 poison, !551, !DIExpression(), !553, ptr %5, !DIExpression(), !554)
  %6 = alloca %struct.Mtx44, align 4, !DIAssignID !555
    #dbg_assign(i1 poison, !552, !DIExpression(), !555, ptr %6, !DIExpression(), !554)
    #dbg_value(ptr %0, !547, !DIExpression(), !554)
    #dbg_value(ptr %1, !548, !DIExpression(), !554)
    #dbg_value(ptr %2, !549, !DIExpression(), !554)
    #dbg_value(ptr %3, !550, !DIExpression(), !554)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !556
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !557
  %7 = load float, ptr %2, align 4, !dbg !558
  %8 = fneg float %7, !dbg !559
  store float %8, ptr %5, align 4, !dbg !560, !DIAssignID !561
    #dbg_assign(float %8, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !561, ptr %5, !DIExpression(), !554)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !562
  %10 = load float, ptr %9, align 4, !dbg !562
  %11 = fneg float %10, !dbg !563
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !564
  store float %11, ptr %12, align 4, !dbg !565, !DIAssignID !566
    #dbg_assign(float %11, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !566, ptr %12, !DIExpression(), !554)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !567
  %14 = load float, ptr %13, align 4, !dbg !567
  %15 = fneg float %14, !dbg !568
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !569
  store float %15, ptr %16, align 4, !dbg !570, !DIAssignID !571
    #dbg_assign(float %15, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !571, ptr %16, !DIExpression(), !554)
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !572
  store float 1.000000e+00, ptr %17, align 4, !dbg !573, !DIAssignID !574
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !574, ptr %17, !DIExpression(), !554)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !575
  store float 1.000000e+00, ptr %18, align 4, !dbg !576
  call void @Vu0View_SetRotTrans(ptr noundef %3, ptr noundef nonnull %5) #12, !dbg !577
  call void @Vu0View_StoreMtx(ptr noundef nonnull %6) #12, !dbg !578
  call void @Mtx_Copy(ptr noundef %0, ptr noundef nonnull %6) #12, !dbg !579
  call void @Mtx_Copy(ptr noundef %1, ptr noundef nonnull %6) #12, !dbg !580
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !581
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !581
  ret void, !dbg !582
}

; Function Attrs: noimplicitfloat
declare !dbg !583 dso_local void @Vu0View_SetRotTrans(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !584 dso_local void @Vu0View_StoreMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !585 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @View_Apply(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !586 {
    #dbg_value(ptr %0, !590, !DIExpression(), !592)
    #dbg_value(i32 %1, !591, !DIExpression(), !592)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !593
  tail call void @Vu0Screen_LoadMtx(ptr noundef nonnull %3) #12, !dbg !594
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !595
  tail call void @Vu0Clip_LoadMtx(ptr noundef nonnull %4) #12, !dbg !596
  %5 = icmp eq i32 %1, 0, !dbg !597
  br i1 %5, label %7, label %6, !dbg !599

6:                                                ; preds = %2
  tail call void @View_ApplyScissor(ptr noundef nonnull %0) #12, !dbg !600
  br label %7, !dbg !602

7:                                                ; preds = %6, %2
  %8 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !603
  store ptr addrspace(271) %8, ptr @gBtlCamView, align 4, !dbg !604
  ret void, !dbg !605
}

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local void @Vu0Screen_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !607 dso_local void @Vu0Clip_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local void @View_ApplyScissor(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @View_GetDistXZ(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !612 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !619
    #dbg_assign(i1 poison, !617, !DIExpression(), !619, ptr %2, !DIExpression(), !620)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !621
    #dbg_assign(i1 poison, !618, !DIExpression(), !621, ptr %3, !DIExpression(), !620)
    #dbg_value(ptr %0, !616, !DIExpression(), !620)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !622
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !623
  %4 = load float, ptr %0, align 4, !dbg !624
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !625
  %6 = load float, ptr %5, align 4, !dbg !625
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %4, float noundef 0.000000e+00, float noundef %6, float noundef 1.000000e+00) #12, !dbg !626
  %7 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !627
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 544, !dbg !628
  %9 = load float, ptr addrspace(271) %8, align 16, !dbg !629
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 552, !dbg !630
  %11 = load float, ptr addrspace(271) %10, align 8, !dbg !630
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef %9, float noundef 0.000000e+00, float noundef %11, float noundef 1.000000e+00) #12, !dbg !631
  %12 = call float @Vec3_DistSq(ptr noundef nonnull %2, ptr noundef nonnull %3) #12, !dbg !632
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !633
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !633
  ret float %12, !dbg !634
}

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !638 dso_local float @Vec3_DistSq(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @View_InitLayout(ptr noundef initializes((560, 564)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !641 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !648
    #dbg_assign(i1 poison, !645, !DIExpression(), !648, ptr %3, !DIExpression(), !649)
    #dbg_value(ptr %0, !643, !DIExpression(), !649)
    #dbg_value(i32 %1, !644, !DIExpression(), !649)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !650
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 560, !dbg !651
  store float 0x3FF2AAAAA0000000, ptr %4, align 16, !dbg !652
  switch i32 %1, label %70 [
    i32 0, label %45
    i32 1, label %5
    i32 2, label %25
  ], !dbg !653

5:                                                ; preds = %2
    #dbg_value(i32 1, !646, !DIExpression(), !649)
    #dbg_value(i32 1, !647, !DIExpression(), !649)
    #dbg_value(i32 poison, !647, !DIExpression(), !649)
    #dbg_value(i32 poison, !646, !DIExpression(), !649)
  store float 1.919000e+03, ptr %3, align 4, !dbg !654, !DIAssignID !657
    #dbg_assign(float 1.919000e+03, !645, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !657, ptr %3, !DIExpression(), !649)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !658
  store float 2.047000e+03, ptr %6, align 4, !dbg !659, !DIAssignID !660
    #dbg_assign(float 2.047000e+03, !645, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !660, ptr %6, !DIExpression(), !649)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !661
  store float 0x3FB9999980000000, ptr %7, align 4, !dbg !662, !DIAssignID !663
    #dbg_assign(float 0x3FB9999980000000, !645, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !663, ptr %7, !DIExpression(), !649)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !664
  store float 0x416FFFFFE0000000, ptr %8, align 4, !dbg !665, !DIAssignID !666
    #dbg_assign(float 0x416FFFFFE0000000, !645, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !666, ptr %8, !DIExpression(), !649)
    #dbg_value(ptr %0, !423, !DIExpression(), !667)
    #dbg_value(ptr %3, !424, !DIExpression(), !667)
    #dbg_value(float 4.330000e+02, !425, !DIExpression(), !667)
    #dbg_value(float 1.000000e+00, !426, !DIExpression(), !667)
    #dbg_value(float 0x3FF2AAAAA0000000, !427, !DIExpression(), !667)
    #dbg_value(float 1.920000e+03, !428, !DIExpression(), !667)
    #dbg_value(float 2.048000e+03, !429, !DIExpression(), !667)
    #dbg_value(float 1.000000e+00, !430, !DIExpression(), !667)
    #dbg_value(float 1.087700e+07, !431, !DIExpression(), !667)
    #dbg_value(float 0x3FD3333320000000, !432, !DIExpression(), !667)
    #dbg_value(float 6.553600e+04, !433, !DIExpression(), !667)
    #dbg_value(float 1.000000e+00, !434, !DIExpression(), !667)
  %9 = tail call float @Port_WideFactor() #12, !dbg !671
  %10 = fmul float %9, 0x3FF2AAAAA0000000, !dbg !672
    #dbg_value(float %10, !427, !DIExpression(), !667)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !673
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef nonnull %3) #12, !dbg !674
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !675
  store float 4.330000e+02, ptr %12, align 4, !dbg !676
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !677
  store float 1.920000e+03, ptr %13, align 16, !dbg !678
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !679
  store float 2.048000e+03, ptr %14, align 4, !dbg !680
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !681
  store float 1.000000e+00, ptr %15, align 8, !dbg !682
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !683
  store float 1.087700e+07, ptr %16, align 4, !dbg !684
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !685
  store float 0x3FD3333320000000, ptr %17, align 16, !dbg !686
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !687
  store float 6.553600e+04, ptr %18, align 4, !dbg !688
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !689
  store float 1.000000e+00, ptr %19, align 8, !dbg !690
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !691
  store float 1.000000e+00, ptr %20, align 8, !dbg !692
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 572, !dbg !693
  store float %10, ptr %21, align 4, !dbg !694
  %22 = fcmp ogt float %10, 1.000000e+00, !dbg !695
  br i1 %22, label %23, label %63, !dbg !696

23:                                               ; preds = %5
    #dbg_value(float %10, !435, !DIExpression(), !697)
    #dbg_value(float 1.000000e+00, !438, !DIExpression(), !697)
  store float 1.000000e+00, ptr %21, align 4, !dbg !698
  %24 = fdiv float 1.000000e+00, %10, !dbg !699
  store float %24, ptr %20, align 8, !dbg !700
  br label %63, !dbg !701

25:                                               ; preds = %2
    #dbg_value(i32 1, !646, !DIExpression(), !649)
    #dbg_value(i32 0, !647, !DIExpression(), !649)
    #dbg_value(i32 poison, !647, !DIExpression(), !649)
    #dbg_value(i32 poison, !646, !DIExpression(), !649)
  store float 1.919000e+03, ptr %3, align 4, !dbg !702, !DIAssignID !657
    #dbg_assign(float 1.919000e+03, !645, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !657, ptr %3, !DIExpression(), !649)
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !658
  store float 2.047000e+03, ptr %26, align 4, !dbg !703, !DIAssignID !660
    #dbg_assign(float 2.047000e+03, !645, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !660, ptr %6, !DIExpression(), !649)
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !661
  store float 0x3FB9999980000000, ptr %27, align 4, !dbg !704, !DIAssignID !663
    #dbg_assign(float 0x3FB9999980000000, !645, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !663, ptr %7, !DIExpression(), !649)
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !664
  store float 0x416FFFFFE0000000, ptr %28, align 4, !dbg !705, !DIAssignID !666
    #dbg_assign(float 0x416FFFFFE0000000, !645, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !666, ptr %8, !DIExpression(), !649)
    #dbg_value(ptr %0, !423, !DIExpression(), !706)
    #dbg_value(ptr %3, !424, !DIExpression(), !706)
    #dbg_value(float 4.330000e+02, !425, !DIExpression(), !706)
    #dbg_value(float 1.000000e+00, !426, !DIExpression(), !706)
    #dbg_value(float 0x3FF2AAAAA0000000, !427, !DIExpression(), !706)
    #dbg_value(float 2.176000e+03, !428, !DIExpression(), !706)
    #dbg_value(float 2.048000e+03, !429, !DIExpression(), !706)
    #dbg_value(float 1.000000e+00, !430, !DIExpression(), !706)
    #dbg_value(float 1.087700e+07, !431, !DIExpression(), !706)
    #dbg_value(float 0x3FD3333320000000, !432, !DIExpression(), !706)
    #dbg_value(float 6.553600e+04, !433, !DIExpression(), !706)
    #dbg_value(float 1.000000e+00, !434, !DIExpression(), !706)
  %29 = tail call float @Port_WideFactor() #12, !dbg !709
  %30 = fmul float %29, 0x3FF2AAAAA0000000, !dbg !710
    #dbg_value(float %30, !427, !DIExpression(), !706)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !711
  call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef nonnull %3) #12, !dbg !712
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !713
  store float 4.330000e+02, ptr %32, align 4, !dbg !714
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !715
  store float 2.176000e+03, ptr %33, align 16, !dbg !716
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !717
  store float 2.048000e+03, ptr %34, align 4, !dbg !718
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !719
  store float 1.000000e+00, ptr %35, align 8, !dbg !720
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !721
  store float 1.087700e+07, ptr %36, align 4, !dbg !722
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !723
  store float 0x3FD3333320000000, ptr %37, align 16, !dbg !724
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !725
  store float 6.553600e+04, ptr %38, align 4, !dbg !726
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !727
  store float 1.000000e+00, ptr %39, align 8, !dbg !728
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !729
  store float 1.000000e+00, ptr %40, align 8, !dbg !730
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 572, !dbg !731
  store float %30, ptr %41, align 4, !dbg !732
  %42 = fcmp ogt float %30, 1.000000e+00, !dbg !733
  br i1 %42, label %43, label %63, !dbg !734

43:                                               ; preds = %25
    #dbg_value(float %30, !435, !DIExpression(), !735)
    #dbg_value(float 1.000000e+00, !438, !DIExpression(), !735)
  store float 1.000000e+00, ptr %41, align 4, !dbg !736
  %44 = fdiv float 1.000000e+00, %30, !dbg !737
  store float %44, ptr %40, align 8, !dbg !738
  br label %63, !dbg !739

45:                                               ; preds = %2
    #dbg_value(i32 poison, !647, !DIExpression(), !649)
    #dbg_value(i32 poison, !646, !DIExpression(), !649)
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 2.047000e+03, float noundef 2.047000e+03, float noundef 0x3FB9999980000000, float noundef 0x416FFFFFE0000000) #12, !dbg !740
  %46 = load float, ptr %4, align 16, !dbg !742
    #dbg_value(ptr %0, !423, !DIExpression(), !743)
    #dbg_value(ptr %3, !424, !DIExpression(), !743)
    #dbg_value(float 4.330000e+02, !425, !DIExpression(), !743)
    #dbg_value(float 1.000000e+00, !426, !DIExpression(), !743)
    #dbg_value(float %46, !427, !DIExpression(), !743)
    #dbg_value(float 2.048000e+03, !428, !DIExpression(), !743)
    #dbg_value(float 2.048000e+03, !429, !DIExpression(), !743)
    #dbg_value(float 1.000000e+00, !430, !DIExpression(), !743)
    #dbg_value(float 1.087700e+07, !431, !DIExpression(), !743)
    #dbg_value(float 0x3FD3333320000000, !432, !DIExpression(), !743)
    #dbg_value(float 6.553600e+04, !433, !DIExpression(), !743)
    #dbg_value(float 1.000000e+00, !434, !DIExpression(), !743)
  %47 = call float @Port_WideFactor() #12, !dbg !745
  %48 = fmul float %46, %47, !dbg !746
    #dbg_value(float %48, !427, !DIExpression(), !743)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 528, !dbg !747
  call void @Vec4_Copy(ptr noundef nonnull %49, ptr noundef nonnull %3) #12, !dbg !748
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 564, !dbg !749
  store float 4.330000e+02, ptr %50, align 4, !dbg !750
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 576, !dbg !751
  store float 2.048000e+03, ptr %51, align 16, !dbg !752
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 580, !dbg !753
  store float 2.048000e+03, ptr %52, align 4, !dbg !754
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !755
  store float 1.000000e+00, ptr %53, align 8, !dbg !756
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !757
  store float 1.087700e+07, ptr %54, align 4, !dbg !758
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !759
  store float 0x3FD3333320000000, ptr %55, align 16, !dbg !760
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !761
  store float 6.553600e+04, ptr %56, align 4, !dbg !762
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !763
  store float 1.000000e+00, ptr %57, align 8, !dbg !764
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 568, !dbg !765
  store float 1.000000e+00, ptr %58, align 8, !dbg !766
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 572, !dbg !767
  store float %48, ptr %59, align 4, !dbg !768
  %60 = fcmp ogt float %48, 1.000000e+00, !dbg !769
  br i1 %60, label %61, label %63, !dbg !770

61:                                               ; preds = %45
    #dbg_value(float %48, !435, !DIExpression(), !771)
    #dbg_value(float 1.000000e+00, !438, !DIExpression(), !771)
  store float 1.000000e+00, ptr %59, align 4, !dbg !772
  %62 = fdiv float 1.000000e+00, %48, !dbg !773
  store float %62, ptr %58, align 8, !dbg !774
  br label %63, !dbg !775

63:                                               ; preds = %61, %45, %43, %25, %23, %5
  %64 = phi i32 [ 257, %43 ], [ 0, %23 ], [ 0, %5 ], [ 257, %25 ], [ 0, %45 ], [ 0, %61 ]
  %65 = phi i32 [ 511, %43 ], [ 254, %23 ], [ 254, %5 ], [ 511, %25 ], [ 511, %45 ], [ 511, %61 ]
  call void @View_BuildProjection(ptr noundef nonnull %0) #13, !dbg !776
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !777
  store i32 %64, ptr %66, align 16, !dbg !777
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 516, !dbg !777
  store i32 %65, ptr %67, align 4, !dbg !777
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 520, !dbg !777
  store i32 0, ptr %68, align 8, !dbg !777
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 524, !dbg !777
  store i32 447, ptr %69, align 4, !dbg !777
  br label %70, !dbg !778

70:                                               ; preds = %63, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !778
  ret void, !dbg !779
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlCam_SetViewLayout(ptr noundef writeonly captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !780 {
    #dbg_value(ptr %0, !785, !DIExpression(), !787)
    #dbg_value(i32 %1, !786, !DIExpression(), !787)
  %3 = icmp eq i32 %1, 0, !dbg !788
  br i1 %3, label %6, label %4, !dbg !790

4:                                                ; preds = %2
  %5 = icmp ugt i32 %1, 2, !dbg !791
  br i1 %5, label %11, label %6, !dbg !791

6:                                                ; preds = %2, %4
  %7 = phi i32 [ 1, %4 ], [ 0, %2 ]
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 640, !dbg !794
  store i32 %7, ptr %8, align 16, !dbg !794
  %9 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !795
  %10 = getelementptr inbounds %struct.View, ptr addrspace(271) %9, i32 %1, !dbg !796
  %p32fix.1 = addrspacecast ptr addrspace(271) %10 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %0, ptr noundef align 16 dereferenceable(608) %p32fix.1, i64 608, i1 false), !dbg !797
  br label %11, !dbg !798

11:                                               ; preds = %4, %6
  ret void, !dbg !799
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCam_InitViews() local_unnamed_addr #0 !dbg !800 {
  %1 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !805
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !806
  tail call void @View_InitLayout(ptr noundef %2, i32 noundef 0) #13, !dbg !807
  %3 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !808
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 608, !dbg !808
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !809
  tail call void @View_InitLayout(ptr noundef %5, i32 noundef 1) #13, !dbg !810
  %6 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !811
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1216, !dbg !811
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !812
  tail call void @View_InitLayout(ptr noundef %8, i32 noundef 2) #13, !dbg !813
  %9 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !814
  %10 = icmp eq i32 %9, 0, !dbg !816
    #dbg_value(i32 0, !804, !DIExpression(), !817)
    #dbg_value(i32 0, !804, !DIExpression(), !817)
  %11 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !818
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2468, !dbg !818
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !818
  %13 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !818
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1824, !dbg !818
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !818
    #dbg_value(ptr %15, !785, !DIExpression(), !819)
    #dbg_value(ptr %15, !785, !DIExpression(), !824)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 640, !dbg !829
  br i1 %10, label %26, label %17, !dbg !830

17:                                               ; preds = %0
    #dbg_value(i32 1, !786, !DIExpression(), !824)
  store i32 1, ptr %16, align 16, !dbg !831
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 608, !dbg !832
  %p32fix.2 = addrspacecast ptr addrspace(271) %18 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %15, ptr noundef nonnull align 16 dereferenceable(608) %p32fix.2, i64 608, i1 false), !dbg !833
    #dbg_value(i32 1, !804, !DIExpression(), !817)
  %19 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !834
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 3124, !dbg !835
  store i32 1, ptr addrspace(271) %20, align 4, !dbg !836
  %21 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !837
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2480, !dbg !837
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !838
    #dbg_value(ptr %23, !785, !DIExpression(), !824)
    #dbg_value(i32 2, !786, !DIExpression(), !824)
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 640, !dbg !831
  store i32 1, ptr %24, align 16, !dbg !831
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1216, !dbg !832
  %p32fix.3 = addrspacecast ptr addrspace(271) %25 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %23, ptr noundef nonnull align 16 dereferenceable(608) %p32fix.3, i64 608, i1 false), !dbg !839
    #dbg_value(i32 2, !804, !DIExpression(), !817)
  br label %33, !dbg !840

26:                                               ; preds = %0
    #dbg_value(i32 0, !786, !DIExpression(), !819)
  store i32 0, ptr %16, align 16, !dbg !841
  %p32fix.4 = addrspacecast ptr addrspace(271) %13 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %15, ptr noundef align 16 dereferenceable(608) %p32fix.4, i64 608, i1 false), !dbg !842
    #dbg_value(i32 1, !804, !DIExpression(), !817)
  %27 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !843
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 3124, !dbg !844
  store i32 1, ptr addrspace(271) %28, align 4, !dbg !845
  %29 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !846
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 2480, !dbg !846
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !847
    #dbg_value(ptr %31, !785, !DIExpression(), !819)
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 640, !dbg !841
  store i32 0, ptr %32, align 16, !dbg !841
  %p32fix.5 = addrspacecast ptr addrspace(271) %29 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %31, ptr noundef align 16 dereferenceable(608) %p32fix.5, i64 608, i1 false), !dbg !848
    #dbg_value(i32 2, !804, !DIExpression(), !817)
  br label %33, !dbg !840

33:                                               ; preds = %17, %26
  ret void, !dbg !840
}

; Function Attrs: noimplicitfloat
declare !dbg !849 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCam_BuildView(ptr noundef initializes((636, 640)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !853 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !857
    #dbg_assign(i1 poison, !551, !DIExpression(), !857, ptr %3, !DIExpression(), !858)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !860
    #dbg_value(ptr %0, !855, !DIExpression(), !861)
    #dbg_value(i32 %1, !856, !DIExpression(), !861)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !862
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 608, !dbg !863
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 624, !dbg !864
    #dbg_assign(i1 poison, !552, !DIExpression(), !860, ptr %4, !DIExpression(), !858)
    #dbg_value(ptr %0, !547, !DIExpression(), !858)
    #dbg_value(ptr %5, !548, !DIExpression(), !858)
    #dbg_value(ptr %6, !549, !DIExpression(), !858)
    #dbg_value(ptr %7, !550, !DIExpression(), !858)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !865
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !866
  %8 = load float, ptr %6, align 4, !dbg !867
  %9 = fneg float %8, !dbg !868
  store float %9, ptr %3, align 4, !dbg !869, !DIAssignID !870
    #dbg_assign(float %9, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !870, ptr %3, !DIExpression(), !858)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 612, !dbg !871
  %11 = load float, ptr %10, align 4, !dbg !871
  %12 = fneg float %11, !dbg !872
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !873
  store float %12, ptr %13, align 4, !dbg !874, !DIAssignID !875
    #dbg_assign(float %12, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !875, ptr %13, !DIExpression(), !858)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !876
  %15 = load float, ptr %14, align 4, !dbg !876
  %16 = fneg float %15, !dbg !877
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !878
  store float %16, ptr %17, align 4, !dbg !879, !DIAssignID !880
    #dbg_assign(float %16, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !880, ptr %17, !DIExpression(), !858)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !881
  store float 1.000000e+00, ptr %18, align 4, !dbg !882, !DIAssignID !883
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !883, ptr %18, !DIExpression(), !858)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 636, !dbg !884
  store float 1.000000e+00, ptr %19, align 4, !dbg !885
  call void @Vu0View_SetRotTrans(ptr noundef nonnull %7, ptr noundef nonnull %3) #12, !dbg !886
  call void @Vu0View_StoreMtx(ptr noundef nonnull %4) #12, !dbg !887
  call void @Mtx_Copy(ptr noundef %0, ptr noundef nonnull %4) #12, !dbg !888
  call void @Mtx_Copy(ptr noundef nonnull %5, ptr noundef nonnull %4) #12, !dbg !889
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !890
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !890
  call void @View_UpdateMatrices(ptr noundef %0, ptr noundef nonnull %6) #13, !dbg !891
  %20 = icmp eq i32 %1, 0, !dbg !892
  br i1 %20, label %25, label %21, !dbg !894

21:                                               ; preds = %2
    #dbg_value(ptr %0, !590, !DIExpression(), !895)
    #dbg_value(i32 1, !591, !DIExpression(), !895)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !898
  call void @Vu0Screen_LoadMtx(ptr noundef nonnull %22) #12, !dbg !899
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !900
  call void @Vu0Clip_LoadMtx(ptr noundef nonnull %23) #12, !dbg !901
  call void @View_ApplyScissor(ptr noundef nonnull %0) #12, !dbg !902
  %24 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !903
  store ptr addrspace(271) %24, ptr @gBtlCamView, align 4, !dbg !904
  br label %25, !dbg !905

25:                                               ; preds = %21, %2
  ret void, !dbg !906
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCam_Reset() local_unnamed_addr #0 !dbg !907 {
  %1 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !908
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !908
  %3 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 3152) #12, !dbg !909
  tail call void @BtlCam_InitViews() #13, !dbg !910
  %4 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !911
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1824, !dbg !912
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3136, !dbg !913
  store ptr addrspace(271) %5, ptr addrspace(271) %6, align 16, !dbg !914
  tail call void @DemoCam_Reset() #12, !dbg !915
  ret void, !dbg !916
}

; Function Attrs: noimplicitfloat
declare !dbg !917 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !921 dso_local void @DemoCam_Reset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCam_Init() local_unnamed_addr #0 !dbg !923 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 3152, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !924
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !925
  store ptr addrspace(271) %2, ptr @gBtlCam, align 4, !dbg !926
  tail call void @DemoCam_Init() #12, !dbg !927
  %3 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !928
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !928
  %5 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 3152) #12, !dbg !930
  tail call void @BtlCam_InitViews() #13, !dbg !931
  %6 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !932
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1824, !dbg !933
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3136, !dbg !934
  store ptr addrspace(271) %7, ptr addrspace(271) %8, align 16, !dbg !935
  tail call void @DemoCam_Reset() #12, !dbg !936
  ret void, !dbg !937
}

; Function Attrs: noimplicitfloat
declare !dbg !938 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !942 dso_local void @DemoCam_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCam_Term() local_unnamed_addr #0 !dbg !943 {
  %1 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !944
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !944
  tail call void @Heap_Free(ptr noundef %2) #12, !dbg !945
  store ptr addrspace(271) null, ptr @gBtlCam, align 4, !dbg !946
  tail call void @DemoCam_Term() #12, !dbg !947
  ret void, !dbg !948
}

; Function Attrs: noimplicitfloat
declare !dbg !949 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !952 dso_local void @DemoCam_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 1, 3) i32 @Port_QuadPassViews(i32 noundef %0) local_unnamed_addr #0 !dbg !953 {
    #dbg_value(i32 %0, !957, !DIExpression(), !958)
  %2 = icmp eq i32 %0, 1, !dbg !959
  br i1 %2, label %3, label %7, !dbg !960

3:                                                ; preds = %1
  %4 = tail call i32 @Port_QuadThree() #12, !dbg !961
  %5 = icmp eq i32 %4, 0, !dbg !962
  %6 = select i1 %5, i32 2, i32 1, !dbg !963
  br label %7

7:                                                ; preds = %3, %1
  %8 = phi i32 [ 2, %1 ], [ %6, %3 ], !dbg !958
  ret i32 %8, !dbg !964
}

; Function Attrs: noimplicitfloat
declare !dbg !965 dso_local i32 @Port_QuadThree() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_QuarterProject(i32 noundef %0, ptr noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #0 !dbg !2 {
  %5 = alloca [4 x i32], align 16, !DIAssignID !966
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !967
    #dbg_assign(i1 poison, !551, !DIExpression(), !967, ptr %6, !DIExpression(), !968)
  %7 = alloca %struct.Mtx44, align 4, !DIAssignID !971
    #dbg_value(i32 %0, !163, !DIExpression(), !972)
    #dbg_value(ptr %1, !164, !DIExpression(), !972)
    #dbg_value(ptr %2, !165, !DIExpression(), !972)
    #dbg_value(ptr %3, !166, !DIExpression(), !972)
  %8 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !973
    #dbg_value(ptr addrspace(271) %8, !167, !DIExpression(), !972)
  %9 = and i32 %0, 3, !dbg !974
    #dbg_value(i32 %9, !975, !DIExpression(), !978)
  %10 = icmp eq i32 %9, 2, !dbg !980
  br i1 %10, label %11, label %14, !dbg !981

11:                                               ; preds = %4
  %12 = tail call i32 @Port_QuadThree() #12, !dbg !982
  %13 = icmp eq i32 %12, 0, !dbg !983
  br i1 %13, label %14, label %15, !dbg !984

14:                                               ; preds = %11, %4
  br label %15, !dbg !985

15:                                               ; preds = %11, %14
  %16 = phi i32 [ %9, %14 ], [ 4, %11 ], !dbg !986
  %17 = tail call fastcc ptr @Port_QuadLayout(i32 noundef %16) #13, !dbg !987
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) @Port_QuarterProject.tmp, ptr noundef nonnull align 16 dereferenceable(608) %17, i64 608, i1 false), !dbg !988
    #dbg_value(ptr poison, !170, !DIExpression(), !989)
    #dbg_value(ptr poison, !172, !DIExpression(), !989)
  %18 = tail call i32 @Port_QuarterFighter(i32 noundef %9) #12, !dbg !990
  %19 = tail call i32 @Port_Spectated(i32 noundef %18) #12, !dbg !991
  %20 = tail call i32 @Port_FighterObjId(i32 noundef %19) #12, !dbg !992
    #dbg_value(i32 %20, !173, !DIExpression(), !989)
  tail call void @BtlCharApi_GetCamPose(i32 noundef %20, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 608), ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 624)) #12, !dbg !993
    #dbg_value(ptr @Port_QuarterProject.tmp, !855, !DIExpression(), !994)
    #dbg_value(i32 0, !856, !DIExpression(), !994)
    #dbg_assign(i1 poison, !552, !DIExpression(), !971, ptr %7, !DIExpression(), !968)
    #dbg_value(ptr @Port_QuarterProject.tmp, !547, !DIExpression(), !968)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 64), !548, !DIExpression(), !968)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 608), !549, !DIExpression(), !968)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 624), !550, !DIExpression(), !968)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !995
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !996
  %21 = load float, ptr getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 608), align 16, !dbg !997
  %22 = fneg float %21, !dbg !998
  store float %22, ptr %6, align 4, !dbg !999, !DIAssignID !1000
    #dbg_assign(float %22, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1000, ptr %6, !DIExpression(), !968)
  %23 = load float, ptr getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 612), align 4, !dbg !1001
  %24 = fneg float %23, !dbg !1002
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1003
  store float %24, ptr %25, align 4, !dbg !1004, !DIAssignID !1005
    #dbg_assign(float %24, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1005, ptr %25, !DIExpression(), !968)
  %26 = load float, ptr getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 616), align 8, !dbg !1006
  %27 = fneg float %26, !dbg !1007
  %28 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1008
  store float %27, ptr %28, align 4, !dbg !1009, !DIAssignID !1010
    #dbg_assign(float %27, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1010, ptr %28, !DIExpression(), !968)
  %29 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1011
  store float 1.000000e+00, ptr %29, align 4, !dbg !1012, !DIAssignID !1013
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1013, ptr %29, !DIExpression(), !968)
  store float 1.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 636), align 4, !dbg !1014
  call void @Vu0View_SetRotTrans(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 624), ptr noundef nonnull %6) #12, !dbg !1015
  call void @Vu0View_StoreMtx(ptr noundef nonnull %7) #12, !dbg !1016
  call void @Mtx_Copy(ptr noundef nonnull @Port_QuarterProject.tmp, ptr noundef nonnull %7) #12, !dbg !1017
  call void @Mtx_Copy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 64), ptr noundef nonnull %7) #12, !dbg !1018
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1019
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1019
  call void @View_UpdateMatrices(ptr noundef nonnull @Port_QuarterProject.tmp, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @Port_QuarterProject.tmp, i64 608)) #13, !dbg !1020
  store ptr addrspace(271) addrspacecast (ptr @Port_QuarterProject.tmp to ptr addrspace(271)), ptr @gBtlCamView, align 4, !dbg !1021
    #dbg_assign(i1 poison, !1022, !DIExpression(), !966, ptr %5, !DIExpression(), !1031)
    #dbg_value(ptr %1, !1027, !DIExpression(), !1031)
    #dbg_value(ptr %2, !1028, !DIExpression(), !1031)
    #dbg_value(ptr %3, !1029, !DIExpression(), !1031)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1033
  %30 = icmp eq ptr addrspace(271) addrspacecast (ptr @Port_QuarterProject.tmp to ptr addrspace(271)), null, !dbg !1034
  br i1 %30, label %40, label %31, !dbg !1036

31:                                               ; preds = %15
  %32 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %5, ptr noundef addrspacecast (ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @Port_QuarterProject.tmp to ptr addrspace(271)), i32 320) to ptr), ptr noundef %1) #12, !dbg !1037
  %33 = load i32, ptr %5, align 16, !dbg !1038
  store i32 %33, ptr %2, align 4, !dbg !1039
  %34 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1040
  %35 = load i32, ptr %34, align 4, !dbg !1041
  store i32 %35, ptr %3, align 4, !dbg !1042
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1043
  %37 = load i32, ptr %36, align 4, !dbg !1043
  %38 = icmp sgt i32 %37, 0, !dbg !1044
  %39 = zext i1 %38 to i32, !dbg !1045
  br label %40, !dbg !1046

40:                                               ; preds = %15, %31
  %41 = phi i32 [ %39, %31 ], [ 0, %15 ], !dbg !1031
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1047
    #dbg_value(i32 %41, !169, !DIExpression(), !972)
  store ptr addrspace(271) %8, ptr @gBtlCamView, align 4, !dbg !1048
  ret i32 %41, !dbg !1049
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc nonnull ptr @Port_QuadLayout(i32 noundef %0) unnamed_addr #0 !dbg !1050 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1063
    #dbg_assign(i1 poison, !1059, !DIExpression(), !1063, ptr %2, !DIExpression(), !1064)
    #dbg_value(i32 %0, !1054, !DIExpression(), !1065)
  %3 = tail call float @Port_WideFactor() #12, !dbg !1066
  %4 = fmul float %3, 1.000000e+03, !dbg !1067
  %5 = fptosi float %4 to i32, !dbg !1068
    #dbg_value(i32 %5, !1055, !DIExpression(), !1065)
  %6 = load i32, ptr @sPortQuadAspect, align 4, !dbg !1069
  %7 = icmp eq i32 %6, %5, !dbg !1070
  br i1 %7, label %59, label %8, !dbg !1071

8:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !1072
  store i32 %5, ptr @sPortQuadAspect, align 4, !dbg !1073
    #dbg_value(i32 0, !1056, !DIExpression(), !1064)
  br label %9, !dbg !1074

9:                                                ; preds = %8, %38
  %10 = phi i64 [ 0, %8 ], [ %48, %38 ]
    #dbg_value(i64 %10, !1056, !DIExpression(), !1064)
  %11 = getelementptr inbounds nuw %struct.View, ptr @sPortQuad, i64 %10, !dbg !1075
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1076
    #dbg_value(ptr addrspace(271) %12, !1060, !DIExpression(), !1077)
  %13 = call ptr @memset(ptr noundef nonnull %11, i32 noundef 0, i32 noundef 608) #12, !dbg !1078
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 560, !dbg !1079
  store float 0x3FF2AAAAA0000000, ptr addrspace(271) %14, align 16, !dbg !1080
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef 1.919000e+03, float noundef 1.935000e+03, float noundef 0x3FB9999980000000, float noundef 0x416FFFFFE0000000) #12, !dbg !1081
  %15 = load float, ptr addrspace(271) %14, align 16, !dbg !1082
  %16 = trunc nuw nsw i64 %10 to i32, !dbg !1083
  %17 = and i32 %16, 1, !dbg !1083
  %18 = icmp eq i32 %17, 0, !dbg !1083
  %19 = select i1 %18, float 1.920000e+03, float 2.176000e+03, !dbg !1083
  %20 = icmp samesign ult i64 %10, 2, !dbg !1084
  %21 = select i1 %20, float 1.936000e+03, float 2.160000e+03, !dbg !1085
    #dbg_value(ptr %11, !423, !DIExpression(), !1086)
    #dbg_value(ptr %2, !424, !DIExpression(), !1086)
    #dbg_value(float 2.165000e+02, !425, !DIExpression(), !1086)
    #dbg_value(float 1.000000e+00, !426, !DIExpression(), !1086)
    #dbg_value(float %15, !427, !DIExpression(), !1086)
    #dbg_value(float %19, !428, !DIExpression(), !1086)
    #dbg_value(float %21, !429, !DIExpression(), !1086)
    #dbg_value(float 1.000000e+00, !430, !DIExpression(), !1086)
    #dbg_value(float 1.087700e+07, !431, !DIExpression(), !1086)
    #dbg_value(float 0x3FD3333320000000, !432, !DIExpression(), !1086)
    #dbg_value(float 6.553600e+04, !433, !DIExpression(), !1086)
    #dbg_value(float 1.000000e+00, !434, !DIExpression(), !1086)
  %22 = call float @Port_WideFactor() #12, !dbg !1088
  %23 = fmul float %15, %22, !dbg !1089
    #dbg_value(float %23, !427, !DIExpression(), !1086)
  %24 = getelementptr inbounds nuw i8, ptr %11, i64 528, !dbg !1090
  call void @Vec4_Copy(ptr noundef nonnull %24, ptr noundef nonnull %2) #12, !dbg !1091
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 564, !dbg !1092
  store float 2.165000e+02, ptr %25, align 4, !dbg !1093
  %26 = getelementptr inbounds nuw i8, ptr %11, i64 576, !dbg !1094
  store float %19, ptr %26, align 16, !dbg !1095
  %27 = getelementptr inbounds nuw i8, ptr %11, i64 580, !dbg !1096
  store float %21, ptr %27, align 4, !dbg !1097
  %28 = getelementptr inbounds nuw i8, ptr %11, i64 584, !dbg !1098
  store float 1.000000e+00, ptr %28, align 8, !dbg !1099
  %29 = getelementptr inbounds nuw i8, ptr %11, i64 588, !dbg !1100
  store float 1.087700e+07, ptr %29, align 4, !dbg !1101
  %30 = getelementptr inbounds nuw i8, ptr %11, i64 592, !dbg !1102
  store float 0x3FD3333320000000, ptr %30, align 16, !dbg !1103
  %31 = getelementptr inbounds nuw i8, ptr %11, i64 596, !dbg !1104
  store float 6.553600e+04, ptr %31, align 4, !dbg !1105
  %32 = getelementptr inbounds nuw i8, ptr %11, i64 600, !dbg !1106
  store float 1.000000e+00, ptr %32, align 8, !dbg !1107
  %33 = getelementptr inbounds nuw i8, ptr %11, i64 568, !dbg !1108
  store float 1.000000e+00, ptr %33, align 8, !dbg !1109
  %34 = getelementptr inbounds nuw i8, ptr %11, i64 572, !dbg !1110
  store float %23, ptr %34, align 4, !dbg !1111
  %35 = fcmp ogt float %23, 1.000000e+00, !dbg !1112
  br i1 %35, label %36, label %38, !dbg !1113

36:                                               ; preds = %9
    #dbg_value(float %23, !435, !DIExpression(), !1114)
    #dbg_value(float 1.000000e+00, !438, !DIExpression(), !1114)
  store float 1.000000e+00, ptr %34, align 4, !dbg !1115
  %37 = fdiv float 1.000000e+00, %23, !dbg !1116
  store float %37, ptr %33, align 8, !dbg !1117
  br label %38, !dbg !1118

38:                                               ; preds = %9, %36
  call void @View_BuildProjection(ptr noundef nonnull %11) #13, !dbg !1119
  %39 = icmp eq i32 %17, 0, !dbg !1120
  %40 = select i1 %39, i32 0, i32 257, !dbg !1121
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 512, !dbg !1122
  store i32 %40, ptr addrspace(271) %41, align 16, !dbg !1123
  %42 = select i1 %39, i32 254, i32 511, !dbg !1124
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 516, !dbg !1125
  store i32 %42, ptr addrspace(271) %43, align 4, !dbg !1126
  %44 = select i1 %20, i32 0, i32 226, !dbg !1127
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 520, !dbg !1128
  store i32 %44, ptr addrspace(271) %45, align 8, !dbg !1129
  %46 = select i1 %20, i32 221, i32 447, !dbg !1130
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 524, !dbg !1131
  store i32 %46, ptr addrspace(271) %47, align 4, !dbg !1132
  %48 = add nuw nsw i64 %10, 1, !dbg !1133
    #dbg_value(i64 %48, !1056, !DIExpression(), !1064)
  %49 = icmp eq i64 %48, 4, !dbg !1134
  br i1 %49, label %50, label %9, !dbg !1135, !llvm.loop !1136

50:                                               ; preds = %38
    #dbg_value(i64 4, !1056, !DIExpression(), !1064)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432) to ptr addrspace(271)), !1060, !DIExpression(), !1077)
  %51 = call ptr @memset(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432), i32 noundef 0, i32 noundef 608) #12, !dbg !1078
  store float 0x3FF2AAAAA0000000, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432) to ptr addrspace(271)), i32 560), align 16, !dbg !1140
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef 2.047000e+03, float noundef 1.935000e+03, float noundef 0x3FB9999980000000, float noundef 0x416FFFFFE0000000) #12, !dbg !1081
  %52 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432) to ptr addrspace(271)), i32 560), align 16, !dbg !1082
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432), !423, !DIExpression(), !1086)
    #dbg_value(ptr %2, !424, !DIExpression(), !1086)
    #dbg_value(float 2.165000e+02, !425, !DIExpression(), !1086)
    #dbg_value(float 1.000000e+00, !426, !DIExpression(), !1086)
    #dbg_value(float %52, !427, !DIExpression(), !1086)
    #dbg_value(float 2.048000e+03, !428, !DIExpression(), !1086)
    #dbg_value(float 2.160000e+03, !429, !DIExpression(), !1086)
    #dbg_value(float 1.000000e+00, !430, !DIExpression(), !1086)
    #dbg_value(float 1.087700e+07, !431, !DIExpression(), !1086)
    #dbg_value(float 0x3FD3333320000000, !432, !DIExpression(), !1086)
    #dbg_value(float 6.553600e+04, !433, !DIExpression(), !1086)
    #dbg_value(float 1.000000e+00, !434, !DIExpression(), !1086)
  %53 = call float @Port_WideFactor() #12, !dbg !1088
  %54 = fmul float %52, %53, !dbg !1141
    #dbg_value(float %54, !427, !DIExpression(), !1086)
  call void @Vec4_Copy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2960), ptr noundef nonnull %2) #12, !dbg !1091
  store float 2.165000e+02, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2996), align 4, !dbg !1142
  store float 2.048000e+03, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3008), align 16, !dbg !1143
  store float 2.160000e+03, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3012), align 4, !dbg !1144
  store float 1.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3016), align 8, !dbg !1145
  store float 1.087700e+07, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3020), align 4, !dbg !1146
  store float 0x3FD3333320000000, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3024), align 16, !dbg !1147
  store float 6.553600e+04, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3028), align 4, !dbg !1148
  store float 1.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3032), align 8, !dbg !1149
  store float 1.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3000), align 8, !dbg !1150
  store float %54, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3004), align 4, !dbg !1151
  %55 = fcmp ogt float %54, 1.000000e+00, !dbg !1152
  br i1 %55, label %56, label %58, !dbg !1153

56:                                               ; preds = %50
    #dbg_value(float %54, !435, !DIExpression(), !1114)
    #dbg_value(float 1.000000e+00, !438, !DIExpression(), !1114)
  store float 1.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3004), align 4, !dbg !1154
  %57 = fdiv float 1.000000e+00, %54, !dbg !1155
  store float %57, ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 3000), align 8, !dbg !1156
  br label %58, !dbg !1118

58:                                               ; preds = %56, %50
  call void @View_BuildProjection(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432)) #13, !dbg !1119
  store i32 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432) to ptr addrspace(271)), i32 512), align 16, !dbg !1157
  store i32 511, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432) to ptr addrspace(271)), i32 516), align 4, !dbg !1158
  store i32 226, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432) to ptr addrspace(271)), i32 520), align 8, !dbg !1159
  store i32 447, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @sPortQuad, i64 2432) to ptr addrspace(271)), i32 524), align 4, !dbg !1160
    #dbg_value(i64 5, !1056, !DIExpression(), !1064)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1161
  br label %59, !dbg !1162

59:                                               ; preds = %58, %1
  %60 = sext i32 %0 to i64, !dbg !1163
  %61 = getelementptr inbounds %struct.View, ptr @sPortQuad, i64 %60, !dbg !1164
  ret ptr %61, !dbg !1165
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1166 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1167 dso_local i32 @Port_Spectated(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1168 dso_local i32 @Port_QuarterFighter(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1169 dso_local void @BtlCharApi_GetCamPose(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ProjectPoint(ptr noundef %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #0 !dbg !1023 {
  %4 = alloca [4 x i32], align 16, !DIAssignID !1172
    #dbg_assign(i1 poison, !1022, !DIExpression(), !1172, ptr %4, !DIExpression(), !1173)
    #dbg_value(ptr %0, !1027, !DIExpression(), !1173)
    #dbg_value(ptr %1, !1028, !DIExpression(), !1173)
    #dbg_value(ptr %2, !1029, !DIExpression(), !1173)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1174
  %5 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1175
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1176
  br i1 %6, label %18, label %7, !dbg !1177

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 320, !dbg !1178
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1179
  %10 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %4, ptr noundef %9, ptr noundef %0) #12, !dbg !1180
  %11 = load i32, ptr %4, align 16, !dbg !1181
  store i32 %11, ptr %1, align 4, !dbg !1182
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1183
  %13 = load i32, ptr %12, align 4, !dbg !1184
  store i32 %13, ptr %2, align 4, !dbg !1185
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1186
  %15 = load i32, ptr %14, align 4, !dbg !1186
  %16 = icmp sgt i32 %15, 0, !dbg !1187
  %17 = zext i1 %16 to i32, !dbg !1188
  br label %18, !dbg !1189

18:                                               ; preds = %3, %7
  %19 = phi i32 [ %17, %7 ], [ 0, %3 ], !dbg !1173
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1190
  ret i32 %19, !dbg !1191
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_QuadCams(i32 noundef %0) local_unnamed_addr #0 !dbg !1192 {
    #dbg_value(i32 %0, !1194, !DIExpression(), !1196)
  store i32 %0, ptr @gPortViewPass, align 4, !dbg !1197
    #dbg_value(i32 0, !1195, !DIExpression(), !1196)
    #dbg_value(i32 0, !1195, !DIExpression(), !1196)
    #dbg_value(i32 0, !1198, !DIExpression(), !1201)
  %2 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1205
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1824, !dbg !1206
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 3136, !dbg !1207
  store ptr addrspace(271) %3, ptr addrspace(271) %4, align 16, !dbg !1208
  %5 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1209
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3136, !dbg !1210
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 16, !dbg !1210
  store ptr addrspace(271) %7, ptr @gBtlCamView, align 4, !dbg !1211
  tail call void @BtlCam_UpdateView(i32 noundef 0) #13, !dbg !1212
    #dbg_value(i32 1, !1195, !DIExpression(), !1196)
    #dbg_value(i32 1, !1198, !DIExpression(), !1201)
  %8 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1205
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2480, !dbg !1213
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 3136, !dbg !1207
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 16, !dbg !1214
  %11 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1209
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3136, !dbg !1210
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 16, !dbg !1210
  store ptr addrspace(271) %13, ptr @gBtlCamView, align 4, !dbg !1215
  tail call void @BtlCam_UpdateView(i32 noundef 1) #13, !dbg !1212
    #dbg_value(i32 2, !1195, !DIExpression(), !1196)
  ret void, !dbg !1216
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlCam_SelectView(i32 noundef %0) local_unnamed_addr #3 !dbg !1199 {
    #dbg_value(i32 %0, !1198, !DIExpression(), !1217)
  %2 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1218
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1824, !dbg !1219
  %4 = getelementptr inbounds %struct.BtlCamView, ptr addrspace(271) %3, i32 %0, !dbg !1220
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 3136, !dbg !1221
  store ptr addrspace(271) %4, ptr addrspace(271) %5, align 16, !dbg !1222
  %6 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1223
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3136, !dbg !1224
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 16, !dbg !1224
  store ptr addrspace(271) %8, ptr @gBtlCamView, align 4, !dbg !1225
  ret void, !dbg !1226
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCam_UpdateView(i32 noundef %0) local_unnamed_addr #0 !dbg !44 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1227
    #dbg_assign(i1 poison, !551, !DIExpression(), !1227, ptr %2, !DIExpression(), !1228)
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !1245
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1246
    #dbg_assign(i1 poison, !551, !DIExpression(), !1246, ptr %4, !DIExpression(), !1247)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !1250
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1251
    #dbg_assign(i1 poison, !551, !DIExpression(), !1251, ptr %6, !DIExpression(), !1252)
  %7 = alloca %struct.Mtx44, align 4, !DIAssignID !1255
    #dbg_value(i32 %0, !48, !DIExpression(), !1256)
  %8 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1257
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 3136, !dbg !1258
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 16, !dbg !1259
    #dbg_value(ptr addrspace(271) %10, !49, !DIExpression(), !1256)
  %11 = tail call i32 @BattleSide_GetObjId(i32 noundef %0) #12, !dbg !1260
    #dbg_value(i32 %11, !99, !DIExpression(), !1256)
  %12 = tail call i32 @Port_QuadMode() #12, !dbg !1261
  %13 = icmp ne i32 %12, 0, !dbg !1262
  %14 = icmp ult i32 %0, 2
  %15 = and i1 %14, %13, !dbg !1263
  br i1 %15, label %16, label %56, !dbg !1263

16:                                               ; preds = %1
  %17 = load i32, ptr @gPortViewPass, align 4, !dbg !1264
  %18 = shl nsw i32 %17, 1, !dbg !1265
  %19 = or disjoint i32 %18, %0, !dbg !1266
    #dbg_value(i32 %19, !100, !DIExpression(), !1267)
  %20 = tail call i32 @Port_QuarterFighter(i32 noundef %19) #12, !dbg !1268
  %21 = tail call i32 @Port_Spectated(i32 noundef %20) #12, !dbg !1269
    #dbg_value(i32 %21, !104, !DIExpression(), !1267)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 640, !dbg !1270
  store i32 1, ptr addrspace(271) %22, align 16, !dbg !1271
    #dbg_value(i32 %19, !975, !DIExpression(), !1272)
  %23 = icmp eq i32 %19, 2, !dbg !1274
  br i1 %23, label %24, label %27, !dbg !1275

24:                                               ; preds = %16
  %25 = tail call i32 @Port_QuadThree() #12, !dbg !1276
  %26 = icmp eq i32 %25, 0, !dbg !1277
  br i1 %26, label %27, label %28, !dbg !1278

27:                                               ; preds = %24, %16
  br label %28, !dbg !1279

28:                                               ; preds = %24, %27
  %29 = phi i32 [ %19, %27 ], [ 4, %24 ], !dbg !1280
  %30 = tail call fastcc ptr @Port_QuadLayout(i32 noundef %29) #13, !dbg !1281
  %p32fix.6 = addrspacecast ptr addrspace(271) %10 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(608) %p32fix.6, ptr noundef nonnull align 16 dereferenceable(608) %30, i64 608, i1 false), !dbg !1282
  %31 = tail call i32 @Port_FighterObjId(i32 noundef %21) #12, !dbg !1283
    #dbg_value(i32 %31, !99, !DIExpression(), !1256)
  %32 = zext nneg i32 %0 to i64, !dbg !1284
  %33 = getelementptr inbounds nuw i32, ptr @sPortViewObj, i64 %32, !dbg !1284
  store i32 %31, ptr %33, align 4, !dbg !1285
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 608, !dbg !1286
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1287
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 624, !dbg !1288
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1289
  tail call void @BtlCharApi_GetCamPose(i32 noundef %31, ptr noundef %35, ptr noundef %37) #12, !dbg !1290
  %38 = tail call i32 @BtlCharApi_HasCamPriority(i32 noundef %31) #12, !dbg !1291
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 648, !dbg !1292
  store i32 %38, ptr addrspace(271) %39, align 8, !dbg !1293
  %40 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1294
    #dbg_value(ptr %40, !855, !DIExpression(), !1295)
    #dbg_value(i32 1, !856, !DIExpression(), !1295)
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 64, !dbg !1296
  %42 = getelementptr inbounds nuw i8, ptr %40, i64 608, !dbg !1297
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 624, !dbg !1298
    #dbg_assign(i1 poison, !552, !DIExpression(), !1255, ptr %7, !DIExpression(), !1252)
    #dbg_value(ptr %40, !547, !DIExpression(), !1252)
    #dbg_value(ptr %41, !548, !DIExpression(), !1252)
    #dbg_value(ptr %42, !549, !DIExpression(), !1252)
    #dbg_value(ptr %43, !550, !DIExpression(), !1252)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1299
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1300
  %44 = load float, ptr %42, align 8, !dbg !1301
  %45 = fneg float %44, !dbg !1302
  store float %45, ptr %6, align 4, !dbg !1303, !DIAssignID !1304
    #dbg_assign(float %45, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1304, ptr %6, !DIExpression(), !1252)
  %46 = getelementptr inbounds nuw i8, ptr %40, i64 612, !dbg !1305
  %47 = load float, ptr %46, align 4, !dbg !1305
  %48 = fneg float %47, !dbg !1306
  %49 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1307
  store float %48, ptr %49, align 4, !dbg !1308, !DIAssignID !1309
    #dbg_assign(float %48, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1309, ptr %49, !DIExpression(), !1252)
  %50 = getelementptr inbounds nuw i8, ptr %40, i64 616, !dbg !1310
  %51 = load float, ptr %50, align 8, !dbg !1310
  %52 = fneg float %51, !dbg !1311
  %53 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1312
  store float %52, ptr %53, align 4, !dbg !1313, !DIAssignID !1314
    #dbg_assign(float %52, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1314, ptr %53, !DIExpression(), !1252)
  %54 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1315
  store float 1.000000e+00, ptr %54, align 4, !dbg !1316, !DIAssignID !1317
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1317, ptr %54, !DIExpression(), !1252)
  %55 = getelementptr inbounds nuw i8, ptr %40, i64 636, !dbg !1318
  store float 1.000000e+00, ptr %55, align 4, !dbg !1319
  call void @Vu0View_SetRotTrans(ptr noundef nonnull %43, ptr noundef nonnull %6) #12, !dbg !1320
  call void @Vu0View_StoreMtx(ptr noundef nonnull %7) #12, !dbg !1321
  call void @Mtx_Copy(ptr noundef %40, ptr noundef nonnull %7) #12, !dbg !1322
  call void @Mtx_Copy(ptr noundef nonnull %41, ptr noundef nonnull %7) #12, !dbg !1323
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1324
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1324
  call void @View_UpdateMatrices(ptr noundef %40, ptr noundef nonnull %42) #13, !dbg !1325
    #dbg_value(ptr %40, !590, !DIExpression(), !1326)
    #dbg_value(i32 1, !591, !DIExpression(), !1326)
  br label %224

56:                                               ; preds = %1
  %57 = tail call i32 @Port_FusionViews(i32 noundef -1) #12, !dbg !1328
    #dbg_value(i32 %57, !105, !DIExpression(), !1329)
  %58 = add i32 %57, -1, !dbg !1330
  %59 = icmp ult i32 %58, 2, !dbg !1330
  br i1 %59, label %60, label %70, !dbg !1330

60:                                               ; preds = %56
  %61 = icmp ne i32 %57, 1, !dbg !1331
  %62 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1332
  %63 = icmp eq i32 %0, 0, !dbg !1333
  %64 = select i1 %63, i32 1, i32 2, !dbg !1333
  %65 = select i1 %61, i32 %64, i32 0, !dbg !1333
    #dbg_value(ptr %62, !785, !DIExpression(), !1334)
    #dbg_value(i32 %65, !786, !DIExpression(), !1334)
  %66 = zext i1 %61 to i32, !dbg !1336
  %67 = getelementptr inbounds nuw i8, ptr %62, i64 640, !dbg !1337
  store i32 %66, ptr %67, align 16, !dbg !1337
  %68 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1338
  %69 = getelementptr inbounds nuw %struct.View, ptr addrspace(271) %68, i32 %65, !dbg !1339
  %p32fix.7 = addrspacecast ptr addrspace(271) %69 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %62, ptr noundef align 16 dereferenceable(608) %p32fix.7, i64 608, i1 false), !dbg !1340
  br label %110, !dbg !1341

70:                                               ; preds = %56
  %71 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !1342
  %72 = icmp eq i32 %71, 0, !dbg !1343
  br i1 %72, label %110, label %73, !dbg !1344

73:                                               ; preds = %70
    #dbg_value(i32 1, !1239, !DIExpression(), !1345)
    #dbg_value(i32 0, !1240, !DIExpression(), !1345)
  %74 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !1346
  %75 = icmp eq i32 %74, 0, !dbg !1347
  br i1 %75, label %110, label %76, !dbg !1348

76:                                               ; preds = %73
  %77 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1349
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 3136, !dbg !1350
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 16, !dbg !1351
    #dbg_value(ptr addrspace(271) %79, !1241, !DIExpression(), !1352)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 640, !dbg !1353
  %81 = load i32, ptr addrspace(271) %80, align 16, !dbg !1353
  %82 = icmp eq i32 %81, 1, !dbg !1354
  br i1 %82, label %110, label %83, !dbg !1355

83:                                               ; preds = %76
  %84 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1356
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 644, !dbg !1358
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1358
  %87 = icmp eq i32 %86, 0, !dbg !1360
  %88 = select i1 %87, i32 1, i32 2, !dbg !1361
    #dbg_value(ptr %84, !785, !DIExpression(), !1362)
    #dbg_value(i32 %88, !786, !DIExpression(), !1362)
  %89 = getelementptr inbounds nuw i8, ptr %84, i64 640, !dbg !1364
  store i32 1, ptr %89, align 16, !dbg !1364
  %90 = getelementptr inbounds nuw %struct.View, ptr addrspace(271) %77, i32 %88, !dbg !1365
  %p32fix.8 = addrspacecast ptr addrspace(271) %90 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %84, ptr noundef nonnull align 16 dereferenceable(608) %p32fix.8, i64 608, i1 false), !dbg !1366
  %91 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1368
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 3136, !dbg !1369
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 16, !dbg !1369
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !1368
    #dbg_value(ptr %94, !855, !DIExpression(), !1370)
    #dbg_value(i32 0, !856, !DIExpression(), !1370)
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 64, !dbg !1371
  %96 = getelementptr inbounds nuw i8, ptr %94, i64 608, !dbg !1372
  %97 = getelementptr inbounds nuw i8, ptr %94, i64 624, !dbg !1373
    #dbg_assign(i1 poison, !552, !DIExpression(), !1245, ptr %3, !DIExpression(), !1228)
    #dbg_value(ptr %94, !547, !DIExpression(), !1228)
    #dbg_value(ptr %95, !548, !DIExpression(), !1228)
    #dbg_value(ptr %96, !549, !DIExpression(), !1228)
    #dbg_value(ptr %97, !550, !DIExpression(), !1228)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !1374
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1375
  %98 = load float, ptr %96, align 4, !dbg !1376
  %99 = fneg float %98, !dbg !1377
  store float %99, ptr %2, align 4, !dbg !1378, !DIAssignID !1379
    #dbg_assign(float %99, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1379, ptr %2, !DIExpression(), !1228)
  %100 = getelementptr inbounds nuw i8, ptr %94, i64 612, !dbg !1380
  %101 = load float, ptr %100, align 4, !dbg !1380
  %102 = fneg float %101, !dbg !1381
  %103 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1382
  store float %102, ptr %103, align 4, !dbg !1383, !DIAssignID !1384
    #dbg_assign(float %102, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1384, ptr %103, !DIExpression(), !1228)
  %104 = getelementptr inbounds nuw i8, ptr %94, i64 616, !dbg !1385
  %105 = load float, ptr %104, align 4, !dbg !1385
  %106 = fneg float %105, !dbg !1386
  %107 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1387
  store float %106, ptr %107, align 4, !dbg !1388, !DIAssignID !1389
    #dbg_assign(float %106, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1389, ptr %107, !DIExpression(), !1228)
  %108 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1390
  store float 1.000000e+00, ptr %108, align 4, !dbg !1391, !DIAssignID !1392
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1392, ptr %108, !DIExpression(), !1228)
  %109 = getelementptr inbounds nuw i8, ptr %94, i64 636, !dbg !1393
  store float 1.000000e+00, ptr %109, align 4, !dbg !1394
  call void @Vu0View_SetRotTrans(ptr noundef nonnull %97, ptr noundef nonnull %2) #12, !dbg !1395
  call void @Vu0View_StoreMtx(ptr noundef nonnull %3) #12, !dbg !1396
  call void @Mtx_Copy(ptr noundef %94, ptr noundef nonnull %3) #12, !dbg !1397
  call void @Mtx_Copy(ptr noundef nonnull %95, ptr noundef nonnull %3) #12, !dbg !1398
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1399
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1399
  call void @View_UpdateMatrices(ptr noundef %94, ptr noundef nonnull %96) #13, !dbg !1400
  br label %110, !dbg !1401

110:                                              ; preds = %83, %76, %73, %70, %60
    #dbg_value(i32 2, !107, !DIExpression(), !1402)
  %111 = icmp eq i32 %0, 1
  %112 = load i32, ptr @gPortExtraObjs, align 4, !dbg !1403
  %113 = icmp sgt i32 %112, 0, !dbg !1403
  %114 = select i1 %111, i1 %113, i1 false, !dbg !1403
  br i1 %114, label %115, label %124, !dbg !1405

115:                                              ; preds = %110, %120
  %116 = phi i32 [ %121, %120 ], [ 2, %110 ]
    #dbg_value(i32 %116, !107, !DIExpression(), !1402)
  %117 = call i32 @BtlCharApi_HasCamPriority(i32 noundef %116) #12, !dbg !1406
  %118 = call i32 @BtlCharApi_HasCamPriority(i32 noundef %11) #12, !dbg !1409
  %119 = icmp sgt i32 %117, %118, !dbg !1410
  br i1 %119, label %124, label %120, !dbg !1411

120:                                              ; preds = %115
  %121 = add nuw nsw i32 %116, 1, !dbg !1412
    #dbg_value(i32 %121, !107, !DIExpression(), !1402)
  %122 = load i32, ptr @gPortExtraObjs, align 4, !dbg !1413
  %123 = icmp sgt i32 %116, %122, !dbg !1413
  br i1 %123, label %124, label %115, !dbg !1414, !llvm.loop !1415

124:                                              ; preds = %120, %115, %110
  %125 = phi i32 [ %11, %110 ], [ %116, %115 ], [ %11, %120 ], !dbg !1256
    #dbg_value(i32 %125, !99, !DIExpression(), !1256)
  %126 = call i32 @Port_Spectated(i32 noundef %0) #12, !dbg !1418
    #dbg_value(i32 %126, !109, !DIExpression(), !1419)
  %127 = call i32 @Port_FusionViews(i32 noundef -1) #12, !dbg !1420
  %128 = icmp sgt i32 %127, 0, !dbg !1423
  br i1 %128, label %129, label %132, !dbg !1424

129:                                              ; preds = %124
  %130 = call i32 @Port_FusionViews(i32 noundef %0) #12, !dbg !1425
  %131 = call i32 @Port_Spectated(i32 noundef %130) #12, !dbg !1426
    #dbg_value(i32 %131, !109, !DIExpression(), !1419)
  br label %132, !dbg !1427

132:                                              ; preds = %129, %124
  %133 = phi i32 [ %131, %129 ], [ %126, %124 ], !dbg !1419
    #dbg_value(i32 %133, !109, !DIExpression(), !1419)
  %134 = call i32 @Port_TagTourActive() #12, !dbg !1428
  %135 = icmp eq i32 %134, 0, !dbg !1430
  br i1 %135, label %139, label %136, !dbg !1431

136:                                              ; preds = %132
  %137 = call i32 @Port_TagTourViews() #12, !dbg !1432
  %138 = icmp eq i32 %137, 2, !dbg !1433
  br i1 %138, label %142, label %139, !dbg !1434

139:                                              ; preds = %136, %132
  %140 = call i32 @Port_CoopPlayerViews() #12, !dbg !1435
  %141 = icmp eq i32 %140, 2, !dbg !1436
  br i1 %141, label %142, label %145, !dbg !1437

142:                                              ; preds = %139, %136
  %143 = call i32 @Port_QuarterFighter(i32 noundef %0) #12, !dbg !1438
  %144 = call i32 @Port_Spectated(i32 noundef %143) #12, !dbg !1440
    #dbg_value(i32 %144, !109, !DIExpression(), !1419)
  br label %145, !dbg !1441

145:                                              ; preds = %142, %139
  %146 = phi i32 [ %144, %142 ], [ %133, %139 ], !dbg !1419
    #dbg_value(i32 %146, !109, !DIExpression(), !1419)
  %147 = icmp eq i32 %146, %0, !dbg !1442
  br i1 %147, label %154, label %148, !dbg !1444

148:                                              ; preds = %145
  %149 = icmp sgt i32 %146, 1, !dbg !1445
  br i1 %149, label %150, label %152, !dbg !1447

150:                                              ; preds = %148
  %151 = call i32 @Port_FighterObjId(i32 noundef %146) #12, !dbg !1448
  br label %154, !dbg !1449

152:                                              ; preds = %148
  %153 = call i32 @BattleSide_GetObjId(i32 noundef %146) #12, !dbg !1450
  br label %154, !dbg !1449

154:                                              ; preds = %150, %152, %145
  %155 = phi i32 [ %125, %145 ], [ %151, %150 ], [ %153, %152 ], !dbg !1256
    #dbg_value(i32 %155, !99, !DIExpression(), !1256)
  br i1 %14, label %156, label %167, !dbg !1451

156:                                              ; preds = %154
  %157 = icmp eq i32 %0, 0, !dbg !1452
  %158 = call i32 @Port_StoryCameraActor() #12, !dbg !1453
    #dbg_value(i32 %158, !111, !DIExpression(), !1454)
  %159 = icmp sgt i32 %158, -1, !dbg !1455
  %160 = and i1 %157, %159, !dbg !1457
  br i1 %160, label %161, label %163, !dbg !1457

161:                                              ; preds = %156
  %162 = call i32 @Port_FighterObjId(i32 noundef %158) #12, !dbg !1458
    #dbg_value(i32 %162, !99, !DIExpression(), !1256)
  br label %163, !dbg !1459

163:                                              ; preds = %161, %156
  %164 = phi i32 [ %162, %161 ], [ %155, %156 ], !dbg !1256
    #dbg_value(i32 %164, !99, !DIExpression(), !1256)
  %165 = zext nneg i32 %0 to i64, !dbg !1460
  %166 = getelementptr inbounds nuw i32, ptr @sPortViewObj, i64 %165, !dbg !1460
  store i32 %164, ptr %166, align 4, !dbg !1461
  br label %167, !dbg !1462

167:                                              ; preds = %154, %163
  %168 = phi i32 [ %164, %163 ], [ %155, %154 ], !dbg !1256
    #dbg_value(i32 %168, !99, !DIExpression(), !1256)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 608, !dbg !1463
  %170 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !1464
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 624, !dbg !1465
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !1466
  call void @BtlCharApi_GetCamPose(i32 noundef %168, ptr noundef %170, ptr noundef %172) #12, !dbg !1467
  %173 = call i32 @BtlCharApi_HasCamPriority(i32 noundef %168) #12, !dbg !1468
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 648, !dbg !1469
  store i32 %173, ptr addrspace(271) %174, align 8, !dbg !1470
  %175 = load i32, ptr @BtlCam_UpdateView.trace, align 4, !dbg !1471
  %176 = icmp slt i32 %175, 0, !dbg !1474
  br i1 %176, label %177, label %181, !dbg !1475

177:                                              ; preds = %167
  %178 = call ptr @getenv(ptr noundef nonnull @.str) #12, !dbg !1476
  %179 = icmp ne ptr %178, null, !dbg !1477
  %180 = zext i1 %179 to i32, !dbg !1478
  store i32 %180, ptr @BtlCam_UpdateView.trace, align 4, !dbg !1479
  br label %181, !dbg !1480

181:                                              ; preds = %177, %167
  %182 = phi i32 [ %180, %177 ], [ %175, %167 ], !dbg !1481
  %183 = icmp eq i32 %182, 0, !dbg !1483
  br i1 %183, label %207, label %184, !dbg !1484

184:                                              ; preds = %181
  %185 = call i32 @Port_StoryActive() #12, !dbg !1485
  %186 = icmp ne i32 %185, 0, !dbg !1486
  %187 = and i1 %14, %186, !dbg !1487
  br i1 %187, label %188, label %207, !dbg !1487

188:                                              ; preds = %184
  %189 = zext nneg i32 %0 to i64, !dbg !1488
  %190 = getelementptr inbounds nuw i32, ptr @BtlCam_UpdateView.ticks, i64 %189, !dbg !1488
  %191 = load i32, ptr %190, align 4, !dbg !1489
  %192 = add nsw i32 %191, 1, !dbg !1490
  store i32 %192, ptr %190, align 4, !dbg !1491
  %193 = srem i32 %191, 30, !dbg !1492
  %194 = icmp eq i32 %193, 0, !dbg !1493
  br i1 %194, label %195, label %207, !dbg !1494

195:                                              ; preds = %188
  %196 = load i32, ptr addrspace(271) %174, align 8, !dbg !1495
  %197 = load float, ptr addrspace(271) %169, align 16, !dbg !1497
  %198 = fptosi float %197 to i32, !dbg !1498
  call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %0, i32 noundef %168, i32 noundef %196, i32 noundef %198) #12, !dbg !1499
  %199 = load float, ptr addrspace(271) %169, align 16, !dbg !1500
  %200 = fptosi float %199 to i32, !dbg !1501
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 612, !dbg !1502
  %202 = load float, ptr addrspace(271) %201, align 4, !dbg !1502
  %203 = fptosi float %202 to i32, !dbg !1503
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 616, !dbg !1504
  %205 = load float, ptr addrspace(271) %204, align 8, !dbg !1504
  %206 = fptosi float %205 to i32, !dbg !1505
  call void @Port_Dbg3(ptr noundef nonnull @.str.2, i32 noundef %0, i32 noundef %200, i32 noundef %203, i32 noundef %206) #12, !dbg !1506
  br label %207, !dbg !1507

207:                                              ; preds = %195, %188, %184, %181
  %208 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1508
    #dbg_value(ptr %208, !855, !DIExpression(), !1509)
    #dbg_value(i32 1, !856, !DIExpression(), !1509)
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 64, !dbg !1510
  %210 = getelementptr inbounds nuw i8, ptr %208, i64 608, !dbg !1511
  %211 = getelementptr inbounds nuw i8, ptr %208, i64 624, !dbg !1512
    #dbg_assign(i1 poison, !552, !DIExpression(), !1250, ptr %5, !DIExpression(), !1247)
    #dbg_value(ptr %208, !547, !DIExpression(), !1247)
    #dbg_value(ptr %209, !548, !DIExpression(), !1247)
    #dbg_value(ptr %210, !549, !DIExpression(), !1247)
    #dbg_value(ptr %211, !550, !DIExpression(), !1247)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1513
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1514
  %212 = load float, ptr %210, align 4, !dbg !1515
  %213 = fneg float %212, !dbg !1516
  store float %213, ptr %4, align 4, !dbg !1517, !DIAssignID !1518
    #dbg_assign(float %213, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1518, ptr %4, !DIExpression(), !1247)
  %214 = getelementptr inbounds nuw i8, ptr %208, i64 612, !dbg !1519
  %215 = load float, ptr %214, align 4, !dbg !1519
  %216 = fneg float %215, !dbg !1520
  %217 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1521
  store float %216, ptr %217, align 4, !dbg !1522, !DIAssignID !1523
    #dbg_assign(float %216, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1523, ptr %217, !DIExpression(), !1247)
  %218 = getelementptr inbounds nuw i8, ptr %208, i64 616, !dbg !1524
  %219 = load float, ptr %218, align 4, !dbg !1524
  %220 = fneg float %219, !dbg !1525
  %221 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1526
  store float %220, ptr %221, align 4, !dbg !1527, !DIAssignID !1528
    #dbg_assign(float %220, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1528, ptr %221, !DIExpression(), !1247)
  %222 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1529
  store float 1.000000e+00, ptr %222, align 4, !dbg !1530, !DIAssignID !1531
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1531, ptr %222, !DIExpression(), !1247)
  %223 = getelementptr inbounds nuw i8, ptr %208, i64 636, !dbg !1532
  store float 1.000000e+00, ptr %223, align 4, !dbg !1533
  call void @Vu0View_SetRotTrans(ptr noundef nonnull %211, ptr noundef nonnull %4) #12, !dbg !1534
  call void @Vu0View_StoreMtx(ptr noundef nonnull %5) #12, !dbg !1535
  call void @Mtx_Copy(ptr noundef %208, ptr noundef nonnull %5) #12, !dbg !1536
  call void @Mtx_Copy(ptr noundef nonnull %209, ptr noundef nonnull %5) #12, !dbg !1537
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1538
  call void @View_UpdateMatrices(ptr noundef %208, ptr noundef nonnull %210) #13, !dbg !1539
    #dbg_value(ptr %208, !590, !DIExpression(), !1540)
    #dbg_value(i32 1, !591, !DIExpression(), !1540)
  br label %224, !dbg !1542

224:                                              ; preds = %207, %28
  %225 = addrspacecast ptr addrspace(271) %10 to ptr
  %226 = getelementptr inbounds nuw i8, ptr %225, i64 320, !dbg !1543
  call void @Vu0Screen_LoadMtx(ptr noundef nonnull %226) #12, !dbg !1545
  %227 = getelementptr inbounds nuw i8, ptr %225, i64 384, !dbg !1546
  call void @Vu0Clip_LoadMtx(ptr noundef nonnull %227) #12, !dbg !1547
  call void @View_ApplyScissor(ptr noundef nonnull %225) #12, !dbg !1548
  store ptr addrspace(271) %10, ptr @gBtlCamView, align 4, !dbg !1549
  ret void, !dbg !1550
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_QuadViews(i32 noundef %0) local_unnamed_addr #0 !dbg !1551 {
    #dbg_value(i32 %0, !1553, !DIExpression(), !1557)
  %2 = tail call ptr @Battle_GetWork() #12, !dbg !1558
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 6640, !dbg !1559
  %4 = load i64, ptr %3, align 8, !dbg !1559
    #dbg_value(i64 %4, !1554, !DIExpression(DW_OP_constu, 256, DW_OP_and, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1557)
    #dbg_value(i32 %0, !957, !DIExpression(), !1560)
  %5 = icmp eq i32 %0, 1, !dbg !1562
  br i1 %5, label %6, label %10, !dbg !1563

6:                                                ; preds = %1
  %7 = tail call i32 @Port_QuadThree() #12, !dbg !1564
  %8 = icmp eq i32 %7, 0, !dbg !1565
  %9 = select i1 %8, i32 2, i32 1, !dbg !1566
  br label %10

10:                                               ; preds = %1, %6
  %11 = phi i32 [ 2, %1 ], [ %9, %6 ], !dbg !1560
    #dbg_value(i32 %11, !1556, !DIExpression(), !1557)
    #dbg_value(i32 %0, !1194, !DIExpression(), !1567)
  store i32 %0, ptr @gPortViewPass, align 4, !dbg !1569
    #dbg_value(i32 0, !1195, !DIExpression(), !1567)
    #dbg_value(i32 0, !1195, !DIExpression(), !1567)
    #dbg_value(i32 0, !1198, !DIExpression(), !1570)
  %12 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1572
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1824, !dbg !1573
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3136, !dbg !1574
  store ptr addrspace(271) %13, ptr addrspace(271) %14, align 16, !dbg !1575
  %15 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1576
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 3136, !dbg !1577
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 16, !dbg !1577
  store ptr addrspace(271) %17, ptr @gBtlCamView, align 4, !dbg !1578
  tail call void @BtlCam_UpdateView(i32 noundef 0) #13, !dbg !1579
    #dbg_value(i32 1, !1195, !DIExpression(), !1567)
    #dbg_value(i32 1, !1198, !DIExpression(), !1570)
  %18 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1572
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2480, !dbg !1580
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 3136, !dbg !1574
  store ptr addrspace(271) %19, ptr addrspace(271) %20, align 16, !dbg !1581
  %21 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1576
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 3136, !dbg !1577
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 16, !dbg !1577
  store ptr addrspace(271) %23, ptr @gBtlCamView, align 4, !dbg !1582
  tail call void @BtlCam_UpdateView(i32 noundef 1) #13, !dbg !1579
    #dbg_value(i32 2, !1195, !DIExpression(), !1567)
  %24 = tail call ptr @Battle_GetWork() #12, !dbg !1583
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 6640, !dbg !1584
  %26 = load i64, ptr %25, align 8, !dbg !1585
  %27 = and i64 %26, -257, !dbg !1586
  store i64 %27, ptr %25, align 8, !dbg !1587
    #dbg_value(i32 0, !1555, !DIExpression(), !1557)
  br label %28, !dbg !1588

28:                                               ; preds = %10, %28
  %29 = phi i32 [ 0, %10 ], [ %37, %28 ]
    #dbg_value(i32 %29, !1555, !DIExpression(), !1557)
    #dbg_value(i32 %29, !1198, !DIExpression(), !1589)
  %30 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1593
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1824, !dbg !1594
  %32 = getelementptr inbounds nuw %struct.BtlCamView, ptr addrspace(271) %31, i32 %29, !dbg !1595
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 3136, !dbg !1596
  store ptr addrspace(271) %32, ptr addrspace(271) %33, align 16, !dbg !1597
  %34 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1598
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 3136, !dbg !1599
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 16, !dbg !1599
  store ptr addrspace(271) %36, ptr @gBtlCamView, align 4, !dbg !1600
  tail call void @BtlCam_ApplyView(i32 noundef 0) #13, !dbg !1601
  tail call void @BtlObj_UpdateVisibility(i32 noundef %29) #12, !dbg !1602
  %37 = add nuw nsw i32 %29, 1, !dbg !1603
    #dbg_value(i32 %37, !1555, !DIExpression(), !1557)
  %38 = icmp eq i32 %37, %11, !dbg !1604
  br i1 %38, label %39, label %28, !dbg !1605, !llvm.loop !1606

39:                                               ; preds = %28
  %40 = icmp eq i32 %11, 2, !dbg !1609
  %41 = zext i1 %40 to i32, !dbg !1609
  tail call void @BtlObj_FinishVisibility(i32 noundef %41) #12, !dbg !1610
  %42 = icmp eq i32 %11, 1, !dbg !1611
  br i1 %42, label %43, label %50, !dbg !1613

43:                                               ; preds = %39
    #dbg_value(i32 0, !1198, !DIExpression(), !1614)
  %44 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1617
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1824, !dbg !1618
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 3136, !dbg !1619
  store ptr addrspace(271) %45, ptr addrspace(271) %46, align 16, !dbg !1620
  %47 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1621
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 3136, !dbg !1622
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 16, !dbg !1622
  store ptr addrspace(271) %49, ptr @gBtlCamView, align 4, !dbg !1623
  tail call void @BtlCam_ApplyView(i32 noundef 1) #13, !dbg !1624
  br label %50, !dbg !1625

50:                                               ; preds = %43, %39
  %51 = and i64 %4, 256, !dbg !1626
    #dbg_value(i64 %51, !1554, !DIExpression(), !1557)
  %52 = tail call ptr @Battle_GetWork() #12, !dbg !1627
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 6640, !dbg !1628
  %54 = load i64, ptr %53, align 8, !dbg !1629
  %55 = or i64 %54, %51, !dbg !1630
  store i64 %55, ptr %53, align 8, !dbg !1631
  ret void, !dbg !1632
}

; Function Attrs: noimplicitfloat
declare !dbg !1633 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCam_ApplyView(i32 noundef %0) local_unnamed_addr #0 !dbg !137 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1791
    #dbg_assign(i1 poison, !551, !DIExpression(), !1791, ptr %2, !DIExpression(), !1792)
  %3 = alloca %struct.Mtx44, align 4, !DIAssignID !1796
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1797
    #dbg_assign(i1 poison, !140, !DIExpression(), !1797, ptr %4, !DIExpression(), !1798)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1799
    #dbg_assign(i1 poison, !142, !DIExpression(), !1799, ptr %5, !DIExpression(), !1798)
    #dbg_value(i32 %0, !139, !DIExpression(), !1800)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1801
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1801
  %6 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1802
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1803
  br i1 %7, label %34, label %8, !dbg !1804

8:                                                ; preds = %1
  %9 = call i32 @Port_StoryPiercingCamera(ptr noundef nonnull %4, ptr noundef nonnull %5) #12, !dbg !1805
  %10 = icmp eq i32 %9, 0, !dbg !1806
  br i1 %10, label %34, label %11, !dbg !1807

11:                                               ; preds = %8
  %12 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1808
  %p32fix.9 = addrspacecast ptr addrspace(271) %12 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) @BtlCam_ApplyView.impact, ptr noundef align 16 dereferenceable(608) %p32fix.9, i64 608, i1 false), !dbg !1809
    #dbg_assign(i1 poison, !552, !DIExpression(), !1796, ptr %3, !DIExpression(), !1792)
    #dbg_value(ptr @BtlCam_ApplyView.impact, !547, !DIExpression(), !1792)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @BtlCam_ApplyView.impact, i64 64), !548, !DIExpression(), !1792)
    #dbg_value(ptr %4, !549, !DIExpression(), !1792)
    #dbg_value(ptr %5, !550, !DIExpression(), !1792)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !1810
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1811
  %13 = load float, ptr %4, align 4, !dbg !1812
  %14 = fneg float %13, !dbg !1813
  store float %14, ptr %2, align 4, !dbg !1814, !DIAssignID !1815
    #dbg_assign(float %14, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1815, ptr %2, !DIExpression(), !1792)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1816
  %16 = load float, ptr %15, align 4, !dbg !1816
  %17 = fneg float %16, !dbg !1817
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1818
  store float %17, ptr %18, align 4, !dbg !1819, !DIAssignID !1820
    #dbg_assign(float %17, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1820, ptr %18, !DIExpression(), !1792)
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1821
  %20 = load float, ptr %19, align 4, !dbg !1821
  %21 = fneg float %20, !dbg !1822
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1823
  store float %21, ptr %22, align 4, !dbg !1824, !DIAssignID !1825
    #dbg_assign(float %21, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1825, ptr %22, !DIExpression(), !1792)
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1826
  store float 1.000000e+00, ptr %23, align 4, !dbg !1827, !DIAssignID !1828
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1828, ptr %23, !DIExpression(), !1792)
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1829
  store float 1.000000e+00, ptr %24, align 4, !dbg !1830, !DIAssignID !1831
    #dbg_assign(float 1.000000e+00, !142, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1831, ptr %24, !DIExpression(), !1798)
  call void @Vu0View_SetRotTrans(ptr noundef nonnull %5, ptr noundef nonnull %2) #12, !dbg !1832
  call void @Vu0View_StoreMtx(ptr noundef nonnull %3) #12, !dbg !1833
  call void @Mtx_Copy(ptr noundef nonnull @BtlCam_ApplyView.impact, ptr noundef nonnull %3) #12, !dbg !1834
  call void @Mtx_Copy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @BtlCam_ApplyView.impact, i64 64), ptr noundef nonnull %3) #12, !dbg !1835
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1836
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1836
  call void @View_UpdateMatrices(ptr noundef nonnull @BtlCam_ApplyView.impact, ptr noundef nonnull %4) #13, !dbg !1837
  %25 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1838
  %p32fix.10 = addrspacecast ptr addrspace(271) %25 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(608) %p32fix.10, ptr noundef nonnull align 16 dereferenceable(608) @BtlCam_ApplyView.impact, i64 608, i1 false), !dbg !1839
  %26 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1840
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1841
    #dbg_value(ptr %27, !590, !DIExpression(), !1842)
    #dbg_value(i32 %0, !591, !DIExpression(), !1842)
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 320, !dbg !1844
  call void @Vu0Screen_LoadMtx(ptr noundef nonnull %28) #12, !dbg !1845
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 384, !dbg !1846
  call void @Vu0Clip_LoadMtx(ptr noundef nonnull %29) #12, !dbg !1847
  %30 = icmp eq i32 %0, 0, !dbg !1848
  br i1 %30, label %32, label %31, !dbg !1849

31:                                               ; preds = %11
  call void @View_ApplyScissor(ptr noundef nonnull %27) #12, !dbg !1850
  br label %32, !dbg !1851

32:                                               ; preds = %31, %11
  %33 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1852
  store ptr addrspace(271) %33, ptr @gBtlCamView, align 4, !dbg !1853
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1854
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1854
  br label %50

34:                                               ; preds = %8, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1854
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1854
  %35 = call i32 @Port_StoryApplyFixedCamera() #12, !dbg !1855
  %36 = icmp eq i32 %35, 0, !dbg !1858
  br i1 %36, label %40, label %37, !dbg !1859

37:                                               ; preds = %34
  %38 = call i32 @DemoCam_Update() #12, !dbg !1860
  %39 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !1862
  store ptr addrspace(271) %39, ptr @gBtlCamView, align 4, !dbg !1863
  br label %50, !dbg !1864

40:                                               ; preds = %34
  %41 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1865
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 3136, !dbg !1866
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 16, !dbg !1866
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1867
    #dbg_value(ptr %44, !590, !DIExpression(), !1868)
    #dbg_value(i32 %0, !591, !DIExpression(), !1868)
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 320, !dbg !1870
  call void @Vu0Screen_LoadMtx(ptr noundef nonnull %45) #12, !dbg !1871
  %46 = getelementptr inbounds nuw i8, ptr %44, i64 384, !dbg !1872
  call void @Vu0Clip_LoadMtx(ptr noundef nonnull %46) #12, !dbg !1873
  %47 = icmp eq i32 %0, 0, !dbg !1874
  br i1 %47, label %49, label %48, !dbg !1875

48:                                               ; preds = %40
  call void @View_ApplyScissor(ptr noundef nonnull %44) #12, !dbg !1876
  br label %49, !dbg !1877

49:                                               ; preds = %40, %48
  store ptr addrspace(271) %43, ptr @gBtlCamView, align 4, !dbg !1878
  br label %50, !dbg !1879

50:                                               ; preds = %32, %49, %37
  ret void, !dbg !1880
}

; Function Attrs: noimplicitfloat
declare !dbg !1881 dso_local void @BtlObj_UpdateVisibility(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1882 dso_local void @BtlObj_FinishVisibility(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Port_ViewOwnObj(i32 noundef %0) local_unnamed_addr #5 !dbg !1883 {
    #dbg_value(i32 %0, !1885, !DIExpression(), !1886)
  %2 = icmp ult i32 %0, 2, !dbg !1887
  br i1 %2, label %3, label %8, !dbg !1888

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !1889
  %5 = getelementptr inbounds nuw i32, ptr @sPortViewObj, i64 %4, !dbg !1889
  %6 = load i32, ptr %5, align 4, !dbg !1889
  %7 = icmp sgt i32 %6, -1, !dbg !1890
  br i1 %7, label %9, label %8, !dbg !1891

8:                                                ; preds = %3, %1
  br label %9, !dbg !1892

9:                                                ; preds = %3, %8
  %10 = phi i32 [ %0, %8 ], [ %6, %3 ], !dbg !1893
  ret i32 %10, !dbg !1894
}

; Function Attrs: noimplicitfloat
declare !dbg !1895 dso_local i32 @BattleSide_GetObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1896 dso_local i32 @Port_QuadMode() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1897 dso_local i32 @BtlCharApi_HasCamPriority(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1898 dso_local i32 @Port_FusionViews(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCam_SetLayout(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1235 {
    #dbg_value(i32 %0, !1239, !DIExpression(), !1901)
    #dbg_value(i32 %1, !1240, !DIExpression(), !1901)
  %3 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !1902
  %4 = icmp eq i32 %3, 0, !dbg !1903
  br i1 %4, label %30, label %5, !dbg !1904

5:                                                ; preds = %2
  %6 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1905
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3136, !dbg !1906
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 16, !dbg !1907
    #dbg_value(ptr addrspace(271) %8, !1241, !DIExpression(), !1908)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 640, !dbg !1909
  %10 = load i32, ptr addrspace(271) %9, align 16, !dbg !1909
  %11 = icmp eq i32 %0, %10, !dbg !1910
  br i1 %11, label %30, label %12, !dbg !1911

12:                                               ; preds = %5
  %13 = icmp eq i32 %0, 1, !dbg !1912
  %14 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1913
  br i1 %13, label %15, label %22, !dbg !1914

15:                                               ; preds = %12
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 644, !dbg !1915
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1915
  %18 = icmp eq i32 %17, 0, !dbg !1916
  %19 = select i1 %18, i32 1, i32 2, !dbg !1917
    #dbg_value(ptr %14, !785, !DIExpression(), !1918)
    #dbg_value(i32 %19, !786, !DIExpression(), !1918)
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 640, !dbg !1920
  store i32 1, ptr %20, align 16, !dbg !1920
  %21 = getelementptr inbounds nuw %struct.View, ptr addrspace(271) %6, i32 %19, !dbg !1921
  br label %24, !dbg !1922

22:                                               ; preds = %12
    #dbg_value(ptr %14, !785, !DIExpression(), !1923)
    #dbg_value(i32 0, !786, !DIExpression(), !1923)
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 640, !dbg !1926
  store i32 0, ptr %23, align 16, !dbg !1926
  br label %24

24:                                               ; preds = %22, %15
  %25 = phi ptr addrspace(271) [ %6, %22 ], [ %21, %15 ]
  %p32fix.11 = addrspacecast ptr addrspace(271) %25 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %14, ptr noundef align 16 dereferenceable(608) %p32fix.11, i64 608, i1 false), !dbg !1927
  %26 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1928
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 3136, !dbg !1929
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 16, !dbg !1929
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1928
  tail call void @BtlCam_BuildView(ptr noundef %29, i32 noundef %1) #13, !dbg !1930
  br label %30, !dbg !1931

30:                                               ; preds = %5, %24, %2
  ret void, !dbg !1932
}

; Function Attrs: noimplicitfloat
declare !dbg !1933 dso_local i32 @Port_TagTourActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1937 dso_local i32 @Port_TagTourViews() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1938 dso_local i32 @Port_CoopPlayerViews() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1940 dso_local i32 @Port_StoryCameraActor() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1941 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1947 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1948 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCam_TraceStage(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef writeonly captures(address_is_null) %3, ptr noundef writeonly captures(address_is_null) %4) local_unnamed_addr #0 !dbg !1951 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1980
    #dbg_assign(i1 poison, !1961, !DIExpression(), !1980, ptr %6, !DIExpression(), !1981)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1982
    #dbg_assign(i1 poison, !1962, !DIExpression(), !1982, ptr %7, !DIExpression(), !1981)
  %8 = alloca %struct.anon, align 4, !DIAssignID !1983
    #dbg_assign(i1 poison, !1963, !DIExpression(), !1983, ptr %8, !DIExpression(), !1981)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1984
    #dbg_assign(i1 poison, !1969, !DIExpression(), !1984, ptr %9, !DIExpression(), !1981)
  %10 = alloca [64 x i8], align 16, !DIAssignID !1985
    #dbg_assign(i1 poison, !1970, !DIExpression(), !1985, ptr %10, !DIExpression(), !1981)
  %11 = alloca float, align 4, !DIAssignID !1986
    #dbg_assign(i1 poison, !1974, !DIExpression(), !1986, ptr %11, !DIExpression(), !1981)
    #dbg_value(ptr %0, !1956, !DIExpression(), !1981)
    #dbg_value(ptr %1, !1957, !DIExpression(), !1981)
    #dbg_value(ptr %2, !1958, !DIExpression(), !1981)
    #dbg_value(ptr %3, !1959, !DIExpression(), !1981)
    #dbg_value(ptr %4, !1960, !DIExpression(), !1981)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1987
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1988
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1989
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !1990
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1991
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1992
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %1) #12, !dbg !1993
  %12 = tail call ptr @Battle_GetWork() #12, !dbg !1994
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 6640, !dbg !1996
  %14 = load i64, ptr %13, align 8, !dbg !1996
  %15 = and i64 %14, 8192, !dbg !1997
  %16 = icmp eq i64 %15, 0, !dbg !1998
  br i1 %16, label %20, label %17, !dbg !1999

17:                                               ; preds = %5
  %18 = icmp eq ptr %3, null, !dbg !2000
  br i1 %18, label %45, label %19, !dbg !2003

19:                                               ; preds = %17
  store float 1.000000e+00, ptr %3, align 4, !dbg !2004
  br label %45, !dbg !2006

20:                                               ; preds = %5
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %2) #12, !dbg !2007
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef %1) #12, !dbg !2008
  %21 = call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef nonnull %6) #12, !dbg !2009
    #dbg_value(i32 %21, !1975, !DIExpression(), !1981)
  %22 = call i32 @BtlStage_FindZoneNear(i32 noundef -1, ptr noundef nonnull %7) #12, !dbg !2010
    #dbg_value(i32 %22, !1976, !DIExpression(), !1981)
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %6) #12, !dbg !2011
  %23 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !2012
  call void @Vec4_Copy(ptr noundef nonnull %23, ptr noundef nonnull %7) #12, !dbg !2013
  %24 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !2014
  store float 2.000000e+00, ptr %24, align 4, !dbg !2015, !DIAssignID !2016
    #dbg_assign(float 2.000000e+00, !1963, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2016, ptr %24, !DIExpression(), !1981)
  %25 = icmp eq i32 %21, %22, !dbg !2017
    #dbg_value(i32 %21, !1977, !DIExpression(), !1981)
    #dbg_value(i32 %21, !1977, !DIExpression(), !1981)
  %26 = call i32 @StgCol_TraceSphere(i32 noundef %21, ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %11, ptr noundef nonnull %10) #12, !dbg !2019
  %27 = icmp eq i32 %26, 0, !dbg !2019
  br i1 %25, label %32, label %28, !dbg !2020

28:                                               ; preds = %20
  br i1 %27, label %29, label %33, !dbg !2021

29:                                               ; preds = %28
    #dbg_value(i32 %22, !1977, !DIExpression(), !1981)
  %30 = call i32 @StgCol_TraceSphere(i32 noundef %22, ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %11, ptr noundef nonnull %10) #12, !dbg !2024
  %31 = icmp eq i32 %30, 0, !dbg !2027
  br i1 %31, label %36, label %33, !dbg !2028

32:                                               ; preds = %20
  br i1 %27, label %36, label %33, !dbg !2029

33:                                               ; preds = %32, %29, %28
  %34 = phi i32 [ %22, %29 ], [ %21, %28 ], [ %21, %32 ]
  call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %9) #12, !dbg !2019
  %35 = load float, ptr %11, align 4, !dbg !2019
  br label %36, !dbg !2032

36:                                               ; preds = %33, %32, %29
  %37 = phi i32 [ %22, %29 ], [ %21, %32 ], [ %34, %33 ], !dbg !2019
  %38 = phi i32 [ 0, %29 ], [ 0, %32 ], [ 1, %33 ], !dbg !2019
  %39 = phi float [ 1.000000e+00, %29 ], [ 1.000000e+00, %32 ], [ %35, %33 ], !dbg !2019
    #dbg_value(float %39, !1979, !DIExpression(), !1981)
    #dbg_value(i32 %38, !1978, !DIExpression(), !1981)
    #dbg_value(i32 %37, !1977, !DIExpression(), !1981)
  %40 = icmp eq ptr %3, null, !dbg !2032
  br i1 %40, label %42, label %41, !dbg !2034

41:                                               ; preds = %36
  store float %39, ptr %3, align 4, !dbg !2035
  br label %42, !dbg !2037

42:                                               ; preds = %41, %36
  %43 = icmp eq ptr %4, null, !dbg !2038
  br i1 %43, label %45, label %44, !dbg !2040

44:                                               ; preds = %42
  store i32 %37, ptr %4, align 4, !dbg !2041
  br label %45, !dbg !2043

45:                                               ; preds = %42, %44, %17, %19
  %46 = phi i32 [ 0, %17 ], [ 0, %19 ], [ %38, %44 ], [ %38, %42 ], !dbg !1981
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !2044
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !2044
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !2044
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !2044
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !2044
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2044
  ret i32 %46, !dbg !2045
}

; Function Attrs: noimplicitfloat
declare !dbg !2046 dso_local i32 @BtlStage_FindZoneNear(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2049 dso_local i32 @StgCol_TraceSphere(i32 noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCam_GetDefaultView() local_unnamed_addr #0 !dbg !2052 {
  %1 = tail call i32 @Battle_GetMode() #12, !dbg !2053
  %2 = icmp eq i32 %1, 8, !dbg !2055
  br i1 %2, label %3, label %11, !dbg !2056

3:                                                ; preds = %0
  %4 = tail call i32 @BattleSide_GetControl(i32 noundef 0) #12, !dbg !2057
  %5 = icmp eq i32 %4, 0, !dbg !2060
  br i1 %5, label %16, label %6, !dbg !2061

6:                                                ; preds = %3
  %7 = tail call i32 @BattleSide_GetControl(i32 noundef 1) #12, !dbg !2062
  %8 = icmp eq i32 %7, 0, !dbg !2064
  %9 = load i32, ptr @D_002FF280, align 4, !dbg !2065
  %10 = select i1 %8, i32 1, i32 %9, !dbg !2065
  br label %16, !dbg !2066

11:                                               ; preds = %0
  %12 = tail call i32 @BattleReplay_IsActive() #12, !dbg !2067
  %13 = icmp eq i32 %12, 0, !dbg !2069
  br i1 %13, label %16, label %14, !dbg !2070

14:                                               ; preds = %11
  %15 = tail call i32 @BtlCharApi_GetMgrUnk134() #12, !dbg !2071
  br label %16, !dbg !2073

16:                                               ; preds = %11, %3, %14, %6
  %17 = phi i32 [ %10, %6 ], [ 0, %3 ], [ %15, %14 ], [ 0, %11 ], !dbg !2074
  ret i32 %17, !dbg !2075
}

; Function Attrs: noimplicitfloat
declare !dbg !2076 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2077 dso_local i32 @BattleSide_GetControl(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2078 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2079 dso_local i32 @BtlCharApi_GetMgrUnk134() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCam_GetPriorityView() local_unnamed_addr #0 !dbg !2080 {
    #dbg_value(i32 -1, !2082, !DIExpression(), !2089)
    #dbg_value(i32 -9999, !2083, !DIExpression(), !2089)
    #dbg_value(i32 0, !2084, !DIExpression(), !2089)
    #dbg_value(i32 0, !2085, !DIExpression(), !2089)
  %1 = load ptr addrspace(271), ptr @gBtlCam, align 4
    #dbg_value(i32 0, !2085, !DIExpression(), !2089)
    #dbg_value(i32 0, !2084, !DIExpression(), !2089)
    #dbg_value(i32 -9999, !2083, !DIExpression(), !2089)
    #dbg_value(i32 -1, !2082, !DIExpression(), !2089)
    #dbg_value(i32 0, !2085, !DIExpression(), !2089)
    #dbg_value(i32 0, !2084, !DIExpression(), !2089)
    #dbg_value(i32 -9999, !2083, !DIExpression(), !2089)
    #dbg_value(i32 -1, !2082, !DIExpression(), !2089)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2472, !dbg !2090
  %3 = load i32, ptr addrspace(271) %2, align 8, !dbg !2091
    #dbg_value(i32 %3, !2086, !DIExpression(), !2092)
  %4 = icmp slt i32 %3, -9998, !dbg !2093
  %5 = icmp eq i32 %3, -9999, !dbg !2095
  %6 = sext i1 %4 to i32, !dbg !2095
  %7 = tail call i32 @llvm.smax.i32(i32 %3, i32 -9999), !dbg !2095
  %8 = xor i1 %4, true, !dbg !2095
  %9 = or i1 %5, %8, !dbg !2095
    #dbg_value(i1 %9, !2084, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2089)
    #dbg_value(i32 %7, !2083, !DIExpression(), !2089)
    #dbg_value(i32 %6, !2082, !DIExpression(), !2089)
    #dbg_value(i32 1, !2085, !DIExpression(), !2089)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 3128, !dbg !2090
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !2096
    #dbg_value(i32 %11, !2086, !DIExpression(), !2092)
  %12 = icmp slt i32 %7, %11, !dbg !2097
  %13 = icmp eq i32 %11, %7, !dbg !2098
  %14 = select i1 %12, i32 1, i32 %6, !dbg !2098
    #dbg_value(i32 poison, !2084, !DIExpression(), !2089)
    #dbg_value(i32 poison, !2083, !DIExpression(), !2089)
    #dbg_value(i32 %14, !2082, !DIExpression(), !2089)
    #dbg_value(i32 2, !2085, !DIExpression(), !2089)
  %15 = and i1 %9, %13, !dbg !2099
  br i1 %15, label %16, label %34, !dbg !2101

16:                                               ; preds = %0
    #dbg_value(i32 %7, !2083, !DIExpression(), !2089)
  %17 = icmp sgt i32 %3, 0, !dbg !2102
  br i1 %17, label %18, label %34, !dbg !2105

18:                                               ; preds = %16
  %19 = tail call i32 @Battle_GetMode() #12, !dbg !2106
  %20 = icmp eq i32 %19, 8, !dbg !2109
  br i1 %20, label %21, label %29, !dbg !2110

21:                                               ; preds = %18
  %22 = tail call i32 @BattleSide_GetControl(i32 noundef 0) #12, !dbg !2111
  %23 = icmp eq i32 %22, 0, !dbg !2112
  br i1 %23, label %34, label %24, !dbg !2113

24:                                               ; preds = %21
  %25 = tail call i32 @BattleSide_GetControl(i32 noundef 1) #12, !dbg !2114
  %26 = icmp eq i32 %25, 0, !dbg !2115
  %27 = load i32, ptr @D_002FF280, align 4, !dbg !2116
  %28 = select i1 %26, i32 1, i32 %27, !dbg !2116
  br label %34, !dbg !2117

29:                                               ; preds = %18
  %30 = tail call i32 @BattleReplay_IsActive() #12, !dbg !2118
  %31 = icmp eq i32 %30, 0, !dbg !2119
  br i1 %31, label %34, label %32, !dbg !2120

32:                                               ; preds = %29
  %33 = tail call i32 @BtlCharApi_GetMgrUnk134() #12, !dbg !2121
  br label %34, !dbg !2122

34:                                               ; preds = %32, %29, %24, %21, %0, %16
  %35 = phi i32 [ %14, %0 ], [ -1, %16 ], [ %28, %24 ], [ 0, %21 ], [ %33, %32 ], [ 0, %29 ], !dbg !2089
  ret i32 %35, !dbg !2123
}

; Function Attrs: noimplicitfloat
declare !dbg !2124 dso_local i32 @Port_StoryPiercingCamera(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2127 dso_local i32 @Port_StoryApplyFixedCamera() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2128 dso_local i32 @DemoCam_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2129 dso_local i32 @Mtx_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCam_UpdateOverride() local_unnamed_addr #0 !dbg !2132 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !2136
    #dbg_assign(i1 poison, !551, !DIExpression(), !2136, ptr %1, !DIExpression(), !2137)
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !2145
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2146
    #dbg_assign(i1 poison, !551, !DIExpression(), !2146, ptr %3, !DIExpression(), !2147)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !2152
    #dbg_value(i32 0, !2134, !DIExpression(), !2153)
  %5 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !2154
  %6 = icmp eq i32 %5, 0, !dbg !2155
  br i1 %6, label %10, label %7, !dbg !2156

7:                                                ; preds = %0
  %8 = tail call i32 @BattleReplay_IsActive() #12, !dbg !2157
  %9 = icmp eq i32 %8, 0, !dbg !2158
  br i1 %9, label %69, label %10, !dbg !2159

10:                                               ; preds = %7, %0
  %11 = tail call i32 @BtlCam_GetPriorityView() #13, !dbg !2160
    #dbg_value(i32 %11, !2135, !DIExpression(), !2153)
  %12 = icmp slt i32 %11, 0, !dbg !2161
  br i1 %12, label %13, label %29, !dbg !2163

13:                                               ; preds = %10
  %14 = tail call i32 @Battle_GetMode() #12, !dbg !2164
  %15 = icmp eq i32 %14, 8, !dbg !2167
  br i1 %15, label %16, label %24, !dbg !2168

16:                                               ; preds = %13
  %17 = tail call i32 @BattleSide_GetControl(i32 noundef 0) #12, !dbg !2169
  %18 = icmp eq i32 %17, 0, !dbg !2170
  br i1 %18, label %29, label %19, !dbg !2171

19:                                               ; preds = %16
  %20 = tail call i32 @BattleSide_GetControl(i32 noundef 1) #12, !dbg !2172
  %21 = icmp eq i32 %20, 0, !dbg !2173
  %22 = load i32, ptr @D_002FF280, align 4, !dbg !2174
  %23 = select i1 %21, i32 1, i32 %22, !dbg !2174
  br label %29, !dbg !2175

24:                                               ; preds = %13
  %25 = tail call i32 @BattleReplay_IsActive() #12, !dbg !2176
  %26 = icmp eq i32 %25, 0, !dbg !2177
  br i1 %26, label %29, label %27, !dbg !2178

27:                                               ; preds = %24
  %28 = tail call i32 @BtlCharApi_GetMgrUnk134() #12, !dbg !2179
  br label %29, !dbg !2180

29:                                               ; preds = %27, %24, %19, %16, %10
  %30 = phi i32 [ %11, %10 ], [ %23, %19 ], [ 0, %16 ], [ %28, %27 ], [ 0, %24 ], !dbg !2181
    #dbg_value(i32 %30, !2135, !DIExpression(), !2153)
    #dbg_value(i32 %30, !1198, !DIExpression(), !2182)
  %31 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2184
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1824, !dbg !2185
  %33 = getelementptr inbounds %struct.BtlCamView, ptr addrspace(271) %32, i32 %30, !dbg !2186
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 3136, !dbg !2187
  store ptr addrspace(271) %33, ptr addrspace(271) %34, align 16, !dbg !2188
  %35 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2189
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 3136, !dbg !2190
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 16, !dbg !2190
  store ptr addrspace(271) %37, ptr @gBtlCamView, align 4, !dbg !2191
    #dbg_value(i32 1, !2134, !DIExpression(), !2153)
  tail call void @BtlCam_ApplyView(i32 noundef 1) #13, !dbg !2192
    #dbg_value(i32 0, !1239, !DIExpression(), !2193)
    #dbg_value(i32 1, !1240, !DIExpression(), !2193)
  %38 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !2194
  %39 = icmp eq i32 %38, 0, !dbg !2195
  br i1 %39, label %123, label %40, !dbg !2196

40:                                               ; preds = %29
  %41 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2197
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 3136, !dbg !2198
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 16, !dbg !2199
    #dbg_value(ptr addrspace(271) %43, !1241, !DIExpression(), !2200)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 640, !dbg !2201
  %45 = load i32, ptr addrspace(271) %44, align 16, !dbg !2201
  %46 = icmp eq i32 %45, 0, !dbg !2202
  br i1 %46, label %123, label %47, !dbg !2203

47:                                               ; preds = %40
  %48 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !2204
    #dbg_value(ptr %48, !785, !DIExpression(), !2205)
    #dbg_value(i32 0, !786, !DIExpression(), !2205)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 640, !dbg !2207
  store i32 0, ptr %49, align 16, !dbg !2207
  %p32fix.12 = addrspacecast ptr addrspace(271) %41 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %48, ptr noundef align 16 dereferenceable(608) %p32fix.12, i64 608, i1 false), !dbg !2208
  %50 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2210
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 3136, !dbg !2211
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 16, !dbg !2211
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !2210
    #dbg_value(ptr %53, !855, !DIExpression(), !2212)
    #dbg_value(i32 1, !856, !DIExpression(), !2212)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 64, !dbg !2213
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 608, !dbg !2214
  %56 = getelementptr inbounds nuw i8, ptr %53, i64 624, !dbg !2215
    #dbg_assign(i1 poison, !552, !DIExpression(), !2152, ptr %4, !DIExpression(), !2147)
    #dbg_value(ptr %53, !547, !DIExpression(), !2147)
    #dbg_value(ptr %54, !548, !DIExpression(), !2147)
    #dbg_value(ptr %55, !549, !DIExpression(), !2147)
    #dbg_value(ptr %56, !550, !DIExpression(), !2147)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2216
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2217
  %57 = load float, ptr %55, align 4, !dbg !2218
  %58 = fneg float %57, !dbg !2219
  store float %58, ptr %3, align 4, !dbg !2220, !DIAssignID !2221
    #dbg_assign(float %58, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2221, ptr %3, !DIExpression(), !2147)
  %59 = getelementptr inbounds nuw i8, ptr %53, i64 612, !dbg !2222
  %60 = load float, ptr %59, align 4, !dbg !2222
  %61 = fneg float %60, !dbg !2223
  %62 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2224
  store float %61, ptr %62, align 4, !dbg !2225, !DIAssignID !2226
    #dbg_assign(float %61, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2226, ptr %62, !DIExpression(), !2147)
  %63 = getelementptr inbounds nuw i8, ptr %53, i64 616, !dbg !2227
  %64 = load float, ptr %63, align 4, !dbg !2227
  %65 = fneg float %64, !dbg !2228
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2229
  store float %65, ptr %66, align 4, !dbg !2230, !DIAssignID !2231
    #dbg_assign(float %65, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2231, ptr %66, !DIExpression(), !2147)
  %67 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2232
  store float 1.000000e+00, ptr %67, align 4, !dbg !2233, !DIAssignID !2234
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2234, ptr %67, !DIExpression(), !2147)
  %68 = getelementptr inbounds nuw i8, ptr %53, i64 636, !dbg !2235
  store float 1.000000e+00, ptr %68, align 4, !dbg !2236
  call void @Vu0View_SetRotTrans(ptr noundef nonnull %56, ptr noundef nonnull %3) #12, !dbg !2237
  call void @Vu0View_StoreMtx(ptr noundef nonnull %4) #12, !dbg !2238
  call void @Mtx_Copy(ptr noundef %53, ptr noundef nonnull %4) #12, !dbg !2239
  call void @Mtx_Copy(ptr noundef nonnull %54, ptr noundef nonnull %4) #12, !dbg !2240
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2241
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2241
  call void @View_UpdateMatrices(ptr noundef %53, ptr noundef nonnull %55) #13, !dbg !2242
    #dbg_value(ptr %53, !590, !DIExpression(), !2243)
    #dbg_value(i32 1, !591, !DIExpression(), !2243)
  br label %118, !dbg !2245

69:                                               ; preds = %7
  %70 = tail call i32 @BtlCam_GetPriorityView() #13, !dbg !2246
    #dbg_value(i32 %70, !2135, !DIExpression(), !2153)
  %71 = tail call i32 @Port_QuadMode() #12, !dbg !2247
  %72 = icmp ne i32 %71, 0, !dbg !2250
    #dbg_value(i32 poison, !2135, !DIExpression(), !2153)
  %73 = icmp slt i32 %70, 0, !dbg !2251
  %74 = select i1 %72, i1 true, i1 %73, !dbg !2251
  br i1 %74, label %75, label %78, !dbg !2253

75:                                               ; preds = %69
  %76 = tail call i32 @Port_NetView() #12, !dbg !2254
    #dbg_value(i32 %76, !2135, !DIExpression(), !2153)
  %77 = icmp sgt i32 %76, -1, !dbg !2256
  br i1 %77, label %78, label %123, !dbg !2257

78:                                               ; preds = %69, %75
  %79 = phi i32 [ %76, %75 ], [ %70, %69 ]
    #dbg_value(i32 %79, !1198, !DIExpression(), !2258)
  %80 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2260
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1824, !dbg !2261
  %82 = getelementptr inbounds nuw %struct.BtlCamView, ptr addrspace(271) %81, i32 %79, !dbg !2262
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 3136, !dbg !2263
  store ptr addrspace(271) %82, ptr addrspace(271) %83, align 16, !dbg !2264
  %84 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2265
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 3136, !dbg !2266
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 16, !dbg !2266
  store ptr addrspace(271) %86, ptr @gBtlCamView, align 4, !dbg !2267
    #dbg_value(i32 1, !2134, !DIExpression(), !2153)
    #dbg_value(i32 0, !1239, !DIExpression(), !2268)
    #dbg_value(i32 1, !1240, !DIExpression(), !2268)
  %87 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !2269
  %88 = icmp eq i32 %87, 0, !dbg !2270
  br i1 %88, label %123, label %89, !dbg !2271

89:                                               ; preds = %78
  %90 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2272
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 3136, !dbg !2273
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 16, !dbg !2274
    #dbg_value(ptr addrspace(271) %92, !1241, !DIExpression(), !2275)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 640, !dbg !2276
  %94 = load i32, ptr addrspace(271) %93, align 16, !dbg !2276
  %95 = icmp eq i32 %94, 0, !dbg !2277
  br i1 %95, label %123, label %96, !dbg !2278

96:                                               ; preds = %89
  %97 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !2279
    #dbg_value(ptr %97, !785, !DIExpression(), !2280)
    #dbg_value(i32 0, !786, !DIExpression(), !2280)
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 640, !dbg !2282
  store i32 0, ptr %98, align 16, !dbg !2282
  %p32fix.13 = addrspacecast ptr addrspace(271) %90 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(608) %97, ptr noundef align 16 dereferenceable(608) %p32fix.13, i64 608, i1 false), !dbg !2283
  %99 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2285
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 3136, !dbg !2286
  %101 = load ptr addrspace(271), ptr addrspace(271) %100, align 16, !dbg !2286
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !2285
    #dbg_value(ptr %102, !855, !DIExpression(), !2287)
    #dbg_value(i32 1, !856, !DIExpression(), !2287)
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 64, !dbg !2288
  %104 = getelementptr inbounds nuw i8, ptr %102, i64 608, !dbg !2289
  %105 = getelementptr inbounds nuw i8, ptr %102, i64 624, !dbg !2290
    #dbg_assign(i1 poison, !552, !DIExpression(), !2145, ptr %2, !DIExpression(), !2137)
    #dbg_value(ptr %102, !547, !DIExpression(), !2137)
    #dbg_value(ptr %103, !548, !DIExpression(), !2137)
    #dbg_value(ptr %104, !549, !DIExpression(), !2137)
    #dbg_value(ptr %105, !550, !DIExpression(), !2137)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #11, !dbg !2291
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !2292
  %106 = load float, ptr %104, align 4, !dbg !2293
  %107 = fneg float %106, !dbg !2294
  store float %107, ptr %1, align 4, !dbg !2295, !DIAssignID !2296
    #dbg_assign(float %107, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2296, ptr %1, !DIExpression(), !2137)
  %108 = getelementptr inbounds nuw i8, ptr %102, i64 612, !dbg !2297
  %109 = load float, ptr %108, align 4, !dbg !2297
  %110 = fneg float %109, !dbg !2298
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2299
  store float %110, ptr %111, align 4, !dbg !2300, !DIAssignID !2301
    #dbg_assign(float %110, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2301, ptr %111, !DIExpression(), !2137)
  %112 = getelementptr inbounds nuw i8, ptr %102, i64 616, !dbg !2302
  %113 = load float, ptr %112, align 4, !dbg !2302
  %114 = fneg float %113, !dbg !2303
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2304
  store float %114, ptr %115, align 4, !dbg !2305, !DIAssignID !2306
    #dbg_assign(float %114, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2306, ptr %115, !DIExpression(), !2137)
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2307
  store float 1.000000e+00, ptr %116, align 4, !dbg !2308, !DIAssignID !2309
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2309, ptr %116, !DIExpression(), !2137)
  %117 = getelementptr inbounds nuw i8, ptr %102, i64 636, !dbg !2310
  store float 1.000000e+00, ptr %117, align 4, !dbg !2311
  call void @Vu0View_SetRotTrans(ptr noundef nonnull %105, ptr noundef nonnull %1) #12, !dbg !2312
  call void @Vu0View_StoreMtx(ptr noundef nonnull %2) #12, !dbg !2313
  call void @Mtx_Copy(ptr noundef %102, ptr noundef nonnull %2) #12, !dbg !2314
  call void @Mtx_Copy(ptr noundef nonnull %103, ptr noundef nonnull %2) #12, !dbg !2315
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !2316
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !2316
  call void @View_UpdateMatrices(ptr noundef %102, ptr noundef nonnull %104) #13, !dbg !2317
    #dbg_value(ptr %102, !590, !DIExpression(), !2318)
    #dbg_value(i32 1, !591, !DIExpression(), !2318)
  br label %118, !dbg !2320

118:                                              ; preds = %47, %96
  %119 = phi ptr [ %102, %96 ], [ %53, %47 ]
  %120 = phi ptr addrspace(271) [ %101, %96 ], [ %52, %47 ]
  %121 = getelementptr inbounds nuw i8, ptr %119, i64 320, !dbg !2321
  call void @Vu0Screen_LoadMtx(ptr noundef nonnull %121) #12, !dbg !2325
  %122 = getelementptr inbounds nuw i8, ptr %119, i64 384, !dbg !2326
  call void @Vu0Clip_LoadMtx(ptr noundef nonnull %122) #12, !dbg !2327
  call void @View_ApplyScissor(ptr noundef nonnull %119) #12, !dbg !2328
  store ptr addrspace(271) %120, ptr @gBtlCamView, align 4, !dbg !2329
  br label %123, !dbg !2330

123:                                              ; preds = %118, %89, %78, %40, %29, %75
  %124 = phi i32 [ 0, %75 ], [ 1, %89 ], [ 1, %29 ], [ 1, %40 ], [ 1, %78 ], [ 1, %118 ], !dbg !2153
    #dbg_value(i32 %124, !2134, !DIExpression(), !2153)
  %125 = call i32 @Port_StoryApplyFixedCamera() #12, !dbg !2330
  %126 = call i32 @DemoCam_IsActive() #12, !dbg !2332
  %127 = icmp eq i32 %126, 0, !dbg !2334
  br i1 %127, label %130, label %128, !dbg !2335

128:                                              ; preds = %123
  %129 = call i32 @DemoCam_Update() #12, !dbg !2336
    #dbg_value(i32 1, !2134, !DIExpression(), !2153)
  br label %130, !dbg !2338

130:                                              ; preds = %128, %123
  %131 = phi i32 [ 1, %128 ], [ %124, %123 ], !dbg !2153
    #dbg_value(i32 %131, !2134, !DIExpression(), !2153)
  ret i32 %131, !dbg !2339
}

; Function Attrs: noimplicitfloat
declare !dbg !2340 dso_local i32 @Port_NetView() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2341 dso_local i32 @DemoCam_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DbgCam_Init() local_unnamed_addr #0 !dbg !2342 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gDbgCamView, i32 noundef 0, i32 noundef 608) #12, !dbg !2343
  tail call void @View_InitLayout(ptr noundef nonnull @gDbgCamView, i32 noundef 0) #13, !dbg !2344
  ret void, !dbg !2345
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DbgCam_Update(ptr noundef %0, ptr noundef %1, ptr noundef initializes((12, 16)) %2, i32 noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !2346 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !2416
    #dbg_assign(i1 poison, !551, !DIExpression(), !2416, ptr %6, !DIExpression(), !2417)
  %7 = alloca %struct.Mtx44, align 4, !DIAssignID !2419
  %8 = alloca %struct.Mtx44, align 4, !DIAssignID !2420
    #dbg_assign(i1 poison, !2355, !DIExpression(), !2420, ptr %8, !DIExpression(), !2421)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !2422
    #dbg_assign(i1 poison, !2356, !DIExpression(), !2422, ptr %9, !DIExpression(), !2421)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !2423
    #dbg_assign(i1 poison, !2357, !DIExpression(), !2423, ptr %10, !DIExpression(), !2421)
    #dbg_value(ptr %0, !2350, !DIExpression(), !2421)
    #dbg_value(ptr %1, !2351, !DIExpression(), !2421)
    #dbg_value(ptr %2, !2352, !DIExpression(), !2421)
    #dbg_value(i32 %3, !2353, !DIExpression(), !2421)
    #dbg_value(float %4, !2354, !DIExpression(), !2421)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !2424
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !2425
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !2426
  %11 = sext i32 %3 to i64, !dbg !2427
  %12 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %11, !dbg !2428
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !2429
    #dbg_value(ptr addrspace(271) %13, !2358, !DIExpression(), !2421)
    #dbg_value(float 0.000000e+00, !2412, !DIExpression(), !2421)
    #dbg_value(float 0.000000e+00, !2413, !DIExpression(), !2421)
    #dbg_value(float 0.000000e+00, !2414, !DIExpression(), !2421)
  %14 = icmp eq ptr %0, null, !dbg !2430
  %15 = select i1 %14, ptr @gDbgCamView, ptr %0, !dbg !2432
    #dbg_value(ptr %15, !2350, !DIExpression(), !2421)
    #dbg_value(i32 0, !2415, !DIExpression(), !2421)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 392, !dbg !2433
  %17 = load i32, ptr addrspace(271) %16, align 8, !dbg !2433
  %18 = lshr i32 %17, 14, !dbg !2435
  %19 = and i32 %18, 1, !dbg !2435
    #dbg_value(i32 %19, !2415, !DIExpression(), !2421)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 420, !dbg !2436
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2438
  %22 = tail call float @llvm.fabs.f32(float %21), !dbg !2439
  %23 = fcmp ogt float %22, 0x3FB9999980000000, !dbg !2439
  %24 = fmul float %21, 5.000000e-01, !dbg !2439
  %25 = fadd float %24, 0.000000e+00, !dbg !2439
  %26 = select i1 %23, float %25, float 0.000000e+00, !dbg !2439
    #dbg_value(float %26, !2412, !DIExpression(), !2421)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 424, !dbg !2440
  %28 = load float, ptr addrspace(271) %27, align 8, !dbg !2440
  %29 = tail call float @llvm.fabs.f32(float %28), !dbg !2442
  %30 = fcmp ogt float %29, 0x3FB9999980000000, !dbg !2442
  %31 = fmul float %28, 5.000000e-01, !dbg !2442
  %32 = fadd float %31, 0.000000e+00, !dbg !2442
  %33 = select i1 %30, float %32, float 0.000000e+00, !dbg !2442
    #dbg_value(float %33, !2413, !DIExpression(), !2421)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 432, !dbg !2443
  %35 = load float, ptr addrspace(271) %34, align 8, !dbg !2443
  %36 = tail call float @llvm.fabs.f32(float %35), !dbg !2445
  %37 = fcmp ogt float %36, 0x3FB9999980000000, !dbg !2445
  %38 = fmul float %35, 5.000000e-01, !dbg !2445
  %39 = fadd float %38, 0.000000e+00, !dbg !2445
  %40 = select i1 %37, float %39, float 0.000000e+00, !dbg !2445
    #dbg_value(float %40, !2414, !DIExpression(), !2421)
  %41 = load i32, ptr @gDbgCamLocked, align 4, !dbg !2446
  %42 = icmp eq i32 %41, 0, !dbg !2448
  br i1 %42, label %44, label %43, !dbg !2449

43:                                               ; preds = %5
    #dbg_value(float 0.000000e+00, !2412, !DIExpression(), !2421)
    #dbg_value(i32 0, !2415, !DIExpression(), !2421)
    #dbg_value(float 0.000000e+00, !2413, !DIExpression(), !2421)
    #dbg_value(float 0.000000e+00, !2414, !DIExpression(), !2421)
  br label %44, !dbg !2450

44:                                               ; preds = %43, %5
  %45 = phi float [ 0.000000e+00, %43 ], [ %26, %5 ], !dbg !2421
  %46 = phi float [ 0.000000e+00, %43 ], [ %33, %5 ], !dbg !2421
  %47 = phi float [ 0.000000e+00, %43 ], [ %40, %5 ], !dbg !2421
  %48 = phi i32 [ 0, %43 ], [ %19, %5 ], !dbg !2421
    #dbg_value(i32 %48, !2415, !DIExpression(), !2421)
    #dbg_value(float %47, !2414, !DIExpression(), !2421)
    #dbg_value(float %46, !2413, !DIExpression(), !2421)
    #dbg_value(float %45, !2412, !DIExpression(), !2421)
  %49 = call ptr @memset(ptr noundef nonnull %9, i32 noundef 0, i32 noundef 16) #12, !dbg !2452
  %50 = call ptr @memset(ptr noundef nonnull %10, i32 noundef 0, i32 noundef 16) #12, !dbg !2453
  %51 = getelementptr inbounds nuw i8, ptr %15, i64 64, !dbg !2454
  call void @Mtx_InverseRT(ptr noundef nonnull %8, ptr noundef nonnull %51) #12, !dbg !2455
  %52 = icmp eq i32 %48, 0, !dbg !2456
  br i1 %52, label %60, label %53, !dbg !2458

53:                                               ; preds = %44
  %54 = fmul float %4, %45, !dbg !2459
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %8, float noundef %54) #12, !dbg !2461
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %10) #12, !dbg !2462
  %55 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !2463
  %56 = fmul float %4, %46, !dbg !2464
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %55, float noundef %56) #12, !dbg !2465
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %10) #12, !dbg !2466
  %57 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !2467
  %58 = fneg float %47, !dbg !2468
  %59 = fmul float %4, %58, !dbg !2469
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %57, float noundef %59) #12, !dbg !2470
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %10) #12, !dbg !2471
  call void @Vec4_Add(ptr noundef %1, ptr noundef %1, ptr noundef nonnull %9) #12, !dbg !2472
  br label %85, !dbg !2473

60:                                               ; preds = %44
  %61 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !2467
  %62 = fneg float %47, !dbg !2468
  %63 = fmul float %4, %62, !dbg !2469
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %61, float noundef %63) #12, !dbg !2470
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %10) #12, !dbg !2471
  call void @Vec4_Add(ptr noundef %1, ptr noundef %1, ptr noundef nonnull %9) #12, !dbg !2472
  %64 = fmul float %46, 0x3FA47AE140000000, !dbg !2475
  %65 = load float, ptr %2, align 4, !dbg !2477
  %66 = fsub float %65, %64, !dbg !2478
  store float %66, ptr %2, align 4, !dbg !2479
  %67 = fmul float %45, 0x3FA47AE140000000, !dbg !2480
  %68 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2481
  %69 = load float, ptr %68, align 4, !dbg !2482
  %70 = fadd float %67, %69, !dbg !2483
  store float %70, ptr %68, align 4, !dbg !2484
  %71 = fcmp olt float %66, 0xBFF91EB840000000, !dbg !2485
  br i1 %71, label %74, label %72, !dbg !2487

72:                                               ; preds = %60
  %73 = fcmp ogt float %66, 0x3FF91EB840000000, !dbg !2488
  br i1 %73, label %74, label %76, !dbg !2490

74:                                               ; preds = %72, %60
  %75 = phi float [ 0xBFF91EB840000000, %60 ], [ 0x3FF91EB840000000, %72 ]
  store float %75, ptr %2, align 4, !dbg !2491
  br label %76, !dbg !2492

76:                                               ; preds = %74, %72
  %77 = fcmp olt float %70, 0xC00921FB40000000, !dbg !2492
  %78 = fadd float %70, 0x401921FB40000000, !dbg !2494
  %79 = select i1 %77, float %78, float %70, !dbg !2494
  %80 = fcmp ogt float %79, 0x400921FB40000000, !dbg !2495
  %81 = or i1 %77, %80, !dbg !2497
  br i1 %81, label %82, label %85, !dbg !2497

82:                                               ; preds = %76
  %83 = fadd float %79, 0xC01921FB40000000, !dbg !2498
  %84 = select i1 %80, float %83, float %79, !dbg !2498
  store float %84, ptr %68, align 4, !dbg !2497
  br label %85, !dbg !2497

85:                                               ; preds = %82, %76, %53
    #dbg_assign(i1 poison, !552, !DIExpression(), !2419, ptr %7, !DIExpression(), !2417)
    #dbg_value(ptr %15, !547, !DIExpression(), !2417)
    #dbg_value(ptr %51, !548, !DIExpression(), !2417)
    #dbg_value(ptr %1, !549, !DIExpression(), !2417)
    #dbg_value(ptr %2, !550, !DIExpression(), !2417)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !2497
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !2499
  %86 = load float, ptr %1, align 4, !dbg !2500
  %87 = fneg float %86, !dbg !2501
  store float %87, ptr %6, align 4, !dbg !2502, !DIAssignID !2503
    #dbg_assign(float %87, !551, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2503, ptr %6, !DIExpression(), !2417)
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2504
  %89 = load float, ptr %88, align 4, !dbg !2504
  %90 = fneg float %89, !dbg !2505
  %91 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2506
  store float %90, ptr %91, align 4, !dbg !2507, !DIAssignID !2508
    #dbg_assign(float %90, !551, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2508, ptr %91, !DIExpression(), !2417)
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2509
  %93 = load float, ptr %92, align 4, !dbg !2509
  %94 = fneg float %93, !dbg !2510
  %95 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2511
  store float %94, ptr %95, align 4, !dbg !2512, !DIAssignID !2513
    #dbg_assign(float %94, !551, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2513, ptr %95, !DIExpression(), !2417)
  %96 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !2514
  store float 1.000000e+00, ptr %96, align 4, !dbg !2515, !DIAssignID !2516
    #dbg_assign(float 1.000000e+00, !551, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2516, ptr %96, !DIExpression(), !2417)
  %97 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2517
  store float 1.000000e+00, ptr %97, align 4, !dbg !2518
  call void @Vu0View_SetRotTrans(ptr noundef %2, ptr noundef nonnull %6) #12, !dbg !2519
  call void @Vu0View_StoreMtx(ptr noundef nonnull %7) #12, !dbg !2520
  call void @Mtx_Copy(ptr noundef nonnull %15, ptr noundef nonnull %7) #12, !dbg !2521
  call void @Mtx_Copy(ptr noundef nonnull %51, ptr noundef nonnull %7) #12, !dbg !2522
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !2523
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2523
  call void @View_UpdateMatrices(ptr noundef nonnull %15, ptr noundef nonnull %1) #13, !dbg !2524
    #dbg_value(ptr %15, !590, !DIExpression(), !2525)
    #dbg_value(i32 1, !591, !DIExpression(), !2525)
  %98 = getelementptr inbounds nuw i8, ptr %15, i64 320, !dbg !2527
  call void @Vu0Screen_LoadMtx(ptr noundef nonnull %98) #12, !dbg !2528
  %99 = getelementptr inbounds nuw i8, ptr %15, i64 384, !dbg !2529
  call void @Vu0Clip_LoadMtx(ptr noundef nonnull %99) #12, !dbg !2530
  call void @View_ApplyScissor(ptr noundef nonnull %15) #12, !dbg !2531
  %100 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2532
  store ptr addrspace(271) %100, ptr @gBtlCamView, align 4, !dbg !2533
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !2534
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !2534
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !2534
  ret void, !dbg !2535
}

; Function Attrs: noimplicitfloat
declare !dbg !2536 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2537 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2540 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DbgCam_SetLocked(i32 noundef %0) local_unnamed_addr #6 !dbg !2543 {
    #dbg_value(i32 %0, !2545, !DIExpression(), !2546)
  store i32 %0, ptr @gDbgCamLocked, align 4, !dbg !2547
  ret void, !dbg !2548
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @CamShake_Add(ptr noundef captures(none) %0, float noundef %1, float noundef %2) local_unnamed_addr #7 !dbg !2549 {
    #dbg_value(ptr %0, !2560, !DIExpression(), !2564)
    #dbg_value(float %1, !2561, !DIExpression(), !2564)
    #dbg_value(float %2, !2562, !DIExpression(), !2564)
    #dbg_value(i32 0, !2563, !DIExpression(), !2564)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
    #dbg_value(i32 0, !2563, !DIExpression(), !2564)
  %5 = load float, ptr %0, align 4, !dbg !2565
  %6 = fcmp ugt float %5, %2, !dbg !2569
  br i1 %6, label %10, label %7, !dbg !2570

7:                                                ; preds = %3
  %8 = load float, ptr %4, align 4, !dbg !2571
  %9 = fcmp ugt float %8, %1, !dbg !2572
  br i1 %9, label %10, label %51, !dbg !2573

10:                                               ; preds = %7, %3
  %11 = fcmp ugt float %2, %5, !dbg !2574
  br i1 %11, label %15, label %12, !dbg !2576

12:                                               ; preds = %10
  %13 = load float, ptr %4, align 4, !dbg !2577
  %14 = fcmp ugt float %1, %13, !dbg !2578
    #dbg_value(i32 0, !2563, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2564)
  br i1 %14, label %15, label %55, !dbg !2579

15:                                               ; preds = %10, %12
    #dbg_value(i32 1, !2563, !DIExpression(), !2564)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2565
  %17 = load float, ptr %16, align 4, !dbg !2565
  %18 = fcmp ugt float %17, %2, !dbg !2569
  br i1 %18, label %23, label %19, !dbg !2570

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2571
  %21 = load float, ptr %20, align 4, !dbg !2571
  %22 = fcmp ugt float %21, %1, !dbg !2572
  br i1 %22, label %23, label %51, !dbg !2573

23:                                               ; preds = %19, %15
  %24 = fcmp ugt float %2, %17, !dbg !2574
  br i1 %24, label %29, label %25, !dbg !2576

25:                                               ; preds = %23
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2577
  %27 = load float, ptr %26, align 4, !dbg !2577
  %28 = fcmp ugt float %1, %27, !dbg !2578
    #dbg_value(i32 1, !2563, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2564)
  br i1 %28, label %29, label %55, !dbg !2579

29:                                               ; preds = %23, %25
    #dbg_value(i32 2, !2563, !DIExpression(), !2564)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2565
  %31 = load float, ptr %30, align 4, !dbg !2565
  %32 = fcmp ugt float %31, %2, !dbg !2569
  br i1 %32, label %37, label %33, !dbg !2570

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2571
  %35 = load float, ptr %34, align 4, !dbg !2571
  %36 = fcmp ugt float %35, %1, !dbg !2572
  br i1 %36, label %37, label %51, !dbg !2573

37:                                               ; preds = %33, %29
  %38 = fcmp ugt float %2, %31, !dbg !2574
  br i1 %38, label %43, label %39, !dbg !2576

39:                                               ; preds = %37
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2577
  %41 = load float, ptr %40, align 4, !dbg !2577
  %42 = fcmp ugt float %1, %41, !dbg !2578
    #dbg_value(i32 2, !2563, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2564)
  br i1 %42, label %43, label %55, !dbg !2579

43:                                               ; preds = %39, %37
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %45 = load float, ptr %44, align 4
  %46 = fcmp ugt float %45, %2
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 28
    #dbg_value(i32 3, !2563, !DIExpression(), !2564)
  br i1 %46, label %55, label %48, !dbg !2580

48:                                               ; preds = %43
  %49 = load float, ptr %47, align 4, !dbg !2571
  %50 = fcmp ugt float %49, %1, !dbg !2581
  br i1 %50, label %55, label %51, !dbg !2582

51:                                               ; preds = %48, %33, %19, %7
  %52 = phi i64 [ 2, %33 ], [ 0, %7 ], [ 1, %19 ], [ 3, %48 ], !dbg !2565
  %53 = getelementptr inbounds nuw float, ptr %0, i64 %52
  %54 = getelementptr inbounds nuw float, ptr %4, i64 %52
  store float %2, ptr %53, align 4, !dbg !2583
  store float %1, ptr %54, align 4, !dbg !2585
  br label %55, !dbg !2586

55:                                               ; preds = %12, %25, %39, %43, %48, %51
  ret void, !dbg !2587
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @CamShake_Tick(ptr noundef captures(none) %0) local_unnamed_addr #8 !dbg !2588 {
    #dbg_value(ptr %0, !2592, !DIExpression(), !2594)
    #dbg_value(i32 0, !2593, !DIExpression(), !2594)
    #dbg_value(i64 0, !2593, !DIExpression(), !2594)
  %2 = load float, ptr %0, align 4, !dbg !2595
  %3 = fadd float %2, 0xBFA1111100000000, !dbg !2598
  store float %3, ptr %0, align 4, !dbg !2599
  %4 = fcmp olt float %3, 0.000000e+00, !dbg !2600
  br i1 %4, label %5, label %7, !dbg !2602

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16
  store float 0.000000e+00, ptr %0, align 4, !dbg !2603
  store float 0.000000e+00, ptr %6, align 4, !dbg !2605
  br label %7, !dbg !2606

7:                                                ; preds = %1, %5
    #dbg_value(i64 1, !2593, !DIExpression(), !2594)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2607
  %9 = load float, ptr %8, align 4, !dbg !2595
  %10 = fadd float %9, 0xBFA1111100000000, !dbg !2608
  store float %10, ptr %8, align 4, !dbg !2609
  %11 = fcmp olt float %10, 0.000000e+00, !dbg !2610
  br i1 %11, label %12, label %14, !dbg !2611

12:                                               ; preds = %7
  store float 0.000000e+00, ptr %8, align 4, !dbg !2612
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2613
  store float 0.000000e+00, ptr %13, align 4, !dbg !2614
  br label %14, !dbg !2606

14:                                               ; preds = %12, %7
    #dbg_value(i64 2, !2593, !DIExpression(), !2594)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2607
  %16 = load float, ptr %15, align 4, !dbg !2595
  %17 = fadd float %16, 0xBFA1111100000000, !dbg !2615
  store float %17, ptr %15, align 4, !dbg !2616
  %18 = fcmp olt float %17, 0.000000e+00, !dbg !2617
  br i1 %18, label %19, label %21, !dbg !2618

19:                                               ; preds = %14
  store float 0.000000e+00, ptr %15, align 4, !dbg !2619
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2613
  store float 0.000000e+00, ptr %20, align 4, !dbg !2620
  br label %21, !dbg !2606

21:                                               ; preds = %19, %14
    #dbg_value(i64 3, !2593, !DIExpression(), !2594)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2607
  %23 = load float, ptr %22, align 4, !dbg !2595
  %24 = fadd float %23, 0xBFA1111100000000, !dbg !2621
  store float %24, ptr %22, align 4, !dbg !2622
  %25 = fcmp olt float %24, 0.000000e+00, !dbg !2623
  br i1 %25, label %26, label %28, !dbg !2624

26:                                               ; preds = %21
  store float 0.000000e+00, ptr %22, align 4, !dbg !2625
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2613
  store float 0.000000e+00, ptr %27, align 4, !dbg !2626
  br label %28, !dbg !2606

28:                                               ; preds = %26, %21
    #dbg_value(i64 4, !2593, !DIExpression(), !2594)
  ret void, !dbg !2627
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @CamShake_Calc(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !2628 {
    #dbg_value(ptr %0, !2632, !DIExpression(), !2639)
    #dbg_value(ptr %1, !2633, !DIExpression(), !2639)
    #dbg_value(ptr %2, !2634, !DIExpression(), !2639)
    #dbg_value(float 0.000000e+00, !2635, !DIExpression(), !2639)
    #dbg_value(float 0.000000e+00, !2636, !DIExpression(), !2639)
    #dbg_value(i32 0, !2638, !DIExpression(), !2639)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16
    #dbg_value(i32 0, !2638, !DIExpression(), !2639)
    #dbg_value(float 0.000000e+00, !2636, !DIExpression(), !2639)
    #dbg_value(float 0.000000e+00, !2635, !DIExpression(), !2639)
    #dbg_value(i64 0, !2638, !DIExpression(), !2639)
    #dbg_value(float 0.000000e+00, !2636, !DIExpression(), !2639)
    #dbg_value(float 0.000000e+00, !2635, !DIExpression(), !2639)
  %5 = load float, ptr %4, align 4, !dbg !2640
  %6 = fcmp ogt float %5, 0.000000e+00, !dbg !2644
  br i1 %6, label %7, label %9, !dbg !2645

7:                                                ; preds = %3
  %8 = load float, ptr %0, align 4, !dbg !2646
    #dbg_value(float %8, !2636, !DIExpression(), !2639)
    #dbg_value(float %5, !2635, !DIExpression(), !2639)
  br label %9, !dbg !2648

9:                                                ; preds = %3, %7
  %10 = phi float [ %5, %7 ], [ 0.000000e+00, %3 ], !dbg !2639
  %11 = phi float [ %8, %7 ], [ 0.000000e+00, %3 ], !dbg !2639
    #dbg_value(float %11, !2636, !DIExpression(), !2639)
    #dbg_value(float %10, !2635, !DIExpression(), !2639)
    #dbg_value(i64 1, !2638, !DIExpression(), !2639)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2640
  %13 = load float, ptr %12, align 4, !dbg !2640
  %14 = fcmp olt float %10, %13, !dbg !2649
  br i1 %14, label %15, label %18, !dbg !2650

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2651
  %17 = load float, ptr %16, align 4, !dbg !2652
    #dbg_value(float %17, !2636, !DIExpression(), !2639)
    #dbg_value(float %13, !2635, !DIExpression(), !2639)
  br label %18, !dbg !2648

18:                                               ; preds = %15, %9
  %19 = phi float [ %13, %15 ], [ %10, %9 ], !dbg !2639
  %20 = phi float [ %17, %15 ], [ %11, %9 ], !dbg !2639
    #dbg_value(float %20, !2636, !DIExpression(), !2639)
    #dbg_value(float %19, !2635, !DIExpression(), !2639)
    #dbg_value(i64 2, !2638, !DIExpression(), !2639)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2640
  %22 = load float, ptr %21, align 4, !dbg !2640
  %23 = fcmp olt float %19, %22, !dbg !2653
  br i1 %23, label %24, label %27, !dbg !2654

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2651
  %26 = load float, ptr %25, align 4, !dbg !2655
    #dbg_value(float %26, !2636, !DIExpression(), !2639)
    #dbg_value(float %22, !2635, !DIExpression(), !2639)
  br label %27, !dbg !2648

27:                                               ; preds = %24, %18
  %28 = phi float [ %22, %24 ], [ %19, %18 ], !dbg !2639
  %29 = phi float [ %26, %24 ], [ %20, %18 ], !dbg !2639
    #dbg_value(float %29, !2636, !DIExpression(), !2639)
    #dbg_value(float %28, !2635, !DIExpression(), !2639)
    #dbg_value(i64 3, !2638, !DIExpression(), !2639)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2640
  %31 = load float, ptr %30, align 4, !dbg !2640
  %32 = fcmp olt float %28, %31, !dbg !2656
  br i1 %32, label %33, label %36, !dbg !2657

33:                                               ; preds = %27
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2651
  %35 = load float, ptr %34, align 4, !dbg !2658
    #dbg_value(float %35, !2636, !DIExpression(), !2639)
    #dbg_value(float %31, !2635, !DIExpression(), !2639)
  br label %36, !dbg !2648

36:                                               ; preds = %33, %27
  %37 = phi float [ %31, %33 ], [ %28, %27 ], !dbg !2639
  %38 = phi float [ %35, %33 ], [ %29, %27 ], !dbg !2639
    #dbg_value(float %38, !2636, !DIExpression(), !2639)
    #dbg_value(float %37, !2635, !DIExpression(), !2639)
    #dbg_value(i64 4, !2638, !DIExpression(), !2639)
  tail call void @Vec4_SetZeroW1(ptr noundef %1) #12, !dbg !2659
  tail call void @Vec4_SetZero(ptr noundef %2) #12, !dbg !2660
  %39 = fcmp ogt float %37, 0.000000e+00, !dbg !2661
  br i1 %39, label %40, label %78, !dbg !2663

40:                                               ; preds = %36
  %41 = fmul float %38, 0x3FA9999980000000, !dbg !2664
  %42 = fmul float %37, %41, !dbg !2666
    #dbg_value(float %42, !2637, !DIExpression(), !2639)
  %43 = fcmp ogt float %42, 0x3FB9999980000000, !dbg !2667
  %44 = select i1 %43, float 0x3FB9999980000000, float %42, !dbg !2669
    #dbg_value(float %44, !2637, !DIExpression(), !2639)
  %45 = tail call i32 @Port_Rand() #12, !dbg !2670
  %46 = and i32 %45, 255, !dbg !2671
  %47 = add nsw i32 %46, -127, !dbg !2672
  %48 = sitofp i32 %47 to float, !dbg !2673
  %49 = fmul float %48, 7.812500e-03, !dbg !2674
  %50 = fmul float %44, %49, !dbg !2675
  store float %50, ptr %2, align 4, !dbg !2676
  %51 = tail call i32 @Port_Rand() #12, !dbg !2677
  %52 = and i32 %51, 255, !dbg !2678
  %53 = add nsw i32 %52, -127, !dbg !2679
  %54 = sitofp i32 %53 to float, !dbg !2680
  %55 = fmul float %54, 7.812500e-03, !dbg !2681
  %56 = fmul float %44, %55, !dbg !2682
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2683
  store float %56, ptr %57, align 4, !dbg !2684
  %58 = tail call i32 @Port_Rand() #12, !dbg !2685
  %59 = and i32 %58, 255, !dbg !2686
  %60 = add nsw i32 %59, -127, !dbg !2687
  %61 = sitofp i32 %60 to float, !dbg !2688
  %62 = fmul float %61, 5.000000e-01, !dbg !2689
  %63 = fmul float %44, %62, !dbg !2690
  store float %63, ptr %1, align 4, !dbg !2691
  %64 = tail call i32 @Port_Rand() #12, !dbg !2692
  %65 = and i32 %64, 255, !dbg !2693
  %66 = add nsw i32 %65, -127, !dbg !2694
  %67 = sitofp i32 %66 to float, !dbg !2695
  %68 = fmul float %67, 5.000000e-01, !dbg !2696
  %69 = fmul float %44, %68, !dbg !2697
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2698
  store float %69, ptr %70, align 4, !dbg !2699
  %71 = tail call i32 @Port_Rand() #12, !dbg !2700
  %72 = and i32 %71, 255, !dbg !2701
  %73 = add nsw i32 %72, -127, !dbg !2702
  %74 = sitofp i32 %73 to float, !dbg !2703
  %75 = fmul float %74, 5.000000e-01, !dbg !2704
  %76 = fmul float %44, %75, !dbg !2705
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2706
  store float %76, ptr %77, align 4, !dbg !2707
  br label %78, !dbg !2708

78:                                               ; preds = %40, %36
  ret void, !dbg !2709
}

; Function Attrs: noimplicitfloat
declare !dbg !2710 dso_local void @Vec4_SetZeroW1(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2713 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2714 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local float @CamShake_GetTime(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 !dbg !2715 {
    #dbg_value(ptr %0, !2719, !DIExpression(), !2723)
    #dbg_value(float 0.000000e+00, !2720, !DIExpression(), !2723)
    #dbg_value(float 0.000000e+00, !2721, !DIExpression(), !2723)
    #dbg_value(i32 0, !2722, !DIExpression(), !2723)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
    #dbg_value(i32 0, !2722, !DIExpression(), !2723)
    #dbg_value(float 0.000000e+00, !2721, !DIExpression(), !2723)
    #dbg_value(float 0.000000e+00, !2720, !DIExpression(), !2723)
    #dbg_value(i64 0, !2722, !DIExpression(), !2723)
    #dbg_value(float 0.000000e+00, !2721, !DIExpression(), !2723)
    #dbg_value(float 0.000000e+00, !2720, !DIExpression(), !2723)
  %3 = load float, ptr %2, align 4, !dbg !2724
  %4 = fcmp ogt float %3, 0.000000e+00, !dbg !2728
  br i1 %4, label %5, label %7, !dbg !2729

5:                                                ; preds = %1
  %6 = load float, ptr %0, align 4, !dbg !2730
    #dbg_value(float %6, !2720, !DIExpression(), !2723)
    #dbg_value(float %3, !2721, !DIExpression(), !2723)
  br label %7, !dbg !2732

7:                                                ; preds = %1, %5
  %8 = phi float [ %6, %5 ], [ 0.000000e+00, %1 ], !dbg !2723
  %9 = phi float [ %3, %5 ], [ 0.000000e+00, %1 ], !dbg !2723
    #dbg_value(float %9, !2721, !DIExpression(), !2723)
    #dbg_value(float %8, !2720, !DIExpression(), !2723)
    #dbg_value(i64 1, !2722, !DIExpression(), !2723)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2724
  %11 = load float, ptr %10, align 4, !dbg !2724
  %12 = fcmp olt float %9, %11, !dbg !2733
  br i1 %12, label %13, label %16, !dbg !2734

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2735
  %15 = load float, ptr %14, align 4, !dbg !2736
    #dbg_value(float %15, !2720, !DIExpression(), !2723)
    #dbg_value(float %11, !2721, !DIExpression(), !2723)
  br label %16, !dbg !2732

16:                                               ; preds = %13, %7
  %17 = phi float [ %15, %13 ], [ %8, %7 ], !dbg !2723
  %18 = phi float [ %11, %13 ], [ %9, %7 ], !dbg !2723
    #dbg_value(float %18, !2721, !DIExpression(), !2723)
    #dbg_value(float %17, !2720, !DIExpression(), !2723)
    #dbg_value(i64 2, !2722, !DIExpression(), !2723)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2724
  %20 = load float, ptr %19, align 4, !dbg !2724
  %21 = fcmp olt float %18, %20, !dbg !2737
  br i1 %21, label %22, label %25, !dbg !2738

22:                                               ; preds = %16
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2735
  %24 = load float, ptr %23, align 4, !dbg !2739
    #dbg_value(float %24, !2720, !DIExpression(), !2723)
    #dbg_value(float %20, !2721, !DIExpression(), !2723)
  br label %25, !dbg !2732

25:                                               ; preds = %22, %16
  %26 = phi float [ %24, %22 ], [ %17, %16 ], !dbg !2723
  %27 = phi float [ %20, %22 ], [ %18, %16 ], !dbg !2723
    #dbg_value(float %27, !2721, !DIExpression(), !2723)
    #dbg_value(float %26, !2720, !DIExpression(), !2723)
    #dbg_value(i64 3, !2722, !DIExpression(), !2723)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2724
  %29 = load float, ptr %28, align 4, !dbg !2724
  %30 = fcmp olt float %27, %29, !dbg !2740
  br i1 %30, label %31, label %34, !dbg !2741

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2735
  %33 = load float, ptr %32, align 4, !dbg !2742
    #dbg_value(float %33, !2720, !DIExpression(), !2723)
    #dbg_value(float %29, !2721, !DIExpression(), !2723)
  br label %34, !dbg !2732

34:                                               ; preds = %31, %25
  %35 = phi float [ %33, %31 ], [ %26, %25 ], !dbg !2723
    #dbg_value(float poison, !2721, !DIExpression(), !2723)
    #dbg_value(float %35, !2720, !DIExpression(), !2723)
    #dbg_value(i64 4, !2722, !DIExpression(), !2723)
  ret float %35, !dbg !2743
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ModHudResetViews() local_unnamed_addr #6 !dbg !2744 {
  store i32 0, ptr @sModHudCameraMask, align 4, !dbg !2745
  store i32 0, ptr @sModHudCameraCount, align 4, !dbg !2746
  ret void, !dbg !2747
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ModHudCaptureView(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !2748 {
    #dbg_value(i32 %0, !2750, !DIExpression(), !2752)
    #dbg_value(i32 %1, !2751, !DIExpression(), !2752)
  %3 = add i32 %1, -1, !dbg !2753
  %4 = or i32 %3, %0, !dbg !2753
  %5 = icmp ult i32 %4, 4, !dbg !2753
  %6 = load ptr addrspace(271), ptr @gBtlCamView, align 4
  %7 = icmp ne ptr addrspace(271) %6, null
  %8 = select i1 %5, i1 %7, i1 false, !dbg !2753
  br i1 %8, label %9, label %21, !dbg !2753

9:                                                ; preds = %2
  %10 = icmp eq i32 %0, 0, !dbg !2755
  br i1 %10, label %13, label %11, !dbg !2757

11:                                               ; preds = %9
  %12 = load i32, ptr @sModHudCameraMask, align 4, !dbg !2758
  br label %14, !dbg !2757

13:                                               ; preds = %9
  store i32 %1, ptr @sModHudCameraCount, align 4, !dbg !2759
  br label %14, !dbg !2761

14:                                               ; preds = %11, %13
  %15 = phi i32 [ %12, %11 ], [ 0, %13 ], !dbg !2758
  %16 = zext nneg i32 %0 to i64, !dbg !2762
  %17 = getelementptr inbounds nuw %struct.Mtx44, ptr @sModHudMatrices, i64 %16, !dbg !2762
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 320, !dbg !2763
  %p32fix.14 = addrspacecast ptr addrspace(271) %18 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %17, ptr noundef nonnull align 16 dereferenceable(64) %p32fix.14, i64 64, i1 false), !dbg !2764
  %19 = shl nuw nsw i32 1, %0, !dbg !2765
  %20 = or i32 %15, %19, !dbg !2766
  store i32 %20, ptr @sModHudCameraMask, align 4, !dbg !2767
  br label %21, !dbg !2768

21:                                               ; preds = %2, %14
  ret void, !dbg !2769
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_ModHudViewCount() local_unnamed_addr #0 !dbg !2770 {
  %1 = load i32, ptr @sModHudCameraCount, align 4, !dbg !2771
  %2 = icmp sgt i32 %1, 0, !dbg !2773
  br i1 %2, label %3, label %8, !dbg !2774

3:                                                ; preds = %0
  %4 = load i32, ptr @sModHudCameraMask, align 4, !dbg !2775
  %5 = shl nsw i32 -1, %1, !dbg !2776
  %6 = xor i32 %4, %5, !dbg !2777
  %7 = icmp eq i32 %6, -1, !dbg !2777
  br i1 %7, label %42, label %8, !dbg !2778

8:                                                ; preds = %3, %0
  %9 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !2779
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2786
  br i1 %10, label %30, label %11, !dbg !2787

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 812, !dbg !2788
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2788
  %14 = icmp eq i32 %13, 0, !dbg !2789
  br i1 %14, label %15, label %27, !dbg !2790

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 704, !dbg !2791
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 16, !dbg !2791
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !2792
  br i1 %18, label %30, label %19, !dbg !2793

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 776, !dbg !2794
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !2794
  %22 = and i32 %21, 3, !dbg !2795
  %23 = icmp ne i32 %22, 1, !dbg !2795
  %24 = addrspacecast ptr addrspace(271) %9 to ptr
  %25 = icmp eq ptr %24, null
  %26 = select i1 %23, i1 true, i1 %25, !dbg !2795
  br i1 %26, label %30, label %42, !dbg !2795

27:                                               ; preds = %11
  %28 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2796
  %29 = icmp eq ptr %28, null, !dbg !2797
  br i1 %29, label %30, label %42, !dbg !2798

30:                                               ; preds = %8, %15, %19, %27
  %31 = tail call i32 @Port_QuadMode() #12, !dbg !2799
  %32 = icmp eq i32 %31, 0, !dbg !2801
  br i1 %32, label %35, label %33, !dbg !2802

33:                                               ; preds = %30
  %34 = tail call i32 @Port_HudPartCount() #12, !dbg !2803
  br label %42, !dbg !2804

35:                                               ; preds = %30
  %36 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !2805
  %37 = icmp eq i32 %36, 0, !dbg !2806
  br i1 %37, label %42, label %38, !dbg !2807

38:                                               ; preds = %35
  %39 = tail call i32 @BtlCam_GetPriorityView() #13, !dbg !2808
  %40 = icmp slt i32 %39, 0, !dbg !2809
  %41 = select i1 %40, i32 2, i32 1, !dbg !2810
  br label %42

42:                                               ; preds = %19, %35, %38, %27, %3, %33
  %43 = phi i32 [ 1, %27 ], [ %1, %3 ], [ %34, %33 ], [ 1, %35 ], [ %41, %38 ], [ 1, %19 ], !dbg !2811
  ret i32 %43, !dbg !2812
}

; Function Attrs: noimplicitfloat
declare !dbg !2813 dso_local i32 @Port_HudPartCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ModHudProject(i32 noundef %0, ptr noundef %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #0 !dbg !2814 {
  %5 = alloca [4 x i32], align 16, !DIAssignID !2823
    #dbg_assign(i1 poison, !2820, !DIExpression(), !2823, ptr %5, !DIExpression(), !2824)
    #dbg_value(i32 %0, !2816, !DIExpression(), !2824)
    #dbg_value(ptr %1, !2817, !DIExpression(), !2824)
    #dbg_value(ptr %2, !2818, !DIExpression(), !2824)
    #dbg_value(ptr %3, !2819, !DIExpression(), !2824)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !2825
  %6 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !2826
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2828
  br i1 %7, label %23, label %8, !dbg !2829

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 812, !dbg !2830
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2830
  %11 = icmp eq i32 %10, 0, !dbg !2831
  br i1 %11, label %12, label %21, !dbg !2832

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 704, !dbg !2833
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 16, !dbg !2833
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2834
  br i1 %15, label %23, label %16, !dbg !2835

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 776, !dbg !2836
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2836
  %19 = and i32 %18, 3, !dbg !2837
  %20 = icmp eq i32 %19, 1, !dbg !2837
  br i1 %20, label %21, label %23, !dbg !2837

21:                                               ; preds = %16, %8
  %22 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2838
  br label %23, !dbg !2839

23:                                               ; preds = %4, %12, %16, %21
  %24 = phi ptr [ %22, %21 ], [ null, %16 ], [ null, %12 ], [ null, %4 ], !dbg !2840
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !2841
    #dbg_value(ptr addrspace(271) %25, !2822, !DIExpression(), !2824)
  %26 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2842
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !2844
  %28 = icmp slt i32 %0, 0
  %29 = or i1 %28, %27, !dbg !2845
  br i1 %29, label %91, label %30, !dbg !2845

30:                                               ; preds = %23
  %31 = tail call i32 @Port_ModHudViewCount() #13, !dbg !2846
  %32 = icmp slt i32 %0, %31, !dbg !2847
  br i1 %32, label %33, label %91, !dbg !2848

33:                                               ; preds = %30
  %34 = load i32, ptr @sModHudCameraMask, align 4, !dbg !2849
  %35 = shl nuw i32 1, %0, !dbg !2851
  %36 = and i32 %34, %35, !dbg !2852
  %37 = icmp eq i32 %36, 0, !dbg !2853
  br i1 %37, label %45, label %38, !dbg !2854

38:                                               ; preds = %33
  %39 = zext nneg i32 %0 to i64, !dbg !2855
  %40 = getelementptr inbounds nuw %struct.Mtx44, ptr @sModHudMatrices, i64 %39, !dbg !2855
  %41 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %5, ptr noundef nonnull %40, ptr noundef %1) #12, !dbg !2857
  %42 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2858
  %43 = load i32, ptr %42, align 4, !dbg !2858
  %44 = icmp slt i32 %43, 1, !dbg !2860
  br i1 %44, label %91, label %80, !dbg !2861

45:                                               ; preds = %33
  %46 = icmp eq ptr addrspace(271) %25, null, !dbg !2862
  br i1 %46, label %54, label %47, !dbg !2864

47:                                               ; preds = %45
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 320, !dbg !2865
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2867
  %50 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %5, ptr noundef %49, ptr noundef %1) #12, !dbg !2868
  %51 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2869
  %52 = load i32, ptr %51, align 4, !dbg !2869
  %53 = icmp slt i32 %52, 1, !dbg !2871
  br i1 %53, label %91, label %80, !dbg !2872

54:                                               ; preds = %45
  %55 = tail call i32 @Port_QuadMode() #12, !dbg !2873
  %56 = icmp eq i32 %55, 0, !dbg !2875
  br i1 %56, label %60, label %57, !dbg !2876

57:                                               ; preds = %54
  %58 = tail call i32 @Port_QuarterProject(i32 noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #13, !dbg !2877
  %59 = icmp eq i32 %58, 0, !dbg !2880
  br i1 %59, label %91, label %84, !dbg !2881

60:                                               ; preds = %54
  %61 = tail call i32 @Port_ModHudViewCount() #13, !dbg !2882
  %62 = icmp eq i32 %61, 1, !dbg !2884
  br i1 %62, label %63, label %68, !dbg !2885

63:                                               ; preds = %60
  %64 = tail call i32 @BtlCam_GetPriorityView() #13, !dbg !2886
    #dbg_value(i32 %64, !2821, !DIExpression(), !2824)
  %65 = icmp slt i32 %64, 0, !dbg !2887
  br i1 %65, label %66, label %68, !dbg !2889

66:                                               ; preds = %63
  %67 = tail call i32 @BtlCam_GetDefaultView() #13, !dbg !2890
    #dbg_value(i32 %67, !2821, !DIExpression(), !2824)
  br label %68, !dbg !2891

68:                                               ; preds = %60, %66, %63
  %69 = phi i32 [ %67, %66 ], [ %64, %63 ], [ %0, %60 ], !dbg !2892
    #dbg_value(i32 %69, !2821, !DIExpression(), !2824)
  %70 = icmp ugt i32 %69, 1, !dbg !2893
  %71 = select i1 %70, i32 0, i32 %69, !dbg !2893
    #dbg_value(i32 %71, !2821, !DIExpression(), !2824)
  %72 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2895
  %73 = getelementptr %struct.BtlCamView, ptr addrspace(271) %72, i32 %71, !dbg !2895
  %74 = getelementptr i8, ptr addrspace(271) %73, i32 2144, !dbg !2896
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !2897
  %76 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %5, ptr noundef %75, ptr noundef %1) #12, !dbg !2898
  %77 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2899
  %78 = load i32, ptr %77, align 4, !dbg !2899
  %79 = icmp slt i32 %78, 1, !dbg !2901
  br i1 %79, label %91, label %80, !dbg !2902

80:                                               ; preds = %68, %47, %38
  %81 = load i32, ptr %5, align 16, !dbg !2903
  store i32 %81, ptr %2, align 4, !dbg !2903
  %82 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2903
  %83 = load i32, ptr %82, align 4, !dbg !2903
  store i32 %83, ptr %3, align 4, !dbg !2903
  br label %84, !dbg !2904

84:                                               ; preds = %80, %57
  %85 = load i32, ptr %2, align 4, !dbg !2904
  %86 = add nsw i32 %85, -28672, !dbg !2905
  %87 = sdiv i32 %86, 16, !dbg !2906
  store i32 %87, ptr %2, align 4, !dbg !2907
  %88 = load i32, ptr %3, align 4, !dbg !2908
  %89 = add nsw i32 %88, -29184, !dbg !2909
  %90 = sdiv i32 %89, 16, !dbg !2910
  store i32 %90, ptr %3, align 4, !dbg !2911
  br label %91, !dbg !2912

91:                                               ; preds = %68, %57, %47, %38, %23, %30, %84
  %92 = phi i32 [ 0, %57 ], [ 0, %23 ], [ 1, %84 ], [ 0, %38 ], [ 0, %47 ], [ 0, %30 ], [ 0, %68 ], !dbg !2824
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2913
  ret i32 %92, !dbg !2914
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ModHudProjectFine(i32 noundef %0, ptr noundef %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #0 !dbg !2915 {
  %5 = alloca [4 x i32], align 16, !DIAssignID !2924
    #dbg_assign(i1 poison, !2921, !DIExpression(), !2924, ptr %5, !DIExpression(), !2925)
    #dbg_value(i32 %0, !2917, !DIExpression(), !2925)
    #dbg_value(ptr %1, !2918, !DIExpression(), !2925)
    #dbg_value(ptr %2, !2919, !DIExpression(), !2925)
    #dbg_value(ptr %3, !2920, !DIExpression(), !2925)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !2926
  %6 = load ptr addrspace(271), ptr @gDemoCam, align 4, !dbg !2927
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2929
  br i1 %7, label %23, label %8, !dbg !2930

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 812, !dbg !2931
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2931
  %11 = icmp eq i32 %10, 0, !dbg !2932
  br i1 %11, label %12, label %21, !dbg !2933

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 704, !dbg !2934
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 16, !dbg !2934
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !2935
  br i1 %15, label %23, label %16, !dbg !2936

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 776, !dbg !2937
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2937
  %19 = and i32 %18, 3, !dbg !2938
  %20 = icmp eq i32 %19, 1, !dbg !2938
  br i1 %20, label %21, label %23, !dbg !2938

21:                                               ; preds = %16, %8
  %22 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2939
  br label %23, !dbg !2940

23:                                               ; preds = %4, %12, %16, %21
  %24 = phi ptr [ %22, %21 ], [ null, %16 ], [ null, %12 ], [ null, %4 ], !dbg !2941
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !2942
    #dbg_value(ptr addrspace(271) %25, !2923, !DIExpression(), !2925)
  %26 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2943
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !2945
  %28 = icmp slt i32 %0, 0
  %29 = or i1 %28, %27, !dbg !2946
  br i1 %29, label %89, label %30, !dbg !2946

30:                                               ; preds = %23
  %31 = tail call i32 @Port_ModHudViewCount() #13, !dbg !2947
  %32 = icmp slt i32 %0, %31, !dbg !2948
  br i1 %32, label %33, label %89, !dbg !2949

33:                                               ; preds = %30
  %34 = load i32, ptr @sModHudCameraMask, align 4, !dbg !2950
  %35 = shl nuw i32 1, %0, !dbg !2952
  %36 = and i32 %34, %35, !dbg !2953
  %37 = icmp eq i32 %36, 0, !dbg !2954
  br i1 %37, label %45, label %38, !dbg !2955

38:                                               ; preds = %33
  %39 = zext nneg i32 %0 to i64, !dbg !2956
  %40 = getelementptr inbounds nuw %struct.Mtx44, ptr @sModHudMatrices, i64 %39, !dbg !2956
  %41 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %5, ptr noundef nonnull %40, ptr noundef %1) #12, !dbg !2958
  %42 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2959
  %43 = load i32, ptr %42, align 4, !dbg !2959
  %44 = icmp slt i32 %43, 1, !dbg !2961
  br i1 %44, label %89, label %80, !dbg !2962

45:                                               ; preds = %33
  %46 = icmp eq ptr addrspace(271) %25, null, !dbg !2963
  br i1 %46, label %54, label %47, !dbg !2965

47:                                               ; preds = %45
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 320, !dbg !2966
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2968
  %50 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %5, ptr noundef %49, ptr noundef %1) #12, !dbg !2969
  %51 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2970
  %52 = load i32, ptr %51, align 4, !dbg !2970
  %53 = icmp slt i32 %52, 1, !dbg !2972
  br i1 %53, label %89, label %80, !dbg !2973

54:                                               ; preds = %45
  %55 = tail call i32 @Port_QuadMode() #12, !dbg !2974
  %56 = icmp eq i32 %55, 0, !dbg !2976
  br i1 %56, label %60, label %57, !dbg !2977

57:                                               ; preds = %54
  %58 = tail call i32 @Port_QuarterProject(i32 noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #13, !dbg !2978
  %59 = icmp eq i32 %58, 0, !dbg !2981
  br i1 %59, label %89, label %84, !dbg !2982

60:                                               ; preds = %54
  %61 = tail call i32 @Port_ModHudViewCount() #13, !dbg !2983
  %62 = icmp eq i32 %61, 1, !dbg !2985
  br i1 %62, label %63, label %68, !dbg !2986

63:                                               ; preds = %60
  %64 = tail call i32 @BtlCam_GetPriorityView() #13, !dbg !2987
    #dbg_value(i32 %64, !2922, !DIExpression(), !2925)
  %65 = icmp slt i32 %64, 0, !dbg !2988
  br i1 %65, label %66, label %68, !dbg !2990

66:                                               ; preds = %63
  %67 = tail call i32 @BtlCam_GetDefaultView() #13, !dbg !2991
    #dbg_value(i32 %67, !2922, !DIExpression(), !2925)
  br label %68, !dbg !2992

68:                                               ; preds = %60, %66, %63
  %69 = phi i32 [ %67, %66 ], [ %64, %63 ], [ %0, %60 ], !dbg !2993
    #dbg_value(i32 %69, !2922, !DIExpression(), !2925)
  %70 = icmp ugt i32 %69, 1, !dbg !2994
  %71 = select i1 %70, i32 0, i32 %69, !dbg !2994
    #dbg_value(i32 %71, !2922, !DIExpression(), !2925)
  %72 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2996
  %73 = getelementptr %struct.BtlCamView, ptr addrspace(271) %72, i32 %71, !dbg !2996
  %74 = getelementptr i8, ptr addrspace(271) %73, i32 2144, !dbg !2997
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !2998
  %76 = call i32 @Mtx_ProjectPoint(ptr noundef nonnull %5, ptr noundef %75, ptr noundef %1) #12, !dbg !2999
  %77 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !3000
  %78 = load i32, ptr %77, align 4, !dbg !3000
  %79 = icmp slt i32 %78, 1, !dbg !3002
  br i1 %79, label %89, label %80, !dbg !3003

80:                                               ; preds = %68, %47, %38
  %81 = load i32, ptr %5, align 16, !dbg !3004
  store i32 %81, ptr %2, align 4, !dbg !3004
  %82 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3004
  %83 = load i32, ptr %82, align 4, !dbg !3004
  store i32 %83, ptr %3, align 4, !dbg !3004
  br label %84, !dbg !3005

84:                                               ; preds = %80, %57
  %85 = load i32, ptr %2, align 4, !dbg !3005
  %86 = add nsw i32 %85, -28672, !dbg !3006
  store i32 %86, ptr %2, align 4, !dbg !3007
  %87 = load i32, ptr %3, align 4, !dbg !3008
  %88 = add nsw i32 %87, -29184, !dbg !3009
  store i32 %88, ptr %3, align 4, !dbg !3010
  br label %89, !dbg !3011

89:                                               ; preds = %68, %57, %47, %38, %23, %30, %84
  %90 = phi i32 [ 0, %57 ], [ 0, %23 ], [ 1, %84 ], [ 0, %38 ], [ 0, %47 ], [ 0, %30 ], [ 0, %68 ], !dbg !2925
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !3012
  ret i32 %90, !dbg !3013
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!20}
!llvm.module.flags = !{!174, !175, !176, !177, !178, !179, !180}
!llvm.ident = !{!181}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "tmp", scope: !2, file: !3, line: 422, type: !51, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "Port_QuarterProject", scope: !3, file: !3, line: 417, type: !4, scopeLine: 417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !162, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/btl_cam.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !6, !9, !19, !19}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !11, line: 13, baseType: !12)
!11 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !11, line: 8, size: 128, elements: !13)
!13 = !{!14, !16, !17, !18}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !12, file: !11, line: 9, baseType: !15, size: 32)
!15 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !12, file: !11, line: 10, baseType: !15, size: 32, offset: 32)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !12, file: !11, line: 11, baseType: !15, size: 32, offset: 64)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !12, file: !11, line: 12, baseType: !15, size: 32, offset: 96)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!20 = distinct !DICompileUnit(language: DW_LANG_C89, file: !21, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !22, globals: !41, splitDebugInlining: false, nameTableKind: None)
!21 = !DIFile(filename: "/src/src/battle/btl_cam.c", directory: "/src")
!22 = !{!23, !38, !6, !40}
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "ViewScissor", file: !25, line: 19, baseType: !26)
!25 = !DIFile(filename: "include/main.h", directory: "/src")
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ViewScissor", file: !25, line: 13, size: 4224, elements: !27)
!27 = !{!28, !34, !35, !36, !37}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !26, file: !25, line: 14, baseType: !29, size: 4096)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 4096, elements: !32)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !31)
!31 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!32 = !{!33}
!33 = !DISubrange(count: 512)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !26, file: !25, line: 15, baseType: !6, size: 32, offset: 4096)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !26, file: !25, line: 16, baseType: !6, size: 32, offset: 4128)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !26, file: !25, line: 17, baseType: !6, size: 32, offset: 4160)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !26, file: !25, line: 18, baseType: !6, size: 32, offset: 4192)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !39)
!39 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!41 = !{!0, !42, !114, !119, !125, !130, !135, !143, !145, !149, !151, !153, !155, !160}
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "trace", scope: !44, file: !3, line: 556, type: !6, isLocal: true, isDefinition: true)
!44 = distinct !DISubprogram(name: "BtlCam_UpdateView", scope: !3, file: !3, line: 481, type: !45, scopeLine: 481, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !47, keyInstructions: true)
!45 = !DISubroutineType(types: !46)
!46 = !{null, !6}
!47 = !{!48, !49, !99, !100, !104, !105, !107, !109, !111}
!48 = !DILocalVariable(name: "side", arg: 1, scope: !44, file: !3, line: 481, type: !6)
!49 = !DILocalVariable(name: "view", scope: !44, file: !3, line: 482, type: !50)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCamView", file: !52, line: 108, baseType: !53)
!52 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCamView", file: !52, line: 100, size: 5248, elements: !54)
!54 = !{!55, !93, !94, !95, !96, !97, !98}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !53, file: !52, line: 101, baseType: !56, size: 4864, align: 128)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "View", file: !52, line: 92, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "View", file: !52, line: 65, size: 4864, align: 128, elements: !58)
!58 = !{!59, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !57, file: !52, line: 66, baseType: !60, size: 512)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !11, line: 27, baseType: !61)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !11, line: 25, size: 512, elements: !62)
!62 = !{!63}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !61, file: !11, line: 26, baseType: !64, size: 512)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 512, elements: !65)
!65 = !{!66, !66}
!66 = !DISubrange(count: 4)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !57, file: !52, line: 67, baseType: !60, size: 512, offset: 512)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "view2screen", scope: !57, file: !52, line: 68, baseType: !60, size: 512, offset: 1024)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "view2clip", scope: !57, file: !52, line: 69, baseType: !60, size: 512, offset: 1536)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !57, file: !52, line: 70, baseType: !60, size: 512, offset: 2048)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !57, file: !52, line: 71, baseType: !60, size: 512, offset: 2560)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "world2clip", scope: !57, file: !52, line: 72, baseType: !60, size: 512, offset: 3072)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C0", scope: !57, file: !52, line: 73, baseType: !60, size: 512, offset: 3584)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !57, file: !52, line: 74, baseType: !6, size: 32, offset: 4096)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !57, file: !52, line: 75, baseType: !6, size: 32, offset: 4128)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !57, file: !52, line: 76, baseType: !6, size: 32, offset: 4160)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !57, file: !52, line: 77, baseType: !6, size: 32, offset: 4192)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "screenSize", scope: !57, file: !52, line: 78, baseType: !10, size: 128, offset: 4224)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !57, file: !52, line: 79, baseType: !10, size: 128, offset: 4352)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "aspect", scope: !57, file: !52, line: 80, baseType: !81, size: 32, offset: 4480)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !15)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !57, file: !52, line: 81, baseType: !81, size: 32, offset: 4512)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "aspectX", scope: !57, file: !52, line: 82, baseType: !81, size: 32, offset: 4544)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "aspectY", scope: !57, file: !52, line: 83, baseType: !81, size: 32, offset: 4576)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "centerX", scope: !57, file: !52, line: 84, baseType: !81, size: 32, offset: 4608)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "centerY", scope: !57, file: !52, line: 85, baseType: !81, size: 32, offset: 4640)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "zMin", scope: !57, file: !52, line: 86, baseType: !81, size: 32, offset: 4672)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "zMax", scope: !57, file: !52, line: 87, baseType: !81, size: 32, offset: 4704)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "nearZ", scope: !57, file: !52, line: 88, baseType: !81, size: 32, offset: 4736)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "farZ", scope: !57, file: !52, line: 89, baseType: !81, size: 32, offset: 4768)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk258", scope: !57, file: !52, line: 90, baseType: !81, size: 32, offset: 4800)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk25C", scope: !57, file: !52, line: 91, baseType: !81, size: 32, offset: 4832)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !53, file: !52, line: 102, baseType: !10, size: 128, offset: 4864)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !53, file: !52, line: 103, baseType: !10, size: 128, offset: 4992)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "split", scope: !53, file: !52, line: 104, baseType: !6, size: 32, offset: 5120)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !53, file: !52, line: 105, baseType: !6, size: 32, offset: 5152)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "priority", scope: !53, file: !52, line: 106, baseType: !6, size: 32, offset: 5184)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk28C", scope: !53, file: !52, line: 107, baseType: !6, size: 32, offset: 5216)
!99 = !DILocalVariable(name: "objId", scope: !44, file: !3, line: 483, type: !6)
!100 = !DILocalVariable(name: "q", scope: !101, file: !3, line: 491, type: !6)
!101 = distinct !DILexicalBlock(scope: !102, file: !3, line: 490, column: 58)
!102 = distinct !DILexicalBlock(scope: !103, file: !3, line: 490, column: 13)
!103 = distinct !DILexicalBlock(scope: !44, file: !3, line: 485, column: 5)
!104 = !DILocalVariable(name: "f", scope: !101, file: !3, line: 492, type: !6)
!105 = !DILocalVariable(name: "n", scope: !106, file: !3, line: 507, type: !8)
!106 = distinct !DILexicalBlock(scope: !44, file: !3, line: 507, column: 5)
!107 = !DILocalVariable(name: "k", scope: !108, file: !3, line: 520, type: !6)
!108 = distinct !DILexicalBlock(scope: !44, file: !3, line: 514, column: 5)
!109 = !DILocalVariable(name: "w", scope: !110, file: !3, line: 534, type: !6)
!110 = distinct !DILexicalBlock(scope: !44, file: !3, line: 530, column: 5)
!111 = !DILocalVariable(name: "actor", scope: !112, file: !3, line: 548, type: !8)
!112 = distinct !DILexicalBlock(scope: !113, file: !3, line: 543, column: 33)
!113 = distinct !DILexicalBlock(scope: !44, file: !3, line: 543, column: 9)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(name: "ticks", scope: !44, file: !3, line: 556, type: !116, isLocal: true, isDefinition: true)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 64, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 2)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !3, line: 557, type: !121, isLocal: true, isDefinition: true)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 168, elements: !123)
!122 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!123 = !{!124}
!124 = !DISubrange(count: 21)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !3, line: 560, type: !127, isLocal: true, isDefinition: true)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 152, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 19)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !3, line: 561, type: !132, isLocal: true, isDefinition: true)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 160, elements: !133)
!133 = !{!134}
!134 = !DISubrange(count: 20)
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(name: "impact", scope: !137, file: !3, line: 705, type: !56, isLocal: true, isDefinition: true)
!137 = distinct !DISubprogram(name: "BtlCam_ApplyView", scope: !3, file: !3, line: 701, type: !45, scopeLine: 701, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !138, keyInstructions: true)
!138 = !{!139, !140, !142}
!139 = !DILocalVariable(name: "scissor", arg: 1, scope: !137, file: !3, line: 701, type: !6)
!140 = !DILocalVariable(name: "eye", scope: !141, file: !3, line: 705, type: !10)
!141 = distinct !DILexicalBlock(scope: !137, file: !3, line: 705, column: 5)
!142 = !DILocalVariable(name: "rot", scope: !141, file: !3, line: 705, type: !10)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(name: "gPortViewPass", scope: !20, file: !3, line: 373, type: !6, isLocal: false, isDefinition: true)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(name: "sModHudMatrices", scope: !20, file: !3, line: 937, type: !147, isLocal: true, isDefinition: true)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 2048, elements: !148)
!148 = !{!66}
!149 = !DIGlobalVariableExpression(var: !150, expr: !DIExpression())
!150 = distinct !DIGlobalVariable(name: "sModHudCameraCount", scope: !20, file: !3, line: 938, type: !6, isLocal: true, isDefinition: true)
!151 = !DIGlobalVariableExpression(var: !152, expr: !DIExpression())
!152 = distinct !DIGlobalVariable(name: "sModHudCameraMask", scope: !20, file: !3, line: 938, type: !6, isLocal: true, isDefinition: true)
!153 = !DIGlobalVariableExpression(var: !154, expr: !DIExpression())
!154 = distinct !DIGlobalVariable(name: "sPortQuadAspect", scope: !20, file: !3, line: 375, type: !6, isLocal: true, isDefinition: true)
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(name: "sPortQuad", scope: !20, file: !3, line: 374, type: !157, isLocal: true, isDefinition: true)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 24320, align: 128, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 5)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(name: "sPortViewObj", scope: !20, file: !3, line: 474, type: !116, isLocal: true, isDefinition: true)
!162 = !{!163, !164, !165, !166, !167, !169, !170, !172, !173}
!163 = !DILocalVariable(name: "q", arg: 1, scope: !2, file: !3, line: 417, type: !6)
!164 = !DILocalVariable(name: "pos", arg: 2, scope: !2, file: !3, line: 417, type: !9)
!165 = !DILocalVariable(name: "x", arg: 3, scope: !2, file: !3, line: 417, type: !19)
!166 = !DILocalVariable(name: "y", arg: 4, scope: !2, file: !3, line: 417, type: !19)
!167 = !DILocalVariable(name: "was", scope: !2, file: !3, line: 423, type: !168)
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!169 = !DILocalVariable(name: "r", scope: !2, file: !3, line: 424, type: !6)
!170 = !DILocalVariable(name: "__r2l1", scope: !171, file: !3, line: 427, type: !9)
!171 = distinct !DILexicalBlock(scope: !2, file: !3, line: 427, column: 6)
!172 = !DILocalVariable(name: "__r2l2", scope: !171, file: !3, line: 427, type: !9)
!173 = !DILocalVariable(name: "__r2l3", scope: !171, file: !3, line: 427, type: !6)
!174 = !{i32 7, !"Dwarf Version", i32 4}
!175 = !{i32 2, !"Debug Info Version", i32 3}
!176 = !{i32 1, !"wchar_size", i32 2}
!177 = !{i32 8, !"PIC Level", i32 2}
!178 = !{i32 7, !"uwtable", i32 2}
!179 = !{i32 1, !"MaxTLSAlign", i32 65536}
!180 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!181 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!182 = distinct !DISubprogram(name: "View_BuildProjection", scope: !3, file: !3, line: 56, type: !183, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !186, keyInstructions: true)
!183 = !DISubroutineType(types: !184)
!184 = !{null, !185}
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 64)
!186 = !{!187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199}
!187 = !DILocalVariable(name: "view", arg: 1, scope: !182, file: !3, line: 56, type: !185)
!188 = !DILocalVariable(name: "tmp", scope: !182, file: !3, line: 57, type: !60)
!189 = !DILocalVariable(name: "zScale", scope: !182, file: !3, line: 58, type: !81)
!190 = !DILocalVariable(name: "zOfs", scope: !182, file: !3, line: 59, type: !81)
!191 = !DILocalVariable(name: "hw", scope: !182, file: !3, line: 60, type: !81)
!192 = !DILocalVariable(name: "hh", scope: !182, file: !3, line: 61, type: !81)
!193 = !DILocalVariable(name: "ox", scope: !182, file: !3, line: 62, type: !81)
!194 = !DILocalVariable(name: "oy", scope: !182, file: !3, line: 63, type: !81)
!195 = !DILocalVariable(name: "l", scope: !182, file: !3, line: 64, type: !81)
!196 = !DILocalVariable(name: "r", scope: !182, file: !3, line: 65, type: !81)
!197 = !DILocalVariable(name: "t", scope: !182, file: !3, line: 66, type: !81)
!198 = !DILocalVariable(name: "b", scope: !182, file: !3, line: 67, type: !81)
!199 = !DILocalVariable(name: "s", scope: !182, file: !3, line: 68, type: !81)
!200 = distinct !DIAssignID()
!201 = !DILocation(line: 0, scope: !182)
!202 = !DILocation(line: 57, column: 5, scope: !182)
!203 = !DILocation(line: 70, column: 20, scope: !182)
!204 = !DILocation(line: 70, column: 33, scope: !182)
!205 = !DILocation(line: 70, column: 47, scope: !182)
!206 = !DILocation(line: 70, column: 60, scope: !182)
!207 = !DILocation(line: 70, column: 52, scope: !182)
!208 = !DILocation(line: 70, column: 39, scope: !182)
!209 = !DILocation(line: 70, column: 80, scope: !182)
!210 = !DILocation(line: 70, column: 66, scope: !182, atomGroup: 1, atomRank: 2)
!211 = !DILocation(line: 71, column: 30, scope: !182)
!212 = !DILocation(line: 71, column: 41, scope: !182)
!213 = !DILocation(line: 71, column: 22, scope: !182)
!214 = !DILocation(line: 71, column: 51, scope: !182)
!215 = !DILocation(line: 71, column: 43, scope: !182, atomGroup: 2, atomRank: 2)
!216 = !DILocation(line: 72, column: 41, scope: !182)
!217 = !DILocation(line: 72, column: 22, scope: !182)
!218 = !DILocation(line: 72, column: 43, scope: !182, atomGroup: 3, atomRank: 2)
!219 = !DILocation(line: 73, column: 25, scope: !182)
!220 = !DILocation(line: 73, column: 53, scope: !182)
!221 = !DILocation(line: 73, column: 39, scope: !182)
!222 = !DILocation(line: 73, column: 67, scope: !182, atomGroup: 4, atomRank: 2)
!223 = !DILocation(line: 74, column: 17, scope: !182)
!224 = !DILocation(line: 74, column: 25, scope: !182)
!225 = !DILocation(line: 74, column: 72, scope: !182)
!226 = !DILocation(line: 74, column: 64, scope: !182)
!227 = !DILocation(line: 74, column: 42, scope: !182, atomGroup: 5, atomRank: 2)
!228 = !DILocation(line: 75, column: 17, scope: !182)
!229 = !DILocation(line: 75, column: 25, scope: !182)
!230 = !DILocation(line: 75, column: 72, scope: !182)
!231 = !DILocation(line: 75, column: 64, scope: !182)
!232 = !DILocation(line: 75, column: 42, scope: !182, atomGroup: 6, atomRank: 2)
!233 = !DILocation(line: 77, column: 30, scope: !182)
!234 = !DILocation(line: 77, column: 5, scope: !182)
!235 = !DILocation(line: 78, column: 39, scope: !182)
!236 = !DILocation(line: 78, column: 58, scope: !182)
!237 = !DILocation(line: 78, column: 50, scope: !182, atomGroup: 7, atomRank: 2)
!238 = !DILocation(line: 78, column: 31, scope: !182, atomGroup: 7, atomRank: 1)
!239 = !DILocation(line: 79, column: 5, scope: !182)
!240 = !DILocation(line: 79, column: 31, scope: !182, atomGroup: 8, atomRank: 1)
!241 = !DILocation(line: 80, column: 5, scope: !182)
!242 = !DILocation(line: 80, column: 31, scope: !182, atomGroup: 9, atomRank: 1)
!243 = !DILocation(line: 81, column: 5, scope: !182)
!244 = !DILocation(line: 81, column: 31, scope: !182, atomGroup: 10, atomRank: 1)
!245 = !DILocation(line: 82, column: 5, scope: !182)
!246 = !DILocation(line: 82, column: 31, scope: !182, atomGroup: 11, atomRank: 1)
!247 = !DILocation(line: 83, column: 5, scope: !182)
!248 = !DILocation(line: 83, column: 31, scope: !182, atomGroup: 12, atomRank: 1)
!249 = !DILocation(line: 84, column: 5, scope: !182)
!250 = !DILocation(line: 85, column: 25, scope: !182, atomGroup: 13, atomRank: 2)
!251 = !DILocation(line: 85, column: 17, scope: !182, atomGroup: 13, atomRank: 1)
!252 = distinct !DIAssignID()
!253 = !DILocation(line: 86, column: 25, scope: !182, atomGroup: 14, atomRank: 2)
!254 = !DILocation(line: 86, column: 5, scope: !182)
!255 = !DILocation(line: 86, column: 17, scope: !182, atomGroup: 14, atomRank: 1)
!256 = distinct !DIAssignID()
!257 = !DILocation(line: 87, column: 5, scope: !182)
!258 = !DILocation(line: 87, column: 17, scope: !182, atomGroup: 15, atomRank: 1)
!259 = distinct !DIAssignID()
!260 = !DILocation(line: 88, column: 25, scope: !182, atomGroup: 16, atomRank: 2)
!261 = !DILocation(line: 88, column: 5, scope: !182)
!262 = !DILocation(line: 88, column: 17, scope: !182, atomGroup: 16, atomRank: 1)
!263 = distinct !DIAssignID()
!264 = !DILocation(line: 89, column: 25, scope: !182, atomGroup: 17, atomRank: 2)
!265 = !DILocation(line: 89, column: 5, scope: !182)
!266 = !DILocation(line: 89, column: 17, scope: !182, atomGroup: 17, atomRank: 1)
!267 = distinct !DIAssignID()
!268 = !DILocation(line: 90, column: 5, scope: !182)
!269 = !DILocation(line: 90, column: 17, scope: !182, atomGroup: 18, atomRank: 1)
!270 = distinct !DIAssignID()
!271 = !DILocation(line: 91, column: 5, scope: !182)
!272 = !DILocation(line: 93, column: 15, scope: !182)
!273 = !DILocation(line: 93, column: 29, scope: !182)
!274 = !DILocation(line: 93, column: 21, scope: !182, atomGroup: 19, atomRank: 2)
!275 = !DILocation(line: 94, column: 36, scope: !182)
!276 = !DILocation(line: 94, column: 44, scope: !182)
!277 = !DILocation(line: 94, column: 27, scope: !182)
!278 = !DILocation(line: 94, column: 70, scope: !182)
!279 = !DILocation(line: 94, column: 62, scope: !182)
!280 = !DILocation(line: 94, column: 78, scope: !182, atomGroup: 20, atomRank: 2)
!281 = !DILocation(line: 95, column: 24, scope: !182)
!282 = !DILocation(line: 95, column: 59, scope: !182)
!283 = !DILocation(line: 95, column: 75, scope: !182, atomGroup: 21, atomRank: 2)
!284 = !DILocation(line: 96, column: 36, scope: !182)
!285 = !DILocation(line: 96, column: 44, scope: !182)
!286 = !DILocation(line: 96, column: 27, scope: !182)
!287 = !DILocation(line: 96, column: 70, scope: !182)
!288 = !DILocation(line: 96, column: 62, scope: !182)
!289 = !DILocation(line: 96, column: 80, scope: !182)
!290 = !DILocation(line: 96, column: 78, scope: !182, atomGroup: 22, atomRank: 2)
!291 = !DILocation(line: 97, column: 24, scope: !182)
!292 = !DILocation(line: 97, column: 59, scope: !182)
!293 = !DILocation(line: 97, column: 75, scope: !182, atomGroup: 23, atomRank: 2)
!294 = !DILocation(line: 98, column: 28, scope: !182)
!295 = !DILocation(line: 98, column: 23, scope: !182, atomGroup: 24, atomRank: 2)
!296 = !DILocation(line: 99, column: 42, scope: !182)
!297 = !DILocation(line: 99, column: 56, scope: !182, atomGroup: 25, atomRank: 2)
!298 = !DILocation(line: 99, column: 11, scope: !182)
!299 = !DILocation(line: 99, column: 26, scope: !182, atomGroup: 25, atomRank: 1)
!300 = !DILocation(line: 100, column: 5, scope: !182)
!301 = !DILocation(line: 100, column: 26, scope: !182, atomGroup: 26, atomRank: 1)
!302 = !DILocation(line: 101, column: 31, scope: !182)
!303 = !DILocation(line: 101, column: 36, scope: !182, atomGroup: 27, atomRank: 2)
!304 = !DILocation(line: 101, column: 5, scope: !182)
!305 = !DILocation(line: 101, column: 26, scope: !182, atomGroup: 27, atomRank: 1)
!306 = !DILocation(line: 102, column: 5, scope: !182)
!307 = !DILocation(line: 102, column: 26, scope: !182, atomGroup: 28, atomRank: 1)
!308 = !DILocation(line: 103, column: 28, scope: !182)
!309 = !DILocation(line: 103, column: 23, scope: !182, atomGroup: 29, atomRank: 2)
!310 = !DILocation(line: 104, column: 5, scope: !182)
!311 = !DILocation(line: 104, column: 26, scope: !182, atomGroup: 30, atomRank: 1)
!312 = !DILocation(line: 105, column: 56, scope: !182, atomGroup: 31, atomRank: 2)
!313 = !DILocation(line: 105, column: 5, scope: !182)
!314 = !DILocation(line: 105, column: 26, scope: !182, atomGroup: 31, atomRank: 1)
!315 = !DILocation(line: 106, column: 31, scope: !182)
!316 = !DILocation(line: 106, column: 36, scope: !182, atomGroup: 32, atomRank: 2)
!317 = !DILocation(line: 106, column: 5, scope: !182)
!318 = !DILocation(line: 106, column: 26, scope: !182, atomGroup: 32, atomRank: 1)
!319 = !DILocation(line: 107, column: 5, scope: !182)
!320 = !DILocation(line: 107, column: 26, scope: !182, atomGroup: 33, atomRank: 1)
!321 = !DILocation(line: 108, column: 32, scope: !182)
!322 = !DILocation(line: 108, column: 37, scope: !182)
!323 = !DILocation(line: 108, column: 23, scope: !182, atomGroup: 34, atomRank: 2)
!324 = !DILocation(line: 109, column: 5, scope: !182)
!325 = !DILocation(line: 109, column: 26, scope: !182, atomGroup: 35, atomRank: 1)
!326 = !DILocation(line: 110, column: 5, scope: !182)
!327 = !DILocation(line: 110, column: 26, scope: !182, atomGroup: 36, atomRank: 1)
!328 = !DILocation(line: 111, column: 28, scope: !182)
!329 = !DILocation(line: 111, column: 41, scope: !182, atomGroup: 37, atomRank: 2)
!330 = !DILocation(line: 111, column: 5, scope: !182)
!331 = !DILocation(line: 111, column: 26, scope: !182, atomGroup: 37, atomRank: 1)
!332 = !DILocation(line: 112, column: 28, scope: !182)
!333 = !DILocation(line: 112, column: 56, scope: !182, atomGroup: 38, atomRank: 2)
!334 = !DILocation(line: 112, column: 5, scope: !182)
!335 = !DILocation(line: 112, column: 26, scope: !182, atomGroup: 38, atomRank: 1)
!336 = !DILocation(line: 113, column: 5, scope: !182)
!337 = !DILocation(line: 113, column: 26, scope: !182, atomGroup: 39, atomRank: 1)
!338 = !DILocation(line: 114, column: 5, scope: !182)
!339 = !DILocation(line: 114, column: 26, scope: !182, atomGroup: 40, atomRank: 1)
!340 = !DILocation(line: 115, column: 5, scope: !182)
!341 = !DILocation(line: 115, column: 26, scope: !182, atomGroup: 41, atomRank: 1)
!342 = !DILocation(line: 116, column: 5, scope: !182)
!343 = !DILocation(line: 116, column: 26, scope: !182, atomGroup: 42, atomRank: 1)
!344 = !DILocation(line: 118, column: 30, scope: !182)
!345 = !DILocation(line: 118, column: 5, scope: !182)
!346 = !DILocation(line: 119, column: 53, scope: !182)
!347 = !DILocation(line: 119, column: 45, scope: !182)
!348 = !DILocation(line: 119, column: 76, scope: !182)
!349 = !DILocation(line: 119, column: 59, scope: !182)
!350 = !DILocation(line: 119, column: 90, scope: !182)
!351 = !DILocation(line: 119, column: 82, scope: !182, atomGroup: 43, atomRank: 2)
!352 = !DILocation(line: 119, column: 29, scope: !182, atomGroup: 43, atomRank: 1)
!353 = !DILocation(line: 120, column: 76, scope: !182)
!354 = !DILocation(line: 120, column: 59, scope: !182)
!355 = !DILocation(line: 120, column: 82, scope: !182, atomGroup: 44, atomRank: 2)
!356 = !DILocation(line: 120, column: 5, scope: !182)
!357 = !DILocation(line: 120, column: 29, scope: !182, atomGroup: 44, atomRank: 1)
!358 = !DILocation(line: 121, column: 38, scope: !182)
!359 = !DILocation(line: 121, column: 43, scope: !182)
!360 = !DILocation(line: 121, column: 72, scope: !182)
!361 = !DILocation(line: 121, column: 58, scope: !182, atomGroup: 45, atomRank: 2)
!362 = !DILocation(line: 121, column: 5, scope: !182)
!363 = !DILocation(line: 121, column: 29, scope: !182, atomGroup: 45, atomRank: 1)
!364 = !DILocation(line: 122, column: 5, scope: !182)
!365 = !DILocation(line: 122, column: 29, scope: !182, atomGroup: 46, atomRank: 1)
!366 = !DILocation(line: 123, column: 42, scope: !182)
!367 = !DILocation(line: 123, column: 56, scope: !182)
!368 = !DILocation(line: 123, column: 73, scope: !182, atomGroup: 47, atomRank: 2)
!369 = !DILocation(line: 123, column: 5, scope: !182)
!370 = !DILocation(line: 123, column: 29, scope: !182, atomGroup: 47, atomRank: 1)
!371 = !DILocation(line: 124, column: 5, scope: !182)
!372 = !DILocation(line: 124, column: 29, scope: !182, atomGroup: 48, atomRank: 1)
!373 = !DILocation(line: 125, column: 5, scope: !182)
!374 = !DILocation(line: 126, column: 17, scope: !182, atomGroup: 49, atomRank: 1)
!375 = distinct !DIAssignID()
!376 = !DILocation(line: 127, column: 17, scope: !182, atomGroup: 50, atomRank: 1)
!377 = distinct !DIAssignID()
!378 = !DILocation(line: 128, column: 5, scope: !182)
!379 = !DILocation(line: 130, column: 30, scope: !182)
!380 = !DILocation(line: 130, column: 5, scope: !182)
!381 = !DILocation(line: 131, column: 34, scope: !182)
!382 = !DILocation(line: 131, column: 53, scope: !182)
!383 = !DILocation(line: 131, column: 45, scope: !182)
!384 = !DILocation(line: 131, column: 61, scope: !182)
!385 = !DILocation(line: 131, column: 74, scope: !182)
!386 = !DILocation(line: 131, column: 66, scope: !182, atomGroup: 51, atomRank: 2)
!387 = !DILocation(line: 131, column: 26, scope: !182, atomGroup: 51, atomRank: 1)
!388 = !DILocation(line: 132, column: 53, scope: !182)
!389 = !DILocation(line: 132, column: 45, scope: !182)
!390 = !DILocation(line: 132, column: 61, scope: !182)
!391 = !DILocation(line: 132, column: 66, scope: !182, atomGroup: 52, atomRank: 2)
!392 = !DILocation(line: 132, column: 5, scope: !182)
!393 = !DILocation(line: 132, column: 26, scope: !182, atomGroup: 52, atomRank: 1)
!394 = !DILocation(line: 133, column: 35, scope: !182)
!395 = !DILocation(line: 133, column: 48, scope: !182)
!396 = !DILocation(line: 133, column: 40, scope: !182)
!397 = !DILocation(line: 133, column: 54, scope: !182, atomGroup: 53, atomRank: 2)
!398 = !DILocation(line: 133, column: 5, scope: !182)
!399 = !DILocation(line: 133, column: 26, scope: !182, atomGroup: 53, atomRank: 1)
!400 = !DILocation(line: 134, column: 5, scope: !182)
!401 = !DILocation(line: 134, column: 26, scope: !182, atomGroup: 54, atomRank: 1)
!402 = !DILocation(line: 135, column: 5, scope: !182)
!403 = !DILocation(line: 135, column: 26, scope: !182, atomGroup: 55, atomRank: 1)
!404 = !DILocation(line: 136, column: 40, scope: !182)
!405 = !DILocation(line: 136, column: 54, scope: !182, atomGroup: 56, atomRank: 2)
!406 = !DILocation(line: 136, column: 5, scope: !182)
!407 = !DILocation(line: 136, column: 26, scope: !182, atomGroup: 56, atomRank: 1)
!408 = !DILocation(line: 137, column: 5, scope: !182)
!409 = !DILocation(line: 137, column: 26, scope: !182, atomGroup: 57, atomRank: 1)
!410 = !DILocation(line: 138, column: 1, scope: !182)
!411 = !DILocation(line: 138, column: 1, scope: !182, atomGroup: 58, atomRank: 1)
!412 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !3, file: !3, line: 28, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!413 = !DISubroutineType(types: !414)
!414 = !{null, !415}
!415 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!416 = !DISubprogram(name: "Mtx_Mul", scope: !3, file: !3, line: 29, type: !417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = !DISubroutineType(types: !418)
!418 = !{null, !415, !415, !415}
!419 = distinct !DISubprogram(name: "View_SetProjection", scope: !3, file: !3, line: 145, type: !420, scopeLine: 146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !422, keyInstructions: true)
!420 = !DISubroutineType(types: !421)
!421 = !{null, !185, !9, !81, !81, !81, !81, !81, !81, !81, !81, !81, !81}
!422 = !{!423, !424, !425, !426, !427, !428, !429, !430, !431, !432, !433, !434, !435, !438}
!423 = !DILocalVariable(name: "view", arg: 1, scope: !419, file: !3, line: 145, type: !185)
!424 = !DILocalVariable(name: "screenSize", arg: 2, scope: !419, file: !3, line: 145, type: !9)
!425 = !DILocalVariable(name: "screenDist", arg: 3, scope: !419, file: !3, line: 145, type: !81)
!426 = !DILocalVariable(name: "aspectX", arg: 4, scope: !419, file: !3, line: 145, type: !81)
!427 = !DILocalVariable(name: "aspectY", arg: 5, scope: !419, file: !3, line: 145, type: !81)
!428 = !DILocalVariable(name: "centerX", arg: 6, scope: !419, file: !3, line: 145, type: !81)
!429 = !DILocalVariable(name: "centerY", arg: 7, scope: !419, file: !3, line: 146, type: !81)
!430 = !DILocalVariable(name: "zMin", arg: 8, scope: !419, file: !3, line: 146, type: !81)
!431 = !DILocalVariable(name: "zMax", arg: 9, scope: !419, file: !3, line: 146, type: !81)
!432 = !DILocalVariable(name: "nearZ", arg: 10, scope: !419, file: !3, line: 146, type: !81)
!433 = !DILocalVariable(name: "farZ", arg: 11, scope: !419, file: !3, line: 146, type: !81)
!434 = !DILocalVariable(name: "unk258", arg: 12, scope: !419, file: !3, line: 146, type: !81)
!435 = !DILocalVariable(name: "y", scope: !436, file: !3, line: 166, type: !81)
!436 = distinct !DILexicalBlock(scope: !437, file: !3, line: 165, column: 40)
!437 = distinct !DILexicalBlock(scope: !419, file: !3, line: 165, column: 9)
!438 = !DILocalVariable(name: "x", scope: !436, file: !3, line: 167, type: !81)
!439 = !DILocation(line: 0, scope: !419)
!440 = !DILocation(line: 148, column: 16, scope: !419)
!441 = !DILocation(line: 148, column: 13, scope: !419, atomGroup: 1, atomRank: 2)
!442 = !DILocation(line: 150, column: 22, scope: !419)
!443 = !DILocation(line: 150, column: 5, scope: !419)
!444 = !DILocation(line: 151, column: 11, scope: !419)
!445 = !DILocation(line: 151, column: 22, scope: !419, atomGroup: 2, atomRank: 1)
!446 = !DILocation(line: 152, column: 11, scope: !419)
!447 = !DILocation(line: 152, column: 19, scope: !419, atomGroup: 3, atomRank: 1)
!448 = !DILocation(line: 153, column: 11, scope: !419)
!449 = !DILocation(line: 153, column: 19, scope: !419, atomGroup: 4, atomRank: 1)
!450 = !DILocation(line: 154, column: 11, scope: !419)
!451 = !DILocation(line: 154, column: 16, scope: !419, atomGroup: 5, atomRank: 1)
!452 = !DILocation(line: 155, column: 11, scope: !419)
!453 = !DILocation(line: 155, column: 16, scope: !419, atomGroup: 6, atomRank: 1)
!454 = !DILocation(line: 156, column: 11, scope: !419)
!455 = !DILocation(line: 156, column: 17, scope: !419, atomGroup: 7, atomRank: 1)
!456 = !DILocation(line: 157, column: 11, scope: !419)
!457 = !DILocation(line: 157, column: 16, scope: !419, atomGroup: 8, atomRank: 1)
!458 = !DILocation(line: 158, column: 11, scope: !419)
!459 = !DILocation(line: 158, column: 18, scope: !419, atomGroup: 9, atomRank: 1)
!460 = !DILocation(line: 159, column: 11, scope: !419)
!461 = !DILocation(line: 159, column: 19, scope: !419, atomGroup: 10, atomRank: 1)
!462 = !DILocation(line: 160, column: 11, scope: !419)
!463 = !DILocation(line: 160, column: 19, scope: !419, atomGroup: 11, atomRank: 1)
!464 = !DILocation(line: 161, column: 17, scope: !465, atomGroup: 12, atomRank: 2)
!465 = distinct !DILexicalBlock(scope: !419, file: !3, line: 161, column: 9)
!466 = !DILocation(line: 161, column: 17, scope: !465, atomGroup: 12, atomRank: 1)
!467 = !DILocation(line: 162, column: 23, scope: !468, atomGroup: 13, atomRank: 1)
!468 = distinct !DILexicalBlock(scope: !465, file: !3, line: 161, column: 34)
!469 = !DILocation(line: 163, column: 33, scope: !468, atomGroup: 14, atomRank: 2)
!470 = !DILocation(line: 163, column: 23, scope: !468, atomGroup: 14, atomRank: 1)
!471 = !DILocation(line: 164, column: 5, scope: !468)
!472 = !DILocation(line: 165, column: 15, scope: !437)
!473 = !DILocation(line: 165, column: 23, scope: !437, atomGroup: 15, atomRank: 2)
!474 = !DILocation(line: 165, column: 23, scope: !437, atomGroup: 15, atomRank: 1)
!475 = !DILocation(line: 0, scope: !436)
!476 = !DILocation(line: 168, column: 23, scope: !436, atomGroup: 18, atomRank: 1)
!477 = !DILocation(line: 169, column: 27, scope: !436, atomGroup: 19, atomRank: 2)
!478 = !DILocation(line: 169, column: 23, scope: !436, atomGroup: 19, atomRank: 1)
!479 = !DILocation(line: 170, column: 5, scope: !436)
!480 = !DILocation(line: 171, column: 5, scope: !419)
!481 = !DILocation(line: 172, column: 1, scope: !419, atomGroup: 20, atomRank: 1)
!482 = !DISubprogram(name: "Port_WideFactor", scope: !3, file: !3, line: 141, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!483 = !DISubroutineType(types: !484)
!484 = !{!81}
!485 = !DISubprogram(name: "Vec4_Copy", scope: !3, file: !3, line: 22, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!486 = !DISubroutineType(types: !487)
!487 = !{null, !9, !9}
!488 = distinct !DISubprogram(name: "View_UpdateMatrices", scope: !3, file: !3, line: 175, type: !489, scopeLine: 175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !491, keyInstructions: true)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !185, !9}
!491 = !{!492, !493, !494, !496, !497, !498}
!492 = !DILocalVariable(name: "view", arg: 1, scope: !488, file: !3, line: 175, type: !185)
!493 = !DILocalVariable(name: "pos", arg: 2, scope: !488, file: !3, line: 175, type: !9)
!494 = !DILocalVariable(name: "y", scope: !495, file: !3, line: 184, type: !81)
!495 = distinct !DILexicalBlock(scope: !488, file: !3, line: 177, column: 5)
!496 = !DILocalVariable(name: "x", scope: !495, file: !3, line: 185, type: !81)
!497 = !DILocalVariable(name: "dx", scope: !495, file: !3, line: 186, type: !81)
!498 = !DILocalVariable(name: "dy", scope: !495, file: !3, line: 186, type: !81)
!499 = !DILocation(line: 0, scope: !488)
!500 = !DILocation(line: 184, column: 23, scope: !495)
!501 = !DILocation(line: 184, column: 32, scope: !495)
!502 = !DILocation(line: 0, scope: !495)
!503 = !DILocation(line: 187, column: 19, scope: !504)
!504 = distinct !DILexicalBlock(scope: !495, file: !3, line: 187, column: 13)
!505 = !DILocation(line: 187, column: 26, scope: !504, atomGroup: 3, atomRank: 2)
!506 = !DILocation(line: 187, column: 26, scope: !504, atomGroup: 3, atomRank: 1)
!507 = !DILocation(line: 184, column: 30, scope: !495, atomGroup: 1, atomRank: 2)
!508 = !DILocation(line: 188, column: 19, scope: !509, atomGroup: 4, atomRank: 2)
!509 = distinct !DILexicalBlock(scope: !510, file: !3, line: 188, column: 17)
!510 = distinct !DILexicalBlock(scope: !504, file: !3, line: 187, column: 36)
!511 = !DILocation(line: 188, column: 19, scope: !509, atomGroup: 4, atomRank: 1)
!512 = !DILocation(line: 192, column: 24, scope: !510)
!513 = !DILocation(line: 192, column: 32, scope: !510, atomGroup: 7, atomRank: 2)
!514 = !DILocation(line: 193, column: 24, scope: !510)
!515 = !DILocation(line: 193, column: 32, scope: !510, atomGroup: 8, atomRank: 2)
!516 = !DILocation(line: 194, column: 36, scope: !517, atomGroup: 9, atomRank: 1)
!517 = distinct !DILexicalBlock(scope: !510, file: !3, line: 194, column: 17)
!518 = !DILocation(line: 195, column: 31, scope: !519, atomGroup: 13, atomRank: 1)
!519 = distinct !DILexicalBlock(scope: !517, file: !3, line: 194, column: 109)
!520 = !DILocation(line: 196, column: 31, scope: !519, atomGroup: 14, atomRank: 1)
!521 = !DILocation(line: 197, column: 17, scope: !519)
!522 = !DILocation(line: 198, column: 13, scope: !519)
!523 = !DILocation(line: 202, column: 32, scope: !488)
!524 = !DILocation(line: 202, column: 52, scope: !488)
!525 = !DILocation(line: 202, column: 5, scope: !488)
!526 = !DILocation(line: 203, column: 31, scope: !488)
!527 = !DILocation(line: 203, column: 5, scope: !488)
!528 = !DILocation(line: 204, column: 30, scope: !488)
!529 = !DILocation(line: 204, column: 5, scope: !488)
!530 = !DILocation(line: 205, column: 29, scope: !488)
!531 = !DILocation(line: 205, column: 5, scope: !488)
!532 = !DILocation(line: 206, column: 22, scope: !488)
!533 = !DILocation(line: 206, column: 5, scope: !488)
!534 = !DILocation(line: 207, column: 19, scope: !488, atomGroup: 15, atomRank: 2)
!535 = !DILocation(line: 207, column: 17, scope: !488, atomGroup: 15, atomRank: 1)
!536 = !DILocation(line: 208, column: 1, scope: !488, atomGroup: 16, atomRank: 1)
!537 = !DISubprogram(name: "Vu0Screen_SetMulMtx", scope: !3, file: !3, line: 32, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!538 = !DISubroutineType(types: !539)
!539 = !{null, !415, !415}
!540 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !3, file: !3, line: 33, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!541 = !DISubprogram(name: "Vu0Clip_SetMulMtx", scope: !3, file: !3, line: 34, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!542 = !DISubprogram(name: "Vu0Clip_StoreMtx", scope: !3, file: !3, line: 35, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!543 = distinct !DISubprogram(name: "View_SetTransform", scope: !3, file: !3, line: 211, type: !544, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !546, keyInstructions: true)
!544 = !DISubroutineType(types: !545)
!545 = !{null, !415, !415, !9, !9}
!546 = !{!547, !548, !549, !550, !551, !552}
!547 = !DILocalVariable(name: "dst0", arg: 1, scope: !543, file: !3, line: 211, type: !415)
!548 = !DILocalVariable(name: "dst1", arg: 2, scope: !543, file: !3, line: 211, type: !415)
!549 = !DILocalVariable(name: "pos", arg: 3, scope: !543, file: !3, line: 211, type: !9)
!550 = !DILocalVariable(name: "rot", arg: 4, scope: !543, file: !3, line: 211, type: !9)
!551 = !DILocalVariable(name: "trans", scope: !543, file: !3, line: 212, type: !10)
!552 = !DILocalVariable(name: "m", scope: !543, file: !3, line: 213, type: !60)
!553 = distinct !DIAssignID()
!554 = !DILocation(line: 0, scope: !543)
!555 = distinct !DIAssignID()
!556 = !DILocation(line: 212, column: 5, scope: !543)
!557 = !DILocation(line: 213, column: 5, scope: !543)
!558 = !DILocation(line: 215, column: 21, scope: !543)
!559 = !DILocation(line: 215, column: 15, scope: !543, atomGroup: 1, atomRank: 2)
!560 = !DILocation(line: 215, column: 13, scope: !543, atomGroup: 1, atomRank: 1)
!561 = distinct !DIAssignID()
!562 = !DILocation(line: 216, column: 21, scope: !543)
!563 = !DILocation(line: 216, column: 15, scope: !543, atomGroup: 2, atomRank: 2)
!564 = !DILocation(line: 216, column: 11, scope: !543)
!565 = !DILocation(line: 216, column: 13, scope: !543, atomGroup: 2, atomRank: 1)
!566 = distinct !DIAssignID()
!567 = !DILocation(line: 217, column: 21, scope: !543)
!568 = !DILocation(line: 217, column: 15, scope: !543, atomGroup: 3, atomRank: 2)
!569 = !DILocation(line: 217, column: 11, scope: !543)
!570 = !DILocation(line: 217, column: 13, scope: !543, atomGroup: 3, atomRank: 1)
!571 = distinct !DIAssignID()
!572 = !DILocation(line: 218, column: 11, scope: !543)
!573 = !DILocation(line: 218, column: 13, scope: !543, atomGroup: 4, atomRank: 1)
!574 = distinct !DIAssignID()
!575 = !DILocation(line: 219, column: 10, scope: !543)
!576 = !DILocation(line: 219, column: 12, scope: !543, atomGroup: 5, atomRank: 1)
!577 = !DILocation(line: 220, column: 5, scope: !543)
!578 = !DILocation(line: 221, column: 5, scope: !543)
!579 = !DILocation(line: 222, column: 5, scope: !543)
!580 = !DILocation(line: 223, column: 5, scope: !543)
!581 = !DILocation(line: 224, column: 1, scope: !543)
!582 = !DILocation(line: 224, column: 1, scope: !543, atomGroup: 6, atomRank: 1)
!583 = !DISubprogram(name: "Vu0View_SetRotTrans", scope: !3, file: !3, line: 38, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!584 = !DISubprogram(name: "Vu0View_StoreMtx", scope: !3, file: !3, line: 39, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!585 = !DISubprogram(name: "Mtx_Copy", scope: !3, file: !3, line: 30, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!586 = distinct !DISubprogram(name: "View_Apply", scope: !3, file: !3, line: 227, type: !587, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !589, keyInstructions: true)
!587 = !DISubroutineType(types: !588)
!588 = !{null, !185, !6}
!589 = !{!590, !591}
!590 = !DILocalVariable(name: "view", arg: 1, scope: !586, file: !3, line: 227, type: !185)
!591 = !DILocalVariable(name: "scissor", arg: 2, scope: !586, file: !3, line: 227, type: !6)
!592 = !DILocation(line: 0, scope: !586)
!593 = !DILocation(line: 228, column: 30, scope: !586)
!594 = !DILocation(line: 228, column: 5, scope: !586)
!595 = !DILocation(line: 229, column: 28, scope: !586)
!596 = !DILocation(line: 229, column: 5, scope: !586)
!597 = !DILocation(line: 230, column: 17, scope: !598, atomGroup: 1, atomRank: 2)
!598 = distinct !DILexicalBlock(scope: !586, file: !3, line: 230, column: 9)
!599 = !DILocation(line: 230, column: 17, scope: !598, atomGroup: 1, atomRank: 1)
!600 = !DILocation(line: 231, column: 9, scope: !601)
!601 = distinct !DILexicalBlock(scope: !598, file: !3, line: 230, column: 23)
!602 = !DILocation(line: 232, column: 5, scope: !601)
!603 = !DILocation(line: 233, column: 19, scope: !586, atomGroup: 2, atomRank: 2)
!604 = !DILocation(line: 233, column: 17, scope: !586, atomGroup: 2, atomRank: 1)
!605 = !DILocation(line: 234, column: 1, scope: !586, atomGroup: 3, atomRank: 1)
!606 = !DISubprogram(name: "Vu0Screen_LoadMtx", scope: !3, file: !3, line: 36, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = !DISubprogram(name: "Vu0Clip_LoadMtx", scope: !3, file: !3, line: 37, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!608 = !DISubprogram(name: "View_ApplyScissor", scope: !25, file: !25, line: 26, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = !DISubroutineType(types: !610)
!610 = !{null, !611}
!611 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!612 = distinct !DISubprogram(name: "View_GetDistXZ", scope: !3, file: !3, line: 237, type: !613, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !615, keyInstructions: true)
!613 = !DISubroutineType(types: !614)
!614 = !{!81, !9}
!615 = !{!616, !617, !618}
!616 = !DILocalVariable(name: "pos", arg: 1, scope: !612, file: !3, line: 237, type: !9)
!617 = !DILocalVariable(name: "a", scope: !612, file: !3, line: 238, type: !10)
!618 = !DILocalVariable(name: "b", scope: !612, file: !3, line: 239, type: !10)
!619 = distinct !DIAssignID()
!620 = !DILocation(line: 0, scope: !612)
!621 = distinct !DIAssignID()
!622 = !DILocation(line: 238, column: 5, scope: !612)
!623 = !DILocation(line: 239, column: 5, scope: !612)
!624 = !DILocation(line: 241, column: 23, scope: !612)
!625 = !DILocation(line: 241, column: 39, scope: !612)
!626 = !DILocation(line: 241, column: 5, scope: !612)
!627 = !DILocation(line: 242, column: 18, scope: !612)
!628 = !DILocation(line: 242, column: 31, scope: !612)
!629 = !DILocation(line: 242, column: 35, scope: !612)
!630 = !DILocation(line: 242, column: 63, scope: !612)
!631 = !DILocation(line: 242, column: 5, scope: !612)
!632 = !DILocation(line: 243, column: 12, scope: !612, atomGroup: 2, atomRank: 2)
!633 = !DILocation(line: 244, column: 1, scope: !612)
!634 = !DILocation(line: 243, column: 5, scope: !612, atomGroup: 2, atomRank: 1)
!635 = !DISubprogram(name: "Vec4_Set", scope: !3, file: !3, line: 21, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{null, !9, !81, !81, !81, !81}
!638 = !DISubprogram(name: "Vec3_DistSq", scope: !3, file: !3, line: 27, type: !639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!639 = !DISubroutineType(types: !640)
!640 = !{!81, !9, !9}
!641 = distinct !DISubprogram(name: "View_InitLayout", scope: !3, file: !3, line: 247, type: !587, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !642, keyInstructions: true)
!642 = !{!643, !644, !645, !646, !647}
!643 = !DILocalVariable(name: "view", arg: 1, scope: !641, file: !3, line: 247, type: !185)
!644 = !DILocalVariable(name: "layout", arg: 2, scope: !641, file: !3, line: 247, type: !6)
!645 = !DILocalVariable(name: "size", scope: !641, file: !3, line: 248, type: !10)
!646 = !DILocalVariable(name: "split", scope: !641, file: !3, line: 249, type: !6)
!647 = !DILocalVariable(name: "left", scope: !641, file: !3, line: 250, type: !6)
!648 = distinct !DIAssignID()
!649 = !DILocation(line: 0, scope: !641)
!650 = !DILocation(line: 248, column: 5, scope: !641)
!651 = !DILocation(line: 252, column: 11, scope: !641)
!652 = !DILocation(line: 252, column: 18, scope: !641, atomGroup: 1, atomRank: 1)
!653 = !DILocation(line: 253, column: 5, scope: !641, atomGroup: 2, atomRank: 1)
!654 = !DILocation(line: 278, column: 16, scope: !655, atomGroup: 18, atomRank: 1)
!655 = distinct !DILexicalBlock(scope: !656, file: !3, line: 277, column: 12)
!656 = distinct !DILexicalBlock(scope: !641, file: !3, line: 269, column: 9)
!657 = distinct !DIAssignID()
!658 = !DILocation(line: 279, column: 14, scope: !655)
!659 = !DILocation(line: 279, column: 16, scope: !655, atomGroup: 19, atomRank: 1)
!660 = distinct !DIAssignID()
!661 = !DILocation(line: 280, column: 14, scope: !655)
!662 = !DILocation(line: 280, column: 16, scope: !655, atomGroup: 20, atomRank: 1)
!663 = distinct !DIAssignID()
!664 = !DILocation(line: 281, column: 14, scope: !655)
!665 = !DILocation(line: 281, column: 16, scope: !655, atomGroup: 21, atomRank: 1)
!666 = distinct !DIAssignID()
!667 = !DILocation(line: 0, scope: !419, inlinedAt: !668)
!668 = distinct !DILocation(line: 283, column: 13, scope: !669)
!669 = distinct !DILexicalBlock(scope: !670, file: !3, line: 282, column: 24)
!670 = distinct !DILexicalBlock(scope: !655, file: !3, line: 282, column: 13)
!671 = !DILocation(line: 148, column: 16, scope: !419, inlinedAt: !668)
!672 = !DILocation(line: 148, column: 13, scope: !419, inlinedAt: !668, atomGroup: 1, atomRank: 2)
!673 = !DILocation(line: 150, column: 22, scope: !419, inlinedAt: !668)
!674 = !DILocation(line: 150, column: 5, scope: !419, inlinedAt: !668)
!675 = !DILocation(line: 151, column: 11, scope: !419, inlinedAt: !668)
!676 = !DILocation(line: 151, column: 22, scope: !419, inlinedAt: !668, atomGroup: 2, atomRank: 1)
!677 = !DILocation(line: 152, column: 11, scope: !419, inlinedAt: !668)
!678 = !DILocation(line: 152, column: 19, scope: !419, inlinedAt: !668, atomGroup: 3, atomRank: 1)
!679 = !DILocation(line: 153, column: 11, scope: !419, inlinedAt: !668)
!680 = !DILocation(line: 153, column: 19, scope: !419, inlinedAt: !668, atomGroup: 4, atomRank: 1)
!681 = !DILocation(line: 154, column: 11, scope: !419, inlinedAt: !668)
!682 = !DILocation(line: 154, column: 16, scope: !419, inlinedAt: !668, atomGroup: 5, atomRank: 1)
!683 = !DILocation(line: 155, column: 11, scope: !419, inlinedAt: !668)
!684 = !DILocation(line: 155, column: 16, scope: !419, inlinedAt: !668, atomGroup: 6, atomRank: 1)
!685 = !DILocation(line: 156, column: 11, scope: !419, inlinedAt: !668)
!686 = !DILocation(line: 156, column: 17, scope: !419, inlinedAt: !668, atomGroup: 7, atomRank: 1)
!687 = !DILocation(line: 157, column: 11, scope: !419, inlinedAt: !668)
!688 = !DILocation(line: 157, column: 16, scope: !419, inlinedAt: !668, atomGroup: 8, atomRank: 1)
!689 = !DILocation(line: 158, column: 11, scope: !419, inlinedAt: !668)
!690 = !DILocation(line: 158, column: 18, scope: !419, inlinedAt: !668, atomGroup: 9, atomRank: 1)
!691 = !DILocation(line: 159, column: 11, scope: !419, inlinedAt: !668)
!692 = !DILocation(line: 159, column: 19, scope: !419, inlinedAt: !668, atomGroup: 10, atomRank: 1)
!693 = !DILocation(line: 160, column: 11, scope: !419, inlinedAt: !668)
!694 = !DILocation(line: 160, column: 19, scope: !419, inlinedAt: !668, atomGroup: 11, atomRank: 1)
!695 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !668, atomGroup: 15, atomRank: 2)
!696 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !668, atomGroup: 15, atomRank: 1)
!697 = !DILocation(line: 0, scope: !436, inlinedAt: !668)
!698 = !DILocation(line: 168, column: 23, scope: !436, inlinedAt: !668, atomGroup: 18, atomRank: 1)
!699 = !DILocation(line: 169, column: 27, scope: !436, inlinedAt: !668, atomGroup: 19, atomRank: 2)
!700 = !DILocation(line: 169, column: 23, scope: !436, inlinedAt: !668, atomGroup: 19, atomRank: 1)
!701 = !DILocation(line: 170, column: 5, scope: !436, inlinedAt: !668)
!702 = !DILocation(line: 278, column: 16, scope: !655, atomGroup: 59, atomRank: 1)
!703 = !DILocation(line: 279, column: 16, scope: !655, atomGroup: 60, atomRank: 1)
!704 = !DILocation(line: 280, column: 16, scope: !655, atomGroup: 61, atomRank: 1)
!705 = !DILocation(line: 281, column: 16, scope: !655, atomGroup: 62, atomRank: 1)
!706 = !DILocation(line: 0, scope: !419, inlinedAt: !707)
!707 = distinct !DILocation(line: 290, column: 13, scope: !708)
!708 = distinct !DILexicalBlock(scope: !670, file: !3, line: 289, column: 16)
!709 = !DILocation(line: 148, column: 16, scope: !419, inlinedAt: !707)
!710 = !DILocation(line: 148, column: 13, scope: !419, inlinedAt: !707, atomGroup: 1, atomRank: 2)
!711 = !DILocation(line: 150, column: 22, scope: !419, inlinedAt: !707)
!712 = !DILocation(line: 150, column: 5, scope: !419, inlinedAt: !707)
!713 = !DILocation(line: 151, column: 11, scope: !419, inlinedAt: !707)
!714 = !DILocation(line: 151, column: 22, scope: !419, inlinedAt: !707, atomGroup: 2, atomRank: 1)
!715 = !DILocation(line: 152, column: 11, scope: !419, inlinedAt: !707)
!716 = !DILocation(line: 152, column: 19, scope: !419, inlinedAt: !707, atomGroup: 3, atomRank: 1)
!717 = !DILocation(line: 153, column: 11, scope: !419, inlinedAt: !707)
!718 = !DILocation(line: 153, column: 19, scope: !419, inlinedAt: !707, atomGroup: 4, atomRank: 1)
!719 = !DILocation(line: 154, column: 11, scope: !419, inlinedAt: !707)
!720 = !DILocation(line: 154, column: 16, scope: !419, inlinedAt: !707, atomGroup: 5, atomRank: 1)
!721 = !DILocation(line: 155, column: 11, scope: !419, inlinedAt: !707)
!722 = !DILocation(line: 155, column: 16, scope: !419, inlinedAt: !707, atomGroup: 6, atomRank: 1)
!723 = !DILocation(line: 156, column: 11, scope: !419, inlinedAt: !707)
!724 = !DILocation(line: 156, column: 17, scope: !419, inlinedAt: !707, atomGroup: 7, atomRank: 1)
!725 = !DILocation(line: 157, column: 11, scope: !419, inlinedAt: !707)
!726 = !DILocation(line: 157, column: 16, scope: !419, inlinedAt: !707, atomGroup: 8, atomRank: 1)
!727 = !DILocation(line: 158, column: 11, scope: !419, inlinedAt: !707)
!728 = !DILocation(line: 158, column: 18, scope: !419, inlinedAt: !707, atomGroup: 9, atomRank: 1)
!729 = !DILocation(line: 159, column: 11, scope: !419, inlinedAt: !707)
!730 = !DILocation(line: 159, column: 19, scope: !419, inlinedAt: !707, atomGroup: 10, atomRank: 1)
!731 = !DILocation(line: 160, column: 11, scope: !419, inlinedAt: !707)
!732 = !DILocation(line: 160, column: 19, scope: !419, inlinedAt: !707, atomGroup: 11, atomRank: 1)
!733 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !707, atomGroup: 15, atomRank: 2)
!734 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !707, atomGroup: 15, atomRank: 1)
!735 = !DILocation(line: 0, scope: !436, inlinedAt: !707)
!736 = !DILocation(line: 168, column: 23, scope: !436, inlinedAt: !707, atomGroup: 18, atomRank: 1)
!737 = !DILocation(line: 169, column: 27, scope: !436, inlinedAt: !707, atomGroup: 19, atomRank: 2)
!738 = !DILocation(line: 169, column: 23, scope: !436, inlinedAt: !707, atomGroup: 19, atomRank: 1)
!739 = !DILocation(line: 170, column: 5, scope: !436, inlinedAt: !707)
!740 = !DILocation(line: 270, column: 9, scope: !741)
!741 = distinct !DILexicalBlock(scope: !656, file: !3, line: 269, column: 21)
!742 = !DILocation(line: 271, column: 77, scope: !741)
!743 = !DILocation(line: 0, scope: !419, inlinedAt: !744)
!744 = distinct !DILocation(line: 271, column: 9, scope: !741)
!745 = !DILocation(line: 148, column: 16, scope: !419, inlinedAt: !744)
!746 = !DILocation(line: 148, column: 13, scope: !419, inlinedAt: !744, atomGroup: 1, atomRank: 2)
!747 = !DILocation(line: 150, column: 22, scope: !419, inlinedAt: !744)
!748 = !DILocation(line: 150, column: 5, scope: !419, inlinedAt: !744)
!749 = !DILocation(line: 151, column: 11, scope: !419, inlinedAt: !744)
!750 = !DILocation(line: 151, column: 22, scope: !419, inlinedAt: !744, atomGroup: 2, atomRank: 1)
!751 = !DILocation(line: 152, column: 11, scope: !419, inlinedAt: !744)
!752 = !DILocation(line: 152, column: 19, scope: !419, inlinedAt: !744, atomGroup: 3, atomRank: 1)
!753 = !DILocation(line: 153, column: 11, scope: !419, inlinedAt: !744)
!754 = !DILocation(line: 153, column: 19, scope: !419, inlinedAt: !744, atomGroup: 4, atomRank: 1)
!755 = !DILocation(line: 154, column: 11, scope: !419, inlinedAt: !744)
!756 = !DILocation(line: 154, column: 16, scope: !419, inlinedAt: !744, atomGroup: 5, atomRank: 1)
!757 = !DILocation(line: 155, column: 11, scope: !419, inlinedAt: !744)
!758 = !DILocation(line: 155, column: 16, scope: !419, inlinedAt: !744, atomGroup: 6, atomRank: 1)
!759 = !DILocation(line: 156, column: 11, scope: !419, inlinedAt: !744)
!760 = !DILocation(line: 156, column: 17, scope: !419, inlinedAt: !744, atomGroup: 7, atomRank: 1)
!761 = !DILocation(line: 157, column: 11, scope: !419, inlinedAt: !744)
!762 = !DILocation(line: 157, column: 16, scope: !419, inlinedAt: !744, atomGroup: 8, atomRank: 1)
!763 = !DILocation(line: 158, column: 11, scope: !419, inlinedAt: !744)
!764 = !DILocation(line: 158, column: 18, scope: !419, inlinedAt: !744, atomGroup: 9, atomRank: 1)
!765 = !DILocation(line: 159, column: 11, scope: !419, inlinedAt: !744)
!766 = !DILocation(line: 159, column: 19, scope: !419, inlinedAt: !744, atomGroup: 10, atomRank: 1)
!767 = !DILocation(line: 160, column: 11, scope: !419, inlinedAt: !744)
!768 = !DILocation(line: 160, column: 19, scope: !419, inlinedAt: !744, atomGroup: 11, atomRank: 1)
!769 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !744, atomGroup: 15, atomRank: 2)
!770 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !744, atomGroup: 15, atomRank: 1)
!771 = !DILocation(line: 0, scope: !436, inlinedAt: !744)
!772 = !DILocation(line: 168, column: 23, scope: !436, inlinedAt: !744, atomGroup: 18, atomRank: 1)
!773 = !DILocation(line: 169, column: 27, scope: !436, inlinedAt: !744, atomGroup: 19, atomRank: 2)
!774 = !DILocation(line: 169, column: 23, scope: !436, inlinedAt: !744, atomGroup: 19, atomRank: 1)
!775 = !DILocation(line: 170, column: 5, scope: !436, inlinedAt: !744)
!776 = !DILocation(line: 171, column: 5, scope: !419, inlinedAt: !777)
!777 = !DILocation(line: 0, scope: !656)
!778 = !DILocation(line: 298, column: 1, scope: !641)
!779 = !DILocation(line: 298, column: 1, scope: !641, atomGroup: 31, atomRank: 1)
!780 = distinct !DISubprogram(name: "BtlCam_SetViewLayout", scope: !3, file: !3, line: 301, type: !781, scopeLine: 301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !784, keyInstructions: true)
!781 = !DISubroutineType(types: !782)
!782 = !{null, !783, !6}
!783 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!784 = !{!785, !786}
!785 = !DILocalVariable(name: "view", arg: 1, scope: !780, file: !3, line: 301, type: !783)
!786 = !DILocalVariable(name: "layout", arg: 2, scope: !780, file: !3, line: 301, type: !6)
!787 = !DILocation(line: 0, scope: !780)
!788 = !DILocation(line: 302, column: 16, scope: !789, atomGroup: 1, atomRank: 2)
!789 = distinct !DILexicalBlock(scope: !780, file: !3, line: 302, column: 9)
!790 = !DILocation(line: 302, column: 16, scope: !789, atomGroup: 1, atomRank: 1)
!791 = !DILocation(line: 303, column: 20, scope: !792, atomGroup: 2, atomRank: 1)
!792 = distinct !DILexicalBlock(scope: !793, file: !3, line: 303, column: 13)
!793 = distinct !DILexicalBlock(scope: !789, file: !3, line: 302, column: 22)
!794 = !DILocation(line: 0, scope: !789)
!795 = !DILocation(line: 313, column: 29, scope: !780)
!796 = !DILocation(line: 313, column: 18, scope: !780)
!797 = !DILocation(line: 313, column: 18, scope: !780, atomGroup: 8, atomRank: 1)
!798 = !DILocation(line: 314, column: 1, scope: !780)
!799 = !DILocation(line: 314, column: 1, scope: !780, atomGroup: 9, atomRank: 1)
!800 = distinct !DISubprogram(name: "BtlCam_InitViews", scope: !3, file: !3, line: 317, type: !801, scopeLine: 317, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !803, keyInstructions: true)
!801 = !DISubroutineType(types: !802)
!802 = !{null}
!803 = !{!804}
!804 = !DILocalVariable(name: "i", scope: !800, file: !3, line: 318, type: !6)
!805 = !DILocation(line: 320, column: 22, scope: !800)
!806 = !DILocation(line: 320, column: 21, scope: !800)
!807 = !DILocation(line: 320, column: 5, scope: !800)
!808 = !DILocation(line: 321, column: 22, scope: !800)
!809 = !DILocation(line: 321, column: 21, scope: !800)
!810 = !DILocation(line: 321, column: 5, scope: !800)
!811 = !DILocation(line: 322, column: 22, scope: !800)
!812 = !DILocation(line: 322, column: 21, scope: !800)
!813 = !DILocation(line: 322, column: 5, scope: !800)
!814 = !DILocation(line: 323, column: 9, scope: !815)
!815 = distinct !DILexicalBlock(scope: !800, file: !3, line: 323, column: 9)
!816 = !DILocation(line: 323, column: 9, scope: !815, atomGroup: 1, atomRank: 2)
!817 = !DILocation(line: 0, scope: !800)
!818 = !DILocation(line: 0, scope: !815)
!819 = !DILocation(line: 0, scope: !780, inlinedAt: !820)
!820 = distinct !DILocation(line: 331, column: 13, scope: !821)
!821 = distinct !DILexicalBlock(scope: !822, file: !3, line: 329, column: 33)
!822 = distinct !DILexicalBlock(scope: !823, file: !3, line: 329, column: 9)
!823 = distinct !DILexicalBlock(scope: !815, file: !3, line: 328, column: 12)
!824 = !DILocation(line: 0, scope: !780, inlinedAt: !825)
!825 = distinct !DILocation(line: 326, column: 13, scope: !826)
!826 = distinct !DILexicalBlock(scope: !827, file: !3, line: 324, column: 33)
!827 = distinct !DILexicalBlock(scope: !828, file: !3, line: 324, column: 9)
!828 = distinct !DILexicalBlock(scope: !815, file: !3, line: 323, column: 33)
!829 = !DILocation(line: 0, scope: !789, inlinedAt: !818)
!830 = !DILocation(line: 323, column: 9, scope: !815, atomGroup: 1, atomRank: 1)
!831 = !DILocation(line: 0, scope: !789, inlinedAt: !825)
!832 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !825)
!833 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !825, atomGroup: 8, atomRank: 1)
!834 = !DILocation(line: 325, column: 13, scope: !826)
!835 = !DILocation(line: 325, column: 31, scope: !826)
!836 = !DILocation(line: 325, column: 37, scope: !826, atomGroup: 67, atomRank: 1)
!837 = !DILocation(line: 326, column: 35, scope: !826)
!838 = !DILocation(line: 326, column: 34, scope: !826)
!839 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !825, atomGroup: 68, atomRank: 1)
!840 = !DILocation(line: 334, column: 1, scope: !800, atomGroup: 14, atomRank: 1)
!841 = !DILocation(line: 0, scope: !789, inlinedAt: !820)
!842 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !820, atomGroup: 8, atomRank: 1)
!843 = !DILocation(line: 330, column: 13, scope: !821)
!844 = !DILocation(line: 330, column: 31, scope: !821)
!845 = !DILocation(line: 330, column: 37, scope: !821, atomGroup: 72, atomRank: 1)
!846 = !DILocation(line: 331, column: 35, scope: !821)
!847 = !DILocation(line: 331, column: 34, scope: !821)
!848 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !820, atomGroup: 73, atomRank: 1)
!849 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !850, file: !850, line: 269, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!850 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!851 = !DISubroutineType(types: !852)
!852 = !{!6}
!853 = distinct !DISubprogram(name: "BtlCam_BuildView", scope: !3, file: !3, line: 337, type: !781, scopeLine: 337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !854, keyInstructions: true)
!854 = !{!855, !856}
!855 = !DILocalVariable(name: "view", arg: 1, scope: !853, file: !3, line: 337, type: !783)
!856 = !DILocalVariable(name: "apply", arg: 2, scope: !853, file: !3, line: 337, type: !6)
!857 = distinct !DIAssignID()
!858 = !DILocation(line: 0, scope: !543, inlinedAt: !859)
!859 = distinct !DILocation(line: 338, column: 5, scope: !853)
!860 = distinct !DIAssignID()
!861 = !DILocation(line: 0, scope: !853)
!862 = !DILocation(line: 338, column: 59, scope: !853)
!863 = !DILocation(line: 338, column: 79, scope: !853)
!864 = !DILocation(line: 338, column: 91, scope: !853)
!865 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !859)
!866 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !859)
!867 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !859)
!868 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !859, atomGroup: 1, atomRank: 2)
!869 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !859, atomGroup: 1, atomRank: 1)
!870 = distinct !DIAssignID()
!871 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !859)
!872 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !859, atomGroup: 2, atomRank: 2)
!873 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !859)
!874 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !859, atomGroup: 2, atomRank: 1)
!875 = distinct !DIAssignID()
!876 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !859)
!877 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !859, atomGroup: 3, atomRank: 2)
!878 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !859)
!879 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !859, atomGroup: 3, atomRank: 1)
!880 = distinct !DIAssignID()
!881 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !859)
!882 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !859, atomGroup: 4, atomRank: 1)
!883 = distinct !DIAssignID()
!884 = !DILocation(line: 219, column: 10, scope: !543, inlinedAt: !859)
!885 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !859, atomGroup: 5, atomRank: 1)
!886 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !859)
!887 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !859)
!888 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !859)
!889 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !859)
!890 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !859)
!891 = !DILocation(line: 339, column: 5, scope: !853)
!892 = !DILocation(line: 340, column: 15, scope: !893, atomGroup: 1, atomRank: 2)
!893 = distinct !DILexicalBlock(scope: !853, file: !3, line: 340, column: 9)
!894 = !DILocation(line: 340, column: 15, scope: !893, atomGroup: 1, atomRank: 1)
!895 = !DILocation(line: 0, scope: !586, inlinedAt: !896)
!896 = distinct !DILocation(line: 341, column: 9, scope: !897)
!897 = distinct !DILexicalBlock(scope: !893, file: !3, line: 340, column: 21)
!898 = !DILocation(line: 228, column: 30, scope: !586, inlinedAt: !896)
!899 = !DILocation(line: 228, column: 5, scope: !586, inlinedAt: !896)
!900 = !DILocation(line: 229, column: 28, scope: !586, inlinedAt: !896)
!901 = !DILocation(line: 229, column: 5, scope: !586, inlinedAt: !896)
!902 = !DILocation(line: 231, column: 9, scope: !601, inlinedAt: !896)
!903 = !DILocation(line: 233, column: 19, scope: !586, inlinedAt: !896, atomGroup: 2, atomRank: 2)
!904 = !DILocation(line: 233, column: 17, scope: !586, inlinedAt: !896, atomGroup: 2, atomRank: 1)
!905 = !DILocation(line: 342, column: 5, scope: !897)
!906 = !DILocation(line: 343, column: 1, scope: !853, atomGroup: 2, atomRank: 1)
!907 = distinct !DISubprogram(name: "BtlCam_Reset", scope: !3, file: !3, line: 346, type: !801, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, keyInstructions: true)
!908 = !DILocation(line: 347, column: 12, scope: !907)
!909 = !DILocation(line: 347, column: 5, scope: !907)
!910 = !DILocation(line: 348, column: 5, scope: !907)
!911 = !DILocation(line: 349, column: 21, scope: !907)
!912 = !DILocation(line: 349, column: 30, scope: !907)
!913 = !DILocation(line: 349, column: 14, scope: !907)
!914 = !DILocation(line: 349, column: 18, scope: !907, atomGroup: 1, atomRank: 1)
!915 = !DILocation(line: 350, column: 5, scope: !907)
!916 = !DILocation(line: 351, column: 1, scope: !907, atomGroup: 2, atomRank: 1)
!917 = !DISubprogram(name: "memset", scope: !3, file: !3, line: 17, type: !918, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!918 = !DISubroutineType(types: !919)
!919 = !{!920, !920, !6, !38}
!920 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!921 = !DISubprogram(name: "DemoCam_Reset", scope: !922, file: !922, line: 97, type: !801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!922 = !DIFile(filename: "include/battle/btl_demo_cam.h", directory: "/src")
!923 = distinct !DISubprogram(name: "BtlCam_Init", scope: !3, file: !3, line: 354, type: !801, scopeLine: 354, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, keyInstructions: true)
!924 = !DILocation(line: 355, column: 15, scope: !923, atomGroup: 1, atomRank: 3)
!925 = !DILocation(line: 355, column: 15, scope: !923, atomGroup: 1, atomRank: 2)
!926 = !DILocation(line: 355, column: 13, scope: !923, atomGroup: 1, atomRank: 1)
!927 = !DILocation(line: 356, column: 5, scope: !923)
!928 = !DILocation(line: 347, column: 12, scope: !907, inlinedAt: !929)
!929 = distinct !DILocation(line: 357, column: 5, scope: !923)
!930 = !DILocation(line: 347, column: 5, scope: !907, inlinedAt: !929)
!931 = !DILocation(line: 348, column: 5, scope: !907, inlinedAt: !929)
!932 = !DILocation(line: 349, column: 21, scope: !907, inlinedAt: !929)
!933 = !DILocation(line: 349, column: 30, scope: !907, inlinedAt: !929)
!934 = !DILocation(line: 349, column: 14, scope: !907, inlinedAt: !929)
!935 = !DILocation(line: 349, column: 18, scope: !907, inlinedAt: !929, atomGroup: 1, atomRank: 1)
!936 = !DILocation(line: 350, column: 5, scope: !907, inlinedAt: !929)
!937 = !DILocation(line: 358, column: 1, scope: !923, atomGroup: 2, atomRank: 1)
!938 = !DISubprogram(name: "Heap_Alloc", scope: !939, file: !939, line: 23, type: !940, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!939 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!940 = !DISubroutineType(types: !941)
!941 = !{!920, !6, !38, !6, !6}
!942 = !DISubprogram(name: "DemoCam_Init", scope: !922, file: !922, line: 98, type: !801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!943 = distinct !DISubprogram(name: "BtlCam_Term", scope: !3, file: !3, line: 361, type: !801, scopeLine: 361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, keyInstructions: true)
!944 = !DILocation(line: 362, column: 15, scope: !943)
!945 = !DILocation(line: 362, column: 5, scope: !943)
!946 = !DILocation(line: 363, column: 13, scope: !943, atomGroup: 1, atomRank: 1)
!947 = !DILocation(line: 364, column: 5, scope: !943)
!948 = !DILocation(line: 365, column: 1, scope: !943, atomGroup: 2, atomRank: 1)
!949 = !DISubprogram(name: "Heap_Free", scope: !939, file: !939, line: 24, type: !950, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!950 = !DISubroutineType(types: !951)
!951 = !{null, !920}
!952 = !DISubprogram(name: "DemoCam_Term", scope: !922, file: !922, line: 99, type: !801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!953 = distinct !DISubprogram(name: "Port_QuadPassViews", scope: !3, file: !3, line: 410, type: !954, scopeLine: 410, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !956, keyInstructions: true)
!954 = !DISubroutineType(types: !955)
!955 = !{!6, !6}
!956 = !{!957}
!957 = !DILocalVariable(name: "pass", arg: 1, scope: !953, file: !3, line: 410, type: !6)
!958 = !DILocation(line: 0, scope: !953)
!959 = !DILocation(line: 412, column: 17, scope: !953, atomGroup: 2, atomRank: 2)
!960 = !DILocation(line: 412, column: 22, scope: !953, atomGroup: 2, atomRank: 1)
!961 = !DILocation(line: 412, column: 25, scope: !953)
!962 = !DILocation(line: 412, column: 22, scope: !953)
!963 = !DILocation(line: 412, column: 12, scope: !953, atomGroup: 1, atomRank: 2)
!964 = !DILocation(line: 412, column: 5, scope: !953, atomGroup: 1, atomRank: 1)
!965 = !DISubprogram(name: "Port_QuadThree", scope: !3, file: !3, line: 411, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!966 = distinct !DIAssignID()
!967 = distinct !DIAssignID()
!968 = !DILocation(line: 0, scope: !543, inlinedAt: !969)
!969 = distinct !DILocation(line: 338, column: 5, scope: !853, inlinedAt: !970)
!970 = distinct !DILocation(line: 428, column: 5, scope: !2)
!971 = distinct !DIAssignID()
!972 = !DILocation(line: 0, scope: !2)
!973 = !DILocation(line: 423, column: 33, scope: !2, atomGroup: 1, atomRank: 2)
!974 = !DILocation(line: 426, column: 49, scope: !2)
!975 = !DILocalVariable(name: "q", arg: 1, scope: !976, file: !3, line: 404, type: !6)
!976 = distinct !DISubprogram(name: "Port_QuadSlot", scope: !3, file: !3, line: 404, type: !954, scopeLine: 404, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !977, keyInstructions: true)
!977 = !{!975}
!978 = !DILocation(line: 0, scope: !976, inlinedAt: !979)
!979 = distinct !DILocation(line: 426, column: 33, scope: !2)
!980 = !DILocation(line: 406, column: 14, scope: !976, inlinedAt: !979, atomGroup: 2, atomRank: 2)
!981 = !DILocation(line: 406, column: 19, scope: !976, inlinedAt: !979, atomGroup: 2, atomRank: 1)
!982 = !DILocation(line: 406, column: 22, scope: !976, inlinedAt: !979)
!983 = !DILocation(line: 406, column: 22, scope: !976, inlinedAt: !979, atomGroup: 3, atomRank: 2)
!984 = !DILocation(line: 406, column: 12, scope: !976, inlinedAt: !979, atomGroup: 3, atomRank: 1)
!985 = !DILocation(line: 406, column: 12, scope: !976, inlinedAt: !979)
!986 = !DILocation(line: 406, column: 12, scope: !976, inlinedAt: !979, atomGroup: 1, atomRank: 2)
!987 = !DILocation(line: 426, column: 17, scope: !2)
!988 = !DILocation(line: 426, column: 16, scope: !2, atomGroup: 2, atomRank: 1)
!989 = !DILocation(line: 0, scope: !171)
!990 = !DILocation(line: 427, column: 129, scope: !171)
!991 = !DILocation(line: 427, column: 114, scope: !171)
!992 = !DILocation(line: 427, column: 96, scope: !171, atomGroup: 5, atomRank: 2)
!993 = !DILocation(line: 427, column: 160, scope: !171)
!994 = !DILocation(line: 0, scope: !853, inlinedAt: !970)
!995 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !969)
!996 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !969)
!997 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !969)
!998 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !969, atomGroup: 1, atomRank: 2)
!999 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !969, atomGroup: 1, atomRank: 1)
!1000 = distinct !DIAssignID()
!1001 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !969)
!1002 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !969, atomGroup: 2, atomRank: 2)
!1003 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !969)
!1004 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !969, atomGroup: 2, atomRank: 1)
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !969)
!1007 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !969, atomGroup: 3, atomRank: 2)
!1008 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !969)
!1009 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !969, atomGroup: 3, atomRank: 1)
!1010 = distinct !DIAssignID()
!1011 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !969)
!1012 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !969, atomGroup: 4, atomRank: 1)
!1013 = distinct !DIAssignID()
!1014 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !969, atomGroup: 5, atomRank: 1)
!1015 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !969)
!1016 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !969)
!1017 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !969)
!1018 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !969)
!1019 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !969)
!1020 = !DILocation(line: 339, column: 5, scope: !853, inlinedAt: !970)
!1021 = !DILocation(line: 429, column: 17, scope: !2, atomGroup: 6, atomRank: 1)
!1022 = !DILocalVariable(name: "scr", scope: !1023, file: !3, line: 724, type: !1030, align: 128)
!1023 = distinct !DISubprogram(name: "Port_ProjectPoint", scope: !3, file: !3, line: 723, type: !1024, scopeLine: 723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !1026, keyInstructions: true)
!1024 = !DISubroutineType(types: !1025)
!1025 = !{!6, !9, !19, !19}
!1026 = !{!1027, !1028, !1029, !1022}
!1027 = !DILocalVariable(name: "pos", arg: 1, scope: !1023, file: !3, line: 723, type: !9)
!1028 = !DILocalVariable(name: "x", arg: 2, scope: !1023, file: !3, line: 723, type: !19)
!1029 = !DILocalVariable(name: "y", arg: 3, scope: !1023, file: !3, line: 723, type: !19)
!1030 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 128, elements: !148)
!1031 = !DILocation(line: 0, scope: !1023, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 430, column: 9, scope: !2)
!1033 = !DILocation(line: 724, column: 5, scope: !1023, inlinedAt: !1032)
!1034 = !DILocation(line: 726, column: 21, scope: !1035, inlinedAt: !1032, atomGroup: 1, atomRank: 2)
!1035 = distinct !DILexicalBlock(scope: !1023, file: !3, line: 726, column: 9)
!1036 = !DILocation(line: 726, column: 21, scope: !1035, inlinedAt: !1032, atomGroup: 1, atomRank: 1)
!1037 = !DILocation(line: 729, column: 5, scope: !1023, inlinedAt: !1032)
!1038 = !DILocation(line: 730, column: 10, scope: !1023, inlinedAt: !1032, atomGroup: 3, atomRank: 2)
!1039 = !DILocation(line: 730, column: 8, scope: !1023, inlinedAt: !1032, atomGroup: 3, atomRank: 1)
!1040 = !DILocation(line: 731, column: 10, scope: !1023, inlinedAt: !1032)
!1041 = !DILocation(line: 731, column: 10, scope: !1023, inlinedAt: !1032, atomGroup: 4, atomRank: 2)
!1042 = !DILocation(line: 731, column: 8, scope: !1023, inlinedAt: !1032, atomGroup: 4, atomRank: 1)
!1043 = !DILocation(line: 732, column: 12, scope: !1023, inlinedAt: !1032)
!1044 = !DILocation(line: 732, column: 19, scope: !1023, inlinedAt: !1032, atomGroup: 5, atomRank: 3)
!1045 = !DILocation(line: 732, column: 19, scope: !1023, inlinedAt: !1032, atomGroup: 5, atomRank: 2)
!1046 = !DILocation(line: 732, column: 5, scope: !1023, inlinedAt: !1032, atomGroup: 5, atomRank: 1)
!1047 = !DILocation(line: 733, column: 1, scope: !1023, inlinedAt: !1032)
!1048 = !DILocation(line: 431, column: 17, scope: !2, atomGroup: 8, atomRank: 1)
!1049 = !DILocation(line: 432, column: 5, scope: !2, atomGroup: 10, atomRank: 1)
!1050 = distinct !DISubprogram(name: "Port_QuadLayout", scope: !3, file: !3, line: 377, type: !1051, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !1053, keyInstructions: true)
!1051 = !DISubroutineType(types: !1052)
!1052 = !{!185, !6}
!1053 = !{!1054, !1055, !1056, !1059, !1060}
!1054 = !DILocalVariable(name: "q", arg: 1, scope: !1050, file: !3, line: 377, type: !6)
!1055 = !DILocalVariable(name: "aspect", scope: !1050, file: !3, line: 378, type: !6)
!1056 = !DILocalVariable(name: "n", scope: !1057, file: !3, line: 381, type: !6)
!1057 = distinct !DILexicalBlock(scope: !1058, file: !3, line: 380, column: 36)
!1058 = distinct !DILexicalBlock(scope: !1050, file: !3, line: 380, column: 9)
!1059 = !DILocalVariable(name: "size", scope: !1057, file: !3, line: 382, type: !10)
!1060 = !DILocalVariable(name: "v", scope: !1061, file: !3, line: 386, type: !168)
!1061 = distinct !DILexicalBlock(scope: !1062, file: !3, line: 385, column: 33)
!1062 = distinct !DILexicalBlock(scope: !1057, file: !3, line: 385, column: 9)
!1063 = distinct !DIAssignID()
!1064 = !DILocation(line: 0, scope: !1057)
!1065 = !DILocation(line: 0, scope: !1050)
!1066 = !DILocation(line: 378, column: 24, scope: !1050)
!1067 = !DILocation(line: 378, column: 42, scope: !1050, atomGroup: 1, atomRank: 3)
!1068 = !DILocation(line: 378, column: 18, scope: !1050, atomGroup: 1, atomRank: 2)
!1069 = !DILocation(line: 380, column: 9, scope: !1058)
!1070 = !DILocation(line: 380, column: 25, scope: !1058, atomGroup: 2, atomRank: 2)
!1071 = !DILocation(line: 380, column: 25, scope: !1058, atomGroup: 2, atomRank: 1)
!1072 = !DILocation(line: 382, column: 9, scope: !1057)
!1073 = !DILocation(line: 384, column: 25, scope: !1057, atomGroup: 3, atomRank: 1)
!1074 = !DILocation(line: 385, column: 9, scope: !1057, atomGroup: 78, atomRank: 1)
!1075 = !DILocation(line: 386, column: 40, scope: !1061, atomGroup: 7, atomRank: 3)
!1076 = !DILocation(line: 386, column: 39, scope: !1061, atomGroup: 7, atomRank: 2)
!1077 = !DILocation(line: 0, scope: !1061)
!1078 = !DILocation(line: 387, column: 13, scope: !1061)
!1079 = !DILocation(line: 388, column: 16, scope: !1061)
!1080 = !DILocation(line: 388, column: 23, scope: !1061, atomGroup: 8, atomRank: 1)
!1081 = !DILocation(line: 391, column: 13, scope: !1061)
!1082 = !DILocation(line: 392, column: 75, scope: !1061)
!1083 = !DILocation(line: 392, column: 83, scope: !1061, atomGroup: 9, atomRank: 1)
!1084 = !DILocation(line: 393, column: 34, scope: !1061)
!1085 = !DILocation(line: 393, column: 32, scope: !1061)
!1086 = !DILocation(line: 0, scope: !419, inlinedAt: !1087)
!1087 = distinct !DILocation(line: 392, column: 13, scope: !1061)
!1088 = !DILocation(line: 148, column: 16, scope: !419, inlinedAt: !1087)
!1089 = !DILocation(line: 148, column: 13, scope: !419, inlinedAt: !1087, atomGroup: 1, atomRank: 2)
!1090 = !DILocation(line: 150, column: 22, scope: !419, inlinedAt: !1087)
!1091 = !DILocation(line: 150, column: 5, scope: !419, inlinedAt: !1087)
!1092 = !DILocation(line: 151, column: 11, scope: !419, inlinedAt: !1087)
!1093 = !DILocation(line: 151, column: 22, scope: !419, inlinedAt: !1087, atomGroup: 2, atomRank: 1)
!1094 = !DILocation(line: 152, column: 11, scope: !419, inlinedAt: !1087)
!1095 = !DILocation(line: 152, column: 19, scope: !419, inlinedAt: !1087, atomGroup: 3, atomRank: 1)
!1096 = !DILocation(line: 153, column: 11, scope: !419, inlinedAt: !1087)
!1097 = !DILocation(line: 153, column: 19, scope: !419, inlinedAt: !1087, atomGroup: 4, atomRank: 1)
!1098 = !DILocation(line: 154, column: 11, scope: !419, inlinedAt: !1087)
!1099 = !DILocation(line: 154, column: 16, scope: !419, inlinedAt: !1087, atomGroup: 5, atomRank: 1)
!1100 = !DILocation(line: 155, column: 11, scope: !419, inlinedAt: !1087)
!1101 = !DILocation(line: 155, column: 16, scope: !419, inlinedAt: !1087, atomGroup: 6, atomRank: 1)
!1102 = !DILocation(line: 156, column: 11, scope: !419, inlinedAt: !1087)
!1103 = !DILocation(line: 156, column: 17, scope: !419, inlinedAt: !1087, atomGroup: 7, atomRank: 1)
!1104 = !DILocation(line: 157, column: 11, scope: !419, inlinedAt: !1087)
!1105 = !DILocation(line: 157, column: 16, scope: !419, inlinedAt: !1087, atomGroup: 8, atomRank: 1)
!1106 = !DILocation(line: 158, column: 11, scope: !419, inlinedAt: !1087)
!1107 = !DILocation(line: 158, column: 18, scope: !419, inlinedAt: !1087, atomGroup: 9, atomRank: 1)
!1108 = !DILocation(line: 159, column: 11, scope: !419, inlinedAt: !1087)
!1109 = !DILocation(line: 159, column: 19, scope: !419, inlinedAt: !1087, atomGroup: 10, atomRank: 1)
!1110 = !DILocation(line: 160, column: 11, scope: !419, inlinedAt: !1087)
!1111 = !DILocation(line: 160, column: 19, scope: !419, inlinedAt: !1087, atomGroup: 11, atomRank: 1)
!1112 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !1087, atomGroup: 15, atomRank: 2)
!1113 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !1087, atomGroup: 15, atomRank: 1)
!1114 = !DILocation(line: 0, scope: !436, inlinedAt: !1087)
!1115 = !DILocation(line: 168, column: 23, scope: !436, inlinedAt: !1087, atomGroup: 18, atomRank: 1)
!1116 = !DILocation(line: 169, column: 27, scope: !436, inlinedAt: !1087, atomGroup: 19, atomRank: 2)
!1117 = !DILocation(line: 169, column: 23, scope: !436, inlinedAt: !1087, atomGroup: 19, atomRank: 1)
!1118 = !DILocation(line: 170, column: 5, scope: !436, inlinedAt: !1087)
!1119 = !DILocation(line: 171, column: 5, scope: !419, inlinedAt: !1087)
!1120 = !DILocation(line: 394, column: 35, scope: !1061, atomGroup: 11, atomRank: 1)
!1121 = !DILocation(line: 394, column: 28, scope: !1061, atomGroup: 10, atomRank: 2)
!1122 = !DILocation(line: 394, column: 16, scope: !1061)
!1123 = !DILocation(line: 394, column: 26, scope: !1061, atomGroup: 10, atomRank: 1)
!1124 = !DILocation(line: 395, column: 28, scope: !1061, atomGroup: 12, atomRank: 2)
!1125 = !DILocation(line: 395, column: 16, scope: !1061)
!1126 = !DILocation(line: 395, column: 26, scope: !1061, atomGroup: 12, atomRank: 1)
!1127 = !DILocation(line: 396, column: 28, scope: !1061, atomGroup: 14, atomRank: 2)
!1128 = !DILocation(line: 396, column: 16, scope: !1061)
!1129 = !DILocation(line: 396, column: 26, scope: !1061, atomGroup: 14, atomRank: 1)
!1130 = !DILocation(line: 397, column: 28, scope: !1061, atomGroup: 15, atomRank: 2)
!1131 = !DILocation(line: 397, column: 16, scope: !1061)
!1132 = !DILocation(line: 397, column: 26, scope: !1061, atomGroup: 15, atomRank: 1)
!1133 = !DILocation(line: 385, column: 29, scope: !1062, atomGroup: 16, atomRank: 2)
!1134 = !DILocation(line: 385, column: 23, scope: !1062, atomGroup: 5, atomRank: 1)
!1135 = !DILocation(line: 385, column: 9, scope: !1057, atomGroup: 6, atomRank: 1)
!1136 = distinct !{!1136, !1137, !1138, !1139}
!1137 = !DILocation(line: 385, column: 9, scope: !1057)
!1138 = !DILocation(line: 398, column: 9, scope: !1057)
!1139 = !{!"llvm.loop.peeled.count", i32 1}
!1140 = !DILocation(line: 388, column: 23, scope: !1061, atomGroup: 80, atomRank: 1)
!1141 = !DILocation(line: 148, column: 13, scope: !419, inlinedAt: !1087, atomGroup: 82, atomRank: 2)
!1142 = !DILocation(line: 151, column: 22, scope: !419, inlinedAt: !1087, atomGroup: 83, atomRank: 1)
!1143 = !DILocation(line: 152, column: 19, scope: !419, inlinedAt: !1087, atomGroup: 84, atomRank: 1)
!1144 = !DILocation(line: 153, column: 19, scope: !419, inlinedAt: !1087, atomGroup: 85, atomRank: 1)
!1145 = !DILocation(line: 154, column: 16, scope: !419, inlinedAt: !1087, atomGroup: 86, atomRank: 1)
!1146 = !DILocation(line: 155, column: 16, scope: !419, inlinedAt: !1087, atomGroup: 87, atomRank: 1)
!1147 = !DILocation(line: 156, column: 17, scope: !419, inlinedAt: !1087, atomGroup: 88, atomRank: 1)
!1148 = !DILocation(line: 157, column: 16, scope: !419, inlinedAt: !1087, atomGroup: 89, atomRank: 1)
!1149 = !DILocation(line: 158, column: 18, scope: !419, inlinedAt: !1087, atomGroup: 90, atomRank: 1)
!1150 = !DILocation(line: 159, column: 19, scope: !419, inlinedAt: !1087, atomGroup: 91, atomRank: 1)
!1151 = !DILocation(line: 160, column: 19, scope: !419, inlinedAt: !1087, atomGroup: 92, atomRank: 1)
!1152 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !1087, atomGroup: 93, atomRank: 2)
!1153 = !DILocation(line: 165, column: 23, scope: !437, inlinedAt: !1087, atomGroup: 93, atomRank: 1)
!1154 = !DILocation(line: 168, column: 23, scope: !436, inlinedAt: !1087, atomGroup: 94, atomRank: 1)
!1155 = !DILocation(line: 169, column: 27, scope: !436, inlinedAt: !1087, atomGroup: 95, atomRank: 2)
!1156 = !DILocation(line: 169, column: 23, scope: !436, inlinedAt: !1087, atomGroup: 95, atomRank: 1)
!1157 = !DILocation(line: 394, column: 26, scope: !1061, atomGroup: 97, atomRank: 1)
!1158 = !DILocation(line: 395, column: 26, scope: !1061, atomGroup: 99, atomRank: 1)
!1159 = !DILocation(line: 396, column: 26, scope: !1061, atomGroup: 100, atomRank: 1)
!1160 = !DILocation(line: 397, column: 26, scope: !1061, atomGroup: 101, atomRank: 1)
!1161 = !DILocation(line: 399, column: 5, scope: !1058)
!1162 = !DILocation(line: 399, column: 5, scope: !1057)
!1163 = !DILocation(line: 400, column: 13, scope: !1050)
!1164 = !DILocation(line: 400, column: 13, scope: !1050, atomGroup: 19, atomRank: 2)
!1165 = !DILocation(line: 400, column: 5, scope: !1050, atomGroup: 19, atomRank: 1)
!1166 = !DISubprogram(name: "Port_FighterObjId", scope: !3, file: !3, line: 420, type: !954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1167 = !DISubprogram(name: "Port_Spectated", scope: !3, file: !3, line: 419, type: !954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1168 = !DISubprogram(name: "Port_QuarterFighter", scope: !3, file: !3, line: 418, type: !954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1169 = !DISubprogram(name: "BtlCharApi_GetCamPose", scope: !3, file: !3, line: 45, type: !1170, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1170 = !DISubroutineType(types: !1171)
!1171 = !{null, !6, !9, !9}
!1172 = distinct !DIAssignID()
!1173 = !DILocation(line: 0, scope: !1023)
!1174 = !DILocation(line: 724, column: 5, scope: !1023)
!1175 = !DILocation(line: 726, column: 9, scope: !1035)
!1176 = !DILocation(line: 726, column: 21, scope: !1035, atomGroup: 1, atomRank: 2)
!1177 = !DILocation(line: 726, column: 21, scope: !1035, atomGroup: 1, atomRank: 1)
!1178 = !DILocation(line: 729, column: 41, scope: !1023)
!1179 = !DILocation(line: 729, column: 27, scope: !1023)
!1180 = !DILocation(line: 729, column: 5, scope: !1023)
!1181 = !DILocation(line: 730, column: 10, scope: !1023, atomGroup: 3, atomRank: 2)
!1182 = !DILocation(line: 730, column: 8, scope: !1023, atomGroup: 3, atomRank: 1)
!1183 = !DILocation(line: 731, column: 10, scope: !1023)
!1184 = !DILocation(line: 731, column: 10, scope: !1023, atomGroup: 4, atomRank: 2)
!1185 = !DILocation(line: 731, column: 8, scope: !1023, atomGroup: 4, atomRank: 1)
!1186 = !DILocation(line: 732, column: 12, scope: !1023)
!1187 = !DILocation(line: 732, column: 19, scope: !1023, atomGroup: 5, atomRank: 3)
!1188 = !DILocation(line: 732, column: 19, scope: !1023, atomGroup: 5, atomRank: 2)
!1189 = !DILocation(line: 732, column: 5, scope: !1023, atomGroup: 5, atomRank: 1)
!1190 = !DILocation(line: 733, column: 1, scope: !1023)
!1191 = !DILocation(line: 733, column: 1, scope: !1023, atomGroup: 6, atomRank: 1)
!1192 = distinct !DISubprogram(name: "Port_QuadCams", scope: !3, file: !3, line: 436, type: !45, scopeLine: 436, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !1193, keyInstructions: true)
!1193 = !{!1194, !1195}
!1194 = !DILocalVariable(name: "pass", arg: 1, scope: !1192, file: !3, line: 436, type: !6)
!1195 = !DILocalVariable(name: "i", scope: !1192, file: !3, line: 437, type: !6)
!1196 = !DILocation(line: 0, scope: !1192)
!1197 = !DILocation(line: 439, column: 19, scope: !1192, atomGroup: 1, atomRank: 1)
!1198 = !DILocalVariable(name: "idx", arg: 1, scope: !1199, file: !3, line: 695, type: !6)
!1199 = distinct !DISubprogram(name: "BtlCam_SelectView", scope: !3, file: !3, line: 695, type: !45, scopeLine: 695, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !1200, keyInstructions: true)
!1200 = !{!1198}
!1201 = !DILocation(line: 0, scope: !1199, inlinedAt: !1202)
!1202 = distinct !DILocation(line: 441, column: 9, scope: !1203)
!1203 = distinct !DILexicalBlock(scope: !1204, file: !3, line: 440, column: 29)
!1204 = distinct !DILexicalBlock(scope: !1192, file: !3, line: 440, column: 5)
!1205 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !1202)
!1206 = !DILocation(line: 696, column: 30, scope: !1199, inlinedAt: !1202)
!1207 = !DILocation(line: 696, column: 14, scope: !1199, inlinedAt: !1202)
!1208 = !DILocation(line: 696, column: 18, scope: !1199, inlinedAt: !1202, atomGroup: 1, atomRank: 1)
!1209 = !DILocation(line: 697, column: 20, scope: !1199, inlinedAt: !1202)
!1210 = !DILocation(line: 697, column: 29, scope: !1199, inlinedAt: !1202)
!1211 = !DILocation(line: 697, column: 17, scope: !1199, inlinedAt: !1202, atomGroup: 2, atomRank: 1)
!1212 = !DILocation(line: 442, column: 9, scope: !1203)
!1213 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !1202, atomGroup: 111, atomRank: 2)
!1214 = !DILocation(line: 696, column: 18, scope: !1199, inlinedAt: !1202, atomGroup: 111, atomRank: 1)
!1215 = !DILocation(line: 697, column: 17, scope: !1199, inlinedAt: !1202, atomGroup: 112, atomRank: 1)
!1216 = !DILocation(line: 444, column: 1, scope: !1192, atomGroup: 7, atomRank: 1)
!1217 = !DILocation(line: 0, scope: !1199)
!1218 = !DILocation(line: 696, column: 21, scope: !1199)
!1219 = !DILocation(line: 696, column: 30, scope: !1199)
!1220 = !DILocation(line: 696, column: 21, scope: !1199, atomGroup: 1, atomRank: 2)
!1221 = !DILocation(line: 696, column: 14, scope: !1199)
!1222 = !DILocation(line: 696, column: 18, scope: !1199, atomGroup: 1, atomRank: 1)
!1223 = !DILocation(line: 697, column: 20, scope: !1199)
!1224 = !DILocation(line: 697, column: 29, scope: !1199)
!1225 = !DILocation(line: 697, column: 17, scope: !1199, atomGroup: 2, atomRank: 1)
!1226 = !DILocation(line: 698, column: 1, scope: !1199, atomGroup: 3, atomRank: 1)
!1227 = distinct !DIAssignID()
!1228 = !DILocation(line: 0, scope: !543, inlinedAt: !1229)
!1229 = distinct !DILocation(line: 338, column: 5, scope: !853, inlinedAt: !1230)
!1230 = distinct !DILocation(line: 662, column: 13, scope: !1231, inlinedAt: !1242)
!1231 = distinct !DILexicalBlock(scope: !1232, file: !3, line: 656, column: 35)
!1232 = distinct !DILexicalBlock(scope: !1233, file: !3, line: 656, column: 13)
!1233 = distinct !DILexicalBlock(scope: !1234, file: !3, line: 653, column: 33)
!1234 = distinct !DILexicalBlock(scope: !1235, file: !3, line: 653, column: 9)
!1235 = distinct !DISubprogram(name: "BtlCam_SetLayout", scope: !3, file: !3, line: 652, type: !1236, scopeLine: 652, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !1238, keyInstructions: true)
!1236 = !DISubroutineType(types: !1237)
!1237 = !{null, !6, !6}
!1238 = !{!1239, !1240, !1241}
!1239 = !DILocalVariable(name: "split", arg: 1, scope: !1235, file: !3, line: 652, type: !6)
!1240 = !DILocalVariable(name: "apply", arg: 2, scope: !1235, file: !3, line: 652, type: !6)
!1241 = !DILocalVariable(name: "view", scope: !1233, file: !3, line: 654, type: !50)
!1242 = distinct !DILocation(line: 509, column: 37, scope: !1243)
!1243 = distinct !DILexicalBlock(scope: !1244, file: !3, line: 509, column: 14)
!1244 = distinct !DILexicalBlock(scope: !106, file: !3, line: 508, column: 9)
!1245 = distinct !DIAssignID()
!1246 = distinct !DIAssignID()
!1247 = !DILocation(line: 0, scope: !543, inlinedAt: !1248)
!1248 = distinct !DILocation(line: 338, column: 5, scope: !853, inlinedAt: !1249)
!1249 = distinct !DILocation(line: 564, column: 5, scope: !44)
!1250 = distinct !DIAssignID()
!1251 = distinct !DIAssignID()
!1252 = !DILocation(line: 0, scope: !543, inlinedAt: !1253)
!1253 = distinct !DILocation(line: 338, column: 5, scope: !853, inlinedAt: !1254)
!1254 = distinct !DILocation(line: 500, column: 13, scope: !101)
!1255 = distinct !DIAssignID()
!1256 = !DILocation(line: 0, scope: !44)
!1257 = !DILocation(line: 482, column: 40, scope: !44)
!1258 = !DILocation(line: 482, column: 49, scope: !44)
!1259 = !DILocation(line: 482, column: 49, scope: !44, atomGroup: 1, atomRank: 2)
!1260 = !DILocation(line: 483, column: 17, scope: !44, atomGroup: 2, atomRank: 2)
!1261 = !DILocation(line: 490, column: 13, scope: !102)
!1262 = !DILocation(line: 490, column: 13, scope: !102, atomGroup: 3, atomRank: 2)
!1263 = !DILocation(line: 490, column: 29, scope: !102, atomGroup: 3, atomRank: 1)
!1264 = !DILocation(line: 491, column: 21, scope: !101)
!1265 = !DILocation(line: 491, column: 35, scope: !101)
!1266 = !DILocation(line: 491, column: 39, scope: !101, atomGroup: 6, atomRank: 2)
!1267 = !DILocation(line: 0, scope: !101)
!1268 = !DILocation(line: 492, column: 36, scope: !101)
!1269 = !DILocation(line: 492, column: 21, scope: !101, atomGroup: 7, atomRank: 2)
!1270 = !DILocation(line: 494, column: 19, scope: !101)
!1271 = !DILocation(line: 494, column: 25, scope: !101, atomGroup: 8, atomRank: 1)
!1272 = !DILocation(line: 0, scope: !976, inlinedAt: !1273)
!1273 = distinct !DILocation(line: 495, column: 43, scope: !101)
!1274 = !DILocation(line: 406, column: 14, scope: !976, inlinedAt: !1273, atomGroup: 2, atomRank: 2)
!1275 = !DILocation(line: 406, column: 19, scope: !976, inlinedAt: !1273, atomGroup: 2, atomRank: 1)
!1276 = !DILocation(line: 406, column: 22, scope: !976, inlinedAt: !1273)
!1277 = !DILocation(line: 406, column: 22, scope: !976, inlinedAt: !1273, atomGroup: 3, atomRank: 2)
!1278 = !DILocation(line: 406, column: 12, scope: !976, inlinedAt: !1273, atomGroup: 3, atomRank: 1)
!1279 = !DILocation(line: 406, column: 12, scope: !976, inlinedAt: !1273)
!1280 = !DILocation(line: 406, column: 12, scope: !976, inlinedAt: !1273, atomGroup: 1, atomRank: 2)
!1281 = !DILocation(line: 495, column: 27, scope: !101)
!1282 = !DILocation(line: 495, column: 26, scope: !101, atomGroup: 9, atomRank: 1)
!1283 = !DILocation(line: 496, column: 21, scope: !101, atomGroup: 10, atomRank: 2)
!1284 = !DILocation(line: 497, column: 13, scope: !101)
!1285 = !DILocation(line: 497, column: 32, scope: !101, atomGroup: 11, atomRank: 1)
!1286 = !DILocation(line: 498, column: 49, scope: !101)
!1287 = !DILocation(line: 498, column: 42, scope: !101)
!1288 = !DILocation(line: 498, column: 61, scope: !101)
!1289 = !DILocation(line: 498, column: 54, scope: !101)
!1290 = !DILocation(line: 498, column: 13, scope: !101)
!1291 = !DILocation(line: 499, column: 30, scope: !101, atomGroup: 12, atomRank: 2)
!1292 = !DILocation(line: 499, column: 19, scope: !101)
!1293 = !DILocation(line: 499, column: 28, scope: !101, atomGroup: 12, atomRank: 1)
!1294 = !DILocation(line: 500, column: 30, scope: !101)
!1295 = !DILocation(line: 0, scope: !853, inlinedAt: !1254)
!1296 = !DILocation(line: 338, column: 59, scope: !853, inlinedAt: !1254)
!1297 = !DILocation(line: 338, column: 79, scope: !853, inlinedAt: !1254)
!1298 = !DILocation(line: 338, column: 91, scope: !853, inlinedAt: !1254)
!1299 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !1253)
!1300 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !1253)
!1301 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !1253)
!1302 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !1253, atomGroup: 1, atomRank: 2)
!1303 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !1253, atomGroup: 1, atomRank: 1)
!1304 = distinct !DIAssignID()
!1305 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !1253)
!1306 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !1253, atomGroup: 2, atomRank: 2)
!1307 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !1253)
!1308 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !1253, atomGroup: 2, atomRank: 1)
!1309 = distinct !DIAssignID()
!1310 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !1253)
!1311 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !1253, atomGroup: 3, atomRank: 2)
!1312 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !1253)
!1313 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !1253, atomGroup: 3, atomRank: 1)
!1314 = distinct !DIAssignID()
!1315 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !1253)
!1316 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !1253, atomGroup: 4, atomRank: 1)
!1317 = distinct !DIAssignID()
!1318 = !DILocation(line: 219, column: 10, scope: !543, inlinedAt: !1253)
!1319 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !1253, atomGroup: 5, atomRank: 1)
!1320 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !1253)
!1321 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !1253)
!1322 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !1253)
!1323 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !1253)
!1324 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !1253)
!1325 = !DILocation(line: 339, column: 5, scope: !853, inlinedAt: !1254)
!1326 = !DILocation(line: 0, scope: !586, inlinedAt: !1327)
!1327 = distinct !DILocation(line: 341, column: 9, scope: !897, inlinedAt: !1254)
!1328 = !DILocation(line: 507, column: 45, scope: !106, atomGroup: 14, atomRank: 2)
!1329 = !DILocation(line: 0, scope: !106)
!1330 = !DILocation(line: 508, column: 13, scope: !1244, atomGroup: 15, atomRank: 1)
!1331 = !DILocation(line: 508, column: 10, scope: !1244, atomGroup: 15, atomRank: 2)
!1332 = !DILocation(line: 508, column: 41, scope: !1244)
!1333 = !DILocation(line: 508, column: 46, scope: !1244, atomGroup: 17, atomRank: 1)
!1334 = !DILocation(line: 0, scope: !780, inlinedAt: !1335)
!1335 = distinct !DILocation(line: 508, column: 20, scope: !1244)
!1336 = !DILocation(line: 302, column: 16, scope: !789, inlinedAt: !1335, atomGroup: 1, atomRank: 1)
!1337 = !DILocation(line: 0, scope: !789, inlinedAt: !1335)
!1338 = !DILocation(line: 313, column: 29, scope: !780, inlinedAt: !1335)
!1339 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !1335)
!1340 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !1335, atomGroup: 8, atomRank: 1)
!1341 = !DILocation(line: 508, column: 20, scope: !1244)
!1342 = !DILocation(line: 509, column: 14, scope: !1243)
!1343 = !DILocation(line: 509, column: 14, scope: !1243, atomGroup: 18, atomRank: 2)
!1344 = !DILocation(line: 509, column: 14, scope: !1243, atomGroup: 18, atomRank: 1)
!1345 = !DILocation(line: 0, scope: !1235, inlinedAt: !1242)
!1346 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !1242)
!1347 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !1242, atomGroup: 1, atomRank: 2)
!1348 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !1242, atomGroup: 1, atomRank: 1)
!1349 = !DILocation(line: 654, column: 44, scope: !1233, inlinedAt: !1242)
!1350 = !DILocation(line: 654, column: 53, scope: !1233, inlinedAt: !1242)
!1351 = !DILocation(line: 654, column: 53, scope: !1233, inlinedAt: !1242, atomGroup: 2, atomRank: 2)
!1352 = !DILocation(line: 0, scope: !1233, inlinedAt: !1242)
!1353 = !DILocation(line: 656, column: 28, scope: !1232, inlinedAt: !1242)
!1354 = !DILocation(line: 656, column: 19, scope: !1232, inlinedAt: !1242, atomGroup: 3, atomRank: 2)
!1355 = !DILocation(line: 656, column: 19, scope: !1232, inlinedAt: !1242, atomGroup: 3, atomRank: 1)
!1356 = !DILocation(line: 0, scope: !1357, inlinedAt: !1242)
!1357 = distinct !DILexicalBlock(scope: !1231, file: !3, line: 657, column: 17)
!1358 = !DILocation(line: 658, column: 50, scope: !1359, inlinedAt: !1242)
!1359 = distinct !DILexicalBlock(scope: !1357, file: !3, line: 657, column: 29)
!1360 = !DILocation(line: 658, column: 56, scope: !1359, inlinedAt: !1242)
!1361 = !DILocation(line: 658, column: 44, scope: !1359, inlinedAt: !1242)
!1362 = !DILocation(line: 0, scope: !780, inlinedAt: !1363)
!1363 = distinct !DILocation(line: 658, column: 17, scope: !1359, inlinedAt: !1242)
!1364 = !DILocation(line: 0, scope: !789, inlinedAt: !1363)
!1365 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !1363)
!1366 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !1367, atomGroup: 105, atomRank: 1)
!1367 = distinct !DILocation(line: 0, scope: !1357, inlinedAt: !1242)
!1368 = !DILocation(line: 662, column: 30, scope: !1231, inlinedAt: !1242)
!1369 = !DILocation(line: 662, column: 39, scope: !1231, inlinedAt: !1242)
!1370 = !DILocation(line: 0, scope: !853, inlinedAt: !1230)
!1371 = !DILocation(line: 338, column: 59, scope: !853, inlinedAt: !1230)
!1372 = !DILocation(line: 338, column: 79, scope: !853, inlinedAt: !1230)
!1373 = !DILocation(line: 338, column: 91, scope: !853, inlinedAt: !1230)
!1374 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !1229)
!1375 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !1229)
!1376 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !1229)
!1377 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !1229, atomGroup: 1, atomRank: 2)
!1378 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !1229, atomGroup: 1, atomRank: 1)
!1379 = distinct !DIAssignID()
!1380 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !1229)
!1381 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !1229, atomGroup: 2, atomRank: 2)
!1382 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !1229)
!1383 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !1229, atomGroup: 2, atomRank: 1)
!1384 = distinct !DIAssignID()
!1385 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !1229)
!1386 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !1229, atomGroup: 3, atomRank: 2)
!1387 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !1229)
!1388 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !1229, atomGroup: 3, atomRank: 1)
!1389 = distinct !DIAssignID()
!1390 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !1229)
!1391 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !1229, atomGroup: 4, atomRank: 1)
!1392 = distinct !DIAssignID()
!1393 = !DILocation(line: 219, column: 10, scope: !543, inlinedAt: !1229)
!1394 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !1229, atomGroup: 5, atomRank: 1)
!1395 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !1229)
!1396 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !1229)
!1397 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !1229)
!1398 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !1229)
!1399 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !1229)
!1400 = !DILocation(line: 339, column: 5, scope: !853, inlinedAt: !1230)
!1401 = !DILocation(line: 663, column: 9, scope: !1231, inlinedAt: !1242)
!1402 = !DILocation(line: 0, scope: !108)
!1403 = !DILocation(line: 523, column: 31, scope: !1404, atomGroup: 107, atomRank: 1)
!1404 = distinct !DILexicalBlock(scope: !108, file: !3, line: 523, column: 9)
!1405 = !DILocation(line: 523, column: 9, scope: !108, atomGroup: 108, atomRank: 1)
!1406 = !DILocation(line: 524, column: 17, scope: !1407)
!1407 = distinct !DILexicalBlock(scope: !1408, file: !3, line: 524, column: 17)
!1408 = distinct !DILexicalBlock(scope: !1404, file: !3, line: 523, column: 63)
!1409 = !DILocation(line: 524, column: 48, scope: !1407)
!1410 = !DILocation(line: 524, column: 46, scope: !1407, atomGroup: 22, atomRank: 2)
!1411 = !DILocation(line: 524, column: 46, scope: !1407, atomGroup: 22, atomRank: 1)
!1412 = !DILocation(line: 523, column: 59, scope: !1404, atomGroup: 25, atomRank: 2)
!1413 = !DILocation(line: 523, column: 31, scope: !1404, atomGroup: 20, atomRank: 1)
!1414 = !DILocation(line: 523, column: 9, scope: !108, atomGroup: 21, atomRank: 1)
!1415 = distinct !{!1415, !1416, !1417}
!1416 = !DILocation(line: 523, column: 9, scope: !108)
!1417 = !DILocation(line: 528, column: 9, scope: !108)
!1418 = !DILocation(line: 534, column: 17, scope: !110, atomGroup: 27, atomRank: 2)
!1419 = !DILocation(line: 0, scope: !110)
!1420 = !DILocation(line: 535, column: 46, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !1422, file: !3, line: 535, column: 46)
!1422 = distinct !DILexicalBlock(scope: !110, file: !3, line: 535, column: 9)
!1423 = !DILocation(line: 535, column: 66, scope: !1421, atomGroup: 28, atomRank: 2)
!1424 = !DILocation(line: 535, column: 66, scope: !1421, atomGroup: 28, atomRank: 1)
!1425 = !DILocation(line: 535, column: 86, scope: !1421)
!1426 = !DILocation(line: 535, column: 71, scope: !1421, atomGroup: 29, atomRank: 2)
!1427 = !DILocation(line: 535, column: 69, scope: !1421)
!1428 = !DILocation(line: 536, column: 14, scope: !1429)
!1429 = distinct !DILexicalBlock(scope: !110, file: !3, line: 536, column: 12)
!1430 = !DILocation(line: 536, column: 14, scope: !1429, atomGroup: 30, atomRank: 2)
!1431 = !DILocation(line: 536, column: 34, scope: !1429, atomGroup: 30, atomRank: 1)
!1432 = !DILocation(line: 536, column: 36, scope: !1429)
!1433 = !DILocation(line: 536, column: 55, scope: !1429, atomGroup: 31, atomRank: 2)
!1434 = !DILocation(line: 536, column: 59, scope: !1429, atomGroup: 31, atomRank: 1)
!1435 = !DILocation(line: 536, column: 61, scope: !1429)
!1436 = !DILocation(line: 536, column: 83, scope: !1429, atomGroup: 32, atomRank: 2)
!1437 = !DILocation(line: 536, column: 12, scope: !1429, atomGroup: 32, atomRank: 1)
!1438 = !DILocation(line: 536, column: 144, scope: !1439)
!1439 = distinct !DILexicalBlock(scope: !1429, file: !3, line: 536, column: 88)
!1440 = !DILocation(line: 536, column: 129, scope: !1439, atomGroup: 33, atomRank: 2)
!1441 = !DILocation(line: 536, column: 171, scope: !1439)
!1442 = !DILocation(line: 537, column: 15, scope: !1443, atomGroup: 34, atomRank: 2)
!1443 = distinct !DILexicalBlock(scope: !110, file: !3, line: 537, column: 13)
!1444 = !DILocation(line: 537, column: 15, scope: !1443, atomGroup: 34, atomRank: 1)
!1445 = !DILocation(line: 538, column: 23, scope: !1446, atomGroup: 36, atomRank: 2)
!1446 = distinct !DILexicalBlock(scope: !1443, file: !3, line: 537, column: 24)
!1447 = !DILocation(line: 538, column: 21, scope: !1446, atomGroup: 36, atomRank: 1)
!1448 = !DILocation(line: 538, column: 30, scope: !1446)
!1449 = !DILocation(line: 538, column: 21, scope: !1446)
!1450 = !DILocation(line: 538, column: 53, scope: !1446)
!1451 = !DILocation(line: 543, column: 19, scope: !113, atomGroup: 37, atomRank: 1)
!1452 = !DILocation(line: 543, column: 14, scope: !113, atomGroup: 37, atomRank: 2)
!1453 = !DILocation(line: 548, column: 19, scope: !112, atomGroup: 39, atomRank: 2)
!1454 = !DILocation(line: 0, scope: !112)
!1455 = !DILocation(line: 549, column: 17, scope: !1456, atomGroup: 40, atomRank: 2)
!1456 = distinct !DILexicalBlock(scope: !112, file: !3, line: 549, column: 12)
!1457 = !DILocation(line: 549, column: 20, scope: !1456, atomGroup: 40, atomRank: 1)
!1458 = !DILocation(line: 549, column: 36, scope: !1456, atomGroup: 42, atomRank: 2)
!1459 = !DILocation(line: 549, column: 30, scope: !1456)
!1460 = !DILocation(line: 550, column: 9, scope: !112)
!1461 = !DILocation(line: 550, column: 28, scope: !112, atomGroup: 43, atomRank: 1)
!1462 = !DILocation(line: 551, column: 5, scope: !112)
!1463 = !DILocation(line: 553, column: 41, scope: !44)
!1464 = !DILocation(line: 553, column: 34, scope: !44)
!1465 = !DILocation(line: 553, column: 53, scope: !44)
!1466 = !DILocation(line: 553, column: 46, scope: !44)
!1467 = !DILocation(line: 553, column: 5, scope: !44)
!1468 = !DILocation(line: 554, column: 22, scope: !44, atomGroup: 44, atomRank: 2)
!1469 = !DILocation(line: 554, column: 11, scope: !44)
!1470 = !DILocation(line: 554, column: 20, scope: !44, atomGroup: 44, atomRank: 1)
!1471 = !DILocation(line: 557, column: 9, scope: !1472)
!1472 = distinct !DILexicalBlock(scope: !1473, file: !3, line: 557, column: 9)
!1473 = distinct !DILexicalBlock(scope: !44, file: !3, line: 556, column: 5)
!1474 = !DILocation(line: 557, column: 14, scope: !1472, atomGroup: 45, atomRank: 2)
!1475 = !DILocation(line: 557, column: 14, scope: !1472, atomGroup: 45, atomRank: 1)
!1476 = !DILocation(line: 557, column: 23, scope: !1472)
!1477 = !DILocation(line: 557, column: 53, scope: !1472, atomGroup: 46, atomRank: 3)
!1478 = !DILocation(line: 557, column: 53, scope: !1472, atomGroup: 46, atomRank: 2)
!1479 = !DILocation(line: 557, column: 22, scope: !1472, atomGroup: 46, atomRank: 1)
!1480 = !DILocation(line: 557, column: 17, scope: !1472)
!1481 = !DILocation(line: 558, column: 9, scope: !1482)
!1482 = distinct !DILexicalBlock(scope: !1473, file: !3, line: 558, column: 9)
!1483 = !DILocation(line: 558, column: 9, scope: !1482, atomGroup: 47, atomRank: 2)
!1484 = !DILocation(line: 558, column: 14, scope: !1482, atomGroup: 47, atomRank: 1)
!1485 = !DILocation(line: 558, column: 16, scope: !1482)
!1486 = !DILocation(line: 558, column: 16, scope: !1482, atomGroup: 48, atomRank: 2)
!1487 = !DILocation(line: 558, column: 34, scope: !1482, atomGroup: 48, atomRank: 1)
!1488 = !DILocation(line: 558, column: 51, scope: !1482)
!1489 = !DILocation(line: 558, column: 62, scope: !1482)
!1490 = !DILocation(line: 558, column: 62, scope: !1482, atomGroup: 50, atomRank: 2)
!1491 = !DILocation(line: 558, column: 62, scope: !1482, atomGroup: 50, atomRank: 1)
!1492 = !DILocation(line: 558, column: 64, scope: !1482)
!1493 = !DILocation(line: 558, column: 64, scope: !1482, atomGroup: 51, atomRank: 2)
!1494 = !DILocation(line: 558, column: 47, scope: !1482, atomGroup: 51, atomRank: 1)
!1495 = !DILocation(line: 560, column: 55, scope: !1496)
!1496 = distinct !DILexicalBlock(scope: !1482, file: !3, line: 558, column: 69)
!1497 = !DILocation(line: 560, column: 79, scope: !1496)
!1498 = !DILocation(line: 560, column: 64, scope: !1496)
!1499 = !DILocation(line: 560, column: 7, scope: !1496)
!1500 = !DILocation(line: 561, column: 59, scope: !1496)
!1501 = !DILocation(line: 561, column: 44, scope: !1496)
!1502 = !DILocation(line: 561, column: 76, scope: !1496)
!1503 = !DILocation(line: 561, column: 61, scope: !1496)
!1504 = !DILocation(line: 561, column: 93, scope: !1496)
!1505 = !DILocation(line: 561, column: 78, scope: !1496)
!1506 = !DILocation(line: 561, column: 7, scope: !1496)
!1507 = !DILocation(line: 562, column: 6, scope: !1496)
!1508 = !DILocation(line: 564, column: 22, scope: !44)
!1509 = !DILocation(line: 0, scope: !853, inlinedAt: !1249)
!1510 = !DILocation(line: 338, column: 59, scope: !853, inlinedAt: !1249)
!1511 = !DILocation(line: 338, column: 79, scope: !853, inlinedAt: !1249)
!1512 = !DILocation(line: 338, column: 91, scope: !853, inlinedAt: !1249)
!1513 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !1248)
!1514 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !1248)
!1515 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !1248)
!1516 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !1248, atomGroup: 1, atomRank: 2)
!1517 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !1248, atomGroup: 1, atomRank: 1)
!1518 = distinct !DIAssignID()
!1519 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !1248)
!1520 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !1248, atomGroup: 2, atomRank: 2)
!1521 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !1248)
!1522 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !1248, atomGroup: 2, atomRank: 1)
!1523 = distinct !DIAssignID()
!1524 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !1248)
!1525 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !1248, atomGroup: 3, atomRank: 2)
!1526 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !1248)
!1527 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !1248, atomGroup: 3, atomRank: 1)
!1528 = distinct !DIAssignID()
!1529 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !1248)
!1530 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !1248, atomGroup: 4, atomRank: 1)
!1531 = distinct !DIAssignID()
!1532 = !DILocation(line: 219, column: 10, scope: !543, inlinedAt: !1248)
!1533 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !1248, atomGroup: 5, atomRank: 1)
!1534 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !1248)
!1535 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !1248)
!1536 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !1248)
!1537 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !1248)
!1538 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !1248)
!1539 = !DILocation(line: 339, column: 5, scope: !853, inlinedAt: !1249)
!1540 = !DILocation(line: 0, scope: !586, inlinedAt: !1541)
!1541 = distinct !DILocation(line: 341, column: 9, scope: !897, inlinedAt: !1249)
!1542 = !DILocation(line: 565, column: 1, scope: !44)
!1543 = !DILocation(line: 228, column: 30, scope: !586, inlinedAt: !1544)
!1544 = !DILocation(line: 341, column: 9, scope: !897, inlinedAt: !1256)
!1545 = !DILocation(line: 228, column: 5, scope: !586, inlinedAt: !1544)
!1546 = !DILocation(line: 229, column: 28, scope: !586, inlinedAt: !1544)
!1547 = !DILocation(line: 229, column: 5, scope: !586, inlinedAt: !1544)
!1548 = !DILocation(line: 231, column: 9, scope: !601, inlinedAt: !1544)
!1549 = !DILocation(line: 233, column: 17, scope: !586, inlinedAt: !1544, atomGroup: 106, atomRank: 1)
!1550 = !DILocation(line: 565, column: 1, scope: !44, atomGroup: 52, atomRank: 1)
!1551 = distinct !DISubprogram(name: "Port_QuadViews", scope: !3, file: !3, line: 448, type: !45, scopeLine: 448, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !1552, keyInstructions: true)
!1552 = !{!1553, !1554, !1555, !1556}
!1553 = !DILocalVariable(name: "pass", arg: 1, scope: !1551, file: !3, line: 448, type: !6)
!1554 = !DILocalVariable(name: "paused", scope: !1551, file: !3, line: 451, type: !38)
!1555 = !DILocalVariable(name: "i", scope: !1551, file: !3, line: 452, type: !6)
!1556 = !DILocalVariable(name: "n", scope: !1551, file: !3, line: 452, type: !6)
!1557 = !DILocation(line: 0, scope: !1551)
!1558 = !DILocation(line: 451, column: 18, scope: !1551)
!1559 = !DILocation(line: 451, column: 36, scope: !1551)
!1560 = !DILocation(line: 0, scope: !953, inlinedAt: !1561)
!1561 = distinct !DILocation(line: 452, column: 16, scope: !1551)
!1562 = !DILocation(line: 412, column: 17, scope: !953, inlinedAt: !1561, atomGroup: 2, atomRank: 2)
!1563 = !DILocation(line: 412, column: 22, scope: !953, inlinedAt: !1561, atomGroup: 2, atomRank: 1)
!1564 = !DILocation(line: 412, column: 25, scope: !953, inlinedAt: !1561)
!1565 = !DILocation(line: 412, column: 22, scope: !953, inlinedAt: !1561)
!1566 = !DILocation(line: 412, column: 12, scope: !953, inlinedAt: !1561, atomGroup: 1, atomRank: 2)
!1567 = !DILocation(line: 0, scope: !1192, inlinedAt: !1568)
!1568 = distinct !DILocation(line: 454, column: 5, scope: !1551)
!1569 = !DILocation(line: 439, column: 19, scope: !1192, inlinedAt: !1568, atomGroup: 1, atomRank: 1)
!1570 = !DILocation(line: 0, scope: !1199, inlinedAt: !1571)
!1571 = distinct !DILocation(line: 441, column: 9, scope: !1203, inlinedAt: !1568)
!1572 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !1571)
!1573 = !DILocation(line: 696, column: 30, scope: !1199, inlinedAt: !1571)
!1574 = !DILocation(line: 696, column: 14, scope: !1199, inlinedAt: !1571)
!1575 = !DILocation(line: 696, column: 18, scope: !1199, inlinedAt: !1571, atomGroup: 1, atomRank: 1)
!1576 = !DILocation(line: 697, column: 20, scope: !1199, inlinedAt: !1571)
!1577 = !DILocation(line: 697, column: 29, scope: !1199, inlinedAt: !1571)
!1578 = !DILocation(line: 697, column: 17, scope: !1199, inlinedAt: !1571, atomGroup: 2, atomRank: 1)
!1579 = !DILocation(line: 442, column: 9, scope: !1203, inlinedAt: !1568)
!1580 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !1571, atomGroup: 111, atomRank: 2)
!1581 = !DILocation(line: 696, column: 18, scope: !1199, inlinedAt: !1571, atomGroup: 111, atomRank: 1)
!1582 = !DILocation(line: 697, column: 17, scope: !1199, inlinedAt: !1571, atomGroup: 112, atomRank: 1)
!1583 = !DILocation(line: 455, column: 5, scope: !1551)
!1584 = !DILocation(line: 455, column: 23, scope: !1551)
!1585 = !DILocation(line: 455, column: 29, scope: !1551)
!1586 = !DILocation(line: 455, column: 29, scope: !1551, atomGroup: 3, atomRank: 2)
!1587 = !DILocation(line: 455, column: 29, scope: !1551, atomGroup: 3, atomRank: 1)
!1588 = !DILocation(line: 456, column: 5, scope: !1551, atomGroup: 117, atomRank: 1)
!1589 = !DILocation(line: 0, scope: !1199, inlinedAt: !1590)
!1590 = distinct !DILocation(line: 457, column: 9, scope: !1591)
!1591 = distinct !DILexicalBlock(scope: !1592, file: !3, line: 456, column: 29)
!1592 = distinct !DILexicalBlock(scope: !1551, file: !3, line: 456, column: 5)
!1593 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !1590)
!1594 = !DILocation(line: 696, column: 30, scope: !1199, inlinedAt: !1590)
!1595 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !1590, atomGroup: 1, atomRank: 2)
!1596 = !DILocation(line: 696, column: 14, scope: !1199, inlinedAt: !1590)
!1597 = !DILocation(line: 696, column: 18, scope: !1199, inlinedAt: !1590, atomGroup: 1, atomRank: 1)
!1598 = !DILocation(line: 697, column: 20, scope: !1199, inlinedAt: !1590)
!1599 = !DILocation(line: 697, column: 29, scope: !1199, inlinedAt: !1590)
!1600 = !DILocation(line: 697, column: 17, scope: !1199, inlinedAt: !1590, atomGroup: 2, atomRank: 1)
!1601 = !DILocation(line: 458, column: 9, scope: !1591)
!1602 = !DILocation(line: 459, column: 9, scope: !1591)
!1603 = !DILocation(line: 456, column: 25, scope: !1592, atomGroup: 7, atomRank: 2)
!1604 = !DILocation(line: 456, column: 19, scope: !1592, atomGroup: 5, atomRank: 1)
!1605 = !DILocation(line: 456, column: 5, scope: !1551, atomGroup: 6, atomRank: 1)
!1606 = distinct !{!1606, !1607, !1608}
!1607 = !DILocation(line: 456, column: 5, scope: !1551)
!1608 = !DILocation(line: 460, column: 5, scope: !1551)
!1609 = !DILocation(line: 461, column: 31, scope: !1551)
!1610 = !DILocation(line: 461, column: 5, scope: !1551)
!1611 = !DILocation(line: 462, column: 11, scope: !1612, atomGroup: 9, atomRank: 2)
!1612 = distinct !DILexicalBlock(scope: !1551, file: !3, line: 462, column: 9)
!1613 = !DILocation(line: 462, column: 11, scope: !1612, atomGroup: 9, atomRank: 1)
!1614 = !DILocation(line: 0, scope: !1199, inlinedAt: !1615)
!1615 = distinct !DILocation(line: 464, column: 9, scope: !1616)
!1616 = distinct !DILexicalBlock(scope: !1612, file: !3, line: 462, column: 17)
!1617 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !1615)
!1618 = !DILocation(line: 696, column: 30, scope: !1199, inlinedAt: !1615)
!1619 = !DILocation(line: 696, column: 14, scope: !1199, inlinedAt: !1615)
!1620 = !DILocation(line: 696, column: 18, scope: !1199, inlinedAt: !1615, atomGroup: 1, atomRank: 1)
!1621 = !DILocation(line: 697, column: 20, scope: !1199, inlinedAt: !1615)
!1622 = !DILocation(line: 697, column: 29, scope: !1199, inlinedAt: !1615)
!1623 = !DILocation(line: 697, column: 17, scope: !1199, inlinedAt: !1615, atomGroup: 2, atomRank: 1)
!1624 = !DILocation(line: 465, column: 9, scope: !1616)
!1625 = !DILocation(line: 466, column: 5, scope: !1616)
!1626 = !DILocation(line: 451, column: 18, scope: !1551, atomGroup: 1, atomRank: 2)
!1627 = !DILocation(line: 467, column: 5, scope: !1551)
!1628 = !DILocation(line: 467, column: 23, scope: !1551)
!1629 = !DILocation(line: 467, column: 29, scope: !1551)
!1630 = !DILocation(line: 467, column: 29, scope: !1551, atomGroup: 10, atomRank: 2)
!1631 = !DILocation(line: 467, column: 29, scope: !1551, atomGroup: 10, atomRank: 1)
!1632 = !DILocation(line: 468, column: 1, scope: !1551, atomGroup: 11, atomRank: 1)
!1633 = !DISubprogram(name: "Battle_GetWork", scope: !850, file: !850, line: 263, type: !1634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1634 = !DISubroutineType(types: !1635)
!1635 = !{!1636}
!1636 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1637, size: 64)
!1637 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !850, line: 260, baseType: !1638)
!1638 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !850, line: 252, size: 53248, elements: !1639)
!1639 = !{!1640, !1733, !1743, !1771, !1788, !1789, !1790}
!1640 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !1638, file: !850, line: 253, baseType: !1641, size: 11584)
!1641 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !850, line: 210, baseType: !1642)
!1642 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !850, line: 201, size: 11584, elements: !1643)
!1643 = !{!1644, !1646, !1647, !1660, !1672, !1673, !1731, !1732}
!1644 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !1642, file: !850, line: 202, baseType: !1645, size: 32)
!1645 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 32, elements: !148)
!1646 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !1642, file: !850, line: 203, baseType: !6, size: 32, offset: 32)
!1647 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1642, file: !850, line: 204, baseType: !1648, size: 288, offset: 64)
!1648 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !850, line: 189, baseType: !1649)
!1649 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !850, line: 179, size: 288, elements: !1650)
!1650 = !{!1651, !1652, !1653, !1654, !1655, !1656, !1657, !1658, !1659}
!1651 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !1649, file: !850, line: 180, baseType: !6, size: 32)
!1652 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !1649, file: !850, line: 181, baseType: !6, size: 32, offset: 32)
!1653 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !1649, file: !850, line: 182, baseType: !6, size: 32, offset: 64)
!1654 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !1649, file: !850, line: 183, baseType: !6, size: 32, offset: 96)
!1655 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1649, file: !850, line: 184, baseType: !6, size: 32, offset: 128)
!1656 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !1649, file: !850, line: 185, baseType: !6, size: 32, offset: 160)
!1657 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1649, file: !850, line: 186, baseType: !6, size: 32, offset: 192)
!1658 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !1649, file: !850, line: 187, baseType: !6, size: 32, offset: 224)
!1659 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !1649, file: !850, line: 188, baseType: !6, size: 32, offset: 256)
!1660 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !1642, file: !850, line: 205, baseType: !1661, size: 1152, offset: 352)
!1661 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !850, line: 198, baseType: !1662)
!1662 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !850, line: 192, size: 1152, elements: !1663)
!1663 = !{!1664, !1665, !1666, !1667, !1668}
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !1662, file: !850, line: 193, baseType: !6, size: 32)
!1665 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !1662, file: !850, line: 194, baseType: !116, size: 64, offset: 32)
!1666 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !1662, file: !850, line: 195, baseType: !116, size: 64, offset: 96)
!1667 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1662, file: !850, line: 196, baseType: !6, size: 32, offset: 160)
!1668 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !1662, file: !850, line: 197, baseType: !1669, size: 960, offset: 192)
!1669 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 960, elements: !1670)
!1670 = !{!1671}
!1671 = !DISubrange(count: 120)
!1672 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1642, file: !850, line: 206, baseType: !6, size: 32, offset: 1504)
!1673 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !1642, file: !850, line: 207, baseType: !1674, size: 9984, offset: 1536)
!1674 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1675, size: 9984, elements: !117)
!1675 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !850, line: 176, baseType: !1676)
!1676 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !850, line: 162, size: 4992, elements: !1677)
!1677 = !{!1678, !1679, !1707, !1708, !1709, !1710, !1711, !1712, !1713, !1721, !1728, !1729, !1730}
!1678 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !1676, file: !850, line: 163, baseType: !6, size: 32)
!1679 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1676, file: !850, line: 164, baseType: !1680, size: 4000, offset: 32)
!1680 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1681, size: 4000, elements: !158)
!1681 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !850, line: 147, baseType: !1682)
!1682 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !850, line: 132, size: 800, elements: !1683)
!1683 = !{!1684, !1685, !1686, !1687, !1688, !1689, !1699, !1701, !1702, !1703, !1705}
!1684 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1682, file: !850, line: 133, baseType: !6, size: 32)
!1685 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1682, file: !850, line: 134, baseType: !6, size: 32, offset: 32)
!1686 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1682, file: !850, line: 135, baseType: !6, size: 32, offset: 64)
!1687 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !1682, file: !850, line: 136, baseType: !6, size: 32, offset: 96)
!1688 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1682, file: !850, line: 137, baseType: !81, size: 32, offset: 128)
!1689 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1682, file: !850, line: 138, baseType: !1690, size: 128, offset: 160)
!1690 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !850, line: 129, baseType: !1691)
!1691 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !850, line: 127, size: 128, elements: !1692)
!1692 = !{!1693}
!1693 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1691, file: !850, line: 128, baseType: !1694, size: 128)
!1694 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1695, size: 128, elements: !1697)
!1695 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !1696)
!1696 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1697 = !{!1698}
!1698 = !DISubrange(count: 8)
!1699 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !1682, file: !850, line: 139, baseType: !1700, size: 256, offset: 288)
!1700 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 256, elements: !1697)
!1701 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !1682, file: !850, line: 141, baseType: !6, size: 32, offset: 544)
!1702 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !1682, file: !850, line: 143, baseType: !1030, size: 128, offset: 576)
!1703 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !1682, file: !850, line: 144, baseType: !1704, size: 32, offset: 704)
!1704 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!1705 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !1682, file: !850, line: 146, baseType: !1706, size: 64, offset: 736)
!1706 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1704, size: 64, elements: !117)
!1707 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !1676, file: !850, line: 165, baseType: !6, size: 32, offset: 4032)
!1708 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !1676, file: !850, line: 166, baseType: !6, size: 32, offset: 4064)
!1709 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !1676, file: !850, line: 167, baseType: !6, size: 32, offset: 4096)
!1710 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1676, file: !850, line: 168, baseType: !6, size: 32, offset: 4128)
!1711 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !1676, file: !850, line: 169, baseType: !6, size: 32, offset: 4160)
!1712 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !1676, file: !850, line: 170, baseType: !6, size: 32, offset: 4192)
!1713 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !1676, file: !850, line: 171, baseType: !1714, size: 512, offset: 4224)
!1714 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !850, line: 159, baseType: !1715)
!1715 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !850, line: 157, size: 512, elements: !1716)
!1716 = !{!1717}
!1717 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !1715, file: !850, line: 158, baseType: !1718, size: 512)
!1718 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1719, size: 512, elements: !1697)
!1719 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !1720)
!1720 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!1721 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !1676, file: !850, line: 172, baseType: !1722, size: 96, offset: 4736)
!1722 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !850, line: 154, baseType: !1723)
!1723 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !850, line: 150, size: 96, elements: !1724)
!1724 = !{!1725, !1726, !1727}
!1725 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !1723, file: !850, line: 151, baseType: !6, size: 32)
!1726 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1723, file: !850, line: 152, baseType: !6, size: 32, offset: 32)
!1727 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1723, file: !850, line: 153, baseType: !6, size: 32, offset: 64)
!1728 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !1676, file: !850, line: 173, baseType: !1722, size: 96, offset: 4832)
!1729 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1676, file: !850, line: 174, baseType: !6, size: 32, offset: 4928)
!1730 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !1676, file: !850, line: 175, baseType: !6, size: 32, offset: 4960)
!1731 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !1642, file: !850, line: 208, baseType: !6, size: 32, offset: 11520)
!1732 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !1642, file: !850, line: 209, baseType: !6, size: 32, offset: 11552)
!1733 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1638, file: !850, line: 254, baseType: !1734, size: 40064, offset: 11584)
!1734 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !850, line: 217, baseType: !1735)
!1735 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !850, line: 213, size: 40064, elements: !1736)
!1736 = !{!1737, !1738, !1739}
!1737 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !1735, file: !850, line: 214, baseType: !6, size: 32)
!1738 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1735, file: !850, line: 215, baseType: !6, size: 32, offset: 32)
!1739 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !1735, file: !850, line: 216, baseType: !1740, size: 40000, offset: 64)
!1740 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1681, size: 40000, elements: !1741)
!1741 = !{!1742}
!1742 = !DISubrange(count: 50)
!1743 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1638, file: !850, line: 255, baseType: !1744, size: 576, offset: 51648)
!1744 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !850, line: 233, baseType: !1745)
!1745 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !850, line: 221, size: 576, elements: !1746)
!1746 = !{!1747, !1748, !1749, !1750, !1751, !1752, !1753, !1754, !1755, !1757, !1770}
!1747 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1745, file: !850, line: 222, baseType: !6, size: 32)
!1748 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1745, file: !850, line: 223, baseType: !6, size: 32, offset: 32)
!1749 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1745, file: !850, line: 224, baseType: !6, size: 32, offset: 64)
!1750 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1745, file: !850, line: 225, baseType: !6, size: 32, offset: 96)
!1751 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1745, file: !850, line: 226, baseType: !1719, size: 64, offset: 128)
!1752 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1745, file: !850, line: 227, baseType: !6, size: 32, offset: 192)
!1753 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1745, file: !850, line: 228, baseType: !116, size: 64, offset: 224)
!1754 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1745, file: !850, line: 229, baseType: !116, size: 64, offset: 288)
!1755 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1745, file: !850, line: 230, baseType: !1756, size: 64, offset: 352)
!1756 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 64, elements: !117)
!1757 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1745, file: !850, line: 231, baseType: !1758, size: 128, offset: 416)
!1758 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !850, line: 124, baseType: !1759)
!1759 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !850, line: 116, size: 128, elements: !1760)
!1760 = !{!1761, !1762, !1765, !1766, !1767, !1768, !1769}
!1761 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1759, file: !850, line: 117, baseType: !38, size: 32)
!1762 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1759, file: !850, line: 118, baseType: !1763, size: 16, offset: 32)
!1763 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !7, line: 15, baseType: !1764)
!1764 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1765 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1759, file: !850, line: 119, baseType: !1763, size: 16, offset: 48)
!1766 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1759, file: !850, line: 120, baseType: !1763, size: 16, offset: 64)
!1767 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1759, file: !850, line: 121, baseType: !1763, size: 16, offset: 80)
!1768 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1759, file: !850, line: 122, baseType: !1763, size: 16, offset: 96)
!1769 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1759, file: !850, line: 123, baseType: !1763, size: 16, offset: 112)
!1770 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1745, file: !850, line: 232, baseType: !6, size: 32, offset: 544)
!1771 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !1638, file: !850, line: 256, baseType: !1772, size: 896, offset: 52224)
!1772 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !850, line: 249, baseType: !1773)
!1773 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !850, line: 243, size: 896, elements: !1774)
!1774 = !{!1775, !1776, !1777, !1786, !1787}
!1775 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !1773, file: !850, line: 244, baseType: !6, size: 32)
!1776 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1773, file: !850, line: 245, baseType: !6, size: 32, offset: 32)
!1777 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !1773, file: !850, line: 246, baseType: !1778, size: 768, offset: 64)
!1778 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1779, size: 768, elements: !117)
!1779 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !850, line: 240, baseType: !1780)
!1780 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !850, line: 236, size: 384, elements: !1781)
!1781 = !{!1782, !1784, !1785}
!1782 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1780, file: !850, line: 237, baseType: !1783, size: 128)
!1783 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1719, size: 128, elements: !117)
!1784 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1780, file: !850, line: 238, baseType: !1783, size: 128, offset: 128)
!1785 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1780, file: !850, line: 239, baseType: !1783, size: 128, offset: 256)
!1786 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !1773, file: !850, line: 247, baseType: !6, size: 32, offset: 832)
!1787 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !1773, file: !850, line: 248, baseType: !6, size: 32, offset: 864)
!1788 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1638, file: !850, line: 257, baseType: !1719, size: 64, offset: 53120)
!1789 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !1638, file: !850, line: 258, baseType: !6, size: 32, offset: 53184)
!1790 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !1638, file: !850, line: 259, baseType: !6, size: 32, offset: 53216)
!1791 = distinct !DIAssignID()
!1792 = !DILocation(line: 0, scope: !543, inlinedAt: !1793)
!1793 = distinct !DILocation(line: 706, column: 78, scope: !1794)
!1794 = distinct !DILexicalBlock(scope: !1795, file: !3, line: 706, column: 55)
!1795 = distinct !DILexicalBlock(scope: !141, file: !3, line: 706, column: 9)
!1796 = distinct !DIAssignID()
!1797 = distinct !DIAssignID()
!1798 = !DILocation(line: 0, scope: !141)
!1799 = distinct !DIAssignID()
!1800 = !DILocation(line: 0, scope: !137)
!1801 = !DILocation(line: 705, column: 74, scope: !141)
!1802 = !DILocation(line: 706, column: 9, scope: !1795)
!1803 = !DILocation(line: 706, column: 9, scope: !1795, atomGroup: 1, atomRank: 2)
!1804 = !DILocation(line: 706, column: 17, scope: !1795, atomGroup: 1, atomRank: 1)
!1805 = !DILocation(line: 706, column: 19, scope: !1795)
!1806 = !DILocation(line: 706, column: 19, scope: !1795, atomGroup: 2, atomRank: 2)
!1807 = !DILocation(line: 706, column: 17, scope: !1795, atomGroup: 2, atomRank: 1)
!1808 = !DILocation(line: 706, column: 63, scope: !1794)
!1809 = !DILocation(line: 706, column: 73, scope: !1794, atomGroup: 3, atomRank: 1)
!1810 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !1793)
!1811 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !1793)
!1812 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !1793)
!1813 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !1793, atomGroup: 1, atomRank: 2)
!1814 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !1793, atomGroup: 1, atomRank: 1)
!1815 = distinct !DIAssignID()
!1816 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !1793)
!1817 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !1793, atomGroup: 2, atomRank: 2)
!1818 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !1793)
!1819 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !1793, atomGroup: 2, atomRank: 1)
!1820 = distinct !DIAssignID()
!1821 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !1793)
!1822 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !1793, atomGroup: 3, atomRank: 2)
!1823 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !1793)
!1824 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !1793, atomGroup: 3, atomRank: 1)
!1825 = distinct !DIAssignID()
!1826 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !1793)
!1827 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !1793, atomGroup: 4, atomRank: 1)
!1828 = distinct !DIAssignID()
!1829 = !DILocation(line: 219, column: 10, scope: !543, inlinedAt: !1793)
!1830 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !1793, atomGroup: 5, atomRank: 1)
!1831 = distinct !DIAssignID()
!1832 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !1793)
!1833 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !1793)
!1834 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !1793)
!1835 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !1793)
!1836 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !1793)
!1837 = !DILocation(line: 706, column: 146, scope: !1794)
!1838 = !DILocation(line: 706, column: 180, scope: !1794)
!1839 = !DILocation(line: 706, column: 195, scope: !1794, atomGroup: 4, atomRank: 1)
!1840 = !DILocation(line: 706, column: 214, scope: !1794)
!1841 = !DILocation(line: 706, column: 213, scope: !1794)
!1842 = !DILocation(line: 0, scope: !586, inlinedAt: !1843)
!1843 = distinct !DILocation(line: 706, column: 202, scope: !1794)
!1844 = !DILocation(line: 228, column: 30, scope: !586, inlinedAt: !1843)
!1845 = !DILocation(line: 228, column: 5, scope: !586, inlinedAt: !1843)
!1846 = !DILocation(line: 229, column: 28, scope: !586, inlinedAt: !1843)
!1847 = !DILocation(line: 229, column: 5, scope: !586, inlinedAt: !1843)
!1848 = !DILocation(line: 230, column: 17, scope: !598, inlinedAt: !1843, atomGroup: 1, atomRank: 2)
!1849 = !DILocation(line: 230, column: 17, scope: !598, inlinedAt: !1843, atomGroup: 1, atomRank: 1)
!1850 = !DILocation(line: 231, column: 9, scope: !601, inlinedAt: !1843)
!1851 = !DILocation(line: 232, column: 5, scope: !601, inlinedAt: !1843)
!1852 = !DILocation(line: 706, column: 251, scope: !1794)
!1853 = !DILocation(line: 706, column: 249, scope: !1794, atomGroup: 5, atomRank: 1)
!1854 = !DILocation(line: 706, column: 274, scope: !137)
!1855 = !DILocation(line: 711, column: 53, scope: !1856)
!1856 = distinct !DILexicalBlock(scope: !1857, file: !3, line: 711, column: 53)
!1857 = distinct !DILexicalBlock(scope: !137, file: !3, line: 711, column: 5)
!1858 = !DILocation(line: 711, column: 53, scope: !1856, atomGroup: 7, atomRank: 2)
!1859 = !DILocation(line: 711, column: 53, scope: !1856, atomGroup: 7, atomRank: 1)
!1860 = !DILocation(line: 711, column: 83, scope: !1861)
!1861 = distinct !DILexicalBlock(scope: !1856, file: !3, line: 711, column: 82)
!1862 = !DILocation(line: 711, column: 113, scope: !1861)
!1863 = !DILocation(line: 711, column: 111, scope: !1861, atomGroup: 8, atomRank: 1)
!1864 = !DILocation(line: 711, column: 128, scope: !1861, atomGroup: 9, atomRank: 1)
!1865 = !DILocation(line: 713, column: 17, scope: !137)
!1866 = !DILocation(line: 713, column: 26, scope: !137)
!1867 = !DILocation(line: 713, column: 16, scope: !137)
!1868 = !DILocation(line: 0, scope: !586, inlinedAt: !1869)
!1869 = distinct !DILocation(line: 713, column: 5, scope: !137)
!1870 = !DILocation(line: 228, column: 30, scope: !586, inlinedAt: !1869)
!1871 = !DILocation(line: 228, column: 5, scope: !586, inlinedAt: !1869)
!1872 = !DILocation(line: 229, column: 28, scope: !586, inlinedAt: !1869)
!1873 = !DILocation(line: 229, column: 5, scope: !586, inlinedAt: !1869)
!1874 = !DILocation(line: 230, column: 17, scope: !598, inlinedAt: !1869, atomGroup: 1, atomRank: 2)
!1875 = !DILocation(line: 230, column: 17, scope: !598, inlinedAt: !1869, atomGroup: 1, atomRank: 1)
!1876 = !DILocation(line: 231, column: 9, scope: !601, inlinedAt: !1869)
!1877 = !DILocation(line: 232, column: 5, scope: !601, inlinedAt: !1869)
!1878 = !DILocation(line: 233, column: 17, scope: !586, inlinedAt: !1869, atomGroup: 2, atomRank: 1)
!1879 = !DILocation(line: 714, column: 1, scope: !137)
!1880 = !DILocation(line: 714, column: 1, scope: !137, atomGroup: 10, atomRank: 1)
!1881 = !DISubprogram(name: "BtlObj_UpdateVisibility", scope: !3, file: !3, line: 449, type: !45, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1882 = !DISubprogram(name: "BtlObj_FinishVisibility", scope: !3, file: !3, line: 450, type: !45, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1883 = distinct !DISubprogram(name: "Port_ViewOwnObj", scope: !3, file: !3, line: 475, type: !954, scopeLine: 475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !1884, keyInstructions: true)
!1884 = !{!1885}
!1885 = !DILocalVariable(name: "view", arg: 1, scope: !1883, file: !3, line: 475, type: !6)
!1886 = !DILocation(line: 0, scope: !1883)
!1887 = !DILocation(line: 476, column: 22, scope: !1883, atomGroup: 2, atomRank: 2)
!1888 = !DILocation(line: 476, column: 26, scope: !1883, atomGroup: 2, atomRank: 1)
!1889 = !DILocation(line: 476, column: 29, scope: !1883)
!1890 = !DILocation(line: 476, column: 48, scope: !1883, atomGroup: 3, atomRank: 2)
!1891 = !DILocation(line: 476, column: 12, scope: !1883, atomGroup: 3, atomRank: 1)
!1892 = !DILocation(line: 476, column: 12, scope: !1883)
!1893 = !DILocation(line: 476, column: 12, scope: !1883, atomGroup: 1, atomRank: 2)
!1894 = !DILocation(line: 476, column: 5, scope: !1883, atomGroup: 1, atomRank: 1)
!1895 = !DISubprogram(name: "BattleSide_GetObjId", scope: !3, file: !3, line: 42, type: !954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1896 = !DISubprogram(name: "Port_QuadMode", scope: !3, file: !3, line: 486, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1897 = !DISubprogram(name: "BtlCharApi_HasCamPriority", scope: !3, file: !3, line: 46, type: !954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1898 = !DISubprogram(name: "Port_FusionViews", scope: !3, file: !3, line: 507, type: !1899, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1899 = !DISubroutineType(types: !1900)
!1900 = !{!8, !8}
!1901 = !DILocation(line: 0, scope: !1235)
!1902 = !DILocation(line: 653, column: 9, scope: !1234)
!1903 = !DILocation(line: 653, column: 9, scope: !1234, atomGroup: 1, atomRank: 2)
!1904 = !DILocation(line: 653, column: 9, scope: !1234, atomGroup: 1, atomRank: 1)
!1905 = !DILocation(line: 654, column: 44, scope: !1233)
!1906 = !DILocation(line: 654, column: 53, scope: !1233)
!1907 = !DILocation(line: 654, column: 53, scope: !1233, atomGroup: 2, atomRank: 2)
!1908 = !DILocation(line: 0, scope: !1233)
!1909 = !DILocation(line: 656, column: 28, scope: !1232)
!1910 = !DILocation(line: 656, column: 19, scope: !1232, atomGroup: 3, atomRank: 2)
!1911 = !DILocation(line: 656, column: 19, scope: !1232, atomGroup: 3, atomRank: 1)
!1912 = !DILocation(line: 657, column: 23, scope: !1357, atomGroup: 4, atomRank: 2)
!1913 = !DILocation(line: 0, scope: !1357)
!1914 = !DILocation(line: 657, column: 23, scope: !1357, atomGroup: 4, atomRank: 1)
!1915 = !DILocation(line: 658, column: 50, scope: !1359)
!1916 = !DILocation(line: 658, column: 56, scope: !1359)
!1917 = !DILocation(line: 658, column: 44, scope: !1359)
!1918 = !DILocation(line: 0, scope: !780, inlinedAt: !1919)
!1919 = distinct !DILocation(line: 658, column: 17, scope: !1359)
!1920 = !DILocation(line: 0, scope: !789, inlinedAt: !1919)
!1921 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !1919)
!1922 = !DILocation(line: 659, column: 13, scope: !1359)
!1923 = !DILocation(line: 0, scope: !780, inlinedAt: !1924)
!1924 = distinct !DILocation(line: 660, column: 17, scope: !1925)
!1925 = distinct !DILexicalBlock(scope: !1357, file: !3, line: 659, column: 20)
!1926 = !DILocation(line: 0, scope: !789, inlinedAt: !1924)
!1927 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !1913, atomGroup: 105, atomRank: 1)
!1928 = !DILocation(line: 662, column: 30, scope: !1231)
!1929 = !DILocation(line: 662, column: 39, scope: !1231)
!1930 = !DILocation(line: 662, column: 13, scope: !1231)
!1931 = !DILocation(line: 663, column: 9, scope: !1231)
!1932 = !DILocation(line: 665, column: 1, scope: !1235, atomGroup: 5, atomRank: 1)
!1933 = !DISubprogram(name: "Port_TagTourActive", scope: !1934, file: !1934, line: 13, type: !1935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1934 = !DIFile(filename: "port/include/tag_tournament_port.h", directory: "/src")
!1935 = !DISubroutineType(types: !1936)
!1936 = !{!8}
!1937 = !DISubprogram(name: "Port_TagTourViews", scope: !1934, file: !1934, line: 28, type: !1935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1938 = !DISubprogram(name: "Port_CoopPlayerViews", scope: !1939, file: !1939, line: 25, type: !1935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1939 = !DIFile(filename: "port/include/coop_selection.h", directory: "/src")
!1940 = !DISubprogram(name: "Port_StoryCameraActor", scope: !3, file: !3, line: 546, type: !1935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1941 = !DISubprogram(name: "getenv", scope: !3, file: !3, line: 556, type: !1942, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1942 = !DISubroutineType(types: !1943)
!1943 = !{!1944, !1945}
!1944 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 64)
!1945 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1946, size: 64)
!1946 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !122)
!1947 = !DISubprogram(name: "Port_StoryActive", scope: !3, file: !3, line: 556, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1948 = !DISubprogram(name: "Port_Dbg3", scope: !3, file: !3, line: 559, type: !1949, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1949 = !DISubroutineType(types: !1950)
!1950 = !{null, !1945, !6, !6, !6, !6}
!1951 = distinct !DISubprogram(name: "BtlCam_TraceStage", scope: !3, file: !3, line: 568, type: !1952, scopeLine: 568, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !1955, keyInstructions: true)
!1952 = !DISubroutineType(types: !1953)
!1953 = !{!6, !9, !9, !9, !1954, !19}
!1954 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!1955 = !{!1956, !1957, !1958, !1959, !1960, !1961, !1962, !1963, !1969, !1970, !1974, !1975, !1976, !1977, !1978, !1979}
!1956 = !DILocalVariable(name: "out", arg: 1, scope: !1951, file: !3, line: 568, type: !9)
!1957 = !DILocalVariable(name: "from", arg: 2, scope: !1951, file: !3, line: 568, type: !9)
!1958 = !DILocalVariable(name: "to", arg: 3, scope: !1951, file: !3, line: 568, type: !9)
!1959 = !DILocalVariable(name: "frac", arg: 4, scope: !1951, file: !3, line: 568, type: !1954)
!1960 = !DILocalVariable(name: "hitObj", arg: 5, scope: !1951, file: !3, line: 568, type: !19)
!1961 = !DILocalVariable(name: "a", scope: !1951, file: !3, line: 569, type: !10)
!1962 = !DILocalVariable(name: "b", scope: !1951, file: !3, line: 570, type: !10)
!1963 = !DILocalVariable(name: "seg", scope: !1951, file: !3, line: 575, type: !1964)
!1964 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1951, file: !3, line: 571, size: 288, elements: !1965)
!1965 = !{!1966, !1967, !1968}
!1966 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !1964, file: !3, line: 572, baseType: !10, size: 128)
!1967 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1964, file: !3, line: 573, baseType: !10, size: 128, offset: 128)
!1968 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !1964, file: !3, line: 574, baseType: !81, size: 32, offset: 256)
!1969 = !DILocalVariable(name: "hitPos", scope: !1951, file: !3, line: 576, type: !10)
!1970 = !DILocalVariable(name: "unk", scope: !1951, file: !3, line: 577, type: !1971)
!1971 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 512, elements: !1972)
!1972 = !{!1973}
!1973 = !DISubrange(count: 64)
!1974 = !DILocalVariable(name: "t", scope: !1951, file: !3, line: 578, type: !81)
!1975 = !DILocalVariable(name: "objA", scope: !1951, file: !3, line: 579, type: !6)
!1976 = !DILocalVariable(name: "objB", scope: !1951, file: !3, line: 580, type: !6)
!1977 = !DILocalVariable(name: "obj", scope: !1951, file: !3, line: 581, type: !6)
!1978 = !DILocalVariable(name: "ret", scope: !1951, file: !3, line: 582, type: !6)
!1979 = !DILocalVariable(name: "f", scope: !1951, file: !3, line: 583, type: !81)
!1980 = distinct !DIAssignID()
!1981 = !DILocation(line: 0, scope: !1951)
!1982 = distinct !DIAssignID()
!1983 = distinct !DIAssignID()
!1984 = distinct !DIAssignID()
!1985 = distinct !DIAssignID()
!1986 = distinct !DIAssignID()
!1987 = !DILocation(line: 569, column: 5, scope: !1951)
!1988 = !DILocation(line: 570, column: 5, scope: !1951)
!1989 = !DILocation(line: 571, column: 5, scope: !1951)
!1990 = !DILocation(line: 576, column: 5, scope: !1951)
!1991 = !DILocation(line: 577, column: 5, scope: !1951)
!1992 = !DILocation(line: 578, column: 5, scope: !1951)
!1993 = !DILocation(line: 585, column: 5, scope: !1951)
!1994 = !DILocation(line: 586, column: 9, scope: !1995)
!1995 = distinct !DILexicalBlock(scope: !1951, file: !3, line: 586, column: 9)
!1996 = !DILocation(line: 586, column: 27, scope: !1995)
!1997 = !DILocation(line: 586, column: 33, scope: !1995)
!1998 = !DILocation(line: 586, column: 33, scope: !1995, atomGroup: 1, atomRank: 2)
!1999 = !DILocation(line: 586, column: 33, scope: !1995, atomGroup: 1, atomRank: 1)
!2000 = !DILocation(line: 587, column: 18, scope: !2001, atomGroup: 2, atomRank: 2)
!2001 = distinct !DILexicalBlock(scope: !2002, file: !3, line: 587, column: 13)
!2002 = distinct !DILexicalBlock(scope: !1995, file: !3, line: 586, column: 43)
!2003 = !DILocation(line: 587, column: 18, scope: !2001, atomGroup: 2, atomRank: 1)
!2004 = !DILocation(line: 588, column: 19, scope: !2005, atomGroup: 3, atomRank: 1)
!2005 = distinct !DILexicalBlock(scope: !2001, file: !3, line: 587, column: 24)
!2006 = !DILocation(line: 589, column: 9, scope: !2005)
!2007 = !DILocation(line: 592, column: 5, scope: !1951)
!2008 = !DILocation(line: 593, column: 5, scope: !1951)
!2009 = !DILocation(line: 594, column: 12, scope: !1951, atomGroup: 5, atomRank: 2)
!2010 = !DILocation(line: 595, column: 12, scope: !1951, atomGroup: 6, atomRank: 2)
!2011 = !DILocation(line: 596, column: 5, scope: !1951)
!2012 = !DILocation(line: 597, column: 20, scope: !1951)
!2013 = !DILocation(line: 597, column: 5, scope: !1951)
!2014 = !DILocation(line: 598, column: 9, scope: !1951)
!2015 = !DILocation(line: 598, column: 16, scope: !1951, atomGroup: 7, atomRank: 1)
!2016 = distinct !DIAssignID()
!2017 = !DILocation(line: 600, column: 14, scope: !2018, atomGroup: 8, atomRank: 2)
!2018 = distinct !DILexicalBlock(scope: !1951, file: !3, line: 600, column: 9)
!2019 = !DILocation(line: 0, scope: !2018)
!2020 = !DILocation(line: 600, column: 14, scope: !2018, atomGroup: 8, atomRank: 1)
!2021 = !DILocation(line: 602, column: 61, scope: !2022, atomGroup: 10, atomRank: 1)
!2022 = distinct !DILexicalBlock(scope: !2023, file: !3, line: 602, column: 13)
!2023 = distinct !DILexicalBlock(scope: !2018, file: !3, line: 600, column: 23)
!2024 = !DILocation(line: 608, column: 17, scope: !2025)
!2025 = distinct !DILexicalBlock(scope: !2026, file: !3, line: 608, column: 17)
!2026 = distinct !DILexicalBlock(scope: !2022, file: !3, line: 606, column: 16)
!2027 = !DILocation(line: 608, column: 65, scope: !2025, atomGroup: 14, atomRank: 2)
!2028 = !DILocation(line: 608, column: 65, scope: !2025, atomGroup: 14, atomRank: 1)
!2029 = !DILocation(line: 619, column: 61, scope: !2030, atomGroup: 20, atomRank: 1)
!2030 = distinct !DILexicalBlock(scope: !2031, file: !3, line: 619, column: 13)
!2031 = distinct !DILexicalBlock(scope: !2018, file: !3, line: 617, column: 12)
!2032 = !DILocation(line: 628, column: 14, scope: !2033, atomGroup: 25, atomRank: 2)
!2033 = distinct !DILexicalBlock(scope: !1951, file: !3, line: 628, column: 9)
!2034 = !DILocation(line: 628, column: 14, scope: !2033, atomGroup: 25, atomRank: 1)
!2035 = !DILocation(line: 629, column: 15, scope: !2036, atomGroup: 26, atomRank: 1)
!2036 = distinct !DILexicalBlock(scope: !2033, file: !3, line: 628, column: 20)
!2037 = !DILocation(line: 630, column: 5, scope: !2036)
!2038 = !DILocation(line: 631, column: 16, scope: !2039, atomGroup: 27, atomRank: 2)
!2039 = distinct !DILexicalBlock(scope: !1951, file: !3, line: 631, column: 9)
!2040 = !DILocation(line: 631, column: 16, scope: !2039, atomGroup: 27, atomRank: 1)
!2041 = !DILocation(line: 632, column: 17, scope: !2042, atomGroup: 28, atomRank: 1)
!2042 = distinct !DILexicalBlock(scope: !2039, file: !3, line: 631, column: 22)
!2043 = !DILocation(line: 633, column: 5, scope: !2042)
!2044 = !DILocation(line: 635, column: 1, scope: !1951)
!2045 = !DILocation(line: 635, column: 1, scope: !1951, atomGroup: 30, atomRank: 1)
!2046 = !DISubprogram(name: "BtlStage_FindZoneNear", scope: !3, file: !3, line: 49, type: !2047, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2047 = !DISubroutineType(types: !2048)
!2048 = !{!6, !6, !9}
!2049 = !DISubprogram(name: "StgCol_TraceSphere", scope: !3, file: !3, line: 48, type: !2050, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2050 = !DISubroutineType(types: !2051)
!2051 = !{!6, !6, !920, !9, !1954, !920}
!2052 = distinct !DISubprogram(name: "BtlCam_GetDefaultView", scope: !3, file: !3, line: 638, type: !851, scopeLine: 638, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, keyInstructions: true)
!2053 = !DILocation(line: 639, column: 9, scope: !2054)
!2054 = distinct !DILexicalBlock(scope: !2052, file: !3, line: 639, column: 9)
!2055 = !DILocation(line: 639, column: 26, scope: !2054, atomGroup: 1, atomRank: 2)
!2056 = !DILocation(line: 639, column: 26, scope: !2054, atomGroup: 1, atomRank: 1)
!2057 = !DILocation(line: 640, column: 13, scope: !2058)
!2058 = distinct !DILexicalBlock(scope: !2059, file: !3, line: 640, column: 13)
!2059 = distinct !DILexicalBlock(scope: !2054, file: !3, line: 639, column: 32)
!2060 = !DILocation(line: 640, column: 38, scope: !2058, atomGroup: 2, atomRank: 2)
!2061 = !DILocation(line: 640, column: 38, scope: !2058, atomGroup: 2, atomRank: 1)
!2062 = !DILocation(line: 641, column: 20, scope: !2063)
!2063 = distinct !DILexicalBlock(scope: !2058, file: !3, line: 640, column: 44)
!2064 = !DILocation(line: 641, column: 45, scope: !2063, atomGroup: 4, atomRank: 2)
!2065 = !DILocation(line: 641, column: 20, scope: !2063, atomGroup: 4, atomRank: 1)
!2066 = !DILocation(line: 641, column: 13, scope: !2063, atomGroup: 3, atomRank: 1)
!2067 = !DILocation(line: 645, column: 9, scope: !2068)
!2068 = distinct !DILexicalBlock(scope: !2052, file: !3, line: 645, column: 9)
!2069 = !DILocation(line: 645, column: 33, scope: !2068, atomGroup: 6, atomRank: 2)
!2070 = !DILocation(line: 645, column: 33, scope: !2068, atomGroup: 6, atomRank: 1)
!2071 = !DILocation(line: 646, column: 16, scope: !2072, atomGroup: 7, atomRank: 2)
!2072 = distinct !DILexicalBlock(scope: !2068, file: !3, line: 645, column: 39)
!2073 = !DILocation(line: 646, column: 9, scope: !2072, atomGroup: 7, atomRank: 1)
!2074 = !DILocation(line: 0, scope: !2052)
!2075 = !DILocation(line: 649, column: 1, scope: !2052, atomGroup: 9, atomRank: 1)
!2076 = !DISubprogram(name: "Battle_GetMode", scope: !850, file: !850, line: 270, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2077 = !DISubprogram(name: "BattleSide_GetControl", scope: !3, file: !3, line: 44, type: !954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2078 = !DISubprogram(name: "BattleReplay_IsActive", scope: !3, file: !3, line: 43, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2079 = !DISubprogram(name: "BtlCharApi_GetMgrUnk134", scope: !3, file: !3, line: 47, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2080 = distinct !DISubprogram(name: "BtlCam_GetPriorityView", scope: !3, file: !3, line: 668, type: !851, scopeLine: 668, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2081, keyInstructions: true)
!2081 = !{!2082, !2083, !2084, !2085, !2086}
!2082 = !DILocalVariable(name: "best", scope: !2080, file: !3, line: 669, type: !6)
!2083 = !DILocalVariable(name: "bestPri", scope: !2080, file: !3, line: 670, type: !6)
!2084 = !DILocalVariable(name: "count", scope: !2080, file: !3, line: 671, type: !6)
!2085 = !DILocalVariable(name: "i", scope: !2080, file: !3, line: 672, type: !6)
!2086 = !DILocalVariable(name: "pri", scope: !2087, file: !3, line: 675, type: !6)
!2087 = distinct !DILexicalBlock(scope: !2088, file: !3, line: 674, column: 29)
!2088 = distinct !DILexicalBlock(scope: !2080, file: !3, line: 674, column: 5)
!2089 = !DILocation(line: 0, scope: !2080)
!2090 = !DILocation(line: 675, column: 37, scope: !2087)
!2091 = !DILocation(line: 675, column: 37, scope: !2087, atomGroup: 7, atomRank: 2)
!2092 = !DILocation(line: 0, scope: !2087)
!2093 = !DILocation(line: 677, column: 21, scope: !2094, atomGroup: 8, atomRank: 2)
!2094 = distinct !DILexicalBlock(scope: !2087, file: !3, line: 677, column: 13)
!2095 = !DILocation(line: 677, column: 21, scope: !2094, atomGroup: 8, atomRank: 1)
!2096 = !DILocation(line: 675, column: 37, scope: !2087, atomGroup: 120, atomRank: 2)
!2097 = !DILocation(line: 677, column: 21, scope: !2094, atomGroup: 121, atomRank: 2)
!2098 = !DILocation(line: 677, column: 21, scope: !2094, atomGroup: 121, atomRank: 1)
!2099 = !DILocation(line: 685, column: 15, scope: !2100, atomGroup: 16, atomRank: 2)
!2100 = distinct !DILexicalBlock(scope: !2080, file: !3, line: 685, column: 9)
!2101 = !DILocation(line: 685, column: 15, scope: !2100, atomGroup: 16, atomRank: 1)
!2102 = !DILocation(line: 686, column: 21, scope: !2103, atomGroup: 17, atomRank: 2)
!2103 = distinct !DILexicalBlock(scope: !2104, file: !3, line: 686, column: 13)
!2104 = distinct !DILexicalBlock(scope: !2100, file: !3, line: 685, column: 21)
!2105 = !DILocation(line: 686, column: 21, scope: !2103, atomGroup: 17, atomRank: 1)
!2106 = !DILocation(line: 639, column: 9, scope: !2054, inlinedAt: !2107)
!2107 = distinct !DILocation(line: 687, column: 20, scope: !2108)
!2108 = distinct !DILexicalBlock(scope: !2103, file: !3, line: 686, column: 26)
!2109 = !DILocation(line: 639, column: 26, scope: !2054, inlinedAt: !2107, atomGroup: 1, atomRank: 2)
!2110 = !DILocation(line: 639, column: 26, scope: !2054, inlinedAt: !2107, atomGroup: 1, atomRank: 1)
!2111 = !DILocation(line: 640, column: 13, scope: !2058, inlinedAt: !2107)
!2112 = !DILocation(line: 640, column: 38, scope: !2058, inlinedAt: !2107, atomGroup: 2, atomRank: 2)
!2113 = !DILocation(line: 640, column: 38, scope: !2058, inlinedAt: !2107, atomGroup: 2, atomRank: 1)
!2114 = !DILocation(line: 641, column: 20, scope: !2063, inlinedAt: !2107)
!2115 = !DILocation(line: 641, column: 45, scope: !2063, inlinedAt: !2107, atomGroup: 4, atomRank: 2)
!2116 = !DILocation(line: 641, column: 20, scope: !2063, inlinedAt: !2107, atomGroup: 4, atomRank: 1)
!2117 = !DILocation(line: 641, column: 13, scope: !2063, inlinedAt: !2107, atomGroup: 3, atomRank: 1)
!2118 = !DILocation(line: 645, column: 9, scope: !2068, inlinedAt: !2107)
!2119 = !DILocation(line: 645, column: 33, scope: !2068, inlinedAt: !2107, atomGroup: 6, atomRank: 2)
!2120 = !DILocation(line: 645, column: 33, scope: !2068, inlinedAt: !2107, atomGroup: 6, atomRank: 1)
!2121 = !DILocation(line: 646, column: 16, scope: !2072, inlinedAt: !2107, atomGroup: 7, atomRank: 2)
!2122 = !DILocation(line: 646, column: 9, scope: !2072, inlinedAt: !2107, atomGroup: 7, atomRank: 1)
!2123 = !DILocation(line: 692, column: 1, scope: !2080, atomGroup: 21, atomRank: 1)
!2124 = !DISubprogram(name: "Port_StoryPiercingCamera", scope: !3, file: !3, line: 705, type: !2125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2125 = !DISubroutineType(types: !2126)
!2126 = !{!8, !920, !920}
!2127 = !DISubprogram(name: "Port_StoryApplyFixedCamera", scope: !3, file: !3, line: 711, type: !1935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2128 = !DISubprogram(name: "DemoCam_Update", scope: !922, file: !922, line: 101, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2129 = !DISubprogram(name: "Mtx_ProjectPoint", scope: !3, file: !3, line: 722, type: !2130, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2130 = !DISubroutineType(types: !2131)
!2131 = !{!6, !19, !415, !9}
!2132 = distinct !DISubprogram(name: "BtlCam_UpdateOverride", scope: !3, file: !3, line: 736, type: !851, scopeLine: 736, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2133, keyInstructions: true)
!2133 = !{!2134, !2135}
!2134 = !DILocalVariable(name: "ret", scope: !2132, file: !3, line: 737, type: !6)
!2135 = !DILocalVariable(name: "idx", scope: !2132, file: !3, line: 738, type: !6)
!2136 = distinct !DIAssignID()
!2137 = !DILocation(line: 0, scope: !543, inlinedAt: !2138)
!2138 = distinct !DILocation(line: 338, column: 5, scope: !853, inlinedAt: !2139)
!2139 = distinct !DILocation(line: 662, column: 13, scope: !1231, inlinedAt: !2140)
!2140 = distinct !DILocation(line: 769, column: 13, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2142, file: !3, line: 766, column: 23)
!2142 = distinct !DILexicalBlock(scope: !2143, file: !3, line: 766, column: 13)
!2143 = distinct !DILexicalBlock(scope: !2144, file: !3, line: 749, column: 12)
!2144 = distinct !DILexicalBlock(scope: !2132, file: !3, line: 740, column: 9)
!2145 = distinct !DIAssignID()
!2146 = distinct !DIAssignID()
!2147 = !DILocation(line: 0, scope: !543, inlinedAt: !2148)
!2148 = distinct !DILocation(line: 338, column: 5, scope: !853, inlinedAt: !2149)
!2149 = distinct !DILocation(line: 662, column: 13, scope: !1231, inlinedAt: !2150)
!2150 = distinct !DILocation(line: 748, column: 9, scope: !2151)
!2151 = distinct !DILexicalBlock(scope: !2144, file: !3, line: 740, column: 66)
!2152 = distinct !DIAssignID()
!2153 = !DILocation(line: 0, scope: !2132)
!2154 = !DILocation(line: 740, column: 10, scope: !2144)
!2155 = !DILocation(line: 740, column: 10, scope: !2144, atomGroup: 2, atomRank: 2)
!2156 = !DILocation(line: 740, column: 33, scope: !2144, atomGroup: 2, atomRank: 1)
!2157 = !DILocation(line: 740, column: 36, scope: !2144)
!2158 = !DILocation(line: 740, column: 60, scope: !2144, atomGroup: 3, atomRank: 2)
!2159 = !DILocation(line: 740, column: 33, scope: !2144, atomGroup: 3, atomRank: 1)
!2160 = !DILocation(line: 741, column: 15, scope: !2151, atomGroup: 4, atomRank: 2)
!2161 = !DILocation(line: 742, column: 17, scope: !2162, atomGroup: 5, atomRank: 2)
!2162 = distinct !DILexicalBlock(scope: !2151, file: !3, line: 742, column: 13)
!2163 = !DILocation(line: 742, column: 17, scope: !2162, atomGroup: 5, atomRank: 1)
!2164 = !DILocation(line: 639, column: 9, scope: !2054, inlinedAt: !2165)
!2165 = distinct !DILocation(line: 743, column: 19, scope: !2166)
!2166 = distinct !DILexicalBlock(scope: !2162, file: !3, line: 742, column: 22)
!2167 = !DILocation(line: 639, column: 26, scope: !2054, inlinedAt: !2165, atomGroup: 1, atomRank: 2)
!2168 = !DILocation(line: 639, column: 26, scope: !2054, inlinedAt: !2165, atomGroup: 1, atomRank: 1)
!2169 = !DILocation(line: 640, column: 13, scope: !2058, inlinedAt: !2165)
!2170 = !DILocation(line: 640, column: 38, scope: !2058, inlinedAt: !2165, atomGroup: 2, atomRank: 2)
!2171 = !DILocation(line: 640, column: 38, scope: !2058, inlinedAt: !2165, atomGroup: 2, atomRank: 1)
!2172 = !DILocation(line: 641, column: 20, scope: !2063, inlinedAt: !2165)
!2173 = !DILocation(line: 641, column: 45, scope: !2063, inlinedAt: !2165, atomGroup: 4, atomRank: 2)
!2174 = !DILocation(line: 641, column: 20, scope: !2063, inlinedAt: !2165, atomGroup: 4, atomRank: 1)
!2175 = !DILocation(line: 641, column: 13, scope: !2063, inlinedAt: !2165, atomGroup: 3, atomRank: 1)
!2176 = !DILocation(line: 645, column: 9, scope: !2068, inlinedAt: !2165)
!2177 = !DILocation(line: 645, column: 33, scope: !2068, inlinedAt: !2165, atomGroup: 6, atomRank: 2)
!2178 = !DILocation(line: 645, column: 33, scope: !2068, inlinedAt: !2165, atomGroup: 6, atomRank: 1)
!2179 = !DILocation(line: 646, column: 16, scope: !2072, inlinedAt: !2165, atomGroup: 7, atomRank: 2)
!2180 = !DILocation(line: 646, column: 9, scope: !2072, inlinedAt: !2165, atomGroup: 7, atomRank: 1)
!2181 = !DILocation(line: 0, scope: !2151)
!2182 = !DILocation(line: 0, scope: !1199, inlinedAt: !2183)
!2183 = distinct !DILocation(line: 745, column: 9, scope: !2151)
!2184 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !2183)
!2185 = !DILocation(line: 696, column: 30, scope: !1199, inlinedAt: !2183)
!2186 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !2183, atomGroup: 1, atomRank: 2)
!2187 = !DILocation(line: 696, column: 14, scope: !1199, inlinedAt: !2183)
!2188 = !DILocation(line: 696, column: 18, scope: !1199, inlinedAt: !2183, atomGroup: 1, atomRank: 1)
!2189 = !DILocation(line: 697, column: 20, scope: !1199, inlinedAt: !2183)
!2190 = !DILocation(line: 697, column: 29, scope: !1199, inlinedAt: !2183)
!2191 = !DILocation(line: 697, column: 17, scope: !1199, inlinedAt: !2183, atomGroup: 2, atomRank: 1)
!2192 = !DILocation(line: 747, column: 9, scope: !2151)
!2193 = !DILocation(line: 0, scope: !1235, inlinedAt: !2150)
!2194 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !2150)
!2195 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !2150, atomGroup: 1, atomRank: 2)
!2196 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !2150, atomGroup: 1, atomRank: 1)
!2197 = !DILocation(line: 654, column: 44, scope: !1233, inlinedAt: !2150)
!2198 = !DILocation(line: 654, column: 53, scope: !1233, inlinedAt: !2150)
!2199 = !DILocation(line: 654, column: 53, scope: !1233, inlinedAt: !2150, atomGroup: 2, atomRank: 2)
!2200 = !DILocation(line: 0, scope: !1233, inlinedAt: !2150)
!2201 = !DILocation(line: 656, column: 28, scope: !1232, inlinedAt: !2150)
!2202 = !DILocation(line: 656, column: 19, scope: !1232, inlinedAt: !2150, atomGroup: 3, atomRank: 2)
!2203 = !DILocation(line: 656, column: 19, scope: !1232, inlinedAt: !2150, atomGroup: 3, atomRank: 1)
!2204 = !DILocation(line: 0, scope: !1357, inlinedAt: !2150)
!2205 = !DILocation(line: 0, scope: !780, inlinedAt: !2206)
!2206 = distinct !DILocation(line: 660, column: 17, scope: !1925, inlinedAt: !2150)
!2207 = !DILocation(line: 0, scope: !789, inlinedAt: !2206)
!2208 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !2209, atomGroup: 105, atomRank: 1)
!2209 = distinct !DILocation(line: 0, scope: !1357, inlinedAt: !2150)
!2210 = !DILocation(line: 662, column: 30, scope: !1231, inlinedAt: !2150)
!2211 = !DILocation(line: 662, column: 39, scope: !1231, inlinedAt: !2150)
!2212 = !DILocation(line: 0, scope: !853, inlinedAt: !2149)
!2213 = !DILocation(line: 338, column: 59, scope: !853, inlinedAt: !2149)
!2214 = !DILocation(line: 338, column: 79, scope: !853, inlinedAt: !2149)
!2215 = !DILocation(line: 338, column: 91, scope: !853, inlinedAt: !2149)
!2216 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !2148)
!2217 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !2148)
!2218 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !2148)
!2219 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !2148, atomGroup: 1, atomRank: 2)
!2220 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !2148, atomGroup: 1, atomRank: 1)
!2221 = distinct !DIAssignID()
!2222 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !2148)
!2223 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !2148, atomGroup: 2, atomRank: 2)
!2224 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !2148)
!2225 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !2148, atomGroup: 2, atomRank: 1)
!2226 = distinct !DIAssignID()
!2227 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !2148)
!2228 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !2148, atomGroup: 3, atomRank: 2)
!2229 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !2148)
!2230 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !2148, atomGroup: 3, atomRank: 1)
!2231 = distinct !DIAssignID()
!2232 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !2148)
!2233 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !2148, atomGroup: 4, atomRank: 1)
!2234 = distinct !DIAssignID()
!2235 = !DILocation(line: 219, column: 10, scope: !543, inlinedAt: !2148)
!2236 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !2148, atomGroup: 5, atomRank: 1)
!2237 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !2148)
!2238 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !2148)
!2239 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !2148)
!2240 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !2148)
!2241 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !2148)
!2242 = !DILocation(line: 339, column: 5, scope: !853, inlinedAt: !2149)
!2243 = !DILocation(line: 0, scope: !586, inlinedAt: !2244)
!2244 = distinct !DILocation(line: 341, column: 9, scope: !897, inlinedAt: !2149)
!2245 = !DILocation(line: 663, column: 9, scope: !1231, inlinedAt: !2150)
!2246 = !DILocation(line: 750, column: 15, scope: !2143, atomGroup: 8, atomRank: 2)
!2247 = !DILocation(line: 755, column: 17, scope: !2248)
!2248 = distinct !DILexicalBlock(scope: !2249, file: !3, line: 755, column: 17)
!2249 = distinct !DILexicalBlock(scope: !2143, file: !3, line: 752, column: 9)
!2250 = !DILocation(line: 755, column: 17, scope: !2248, atomGroup: 9, atomRank: 2)
!2251 = !DILocation(line: 762, column: 17, scope: !2252, atomGroup: 11, atomRank: 2)
!2252 = distinct !DILexicalBlock(scope: !2143, file: !3, line: 762, column: 13)
!2253 = !DILocation(line: 762, column: 17, scope: !2252, atomGroup: 11, atomRank: 1)
!2254 = !DILocation(line: 763, column: 19, scope: !2255, atomGroup: 12, atomRank: 2)
!2255 = distinct !DILexicalBlock(scope: !2252, file: !3, line: 762, column: 22)
!2256 = !DILocation(line: 766, column: 17, scope: !2142, atomGroup: 13, atomRank: 2)
!2257 = !DILocation(line: 766, column: 17, scope: !2142, atomGroup: 13, atomRank: 1)
!2258 = !DILocation(line: 0, scope: !1199, inlinedAt: !2259)
!2259 = distinct !DILocation(line: 767, column: 13, scope: !2141)
!2260 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !2259)
!2261 = !DILocation(line: 696, column: 30, scope: !1199, inlinedAt: !2259)
!2262 = !DILocation(line: 696, column: 21, scope: !1199, inlinedAt: !2259, atomGroup: 1, atomRank: 2)
!2263 = !DILocation(line: 696, column: 14, scope: !1199, inlinedAt: !2259)
!2264 = !DILocation(line: 696, column: 18, scope: !1199, inlinedAt: !2259, atomGroup: 1, atomRank: 1)
!2265 = !DILocation(line: 697, column: 20, scope: !1199, inlinedAt: !2259)
!2266 = !DILocation(line: 697, column: 29, scope: !1199, inlinedAt: !2259)
!2267 = !DILocation(line: 697, column: 17, scope: !1199, inlinedAt: !2259, atomGroup: 2, atomRank: 1)
!2268 = !DILocation(line: 0, scope: !1235, inlinedAt: !2140)
!2269 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !2140)
!2270 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !2140, atomGroup: 1, atomRank: 2)
!2271 = !DILocation(line: 653, column: 9, scope: !1234, inlinedAt: !2140, atomGroup: 1, atomRank: 1)
!2272 = !DILocation(line: 654, column: 44, scope: !1233, inlinedAt: !2140)
!2273 = !DILocation(line: 654, column: 53, scope: !1233, inlinedAt: !2140)
!2274 = !DILocation(line: 654, column: 53, scope: !1233, inlinedAt: !2140, atomGroup: 2, atomRank: 2)
!2275 = !DILocation(line: 0, scope: !1233, inlinedAt: !2140)
!2276 = !DILocation(line: 656, column: 28, scope: !1232, inlinedAt: !2140)
!2277 = !DILocation(line: 656, column: 19, scope: !1232, inlinedAt: !2140, atomGroup: 3, atomRank: 2)
!2278 = !DILocation(line: 656, column: 19, scope: !1232, inlinedAt: !2140, atomGroup: 3, atomRank: 1)
!2279 = !DILocation(line: 0, scope: !1357, inlinedAt: !2140)
!2280 = !DILocation(line: 0, scope: !780, inlinedAt: !2281)
!2281 = distinct !DILocation(line: 660, column: 17, scope: !1925, inlinedAt: !2140)
!2282 = !DILocation(line: 0, scope: !789, inlinedAt: !2281)
!2283 = !DILocation(line: 313, column: 18, scope: !780, inlinedAt: !2284, atomGroup: 105, atomRank: 1)
!2284 = distinct !DILocation(line: 0, scope: !1357, inlinedAt: !2140)
!2285 = !DILocation(line: 662, column: 30, scope: !1231, inlinedAt: !2140)
!2286 = !DILocation(line: 662, column: 39, scope: !1231, inlinedAt: !2140)
!2287 = !DILocation(line: 0, scope: !853, inlinedAt: !2139)
!2288 = !DILocation(line: 338, column: 59, scope: !853, inlinedAt: !2139)
!2289 = !DILocation(line: 338, column: 79, scope: !853, inlinedAt: !2139)
!2290 = !DILocation(line: 338, column: 91, scope: !853, inlinedAt: !2139)
!2291 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !2138)
!2292 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !2138)
!2293 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !2138)
!2294 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !2138, atomGroup: 1, atomRank: 2)
!2295 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !2138, atomGroup: 1, atomRank: 1)
!2296 = distinct !DIAssignID()
!2297 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !2138)
!2298 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !2138, atomGroup: 2, atomRank: 2)
!2299 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !2138)
!2300 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !2138, atomGroup: 2, atomRank: 1)
!2301 = distinct !DIAssignID()
!2302 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !2138)
!2303 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !2138, atomGroup: 3, atomRank: 2)
!2304 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !2138)
!2305 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !2138, atomGroup: 3, atomRank: 1)
!2306 = distinct !DIAssignID()
!2307 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !2138)
!2308 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !2138, atomGroup: 4, atomRank: 1)
!2309 = distinct !DIAssignID()
!2310 = !DILocation(line: 219, column: 10, scope: !543, inlinedAt: !2138)
!2311 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !2138, atomGroup: 5, atomRank: 1)
!2312 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !2138)
!2313 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !2138)
!2314 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !2138)
!2315 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !2138)
!2316 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !2138)
!2317 = !DILocation(line: 339, column: 5, scope: !853, inlinedAt: !2139)
!2318 = !DILocation(line: 0, scope: !586, inlinedAt: !2319)
!2319 = distinct !DILocation(line: 341, column: 9, scope: !897, inlinedAt: !2139)
!2320 = !DILocation(line: 663, column: 9, scope: !1231, inlinedAt: !2140)
!2321 = !DILocation(line: 228, column: 30, scope: !586, inlinedAt: !2322)
!2322 = !DILocation(line: 341, column: 9, scope: !897, inlinedAt: !2323)
!2323 = !DILocation(line: 662, column: 13, scope: !1231, inlinedAt: !2324)
!2324 = !DILocation(line: 0, scope: !2144)
!2325 = !DILocation(line: 228, column: 5, scope: !586, inlinedAt: !2322)
!2326 = !DILocation(line: 229, column: 28, scope: !586, inlinedAt: !2322)
!2327 = !DILocation(line: 229, column: 5, scope: !586, inlinedAt: !2322)
!2328 = !DILocation(line: 231, column: 9, scope: !601, inlinedAt: !2322)
!2329 = !DILocation(line: 233, column: 17, scope: !586, inlinedAt: !2322, atomGroup: 126, atomRank: 1)
!2330 = !DILocation(line: 775, column: 50, scope: !2331)
!2331 = distinct !DILexicalBlock(scope: !2132, file: !3, line: 775, column: 5)
!2332 = !DILocation(line: 777, column: 9, scope: !2333)
!2333 = distinct !DILexicalBlock(scope: !2132, file: !3, line: 777, column: 9)
!2334 = !DILocation(line: 777, column: 28, scope: !2333, atomGroup: 15, atomRank: 2)
!2335 = !DILocation(line: 777, column: 28, scope: !2333, atomGroup: 15, atomRank: 1)
!2336 = !DILocation(line: 778, column: 9, scope: !2337)
!2337 = distinct !DILexicalBlock(scope: !2333, file: !3, line: 777, column: 34)
!2338 = !DILocation(line: 780, column: 5, scope: !2337)
!2339 = !DILocation(line: 781, column: 5, scope: !2132, atomGroup: 18, atomRank: 1)
!2340 = !DISubprogram(name: "Port_NetView", scope: !3, file: !3, line: 717, type: !1935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2341 = !DISubprogram(name: "DemoCam_IsActive", scope: !922, file: !922, line: 106, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2342 = distinct !DISubprogram(name: "DbgCam_Init", scope: !3, file: !3, line: 785, type: !801, scopeLine: 785, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, keyInstructions: true)
!2343 = !DILocation(line: 786, column: 5, scope: !2342)
!2344 = !DILocation(line: 787, column: 5, scope: !2342)
!2345 = !DILocation(line: 788, column: 1, scope: !2342, atomGroup: 1, atomRank: 1)
!2346 = distinct !DISubprogram(name: "DbgCam_Update", scope: !3, file: !3, line: 791, type: !2347, scopeLine: 791, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2349, keyInstructions: true)
!2347 = !DISubroutineType(types: !2348)
!2348 = !{null, !185, !9, !9, !6, !81}
!2349 = !{!2350, !2351, !2352, !2353, !2354, !2355, !2356, !2357, !2358, !2412, !2413, !2414, !2415}
!2350 = !DILocalVariable(name: "view", arg: 1, scope: !2346, file: !3, line: 791, type: !185)
!2351 = !DILocalVariable(name: "pos", arg: 2, scope: !2346, file: !3, line: 791, type: !9)
!2352 = !DILocalVariable(name: "rot", arg: 3, scope: !2346, file: !3, line: 791, type: !9)
!2353 = !DILocalVariable(name: "pad", arg: 4, scope: !2346, file: !3, line: 791, type: !6)
!2354 = !DILocalVariable(name: "speed", arg: 5, scope: !2346, file: !3, line: 791, type: !81)
!2355 = !DILocalVariable(name: "axes", scope: !2346, file: !3, line: 792, type: !60)
!2356 = !DILocalVariable(name: "move", scope: !2346, file: !3, line: 793, type: !10)
!2357 = !DILocalVariable(name: "tmp", scope: !2346, file: !3, line: 794, type: !10)
!2358 = !DILocalVariable(name: "p", scope: !2346, file: !3, line: 795, type: !2359)
!2359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2360, size: 32)
!2360 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !2361, line: 129, baseType: !2362)
!2361 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!2362 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !2361, line: 93, size: 3584, align: 128, elements: !2363)
!2363 = !{!2364, !2368, !2369, !2370, !2371, !2372, !2373, !2377, !2378, !2379, !2381, !2382, !2383, !2384, !2385, !2386, !2387, !2388, !2389, !2390, !2391, !2392, !2393, !2397, !2398, !2399, !2400, !2401, !2402, !2403, !2404, !2405, !2406, !2407, !2408}
!2364 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !2362, file: !2361, line: 94, baseType: !2365, size: 2048)
!2365 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 2048, elements: !2366)
!2366 = !{!2367}
!2367 = !DISubrange(count: 256)
!2368 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !2362, file: !2361, line: 95, baseType: !6, size: 32, offset: 2048)
!2369 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2362, file: !2361, line: 96, baseType: !6, size: 32, offset: 2080)
!2370 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !2362, file: !2361, line: 97, baseType: !6, size: 32, offset: 2112)
!2371 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !2362, file: !2361, line: 98, baseType: !1645, size: 32, offset: 2144)
!2372 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !2362, file: !2361, line: 99, baseType: !6, size: 32, offset: 2176)
!2373 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !2362, file: !2361, line: 100, baseType: !2374, size: 144, offset: 2208)
!2374 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 144, elements: !2375)
!2375 = !{!2376}
!2376 = !DISubrange(count: 18)
!2377 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !2362, file: !2361, line: 101, baseType: !6, size: 32, offset: 2368)
!2378 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !2362, file: !2361, line: 102, baseType: !1695, size: 16, offset: 2400)
!2379 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !2362, file: !2361, line: 103, baseType: !2380, size: 16, offset: 2416)
!2380 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 16, elements: !117)
!2381 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !2362, file: !2361, line: 104, baseType: !1756, size: 64, offset: 2432)
!2382 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !2362, file: !2361, line: 105, baseType: !1756, size: 64, offset: 2496)
!2383 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !2362, file: !2361, line: 106, baseType: !6, size: 32, offset: 2560)
!2384 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !2362, file: !2361, line: 107, baseType: !6, size: 32, offset: 2592)
!2385 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !2362, file: !2361, line: 108, baseType: !38, size: 32, offset: 2624)
!2386 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !2362, file: !2361, line: 109, baseType: !38, size: 32, offset: 2656)
!2387 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !2362, file: !2361, line: 110, baseType: !38, size: 32, offset: 2688)
!2388 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !2362, file: !2361, line: 111, baseType: !38, size: 32, offset: 2720)
!2389 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !2362, file: !2361, line: 112, baseType: !6, size: 32, offset: 2752)
!2390 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !2362, file: !2361, line: 113, baseType: !38, size: 32, offset: 2784)
!2391 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !2362, file: !2361, line: 114, baseType: !81, size: 32, offset: 2816)
!2392 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !2362, file: !2361, line: 115, baseType: !6, size: 32, offset: 2848)
!2393 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !2362, file: !2361, line: 116, baseType: !2394, size: 192, offset: 2880)
!2394 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 192, elements: !2395)
!2395 = !{!2396}
!2396 = !DISubrange(count: 24)
!2397 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !2362, file: !2361, line: 117, baseType: !6, size: 32, offset: 3072)
!2398 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !2362, file: !2361, line: 118, baseType: !6, size: 32, offset: 3104)
!2399 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !2362, file: !2361, line: 119, baseType: !38, size: 32, offset: 3136)
!2400 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !2362, file: !2361, line: 120, baseType: !38, size: 32, offset: 3168)
!2401 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !2362, file: !2361, line: 121, baseType: !38, size: 32, offset: 3200)
!2402 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !2362, file: !2361, line: 122, baseType: !6, size: 32, offset: 3232)
!2403 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !2362, file: !2361, line: 123, baseType: !38, size: 32, offset: 3264)
!2404 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !2362, file: !2361, line: 124, baseType: !6, size: 32, offset: 3296)
!2405 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !2362, file: !2361, line: 125, baseType: !6, size: 32, offset: 3328)
!2406 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !2362, file: !2361, line: 126, baseType: !1756, size: 64, offset: 3360)
!2407 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !2362, file: !2361, line: 127, baseType: !1756, size: 64, offset: 3424)
!2408 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !2362, file: !2361, line: 128, baseType: !2409, size: 96, offset: 3488)
!2409 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 96, elements: !2410)
!2410 = !{!2411}
!2411 = !DISubrange(count: 12)
!2412 = !DILocalVariable(name: "x", scope: !2346, file: !3, line: 796, type: !81)
!2413 = !DILocalVariable(name: "y", scope: !2346, file: !3, line: 797, type: !81)
!2414 = !DILocalVariable(name: "z", scope: !2346, file: !3, line: 798, type: !81)
!2415 = !DILocalVariable(name: "pan", scope: !2346, file: !3, line: 799, type: !6)
!2416 = distinct !DIAssignID()
!2417 = !DILocation(line: 0, scope: !543, inlinedAt: !2418)
!2418 = distinct !DILocation(line: 851, column: 5, scope: !2346)
!2419 = distinct !DIAssignID()
!2420 = distinct !DIAssignID()
!2421 = !DILocation(line: 0, scope: !2346)
!2422 = distinct !DIAssignID()
!2423 = distinct !DIAssignID()
!2424 = !DILocation(line: 792, column: 5, scope: !2346)
!2425 = !DILocation(line: 793, column: 5, scope: !2346)
!2426 = !DILocation(line: 794, column: 5, scope: !2346)
!2427 = !DILocation(line: 795, column: 31, scope: !2346)
!2428 = !DILocation(line: 795, column: 31, scope: !2346, atomGroup: 1, atomRank: 3)
!2429 = !DILocation(line: 795, column: 30, scope: !2346, atomGroup: 1, atomRank: 2)
!2430 = !DILocation(line: 801, column: 14, scope: !2431, atomGroup: 5, atomRank: 2)
!2431 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 801, column: 9)
!2432 = !DILocation(line: 801, column: 14, scope: !2431, atomGroup: 5, atomRank: 1)
!2433 = !DILocation(line: 805, column: 12, scope: !2434)
!2434 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 805, column: 9)
!2435 = !DILocation(line: 805, column: 21, scope: !2434, atomGroup: 8, atomRank: 1)
!2436 = !DILocation(line: 808, column: 12, scope: !2437)
!2437 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 808, column: 9)
!2438 = !DILocation(line: 808, column: 9, scope: !2437)
!2439 = !DILocation(line: 808, column: 40, scope: !2437, atomGroup: 10, atomRank: 1)
!2440 = !DILocation(line: 811, column: 9, scope: !2441)
!2441 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 811, column: 9)
!2442 = !DILocation(line: 811, column: 40, scope: !2441, atomGroup: 13, atomRank: 1)
!2443 = !DILocation(line: 814, column: 9, scope: !2444)
!2444 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 814, column: 9)
!2445 = !DILocation(line: 814, column: 41, scope: !2444, atomGroup: 16, atomRank: 1)
!2446 = !DILocation(line: 817, column: 9, scope: !2447)
!2447 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 817, column: 9)
!2448 = !DILocation(line: 817, column: 23, scope: !2447, atomGroup: 19, atomRank: 2)
!2449 = !DILocation(line: 817, column: 23, scope: !2447, atomGroup: 19, atomRank: 1)
!2450 = !DILocation(line: 822, column: 5, scope: !2451)
!2451 = distinct !DILexicalBlock(scope: !2447, file: !3, line: 817, column: 29)
!2452 = !DILocation(line: 823, column: 5, scope: !2346)
!2453 = !DILocation(line: 824, column: 5, scope: !2346)
!2454 = !DILocation(line: 825, column: 33, scope: !2346)
!2455 = !DILocation(line: 825, column: 5, scope: !2346)
!2456 = !DILocation(line: 826, column: 9, scope: !2457, atomGroup: 24, atomRank: 2)
!2457 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 826, column: 9)
!2458 = !DILocation(line: 826, column: 9, scope: !2457, atomGroup: 24, atomRank: 1)
!2459 = !DILocation(line: 827, column: 63, scope: !2460)
!2460 = distinct !DILexicalBlock(scope: !2457, file: !3, line: 826, column: 14)
!2461 = !DILocation(line: 827, column: 9, scope: !2460)
!2462 = !DILocation(line: 828, column: 9, scope: !2460)
!2463 = !DILocation(line: 829, column: 50, scope: !2460)
!2464 = !DILocation(line: 829, column: 63, scope: !2460)
!2465 = !DILocation(line: 829, column: 9, scope: !2460)
!2466 = !DILocation(line: 830, column: 9, scope: !2460)
!2467 = !DILocation(line: 832, column: 46, scope: !2346)
!2468 = !DILocation(line: 832, column: 57, scope: !2346)
!2469 = !DILocation(line: 832, column: 60, scope: !2346)
!2470 = !DILocation(line: 832, column: 5, scope: !2346)
!2471 = !DILocation(line: 833, column: 5, scope: !2346)
!2472 = !DILocation(line: 834, column: 5, scope: !2346)
!2473 = !DILocation(line: 835, column: 9, scope: !2474, atomGroup: 25, atomRank: 1)
!2474 = distinct !DILexicalBlock(scope: !2346, file: !3, line: 835, column: 9)
!2475 = !DILocation(line: 836, column: 21, scope: !2476)
!2476 = distinct !DILexicalBlock(scope: !2474, file: !3, line: 835, column: 15)
!2477 = !DILocation(line: 836, column: 16, scope: !2476)
!2478 = !DILocation(line: 836, column: 16, scope: !2476, atomGroup: 26, atomRank: 2)
!2479 = !DILocation(line: 836, column: 16, scope: !2476, atomGroup: 26, atomRank: 1)
!2480 = !DILocation(line: 837, column: 21, scope: !2476)
!2481 = !DILocation(line: 837, column: 14, scope: !2476)
!2482 = !DILocation(line: 837, column: 16, scope: !2476)
!2483 = !DILocation(line: 837, column: 16, scope: !2476, atomGroup: 27, atomRank: 2)
!2484 = !DILocation(line: 837, column: 16, scope: !2476, atomGroup: 27, atomRank: 1)
!2485 = !DILocation(line: 838, column: 20, scope: !2486, atomGroup: 28, atomRank: 2)
!2486 = distinct !DILexicalBlock(scope: !2476, file: !3, line: 838, column: 13)
!2487 = !DILocation(line: 838, column: 20, scope: !2486, atomGroup: 28, atomRank: 1)
!2488 = !DILocation(line: 841, column: 20, scope: !2489, atomGroup: 30, atomRank: 2)
!2489 = distinct !DILexicalBlock(scope: !2476, file: !3, line: 841, column: 13)
!2490 = !DILocation(line: 841, column: 20, scope: !2489, atomGroup: 30, atomRank: 1)
!2491 = !DILocation(line: 0, scope: !2476)
!2492 = !DILocation(line: 844, column: 20, scope: !2493, atomGroup: 32, atomRank: 2)
!2493 = distinct !DILexicalBlock(scope: !2476, file: !3, line: 844, column: 13)
!2494 = !DILocation(line: 844, column: 20, scope: !2493, atomGroup: 32, atomRank: 1)
!2495 = !DILocation(line: 847, column: 20, scope: !2496, atomGroup: 34, atomRank: 2)
!2496 = distinct !DILexicalBlock(scope: !2476, file: !3, line: 847, column: 13)
!2497 = !DILocation(line: 212, column: 5, scope: !543, inlinedAt: !2418)
!2498 = !DILocation(line: 847, column: 20, scope: !2496, atomGroup: 34, atomRank: 1)
!2499 = !DILocation(line: 213, column: 5, scope: !543, inlinedAt: !2418)
!2500 = !DILocation(line: 215, column: 21, scope: !543, inlinedAt: !2418)
!2501 = !DILocation(line: 215, column: 15, scope: !543, inlinedAt: !2418, atomGroup: 1, atomRank: 2)
!2502 = !DILocation(line: 215, column: 13, scope: !543, inlinedAt: !2418, atomGroup: 1, atomRank: 1)
!2503 = distinct !DIAssignID()
!2504 = !DILocation(line: 216, column: 21, scope: !543, inlinedAt: !2418)
!2505 = !DILocation(line: 216, column: 15, scope: !543, inlinedAt: !2418, atomGroup: 2, atomRank: 2)
!2506 = !DILocation(line: 216, column: 11, scope: !543, inlinedAt: !2418)
!2507 = !DILocation(line: 216, column: 13, scope: !543, inlinedAt: !2418, atomGroup: 2, atomRank: 1)
!2508 = distinct !DIAssignID()
!2509 = !DILocation(line: 217, column: 21, scope: !543, inlinedAt: !2418)
!2510 = !DILocation(line: 217, column: 15, scope: !543, inlinedAt: !2418, atomGroup: 3, atomRank: 2)
!2511 = !DILocation(line: 217, column: 11, scope: !543, inlinedAt: !2418)
!2512 = !DILocation(line: 217, column: 13, scope: !543, inlinedAt: !2418, atomGroup: 3, atomRank: 1)
!2513 = distinct !DIAssignID()
!2514 = !DILocation(line: 218, column: 11, scope: !543, inlinedAt: !2418)
!2515 = !DILocation(line: 218, column: 13, scope: !543, inlinedAt: !2418, atomGroup: 4, atomRank: 1)
!2516 = distinct !DIAssignID()
!2517 = !DILocation(line: 219, column: 10, scope: !543, inlinedAt: !2418)
!2518 = !DILocation(line: 219, column: 12, scope: !543, inlinedAt: !2418, atomGroup: 5, atomRank: 1)
!2519 = !DILocation(line: 220, column: 5, scope: !543, inlinedAt: !2418)
!2520 = !DILocation(line: 221, column: 5, scope: !543, inlinedAt: !2418)
!2521 = !DILocation(line: 222, column: 5, scope: !543, inlinedAt: !2418)
!2522 = !DILocation(line: 223, column: 5, scope: !543, inlinedAt: !2418)
!2523 = !DILocation(line: 224, column: 1, scope: !543, inlinedAt: !2418)
!2524 = !DILocation(line: 852, column: 5, scope: !2346)
!2525 = !DILocation(line: 0, scope: !586, inlinedAt: !2526)
!2526 = distinct !DILocation(line: 853, column: 5, scope: !2346)
!2527 = !DILocation(line: 228, column: 30, scope: !586, inlinedAt: !2526)
!2528 = !DILocation(line: 228, column: 5, scope: !586, inlinedAt: !2526)
!2529 = !DILocation(line: 229, column: 28, scope: !586, inlinedAt: !2526)
!2530 = !DILocation(line: 229, column: 5, scope: !586, inlinedAt: !2526)
!2531 = !DILocation(line: 231, column: 9, scope: !601, inlinedAt: !2526)
!2532 = !DILocation(line: 233, column: 19, scope: !586, inlinedAt: !2526, atomGroup: 2, atomRank: 2)
!2533 = !DILocation(line: 233, column: 17, scope: !586, inlinedAt: !2526, atomGroup: 2, atomRank: 1)
!2534 = !DILocation(line: 854, column: 1, scope: !2346)
!2535 = !DILocation(line: 854, column: 1, scope: !2346, atomGroup: 36, atomRank: 1)
!2536 = !DISubprogram(name: "Mtx_InverseRT", scope: !3, file: !3, line: 31, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2537 = !DISubprogram(name: "Vec4_Scale", scope: !3, file: !3, line: 24, type: !2538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2538 = !DISubroutineType(types: !2539)
!2539 = !{null, !9, !9, !81}
!2540 = !DISubprogram(name: "Vec4_Add", scope: !3, file: !3, line: 23, type: !2541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2541 = !DISubroutineType(types: !2542)
!2542 = !{null, !9, !9, !9}
!2543 = distinct !DISubprogram(name: "DbgCam_SetLocked", scope: !3, file: !3, line: 857, type: !45, scopeLine: 857, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2544, keyInstructions: true)
!2544 = !{!2545}
!2545 = !DILocalVariable(name: "locked", arg: 1, scope: !2543, file: !3, line: 857, type: !6)
!2546 = !DILocation(line: 0, scope: !2543)
!2547 = !DILocation(line: 858, column: 19, scope: !2543, atomGroup: 1, atomRank: 1)
!2548 = !DILocation(line: 859, column: 1, scope: !2543, atomGroup: 2, atomRank: 1)
!2549 = distinct !DISubprogram(name: "CamShake_Add", scope: !3, file: !3, line: 862, type: !2550, scopeLine: 862, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2559, keyInstructions: true)
!2550 = !DISubroutineType(types: !2551)
!2551 = !{null, !2552, !81, !81}
!2552 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2553, size: 64)
!2553 = !DIDerivedType(tag: DW_TAG_typedef, name: "CamShake", file: !52, line: 122, baseType: !2554)
!2554 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CamShake", file: !52, line: 119, size: 256, elements: !2555)
!2555 = !{!2556, !2558}
!2556 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !2554, file: !52, line: 120, baseType: !2557, size: 128)
!2557 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 128, elements: !148)
!2558 = !DIDerivedType(tag: DW_TAG_member, name: "strength", scope: !2554, file: !52, line: 121, baseType: !2557, size: 128, offset: 128)
!2559 = !{!2560, !2561, !2562, !2563}
!2560 = !DILocalVariable(name: "shake", arg: 1, scope: !2549, file: !3, line: 862, type: !2552)
!2561 = !DILocalVariable(name: "strength", arg: 2, scope: !2549, file: !3, line: 862, type: !81)
!2562 = !DILocalVariable(name: "time", arg: 3, scope: !2549, file: !3, line: 862, type: !81)
!2563 = !DILocalVariable(name: "i", scope: !2549, file: !3, line: 863, type: !6)
!2564 = !DILocation(line: 0, scope: !2549)
!2565 = !DILocation(line: 866, column: 13, scope: !2566)
!2566 = distinct !DILexicalBlock(scope: !2567, file: !3, line: 866, column: 13)
!2567 = distinct !DILexicalBlock(scope: !2568, file: !3, line: 865, column: 29)
!2568 = distinct !DILexicalBlock(scope: !2549, file: !3, line: 865, column: 5)
!2569 = !DILocation(line: 866, column: 28, scope: !2566, atomGroup: 192, atomRank: 2)
!2570 = !DILocation(line: 866, column: 36, scope: !2566, atomGroup: 192, atomRank: 1)
!2571 = !DILocation(line: 866, column: 39, scope: !2566)
!2572 = !DILocation(line: 866, column: 58, scope: !2566, atomGroup: 193, atomRank: 2)
!2573 = !DILocation(line: 866, column: 36, scope: !2566, atomGroup: 193, atomRank: 1)
!2574 = !DILocation(line: 871, column: 18, scope: !2575, atomGroup: 194, atomRank: 2)
!2575 = distinct !DILexicalBlock(scope: !2567, file: !3, line: 871, column: 13)
!2576 = !DILocation(line: 871, column: 36, scope: !2575, atomGroup: 194, atomRank: 1)
!2577 = !DILocation(line: 871, column: 51, scope: !2575)
!2578 = !DILocation(line: 871, column: 48, scope: !2575, atomGroup: 195, atomRank: 2)
!2579 = !DILocation(line: 871, column: 36, scope: !2575, atomGroup: 195, atomRank: 1)
!2580 = !DILocation(line: 866, column: 36, scope: !2566, atomGroup: 4, atomRank: 1)
!2581 = !DILocation(line: 866, column: 58, scope: !2566, atomGroup: 5, atomRank: 2)
!2582 = !DILocation(line: 866, column: 36, scope: !2566, atomGroup: 5, atomRank: 1)
!2583 = !DILocation(line: 867, column: 28, scope: !2584, atomGroup: 6, atomRank: 1)
!2584 = distinct !DILexicalBlock(scope: !2566, file: !3, line: 866, column: 71)
!2585 = !DILocation(line: 868, column: 32, scope: !2584, atomGroup: 7, atomRank: 1)
!2586 = !DILocation(line: 869, column: 13, scope: !2584, atomGroup: 8, atomRank: 1)
!2587 = !DILocation(line: 875, column: 1, scope: !2549, atomGroup: 14, atomRank: 1)
!2588 = distinct !DISubprogram(name: "CamShake_Tick", scope: !3, file: !3, line: 878, type: !2589, scopeLine: 878, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2591, keyInstructions: true)
!2589 = !DISubroutineType(types: !2590)
!2590 = !{null, !2552}
!2591 = !{!2592, !2593}
!2592 = !DILocalVariable(name: "shake", arg: 1, scope: !2588, file: !3, line: 878, type: !2552)
!2593 = !DILocalVariable(name: "i", scope: !2588, file: !3, line: 879, type: !6)
!2594 = !DILocation(line: 0, scope: !2588)
!2595 = !DILocation(line: 882, column: 24, scope: !2596)
!2596 = distinct !DILexicalBlock(scope: !2597, file: !3, line: 881, column: 29)
!2597 = distinct !DILexicalBlock(scope: !2588, file: !3, line: 881, column: 5)
!2598 = !DILocation(line: 882, column: 24, scope: !2596, atomGroup: 4, atomRank: 2)
!2599 = !DILocation(line: 882, column: 24, scope: !2596, atomGroup: 4, atomRank: 1)
!2600 = !DILocation(line: 883, column: 28, scope: !2601, atomGroup: 5, atomRank: 2)
!2601 = distinct !DILexicalBlock(scope: !2596, file: !3, line: 883, column: 13)
!2602 = !DILocation(line: 883, column: 28, scope: !2601, atomGroup: 5, atomRank: 1)
!2603 = !DILocation(line: 884, column: 28, scope: !2604, atomGroup: 6, atomRank: 1)
!2604 = distinct !DILexicalBlock(scope: !2601, file: !3, line: 883, column: 38)
!2605 = !DILocation(line: 885, column: 32, scope: !2604, atomGroup: 7, atomRank: 1)
!2606 = !DILocation(line: 886, column: 9, scope: !2604)
!2607 = !DILocation(line: 882, column: 9, scope: !2596)
!2608 = !DILocation(line: 882, column: 24, scope: !2596, atomGroup: 132, atomRank: 2)
!2609 = !DILocation(line: 882, column: 24, scope: !2596, atomGroup: 132, atomRank: 1)
!2610 = !DILocation(line: 883, column: 28, scope: !2601, atomGroup: 133, atomRank: 2)
!2611 = !DILocation(line: 883, column: 28, scope: !2601, atomGroup: 133, atomRank: 1)
!2612 = !DILocation(line: 884, column: 28, scope: !2604, atomGroup: 134, atomRank: 1)
!2613 = !DILocation(line: 885, column: 13, scope: !2604)
!2614 = !DILocation(line: 885, column: 32, scope: !2604, atomGroup: 135, atomRank: 1)
!2615 = !DILocation(line: 882, column: 24, scope: !2596, atomGroup: 139, atomRank: 2)
!2616 = !DILocation(line: 882, column: 24, scope: !2596, atomGroup: 139, atomRank: 1)
!2617 = !DILocation(line: 883, column: 28, scope: !2601, atomGroup: 140, atomRank: 2)
!2618 = !DILocation(line: 883, column: 28, scope: !2601, atomGroup: 140, atomRank: 1)
!2619 = !DILocation(line: 884, column: 28, scope: !2604, atomGroup: 141, atomRank: 1)
!2620 = !DILocation(line: 885, column: 32, scope: !2604, atomGroup: 142, atomRank: 1)
!2621 = !DILocation(line: 882, column: 24, scope: !2596, atomGroup: 146, atomRank: 2)
!2622 = !DILocation(line: 882, column: 24, scope: !2596, atomGroup: 146, atomRank: 1)
!2623 = !DILocation(line: 883, column: 28, scope: !2601, atomGroup: 147, atomRank: 2)
!2624 = !DILocation(line: 883, column: 28, scope: !2601, atomGroup: 147, atomRank: 1)
!2625 = !DILocation(line: 884, column: 28, scope: !2604, atomGroup: 148, atomRank: 1)
!2626 = !DILocation(line: 885, column: 32, scope: !2604, atomGroup: 149, atomRank: 1)
!2627 = !DILocation(line: 888, column: 1, scope: !2588, atomGroup: 10, atomRank: 1)
!2628 = distinct !DISubprogram(name: "CamShake_Calc", scope: !3, file: !3, line: 891, type: !2629, scopeLine: 891, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2631, keyInstructions: true)
!2629 = !DISubroutineType(types: !2630)
!2630 = !{null, !2552, !9, !9}
!2631 = !{!2632, !2633, !2634, !2635, !2636, !2637, !2638}
!2632 = !DILocalVariable(name: "shake", arg: 1, scope: !2628, file: !3, line: 891, type: !2552)
!2633 = !DILocalVariable(name: "posOfs", arg: 2, scope: !2628, file: !3, line: 891, type: !9)
!2634 = !DILocalVariable(name: "rotOfs", arg: 3, scope: !2628, file: !3, line: 891, type: !9)
!2635 = !DILocalVariable(name: "strength", scope: !2628, file: !3, line: 892, type: !81)
!2636 = !DILocalVariable(name: "time", scope: !2628, file: !3, line: 893, type: !81)
!2637 = !DILocalVariable(name: "amp", scope: !2628, file: !3, line: 894, type: !81)
!2638 = !DILocalVariable(name: "i", scope: !2628, file: !3, line: 895, type: !6)
!2639 = !DILocation(line: 0, scope: !2628)
!2640 = !DILocation(line: 898, column: 24, scope: !2641)
!2641 = distinct !DILexicalBlock(scope: !2642, file: !3, line: 898, column: 13)
!2642 = distinct !DILexicalBlock(scope: !2643, file: !3, line: 897, column: 29)
!2643 = distinct !DILexicalBlock(scope: !2628, file: !3, line: 897, column: 5)
!2644 = !DILocation(line: 898, column: 22, scope: !2641, atomGroup: 6, atomRank: 2)
!2645 = !DILocation(line: 898, column: 22, scope: !2641, atomGroup: 6, atomRank: 1)
!2646 = !DILocation(line: 899, column: 20, scope: !2647, atomGroup: 7, atomRank: 2)
!2647 = distinct !DILexicalBlock(scope: !2641, file: !3, line: 898, column: 44)
!2648 = !DILocation(line: 901, column: 9, scope: !2647)
!2649 = !DILocation(line: 898, column: 22, scope: !2641, atomGroup: 155, atomRank: 2)
!2650 = !DILocation(line: 898, column: 22, scope: !2641, atomGroup: 155, atomRank: 1)
!2651 = !DILocation(line: 899, column: 20, scope: !2647)
!2652 = !DILocation(line: 899, column: 20, scope: !2647, atomGroup: 156, atomRank: 2)
!2653 = !DILocation(line: 898, column: 22, scope: !2641, atomGroup: 160, atomRank: 2)
!2654 = !DILocation(line: 898, column: 22, scope: !2641, atomGroup: 160, atomRank: 1)
!2655 = !DILocation(line: 899, column: 20, scope: !2647, atomGroup: 161, atomRank: 2)
!2656 = !DILocation(line: 898, column: 22, scope: !2641, atomGroup: 165, atomRank: 2)
!2657 = !DILocation(line: 898, column: 22, scope: !2641, atomGroup: 165, atomRank: 1)
!2658 = !DILocation(line: 899, column: 20, scope: !2647, atomGroup: 166, atomRank: 2)
!2659 = !DILocation(line: 903, column: 5, scope: !2628)
!2660 = !DILocation(line: 904, column: 5, scope: !2628)
!2661 = !DILocation(line: 905, column: 18, scope: !2662, atomGroup: 11, atomRank: 2)
!2662 = distinct !DILexicalBlock(scope: !2628, file: !3, line: 905, column: 9)
!2663 = !DILocation(line: 905, column: 18, scope: !2662, atomGroup: 11, atomRank: 1)
!2664 = !DILocation(line: 906, column: 20, scope: !2665)
!2665 = distinct !DILexicalBlock(scope: !2662, file: !3, line: 905, column: 28)
!2666 = !DILocation(line: 906, column: 36, scope: !2665, atomGroup: 12, atomRank: 2)
!2667 = !DILocation(line: 907, column: 17, scope: !2668, atomGroup: 13, atomRank: 2)
!2668 = distinct !DILexicalBlock(scope: !2665, file: !3, line: 907, column: 13)
!2669 = !DILocation(line: 907, column: 17, scope: !2668, atomGroup: 13, atomRank: 1)
!2670 = !DILocation(line: 910, column: 23, scope: !2665)
!2671 = !DILocation(line: 910, column: 35, scope: !2665)
!2672 = !DILocation(line: 910, column: 43, scope: !2665)
!2673 = !DILocation(line: 910, column: 21, scope: !2665)
!2674 = !DILocation(line: 910, column: 51, scope: !2665)
!2675 = !DILocation(line: 910, column: 67, scope: !2665, atomGroup: 15, atomRank: 2)
!2676 = !DILocation(line: 910, column: 19, scope: !2665, atomGroup: 15, atomRank: 1)
!2677 = !DILocation(line: 911, column: 23, scope: !2665)
!2678 = !DILocation(line: 911, column: 35, scope: !2665)
!2679 = !DILocation(line: 911, column: 43, scope: !2665)
!2680 = !DILocation(line: 911, column: 21, scope: !2665)
!2681 = !DILocation(line: 911, column: 51, scope: !2665)
!2682 = !DILocation(line: 911, column: 67, scope: !2665, atomGroup: 16, atomRank: 2)
!2683 = !DILocation(line: 911, column: 17, scope: !2665)
!2684 = !DILocation(line: 911, column: 19, scope: !2665, atomGroup: 16, atomRank: 1)
!2685 = !DILocation(line: 912, column: 23, scope: !2665)
!2686 = !DILocation(line: 912, column: 35, scope: !2665)
!2687 = !DILocation(line: 912, column: 43, scope: !2665)
!2688 = !DILocation(line: 912, column: 21, scope: !2665)
!2689 = !DILocation(line: 912, column: 51, scope: !2665)
!2690 = !DILocation(line: 912, column: 67, scope: !2665, atomGroup: 17, atomRank: 2)
!2691 = !DILocation(line: 912, column: 19, scope: !2665, atomGroup: 17, atomRank: 1)
!2692 = !DILocation(line: 913, column: 23, scope: !2665)
!2693 = !DILocation(line: 913, column: 35, scope: !2665)
!2694 = !DILocation(line: 913, column: 43, scope: !2665)
!2695 = !DILocation(line: 913, column: 21, scope: !2665)
!2696 = !DILocation(line: 913, column: 51, scope: !2665)
!2697 = !DILocation(line: 913, column: 67, scope: !2665, atomGroup: 18, atomRank: 2)
!2698 = !DILocation(line: 913, column: 17, scope: !2665)
!2699 = !DILocation(line: 913, column: 19, scope: !2665, atomGroup: 18, atomRank: 1)
!2700 = !DILocation(line: 914, column: 23, scope: !2665)
!2701 = !DILocation(line: 914, column: 35, scope: !2665)
!2702 = !DILocation(line: 914, column: 43, scope: !2665)
!2703 = !DILocation(line: 914, column: 21, scope: !2665)
!2704 = !DILocation(line: 914, column: 51, scope: !2665)
!2705 = !DILocation(line: 914, column: 67, scope: !2665, atomGroup: 19, atomRank: 2)
!2706 = !DILocation(line: 914, column: 17, scope: !2665)
!2707 = !DILocation(line: 914, column: 19, scope: !2665, atomGroup: 19, atomRank: 1)
!2708 = !DILocation(line: 915, column: 5, scope: !2665)
!2709 = !DILocation(line: 916, column: 1, scope: !2628, atomGroup: 20, atomRank: 1)
!2710 = !DISubprogram(name: "Vec4_SetZeroW1", scope: !3, file: !3, line: 25, type: !2711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2711 = !DISubroutineType(types: !2712)
!2712 = !{null, !9}
!2713 = !DISubprogram(name: "Vec4_SetZero", scope: !3, file: !3, line: 26, type: !2711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2714 = !DISubprogram(name: "Port_Rand", scope: !3, file: !3, line: 18, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2715 = distinct !DISubprogram(name: "CamShake_GetTime", scope: !3, file: !3, line: 919, type: !2716, scopeLine: 919, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2718, keyInstructions: true)
!2716 = !DISubroutineType(types: !2717)
!2717 = !{!81, !2552}
!2718 = !{!2719, !2720, !2721, !2722}
!2719 = !DILocalVariable(name: "shake", arg: 1, scope: !2715, file: !3, line: 919, type: !2552)
!2720 = !DILocalVariable(name: "time", scope: !2715, file: !3, line: 920, type: !81)
!2721 = !DILocalVariable(name: "strength", scope: !2715, file: !3, line: 921, type: !81)
!2722 = !DILocalVariable(name: "i", scope: !2715, file: !3, line: 922, type: !6)
!2723 = !DILocation(line: 0, scope: !2715)
!2724 = !DILocation(line: 925, column: 24, scope: !2725)
!2725 = distinct !DILexicalBlock(scope: !2726, file: !3, line: 925, column: 13)
!2726 = distinct !DILexicalBlock(scope: !2727, file: !3, line: 924, column: 29)
!2727 = distinct !DILexicalBlock(scope: !2715, file: !3, line: 924, column: 5)
!2728 = !DILocation(line: 925, column: 22, scope: !2725, atomGroup: 6, atomRank: 2)
!2729 = !DILocation(line: 925, column: 22, scope: !2725, atomGroup: 6, atomRank: 1)
!2730 = !DILocation(line: 926, column: 20, scope: !2731, atomGroup: 7, atomRank: 2)
!2731 = distinct !DILexicalBlock(scope: !2725, file: !3, line: 925, column: 44)
!2732 = !DILocation(line: 928, column: 9, scope: !2731)
!2733 = !DILocation(line: 925, column: 22, scope: !2725, atomGroup: 172, atomRank: 2)
!2734 = !DILocation(line: 925, column: 22, scope: !2725, atomGroup: 172, atomRank: 1)
!2735 = !DILocation(line: 926, column: 20, scope: !2731)
!2736 = !DILocation(line: 926, column: 20, scope: !2731, atomGroup: 173, atomRank: 2)
!2737 = !DILocation(line: 925, column: 22, scope: !2725, atomGroup: 177, atomRank: 2)
!2738 = !DILocation(line: 925, column: 22, scope: !2725, atomGroup: 177, atomRank: 1)
!2739 = !DILocation(line: 926, column: 20, scope: !2731, atomGroup: 178, atomRank: 2)
!2740 = !DILocation(line: 925, column: 22, scope: !2725, atomGroup: 182, atomRank: 2)
!2741 = !DILocation(line: 925, column: 22, scope: !2725, atomGroup: 182, atomRank: 1)
!2742 = !DILocation(line: 926, column: 20, scope: !2731, atomGroup: 183, atomRank: 2)
!2743 = !DILocation(line: 930, column: 5, scope: !2715, atomGroup: 12, atomRank: 1)
!2744 = distinct !DISubprogram(name: "Port_ModHudResetViews", scope: !3, file: !3, line: 939, type: !801, scopeLine: 939, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, keyInstructions: true)
!2745 = !DILocation(line: 939, column: 70, scope: !2744, atomGroup: 2, atomRank: 1)
!2746 = !DILocation(line: 939, column: 52, scope: !2744, atomGroup: 1, atomRank: 1)
!2747 = !DILocation(line: 939, column: 73, scope: !2744, atomGroup: 3, atomRank: 1)
!2748 = distinct !DISubprogram(name: "Port_ModHudCaptureView", scope: !3, file: !3, line: 940, type: !1236, scopeLine: 940, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2749, keyInstructions: true)
!2749 = !{!2750, !2751}
!2750 = !DILocalVariable(name: "q", arg: 1, scope: !2748, file: !3, line: 940, type: !6)
!2751 = !DILocalVariable(name: "count", arg: 2, scope: !2748, file: !3, line: 940, type: !6)
!2752 = !DILocation(line: 0, scope: !2748)
!2753 = !DILocation(line: 941, column: 8, scope: !2754, atomGroup: 1, atomRank: 1)
!2754 = distinct !DILexicalBlock(scope: !2748, file: !3, line: 941, column: 5)
!2755 = !DILocation(line: 942, column: 6, scope: !2756, atomGroup: 7, atomRank: 2)
!2756 = distinct !DILexicalBlock(scope: !2748, file: !3, line: 942, column: 5)
!2757 = !DILocation(line: 942, column: 6, scope: !2756, atomGroup: 7, atomRank: 1)
!2758 = !DILocation(line: 943, column: 64, scope: !2748)
!2759 = !DILocation(line: 942, column: 49, scope: !2760, atomGroup: 9, atomRank: 1)
!2760 = distinct !DILexicalBlock(scope: !2756, file: !3, line: 942, column: 10)
!2761 = !DILocation(line: 942, column: 56, scope: !2760)
!2762 = !DILocation(line: 943, column: 2, scope: !2748)
!2763 = !DILocation(line: 943, column: 34, scope: !2748)
!2764 = !DILocation(line: 943, column: 34, scope: !2748, atomGroup: 10, atomRank: 1)
!2765 = !DILocation(line: 943, column: 67, scope: !2748)
!2766 = !DILocation(line: 943, column: 64, scope: !2748, atomGroup: 11, atomRank: 2)
!2767 = !DILocation(line: 943, column: 64, scope: !2748, atomGroup: 11, atomRank: 1)
!2768 = !DILocation(line: 944, column: 1, scope: !2748)
!2769 = !DILocation(line: 944, column: 1, scope: !2748, atomGroup: 12, atomRank: 1)
!2770 = distinct !DISubprogram(name: "Port_ModHudViewCount", scope: !3, file: !3, line: 950, type: !851, scopeLine: 950, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, keyInstructions: true)
!2771 = !DILocation(line: 952, column: 5, scope: !2772)
!2772 = distinct !DILexicalBlock(scope: !2770, file: !3, line: 952, column: 5)
!2773 = !DILocation(line: 952, column: 23, scope: !2772, atomGroup: 1, atomRank: 2)
!2774 = !DILocation(line: 952, column: 25, scope: !2772, atomGroup: 1, atomRank: 1)
!2775 = !DILocation(line: 952, column: 27, scope: !2772)
!2776 = !DILocation(line: 952, column: 70, scope: !2772)
!2777 = !DILocation(line: 952, column: 44, scope: !2772, atomGroup: 2, atomRank: 2)
!2778 = !DILocation(line: 952, column: 25, scope: !2772, atomGroup: 2, atomRank: 1)
!2779 = !DILocation(line: 947, column: 5, scope: !2780, inlinedAt: !2784)
!2780 = distinct !DILexicalBlock(scope: !2781, file: !3, line: 947, column: 5)
!2781 = distinct !DISubprogram(name: "Port_ModHudDemoView", scope: !3, file: !3, line: 945, type: !2782, scopeLine: 945, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !20, keyInstructions: true)
!2782 = !DISubroutineType(types: !2783)
!2783 = !{!185}
!2784 = distinct !DILocation(line: 953, column: 5, scope: !2785)
!2785 = distinct !DILexicalBlock(scope: !2770, file: !3, line: 953, column: 5)
!2786 = !DILocation(line: 947, column: 5, scope: !2780, inlinedAt: !2784, atomGroup: 1, atomRank: 2)
!2787 = !DILocation(line: 947, column: 13, scope: !2780, inlinedAt: !2784, atomGroup: 1, atomRank: 1)
!2788 = !DILocation(line: 947, column: 26, scope: !2780, inlinedAt: !2784)
!2789 = !DILocation(line: 947, column: 16, scope: !2780, inlinedAt: !2784, atomGroup: 2, atomRank: 2)
!2790 = !DILocation(line: 947, column: 31, scope: !2780, inlinedAt: !2784, atomGroup: 2, atomRank: 1)
!2791 = !DILocation(line: 947, column: 44, scope: !2780, inlinedAt: !2784)
!2792 = !DILocation(line: 947, column: 34, scope: !2780, inlinedAt: !2784, atomGroup: 3, atomRank: 2)
!2793 = !DILocation(line: 947, column: 48, scope: !2780, inlinedAt: !2784, atomGroup: 3, atomRank: 1)
!2794 = !DILocation(line: 947, column: 61, scope: !2780, inlinedAt: !2784)
!2795 = !DILocation(line: 947, column: 69, scope: !2780, inlinedAt: !2784, atomGroup: 4, atomRank: 1)
!2796 = !DILocation(line: 947, column: 101, scope: !2780, inlinedAt: !2784, atomGroup: 6, atomRank: 2)
!2797 = !DILocation(line: 953, column: 5, scope: !2785, atomGroup: 4, atomRank: 2)
!2798 = !DILocation(line: 953, column: 5, scope: !2785, atomGroup: 4, atomRank: 1)
!2799 = !DILocation(line: 954, column: 5, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !2770, file: !3, line: 954, column: 5)
!2801 = !DILocation(line: 954, column: 5, scope: !2800, atomGroup: 6, atomRank: 2)
!2802 = !DILocation(line: 954, column: 5, scope: !2800, atomGroup: 6, atomRank: 1)
!2803 = !DILocation(line: 954, column: 28, scope: !2800, atomGroup: 7, atomRank: 2)
!2804 = !DILocation(line: 954, column: 21, scope: !2800, atomGroup: 7, atomRank: 1)
!2805 = !DILocation(line: 955, column: 9, scope: !2770)
!2806 = !DILocation(line: 955, column: 9, scope: !2770, atomGroup: 9, atomRank: 2)
!2807 = !DILocation(line: 955, column: 31, scope: !2770, atomGroup: 9, atomRank: 1)
!2808 = !DILocation(line: 955, column: 33, scope: !2770)
!2809 = !DILocation(line: 955, column: 57, scope: !2770)
!2810 = !DILocation(line: 955, column: 9, scope: !2770, atomGroup: 8, atomRank: 2)
!2811 = !DILocation(line: 0, scope: !2770)
!2812 = !DILocation(line: 956, column: 1, scope: !2770, atomGroup: 10, atomRank: 1)
!2813 = !DISubprogram(name: "Port_HudPartCount", scope: !3, file: !3, line: 951, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2814 = distinct !DISubprogram(name: "Port_ModHudProject", scope: !3, file: !3, line: 957, type: !4, scopeLine: 957, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2815, keyInstructions: true)
!2815 = !{!2816, !2817, !2818, !2819, !2820, !2821, !2822}
!2816 = !DILocalVariable(name: "q", arg: 1, scope: !2814, file: !3, line: 957, type: !6)
!2817 = !DILocalVariable(name: "pos", arg: 2, scope: !2814, file: !3, line: 957, type: !9)
!2818 = !DILocalVariable(name: "x", arg: 3, scope: !2814, file: !3, line: 957, type: !19)
!2819 = !DILocalVariable(name: "y", arg: 4, scope: !2814, file: !3, line: 957, type: !19)
!2820 = !DILocalVariable(name: "scr", scope: !2814, file: !3, line: 958, type: !1030, align: 128)
!2821 = !DILocalVariable(name: "idx", scope: !2814, file: !3, line: 958, type: !6)
!2822 = !DILocalVariable(name: "demo", scope: !2814, file: !3, line: 958, type: !168)
!2823 = distinct !DIAssignID()
!2824 = !DILocation(line: 0, scope: !2814)
!2825 = !DILocation(line: 958, column: 33, scope: !2814)
!2826 = !DILocation(line: 947, column: 5, scope: !2780, inlinedAt: !2827)
!2827 = distinct !DILocation(line: 958, column: 108, scope: !2814)
!2828 = !DILocation(line: 947, column: 5, scope: !2780, inlinedAt: !2827, atomGroup: 1, atomRank: 2)
!2829 = !DILocation(line: 947, column: 13, scope: !2780, inlinedAt: !2827, atomGroup: 1, atomRank: 1)
!2830 = !DILocation(line: 947, column: 26, scope: !2780, inlinedAt: !2827)
!2831 = !DILocation(line: 947, column: 16, scope: !2780, inlinedAt: !2827, atomGroup: 2, atomRank: 2)
!2832 = !DILocation(line: 947, column: 31, scope: !2780, inlinedAt: !2827, atomGroup: 2, atomRank: 1)
!2833 = !DILocation(line: 947, column: 44, scope: !2780, inlinedAt: !2827)
!2834 = !DILocation(line: 947, column: 34, scope: !2780, inlinedAt: !2827, atomGroup: 3, atomRank: 2)
!2835 = !DILocation(line: 947, column: 48, scope: !2780, inlinedAt: !2827, atomGroup: 3, atomRank: 1)
!2836 = !DILocation(line: 947, column: 61, scope: !2780, inlinedAt: !2827)
!2837 = !DILocation(line: 947, column: 69, scope: !2780, inlinedAt: !2827, atomGroup: 4, atomRank: 1)
!2838 = !DILocation(line: 947, column: 101, scope: !2780, inlinedAt: !2827, atomGroup: 6, atomRank: 2)
!2839 = !DILocation(line: 947, column: 94, scope: !2780, inlinedAt: !2827, atomGroup: 6, atomRank: 1)
!2840 = !DILocation(line: 0, scope: !2781, inlinedAt: !2827)
!2841 = !DILocation(line: 958, column: 108, scope: !2814, atomGroup: 1, atomRank: 2)
!2842 = !DILocation(line: 959, column: 6, scope: !2843)
!2843 = distinct !DILexicalBlock(scope: !2814, file: !3, line: 959, column: 5)
!2844 = !DILocation(line: 959, column: 6, scope: !2843, atomGroup: 2, atomRank: 2)
!2845 = !DILocation(line: 959, column: 13, scope: !2843, atomGroup: 2, atomRank: 1)
!2846 = !DILocation(line: 959, column: 23, scope: !2843)
!2847 = !DILocation(line: 959, column: 21, scope: !2843, atomGroup: 4, atomRank: 2)
!2848 = !DILocation(line: 959, column: 18, scope: !2843, atomGroup: 4, atomRank: 1)
!2849 = !DILocation(line: 960, column: 5, scope: !2850)
!2850 = distinct !DILexicalBlock(scope: !2814, file: !3, line: 960, column: 5)
!2851 = !DILocation(line: 960, column: 25, scope: !2850)
!2852 = !DILocation(line: 960, column: 22, scope: !2850)
!2853 = !DILocation(line: 960, column: 22, scope: !2850, atomGroup: 6, atomRank: 2)
!2854 = !DILocation(line: 960, column: 22, scope: !2850, atomGroup: 6, atomRank: 1)
!2855 = !DILocation(line: 961, column: 25, scope: !2856)
!2856 = distinct !DILexicalBlock(scope: !2850, file: !3, line: 960, column: 30)
!2857 = !DILocation(line: 961, column: 3, scope: !2856)
!2858 = !DILocation(line: 961, column: 52, scope: !2859)
!2859 = distinct !DILexicalBlock(scope: !2856, file: !3, line: 961, column: 52)
!2860 = !DILocation(line: 961, column: 58, scope: !2859, atomGroup: 7, atomRank: 2)
!2861 = !DILocation(line: 961, column: 58, scope: !2859, atomGroup: 7, atomRank: 1)
!2862 = !DILocation(line: 962, column: 11, scope: !2863, atomGroup: 11, atomRank: 2)
!2863 = distinct !DILexicalBlock(scope: !2850, file: !3, line: 962, column: 11)
!2864 = !DILocation(line: 962, column: 11, scope: !2863, atomGroup: 11, atomRank: 1)
!2865 = !DILocation(line: 963, column: 31, scope: !2866)
!2866 = distinct !DILexicalBlock(scope: !2863, file: !3, line: 962, column: 16)
!2867 = !DILocation(line: 963, column: 24, scope: !2866)
!2868 = !DILocation(line: 963, column: 3, scope: !2866)
!2869 = !DILocation(line: 963, column: 52, scope: !2870)
!2870 = distinct !DILexicalBlock(scope: !2866, file: !3, line: 963, column: 52)
!2871 = !DILocation(line: 963, column: 58, scope: !2870, atomGroup: 12, atomRank: 2)
!2872 = !DILocation(line: 963, column: 58, scope: !2870, atomGroup: 12, atomRank: 1)
!2873 = !DILocation(line: 964, column: 11, scope: !2874)
!2874 = distinct !DILexicalBlock(scope: !2863, file: !3, line: 964, column: 11)
!2875 = !DILocation(line: 964, column: 11, scope: !2874, atomGroup: 16, atomRank: 2)
!2876 = !DILocation(line: 964, column: 11, scope: !2874, atomGroup: 16, atomRank: 1)
!2877 = !DILocation(line: 965, column: 7, scope: !2878)
!2878 = distinct !DILexicalBlock(scope: !2879, file: !3, line: 965, column: 6)
!2879 = distinct !DILexicalBlock(scope: !2874, file: !3, line: 964, column: 27)
!2880 = !DILocation(line: 965, column: 7, scope: !2878, atomGroup: 17, atomRank: 2)
!2881 = !DILocation(line: 965, column: 6, scope: !2878, atomGroup: 17, atomRank: 1)
!2882 = !DILocation(line: 967, column: 7, scope: !2883)
!2883 = distinct !DILexicalBlock(scope: !2874, file: !3, line: 966, column: 7)
!2884 = !DILocation(line: 967, column: 29, scope: !2883, atomGroup: 20, atomRank: 2)
!2885 = !DILocation(line: 967, column: 7, scope: !2883, atomGroup: 20, atomRank: 1)
!2886 = !DILocation(line: 967, column: 33, scope: !2883)
!2887 = !DILocation(line: 967, column: 66, scope: !2888, atomGroup: 21, atomRank: 2)
!2888 = distinct !DILexicalBlock(scope: !2883, file: !3, line: 967, column: 63)
!2889 = !DILocation(line: 967, column: 66, scope: !2888, atomGroup: 21, atomRank: 1)
!2890 = !DILocation(line: 967, column: 73, scope: !2888, atomGroup: 22, atomRank: 2)
!2891 = !DILocation(line: 967, column: 69, scope: !2888)
!2892 = !DILocation(line: 967, scope: !2883, atomGroup: 19, atomRank: 1)
!2893 = !DILocation(line: 967, column: 105, scope: !2894, atomGroup: 23, atomRank: 1)
!2894 = distinct !DILexicalBlock(scope: !2883, file: !3, line: 967, column: 100)
!2895 = !DILocation(line: 968, column: 25, scope: !2883)
!2896 = !DILocation(line: 968, column: 50, scope: !2883)
!2897 = !DILocation(line: 968, column: 24, scope: !2883)
!2898 = !DILocation(line: 968, column: 3, scope: !2883)
!2899 = !DILocation(line: 968, column: 71, scope: !2900)
!2900 = distinct !DILexicalBlock(scope: !2883, file: !3, line: 968, column: 71)
!2901 = !DILocation(line: 968, column: 77, scope: !2900, atomGroup: 26, atomRank: 2)
!2902 = !DILocation(line: 968, column: 77, scope: !2900, atomGroup: 26, atomRank: 1)
!2903 = !DILocation(line: 0, scope: !2850)
!2904 = !DILocation(line: 970, column: 6, scope: !2814)
!2905 = !DILocation(line: 970, column: 8, scope: !2814)
!2906 = !DILocation(line: 970, column: 16, scope: !2814, atomGroup: 30, atomRank: 2)
!2907 = !DILocation(line: 970, column: 4, scope: !2814, atomGroup: 30, atomRank: 1)
!2908 = !DILocation(line: 970, column: 24, scope: !2814)
!2909 = !DILocation(line: 970, column: 26, scope: !2814)
!2910 = !DILocation(line: 970, column: 34, scope: !2814, atomGroup: 31, atomRank: 2)
!2911 = !DILocation(line: 970, column: 22, scope: !2814, atomGroup: 31, atomRank: 1)
!2912 = !DILocation(line: 970, column: 38, scope: !2814, atomGroup: 32, atomRank: 1)
!2913 = !DILocation(line: 971, column: 1, scope: !2814)
!2914 = !DILocation(line: 971, column: 1, scope: !2814, atomGroup: 33, atomRank: 1)
!2915 = distinct !DISubprogram(name: "Port_ModHudProjectFine", scope: !3, file: !3, line: 975, type: !4, scopeLine: 975, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !2916, keyInstructions: true)
!2916 = !{!2917, !2918, !2919, !2920, !2921, !2922, !2923}
!2917 = !DILocalVariable(name: "q", arg: 1, scope: !2915, file: !3, line: 975, type: !6)
!2918 = !DILocalVariable(name: "pos", arg: 2, scope: !2915, file: !3, line: 975, type: !9)
!2919 = !DILocalVariable(name: "x", arg: 3, scope: !2915, file: !3, line: 975, type: !19)
!2920 = !DILocalVariable(name: "y", arg: 4, scope: !2915, file: !3, line: 975, type: !19)
!2921 = !DILocalVariable(name: "scr", scope: !2915, file: !3, line: 976, type: !1030, align: 128)
!2922 = !DILocalVariable(name: "idx", scope: !2915, file: !3, line: 976, type: !6)
!2923 = !DILocalVariable(name: "demo", scope: !2915, file: !3, line: 976, type: !168)
!2924 = distinct !DIAssignID()
!2925 = !DILocation(line: 0, scope: !2915)
!2926 = !DILocation(line: 976, column: 33, scope: !2915)
!2927 = !DILocation(line: 947, column: 5, scope: !2780, inlinedAt: !2928)
!2928 = distinct !DILocation(line: 976, column: 108, scope: !2915)
!2929 = !DILocation(line: 947, column: 5, scope: !2780, inlinedAt: !2928, atomGroup: 1, atomRank: 2)
!2930 = !DILocation(line: 947, column: 13, scope: !2780, inlinedAt: !2928, atomGroup: 1, atomRank: 1)
!2931 = !DILocation(line: 947, column: 26, scope: !2780, inlinedAt: !2928)
!2932 = !DILocation(line: 947, column: 16, scope: !2780, inlinedAt: !2928, atomGroup: 2, atomRank: 2)
!2933 = !DILocation(line: 947, column: 31, scope: !2780, inlinedAt: !2928, atomGroup: 2, atomRank: 1)
!2934 = !DILocation(line: 947, column: 44, scope: !2780, inlinedAt: !2928)
!2935 = !DILocation(line: 947, column: 34, scope: !2780, inlinedAt: !2928, atomGroup: 3, atomRank: 2)
!2936 = !DILocation(line: 947, column: 48, scope: !2780, inlinedAt: !2928, atomGroup: 3, atomRank: 1)
!2937 = !DILocation(line: 947, column: 61, scope: !2780, inlinedAt: !2928)
!2938 = !DILocation(line: 947, column: 69, scope: !2780, inlinedAt: !2928, atomGroup: 4, atomRank: 1)
!2939 = !DILocation(line: 947, column: 101, scope: !2780, inlinedAt: !2928, atomGroup: 6, atomRank: 2)
!2940 = !DILocation(line: 947, column: 94, scope: !2780, inlinedAt: !2928, atomGroup: 6, atomRank: 1)
!2941 = !DILocation(line: 0, scope: !2781, inlinedAt: !2928)
!2942 = !DILocation(line: 976, column: 108, scope: !2915, atomGroup: 1, atomRank: 2)
!2943 = !DILocation(line: 977, column: 6, scope: !2944)
!2944 = distinct !DILexicalBlock(scope: !2915, file: !3, line: 977, column: 5)
!2945 = !DILocation(line: 977, column: 6, scope: !2944, atomGroup: 2, atomRank: 2)
!2946 = !DILocation(line: 977, column: 13, scope: !2944, atomGroup: 2, atomRank: 1)
!2947 = !DILocation(line: 977, column: 23, scope: !2944)
!2948 = !DILocation(line: 977, column: 21, scope: !2944, atomGroup: 4, atomRank: 2)
!2949 = !DILocation(line: 977, column: 18, scope: !2944, atomGroup: 4, atomRank: 1)
!2950 = !DILocation(line: 978, column: 5, scope: !2951)
!2951 = distinct !DILexicalBlock(scope: !2915, file: !3, line: 978, column: 5)
!2952 = !DILocation(line: 978, column: 25, scope: !2951)
!2953 = !DILocation(line: 978, column: 22, scope: !2951)
!2954 = !DILocation(line: 978, column: 22, scope: !2951, atomGroup: 6, atomRank: 2)
!2955 = !DILocation(line: 978, column: 22, scope: !2951, atomGroup: 6, atomRank: 1)
!2956 = !DILocation(line: 979, column: 25, scope: !2957)
!2957 = distinct !DILexicalBlock(scope: !2951, file: !3, line: 978, column: 30)
!2958 = !DILocation(line: 979, column: 3, scope: !2957)
!2959 = !DILocation(line: 979, column: 52, scope: !2960)
!2960 = distinct !DILexicalBlock(scope: !2957, file: !3, line: 979, column: 52)
!2961 = !DILocation(line: 979, column: 58, scope: !2960, atomGroup: 7, atomRank: 2)
!2962 = !DILocation(line: 979, column: 58, scope: !2960, atomGroup: 7, atomRank: 1)
!2963 = !DILocation(line: 980, column: 11, scope: !2964, atomGroup: 11, atomRank: 2)
!2964 = distinct !DILexicalBlock(scope: !2951, file: !3, line: 980, column: 11)
!2965 = !DILocation(line: 980, column: 11, scope: !2964, atomGroup: 11, atomRank: 1)
!2966 = !DILocation(line: 981, column: 31, scope: !2967)
!2967 = distinct !DILexicalBlock(scope: !2964, file: !3, line: 980, column: 16)
!2968 = !DILocation(line: 981, column: 24, scope: !2967)
!2969 = !DILocation(line: 981, column: 3, scope: !2967)
!2970 = !DILocation(line: 981, column: 52, scope: !2971)
!2971 = distinct !DILexicalBlock(scope: !2967, file: !3, line: 981, column: 52)
!2972 = !DILocation(line: 981, column: 58, scope: !2971, atomGroup: 12, atomRank: 2)
!2973 = !DILocation(line: 981, column: 58, scope: !2971, atomGroup: 12, atomRank: 1)
!2974 = !DILocation(line: 982, column: 11, scope: !2975)
!2975 = distinct !DILexicalBlock(scope: !2964, file: !3, line: 982, column: 11)
!2976 = !DILocation(line: 982, column: 11, scope: !2975, atomGroup: 16, atomRank: 2)
!2977 = !DILocation(line: 982, column: 11, scope: !2975, atomGroup: 16, atomRank: 1)
!2978 = !DILocation(line: 983, column: 7, scope: !2979)
!2979 = distinct !DILexicalBlock(scope: !2980, file: !3, line: 983, column: 6)
!2980 = distinct !DILexicalBlock(scope: !2975, file: !3, line: 982, column: 27)
!2981 = !DILocation(line: 983, column: 7, scope: !2979, atomGroup: 17, atomRank: 2)
!2982 = !DILocation(line: 983, column: 6, scope: !2979, atomGroup: 17, atomRank: 1)
!2983 = !DILocation(line: 985, column: 7, scope: !2984)
!2984 = distinct !DILexicalBlock(scope: !2975, file: !3, line: 984, column: 7)
!2985 = !DILocation(line: 985, column: 29, scope: !2984, atomGroup: 20, atomRank: 2)
!2986 = !DILocation(line: 985, column: 7, scope: !2984, atomGroup: 20, atomRank: 1)
!2987 = !DILocation(line: 985, column: 33, scope: !2984)
!2988 = !DILocation(line: 985, column: 66, scope: !2989, atomGroup: 21, atomRank: 2)
!2989 = distinct !DILexicalBlock(scope: !2984, file: !3, line: 985, column: 63)
!2990 = !DILocation(line: 985, column: 66, scope: !2989, atomGroup: 21, atomRank: 1)
!2991 = !DILocation(line: 985, column: 73, scope: !2989, atomGroup: 22, atomRank: 2)
!2992 = !DILocation(line: 985, column: 69, scope: !2989)
!2993 = !DILocation(line: 985, scope: !2984, atomGroup: 19, atomRank: 1)
!2994 = !DILocation(line: 985, column: 105, scope: !2995, atomGroup: 23, atomRank: 1)
!2995 = distinct !DILexicalBlock(scope: !2984, file: !3, line: 985, column: 100)
!2996 = !DILocation(line: 986, column: 25, scope: !2984)
!2997 = !DILocation(line: 986, column: 50, scope: !2984)
!2998 = !DILocation(line: 986, column: 24, scope: !2984)
!2999 = !DILocation(line: 986, column: 3, scope: !2984)
!3000 = !DILocation(line: 986, column: 71, scope: !3001)
!3001 = distinct !DILexicalBlock(scope: !2984, file: !3, line: 986, column: 71)
!3002 = !DILocation(line: 986, column: 77, scope: !3001, atomGroup: 26, atomRank: 2)
!3003 = !DILocation(line: 986, column: 77, scope: !3001, atomGroup: 26, atomRank: 1)
!3004 = !DILocation(line: 0, scope: !2951)
!3005 = !DILocation(line: 988, column: 4, scope: !2915)
!3006 = !DILocation(line: 988, column: 4, scope: !2915, atomGroup: 30, atomRank: 2)
!3007 = !DILocation(line: 988, column: 4, scope: !2915, atomGroup: 30, atomRank: 1)
!3008 = !DILocation(line: 988, column: 15, scope: !2915)
!3009 = !DILocation(line: 988, column: 15, scope: !2915, atomGroup: 31, atomRank: 2)
!3010 = !DILocation(line: 988, column: 15, scope: !2915, atomGroup: 31, atomRank: 1)
!3011 = !DILocation(line: 988, column: 24, scope: !2915, atomGroup: 32, atomRank: 1)
!3012 = !DILocation(line: 989, column: 1, scope: !2915)
!3013 = !DILocation(line: 989, column: 1, scope: !2915, atomGroup: 33, atomRank: 1)
