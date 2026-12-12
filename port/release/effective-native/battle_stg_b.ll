; ModuleID = '/src/src/battle/stg_b.c'
source_filename = "/src/src/battle/stg_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.StgAmb = type { float, i32, float, i32, [2 x i32], i32 }
%struct.StgAmbPath = type { [8 x %struct.Vec4] }
%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.StgTimer = type { i16, i16, i32, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.BtlCamView = type { %struct.View, %struct.Vec4, %struct.Vec4, i32, i32, i32, i32 }
%struct.View = type { %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, %struct.Mtx44, i32, i32, i32, i32, %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, float, float, float, float, float, float }

@gBtlStage = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4
@gBtlStageFxRes = external local_unnamed_addr global i32, align 4
@D_002C6C10 = external global %struct.Vec4, align 4
@gStgAmb = external global %struct.StgAmb, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@StgAmb_Update10.sPath = internal unnamed_addr constant %struct.StgAmbPath { [8 x %struct.Vec4] [%struct.Vec4 { float 0xC08ED66660000000, float 0.000000e+00, float -1.995000e+02, float 1.000000e+00 }, %struct.Vec4 { float -6.525000e+02, float 0.000000e+00, float 0xC059266660000000, float 1.000000e+00 }, %struct.Vec4 { float 0xC079CCCCC0000000, float 0.000000e+00, float 0x4065CCCCC0000000, float 1.000000e+00 }, %struct.Vec4 { float 0xC05513D700000000, float 0.000000e+00, float 0x4073419980000000, float 1.000000e+00 }, %struct.Vec4 { float 0x4071CE8F40000000, float 0.000000e+00, float 0x4073133320000000, float 1.000000e+00 }, %struct.Vec4 { float 0x40812BAE00000000, float 0.000000e+00, float 0x4058B33320000000, float 1.000000e+00 }, %struct.Vec4 { float 0x4088CD5C20000000, float 0.000000e+00, float -1.395000e+02, float 1.000000e+00 }, %struct.Vec4 { float 1.017500e+03, float 0.000000e+00, float 0xC074B66660000000, float 1.000000e+00 }] }, align 16, !dbg !0
@gScrXfade = external local_unnamed_addr global i32, align 4
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@gScrWarp = external local_unnamed_addr global i32, align 4
@gBtlCam = external local_unnamed_addr global i32, align 4
@gStgFog = external local_unnamed_addr global i32, align 4
@switch.table.StgAmb_Start = private unnamed_addr constant [31 x i32] [i32 ptrtoint (ptr @StgAmb_Update00 to i32), i32 ptrtoint (ptr @StgAmb_Update01 to i32), i32 ptrtoint (ptr @StgAmb_Update02 to i32), i32 ptrtoint (ptr @StgAmb_Update03 to i32), i32 ptrtoint (ptr @StgAmb_Update04 to i32), i32 ptrtoint (ptr @StgAmb_Update05 to i32), i32 ptrtoint (ptr @StgAmb_Update06 to i32), i32 ptrtoint (ptr @StgAmb_Update07 to i32), i32 ptrtoint (ptr @StgAmb_Update08 to i32), i32 ptrtoint (ptr @StgAmb_Update09 to i32), i32 ptrtoint (ptr @StgAmb_Update10 to i32), i32 ptrtoint (ptr @StgAmb_Update11 to i32), i32 ptrtoint (ptr @StgAmb_Update12 to i32), i32 ptrtoint (ptr @StgAmb_Update13 to i32), i32 ptrtoint (ptr @StgAmb_Update14 to i32), i32 ptrtoint (ptr @StgAmb_Update15 to i32), i32 ptrtoint (ptr @StgAmb_Update16 to i32), i32 ptrtoint (ptr @StgAmb_Update17 to i32), i32 ptrtoint (ptr @StgAmb_Update18 to i32), i32 ptrtoint (ptr @StgAmb_Update19 to i32), i32 ptrtoint (ptr @StgAmb_Update20 to i32), i32 ptrtoint (ptr @StgAmb_Update21 to i32), i32 ptrtoint (ptr @StgAmb_Update22 to i32), i32 ptrtoint (ptr @StgAmb_Update00 to i32), i32 ptrtoint (ptr @StgAmb_Update00 to i32), i32 ptrtoint (ptr @StgAmb_Update01 to i32), i32 ptrtoint (ptr @StgAmb_Update01 to i32), i32 ptrtoint (ptr @StgAmb_Update04 to i32), i32 ptrtoint (ptr @StgAmb_Update06 to i32), i32 ptrtoint (ptr @StgAmb_Update09 to i32), i32 ptrtoint (ptr @StgAmb_Update09 to i32)], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_HasFeature(i32 noundef %0) local_unnamed_addr #0 !dbg !159 {
    #dbg_value(i32 %0, !163, !DIExpression(), !227)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !228
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !230
  br i1 %3, label %138, label %4, !dbg !231

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !232
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !233
    #dbg_value(ptr addrspace(271) %6, !164, !DIExpression(), !227)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !234
  br i1 %7, label %138, label %8, !dbg !235

8:                                                ; preds = %4
  switch i32 %0, label %137 [
    i32 0, label %9
    i32 1, label %19
    i32 2, label %30
    i32 3, label %40
    i32 4, label %50
    i32 6, label %60
    i32 7, label %71
    i32 8, label %81
    i32 9, label %91
    i32 10, label %101
    i32 11, label %111
    i32 12, label %121
    i32 13, label %131
  ], !dbg !236

9:                                                ; preds = %8
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !237
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !237
  %12 = icmp eq i32 %11, 0, !dbg !240
  br i1 %12, label %137, label %13, !dbg !241

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !242
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !242
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !245
  %17 = and i32 %16, 1, !dbg !246
  %18 = icmp eq i32 %17, 0, !dbg !247
  br i1 %18, label %137, label %138, !dbg !248

19:                                               ; preds = %8
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !249
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !249
  %22 = icmp sgt i32 %21, 1, !dbg !251
  br i1 %22, label %23, label %137, !dbg !252

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !253
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !253
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !256
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !256
  %28 = and i32 %27, 1, !dbg !257
  %29 = icmp eq i32 %28, 0, !dbg !258
  br i1 %29, label %137, label %138, !dbg !259

30:                                               ; preds = %8
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !260
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !260
  %33 = icmp eq i32 %32, 0, !dbg !262
  br i1 %33, label %137, label %34, !dbg !263

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 76, !dbg !264
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !264
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !267
  %38 = and i32 %37, 1, !dbg !268
  %39 = icmp eq i32 %38, 0, !dbg !269
  br i1 %39, label %137, label %138, !dbg !270

40:                                               ; preds = %8
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !271
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !271
  %43 = icmp eq i32 %42, 0, !dbg !273
  br i1 %43, label %137, label %44, !dbg !274

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !275
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !275
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !278
  %48 = and i32 %47, 1, !dbg !279
  %49 = icmp eq i32 %48, 0, !dbg !280
  br i1 %49, label %137, label %138, !dbg !281

50:                                               ; preds = %8
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 152, !dbg !282
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !282
  %53 = icmp eq i32 %52, 0, !dbg !284
  br i1 %53, label %137, label %54, !dbg !285

54:                                               ; preds = %50
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 156, !dbg !286
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !286
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !289
  %58 = and i32 %57, 1, !dbg !290
  %59 = icmp eq i32 %58, 0, !dbg !291
  br i1 %59, label %137, label %138, !dbg !292

60:                                               ; preds = %8
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !293
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !293
  %63 = icmp eq i32 %62, 0, !dbg !295
  br i1 %63, label %137, label %64, !dbg !296

64:                                               ; preds = %60
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 100, !dbg !297
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !297
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 16, !dbg !300
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !300
  %69 = and i32 %68, 1, !dbg !301
  %70 = icmp eq i32 %69, 0, !dbg !302
  br i1 %70, label %137, label %138, !dbg !303

71:                                               ; preds = %8
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 144, !dbg !304
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !304
  %74 = icmp eq i32 %73, 0, !dbg !306
  br i1 %74, label %137, label %75, !dbg !307

75:                                               ; preds = %71
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 148, !dbg !308
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !308
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !311
  %79 = and i32 %78, 1, !dbg !312
  %80 = icmp eq i32 %79, 0, !dbg !313
  br i1 %80, label %137, label %138, !dbg !314

81:                                               ; preds = %8
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 88, !dbg !315
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !315
  %84 = icmp eq i32 %83, 0, !dbg !317
  br i1 %84, label %137, label %85, !dbg !318

85:                                               ; preds = %81
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 92, !dbg !319
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !319
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 22, !dbg !322
  %89 = load i8, ptr addrspace(271) %88, align 1, !dbg !322
  %90 = icmp eq i8 %89, 0, !dbg !323
  br i1 %90, label %137, label %138, !dbg !324

91:                                               ; preds = %8
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 160, !dbg !325
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !325
  %94 = icmp eq i32 %93, 0, !dbg !327
  br i1 %94, label %137, label %95, !dbg !328

95:                                               ; preds = %91
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 164, !dbg !329
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !329
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !332
  %99 = and i32 %98, 1, !dbg !333
  %100 = icmp eq i32 %99, 0, !dbg !334
  br i1 %100, label %137, label %138, !dbg !335

101:                                              ; preds = %8
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !336
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !336
  %104 = icmp eq i32 %103, 0, !dbg !338
  br i1 %104, label %137, label %105, !dbg !339

105:                                              ; preds = %101
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !340
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !340
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !343
  %109 = and i32 %108, 1, !dbg !344
  %110 = icmp eq i32 %109, 0, !dbg !345
  br i1 %110, label %137, label %138, !dbg !346

111:                                              ; preds = %8
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !347
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !347
  %114 = icmp eq i32 %113, 0, !dbg !349
  br i1 %114, label %137, label %115, !dbg !350

115:                                              ; preds = %111
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !351
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !351
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !354
  %119 = and i32 %118, 2, !dbg !355
  %120 = icmp eq i32 %119, 0, !dbg !356
  br i1 %120, label %137, label %138, !dbg !357

121:                                              ; preds = %8
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !358
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !358
  %124 = icmp eq i32 %123, 0, !dbg !360
  br i1 %124, label %137, label %125, !dbg !361

125:                                              ; preds = %121
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !362
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !362
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !365
  %129 = and i32 %128, 4, !dbg !366
  %130 = icmp eq i32 %129, 0, !dbg !367
  br i1 %130, label %137, label %138, !dbg !368

131:                                              ; preds = %8
    #dbg_value(i32 0, !369, !DIExpression(), !380)
    #dbg_value(ptr addrspace(271) %6, !374, !DIExpression(), !380)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !382
  %133 = load ptr addrspace(271), ptr addrspace(271) %132, align 4, !dbg !382
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !383
    #dbg_value(i32 %134, !375, !DIExpression(DW_OP_constu, 8, DW_OP_and, DW_OP_stack_value), !384)
  %135 = lshr i32 %134, 3, !dbg !385
  %136 = and i32 %135, 1, !dbg !385
    #dbg_value(i32 %136, !369, !DIExpression(), !380)
  br label %138, !dbg !386

137:                                              ; preds = %121, %125, %111, %115, %101, %105, %91, %95, %81, %85, %71, %75, %60, %64, %50, %54, %40, %44, %30, %34, %19, %23, %9, %13, %8
  br label %138, !dbg !387

138:                                              ; preds = %125, %115, %105, %95, %85, %75, %64, %54, %44, %34, %23, %13, %1, %4, %137, %131
  %139 = phi i32 [ %136, %131 ], [ 0, %137 ], [ 0, %1 ], [ 1, %13 ], [ 1, %23 ], [ 1, %34 ], [ 1, %44 ], [ 1, %54 ], [ 1, %64 ], [ 1, %75 ], [ 1, %85 ], [ 1, %95 ], [ 1, %105 ], [ 1, %115 ], [ 0, %4 ], [ 1, %125 ], !dbg !227
  ret i32 %139, !dbg !388
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_HasFlag8() local_unnamed_addr #0 !dbg !370 {
    #dbg_value(i32 0, !369, !DIExpression(), !389)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !390
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !391
  br i1 %2, label %13, label %3, !dbg !392

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !393
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !394
    #dbg_value(ptr addrspace(271) %5, !374, !DIExpression(), !389)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !395
  br i1 %6, label %13, label %7, !dbg !396

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !397
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !397
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !398
    #dbg_value(i32 %10, !375, !DIExpression(DW_OP_constu, 8, DW_OP_and, DW_OP_stack_value), !399)
  %11 = lshr i32 %10, 3, !dbg !400
  %12 = and i32 %11, 1, !dbg !400
    #dbg_value(i32 %12, !369, !DIExpression(), !389)
  br label %13, !dbg !401

13:                                               ; preds = %3, %7, %0
  %14 = phi i32 [ %12, %7 ], [ 0, %3 ], [ 0, %0 ], !dbg !389
    #dbg_value(i32 %14, !369, !DIExpression(), !389)
  ret i32 %14, !dbg !402
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetFileMember(i32 noundef %0) local_unnamed_addr #0 !dbg !403 {
    #dbg_value(i32 %0, !408, !DIExpression(), !411)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !412
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !413
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !414
    #dbg_value(ptr addrspace(271) %4, !409, !DIExpression(), !411)
    #dbg_value(ptr addrspace(271) null, !410, !DIExpression(), !411)
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !415
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !415
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !415
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !417
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !417
  %10 = icmp eq i32 %7, %9, !dbg !418
  %11 = lshr i32 %9, 2, !dbg !419
  %12 = getelementptr inbounds nuw i32, ptr addrspace(271) %4, i32 %11, !dbg !419
    #dbg_value(ptr addrspace(271) poison, !410, !DIExpression(), !411)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !420
  %14 = select i1 %10, ptr addrspacecast (ptr addrspace(271) null to ptr), ptr %13, !dbg !419
  ret ptr %14, !dbg !421
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetFxResA() local_unnamed_addr #0 !dbg !422 {
    #dbg_value(ptr addrspace(271) null, !427, !DIExpression(), !429)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !430
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !432
  br i1 %2, label %19, label %3, !dbg !433

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !434
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !436
    #dbg_value(ptr addrspace(271) %5, !426, !DIExpression(), !429)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !437
  br i1 %6, label %19, label %7, !dbg !439

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !440
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !440
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !443
  %11 = and i32 %10, 1, !dbg !444
  %12 = icmp eq i32 %11, 0, !dbg !445
  %13 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4
  %14 = icmp eq ptr addrspace(271) %13, null
  %15 = select i1 %12, i1 true, i1 %14, !dbg !446
  br i1 %15, label %22, label %16, !dbg !446

16:                                               ; preds = %7
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !447
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !448
    #dbg_value(ptr addrspace(271) %18, !427, !DIExpression(), !429)
  br label %19, !dbg !449

19:                                               ; preds = %3, %16, %0
  %20 = phi ptr addrspace(271) [ %18, %16 ], [ null, %3 ], [ null, %0 ], !dbg !429
    #dbg_value(ptr addrspace(271) %20, !427, !DIExpression(), !429)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !450
  br label %22, !dbg !451

22:                                               ; preds = %7, %19
  %23 = phi ptr [ %21, %19 ], [ null, %7 ], !dbg !429
  ret ptr %23, !dbg !452
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetFxResB() local_unnamed_addr #0 !dbg !453 {
    #dbg_value(ptr addrspace(271) null, !456, !DIExpression(), !458)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !459
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !461
  br i1 %2, label %19, label %3, !dbg !462

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !463
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !465
    #dbg_value(ptr addrspace(271) %5, !455, !DIExpression(), !458)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !466
  br i1 %6, label %19, label %7, !dbg !468

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !469
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !469
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !472
  %11 = and i32 %10, 2, !dbg !473
  %12 = icmp eq i32 %11, 0, !dbg !474
  %13 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4
  %14 = icmp eq ptr addrspace(271) %13, null
  %15 = select i1 %12, i1 true, i1 %14, !dbg !475
  br i1 %15, label %22, label %16, !dbg !475

16:                                               ; preds = %7
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !476
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !477
    #dbg_value(ptr addrspace(271) %18, !456, !DIExpression(), !458)
  br label %19, !dbg !478

19:                                               ; preds = %3, %16, %0
  %20 = phi ptr addrspace(271) [ %18, %16 ], [ null, %3 ], [ null, %0 ], !dbg !458
    #dbg_value(ptr addrspace(271) %20, !456, !DIExpression(), !458)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !479
  br label %22, !dbg !480

22:                                               ; preds = %7, %19
  %23 = phi ptr [ %21, %19 ], [ null, %7 ], !dbg !458
  ret ptr %23, !dbg !481
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetFxResC() local_unnamed_addr #0 !dbg !482 {
    #dbg_value(ptr addrspace(271) null, !485, !DIExpression(), !487)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !488
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !490
  br i1 %2, label %19, label %3, !dbg !491

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !492
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !494
    #dbg_value(ptr addrspace(271) %5, !484, !DIExpression(), !487)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !495
  br i1 %6, label %19, label %7, !dbg !497

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !498
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !498
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !501
  %11 = and i32 %10, 4, !dbg !502
  %12 = icmp eq i32 %11, 0, !dbg !503
  %13 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4
  %14 = icmp eq ptr addrspace(271) %13, null
  %15 = select i1 %12, i1 true, i1 %14, !dbg !504
  br i1 %15, label %22, label %16, !dbg !504

16:                                               ; preds = %7
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !505
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !506
    #dbg_value(ptr addrspace(271) %18, !485, !DIExpression(), !487)
  br label %19, !dbg !507

19:                                               ; preds = %3, %16, %0
  %20 = phi ptr addrspace(271) [ %18, %16 ], [ null, %3 ], [ null, %0 ], !dbg !487
    #dbg_value(ptr addrspace(271) %20, !485, !DIExpression(), !487)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !508
  br label %22, !dbg !509

22:                                               ; preds = %7, %19
  %23 = phi ptr [ %21, %19 ], [ null, %7 ], !dbg !487
  ret ptr %23, !dbg !510
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetFxResA2() local_unnamed_addr #0 !dbg !511 {
    #dbg_value(ptr addrspace(271) null, !527, !DIExpression(), !529)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !530
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !532
  br i1 %2, label %23, label %3, !dbg !533

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !534
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !536
    #dbg_value(ptr addrspace(271) %5, !513, !DIExpression(), !529)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !537
  br i1 %6, label %23, label %7, !dbg !539

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !540
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !540
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !543
  %11 = and i32 %10, 1, !dbg !544
  %12 = icmp eq i32 %11, 0, !dbg !545
  br i1 %12, label %26, label %13, !dbg !546

13:                                               ; preds = %7
  %14 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !547
    #dbg_value(ptr addrspace(271) %14, !514, !DIExpression(), !529)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !548
  br i1 %15, label %26, label %16, !dbg !550

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !551
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !551
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !553
  br i1 %19, label %26, label %20, !dbg !554

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !555
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !556
    #dbg_value(ptr addrspace(271) %22, !527, !DIExpression(), !529)
  br label %23, !dbg !557

23:                                               ; preds = %3, %20, %0
  %24 = phi ptr addrspace(271) [ %22, %20 ], [ null, %3 ], [ null, %0 ], !dbg !529
    #dbg_value(ptr addrspace(271) %24, !527, !DIExpression(), !529)
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !558
  br label %26, !dbg !559

26:                                               ; preds = %7, %13, %16, %23
  %27 = phi ptr [ %25, %23 ], [ null, %16 ], [ null, %13 ], [ null, %7 ], !dbg !529
  ret ptr %27, !dbg !560
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetFxResB2() local_unnamed_addr #0 !dbg !561 {
    #dbg_value(ptr addrspace(271) null, !565, !DIExpression(), !567)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !568
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !570
  br i1 %2, label %23, label %3, !dbg !571

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !572
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !574
    #dbg_value(ptr addrspace(271) %5, !563, !DIExpression(), !567)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !575
  br i1 %6, label %23, label %7, !dbg !577

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !578
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !578
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !581
  %11 = and i32 %10, 2, !dbg !582
  %12 = icmp eq i32 %11, 0, !dbg !583
  br i1 %12, label %26, label %13, !dbg !584

13:                                               ; preds = %7
  %14 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !585
    #dbg_value(ptr addrspace(271) %14, !564, !DIExpression(), !567)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !586
  br i1 %15, label %26, label %16, !dbg !588

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !589
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !589
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !591
  br i1 %19, label %26, label %20, !dbg !592

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 20, !dbg !593
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !594
    #dbg_value(ptr addrspace(271) %22, !565, !DIExpression(), !567)
  br label %23, !dbg !595

23:                                               ; preds = %3, %20, %0
  %24 = phi ptr addrspace(271) [ %22, %20 ], [ null, %3 ], [ null, %0 ], !dbg !567
    #dbg_value(ptr addrspace(271) %24, !565, !DIExpression(), !567)
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !596
  br label %26, !dbg !597

26:                                               ; preds = %7, %13, %16, %23
  %27 = phi ptr [ %25, %23 ], [ null, %16 ], [ null, %13 ], [ null, %7 ], !dbg !567
  ret ptr %27, !dbg !598
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlStage_GetFxResC2() local_unnamed_addr #0 !dbg !599 {
    #dbg_value(ptr addrspace(271) null, !603, !DIExpression(), !605)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !606
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !608
  br i1 %2, label %23, label %3, !dbg !609

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !610
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !612
    #dbg_value(ptr addrspace(271) %5, !601, !DIExpression(), !605)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !613
  br i1 %6, label %23, label %7, !dbg !615

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !616
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !616
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !619
  %11 = and i32 %10, 4, !dbg !620
  %12 = icmp eq i32 %11, 0, !dbg !621
  br i1 %12, label %26, label %13, !dbg !622

13:                                               ; preds = %7
  %14 = load ptr addrspace(271), ptr @gBtlStageFxRes, align 4, !dbg !623
    #dbg_value(ptr addrspace(271) %14, !602, !DIExpression(), !605)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !624
  br i1 %15, label %26, label %16, !dbg !626

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !627
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !627
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !629
  br i1 %19, label %26, label %20, !dbg !630

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !631
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !632
    #dbg_value(ptr addrspace(271) %22, !603, !DIExpression(), !605)
  br label %23, !dbg !633

23:                                               ; preds = %3, %20, %0
  %24 = phi ptr addrspace(271) [ %22, %20 ], [ null, %3 ], [ null, %0 ], !dbg !605
    #dbg_value(ptr addrspace(271) %24, !603, !DIExpression(), !605)
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !634
  br label %26, !dbg !635

26:                                               ; preds = %7, %13, %16, %23
  %27 = phi ptr [ %25, %23 ], [ null, %16 ], [ null, %13 ], [ null, %7 ], !dbg !605
  ret ptr %27, !dbg !636
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_HasMoon() local_unnamed_addr #0 !dbg !637 {
    #dbg_value(i32 0, !640, !DIExpression(), !646)
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !647
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !648
  br i1 %2, label %13, label %3, !dbg !649

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !650
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !651
    #dbg_value(ptr addrspace(271) %5, !639, !DIExpression(), !646)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !652
  br i1 %6, label %13, label %7, !dbg !653

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 116, !dbg !654
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !654
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !655
    #dbg_value(i32 %10, !641, !DIExpression(DW_OP_constu, 16, DW_OP_and, DW_OP_stack_value), !656)
  %11 = lshr i32 %10, 4, !dbg !657
  %12 = and i32 %11, 1, !dbg !657
    #dbg_value(i32 %12, !640, !DIExpression(), !646)
  br label %13, !dbg !658

13:                                               ; preds = %3, %7, %0
  %14 = phi i32 [ %12, %7 ], [ 0, %3 ], [ 0, %0 ], !dbg !646
    #dbg_value(i32 %14, !640, !DIExpression(), !646)
  ret i32 %14, !dbg !659
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_GetAmbient(ptr noundef writeonly captures(none) initializes((0, 8)) %0) local_unnamed_addr #2 !dbg !660 {
    #dbg_value(ptr %0, !665, !DIExpression(), !668)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !669
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !671
  br i1 %3, label %4, label %7, !dbg !672

4:                                                ; preds = %1
  store i32 128, ptr %0, align 4, !dbg !673
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !675
  store i32 128, ptr %5, align 4, !dbg !676
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !677
  store i32 128, ptr %6, align 4, !dbg !678
  br label %36, !dbg !679

7:                                                ; preds = %1
  %8 = tail call ptr @Battle_GetWork() #12, !dbg !680
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 6640, !dbg !682
  %10 = load i64, ptr %9, align 8, !dbg !682
  %11 = and i64 %10, 8192, !dbg !683
  %12 = icmp eq i64 %11, 0, !dbg !684
  br i1 %12, label %16, label %13, !dbg !685

13:                                               ; preds = %7
  store i32 128, ptr %0, align 4, !dbg !686
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !688
  store i32 128, ptr %14, align 4, !dbg !689
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !690
  store i32 128, ptr %15, align 4, !dbg !691
  br label %36, !dbg !692

16:                                               ; preds = %7
  %17 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !693
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !694
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !695
    #dbg_value(ptr addrspace(271) %19, !666, !DIExpression(), !668)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !696
  br i1 %20, label %21, label %24, !dbg !698

21:                                               ; preds = %16
  store i32 128, ptr %0, align 4, !dbg !699
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !701
  store i32 128, ptr %22, align 4, !dbg !702
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !703
  store i32 128, ptr %23, align 4, !dbg !704
  br label %36, !dbg !705

24:                                               ; preds = %16
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 140, !dbg !706
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !707
    #dbg_value(ptr addrspace(271) %26, !667, !DIExpression(), !668)
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !708
  %28 = zext i8 %27 to i32, !dbg !709
  store i32 %28, ptr %0, align 4, !dbg !710
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1, !dbg !711
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !712
  %31 = zext i8 %30 to i32, !dbg !713
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !714
  store i32 %31, ptr %32, align 4, !dbg !715
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 2, !dbg !716
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !717
  %35 = zext i8 %34 to i32, !dbg !718
  br label %36, !dbg !719

36:                                               ; preds = %24, %21, %13, %4
  %37 = phi i64 [ 8, %24 ], [ 12, %21 ], [ 12, %13 ], [ 12, %4 ]
  %38 = phi i32 [ %35, %24 ], [ 128, %21 ], [ 128, %13 ], [ 128, %4 ]
  %39 = phi i32 [ 1, %24 ], [ 0, %21 ], [ 0, %13 ], [ 0, %4 ], !dbg !668
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 %37, !dbg !668
  store i32 %38, ptr %40, align 4, !dbg !668
  ret i32 %39, !dbg !720
}

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_SetAmbient(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !876 {
    #dbg_value(ptr %0, !878, !DIExpression(), !882)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !883
  %3 = load i64, ptr addrspace(271) %2, align 8, !dbg !884
    #dbg_value(i64 %3, !879, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !882)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !885
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !886
  %6 = load i64, ptr addrspace(271) %5, align 8, !dbg !887
    #dbg_value(i64 %6, !879, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !882)
  %7 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !888
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !890
  br i1 %8, label %28, label %9, !dbg !891

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !892
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !893
    #dbg_value(ptr addrspace(271) %11, !880, !DIExpression(), !882)
  %12 = tail call ptr @Battle_GetWork() #12, !dbg !894
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 6640, !dbg !896
  %14 = load i64, ptr %13, align 8, !dbg !896
  %15 = and i64 %14, 8192, !dbg !897
  %16 = icmp ne i64 %15, 0, !dbg !898
  %17 = icmp eq ptr addrspace(271) %11, null
  %18 = select i1 %16, i1 true, i1 %17, !dbg !899
  br i1 %18, label %28, label %19, !dbg !899

19:                                               ; preds = %9
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 140, !dbg !900
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !901
    #dbg_value(ptr addrspace(271) %21, !881, !DIExpression(), !882)
  %22 = trunc i64 %3 to i8, !dbg !902
  store i8 %22, ptr addrspace(271) %21, align 1, !dbg !903
  %23 = lshr i64 %3, 32, !dbg !904
  %24 = trunc i64 %23 to i8, !dbg !905
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1, !dbg !906
  store i8 %24, ptr addrspace(271) %25, align 1, !dbg !907
  %26 = trunc i64 %6 to i8, !dbg !908
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2, !dbg !909
  store i8 %26, ptr addrspace(271) %27, align 1, !dbg !910
  br label %28, !dbg !911

28:                                               ; preds = %9, %1, %19
  %29 = phi i32 [ 1, %19 ], [ 0, %1 ], [ 0, %9 ], !dbg !882
  ret i32 %29, !dbg !912
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlStage_GetId() local_unnamed_addr #2 !dbg !913 {
  %1 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !916
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !918
  br i1 %2, label %18, label %3, !dbg !919

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #12, !dbg !920
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !922
  %6 = load i64, ptr %5, align 8, !dbg !922
  %7 = and i64 %6, 8192, !dbg !923
  %8 = icmp eq i64 %7, 0, !dbg !924
  br i1 %8, label %9, label %18, !dbg !925

9:                                                ; preds = %3
  %10 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !926
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !927
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !928
    #dbg_value(ptr addrspace(271) %12, !915, !DIExpression(), !929)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !930
  br i1 %13, label %18, label %14, !dbg !932

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !933
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !933
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !934
  br label %18, !dbg !935

18:                                               ; preds = %9, %3, %0, %14
  %19 = phi i32 [ %17, %14 ], [ -1, %0 ], [ -1, %3 ], [ -1, %9 ], !dbg !929
  ret i32 %19, !dbg !936
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @BtlStage_GetLightDir(ptr noundef %0) local_unnamed_addr #2 !dbg !937 {
    #dbg_value(ptr %0, !942, !DIExpression(), !945)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !946
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !948
  br i1 %3, label %4, label %5, !dbg !949

4:                                                ; preds = %1
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull @D_002C6C10) #12, !dbg !950
  br label %22, !dbg !952

5:                                                ; preds = %1
  %6 = tail call ptr @Battle_GetWork() #12, !dbg !953
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 6640, !dbg !955
  %8 = load i64, ptr %7, align 8, !dbg !955
  %9 = and i64 %8, 8192, !dbg !956
  %10 = icmp eq i64 %9, 0, !dbg !957
  br i1 %10, label %12, label %11, !dbg !958

11:                                               ; preds = %5
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull @D_002C6C10) #12, !dbg !959
  br label %22, !dbg !961

12:                                               ; preds = %5
  %13 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !962
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !963
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !964
    #dbg_value(ptr addrspace(271) %15, !943, !DIExpression(), !945)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !965
  br i1 %16, label %17, label %18, !dbg !967

17:                                               ; preds = %12
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull @D_002C6C10) #12, !dbg !968
  br label %22, !dbg !970

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 36, !dbg !971
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !972
    #dbg_value(ptr addrspace(271) %20, !944, !DIExpression(), !945)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !973
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %21) #12, !dbg !974
  tail call void @Vec4_Copy(ptr noundef nonnull @D_002C6C10, ptr noundef %21) #12, !dbg !975
  br label %22, !dbg !976

22:                                               ; preds = %18, %17, %11, %4
  %23 = phi i32 [ -1, %4 ], [ -1, %11 ], [ -1, %17 ], [ 1, %18 ], !dbg !945
  ret i32 %23, !dbg !977
}

; Function Attrs: noimplicitfloat
declare !dbg !978 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlStage_GetPlace2C(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #2 !dbg !981 {
    #dbg_value(ptr %0, !985, !DIExpression(), !990)
    #dbg_value(ptr %1, !986, !DIExpression(), !990)
  %3 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !991
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !993
  br i1 %4, label %35, label %5, !dbg !994

5:                                                ; preds = %2
  %6 = tail call ptr @Battle_GetWork() #12, !dbg !995
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 6640, !dbg !997
  %8 = load i64, ptr %7, align 8, !dbg !997
  %9 = and i64 %8, 8192, !dbg !998
  %10 = icmp eq i64 %9, 0, !dbg !999
  br i1 %10, label %11, label %35, !dbg !1000

11:                                               ; preds = %5
  %12 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1001
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !1002
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1003
    #dbg_value(ptr addrspace(271) %14, !987, !DIExpression(), !990)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1004
  br i1 %15, label %35, label %16, !dbg !1006

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 44, !dbg !1007
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !1008
    #dbg_value(ptr addrspace(271) %18, !988, !DIExpression(), !990)
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1009
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !1010
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !1010
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !1011
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !1011
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !1012
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !1012
  %26 = tail call float @Stg_CalcYaw(float noundef %19, float noundef %21, float noundef %23, float noundef %25) #12, !dbg !1013
    #dbg_value(float %26, !989, !DIExpression(), !990)
  %27 = load float, ptr addrspace(271) %18, align 4, !dbg !1014
  store float %27, ptr %0, align 4, !dbg !1015
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1016
  store float 0.000000e+00, ptr %28, align 4, !dbg !1017
  %29 = load float, ptr addrspace(271) %20, align 4, !dbg !1018
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1019
  store float %29, ptr %30, align 4, !dbg !1020
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1021
  store float 1.000000e+00, ptr %31, align 4, !dbg !1022
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1023
  store float 1.000000e+00, ptr %32, align 4, !dbg !1024
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1025
  store float %26, ptr %33, align 4, !dbg !1026
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1027
  store float 0.000000e+00, ptr %34, align 4, !dbg !1028
  store float 0.000000e+00, ptr %1, align 4, !dbg !1029
  br label %35, !dbg !1030

35:                                               ; preds = %11, %5, %2, %16
  %36 = phi i32 [ 1, %16 ], [ 0, %2 ], [ 0, %5 ], [ 0, %11 ], !dbg !990
  ret i32 %36, !dbg !1031
}

; Function Attrs: noimplicitfloat
declare !dbg !1032 dso_local float @Stg_CalcYaw(float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 16) i32 @BtlStage_GetChangeTarget() local_unnamed_addr #2 !dbg !1035 {
  %1 = tail call i32 @BtlStage_IsReady() #12, !dbg !1038
  %2 = icmp eq i32 %1, 0, !dbg !1040
  br i1 %2, label %15, label %3, !dbg !1041

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1042
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1043
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1043
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1044
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1044
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !1045
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1046
    #dbg_value(i32 %10, !1037, !DIExpression(), !1047)
  %11 = icmp eq i32 %10, 2, !dbg !1048
  %12 = select i1 %11, i32 3, i32 -1, !dbg !1048
  %13 = icmp eq i32 %10, 1, !dbg !1048
  %14 = select i1 %13, i32 15, i32 %12, !dbg !1048
  br label %15, !dbg !1048

15:                                               ; preds = %3, %0
  %16 = phi i32 [ -1, %0 ], [ %14, %3 ], !dbg !1047
  ret i32 %16, !dbg !1050
}

; Function Attrs: noimplicitfloat
declare !dbg !1051 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_UpdateTimers() local_unnamed_addr #2 !dbg !1052 {
  %1 = tail call ptr @Battle_GetWork() #12, !dbg !1066
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !1068
  %3 = load i64, ptr %2, align 8, !dbg !1068
  %4 = and i64 %3, 256, !dbg !1069
  %5 = icmp eq i64 %4, 0, !dbg !1070
  br i1 %5, label %6, label %33, !dbg !1071

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1072
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1074
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1074
  %10 = icmp eq i32 %9, 0, !dbg !1075
  br i1 %10, label %33, label %11, !dbg !1076

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !1077
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1078
    #dbg_value(ptr addrspace(271) %13, !1055, !DIExpression(), !1079)
    #dbg_value(i32 0, !1054, !DIExpression(), !1079)
  br label %14, !dbg !1080

14:                                               ; preds = %11, %27
  %15 = phi i32 [ %28, %27 ], [ 0, %11 ]
    #dbg_value(i32 %15, !1054, !DIExpression(), !1079)
  %16 = getelementptr inbounds nuw %struct.StgTimer, ptr addrspace(271) %13, i32 %15, !dbg !1081
    #dbg_value(ptr addrspace(271) %16, !1065, !DIExpression(), !1079)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !1084
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !1085
  %19 = fadd float %18, 0x3FC1111100000000, !dbg !1086
  store float %19, ptr addrspace(271) %17, align 4, !dbg !1087
  %20 = load i16, ptr addrspace(271) %16, align 4, !dbg !1088
  %21 = and i16 %20, -5, !dbg !1089
  store i16 %21, ptr addrspace(271) %16, align 4, !dbg !1090
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !1091
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !1091
  %24 = fcmp olt float %23, %19, !dbg !1093
  br i1 %24, label %25, label %27, !dbg !1094

25:                                               ; preds = %14
  %26 = or i16 %20, 4, !dbg !1095
  store i16 %26, ptr addrspace(271) %16, align 4, !dbg !1097
  store float 0.000000e+00, ptr addrspace(271) %17, align 4, !dbg !1098
  br label %27, !dbg !1099

27:                                               ; preds = %14, %25
  %28 = add nuw i32 %15, 1, !dbg !1100
    #dbg_value(i32 %28, !1054, !DIExpression(), !1079)
  %29 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1101
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !1102
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1102
  %32 = icmp ult i32 %28, %31, !dbg !1103
  br i1 %32, label %14, label %33, !dbg !1104, !llvm.loop !1105

33:                                               ; preds = %27, %6, %0
  ret void, !dbg !1107
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlStage_Update() local_unnamed_addr #2 !dbg !1108 {
  %1 = tail call ptr @Battle_GetWork() #12, !dbg !1109
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !1111
  %3 = load i64, ptr %2, align 8, !dbg !1111
  %4 = and i64 %3, 8192, !dbg !1112
  %5 = icmp eq i64 %4, 0, !dbg !1113
  br i1 %5, label %6, label %44, !dbg !1114

6:                                                ; preds = %0
  %7 = tail call ptr @Battle_GetWork() #12, !dbg !1115
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !1117
  %9 = load i64, ptr %8, align 8, !dbg !1117
  %10 = and i64 %9, 256, !dbg !1118
  %11 = icmp eq i64 %10, 0, !dbg !1119
  br i1 %11, label %12, label %39, !dbg !1120

12:                                               ; preds = %6
  %13 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1121
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !1122
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1122
  %16 = icmp eq i32 %15, 0, !dbg !1123
  br i1 %16, label %39, label %17, !dbg !1124

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !1125
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !1126
    #dbg_value(ptr addrspace(271) %19, !1055, !DIExpression(), !1127)
    #dbg_value(i32 0, !1054, !DIExpression(), !1127)
  br label %20, !dbg !1128

20:                                               ; preds = %33, %17
  %21 = phi i32 [ %34, %33 ], [ 0, %17 ]
    #dbg_value(i32 %21, !1054, !DIExpression(), !1127)
  %22 = getelementptr inbounds nuw %struct.StgTimer, ptr addrspace(271) %19, i32 %21, !dbg !1129
    #dbg_value(ptr addrspace(271) %22, !1065, !DIExpression(), !1127)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !1130
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !1131
  %25 = fadd float %24, 0x3FC1111100000000, !dbg !1132
  store float %25, ptr addrspace(271) %23, align 4, !dbg !1133
  %26 = load i16, ptr addrspace(271) %22, align 4, !dbg !1134
  %27 = and i16 %26, -5, !dbg !1135
  store i16 %27, ptr addrspace(271) %22, align 4, !dbg !1136
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !1137
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !1137
  %30 = fcmp olt float %29, %25, !dbg !1138
  br i1 %30, label %31, label %33, !dbg !1139

31:                                               ; preds = %20
  %32 = or i16 %26, 4, !dbg !1140
  store i16 %32, ptr addrspace(271) %22, align 4, !dbg !1141
  store float 0.000000e+00, ptr addrspace(271) %23, align 4, !dbg !1142
  br label %33, !dbg !1143

33:                                               ; preds = %31, %20
  %34 = add nuw i32 %21, 1, !dbg !1144
    #dbg_value(i32 %34, !1054, !DIExpression(), !1127)
  %35 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1145
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 16, !dbg !1146
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1146
  %38 = icmp ult i32 %34, %37, !dbg !1147
  br i1 %38, label %20, label %39, !dbg !1148, !llvm.loop !1149

39:                                               ; preds = %33, %6, %12
  tail call void @BtlStage_UpdateObjs() #12, !dbg !1151
  %40 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 24), align 4, !dbg !1152
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !1156
  br i1 %41, label %43, label %42, !dbg !1157

42:                                               ; preds = %39
  %p32fix.1 = addrspacecast ptr addrspace(271) %40 to ptr
  tail call void %p32fix.1() #12, !dbg !1158
  br label %43, !dbg !1160

43:                                               ; preds = %39, %42
  tail call void @StgModel_UpdateAnims() #12, !dbg !1161
  tail call void @StgRigid_Update() #12, !dbg !1162
  br label %44, !dbg !1163

44:                                               ; preds = %0, %43
  ret void, !dbg !1164
}

; Function Attrs: noimplicitfloat
declare !dbg !1165 dso_local void @BtlStage_UpdateObjs() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update() local_unnamed_addr #2 !dbg !1154 {
  %1 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 24), align 4, !dbg !1166
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1167
  br i1 %2, label %4, label %3, !dbg !1168

3:                                                ; preds = %0
  %p32fix.2 = addrspacecast ptr addrspace(271) %1 to ptr
  tail call void %p32fix.2() #12, !dbg !1169
  br label %4, !dbg !1170

4:                                                ; preds = %3, %0
  ret void, !dbg !1171
}

; Function Attrs: noimplicitfloat
declare !dbg !1172 dso_local void @StgModel_UpdateAnims() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1173 dso_local void @StgRigid_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_SetBgmVolume(i32 noundef %0) local_unnamed_addr #2 !dbg !1174 {
    #dbg_value(i32 %0, !1178, !DIExpression(), !1179)
  %2 = sitofp i32 %0 to float, !dbg !1180
  %3 = load float, ptr @gStgAmb, align 4, !dbg !1181
  %4 = fmul float %3, %2, !dbg !1182
  %5 = fmul float %4, 0x3FB9999980000000, !dbg !1183
  %6 = fptosi float %5 to i32, !dbg !1184
  tail call void @MapBgm_SetVolume(i32 noundef %6) #12, !dbg !1185
  ret void, !dbg !1186
}

; Function Attrs: noimplicitfloat
declare !dbg !1187 dso_local void @MapBgm_SetVolume(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @StgAmb_PlaySe(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !1189 {
    #dbg_value(i32 %0, !1193, !DIExpression(), !1198)
    #dbg_value(i32 %1, !1194, !DIExpression(), !1198)
    #dbg_value(i32 %2, !1195, !DIExpression(), !1198)
    #dbg_value(i32 %3, !1196, !DIExpression(), !1198)
    #dbg_value(i32 %4, !1197, !DIExpression(), !1198)
  %6 = sitofp i32 %2 to float, !dbg !1199
  %7 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 8), align 4, !dbg !1200
  %8 = fmul float %7, %6, !dbg !1201
  %9 = fptosi float %8 to i32, !dbg !1202
  %10 = tail call i32 @Snd_PlaySeEx(i32 noundef %0, i32 noundef %1, i32 noundef %9, i32 noundef %3, i32 noundef %4) #12, !dbg !1203
  ret i32 %10, !dbg !1204
}

; Function Attrs: noimplicitfloat
declare !dbg !1205 dso_local i32 @Snd_PlaySeEx(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @StgAmb_Falloff(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #4 !dbg !1207 {
    #dbg_value(float %0, !1211, !DIExpression(), !1215)
    #dbg_value(float %1, !1212, !DIExpression(), !1215)
    #dbg_value(float %2, !1213, !DIExpression(), !1215)
  %4 = fcmp olt float %2, %0, !dbg !1216
  br i1 %4, label %12, label %5, !dbg !1218

5:                                                ; preds = %3
  %6 = fcmp olt float %1, %0, !dbg !1219
  br i1 %6, label %7, label %12, !dbg !1221

7:                                                ; preds = %5
  %8 = fsub float %0, %1, !dbg !1222
  %9 = fsub float %2, %1, !dbg !1224
  %10 = fdiv float %8, %9, !dbg !1225
  %11 = fsub float 1.000000e+00, %10, !dbg !1226
    #dbg_value(float %11, !1214, !DIExpression(), !1215)
  br label %12, !dbg !1227

12:                                               ; preds = %5, %3, %7
  %13 = phi float [ 0.000000e+00, %3 ], [ %11, %7 ], [ 1.000000e+00, %5 ], !dbg !1228
    #dbg_value(float %13, !1214, !DIExpression(), !1215)
  ret float %13, !dbg !1229
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update00() #2 !dbg !1230 {
    #dbg_value(i32 80, !1178, !DIExpression(), !1231)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1233
  %2 = fmul float %1, 8.000000e+01, !dbg !1234
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1235
  %4 = fptosi float %3 to i32, !dbg !1236
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1237
  ret void, !dbg !1238
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update01() #2 !dbg !1239 {
    #dbg_value(i32 80, !1178, !DIExpression(), !1240)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1242
  %2 = fmul float %1, 8.000000e+01, !dbg !1243
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1244
  %4 = fptosi float %3 to i32, !dbg !1245
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1246
  ret void, !dbg !1247
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update02() #2 !dbg !1248 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !1256
    #dbg_assign(i1 poison, !1250, !DIExpression(), !1256, ptr %1, !DIExpression(), !1257)
  %2 = alloca [4 x float], align 16, !DIAssignID !1258
    #dbg_assign(i1 poison, !1251, !DIExpression(), !1258, ptr %2, !DIExpression(), !1257)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !1259
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1260
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1261
    #dbg_value(ptr addrspace(271) %3, !1252, !DIExpression(), !1257)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1262
  br i1 %4, label %41, label %5, !dbg !1263

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1264
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1265
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %7) #12, !dbg !1266
  %8 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !1267
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1268
  %10 = load float, ptr %9, align 4, !dbg !1268
  %11 = load float, ptr %2, align 16, !dbg !1270
  %12 = fcmp olt float %10, %11, !dbg !1271
  br i1 %12, label %13, label %23, !dbg !1272

13:                                               ; preds = %5
  %14 = fsub float %11, %10, !dbg !1273
    #dbg_value(float %14, !1211, !DIExpression(), !1275)
    #dbg_value(float 2.000000e+01, !1212, !DIExpression(), !1275)
    #dbg_value(float 1.800000e+02, !1213, !DIExpression(), !1275)
  %15 = fcmp ogt float %14, 1.800000e+02, !dbg !1277
  br i1 %15, label %33, label %16, !dbg !1278

16:                                               ; preds = %13
  %17 = fcmp ogt float %14, 2.000000e+01, !dbg !1279
  br i1 %17, label %18, label %33, !dbg !1280

18:                                               ; preds = %16
  %19 = fadd float %14, -2.000000e+01, !dbg !1281
  %20 = fdiv float %19, 1.600000e+02, !dbg !1282
  %21 = fsub float 1.000000e+00, %20, !dbg !1283
    #dbg_value(float %21, !1214, !DIExpression(), !1275)
  %22 = fmul float %21, 1.280000e+02, !dbg !1284
  br label %33, !dbg !1285

23:                                               ; preds = %5
  %24 = fsub float %10, %11, !dbg !1286
    #dbg_value(float %24, !1211, !DIExpression(), !1288)
    #dbg_value(float 2.000000e+01, !1212, !DIExpression(), !1288)
    #dbg_value(float 2.500000e+02, !1213, !DIExpression(), !1288)
  %25 = fcmp ogt float %24, 2.500000e+02, !dbg !1290
  br i1 %25, label %33, label %26, !dbg !1291

26:                                               ; preds = %23
  %27 = fcmp ogt float %24, 2.000000e+01, !dbg !1292
  br i1 %27, label %28, label %33, !dbg !1293

28:                                               ; preds = %26
  %29 = fadd float %24, -2.000000e+01, !dbg !1294
  %30 = fdiv float %29, 2.300000e+02, !dbg !1295
  %31 = fsub float 1.000000e+00, %30, !dbg !1296
    #dbg_value(float %31, !1214, !DIExpression(), !1288)
  %32 = fmul float %31, 9.600000e+01, !dbg !1297
  br label %33, !dbg !1298

33:                                               ; preds = %28, %26, %23, %18, %16, %13
  %34 = phi float [ 1.280000e+02, %16 ], [ 0.000000e+00, %13 ], [ %22, %18 ], [ 0.000000e+00, %23 ], [ %32, %28 ], [ 9.600000e+01, %26 ], !dbg !1299
    #dbg_value(float %34, !1253, !DIExpression(), !1300)
  %35 = fptosi float %34 to i32, !dbg !1301
    #dbg_value(i32 %35, !1178, !DIExpression(), !1302)
  %36 = sitofp i32 %35 to float, !dbg !1304
  %37 = load float, ptr @gStgAmb, align 4, !dbg !1305
  %38 = fmul float %37, %36, !dbg !1306
  %39 = fmul float %38, 0x3FB9999980000000, !dbg !1307
  %40 = fptosi float %39 to i32, !dbg !1308
  call void @MapBgm_SetVolume(i32 noundef %40) #12, !dbg !1309
  br label %41, !dbg !1310

41:                                               ; preds = %33, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1311
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !1311
  ret void, !dbg !1312
}

; Function Attrs: noimplicitfloat
declare !dbg !1313 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1317 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update03() #2 !dbg !1321 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !1334
    #dbg_assign(i1 poison, !1323, !DIExpression(), !1334, ptr %1, !DIExpression(), !1335)
  %2 = alloca [4 x float], align 16, !DIAssignID !1336
    #dbg_assign(i1 poison, !1324, !DIExpression(), !1336, ptr %2, !DIExpression(), !1335)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !1337
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1338
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), !1325, !DIExpression(), !1335)
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1339
    #dbg_value(ptr addrspace(271) %3, !1326, !DIExpression(), !1335)
  %4 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1340
  %5 = icmp eq i32 %4, 0, !dbg !1342
  br i1 %5, label %6, label %10, !dbg !1343

6:                                                ; preds = %0
  %7 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 65535) #12, !dbg !1344
  %8 = srem i32 %7, 90, !dbg !1346
  %9 = add nsw i32 %8, 90, !dbg !1347
  br label %10, !dbg !1348

10:                                               ; preds = %6, %0
  %11 = phi i32 [ %9, %6 ], [ %4, %0 ], !dbg !1349
  %12 = add nsw i32 %11, -1, !dbg !1350
  store i32 %12, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1351
  %13 = icmp slt i32 %11, 2, !dbg !1352
  br i1 %13, label %14, label %25, !dbg !1353

14:                                               ; preds = %10
  %15 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 65535) #12, !dbg !1354
  %16 = srem i32 %15, 90, !dbg !1355
  %17 = add nsw i32 %16, 90, !dbg !1356
  store i32 %17, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1357
  %18 = tail call i32 @Rand_IntRange(i32 noundef 63, i32 noundef 127) #12, !dbg !1358
    #dbg_value(i32 %18, !1327, !DIExpression(), !1359)
  %19 = tail call i32 @Rand_IntRange(i32 noundef -15, i32 noundef 15) #12, !dbg !1360
    #dbg_value(i32 %19, !1330, !DIExpression(), !1359)
    #dbg_value(i32 8, !1193, !DIExpression(), !1361)
    #dbg_value(i32 10, !1194, !DIExpression(), !1361)
    #dbg_value(i32 %18, !1195, !DIExpression(), !1361)
    #dbg_value(i32 %19, !1196, !DIExpression(), !1361)
    #dbg_value(i32 0, !1197, !DIExpression(), !1361)
  %20 = sitofp i32 %18 to float, !dbg !1363
  %21 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 8), align 4, !dbg !1364
  %22 = fmul float %21, %20, !dbg !1365
  %23 = fptosi float %22 to i32, !dbg !1366
  %24 = tail call i32 @Snd_PlaySeEx(i32 noundef 8, i32 noundef 10, i32 noundef %23, i32 noundef %19, i32 noundef 0) #12, !dbg !1367
  br label %25, !dbg !1368

25:                                               ; preds = %14, %10
  %26 = icmp eq ptr addrspace(271) %3, null, !dbg !1369
  br i1 %26, label %53, label %27, !dbg !1370

27:                                               ; preds = %25
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1371
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1372
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %29) #12, !dbg !1373
  %30 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !1374
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1375
  %32 = load float, ptr %31, align 4, !dbg !1375
  %33 = load float, ptr %2, align 16, !dbg !1377
  %34 = fcmp olt float %32, %33, !dbg !1378
  %35 = fsub float %33, %32, !dbg !1379
  %36 = fsub float %32, %33, !dbg !1379
  %37 = select i1 %34, float %35, float %36, !dbg !1379
    #dbg_value(float %37, !1331, !DIExpression(), !1380)
    #dbg_value(float %37, !1211, !DIExpression(), !1381)
    #dbg_value(float 0.000000e+00, !1212, !DIExpression(), !1381)
    #dbg_value(float 7.000000e+02, !1213, !DIExpression(), !1381)
  %38 = fcmp ogt float %37, 7.000000e+02, !dbg !1383
  br i1 %38, label %47, label %39, !dbg !1384

39:                                               ; preds = %27
  %40 = fcmp ogt float %37, 0.000000e+00, !dbg !1385
  br i1 %40, label %41, label %47, !dbg !1386

41:                                               ; preds = %39
  %42 = fdiv float %37, 7.000000e+02, !dbg !1387
  %43 = fsub float 1.000000e+00, %42, !dbg !1388
    #dbg_value(float %43, !1214, !DIExpression(), !1381)
  %44 = fmul float %43, 1.280000e+02, !dbg !1389
  %45 = fptosi float %44 to i32, !dbg !1390
  %46 = sitofp i32 %45 to float, !dbg !1391
  br label %47, !dbg !1393

47:                                               ; preds = %27, %39, %41
  %48 = phi float [ 0.000000e+00, %27 ], [ %46, %41 ], [ 1.280000e+02, %39 ], !dbg !1394
    #dbg_value(float poison, !1214, !DIExpression(), !1381)
    #dbg_value(i32 poison, !1178, !DIExpression(), !1395)
  %49 = load float, ptr @gStgAmb, align 4, !dbg !1396
  %50 = fmul float %48, %49, !dbg !1397
  %51 = fmul float %50, 0x3FB9999980000000, !dbg !1398
  %52 = fptosi float %51 to i32, !dbg !1399
  call void @MapBgm_SetVolume(i32 noundef %52) #12, !dbg !1400
  br label %53, !dbg !1401

53:                                               ; preds = %47, %25
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1402
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !1402
  ret void, !dbg !1403
}

; Function Attrs: noimplicitfloat
declare !dbg !1404 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update04() #2 !dbg !1408 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), !1410, !DIExpression(), !1415)
  %1 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1416
  %2 = icmp eq i32 %1, 0, !dbg !1418
  br i1 %2, label %3, label %7, !dbg !1419

3:                                                ; preds = %0
  %4 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 65535) #12, !dbg !1420
  %5 = srem i32 %4, 90, !dbg !1422
  %6 = add nsw i32 %5, 90, !dbg !1423
  br label %7, !dbg !1424

7:                                                ; preds = %3, %0
  %8 = phi i32 [ %6, %3 ], [ %1, %0 ], !dbg !1425
  %9 = add nsw i32 %8, -1, !dbg !1426
  store i32 %9, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1427
  %10 = icmp slt i32 %8, 2, !dbg !1428
  br i1 %10, label %11, label %23, !dbg !1429

11:                                               ; preds = %7
  %12 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 65535) #12, !dbg !1430
  %13 = srem i32 %12, 90, !dbg !1431
  %14 = add nsw i32 %13, 90, !dbg !1432
  store i32 %14, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1433
  %15 = tail call i32 @Rand_IntRange(i32 noundef 63, i32 noundef 127) #12, !dbg !1434
    #dbg_value(i32 %15, !1411, !DIExpression(), !1435)
  %16 = tail call i32 @Rand_IntRange(i32 noundef -15, i32 noundef 15) #12, !dbg !1436
    #dbg_value(i32 %16, !1414, !DIExpression(), !1435)
  %17 = ashr i32 %15, 2, !dbg !1437
    #dbg_value(i32 8, !1193, !DIExpression(), !1438)
    #dbg_value(i32 10, !1194, !DIExpression(), !1438)
    #dbg_value(i32 %17, !1195, !DIExpression(), !1438)
    #dbg_value(i32 %16, !1196, !DIExpression(), !1438)
    #dbg_value(i32 0, !1197, !DIExpression(), !1438)
  %18 = sitofp i32 %17 to float, !dbg !1440
  %19 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 8), align 4, !dbg !1441
  %20 = fmul float %19, %18, !dbg !1442
  %21 = fptosi float %20 to i32, !dbg !1443
  %22 = tail call i32 @Snd_PlaySeEx(i32 noundef 8, i32 noundef 10, i32 noundef %21, i32 noundef %16, i32 noundef 0) #12, !dbg !1444
  br label %23, !dbg !1445

23:                                               ; preds = %11, %7
    #dbg_value(i32 63, !1178, !DIExpression(), !1446)
  %24 = load float, ptr @gStgAmb, align 4, !dbg !1448
  %25 = fmul float %24, 6.300000e+01, !dbg !1449
  %26 = fmul float %25, 0x3FB9999980000000, !dbg !1450
  %27 = fptosi float %26 to i32, !dbg !1451
  tail call void @MapBgm_SetVolume(i32 noundef %27) #12, !dbg !1452
  ret void, !dbg !1453
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update05() #2 !dbg !1454 {
    #dbg_value(i32 80, !1178, !DIExpression(), !1455)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1457
  %2 = fmul float %1, 8.000000e+01, !dbg !1458
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1459
  %4 = fptosi float %3 to i32, !dbg !1460
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1461
  ret void, !dbg !1462
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update06() #2 !dbg !1463 {
    #dbg_value(i32 80, !1178, !DIExpression(), !1464)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1466
  %2 = fmul float %1, 8.000000e+01, !dbg !1467
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1468
  %4 = fptosi float %3 to i32, !dbg !1469
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1470
  ret void, !dbg !1471
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update07() #2 !dbg !1472 {
    #dbg_value(i32 64, !1178, !DIExpression(), !1473)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1475
  %2 = fmul float %1, 6.400000e+01, !dbg !1476
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1477
  %4 = fptosi float %3 to i32, !dbg !1478
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1479
  ret void, !dbg !1480
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update08() #2 !dbg !1481 {
    #dbg_value(i32 80, !1178, !DIExpression(), !1482)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1484
  %2 = fmul float %1, 8.000000e+01, !dbg !1485
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1486
  %4 = fptosi float %3 to i32, !dbg !1487
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1488
  ret void, !dbg !1489
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update09() #2 !dbg !1490 {
    #dbg_value(i32 128, !1178, !DIExpression(), !1491)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1493
  %2 = fmul float %1, 1.280000e+02, !dbg !1494
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1495
  %4 = fptosi float %3 to i32, !dbg !1496
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1497
  ret void, !dbg !1498
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update10() #2 !dbg !2 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !1499
    #dbg_assign(i1 poison, !79, !DIExpression(), !1499, ptr %1, !DIExpression(), !1500)
  %2 = alloca %struct.StgAmbPath, align 16, !DIAssignID !1501
    #dbg_assign(i1 poison, !86, !DIExpression(), !1501, ptr %2, !DIExpression(), !1500)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1502
    #dbg_assign(i1 poison, !94, !DIExpression(), !1502, ptr %3, !DIExpression(), !1500)
  %4 = alloca [4 x float], align 16, !DIAssignID !1503
    #dbg_assign(i1 poison, !95, !DIExpression(), !1503, ptr %4, !DIExpression(), !1500)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !1504
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1505
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1506
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1507
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), !97, !DIExpression(), !1500)
  %5 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1508
    #dbg_value(ptr addrspace(271) %5, !110, !DIExpression(), !1500)
  %6 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1509
  %7 = icmp eq i32 %6, 0, !dbg !1511
  br i1 %7, label %8, label %12, !dbg !1512

8:                                                ; preds = %0
  %9 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 65535) #12, !dbg !1513
  %10 = srem i32 %9, 90, !dbg !1515
  %11 = add nsw i32 %10, 90, !dbg !1516
  br label %12, !dbg !1517

12:                                               ; preds = %8, %0
  %13 = phi i32 [ %11, %8 ], [ %6, %0 ], !dbg !1518
  %14 = add nsw i32 %13, -1, !dbg !1519
  store i32 %14, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1520
  %15 = icmp slt i32 %13, 2, !dbg !1521
  br i1 %15, label %16, label %28, !dbg !1522

16:                                               ; preds = %12
  %17 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 65535) #12, !dbg !1523
  %18 = srem i32 %17, 90, !dbg !1524
  %19 = add nsw i32 %18, 90, !dbg !1525
  store i32 %19, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1526
  %20 = tail call i32 @Rand_IntRange(i32 noundef 63, i32 noundef 127) #12, !dbg !1527
    #dbg_value(i32 %20, !146, !DIExpression(), !1528)
  %21 = tail call i32 @Rand_IntRange(i32 noundef -15, i32 noundef 15) #12, !dbg !1529
    #dbg_value(i32 %21, !149, !DIExpression(), !1528)
  %22 = ashr i32 %20, 2, !dbg !1530
    #dbg_value(i32 8, !1193, !DIExpression(), !1531)
    #dbg_value(i32 10, !1194, !DIExpression(), !1531)
    #dbg_value(i32 %22, !1195, !DIExpression(), !1531)
    #dbg_value(i32 %21, !1196, !DIExpression(), !1531)
    #dbg_value(i32 0, !1197, !DIExpression(), !1531)
  %23 = sitofp i32 %22 to float, !dbg !1533
  %24 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 8), align 4, !dbg !1534
  %25 = fmul float %24, %23, !dbg !1535
  %26 = fptosi float %25 to i32, !dbg !1536
  %27 = tail call i32 @Snd_PlaySeEx(i32 noundef 8, i32 noundef 10, i32 noundef %26, i32 noundef %21, i32 noundef 0) #12, !dbg !1537
  br label %28, !dbg !1538

28:                                               ; preds = %16, %12
  %29 = icmp eq ptr addrspace(271) %5, null, !dbg !1539
  br i1 %29, label %106, label %30, !dbg !1541

30:                                               ; preds = %28
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !1542
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1544
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %32) #12, !dbg !1545
  %33 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %4) #12, !dbg !1546
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1547
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1547
  %36 = load float, ptr %35, align 4, !dbg !1547
  %37 = load float, ptr %4, align 16, !dbg !1549
  %38 = fcmp olt float %36, %37, !dbg !1550
  br i1 %38, label %39, label %48, !dbg !1551

39:                                               ; preds = %30
  %40 = fsub float %37, %36, !dbg !1552
    #dbg_value(float %40, !1211, !DIExpression(), !1554)
    #dbg_value(float 2.000000e+01, !1212, !DIExpression(), !1554)
    #dbg_value(float 1.800000e+02, !1213, !DIExpression(), !1554)
  %41 = fcmp ogt float %40, 1.800000e+02, !dbg !1556
  br i1 %41, label %57, label %42, !dbg !1557

42:                                               ; preds = %39
  %43 = fcmp ogt float %40, 2.000000e+01, !dbg !1558
  br i1 %43, label %44, label %57, !dbg !1559

44:                                               ; preds = %42
  %45 = fadd float %40, -2.000000e+01, !dbg !1560
  %46 = fdiv float %45, 1.600000e+02, !dbg !1561
  %47 = fsub float 1.000000e+00, %46, !dbg !1562
    #dbg_value(float %47, !1214, !DIExpression(), !1554)
  br label %57, !dbg !1563

48:                                               ; preds = %30
  %49 = fsub float %36, %37, !dbg !1564
    #dbg_value(float %49, !1211, !DIExpression(), !1566)
    #dbg_value(float 2.000000e+01, !1212, !DIExpression(), !1566)
    #dbg_value(float 2.500000e+02, !1213, !DIExpression(), !1566)
  %50 = fcmp ogt float %49, 2.500000e+02, !dbg !1568
  br i1 %50, label %57, label %51, !dbg !1569

51:                                               ; preds = %48
  %52 = fcmp ogt float %49, 2.000000e+01, !dbg !1570
  br i1 %52, label %53, label %57, !dbg !1571

53:                                               ; preds = %51
  %54 = fadd float %49, -2.000000e+01, !dbg !1572
  %55 = fdiv float %54, 2.300000e+02, !dbg !1573
  %56 = fsub float 1.000000e+00, %55, !dbg !1574
    #dbg_value(float %56, !1214, !DIExpression(), !1566)
  br label %57, !dbg !1575

57:                                               ; preds = %53, %51, %48, %44, %42, %39
  %58 = phi float [ 1.000000e+00, %42 ], [ 0.000000e+00, %39 ], [ %47, %44 ], [ 0.000000e+00, %48 ], [ %56, %53 ], [ 1.000000e+00, %51 ], !dbg !1576
    #dbg_value(float %58, !142, !DIExpression(), !1500)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %2, ptr noundef nonnull align 16 dereferenceable(128) @StgAmb_Update10.sPath, i64 128, i1 false), !dbg !1577, !DIAssignID !1578
    #dbg_assign(i1 poison, !86, !DIExpression(), !1578, ptr %2, !DIExpression(), !1500)
    #dbg_value(float 0.000000e+00, !143, !DIExpression(), !1500)
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %34) #12, !dbg !1579
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1580
  store float 0.000000e+00, ptr %59, align 4, !dbg !1581, !DIAssignID !1582
    #dbg_assign(float 0.000000e+00, !94, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1582, ptr %59, !DIExpression(), !1500)
    #dbg_value(i64 0, !145, !DIExpression(), !1500)
  %60 = call float @Vec3_Dist(ptr noundef nonnull %2, ptr noundef nonnull %3) #12, !dbg !1583
    #dbg_value(float %60, !144, !DIExpression(), !1500)
    #dbg_value(float %60, !143, !DIExpression(), !1500)
    #dbg_value(i64 1, !145, !DIExpression(), !1500)
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1586
  %62 = call float @Vec3_Dist(ptr noundef nonnull %61, ptr noundef nonnull %3) #12, !dbg !1587
    #dbg_value(float %62, !144, !DIExpression(), !1500)
  %63 = fcmp olt float %62, %60, !dbg !1588
  %64 = select i1 %63, float %62, float %60, !dbg !1591
    #dbg_value(float %64, !143, !DIExpression(), !1500)
    #dbg_value(i64 2, !145, !DIExpression(), !1500)
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1586
  %66 = call float @Vec3_Dist(ptr noundef nonnull %65, ptr noundef nonnull %3) #12, !dbg !1592
    #dbg_value(float %66, !144, !DIExpression(), !1500)
  %67 = fcmp olt float %66, %64, !dbg !1593
  %68 = select i1 %67, float %66, float %64, !dbg !1594
    #dbg_value(float %68, !143, !DIExpression(), !1500)
    #dbg_value(i64 3, !145, !DIExpression(), !1500)
  %69 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1586
  %70 = call float @Vec3_Dist(ptr noundef nonnull %69, ptr noundef nonnull %3) #12, !dbg !1595
    #dbg_value(float %70, !144, !DIExpression(), !1500)
  %71 = fcmp olt float %70, %68, !dbg !1596
  %72 = select i1 %71, float %70, float %68, !dbg !1597
    #dbg_value(float %72, !143, !DIExpression(), !1500)
    #dbg_value(i64 4, !145, !DIExpression(), !1500)
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !1586
  %74 = call float @Vec3_Dist(ptr noundef nonnull %73, ptr noundef nonnull %3) #12, !dbg !1598
    #dbg_value(float %74, !144, !DIExpression(), !1500)
  %75 = fcmp olt float %74, %72, !dbg !1599
  %76 = select i1 %75, float %74, float %72, !dbg !1600
    #dbg_value(float %76, !143, !DIExpression(), !1500)
    #dbg_value(i64 5, !145, !DIExpression(), !1500)
  %77 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !1586
  %78 = call float @Vec3_Dist(ptr noundef nonnull %77, ptr noundef nonnull %3) #12, !dbg !1601
    #dbg_value(float %78, !144, !DIExpression(), !1500)
  %79 = fcmp olt float %78, %76, !dbg !1602
  %80 = select i1 %79, float %78, float %76, !dbg !1603
    #dbg_value(float %80, !143, !DIExpression(), !1500)
    #dbg_value(i64 6, !145, !DIExpression(), !1500)
  %81 = getelementptr inbounds nuw i8, ptr %2, i64 96, !dbg !1586
  %82 = call float @Vec3_Dist(ptr noundef nonnull %81, ptr noundef nonnull %3) #12, !dbg !1604
    #dbg_value(float %82, !144, !DIExpression(), !1500)
  %83 = fcmp olt float %82, %80, !dbg !1605
  %84 = select i1 %83, float %82, float %80, !dbg !1606
    #dbg_value(float %84, !143, !DIExpression(), !1500)
    #dbg_value(i64 7, !145, !DIExpression(), !1500)
  %85 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !1586
  %86 = call float @Vec3_Dist(ptr noundef nonnull %85, ptr noundef nonnull %3) #12, !dbg !1607
    #dbg_value(float %86, !144, !DIExpression(), !1500)
  %87 = fcmp olt float %86, %84, !dbg !1608
  %88 = select i1 %87, float %86, float %84, !dbg !1609
    #dbg_value(float %88, !143, !DIExpression(), !1500)
    #dbg_value(i64 8, !145, !DIExpression(), !1500)
    #dbg_value(float %88, !1211, !DIExpression(), !1610)
    #dbg_value(float 2.800000e+02, !1212, !DIExpression(), !1610)
    #dbg_value(float 5.500000e+02, !1213, !DIExpression(), !1610)
  %89 = fcmp ogt float %88, 5.500000e+02, !dbg !1612
  br i1 %89, label %96, label %90, !dbg !1613

90:                                               ; preds = %57
  %91 = fcmp ogt float %88, 2.800000e+02, !dbg !1614
  br i1 %91, label %92, label %96, !dbg !1615

92:                                               ; preds = %90
  %93 = fadd float %88, -2.800000e+02, !dbg !1616
  %94 = fdiv float %93, 2.700000e+02, !dbg !1617
  %95 = fsub float 1.000000e+00, %94, !dbg !1618
    #dbg_value(float %95, !1214, !DIExpression(), !1610)
  br label %96, !dbg !1619

96:                                               ; preds = %57, %90, %92
  %97 = phi float [ 0.000000e+00, %57 ], [ %95, %92 ], [ 1.000000e+00, %90 ], !dbg !1620
    #dbg_value(float %97, !1214, !DIExpression(), !1610)
  %98 = fmul float %58, %97, !dbg !1621
    #dbg_value(float %98, !142, !DIExpression(), !1500)
  %99 = fmul float %98, 8.000000e+01, !dbg !1622
  %100 = fptosi float %99 to i32, !dbg !1623
    #dbg_value(i32 %100, !1178, !DIExpression(), !1624)
  %101 = sitofp i32 %100 to float, !dbg !1626
  %102 = load float, ptr @gStgAmb, align 4, !dbg !1627
  %103 = fmul float %102, %101, !dbg !1628
  %104 = fmul float %103, 0x3FB9999980000000, !dbg !1629
  %105 = fptosi float %104 to i32, !dbg !1630
  call void @MapBgm_SetVolume(i32 noundef %105) #12, !dbg !1631
  br label %106, !dbg !1632

106:                                              ; preds = %96, %28
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1633
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1633
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1633
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !1633
  ret void, !dbg !1634
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !1635 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update11() #2 !dbg !1638 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !1646
    #dbg_assign(i1 poison, !1640, !DIExpression(), !1646, ptr %1, !DIExpression(), !1647)
  %2 = alloca [4 x float], align 16, !DIAssignID !1648
    #dbg_assign(i1 poison, !1641, !DIExpression(), !1648, ptr %2, !DIExpression(), !1647)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !1649
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1650
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1651
    #dbg_value(ptr addrspace(271) %3, !1642, !DIExpression(), !1647)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1652
  br i1 %4, label %32, label %5, !dbg !1653

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1654
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1655
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %7) #12, !dbg !1656
  %8 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !1657
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1658
  %10 = load float, ptr %9, align 4, !dbg !1658
  %11 = load float, ptr %2, align 16, !dbg !1660
  %12 = fcmp olt float %10, %11, !dbg !1661
  %13 = fsub float %11, %10, !dbg !1662
  %14 = fsub float %10, %11, !dbg !1662
  %15 = select i1 %12, float %13, float %14, !dbg !1662
    #dbg_value(float %15, !1643, !DIExpression(), !1663)
    #dbg_value(float %15, !1211, !DIExpression(), !1664)
    #dbg_value(float 2.000000e+01, !1212, !DIExpression(), !1664)
    #dbg_value(float 1.500000e+02, !1213, !DIExpression(), !1664)
  %16 = fcmp ogt float %15, 1.500000e+02, !dbg !1666
  br i1 %16, label %26, label %17, !dbg !1667

17:                                               ; preds = %5
  %18 = fcmp ogt float %15, 2.000000e+01, !dbg !1668
  br i1 %18, label %19, label %26, !dbg !1669

19:                                               ; preds = %17
  %20 = fadd float %15, -2.000000e+01, !dbg !1670
  %21 = fdiv float %20, 1.300000e+02, !dbg !1671
  %22 = fsub float 1.000000e+00, %21, !dbg !1672
    #dbg_value(float %22, !1214, !DIExpression(), !1664)
  %23 = fmul float %22, 1.280000e+02, !dbg !1673
  %24 = fptosi float %23 to i32, !dbg !1674
  %25 = sitofp i32 %24 to float, !dbg !1675
  br label %26, !dbg !1677

26:                                               ; preds = %5, %17, %19
  %27 = phi float [ 0.000000e+00, %5 ], [ %25, %19 ], [ 1.280000e+02, %17 ], !dbg !1678
    #dbg_value(float poison, !1214, !DIExpression(), !1664)
    #dbg_value(i32 poison, !1178, !DIExpression(), !1679)
  %28 = load float, ptr @gStgAmb, align 4, !dbg !1680
  %29 = fmul float %27, %28, !dbg !1681
  %30 = fmul float %29, 0x3FB9999980000000, !dbg !1682
  %31 = fptosi float %30 to i32, !dbg !1683
  call void @MapBgm_SetVolume(i32 noundef %31) #12, !dbg !1684
  br label %32, !dbg !1685

32:                                               ; preds = %26, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1686
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !1686
  ret void, !dbg !1687
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update12() #2 !dbg !1688 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !1696
    #dbg_assign(i1 poison, !1690, !DIExpression(), !1696, ptr %1, !DIExpression(), !1697)
  %2 = alloca [4 x float], align 16, !DIAssignID !1698
    #dbg_assign(i1 poison, !1691, !DIExpression(), !1698, ptr %2, !DIExpression(), !1697)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !1699
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1700
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1701
    #dbg_value(ptr addrspace(271) %3, !1692, !DIExpression(), !1697)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1702
  br i1 %4, label %32, label %5, !dbg !1703

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1704
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1705
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %7) #12, !dbg !1706
  %8 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !1707
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1708
  %10 = load float, ptr %9, align 4, !dbg !1708
  %11 = load float, ptr %2, align 16, !dbg !1710
  %12 = fcmp olt float %10, %11, !dbg !1711
  %13 = fsub float %11, %10, !dbg !1712
  %14 = fsub float %10, %11, !dbg !1712
  %15 = select i1 %12, float %13, float %14, !dbg !1712
    #dbg_value(float %15, !1693, !DIExpression(), !1713)
    #dbg_value(float %15, !1211, !DIExpression(), !1714)
    #dbg_value(float 2.000000e+01, !1212, !DIExpression(), !1714)
    #dbg_value(float 3.000000e+02, !1213, !DIExpression(), !1714)
  %16 = fcmp ogt float %15, 3.000000e+02, !dbg !1716
  br i1 %16, label %26, label %17, !dbg !1717

17:                                               ; preds = %5
  %18 = fcmp ogt float %15, 2.000000e+01, !dbg !1718
  br i1 %18, label %19, label %26, !dbg !1719

19:                                               ; preds = %17
  %20 = fadd float %15, -2.000000e+01, !dbg !1720
  %21 = fdiv float %20, 2.800000e+02, !dbg !1721
  %22 = fsub float 1.000000e+00, %21, !dbg !1722
    #dbg_value(float %22, !1214, !DIExpression(), !1714)
  %23 = fmul float %22, 9.600000e+01, !dbg !1723
  %24 = fptosi float %23 to i32, !dbg !1724
  %25 = sitofp i32 %24 to float, !dbg !1725
  br label %26, !dbg !1727

26:                                               ; preds = %5, %17, %19
  %27 = phi float [ 0.000000e+00, %5 ], [ %25, %19 ], [ 9.600000e+01, %17 ], !dbg !1728
    #dbg_value(float poison, !1214, !DIExpression(), !1714)
    #dbg_value(i32 poison, !1178, !DIExpression(), !1729)
  %28 = load float, ptr @gStgAmb, align 4, !dbg !1730
  %29 = fmul float %27, %28, !dbg !1731
  %30 = fmul float %29, 0x3FB9999980000000, !dbg !1732
  %31 = fptosi float %30 to i32, !dbg !1733
  call void @MapBgm_SetVolume(i32 noundef %31) #12, !dbg !1734
  br label %32, !dbg !1735

32:                                               ; preds = %26, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1736
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !1736
  ret void, !dbg !1737
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update13() #2 !dbg !1738 {
    #dbg_value(i32 0, !1178, !DIExpression(), !1739)
  tail call void @MapBgm_SetVolume(i32 noundef 0) #12, !dbg !1741
  ret void, !dbg !1742
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update14() #2 !dbg !1743 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !1751
    #dbg_assign(i1 poison, !1745, !DIExpression(), !1751, ptr %1, !DIExpression(), !1752)
  %2 = alloca [4 x float], align 16, !DIAssignID !1753
    #dbg_assign(i1 poison, !1746, !DIExpression(), !1753, ptr %2, !DIExpression(), !1752)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !1754
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1755
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1756
    #dbg_value(ptr addrspace(271) %3, !1747, !DIExpression(), !1752)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1757
  br i1 %4, label %32, label %5, !dbg !1758

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !1759
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1760
  call void @Mtx_InverseRT(ptr noundef nonnull %1, ptr noundef %7) #12, !dbg !1761
  %8 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !1762
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1763
  %10 = load float, ptr %9, align 4, !dbg !1763
  %11 = load float, ptr %2, align 16, !dbg !1765
  %12 = fcmp olt float %10, %11, !dbg !1766
  %13 = fsub float %11, %10, !dbg !1767
  %14 = fsub float %10, %11, !dbg !1767
  %15 = select i1 %12, float %13, float %14, !dbg !1767
    #dbg_value(float %15, !1748, !DIExpression(), !1768)
    #dbg_value(float %15, !1211, !DIExpression(), !1769)
    #dbg_value(float 2.000000e+01, !1212, !DIExpression(), !1769)
    #dbg_value(float 1.200000e+03, !1213, !DIExpression(), !1769)
  %16 = fcmp ogt float %15, 1.200000e+03, !dbg !1771
  br i1 %16, label %26, label %17, !dbg !1772

17:                                               ; preds = %5
  %18 = fcmp ogt float %15, 2.000000e+01, !dbg !1773
  br i1 %18, label %19, label %26, !dbg !1774

19:                                               ; preds = %17
  %20 = fadd float %15, -2.000000e+01, !dbg !1775
  %21 = fdiv float %20, 1.180000e+03, !dbg !1776
  %22 = fsub float 1.000000e+00, %21, !dbg !1777
    #dbg_value(float %22, !1214, !DIExpression(), !1769)
  %23 = fmul float %22, 9.600000e+01, !dbg !1778
  %24 = fptosi float %23 to i32, !dbg !1779
  %25 = sitofp i32 %24 to float, !dbg !1780
  br label %26, !dbg !1782

26:                                               ; preds = %5, %17, %19
  %27 = phi float [ 0.000000e+00, %5 ], [ %25, %19 ], [ 9.600000e+01, %17 ], !dbg !1783
    #dbg_value(float poison, !1214, !DIExpression(), !1769)
    #dbg_value(i32 poison, !1178, !DIExpression(), !1784)
  %28 = load float, ptr @gStgAmb, align 4, !dbg !1785
  %29 = fmul float %27, %28, !dbg !1786
  %30 = fmul float %29, 0x3FB9999980000000, !dbg !1787
  %31 = fptosi float %30 to i32, !dbg !1788
  call void @MapBgm_SetVolume(i32 noundef %31) #12, !dbg !1789
  br label %32, !dbg !1790

32:                                               ; preds = %26, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1791
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !1791
  ret void, !dbg !1792
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update15() #2 !dbg !1793 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), !1795, !DIExpression(), !1800)
  %1 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1801
  %2 = icmp eq i32 %1, 0, !dbg !1803
  br i1 %2, label %3, label %7, !dbg !1804

3:                                                ; preds = %0
  %4 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 65536) #12, !dbg !1805
  %5 = srem i32 %4, 90, !dbg !1807
  %6 = add nsw i32 %5, 90, !dbg !1808
  br label %7, !dbg !1809

7:                                                ; preds = %3, %0
  %8 = phi i32 [ %6, %3 ], [ %1, %0 ], !dbg !1810
  %9 = add nsw i32 %8, -1, !dbg !1811
  store i32 %9, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1812
  %10 = icmp slt i32 %8, 2, !dbg !1813
  br i1 %10, label %11, label %22, !dbg !1814

11:                                               ; preds = %7
  %12 = tail call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 65536) #12, !dbg !1815
  %13 = srem i32 %12, 90, !dbg !1816
  %14 = add nsw i32 %13, 90, !dbg !1817
  store i32 %14, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gStgAmb to ptr addrspace(271)), i32 12), align 4, !dbg !1818
  %15 = tail call i32 @Rand_IntRange(i32 noundef 95, i32 noundef 127) #12, !dbg !1819
    #dbg_value(i32 %15, !1796, !DIExpression(), !1820)
  %16 = tail call i32 @Rand_IntRange(i32 noundef -15, i32 noundef 15) #12, !dbg !1821
    #dbg_value(i32 %16, !1799, !DIExpression(), !1820)
    #dbg_value(i32 8, !1193, !DIExpression(), !1822)
    #dbg_value(i32 10, !1194, !DIExpression(), !1822)
    #dbg_value(i32 %15, !1195, !DIExpression(), !1822)
    #dbg_value(i32 %16, !1196, !DIExpression(), !1822)
    #dbg_value(i32 0, !1197, !DIExpression(), !1822)
  %17 = sitofp i32 %15 to float, !dbg !1824
  %18 = load float, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 8), align 4, !dbg !1825
  %19 = fmul float %18, %17, !dbg !1826
  %20 = fptosi float %19 to i32, !dbg !1827
  %21 = tail call i32 @Snd_PlaySeEx(i32 noundef 8, i32 noundef 10, i32 noundef %20, i32 noundef %16, i32 noundef 0) #12, !dbg !1828
  br label %22, !dbg !1829

22:                                               ; preds = %11, %7
    #dbg_value(i32 96, !1178, !DIExpression(), !1830)
  %23 = load float, ptr @gStgAmb, align 4, !dbg !1832
  %24 = fmul float %23, 9.600000e+01, !dbg !1833
  %25 = fmul float %24, 0x3FB9999980000000, !dbg !1834
  %26 = fptosi float %25 to i32, !dbg !1835
  tail call void @MapBgm_SetVolume(i32 noundef %26) #12, !dbg !1836
  ret void, !dbg !1837
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update16() #2 !dbg !1838 {
    #dbg_value(i32 127, !1178, !DIExpression(), !1839)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1841
  %2 = fmul float %1, 1.270000e+02, !dbg !1842
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1843
  %4 = fptosi float %3 to i32, !dbg !1844
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1845
  ret void, !dbg !1846
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update17() #2 !dbg !1847 {
    #dbg_value(i32 127, !1178, !DIExpression(), !1848)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1850
  %2 = fmul float %1, 1.270000e+02, !dbg !1851
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1852
  %4 = fptosi float %3 to i32, !dbg !1853
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1854
  ret void, !dbg !1855
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update18() #2 !dbg !1856 {
    #dbg_value(i32 127, !1178, !DIExpression(), !1857)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1859
  %2 = fmul float %1, 1.270000e+02, !dbg !1860
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1861
  %4 = fptosi float %3 to i32, !dbg !1862
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1863
  ret void, !dbg !1864
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update19() #2 !dbg !1865 {
    #dbg_value(i32 127, !1178, !DIExpression(), !1866)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1868
  %2 = fmul float %1, 1.270000e+02, !dbg !1869
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1870
  %4 = fptosi float %3 to i32, !dbg !1871
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1872
  ret void, !dbg !1873
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update20() #2 !dbg !1874 {
    #dbg_value(i32 127, !1178, !DIExpression(), !1875)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1877
  %2 = fmul float %1, 1.270000e+02, !dbg !1878
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1879
  %4 = fptosi float %3 to i32, !dbg !1880
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1881
  ret void, !dbg !1882
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update21() #2 !dbg !1883 {
    #dbg_value(i32 127, !1178, !DIExpression(), !1884)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1886
  %2 = fmul float %1, 1.270000e+02, !dbg !1887
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1888
  %4 = fptosi float %3 to i32, !dbg !1889
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1890
  ret void, !dbg !1891
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Update22() #2 !dbg !1892 {
    #dbg_value(i32 127, !1178, !DIExpression(), !1893)
  %1 = load float, ptr @gStgAmb, align 4, !dbg !1895
  %2 = fmul float %1, 1.270000e+02, !dbg !1896
  %3 = fmul float %2, 0x3FB9999980000000, !dbg !1897
  %4 = fptosi float %3 to i32, !dbg !1898
  tail call void @MapBgm_SetVolume(i32 noundef %4) #12, !dbg !1899
  ret void, !dbg !1900
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Start() local_unnamed_addr #2 !dbg !1901 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gStgAmb, i32 noundef 0, i32 noundef 28) #12, !dbg !1904
  store float 1.000000e+00, ptr @gStgAmb, align 4, !dbg !1905
  store float 1.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 8), align 4, !dbg !1906
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1907
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1909
  br i1 %3, label %24, label %4, !dbg !1910

4:                                                ; preds = %0
  %5 = tail call ptr @Battle_GetWork() #12, !dbg !1911
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 6640, !dbg !1912
  %7 = load i64, ptr %6, align 8, !dbg !1912
  %8 = and i64 %7, 8192, !dbg !1913
  %9 = icmp eq i64 %8, 0, !dbg !1914
  br i1 %9, label %10, label %24, !dbg !1915

10:                                               ; preds = %4
  %11 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !1916
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1917
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1918
    #dbg_value(ptr addrspace(271) %13, !915, !DIExpression(), !1919)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1920
  br i1 %14, label %24, label %15, !dbg !1921

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !1922
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1922
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1923
    #dbg_value(i32 %18, !1903, !DIExpression(), !1924)
  %19 = icmp ult i32 %18, 31, !dbg !1925
  br i1 %19, label %20, label %24, !dbg !1925

20:                                               ; preds = %15
  %21 = zext nneg i32 %18 to i64, !dbg !1925
  %22 = getelementptr inbounds nuw ptr addrspace(271), ptr @switch.table.StgAmb_Start, i64 %21, !dbg !1925
  %23 = load ptr addrspace(271), ptr %22, align 4, !dbg !1925
  store ptr addrspace(271) %23, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 24), align 4, !dbg !1926
  br label %24, !dbg !1928

24:                                               ; preds = %15, %20, %10, %4, %0
  %25 = phi i32 [ -1, %4 ], [ %18, %15 ], [ -1, %10 ], [ -1, %0 ], [ %18, %20 ]
  %26 = add nsw i32 %25, 68516, !dbg !1928
  tail call void @MapBgm_Play(i32 noundef %26) #12, !dbg !1929
    #dbg_value(i32 0, !1178, !DIExpression(), !1930)
  tail call void @MapBgm_SetVolume(i32 noundef 0) #12, !dbg !1932
  ret void, !dbg !1933
}

; Function Attrs: noimplicitfloat
declare !dbg !1934 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1937 dso_local void @MapBgm_Play(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Stop() local_unnamed_addr #2 !dbg !1938 {
    #dbg_value(i32 0, !1178, !DIExpression(), !1939)
  tail call void @MapBgm_SetVolume(i32 noundef 0) #12, !dbg !1941
  tail call void @MapBgm_Stop() #12, !dbg !1942
  ret void, !dbg !1943
}

; Function Attrs: noimplicitfloat
declare !dbg !1944 dso_local void @MapBgm_Stop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Term() local_unnamed_addr #2 !dbg !1945 {
  store ptr addrspace(271) null, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 24), align 4, !dbg !1946
    #dbg_value(i32 0, !1178, !DIExpression(), !1947)
  tail call void @MapBgm_SetVolume(i32 noundef 0) #12, !dbg !1949
  tail call void @MapBgm_Stop() #12, !dbg !1950
  ret void, !dbg !1951
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgAmb_Init() local_unnamed_addr #2 !dbg !1952 {
  tail call void @StgAmb_Start() #14, !dbg !1953
  ret void, !dbg !1954
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgAmb_SetBgmScale(float noundef %0) local_unnamed_addr #6 !dbg !1955 {
    #dbg_value(float %0, !1959, !DIExpression(), !1960)
  store float %0, ptr @gStgAmb, align 4, !dbg !1961
  ret void, !dbg !1962
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgAmb_SetSeScale(float noundef %0) local_unnamed_addr #6 !dbg !1963 {
    #dbg_value(float %0, !1965, !DIExpression(), !1966)
  store float %0, ptr getelementptr inbounds nuw (i8, ptr @gStgAmb, i64 8), align 4, !dbg !1967
  ret void, !dbg !1968
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_AllocBuffers() local_unnamed_addr #2 !dbg !1969 {
  %1 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !1970
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1970
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1972
  br i1 %3, label %4, label %12, !dbg !1973

4:                                                ; preds = %0
  %5 = tail call ptr @Heap_Alloc(i32 noundef 393360, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !1974
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1976
  %7 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !1977
  store ptr addrspace(271) %6, ptr addrspace(271) %7, align 4, !dbg !1978
  %8 = tail call ptr @Heap_Alloc(i32 noundef 393360, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !1979
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1980
  %10 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !1981
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1981
  store ptr addrspace(271) %9, ptr addrspace(271) %11, align 4, !dbg !1982
  br label %12, !dbg !1983

12:                                               ; preds = %4, %0
  ret void, !dbg !1984
}

; Function Attrs: noimplicitfloat
declare !dbg !1985 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_FreeBuffers() local_unnamed_addr #2 !dbg !1989 {
  %1 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !1990
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1990
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1992
  br i1 %3, label %13, label %4, !dbg !1993

4:                                                ; preds = %0
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1994
  tail call void @Heap_Free(ptr noundef %5) #12, !dbg !1996
  %6 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !1997
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !1997
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1997
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1997
  tail call void @Heap_Free(ptr noundef %9) #12, !dbg !1998
  %10 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !1999
  store ptr addrspace(271) null, ptr addrspace(271) %10, align 4, !dbg !2000
  %11 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2001
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !2001
  store ptr addrspace(271) null, ptr addrspace(271) %12, align 4, !dbg !2002
  br label %13, !dbg !2003

13:                                               ; preds = %4, %0
  ret void, !dbg !2004
}

; Function Attrs: noimplicitfloat
declare !dbg !2005 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_Capture() local_unnamed_addr #2 !dbg !2008 {
  %1 = alloca [112 x i8], align 16, !DIAssignID !2011
  %2 = alloca [112 x i8], align 16, !DIAssignID !2012
    #dbg_value(i32 3584, !2010, !DIExpression(), !2013)
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2014
  %4 = and i32 %3, 1, !dbg !2016
  %5 = icmp eq i32 %4, 0, !dbg !2017
    #dbg_value(i32 poison, !2010, !DIExpression(), !2013)
  %6 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #12, !dbg !2018
  %7 = select i1 %5, i16 0, i16 3584, !dbg !2019
    #dbg_assign(i1 poison, !2020, !DIExpression(), !2012, ptr %2, !DIExpression(), !2064)
    #dbg_value(i16 %7, !2025, !DIExpression(), !2064)
    #dbg_value(i16 512, !2026, !DIExpression(), !2064)
    #dbg_value(i16 224, !2027, !DIExpression(), !2064)
    #dbg_value(i32 0, !2028, !DIExpression(), !2064)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2066
  %8 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2067
    #dbg_value(ptr addrspace(271) %8, !2029, !DIExpression(), !2064)
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2068
    #dbg_value(ptr addrspace(271) %9, !2057, !DIExpression(), !2064)
    #dbg_value(ptr addrspace(271) %8, !2058, !DIExpression(), !2064)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2069
    #dbg_value(ptr addrspace(271) %10, !2059, !DIExpression(), !2064)
  %11 = call i32 @sceGsSetDefStoreImage(ptr noundef nonnull %2, i16 noundef %7, i16 noundef 8, i16 noundef 1, i16 noundef 0, i16 noundef 0, i16 noundef 512, i16 noundef 224) #12, !dbg !2070
  call void @FlushCache(i32 noundef 0) #12, !dbg !2071
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 112, !dbg !2072
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2073
  %14 = call i32 @sceGsExecStoreImage(ptr noundef nonnull %2, ptr noundef %13) #12, !dbg !2074
  %15 = call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #12, !dbg !2075
  call void @Dbg_AfterStoreImage() #12, !dbg !2076
    #dbg_value(i32 21504, !2060, !DIExpression(), !2064)
  store i32 805327881, ptr addrspace(271) %10, align 4, !dbg !2077
  %16 = ptrtoint ptr addrspace(271) %9 to i32, !dbg !2078
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !2079
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !2080
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !2081
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !2082
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !2083
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !2084
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !2085
    #dbg_value(ptr addrspace(271) %20, !2059, !DIExpression(), !2064)
  store i32 1879048192, ptr addrspace(271) %20, align 4, !dbg !2086
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36, !dbg !2087
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !2088
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !2089
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !2090
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !2091
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !2092
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2093
  store i32 1342198792, ptr addrspace(271) %24, align 4, !dbg !2094
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !2095
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !2096
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !2097
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !2098
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !2099
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !2100
    #dbg_value(ptr addrspace(271) %27, !2057, !DIExpression(), !2064)
  store i64 1152921504606879748, ptr addrspace(271) %27, align 8, !dbg !2101
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !2102
  store i64 14, ptr addrspace(271) %28, align 8, !dbg !2103
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !2104
    #dbg_value(ptr addrspace(271) %29, !2057, !DIExpression(), !2064)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !2105
  store i64 80, ptr addrspace(271) %30, align 8, !dbg !2106
  store i64 0, ptr addrspace(271) %29, align 8, !dbg !2107
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !2108
    #dbg_value(ptr addrspace(271) %31, !2057, !DIExpression(), !2064)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !2109
  store i64 81, ptr addrspace(271) %32, align 8, !dbg !2110
  store i64 0, ptr addrspace(271) %31, align 8, !dbg !2111
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !2112
    #dbg_value(ptr addrspace(271) %33, !2057, !DIExpression(), !2064)
  store i64 962072674816, ptr addrspace(271) %33, align 8, !dbg !2113
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !2114
  store i64 82, ptr addrspace(271) %34, align 8, !dbg !2115
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !2116
    #dbg_value(ptr addrspace(271) %35, !2057, !DIExpression(), !2064)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !2117
  store i64 83, ptr addrspace(271) %36, align 8, !dbg !2118
  store i64 0, ptr addrspace(271) %35, align 8, !dbg !2119
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 96, !dbg !2120
    #dbg_value(ptr addrspace(271) %37, !2057, !DIExpression(), !2064)
  store i64 576460752303477760, ptr addrspace(271) %37, align 8, !dbg !2121
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !2122
  store i64 0, ptr addrspace(271) %38, align 8, !dbg !2123
    #dbg_value(ptr addrspace(271) %12, !2057, !DIExpression(), !2064)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 344176, !dbg !2124
    #dbg_value(ptr addrspace(271) %39, !2057, !DIExpression(), !2064)
  store i64 1152921504606879745, ptr addrspace(271) %39, align 8, !dbg !2125
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 344184, !dbg !2126
  store i64 14, ptr addrspace(271) %40, align 8, !dbg !2127
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 344192, !dbg !2128
    #dbg_value(ptr addrspace(271) %41, !2057, !DIExpression(), !2064)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 344200, !dbg !2129
  store i64 63, ptr addrspace(271) %42, align 8, !dbg !2130
  store i64 0, ptr addrspace(271) %41, align 8, !dbg !2131
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2132
  %43 = add nuw nsw i16 %7, 1792, !dbg !2133
    #dbg_assign(i1 poison, !2020, !DIExpression(), !2011, ptr %1, !DIExpression(), !2134)
    #dbg_value(i16 %43, !2025, !DIExpression(), !2134)
    #dbg_value(i16 512, !2026, !DIExpression(), !2134)
    #dbg_value(i16 224, !2027, !DIExpression(), !2134)
    #dbg_value(i32 1, !2028, !DIExpression(), !2134)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !2136
  %44 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2137
    #dbg_value(ptr addrspace(271) %44, !2029, !DIExpression(), !2134)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !2138
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !2139
    #dbg_value(ptr addrspace(271) %46, !2057, !DIExpression(), !2134)
    #dbg_value(ptr addrspace(271) %44, !2058, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2134)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !2140
    #dbg_value(ptr addrspace(271) %47, !2059, !DIExpression(), !2134)
  %48 = call i32 @sceGsSetDefStoreImage(ptr noundef nonnull %1, i16 noundef %43, i16 noundef 8, i16 noundef 1, i16 noundef 0, i16 noundef 0, i16 noundef 512, i16 noundef 224) #12, !dbg !2141
  call void @FlushCache(i32 noundef 0) #12, !dbg !2142
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 112, !dbg !2143
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !2144
  %51 = call i32 @sceGsExecStoreImage(ptr noundef nonnull %1, ptr noundef %50) #12, !dbg !2145
  %52 = call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #12, !dbg !2146
  call void @Dbg_AfterStoreImage() #12, !dbg !2147
    #dbg_value(i32 21504, !2060, !DIExpression(), !2134)
  store i32 805327881, ptr addrspace(271) %47, align 4, !dbg !2148
  %53 = ptrtoint ptr addrspace(271) %46 to i32, !dbg !2149
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 52, !dbg !2150
  store i32 %53, ptr addrspace(271) %54, align 4, !dbg !2151
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 56, !dbg !2152
  store i32 0, ptr addrspace(271) %55, align 4, !dbg !2153
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 60, !dbg !2154
  store i32 0, ptr addrspace(271) %56, align 4, !dbg !2155
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !2156
    #dbg_value(ptr addrspace(271) %57, !2059, !DIExpression(), !2134)
  store i32 1879048192, ptr addrspace(271) %57, align 4, !dbg !2157
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 68, !dbg !2158
  store i32 0, ptr addrspace(271) %58, align 4, !dbg !2159
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 72, !dbg !2160
  store i32 0, ptr addrspace(271) %59, align 4, !dbg !2161
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 76, !dbg !2162
  store i32 0, ptr addrspace(271) %60, align 4, !dbg !2163
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 12, !dbg !2164
  store i32 1342198792, ptr addrspace(271) %61, align 4, !dbg !2165
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !2166
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !2167
  store i32 0, ptr addrspace(271) %62, align 4, !dbg !2168
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8, !dbg !2169
  store i32 0, ptr addrspace(271) %63, align 4, !dbg !2170
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !2171
    #dbg_value(ptr addrspace(271) %64, !2057, !DIExpression(), !2134)
  store i64 1152921504606879748, ptr addrspace(271) %64, align 8, !dbg !2172
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 24, !dbg !2173
  store i64 14, ptr addrspace(271) %65, align 8, !dbg !2174
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 32, !dbg !2175
    #dbg_value(ptr addrspace(271) %66, !2057, !DIExpression(), !2134)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 40, !dbg !2176
  store i64 80, ptr addrspace(271) %67, align 8, !dbg !2177
  store i64 0, ptr addrspace(271) %66, align 8, !dbg !2178
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 48, !dbg !2179
    #dbg_value(ptr addrspace(271) %68, !2057, !DIExpression(), !2134)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 56, !dbg !2180
  store i64 81, ptr addrspace(271) %69, align 8, !dbg !2181
  store i64 0, ptr addrspace(271) %68, align 8, !dbg !2182
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 64, !dbg !2183
    #dbg_value(ptr addrspace(271) %70, !2057, !DIExpression(), !2134)
  store i64 962072674816, ptr addrspace(271) %70, align 8, !dbg !2184
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 72, !dbg !2185
  store i64 82, ptr addrspace(271) %71, align 8, !dbg !2186
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 80, !dbg !2187
    #dbg_value(ptr addrspace(271) %72, !2057, !DIExpression(), !2134)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 88, !dbg !2188
  store i64 83, ptr addrspace(271) %73, align 8, !dbg !2189
  store i64 0, ptr addrspace(271) %72, align 8, !dbg !2190
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 96, !dbg !2191
    #dbg_value(ptr addrspace(271) %74, !2057, !DIExpression(), !2134)
  store i64 576460752303477760, ptr addrspace(271) %74, align 8, !dbg !2192
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 104, !dbg !2193
  store i64 0, ptr addrspace(271) %75, align 8, !dbg !2194
    #dbg_value(ptr addrspace(271) %49, !2057, !DIExpression(), !2134)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 344176, !dbg !2195
    #dbg_value(ptr addrspace(271) %76, !2057, !DIExpression(), !2134)
  store i64 1152921504606879745, ptr addrspace(271) %76, align 8, !dbg !2196
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 344184, !dbg !2197
  store i64 14, ptr addrspace(271) %77, align 8, !dbg !2198
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 344192, !dbg !2199
    #dbg_value(ptr addrspace(271) %78, !2057, !DIExpression(), !2134)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 344200, !dbg !2200
  store i64 63, ptr addrspace(271) %79, align 8, !dbg !2201
  store i64 0, ptr addrspace(271) %78, align 8, !dbg !2202
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !2203
  ret void, !dbg !2204
}

; Function Attrs: noimplicitfloat
declare !dbg !2205 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_StoreHalf(i16 noundef %0, i16 noundef %1, i16 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !2021 {
  %5 = alloca [112 x i8], align 16, !DIAssignID !2209
    #dbg_assign(i1 poison, !2020, !DIExpression(), !2209, ptr %5, !DIExpression(), !2210)
    #dbg_value(i16 %0, !2025, !DIExpression(), !2210)
    #dbg_value(i16 %1, !2026, !DIExpression(), !2210)
    #dbg_value(i16 %2, !2027, !DIExpression(), !2210)
    #dbg_value(i32 %3, !2028, !DIExpression(), !2210)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2211
  %6 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2212
    #dbg_value(ptr addrspace(271) %6, !2029, !DIExpression(), !2210)
  %7 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %6, i32 %3, !dbg !2213
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2214
    #dbg_value(ptr addrspace(271) %8, !2057, !DIExpression(), !2210)
  %9 = shl i32 %3, 5, !dbg !2215
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !2216
    #dbg_value(ptr addrspace(271) %10, !2058, !DIExpression(), !2210)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !2217
    #dbg_value(ptr addrspace(271) %11, !2059, !DIExpression(), !2210)
  %12 = zext i16 %1 to i32, !dbg !2218
  %13 = lshr i16 %1, 6, !dbg !2219
  %14 = call i32 @sceGsSetDefStoreImage(ptr noundef nonnull %5, i16 noundef %0, i16 noundef %13, i16 noundef 1, i16 noundef 0, i16 noundef 0, i16 noundef %1, i16 noundef %2) #12, !dbg !2220
  call void @FlushCache(i32 noundef 0) #12, !dbg !2221
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 112, !dbg !2222
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2223
  %17 = call i32 @sceGsExecStoreImage(ptr noundef nonnull %5, ptr noundef %16) #12, !dbg !2224
  %18 = call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #12, !dbg !2225
  call void @Dbg_AfterStoreImage() #12, !dbg !2226
  %19 = zext i16 %2 to i32, !dbg !2227
  %20 = mul nuw nsw i32 %12, 3, !dbg !2228
  %21 = mul i32 %20, %19, !dbg !2229
  %22 = lshr i32 %21, 4, !dbg !2230
    #dbg_value(i32 %22, !2060, !DIExpression(), !2210)
  %23 = add nuw nsw i32 %22, 805306377, !dbg !2231
  store i32 %23, ptr addrspace(271) %11, align 4, !dbg !2232
  %24 = ptrtoint ptr addrspace(271) %8 to i32, !dbg !2233
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !2234
  store i32 %24, ptr addrspace(271) %25, align 4, !dbg !2235
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !2236
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !2237
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !2238
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !2239
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !2240
    #dbg_value(ptr addrspace(271) %28, !2059, !DIExpression(), !2210)
  store i32 1879048192, ptr addrspace(271) %28, align 4, !dbg !2241
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36, !dbg !2242
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !2243
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40, !dbg !2244
  store i32 0, ptr addrspace(271) %30, align 4, !dbg !2245
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !2246
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !2247
  %32 = add nuw nsw i32 %22, 1342177288, !dbg !2248
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !2249
  store i32 %32, ptr addrspace(271) %33, align 4, !dbg !2250
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !2251
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2252
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !2253
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2254
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !2255
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2256
    #dbg_value(ptr addrspace(271) %36, !2057, !DIExpression(), !2210)
  store i64 1152921504606879748, ptr addrspace(271) %36, align 8, !dbg !2257
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !2258
  store i64 14, ptr addrspace(271) %37, align 8, !dbg !2259
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !2260
    #dbg_value(ptr addrspace(271) %38, !2057, !DIExpression(), !2210)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !2261
  store i64 80, ptr addrspace(271) %39, align 8, !dbg !2262
  store i64 0, ptr addrspace(271) %38, align 8, !dbg !2263
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !2264
    #dbg_value(ptr addrspace(271) %40, !2057, !DIExpression(), !2210)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !2265
  store i64 81, ptr addrspace(271) %41, align 8, !dbg !2266
  store i64 0, ptr addrspace(271) %40, align 8, !dbg !2267
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !2268
    #dbg_value(ptr addrspace(271) %42, !2057, !DIExpression(), !2210)
  %43 = zext i16 %1 to i64, !dbg !2269
  %44 = zext i16 %2 to i64, !dbg !2270
  %45 = shl nuw nsw i64 %44, 32, !dbg !2271
  %46 = or disjoint i64 %45, %43, !dbg !2272
  store i64 %46, ptr addrspace(271) %42, align 8, !dbg !2273
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !2274
  store i64 82, ptr addrspace(271) %47, align 8, !dbg !2275
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 80, !dbg !2276
    #dbg_value(ptr addrspace(271) %48, !2057, !DIExpression(), !2210)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 88, !dbg !2277
  store i64 83, ptr addrspace(271) %49, align 8, !dbg !2278
  store i64 0, ptr addrspace(271) %48, align 8, !dbg !2279
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 96, !dbg !2280
    #dbg_value(ptr addrspace(271) %50, !2057, !DIExpression(), !2210)
  %51 = zext nneg i32 %22 to i64, !dbg !2281
  %52 = or i64 %51, 576460752303456256, !dbg !2282
  store i64 %52, ptr addrspace(271) %50, align 8, !dbg !2283
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 104, !dbg !2284
  store i64 0, ptr addrspace(271) %53, align 8, !dbg !2285
    #dbg_value(ptr addrspace(271) %15, !2057, !DIExpression(), !2210)
  %54 = and i32 %21, 2147483632, !dbg !2286
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 %54, !dbg !2286
    #dbg_value(ptr addrspace(271) %55, !2057, !DIExpression(), !2210)
  store i64 1152921504606879745, ptr addrspace(271) %55, align 8, !dbg !2287
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8, !dbg !2288
  store i64 14, ptr addrspace(271) %56, align 8, !dbg !2289
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !2290
    #dbg_value(ptr addrspace(271) %57, !2057, !DIExpression(), !2210)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 24, !dbg !2291
  store i64 63, ptr addrspace(271) %58, align 8, !dbg !2292
  store i64 0, ptr addrspace(271) %57, align 8, !dbg !2293
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2294
  ret void, !dbg !2295
}

; Function Attrs: noimplicitfloat
declare !dbg !2296 dso_local i32 @sceGsSetDefStoreImage(ptr noundef, i16 noundef, i16 noundef, i16 noundef, i16 noundef, i16 noundef, i16 noundef, i16 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2299 dso_local void @FlushCache(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2300 dso_local i32 @sceGsExecStoreImage(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2303 dso_local void @Dbg_AfterStoreImage() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_Draw(i32 %0, i32 noundef %1, i8 noundef %2) local_unnamed_addr #2 !dbg !2305 {
  %4 = alloca ptr addrspace(271), align 4, !DIAssignID !2318
    #dbg_assign(i1 poison, !2312, !DIExpression(), !2318, ptr %4, !DIExpression(), !2319)
    #dbg_value(i32 poison, !2309, !DIExpression(), !2319)
    #dbg_value(i32 %1, !2310, !DIExpression(), !2319)
    #dbg_value(i8 %2, !2311, !DIExpression(), !2319)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2320
    #dbg_value(i32 512, !2316, !DIExpression(), !2319)
    #dbg_value(i32 224, !2317, !DIExpression(), !2319)
    #dbg_value(i32 0, !2314, !DIExpression(), !2319)
    #dbg_value(i32 8, !2315, !DIExpression(), !2319)
    #dbg_value(i32 0, !2313, !DIExpression(), !2319)
  %5 = add nsw i32 %1, 1792
    #dbg_value(i32 0, !2313, !DIExpression(), !2319)
    #dbg_value(i32 poison, !2314, !DIExpression(), !2319)
    #dbg_value(i32 0, !2313, !DIExpression(), !2319)
    #dbg_value(i32 %1, !2314, !DIExpression(), !2319)
  %6 = sext i32 %1 to i64, !dbg !2321
  %7 = shl nsw i64 %6, 32, !dbg !2324
  %8 = or i64 %7, 74309393868390400, !dbg !2325
  %9 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2326
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2326
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !2326
  store i64 %8, ptr addrspace(271) %11, align 8, !dbg !2327
  %12 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2328
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !2329
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2330
  tail call void @Dma_AddData(ptr noundef %14, i32 noundef 16) #12, !dbg !2331
    #dbg_value(i32 1, !2313, !DIExpression(), !2319)
    #dbg_value(i32 poison, !2314, !DIExpression(), !2319)
    #dbg_value(i32 %5, !2314, !DIExpression(), !2319)
  %15 = sext i32 %5 to i64, !dbg !2321
  %16 = shl nsw i64 %15, 32, !dbg !2324
  %17 = or i64 %16, 74309393868390400, !dbg !2332
  %18 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2326
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !2326
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !2326
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !2326
  store i64 %17, ptr addrspace(271) %21, align 8, !dbg !2333
  %22 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2328
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 48, !dbg !2328
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2330
  tail call void @Dma_AddData(ptr noundef %24, i32 noundef 16) #12, !dbg !2331
    #dbg_value(i32 2, !2313, !DIExpression(), !2319)
    #dbg_value(i32 poison, !2314, !DIExpression(), !2319)
  %25 = tail call ptr @Dma_BeginDirect() #12, !dbg !2334
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !2335
  store ptr addrspace(271) %26, ptr %4, align 4, !dbg !2336, !DIAssignID !2337
    #dbg_assign(ptr addrspace(271) %26, !2312, !DIExpression(), !2337, ptr %4, !DIExpression(), !2319)
  call void @Gfx_PutDefaultEnv(ptr noundef nonnull %4) #12, !dbg !2338
  %27 = load ptr addrspace(271), ptr %4, align 4, !dbg !2339
  store i64 1152921504606879749, ptr addrspace(271) %27, align 8, !dbg !2340
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !2341
  store i64 14, ptr addrspace(271) %28, align 8, !dbg !2342
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !2343
    #dbg_assign(ptr addrspace(271) %29, !2312, !DIExpression(), !2344, ptr %4, !DIExpression(), !2319)
  store i64 196608, ptr addrspace(271) %29, align 8, !dbg !2345
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 24, !dbg !2346
  store i64 71, ptr addrspace(271) %30, align 8, !dbg !2347
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 32, !dbg !2348
    #dbg_assign(ptr addrspace(271) %31, !2312, !DIExpression(), !2349, ptr %4, !DIExpression(), !2319)
  store i64 5117051104, ptr addrspace(271) %31, align 8, !dbg !2350
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 40, !dbg !2351
  store i64 78, ptr addrspace(271) %32, align 8, !dbg !2352
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 48, !dbg !2353
    #dbg_assign(ptr addrspace(271) %33, !2312, !DIExpression(), !2354, ptr %4, !DIExpression(), !2319)
  store i64 0, ptr addrspace(271) %33, align 8, !dbg !2355
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 56, !dbg !2356
  store i64 20, ptr addrspace(271) %34, align 8, !dbg !2357
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 64, !dbg !2358
    #dbg_assign(ptr addrspace(271) %35, !2312, !DIExpression(), !2359, ptr %4, !DIExpression(), !2319)
  store i64 0, ptr addrspace(271) %35, align 8, !dbg !2360
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 72, !dbg !2361
  store i64 63, ptr addrspace(271) %36, align 8, !dbg !2362
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 80, !dbg !2363
    #dbg_assign(ptr addrspace(271) %37, !2312, !DIExpression(), !2364, ptr %4, !DIExpression(), !2319)
  %38 = zext i32 %1 to i64, !dbg !2365
  %39 = or i64 %38, 44628574208, !dbg !2366
  store i64 %39, ptr addrspace(271) %37, align 8, !dbg !2367
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 88, !dbg !2368
  store i64 6, ptr addrspace(271) %40, align 8, !dbg !2369
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 96, !dbg !2370
  store ptr addrspace(271) %41, ptr %4, align 4, !dbg !2371, !DIAssignID !2372
    #dbg_assign(ptr addrspace(271) %41, !2312, !DIExpression(), !2372, ptr %4, !DIExpression(), !2319)
  %42 = zext i8 %2 to i32, !dbg !2373
  %43 = shl nuw i32 %42, 24, !dbg !2374
  %44 = or disjoint i32 %43, 8421504, !dbg !2375
  call void @Dma_PutTexStrips(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 0, i32 noundef 512, i32 noundef 448, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 512, i32 noundef 448, i32 noundef 8, i32 noundef 8, i32 noundef %44, i32 noundef 1) #12, !dbg !2376
  %45 = load ptr addrspace(271), ptr %4, align 4, !dbg !2377
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2377
  call void @Dma_EndDirect(ptr noundef %46) #12, !dbg !2378
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2379
  ret void, !dbg !2380
}

; Function Attrs: noimplicitfloat
declare !dbg !2381 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2384 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2388 dso_local void @Gfx_PutDefaultEnv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2392 dso_local void @Dma_PutTexStrips(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2395 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_Init() local_unnamed_addr #2 !dbg !2398 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 112, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !2399
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2400
  store ptr addrspace(271) %2, ptr @gScrXfade, align 4, !dbg !2401
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 112) #12, !dbg !2402
  %4 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2403
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !2406
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !2407
  %6 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2408
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !2409
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !2410
  %8 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2411
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 88, !dbg !2412
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2413
  tail call void @Ramp_Stop(ptr noundef %10) #12, !dbg !2414
  %11 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2415
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2415
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !2417
  br i1 %13, label %23, label %14, !dbg !2418

14:                                               ; preds = %0
  %15 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2419
  tail call void @Heap_Free(ptr noundef %15) #12, !dbg !2420
  %16 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2421
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !2421
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !2421
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2421
  tail call void @Heap_Free(ptr noundef %19) #12, !dbg !2422
  %20 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2423
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !2424
  %21 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2425
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !2425
  store ptr addrspace(271) null, ptr addrspace(271) %22, align 4, !dbg !2426
  br label %23, !dbg !2427

23:                                               ; preds = %0, %14
  ret void, !dbg !2428
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_Reset() local_unnamed_addr #2 !dbg !2404 {
  %1 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2429
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 80, !dbg !2430
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !2431
  %3 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2432
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !2433
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2434
  %5 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2435
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88, !dbg !2436
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2437
  tail call void @Ramp_Stop(ptr noundef %7) #12, !dbg !2438
  %8 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2439
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2439
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2441
  br i1 %10, label %20, label %11, !dbg !2442

11:                                               ; preds = %0
  %12 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2443
  tail call void @Heap_Free(ptr noundef %12) #12, !dbg !2444
  %13 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2445
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2445
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2445
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !2445
  tail call void @Heap_Free(ptr noundef %16) #12, !dbg !2446
  %17 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2447
  store ptr addrspace(271) null, ptr addrspace(271) %17, align 4, !dbg !2448
  %18 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2449
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !2449
  store ptr addrspace(271) null, ptr addrspace(271) %19, align 4, !dbg !2450
  br label %20, !dbg !2451

20:                                               ; preds = %0, %11
  ret void, !dbg !2452
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_Term() local_unnamed_addr #2 !dbg !2453 {
  %1 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2454
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !2456
  br i1 %2, label %19, label %3, !dbg !2457

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !2458
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2461
  br i1 %5, label %16, label %6, !dbg !2462

6:                                                ; preds = %3
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2463
  tail call void @Heap_Free(ptr noundef %7) #12, !dbg !2464
  %8 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2465
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2465
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !2465
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2465
  tail call void @Heap_Free(ptr noundef %11) #12, !dbg !2466
  %12 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2467
  store ptr addrspace(271) null, ptr addrspace(271) %12, align 4, !dbg !2468
  %13 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2469
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2469
  store ptr addrspace(271) null, ptr addrspace(271) %14, align 4, !dbg !2470
  %15 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2471
  br label %16, !dbg !2472

16:                                               ; preds = %3, %6
  %17 = phi ptr addrspace(271) [ %1, %3 ], [ %15, %6 ], !dbg !2471
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2471
  tail call void @Heap_Free(ptr noundef %18) #12, !dbg !2473
  store ptr addrspace(271) null, ptr @gScrXfade, align 4, !dbg !2474
  br label %19, !dbg !2475

19:                                               ; preds = %16, %0
  ret void, !dbg !2476
}

; Function Attrs: noimplicitfloat
declare !dbg !2477 dso_local void @Ramp_Stop(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_Update() local_unnamed_addr #2 !dbg !2481 {
  %1 = tail call ptr @Battle_GetWork() #12, !dbg !2482
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !2484
  %3 = load i64, ptr %2, align 8, !dbg !2484
  %4 = and i64 %3, 256, !dbg !2485
  %5 = icmp eq i64 %4, 0, !dbg !2486
  br i1 %5, label %6, label %36, !dbg !2487

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2488
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 88, !dbg !2491
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !2492
  %10 = tail call i32 @Ramp_Step(ptr noundef %9) #12, !dbg !2493
  %11 = icmp eq i32 %10, 0, !dbg !2494
  %12 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2495
  br i1 %11, label %29, label %13, !dbg !2496

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !2497
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !2499
  %15 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2500
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 84, !dbg !2501
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !2502
  %17 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2503
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !2503
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !2505
  br i1 %19, label %36, label %20, !dbg !2506

20:                                               ; preds = %13
  %21 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2507
  tail call void @Heap_Free(ptr noundef %21) #12, !dbg !2508
  %22 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2509
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !2509
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2509
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2509
  tail call void @Heap_Free(ptr noundef %25) #12, !dbg !2510
  %26 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2511
  store ptr addrspace(271) null, ptr addrspace(271) %26, align 4, !dbg !2512
  %27 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2513
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !2513
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 4, !dbg !2514
  br label %36, !dbg !2515

29:                                               ; preds = %6
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 104, !dbg !2516
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !2516
  %32 = fmul float %31, 1.280000e+02, !dbg !2518
  %33 = fsub float 1.280000e+02, %32, !dbg !2519
  %34 = fptosi float %33 to i32, !dbg !2520
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !2521
  store i32 %34, ptr addrspace(271) %35, align 4, !dbg !2522
  br label %36

36:                                               ; preds = %20, %13, %29, %0
  %37 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2523
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 80, !dbg !2525
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2525
  %40 = icmp eq i32 %39, 0, !dbg !2526
  br i1 %40, label %43, label %41, !dbg !2527

41:                                               ; preds = %36
  %42 = trunc i32 %39 to i8, !dbg !2528
  tail call void @ScrXfade_Draw(i32 poison, i32 noundef 7168, i8 noundef %42) #14, !dbg !2530
  br label %43, !dbg !2531

43:                                               ; preds = %41, %36
  ret void, !dbg !2532
}

; Function Attrs: noimplicitfloat
declare !dbg !2533 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_PostDraw() local_unnamed_addr #2 !dbg !2536 {
  %1 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2537
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 84, !dbg !2539
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2539
  %4 = icmp eq i32 %3, 1, !dbg !2540
  br i1 %4, label %5, label %19, !dbg !2541

5:                                                ; preds = %0
  %6 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !2542
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2545
  br i1 %7, label %8, label %16, !dbg !2546

8:                                                ; preds = %5
  %9 = tail call ptr @Heap_Alloc(i32 noundef 393360, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !2547
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2548
  %11 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2549
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !2550
  %12 = tail call ptr @Heap_Alloc(i32 noundef 393360, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !2551
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !2552
  %14 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2553
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !2553
  store ptr addrspace(271) %13, ptr addrspace(271) %15, align 4, !dbg !2554
  br label %16, !dbg !2555

16:                                               ; preds = %5, %8
  tail call void @ScrXfade_Capture() #14, !dbg !2556
  %17 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2557
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 84, !dbg !2558
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !2559
  br label %19, !dbg !2560

19:                                               ; preds = %16, %0
  ret void, !dbg !2561
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrXfade_Start(i32 noundef %0, float noundef %1) local_unnamed_addr #2 !dbg !2562 {
    #dbg_value(i32 %0, !2566, !DIExpression(), !2568)
    #dbg_value(float %1, !2567, !DIExpression(), !2568)
  %3 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2569
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !2570
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2571
  tail call void @Ramp_Start(ptr noundef %5, float noundef %1, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !2572
  %6 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2573
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !2574
  store i32 %0, ptr addrspace(271) %7, align 4, !dbg !2575
  ret void, !dbg !2576
}

; Function Attrs: noimplicitfloat
declare !dbg !2577 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ScrXfade_RequestCapture() local_unnamed_addr #7 !dbg !2580 {
  %1 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2581
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 84, !dbg !2582
  store i32 1, ptr addrspace(271) %2, align 4, !dbg !2583
  ret void, !dbg !2584
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @ScrXfade_IsActive() local_unnamed_addr #0 !dbg !2585 {
  %1 = load ptr addrspace(271), ptr @gScrXfade, align 4, !dbg !2586
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 80, !dbg !2587
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2587
  %4 = icmp ne i32 %3, 0, !dbg !2588
  %5 = zext i1 %4 to i32, !dbg !2589
  ret i32 %5, !dbg !2590
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrWarp_BeginPacket(ptr noundef initializes((0, 4)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #2 !dbg !2591 {
    #dbg_value(ptr %0, !2596, !DIExpression(), !2603)
    #dbg_value(i32 %1, !2597, !DIExpression(), !2603)
    #dbg_value(i32 %2, !2598, !DIExpression(), !2603)
    #dbg_value(i32 %3, !2599, !DIExpression(), !2603)
    #dbg_value(i32 %4, !2600, !DIExpression(), !2603)
    #dbg_value(i32 %5, !2601, !DIExpression(), !2603)
    #dbg_value(i32 %6, !2602, !DIExpression(), !2603)
  %8 = tail call ptr @Dma_BeginDirect() #12, !dbg !2604
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2605
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !2606
  tail call void @Gfx_PutDefaultEnv(ptr noundef nonnull %0) #12, !dbg !2607
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !2608
  store i64 1152921504606846983, ptr addrspace(271) %10, align 8, !dbg !2609
  %11 = load ptr addrspace(271), ptr %0, align 4, !dbg !2610
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !2611
  store i64 14, ptr addrspace(271) %12, align 8, !dbg !2612
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !2613
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !2614
  store ptr addrspace(271) %14, ptr %0, align 4, !dbg !2615
  store i64 196608, ptr addrspace(271) %14, align 8, !dbg !2616
  %15 = load ptr addrspace(271), ptr %0, align 4, !dbg !2617
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !2618
  store i64 71, ptr addrspace(271) %16, align 8, !dbg !2619
  %17 = load ptr addrspace(271), ptr %0, align 4, !dbg !2620
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !2621
  store ptr addrspace(271) %18, ptr %0, align 4, !dbg !2622
  %19 = add nsw i32 %5, -1, !dbg !2623
  %20 = sext i32 %19 to i64, !dbg !2624
  %21 = shl nsw i64 %20, 16, !dbg !2625
  %22 = add nsw i32 %6, -1, !dbg !2626
  %23 = zext i32 %22 to i64, !dbg !2627
  %24 = shl i64 %23, 48, !dbg !2628
  %25 = or i64 %24, %21, !dbg !2629
  store i64 %25, ptr addrspace(271) %18, align 8, !dbg !2630
  %26 = load ptr addrspace(271), ptr %0, align 4, !dbg !2631
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !2632
  store i64 64, ptr addrspace(271) %27, align 8, !dbg !2633
  %28 = load ptr addrspace(271), ptr %0, align 4, !dbg !2634
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !2635
  store ptr addrspace(271) %29, ptr %0, align 4, !dbg !2636
  store i64 5117051104, ptr addrspace(271) %29, align 8, !dbg !2637
  %30 = load ptr addrspace(271), ptr %0, align 4, !dbg !2638
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !2639
  store i64 78, ptr addrspace(271) %31, align 8, !dbg !2640
  %32 = load ptr addrspace(271), ptr %0, align 4, !dbg !2641
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !2642
  store ptr addrspace(271) %33, ptr %0, align 4, !dbg !2643
  store i64 262480, ptr addrspace(271) %33, align 8, !dbg !2644
  %34 = load ptr addrspace(271), ptr %0, align 4, !dbg !2645
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !2646
  store i64 76, ptr addrspace(271) %35, align 8, !dbg !2647
  %36 = load ptr addrspace(271), ptr %0, align 4, !dbg !2648
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 16, !dbg !2649
  store ptr addrspace(271) %37, ptr %0, align 4, !dbg !2650
  %38 = sext i32 %1 to i64, !dbg !2651
  %39 = shl nsw i64 %38, 4, !dbg !2652
  %40 = add nsw i32 %2, -1, !dbg !2653
  %41 = sext i32 %40 to i64, !dbg !2654
  %42 = shl nsw i64 %41, 14, !dbg !2655
  %43 = add nsw i32 %4, -1, !dbg !2656
  %44 = zext i32 %43 to i64, !dbg !2657
  %45 = shl i64 %44, 34, !dbg !2658
  %46 = or i64 %39, %42, !dbg !2659
  %47 = or i64 %46, %45, !dbg !2659
  %48 = or disjoint i64 %47, 10, !dbg !2659
  store i64 %48, ptr addrspace(271) %37, align 8, !dbg !2660
  %49 = load ptr addrspace(271), ptr %0, align 4, !dbg !2661
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 8, !dbg !2662
  store i64 8, ptr addrspace(271) %50, align 8, !dbg !2663
  %51 = load ptr addrspace(271), ptr %0, align 4, !dbg !2664
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !2665
  store ptr addrspace(271) %52, ptr %0, align 4, !dbg !2666
  store i64 96, ptr addrspace(271) %52, align 8, !dbg !2667
  %53 = load ptr addrspace(271), ptr %0, align 4, !dbg !2668
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 8, !dbg !2669
  store i64 20, ptr addrspace(271) %54, align 8, !dbg !2670
  %55 = load ptr addrspace(271), ptr %0, align 4, !dbg !2671
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !2672
  store ptr addrspace(271) %56, ptr %0, align 4, !dbg !2673
  %57 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2674
  %58 = and i32 %57, 1, !dbg !2675
  %59 = icmp eq i32 %58, 0, !dbg !2676
  %60 = select i1 %59, i64 10267790848, i64 10267787264, !dbg !2677
  store i64 %60, ptr addrspace(271) %56, align 8, !dbg !2678
  %61 = load ptr addrspace(271), ptr %0, align 4, !dbg !2679
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !2680
  store i64 6, ptr addrspace(271) %62, align 8, !dbg !2681
  %63 = load ptr addrspace(271), ptr %0, align 4, !dbg !2682
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !2683
  store ptr addrspace(271) %64, ptr %0, align 4, !dbg !2684
  %65 = add nsw i32 %3, %1, !dbg !2685
  tail call void @Dma_PutTexStrips(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 0, i32 noundef %5, i32 noundef %6, i32 noundef 0, i32 noundef 0, i32 noundef %1, i32 noundef 0, i32 noundef %65, i32 noundef %4, i32 noundef 8, i32 noundef 8, i32 noundef -2139062144, i32 noundef 0) #12, !dbg !2686
  %66 = load ptr addrspace(271), ptr %0, align 4, !dbg !2687
  store i64 1152921504606846980, ptr addrspace(271) %66, align 8, !dbg !2688
  %67 = load ptr addrspace(271), ptr %0, align 4, !dbg !2689
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 8, !dbg !2690
  store i64 14, ptr addrspace(271) %68, align 8, !dbg !2691
  %69 = load ptr addrspace(271), ptr %0, align 4, !dbg !2692
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !2693
  store ptr addrspace(271) %70, ptr %0, align 4, !dbg !2694
  %71 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !2695
  %72 = and i32 %71, 1, !dbg !2696
  %73 = icmp eq i32 %72, 0, !dbg !2697
  %74 = select i1 %73, i64 524400, i64 524288, !dbg !2698
  store i64 %74, ptr addrspace(271) %70, align 8, !dbg !2699
  %75 = load ptr addrspace(271), ptr %0, align 4, !dbg !2700
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 8, !dbg !2701
  store i64 76, ptr addrspace(271) %76, align 8, !dbg !2702
  %77 = load ptr addrspace(271), ptr %0, align 4, !dbg !2703
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 16, !dbg !2704
  store ptr addrspace(271) %78, ptr %0, align 4, !dbg !2705
  %79 = shl nsw i64 %41, 16, !dbg !2706
  %80 = shl i64 %44, 48, !dbg !2707
  %81 = or i64 %79, %80, !dbg !2708
  %82 = or i64 %81, %38, !dbg !2708
  store i64 %82, ptr addrspace(271) %78, align 8, !dbg !2709
  %83 = load ptr addrspace(271), ptr %0, align 4, !dbg !2710
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 8, !dbg !2711
  store i64 64, ptr addrspace(271) %84, align 8, !dbg !2712
  %85 = load ptr addrspace(271), ptr %0, align 4, !dbg !2713
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 16, !dbg !2714
  store ptr addrspace(271) %86, ptr %0, align 4, !dbg !2715
  %87 = shl nsw i64 %20, 14, !dbg !2716
  %88 = shl i64 %23, 34, !dbg !2717
  %89 = or i64 %87, %88, !dbg !2718
  %90 = or disjoint i64 %89, 10, !dbg !2718
  store i64 %90, ptr addrspace(271) %86, align 8, !dbg !2719
  %91 = load ptr addrspace(271), ptr %0, align 4, !dbg !2720
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 8, !dbg !2721
  store i64 8, ptr addrspace(271) %92, align 8, !dbg !2722
  %93 = load ptr addrspace(271), ptr %0, align 4, !dbg !2723
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 16, !dbg !2724
  store ptr addrspace(271) %94, ptr %0, align 4, !dbg !2725
  store i64 9126881792, ptr addrspace(271) %94, align 8, !dbg !2726
  %95 = load ptr addrspace(271), ptr %0, align 4, !dbg !2727
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 8, !dbg !2728
  store i64 6, ptr addrspace(271) %96, align 8, !dbg !2729
  %97 = load ptr addrspace(271), ptr %0, align 4, !dbg !2730
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 16, !dbg !2731
  store ptr addrspace(271) %98, ptr %0, align 4, !dbg !2732
  ret void, !dbg !2733
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrWarp_EndPacket(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !2734 {
    #dbg_value(ptr %0, !2738, !DIExpression(), !2739)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !2740
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2741
  tail call void @Dma_EndDirect(ptr noundef %3) #12, !dbg !2742
  ret void, !dbg !2743
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ScrWarp_BeginStrip(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2744 {
    #dbg_value(ptr %0, !2748, !DIExpression(), !2750)
    #dbg_value(i32 %1, !2749, !DIExpression(), !2750)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !2751
  store i64 1152921504606846977, ptr addrspace(271) %3, align 8, !dbg !2752
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !2753
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2754
  store i64 14, ptr addrspace(271) %5, align 8, !dbg !2755
  %6 = load ptr addrspace(271), ptr %0, align 4, !dbg !2756
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2757
  store ptr addrspace(271) %7, ptr %0, align 4, !dbg !2758
  store i64 348, ptr addrspace(271) %7, align 8, !dbg !2759
  %8 = load ptr addrspace(271), ptr %0, align 4, !dbg !2760
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2761
  store i64 0, ptr addrspace(271) %9, align 8, !dbg !2762
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !2763
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !2764
  store ptr addrspace(271) %11, ptr %0, align 4, !dbg !2765
  %12 = or i32 %1, 32768, !dbg !2766
  %13 = sext i32 %12 to i64, !dbg !2766
  %14 = or i64 %13, 4899916394579099648, !dbg !2767
  store i64 %14, ptr addrspace(271) %11, align 8, !dbg !2768
  %15 = load ptr addrspace(271), ptr %0, align 4, !dbg !2769
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !2770
  store i64 21279, ptr addrspace(271) %16, align 8, !dbg !2771
  %17 = load ptr addrspace(271), ptr %0, align 4, !dbg !2772
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !2773
  store ptr addrspace(271) %18, ptr %0, align 4, !dbg !2774
  ret void, !dbg !2775
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ScrWarp_EndStrip(ptr noundef readnone captures(none) %0) local_unnamed_addr #4 !dbg !2776 {
    #dbg_value(ptr %0, !2778, !DIExpression(), !2779)
  ret void, !dbg !2780
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ScrWarp_PutVertex(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #8 !dbg !2781 {
    #dbg_value(ptr %0, !2785, !DIExpression(), !2791)
    #dbg_value(i32 %1, !2786, !DIExpression(), !2791)
    #dbg_value(i32 %2, !2787, !DIExpression(), !2791)
    #dbg_value(i32 %3, !2788, !DIExpression(), !2791)
    #dbg_value(i32 %4, !2789, !DIExpression(), !2791)
    #dbg_value(i32 %5, !2790, !DIExpression(), !2791)
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !2792
  store i64 0, ptr addrspace(271) %7, align 8, !dbg !2793
  %8 = sext i32 %5 to i64, !dbg !2794
  %9 = or i64 %8, 4575657221408423936, !dbg !2795
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !2796
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !2797
  store i64 %9, ptr addrspace(271) %11, align 8, !dbg !2798
  %12 = load ptr addrspace(271), ptr %0, align 4, !dbg !2799
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !2800
  store ptr addrspace(271) %13, ptr %0, align 4, !dbg !2801
  %14 = shl i32 %3, 4, !dbg !2802
  %15 = sext i32 %14 to i64, !dbg !2803
  %16 = shl i32 %4, 4, !dbg !2804
  %17 = sext i32 %16 to i64, !dbg !2805
  %18 = shl nsw i64 %17, 16, !dbg !2806
  %19 = or i64 %18, %15, !dbg !2807
  store i64 %19, ptr addrspace(271) %13, align 8, !dbg !2808
  %20 = shl i32 %1, 4, !dbg !2809
  %21 = add nsw i32 %20, 28672, !dbg !2810
  %22 = sext i32 %21 to i64, !dbg !2811
  %23 = shl i32 %2, 4, !dbg !2812
  %24 = add nsw i32 %23, 29184, !dbg !2813
  %25 = sext i32 %24 to i64, !dbg !2814
  %26 = shl nsw i64 %25, 16, !dbg !2815
  %27 = or i64 %26, %22, !dbg !2816
  %28 = load ptr addrspace(271), ptr %0, align 4, !dbg !2817
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !2818
  store i64 %27, ptr addrspace(271) %29, align 8, !dbg !2819
  %30 = load ptr addrspace(271), ptr %0, align 4, !dbg !2820
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !2821
  store ptr addrspace(271) %31, ptr %0, align 4, !dbg !2822
  ret void, !dbg !2823
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @ScrWarp_Alloc(i32 noundef %0) local_unnamed_addr #9 !dbg !2824 {
    #dbg_value(i32 %0, !2855, !DIExpression(), !2870)
  %2 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !2871
    #dbg_value(ptr addrspace(271) %2, !2856, !DIExpression(), !2870)
    #dbg_value(ptr addrspace(271) null, !2867, !DIExpression(), !2870)
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2872
    #dbg_value(i32 0, !2869, !DIExpression(), !2870)
    #dbg_value(ptr addrspace(271) %3, !2868, !DIExpression(), !2870)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !2873
  %5 = icmp eq i32 %4, 0, !dbg !2877
  br i1 %5, label %42, label %6, !dbg !2878

6:                                                ; preds = %1
    #dbg_value(i32 1, !2869, !DIExpression(), !2870)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1136, !dbg !2879
    #dbg_value(ptr addrspace(271) %7, !2868, !DIExpression(), !2870)
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2873
  %9 = icmp eq i32 %8, 0, !dbg !2880
  br i1 %9, label %44, label %10, !dbg !2881

10:                                               ; preds = %6
    #dbg_value(i32 2, !2869, !DIExpression(), !2870)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2272, !dbg !2882
    #dbg_value(ptr addrspace(271) %11, !2868, !DIExpression(), !2870)
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2873
  %13 = icmp eq i32 %12, 0, !dbg !2883
  br i1 %13, label %44, label %14, !dbg !2884

14:                                               ; preds = %10
    #dbg_value(i32 3, !2869, !DIExpression(), !2870)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3408, !dbg !2885
    #dbg_value(ptr addrspace(271) %15, !2868, !DIExpression(), !2870)
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2873
  %17 = icmp eq i32 %16, 0, !dbg !2886
  br i1 %17, label %44, label %18, !dbg !2887

18:                                               ; preds = %14
    #dbg_value(i32 4, !2869, !DIExpression(), !2870)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4544, !dbg !2888
    #dbg_value(ptr addrspace(271) %19, !2868, !DIExpression(), !2870)
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2873
  %21 = icmp eq i32 %20, 0, !dbg !2889
  br i1 %21, label %44, label %22, !dbg !2890

22:                                               ; preds = %18
    #dbg_value(i32 5, !2869, !DIExpression(), !2870)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5680, !dbg !2891
    #dbg_value(ptr addrspace(271) %23, !2868, !DIExpression(), !2870)
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2873
  %25 = icmp eq i32 %24, 0, !dbg !2892
  br i1 %25, label %44, label %26, !dbg !2893

26:                                               ; preds = %22
    #dbg_value(i32 6, !2869, !DIExpression(), !2870)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 6816, !dbg !2894
    #dbg_value(ptr addrspace(271) %27, !2868, !DIExpression(), !2870)
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2873
  %29 = icmp eq i32 %28, 0, !dbg !2895
  br i1 %29, label %44, label %30, !dbg !2896

30:                                               ; preds = %26
    #dbg_value(i32 7, !2869, !DIExpression(), !2870)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 7952, !dbg !2897
    #dbg_value(ptr addrspace(271) %31, !2868, !DIExpression(), !2870)
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !2873
  %33 = icmp eq i32 %32, 0, !dbg !2898
  br i1 %33, label %44, label %34, !dbg !2899

34:                                               ; preds = %30
    #dbg_value(i32 8, !2869, !DIExpression(), !2870)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 9088, !dbg !2900
    #dbg_value(ptr addrspace(271) %35, !2868, !DIExpression(), !2870)
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2873
  %37 = icmp eq i32 %36, 0, !dbg !2901
  br i1 %37, label %44, label %38, !dbg !2902

38:                                               ; preds = %34
    #dbg_value(i32 9, !2869, !DIExpression(), !2870)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 10224, !dbg !2903
    #dbg_value(ptr addrspace(271) %39, !2868, !DIExpression(), !2870)
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !2873
  %41 = icmp eq i32 %40, 0, !dbg !2904
  br i1 %41, label %44, label %51, !dbg !2905

42:                                               ; preds = %1
    #dbg_value(ptr addrspace(271) %3, !2867, !DIExpression(), !2870)
  %43 = icmp eq ptr addrspace(271) %3, null, !dbg !2906
  br i1 %43, label %51, label %44, !dbg !2908

44:                                               ; preds = %38, %34, %30, %26, %22, %18, %14, %10, %6, %42
  %45 = phi ptr addrspace(271) [ %3, %42 ], [ %39, %38 ], [ %35, %34 ], [ %31, %30 ], [ %27, %26 ], [ %23, %22 ], [ %19, %18 ], [ %15, %14 ], [ %11, %10 ], [ %7, %6 ]
  %46 = icmp eq i32 %0, 0, !dbg !2909
  %47 = select i1 %46, i32 164, i32 168
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 %47, !dbg !2912
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !2912
  %50 = add nsw i32 %49, 1, !dbg !2912
  store i32 %50, ptr addrspace(271) %48, align 4, !dbg !2912
  br label %51, !dbg !2913

51:                                               ; preds = %44, %38, %42
  %52 = phi ptr addrspace(271) [ null, %42 ], [ null, %38 ], [ %45, %44 ]
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !2913
  ret ptr %53, !dbg !2914
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ScrWarp_Free(ptr noundef captures(none) initializes((0, 4)) %0) local_unnamed_addr #9 !dbg !2915 {
    #dbg_value(ptr %0, !2919, !DIExpression(), !2920)
  store i32 0, ptr %0, align 4, !dbg !2921
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2922
  %3 = load i32, ptr %2, align 4, !dbg !2922
  %4 = icmp eq i32 %3, 0, !dbg !2924
  %5 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !2925
  %6 = select i1 %4, i32 164, i32 168
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %6, !dbg !2925
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2925
  %9 = add nsw i32 %8, -1, !dbg !2925
  store i32 %9, ptr addrspace(271) %7, align 4, !dbg !2925
  ret void, !dbg !2926
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @ScrWarp_IsOnScreen(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 !dbg !2927 {
    #dbg_value(ptr %0, !2929, !DIExpression(), !2930)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2931
  %3 = load float, ptr %2, align 4, !dbg !2931
  %4 = fcmp ugt float %3, 0.000000e+00, !dbg !2933
  br i1 %4, label %5, label %17, !dbg !2934

5:                                                ; preds = %1
  %6 = load float, ptr %0, align 4, !dbg !2935
  %7 = fcmp ult float %6, 2.304000e+03, !dbg !2937
  %8 = fcmp ugt float %6, 1.792000e+03
  %9 = and i1 %7, %8, !dbg !2938
  br i1 %9, label %10, label %17, !dbg !2938

10:                                               ; preds = %5
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2939
  %12 = load float, ptr %11, align 4, !dbg !2939
  %13 = fcmp ult float %12, 2.272000e+03, !dbg !2941
  br i1 %13, label %14, label %17, !dbg !2942

14:                                               ; preds = %10
  %15 = fcmp ugt float %12, 1.824000e+03, !dbg !2943
  %16 = zext i1 %15 to i32, !dbg !2930
  br label %17, !dbg !2930

17:                                               ; preds = %14, %10, %5, %1
  %18 = phi i32 [ 0, %10 ], [ 0, %1 ], [ 0, %5 ], [ %16, %14 ], !dbg !2930
  ret i32 %18, !dbg !2945
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ScrWarp_Step(ptr noundef captures(none) %0) local_unnamed_addr #11 !dbg !2946 {
    #dbg_value(ptr %0, !2948, !DIExpression(), !2955)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2956
  %3 = load float, ptr %2, align 4, !dbg !2957
  %4 = fadd float %3, -1.000000e+00, !dbg !2958
  store float %4, ptr %2, align 4, !dbg !2959
  %5 = fcmp ugt float %4, 0.000000e+00, !dbg !2960
  br i1 %5, label %15, label %6, !dbg !2962

6:                                                ; preds = %1
    #dbg_value(ptr %0, !2919, !DIExpression(), !2963)
  store i32 0, ptr %0, align 4, !dbg !2966
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2967
  %8 = load i32, ptr %7, align 4, !dbg !2967
  %9 = icmp eq i32 %8, 0, !dbg !2968
  %10 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !2969
  %11 = select i1 %9, i32 164, i32 168
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %11, !dbg !2969
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2969
  %14 = add nsw i32 %13, -1, !dbg !2969
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !2969
  br label %149, !dbg !2970

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2971
  %17 = load float, ptr %16, align 4, !dbg !2971
  %18 = fcmp ogt float %17, 6.000000e+02, !dbg !2973
  br i1 %18, label %19, label %28, !dbg !2974

19:                                               ; preds = %15
    #dbg_value(ptr %0, !2919, !DIExpression(), !2975)
  store i32 0, ptr %0, align 4, !dbg !2978
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2979
  %21 = load i32, ptr %20, align 4, !dbg !2979
  %22 = icmp eq i32 %21, 0, !dbg !2980
  %23 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !2981
  %24 = select i1 %22, i32 164, i32 168
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 %24, !dbg !2981
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2981
  %27 = add nsw i32 %26, -1, !dbg !2981
  store i32 %27, ptr addrspace(271) %25, align 4, !dbg !2981
  br label %149, !dbg !2982

28:                                               ; preds = %15
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2983
  %30 = load float, ptr %29, align 4, !dbg !2983
  %31 = fadd float %17, %30, !dbg !2984
    #dbg_value(float %31, !2949, !DIExpression(), !2955)
  store float %31, ptr %16, align 4, !dbg !2985
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2986
  %33 = load float, ptr %32, align 4, !dbg !2986
  %34 = fadd float %31, %33, !dbg !2987
    #dbg_value(float %34, !2951, !DIExpression(), !2955)
  %35 = fmul float %33, 5.000000e-01, !dbg !2988
  %36 = fadd float %31, %35, !dbg !2989
    #dbg_value(float %36, !2950, !DIExpression(), !2955)
  %37 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !2990
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !2991
    #dbg_value(ptr addrspace(271) %38, !2953, !DIExpression(), !2955)
    #dbg_value(i32 0, !2954, !DIExpression(), !2955)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %40 = load float, ptr %39, align 4
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 656
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 68
  %43 = load float, ptr %42, align 4
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 96
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %46 = load float, ptr %45, align 4
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 176
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 84
  %49 = load float, ptr %48, align 4
    #dbg_value(i32 0, !2954, !DIExpression(), !2955)
    #dbg_value(ptr addrspace(271) %38, !2953, !DIExpression(), !2955)
  br label %50, !dbg !2992

50:                                               ; preds = %28, %129
  %51 = phi i64 [ 0, %28 ], [ %130, %129 ]
  %52 = phi ptr addrspace(271) [ %38, %28 ], [ %131, %129 ]
    #dbg_value(i64 %51, !2954, !DIExpression(), !2955)
    #dbg_value(ptr addrspace(271) %52, !2953, !DIExpression(), !2955)
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !2993
  %54 = fmul float %31, %53, !dbg !2996
  %55 = fadd float %40, %54, !dbg !2997
  %56 = fmul float %55, 5.000000e-01, !dbg !2998
  %57 = getelementptr inbounds nuw [3 x [2 x float]], ptr %41, i64 %51, !dbg !2999
  store float %56, ptr %57, align 4, !dbg !3000
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !3001
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !3001
  %60 = fmul float %31, %59, !dbg !3002
  %61 = fadd float %43, %60, !dbg !3003
  %62 = fmul float %61, 5.000000e-01, !dbg !3004
  %63 = getelementptr inbounds nuw i8, ptr %57, i64 4, !dbg !3005
  store float %62, ptr %63, align 4, !dbg !3006
  %64 = load float, ptr addrspace(271) %52, align 4, !dbg !3007
  %65 = fmul float %36, %64, !dbg !3008
  %66 = fadd float %40, %65, !dbg !3009
  %67 = fmul float %66, 5.000000e-01, !dbg !3010
  %68 = getelementptr inbounds nuw i8, ptr %57, i64 8, !dbg !3011
  store float %67, ptr %68, align 4, !dbg !3012
  %69 = load float, ptr addrspace(271) %58, align 4, !dbg !3013
  %70 = fmul float %36, %69, !dbg !3014
  %71 = fadd float %43, %70, !dbg !3015
  %72 = fmul float %71, 5.000000e-01, !dbg !3016
  %73 = getelementptr inbounds nuw i8, ptr %57, i64 12, !dbg !3017
  store float %72, ptr %73, align 4, !dbg !3018
  %74 = load float, ptr addrspace(271) %52, align 4, !dbg !3019
  %75 = fmul float %34, %74, !dbg !3020
  %76 = fadd float %40, %75, !dbg !3021
  %77 = fmul float %76, 5.000000e-01, !dbg !3022
  %78 = getelementptr inbounds nuw i8, ptr %57, i64 16, !dbg !3023
  store float %77, ptr %78, align 4, !dbg !3024
  %79 = load float, ptr addrspace(271) %58, align 4, !dbg !3025
  %80 = fmul float %34, %79, !dbg !3026
  %81 = fadd float %43, %80, !dbg !3027
  %82 = fmul float %81, 5.000000e-01, !dbg !3028
  %83 = getelementptr inbounds nuw i8, ptr %57, i64 20, !dbg !3029
  store float %82, ptr %83, align 4, !dbg !3030
  %84 = getelementptr inbounds nuw float, ptr %44, i64 %51, !dbg !3031
  %85 = load float, ptr %84, align 4, !dbg !3031
  %86 = fmul float %33, %85, !dbg !3032
  %87 = fadd float %31, %86, !dbg !3033
    #dbg_value(float %87, !2952, !DIExpression(), !2955)
  %88 = load float, ptr addrspace(271) %52, align 4, !dbg !3034
  %89 = fmul float %31, %88, !dbg !3035
  %90 = fadd float %46, %89, !dbg !3036
  %91 = getelementptr inbounds nuw [3 x [2 x float]], ptr %47, i64 %51, !dbg !3037
  store float %90, ptr %91, align 4, !dbg !3038
  %92 = load float, ptr addrspace(271) %58, align 4, !dbg !3039
  %93 = fmul float %31, %92, !dbg !3040
  %94 = fadd float %49, %93, !dbg !3041
  %95 = getelementptr inbounds nuw i8, ptr %91, i64 4, !dbg !3042
  store float %94, ptr %95, align 4, !dbg !3043
  %96 = load float, ptr addrspace(271) %52, align 4, !dbg !3044
  %97 = fmul float %87, %96, !dbg !3045
  %98 = fadd float %46, %97, !dbg !3046
  %99 = getelementptr inbounds nuw i8, ptr %91, i64 8, !dbg !3047
  store float %98, ptr %99, align 4, !dbg !3048
  %100 = load float, ptr addrspace(271) %58, align 4, !dbg !3049
  %101 = fmul float %87, %100, !dbg !3050
  %102 = fadd float %49, %101, !dbg !3051
  %103 = getelementptr inbounds nuw i8, ptr %91, i64 12, !dbg !3052
  store float %102, ptr %103, align 4, !dbg !3053
  %104 = load float, ptr addrspace(271) %52, align 4, !dbg !3054
  %105 = fmul float %34, %104, !dbg !3055
  %106 = fadd float %46, %105, !dbg !3056
  %107 = getelementptr inbounds nuw i8, ptr %91, i64 16, !dbg !3057
  store float %106, ptr %107, align 4, !dbg !3058
  %108 = load float, ptr addrspace(271) %58, align 4, !dbg !3059
  %109 = fmul float %34, %108, !dbg !3060
  %110 = fadd float %49, %109, !dbg !3061
  %111 = getelementptr inbounds nuw i8, ptr %91, i64 20, !dbg !3062
  store float %110, ptr %111, align 4, !dbg !3063
  %112 = fcmp olt float %56, 2.000000e+00, !dbg !3064
  br i1 %112, label %113, label %114, !dbg !3066

113:                                              ; preds = %50
  store float 2.000000e+00, ptr %57, align 4, !dbg !3067
  br label %114, !dbg !3069

114:                                              ; preds = %113, %50
  %115 = fcmp olt float %62, 0.000000e+00, !dbg !3070
  br i1 %115, label %116, label %117, !dbg !3072

116:                                              ; preds = %114
  store float 0.000000e+00, ptr %63, align 4, !dbg !3073
  br label %117, !dbg !3075

117:                                              ; preds = %116, %114
  %118 = fcmp olt float %67, 2.000000e+00, !dbg !3076
  br i1 %118, label %119, label %120, !dbg !3078

119:                                              ; preds = %117
  store float 2.000000e+00, ptr %68, align 4, !dbg !3079
  br label %120, !dbg !3081

120:                                              ; preds = %119, %117
  %121 = fcmp olt float %72, 0.000000e+00, !dbg !3082
  br i1 %121, label %122, label %123, !dbg !3084

122:                                              ; preds = %120
  store float 0.000000e+00, ptr %73, align 4, !dbg !3085
  br label %123, !dbg !3087

123:                                              ; preds = %122, %120
  %124 = fcmp olt float %77, 2.000000e+00, !dbg !3088
  br i1 %124, label %125, label %126, !dbg !3090

125:                                              ; preds = %123
  store float 2.000000e+00, ptr %78, align 4, !dbg !3091
  br label %126, !dbg !3093

126:                                              ; preds = %125, %123
  %127 = fcmp olt float %82, 0.000000e+00, !dbg !3094
  br i1 %127, label %128, label %129, !dbg !3096

128:                                              ; preds = %126
  store float 0.000000e+00, ptr %83, align 4, !dbg !3097
  br label %129, !dbg !3099

129:                                              ; preds = %126, %128
  %130 = add nuw nsw i64 %51, 1, !dbg !3100
    #dbg_value(i64 %130, !2954, !DIExpression(), !2955)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 8, !dbg !3101
    #dbg_value(ptr addrspace(271) %131, !2953, !DIExpression(), !2955)
  %132 = icmp eq i64 %130, 20, !dbg !3102
  br i1 %132, label %133, label %50, !dbg !3103, !llvm.loop !3104

133:                                              ; preds = %129
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3107
  %135 = load float, ptr %134, align 4, !dbg !3107
  %136 = fadd float %30, %135, !dbg !3108
  store float %136, ptr %29, align 4, !dbg !3109
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3110
  %138 = load float, ptr %137, align 4, !dbg !3110
  %139 = fadd float %33, %138, !dbg !3111
  store float %139, ptr %32, align 4, !dbg !3112
  %140 = fcmp ugt float %4, 6.000000e+00, !dbg !3113
  br i1 %140, label %149, label %141, !dbg !3115

141:                                              ; preds = %133
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3116
  %143 = load float, ptr %142, align 4, !dbg !3116
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3118
  %145 = load float, ptr %144, align 4, !dbg !3119
  %146 = fadd float %143, %145, !dbg !3120
  store float %146, ptr %144, align 4, !dbg !3121
  %147 = fcmp olt float %146, 0.000000e+00, !dbg !3122
  br i1 %147, label %148, label %149, !dbg !3124

148:                                              ; preds = %141
  store float 0.000000e+00, ptr %144, align 4, !dbg !3125
  br label %149, !dbg !3127

149:                                              ; preds = %133, %148, %141, %19, %6
  ret void, !dbg !3128
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrWarp_Draw(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !3129 {
  %3 = alloca [3 x i32], align 4, !DIAssignID !3160
    #dbg_assign(i1 poison, !3135, !DIExpression(), !3160, ptr %3, !DIExpression(), !3161)
  %4 = alloca ptr addrspace(271), align 4, !DIAssignID !3162
    #dbg_assign(i1 poison, !3138, !DIExpression(), !3162, ptr %4, !DIExpression(), !3161)
    #dbg_value(i32 %0, !3133, !DIExpression(), !3161)
    #dbg_value(i32 %1, !3134, !DIExpression(), !3161)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3163
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3164
    #dbg_value(i32 0, !3150, !DIExpression(), !3161)
    #dbg_value(i32 0, !3140, !DIExpression(), !3161)
    #dbg_value(i32 512, !3142, !DIExpression(), !3161)
    #dbg_value(i32 256, !3143, !DIExpression(), !3161)
    #dbg_value(i32 512, !3141, !DIExpression(), !3161)
  %5 = icmp eq i32 %0, 0, !dbg !3165
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3167
  br i1 %5, label %11, label %7, !dbg !3167

7:                                                ; preds = %2
    #dbg_value(i32 256, !3142, !DIExpression(), !3161)
    #dbg_value(i32 256, !3140, !DIExpression(), !3161)
    #dbg_value(i32 128, !3143, !DIExpression(), !3161)
  %8 = icmp eq i32 %1, 1, !dbg !3168
  %9 = select i1 %8, i32 256, i32 0, !dbg !3171
    #dbg_value(i32 %9, !3140, !DIExpression(), !3161)
  %10 = add nuw nsw i32 %9, 256, !dbg !3172
    #dbg_value(i32 %10, !3141, !DIExpression(), !3161)
  br label %11, !dbg !3173

11:                                               ; preds = %7, %2
  %12 = phi i32 [ 128, %7 ], [ 256, %2 ], !dbg !3161
  %13 = phi i32 [ 256, %7 ], [ 512, %2 ], !dbg !3161
  %14 = phi i32 [ %10, %7 ], [ 512, %2 ], !dbg !3161
  %15 = phi i32 [ %9, %7 ], [ 0, %2 ], !dbg !3161
    #dbg_value(i32 %15, !3140, !DIExpression(), !3161)
    #dbg_value(i32 %14, !3141, !DIExpression(), !3161)
    #dbg_value(i32 %13, !3142, !DIExpression(), !3161)
    #dbg_value(i32 %12, !3143, !DIExpression(), !3161)
  call void @ScrWarp_BeginPacket(ptr noundef nonnull %4, i32 noundef %15, i32 noundef %14, i32 noundef %13, i32 noundef 448, i32 noundef %12, i32 noundef 224) #14, !dbg !3174
  %16 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3175
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !3176
    #dbg_value(ptr addrspace(271) %17, !3139, !DIExpression(), !3161)
    #dbg_value(i32 9, !3144, !DIExpression(), !3161)
  %18 = load ptr addrspace(271), ptr %4, align 4
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %21, !dbg !3177

21:                                               ; preds = %11, %195
  %22 = phi ptr addrspace(271) [ %17, %11 ], [ %198, %195 ]
  %23 = phi i32 [ 9, %11 ], [ %197, %195 ]
  %24 = phi ptr addrspace(271) [ %18, %11 ], [ %196, %195 ]
    #dbg_value(ptr addrspace(271) %22, !3139, !DIExpression(), !3161)
    #dbg_value(i32 %23, !3144, !DIExpression(), !3161)
  %25 = load i32, ptr addrspace(271) %22, align 4, !dbg !3178
  %26 = icmp eq i32 %25, 0, !dbg !3180
  br i1 %26, label %195, label %27, !dbg !3181

27:                                               ; preds = %21
  br i1 %5, label %32, label %28, !dbg !3182

28:                                               ; preds = %27
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !3184
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !3184
  %31 = icmp eq i32 %30, %1, !dbg !3185
  br i1 %31, label %32, label %195, !dbg !3186

32:                                               ; preds = %28, %27
    #dbg_value(i32 0, !3146, !DIExpression(), !3161)
    #dbg_value(i32 20, !3151, !DIExpression(), !3161)
    #dbg_value(i32 8421504, !3145, !DIExpression(), !3161)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 32, !dbg !3187
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !3187
  %35 = fmul float %34, 2.550000e+02, !dbg !3188
  %36 = fptosi float %35 to i32, !dbg !3189
  store i32 %36, ptr %19, align 4, !dbg !3190, !DIAssignID !3191
    #dbg_assign(i32 %36, !3135, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3191, ptr %19, !DIExpression(), !3161)
  %37 = sdiv i32 %36, 8, !dbg !3192
  store i32 %37, ptr %3, align 4, !dbg !3193, !DIAssignID !3194
    #dbg_assign(i32 %37, !3135, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3194, ptr %3, !DIExpression(), !3161)
  store i32 %37, ptr %20, align 4, !dbg !3195, !DIAssignID !3196
    #dbg_assign(i32 %37, !3135, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3196, ptr %20, !DIExpression(), !3161)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 176
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 656
  br label %101, !dbg !3197

40:                                               ; preds = %128
    #dbg_value(i64 %106, !3146, !DIExpression(), !3161)
    #dbg_value(i32 20, !3148, !DIExpression(), !3161)
    #dbg_value(ptr addrspace(271) %113, !3152, !DIExpression(), !3198)
    #dbg_value(ptr addrspace(271) %115, !3159, !DIExpression(), !3198)
    #dbg_value(i64 %106, !3150, !DIExpression(), !3161)
    #dbg_value(i32 0, !3149, !DIExpression(), !3161)
  %41 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %38, i32 %126, !dbg !3199
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !3199
  %43 = fptosi float %42 to i32, !dbg !3199
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !3200
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !3200
  %46 = fptosi float %45 to i32, !dbg !3200
  %47 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %39, i32 %126, !dbg !3201
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !3201
  %49 = fptosi float %48 to i32, !dbg !3201
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 4, !dbg !3202
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !3202
  %52 = fptosi float %51 to i32, !dbg !3202
    #dbg_value(ptr %4, !2785, !DIExpression(), !3203)
    #dbg_value(i32 %43, !2786, !DIExpression(), !3203)
    #dbg_value(i32 %46, !2787, !DIExpression(), !3203)
    #dbg_value(i32 %49, !2788, !DIExpression(), !3203)
    #dbg_value(i32 %52, !2789, !DIExpression(), !3203)
    #dbg_value(i32 %118, !2790, !DIExpression(), !3203)
  store i64 0, ptr addrspace(271) %192, align 8, !dbg !3205
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 72, !dbg !3206
  store i64 %120, ptr addrspace(271) %53, align 8, !dbg !3207
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 80, !dbg !3208
    #dbg_assign(ptr addrspace(271) %54, !3138, !DIExpression(), !3209, ptr %4, !DIExpression(), !3161)
  %55 = shl i32 %49, 4, !dbg !3210
  %56 = sext i32 %55 to i64, !dbg !3211
  %57 = shl i32 %52, 4, !dbg !3212
  %58 = sext i32 %57 to i64, !dbg !3213
  %59 = shl nsw i64 %58, 16, !dbg !3214
  %60 = or i64 %59, %56, !dbg !3215
  store i64 %60, ptr addrspace(271) %54, align 8, !dbg !3216
  %61 = shl i32 %43, 4, !dbg !3217
  %62 = add nsw i32 %61, 28672, !dbg !3218
  %63 = sext i32 %62 to i64, !dbg !3219
  %64 = shl i32 %46, 4, !dbg !3220
  %65 = add nsw i32 %64, 29184, !dbg !3221
  %66 = sext i32 %65 to i64, !dbg !3222
  %67 = shl nsw i64 %66, 16, !dbg !3223
  %68 = or i64 %67, %63, !dbg !3224
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 88, !dbg !3225
  store i64 %68, ptr addrspace(271) %69, align 8, !dbg !3226
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 96, !dbg !3227
  store ptr addrspace(271) %70, ptr %4, align 4, !dbg !3228, !DIAssignID !3229
    #dbg_assign(ptr addrspace(271) %70, !3138, !DIExpression(), !3229, ptr %4, !DIExpression(), !3161)
  %71 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %38, i32 %127, !dbg !3230
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !3230
  %73 = fptosi float %72 to i32, !dbg !3230
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !3231
  %75 = load float, ptr addrspace(271) %74, align 4, !dbg !3231
  %76 = fptosi float %75 to i32, !dbg !3231
  %77 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %39, i32 %127, !dbg !3232
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !3232
  %79 = fptosi float %78 to i32, !dbg !3232
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 4, !dbg !3233
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !3233
  %82 = fptosi float %81 to i32, !dbg !3233
    #dbg_value(ptr %4, !2785, !DIExpression(), !3234)
    #dbg_value(i32 %73, !2786, !DIExpression(), !3234)
    #dbg_value(i32 %76, !2787, !DIExpression(), !3234)
    #dbg_value(i32 %79, !2788, !DIExpression(), !3234)
    #dbg_value(i32 %82, !2789, !DIExpression(), !3234)
    #dbg_value(i32 %123, !2790, !DIExpression(), !3234)
  store i64 0, ptr addrspace(271) %70, align 8, !dbg !3236
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 104, !dbg !3237
  store i64 %125, ptr addrspace(271) %83, align 8, !dbg !3238
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 112, !dbg !3239
    #dbg_assign(ptr addrspace(271) %84, !3138, !DIExpression(), !3240, ptr %4, !DIExpression(), !3161)
  %85 = shl i32 %79, 4, !dbg !3241
  %86 = sext i32 %85 to i64, !dbg !3242
  %87 = shl i32 %82, 4, !dbg !3243
  %88 = sext i32 %87 to i64, !dbg !3244
  %89 = shl nsw i64 %88, 16, !dbg !3245
  %90 = or i64 %89, %86, !dbg !3246
  store i64 %90, ptr addrspace(271) %84, align 8, !dbg !3247
  %91 = shl i32 %73, 4, !dbg !3248
  %92 = add nsw i32 %91, 28672, !dbg !3249
  %93 = sext i32 %92 to i64, !dbg !3250
  %94 = shl i32 %76, 4, !dbg !3251
  %95 = add nsw i32 %94, 29184, !dbg !3252
  %96 = sext i32 %95 to i64, !dbg !3253
  %97 = shl nsw i64 %96, 16, !dbg !3254
  %98 = or i64 %97, %93, !dbg !3255
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 120, !dbg !3256
  store i64 %98, ptr addrspace(271) %99, align 8, !dbg !3257
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 128, !dbg !3258
  store ptr addrspace(271) %100, ptr %4, align 4, !dbg !3259, !DIAssignID !3260
    #dbg_assign(ptr addrspace(271) %100, !3138, !DIExpression(), !3260, ptr %4, !DIExpression(), !3161)
    #dbg_value(i32 21, !3148, !DIExpression(), !3161)
  br i1 %102, label %101, label %195, !dbg !3261

101:                                              ; preds = %32, %40
  %102 = phi i1 [ true, %32 ], [ false, %40 ]
  %103 = phi ptr [ %3, %32 ], [ %6, %40 ]
  %104 = phi i64 [ 0, %32 ], [ 1, %40 ]
  %105 = phi ptr addrspace(271) [ %24, %32 ], [ %100, %40 ]
    #dbg_value(i64 %104, !3146, !DIExpression(), !3161)
  %106 = add nuw nsw i64 %104, 1, !dbg !3262
    #dbg_value(i64 %106, !3147, !DIExpression(), !3161)
    #dbg_value(ptr %4, !2748, !DIExpression(), !3263)
    #dbg_value(i32 42, !2749, !DIExpression(), !3263)
  store i64 1152921504606846977, ptr addrspace(271) %105, align 8, !dbg !3265
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 8, !dbg !3266
  store i64 14, ptr addrspace(271) %107, align 8, !dbg !3267
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 16, !dbg !3268
    #dbg_assign(ptr addrspace(271) %108, !3138, !DIExpression(), !3269, ptr %4, !DIExpression(), !3161)
  store i64 348, ptr addrspace(271) %108, align 8, !dbg !3270
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 24, !dbg !3271
  store i64 0, ptr addrspace(271) %109, align 8, !dbg !3272
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 32, !dbg !3273
    #dbg_assign(ptr addrspace(271) %110, !3138, !DIExpression(), !3274, ptr %4, !DIExpression(), !3161)
  store i64 4899916394579132458, ptr addrspace(271) %110, align 8, !dbg !3275
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 40, !dbg !3276
  store i64 21279, ptr addrspace(271) %111, align 8, !dbg !3277
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 48, !dbg !3278
  store ptr addrspace(271) %112, ptr %4, align 4, !dbg !3279, !DIAssignID !3280
    #dbg_assign(ptr addrspace(271) %112, !3138, !DIExpression(), !3280, ptr %4, !DIExpression(), !3161)
    #dbg_value(i32 0, !3148, !DIExpression(), !3161)
  %113 = addrspacecast ptr %103 to ptr addrspace(271)
  %114 = getelementptr inbounds nuw i32, ptr %3, i64 %106
  %115 = addrspacecast ptr %114 to ptr addrspace(271)
  %116 = load i32, ptr addrspace(271) %113, align 4
  %117 = shl i32 %116, 24
  %118 = or disjoint i32 %117, 8421504
  %119 = sext i32 %118 to i64
  %120 = or i64 %119, 4575657221408423936
  %121 = load i32, ptr addrspace(271) %115, align 4
  %122 = shl i32 %121, 24
  %123 = or disjoint i32 %122, 8421504
  %124 = sext i32 %123 to i64
  %125 = or i64 %124, 4575657221408423936
  %126 = trunc nuw nsw i64 %104 to i32
  %127 = trunc nuw nsw i64 %106 to i32
  br label %128, !dbg !3281

128:                                              ; preds = %101, %128
  %129 = phi i32 [ 0, %101 ], [ %193, %128 ]
  %130 = phi ptr addrspace(271) [ %112, %101 ], [ %192, %128 ]
    #dbg_value(i32 %129, !3148, !DIExpression(), !3161)
    #dbg_value(ptr addrspace(271) %113, !3152, !DIExpression(), !3198)
    #dbg_value(ptr addrspace(271) %115, !3159, !DIExpression(), !3198)
    #dbg_value(i64 %106, !3150, !DIExpression(), !3161)
    #dbg_value(i32 %129, !3149, !DIExpression(), !3161)
  %131 = getelementptr inbounds nuw [3 x [2 x float]], ptr addrspace(271) %38, i32 %129, !dbg !3199
  %132 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %131, i32 %126, !dbg !3199
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !3199
  %134 = fptosi float %133 to i32, !dbg !3199
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 4, !dbg !3200
  %136 = load float, ptr addrspace(271) %135, align 4, !dbg !3200
  %137 = fptosi float %136 to i32, !dbg !3200
  %138 = getelementptr inbounds nuw [3 x [2 x float]], ptr addrspace(271) %39, i32 %129, !dbg !3201
  %139 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %138, i32 %126, !dbg !3201
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !3201
  %141 = fptosi float %140 to i32, !dbg !3201
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 4, !dbg !3202
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !3202
  %144 = fptosi float %143 to i32, !dbg !3202
    #dbg_value(ptr %4, !2785, !DIExpression(), !3203)
    #dbg_value(i32 %134, !2786, !DIExpression(), !3203)
    #dbg_value(i32 %137, !2787, !DIExpression(), !3203)
    #dbg_value(i32 %141, !2788, !DIExpression(), !3203)
    #dbg_value(i32 %144, !2789, !DIExpression(), !3203)
    #dbg_value(i32 %118, !2790, !DIExpression(), !3203)
  store i64 0, ptr addrspace(271) %130, align 8, !dbg !3282
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 8, !dbg !3206
  store i64 %120, ptr addrspace(271) %145, align 8, !dbg !3283
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 16, !dbg !3284
    #dbg_assign(ptr addrspace(271) %146, !3138, !DIExpression(), !3209, ptr %4, !DIExpression(), !3161)
  %147 = shl i32 %141, 4, !dbg !3210
  %148 = sext i32 %147 to i64, !dbg !3211
  %149 = shl i32 %144, 4, !dbg !3212
  %150 = sext i32 %149 to i64, !dbg !3213
  %151 = shl nsw i64 %150, 16, !dbg !3214
  %152 = or i64 %151, %148, !dbg !3285
  store i64 %152, ptr addrspace(271) %146, align 8, !dbg !3286
  %153 = shl i32 %134, 4, !dbg !3217
  %154 = add nsw i32 %153, 28672, !dbg !3218
  %155 = sext i32 %154 to i64, !dbg !3219
  %156 = shl i32 %137, 4, !dbg !3220
  %157 = add nsw i32 %156, 29184, !dbg !3221
  %158 = sext i32 %157 to i64, !dbg !3222
  %159 = shl nsw i64 %158, 16, !dbg !3223
  %160 = or i64 %159, %155, !dbg !3287
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 24, !dbg !3225
  store i64 %160, ptr addrspace(271) %161, align 8, !dbg !3288
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 32, !dbg !3289
  store ptr addrspace(271) %162, ptr %4, align 4, !dbg !3290, !DIAssignID !3229
    #dbg_assign(ptr addrspace(271) %162, !3138, !DIExpression(), !3229, ptr %4, !DIExpression(), !3161)
  %163 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %131, i32 %127, !dbg !3230
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !3230
  %165 = fptosi float %164 to i32, !dbg !3230
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 4, !dbg !3231
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !3231
  %168 = fptosi float %167 to i32, !dbg !3231
  %169 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %138, i32 %127, !dbg !3232
  %170 = load float, ptr addrspace(271) %169, align 4, !dbg !3232
  %171 = fptosi float %170 to i32, !dbg !3232
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 4, !dbg !3233
  %173 = load float, ptr addrspace(271) %172, align 4, !dbg !3233
  %174 = fptosi float %173 to i32, !dbg !3233
    #dbg_value(ptr %4, !2785, !DIExpression(), !3234)
    #dbg_value(i32 %165, !2786, !DIExpression(), !3234)
    #dbg_value(i32 %168, !2787, !DIExpression(), !3234)
    #dbg_value(i32 %171, !2788, !DIExpression(), !3234)
    #dbg_value(i32 %174, !2789, !DIExpression(), !3234)
    #dbg_value(i32 %123, !2790, !DIExpression(), !3234)
  store i64 0, ptr addrspace(271) %162, align 8, !dbg !3291
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 40, !dbg !3237
  store i64 %125, ptr addrspace(271) %175, align 8, !dbg !3292
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 48, !dbg !3293
    #dbg_assign(ptr addrspace(271) %176, !3138, !DIExpression(), !3240, ptr %4, !DIExpression(), !3161)
  %177 = shl i32 %171, 4, !dbg !3241
  %178 = sext i32 %177 to i64, !dbg !3242
  %179 = shl i32 %174, 4, !dbg !3243
  %180 = sext i32 %179 to i64, !dbg !3244
  %181 = shl nsw i64 %180, 16, !dbg !3245
  %182 = or i64 %181, %178, !dbg !3294
  store i64 %182, ptr addrspace(271) %176, align 8, !dbg !3295
  %183 = shl i32 %165, 4, !dbg !3248
  %184 = add nsw i32 %183, 28672, !dbg !3249
  %185 = sext i32 %184 to i64, !dbg !3250
  %186 = shl i32 %168, 4, !dbg !3251
  %187 = add nsw i32 %186, 29184, !dbg !3252
  %188 = sext i32 %187 to i64, !dbg !3253
  %189 = shl nsw i64 %188, 16, !dbg !3254
  %190 = or i64 %189, %185, !dbg !3296
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 56, !dbg !3256
  store i64 %190, ptr addrspace(271) %191, align 8, !dbg !3297
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 64, !dbg !3298
  store ptr addrspace(271) %192, ptr %4, align 4, !dbg !3299, !DIAssignID !3260
    #dbg_assign(ptr addrspace(271) %192, !3138, !DIExpression(), !3260, ptr %4, !DIExpression(), !3161)
  %193 = add nuw nsw i32 %129, 1, !dbg !3300
    #dbg_value(i32 %193, !3148, !DIExpression(), !3161)
  %194 = icmp eq i32 %193, 20, !dbg !3301
  br i1 %194, label %40, label %128, !dbg !3302, !llvm.loop !3303

195:                                              ; preds = %40, %28, %21
  %196 = phi ptr addrspace(271) [ %24, %21 ], [ %24, %28 ], [ %100, %40 ]
  %197 = add nsw i32 %23, -1, !dbg !3307
    #dbg_value(i32 %197, !3144, !DIExpression(), !3161)
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1136, !dbg !3308
    #dbg_value(ptr addrspace(271) %198, !3139, !DIExpression(), !3161)
  %199 = icmp eq i32 %23, 0, !dbg !3309
  br i1 %199, label %200, label %21, !dbg !3310, !llvm.loop !3311

200:                                              ; preds = %195
    #dbg_value(ptr %4, !2738, !DIExpression(), !3314)
  %201 = addrspacecast ptr addrspace(271) %196 to ptr, !dbg !3316
  call void @Dma_EndDirect(ptr noundef %201) #12, !dbg !3317
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3318
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3318
  ret void, !dbg !3319
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrWarp_Init() local_unnamed_addr #2 !dbg !3320 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 172, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !3324
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !3325
  store ptr addrspace(271) %2, ptr @gScrWarp, align 4, !dbg !3326
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 172) #12, !dbg !3327
    #dbg_value(float 0xC00921FB40000000, !3323, !DIExpression(), !3328)
  %4 = tail call ptr @Heap_Alloc(i32 noundef 11360, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !3329
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3330
  %6 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3331
  store ptr addrspace(271) %5, ptr addrspace(271) %6, align 4, !dbg !3332
  %7 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3333
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3334
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3333
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 11360) #12, !dbg !3335
    #dbg_value(i32 0, !3322, !DIExpression(), !3328)
    #dbg_value(float 0xC00921FB40000000, !3323, !DIExpression(), !3328)
  br label %11, !dbg !3336

11:                                               ; preds = %0, %11
  %12 = phi float [ 0xC00921FB40000000, %0 ], [ %25, %11 ]
  %13 = phi i32 [ 0, %0 ], [ %26, %11 ]
    #dbg_value(float %12, !3323, !DIExpression(), !3328)
    #dbg_value(i32 %13, !3322, !DIExpression(), !3328)
  %14 = tail call float @Mathf_Sin(float noundef %12) #12, !dbg !3337
  %15 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3340
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !3341
  %17 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %16, i32 %13, !dbg !3340
  store float %14, ptr addrspace(271) %17, align 4, !dbg !3342
  %18 = tail call float @Mathf_Cos(float noundef %12) #12, !dbg !3343
  %19 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3344
  %20 = getelementptr inbounds nuw [2 x float], ptr addrspace(271) %19, i32 %13, !dbg !3344
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !3344
  store float %18, ptr addrspace(271) %21, align 4, !dbg !3345
  %22 = fadd float %12, 0x3FD41B2F60000000, !dbg !3346
    #dbg_value(float %22, !3323, !DIExpression(), !3328)
  %23 = fcmp ult float %22, 0x400921FB40000000, !dbg !3347
  %24 = fadd float %22, 0xC01921FB40000000, !dbg !3349
  %25 = select i1 %23, float %22, float %24, !dbg !3349
    #dbg_value(float %25, !3323, !DIExpression(), !3328)
  %26 = add nuw nsw i32 %13, 1, !dbg !3350
    #dbg_value(i32 %26, !3322, !DIExpression(), !3328)
  %27 = icmp eq i32 %26, 20, !dbg !3351
  br i1 %27, label %28, label %11, !dbg !3352, !llvm.loop !3353

28:                                               ; preds = %11
  ret void, !dbg !3356
}

; Function Attrs: noimplicitfloat
declare !dbg !3357 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3361 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrWarp_Term() local_unnamed_addr #2 !dbg !3362 {
  %1 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3363
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3365
  br i1 %2, label %8, label %3, !dbg !3366

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !3367
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3369
  tail call void @Heap_Free(ptr noundef %5) #12, !dbg !3370
  %6 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3371
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3371
  tail call void @Heap_Free(ptr noundef %7) #12, !dbg !3372
  store ptr addrspace(271) null, ptr @gScrWarp, align 4, !dbg !3373
  br label %8, !dbg !3374

8:                                                ; preds = %3, %0
  ret void, !dbg !3375
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ScrWarp_Reset() local_unnamed_addr #9 !dbg !3376 {
  %1 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3380
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !3381
    #dbg_value(ptr addrspace(271) %2, !3378, !DIExpression(), !3382)
    #dbg_value(i32 0, !3379, !DIExpression(), !3382)
    #dbg_value(i32 0, !3379, !DIExpression(), !3382)
    #dbg_value(ptr addrspace(271) %2, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !3383
    #dbg_value(i32 1, !3379, !DIExpression(), !3382)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1136, !dbg !3386
    #dbg_value(ptr addrspace(271) %3, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !3387
    #dbg_value(i32 2, !3379, !DIExpression(), !3382)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2272, !dbg !3388
    #dbg_value(ptr addrspace(271) %4, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !3389
    #dbg_value(i32 3, !3379, !DIExpression(), !3382)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 3408, !dbg !3390
    #dbg_value(ptr addrspace(271) %5, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !3391
    #dbg_value(i32 4, !3379, !DIExpression(), !3382)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4544, !dbg !3392
    #dbg_value(ptr addrspace(271) %6, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !3393
    #dbg_value(i32 5, !3379, !DIExpression(), !3382)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 5680, !dbg !3394
    #dbg_value(ptr addrspace(271) %7, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !3395
    #dbg_value(i32 6, !3379, !DIExpression(), !3382)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 6816, !dbg !3396
    #dbg_value(ptr addrspace(271) %8, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !3397
    #dbg_value(i32 7, !3379, !DIExpression(), !3382)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 7952, !dbg !3398
    #dbg_value(ptr addrspace(271) %9, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !3399
    #dbg_value(i32 8, !3379, !DIExpression(), !3382)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 9088, !dbg !3400
    #dbg_value(ptr addrspace(271) %10, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !3401
    #dbg_value(i32 9, !3379, !DIExpression(), !3382)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 10224, !dbg !3402
    #dbg_value(ptr addrspace(271) %11, !3378, !DIExpression(), !3382)
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !3403
    #dbg_value(i32 10, !3379, !DIExpression(), !3382)
    #dbg_value(ptr addrspace(271) %11, !3378, !DIExpression(DW_OP_plus_uconst, 1136, DW_OP_stack_value), !3382)
  %12 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3404
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 164, !dbg !3405
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !3406
  %14 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3407
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 168, !dbg !3407
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !3408
  ret void, !dbg !3409
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrWarp_UpdateAll() local_unnamed_addr #2 !dbg !3410 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !3418
    #dbg_assign(i1 poison, !3412, !DIExpression(), !3418, ptr %1, !DIExpression(), !3419)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3420
    #dbg_assign(i1 poison, !3413, !DIExpression(), !3420, ptr %2, !DIExpression(), !3419)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !3421
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3422
  %3 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3423
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3424
    #dbg_value(ptr addrspace(271) %4, !3414, !DIExpression(), !3419)
    #dbg_value(i32 0, !3415, !DIExpression(), !3419)
  br label %5, !dbg !3425

5:                                                ; preds = %0, %80
  %6 = phi ptr addrspace(271) [ %4, %0 ], [ %82, %80 ]
  %7 = phi i32 [ 0, %0 ], [ %81, %80 ]
    #dbg_value(ptr addrspace(271) %6, !3414, !DIExpression(), !3419)
    #dbg_value(i32 %7, !3415, !DIExpression(), !3419)
  %8 = load i32, ptr addrspace(271) %6, align 4, !dbg !3426
  %9 = icmp eq i32 %8, 0, !dbg !3430
  br i1 %9, label %80, label %10, !dbg !3431

10:                                               ; preds = %5
  %11 = and i32 %8, 2, !dbg !3432
  %12 = icmp eq i32 %11, 0, !dbg !3434
  br i1 %12, label %13, label %78, !dbg !3435

13:                                               ; preds = %10
  %14 = call i32 @Battle_IsSplitScreen() #12, !dbg !3436
  %15 = icmp eq i32 %14, 0, !dbg !3439
  br i1 %15, label %26, label %16, !dbg !3440

16:                                               ; preds = %13
  %17 = call i32 @BtlScene_IsSingleView() #12, !dbg !3441
  %18 = icmp eq i32 %17, 0, !dbg !3442
  br i1 %18, label %19, label %26, !dbg !3443

19:                                               ; preds = %16
  %20 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !3444
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !3446
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3446
  %23 = getelementptr %struct.BtlCamView, ptr addrspace(271) %20, i32 %22, !dbg !3444
  %24 = getelementptr i8, ptr addrspace(271) %23, i32 2144, !dbg !3447
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !3448
  call void @Mtx_Copy(ptr noundef nonnull %1, ptr noundef %25) #12, !dbg !3449
  br label %27, !dbg !3450

26:                                               ; preds = %16, %13
  call void @Vu0Screen_StoreMtx(ptr noundef nonnull %1) #12, !dbg !3451
  br label %27

27:                                               ; preds = %26, %19
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !3453
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3454
  call void @Mtx_ProjectInt(ptr noundef nonnull %2, ptr noundef nonnull %1, ptr noundef %29) #12, !dbg !3455
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !3456
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !3457
  call void @IVec4_ToFloat(ptr noundef %31, ptr noundef nonnull %2) #12, !dbg !3458
    #dbg_value(ptr %31, !2929, !DIExpression(), !3459)
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 8, !dbg !3462
  %33 = load float, ptr %32, align 4, !dbg !3462
  %34 = fcmp ugt float %33, 0.000000e+00, !dbg !3463
  br i1 %34, label %35, label %46, !dbg !3464

35:                                               ; preds = %27
  %36 = load float, ptr %31, align 4, !dbg !3465
  %37 = fcmp ult float %36, 2.304000e+03, !dbg !3466
  %38 = fcmp ugt float %36, 1.792000e+03
  %39 = and i1 %37, %38, !dbg !3467
  br i1 %39, label %40, label %46, !dbg !3467

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr %31, i64 4, !dbg !3468
  %42 = load float, ptr %41, align 4, !dbg !3468
  %43 = fcmp ult float %42, 2.272000e+03, !dbg !3469
  %44 = fcmp ugt float %42, 1.824000e+03
  %45 = and i1 %43, %44, !dbg !3470
  br i1 %45, label %56, label %46, !dbg !3470

46:                                               ; preds = %35, %27, %40
  %47 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3471
    #dbg_value(ptr %47, !2919, !DIExpression(), !3473)
  store i32 0, ptr %47, align 4, !dbg !3475
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 4, !dbg !3476
  %49 = load i32, ptr %48, align 4, !dbg !3476
  %50 = icmp eq i32 %49, 0, !dbg !3477
  %51 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3478
  %52 = select i1 %50, i32 164, i32 168
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 %52, !dbg !3478
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !3478
  %55 = add nsw i32 %54, -1, !dbg !3478
  store i32 %55, ptr addrspace(271) %53, align 4, !dbg !3478
  br label %80, !dbg !3479

56:                                               ; preds = %40
  %57 = fadd float %36, -1.792000e+03, !dbg !3480
  store float %57, ptr addrspace(271) %30, align 4, !dbg !3481
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !3482
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !3482
  %60 = fadd float %59, -1.824000e+03, !dbg !3483
    #dbg_value(float %60, !3417, !DIExpression(), !3419)
  store float %60, ptr addrspace(271) %58, align 4, !dbg !3484
    #dbg_value(float %57, !3416, !DIExpression(), !3419)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !3485
  store float %60, ptr addrspace(271) %61, align 4, !dbg !3486
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !3487
  store float %57, ptr addrspace(271) %62, align 4, !dbg !3488
  %63 = call i32 @Battle_IsSplitScreen() #12, !dbg !3489
  %64 = icmp eq i32 %63, 0, !dbg !3491
  br i1 %64, label %75, label %65, !dbg !3492

65:                                               ; preds = %56
  %66 = call i32 @BtlScene_IsSingleView() #12, !dbg !3493
  %67 = icmp eq i32 %66, 0, !dbg !3494
  br i1 %67, label %68, label %75, !dbg !3495

68:                                               ; preds = %65
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !3496
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !3496
  %71 = icmp eq i32 %70, 1, !dbg !3497
  br i1 %71, label %72, label %75, !dbg !3498

72:                                               ; preds = %68
  %73 = load float, ptr addrspace(271) %30, align 4, !dbg !3499
  %74 = fadd float %73, -2.560000e+02, !dbg !3501
  store float %74, ptr addrspace(271) %30, align 4, !dbg !3502
  br label %75, !dbg !3503

75:                                               ; preds = %72, %68, %65, %56
  %76 = load i32, ptr addrspace(271) %6, align 4, !dbg !3504
  %77 = or i32 %76, 2, !dbg !3505
  store i32 %77, ptr addrspace(271) %6, align 4, !dbg !3506
  br label %78, !dbg !3507

78:                                               ; preds = %75, %10
  %79 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !3508
  call void @ScrWarp_Step(ptr noundef %79) #14, !dbg !3509
  br label %80, !dbg !3510

80:                                               ; preds = %5, %78, %46
  %81 = add nuw nsw i32 %7, 1, !dbg !3511
    #dbg_value(i32 %81, !3415, !DIExpression(), !3419)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1136, !dbg !3512
    #dbg_value(ptr addrspace(271) %82, !3414, !DIExpression(), !3419)
  %83 = icmp eq i32 %81, 10, !dbg !3513
  br i1 %83, label %84, label %5, !dbg !3514, !llvm.loop !3515

84:                                               ; preds = %80
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3518
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !3518
  ret void, !dbg !3519
}

; Function Attrs: noimplicitfloat
declare !dbg !3520 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3521 dso_local i32 @BtlScene_IsSingleView() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3523 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3524 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3527 dso_local void @Mtx_ProjectInt(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3530 dso_local void @IVec4_ToFloat(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrWarp_DrawAll() local_unnamed_addr #2 !dbg !3531 {
  %1 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !3532
  %2 = icmp eq i32 %1, 0, !dbg !3534
  br i1 %2, label %6, label %3, !dbg !3535

3:                                                ; preds = %0
  %4 = tail call i32 @BtlScene_IsSingleView() #12, !dbg !3536
  %5 = icmp eq i32 %4, 0, !dbg !3537
  br i1 %5, label %7, label %6, !dbg !3538

6:                                                ; preds = %3, %0
  tail call void @ScrWarp_Draw(i32 noundef 0, i32 noundef 0) #14, !dbg !3539
  br label %20, !dbg !3541

7:                                                ; preds = %3
  %8 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3542
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 164, !dbg !3545
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3542
  %11 = icmp sgt i32 %10, 0, !dbg !3546
  br i1 %11, label %12, label %14, !dbg !3547

12:                                               ; preds = %7
  tail call void @ScrWarp_Draw(i32 noundef 1, i32 noundef 0) #14, !dbg !3548
  %13 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3550
  br label %14, !dbg !3552

14:                                               ; preds = %12, %7
  %15 = phi ptr addrspace(271) [ %13, %12 ], [ %8, %7 ], !dbg !3550
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 168, !dbg !3550
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3550
  %18 = icmp sgt i32 %17, 0, !dbg !3553
  br i1 %18, label %19, label %20, !dbg !3554

19:                                               ; preds = %14
  tail call void @ScrWarp_Draw(i32 noundef 1, i32 noundef 1) #14, !dbg !3555
  br label %20, !dbg !3557

20:                                               ; preds = %14, %19, %6
  ret void, !dbg !3558
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ScrWarp_Update() local_unnamed_addr #2 !dbg !3559 {
  %1 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3560
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 164, !dbg !3562
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !3560
  %4 = icmp sgt i32 %3, 0, !dbg !3563
  br i1 %4, label %9, label %5, !dbg !3564

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 168, !dbg !3565
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !3565
  %8 = icmp sgt i32 %7, 0, !dbg !3566
  br i1 %8, label %9, label %36, !dbg !3567

9:                                                ; preds = %5, %0
  %10 = tail call ptr @Battle_GetWork() #12, !dbg !3568
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 6640, !dbg !3571
  %12 = load i64, ptr %11, align 8, !dbg !3571
  %13 = and i64 %12, 256, !dbg !3572
  %14 = icmp eq i64 %13, 0, !dbg !3573
  br i1 %14, label %15, label %16, !dbg !3574

15:                                               ; preds = %9
  tail call void @ScrWarp_UpdateAll() #14, !dbg !3575
  br label %16, !dbg !3577

16:                                               ; preds = %15, %9
  %17 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !3578
  %18 = icmp eq i32 %17, 0, !dbg !3580
  br i1 %18, label %22, label %19, !dbg !3581

19:                                               ; preds = %16
  %20 = tail call i32 @BtlScene_IsSingleView() #12, !dbg !3582
  %21 = icmp eq i32 %20, 0, !dbg !3583
  br i1 %21, label %23, label %22, !dbg !3584

22:                                               ; preds = %19, %16
  tail call void @ScrWarp_Draw(i32 noundef 0, i32 noundef 0) #14, !dbg !3585
  br label %36, !dbg !3586

23:                                               ; preds = %19
  %24 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3587
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 164, !dbg !3588
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3587
  %27 = icmp sgt i32 %26, 0, !dbg !3589
  br i1 %27, label %28, label %30, !dbg !3590

28:                                               ; preds = %23
  tail call void @ScrWarp_Draw(i32 noundef 1, i32 noundef 0) #14, !dbg !3591
  %29 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3592
  br label %30, !dbg !3593

30:                                               ; preds = %28, %23
  %31 = phi ptr addrspace(271) [ %29, %28 ], [ %24, %23 ], !dbg !3592
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 168, !dbg !3592
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !3592
  %34 = icmp sgt i32 %33, 0, !dbg !3594
  br i1 %34, label %35, label %36, !dbg !3595

35:                                               ; preds = %30
  tail call void @ScrWarp_Draw(i32 noundef 1, i32 noundef 1) #14, !dbg !3596
  br label %36, !dbg !3597

36:                                               ; preds = %35, %30, %22, %5
  ret void, !dbg !3598
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ScrWarp_Spawn(i32 noundef %0, ptr noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #2 !dbg !3599 {
    #dbg_value(i32 %0, !3603, !DIExpression(), !3613)
    #dbg_value(ptr %1, !3604, !DIExpression(), !3613)
    #dbg_value(float %2, !3605, !DIExpression(), !3613)
    #dbg_value(float %3, !3606, !DIExpression(), !3613)
    #dbg_value(float %4, !3607, !DIExpression(), !3613)
    #dbg_value(float %5, !3608, !DIExpression(), !3613)
    #dbg_value(float %6, !3609, !DIExpression(), !3613)
    #dbg_value(i32 %0, !2855, !DIExpression(), !3614)
  %8 = load ptr addrspace(271), ptr @gScrWarp, align 4, !dbg !3616
    #dbg_value(ptr addrspace(271) %8, !2856, !DIExpression(), !3614)
    #dbg_value(ptr addrspace(271) null, !2867, !DIExpression(), !3614)
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3617
    #dbg_value(i32 0, !2869, !DIExpression(), !3614)
    #dbg_value(ptr addrspace(271) %9, !2868, !DIExpression(), !3614)
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3618
  %11 = icmp eq i32 %10, 0, !dbg !3619
  br i1 %11, label %48, label %12, !dbg !3620

12:                                               ; preds = %7
    #dbg_value(i32 1, !2869, !DIExpression(), !3614)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1136, !dbg !3621
    #dbg_value(ptr addrspace(271) %13, !2868, !DIExpression(), !3614)
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !3618
  %15 = icmp eq i32 %14, 0, !dbg !3622
  br i1 %15, label %50, label %16, !dbg !3623

16:                                               ; preds = %12
    #dbg_value(i32 2, !2869, !DIExpression(), !3614)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2272, !dbg !3624
    #dbg_value(ptr addrspace(271) %17, !2868, !DIExpression(), !3614)
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !3618
  %19 = icmp eq i32 %18, 0, !dbg !3625
  br i1 %19, label %50, label %20, !dbg !3626

20:                                               ; preds = %16
    #dbg_value(i32 3, !2869, !DIExpression(), !3614)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3408, !dbg !3627
    #dbg_value(ptr addrspace(271) %21, !2868, !DIExpression(), !3614)
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !3618
  %23 = icmp eq i32 %22, 0, !dbg !3628
  br i1 %23, label %50, label %24, !dbg !3629

24:                                               ; preds = %20
    #dbg_value(i32 4, !2869, !DIExpression(), !3614)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4544, !dbg !3630
    #dbg_value(ptr addrspace(271) %25, !2868, !DIExpression(), !3614)
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3618
  %27 = icmp eq i32 %26, 0, !dbg !3631
  br i1 %27, label %50, label %28, !dbg !3632

28:                                               ; preds = %24
    #dbg_value(i32 5, !2869, !DIExpression(), !3614)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 5680, !dbg !3633
    #dbg_value(ptr addrspace(271) %29, !2868, !DIExpression(), !3614)
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !3618
  %31 = icmp eq i32 %30, 0, !dbg !3634
  br i1 %31, label %50, label %32, !dbg !3635

32:                                               ; preds = %28
    #dbg_value(i32 6, !2869, !DIExpression(), !3614)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 6816, !dbg !3636
    #dbg_value(ptr addrspace(271) %33, !2868, !DIExpression(), !3614)
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !3618
  %35 = icmp eq i32 %34, 0, !dbg !3637
  br i1 %35, label %50, label %36, !dbg !3638

36:                                               ; preds = %32
    #dbg_value(i32 7, !2869, !DIExpression(), !3614)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 7952, !dbg !3639
    #dbg_value(ptr addrspace(271) %37, !2868, !DIExpression(), !3614)
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !3618
  %39 = icmp eq i32 %38, 0, !dbg !3640
  br i1 %39, label %50, label %40, !dbg !3641

40:                                               ; preds = %36
    #dbg_value(i32 8, !2869, !DIExpression(), !3614)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 9088, !dbg !3642
    #dbg_value(ptr addrspace(271) %41, !2868, !DIExpression(), !3614)
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !3618
  %43 = icmp eq i32 %42, 0, !dbg !3643
  br i1 %43, label %50, label %44, !dbg !3644

44:                                               ; preds = %40
    #dbg_value(i32 9, !2869, !DIExpression(), !3614)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 10224, !dbg !3645
    #dbg_value(ptr addrspace(271) %45, !2868, !DIExpression(), !3614)
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !3618
  %47 = icmp eq i32 %46, 0, !dbg !3646
  br i1 %47, label %50, label %158, !dbg !3647

48:                                               ; preds = %7
    #dbg_value(ptr addrspace(271) %9, !2867, !DIExpression(), !3614)
  %49 = icmp eq ptr addrspace(271) %9, null, !dbg !3648
  br i1 %49, label %158, label %50, !dbg !3649

50:                                               ; preds = %48, %44, %40, %36, %32, %28, %24, %20, %16, %12
  %51 = phi ptr addrspace(271) [ %9, %48 ], [ %45, %44 ], [ %41, %40 ], [ %37, %36 ], [ %33, %32 ], [ %29, %28 ], [ %25, %24 ], [ %21, %20 ], [ %17, %16 ], [ %13, %12 ]
  %52 = icmp eq i32 %0, 0, !dbg !3650
  %53 = select i1 %52, i32 164, i32 168
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %53, !dbg !3651
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !3651
  %56 = add nsw i32 %55, 1, !dbg !3651
  store i32 %56, ptr addrspace(271) %54, align 4, !dbg !3651
    #dbg_value(ptr addrspace(271) %51, !3610, !DIExpression(), !3613)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !3652
  store i32 %0, ptr addrspace(271) %57, align 4, !dbg !3653
  %58 = load i32, ptr addrspace(271) %51, align 4, !dbg !3654
  %59 = or i32 %58, 1, !dbg !3655
  store i32 %59, ptr addrspace(271) %51, align 4, !dbg !3656
  %60 = fmul float %2, 3.000000e+01, !dbg !3657
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !3658
  store float %60, ptr addrspace(271) %61, align 4, !dbg !3659
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 48, !dbg !3660
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !3661
  tail call void @Vec4_Copy(ptr noundef %63, ptr noundef %1) #12, !dbg !3662
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 12, !dbg !3663
  store float %3, ptr addrspace(271) %64, align 4, !dbg !3664
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 32, !dbg !3665
  store float 0x3FE0101000000000, ptr addrspace(271) %65, align 4, !dbg !3666
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 36, !dbg !3667
  store float 0xBFB56AC000000000, ptr addrspace(271) %66, align 4, !dbg !3668
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 24, !dbg !3669
  store float %4, ptr addrspace(271) %67, align 4, !dbg !3670
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !3671
  store float %5, ptr addrspace(271) %68, align 4, !dbg !3672
  %69 = load float, ptr addrspace(271) %61, align 4, !dbg !3673
  %70 = fmul float %5, 0xBFD3333320000000, !dbg !3674
  %71 = fdiv float %70, %69, !dbg !3674
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 20, !dbg !3675
  store float %71, ptr addrspace(271) %72, align 4, !dbg !3676
  %73 = fmul float %4, 0x4009999980000000, !dbg !3677
  %74 = fdiv float %73, %69, !dbg !3678
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 28, !dbg !3679
  store float %74, ptr addrspace(271) %75, align 4, !dbg !3680
  %76 = fmul float %6, 5.000000e-01, !dbg !3681
  %77 = fsub float 5.000000e-01, %76, !dbg !3682
    #dbg_value(float %77, !3612, !DIExpression(), !3613)
    #dbg_value(i32 0, !3611, !DIExpression(), !3613)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 96
    #dbg_value(i32 0, !3611, !DIExpression(), !3613)
  %79 = tail call float @Rand_Float01() #12, !dbg !3683
  %80 = fmul float %6, %79, !dbg !3686
  %81 = fadd float %77, %80, !dbg !3687
  store float %81, ptr addrspace(271) %78, align 4, !dbg !3688
    #dbg_value(i32 1, !3611, !DIExpression(), !3613)
  %82 = tail call float @Rand_Float01() #12, !dbg !3683
  %83 = fmul float %6, %82, !dbg !3686
  %84 = fadd float %77, %83, !dbg !3689
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 100, !dbg !3690
  store float %84, ptr addrspace(271) %85, align 4, !dbg !3691
    #dbg_value(i32 2, !3611, !DIExpression(), !3613)
  %86 = tail call float @Rand_Float01() #12, !dbg !3683
  %87 = fmul float %6, %86, !dbg !3686
  %88 = fadd float %77, %87, !dbg !3692
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 104, !dbg !3690
  store float %88, ptr addrspace(271) %89, align 4, !dbg !3693
    #dbg_value(i32 3, !3611, !DIExpression(), !3613)
  %90 = tail call float @Rand_Float01() #12, !dbg !3683
  %91 = fmul float %6, %90, !dbg !3686
  %92 = fadd float %77, %91, !dbg !3694
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 108, !dbg !3690
  store float %92, ptr addrspace(271) %93, align 4, !dbg !3695
    #dbg_value(i32 4, !3611, !DIExpression(), !3613)
  %94 = tail call float @Rand_Float01() #12, !dbg !3683
  %95 = fmul float %6, %94, !dbg !3686
  %96 = fadd float %77, %95, !dbg !3696
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 112, !dbg !3690
  store float %96, ptr addrspace(271) %97, align 4, !dbg !3697
    #dbg_value(i32 5, !3611, !DIExpression(), !3613)
  %98 = tail call float @Rand_Float01() #12, !dbg !3683
  %99 = fmul float %6, %98, !dbg !3686
  %100 = fadd float %77, %99, !dbg !3698
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 116, !dbg !3690
  store float %100, ptr addrspace(271) %101, align 4, !dbg !3699
    #dbg_value(i32 6, !3611, !DIExpression(), !3613)
  %102 = tail call float @Rand_Float01() #12, !dbg !3683
  %103 = fmul float %6, %102, !dbg !3686
  %104 = fadd float %77, %103, !dbg !3700
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 120, !dbg !3690
  store float %104, ptr addrspace(271) %105, align 4, !dbg !3701
    #dbg_value(i32 7, !3611, !DIExpression(), !3613)
  %106 = tail call float @Rand_Float01() #12, !dbg !3683
  %107 = fmul float %6, %106, !dbg !3686
  %108 = fadd float %77, %107, !dbg !3702
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 124, !dbg !3690
  store float %108, ptr addrspace(271) %109, align 4, !dbg !3703
    #dbg_value(i32 8, !3611, !DIExpression(), !3613)
  %110 = tail call float @Rand_Float01() #12, !dbg !3683
  %111 = fmul float %6, %110, !dbg !3686
  %112 = fadd float %77, %111, !dbg !3704
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 128, !dbg !3690
  store float %112, ptr addrspace(271) %113, align 4, !dbg !3705
    #dbg_value(i32 9, !3611, !DIExpression(), !3613)
  %114 = tail call float @Rand_Float01() #12, !dbg !3683
  %115 = fmul float %6, %114, !dbg !3686
  %116 = fadd float %77, %115, !dbg !3706
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 132, !dbg !3690
  store float %116, ptr addrspace(271) %117, align 4, !dbg !3707
    #dbg_value(i32 10, !3611, !DIExpression(), !3613)
  %118 = tail call float @Rand_Float01() #12, !dbg !3683
  %119 = fmul float %6, %118, !dbg !3686
  %120 = fadd float %77, %119, !dbg !3708
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 136, !dbg !3690
  store float %120, ptr addrspace(271) %121, align 4, !dbg !3709
    #dbg_value(i32 11, !3611, !DIExpression(), !3613)
  %122 = tail call float @Rand_Float01() #12, !dbg !3683
  %123 = fmul float %6, %122, !dbg !3686
  %124 = fadd float %77, %123, !dbg !3710
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 140, !dbg !3690
  store float %124, ptr addrspace(271) %125, align 4, !dbg !3711
    #dbg_value(i32 12, !3611, !DIExpression(), !3613)
  %126 = tail call float @Rand_Float01() #12, !dbg !3683
  %127 = fmul float %6, %126, !dbg !3686
  %128 = fadd float %77, %127, !dbg !3712
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 144, !dbg !3690
  store float %128, ptr addrspace(271) %129, align 4, !dbg !3713
    #dbg_value(i32 13, !3611, !DIExpression(), !3613)
  %130 = tail call float @Rand_Float01() #12, !dbg !3683
  %131 = fmul float %6, %130, !dbg !3686
  %132 = fadd float %77, %131, !dbg !3714
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 148, !dbg !3690
  store float %132, ptr addrspace(271) %133, align 4, !dbg !3715
    #dbg_value(i32 14, !3611, !DIExpression(), !3613)
  %134 = tail call float @Rand_Float01() #12, !dbg !3683
  %135 = fmul float %6, %134, !dbg !3686
  %136 = fadd float %77, %135, !dbg !3716
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 152, !dbg !3690
  store float %136, ptr addrspace(271) %137, align 4, !dbg !3717
    #dbg_value(i32 15, !3611, !DIExpression(), !3613)
  %138 = tail call float @Rand_Float01() #12, !dbg !3683
  %139 = fmul float %6, %138, !dbg !3686
  %140 = fadd float %77, %139, !dbg !3718
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 156, !dbg !3690
  store float %140, ptr addrspace(271) %141, align 4, !dbg !3719
    #dbg_value(i32 16, !3611, !DIExpression(), !3613)
  %142 = tail call float @Rand_Float01() #12, !dbg !3683
  %143 = fmul float %6, %142, !dbg !3686
  %144 = fadd float %77, %143, !dbg !3720
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 160, !dbg !3690
  store float %144, ptr addrspace(271) %145, align 4, !dbg !3721
    #dbg_value(i32 17, !3611, !DIExpression(), !3613)
  %146 = tail call float @Rand_Float01() #12, !dbg !3683
  %147 = fmul float %6, %146, !dbg !3686
  %148 = fadd float %77, %147, !dbg !3722
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 164, !dbg !3690
  store float %148, ptr addrspace(271) %149, align 4, !dbg !3723
    #dbg_value(i32 18, !3611, !DIExpression(), !3613)
  %150 = tail call float @Rand_Float01() #12, !dbg !3683
  %151 = fmul float %6, %150, !dbg !3686
  %152 = fadd float %77, %151, !dbg !3724
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 168, !dbg !3690
  store float %152, ptr addrspace(271) %153, align 4, !dbg !3725
    #dbg_value(i32 19, !3611, !DIExpression(), !3613)
  %154 = tail call float @Rand_Float01() #12, !dbg !3683
  %155 = fmul float %6, %154, !dbg !3686
  %156 = fadd float %77, %155, !dbg !3726
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 172, !dbg !3690
  store float %156, ptr addrspace(271) %157, align 4, !dbg !3727
    #dbg_value(i32 20, !3611, !DIExpression(), !3613)
  br label %158, !dbg !3728

158:                                              ; preds = %50, %44, %48
  %159 = phi i32 [ 0, %44 ], [ 0, %48 ], [ 1, %50 ], !dbg !3613
  ret i32 %159, !dbg !3728
}

; Function Attrs: noimplicitfloat
declare !dbg !3729 dso_local float @Rand_Float01() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFog_SetupTex(ptr noundef %0, i16 noundef %1) local_unnamed_addr #2 !dbg !3732 {
    #dbg_value(ptr %0, !3776, !DIExpression(), !3778)
    #dbg_value(i16 %1, !3777, !DIExpression(), !3778)
  tail call void @GfxClut_InitPacket(ptr noundef %0, i16 noundef %1) #12, !dbg !3779
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1168, !dbg !3780
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !3781
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !3782
  store ptr addrspace(271) %4, ptr %5, align 4, !dbg !3783
  ret void, !dbg !3784
}

; Function Attrs: noimplicitfloat
declare !dbg !3785 dso_local void @GfxClut_InitPacket(ptr noundef, i16 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFog_BuildClut(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #2 !dbg !3788 {
  %5 = alloca [256 x float], align 16, !DIAssignID !3806
    #dbg_assign(i1 poison, !3797, !DIExpression(), !3806, ptr %5, !DIExpression(), !3807)
    #dbg_value(ptr %0, !3793, !DIExpression(), !3807)
    #dbg_value(ptr %1, !3794, !DIExpression(), !3807)
    #dbg_value(i32 %2, !3795, !DIExpression(), !3807)
    #dbg_value(float %3, !3796, !DIExpression(), !3807)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3808
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 1216, !dbg !3809
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !3810
    #dbg_value(ptr addrspace(271) %7, !3801, !DIExpression(), !3807)
  %8 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 1024) #12, !dbg !3811
  call void @StgCurve_Build(ptr noundef %1, ptr noundef nonnull %5) #12, !dbg !3812
    #dbg_value(i32 0, !3802, !DIExpression(), !3807)
  br label %9, !dbg !3813

9:                                                ; preds = %4, %9
  %10 = phi i64 [ 0, %4 ], [ %31, %9 ]
    #dbg_value(i64 %10, !3802, !DIExpression(), !3807)
  %11 = trunc nuw nsw i64 %10 to i32, !dbg !3814
  %12 = and i32 %11, 231, !dbg !3814
  %13 = trunc i64 %10 to i32, !dbg !3815
  %14 = shl i32 %13, 1, !dbg !3815
  %15 = and i32 %14, 16, !dbg !3815
  %16 = or disjoint i32 %12, %15, !dbg !3816
  %17 = lshr i32 %11, 1, !dbg !3817
  %18 = and i32 %17, 8, !dbg !3817
  %19 = or disjoint i32 %16, %18, !dbg !3818
    #dbg_value(i32 %19, !3803, !DIExpression(), !3819)
  %20 = shl nuw nsw i32 %19, 2, !dbg !3820
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %20, !dbg !3821
  store i8 0, ptr addrspace(271) %21, align 1, !dbg !3822
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1, !dbg !3823
  store i8 0, ptr addrspace(271) %22, align 1, !dbg !3824
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2, !dbg !3825
  store i8 0, ptr addrspace(271) %23, align 1, !dbg !3826
  %24 = getelementptr inbounds nuw float, ptr %5, i64 %10, !dbg !3827
  %25 = load float, ptr %24, align 4, !dbg !3827
  %26 = fmul float %25, 1.280000e+02, !dbg !3828
  %27 = fmul float %3, %26, !dbg !3829
  %28 = fptoui float %27 to i32, !dbg !3830
  %29 = trunc i32 %28 to i8, !dbg !3831
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 3, !dbg !3832
  store i8 %29, ptr addrspace(271) %30, align 1, !dbg !3833
  %31 = add nuw nsw i64 %10, 1, !dbg !3834
    #dbg_value(i64 %31, !3802, !DIExpression(), !3807)
  %32 = icmp eq i64 %31, 256, !dbg !3835
  br i1 %32, label %33, label %9, !dbg !3836, !llvm.loop !3837

33:                                               ; preds = %9
  %34 = icmp eq i32 %2, 0, !dbg !3840
  br i1 %34, label %40, label %35, !dbg !3842

35:                                               ; preds = %33
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1020, !dbg !3843
  store i8 0, ptr addrspace(271) %36, align 1, !dbg !3845
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1021, !dbg !3846
  store i8 0, ptr addrspace(271) %37, align 1, !dbg !3847
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1022, !dbg !3848
  store i8 0, ptr addrspace(271) %38, align 1, !dbg !3849
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1023, !dbg !3850
  store i8 0, ptr addrspace(271) %39, align 1, !dbg !3851
  br label %40, !dbg !3852

40:                                               ; preds = %35, %33
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3853
  ret void, !dbg !3854
}

; Function Attrs: noimplicitfloat
declare !dbg !3855 dso_local void @StgCurve_Build(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFog_Init(i16 noundef %0) local_unnamed_addr #2 !dbg !3858 {
    #dbg_value(i16 %0, !3862, !DIExpression(), !3863)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 1536, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !3864
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3865
  store ptr addrspace(271) %3, ptr @gStgFog, align 4, !dbg !3866
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 1536) #12, !dbg !3867
  %5 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !3868
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3868
    #dbg_value(ptr %6, !3776, !DIExpression(), !3869)
    #dbg_value(i16 %0, !3777, !DIExpression(), !3869)
  tail call void @GfxClut_InitPacket(ptr noundef %6, i16 noundef %0) #12, !dbg !3871
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 1168, !dbg !3872
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3873
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 1216, !dbg !3874
  store ptr addrspace(271) %8, ptr %9, align 4, !dbg !3875
  %10 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !3876
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1488, !dbg !3879
  store i32 -2139062144, ptr addrspace(271) %11, align 4, !dbg !3880
  ret void, !dbg !3881
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @StgFog_ResetColor() local_unnamed_addr #7 !dbg !3877 {
  %1 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !3882
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1488, !dbg !3883
  store i32 -2139062144, ptr addrspace(271) %2, align 4, !dbg !3884
  ret void, !dbg !3885
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFog_Term() local_unnamed_addr #2 !dbg !3886 {
  %1 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !3887
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3889
  br i1 %2, label %5, label %3, !dbg !3890

3:                                                ; preds = %0
  %4 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !3891
  tail call void @Heap_Free(ptr noundef %4) #12, !dbg !3893
  store ptr addrspace(271) null, ptr @gStgFog, align 4, !dbg !3894
  br label %5, !dbg !3895

5:                                                ; preds = %3, %0
  ret void, !dbg !3896
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFog_Draw() local_unnamed_addr #2 !dbg !3897 {
  %1 = alloca ptr addrspace(271), align 4, !DIAssignID !3913
    #dbg_assign(i1 poison, !3901, !DIExpression(), !3913, ptr %1, !DIExpression(), !3914)
  %2 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !3915
    #dbg_value(ptr addrspace(271) %2, !3899, !DIExpression(), !3914)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !3916
    #dbg_value(i32 512, !3902, !DIExpression(), !3914)
    #dbg_value(i32 256, !3903, !DIExpression(), !3914)
    #dbg_value(i32 448, !3904, !DIExpression(), !3914)
    #dbg_value(i32 224, !3905, !DIExpression(), !3914)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1172, !dbg !3917
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3918
  tail call void @Dma_AddData(ptr noundef %4, i32 noundef 16) #12, !dbg !3919
  tail call void @Dma_AddTexFlush() #12, !dbg !3920
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3921
  %6 = and i32 %5, 1, !dbg !3922
  %7 = icmp eq i32 %6, 0, !dbg !3923
  %8 = select i1 %7, i32 112, i32 0, !dbg !3923
  tail call void @Dma_AddFrame(i32 noundef %8, i32 noundef 8, i32 noundef 16777215) #12, !dbg !3924
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 1) #12, !dbg !3925
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1204, !dbg !3926
  %10 = load i16, ptr addrspace(271) %9, align 4, !dbg !3926
  %11 = zext i16 %10 to i32, !dbg !3927
  tail call void @GfxPost_DrawDepthClut(i32 noundef 0, i32 noundef 7168, i32 noundef %11, i64 noundef 549755813960) #12, !dbg !3928
  tail call void @Dma_AddZbuf(i32 noundef 224, i32 noundef 0) #12, !dbg !3929
    #dbg_value(i32 10752, !3906, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3930)
    #dbg_value(i32 poison, !3906, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3930)
    #dbg_value(i32 336, !3909, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3930)
    #dbg_value(i32 poison, !3909, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3930)
    #dbg_value(i64 4, !3912, !DIExpression(), !3930)
  %12 = tail call i32 @Tex_Log2Size(i32 noundef 256) #12, !dbg !3931
    #dbg_value(i32 %12, !3910, !DIExpression(), !3930)
  %13 = tail call i32 @Tex_Log2Size(i32 noundef 224) #12, !dbg !3932
    #dbg_value(i32 %13, !3911, !DIExpression(), !3930)
  %14 = tail call ptr @Dma_BeginDirect() #12, !dbg !3933
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !3934
  store ptr addrspace(271) %15, ptr %1, align 4, !dbg !3935, !DIAssignID !3936
    #dbg_assign(ptr addrspace(271) %15, !3901, !DIExpression(), !3936, ptr %1, !DIExpression(), !3914)
  call void @Gfx_PutDefaultEnv(ptr noundef nonnull %1) #12, !dbg !3937
  %16 = load ptr addrspace(271), ptr %1, align 4, !dbg !3938
  store i64 1152921504606846980, ptr addrspace(271) %16, align 8, !dbg !3939
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !3940
  store i64 14, ptr addrspace(271) %17, align 8, !dbg !3941
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !3942
    #dbg_assign(ptr addrspace(271) %18, !3901, !DIExpression(), !3943, ptr %1, !DIExpression(), !3914)
  store i64 262480, ptr addrspace(271) %18, align 8, !dbg !3944
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !3945
  store i64 76, ptr addrspace(271) %19, align 8, !dbg !3946
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 32, !dbg !3947
    #dbg_assign(ptr addrspace(271) %20, !3901, !DIExpression(), !3948, ptr %1, !DIExpression(), !3914)
  store i64 5117051104, ptr addrspace(271) %20, align 8, !dbg !3949
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 40, !dbg !3950
  store i64 78, ptr addrspace(271) %21, align 8, !dbg !3951
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !3952
    #dbg_assign(ptr addrspace(271) %22, !3901, !DIExpression(), !3953, ptr %1, !DIExpression(), !3914)
  store i64 196608, ptr addrspace(271) %22, align 8, !dbg !3954
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 56, !dbg !3955
  store i64 71, ptr addrspace(271) %23, align 8, !dbg !3956
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 64, !dbg !3957
    #dbg_assign(ptr addrspace(271) %24, !3901, !DIExpression(), !3958, ptr %1, !DIExpression(), !3914)
  %25 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3959
  %26 = and i32 %25, 1, !dbg !3960
  %27 = icmp eq i32 %26, 0, !dbg !3961
  %28 = select i1 %27, i64 44627529216, i64 44627525632, !dbg !3962
  store i64 %28, ptr addrspace(271) %24, align 8, !dbg !3963
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 72, !dbg !3964
  store i64 6, ptr addrspace(271) %29, align 8, !dbg !3965
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 80, !dbg !3966
  store ptr addrspace(271) %30, ptr %1, align 4, !dbg !3967, !DIAssignID !3968
    #dbg_assign(ptr addrspace(271) %30, !3901, !DIExpression(), !3968, ptr %1, !DIExpression(), !3914)
  call void @Dma_PutTexStrips(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef 256, i32 noundef 224, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 512, i32 noundef 448, i32 noundef 0, i32 noundef 0, i32 noundef -2139062144, i32 noundef 1) #12, !dbg !3969
  %31 = load ptr addrspace(271), ptr %1, align 4, !dbg !3970
  store i64 1152921504606846979, ptr addrspace(271) %31, align 8, !dbg !3971
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !3972
  store i64 14, ptr addrspace(271) %32, align 8, !dbg !3973
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 16, !dbg !3974
    #dbg_assign(ptr addrspace(271) %33, !3901, !DIExpression(), !3975, ptr %1, !DIExpression(), !3914)
  %34 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3976
  %35 = and i32 %34, 1, !dbg !3977
  %36 = icmp eq i32 %35, 0, !dbg !3978
  %37 = select i1 %36, i64 -72057594037403536, i64 -72057594037403648, !dbg !3979
  store i64 %37, ptr addrspace(271) %33, align 8, !dbg !3980
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !3981
  store i64 76, ptr addrspace(271) %38, align 8, !dbg !3982
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 32, !dbg !3983
    #dbg_assign(ptr addrspace(271) %39, !3901, !DIExpression(), !3984, ptr %1, !DIExpression(), !3914)
  store i64 549755813972, ptr addrspace(271) %39, align 8, !dbg !3985
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 40, !dbg !3986
  store i64 66, ptr addrspace(271) %40, align 8, !dbg !3987
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 48, !dbg !3988
    #dbg_assign(ptr addrspace(271) %41, !3901, !DIExpression(), !3989, ptr %1, !DIExpression(), !3914)
  %42 = sext i32 %12 to i64, !dbg !3990
  %43 = shl nsw i64 %42, 26, !dbg !3991
  %44 = sext i32 %13 to i64, !dbg !3992
  %45 = shl nsw i64 %44, 30, !dbg !3993
  %46 = or i64 %43, %45, !dbg !3994
  %47 = or disjoint i64 %46, 76288, !dbg !3994
  store i64 %47, ptr addrspace(271) %41, align 8, !dbg !3995
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 56, !dbg !3996
  store i64 6, ptr addrspace(271) %48, align 8, !dbg !3997
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 64, !dbg !3998
  store ptr addrspace(271) %49, ptr %1, align 4, !dbg !3999, !DIAssignID !4000
    #dbg_assign(ptr addrspace(271) %49, !3901, !DIExpression(), !4000, ptr %1, !DIExpression(), !3914)
  call void @Dma_PutTexStrips(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef 512, i32 noundef 448, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 256, i32 noundef 224, i32 noundef 8, i32 noundef 8, i32 noundef -2139062144, i32 noundef 1) #12, !dbg !4001
  %50 = load ptr addrspace(271), ptr %1, align 4, !dbg !4002
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !4002
  call void @Dma_EndDirect(ptr noundef %51) #12, !dbg !4003
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !4004
  ret void, !dbg !4005
}

; Function Attrs: noimplicitfloat
declare !dbg !4006 dso_local void @Dma_AddTexFlush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4007 dso_local void @Dma_AddFrame(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4010 dso_local void @Dma_AddZbuf(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4011 dso_local void @GfxPost_DrawDepthClut(i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4014 dso_local i32 @Tex_Log2Size(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @StgFog_SetParams(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !4017 {
  %2 = alloca [256 x float], align 16, !DIAssignID !4032
    #dbg_value(ptr %0, !4030, !DIExpression(), !4033)
    #dbg_value(ptr addrspace(271) poison, !4031, !DIExpression(), !4033)
  %3 = icmp eq ptr %0, null, !dbg !4034
  br i1 %3, label %4, label %16, !dbg !4036

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4037
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1492, !dbg !4039
  store i32 1, ptr addrspace(271) %6, align 4, !dbg !4040
  %7 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4041
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1280, !dbg !4042
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4043
  tail call void @Vec4_Set(ptr noundef %9, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !4044
  %10 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4045
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1344, !dbg !4045
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4046
  tail call void @Vec4_Set(ptr noundef %12, float noundef 2.220000e+02, float noundef 0.000000e+00, float noundef 2.300000e+01, float noundef 1.000000e+00) #12, !dbg !4047
  %13 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4048
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1408, !dbg !4048
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !4049
  tail call void @Vec4_Set(ptr noundef %15, float noundef 2.550000e+02, float noundef 0.000000e+00, float noundef 2.550000e+02, float noundef 1.000000e+00) #12, !dbg !4050
  br label %50, !dbg !4051

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4052
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !4053
    #dbg_value(ptr addrspace(271) %18, !4031, !DIExpression(), !4033)
  %19 = load i32, ptr %0, align 4, !dbg !4054
  %20 = lshr i32 %19, 1, !dbg !4056
  %21 = and i32 %20, 1, !dbg !4057
  %22 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4058
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1492, !dbg !4059
  store i32 %21, ptr addrspace(271) %23, align 4, !dbg !4060
  %24 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4061
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1280, !dbg !4062
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !4063
  %27 = load i8, ptr addrspace(271) %18, align 4, !dbg !4064
  %28 = uitofp i8 %27 to float, !dbg !4064
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1, !dbg !4065
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !4065
  %31 = uitofp i8 %30 to float, !dbg !4065
  tail call void @Vec4_Set(ptr noundef %26, float noundef %28, float noundef 0.000000e+00, float noundef %31, float noundef 1.000000e+00) #12, !dbg !4066
  %32 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4067
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1344, !dbg !4067
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !4068
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2, !dbg !4069
  %36 = load i8, ptr addrspace(271) %35, align 2, !dbg !4069
  %37 = uitofp i8 %36 to float, !dbg !4069
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 3, !dbg !4070
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !4070
  %40 = uitofp i8 %39 to float, !dbg !4070
  tail call void @Vec4_Set(ptr noundef %34, float noundef %37, float noundef 0.000000e+00, float noundef %40, float noundef 1.000000e+00) #12, !dbg !4071
  %41 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4072
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1408, !dbg !4072
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !4073
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !4074
  %45 = load i8, ptr addrspace(271) %44, align 4, !dbg !4074
  %46 = uitofp i8 %45 to float, !dbg !4074
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 5, !dbg !4075
  %48 = load i8, ptr addrspace(271) %47, align 1, !dbg !4075
  %49 = uitofp i8 %48 to float, !dbg !4075
  tail call void @Vec4_Set(ptr noundef %43, float noundef %46, float noundef 0.000000e+00, float noundef %49, float noundef 1.000000e+00) #12, !dbg !4076
  br label %50

50:                                               ; preds = %16, %4
  %51 = load ptr addrspace(271), ptr @gStgFog, align 4, !dbg !4077
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !4077
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 1280, !dbg !4078
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !4079
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 1492, !dbg !4080
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !4080
    #dbg_assign(i1 poison, !3797, !DIExpression(), !4032, ptr %2, !DIExpression(), !4081)
    #dbg_value(ptr %52, !3793, !DIExpression(), !4081)
    #dbg_value(ptr %54, !3794, !DIExpression(), !4081)
    #dbg_value(i32 %56, !3795, !DIExpression(), !4081)
    #dbg_value(float 1.000000e+00, !3796, !DIExpression(), !4081)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4083
  %57 = getelementptr inbounds nuw i8, ptr %52, i64 1216, !dbg !4084
  %58 = load ptr addrspace(271), ptr %57, align 4, !dbg !4085
    #dbg_value(ptr addrspace(271) %58, !3801, !DIExpression(), !4081)
  %59 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 1024) #12, !dbg !4086
  call void @StgCurve_Build(ptr noundef %54, ptr noundef nonnull %2) #12, !dbg !4087
    #dbg_value(i32 0, !3802, !DIExpression(), !4081)
  br label %60, !dbg !4088

60:                                               ; preds = %60, %50
  %61 = phi i64 [ 0, %50 ], [ %80, %60 ]
    #dbg_value(i64 %61, !3802, !DIExpression(), !4081)
  %62 = trunc nuw nsw i64 %61 to i32, !dbg !4089
  %63 = and i32 %62, 231, !dbg !4089
  %64 = shl i32 %62, 1, !dbg !4090
  %65 = and i32 %64, 16, !dbg !4090
  %66 = or disjoint i32 %63, %65, !dbg !4091
  %67 = lshr i32 %62, 1, !dbg !4092
  %68 = and i32 %67, 8, !dbg !4092
  %69 = or disjoint i32 %66, %68, !dbg !4093
    #dbg_value(i32 %69, !3803, !DIExpression(), !4094)
  %70 = shl nuw nsw i32 %69, 2, !dbg !4095
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 %70, !dbg !4096
  store i8 0, ptr addrspace(271) %71, align 1, !dbg !4097
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 1, !dbg !4098
  store i8 0, ptr addrspace(271) %72, align 1, !dbg !4099
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 2, !dbg !4100
  store i8 0, ptr addrspace(271) %73, align 1, !dbg !4101
  %74 = getelementptr inbounds nuw float, ptr %2, i64 %61, !dbg !4102
  %75 = load float, ptr %74, align 4, !dbg !4102
  %76 = fmul float %75, 1.280000e+02, !dbg !4103
  %77 = fptoui float %76 to i32, !dbg !4104
  %78 = trunc i32 %77 to i8, !dbg !4105
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 3, !dbg !4106
  store i8 %78, ptr addrspace(271) %79, align 1, !dbg !4107
  %80 = add nuw nsw i64 %61, 1, !dbg !4108
    #dbg_value(i64 %80, !3802, !DIExpression(), !4081)
  %81 = icmp eq i64 %80, 256, !dbg !4109
  br i1 %81, label %82, label %60, !dbg !4110, !llvm.loop !4111

82:                                               ; preds = %60
  %83 = icmp eq i32 %56, 0, !dbg !4114
  br i1 %83, label %89, label %84, !dbg !4115

84:                                               ; preds = %82
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1020, !dbg !4116
  store i8 0, ptr addrspace(271) %85, align 1, !dbg !4117
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1021, !dbg !4118
  store i8 0, ptr addrspace(271) %86, align 1, !dbg !4119
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1022, !dbg !4120
  store i8 0, ptr addrspace(271) %87, align 1, !dbg !4121
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1023, !dbg !4122
  store i8 0, ptr addrspace(271) %88, align 1, !dbg !4123
  br label %89, !dbg !4124

89:                                               ; preds = %82, %84
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4125
  ret void, !dbg !4126
}

; Function Attrs: noimplicitfloat
declare !dbg !4127 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!6}
!llvm.module.flags = !{!151, !152, !153, !154, !155, !156, !157}
!llvm.ident = !{!158}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sPath", scope: !2, file: !3, line: 669, type: !150, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "StgAmb_Update10", scope: !3, file: !3, line: 668, type: !4, scopeLine: 668, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !78, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/stg_b.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{null}
!6 = distinct !DICompileUnit(language: DW_LANG_C89, file: !7, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !8, globals: !77, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "/src/src/battle/stg_b.c", directory: "/src")
!8 = !{!9, !40, !15, !43, !45, !54, !55, !56, !57, !41, !59}
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRes", file: !11, line: 111, baseType: !12)
!11 = !DIFile(filename: "include/battle/battle_work.h", directory: "/src")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRes", file: !11, line: 96, size: 640, elements: !13)
!13 = !{!14, !18, !20, !21, !22, !23, !24, !25, !26, !30, !31, !32, !33, !34}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !12, file: !11, line: 97, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !16, line: 17, baseType: !17)
!16 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !12, file: !11, line: 98, baseType: !19, size: 32, offset: 32)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !12, file: !11, line: 99, baseType: !19, size: 32, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "bank", scope: !12, file: !11, line: 100, baseType: !19, size: 32, offset: 96)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !12, file: !11, line: 101, baseType: !19, size: 32, offset: 128)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "transition", scope: !12, file: !11, line: 102, baseType: !19, size: 32, offset: 160)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "sndCommon", scope: !12, file: !11, line: 103, baseType: !19, size: 32, offset: 192)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "sndStage", scope: !12, file: !11, line: 104, baseType: !19, size: 32, offset: 224)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "sndChara", scope: !12, file: !11, line: 105, baseType: !27, size: 64, offset: 256)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 2)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !12, file: !11, line: 106, baseType: !15, size: 32, offset: 320)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "stageSize", scope: !12, file: !11, line: 107, baseType: !15, size: 32, offset: 352)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !12, file: !11, line: 108, baseType: !15, size: 32, offset: 384)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "bankSize", scope: !12, file: !11, line: 109, baseType: !15, size: 32, offset: 416)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !12, file: !11, line: 110, baseType: !35, size: 192, offset: 448)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 192, elements: !38)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !16, line: 14, baseType: !37)
!37 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!38 = !{!39}
!39 = !DISubrange(count: 24)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !16, line: 20, baseType: !42)
!42 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !16, line: 21, baseType: !44)
!44 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !47, line: 13, baseType: !48)
!47 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !47, line: 8, size: 128, elements: !49)
!49 = !{!50, !51, !52, !53}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !48, file: !47, line: 9, baseType: !44, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !48, file: !47, line: 10, baseType: !44, size: 32, offset: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !48, file: !47, line: 11, baseType: !44, size: 32, offset: 64)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !48, file: !47, line: 12, baseType: !44, size: 32, offset: 96)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !16, line: 18, baseType: !58)
!58 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "GsQword", file: !62, line: 109, baseType: !63)
!62 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!63 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "GsQword", file: !62, line: 105, size: 128, elements: !64)
!64 = !{!65, !71, !73}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !63, file: !62, line: 106, baseType: !66, size: 128, align: 128)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "u128", file: !62, line: 9, baseType: !67)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !62, line: 9, size: 128, align: 128, elements: !68)
!68 = !{!69, !70}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "lo", scope: !67, file: !62, line: 9, baseType: !41, size: 64)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "hi", scope: !67, file: !62, line: 9, baseType: !41, size: 64, offset: 64)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !63, file: !62, line: 107, baseType: !72, size: 128)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 128, elements: !28)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !63, file: !62, line: 108, baseType: !74, size: 128)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 128, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 4)
!77 = !{!0}
!78 = !{!79, !86, !94, !95, !97, !110, !142, !143, !144, !145, !146, !149}
!79 = !DILocalVariable(name: "m", scope: !2, file: !3, line: 675, type: !80)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !47, line: 27, baseType: !81)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !47, line: 25, size: 512, elements: !82)
!82 = !{!83}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !81, file: !47, line: 26, baseType: !84, size: 512)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 512, elements: !85)
!85 = !{!76, !76}
!86 = !DILocalVariable(name: "pts", scope: !2, file: !3, line: 676, type: !87)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgAmbPath", file: !3, line: 62, baseType: !88)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgAmbPath", file: !3, line: 60, size: 1024, align: 128, elements: !89)
!89 = !{!90}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !88, file: !3, line: 61, baseType: !91, size: 1024)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 1024, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 8)
!94 = !DILocalVariable(name: "pos", scope: !2, file: !3, line: 677, type: !46)
!95 = !DILocalVariable(name: "h", scope: !2, file: !3, line: 678, type: !96)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 128, elements: !75)
!97 = !DILocalVariable(name: "amb", scope: !2, file: !3, line: 679, type: !98)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgAmb", file: !100, line: 100, baseType: !101)
!100 = !DIFile(filename: "include/battle/stg_b.h", directory: "/src")
!101 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgAmb", file: !100, line: 93, size: 224, elements: !102)
!102 = !{!103, !104, !105, !106, !107, !109}
!103 = !DIDerivedType(tag: DW_TAG_member, name: "bgmScale", scope: !101, file: !100, line: 94, baseType: !43, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !101, file: !100, line: 95, baseType: !15, size: 32, offset: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "seScale", scope: !101, file: !100, line: 96, baseType: !43, size: 32, offset: 64)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !101, file: !100, line: 97, baseType: !15, size: 32, offset: 96)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !101, file: !100, line: 98, baseType: !108, size: 64, offset: 128)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 64, elements: !28)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !101, file: !100, line: 99, baseType: !54, size: 32, offset: 192)
!110 = !DILocalVariable(name: "view", scope: !2, file: !3, line: 680, type: !111)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "View", file: !113, line: 92, baseType: !114)
!113 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "View", file: !113, line: 65, size: 4864, align: 128, elements: !115)
!115 = !{!116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !114, file: !113, line: 66, baseType: !80, size: 512)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !114, file: !113, line: 67, baseType: !80, size: 512, offset: 512)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "view2screen", scope: !114, file: !113, line: 68, baseType: !80, size: 512, offset: 1024)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "view2clip", scope: !114, file: !113, line: 69, baseType: !80, size: 512, offset: 1536)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk100", scope: !114, file: !113, line: 70, baseType: !80, size: 512, offset: 2048)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !114, file: !113, line: 71, baseType: !80, size: 512, offset: 2560)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "world2clip", scope: !114, file: !113, line: 72, baseType: !80, size: 512, offset: 3072)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C0", scope: !114, file: !113, line: 73, baseType: !80, size: 512, offset: 3584)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX0", scope: !114, file: !113, line: 74, baseType: !15, size: 32, offset: 4096)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "scissorX1", scope: !114, file: !113, line: 75, baseType: !15, size: 32, offset: 4128)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY0", scope: !114, file: !113, line: 76, baseType: !15, size: 32, offset: 4160)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "scissorY1", scope: !114, file: !113, line: 77, baseType: !15, size: 32, offset: 4192)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "screenSize", scope: !114, file: !113, line: 78, baseType: !46, size: 128, offset: 4224)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !114, file: !113, line: 79, baseType: !46, size: 128, offset: 4352)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "aspect", scope: !114, file: !113, line: 80, baseType: !43, size: 32, offset: 4480)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !114, file: !113, line: 81, baseType: !43, size: 32, offset: 4512)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "aspectX", scope: !114, file: !113, line: 82, baseType: !43, size: 32, offset: 4544)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "aspectY", scope: !114, file: !113, line: 83, baseType: !43, size: 32, offset: 4576)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "centerX", scope: !114, file: !113, line: 84, baseType: !43, size: 32, offset: 4608)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "centerY", scope: !114, file: !113, line: 85, baseType: !43, size: 32, offset: 4640)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "zMin", scope: !114, file: !113, line: 86, baseType: !43, size: 32, offset: 4672)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "zMax", scope: !114, file: !113, line: 87, baseType: !43, size: 32, offset: 4704)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "nearZ", scope: !114, file: !113, line: 88, baseType: !43, size: 32, offset: 4736)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "farZ", scope: !114, file: !113, line: 89, baseType: !43, size: 32, offset: 4768)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk258", scope: !114, file: !113, line: 90, baseType: !43, size: 32, offset: 4800)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unk25C", scope: !114, file: !113, line: 91, baseType: !43, size: 32, offset: 4832)
!142 = !DILocalVariable(name: "k", scope: !2, file: !3, line: 681, type: !43)
!143 = !DILocalVariable(name: "best", scope: !2, file: !3, line: 682, type: !43)
!144 = !DILocalVariable(name: "d", scope: !2, file: !3, line: 683, type: !43)
!145 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 684, type: !15)
!146 = !DILocalVariable(name: "vol", scope: !147, file: !3, line: 691, type: !15)
!147 = distinct !DILexicalBlock(scope: !148, file: !3, line: 690, column: 26)
!148 = distinct !DILexicalBlock(scope: !2, file: !3, line: 690, column: 9)
!149 = !DILocalVariable(name: "pan", scope: !147, file: !3, line: 692, type: !15)
!150 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !87)
!151 = !{i32 7, !"Dwarf Version", i32 4}
!152 = !{i32 2, !"Debug Info Version", i32 3}
!153 = !{i32 1, !"wchar_size", i32 2}
!154 = !{i32 8, !"PIC Level", i32 2}
!155 = !{i32 7, !"uwtable", i32 2}
!156 = !{i32 1, !"MaxTLSAlign", i32 65536}
!157 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!158 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!159 = distinct !DISubprogram(name: "BtlStage_HasFeature", scope: !3, file: !3, line: 67, type: !160, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !162, keyInstructions: true)
!160 = !DISubroutineType(types: !161)
!161 = !{!15, !57}
!162 = !{!163, !164}
!163 = !DILocalVariable(name: "kind", arg: 1, scope: !159, file: !3, line: 67, type: !57)
!164 = !DILocalVariable(name: "d", scope: !159, file: !3, line: 68, type: !165)
!165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !166, size: 32)
!166 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgData", file: !100, line: 53, baseType: !167)
!167 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgData", file: !100, line: 23, size: 1344, elements: !168)
!168 = !{!169, !173, !174, !183, !187, !188, !189, !191, !192, !193, !195, !196, !197, !198, !199, !200, !210, !211, !212, !214, !215, !216, !220, !221, !222, !223, !224, !225, !226}
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !167, file: !100, line: 24, baseType: !170, size: 128)
!170 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 128, elements: !171)
!171 = !{!172}
!172 = !DISubrange(count: 16)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "infoCount", scope: !167, file: !100, line: 25, baseType: !15, size: 32, offset: 128)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "info", scope: !167, file: !100, line: 26, baseType: !175, size: 32, offset: 160)
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 32)
!176 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgInfo", file: !100, line: 14, baseType: !177)
!177 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgInfo", file: !100, line: 9, size: 128, elements: !178)
!178 = !{!179, !180, !181, !182}
!179 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !177, file: !100, line: 10, baseType: !15, size: 32)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !177, file: !100, line: 11, baseType: !15, size: 32, offset: 32)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "waterY", scope: !177, file: !100, line: 12, baseType: !43, size: 32, offset: 64)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "changeKind", scope: !177, file: !100, line: 13, baseType: !15, size: 32, offset: 96)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !167, file: !100, line: 27, baseType: !184, size: 96, offset: 192)
!184 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 96, elements: !185)
!185 = !{!186}
!186 = !DISubrange(count: 12)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "lightDir", scope: !167, file: !100, line: 28, baseType: !45, size: 32, offset: 288)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !167, file: !100, line: 29, baseType: !15, size: 32, offset: 320)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "place", scope: !167, file: !100, line: 30, baseType: !190, size: 32, offset: 352)
!190 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !167, file: !100, line: 31, baseType: !170, size: 128, offset: 384)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "n40", scope: !167, file: !100, line: 32, baseType: !15, size: 32, offset: 512)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "sec44", scope: !167, file: !100, line: 33, baseType: !194, size: 32, offset: 544)
!194 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "n48", scope: !167, file: !100, line: 34, baseType: !15, size: 32, offset: 576)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "sec4C", scope: !167, file: !100, line: 35, baseType: !194, size: 32, offset: 608)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "n50", scope: !167, file: !100, line: 36, baseType: !15, size: 32, offset: 640)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "sec54", scope: !167, file: !100, line: 37, baseType: !194, size: 32, offset: 672)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "n58", scope: !167, file: !100, line: 38, baseType: !15, size: 32, offset: 704)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "sec5C", scope: !167, file: !100, line: 39, baseType: !201, size: 32, offset: 736)
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 32)
!202 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgSec58", file: !100, line: 20, baseType: !203)
!203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgSec58", file: !100, line: 17, size: 184, elements: !204)
!204 = !{!205, !209}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !203, file: !100, line: 18, baseType: !206, size: 176)
!206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 176, elements: !207)
!207 = !{!208}
!208 = !DISubrange(count: 22)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !203, file: !100, line: 19, baseType: !36, size: 8, offset: 176)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "n60", scope: !167, file: !100, line: 40, baseType: !15, size: 32, offset: 768)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "sec64", scope: !167, file: !100, line: 41, baseType: !194, size: 32, offset: 800)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "unk68", scope: !167, file: !100, line: 42, baseType: !213, size: 64, offset: 832)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 64, elements: !92)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "n70", scope: !167, file: !100, line: 43, baseType: !15, size: 32, offset: 896)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !167, file: !100, line: 44, baseType: !194, size: 32, offset: 928)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !167, file: !100, line: 45, baseType: !217, size: 160, offset: 960)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 160, elements: !218)
!218 = !{!219}
!219 = !DISubrange(count: 20)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "ambient", scope: !167, file: !100, line: 46, baseType: !55, size: 32, offset: 1120)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "n90", scope: !167, file: !100, line: 47, baseType: !15, size: 32, offset: 1152)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "sec94", scope: !167, file: !100, line: 48, baseType: !194, size: 32, offset: 1184)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "n98", scope: !167, file: !100, line: 49, baseType: !15, size: 32, offset: 1216)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "sec9C", scope: !167, file: !100, line: 50, baseType: !194, size: 32, offset: 1248)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "nA0", scope: !167, file: !100, line: 51, baseType: !15, size: 32, offset: 1280)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "secA4", scope: !167, file: !100, line: 52, baseType: !194, size: 32, offset: 1312)
!227 = !DILocation(line: 0, scope: !159)
!228 = !DILocation(line: 70, column: 9, scope: !229)
!229 = distinct !DILexicalBlock(scope: !159, file: !3, line: 70, column: 9)
!230 = !DILocation(line: 70, column: 19, scope: !229, atomGroup: 1, atomRank: 2)
!231 = !DILocation(line: 70, column: 24, scope: !229, atomGroup: 1, atomRank: 1)
!232 = !DILocation(line: 70, column: 43, scope: !229)
!233 = !DILocation(line: 70, column: 43, scope: !229, atomGroup: 2, atomRank: 2)
!234 = !DILocation(line: 70, column: 49, scope: !229, atomGroup: 3, atomRank: 2)
!235 = !DILocation(line: 70, column: 24, scope: !229, atomGroup: 3, atomRank: 1)
!236 = !DILocation(line: 73, column: 5, scope: !159, atomGroup: 5, atomRank: 1)
!237 = !DILocation(line: 75, column: 16, scope: !238)
!238 = distinct !DILexicalBlock(scope: !239, file: !3, line: 75, column: 13)
!239 = distinct !DILexicalBlock(scope: !159, file: !3, line: 73, column: 19)
!240 = !DILocation(line: 75, column: 20, scope: !238, atomGroup: 6, atomRank: 2)
!241 = !DILocation(line: 75, column: 20, scope: !238, atomGroup: 6, atomRank: 1)
!242 = !DILocation(line: 76, column: 20, scope: !243)
!243 = distinct !DILexicalBlock(scope: !244, file: !3, line: 76, column: 17)
!244 = distinct !DILexicalBlock(scope: !238, file: !3, line: 75, column: 26)
!245 = !DILocation(line: 76, column: 17, scope: !243)
!246 = !DILocation(line: 76, column: 29, scope: !243)
!247 = !DILocation(line: 76, column: 29, scope: !243, atomGroup: 7, atomRank: 2)
!248 = !DILocation(line: 76, column: 29, scope: !243, atomGroup: 7, atomRank: 1)
!249 = !DILocation(line: 82, column: 16, scope: !250)
!250 = distinct !DILexicalBlock(scope: !239, file: !3, line: 82, column: 13)
!251 = !DILocation(line: 82, column: 20, scope: !250, atomGroup: 10, atomRank: 2)
!252 = !DILocation(line: 82, column: 20, scope: !250, atomGroup: 10, atomRank: 1)
!253 = !DILocation(line: 83, column: 20, scope: !254)
!254 = distinct !DILexicalBlock(scope: !255, file: !3, line: 83, column: 17)
!255 = distinct !DILexicalBlock(scope: !250, file: !3, line: 82, column: 25)
!256 = !DILocation(line: 83, column: 17, scope: !254)
!257 = !DILocation(line: 83, column: 29, scope: !254)
!258 = !DILocation(line: 83, column: 29, scope: !254, atomGroup: 11, atomRank: 2)
!259 = !DILocation(line: 83, column: 29, scope: !254, atomGroup: 11, atomRank: 1)
!260 = !DILocation(line: 89, column: 16, scope: !261)
!261 = distinct !DILexicalBlock(scope: !239, file: !3, line: 89, column: 13)
!262 = !DILocation(line: 89, column: 20, scope: !261, atomGroup: 14, atomRank: 2)
!263 = !DILocation(line: 89, column: 20, scope: !261, atomGroup: 14, atomRank: 1)
!264 = !DILocation(line: 90, column: 20, scope: !265)
!265 = distinct !DILexicalBlock(scope: !266, file: !3, line: 90, column: 17)
!266 = distinct !DILexicalBlock(scope: !261, file: !3, line: 89, column: 26)
!267 = !DILocation(line: 90, column: 17, scope: !265)
!268 = !DILocation(line: 90, column: 29, scope: !265)
!269 = !DILocation(line: 90, column: 29, scope: !265, atomGroup: 15, atomRank: 2)
!270 = !DILocation(line: 90, column: 29, scope: !265, atomGroup: 15, atomRank: 1)
!271 = !DILocation(line: 96, column: 16, scope: !272)
!272 = distinct !DILexicalBlock(scope: !239, file: !3, line: 96, column: 13)
!273 = !DILocation(line: 96, column: 20, scope: !272, atomGroup: 18, atomRank: 2)
!274 = !DILocation(line: 96, column: 20, scope: !272, atomGroup: 18, atomRank: 1)
!275 = !DILocation(line: 97, column: 20, scope: !276)
!276 = distinct !DILexicalBlock(scope: !277, file: !3, line: 97, column: 17)
!277 = distinct !DILexicalBlock(scope: !272, file: !3, line: 96, column: 26)
!278 = !DILocation(line: 97, column: 17, scope: !276)
!279 = !DILocation(line: 97, column: 29, scope: !276)
!280 = !DILocation(line: 97, column: 29, scope: !276, atomGroup: 19, atomRank: 2)
!281 = !DILocation(line: 97, column: 29, scope: !276, atomGroup: 19, atomRank: 1)
!282 = !DILocation(line: 103, column: 16, scope: !283)
!283 = distinct !DILexicalBlock(scope: !239, file: !3, line: 103, column: 13)
!284 = !DILocation(line: 103, column: 20, scope: !283, atomGroup: 22, atomRank: 2)
!285 = !DILocation(line: 103, column: 20, scope: !283, atomGroup: 22, atomRank: 1)
!286 = !DILocation(line: 104, column: 20, scope: !287)
!287 = distinct !DILexicalBlock(scope: !288, file: !3, line: 104, column: 17)
!288 = distinct !DILexicalBlock(scope: !283, file: !3, line: 103, column: 26)
!289 = !DILocation(line: 104, column: 17, scope: !287)
!290 = !DILocation(line: 104, column: 29, scope: !287)
!291 = !DILocation(line: 104, column: 29, scope: !287, atomGroup: 23, atomRank: 2)
!292 = !DILocation(line: 104, column: 29, scope: !287, atomGroup: 23, atomRank: 1)
!293 = !DILocation(line: 110, column: 16, scope: !294)
!294 = distinct !DILexicalBlock(scope: !239, file: !3, line: 110, column: 13)
!295 = !DILocation(line: 110, column: 20, scope: !294, atomGroup: 26, atomRank: 2)
!296 = !DILocation(line: 110, column: 20, scope: !294, atomGroup: 26, atomRank: 1)
!297 = !DILocation(line: 111, column: 20, scope: !298)
!298 = distinct !DILexicalBlock(scope: !299, file: !3, line: 111, column: 17)
!299 = distinct !DILexicalBlock(scope: !294, file: !3, line: 110, column: 26)
!300 = !DILocation(line: 111, column: 17, scope: !298)
!301 = !DILocation(line: 111, column: 29, scope: !298)
!302 = !DILocation(line: 111, column: 29, scope: !298, atomGroup: 27, atomRank: 2)
!303 = !DILocation(line: 111, column: 29, scope: !298, atomGroup: 27, atomRank: 1)
!304 = !DILocation(line: 117, column: 16, scope: !305)
!305 = distinct !DILexicalBlock(scope: !239, file: !3, line: 117, column: 13)
!306 = !DILocation(line: 117, column: 20, scope: !305, atomGroup: 30, atomRank: 2)
!307 = !DILocation(line: 117, column: 20, scope: !305, atomGroup: 30, atomRank: 1)
!308 = !DILocation(line: 118, column: 20, scope: !309)
!309 = distinct !DILexicalBlock(scope: !310, file: !3, line: 118, column: 17)
!310 = distinct !DILexicalBlock(scope: !305, file: !3, line: 117, column: 26)
!311 = !DILocation(line: 118, column: 17, scope: !309)
!312 = !DILocation(line: 118, column: 29, scope: !309)
!313 = !DILocation(line: 118, column: 29, scope: !309, atomGroup: 31, atomRank: 2)
!314 = !DILocation(line: 118, column: 29, scope: !309, atomGroup: 31, atomRank: 1)
!315 = !DILocation(line: 124, column: 16, scope: !316)
!316 = distinct !DILexicalBlock(scope: !239, file: !3, line: 124, column: 13)
!317 = !DILocation(line: 124, column: 20, scope: !316, atomGroup: 34, atomRank: 2)
!318 = !DILocation(line: 124, column: 20, scope: !316, atomGroup: 34, atomRank: 1)
!319 = !DILocation(line: 125, column: 20, scope: !320)
!320 = distinct !DILexicalBlock(scope: !321, file: !3, line: 125, column: 17)
!321 = distinct !DILexicalBlock(scope: !316, file: !3, line: 124, column: 26)
!322 = !DILocation(line: 125, column: 27, scope: !320)
!323 = !DILocation(line: 125, column: 33, scope: !320, atomGroup: 35, atomRank: 2)
!324 = !DILocation(line: 125, column: 33, scope: !320, atomGroup: 35, atomRank: 1)
!325 = !DILocation(line: 131, column: 16, scope: !326)
!326 = distinct !DILexicalBlock(scope: !239, file: !3, line: 131, column: 13)
!327 = !DILocation(line: 131, column: 20, scope: !326, atomGroup: 38, atomRank: 2)
!328 = !DILocation(line: 131, column: 20, scope: !326, atomGroup: 38, atomRank: 1)
!329 = !DILocation(line: 132, column: 20, scope: !330)
!330 = distinct !DILexicalBlock(scope: !331, file: !3, line: 132, column: 17)
!331 = distinct !DILexicalBlock(scope: !326, file: !3, line: 131, column: 26)
!332 = !DILocation(line: 132, column: 17, scope: !330)
!333 = !DILocation(line: 132, column: 29, scope: !330)
!334 = !DILocation(line: 132, column: 29, scope: !330, atomGroup: 39, atomRank: 2)
!335 = !DILocation(line: 132, column: 29, scope: !330, atomGroup: 39, atomRank: 1)
!336 = !DILocation(line: 138, column: 16, scope: !337)
!337 = distinct !DILexicalBlock(scope: !239, file: !3, line: 138, column: 13)
!338 = !DILocation(line: 138, column: 20, scope: !337, atomGroup: 42, atomRank: 2)
!339 = !DILocation(line: 138, column: 20, scope: !337, atomGroup: 42, atomRank: 1)
!340 = !DILocation(line: 139, column: 20, scope: !341)
!341 = distinct !DILexicalBlock(scope: !342, file: !3, line: 139, column: 17)
!342 = distinct !DILexicalBlock(scope: !337, file: !3, line: 138, column: 26)
!343 = !DILocation(line: 139, column: 17, scope: !341)
!344 = !DILocation(line: 139, column: 29, scope: !341)
!345 = !DILocation(line: 139, column: 29, scope: !341, atomGroup: 43, atomRank: 2)
!346 = !DILocation(line: 139, column: 29, scope: !341, atomGroup: 43, atomRank: 1)
!347 = !DILocation(line: 145, column: 16, scope: !348)
!348 = distinct !DILexicalBlock(scope: !239, file: !3, line: 145, column: 13)
!349 = !DILocation(line: 145, column: 20, scope: !348, atomGroup: 46, atomRank: 2)
!350 = !DILocation(line: 145, column: 20, scope: !348, atomGroup: 46, atomRank: 1)
!351 = !DILocation(line: 146, column: 20, scope: !352)
!352 = distinct !DILexicalBlock(scope: !353, file: !3, line: 146, column: 17)
!353 = distinct !DILexicalBlock(scope: !348, file: !3, line: 145, column: 26)
!354 = !DILocation(line: 146, column: 17, scope: !352)
!355 = !DILocation(line: 146, column: 29, scope: !352)
!356 = !DILocation(line: 146, column: 29, scope: !352, atomGroup: 47, atomRank: 2)
!357 = !DILocation(line: 146, column: 29, scope: !352, atomGroup: 47, atomRank: 1)
!358 = !DILocation(line: 152, column: 16, scope: !359)
!359 = distinct !DILexicalBlock(scope: !239, file: !3, line: 152, column: 13)
!360 = !DILocation(line: 152, column: 20, scope: !359, atomGroup: 50, atomRank: 2)
!361 = !DILocation(line: 152, column: 20, scope: !359, atomGroup: 50, atomRank: 1)
!362 = !DILocation(line: 153, column: 20, scope: !363)
!363 = distinct !DILexicalBlock(scope: !364, file: !3, line: 153, column: 17)
!364 = distinct !DILexicalBlock(scope: !359, file: !3, line: 152, column: 26)
!365 = !DILocation(line: 153, column: 17, scope: !363)
!366 = !DILocation(line: 153, column: 29, scope: !363)
!367 = !DILocation(line: 153, column: 29, scope: !363, atomGroup: 51, atomRank: 2)
!368 = !DILocation(line: 153, column: 29, scope: !363, atomGroup: 51, atomRank: 1)
!369 = !DILocalVariable(name: "ret", scope: !370, file: !3, line: 325, type: !15)
!370 = distinct !DISubprogram(name: "BtlStage_HasFlag8", scope: !3, file: !3, line: 323, type: !371, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !373, keyInstructions: true)
!371 = !DISubroutineType(types: !372)
!372 = !{!15}
!373 = !{!374, !369, !375}
!374 = !DILocalVariable(name: "d", scope: !370, file: !3, line: 324, type: !165)
!375 = !DILocalVariable(name: "bits", scope: !376, file: !3, line: 330, type: !15)
!376 = distinct !DILexicalBlock(scope: !377, file: !3, line: 329, column: 21)
!377 = distinct !DILexicalBlock(scope: !378, file: !3, line: 329, column: 13)
!378 = distinct !DILexicalBlock(scope: !379, file: !3, line: 327, column: 25)
!379 = distinct !DILexicalBlock(scope: !370, file: !3, line: 327, column: 9)
!380 = !DILocation(line: 0, scope: !370, inlinedAt: !381)
!381 = distinct !DILocation(line: 159, column: 16, scope: !239)
!382 = !DILocation(line: 330, column: 27, scope: !376, inlinedAt: !381)
!383 = !DILocation(line: 330, column: 24, scope: !376, inlinedAt: !381)
!384 = !DILocation(line: 0, scope: !376, inlinedAt: !381)
!385 = !DILocation(line: 331, column: 24, scope: !376, inlinedAt: !381, atomGroup: 6, atomRank: 2)
!386 = !DILocation(line: 159, column: 9, scope: !239, atomGroup: 54, atomRank: 1)
!387 = !DILocation(line: 161, column: 5, scope: !159, atomGroup: 55, atomRank: 1)
!388 = !DILocation(line: 162, column: 1, scope: !159, atomGroup: 56, atomRank: 1)
!389 = !DILocation(line: 0, scope: !370)
!390 = !DILocation(line: 327, column: 9, scope: !379)
!391 = !DILocation(line: 327, column: 19, scope: !379, atomGroup: 2, atomRank: 2)
!392 = !DILocation(line: 327, column: 19, scope: !379, atomGroup: 2, atomRank: 1)
!393 = !DILocation(line: 328, column: 24, scope: !378)
!394 = !DILocation(line: 328, column: 24, scope: !378, atomGroup: 3, atomRank: 2)
!395 = !DILocation(line: 329, column: 15, scope: !377, atomGroup: 4, atomRank: 2)
!396 = !DILocation(line: 329, column: 15, scope: !377, atomGroup: 4, atomRank: 1)
!397 = !DILocation(line: 330, column: 27, scope: !376)
!398 = !DILocation(line: 330, column: 24, scope: !376)
!399 = !DILocation(line: 0, scope: !376)
!400 = !DILocation(line: 331, column: 24, scope: !376, atomGroup: 6, atomRank: 2)
!401 = !DILocation(line: 332, column: 9, scope: !376)
!402 = !DILocation(line: 334, column: 5, scope: !370, atomGroup: 8, atomRank: 1)
!403 = distinct !DISubprogram(name: "BtlStage_GetFileMember", scope: !3, file: !3, line: 165, type: !404, scopeLine: 165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !407, keyInstructions: true)
!404 = !DISubroutineType(types: !405)
!405 = !{!406, !15}
!406 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!407 = !{!408, !409, !410}
!408 = !DILocalVariable(name: "index", arg: 1, scope: !403, file: !3, line: 165, type: !15)
!409 = !DILocalVariable(name: "file", scope: !403, file: !3, line: 166, type: !56)
!410 = !DILocalVariable(name: "ret", scope: !403, file: !3, line: 167, type: !56)
!411 = !DILocation(line: 0, scope: !403)
!412 = !DILocation(line: 166, column: 63, scope: !403)
!413 = !DILocation(line: 166, column: 83, scope: !403)
!414 = !DILocation(line: 166, column: 83, scope: !403, atomGroup: 1, atomRank: 2)
!415 = !DILocation(line: 169, column: 9, scope: !416)
!416 = distinct !DILexicalBlock(scope: !403, file: !3, line: 169, column: 9)
!417 = !DILocation(line: 169, column: 30, scope: !416)
!418 = !DILocation(line: 169, column: 27, scope: !416, atomGroup: 3, atomRank: 2)
!419 = !DILocation(line: 169, column: 27, scope: !416, atomGroup: 3, atomRank: 1)
!420 = !DILocation(line: 172, column: 12, scope: !403, atomGroup: 6, atomRank: 2)
!421 = !DILocation(line: 172, column: 5, scope: !403, atomGroup: 6, atomRank: 1)
!422 = distinct !DISubprogram(name: "BtlStage_GetFxResA", scope: !3, file: !3, line: 176, type: !423, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !425, keyInstructions: true)
!423 = !DISubroutineType(types: !424)
!424 = !{!406}
!425 = !{!426, !427, !428}
!426 = !DILocalVariable(name: "d", scope: !422, file: !3, line: 177, type: !165)
!427 = !DILocalVariable(name: "ret", scope: !422, file: !3, line: 178, type: !19)
!428 = !DILabel(scope: !422, name: "fail", file: !3, line: 193, column: 1)
!429 = !DILocation(line: 0, scope: !422)
!430 = !DILocation(line: 180, column: 9, scope: !431)
!431 = distinct !DILexicalBlock(scope: !422, file: !3, line: 180, column: 9)
!432 = !DILocation(line: 180, column: 19, scope: !431, atomGroup: 2, atomRank: 2)
!433 = !DILocation(line: 180, column: 19, scope: !431, atomGroup: 2, atomRank: 1)
!434 = !DILocation(line: 181, column: 24, scope: !435)
!435 = distinct !DILexicalBlock(scope: !431, file: !3, line: 180, column: 25)
!436 = !DILocation(line: 181, column: 24, scope: !435, atomGroup: 3, atomRank: 2)
!437 = !DILocation(line: 182, column: 15, scope: !438, atomGroup: 4, atomRank: 2)
!438 = distinct !DILexicalBlock(scope: !435, file: !3, line: 182, column: 13)
!439 = !DILocation(line: 182, column: 15, scope: !438, atomGroup: 4, atomRank: 1)
!440 = !DILocation(line: 183, column: 22, scope: !441)
!441 = distinct !DILexicalBlock(scope: !442, file: !3, line: 183, column: 17)
!442 = distinct !DILexicalBlock(scope: !438, file: !3, line: 182, column: 21)
!443 = !DILocation(line: 183, column: 19, scope: !441)
!444 = !DILocation(line: 183, column: 31, scope: !441)
!445 = !DILocation(line: 183, column: 31, scope: !441, atomGroup: 5, atomRank: 2)
!446 = !DILocation(line: 183, column: 17, scope: !441, atomGroup: 5, atomRank: 1)
!447 = !DILocation(line: 189, column: 35, scope: !442)
!448 = !DILocation(line: 189, column: 35, scope: !442, atomGroup: 9, atomRank: 2)
!449 = !DILocation(line: 190, column: 9, scope: !442)
!450 = !DILocation(line: 192, column: 12, scope: !422, atomGroup: 10, atomRank: 2)
!451 = !DILocation(line: 192, column: 5, scope: !422, atomGroup: 10, atomRank: 1)
!452 = !DILocation(line: 195, column: 1, scope: !422, atomGroup: 12, atomRank: 1)
!453 = distinct !DISubprogram(name: "BtlStage_GetFxResB", scope: !3, file: !3, line: 198, type: !423, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !454, keyInstructions: true)
!454 = !{!455, !456, !457}
!455 = !DILocalVariable(name: "d", scope: !453, file: !3, line: 199, type: !165)
!456 = !DILocalVariable(name: "ret", scope: !453, file: !3, line: 200, type: !19)
!457 = !DILabel(scope: !453, name: "fail", file: !3, line: 215, column: 1)
!458 = !DILocation(line: 0, scope: !453)
!459 = !DILocation(line: 202, column: 9, scope: !460)
!460 = distinct !DILexicalBlock(scope: !453, file: !3, line: 202, column: 9)
!461 = !DILocation(line: 202, column: 19, scope: !460, atomGroup: 2, atomRank: 2)
!462 = !DILocation(line: 202, column: 19, scope: !460, atomGroup: 2, atomRank: 1)
!463 = !DILocation(line: 203, column: 24, scope: !464)
!464 = distinct !DILexicalBlock(scope: !460, file: !3, line: 202, column: 25)
!465 = !DILocation(line: 203, column: 24, scope: !464, atomGroup: 3, atomRank: 2)
!466 = !DILocation(line: 204, column: 15, scope: !467, atomGroup: 4, atomRank: 2)
!467 = distinct !DILexicalBlock(scope: !464, file: !3, line: 204, column: 13)
!468 = !DILocation(line: 204, column: 15, scope: !467, atomGroup: 4, atomRank: 1)
!469 = !DILocation(line: 205, column: 22, scope: !470)
!470 = distinct !DILexicalBlock(scope: !471, file: !3, line: 205, column: 17)
!471 = distinct !DILexicalBlock(scope: !467, file: !3, line: 204, column: 21)
!472 = !DILocation(line: 205, column: 19, scope: !470)
!473 = !DILocation(line: 205, column: 31, scope: !470)
!474 = !DILocation(line: 205, column: 31, scope: !470, atomGroup: 5, atomRank: 2)
!475 = !DILocation(line: 205, column: 17, scope: !470, atomGroup: 5, atomRank: 1)
!476 = !DILocation(line: 211, column: 35, scope: !471)
!477 = !DILocation(line: 211, column: 35, scope: !471, atomGroup: 9, atomRank: 2)
!478 = !DILocation(line: 212, column: 9, scope: !471)
!479 = !DILocation(line: 214, column: 12, scope: !453, atomGroup: 10, atomRank: 2)
!480 = !DILocation(line: 214, column: 5, scope: !453, atomGroup: 10, atomRank: 1)
!481 = !DILocation(line: 217, column: 1, scope: !453, atomGroup: 12, atomRank: 1)
!482 = distinct !DISubprogram(name: "BtlStage_GetFxResC", scope: !3, file: !3, line: 220, type: !423, scopeLine: 220, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !483, keyInstructions: true)
!483 = !{!484, !485, !486}
!484 = !DILocalVariable(name: "d", scope: !482, file: !3, line: 221, type: !165)
!485 = !DILocalVariable(name: "ret", scope: !482, file: !3, line: 222, type: !19)
!486 = !DILabel(scope: !482, name: "fail", file: !3, line: 237, column: 1)
!487 = !DILocation(line: 0, scope: !482)
!488 = !DILocation(line: 224, column: 9, scope: !489)
!489 = distinct !DILexicalBlock(scope: !482, file: !3, line: 224, column: 9)
!490 = !DILocation(line: 224, column: 19, scope: !489, atomGroup: 2, atomRank: 2)
!491 = !DILocation(line: 224, column: 19, scope: !489, atomGroup: 2, atomRank: 1)
!492 = !DILocation(line: 225, column: 24, scope: !493)
!493 = distinct !DILexicalBlock(scope: !489, file: !3, line: 224, column: 25)
!494 = !DILocation(line: 225, column: 24, scope: !493, atomGroup: 3, atomRank: 2)
!495 = !DILocation(line: 226, column: 15, scope: !496, atomGroup: 4, atomRank: 2)
!496 = distinct !DILexicalBlock(scope: !493, file: !3, line: 226, column: 13)
!497 = !DILocation(line: 226, column: 15, scope: !496, atomGroup: 4, atomRank: 1)
!498 = !DILocation(line: 227, column: 22, scope: !499)
!499 = distinct !DILexicalBlock(scope: !500, file: !3, line: 227, column: 17)
!500 = distinct !DILexicalBlock(scope: !496, file: !3, line: 226, column: 21)
!501 = !DILocation(line: 227, column: 19, scope: !499)
!502 = !DILocation(line: 227, column: 31, scope: !499)
!503 = !DILocation(line: 227, column: 31, scope: !499, atomGroup: 5, atomRank: 2)
!504 = !DILocation(line: 227, column: 17, scope: !499, atomGroup: 5, atomRank: 1)
!505 = !DILocation(line: 233, column: 35, scope: !500)
!506 = !DILocation(line: 233, column: 35, scope: !500, atomGroup: 9, atomRank: 2)
!507 = !DILocation(line: 234, column: 9, scope: !500)
!508 = !DILocation(line: 236, column: 12, scope: !482, atomGroup: 10, atomRank: 2)
!509 = !DILocation(line: 236, column: 5, scope: !482, atomGroup: 10, atomRank: 1)
!510 = !DILocation(line: 239, column: 1, scope: !482, atomGroup: 12, atomRank: 1)
!511 = distinct !DISubprogram(name: "BtlStage_GetFxResA2", scope: !3, file: !3, line: 242, type: !423, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !512, keyInstructions: true)
!512 = !{!513, !514, !527, !528}
!513 = !DILocalVariable(name: "d", scope: !511, file: !3, line: 243, type: !165)
!514 = !DILocalVariable(name: "res", scope: !511, file: !3, line: 244, type: !515)
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !516, size: 32)
!516 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgFxRes", file: !100, line: 90, baseType: !517)
!517 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgFxRes", file: !100, line: 81, size: 256, elements: !518)
!518 = !{!519, !520, !521, !522, !523, !524, !525, !526}
!519 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !517, file: !100, line: 82, baseType: !15, size: 32)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !517, file: !100, line: 83, baseType: !15, size: 32, offset: 32)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !517, file: !100, line: 84, baseType: !19, size: 32, offset: 64)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "a2", scope: !517, file: !100, line: 85, baseType: !19, size: 32, offset: 96)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !517, file: !100, line: 86, baseType: !19, size: 32, offset: 128)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "b2", scope: !517, file: !100, line: 87, baseType: !19, size: 32, offset: 160)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "c", scope: !517, file: !100, line: 88, baseType: !19, size: 32, offset: 192)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "c2", scope: !517, file: !100, line: 89, baseType: !19, size: 32, offset: 224)
!527 = !DILocalVariable(name: "ret", scope: !511, file: !3, line: 245, type: !19)
!528 = !DILabel(scope: !511, name: "fail", file: !3, line: 264, column: 1)
!529 = !DILocation(line: 0, scope: !511)
!530 = !DILocation(line: 247, column: 9, scope: !531)
!531 = distinct !DILexicalBlock(scope: !511, file: !3, line: 247, column: 9)
!532 = !DILocation(line: 247, column: 19, scope: !531, atomGroup: 2, atomRank: 2)
!533 = !DILocation(line: 247, column: 19, scope: !531, atomGroup: 2, atomRank: 1)
!534 = !DILocation(line: 248, column: 24, scope: !535)
!535 = distinct !DILexicalBlock(scope: !531, file: !3, line: 247, column: 25)
!536 = !DILocation(line: 248, column: 24, scope: !535, atomGroup: 3, atomRank: 2)
!537 = !DILocation(line: 249, column: 15, scope: !538, atomGroup: 4, atomRank: 2)
!538 = distinct !DILexicalBlock(scope: !535, file: !3, line: 249, column: 13)
!539 = !DILocation(line: 249, column: 15, scope: !538, atomGroup: 4, atomRank: 1)
!540 = !DILocation(line: 250, column: 22, scope: !541)
!541 = distinct !DILexicalBlock(scope: !542, file: !3, line: 250, column: 17)
!542 = distinct !DILexicalBlock(scope: !538, file: !3, line: 249, column: 21)
!543 = !DILocation(line: 250, column: 19, scope: !541)
!544 = !DILocation(line: 250, column: 31, scope: !541)
!545 = !DILocation(line: 250, column: 31, scope: !541, atomGroup: 5, atomRank: 2)
!546 = !DILocation(line: 250, column: 17, scope: !541, atomGroup: 5, atomRank: 1)
!547 = !DILocation(line: 253, column: 19, scope: !542, atomGroup: 7, atomRank: 2)
!548 = !DILocation(line: 254, column: 21, scope: !549, atomGroup: 8, atomRank: 2)
!549 = distinct !DILexicalBlock(scope: !542, file: !3, line: 254, column: 17)
!550 = !DILocation(line: 254, column: 21, scope: !549, atomGroup: 8, atomRank: 1)
!551 = !DILocation(line: 257, column: 22, scope: !552)
!552 = distinct !DILexicalBlock(scope: !542, file: !3, line: 257, column: 17)
!553 = !DILocation(line: 257, column: 24, scope: !552, atomGroup: 10, atomRank: 2)
!554 = !DILocation(line: 257, column: 24, scope: !552, atomGroup: 10, atomRank: 1)
!555 = !DILocation(line: 260, column: 24, scope: !542)
!556 = !DILocation(line: 260, column: 24, scope: !542, atomGroup: 12, atomRank: 2)
!557 = !DILocation(line: 261, column: 9, scope: !542)
!558 = !DILocation(line: 263, column: 12, scope: !511, atomGroup: 13, atomRank: 2)
!559 = !DILocation(line: 263, column: 5, scope: !511, atomGroup: 13, atomRank: 1)
!560 = !DILocation(line: 266, column: 1, scope: !511, atomGroup: 15, atomRank: 1)
!561 = distinct !DISubprogram(name: "BtlStage_GetFxResB2", scope: !3, file: !3, line: 269, type: !423, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !562, keyInstructions: true)
!562 = !{!563, !564, !565, !566}
!563 = !DILocalVariable(name: "d", scope: !561, file: !3, line: 270, type: !165)
!564 = !DILocalVariable(name: "res", scope: !561, file: !3, line: 271, type: !515)
!565 = !DILocalVariable(name: "ret", scope: !561, file: !3, line: 272, type: !19)
!566 = !DILabel(scope: !561, name: "fail", file: !3, line: 291, column: 1)
!567 = !DILocation(line: 0, scope: !561)
!568 = !DILocation(line: 274, column: 9, scope: !569)
!569 = distinct !DILexicalBlock(scope: !561, file: !3, line: 274, column: 9)
!570 = !DILocation(line: 274, column: 19, scope: !569, atomGroup: 2, atomRank: 2)
!571 = !DILocation(line: 274, column: 19, scope: !569, atomGroup: 2, atomRank: 1)
!572 = !DILocation(line: 275, column: 24, scope: !573)
!573 = distinct !DILexicalBlock(scope: !569, file: !3, line: 274, column: 25)
!574 = !DILocation(line: 275, column: 24, scope: !573, atomGroup: 3, atomRank: 2)
!575 = !DILocation(line: 276, column: 15, scope: !576, atomGroup: 4, atomRank: 2)
!576 = distinct !DILexicalBlock(scope: !573, file: !3, line: 276, column: 13)
!577 = !DILocation(line: 276, column: 15, scope: !576, atomGroup: 4, atomRank: 1)
!578 = !DILocation(line: 277, column: 22, scope: !579)
!579 = distinct !DILexicalBlock(scope: !580, file: !3, line: 277, column: 17)
!580 = distinct !DILexicalBlock(scope: !576, file: !3, line: 276, column: 21)
!581 = !DILocation(line: 277, column: 19, scope: !579)
!582 = !DILocation(line: 277, column: 31, scope: !579)
!583 = !DILocation(line: 277, column: 31, scope: !579, atomGroup: 5, atomRank: 2)
!584 = !DILocation(line: 277, column: 17, scope: !579, atomGroup: 5, atomRank: 1)
!585 = !DILocation(line: 280, column: 19, scope: !580, atomGroup: 7, atomRank: 2)
!586 = !DILocation(line: 281, column: 21, scope: !587, atomGroup: 8, atomRank: 2)
!587 = distinct !DILexicalBlock(scope: !580, file: !3, line: 281, column: 17)
!588 = !DILocation(line: 281, column: 21, scope: !587, atomGroup: 8, atomRank: 1)
!589 = !DILocation(line: 284, column: 22, scope: !590)
!590 = distinct !DILexicalBlock(scope: !580, file: !3, line: 284, column: 17)
!591 = !DILocation(line: 284, column: 24, scope: !590, atomGroup: 10, atomRank: 2)
!592 = !DILocation(line: 284, column: 24, scope: !590, atomGroup: 10, atomRank: 1)
!593 = !DILocation(line: 287, column: 24, scope: !580)
!594 = !DILocation(line: 287, column: 24, scope: !580, atomGroup: 12, atomRank: 2)
!595 = !DILocation(line: 288, column: 9, scope: !580)
!596 = !DILocation(line: 290, column: 12, scope: !561, atomGroup: 13, atomRank: 2)
!597 = !DILocation(line: 290, column: 5, scope: !561, atomGroup: 13, atomRank: 1)
!598 = !DILocation(line: 293, column: 1, scope: !561, atomGroup: 15, atomRank: 1)
!599 = distinct !DISubprogram(name: "BtlStage_GetFxResC2", scope: !3, file: !3, line: 296, type: !423, scopeLine: 296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !600, keyInstructions: true)
!600 = !{!601, !602, !603, !604}
!601 = !DILocalVariable(name: "d", scope: !599, file: !3, line: 297, type: !165)
!602 = !DILocalVariable(name: "res", scope: !599, file: !3, line: 298, type: !515)
!603 = !DILocalVariable(name: "ret", scope: !599, file: !3, line: 299, type: !19)
!604 = !DILabel(scope: !599, name: "fail", file: !3, line: 318, column: 1)
!605 = !DILocation(line: 0, scope: !599)
!606 = !DILocation(line: 301, column: 9, scope: !607)
!607 = distinct !DILexicalBlock(scope: !599, file: !3, line: 301, column: 9)
!608 = !DILocation(line: 301, column: 19, scope: !607, atomGroup: 2, atomRank: 2)
!609 = !DILocation(line: 301, column: 19, scope: !607, atomGroup: 2, atomRank: 1)
!610 = !DILocation(line: 302, column: 24, scope: !611)
!611 = distinct !DILexicalBlock(scope: !607, file: !3, line: 301, column: 25)
!612 = !DILocation(line: 302, column: 24, scope: !611, atomGroup: 3, atomRank: 2)
!613 = !DILocation(line: 303, column: 15, scope: !614, atomGroup: 4, atomRank: 2)
!614 = distinct !DILexicalBlock(scope: !611, file: !3, line: 303, column: 13)
!615 = !DILocation(line: 303, column: 15, scope: !614, atomGroup: 4, atomRank: 1)
!616 = !DILocation(line: 304, column: 22, scope: !617)
!617 = distinct !DILexicalBlock(scope: !618, file: !3, line: 304, column: 17)
!618 = distinct !DILexicalBlock(scope: !614, file: !3, line: 303, column: 21)
!619 = !DILocation(line: 304, column: 19, scope: !617)
!620 = !DILocation(line: 304, column: 31, scope: !617)
!621 = !DILocation(line: 304, column: 31, scope: !617, atomGroup: 5, atomRank: 2)
!622 = !DILocation(line: 304, column: 17, scope: !617, atomGroup: 5, atomRank: 1)
!623 = !DILocation(line: 307, column: 19, scope: !618, atomGroup: 7, atomRank: 2)
!624 = !DILocation(line: 308, column: 21, scope: !625, atomGroup: 8, atomRank: 2)
!625 = distinct !DILexicalBlock(scope: !618, file: !3, line: 308, column: 17)
!626 = !DILocation(line: 308, column: 21, scope: !625, atomGroup: 8, atomRank: 1)
!627 = !DILocation(line: 311, column: 22, scope: !628)
!628 = distinct !DILexicalBlock(scope: !618, file: !3, line: 311, column: 17)
!629 = !DILocation(line: 311, column: 24, scope: !628, atomGroup: 10, atomRank: 2)
!630 = !DILocation(line: 311, column: 24, scope: !628, atomGroup: 10, atomRank: 1)
!631 = !DILocation(line: 314, column: 24, scope: !618)
!632 = !DILocation(line: 314, column: 24, scope: !618, atomGroup: 12, atomRank: 2)
!633 = !DILocation(line: 315, column: 9, scope: !618)
!634 = !DILocation(line: 317, column: 12, scope: !599, atomGroup: 13, atomRank: 2)
!635 = !DILocation(line: 317, column: 5, scope: !599, atomGroup: 13, atomRank: 1)
!636 = !DILocation(line: 320, column: 1, scope: !599, atomGroup: 15, atomRank: 1)
!637 = distinct !DISubprogram(name: "BtlStage_HasMoon", scope: !3, file: !3, line: 338, type: !371, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !638, keyInstructions: true)
!638 = !{!639, !640, !641}
!639 = !DILocalVariable(name: "d", scope: !637, file: !3, line: 339, type: !165)
!640 = !DILocalVariable(name: "ret", scope: !637, file: !3, line: 340, type: !15)
!641 = !DILocalVariable(name: "bits", scope: !642, file: !3, line: 345, type: !15)
!642 = distinct !DILexicalBlock(scope: !643, file: !3, line: 344, column: 21)
!643 = distinct !DILexicalBlock(scope: !644, file: !3, line: 344, column: 13)
!644 = distinct !DILexicalBlock(scope: !645, file: !3, line: 342, column: 25)
!645 = distinct !DILexicalBlock(scope: !637, file: !3, line: 342, column: 9)
!646 = !DILocation(line: 0, scope: !637)
!647 = !DILocation(line: 342, column: 9, scope: !645)
!648 = !DILocation(line: 342, column: 19, scope: !645, atomGroup: 2, atomRank: 2)
!649 = !DILocation(line: 342, column: 19, scope: !645, atomGroup: 2, atomRank: 1)
!650 = !DILocation(line: 343, column: 24, scope: !644)
!651 = !DILocation(line: 343, column: 24, scope: !644, atomGroup: 3, atomRank: 2)
!652 = !DILocation(line: 344, column: 15, scope: !643, atomGroup: 4, atomRank: 2)
!653 = !DILocation(line: 344, column: 15, scope: !643, atomGroup: 4, atomRank: 1)
!654 = !DILocation(line: 345, column: 27, scope: !642)
!655 = !DILocation(line: 345, column: 24, scope: !642)
!656 = !DILocation(line: 0, scope: !642)
!657 = !DILocation(line: 346, column: 24, scope: !642, atomGroup: 6, atomRank: 2)
!658 = !DILocation(line: 347, column: 9, scope: !642)
!659 = !DILocation(line: 349, column: 5, scope: !637, atomGroup: 8, atomRank: 1)
!660 = distinct !DISubprogram(name: "BtlStage_GetAmbient", scope: !3, file: !3, line: 353, type: !661, scopeLine: 353, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !664, keyInstructions: true)
!661 = !DISubroutineType(types: !662)
!662 = !{!15, !663}
!663 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!664 = !{!665, !666, !667}
!665 = !DILocalVariable(name: "rgba", arg: 1, scope: !660, file: !3, line: 353, type: !663)
!666 = !DILocalVariable(name: "d", scope: !660, file: !3, line: 354, type: !165)
!667 = !DILocalVariable(name: "c", scope: !660, file: !3, line: 355, type: !55)
!668 = !DILocation(line: 0, scope: !660)
!669 = !DILocation(line: 357, column: 9, scope: !670)
!670 = distinct !DILexicalBlock(scope: !660, file: !3, line: 357, column: 9)
!671 = !DILocation(line: 357, column: 19, scope: !670, atomGroup: 1, atomRank: 2)
!672 = !DILocation(line: 357, column: 19, scope: !670, atomGroup: 1, atomRank: 1)
!673 = !DILocation(line: 358, column: 17, scope: !674, atomGroup: 2, atomRank: 1)
!674 = distinct !DILexicalBlock(scope: !670, file: !3, line: 357, column: 25)
!675 = !DILocation(line: 359, column: 9, scope: !674)
!676 = !DILocation(line: 359, column: 17, scope: !674, atomGroup: 3, atomRank: 1)
!677 = !DILocation(line: 360, column: 9, scope: !674)
!678 = !DILocation(line: 360, column: 17, scope: !674, atomGroup: 4, atomRank: 1)
!679 = !DILocation(line: 362, column: 9, scope: !674, atomGroup: 6, atomRank: 1)
!680 = !DILocation(line: 364, column: 9, scope: !681)
!681 = distinct !DILexicalBlock(scope: !660, file: !3, line: 364, column: 9)
!682 = !DILocation(line: 364, column: 27, scope: !681)
!683 = !DILocation(line: 364, column: 33, scope: !681)
!684 = !DILocation(line: 364, column: 33, scope: !681, atomGroup: 7, atomRank: 2)
!685 = !DILocation(line: 364, column: 33, scope: !681, atomGroup: 7, atomRank: 1)
!686 = !DILocation(line: 365, column: 17, scope: !687, atomGroup: 8, atomRank: 1)
!687 = distinct !DILexicalBlock(scope: !681, file: !3, line: 364, column: 43)
!688 = !DILocation(line: 366, column: 9, scope: !687)
!689 = !DILocation(line: 366, column: 17, scope: !687, atomGroup: 9, atomRank: 1)
!690 = !DILocation(line: 367, column: 9, scope: !687)
!691 = !DILocation(line: 367, column: 17, scope: !687, atomGroup: 10, atomRank: 1)
!692 = !DILocation(line: 369, column: 9, scope: !687, atomGroup: 12, atomRank: 1)
!693 = !DILocation(line: 371, column: 9, scope: !660)
!694 = !DILocation(line: 371, column: 20, scope: !660)
!695 = !DILocation(line: 371, column: 20, scope: !660, atomGroup: 13, atomRank: 2)
!696 = !DILocation(line: 372, column: 11, scope: !697, atomGroup: 14, atomRank: 2)
!697 = distinct !DILexicalBlock(scope: !660, file: !3, line: 372, column: 9)
!698 = !DILocation(line: 372, column: 11, scope: !697, atomGroup: 14, atomRank: 1)
!699 = !DILocation(line: 373, column: 17, scope: !700, atomGroup: 15, atomRank: 1)
!700 = distinct !DILexicalBlock(scope: !697, file: !3, line: 372, column: 17)
!701 = !DILocation(line: 374, column: 9, scope: !700)
!702 = !DILocation(line: 374, column: 17, scope: !700, atomGroup: 16, atomRank: 1)
!703 = !DILocation(line: 375, column: 9, scope: !700)
!704 = !DILocation(line: 375, column: 17, scope: !700, atomGroup: 17, atomRank: 1)
!705 = !DILocation(line: 377, column: 9, scope: !700, atomGroup: 19, atomRank: 1)
!706 = !DILocation(line: 379, column: 12, scope: !660)
!707 = !DILocation(line: 379, column: 12, scope: !660, atomGroup: 20, atomRank: 2)
!708 = !DILocation(line: 380, column: 15, scope: !660, atomGroup: 21, atomRank: 3)
!709 = !DILocation(line: 380, column: 15, scope: !660, atomGroup: 21, atomRank: 2)
!710 = !DILocation(line: 380, column: 13, scope: !660, atomGroup: 21, atomRank: 1)
!711 = !DILocation(line: 381, column: 15, scope: !660)
!712 = !DILocation(line: 381, column: 15, scope: !660, atomGroup: 22, atomRank: 3)
!713 = !DILocation(line: 381, column: 15, scope: !660, atomGroup: 22, atomRank: 2)
!714 = !DILocation(line: 381, column: 5, scope: !660)
!715 = !DILocation(line: 381, column: 13, scope: !660, atomGroup: 22, atomRank: 1)
!716 = !DILocation(line: 382, column: 15, scope: !660)
!717 = !DILocation(line: 382, column: 15, scope: !660, atomGroup: 23, atomRank: 3)
!718 = !DILocation(line: 382, column: 15, scope: !660, atomGroup: 23, atomRank: 2)
!719 = !DILocation(line: 383, column: 5, scope: !660, atomGroup: 24, atomRank: 1)
!720 = !DILocation(line: 384, column: 1, scope: !660, atomGroup: 25, atomRank: 1)
!721 = !DISubprogram(name: "Battle_GetWork", scope: !722, file: !722, line: 263, type: !723, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!723 = !DISubroutineType(types: !724)
!724 = !{!725}
!725 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !726, size: 64)
!726 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !722, line: 260, baseType: !727)
!727 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !722, line: 252, size: 53248, elements: !728)
!728 = !{!729, !819, !829, !857, !873, !874, !875}
!729 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !727, file: !722, line: 253, baseType: !730, size: 11584)
!730 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !722, line: 210, baseType: !731)
!731 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !722, line: 201, size: 11584, elements: !732)
!732 = !{!733, !735, !736, !749, !761, !762, !817, !818}
!733 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !731, file: !722, line: 202, baseType: !734, size: 32)
!734 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 32, elements: !75)
!735 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !731, file: !722, line: 203, baseType: !15, size: 32, offset: 32)
!736 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !731, file: !722, line: 204, baseType: !737, size: 288, offset: 64)
!737 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !722, line: 189, baseType: !738)
!738 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !722, line: 179, size: 288, elements: !739)
!739 = !{!740, !741, !742, !743, !744, !745, !746, !747, !748}
!740 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !738, file: !722, line: 180, baseType: !15, size: 32)
!741 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !738, file: !722, line: 181, baseType: !15, size: 32, offset: 32)
!742 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !738, file: !722, line: 182, baseType: !15, size: 32, offset: 64)
!743 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !738, file: !722, line: 183, baseType: !15, size: 32, offset: 96)
!744 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !738, file: !722, line: 184, baseType: !15, size: 32, offset: 128)
!745 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !738, file: !722, line: 185, baseType: !15, size: 32, offset: 160)
!746 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !738, file: !722, line: 186, baseType: !15, size: 32, offset: 192)
!747 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !738, file: !722, line: 187, baseType: !15, size: 32, offset: 224)
!748 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !738, file: !722, line: 188, baseType: !15, size: 32, offset: 256)
!749 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !731, file: !722, line: 205, baseType: !750, size: 1152, offset: 352)
!750 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !722, line: 198, baseType: !751)
!751 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !722, line: 192, size: 1152, elements: !752)
!752 = !{!753, !754, !755, !756, !757}
!753 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !751, file: !722, line: 193, baseType: !15, size: 32)
!754 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !751, file: !722, line: 194, baseType: !108, size: 64, offset: 32)
!755 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !751, file: !722, line: 195, baseType: !108, size: 64, offset: 96)
!756 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !751, file: !722, line: 196, baseType: !15, size: 32, offset: 160)
!757 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !751, file: !722, line: 197, baseType: !758, size: 960, offset: 192)
!758 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 960, elements: !759)
!759 = !{!760}
!760 = !DISubrange(count: 120)
!761 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !731, file: !722, line: 206, baseType: !15, size: 32, offset: 1504)
!762 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !731, file: !722, line: 207, baseType: !763, size: 9984, offset: 1536)
!763 = !DICompositeType(tag: DW_TAG_array_type, baseType: !764, size: 9984, elements: !28)
!764 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !722, line: 176, baseType: !765)
!765 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !722, line: 162, size: 4992, elements: !766)
!766 = !{!767, !768, !795, !796, !797, !798, !799, !800, !801, !807, !814, !815, !816}
!767 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !765, file: !722, line: 163, baseType: !15, size: 32)
!768 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !765, file: !722, line: 164, baseType: !769, size: 4000, offset: 32)
!769 = !DICompositeType(tag: DW_TAG_array_type, baseType: !770, size: 4000, elements: !793)
!770 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !722, line: 147, baseType: !771)
!771 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !722, line: 132, size: 800, elements: !772)
!772 = !{!773, !774, !775, !776, !777, !778, !786, !788, !789, !791, !792}
!773 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !771, file: !722, line: 133, baseType: !15, size: 32)
!774 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !771, file: !722, line: 134, baseType: !15, size: 32, offset: 32)
!775 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !771, file: !722, line: 135, baseType: !15, size: 32, offset: 64)
!776 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !771, file: !722, line: 136, baseType: !15, size: 32, offset: 96)
!777 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !771, file: !722, line: 137, baseType: !43, size: 32, offset: 128)
!778 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !771, file: !722, line: 138, baseType: !779, size: 128, offset: 160)
!779 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !722, line: 129, baseType: !780)
!780 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !722, line: 127, size: 128, elements: !781)
!781 = !{!782}
!782 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !780, file: !722, line: 128, baseType: !783, size: 128)
!783 = !DICompositeType(tag: DW_TAG_array_type, baseType: !784, size: 128, elements: !92)
!784 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !16, line: 16, baseType: !785)
!785 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!786 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !771, file: !722, line: 139, baseType: !787, size: 256, offset: 288)
!787 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 256, elements: !92)
!788 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !771, file: !722, line: 141, baseType: !15, size: 32, offset: 544)
!789 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !771, file: !722, line: 143, baseType: !790, size: 128, offset: 576)
!790 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 128, elements: !75)
!791 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !771, file: !722, line: 144, baseType: !19, size: 32, offset: 704)
!792 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !771, file: !722, line: 146, baseType: !27, size: 64, offset: 736)
!793 = !{!794}
!794 = !DISubrange(count: 5)
!795 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !765, file: !722, line: 165, baseType: !15, size: 32, offset: 4032)
!796 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !765, file: !722, line: 166, baseType: !15, size: 32, offset: 4064)
!797 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !765, file: !722, line: 167, baseType: !15, size: 32, offset: 4096)
!798 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !765, file: !722, line: 168, baseType: !15, size: 32, offset: 4128)
!799 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !765, file: !722, line: 169, baseType: !15, size: 32, offset: 4160)
!800 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !765, file: !722, line: 170, baseType: !15, size: 32, offset: 4192)
!801 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !765, file: !722, line: 171, baseType: !802, size: 512, offset: 4224)
!802 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !722, line: 159, baseType: !803)
!803 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !722, line: 157, size: 512, elements: !804)
!804 = !{!805}
!805 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !803, file: !722, line: 158, baseType: !806, size: 512)
!806 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 512, elements: !92)
!807 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !765, file: !722, line: 172, baseType: !808, size: 96, offset: 4736)
!808 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !722, line: 154, baseType: !809)
!809 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !722, line: 150, size: 96, elements: !810)
!810 = !{!811, !812, !813}
!811 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !809, file: !722, line: 151, baseType: !15, size: 32)
!812 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !809, file: !722, line: 152, baseType: !15, size: 32, offset: 32)
!813 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !809, file: !722, line: 153, baseType: !15, size: 32, offset: 64)
!814 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !765, file: !722, line: 173, baseType: !808, size: 96, offset: 4832)
!815 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !765, file: !722, line: 174, baseType: !15, size: 32, offset: 4928)
!816 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !765, file: !722, line: 175, baseType: !15, size: 32, offset: 4960)
!817 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !731, file: !722, line: 208, baseType: !15, size: 32, offset: 11520)
!818 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !731, file: !722, line: 209, baseType: !15, size: 32, offset: 11552)
!819 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !727, file: !722, line: 254, baseType: !820, size: 40064, offset: 11584)
!820 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !722, line: 217, baseType: !821)
!821 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !722, line: 213, size: 40064, elements: !822)
!822 = !{!823, !824, !825}
!823 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !821, file: !722, line: 214, baseType: !15, size: 32)
!824 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !821, file: !722, line: 215, baseType: !15, size: 32, offset: 32)
!825 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !821, file: !722, line: 216, baseType: !826, size: 40000, offset: 64)
!826 = !DICompositeType(tag: DW_TAG_array_type, baseType: !770, size: 40000, elements: !827)
!827 = !{!828}
!828 = !DISubrange(count: 50)
!829 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !727, file: !722, line: 255, baseType: !830, size: 576, offset: 51648)
!830 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !722, line: 233, baseType: !831)
!831 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !722, line: 221, size: 576, elements: !832)
!832 = !{!833, !834, !835, !836, !837, !838, !839, !840, !841, !843, !856}
!833 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !831, file: !722, line: 222, baseType: !15, size: 32)
!834 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !831, file: !722, line: 223, baseType: !15, size: 32, offset: 32)
!835 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !831, file: !722, line: 224, baseType: !15, size: 32, offset: 64)
!836 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !831, file: !722, line: 225, baseType: !15, size: 32, offset: 96)
!837 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !831, file: !722, line: 226, baseType: !41, size: 64, offset: 128)
!838 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !831, file: !722, line: 227, baseType: !15, size: 32, offset: 192)
!839 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !831, file: !722, line: 228, baseType: !108, size: 64, offset: 224)
!840 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !831, file: !722, line: 229, baseType: !108, size: 64, offset: 288)
!841 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !831, file: !722, line: 230, baseType: !842, size: 64, offset: 352)
!842 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 64, elements: !28)
!843 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !831, file: !722, line: 231, baseType: !844, size: 128, offset: 416)
!844 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !722, line: 124, baseType: !845)
!845 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !722, line: 116, size: 128, elements: !846)
!846 = !{!847, !848, !851, !852, !853, !854, !855}
!847 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !845, file: !722, line: 117, baseType: !57, size: 32)
!848 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !845, file: !722, line: 118, baseType: !849, size: 16, offset: 32)
!849 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !16, line: 15, baseType: !850)
!850 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!851 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !845, file: !722, line: 119, baseType: !849, size: 16, offset: 48)
!852 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !845, file: !722, line: 120, baseType: !849, size: 16, offset: 64)
!853 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !845, file: !722, line: 121, baseType: !849, size: 16, offset: 80)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !845, file: !722, line: 122, baseType: !849, size: 16, offset: 96)
!855 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !845, file: !722, line: 123, baseType: !849, size: 16, offset: 112)
!856 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !831, file: !722, line: 232, baseType: !15, size: 32, offset: 544)
!857 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !727, file: !722, line: 256, baseType: !858, size: 896, offset: 52224)
!858 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !722, line: 249, baseType: !859)
!859 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !722, line: 243, size: 896, elements: !860)
!860 = !{!861, !862, !863, !871, !872}
!861 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !859, file: !722, line: 244, baseType: !15, size: 32)
!862 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !859, file: !722, line: 245, baseType: !15, size: 32, offset: 32)
!863 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !859, file: !722, line: 246, baseType: !864, size: 768, offset: 64)
!864 = !DICompositeType(tag: DW_TAG_array_type, baseType: !865, size: 768, elements: !28)
!865 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !722, line: 240, baseType: !866)
!866 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !722, line: 236, size: 384, elements: !867)
!867 = !{!868, !869, !870}
!868 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !866, file: !722, line: 237, baseType: !72, size: 128)
!869 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !866, file: !722, line: 238, baseType: !72, size: 128, offset: 128)
!870 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !866, file: !722, line: 239, baseType: !72, size: 128, offset: 256)
!871 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !859, file: !722, line: 247, baseType: !15, size: 32, offset: 832)
!872 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !859, file: !722, line: 248, baseType: !15, size: 32, offset: 864)
!873 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !727, file: !722, line: 257, baseType: !41, size: 64, offset: 53120)
!874 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !727, file: !722, line: 258, baseType: !15, size: 32, offset: 53184)
!875 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !727, file: !722, line: 259, baseType: !15, size: 32, offset: 53216)
!876 = distinct !DISubprogram(name: "BtlStage_SetAmbient", scope: !3, file: !3, line: 387, type: !661, scopeLine: 387, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !877, keyInstructions: true)
!877 = !{!878, !879, !880, !881}
!878 = !DILocalVariable(name: "rgba", arg: 1, scope: !876, file: !3, line: 387, type: !663)
!879 = !DILocalVariable(name: "col", scope: !876, file: !3, line: 388, type: !790)
!880 = !DILocalVariable(name: "d", scope: !876, file: !3, line: 389, type: !165)
!881 = !DILocalVariable(name: "c", scope: !876, file: !3, line: 390, type: !55)
!882 = !DILocation(line: 0, scope: !876)
!883 = !DILocation(line: 392, column: 39, scope: !876)
!884 = !DILocation(line: 392, column: 39, scope: !876, atomGroup: 1, atomRank: 2)
!885 = !DILocation(line: 393, column: 64, scope: !876)
!886 = !DILocation(line: 393, column: 39, scope: !876)
!887 = !DILocation(line: 393, column: 39, scope: !876, atomGroup: 2, atomRank: 2)
!888 = !DILocation(line: 394, column: 9, scope: !889)
!889 = distinct !DILexicalBlock(scope: !876, file: !3, line: 394, column: 9)
!890 = !DILocation(line: 394, column: 19, scope: !889, atomGroup: 3, atomRank: 2)
!891 = !DILocation(line: 394, column: 19, scope: !889, atomGroup: 3, atomRank: 1)
!892 = !DILocation(line: 397, column: 20, scope: !876)
!893 = !DILocation(line: 397, column: 20, scope: !876, atomGroup: 5, atomRank: 2)
!894 = !DILocation(line: 398, column: 9, scope: !895)
!895 = distinct !DILexicalBlock(scope: !876, file: !3, line: 398, column: 9)
!896 = !DILocation(line: 398, column: 27, scope: !895)
!897 = !DILocation(line: 398, column: 33, scope: !895)
!898 = !DILocation(line: 398, column: 33, scope: !895, atomGroup: 6, atomRank: 2)
!899 = !DILocation(line: 398, column: 33, scope: !895, atomGroup: 6, atomRank: 1)
!900 = !DILocation(line: 404, column: 12, scope: !876)
!901 = !DILocation(line: 404, column: 12, scope: !876, atomGroup: 10, atomRank: 2)
!902 = !DILocation(line: 405, column: 12, scope: !876, atomGroup: 11, atomRank: 2)
!903 = !DILocation(line: 405, column: 10, scope: !876, atomGroup: 11, atomRank: 1)
!904 = !DILocation(line: 406, column: 12, scope: !876, atomGroup: 12, atomRank: 3)
!905 = !DILocation(line: 406, column: 12, scope: !876, atomGroup: 12, atomRank: 2)
!906 = !DILocation(line: 406, column: 5, scope: !876)
!907 = !DILocation(line: 406, column: 10, scope: !876, atomGroup: 12, atomRank: 1)
!908 = !DILocation(line: 407, column: 12, scope: !876, atomGroup: 13, atomRank: 2)
!909 = !DILocation(line: 407, column: 5, scope: !876)
!910 = !DILocation(line: 407, column: 10, scope: !876, atomGroup: 13, atomRank: 1)
!911 = !DILocation(line: 408, column: 5, scope: !876, atomGroup: 14, atomRank: 1)
!912 = !DILocation(line: 409, column: 1, scope: !876, atomGroup: 15, atomRank: 1)
!913 = distinct !DISubprogram(name: "BtlStage_GetId", scope: !3, file: !3, line: 412, type: !371, scopeLine: 412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !914, keyInstructions: true)
!914 = !{!915}
!915 = !DILocalVariable(name: "d", scope: !913, file: !3, line: 413, type: !165)
!916 = !DILocation(line: 415, column: 9, scope: !917)
!917 = distinct !DILexicalBlock(scope: !913, file: !3, line: 415, column: 9)
!918 = !DILocation(line: 415, column: 19, scope: !917, atomGroup: 1, atomRank: 2)
!919 = !DILocation(line: 415, column: 19, scope: !917, atomGroup: 1, atomRank: 1)
!920 = !DILocation(line: 418, column: 9, scope: !921)
!921 = distinct !DILexicalBlock(scope: !913, file: !3, line: 418, column: 9)
!922 = !DILocation(line: 418, column: 27, scope: !921)
!923 = !DILocation(line: 418, column: 33, scope: !921)
!924 = !DILocation(line: 418, column: 33, scope: !921, atomGroup: 3, atomRank: 2)
!925 = !DILocation(line: 418, column: 33, scope: !921, atomGroup: 3, atomRank: 1)
!926 = !DILocation(line: 421, column: 9, scope: !913)
!927 = !DILocation(line: 421, column: 20, scope: !913)
!928 = !DILocation(line: 421, column: 20, scope: !913, atomGroup: 5, atomRank: 2)
!929 = !DILocation(line: 0, scope: !913)
!930 = !DILocation(line: 422, column: 11, scope: !931, atomGroup: 6, atomRank: 2)
!931 = distinct !DILexicalBlock(scope: !913, file: !3, line: 422, column: 9)
!932 = !DILocation(line: 422, column: 11, scope: !931, atomGroup: 6, atomRank: 1)
!933 = !DILocation(line: 425, column: 15, scope: !913)
!934 = !DILocation(line: 425, column: 21, scope: !913, atomGroup: 8, atomRank: 2)
!935 = !DILocation(line: 425, column: 5, scope: !913, atomGroup: 8, atomRank: 1)
!936 = !DILocation(line: 426, column: 1, scope: !913, atomGroup: 9, atomRank: 1)
!937 = distinct !DISubprogram(name: "BtlStage_GetLightDir", scope: !3, file: !3, line: 429, type: !938, scopeLine: 429, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !941, keyInstructions: true)
!938 = !DISubroutineType(types: !939)
!939 = !{!15, !940}
!940 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!941 = !{!942, !943, !944}
!942 = !DILocalVariable(name: "out", arg: 1, scope: !937, file: !3, line: 429, type: !940)
!943 = !DILocalVariable(name: "d", scope: !937, file: !3, line: 430, type: !165)
!944 = !DILocalVariable(name: "dir", scope: !937, file: !3, line: 431, type: !45)
!945 = !DILocation(line: 0, scope: !937)
!946 = !DILocation(line: 433, column: 9, scope: !947)
!947 = distinct !DILexicalBlock(scope: !937, file: !3, line: 433, column: 9)
!948 = !DILocation(line: 433, column: 19, scope: !947, atomGroup: 1, atomRank: 2)
!949 = !DILocation(line: 433, column: 19, scope: !947, atomGroup: 1, atomRank: 1)
!950 = !DILocation(line: 434, column: 9, scope: !951)
!951 = distinct !DILexicalBlock(scope: !947, file: !3, line: 433, column: 25)
!952 = !DILocation(line: 435, column: 9, scope: !951, atomGroup: 2, atomRank: 1)
!953 = !DILocation(line: 437, column: 9, scope: !954)
!954 = distinct !DILexicalBlock(scope: !937, file: !3, line: 437, column: 9)
!955 = !DILocation(line: 437, column: 27, scope: !954)
!956 = !DILocation(line: 437, column: 33, scope: !954)
!957 = !DILocation(line: 437, column: 33, scope: !954, atomGroup: 3, atomRank: 2)
!958 = !DILocation(line: 437, column: 33, scope: !954, atomGroup: 3, atomRank: 1)
!959 = !DILocation(line: 438, column: 9, scope: !960)
!960 = distinct !DILexicalBlock(scope: !954, file: !3, line: 437, column: 43)
!961 = !DILocation(line: 439, column: 9, scope: !960, atomGroup: 4, atomRank: 1)
!962 = !DILocation(line: 441, column: 9, scope: !937)
!963 = !DILocation(line: 441, column: 20, scope: !937)
!964 = !DILocation(line: 441, column: 20, scope: !937, atomGroup: 5, atomRank: 2)
!965 = !DILocation(line: 442, column: 11, scope: !966, atomGroup: 6, atomRank: 2)
!966 = distinct !DILexicalBlock(scope: !937, file: !3, line: 442, column: 9)
!967 = !DILocation(line: 442, column: 11, scope: !966, atomGroup: 6, atomRank: 1)
!968 = !DILocation(line: 443, column: 9, scope: !969)
!969 = distinct !DILexicalBlock(scope: !966, file: !3, line: 442, column: 17)
!970 = !DILocation(line: 444, column: 9, scope: !969, atomGroup: 7, atomRank: 1)
!971 = !DILocation(line: 446, column: 14, scope: !937)
!972 = !DILocation(line: 446, column: 14, scope: !937, atomGroup: 8, atomRank: 2)
!973 = !DILocation(line: 447, column: 20, scope: !937)
!974 = !DILocation(line: 447, column: 5, scope: !937)
!975 = !DILocation(line: 448, column: 5, scope: !937)
!976 = !DILocation(line: 449, column: 5, scope: !937, atomGroup: 9, atomRank: 1)
!977 = !DILocation(line: 450, column: 1, scope: !937, atomGroup: 10, atomRank: 1)
!978 = !DISubprogram(name: "Vec4_Copy", scope: !3, file: !3, line: 36, type: !979, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!979 = !DISubroutineType(types: !980)
!980 = !{null, !940, !940}
!981 = distinct !DISubprogram(name: "BtlStage_GetPlace2C", scope: !3, file: !3, line: 453, type: !982, scopeLine: 453, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !984, keyInstructions: true)
!982 = !DISubroutineType(types: !983)
!983 = !{!15, !940, !940}
!984 = !{!985, !986, !987, !988, !989}
!985 = !DILocalVariable(name: "pos", arg: 1, scope: !981, file: !3, line: 453, type: !940)
!986 = !DILocalVariable(name: "rot", arg: 2, scope: !981, file: !3, line: 453, type: !940)
!987 = !DILocalVariable(name: "d", scope: !981, file: !3, line: 454, type: !165)
!988 = !DILocalVariable(name: "b", scope: !981, file: !3, line: 455, type: !190)
!989 = !DILocalVariable(name: "yaw", scope: !981, file: !3, line: 456, type: !43)
!990 = !DILocation(line: 0, scope: !981)
!991 = !DILocation(line: 458, column: 9, scope: !992)
!992 = distinct !DILexicalBlock(scope: !981, file: !3, line: 458, column: 9)
!993 = !DILocation(line: 458, column: 19, scope: !992, atomGroup: 1, atomRank: 2)
!994 = !DILocation(line: 458, column: 19, scope: !992, atomGroup: 1, atomRank: 1)
!995 = !DILocation(line: 461, column: 9, scope: !996)
!996 = distinct !DILexicalBlock(scope: !981, file: !3, line: 461, column: 9)
!997 = !DILocation(line: 461, column: 27, scope: !996)
!998 = !DILocation(line: 461, column: 33, scope: !996)
!999 = !DILocation(line: 461, column: 33, scope: !996, atomGroup: 3, atomRank: 2)
!1000 = !DILocation(line: 461, column: 33, scope: !996, atomGroup: 3, atomRank: 1)
!1001 = !DILocation(line: 464, column: 9, scope: !981)
!1002 = !DILocation(line: 464, column: 20, scope: !981)
!1003 = !DILocation(line: 464, column: 20, scope: !981, atomGroup: 5, atomRank: 2)
!1004 = !DILocation(line: 465, column: 11, scope: !1005, atomGroup: 6, atomRank: 2)
!1005 = distinct !DILexicalBlock(scope: !981, file: !3, line: 465, column: 9)
!1006 = !DILocation(line: 465, column: 11, scope: !1005, atomGroup: 6, atomRank: 1)
!1007 = !DILocation(line: 468, column: 12, scope: !981)
!1008 = !DILocation(line: 468, column: 12, scope: !981, atomGroup: 8, atomRank: 2)
!1009 = !DILocation(line: 469, column: 23, scope: !981)
!1010 = !DILocation(line: 469, column: 29, scope: !981)
!1011 = !DILocation(line: 469, column: 35, scope: !981)
!1012 = !DILocation(line: 469, column: 41, scope: !981)
!1013 = !DILocation(line: 469, column: 11, scope: !981, atomGroup: 9, atomRank: 2)
!1014 = !DILocation(line: 470, column: 14, scope: !981, atomGroup: 10, atomRank: 2)
!1015 = !DILocation(line: 470, column: 12, scope: !981, atomGroup: 10, atomRank: 1)
!1016 = !DILocation(line: 471, column: 10, scope: !981)
!1017 = !DILocation(line: 471, column: 12, scope: !981, atomGroup: 11, atomRank: 1)
!1018 = !DILocation(line: 472, column: 14, scope: !981, atomGroup: 12, atomRank: 2)
!1019 = !DILocation(line: 472, column: 10, scope: !981)
!1020 = !DILocation(line: 472, column: 12, scope: !981, atomGroup: 12, atomRank: 1)
!1021 = !DILocation(line: 473, column: 10, scope: !981)
!1022 = !DILocation(line: 473, column: 12, scope: !981, atomGroup: 13, atomRank: 1)
!1023 = !DILocation(line: 474, column: 10, scope: !981)
!1024 = !DILocation(line: 474, column: 12, scope: !981, atomGroup: 14, atomRank: 1)
!1025 = !DILocation(line: 475, column: 10, scope: !981)
!1026 = !DILocation(line: 475, column: 12, scope: !981, atomGroup: 15, atomRank: 1)
!1027 = !DILocation(line: 476, column: 10, scope: !981)
!1028 = !DILocation(line: 476, column: 12, scope: !981, atomGroup: 16, atomRank: 1)
!1029 = !DILocation(line: 477, column: 12, scope: !981, atomGroup: 17, atomRank: 1)
!1030 = !DILocation(line: 478, column: 5, scope: !981, atomGroup: 18, atomRank: 1)
!1031 = !DILocation(line: 479, column: 1, scope: !981, atomGroup: 19, atomRank: 1)
!1032 = !DISubprogram(name: "Stg_CalcYaw", scope: !3, file: !3, line: 32, type: !1033, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1033 = !DISubroutineType(types: !1034)
!1034 = !{!43, !43, !43, !43, !43}
!1035 = distinct !DISubprogram(name: "BtlStage_GetChangeTarget", scope: !3, file: !3, line: 482, type: !371, scopeLine: 482, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1036, keyInstructions: true)
!1036 = !{!1037}
!1037 = !DILocalVariable(name: "kind", scope: !1035, file: !3, line: 483, type: !15)
!1038 = !DILocation(line: 485, column: 10, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !1035, file: !3, line: 485, column: 9)
!1040 = !DILocation(line: 485, column: 10, scope: !1039, atomGroup: 1, atomRank: 2)
!1041 = !DILocation(line: 485, column: 9, scope: !1039, atomGroup: 1, atomRank: 1)
!1042 = !DILocation(line: 488, column: 12, scope: !1035)
!1043 = !DILocation(line: 488, column: 23, scope: !1035)
!1044 = !DILocation(line: 488, column: 29, scope: !1035)
!1045 = !DILocation(line: 488, column: 35, scope: !1035)
!1046 = !DILocation(line: 488, column: 35, scope: !1035, atomGroup: 3, atomRank: 2)
!1047 = !DILocation(line: 0, scope: !1035)
!1048 = !DILocation(line: 489, column: 14, scope: !1049, atomGroup: 4, atomRank: 1)
!1049 = distinct !DILexicalBlock(scope: !1035, file: !3, line: 489, column: 9)
!1050 = !DILocation(line: 496, column: 1, scope: !1035, atomGroup: 9, atomRank: 1)
!1051 = !DISubprogram(name: "BtlStage_IsReady", scope: !3, file: !3, line: 31, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1052 = distinct !DISubprogram(name: "BtlStage_UpdateTimers", scope: !3, file: !3, line: 499, type: !4, scopeLine: 499, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1053, keyInstructions: true)
!1053 = !{!1054, !1055, !1065}
!1054 = !DILocalVariable(name: "i", scope: !1052, file: !3, line: 500, type: !57)
!1055 = !DILocalVariable(name: "base", scope: !1052, file: !3, line: 501, type: !1056)
!1056 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1057, size: 32)
!1057 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgTimer", file: !100, line: 68, baseType: !1058)
!1058 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgTimer", file: !100, line: 62, size: 128, elements: !1059)
!1059 = !{!1060, !1061, !1062, !1063, !1064}
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1058, file: !100, line: 63, baseType: !784, size: 16)
!1061 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !1058, file: !100, line: 64, baseType: !784, size: 16, offset: 16)
!1062 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1058, file: !100, line: 65, baseType: !15, size: 32, offset: 32)
!1063 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1058, file: !100, line: 66, baseType: !43, size: 32, offset: 64)
!1064 = !DIDerivedType(tag: DW_TAG_member, name: "period", scope: !1058, file: !100, line: 67, baseType: !43, size: 32, offset: 96)
!1065 = !DILocalVariable(name: "t", scope: !1052, file: !3, line: 502, type: !1056)
!1066 = !DILocation(line: 504, column: 9, scope: !1067)
!1067 = distinct !DILexicalBlock(scope: !1052, file: !3, line: 504, column: 9)
!1068 = !DILocation(line: 504, column: 27, scope: !1067)
!1069 = !DILocation(line: 504, column: 33, scope: !1067)
!1070 = !DILocation(line: 504, column: 33, scope: !1067, atomGroup: 1, atomRank: 2)
!1071 = !DILocation(line: 504, column: 33, scope: !1067, atomGroup: 1, atomRank: 1)
!1072 = !DILocation(line: 507, column: 9, scope: !1073)
!1073 = distinct !DILexicalBlock(scope: !1052, file: !3, line: 507, column: 9)
!1074 = !DILocation(line: 507, column: 20, scope: !1073)
!1075 = !DILocation(line: 507, column: 31, scope: !1073, atomGroup: 3, atomRank: 2)
!1076 = !DILocation(line: 507, column: 31, scope: !1073, atomGroup: 3, atomRank: 1)
!1077 = !DILocation(line: 510, column: 23, scope: !1052)
!1078 = !DILocation(line: 510, column: 23, scope: !1052, atomGroup: 5, atomRank: 2)
!1079 = !DILocation(line: 0, scope: !1052)
!1080 = !DILocation(line: 511, column: 5, scope: !1052)
!1081 = !DILocation(line: 512, column: 14, scope: !1082, atomGroup: 9, atomRank: 2)
!1082 = distinct !DILexicalBlock(scope: !1083, file: !3, line: 511, column: 49)
!1083 = distinct !DILexicalBlock(scope: !1052, file: !3, line: 511, column: 5)
!1084 = !DILocation(line: 513, column: 12, scope: !1082)
!1085 = !DILocation(line: 513, column: 17, scope: !1082)
!1086 = !DILocation(line: 513, column: 17, scope: !1082, atomGroup: 10, atomRank: 2)
!1087 = !DILocation(line: 513, column: 17, scope: !1082, atomGroup: 10, atomRank: 1)
!1088 = !DILocation(line: 514, column: 18, scope: !1082)
!1089 = !DILocation(line: 514, column: 18, scope: !1082, atomGroup: 11, atomRank: 3)
!1090 = !DILocation(line: 514, column: 18, scope: !1082, atomGroup: 11, atomRank: 1)
!1091 = !DILocation(line: 515, column: 16, scope: !1092)
!1092 = distinct !DILexicalBlock(scope: !1082, file: !3, line: 515, column: 13)
!1093 = !DILocation(line: 515, column: 23, scope: !1092, atomGroup: 12, atomRank: 2)
!1094 = !DILocation(line: 515, column: 23, scope: !1092, atomGroup: 12, atomRank: 1)
!1095 = !DILocation(line: 516, column: 22, scope: !1096, atomGroup: 13, atomRank: 3)
!1096 = distinct !DILexicalBlock(scope: !1092, file: !3, line: 515, column: 34)
!1097 = !DILocation(line: 516, column: 22, scope: !1096, atomGroup: 13, atomRank: 1)
!1098 = !DILocation(line: 517, column: 21, scope: !1096, atomGroup: 14, atomRank: 1)
!1099 = !DILocation(line: 518, column: 9, scope: !1096)
!1100 = !DILocation(line: 511, column: 45, scope: !1083, atomGroup: 15, atomRank: 2)
!1101 = !DILocation(line: 511, column: 21, scope: !1083)
!1102 = !DILocation(line: 511, column: 32, scope: !1083)
!1103 = !DILocation(line: 511, column: 19, scope: !1083, atomGroup: 7, atomRank: 1)
!1104 = !DILocation(line: 511, column: 5, scope: !1052, atomGroup: 8, atomRank: 1)
!1105 = distinct !{!1105, !1080, !1106}
!1106 = !DILocation(line: 519, column: 5, scope: !1052)
!1107 = !DILocation(line: 520, column: 1, scope: !1052, atomGroup: 17, atomRank: 1)
!1108 = distinct !DISubprogram(name: "BtlStage_Update", scope: !3, file: !3, line: 523, type: !4, scopeLine: 523, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1109 = !DILocation(line: 524, column: 9, scope: !1110)
!1110 = distinct !DILexicalBlock(scope: !1108, file: !3, line: 524, column: 9)
!1111 = !DILocation(line: 524, column: 27, scope: !1110)
!1112 = !DILocation(line: 524, column: 33, scope: !1110)
!1113 = !DILocation(line: 524, column: 33, scope: !1110, atomGroup: 1, atomRank: 2)
!1114 = !DILocation(line: 524, column: 33, scope: !1110, atomGroup: 1, atomRank: 1)
!1115 = !DILocation(line: 504, column: 9, scope: !1067, inlinedAt: !1116)
!1116 = distinct !DILocation(line: 527, column: 5, scope: !1108)
!1117 = !DILocation(line: 504, column: 27, scope: !1067, inlinedAt: !1116)
!1118 = !DILocation(line: 504, column: 33, scope: !1067, inlinedAt: !1116)
!1119 = !DILocation(line: 504, column: 33, scope: !1067, inlinedAt: !1116, atomGroup: 1, atomRank: 2)
!1120 = !DILocation(line: 504, column: 33, scope: !1067, inlinedAt: !1116, atomGroup: 1, atomRank: 1)
!1121 = !DILocation(line: 507, column: 9, scope: !1073, inlinedAt: !1116)
!1122 = !DILocation(line: 507, column: 20, scope: !1073, inlinedAt: !1116)
!1123 = !DILocation(line: 507, column: 31, scope: !1073, inlinedAt: !1116, atomGroup: 3, atomRank: 2)
!1124 = !DILocation(line: 507, column: 31, scope: !1073, inlinedAt: !1116, atomGroup: 3, atomRank: 1)
!1125 = !DILocation(line: 510, column: 23, scope: !1052, inlinedAt: !1116)
!1126 = !DILocation(line: 510, column: 23, scope: !1052, inlinedAt: !1116, atomGroup: 5, atomRank: 2)
!1127 = !DILocation(line: 0, scope: !1052, inlinedAt: !1116)
!1128 = !DILocation(line: 511, column: 5, scope: !1052, inlinedAt: !1116)
!1129 = !DILocation(line: 512, column: 14, scope: !1082, inlinedAt: !1116, atomGroup: 9, atomRank: 2)
!1130 = !DILocation(line: 513, column: 12, scope: !1082, inlinedAt: !1116)
!1131 = !DILocation(line: 513, column: 17, scope: !1082, inlinedAt: !1116)
!1132 = !DILocation(line: 513, column: 17, scope: !1082, inlinedAt: !1116, atomGroup: 10, atomRank: 2)
!1133 = !DILocation(line: 513, column: 17, scope: !1082, inlinedAt: !1116, atomGroup: 10, atomRank: 1)
!1134 = !DILocation(line: 514, column: 18, scope: !1082, inlinedAt: !1116)
!1135 = !DILocation(line: 514, column: 18, scope: !1082, inlinedAt: !1116, atomGroup: 11, atomRank: 3)
!1136 = !DILocation(line: 514, column: 18, scope: !1082, inlinedAt: !1116, atomGroup: 11, atomRank: 1)
!1137 = !DILocation(line: 515, column: 16, scope: !1092, inlinedAt: !1116)
!1138 = !DILocation(line: 515, column: 23, scope: !1092, inlinedAt: !1116, atomGroup: 12, atomRank: 2)
!1139 = !DILocation(line: 515, column: 23, scope: !1092, inlinedAt: !1116, atomGroup: 12, atomRank: 1)
!1140 = !DILocation(line: 516, column: 22, scope: !1096, inlinedAt: !1116, atomGroup: 13, atomRank: 3)
!1141 = !DILocation(line: 516, column: 22, scope: !1096, inlinedAt: !1116, atomGroup: 13, atomRank: 1)
!1142 = !DILocation(line: 517, column: 21, scope: !1096, inlinedAt: !1116, atomGroup: 14, atomRank: 1)
!1143 = !DILocation(line: 518, column: 9, scope: !1096, inlinedAt: !1116)
!1144 = !DILocation(line: 511, column: 45, scope: !1083, inlinedAt: !1116, atomGroup: 15, atomRank: 2)
!1145 = !DILocation(line: 511, column: 21, scope: !1083, inlinedAt: !1116)
!1146 = !DILocation(line: 511, column: 32, scope: !1083, inlinedAt: !1116)
!1147 = !DILocation(line: 511, column: 19, scope: !1083, inlinedAt: !1116, atomGroup: 7, atomRank: 1)
!1148 = !DILocation(line: 511, column: 5, scope: !1052, inlinedAt: !1116, atomGroup: 8, atomRank: 1)
!1149 = distinct !{!1149, !1128, !1150}
!1150 = !DILocation(line: 519, column: 5, scope: !1052, inlinedAt: !1116)
!1151 = !DILocation(line: 528, column: 5, scope: !1108)
!1152 = !DILocation(line: 937, column: 17, scope: !1153, inlinedAt: !1155)
!1153 = distinct !DILexicalBlock(scope: !1154, file: !3, line: 937, column: 9)
!1154 = distinct !DISubprogram(name: "StgAmb_Update", scope: !3, file: !3, line: 936, type: !4, scopeLine: 936, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1155 = distinct !DILocation(line: 529, column: 5, scope: !1108)
!1156 = !DILocation(line: 937, column: 24, scope: !1153, inlinedAt: !1155, atomGroup: 1, atomRank: 2)
!1157 = !DILocation(line: 937, column: 24, scope: !1153, inlinedAt: !1155, atomGroup: 1, atomRank: 1)
!1158 = !DILocation(line: 938, column: 9, scope: !1159, inlinedAt: !1155)
!1159 = distinct !DILexicalBlock(scope: !1153, file: !3, line: 937, column: 30)
!1160 = !DILocation(line: 939, column: 5, scope: !1159, inlinedAt: !1155)
!1161 = !DILocation(line: 530, column: 5, scope: !1108)
!1162 = !DILocation(line: 531, column: 5, scope: !1108)
!1163 = !DILocation(line: 532, column: 1, scope: !1108)
!1164 = !DILocation(line: 532, column: 1, scope: !1108, atomGroup: 3, atomRank: 1)
!1165 = !DISubprogram(name: "BtlStage_UpdateObjs", scope: !3, file: !3, line: 33, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1166 = !DILocation(line: 937, column: 17, scope: !1153)
!1167 = !DILocation(line: 937, column: 24, scope: !1153, atomGroup: 1, atomRank: 2)
!1168 = !DILocation(line: 937, column: 24, scope: !1153, atomGroup: 1, atomRank: 1)
!1169 = !DILocation(line: 938, column: 9, scope: !1159)
!1170 = !DILocation(line: 939, column: 5, scope: !1159)
!1171 = !DILocation(line: 940, column: 1, scope: !1154, atomGroup: 2, atomRank: 1)
!1172 = !DISubprogram(name: "StgModel_UpdateAnims", scope: !3, file: !3, line: 34, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1173 = !DISubprogram(name: "StgRigid_Update", scope: !3, file: !3, line: 35, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1174 = distinct !DISubprogram(name: "StgAmb_SetBgmVolume", scope: !3, file: !3, line: 535, type: !1175, scopeLine: 535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1177, keyInstructions: true)
!1175 = !DISubroutineType(types: !1176)
!1176 = !{null, !15}
!1177 = !{!1178}
!1178 = !DILocalVariable(name: "volume", arg: 1, scope: !1174, file: !3, line: 535, type: !15)
!1179 = !DILocation(line: 0, scope: !1174)
!1180 = !DILocation(line: 536, column: 28, scope: !1174)
!1181 = !DILocation(line: 536, column: 50, scope: !1174)
!1182 = !DILocation(line: 536, column: 40, scope: !1174)
!1183 = !DILocation(line: 536, column: 59, scope: !1174)
!1184 = !DILocation(line: 536, column: 22, scope: !1174)
!1185 = !DILocation(line: 536, column: 5, scope: !1174)
!1186 = !DILocation(line: 537, column: 1, scope: !1174, atomGroup: 1, atomRank: 1)
!1187 = !DISubprogram(name: "MapBgm_SetVolume", scope: !1188, file: !1188, line: 76, type: !1175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1188 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!1189 = distinct !DISubprogram(name: "StgAmb_PlaySe", scope: !3, file: !3, line: 540, type: !1190, scopeLine: 540, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1192, keyInstructions: true)
!1190 = !DISubroutineType(types: !1191)
!1191 = !{!15, !57, !15, !15, !15, !15}
!1192 = !{!1193, !1194, !1195, !1196, !1197}
!1193 = !DILocalVariable(name: "mask", arg: 1, scope: !1189, file: !3, line: 540, type: !57)
!1194 = !DILocalVariable(name: "id", arg: 2, scope: !1189, file: !3, line: 540, type: !15)
!1195 = !DILocalVariable(name: "volume", arg: 3, scope: !1189, file: !3, line: 540, type: !15)
!1196 = !DILocalVariable(name: "pan", arg: 4, scope: !1189, file: !3, line: 540, type: !15)
!1197 = !DILocalVariable(name: "pitch", arg: 5, scope: !1189, file: !3, line: 540, type: !15)
!1198 = !DILocation(line: 0, scope: !1189)
!1199 = !DILocation(line: 541, column: 41, scope: !1189)
!1200 = !DILocation(line: 541, column: 63, scope: !1189)
!1201 = !DILocation(line: 541, column: 53, scope: !1189)
!1202 = !DILocation(line: 541, column: 35, scope: !1189)
!1203 = !DILocation(line: 541, column: 12, scope: !1189, atomGroup: 1, atomRank: 2)
!1204 = !DILocation(line: 541, column: 5, scope: !1189, atomGroup: 1, atomRank: 1)
!1205 = !DISubprogram(name: "Snd_PlaySeEx", scope: !1206, file: !1206, line: 200, type: !1190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1206 = !DIFile(filename: "include/sys/snd.h", directory: "/src")
!1207 = distinct !DISubprogram(name: "StgAmb_Falloff", scope: !3, file: !3, line: 545, type: !1208, scopeLine: 545, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1210, keyInstructions: true)
!1208 = !DISubroutineType(types: !1209)
!1209 = !{!43, !43, !43, !43}
!1210 = !{!1211, !1212, !1213, !1214}
!1211 = !DILocalVariable(name: "x", arg: 1, scope: !1207, file: !3, line: 545, type: !43)
!1212 = !DILocalVariable(name: "near", arg: 2, scope: !1207, file: !3, line: 545, type: !43)
!1213 = !DILocalVariable(name: "far", arg: 3, scope: !1207, file: !3, line: 545, type: !43)
!1214 = !DILocalVariable(name: "ret", scope: !1207, file: !3, line: 546, type: !43)
!1215 = !DILocation(line: 0, scope: !1207)
!1216 = !DILocation(line: 548, column: 13, scope: !1217, atomGroup: 1, atomRank: 2)
!1217 = distinct !DILexicalBlock(scope: !1207, file: !3, line: 548, column: 9)
!1218 = !DILocation(line: 548, column: 13, scope: !1217, atomGroup: 1, atomRank: 1)
!1219 = !DILocation(line: 550, column: 21, scope: !1220, atomGroup: 3, atomRank: 2)
!1220 = distinct !DILexicalBlock(scope: !1217, file: !3, line: 550, column: 16)
!1221 = !DILocation(line: 550, column: 21, scope: !1220, atomGroup: 3, atomRank: 1)
!1222 = !DILocation(line: 551, column: 34, scope: !1223)
!1223 = distinct !DILexicalBlock(scope: !1220, file: !3, line: 550, column: 26)
!1224 = !DILocation(line: 551, column: 49, scope: !1223)
!1225 = !DILocation(line: 551, column: 42, scope: !1223)
!1226 = !DILocation(line: 551, column: 29, scope: !1223, atomGroup: 4, atomRank: 2)
!1227 = !DILocation(line: 552, column: 5, scope: !1223)
!1228 = !DILocation(line: 0, scope: !1217)
!1229 = !DILocation(line: 555, column: 5, scope: !1207, atomGroup: 7, atomRank: 1)
!1230 = distinct !DISubprogram(name: "StgAmb_Update00", scope: !3, file: !3, line: 559, type: !4, scopeLine: 559, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1231 = !DILocation(line: 0, scope: !1174, inlinedAt: !1232)
!1232 = distinct !DILocation(line: 560, column: 5, scope: !1230)
!1233 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1232)
!1234 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1232)
!1235 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1232)
!1236 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1232)
!1237 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1232)
!1238 = !DILocation(line: 561, column: 1, scope: !1230, atomGroup: 1, atomRank: 1)
!1239 = distinct !DISubprogram(name: "StgAmb_Update01", scope: !3, file: !3, line: 564, type: !4, scopeLine: 564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1240 = !DILocation(line: 0, scope: !1174, inlinedAt: !1241)
!1241 = distinct !DILocation(line: 565, column: 5, scope: !1239)
!1242 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1241)
!1243 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1241)
!1244 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1241)
!1245 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1241)
!1246 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1241)
!1247 = !DILocation(line: 566, column: 1, scope: !1239, atomGroup: 1, atomRank: 1)
!1248 = distinct !DISubprogram(name: "StgAmb_Update02", scope: !3, file: !3, line: 569, type: !4, scopeLine: 569, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1249, keyInstructions: true)
!1249 = !{!1250, !1251, !1252, !1253}
!1250 = !DILocalVariable(name: "m", scope: !1248, file: !3, line: 570, type: !80)
!1251 = !DILocalVariable(name: "h", scope: !1248, file: !3, line: 571, type: !96)
!1252 = !DILocalVariable(name: "view", scope: !1248, file: !3, line: 572, type: !111)
!1253 = !DILocalVariable(name: "vol", scope: !1254, file: !3, line: 575, type: !43)
!1254 = distinct !DILexicalBlock(scope: !1255, file: !3, line: 574, column: 20)
!1255 = distinct !DILexicalBlock(scope: !1248, file: !3, line: 574, column: 9)
!1256 = distinct !DIAssignID()
!1257 = !DILocation(line: 0, scope: !1248)
!1258 = distinct !DIAssignID()
!1259 = !DILocation(line: 570, column: 5, scope: !1248)
!1260 = !DILocation(line: 571, column: 5, scope: !1248)
!1261 = !DILocation(line: 572, column: 34, scope: !1248, atomGroup: 1, atomRank: 2)
!1262 = !DILocation(line: 574, column: 14, scope: !1255, atomGroup: 2, atomRank: 2)
!1263 = !DILocation(line: 574, column: 14, scope: !1255, atomGroup: 2, atomRank: 1)
!1264 = !DILocation(line: 577, column: 34, scope: !1254)
!1265 = !DILocation(line: 577, column: 27, scope: !1254)
!1266 = !DILocation(line: 577, column: 9, scope: !1254)
!1267 = !DILocation(line: 578, column: 9, scope: !1254)
!1268 = !DILocation(line: 579, column: 13, scope: !1269)
!1269 = distinct !DILexicalBlock(scope: !1254, file: !3, line: 579, column: 13)
!1270 = !DILocation(line: 579, column: 25, scope: !1269)
!1271 = !DILocation(line: 579, column: 23, scope: !1269, atomGroup: 3, atomRank: 2)
!1272 = !DILocation(line: 579, column: 23, scope: !1269, atomGroup: 3, atomRank: 1)
!1273 = !DILocation(line: 580, column: 39, scope: !1274)
!1274 = distinct !DILexicalBlock(scope: !1269, file: !3, line: 579, column: 31)
!1275 = !DILocation(line: 0, scope: !1207, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 580, column: 19, scope: !1274)
!1277 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1276, atomGroup: 1, atomRank: 2)
!1278 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1276, atomGroup: 1, atomRank: 1)
!1279 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1276, atomGroup: 3, atomRank: 2)
!1280 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1276, atomGroup: 3, atomRank: 1)
!1281 = !DILocation(line: 551, column: 34, scope: !1223, inlinedAt: !1276)
!1282 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1276)
!1283 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1276, atomGroup: 4, atomRank: 2)
!1284 = !DILocation(line: 580, column: 82, scope: !1274, atomGroup: 4, atomRank: 2)
!1285 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1276)
!1286 = !DILocation(line: 582, column: 44, scope: !1287)
!1287 = distinct !DILexicalBlock(scope: !1269, file: !3, line: 581, column: 16)
!1288 = !DILocation(line: 0, scope: !1207, inlinedAt: !1289)
!1289 = distinct !DILocation(line: 582, column: 19, scope: !1287)
!1290 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1289, atomGroup: 1, atomRank: 2)
!1291 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1289, atomGroup: 1, atomRank: 1)
!1292 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1289, atomGroup: 3, atomRank: 2)
!1293 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1289, atomGroup: 3, atomRank: 1)
!1294 = !DILocation(line: 551, column: 34, scope: !1223, inlinedAt: !1289)
!1295 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1289)
!1296 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1289, atomGroup: 4, atomRank: 2)
!1297 = !DILocation(line: 582, column: 82, scope: !1287, atomGroup: 5, atomRank: 2)
!1298 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1289)
!1299 = !DILocation(line: 0, scope: !1269)
!1300 = !DILocation(line: 0, scope: !1254)
!1301 = !DILocation(line: 584, column: 29, scope: !1254)
!1302 = !DILocation(line: 0, scope: !1174, inlinedAt: !1303)
!1303 = distinct !DILocation(line: 584, column: 9, scope: !1254)
!1304 = !DILocation(line: 536, column: 28, scope: !1174, inlinedAt: !1303)
!1305 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1303)
!1306 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1303)
!1307 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1303)
!1308 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1303)
!1309 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1303)
!1310 = !DILocation(line: 585, column: 5, scope: !1254)
!1311 = !DILocation(line: 586, column: 1, scope: !1248)
!1312 = !DILocation(line: 586, column: 1, scope: !1248, atomGroup: 6, atomRank: 1)
!1313 = !DISubprogram(name: "Mtx_InverseRT", scope: !3, file: !3, line: 37, type: !1314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1314 = !DISubroutineType(types: !1315)
!1315 = !{null, !1316, !1316}
!1316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!1317 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !3, file: !3, line: 38, type: !1318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1318 = !DISubroutineType(types: !1319)
!1319 = !{!15, !1320}
!1320 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!1321 = distinct !DISubprogram(name: "StgAmb_Update03", scope: !3, file: !3, line: 589, type: !4, scopeLine: 589, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1322, keyInstructions: true)
!1322 = !{!1323, !1324, !1325, !1326, !1327, !1330, !1331}
!1323 = !DILocalVariable(name: "m", scope: !1321, file: !3, line: 590, type: !80)
!1324 = !DILocalVariable(name: "h", scope: !1321, file: !3, line: 591, type: !96)
!1325 = !DILocalVariable(name: "amb", scope: !1321, file: !3, line: 592, type: !98)
!1326 = !DILocalVariable(name: "view", scope: !1321, file: !3, line: 593, type: !111)
!1327 = !DILocalVariable(name: "vol", scope: !1328, file: !3, line: 600, type: !15)
!1328 = distinct !DILexicalBlock(scope: !1329, file: !3, line: 599, column: 26)
!1329 = distinct !DILexicalBlock(scope: !1321, file: !3, line: 599, column: 9)
!1330 = !DILocalVariable(name: "pan", scope: !1328, file: !3, line: 601, type: !15)
!1331 = !DILocalVariable(name: "x", scope: !1332, file: !3, line: 609, type: !43)
!1332 = distinct !DILexicalBlock(scope: !1333, file: !3, line: 608, column: 20)
!1333 = distinct !DILexicalBlock(scope: !1321, file: !3, line: 608, column: 9)
!1334 = distinct !DIAssignID()
!1335 = !DILocation(line: 0, scope: !1321)
!1336 = distinct !DIAssignID()
!1337 = !DILocation(line: 590, column: 5, scope: !1321)
!1338 = !DILocation(line: 591, column: 5, scope: !1321)
!1339 = !DILocation(line: 593, column: 34, scope: !1321, atomGroup: 2, atomRank: 2)
!1340 = !DILocation(line: 595, column: 14, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1321, file: !3, line: 595, column: 9)
!1342 = !DILocation(line: 595, column: 20, scope: !1341, atomGroup: 3, atomRank: 2)
!1343 = !DILocation(line: 595, column: 20, scope: !1341, atomGroup: 3, atomRank: 1)
!1344 = !DILocation(line: 596, column: 22, scope: !1345)
!1345 = distinct !DILexicalBlock(scope: !1341, file: !3, line: 595, column: 26)
!1346 = !DILocation(line: 596, column: 47, scope: !1345)
!1347 = !DILocation(line: 596, column: 52, scope: !1345, atomGroup: 4, atomRank: 2)
!1348 = !DILocation(line: 597, column: 5, scope: !1345)
!1349 = !DILocation(line: 598, column: 15, scope: !1321)
!1350 = !DILocation(line: 598, column: 15, scope: !1321, atomGroup: 5, atomRank: 2)
!1351 = !DILocation(line: 598, column: 15, scope: !1321, atomGroup: 5, atomRank: 1)
!1352 = !DILocation(line: 599, column: 20, scope: !1329, atomGroup: 6, atomRank: 2)
!1353 = !DILocation(line: 599, column: 20, scope: !1329, atomGroup: 6, atomRank: 1)
!1354 = !DILocation(line: 603, column: 22, scope: !1328)
!1355 = !DILocation(line: 603, column: 47, scope: !1328)
!1356 = !DILocation(line: 603, column: 52, scope: !1328, atomGroup: 7, atomRank: 2)
!1357 = !DILocation(line: 603, column: 20, scope: !1328, atomGroup: 7, atomRank: 1)
!1358 = !DILocation(line: 604, column: 15, scope: !1328, atomGroup: 8, atomRank: 2)
!1359 = !DILocation(line: 0, scope: !1328)
!1360 = !DILocation(line: 605, column: 15, scope: !1328, atomGroup: 9, atomRank: 2)
!1361 = !DILocation(line: 0, scope: !1189, inlinedAt: !1362)
!1362 = distinct !DILocation(line: 606, column: 9, scope: !1328)
!1363 = !DILocation(line: 541, column: 41, scope: !1189, inlinedAt: !1362)
!1364 = !DILocation(line: 541, column: 63, scope: !1189, inlinedAt: !1362)
!1365 = !DILocation(line: 541, column: 53, scope: !1189, inlinedAt: !1362)
!1366 = !DILocation(line: 541, column: 35, scope: !1189, inlinedAt: !1362)
!1367 = !DILocation(line: 541, column: 12, scope: !1189, inlinedAt: !1362, atomGroup: 1, atomRank: 2)
!1368 = !DILocation(line: 607, column: 5, scope: !1328)
!1369 = !DILocation(line: 608, column: 14, scope: !1333, atomGroup: 10, atomRank: 2)
!1370 = !DILocation(line: 608, column: 14, scope: !1333, atomGroup: 10, atomRank: 1)
!1371 = !DILocation(line: 611, column: 34, scope: !1332)
!1372 = !DILocation(line: 611, column: 27, scope: !1332)
!1373 = !DILocation(line: 611, column: 9, scope: !1332)
!1374 = !DILocation(line: 612, column: 9, scope: !1332)
!1375 = !DILocation(line: 613, column: 13, scope: !1376)
!1376 = distinct !DILexicalBlock(scope: !1332, file: !3, line: 613, column: 13)
!1377 = !DILocation(line: 613, column: 25, scope: !1376)
!1378 = !DILocation(line: 613, column: 23, scope: !1376, atomGroup: 11, atomRank: 2)
!1379 = !DILocation(line: 613, column: 23, scope: !1376, atomGroup: 11, atomRank: 1)
!1380 = !DILocation(line: 0, scope: !1332)
!1381 = !DILocation(line: 0, scope: !1207, inlinedAt: !1382)
!1382 = distinct !DILocation(line: 618, column: 35, scope: !1332)
!1383 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1382, atomGroup: 1, atomRank: 2)
!1384 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1382, atomGroup: 1, atomRank: 1)
!1385 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1382, atomGroup: 3, atomRank: 2)
!1386 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1382, atomGroup: 3, atomRank: 1)
!1387 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1382)
!1388 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1382, atomGroup: 4, atomRank: 2)
!1389 = !DILocation(line: 618, column: 76, scope: !1332)
!1390 = !DILocation(line: 618, column: 29, scope: !1332)
!1391 = !DILocation(line: 536, column: 28, scope: !1174, inlinedAt: !1392)
!1392 = distinct !DILocation(line: 618, column: 9, scope: !1332)
!1393 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1382)
!1394 = !DILocation(line: 0, scope: !1217, inlinedAt: !1382)
!1395 = !DILocation(line: 0, scope: !1174, inlinedAt: !1392)
!1396 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1392)
!1397 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1392)
!1398 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1392)
!1399 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1392)
!1400 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1392)
!1401 = !DILocation(line: 619, column: 5, scope: !1332)
!1402 = !DILocation(line: 620, column: 1, scope: !1321)
!1403 = !DILocation(line: 620, column: 1, scope: !1321, atomGroup: 14, atomRank: 1)
!1404 = !DISubprogram(name: "Rand_IntRange", scope: !1405, file: !1405, line: 12, type: !1406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1405 = !DIFile(filename: "include/sys/randf.h", directory: "/src")
!1406 = !DISubroutineType(types: !1407)
!1407 = !{!15, !15, !15}
!1408 = distinct !DISubprogram(name: "StgAmb_Update04", scope: !3, file: !3, line: 623, type: !4, scopeLine: 623, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1409, keyInstructions: true)
!1409 = !{!1410, !1411, !1414}
!1410 = !DILocalVariable(name: "amb", scope: !1408, file: !3, line: 624, type: !98)
!1411 = !DILocalVariable(name: "vol", scope: !1412, file: !3, line: 631, type: !15)
!1412 = distinct !DILexicalBlock(scope: !1413, file: !3, line: 630, column: 26)
!1413 = distinct !DILexicalBlock(scope: !1408, file: !3, line: 630, column: 9)
!1414 = !DILocalVariable(name: "pan", scope: !1412, file: !3, line: 632, type: !15)
!1415 = !DILocation(line: 0, scope: !1408)
!1416 = !DILocation(line: 626, column: 14, scope: !1417)
!1417 = distinct !DILexicalBlock(scope: !1408, file: !3, line: 626, column: 9)
!1418 = !DILocation(line: 626, column: 20, scope: !1417, atomGroup: 2, atomRank: 2)
!1419 = !DILocation(line: 626, column: 20, scope: !1417, atomGroup: 2, atomRank: 1)
!1420 = !DILocation(line: 627, column: 22, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !1417, file: !3, line: 626, column: 26)
!1422 = !DILocation(line: 627, column: 47, scope: !1421)
!1423 = !DILocation(line: 627, column: 52, scope: !1421, atomGroup: 3, atomRank: 2)
!1424 = !DILocation(line: 628, column: 5, scope: !1421)
!1425 = !DILocation(line: 629, column: 15, scope: !1408)
!1426 = !DILocation(line: 629, column: 15, scope: !1408, atomGroup: 4, atomRank: 2)
!1427 = !DILocation(line: 629, column: 15, scope: !1408, atomGroup: 4, atomRank: 1)
!1428 = !DILocation(line: 630, column: 20, scope: !1413, atomGroup: 5, atomRank: 2)
!1429 = !DILocation(line: 630, column: 20, scope: !1413, atomGroup: 5, atomRank: 1)
!1430 = !DILocation(line: 634, column: 22, scope: !1412)
!1431 = !DILocation(line: 634, column: 47, scope: !1412)
!1432 = !DILocation(line: 634, column: 52, scope: !1412, atomGroup: 6, atomRank: 2)
!1433 = !DILocation(line: 634, column: 20, scope: !1412, atomGroup: 6, atomRank: 1)
!1434 = !DILocation(line: 635, column: 15, scope: !1412, atomGroup: 7, atomRank: 2)
!1435 = !DILocation(line: 0, scope: !1412)
!1436 = !DILocation(line: 636, column: 15, scope: !1412, atomGroup: 8, atomRank: 2)
!1437 = !DILocation(line: 637, column: 34, scope: !1412)
!1438 = !DILocation(line: 0, scope: !1189, inlinedAt: !1439)
!1439 = distinct !DILocation(line: 637, column: 9, scope: !1412)
!1440 = !DILocation(line: 541, column: 41, scope: !1189, inlinedAt: !1439)
!1441 = !DILocation(line: 541, column: 63, scope: !1189, inlinedAt: !1439)
!1442 = !DILocation(line: 541, column: 53, scope: !1189, inlinedAt: !1439)
!1443 = !DILocation(line: 541, column: 35, scope: !1189, inlinedAt: !1439)
!1444 = !DILocation(line: 541, column: 12, scope: !1189, inlinedAt: !1439, atomGroup: 1, atomRank: 2)
!1445 = !DILocation(line: 638, column: 5, scope: !1412)
!1446 = !DILocation(line: 0, scope: !1174, inlinedAt: !1447)
!1447 = distinct !DILocation(line: 639, column: 5, scope: !1408)
!1448 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1447)
!1449 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1447)
!1450 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1447)
!1451 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1447)
!1452 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1447)
!1453 = !DILocation(line: 640, column: 1, scope: !1408, atomGroup: 9, atomRank: 1)
!1454 = distinct !DISubprogram(name: "StgAmb_Update05", scope: !3, file: !3, line: 643, type: !4, scopeLine: 643, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1455 = !DILocation(line: 0, scope: !1174, inlinedAt: !1456)
!1456 = distinct !DILocation(line: 644, column: 5, scope: !1454)
!1457 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1456)
!1458 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1456)
!1459 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1456)
!1460 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1456)
!1461 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1456)
!1462 = !DILocation(line: 645, column: 1, scope: !1454, atomGroup: 1, atomRank: 1)
!1463 = distinct !DISubprogram(name: "StgAmb_Update06", scope: !3, file: !3, line: 648, type: !4, scopeLine: 648, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1464 = !DILocation(line: 0, scope: !1174, inlinedAt: !1465)
!1465 = distinct !DILocation(line: 649, column: 5, scope: !1463)
!1466 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1465)
!1467 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1465)
!1468 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1465)
!1469 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1465)
!1470 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1465)
!1471 = !DILocation(line: 650, column: 1, scope: !1463, atomGroup: 1, atomRank: 1)
!1472 = distinct !DISubprogram(name: "StgAmb_Update07", scope: !3, file: !3, line: 653, type: !4, scopeLine: 653, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1473 = !DILocation(line: 0, scope: !1174, inlinedAt: !1474)
!1474 = distinct !DILocation(line: 654, column: 5, scope: !1472)
!1475 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1474)
!1476 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1474)
!1477 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1474)
!1478 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1474)
!1479 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1474)
!1480 = !DILocation(line: 655, column: 1, scope: !1472, atomGroup: 1, atomRank: 1)
!1481 = distinct !DISubprogram(name: "StgAmb_Update08", scope: !3, file: !3, line: 658, type: !4, scopeLine: 658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1482 = !DILocation(line: 0, scope: !1174, inlinedAt: !1483)
!1483 = distinct !DILocation(line: 659, column: 5, scope: !1481)
!1484 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1483)
!1485 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1483)
!1486 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1483)
!1487 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1483)
!1488 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1483)
!1489 = !DILocation(line: 660, column: 1, scope: !1481, atomGroup: 1, atomRank: 1)
!1490 = distinct !DISubprogram(name: "StgAmb_Update09", scope: !3, file: !3, line: 663, type: !4, scopeLine: 663, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1491 = !DILocation(line: 0, scope: !1174, inlinedAt: !1492)
!1492 = distinct !DILocation(line: 664, column: 5, scope: !1490)
!1493 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1492)
!1494 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1492)
!1495 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1492)
!1496 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1492)
!1497 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1492)
!1498 = !DILocation(line: 665, column: 1, scope: !1490, atomGroup: 1, atomRank: 1)
!1499 = distinct !DIAssignID()
!1500 = !DILocation(line: 0, scope: !2)
!1501 = distinct !DIAssignID()
!1502 = distinct !DIAssignID()
!1503 = distinct !DIAssignID()
!1504 = !DILocation(line: 675, column: 5, scope: !2)
!1505 = !DILocation(line: 676, column: 5, scope: !2)
!1506 = !DILocation(line: 677, column: 5, scope: !2)
!1507 = !DILocation(line: 678, column: 5, scope: !2)
!1508 = !DILocation(line: 680, column: 34, scope: !2, atomGroup: 2, atomRank: 2)
!1509 = !DILocation(line: 686, column: 14, scope: !1510)
!1510 = distinct !DILexicalBlock(scope: !2, file: !3, line: 686, column: 9)
!1511 = !DILocation(line: 686, column: 20, scope: !1510, atomGroup: 3, atomRank: 2)
!1512 = !DILocation(line: 686, column: 20, scope: !1510, atomGroup: 3, atomRank: 1)
!1513 = !DILocation(line: 687, column: 22, scope: !1514)
!1514 = distinct !DILexicalBlock(scope: !1510, file: !3, line: 686, column: 26)
!1515 = !DILocation(line: 687, column: 47, scope: !1514)
!1516 = !DILocation(line: 687, column: 52, scope: !1514, atomGroup: 4, atomRank: 2)
!1517 = !DILocation(line: 688, column: 5, scope: !1514)
!1518 = !DILocation(line: 689, column: 15, scope: !2)
!1519 = !DILocation(line: 689, column: 15, scope: !2, atomGroup: 5, atomRank: 2)
!1520 = !DILocation(line: 689, column: 15, scope: !2, atomGroup: 5, atomRank: 1)
!1521 = !DILocation(line: 690, column: 20, scope: !148, atomGroup: 6, atomRank: 2)
!1522 = !DILocation(line: 690, column: 20, scope: !148, atomGroup: 6, atomRank: 1)
!1523 = !DILocation(line: 694, column: 22, scope: !147)
!1524 = !DILocation(line: 694, column: 47, scope: !147)
!1525 = !DILocation(line: 694, column: 52, scope: !147, atomGroup: 7, atomRank: 2)
!1526 = !DILocation(line: 694, column: 20, scope: !147, atomGroup: 7, atomRank: 1)
!1527 = !DILocation(line: 695, column: 15, scope: !147, atomGroup: 8, atomRank: 2)
!1528 = !DILocation(line: 0, scope: !147)
!1529 = !DILocation(line: 696, column: 15, scope: !147, atomGroup: 9, atomRank: 2)
!1530 = !DILocation(line: 697, column: 34, scope: !147)
!1531 = !DILocation(line: 0, scope: !1189, inlinedAt: !1532)
!1532 = distinct !DILocation(line: 697, column: 9, scope: !147)
!1533 = !DILocation(line: 541, column: 41, scope: !1189, inlinedAt: !1532)
!1534 = !DILocation(line: 541, column: 63, scope: !1189, inlinedAt: !1532)
!1535 = !DILocation(line: 541, column: 53, scope: !1189, inlinedAt: !1532)
!1536 = !DILocation(line: 541, column: 35, scope: !1189, inlinedAt: !1532)
!1537 = !DILocation(line: 541, column: 12, scope: !1189, inlinedAt: !1532, atomGroup: 1, atomRank: 2)
!1538 = !DILocation(line: 698, column: 5, scope: !147)
!1539 = !DILocation(line: 699, column: 14, scope: !1540, atomGroup: 10, atomRank: 2)
!1540 = distinct !DILexicalBlock(scope: !2, file: !3, line: 699, column: 9)
!1541 = !DILocation(line: 699, column: 14, scope: !1540, atomGroup: 10, atomRank: 1)
!1542 = !DILocation(line: 700, column: 34, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1540, file: !3, line: 699, column: 20)
!1544 = !DILocation(line: 700, column: 27, scope: !1543)
!1545 = !DILocation(line: 700, column: 9, scope: !1543)
!1546 = !DILocation(line: 701, column: 9, scope: !1543)
!1547 = !DILocation(line: 702, column: 13, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1543, file: !3, line: 702, column: 13)
!1549 = !DILocation(line: 702, column: 25, scope: !1548)
!1550 = !DILocation(line: 702, column: 23, scope: !1548, atomGroup: 11, atomRank: 2)
!1551 = !DILocation(line: 702, column: 23, scope: !1548, atomGroup: 11, atomRank: 1)
!1552 = !DILocation(line: 703, column: 37, scope: !1553)
!1553 = distinct !DILexicalBlock(scope: !1548, file: !3, line: 702, column: 31)
!1554 = !DILocation(line: 0, scope: !1207, inlinedAt: !1555)
!1555 = distinct !DILocation(line: 703, column: 17, scope: !1553)
!1556 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1555, atomGroup: 1, atomRank: 2)
!1557 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1555, atomGroup: 1, atomRank: 1)
!1558 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1555, atomGroup: 3, atomRank: 2)
!1559 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1555, atomGroup: 3, atomRank: 1)
!1560 = !DILocation(line: 551, column: 34, scope: !1223, inlinedAt: !1555)
!1561 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1555)
!1562 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1555, atomGroup: 4, atomRank: 2)
!1563 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1555)
!1564 = !DILocation(line: 705, column: 42, scope: !1565)
!1565 = distinct !DILexicalBlock(scope: !1548, file: !3, line: 704, column: 16)
!1566 = !DILocation(line: 0, scope: !1207, inlinedAt: !1567)
!1567 = distinct !DILocation(line: 705, column: 17, scope: !1565)
!1568 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1567, atomGroup: 1, atomRank: 2)
!1569 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1567, atomGroup: 1, atomRank: 1)
!1570 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1567, atomGroup: 3, atomRank: 2)
!1571 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1567, atomGroup: 3, atomRank: 1)
!1572 = !DILocation(line: 551, column: 34, scope: !1223, inlinedAt: !1567)
!1573 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1567)
!1574 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1567, atomGroup: 4, atomRank: 2)
!1575 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1567)
!1576 = !DILocation(line: 0, scope: !1548)
!1577 = !DILocation(line: 707, column: 15, scope: !1543, atomGroup: 14, atomRank: 1)
!1578 = distinct !DIAssignID()
!1579 = !DILocation(line: 709, column: 9, scope: !1543)
!1580 = !DILocation(line: 710, column: 13, scope: !1543)
!1581 = !DILocation(line: 710, column: 15, scope: !1543, atomGroup: 16, atomRank: 1)
!1582 = distinct !DIAssignID()
!1583 = !DILocation(line: 712, column: 17, scope: !1584, atomGroup: 20, atomRank: 2)
!1584 = distinct !DILexicalBlock(scope: !1585, file: !3, line: 711, column: 33)
!1585 = distinct !DILexicalBlock(scope: !1543, file: !3, line: 711, column: 9)
!1586 = !DILocation(line: 712, column: 28, scope: !1584)
!1587 = !DILocation(line: 712, column: 17, scope: !1584, atomGroup: 61, atomRank: 2)
!1588 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 63, atomRank: 2)
!1589 = distinct !DILexicalBlock(scope: !1590, file: !3, line: 715, column: 24)
!1590 = distinct !DILexicalBlock(scope: !1584, file: !3, line: 713, column: 17)
!1591 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 63, atomRank: 1)
!1592 = !DILocation(line: 712, column: 17, scope: !1584, atomGroup: 67, atomRank: 2)
!1593 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 69, atomRank: 2)
!1594 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 69, atomRank: 1)
!1595 = !DILocation(line: 712, column: 17, scope: !1584, atomGroup: 73, atomRank: 2)
!1596 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 75, atomRank: 2)
!1597 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 75, atomRank: 1)
!1598 = !DILocation(line: 712, column: 17, scope: !1584, atomGroup: 79, atomRank: 2)
!1599 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 81, atomRank: 2)
!1600 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 81, atomRank: 1)
!1601 = !DILocation(line: 712, column: 17, scope: !1584, atomGroup: 85, atomRank: 2)
!1602 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 87, atomRank: 2)
!1603 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 87, atomRank: 1)
!1604 = !DILocation(line: 712, column: 17, scope: !1584, atomGroup: 91, atomRank: 2)
!1605 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 93, atomRank: 2)
!1606 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 93, atomRank: 1)
!1607 = !DILocation(line: 712, column: 17, scope: !1584, atomGroup: 97, atomRank: 2)
!1608 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 99, atomRank: 2)
!1609 = !DILocation(line: 715, column: 26, scope: !1589, atomGroup: 99, atomRank: 1)
!1610 = !DILocation(line: 0, scope: !1207, inlinedAt: !1611)
!1611 = distinct !DILocation(line: 719, column: 14, scope: !1543)
!1612 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1611, atomGroup: 1, atomRank: 2)
!1613 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1611, atomGroup: 1, atomRank: 1)
!1614 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1611, atomGroup: 3, atomRank: 2)
!1615 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1611, atomGroup: 3, atomRank: 1)
!1616 = !DILocation(line: 551, column: 34, scope: !1223, inlinedAt: !1611)
!1617 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1611)
!1618 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1611, atomGroup: 4, atomRank: 2)
!1619 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1611)
!1620 = !DILocation(line: 0, scope: !1217, inlinedAt: !1611)
!1621 = !DILocation(line: 719, column: 11, scope: !1543, atomGroup: 27, atomRank: 2)
!1622 = !DILocation(line: 720, column: 37, scope: !1543)
!1623 = !DILocation(line: 720, column: 29, scope: !1543)
!1624 = !DILocation(line: 0, scope: !1174, inlinedAt: !1625)
!1625 = distinct !DILocation(line: 720, column: 9, scope: !1543)
!1626 = !DILocation(line: 536, column: 28, scope: !1174, inlinedAt: !1625)
!1627 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1625)
!1628 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1625)
!1629 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1625)
!1630 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1625)
!1631 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1625)
!1632 = !DILocation(line: 721, column: 5, scope: !1543)
!1633 = !DILocation(line: 722, column: 1, scope: !2)
!1634 = !DILocation(line: 722, column: 1, scope: !2, atomGroup: 28, atomRank: 1)
!1635 = !DISubprogram(name: "Vec3_Dist", scope: !3, file: !3, line: 39, type: !1636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1636 = !DISubroutineType(types: !1637)
!1637 = !{!43, !940, !940}
!1638 = distinct !DISubprogram(name: "StgAmb_Update11", scope: !3, file: !3, line: 725, type: !4, scopeLine: 725, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1639, keyInstructions: true)
!1639 = !{!1640, !1641, !1642, !1643}
!1640 = !DILocalVariable(name: "m", scope: !1638, file: !3, line: 726, type: !80)
!1641 = !DILocalVariable(name: "h", scope: !1638, file: !3, line: 727, type: !96)
!1642 = !DILocalVariable(name: "view", scope: !1638, file: !3, line: 728, type: !111)
!1643 = !DILocalVariable(name: "x", scope: !1644, file: !3, line: 731, type: !43)
!1644 = distinct !DILexicalBlock(scope: !1645, file: !3, line: 730, column: 20)
!1645 = distinct !DILexicalBlock(scope: !1638, file: !3, line: 730, column: 9)
!1646 = distinct !DIAssignID()
!1647 = !DILocation(line: 0, scope: !1638)
!1648 = distinct !DIAssignID()
!1649 = !DILocation(line: 726, column: 5, scope: !1638)
!1650 = !DILocation(line: 727, column: 5, scope: !1638)
!1651 = !DILocation(line: 728, column: 34, scope: !1638, atomGroup: 1, atomRank: 2)
!1652 = !DILocation(line: 730, column: 14, scope: !1645, atomGroup: 2, atomRank: 2)
!1653 = !DILocation(line: 730, column: 14, scope: !1645, atomGroup: 2, atomRank: 1)
!1654 = !DILocation(line: 733, column: 34, scope: !1644)
!1655 = !DILocation(line: 733, column: 27, scope: !1644)
!1656 = !DILocation(line: 733, column: 9, scope: !1644)
!1657 = !DILocation(line: 734, column: 9, scope: !1644)
!1658 = !DILocation(line: 735, column: 13, scope: !1659)
!1659 = distinct !DILexicalBlock(scope: !1644, file: !3, line: 735, column: 13)
!1660 = !DILocation(line: 735, column: 25, scope: !1659)
!1661 = !DILocation(line: 735, column: 23, scope: !1659, atomGroup: 3, atomRank: 2)
!1662 = !DILocation(line: 735, column: 23, scope: !1659, atomGroup: 3, atomRank: 1)
!1663 = !DILocation(line: 0, scope: !1644)
!1664 = !DILocation(line: 0, scope: !1207, inlinedAt: !1665)
!1665 = distinct !DILocation(line: 740, column: 35, scope: !1644)
!1666 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1665, atomGroup: 1, atomRank: 2)
!1667 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1665, atomGroup: 1, atomRank: 1)
!1668 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1665, atomGroup: 3, atomRank: 2)
!1669 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1665, atomGroup: 3, atomRank: 1)
!1670 = !DILocation(line: 551, column: 34, scope: !1223, inlinedAt: !1665)
!1671 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1665)
!1672 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1665, atomGroup: 4, atomRank: 2)
!1673 = !DILocation(line: 740, column: 83, scope: !1644)
!1674 = !DILocation(line: 740, column: 29, scope: !1644)
!1675 = !DILocation(line: 536, column: 28, scope: !1174, inlinedAt: !1676)
!1676 = distinct !DILocation(line: 740, column: 9, scope: !1644)
!1677 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1665)
!1678 = !DILocation(line: 0, scope: !1217, inlinedAt: !1665)
!1679 = !DILocation(line: 0, scope: !1174, inlinedAt: !1676)
!1680 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1676)
!1681 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1676)
!1682 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1676)
!1683 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1676)
!1684 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1676)
!1685 = !DILocation(line: 741, column: 5, scope: !1644)
!1686 = !DILocation(line: 742, column: 1, scope: !1638)
!1687 = !DILocation(line: 742, column: 1, scope: !1638, atomGroup: 6, atomRank: 1)
!1688 = distinct !DISubprogram(name: "StgAmb_Update12", scope: !3, file: !3, line: 745, type: !4, scopeLine: 745, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1689, keyInstructions: true)
!1689 = !{!1690, !1691, !1692, !1693}
!1690 = !DILocalVariable(name: "m", scope: !1688, file: !3, line: 746, type: !80)
!1691 = !DILocalVariable(name: "h", scope: !1688, file: !3, line: 747, type: !96)
!1692 = !DILocalVariable(name: "view", scope: !1688, file: !3, line: 748, type: !111)
!1693 = !DILocalVariable(name: "x", scope: !1694, file: !3, line: 751, type: !43)
!1694 = distinct !DILexicalBlock(scope: !1695, file: !3, line: 750, column: 20)
!1695 = distinct !DILexicalBlock(scope: !1688, file: !3, line: 750, column: 9)
!1696 = distinct !DIAssignID()
!1697 = !DILocation(line: 0, scope: !1688)
!1698 = distinct !DIAssignID()
!1699 = !DILocation(line: 746, column: 5, scope: !1688)
!1700 = !DILocation(line: 747, column: 5, scope: !1688)
!1701 = !DILocation(line: 748, column: 34, scope: !1688, atomGroup: 1, atomRank: 2)
!1702 = !DILocation(line: 750, column: 14, scope: !1695, atomGroup: 2, atomRank: 2)
!1703 = !DILocation(line: 750, column: 14, scope: !1695, atomGroup: 2, atomRank: 1)
!1704 = !DILocation(line: 753, column: 34, scope: !1694)
!1705 = !DILocation(line: 753, column: 27, scope: !1694)
!1706 = !DILocation(line: 753, column: 9, scope: !1694)
!1707 = !DILocation(line: 754, column: 9, scope: !1694)
!1708 = !DILocation(line: 755, column: 13, scope: !1709)
!1709 = distinct !DILexicalBlock(scope: !1694, file: !3, line: 755, column: 13)
!1710 = !DILocation(line: 755, column: 25, scope: !1709)
!1711 = !DILocation(line: 755, column: 23, scope: !1709, atomGroup: 3, atomRank: 2)
!1712 = !DILocation(line: 755, column: 23, scope: !1709, atomGroup: 3, atomRank: 1)
!1713 = !DILocation(line: 0, scope: !1694)
!1714 = !DILocation(line: 0, scope: !1207, inlinedAt: !1715)
!1715 = distinct !DILocation(line: 760, column: 35, scope: !1694)
!1716 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1715, atomGroup: 1, atomRank: 2)
!1717 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1715, atomGroup: 1, atomRank: 1)
!1718 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1715, atomGroup: 3, atomRank: 2)
!1719 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1715, atomGroup: 3, atomRank: 1)
!1720 = !DILocation(line: 551, column: 34, scope: !1223, inlinedAt: !1715)
!1721 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1715)
!1722 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1715, atomGroup: 4, atomRank: 2)
!1723 = !DILocation(line: 760, column: 83, scope: !1694)
!1724 = !DILocation(line: 760, column: 29, scope: !1694)
!1725 = !DILocation(line: 536, column: 28, scope: !1174, inlinedAt: !1726)
!1726 = distinct !DILocation(line: 760, column: 9, scope: !1694)
!1727 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1715)
!1728 = !DILocation(line: 0, scope: !1217, inlinedAt: !1715)
!1729 = !DILocation(line: 0, scope: !1174, inlinedAt: !1726)
!1730 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1726)
!1731 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1726)
!1732 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1726)
!1733 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1726)
!1734 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1726)
!1735 = !DILocation(line: 761, column: 5, scope: !1694)
!1736 = !DILocation(line: 762, column: 1, scope: !1688)
!1737 = !DILocation(line: 762, column: 1, scope: !1688, atomGroup: 6, atomRank: 1)
!1738 = distinct !DISubprogram(name: "StgAmb_Update13", scope: !3, file: !3, line: 765, type: !4, scopeLine: 765, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1739 = !DILocation(line: 0, scope: !1174, inlinedAt: !1740)
!1740 = distinct !DILocation(line: 766, column: 5, scope: !1738)
!1741 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1740)
!1742 = !DILocation(line: 767, column: 1, scope: !1738, atomGroup: 1, atomRank: 1)
!1743 = distinct !DISubprogram(name: "StgAmb_Update14", scope: !3, file: !3, line: 770, type: !4, scopeLine: 770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1744, keyInstructions: true)
!1744 = !{!1745, !1746, !1747, !1748}
!1745 = !DILocalVariable(name: "m", scope: !1743, file: !3, line: 771, type: !80)
!1746 = !DILocalVariable(name: "h", scope: !1743, file: !3, line: 772, type: !96)
!1747 = !DILocalVariable(name: "view", scope: !1743, file: !3, line: 773, type: !111)
!1748 = !DILocalVariable(name: "x", scope: !1749, file: !3, line: 776, type: !43)
!1749 = distinct !DILexicalBlock(scope: !1750, file: !3, line: 775, column: 20)
!1750 = distinct !DILexicalBlock(scope: !1743, file: !3, line: 775, column: 9)
!1751 = distinct !DIAssignID()
!1752 = !DILocation(line: 0, scope: !1743)
!1753 = distinct !DIAssignID()
!1754 = !DILocation(line: 771, column: 5, scope: !1743)
!1755 = !DILocation(line: 772, column: 5, scope: !1743)
!1756 = !DILocation(line: 773, column: 34, scope: !1743, atomGroup: 1, atomRank: 2)
!1757 = !DILocation(line: 775, column: 14, scope: !1750, atomGroup: 2, atomRank: 2)
!1758 = !DILocation(line: 775, column: 14, scope: !1750, atomGroup: 2, atomRank: 1)
!1759 = !DILocation(line: 778, column: 34, scope: !1749)
!1760 = !DILocation(line: 778, column: 27, scope: !1749)
!1761 = !DILocation(line: 778, column: 9, scope: !1749)
!1762 = !DILocation(line: 779, column: 9, scope: !1749)
!1763 = !DILocation(line: 780, column: 13, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1749, file: !3, line: 780, column: 13)
!1765 = !DILocation(line: 780, column: 25, scope: !1764)
!1766 = !DILocation(line: 780, column: 23, scope: !1764, atomGroup: 3, atomRank: 2)
!1767 = !DILocation(line: 780, column: 23, scope: !1764, atomGroup: 3, atomRank: 1)
!1768 = !DILocation(line: 0, scope: !1749)
!1769 = !DILocation(line: 0, scope: !1207, inlinedAt: !1770)
!1770 = distinct !DILocation(line: 785, column: 35, scope: !1749)
!1771 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1770, atomGroup: 1, atomRank: 2)
!1772 = !DILocation(line: 548, column: 13, scope: !1217, inlinedAt: !1770, atomGroup: 1, atomRank: 1)
!1773 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1770, atomGroup: 3, atomRank: 2)
!1774 = !DILocation(line: 550, column: 21, scope: !1220, inlinedAt: !1770, atomGroup: 3, atomRank: 1)
!1775 = !DILocation(line: 551, column: 34, scope: !1223, inlinedAt: !1770)
!1776 = !DILocation(line: 551, column: 42, scope: !1223, inlinedAt: !1770)
!1777 = !DILocation(line: 551, column: 29, scope: !1223, inlinedAt: !1770, atomGroup: 4, atomRank: 2)
!1778 = !DILocation(line: 785, column: 83, scope: !1749)
!1779 = !DILocation(line: 785, column: 29, scope: !1749)
!1780 = !DILocation(line: 536, column: 28, scope: !1174, inlinedAt: !1781)
!1781 = distinct !DILocation(line: 785, column: 9, scope: !1749)
!1782 = !DILocation(line: 552, column: 5, scope: !1223, inlinedAt: !1770)
!1783 = !DILocation(line: 0, scope: !1217, inlinedAt: !1770)
!1784 = !DILocation(line: 0, scope: !1174, inlinedAt: !1781)
!1785 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1781)
!1786 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1781)
!1787 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1781)
!1788 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1781)
!1789 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1781)
!1790 = !DILocation(line: 786, column: 5, scope: !1749)
!1791 = !DILocation(line: 787, column: 1, scope: !1743)
!1792 = !DILocation(line: 787, column: 1, scope: !1743, atomGroup: 6, atomRank: 1)
!1793 = distinct !DISubprogram(name: "StgAmb_Update15", scope: !3, file: !3, line: 790, type: !4, scopeLine: 790, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1794, keyInstructions: true)
!1794 = !{!1795, !1796, !1799}
!1795 = !DILocalVariable(name: "amb", scope: !1793, file: !3, line: 791, type: !98)
!1796 = !DILocalVariable(name: "vol", scope: !1797, file: !3, line: 798, type: !15)
!1797 = distinct !DILexicalBlock(scope: !1798, file: !3, line: 797, column: 26)
!1798 = distinct !DILexicalBlock(scope: !1793, file: !3, line: 797, column: 9)
!1799 = !DILocalVariable(name: "pan", scope: !1797, file: !3, line: 799, type: !15)
!1800 = !DILocation(line: 0, scope: !1793)
!1801 = !DILocation(line: 793, column: 14, scope: !1802)
!1802 = distinct !DILexicalBlock(scope: !1793, file: !3, line: 793, column: 9)
!1803 = !DILocation(line: 793, column: 20, scope: !1802, atomGroup: 2, atomRank: 2)
!1804 = !DILocation(line: 793, column: 20, scope: !1802, atomGroup: 2, atomRank: 1)
!1805 = !DILocation(line: 794, column: 22, scope: !1806)
!1806 = distinct !DILexicalBlock(scope: !1802, file: !3, line: 793, column: 26)
!1807 = !DILocation(line: 794, column: 48, scope: !1806)
!1808 = !DILocation(line: 794, column: 53, scope: !1806, atomGroup: 3, atomRank: 2)
!1809 = !DILocation(line: 795, column: 5, scope: !1806)
!1810 = !DILocation(line: 796, column: 15, scope: !1793)
!1811 = !DILocation(line: 796, column: 15, scope: !1793, atomGroup: 4, atomRank: 2)
!1812 = !DILocation(line: 796, column: 15, scope: !1793, atomGroup: 4, atomRank: 1)
!1813 = !DILocation(line: 797, column: 20, scope: !1798, atomGroup: 5, atomRank: 2)
!1814 = !DILocation(line: 797, column: 20, scope: !1798, atomGroup: 5, atomRank: 1)
!1815 = !DILocation(line: 801, column: 22, scope: !1797)
!1816 = !DILocation(line: 801, column: 48, scope: !1797)
!1817 = !DILocation(line: 801, column: 53, scope: !1797, atomGroup: 6, atomRank: 2)
!1818 = !DILocation(line: 801, column: 20, scope: !1797, atomGroup: 6, atomRank: 1)
!1819 = !DILocation(line: 802, column: 15, scope: !1797, atomGroup: 7, atomRank: 2)
!1820 = !DILocation(line: 0, scope: !1797)
!1821 = !DILocation(line: 803, column: 15, scope: !1797, atomGroup: 8, atomRank: 2)
!1822 = !DILocation(line: 0, scope: !1189, inlinedAt: !1823)
!1823 = distinct !DILocation(line: 804, column: 9, scope: !1797)
!1824 = !DILocation(line: 541, column: 41, scope: !1189, inlinedAt: !1823)
!1825 = !DILocation(line: 541, column: 63, scope: !1189, inlinedAt: !1823)
!1826 = !DILocation(line: 541, column: 53, scope: !1189, inlinedAt: !1823)
!1827 = !DILocation(line: 541, column: 35, scope: !1189, inlinedAt: !1823)
!1828 = !DILocation(line: 541, column: 12, scope: !1189, inlinedAt: !1823, atomGroup: 1, atomRank: 2)
!1829 = !DILocation(line: 805, column: 5, scope: !1797)
!1830 = !DILocation(line: 0, scope: !1174, inlinedAt: !1831)
!1831 = distinct !DILocation(line: 806, column: 5, scope: !1793)
!1832 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1831)
!1833 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1831)
!1834 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1831)
!1835 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1831)
!1836 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1831)
!1837 = !DILocation(line: 807, column: 1, scope: !1793, atomGroup: 9, atomRank: 1)
!1838 = distinct !DISubprogram(name: "StgAmb_Update16", scope: !3, file: !3, line: 810, type: !4, scopeLine: 810, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1839 = !DILocation(line: 0, scope: !1174, inlinedAt: !1840)
!1840 = distinct !DILocation(line: 811, column: 5, scope: !1838)
!1841 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1840)
!1842 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1840)
!1843 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1840)
!1844 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1840)
!1845 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1840)
!1846 = !DILocation(line: 812, column: 1, scope: !1838, atomGroup: 1, atomRank: 1)
!1847 = distinct !DISubprogram(name: "StgAmb_Update17", scope: !3, file: !3, line: 815, type: !4, scopeLine: 815, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1848 = !DILocation(line: 0, scope: !1174, inlinedAt: !1849)
!1849 = distinct !DILocation(line: 816, column: 5, scope: !1847)
!1850 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1849)
!1851 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1849)
!1852 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1849)
!1853 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1849)
!1854 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1849)
!1855 = !DILocation(line: 817, column: 1, scope: !1847, atomGroup: 1, atomRank: 1)
!1856 = distinct !DISubprogram(name: "StgAmb_Update18", scope: !3, file: !3, line: 820, type: !4, scopeLine: 820, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1857 = !DILocation(line: 0, scope: !1174, inlinedAt: !1858)
!1858 = distinct !DILocation(line: 821, column: 5, scope: !1856)
!1859 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1858)
!1860 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1858)
!1861 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1858)
!1862 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1858)
!1863 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1858)
!1864 = !DILocation(line: 822, column: 1, scope: !1856, atomGroup: 1, atomRank: 1)
!1865 = distinct !DISubprogram(name: "StgAmb_Update19", scope: !3, file: !3, line: 825, type: !4, scopeLine: 825, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1866 = !DILocation(line: 0, scope: !1174, inlinedAt: !1867)
!1867 = distinct !DILocation(line: 826, column: 5, scope: !1865)
!1868 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1867)
!1869 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1867)
!1870 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1867)
!1871 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1867)
!1872 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1867)
!1873 = !DILocation(line: 827, column: 1, scope: !1865, atomGroup: 1, atomRank: 1)
!1874 = distinct !DISubprogram(name: "StgAmb_Update20", scope: !3, file: !3, line: 830, type: !4, scopeLine: 830, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1875 = !DILocation(line: 0, scope: !1174, inlinedAt: !1876)
!1876 = distinct !DILocation(line: 831, column: 5, scope: !1874)
!1877 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1876)
!1878 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1876)
!1879 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1876)
!1880 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1876)
!1881 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1876)
!1882 = !DILocation(line: 832, column: 1, scope: !1874, atomGroup: 1, atomRank: 1)
!1883 = distinct !DISubprogram(name: "StgAmb_Update21", scope: !3, file: !3, line: 835, type: !4, scopeLine: 835, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1884 = !DILocation(line: 0, scope: !1174, inlinedAt: !1885)
!1885 = distinct !DILocation(line: 836, column: 5, scope: !1883)
!1886 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1885)
!1887 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1885)
!1888 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1885)
!1889 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1885)
!1890 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1885)
!1891 = !DILocation(line: 837, column: 1, scope: !1883, atomGroup: 1, atomRank: 1)
!1892 = distinct !DISubprogram(name: "StgAmb_Update22", scope: !3, file: !3, line: 840, type: !4, scopeLine: 840, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1893 = !DILocation(line: 0, scope: !1174, inlinedAt: !1894)
!1894 = distinct !DILocation(line: 841, column: 5, scope: !1892)
!1895 = !DILocation(line: 536, column: 50, scope: !1174, inlinedAt: !1894)
!1896 = !DILocation(line: 536, column: 40, scope: !1174, inlinedAt: !1894)
!1897 = !DILocation(line: 536, column: 59, scope: !1174, inlinedAt: !1894)
!1898 = !DILocation(line: 536, column: 22, scope: !1174, inlinedAt: !1894)
!1899 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1894)
!1900 = !DILocation(line: 842, column: 1, scope: !1892, atomGroup: 1, atomRank: 1)
!1901 = distinct !DISubprogram(name: "StgAmb_Start", scope: !3, file: !3, line: 845, type: !4, scopeLine: 845, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1902, keyInstructions: true)
!1902 = !{!1903}
!1903 = !DILocalVariable(name: "id", scope: !1901, file: !3, line: 846, type: !15)
!1904 = !DILocation(line: 848, column: 5, scope: !1901)
!1905 = !DILocation(line: 849, column: 22, scope: !1901, atomGroup: 1, atomRank: 1)
!1906 = !DILocation(line: 850, column: 21, scope: !1901, atomGroup: 2, atomRank: 1)
!1907 = !DILocation(line: 415, column: 9, scope: !917, inlinedAt: !1908)
!1908 = distinct !DILocation(line: 851, column: 10, scope: !1901)
!1909 = !DILocation(line: 415, column: 19, scope: !917, inlinedAt: !1908, atomGroup: 1, atomRank: 2)
!1910 = !DILocation(line: 415, column: 19, scope: !917, inlinedAt: !1908, atomGroup: 1, atomRank: 1)
!1911 = !DILocation(line: 418, column: 9, scope: !921, inlinedAt: !1908)
!1912 = !DILocation(line: 418, column: 27, scope: !921, inlinedAt: !1908)
!1913 = !DILocation(line: 418, column: 33, scope: !921, inlinedAt: !1908)
!1914 = !DILocation(line: 418, column: 33, scope: !921, inlinedAt: !1908, atomGroup: 3, atomRank: 2)
!1915 = !DILocation(line: 418, column: 33, scope: !921, inlinedAt: !1908, atomGroup: 3, atomRank: 1)
!1916 = !DILocation(line: 421, column: 9, scope: !913, inlinedAt: !1908)
!1917 = !DILocation(line: 421, column: 20, scope: !913, inlinedAt: !1908)
!1918 = !DILocation(line: 421, column: 20, scope: !913, inlinedAt: !1908, atomGroup: 5, atomRank: 2)
!1919 = !DILocation(line: 0, scope: !913, inlinedAt: !1908)
!1920 = !DILocation(line: 422, column: 11, scope: !931, inlinedAt: !1908, atomGroup: 6, atomRank: 2)
!1921 = !DILocation(line: 422, column: 11, scope: !931, inlinedAt: !1908, atomGroup: 6, atomRank: 1)
!1922 = !DILocation(line: 425, column: 15, scope: !913, inlinedAt: !1908)
!1923 = !DILocation(line: 425, column: 21, scope: !913, inlinedAt: !1908, atomGroup: 8, atomRank: 2)
!1924 = !DILocation(line: 0, scope: !1901)
!1925 = !DILocation(line: 852, column: 5, scope: !1901, atomGroup: 4, atomRank: 1)
!1926 = !DILocation(line: 0, scope: !1927)
!1927 = distinct !DILexicalBlock(scope: !1901, file: !3, line: 852, column: 17)
!1928 = !DILocation(line: 931, column: 20, scope: !1901)
!1929 = !DILocation(line: 931, column: 5, scope: !1901)
!1930 = !DILocation(line: 0, scope: !1174, inlinedAt: !1931)
!1931 = distinct !DILocation(line: 932, column: 5, scope: !1901)
!1932 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1931)
!1933 = !DILocation(line: 933, column: 1, scope: !1901, atomGroup: 51, atomRank: 1)
!1934 = !DISubprogram(name: "memset", scope: !3, file: !3, line: 40, type: !1935, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1935 = !DISubroutineType(types: !1936)
!1936 = !{!406, !406, !15, !57}
!1937 = !DISubprogram(name: "MapBgm_Play", scope: !1188, file: !1188, line: 74, type: !1175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1938 = distinct !DISubprogram(name: "StgAmb_Stop", scope: !3, file: !3, line: 943, type: !4, scopeLine: 943, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1939 = !DILocation(line: 0, scope: !1174, inlinedAt: !1940)
!1940 = distinct !DILocation(line: 944, column: 5, scope: !1938)
!1941 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1940)
!1942 = !DILocation(line: 945, column: 5, scope: !1938)
!1943 = !DILocation(line: 946, column: 1, scope: !1938, atomGroup: 1, atomRank: 1)
!1944 = !DISubprogram(name: "MapBgm_Stop", scope: !1188, file: !1188, line: 75, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1945 = distinct !DISubprogram(name: "StgAmb_Term", scope: !3, file: !3, line: 949, type: !4, scopeLine: 949, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1946 = !DILocation(line: 950, column: 20, scope: !1945, atomGroup: 1, atomRank: 1)
!1947 = !DILocation(line: 0, scope: !1174, inlinedAt: !1948)
!1948 = distinct !DILocation(line: 951, column: 5, scope: !1945)
!1949 = !DILocation(line: 536, column: 5, scope: !1174, inlinedAt: !1948)
!1950 = !DILocation(line: 952, column: 5, scope: !1945)
!1951 = !DILocation(line: 953, column: 1, scope: !1945, atomGroup: 2, atomRank: 1)
!1952 = distinct !DISubprogram(name: "StgAmb_Init", scope: !3, file: !3, line: 956, type: !4, scopeLine: 956, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1953 = !DILocation(line: 957, column: 5, scope: !1952)
!1954 = !DILocation(line: 958, column: 1, scope: !1952, atomGroup: 1, atomRank: 1)
!1955 = distinct !DISubprogram(name: "StgAmb_SetBgmScale", scope: !3, file: !3, line: 961, type: !1956, scopeLine: 961, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1958, keyInstructions: true)
!1956 = !DISubroutineType(types: !1957)
!1957 = !{null, !43}
!1958 = !{!1959}
!1959 = !DILocalVariable(name: "scale", arg: 1, scope: !1955, file: !3, line: 961, type: !43)
!1960 = !DILocation(line: 0, scope: !1955)
!1961 = !DILocation(line: 962, column: 22, scope: !1955, atomGroup: 1, atomRank: 1)
!1962 = !DILocation(line: 963, column: 1, scope: !1955, atomGroup: 2, atomRank: 1)
!1963 = distinct !DISubprogram(name: "StgAmb_SetSeScale", scope: !3, file: !3, line: 966, type: !1956, scopeLine: 966, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1964, keyInstructions: true)
!1964 = !{!1965}
!1965 = !DILocalVariable(name: "scale", arg: 1, scope: !1963, file: !3, line: 966, type: !43)
!1966 = !DILocation(line: 0, scope: !1963)
!1967 = !DILocation(line: 967, column: 21, scope: !1963, atomGroup: 1, atomRank: 1)
!1968 = !DILocation(line: 968, column: 1, scope: !1963, atomGroup: 2, atomRank: 1)
!1969 = distinct !DISubprogram(name: "ScrXfade_AllocBuffers", scope: !3, file: !3, line: 971, type: !4, scopeLine: 971, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1970 = !DILocation(line: 972, column: 9, scope: !1971)
!1971 = distinct !DILexicalBlock(scope: !1969, file: !3, line: 972, column: 9)
!1972 = !DILocation(line: 972, column: 27, scope: !1971, atomGroup: 1, atomRank: 2)
!1973 = !DILocation(line: 972, column: 27, scope: !1971, atomGroup: 1, atomRank: 1)
!1974 = !DILocation(line: 973, column: 29, scope: !1975, atomGroup: 2, atomRank: 3)
!1975 = distinct !DILexicalBlock(scope: !1971, file: !3, line: 972, column: 33)
!1976 = !DILocation(line: 973, column: 29, scope: !1975, atomGroup: 2, atomRank: 2)
!1977 = !DILocation(line: 973, column: 9, scope: !1975)
!1978 = !DILocation(line: 973, column: 27, scope: !1975, atomGroup: 2, atomRank: 1)
!1979 = !DILocation(line: 974, column: 29, scope: !1975, atomGroup: 3, atomRank: 3)
!1980 = !DILocation(line: 974, column: 29, scope: !1975, atomGroup: 3, atomRank: 2)
!1981 = !DILocation(line: 974, column: 9, scope: !1975)
!1982 = !DILocation(line: 974, column: 27, scope: !1975, atomGroup: 3, atomRank: 1)
!1983 = !DILocation(line: 975, column: 5, scope: !1975)
!1984 = !DILocation(line: 976, column: 1, scope: !1969, atomGroup: 4, atomRank: 1)
!1985 = !DISubprogram(name: "Heap_Alloc", scope: !1986, file: !1986, line: 23, type: !1987, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1986 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!1987 = !DISubroutineType(types: !1988)
!1988 = !{!406, !15, !57, !15, !15}
!1989 = distinct !DISubprogram(name: "ScrXfade_FreeBuffers", scope: !3, file: !3, line: 979, type: !4, scopeLine: 979, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1990 = !DILocation(line: 980, column: 9, scope: !1991)
!1991 = distinct !DILexicalBlock(scope: !1989, file: !3, line: 980, column: 9)
!1992 = !DILocation(line: 980, column: 27, scope: !1991, atomGroup: 1, atomRank: 2)
!1993 = !DILocation(line: 980, column: 27, scope: !1991, atomGroup: 1, atomRank: 1)
!1994 = !DILocation(line: 981, column: 19, scope: !1995)
!1995 = distinct !DILexicalBlock(scope: !1991, file: !3, line: 980, column: 33)
!1996 = !DILocation(line: 981, column: 9, scope: !1995)
!1997 = !DILocation(line: 982, column: 19, scope: !1995)
!1998 = !DILocation(line: 982, column: 9, scope: !1995)
!1999 = !DILocation(line: 983, column: 9, scope: !1995)
!2000 = !DILocation(line: 983, column: 27, scope: !1995, atomGroup: 2, atomRank: 1)
!2001 = !DILocation(line: 984, column: 9, scope: !1995)
!2002 = !DILocation(line: 984, column: 27, scope: !1995, atomGroup: 3, atomRank: 1)
!2003 = !DILocation(line: 985, column: 5, scope: !1995)
!2004 = !DILocation(line: 986, column: 1, scope: !1989, atomGroup: 4, atomRank: 1)
!2005 = !DISubprogram(name: "Heap_Free", scope: !1986, file: !1986, line: 24, type: !2006, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2006 = !DISubroutineType(types: !2007)
!2007 = !{null, !406}
!2008 = distinct !DISubprogram(name: "ScrXfade_Capture", scope: !3, file: !3, line: 989, type: !4, scopeLine: 989, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2009, keyInstructions: true)
!2009 = !{!2010}
!2010 = !DILocalVariable(name: "fbp", scope: !2008, file: !3, line: 990, type: !15)
!2011 = distinct !DIAssignID()
!2012 = distinct !DIAssignID()
!2013 = !DILocation(line: 0, scope: !2008)
!2014 = !DILocation(line: 992, column: 16, scope: !2015)
!2015 = distinct !DILexicalBlock(scope: !2008, file: !3, line: 992, column: 9)
!2016 = !DILocation(line: 992, column: 22, scope: !2015)
!2017 = !DILocation(line: 992, column: 22, scope: !2015, atomGroup: 2, atomRank: 2)
!2018 = !DILocation(line: 995, column: 5, scope: !2008)
!2019 = !DILocation(line: 992, column: 9, scope: !2015, atomGroup: 2, atomRank: 1)
!2020 = !DILocalVariable(name: "si", scope: !2021, file: !3, line: 1002, type: !2061)
!2021 = distinct !DISubprogram(name: "ScrXfade_StoreHalf", scope: !3, file: !3, line: 1001, type: !2022, scopeLine: 1001, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2024, keyInstructions: true)
!2022 = !DISubroutineType(types: !2023)
!2023 = !{null, !849, !784, !784, !15}
!2024 = !{!2025, !2026, !2027, !2028, !2020, !2029, !2057, !2058, !2059, !2060}
!2025 = !DILocalVariable(name: "sbp", arg: 1, scope: !2021, file: !3, line: 1001, type: !849)
!2026 = !DILocalVariable(name: "w", arg: 2, scope: !2021, file: !3, line: 1001, type: !784)
!2027 = !DILocalVariable(name: "h", arg: 3, scope: !2021, file: !3, line: 1001, type: !784)
!2028 = !DILocalVariable(name: "index", arg: 4, scope: !2021, file: !3, line: 1001, type: !15)
!2029 = !DILocalVariable(name: "xf", scope: !2021, file: !3, line: 1003, type: !2030)
!2030 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2031, size: 32)
!2031 = !DIDerivedType(tag: DW_TAG_typedef, name: "ScrXfade", file: !100, line: 117, baseType: !2032)
!2032 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ScrXfade", file: !100, line: 110, size: 896, elements: !2033)
!2033 = !{!2034, !2036, !2037, !2044, !2045, !2046}
!2034 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !2032, file: !100, line: 111, baseType: !2035, size: 64)
!2035 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 64, elements: !28)
!2036 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !2032, file: !100, line: 112, baseType: !108, size: 64, offset: 64)
!2037 = !DIDerivedType(tag: DW_TAG_member, name: "chain", scope: !2032, file: !100, line: 113, baseType: !2038, size: 512, offset: 128)
!2038 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2039, size: 512, elements: !28)
!2039 = !DIDerivedType(tag: DW_TAG_typedef, name: "ScrXfadeChain", file: !100, line: 106, baseType: !2040)
!2040 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ScrXfadeChain", file: !100, line: 103, size: 256, elements: !2041)
!2041 = !{!2042, !2043}
!2042 = !DIDerivedType(tag: DW_TAG_member, name: "ref", scope: !2040, file: !100, line: 104, baseType: !74, size: 128)
!2043 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !2040, file: !100, line: 105, baseType: !74, size: 128, offset: 128)
!2044 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !2032, file: !100, line: 114, baseType: !15, size: 32, offset: 640)
!2045 = !DIDerivedType(tag: DW_TAG_member, name: "request", scope: !2032, file: !100, line: 115, baseType: !15, size: 32, offset: 672)
!2046 = !DIDerivedType(tag: DW_TAG_member, name: "ramp", scope: !2032, file: !100, line: 116, baseType: !2047, size: 192, offset: 704)
!2047 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !2048, line: 37, baseType: !2049)
!2048 = !DIFile(filename: "include/sys/ramp.h", directory: "/src")
!2049 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !2048, line: 30, size: 192, elements: !2050)
!2050 = !{!2051, !2052, !2053, !2054, !2055, !2056}
!2051 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2049, file: !2048, line: 31, baseType: !15, size: 32)
!2052 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !2049, file: !2048, line: 32, baseType: !15, size: 32, offset: 32)
!2053 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !2049, file: !2048, line: 33, baseType: !43, size: 32, offset: 64)
!2054 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !2049, file: !2048, line: 34, baseType: !43, size: 32, offset: 96)
!2055 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !2049, file: !2048, line: 35, baseType: !43, size: 32, offset: 128)
!2056 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !2049, file: !2048, line: 36, baseType: !43, size: 32, offset: 160)
!2057 = !DILocalVariable(name: "p", scope: !2021, file: !3, line: 1004, type: !40)
!2058 = !DILocalVariable(name: "e", scope: !2021, file: !3, line: 1005, type: !55)
!2059 = !DILocalVariable(name: "tag", scope: !2021, file: !3, line: 1006, type: !56)
!2060 = !DILocalVariable(name: "qwc", scope: !2021, file: !3, line: 1007, type: !15)
!2061 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 896, elements: !2062)
!2062 = !{!2063}
!2063 = !DISubrange(count: 112)
!2064 = !DILocation(line: 0, scope: !2021, inlinedAt: !2065)
!2065 = distinct !DILocation(line: 996, column: 5, scope: !2008)
!2066 = !DILocation(line: 1002, column: 5, scope: !2021, inlinedAt: !2065)
!2067 = !DILocation(line: 1003, column: 36, scope: !2021, inlinedAt: !2065, atomGroup: 1, atomRank: 2)
!2068 = !DILocation(line: 1004, column: 30, scope: !2021, inlinedAt: !2065, atomGroup: 2, atomRank: 2)
!2069 = !DILocation(line: 1006, column: 58, scope: !2021, inlinedAt: !2065, atomGroup: 4, atomRank: 2)
!2070 = !DILocation(line: 1009, column: 5, scope: !2021, inlinedAt: !2065)
!2071 = !DILocation(line: 1010, column: 5, scope: !2021, inlinedAt: !2065)
!2072 = !DILocation(line: 1011, column: 53, scope: !2021, inlinedAt: !2065)
!2073 = !DILocation(line: 1011, column: 29, scope: !2021, inlinedAt: !2065)
!2074 = !DILocation(line: 1011, column: 5, scope: !2021, inlinedAt: !2065)
!2075 = !DILocation(line: 1012, column: 5, scope: !2021, inlinedAt: !2065)
!2076 = !DILocation(line: 1013, column: 5, scope: !2021, inlinedAt: !2065)
!2077 = !DILocation(line: 1015, column: 12, scope: !2021, inlinedAt: !2065, atomGroup: 6, atomRank: 1)
!2078 = !DILocation(line: 1016, column: 14, scope: !2021, inlinedAt: !2065, atomGroup: 7, atomRank: 2)
!2079 = !DILocation(line: 1016, column: 5, scope: !2021, inlinedAt: !2065)
!2080 = !DILocation(line: 1016, column: 12, scope: !2021, inlinedAt: !2065, atomGroup: 7, atomRank: 1)
!2081 = !DILocation(line: 1017, column: 5, scope: !2021, inlinedAt: !2065)
!2082 = !DILocation(line: 1017, column: 12, scope: !2021, inlinedAt: !2065, atomGroup: 8, atomRank: 1)
!2083 = !DILocation(line: 1018, column: 5, scope: !2021, inlinedAt: !2065)
!2084 = !DILocation(line: 1018, column: 12, scope: !2021, inlinedAt: !2065, atomGroup: 9, atomRank: 1)
!2085 = !DILocation(line: 1019, column: 37, scope: !2021, inlinedAt: !2065, atomGroup: 10, atomRank: 2)
!2086 = !DILocation(line: 1020, column: 12, scope: !2021, inlinedAt: !2065, atomGroup: 11, atomRank: 1)
!2087 = !DILocation(line: 1021, column: 5, scope: !2021, inlinedAt: !2065)
!2088 = !DILocation(line: 1021, column: 12, scope: !2021, inlinedAt: !2065, atomGroup: 12, atomRank: 1)
!2089 = !DILocation(line: 1022, column: 5, scope: !2021, inlinedAt: !2065)
!2090 = !DILocation(line: 1022, column: 12, scope: !2021, inlinedAt: !2065, atomGroup: 13, atomRank: 1)
!2091 = !DILocation(line: 1023, column: 5, scope: !2021, inlinedAt: !2065)
!2092 = !DILocation(line: 1023, column: 12, scope: !2021, inlinedAt: !2065, atomGroup: 14, atomRank: 1)
!2093 = !DILocation(line: 1024, column: 5, scope: !2021, inlinedAt: !2065)
!2094 = !DILocation(line: 1024, column: 35, scope: !2021, inlinedAt: !2065, atomGroup: 15, atomRank: 1)
!2095 = !DILocation(line: 1025, column: 35, scope: !2021, inlinedAt: !2065, atomGroup: 16, atomRank: 1)
!2096 = !DILocation(line: 1026, column: 5, scope: !2021, inlinedAt: !2065)
!2097 = !DILocation(line: 1026, column: 35, scope: !2021, inlinedAt: !2065, atomGroup: 17, atomRank: 1)
!2098 = !DILocation(line: 1027, column: 5, scope: !2021, inlinedAt: !2065)
!2099 = !DILocation(line: 1027, column: 35, scope: !2021, inlinedAt: !2065, atomGroup: 18, atomRank: 1)
!2100 = !DILocation(line: 1028, column: 7, scope: !2021, inlinedAt: !2065, atomGroup: 19, atomRank: 2)
!2101 = !DILocation(line: 1029, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 20, atomRank: 1)
!2102 = !DILocation(line: 1030, column: 5, scope: !2021, inlinedAt: !2065)
!2103 = !DILocation(line: 1030, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 21, atomRank: 1)
!2104 = !DILocation(line: 1031, column: 7, scope: !2021, inlinedAt: !2065, atomGroup: 22, atomRank: 2)
!2105 = !DILocation(line: 1032, column: 5, scope: !2021, inlinedAt: !2065)
!2106 = !DILocation(line: 1032, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 23, atomRank: 1)
!2107 = !DILocation(line: 1033, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 24, atomRank: 1)
!2108 = !DILocation(line: 1034, column: 7, scope: !2021, inlinedAt: !2065, atomGroup: 25, atomRank: 2)
!2109 = !DILocation(line: 1035, column: 5, scope: !2021, inlinedAt: !2065)
!2110 = !DILocation(line: 1035, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 26, atomRank: 1)
!2111 = !DILocation(line: 1036, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 27, atomRank: 1)
!2112 = !DILocation(line: 1037, column: 7, scope: !2021, inlinedAt: !2065, atomGroup: 28, atomRank: 2)
!2113 = !DILocation(line: 1038, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 29, atomRank: 1)
!2114 = !DILocation(line: 1039, column: 5, scope: !2021, inlinedAt: !2065)
!2115 = !DILocation(line: 1039, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 30, atomRank: 1)
!2116 = !DILocation(line: 1040, column: 7, scope: !2021, inlinedAt: !2065, atomGroup: 31, atomRank: 2)
!2117 = !DILocation(line: 1041, column: 5, scope: !2021, inlinedAt: !2065)
!2118 = !DILocation(line: 1041, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 32, atomRank: 1)
!2119 = !DILocation(line: 1042, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 33, atomRank: 1)
!2120 = !DILocation(line: 1043, column: 7, scope: !2021, inlinedAt: !2065, atomGroup: 34, atomRank: 2)
!2121 = !DILocation(line: 1044, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 35, atomRank: 1)
!2122 = !DILocation(line: 1045, column: 5, scope: !2021, inlinedAt: !2065)
!2123 = !DILocation(line: 1045, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 36, atomRank: 1)
!2124 = !DILocation(line: 1047, column: 7, scope: !2021, inlinedAt: !2065, atomGroup: 38, atomRank: 2)
!2125 = !DILocation(line: 1048, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 39, atomRank: 1)
!2126 = !DILocation(line: 1049, column: 5, scope: !2021, inlinedAt: !2065)
!2127 = !DILocation(line: 1049, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 40, atomRank: 1)
!2128 = !DILocation(line: 1050, column: 7, scope: !2021, inlinedAt: !2065, atomGroup: 41, atomRank: 2)
!2129 = !DILocation(line: 1051, column: 5, scope: !2021, inlinedAt: !2065)
!2130 = !DILocation(line: 1051, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 42, atomRank: 1)
!2131 = !DILocation(line: 1052, column: 10, scope: !2021, inlinedAt: !2065, atomGroup: 43, atomRank: 1)
!2132 = !DILocation(line: 1053, column: 1, scope: !2021, inlinedAt: !2065)
!2133 = !DILocation(line: 997, column: 24, scope: !2008)
!2134 = !DILocation(line: 0, scope: !2021, inlinedAt: !2135)
!2135 = distinct !DILocation(line: 997, column: 5, scope: !2008)
!2136 = !DILocation(line: 1002, column: 5, scope: !2021, inlinedAt: !2135)
!2137 = !DILocation(line: 1003, column: 36, scope: !2021, inlinedAt: !2135, atomGroup: 1, atomRank: 2)
!2138 = !DILocation(line: 1004, column: 30, scope: !2021, inlinedAt: !2135)
!2139 = !DILocation(line: 1004, column: 30, scope: !2021, inlinedAt: !2135, atomGroup: 2, atomRank: 2)
!2140 = !DILocation(line: 1006, column: 58, scope: !2021, inlinedAt: !2135, atomGroup: 4, atomRank: 2)
!2141 = !DILocation(line: 1009, column: 5, scope: !2021, inlinedAt: !2135)
!2142 = !DILocation(line: 1010, column: 5, scope: !2021, inlinedAt: !2135)
!2143 = !DILocation(line: 1011, column: 53, scope: !2021, inlinedAt: !2135)
!2144 = !DILocation(line: 1011, column: 29, scope: !2021, inlinedAt: !2135)
!2145 = !DILocation(line: 1011, column: 5, scope: !2021, inlinedAt: !2135)
!2146 = !DILocation(line: 1012, column: 5, scope: !2021, inlinedAt: !2135)
!2147 = !DILocation(line: 1013, column: 5, scope: !2021, inlinedAt: !2135)
!2148 = !DILocation(line: 1015, column: 12, scope: !2021, inlinedAt: !2135, atomGroup: 6, atomRank: 1)
!2149 = !DILocation(line: 1016, column: 14, scope: !2021, inlinedAt: !2135, atomGroup: 7, atomRank: 2)
!2150 = !DILocation(line: 1016, column: 5, scope: !2021, inlinedAt: !2135)
!2151 = !DILocation(line: 1016, column: 12, scope: !2021, inlinedAt: !2135, atomGroup: 7, atomRank: 1)
!2152 = !DILocation(line: 1017, column: 5, scope: !2021, inlinedAt: !2135)
!2153 = !DILocation(line: 1017, column: 12, scope: !2021, inlinedAt: !2135, atomGroup: 8, atomRank: 1)
!2154 = !DILocation(line: 1018, column: 5, scope: !2021, inlinedAt: !2135)
!2155 = !DILocation(line: 1018, column: 12, scope: !2021, inlinedAt: !2135, atomGroup: 9, atomRank: 1)
!2156 = !DILocation(line: 1019, column: 37, scope: !2021, inlinedAt: !2135, atomGroup: 10, atomRank: 2)
!2157 = !DILocation(line: 1020, column: 12, scope: !2021, inlinedAt: !2135, atomGroup: 11, atomRank: 1)
!2158 = !DILocation(line: 1021, column: 5, scope: !2021, inlinedAt: !2135)
!2159 = !DILocation(line: 1021, column: 12, scope: !2021, inlinedAt: !2135, atomGroup: 12, atomRank: 1)
!2160 = !DILocation(line: 1022, column: 5, scope: !2021, inlinedAt: !2135)
!2161 = !DILocation(line: 1022, column: 12, scope: !2021, inlinedAt: !2135, atomGroup: 13, atomRank: 1)
!2162 = !DILocation(line: 1023, column: 5, scope: !2021, inlinedAt: !2135)
!2163 = !DILocation(line: 1023, column: 12, scope: !2021, inlinedAt: !2135, atomGroup: 14, atomRank: 1)
!2164 = !DILocation(line: 1024, column: 5, scope: !2021, inlinedAt: !2135)
!2165 = !DILocation(line: 1024, column: 35, scope: !2021, inlinedAt: !2135, atomGroup: 15, atomRank: 1)
!2166 = !DILocation(line: 1025, column: 35, scope: !2021, inlinedAt: !2135, atomGroup: 16, atomRank: 1)
!2167 = !DILocation(line: 1026, column: 5, scope: !2021, inlinedAt: !2135)
!2168 = !DILocation(line: 1026, column: 35, scope: !2021, inlinedAt: !2135, atomGroup: 17, atomRank: 1)
!2169 = !DILocation(line: 1027, column: 5, scope: !2021, inlinedAt: !2135)
!2170 = !DILocation(line: 1027, column: 35, scope: !2021, inlinedAt: !2135, atomGroup: 18, atomRank: 1)
!2171 = !DILocation(line: 1028, column: 7, scope: !2021, inlinedAt: !2135, atomGroup: 19, atomRank: 2)
!2172 = !DILocation(line: 1029, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 20, atomRank: 1)
!2173 = !DILocation(line: 1030, column: 5, scope: !2021, inlinedAt: !2135)
!2174 = !DILocation(line: 1030, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 21, atomRank: 1)
!2175 = !DILocation(line: 1031, column: 7, scope: !2021, inlinedAt: !2135, atomGroup: 22, atomRank: 2)
!2176 = !DILocation(line: 1032, column: 5, scope: !2021, inlinedAt: !2135)
!2177 = !DILocation(line: 1032, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 23, atomRank: 1)
!2178 = !DILocation(line: 1033, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 24, atomRank: 1)
!2179 = !DILocation(line: 1034, column: 7, scope: !2021, inlinedAt: !2135, atomGroup: 25, atomRank: 2)
!2180 = !DILocation(line: 1035, column: 5, scope: !2021, inlinedAt: !2135)
!2181 = !DILocation(line: 1035, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 26, atomRank: 1)
!2182 = !DILocation(line: 1036, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 27, atomRank: 1)
!2183 = !DILocation(line: 1037, column: 7, scope: !2021, inlinedAt: !2135, atomGroup: 28, atomRank: 2)
!2184 = !DILocation(line: 1038, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 29, atomRank: 1)
!2185 = !DILocation(line: 1039, column: 5, scope: !2021, inlinedAt: !2135)
!2186 = !DILocation(line: 1039, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 30, atomRank: 1)
!2187 = !DILocation(line: 1040, column: 7, scope: !2021, inlinedAt: !2135, atomGroup: 31, atomRank: 2)
!2188 = !DILocation(line: 1041, column: 5, scope: !2021, inlinedAt: !2135)
!2189 = !DILocation(line: 1041, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 32, atomRank: 1)
!2190 = !DILocation(line: 1042, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 33, atomRank: 1)
!2191 = !DILocation(line: 1043, column: 7, scope: !2021, inlinedAt: !2135, atomGroup: 34, atomRank: 2)
!2192 = !DILocation(line: 1044, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 35, atomRank: 1)
!2193 = !DILocation(line: 1045, column: 5, scope: !2021, inlinedAt: !2135)
!2194 = !DILocation(line: 1045, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 36, atomRank: 1)
!2195 = !DILocation(line: 1047, column: 7, scope: !2021, inlinedAt: !2135, atomGroup: 38, atomRank: 2)
!2196 = !DILocation(line: 1048, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 39, atomRank: 1)
!2197 = !DILocation(line: 1049, column: 5, scope: !2021, inlinedAt: !2135)
!2198 = !DILocation(line: 1049, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 40, atomRank: 1)
!2199 = !DILocation(line: 1050, column: 7, scope: !2021, inlinedAt: !2135, atomGroup: 41, atomRank: 2)
!2200 = !DILocation(line: 1051, column: 5, scope: !2021, inlinedAt: !2135)
!2201 = !DILocation(line: 1051, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 42, atomRank: 1)
!2202 = !DILocation(line: 1052, column: 10, scope: !2021, inlinedAt: !2135, atomGroup: 43, atomRank: 1)
!2203 = !DILocation(line: 1053, column: 1, scope: !2021, inlinedAt: !2135)
!2204 = !DILocation(line: 998, column: 1, scope: !2008, atomGroup: 4, atomRank: 1)
!2205 = !DISubprogram(name: "sceGsSyncPath", scope: !2206, file: !2206, line: 110, type: !2207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2206 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!2207 = !DISubroutineType(types: !2208)
!2208 = !{!15, !15, !784}
!2209 = distinct !DIAssignID()
!2210 = !DILocation(line: 0, scope: !2021)
!2211 = !DILocation(line: 1002, column: 5, scope: !2021)
!2212 = !DILocation(line: 1003, column: 36, scope: !2021, atomGroup: 1, atomRank: 2)
!2213 = !DILocation(line: 1004, column: 30, scope: !2021)
!2214 = !DILocation(line: 1004, column: 30, scope: !2021, atomGroup: 2, atomRank: 2)
!2215 = !DILocation(line: 1005, column: 62, scope: !2021)
!2216 = !DILocation(line: 1005, column: 54, scope: !2021, atomGroup: 3, atomRank: 2)
!2217 = !DILocation(line: 1006, column: 58, scope: !2021, atomGroup: 4, atomRank: 2)
!2218 = !DILocation(line: 1009, column: 36, scope: !2021)
!2219 = !DILocation(line: 1009, column: 38, scope: !2021)
!2220 = !DILocation(line: 1009, column: 5, scope: !2021)
!2221 = !DILocation(line: 1010, column: 5, scope: !2021)
!2222 = !DILocation(line: 1011, column: 53, scope: !2021)
!2223 = !DILocation(line: 1011, column: 29, scope: !2021)
!2224 = !DILocation(line: 1011, column: 5, scope: !2021)
!2225 = !DILocation(line: 1012, column: 5, scope: !2021)
!2226 = !DILocation(line: 1013, column: 5, scope: !2021)
!2227 = !DILocation(line: 1014, column: 15, scope: !2021)
!2228 = !DILocation(line: 1014, column: 13, scope: !2021)
!2229 = !DILocation(line: 1014, column: 17, scope: !2021)
!2230 = !DILocation(line: 1014, column: 21, scope: !2021, atomGroup: 5, atomRank: 2)
!2231 = !DILocation(line: 1015, column: 24, scope: !2021, atomGroup: 6, atomRank: 2)
!2232 = !DILocation(line: 1015, column: 12, scope: !2021, atomGroup: 6, atomRank: 1)
!2233 = !DILocation(line: 1016, column: 14, scope: !2021, atomGroup: 7, atomRank: 2)
!2234 = !DILocation(line: 1016, column: 5, scope: !2021)
!2235 = !DILocation(line: 1016, column: 12, scope: !2021, atomGroup: 7, atomRank: 1)
!2236 = !DILocation(line: 1017, column: 5, scope: !2021)
!2237 = !DILocation(line: 1017, column: 12, scope: !2021, atomGroup: 8, atomRank: 1)
!2238 = !DILocation(line: 1018, column: 5, scope: !2021)
!2239 = !DILocation(line: 1018, column: 12, scope: !2021, atomGroup: 9, atomRank: 1)
!2240 = !DILocation(line: 1019, column: 37, scope: !2021, atomGroup: 10, atomRank: 2)
!2241 = !DILocation(line: 1020, column: 12, scope: !2021, atomGroup: 11, atomRank: 1)
!2242 = !DILocation(line: 1021, column: 5, scope: !2021)
!2243 = !DILocation(line: 1021, column: 12, scope: !2021, atomGroup: 12, atomRank: 1)
!2244 = !DILocation(line: 1022, column: 5, scope: !2021)
!2245 = !DILocation(line: 1022, column: 12, scope: !2021, atomGroup: 13, atomRank: 1)
!2246 = !DILocation(line: 1023, column: 5, scope: !2021)
!2247 = !DILocation(line: 1023, column: 12, scope: !2021, atomGroup: 14, atomRank: 1)
!2248 = !DILocation(line: 1024, column: 47, scope: !2021, atomGroup: 15, atomRank: 2)
!2249 = !DILocation(line: 1024, column: 5, scope: !2021)
!2250 = !DILocation(line: 1024, column: 35, scope: !2021, atomGroup: 15, atomRank: 1)
!2251 = !DILocation(line: 1025, column: 35, scope: !2021, atomGroup: 16, atomRank: 1)
!2252 = !DILocation(line: 1026, column: 5, scope: !2021)
!2253 = !DILocation(line: 1026, column: 35, scope: !2021, atomGroup: 17, atomRank: 1)
!2254 = !DILocation(line: 1027, column: 5, scope: !2021)
!2255 = !DILocation(line: 1027, column: 35, scope: !2021, atomGroup: 18, atomRank: 1)
!2256 = !DILocation(line: 1028, column: 7, scope: !2021, atomGroup: 19, atomRank: 2)
!2257 = !DILocation(line: 1029, column: 10, scope: !2021, atomGroup: 20, atomRank: 1)
!2258 = !DILocation(line: 1030, column: 5, scope: !2021)
!2259 = !DILocation(line: 1030, column: 10, scope: !2021, atomGroup: 21, atomRank: 1)
!2260 = !DILocation(line: 1031, column: 7, scope: !2021, atomGroup: 22, atomRank: 2)
!2261 = !DILocation(line: 1032, column: 5, scope: !2021)
!2262 = !DILocation(line: 1032, column: 10, scope: !2021, atomGroup: 23, atomRank: 1)
!2263 = !DILocation(line: 1033, column: 10, scope: !2021, atomGroup: 24, atomRank: 1)
!2264 = !DILocation(line: 1034, column: 7, scope: !2021, atomGroup: 25, atomRank: 2)
!2265 = !DILocation(line: 1035, column: 5, scope: !2021)
!2266 = !DILocation(line: 1035, column: 10, scope: !2021, atomGroup: 26, atomRank: 1)
!2267 = !DILocation(line: 1036, column: 10, scope: !2021, atomGroup: 27, atomRank: 1)
!2268 = !DILocation(line: 1037, column: 7, scope: !2021, atomGroup: 28, atomRank: 2)
!2269 = !DILocation(line: 1038, column: 12, scope: !2021)
!2270 = !DILocation(line: 1038, column: 22, scope: !2021)
!2271 = !DILocation(line: 1038, column: 29, scope: !2021)
!2272 = !DILocation(line: 1038, column: 19, scope: !2021, atomGroup: 29, atomRank: 2)
!2273 = !DILocation(line: 1038, column: 10, scope: !2021, atomGroup: 29, atomRank: 1)
!2274 = !DILocation(line: 1039, column: 5, scope: !2021)
!2275 = !DILocation(line: 1039, column: 10, scope: !2021, atomGroup: 30, atomRank: 1)
!2276 = !DILocation(line: 1040, column: 7, scope: !2021, atomGroup: 31, atomRank: 2)
!2277 = !DILocation(line: 1041, column: 5, scope: !2021)
!2278 = !DILocation(line: 1041, column: 10, scope: !2021, atomGroup: 32, atomRank: 1)
!2279 = !DILocation(line: 1042, column: 10, scope: !2021, atomGroup: 33, atomRank: 1)
!2280 = !DILocation(line: 1043, column: 7, scope: !2021, atomGroup: 34, atomRank: 2)
!2281 = !DILocation(line: 1044, column: 12, scope: !2021)
!2282 = !DILocation(line: 1044, column: 37, scope: !2021, atomGroup: 35, atomRank: 2)
!2283 = !DILocation(line: 1044, column: 10, scope: !2021, atomGroup: 35, atomRank: 1)
!2284 = !DILocation(line: 1045, column: 5, scope: !2021)
!2285 = !DILocation(line: 1045, column: 10, scope: !2021, atomGroup: 36, atomRank: 1)
!2286 = !DILocation(line: 1047, column: 7, scope: !2021, atomGroup: 38, atomRank: 2)
!2287 = !DILocation(line: 1048, column: 10, scope: !2021, atomGroup: 39, atomRank: 1)
!2288 = !DILocation(line: 1049, column: 5, scope: !2021)
!2289 = !DILocation(line: 1049, column: 10, scope: !2021, atomGroup: 40, atomRank: 1)
!2290 = !DILocation(line: 1050, column: 7, scope: !2021, atomGroup: 41, atomRank: 2)
!2291 = !DILocation(line: 1051, column: 5, scope: !2021)
!2292 = !DILocation(line: 1051, column: 10, scope: !2021, atomGroup: 42, atomRank: 1)
!2293 = !DILocation(line: 1052, column: 10, scope: !2021, atomGroup: 43, atomRank: 1)
!2294 = !DILocation(line: 1053, column: 1, scope: !2021)
!2295 = !DILocation(line: 1053, column: 1, scope: !2021, atomGroup: 44, atomRank: 1)
!2296 = !DISubprogram(name: "sceGsSetDefStoreImage", scope: !3, file: !3, line: 46, type: !2297, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2297 = !DISubroutineType(types: !2298)
!2298 = !{!15, !406, !849, !849, !849, !849, !849, !849, !849}
!2299 = !DISubprogram(name: "FlushCache", scope: !3, file: !3, line: 48, type: !1175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2300 = !DISubprogram(name: "sceGsExecStoreImage", scope: !3, file: !3, line: 47, type: !2301, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2301 = !DISubroutineType(types: !2302)
!2302 = !{!15, !406, !406}
!2303 = !DISubprogram(name: "Dbg_AfterStoreImage", scope: !2304, file: !2304, line: 15, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2304 = !DIFile(filename: "include/sys/debug.h", directory: "/src")
!2305 = distinct !DISubprogram(name: "ScrXfade_Draw", scope: !3, file: !3, line: 1056, type: !2306, scopeLine: 1056, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2308, keyInstructions: true)
!2306 = !DISubroutineType(types: !2307)
!2307 = !{null, !15, !15, !36}
!2308 = !{!2309, !2310, !2311, !2312, !2313, !2314, !2315, !2316, !2317}
!2309 = !DILocalVariable(name: "unused", arg: 1, scope: !2305, file: !3, line: 1056, type: !15)
!2310 = !DILocalVariable(name: "tbp", arg: 2, scope: !2305, file: !3, line: 1056, type: !15)
!2311 = !DILocalVariable(name: "alpha", arg: 3, scope: !2305, file: !3, line: 1056, type: !36)
!2312 = !DILocalVariable(name: "p", scope: !2305, file: !3, line: 1057, type: !40)
!2313 = !DILocalVariable(name: "i", scope: !2305, file: !3, line: 1058, type: !15)
!2314 = !DILocalVariable(name: "dbp", scope: !2305, file: !3, line: 1059, type: !15)
!2315 = !DILocalVariable(name: "bw", scope: !2305, file: !3, line: 1060, type: !15)
!2316 = !DILocalVariable(name: "w", scope: !2305, file: !3, line: 1061, type: !15)
!2317 = !DILocalVariable(name: "h", scope: !2305, file: !3, line: 1061, type: !15)
!2318 = distinct !DIAssignID()
!2319 = !DILocation(line: 0, scope: !2305)
!2320 = !DILocation(line: 1057, column: 5, scope: !2305)
!2321 = !DILocation(line: 1077, column: 33, scope: !2322)
!2322 = distinct !DILexicalBlock(scope: !2323, file: !3, line: 1068, column: 29)
!2323 = distinct !DILexicalBlock(scope: !2305, file: !3, line: 1068, column: 5)
!2324 = !DILocation(line: 1077, column: 42, scope: !2322)
!2325 = !DILocation(line: 1077, column: 67, scope: !2322, atomGroup: 13, atomRank: 2)
!2326 = !DILocation(line: 1077, column: 9, scope: !2322)
!2327 = !DILocation(line: 1077, column: 30, scope: !2322, atomGroup: 13, atomRank: 1)
!2328 = !DILocation(line: 1078, column: 22, scope: !2322)
!2329 = !DILocation(line: 1078, column: 33, scope: !2322)
!2330 = !DILocation(line: 1078, column: 21, scope: !2322)
!2331 = !DILocation(line: 1078, column: 9, scope: !2322)
!2332 = !DILocation(line: 1077, column: 67, scope: !2322, atomGroup: 106, atomRank: 2)
!2333 = !DILocation(line: 1077, column: 30, scope: !2322, atomGroup: 106, atomRank: 1)
!2334 = !DILocation(line: 1080, column: 9, scope: !2305, atomGroup: 16, atomRank: 3)
!2335 = !DILocation(line: 1080, column: 9, scope: !2305, atomGroup: 16, atomRank: 2)
!2336 = !DILocation(line: 1080, column: 7, scope: !2305, atomGroup: 16, atomRank: 1)
!2337 = distinct !DIAssignID()
!2338 = !DILocation(line: 1081, column: 5, scope: !2305)
!2339 = !DILocation(line: 1082, column: 5, scope: !2305)
!2340 = !DILocation(line: 1082, column: 10, scope: !2305, atomGroup: 17, atomRank: 1)
!2341 = !DILocation(line: 1083, column: 5, scope: !2305)
!2342 = !DILocation(line: 1083, column: 10, scope: !2305, atomGroup: 18, atomRank: 1)
!2343 = !DILocation(line: 1084, column: 7, scope: !2305, atomGroup: 19, atomRank: 2)
!2344 = distinct !DIAssignID()
!2345 = !DILocation(line: 1085, column: 10, scope: !2305, atomGroup: 20, atomRank: 1)
!2346 = !DILocation(line: 1086, column: 5, scope: !2305)
!2347 = !DILocation(line: 1086, column: 10, scope: !2305, atomGroup: 21, atomRank: 1)
!2348 = !DILocation(line: 1087, column: 7, scope: !2305, atomGroup: 22, atomRank: 2)
!2349 = distinct !DIAssignID()
!2350 = !DILocation(line: 1088, column: 10, scope: !2305, atomGroup: 23, atomRank: 1)
!2351 = !DILocation(line: 1089, column: 5, scope: !2305)
!2352 = !DILocation(line: 1089, column: 10, scope: !2305, atomGroup: 24, atomRank: 1)
!2353 = !DILocation(line: 1090, column: 7, scope: !2305, atomGroup: 25, atomRank: 2)
!2354 = distinct !DIAssignID()
!2355 = !DILocation(line: 1091, column: 10, scope: !2305, atomGroup: 26, atomRank: 1)
!2356 = !DILocation(line: 1092, column: 5, scope: !2305)
!2357 = !DILocation(line: 1092, column: 10, scope: !2305, atomGroup: 27, atomRank: 1)
!2358 = !DILocation(line: 1093, column: 7, scope: !2305, atomGroup: 28, atomRank: 2)
!2359 = distinct !DIAssignID()
!2360 = !DILocation(line: 1094, column: 10, scope: !2305, atomGroup: 29, atomRank: 1)
!2361 = !DILocation(line: 1095, column: 5, scope: !2305)
!2362 = !DILocation(line: 1095, column: 10, scope: !2305, atomGroup: 30, atomRank: 1)
!2363 = !DILocation(line: 1096, column: 7, scope: !2305, atomGroup: 31, atomRank: 2)
!2364 = distinct !DIAssignID()
!2365 = !DILocation(line: 1097, column: 26, scope: !2305)
!2366 = !DILocation(line: 1097, column: 44, scope: !2305, atomGroup: 32, atomRank: 2)
!2367 = !DILocation(line: 1097, column: 10, scope: !2305, atomGroup: 32, atomRank: 1)
!2368 = !DILocation(line: 1098, column: 5, scope: !2305)
!2369 = !DILocation(line: 1098, column: 10, scope: !2305, atomGroup: 33, atomRank: 1)
!2370 = !DILocation(line: 1099, column: 7, scope: !2305, atomGroup: 34, atomRank: 2)
!2371 = !DILocation(line: 1099, column: 7, scope: !2305, atomGroup: 34, atomRank: 1)
!2372 = distinct !DIAssignID()
!2373 = !DILocation(line: 1100, column: 123, scope: !2305)
!2374 = !DILocation(line: 1100, column: 129, scope: !2305)
!2375 = !DILocation(line: 1100, column: 136, scope: !2305)
!2376 = !DILocation(line: 1100, column: 5, scope: !2305)
!2377 = !DILocation(line: 1101, column: 19, scope: !2305)
!2378 = !DILocation(line: 1101, column: 5, scope: !2305)
!2379 = !DILocation(line: 1102, column: 1, scope: !2305)
!2380 = !DILocation(line: 1102, column: 1, scope: !2305, atomGroup: 35, atomRank: 1)
!2381 = !DISubprogram(name: "Dma_AddData", scope: !62, file: !62, line: 120, type: !2382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2382 = !DISubroutineType(types: !2383)
!2383 = !{null, !406, !15}
!2384 = !DISubprogram(name: "Dma_BeginDirect", scope: !62, file: !62, line: 125, type: !2385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2385 = !DISubroutineType(types: !2386)
!2386 = !{!2387}
!2387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!2388 = !DISubprogram(name: "Gfx_PutDefaultEnv", scope: !2206, file: !2206, line: 122, type: !2389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2389 = !DISubroutineType(types: !2390)
!2390 = !{null, !2391}
!2391 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!2392 = !DISubprogram(name: "Dma_PutTexStrips", scope: !62, file: !62, line: 159, type: !2393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2393 = !DISubroutineType(types: !2394)
!2394 = !{null, !2391, !15, !15, !15, !15, !15, !15, !15, !15, !15, !15, !15, !15, !57, !15}
!2395 = !DISubprogram(name: "Dma_EndDirect", scope: !62, file: !62, line: 126, type: !2396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2396 = !DISubroutineType(types: !2397)
!2397 = !{null, !2387}
!2398 = distinct !DISubprogram(name: "ScrXfade_Init", scope: !3, file: !3, line: 1105, type: !4, scopeLine: 1105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!2399 = !DILocation(line: 1106, column: 17, scope: !2398, atomGroup: 1, atomRank: 3)
!2400 = !DILocation(line: 1106, column: 17, scope: !2398, atomGroup: 1, atomRank: 2)
!2401 = !DILocation(line: 1106, column: 15, scope: !2398, atomGroup: 1, atomRank: 1)
!2402 = !DILocation(line: 1107, column: 5, scope: !2398)
!2403 = !DILocation(line: 1122, column: 5, scope: !2404, inlinedAt: !2405)
!2404 = distinct !DISubprogram(name: "ScrXfade_Reset", scope: !3, file: !3, line: 1121, type: !4, scopeLine: 1121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!2405 = distinct !DILocation(line: 1108, column: 5, scope: !2398)
!2406 = !DILocation(line: 1122, column: 16, scope: !2404, inlinedAt: !2405)
!2407 = !DILocation(line: 1122, column: 22, scope: !2404, inlinedAt: !2405, atomGroup: 1, atomRank: 1)
!2408 = !DILocation(line: 1123, column: 5, scope: !2404, inlinedAt: !2405)
!2409 = !DILocation(line: 1123, column: 16, scope: !2404, inlinedAt: !2405)
!2410 = !DILocation(line: 1123, column: 24, scope: !2404, inlinedAt: !2405, atomGroup: 2, atomRank: 1)
!2411 = !DILocation(line: 1124, column: 16, scope: !2404, inlinedAt: !2405)
!2412 = !DILocation(line: 1124, column: 27, scope: !2404, inlinedAt: !2405)
!2413 = !DILocation(line: 1124, column: 15, scope: !2404, inlinedAt: !2405)
!2414 = !DILocation(line: 1124, column: 5, scope: !2404, inlinedAt: !2405)
!2415 = !DILocation(line: 980, column: 9, scope: !1991, inlinedAt: !2416)
!2416 = distinct !DILocation(line: 1125, column: 5, scope: !2404, inlinedAt: !2405)
!2417 = !DILocation(line: 980, column: 27, scope: !1991, inlinedAt: !2416, atomGroup: 1, atomRank: 2)
!2418 = !DILocation(line: 980, column: 27, scope: !1991, inlinedAt: !2416, atomGroup: 1, atomRank: 1)
!2419 = !DILocation(line: 981, column: 19, scope: !1995, inlinedAt: !2416)
!2420 = !DILocation(line: 981, column: 9, scope: !1995, inlinedAt: !2416)
!2421 = !DILocation(line: 982, column: 19, scope: !1995, inlinedAt: !2416)
!2422 = !DILocation(line: 982, column: 9, scope: !1995, inlinedAt: !2416)
!2423 = !DILocation(line: 983, column: 9, scope: !1995, inlinedAt: !2416)
!2424 = !DILocation(line: 983, column: 27, scope: !1995, inlinedAt: !2416, atomGroup: 2, atomRank: 1)
!2425 = !DILocation(line: 984, column: 9, scope: !1995, inlinedAt: !2416)
!2426 = !DILocation(line: 984, column: 27, scope: !1995, inlinedAt: !2416, atomGroup: 3, atomRank: 1)
!2427 = !DILocation(line: 985, column: 5, scope: !1995, inlinedAt: !2416)
!2428 = !DILocation(line: 1109, column: 1, scope: !2398, atomGroup: 2, atomRank: 1)
!2429 = !DILocation(line: 1122, column: 5, scope: !2404)
!2430 = !DILocation(line: 1122, column: 16, scope: !2404)
!2431 = !DILocation(line: 1122, column: 22, scope: !2404, atomGroup: 1, atomRank: 1)
!2432 = !DILocation(line: 1123, column: 5, scope: !2404)
!2433 = !DILocation(line: 1123, column: 16, scope: !2404)
!2434 = !DILocation(line: 1123, column: 24, scope: !2404, atomGroup: 2, atomRank: 1)
!2435 = !DILocation(line: 1124, column: 16, scope: !2404)
!2436 = !DILocation(line: 1124, column: 27, scope: !2404)
!2437 = !DILocation(line: 1124, column: 15, scope: !2404)
!2438 = !DILocation(line: 1124, column: 5, scope: !2404)
!2439 = !DILocation(line: 980, column: 9, scope: !1991, inlinedAt: !2440)
!2440 = distinct !DILocation(line: 1125, column: 5, scope: !2404)
!2441 = !DILocation(line: 980, column: 27, scope: !1991, inlinedAt: !2440, atomGroup: 1, atomRank: 2)
!2442 = !DILocation(line: 980, column: 27, scope: !1991, inlinedAt: !2440, atomGroup: 1, atomRank: 1)
!2443 = !DILocation(line: 981, column: 19, scope: !1995, inlinedAt: !2440)
!2444 = !DILocation(line: 981, column: 9, scope: !1995, inlinedAt: !2440)
!2445 = !DILocation(line: 982, column: 19, scope: !1995, inlinedAt: !2440)
!2446 = !DILocation(line: 982, column: 9, scope: !1995, inlinedAt: !2440)
!2447 = !DILocation(line: 983, column: 9, scope: !1995, inlinedAt: !2440)
!2448 = !DILocation(line: 983, column: 27, scope: !1995, inlinedAt: !2440, atomGroup: 2, atomRank: 1)
!2449 = !DILocation(line: 984, column: 9, scope: !1995, inlinedAt: !2440)
!2450 = !DILocation(line: 984, column: 27, scope: !1995, inlinedAt: !2440, atomGroup: 3, atomRank: 1)
!2451 = !DILocation(line: 985, column: 5, scope: !1995, inlinedAt: !2440)
!2452 = !DILocation(line: 1126, column: 1, scope: !2404, atomGroup: 3, atomRank: 1)
!2453 = distinct !DISubprogram(name: "ScrXfade_Term", scope: !3, file: !3, line: 1112, type: !4, scopeLine: 1112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!2454 = !DILocation(line: 1113, column: 9, scope: !2455)
!2455 = distinct !DILexicalBlock(scope: !2453, file: !3, line: 1113, column: 9)
!2456 = !DILocation(line: 1113, column: 19, scope: !2455, atomGroup: 1, atomRank: 2)
!2457 = !DILocation(line: 1113, column: 19, scope: !2455, atomGroup: 1, atomRank: 1)
!2458 = !DILocation(line: 980, column: 9, scope: !1991, inlinedAt: !2459)
!2459 = distinct !DILocation(line: 1114, column: 9, scope: !2460)
!2460 = distinct !DILexicalBlock(scope: !2455, file: !3, line: 1113, column: 25)
!2461 = !DILocation(line: 980, column: 27, scope: !1991, inlinedAt: !2459, atomGroup: 1, atomRank: 2)
!2462 = !DILocation(line: 980, column: 27, scope: !1991, inlinedAt: !2459, atomGroup: 1, atomRank: 1)
!2463 = !DILocation(line: 981, column: 19, scope: !1995, inlinedAt: !2459)
!2464 = !DILocation(line: 981, column: 9, scope: !1995, inlinedAt: !2459)
!2465 = !DILocation(line: 982, column: 19, scope: !1995, inlinedAt: !2459)
!2466 = !DILocation(line: 982, column: 9, scope: !1995, inlinedAt: !2459)
!2467 = !DILocation(line: 983, column: 9, scope: !1995, inlinedAt: !2459)
!2468 = !DILocation(line: 983, column: 27, scope: !1995, inlinedAt: !2459, atomGroup: 2, atomRank: 1)
!2469 = !DILocation(line: 984, column: 9, scope: !1995, inlinedAt: !2459)
!2470 = !DILocation(line: 984, column: 27, scope: !1995, inlinedAt: !2459, atomGroup: 3, atomRank: 1)
!2471 = !DILocation(line: 1115, column: 19, scope: !2460)
!2472 = !DILocation(line: 985, column: 5, scope: !1995, inlinedAt: !2459)
!2473 = !DILocation(line: 1115, column: 9, scope: !2460)
!2474 = !DILocation(line: 1116, column: 19, scope: !2460, atomGroup: 2, atomRank: 1)
!2475 = !DILocation(line: 1117, column: 5, scope: !2460)
!2476 = !DILocation(line: 1118, column: 1, scope: !2453, atomGroup: 3, atomRank: 1)
!2477 = !DISubprogram(name: "Ramp_Stop", scope: !2048, file: !2048, line: 39, type: !2478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2478 = !DISubroutineType(types: !2479)
!2479 = !{null, !2480}
!2480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2047, size: 64)
!2481 = distinct !DISubprogram(name: "ScrXfade_Update", scope: !3, file: !3, line: 1129, type: !4, scopeLine: 1129, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!2482 = !DILocation(line: 1130, column: 11, scope: !2483)
!2483 = distinct !DILexicalBlock(scope: !2481, file: !3, line: 1130, column: 9)
!2484 = !DILocation(line: 1130, column: 29, scope: !2483)
!2485 = !DILocation(line: 1130, column: 35, scope: !2483)
!2486 = !DILocation(line: 1130, column: 35, scope: !2483, atomGroup: 1, atomRank: 2)
!2487 = !DILocation(line: 1130, column: 9, scope: !2483, atomGroup: 1, atomRank: 1)
!2488 = !DILocation(line: 1131, column: 24, scope: !2489)
!2489 = distinct !DILexicalBlock(scope: !2490, file: !3, line: 1131, column: 13)
!2490 = distinct !DILexicalBlock(scope: !2483, file: !3, line: 1130, column: 45)
!2491 = !DILocation(line: 1131, column: 35, scope: !2489)
!2492 = !DILocation(line: 1131, column: 23, scope: !2489)
!2493 = !DILocation(line: 1131, column: 13, scope: !2489)
!2494 = !DILocation(line: 1131, column: 13, scope: !2489, atomGroup: 2, atomRank: 2)
!2495 = !DILocation(line: 0, scope: !2489)
!2496 = !DILocation(line: 1131, column: 13, scope: !2489, atomGroup: 2, atomRank: 1)
!2497 = !DILocation(line: 1132, column: 24, scope: !2498)
!2498 = distinct !DILexicalBlock(scope: !2489, file: !3, line: 1131, column: 42)
!2499 = !DILocation(line: 1132, column: 30, scope: !2498, atomGroup: 3, atomRank: 1)
!2500 = !DILocation(line: 1133, column: 13, scope: !2498)
!2501 = !DILocation(line: 1133, column: 24, scope: !2498)
!2502 = !DILocation(line: 1133, column: 32, scope: !2498, atomGroup: 4, atomRank: 1)
!2503 = !DILocation(line: 980, column: 9, scope: !1991, inlinedAt: !2504)
!2504 = distinct !DILocation(line: 1134, column: 13, scope: !2498)
!2505 = !DILocation(line: 980, column: 27, scope: !1991, inlinedAt: !2504, atomGroup: 1, atomRank: 2)
!2506 = !DILocation(line: 980, column: 27, scope: !1991, inlinedAt: !2504, atomGroup: 1, atomRank: 1)
!2507 = !DILocation(line: 981, column: 19, scope: !1995, inlinedAt: !2504)
!2508 = !DILocation(line: 981, column: 9, scope: !1995, inlinedAt: !2504)
!2509 = !DILocation(line: 982, column: 19, scope: !1995, inlinedAt: !2504)
!2510 = !DILocation(line: 982, column: 9, scope: !1995, inlinedAt: !2504)
!2511 = !DILocation(line: 983, column: 9, scope: !1995, inlinedAt: !2504)
!2512 = !DILocation(line: 983, column: 27, scope: !1995, inlinedAt: !2504, atomGroup: 2, atomRank: 1)
!2513 = !DILocation(line: 984, column: 9, scope: !1995, inlinedAt: !2504)
!2514 = !DILocation(line: 984, column: 27, scope: !1995, inlinedAt: !2504, atomGroup: 3, atomRank: 1)
!2515 = !DILocation(line: 985, column: 5, scope: !1995, inlinedAt: !2504)
!2516 = !DILocation(line: 1136, column: 64, scope: !2517)
!2517 = distinct !DILexicalBlock(scope: !2489, file: !3, line: 1135, column: 16)
!2518 = !DILocation(line: 1136, column: 70, scope: !2517)
!2519 = !DILocation(line: 1136, column: 46, scope: !2517, atomGroup: 5, atomRank: 3)
!2520 = !DILocation(line: 1136, column: 32, scope: !2517, atomGroup: 5, atomRank: 2)
!2521 = !DILocation(line: 1136, column: 24, scope: !2517)
!2522 = !DILocation(line: 1136, column: 30, scope: !2517, atomGroup: 5, atomRank: 1)
!2523 = !DILocation(line: 1139, column: 9, scope: !2524)
!2524 = distinct !DILexicalBlock(scope: !2481, file: !3, line: 1139, column: 9)
!2525 = !DILocation(line: 1139, column: 20, scope: !2524)
!2526 = !DILocation(line: 1139, column: 26, scope: !2524, atomGroup: 6, atomRank: 2)
!2527 = !DILocation(line: 1139, column: 26, scope: !2524, atomGroup: 6, atomRank: 1)
!2528 = !DILocation(line: 1140, column: 34, scope: !2529)
!2529 = distinct !DILexicalBlock(scope: !2524, file: !3, line: 1139, column: 32)
!2530 = !DILocation(line: 1140, column: 9, scope: !2529)
!2531 = !DILocation(line: 1141, column: 5, scope: !2529)
!2532 = !DILocation(line: 1142, column: 1, scope: !2481, atomGroup: 7, atomRank: 1)
!2533 = !DISubprogram(name: "Ramp_Step", scope: !2048, file: !2048, line: 41, type: !2534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2534 = !DISubroutineType(types: !2535)
!2535 = !{!15, !2480}
!2536 = distinct !DISubprogram(name: "ScrXfade_PostDraw", scope: !3, file: !3, line: 1145, type: !4, scopeLine: 1145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!2537 = !DILocation(line: 1146, column: 9, scope: !2538)
!2538 = distinct !DILexicalBlock(scope: !2536, file: !3, line: 1146, column: 9)
!2539 = !DILocation(line: 1146, column: 20, scope: !2538)
!2540 = !DILocation(line: 1146, column: 28, scope: !2538, atomGroup: 1, atomRank: 2)
!2541 = !DILocation(line: 1146, column: 28, scope: !2538, atomGroup: 1, atomRank: 1)
!2542 = !DILocation(line: 972, column: 9, scope: !1971, inlinedAt: !2543)
!2543 = distinct !DILocation(line: 1147, column: 9, scope: !2544)
!2544 = distinct !DILexicalBlock(scope: !2538, file: !3, line: 1146, column: 34)
!2545 = !DILocation(line: 972, column: 27, scope: !1971, inlinedAt: !2543, atomGroup: 1, atomRank: 2)
!2546 = !DILocation(line: 972, column: 27, scope: !1971, inlinedAt: !2543, atomGroup: 1, atomRank: 1)
!2547 = !DILocation(line: 973, column: 29, scope: !1975, inlinedAt: !2543, atomGroup: 2, atomRank: 3)
!2548 = !DILocation(line: 973, column: 29, scope: !1975, inlinedAt: !2543, atomGroup: 2, atomRank: 2)
!2549 = !DILocation(line: 973, column: 9, scope: !1975, inlinedAt: !2543)
!2550 = !DILocation(line: 973, column: 27, scope: !1975, inlinedAt: !2543, atomGroup: 2, atomRank: 1)
!2551 = !DILocation(line: 974, column: 29, scope: !1975, inlinedAt: !2543, atomGroup: 3, atomRank: 3)
!2552 = !DILocation(line: 974, column: 29, scope: !1975, inlinedAt: !2543, atomGroup: 3, atomRank: 2)
!2553 = !DILocation(line: 974, column: 9, scope: !1975, inlinedAt: !2543)
!2554 = !DILocation(line: 974, column: 27, scope: !1975, inlinedAt: !2543, atomGroup: 3, atomRank: 1)
!2555 = !DILocation(line: 975, column: 5, scope: !1975, inlinedAt: !2543)
!2556 = !DILocation(line: 1148, column: 9, scope: !2544)
!2557 = !DILocation(line: 1149, column: 9, scope: !2544)
!2558 = !DILocation(line: 1149, column: 20, scope: !2544)
!2559 = !DILocation(line: 1149, column: 28, scope: !2544, atomGroup: 2, atomRank: 1)
!2560 = !DILocation(line: 1150, column: 5, scope: !2544)
!2561 = !DILocation(line: 1151, column: 1, scope: !2536, atomGroup: 3, atomRank: 1)
!2562 = distinct !DISubprogram(name: "ScrXfade_Start", scope: !3, file: !3, line: 1154, type: !2563, scopeLine: 1154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2565, keyInstructions: true)
!2563 = !DISubroutineType(types: !2564)
!2564 = !{null, !15, !43}
!2565 = !{!2566, !2567}
!2566 = !DILocalVariable(name: "request", arg: 1, scope: !2562, file: !3, line: 1154, type: !15)
!2567 = !DILocalVariable(name: "seconds", arg: 2, scope: !2562, file: !3, line: 1154, type: !43)
!2568 = !DILocation(line: 0, scope: !2562)
!2569 = !DILocation(line: 1155, column: 17, scope: !2562)
!2570 = !DILocation(line: 1155, column: 28, scope: !2562)
!2571 = !DILocation(line: 1155, column: 16, scope: !2562)
!2572 = !DILocation(line: 1155, column: 5, scope: !2562)
!2573 = !DILocation(line: 1156, column: 5, scope: !2562)
!2574 = !DILocation(line: 1156, column: 16, scope: !2562)
!2575 = !DILocation(line: 1156, column: 24, scope: !2562, atomGroup: 1, atomRank: 1)
!2576 = !DILocation(line: 1157, column: 1, scope: !2562, atomGroup: 2, atomRank: 1)
!2577 = !DISubprogram(name: "Ramp_Start", scope: !2048, file: !2048, line: 40, type: !2578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2578 = !DISubroutineType(types: !2579)
!2579 = !{null, !2480, !43, !43, !43}
!2580 = distinct !DISubprogram(name: "ScrXfade_RequestCapture", scope: !3, file: !3, line: 1160, type: !4, scopeLine: 1160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!2581 = !DILocation(line: 1161, column: 5, scope: !2580)
!2582 = !DILocation(line: 1161, column: 16, scope: !2580)
!2583 = !DILocation(line: 1161, column: 24, scope: !2580, atomGroup: 1, atomRank: 1)
!2584 = !DILocation(line: 1162, column: 1, scope: !2580, atomGroup: 2, atomRank: 1)
!2585 = distinct !DISubprogram(name: "ScrXfade_IsActive", scope: !3, file: !3, line: 1165, type: !371, scopeLine: 1165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!2586 = !DILocation(line: 1166, column: 12, scope: !2585)
!2587 = !DILocation(line: 1166, column: 23, scope: !2585)
!2588 = !DILocation(line: 1166, column: 29, scope: !2585, atomGroup: 1, atomRank: 3)
!2589 = !DILocation(line: 1166, column: 29, scope: !2585, atomGroup: 1, atomRank: 2)
!2590 = !DILocation(line: 1166, column: 5, scope: !2585, atomGroup: 1, atomRank: 1)
!2591 = distinct !DISubprogram(name: "ScrWarp_BeginPacket", scope: !3, file: !3, line: 1171, type: !2592, scopeLine: 1171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2595, keyInstructions: true)
!2592 = !DISubroutineType(types: !2593)
!2593 = !{null, !2594, !15, !15, !15, !15, !15, !15}
!2594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!2595 = !{!2596, !2597, !2598, !2599, !2600, !2601, !2602}
!2596 = !DILocalVariable(name: "pp", arg: 1, scope: !2591, file: !3, line: 1171, type: !2594)
!2597 = !DILocalVariable(name: "x0", arg: 2, scope: !2591, file: !3, line: 1171, type: !15)
!2598 = !DILocalVariable(name: "x1", arg: 3, scope: !2591, file: !3, line: 1171, type: !15)
!2599 = !DILocalVariable(name: "w", arg: 4, scope: !2591, file: !3, line: 1171, type: !15)
!2600 = !DILocalVariable(name: "h", arg: 5, scope: !2591, file: !3, line: 1171, type: !15)
!2601 = !DILocalVariable(name: "tw", arg: 6, scope: !2591, file: !3, line: 1171, type: !15)
!2602 = !DILocalVariable(name: "th", arg: 7, scope: !2591, file: !3, line: 1171, type: !15)
!2603 = !DILocation(line: 0, scope: !2591)
!2604 = !DILocation(line: 1172, column: 11, scope: !2591, atomGroup: 1, atomRank: 3)
!2605 = !DILocation(line: 1172, column: 11, scope: !2591, atomGroup: 1, atomRank: 2)
!2606 = !DILocation(line: 1172, column: 9, scope: !2591, atomGroup: 1, atomRank: 1)
!2607 = !DILocation(line: 1173, column: 5, scope: !2591)
!2608 = !DILocation(line: 1174, column: 6, scope: !2591)
!2609 = !DILocation(line: 1174, column: 14, scope: !2591, atomGroup: 2, atomRank: 1)
!2610 = !DILocation(line: 1175, column: 6, scope: !2591)
!2611 = !DILocation(line: 1175, column: 5, scope: !2591)
!2612 = !DILocation(line: 1175, column: 14, scope: !2591, atomGroup: 3, atomRank: 1)
!2613 = !DILocation(line: 1176, column: 9, scope: !2591)
!2614 = !DILocation(line: 1176, column: 9, scope: !2591, atomGroup: 4, atomRank: 2)
!2615 = !DILocation(line: 1176, column: 9, scope: !2591, atomGroup: 4, atomRank: 1)
!2616 = !DILocation(line: 1177, column: 14, scope: !2591, atomGroup: 5, atomRank: 1)
!2617 = !DILocation(line: 1178, column: 6, scope: !2591)
!2618 = !DILocation(line: 1178, column: 5, scope: !2591)
!2619 = !DILocation(line: 1178, column: 14, scope: !2591, atomGroup: 6, atomRank: 1)
!2620 = !DILocation(line: 1179, column: 9, scope: !2591)
!2621 = !DILocation(line: 1179, column: 9, scope: !2591, atomGroup: 7, atomRank: 2)
!2622 = !DILocation(line: 1179, column: 9, scope: !2591, atomGroup: 7, atomRank: 1)
!2623 = !DILocation(line: 1180, column: 38, scope: !2591)
!2624 = !DILocation(line: 1180, column: 29, scope: !2591)
!2625 = !DILocation(line: 1180, column: 43, scope: !2591)
!2626 = !DILocation(line: 1180, column: 81, scope: !2591)
!2627 = !DILocation(line: 1180, column: 72, scope: !2591)
!2628 = !DILocation(line: 1180, column: 86, scope: !2591)
!2629 = !DILocation(line: 1180, column: 69, scope: !2591, atomGroup: 8, atomRank: 2)
!2630 = !DILocation(line: 1180, column: 14, scope: !2591, atomGroup: 8, atomRank: 1)
!2631 = !DILocation(line: 1181, column: 6, scope: !2591)
!2632 = !DILocation(line: 1181, column: 5, scope: !2591)
!2633 = !DILocation(line: 1181, column: 14, scope: !2591, atomGroup: 9, atomRank: 1)
!2634 = !DILocation(line: 1182, column: 9, scope: !2591)
!2635 = !DILocation(line: 1182, column: 9, scope: !2591, atomGroup: 10, atomRank: 2)
!2636 = !DILocation(line: 1182, column: 9, scope: !2591, atomGroup: 10, atomRank: 1)
!2637 = !DILocation(line: 1183, column: 14, scope: !2591, atomGroup: 11, atomRank: 1)
!2638 = !DILocation(line: 1184, column: 6, scope: !2591)
!2639 = !DILocation(line: 1184, column: 5, scope: !2591)
!2640 = !DILocation(line: 1184, column: 14, scope: !2591, atomGroup: 12, atomRank: 1)
!2641 = !DILocation(line: 1185, column: 9, scope: !2591)
!2642 = !DILocation(line: 1185, column: 9, scope: !2591, atomGroup: 13, atomRank: 2)
!2643 = !DILocation(line: 1185, column: 9, scope: !2591, atomGroup: 13, atomRank: 1)
!2644 = !DILocation(line: 1186, column: 14, scope: !2591, atomGroup: 14, atomRank: 1)
!2645 = !DILocation(line: 1187, column: 6, scope: !2591)
!2646 = !DILocation(line: 1187, column: 5, scope: !2591)
!2647 = !DILocation(line: 1187, column: 14, scope: !2591, atomGroup: 15, atomRank: 1)
!2648 = !DILocation(line: 1188, column: 9, scope: !2591)
!2649 = !DILocation(line: 1188, column: 9, scope: !2591, atomGroup: 16, atomRank: 2)
!2650 = !DILocation(line: 1188, column: 9, scope: !2591, atomGroup: 16, atomRank: 1)
!2651 = !DILocation(line: 1189, column: 47, scope: !2591)
!2652 = !DILocation(line: 1189, column: 57, scope: !2591)
!2653 = !DILocation(line: 1189, column: 75, scope: !2591)
!2654 = !DILocation(line: 1189, column: 66, scope: !2591)
!2655 = !DILocation(line: 1189, column: 80, scope: !2591)
!2656 = !DILocation(line: 1189, column: 117, scope: !2591)
!2657 = !DILocation(line: 1189, column: 109, scope: !2591)
!2658 = !DILocation(line: 1189, column: 122, scope: !2591)
!2659 = !DILocation(line: 1189, column: 106, scope: !2591, atomGroup: 17, atomRank: 2)
!2660 = !DILocation(line: 1189, column: 14, scope: !2591, atomGroup: 17, atomRank: 1)
!2661 = !DILocation(line: 1190, column: 6, scope: !2591)
!2662 = !DILocation(line: 1190, column: 5, scope: !2591)
!2663 = !DILocation(line: 1190, column: 14, scope: !2591, atomGroup: 18, atomRank: 1)
!2664 = !DILocation(line: 1191, column: 9, scope: !2591)
!2665 = !DILocation(line: 1191, column: 9, scope: !2591, atomGroup: 19, atomRank: 2)
!2666 = !DILocation(line: 1191, column: 9, scope: !2591, atomGroup: 19, atomRank: 1)
!2667 = !DILocation(line: 1192, column: 14, scope: !2591, atomGroup: 20, atomRank: 1)
!2668 = !DILocation(line: 1193, column: 6, scope: !2591)
!2669 = !DILocation(line: 1193, column: 5, scope: !2591)
!2670 = !DILocation(line: 1193, column: 14, scope: !2591, atomGroup: 21, atomRank: 1)
!2671 = !DILocation(line: 1194, column: 9, scope: !2591)
!2672 = !DILocation(line: 1194, column: 9, scope: !2591, atomGroup: 22, atomRank: 2)
!2673 = !DILocation(line: 1194, column: 9, scope: !2591, atomGroup: 22, atomRank: 1)
!2674 = !DILocation(line: 1195, column: 23, scope: !2591)
!2675 = !DILocation(line: 1195, column: 29, scope: !2591)
!2676 = !DILocation(line: 1195, column: 16, scope: !2591)
!2677 = !DILocation(line: 1195, column: 16, scope: !2591, atomGroup: 23, atomRank: 2)
!2678 = !DILocation(line: 1195, column: 14, scope: !2591, atomGroup: 23, atomRank: 1)
!2679 = !DILocation(line: 1196, column: 6, scope: !2591)
!2680 = !DILocation(line: 1196, column: 5, scope: !2591)
!2681 = !DILocation(line: 1196, column: 14, scope: !2591, atomGroup: 24, atomRank: 1)
!2682 = !DILocation(line: 1197, column: 9, scope: !2591)
!2683 = !DILocation(line: 1197, column: 9, scope: !2591, atomGroup: 25, atomRank: 2)
!2684 = !DILocation(line: 1197, column: 9, scope: !2591, atomGroup: 25, atomRank: 1)
!2685 = !DILocation(line: 1198, column: 99, scope: !2591)
!2686 = !DILocation(line: 1198, column: 5, scope: !2591)
!2687 = !DILocation(line: 1199, column: 6, scope: !2591)
!2688 = !DILocation(line: 1199, column: 14, scope: !2591, atomGroup: 26, atomRank: 1)
!2689 = !DILocation(line: 1200, column: 6, scope: !2591)
!2690 = !DILocation(line: 1200, column: 5, scope: !2591)
!2691 = !DILocation(line: 1200, column: 14, scope: !2591, atomGroup: 27, atomRank: 1)
!2692 = !DILocation(line: 1201, column: 9, scope: !2591)
!2693 = !DILocation(line: 1201, column: 9, scope: !2591, atomGroup: 28, atomRank: 2)
!2694 = !DILocation(line: 1201, column: 9, scope: !2591, atomGroup: 28, atomRank: 1)
!2695 = !DILocation(line: 1202, column: 23, scope: !2591)
!2696 = !DILocation(line: 1202, column: 29, scope: !2591)
!2697 = !DILocation(line: 1202, column: 16, scope: !2591)
!2698 = !DILocation(line: 1202, column: 16, scope: !2591, atomGroup: 29, atomRank: 3)
!2699 = !DILocation(line: 1202, column: 14, scope: !2591, atomGroup: 29, atomRank: 1)
!2700 = !DILocation(line: 1203, column: 6, scope: !2591)
!2701 = !DILocation(line: 1203, column: 5, scope: !2591)
!2702 = !DILocation(line: 1203, column: 14, scope: !2591, atomGroup: 30, atomRank: 1)
!2703 = !DILocation(line: 1204, column: 9, scope: !2591)
!2704 = !DILocation(line: 1204, column: 9, scope: !2591, atomGroup: 31, atomRank: 2)
!2705 = !DILocation(line: 1204, column: 9, scope: !2591, atomGroup: 31, atomRank: 1)
!2706 = !DILocation(line: 1205, column: 44, scope: !2591)
!2707 = !DILocation(line: 1205, column: 86, scope: !2591)
!2708 = !DILocation(line: 1205, column: 70, scope: !2591, atomGroup: 32, atomRank: 2)
!2709 = !DILocation(line: 1205, column: 14, scope: !2591, atomGroup: 32, atomRank: 1)
!2710 = !DILocation(line: 1206, column: 6, scope: !2591)
!2711 = !DILocation(line: 1206, column: 5, scope: !2591)
!2712 = !DILocation(line: 1206, column: 14, scope: !2591, atomGroup: 33, atomRank: 1)
!2713 = !DILocation(line: 1207, column: 9, scope: !2591)
!2714 = !DILocation(line: 1207, column: 9, scope: !2591, atomGroup: 34, atomRank: 2)
!2715 = !DILocation(line: 1207, column: 9, scope: !2591, atomGroup: 34, atomRank: 1)
!2716 = !DILocation(line: 1208, column: 79, scope: !2591)
!2717 = !DILocation(line: 1208, column: 122, scope: !2591)
!2718 = !DILocation(line: 1208, column: 105, scope: !2591, atomGroup: 35, atomRank: 2)
!2719 = !DILocation(line: 1208, column: 14, scope: !2591, atomGroup: 35, atomRank: 1)
!2720 = !DILocation(line: 1209, column: 6, scope: !2591)
!2721 = !DILocation(line: 1209, column: 5, scope: !2591)
!2722 = !DILocation(line: 1209, column: 14, scope: !2591, atomGroup: 36, atomRank: 1)
!2723 = !DILocation(line: 1210, column: 9, scope: !2591)
!2724 = !DILocation(line: 1210, column: 9, scope: !2591, atomGroup: 37, atomRank: 2)
!2725 = !DILocation(line: 1210, column: 9, scope: !2591, atomGroup: 37, atomRank: 1)
!2726 = !DILocation(line: 1211, column: 14, scope: !2591, atomGroup: 38, atomRank: 1)
!2727 = !DILocation(line: 1212, column: 6, scope: !2591)
!2728 = !DILocation(line: 1212, column: 5, scope: !2591)
!2729 = !DILocation(line: 1212, column: 14, scope: !2591, atomGroup: 39, atomRank: 1)
!2730 = !DILocation(line: 1213, column: 9, scope: !2591)
!2731 = !DILocation(line: 1213, column: 9, scope: !2591, atomGroup: 40, atomRank: 2)
!2732 = !DILocation(line: 1213, column: 9, scope: !2591, atomGroup: 40, atomRank: 1)
!2733 = !DILocation(line: 1214, column: 1, scope: !2591, atomGroup: 41, atomRank: 1)
!2734 = distinct !DISubprogram(name: "ScrWarp_EndPacket", scope: !3, file: !3, line: 1217, type: !2735, scopeLine: 1217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2737, keyInstructions: true)
!2735 = !DISubroutineType(types: !2736)
!2736 = !{null, !2594}
!2737 = !{!2738}
!2738 = !DILocalVariable(name: "pp", arg: 1, scope: !2734, file: !3, line: 1217, type: !2594)
!2739 = !DILocation(line: 0, scope: !2734)
!2740 = !DILocation(line: 1218, column: 20, scope: !2734)
!2741 = !DILocation(line: 1218, column: 19, scope: !2734)
!2742 = !DILocation(line: 1218, column: 5, scope: !2734)
!2743 = !DILocation(line: 1219, column: 1, scope: !2734, atomGroup: 1, atomRank: 1)
!2744 = distinct !DISubprogram(name: "ScrWarp_BeginStrip", scope: !3, file: !3, line: 1222, type: !2745, scopeLine: 1222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2747, keyInstructions: true)
!2745 = !DISubroutineType(types: !2746)
!2746 = !{null, !2594, !15}
!2747 = !{!2748, !2749}
!2748 = !DILocalVariable(name: "pp", arg: 1, scope: !2744, file: !3, line: 1222, type: !2594)
!2749 = !DILocalVariable(name: "count", arg: 2, scope: !2744, file: !3, line: 1222, type: !15)
!2750 = !DILocation(line: 0, scope: !2744)
!2751 = !DILocation(line: 1223, column: 6, scope: !2744)
!2752 = !DILocation(line: 1223, column: 14, scope: !2744, atomGroup: 1, atomRank: 1)
!2753 = !DILocation(line: 1224, column: 6, scope: !2744)
!2754 = !DILocation(line: 1224, column: 5, scope: !2744)
!2755 = !DILocation(line: 1224, column: 14, scope: !2744, atomGroup: 2, atomRank: 1)
!2756 = !DILocation(line: 1225, column: 11, scope: !2744)
!2757 = !DILocation(line: 1225, column: 11, scope: !2744, atomGroup: 3, atomRank: 2)
!2758 = !DILocation(line: 1225, column: 11, scope: !2744, atomGroup: 3, atomRank: 1)
!2759 = !DILocation(line: 1226, column: 14, scope: !2744, atomGroup: 4, atomRank: 1)
!2760 = !DILocation(line: 1227, column: 6, scope: !2744)
!2761 = !DILocation(line: 1227, column: 5, scope: !2744)
!2762 = !DILocation(line: 1227, column: 14, scope: !2744, atomGroup: 5, atomRank: 1)
!2763 = !DILocation(line: 1228, column: 11, scope: !2744)
!2764 = !DILocation(line: 1228, column: 11, scope: !2744, atomGroup: 6, atomRank: 2)
!2765 = !DILocation(line: 1228, column: 11, scope: !2744, atomGroup: 6, atomRank: 1)
!2766 = !DILocation(line: 1229, column: 30, scope: !2744)
!2767 = !DILocation(line: 1229, column: 68, scope: !2744, atomGroup: 7, atomRank: 2)
!2768 = !DILocation(line: 1229, column: 14, scope: !2744, atomGroup: 7, atomRank: 1)
!2769 = !DILocation(line: 1230, column: 6, scope: !2744)
!2770 = !DILocation(line: 1230, column: 5, scope: !2744)
!2771 = !DILocation(line: 1230, column: 14, scope: !2744, atomGroup: 8, atomRank: 1)
!2772 = !DILocation(line: 1231, column: 11, scope: !2744)
!2773 = !DILocation(line: 1231, column: 11, scope: !2744, atomGroup: 9, atomRank: 2)
!2774 = !DILocation(line: 1231, column: 11, scope: !2744, atomGroup: 9, atomRank: 1)
!2775 = !DILocation(line: 1232, column: 1, scope: !2744, atomGroup: 10, atomRank: 1)
!2776 = distinct !DISubprogram(name: "ScrWarp_EndStrip", scope: !3, file: !3, line: 1235, type: !2735, scopeLine: 1235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2777, keyInstructions: true)
!2777 = !{!2778}
!2778 = !DILocalVariable(name: "pp", arg: 1, scope: !2776, file: !3, line: 1235, type: !2594)
!2779 = !DILocation(line: 0, scope: !2776)
!2780 = !DILocation(line: 1236, column: 1, scope: !2776, atomGroup: 1, atomRank: 1)
!2781 = distinct !DISubprogram(name: "ScrWarp_PutVertex", scope: !3, file: !3, line: 1239, type: !2782, scopeLine: 1239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2784, keyInstructions: true)
!2782 = !DISubroutineType(types: !2783)
!2783 = !{null, !2594, !15, !15, !15, !15, !15}
!2784 = !{!2785, !2786, !2787, !2788, !2789, !2790}
!2785 = !DILocalVariable(name: "pp", arg: 1, scope: !2781, file: !3, line: 1239, type: !2594)
!2786 = !DILocalVariable(name: "x", arg: 2, scope: !2781, file: !3, line: 1239, type: !15)
!2787 = !DILocalVariable(name: "y", arg: 3, scope: !2781, file: !3, line: 1239, type: !15)
!2788 = !DILocalVariable(name: "u", arg: 4, scope: !2781, file: !3, line: 1239, type: !15)
!2789 = !DILocalVariable(name: "v", arg: 5, scope: !2781, file: !3, line: 1239, type: !15)
!2790 = !DILocalVariable(name: "rgba", arg: 6, scope: !2781, file: !3, line: 1239, type: !15)
!2791 = !DILocation(line: 0, scope: !2781)
!2792 = !DILocation(line: 1240, column: 6, scope: !2781)
!2793 = !DILocation(line: 1240, column: 14, scope: !2781, atomGroup: 1, atomRank: 1)
!2794 = !DILocation(line: 1241, column: 16, scope: !2781)
!2795 = !DILocation(line: 1241, column: 26, scope: !2781, atomGroup: 2, atomRank: 2)
!2796 = !DILocation(line: 1241, column: 6, scope: !2781)
!2797 = !DILocation(line: 1241, column: 5, scope: !2781)
!2798 = !DILocation(line: 1241, column: 14, scope: !2781, atomGroup: 2, atomRank: 1)
!2799 = !DILocation(line: 1242, column: 11, scope: !2781)
!2800 = !DILocation(line: 1242, column: 11, scope: !2781, atomGroup: 3, atomRank: 2)
!2801 = !DILocation(line: 1242, column: 11, scope: !2781, atomGroup: 3, atomRank: 1)
!2802 = !DILocation(line: 1243, column: 25, scope: !2781)
!2803 = !DILocation(line: 1243, column: 17, scope: !2781)
!2804 = !DILocation(line: 1243, column: 42, scope: !2781)
!2805 = !DILocation(line: 1243, column: 34, scope: !2781)
!2806 = !DILocation(line: 1243, column: 48, scope: !2781)
!2807 = !DILocation(line: 1243, column: 31, scope: !2781, atomGroup: 4, atomRank: 2)
!2808 = !DILocation(line: 1243, column: 14, scope: !2781, atomGroup: 4, atomRank: 1)
!2809 = !DILocation(line: 1244, column: 26, scope: !2781)
!2810 = !DILocation(line: 1244, column: 32, scope: !2781)
!2811 = !DILocation(line: 1244, column: 17, scope: !2781)
!2812 = !DILocation(line: 1244, column: 54, scope: !2781)
!2813 = !DILocation(line: 1244, column: 60, scope: !2781)
!2814 = !DILocation(line: 1244, column: 45, scope: !2781)
!2815 = !DILocation(line: 1244, column: 70, scope: !2781)
!2816 = !DILocation(line: 1244, column: 42, scope: !2781, atomGroup: 5, atomRank: 2)
!2817 = !DILocation(line: 1244, column: 6, scope: !2781)
!2818 = !DILocation(line: 1244, column: 5, scope: !2781)
!2819 = !DILocation(line: 1244, column: 14, scope: !2781, atomGroup: 5, atomRank: 1)
!2820 = !DILocation(line: 1245, column: 11, scope: !2781)
!2821 = !DILocation(line: 1245, column: 11, scope: !2781, atomGroup: 6, atomRank: 2)
!2822 = !DILocation(line: 1245, column: 11, scope: !2781, atomGroup: 6, atomRank: 1)
!2823 = !DILocation(line: 1246, column: 1, scope: !2781, atomGroup: 7, atomRank: 1)
!2824 = distinct !DISubprogram(name: "ScrWarp_Alloc", scope: !3, file: !3, line: 1249, type: !2825, scopeLine: 1249, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2854, keyInstructions: true)
!2825 = !DISubroutineType(types: !2826)
!2826 = !{!2827, !15}
!2827 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2828, size: 64)
!2828 = !DIDerivedType(tag: DW_TAG_typedef, name: "ScrWarpObj", file: !100, line: 140, baseType: !2829)
!2829 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ScrWarpObj", file: !100, line: 120, size: 9088, elements: !2830)
!2830 = !{!2831, !2832, !2833, !2834, !2835, !2836, !2837, !2838, !2839, !2840, !2841, !2842, !2843, !2844, !2845, !2846, !2847, !2849, !2853}
!2831 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2829, file: !100, line: 121, baseType: !15, size: 32)
!2832 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !2829, file: !100, line: 122, baseType: !15, size: 32, offset: 32)
!2833 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !2829, file: !100, line: 123, baseType: !43, size: 32, offset: 64)
!2834 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !2829, file: !100, line: 124, baseType: !43, size: 32, offset: 96)
!2835 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !2829, file: !100, line: 125, baseType: !43, size: 32, offset: 128)
!2836 = !DIDerivedType(tag: DW_TAG_member, name: "speedAcc", scope: !2829, file: !100, line: 126, baseType: !43, size: 32, offset: 160)
!2837 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !2829, file: !100, line: 127, baseType: !43, size: 32, offset: 192)
!2838 = !DIDerivedType(tag: DW_TAG_member, name: "widthVel", scope: !2829, file: !100, line: 128, baseType: !43, size: 32, offset: 224)
!2839 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !2829, file: !100, line: 129, baseType: !43, size: 32, offset: 256)
!2840 = !DIDerivedType(tag: DW_TAG_member, name: "alphaVel", scope: !2829, file: !100, line: 130, baseType: !43, size: 32, offset: 288)
!2841 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !2829, file: !100, line: 131, baseType: !108, size: 64, offset: 320)
!2842 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2829, file: !100, line: 132, baseType: !46, size: 128, offset: 384)
!2843 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !2829, file: !100, line: 133, baseType: !46, size: 128, offset: 512)
!2844 = !DIDerivedType(tag: DW_TAG_member, name: "cx", scope: !2829, file: !100, line: 134, baseType: !43, size: 32, offset: 640)
!2845 = !DIDerivedType(tag: DW_TAG_member, name: "cy", scope: !2829, file: !100, line: 135, baseType: !43, size: 32, offset: 672)
!2846 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !2829, file: !100, line: 136, baseType: !108, size: 64, offset: 704)
!2847 = !DIDerivedType(tag: DW_TAG_member, name: "jitter", scope: !2829, file: !100, line: 137, baseType: !2848, size: 640, offset: 768)
!2848 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 640, elements: !218)
!2849 = !DIDerivedType(tag: DW_TAG_member, name: "xy", scope: !2829, file: !100, line: 138, baseType: !2850, size: 3840, offset: 1408)
!2850 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 3840, elements: !2851)
!2851 = !{!219, !2852, !29}
!2852 = !DISubrange(count: 3)
!2853 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !2829, file: !100, line: 139, baseType: !2850, size: 3840, offset: 5248)
!2854 = !{!2855, !2856, !2867, !2868, !2869}
!2855 = !DILocalVariable(name: "view", arg: 1, scope: !2824, file: !3, line: 1249, type: !15)
!2856 = !DILocalVariable(name: "mgr", scope: !2824, file: !3, line: 1250, type: !2857)
!2857 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2858, size: 32)
!2858 = !DIDerivedType(tag: DW_TAG_typedef, name: "ScrWarp", file: !100, line: 150, baseType: !2859)
!2859 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ScrWarp", file: !100, line: 146, size: 1376, elements: !2860)
!2860 = !{!2861, !2863, !2866}
!2861 = !DIDerivedType(tag: DW_TAG_member, name: "objs", scope: !2859, file: !100, line: 147, baseType: !2862, size: 32)
!2862 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2828, size: 32)
!2863 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !2859, file: !100, line: 148, baseType: !2864, size: 1280, offset: 32)
!2864 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1280, elements: !2865)
!2865 = !{!219, !29}
!2866 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !2859, file: !100, line: 149, baseType: !108, size: 64, offset: 1312)
!2867 = !DILocalVariable(name: "found", scope: !2824, file: !3, line: 1251, type: !2862)
!2868 = !DILocalVariable(name: "o", scope: !2824, file: !3, line: 1252, type: !2862)
!2869 = !DILocalVariable(name: "i", scope: !2824, file: !3, line: 1253, type: !15)
!2870 = !DILocation(line: 0, scope: !2824)
!2871 = !DILocation(line: 1250, column: 36, scope: !2824, atomGroup: 1, atomRank: 2)
!2872 = !DILocation(line: 1255, column: 14, scope: !2824, atomGroup: 3, atomRank: 2)
!2873 = !DILocation(line: 1257, column: 16, scope: !2874)
!2874 = distinct !DILexicalBlock(scope: !2875, file: !3, line: 1257, column: 13)
!2875 = distinct !DILexicalBlock(scope: !2876, file: !3, line: 1256, column: 35)
!2876 = distinct !DILexicalBlock(scope: !2824, file: !3, line: 1256, column: 5)
!2877 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 7, atomRank: 2)
!2878 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 7, atomRank: 1)
!2879 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 11, atomRank: 2)
!2880 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 113, atomRank: 2)
!2881 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 113, atomRank: 1)
!2882 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 115, atomRank: 2)
!2883 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 118, atomRank: 2)
!2884 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 118, atomRank: 1)
!2885 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 120, atomRank: 2)
!2886 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 123, atomRank: 2)
!2887 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 123, atomRank: 1)
!2888 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 125, atomRank: 2)
!2889 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 128, atomRank: 2)
!2890 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 128, atomRank: 1)
!2891 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 130, atomRank: 2)
!2892 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 133, atomRank: 2)
!2893 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 133, atomRank: 1)
!2894 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 135, atomRank: 2)
!2895 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 138, atomRank: 2)
!2896 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 138, atomRank: 1)
!2897 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 140, atomRank: 2)
!2898 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 143, atomRank: 2)
!2899 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 143, atomRank: 1)
!2900 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 145, atomRank: 2)
!2901 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 148, atomRank: 2)
!2902 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 148, atomRank: 1)
!2903 = !DILocation(line: 1256, column: 31, scope: !2876, atomGroup: 150, atomRank: 2)
!2904 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 153, atomRank: 2)
!2905 = !DILocation(line: 1257, column: 22, scope: !2874, atomGroup: 153, atomRank: 1)
!2906 = !DILocation(line: 1262, column: 15, scope: !2907, atomGroup: 13, atomRank: 2)
!2907 = distinct !DILexicalBlock(scope: !2824, file: !3, line: 1262, column: 9)
!2908 = !DILocation(line: 1262, column: 15, scope: !2907, atomGroup: 13, atomRank: 1)
!2909 = !DILocation(line: 1263, column: 18, scope: !2910, atomGroup: 14, atomRank: 2)
!2910 = distinct !DILexicalBlock(scope: !2911, file: !3, line: 1263, column: 13)
!2911 = distinct !DILexicalBlock(scope: !2907, file: !3, line: 1262, column: 21)
!2912 = !DILocation(line: 0, scope: !2910)
!2913 = !DILocation(line: 1269, column: 12, scope: !2824, atomGroup: 18, atomRank: 2)
!2914 = !DILocation(line: 1269, column: 5, scope: !2824, atomGroup: 18, atomRank: 1)
!2915 = distinct !DISubprogram(name: "ScrWarp_Free", scope: !3, file: !3, line: 1273, type: !2916, scopeLine: 1273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2918, keyInstructions: true)
!2916 = !DISubroutineType(types: !2917)
!2917 = !{null, !2827}
!2918 = !{!2919}
!2919 = !DILocalVariable(name: "o", arg: 1, scope: !2915, file: !3, line: 1273, type: !2827)
!2920 = !DILocation(line: 0, scope: !2915)
!2921 = !DILocation(line: 1274, column: 14, scope: !2915, atomGroup: 1, atomRank: 1)
!2922 = !DILocation(line: 1275, column: 12, scope: !2923)
!2923 = distinct !DILexicalBlock(scope: !2915, file: !3, line: 1275, column: 9)
!2924 = !DILocation(line: 1275, column: 17, scope: !2923, atomGroup: 2, atomRank: 2)
!2925 = !DILocation(line: 0, scope: !2923)
!2926 = !DILocation(line: 1280, column: 1, scope: !2915, atomGroup: 5, atomRank: 1)
!2927 = distinct !DISubprogram(name: "ScrWarp_IsOnScreen", scope: !3, file: !3, line: 1283, type: !938, scopeLine: 1283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2928, keyInstructions: true)
!2928 = !{!2929}
!2929 = !DILocalVariable(name: "screen", arg: 1, scope: !2927, file: !3, line: 1283, type: !940)
!2930 = !DILocation(line: 0, scope: !2927)
!2931 = !DILocation(line: 1284, column: 17, scope: !2932)
!2932 = distinct !DILexicalBlock(scope: !2927, file: !3, line: 1284, column: 9)
!2933 = !DILocation(line: 1284, column: 19, scope: !2932, atomGroup: 1, atomRank: 2)
!2934 = !DILocation(line: 1284, column: 19, scope: !2932, atomGroup: 1, atomRank: 1)
!2935 = !DILocation(line: 1287, column: 34, scope: !2936)
!2936 = distinct !DILexicalBlock(scope: !2927, file: !3, line: 1287, column: 9)
!2937 = !DILocation(line: 1287, column: 23, scope: !2936, atomGroup: 3, atomRank: 2)
!2938 = !DILocation(line: 1287, column: 23, scope: !2936, atomGroup: 3, atomRank: 1)
!2939 = !DILocation(line: 1293, column: 34, scope: !2940)
!2940 = distinct !DILexicalBlock(scope: !2927, file: !3, line: 1293, column: 9)
!2941 = !DILocation(line: 1293, column: 23, scope: !2940, atomGroup: 7, atomRank: 2)
!2942 = !DILocation(line: 1293, column: 23, scope: !2940, atomGroup: 7, atomRank: 1)
!2943 = !DILocation(line: 1296, column: 19, scope: !2944, atomGroup: 9, atomRank: 2)
!2944 = distinct !DILexicalBlock(scope: !2927, file: !3, line: 1296, column: 9)
!2945 = !DILocation(line: 1300, column: 1, scope: !2927, atomGroup: 12, atomRank: 1)
!2946 = distinct !DISubprogram(name: "ScrWarp_Step", scope: !3, file: !3, line: 1303, type: !2916, scopeLine: 1303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2947, keyInstructions: true)
!2947 = !{!2948, !2949, !2950, !2951, !2952, !2953, !2954}
!2948 = !DILocalVariable(name: "o", arg: 1, scope: !2946, file: !3, line: 1303, type: !2827)
!2949 = !DILocalVariable(name: "r0", scope: !2946, file: !3, line: 1304, type: !43)
!2950 = !DILocalVariable(name: "r1", scope: !2946, file: !3, line: 1305, type: !43)
!2951 = !DILocalVariable(name: "r2", scope: !2946, file: !3, line: 1306, type: !43)
!2952 = !DILocalVariable(name: "rj", scope: !2946, file: !3, line: 1307, type: !43)
!2953 = !DILocalVariable(name: "dir", scope: !2946, file: !3, line: 1308, type: !190)
!2954 = !DILocalVariable(name: "i", scope: !2946, file: !3, line: 1309, type: !15)
!2955 = !DILocation(line: 0, scope: !2946)
!2956 = !DILocation(line: 1311, column: 8, scope: !2946)
!2957 = !DILocation(line: 1311, column: 13, scope: !2946)
!2958 = !DILocation(line: 1311, column: 13, scope: !2946, atomGroup: 1, atomRank: 2)
!2959 = !DILocation(line: 1311, column: 13, scope: !2946, atomGroup: 1, atomRank: 1)
!2960 = !DILocation(line: 1312, column: 17, scope: !2961, atomGroup: 2, atomRank: 2)
!2961 = distinct !DILexicalBlock(scope: !2946, file: !3, line: 1312, column: 9)
!2962 = !DILocation(line: 1312, column: 17, scope: !2961, atomGroup: 2, atomRank: 1)
!2963 = !DILocation(line: 0, scope: !2915, inlinedAt: !2964)
!2964 = distinct !DILocation(line: 1313, column: 9, scope: !2965)
!2965 = distinct !DILexicalBlock(scope: !2961, file: !3, line: 1312, column: 28)
!2966 = !DILocation(line: 1274, column: 14, scope: !2915, inlinedAt: !2964, atomGroup: 1, atomRank: 1)
!2967 = !DILocation(line: 1275, column: 12, scope: !2923, inlinedAt: !2964)
!2968 = !DILocation(line: 1275, column: 17, scope: !2923, inlinedAt: !2964, atomGroup: 2, atomRank: 2)
!2969 = !DILocation(line: 0, scope: !2923, inlinedAt: !2964)
!2970 = !DILocation(line: 1314, column: 9, scope: !2965, atomGroup: 3, atomRank: 1)
!2971 = !DILocation(line: 1316, column: 28, scope: !2972)
!2972 = distinct !DILexicalBlock(scope: !2946, file: !3, line: 1316, column: 9)
!2973 = !DILocation(line: 1316, column: 23, scope: !2972, atomGroup: 4, atomRank: 2)
!2974 = !DILocation(line: 1316, column: 23, scope: !2972, atomGroup: 4, atomRank: 1)
!2975 = !DILocation(line: 0, scope: !2915, inlinedAt: !2976)
!2976 = distinct !DILocation(line: 1317, column: 9, scope: !2977)
!2977 = distinct !DILexicalBlock(scope: !2972, file: !3, line: 1316, column: 36)
!2978 = !DILocation(line: 1274, column: 14, scope: !2915, inlinedAt: !2976, atomGroup: 1, atomRank: 1)
!2979 = !DILocation(line: 1275, column: 12, scope: !2923, inlinedAt: !2976)
!2980 = !DILocation(line: 1275, column: 17, scope: !2923, inlinedAt: !2976, atomGroup: 2, atomRank: 2)
!2981 = !DILocation(line: 0, scope: !2923, inlinedAt: !2976)
!2982 = !DILocation(line: 1318, column: 9, scope: !2977, atomGroup: 5, atomRank: 1)
!2983 = !DILocation(line: 1320, column: 25, scope: !2946)
!2984 = !DILocation(line: 1320, column: 20, scope: !2946, atomGroup: 6, atomRank: 2)
!2985 = !DILocation(line: 1321, column: 15, scope: !2946, atomGroup: 7, atomRank: 1)
!2986 = !DILocation(line: 1322, column: 18, scope: !2946)
!2987 = !DILocation(line: 1322, column: 13, scope: !2946, atomGroup: 8, atomRank: 2)
!2988 = !DILocation(line: 1323, column: 24, scope: !2946)
!2989 = !DILocation(line: 1323, column: 13, scope: !2946, atomGroup: 9, atomRank: 2)
!2990 = !DILocation(line: 1324, column: 11, scope: !2946)
!2991 = !DILocation(line: 1324, column: 21, scope: !2946)
!2992 = !DILocation(line: 1325, column: 5, scope: !2946, atomGroup: 160, atomRank: 1)
!2993 = !DILocation(line: 1326, column: 41, scope: !2994)
!2994 = distinct !DILexicalBlock(scope: !2995, file: !3, line: 1325, column: 40)
!2995 = distinct !DILexicalBlock(scope: !2946, file: !3, line: 1325, column: 5)
!2996 = !DILocation(line: 1326, column: 48, scope: !2994)
!2997 = !DILocation(line: 1326, column: 39, scope: !2994)
!2998 = !DILocation(line: 1326, column: 54, scope: !2994, atomGroup: 14, atomRank: 2)
!2999 = !DILocation(line: 1326, column: 9, scope: !2994)
!3000 = !DILocation(line: 1326, column: 24, scope: !2994, atomGroup: 14, atomRank: 1)
!3001 = !DILocation(line: 1327, column: 41, scope: !2994)
!3002 = !DILocation(line: 1327, column: 48, scope: !2994)
!3003 = !DILocation(line: 1327, column: 39, scope: !2994)
!3004 = !DILocation(line: 1327, column: 54, scope: !2994, atomGroup: 15, atomRank: 2)
!3005 = !DILocation(line: 1327, column: 9, scope: !2994)
!3006 = !DILocation(line: 1327, column: 24, scope: !2994, atomGroup: 15, atomRank: 1)
!3007 = !DILocation(line: 1328, column: 41, scope: !2994)
!3008 = !DILocation(line: 1328, column: 48, scope: !2994)
!3009 = !DILocation(line: 1328, column: 39, scope: !2994)
!3010 = !DILocation(line: 1328, column: 54, scope: !2994, atomGroup: 16, atomRank: 2)
!3011 = !DILocation(line: 1328, column: 9, scope: !2994)
!3012 = !DILocation(line: 1328, column: 24, scope: !2994, atomGroup: 16, atomRank: 1)
!3013 = !DILocation(line: 1329, column: 41, scope: !2994)
!3014 = !DILocation(line: 1329, column: 48, scope: !2994)
!3015 = !DILocation(line: 1329, column: 39, scope: !2994)
!3016 = !DILocation(line: 1329, column: 54, scope: !2994, atomGroup: 17, atomRank: 2)
!3017 = !DILocation(line: 1329, column: 9, scope: !2994)
!3018 = !DILocation(line: 1329, column: 24, scope: !2994, atomGroup: 17, atomRank: 1)
!3019 = !DILocation(line: 1330, column: 41, scope: !2994)
!3020 = !DILocation(line: 1330, column: 48, scope: !2994)
!3021 = !DILocation(line: 1330, column: 39, scope: !2994)
!3022 = !DILocation(line: 1330, column: 54, scope: !2994, atomGroup: 18, atomRank: 2)
!3023 = !DILocation(line: 1330, column: 9, scope: !2994)
!3024 = !DILocation(line: 1330, column: 24, scope: !2994, atomGroup: 18, atomRank: 1)
!3025 = !DILocation(line: 1331, column: 41, scope: !2994)
!3026 = !DILocation(line: 1331, column: 48, scope: !2994)
!3027 = !DILocation(line: 1331, column: 39, scope: !2994)
!3028 = !DILocation(line: 1331, column: 54, scope: !2994, atomGroup: 19, atomRank: 2)
!3029 = !DILocation(line: 1331, column: 9, scope: !2994)
!3030 = !DILocation(line: 1331, column: 24, scope: !2994, atomGroup: 19, atomRank: 1)
!3031 = !DILocation(line: 1332, column: 30, scope: !2994)
!3032 = !DILocation(line: 1332, column: 28, scope: !2994)
!3033 = !DILocation(line: 1332, column: 17, scope: !2994, atomGroup: 20, atomRank: 2)
!3034 = !DILocation(line: 1333, column: 34, scope: !2994)
!3035 = !DILocation(line: 1333, column: 41, scope: !2994)
!3036 = !DILocation(line: 1333, column: 32, scope: !2994, atomGroup: 21, atomRank: 2)
!3037 = !DILocation(line: 1333, column: 9, scope: !2994)
!3038 = !DILocation(line: 1333, column: 24, scope: !2994, atomGroup: 21, atomRank: 1)
!3039 = !DILocation(line: 1334, column: 34, scope: !2994)
!3040 = !DILocation(line: 1334, column: 41, scope: !2994)
!3041 = !DILocation(line: 1334, column: 32, scope: !2994, atomGroup: 22, atomRank: 2)
!3042 = !DILocation(line: 1334, column: 9, scope: !2994)
!3043 = !DILocation(line: 1334, column: 24, scope: !2994, atomGroup: 22, atomRank: 1)
!3044 = !DILocation(line: 1335, column: 34, scope: !2994)
!3045 = !DILocation(line: 1335, column: 41, scope: !2994)
!3046 = !DILocation(line: 1335, column: 32, scope: !2994, atomGroup: 23, atomRank: 2)
!3047 = !DILocation(line: 1335, column: 9, scope: !2994)
!3048 = !DILocation(line: 1335, column: 24, scope: !2994, atomGroup: 23, atomRank: 1)
!3049 = !DILocation(line: 1336, column: 34, scope: !2994)
!3050 = !DILocation(line: 1336, column: 41, scope: !2994)
!3051 = !DILocation(line: 1336, column: 32, scope: !2994, atomGroup: 24, atomRank: 2)
!3052 = !DILocation(line: 1336, column: 9, scope: !2994)
!3053 = !DILocation(line: 1336, column: 24, scope: !2994, atomGroup: 24, atomRank: 1)
!3054 = !DILocation(line: 1337, column: 34, scope: !2994)
!3055 = !DILocation(line: 1337, column: 41, scope: !2994)
!3056 = !DILocation(line: 1337, column: 32, scope: !2994, atomGroup: 25, atomRank: 2)
!3057 = !DILocation(line: 1337, column: 9, scope: !2994)
!3058 = !DILocation(line: 1337, column: 24, scope: !2994, atomGroup: 25, atomRank: 1)
!3059 = !DILocation(line: 1338, column: 34, scope: !2994)
!3060 = !DILocation(line: 1338, column: 41, scope: !2994)
!3061 = !DILocation(line: 1338, column: 32, scope: !2994, atomGroup: 26, atomRank: 2)
!3062 = !DILocation(line: 1338, column: 9, scope: !2994)
!3063 = !DILocation(line: 1338, column: 24, scope: !2994, atomGroup: 26, atomRank: 1)
!3064 = !DILocation(line: 1339, column: 28, scope: !3065, atomGroup: 27, atomRank: 2)
!3065 = distinct !DILexicalBlock(scope: !2994, file: !3, line: 1339, column: 13)
!3066 = !DILocation(line: 1339, column: 28, scope: !3065, atomGroup: 27, atomRank: 1)
!3067 = !DILocation(line: 1340, column: 28, scope: !3068, atomGroup: 28, atomRank: 1)
!3068 = distinct !DILexicalBlock(scope: !3065, file: !3, line: 1339, column: 45)
!3069 = !DILocation(line: 1341, column: 9, scope: !3068)
!3070 = !DILocation(line: 1342, column: 28, scope: !3071, atomGroup: 29, atomRank: 2)
!3071 = distinct !DILexicalBlock(scope: !2994, file: !3, line: 1342, column: 13)
!3072 = !DILocation(line: 1342, column: 28, scope: !3071, atomGroup: 29, atomRank: 1)
!3073 = !DILocation(line: 1343, column: 28, scope: !3074, atomGroup: 30, atomRank: 1)
!3074 = distinct !DILexicalBlock(scope: !3071, file: !3, line: 1342, column: 38)
!3075 = !DILocation(line: 1344, column: 9, scope: !3074)
!3076 = !DILocation(line: 1345, column: 28, scope: !3077, atomGroup: 31, atomRank: 2)
!3077 = distinct !DILexicalBlock(scope: !2994, file: !3, line: 1345, column: 13)
!3078 = !DILocation(line: 1345, column: 28, scope: !3077, atomGroup: 31, atomRank: 1)
!3079 = !DILocation(line: 1346, column: 28, scope: !3080, atomGroup: 32, atomRank: 1)
!3080 = distinct !DILexicalBlock(scope: !3077, file: !3, line: 1345, column: 45)
!3081 = !DILocation(line: 1347, column: 9, scope: !3080)
!3082 = !DILocation(line: 1348, column: 28, scope: !3083, atomGroup: 33, atomRank: 2)
!3083 = distinct !DILexicalBlock(scope: !2994, file: !3, line: 1348, column: 13)
!3084 = !DILocation(line: 1348, column: 28, scope: !3083, atomGroup: 33, atomRank: 1)
!3085 = !DILocation(line: 1349, column: 28, scope: !3086, atomGroup: 34, atomRank: 1)
!3086 = distinct !DILexicalBlock(scope: !3083, file: !3, line: 1348, column: 38)
!3087 = !DILocation(line: 1350, column: 9, scope: !3086)
!3088 = !DILocation(line: 1351, column: 28, scope: !3089, atomGroup: 35, atomRank: 2)
!3089 = distinct !DILexicalBlock(scope: !2994, file: !3, line: 1351, column: 13)
!3090 = !DILocation(line: 1351, column: 28, scope: !3089, atomGroup: 35, atomRank: 1)
!3091 = !DILocation(line: 1352, column: 28, scope: !3092, atomGroup: 36, atomRank: 1)
!3092 = distinct !DILexicalBlock(scope: !3089, file: !3, line: 1351, column: 45)
!3093 = !DILocation(line: 1353, column: 9, scope: !3092)
!3094 = !DILocation(line: 1354, column: 28, scope: !3095, atomGroup: 37, atomRank: 2)
!3095 = distinct !DILexicalBlock(scope: !2994, file: !3, line: 1354, column: 13)
!3096 = !DILocation(line: 1354, column: 28, scope: !3095, atomGroup: 37, atomRank: 1)
!3097 = !DILocation(line: 1355, column: 28, scope: !3098, atomGroup: 38, atomRank: 1)
!3098 = distinct !DILexicalBlock(scope: !3095, file: !3, line: 1354, column: 38)
!3099 = !DILocation(line: 1356, column: 9, scope: !3098)
!3100 = !DILocation(line: 1325, column: 26, scope: !2995, atomGroup: 39, atomRank: 2)
!3101 = !DILocation(line: 1325, column: 34, scope: !2995, atomGroup: 40, atomRank: 2)
!3102 = !DILocation(line: 1325, column: 19, scope: !2995, atomGroup: 12, atomRank: 1)
!3103 = !DILocation(line: 1325, column: 5, scope: !2946, atomGroup: 13, atomRank: 1)
!3104 = distinct !{!3104, !3105, !3106}
!3105 = !DILocation(line: 1325, column: 5, scope: !2946)
!3106 = !DILocation(line: 1357, column: 5, scope: !2946)
!3107 = !DILocation(line: 1358, column: 20, scope: !2946)
!3108 = !DILocation(line: 1358, column: 14, scope: !2946, atomGroup: 42, atomRank: 2)
!3109 = !DILocation(line: 1358, column: 14, scope: !2946, atomGroup: 42, atomRank: 1)
!3110 = !DILocation(line: 1359, column: 20, scope: !2946)
!3111 = !DILocation(line: 1359, column: 14, scope: !2946, atomGroup: 43, atomRank: 2)
!3112 = !DILocation(line: 1359, column: 14, scope: !2946, atomGroup: 43, atomRank: 1)
!3113 = !DILocation(line: 1360, column: 17, scope: !3114, atomGroup: 44, atomRank: 2)
!3114 = distinct !DILexicalBlock(scope: !2946, file: !3, line: 1360, column: 9)
!3115 = !DILocation(line: 1360, column: 17, scope: !3114, atomGroup: 44, atomRank: 1)
!3116 = !DILocation(line: 1361, column: 24, scope: !3117)
!3117 = distinct !DILexicalBlock(scope: !3114, file: !3, line: 1360, column: 35)
!3118 = !DILocation(line: 1361, column: 12, scope: !3117)
!3119 = !DILocation(line: 1361, column: 18, scope: !3117)
!3120 = !DILocation(line: 1361, column: 18, scope: !3117, atomGroup: 45, atomRank: 2)
!3121 = !DILocation(line: 1361, column: 18, scope: !3117, atomGroup: 45, atomRank: 1)
!3122 = !DILocation(line: 1362, column: 22, scope: !3123, atomGroup: 46, atomRank: 2)
!3123 = distinct !DILexicalBlock(scope: !3117, file: !3, line: 1362, column: 13)
!3124 = !DILocation(line: 1362, column: 22, scope: !3123, atomGroup: 46, atomRank: 1)
!3125 = !DILocation(line: 1363, column: 22, scope: !3126, atomGroup: 47, atomRank: 1)
!3126 = distinct !DILexicalBlock(scope: !3123, file: !3, line: 1362, column: 32)
!3127 = !DILocation(line: 1364, column: 9, scope: !3126)
!3128 = !DILocation(line: 1366, column: 1, scope: !2946, atomGroup: 48, atomRank: 1)
!3129 = distinct !DISubprogram(name: "ScrWarp_Draw", scope: !3, file: !3, line: 1369, type: !3130, scopeLine: 1369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3132, keyInstructions: true)
!3130 = !DISubroutineType(types: !3131)
!3131 = !{null, !15, !15}
!3132 = !{!3133, !3134, !3135, !3138, !3139, !3140, !3141, !3142, !3143, !3144, !3145, !3146, !3147, !3148, !3149, !3150, !3151, !3152, !3159}
!3133 = !DILocalVariable(name: "split", arg: 1, scope: !3129, file: !3, line: 1369, type: !15)
!3134 = !DILocalVariable(name: "view", arg: 2, scope: !3129, file: !3, line: 1369, type: !15)
!3135 = !DILocalVariable(name: "alpha", scope: !3129, file: !3, line: 1370, type: !3136)
!3136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 96, elements: !3137)
!3137 = !{!2852}
!3138 = !DILocalVariable(name: "p", scope: !3129, file: !3, line: 1371, type: !40)
!3139 = !DILocalVariable(name: "o", scope: !3129, file: !3, line: 1372, type: !2862)
!3140 = !DILocalVariable(name: "x0", scope: !3129, file: !3, line: 1373, type: !15)
!3141 = !DILocalVariable(name: "x1", scope: !3129, file: !3, line: 1374, type: !15)
!3142 = !DILocalVariable(name: "w", scope: !3129, file: !3, line: 1375, type: !15)
!3143 = !DILocalVariable(name: "tw", scope: !3129, file: !3, line: 1376, type: !15)
!3144 = !DILocalVariable(name: "left", scope: !3129, file: !3, line: 1377, type: !15)
!3145 = !DILocalVariable(name: "rgb", scope: !3129, file: !3, line: 1378, type: !15)
!3146 = !DILocalVariable(name: "j", scope: !3129, file: !3, line: 1379, type: !15)
!3147 = !DILocalVariable(name: "jn", scope: !3129, file: !3, line: 1380, type: !15)
!3148 = !DILocalVariable(name: "k", scope: !3129, file: !3, line: 1381, type: !15)
!3149 = !DILocalVariable(name: "m", scope: !3129, file: !3, line: 1382, type: !15)
!3150 = !DILocalVariable(name: "j1", scope: !3129, file: !3, line: 1383, type: !15)
!3151 = !DILocalVariable(name: "n", scope: !3129, file: !3, line: 1384, type: !15)
!3152 = !DILocalVariable(name: "a0", scope: !3153, file: !3, line: 1418, type: !194)
!3153 = distinct !DILexicalBlock(scope: !3154, file: !3, line: 1417, column: 42)
!3154 = distinct !DILexicalBlock(scope: !3155, file: !3, line: 1417, column: 13)
!3155 = distinct !DILexicalBlock(scope: !3156, file: !3, line: 1414, column: 28)
!3156 = distinct !DILexicalBlock(scope: !3157, file: !3, line: 1414, column: 9)
!3157 = distinct !DILexicalBlock(scope: !3158, file: !3, line: 1401, column: 49)
!3158 = distinct !DILexicalBlock(scope: !3129, file: !3, line: 1401, column: 5)
!3159 = !DILocalVariable(name: "a1", scope: !3153, file: !3, line: 1419, type: !194)
!3160 = distinct !DIAssignID()
!3161 = !DILocation(line: 0, scope: !3129)
!3162 = distinct !DIAssignID()
!3163 = !DILocation(line: 1370, column: 5, scope: !3129)
!3164 = !DILocation(line: 1371, column: 5, scope: !3129)
!3165 = !DILocation(line: 1390, column: 9, scope: !3166, atomGroup: 6, atomRank: 2)
!3166 = distinct !DILexicalBlock(scope: !3129, file: !3, line: 1390, column: 9)
!3167 = !DILocation(line: 1390, column: 9, scope: !3166, atomGroup: 6, atomRank: 1)
!3168 = !DILocation(line: 1394, column: 18, scope: !3169, atomGroup: 10, atomRank: 2)
!3169 = distinct !DILexicalBlock(scope: !3170, file: !3, line: 1394, column: 13)
!3170 = distinct !DILexicalBlock(scope: !3166, file: !3, line: 1390, column: 16)
!3171 = !DILocation(line: 1394, column: 18, scope: !3169, atomGroup: 10, atomRank: 1)
!3172 = !DILocation(line: 1397, column: 17, scope: !3170, atomGroup: 12, atomRank: 2)
!3173 = !DILocation(line: 1398, column: 5, scope: !3170)
!3174 = !DILocation(line: 1399, column: 5, scope: !3129)
!3175 = !DILocation(line: 1400, column: 9, scope: !3129)
!3176 = !DILocation(line: 1400, column: 19, scope: !3129, atomGroup: 13, atomRank: 2)
!3177 = !DILocation(line: 1401, column: 5, scope: !3129, atomGroup: 166, atomRank: 1)
!3178 = !DILocation(line: 1402, column: 16, scope: !3179)
!3179 = distinct !DILexicalBlock(scope: !3157, file: !3, line: 1402, column: 13)
!3180 = !DILocation(line: 1402, column: 22, scope: !3179, atomGroup: 17, atomRank: 2)
!3181 = !DILocation(line: 1402, column: 22, scope: !3179, atomGroup: 17, atomRank: 1)
!3182 = !DILocation(line: 1405, column: 24, scope: !3183, atomGroup: 19, atomRank: 1)
!3183 = distinct !DILexicalBlock(scope: !3157, file: !3, line: 1405, column: 13)
!3184 = !DILocation(line: 1405, column: 30, scope: !3183)
!3185 = !DILocation(line: 1405, column: 35, scope: !3183, atomGroup: 20, atomRank: 2)
!3186 = !DILocation(line: 1405, column: 24, scope: !3183, atomGroup: 20, atomRank: 1)
!3187 = !DILocation(line: 1411, column: 23, scope: !3157)
!3188 = !DILocation(line: 1411, column: 29, scope: !3157, atomGroup: 25, atomRank: 3)
!3189 = !DILocation(line: 1411, column: 20, scope: !3157, atomGroup: 25, atomRank: 2)
!3190 = !DILocation(line: 1411, column: 18, scope: !3157, atomGroup: 25, atomRank: 1)
!3191 = distinct !DIAssignID()
!3192 = !DILocation(line: 1412, column: 29, scope: !3157, atomGroup: 26, atomRank: 2)
!3193 = !DILocation(line: 1412, column: 18, scope: !3157, atomGroup: 26, atomRank: 1)
!3194 = distinct !DIAssignID()
!3195 = !DILocation(line: 1413, column: 18, scope: !3157, atomGroup: 27, atomRank: 1)
!3196 = distinct !DIAssignID()
!3197 = !DILocation(line: 1414, column: 9, scope: !3157, atomGroup: 164, atomRank: 1)
!3198 = !DILocation(line: 0, scope: !3153)
!3199 = !DILocation(line: 1423, column: 39, scope: !3153)
!3200 = !DILocation(line: 1423, column: 55, scope: !3153)
!3201 = !DILocation(line: 1423, column: 71, scope: !3153)
!3202 = !DILocation(line: 1423, column: 87, scope: !3153)
!3203 = !DILocation(line: 0, scope: !2781, inlinedAt: !3204)
!3204 = distinct !DILocation(line: 1423, column: 17, scope: !3153)
!3205 = !DILocation(line: 1240, column: 14, scope: !2781, inlinedAt: !3204, atomGroup: 168, atomRank: 1)
!3206 = !DILocation(line: 1241, column: 5, scope: !2781, inlinedAt: !3204)
!3207 = !DILocation(line: 1241, column: 14, scope: !2781, inlinedAt: !3204, atomGroup: 169, atomRank: 1)
!3208 = !DILocation(line: 1242, column: 11, scope: !2781, inlinedAt: !3204, atomGroup: 170, atomRank: 2)
!3209 = distinct !DIAssignID()
!3210 = !DILocation(line: 1243, column: 25, scope: !2781, inlinedAt: !3204)
!3211 = !DILocation(line: 1243, column: 17, scope: !2781, inlinedAt: !3204)
!3212 = !DILocation(line: 1243, column: 42, scope: !2781, inlinedAt: !3204)
!3213 = !DILocation(line: 1243, column: 34, scope: !2781, inlinedAt: !3204)
!3214 = !DILocation(line: 1243, column: 48, scope: !2781, inlinedAt: !3204)
!3215 = !DILocation(line: 1243, column: 31, scope: !2781, inlinedAt: !3204, atomGroup: 171, atomRank: 2)
!3216 = !DILocation(line: 1243, column: 14, scope: !2781, inlinedAt: !3204, atomGroup: 171, atomRank: 1)
!3217 = !DILocation(line: 1244, column: 26, scope: !2781, inlinedAt: !3204)
!3218 = !DILocation(line: 1244, column: 32, scope: !2781, inlinedAt: !3204)
!3219 = !DILocation(line: 1244, column: 17, scope: !2781, inlinedAt: !3204)
!3220 = !DILocation(line: 1244, column: 54, scope: !2781, inlinedAt: !3204)
!3221 = !DILocation(line: 1244, column: 60, scope: !2781, inlinedAt: !3204)
!3222 = !DILocation(line: 1244, column: 45, scope: !2781, inlinedAt: !3204)
!3223 = !DILocation(line: 1244, column: 70, scope: !2781, inlinedAt: !3204)
!3224 = !DILocation(line: 1244, column: 42, scope: !2781, inlinedAt: !3204, atomGroup: 172, atomRank: 2)
!3225 = !DILocation(line: 1244, column: 5, scope: !2781, inlinedAt: !3204)
!3226 = !DILocation(line: 1244, column: 14, scope: !2781, inlinedAt: !3204, atomGroup: 172, atomRank: 1)
!3227 = !DILocation(line: 1245, column: 11, scope: !2781, inlinedAt: !3204, atomGroup: 173, atomRank: 2)
!3228 = !DILocation(line: 1245, column: 11, scope: !2781, inlinedAt: !3204, atomGroup: 173, atomRank: 1)
!3229 = distinct !DIAssignID()
!3230 = !DILocation(line: 1425, column: 39, scope: !3153)
!3231 = !DILocation(line: 1425, column: 56, scope: !3153)
!3232 = !DILocation(line: 1425, column: 73, scope: !3153)
!3233 = !DILocation(line: 1425, column: 90, scope: !3153)
!3234 = !DILocation(line: 0, scope: !2781, inlinedAt: !3235)
!3235 = distinct !DILocation(line: 1425, column: 17, scope: !3153)
!3236 = !DILocation(line: 1240, column: 14, scope: !2781, inlinedAt: !3235, atomGroup: 174, atomRank: 1)
!3237 = !DILocation(line: 1241, column: 5, scope: !2781, inlinedAt: !3235)
!3238 = !DILocation(line: 1241, column: 14, scope: !2781, inlinedAt: !3235, atomGroup: 175, atomRank: 1)
!3239 = !DILocation(line: 1242, column: 11, scope: !2781, inlinedAt: !3235, atomGroup: 176, atomRank: 2)
!3240 = distinct !DIAssignID()
!3241 = !DILocation(line: 1243, column: 25, scope: !2781, inlinedAt: !3235)
!3242 = !DILocation(line: 1243, column: 17, scope: !2781, inlinedAt: !3235)
!3243 = !DILocation(line: 1243, column: 42, scope: !2781, inlinedAt: !3235)
!3244 = !DILocation(line: 1243, column: 34, scope: !2781, inlinedAt: !3235)
!3245 = !DILocation(line: 1243, column: 48, scope: !2781, inlinedAt: !3235)
!3246 = !DILocation(line: 1243, column: 31, scope: !2781, inlinedAt: !3235, atomGroup: 177, atomRank: 2)
!3247 = !DILocation(line: 1243, column: 14, scope: !2781, inlinedAt: !3235, atomGroup: 177, atomRank: 1)
!3248 = !DILocation(line: 1244, column: 26, scope: !2781, inlinedAt: !3235)
!3249 = !DILocation(line: 1244, column: 32, scope: !2781, inlinedAt: !3235)
!3250 = !DILocation(line: 1244, column: 17, scope: !2781, inlinedAt: !3235)
!3251 = !DILocation(line: 1244, column: 54, scope: !2781, inlinedAt: !3235)
!3252 = !DILocation(line: 1244, column: 60, scope: !2781, inlinedAt: !3235)
!3253 = !DILocation(line: 1244, column: 45, scope: !2781, inlinedAt: !3235)
!3254 = !DILocation(line: 1244, column: 70, scope: !2781, inlinedAt: !3235)
!3255 = !DILocation(line: 1244, column: 42, scope: !2781, inlinedAt: !3235, atomGroup: 178, atomRank: 2)
!3256 = !DILocation(line: 1244, column: 5, scope: !2781, inlinedAt: !3235)
!3257 = !DILocation(line: 1244, column: 14, scope: !2781, inlinedAt: !3235, atomGroup: 178, atomRank: 1)
!3258 = !DILocation(line: 1245, column: 11, scope: !2781, inlinedAt: !3235, atomGroup: 179, atomRank: 2)
!3259 = !DILocation(line: 1245, column: 11, scope: !2781, inlinedAt: !3235, atomGroup: 179, atomRank: 1)
!3260 = distinct !DIAssignID()
!3261 = !DILocation(line: 1414, column: 9, scope: !3157, atomGroup: 29, atomRank: 1)
!3262 = !DILocation(line: 1415, column: 20, scope: !3155, atomGroup: 30, atomRank: 2)
!3263 = !DILocation(line: 0, scope: !2744, inlinedAt: !3264)
!3264 = distinct !DILocation(line: 1416, column: 13, scope: !3155)
!3265 = !DILocation(line: 1223, column: 14, scope: !2744, inlinedAt: !3264, atomGroup: 1, atomRank: 1)
!3266 = !DILocation(line: 1224, column: 5, scope: !2744, inlinedAt: !3264)
!3267 = !DILocation(line: 1224, column: 14, scope: !2744, inlinedAt: !3264, atomGroup: 2, atomRank: 1)
!3268 = !DILocation(line: 1225, column: 11, scope: !2744, inlinedAt: !3264, atomGroup: 3, atomRank: 2)
!3269 = distinct !DIAssignID()
!3270 = !DILocation(line: 1226, column: 14, scope: !2744, inlinedAt: !3264, atomGroup: 4, atomRank: 1)
!3271 = !DILocation(line: 1227, column: 5, scope: !2744, inlinedAt: !3264)
!3272 = !DILocation(line: 1227, column: 14, scope: !2744, inlinedAt: !3264, atomGroup: 5, atomRank: 1)
!3273 = !DILocation(line: 1228, column: 11, scope: !2744, inlinedAt: !3264, atomGroup: 6, atomRank: 2)
!3274 = distinct !DIAssignID()
!3275 = !DILocation(line: 1229, column: 14, scope: !2744, inlinedAt: !3264, atomGroup: 7, atomRank: 1)
!3276 = !DILocation(line: 1230, column: 5, scope: !2744, inlinedAt: !3264)
!3277 = !DILocation(line: 1230, column: 14, scope: !2744, inlinedAt: !3264, atomGroup: 8, atomRank: 1)
!3278 = !DILocation(line: 1231, column: 11, scope: !2744, inlinedAt: !3264, atomGroup: 9, atomRank: 2)
!3279 = !DILocation(line: 1231, column: 11, scope: !2744, inlinedAt: !3264, atomGroup: 9, atomRank: 1)
!3280 = distinct !DIAssignID()
!3281 = !DILocation(line: 1417, column: 13, scope: !3155, atomGroup: 162, atomRank: 1)
!3282 = !DILocation(line: 1240, column: 14, scope: !2781, inlinedAt: !3204, atomGroup: 1, atomRank: 1)
!3283 = !DILocation(line: 1241, column: 14, scope: !2781, inlinedAt: !3204, atomGroup: 2, atomRank: 1)
!3284 = !DILocation(line: 1242, column: 11, scope: !2781, inlinedAt: !3204, atomGroup: 3, atomRank: 2)
!3285 = !DILocation(line: 1243, column: 31, scope: !2781, inlinedAt: !3204, atomGroup: 4, atomRank: 2)
!3286 = !DILocation(line: 1243, column: 14, scope: !2781, inlinedAt: !3204, atomGroup: 4, atomRank: 1)
!3287 = !DILocation(line: 1244, column: 42, scope: !2781, inlinedAt: !3204, atomGroup: 5, atomRank: 2)
!3288 = !DILocation(line: 1244, column: 14, scope: !2781, inlinedAt: !3204, atomGroup: 5, atomRank: 1)
!3289 = !DILocation(line: 1245, column: 11, scope: !2781, inlinedAt: !3204, atomGroup: 6, atomRank: 2)
!3290 = !DILocation(line: 1245, column: 11, scope: !2781, inlinedAt: !3204, atomGroup: 6, atomRank: 1)
!3291 = !DILocation(line: 1240, column: 14, scope: !2781, inlinedAt: !3235, atomGroup: 1, atomRank: 1)
!3292 = !DILocation(line: 1241, column: 14, scope: !2781, inlinedAt: !3235, atomGroup: 2, atomRank: 1)
!3293 = !DILocation(line: 1242, column: 11, scope: !2781, inlinedAt: !3235, atomGroup: 3, atomRank: 2)
!3294 = !DILocation(line: 1243, column: 31, scope: !2781, inlinedAt: !3235, atomGroup: 4, atomRank: 2)
!3295 = !DILocation(line: 1243, column: 14, scope: !2781, inlinedAt: !3235, atomGroup: 4, atomRank: 1)
!3296 = !DILocation(line: 1244, column: 42, scope: !2781, inlinedAt: !3235, atomGroup: 5, atomRank: 2)
!3297 = !DILocation(line: 1244, column: 14, scope: !2781, inlinedAt: !3235, atomGroup: 5, atomRank: 1)
!3298 = !DILocation(line: 1245, column: 11, scope: !2781, inlinedAt: !3235, atomGroup: 6, atomRank: 2)
!3299 = !DILocation(line: 1245, column: 11, scope: !2781, inlinedAt: !3235, atomGroup: 6, atomRank: 1)
!3300 = !DILocation(line: 1417, column: 38, scope: !3154, atomGroup: 38, atomRank: 2)
!3301 = !DILocation(line: 1417, column: 27, scope: !3154, atomGroup: 32, atomRank: 1)
!3302 = !DILocation(line: 1417, column: 13, scope: !3155, atomGroup: 33, atomRank: 1)
!3303 = distinct !{!3303, !3304, !3305, !3306}
!3304 = !DILocation(line: 1417, column: 13, scope: !3155)
!3305 = !DILocation(line: 1427, column: 13, scope: !3155)
!3306 = !{!"llvm.loop.peeled.count", i32 1}
!3307 = !DILocation(line: 1401, column: 40, scope: !3158, atomGroup: 42, atomRank: 2)
!3308 = !DILocation(line: 1401, column: 45, scope: !3158, atomGroup: 43, atomRank: 2)
!3309 = !DILocation(line: 1401, column: 30, scope: !3158, atomGroup: 15, atomRank: 1)
!3310 = !DILocation(line: 1401, column: 5, scope: !3129, atomGroup: 16, atomRank: 1)
!3311 = distinct !{!3311, !3312, !3313}
!3312 = !DILocation(line: 1401, column: 5, scope: !3129)
!3313 = !DILocation(line: 1430, column: 5, scope: !3129)
!3314 = !DILocation(line: 0, scope: !2734, inlinedAt: !3315)
!3315 = distinct !DILocation(line: 1431, column: 5, scope: !3129)
!3316 = !DILocation(line: 1218, column: 19, scope: !2734, inlinedAt: !3315)
!3317 = !DILocation(line: 1218, column: 5, scope: !2734, inlinedAt: !3315)
!3318 = !DILocation(line: 1432, column: 1, scope: !3129)
!3319 = !DILocation(line: 1432, column: 1, scope: !3129, atomGroup: 45, atomRank: 1)
!3320 = distinct !DISubprogram(name: "ScrWarp_Init", scope: !3, file: !3, line: 1435, type: !4, scopeLine: 1435, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3321, keyInstructions: true)
!3321 = !{!3322, !3323}
!3322 = !DILocalVariable(name: "i", scope: !3320, file: !3, line: 1436, type: !15)
!3323 = !DILocalVariable(name: "a", scope: !3320, file: !3, line: 1437, type: !43)
!3324 = !DILocation(line: 1439, column: 16, scope: !3320, atomGroup: 1, atomRank: 3)
!3325 = !DILocation(line: 1439, column: 16, scope: !3320, atomGroup: 1, atomRank: 2)
!3326 = !DILocation(line: 1439, column: 14, scope: !3320, atomGroup: 1, atomRank: 1)
!3327 = !DILocation(line: 1440, column: 5, scope: !3320)
!3328 = !DILocation(line: 0, scope: !3320)
!3329 = !DILocation(line: 1442, column: 22, scope: !3320, atomGroup: 3, atomRank: 3)
!3330 = !DILocation(line: 1442, column: 22, scope: !3320, atomGroup: 3, atomRank: 2)
!3331 = !DILocation(line: 1442, column: 5, scope: !3320)
!3332 = !DILocation(line: 1442, column: 20, scope: !3320, atomGroup: 3, atomRank: 1)
!3333 = !DILocation(line: 1443, column: 12, scope: !3320)
!3334 = !DILocation(line: 1443, column: 22, scope: !3320)
!3335 = !DILocation(line: 1443, column: 5, scope: !3320)
!3336 = !DILocation(line: 1444, column: 5, scope: !3320, atomGroup: 184, atomRank: 1)
!3337 = !DILocation(line: 1445, column: 31, scope: !3338, atomGroup: 7, atomRank: 2)
!3338 = distinct !DILexicalBlock(scope: !3339, file: !3, line: 1444, column: 30)
!3339 = distinct !DILexicalBlock(scope: !3320, file: !3, line: 1444, column: 5)
!3340 = !DILocation(line: 1445, column: 9, scope: !3338)
!3341 = !DILocation(line: 1445, column: 19, scope: !3338)
!3342 = !DILocation(line: 1445, column: 29, scope: !3338, atomGroup: 7, atomRank: 1)
!3343 = !DILocation(line: 1446, column: 31, scope: !3338, atomGroup: 8, atomRank: 2)
!3344 = !DILocation(line: 1446, column: 9, scope: !3338)
!3345 = !DILocation(line: 1446, column: 29, scope: !3338, atomGroup: 8, atomRank: 1)
!3346 = !DILocation(line: 1447, column: 11, scope: !3338, atomGroup: 9, atomRank: 2)
!3347 = !DILocation(line: 1448, column: 27, scope: !3348, atomGroup: 10, atomRank: 2)
!3348 = distinct !DILexicalBlock(scope: !3338, file: !3, line: 1448, column: 13)
!3349 = !DILocation(line: 1448, column: 27, scope: !3348, atomGroup: 10, atomRank: 1)
!3350 = !DILocation(line: 1444, column: 26, scope: !3339, atomGroup: 12, atomRank: 2)
!3351 = !DILocation(line: 1444, column: 19, scope: !3339, atomGroup: 5, atomRank: 1)
!3352 = !DILocation(line: 1444, column: 5, scope: !3320, atomGroup: 6, atomRank: 1)
!3353 = distinct !{!3353, !3354, !3355}
!3354 = !DILocation(line: 1444, column: 5, scope: !3320)
!3355 = !DILocation(line: 1451, column: 5, scope: !3320)
!3356 = !DILocation(line: 1452, column: 1, scope: !3320, atomGroup: 14, atomRank: 1)
!3357 = !DISubprogram(name: "Mathf_Sin", scope: !3358, file: !3358, line: 13, type: !3359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3358 = !DIFile(filename: "include/sys/mathf.h", directory: "/src")
!3359 = !DISubroutineType(types: !3360)
!3360 = !{!43, !43}
!3361 = !DISubprogram(name: "Mathf_Cos", scope: !3358, file: !3358, line: 15, type: !3359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3362 = distinct !DISubprogram(name: "ScrWarp_Term", scope: !3, file: !3, line: 1455, type: !4, scopeLine: 1455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!3363 = !DILocation(line: 1456, column: 9, scope: !3364)
!3364 = distinct !DILexicalBlock(scope: !3362, file: !3, line: 1456, column: 9)
!3365 = !DILocation(line: 1456, column: 18, scope: !3364, atomGroup: 1, atomRank: 2)
!3366 = !DILocation(line: 1456, column: 18, scope: !3364, atomGroup: 1, atomRank: 1)
!3367 = !DILocation(line: 1457, column: 29, scope: !3368)
!3368 = distinct !DILexicalBlock(scope: !3364, file: !3, line: 1456, column: 24)
!3369 = !DILocation(line: 1457, column: 19, scope: !3368)
!3370 = !DILocation(line: 1457, column: 9, scope: !3368)
!3371 = !DILocation(line: 1458, column: 19, scope: !3368)
!3372 = !DILocation(line: 1458, column: 9, scope: !3368)
!3373 = !DILocation(line: 1459, column: 18, scope: !3368, atomGroup: 2, atomRank: 1)
!3374 = !DILocation(line: 1460, column: 5, scope: !3368)
!3375 = !DILocation(line: 1461, column: 1, scope: !3362, atomGroup: 3, atomRank: 1)
!3376 = distinct !DISubprogram(name: "ScrWarp_Reset", scope: !3, file: !3, line: 1464, type: !4, scopeLine: 1464, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3377, keyInstructions: true)
!3377 = !{!3378, !3379}
!3378 = !DILocalVariable(name: "o", scope: !3376, file: !3, line: 1465, type: !2862)
!3379 = !DILocalVariable(name: "i", scope: !3376, file: !3, line: 1466, type: !15)
!3380 = !DILocation(line: 1465, column: 37, scope: !3376)
!3381 = !DILocation(line: 1465, column: 47, scope: !3376, atomGroup: 1, atomRank: 2)
!3382 = !DILocation(line: 0, scope: !3376)
!3383 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 5, atomRank: 1)
!3384 = distinct !DILexicalBlock(scope: !3385, file: !3, line: 1468, column: 35)
!3385 = distinct !DILexicalBlock(scope: !3376, file: !3, line: 1468, column: 5)
!3386 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 7, atomRank: 2)
!3387 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 187, atomRank: 1)
!3388 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 189, atomRank: 2)
!3389 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 192, atomRank: 1)
!3390 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 194, atomRank: 2)
!3391 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 197, atomRank: 1)
!3392 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 199, atomRank: 2)
!3393 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 202, atomRank: 1)
!3394 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 204, atomRank: 2)
!3395 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 207, atomRank: 1)
!3396 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 209, atomRank: 2)
!3397 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 212, atomRank: 1)
!3398 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 214, atomRank: 2)
!3399 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 217, atomRank: 1)
!3400 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 219, atomRank: 2)
!3401 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 222, atomRank: 1)
!3402 = !DILocation(line: 1468, column: 31, scope: !3385, atomGroup: 224, atomRank: 2)
!3403 = !DILocation(line: 1469, column: 18, scope: !3384, atomGroup: 227, atomRank: 1)
!3404 = !DILocation(line: 1471, column: 5, scope: !3376)
!3405 = !DILocation(line: 1471, column: 15, scope: !3376)
!3406 = !DILocation(line: 1471, column: 24, scope: !3376, atomGroup: 9, atomRank: 1)
!3407 = !DILocation(line: 1472, column: 5, scope: !3376)
!3408 = !DILocation(line: 1472, column: 24, scope: !3376, atomGroup: 10, atomRank: 1)
!3409 = !DILocation(line: 1473, column: 1, scope: !3376, atomGroup: 11, atomRank: 1)
!3410 = distinct !DISubprogram(name: "ScrWarp_UpdateAll", scope: !3, file: !3, line: 1476, type: !4, scopeLine: 1476, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3411, keyInstructions: true)
!3411 = !{!3412, !3413, !3414, !3415, !3416, !3417}
!3412 = !DILocalVariable(name: "m", scope: !3410, file: !3, line: 1477, type: !80)
!3413 = !DILocalVariable(name: "v", scope: !3410, file: !3, line: 1478, type: !46)
!3414 = !DILocalVariable(name: "o", scope: !3410, file: !3, line: 1479, type: !2862)
!3415 = !DILocalVariable(name: "i", scope: !3410, file: !3, line: 1480, type: !15)
!3416 = !DILocalVariable(name: "x", scope: !3410, file: !3, line: 1481, type: !43)
!3417 = !DILocalVariable(name: "y", scope: !3410, file: !3, line: 1482, type: !43)
!3418 = distinct !DIAssignID()
!3419 = !DILocation(line: 0, scope: !3410)
!3420 = distinct !DIAssignID()
!3421 = !DILocation(line: 1477, column: 5, scope: !3410)
!3422 = !DILocation(line: 1478, column: 5, scope: !3410)
!3423 = !DILocation(line: 1479, column: 37, scope: !3410)
!3424 = !DILocation(line: 1479, column: 47, scope: !3410, atomGroup: 1, atomRank: 2)
!3425 = !DILocation(line: 1484, column: 5, scope: !3410, atomGroup: 234, atomRank: 1)
!3426 = !DILocation(line: 1485, column: 16, scope: !3427)
!3427 = distinct !DILexicalBlock(scope: !3428, file: !3, line: 1485, column: 13)
!3428 = distinct !DILexicalBlock(scope: !3429, file: !3, line: 1484, column: 35)
!3429 = distinct !DILexicalBlock(scope: !3410, file: !3, line: 1484, column: 5)
!3430 = !DILocation(line: 1485, column: 22, scope: !3427, atomGroup: 5, atomRank: 2)
!3431 = !DILocation(line: 1485, column: 22, scope: !3427, atomGroup: 5, atomRank: 1)
!3432 = !DILocation(line: 1488, column: 24, scope: !3433)
!3433 = distinct !DILexicalBlock(scope: !3428, file: !3, line: 1488, column: 13)
!3434 = !DILocation(line: 1488, column: 24, scope: !3433, atomGroup: 7, atomRank: 2)
!3435 = !DILocation(line: 1488, column: 13, scope: !3433, atomGroup: 7, atomRank: 1)
!3436 = !DILocation(line: 1489, column: 17, scope: !3437)
!3437 = distinct !DILexicalBlock(scope: !3438, file: !3, line: 1489, column: 17)
!3438 = distinct !DILexicalBlock(scope: !3433, file: !3, line: 1488, column: 30)
!3439 = !DILocation(line: 1489, column: 17, scope: !3437, atomGroup: 8, atomRank: 2)
!3440 = !DILocation(line: 1489, column: 40, scope: !3437, atomGroup: 8, atomRank: 1)
!3441 = !DILocation(line: 1489, column: 44, scope: !3437)
!3442 = !DILocation(line: 1489, column: 44, scope: !3437, atomGroup: 9, atomRank: 2)
!3443 = !DILocation(line: 1489, column: 40, scope: !3437, atomGroup: 9, atomRank: 1)
!3444 = !DILocation(line: 1490, column: 31, scope: !3445)
!3445 = distinct !DILexicalBlock(scope: !3437, file: !3, line: 1489, column: 69)
!3446 = !DILocation(line: 1490, column: 49, scope: !3445)
!3447 = !DILocation(line: 1490, column: 60, scope: !3445)
!3448 = !DILocation(line: 1490, column: 30, scope: !3445)
!3449 = !DILocation(line: 1490, column: 17, scope: !3445)
!3450 = !DILocation(line: 1491, column: 13, scope: !3445)
!3451 = !DILocation(line: 1492, column: 17, scope: !3452)
!3452 = distinct !DILexicalBlock(scope: !3437, file: !3, line: 1491, column: 20)
!3453 = !DILocation(line: 1494, column: 40, scope: !3438)
!3454 = !DILocation(line: 1494, column: 36, scope: !3438)
!3455 = !DILocation(line: 1494, column: 13, scope: !3438)
!3456 = !DILocation(line: 1495, column: 31, scope: !3438)
!3457 = !DILocation(line: 1495, column: 27, scope: !3438)
!3458 = !DILocation(line: 1495, column: 13, scope: !3438)
!3459 = !DILocation(line: 0, scope: !2927, inlinedAt: !3460)
!3460 = distinct !DILocation(line: 1496, column: 18, scope: !3461)
!3461 = distinct !DILexicalBlock(scope: !3438, file: !3, line: 1496, column: 17)
!3462 = !DILocation(line: 1284, column: 17, scope: !2932, inlinedAt: !3460)
!3463 = !DILocation(line: 1284, column: 19, scope: !2932, inlinedAt: !3460, atomGroup: 1, atomRank: 2)
!3464 = !DILocation(line: 1284, column: 19, scope: !2932, inlinedAt: !3460, atomGroup: 1, atomRank: 1)
!3465 = !DILocation(line: 1287, column: 34, scope: !2936, inlinedAt: !3460)
!3466 = !DILocation(line: 1287, column: 23, scope: !2936, inlinedAt: !3460, atomGroup: 3, atomRank: 2)
!3467 = !DILocation(line: 1287, column: 23, scope: !2936, inlinedAt: !3460, atomGroup: 3, atomRank: 1)
!3468 = !DILocation(line: 1293, column: 34, scope: !2940, inlinedAt: !3460)
!3469 = !DILocation(line: 1293, column: 23, scope: !2940, inlinedAt: !3460, atomGroup: 7, atomRank: 2)
!3470 = !DILocation(line: 1293, column: 23, scope: !2940, inlinedAt: !3460, atomGroup: 7, atomRank: 1)
!3471 = !DILocation(line: 1497, column: 30, scope: !3472)
!3472 = distinct !DILexicalBlock(scope: !3461, file: !3, line: 1496, column: 50)
!3473 = !DILocation(line: 0, scope: !2915, inlinedAt: !3474)
!3474 = distinct !DILocation(line: 1497, column: 17, scope: !3472)
!3475 = !DILocation(line: 1274, column: 14, scope: !2915, inlinedAt: !3474, atomGroup: 1, atomRank: 1)
!3476 = !DILocation(line: 1275, column: 12, scope: !2923, inlinedAt: !3474)
!3477 = !DILocation(line: 1275, column: 17, scope: !2923, inlinedAt: !3474, atomGroup: 2, atomRank: 2)
!3478 = !DILocation(line: 0, scope: !2923, inlinedAt: !3474)
!3479 = !DILocation(line: 1498, column: 17, scope: !3472, atomGroup: 11, atomRank: 1)
!3480 = !DILocation(line: 1500, column: 25, scope: !3438, atomGroup: 12, atomRank: 2)
!3481 = !DILocation(line: 1500, column: 25, scope: !3438, atomGroup: 12, atomRank: 1)
!3482 = !DILocation(line: 1501, column: 27, scope: !3438)
!3483 = !DILocation(line: 1501, column: 29, scope: !3438, atomGroup: 13, atomRank: 2)
!3484 = !DILocation(line: 1502, column: 25, scope: !3438, atomGroup: 14, atomRank: 1)
!3485 = !DILocation(line: 1504, column: 16, scope: !3438)
!3486 = !DILocation(line: 1504, column: 19, scope: !3438, atomGroup: 16, atomRank: 1)
!3487 = !DILocation(line: 1505, column: 16, scope: !3438)
!3488 = !DILocation(line: 1505, column: 19, scope: !3438, atomGroup: 17, atomRank: 1)
!3489 = !DILocation(line: 1506, column: 17, scope: !3490)
!3490 = distinct !DILexicalBlock(scope: !3438, file: !3, line: 1506, column: 17)
!3491 = !DILocation(line: 1506, column: 17, scope: !3490, atomGroup: 18, atomRank: 2)
!3492 = !DILocation(line: 1506, column: 40, scope: !3490, atomGroup: 18, atomRank: 1)
!3493 = !DILocation(line: 1506, column: 44, scope: !3490)
!3494 = !DILocation(line: 1506, column: 44, scope: !3490, atomGroup: 19, atomRank: 2)
!3495 = !DILocation(line: 1506, column: 68, scope: !3490, atomGroup: 19, atomRank: 1)
!3496 = !DILocation(line: 1506, column: 74, scope: !3490)
!3497 = !DILocation(line: 1506, column: 79, scope: !3490, atomGroup: 20, atomRank: 2)
!3498 = !DILocation(line: 1506, column: 68, scope: !3490, atomGroup: 20, atomRank: 1)
!3499 = !DILocation(line: 1507, column: 29, scope: !3500)
!3500 = distinct !DILexicalBlock(scope: !3490, file: !3, line: 1506, column: 85)
!3501 = !DILocation(line: 1507, column: 29, scope: !3500, atomGroup: 21, atomRank: 2)
!3502 = !DILocation(line: 1507, column: 29, scope: !3500, atomGroup: 21, atomRank: 1)
!3503 = !DILocation(line: 1508, column: 13, scope: !3500)
!3504 = !DILocation(line: 1509, column: 22, scope: !3438)
!3505 = !DILocation(line: 1509, column: 22, scope: !3438, atomGroup: 22, atomRank: 2)
!3506 = !DILocation(line: 1509, column: 22, scope: !3438, atomGroup: 22, atomRank: 1)
!3507 = !DILocation(line: 1510, column: 9, scope: !3438)
!3508 = !DILocation(line: 1511, column: 22, scope: !3428)
!3509 = !DILocation(line: 1511, column: 9, scope: !3428)
!3510 = !DILocation(line: 1512, column: 5, scope: !3428, atomGroup: 25, atomRank: 1)
!3511 = !DILocation(line: 1484, column: 26, scope: !3429, atomGroup: 23, atomRank: 2)
!3512 = !DILocation(line: 1484, column: 31, scope: !3429, atomGroup: 24, atomRank: 2)
!3513 = !DILocation(line: 1484, column: 19, scope: !3429, atomGroup: 3, atomRank: 1)
!3514 = !DILocation(line: 1484, column: 5, scope: !3410, atomGroup: 4, atomRank: 1)
!3515 = distinct !{!3515, !3516, !3517}
!3516 = !DILocation(line: 1484, column: 5, scope: !3410)
!3517 = !DILocation(line: 1512, column: 5, scope: !3410)
!3518 = !DILocation(line: 1513, column: 1, scope: !3410)
!3519 = !DILocation(line: 1513, column: 1, scope: !3410, atomGroup: 26, atomRank: 1)
!3520 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !722, file: !722, line: 269, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3521 = !DISubprogram(name: "BtlScene_IsSingleView", scope: !3522, file: !3522, line: 153, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3522 = !DIFile(filename: "include/battle/btl_scene.h", directory: "/src")
!3523 = !DISubprogram(name: "Mtx_Copy", scope: !3, file: !3, line: 54, type: !1314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3524 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !3, file: !3, line: 55, type: !3525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3525 = !DISubroutineType(types: !3526)
!3526 = !{null, !1316}
!3527 = !DISubprogram(name: "Mtx_ProjectInt", scope: !3, file: !3, line: 56, type: !3528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3528 = !DISubroutineType(types: !3529)
!3529 = !{null, !940, !1316, !940}
!3530 = !DISubprogram(name: "IVec4_ToFloat", scope: !3, file: !3, line: 57, type: !979, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3531 = distinct !DISubprogram(name: "ScrWarp_DrawAll", scope: !3, file: !3, line: 1516, type: !4, scopeLine: 1516, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!3532 = !DILocation(line: 1517, column: 10, scope: !3533)
!3533 = distinct !DILexicalBlock(scope: !3531, file: !3, line: 1517, column: 9)
!3534 = !DILocation(line: 1517, column: 10, scope: !3533, atomGroup: 1, atomRank: 2)
!3535 = !DILocation(line: 1517, column: 33, scope: !3533, atomGroup: 1, atomRank: 1)
!3536 = !DILocation(line: 1517, column: 36, scope: !3533)
!3537 = !DILocation(line: 1517, column: 36, scope: !3533, atomGroup: 2, atomRank: 2)
!3538 = !DILocation(line: 1517, column: 33, scope: !3533, atomGroup: 2, atomRank: 1)
!3539 = !DILocation(line: 1518, column: 9, scope: !3540)
!3540 = distinct !DILexicalBlock(scope: !3533, file: !3, line: 1517, column: 61)
!3541 = !DILocation(line: 1519, column: 5, scope: !3540)
!3542 = !DILocation(line: 1520, column: 13, scope: !3543)
!3543 = distinct !DILexicalBlock(scope: !3544, file: !3, line: 1520, column: 13)
!3544 = distinct !DILexicalBlock(scope: !3533, file: !3, line: 1519, column: 12)
!3545 = !DILocation(line: 1520, column: 23, scope: !3543)
!3546 = !DILocation(line: 1520, column: 32, scope: !3543, atomGroup: 3, atomRank: 2)
!3547 = !DILocation(line: 1520, column: 32, scope: !3543, atomGroup: 3, atomRank: 1)
!3548 = !DILocation(line: 1521, column: 13, scope: !3549)
!3549 = distinct !DILexicalBlock(scope: !3543, file: !3, line: 1520, column: 37)
!3550 = !DILocation(line: 1523, column: 13, scope: !3551)
!3551 = distinct !DILexicalBlock(scope: !3544, file: !3, line: 1523, column: 13)
!3552 = !DILocation(line: 1522, column: 9, scope: !3549)
!3553 = !DILocation(line: 1523, column: 32, scope: !3551, atomGroup: 4, atomRank: 2)
!3554 = !DILocation(line: 1523, column: 32, scope: !3551, atomGroup: 4, atomRank: 1)
!3555 = !DILocation(line: 1524, column: 13, scope: !3556)
!3556 = distinct !DILexicalBlock(scope: !3551, file: !3, line: 1523, column: 37)
!3557 = !DILocation(line: 1525, column: 9, scope: !3556)
!3558 = !DILocation(line: 1527, column: 1, scope: !3531, atomGroup: 5, atomRank: 1)
!3559 = distinct !DISubprogram(name: "ScrWarp_Update", scope: !3, file: !3, line: 1530, type: !4, scopeLine: 1530, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!3560 = !DILocation(line: 1531, column: 9, scope: !3561)
!3561 = distinct !DILexicalBlock(scope: !3559, file: !3, line: 1531, column: 9)
!3562 = !DILocation(line: 1531, column: 19, scope: !3561)
!3563 = !DILocation(line: 1531, column: 28, scope: !3561, atomGroup: 1, atomRank: 2)
!3564 = !DILocation(line: 1531, column: 32, scope: !3561, atomGroup: 1, atomRank: 1)
!3565 = !DILocation(line: 1531, column: 35, scope: !3561)
!3566 = !DILocation(line: 1531, column: 54, scope: !3561, atomGroup: 2, atomRank: 2)
!3567 = !DILocation(line: 1531, column: 32, scope: !3561, atomGroup: 2, atomRank: 1)
!3568 = !DILocation(line: 1532, column: 15, scope: !3569)
!3569 = distinct !DILexicalBlock(scope: !3570, file: !3, line: 1532, column: 13)
!3570 = distinct !DILexicalBlock(scope: !3561, file: !3, line: 1531, column: 59)
!3571 = !DILocation(line: 1532, column: 33, scope: !3569)
!3572 = !DILocation(line: 1532, column: 39, scope: !3569)
!3573 = !DILocation(line: 1532, column: 39, scope: !3569, atomGroup: 3, atomRank: 2)
!3574 = !DILocation(line: 1532, column: 13, scope: !3569, atomGroup: 3, atomRank: 1)
!3575 = !DILocation(line: 1533, column: 13, scope: !3576)
!3576 = distinct !DILexicalBlock(scope: !3569, file: !3, line: 1532, column: 49)
!3577 = !DILocation(line: 1534, column: 9, scope: !3576)
!3578 = !DILocation(line: 1517, column: 10, scope: !3533, inlinedAt: !3579)
!3579 = distinct !DILocation(line: 1535, column: 9, scope: !3570)
!3580 = !DILocation(line: 1517, column: 10, scope: !3533, inlinedAt: !3579, atomGroup: 1, atomRank: 2)
!3581 = !DILocation(line: 1517, column: 33, scope: !3533, inlinedAt: !3579, atomGroup: 1, atomRank: 1)
!3582 = !DILocation(line: 1517, column: 36, scope: !3533, inlinedAt: !3579)
!3583 = !DILocation(line: 1517, column: 36, scope: !3533, inlinedAt: !3579, atomGroup: 2, atomRank: 2)
!3584 = !DILocation(line: 1517, column: 33, scope: !3533, inlinedAt: !3579, atomGroup: 2, atomRank: 1)
!3585 = !DILocation(line: 1518, column: 9, scope: !3540, inlinedAt: !3579)
!3586 = !DILocation(line: 1519, column: 5, scope: !3540, inlinedAt: !3579)
!3587 = !DILocation(line: 1520, column: 13, scope: !3543, inlinedAt: !3579)
!3588 = !DILocation(line: 1520, column: 23, scope: !3543, inlinedAt: !3579)
!3589 = !DILocation(line: 1520, column: 32, scope: !3543, inlinedAt: !3579, atomGroup: 3, atomRank: 2)
!3590 = !DILocation(line: 1520, column: 32, scope: !3543, inlinedAt: !3579, atomGroup: 3, atomRank: 1)
!3591 = !DILocation(line: 1521, column: 13, scope: !3549, inlinedAt: !3579)
!3592 = !DILocation(line: 1523, column: 13, scope: !3551, inlinedAt: !3579)
!3593 = !DILocation(line: 1522, column: 9, scope: !3549, inlinedAt: !3579)
!3594 = !DILocation(line: 1523, column: 32, scope: !3551, inlinedAt: !3579, atomGroup: 4, atomRank: 2)
!3595 = !DILocation(line: 1523, column: 32, scope: !3551, inlinedAt: !3579, atomGroup: 4, atomRank: 1)
!3596 = !DILocation(line: 1524, column: 13, scope: !3556, inlinedAt: !3579)
!3597 = !DILocation(line: 1525, column: 9, scope: !3556, inlinedAt: !3579)
!3598 = !DILocation(line: 1537, column: 1, scope: !3559, atomGroup: 4, atomRank: 1)
!3599 = distinct !DISubprogram(name: "ScrWarp_Spawn", scope: !3, file: !3, line: 1542, type: !3600, scopeLine: 1542, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3602, keyInstructions: true)
!3600 = !DISubroutineType(types: !3601)
!3601 = !{!15, !15, !940, !43, !43, !43, !43, !43}
!3602 = !{!3603, !3604, !3605, !3606, !3607, !3608, !3609, !3610, !3611, !3612}
!3603 = !DILocalVariable(name: "view", arg: 1, scope: !3599, file: !3, line: 1542, type: !15)
!3604 = !DILocalVariable(name: "pos", arg: 2, scope: !3599, file: !3, line: 1542, type: !940)
!3605 = !DILocalVariable(name: "seconds", arg: 3, scope: !3599, file: !3, line: 1542, type: !43)
!3606 = !DILocalVariable(name: "radius", arg: 4, scope: !3599, file: !3, line: 1542, type: !43)
!3607 = !DILocalVariable(name: "width", arg: 5, scope: !3599, file: !3, line: 1542, type: !43)
!3608 = !DILocalVariable(name: "speed", arg: 6, scope: !3599, file: !3, line: 1542, type: !43)
!3609 = !DILocalVariable(name: "jitter", arg: 7, scope: !3599, file: !3, line: 1542, type: !43)
!3610 = !DILocalVariable(name: "o", scope: !3599, file: !3, line: 1543, type: !2862)
!3611 = !DILocalVariable(name: "i", scope: !3599, file: !3, line: 1544, type: !15)
!3612 = !DILocalVariable(name: "base", scope: !3599, file: !3, line: 1545, type: !43)
!3613 = !DILocation(line: 0, scope: !3599)
!3614 = !DILocation(line: 0, scope: !2824, inlinedAt: !3615)
!3615 = distinct !DILocation(line: 1543, column: 37, scope: !3599)
!3616 = !DILocation(line: 1250, column: 36, scope: !2824, inlinedAt: !3615, atomGroup: 1, atomRank: 2)
!3617 = !DILocation(line: 1255, column: 14, scope: !2824, inlinedAt: !3615, atomGroup: 3, atomRank: 2)
!3618 = !DILocation(line: 1257, column: 16, scope: !2874, inlinedAt: !3615)
!3619 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 7, atomRank: 2)
!3620 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 7, atomRank: 1)
!3621 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 11, atomRank: 2)
!3622 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 113, atomRank: 2)
!3623 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 113, atomRank: 1)
!3624 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 115, atomRank: 2)
!3625 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 118, atomRank: 2)
!3626 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 118, atomRank: 1)
!3627 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 120, atomRank: 2)
!3628 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 123, atomRank: 2)
!3629 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 123, atomRank: 1)
!3630 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 125, atomRank: 2)
!3631 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 128, atomRank: 2)
!3632 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 128, atomRank: 1)
!3633 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 130, atomRank: 2)
!3634 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 133, atomRank: 2)
!3635 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 133, atomRank: 1)
!3636 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 135, atomRank: 2)
!3637 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 138, atomRank: 2)
!3638 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 138, atomRank: 1)
!3639 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 140, atomRank: 2)
!3640 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 143, atomRank: 2)
!3641 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 143, atomRank: 1)
!3642 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 145, atomRank: 2)
!3643 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 148, atomRank: 2)
!3644 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 148, atomRank: 1)
!3645 = !DILocation(line: 1256, column: 31, scope: !2876, inlinedAt: !3615, atomGroup: 150, atomRank: 2)
!3646 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 153, atomRank: 2)
!3647 = !DILocation(line: 1257, column: 22, scope: !2874, inlinedAt: !3615, atomGroup: 153, atomRank: 1)
!3648 = !DILocation(line: 1262, column: 15, scope: !2907, inlinedAt: !3615, atomGroup: 13, atomRank: 2)
!3649 = !DILocation(line: 1262, column: 15, scope: !2907, inlinedAt: !3615, atomGroup: 13, atomRank: 1)
!3650 = !DILocation(line: 1263, column: 18, scope: !2910, inlinedAt: !3615, atomGroup: 14, atomRank: 2)
!3651 = !DILocation(line: 0, scope: !2910, inlinedAt: !3615)
!3652 = !DILocation(line: 1550, column: 8, scope: !3599)
!3653 = !DILocation(line: 1550, column: 13, scope: !3599, atomGroup: 4, atomRank: 1)
!3654 = !DILocation(line: 1551, column: 14, scope: !3599)
!3655 = !DILocation(line: 1551, column: 14, scope: !3599, atomGroup: 5, atomRank: 2)
!3656 = !DILocation(line: 1551, column: 14, scope: !3599, atomGroup: 5, atomRank: 1)
!3657 = !DILocation(line: 1552, column: 23, scope: !3599, atomGroup: 6, atomRank: 2)
!3658 = !DILocation(line: 1552, column: 8, scope: !3599)
!3659 = !DILocation(line: 1552, column: 13, scope: !3599, atomGroup: 6, atomRank: 1)
!3660 = !DILocation(line: 1553, column: 19, scope: !3599)
!3661 = !DILocation(line: 1553, column: 15, scope: !3599)
!3662 = !DILocation(line: 1553, column: 5, scope: !3599)
!3663 = !DILocation(line: 1554, column: 8, scope: !3599)
!3664 = !DILocation(line: 1554, column: 15, scope: !3599, atomGroup: 7, atomRank: 1)
!3665 = !DILocation(line: 1555, column: 8, scope: !3599)
!3666 = !DILocation(line: 1555, column: 14, scope: !3599, atomGroup: 8, atomRank: 1)
!3667 = !DILocation(line: 1556, column: 8, scope: !3599)
!3668 = !DILocation(line: 1556, column: 17, scope: !3599, atomGroup: 9, atomRank: 1)
!3669 = !DILocation(line: 1557, column: 8, scope: !3599)
!3670 = !DILocation(line: 1557, column: 14, scope: !3599, atomGroup: 10, atomRank: 1)
!3671 = !DILocation(line: 1558, column: 8, scope: !3599)
!3672 = !DILocation(line: 1558, column: 14, scope: !3599, atomGroup: 11, atomRank: 1)
!3673 = !DILocation(line: 1559, column: 48, scope: !3599)
!3674 = !DILocation(line: 1559, column: 19, scope: !3599, atomGroup: 12, atomRank: 2)
!3675 = !DILocation(line: 1559, column: 8, scope: !3599)
!3676 = !DILocation(line: 1559, column: 17, scope: !3599, atomGroup: 12, atomRank: 1)
!3677 = !DILocation(line: 1560, column: 25, scope: !3599)
!3678 = !DILocation(line: 1560, column: 41, scope: !3599, atomGroup: 13, atomRank: 2)
!3679 = !DILocation(line: 1560, column: 8, scope: !3599)
!3680 = !DILocation(line: 1560, column: 17, scope: !3599, atomGroup: 13, atomRank: 1)
!3681 = !DILocation(line: 1561, column: 35, scope: !3599)
!3682 = !DILocation(line: 1561, column: 26, scope: !3599, atomGroup: 14, atomRank: 2)
!3683 = !DILocation(line: 1563, column: 31, scope: !3684)
!3684 = distinct !DILexicalBlock(scope: !3685, file: !3, line: 1562, column: 30)
!3685 = distinct !DILexicalBlock(scope: !3599, file: !3, line: 1562, column: 5)
!3686 = !DILocation(line: 1563, column: 46, scope: !3684)
!3687 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 18, atomRank: 2)
!3688 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 18, atomRank: 1)
!3689 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 239, atomRank: 2)
!3690 = !DILocation(line: 1563, column: 9, scope: !3684)
!3691 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 239, atomRank: 1)
!3692 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 243, atomRank: 2)
!3693 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 243, atomRank: 1)
!3694 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 247, atomRank: 2)
!3695 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 247, atomRank: 1)
!3696 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 251, atomRank: 2)
!3697 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 251, atomRank: 1)
!3698 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 255, atomRank: 2)
!3699 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 255, atomRank: 1)
!3700 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 259, atomRank: 2)
!3701 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 259, atomRank: 1)
!3702 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 263, atomRank: 2)
!3703 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 263, atomRank: 1)
!3704 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 267, atomRank: 2)
!3705 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 267, atomRank: 1)
!3706 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 271, atomRank: 2)
!3707 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 271, atomRank: 1)
!3708 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 275, atomRank: 2)
!3709 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 275, atomRank: 1)
!3710 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 279, atomRank: 2)
!3711 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 279, atomRank: 1)
!3712 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 283, atomRank: 2)
!3713 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 283, atomRank: 1)
!3714 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 287, atomRank: 2)
!3715 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 287, atomRank: 1)
!3716 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 291, atomRank: 2)
!3717 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 291, atomRank: 1)
!3718 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 295, atomRank: 2)
!3719 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 295, atomRank: 1)
!3720 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 299, atomRank: 2)
!3721 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 299, atomRank: 1)
!3722 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 303, atomRank: 2)
!3723 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 303, atomRank: 1)
!3724 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 307, atomRank: 2)
!3725 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 307, atomRank: 1)
!3726 = !DILocation(line: 1563, column: 29, scope: !3684, atomGroup: 311, atomRank: 2)
!3727 = !DILocation(line: 1563, column: 22, scope: !3684, atomGroup: 311, atomRank: 1)
!3728 = !DILocation(line: 1566, column: 1, scope: !3599, atomGroup: 22, atomRank: 1)
!3729 = !DISubprogram(name: "Rand_Float01", scope: !1405, file: !1405, line: 9, type: !3730, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3730 = !DISubroutineType(types: !3731)
!3731 = !{!43}
!3732 = distinct !DISubprogram(name: "StgFog_SetupTex", scope: !3, file: !3, line: 1569, type: !3733, scopeLine: 1569, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3775, keyInstructions: true)
!3733 = !DISubroutineType(types: !3734)
!3734 = !{null, !3735, !784}
!3735 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3736, size: 64)
!3736 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgFog", file: !100, line: 179, baseType: !3737)
!3737 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgFog", file: !100, line: 166, size: 12288, elements: !3738)
!3738 = !{!3739, !3743, !3744, !3748, !3749, !3753, !3754, !3758, !3768, !3769, !3770, !3771}
!3739 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !3737, file: !100, line: 167, baseType: !3740, size: 9344)
!3740 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 9344, elements: !3741)
!3741 = !{!3742}
!3742 = !DISubrange(count: 1168)
!3743 = !DIDerivedType(tag: DW_TAG_member, name: "clutSrc", scope: !3737, file: !100, line: 168, baseType: !55, size: 32, offset: 9344)
!3744 = !DIDerivedType(tag: DW_TAG_member, name: "load", scope: !3737, file: !100, line: 169, baseType: !3745, size: 256, offset: 9376)
!3745 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 256, elements: !3746)
!3746 = !{!3747}
!3747 = !DISubrange(count: 32)
!3748 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !3737, file: !100, line: 170, baseType: !784, size: 16, offset: 9632)
!3749 = !DIDerivedType(tag: DW_TAG_member, name: "unk4B6", scope: !3737, file: !100, line: 171, baseType: !3750, size: 80, offset: 9648)
!3750 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 80, elements: !3751)
!3751 = !{!3752}
!3752 = !DISubrange(count: 10)
!3753 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !3737, file: !100, line: 172, baseType: !55, size: 32, offset: 9728)
!3754 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C4", scope: !3737, file: !100, line: 173, baseType: !3755, size: 480, offset: 9760)
!3755 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 480, elements: !3756)
!3756 = !{!3757}
!3757 = !DISubrange(count: 60)
!3758 = !DIDerivedType(tag: DW_TAG_member, name: "pt", scope: !3737, file: !100, line: 174, baseType: !3759, size: 1536, offset: 10240)
!3759 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3760, size: 1536, elements: !3137)
!3760 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgFogPoint", file: !100, line: 156, baseType: !3761)
!3761 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgFogPoint", file: !100, line: 153, size: 512, elements: !3762)
!3762 = !{!3763, !3764}
!3763 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !3761, file: !100, line: 154, baseType: !46, size: 128)
!3764 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !3761, file: !100, line: 155, baseType: !3765, size: 384, offset: 128)
!3765 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 384, elements: !3766)
!3766 = !{!3767}
!3767 = !DISubrange(count: 48)
!3768 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C0", scope: !3737, file: !100, line: 175, baseType: !170, size: 128, offset: 11776)
!3769 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !3737, file: !100, line: 176, baseType: !57, size: 32, offset: 11904)
!3770 = !DIDerivedType(tag: DW_TAG_member, name: "clearLast", scope: !3737, file: !100, line: 177, baseType: !15, size: 32, offset: 11936)
!3771 = !DIDerivedType(tag: DW_TAG_member, name: "unk5D8", scope: !3737, file: !100, line: 178, baseType: !3772, size: 320, offset: 11968)
!3772 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 320, elements: !3773)
!3773 = !{!3774}
!3774 = !DISubrange(count: 40)
!3775 = !{!3776, !3777}
!3776 = !DILocalVariable(name: "tone", arg: 1, scope: !3732, file: !3, line: 1569, type: !3735)
!3777 = !DILocalVariable(name: "arg", arg: 2, scope: !3732, file: !3, line: 1569, type: !784)
!3778 = !DILocation(line: 0, scope: !3732)
!3779 = !DILocation(line: 1570, column: 5, scope: !3732)
!3780 = !DILocation(line: 1571, column: 24, scope: !3732)
!3781 = !DILocation(line: 1571, column: 24, scope: !3732, atomGroup: 1, atomRank: 2)
!3782 = !DILocation(line: 1571, column: 11, scope: !3732)
!3783 = !DILocation(line: 1571, column: 16, scope: !3732, atomGroup: 1, atomRank: 1)
!3784 = !DILocation(line: 1572, column: 1, scope: !3732, atomGroup: 2, atomRank: 1)
!3785 = !DISubprogram(name: "GfxClut_InitPacket", scope: !3, file: !3, line: 49, type: !3786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3786 = !DISubroutineType(types: !3787)
!3787 = !{null, !406, !784}
!3788 = distinct !DISubprogram(name: "StgFog_BuildClut", scope: !3, file: !3, line: 1575, type: !3789, scopeLine: 1575, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3792, keyInstructions: true)
!3789 = !DISubroutineType(types: !3790)
!3790 = !{null, !3735, !3791, !15, !43}
!3791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3760, size: 64)
!3792 = !{!3793, !3794, !3795, !3796, !3797, !3801, !3802, !3803}
!3793 = !DILocalVariable(name: "tone", arg: 1, scope: !3788, file: !3, line: 1575, type: !3735)
!3794 = !DILocalVariable(name: "pts", arg: 2, scope: !3788, file: !3, line: 1575, type: !3791)
!3795 = !DILocalVariable(name: "clearLast", arg: 3, scope: !3788, file: !3, line: 1575, type: !15)
!3796 = !DILocalVariable(name: "scale", arg: 4, scope: !3788, file: !3, line: 1575, type: !43)
!3797 = !DILocalVariable(name: "curve", scope: !3788, file: !3, line: 1576, type: !3798)
!3798 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 8192, elements: !3799)
!3799 = !{!3800}
!3800 = !DISubrange(count: 256)
!3801 = !DILocalVariable(name: "clut", scope: !3788, file: !3, line: 1577, type: !55)
!3802 = !DILocalVariable(name: "i", scope: !3788, file: !3, line: 1578, type: !15)
!3803 = !DILocalVariable(name: "idx", scope: !3804, file: !3, line: 1583, type: !15)
!3804 = distinct !DILexicalBlock(scope: !3805, file: !3, line: 1582, column: 31)
!3805 = distinct !DILexicalBlock(scope: !3788, file: !3, line: 1582, column: 5)
!3806 = distinct !DIAssignID()
!3807 = !DILocation(line: 0, scope: !3788)
!3808 = !DILocation(line: 1576, column: 5, scope: !3788)
!3809 = !DILocation(line: 1577, column: 38, scope: !3788)
!3810 = !DILocation(line: 1577, column: 38, scope: !3788, atomGroup: 1, atomRank: 2)
!3811 = !DILocation(line: 1580, column: 5, scope: !3788)
!3812 = !DILocation(line: 1581, column: 5, scope: !3788)
!3813 = !DILocation(line: 1582, column: 5, scope: !3788, atomGroup: 316, atomRank: 1)
!3814 = !DILocation(line: 1583, column: 22, scope: !3804)
!3815 = !DILocation(line: 1583, column: 41, scope: !3804)
!3816 = !DILocation(line: 1583, column: 30, scope: !3804)
!3817 = !DILocation(line: 1583, column: 61, scope: !3804)
!3818 = !DILocation(line: 1583, column: 47, scope: !3804, atomGroup: 5, atomRank: 2)
!3819 = !DILocation(line: 0, scope: !3804)
!3820 = !DILocation(line: 1585, column: 19, scope: !3804)
!3821 = !DILocation(line: 1585, column: 9, scope: !3804)
!3822 = !DILocation(line: 1585, column: 30, scope: !3804, atomGroup: 6, atomRank: 1)
!3823 = !DILocation(line: 1586, column: 9, scope: !3804)
!3824 = !DILocation(line: 1586, column: 30, scope: !3804, atomGroup: 7, atomRank: 1)
!3825 = !DILocation(line: 1587, column: 9, scope: !3804)
!3826 = !DILocation(line: 1587, column: 30, scope: !3804, atomGroup: 8, atomRank: 1)
!3827 = !DILocation(line: 1588, column: 38, scope: !3804)
!3828 = !DILocation(line: 1588, column: 47, scope: !3804)
!3829 = !DILocation(line: 1588, column: 63, scope: !3804, atomGroup: 9, atomRank: 4)
!3830 = !DILocation(line: 1588, column: 32, scope: !3804, atomGroup: 9, atomRank: 3)
!3831 = !DILocation(line: 1588, column: 32, scope: !3804, atomGroup: 9, atomRank: 2)
!3832 = !DILocation(line: 1588, column: 9, scope: !3804)
!3833 = !DILocation(line: 1588, column: 30, scope: !3804, atomGroup: 9, atomRank: 1)
!3834 = !DILocation(line: 1582, column: 27, scope: !3805, atomGroup: 10, atomRank: 2)
!3835 = !DILocation(line: 1582, column: 19, scope: !3805, atomGroup: 3, atomRank: 1)
!3836 = !DILocation(line: 1582, column: 5, scope: !3788, atomGroup: 4, atomRank: 1)
!3837 = distinct !{!3837, !3838, !3839}
!3838 = !DILocation(line: 1582, column: 5, scope: !3788)
!3839 = !DILocation(line: 1589, column: 5, scope: !3788)
!3840 = !DILocation(line: 1590, column: 9, scope: !3841, atomGroup: 12, atomRank: 2)
!3841 = distinct !DILexicalBlock(scope: !3788, file: !3, line: 1590, column: 9)
!3842 = !DILocation(line: 1590, column: 9, scope: !3841, atomGroup: 12, atomRank: 1)
!3843 = !DILocation(line: 1591, column: 9, scope: !3844)
!3844 = distinct !DILexicalBlock(scope: !3841, file: !3, line: 1590, column: 20)
!3845 = !DILocation(line: 1591, column: 21, scope: !3844, atomGroup: 13, atomRank: 1)
!3846 = !DILocation(line: 1592, column: 9, scope: !3844)
!3847 = !DILocation(line: 1592, column: 21, scope: !3844, atomGroup: 14, atomRank: 1)
!3848 = !DILocation(line: 1593, column: 9, scope: !3844)
!3849 = !DILocation(line: 1593, column: 21, scope: !3844, atomGroup: 15, atomRank: 1)
!3850 = !DILocation(line: 1594, column: 9, scope: !3844)
!3851 = !DILocation(line: 1594, column: 21, scope: !3844, atomGroup: 16, atomRank: 1)
!3852 = !DILocation(line: 1595, column: 5, scope: !3844)
!3853 = !DILocation(line: 1596, column: 1, scope: !3788)
!3854 = !DILocation(line: 1596, column: 1, scope: !3788, atomGroup: 17, atomRank: 1)
!3855 = !DISubprogram(name: "StgCurve_Build", scope: !3, file: !3, line: 50, type: !3856, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3856 = !DISubroutineType(types: !3857)
!3857 = !{null, !3791, !1320}
!3858 = distinct !DISubprogram(name: "StgFog_Init", scope: !3, file: !3, line: 1599, type: !3859, scopeLine: 1599, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3861, keyInstructions: true)
!3859 = !DISubroutineType(types: !3860)
!3860 = !{null, !784}
!3861 = !{!3862}
!3862 = !DILocalVariable(name: "arg", arg: 1, scope: !3858, file: !3, line: 1599, type: !784)
!3863 = !DILocation(line: 0, scope: !3858)
!3864 = !DILocation(line: 1600, column: 15, scope: !3858, atomGroup: 1, atomRank: 3)
!3865 = !DILocation(line: 1600, column: 15, scope: !3858, atomGroup: 1, atomRank: 2)
!3866 = !DILocation(line: 1600, column: 13, scope: !3858, atomGroup: 1, atomRank: 1)
!3867 = !DILocation(line: 1601, column: 5, scope: !3858)
!3868 = !DILocation(line: 1602, column: 21, scope: !3858)
!3869 = !DILocation(line: 0, scope: !3732, inlinedAt: !3870)
!3870 = distinct !DILocation(line: 1602, column: 5, scope: !3858)
!3871 = !DILocation(line: 1570, column: 5, scope: !3732, inlinedAt: !3870)
!3872 = !DILocation(line: 1571, column: 24, scope: !3732, inlinedAt: !3870)
!3873 = !DILocation(line: 1571, column: 24, scope: !3732, inlinedAt: !3870, atomGroup: 1, atomRank: 2)
!3874 = !DILocation(line: 1571, column: 11, scope: !3732, inlinedAt: !3870)
!3875 = !DILocation(line: 1571, column: 16, scope: !3732, inlinedAt: !3870, atomGroup: 1, atomRank: 1)
!3876 = !DILocation(line: 1616, column: 5, scope: !3877, inlinedAt: !3878)
!3877 = distinct !DISubprogram(name: "StgFog_ResetColor", scope: !3, file: !3, line: 1615, type: !4, scopeLine: 1615, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!3878 = distinct !DILocation(line: 1603, column: 5, scope: !3858)
!3879 = !DILocation(line: 1616, column: 14, scope: !3877, inlinedAt: !3878)
!3880 = !DILocation(line: 1616, column: 20, scope: !3877, inlinedAt: !3878, atomGroup: 1, atomRank: 1)
!3881 = !DILocation(line: 1604, column: 1, scope: !3858, atomGroup: 2, atomRank: 1)
!3882 = !DILocation(line: 1616, column: 5, scope: !3877)
!3883 = !DILocation(line: 1616, column: 14, scope: !3877)
!3884 = !DILocation(line: 1616, column: 20, scope: !3877, atomGroup: 1, atomRank: 1)
!3885 = !DILocation(line: 1617, column: 1, scope: !3877, atomGroup: 2, atomRank: 1)
!3886 = distinct !DISubprogram(name: "StgFog_Term", scope: !3, file: !3, line: 1607, type: !4, scopeLine: 1607, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!3887 = !DILocation(line: 1608, column: 9, scope: !3888)
!3888 = distinct !DILexicalBlock(scope: !3886, file: !3, line: 1608, column: 9)
!3889 = !DILocation(line: 1608, column: 17, scope: !3888, atomGroup: 1, atomRank: 2)
!3890 = !DILocation(line: 1608, column: 17, scope: !3888, atomGroup: 1, atomRank: 1)
!3891 = !DILocation(line: 1609, column: 19, scope: !3892)
!3892 = distinct !DILexicalBlock(scope: !3888, file: !3, line: 1608, column: 23)
!3893 = !DILocation(line: 1609, column: 9, scope: !3892)
!3894 = !DILocation(line: 1610, column: 17, scope: !3892, atomGroup: 2, atomRank: 1)
!3895 = !DILocation(line: 1611, column: 5, scope: !3892)
!3896 = !DILocation(line: 1612, column: 1, scope: !3886, atomGroup: 3, atomRank: 1)
!3897 = distinct !DISubprogram(name: "StgFog_Draw", scope: !3, file: !3, line: 1629, type: !4, scopeLine: 1629, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !3898, keyInstructions: true)
!3898 = !{!3899, !3901, !3902, !3903, !3904, !3905, !3906, !3909, !3910, !3911, !3912}
!3899 = !DILocalVariable(name: "tone", scope: !3897, file: !3, line: 1630, type: !3900)
!3900 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3736, size: 32)
!3901 = !DILocalVariable(name: "p", scope: !3897, file: !3, line: 1631, type: !40)
!3902 = !DILocalVariable(name: "width", scope: !3897, file: !3, line: 1632, type: !15)
!3903 = !DILocalVariable(name: "half", scope: !3897, file: !3, line: 1633, type: !15)
!3904 = !DILocalVariable(name: "srcH", scope: !3897, file: !3, line: 1634, type: !15)
!3905 = !DILocalVariable(name: "h", scope: !3897, file: !3, line: 1635, type: !15)
!3906 = !DILocalVariable(name: "tbp", scope: !3907, file: !3, line: 1644, type: !3908)
!3907 = distinct !DILexicalBlock(scope: !3897, file: !3, line: 1643, column: 5)
!3908 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 64, elements: !28)
!3909 = !DILocalVariable(name: "fbp", scope: !3907, file: !3, line: 1645, type: !3908)
!3910 = !DILocalVariable(name: "tw", scope: !3907, file: !3, line: 1646, type: !15)
!3911 = !DILocalVariable(name: "th", scope: !3907, file: !3, line: 1647, type: !15)
!3912 = !DILocalVariable(name: "fbw", scope: !3907, file: !3, line: 1648, type: !41)
!3913 = distinct !DIAssignID()
!3914 = !DILocation(line: 0, scope: !3897)
!3915 = !DILocation(line: 1630, column: 36, scope: !3897, atomGroup: 1, atomRank: 2)
!3916 = !DILocation(line: 1631, column: 5, scope: !3897)
!3917 = !DILocation(line: 1637, column: 23, scope: !3897)
!3918 = !DILocation(line: 1637, column: 17, scope: !3897)
!3919 = !DILocation(line: 1637, column: 5, scope: !3897)
!3920 = !DILocation(line: 1638, column: 5, scope: !3897)
!3921 = !DILocation(line: 1639, column: 25, scope: !3897)
!3922 = !DILocation(line: 1639, column: 31, scope: !3897)
!3923 = !DILocation(line: 1639, column: 18, scope: !3897)
!3924 = !DILocation(line: 1639, column: 5, scope: !3897)
!3925 = !DILocation(line: 1640, column: 5, scope: !3897)
!3926 = !DILocation(line: 1641, column: 44, scope: !3897)
!3927 = !DILocation(line: 1641, column: 38, scope: !3897)
!3928 = !DILocation(line: 1641, column: 5, scope: !3897)
!3929 = !DILocation(line: 1642, column: 5, scope: !3897)
!3930 = !DILocation(line: 0, scope: !3907)
!3931 = !DILocation(line: 1650, column: 14, scope: !3907, atomGroup: 9, atomRank: 2)
!3932 = !DILocation(line: 1651, column: 14, scope: !3907, atomGroup: 10, atomRank: 2)
!3933 = !DILocation(line: 1653, column: 13, scope: !3907, atomGroup: 11, atomRank: 3)
!3934 = !DILocation(line: 1653, column: 13, scope: !3907, atomGroup: 11, atomRank: 2)
!3935 = !DILocation(line: 1653, column: 11, scope: !3907, atomGroup: 11, atomRank: 1)
!3936 = distinct !DIAssignID()
!3937 = !DILocation(line: 1654, column: 9, scope: !3907)
!3938 = !DILocation(line: 1655, column: 9, scope: !3907)
!3939 = !DILocation(line: 1655, column: 14, scope: !3907, atomGroup: 12, atomRank: 1)
!3940 = !DILocation(line: 1656, column: 9, scope: !3907)
!3941 = !DILocation(line: 1656, column: 14, scope: !3907, atomGroup: 13, atomRank: 1)
!3942 = !DILocation(line: 1657, column: 11, scope: !3907, atomGroup: 14, atomRank: 2)
!3943 = distinct !DIAssignID()
!3944 = !DILocation(line: 1658, column: 14, scope: !3907, atomGroup: 15, atomRank: 1)
!3945 = !DILocation(line: 1659, column: 9, scope: !3907)
!3946 = !DILocation(line: 1659, column: 14, scope: !3907, atomGroup: 16, atomRank: 1)
!3947 = !DILocation(line: 1660, column: 11, scope: !3907, atomGroup: 17, atomRank: 2)
!3948 = distinct !DIAssignID()
!3949 = !DILocation(line: 1661, column: 14, scope: !3907, atomGroup: 18, atomRank: 1)
!3950 = !DILocation(line: 1662, column: 9, scope: !3907)
!3951 = !DILocation(line: 1662, column: 14, scope: !3907, atomGroup: 19, atomRank: 1)
!3952 = !DILocation(line: 1663, column: 11, scope: !3907, atomGroup: 20, atomRank: 2)
!3953 = distinct !DIAssignID()
!3954 = !DILocation(line: 1664, column: 14, scope: !3907, atomGroup: 21, atomRank: 1)
!3955 = !DILocation(line: 1665, column: 9, scope: !3907)
!3956 = !DILocation(line: 1665, column: 14, scope: !3907, atomGroup: 22, atomRank: 1)
!3957 = !DILocation(line: 1666, column: 11, scope: !3907, atomGroup: 23, atomRank: 2)
!3958 = distinct !DIAssignID()
!3959 = !DILocation(line: 1667, column: 23, scope: !3907)
!3960 = !DILocation(line: 1667, column: 29, scope: !3907)
!3961 = !DILocation(line: 1667, column: 16, scope: !3907)
!3962 = !DILocation(line: 1667, column: 16, scope: !3907, atomGroup: 24, atomRank: 2)
!3963 = !DILocation(line: 1667, column: 14, scope: !3907, atomGroup: 24, atomRank: 1)
!3964 = !DILocation(line: 1668, column: 9, scope: !3907)
!3965 = !DILocation(line: 1668, column: 14, scope: !3907, atomGroup: 25, atomRank: 1)
!3966 = !DILocation(line: 1669, column: 11, scope: !3907, atomGroup: 26, atomRank: 2)
!3967 = !DILocation(line: 1669, column: 11, scope: !3907, atomGroup: 26, atomRank: 1)
!3968 = distinct !DIAssignID()
!3969 = !DILocation(line: 1670, column: 9, scope: !3907)
!3970 = !DILocation(line: 1671, column: 9, scope: !3907)
!3971 = !DILocation(line: 1671, column: 14, scope: !3907, atomGroup: 27, atomRank: 1)
!3972 = !DILocation(line: 1672, column: 9, scope: !3907)
!3973 = !DILocation(line: 1672, column: 14, scope: !3907, atomGroup: 28, atomRank: 1)
!3974 = !DILocation(line: 1673, column: 11, scope: !3907, atomGroup: 29, atomRank: 2)
!3975 = distinct !DIAssignID()
!3976 = !DILocation(line: 1674, column: 23, scope: !3907)
!3977 = !DILocation(line: 1674, column: 29, scope: !3907)
!3978 = !DILocation(line: 1674, column: 16, scope: !3907)
!3979 = !DILocation(line: 1674, column: 16, scope: !3907, atomGroup: 30, atomRank: 2)
!3980 = !DILocation(line: 1674, column: 14, scope: !3907, atomGroup: 30, atomRank: 1)
!3981 = !DILocation(line: 1675, column: 9, scope: !3907)
!3982 = !DILocation(line: 1675, column: 14, scope: !3907, atomGroup: 31, atomRank: 1)
!3983 = !DILocation(line: 1676, column: 11, scope: !3907, atomGroup: 32, atomRank: 2)
!3984 = distinct !DIAssignID()
!3985 = !DILocation(line: 1677, column: 14, scope: !3907, atomGroup: 33, atomRank: 1)
!3986 = !DILocation(line: 1678, column: 9, scope: !3907)
!3987 = !DILocation(line: 1678, column: 14, scope: !3907, atomGroup: 34, atomRank: 1)
!3988 = !DILocation(line: 1679, column: 11, scope: !3907, atomGroup: 35, atomRank: 2)
!3989 = distinct !DIAssignID()
!3990 = !DILocation(line: 1680, column: 45, scope: !3907)
!3991 = !DILocation(line: 1680, column: 53, scope: !3907)
!3992 = !DILocation(line: 1680, column: 63, scope: !3907)
!3993 = !DILocation(line: 1680, column: 71, scope: !3907)
!3994 = !DILocation(line: 1680, column: 60, scope: !3907, atomGroup: 36, atomRank: 2)
!3995 = !DILocation(line: 1680, column: 14, scope: !3907, atomGroup: 36, atomRank: 1)
!3996 = !DILocation(line: 1681, column: 9, scope: !3907)
!3997 = !DILocation(line: 1681, column: 14, scope: !3907, atomGroup: 37, atomRank: 1)
!3998 = !DILocation(line: 1682, column: 11, scope: !3907, atomGroup: 38, atomRank: 2)
!3999 = !DILocation(line: 1682, column: 11, scope: !3907, atomGroup: 38, atomRank: 1)
!4000 = distinct !DIAssignID()
!4001 = !DILocation(line: 1683, column: 9, scope: !3907)
!4002 = !DILocation(line: 1684, column: 23, scope: !3907)
!4003 = !DILocation(line: 1684, column: 9, scope: !3907)
!4004 = !DILocation(line: 1686, column: 1, scope: !3897)
!4005 = !DILocation(line: 1686, column: 1, scope: !3897, atomGroup: 39, atomRank: 1)
!4006 = !DISubprogram(name: "Dma_AddTexFlush", scope: !62, file: !62, line: 146, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4007 = !DISubprogram(name: "Dma_AddFrame", scope: !62, file: !62, line: 147, type: !4008, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4008 = !DISubroutineType(types: !4009)
!4009 = !{null, !15, !15, !15}
!4010 = !DISubprogram(name: "Dma_AddZbuf", scope: !62, file: !62, line: 155, type: !3130, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4011 = !DISubprogram(name: "GfxPost_DrawDepthClut", scope: !3, file: !3, line: 52, type: !4012, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4012 = !DISubroutineType(types: !4013)
!4013 = !{null, !15, !15, !15, !41}
!4014 = !DISubprogram(name: "Tex_Log2Size", scope: !3, file: !3, line: 53, type: !4015, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4015 = !DISubroutineType(types: !4016)
!4016 = !{!15, !15}
!4017 = distinct !DISubprogram(name: "StgFog_SetParams", scope: !3, file: !3, line: 1689, type: !4018, scopeLine: 1689, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !4029, keyInstructions: true)
!4018 = !DISubroutineType(types: !4019)
!4019 = !{null, !4020}
!4020 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4021, size: 64)
!4021 = !DIDerivedType(tag: DW_TAG_typedef, name: "StgFogParams", file: !100, line: 162, baseType: !4022)
!4022 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "StgFogParams", file: !100, line: 159, size: 96, elements: !4023)
!4023 = !{!4024, !4025}
!4024 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !4022, file: !100, line: 160, baseType: !15, size: 32)
!4025 = !DIDerivedType(tag: DW_TAG_member, name: "pt", scope: !4022, file: !100, line: 161, baseType: !4026, size: 48, offset: 32)
!4026 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 48, elements: !4027)
!4027 = !{!4028}
!4028 = !DISubrange(count: 6)
!4029 = !{!4030, !4031}
!4030 = !DILocalVariable(name: "prm", arg: 1, scope: !4017, file: !3, line: 1689, type: !4020)
!4031 = !DILocalVariable(name: "pt", scope: !4017, file: !3, line: 1690, type: !55)
!4032 = distinct !DIAssignID()
!4033 = !DILocation(line: 0, scope: !4017)
!4034 = !DILocation(line: 1692, column: 13, scope: !4035, atomGroup: 2, atomRank: 2)
!4035 = distinct !DILexicalBlock(scope: !4017, file: !3, line: 1692, column: 9)
!4036 = !DILocation(line: 1692, column: 13, scope: !4035, atomGroup: 2, atomRank: 1)
!4037 = !DILocation(line: 1693, column: 9, scope: !4038)
!4038 = distinct !DILexicalBlock(scope: !4035, file: !3, line: 1692, column: 19)
!4039 = !DILocation(line: 1693, column: 18, scope: !4038)
!4040 = !DILocation(line: 1693, column: 28, scope: !4038, atomGroup: 3, atomRank: 1)
!4041 = !DILocation(line: 1694, column: 19, scope: !4038)
!4042 = !DILocation(line: 1694, column: 28, scope: !4038)
!4043 = !DILocation(line: 1694, column: 18, scope: !4038)
!4044 = !DILocation(line: 1694, column: 9, scope: !4038)
!4045 = !DILocation(line: 1695, column: 19, scope: !4038)
!4046 = !DILocation(line: 1695, column: 18, scope: !4038)
!4047 = !DILocation(line: 1695, column: 9, scope: !4038)
!4048 = !DILocation(line: 1696, column: 19, scope: !4038)
!4049 = !DILocation(line: 1696, column: 18, scope: !4038)
!4050 = !DILocation(line: 1696, column: 9, scope: !4038)
!4051 = !DILocation(line: 1697, column: 5, scope: !4038)
!4052 = !DILocation(line: 1690, column: 35, scope: !4017)
!4053 = !DILocation(line: 1690, column: 30, scope: !4017, atomGroup: 1, atomRank: 2)
!4054 = !DILocation(line: 1698, column: 36, scope: !4055)
!4055 = distinct !DILexicalBlock(scope: !4035, file: !3, line: 1697, column: 12)
!4056 = !DILocation(line: 1698, column: 42, scope: !4055)
!4057 = !DILocation(line: 1698, column: 48, scope: !4055, atomGroup: 4, atomRank: 2)
!4058 = !DILocation(line: 1698, column: 9, scope: !4055)
!4059 = !DILocation(line: 1698, column: 18, scope: !4055)
!4060 = !DILocation(line: 1698, column: 28, scope: !4055, atomGroup: 4, atomRank: 1)
!4061 = !DILocation(line: 1699, column: 19, scope: !4055)
!4062 = !DILocation(line: 1699, column: 28, scope: !4055)
!4063 = !DILocation(line: 1699, column: 18, scope: !4055)
!4064 = !DILocation(line: 1699, column: 37, scope: !4055)
!4065 = !DILocation(line: 1699, column: 52, scope: !4055)
!4066 = !DILocation(line: 1699, column: 9, scope: !4055)
!4067 = !DILocation(line: 1700, column: 19, scope: !4055)
!4068 = !DILocation(line: 1700, column: 18, scope: !4055)
!4069 = !DILocation(line: 1700, column: 37, scope: !4055)
!4070 = !DILocation(line: 1700, column: 52, scope: !4055)
!4071 = !DILocation(line: 1700, column: 9, scope: !4055)
!4072 = !DILocation(line: 1701, column: 19, scope: !4055)
!4073 = !DILocation(line: 1701, column: 18, scope: !4055)
!4074 = !DILocation(line: 1701, column: 37, scope: !4055)
!4075 = !DILocation(line: 1701, column: 52, scope: !4055)
!4076 = !DILocation(line: 1701, column: 9, scope: !4055)
!4077 = !DILocation(line: 1703, column: 22, scope: !4017)
!4078 = !DILocation(line: 1703, column: 40, scope: !4017)
!4079 = !DILocation(line: 1703, column: 31, scope: !4017)
!4080 = !DILocation(line: 1703, column: 53, scope: !4017)
!4081 = !DILocation(line: 0, scope: !3788, inlinedAt: !4082)
!4082 = distinct !DILocation(line: 1703, column: 5, scope: !4017)
!4083 = !DILocation(line: 1576, column: 5, scope: !3788, inlinedAt: !4082)
!4084 = !DILocation(line: 1577, column: 38, scope: !3788, inlinedAt: !4082)
!4085 = !DILocation(line: 1577, column: 38, scope: !3788, inlinedAt: !4082, atomGroup: 1, atomRank: 2)
!4086 = !DILocation(line: 1580, column: 5, scope: !3788, inlinedAt: !4082)
!4087 = !DILocation(line: 1581, column: 5, scope: !3788, inlinedAt: !4082)
!4088 = !DILocation(line: 1582, column: 5, scope: !3788, inlinedAt: !4082, atomGroup: 316, atomRank: 1)
!4089 = !DILocation(line: 1583, column: 22, scope: !3804, inlinedAt: !4082)
!4090 = !DILocation(line: 1583, column: 41, scope: !3804, inlinedAt: !4082)
!4091 = !DILocation(line: 1583, column: 30, scope: !3804, inlinedAt: !4082)
!4092 = !DILocation(line: 1583, column: 61, scope: !3804, inlinedAt: !4082)
!4093 = !DILocation(line: 1583, column: 47, scope: !3804, inlinedAt: !4082, atomGroup: 5, atomRank: 2)
!4094 = !DILocation(line: 0, scope: !3804, inlinedAt: !4082)
!4095 = !DILocation(line: 1585, column: 19, scope: !3804, inlinedAt: !4082)
!4096 = !DILocation(line: 1585, column: 9, scope: !3804, inlinedAt: !4082)
!4097 = !DILocation(line: 1585, column: 30, scope: !3804, inlinedAt: !4082, atomGroup: 6, atomRank: 1)
!4098 = !DILocation(line: 1586, column: 9, scope: !3804, inlinedAt: !4082)
!4099 = !DILocation(line: 1586, column: 30, scope: !3804, inlinedAt: !4082, atomGroup: 7, atomRank: 1)
!4100 = !DILocation(line: 1587, column: 9, scope: !3804, inlinedAt: !4082)
!4101 = !DILocation(line: 1587, column: 30, scope: !3804, inlinedAt: !4082, atomGroup: 8, atomRank: 1)
!4102 = !DILocation(line: 1588, column: 38, scope: !3804, inlinedAt: !4082)
!4103 = !DILocation(line: 1588, column: 47, scope: !3804, inlinedAt: !4082)
!4104 = !DILocation(line: 1588, column: 32, scope: !3804, inlinedAt: !4082, atomGroup: 9, atomRank: 3)
!4105 = !DILocation(line: 1588, column: 32, scope: !3804, inlinedAt: !4082, atomGroup: 9, atomRank: 2)
!4106 = !DILocation(line: 1588, column: 9, scope: !3804, inlinedAt: !4082)
!4107 = !DILocation(line: 1588, column: 30, scope: !3804, inlinedAt: !4082, atomGroup: 9, atomRank: 1)
!4108 = !DILocation(line: 1582, column: 27, scope: !3805, inlinedAt: !4082, atomGroup: 10, atomRank: 2)
!4109 = !DILocation(line: 1582, column: 19, scope: !3805, inlinedAt: !4082, atomGroup: 3, atomRank: 1)
!4110 = !DILocation(line: 1582, column: 5, scope: !3788, inlinedAt: !4082, atomGroup: 4, atomRank: 1)
!4111 = distinct !{!4111, !4112, !4113}
!4112 = !DILocation(line: 1582, column: 5, scope: !3788, inlinedAt: !4082)
!4113 = !DILocation(line: 1589, column: 5, scope: !3788, inlinedAt: !4082)
!4114 = !DILocation(line: 1590, column: 9, scope: !3841, inlinedAt: !4082, atomGroup: 12, atomRank: 2)
!4115 = !DILocation(line: 1590, column: 9, scope: !3841, inlinedAt: !4082, atomGroup: 12, atomRank: 1)
!4116 = !DILocation(line: 1591, column: 9, scope: !3844, inlinedAt: !4082)
!4117 = !DILocation(line: 1591, column: 21, scope: !3844, inlinedAt: !4082, atomGroup: 13, atomRank: 1)
!4118 = !DILocation(line: 1592, column: 9, scope: !3844, inlinedAt: !4082)
!4119 = !DILocation(line: 1592, column: 21, scope: !3844, inlinedAt: !4082, atomGroup: 14, atomRank: 1)
!4120 = !DILocation(line: 1593, column: 9, scope: !3844, inlinedAt: !4082)
!4121 = !DILocation(line: 1593, column: 21, scope: !3844, inlinedAt: !4082, atomGroup: 15, atomRank: 1)
!4122 = !DILocation(line: 1594, column: 9, scope: !3844, inlinedAt: !4082)
!4123 = !DILocation(line: 1594, column: 21, scope: !3844, inlinedAt: !4082, atomGroup: 16, atomRank: 1)
!4124 = !DILocation(line: 1595, column: 5, scope: !3844, inlinedAt: !4082)
!4125 = !DILocation(line: 1596, column: 1, scope: !3788, inlinedAt: !4082)
!4126 = !DILocation(line: 1704, column: 1, scope: !4017, atomGroup: 5, atomRank: 1)
!4127 = !DISubprogram(name: "Vec4_Set", scope: !3, file: !3, line: 51, type: !4128, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4128 = !DISubroutineType(types: !4129)
!4129 = !{null, !940, !43, !43, !43, !43}
