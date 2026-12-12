; ModuleID = '/src/port/src/plat_terrain.c'
source_filename = "/src/port/src/plat_terrain.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.TccCache = type { %struct.TdState, [2048 x %struct.TccEntry], i32, i32, i32, i32, i32 }
%struct.TdState = type { i32, i32, i32, i32, [64 x %struct.TdScar] }
%struct.TdScar = type { float, float, float, float, float, float, float, float, float, i32, i32, i32 }
%struct.TccEntry = type { [36 x float], [4 x float], ptr, i32, i32, i32, i32, i32 }
%struct.TwMesh = type { ptr, i32, i32, i32 }
%struct.TwTri = type { [9 x float] }
%struct.TwInput = type { ptr, i32, i32, i32 }
%struct.TdEvent = type { i32, i32, i32, i32, float, float, float, float, float, float, float, float, float }
%struct.TwSide = type { ptr, [3 x float], [3 x float], float }
%struct.TwEdge = type { [6 x float] }
%struct.TccBuild = type { ptr, i32, i32, i32 }
%struct.TdNext = type { ptr, ptr, ptr, ptr, i32, ptr }

@sCollisionCache = internal global %struct.TccCache zeroinitializer, align 8, !dbg !0
@sWalls = internal global %struct.TwMesh zeroinitializer, align 8, !dbg !64
@sTerrain = internal global %struct.TdState zeroinitializer, align 4, !dbg !80
@sChargeSlot = internal global [16 x i32] zeroinitializer, align 16, !dbg !75
@sTerrainMaterial = internal unnamed_addr global i32 -1, align 4, !dbg !88
@sLogs = internal unnamed_addr global i32 0, align 4, !dbg !82
@.str = private unnamed_addr constant [109 x i8] c"bt3: terrain-dynamic stage=%d event=%d owner=%d result=%d count=%d xyz100=%d,%d,%d radius100=%d depth100=%d\0A\00", align 1, !dbg !57
@sTerrainLock = internal global i8 0, align 1, !dbg !85
@.str.1 = private unnamed_addr constant [60 x i8] c"bt3: terrain boundary build rejected (capacity/allocation)\0A\00", align 1, !dbg !90

; Function Attrs: nounwind uwtable
define dso_local void @Port_TerrainCollectTriangle(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !134 {
  %4 = alloca %struct.TwTri, align 4, !DIAssignID !144
    #dbg_assign(i1 poison, !145, !DIExpression(), !144, ptr %4, !DIExpression(), !196)
    #dbg_value(ptr poison, !198, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !206)
    #dbg_value(ptr poison, !198, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !206)
  %5 = alloca [3 x float], align 4, !DIAssignID !208
    #dbg_value(ptr %0, !141, !DIExpression(), !209)
    #dbg_value(ptr %1, !142, !DIExpression(), !209)
    #dbg_value(ptr %2, !143, !DIExpression(), !209)
    #dbg_assign(i1 poison, !186, !DIExpression(), !208, ptr %5, !DIExpression(), !210)
    #dbg_value(ptr %0, !168, !DIExpression(), !196)
    #dbg_value(ptr %1, !169, !DIExpression(), !196)
    #dbg_value(ptr %2, !170, !DIExpression(), !196)
    #dbg_value(i32 0, !173, !DIExpression(), !196)
  %6 = load float, ptr %2, align 4, !dbg !211
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !212
  %8 = load float, ptr %7, align 4, !dbg !212
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !213
  %10 = load float, ptr %9, align 4, !dbg !213
    #dbg_value(float %8, !214, !DIExpression(), !220)
    #dbg_value(float %10, !219, !DIExpression(), !220)
  %11 = fcmp olt float %8, %10, !dbg !222
  %12 = select i1 %11, float %8, float %10, !dbg !223
    #dbg_value(float %6, !214, !DIExpression(), !224)
    #dbg_value(float %12, !219, !DIExpression(), !224)
  %13 = fcmp olt float %6, %12, !dbg !226
  %14 = select i1 %13, float %6, float %12, !dbg !227
    #dbg_value(float %14, !174, !DIExpression(), !196)
    #dbg_value(float %8, !228, !DIExpression(), !232)
    #dbg_value(float %10, !231, !DIExpression(), !232)
  %15 = fcmp ogt float %8, %10, !dbg !234
  %16 = select i1 %15, float %8, float %10, !dbg !235
    #dbg_value(float %6, !228, !DIExpression(), !236)
    #dbg_value(float %16, !231, !DIExpression(), !236)
  %17 = fcmp ogt float %6, %16, !dbg !238
  %18 = select i1 %17, float %6, float %16, !dbg !239
    #dbg_value(float %18, !175, !DIExpression(), !196)
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !240
  %20 = load float, ptr %19, align 4, !dbg !240
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !241
  %22 = load float, ptr %21, align 4, !dbg !241
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !242
  %24 = load float, ptr %23, align 4, !dbg !242
    #dbg_value(float %22, !214, !DIExpression(), !243)
    #dbg_value(float %24, !219, !DIExpression(), !243)
  %25 = fcmp olt float %22, %24, !dbg !245
  %26 = select i1 %25, float %22, float %24, !dbg !246
    #dbg_value(float %20, !214, !DIExpression(), !247)
    #dbg_value(float %26, !219, !DIExpression(), !247)
  %27 = fcmp olt float %20, %26, !dbg !249
  %28 = select i1 %27, float %20, float %26, !dbg !250
    #dbg_value(float %28, !176, !DIExpression(), !196)
    #dbg_value(float %22, !228, !DIExpression(), !251)
    #dbg_value(float %24, !231, !DIExpression(), !251)
  %29 = fcmp ogt float %22, %24, !dbg !253
  %30 = select i1 %29, float %22, float %24, !dbg !254
    #dbg_value(float %20, !228, !DIExpression(), !255)
    #dbg_value(float %30, !231, !DIExpression(), !255)
  %31 = fcmp ogt float %20, %30, !dbg !257
  %32 = select i1 %31, float %20, float %30, !dbg !258
    #dbg_value(float %32, !177, !DIExpression(), !196)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !259
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !260
  %34 = load i32, ptr %33, align 8, !dbg !260
  %35 = icmp eq i32 %34, 0, !dbg !262
  br i1 %35, label %36, label %258, !dbg !263

36:                                               ; preds = %3
    #dbg_value(i64 0, !171, !DIExpression(), !196)
    #dbg_value(float %6, !264, !DIExpression(), !269)
  %37 = tail call i32 @__fpclassifyf(float noundef %6) #14, !dbg !274
  %38 = and i32 %37, 256, !dbg !275
  %39 = icmp eq i32 %38, 0, !dbg !276
  br i1 %39, label %114, label %117, !dbg !277

40:                                               ; preds = %114
    #dbg_value(i64 1, !171, !DIExpression(), !196)
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !278
  %42 = load float, ptr %41, align 4, !dbg !278
    #dbg_value(float %42, !264, !DIExpression(), !269)
  %43 = tail call i32 @__fpclassifyf(float noundef %42) #14, !dbg !274
  %44 = and i32 %43, 256, !dbg !275
  %45 = icmp eq i32 %44, 0, !dbg !279
  br i1 %45, label %46, label %117, !dbg !280

46:                                               ; preds = %40
  %47 = tail call float @fabsf(float noundef %42) #14, !dbg !281
  %48 = fcmp uge float %47, 1.000000e+06, !dbg !282
    #dbg_value(i64 1, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %48, label %117, label %49, !dbg !283

49:                                               ; preds = %46
    #dbg_value(i64 2, !171, !DIExpression(), !196)
  %50 = load float, ptr %19, align 4, !dbg !278
    #dbg_value(float %50, !264, !DIExpression(), !269)
  %51 = tail call i32 @__fpclassifyf(float noundef %50) #14, !dbg !274
  %52 = and i32 %51, 256, !dbg !275
  %53 = icmp eq i32 %52, 0, !dbg !284
  br i1 %53, label %54, label %117, !dbg !285

54:                                               ; preds = %49
  %55 = tail call float @fabsf(float noundef %50) #14, !dbg !281
  %56 = fcmp uge float %55, 1.000000e+06, !dbg !282
    #dbg_value(i64 2, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %56, label %117, label %57, !dbg !286

57:                                               ; preds = %54
    #dbg_value(i64 3, !171, !DIExpression(), !196)
  %58 = load float, ptr %7, align 4, !dbg !278
    #dbg_value(float %58, !264, !DIExpression(), !269)
  %59 = tail call i32 @__fpclassifyf(float noundef %58) #14, !dbg !274
  %60 = and i32 %59, 256, !dbg !275
  %61 = icmp eq i32 %60, 0, !dbg !287
  br i1 %61, label %62, label %117, !dbg !288

62:                                               ; preds = %57
  %63 = tail call float @fabsf(float noundef %58) #14, !dbg !281
  %64 = fcmp uge float %63, 1.000000e+06, !dbg !282
    #dbg_value(i64 3, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %64, label %117, label %65, !dbg !289

65:                                               ; preds = %62
    #dbg_value(i64 4, !171, !DIExpression(), !196)
  %66 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !278
  %67 = load float, ptr %66, align 4, !dbg !278
    #dbg_value(float %67, !264, !DIExpression(), !269)
  %68 = tail call i32 @__fpclassifyf(float noundef %67) #14, !dbg !274
  %69 = and i32 %68, 256, !dbg !275
  %70 = icmp eq i32 %69, 0, !dbg !290
  br i1 %70, label %71, label %117, !dbg !291

71:                                               ; preds = %65
  %72 = tail call float @fabsf(float noundef %67) #14, !dbg !281
  %73 = fcmp uge float %72, 1.000000e+06, !dbg !282
    #dbg_value(i64 4, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %73, label %117, label %74, !dbg !292

74:                                               ; preds = %71
    #dbg_value(i64 5, !171, !DIExpression(), !196)
  %75 = load float, ptr %21, align 4, !dbg !278
    #dbg_value(float %75, !264, !DIExpression(), !269)
  %76 = tail call i32 @__fpclassifyf(float noundef %75) #14, !dbg !274
  %77 = and i32 %76, 256, !dbg !275
  %78 = icmp eq i32 %77, 0, !dbg !293
  br i1 %78, label %79, label %117, !dbg !294

79:                                               ; preds = %74
  %80 = tail call float @fabsf(float noundef %75) #14, !dbg !281
  %81 = fcmp uge float %80, 1.000000e+06, !dbg !282
    #dbg_value(i64 5, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %81, label %117, label %82, !dbg !295

82:                                               ; preds = %79
    #dbg_value(i64 6, !171, !DIExpression(), !196)
  %83 = load float, ptr %9, align 4, !dbg !278
    #dbg_value(float %83, !264, !DIExpression(), !269)
  %84 = tail call i32 @__fpclassifyf(float noundef %83) #14, !dbg !274
  %85 = and i32 %84, 256, !dbg !275
  %86 = icmp eq i32 %85, 0, !dbg !296
  br i1 %86, label %87, label %117, !dbg !297

87:                                               ; preds = %82
  %88 = tail call float @fabsf(float noundef %83) #14, !dbg !281
  %89 = fcmp uge float %88, 1.000000e+06, !dbg !282
    #dbg_value(i64 6, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %89, label %117, label %90, !dbg !298

90:                                               ; preds = %87
    #dbg_value(i64 7, !171, !DIExpression(), !196)
  %91 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !278
  %92 = load float, ptr %91, align 4, !dbg !278
    #dbg_value(float %92, !264, !DIExpression(), !269)
  %93 = tail call i32 @__fpclassifyf(float noundef %92) #14, !dbg !274
  %94 = and i32 %93, 256, !dbg !275
  %95 = icmp eq i32 %94, 0, !dbg !299
  br i1 %95, label %96, label %117, !dbg !300

96:                                               ; preds = %90
  %97 = tail call float @fabsf(float noundef %92) #14, !dbg !281
  %98 = fcmp uge float %97, 1.000000e+06, !dbg !282
    #dbg_value(i64 7, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %98, label %117, label %99, !dbg !301

99:                                               ; preds = %96
    #dbg_value(i64 8, !171, !DIExpression(), !196)
  %100 = load float, ptr %23, align 4, !dbg !278
    #dbg_value(float %100, !264, !DIExpression(), !269)
  %101 = tail call i32 @__fpclassifyf(float noundef %100) #14, !dbg !274
  %102 = and i32 %101, 256, !dbg !275
  %103 = icmp eq i32 %102, 0, !dbg !302
  br i1 %103, label %104, label %117, !dbg !303

104:                                              ; preds = %99
  %105 = tail call float @fabsf(float noundef %100) #14, !dbg !281
  %106 = fcmp uge float %105, 1.000000e+06, !dbg !282
    #dbg_value(i64 8, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %106, label %117, label %107, !dbg !304

107:                                              ; preds = %104
    #dbg_value(i64 9, !171, !DIExpression(), !196)
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %109 = load i32, ptr %108, align 4
    #dbg_value(i32 0, !171, !DIExpression(), !196)
    #dbg_value(i32 0, !173, !DIExpression(), !196)
  %110 = icmp sgt i32 %109, 0, !dbg !305
  br i1 %110, label %111, label %258, !dbg !306

111:                                              ; preds = %107
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %113 = zext nneg i32 %109 to i64, !dbg !307
  br label %121, !dbg !306

114:                                              ; preds = %36
  %115 = tail call float @fabsf(float noundef %6) #14, !dbg !281
  %116 = fcmp uge float %115, 1.000000e+06, !dbg !282
    #dbg_value(i64 0, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %116, label %117, label %40, !dbg !308

117:                                              ; preds = %114, %104, %99, %96, %90, %87, %82, %79, %74, %71, %65, %62, %57, %54, %49, %46, %40, %36
  store i32 1, ptr %33, align 8, !dbg !309
  br label %258, !dbg !311

118:                                              ; preds = %121
  %119 = add nuw nsw i64 %122, 1, !dbg !312
    #dbg_value(i64 %119, !171, !DIExpression(), !196)
    #dbg_value(i32 0, !173, !DIExpression(), !196)
  %120 = icmp eq i64 %119, %113, !dbg !307
  br i1 %120, label %258, label %121, !dbg !313, !llvm.loop !314

121:                                              ; preds = %118, %111
  %122 = phi i64 [ 0, %111 ], [ %119, %118 ]
    #dbg_value(i64 %122, !171, !DIExpression(), !196)
  %123 = getelementptr inbounds nuw %struct.TdScar, ptr %112, i64 %122, !dbg !317
    #dbg_value(ptr %123, !205, !DIExpression(), !206)
    #dbg_value(ptr undef, !198, !DIExpression(), !206)
  %124 = load float, ptr %123, align 4, !dbg !318
  %125 = getelementptr inbounds nuw i8, ptr %123, i64 12, !dbg !319
  %126 = load float, ptr %125, align 4, !dbg !319
    #dbg_value(float %124, !214, !DIExpression(), !320)
    #dbg_value(float %126, !219, !DIExpression(), !320)
  %127 = fcmp olt float %124, %126, !dbg !322
  %128 = select i1 %127, float %124, float %126, !dbg !323
  %129 = getelementptr inbounds nuw i8, ptr %123, i64 20, !dbg !324
  %130 = load float, ptr %129, align 4, !dbg !324
  %131 = fsub float %128, %130, !dbg !325
    #dbg_value(float %131, !178, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !326)
  %132 = getelementptr inbounds nuw i8, ptr %123, i64 8, !dbg !327
  %133 = load float, ptr %132, align 4, !dbg !327
  %134 = getelementptr inbounds nuw i8, ptr %123, i64 16, !dbg !328
  %135 = load float, ptr %134, align 4, !dbg !328
    #dbg_value(float %133, !214, !DIExpression(), !329)
    #dbg_value(float %135, !219, !DIExpression(), !329)
  %136 = fcmp olt float %133, %135, !dbg !331
  %137 = select i1 %136, float %133, float %135, !dbg !332
  %138 = fsub float %137, %130, !dbg !333
    #dbg_value(float %138, !178, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !326)
    #dbg_value(float %124, !228, !DIExpression(), !334)
    #dbg_value(float %126, !231, !DIExpression(), !334)
  %139 = fcmp ogt float %124, %126, !dbg !336
  %140 = select i1 %139, float %124, float %126, !dbg !337
  %141 = fadd float %130, %140, !dbg !338
    #dbg_value(float %141, !178, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !326)
    #dbg_value(float %133, !228, !DIExpression(), !339)
    #dbg_value(float %135, !231, !DIExpression(), !339)
  %142 = fcmp ogt float %133, %135, !dbg !341
  %143 = select i1 %142, float %133, float %135, !dbg !342
  %144 = fadd float %130, %143, !dbg !343
    #dbg_value(float %144, !178, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !326)
  %145 = fadd float %141, 1.000000e+00, !dbg !344
  %146 = fcmp ugt float %14, %145, !dbg !346
  %147 = fadd float %131, -1.000000e+00
  %148 = fcmp ult float %18, %147
  %149 = select i1 %146, i1 true, i1 %148, !dbg !347
  %150 = fadd float %144, 1.000000e+00
  %151 = fcmp ugt float %28, %150
  %152 = select i1 %149, i1 true, i1 %151, !dbg !347
  %153 = fadd float %138, -1.000000e+00
  %154 = fcmp ult float %32, %153
  %155 = select i1 %152, i1 true, i1 %154, !dbg !347
    #dbg_value(i32 0, !173, !DIExpression(), !196)
    #dbg_value(i64 %122, !171, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !196)
  br i1 %155, label %118, label %156, !dbg !347

156:                                              ; preds = %121
    #dbg_value(i32 1, !173, !DIExpression(), !196)
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !348
  %158 = load i32, ptr %157, align 8, !dbg !348
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !349
  %160 = load i32, ptr %159, align 4, !dbg !349
  %161 = icmp eq i32 %158, %160, !dbg !350
  br i1 %161, label %162, label %207, !dbg !351

162:                                              ; preds = %156
  %163 = icmp eq i32 %158, 0, !dbg !352
  %164 = shl nsw i32 %158, 1, !dbg !353
  %165 = tail call i32 @llvm.smin.i32(i32 %164, i32 65536), !dbg !353
  %166 = select i1 %163, i32 1024, i32 %165, !dbg !353
    #dbg_value(i32 %166, !182, !DIExpression(), !354)
  %167 = icmp eq i32 %166, %158, !dbg !355
  br i1 %167, label %168, label %169, !dbg !357

168:                                              ; preds = %162
  store i32 1, ptr %33, align 8, !dbg !358
  br label %258, !dbg !360

169:                                              ; preds = %162
  %170 = load ptr, ptr %0, align 8, !dbg !361
  %171 = sext i32 %166 to i64, !dbg !362
  %172 = mul nsw i64 %171, 36, !dbg !363
  %173 = tail call ptr @realloc(ptr noundef %170, i64 noundef %172) #14, !dbg !364
    #dbg_value(ptr %173, !185, !DIExpression(), !354)
  %174 = icmp eq ptr %173, null, !dbg !365
  br i1 %174, label %175, label %176, !dbg !367

175:                                              ; preds = %169
  store i32 1, ptr %33, align 8, !dbg !368
  br label %258, !dbg !370

176:                                              ; preds = %169
  store ptr %173, ptr %0, align 8, !dbg !371
  store i32 %166, ptr %159, align 4, !dbg !372
  br label %207

177:                                              ; preds = %253, %248, %241, %234
  %178 = phi float [ %257, %253 ], [ %237, %248 ], [ %237, %241 ], [ %237, %234 ], !dbg !373
    #dbg_value(i64 1, !171, !DIExpression(), !196)
    #dbg_value(i64 2, !172, !DIExpression(), !196)
  %179 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %180 = getelementptr inbounds nuw i8, ptr %4, i64 20
    #dbg_value(ptr %211, !382, !DIExpression(), !386)
    #dbg_value(ptr %236, !383, !DIExpression(), !386)
    #dbg_value(i64 0, !384, !DIExpression(), !386)
  %181 = load float, ptr %211, align 4, !dbg !387
  %182 = fcmp olt float %181, %178, !dbg !388
  br i1 %182, label %201, label %183, !dbg !389

183:                                              ; preds = %177
  %184 = fcmp ogt float %181, %178, !dbg !390
    #dbg_value(i64 0, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %184, label %197, label %185, !dbg !392

185:                                              ; preds = %183
    #dbg_value(i64 1, !384, !DIExpression(), !386)
  %186 = load float, ptr %179, align 4, !dbg !387
  %187 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !373
  %188 = load float, ptr %187, align 4, !dbg !373
  %189 = fcmp olt float %186, %188, !dbg !393
  br i1 %189, label %201, label %190, !dbg !394

190:                                              ; preds = %185
  %191 = fcmp ogt float %186, %188, !dbg !395
    #dbg_value(i64 1, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %191, label %197, label %192, !dbg !396

192:                                              ; preds = %190
    #dbg_value(i64 2, !384, !DIExpression(), !386)
  %193 = load float, ptr %180, align 4, !dbg !387
  %194 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !373
  %195 = load float, ptr %194, align 4, !dbg !373
  %196 = fcmp ogt float %193, %195
    #dbg_value(i64 2, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %196, label %197, label %201, !dbg !397

197:                                              ; preds = %192, %190, %183
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !398
  %198 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %211, i64 noundef 12) #14, !dbg !399
  %199 = call ptr @memcpy(ptr noundef nonnull %211, ptr noundef nonnull %236, i64 noundef 12) #14, !dbg !400
  %200 = call ptr @memcpy(ptr noundef nonnull %236, ptr noundef nonnull %5, i64 noundef 12) #14, !dbg !401
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !402
  br label %201, !dbg !403

201:                                              ; preds = %197, %192, %185, %177
    #dbg_value(i64 3, !172, !DIExpression(), !196)
    #dbg_value(i64 2, !171, !DIExpression(), !196)
  %202 = load ptr, ptr %0, align 8, !dbg !404
  %203 = load i32, ptr %157, align 8, !dbg !405
  %204 = add nsw i32 %203, 1, !dbg !406
  store i32 %204, ptr %157, align 8, !dbg !407
  %205 = sext i32 %203 to i64, !dbg !408
  %206 = getelementptr inbounds %struct.TwTri, ptr %202, i64 %205, !dbg !408
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %206, ptr noundef nonnull align 4 dereferenceable(36) %4, i64 36, i1 false), !dbg !409
  br label %258, !dbg !410

207:                                              ; preds = %176, %156
  %208 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %2, i64 noundef 36) #14, !dbg !411
    #dbg_value(i64 0, !171, !DIExpression(), !196)
    #dbg_value(i64 1, !172, !DIExpression(), !196)
  %209 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %210 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %211 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !412
    #dbg_value(ptr %4, !382, !DIExpression(), !386)
    #dbg_value(ptr %211, !383, !DIExpression(), !386)
    #dbg_value(i64 0, !384, !DIExpression(), !386)
  %212 = load float, ptr %4, align 4, !dbg !387
  %213 = load float, ptr %211, align 4, !dbg !373
  %214 = fcmp olt float %212, %213, !dbg !413
  br i1 %214, label %234, label %227, !dbg !414

215:                                              ; preds = %227
    #dbg_value(i64 1, !384, !DIExpression(), !386)
  %216 = load float, ptr %209, align 4, !dbg !387
  %217 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !373
  %218 = load float, ptr %217, align 4, !dbg !373
  %219 = fcmp olt float %216, %218, !dbg !415
  br i1 %219, label %234, label %220, !dbg !416

220:                                              ; preds = %215
  %221 = fcmp ogt float %216, %218, !dbg !417
    #dbg_value(i64 1, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %221, label %229, label %222, !dbg !418

222:                                              ; preds = %220
    #dbg_value(i64 2, !384, !DIExpression(), !386)
  %223 = load float, ptr %210, align 4, !dbg !387
  %224 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !373
  %225 = load float, ptr %224, align 4, !dbg !373
  %226 = fcmp ogt float %223, %225
    #dbg_value(i64 2, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %226, label %229, label %234, !dbg !419

227:                                              ; preds = %207
  %228 = fcmp ogt float %212, %213, !dbg !420
    #dbg_value(i64 0, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %228, label %229, label %215, !dbg !421

229:                                              ; preds = %227, %222, %220
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !398
  %230 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %4, i64 noundef 12) #14, !dbg !399
  %231 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %211, i64 noundef 12) #14, !dbg !400
  %232 = call ptr @memcpy(ptr noundef nonnull %211, ptr noundef nonnull %5, i64 noundef 12) #14, !dbg !401
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !402
  %233 = load float, ptr %4, align 4, !dbg !387
  br label %234, !dbg !403

234:                                              ; preds = %229, %222, %215, %207
  %235 = phi float [ %212, %222 ], [ %212, %215 ], [ %212, %207 ], [ %233, %229 ], !dbg !387
    #dbg_value(i64 2, !172, !DIExpression(), !196)
  %236 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !412
    #dbg_value(ptr %4, !382, !DIExpression(), !386)
    #dbg_value(ptr %236, !383, !DIExpression(), !386)
    #dbg_value(i64 0, !384, !DIExpression(), !386)
  %237 = load float, ptr %236, align 4, !dbg !373
  %238 = fcmp olt float %235, %237, !dbg !422
  br i1 %238, label %177, label %239, !dbg !423

239:                                              ; preds = %234
  %240 = fcmp ogt float %235, %237, !dbg !424
    #dbg_value(i64 0, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %240, label %253, label %241, !dbg !425

241:                                              ; preds = %239
    #dbg_value(i64 1, !384, !DIExpression(), !386)
  %242 = load float, ptr %209, align 4, !dbg !387
  %243 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !373
  %244 = load float, ptr %243, align 4, !dbg !373
  %245 = fcmp olt float %242, %244, !dbg !426
  br i1 %245, label %177, label %246, !dbg !427

246:                                              ; preds = %241
  %247 = fcmp ogt float %242, %244, !dbg !428
    #dbg_value(i64 1, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %247, label %253, label %248, !dbg !429

248:                                              ; preds = %246
    #dbg_value(i64 2, !384, !DIExpression(), !386)
  %249 = load float, ptr %210, align 4, !dbg !387
  %250 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !373
  %251 = load float, ptr %250, align 4, !dbg !373
  %252 = fcmp ogt float %249, %251
    #dbg_value(i64 2, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !386)
  br i1 %252, label %253, label %177, !dbg !430

253:                                              ; preds = %248, %246, %239
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !398
  %254 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %4, i64 noundef 12) #14, !dbg !399
  %255 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %236, i64 noundef 12) #14, !dbg !400
  %256 = call ptr @memcpy(ptr noundef nonnull %236, ptr noundef nonnull %5, i64 noundef 12) #14, !dbg !401
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !402
  %257 = load float, ptr %236, align 4, !dbg !373
  br label %177, !dbg !403

258:                                              ; preds = %118, %3, %107, %117, %168, %175, %201
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !410
  ret void, !dbg !431
}

; Function Attrs: nounwind uwtable
define dso_local void @Port_TerrainReset() local_unnamed_addr #0 !dbg !432 {
  %1 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !435
  %2 = icmp eq i8 %1, 0, !dbg !442
  br i1 %2, label %9, label %3, !dbg !443

3:                                                ; preds = %0
  %4 = tail call i32 @Port_TerrainProfNow() #14, !dbg !444
    #dbg_value(i32 %4, !439, !DIExpression(), !445)
  br label %5, !dbg !446

5:                                                ; preds = %5, %3
  %6 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !447
  %7 = icmp eq i8 %6, 0, !dbg !448
  br i1 %7, label %8, label %5, !dbg !449

8:                                                ; preds = %5
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %4) #14, !dbg !450
  br label %9, !dbg !451

9:                                                ; preds = %0, %8
  br label %10, !dbg !452

10:                                               ; preds = %9, %10
  %11 = phi i64 [ %15, %10 ], [ 0, %9 ]
    #dbg_value(i64 %11, !460, !DIExpression(), !462)
  %12 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %11, !dbg !463
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 160, !dbg !465
  %14 = load ptr, ptr %13, align 8, !dbg !465
  tail call void @free(ptr noundef %14) #14, !dbg !466
  %15 = add nuw nsw i64 %11, 1, !dbg !467
    #dbg_value(i64 %15, !460, !DIExpression(), !462)
  %16 = icmp eq i64 %15, 2048, !dbg !468
  br i1 %16, label %17, label %10, !dbg !469, !llvm.loop !470

17:                                               ; preds = %10
  %18 = tail call ptr @memset(ptr noundef nonnull @sCollisionCache, i32 noundef 0, i64 noundef 396328) #14, !dbg !472
    #dbg_value(ptr @sWalls, !473, !DIExpression(), !479)
  %19 = load ptr, ptr @sWalls, align 8, !dbg !481
  tail call void @free(ptr noundef %19) #14, !dbg !482
  %20 = tail call ptr @memset(ptr noundef nonnull @sWalls, i32 noundef 0, i64 noundef 24) #14, !dbg !483
  %21 = tail call ptr @memset(ptr noundef nonnull @sTerrain, i32 noundef 0, i64 noundef 3088) #14, !dbg !484
  %22 = tail call ptr @memset(ptr noundef nonnull @sChargeSlot, i32 noundef 0, i64 noundef 64) #14, !dbg !485
  store i32 -1, ptr @sTerrainMaterial, align 4, !dbg !486
  store i32 0, ptr @sLogs, align 4, !dbg !487
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !488
  ret void, !dbg !491
}

declare !dbg !492 dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local void @Port_TerrainConfigure(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !496 {
    #dbg_value(i32 %0, !500, !DIExpression(), !502)
    #dbg_value(i32 %1, !501, !DIExpression(), !502)
  %3 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !503
  %4 = icmp eq i8 %3, 0, !dbg !505
  br i1 %4, label %11, label %5, !dbg !506

5:                                                ; preds = %2
  %6 = tail call i32 @Port_TerrainProfNow() #14, !dbg !507
    #dbg_value(i32 %6, !439, !DIExpression(), !508)
  br label %7, !dbg !509

7:                                                ; preds = %7, %5
  %8 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !510
  %9 = icmp eq i8 %8, 0, !dbg !511
  br i1 %9, label %10, label %7, !dbg !512

10:                                               ; preds = %7
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %6) #14, !dbg !513
  br label %11, !dbg !514

11:                                               ; preds = %2, %10
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 12), align 4, !dbg !515
  %13 = icmp eq i32 %12, %0, !dbg !517
  %14 = icmp ne i32 %1, 0
  %15 = and i1 %14, %13, !dbg !518
  br i1 %15, label %29, label %16, !dbg !518

16:                                               ; preds = %11, %16
  %17 = phi i64 [ %21, %16 ], [ 0, %11 ]
    #dbg_value(i64 %17, !460, !DIExpression(), !519)
  %18 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %17, !dbg !522
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 160, !dbg !523
  %20 = load ptr, ptr %19, align 8, !dbg !523
  tail call void @free(ptr noundef %20) #14, !dbg !524
  %21 = add nuw nsw i64 %17, 1, !dbg !525
    #dbg_value(i64 %21, !460, !DIExpression(), !519)
  %22 = icmp eq i64 %21, 2048, !dbg !526
  br i1 %22, label %23, label %16, !dbg !527, !llvm.loop !528

23:                                               ; preds = %16
  %24 = tail call ptr @memset(ptr noundef nonnull @sCollisionCache, i32 noundef 0, i64 noundef 396328) #14, !dbg !531
    #dbg_value(ptr @sWalls, !473, !DIExpression(), !532)
  %25 = load ptr, ptr @sWalls, align 8, !dbg !534
  tail call void @free(ptr noundef %25) #14, !dbg !535
  %26 = tail call ptr @memset(ptr noundef nonnull @sWalls, i32 noundef 0, i64 noundef 24) #14, !dbg !536
  %27 = tail call ptr @memset(ptr noundef nonnull @sTerrain, i32 noundef 0, i64 noundef 3088) #14, !dbg !537
  %28 = tail call ptr @memset(ptr noundef nonnull @sChargeSlot, i32 noundef 0, i64 noundef 64) #14, !dbg !538
  store i32 -1, ptr @sTerrainMaterial, align 4, !dbg !539
  store i32 %0, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 12), align 4, !dbg !540
  br label %29, !dbg !541

29:                                               ; preds = %11, %23
  store i32 %1, ptr @sTerrain, align 4, !dbg !542
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !543
  ret void, !dbg !545
}

; Function Attrs: nounwind uwtable
define dso_local void @Port_TerrainSetMaterial(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !546 {
    #dbg_value(i32 %0, !548, !DIExpression(), !550)
    #dbg_value(i32 %1, !549, !DIExpression(), !550)
  %3 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !551
  %4 = icmp eq i8 %3, 0, !dbg !553
  br i1 %4, label %11, label %5, !dbg !554

5:                                                ; preds = %2
  %6 = tail call i32 @Port_TerrainProfNow() #14, !dbg !555
    #dbg_value(i32 %6, !439, !DIExpression(), !556)
  br label %7, !dbg !557

7:                                                ; preds = %7, %5
  %8 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !558
  %9 = icmp eq i8 %8, 0, !dbg !559
  br i1 %9, label %10, label %7, !dbg !560

10:                                               ; preds = %7
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %6) #14, !dbg !561
  br label %11, !dbg !562

11:                                               ; preds = %2, %10
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 12), align 4, !dbg !563
  %13 = icmp eq i32 %0, %12, !dbg !565
  br i1 %13, label %14, label %17, !dbg !566

14:                                               ; preds = %11
  %15 = icmp ult i32 %1, 9, !dbg !567
  %16 = select i1 %15, i32 %1, i32 -1, !dbg !567
  store i32 %16, ptr @sTerrainMaterial, align 4, !dbg !568
  br label %17, !dbg !569

17:                                               ; preds = %14, %11
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !570
  ret void, !dbg !572
}

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainGetMaterial(i32 noundef %0) local_unnamed_addr #0 !dbg !573 {
    #dbg_value(i32 %0, !577, !DIExpression(), !579)
  %2 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !580
  %3 = icmp eq i8 %2, 0, !dbg !582
  br i1 %3, label %10, label %4, !dbg !583

4:                                                ; preds = %1
  %5 = tail call i32 @Port_TerrainProfNow() #14, !dbg !584
    #dbg_value(i32 %5, !439, !DIExpression(), !585)
  br label %6, !dbg !586

6:                                                ; preds = %6, %4
  %7 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !587
  %8 = icmp eq i8 %7, 0, !dbg !588
  br i1 %8, label %9, label %6, !dbg !589

9:                                                ; preds = %6
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %5) #14, !dbg !590
  br label %10, !dbg !591

10:                                               ; preds = %1, %9
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 12), align 4, !dbg !592
  %12 = icmp eq i32 %0, %11, !dbg !593
  %13 = load i32, ptr @sTerrainMaterial, align 4, !dbg !594
  %14 = select i1 %12, i32 %13, i32 -1, !dbg !594
    #dbg_value(i32 %14, !578, !DIExpression(), !579)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !595
  ret i32 %14, !dbg !597
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainSnapshot(ptr noundef %0) local_unnamed_addr #0 !dbg !598 {
    #dbg_value(ptr %0, !602, !DIExpression(), !604)
  %2 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !605
  %3 = icmp eq i8 %2, 0, !dbg !607
  br i1 %3, label %10, label %4, !dbg !608

4:                                                ; preds = %1
  %5 = tail call i32 @Port_TerrainProfNow() #14, !dbg !609
    #dbg_value(i32 %5, !439, !DIExpression(), !610)
  br label %6, !dbg !611

6:                                                ; preds = %6, %4
  %7 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !612
  %8 = icmp eq i8 %7, 0, !dbg !613
  br i1 %8, label %9, label %6, !dbg !614

9:                                                ; preds = %6
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %5) #14, !dbg !615
  br label %10, !dbg !616

10:                                               ; preds = %1, %9
  %11 = tail call ptr @memcpy(ptr noundef %0, ptr noundef nonnull @sTerrain, i64 noundef 3088) #14, !dbg !617
  %12 = load i32, ptr @sTerrain, align 4, !dbg !618
  %13 = icmp eq i32 %12, 0, !dbg !619
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 4), align 4, !dbg !620
  %15 = select i1 %13, i32 0, i32 %14, !dbg !620
    #dbg_value(i32 %15, !603, !DIExpression(), !604)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !621
  ret i32 %15, !dbg !623
}

declare !dbg !624 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local range(i32 0, 3) i32 @Port_TerrainAdd(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #0 !dbg !629 {
  %2 = alloca %struct.TdState, align 4, !DIAssignID !637
    #dbg_assign(i1 poison, !636, !DIExpression(), !637, ptr %2, !DIExpression(), !638)
    #dbg_value(ptr %0, !631, !DIExpression(), !638)
    #dbg_value(ptr %0, !632, !DIExpression(), !638)
  %3 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !639
  %4 = icmp eq i8 %3, 0, !dbg !641
  br i1 %4, label %11, label %5, !dbg !642

5:                                                ; preds = %1
  %6 = tail call i32 @Port_TerrainProfNow() #14, !dbg !643
    #dbg_value(i32 %6, !439, !DIExpression(), !644)
  br label %7, !dbg !645

7:                                                ; preds = %7, %5
  %8 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !646
  %9 = icmp eq i8 %8, 0, !dbg !647
  br i1 %9, label %10, label %7, !dbg !648

10:                                               ; preds = %7
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %6) #14, !dbg !649
  br label %11, !dbg !650

11:                                               ; preds = %1, %10
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !651
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3088) %2, ptr noundef nonnull align 4 dereferenceable(3088) @sTerrain, i64 3088, i1 false), !dbg !652, !DIAssignID !653
    #dbg_assign(i1 poison, !636, !DIExpression(), !653, ptr %2, !DIExpression(), !638)
  %12 = call fastcc i32 @TD_Add(ptr noundef %2, ptr noundef %0) #15, !dbg !654
    #dbg_value(i32 %12, !633, !DIExpression(), !638)
  %13 = icmp eq i32 %12, 0, !dbg !655
  br i1 %13, label %17, label %14, !dbg !657

14:                                               ; preds = %11
  %15 = call fastcc i32 @td_commit_locked(ptr noundef %2) #15, !dbg !658
  %16 = icmp eq i32 %15, 0, !dbg !659
  br i1 %16, label %17, label %20, !dbg !660

17:                                               ; preds = %11, %14
    #dbg_value(i32 0, !633, !DIExpression(), !638)
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 4), align 4, !dbg !661
    #dbg_value(i32 %18, !634, !DIExpression(), !638)
  %19 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 12), align 4, !dbg !662
    #dbg_value(i32 %19, !635, !DIExpression(), !638)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !663
  br label %24, !dbg !665

20:                                               ; preds = %14
    #dbg_value(i32 %12, !633, !DIExpression(), !638)
  %21 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 4), align 4, !dbg !667
    #dbg_value(i32 %21, !634, !DIExpression(), !638)
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 12), align 4, !dbg !668
    #dbg_value(i32 %22, !635, !DIExpression(), !638)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !669
    #dbg_value(ptr %2, !670, !DIExpression(), !676)
  %23 = call i32 @Port_TerrainProfNow() #14, !dbg !678
    #dbg_value(i32 %23, !675, !DIExpression(), !676)
  call void @Port_TerrainApplyStructures(ptr noundef nonnull %2) #14, !dbg !679
  call void @Port_TerrainProfAdd(i32 noundef 5, i32 noundef %23) #14, !dbg !680
  br label %24, !dbg !681

24:                                               ; preds = %17, %20
  %25 = phi i32 [ %19, %17 ], [ %22, %20 ]
  %26 = phi i32 [ %18, %17 ], [ %21, %20 ]
  %27 = phi i32 [ 0, %17 ], [ %12, %20 ]
  %28 = load i32, ptr @sLogs, align 4, !dbg !682
  %29 = add i32 %28, 1, !dbg !684
  store i32 %29, ptr @sLogs, align 4, !dbg !685
  %30 = icmp ult i32 %28, 128, !dbg !686
  br i1 %30, label %31, label %56, !dbg !687

31:                                               ; preds = %24
  %32 = call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !688
  %33 = load i32, ptr %0, align 4, !dbg !689
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !690
  %35 = load i32, ptr %34, align 4, !dbg !690
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !691
  %37 = load float, ptr %36, align 4, !dbg !691
  %38 = fmul float %37, 1.000000e+02, !dbg !692
  %39 = fptosi float %38 to i32, !dbg !693
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !694
  %41 = load float, ptr %40, align 4, !dbg !694
  %42 = fmul float %41, 1.000000e+02, !dbg !695
  %43 = fptosi float %42 to i32, !dbg !696
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !697
  %45 = load float, ptr %44, align 4, !dbg !697
  %46 = fmul float %45, 1.000000e+02, !dbg !698
  %47 = fptosi float %46 to i32, !dbg !699
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !700
  %49 = load float, ptr %48, align 4, !dbg !700
  %50 = fmul float %49, 1.000000e+02, !dbg !701
  %51 = fptosi float %50 to i32, !dbg !702
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !703
  %53 = load float, ptr %52, align 4, !dbg !703
  %54 = fmul float %53, 1.000000e+02, !dbg !704
  %55 = fptosi float %54 to i32, !dbg !705
  call void (ptr, ptr, ...) @fprintf(ptr noundef %32, ptr noundef @.str, i32 noundef %25, i32 noundef %33, i32 noundef %35, i32 noundef %27, i32 noundef %26, i32 noundef %39, i32 noundef %43, i32 noundef %47, i32 noundef %51, i32 noundef %55) #15, !dbg !706
  br label %56, !dbg !706

56:                                               ; preds = %31, %24
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !707
  ret i32 %27, !dbg !708
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: nounwind uwtable
define internal fastcc range(i32 0, 3) i32 @TD_Add(ptr noundef nonnull captures(none) %0, ptr noundef readonly captures(address_is_null) %1) unnamed_addr #0 !dbg !709 {
  %3 = alloca %struct.TdScar, align 4, !DIAssignID !730
    #dbg_assign(i1 poison, !718, !DIExpression(), !730, ptr %3, !DIExpression(), !731)
    #dbg_value(ptr %0, !716, !DIExpression(), !731)
    #dbg_value(ptr %1, !717, !DIExpression(), !731)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !732
    #dbg_value(i32 0, !720, !DIExpression(), !731)
    #dbg_value(i32 0, !721, !DIExpression(), !731)
  %4 = load i32, ptr %0, align 4, !dbg !733
  %5 = icmp ne i32 %4, 0, !dbg !735
  %6 = icmp ne ptr %1, null
  %7 = and i1 %6, %5, !dbg !736
  br i1 %7, label %8, label %274, !dbg !736

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !737
  %10 = load float, ptr %9, align 4, !dbg !737
    #dbg_value(float %10, !264, !DIExpression(), !738)
  %11 = tail call i32 @__fpclassifyf(float noundef %10) #14, !dbg !740
  %12 = and i32 %11, 256, !dbg !741
  %13 = icmp eq i32 %12, 0, !dbg !742
  br i1 %13, label %14, label %274, !dbg !743

14:                                               ; preds = %8
  %15 = tail call float @fabsf(float noundef %10) #14, !dbg !744
  %16 = fcmp uge float %15, 1.000000e+06, !dbg !745
  br i1 %16, label %274, label %17, !dbg !746

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !747
  %19 = load float, ptr %18, align 4, !dbg !747
    #dbg_value(float %19, !264, !DIExpression(), !748)
  %20 = tail call i32 @__fpclassifyf(float noundef %19) #14, !dbg !750
  %21 = and i32 %20, 256, !dbg !751
  %22 = icmp eq i32 %21, 0, !dbg !752
  br i1 %22, label %23, label %274, !dbg !753

23:                                               ; preds = %17
  %24 = tail call float @fabsf(float noundef %19) #14, !dbg !754
  %25 = fcmp uge float %24, 1.000000e+06, !dbg !755
  br i1 %25, label %274, label %26, !dbg !756

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !757
  %28 = load float, ptr %27, align 4, !dbg !757
    #dbg_value(float %28, !264, !DIExpression(), !758)
  %29 = tail call i32 @__fpclassifyf(float noundef %28) #14, !dbg !760
  %30 = and i32 %29, 256, !dbg !761
  %31 = icmp eq i32 %30, 0, !dbg !762
  br i1 %31, label %32, label %274, !dbg !763

32:                                               ; preds = %26
  %33 = tail call float @fabsf(float noundef %28) #14, !dbg !764
  %34 = fcmp uge float %33, 1.000000e+06, !dbg !765
  br i1 %34, label %274, label %35, !dbg !766

35:                                               ; preds = %32
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !767
  %37 = load float, ptr %36, align 4, !dbg !767
    #dbg_value(float %37, !264, !DIExpression(), !768)
  %38 = tail call i32 @__fpclassifyf(float noundef %37) #14, !dbg !770
  %39 = and i32 %38, 256, !dbg !771
  %40 = icmp eq i32 %39, 0, !dbg !772
  br i1 %40, label %41, label %274, !dbg !773

41:                                               ; preds = %35
  %42 = tail call float @fabsf(float noundef %37) #14, !dbg !774
  %43 = fcmp uge float %42, 1.000000e+06, !dbg !775
  br i1 %43, label %274, label %44, !dbg !776

44:                                               ; preds = %41
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !777
  %46 = load float, ptr %45, align 4, !dbg !777
    #dbg_value(float %46, !264, !DIExpression(), !778)
  %47 = tail call i32 @__fpclassifyf(float noundef %46) #14, !dbg !780
  %48 = and i32 %47, 256, !dbg !781
  %49 = icmp eq i32 %48, 0, !dbg !782
  br i1 %49, label %50, label %274, !dbg !783

50:                                               ; preds = %44
  %51 = tail call float @fabsf(float noundef %46) #14, !dbg !784
  %52 = fcmp uge float %51, 1.000000e+06, !dbg !785
  br i1 %52, label %274, label %53, !dbg !786

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !787
  %55 = load float, ptr %54, align 4, !dbg !787
  %56 = tail call i32 @__fpclassifyf(float noundef %55) #14, !dbg !788
  %57 = and i32 %56, 256, !dbg !789
  %58 = icmp eq i32 %57, 0, !dbg !790
  br i1 %58, label %59, label %274, !dbg !791

59:                                               ; preds = %53
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !792
  %61 = load float, ptr %60, align 4, !dbg !792
  %62 = tail call i32 @__fpclassifyf(float noundef %61) #14, !dbg !793
  %63 = and i32 %62, 256, !dbg !794
  %64 = icmp eq i32 %63, 0, !dbg !795
  br i1 %64, label %65, label %274, !dbg !796

65:                                               ; preds = %59
  %66 = load float, ptr %54, align 4, !dbg !797
  %67 = fcmp olt float %66, 3.000000e+00, !dbg !798
  %68 = fcmp ogt float %66, 6.000000e+02
  %69 = or i1 %67, %68, !dbg !799
  br i1 %69, label %274, label %70, !dbg !799

70:                                               ; preds = %65
  %71 = load float, ptr %60, align 4, !dbg !800
  %72 = fcmp ole float %71, 0.000000e+00, !dbg !801
  %73 = fcmp ogt float %71, 2.400000e+02
  %74 = or i1 %72, %73, !dbg !802
  br i1 %74, label %274, label %75, !dbg !802

75:                                               ; preds = %70
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !803
  %77 = load float, ptr %76, align 4, !dbg !803
  %78 = tail call i32 @__fpclassifyf(float noundef %77) #14, !dbg !804
  %79 = and i32 %78, 256, !dbg !805
  %80 = icmp eq i32 %79, 0, !dbg !806
  br i1 %80, label %81, label %274, !dbg !807

81:                                               ; preds = %75
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !808
  %83 = load float, ptr %82, align 4, !dbg !808
  %84 = tail call i32 @__fpclassifyf(float noundef %83) #14, !dbg !809
  %85 = and i32 %84, 256, !dbg !810
  %86 = icmp eq i32 %85, 0, !dbg !811
  br i1 %86, label %87, label %274, !dbg !812

87:                                               ; preds = %81
  %88 = load float, ptr %76, align 4, !dbg !813
  %89 = tail call float @fabsf(float noundef %88) #14, !dbg !814
  %90 = fcmp ogt float %89, 0x3FE6666660000000, !dbg !815
  br i1 %90, label %274, label %91, !dbg !816

91:                                               ; preds = %87
  %92 = load float, ptr %82, align 4, !dbg !817
  %93 = tail call float @fabsf(float noundef %92) #14, !dbg !818
  %94 = fcmp ogt float %93, 0x3FE6666660000000, !dbg !819
  br i1 %94, label %274, label %95, !dbg !820

95:                                               ; preds = %91
  %96 = load float, ptr %9, align 4, !dbg !821
  %97 = load float, ptr %18, align 4, !dbg !822
  %98 = load float, ptr %27, align 4, !dbg !823
  %99 = load float, ptr %36, align 4, !dbg !824
  %100 = load float, ptr %45, align 4, !dbg !825
  %101 = load float, ptr %54, align 4, !dbg !826
  %102 = load float, ptr %60, align 4, !dbg !827
  %103 = load float, ptr %76, align 4, !dbg !828
  %104 = load float, ptr %82, align 4, !dbg !829
  %105 = load i32, ptr %1, align 4, !dbg !830
  %106 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !831
  %107 = load i32, ptr %106, align 4, !dbg !832
  store float %96, ptr %3, align 4, !dbg !833, !DIAssignID !834
  %108 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !833
  store float %97, ptr %108, align 4, !dbg !833, !DIAssignID !835
  %109 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !833
  store float %98, ptr %109, align 4, !dbg !833, !DIAssignID !836
  %110 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !833
  store float %99, ptr %110, align 4, !dbg !833, !DIAssignID !837
  %111 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !833
  store float %100, ptr %111, align 4, !dbg !833, !DIAssignID !838
  %112 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !833
  store float %101, ptr %112, align 4, !dbg !833, !DIAssignID !839
  %113 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !833
  store float %102, ptr %113, align 4, !dbg !833, !DIAssignID !840
  %114 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !833
  store float %103, ptr %114, align 4, !dbg !833, !DIAssignID !841
  %115 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !833
  store float %104, ptr %115, align 4, !dbg !833, !DIAssignID !842
  %116 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !833
  store i32 %105, ptr %116, align 4, !dbg !833, !DIAssignID !843
  %117 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !833
  store i32 1, ptr %117, align 4, !dbg !833, !DIAssignID !844
  %118 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !833
  store i32 %107, ptr %118, align 4, !dbg !833, !DIAssignID !845
    #dbg_assign(float %96, !718, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !834, ptr %3, !DIExpression(), !731)
    #dbg_assign(float %97, !718, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !835, ptr %108, !DIExpression(), !731)
    #dbg_assign(float %98, !718, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !836, ptr %109, !DIExpression(), !731)
    #dbg_assign(float %99, !718, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !837, ptr %110, !DIExpression(), !731)
    #dbg_assign(float %100, !718, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !838, ptr %111, !DIExpression(), !731)
    #dbg_assign(float %101, !718, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !839, ptr %112, !DIExpression(), !731)
    #dbg_assign(float %102, !718, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !840, ptr %113, !DIExpression(), !731)
    #dbg_assign(float %103, !718, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !841, ptr %114, !DIExpression(), !731)
    #dbg_assign(float %104, !718, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !842, ptr %115, !DIExpression(), !731)
    #dbg_assign(i32 %105, !718, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !843, ptr %116, !DIExpression(), !731)
    #dbg_assign(i32 1, !718, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !844, ptr %117, !DIExpression(), !731)
    #dbg_assign(i32 %107, !718, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !845, ptr %118, !DIExpression(), !731)
  %119 = icmp eq i32 %105, 0, !dbg !846
  br i1 %119, label %120, label %121, !dbg !848

120:                                              ; preds = %95
  store float %96, ptr %110, align 4, !dbg !849, !DIAssignID !851
    #dbg_assign(float %96, !718, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !851, ptr %110, !DIExpression(), !731)
  store float %98, ptr %111, align 4, !dbg !852, !DIAssignID !853
    #dbg_assign(float %98, !718, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !853, ptr %111, !DIExpression(), !731)
  br label %121, !dbg !854

121:                                              ; preds = %120, %95
    #dbg_value(i32 0, !719, !DIExpression(), !731)
  %122 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 0, !720, !DIExpression(), !731)
    #dbg_value(i32 0, !721, !DIExpression(), !731)
  %123 = load i32, ptr %122, align 4, !dbg !855
  %124 = icmp sgt i32 %123, 0, !dbg !856
  br i1 %124, label %125, label %200, !dbg !857

125:                                              ; preds = %121
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %127, !dbg !857

127:                                              ; preds = %125, %185
  %128 = phi i64 [ 0, %125 ], [ %186, %185 ]
  %129 = phi i32 [ 0, %125 ], [ %145, %185 ]
  %130 = phi i32 [ 0, %125 ], [ %144, %185 ]
    #dbg_value(i64 %128, !719, !DIExpression(), !731)
    #dbg_value(i32 %129, !720, !DIExpression(), !731)
    #dbg_value(i32 %130, !721, !DIExpression(), !731)
  %131 = getelementptr inbounds nuw %struct.TdScar, ptr %126, i64 %128, !dbg !858
    #dbg_value(ptr %131, !722, !DIExpression(), !859)
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 36, !dbg !860
  %133 = load i32, ptr %132, align 4, !dbg !860
  %134 = icmp eq i32 %133, 0, !dbg !862
  br i1 %134, label %135, label %139, !dbg !863

135:                                              ; preds = %127
  %136 = getelementptr inbounds nuw i8, ptr %131, i64 20, !dbg !864
  %137 = load float, ptr %136, align 4, !dbg !864
  %138 = fcmp ogt float %137, 6.000000e+01, !dbg !865
  br i1 %138, label %139, label %141, !dbg !866

139:                                              ; preds = %135, %127
  %140 = add nsw i32 %130, 1, !dbg !867
    #dbg_value(i32 %140, !721, !DIExpression(), !731)
  br label %143, !dbg !868

141:                                              ; preds = %135
  %142 = add nsw i32 %129, 1, !dbg !869
    #dbg_value(i32 %142, !720, !DIExpression(), !731)
  br label %143

143:                                              ; preds = %141, %139
  %144 = phi i32 [ %140, %139 ], [ %130, %141 ], !dbg !731
  %145 = phi i32 [ %129, %139 ], [ %142, %141 ], !dbg !731
    #dbg_value(i32 %145, !720, !DIExpression(), !731)
    #dbg_value(i32 %144, !721, !DIExpression(), !731)
  %146 = call fastcc float @td_spine_dist(ptr noundef %131, ptr noundef %3) #15, !dbg !870
  %147 = getelementptr inbounds nuw i8, ptr %131, i64 20, !dbg !872
  %148 = load float, ptr %147, align 4, !dbg !872
  %149 = fadd float %101, %148, !dbg !873
  %150 = fadd float %149, 2.000000e+00, !dbg !874
  %151 = fcmp olt float %146, %150, !dbg !875
  br i1 %151, label %152, label %185, !dbg !876

152:                                              ; preds = %143
  %153 = getelementptr inbounds nuw i8, ptr %131, i64 4, !dbg !877
  %154 = load float, ptr %153, align 4, !dbg !877
  %155 = fsub float %154, %97, !dbg !878
  %156 = tail call float @fabsf(float noundef %155) #14, !dbg !879
  %157 = fcmp olt float %156, 1.400000e+02, !dbg !880
  br i1 %157, label %158, label %185, !dbg !881

158:                                              ; preds = %152
  %159 = getelementptr inbounds nuw i8, ptr %131, i64 20
  br i1 %119, label %160, label %274, !dbg !882

160:                                              ; preds = %158
  %161 = getelementptr inbounds nuw i8, ptr %131, i64 36
  %162 = load i32, ptr %161, align 4, !dbg !885
  %163 = icmp eq i32 %162, 0, !dbg !886
  br i1 %163, label %164, label %274, !dbg !887

164:                                              ; preds = %160
  %165 = tail call fastcc float @td_dist2(ptr noundef nonnull %131, float noundef %96, float noundef %98) #15, !dbg !888
  %166 = load float, ptr %159, align 4, !dbg !889
  %167 = fmul float %166, %166, !dbg !890
  %168 = fmul float %167, 0x3FC3333320000000, !dbg !891
  %169 = fcmp uge float %165, %168, !dbg !892
  %170 = fmul float %166, 0x3FF0CCCCC0000000
  %171 = fcmp ugt float %101, %170
  %172 = select i1 %169, i1 true, i1 %171, !dbg !893
  br i1 %172, label %274, label %173, !dbg !893

173:                                              ; preds = %164
  %174 = getelementptr inbounds nuw i8, ptr %131, i64 40, !dbg !894
  %175 = load i32, ptr %174, align 4, !dbg !894
  %176 = icmp slt i32 %175, 3, !dbg !895
  br i1 %176, label %177, label %274, !dbg !896

177:                                              ; preds = %173
  %178 = getelementptr inbounds nuw i8, ptr %131, i64 24, !dbg !897
  %179 = load float, ptr %178, align 4, !dbg !897
  %180 = fmul float %102, 0x3FD6666660000000, !dbg !899
  %181 = fadd float %180, %179, !dbg !900
    #dbg_value(float 2.400000e+02, !214, !DIExpression(), !901)
    #dbg_value(float %181, !219, !DIExpression(), !901)
  %182 = fcmp ogt float %181, 2.400000e+02, !dbg !903
  %183 = select i1 %182, float 2.400000e+02, float %181, !dbg !904
  store float %183, ptr %178, align 4, !dbg !905
  %184 = add nsw i32 %175, 1, !dbg !906
  store i32 %184, ptr %174, align 4, !dbg !907
  br label %269, !dbg !908

185:                                              ; preds = %152, %143
  %186 = add nuw nsw i64 %128, 1, !dbg !909
    #dbg_value(i64 %186, !719, !DIExpression(), !731)
    #dbg_value(i32 %145, !720, !DIExpression(), !731)
    #dbg_value(i32 %144, !721, !DIExpression(), !731)
  %187 = load i32, ptr %122, align 4, !dbg !855
  %188 = sext i32 %187 to i64, !dbg !910
  %189 = icmp slt i64 %186, %188, !dbg !910
  br i1 %189, label %127, label %190, !dbg !911, !llvm.loop !912

190:                                              ; preds = %185
  %191 = icmp sgt i32 %145, 47, !dbg !915
  %192 = icmp sgt i32 %144, 31, !dbg !917
  %193 = icmp sgt i32 %187, 63, !dbg !918
  br i1 %193, label %274, label %194, !dbg !919

194:                                              ; preds = %190
  %195 = icmp ne i32 %105, 0, !dbg !920
  %196 = fcmp ogt float %101, 6.000000e+01
  %197 = select i1 %195, i1 true, i1 %196, !dbg !921
  br i1 %197, label %198, label %199, !dbg !921

198:                                              ; preds = %194
  br i1 %192, label %274, label %200, !dbg !922

199:                                              ; preds = %194
  br i1 %191, label %274, label %200, !dbg !923

200:                                              ; preds = %121, %199, %198
  %201 = phi i32 [ %187, %199 ], [ %187, %198 ], [ %123, %121 ]
  %202 = fcmp ogt float %101, 2.500000e+02, !dbg !924
    #dbg_value(i32 0, !727, !DIExpression(), !925)
    #dbg_value(i32 0, !719, !DIExpression(), !731)
  %203 = icmp sgt i32 %201, 0
  %204 = and i1 %202, %203, !dbg !926
  br i1 %204, label %205, label %264, !dbg !926

205:                                              ; preds = %200
  %206 = zext nneg i32 %201 to i64, !dbg !927
  %207 = and i64 %206, 3, !dbg !930
  %208 = icmp ult i32 %201, 4, !dbg !930
  br i1 %208, label %244, label %209, !dbg !930

209:                                              ; preds = %205
  %210 = and i64 %206, 2147483644, !dbg !930
  br label %211, !dbg !930

211:                                              ; preds = %211, %209
  %212 = phi i64 [ 0, %209 ], [ %239, %211 ]
  %213 = phi i32 [ 0, %209 ], [ %238, %211 ]
  %214 = phi i64 [ 0, %209 ], [ %240, %211 ]
    #dbg_value(i32 %213, !727, !DIExpression(), !925)
    #dbg_value(i64 %212, !719, !DIExpression(), !731)
  %215 = getelementptr inbounds nuw %struct.TdScar, ptr %0, i64 %212, !dbg !931
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 36, !dbg !933
  %217 = load float, ptr %216, align 4, !dbg !933
  %218 = fcmp ogt float %217, 2.500000e+02, !dbg !934
  %219 = zext i1 %218 to i32, !dbg !935
  %220 = add nuw nsw i32 %213, %219, !dbg !935
    #dbg_value(i32 %220, !727, !DIExpression(), !925)
    #dbg_value(i64 %212, !719, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !731)
  %221 = getelementptr inbounds nuw %struct.TdScar, ptr %0, i64 %212, !dbg !931
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 84, !dbg !933
  %223 = load float, ptr %222, align 4, !dbg !933
  %224 = fcmp ogt float %223, 2.500000e+02, !dbg !936
  %225 = zext i1 %224 to i32, !dbg !937
  %226 = add nuw nsw i32 %220, %225, !dbg !937
    #dbg_value(i32 %226, !727, !DIExpression(), !925)
    #dbg_value(i64 %212, !719, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !731)
  %227 = getelementptr inbounds nuw %struct.TdScar, ptr %0, i64 %212, !dbg !931
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 132, !dbg !933
  %229 = load float, ptr %228, align 4, !dbg !933
  %230 = fcmp ogt float %229, 2.500000e+02, !dbg !938
  %231 = zext i1 %230 to i32, !dbg !939
  %232 = add nuw nsw i32 %226, %231, !dbg !939
    #dbg_value(i32 %232, !727, !DIExpression(), !925)
    #dbg_value(i64 %212, !719, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !731)
  %233 = getelementptr inbounds nuw %struct.TdScar, ptr %0, i64 %212, !dbg !931
  %234 = getelementptr inbounds nuw i8, ptr %233, i64 180, !dbg !933
  %235 = load float, ptr %234, align 4, !dbg !933
  %236 = fcmp ogt float %235, 2.500000e+02, !dbg !940
  %237 = zext i1 %236 to i32, !dbg !941
  %238 = add nuw nsw i32 %232, %237, !dbg !941
    #dbg_value(i32 %238, !727, !DIExpression(), !925)
  %239 = add nuw nsw i64 %212, 4, !dbg !942
    #dbg_value(i64 %239, !719, !DIExpression(), !731)
  %240 = add i64 %214, 4, !dbg !943
  %241 = icmp eq i64 %240, %210, !dbg !943
  br i1 %241, label %242, label %211, !dbg !943, !llvm.loop !944

242:                                              ; preds = %211
  %243 = icmp eq i64 %207, 0, !dbg !930
  br i1 %243, label %261, label %244, !dbg !930

244:                                              ; preds = %242, %205
  %245 = phi i64 [ 0, %205 ], [ %239, %242 ]
  %246 = phi i32 [ 0, %205 ], [ %238, %242 ]
  %247 = icmp ne i64 %207, 0, !dbg !946
  tail call void @llvm.assume(i1 %247), !dbg !946
  br label %248, !dbg !946

248:                                              ; preds = %248, %244
  %249 = phi i64 [ %245, %244 ], [ %258, %248 ]
  %250 = phi i32 [ %246, %244 ], [ %257, %248 ]
  %251 = phi i64 [ 0, %244 ], [ %259, %248 ]
    #dbg_value(i32 %250, !727, !DIExpression(), !925)
    #dbg_value(i64 %249, !719, !DIExpression(), !731)
  %252 = getelementptr inbounds nuw %struct.TdScar, ptr %0, i64 %249, !dbg !931
  %253 = getelementptr inbounds nuw i8, ptr %252, i64 36, !dbg !933
  %254 = load float, ptr %253, align 4, !dbg !933
  %255 = fcmp ogt float %254, 2.500000e+02, !dbg !947
  %256 = zext i1 %255 to i32, !dbg !948
  %257 = add nuw nsw i32 %250, %256, !dbg !948
    #dbg_value(i32 %257, !727, !DIExpression(), !925)
  %258 = add nuw nsw i64 %249, 1, !dbg !949
    #dbg_value(i64 %258, !719, !DIExpression(), !731)
  %259 = add i64 %251, 1, !dbg !950
  %260 = icmp eq i64 %259, %207, !dbg !950
  br i1 %260, label %261, label %248, !dbg !950, !llvm.loop !951

261:                                              ; preds = %248, %242
  %262 = phi i32 [ %238, %242 ], [ %257, %248 ], !dbg !935
  %263 = icmp samesign ult i32 %262, 2, !dbg !953
  br i1 %263, label %264, label %274

264:                                              ; preds = %261, %200
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !955
  %266 = add nsw i32 %201, 1, !dbg !956
  store i32 %266, ptr %122, align 4, !dbg !957
  %267 = sext i32 %201 to i64, !dbg !958
  %268 = getelementptr inbounds %struct.TdScar, ptr %265, i64 %267, !dbg !958
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(48) %268, ptr noundef nonnull align 4 dereferenceable(48) %3, i64 48, i1 false), !dbg !959
  br label %269, !dbg !960

269:                                              ; preds = %264, %177
  %270 = phi i32 [ 2, %177 ], [ 1, %264 ]
  %271 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !731
  %272 = load i32, ptr %271, align 4, !dbg !731
  %273 = add nsw i32 %272, 1, !dbg !731
  store i32 %273, ptr %271, align 4, !dbg !731
  br label %274, !dbg !961

274:                                              ; preds = %269, %160, %164, %173, %158, %44, %35, %26, %17, %8, %190, %198, %199, %2, %14, %23, %32, %41, %50, %53, %59, %65, %70, %75, %81, %87, %91, %261
  %275 = phi i32 [ 0, %261 ], [ 0, %44 ], [ 0, %2 ], [ 0, %173 ], [ 0, %91 ], [ 0, %87 ], [ 0, %81 ], [ 0, %75 ], [ 0, %70 ], [ 0, %65 ], [ 0, %59 ], [ 0, %53 ], [ 0, %50 ], [ 0, %41 ], [ 0, %32 ], [ 0, %23 ], [ 0, %14 ], [ 0, %199 ], [ 0, %198 ], [ 0, %190 ], [ 0, %35 ], [ 0, %8 ], [ 0, %17 ], [ 0, %26 ], [ 0, %160 ], [ 0, %164 ], [ 0, %158 ], [ %270, %269 ], !dbg !731
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !961
  ret i32 %275, !dbg !962
}

; Function Attrs: nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @td_commit_locked(ptr noundef nonnull %0) unnamed_addr #0 !dbg !963 {
  %2 = alloca %struct.TwInput, align 8, !DIAssignID !972
    #dbg_assign(i1 poison, !968, !DIExpression(), !972, ptr %2, !DIExpression(), !973)
  %3 = alloca %struct.TwMesh, align 8, !DIAssignID !974
    #dbg_assign(i1 poison, !969, !DIExpression(), !974, ptr %3, !DIExpression(), !973)
    #dbg_value(ptr %0, !967, !DIExpression(), !973)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !975
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false), !dbg !976, !DIAssignID !977
    #dbg_assign(i8 0, !968, !DIExpression(), !977, ptr %2, !DIExpression(), !973)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !978
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %3, i8 0, i64 24, i1 false), !dbg !979, !DIAssignID !980
    #dbg_assign(i8 0, !969, !DIExpression(), !980, ptr %3, !DIExpression(), !973)
  %4 = tail call i32 @Port_TerrainProfNow() #14, !dbg !981
    #dbg_value(i32 %4, !971, !DIExpression(), !973)
  call void @Port_TerrainCollectStatic(ptr noundef nonnull %0, ptr noundef nonnull %2) #14, !dbg !982
  %5 = call fastcc i32 @TW_Build(ptr noundef %2, ptr noundef %0, ptr noundef %3) #15, !dbg !983
    #dbg_value(i32 %5, !970, !DIExpression(), !973)
  %6 = icmp eq i32 %5, 0, !dbg !984
  br i1 %6, label %10, label %7, !dbg !986

7:                                                ; preds = %1
    #dbg_value(ptr @sWalls, !473, !DIExpression(), !987)
  %8 = load ptr, ptr @sWalls, align 8, !dbg !990
  call void @free(ptr noundef %8) #14, !dbg !991
  %9 = call ptr @memset(ptr noundef nonnull @sWalls, i32 noundef 0, i64 noundef 24) #14, !dbg !992
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) @sWalls, ptr noundef nonnull align 8 dereferenceable(24) %3, i64 24, i1 false), !dbg !993
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3088) @sTerrain, ptr noundef nonnull align 4 dereferenceable(3088) %0, i64 3088, i1 false), !dbg !994
  br label %14, !dbg !995

10:                                               ; preds = %1
    #dbg_value(ptr %3, !473, !DIExpression(), !996)
  %11 = load ptr, ptr %3, align 8, !dbg !999
  call void @free(ptr noundef %11) #14, !dbg !1000
  %12 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i64 noundef 24) #14, !dbg !1001
  %13 = call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1002
  call void (ptr, ptr, ...) @fprintf(ptr noundef %13, ptr noundef @.str.1) #15, !dbg !1003
  br label %14

14:                                               ; preds = %10, %7
    #dbg_value(ptr %2, !1004, !DIExpression(), !1009)
  %15 = load ptr, ptr %2, align 8, !dbg !1011
  call void @free(ptr noundef %15) #14, !dbg !1012
  %16 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i64 noundef 24) #14, !dbg !1013
  call void @Port_TerrainProfAdd(i32 noundef 4, i32 noundef %4) #14, !dbg !1014
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1015
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1015
  ret i32 %5, !dbg !1016
}

; Function Attrs: inlinehint nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #4 !dbg !1017 {
  %3 = alloca ptr, align 8, !DIAssignID !1042
    #dbg_assign(i1 poison, !1040, !DIExpression(), !1042, ptr %3, !DIExpression(), !1043)
    #dbg_value(ptr %0, !1037, !DIExpression(), !1043)
    #dbg_value(ptr %1, !1038, !DIExpression(), !1043)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1044
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !1045
  %4 = load ptr, ptr %3, align 8, !dbg !1046
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #14, !dbg !1047
    #dbg_value(i32 %5, !1039, !DIExpression(), !1043)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !1048
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1049
  ret void, !dbg !1050
}

declare !dbg !1051 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local range(i32 0, 3) i32 @Port_TerrainImpact(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1054 {
  %2 = alloca %struct.TdEvent, align 4, !DIAssignID !1097
    #dbg_assign(i1 poison, !1057, !DIExpression(), !1097, ptr %2, !DIExpression(), !1098)
  %3 = alloca %struct.TdState, align 4, !DIAssignID !1099
    #dbg_assign(i1 poison, !1058, !DIExpression(), !1099, ptr %3, !DIExpression(), !1098)
  %4 = alloca %struct.TdState, align 4, !DIAssignID !1100
    #dbg_assign(i1 poison, !1070, !DIExpression(), !1100, ptr %4, !DIExpression(), !1101)
    #dbg_value(ptr %0, !1056, !DIExpression(), !1098)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1102
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(52) %2, ptr noundef nonnull align 4 dereferenceable(52) %0, i64 52, i1 false), !dbg !1103, !DIAssignID !1104
    #dbg_assign(i1 poison, !1057, !DIExpression(), !1104, ptr %2, !DIExpression(), !1098)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1105
    #dbg_value(ptr %3, !602, !DIExpression(), !1106)
  %5 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !1109
  %6 = icmp eq i8 %5, 0, !dbg !1111
  br i1 %6, label %13, label %7, !dbg !1112

7:                                                ; preds = %1
  %8 = tail call i32 @Port_TerrainProfNow() #14, !dbg !1113
    #dbg_value(i32 %8, !439, !DIExpression(), !1114)
  br label %9, !dbg !1115

9:                                                ; preds = %9, %7
  %10 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !1116
  %11 = icmp eq i8 %10, 0, !dbg !1117
  br i1 %11, label %12, label %9, !dbg !1118

12:                                               ; preds = %9
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %8) #14, !dbg !1119
  br label %13, !dbg !1120

13:                                               ; preds = %1, %12
  %14 = call ptr @memcpy(ptr noundef nonnull %3, ptr noundef nonnull @sTerrain, i64 noundef 3088) #14, !dbg !1121
  %15 = load i32, ptr @sTerrain, align 4, !dbg !1122
  %16 = icmp eq i32 %15, 0, !dbg !1123
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 4), align 4, !dbg !1124
    #dbg_value(i32 poison, !603, !DIExpression(), !1106)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !1125
  %18 = icmp eq i32 %17, 0, !dbg !1127
  %19 = select i1 %16, i1 true, i1 %18, !dbg !1127
  br i1 %19, label %20, label %22, !dbg !1128

20:                                               ; preds = %13
  %21 = call i32 @Port_TerrainAdd(ptr noundef nonnull %2) #15, !dbg !1129
  br label %293, !dbg !1130

22:                                               ; preds = %13
  %23 = load i32, ptr %2, align 4, !dbg !1131
  %24 = icmp eq i32 %23, 0, !dbg !1132
  br i1 %24, label %25, label %150, !dbg !1133

25:                                               ; preds = %22
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %27 = load i32, ptr %26, align 4
    #dbg_value(i32 0, !1059, !DIExpression(), !1098)
  %28 = icmp sgt i32 %27, 0, !dbg !1134
  br i1 %28, label %29, label %145, !dbg !1135

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %32 = load float, ptr %31, align 4
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %34 = load float, ptr %33, align 4
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %36 = load float, ptr %35, align 4
  %37 = zext nneg i32 %27 to i64, !dbg !1136
  br label %38, !dbg !1135

38:                                               ; preds = %29, %142
  %39 = phi i64 [ 0, %29 ], [ %143, %142 ]
    #dbg_value(i64 %39, !1059, !DIExpression(), !1098)
  %40 = getelementptr inbounds nuw %struct.TdScar, ptr %30, i64 %39, !dbg !1137
    #dbg_value(ptr %40, !1060, !DIExpression(), !1138)
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 4, !dbg !1139
  %42 = load float, ptr %41, align 4, !dbg !1139
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 28, !dbg !1140
  %44 = load float, ptr %43, align 4, !dbg !1140
  %45 = load float, ptr %40, align 4, !dbg !1141
  %46 = fsub float %32, %45, !dbg !1142
  %47 = fmul float %44, %46, !dbg !1143
  %48 = fadd float %42, %47, !dbg !1144
  %49 = getelementptr inbounds nuw i8, ptr %40, i64 32, !dbg !1145
  %50 = load float, ptr %49, align 4, !dbg !1145
  %51 = getelementptr inbounds nuw i8, ptr %40, i64 8, !dbg !1146
  %52 = load float, ptr %51, align 4, !dbg !1146
  %53 = fsub float %34, %52, !dbg !1147
  %54 = fmul float %50, %53, !dbg !1148
  %55 = fadd float %48, %54, !dbg !1149
    #dbg_value(float %55, !1066, !DIExpression(), !1138)
    #dbg_value(ptr %40, !1150, !DIExpression(), !1161)
    #dbg_value(float %32, !1155, !DIExpression(), !1161)
    #dbg_value(float %34, !1156, !DIExpression(), !1161)
  %56 = getelementptr inbounds nuw i8, ptr %40, i64 12, !dbg !1163
  %57 = load float, ptr %56, align 4, !dbg !1163
  %58 = fsub float %57, %45, !dbg !1164
    #dbg_value(float %58, !1157, !DIExpression(), !1161)
  %59 = getelementptr inbounds nuw i8, ptr %40, i64 16, !dbg !1165
  %60 = load float, ptr %59, align 4, !dbg !1165
  %61 = fsub float %60, %52, !dbg !1166
    #dbg_value(float %61, !1158, !DIExpression(), !1161)
  %62 = fmul float %58, %58, !dbg !1167
  %63 = fmul float %61, %61, !dbg !1168
  %64 = fadd float %62, %63, !dbg !1169
    #dbg_value(float %64, !1159, !DIExpression(), !1161)
  %65 = fcmp ogt float %64, 0x3F50624DC0000000, !dbg !1170
  br i1 %65, label %66, label %75, !dbg !1171

66:                                               ; preds = %38
  %67 = fmul float %46, %58, !dbg !1172
  %68 = fmul float %53, %61, !dbg !1173
  %69 = fadd float %67, %68, !dbg !1174
  %70 = fdiv float %69, %64, !dbg !1175
    #dbg_value(float %70, !1176, !DIExpression(), !1183)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !1183)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !1183)
  %71 = fcmp olt float %70, 0.000000e+00, !dbg !1185
  %72 = fcmp ogt float %70, 1.000000e+00, !dbg !1186
  %73 = select i1 %72, float 1.000000e+00, float %70, !dbg !1186
  %74 = select i1 %71, float 0.000000e+00, float %73, !dbg !1186
  br label %75, !dbg !1187

75:                                               ; preds = %38, %66
  %76 = phi float [ %74, %66 ], [ 0.000000e+00, %38 ], !dbg !1188
    #dbg_value(float %76, !1160, !DIExpression(), !1161)
  %77 = fmul float %58, %76, !dbg !1189
  %78 = fadd float %45, %77, !dbg !1190
  %79 = fsub float %32, %78, !dbg !1191
    #dbg_value(float %79, !1155, !DIExpression(), !1161)
  %80 = fmul float %61, %76, !dbg !1192
  %81 = fadd float %52, %80, !dbg !1193
  %82 = fsub float %34, %81, !dbg !1194
    #dbg_value(float %82, !1156, !DIExpression(), !1161)
  %83 = fmul float %79, %79, !dbg !1195
  %84 = fmul float %82, %82, !dbg !1196
  %85 = fadd float %83, %84, !dbg !1197
  %86 = getelementptr inbounds nuw i8, ptr %40, i64 20, !dbg !1198
  %87 = load float, ptr %86, align 4, !dbg !1198
  %88 = fmul float %87, %87, !dbg !1199
  %89 = fmul float %88, 0x3FE9999980000000, !dbg !1200
  %90 = fcmp uge float %85, %89, !dbg !1201
  %91 = fadd float %55, -4.000000e+00
  %92 = fcmp ult float %36, %91
  %93 = select i1 %90, i1 true, i1 %92, !dbg !1202
  br i1 %93, label %142, label %94, !dbg !1202

94:                                               ; preds = %75
  %95 = getelementptr inbounds nuw i8, ptr %40, i64 24, !dbg !1203
  %96 = load float, ptr %95, align 4, !dbg !1203
  %97 = fadd float %55, %96, !dbg !1204
  %98 = fadd float %97, 8.000000e+00, !dbg !1205
  %99 = fcmp ugt float %36, %98, !dbg !1206
  br i1 %99, label %142, label %100, !dbg !1207

100:                                              ; preds = %94
  %101 = getelementptr inbounds nuw i8, ptr %40, i64 24
    #dbg_value(i32 0, !1067, !DIExpression(), !1208)
  %102 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !1209
  %103 = icmp eq i8 %102, 0, !dbg !1211
  br i1 %103, label %110, label %104, !dbg !1212

104:                                              ; preds = %100
  %105 = call i32 @Port_TerrainProfNow() #14, !dbg !1213
    #dbg_value(i32 %105, !439, !DIExpression(), !1214)
  br label %106, !dbg !1215

106:                                              ; preds = %106, %104
  %107 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !1216
  %108 = icmp eq i8 %107, 0, !dbg !1217
  br i1 %108, label %109, label %106, !dbg !1218

109:                                              ; preds = %106
  call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %105) #14, !dbg !1219
  br label %110, !dbg !1220

110:                                              ; preds = %100, %109
  %111 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 8), align 4, !dbg !1221
  %112 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1222
  %113 = load i32, ptr %112, align 4, !dbg !1222
  %114 = icmp eq i32 %111, %113, !dbg !1223
  br i1 %114, label %115, label %139, !dbg !1224

115:                                              ; preds = %110
  %116 = getelementptr inbounds nuw i8, ptr %40, i64 40, !dbg !1225
  %117 = load i32, ptr %116, align 4, !dbg !1225
  %118 = icmp slt i32 %117, 3, !dbg !1226
  br i1 %118, label %119, label %139, !dbg !1227

119:                                              ; preds = %115
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1228
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3088) %4, ptr noundef nonnull align 4 dereferenceable(3088) @sTerrain, i64 3088, i1 false), !dbg !1229, !DIAssignID !1230
    #dbg_assign(i1 poison, !1070, !DIExpression(), !1230, ptr %4, !DIExpression(), !1101)
  %120 = load float, ptr %101, align 4, !dbg !1231
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !1232
  %122 = load float, ptr %121, align 4, !dbg !1232
  %123 = fmul float %122, 0x3FD6666660000000, !dbg !1233
  %124 = fadd float %120, %123, !dbg !1234
    #dbg_value(float 2.400000e+02, !214, !DIExpression(), !1235)
    #dbg_value(float %124, !219, !DIExpression(), !1235)
  %125 = fcmp ogt float %124, 2.400000e+02, !dbg !1237
  %126 = select i1 %125, float 2.400000e+02, float %124, !dbg !1238
  %127 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1239
  %128 = getelementptr inbounds nuw %struct.TdScar, ptr %127, i64 %39, !dbg !1240
  %129 = getelementptr inbounds nuw i8, ptr %128, i64 24, !dbg !1241
  store float %126, ptr %129, align 4, !dbg !1242
  %130 = getelementptr inbounds nuw i8, ptr %128, i64 40, !dbg !1243
  %131 = load i32, ptr %130, align 4, !dbg !1244
  %132 = add nsw i32 %131, 1, !dbg !1245
  store i32 %132, ptr %130, align 4, !dbg !1246
  %133 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1247
  %134 = load i32, ptr %133, align 4, !dbg !1248
  %135 = add nsw i32 %134, 1, !dbg !1249
  store i32 %135, ptr %133, align 4, !dbg !1250, !DIAssignID !1251
    #dbg_assign(i32 %135, !1070, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1251, ptr %133, !DIExpression(), !1101)
  %136 = call fastcc i32 @td_commit_locked(ptr noundef %4) #15, !dbg !1252
  %137 = icmp eq i32 %136, 0, !dbg !1254
  br i1 %137, label %138, label %140, !dbg !1255

138:                                              ; preds = %119
    #dbg_value(i32 0, !1067, !DIExpression(), !1208)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1256
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !1257
  br label %293, !dbg !1259

139:                                              ; preds = %115, %110
    #dbg_value(i32 0, !1067, !DIExpression(), !1208)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !1261
  br label %293, !dbg !1262

140:                                              ; preds = %119
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3088) %3, ptr noundef nonnull align 4 dereferenceable(3088) %4, i64 3088, i1 false), !dbg !1263, !DIAssignID !1265
    #dbg_assign(i1 poison, !1058, !DIExpression(), !1265, ptr %3, !DIExpression(), !1098)
    #dbg_value(i32 2, !1067, !DIExpression(), !1208)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1256
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !1266
    #dbg_value(ptr %3, !670, !DIExpression(), !1267)
  %141 = call i32 @Port_TerrainProfNow() #14, !dbg !1269
    #dbg_value(i32 %141, !675, !DIExpression(), !1267)
  call void @Port_TerrainApplyStructures(ptr noundef nonnull %3) #14, !dbg !1270
  call void @Port_TerrainProfAdd(i32 noundef 5, i32 noundef %141) #14, !dbg !1271
  br label %293, !dbg !1272

142:                                              ; preds = %94, %75
  %143 = add nuw nsw i64 %39, 1, !dbg !1273
    #dbg_value(i64 %143, !1059, !DIExpression(), !1098)
  %144 = icmp eq i64 %143, %37, !dbg !1136
  br i1 %144, label %145, label %38, !dbg !1274, !llvm.loop !1275

145:                                              ; preds = %142, %25
  %146 = call fastcc i32 @TQ_Fit(ptr noundef %3, ptr noundef %2) #15, !dbg !1278
    #dbg_value(i32 %146, !1073, !DIExpression(), !1279)
  %147 = icmp eq i32 %146, 1, !dbg !1280
  br i1 %147, label %148, label %293, !dbg !1282

148:                                              ; preds = %145
  %149 = call i32 @Port_TerrainAdd(ptr noundef nonnull %2) #15, !dbg !1283
  br label %293, !dbg !1284

150:                                              ; preds = %22
  %151 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !1285
  %152 = load float, ptr %151, align 4, !dbg !1285
  %153 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1286
  %154 = load float, ptr %153, align 4, !dbg !1286
  %155 = fsub float %152, %154, !dbg !1287
    #dbg_value(float %155, !1074, !DIExpression(), !1288)
  %156 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1289
  %157 = load float, ptr %156, align 4, !dbg !1289
  %158 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !1290
  %159 = load float, ptr %158, align 4, !dbg !1290
  %160 = fsub float %157, %159, !dbg !1291
    #dbg_value(float %160, !1076, !DIExpression(), !1288)
  %161 = fmul float %155, %155, !dbg !1292
  %162 = fmul float %160, %160, !dbg !1293
  %163 = fadd float %161, %162, !dbg !1294
  %164 = call float @sqrtf(float noundef %163) #14, !dbg !1295
    #dbg_value(float %164, !1077, !DIExpression(), !1288)
    #dbg_value(i32 0, !1079, !DIExpression(), !1288)
    #dbg_value(i32 0, !1080, !DIExpression(), !1288)
    #dbg_value(i32 0, !1081, !DIExpression(), !1288)
    #dbg_value(i32 0, !1082, !DIExpression(), !1288)
    #dbg_value(i32 0, !1083, !DIExpression(), !1288)
    #dbg_value(i32 0, !1078, !DIExpression(), !1288)
  %165 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %166 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %167 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %168 = load float, ptr %167, align 4
  %169 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %170 = load float, ptr %169, align 4
  br label %171, !dbg !1296

171:                                              ; preds = %150, %247
  %172 = phi i32 [ 0, %150 ], [ %253, %247 ]
  %173 = phi i32 [ 0, %150 ], [ %252, %247 ]
  %174 = phi i32 [ 0, %150 ], [ %251, %247 ]
  %175 = phi i32 [ 0, %150 ], [ %250, %247 ]
  %176 = phi i32 [ 0, %150 ], [ %249, %247 ]
  %177 = phi i32 [ 0, %150 ], [ %248, %247 ]
    #dbg_value(i32 %172, !1078, !DIExpression(), !1288)
    #dbg_value(i32 %173, !1079, !DIExpression(), !1288)
    #dbg_value(i32 %174, !1083, !DIExpression(), !1288)
    #dbg_value(i32 %175, !1082, !DIExpression(), !1288)
    #dbg_value(i32 %176, !1081, !DIExpression(), !1288)
    #dbg_value(i32 %177, !1080, !DIExpression(), !1288)
  %178 = uitofp nneg i32 %172 to float, !dbg !1297
  %179 = fmul float %178, 7.812500e-03, !dbg !1298
    #dbg_value(float %179, !1084, !DIExpression(), !1299)
  %180 = fmul float %155, %179, !dbg !1300
  %181 = fadd float %154, %180, !dbg !1301
    #dbg_value(float %181, !1088, !DIExpression(), !1299)
  %182 = fmul float %160, %179, !dbg !1302
  %183 = fadd float %159, %182, !dbg !1303
    #dbg_value(float %183, !1089, !DIExpression(), !1299)
    #dbg_value(i32 0, !1059, !DIExpression(), !1098)
    #dbg_value(i32 1, !1090, !DIExpression(), !1299)
  %184 = load i32, ptr %165, align 4, !dbg !1304
  %185 = icmp sgt i32 %184, 0, !dbg !1305
  br i1 %185, label %186, label %241, !dbg !1306

186:                                              ; preds = %171, %236
  %187 = phi i64 [ %237, %236 ], [ 0, %171 ]
    #dbg_value(i64 %187, !1059, !DIExpression(), !1098)
  %188 = getelementptr inbounds nuw %struct.TdScar, ptr %166, i64 %187, !dbg !1307
    #dbg_value(ptr %188, !1091, !DIExpression(), !1308)
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 4, !dbg !1309
  %190 = load float, ptr %189, align 4, !dbg !1309
  %191 = fsub float %190, %168, !dbg !1311
  %192 = call float @fabsf(float noundef %191) #14, !dbg !1312
  %193 = fcmp olt float %192, 1.400000e+02, !dbg !1313
  br i1 %193, label %194, label %236, !dbg !1314

194:                                              ; preds = %186
    #dbg_value(ptr %188, !1150, !DIExpression(), !1315)
    #dbg_value(float %181, !1155, !DIExpression(), !1315)
    #dbg_value(float %183, !1156, !DIExpression(), !1315)
  %195 = getelementptr inbounds nuw i8, ptr %188, i64 12, !dbg !1317
  %196 = load float, ptr %195, align 4, !dbg !1317
  %197 = load float, ptr %188, align 4, !dbg !1318
  %198 = fsub float %196, %197, !dbg !1319
    #dbg_value(float %198, !1157, !DIExpression(), !1315)
  %199 = getelementptr inbounds nuw i8, ptr %188, i64 16, !dbg !1320
  %200 = load float, ptr %199, align 4, !dbg !1320
  %201 = getelementptr inbounds nuw i8, ptr %188, i64 8, !dbg !1321
  %202 = load float, ptr %201, align 4, !dbg !1321
  %203 = fsub float %200, %202, !dbg !1322
    #dbg_value(float %203, !1158, !DIExpression(), !1315)
  %204 = fmul float %198, %198, !dbg !1323
  %205 = fmul float %203, %203, !dbg !1324
  %206 = fadd float %204, %205, !dbg !1325
    #dbg_value(float %206, !1159, !DIExpression(), !1315)
  %207 = fcmp ogt float %206, 0x3F50624DC0000000, !dbg !1326
  br i1 %207, label %208, label %219, !dbg !1327

208:                                              ; preds = %194
  %209 = fsub float %181, %197, !dbg !1328
  %210 = fmul float %209, %198, !dbg !1329
  %211 = fsub float %183, %202, !dbg !1330
  %212 = fmul float %211, %203, !dbg !1331
  %213 = fadd float %210, %212, !dbg !1332
  %214 = fdiv float %213, %206, !dbg !1333
    #dbg_value(float %214, !1176, !DIExpression(), !1334)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !1334)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !1334)
  %215 = fcmp olt float %214, 0.000000e+00, !dbg !1336
  %216 = fcmp ogt float %214, 1.000000e+00, !dbg !1337
  %217 = select i1 %216, float 1.000000e+00, float %214, !dbg !1337
  %218 = select i1 %215, float 0.000000e+00, float %217, !dbg !1337
  br label %219, !dbg !1338

219:                                              ; preds = %194, %208
  %220 = phi float [ %218, %208 ], [ 0.000000e+00, %194 ], !dbg !1339
    #dbg_value(float %220, !1160, !DIExpression(), !1315)
  %221 = fmul float %198, %220, !dbg !1340
  %222 = fadd float %197, %221, !dbg !1341
  %223 = fsub float %181, %222, !dbg !1342
    #dbg_value(float %223, !1155, !DIExpression(), !1315)
  %224 = fmul float %203, %220, !dbg !1343
  %225 = fadd float %202, %224, !dbg !1344
  %226 = fsub float %183, %225, !dbg !1345
    #dbg_value(float %226, !1156, !DIExpression(), !1315)
  %227 = fmul float %223, %223, !dbg !1346
  %228 = fmul float %226, %226, !dbg !1347
  %229 = fadd float %227, %228, !dbg !1348
  %230 = getelementptr inbounds nuw i8, ptr %188, i64 20, !dbg !1349
  %231 = load float, ptr %230, align 4, !dbg !1349
  %232 = fadd float %231, %170, !dbg !1350
  %233 = fadd float %232, 3.000000e+00, !dbg !1351
  %234 = fmul float %233, %233, !dbg !1352
  %235 = fcmp olt float %229, %234, !dbg !1353
  br i1 %235, label %247, label %236, !dbg !1354

236:                                              ; preds = %186, %219
    #dbg_value(i32 1, !1090, !DIExpression(), !1299)
  %237 = add nuw nsw i64 %187, 1, !dbg !1355
    #dbg_value(i64 %237, !1059, !DIExpression(), !1098)
  %238 = load i32, ptr %165, align 4, !dbg !1304
  %239 = sext i32 %238 to i64, !dbg !1356
  %240 = icmp slt i64 %237, %239, !dbg !1356
  br i1 %240, label %186, label %241, !dbg !1357, !llvm.loop !1358

241:                                              ; preds = %236, %171
    #dbg_value(i32 1, !1090, !DIExpression(), !1299)
  %242 = icmp eq i32 %177, 0, !dbg !1361
  %243 = select i1 %242, i32 %172, i32 %173, !dbg !1365
    #dbg_value(i32 %243, !1079, !DIExpression(), !1288)
  %244 = add nsw i32 %177, 1, !dbg !1366
    #dbg_value(i32 %244, !1080, !DIExpression(), !1288)
  %245 = icmp slt i32 %177, %176, !dbg !1367
  br i1 %245, label %247, label %246, !dbg !1369

246:                                              ; preds = %241
    #dbg_value(i32 %244, !1081, !DIExpression(), !1288)
    #dbg_value(i32 %243, !1082, !DIExpression(), !1288)
    #dbg_value(i32 %172, !1083, !DIExpression(), !1288)
  br label %247, !dbg !1370

247:                                              ; preds = %219, %241, %246
  %248 = phi i32 [ %244, %246 ], [ %244, %241 ], [ 0, %219 ], !dbg !1372
  %249 = phi i32 [ %244, %246 ], [ %176, %241 ], [ %176, %219 ], !dbg !1288
  %250 = phi i32 [ %243, %246 ], [ %175, %241 ], [ %175, %219 ], !dbg !1288
  %251 = phi i32 [ %172, %246 ], [ %174, %241 ], [ %174, %219 ], !dbg !1288
  %252 = phi i32 [ %243, %246 ], [ %243, %241 ], [ %173, %219 ], !dbg !1373
    #dbg_value(i32 %252, !1079, !DIExpression(), !1288)
    #dbg_value(i32 %251, !1083, !DIExpression(), !1288)
    #dbg_value(i32 %250, !1082, !DIExpression(), !1288)
    #dbg_value(i32 %249, !1081, !DIExpression(), !1288)
    #dbg_value(i32 %248, !1080, !DIExpression(), !1288)
  %253 = add nuw nsw i32 %172, 1, !dbg !1374
    #dbg_value(i32 %253, !1078, !DIExpression(), !1288)
  %254 = icmp eq i32 %253, 129, !dbg !1375
  br i1 %254, label %255, label %171, !dbg !1376, !llvm.loop !1377

255:                                              ; preds = %247
  %256 = icmp sgt i32 %250, 0, !dbg !1380
  %257 = zext i1 %256 to i32, !dbg !1382
  %258 = add nuw nsw i32 %250, %257, !dbg !1382
    #dbg_value(i32 %258, !1082, !DIExpression(), !1288)
  %259 = icmp samesign ult i32 %251, 128, !dbg !1383
  %260 = sext i1 %259 to i32, !dbg !1385
  %261 = add nsw i32 %251, %260, !dbg !1385
    #dbg_value(i32 %261, !1083, !DIExpression(), !1288)
  %262 = icmp sgt i32 %261, %258, !dbg !1386
  br i1 %262, label %263, label %293, !dbg !1388

263:                                              ; preds = %255
  %264 = sub nsw i32 %261, %258, !dbg !1389
  %265 = sitofp i32 %264 to float, !dbg !1390
  %266 = fmul float %164, %265, !dbg !1391
  %267 = fmul float %266, 7.812500e-03, !dbg !1392
  %268 = fcmp olt float %267, 1.000000e+01, !dbg !1393
  br i1 %268, label %293, label %269, !dbg !1394

269:                                              ; preds = %263
  %270 = sitofp i32 %258 to float, !dbg !1395
  %271 = fmul float %270, 7.812500e-03, !dbg !1396
    #dbg_value(float %271, !1095, !DIExpression(), !1288)
  %272 = sitofp i32 %261 to float, !dbg !1397
  %273 = fmul float %272, 7.812500e-03, !dbg !1398
    #dbg_value(float %273, !1096, !DIExpression(), !1288)
  %274 = fmul float %155, %273, !dbg !1399
  %275 = fadd float %154, %274, !dbg !1400
  store float %275, ptr %151, align 4, !dbg !1401, !DIAssignID !1402
    #dbg_assign(float %275, !1057, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1402, ptr %151, !DIExpression(), !1098)
  %276 = fmul float %160, %273, !dbg !1403
  %277 = fadd float %159, %276, !dbg !1404
  store float %277, ptr %156, align 4, !dbg !1405, !DIAssignID !1406
    #dbg_assign(float %277, !1057, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1406, ptr %156, !DIExpression(), !1098)
  %278 = fmul float %155, %271, !dbg !1407
  %279 = fadd float %154, %278, !dbg !1408
  store float %279, ptr %153, align 4, !dbg !1409, !DIAssignID !1410
    #dbg_assign(float %279, !1057, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1410, ptr %153, !DIExpression(), !1098)
  %280 = fmul float %160, %271, !dbg !1411
  %281 = fadd float %159, %280, !dbg !1412
  store float %281, ptr %158, align 4, !dbg !1413, !DIAssignID !1414
    #dbg_assign(float %281, !1057, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1414, ptr %158, !DIExpression(), !1098)
  %282 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !1415
  %283 = load float, ptr %282, align 4, !dbg !1415
  %284 = fmul float %155, %283, !dbg !1416
  %285 = fmul float %271, %284, !dbg !1417
  %286 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1418
  %287 = load float, ptr %286, align 4, !dbg !1418
  %288 = fmul float %160, %287, !dbg !1419
  %289 = fmul float %271, %288, !dbg !1420
  %290 = fadd float %285, %289, !dbg !1421
  %291 = fadd float %168, %290, !dbg !1422
  store float %291, ptr %167, align 4, !dbg !1423, !DIAssignID !1424
    #dbg_assign(float %291, !1057, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1424, ptr %167, !DIExpression(), !1098)
  %292 = call i32 @Port_TerrainAdd(ptr noundef nonnull %2) #15, !dbg !1425
  br label %293, !dbg !1426

293:                                              ; preds = %140, %139, %138, %263, %255, %148, %145, %269, %20
  %294 = phi i32 [ %292, %269 ], [ 0, %145 ], [ 0, %263 ], [ %21, %20 ], [ %149, %148 ], [ 0, %255 ], [ 0, %138 ], [ 2, %140 ], [ 0, %139 ], !dbg !1098
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1427
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1427
  ret i32 %294, !dbg !1428
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal fastcc float @td_dist2(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2) unnamed_addr #5 !dbg !1151 {
    #dbg_value(ptr %0, !1150, !DIExpression(), !1429)
    #dbg_value(float %1, !1155, !DIExpression(), !1429)
    #dbg_value(float %2, !1156, !DIExpression(), !1429)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1430
  %5 = load float, ptr %4, align 4, !dbg !1430
  %6 = load float, ptr %0, align 4, !dbg !1431
  %7 = fsub float %5, %6, !dbg !1432
    #dbg_value(float %7, !1157, !DIExpression(), !1429)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1433
  %9 = load float, ptr %8, align 4, !dbg !1433
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1434
  %11 = load float, ptr %10, align 4, !dbg !1434
  %12 = fsub float %9, %11, !dbg !1435
    #dbg_value(float %12, !1158, !DIExpression(), !1429)
  %13 = fmul float %7, %7, !dbg !1436
  %14 = fmul float %12, %12, !dbg !1437
  %15 = fadd float %13, %14, !dbg !1438
    #dbg_value(float %15, !1159, !DIExpression(), !1429)
  %16 = fcmp ogt float %15, 0x3F50624DC0000000, !dbg !1439
  br i1 %16, label %17, label %28, !dbg !1440

17:                                               ; preds = %3
  %18 = fsub float %1, %6, !dbg !1441
  %19 = fmul float %18, %7, !dbg !1442
  %20 = fsub float %2, %11, !dbg !1443
  %21 = fmul float %20, %12, !dbg !1444
  %22 = fadd float %19, %21, !dbg !1445
  %23 = fdiv float %22, %15, !dbg !1446
    #dbg_value(float %23, !1176, !DIExpression(), !1447)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !1447)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !1447)
  %24 = fcmp olt float %23, 0.000000e+00, !dbg !1449
  %25 = fcmp ogt float %23, 1.000000e+00, !dbg !1450
  %26 = select i1 %25, float 1.000000e+00, float %23, !dbg !1450
  %27 = select i1 %24, float 0.000000e+00, float %26, !dbg !1450
  br label %28, !dbg !1451

28:                                               ; preds = %3, %17
  %29 = phi float [ %27, %17 ], [ 0.000000e+00, %3 ], !dbg !1452
    #dbg_value(float %29, !1160, !DIExpression(), !1429)
  %30 = fmul float %7, %29, !dbg !1453
  %31 = fadd float %6, %30, !dbg !1454
  %32 = fsub float %1, %31, !dbg !1455
    #dbg_value(float %32, !1155, !DIExpression(), !1429)
  %33 = fmul float %12, %29, !dbg !1456
  %34 = fadd float %11, %33, !dbg !1457
  %35 = fsub float %2, %34, !dbg !1458
    #dbg_value(float %35, !1156, !DIExpression(), !1429)
  %36 = fmul float %32, %32, !dbg !1459
  %37 = fmul float %35, %35, !dbg !1460
  %38 = fadd float %36, %37, !dbg !1461
  ret float %38, !dbg !1462
}

; Function Attrs: nounwind uwtable
define internal fastcc range(i32 0, 3) i32 @TQ_Fit(ptr noundef nonnull readonly captures(none) %0, ptr noundef nonnull captures(none) %1) unnamed_addr #0 !dbg !1463 {
    #dbg_value(ptr %0, !1468, !DIExpression(), !1478)
    #dbg_value(ptr %1, !1469, !DIExpression(), !1478)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1479
  %4 = load float, ptr %3, align 4, !dbg !1480
    #dbg_value(float %4, !1471, !DIExpression(), !1478)
    #dbg_value(float %4, !1472, !DIExpression(), !1478)
    #dbg_value(i32 0, !1470, !DIExpression(), !1478)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %6 = load i32, ptr %5, align 4, !dbg !1481
  %7 = icmp sgt i32 %6, 0, !dbg !1482
  br i1 %7, label %8, label %76, !dbg !1483

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 24
  br label %13, !dbg !1483

13:                                               ; preds = %8, %70
  %14 = phi i64 [ 0, %8 ], [ %72, %70 ]
  %15 = phi float [ %4, %8 ], [ %71, %70 ]
    #dbg_value(i64 %14, !1470, !DIExpression(), !1478)
    #dbg_value(float %15, !1471, !DIExpression(), !1478)
  %16 = getelementptr inbounds nuw %struct.TdScar, ptr %9, i64 %14, !dbg !1484
    #dbg_value(ptr %16, !1473, !DIExpression(), !1485)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !1486
  %18 = load float, ptr %17, align 4, !dbg !1486
  %19 = load float, ptr %10, align 4, !dbg !1488
  %20 = fsub float %18, %19, !dbg !1489
  %21 = tail call float @fabsf(float noundef %20) #14, !dbg !1490
  %22 = fcmp ult float %21, 1.400000e+02, !dbg !1491
  br i1 %22, label %23, label %70, !dbg !1492

23:                                               ; preds = %13
  %24 = load float, ptr %11, align 4, !dbg !1493
  %25 = load float, ptr %12, align 4, !dbg !1494
    #dbg_value(ptr %16, !1150, !DIExpression(), !1495)
    #dbg_value(float %24, !1155, !DIExpression(), !1495)
    #dbg_value(float %25, !1156, !DIExpression(), !1495)
  %26 = getelementptr inbounds nuw i8, ptr %16, i64 12, !dbg !1497
  %27 = load float, ptr %26, align 4, !dbg !1497
  %28 = load float, ptr %16, align 4, !dbg !1498
  %29 = fsub float %27, %28, !dbg !1499
    #dbg_value(float %29, !1157, !DIExpression(), !1495)
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 16, !dbg !1500
  %31 = load float, ptr %30, align 4, !dbg !1500
  %32 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !1501
  %33 = load float, ptr %32, align 4, !dbg !1501
  %34 = fsub float %31, %33, !dbg !1502
    #dbg_value(float %34, !1158, !DIExpression(), !1495)
  %35 = fmul float %29, %29, !dbg !1503
  %36 = fmul float %34, %34, !dbg !1504
  %37 = fadd float %35, %36, !dbg !1505
    #dbg_value(float %37, !1159, !DIExpression(), !1495)
  %38 = fcmp ogt float %37, 0x3F50624DC0000000, !dbg !1506
  br i1 %38, label %39, label %50, !dbg !1507

39:                                               ; preds = %23
  %40 = fsub float %24, %28, !dbg !1508
  %41 = fmul float %40, %29, !dbg !1509
  %42 = fsub float %25, %33, !dbg !1510
  %43 = fmul float %42, %34, !dbg !1511
  %44 = fadd float %41, %43, !dbg !1512
  %45 = fdiv float %44, %37, !dbg !1513
    #dbg_value(float %45, !1176, !DIExpression(), !1514)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !1514)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !1514)
  %46 = fcmp olt float %45, 0.000000e+00, !dbg !1516
  %47 = fcmp ogt float %45, 1.000000e+00, !dbg !1517
  %48 = select i1 %47, float 1.000000e+00, float %45, !dbg !1517
  %49 = select i1 %46, float 0.000000e+00, float %48, !dbg !1517
  br label %50, !dbg !1518

50:                                               ; preds = %23, %39
  %51 = phi float [ %49, %39 ], [ 0.000000e+00, %23 ], !dbg !1519
    #dbg_value(float %51, !1160, !DIExpression(), !1495)
  %52 = fmul float %29, %51, !dbg !1520
  %53 = fadd float %28, %52, !dbg !1521
  %54 = fsub float %24, %53, !dbg !1522
    #dbg_value(float %54, !1155, !DIExpression(), !1495)
  %55 = fmul float %34, %51, !dbg !1523
  %56 = fadd float %33, %55, !dbg !1524
  %57 = fsub float %25, %56, !dbg !1525
    #dbg_value(float %57, !1156, !DIExpression(), !1495)
  %58 = fmul float %54, %54, !dbg !1526
  %59 = fmul float %57, %57, !dbg !1527
  %60 = fadd float %58, %59, !dbg !1528
  %61 = tail call float @sqrtf(float noundef %60) #14, !dbg !1529
  %62 = getelementptr inbounds nuw i8, ptr %16, i64 20, !dbg !1530
  %63 = load float, ptr %62, align 4, !dbg !1530
  %64 = fsub float %61, %63, !dbg !1531
    #dbg_value(float %64, !1477, !DIExpression(), !1485)
  %65 = fcmp ugt float %64, 0.000000e+00, !dbg !1532
  br i1 %65, label %66, label %84, !dbg !1534

66:                                               ; preds = %50
  %67 = fadd float %64, -2.000000e+00, !dbg !1535
  %68 = fcmp olt float %67, %15, !dbg !1537
  %69 = select i1 %68, float %67, float %15, !dbg !1538
    #dbg_value(float %69, !1471, !DIExpression(), !1478)
  br label %70, !dbg !1539

70:                                               ; preds = %66, %13
  %71 = phi float [ %15, %13 ], [ %69, %66 ]
    #dbg_value(float %71, !1471, !DIExpression(), !1478)
  %72 = add nuw nsw i64 %14, 1, !dbg !1540
    #dbg_value(i64 %72, !1470, !DIExpression(), !1478)
  %73 = load i32, ptr %5, align 4, !dbg !1481
  %74 = sext i32 %73 to i64, !dbg !1541
  %75 = icmp slt i64 %72, %74, !dbg !1541
  br i1 %75, label %13, label %76, !dbg !1542, !llvm.loop !1543

76:                                               ; preds = %70, %2
  %77 = phi float [ %4, %2 ], [ %71, %70 ], !dbg !1546
  %78 = fcmp olt float %77, 3.000000e+00, !dbg !1547
  br i1 %78, label %84, label %79, !dbg !1549

79:                                               ; preds = %76
  store float %77, ptr %3, align 4, !dbg !1550
  %80 = fdiv float %77, %4, !dbg !1551
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1552
  %82 = load float, ptr %81, align 4, !dbg !1553
  %83 = fmul float %80, %82, !dbg !1554
  store float %83, ptr %81, align 4, !dbg !1555
  br label %84, !dbg !1556

84:                                               ; preds = %50, %76, %79
  %85 = phi i32 [ 0, %76 ], [ 1, %79 ], [ 2, %50 ]
  ret i32 %85, !dbg !1557
}

declare !dbg !1558 dso_local float @sqrtf(float noundef) local_unnamed_addr #1

declare !dbg !1562 dso_local float @fabsf(float noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TerrainCharge(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1563 {
  %3 = alloca %struct.TdEvent, align 4, !DIAssignID !1587
    #dbg_assign(i1 poison, !1569, !DIExpression(), !1587, ptr %3, !DIExpression(), !1588)
  %4 = alloca %struct.TdState, align 4, !DIAssignID !1589
    #dbg_assign(i1 poison, !1570, !DIExpression(), !1589, ptr %4, !DIExpression(), !1588)
  %5 = alloca %struct.TdState, align 4, !DIAssignID !1590
    #dbg_assign(i1 poison, !1571, !DIExpression(), !1590, ptr %5, !DIExpression(), !1588)
  %6 = alloca %struct.TwInput, align 8, !DIAssignID !1591
    #dbg_assign(i1 poison, !1582, !DIExpression(), !1591, ptr %6, !DIExpression(), !1592)
  %7 = alloca %struct.TwMesh, align 8, !DIAssignID !1593
    #dbg_assign(i1 poison, !1585, !DIExpression(), !1593, ptr %7, !DIExpression(), !1592)
    #dbg_value(ptr %0, !1567, !DIExpression(), !1588)
    #dbg_value(i32 %1, !1568, !DIExpression(), !1588)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1594
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(52) %3, ptr noundef nonnull align 4 dereferenceable(52) %0, i64 52, i1 false), !dbg !1595, !DIAssignID !1596
    #dbg_assign(i1 poison, !1569, !DIExpression(), !1596, ptr %3, !DIExpression(), !1588)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1597
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1597
    #dbg_value(i32 0, !1572, !DIExpression(), !1588)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1598
  %9 = load i32, ptr %8, align 4, !dbg !1599
    #dbg_value(i32 %9, !1574, !DIExpression(), !1588)
  %10 = icmp ugt i32 %9, 15, !dbg !1600
  %11 = add i32 %1, -13, !dbg !1600
  %12 = icmp ult i32 %11, -12, !dbg !1600
  %13 = or i1 %12, %10, !dbg !1600
  br i1 %13, label %190, label %14, !dbg !1600

14:                                               ; preds = %2
  %15 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !1602
  %16 = icmp eq i8 %15, 0, !dbg !1604
  br i1 %16, label %23, label %17, !dbg !1605

17:                                               ; preds = %14
  %18 = tail call i32 @Port_TerrainProfNow() #14, !dbg !1606
    #dbg_value(i32 %18, !439, !DIExpression(), !1607)
  br label %19, !dbg !1608

19:                                               ; preds = %19, %17
  %20 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !1609
  %21 = icmp eq i8 %20, 0, !dbg !1610
  br i1 %21, label %22, label %19, !dbg !1611

22:                                               ; preds = %19
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %18) #14, !dbg !1612
  br label %23, !dbg !1613

23:                                               ; preds = %14, %22
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3088) %4, ptr noundef nonnull align 4 dereferenceable(3088) @sTerrain, i64 3088, i1 false), !dbg !1614, !DIAssignID !1615
    #dbg_assign(i1 poison, !1570, !DIExpression(), !1615, ptr %4, !DIExpression(), !1588)
  %24 = zext nneg i32 %9 to i64, !dbg !1616
  %25 = getelementptr inbounds nuw i32, ptr @sChargeSlot, i64 %24, !dbg !1616
  %26 = load i32, ptr %25, align 4, !dbg !1616
    #dbg_value(i32 %26, !1573, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1588)
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1617
  %28 = load i32, ptr %27, align 4, !dbg !1617
  %29 = icmp sgt i32 %26, %28, !dbg !1619
  %30 = icmp slt i32 %26, 1
  %31 = or i1 %30, %29, !dbg !1620
  br i1 %31, label %77, label %32, !dbg !1620

32:                                               ; preds = %23
  %33 = add nsw i32 %26, -1, !dbg !1621
    #dbg_value(i32 %33, !1573, !DIExpression(), !1588)
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1622
  %35 = zext nneg i32 %33 to i64, !dbg !1623
  %36 = getelementptr inbounds nuw %struct.TdScar, ptr %34, i64 %35, !dbg !1623
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1624
  %38 = load float, ptr %37, align 4, !dbg !1624
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !1625
  %40 = load float, ptr %39, align 4, !dbg !1625
    #dbg_value(ptr %36, !1150, !DIExpression(), !1626)
    #dbg_value(float %38, !1155, !DIExpression(), !1626)
    #dbg_value(float %40, !1156, !DIExpression(), !1626)
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 12, !dbg !1628
  %42 = load float, ptr %41, align 4, !dbg !1628
  %43 = load float, ptr %36, align 4, !dbg !1629
  %44 = fsub float %42, %43, !dbg !1630
    #dbg_value(float %44, !1157, !DIExpression(), !1626)
  %45 = getelementptr inbounds nuw i8, ptr %36, i64 16, !dbg !1631
  %46 = load float, ptr %45, align 4, !dbg !1631
  %47 = getelementptr inbounds nuw i8, ptr %36, i64 8, !dbg !1632
  %48 = load float, ptr %47, align 4, !dbg !1632
  %49 = fsub float %46, %48, !dbg !1633
    #dbg_value(float %49, !1158, !DIExpression(), !1626)
  %50 = fmul float %44, %44, !dbg !1634
  %51 = fmul float %49, %49, !dbg !1635
  %52 = fadd float %50, %51, !dbg !1636
    #dbg_value(float %52, !1159, !DIExpression(), !1626)
  %53 = fcmp ogt float %52, 0x3F50624DC0000000, !dbg !1637
  br i1 %53, label %54, label %65, !dbg !1638

54:                                               ; preds = %32
  %55 = fsub float %38, %43, !dbg !1639
  %56 = fmul float %55, %44, !dbg !1640
  %57 = fsub float %40, %48, !dbg !1641
  %58 = fmul float %57, %49, !dbg !1642
  %59 = fadd float %56, %58, !dbg !1643
  %60 = fdiv float %59, %52, !dbg !1644
    #dbg_value(float %60, !1176, !DIExpression(), !1645)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !1645)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !1645)
  %61 = fcmp olt float %60, 0.000000e+00, !dbg !1647
  %62 = fcmp ogt float %60, 1.000000e+00, !dbg !1648
  %63 = select i1 %62, float 1.000000e+00, float %60, !dbg !1648
  %64 = select i1 %61, float 0.000000e+00, float %63, !dbg !1648
  br label %65, !dbg !1649

65:                                               ; preds = %32, %54
  %66 = phi float [ %64, %54 ], [ 0.000000e+00, %32 ], !dbg !1650
    #dbg_value(float %66, !1160, !DIExpression(), !1626)
  %67 = fmul float %44, %66, !dbg !1651
  %68 = fadd float %43, %67, !dbg !1652
  %69 = fsub float %38, %68, !dbg !1653
    #dbg_value(float %69, !1155, !DIExpression(), !1626)
  %70 = fmul float %49, %66, !dbg !1654
  %71 = fadd float %48, %70, !dbg !1655
  %72 = fsub float %40, %71, !dbg !1656
    #dbg_value(float %72, !1156, !DIExpression(), !1626)
  %73 = fmul float %69, %69, !dbg !1657
  %74 = fmul float %72, %72, !dbg !1658
  %75 = fadd float %73, %74, !dbg !1659
  %76 = fcmp ogt float %75, 4.000000e+00, !dbg !1660
  br i1 %76, label %77, label %78, !dbg !1661

77:                                               ; preds = %23, %65
    #dbg_value(i32 -1, !1573, !DIExpression(), !1588)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3088) %5, ptr noundef nonnull align 4 dereferenceable(3088) @sTerrain, i64 3088, i1 false), !dbg !1662, !DIAssignID !1663
    #dbg_assign(i1 poison, !1571, !DIExpression(), !1663, ptr %5, !DIExpression(), !1588)
  br label %114, !dbg !1664

78:                                               ; preds = %65
    #dbg_value(i32 %33, !1573, !DIExpression(), !1588)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3088) %5, ptr noundef nonnull align 4 dereferenceable(3088) @sTerrain, i64 3088, i1 false), !dbg !1666, !DIAssignID !1663
    #dbg_assign(i1 poison, !1571, !DIExpression(), !1663, ptr %5, !DIExpression(), !1588)
  %79 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %80 = load i32, ptr %79, align 4
    #dbg_value(i32 %33, !1575, !DIExpression(), !1588)
  %81 = icmp slt i32 %26, %80, !dbg !1667
  br i1 %81, label %82, label %112, !dbg !1671

82:                                               ; preds = %78
  %83 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %84 = zext nneg i32 %26 to i64, !dbg !1671
  %85 = sub i32 %80, %26, !dbg !1672
  %86 = add nuw i32 %26, 1, !dbg !1672
  %87 = and i32 %85, 1, !dbg !1672
  %88 = icmp eq i32 %87, 0, !dbg !1672
  br i1 %88, label %94, label %89, !dbg !1672

89:                                               ; preds = %82
    #dbg_value(i32 %33, !1575, !DIExpression(), !1588)
  %90 = zext nneg i32 %33 to i64, !dbg !1673
  %91 = getelementptr inbounds nuw %struct.TdScar, ptr %83, i64 %90, !dbg !1673
  %92 = getelementptr inbounds nuw %struct.TdScar, ptr %83, i64 %84, !dbg !1674
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(48) %91, ptr noundef nonnull align 4 dereferenceable(48) %92, i64 48, i1 false), !dbg !1675
    #dbg_value(i64 %84, !1575, !DIExpression(), !1588)
  %93 = add nuw nsw i64 %84, 1, !dbg !1676
  br label %94, !dbg !1672

94:                                               ; preds = %89, %82
  %95 = phi i64 [ %84, %82 ], [ %93, %89 ]
  %96 = phi i32 [ %33, %82 ], [ %26, %89 ]
  %97 = icmp eq i32 %80, %86, !dbg !1672
  br i1 %97, label %112, label %98, !dbg !1672

98:                                               ; preds = %94, %98
  %99 = phi i64 [ %108, %98 ], [ %95, %94 ]
  %100 = phi i32 [ %111, %98 ], [ %96, %94 ]
    #dbg_value(i32 %100, !1575, !DIExpression(), !1588)
  %101 = zext nneg i32 %100 to i64, !dbg !1673
  %102 = getelementptr inbounds nuw %struct.TdScar, ptr %83, i64 %101, !dbg !1673
  %103 = getelementptr inbounds nuw %struct.TdScar, ptr %83, i64 %99, !dbg !1674
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(48) %102, ptr noundef nonnull align 4 dereferenceable(48) %103, i64 48, i1 false), !dbg !1677
    #dbg_value(i64 %99, !1575, !DIExpression(), !1588)
  %104 = add nuw nsw i64 %99, 1, !dbg !1676
  %105 = and i64 %99, 4294967295, !dbg !1673
    #dbg_value(i64 %99, !1575, !DIExpression(), !1588)
  %106 = getelementptr inbounds nuw %struct.TdScar, ptr %83, i64 %105, !dbg !1673
  %107 = getelementptr inbounds nuw %struct.TdScar, ptr %83, i64 %104, !dbg !1674
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(48) %106, ptr noundef nonnull align 4 dereferenceable(48) %107, i64 48, i1 false), !dbg !1678
    #dbg_value(i64 %104, !1575, !DIExpression(), !1588)
  %108 = add nuw nsw i64 %99, 2, !dbg !1676
  %109 = trunc nuw i64 %108 to i32, !dbg !1679
  %110 = icmp sgt i32 %80, %109, !dbg !1679
  %111 = trunc nuw i64 %104 to i32, !dbg !1680
  br i1 %110, label %98, label %112, !dbg !1680, !llvm.loop !1681

112:                                              ; preds = %94, %98, %78
  %113 = add nsw i32 %80, -1, !dbg !1683
  store i32 %113, ptr %79, align 4, !dbg !1684, !DIAssignID !1685
    #dbg_assign(i32 %113, !1571, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1685, ptr %79, !DIExpression(), !1588)
  br label %114, !dbg !1686

114:                                              ; preds = %77, %112
  %115 = phi i1 [ false, %77 ], [ true, %112 ]
  %116 = phi i32 [ -1, %77 ], [ %33, %112 ]
  %117 = add nsw i32 %1, -1, !dbg !1687
  %118 = uitofp nneg i32 %117 to float, !dbg !1688
  %119 = fdiv float %118, 1.100000e+01, !dbg !1689
    #dbg_value(float %119, !1576, !DIExpression(), !1588)
  %120 = fmul float %119, %119, !dbg !1690
  %121 = fmul float %119, 2.000000e+00, !dbg !1691
  %122 = fsub float 3.000000e+00, %121, !dbg !1692
  %123 = fmul float %120, %122, !dbg !1693
    #dbg_value(float %123, !1576, !DIExpression(), !1588)
  %124 = fmul float %123, 0x3FEB333320000000, !dbg !1694
  %125 = fadd float %124, 0x3FC3333320000000, !dbg !1695
  %126 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !1696
  %127 = load float, ptr %126, align 4, !dbg !1697
  %128 = fmul float %125, %127, !dbg !1698
  store float %128, ptr %126, align 4, !dbg !1699, !DIAssignID !1700
    #dbg_assign(float %128, !1569, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1700, ptr %126, !DIExpression(), !1588)
  %129 = fmul float %123, 0x3FEF5C28E0000000, !dbg !1701
  %130 = fadd float %129, 0x3F947AE140000000, !dbg !1702
  %131 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !1703
  %132 = load float, ptr %131, align 4, !dbg !1704
  %133 = fmul float %130, %132, !dbg !1705
  store float %133, ptr %131, align 4, !dbg !1706, !DIAssignID !1707
    #dbg_assign(float %133, !1569, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1707, ptr %131, !DIExpression(), !1588)
  %134 = call fastcc i32 @TQ_Fit(ptr noundef %5, ptr noundef %3) #15, !dbg !1708
  %135 = icmp eq i32 %134, 1, !dbg !1709
  br i1 %135, label %136, label %184, !dbg !1710

136:                                              ; preds = %114
  br i1 %115, label %137, label %155, !dbg !1711

137:                                              ; preds = %136
  %138 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1712
  %139 = zext nneg i32 %116 to i64, !dbg !1713
  %140 = getelementptr inbounds nuw %struct.TdScar, ptr %138, i64 %139, !dbg !1713
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 20, !dbg !1714
  %142 = load float, ptr %141, align 4, !dbg !1714
  %143 = getelementptr inbounds nuw i8, ptr %140, i64 24, !dbg !1714
  %144 = load float, ptr %143, align 4, !dbg !1714
    #dbg_assign(i1 poison, !1577, !DIExpression(DW_OP_LLVM_fragment, 0, 160), !1715, ptr poison, !DIExpression(), !1716)
    #dbg_value(float %142, !1577, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1716)
    #dbg_value(float %144, !1577, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1716)
    #dbg_assign(i1 poison, !1577, !DIExpression(DW_OP_LLVM_fragment, 224, 160), !1717, ptr poison, !DIExpression(), !1716)
  %145 = load float, ptr %126, align 4, !dbg !1718
  %146 = fcmp olt float %145, %142, !dbg !1720
  br i1 %146, label %147, label %148, !dbg !1721

147:                                              ; preds = %137
  store float %142, ptr %126, align 4, !dbg !1722, !DIAssignID !1723
    #dbg_assign(float %142, !1569, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1723, ptr %126, !DIExpression(), !1588)
  br label %148, !dbg !1724

148:                                              ; preds = %147, %137
  %149 = load float, ptr %131, align 4, !dbg !1725
  %150 = fcmp olt float %149, %144, !dbg !1727
  br i1 %150, label %151, label %152, !dbg !1728

151:                                              ; preds = %148
  store float %144, ptr %131, align 4, !dbg !1729, !DIAssignID !1730
    #dbg_assign(float %144, !1569, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1730, ptr %131, !DIExpression(), !1588)
  br label %152, !dbg !1731

152:                                              ; preds = %148, %151
  %153 = call fastcc i32 @TD_Add(ptr noundef %5, ptr noundef nonnull %3) #15, !dbg !1732
  %154 = icmp eq i32 %153, 1, !dbg !1733
  br i1 %154, label %163, label %184, !dbg !1734

155:                                              ; preds = %136
  %156 = call fastcc i32 @TD_Add(ptr noundef %5, ptr noundef nonnull %3) #15, !dbg !1732
  %157 = icmp eq i32 %156, 1, !dbg !1735
  br i1 %157, label %158, label %184, !dbg !1736

158:                                              ; preds = %155
    #dbg_value(i32 %28, !1573, !DIExpression(), !1588)
  %159 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1737
  %160 = add nsw i32 %28, 1, !dbg !1740
  store i32 %160, ptr %27, align 4, !dbg !1741, !DIAssignID !1742
    #dbg_assign(i32 %160, !1570, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1742, ptr %27, !DIExpression(), !1588)
  %161 = sext i32 %28 to i64, !dbg !1743
  %162 = getelementptr inbounds %struct.TdScar, ptr %159, i64 %161, !dbg !1743
  br label %163

163:                                              ; preds = %152, %158
  %164 = phi ptr [ %162, %158 ], [ %140, %152 ]
  %165 = phi i32 [ %28, %158 ], [ %116, %152 ], !dbg !1588
  %166 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1744
  %167 = load i32, ptr %166, align 4, !dbg !1744
  %168 = sext i32 %167 to i64, !dbg !1744
  %169 = getelementptr %struct.TdScar, ptr %5, i64 %168, !dbg !1744
  %170 = getelementptr i8, ptr %169, i64 -32, !dbg !1744
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(48) %164, ptr noundef nonnull align 4 dereferenceable(48) %170, i64 48, i1 false), !dbg !1744
    #dbg_value(i32 %165, !1573, !DIExpression(), !1588)
  %171 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1745
  %172 = load i32, ptr %171, align 4, !dbg !1746
  %173 = add nsw i32 %172, 1, !dbg !1747
  store i32 %173, ptr %171, align 4, !dbg !1748, !DIAssignID !1749
    #dbg_assign(i32 %173, !1570, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1749, ptr %171, !DIExpression(), !1588)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !1750
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false), !dbg !1751, !DIAssignID !1752
    #dbg_assign(i8 0, !1582, !DIExpression(), !1752, ptr %6, !DIExpression(), !1592)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !1753
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false), !dbg !1754, !DIAssignID !1755
    #dbg_assign(i8 0, !1585, !DIExpression(), !1755, ptr %7, !DIExpression(), !1592)
  %174 = call i32 @Port_TerrainProfNow() #14, !dbg !1756
    #dbg_value(i32 %174, !1586, !DIExpression(), !1592)
  call void @Port_TerrainCollectStatic(ptr noundef nonnull %4, ptr noundef nonnull %6) #14, !dbg !1757
  %175 = call fastcc i32 @TW_Build(ptr noundef %6, ptr noundef %4, ptr noundef %7) #15, !dbg !1758
  %176 = icmp eq i32 %175, 0, !dbg !1760
  br i1 %176, label %181, label %177, !dbg !1761

177:                                              ; preds = %163
    #dbg_value(ptr @sWalls, !473, !DIExpression(), !1762)
  %178 = load ptr, ptr @sWalls, align 8, !dbg !1765
  call void @free(ptr noundef %178) #14, !dbg !1766
  %179 = call ptr @memset(ptr noundef nonnull @sWalls, i32 noundef 0, i64 noundef 24) #14, !dbg !1767
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) @sWalls, ptr noundef nonnull align 8 dereferenceable(24) %7, i64 24, i1 false), !dbg !1768
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(3088) @sTerrain, ptr noundef nonnull align 4 dereferenceable(3088) %4, i64 3088, i1 false), !dbg !1769
  %180 = add nsw i32 %165, 1, !dbg !1770
  store i32 %180, ptr %25, align 4, !dbg !1771
    #dbg_value(i32 1, !1572, !DIExpression(), !1588)
  br label %185, !dbg !1772

181:                                              ; preds = %163
    #dbg_value(ptr %7, !473, !DIExpression(), !1773)
  %182 = load ptr, ptr %7, align 8, !dbg !1775
  call void @free(ptr noundef %182) #14, !dbg !1776
  %183 = call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i64 noundef 24) #14, !dbg !1777
  br label %185

184:                                              ; preds = %152, %114, %155
    #dbg_value(i32 0, !1572, !DIExpression(), !1588)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !1778
  br label %190, !dbg !1780

185:                                              ; preds = %177, %181
    #dbg_value(i32 poison, !1572, !DIExpression(), !1588)
    #dbg_value(ptr %6, !1004, !DIExpression(), !1782)
  %186 = load ptr, ptr %6, align 8, !dbg !1784
  call void @free(ptr noundef %186) #14, !dbg !1785
  %187 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i64 noundef 24) #14, !dbg !1786
  call void @Port_TerrainProfAdd(i32 noundef 4, i32 noundef %174) #14, !dbg !1787
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !1788
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !1788
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !1789
  br i1 %176, label %190, label %188, !dbg !1790

188:                                              ; preds = %185
    #dbg_value(ptr %4, !670, !DIExpression(), !1791)
  %189 = call i32 @Port_TerrainProfNow() #14, !dbg !1793
    #dbg_value(i32 %189, !675, !DIExpression(), !1791)
  call void @Port_TerrainApplyStructures(ptr noundef nonnull %4) #14, !dbg !1794
  call void @Port_TerrainProfAdd(i32 noundef 5, i32 noundef %189) #14, !dbg !1795
  br label %190, !dbg !1796

190:                                              ; preds = %184, %185, %188, %2
  %191 = phi i32 [ 0, %2 ], [ 1, %188 ], [ 0, %185 ], [ 0, %184 ], !dbg !1588
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1797
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1797
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1797
  ret i32 %191, !dbg !1798
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #6

declare !dbg !1799 dso_local i32 @Port_TerrainProfNow() local_unnamed_addr #1

declare !dbg !1802 dso_local void @Port_TerrainCollectStatic(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @TW_Build(ptr noundef nonnull readonly captures(none) %0, ptr noundef nonnull %1, ptr noundef nonnull %2) unnamed_addr #0 !dbg !1805 {
  %4 = alloca %struct.TwSide, align 8, !DIAssignID !1897
    #dbg_assign(i1 poison, !1898, !DIExpression(), !1897, ptr %4, !DIExpression(), !1917)
  %5 = alloca [36 x float], align 16, !DIAssignID !1921
  %6 = alloca [3 x float], align 4, !DIAssignID !1922
    #dbg_assign(i1 poison, !1877, !DIExpression(), !1922, ptr %6, !DIExpression(), !1923)
    #dbg_value(ptr poison, !1906, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1917)
    #dbg_value(ptr poison, !1906, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1917)
    #dbg_value(ptr %0, !1809, !DIExpression(), !1924)
    #dbg_value(ptr %1, !1810, !DIExpression(), !1924)
    #dbg_value(ptr %2, !1811, !DIExpression(), !1924)
    #dbg_value(i32 0, !1821, !DIExpression(), !1924)
    #dbg_value(i32 0, !1824, !DIExpression(), !1924)
    #dbg_value(ptr %2, !473, !DIExpression(), !1925)
  %7 = load ptr, ptr %2, align 8, !dbg !1927
  tail call void @free(ptr noundef %7) #14, !dbg !1928
  %8 = tail call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i64 noundef 24) #14, !dbg !1929
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1930
  %10 = load i32, ptr %9, align 8, !dbg !1930
  %11 = icmp eq i32 %10, 0, !dbg !1932
  br i1 %11, label %12, label %537, !dbg !1933

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1934
  %14 = load i32, ptr %13, align 8, !dbg !1934
  %15 = icmp eq i32 %14, 0, !dbg !1936
  br i1 %15, label %537, label %16, !dbg !1937

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8, !dbg !1938
  %18 = sext i32 %14 to i64, !dbg !1939
  tail call void @qsort(ptr noundef %17, i64 noundef %18, i64 noundef 36, ptr noundef nonnull @tw_tri_cmp) #14, !dbg !1940
  %19 = load i32, ptr %13, align 8, !dbg !1941
  %20 = sext i32 %19 to i64, !dbg !1942
  %21 = mul nsw i64 %20, 72, !dbg !1943
  %22 = tail call ptr @malloc(i64 noundef %21) #14, !dbg !1944
    #dbg_value(ptr %22, !1812, !DIExpression(), !1924)
  %23 = icmp eq ptr %22, null, !dbg !1945
  br i1 %23, label %537, label %24, !dbg !1947

24:                                               ; preds = %16
    #dbg_value(i32 0, !1821, !DIExpression(), !1924)
    #dbg_value(i32 0, !1822, !DIExpression(), !1924)
  %25 = load i32, ptr %13, align 8, !dbg !1948
  %26 = icmp sgt i32 %25, 0, !dbg !1949
  br i1 %26, label %28, label %27, !dbg !1950

27:                                               ; preds = %24
  tail call void @qsort(ptr noundef nonnull %22, i64 noundef 0, i64 noundef 24, ptr noundef nonnull @tw_edge_cmp) #14, !dbg !1951
    #dbg_value(i32 0, !1822, !DIExpression(), !1924)
    #dbg_value(i32 0, !1824, !DIExpression(), !1924)
  br label %219, !dbg !1952

28:                                               ; preds = %24, %141
  %29 = phi i32 [ %142, %141 ], [ %25, %24 ]
  %30 = phi i64 [ %144, %141 ], [ 0, %24 ]
  %31 = phi i32 [ %143, %141 ], [ 0, %24 ]
    #dbg_value(i32 %31, !1821, !DIExpression(), !1924)
    #dbg_value(i64 %30, !1822, !DIExpression(), !1924)
  %32 = icmp eq i64 %30, 0, !dbg !1954
  %33 = load ptr, ptr %0, align 8, !dbg !1956
  br i1 %32, label %39, label %34, !dbg !1957

34:                                               ; preds = %28
  %35 = getelementptr inbounds nuw %struct.TwTri, ptr %33, i64 %30, !dbg !1958
  %36 = getelementptr inbounds i8, ptr %35, i64 -36, !dbg !1959
  %37 = tail call i32 @tw_tri_cmp(ptr noundef nonnull %35, ptr noundef nonnull %36) #15, !dbg !1960
  %38 = icmp eq i32 %37, 0, !dbg !1961
  br i1 %38, label %141, label %39, !dbg !1962

39:                                               ; preds = %34, %28
    #dbg_value(i32 %31, !1821, !DIExpression(), !1924)
    #dbg_value(i32 0, !1823, !DIExpression(), !1924)
  %40 = sext i32 %31 to i64, !dbg !1963
    #dbg_value(i64 %40, !1821, !DIExpression(), !1924)
    #dbg_value(i64 0, !1823, !DIExpression(), !1924)
  %41 = getelementptr inbounds nuw %struct.TwTri, ptr %33, i64 %30, !dbg !1964
    #dbg_value(ptr %41, !1826, !DIExpression(), !1965)
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 12, !dbg !1966
    #dbg_value(ptr %42, !1833, !DIExpression(), !1965)
    #dbg_value(ptr %41, !382, !DIExpression(), !1967)
    #dbg_value(ptr %42, !383, !DIExpression(), !1967)
    #dbg_value(i64 0, !384, !DIExpression(), !1967)
  %43 = load float, ptr %41, align 4, !dbg !1969
  %44 = load float, ptr %42, align 4, !dbg !1970
  %45 = fcmp olt float %43, %44, !dbg !1971
  br i1 %45, label %65, label %63, !dbg !1972

46:                                               ; preds = %63
    #dbg_value(i64 1, !384, !DIExpression(), !1967)
  %47 = getelementptr inbounds nuw i8, ptr %41, i64 4, !dbg !1969
  %48 = load float, ptr %47, align 4, !dbg !1969
  %49 = getelementptr inbounds nuw i8, ptr %41, i64 16, !dbg !1970
  %50 = load float, ptr %49, align 4, !dbg !1970
  %51 = fcmp olt float %48, %50, !dbg !1973
  br i1 %51, label %65, label %52, !dbg !1974

52:                                               ; preds = %46
  %53 = fcmp ogt float %48, %50, !dbg !1975
    #dbg_value(i64 1, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %53, label %65, label %54, !dbg !1976

54:                                               ; preds = %52
    #dbg_value(i64 2, !384, !DIExpression(), !1967)
  %55 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !1969
  %56 = load float, ptr %55, align 4, !dbg !1969
  %57 = getelementptr inbounds nuw i8, ptr %41, i64 20, !dbg !1970
  %58 = load float, ptr %57, align 4, !dbg !1970
  %59 = fcmp olt float %56, %58, !dbg !1977
  br i1 %59, label %65, label %60, !dbg !1978

60:                                               ; preds = %54
  %61 = fcmp ogt float %56, %58, !dbg !1979
    #dbg_value(i64 2, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %61, label %65, label %62, !dbg !1980

62:                                               ; preds = %60
    #dbg_value(i64 3, !384, !DIExpression(), !1967)
  br label %65, !dbg !1981

63:                                               ; preds = %39
  %64 = fcmp ogt float %43, %44, !dbg !1982
    #dbg_value(i64 0, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %64, label %65, label %46, !dbg !1983

65:                                               ; preds = %52, %60, %63, %54, %46, %62, %39
  %66 = phi ptr [ %42, %54 ], [ %42, %39 ], [ %42, %62 ], [ %42, %46 ], [ %41, %63 ], [ %41, %60 ], [ %41, %52 ]
  %67 = phi ptr [ %41, %54 ], [ %41, %39 ], [ %41, %62 ], [ %41, %46 ], [ %42, %63 ], [ %42, %60 ], [ %42, %52 ], !dbg !1984
    #dbg_value(ptr %67, !1826, !DIExpression(), !1965)
    #dbg_value(ptr %66, !1833, !DIExpression(), !1965)
  %68 = getelementptr inbounds %struct.TwEdge, ptr %22, i64 %40, !dbg !1985
  %69 = tail call ptr @memcpy(ptr noundef nonnull %68, ptr noundef nonnull %67, i64 noundef 12) #14, !dbg !1986
    #dbg_value(i64 %40, !1821, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1924)
  %70 = getelementptr inbounds nuw i8, ptr %68, i64 12, !dbg !1987
  %71 = tail call ptr @memcpy(ptr noundef nonnull %70, ptr noundef nonnull %66, i64 noundef 12) #14, !dbg !1988
    #dbg_value(i64 1, !1823, !DIExpression(), !1924)
  %72 = load ptr, ptr %0, align 8, !dbg !1956
  %73 = getelementptr inbounds nuw %struct.TwTri, ptr %72, i64 %30, !dbg !1964
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 12, !dbg !1989
    #dbg_value(ptr %74, !1826, !DIExpression(), !1965)
  %75 = getelementptr inbounds nuw i8, ptr %73, i64 24, !dbg !1990
    #dbg_value(ptr %75, !1833, !DIExpression(), !1965)
    #dbg_value(ptr %74, !382, !DIExpression(), !1967)
    #dbg_value(ptr %75, !383, !DIExpression(), !1967)
    #dbg_value(i64 0, !384, !DIExpression(), !1967)
  %76 = load float, ptr %74, align 4, !dbg !1969
  %77 = load float, ptr %75, align 4, !dbg !1970
  %78 = fcmp olt float %76, %77, !dbg !1991
  br i1 %78, label %98, label %79, !dbg !1992

79:                                               ; preds = %65
  %80 = fcmp ogt float %76, %77, !dbg !1993
    #dbg_value(i64 0, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %80, label %98, label %81, !dbg !1994

81:                                               ; preds = %79
    #dbg_value(i64 1, !384, !DIExpression(), !1967)
  %82 = getelementptr inbounds nuw i8, ptr %73, i64 16, !dbg !1969
  %83 = load float, ptr %82, align 4, !dbg !1969
  %84 = getelementptr inbounds nuw i8, ptr %73, i64 28, !dbg !1970
  %85 = load float, ptr %84, align 4, !dbg !1970
  %86 = fcmp olt float %83, %85, !dbg !1995
  br i1 %86, label %98, label %87, !dbg !1996

87:                                               ; preds = %81
  %88 = fcmp ogt float %83, %85, !dbg !1997
    #dbg_value(i64 1, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %88, label %98, label %89, !dbg !1998

89:                                               ; preds = %87
    #dbg_value(i64 2, !384, !DIExpression(), !1967)
  %90 = getelementptr inbounds nuw i8, ptr %73, i64 20, !dbg !1969
  %91 = load float, ptr %90, align 4, !dbg !1969
  %92 = getelementptr inbounds nuw i8, ptr %73, i64 32, !dbg !1970
  %93 = load float, ptr %92, align 4, !dbg !1970
  %94 = fcmp olt float %91, %93, !dbg !1999
  br i1 %94, label %98, label %95, !dbg !2000

95:                                               ; preds = %89
  %96 = fcmp ogt float %91, %93, !dbg !2001
    #dbg_value(i64 2, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %96, label %98, label %97, !dbg !2002

97:                                               ; preds = %95
    #dbg_value(i64 3, !384, !DIExpression(), !1967)
  br label %98, !dbg !2003

98:                                               ; preds = %95, %87, %79, %89, %81, %97, %65
  %99 = phi ptr [ %75, %89 ], [ %75, %65 ], [ %75, %97 ], [ %75, %81 ], [ %74, %79 ], [ %74, %87 ], [ %74, %95 ]
  %100 = phi ptr [ %74, %89 ], [ %74, %65 ], [ %74, %97 ], [ %74, %81 ], [ %75, %79 ], [ %75, %87 ], [ %75, %95 ], !dbg !2004
    #dbg_value(ptr %100, !1826, !DIExpression(), !1965)
    #dbg_value(ptr %99, !1833, !DIExpression(), !1965)
  %101 = getelementptr %struct.TwEdge, ptr %22, i64 %40, !dbg !1985
  %102 = getelementptr i8, ptr %101, i64 24, !dbg !1985
  %103 = tail call ptr @memcpy(ptr noundef nonnull %102, ptr noundef nonnull %100, i64 noundef 12) #14, !dbg !1986
    #dbg_value(i64 %40, !1821, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1924)
  %104 = getelementptr i8, ptr %101, i64 36, !dbg !1987
  %105 = tail call ptr @memcpy(ptr noundef nonnull %104, ptr noundef nonnull %99, i64 noundef 12) #14, !dbg !1988
    #dbg_value(i64 2, !1823, !DIExpression(), !1924)
  %106 = load ptr, ptr %0, align 8, !dbg !1956
  %107 = getelementptr inbounds nuw %struct.TwTri, ptr %106, i64 %30, !dbg !1964
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 24, !dbg !2005
    #dbg_value(ptr %108, !1826, !DIExpression(), !1965)
    #dbg_value(ptr %107, !1833, !DIExpression(), !1965)
    #dbg_value(ptr %108, !382, !DIExpression(), !1967)
    #dbg_value(ptr %107, !383, !DIExpression(), !1967)
    #dbg_value(i64 0, !384, !DIExpression(), !1967)
  %109 = load float, ptr %108, align 4, !dbg !1969
  %110 = load float, ptr %107, align 4, !dbg !1970
  %111 = fcmp olt float %109, %110, !dbg !2006
  br i1 %111, label %131, label %112, !dbg !2007

112:                                              ; preds = %98
  %113 = fcmp ogt float %109, %110, !dbg !2008
    #dbg_value(i64 0, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %113, label %131, label %114, !dbg !2009

114:                                              ; preds = %112
    #dbg_value(i64 1, !384, !DIExpression(), !1967)
  %115 = getelementptr inbounds nuw i8, ptr %107, i64 28, !dbg !1969
  %116 = load float, ptr %115, align 4, !dbg !1969
  %117 = getelementptr inbounds nuw i8, ptr %107, i64 4, !dbg !1970
  %118 = load float, ptr %117, align 4, !dbg !1970
  %119 = fcmp olt float %116, %118, !dbg !2010
  br i1 %119, label %131, label %120, !dbg !2011

120:                                              ; preds = %114
  %121 = fcmp ogt float %116, %118, !dbg !2012
    #dbg_value(i64 1, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %121, label %131, label %122, !dbg !2013

122:                                              ; preds = %120
    #dbg_value(i64 2, !384, !DIExpression(), !1967)
  %123 = getelementptr inbounds nuw i8, ptr %107, i64 32, !dbg !1969
  %124 = load float, ptr %123, align 4, !dbg !1969
  %125 = getelementptr inbounds nuw i8, ptr %107, i64 8, !dbg !1970
  %126 = load float, ptr %125, align 4, !dbg !1970
  %127 = fcmp olt float %124, %126, !dbg !2014
  br i1 %127, label %131, label %128, !dbg !2015

128:                                              ; preds = %122
  %129 = fcmp ogt float %124, %126, !dbg !2016
    #dbg_value(i64 2, !384, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1967)
  br i1 %129, label %131, label %130, !dbg !2017

130:                                              ; preds = %128
    #dbg_value(i64 3, !384, !DIExpression(), !1967)
  br label %131, !dbg !2018

131:                                              ; preds = %128, %120, %112, %122, %114, %130, %98
  %132 = phi ptr [ %107, %122 ], [ %107, %98 ], [ %107, %130 ], [ %107, %114 ], [ %108, %112 ], [ %108, %120 ], [ %108, %128 ]
  %133 = phi ptr [ %108, %122 ], [ %108, %98 ], [ %108, %130 ], [ %108, %114 ], [ %107, %112 ], [ %107, %120 ], [ %107, %128 ], !dbg !2019
    #dbg_value(ptr %133, !1826, !DIExpression(), !1965)
    #dbg_value(ptr %132, !1833, !DIExpression(), !1965)
  %134 = getelementptr %struct.TwEdge, ptr %22, i64 %40, !dbg !1985
  %135 = getelementptr i8, ptr %134, i64 48, !dbg !1985
  %136 = tail call ptr @memcpy(ptr noundef nonnull %135, ptr noundef nonnull %133, i64 noundef 12) #14, !dbg !1986
  %137 = add i32 %31, 3, !dbg !2020
    #dbg_value(i64 %40, !1821, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1924)
  %138 = getelementptr i8, ptr %134, i64 60, !dbg !1987
  %139 = tail call ptr @memcpy(ptr noundef nonnull %138, ptr noundef nonnull %132, i64 noundef 12) #14, !dbg !1988
    #dbg_value(i64 3, !1823, !DIExpression(), !1924)
  %140 = load i32, ptr %13, align 8, !dbg !1948
  br label %141, !dbg !2021

141:                                              ; preds = %131, %34
  %142 = phi i32 [ %29, %34 ], [ %140, %131 ], !dbg !1948
  %143 = phi i32 [ %31, %34 ], [ %137, %131 ], !dbg !2022
    #dbg_value(i32 %143, !1821, !DIExpression(), !1924)
  %144 = add nuw nsw i64 %30, 1, !dbg !2021
    #dbg_value(i64 %144, !1822, !DIExpression(), !1924)
  %145 = sext i32 %142 to i64, !dbg !2023
  %146 = icmp slt i64 %144, %145, !dbg !2023
  br i1 %146, label %28, label %147, !dbg !2024, !llvm.loop !2025

147:                                              ; preds = %141
  %148 = sext i32 %143 to i64, !dbg !2028
  tail call void @qsort(ptr noundef nonnull %22, i64 noundef %148, i64 noundef 24, ptr noundef nonnull @tw_edge_cmp) #14, !dbg !1951
    #dbg_value(i32 0, !1822, !DIExpression(), !1924)
    #dbg_value(i32 0, !1824, !DIExpression(), !1924)
  %149 = icmp sgt i32 %143, 0, !dbg !2029
  br i1 %149, label %150, label %219, !dbg !1952

150:                                              ; preds = %147, %216
  %151 = phi i32 [ %209, %216 ], [ 0, %147 ]
  %152 = phi i32 [ %217, %216 ], [ 0, %147 ]
    #dbg_value(i32 %151, !1822, !DIExpression(), !1924)
    #dbg_value(i32 %152, !1824, !DIExpression(), !1924)
  %153 = zext nneg i32 %151 to i64, !dbg !2031
  %154 = getelementptr inbounds nuw %struct.TwEdge, ptr %22, i64 %153, !dbg !2031
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 4, !dbg !2033
  %156 = getelementptr inbounds nuw i8, ptr %154, i64 8, !dbg !2033
  %157 = getelementptr inbounds nuw i8, ptr %154, i64 12, !dbg !2033
  %158 = getelementptr inbounds nuw i8, ptr %154, i64 16, !dbg !2033
  %159 = getelementptr inbounds nuw i8, ptr %154, i64 20, !dbg !2033
  %160 = add nuw nsw i32 %151, 1, !dbg !2050
  %161 = tail call i32 @llvm.smax.i32(i32 %143, i32 %160), !dbg !2050
  br label %162, !dbg !2050

162:                                              ; preds = %150, %191
  %163 = phi i64 [ %153, %150 ], [ %164, %191 ]
  %164 = add nuw nsw i64 %163, 1, !dbg !2051
    #dbg_value(i64 %164, !1823, !DIExpression(), !1924)
  %165 = icmp slt i64 %164, %148, !dbg !2052
  br i1 %165, label %166, label %208, !dbg !2050

166:                                              ; preds = %162
  %167 = getelementptr inbounds nuw %struct.TwEdge, ptr %22, i64 %164, !dbg !2053
    #dbg_value(ptr %154, !2042, !DIExpression(), !2054)
    #dbg_value(ptr %167, !2043, !DIExpression(), !2054)
    #dbg_value(ptr %154, !2044, !DIExpression(), !2054)
    #dbg_value(ptr %167, !2047, !DIExpression(), !2054)
    #dbg_value(i64 0, !2048, !DIExpression(), !2054)
  %168 = load float, ptr %154, align 4, !dbg !2033
  %169 = load float, ptr %167, align 4, !dbg !2055
    #dbg_value(i64 0, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2054)
  %170 = fcmp ueq float %168, %169, !dbg !2056
  br i1 %170, label %171, label %206, !dbg !2056

171:                                              ; preds = %166
    #dbg_value(i64 1, !2048, !DIExpression(), !2054)
  %172 = load float, ptr %155, align 4, !dbg !2033
  %173 = getelementptr inbounds nuw i8, ptr %167, i64 4, !dbg !2055
  %174 = load float, ptr %173, align 4, !dbg !2055
    #dbg_value(i64 1, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2054)
  %175 = fcmp ueq float %172, %174, !dbg !2057
  br i1 %175, label %176, label %204, !dbg !2057

176:                                              ; preds = %171
    #dbg_value(i64 2, !2048, !DIExpression(), !2054)
  %177 = load float, ptr %156, align 4, !dbg !2033
  %178 = getelementptr inbounds nuw i8, ptr %167, i64 8, !dbg !2055
  %179 = load float, ptr %178, align 4, !dbg !2055
    #dbg_value(i64 2, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2054)
  %180 = fcmp ueq float %177, %179, !dbg !2058
  br i1 %180, label %181, label %202, !dbg !2058

181:                                              ; preds = %176
    #dbg_value(i64 3, !2048, !DIExpression(), !2054)
  %182 = load float, ptr %157, align 4, !dbg !2033
  %183 = getelementptr inbounds nuw i8, ptr %167, i64 12, !dbg !2055
  %184 = load float, ptr %183, align 4, !dbg !2055
    #dbg_value(i64 3, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2054)
  %185 = fcmp ueq float %182, %184, !dbg !2059
  br i1 %185, label %186, label %198, !dbg !2059

186:                                              ; preds = %181
    #dbg_value(i64 4, !2048, !DIExpression(), !2054)
  %187 = load float, ptr %158, align 4, !dbg !2033
  %188 = getelementptr inbounds nuw i8, ptr %167, i64 16, !dbg !2055
  %189 = load float, ptr %188, align 4, !dbg !2055
    #dbg_value(i64 4, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2054)
  %190 = fcmp ueq float %187, %189, !dbg !2060
  br i1 %190, label %191, label %196, !dbg !2060

191:                                              ; preds = %186
    #dbg_value(i64 5, !2048, !DIExpression(), !2054)
  %192 = load float, ptr %159, align 4, !dbg !2033
  %193 = getelementptr inbounds nuw i8, ptr %167, i64 20, !dbg !2055
  %194 = load float, ptr %193, align 4, !dbg !2055
    #dbg_value(i64 5, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2054)
  %195 = fcmp ueq float %192, %194, !dbg !2061
  br i1 %195, label %162, label %200, !dbg !2061

196:                                              ; preds = %186
  %197 = trunc nuw nsw i64 %164 to i32
  br label %208, !dbg !2062

198:                                              ; preds = %181
  %199 = trunc nuw nsw i64 %164 to i32
  br label %208, !dbg !2062

200:                                              ; preds = %191
  %201 = trunc nuw nsw i64 %164 to i32
  br label %208, !dbg !2062

202:                                              ; preds = %176
  %203 = trunc nuw nsw i64 %164 to i32
  br label %208, !dbg !2062

204:                                              ; preds = %171
  %205 = trunc nuw nsw i64 %164 to i32
  br label %208, !dbg !2062

206:                                              ; preds = %166
  %207 = trunc nuw nsw i64 %164 to i32
  br label %208, !dbg !2062

208:                                              ; preds = %162, %206, %204, %202, %200, %198, %196
  %209 = phi i32 [ %207, %206 ], [ %197, %196 ], [ %199, %198 ], [ %201, %200 ], [ %203, %202 ], [ %205, %204 ], [ %161, %162 ], !dbg !2051
  %210 = sub nsw i32 %209, %151, !dbg !2062
  %211 = icmp eq i32 %210, 1, !dbg !2064
  br i1 %211, label %212, label %216, !dbg !2065

212:                                              ; preds = %208
  %213 = add nsw i32 %152, 1, !dbg !2066
    #dbg_value(i32 %213, !1824, !DIExpression(), !1924)
  %214 = sext i32 %152 to i64, !dbg !2067
  %215 = getelementptr inbounds %struct.TwEdge, ptr %22, i64 %214, !dbg !2067
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %215, ptr noundef nonnull align 4 dereferenceable(24) %154, i64 24, i1 false), !dbg !2068
  br label %216, !dbg !2067

216:                                              ; preds = %212, %208
  %217 = phi i32 [ %213, %212 ], [ %152, %208 ], !dbg !1924
    #dbg_value(i32 %209, !1822, !DIExpression(), !1924)
    #dbg_value(i32 %217, !1824, !DIExpression(), !1924)
  %218 = icmp slt i32 %209, %143, !dbg !2069
  br i1 %218, label %150, label %219, !dbg !2070, !llvm.loop !2071

219:                                              ; preds = %216, %27, %147
  %220 = phi i32 [ 0, %147 ], [ 0, %27 ], [ %217, %216 ], !dbg !1924
  %221 = shl nsw i32 %220, 1, !dbg !2074
  %222 = add nsw i32 %221, 2, !dbg !2075
  %223 = sext i32 %222 to i64, !dbg !2076
  %224 = shl nsw i64 %223, 2, !dbg !2077
  %225 = tail call ptr @malloc(i64 noundef %224) #14, !dbg !2078
    #dbg_value(ptr %225, !1825, !DIExpression(), !1924)
  %226 = icmp eq ptr %225, null, !dbg !2079
  br i1 %226, label %253, label %227, !dbg !2081

227:                                              ; preds = %219
  %228 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2082
    #dbg_value(i32 0, !1822, !DIExpression(), !1924)
  %229 = icmp sgt i32 %220, 0, !dbg !2083
  br i1 %229, label %230, label %531, !dbg !2084

230:                                              ; preds = %227
  %231 = getelementptr inbounds nuw i8, ptr %225, i64 4
  %232 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %233 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %234 = getelementptr inbounds nuw i8, ptr %4, i64 20
  %235 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %236 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %237 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %238 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %239 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %240 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %241 = getelementptr inbounds nuw i8, ptr %5, i64 96
  %242 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %243 = getelementptr inbounds nuw i8, ptr %5, i64 52
  %244 = getelementptr inbounds nuw i8, ptr %5, i64 100
  %245 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %246 = getelementptr inbounds nuw i8, ptr %5, i64 56
  %247 = getelementptr inbounds nuw i8, ptr %5, i64 104
  %248 = getelementptr inbounds nuw i8, ptr %5, i64 108
  %249 = getelementptr inbounds nuw i8, ptr %5, i64 60
  %250 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %251 = zext nneg i32 %220 to i64, !dbg !2084
  %252 = zext nneg i32 %220 to i64, !dbg !2085
  br label %254, !dbg !2084

253:                                              ; preds = %219
  tail call void @free(ptr noundef nonnull %22) #14, !dbg !2086
  br label %537, !dbg !2088

254:                                              ; preds = %230, %528
  %255 = phi i64 [ 0, %230 ], [ %529, %528 ]
    #dbg_value(i64 %255, !1822, !DIExpression(), !1924)
  %256 = load i32, ptr %228, align 8, !dbg !2082
  %257 = icmp eq i32 %256, 0, !dbg !2089
  br i1 %257, label %258, label %531, !dbg !2090

258:                                              ; preds = %254
  %259 = getelementptr inbounds nuw %struct.TwEdge, ptr %22, i64 %255, !dbg !2091
    #dbg_value(ptr %259, !1837, !DIExpression(), !2092)
  %260 = getelementptr inbounds nuw i8, ptr %259, i64 12, !dbg !2093
    #dbg_value(ptr %260, !1841, !DIExpression(), !2092)
    #dbg_value(i32 2, !1844, !DIExpression(), !2092)
    #dbg_value(i64 0, !1823, !DIExpression(), !1924)
    #dbg_value(float 0.000000e+00, !1843, !DIExpression(), !2092)
  %261 = load float, ptr %260, align 4, !dbg !2094
  %262 = load float, ptr %259, align 4, !dbg !2098
  %263 = fsub float %261, %262, !dbg !2099
    #dbg_value(float %263, !1842, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2092)
  %264 = fmul float %263, %263, !dbg !2100
    #dbg_value(float %264, !1843, !DIExpression(), !2092)
    #dbg_value(i64 1, !1823, !DIExpression(), !1924)
  %265 = getelementptr inbounds nuw i8, ptr %259, i64 16, !dbg !2094
  %266 = load float, ptr %265, align 4, !dbg !2094
  %267 = getelementptr inbounds nuw i8, ptr %259, i64 4, !dbg !2098
  %268 = load float, ptr %267, align 4, !dbg !2098
  %269 = fsub float %266, %268, !dbg !2101
    #dbg_value(float %269, !1842, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2092)
  %270 = fmul float %269, %269, !dbg !2100
  %271 = fadd float %264, %270, !dbg !2102
    #dbg_value(float %271, !1843, !DIExpression(), !2092)
    #dbg_value(i64 2, !1823, !DIExpression(), !1924)
  %272 = getelementptr inbounds nuw i8, ptr %259, i64 20, !dbg !2094
  %273 = load float, ptr %272, align 4, !dbg !2094
  %274 = getelementptr inbounds nuw i8, ptr %259, i64 8, !dbg !2098
  %275 = load float, ptr %274, align 4, !dbg !2098
  %276 = fsub float %273, %275, !dbg !2103
    #dbg_value(float %276, !1842, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2092)
  %277 = fmul float %276, %276, !dbg !2100
  %278 = fadd float %271, %277, !dbg !2104
    #dbg_value(float %278, !1843, !DIExpression(), !2092)
    #dbg_value(i64 3, !1823, !DIExpression(), !1924)
  %279 = fcmp olt float %278, 0x3E45798EE0000000, !dbg !2105
  br i1 %279, label %528, label %280, !dbg !2107

280:                                              ; preds = %258
  store float 0.000000e+00, ptr %225, align 4, !dbg !2108
  store float 1.000000e+00, ptr %231, align 4, !dbg !2109
    #dbg_value(i32 0, !1823, !DIExpression(), !1924)
    #dbg_value(i32 2, !1844, !DIExpression(), !2092)
  br label %285, !dbg !2110

281:                                              ; preds = %365
    #dbg_value(i32 1, !1823, !DIExpression(), !1924)
  %282 = icmp sgt i32 %366, 1, !dbg !2111
  br i1 %282, label %283, label %528, !dbg !2112

283:                                              ; preds = %281
  %284 = zext nneg i32 %366 to i64, !dbg !2113
  br label %372, !dbg !2114

285:                                              ; preds = %280, %365
  %286 = phi i64 [ 0, %280 ], [ %367, %365 ]
  %287 = phi i32 [ 2, %280 ], [ %366, %365 ]
    #dbg_value(i64 %286, !1823, !DIExpression(), !1924)
    #dbg_value(i32 %287, !1844, !DIExpression(), !2092)
  %288 = icmp eq i64 %286, %255, !dbg !2115
  br i1 %288, label %365, label %289, !dbg !2116

289:                                              ; preds = %285
    #dbg_value(float 0.000000e+00, !1853, !DIExpression(), !2117)
    #dbg_value(i32 0, !1854, !DIExpression(), !2117)
  %290 = getelementptr inbounds nuw %struct.TwEdge, ptr %22, i64 %286
    #dbg_value(i64 0, !1854, !DIExpression(), !2117)
    #dbg_value(float 0.000000e+00, !1845, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2117)
    #dbg_value(i64 0, !1855, !DIExpression(), !2117)
  %291 = load float, ptr %290, align 4, !dbg !2118
  %292 = load float, ptr %259, align 4, !dbg !2122
  %293 = fsub float %291, %292, !dbg !2123
    #dbg_value(float %293, !1856, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2124)
  %294 = fmul float %293, %263, !dbg !2125
  %295 = fadd float %294, 0.000000e+00, !dbg !2126
    #dbg_value(i64 1, !1855, !DIExpression(), !2117)
  %296 = getelementptr inbounds nuw i8, ptr %290, i64 4, !dbg !2118
  %297 = load float, ptr %296, align 4, !dbg !2118
  %298 = load float, ptr %267, align 4, !dbg !2122
  %299 = fsub float %297, %298, !dbg !2127
    #dbg_value(float %299, !1856, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2124)
  %300 = fmul float %299, %269, !dbg !2125
  %301 = fadd float %295, %300, !dbg !2128
    #dbg_value(i64 2, !1855, !DIExpression(), !2117)
  %302 = getelementptr inbounds nuw i8, ptr %290, i64 8, !dbg !2118
  %303 = load float, ptr %302, align 4, !dbg !2118
  %304 = load float, ptr %274, align 4, !dbg !2122
  %305 = fsub float %303, %304, !dbg !2129
    #dbg_value(float %305, !1856, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2124)
  %306 = fmul float %305, %276, !dbg !2125
  %307 = fadd float %301, %306, !dbg !2130
    #dbg_value(i64 3, !1855, !DIExpression(), !2117)
  %308 = fdiv float %307, %278, !dbg !2131
    #dbg_value(float %308, !1845, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2117)
    #dbg_value(i64 0, !1855, !DIExpression(), !2117)
  %309 = fmul float %308, %263, !dbg !2132
  %310 = fsub float %293, %309, !dbg !2133
    #dbg_value(float %310, !1860, !DIExpression(), !2134)
  %311 = fmul float %310, %310, !dbg !2135
    #dbg_value(float %311, !1853, !DIExpression(), !2117)
    #dbg_value(i64 1, !1855, !DIExpression(), !2117)
  %312 = fmul float %308, %269, !dbg !2132
  %313 = fsub float %299, %312, !dbg !2136
    #dbg_value(float %313, !1860, !DIExpression(), !2134)
  %314 = fmul float %313, %313, !dbg !2135
  %315 = fadd float %311, %314, !dbg !2137
    #dbg_value(float %315, !1853, !DIExpression(), !2117)
    #dbg_value(i64 2, !1855, !DIExpression(), !2117)
  %316 = fmul float %308, %276, !dbg !2132
  %317 = fsub float %305, %316, !dbg !2138
    #dbg_value(float %317, !1860, !DIExpression(), !2134)
  %318 = fmul float %317, %317, !dbg !2135
  %319 = fadd float %315, %318, !dbg !2139
    #dbg_value(float %319, !1853, !DIExpression(), !2117)
    #dbg_value(i64 1, !1854, !DIExpression(), !2117)
    #dbg_value(float 0.000000e+00, !1845, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2117)
    #dbg_value(i64 0, !1855, !DIExpression(), !2117)
  %320 = getelementptr inbounds nuw i8, ptr %290, i64 12, !dbg !2118
  %321 = load float, ptr %320, align 4, !dbg !2118
  %322 = fsub float %321, %292, !dbg !2140
    #dbg_value(float %322, !1856, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2124)
  %323 = fmul float %322, %263, !dbg !2125
  %324 = fadd float %323, 0.000000e+00, !dbg !2141
    #dbg_value(i64 1, !1855, !DIExpression(), !2117)
  %325 = getelementptr inbounds nuw i8, ptr %290, i64 16, !dbg !2118
  %326 = load float, ptr %325, align 4, !dbg !2118
  %327 = fsub float %326, %298, !dbg !2142
    #dbg_value(float %327, !1856, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2124)
  %328 = fmul float %327, %269, !dbg !2125
  %329 = fadd float %324, %328, !dbg !2143
    #dbg_value(i64 2, !1855, !DIExpression(), !2117)
  %330 = getelementptr inbounds nuw i8, ptr %290, i64 20, !dbg !2118
  %331 = load float, ptr %330, align 4, !dbg !2118
  %332 = fsub float %331, %304, !dbg !2144
    #dbg_value(float %332, !1856, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2124)
  %333 = fmul float %332, %276, !dbg !2125
  %334 = fadd float %329, %333, !dbg !2145
    #dbg_value(i64 3, !1855, !DIExpression(), !2117)
  %335 = fdiv float %334, %278, !dbg !2146
    #dbg_value(float %335, !1845, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2117)
    #dbg_value(i64 0, !1855, !DIExpression(), !2117)
  %336 = fmul float %335, %263, !dbg !2132
  %337 = fsub float %322, %336, !dbg !2147
    #dbg_value(float %337, !1860, !DIExpression(), !2134)
  %338 = fmul float %337, %337, !dbg !2135
  %339 = fadd float %319, %338, !dbg !2148
    #dbg_value(float %339, !1853, !DIExpression(), !2117)
    #dbg_value(i64 1, !1855, !DIExpression(), !2117)
  %340 = fmul float %335, %269, !dbg !2132
  %341 = fsub float %327, %340, !dbg !2149
    #dbg_value(float %341, !1860, !DIExpression(), !2134)
  %342 = fmul float %341, %341, !dbg !2135
  %343 = fadd float %339, %342, !dbg !2150
    #dbg_value(float %343, !1853, !DIExpression(), !2117)
    #dbg_value(i64 2, !1855, !DIExpression(), !2117)
  %344 = fmul float %335, %276, !dbg !2132
  %345 = fsub float %332, %344, !dbg !2151
    #dbg_value(float %345, !1860, !DIExpression(), !2134)
  %346 = fmul float %345, %345, !dbg !2135
  %347 = fadd float %343, %346, !dbg !2152
    #dbg_value(float %347, !1853, !DIExpression(), !2117)
    #dbg_value(i64 3, !1855, !DIExpression(), !2117)
    #dbg_value(i64 2, !1854, !DIExpression(), !2117)
  %348 = fcmp ogt float %347, 0x3EE4F8B580000000, !dbg !2153
  br i1 %348, label %365, label %349, !dbg !2155

349:                                              ; preds = %289
  %350 = fcmp ogt float %308, %335, !dbg !2156
  %351 = select i1 %350, float %335, float %308, !dbg !2157
  %352 = select i1 %350, float %308, float %335, !dbg !2157
    #dbg_value(float %352, !1845, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2117)
    #dbg_value(float %351, !1845, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2117)
  %353 = fcmp ole float %352, 0.000000e+00, !dbg !2158
  %354 = fcmp oge float %351, 1.000000e+00
  %355 = select i1 %353, i1 true, i1 %354, !dbg !2160
  br i1 %355, label %365, label %356, !dbg !2160

356:                                              ; preds = %349
    #dbg_value(float %351, !1176, !DIExpression(), !2161)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !2161)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !2161)
  %357 = fcmp olt float %351, 0.000000e+00, !dbg !2163
  %358 = select i1 %357, float 0.000000e+00, float %351, !dbg !2164
    #dbg_value(i32 %287, !1844, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2092)
  %359 = sext i32 %287 to i64, !dbg !2165
  %360 = getelementptr inbounds float, ptr %225, i64 %359, !dbg !2165
  store float %358, ptr %360, align 4, !dbg !2166
    #dbg_value(float %352, !1176, !DIExpression(), !2167)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !2167)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !2167)
  %361 = fcmp ogt float %352, 1.000000e+00, !dbg !2169
  %362 = select i1 %361, float 1.000000e+00, float %352, !dbg !2169
  %363 = add nsw i32 %287, 2, !dbg !2170
    #dbg_value(i32 %363, !1844, !DIExpression(), !2092)
  %364 = getelementptr i8, ptr %360, i64 4, !dbg !2171
  store float %362, ptr %364, align 4, !dbg !2172
  br label %365, !dbg !2173

365:                                              ; preds = %356, %289, %349, %285
  %366 = phi i32 [ %287, %285 ], [ %363, %356 ], [ %287, %289 ], [ %287, %349 ], !dbg !2174
    #dbg_value(i32 %366, !1844, !DIExpression(), !2092)
  %367 = add nuw nsw i64 %286, 1, !dbg !2175
    #dbg_value(i64 %367, !1823, !DIExpression(), !1924)
  %368 = icmp eq i64 %367, %252, !dbg !2176
  br i1 %368, label %281, label %285, !dbg !2177, !llvm.loop !2178

369:                                              ; preds = %385
    #dbg_value(i32 0, !1823, !DIExpression(), !1924)
  %370 = add nsw i32 %366, -1, !dbg !2180
  %371 = zext nneg i32 %370 to i64, !dbg !2181
  br label %392, !dbg !2180

372:                                              ; preds = %283, %385
  %373 = phi i64 [ 1, %283 ], [ %390, %385 ]
    #dbg_value(i64 %373, !1823, !DIExpression(), !1924)
  %374 = getelementptr inbounds nuw float, ptr %225, i64 %373, !dbg !2182
  %375 = load float, ptr %374, align 4, !dbg !2183
    #dbg_value(float %375, !1867, !DIExpression(), !2184)
    #dbg_value(i64 %373, !1871, !DIExpression(), !2184)
  br label %376, !dbg !2185

376:                                              ; preds = %372, %382
  %377 = phi i64 [ %373, %372 ], [ %383, %382 ]
    #dbg_value(i64 %377, !1871, !DIExpression(), !2184)
  %378 = getelementptr float, ptr %225, i64 %377, !dbg !2186
  %379 = getelementptr i8, ptr %378, i64 -4, !dbg !2186
  %380 = load float, ptr %379, align 4, !dbg !2186
  %381 = fcmp ogt float %380, %375, !dbg !2187
  br i1 %381, label %382, label %385, !dbg !2188

382:                                              ; preds = %376
  store float %380, ptr %378, align 4, !dbg !2189
  %383 = add nsw i64 %377, -1, !dbg !2191
    #dbg_value(i64 %383, !1871, !DIExpression(), !2184)
  %384 = icmp sgt i64 %377, 1, !dbg !2192
  br i1 %384, label %376, label %385, !dbg !2193, !llvm.loop !2194

385:                                              ; preds = %382, %376
  %386 = phi i64 [ 0, %382 ], [ %377, %376 ], !dbg !2197
  %387 = shl i64 %386, 32, !dbg !2198
  %388 = ashr exact i64 %387, 30, !dbg !2198
  %389 = getelementptr inbounds i8, ptr %225, i64 %388, !dbg !2198
  store float %375, ptr %389, align 4, !dbg !2199
  %390 = add nuw nsw i64 %373, 1, !dbg !2200
    #dbg_value(i64 %390, !1823, !DIExpression(), !1924)
  %391 = icmp eq i64 %390, %284, !dbg !2113
  br i1 %391, label %369, label %372, !dbg !2201, !llvm.loop !2202

392:                                              ; preds = %369, %524
  %393 = phi i64 [ 0, %369 ], [ %526, %524 ]
  %394 = phi i64 [ 1, %369 ], [ %525, %524 ]
    #dbg_value(i64 %393, !1823, !DIExpression(), !1924)
  %395 = getelementptr inbounds nuw float, ptr %225, i64 %394, !dbg !2204
  %396 = load float, ptr %395, align 4, !dbg !2204
  %397 = getelementptr inbounds nuw float, ptr %225, i64 %393, !dbg !2205
  %398 = load float, ptr %397, align 4, !dbg !2205
  %399 = fsub float %396, %398, !dbg !2206
  %400 = fcmp ogt float %399, 0x3EB0C6F7A0000000, !dbg !2207
  br i1 %400, label %401, label %524, !dbg !2208

401:                                              ; preds = %392
  %402 = fadd float %396, %398, !dbg !2209
  %403 = fmul float %402, 5.000000e-01, !dbg !2210
    #dbg_value(float %403, !1872, !DIExpression(), !1923)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !2211
    #dbg_value(i32 0, !1881, !DIExpression(), !1923)
    #dbg_value(i64 0, !1879, !DIExpression(), !1923)
  %404 = load float, ptr %259, align 4, !dbg !2212
  %405 = fmul float %403, %263, !dbg !2215
  %406 = fadd float %404, %405, !dbg !2216
    #dbg_value(i64 1, !1879, !DIExpression(), !1923)
  %407 = load float, ptr %267, align 4, !dbg !2212
  %408 = fmul float %403, %269, !dbg !2215
  %409 = fadd float %407, %408, !dbg !2217
    #dbg_value(i64 2, !1879, !DIExpression(), !1923)
  %410 = load float, ptr %274, align 4, !dbg !2212
  %411 = fmul float %403, %276, !dbg !2215
  %412 = fadd float %410, %411, !dbg !2218
    #dbg_value(i64 3, !1879, !DIExpression(), !1923)
    #dbg_value(i32 0, !1880, !DIExpression(), !1923)
  br label %413, !dbg !2219

413:                                              ; preds = %401, %468
  %414 = phi i64 [ 0, %401 ], [ %470, %468 ]
    #dbg_value(i32 0, !1881, !DIExpression(), !1923)
    #dbg_value(i64 %414, !1880, !DIExpression(), !1923)
  %415 = icmp eq i64 %414, %255, !dbg !2220
  br i1 %415, label %468, label %416, !dbg !2221

416:                                              ; preds = %413
  %417 = getelementptr inbounds nuw %struct.TwEdge, ptr %22, i64 %414
    #dbg_value(float 0.000000e+00, !1887, !DIExpression(), !2222)
    #dbg_value(float 0.000000e+00, !1882, !DIExpression(), !2222)
    #dbg_value(i64 0, !1879, !DIExpression(), !1923)
  %418 = getelementptr inbounds nuw i8, ptr %417, i64 12, !dbg !2223
  %419 = load float, ptr %418, align 4, !dbg !2223
  %420 = load float, ptr %417, align 4, !dbg !2224
  %421 = fsub float %419, %420, !dbg !2225
    #dbg_value(float %421, !1889, !DIExpression(), !2226)
  %422 = fmul float %421, %421, !dbg !2227
    #dbg_value(float %422, !1882, !DIExpression(), !2222)
    #dbg_value(float poison, !1887, !DIExpression(), !2222)
    #dbg_value(i64 1, !1879, !DIExpression(), !1923)
  %423 = getelementptr inbounds nuw i8, ptr %417, i64 4, !dbg !2223
  %424 = getelementptr inbounds nuw i8, ptr %417, i64 16, !dbg !2223
  %425 = load float, ptr %424, align 4, !dbg !2223
  %426 = load float, ptr %423, align 4, !dbg !2224
  %427 = fsub float %425, %426, !dbg !2228
    #dbg_value(float %427, !1889, !DIExpression(), !2226)
  %428 = fmul float %427, %427, !dbg !2227
  %429 = fadd float %422, %428, !dbg !2229
    #dbg_value(float %429, !1882, !DIExpression(), !2222)
    #dbg_value(i64 2, !1879, !DIExpression(), !1923)
  %430 = getelementptr inbounds nuw i8, ptr %417, i64 8, !dbg !2223
  %431 = getelementptr inbounds nuw i8, ptr %417, i64 20, !dbg !2223
  %432 = load float, ptr %431, align 4, !dbg !2223
  %433 = load float, ptr %430, align 4, !dbg !2224
  %434 = fsub float %432, %433, !dbg !2230
    #dbg_value(float %434, !1889, !DIExpression(), !2226)
  %435 = fmul float %434, %434, !dbg !2227
  %436 = fadd float %429, %435, !dbg !2231
    #dbg_value(float %436, !1882, !DIExpression(), !2222)
    #dbg_value(i64 3, !1879, !DIExpression(), !1923)
  %437 = fcmp olt float %436, 0x3E45798EE0000000, !dbg !2232
  br i1 %437, label %468, label %438, !dbg !2234

438:                                              ; preds = %416
  %439 = fsub float %406, %420, !dbg !2235
  %440 = fmul float %421, %439, !dbg !2236
  %441 = fadd float %440, 0.000000e+00, !dbg !2237
    #dbg_value(float %441, !1887, !DIExpression(), !2222)
  %442 = fsub float %409, %426, !dbg !2235
  %443 = fmul float %427, %442, !dbg !2236
  %444 = fadd float %441, %443, !dbg !2238
    #dbg_value(float %444, !1887, !DIExpression(), !2222)
  %445 = fsub float %412, %433, !dbg !2235
  %446 = fmul float %434, %445, !dbg !2236
  %447 = fadd float %444, %446, !dbg !2239
    #dbg_value(float %447, !1887, !DIExpression(), !2222)
  %448 = fdiv float %447, %436, !dbg !2240
    #dbg_value(float %448, !1887, !DIExpression(), !2222)
  %449 = fcmp olt float %448, 0xBEE4F8B580000000, !dbg !2241
  %450 = fcmp ogt float %448, 0x3FF0000A60000000
  %451 = or i1 %449, %450, !dbg !2243
  br i1 %451, label %468, label %452, !dbg !2243

452:                                              ; preds = %438
    #dbg_value(float 0.000000e+00, !1888, !DIExpression(), !2222)
    #dbg_value(i64 0, !1879, !DIExpression(), !1923)
  %453 = fmul float %448, %421, !dbg !2244
  %454 = fadd float %420, %453, !dbg !2245
  %455 = fsub float %406, %454, !dbg !2246
    #dbg_value(float %455, !1893, !DIExpression(), !2247)
  %456 = fmul float %455, %455, !dbg !2248
    #dbg_value(float %456, !1888, !DIExpression(), !2222)
    #dbg_value(i64 1, !1879, !DIExpression(), !1923)
  %457 = fmul float %448, %427, !dbg !2244
  %458 = fadd float %426, %457, !dbg !2245
  %459 = fsub float %409, %458, !dbg !2249
    #dbg_value(float %459, !1893, !DIExpression(), !2247)
  %460 = fmul float %459, %459, !dbg !2248
  %461 = fadd float %456, %460, !dbg !2250
    #dbg_value(float %461, !1888, !DIExpression(), !2222)
    #dbg_value(i64 2, !1879, !DIExpression(), !1923)
  %462 = fmul float %448, %434, !dbg !2244
  %463 = fadd float %433, %462, !dbg !2245
  %464 = fsub float %412, %463, !dbg !2251
    #dbg_value(float %464, !1893, !DIExpression(), !2247)
  %465 = fmul float %464, %464, !dbg !2248
  %466 = fadd float %461, %465, !dbg !2252
    #dbg_value(float %466, !1888, !DIExpression(), !2222)
    #dbg_value(i64 3, !1879, !DIExpression(), !1923)
  %467 = fcmp uge float %466, 0x3EE4F8B580000000, !dbg !2253
    #dbg_value(i1 %467, !1881, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1923)
  br label %468, !dbg !2255

468:                                              ; preds = %452, %416, %438, %413
  %469 = phi i1 [ true, %413 ], [ %467, %452 ], [ true, %416 ], [ true, %438 ], !dbg !2256
    #dbg_value(i1 %469, !1881, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1923)
  %470 = add nuw nsw i64 %414, 1, !dbg !2257
    #dbg_value(i64 %470, !1880, !DIExpression(), !1923)
  %471 = icmp samesign ult i64 %470, %251, !dbg !2258
  %472 = select i1 %471, i1 %469, i1 false, !dbg !2259
  br i1 %472, label %413, label %473, !dbg !2260, !llvm.loop !2261

473:                                              ; preds = %468
  br i1 %469, label %474, label %523, !dbg !2263

474:                                              ; preds = %473
    #dbg_value(i64 0, !1879, !DIExpression(), !1923)
  %475 = load float, ptr %259, align 4, !dbg !2264
  %476 = load float, ptr %397, align 4, !dbg !2268
  %477 = fmul float %476, %263, !dbg !2269
  %478 = fadd float %475, %477, !dbg !2270
  store float %478, ptr %6, align 4, !dbg !2271
  %479 = load float, ptr %259, align 4, !dbg !2272
  %480 = load float, ptr %395, align 4, !dbg !2273
  %481 = fmul float %263, %480, !dbg !2274
  %482 = fadd float %479, %481, !dbg !2275
    #dbg_value(float %482, !1878, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1923)
    #dbg_value(i64 1, !1879, !DIExpression(), !1923)
  %483 = load float, ptr %267, align 4, !dbg !2264
  %484 = load float, ptr %397, align 4, !dbg !2268
  %485 = fmul float %484, %269, !dbg !2269
  %486 = fadd float %483, %485, !dbg !2276
  store float %486, ptr %235, align 4, !dbg !2277
  %487 = load float, ptr %267, align 4, !dbg !2272
  %488 = load float, ptr %395, align 4, !dbg !2273
  %489 = fmul float %269, %488, !dbg !2274
  %490 = fadd float %487, %489, !dbg !2278
    #dbg_value(float %490, !1878, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1923)
    #dbg_value(i64 2, !1879, !DIExpression(), !1923)
  %491 = load float, ptr %274, align 4, !dbg !2264
  %492 = load float, ptr %397, align 4, !dbg !2268
  %493 = fmul float %492, %276, !dbg !2269
  %494 = fadd float %491, %493, !dbg !2279
  store float %494, ptr %237, align 4, !dbg !2280
  %495 = load float, ptr %274, align 4, !dbg !2272
  %496 = load float, ptr %395, align 4, !dbg !2273
  %497 = fmul float %276, %496, !dbg !2274
  %498 = fadd float %495, %497, !dbg !2281
    #dbg_value(float %498, !1878, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1923)
    #dbg_value(i64 3, !1879, !DIExpression(), !1923)
    #dbg_assign(i1 poison, !1907, !DIExpression(), !1921, ptr %5, !DIExpression(), !1917)
    #dbg_value(ptr %2, !1903, !DIExpression(), !1917)
    #dbg_value(ptr %1, !1904, !DIExpression(), !1917)
    #dbg_value(ptr %6, !1905, !DIExpression(), !1917)
    #dbg_value(ptr undef, !1906, !DIExpression(), !1917)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2282
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2283
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %232, i8 0, i64 128, i1 false), !dbg !2284, !DIAssignID !2285
    #dbg_assign(i8 0, !1907, !DIExpression(), !2285, ptr %5, !DIExpression(), !1917)
    #dbg_assign(i8 0, !1907, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !2286, ptr poison, !DIExpression(), !1917)
  store ptr %2, ptr %4, align 8, !dbg !2287, !DIAssignID !2288
    #dbg_assign(ptr %2, !1898, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2288, ptr %4, !DIExpression(), !1917)
  %499 = call ptr @memcpy(ptr noundef nonnull %233, ptr noundef nonnull %6, i64 noundef 12) #14, !dbg !2289
    #dbg_value(i64 0, !1909, !DIExpression(), !1917)
  %500 = load float, ptr %6, align 4, !dbg !2290
  %501 = fsub float %482, %500, !dbg !2293
  store float %501, ptr %234, align 4, !dbg !2294
    #dbg_value(i64 1, !1909, !DIExpression(), !1917)
  %502 = load float, ptr %235, align 4, !dbg !2290
  %503 = fsub float %490, %502, !dbg !2295
  store float %503, ptr %236, align 8, !dbg !2296
    #dbg_value(i64 2, !1909, !DIExpression(), !1917)
  %504 = load float, ptr %237, align 4, !dbg !2290
  %505 = fsub float %498, %504, !dbg !2297
  store float %505, ptr %238, align 4, !dbg !2298
    #dbg_value(i64 3, !1909, !DIExpression(), !1917)
  %506 = fmul float %501, %501, !dbg !2299
  %507 = fmul float %505, %505, !dbg !2300
  %508 = fadd float %506, %507, !dbg !2301
  store float %508, ptr %239, align 8, !dbg !2302, !DIAssignID !2303
    #dbg_assign(float %508, !1898, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2303, ptr %239, !DIExpression(), !1917)
  %509 = fcmp olt float %508, 0x3EB0C6F7A0000000, !dbg !2304
  br i1 %509, label %522, label %510, !dbg !2306

510:                                              ; preds = %474
  %511 = call float @sqrtf(float noundef %508) #14, !dbg !2307
    #dbg_value(float %511, !1908, !DIExpression(), !1917)
    #dbg_value(i64 0, !1909, !DIExpression(), !1917)
  %512 = load float, ptr %6, align 4, !dbg !2308
  store float %512, ptr %5, align 16, !dbg !2312
  store float %482, ptr %240, align 16, !dbg !2313
    #dbg_value(i64 1, !1909, !DIExpression(), !1917)
  %513 = load float, ptr %235, align 4, !dbg !2314
  store float %513, ptr %242, align 4, !dbg !2315
  store float %490, ptr %243, align 4, !dbg !2316
  store float %513, ptr %244, align 4, !dbg !2317
    #dbg_value(i64 2, !1909, !DIExpression(), !1917)
  %514 = load float, ptr %237, align 4, !dbg !2318
  store float %514, ptr %245, align 8, !dbg !2319
  store float %498, ptr %246, align 8, !dbg !2320
    #dbg_value(i64 3, !1909, !DIExpression(), !1917)
  %515 = load float, ptr %238, align 4, !dbg !2321
  %516 = fdiv float %515, %511, !dbg !2322
  %517 = fsub float %512, %516, !dbg !2323
  store float %517, ptr %241, align 16, !dbg !2324, !DIAssignID !2325
    #dbg_assign(float %517, !1907, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !2325, ptr %241, !DIExpression(), !1917)
  %518 = load float, ptr %234, align 4, !dbg !2326
  %519 = fdiv float %518, %511, !dbg !2327
  %520 = fadd float %514, %519, !dbg !2328
  store float %520, ptr %247, align 8, !dbg !2329, !DIAssignID !2330
    #dbg_assign(float %520, !1907, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !2330, ptr %247, !DIExpression(), !1917)
  store float 1.000000e+00, ptr %248, align 4, !dbg !2331, !DIAssignID !2332
    #dbg_assign(float 1.000000e+00, !1907, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !2332, ptr %248, !DIExpression(), !1917)
  store float 1.000000e+00, ptr %249, align 4, !dbg !2333, !DIAssignID !2334
    #dbg_assign(float 1.000000e+00, !1907, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2334, ptr %249, !DIExpression(), !1917)
  store float 1.000000e+00, ptr %250, align 4, !dbg !2335, !DIAssignID !2336
    #dbg_assign(float 1.000000e+00, !1907, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2336, ptr %250, !DIExpression(), !1917)
    #dbg_value(ptr %1, !2337, !DIExpression(), !2349)
    #dbg_value(ptr %5, !2346, !DIExpression(), !2349)
    #dbg_value(ptr @tw_lower_edge, !2347, !DIExpression(), !2349)
    #dbg_value(ptr %4, !2348, !DIExpression(), !2349)
  %521 = call fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef nonnull %1, ptr noundef nonnull readonly %5, ptr noundef null, ptr noundef nonnull @tw_lower_edge, ptr noundef nonnull %4) #15, !dbg !2351
  br label %522, !dbg !2352

522:                                              ; preds = %474, %510
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2352
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2352
  br label %523, !dbg !2353

523:                                              ; preds = %522, %473
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !2354
  br label %524, !dbg !2355

524:                                              ; preds = %392, %523
    #dbg_value(i64 %394, !1823, !DIExpression(), !1924)
  %525 = add nuw nsw i64 %394, 1, !dbg !2356
  %526 = add nuw nsw i64 %393, 1, !dbg !2357
  %527 = icmp eq i64 %526, %371, !dbg !2181
  br i1 %527, label %528, label %392, !dbg !2357, !llvm.loop !2358

528:                                              ; preds = %524, %281, %258
  %529 = add nuw nsw i64 %255, 1, !dbg !2360
    #dbg_value(i64 %529, !1822, !DIExpression(), !1924)
  %530 = icmp eq i64 %529, %252, !dbg !2085
  br i1 %530, label %531, label %254, !dbg !2361, !llvm.loop !2362

531:                                              ; preds = %254, %528, %227
  call void @free(ptr noundef nonnull %225) #14, !dbg !2365
  call void @free(ptr noundef nonnull %22) #14, !dbg !2366
  %532 = load i32, ptr %228, align 8, !dbg !2367
  %533 = icmp eq i32 %532, 0, !dbg !2369
  br i1 %533, label %537, label %534, !dbg !2370

534:                                              ; preds = %531
    #dbg_value(ptr %2, !473, !DIExpression(), !2371)
  %535 = load ptr, ptr %2, align 8, !dbg !2374
  call void @free(ptr noundef %535) #14, !dbg !2375
  %536 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i64 noundef 24) #14, !dbg !2376
  br label %537, !dbg !2377

537:                                              ; preds = %531, %16, %12, %3, %534, %253
  %538 = phi i32 [ 0, %3 ], [ 0, %534 ], [ 0, %16 ], [ 0, %253 ], [ 1, %12 ], [ 1, %531 ], !dbg !1924
  ret i32 %538, !dbg !2378
}

declare !dbg !2379 dso_local void @Port_TerrainProfAdd(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TerrainRemesh(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #0 !dbg !2382 {
    #dbg_value(ptr %0, !2386, !DIExpression(), !2390)
    #dbg_value(ptr %1, !2387, !DIExpression(), !2390)
    #dbg_value(ptr %2, !2388, !DIExpression(), !2390)
    #dbg_value(ptr %3, !2389, !DIExpression(), !2390)
    #dbg_value(ptr %0, !2337, !DIExpression(), !2391)
    #dbg_value(ptr %1, !2346, !DIExpression(), !2391)
    #dbg_value(ptr %2, !2347, !DIExpression(), !2391)
    #dbg_value(ptr %3, !2348, !DIExpression(), !2391)
  %5 = tail call fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef %0, ptr noundef readonly %1, ptr noundef null, ptr noundef %2, ptr noundef %3) #15, !dbg !2393
  ret i32 %5, !dbg !2394
}

; Function Attrs: nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TerrainHasScar(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2395 {
  %2 = alloca %struct.TdState, align 4, !DIAssignID !2405
    #dbg_assign(i1 poison, !2399, !DIExpression(), !2405, ptr %2, !DIExpression(), !2406)
    #dbg_value(ptr %0, !2397, !DIExpression(), !2406)
    #dbg_value(ptr %0, !2398, !DIExpression(), !2406)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2407
    #dbg_value(ptr %2, !602, !DIExpression(), !2408)
  %3 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !2411
  %4 = icmp eq i8 %3, 0, !dbg !2413
  br i1 %4, label %11, label %5, !dbg !2414

5:                                                ; preds = %1
  %6 = tail call i32 @Port_TerrainProfNow() #14, !dbg !2415
    #dbg_value(i32 %6, !439, !DIExpression(), !2416)
  br label %7, !dbg !2417

7:                                                ; preds = %7, %5
  %8 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !2418
  %9 = icmp eq i8 %8, 0, !dbg !2419
  br i1 %9, label %10, label %7, !dbg !2420

10:                                               ; preds = %7
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %6) #14, !dbg !2421
  br label %11, !dbg !2422

11:                                               ; preds = %1, %10
  %12 = call ptr @memcpy(ptr noundef nonnull %2, ptr noundef nonnull @sTerrain, i64 noundef 3088) #14, !dbg !2423
  %13 = load i32, ptr @sTerrain, align 4, !dbg !2424
  %14 = icmp eq i32 %13, 0, !dbg !2425
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 4), align 4, !dbg !2426
    #dbg_value(i32 poison, !603, !DIExpression(), !2408)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !2427
  %16 = icmp eq i32 %15, 0, !dbg !2429
  %17 = select i1 %14, i1 true, i1 %16, !dbg !2429
  br i1 %17, label %88, label %18, !dbg !2430

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2431
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 4
    #dbg_value(i32 0, !2400, !DIExpression(), !2406)
  %21 = load i32, ptr %20, align 4, !dbg !2433
  %22 = icmp sgt i32 %21, 0, !dbg !2434
  br i1 %22, label %23, label %88, !dbg !2435

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %26, !dbg !2435

26:                                               ; preds = %23, %83
  %27 = phi i32 [ %21, %23 ], [ %84, %83 ]
  %28 = phi i64 [ 0, %23 ], [ %85, %83 ]
    #dbg_value(i64 %28, !2400, !DIExpression(), !2406)
  %29 = getelementptr inbounds nuw %struct.TdScar, ptr %24, i64 %28, !dbg !2436
    #dbg_value(ptr %29, !2401, !DIExpression(), !2437)
  %30 = load float, ptr %0, align 4, !dbg !2438
  %31 = load float, ptr %25, align 4, !dbg !2439
    #dbg_value(ptr %29, !1150, !DIExpression(), !2440)
    #dbg_value(float %30, !1155, !DIExpression(), !2440)
    #dbg_value(float %31, !1156, !DIExpression(), !2440)
  %32 = getelementptr inbounds nuw i8, ptr %29, i64 12, !dbg !2442
  %33 = load float, ptr %32, align 4, !dbg !2442
  %34 = load float, ptr %29, align 4, !dbg !2443
  %35 = fsub float %33, %34, !dbg !2444
    #dbg_value(float %35, !1157, !DIExpression(), !2440)
  %36 = getelementptr inbounds nuw i8, ptr %29, i64 16, !dbg !2445
  %37 = load float, ptr %36, align 4, !dbg !2445
  %38 = getelementptr inbounds nuw i8, ptr %29, i64 8, !dbg !2446
  %39 = load float, ptr %38, align 4, !dbg !2446
  %40 = fsub float %37, %39, !dbg !2447
    #dbg_value(float %40, !1158, !DIExpression(), !2440)
  %41 = fmul float %35, %35, !dbg !2448
  %42 = fmul float %40, %40, !dbg !2449
  %43 = fadd float %41, %42, !dbg !2450
    #dbg_value(float %43, !1159, !DIExpression(), !2440)
  %44 = fcmp ogt float %43, 0x3F50624DC0000000, !dbg !2451
  br i1 %44, label %45, label %56, !dbg !2452

45:                                               ; preds = %26
  %46 = fsub float %30, %34, !dbg !2453
  %47 = fmul float %46, %35, !dbg !2454
  %48 = fsub float %31, %39, !dbg !2455
  %49 = fmul float %48, %40, !dbg !2456
  %50 = fadd float %47, %49, !dbg !2457
  %51 = fdiv float %50, %43, !dbg !2458
    #dbg_value(float %51, !1176, !DIExpression(), !2459)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !2459)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !2459)
  %52 = fcmp olt float %51, 0.000000e+00, !dbg !2461
  %53 = fcmp ogt float %51, 1.000000e+00, !dbg !2462
  %54 = select i1 %53, float 1.000000e+00, float %51, !dbg !2462
  %55 = select i1 %52, float 0.000000e+00, float %54, !dbg !2462
  br label %56, !dbg !2463

56:                                               ; preds = %26, %45
  %57 = phi float [ %55, %45 ], [ 0.000000e+00, %26 ], !dbg !2464
    #dbg_value(float %57, !1160, !DIExpression(), !2440)
  %58 = fmul float %35, %57, !dbg !2465
  %59 = fadd float %34, %58, !dbg !2466
  %60 = fsub float %30, %59, !dbg !2467
    #dbg_value(float %60, !1155, !DIExpression(), !2440)
  %61 = fmul float %40, %57, !dbg !2468
  %62 = fadd float %39, %61, !dbg !2469
  %63 = fsub float %31, %62, !dbg !2470
    #dbg_value(float %63, !1156, !DIExpression(), !2440)
  %64 = fmul float %60, %60, !dbg !2471
  %65 = fmul float %63, %63, !dbg !2472
  %66 = fadd float %64, %65, !dbg !2473
  %67 = getelementptr inbounds nuw i8, ptr %29, i64 20, !dbg !2474
  %68 = load float, ptr %67, align 4, !dbg !2474
  %69 = fmul float %68, %68, !dbg !2475
  %70 = fcmp olt float %66, %69, !dbg !2476
  br i1 %70, label %71, label %83, !dbg !2477

71:                                               ; preds = %56
  %72 = load float, ptr %19, align 4, !dbg !2431
  %73 = getelementptr inbounds nuw i8, ptr %29, i64 4, !dbg !2478
  %74 = load float, ptr %73, align 4, !dbg !2478
  %75 = fsub float %72, %74, !dbg !2479
  %76 = call float @fabsf(float noundef %75) #14, !dbg !2480
  %77 = getelementptr inbounds nuw i8, ptr %29, i64 24, !dbg !2481
  %78 = load float, ptr %77, align 4, !dbg !2481
  %79 = fadd float %78, 5.000000e+00, !dbg !2482
  %80 = fcmp olt float %76, %79, !dbg !2483
  br i1 %80, label %88, label %81, !dbg !2484

81:                                               ; preds = %71
  %82 = load i32, ptr %20, align 4, !dbg !2433
  br label %83, !dbg !2484

83:                                               ; preds = %81, %56
  %84 = phi i32 [ %82, %81 ], [ %27, %56 ], !dbg !2433
  %85 = add nuw nsw i64 %28, 1, !dbg !2485
    #dbg_value(i64 %85, !2400, !DIExpression(), !2406)
  %86 = sext i32 %84 to i64, !dbg !2486
  %87 = icmp slt i64 %85, %86, !dbg !2486
  br i1 %87, label %26, label %88, !dbg !2487, !llvm.loop !2488

88:                                               ; preds = %71, %83, %18, %11
  %89 = phi i32 [ 0, %11 ], [ 0, %18 ], [ 1, %71 ], [ 0, %83 ], !dbg !2491
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2492
  ret i32 %89, !dbg !2493
}

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainActive() local_unnamed_addr #0 !dbg !2494 {
  %1 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !2499
  %2 = icmp eq i8 %1, 0, !dbg !2501
  br i1 %2, label %9, label %3, !dbg !2502

3:                                                ; preds = %0
  %4 = tail call i32 @Port_TerrainProfNow() #14, !dbg !2503
    #dbg_value(i32 %4, !439, !DIExpression(), !2504)
  br label %5, !dbg !2505

5:                                                ; preds = %5, %3
  %6 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !2506
  %7 = icmp eq i8 %6, 0, !dbg !2507
  br i1 %7, label %8, label %5, !dbg !2508

8:                                                ; preds = %5
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %4) #14, !dbg !2509
  br label %9, !dbg !2510

9:                                                ; preds = %0, %8
  %10 = load i32, ptr @sTerrain, align 4, !dbg !2511
  %11 = icmp eq i32 %10, 0, !dbg !2512
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 4), align 4, !dbg !2513
  %13 = select i1 %11, i32 0, i32 %12, !dbg !2513
    #dbg_value(i32 %13, !2498, !DIExpression(), !2514)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !2515
  ret i32 %13, !dbg !2517
}

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainEnabled() local_unnamed_addr #0 !dbg !2518 {
  %1 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !2521
  %2 = icmp eq i8 %1, 0, !dbg !2523
  br i1 %2, label %9, label %3, !dbg !2524

3:                                                ; preds = %0
  %4 = tail call i32 @Port_TerrainProfNow() #14, !dbg !2525
    #dbg_value(i32 %4, !439, !DIExpression(), !2526)
  br label %5, !dbg !2527

5:                                                ; preds = %5, %3
  %6 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !2528
  %7 = icmp eq i8 %6, 0, !dbg !2529
  br i1 %7, label %8, label %5, !dbg !2530

8:                                                ; preds = %5
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %4) #14, !dbg !2531
  br label %9, !dbg !2532

9:                                                ; preds = %0, %8
  %10 = load i32, ptr @sTerrain, align 4, !dbg !2533
    #dbg_value(i32 %10, !2520, !DIExpression(), !2534)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !2535
  ret i32 %10, !dbg !2537
}

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainRemeshBox(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) local_unnamed_addr #0 !dbg !2538 {
  %6 = alloca [4 x float], align 16, !DIAssignID !2547
    #dbg_assign(i1 poison, !2548, !DIExpression(), !2547, ptr %6, !DIExpression(), !2584)
  %7 = alloca %struct.TccBuild, align 8, !DIAssignID !2586
    #dbg_value(ptr %0, !2542, !DIExpression(), !2587)
    #dbg_value(ptr %1, !2543, !DIExpression(), !2587)
    #dbg_value(ptr %2, !2544, !DIExpression(), !2587)
    #dbg_value(ptr %3, !2545, !DIExpression(), !2587)
    #dbg_value(ptr %4, !2546, !DIExpression(), !2587)
    #dbg_assign(i1 poison, !2564, !DIExpression(), !2586, ptr %7, !DIExpression(), !2584)
    #dbg_value(ptr @sCollisionCache, !2553, !DIExpression(), !2584)
    #dbg_value(ptr %0, !2554, !DIExpression(), !2584)
    #dbg_value(ptr %1, !2555, !DIExpression(), !2584)
    #dbg_value(ptr %2, !2556, !DIExpression(), !2584)
    #dbg_value(ptr %3, !2557, !DIExpression(), !2584)
    #dbg_value(ptr %4, !2558, !DIExpression(), !2584)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !2588
    #dbg_value(i32 -1, !2560, !DIExpression(), !2584)
    #dbg_value(i32 -1, !2561, !DIExpression(), !2584)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !2589
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false), !dbg !2590, !DIAssignID !2591
    #dbg_assign(i8 0, !2564, !DIExpression(), !2591, ptr %7, !DIExpression(), !2584)
  %8 = icmp eq ptr %0, null, !dbg !2592
  br i1 %8, label %436, label %9, !dbg !2594

9:                                                ; preds = %5
  %10 = load i32, ptr %0, align 4, !dbg !2595
  %11 = icmp eq i32 %10, 0, !dbg !2596
  br i1 %11, label %436, label %12, !dbg !2597

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2598
  %14 = load i32, ptr %13, align 4, !dbg !2598
  %15 = icmp eq i32 %14, 0, !dbg !2599
  br i1 %15, label %436, label %16, !dbg !2600

16:                                               ; preds = %12
  %17 = icmp eq ptr %2, null, !dbg !2601
  br i1 %17, label %18, label %20, !dbg !2603

18:                                               ; preds = %16
    #dbg_value(ptr %0, !2337, !DIExpression(), !2604)
    #dbg_value(ptr %1, !2346, !DIExpression(), !2604)
    #dbg_value(ptr %3, !2347, !DIExpression(), !2604)
    #dbg_value(ptr %4, !2348, !DIExpression(), !2604)
  %19 = tail call fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef nonnull %0, ptr noundef readonly %1, ptr noundef null, ptr noundef %3, ptr noundef %4) #15, !dbg !2606
  br label %436, !dbg !2607

20:                                               ; preds = %16
  %21 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396320), align 8, !dbg !2608
  %22 = icmp eq i32 %21, 0, !dbg !2610
  br i1 %22, label %26, label %23, !dbg !2611

23:                                               ; preds = %20
  %24 = tail call i32 @memcmp(ptr noundef nonnull @sCollisionCache, ptr noundef nonnull %0, i64 noundef 3088) #14, !dbg !2612
  %25 = icmp eq i32 %24, 0, !dbg !2613
  br i1 %25, label %36, label %26, !dbg !2614

26:                                               ; preds = %23, %20
  br label %27, !dbg !2615

27:                                               ; preds = %26, %27
  %28 = phi i64 [ %32, %27 ], [ 0, %26 ]
    #dbg_value(i64 %28, !460, !DIExpression(), !2618)
  %29 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %28, !dbg !2619
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 160, !dbg !2620
  %31 = load ptr, ptr %30, align 8, !dbg !2620
  tail call void @free(ptr noundef %31) #14, !dbg !2621
  %32 = add nuw nsw i64 %28, 1, !dbg !2622
    #dbg_value(i64 %32, !460, !DIExpression(), !2618)
  %33 = icmp eq i64 %32, 2048, !dbg !2623
  br i1 %33, label %34, label %27, !dbg !2624, !llvm.loop !2625

34:                                               ; preds = %27
  %35 = tail call ptr @memset(ptr noundef nonnull @sCollisionCache, i32 noundef 0, i64 noundef 396328) #14, !dbg !2627
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(3088) @sCollisionCache, ptr noundef nonnull align 4 dereferenceable(3088) %0, i64 3088, i1 false), !dbg !2628
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396320), align 8, !dbg !2629
  br label %36, !dbg !2630

36:                                               ; preds = %34, %23
  %37 = load float, ptr %2, align 4, !dbg !2631
  %38 = fmul float %37, 7.812500e-03, !dbg !2632
  %39 = tail call float @floorf(float noundef %38) #14, !dbg !2633
  %40 = fmul float %39, 1.280000e+02, !dbg !2634
  store float %40, ptr %6, align 16, !dbg !2635, !DIAssignID !2636
    #dbg_assign(float %40, !2548, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2636, ptr %6, !DIExpression(), !2584)
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2637
  %42 = load float, ptr %41, align 4, !dbg !2637
  %43 = fmul float %42, 7.812500e-03, !dbg !2638
  %44 = tail call float @floorf(float noundef %43) #14, !dbg !2639
  %45 = fmul float %44, 1.280000e+02, !dbg !2640
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2641
  store float %45, ptr %46, align 4, !dbg !2642, !DIAssignID !2643
    #dbg_assign(float %45, !2548, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2643, ptr %46, !DIExpression(), !2584)
  %47 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2644
  %48 = load float, ptr %47, align 4, !dbg !2644
  %49 = fmul float %48, 7.812500e-03, !dbg !2645
  %50 = tail call float @floorf(float noundef %49) #14, !dbg !2646
  %51 = fadd float %50, 1.000000e+00, !dbg !2647
  %52 = fmul float %51, 1.280000e+02, !dbg !2648
  %53 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2649
  store float %52, ptr %53, align 8, !dbg !2650, !DIAssignID !2651
    #dbg_assign(float %52, !2548, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2651, ptr %53, !DIExpression(), !2584)
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2652
  %55 = load float, ptr %54, align 4, !dbg !2652
  %56 = fmul float %55, 7.812500e-03, !dbg !2653
  %57 = tail call float @floorf(float noundef %56) #14, !dbg !2654
  %58 = fadd float %57, 1.000000e+00, !dbg !2655
  %59 = fmul float %58, 1.280000e+02, !dbg !2656
  %60 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !2657
  store float %59, ptr %60, align 4, !dbg !2658, !DIAssignID !2659
    #dbg_assign(float %59, !2548, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2659, ptr %60, !DIExpression(), !2584)
    #dbg_value(ptr %1, !2660, !DIExpression(), !2671)
    #dbg_value(ptr %6, !2665, !DIExpression(), !2671)
    #dbg_value(ptr %1, !2666, !DIExpression(), !2671)
    #dbg_value(i32 -2128831035, !2669, !DIExpression(), !2671)
    #dbg_value(i32 0, !2670, !DIExpression(), !2671)
  br label %61, !dbg !2673

61:                                               ; preds = %61, %36
  %62 = phi i64 [ 0, %36 ], [ %99, %61 ]
  %63 = phi i32 [ -2128831035, %36 ], [ %98, %61 ]
    #dbg_value(i64 %62, !2670, !DIExpression(), !2671)
    #dbg_value(i32 %63, !2669, !DIExpression(), !2671)
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 %62, !dbg !2675
  %65 = load i8, ptr %64, align 1, !dbg !2675
  %66 = zext i8 %65 to i32, !dbg !2675
  %67 = xor i32 %63, %66, !dbg !2677
  %68 = mul i32 %67, 16777619, !dbg !2678
    #dbg_value(i32 %68, !2669, !DIExpression(), !2671)
    #dbg_value(i64 %62, !2670, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !2671)
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 %62, !dbg !2675
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 1, !dbg !2675
  %71 = load i8, ptr %70, align 1, !dbg !2675
  %72 = zext i8 %71 to i32, !dbg !2675
  %73 = xor i32 %68, %72, !dbg !2677
  %74 = mul i32 %73, 16777619, !dbg !2679
    #dbg_value(i32 %74, !2669, !DIExpression(), !2671)
    #dbg_value(i64 %62, !2670, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !2671)
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 %62, !dbg !2675
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 2, !dbg !2675
  %77 = load i8, ptr %76, align 1, !dbg !2675
  %78 = zext i8 %77 to i32, !dbg !2675
  %79 = xor i32 %74, %78, !dbg !2677
  %80 = mul i32 %79, 16777619, !dbg !2680
    #dbg_value(i32 %80, !2669, !DIExpression(), !2671)
    #dbg_value(i64 %62, !2670, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !2671)
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 %62, !dbg !2675
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 3, !dbg !2675
  %83 = load i8, ptr %82, align 1, !dbg !2675
  %84 = zext i8 %83 to i32, !dbg !2675
  %85 = xor i32 %80, %84, !dbg !2677
  %86 = mul i32 %85, 16777619, !dbg !2681
    #dbg_value(i32 %86, !2669, !DIExpression(), !2671)
    #dbg_value(i64 %62, !2670, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2671)
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 %62, !dbg !2675
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 4, !dbg !2675
  %89 = load i8, ptr %88, align 1, !dbg !2675
  %90 = zext i8 %89 to i32, !dbg !2675
  %91 = xor i32 %86, %90, !dbg !2677
  %92 = mul i32 %91, 16777619, !dbg !2682
    #dbg_value(i32 %92, !2669, !DIExpression(), !2671)
    #dbg_value(i64 %62, !2670, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !2671)
  %93 = getelementptr inbounds nuw i8, ptr %1, i64 %62, !dbg !2675
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 5, !dbg !2675
  %95 = load i8, ptr %94, align 1, !dbg !2675
  %96 = zext i8 %95 to i32, !dbg !2675
  %97 = xor i32 %92, %96, !dbg !2677
  %98 = mul i32 %97, 16777619, !dbg !2683
    #dbg_value(i32 %98, !2669, !DIExpression(), !2671)
  %99 = add nuw nsw i64 %62, 6, !dbg !2684
    #dbg_value(i64 %99, !2670, !DIExpression(), !2671)
  %100 = icmp eq i64 %99, 144, !dbg !2685
  br i1 %100, label %101, label %61, !dbg !2686, !llvm.loop !2687

101:                                              ; preds = %61
  %102 = bitcast float %40 to i32, !dbg !2673
  %103 = lshr i32 %102, 8, !dbg !2673
  %104 = lshr i32 %102, 16, !dbg !2673
  %105 = lshr i32 %102, 24, !dbg !2673
  %106 = bitcast float %45 to i32, !dbg !2673
  %107 = lshr i32 %106, 8, !dbg !2673
  %108 = lshr i32 %106, 16, !dbg !2673
  %109 = lshr i32 %106, 24, !dbg !2673
  %110 = bitcast float %52 to i32, !dbg !2673
  %111 = lshr i32 %110, 8, !dbg !2673
  %112 = lshr i32 %110, 16, !dbg !2673
  %113 = lshr i32 %110, 24, !dbg !2673
  %114 = bitcast float %59 to i32, !dbg !2673
  %115 = lshr i32 %114, 8, !dbg !2673
  %116 = lshr i32 %114, 16, !dbg !2673
  %117 = lshr i32 %114, 24, !dbg !2673
    #dbg_value(i64 0, !2670, !DIExpression(), !2671)
    #dbg_value(i32 %98, !2669, !DIExpression(), !2671)
  %118 = and i32 %102, 255, !dbg !2690
  %119 = xor i32 %98, %118, !dbg !2693
  %120 = mul i32 %119, 16777619, !dbg !2694
    #dbg_value(i32 %120, !2669, !DIExpression(), !2671)
    #dbg_value(i64 1, !2670, !DIExpression(), !2671)
  %121 = and i32 %103, 255, !dbg !2690
  %122 = xor i32 %120, %121, !dbg !2693
  %123 = mul i32 %122, 16777619, !dbg !2695
    #dbg_value(i32 %123, !2669, !DIExpression(), !2671)
    #dbg_value(i64 2, !2670, !DIExpression(), !2671)
  %124 = and i32 %104, 255, !dbg !2690
  %125 = xor i32 %123, %124, !dbg !2693
  %126 = mul i32 %125, 16777619, !dbg !2696
    #dbg_value(i32 %126, !2669, !DIExpression(), !2671)
    #dbg_value(i64 3, !2670, !DIExpression(), !2671)
  %127 = xor i32 %126, %105, !dbg !2693
  %128 = mul i32 %127, 16777619, !dbg !2697
    #dbg_value(i32 %128, !2669, !DIExpression(), !2671)
    #dbg_value(i64 4, !2670, !DIExpression(), !2671)
  %129 = and i32 %106, 255, !dbg !2690
  %130 = xor i32 %128, %129, !dbg !2693
  %131 = mul i32 %130, 16777619, !dbg !2698
    #dbg_value(i32 %131, !2669, !DIExpression(), !2671)
    #dbg_value(i64 5, !2670, !DIExpression(), !2671)
  %132 = and i32 %107, 255, !dbg !2690
  %133 = xor i32 %131, %132, !dbg !2693
  %134 = mul i32 %133, 16777619, !dbg !2699
    #dbg_value(i32 %134, !2669, !DIExpression(), !2671)
    #dbg_value(i64 6, !2670, !DIExpression(), !2671)
  %135 = and i32 %108, 255, !dbg !2690
  %136 = xor i32 %134, %135, !dbg !2693
  %137 = mul i32 %136, 16777619, !dbg !2700
    #dbg_value(i32 %137, !2669, !DIExpression(), !2671)
    #dbg_value(i64 7, !2670, !DIExpression(), !2671)
  %138 = xor i32 %137, %109, !dbg !2693
  %139 = mul i32 %138, 16777619, !dbg !2701
    #dbg_value(i32 %139, !2669, !DIExpression(), !2671)
    #dbg_value(i64 8, !2670, !DIExpression(), !2671)
  %140 = and i32 %110, 255, !dbg !2690
  %141 = xor i32 %139, %140, !dbg !2693
  %142 = mul i32 %141, 16777619, !dbg !2702
    #dbg_value(i32 %142, !2669, !DIExpression(), !2671)
    #dbg_value(i64 9, !2670, !DIExpression(), !2671)
  %143 = and i32 %111, 255, !dbg !2690
  %144 = xor i32 %142, %143, !dbg !2693
  %145 = mul i32 %144, 16777619, !dbg !2703
    #dbg_value(i32 %145, !2669, !DIExpression(), !2671)
    #dbg_value(i64 10, !2670, !DIExpression(), !2671)
  %146 = and i32 %112, 255, !dbg !2690
  %147 = xor i32 %145, %146, !dbg !2693
  %148 = mul i32 %147, 16777619, !dbg !2704
    #dbg_value(i32 %148, !2669, !DIExpression(), !2671)
    #dbg_value(i64 11, !2670, !DIExpression(), !2671)
  %149 = xor i32 %148, %113, !dbg !2693
  %150 = mul i32 %149, 16777619, !dbg !2705
    #dbg_value(i32 %150, !2669, !DIExpression(), !2671)
    #dbg_value(i64 12, !2670, !DIExpression(), !2671)
  %151 = and i32 %114, 255, !dbg !2690
  %152 = xor i32 %150, %151, !dbg !2693
  %153 = mul i32 %152, 16777619, !dbg !2706
    #dbg_value(i32 %153, !2669, !DIExpression(), !2671)
    #dbg_value(i64 13, !2670, !DIExpression(), !2671)
  %154 = and i32 %115, 255, !dbg !2690
  %155 = xor i32 %153, %154, !dbg !2693
  %156 = mul i32 %155, 16777619, !dbg !2707
    #dbg_value(i32 %156, !2669, !DIExpression(), !2671)
    #dbg_value(i64 14, !2670, !DIExpression(), !2671)
  %157 = and i32 %116, 255, !dbg !2690
  %158 = xor i32 %156, %157, !dbg !2693
  %159 = mul i32 %158, 16777619, !dbg !2708
    #dbg_value(i32 %159, !2669, !DIExpression(), !2671)
    #dbg_value(i64 15, !2670, !DIExpression(), !2671)
  %160 = xor i32 %159, %117, !dbg !2693
  %161 = mul i32 %160, 16777619, !dbg !2709
    #dbg_value(i32 %161, !2669, !DIExpression(), !2671)
    #dbg_value(i64 16, !2670, !DIExpression(), !2671)
  %162 = lshr i32 %161, 16, !dbg !2710
  %163 = xor i32 %162, %161, !dbg !2711
    #dbg_value(i32 %163, !2572, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_constu, 2044, DW_OP_and, DW_OP_stack_value), !2584)
    #dbg_value(i32 %163, !2559, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_constu, 2044, DW_OP_and, DW_OP_stack_value), !2584)
    #dbg_value(i32 -1, !2560, !DIExpression(), !2584)
    #dbg_value(i32 -1, !2561, !DIExpression(), !2584)
  %164 = shl i32 %163, 2, !dbg !2712
  %165 = and i32 %164, 2044, !dbg !2712
  %166 = zext nneg i32 %165 to i64, !dbg !2712
    #dbg_value(i64 %166, !2559, !DIExpression(), !2584)
  %167 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %166, !dbg !2714
    #dbg_value(ptr %167, !2562, !DIExpression(), !2584)
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 180, !dbg !2717
  %169 = load i32, ptr %168, align 4, !dbg !2717
  %170 = icmp eq i32 %169, 0, !dbg !2719
  br i1 %170, label %195, label %171, !dbg !2720

171:                                              ; preds = %101
  %172 = tail call i32 @memcmp(ptr noundef nonnull %167, ptr noundef nonnull %1, i64 noundef 144) #14, !dbg !2721
  %173 = icmp eq i32 %172, 0, !dbg !2722
  br i1 %173, label %174, label %187, !dbg !2723

174:                                              ; preds = %171
  %175 = getelementptr inbounds nuw i8, ptr %167, i64 144, !dbg !2724
  %176 = call i32 @memcmp(ptr noundef nonnull %175, ptr noundef nonnull %6, i64 noundef 16) #14, !dbg !2725
  %177 = icmp eq i32 %176, 0, !dbg !2726
  br i1 %177, label %178, label %187, !dbg !2727

178:                                              ; preds = %261, %234, %207, %174
  %179 = phi ptr [ %167, %174 ], [ %199, %207 ], [ %226, %234 ], [ %253, %261 ], !dbg !2714
  %180 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396316), align 4, !dbg !2728
  %181 = add i32 %180, 1, !dbg !2730
  store i32 %181, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396316), align 4, !dbg !2731
  %182 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396308), align 4, !dbg !2732
  %183 = add i32 %182, 1, !dbg !2733
  store i32 %183, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396308), align 4, !dbg !2734
  %184 = getelementptr inbounds nuw i8, ptr %179, i64 176, !dbg !2735
  store i32 %183, ptr %184, align 8, !dbg !2736
  %185 = getelementptr inbounds nuw i8, ptr %179, i64 184
  %186 = load i32, ptr %185, align 8, !dbg !2737
  br label %372, !dbg !2738

187:                                              ; preds = %174, %171
  %188 = load i32, ptr %168, align 4, !dbg !2739
  %189 = icmp eq i32 %188, 0, !dbg !2741
  br i1 %189, label %195, label %190, !dbg !2742

190:                                              ; preds = %187
  %191 = getelementptr inbounds nuw i8, ptr %167, i64 176, !dbg !2743
  %192 = load i32, ptr %191, align 8, !dbg !2743
  %193 = icmp eq i32 %192, -1, !dbg !2745
  %194 = select i1 %193, i32 -1, i32 %165, !dbg !2746
  br label %195, !dbg !2746

195:                                              ; preds = %190, %187, %101
  %196 = phi i32 [ 0, %187 ], [ %192, %190 ], [ 0, %101 ], !dbg !2584
  %197 = phi i32 [ %165, %187 ], [ %194, %190 ], [ %165, %101 ], !dbg !2584
    #dbg_value(i32 %197, !2560, !DIExpression(), !2584)
    #dbg_value(i32 %196, !2561, !DIExpression(), !2584)
  %198 = or disjoint i64 %166, 1, !dbg !2747
    #dbg_value(i64 %198, !2559, !DIExpression(), !2584)
  %199 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %198, !dbg !2748
    #dbg_value(ptr %199, !2562, !DIExpression(), !2584)
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 180, !dbg !2717
  %201 = load i32, ptr %200, align 4, !dbg !2717
  %202 = icmp eq i32 %201, 0, !dbg !2749
  %203 = trunc nuw nsw i64 %198 to i32, !dbg !2750
  br i1 %202, label %222, label %204, !dbg !2750

204:                                              ; preds = %195
  %205 = call i32 @memcmp(ptr noundef nonnull %199, ptr noundef nonnull %1, i64 noundef 144) #14, !dbg !2721
  %206 = icmp eq i32 %205, 0, !dbg !2751
  br i1 %206, label %207, label %211, !dbg !2752

207:                                              ; preds = %204
  %208 = getelementptr inbounds nuw i8, ptr %199, i64 144, !dbg !2724
  %209 = call i32 @memcmp(ptr noundef nonnull %208, ptr noundef nonnull %6, i64 noundef 16) #14, !dbg !2725
  %210 = icmp eq i32 %209, 0, !dbg !2753
  br i1 %210, label %178, label %211, !dbg !2754

211:                                              ; preds = %207, %204
  %212 = load i32, ptr %200, align 4, !dbg !2739
  %213 = icmp eq i32 %212, 0, !dbg !2755
  br i1 %213, label %222, label %214, !dbg !2756

214:                                              ; preds = %211
  %215 = icmp eq i32 %196, 0, !dbg !2757
  br i1 %215, label %222, label %216, !dbg !2758

216:                                              ; preds = %214
  %217 = getelementptr inbounds nuw i8, ptr %199, i64 176, !dbg !2743
  %218 = load i32, ptr %217, align 8, !dbg !2743
  %219 = icmp ult i32 %218, %196, !dbg !2759
  %220 = call i32 @llvm.umin.i32(i32 %218, i32 %196), !dbg !2760
  %221 = select i1 %219, i32 %203, i32 %197, !dbg !2760
  br label %222, !dbg !2760

222:                                              ; preds = %216, %214, %211, %195
  %223 = phi i32 [ 0, %211 ], [ %220, %216 ], [ 0, %214 ], [ 0, %195 ], !dbg !2584
  %224 = phi i32 [ %203, %211 ], [ %221, %216 ], [ %197, %214 ], [ %203, %195 ], !dbg !2584
    #dbg_value(i32 %224, !2560, !DIExpression(), !2584)
    #dbg_value(i32 %223, !2561, !DIExpression(), !2584)
  %225 = or disjoint i64 %166, 2, !dbg !2761
    #dbg_value(i64 %225, !2559, !DIExpression(), !2584)
  %226 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %225, !dbg !2762
    #dbg_value(ptr %226, !2562, !DIExpression(), !2584)
  %227 = getelementptr inbounds nuw i8, ptr %226, i64 180, !dbg !2717
  %228 = load i32, ptr %227, align 4, !dbg !2717
  %229 = icmp eq i32 %228, 0, !dbg !2763
  %230 = trunc nuw nsw i64 %225 to i32, !dbg !2764
  br i1 %229, label %249, label %231, !dbg !2764

231:                                              ; preds = %222
  %232 = call i32 @memcmp(ptr noundef nonnull %226, ptr noundef nonnull %1, i64 noundef 144) #14, !dbg !2721
  %233 = icmp eq i32 %232, 0, !dbg !2765
  br i1 %233, label %234, label %238, !dbg !2766

234:                                              ; preds = %231
  %235 = getelementptr inbounds nuw i8, ptr %226, i64 144, !dbg !2724
  %236 = call i32 @memcmp(ptr noundef nonnull %235, ptr noundef nonnull %6, i64 noundef 16) #14, !dbg !2725
  %237 = icmp eq i32 %236, 0, !dbg !2767
  br i1 %237, label %178, label %238, !dbg !2768

238:                                              ; preds = %234, %231
  %239 = load i32, ptr %227, align 4, !dbg !2739
  %240 = icmp eq i32 %239, 0, !dbg !2769
  br i1 %240, label %249, label %241, !dbg !2770

241:                                              ; preds = %238
  %242 = icmp eq i32 %223, 0, !dbg !2771
  br i1 %242, label %249, label %243, !dbg !2772

243:                                              ; preds = %241
  %244 = getelementptr inbounds nuw i8, ptr %226, i64 176, !dbg !2743
  %245 = load i32, ptr %244, align 8, !dbg !2743
  %246 = icmp ult i32 %245, %223, !dbg !2773
  %247 = call i32 @llvm.umin.i32(i32 %245, i32 %223), !dbg !2774
  %248 = select i1 %246, i32 %230, i32 %224, !dbg !2774
  br label %249, !dbg !2774

249:                                              ; preds = %243, %241, %238, %222
  %250 = phi i32 [ 0, %238 ], [ %247, %243 ], [ 0, %241 ], [ 0, %222 ], !dbg !2584
  %251 = phi i32 [ %230, %238 ], [ %248, %243 ], [ %224, %241 ], [ %230, %222 ], !dbg !2584
    #dbg_value(i32 %251, !2560, !DIExpression(), !2584)
    #dbg_value(i32 %250, !2561, !DIExpression(), !2584)
  %252 = or disjoint i64 %166, 3, !dbg !2775
    #dbg_value(i64 %252, !2559, !DIExpression(), !2584)
  %253 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %252, !dbg !2776
    #dbg_value(ptr %253, !2562, !DIExpression(), !2584)
  %254 = getelementptr inbounds nuw i8, ptr %253, i64 180, !dbg !2717
  %255 = load i32, ptr %254, align 4, !dbg !2717
  %256 = icmp eq i32 %255, 0, !dbg !2777
  %257 = trunc nuw nsw i64 %252 to i32, !dbg !2778
  br i1 %256, label %275, label %258, !dbg !2778

258:                                              ; preds = %249
  %259 = call i32 @memcmp(ptr noundef nonnull %253, ptr noundef nonnull %1, i64 noundef 144) #14, !dbg !2721
  %260 = icmp eq i32 %259, 0, !dbg !2779
  br i1 %260, label %261, label %265, !dbg !2780

261:                                              ; preds = %258
  %262 = getelementptr inbounds nuw i8, ptr %253, i64 144, !dbg !2724
  %263 = call i32 @memcmp(ptr noundef nonnull %262, ptr noundef nonnull %6, i64 noundef 16) #14, !dbg !2725
  %264 = icmp eq i32 %263, 0, !dbg !2781
  br i1 %264, label %178, label %265, !dbg !2782

265:                                              ; preds = %261, %258
  %266 = load i32, ptr %254, align 4, !dbg !2739
  %267 = icmp eq i32 %266, 0, !dbg !2783
  br i1 %267, label %275, label %268, !dbg !2784

268:                                              ; preds = %265
  %269 = icmp eq i32 %250, 0, !dbg !2785
  br i1 %269, label %275, label %270, !dbg !2786

270:                                              ; preds = %268
  %271 = getelementptr inbounds nuw i8, ptr %253, i64 176, !dbg !2743
  %272 = load i32, ptr %271, align 8, !dbg !2743
  %273 = icmp ult i32 %272, %250, !dbg !2787
  %274 = select i1 %273, i32 %257, i32 %251, !dbg !2788
  br label %275, !dbg !2788

275:                                              ; preds = %270, %268, %265, %249
  %276 = phi i32 [ %257, %265 ], [ %274, %270 ], [ %251, %268 ], [ %257, %249 ], !dbg !2584
    #dbg_value(i32 %276, !2560, !DIExpression(), !2584)
    #dbg_value(i32 poison, !2561, !DIExpression(), !2584)
    #dbg_value(i64 %166, !2559, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2584)
  %277 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396312), align 8, !dbg !2789
  %278 = add i32 %277, 1, !dbg !2790
  store i32 %278, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396312), align 8, !dbg !2791
    #dbg_value(ptr %0, !2792, !DIExpression(), !2801)
    #dbg_value(ptr %1, !2797, !DIExpression(), !2801)
    #dbg_value(ptr %6, !2798, !DIExpression(), !2801)
    #dbg_value(ptr @tcc_collect, !2799, !DIExpression(), !2801)
    #dbg_value(ptr %7, !2800, !DIExpression(), !2801)
  %279 = call fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef nonnull %0, ptr noundef nonnull readonly %1, ptr noundef nonnull %6, ptr noundef nonnull @tcc_collect, ptr noundef nonnull %7) #15, !dbg !2803
    #dbg_value(i32 %279, !2559, !DIExpression(), !2584)
  %280 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !2804
  %281 = load i32, ptr %280, align 8, !dbg !2804
  %282 = icmp eq i32 %281, 0, !dbg !2806
  br i1 %282, label %286, label %283, !dbg !2807

283:                                              ; preds = %275
  %284 = load ptr, ptr %7, align 8, !dbg !2808
  call void @free(ptr noundef %284) #14, !dbg !2810
    #dbg_value(ptr %0, !2792, !DIExpression(), !2811)
    #dbg_value(ptr %1, !2797, !DIExpression(), !2811)
    #dbg_value(ptr %2, !2798, !DIExpression(), !2811)
    #dbg_value(ptr %3, !2799, !DIExpression(), !2811)
    #dbg_value(ptr %4, !2800, !DIExpression(), !2811)
  %285 = call fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef nonnull %0, ptr noundef nonnull readonly %1, ptr noundef nonnull %2, ptr noundef %3, ptr noundef %4) #15, !dbg !2813
  br label %436, !dbg !2814

286:                                              ; preds = %275
  %287 = sext i32 %276 to i64, !dbg !2815
  %288 = getelementptr inbounds %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %287, !dbg !2816
    #dbg_value(ptr %288, !2562, !DIExpression(), !2584)
  %289 = getelementptr inbounds nuw i8, ptr %288, i64 172, !dbg !2817
  %290 = load i32, ptr %289, align 4, !dbg !2817
  %291 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396304), align 8, !dbg !2818
  %292 = sub i32 %291, %290, !dbg !2819
  store i32 %292, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396304), align 8, !dbg !2820
  %293 = getelementptr inbounds nuw i8, ptr %288, i64 160, !dbg !2821
  %294 = load ptr, ptr %293, align 8, !dbg !2821
  call void @free(ptr noundef %294) #14, !dbg !2822
  %295 = call ptr @memset(ptr noundef nonnull %288, i32 noundef 0, i64 noundef 192) #14, !dbg !2823
  %296 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %297 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396304), align 8, !dbg !2824
  %298 = load i32, ptr %296, align 4, !dbg !2825
  %299 = mul i32 %298, 144, !dbg !2826
  %300 = add i32 %299, %297, !dbg !2827
  %301 = icmp ugt i32 %300, 16777216, !dbg !2828
  br i1 %301, label %302, label %355, !dbg !2829

302:                                              ; preds = %286, %341
  %303 = phi i32 [ %350, %341 ], [ %297, %286 ]
    #dbg_value(i32 0, !2576, !DIExpression(), !2830)
    #dbg_value(i32 -1, !2575, !DIExpression(), !2830)
    #dbg_value(i32 -1, !2573, !DIExpression(), !2830)
  br label %304, !dbg !2831

304:                                              ; preds = %334, %302
  %305 = phi i64 [ 0, %302 ], [ %337, %334 ]
  %306 = phi i32 [ -1, %302 ], [ %336, %334 ]
  %307 = phi i32 [ -1, %302 ], [ %335, %334 ]
    #dbg_value(i64 %305, !2576, !DIExpression(), !2830)
    #dbg_value(i32 %306, !2575, !DIExpression(), !2830)
    #dbg_value(i32 %307, !2573, !DIExpression(), !2830)
  %308 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %305, !dbg !2833
  %309 = getelementptr inbounds nuw i8, ptr %308, i64 180, !dbg !2836
  %310 = load i32, ptr %309, align 4, !dbg !2836
  %311 = icmp eq i32 %310, 0, !dbg !2837
  br i1 %311, label %319, label %312, !dbg !2838

312:                                              ; preds = %304
  %313 = getelementptr inbounds nuw i8, ptr %308, i64 176, !dbg !2839
  %314 = load i32, ptr %313, align 8, !dbg !2839
  %315 = icmp ult i32 %314, %307, !dbg !2840
  %316 = call i32 @llvm.umin.i32(i32 %314, i32 %307), !dbg !2841
  %317 = trunc nuw nsw i64 %305 to i32, !dbg !2841
  %318 = select i1 %315, i32 %317, i32 %306, !dbg !2841
  br label %319, !dbg !2841

319:                                              ; preds = %312, %304
  %320 = phi i32 [ %307, %304 ], [ %316, %312 ], !dbg !2842
  %321 = phi i32 [ %306, %304 ], [ %318, %312 ], !dbg !2843
    #dbg_value(i32 %321, !2575, !DIExpression(), !2830)
    #dbg_value(i32 %320, !2573, !DIExpression(), !2830)
  %322 = or disjoint i64 %305, 1, !dbg !2844
    #dbg_value(i64 %322, !2576, !DIExpression(), !2830)
  %323 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %322, !dbg !2833
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 180, !dbg !2836
  %325 = load i32, ptr %324, align 4, !dbg !2836
  %326 = icmp eq i32 %325, 0, !dbg !2845
  br i1 %326, label %334, label %327, !dbg !2846

327:                                              ; preds = %319
  %328 = getelementptr inbounds nuw i8, ptr %323, i64 176, !dbg !2839
  %329 = load i32, ptr %328, align 8, !dbg !2839
  %330 = icmp ult i32 %329, %320, !dbg !2847
  %331 = call i32 @llvm.umin.i32(i32 %329, i32 %320), !dbg !2848
  %332 = trunc nuw nsw i64 %322 to i32, !dbg !2848
  %333 = select i1 %330, i32 %332, i32 %321, !dbg !2848
  br label %334, !dbg !2848

334:                                              ; preds = %327, %319
  %335 = phi i32 [ %320, %319 ], [ %331, %327 ], !dbg !2849
  %336 = phi i32 [ %321, %319 ], [ %333, %327 ], !dbg !2850
    #dbg_value(i32 %336, !2575, !DIExpression(), !2830)
    #dbg_value(i32 %335, !2573, !DIExpression(), !2830)
  %337 = add nuw nsw i64 %305, 2, !dbg !2851
    #dbg_value(i64 %337, !2576, !DIExpression(), !2830)
  %338 = icmp eq i64 %337, 2048, !dbg !2852
  br i1 %338, label %339, label %304, !dbg !2853, !llvm.loop !2854

339:                                              ; preds = %334
  %340 = icmp slt i32 %336, 0, !dbg !2857
  br i1 %340, label %355, label %341, !dbg !2859

341:                                              ; preds = %339
  %342 = zext nneg i32 %336 to i64, !dbg !2860
  %343 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 3088), i64 %342, !dbg !2861
    #dbg_value(ptr %343, !2577, !DIExpression(), !2830)
  %344 = getelementptr inbounds nuw i8, ptr %343, i64 172, !dbg !2862
  %345 = load i32, ptr %344, align 4, !dbg !2862
  %346 = sub i32 %303, %345, !dbg !2863
  store i32 %346, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396304), align 8, !dbg !2864
  %347 = getelementptr inbounds nuw i8, ptr %343, i64 160, !dbg !2865
  %348 = load ptr, ptr %347, align 8, !dbg !2865
  call void @free(ptr noundef %348) #14, !dbg !2866
  %349 = call ptr @memset(ptr noundef nonnull %343, i32 noundef 0, i64 noundef 192) #14, !dbg !2867
  %350 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396304), align 8, !dbg !2824
  %351 = load i32, ptr %296, align 4, !dbg !2825
  %352 = mul i32 %351, 144, !dbg !2826
  %353 = add i32 %352, %350, !dbg !2827
  %354 = icmp ugt i32 %353, 16777216, !dbg !2868
  br i1 %354, label %302, label %355, !dbg !2869

355:                                              ; preds = %341, %339, %286
  %356 = call ptr @memcpy(ptr noundef nonnull %288, ptr noundef nonnull %1, i64 noundef 144) #14, !dbg !2870
  %357 = getelementptr inbounds nuw i8, ptr %288, i64 144, !dbg !2871
  %358 = call ptr @memcpy(ptr noundef nonnull %357, ptr noundef nonnull %6, i64 noundef 16) #14, !dbg !2872
  %359 = load ptr, ptr %7, align 8, !dbg !2873
  store ptr %359, ptr %293, align 8, !dbg !2874
  %360 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2875
  %361 = load i32, ptr %360, align 8, !dbg !2876
  %362 = getelementptr inbounds nuw i8, ptr %288, i64 168, !dbg !2877
  store i32 %361, ptr %362, align 8, !dbg !2878
  %363 = load i32, ptr %296, align 4, !dbg !2879
  %364 = mul i32 %363, 144, !dbg !2880
  store i32 %364, ptr %289, align 4, !dbg !2881
  %365 = getelementptr inbounds nuw i8, ptr %288, i64 184, !dbg !2882
  store i32 %279, ptr %365, align 8, !dbg !2883
  %366 = getelementptr inbounds nuw i8, ptr %288, i64 180, !dbg !2884
  store i32 1, ptr %366, align 4, !dbg !2885
  %367 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396308), align 4, !dbg !2886
  %368 = add i32 %367, 1, !dbg !2887
  store i32 %368, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396308), align 4, !dbg !2888
  %369 = getelementptr inbounds nuw i8, ptr %288, i64 176, !dbg !2889
  store i32 %368, ptr %369, align 8, !dbg !2890
  %370 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396304), align 8, !dbg !2891
  %371 = add i32 %370, %364, !dbg !2892
  store i32 %371, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396304), align 8, !dbg !2893
  br label %372, !dbg !2894

372:                                              ; preds = %355, %178
  %373 = phi i32 [ %186, %178 ], [ %279, %355 ], !dbg !2737
  %374 = phi ptr [ %179, %178 ], [ %288, %355 ], !dbg !2584
    #dbg_value(ptr %374, !2562, !DIExpression(), !2584)
    #dbg_label(!2578, !2895)
  %375 = getelementptr inbounds nuw i8, ptr %374, i64 184, !dbg !2737
  %376 = icmp eq i32 %373, 0, !dbg !2896
  br i1 %376, label %436, label %377, !dbg !2897

377:                                              ; preds = %372
  %378 = getelementptr inbounds nuw i8, ptr %374, i64 168
    #dbg_value(i32 0, !2559, !DIExpression(), !2584)
  %379 = load i32, ptr %378, align 8, !dbg !2898
  %380 = icmp sgt i32 %379, 0, !dbg !2899
  br i1 %380, label %381, label %436, !dbg !2900

381:                                              ; preds = %377
  %382 = getelementptr inbounds nuw i8, ptr %374, i64 160
  br label %383, !dbg !2900

383:                                              ; preds = %429, %381
  %384 = phi i32 [ %379, %381 ], [ %430, %429 ]
  %385 = phi i64 [ 0, %381 ], [ %431, %429 ]
    #dbg_value(i64 %385, !2559, !DIExpression(), !2584)
  %386 = load ptr, ptr %382, align 8, !dbg !2901
  %387 = mul nuw nsw i64 %385, 144, !dbg !2902
  %388 = getelementptr inbounds nuw i8, ptr %386, i64 %387, !dbg !2902
    #dbg_value(ptr %388, !2579, !DIExpression(), !2903)
    #dbg_value(ptr %388, !2904, !DIExpression(), !2908)
    #dbg_value(ptr %2, !2907, !DIExpression(), !2908)
  %389 = load float, ptr %388, align 4, !dbg !2911
  %390 = getelementptr inbounds nuw i8, ptr %388, i64 48, !dbg !2912
  %391 = load float, ptr %390, align 4, !dbg !2912
  %392 = getelementptr inbounds nuw i8, ptr %388, i64 96, !dbg !2913
  %393 = load float, ptr %392, align 4, !dbg !2913
    #dbg_value(float %391, !214, !DIExpression(), !2914)
    #dbg_value(float %393, !219, !DIExpression(), !2914)
  %394 = fcmp olt float %391, %393, !dbg !2916
  %395 = select i1 %394, float %391, float %393, !dbg !2917
    #dbg_value(float %389, !214, !DIExpression(), !2918)
    #dbg_value(float %395, !219, !DIExpression(), !2918)
  %396 = fcmp olt float %389, %395, !dbg !2920
  %397 = select i1 %396, float %389, float %395, !dbg !2921
  %398 = load float, ptr %47, align 4, !dbg !2922
  %399 = fcmp ugt float %397, %398, !dbg !2923
  br i1 %399, label %429, label %400, !dbg !2924

400:                                              ; preds = %383
    #dbg_value(float %391, !228, !DIExpression(), !2925)
    #dbg_value(float %393, !231, !DIExpression(), !2925)
  %401 = fcmp ogt float %391, %393, !dbg !2927
  %402 = select i1 %401, float %391, float %393, !dbg !2928
    #dbg_value(float %389, !228, !DIExpression(), !2929)
    #dbg_value(float %402, !231, !DIExpression(), !2929)
  %403 = fcmp ogt float %389, %402, !dbg !2931
  %404 = select i1 %403, float %389, float %402, !dbg !2932
  %405 = load float, ptr %2, align 4, !dbg !2933
  %406 = fcmp ult float %404, %405, !dbg !2934
  br i1 %406, label %429, label %407, !dbg !2935

407:                                              ; preds = %400
  %408 = getelementptr inbounds nuw i8, ptr %388, i64 8, !dbg !2936
  %409 = load float, ptr %408, align 4, !dbg !2936
  %410 = getelementptr inbounds nuw i8, ptr %388, i64 56, !dbg !2937
  %411 = load float, ptr %410, align 4, !dbg !2937
  %412 = getelementptr inbounds nuw i8, ptr %388, i64 104, !dbg !2938
  %413 = load float, ptr %412, align 4, !dbg !2938
    #dbg_value(float %411, !214, !DIExpression(), !2939)
    #dbg_value(float %413, !219, !DIExpression(), !2939)
  %414 = fcmp olt float %411, %413, !dbg !2941
  %415 = select i1 %414, float %411, float %413, !dbg !2942
    #dbg_value(float %409, !214, !DIExpression(), !2943)
    #dbg_value(float %415, !219, !DIExpression(), !2943)
  %416 = fcmp olt float %409, %415, !dbg !2945
  %417 = select i1 %416, float %409, float %415, !dbg !2946
  %418 = load float, ptr %54, align 4, !dbg !2947
  %419 = fcmp ugt float %417, %418, !dbg !2948
  br i1 %419, label %429, label %420, !dbg !2949

420:                                              ; preds = %407
    #dbg_value(float %411, !228, !DIExpression(), !2950)
    #dbg_value(float %413, !231, !DIExpression(), !2950)
  %421 = fcmp ogt float %411, %413, !dbg !2952
  %422 = select i1 %421, float %411, float %413, !dbg !2953
    #dbg_value(float %409, !228, !DIExpression(), !2954)
    #dbg_value(float %422, !231, !DIExpression(), !2954)
  %423 = fcmp ogt float %409, %422, !dbg !2956
  %424 = select i1 %423, float %409, float %422, !dbg !2957
  %425 = load float, ptr %41, align 4, !dbg !2958
  %426 = fcmp ult float %424, %425, !dbg !2959
  br i1 %426, label %429, label %427, !dbg !2960

427:                                              ; preds = %420
  call void %3(ptr noundef nonnull %388, ptr noundef %4) #14, !dbg !2961
  %428 = load i32, ptr %378, align 8, !dbg !2898
  br label %429, !dbg !2961

429:                                              ; preds = %427, %420, %407, %400, %383
  %430 = phi i32 [ %384, %383 ], [ %384, %400 ], [ %384, %407 ], [ %428, %427 ], [ %384, %420 ], !dbg !2898
  %431 = add nuw nsw i64 %385, 1, !dbg !2962
    #dbg_value(i64 %431, !2559, !DIExpression(), !2584)
  %432 = sext i32 %430 to i64, !dbg !2963
  %433 = icmp slt i64 %431, %432, !dbg !2963
  br i1 %433, label %383, label %434, !dbg !2964, !llvm.loop !2965

434:                                              ; preds = %429
  %435 = load i32, ptr %375, align 8, !dbg !2968
  br label %436, !dbg !2968

436:                                              ; preds = %5, %9, %12, %18, %283, %372, %377, %434
  %437 = phi i32 [ 0, %5 ], [ %19, %18 ], [ 0, %12 ], [ 0, %9 ], [ %285, %283 ], [ %435, %434 ], [ %373, %377 ], [ 0, %372 ], !dbg !2584
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !2969
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !2969
  ret i32 %437, !dbg !2970
}

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainWalls(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef readonly captures(none) %2, ptr noundef %3) local_unnamed_addr #0 !dbg !2971 {
    #dbg_value(ptr %0, !2973, !DIExpression(), !2986)
    #dbg_value(ptr %1, !2974, !DIExpression(), !2986)
    #dbg_value(ptr %2, !2975, !DIExpression(), !2986)
    #dbg_value(ptr %3, !2976, !DIExpression(), !2986)
    #dbg_value(ptr %0, !2977, !DIExpression(), !2986)
    #dbg_value(ptr %1, !2978, !DIExpression(), !2986)
    #dbg_value(i32 0, !2980, !DIExpression(), !2986)
  %5 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !2987
  %6 = icmp eq i8 %5, 0, !dbg !2989
  br i1 %6, label %13, label %7, !dbg !2990

7:                                                ; preds = %4
  %8 = tail call i32 @Port_TerrainProfNow() #14, !dbg !2991
    #dbg_value(i32 %8, !439, !DIExpression(), !2992)
  br label %9, !dbg !2993

9:                                                ; preds = %9, %7
  %10 = atomicrmw xchg ptr @sTerrainLock, i8 1 acquire, align 1, !dbg !2994
  %11 = icmp eq i8 %10, 0, !dbg !2995
  br i1 %11, label %12, label %9, !dbg !2996

12:                                               ; preds = %9
  tail call void @Port_TerrainProfAdd(i32 noundef 6, i32 noundef %8) #14, !dbg !2997
  br label %13, !dbg !2998

13:                                               ; preds = %4, %12
  %14 = load i32, ptr %0, align 4, !dbg !2999
  %15 = icmp eq i32 %14, 0, !dbg !3000
  br i1 %15, label %92, label %16, !dbg !3001

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3002
  %18 = load i32, ptr %17, align 4, !dbg !3002
  %19 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 8), align 4, !dbg !3003
  %20 = icmp eq i32 %18, %19, !dbg !3004
  br i1 %20, label %21, label %92, !dbg !3005

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3006
  %23 = load i32, ptr %22, align 4, !dbg !3006
  %24 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 12), align 4, !dbg !3007
  %25 = icmp eq i32 %23, %24, !dbg !3008
    #dbg_value(i32 0, !2979, !DIExpression(), !2986)
    #dbg_value(i32 0, !2980, !DIExpression(), !2986)
  %26 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sWalls, i64 8), align 8
  %27 = icmp sgt i32 %26, 0
  %28 = select i1 %25, i1 %27, i1 false, !dbg !3009
  br i1 %28, label %29, label %92, !dbg !3009

29:                                               ; preds = %21
  %30 = icmp eq ptr %1, null
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %34 = load ptr, ptr @sWalls, align 8, !dbg !3010
  br label %35, !dbg !3011

35:                                               ; preds = %29, %85
  %36 = phi i32 [ %26, %29 ], [ %86, %85 ]
  %37 = phi ptr [ %34, %29 ], [ %87, %85 ], !dbg !3010
  %38 = phi i64 [ 0, %29 ], [ %89, %85 ]
  %39 = phi i32 [ 0, %29 ], [ %88, %85 ]
    #dbg_value(i64 %38, !2979, !DIExpression(), !2986)
    #dbg_value(i32 %39, !2980, !DIExpression(), !2986)
  %40 = mul nuw nsw i64 %38, 144, !dbg !3012
  %41 = getelementptr inbounds nuw i8, ptr %37, i64 %40, !dbg !3012
    #dbg_value(ptr %41, !2981, !DIExpression(), !3013)
  br i1 %30, label %81, label %42, !dbg !3014

42:                                               ; preds = %35
  %43 = load float, ptr %41, align 4, !dbg !3016
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 48, !dbg !3017
  %45 = load float, ptr %44, align 4, !dbg !3017
  %46 = getelementptr inbounds nuw i8, ptr %41, i64 96, !dbg !3018
  %47 = load float, ptr %46, align 4, !dbg !3018
    #dbg_value(float %45, !214, !DIExpression(), !3019)
    #dbg_value(float %47, !219, !DIExpression(), !3019)
  %48 = fcmp olt float %45, %47, !dbg !3021
  %49 = select i1 %48, float %45, float %47, !dbg !3022
    #dbg_value(float %43, !214, !DIExpression(), !3023)
    #dbg_value(float %49, !219, !DIExpression(), !3023)
  %50 = fcmp olt float %43, %49, !dbg !3025
  %51 = select i1 %50, float %43, float %49, !dbg !3026
  %52 = load float, ptr %31, align 4, !dbg !3027
  %53 = fcmp ogt float %51, %52, !dbg !3028
  br i1 %53, label %85, label %54, !dbg !3029

54:                                               ; preds = %42
    #dbg_value(float %45, !228, !DIExpression(), !3030)
    #dbg_value(float %47, !231, !DIExpression(), !3030)
  %55 = fcmp ogt float %45, %47, !dbg !3032
  %56 = select i1 %55, float %45, float %47, !dbg !3033
    #dbg_value(float %43, !228, !DIExpression(), !3034)
    #dbg_value(float %56, !231, !DIExpression(), !3034)
  %57 = fcmp ogt float %43, %56, !dbg !3036
  %58 = select i1 %57, float %43, float %56, !dbg !3037
  %59 = load float, ptr %1, align 4, !dbg !3038
  %60 = fcmp olt float %58, %59, !dbg !3039
  br i1 %60, label %85, label %61, !dbg !3040

61:                                               ; preds = %54
  %62 = getelementptr inbounds nuw i8, ptr %41, i64 8, !dbg !3041
  %63 = load float, ptr %62, align 4, !dbg !3041
  %64 = getelementptr inbounds nuw i8, ptr %41, i64 56, !dbg !3042
  %65 = load float, ptr %64, align 4, !dbg !3042
  %66 = getelementptr inbounds nuw i8, ptr %41, i64 104, !dbg !3043
  %67 = load float, ptr %66, align 4, !dbg !3043
    #dbg_value(float %65, !214, !DIExpression(), !3044)
    #dbg_value(float %67, !219, !DIExpression(), !3044)
  %68 = fcmp olt float %65, %67, !dbg !3046
  %69 = select i1 %68, float %65, float %67, !dbg !3047
    #dbg_value(float %63, !214, !DIExpression(), !3048)
    #dbg_value(float %69, !219, !DIExpression(), !3048)
  %70 = fcmp olt float %63, %69, !dbg !3050
  %71 = select i1 %70, float %63, float %69, !dbg !3051
  %72 = load float, ptr %32, align 4, !dbg !3052
  %73 = fcmp ogt float %71, %72, !dbg !3053
  br i1 %73, label %85, label %74, !dbg !3054

74:                                               ; preds = %61
    #dbg_value(float %65, !228, !DIExpression(), !3055)
    #dbg_value(float %67, !231, !DIExpression(), !3055)
  %75 = fcmp ogt float %65, %67, !dbg !3057
  %76 = select i1 %75, float %65, float %67, !dbg !3058
    #dbg_value(float %63, !228, !DIExpression(), !3059)
    #dbg_value(float %76, !231, !DIExpression(), !3059)
  %77 = fcmp ogt float %63, %76, !dbg !3061
  %78 = select i1 %77, float %63, float %76, !dbg !3062
  %79 = load float, ptr %33, align 4, !dbg !3063
  %80 = fcmp olt float %78, %79, !dbg !3064
  br i1 %80, label %85, label %81, !dbg !3065

81:                                               ; preds = %74, %35
  tail call void %2(ptr noundef %41, ptr noundef %3) #14, !dbg !3066
  %82 = add nsw i32 %39, 1, !dbg !3067
    #dbg_value(i32 %82, !2980, !DIExpression(), !2986)
  %83 = load ptr, ptr @sWalls, align 8, !dbg !3010
  %84 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sWalls, i64 8), align 8, !dbg !3068
  br label %85, !dbg !3069

85:                                               ; preds = %42, %54, %61, %74, %81
  %86 = phi i32 [ %84, %81 ], [ %36, %74 ], [ %36, %61 ], [ %36, %54 ], [ %36, %42 ], !dbg !3068
  %87 = phi ptr [ %83, %81 ], [ %37, %74 ], [ %37, %61 ], [ %37, %54 ], [ %37, %42 ]
  %88 = phi i32 [ %82, %81 ], [ %39, %74 ], [ %39, %61 ], [ %39, %54 ], [ %39, %42 ], !dbg !2986
    #dbg_value(i32 %88, !2980, !DIExpression(), !2986)
  %89 = add nuw nsw i64 %38, 1, !dbg !3070
    #dbg_value(i64 %89, !2979, !DIExpression(), !2986)
  %90 = sext i32 %86 to i64, !dbg !3071
  %91 = icmp slt i64 %89, %90, !dbg !3071
  br i1 %91, label %35, label %92, !dbg !3072, !llvm.loop !3073

92:                                               ; preds = %85, %21, %16, %13
  %93 = phi i32 [ 0, %13 ], [ 0, %21 ], [ 0, %16 ], [ %88, %85 ], !dbg !3076
    #dbg_value(i32 %93, !2980, !DIExpression(), !2986)
  store atomic i8 0, ptr @sTerrainLock release, align 1, !dbg !3077
  ret i32 %93, !dbg !3079
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Port_TerrainProfInfo(i32 noundef %0) local_unnamed_addr #7 !dbg !3080 {
    #dbg_value(i32 %0, !3082, !DIExpression(), !3085)
    #dbg_value(i32 0, !3084, !DIExpression(), !3085)
  switch i32 %0, label %56 [
    i32 0, label %11
    i32 1, label %13
    i32 2, label %15
    i32 3, label %2
    i32 4, label %41
  ], !dbg !3086

2:                                                ; preds = %1
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 4), align 4
    #dbg_value(i32 0, !3084, !DIExpression(), !3085)
    #dbg_value(i32 0, !3083, !DIExpression(), !3085)
  %4 = icmp sgt i32 %3, 0, !dbg !3087
  br i1 %4, label %5, label %56, !dbg !3091

5:                                                ; preds = %2
  %6 = zext nneg i32 %3 to i64, !dbg !3092
  %7 = and i64 %6, 1, !dbg !3093
  %8 = icmp eq i32 %3, 1, !dbg !3093
  br i1 %8, label %45, label %9, !dbg !3093

9:                                                ; preds = %5
  %10 = and i64 %6, 2147483646, !dbg !3093
  br label %20, !dbg !3093

11:                                               ; preds = %1
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396312), align 8, !dbg !3094
  br label %56, !dbg !3095

13:                                               ; preds = %1
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sCollisionCache, i64 396316), align 4, !dbg !3096
  br label %56, !dbg !3097

15:                                               ; preds = %1
  %16 = load i32, ptr @sTerrain, align 4, !dbg !3098
  %17 = icmp eq i32 %16, 0, !dbg !3099
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 4), align 4, !dbg !3100
  %19 = select i1 %17, i32 0, i32 %18, !dbg !3100
  br label %56, !dbg !3101

20:                                               ; preds = %20, %9
  %21 = phi i64 [ 0, %9 ], [ %38, %20 ]
  %22 = phi i32 [ 0, %9 ], [ %37, %20 ]
  %23 = phi i64 [ 0, %9 ], [ %39, %20 ]
    #dbg_value(i32 %22, !3084, !DIExpression(), !3085)
    #dbg_value(i64 %21, !3083, !DIExpression(), !3085)
  %24 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 16), i64 %21, !dbg !3102
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 20, !dbg !3104
  %26 = load float, ptr %25, align 4, !dbg !3104
  %27 = sitofp i32 %22 to float, !dbg !3105
  %28 = fcmp ogt float %26, %27, !dbg !3106
  %29 = fptosi float %26 to i32, !dbg !3107
  %30 = select i1 %28, i32 %29, i32 %22, !dbg !3107
    #dbg_value(i32 %30, !3084, !DIExpression(), !3085)
    #dbg_value(i64 %21, !3083, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3085)
  %31 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 16), i64 %21, !dbg !3102
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 68, !dbg !3104
  %33 = load float, ptr %32, align 4, !dbg !3104
  %34 = sitofp i32 %30 to float, !dbg !3105
  %35 = fcmp ogt float %33, %34, !dbg !3108
  %36 = fptosi float %33 to i32, !dbg !3109
  %37 = select i1 %35, i32 %36, i32 %30, !dbg !3109
    #dbg_value(i32 %37, !3084, !DIExpression(), !3085)
  %38 = add nuw nsw i64 %21, 2, !dbg !3110
    #dbg_value(i64 %38, !3083, !DIExpression(), !3085)
  %39 = add i64 %23, 2, !dbg !3111
  %40 = icmp eq i64 %39, %10, !dbg !3111
  br i1 %40, label %43, label %20, !dbg !3111, !llvm.loop !3112

41:                                               ; preds = %1
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sWalls, i64 8), align 8, !dbg !3114
  br label %56, !dbg !3115

43:                                               ; preds = %20
  %44 = icmp eq i64 %7, 0, !dbg !3093
  br i1 %44, label %56, label %45, !dbg !3093

45:                                               ; preds = %43, %5
  %46 = phi i64 [ 0, %5 ], [ %38, %43 ]
  %47 = phi i32 [ 0, %5 ], [ %37, %43 ]
  %48 = icmp ne i64 %7, 0, !dbg !3116
  tail call void @llvm.assume(i1 %48), !dbg !3116
    #dbg_value(i32 %47, !3084, !DIExpression(), !3085)
    #dbg_value(i64 %46, !3083, !DIExpression(), !3085)
  %49 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTerrain, i64 16), i64 %46, !dbg !3102
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 20, !dbg !3104
  %51 = load float, ptr %50, align 4, !dbg !3104
  %52 = sitofp i32 %47 to float, !dbg !3105
  %53 = fcmp ogt float %51, %52, !dbg !3117
  %54 = fptosi float %51 to i32, !dbg !3118
  %55 = select i1 %53, i32 %54, i32 %47, !dbg !3118
    #dbg_value(i32 %55, !3084, !DIExpression(), !3085)
    #dbg_value(i64 %46, !3083, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3085)
  br label %56, !dbg !3119

56:                                               ; preds = %45, %43, %2, %1, %41, %15, %13, %11
  %57 = phi i32 [ 0, %1 ], [ %12, %11 ], [ %14, %13 ], [ %19, %15 ], [ %42, %41 ], [ 0, %2 ], [ %37, %43 ], [ %55, %45 ], !dbg !3120
  ret i32 %57, !dbg !3119
}

declare !dbg !3121 dso_local ptr @realloc(ptr noundef, i64 noundef) local_unnamed_addr #1

declare !dbg !3125 dso_local i32 @__fpclassifyf(float noundef) local_unnamed_addr #1

declare !dbg !3126 dso_local void @free(ptr noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal fastcc float @td_spine_dist(ptr noundef nonnull readonly captures(none) %0, ptr noundef nonnull readonly captures(none) %1) unnamed_addr #0 !dbg !3127 {
    #dbg_value(ptr %0, !3131, !DIExpression(), !3145)
    #dbg_value(ptr %1, !3132, !DIExpression(), !3145)
  %3 = load float, ptr %1, align 4, !dbg !3146
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3147
  %5 = load float, ptr %4, align 4, !dbg !3147
    #dbg_value(ptr %0, !1150, !DIExpression(), !3148)
    #dbg_value(float %3, !1155, !DIExpression(), !3148)
    #dbg_value(float %5, !1156, !DIExpression(), !3148)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3150
  %7 = load float, ptr %6, align 4, !dbg !3150
  %8 = load float, ptr %0, align 4, !dbg !3151
  %9 = fsub float %7, %8, !dbg !3152
    #dbg_value(float %9, !1157, !DIExpression(), !3148)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3153
  %11 = load float, ptr %10, align 4, !dbg !3153
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3154
  %13 = load float, ptr %12, align 4, !dbg !3154
  %14 = fsub float %11, %13, !dbg !3155
    #dbg_value(float %14, !1158, !DIExpression(), !3148)
  %15 = fmul float %9, %9, !dbg !3156
  %16 = fmul float %14, %14, !dbg !3157
  %17 = fadd float %15, %16, !dbg !3158
    #dbg_value(float %17, !1159, !DIExpression(), !3148)
  %18 = fcmp ogt float %17, 0x3F50624DC0000000, !dbg !3159
  br i1 %18, label %19, label %30, !dbg !3160

19:                                               ; preds = %2
  %20 = fsub float %3, %8, !dbg !3161
  %21 = fmul float %20, %9, !dbg !3162
  %22 = fsub float %5, %13, !dbg !3163
  %23 = fmul float %22, %14, !dbg !3164
  %24 = fadd float %21, %23, !dbg !3165
  %25 = fdiv float %24, %17, !dbg !3166
    #dbg_value(float %25, !1176, !DIExpression(), !3167)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !3167)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !3167)
  %26 = fcmp olt float %25, 0.000000e+00, !dbg !3169
  %27 = fcmp ogt float %25, 1.000000e+00, !dbg !3170
  %28 = select i1 %27, float 1.000000e+00, float %25, !dbg !3170
  %29 = select i1 %26, float 0.000000e+00, float %28, !dbg !3170
  br label %30, !dbg !3171

30:                                               ; preds = %2, %19
  %31 = phi float [ %29, %19 ], [ 0.000000e+00, %2 ], !dbg !3172
    #dbg_value(float %31, !1160, !DIExpression(), !3148)
  %32 = fmul float %9, %31, !dbg !3173
  %33 = fadd float %8, %32, !dbg !3174
  %34 = fsub float %3, %33, !dbg !3175
    #dbg_value(float %34, !1155, !DIExpression(), !3148)
  %35 = fmul float %14, %31, !dbg !3176
  %36 = fadd float %13, %35, !dbg !3177
  %37 = fsub float %5, %36, !dbg !3178
    #dbg_value(float %37, !1156, !DIExpression(), !3148)
  %38 = fmul float %34, %34, !dbg !3179
  %39 = fmul float %37, %37, !dbg !3180
  %40 = fadd float %38, %39, !dbg !3181
    #dbg_value(float %40, !3133, !DIExpression(), !3145)
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3182
  %42 = load float, ptr %41, align 4, !dbg !3182
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3183
  %44 = load float, ptr %43, align 4, !dbg !3183
    #dbg_value(ptr %0, !1150, !DIExpression(), !3184)
    #dbg_value(float %42, !1155, !DIExpression(), !3184)
    #dbg_value(float %44, !1156, !DIExpression(), !3184)
    #dbg_value(float %9, !1157, !DIExpression(), !3184)
    #dbg_value(float %14, !1158, !DIExpression(), !3184)
    #dbg_value(float %17, !1159, !DIExpression(), !3184)
  br i1 %18, label %45, label %56, !dbg !3186

45:                                               ; preds = %30
  %46 = fsub float %42, %8, !dbg !3187
  %47 = fmul float %9, %46, !dbg !3188
  %48 = fsub float %44, %13, !dbg !3189
  %49 = fmul float %14, %48, !dbg !3190
  %50 = fadd float %47, %49, !dbg !3191
  %51 = fdiv float %50, %17, !dbg !3192
    #dbg_value(float %51, !1176, !DIExpression(), !3193)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !3193)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !3193)
  %52 = fcmp olt float %51, 0.000000e+00, !dbg !3195
  %53 = fcmp ogt float %51, 1.000000e+00, !dbg !3196
  %54 = select i1 %53, float 1.000000e+00, float %51, !dbg !3196
  %55 = select i1 %52, float 0.000000e+00, float %54, !dbg !3196
  br label %56, !dbg !3197

56:                                               ; preds = %30, %45
  %57 = phi float [ %55, %45 ], [ 0.000000e+00, %30 ], !dbg !3198
    #dbg_value(float %57, !1160, !DIExpression(), !3184)
  %58 = fmul float %9, %57, !dbg !3199
  %59 = fadd float %8, %58, !dbg !3200
  %60 = fsub float %42, %59, !dbg !3201
    #dbg_value(float %60, !1155, !DIExpression(), !3184)
  %61 = fmul float %14, %57, !dbg !3202
  %62 = fadd float %13, %61, !dbg !3203
  %63 = fsub float %44, %62, !dbg !3204
    #dbg_value(float %63, !1156, !DIExpression(), !3184)
  %64 = fmul float %60, %60, !dbg !3205
  %65 = fmul float %63, %63, !dbg !3206
  %66 = fadd float %64, %65, !dbg !3207
    #dbg_value(float %66, !3134, !DIExpression(), !3145)
  %67 = fcmp olt float %66, %40, !dbg !3208
  %68 = select i1 %67, float %66, float %40, !dbg !3210
    #dbg_value(float %68, !3133, !DIExpression(), !3145)
    #dbg_value(ptr %1, !1150, !DIExpression(), !3211)
    #dbg_value(float %8, !1155, !DIExpression(), !3211)
    #dbg_value(float %13, !1156, !DIExpression(), !3211)
  %69 = fsub float %42, %3, !dbg !3213
    #dbg_value(float %69, !1157, !DIExpression(), !3211)
  %70 = fsub float %44, %5, !dbg !3214
    #dbg_value(float %70, !1158, !DIExpression(), !3211)
  %71 = fmul float %69, %69, !dbg !3215
  %72 = fmul float %70, %70, !dbg !3216
  %73 = fadd float %71, %72, !dbg !3217
    #dbg_value(float %73, !1159, !DIExpression(), !3211)
  %74 = fcmp ogt float %73, 0x3F50624DC0000000, !dbg !3218
  br i1 %74, label %75, label %86, !dbg !3219

75:                                               ; preds = %56
  %76 = fsub float %8, %3, !dbg !3220
  %77 = fmul float %76, %69, !dbg !3221
  %78 = fsub float %13, %5, !dbg !3222
  %79 = fmul float %78, %70, !dbg !3223
  %80 = fadd float %77, %79, !dbg !3224
  %81 = fdiv float %80, %73, !dbg !3225
    #dbg_value(float %81, !1176, !DIExpression(), !3226)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !3226)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !3226)
  %82 = fcmp olt float %81, 0.000000e+00, !dbg !3228
  %83 = fcmp ogt float %81, 1.000000e+00, !dbg !3229
  %84 = select i1 %83, float 1.000000e+00, float %81, !dbg !3229
  %85 = select i1 %82, float 0.000000e+00, float %84, !dbg !3229
  br label %86, !dbg !3230

86:                                               ; preds = %56, %75
  %87 = phi float [ %85, %75 ], [ 0.000000e+00, %56 ], !dbg !3231
    #dbg_value(float %87, !1160, !DIExpression(), !3211)
  %88 = fmul float %69, %87, !dbg !3232
  %89 = fadd float %3, %88, !dbg !3233
  %90 = fsub float %8, %89, !dbg !3234
    #dbg_value(float %90, !1155, !DIExpression(), !3211)
  %91 = fmul float %70, %87, !dbg !3235
  %92 = fadd float %5, %91, !dbg !3236
  %93 = fsub float %13, %92, !dbg !3237
    #dbg_value(float %93, !1156, !DIExpression(), !3211)
  %94 = fmul float %90, %90, !dbg !3238
  %95 = fmul float %93, %93, !dbg !3239
  %96 = fadd float %94, %95, !dbg !3240
    #dbg_value(float %96, !3134, !DIExpression(), !3145)
  %97 = fcmp olt float %96, %68, !dbg !3241
  %98 = select i1 %97, float %96, float %68, !dbg !3243
    #dbg_value(float %98, !3133, !DIExpression(), !3145)
    #dbg_value(ptr %1, !1150, !DIExpression(), !3244)
    #dbg_value(float %7, !1155, !DIExpression(), !3244)
    #dbg_value(float %11, !1156, !DIExpression(), !3244)
    #dbg_value(float %69, !1157, !DIExpression(), !3244)
    #dbg_value(float %70, !1158, !DIExpression(), !3244)
    #dbg_value(float %73, !1159, !DIExpression(), !3244)
  br i1 %74, label %99, label %110, !dbg !3246

99:                                               ; preds = %86
  %100 = fsub float %7, %3, !dbg !3247
  %101 = fmul float %100, %69, !dbg !3248
  %102 = fsub float %11, %5, !dbg !3249
  %103 = fmul float %102, %70, !dbg !3250
  %104 = fadd float %101, %103, !dbg !3251
  %105 = fdiv float %104, %73, !dbg !3252
    #dbg_value(float %105, !1176, !DIExpression(), !3253)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !3253)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !3253)
  %106 = fcmp olt float %105, 0.000000e+00, !dbg !3255
  %107 = fcmp ogt float %105, 1.000000e+00, !dbg !3256
  %108 = select i1 %107, float 1.000000e+00, float %105, !dbg !3256
  %109 = select i1 %106, float 0.000000e+00, float %108, !dbg !3256
  br label %110, !dbg !3257

110:                                              ; preds = %86, %99
  %111 = phi float [ %109, %99 ], [ 0.000000e+00, %86 ], !dbg !3258
    #dbg_value(float %111, !1160, !DIExpression(), !3244)
  %112 = fmul float %69, %111, !dbg !3259
  %113 = fadd float %3, %112, !dbg !3260
  %114 = fsub float %7, %113, !dbg !3261
    #dbg_value(float %114, !1155, !DIExpression(), !3244)
  %115 = fmul float %70, %111, !dbg !3262
  %116 = fadd float %5, %115, !dbg !3263
  %117 = fsub float %11, %116, !dbg !3264
    #dbg_value(float %117, !1156, !DIExpression(), !3244)
  %118 = fmul float %114, %114, !dbg !3265
  %119 = fmul float %117, %117, !dbg !3266
  %120 = fadd float %118, %119, !dbg !3267
    #dbg_value(float %120, !3134, !DIExpression(), !3145)
  %121 = fcmp olt float %120, %98, !dbg !3268
  %122 = select i1 %121, float %120, float %98, !dbg !3270
    #dbg_value(float %122, !3133, !DIExpression(), !3145)
    #dbg_value(float %9, !3135, !DIExpression(), !3271)
    #dbg_value(float %14, !3137, !DIExpression(), !3271)
    #dbg_value(float %69, !3138, !DIExpression(), !3271)
    #dbg_value(float %70, !3139, !DIExpression(), !3271)
  %123 = fmul float %9, %70, !dbg !3272
  %124 = fmul float %14, %69, !dbg !3273
  %125 = fsub float %123, %124, !dbg !3274
    #dbg_value(float %125, !3140, !DIExpression(), !3271)
  %126 = tail call float @fabsf(float noundef %125) #14, !dbg !3275
  %127 = fcmp ogt float %126, 0x3F1A36E2E0000000, !dbg !3276
  br i1 %127, label %128, label %151, !dbg !3277

128:                                              ; preds = %110
  %129 = load float, ptr %1, align 4, !dbg !3278
  %130 = load float, ptr %0, align 4, !dbg !3279
  %131 = fsub float %129, %130, !dbg !3280
  %132 = fmul float %70, %131, !dbg !3281
  %133 = load float, ptr %4, align 4, !dbg !3282
  %134 = load float, ptr %12, align 4, !dbg !3283
  %135 = fsub float %133, %134, !dbg !3284
  %136 = fmul float %69, %135, !dbg !3285
  %137 = fsub float %132, %136, !dbg !3286
  %138 = fdiv float %137, %125, !dbg !3287
    #dbg_value(float %138, !3141, !DIExpression(), !3288)
  %139 = fmul float %14, %131, !dbg !3289
  %140 = fmul float %9, %135, !dbg !3290
  %141 = fsub float %139, %140, !dbg !3291
  %142 = fdiv float %141, %125, !dbg !3292
    #dbg_value(float %142, !3144, !DIExpression(), !3288)
  %143 = fcmp oge float %138, 0.000000e+00, !dbg !3293
  %144 = fcmp ole float %138, 1.000000e+00
  %145 = and i1 %143, %144, !dbg !3295
  %146 = fcmp oge float %142, 0.000000e+00
  %147 = and i1 %146, %145, !dbg !3295
  %148 = fcmp ole float %142, 1.000000e+00
  %149 = and i1 %148, %147, !dbg !3295
  %150 = select i1 %149, float 0.000000e+00, float %122, !dbg !3295
    #dbg_value(float %150, !3133, !DIExpression(), !3145)
  br label %151, !dbg !3296

151:                                              ; preds = %128, %110
  %152 = phi float [ %150, %128 ], [ %122, %110 ], !dbg !3145
    #dbg_value(float %152, !3133, !DIExpression(), !3145)
  %153 = tail call float @sqrtf(float noundef %152) #14, !dbg !3297
  ret float %153, !dbg !3298
}

declare !dbg !3299 dso_local void @Port_TerrainApplyStructures(ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

; Function Attrs: nounwind
declare !dbg !3300 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

declare !dbg !3308 dso_local void @qsort(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i32 -1, 2) i32 @tw_tri_cmp(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) #5 !dbg !3312 {
    #dbg_value(ptr %0, !3314, !DIExpression(), !3321)
    #dbg_value(ptr %1, !3315, !DIExpression(), !3321)
    #dbg_value(ptr %0, !3316, !DIExpression(), !3321)
    #dbg_value(ptr %1, !3319, !DIExpression(), !3321)
    #dbg_value(i32 0, !3320, !DIExpression(), !3321)
    #dbg_value(i64 0, !3320, !DIExpression(), !3321)
  %3 = load float, ptr %0, align 4, !dbg !3322
  %4 = load float, ptr %1, align 4, !dbg !3327
  %5 = fcmp olt float %3, %4, !dbg !3328
  br i1 %5, label %73, label %71, !dbg !3329

6:                                                ; preds = %71
    #dbg_value(i64 1, !3320, !DIExpression(), !3321)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3322
  %8 = load float, ptr %7, align 4, !dbg !3322
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3327
  %10 = load float, ptr %9, align 4, !dbg !3327
  %11 = fcmp olt float %8, %10, !dbg !3330
  br i1 %11, label %73, label %12, !dbg !3331

12:                                               ; preds = %6
  %13 = fcmp ogt float %8, %10, !dbg !3332
    #dbg_value(i64 1, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %13, label %73, label %14, !dbg !3334

14:                                               ; preds = %12
    #dbg_value(i64 2, !3320, !DIExpression(), !3321)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3322
  %16 = load float, ptr %15, align 4, !dbg !3322
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3327
  %18 = load float, ptr %17, align 4, !dbg !3327
  %19 = fcmp olt float %16, %18, !dbg !3335
  br i1 %19, label %73, label %20, !dbg !3336

20:                                               ; preds = %14
  %21 = fcmp ogt float %16, %18, !dbg !3337
    #dbg_value(i64 2, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %21, label %73, label %22, !dbg !3338

22:                                               ; preds = %20
    #dbg_value(i64 3, !3320, !DIExpression(), !3321)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3322
  %24 = load float, ptr %23, align 4, !dbg !3322
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3327
  %26 = load float, ptr %25, align 4, !dbg !3327
  %27 = fcmp olt float %24, %26, !dbg !3339
  br i1 %27, label %73, label %28, !dbg !3340

28:                                               ; preds = %22
  %29 = fcmp ogt float %24, %26, !dbg !3341
    #dbg_value(i64 3, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %29, label %73, label %30, !dbg !3342

30:                                               ; preds = %28
    #dbg_value(i64 4, !3320, !DIExpression(), !3321)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3322
  %32 = load float, ptr %31, align 4, !dbg !3322
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3327
  %34 = load float, ptr %33, align 4, !dbg !3327
  %35 = fcmp olt float %32, %34, !dbg !3343
  br i1 %35, label %73, label %36, !dbg !3344

36:                                               ; preds = %30
  %37 = fcmp ogt float %32, %34, !dbg !3345
    #dbg_value(i64 4, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %37, label %73, label %38, !dbg !3346

38:                                               ; preds = %36
    #dbg_value(i64 5, !3320, !DIExpression(), !3321)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3322
  %40 = load float, ptr %39, align 4, !dbg !3322
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !3327
  %42 = load float, ptr %41, align 4, !dbg !3327
  %43 = fcmp olt float %40, %42, !dbg !3347
  br i1 %43, label %73, label %44, !dbg !3348

44:                                               ; preds = %38
  %45 = fcmp ogt float %40, %42, !dbg !3349
    #dbg_value(i64 5, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %45, label %73, label %46, !dbg !3350

46:                                               ; preds = %44
    #dbg_value(i64 6, !3320, !DIExpression(), !3321)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3322
  %48 = load float, ptr %47, align 4, !dbg !3322
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !3327
  %50 = load float, ptr %49, align 4, !dbg !3327
  %51 = fcmp olt float %48, %50, !dbg !3351
  br i1 %51, label %73, label %52, !dbg !3352

52:                                               ; preds = %46
  %53 = fcmp ogt float %48, %50, !dbg !3353
    #dbg_value(i64 6, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %53, label %73, label %54, !dbg !3354

54:                                               ; preds = %52
    #dbg_value(i64 7, !3320, !DIExpression(), !3321)
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3322
  %56 = load float, ptr %55, align 4, !dbg !3322
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3327
  %58 = load float, ptr %57, align 4, !dbg !3327
  %59 = fcmp olt float %56, %58, !dbg !3355
  br i1 %59, label %73, label %60, !dbg !3356

60:                                               ; preds = %54
  %61 = fcmp ogt float %56, %58, !dbg !3357
    #dbg_value(i64 7, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %61, label %73, label %62, !dbg !3358

62:                                               ; preds = %60
    #dbg_value(i64 8, !3320, !DIExpression(), !3321)
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3322
  %64 = load float, ptr %63, align 4, !dbg !3322
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3327
  %66 = load float, ptr %65, align 4, !dbg !3327
  %67 = fcmp olt float %64, %66, !dbg !3359
  br i1 %67, label %73, label %68, !dbg !3360

68:                                               ; preds = %62
  %69 = fcmp ogt float %64, %66, !dbg !3361
    #dbg_value(i64 8, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %69, label %73, label %70, !dbg !3362

70:                                               ; preds = %68
    #dbg_value(i64 9, !3320, !DIExpression(), !3321)
  br label %73, !dbg !3363

71:                                               ; preds = %2
  %72 = fcmp ogt float %3, %4, !dbg !3364
    #dbg_value(i64 0, !3320, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3321)
  br i1 %72, label %73, label %6, !dbg !3365

73:                                               ; preds = %70, %68, %62, %60, %54, %52, %46, %44, %38, %36, %30, %28, %22, %20, %14, %12, %6, %71, %2
  %74 = phi i32 [ 1, %71 ], [ -1, %2 ], [ 0, %70 ], [ -1, %6 ], [ 1, %12 ], [ 1, %68 ], [ -1, %14 ], [ 1, %20 ], [ -1, %62 ], [ -1, %22 ], [ 1, %28 ], [ 1, %52 ], [ -1, %30 ], [ 1, %36 ], [ 1, %60 ], [ -1, %38 ], [ 1, %44 ], [ -1, %54 ], [ -1, %46 ], !dbg !3366
  ret i32 %74, !dbg !3367
}

declare !dbg !3368 dso_local ptr @malloc(i64 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal range(i32 -1, 2) i32 @tw_edge_cmp(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) #5 !dbg !2038 {
    #dbg_value(ptr %0, !2042, !DIExpression(), !3371)
    #dbg_value(ptr %1, !2043, !DIExpression(), !3371)
    #dbg_value(ptr %0, !2044, !DIExpression(), !3371)
    #dbg_value(ptr %1, !2047, !DIExpression(), !3371)
    #dbg_value(i32 0, !2048, !DIExpression(), !3371)
    #dbg_value(i64 0, !2048, !DIExpression(), !3371)
  %3 = load float, ptr %0, align 4, !dbg !3372
  %4 = load float, ptr %1, align 4, !dbg !3373
  %5 = fcmp olt float %3, %4, !dbg !3374
  br i1 %5, label %49, label %47, !dbg !3375

6:                                                ; preds = %47
    #dbg_value(i64 1, !2048, !DIExpression(), !3371)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3372
  %8 = load float, ptr %7, align 4, !dbg !3372
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3373
  %10 = load float, ptr %9, align 4, !dbg !3373
  %11 = fcmp olt float %8, %10, !dbg !3376
  br i1 %11, label %49, label %12, !dbg !3377

12:                                               ; preds = %6
  %13 = fcmp ogt float %8, %10, !dbg !3378
    #dbg_value(i64 1, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3371)
  br i1 %13, label %49, label %14, !dbg !3380

14:                                               ; preds = %12
    #dbg_value(i64 2, !2048, !DIExpression(), !3371)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3372
  %16 = load float, ptr %15, align 4, !dbg !3372
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3373
  %18 = load float, ptr %17, align 4, !dbg !3373
  %19 = fcmp olt float %16, %18, !dbg !3381
  br i1 %19, label %49, label %20, !dbg !3382

20:                                               ; preds = %14
  %21 = fcmp ogt float %16, %18, !dbg !3383
    #dbg_value(i64 2, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3371)
  br i1 %21, label %49, label %22, !dbg !3384

22:                                               ; preds = %20
    #dbg_value(i64 3, !2048, !DIExpression(), !3371)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3372
  %24 = load float, ptr %23, align 4, !dbg !3372
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3373
  %26 = load float, ptr %25, align 4, !dbg !3373
  %27 = fcmp olt float %24, %26, !dbg !3385
  br i1 %27, label %49, label %28, !dbg !3386

28:                                               ; preds = %22
  %29 = fcmp ogt float %24, %26, !dbg !3387
    #dbg_value(i64 3, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3371)
  br i1 %29, label %49, label %30, !dbg !3388

30:                                               ; preds = %28
    #dbg_value(i64 4, !2048, !DIExpression(), !3371)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3372
  %32 = load float, ptr %31, align 4, !dbg !3372
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3373
  %34 = load float, ptr %33, align 4, !dbg !3373
  %35 = fcmp olt float %32, %34, !dbg !3389
  br i1 %35, label %49, label %36, !dbg !3390

36:                                               ; preds = %30
  %37 = fcmp ogt float %32, %34, !dbg !3391
    #dbg_value(i64 4, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3371)
  br i1 %37, label %49, label %38, !dbg !3392

38:                                               ; preds = %36
    #dbg_value(i64 5, !2048, !DIExpression(), !3371)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3372
  %40 = load float, ptr %39, align 4, !dbg !3372
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !3373
  %42 = load float, ptr %41, align 4, !dbg !3373
  %43 = fcmp olt float %40, %42, !dbg !3393
  br i1 %43, label %49, label %44, !dbg !3394

44:                                               ; preds = %38
  %45 = fcmp ogt float %40, %42, !dbg !3395
    #dbg_value(i64 5, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3371)
  br i1 %45, label %49, label %46, !dbg !3396

46:                                               ; preds = %44
    #dbg_value(i64 6, !2048, !DIExpression(), !3371)
  br label %49, !dbg !3397

47:                                               ; preds = %2
  %48 = fcmp ogt float %3, %4, !dbg !3398
    #dbg_value(i64 0, !2048, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3371)
  br i1 %48, label %49, label %6, !dbg !3399

49:                                               ; preds = %46, %44, %38, %36, %30, %28, %22, %20, %14, %12, %6, %47, %2
  %50 = phi i32 [ 1, %47 ], [ -1, %2 ], [ 0, %46 ], [ -1, %6 ], [ 1, %12 ], [ 1, %44 ], [ -1, %14 ], [ 1, %20 ], [ -1, %38 ], [ -1, %22 ], [ 1, %28 ], [ 1, %36 ], [ -1, %30 ], !dbg !3400
  ret i32 %50, !dbg !3401
}

; Function Attrs: nounwind uwtable
define internal void @tw_lower_edge(ptr noundef %0, ptr noundef readonly captures(none) %1) #0 !dbg !3402 {
  %3 = alloca [3 x float], align 4, !DIAssignID !3421
    #dbg_assign(i1 poison, !3418, !DIExpression(), !3421, ptr %3, !DIExpression(), !3422)
  %4 = alloca [3 x float], align 4, !DIAssignID !3423
    #dbg_assign(i1 poison, !3419, !DIExpression(), !3423, ptr %4, !DIExpression(), !3422)
    #dbg_value(ptr %0, !3404, !DIExpression(), !3424)
    #dbg_value(ptr %1, !3405, !DIExpression(), !3424)
    #dbg_value(ptr %1, !3406, !DIExpression(), !3424)
    #dbg_value(i32 0, !3408, !DIExpression(), !3424)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32
    #dbg_value(i32 0, !3408, !DIExpression(), !3424)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 28
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %18, !dbg !3425

18:                                               ; preds = %2, %109
  %19 = phi i64 [ 0, %2 ], [ %22, %109 ]
    #dbg_value(i64 %19, !3408, !DIExpression(), !3424)
  %20 = mul nuw nsw i64 %19, 48, !dbg !3426
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 %20, !dbg !3426
    #dbg_value(ptr %21, !3409, !DIExpression(), !3422)
  %22 = add nuw nsw i64 %19, 1, !dbg !3427
  %23 = icmp eq i64 %22, 3, !dbg !3428
  %24 = mul i64 %22, 12, !dbg !3428
  %25 = and i64 %24, 4294967292, !dbg !3429
  %26 = select i1 %23, i64 0, i64 %25, !dbg !3428
  %27 = getelementptr inbounds nuw float, ptr %0, i64 %26, !dbg !3430
    #dbg_value(ptr %27, !3413, !DIExpression(), !3422)
  %28 = load float, ptr %21, align 4, !dbg !3431
  %29 = load float, ptr %5, align 8, !dbg !3432
  %30 = fsub float %28, %29, !dbg !3433
  %31 = load float, ptr %6, align 4, !dbg !3434
  %32 = fmul float %30, %31, !dbg !3435
  %33 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !3436
  %34 = load float, ptr %33, align 4, !dbg !3436
  %35 = load float, ptr %7, align 8, !dbg !3437
  %36 = fsub float %34, %35, !dbg !3438
  %37 = load float, ptr %8, align 4, !dbg !3439
  %38 = fmul float %36, %37, !dbg !3440
  %39 = fadd float %32, %38, !dbg !3441
  %40 = load float, ptr %9, align 8, !dbg !3442
  %41 = fdiv float %39, %40, !dbg !3443
    #dbg_value(float %41, !3414, !DIExpression(), !3422)
  %42 = load float, ptr %27, align 4, !dbg !3444
  %43 = fsub float %42, %29, !dbg !3445
  %44 = fmul float %31, %43, !dbg !3446
  %45 = getelementptr inbounds nuw i8, ptr %27, i64 8, !dbg !3447
  %46 = load float, ptr %45, align 4, !dbg !3447
  %47 = fsub float %46, %35, !dbg !3448
  %48 = fmul float %37, %47, !dbg !3449
  %49 = fadd float %44, %48, !dbg !3450
  %50 = fdiv float %49, %40, !dbg !3451
    #dbg_value(float %50, !3415, !DIExpression(), !3422)
  %51 = fmul float %30, %37, !dbg !3452
  %52 = fmul float %31, %36, !dbg !3453
  %53 = fsub float %51, %52, !dbg !3454
    #dbg_value(float %53, !3416, !DIExpression(), !3422)
    #dbg_value(float poison, !3417, !DIExpression(), !3422)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3455
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3455
  %54 = fmul float %53, %53, !dbg !3456
  %55 = fmul float %40, 0x3E7AD7F280000000, !dbg !3458
  %56 = fcmp ogt float %54, %55, !dbg !3459
  br i1 %56, label %109, label %57, !dbg !3460

57:                                               ; preds = %18
  %58 = fmul float %37, %43, !dbg !3461
  %59 = fmul float %31, %47, !dbg !3462
  %60 = fsub float %58, %59, !dbg !3463
    #dbg_value(float %60, !3417, !DIExpression(), !3422)
  %61 = fmul float %60, %60, !dbg !3464
  %62 = fcmp ogt float %61, %55, !dbg !3465
  %63 = fcmp olt float %41, 0xBF1A36E2E0000000
  %64 = fcmp ogt float %41, 0x3FF00068C0000000
  %65 = or i1 %63, %64, !dbg !3466
  %66 = or i1 %62, %65, !dbg !3466
  %67 = fcmp olt float %50, 0xBF1A36E2E0000000
  %68 = fcmp ogt float %50, 0x3FF00068C0000000
  %69 = or i1 %67, %68, !dbg !3466
  %70 = select i1 %66, i1 true, i1 %69, !dbg !3466
  br i1 %70, label %109, label %71, !dbg !3466

71:                                               ; preds = %57
  %72 = fsub float %41, %50, !dbg !3467
  %73 = call float @fabsf(float noundef %72) #14, !dbg !3468
  %74 = fcmp olt float %73, 0x3EB0C6F7A0000000, !dbg !3469
  br i1 %74, label %109, label %75, !dbg !3470

75:                                               ; preds = %71
    #dbg_value(i64 0, !3420, !DIExpression(), !3422)
  %76 = load float, ptr %5, align 4, !dbg !3471
  %77 = load float, ptr %6, align 4, !dbg !3475
  %78 = fmul float %41, %77, !dbg !3476
  %79 = fadd float %76, %78, !dbg !3477
  store float %79, ptr %3, align 4, !dbg !3478
  %80 = fmul float %50, %77, !dbg !3479
  %81 = fadd float %76, %80, !dbg !3480
  store float %81, ptr %4, align 4, !dbg !3481
    #dbg_value(i64 1, !3420, !DIExpression(), !3422)
  %82 = load float, ptr %12, align 4, !dbg !3471
  %83 = load float, ptr %13, align 4, !dbg !3475
  %84 = fmul float %41, %83, !dbg !3476
  %85 = fadd float %82, %84, !dbg !3482
  store float %85, ptr %10, align 4, !dbg !3483
  %86 = fmul float %50, %83, !dbg !3479
  %87 = fadd float %82, %86, !dbg !3484
  store float %87, ptr %11, align 4, !dbg !3485
    #dbg_value(i64 2, !3420, !DIExpression(), !3422)
  %88 = load float, ptr %14, align 4, !dbg !3471
  %89 = load float, ptr %15, align 4, !dbg !3475
  %90 = fmul float %41, %89, !dbg !3476
  %91 = fadd float %88, %90, !dbg !3486
  store float %91, ptr %16, align 4, !dbg !3487
  %92 = fmul float %50, %89, !dbg !3479
  %93 = fadd float %88, %92, !dbg !3488
  store float %93, ptr %17, align 4, !dbg !3489
    #dbg_value(i64 3, !3420, !DIExpression(), !3422)
  %94 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !3490
  %95 = load float, ptr %94, align 4, !dbg !3490
  %96 = fsub float %85, %95, !dbg !3492
  %97 = call float @fabsf(float noundef %96) #14, !dbg !3493
  %98 = fcmp olt float %97, 0x3F1A36E2E0000000, !dbg !3494
  br i1 %98, label %99, label %106, !dbg !3495

99:                                               ; preds = %75
  %100 = load float, ptr %11, align 4, !dbg !3496
  %101 = getelementptr inbounds nuw i8, ptr %27, i64 4, !dbg !3497
  %102 = load float, ptr %101, align 4, !dbg !3497
  %103 = fsub float %100, %102, !dbg !3498
  %104 = call float @fabsf(float noundef %103) #14, !dbg !3499
  %105 = fcmp olt float %104, 0x3F1A36E2E0000000, !dbg !3500
  br i1 %105, label %109, label %106, !dbg !3501

106:                                              ; preds = %99, %75
  %107 = load ptr, ptr %1, align 8, !dbg !3502
  call fastcc void @tw_store(ptr noundef %107, ptr noundef %3, ptr noundef nonnull %4, ptr noundef nonnull %27) #15, !dbg !3503
  %108 = load ptr, ptr %1, align 8, !dbg !3504
  call fastcc void @tw_store(ptr noundef %108, ptr noundef %3, ptr noundef nonnull %27, ptr noundef nonnull %21) #15, !dbg !3505
  br label %109, !dbg !3506

109:                                              ; preds = %99, %18, %57, %71, %106
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3506
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3506
    #dbg_value(i64 %22, !3408, !DIExpression(), !3424)
  %110 = icmp eq i64 %22, 3, !dbg !3507
  br i1 %110, label %111, label %18, !dbg !3508, !llvm.loop !3509

111:                                              ; preds = %109
  ret void, !dbg !3512
}

; Function Attrs: nounwind uwtable
define internal fastcc void @tw_store(ptr noundef captures(none) %0, ptr noundef nonnull %1, ptr noundef %2, ptr noundef %3) unnamed_addr #0 !dbg !3513 {
    #dbg_value(ptr %0, !3517, !DIExpression(), !3534)
    #dbg_value(ptr %1, !3518, !DIExpression(), !3534)
    #dbg_value(ptr %2, !3519, !DIExpression(), !3534)
    #dbg_value(ptr %3, !3520, !DIExpression(), !3534)
    #dbg_value(float poison, !3523, !DIExpression(), !3534)
    #dbg_value(float poison, !3524, !DIExpression(), !3534)
    #dbg_value(float poison, !3525, !DIExpression(), !3534)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3535
  %6 = load i32, ptr %5, align 8, !dbg !3535
  %7 = icmp eq i32 %6, 0, !dbg !3537
  br i1 %7, label %8, label %125, !dbg !3538

8:                                                ; preds = %4
  %9 = load float, ptr %2, align 4, !dbg !3539
  %10 = load float, ptr %1, align 4, !dbg !3540
  %11 = fsub float %9, %10, !dbg !3541
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3542
  %13 = load float, ptr %12, align 4, !dbg !3542
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3543
  %15 = load float, ptr %14, align 4, !dbg !3543
  %16 = fsub float %13, %15, !dbg !3544
  %17 = fmul float %11, %16, !dbg !3545
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3546
  %19 = load float, ptr %18, align 4, !dbg !3546
  %20 = fsub float %19, %15, !dbg !3547
  %21 = load float, ptr %3, align 4, !dbg !3548
  %22 = fsub float %21, %10, !dbg !3549
  %23 = fmul float %20, %22, !dbg !3550
  %24 = fsub float %17, %23, !dbg !3551
    #dbg_value(float %24, !3525, !DIExpression(), !3534)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3552
  %26 = load float, ptr %25, align 4, !dbg !3552
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3553
  %28 = load float, ptr %27, align 4, !dbg !3553
  %29 = fsub float %26, %28, !dbg !3554
  %30 = fmul float %22, %29, !dbg !3555
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3556
  %32 = load float, ptr %31, align 4, !dbg !3556
  %33 = fsub float %32, %28, !dbg !3557
  %34 = fmul float %11, %33, !dbg !3558
  %35 = fsub float %30, %34, !dbg !3559
    #dbg_value(float %35, !3524, !DIExpression(), !3534)
  %36 = fmul float %20, %33, !dbg !3560
  %37 = fmul float %16, %29, !dbg !3561
  %38 = fsub float %36, %37, !dbg !3562
    #dbg_value(float %38, !3523, !DIExpression(), !3534)
  %39 = fmul float %38, %38, !dbg !3563
  %40 = fmul float %35, %35, !dbg !3564
  %41 = fadd float %39, %40, !dbg !3565
  %42 = fmul float %24, %24, !dbg !3566
  %43 = fadd float %42, %41, !dbg !3567
  %44 = fcmp olt float %43, 0x3DDB7CDFC0000000, !dbg !3568
  br i1 %44, label %125, label %45, !dbg !3569

45:                                               ; preds = %8
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3570
  %47 = load i32, ptr %46, align 8, !dbg !3570
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3571
  %49 = load i32, ptr %48, align 4, !dbg !3571
  %50 = icmp eq i32 %47, %49, !dbg !3572
  br i1 %50, label %53, label %51, !dbg !3573

51:                                               ; preds = %45
  %52 = load ptr, ptr %0, align 8, !dbg !3574
  br label %70, !dbg !3573

53:                                               ; preds = %45
  %54 = icmp eq i32 %47, 0, !dbg !3575
  %55 = shl nsw i32 %47, 1, !dbg !3576
  %56 = tail call i32 @llvm.smin.i32(i32 %55, i32 16384), !dbg !3576
  %57 = select i1 %54, i32 256, i32 %56, !dbg !3576
    #dbg_value(i32 %57, !3526, !DIExpression(), !3577)
    #dbg_value(i32 %57, !3526, !DIExpression(), !3577)
  %58 = icmp eq i32 %57, %47, !dbg !3578
  br i1 %58, label %59, label %60, !dbg !3580

59:                                               ; preds = %53
  store i32 1, ptr %5, align 8, !dbg !3581
  br label %125, !dbg !3583

60:                                               ; preds = %53
  %61 = load ptr, ptr %0, align 8, !dbg !3584
  %62 = mul nsw i32 %57, 36, !dbg !3585
  %63 = sext i32 %62 to i64, !dbg !3586
  %64 = shl nsw i64 %63, 2, !dbg !3587
  %65 = tail call ptr @realloc(ptr noundef %61, i64 noundef %64) #14, !dbg !3588
    #dbg_value(ptr %65, !3529, !DIExpression(), !3577)
  %66 = icmp eq ptr %65, null, !dbg !3589
  br i1 %66, label %67, label %68, !dbg !3591

67:                                               ; preds = %60
  store i32 1, ptr %5, align 8, !dbg !3592
  br label %125, !dbg !3594

68:                                               ; preds = %60
  store ptr %65, ptr %0, align 8, !dbg !3595
  store i32 %57, ptr %48, align 4, !dbg !3596
  %69 = load i32, ptr %46, align 8, !dbg !3597
  br label %70

70:                                               ; preds = %51, %68
  %71 = phi i32 [ %47, %51 ], [ %69, %68 ], !dbg !3597
  %72 = phi ptr [ %52, %51 ], [ %65, %68 ], !dbg !3574
  %73 = add nsw i32 %71, 1, !dbg !3598
  store i32 %73, ptr %46, align 8, !dbg !3599
  %74 = mul nsw i32 %71, 36, !dbg !3600
  %75 = sext i32 %74 to i64, !dbg !3601
  %76 = getelementptr inbounds float, ptr %72, i64 %75, !dbg !3602
    #dbg_value(ptr %76, !3521, !DIExpression(), !3534)
  %77 = tail call ptr @memset(ptr noundef %76, i32 noundef 0, i64 noundef 144) #14, !dbg !3603
    #dbg_value(i32 0, !3522, !DIExpression(), !3534)
    #dbg_value(i64 0, !3522, !DIExpression(), !3534)
    #dbg_value(ptr %1, !3530, !DIExpression(), !3604)
  %78 = tail call ptr @memcpy(ptr noundef %76, ptr noundef nonnull %1, i64 noundef 12) #14, !dbg !3605
  %79 = getelementptr inbounds nuw i8, ptr %76, i64 12, !dbg !3606
  store float 1.000000e+00, ptr %79, align 4, !dbg !3607
  %80 = getelementptr inbounds nuw i8, ptr %76, i64 24, !dbg !3608
  store float 8.000000e+01, ptr %80, align 4, !dbg !3609
  %81 = getelementptr inbounds nuw i8, ptr %76, i64 20, !dbg !3610
  store float 8.000000e+01, ptr %81, align 4, !dbg !3611
  %82 = getelementptr inbounds nuw i8, ptr %76, i64 16, !dbg !3612
  store float 8.000000e+01, ptr %82, align 4, !dbg !3613
  %83 = getelementptr inbounds nuw i8, ptr %76, i64 28, !dbg !3614
  store float 1.280000e+02, ptr %83, align 4, !dbg !3615
  %84 = load float, ptr %1, align 4, !dbg !3616
  %85 = load float, ptr %27, align 4, !dbg !3617
  %86 = fadd float %84, %85, !dbg !3618
  %87 = fdiv float %86, 4.000000e+01, !dbg !3619
  %88 = getelementptr inbounds nuw i8, ptr %76, i64 32, !dbg !3620
  store float %87, ptr %88, align 4, !dbg !3621
  %89 = load float, ptr %14, align 4, !dbg !3622
  %90 = fdiv float %89, 4.000000e+01, !dbg !3623
  %91 = getelementptr inbounds nuw i8, ptr %76, i64 36, !dbg !3624
  store float %90, ptr %91, align 4, !dbg !3625
  %92 = getelementptr inbounds nuw i8, ptr %76, i64 44, !dbg !3626
  store float 1.000000e+00, ptr %92, align 4, !dbg !3627
    #dbg_value(i64 1, !3522, !DIExpression(), !3534)
    #dbg_value(ptr %2, !3530, !DIExpression(), !3604)
  %93 = getelementptr inbounds nuw i8, ptr %76, i64 48, !dbg !3628
  %94 = tail call ptr @memcpy(ptr noundef nonnull %93, ptr noundef nonnull %2, i64 noundef 12) #14, !dbg !3605
  %95 = getelementptr inbounds nuw i8, ptr %76, i64 60, !dbg !3606
  store float 1.000000e+00, ptr %95, align 4, !dbg !3629
  %96 = getelementptr inbounds nuw i8, ptr %76, i64 72, !dbg !3608
  store float 8.000000e+01, ptr %96, align 4, !dbg !3630
  %97 = getelementptr inbounds nuw i8, ptr %76, i64 68, !dbg !3610
  store float 8.000000e+01, ptr %97, align 4, !dbg !3631
  %98 = getelementptr inbounds nuw i8, ptr %76, i64 64, !dbg !3612
  store float 8.000000e+01, ptr %98, align 4, !dbg !3632
  %99 = getelementptr inbounds nuw i8, ptr %76, i64 76, !dbg !3614
  store float 1.280000e+02, ptr %99, align 4, !dbg !3633
  %100 = load float, ptr %2, align 4, !dbg !3616
  %101 = load float, ptr %25, align 4, !dbg !3617
  %102 = fadd float %100, %101, !dbg !3618
  %103 = fdiv float %102, 4.000000e+01, !dbg !3634
  %104 = getelementptr inbounds nuw i8, ptr %76, i64 80, !dbg !3620
  store float %103, ptr %104, align 4, !dbg !3635
  %105 = load float, ptr %18, align 4, !dbg !3622
  %106 = fdiv float %105, 4.000000e+01, !dbg !3636
  %107 = getelementptr inbounds nuw i8, ptr %76, i64 84, !dbg !3624
  store float %106, ptr %107, align 4, !dbg !3637
  %108 = getelementptr inbounds nuw i8, ptr %76, i64 92, !dbg !3626
  store float 1.000000e+00, ptr %108, align 4, !dbg !3638
    #dbg_value(i64 2, !3522, !DIExpression(), !3534)
    #dbg_value(ptr %3, !3530, !DIExpression(), !3604)
  %109 = getelementptr inbounds nuw i8, ptr %76, i64 96, !dbg !3628
  %110 = tail call ptr @memcpy(ptr noundef nonnull %109, ptr noundef nonnull %3, i64 noundef 12) #14, !dbg !3605
  %111 = getelementptr inbounds nuw i8, ptr %76, i64 108, !dbg !3606
  store float 1.000000e+00, ptr %111, align 4, !dbg !3639
  %112 = getelementptr inbounds nuw i8, ptr %76, i64 120, !dbg !3608
  store float 8.000000e+01, ptr %112, align 4, !dbg !3640
  %113 = getelementptr inbounds nuw i8, ptr %76, i64 116, !dbg !3610
  store float 8.000000e+01, ptr %113, align 4, !dbg !3641
  %114 = getelementptr inbounds nuw i8, ptr %76, i64 112, !dbg !3612
  store float 8.000000e+01, ptr %114, align 4, !dbg !3642
  %115 = getelementptr inbounds nuw i8, ptr %76, i64 124, !dbg !3614
  store float 1.280000e+02, ptr %115, align 4, !dbg !3643
  %116 = load float, ptr %3, align 4, !dbg !3616
  %117 = load float, ptr %31, align 4, !dbg !3617
  %118 = fadd float %116, %117, !dbg !3618
  %119 = fdiv float %118, 4.000000e+01, !dbg !3644
  %120 = getelementptr inbounds nuw i8, ptr %76, i64 128, !dbg !3620
  store float %119, ptr %120, align 4, !dbg !3645
  %121 = load float, ptr %12, align 4, !dbg !3622
  %122 = fdiv float %121, 4.000000e+01, !dbg !3646
  %123 = getelementptr inbounds nuw i8, ptr %76, i64 132, !dbg !3624
  store float %122, ptr %123, align 4, !dbg !3647
  %124 = getelementptr inbounds nuw i8, ptr %76, i64 140, !dbg !3626
  store float 1.000000e+00, ptr %124, align 4, !dbg !3648
    #dbg_value(i64 3, !3522, !DIExpression(), !3534)
  br label %125, !dbg !3649

125:                                              ; preds = %70, %59, %67, %4, %8
  ret void, !dbg !3649
}

; Function Attrs: nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) unnamed_addr #0 !dbg !3650 {
    #dbg_value(ptr poison, !198, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3699)
    #dbg_value(ptr poison, !198, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3699)
  %6 = alloca %struct.TdNext, align 8, !DIAssignID !3701
    #dbg_assign(i1 poison, !3686, !DIExpression(), !3701, ptr %6, !DIExpression(), !3702)
    #dbg_value(ptr %0, !3662, !DIExpression(), !3703)
    #dbg_value(ptr %1, !3663, !DIExpression(), !3703)
    #dbg_value(ptr %2, !3664, !DIExpression(), !3703)
    #dbg_value(ptr null, !3665, !DIExpression(), !3703)
    #dbg_value(ptr %3, !3666, !DIExpression(), !3703)
    #dbg_value(ptr %4, !3667, !DIExpression(), !3703)
  %7 = icmp eq ptr %0, null, !dbg !3704
  br i1 %7, label %142, label %8, !dbg !3706

8:                                                ; preds = %5
  %9 = load i32, ptr %0, align 4, !dbg !3707
  %10 = icmp eq i32 %9, 0, !dbg !3708
  br i1 %10, label %142, label %11, !dbg !3709

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3710
  %13 = load i32, ptr %12, align 4, !dbg !3710
  %14 = icmp eq i32 %13, 0, !dbg !3711
  br i1 %14, label %142, label %15, !dbg !3712

15:                                               ; preds = %11
  %16 = load float, ptr %1, align 4, !dbg !3713
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3714
  %18 = load float, ptr %17, align 4, !dbg !3714
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !3715
  %20 = load float, ptr %19, align 4, !dbg !3715
    #dbg_value(float %18, !214, !DIExpression(), !3716)
    #dbg_value(float %20, !219, !DIExpression(), !3716)
  %21 = fcmp olt float %18, %20, !dbg !3718
  %22 = select i1 %21, float %18, float %20, !dbg !3719
    #dbg_value(float %16, !214, !DIExpression(), !3720)
    #dbg_value(float %22, !219, !DIExpression(), !3720)
  %23 = fcmp olt float %16, %22, !dbg !3722
  %24 = select i1 %23, float %16, float %22, !dbg !3723
    #dbg_value(float %24, !3670, !DIExpression(), !3703)
    #dbg_value(float %18, !228, !DIExpression(), !3724)
    #dbg_value(float %20, !231, !DIExpression(), !3724)
  %25 = fcmp ogt float %18, %20, !dbg !3726
  %26 = select i1 %25, float %18, float %20, !dbg !3727
    #dbg_value(float %16, !228, !DIExpression(), !3728)
    #dbg_value(float %26, !231, !DIExpression(), !3728)
  %27 = fcmp ogt float %16, %26, !dbg !3730
  %28 = select i1 %27, float %16, float %26, !dbg !3731
    #dbg_value(float %28, !3671, !DIExpression(), !3703)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3732
  %30 = load float, ptr %29, align 4, !dbg !3732
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3733
  %32 = load float, ptr %31, align 4, !dbg !3733
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !3734
  %34 = load float, ptr %33, align 4, !dbg !3734
    #dbg_value(float %32, !214, !DIExpression(), !3735)
    #dbg_value(float %34, !219, !DIExpression(), !3735)
  %35 = fcmp olt float %32, %34, !dbg !3737
  %36 = select i1 %35, float %32, float %34, !dbg !3738
    #dbg_value(float %30, !214, !DIExpression(), !3739)
    #dbg_value(float %36, !219, !DIExpression(), !3739)
  %37 = fcmp olt float %30, %36, !dbg !3741
  %38 = select i1 %37, float %30, float %36, !dbg !3742
    #dbg_value(float %38, !3672, !DIExpression(), !3703)
    #dbg_value(float %32, !228, !DIExpression(), !3743)
    #dbg_value(float %34, !231, !DIExpression(), !3743)
  %39 = fcmp ogt float %32, %34, !dbg !3745
  %40 = select i1 %39, float %32, float %34, !dbg !3746
    #dbg_value(float %30, !228, !DIExpression(), !3747)
    #dbg_value(float %40, !231, !DIExpression(), !3747)
  %41 = fcmp ogt float %30, %40, !dbg !3749
  %42 = select i1 %41, float %30, float %40, !dbg !3750
    #dbg_value(float %42, !3673, !DIExpression(), !3703)
    #dbg_value(i32 0, !3668, !DIExpression(), !3703)
  %43 = icmp sgt i32 %13, 0, !dbg !3751
  br i1 %43, label %44, label %142, !dbg !3752

44:                                               ; preds = %15
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 100
  %49 = fsub float %28, %24
  %50 = fsub float %42, %38
  %51 = fcmp ogt float %49, %50
  %52 = select i1 %51, float %49, float %50
  br label %53, !dbg !3752

53:                                               ; preds = %44, %137
  %54 = phi i32 [ %13, %44 ], [ %138, %137 ]
  %55 = phi i64 [ 0, %44 ], [ %139, %137 ]
    #dbg_value(i64 %55, !3668, !DIExpression(), !3703)
  %56 = getelementptr inbounds nuw %struct.TdScar, ptr %45, i64 %55, !dbg !3753
    #dbg_value(ptr %56, !3674, !DIExpression(), !3754)
    #dbg_value(ptr %56, !205, !DIExpression(), !3699)
    #dbg_value(ptr undef, !198, !DIExpression(), !3699)
  %57 = load float, ptr %56, align 4, !dbg !3755
  %58 = getelementptr inbounds nuw i8, ptr %56, i64 12, !dbg !3756
  %59 = load float, ptr %58, align 4, !dbg !3756
    #dbg_value(float %57, !214, !DIExpression(), !3757)
    #dbg_value(float %59, !219, !DIExpression(), !3757)
  %60 = fcmp olt float %57, %59, !dbg !3759
  %61 = select i1 %60, float %57, float %59, !dbg !3760
  %62 = getelementptr inbounds nuw i8, ptr %56, i64 20, !dbg !3761
  %63 = load float, ptr %62, align 4, !dbg !3761
  %64 = fsub float %61, %63, !dbg !3762
    #dbg_value(float %64, !3669, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3703)
  %65 = getelementptr inbounds nuw i8, ptr %56, i64 8, !dbg !3763
  %66 = load float, ptr %65, align 4, !dbg !3763
  %67 = getelementptr inbounds nuw i8, ptr %56, i64 16, !dbg !3764
  %68 = load float, ptr %67, align 4, !dbg !3764
    #dbg_value(float %66, !214, !DIExpression(), !3765)
    #dbg_value(float %68, !219, !DIExpression(), !3765)
  %69 = fcmp olt float %66, %68, !dbg !3767
  %70 = select i1 %69, float %66, float %68, !dbg !3768
  %71 = fsub float %70, %63, !dbg !3769
    #dbg_value(float %71, !3669, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3703)
    #dbg_value(float %57, !228, !DIExpression(), !3770)
    #dbg_value(float %59, !231, !DIExpression(), !3770)
  %72 = fcmp ogt float %57, %59, !dbg !3772
  %73 = select i1 %72, float %57, float %59, !dbg !3773
  %74 = fadd float %63, %73, !dbg !3774
    #dbg_value(float %74, !3669, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3703)
    #dbg_value(float %66, !228, !DIExpression(), !3775)
    #dbg_value(float %68, !231, !DIExpression(), !3775)
  %75 = fcmp ogt float %66, %68, !dbg !3777
  %76 = select i1 %75, float %66, float %68, !dbg !3778
  %77 = fadd float %63, %76, !dbg !3779
    #dbg_value(float %77, !3669, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3703)
  %78 = fcmp olt float %24, %74, !dbg !3780
  %79 = fcmp ogt float %28, %64
  %80 = select i1 %78, i1 %79, i1 false, !dbg !3781
  %81 = fcmp olt float %38, %77
  %82 = select i1 %80, i1 %81, i1 false, !dbg !3781
  %83 = fcmp ogt float %42, %71
  %84 = select i1 %82, i1 %83, i1 false, !dbg !3781
  br i1 %84, label %85, label %137, !dbg !3781

85:                                               ; preds = %53
  %86 = load float, ptr %46, align 4, !dbg !3782
  %87 = load float, ptr %47, align 4, !dbg !3783
  %88 = load float, ptr %48, align 4, !dbg !3784
    #dbg_value(float %87, !214, !DIExpression(), !3785)
    #dbg_value(float %88, !219, !DIExpression(), !3785)
  %89 = fcmp olt float %87, %88, !dbg !3787
  %90 = select i1 %89, float %87, float %88, !dbg !3788
    #dbg_value(float %86, !214, !DIExpression(), !3789)
    #dbg_value(float %90, !219, !DIExpression(), !3789)
  %91 = fcmp olt float %86, %90, !dbg !3791
  %92 = select i1 %91, float %86, float %90, !dbg !3792
    #dbg_value(float %92, !3678, !DIExpression(), !3793)
    #dbg_value(float %87, !228, !DIExpression(), !3794)
    #dbg_value(float %88, !231, !DIExpression(), !3794)
  %93 = fcmp ogt float %87, %88, !dbg !3796
  %94 = select i1 %93, float %87, float %88, !dbg !3797
    #dbg_value(float %86, !228, !DIExpression(), !3798)
    #dbg_value(float %94, !231, !DIExpression(), !3798)
  %95 = fcmp ogt float %86, %94, !dbg !3800
  %96 = select i1 %95, float %86, float %94, !dbg !3801
    #dbg_value(float %96, !3681, !DIExpression(), !3793)
  %97 = getelementptr inbounds nuw i8, ptr %56, i64 28, !dbg !3802
  %98 = load float, ptr %97, align 4, !dbg !3802
  %99 = tail call float @fabsf(float noundef %98) #14, !dbg !3803
  %100 = getelementptr inbounds nuw i8, ptr %56, i64 32, !dbg !3804
  %101 = load float, ptr %100, align 4, !dbg !3804
  %102 = tail call float @fabsf(float noundef %101) #14, !dbg !3805
  %103 = fadd float %99, %102, !dbg !3806
  %104 = load float, ptr %62, align 4, !dbg !3807
    #dbg_value(float %49, !228, !DIExpression(), !3808)
    #dbg_value(float %50, !231, !DIExpression(), !3808)
  %105 = fadd float %52, %104, !dbg !3810
  %106 = fmul float %103, %105, !dbg !3811
  %107 = fmul float %104, 0x3FF3333320000000, !dbg !3812
  %108 = fadd float %107, %106, !dbg !3813
  %109 = fadd float %108, 8.000000e+00, !dbg !3814
    #dbg_value(float %109, !3682, !DIExpression(), !3793)
  %110 = getelementptr inbounds nuw i8, ptr %56, i64 4, !dbg !3815
  %111 = load float, ptr %110, align 4, !dbg !3815
  %112 = fsub float %111, %109, !dbg !3816
  %113 = fcmp ult float %96, %112, !dbg !3817
  %114 = fadd float %111, %109
  %115 = fcmp ugt float %92, %114
  %116 = select i1 %113, i1 true, i1 %115, !dbg !3818
  br i1 %116, label %117, label %119, !dbg !3818

117:                                              ; preds = %85
  %118 = load i32, ptr %12, align 4, !dbg !3819
  br label %137, !dbg !3818

119:                                              ; preds = %85
  %120 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %121 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %122 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %123 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %124 = getelementptr inbounds nuw i8, ptr %6, i64 36
  %125 = getelementptr inbounds nuw i8, ptr %6, i64 40
  br label %126, !dbg !3820

126:                                              ; preds = %119, %131
  %127 = phi i64 [ 0, %119 ], [ %132, %131 ], !dbg !3821
    #dbg_value(i64 %127, !3683, !DIExpression(), !3822)
  %128 = load i32, ptr %12, align 4, !dbg !3823
  %129 = sext i32 %128 to i64, !dbg !3824
  %130 = icmp slt i64 %127, %129, !dbg !3824
  br i1 %130, label %131, label %142, !dbg !3820

131:                                              ; preds = %126
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3825
  store ptr %0, ptr %6, align 8, !dbg !3826, !DIAssignID !3827
    #dbg_assign(ptr %0, !3686, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !3827, ptr %6, !DIExpression(), !3702)
  store ptr %3, ptr %120, align 8, !dbg !3826, !DIAssignID !3828
    #dbg_assign(ptr %3, !3686, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !3828, ptr %120, !DIExpression(), !3702)
  store ptr %4, ptr %121, align 8, !dbg !3826, !DIAssignID !3829
    #dbg_assign(ptr %4, !3686, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !3829, ptr %121, !DIExpression(), !3702)
  store ptr %2, ptr %122, align 8, !dbg !3826, !DIAssignID !3830
    #dbg_assign(ptr %2, !3686, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !3830, ptr %122, !DIExpression(), !3702)
  %132 = add nuw nsw i64 %127, 1, !dbg !3831
  %133 = trunc nuw i64 %132 to i32, !dbg !3826
  store i32 %133, ptr %123, align 8, !dbg !3826, !DIAssignID !3832
    #dbg_assign(i64 %132, !3686, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3832, ptr %123, !DIExpression(), !3702)
  store i32 0, ptr %124, align 4, !dbg !3833, !DIAssignID !3834
    #dbg_assign(i32 0, !3686, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3834, ptr %124, !DIExpression(), !3702)
  store ptr null, ptr %125, align 8, !dbg !3826, !DIAssignID !3835
    #dbg_assign(ptr null, !3686, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !3835, ptr %125, !DIExpression(), !3702)
  %134 = getelementptr inbounds nuw %struct.TdScar, ptr %45, i64 %127, !dbg !3836
  %135 = call fastcc i32 @td_remesh_one(ptr noundef nonnull %134, ptr noundef nonnull %1, ptr noundef %2, ptr noundef null, ptr noundef %6) #15, !dbg !3838
  %136 = icmp eq i32 %135, 0, !dbg !3839
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3840
  br i1 %136, label %126, label %142

137:                                              ; preds = %117, %53
  %138 = phi i32 [ %118, %117 ], [ %54, %53 ], !dbg !3819
  %139 = add nuw nsw i64 %55, 1, !dbg !3841
    #dbg_value(i64 %139, !3668, !DIExpression(), !3703)
  %140 = sext i32 %138 to i64, !dbg !3842
  %141 = icmp slt i64 %139, %140, !dbg !3842
  br i1 %141, label %53, label %142, !dbg !3843, !llvm.loop !3844

142:                                              ; preds = %137, %131, %126, %15, %5, %8, %11
  %143 = phi i32 [ 1, %131 ], [ 0, %5 ], [ 0, %11 ], [ 0, %8 ], [ 0, %15 ], [ 0, %126 ], [ 0, %137 ], !dbg !3703
  ret i32 %143, !dbg !3847
}

; Function Attrs: nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @td_remesh_one(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, ptr noundef nonnull readonly captures(none) %4) unnamed_addr #0 !dbg !3848 {
  %6 = alloca [20 x [12 x float]], align 16, !DIAssignID !3970
    #dbg_assign(i1 poison, !3858, !DIExpression(), !3970, ptr %6, !DIExpression(), !3971)
  %7 = alloca [20 x [12 x float]], align 16, !DIAssignID !3972
    #dbg_assign(i1 poison, !3863, !DIExpression(), !3972, ptr %7, !DIExpression(), !3971)
  %8 = alloca [20 x [12 x float]], align 16, !DIAssignID !3973
    #dbg_assign(i1 poison, !3864, !DIExpression(), !3973, ptr %8, !DIExpression(), !3971)
    #dbg_value(ptr poison, !198, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3974)
    #dbg_value(ptr poison, !198, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3974)
  %9 = alloca [4 x float], align 16, !DIAssignID !3976
    #dbg_assign(i1 poison, !3878, !DIExpression(), !3976, ptr %9, !DIExpression(), !3971)
  %10 = alloca [20 x [12 x float]], align 16, !DIAssignID !3977
    #dbg_assign(i1 poison, !3934, !DIExpression(), !3977, ptr %10, !DIExpression(), !3978)
  %11 = alloca [2 x [3 x [17 x float]]], align 16, !DIAssignID !3979
    #dbg_assign(i1 poison, !3935, !DIExpression(), !3979, ptr %11, !DIExpression(), !3978)
  %12 = alloca [8 x float], align 16, !DIAssignID !3980
    #dbg_assign(i1 poison, !3950, !DIExpression(), !3980, ptr %12, !DIExpression(), !3981)
  %13 = alloca [11 x float], align 16, !DIAssignID !3982
    #dbg_assign(i1 poison, !3954, !DIExpression(), !3982, ptr %13, !DIExpression(), !3981)
    #dbg_value(ptr %0, !3852, !DIExpression(), !3971)
    #dbg_value(ptr %1, !3853, !DIExpression(), !3971)
    #dbg_value(ptr %2, !3854, !DIExpression(), !3971)
    #dbg_value(ptr %3, !3855, !DIExpression(), !3971)
    #dbg_value(ptr poison, !3856, !DIExpression(), !3971)
    #dbg_value(ptr %4, !3857, !DIExpression(), !3971)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3983
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !3983
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !3983
    #dbg_value(float 0.000000e+00, !3870, !DIExpression(), !3971)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3984
  %15 = load float, ptr %14, align 4, !dbg !3984
  %16 = load float, ptr %0, align 4, !dbg !3985
  %17 = fsub float %15, %16, !dbg !3986
    #dbg_value(float %17, !3871, !DIExpression(), !3971)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3987
  %19 = load float, ptr %18, align 4, !dbg !3987
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3988
  %21 = load float, ptr %20, align 4, !dbg !3988
  %22 = fsub float %19, %21, !dbg !3989
    #dbg_value(float %22, !3872, !DIExpression(), !3971)
  %23 = fmul float %17, %17, !dbg !3990
  %24 = fmul float %22, %22, !dbg !3991
  %25 = fadd float %23, %24, !dbg !3992
  %26 = tail call float @sqrtf(float noundef %25) #14, !dbg !3993
    #dbg_value(float %26, !3873, !DIExpression(), !3971)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !3994
    #dbg_value(i32 3, !3888, !DIExpression(), !3971)
  %27 = load float, ptr %1, align 4, !dbg !3995
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3996
  %29 = load float, ptr %28, align 4, !dbg !3996
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !3997
  %31 = load float, ptr %30, align 4, !dbg !3997
    #dbg_value(float %29, !214, !DIExpression(), !3998)
    #dbg_value(float %31, !219, !DIExpression(), !3998)
  %32 = fcmp olt float %29, %31, !dbg !4000
  %33 = select i1 %32, float %29, float %31, !dbg !4001
    #dbg_value(float %27, !214, !DIExpression(), !4002)
    #dbg_value(float %33, !219, !DIExpression(), !4002)
  %34 = fcmp olt float %27, %33, !dbg !4004
  %35 = select i1 %34, float %27, float %33, !dbg !4005
    #dbg_value(float %35, !3866, !DIExpression(), !3971)
    #dbg_value(float %29, !228, !DIExpression(), !4006)
    #dbg_value(float %31, !231, !DIExpression(), !4006)
  %36 = fcmp ogt float %29, %31, !dbg !4008
  %37 = select i1 %36, float %29, float %31, !dbg !4009
    #dbg_value(float %27, !228, !DIExpression(), !4010)
    #dbg_value(float %37, !231, !DIExpression(), !4010)
  %38 = fcmp ogt float %27, %37, !dbg !4012
  %39 = select i1 %38, float %27, float %37, !dbg !4013
    #dbg_value(float %39, !3867, !DIExpression(), !3971)
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4014
  %41 = load float, ptr %40, align 4, !dbg !4014
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !4015
  %43 = load float, ptr %42, align 4, !dbg !4015
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !4016
  %45 = load float, ptr %44, align 4, !dbg !4016
    #dbg_value(float %43, !214, !DIExpression(), !4017)
    #dbg_value(float %45, !219, !DIExpression(), !4017)
  %46 = fcmp olt float %43, %45, !dbg !4019
  %47 = select i1 %46, float %43, float %45, !dbg !4020
    #dbg_value(float %41, !214, !DIExpression(), !4021)
    #dbg_value(float %47, !219, !DIExpression(), !4021)
  %48 = fcmp olt float %41, %47, !dbg !4023
  %49 = select i1 %48, float %41, float %47, !dbg !4024
    #dbg_value(float %49, !3868, !DIExpression(), !3971)
    #dbg_value(float %43, !228, !DIExpression(), !4025)
    #dbg_value(float %45, !231, !DIExpression(), !4025)
  %50 = fcmp ogt float %43, %45, !dbg !4027
  %51 = select i1 %50, float %43, float %45, !dbg !4028
    #dbg_value(float %41, !228, !DIExpression(), !4029)
    #dbg_value(float %51, !231, !DIExpression(), !4029)
  %52 = fcmp ogt float %41, %51, !dbg !4031
  %53 = select i1 %52, float %41, float %51, !dbg !4032
    #dbg_value(float %53, !3869, !DIExpression(), !3971)
    #dbg_value(ptr %0, !205, !DIExpression(), !3974)
    #dbg_value(ptr undef, !198, !DIExpression(), !3974)
  %54 = load float, ptr %0, align 4, !dbg !4033
  %55 = load float, ptr %14, align 4, !dbg !4034
    #dbg_value(float %54, !214, !DIExpression(), !4035)
    #dbg_value(float %55, !219, !DIExpression(), !4035)
  %56 = fcmp olt float %54, %55, !dbg !4037
  %57 = select i1 %56, float %54, float %55, !dbg !4038
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4039
  %59 = load float, ptr %58, align 4, !dbg !4039
  %60 = fsub float %57, %59, !dbg !4040
    #dbg_value(float %60, !3865, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3971)
  %61 = load float, ptr %20, align 4, !dbg !4041
  %62 = load float, ptr %18, align 4, !dbg !4042
    #dbg_value(float %61, !214, !DIExpression(), !4043)
    #dbg_value(float %62, !219, !DIExpression(), !4043)
  %63 = fcmp olt float %61, %62, !dbg !4045
  %64 = select i1 %63, float %61, float %62, !dbg !4046
  %65 = fsub float %64, %59, !dbg !4047
    #dbg_value(float %65, !3865, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3971)
    #dbg_value(float %54, !228, !DIExpression(), !4048)
    #dbg_value(float %55, !231, !DIExpression(), !4048)
  %66 = fcmp ogt float %54, %55, !dbg !4050
  %67 = select i1 %66, float %54, float %55, !dbg !4051
  %68 = fadd float %59, %67, !dbg !4052
    #dbg_value(float %68, !3865, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3971)
    #dbg_value(float %61, !228, !DIExpression(), !4053)
    #dbg_value(float %62, !231, !DIExpression(), !4053)
  %69 = fcmp ogt float %61, %62, !dbg !4055
  %70 = select i1 %69, float %61, float %62, !dbg !4056
  %71 = fadd float %59, %70, !dbg !4057
    #dbg_value(float %71, !3865, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3971)
  %72 = fcmp ult float %35, %68, !dbg !4058
  %73 = fcmp ugt float %39, %60
  %74 = select i1 %72, i1 %73, i1 false, !dbg !4060
  %75 = fcmp ult float %49, %71
  %76 = select i1 %74, i1 %75, i1 false, !dbg !4060
  %77 = fcmp ugt float %53, %65
  %78 = select i1 %76, i1 %77, i1 false, !dbg !4060
  br i1 %78, label %79, label %789, !dbg !4060

79:                                               ; preds = %5
    #dbg_value(float 0.000000e+00, !3870, !DIExpression(), !3971)
    #dbg_value(i32 0, !3885, !DIExpression(), !3971)
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %83, !dbg !4061

83:                                               ; preds = %79, %155
  %84 = phi i64 [ 0, %79 ], [ %158, %155 ]
  %85 = phi float [ 0.000000e+00, %79 ], [ %157, %155 ]
    #dbg_value(float %85, !3870, !DIExpression(), !3971)
    #dbg_value(i64 %84, !3885, !DIExpression(), !3971)
  %86 = mul nuw nsw i64 %84, 48, !dbg !4062
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 %86, !dbg !4062
    #dbg_value(ptr %87, !3895, !DIExpression(), !4063)
  %88 = load float, ptr %87, align 4, !dbg !4064
    #dbg_value(float %88, !264, !DIExpression(), !4066)
  %89 = tail call i32 @__fpclassifyf(float noundef %88) #14, !dbg !4068
  %90 = and i32 %89, 256, !dbg !4069
  %91 = icmp eq i32 %90, 0, !dbg !4070
  br i1 %91, label %92, label %789, !dbg !4071

92:                                               ; preds = %83
  %93 = tail call float @fabsf(float noundef %88) #14, !dbg !4072
  %94 = fcmp uge float %93, 1.000000e+06, !dbg !4073
  br i1 %94, label %789, label %95, !dbg !4074

95:                                               ; preds = %92
  %96 = getelementptr inbounds nuw i8, ptr %87, i64 4, !dbg !4075
  %97 = load float, ptr %96, align 4, !dbg !4075
    #dbg_value(float %97, !264, !DIExpression(), !4076)
  %98 = tail call i32 @__fpclassifyf(float noundef %97) #14, !dbg !4078
  %99 = and i32 %98, 256, !dbg !4079
  %100 = icmp eq i32 %99, 0, !dbg !4080
  br i1 %100, label %101, label %789, !dbg !4081

101:                                              ; preds = %95
  %102 = tail call float @fabsf(float noundef %97) #14, !dbg !4082
  %103 = fcmp uge float %102, 1.000000e+06, !dbg !4083
  br i1 %103, label %789, label %104, !dbg !4084

104:                                              ; preds = %101
  %105 = getelementptr inbounds nuw i8, ptr %87, i64 8, !dbg !4085
  %106 = load float, ptr %105, align 4, !dbg !4085
    #dbg_value(float %106, !264, !DIExpression(), !4086)
  %107 = tail call i32 @__fpclassifyf(float noundef %106) #14, !dbg !4088
  %108 = and i32 %107, 256, !dbg !4089
  %109 = icmp eq i32 %108, 0, !dbg !4090
  br i1 %109, label %110, label %789, !dbg !4091

110:                                              ; preds = %104
  %111 = tail call float @fabsf(float noundef %106) #14, !dbg !4092
  %112 = fcmp uge float %111, 1.000000e+06, !dbg !4093
  br i1 %112, label %789, label %113, !dbg !4094

113:                                              ; preds = %110
  %114 = load float, ptr %87, align 4, !dbg !4095
  %115 = load float, ptr %96, align 4, !dbg !4096
  %116 = load float, ptr %105, align 4, !dbg !4097
    #dbg_value(ptr %0, !4098, !DIExpression(), !4109)
    #dbg_value(float %114, !4103, !DIExpression(), !4109)
    #dbg_value(float %115, !4104, !DIExpression(), !4109)
    #dbg_value(float %116, !4105, !DIExpression(), !4109)
  %117 = load float, ptr %80, align 4, !dbg !4111
  %118 = load float, ptr %81, align 4, !dbg !4112
  %119 = load float, ptr %0, align 4, !dbg !4113
  %120 = fsub float %114, %119, !dbg !4114
  %121 = fmul float %118, %120, !dbg !4115
  %122 = fadd float %117, %121, !dbg !4116
  %123 = load float, ptr %82, align 4, !dbg !4117
  %124 = load float, ptr %20, align 4, !dbg !4118
  %125 = fsub float %116, %124, !dbg !4119
  %126 = fmul float %123, %125, !dbg !4120
  %127 = fadd float %122, %126, !dbg !4121
  %128 = fsub float %115, %127, !dbg !4122
    #dbg_value(float %128, !4106, !DIExpression(), !4109)
  %129 = load float, ptr %58, align 4, !dbg !4123
  %130 = fmul float %129, 0x3FD6666660000000, !dbg !4124
  %131 = fadd float %130, 3.000000e+00, !dbg !4125
    #dbg_value(float %131, !4107, !DIExpression(), !4109)
  %132 = fmul float %129, 0x3FE3333320000000, !dbg !4126
  %133 = fadd float %132, 3.000000e+00, !dbg !4127
    #dbg_value(float %133, !4108, !DIExpression(), !4109)
  %134 = fneg float %131, !dbg !4128
  %135 = fcmp olt float %128, %134, !dbg !4130
  br i1 %135, label %136, label %145, !dbg !4131

136:                                              ; preds = %113
  %137 = fneg float %128, !dbg !4132
  %138 = fsub float %137, %131, !dbg !4133
  %139 = fdiv float %138, %131, !dbg !4134
  %140 = fsub float 1.000000e+00, %139, !dbg !4135
    #dbg_value(float %140, !1176, !DIExpression(), !4136)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !4136)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !4136)
  %141 = fcmp olt float %140, 0.000000e+00, !dbg !4138
  %142 = fcmp ogt float %140, 1.000000e+00, !dbg !4139
  %143 = select i1 %142, float 1.000000e+00, float %140, !dbg !4139
  %144 = select i1 %141, float 0.000000e+00, float %143, !dbg !4139
  br label %155, !dbg !4140

145:                                              ; preds = %113
  %146 = fcmp ogt float %128, %133, !dbg !4141
  br i1 %146, label %147, label %155, !dbg !4143

147:                                              ; preds = %145
  %148 = fsub float %128, %133, !dbg !4144
  %149 = fdiv float %148, %133, !dbg !4145
  %150 = fsub float 1.000000e+00, %149, !dbg !4146
    #dbg_value(float %150, !1176, !DIExpression(), !4147)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !4147)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !4147)
  %151 = fcmp olt float %150, 0.000000e+00, !dbg !4149
  %152 = fcmp ogt float %150, 1.000000e+00, !dbg !4150
  %153 = select i1 %152, float 1.000000e+00, float %150, !dbg !4150
  %154 = select i1 %151, float 0.000000e+00, float %153, !dbg !4150
  br label %155, !dbg !4151

155:                                              ; preds = %136, %145, %147
  %156 = phi float [ %144, %136 ], [ %154, %147 ], [ 1.000000e+00, %145 ], !dbg !4109
  %157 = fadd float %85, %156, !dbg !4152
    #dbg_value(float %157, !3870, !DIExpression(), !3971)
  %158 = add nuw nsw i64 %84, 1, !dbg !4153
    #dbg_value(i64 %158, !3885, !DIExpression(), !3971)
  %159 = icmp eq i64 %158, 3, !dbg !4154
  br i1 %159, label %160, label %83, !dbg !4155, !llvm.loop !4156

160:                                              ; preds = %155
  %161 = fcmp ugt float %157, 0.000000e+00, !dbg !4159
  br i1 %161, label %207, label %162, !dbg !4160

162:                                              ; preds = %160
  %163 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4161
  %164 = load float, ptr %163, align 4, !dbg !4161
  %165 = load float, ptr %1, align 4, !dbg !4162
  %166 = fsub float %165, %119, !dbg !4163
  %167 = fmul float %118, %166, !dbg !4164
  %168 = fadd float %117, %167, !dbg !4165
  %169 = load float, ptr %40, align 4, !dbg !4166
  %170 = fsub float %169, %124, !dbg !4167
  %171 = fmul float %123, %170, !dbg !4168
  %172 = fadd float %168, %171, !dbg !4169
  %173 = fsub float %164, %172, !dbg !4170
    #dbg_value(float %173, !3899, !DIExpression(), !4171)
  %174 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !4172
  %175 = load float, ptr %174, align 4, !dbg !4172
  %176 = load float, ptr %28, align 4, !dbg !4173
  %177 = fsub float %176, %119, !dbg !4174
  %178 = fmul float %118, %177, !dbg !4175
  %179 = fadd float %117, %178, !dbg !4176
  %180 = load float, ptr %42, align 4, !dbg !4177
  %181 = fsub float %180, %124, !dbg !4178
  %182 = fmul float %123, %181, !dbg !4179
  %183 = fadd float %179, %182, !dbg !4180
  %184 = fsub float %175, %183, !dbg !4181
    #dbg_value(float %184, !3902, !DIExpression(), !4171)
  %185 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !4182
  %186 = load float, ptr %185, align 4, !dbg !4182
  %187 = load float, ptr %30, align 4, !dbg !4183
  %188 = fsub float %187, %119, !dbg !4184
  %189 = fmul float %118, %188, !dbg !4185
  %190 = fadd float %117, %189, !dbg !4186
  %191 = load float, ptr %44, align 4, !dbg !4187
  %192 = fsub float %191, %124, !dbg !4188
  %193 = fmul float %123, %192, !dbg !4189
  %194 = fadd float %190, %193, !dbg !4190
  %195 = fsub float %186, %194, !dbg !4191
    #dbg_value(float %195, !3903, !DIExpression(), !4171)
  %196 = fcmp olt float %173, 0.000000e+00, !dbg !4192
  %197 = fcmp olt float %184, 0.000000e+00
  %198 = select i1 %196, i1 %197, i1 false, !dbg !4194
  %199 = fcmp olt float %195, 0.000000e+00
  %200 = select i1 %198, i1 %199, i1 false, !dbg !4194
  br i1 %200, label %789, label %201, !dbg !4194

201:                                              ; preds = %162
  %202 = fcmp ogt float %173, 0.000000e+00, !dbg !4195
  %203 = fcmp ogt float %184, 0.000000e+00
  %204 = select i1 %202, i1 %203, i1 false, !dbg !4196
  %205 = fcmp ogt float %195, 0.000000e+00
  %206 = select i1 %204, i1 %205, i1 false, !dbg !4196
  br i1 %206, label %789, label %207, !dbg !4196

207:                                              ; preds = %201, %160
  %208 = fcmp ogt float %26, 0x3F9EB851E0000000, !dbg !4197
  %209 = fdiv float %17, %26, !dbg !4199
  %210 = fdiv float %22, %26, !dbg !4199
  %211 = select i1 %208, float %26, float 0.000000e+00, !dbg !4199
  %212 = select i1 %208, float %210, float 0.000000e+00, !dbg !4199
  %213 = select i1 %208, float %209, float 1.000000e+00, !dbg !4199
    #dbg_value(float %213, !3871, !DIExpression(), !3971)
    #dbg_value(float %212, !3872, !DIExpression(), !3971)
    #dbg_value(float %211, !3873, !DIExpression(), !3971)
    #dbg_value(float %257, !3874, !DIExpression(), !3971)
    #dbg_value(float %213, !3875, !DIExpression(), !3971)
  %214 = fmul float %213, %119, !dbg !4200
  %215 = fmul float %212, %124, !dbg !4201
  %216 = fadd float %214, %215, !dbg !4202
    #dbg_value(float %216, !3876, !DIExpression(), !3971)
  %217 = fmul float %213, %124, !dbg !4203
  %218 = fmul float %212, %119, !dbg !4204
  %219 = fsub float %217, %218, !dbg !4204
    #dbg_value(float %219, !3877, !DIExpression(), !3971)
  %220 = fsub float %216, %129, !dbg !4205
  store float %220, ptr %9, align 16, !dbg !4206, !DIAssignID !4207
    #dbg_assign(float %220, !3878, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4207, ptr %9, !DIExpression(), !3971)
  %221 = fadd float %211, %216, !dbg !4208
  %222 = fadd float %129, %221, !dbg !4209
  %223 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !4210
  store float %222, ptr %223, align 4, !dbg !4211, !DIAssignID !4212
    #dbg_assign(float %222, !3878, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4212, ptr %223, !DIExpression(), !3971)
  %224 = fsub float %219, %129, !dbg !4213
  %225 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !4214
  store float %224, ptr %225, align 8, !dbg !4215, !DIAssignID !4216
    #dbg_assign(float %224, !3878, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4216, ptr %225, !DIExpression(), !3971)
  %226 = fadd float %129, %219, !dbg !4217
  %227 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !4218
  store float %226, ptr %227, align 4, !dbg !4219, !DIAssignID !4220
    #dbg_assign(float %226, !3878, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4220, ptr %227, !DIExpression(), !3971)
    #dbg_value(ptr %6, !4221, !DIExpression(), !4231)
    #dbg_value(ptr %1, !4226, !DIExpression(), !4231)
    #dbg_value(ptr %6, !4228, !DIExpression(), !4231)
    #dbg_value(ptr %1, !4230, !DIExpression(), !4231)
    #dbg_value(i32 144, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  br label %228, !dbg !4233

228:                                              ; preds = %228, %207
  %229 = phi ptr [ %1, %207 ], [ %252, %228 ]
  %230 = phi i64 [ 0, %207 ], [ %254, %228 ]
  %231 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !4234
    #dbg_value(ptr %229, !4230, !DIExpression(), !4231)
    #dbg_value(ptr %231, !4228, !DIExpression(), !4231)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %232 = getelementptr inbounds nuw i8, ptr %229, i64 1, !dbg !4234
    #dbg_value(ptr %232, !4230, !DIExpression(), !4231)
  %233 = load i8, ptr %229, align 1, !dbg !4235
    #dbg_value(!DIArgList(ptr %6, i64 %230), !4228, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_or, DW_OP_plus, DW_OP_stack_value), !4231)
  store i8 %233, ptr %231, align 2, !dbg !4236
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %234 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !4237
  %235 = getelementptr inbounds nuw i8, ptr %234, i64 1, !dbg !4237
    #dbg_value(ptr %235, !4228, !DIExpression(), !4231)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %236 = getelementptr inbounds nuw i8, ptr %229, i64 2, !dbg !4237
    #dbg_value(ptr %236, !4230, !DIExpression(), !4231)
  %237 = load i8, ptr %232, align 1, !dbg !4238
    #dbg_value(!DIArgList(ptr %6, i64 %230), !4228, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 2, DW_OP_plus, DW_OP_stack_value), !4231)
  store i8 %237, ptr %235, align 1, !dbg !4239
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %238 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !4240
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 2, !dbg !4240
    #dbg_value(ptr %239, !4228, !DIExpression(), !4231)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %240 = getelementptr inbounds nuw i8, ptr %229, i64 3, !dbg !4240
    #dbg_value(ptr %240, !4230, !DIExpression(), !4231)
  %241 = load i8, ptr %236, align 1, !dbg !4241
    #dbg_value(!DIArgList(ptr %6, i64 %230), !4228, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 3, DW_OP_plus, DW_OP_stack_value), !4231)
  store i8 %241, ptr %239, align 2, !dbg !4242
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %242 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !4243
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 3, !dbg !4243
    #dbg_value(ptr %243, !4228, !DIExpression(), !4231)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %244 = getelementptr inbounds nuw i8, ptr %229, i64 4, !dbg !4243
    #dbg_value(ptr %244, !4230, !DIExpression(), !4231)
  %245 = load i8, ptr %240, align 1, !dbg !4244
    #dbg_value(!DIArgList(ptr %6, i64 %230), !4228, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 4, DW_OP_plus, DW_OP_stack_value), !4231)
  store i8 %245, ptr %243, align 1, !dbg !4245
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %246 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !4246
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 4, !dbg !4246
    #dbg_value(ptr %247, !4228, !DIExpression(), !4231)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %248 = getelementptr inbounds nuw i8, ptr %229, i64 5, !dbg !4246
    #dbg_value(ptr %248, !4230, !DIExpression(), !4231)
  %249 = load i8, ptr %244, align 1, !dbg !4247
  %250 = add nuw nsw i64 %230, 5, !dbg !4248
    #dbg_value(!DIArgList(ptr %6, i64 %250), !4228, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !4231)
  store i8 %249, ptr %247, align 2, !dbg !4249
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %251 = getelementptr inbounds nuw i8, ptr %6, i64 %250, !dbg !4250
    #dbg_value(ptr %251, !4228, !DIExpression(), !4231)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %252 = getelementptr inbounds nuw i8, ptr %229, i64 6, !dbg !4250
    #dbg_value(ptr %252, !4230, !DIExpression(), !4231)
  %253 = load i8, ptr %248, align 1, !dbg !4251
  %254 = add nuw nsw i64 %230, 6, !dbg !4252
    #dbg_value(!DIArgList(ptr %6, i64 %254), !4228, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !4231)
  store i8 %253, ptr %251, align 1, !dbg !4253
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4231)
  %255 = icmp eq i64 %250, 143, !dbg !4254
  br i1 %255, label %256, label %228, !dbg !4255, !llvm.loop !4256

256:                                              ; preds = %228
  %257 = fneg float %212, !dbg !4259
  br label %258, !dbg !4260

258:                                              ; preds = %256, %328
  %259 = phi i64 [ 0, %256 ], [ %329, %328 ]
  %260 = phi i32 [ 3, %256 ], [ %274, %328 ]
    #dbg_value(i64 %259, !3887, !DIExpression(), !3971)
    #dbg_value(i32 %260, !3888, !DIExpression(), !3971)
  %261 = icmp samesign ult i64 %259, 2, !dbg !4261
  %262 = select i1 %261, float %213, float %257, !dbg !4262
    #dbg_value(float %262, !3904, !DIExpression(), !4263)
  %263 = select i1 %261, float %212, float %213, !dbg !4264
    #dbg_value(float %263, !3908, !DIExpression(), !4263)
  %264 = and i64 %259, 1, !dbg !4265
  %265 = icmp eq i64 %264, 0, !dbg !4265
  %266 = select i1 %265, i32 -1, i32 1, !dbg !4266
  %267 = select i1 %265, i32 1, i32 -1, !dbg !4266
    #dbg_value(i32 %267, !3909, !DIExpression(), !4263)
  %268 = getelementptr inbounds nuw float, ptr %9, i64 %259, !dbg !4267
  %269 = load float, ptr %268, align 4, !dbg !4267
  %270 = call fastcc i32 @td_clip(ptr noundef %7, ptr noundef %6, i32 noundef %260, float noundef %262, float noundef %263, float noundef %269, i32 noundef %266) #15, !dbg !4268
    #dbg_value(i32 %270, !3910, !DIExpression(), !4263)
  %271 = icmp sgt i32 %270, 2, !dbg !4269
  br i1 %271, label %272, label %273, !dbg !4271

272:                                              ; preds = %258
  call fastcc void @td_fan(ptr noundef %7, i32 noundef %270, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef %2, ptr noundef %3, ptr noundef %4) #15, !dbg !4272
  br label %273, !dbg !4272

273:                                              ; preds = %272, %258
  %274 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %6, i32 noundef %260, float noundef %262, float noundef %263, float noundef %269, i32 noundef %267) #15, !dbg !4273
    #dbg_value(i32 %274, !3910, !DIExpression(), !4263)
    #dbg_value(ptr %6, !4221, !DIExpression(), !4274)
    #dbg_value(ptr %8, !4226, !DIExpression(), !4274)
    #dbg_value(ptr %6, !4228, !DIExpression(), !4274)
    #dbg_value(ptr %8, !4230, !DIExpression(), !4274)
    #dbg_value(i32 %274, !4227, !DIExpression(DW_OP_constu, 48, DW_OP_mul, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4274)
  %275 = icmp sgt i32 %274, 0, !dbg !4276
  br i1 %275, label %276, label %789, !dbg !4277

276:                                              ; preds = %273
  %277 = mul i32 %274, 48, !dbg !4278
    #dbg_value(i32 %277, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4274)
  %278 = icmp ne i32 %277, 0, !dbg !4279
  %279 = sext i1 %278 to i32, !dbg !4279
  %280 = add i32 %277, %279, !dbg !4279
  %281 = zext i32 %280 to i64, !dbg !4279
  %282 = getelementptr i8, ptr %8, i64 %281, !dbg !4279
  %283 = add nuw nsw i64 %281, 1, !dbg !4279
  %284 = and i64 %283, 7, !dbg !4279
  %285 = and i64 %281, 7, !dbg !4279
  %286 = icmp eq i64 %285, 7, !dbg !4279
  br i1 %286, label %296, label %287, !dbg !4279

287:                                              ; preds = %276, %287
  %288 = phi ptr [ %291, %287 ], [ %8, %276 ]
  %289 = phi ptr [ %293, %287 ], [ %6, %276 ]
  %290 = phi i64 [ %294, %287 ], [ 0, %276 ]
    #dbg_value(ptr %288, !4230, !DIExpression(), !4274)
    #dbg_value(ptr %289, !4228, !DIExpression(), !4274)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4274)
  %291 = getelementptr inbounds nuw i8, ptr %288, i64 1, !dbg !4280
    #dbg_value(ptr %291, !4230, !DIExpression(), !4274)
  %292 = load i8, ptr %288, align 1, !dbg !4281
  %293 = getelementptr inbounds nuw i8, ptr %289, i64 1, !dbg !4282
    #dbg_value(ptr %293, !4228, !DIExpression(), !4274)
  store i8 %292, ptr %289, align 1, !dbg !4283
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4274)
  %294 = add i64 %290, 1, !dbg !4284
  %295 = icmp eq i64 %294, %284, !dbg !4284
  br i1 %295, label %296, label %287, !dbg !4284, !llvm.loop !4285

296:                                              ; preds = %287, %276
  %297 = phi ptr [ %8, %276 ], [ %291, %287 ]
  %298 = phi ptr [ %6, %276 ], [ %293, %287 ]
  %299 = icmp ult i32 %280, 7, !dbg !4279
  br i1 %299, label %328, label %300, !dbg !4279

300:                                              ; preds = %296, %300
  %301 = phi ptr [ %324, %300 ], [ %297, %296 ]
  %302 = phi ptr [ %326, %300 ], [ %298, %296 ]
    #dbg_value(ptr %301, !4230, !DIExpression(), !4274)
    #dbg_value(ptr %302, !4228, !DIExpression(), !4274)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4274)
  %303 = getelementptr inbounds nuw i8, ptr %301, i64 1, !dbg !4286
    #dbg_value(ptr %303, !4230, !DIExpression(), !4274)
  %304 = load i8, ptr %301, align 1, !dbg !4287
  %305 = getelementptr inbounds nuw i8, ptr %302, i64 1, !dbg !4288
    #dbg_value(ptr %305, !4228, !DIExpression(), !4274)
  store i8 %304, ptr %302, align 1, !dbg !4289
  %306 = getelementptr inbounds nuw i8, ptr %301, i64 2, !dbg !4290
    #dbg_value(ptr %306, !4230, !DIExpression(), !4274)
  %307 = load i8, ptr %303, align 1, !dbg !4291
  %308 = getelementptr inbounds nuw i8, ptr %302, i64 2, !dbg !4292
    #dbg_value(ptr %308, !4228, !DIExpression(), !4274)
  store i8 %307, ptr %305, align 1, !dbg !4293
  %309 = getelementptr inbounds nuw i8, ptr %301, i64 3, !dbg !4294
    #dbg_value(ptr %309, !4230, !DIExpression(), !4274)
  %310 = load i8, ptr %306, align 1, !dbg !4295
  %311 = getelementptr inbounds nuw i8, ptr %302, i64 3, !dbg !4296
    #dbg_value(ptr %311, !4228, !DIExpression(), !4274)
  store i8 %310, ptr %308, align 1, !dbg !4297
  %312 = getelementptr inbounds nuw i8, ptr %301, i64 4, !dbg !4298
    #dbg_value(ptr %312, !4230, !DIExpression(), !4274)
  %313 = load i8, ptr %309, align 1, !dbg !4299
  %314 = getelementptr inbounds nuw i8, ptr %302, i64 4, !dbg !4300
    #dbg_value(ptr %314, !4228, !DIExpression(), !4274)
  store i8 %313, ptr %311, align 1, !dbg !4301
  %315 = getelementptr inbounds nuw i8, ptr %301, i64 5, !dbg !4302
    #dbg_value(ptr %315, !4230, !DIExpression(), !4274)
  %316 = load i8, ptr %312, align 1, !dbg !4303
  %317 = getelementptr inbounds nuw i8, ptr %302, i64 5, !dbg !4304
    #dbg_value(ptr %317, !4228, !DIExpression(), !4274)
  store i8 %316, ptr %314, align 1, !dbg !4305
  %318 = getelementptr inbounds nuw i8, ptr %301, i64 6, !dbg !4306
    #dbg_value(ptr %318, !4230, !DIExpression(), !4274)
  %319 = load i8, ptr %315, align 1, !dbg !4307
  %320 = getelementptr inbounds nuw i8, ptr %302, i64 6, !dbg !4308
    #dbg_value(ptr %320, !4228, !DIExpression(), !4274)
  store i8 %319, ptr %317, align 1, !dbg !4309
  %321 = getelementptr inbounds nuw i8, ptr %301, i64 7, !dbg !4310
    #dbg_value(ptr %321, !4230, !DIExpression(), !4274)
  %322 = load i8, ptr %318, align 1, !dbg !4311
  %323 = getelementptr inbounds nuw i8, ptr %302, i64 7, !dbg !4312
    #dbg_value(ptr %323, !4228, !DIExpression(), !4274)
  store i8 %322, ptr %320, align 1, !dbg !4313
  %324 = getelementptr inbounds nuw i8, ptr %301, i64 8, !dbg !4314
    #dbg_value(ptr %324, !4230, !DIExpression(), !4274)
  %325 = load i8, ptr %321, align 1, !dbg !4315
  %326 = getelementptr inbounds nuw i8, ptr %302, i64 8, !dbg !4316
    #dbg_value(ptr %326, !4228, !DIExpression(), !4274)
  store i8 %325, ptr %323, align 1, !dbg !4317
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4274)
  %327 = icmp eq ptr %321, %282, !dbg !4318
  br i1 %327, label %328, label %300, !dbg !4319, !llvm.loop !4320

328:                                              ; preds = %300, %296
    #dbg_value(i32 %274, !3888, !DIExpression(), !3971)
  %329 = add nuw nsw i64 %259, 1, !dbg !4322
    #dbg_value(i64 %329, !3887, !DIExpression(), !3971)
  %330 = icmp samesign ult i64 %259, 3, !dbg !4323
  %331 = icmp samesign ugt i32 %274, 2, !dbg !4324
  %332 = and i1 %331, %330, !dbg !4324
  br i1 %332, label %258, label %333, !dbg !4325, !llvm.loop !4326

333:                                              ; preds = %328
  %334 = icmp samesign ult i32 %274, 3, !dbg !4328
  br i1 %334, label %789, label %335, !dbg !4330

335:                                              ; preds = %333
  %336 = load float, ptr %58, align 4, !dbg !4331
  %337 = fdiv float %336, 4.500000e+00, !dbg !4332
  %338 = tail call float @ceilf(float noundef %337) #14, !dbg !4333
  %339 = fptosi float %338 to i32, !dbg !4334
    #dbg_value(i32 %339, !3890, !DIExpression(), !3971)
  %340 = tail call i32 @llvm.smax.i32(i32 %339, i32 8), !dbg !4335
    #dbg_value(i32 %340, !3890, !DIExpression(), !3971)
  %341 = tail call i32 @llvm.umin.i32(i32 %340, i32 16), !dbg !4337
    #dbg_value(i32 %341, !3890, !DIExpression(), !3971)
  %342 = load float, ptr %58, align 4, !dbg !4339
  %343 = fmul float %342, 2.000000e+00, !dbg !4340
  %344 = fadd float %211, %343, !dbg !4341
  %345 = uitofp nneg i32 %341 to float, !dbg !4342
  %346 = fdiv float %343, %345, !dbg !4343
  %347 = fdiv float %344, %346, !dbg !4344
  %348 = tail call float @ceilf(float noundef %347) #14, !dbg !4345
    #dbg_value(i32 %389, !3889, !DIExpression(), !3971)
  %349 = load float, ptr %58, align 4, !dbg !4346
    #dbg_value(float %393, !3879, !DIExpression(), !3971)
    #dbg_value(float %394, !3880, !DIExpression(), !3971)
  %350 = load float, ptr %6, align 16, !dbg !4347
  %351 = fmul float %213, %350, !dbg !4348
  %352 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !4349
  %353 = load float, ptr %352, align 8, !dbg !4349
  %354 = fmul float %212, %353, !dbg !4350
  %355 = fadd float %351, %354, !dbg !4351
    #dbg_value(float %355, !3882, !DIExpression(), !3971)
    #dbg_value(float %355, !3881, !DIExpression(), !3971)
  %356 = fmul float %213, %353, !dbg !4352
  %357 = fmul float %212, %350, !dbg !4353
  %358 = fsub float %356, %357, !dbg !4353
    #dbg_value(float %358, !3884, !DIExpression(), !3971)
    #dbg_value(float %358, !3883, !DIExpression(), !3971)
    #dbg_value(i32 1, !3885, !DIExpression(), !3971)
  %359 = zext nneg i32 %274 to i64, !dbg !4354
  br label %360, !dbg !4355

360:                                              ; preds = %335, %360
  %361 = phi i64 [ 1, %335 ], [ %384, %360 ]
  %362 = phi float [ %355, %335 ], [ %377, %360 ]
  %363 = phi float [ %355, %335 ], [ %379, %360 ]
  %364 = phi float [ %358, %335 ], [ %381, %360 ]
  %365 = phi float [ %358, %335 ], [ %383, %360 ]
    #dbg_value(float %362, !3881, !DIExpression(), !3971)
    #dbg_value(float %363, !3882, !DIExpression(), !3971)
    #dbg_value(float %364, !3883, !DIExpression(), !3971)
    #dbg_value(float %365, !3884, !DIExpression(), !3971)
    #dbg_value(i64 %361, !3885, !DIExpression(), !3971)
  %366 = getelementptr inbounds nuw [12 x float], ptr %6, i64 %361, !dbg !4356
  %367 = load float, ptr %366, align 16, !dbg !4356
  %368 = fmul float %213, %367, !dbg !4357
  %369 = getelementptr inbounds nuw i8, ptr %366, i64 8, !dbg !4358
  %370 = load float, ptr %369, align 8, !dbg !4358
  %371 = fmul float %212, %370, !dbg !4359
  %372 = fadd float %368, %371, !dbg !4360
    #dbg_value(float %372, !3911, !DIExpression(), !4361)
  %373 = fmul float %213, %370, !dbg !4362
  %374 = fmul float %212, %367, !dbg !4363
  %375 = fsub float %373, %374, !dbg !4363
    #dbg_value(float %375, !3915, !DIExpression(), !4361)
    #dbg_value(float %362, !214, !DIExpression(), !4364)
    #dbg_value(float %372, !219, !DIExpression(), !4364)
  %376 = fcmp olt float %362, %372, !dbg !4366
  %377 = select i1 %376, float %362, float %372, !dbg !4367
    #dbg_value(float %377, !3881, !DIExpression(), !3971)
    #dbg_value(float %363, !228, !DIExpression(), !4368)
    #dbg_value(float %372, !231, !DIExpression(), !4368)
  %378 = fcmp ogt float %363, %372, !dbg !4370
  %379 = select i1 %378, float %363, float %372, !dbg !4371
    #dbg_value(float %379, !3882, !DIExpression(), !3971)
    #dbg_value(float %364, !214, !DIExpression(), !4372)
    #dbg_value(float %375, !219, !DIExpression(), !4372)
  %380 = fcmp olt float %364, %375, !dbg !4374
  %381 = select i1 %380, float %364, float %375, !dbg !4375
    #dbg_value(float %381, !3883, !DIExpression(), !3971)
    #dbg_value(float %365, !228, !DIExpression(), !4376)
    #dbg_value(float %375, !231, !DIExpression(), !4376)
  %382 = fcmp ogt float %365, %375, !dbg !4378
  %383 = select i1 %382, float %365, float %375, !dbg !4379
    #dbg_value(float %383, !3884, !DIExpression(), !3971)
  %384 = add nuw nsw i64 %361, 1, !dbg !4380
    #dbg_value(i64 %384, !3885, !DIExpression(), !3971)
  %385 = icmp eq i64 %384, %359, !dbg !4354
  br i1 %385, label %386, label %360, !dbg !4381, !llvm.loop !4382

386:                                              ; preds = %360
  %387 = fptosi float %348 to i32, !dbg !4385
  %388 = tail call i32 @llvm.smax.i32(i32 %341, i32 %387), !dbg !4386
  %389 = tail call i32 @llvm.umin.i32(i32 %388, i32 48), !dbg !4388
  %390 = fmul float %349, 2.000000e+00, !dbg !4390
  %391 = fadd float %211, %390, !dbg !4391
  %392 = uitofp nneg i32 %389 to float, !dbg !4392
  %393 = fdiv float %391, %392, !dbg !4393
  %394 = fdiv float %390, %345, !dbg !4394
  %395 = fsub float %377, %220, !dbg !4395
  %396 = fdiv float %395, %393, !dbg !4396
  %397 = tail call float @floorf(float noundef %396) #14, !dbg !4397
  %398 = fptosi float %397 to i32, !dbg !4398
    #dbg_value(i32 %398, !3891, !DIExpression(), !3971)
  %399 = fsub float %379, %220, !dbg !4399
  %400 = fdiv float %399, %393, !dbg !4400
  %401 = tail call float @floorf(float noundef %400) #14, !dbg !4401
  %402 = fptosi float %401 to i32, !dbg !4402
    #dbg_value(i32 %402, !3892, !DIExpression(), !3971)
  %403 = fsub float %381, %224, !dbg !4403
  %404 = fdiv float %403, %394, !dbg !4404
  %405 = tail call float @floorf(float noundef %404) #14, !dbg !4405
  %406 = fptosi float %405 to i32, !dbg !4406
    #dbg_value(i32 %406, !3893, !DIExpression(), !3971)
  %407 = fsub float %383, %224, !dbg !4407
  %408 = fdiv float %407, %394, !dbg !4408
  %409 = tail call float @floorf(float noundef %408) #14, !dbg !4409
  %410 = fptosi float %409 to i32, !dbg !4410
    #dbg_value(i32 %410, !3894, !DIExpression(), !3971)
  %411 = tail call i32 @llvm.smax.i32(i32 %398, i32 0), !dbg !4411
    #dbg_value(i32 %411, !3891, !DIExpression(), !3971)
  %412 = tail call i32 @llvm.smax.i32(i32 %406, i32 0), !dbg !4413
    #dbg_value(i32 %412, !3893, !DIExpression(), !3971)
  %413 = add nsw i32 %389, -1, !dbg !4415
  %414 = tail call i32 @llvm.smin.i32(i32 %402, i32 %413), !dbg !4417
    #dbg_value(i32 %414, !3892, !DIExpression(), !3971)
  %415 = add nsw i32 %341, -1, !dbg !4418
  %416 = tail call i32 @llvm.smin.i32(i32 %410, i32 %415), !dbg !4420
    #dbg_value(i32 %416, !3894, !DIExpression(), !3971)
  %417 = icmp eq ptr %2, null, !dbg !4421
  br i1 %417, label %513, label %418, !dbg !4422

418:                                              ; preds = %386
    #dbg_value(i32 0, !3922, !DIExpression(), !4423)
    #dbg_value(float 0xC6293E5920000000, !3921, !DIExpression(), !4423)
    #dbg_value(float 0x46293E5920000000, !3920, !DIExpression(), !4423)
    #dbg_value(float 0xC6293E5920000000, !3919, !DIExpression(), !4423)
    #dbg_value(float 0x46293E5920000000, !3916, !DIExpression(), !4423)
  %419 = load float, ptr %2, align 4, !dbg !4424
    #dbg_value(float %419, !3923, !DIExpression(), !4425)
  %420 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4426
  %421 = load float, ptr %420, align 4, !dbg !4427
    #dbg_value(float %421, !3927, !DIExpression(), !4425)
  %422 = fmul float %213, %419, !dbg !4428
  %423 = fmul float %212, %421, !dbg !4429
  %424 = fadd float %422, %423, !dbg !4430
    #dbg_value(float %424, !3928, !DIExpression(), !4425)
  %425 = fmul float %213, %421, !dbg !4431
  %426 = fmul float %212, %419, !dbg !4432
  %427 = fsub float %425, %426, !dbg !4432
    #dbg_value(float %427, !3929, !DIExpression(), !4425)
    #dbg_value(float 0x46293E5920000000, !214, !DIExpression(), !4433)
    #dbg_value(float %424, !219, !DIExpression(), !4433)
  %428 = fcmp ogt float %424, 0x46293E5920000000, !dbg !4435
  %429 = select i1 %428, float 0x46293E5920000000, float %424, !dbg !4436
    #dbg_value(float %429, !3916, !DIExpression(), !4423)
    #dbg_value(float 0xC6293E5920000000, !228, !DIExpression(), !4437)
    #dbg_value(float %424, !231, !DIExpression(), !4437)
  %430 = fcmp olt float %424, 0xC6293E5920000000, !dbg !4439
  %431 = select i1 %430, float 0xC6293E5920000000, float %424, !dbg !4440
    #dbg_value(float %431, !3919, !DIExpression(), !4423)
    #dbg_value(float 0x46293E5920000000, !214, !DIExpression(), !4441)
    #dbg_value(float %427, !219, !DIExpression(), !4441)
  %432 = fcmp ogt float %427, 0x46293E5920000000, !dbg !4443
  %433 = select i1 %432, float 0x46293E5920000000, float %427, !dbg !4444
    #dbg_value(float %433, !3920, !DIExpression(), !4423)
    #dbg_value(float 0xC6293E5920000000, !228, !DIExpression(), !4445)
    #dbg_value(float %427, !231, !DIExpression(), !4445)
  %434 = fcmp olt float %427, 0xC6293E5920000000, !dbg !4447
  %435 = select i1 %434, float 0xC6293E5920000000, float %427, !dbg !4448
    #dbg_value(float %435, !3921, !DIExpression(), !4423)
    #dbg_value(i32 1, !3922, !DIExpression(), !4423)
  %436 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4449
  %437 = load float, ptr %436, align 4, !dbg !4450
    #dbg_value(float %437, !3923, !DIExpression(), !4425)
  %438 = fmul float %213, %437, !dbg !4428
  %439 = fadd float %438, %423, !dbg !4451
    #dbg_value(float %439, !3928, !DIExpression(), !4425)
  %440 = fmul float %212, %437, !dbg !4452
  %441 = fsub float %425, %440, !dbg !4452
    #dbg_value(float %441, !3929, !DIExpression(), !4425)
    #dbg_value(float %429, !214, !DIExpression(), !4433)
    #dbg_value(float %439, !219, !DIExpression(), !4433)
  %442 = fcmp olt float %429, %439, !dbg !4453
  %443 = select i1 %442, float %429, float %439, !dbg !4454
    #dbg_value(float %443, !3916, !DIExpression(), !4423)
    #dbg_value(float %431, !228, !DIExpression(), !4437)
    #dbg_value(float %439, !231, !DIExpression(), !4437)
  %444 = fcmp ogt float %431, %439, !dbg !4455
  %445 = select i1 %444, float %431, float %439, !dbg !4456
    #dbg_value(float %445, !3919, !DIExpression(), !4423)
    #dbg_value(float %433, !214, !DIExpression(), !4441)
    #dbg_value(float %441, !219, !DIExpression(), !4441)
  %446 = fcmp olt float %433, %441, !dbg !4457
  %447 = select i1 %446, float %433, float %441, !dbg !4458
    #dbg_value(float %447, !3920, !DIExpression(), !4423)
    #dbg_value(float %435, !228, !DIExpression(), !4445)
    #dbg_value(float %441, !231, !DIExpression(), !4445)
  %448 = fcmp ogt float %435, %441, !dbg !4459
  %449 = select i1 %448, float %435, float %441, !dbg !4460
    #dbg_value(float %449, !3921, !DIExpression(), !4423)
    #dbg_value(i32 2, !3922, !DIExpression(), !4423)
    #dbg_value(float %419, !3923, !DIExpression(), !4425)
  %450 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !4426
  %451 = load float, ptr %450, align 4, !dbg !4461
    #dbg_value(float %451, !3927, !DIExpression(), !4425)
  %452 = fmul float %212, %451, !dbg !4429
  %453 = fadd float %422, %452, !dbg !4462
    #dbg_value(float %453, !3928, !DIExpression(), !4425)
  %454 = fmul float %213, %451, !dbg !4431
  %455 = fsub float %454, %426, !dbg !4463
    #dbg_value(float %455, !3929, !DIExpression(), !4425)
    #dbg_value(float %443, !214, !DIExpression(), !4433)
    #dbg_value(float %453, !219, !DIExpression(), !4433)
  %456 = fcmp olt float %443, %453, !dbg !4464
  %457 = select i1 %456, float %443, float %453, !dbg !4465
    #dbg_value(float %457, !3916, !DIExpression(), !4423)
    #dbg_value(float %445, !228, !DIExpression(), !4437)
    #dbg_value(float %453, !231, !DIExpression(), !4437)
  %458 = fcmp ogt float %445, %453, !dbg !4466
  %459 = select i1 %458, float %445, float %453, !dbg !4467
    #dbg_value(float %459, !3919, !DIExpression(), !4423)
    #dbg_value(float %447, !214, !DIExpression(), !4441)
    #dbg_value(float %455, !219, !DIExpression(), !4441)
  %460 = fcmp olt float %447, %455, !dbg !4468
  %461 = select i1 %460, float %447, float %455, !dbg !4469
    #dbg_value(float %461, !3920, !DIExpression(), !4423)
    #dbg_value(float %449, !228, !DIExpression(), !4445)
    #dbg_value(float %455, !231, !DIExpression(), !4445)
  %462 = fcmp ogt float %449, %455, !dbg !4470
  %463 = select i1 %462, float %449, float %455, !dbg !4471
    #dbg_value(float %463, !3921, !DIExpression(), !4423)
    #dbg_value(i32 3, !3922, !DIExpression(), !4423)
    #dbg_value(float %437, !3923, !DIExpression(), !4425)
  %464 = fadd float %438, %452, !dbg !4472
    #dbg_value(float %464, !3928, !DIExpression(), !4425)
  %465 = fsub float %454, %440, !dbg !4473
    #dbg_value(float %465, !3929, !DIExpression(), !4425)
    #dbg_value(float %457, !214, !DIExpression(), !4433)
    #dbg_value(float %464, !219, !DIExpression(), !4433)
  %466 = fcmp olt float %457, %464, !dbg !4474
  %467 = select i1 %466, float %457, float %464, !dbg !4475
    #dbg_value(float %467, !3916, !DIExpression(), !4423)
    #dbg_value(float %459, !228, !DIExpression(), !4437)
    #dbg_value(float %464, !231, !DIExpression(), !4437)
  %468 = fcmp ogt float %459, %464, !dbg !4476
  %469 = select i1 %468, float %459, float %464, !dbg !4477
    #dbg_value(float %469, !3919, !DIExpression(), !4423)
    #dbg_value(float %461, !214, !DIExpression(), !4441)
    #dbg_value(float %465, !219, !DIExpression(), !4441)
  %470 = fcmp olt float %461, %465, !dbg !4478
  %471 = select i1 %470, float %461, float %465, !dbg !4479
    #dbg_value(float %471, !3920, !DIExpression(), !4423)
    #dbg_value(float %463, !228, !DIExpression(), !4445)
    #dbg_value(float %465, !231, !DIExpression(), !4445)
  %472 = fcmp ogt float %463, %465, !dbg !4480
  %473 = select i1 %472, float %463, float %465, !dbg !4481
    #dbg_value(float %473, !3921, !DIExpression(), !4423)
    #dbg_value(i32 4, !3922, !DIExpression(), !4423)
  %474 = fsub float %220, %393, !dbg !4482
  %475 = fcmp olt float %469, %474, !dbg !4484
  %476 = fadd float %222, %393
  %477 = fcmp ogt float %467, %476
  %478 = select i1 %475, i1 true, i1 %477, !dbg !4485
  %479 = fsub float %224, %394
  %480 = fcmp olt float %473, %479
  %481 = select i1 %478, i1 true, i1 %480, !dbg !4485
  %482 = fadd float %226, %394
  %483 = fcmp ogt float %471, %482
  %484 = select i1 %481, i1 true, i1 %483, !dbg !4485
  br i1 %484, label %789, label %485, !dbg !4485

485:                                              ; preds = %418
  %486 = fsub float %467, %220, !dbg !4486
  %487 = fdiv float %486, %393, !dbg !4487
  %488 = tail call float @floorf(float noundef %487) #14, !dbg !4488
  %489 = fptosi float %488 to i32, !dbg !4489
  %490 = add nsw i32 %489, -1, !dbg !4490
    #dbg_value(i32 %490, !3922, !DIExpression(), !4423)
  %491 = tail call i32 @llvm.smax.i32(i32 %490, i32 %411), !dbg !4491
    #dbg_value(i32 %491, !3891, !DIExpression(), !3971)
  %492 = fsub float %469, %220, !dbg !4493
  %493 = fdiv float %492, %393, !dbg !4494
  %494 = tail call float @floorf(float noundef %493) #14, !dbg !4495
  %495 = fptosi float %494 to i32, !dbg !4496
  %496 = add nsw i32 %495, 1, !dbg !4497
    #dbg_value(i32 %496, !3922, !DIExpression(), !4423)
  %497 = tail call i32 @llvm.smin.i32(i32 %496, i32 %414), !dbg !4498
    #dbg_value(i32 %497, !3892, !DIExpression(), !3971)
  %498 = fsub float %471, %224, !dbg !4500
  %499 = fdiv float %498, %394, !dbg !4501
  %500 = tail call float @floorf(float noundef %499) #14, !dbg !4502
  %501 = fptosi float %500 to i32, !dbg !4503
  %502 = add nsw i32 %501, -1, !dbg !4504
    #dbg_value(i32 %502, !3922, !DIExpression(), !4423)
  %503 = tail call i32 @llvm.smax.i32(i32 %502, i32 %412), !dbg !4505
    #dbg_value(i32 %503, !3893, !DIExpression(), !3971)
  %504 = fsub float %473, %224, !dbg !4507
  %505 = fdiv float %504, %394, !dbg !4508
  %506 = tail call float @floorf(float noundef %505) #14, !dbg !4509
  %507 = fptosi float %506 to i32, !dbg !4510
  %508 = add nsw i32 %507, 1, !dbg !4511
    #dbg_value(i32 %508, !3922, !DIExpression(), !4423)
  %509 = tail call i32 @llvm.smin.i32(i32 %508, i32 %416), !dbg !4512
    #dbg_value(i32 %509, !3894, !DIExpression(), !3971)
  %510 = icmp sgt i32 %491, %497, !dbg !4514
  %511 = icmp sgt i32 %503, %509
  %512 = select i1 %510, i1 true, i1 %511, !dbg !4516
  br i1 %512, label %789, label %513

513:                                              ; preds = %485, %386
  %514 = phi i32 [ %509, %485 ], [ %416, %386 ], !dbg !4517
  %515 = phi i32 [ %503, %485 ], [ %412, %386 ], !dbg !4518
  %516 = phi i32 [ %497, %485 ], [ %414, %386 ], !dbg !4519
  %517 = phi i32 [ %491, %485 ], [ %411, %386 ], !dbg !4520
    #dbg_value(i32 %517, !3891, !DIExpression(), !3971)
    #dbg_value(i32 %516, !3892, !DIExpression(), !3971)
    #dbg_value(i32 %515, !3893, !DIExpression(), !3971)
    #dbg_value(i32 %514, !3894, !DIExpression(), !3971)
    #dbg_value(i32 %517, !3885, !DIExpression(), !3971)
  %518 = icmp sgt i32 %517, %516, !dbg !4521
  br i1 %518, label %789, label %519, !dbg !4522

519:                                              ; preds = %513
  %520 = add nsw i32 %514, 1
  %521 = icmp sgt i32 %515, %520
  %522 = getelementptr inbounds nuw i8, ptr %11, i64 68
  %523 = getelementptr inbounds nuw i8, ptr %11, i64 136
  %524 = getelementptr inbounds nuw i8, ptr %11, i64 204
  %525 = getelementptr inbounds nuw i8, ptr %11, i64 272
  %526 = getelementptr inbounds nuw i8, ptr %11, i64 340
  %527 = icmp sgt i32 %515, %514
  %528 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %529 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %530 = getelementptr inbounds nuw i8, ptr %12, i64 12
  %531 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %532 = getelementptr inbounds nuw i8, ptr %12, i64 20
  %533 = getelementptr inbounds nuw i8, ptr %12, i64 24
  %534 = getelementptr inbounds nuw i8, ptr %12, i64 28
  %535 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %536 = zext nneg i32 %515 to i64, !dbg !4522
  %537 = zext nneg i32 %341 to i64, !dbg !4522
  %538 = call i32 @llvm.smax.i32(i32 %515, i32 %520), !dbg !4522
  %539 = add nuw i32 %538, 1, !dbg !4522
  %540 = zext nneg i32 %415 to i64, !dbg !4522
  %541 = call i32 @llvm.smax.i32(i32 %515, i32 %514), !dbg !4522
  %542 = add nuw i32 %541, 1, !dbg !4522
  %543 = zext i32 %539 to i64
  %544 = zext i32 %542 to i64
  %545 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %546 = getelementptr inbounds nuw i8, ptr %13, i64 12
  %547 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %548 = getelementptr inbounds nuw i8, ptr %13, i64 20
  %549 = getelementptr inbounds nuw i8, ptr %11, i64 272
  %550 = getelementptr inbounds nuw i8, ptr %13, i64 24
  %551 = getelementptr inbounds nuw i8, ptr %13, i64 28
  %552 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %553 = getelementptr inbounds nuw i8, ptr %11, i64 340
  %554 = getelementptr inbounds nuw i8, ptr %13, i64 36
  %555 = getelementptr inbounds nuw i8, ptr %13, i64 40
  %556 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %557 = getelementptr inbounds nuw i8, ptr %13, i64 12
  %558 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %559 = getelementptr inbounds nuw i8, ptr %13, i64 20
  %560 = getelementptr inbounds nuw i8, ptr %13, i64 24
  %561 = getelementptr inbounds nuw i8, ptr %13, i64 28
  %562 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %563 = getelementptr inbounds nuw i8, ptr %13, i64 36
  %564 = getelementptr inbounds nuw i8, ptr %13, i64 40
  %565 = getelementptr inbounds nuw i8, ptr %11, i64 272
  %566 = getelementptr inbounds nuw i8, ptr %11, i64 340
  br label %567, !dbg !4522

567:                                              ; preds = %519, %787
  %568 = phi i32 [ %517, %519 ], [ %573, %787 ]
    #dbg_value(i32 %568, !3885, !DIExpression(), !3971)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !4523
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !4523
  %569 = sitofp i32 %568 to float, !dbg !4524
  %570 = fmul float %393, %569, !dbg !4525
  %571 = fadd float %220, %570, !dbg !4526
    #dbg_value(float %571, !3939, !DIExpression(), !3978)
  %572 = icmp eq i32 %568, %413, !dbg !4527
  %573 = add nuw i32 %568, 1, !dbg !4528
  %574 = sitofp i32 %573 to float, !dbg !4528
  %575 = fmul float %393, %574, !dbg !4528
  %576 = fadd float %220, %575, !dbg !4528
  %577 = select i1 %572, float %222, float %576, !dbg !4528
    #dbg_value(float %577, !3940, !DIExpression(), !3978)
  %578 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %6, i32 noundef %274, float noundef %213, float noundef %212, float noundef %571, i32 noundef 1) #15, !dbg !4529
    #dbg_value(i32 %578, !3930, !DIExpression(), !3978)
  %579 = call fastcc i32 @td_clip(ptr noundef %10, ptr noundef %8, i32 noundef %578, float noundef %213, float noundef %212, float noundef %577, i32 noundef -1) #15, !dbg !4530
    #dbg_value(i32 %579, !3930, !DIExpression(), !3978)
  %580 = icmp slt i32 %579, 3, !dbg !4531
  br i1 %580, label %787, label %581, !dbg !4533

581:                                              ; preds = %567
    #dbg_value(i32 %515, !3886, !DIExpression(), !3971)
  br i1 %521, label %587, label %582, !dbg !4534

582:                                              ; preds = %581
  %583 = fmul float %213, %571
  %584 = fmul float %212, %571
  %585 = fmul float %213, %577
  %586 = fmul float %212, %577
  br label %594, !dbg !4534

587:                                              ; preds = %594, %581
    #dbg_value(i32 %515, !3886, !DIExpression(), !3971)
  br i1 %527, label %787, label %588, !dbg !4535

588:                                              ; preds = %587
  %589 = fsub float %577, %571
  %590 = fdiv float 1.000000e+00, %589
  %591 = fmul float %213, %590
  %592 = fmul float %212, %590
  %593 = fmul float %571, %590
  br label %618, !dbg !4535

594:                                              ; preds = %582, %594
  %595 = phi i64 [ %536, %582 ], [ %616, %594 ]
    #dbg_value(i64 %595, !3886, !DIExpression(), !3971)
  %596 = icmp eq i64 %595, %537, !dbg !4536
  %597 = trunc nuw nsw i64 %595 to i32, !dbg !4537
  %598 = sitofp i32 %597 to float, !dbg !4537
  %599 = fmul float %394, %598, !dbg !4537
  %600 = fadd float %224, %599, !dbg !4537
  %601 = select i1 %596, float %226, float %600, !dbg !4537
    #dbg_value(float %601, !3941, !DIExpression(), !4538)
  %602 = fmul float %601, %257, !dbg !4539
  %603 = fadd float %583, %602, !dbg !4540
  %604 = fmul float %213, %601, !dbg !4541
  %605 = fadd float %584, %604, !dbg !4542
  %606 = getelementptr inbounds nuw float, ptr %522, i64 %595, !dbg !4543
  %607 = getelementptr inbounds nuw float, ptr %523, i64 %595, !dbg !4544
  %608 = call fastcc float @td_profile(ptr noundef nonnull %0, float noundef %603, float noundef %605, ptr noundef %606, ptr noundef %607) #15, !dbg !4545
  %609 = getelementptr inbounds nuw float, ptr %11, i64 %595, !dbg !4546
  store float %608, ptr %609, align 4, !dbg !4547
  %610 = fadd float %585, %602, !dbg !4548
  %611 = fadd float %586, %604, !dbg !4549
  %612 = getelementptr inbounds nuw float, ptr %525, i64 %595, !dbg !4550
  %613 = getelementptr inbounds nuw float, ptr %526, i64 %595, !dbg !4551
  %614 = call fastcc float @td_profile(ptr noundef nonnull %0, float noundef %610, float noundef %611, ptr noundef %612, ptr noundef %613) #15, !dbg !4552
  %615 = getelementptr inbounds nuw float, ptr %524, i64 %595, !dbg !4553
  store float %614, ptr %615, align 4, !dbg !4554
  %616 = add nuw nsw i64 %595, 1, !dbg !4555
    #dbg_value(i64 %616, !3886, !DIExpression(), !3971)
  %617 = icmp eq i64 %616, %543, !dbg !4556
  br i1 %617, label %587, label %594, !dbg !4557, !llvm.loop !4558

618:                                              ; preds = %588, %785
  %619 = phi i64 [ %536, %588 ], [ %625, %785 ]
    #dbg_value(i64 %619, !3886, !DIExpression(), !3971)
  %620 = trunc nuw nsw i64 %619 to i32, !dbg !4561
  %621 = sitofp i32 %620 to float, !dbg !4561
  %622 = fmul float %394, %621, !dbg !4562
  %623 = fadd float %224, %622, !dbg !4563
    #dbg_value(float %623, !3945, !DIExpression(), !3981)
  %624 = icmp eq i64 %619, %540, !dbg !4564
  %625 = add nuw nsw i64 %619, 1, !dbg !4565
  %626 = trunc nsw i64 %625 to i32, !dbg !4565
  %627 = sitofp i32 %626 to float, !dbg !4565
  %628 = fmul float %394, %627, !dbg !4565
  %629 = fadd float %224, %628, !dbg !4565
  %630 = select i1 %624, float %226, float %629, !dbg !4565
    #dbg_value(float %630, !3949, !DIExpression(), !3981)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !4566
  store float %213, ptr %12, align 16, !dbg !4567, !DIAssignID !4568
    #dbg_assign(float %213, !3950, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4568, ptr %12, !DIExpression(), !3981)
  store float %212, ptr %528, align 4, !dbg !4567, !DIAssignID !4569
    #dbg_assign(float %212, !3950, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4569, ptr %528, !DIExpression(), !3981)
  store float %257, ptr %529, align 8, !dbg !4567, !DIAssignID !4570
    #dbg_assign(float %257, !3950, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4570, ptr %529, !DIExpression(), !3981)
  store float %213, ptr %530, align 4, !dbg !4567, !DIAssignID !4571
    #dbg_assign(float %213, !3950, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4571, ptr %530, !DIExpression(), !3981)
  store float %571, ptr %531, align 16, !dbg !4567, !DIAssignID !4572
    #dbg_assign(float %571, !3950, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4572, ptr %531, !DIExpression(), !3981)
  store float %623, ptr %532, align 4, !dbg !4567, !DIAssignID !4573
    #dbg_assign(float %623, !3950, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4573, ptr %532, !DIExpression(), !3981)
  store float %590, ptr %533, align 8, !dbg !4567, !DIAssignID !4574
    #dbg_assign(float %590, !3950, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4574, ptr %533, !DIExpression(), !3981)
  %631 = fsub float %630, %623, !dbg !4575
  %632 = fdiv float 1.000000e+00, %631, !dbg !4576
  store float %632, ptr %534, align 4, !dbg !4567, !DIAssignID !4577
    #dbg_assign(float %632, !3950, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4577, ptr %534, !DIExpression(), !3981)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !4566
  %633 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %10, i32 noundef %579, float noundef %257, float noundef %213, float noundef %623, i32 noundef 1) #15, !dbg !4578
    #dbg_value(i32 %633, !3958, !DIExpression(), !3981)
  %634 = call fastcc i32 @td_clip(ptr noundef %7, ptr noundef %8, i32 noundef %633, float noundef %257, float noundef %213, float noundef %630, i32 noundef -1) #15, !dbg !4579
    #dbg_value(i32 %634, !3958, !DIExpression(), !3981)
  %635 = icmp slt i32 %634, 3, !dbg !4580
  br i1 %635, label %785, label %636, !dbg !4582

636:                                              ; preds = %618
  %637 = getelementptr float, ptr %11, i64 %619, !dbg !4583
  %638 = load float, ptr %637, align 4, !dbg !4583
  %639 = fcmp oeq float %638, 0.000000e+00, !dbg !4585
  br i1 %639, label %640, label %669, !dbg !4586

640:                                              ; preds = %636
  %641 = getelementptr inbounds nuw float, ptr %524, i64 %619, !dbg !4587
  %642 = load float, ptr %641, align 4, !dbg !4587
  %643 = fcmp oeq float %642, 0.000000e+00, !dbg !4588
  br i1 %643, label %644, label %669, !dbg !4589

644:                                              ; preds = %640
  %645 = getelementptr inbounds nuw float, ptr %11, i64 %625, !dbg !4590
  %646 = load float, ptr %645, align 4, !dbg !4590
  %647 = fcmp oeq float %646, 0.000000e+00, !dbg !4591
  br i1 %647, label %648, label %669, !dbg !4592

648:                                              ; preds = %644
  %649 = getelementptr inbounds nuw float, ptr %524, i64 %625, !dbg !4593
  %650 = load float, ptr %649, align 4, !dbg !4593
  %651 = fcmp oeq float %650, 0.000000e+00, !dbg !4594
  br i1 %651, label %652, label %669, !dbg !4595

652:                                              ; preds = %648
  %653 = getelementptr inbounds nuw float, ptr %522, i64 %619, !dbg !4596
  %654 = load float, ptr %653, align 4, !dbg !4596
  %655 = fcmp oeq float %654, 1.000000e+00, !dbg !4597
  br i1 %655, label %656, label %669, !dbg !4598

656:                                              ; preds = %652
  %657 = getelementptr inbounds nuw float, ptr %525, i64 %619, !dbg !4599
  %658 = load float, ptr %657, align 4, !dbg !4599
  %659 = fcmp oeq float %658, 1.000000e+00, !dbg !4600
  br i1 %659, label %660, label %669, !dbg !4601

660:                                              ; preds = %656
  %661 = getelementptr inbounds nuw float, ptr %522, i64 %625, !dbg !4602
  %662 = load float, ptr %661, align 4, !dbg !4602
  %663 = fcmp oeq float %662, 1.000000e+00, !dbg !4603
  br i1 %663, label %664, label %669, !dbg !4604

664:                                              ; preds = %660
  %665 = getelementptr inbounds nuw float, ptr %525, i64 %625, !dbg !4605
  %666 = load float, ptr %665, align 4, !dbg !4605
  %667 = fcmp oeq float %666, 1.000000e+00, !dbg !4606
  br i1 %667, label %668, label %669, !dbg !4607

668:                                              ; preds = %664
  call fastcc void @td_fan(ptr noundef %7, i32 noundef %634, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef %2, ptr noundef %3, ptr noundef %4) #15, !dbg !4608
  br label %785, !dbg !4610

669:                                              ; preds = %664, %660, %656, %652, %648, %644, %640, %636
  %670 = getelementptr float, ptr %524, i64 %625, !dbg !4611
  %671 = load float, ptr %670, align 4, !dbg !4611
  %672 = fsub float %638, %671, !dbg !4612
  %673 = tail call float @fabsf(float noundef %672) #14, !dbg !4613
  %674 = getelementptr float, ptr %524, i64 %619, !dbg !4614
  %675 = load float, ptr %674, align 4, !dbg !4614
  %676 = getelementptr float, ptr %11, i64 %625, !dbg !4615
  %677 = load float, ptr %676, align 4, !dbg !4615
  %678 = fsub float %675, %677, !dbg !4616
  %679 = tail call float @fabsf(float noundef %678) #14, !dbg !4617
  %680 = fcmp ugt float %673, %679, !dbg !4618
  %681 = fmul float %212, %632, !dbg !4619
  %682 = fmul float %213, %632, !dbg !4619
  %683 = fmul float %623, %632, !dbg !4619
  br i1 %680, label %734, label %684, !dbg !4620

684:                                              ; preds = %669
  %685 = fadd float %591, %681, !dbg !4621
    #dbg_value(float %685, !3961, !DIExpression(), !4622)
  %686 = fsub float %592, %682, !dbg !4623
    #dbg_value(float %686, !3964, !DIExpression(), !4622)
  %687 = fsub float %593, %683, !dbg !4624
    #dbg_value(float %687, !3965, !DIExpression(), !4622)
  %688 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %7, i32 noundef %634, float noundef %685, float noundef %686, float noundef %687, i32 noundef 1) #15, !dbg !4625
    #dbg_value(i32 %688, !3959, !DIExpression(), !3981)
  store float 0.000000e+00, ptr %13, align 16, !dbg !4626, !DIAssignID !4627
    #dbg_assign(float 0.000000e+00, !3954, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4627, ptr %13, !DIExpression(), !3981)
  store float 0.000000e+00, ptr %535, align 4, !dbg !4628, !DIAssignID !4629
    #dbg_assign(float 0.000000e+00, !3954, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4629, ptr %535, !DIExpression(), !3981)
    #dbg_value(i64 0, !3960, !DIExpression(), !3981)
  store float %638, ptr %545, align 8, !dbg !4630
  %689 = fsub float %675, %638, !dbg !4634
  store float %689, ptr %546, align 4, !dbg !4635
  %690 = fsub float %671, %675, !dbg !4636
  store float %690, ptr %547, align 16, !dbg !4637
    #dbg_value(i64 1, !3960, !DIExpression(), !3981)
  %691 = getelementptr i8, ptr %637, i64 68, !dbg !4638
  %692 = load float, ptr %691, align 4, !dbg !4639
  store float %692, ptr %548, align 4, !dbg !4640
  %693 = getelementptr inbounds nuw float, ptr %549, i64 %619, !dbg !4641
  %694 = load float, ptr %693, align 4, !dbg !4641
  %695 = fsub float %694, %692, !dbg !4642
  store float %695, ptr %550, align 8, !dbg !4643
  %696 = getelementptr inbounds nuw float, ptr %549, i64 %625, !dbg !4644
  %697 = load float, ptr %696, align 4, !dbg !4644
  %698 = fsub float %697, %694, !dbg !4645
  store float %698, ptr %551, align 4, !dbg !4646
    #dbg_value(i64 2, !3960, !DIExpression(), !3981)
  %699 = getelementptr i8, ptr %637, i64 136, !dbg !4638
  %700 = load float, ptr %699, align 4, !dbg !4647
  store float %700, ptr %552, align 16, !dbg !4648
  %701 = getelementptr inbounds nuw float, ptr %553, i64 %619, !dbg !4641
  %702 = load float, ptr %701, align 4, !dbg !4641
  %703 = fsub float %702, %700, !dbg !4649
  store float %703, ptr %554, align 4, !dbg !4650
  %704 = getelementptr inbounds nuw float, ptr %553, i64 %625, !dbg !4644
  %705 = load float, ptr %704, align 4, !dbg !4644
  %706 = fsub float %705, %702, !dbg !4651
  store float %706, ptr %555, align 8, !dbg !4652
    #dbg_value(i64 3, !3960, !DIExpression(), !3981)
  %707 = icmp sgt i32 %688, 2, !dbg !4653
  br i1 %707, label %708, label %709, !dbg !4655

708:                                              ; preds = %684
  call fastcc void @td_half(ptr noundef %8, i32 noundef %688, ptr noundef nonnull %0, ptr noundef %12, ptr noundef %13, ptr noundef %2, ptr noundef %3, ptr noundef %4) #15, !dbg !4656
  br label %709, !dbg !4656

709:                                              ; preds = %708, %684
  %710 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %7, i32 noundef %634, float noundef %685, float noundef %686, float noundef %687, i32 noundef -1) #15, !dbg !4657
    #dbg_value(i32 %710, !3959, !DIExpression(), !3981)
    #dbg_value(i64 0, !3960, !DIExpression(), !3981)
  %711 = load float, ptr %670, align 4, !dbg !4658
  %712 = load float, ptr %676, align 4, !dbg !4662
  %713 = fsub float %711, %712, !dbg !4663
  store float %713, ptr %546, align 4, !dbg !4664
  %714 = load float, ptr %637, align 4, !dbg !4665
  %715 = fsub float %712, %714, !dbg !4666
  store float %715, ptr %547, align 16, !dbg !4667
    #dbg_value(i64 1, !3960, !DIExpression(), !3981)
  %716 = getelementptr i8, ptr %670, i64 68, !dbg !4658
  %717 = load float, ptr %716, align 4, !dbg !4658
  %718 = getelementptr inbounds nuw float, ptr %522, i64 %625, !dbg !4662
  %719 = load float, ptr %718, align 4, !dbg !4662
  %720 = fsub float %717, %719, !dbg !4668
  store float %720, ptr %550, align 8, !dbg !4669
  %721 = getelementptr inbounds nuw float, ptr %522, i64 %619, !dbg !4665
  %722 = load float, ptr %721, align 4, !dbg !4665
  %723 = fsub float %719, %722, !dbg !4670
  store float %723, ptr %551, align 4, !dbg !4671
    #dbg_value(i64 2, !3960, !DIExpression(), !3981)
  %724 = getelementptr i8, ptr %670, i64 136, !dbg !4658
  %725 = load float, ptr %724, align 4, !dbg !4658
  %726 = getelementptr inbounds nuw float, ptr %523, i64 %625, !dbg !4662
  %727 = load float, ptr %726, align 4, !dbg !4662
  %728 = fsub float %725, %727, !dbg !4672
  store float %728, ptr %554, align 4, !dbg !4673
  %729 = getelementptr inbounds nuw float, ptr %523, i64 %619, !dbg !4665
  %730 = load float, ptr %729, align 4, !dbg !4665
  %731 = fsub float %727, %730, !dbg !4674
  store float %731, ptr %555, align 8, !dbg !4675
    #dbg_value(i64 3, !3960, !DIExpression(), !3981)
  %732 = icmp sgt i32 %710, 2, !dbg !4676
  br i1 %732, label %733, label %785, !dbg !4678

733:                                              ; preds = %709
  call fastcc void @td_half(ptr noundef %8, i32 noundef %710, ptr noundef nonnull %0, ptr noundef %12, ptr noundef %13, ptr noundef %2, ptr noundef %3, ptr noundef %4) #15, !dbg !4679
  br label %785, !dbg !4679

734:                                              ; preds = %669
  %735 = fsub float %591, %681, !dbg !4680
    #dbg_value(float %735, !3966, !DIExpression(), !4681)
  %736 = fadd float %592, %682, !dbg !4682
    #dbg_value(float %736, !3968, !DIExpression(), !4681)
  %737 = fadd float %593, %683, !dbg !4683
  %738 = fadd float %737, 1.000000e+00, !dbg !4684
    #dbg_value(float %738, !3969, !DIExpression(), !4681)
  %739 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %7, i32 noundef %634, float noundef %735, float noundef %736, float noundef %738, i32 noundef -1) #15, !dbg !4685
    #dbg_value(i32 %739, !3959, !DIExpression(), !3981)
  store float 0.000000e+00, ptr %13, align 16, !dbg !4686, !DIAssignID !4687
    #dbg_assign(float 0.000000e+00, !3954, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4687, ptr %13, !DIExpression(), !3981)
  store float 0.000000e+00, ptr %535, align 4, !dbg !4688, !DIAssignID !4689
    #dbg_assign(float 0.000000e+00, !3954, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4689, ptr %535, !DIExpression(), !3981)
    #dbg_value(i64 0, !3960, !DIExpression(), !3981)
  store float %638, ptr %556, align 8, !dbg !4690
  %740 = fsub float %675, %638, !dbg !4694
  store float %740, ptr %557, align 4, !dbg !4695
  %741 = fsub float %677, %638, !dbg !4696
  store float %741, ptr %558, align 16, !dbg !4697
    #dbg_value(i64 1, !3960, !DIExpression(), !3981)
  %742 = getelementptr inbounds nuw float, ptr %522, i64 %619, !dbg !4698
  %743 = load float, ptr %742, align 4, !dbg !4699
  store float %743, ptr %559, align 4, !dbg !4700
  %744 = getelementptr i8, ptr %674, i64 68, !dbg !4701
  %745 = load float, ptr %744, align 4, !dbg !4701
  %746 = fsub float %745, %743, !dbg !4702
  store float %746, ptr %560, align 8, !dbg !4703
  %747 = getelementptr inbounds nuw float, ptr %522, i64 %625, !dbg !4704
  %748 = load float, ptr %747, align 4, !dbg !4704
  %749 = fsub float %748, %743, !dbg !4705
  store float %749, ptr %561, align 4, !dbg !4706
    #dbg_value(i64 2, !3960, !DIExpression(), !3981)
  %750 = getelementptr inbounds nuw float, ptr %523, i64 %619, !dbg !4698
  %751 = load float, ptr %750, align 4, !dbg !4707
  store float %751, ptr %562, align 16, !dbg !4708
  %752 = getelementptr i8, ptr %674, i64 136, !dbg !4701
  %753 = load float, ptr %752, align 4, !dbg !4701
  %754 = fsub float %753, %751, !dbg !4709
  store float %754, ptr %563, align 4, !dbg !4710
  %755 = getelementptr inbounds nuw float, ptr %523, i64 %625, !dbg !4704
  %756 = load float, ptr %755, align 4, !dbg !4704
  %757 = fsub float %756, %751, !dbg !4711
  store float %757, ptr %564, align 8, !dbg !4712
    #dbg_value(i64 3, !3960, !DIExpression(), !3981)
  %758 = icmp sgt i32 %739, 2, !dbg !4713
  br i1 %758, label %759, label %760, !dbg !4715

759:                                              ; preds = %734
  call fastcc void @td_half(ptr noundef %8, i32 noundef %739, ptr noundef nonnull %0, ptr noundef %12, ptr noundef %13, ptr noundef %2, ptr noundef %3, ptr noundef %4) #15, !dbg !4716
  br label %760, !dbg !4716

760:                                              ; preds = %759, %734
  %761 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %7, i32 noundef %634, float noundef %735, float noundef %736, float noundef %738, i32 noundef 1) #15, !dbg !4717
    #dbg_value(i32 %761, !3959, !DIExpression(), !3981)
  store float 1.000000e+00, ptr %13, align 16, !dbg !4718, !DIAssignID !4719
    #dbg_assign(float 1.000000e+00, !3954, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4719, ptr %13, !DIExpression(), !3981)
  store float 1.000000e+00, ptr %535, align 4, !dbg !4720, !DIAssignID !4721
    #dbg_assign(float 1.000000e+00, !3954, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4721, ptr %535, !DIExpression(), !3981)
    #dbg_value(i64 0, !3960, !DIExpression(), !3981)
  %762 = load float, ptr %670, align 4, !dbg !4722
  store float %762, ptr %556, align 8, !dbg !4726
  %763 = load float, ptr %676, align 4, !dbg !4727
  %764 = fsub float %762, %763, !dbg !4728
  store float %764, ptr %557, align 4, !dbg !4729
  %765 = load float, ptr %674, align 4, !dbg !4730
  %766 = fsub float %762, %765, !dbg !4731
  store float %766, ptr %558, align 16, !dbg !4732
    #dbg_value(i64 1, !3960, !DIExpression(), !3981)
  %767 = getelementptr inbounds nuw float, ptr %565, i64 %625, !dbg !4733
  %768 = load float, ptr %767, align 4, !dbg !4734
  store float %768, ptr %559, align 4, !dbg !4735
  %769 = getelementptr i8, ptr %676, i64 68, !dbg !4727
  %770 = load float, ptr %769, align 4, !dbg !4727
  %771 = fsub float %768, %770, !dbg !4736
  store float %771, ptr %560, align 8, !dbg !4737
  %772 = getelementptr inbounds nuw float, ptr %565, i64 %619, !dbg !4730
  %773 = load float, ptr %772, align 4, !dbg !4730
  %774 = fsub float %768, %773, !dbg !4738
  store float %774, ptr %561, align 4, !dbg !4739
    #dbg_value(i64 2, !3960, !DIExpression(), !3981)
  %775 = getelementptr inbounds nuw float, ptr %566, i64 %625, !dbg !4733
  %776 = load float, ptr %775, align 4, !dbg !4740
  store float %776, ptr %562, align 16, !dbg !4741
  %777 = getelementptr i8, ptr %676, i64 136, !dbg !4727
  %778 = load float, ptr %777, align 4, !dbg !4727
  %779 = fsub float %776, %778, !dbg !4742
  store float %779, ptr %563, align 4, !dbg !4743
  %780 = getelementptr inbounds nuw float, ptr %566, i64 %619, !dbg !4730
  %781 = load float, ptr %780, align 4, !dbg !4730
  %782 = fsub float %776, %781, !dbg !4744
  store float %782, ptr %564, align 8, !dbg !4745
    #dbg_value(i64 3, !3960, !DIExpression(), !3981)
  %783 = icmp sgt i32 %761, 2, !dbg !4746
  br i1 %783, label %784, label %785, !dbg !4748

784:                                              ; preds = %760
  call fastcc void @td_half(ptr noundef %8, i32 noundef %761, ptr noundef nonnull %0, ptr noundef %12, ptr noundef %13, ptr noundef %2, ptr noundef %3, ptr noundef %4) #15, !dbg !4749
  br label %785, !dbg !4749

785:                                              ; preds = %733, %709, %784, %760, %618, %668
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !4750
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !4750
    #dbg_value(i64 %625, !3886, !DIExpression(), !3971)
  %786 = icmp eq i64 %625, %544, !dbg !4751
  br i1 %786, label %787, label %618, !dbg !4752, !llvm.loop !4753

787:                                              ; preds = %785, %587, %567
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !4756
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !4756
    #dbg_value(i32 %573, !3885, !DIExpression(), !3971)
  %788 = icmp eq i32 %568, %516, !dbg !4757
  br i1 %788, label %789, label %567, !dbg !4758, !llvm.loop !4759

789:                                              ; preds = %104, %95, %83, %110, %101, %92, %273, %787, %513, %418, %333, %201, %162, %5, %485
  %790 = phi i32 [ 0, %5 ], [ 1, %418 ], [ 0, %201 ], [ 1, %333 ], [ 1, %485 ], [ 0, %162 ], [ 1, %513 ], [ 1, %787 ], [ 1, %273 ], [ 0, %92 ], [ 0, %101 ], [ 0, %110 ], [ 0, %83 ], [ 0, %95 ], [ 0, %104 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !4762
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !4762
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !4762
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !4762
  ret i32 %790, !dbg !4763
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc i32 @td_clip(ptr noundef nonnull writeonly captures(none) %0, ptr noundef nonnull readonly captures(none) %1, i32 noundef %2, float noundef %3, float noundef %4, float noundef %5, i32 noundef range(i32 -1, 2) %6) unnamed_addr #10 !dbg !4764 {
    #dbg_value(ptr %0, !4771, !DIExpression(), !4789)
    #dbg_value(ptr %1, !4772, !DIExpression(), !4789)
    #dbg_value(i32 %2, !4773, !DIExpression(), !4789)
    #dbg_value(float %3, !4774, !DIExpression(), !4789)
    #dbg_value(float %4, !4775, !DIExpression(), !4789)
    #dbg_value(float %5, !4776, !DIExpression(), !4789)
    #dbg_value(i32 %6, !4777, !DIExpression(), !4789)
    #dbg_value(i32 0, !4779, !DIExpression(), !4789)
    #dbg_value(i32 0, !4778, !DIExpression(), !4789)
  %8 = icmp sgt i32 %2, 0, !dbg !4790
  br i1 %8, label %9, label %297, !dbg !4791

9:                                                ; preds = %7
  %10 = sitofp i32 %6 to float
  %11 = zext nneg i32 %2 to i64, !dbg !4791
  br label %12, !dbg !4791

12:                                               ; preds = %9, %294
  %13 = phi i64 [ 0, %9 ], [ %16, %294 ]
  %14 = phi i32 [ 0, %9 ], [ %295, %294 ]
    #dbg_value(i64 %13, !4778, !DIExpression(), !4789)
    #dbg_value(i32 %14, !4779, !DIExpression(), !4789)
  %15 = getelementptr inbounds nuw [12 x float], ptr %1, i64 %13, !dbg !4792
    #dbg_value(ptr %15, !4780, !DIExpression(), !4793)
  %16 = add nuw nsw i64 %13, 1, !dbg !4794
  %17 = icmp eq i64 %16, %11, !dbg !4795
  %18 = and i64 %16, 4294967295, !dbg !4796
  %19 = select i1 %17, i64 0, i64 %18, !dbg !4795
  %20 = getelementptr inbounds nuw [12 x float], ptr %1, i64 %19, !dbg !4796
    #dbg_value(ptr %20, !4784, !DIExpression(), !4793)
  %21 = load float, ptr %15, align 4, !dbg !4797
  %22 = fmul float %3, %21, !dbg !4798
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !4799
  %24 = load float, ptr %23, align 4, !dbg !4799
  %25 = fmul float %4, %24, !dbg !4800
  %26 = fadd float %22, %25, !dbg !4801
  %27 = fsub float %26, %5, !dbg !4802
  %28 = fmul float %27, %10, !dbg !4803
    #dbg_value(float %28, !4785, !DIExpression(), !4793)
  %29 = load float, ptr %20, align 4, !dbg !4804
  %30 = fmul float %3, %29, !dbg !4805
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !4806
  %32 = load float, ptr %31, align 4, !dbg !4806
  %33 = fmul float %4, %32, !dbg !4807
  %34 = fadd float %30, %33, !dbg !4808
  %35 = fsub float %34, %5, !dbg !4809
  %36 = fmul float %35, %10, !dbg !4810
    #dbg_value(float %36, !4786, !DIExpression(), !4793)
  %37 = fcmp oge float %28, 0xBEE4F8B580000000, !dbg !4811
    #dbg_value(i1 %37, !4787, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4793)
  %38 = fcmp oge float %36, 0xBEE4F8B580000000, !dbg !4812
    #dbg_value(i1 %38, !4788, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4793)
  %39 = icmp slt i32 %14, 20
  %40 = select i1 %37, i1 %39, i1 false, !dbg !4813
  br i1 %40, label %41, label %188, !dbg !4813

41:                                               ; preds = %12
  %42 = bitcast float %21 to i32, !dbg !4813
  %43 = trunc i32 %42 to i8, !dbg !4813
    #dbg_value(i32 %187, !4779, !DIExpression(), !4789)
  %44 = sext i32 %14 to i64, !dbg !4815
  %45 = getelementptr inbounds [12 x float], ptr %0, i64 %44, !dbg !4815
    #dbg_value(ptr %45, !4221, !DIExpression(), !4816)
    #dbg_value(ptr %15, !4226, !DIExpression(), !4816)
    #dbg_value(ptr %15, !4230, !DIExpression(), !4816)
    #dbg_value(ptr %45, !4228, !DIExpression(), !4816)
    #dbg_value(i32 47, !4227, !DIExpression(), !4816)
  %46 = getelementptr inbounds nuw i8, ptr %15, i64 1, !dbg !4818
    #dbg_value(ptr %46, !4230, !DIExpression(), !4816)
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 1, !dbg !4819
    #dbg_value(ptr %47, !4228, !DIExpression(), !4816)
  store i8 %43, ptr %45, align 1, !dbg !4820
    #dbg_value(i32 46, !4227, !DIExpression(), !4816)
  %48 = getelementptr inbounds nuw i8, ptr %15, i64 2, !dbg !4821
    #dbg_value(ptr %48, !4230, !DIExpression(), !4816)
  %49 = load i8, ptr %46, align 1, !dbg !4822
  %50 = getelementptr inbounds nuw i8, ptr %45, i64 2, !dbg !4823
    #dbg_value(ptr %50, !4228, !DIExpression(), !4816)
  store i8 %49, ptr %47, align 1, !dbg !4824
    #dbg_value(i32 45, !4227, !DIExpression(), !4816)
  %51 = getelementptr inbounds nuw i8, ptr %15, i64 3, !dbg !4825
    #dbg_value(ptr %51, !4230, !DIExpression(), !4816)
  %52 = load i8, ptr %48, align 1, !dbg !4826
  %53 = getelementptr inbounds nuw i8, ptr %45, i64 3, !dbg !4827
    #dbg_value(ptr %53, !4228, !DIExpression(), !4816)
  store i8 %52, ptr %50, align 1, !dbg !4828
    #dbg_value(i32 44, !4227, !DIExpression(), !4816)
  %54 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !4829
    #dbg_value(ptr %54, !4230, !DIExpression(), !4816)
  %55 = load i8, ptr %51, align 1, !dbg !4830
  %56 = getelementptr inbounds nuw i8, ptr %45, i64 4, !dbg !4831
    #dbg_value(ptr %56, !4228, !DIExpression(), !4816)
  store i8 %55, ptr %53, align 1, !dbg !4832
    #dbg_value(i32 43, !4227, !DIExpression(), !4816)
  %57 = getelementptr inbounds nuw i8, ptr %15, i64 5, !dbg !4833
    #dbg_value(ptr %57, !4230, !DIExpression(), !4816)
  %58 = load i8, ptr %54, align 1, !dbg !4834
  %59 = getelementptr inbounds nuw i8, ptr %45, i64 5, !dbg !4835
    #dbg_value(ptr %59, !4228, !DIExpression(), !4816)
  store i8 %58, ptr %56, align 1, !dbg !4836
    #dbg_value(i32 42, !4227, !DIExpression(), !4816)
  %60 = getelementptr inbounds nuw i8, ptr %15, i64 6, !dbg !4837
    #dbg_value(ptr %60, !4230, !DIExpression(), !4816)
  %61 = load i8, ptr %57, align 1, !dbg !4838
  %62 = getelementptr inbounds nuw i8, ptr %45, i64 6, !dbg !4839
    #dbg_value(ptr %62, !4228, !DIExpression(), !4816)
  store i8 %61, ptr %59, align 1, !dbg !4840
    #dbg_value(i32 41, !4227, !DIExpression(), !4816)
  %63 = getelementptr inbounds nuw i8, ptr %15, i64 7, !dbg !4841
    #dbg_value(ptr %63, !4230, !DIExpression(), !4816)
  %64 = load i8, ptr %60, align 1, !dbg !4842
  %65 = getelementptr inbounds nuw i8, ptr %45, i64 7, !dbg !4843
    #dbg_value(ptr %65, !4228, !DIExpression(), !4816)
  store i8 %64, ptr %62, align 1, !dbg !4844
    #dbg_value(i32 40, !4227, !DIExpression(), !4816)
  %66 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !4845
    #dbg_value(ptr %66, !4230, !DIExpression(), !4816)
  %67 = load i8, ptr %63, align 1, !dbg !4846
  %68 = getelementptr inbounds nuw i8, ptr %45, i64 8, !dbg !4847
    #dbg_value(ptr %68, !4228, !DIExpression(), !4816)
  store i8 %67, ptr %65, align 1, !dbg !4848
    #dbg_value(i32 39, !4227, !DIExpression(), !4816)
  %69 = getelementptr inbounds nuw i8, ptr %15, i64 9, !dbg !4849
    #dbg_value(ptr %69, !4230, !DIExpression(), !4816)
  %70 = load i8, ptr %66, align 1, !dbg !4850
  %71 = getelementptr inbounds nuw i8, ptr %45, i64 9, !dbg !4851
    #dbg_value(ptr %71, !4228, !DIExpression(), !4816)
  store i8 %70, ptr %68, align 1, !dbg !4852
    #dbg_value(i32 38, !4227, !DIExpression(), !4816)
  %72 = getelementptr inbounds nuw i8, ptr %15, i64 10, !dbg !4853
    #dbg_value(ptr %72, !4230, !DIExpression(), !4816)
  %73 = load i8, ptr %69, align 1, !dbg !4854
  %74 = getelementptr inbounds nuw i8, ptr %45, i64 10, !dbg !4855
    #dbg_value(ptr %74, !4228, !DIExpression(), !4816)
  store i8 %73, ptr %71, align 1, !dbg !4856
    #dbg_value(i32 37, !4227, !DIExpression(), !4816)
  %75 = getelementptr inbounds nuw i8, ptr %15, i64 11, !dbg !4857
    #dbg_value(ptr %75, !4230, !DIExpression(), !4816)
  %76 = load i8, ptr %72, align 1, !dbg !4858
  %77 = getelementptr inbounds nuw i8, ptr %45, i64 11, !dbg !4859
    #dbg_value(ptr %77, !4228, !DIExpression(), !4816)
  store i8 %76, ptr %74, align 1, !dbg !4860
    #dbg_value(i32 36, !4227, !DIExpression(), !4816)
  %78 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !4861
    #dbg_value(ptr %78, !4230, !DIExpression(), !4816)
  %79 = load i8, ptr %75, align 1, !dbg !4862
  %80 = getelementptr inbounds nuw i8, ptr %45, i64 12, !dbg !4863
    #dbg_value(ptr %80, !4228, !DIExpression(), !4816)
  store i8 %79, ptr %77, align 1, !dbg !4864
    #dbg_value(i32 35, !4227, !DIExpression(), !4816)
  %81 = getelementptr inbounds nuw i8, ptr %15, i64 13, !dbg !4865
    #dbg_value(ptr %81, !4230, !DIExpression(), !4816)
  %82 = load i8, ptr %78, align 1, !dbg !4866
  %83 = getelementptr inbounds nuw i8, ptr %45, i64 13, !dbg !4867
    #dbg_value(ptr %83, !4228, !DIExpression(), !4816)
  store i8 %82, ptr %80, align 1, !dbg !4868
    #dbg_value(i32 34, !4227, !DIExpression(), !4816)
  %84 = getelementptr inbounds nuw i8, ptr %15, i64 14, !dbg !4869
    #dbg_value(ptr %84, !4230, !DIExpression(), !4816)
  %85 = load i8, ptr %81, align 1, !dbg !4870
  %86 = getelementptr inbounds nuw i8, ptr %45, i64 14, !dbg !4871
    #dbg_value(ptr %86, !4228, !DIExpression(), !4816)
  store i8 %85, ptr %83, align 1, !dbg !4872
    #dbg_value(i32 33, !4227, !DIExpression(), !4816)
  %87 = getelementptr inbounds nuw i8, ptr %15, i64 15, !dbg !4873
    #dbg_value(ptr %87, !4230, !DIExpression(), !4816)
  %88 = load i8, ptr %84, align 1, !dbg !4874
  %89 = getelementptr inbounds nuw i8, ptr %45, i64 15, !dbg !4875
    #dbg_value(ptr %89, !4228, !DIExpression(), !4816)
  store i8 %88, ptr %86, align 1, !dbg !4876
    #dbg_value(i32 32, !4227, !DIExpression(), !4816)
  %90 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !4877
    #dbg_value(ptr %90, !4230, !DIExpression(), !4816)
  %91 = load i8, ptr %87, align 1, !dbg !4878
  %92 = getelementptr inbounds nuw i8, ptr %45, i64 16, !dbg !4879
    #dbg_value(ptr %92, !4228, !DIExpression(), !4816)
  store i8 %91, ptr %89, align 1, !dbg !4880
    #dbg_value(i32 31, !4227, !DIExpression(), !4816)
  %93 = getelementptr inbounds nuw i8, ptr %15, i64 17, !dbg !4881
    #dbg_value(ptr %93, !4230, !DIExpression(), !4816)
  %94 = load i8, ptr %90, align 1, !dbg !4882
  %95 = getelementptr inbounds nuw i8, ptr %45, i64 17, !dbg !4883
    #dbg_value(ptr %95, !4228, !DIExpression(), !4816)
  store i8 %94, ptr %92, align 1, !dbg !4884
    #dbg_value(i32 30, !4227, !DIExpression(), !4816)
  %96 = getelementptr inbounds nuw i8, ptr %15, i64 18, !dbg !4885
    #dbg_value(ptr %96, !4230, !DIExpression(), !4816)
  %97 = load i8, ptr %93, align 1, !dbg !4886
  %98 = getelementptr inbounds nuw i8, ptr %45, i64 18, !dbg !4887
    #dbg_value(ptr %98, !4228, !DIExpression(), !4816)
  store i8 %97, ptr %95, align 1, !dbg !4888
    #dbg_value(i32 29, !4227, !DIExpression(), !4816)
  %99 = getelementptr inbounds nuw i8, ptr %15, i64 19, !dbg !4889
    #dbg_value(ptr %99, !4230, !DIExpression(), !4816)
  %100 = load i8, ptr %96, align 1, !dbg !4890
  %101 = getelementptr inbounds nuw i8, ptr %45, i64 19, !dbg !4891
    #dbg_value(ptr %101, !4228, !DIExpression(), !4816)
  store i8 %100, ptr %98, align 1, !dbg !4892
    #dbg_value(i32 28, !4227, !DIExpression(), !4816)
  %102 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !4893
    #dbg_value(ptr %102, !4230, !DIExpression(), !4816)
  %103 = load i8, ptr %99, align 1, !dbg !4894
  %104 = getelementptr inbounds nuw i8, ptr %45, i64 20, !dbg !4895
    #dbg_value(ptr %104, !4228, !DIExpression(), !4816)
  store i8 %103, ptr %101, align 1, !dbg !4896
    #dbg_value(i32 27, !4227, !DIExpression(), !4816)
  %105 = getelementptr inbounds nuw i8, ptr %15, i64 21, !dbg !4897
    #dbg_value(ptr %105, !4230, !DIExpression(), !4816)
  %106 = load i8, ptr %102, align 1, !dbg !4898
  %107 = getelementptr inbounds nuw i8, ptr %45, i64 21, !dbg !4899
    #dbg_value(ptr %107, !4228, !DIExpression(), !4816)
  store i8 %106, ptr %104, align 1, !dbg !4900
    #dbg_value(i32 26, !4227, !DIExpression(), !4816)
  %108 = getelementptr inbounds nuw i8, ptr %15, i64 22, !dbg !4901
    #dbg_value(ptr %108, !4230, !DIExpression(), !4816)
  %109 = load i8, ptr %105, align 1, !dbg !4902
  %110 = getelementptr inbounds nuw i8, ptr %45, i64 22, !dbg !4903
    #dbg_value(ptr %110, !4228, !DIExpression(), !4816)
  store i8 %109, ptr %107, align 1, !dbg !4904
    #dbg_value(i32 25, !4227, !DIExpression(), !4816)
  %111 = getelementptr inbounds nuw i8, ptr %15, i64 23, !dbg !4905
    #dbg_value(ptr %111, !4230, !DIExpression(), !4816)
  %112 = load i8, ptr %108, align 1, !dbg !4906
  %113 = getelementptr inbounds nuw i8, ptr %45, i64 23, !dbg !4907
    #dbg_value(ptr %113, !4228, !DIExpression(), !4816)
  store i8 %112, ptr %110, align 1, !dbg !4908
    #dbg_value(i32 24, !4227, !DIExpression(), !4816)
  %114 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !4909
    #dbg_value(ptr %114, !4230, !DIExpression(), !4816)
  %115 = load i8, ptr %111, align 1, !dbg !4910
  %116 = getelementptr inbounds nuw i8, ptr %45, i64 24, !dbg !4911
    #dbg_value(ptr %116, !4228, !DIExpression(), !4816)
  store i8 %115, ptr %113, align 1, !dbg !4912
    #dbg_value(i32 23, !4227, !DIExpression(), !4816)
  %117 = getelementptr inbounds nuw i8, ptr %15, i64 25, !dbg !4913
    #dbg_value(ptr %117, !4230, !DIExpression(), !4816)
  %118 = load i8, ptr %114, align 1, !dbg !4914
  %119 = getelementptr inbounds nuw i8, ptr %45, i64 25, !dbg !4915
    #dbg_value(ptr %119, !4228, !DIExpression(), !4816)
  store i8 %118, ptr %116, align 1, !dbg !4916
    #dbg_value(i32 22, !4227, !DIExpression(), !4816)
  %120 = getelementptr inbounds nuw i8, ptr %15, i64 26, !dbg !4917
    #dbg_value(ptr %120, !4230, !DIExpression(), !4816)
  %121 = load i8, ptr %117, align 1, !dbg !4918
  %122 = getelementptr inbounds nuw i8, ptr %45, i64 26, !dbg !4919
    #dbg_value(ptr %122, !4228, !DIExpression(), !4816)
  store i8 %121, ptr %119, align 1, !dbg !4920
    #dbg_value(i32 21, !4227, !DIExpression(), !4816)
  %123 = getelementptr inbounds nuw i8, ptr %15, i64 27, !dbg !4921
    #dbg_value(ptr %123, !4230, !DIExpression(), !4816)
  %124 = load i8, ptr %120, align 1, !dbg !4922
  %125 = getelementptr inbounds nuw i8, ptr %45, i64 27, !dbg !4923
    #dbg_value(ptr %125, !4228, !DIExpression(), !4816)
  store i8 %124, ptr %122, align 1, !dbg !4924
    #dbg_value(i32 20, !4227, !DIExpression(), !4816)
  %126 = getelementptr inbounds nuw i8, ptr %15, i64 28, !dbg !4925
    #dbg_value(ptr %126, !4230, !DIExpression(), !4816)
  %127 = load i8, ptr %123, align 1, !dbg !4926
  %128 = getelementptr inbounds nuw i8, ptr %45, i64 28, !dbg !4927
    #dbg_value(ptr %128, !4228, !DIExpression(), !4816)
  store i8 %127, ptr %125, align 1, !dbg !4928
    #dbg_value(i32 19, !4227, !DIExpression(), !4816)
  %129 = getelementptr inbounds nuw i8, ptr %15, i64 29, !dbg !4929
    #dbg_value(ptr %129, !4230, !DIExpression(), !4816)
  %130 = load i8, ptr %126, align 1, !dbg !4930
  %131 = getelementptr inbounds nuw i8, ptr %45, i64 29, !dbg !4931
    #dbg_value(ptr %131, !4228, !DIExpression(), !4816)
  store i8 %130, ptr %128, align 1, !dbg !4932
    #dbg_value(i32 18, !4227, !DIExpression(), !4816)
  %132 = getelementptr inbounds nuw i8, ptr %15, i64 30, !dbg !4933
    #dbg_value(ptr %132, !4230, !DIExpression(), !4816)
  %133 = load i8, ptr %129, align 1, !dbg !4934
  %134 = getelementptr inbounds nuw i8, ptr %45, i64 30, !dbg !4935
    #dbg_value(ptr %134, !4228, !DIExpression(), !4816)
  store i8 %133, ptr %131, align 1, !dbg !4936
    #dbg_value(i32 17, !4227, !DIExpression(), !4816)
  %135 = getelementptr inbounds nuw i8, ptr %15, i64 31, !dbg !4937
    #dbg_value(ptr %135, !4230, !DIExpression(), !4816)
  %136 = load i8, ptr %132, align 1, !dbg !4938
  %137 = getelementptr inbounds nuw i8, ptr %45, i64 31, !dbg !4939
    #dbg_value(ptr %137, !4228, !DIExpression(), !4816)
  store i8 %136, ptr %134, align 1, !dbg !4940
    #dbg_value(i32 16, !4227, !DIExpression(), !4816)
  %138 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !4941
    #dbg_value(ptr %138, !4230, !DIExpression(), !4816)
  %139 = load i8, ptr %135, align 1, !dbg !4942
  %140 = getelementptr inbounds nuw i8, ptr %45, i64 32, !dbg !4943
    #dbg_value(ptr %140, !4228, !DIExpression(), !4816)
  store i8 %139, ptr %137, align 1, !dbg !4944
    #dbg_value(i32 15, !4227, !DIExpression(), !4816)
  %141 = getelementptr inbounds nuw i8, ptr %15, i64 33, !dbg !4945
    #dbg_value(ptr %141, !4230, !DIExpression(), !4816)
  %142 = load i8, ptr %138, align 1, !dbg !4946
  %143 = getelementptr inbounds nuw i8, ptr %45, i64 33, !dbg !4947
    #dbg_value(ptr %143, !4228, !DIExpression(), !4816)
  store i8 %142, ptr %140, align 1, !dbg !4948
    #dbg_value(i32 14, !4227, !DIExpression(), !4816)
  %144 = getelementptr inbounds nuw i8, ptr %15, i64 34, !dbg !4949
    #dbg_value(ptr %144, !4230, !DIExpression(), !4816)
  %145 = load i8, ptr %141, align 1, !dbg !4950
  %146 = getelementptr inbounds nuw i8, ptr %45, i64 34, !dbg !4951
    #dbg_value(ptr %146, !4228, !DIExpression(), !4816)
  store i8 %145, ptr %143, align 1, !dbg !4952
    #dbg_value(i32 13, !4227, !DIExpression(), !4816)
  %147 = getelementptr inbounds nuw i8, ptr %15, i64 35, !dbg !4953
    #dbg_value(ptr %147, !4230, !DIExpression(), !4816)
  %148 = load i8, ptr %144, align 1, !dbg !4954
  %149 = getelementptr inbounds nuw i8, ptr %45, i64 35, !dbg !4955
    #dbg_value(ptr %149, !4228, !DIExpression(), !4816)
  store i8 %148, ptr %146, align 1, !dbg !4956
    #dbg_value(i32 12, !4227, !DIExpression(), !4816)
  %150 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !4957
    #dbg_value(ptr %150, !4230, !DIExpression(), !4816)
  %151 = load i8, ptr %147, align 1, !dbg !4958
  %152 = getelementptr inbounds nuw i8, ptr %45, i64 36, !dbg !4959
    #dbg_value(ptr %152, !4228, !DIExpression(), !4816)
  store i8 %151, ptr %149, align 1, !dbg !4960
    #dbg_value(i32 11, !4227, !DIExpression(), !4816)
  %153 = getelementptr inbounds nuw i8, ptr %15, i64 37, !dbg !4961
    #dbg_value(ptr %153, !4230, !DIExpression(), !4816)
  %154 = load i8, ptr %150, align 1, !dbg !4962
  %155 = getelementptr inbounds nuw i8, ptr %45, i64 37, !dbg !4963
    #dbg_value(ptr %155, !4228, !DIExpression(), !4816)
  store i8 %154, ptr %152, align 1, !dbg !4964
    #dbg_value(i32 10, !4227, !DIExpression(), !4816)
  %156 = getelementptr inbounds nuw i8, ptr %15, i64 38, !dbg !4965
    #dbg_value(ptr %156, !4230, !DIExpression(), !4816)
  %157 = load i8, ptr %153, align 1, !dbg !4966
  %158 = getelementptr inbounds nuw i8, ptr %45, i64 38, !dbg !4967
    #dbg_value(ptr %158, !4228, !DIExpression(), !4816)
  store i8 %157, ptr %155, align 1, !dbg !4968
    #dbg_value(i32 9, !4227, !DIExpression(), !4816)
  %159 = getelementptr inbounds nuw i8, ptr %15, i64 39, !dbg !4969
    #dbg_value(ptr %159, !4230, !DIExpression(), !4816)
  %160 = load i8, ptr %156, align 1, !dbg !4970
  %161 = getelementptr inbounds nuw i8, ptr %45, i64 39, !dbg !4971
    #dbg_value(ptr %161, !4228, !DIExpression(), !4816)
  store i8 %160, ptr %158, align 1, !dbg !4972
    #dbg_value(i32 8, !4227, !DIExpression(), !4816)
  %162 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !4973
    #dbg_value(ptr %162, !4230, !DIExpression(), !4816)
  %163 = load i8, ptr %159, align 1, !dbg !4974
  %164 = getelementptr inbounds nuw i8, ptr %45, i64 40, !dbg !4975
    #dbg_value(ptr %164, !4228, !DIExpression(), !4816)
  store i8 %163, ptr %161, align 1, !dbg !4976
    #dbg_value(i32 7, !4227, !DIExpression(), !4816)
  %165 = getelementptr inbounds nuw i8, ptr %15, i64 41, !dbg !4977
    #dbg_value(ptr %165, !4230, !DIExpression(), !4816)
  %166 = load i8, ptr %162, align 1, !dbg !4978
  %167 = getelementptr inbounds nuw i8, ptr %45, i64 41, !dbg !4979
    #dbg_value(ptr %167, !4228, !DIExpression(), !4816)
  store i8 %166, ptr %164, align 1, !dbg !4980
    #dbg_value(i32 6, !4227, !DIExpression(), !4816)
  %168 = getelementptr inbounds nuw i8, ptr %15, i64 42, !dbg !4981
    #dbg_value(ptr %168, !4230, !DIExpression(), !4816)
  %169 = load i8, ptr %165, align 1, !dbg !4982
  %170 = getelementptr inbounds nuw i8, ptr %45, i64 42, !dbg !4983
    #dbg_value(ptr %170, !4228, !DIExpression(), !4816)
  store i8 %169, ptr %167, align 1, !dbg !4984
    #dbg_value(i32 5, !4227, !DIExpression(), !4816)
  %171 = getelementptr inbounds nuw i8, ptr %15, i64 43, !dbg !4985
    #dbg_value(ptr %171, !4230, !DIExpression(), !4816)
  %172 = load i8, ptr %168, align 1, !dbg !4986
  %173 = getelementptr inbounds nuw i8, ptr %45, i64 43, !dbg !4987
    #dbg_value(ptr %173, !4228, !DIExpression(), !4816)
  store i8 %172, ptr %170, align 1, !dbg !4988
    #dbg_value(i32 4, !4227, !DIExpression(), !4816)
  %174 = getelementptr inbounds nuw i8, ptr %15, i64 44, !dbg !4989
    #dbg_value(ptr %174, !4230, !DIExpression(), !4816)
  %175 = load i8, ptr %171, align 1, !dbg !4990
  %176 = getelementptr inbounds nuw i8, ptr %45, i64 44, !dbg !4991
    #dbg_value(ptr %176, !4228, !DIExpression(), !4816)
  store i8 %175, ptr %173, align 1, !dbg !4992
    #dbg_value(i32 3, !4227, !DIExpression(), !4816)
  %177 = getelementptr inbounds nuw i8, ptr %15, i64 45, !dbg !4993
    #dbg_value(ptr %177, !4230, !DIExpression(), !4816)
  %178 = load i8, ptr %174, align 1, !dbg !4994
  %179 = getelementptr inbounds nuw i8, ptr %45, i64 45, !dbg !4995
    #dbg_value(ptr %179, !4228, !DIExpression(), !4816)
  store i8 %178, ptr %176, align 1, !dbg !4996
    #dbg_value(i32 2, !4227, !DIExpression(), !4816)
  %180 = getelementptr inbounds nuw i8, ptr %15, i64 46, !dbg !4997
    #dbg_value(ptr %180, !4230, !DIExpression(), !4816)
  %181 = load i8, ptr %177, align 1, !dbg !4998
  %182 = getelementptr inbounds nuw i8, ptr %45, i64 46, !dbg !4999
    #dbg_value(ptr %182, !4228, !DIExpression(), !4816)
  store i8 %181, ptr %179, align 1, !dbg !5000
    #dbg_value(i32 1, !4227, !DIExpression(), !4816)
  %183 = getelementptr inbounds nuw i8, ptr %15, i64 47, !dbg !5001
    #dbg_value(ptr %183, !4230, !DIExpression(), !4816)
  %184 = load i8, ptr %180, align 1, !dbg !5002
  %185 = getelementptr inbounds nuw i8, ptr %45, i64 47, !dbg !5003
    #dbg_value(ptr %185, !4228, !DIExpression(), !4816)
  store i8 %184, ptr %182, align 1, !dbg !5004
    #dbg_value(i32 0, !4227, !DIExpression(), !4816)
    #dbg_value(ptr %183, !4230, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4816)
  %186 = load i8, ptr %183, align 1, !dbg !5005
    #dbg_value(ptr %185, !4228, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4816)
  store i8 %186, ptr %185, align 1, !dbg !5006
    #dbg_value(i32 0, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4816)
  %187 = add nsw i32 %14, 1, !dbg !5007
  br label %188, !dbg !5008

188:                                              ; preds = %41, %12
  %189 = phi i32 [ %14, %12 ], [ %187, %41 ], !dbg !4789
    #dbg_value(i32 %189, !4779, !DIExpression(), !4789)
  %190 = xor i1 %37, %38, !dbg !5008
  %191 = icmp slt i32 %189, 20
  %192 = select i1 %190, i1 %191, i1 false, !dbg !5010
  br i1 %192, label %193, label %294, !dbg !5010

193:                                              ; preds = %188
  %194 = add nsw i32 %189, 1, !dbg !5011
    #dbg_value(i32 %194, !4779, !DIExpression(), !4789)
  %195 = sext i32 %189 to i64, !dbg !5012
  %196 = getelementptr inbounds [12 x float], ptr %0, i64 %195, !dbg !5012
  %197 = fsub float %28, %36, !dbg !5013
  %198 = fdiv float %28, %197, !dbg !5014
    #dbg_value(float %198, !1176, !DIExpression(), !5015)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !5015)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !5015)
  %199 = fcmp olt float %198, 0.000000e+00, !dbg !5017
  %200 = fcmp ogt float %198, 1.000000e+00, !dbg !5018
  %201 = select i1 %200, float 1.000000e+00, float %198, !dbg !5018
  %202 = select i1 %199, float 0.000000e+00, float %201, !dbg !5018
    #dbg_value(ptr %196, !5019, !DIExpression(), !5028)
    #dbg_value(ptr %15, !5024, !DIExpression(), !5028)
    #dbg_value(ptr %20, !5025, !DIExpression(), !5028)
    #dbg_value(float %202, !5026, !DIExpression(), !5028)
    #dbg_value(i64 0, !5027, !DIExpression(), !5028)
  %203 = load float, ptr %15, align 4, !dbg !5030
  %204 = load float, ptr %20, align 4, !dbg !5033
  %205 = fsub float %204, %203, !dbg !5034
  %206 = fmul float %202, %205, !dbg !5035
  %207 = fadd float %203, %206, !dbg !5036
  store float %207, ptr %196, align 4, !dbg !5037
    #dbg_value(i64 1, !5027, !DIExpression(), !5028)
  %208 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !5030
  %209 = load float, ptr %208, align 4, !dbg !5030
  %210 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !5033
  %211 = load float, ptr %210, align 4, !dbg !5033
  %212 = fsub float %211, %209, !dbg !5034
  %213 = fmul float %202, %212, !dbg !5035
  %214 = fadd float %209, %213, !dbg !5038
  %215 = getelementptr inbounds nuw i8, ptr %196, i64 4, !dbg !5039
  store float %214, ptr %215, align 4, !dbg !5040
    #dbg_value(i64 2, !5027, !DIExpression(), !5028)
  %216 = load float, ptr %23, align 4, !dbg !5030
  %217 = load float, ptr %31, align 4, !dbg !5033
  %218 = fsub float %217, %216, !dbg !5034
  %219 = fmul float %202, %218, !dbg !5035
  %220 = fadd float %216, %219, !dbg !5041
  %221 = getelementptr inbounds nuw i8, ptr %196, i64 8, !dbg !5039
  store float %220, ptr %221, align 4, !dbg !5042
    #dbg_value(i64 3, !5027, !DIExpression(), !5028)
  %222 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !5030
  %223 = load float, ptr %222, align 4, !dbg !5030
  %224 = getelementptr inbounds nuw i8, ptr %20, i64 12, !dbg !5033
  %225 = load float, ptr %224, align 4, !dbg !5033
  %226 = fsub float %225, %223, !dbg !5034
  %227 = fmul float %202, %226, !dbg !5035
  %228 = fadd float %223, %227, !dbg !5043
  %229 = getelementptr inbounds nuw i8, ptr %196, i64 12, !dbg !5039
  store float %228, ptr %229, align 4, !dbg !5044
    #dbg_value(i64 4, !5027, !DIExpression(), !5028)
  %230 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !5030
  %231 = load float, ptr %230, align 4, !dbg !5030
  %232 = getelementptr inbounds nuw i8, ptr %20, i64 16, !dbg !5033
  %233 = load float, ptr %232, align 4, !dbg !5033
  %234 = fsub float %233, %231, !dbg !5034
  %235 = fmul float %202, %234, !dbg !5035
  %236 = fadd float %231, %235, !dbg !5045
  %237 = getelementptr inbounds nuw i8, ptr %196, i64 16, !dbg !5039
  store float %236, ptr %237, align 4, !dbg !5046
    #dbg_value(i64 5, !5027, !DIExpression(), !5028)
  %238 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !5030
  %239 = load float, ptr %238, align 4, !dbg !5030
  %240 = getelementptr inbounds nuw i8, ptr %20, i64 20, !dbg !5033
  %241 = load float, ptr %240, align 4, !dbg !5033
  %242 = fsub float %241, %239, !dbg !5034
  %243 = fmul float %202, %242, !dbg !5035
  %244 = fadd float %239, %243, !dbg !5047
  %245 = getelementptr inbounds nuw i8, ptr %196, i64 20, !dbg !5039
  store float %244, ptr %245, align 4, !dbg !5048
    #dbg_value(i64 6, !5027, !DIExpression(), !5028)
  %246 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !5030
  %247 = load float, ptr %246, align 4, !dbg !5030
  %248 = getelementptr inbounds nuw i8, ptr %20, i64 24, !dbg !5033
  %249 = load float, ptr %248, align 4, !dbg !5033
  %250 = fsub float %249, %247, !dbg !5034
  %251 = fmul float %202, %250, !dbg !5035
  %252 = fadd float %247, %251, !dbg !5049
  %253 = getelementptr inbounds nuw i8, ptr %196, i64 24, !dbg !5039
  store float %252, ptr %253, align 4, !dbg !5050
    #dbg_value(i64 7, !5027, !DIExpression(), !5028)
  %254 = getelementptr inbounds nuw i8, ptr %15, i64 28, !dbg !5030
  %255 = load float, ptr %254, align 4, !dbg !5030
  %256 = getelementptr inbounds nuw i8, ptr %20, i64 28, !dbg !5033
  %257 = load float, ptr %256, align 4, !dbg !5033
  %258 = fsub float %257, %255, !dbg !5034
  %259 = fmul float %202, %258, !dbg !5035
  %260 = fadd float %255, %259, !dbg !5051
  %261 = getelementptr inbounds nuw i8, ptr %196, i64 28, !dbg !5039
  store float %260, ptr %261, align 4, !dbg !5052
    #dbg_value(i64 8, !5027, !DIExpression(), !5028)
  %262 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !5030
  %263 = load float, ptr %262, align 4, !dbg !5030
  %264 = getelementptr inbounds nuw i8, ptr %20, i64 32, !dbg !5033
  %265 = load float, ptr %264, align 4, !dbg !5033
  %266 = fsub float %265, %263, !dbg !5034
  %267 = fmul float %202, %266, !dbg !5035
  %268 = fadd float %263, %267, !dbg !5053
  %269 = getelementptr inbounds nuw i8, ptr %196, i64 32, !dbg !5039
  store float %268, ptr %269, align 4, !dbg !5054
    #dbg_value(i64 9, !5027, !DIExpression(), !5028)
  %270 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !5030
  %271 = load float, ptr %270, align 4, !dbg !5030
  %272 = getelementptr inbounds nuw i8, ptr %20, i64 36, !dbg !5033
  %273 = load float, ptr %272, align 4, !dbg !5033
  %274 = fsub float %273, %271, !dbg !5034
  %275 = fmul float %202, %274, !dbg !5035
  %276 = fadd float %271, %275, !dbg !5055
  %277 = getelementptr inbounds nuw i8, ptr %196, i64 36, !dbg !5039
  store float %276, ptr %277, align 4, !dbg !5056
    #dbg_value(i64 10, !5027, !DIExpression(), !5028)
  %278 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !5030
  %279 = load float, ptr %278, align 4, !dbg !5030
  %280 = getelementptr inbounds nuw i8, ptr %20, i64 40, !dbg !5033
  %281 = load float, ptr %280, align 4, !dbg !5033
  %282 = fsub float %281, %279, !dbg !5034
  %283 = fmul float %202, %282, !dbg !5035
  %284 = fadd float %279, %283, !dbg !5057
  %285 = getelementptr inbounds nuw i8, ptr %196, i64 40, !dbg !5039
  store float %284, ptr %285, align 4, !dbg !5058
    #dbg_value(i64 11, !5027, !DIExpression(), !5028)
  %286 = getelementptr inbounds nuw i8, ptr %15, i64 44, !dbg !5030
  %287 = load float, ptr %286, align 4, !dbg !5030
  %288 = getelementptr inbounds nuw i8, ptr %20, i64 44, !dbg !5033
  %289 = load float, ptr %288, align 4, !dbg !5033
  %290 = fsub float %289, %287, !dbg !5034
  %291 = fmul float %202, %290, !dbg !5035
  %292 = fadd float %287, %291, !dbg !5059
  %293 = getelementptr inbounds nuw i8, ptr %196, i64 44, !dbg !5039
  store float %292, ptr %293, align 4, !dbg !5060
    #dbg_value(i64 12, !5027, !DIExpression(), !5028)
  br label %294, !dbg !5061

294:                                              ; preds = %193, %188
  %295 = phi i32 [ %194, %193 ], [ %189, %188 ], !dbg !4793
    #dbg_value(i64 %16, !4778, !DIExpression(), !4789)
    #dbg_value(i32 %295, !4779, !DIExpression(), !4789)
  %296 = icmp eq i64 %16, %11, !dbg !5062
  br i1 %296, label %297, label %12, !dbg !5063, !llvm.loop !5064

297:                                              ; preds = %294, %7
  %298 = phi i32 [ 0, %7 ], [ %295, %294 ], !dbg !4789
  ret i32 %298, !dbg !5067
}

; Function Attrs: nounwind uwtable
define internal fastcc void @td_fan(ptr noundef nonnull captures(none) %0, i32 noundef range(i32 3, -2147483648) %1, ptr noundef readonly captures(address_is_null) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(address_is_null) %6, ptr noundef readonly captures(address_is_null) %7, ptr noundef nonnull readonly captures(none) %8) unnamed_addr #0 !dbg !5068 {
  %10 = alloca %struct.TdNext, align 8, !DIAssignID !5102
  %11 = alloca [36 x float], align 16, !DIAssignID !5103
    #dbg_assign(i1 poison, !5082, !DIExpression(), !5103, ptr %11, !DIExpression(), !5104)
  %12 = alloca [3 x i32], align 4, !DIAssignID !5105
    #dbg_assign(i1 poison, !5094, !DIExpression(), !5105, ptr %12, !DIExpression(), !5106)
    #dbg_value(ptr %0, !5072, !DIExpression(), !5104)
    #dbg_value(i32 %1, !5073, !DIExpression(), !5104)
    #dbg_value(ptr %2, !5074, !DIExpression(), !5104)
    #dbg_value(ptr %3, !5075, !DIExpression(), !5104)
    #dbg_value(ptr %4, !5076, !DIExpression(), !5104)
    #dbg_value(ptr %5, !5077, !DIExpression(), !5104)
    #dbg_value(ptr %6, !5078, !DIExpression(), !5104)
    #dbg_value(ptr %7, !5079, !DIExpression(), !5104)
    #dbg_value(ptr poison, !5080, !DIExpression(), !5104)
    #dbg_value(ptr %8, !5081, !DIExpression(), !5104)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !5107
    #dbg_value(ptr %0, !5108, !DIExpression(), !5120)
    #dbg_value(i32 %1, !5113, !DIExpression(), !5120)
    #dbg_value(ptr %6, !5114, !DIExpression(), !5120)
    #dbg_value(float poison, !5116, !DIExpression(), !5120)
    #dbg_value(float poison, !5117, !DIExpression(), !5120)
    #dbg_value(float poison, !5118, !DIExpression(), !5120)
    #dbg_value(float poison, !5119, !DIExpression(), !5120)
  %13 = icmp eq ptr %6, null, !dbg !5123
  br i1 %13, label %54, label %14, !dbg !5125

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5126
  %16 = load float, ptr %15, align 4, !dbg !5127
    #dbg_value(float %16, !5118, !DIExpression(), !5120)
    #dbg_value(float %16, !5119, !DIExpression(), !5120)
  %17 = load float, ptr %0, align 4, !dbg !5128
    #dbg_value(float %17, !5116, !DIExpression(), !5120)
    #dbg_value(float %17, !5117, !DIExpression(), !5120)
    #dbg_value(i32 1, !5115, !DIExpression(), !5120)
  %18 = zext nneg i32 %1 to i64, !dbg !5129
  br label %19, !dbg !5132

19:                                               ; preds = %19, %14
  %20 = phi i64 [ 1, %14 ], [ %37, %19 ]
  %21 = phi float [ %16, %14 ], [ %36, %19 ]
  %22 = phi float [ %16, %14 ], [ %34, %19 ]
  %23 = phi float [ %17, %14 ], [ %30, %19 ]
  %24 = phi float [ %17, %14 ], [ %28, %19 ]
    #dbg_value(float %21, !5119, !DIExpression(), !5120)
    #dbg_value(float %22, !5118, !DIExpression(), !5120)
    #dbg_value(float %23, !5117, !DIExpression(), !5120)
    #dbg_value(float %24, !5116, !DIExpression(), !5120)
    #dbg_value(i64 %20, !5115, !DIExpression(), !5120)
  %25 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %20, !dbg !5133
  %26 = load float, ptr %25, align 4, !dbg !5133
    #dbg_value(float %24, !214, !DIExpression(), !5135)
    #dbg_value(float %26, !219, !DIExpression(), !5135)
  %27 = fcmp olt float %24, %26, !dbg !5137
  %28 = select i1 %27, float %24, float %26, !dbg !5138
    #dbg_value(float %28, !5116, !DIExpression(), !5120)
    #dbg_value(float %23, !228, !DIExpression(), !5139)
    #dbg_value(float %26, !231, !DIExpression(), !5139)
  %29 = fcmp ogt float %23, %26, !dbg !5141
  %30 = select i1 %29, float %23, float %26, !dbg !5142
    #dbg_value(float %30, !5117, !DIExpression(), !5120)
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 8, !dbg !5143
  %32 = load float, ptr %31, align 4, !dbg !5143
    #dbg_value(float %22, !214, !DIExpression(), !5144)
    #dbg_value(float %32, !219, !DIExpression(), !5144)
  %33 = fcmp olt float %22, %32, !dbg !5146
  %34 = select i1 %33, float %22, float %32, !dbg !5147
    #dbg_value(float %34, !5118, !DIExpression(), !5120)
    #dbg_value(float %21, !228, !DIExpression(), !5148)
    #dbg_value(float %32, !231, !DIExpression(), !5148)
  %35 = fcmp ogt float %21, %32, !dbg !5150
  %36 = select i1 %35, float %21, float %32, !dbg !5151
    #dbg_value(float %36, !5119, !DIExpression(), !5120)
  %37 = add nuw nsw i64 %20, 1, !dbg !5152
    #dbg_value(i64 %37, !5115, !DIExpression(), !5120)
  %38 = icmp eq i64 %37, %18, !dbg !5129
  br i1 %38, label %39, label %19, !dbg !5153, !llvm.loop !5154

39:                                               ; preds = %19
  %40 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !5157
  %41 = load float, ptr %40, align 4, !dbg !5157
  %42 = fcmp ugt float %28, %41, !dbg !5158
  br i1 %42, label %418, label %43, !dbg !5159

43:                                               ; preds = %39
  %44 = load float, ptr %6, align 4, !dbg !5160
  %45 = fcmp ult float %30, %44, !dbg !5161
  br i1 %45, label %418, label %46, !dbg !5162

46:                                               ; preds = %43
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !5163
  %48 = load float, ptr %47, align 4, !dbg !5163
  %49 = fcmp ugt float %34, %48, !dbg !5164
  br i1 %49, label %418, label %50, !dbg !5165

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !5166
  %52 = load float, ptr %51, align 4, !dbg !5166
  %53 = fcmp ult float %36, %52, !dbg !5167
  br i1 %53, label %418, label %54, !dbg !5168

54:                                               ; preds = %9, %50
  %55 = icmp eq ptr %2, null, !dbg !5169
  br i1 %55, label %173, label %56, !dbg !5170

56:                                               ; preds = %54
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %59 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %62 = icmp eq ptr %7, null
    #dbg_value(i32 0, !5083, !DIExpression(), !5104)
  %63 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %64 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %65 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %66 = zext nneg i32 %1 to i64, !dbg !5171
  br label %67, !dbg !5172

67:                                               ; preds = %136, %56
  %68 = phi i64 [ 0, %56 ], [ %137, %136 ]
    #dbg_value(i64 %68, !5083, !DIExpression(), !5104)
  %69 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %68, !dbg !5173
  %70 = load float, ptr %69, align 4, !dbg !5173
  %71 = getelementptr inbounds nuw i8, ptr %69, i64 4, !dbg !5174
  %72 = load float, ptr %71, align 4, !dbg !5174
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 8, !dbg !5175
  %74 = load float, ptr %73, align 4, !dbg !5175
    #dbg_value(ptr %2, !4098, !DIExpression(), !5176)
    #dbg_value(float %70, !4103, !DIExpression(), !5176)
    #dbg_value(float %72, !4104, !DIExpression(), !5176)
    #dbg_value(float %74, !4105, !DIExpression(), !5176)
  %75 = load float, ptr %57, align 4, !dbg !5178
  %76 = load float, ptr %58, align 4, !dbg !5179
  %77 = load float, ptr %2, align 4, !dbg !5180
  %78 = fsub float %70, %77, !dbg !5181
  %79 = fmul float %76, %78, !dbg !5182
  %80 = fadd float %75, %79, !dbg !5183
  %81 = load float, ptr %59, align 4, !dbg !5184
  %82 = load float, ptr %60, align 4, !dbg !5185
  %83 = fsub float %74, %82, !dbg !5186
  %84 = fmul float %81, %83, !dbg !5187
  %85 = fadd float %80, %84, !dbg !5188
  %86 = fsub float %72, %85, !dbg !5189
    #dbg_value(float %86, !4106, !DIExpression(), !5176)
  %87 = load float, ptr %61, align 4, !dbg !5190
  %88 = fmul float %87, 0x3FD6666660000000, !dbg !5191
  %89 = fadd float %88, 3.000000e+00, !dbg !5192
    #dbg_value(float %89, !4107, !DIExpression(), !5176)
  %90 = fmul float %87, 0x3FE3333320000000, !dbg !5193
  %91 = fadd float %90, 3.000000e+00, !dbg !5194
    #dbg_value(float %91, !4108, !DIExpression(), !5176)
  %92 = fneg float %89, !dbg !5195
  %93 = fcmp olt float %86, %92, !dbg !5196
  br i1 %93, label %94, label %103, !dbg !5197

94:                                               ; preds = %67
  %95 = fneg float %86, !dbg !5198
  %96 = fsub float %95, %89, !dbg !5199
  %97 = fdiv float %96, %89, !dbg !5200
  %98 = fsub float 1.000000e+00, %97, !dbg !5201
    #dbg_value(float %98, !1176, !DIExpression(), !5202)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !5202)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !5202)
  %99 = fcmp olt float %98, 0.000000e+00, !dbg !5204
  %100 = fcmp ogt float %98, 1.000000e+00, !dbg !5205
  %101 = select i1 %100, float 1.000000e+00, float %98, !dbg !5205
  %102 = select i1 %99, float 0.000000e+00, float %101, !dbg !5205
  br label %113, !dbg !5206

103:                                              ; preds = %67
  %104 = fcmp ogt float %86, %91, !dbg !5207
  br i1 %104, label %105, label %113, !dbg !5208

105:                                              ; preds = %103
  %106 = fsub float %86, %91, !dbg !5209
  %107 = fdiv float %106, %91, !dbg !5210
  %108 = fsub float 1.000000e+00, %107, !dbg !5211
    #dbg_value(float %108, !1176, !DIExpression(), !5212)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !5212)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !5212)
  %109 = fcmp olt float %108, 0.000000e+00, !dbg !5214
  %110 = fcmp ogt float %108, 1.000000e+00, !dbg !5215
  %111 = select i1 %110, float 1.000000e+00, float %108, !dbg !5215
  %112 = select i1 %109, float 0.000000e+00, float %111, !dbg !5215
  br label %113, !dbg !5216

113:                                              ; preds = %94, %103, %105
  %114 = phi float [ %102, %94 ], [ %112, %105 ], [ 1.000000e+00, %103 ], !dbg !5176
    #dbg_value(float %114, !5085, !DIExpression(), !5217)
  %115 = getelementptr inbounds nuw float, ptr %4, i64 %68, !dbg !5218
  %116 = load float, ptr %115, align 4, !dbg !5218
  %117 = fsub float 1.000000e+00, %116, !dbg !5219
  %118 = fmul float %114, %117, !dbg !5220
  %119 = fsub float 1.000000e+00, %118, !dbg !5221
    #dbg_value(float %119, !5090, !DIExpression(), !5217)
  %120 = getelementptr inbounds nuw float, ptr %3, i64 %68, !dbg !5222
  %121 = load float, ptr %120, align 4, !dbg !5222
  %122 = fmul float %114, %121, !dbg !5223
  %123 = fadd float %72, %122, !dbg !5224
  store float %123, ptr %71, align 4, !dbg !5225
  br i1 %62, label %124, label %138, !dbg !5226

124:                                              ; preds = %113
  %125 = getelementptr inbounds nuw i8, ptr %69, i64 16, !dbg !5227
  %126 = load float, ptr %125, align 4, !dbg !5229
  %127 = fmul float %119, %126, !dbg !5230
  store float %127, ptr %125, align 4, !dbg !5231
  %128 = getelementptr inbounds nuw i8, ptr %69, i64 20, !dbg !5232
  %129 = load float, ptr %128, align 4, !dbg !5233
  %130 = fmul float %119, %129, !dbg !5234
  store float %130, ptr %128, align 4, !dbg !5235
  %131 = getelementptr inbounds nuw i8, ptr %69, i64 24, !dbg !5236
  %132 = load float, ptr %131, align 4, !dbg !5237
  %133 = fmul float %119, %132, !dbg !5238
  store float %133, ptr %131, align 4, !dbg !5239
  %134 = add nuw nsw i64 %68, 1, !dbg !5240
    #dbg_value(i64 %134, !5083, !DIExpression(), !5104)
  %135 = icmp eq i64 %134, %66, !dbg !5171
  br i1 %135, label %173, label %136, !dbg !5241

136:                                              ; preds = %124, %138
  %137 = phi i64 [ %134, %124 ], [ %159, %138 ]
  br label %67, !dbg !5173

138:                                              ; preds = %113
  %139 = fmul float %119, 0x3FD851EB80000000, !dbg !5242
  %140 = fadd float %139, 0x3FE3D70A20000000, !dbg !5243
    #dbg_value(float %140, !5091, !DIExpression(), !5244)
  %141 = load float, ptr %63, align 8, !dbg !5245
  %142 = fmul float %140, %141, !dbg !5246
  %143 = getelementptr inbounds nuw i8, ptr %69, i64 16, !dbg !5247
  store float %142, ptr %143, align 4, !dbg !5248
  %144 = load float, ptr %64, align 4, !dbg !5249
  %145 = fmul float %140, %144, !dbg !5250
  %146 = getelementptr inbounds nuw i8, ptr %69, i64 20, !dbg !5251
  store float %145, ptr %146, align 4, !dbg !5252
  %147 = load float, ptr %65, align 8, !dbg !5253
  %148 = fmul float %140, %147, !dbg !5254
  %149 = getelementptr inbounds nuw i8, ptr %69, i64 24, !dbg !5255
  store float %148, ptr %149, align 4, !dbg !5256
  %150 = getelementptr inbounds nuw float, ptr %5, i64 %68, !dbg !5257
  %151 = load float, ptr %150, align 4, !dbg !5257
  %152 = fmul float %151, 1.280000e+02, !dbg !5258
  %153 = fmul float %114, %152, !dbg !5259
  %154 = getelementptr inbounds nuw i8, ptr %69, i64 28, !dbg !5260
  store float %153, ptr %154, align 4, !dbg !5261
  %155 = getelementptr inbounds nuw i8, ptr %69, i64 32, !dbg !5262
  %156 = getelementptr inbounds nuw i8, ptr %69, i64 36, !dbg !5263
    #dbg_value(ptr %2, !5264, !DIExpression(), !5273)
    #dbg_value(float %70, !5269, !DIExpression(), !5273)
    #dbg_value(float %74, !5270, !DIExpression(), !5273)
    #dbg_value(ptr %155, !5271, !DIExpression(), !5273)
    #dbg_value(ptr %156, !5272, !DIExpression(), !5273)
  %157 = fdiv float %70, 4.000000e+01, !dbg !5275
  store float %157, ptr %155, align 4, !dbg !5276
  %158 = fdiv float %74, 4.000000e+01, !dbg !5277
  store float %158, ptr %156, align 4, !dbg !5278
  %159 = add nuw nsw i64 %68, 1, !dbg !5279
    #dbg_value(i64 %159, !5083, !DIExpression(), !5104)
  %160 = icmp eq i64 %159, %66, !dbg !5280
  br i1 %160, label %161, label %136, !dbg !5281

161:                                              ; preds = %138, %167
  %162 = phi i64 [ %168, %167 ], [ 0, %138 ]
    #dbg_value(i64 %162, !5083, !DIExpression(), !5104)
  %163 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %162, !dbg !5282
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 28, !dbg !5282
  %165 = load float, ptr %164, align 4, !dbg !5282
  %166 = fcmp ogt float %165, 5.000000e-01, !dbg !5288
  br i1 %166, label %170, label %167, !dbg !5289

167:                                              ; preds = %161
  %168 = add nuw nsw i64 %162, 1, !dbg !5290
    #dbg_value(i64 %168, !5083, !DIExpression(), !5104)
  %169 = icmp eq i64 %168, %66, !dbg !5291
  br i1 %169, label %418, label %161, !dbg !5292, !llvm.loop !5293

170:                                              ; preds = %161
  %171 = trunc nuw nsw i64 %162 to i32
  %172 = icmp eq i32 %1, %171, !dbg !5296
  br i1 %172, label %418, label %173, !dbg !5298

173:                                              ; preds = %124, %54, %170
  %174 = phi i1 [ false, %54 ], [ true, %170 ], [ false, %124 ]
    #dbg_value(i32 1, !5083, !DIExpression(), !5104)
  %175 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %176 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %179 = getelementptr inbounds nuw i8, ptr %8, i64 32
  %180 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %181 = getelementptr inbounds nuw i8, ptr %8, i64 40
  %182 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %183 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %184 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %185 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %186 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %187 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %188 = getelementptr inbounds nuw i8, ptr %10, i64 36
  %189 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %190 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %191 = add nsw i32 %1, -1, !dbg !5299
  %192 = zext nneg i32 %191 to i64, !dbg !5300
  br label %193, !dbg !5299

193:                                              ; preds = %173, %414
  %194 = phi i64 [ 1, %173 ], [ %416, %414 ]
  %195 = phi i64 [ 2, %173 ], [ %415, %414 ]
    #dbg_value(i64 %194, !5083, !DIExpression(), !5104)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !5301
  store i32 0, ptr %12, align 4, !dbg !5302, !DIAssignID !5303
    #dbg_assign(i32 0, !5094, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5303, ptr %12, !DIExpression(), !5106)
  %196 = trunc nuw nsw i64 %194 to i32, !dbg !5302
  store i32 %196, ptr %175, align 4, !dbg !5302, !DIAssignID !5304
    #dbg_assign(i64 %194, !5094, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5304, ptr %175, !DIExpression(), !5106)
  %197 = trunc nuw nsw i64 %195 to i32, !dbg !5302
  store i32 %197, ptr %176, align 4, !dbg !5302, !DIAssignID !5305
    #dbg_assign(i64 %195, !5094, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5305, ptr %176, !DIExpression(), !5106)
  %198 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %194, !dbg !5306
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 4, !dbg !5306
  %200 = load float, ptr %199, align 4, !dbg !5306
  %201 = load float, ptr %177, align 4, !dbg !5307
  %202 = fsub float %200, %201, !dbg !5308
  %203 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %195, !dbg !5309
  %204 = getelementptr inbounds nuw i8, ptr %203, i64 8, !dbg !5309
  %205 = load float, ptr %204, align 4, !dbg !5309
  %206 = load float, ptr %178, align 4, !dbg !5310
  %207 = fsub float %205, %206, !dbg !5311
  %208 = fmul float %202, %207, !dbg !5312
  %209 = getelementptr inbounds nuw i8, ptr %198, i64 8, !dbg !5313
  %210 = load float, ptr %209, align 4, !dbg !5313
  %211 = fsub float %210, %206, !dbg !5314
  %212 = getelementptr inbounds nuw i8, ptr %203, i64 4, !dbg !5315
  %213 = load float, ptr %212, align 4, !dbg !5315
  %214 = fsub float %213, %201, !dbg !5316
  %215 = fmul float %211, %214, !dbg !5317
  %216 = fsub float %208, %215, !dbg !5318
    #dbg_value(float %216, !5099, !DIExpression(), !5106)
  %217 = load float, ptr %203, align 4, !dbg !5319
  %218 = load float, ptr %0, align 4, !dbg !5320
  %219 = fsub float %217, %218, !dbg !5321
  %220 = fmul float %211, %219, !dbg !5322
  %221 = load float, ptr %198, align 4, !dbg !5323
  %222 = fsub float %221, %218, !dbg !5324
  %223 = fmul float %207, %222, !dbg !5325
  %224 = fsub float %220, %223, !dbg !5326
    #dbg_value(float %224, !5100, !DIExpression(), !5106)
  %225 = fmul float %214, %222, !dbg !5327
  %226 = fmul float %202, %219, !dbg !5328
  %227 = fsub float %225, %226, !dbg !5329
    #dbg_value(float %227, !5101, !DIExpression(), !5106)
  %228 = fmul float %216, %216, !dbg !5330
  %229 = fmul float %224, %224, !dbg !5332
  %230 = fadd float %228, %229, !dbg !5333
  %231 = fmul float %227, %227, !dbg !5334
  %232 = fadd float %231, %230, !dbg !5335
  %233 = fcmp olt float %232, 0x3D71979980000000, !dbg !5336
  br i1 %233, label %414, label %234, !dbg !5337

234:                                              ; preds = %193, %234
  %235 = phi i64 [ %384, %234 ], [ 0, %193 ]
    #dbg_value(i64 %235, !5084, !DIExpression(), !5104)
  %236 = mul nuw nsw i64 %235, 48, !dbg !5338
  %237 = getelementptr inbounds nuw i8, ptr %11, i64 %236, !dbg !5338
  %238 = getelementptr inbounds nuw i32, ptr %12, i64 %235, !dbg !5341
  %239 = load i32, ptr %238, align 4, !dbg !5341
  %240 = sext i32 %239 to i64, !dbg !5342
  %241 = getelementptr inbounds [12 x float], ptr %0, i64 %240, !dbg !5342
    #dbg_value(ptr %237, !4221, !DIExpression(), !5343)
    #dbg_value(ptr %241, !4226, !DIExpression(), !5343)
    #dbg_value(ptr %241, !4230, !DIExpression(), !5343)
    #dbg_value(ptr %237, !4228, !DIExpression(), !5343)
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5343)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 1, !dbg !5345
    #dbg_value(ptr %242, !4230, !DIExpression(), !5343)
  %243 = load i8, ptr %241, align 1, !dbg !5346
  %244 = getelementptr inbounds nuw i8, ptr %237, i64 1, !dbg !5347
    #dbg_value(ptr %244, !4228, !DIExpression(), !5343)
  store i8 %243, ptr %237, align 16, !dbg !5348
  %245 = getelementptr inbounds nuw i8, ptr %241, i64 2, !dbg !5349
    #dbg_value(ptr %245, !4230, !DIExpression(), !5343)
  %246 = load i8, ptr %242, align 1, !dbg !5350
  %247 = getelementptr inbounds nuw i8, ptr %237, i64 2, !dbg !5351
    #dbg_value(ptr %247, !4228, !DIExpression(), !5343)
  store i8 %246, ptr %244, align 1, !dbg !5352
  %248 = getelementptr inbounds nuw i8, ptr %241, i64 3, !dbg !5353
    #dbg_value(ptr %248, !4230, !DIExpression(), !5343)
  %249 = load i8, ptr %245, align 1, !dbg !5354
  %250 = getelementptr inbounds nuw i8, ptr %237, i64 3, !dbg !5355
    #dbg_value(ptr %250, !4228, !DIExpression(), !5343)
  store i8 %249, ptr %247, align 2, !dbg !5356
  %251 = getelementptr inbounds nuw i8, ptr %241, i64 4, !dbg !5357
    #dbg_value(ptr %251, !4230, !DIExpression(), !5343)
  %252 = load i8, ptr %248, align 1, !dbg !5358
  %253 = getelementptr inbounds nuw i8, ptr %237, i64 4, !dbg !5359
    #dbg_value(ptr %253, !4228, !DIExpression(), !5343)
  store i8 %252, ptr %250, align 1, !dbg !5360
  %254 = getelementptr inbounds nuw i8, ptr %241, i64 5, !dbg !5361
    #dbg_value(ptr %254, !4230, !DIExpression(), !5343)
  %255 = load i8, ptr %251, align 1, !dbg !5362
  %256 = getelementptr inbounds nuw i8, ptr %237, i64 5, !dbg !5363
    #dbg_value(ptr %256, !4228, !DIExpression(), !5343)
  store i8 %255, ptr %253, align 4, !dbg !5364
  %257 = getelementptr inbounds nuw i8, ptr %241, i64 6, !dbg !5365
    #dbg_value(ptr %257, !4230, !DIExpression(), !5343)
  %258 = load i8, ptr %254, align 1, !dbg !5366
  %259 = getelementptr inbounds nuw i8, ptr %237, i64 6, !dbg !5367
    #dbg_value(ptr %259, !4228, !DIExpression(), !5343)
  store i8 %258, ptr %256, align 1, !dbg !5368
  %260 = getelementptr inbounds nuw i8, ptr %241, i64 7, !dbg !5369
    #dbg_value(ptr %260, !4230, !DIExpression(), !5343)
  %261 = load i8, ptr %257, align 1, !dbg !5370
  %262 = getelementptr inbounds nuw i8, ptr %237, i64 7, !dbg !5371
    #dbg_value(ptr %262, !4228, !DIExpression(), !5343)
  store i8 %261, ptr %259, align 2, !dbg !5372
  %263 = getelementptr inbounds nuw i8, ptr %241, i64 8, !dbg !5373
    #dbg_value(ptr %263, !4230, !DIExpression(), !5343)
  %264 = load i8, ptr %260, align 1, !dbg !5374
  %265 = getelementptr inbounds nuw i8, ptr %237, i64 8, !dbg !5375
    #dbg_value(ptr %265, !4228, !DIExpression(), !5343)
  store i8 %264, ptr %262, align 1, !dbg !5376
  %266 = getelementptr inbounds nuw i8, ptr %241, i64 9, !dbg !5377
    #dbg_value(ptr %266, !4230, !DIExpression(), !5343)
  %267 = load i8, ptr %263, align 1, !dbg !5378
  %268 = getelementptr inbounds nuw i8, ptr %237, i64 9, !dbg !5379
    #dbg_value(ptr %268, !4228, !DIExpression(), !5343)
  store i8 %267, ptr %265, align 8, !dbg !5380
  %269 = getelementptr inbounds nuw i8, ptr %241, i64 10, !dbg !5381
    #dbg_value(ptr %269, !4230, !DIExpression(), !5343)
  %270 = load i8, ptr %266, align 1, !dbg !5382
  %271 = getelementptr inbounds nuw i8, ptr %237, i64 10, !dbg !5383
    #dbg_value(ptr %271, !4228, !DIExpression(), !5343)
  store i8 %270, ptr %268, align 1, !dbg !5384
  %272 = getelementptr inbounds nuw i8, ptr %241, i64 11, !dbg !5385
    #dbg_value(ptr %272, !4230, !DIExpression(), !5343)
  %273 = load i8, ptr %269, align 1, !dbg !5386
  %274 = getelementptr inbounds nuw i8, ptr %237, i64 11, !dbg !5387
    #dbg_value(ptr %274, !4228, !DIExpression(), !5343)
  store i8 %273, ptr %271, align 2, !dbg !5388
  %275 = getelementptr inbounds nuw i8, ptr %241, i64 12, !dbg !5389
    #dbg_value(ptr %275, !4230, !DIExpression(), !5343)
  %276 = load i8, ptr %272, align 1, !dbg !5390
  %277 = getelementptr inbounds nuw i8, ptr %237, i64 12, !dbg !5391
    #dbg_value(ptr %277, !4228, !DIExpression(), !5343)
  store i8 %276, ptr %274, align 1, !dbg !5392
  %278 = getelementptr inbounds nuw i8, ptr %241, i64 13, !dbg !5393
    #dbg_value(ptr %278, !4230, !DIExpression(), !5343)
  %279 = load i8, ptr %275, align 1, !dbg !5394
  %280 = getelementptr inbounds nuw i8, ptr %237, i64 13, !dbg !5395
    #dbg_value(ptr %280, !4228, !DIExpression(), !5343)
  store i8 %279, ptr %277, align 4, !dbg !5396
  %281 = getelementptr inbounds nuw i8, ptr %241, i64 14, !dbg !5397
    #dbg_value(ptr %281, !4230, !DIExpression(), !5343)
  %282 = load i8, ptr %278, align 1, !dbg !5398
  %283 = getelementptr inbounds nuw i8, ptr %237, i64 14, !dbg !5399
    #dbg_value(ptr %283, !4228, !DIExpression(), !5343)
  store i8 %282, ptr %280, align 1, !dbg !5400
  %284 = getelementptr inbounds nuw i8, ptr %241, i64 15, !dbg !5401
    #dbg_value(ptr %284, !4230, !DIExpression(), !5343)
  %285 = load i8, ptr %281, align 1, !dbg !5402
  %286 = getelementptr inbounds nuw i8, ptr %237, i64 15, !dbg !5403
    #dbg_value(ptr %286, !4228, !DIExpression(), !5343)
  store i8 %285, ptr %283, align 2, !dbg !5404
  %287 = getelementptr inbounds nuw i8, ptr %241, i64 16, !dbg !5405
    #dbg_value(ptr %287, !4230, !DIExpression(), !5343)
  %288 = load i8, ptr %284, align 1, !dbg !5406
  %289 = getelementptr inbounds nuw i8, ptr %237, i64 16, !dbg !5407
    #dbg_value(ptr %289, !4228, !DIExpression(), !5343)
  store i8 %288, ptr %286, align 1, !dbg !5408
  %290 = getelementptr inbounds nuw i8, ptr %241, i64 17, !dbg !5409
    #dbg_value(ptr %290, !4230, !DIExpression(), !5343)
  %291 = load i8, ptr %287, align 1, !dbg !5410
  %292 = getelementptr inbounds nuw i8, ptr %237, i64 17, !dbg !5411
    #dbg_value(ptr %292, !4228, !DIExpression(), !5343)
  store i8 %291, ptr %289, align 16, !dbg !5412
  %293 = getelementptr inbounds nuw i8, ptr %241, i64 18, !dbg !5413
    #dbg_value(ptr %293, !4230, !DIExpression(), !5343)
  %294 = load i8, ptr %290, align 1, !dbg !5414
  %295 = getelementptr inbounds nuw i8, ptr %237, i64 18, !dbg !5415
    #dbg_value(ptr %295, !4228, !DIExpression(), !5343)
  store i8 %294, ptr %292, align 1, !dbg !5416
  %296 = getelementptr inbounds nuw i8, ptr %241, i64 19, !dbg !5417
    #dbg_value(ptr %296, !4230, !DIExpression(), !5343)
  %297 = load i8, ptr %293, align 1, !dbg !5418
  %298 = getelementptr inbounds nuw i8, ptr %237, i64 19, !dbg !5419
    #dbg_value(ptr %298, !4228, !DIExpression(), !5343)
  store i8 %297, ptr %295, align 2, !dbg !5420
  %299 = getelementptr inbounds nuw i8, ptr %241, i64 20, !dbg !5421
    #dbg_value(ptr %299, !4230, !DIExpression(), !5343)
  %300 = load i8, ptr %296, align 1, !dbg !5422
  %301 = getelementptr inbounds nuw i8, ptr %237, i64 20, !dbg !5423
    #dbg_value(ptr %301, !4228, !DIExpression(), !5343)
  store i8 %300, ptr %298, align 1, !dbg !5424
  %302 = getelementptr inbounds nuw i8, ptr %241, i64 21, !dbg !5425
    #dbg_value(ptr %302, !4230, !DIExpression(), !5343)
  %303 = load i8, ptr %299, align 1, !dbg !5426
  %304 = getelementptr inbounds nuw i8, ptr %237, i64 21, !dbg !5427
    #dbg_value(ptr %304, !4228, !DIExpression(), !5343)
  store i8 %303, ptr %301, align 4, !dbg !5428
  %305 = getelementptr inbounds nuw i8, ptr %241, i64 22, !dbg !5429
    #dbg_value(ptr %305, !4230, !DIExpression(), !5343)
  %306 = load i8, ptr %302, align 1, !dbg !5430
  %307 = getelementptr inbounds nuw i8, ptr %237, i64 22, !dbg !5431
    #dbg_value(ptr %307, !4228, !DIExpression(), !5343)
  store i8 %306, ptr %304, align 1, !dbg !5432
  %308 = getelementptr inbounds nuw i8, ptr %241, i64 23, !dbg !5433
    #dbg_value(ptr %308, !4230, !DIExpression(), !5343)
  %309 = load i8, ptr %305, align 1, !dbg !5434
  %310 = getelementptr inbounds nuw i8, ptr %237, i64 23, !dbg !5435
    #dbg_value(ptr %310, !4228, !DIExpression(), !5343)
  store i8 %309, ptr %307, align 2, !dbg !5436
  %311 = getelementptr inbounds nuw i8, ptr %241, i64 24, !dbg !5437
    #dbg_value(ptr %311, !4230, !DIExpression(), !5343)
  %312 = load i8, ptr %308, align 1, !dbg !5438
  %313 = getelementptr inbounds nuw i8, ptr %237, i64 24, !dbg !5439
    #dbg_value(ptr %313, !4228, !DIExpression(), !5343)
  store i8 %312, ptr %310, align 1, !dbg !5440
  %314 = getelementptr inbounds nuw i8, ptr %241, i64 25, !dbg !5441
    #dbg_value(ptr %314, !4230, !DIExpression(), !5343)
  %315 = load i8, ptr %311, align 1, !dbg !5442
  %316 = getelementptr inbounds nuw i8, ptr %237, i64 25, !dbg !5443
    #dbg_value(ptr %316, !4228, !DIExpression(), !5343)
  store i8 %315, ptr %313, align 8, !dbg !5444
  %317 = getelementptr inbounds nuw i8, ptr %241, i64 26, !dbg !5445
    #dbg_value(ptr %317, !4230, !DIExpression(), !5343)
  %318 = load i8, ptr %314, align 1, !dbg !5446
  %319 = getelementptr inbounds nuw i8, ptr %237, i64 26, !dbg !5447
    #dbg_value(ptr %319, !4228, !DIExpression(), !5343)
  store i8 %318, ptr %316, align 1, !dbg !5448
  %320 = getelementptr inbounds nuw i8, ptr %241, i64 27, !dbg !5449
    #dbg_value(ptr %320, !4230, !DIExpression(), !5343)
  %321 = load i8, ptr %317, align 1, !dbg !5450
  %322 = getelementptr inbounds nuw i8, ptr %237, i64 27, !dbg !5451
    #dbg_value(ptr %322, !4228, !DIExpression(), !5343)
  store i8 %321, ptr %319, align 2, !dbg !5452
  %323 = getelementptr inbounds nuw i8, ptr %241, i64 28, !dbg !5453
    #dbg_value(ptr %323, !4230, !DIExpression(), !5343)
  %324 = load i8, ptr %320, align 1, !dbg !5454
  %325 = getelementptr inbounds nuw i8, ptr %237, i64 28, !dbg !5455
    #dbg_value(ptr %325, !4228, !DIExpression(), !5343)
  store i8 %324, ptr %322, align 1, !dbg !5456
  %326 = getelementptr inbounds nuw i8, ptr %241, i64 29, !dbg !5457
    #dbg_value(ptr %326, !4230, !DIExpression(), !5343)
  %327 = load i8, ptr %323, align 1, !dbg !5458
  %328 = getelementptr inbounds nuw i8, ptr %237, i64 29, !dbg !5459
    #dbg_value(ptr %328, !4228, !DIExpression(), !5343)
  store i8 %327, ptr %325, align 4, !dbg !5460
  %329 = getelementptr inbounds nuw i8, ptr %241, i64 30, !dbg !5461
    #dbg_value(ptr %329, !4230, !DIExpression(), !5343)
  %330 = load i8, ptr %326, align 1, !dbg !5462
  %331 = getelementptr inbounds nuw i8, ptr %237, i64 30, !dbg !5463
    #dbg_value(ptr %331, !4228, !DIExpression(), !5343)
  store i8 %330, ptr %328, align 1, !dbg !5464
  %332 = getelementptr inbounds nuw i8, ptr %241, i64 31, !dbg !5465
    #dbg_value(ptr %332, !4230, !DIExpression(), !5343)
  %333 = load i8, ptr %329, align 1, !dbg !5466
  %334 = getelementptr inbounds nuw i8, ptr %237, i64 31, !dbg !5467
    #dbg_value(ptr %334, !4228, !DIExpression(), !5343)
  store i8 %333, ptr %331, align 2, !dbg !5468
  %335 = getelementptr inbounds nuw i8, ptr %241, i64 32, !dbg !5469
    #dbg_value(ptr %335, !4230, !DIExpression(), !5343)
  %336 = load i8, ptr %332, align 1, !dbg !5470
  %337 = getelementptr inbounds nuw i8, ptr %237, i64 32, !dbg !5471
    #dbg_value(ptr %337, !4228, !DIExpression(), !5343)
  store i8 %336, ptr %334, align 1, !dbg !5472
  %338 = getelementptr inbounds nuw i8, ptr %241, i64 33, !dbg !5473
    #dbg_value(ptr %338, !4230, !DIExpression(), !5343)
  %339 = load i8, ptr %335, align 1, !dbg !5474
  %340 = getelementptr inbounds nuw i8, ptr %237, i64 33, !dbg !5475
    #dbg_value(ptr %340, !4228, !DIExpression(), !5343)
  store i8 %339, ptr %337, align 16, !dbg !5476
  %341 = getelementptr inbounds nuw i8, ptr %241, i64 34, !dbg !5477
    #dbg_value(ptr %341, !4230, !DIExpression(), !5343)
  %342 = load i8, ptr %338, align 1, !dbg !5478
  %343 = getelementptr inbounds nuw i8, ptr %237, i64 34, !dbg !5479
    #dbg_value(ptr %343, !4228, !DIExpression(), !5343)
  store i8 %342, ptr %340, align 1, !dbg !5480
  %344 = getelementptr inbounds nuw i8, ptr %241, i64 35, !dbg !5481
    #dbg_value(ptr %344, !4230, !DIExpression(), !5343)
  %345 = load i8, ptr %341, align 1, !dbg !5482
  %346 = getelementptr inbounds nuw i8, ptr %237, i64 35, !dbg !5483
    #dbg_value(ptr %346, !4228, !DIExpression(), !5343)
  store i8 %345, ptr %343, align 2, !dbg !5484
  %347 = getelementptr inbounds nuw i8, ptr %241, i64 36, !dbg !5485
    #dbg_value(ptr %347, !4230, !DIExpression(), !5343)
  %348 = load i8, ptr %344, align 1, !dbg !5486
  %349 = getelementptr inbounds nuw i8, ptr %237, i64 36, !dbg !5487
    #dbg_value(ptr %349, !4228, !DIExpression(), !5343)
  store i8 %348, ptr %346, align 1, !dbg !5488
  %350 = getelementptr inbounds nuw i8, ptr %241, i64 37, !dbg !5489
    #dbg_value(ptr %350, !4230, !DIExpression(), !5343)
  %351 = load i8, ptr %347, align 1, !dbg !5490
  %352 = getelementptr inbounds nuw i8, ptr %237, i64 37, !dbg !5491
    #dbg_value(ptr %352, !4228, !DIExpression(), !5343)
  store i8 %351, ptr %349, align 4, !dbg !5492
  %353 = getelementptr inbounds nuw i8, ptr %241, i64 38, !dbg !5493
    #dbg_value(ptr %353, !4230, !DIExpression(), !5343)
  %354 = load i8, ptr %350, align 1, !dbg !5494
  %355 = getelementptr inbounds nuw i8, ptr %237, i64 38, !dbg !5495
    #dbg_value(ptr %355, !4228, !DIExpression(), !5343)
  store i8 %354, ptr %352, align 1, !dbg !5496
  %356 = getelementptr inbounds nuw i8, ptr %241, i64 39, !dbg !5497
    #dbg_value(ptr %356, !4230, !DIExpression(), !5343)
  %357 = load i8, ptr %353, align 1, !dbg !5498
  %358 = getelementptr inbounds nuw i8, ptr %237, i64 39, !dbg !5499
    #dbg_value(ptr %358, !4228, !DIExpression(), !5343)
  store i8 %357, ptr %355, align 2, !dbg !5500
  %359 = getelementptr inbounds nuw i8, ptr %241, i64 40, !dbg !5501
    #dbg_value(ptr %359, !4230, !DIExpression(), !5343)
  %360 = load i8, ptr %356, align 1, !dbg !5502
  %361 = getelementptr inbounds nuw i8, ptr %237, i64 40, !dbg !5503
    #dbg_value(ptr %361, !4228, !DIExpression(), !5343)
  store i8 %360, ptr %358, align 1, !dbg !5504
  %362 = getelementptr inbounds nuw i8, ptr %241, i64 41, !dbg !5505
    #dbg_value(ptr %362, !4230, !DIExpression(), !5343)
  %363 = load i8, ptr %359, align 1, !dbg !5506
  %364 = getelementptr inbounds nuw i8, ptr %237, i64 41, !dbg !5507
    #dbg_value(ptr %364, !4228, !DIExpression(), !5343)
  store i8 %363, ptr %361, align 8, !dbg !5508
  %365 = getelementptr inbounds nuw i8, ptr %241, i64 42, !dbg !5509
    #dbg_value(ptr %365, !4230, !DIExpression(), !5343)
  %366 = load i8, ptr %362, align 1, !dbg !5510
  %367 = getelementptr inbounds nuw i8, ptr %237, i64 42, !dbg !5511
    #dbg_value(ptr %367, !4228, !DIExpression(), !5343)
  store i8 %366, ptr %364, align 1, !dbg !5512
  %368 = getelementptr inbounds nuw i8, ptr %241, i64 43, !dbg !5513
    #dbg_value(ptr %368, !4230, !DIExpression(), !5343)
  %369 = load i8, ptr %365, align 1, !dbg !5514
  %370 = getelementptr inbounds nuw i8, ptr %237, i64 43, !dbg !5515
    #dbg_value(ptr %370, !4228, !DIExpression(), !5343)
  store i8 %369, ptr %367, align 2, !dbg !5516
  %371 = getelementptr inbounds nuw i8, ptr %241, i64 44, !dbg !5517
    #dbg_value(ptr %371, !4230, !DIExpression(), !5343)
  %372 = load i8, ptr %368, align 1, !dbg !5518
  %373 = getelementptr inbounds nuw i8, ptr %237, i64 44, !dbg !5519
    #dbg_value(ptr %373, !4228, !DIExpression(), !5343)
  store i8 %372, ptr %370, align 1, !dbg !5520
  %374 = getelementptr inbounds nuw i8, ptr %241, i64 45, !dbg !5521
    #dbg_value(ptr %374, !4230, !DIExpression(), !5343)
  %375 = load i8, ptr %371, align 1, !dbg !5522
  %376 = getelementptr inbounds nuw i8, ptr %237, i64 45, !dbg !5523
    #dbg_value(ptr %376, !4228, !DIExpression(), !5343)
  store i8 %375, ptr %373, align 4, !dbg !5524
  %377 = getelementptr inbounds nuw i8, ptr %241, i64 46, !dbg !5525
    #dbg_value(ptr %377, !4230, !DIExpression(), !5343)
  %378 = load i8, ptr %374, align 1, !dbg !5526
  %379 = getelementptr inbounds nuw i8, ptr %237, i64 46, !dbg !5527
    #dbg_value(ptr %379, !4228, !DIExpression(), !5343)
  store i8 %378, ptr %376, align 1, !dbg !5528
  %380 = getelementptr inbounds nuw i8, ptr %241, i64 47, !dbg !5529
    #dbg_value(ptr %380, !4230, !DIExpression(), !5343)
  %381 = load i8, ptr %377, align 1, !dbg !5530
  %382 = getelementptr inbounds nuw i8, ptr %237, i64 47, !dbg !5531
    #dbg_value(ptr %382, !4228, !DIExpression(), !5343)
  store i8 %381, ptr %379, align 2, !dbg !5532
    #dbg_value(ptr %380, !4230, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !5343)
  %383 = load i8, ptr %380, align 1, !dbg !5533
    #dbg_value(ptr %382, !4228, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !5343)
  store i8 %383, ptr %382, align 1, !dbg !5534
    #dbg_value(i32 poison, !4227, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5343)
  %384 = add nuw nsw i64 %235, 1, !dbg !5535
    #dbg_value(i64 %384, !5084, !DIExpression(), !5104)
  %385 = icmp eq i64 %384, 3, !dbg !5536
  br i1 %385, label %386, label %234, !dbg !5537, !llvm.loop !5538

386:                                              ; preds = %234
  br i1 %174, label %387, label %390, !dbg !5541

387:                                              ; preds = %386
  %388 = load ptr, ptr %7, align 8, !dbg !5543
  %389 = load ptr, ptr %190, align 8, !dbg !5544
  call void %388(ptr noundef nonnull %11, ptr noundef %389) #14, !dbg !5543
  br label %414, !dbg !5543

390:                                              ; preds = %386
    #dbg_value(ptr %11, !5545, !DIExpression(), !5551)
    #dbg_value(ptr %8, !5548, !DIExpression(), !5551)
    #dbg_value(ptr %8, !5549, !DIExpression(), !5551)
  %391 = load ptr, ptr %8, align 8, !dbg !5553
  %392 = load i32, ptr %179, align 8, !dbg !5554
  %393 = load ptr, ptr %180, align 8, !dbg !5555
  %394 = load ptr, ptr %181, align 8, !dbg !5556
  %395 = load ptr, ptr %182, align 8, !dbg !5557
  %396 = load ptr, ptr %183, align 8, !dbg !5558
    #dbg_assign(i1 poison, !5559, !DIExpression(), !5102, ptr %10, !DIExpression(), !5575)
    #dbg_value(ptr %391, !5567, !DIExpression(), !5577)
    #dbg_value(ptr %11, !5568, !DIExpression(), !5577)
    #dbg_value(i32 %392, !5569, !DIExpression(), !5577)
    #dbg_value(ptr %393, !5570, !DIExpression(), !5577)
    #dbg_value(ptr %394, !5571, !DIExpression(), !5577)
    #dbg_value(ptr %395, !5572, !DIExpression(), !5577)
    #dbg_value(ptr %396, !5573, !DIExpression(), !5577)
    #dbg_value(i32 %392, !5574, !DIExpression(), !5577)
  %397 = getelementptr inbounds nuw i8, ptr %391, i64 4
  %398 = getelementptr inbounds nuw i8, ptr %391, i64 16
  %399 = sext i32 %392 to i64, !dbg !5578
  br label %400, !dbg !5578

400:                                              ; preds = %405, %390
  %401 = phi i64 [ %406, %405 ], [ %399, %390 ], !dbg !5579
    #dbg_value(i64 %401, !5574, !DIExpression(), !5577)
  %402 = load i32, ptr %397, align 4, !dbg !5580
  %403 = sext i32 %402 to i64, !dbg !5581
  %404 = icmp slt i64 %401, %403, !dbg !5581
  br i1 %404, label %405, label %411, !dbg !5582

405:                                              ; preds = %400
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !5583
  store ptr %391, ptr %10, align 8, !dbg !5584, !DIAssignID !5585
    #dbg_assign(ptr %391, !5559, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !5585, ptr %10, !DIExpression(), !5575)
  store ptr %395, ptr %184, align 8, !dbg !5584, !DIAssignID !5586
    #dbg_assign(ptr %395, !5559, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !5586, ptr %184, !DIExpression(), !5575)
  store ptr %396, ptr %185, align 8, !dbg !5584, !DIAssignID !5587
    #dbg_assign(ptr %396, !5559, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !5587, ptr %185, !DIExpression(), !5575)
  store ptr %393, ptr %186, align 8, !dbg !5584, !DIAssignID !5588
    #dbg_assign(ptr %393, !5559, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !5588, ptr %186, !DIExpression(), !5575)
  %406 = add nsw i64 %401, 1, !dbg !5589
  %407 = trunc nsw i64 %406 to i32, !dbg !5584
  store i32 %407, ptr %187, align 8, !dbg !5584, !DIAssignID !5590
    #dbg_assign(i64 %406, !5559, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5590, ptr %187, !DIExpression(), !5575)
  store i32 0, ptr %188, align 4, !dbg !5591, !DIAssignID !5592
    #dbg_assign(i32 0, !5559, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5592, ptr %188, !DIExpression(), !5575)
  store ptr %394, ptr %189, align 8, !dbg !5584, !DIAssignID !5593
    #dbg_assign(ptr %394, !5559, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !5593, ptr %189, !DIExpression(), !5575)
  %408 = getelementptr inbounds %struct.TdScar, ptr %398, i64 %401, !dbg !5594
  %409 = call fastcc i32 @td_remesh_one(ptr noundef nonnull %408, ptr noundef nonnull %11, ptr noundef %393, ptr noundef %394, ptr noundef %10) #15, !dbg !5596
  %410 = icmp eq i32 %409, 0, !dbg !5597
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !5598
  br i1 %410, label %400, label %414

411:                                              ; preds = %400
  %412 = icmp eq ptr %394, null, !dbg !5599
  br i1 %412, label %413, label %414, !dbg !5601

413:                                              ; preds = %411
  call void %395(ptr noundef nonnull %11, ptr noundef %396) #14, !dbg !5602
  br label %414, !dbg !5602

414:                                              ; preds = %405, %413, %411, %387, %193
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !5603
    #dbg_value(i64 %195, !5083, !DIExpression(), !5104)
  %415 = add nuw nsw i64 %195, 1, !dbg !5604
  %416 = add nuw nsw i64 %194, 1, !dbg !5605
  %417 = icmp eq i64 %416, %192, !dbg !5300
  br i1 %417, label %418, label %193, !dbg !5605, !llvm.loop !5606

418:                                              ; preds = %167, %414, %39, %43, %46, %170, %50
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !5609
  ret void, !dbg !5610
}

declare !dbg !5611 dso_local float @ceilf(float noundef) local_unnamed_addr #1

declare !dbg !5612 dso_local float @floorf(float noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal fastcc float @td_profile(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, ptr noundef nonnull writeonly captures(none) initializes((0, 4)) %3, ptr noundef nonnull writeonly captures(none) initializes((0, 4)) %4) unnamed_addr #0 !dbg !5613 {
    #dbg_value(ptr %0, !5617, !DIExpression(), !5633)
    #dbg_value(float %1, !5618, !DIExpression(), !5633)
    #dbg_value(float %2, !5619, !DIExpression(), !5633)
    #dbg_value(ptr %3, !5620, !DIExpression(), !5633)
    #dbg_value(ptr %4, !5621, !DIExpression(), !5633)
    #dbg_value(ptr %0, !1150, !DIExpression(), !5634)
    #dbg_value(float %1, !1155, !DIExpression(), !5634)
    #dbg_value(float %2, !1156, !DIExpression(), !5634)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5636
  %7 = load float, ptr %6, align 4, !dbg !5636
  %8 = load float, ptr %0, align 4, !dbg !5637
  %9 = fsub float %7, %8, !dbg !5638
    #dbg_value(float %9, !1157, !DIExpression(), !5634)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !5639
  %11 = load float, ptr %10, align 4, !dbg !5639
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5640
  %13 = load float, ptr %12, align 4, !dbg !5640
  %14 = fsub float %11, %13, !dbg !5641
    #dbg_value(float %14, !1158, !DIExpression(), !5634)
  %15 = fmul float %9, %9, !dbg !5642
  %16 = fmul float %14, %14, !dbg !5643
  %17 = fadd float %15, %16, !dbg !5644
    #dbg_value(float %17, !1159, !DIExpression(), !5634)
  %18 = fcmp ogt float %17, 0x3F50624DC0000000, !dbg !5645
  br i1 %18, label %19, label %30, !dbg !5646

19:                                               ; preds = %5
  %20 = fsub float %1, %8, !dbg !5647
  %21 = fmul float %20, %9, !dbg !5648
  %22 = fsub float %2, %13, !dbg !5649
  %23 = fmul float %22, %14, !dbg !5650
  %24 = fadd float %21, %23, !dbg !5651
  %25 = fdiv float %24, %17, !dbg !5652
    #dbg_value(float %25, !1176, !DIExpression(), !5653)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !5653)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !5653)
  %26 = fcmp olt float %25, 0.000000e+00, !dbg !5655
  %27 = fcmp ogt float %25, 1.000000e+00, !dbg !5656
  %28 = select i1 %27, float 1.000000e+00, float %25, !dbg !5656
  %29 = select i1 %26, float 0.000000e+00, float %28, !dbg !5656
  br label %30, !dbg !5657

30:                                               ; preds = %5, %19
  %31 = phi float [ %29, %19 ], [ 0.000000e+00, %5 ], !dbg !5658
    #dbg_value(float %31, !1160, !DIExpression(), !5634)
  %32 = fmul float %9, %31, !dbg !5659
  %33 = fadd float %8, %32, !dbg !5660
  %34 = fsub float %1, %33, !dbg !5661
    #dbg_value(float %34, !1155, !DIExpression(), !5634)
  %35 = fmul float %14, %31, !dbg !5662
  %36 = fadd float %13, %35, !dbg !5663
  %37 = fsub float %2, %36, !dbg !5664
    #dbg_value(float %37, !1156, !DIExpression(), !5634)
  %38 = fmul float %34, %34, !dbg !5665
  %39 = fmul float %37, %37, !dbg !5666
  %40 = fadd float %38, %39, !dbg !5667
  %41 = tail call float @sqrtf(float noundef %40) #14, !dbg !5668
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !5669
  %43 = load float, ptr %42, align 4, !dbg !5669
  %44 = fdiv float %41, %43, !dbg !5670
    #dbg_value(float %44, !5622, !DIExpression(), !5633)
    #dbg_value(float poison, !5623, !DIExpression(), !5633)
  %45 = load float, ptr %0, align 4, !dbg !5671
  %46 = load float, ptr %12, align 4, !dbg !5672
    #dbg_value(float poison, !5624, !DIExpression(), !5633)
    #dbg_value(float 0.000000e+00, !5628, !DIExpression(), !5633)
  store float 1.000000e+00, ptr %3, align 4, !dbg !5673
  store float 0.000000e+00, ptr %4, align 4, !dbg !5675
  %47 = fcmp ult float %44, 1.000000e+00, !dbg !5677
  br i1 %47, label %48, label %133, !dbg !5679

48:                                               ; preds = %30
  %49 = fmul float %45, 0x3FD7AE1460000000, !dbg !5680
  %50 = fmul float %46, 0x3FE3851EA0000000, !dbg !5681
  %51 = fadd float %49, %50, !dbg !5682
    #dbg_value(float %51, !5624, !DIExpression(), !5633)
  %52 = fdiv float 0x4015333320000000, %43, !dbg !5683
    #dbg_value(float %52, !5623, !DIExpression(), !5633)
  %53 = fmul float %1, %52, !dbg !5684
  %54 = fadd float %53, %51, !dbg !5685
  %55 = tail call float @sinf(float noundef %54) #14, !dbg !5686
  %56 = fmul float %55, 5.000000e-01, !dbg !5687
  %57 = fmul float %2, %52, !dbg !5688
  %58 = fmul float %57, 0x3FF4F5C280000000, !dbg !5689
  %59 = fmul float %51, 0x3FFB333320000000, !dbg !5690
  %60 = fadd float %58, %59, !dbg !5691
  %61 = tail call float @sinf(float noundef %60) #14, !dbg !5692
  %62 = fmul float %61, 5.000000e-01, !dbg !5693
  %63 = fadd float %56, %62, !dbg !5694
    #dbg_value(float %63, !5625, !DIExpression(), !5633)
  %64 = fmul float %63, 0x3FB9999980000000, !dbg !5695
  %65 = fadd float %64, 0x3FF1EB8500000000, !dbg !5696
  %66 = fmul float %44, %65, !dbg !5697
    #dbg_value(float %66, !5622, !DIExpression(), !5633)
  %67 = fcmp ult float %66, 1.000000e+00, !dbg !5698
  br i1 %67, label %68, label %133, !dbg !5700

68:                                               ; preds = %48
  %69 = fsub float 1.000000e+00, %66, !dbg !5701
  %70 = fdiv float %69, 0x3FB9999980000000, !dbg !5703
    #dbg_value(float %70, !1176, !DIExpression(), !5704)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !5704)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !5704)
  %71 = fcmp olt float %70, 0.000000e+00, !dbg !5706
  %72 = fcmp ogt float %70, 1.000000e+00, !dbg !5707
  %73 = select i1 %72, float 1.000000e+00, float %70, !dbg !5707
  %74 = select i1 %71, float 0.000000e+00, float %73, !dbg !5707
  store float %74, ptr %4, align 4, !dbg !5708
  %75 = fcmp ogt float %66, 0x3FE3333320000000, !dbg !5709
  br i1 %75, label %76, label %82, !dbg !5711

76:                                               ; preds = %68
  %77 = fadd float %66, 0xBFE3333320000000, !dbg !5712
  %78 = fmul float %77, 0x400921FB40000000, !dbg !5713
  %79 = fdiv float %78, 0x3FD9999980000000, !dbg !5714
  %80 = tail call float @sinf(float noundef %79) #14, !dbg !5715
  %81 = fmul float %80, 0x3FC9999980000000, !dbg !5716
    #dbg_value(float %81, !5628, !DIExpression(), !5633)
  br label %82, !dbg !5717

82:                                               ; preds = %76, %68
  %83 = phi float [ %81, %76 ], [ 0.000000e+00, %68 ], !dbg !5633
    #dbg_value(float %83, !5628, !DIExpression(), !5633)
  %84 = fcmp ult float %66, 0x3FE9999980000000, !dbg !5718
  br i1 %84, label %101, label %85, !dbg !5720

85:                                               ; preds = %82
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !5721
  %87 = load i32, ptr %86, align 4, !dbg !5721
  %88 = icmp eq i32 %87, 6, !dbg !5723
  %89 = icmp eq i32 %87, 12, !dbg !5724
  %90 = or i1 %88, %89, !dbg !5724
    #dbg_value(float poison, !5627, !DIExpression(), !5633)
  %91 = select i1 %90, float 0xBFB47AE140000000, float 0xBFC1EB8500000000, !dbg !5725
  %92 = fadd float %66, 0xBFE9999980000000, !dbg !5726
  %93 = fmul float %92, 0x400921FB40000000, !dbg !5727
  %94 = fdiv float %93, 0x3FC9999980000000, !dbg !5728
  %95 = tail call float @sinf(float noundef %94) #14, !dbg !5729
  %96 = fmul float %95, %91, !dbg !5730
    #dbg_value(float %96, !5626, !DIExpression(), !5633)
  %97 = fsub float 1.000000e+00, %83, !dbg !5731
  store float %97, ptr %3, align 4, !dbg !5733
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !5734
  %99 = load float, ptr %98, align 4, !dbg !5734
  %100 = fmul float %99, %96, !dbg !5735
  br label %133, !dbg !5736

101:                                              ; preds = %82
  %102 = fdiv float %66, 0x3FE9999980000000, !dbg !5737
    #dbg_value(float %102, !5622, !DIExpression(), !5633)
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5738
  %104 = load i32, ptr %103, align 4, !dbg !5738
  %105 = icmp eq i32 %104, 0, !dbg !5739
  br i1 %105, label %118, label %106, !dbg !5740

106:                                              ; preds = %101
  %107 = fadd float %102, 0xBFD3333320000000, !dbg !5741
  %108 = fdiv float %107, 0x3FE6666660000000, !dbg !5742
    #dbg_value(float %108, !1176, !DIExpression(), !5743)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !5743)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !5743)
  %109 = fcmp olt float %108, 0.000000e+00, !dbg !5745
  %110 = fcmp ogt float %108, 1.000000e+00, !dbg !5746
  %111 = select i1 %110, float 1.000000e+00, float %108, !dbg !5746
  %112 = select i1 %109, float 0.000000e+00, float %111, !dbg !5746
    #dbg_value(float %112, !5630, !DIExpression(), !5747)
  %113 = fmul float %112, %112, !dbg !5748
  %114 = fmul float %112, 2.000000e+00, !dbg !5749
  %115 = fsub float 3.000000e+00, %114, !dbg !5750
  %116 = fmul float %113, %115, !dbg !5751
  %117 = fsub float 1.000000e+00, %116, !dbg !5752
    #dbg_value(float %117, !5629, !DIExpression(), !5633)
  br label %125, !dbg !5753

118:                                              ; preds = %101
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !5754
  %120 = load i32, ptr %119, align 4, !dbg !5754
  %121 = fmul float %102, %102, !dbg !5756
  %122 = fsub float 1.000000e+00, %121, !dbg !5756
  switch i32 %120, label %125 [
    i32 6, label %123
    i32 12, label %123
  ], !dbg !5757

123:                                              ; preds = %118, %118
  %124 = tail call float @powf(float noundef %122, float noundef 0x3FE3333320000000) #14, !dbg !5758
    #dbg_value(float %124, !5629, !DIExpression(), !5633)
  br label %125, !dbg !5759

125:                                              ; preds = %118, %106, %123
  %126 = phi float [ %117, %106 ], [ %124, %123 ], [ %122, %118 ], !dbg !5760
    #dbg_value(float %126, !5629, !DIExpression(), !5633)
  %127 = fsub float 1.000000e+00, %83, !dbg !5761
  %128 = fmul float %126, 0x3FE1999980000000, !dbg !5763
  %129 = fsub float %127, %128, !dbg !5764
  store float %129, ptr %3, align 4, !dbg !5765
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !5766
  %131 = load float, ptr %130, align 4, !dbg !5766
  %132 = fmul float %126, %131, !dbg !5767
  br label %133, !dbg !5768

133:                                              ; preds = %48, %30, %125, %85
  %134 = phi float [ %132, %125 ], [ 0.000000e+00, %30 ], [ %100, %85 ], [ 0.000000e+00, %48 ], !dbg !5633
  ret float %134, !dbg !5769
}

; Function Attrs: nounwind uwtable
define internal fastcc void @td_half(ptr noundef nonnull captures(none) %0, i32 noundef range(i32 3, -2147483648) %1, ptr noundef %2, ptr noundef nonnull readonly captures(none) %3, ptr noundef nonnull readonly captures(none) %4, ptr noundef %5, ptr noundef %6, ptr noundef nonnull readonly captures(none) %7) unnamed_addr #0 !dbg !5770 {
  %9 = alloca [20 x float], align 16, !DIAssignID !5794
    #dbg_assign(i1 poison, !5783, !DIExpression(), !5794, ptr %9, !DIExpression(), !5795)
  %10 = alloca [20 x float], align 16, !DIAssignID !5796
    #dbg_assign(i1 poison, !5786, !DIExpression(), !5796, ptr %10, !DIExpression(), !5795)
  %11 = alloca [20 x float], align 16, !DIAssignID !5797
    #dbg_assign(i1 poison, !5787, !DIExpression(), !5797, ptr %11, !DIExpression(), !5795)
    #dbg_value(ptr %0, !5774, !DIExpression(), !5795)
    #dbg_value(i32 %1, !5775, !DIExpression(), !5795)
    #dbg_value(ptr %2, !5776, !DIExpression(), !5795)
    #dbg_value(ptr %3, !5777, !DIExpression(), !5795)
    #dbg_value(ptr %4, !5778, !DIExpression(), !5795)
    #dbg_value(ptr %5, !5779, !DIExpression(), !5795)
    #dbg_value(ptr %6, !5780, !DIExpression(), !5795)
    #dbg_value(ptr poison, !5781, !DIExpression(), !5795)
    #dbg_value(ptr %7, !5782, !DIExpression(), !5795)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !5798
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !5798
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !5798
    #dbg_value(i32 0, !5788, !DIExpression(), !5795)
  %12 = load float, ptr %3, align 4
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %14 = load float, ptr %13, align 4
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %16 = load float, ptr %15, align 4
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %18 = load float, ptr %17, align 4
  %19 = load float, ptr %4, align 4
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %21 = load float, ptr %20, align 4
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %23 = load float, ptr %22, align 4
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %25 = load float, ptr %24, align 4
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %27 = load float, ptr %26, align 4
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %29 = load float, ptr %28, align 4
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %31 = load float, ptr %30, align 4
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %33 = load float, ptr %32, align 4
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %35 = load float, ptr %34, align 4
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 20
  %37 = load float, ptr %36, align 4
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %39 = load float, ptr %38, align 4
  %40 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %41 = load float, ptr %40, align 4
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %43 = load float, ptr %42, align 4
  %44 = getelementptr inbounds nuw i8, ptr %4, i64 36
  %45 = load float, ptr %44, align 4
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %47 = load float, ptr %46, align 4
    #dbg_value(i32 0, !5788, !DIExpression(), !5795)
  %48 = zext nneg i32 %1 to i64, !dbg !5799
  br label %49, !dbg !5800

49:                                               ; preds = %8, %49
  %50 = phi i64 [ 0, %8 ], [ %90, %49 ]
    #dbg_value(i64 %50, !5788, !DIExpression(), !5795)
  %51 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %50, !dbg !5801
  %52 = load float, ptr %51, align 4, !dbg !5801
  %53 = fmul float %52, %12, !dbg !5802
  %54 = getelementptr inbounds nuw i8, ptr %51, i64 8, !dbg !5803
  %55 = load float, ptr %54, align 4, !dbg !5803
  %56 = fmul float %55, %14, !dbg !5804
  %57 = fadd float %53, %56, !dbg !5805
  %58 = fsub float %57, %16, !dbg !5806
  %59 = fmul float %18, %58, !dbg !5807
    #dbg_value(float %59, !1176, !DIExpression(), !5808)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !5808)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !5808)
  %60 = fcmp olt float %59, 0.000000e+00, !dbg !5810
  %61 = fcmp ogt float %59, 1.000000e+00, !dbg !5811
  %62 = select i1 %61, float 1.000000e+00, float %59, !dbg !5811
  %63 = select i1 %60, float 0.000000e+00, float %62, !dbg !5811
  %64 = fsub float %63, %19, !dbg !5812
    #dbg_value(float %64, !5789, !DIExpression(), !5813)
  %65 = fmul float %52, %21, !dbg !5814
  %66 = fmul float %55, %23, !dbg !5815
  %67 = fadd float %65, %66, !dbg !5816
  %68 = fsub float %67, %25, !dbg !5817
  %69 = fmul float %27, %68, !dbg !5818
    #dbg_value(float %69, !1176, !DIExpression(), !5819)
    #dbg_value(float 0.000000e+00, !1181, !DIExpression(), !5819)
    #dbg_value(float 1.000000e+00, !1182, !DIExpression(), !5819)
  %70 = fcmp olt float %69, 0.000000e+00, !dbg !5821
  %71 = fcmp ogt float %69, 1.000000e+00, !dbg !5822
  %72 = select i1 %71, float 1.000000e+00, float %69, !dbg !5822
  %73 = select i1 %70, float 0.000000e+00, float %72, !dbg !5822
  %74 = fsub float %73, %29, !dbg !5823
    #dbg_value(float %74, !5793, !DIExpression(), !5813)
  %75 = fmul float %64, %33, !dbg !5824
  %76 = fadd float %31, %75, !dbg !5825
  %77 = fmul float %35, %74, !dbg !5826
  %78 = fadd float %76, %77, !dbg !5827
  %79 = getelementptr inbounds nuw float, ptr %9, i64 %50, !dbg !5828
  store float %78, ptr %79, align 4, !dbg !5829
  %80 = fmul float %64, %39, !dbg !5830
  %81 = fadd float %37, %80, !dbg !5831
  %82 = fmul float %74, %41, !dbg !5832
  %83 = fadd float %81, %82, !dbg !5833
  %84 = getelementptr inbounds nuw float, ptr %10, i64 %50, !dbg !5834
  store float %83, ptr %84, align 4, !dbg !5835
  %85 = fmul float %64, %45, !dbg !5836
  %86 = fadd float %43, %85, !dbg !5837
  %87 = fmul float %74, %47, !dbg !5838
  %88 = fadd float %86, %87, !dbg !5839
  %89 = getelementptr inbounds nuw float, ptr %11, i64 %50, !dbg !5840
  store float %88, ptr %89, align 4, !dbg !5841
  %90 = add nuw nsw i64 %50, 1, !dbg !5842
    #dbg_value(i64 %90, !5788, !DIExpression(), !5795)
  %91 = icmp eq i64 %90, %48, !dbg !5799
  br i1 %91, label %92, label %49, !dbg !5843, !llvm.loop !5844

92:                                               ; preds = %49
  call fastcc void @td_fan(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef nonnull %11, ptr noundef %5, ptr noundef %6, ptr noundef %7) #15, !dbg !5847
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !5848
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !5848
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !5848
  ret void, !dbg !5849
}

declare !dbg !5850 dso_local float @sinf(float noundef) local_unnamed_addr #1

declare !dbg !5851 dso_local float @powf(float noundef, float noundef) local_unnamed_addr #1

declare !dbg !5852 dso_local i32 @memcmp(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define internal void @tcc_collect(ptr noundef %0, ptr noundef captures(none) %1) #0 !dbg !5855 {
    #dbg_value(ptr %0, !5857, !DIExpression(), !5865)
    #dbg_value(ptr %1, !5858, !DIExpression(), !5865)
    #dbg_value(ptr %1, !5859, !DIExpression(), !5865)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !5866
  %4 = load i32, ptr %3, align 8, !dbg !5866
  %5 = icmp eq i32 %4, 0, !dbg !5868
  br i1 %5, label %6, label %37, !dbg !5869

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !5870
  %8 = load i32, ptr %7, align 8, !dbg !5870
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !5871
  %10 = load i32, ptr %9, align 4, !dbg !5871
  %11 = icmp eq i32 %8, %10, !dbg !5872
  br i1 %11, label %14, label %12, !dbg !5873

12:                                               ; preds = %6
  %13 = load ptr, ptr %1, align 8, !dbg !5874
  br label %29, !dbg !5873

14:                                               ; preds = %6
  %15 = icmp eq i32 %8, 0, !dbg !5875
  %16 = shl i32 %8, 1
  %17 = select i1 %15, i32 16, i32 %16, !dbg !5876
    #dbg_value(i32 %17, !5861, !DIExpression(), !5877)
  %18 = mul i32 %17, 144, !dbg !5878
  %19 = icmp ugt i32 %18, 524288, !dbg !5880
  br i1 %19, label %20, label %21, !dbg !5881

20:                                               ; preds = %14
  store i32 1, ptr %3, align 8, !dbg !5882
  br label %37, !dbg !5884

21:                                               ; preds = %14
  %22 = load ptr, ptr %1, align 8, !dbg !5885
  %23 = zext nneg i32 %18 to i64, !dbg !5886
  %24 = tail call ptr @realloc(ptr noundef %22, i64 noundef %23) #14, !dbg !5887
    #dbg_value(ptr %24, !5864, !DIExpression(), !5877)
  %25 = icmp eq ptr %24, null, !dbg !5888
  br i1 %25, label %26, label %27, !dbg !5890

26:                                               ; preds = %21
  store i32 1, ptr %3, align 8, !dbg !5891
  br label %37, !dbg !5893

27:                                               ; preds = %21
  store ptr %24, ptr %1, align 8, !dbg !5894
  store i32 %17, ptr %9, align 4, !dbg !5895
  %28 = load i32, ptr %7, align 8, !dbg !5896
  br label %29

29:                                               ; preds = %12, %27
  %30 = phi i32 [ %8, %12 ], [ %28, %27 ], !dbg !5896
  %31 = phi ptr [ %13, %12 ], [ %24, %27 ], !dbg !5874
  %32 = add i32 %30, 1, !dbg !5897
  store i32 %32, ptr %7, align 8, !dbg !5898
  %33 = mul i32 %30, 36, !dbg !5899
  %34 = zext i32 %33 to i64, !dbg !5900
  %35 = getelementptr inbounds nuw float, ptr %31, i64 %34, !dbg !5900
  %36 = tail call ptr @memcpy(ptr noundef %35, ptr noundef %0, i64 noundef 144) #14, !dbg !5901
  br label %37, !dbg !5902

37:                                               ; preds = %20, %26, %2, %29
  ret void, !dbg !5903
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #11

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #12

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #7 = { nofree norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin nounwind "no-builtins" }
attributes #15 = { nobuiltin "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!126, !127, !128, !129, !130, !131, !132}
!llvm.ident = !{!133}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sCollisionCache", scope: !2, file: !59, line: 7, type: !95, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !56, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/plat_terrain.c", directory: "/src")
!4 = !{!5, !6, !16, !25, !53}
!5 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdEvent", file: !8, line: 28, baseType: !9)
!8 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/src")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 28, size: 416, elements: !10)
!10 = !{!11, !12, !13, !14, !15, !17, !18, !19, !20, !21, !22, !23, !24}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !9, file: !8, line: 28, baseType: !5, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !9, file: !8, line: 28, baseType: !5, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !9, file: !8, line: 28, baseType: !5, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !9, file: !8, line: 28, baseType: !5, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 128)
!16 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 160)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 192)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 224)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 256)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 288)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 320)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 352)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !9, file: !8, line: 28, baseType: !16, size: 32, offset: 384)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!26 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !27)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdState", file: !8, line: 27, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 27, size: 24704, elements: !29)
!29 = !{!30, !31, !32, !33, !34}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !28, file: !8, line: 27, baseType: !5, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !28, file: !8, line: 27, baseType: !5, size: 32, offset: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "serial", scope: !28, file: !8, line: 27, baseType: !5, size: 32, offset: 64)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !28, file: !8, line: 27, baseType: !5, size: 32, offset: 96)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "scars", scope: !28, file: !8, line: 27, baseType: !35, size: 24576, offset: 128)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 24576, elements: !51)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdScar", file: !8, line: 26, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 26, size: 384, elements: !38)
!38 = !{!39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !37, file: !8, line: 26, baseType: !16, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !37, file: !8, line: 26, baseType: !16, size: 32, offset: 32)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !37, file: !8, line: 26, baseType: !16, size: 32, offset: 64)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !37, file: !8, line: 26, baseType: !16, size: 32, offset: 96)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !37, file: !8, line: 26, baseType: !16, size: 32, offset: 128)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !37, file: !8, line: 26, baseType: !16, size: 32, offset: 160)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !37, file: !8, line: 26, baseType: !16, size: 32, offset: 192)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !37, file: !8, line: 26, baseType: !16, size: 32, offset: 224)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !37, file: !8, line: 26, baseType: !16, size: 32, offset: 256)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !37, file: !8, line: 26, baseType: !5, size: 32, offset: 288)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !37, file: !8, line: 26, baseType: !5, size: 32, offset: 320)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !37, file: !8, line: 26, baseType: !5, size: 32, offset: 352)
!51 = !{!52}
!52 = !DISubrange(count: 64)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !54, line: 40, baseType: !55)
!54 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!55 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!56 = !{!57, !0, !64, !75, !80, !82, !85, !88, !90}
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !59, line: 24, type: !60, isLocal: true, isDefinition: true)
!59 = !DIFile(filename: "port/src/plat_terrain.c", directory: "/src")
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !61, size: 872, elements: !62)
!61 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!62 = !{!63}
!63 = !DISubrange(count: 109)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(name: "sWalls", scope: !2, file: !59, line: 8, type: !66, isLocal: true, isDefinition: true)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "TwMesh", file: !67, line: 12, baseType: !68)
!67 = !DIFile(filename: "port/include/mod_terrain_walls.h", directory: "/src")
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !67, line: 12, size: 192, elements: !69)
!69 = !{!70, !72, !73, !74}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !68, file: !67, line: 12, baseType: !71, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !68, file: !67, line: 12, baseType: !5, size: 32, offset: 64)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !68, file: !67, line: 12, baseType: !5, size: 32, offset: 96)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "failed", scope: !68, file: !67, line: 12, baseType: !5, size: 32, offset: 128)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "sChargeSlot", scope: !2, file: !59, line: 14, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 16)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(name: "sTerrain", scope: !2, file: !59, line: 15, type: !27, isLocal: true, isDefinition: true)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(name: "sLogs", scope: !2, file: !59, line: 15, type: !84, isLocal: true, isDefinition: true)
!84 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "sTerrainLock", scope: !2, file: !59, line: 15, type: !87, isLocal: true, isDefinition: true)
!87 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(name: "sTerrainMaterial", scope: !2, file: !59, line: 14, type: !5, isLocal: true, isDefinition: true)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !59, line: 23, type: !92, isLocal: true, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !61, size: 480, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 60)
!95 = !DIDerivedType(tag: DW_TAG_typedef, name: "TccCache", file: !96, line: 20, baseType: !97)
!96 = !DIFile(filename: "port/include/mod_terrain_collision_cache.h", directory: "/src")
!97 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !96, line: 20, size: 3170624, elements: !98)
!98 = !{!99, !100, !121, !122, !123, !124, !125}
!99 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !97, file: !96, line: 20, baseType: !27, size: 24704)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !97, file: !96, line: 20, baseType: !101, size: 3145728, offset: 24704)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 3145728, elements: !119)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "TccEntry", file: !96, line: 19, baseType: !103)
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !96, line: 19, size: 1536, elements: !104)
!104 = !{!105, !109, !113, !114, !115, !116, !117, !118}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "input", scope: !103, file: !96, line: 19, baseType: !106, size: 1152)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 1152, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 36)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !103, file: !96, line: 19, baseType: !110, size: 128, offset: 1152)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 128, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 4)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !103, file: !96, line: 19, baseType: !71, size: 64, offset: 1280)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !103, file: !96, line: 19, baseType: !84, size: 32, offset: 1344)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !103, file: !96, line: 19, baseType: !84, size: 32, offset: 1376)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !103, file: !96, line: 19, baseType: !84, size: 32, offset: 1408)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !103, file: !96, line: 19, baseType: !5, size: 32, offset: 1440)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "changed", scope: !103, file: !96, line: 19, baseType: !5, size: 32, offset: 1472)
!119 = !{!120}
!120 = !DISubrange(count: 2048)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !97, file: !96, line: 20, baseType: !84, size: 32, offset: 3170432)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !97, file: !96, line: 20, baseType: !84, size: 32, offset: 3170464)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "builds", scope: !97, file: !96, line: 20, baseType: !84, size: 32, offset: 3170496)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !97, file: !96, line: 20, baseType: !84, size: 32, offset: 3170528)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "valid", scope: !97, file: !96, line: 20, baseType: !5, size: 32, offset: 3170560)
!126 = !{i32 7, !"Dwarf Version", i32 4}
!127 = !{i32 2, !"Debug Info Version", i32 3}
!128 = !{i32 1, !"wchar_size", i32 2}
!129 = !{i32 8, !"PIC Level", i32 2}
!130 = !{i32 7, !"uwtable", i32 2}
!131 = !{i32 1, !"MaxTLSAlign", i32 65536}
!132 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!133 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!134 = distinct !DISubprogram(name: "Port_TerrainCollectTriangle", scope: !59, file: !59, line: 13, type: !135, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !140, keyInstructions: true)
!135 = !DISubroutineType(types: !136)
!136 = !{null, !137, !137, !138}
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 64)
!139 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!140 = !{!141, !142, !143}
!141 = !DILocalVariable(name: "i", arg: 1, scope: !134, file: !59, line: 13, type: !137)
!142 = !DILocalVariable(name: "t", arg: 2, scope: !134, file: !59, line: 13, type: !137)
!143 = !DILocalVariable(name: "v", arg: 3, scope: !134, file: !59, line: 13, type: !138)
!144 = distinct !DIAssignID()
!145 = !DILocalVariable(name: "q", scope: !146, file: !67, line: 20, type: !155)
!146 = distinct !DISubprogram(name: "TW_Collect", scope: !67, file: !67, line: 19, type: !147, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !167, keyInstructions: true)
!147 = !DISubroutineType(types: !148)
!148 = !{null, !149, !25, !165}
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "TwInput", file: !67, line: 13, baseType: !151)
!151 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !67, line: 13, size: 192, elements: !152)
!152 = !{!153, !162, !163, !164}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "tri", scope: !151, file: !67, line: 13, baseType: !154, size: 64)
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 64)
!155 = !DIDerivedType(tag: DW_TAG_typedef, name: "TwTri", file: !67, line: 10, baseType: !156)
!156 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !67, line: 10, size: 288, elements: !157)
!157 = !{!158}
!158 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !156, file: !67, line: 10, baseType: !159, size: 288)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 288, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 9)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !151, file: !67, line: 13, baseType: !5, size: 32, offset: 64)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !151, file: !67, line: 13, baseType: !5, size: 32, offset: 96)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "failed", scope: !151, file: !67, line: 13, baseType: !5, size: 32, offset: 128)
!165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !166, size: 64)
!166 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!167 = !{!168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !145, !178, !182, !185, !186}
!168 = !DILocalVariable(name: "i", arg: 1, scope: !146, file: !67, line: 19, type: !149)
!169 = !DILocalVariable(name: "t", arg: 2, scope: !146, file: !67, line: 19, type: !25)
!170 = !DILocalVariable(name: "v", arg: 3, scope: !146, file: !67, line: 19, type: !165)
!171 = !DILocalVariable(name: "j", scope: !146, file: !67, line: 20, type: !5)
!172 = !DILocalVariable(name: "k", scope: !146, file: !67, line: 20, type: !5)
!173 = !DILocalVariable(name: "hit", scope: !146, file: !67, line: 20, type: !5)
!174 = !DILocalVariable(name: "x0", scope: !146, file: !67, line: 20, type: !16)
!175 = !DILocalVariable(name: "x1", scope: !146, file: !67, line: 20, type: !16)
!176 = !DILocalVariable(name: "z0", scope: !146, file: !67, line: 20, type: !16)
!177 = !DILocalVariable(name: "z1", scope: !146, file: !67, line: 20, type: !16)
!178 = !DILocalVariable(name: "b", scope: !179, file: !67, line: 23, type: !110)
!179 = distinct !DILexicalBlock(scope: !180, file: !67, line: 23, column: 25)
!180 = distinct !DILexicalBlock(scope: !181, file: !67, line: 23, column: 2)
!181 = distinct !DILexicalBlock(scope: !146, file: !67, line: 23, column: 2)
!182 = !DILocalVariable(name: "cap", scope: !183, file: !67, line: 25, type: !5)
!183 = distinct !DILexicalBlock(scope: !184, file: !67, line: 25, column: 18)
!184 = distinct !DILexicalBlock(scope: !146, file: !67, line: 25, column: 5)
!185 = !DILocalVariable(name: "p", scope: !183, file: !67, line: 25, type: !137)
!186 = !DILocalVariable(name: "tmp", scope: !187, file: !67, line: 26, type: !193)
!187 = distinct !DILexicalBlock(scope: !188, file: !67, line: 26, column: 88)
!188 = distinct !DILexicalBlock(scope: !189, file: !67, line: 26, column: 56)
!189 = distinct !DILexicalBlock(scope: !190, file: !67, line: 26, column: 35)
!190 = distinct !DILexicalBlock(scope: !191, file: !67, line: 26, column: 35)
!191 = distinct !DILexicalBlock(scope: !192, file: !67, line: 26, column: 19)
!192 = distinct !DILexicalBlock(scope: !146, file: !67, line: 26, column: 19)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 96, elements: !194)
!194 = !{!195}
!195 = !DISubrange(count: 3)
!196 = !DILocation(line: 0, scope: !146, inlinedAt: !197)
!197 = distinct !DILocation(line: 13, column: 62, scope: !134)
!198 = !DILocalVariable(name: "b", arg: 2, scope: !199, file: !8, line: 43, type: !71)
!199 = distinct !DISubprogram(name: "td_bounds", scope: !8, file: !8, line: 43, type: !200, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !204, keyInstructions: true)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !202, !71}
!202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !203, size: 64)
!203 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !36)
!204 = !{!205, !198}
!205 = !DILocalVariable(name: "s", arg: 1, scope: !199, file: !8, line: 43, type: !202)
!206 = !DILocation(line: 0, scope: !199, inlinedAt: !207)
!207 = distinct !DILocation(line: 23, column: 37, scope: !179, inlinedAt: !197)
!208 = distinct !DIAssignID()
!209 = !DILocation(line: 0, scope: !134)
!210 = !DILocation(line: 0, scope: !187, inlinedAt: !197)
!211 = !DILocation(line: 20, column: 32, scope: !146, inlinedAt: !197)
!212 = !DILocation(line: 20, column: 44, scope: !146, inlinedAt: !197)
!213 = !DILocation(line: 20, column: 49, scope: !146, inlinedAt: !197)
!214 = !DILocalVariable(name: "a", arg: 1, scope: !215, file: !8, line: 34, type: !16)
!215 = distinct !DISubprogram(name: "td_min", scope: !8, file: !8, line: 34, type: !216, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !218, keyInstructions: true)
!216 = !DISubroutineType(types: !217)
!217 = !{!16, !16, !16}
!218 = !{!214, !219}
!219 = !DILocalVariable(name: "b", arg: 2, scope: !215, file: !8, line: 34, type: !16)
!220 = !DILocation(line: 0, scope: !215, inlinedAt: !221)
!221 = distinct !DILocation(line: 20, column: 37, scope: !146, inlinedAt: !197)
!222 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !221, atomGroup: 2, atomRank: 2)
!223 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !221, atomGroup: 2, atomRank: 1)
!224 = !DILocation(line: 0, scope: !215, inlinedAt: !225)
!225 = distinct !DILocation(line: 20, column: 25, scope: !146, inlinedAt: !197)
!226 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !225, atomGroup: 2, atomRank: 2)
!227 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !225, atomGroup: 2, atomRank: 1)
!228 = !DILocalVariable(name: "a", arg: 1, scope: !229, file: !8, line: 35, type: !16)
!229 = distinct !DISubprogram(name: "td_max", scope: !8, file: !8, line: 35, type: !216, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !230, keyInstructions: true)
!230 = !{!228, !231}
!231 = !DILocalVariable(name: "b", arg: 2, scope: !229, file: !8, line: 35, type: !16)
!232 = !DILocation(line: 0, scope: !229, inlinedAt: !233)
!233 = distinct !DILocation(line: 20, column: 71, scope: !146, inlinedAt: !197)
!234 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !233, atomGroup: 2, atomRank: 2)
!235 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !233, atomGroup: 2, atomRank: 1)
!236 = !DILocation(line: 0, scope: !229, inlinedAt: !237)
!237 = distinct !DILocation(line: 20, column: 59, scope: !146, inlinedAt: !197)
!238 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !237, atomGroup: 2, atomRank: 2)
!239 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !237, atomGroup: 2, atomRank: 1)
!240 = !DILocation(line: 20, column: 100, scope: !146, inlinedAt: !197)
!241 = !DILocation(line: 20, column: 112, scope: !146, inlinedAt: !197)
!242 = !DILocation(line: 20, column: 117, scope: !146, inlinedAt: !197)
!243 = !DILocation(line: 0, scope: !215, inlinedAt: !244)
!244 = distinct !DILocation(line: 20, column: 105, scope: !146, inlinedAt: !197)
!245 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !244, atomGroup: 2, atomRank: 2)
!246 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !244, atomGroup: 2, atomRank: 1)
!247 = !DILocation(line: 0, scope: !215, inlinedAt: !248)
!248 = distinct !DILocation(line: 20, column: 93, scope: !146, inlinedAt: !197)
!249 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !248, atomGroup: 2, atomRank: 2)
!250 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !248, atomGroup: 2, atomRank: 1)
!251 = !DILocation(line: 0, scope: !229, inlinedAt: !252)
!252 = distinct !DILocation(line: 20, column: 139, scope: !146, inlinedAt: !197)
!253 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !252, atomGroup: 2, atomRank: 2)
!254 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !252, atomGroup: 2, atomRank: 1)
!255 = !DILocation(line: 0, scope: !229, inlinedAt: !256)
!256 = distinct !DILocation(line: 20, column: 127, scope: !146, inlinedAt: !197)
!257 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !256, atomGroup: 2, atomRank: 2)
!258 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !256, atomGroup: 2, atomRank: 1)
!259 = !DILocation(line: 20, column: 158, scope: !146, inlinedAt: !197)
!260 = !DILocation(line: 21, column: 8, scope: !261, inlinedAt: !197)
!261 = distinct !DILexicalBlock(scope: !146, file: !67, line: 21, column: 5)
!262 = !DILocation(line: 21, column: 5, scope: !261, inlinedAt: !197, atomGroup: 6, atomRank: 2)
!263 = !DILocation(line: 21, column: 5, scope: !261, inlinedAt: !197, atomGroup: 6, atomRank: 1)
!264 = !DILocalVariable(name: "v", arg: 1, scope: !265, file: !8, line: 37, type: !16)
!265 = distinct !DISubprogram(name: "td_finite", scope: !8, file: !8, line: 37, type: !266, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !268, keyInstructions: true)
!266 = !DISubroutineType(types: !267)
!267 = !{!5, !16}
!268 = !{!264}
!269 = !DILocation(line: 0, scope: !265, inlinedAt: !270)
!270 = distinct !DILocation(line: 22, column: 22, scope: !271, inlinedAt: !197)
!271 = distinct !DILexicalBlock(scope: !272, file: !67, line: 22, column: 21)
!272 = distinct !DILexicalBlock(scope: !273, file: !67, line: 22, column: 2)
!273 = distinct !DILexicalBlock(scope: !146, file: !67, line: 22, column: 2)
!274 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !270)
!275 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !270)
!276 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 2, atomRank: 2)
!277 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 2, atomRank: 1)
!278 = !DILocation(line: 22, column: 32, scope: !271, inlinedAt: !197)
!279 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 265, atomRank: 2)
!280 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 265, atomRank: 1)
!281 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !270)
!282 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !270)
!283 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 266, atomRank: 1)
!284 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 270, atomRank: 2)
!285 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 270, atomRank: 1)
!286 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 271, atomRank: 1)
!287 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 275, atomRank: 2)
!288 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 275, atomRank: 1)
!289 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 276, atomRank: 1)
!290 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 280, atomRank: 2)
!291 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 280, atomRank: 1)
!292 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 281, atomRank: 1)
!293 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 285, atomRank: 2)
!294 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 285, atomRank: 1)
!295 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 286, atomRank: 1)
!296 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 290, atomRank: 2)
!297 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 290, atomRank: 1)
!298 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 291, atomRank: 1)
!299 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 295, atomRank: 2)
!300 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 295, atomRank: 1)
!301 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 296, atomRank: 1)
!302 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !270, atomGroup: 300, atomRank: 2)
!303 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !270, atomGroup: 300, atomRank: 1)
!304 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 301, atomRank: 1)
!305 = !DILocation(line: 23, column: 11, scope: !180, inlinedAt: !197, atomGroup: 259, atomRank: 1)
!306 = !DILocation(line: 23, column: 2, scope: !181, inlinedAt: !197, atomGroup: 260, atomRank: 1)
!307 = !DILocation(line: 23, column: 11, scope: !180, inlinedAt: !197, atomGroup: 17, atomRank: 1)
!308 = !DILocation(line: 22, column: 21, scope: !271, inlinedAt: !197, atomGroup: 11, atomRank: 1)
!309 = !DILocation(line: 22, column: 48, scope: !310, inlinedAt: !197, atomGroup: 12, atomRank: 1)
!310 = distinct !DILexicalBlock(scope: !271, file: !67, line: 22, column: 38)
!311 = !DILocation(line: 22, column: 51, scope: !310, inlinedAt: !197, atomGroup: 13, atomRank: 1)
!312 = !DILocation(line: 23, column: 22, scope: !180, inlinedAt: !197, atomGroup: 25, atomRank: 2)
!313 = !DILocation(line: 23, column: 2, scope: !181, inlinedAt: !197, atomGroup: 18, atomRank: 1)
!314 = distinct !{!314, !315, !316}
!315 = !DILocation(line: 23, column: 2, scope: !181, inlinedAt: !197)
!316 = !DILocation(line: 23, column: 125, scope: !181, inlinedAt: !197)
!317 = !DILocation(line: 23, column: 55, scope: !179, inlinedAt: !197)
!318 = !DILocation(line: 44, column: 17, scope: !199, inlinedAt: !207)
!319 = !DILocation(line: 44, column: 23, scope: !199, inlinedAt: !207)
!320 = !DILocation(line: 0, scope: !215, inlinedAt: !321)
!321 = distinct !DILocation(line: 44, column: 7, scope: !199, inlinedAt: !207)
!322 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !321, atomGroup: 2, atomRank: 2)
!323 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !321, atomGroup: 2, atomRank: 1)
!324 = !DILocation(line: 44, column: 30, scope: !199, inlinedAt: !207)
!325 = !DILocation(line: 44, column: 26, scope: !199, inlinedAt: !207, atomGroup: 1, atomRank: 2)
!326 = !DILocation(line: 0, scope: !179, inlinedAt: !197)
!327 = !DILocation(line: 44, column: 47, scope: !199, inlinedAt: !207)
!328 = !DILocation(line: 44, column: 53, scope: !199, inlinedAt: !207)
!329 = !DILocation(line: 0, scope: !215, inlinedAt: !330)
!330 = distinct !DILocation(line: 44, column: 37, scope: !199, inlinedAt: !207)
!331 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !330, atomGroup: 2, atomRank: 2)
!332 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !330, atomGroup: 2, atomRank: 1)
!333 = !DILocation(line: 44, column: 56, scope: !199, inlinedAt: !207, atomGroup: 2, atomRank: 2)
!334 = !DILocation(line: 0, scope: !229, inlinedAt: !335)
!335 = distinct !DILocation(line: 44, column: 67, scope: !199, inlinedAt: !207)
!336 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !335, atomGroup: 2, atomRank: 2)
!337 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !335, atomGroup: 2, atomRank: 1)
!338 = !DILocation(line: 44, column: 86, scope: !199, inlinedAt: !207, atomGroup: 3, atomRank: 2)
!339 = !DILocation(line: 0, scope: !229, inlinedAt: !340)
!340 = distinct !DILocation(line: 44, column: 97, scope: !199, inlinedAt: !207)
!341 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !340, atomGroup: 2, atomRank: 2)
!342 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !340, atomGroup: 2, atomRank: 1)
!343 = !DILocation(line: 44, column: 116, scope: !199, inlinedAt: !207, atomGroup: 4, atomRank: 2)
!344 = !DILocation(line: 23, column: 72, scope: !345, inlinedAt: !197)
!345 = distinct !DILexicalBlock(scope: !179, file: !67, line: 23, column: 64)
!346 = !DILocation(line: 23, column: 66, scope: !345, inlinedAt: !197, atomGroup: 19, atomRank: 2)
!347 = !DILocation(line: 23, column: 74, scope: !345, inlinedAt: !197, atomGroup: 19, atomRank: 1)
!348 = !DILocation(line: 25, column: 8, scope: !184, inlinedAt: !197)
!349 = !DILocation(line: 25, column: 14, scope: !184, inlinedAt: !197)
!350 = !DILocation(line: 25, column: 9, scope: !184, inlinedAt: !197, atomGroup: 29, atomRank: 2)
!351 = !DILocation(line: 25, column: 9, scope: !184, inlinedAt: !197, atomGroup: 29, atomRank: 1)
!352 = !DILocation(line: 25, column: 27, scope: !183, inlinedAt: !197, atomGroup: 31, atomRank: 2)
!353 = !DILocation(line: 25, column: 27, scope: !183, inlinedAt: !197, atomGroup: 31, atomRank: 1)
!354 = !DILocation(line: 0, scope: !183, inlinedAt: !197)
!355 = !DILocation(line: 25, column: 84, scope: !356, inlinedAt: !197, atomGroup: 34, atomRank: 2)
!356 = distinct !DILexicalBlock(scope: !183, file: !67, line: 25, column: 81)
!357 = !DILocation(line: 25, column: 84, scope: !356, inlinedAt: !197, atomGroup: 34, atomRank: 1)
!358 = !DILocation(line: 25, column: 103, scope: !359, inlinedAt: !197, atomGroup: 35, atomRank: 1)
!359 = distinct !DILexicalBlock(scope: !356, file: !67, line: 25, column: 93)
!360 = !DILocation(line: 25, column: 106, scope: !359, inlinedAt: !197, atomGroup: 36, atomRank: 1)
!361 = !DILocation(line: 25, column: 127, scope: !183, inlinedAt: !197)
!362 = !DILocation(line: 25, column: 131, scope: !183, inlinedAt: !197)
!363 = !DILocation(line: 25, column: 134, scope: !183, inlinedAt: !197)
!364 = !DILocation(line: 25, column: 116, scope: !183, inlinedAt: !197, atomGroup: 37, atomRank: 2)
!365 = !DILocation(line: 25, column: 154, scope: !366, inlinedAt: !197, atomGroup: 38, atomRank: 2)
!366 = distinct !DILexicalBlock(scope: !183, file: !67, line: 25, column: 153)
!367 = !DILocation(line: 25, column: 153, scope: !366, inlinedAt: !197, atomGroup: 38, atomRank: 1)
!368 = !DILocation(line: 25, column: 166, scope: !369, inlinedAt: !197, atomGroup: 39, atomRank: 1)
!369 = distinct !DILexicalBlock(scope: !366, file: !67, line: 25, column: 156)
!370 = !DILocation(line: 25, column: 169, scope: !369, inlinedAt: !197, atomGroup: 40, atomRank: 1)
!371 = !DILocation(line: 25, column: 183, scope: !183, inlinedAt: !197, atomGroup: 41, atomRank: 1)
!372 = !DILocation(line: 25, column: 192, scope: !183, inlinedAt: !197, atomGroup: 42, atomRank: 1)
!373 = !DILocation(line: 14, column: 85, scope: !374, inlinedAt: !385)
!374 = distinct !DILexicalBlock(scope: !375, file: !67, line: 14, column: 80)
!375 = distinct !DILexicalBlock(scope: !376, file: !67, line: 14, column: 76)
!376 = distinct !DILexicalBlock(scope: !377, file: !67, line: 14, column: 60)
!377 = distinct !DILexicalBlock(scope: !378, file: !67, line: 14, column: 60)
!378 = distinct !DISubprogram(name: "tw_point_cmp", scope: !67, file: !67, line: 14, type: !379, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !381, keyInstructions: true)
!379 = !DISubroutineType(types: !380)
!380 = !{!5, !165, !165}
!381 = !{!382, !383, !384}
!382 = !DILocalVariable(name: "a", arg: 1, scope: !378, file: !67, line: 14, type: !165)
!383 = !DILocalVariable(name: "b", arg: 2, scope: !378, file: !67, line: 14, type: !165)
!384 = !DILocalVariable(name: "k", scope: !378, file: !67, line: 14, type: !5)
!385 = distinct !DILocation(line: 26, column: 56, scope: !188, inlinedAt: !197)
!386 = !DILocation(line: 0, scope: !378, inlinedAt: !385)
!387 = !DILocation(line: 14, column: 80, scope: !374, inlinedAt: !385)
!388 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 308, atomRank: 2)
!389 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 308, atomRank: 1)
!390 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 309, atomRank: 2)
!391 = distinct !DILexicalBlock(scope: !375, file: !67, line: 14, column: 103)
!392 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 309, atomRank: 1)
!393 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 310, atomRank: 2)
!394 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 310, atomRank: 1)
!395 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 311, atomRank: 2)
!396 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 311, atomRank: 1)
!397 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 312, atomRank: 1)
!398 = !DILocation(line: 26, column: 89, scope: !187, inlinedAt: !197)
!399 = !DILocation(line: 26, column: 102, scope: !187, inlinedAt: !197)
!400 = !DILocation(line: 26, column: 125, scope: !187, inlinedAt: !197)
!401 = !DILocation(line: 26, column: 152, scope: !187, inlinedAt: !197)
!402 = !DILocation(line: 26, column: 175, scope: !188, inlinedAt: !197)
!403 = !DILocation(line: 26, column: 175, scope: !187, inlinedAt: !197)
!404 = !DILocation(line: 26, column: 179, scope: !146, inlinedAt: !197)
!405 = !DILocation(line: 26, column: 187, scope: !146, inlinedAt: !197)
!406 = !DILocation(line: 26, column: 187, scope: !146, inlinedAt: !197, atomGroup: 55, atomRank: 2)
!407 = !DILocation(line: 26, column: 187, scope: !146, inlinedAt: !197, atomGroup: 55, atomRank: 1)
!408 = !DILocation(line: 26, column: 176, scope: !146, inlinedAt: !197)
!409 = !DILocation(line: 26, column: 191, scope: !146, inlinedAt: !197, atomGroup: 54, atomRank: 1)
!410 = !DILocation(line: 27, column: 1, scope: !146, inlinedAt: !197)
!411 = !DILocation(line: 26, column: 2, scope: !146, inlinedAt: !197)
!412 = !DILocation(line: 26, column: 80, scope: !188, inlinedAt: !197)
!413 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 4, atomRank: 2)
!414 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 4, atomRank: 1)
!415 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 243, atomRank: 2)
!416 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 243, atomRank: 1)
!417 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 244, atomRank: 2)
!418 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 244, atomRank: 1)
!419 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 248, atomRank: 1)
!420 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 6, atomRank: 2)
!421 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 6, atomRank: 1)
!422 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 319, atomRank: 2)
!423 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 319, atomRank: 1)
!424 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 320, atomRank: 2)
!425 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 320, atomRank: 1)
!426 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 321, atomRank: 2)
!427 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 321, atomRank: 1)
!428 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 322, atomRank: 2)
!429 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !385, atomGroup: 322, atomRank: 1)
!430 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !385, atomGroup: 323, atomRank: 1)
!431 = !DILocation(line: 13, column: 80, scope: !134, atomGroup: 1, atomRank: 1)
!432 = distinct !DISubprogram(name: "Port_TerrainReset", scope: !59, file: !59, line: 18, type: !433, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!433 = !DISubroutineType(types: !434)
!434 = !{null}
!435 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !441)
!436 = distinct !DILexicalBlock(scope: !437, file: !59, line: 16, column: 30)
!437 = distinct !DISubprogram(name: "td_lock", scope: !59, file: !59, line: 16, type: !433, scopeLine: 16, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !438, keyInstructions: true)
!438 = !{!439}
!439 = !DILocalVariable(name: "t0", scope: !440, file: !59, line: 16, type: !84)
!440 = distinct !DILexicalBlock(scope: !436, file: !59, line: 16, column: 69)
!441 = distinct !DILocation(line: 18, column: 30, scope: !432)
!442 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !441, atomGroup: 1, atomRank: 3)
!443 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !441, atomGroup: 2, atomRank: 1)
!444 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !441, atomGroup: 3, atomRank: 2)
!445 = !DILocation(line: 0, scope: !440, inlinedAt: !441)
!446 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !441)
!447 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !441)
!448 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !441, atomGroup: 4, atomRank: 3)
!449 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !441, atomGroup: 6, atomRank: 1)
!450 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !441)
!451 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !441)
!452 = !DILocation(line: 22, column: 41, scope: !453, inlinedAt: !461)
!453 = distinct !DILexicalBlock(scope: !454, file: !96, line: 22, column: 41)
!454 = distinct !DISubprogram(name: "TCC_Clear", scope: !96, file: !96, line: 22, type: !455, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !458, keyInstructions: true)
!455 = !DISubroutineType(types: !456)
!456 = !{null, !457}
!457 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !95, size: 64)
!458 = !{!459, !460}
!459 = !DILocalVariable(name: "c", arg: 1, scope: !454, file: !96, line: 22, type: !457)
!460 = !DILocalVariable(name: "i", scope: !454, file: !96, line: 22, type: !5)
!461 = distinct !DILocation(line: 18, column: 40, scope: !432)
!462 = !DILocation(line: 0, scope: !454, inlinedAt: !461)
!463 = !DILocation(line: 22, column: 65, scope: !464, inlinedAt: !461)
!464 = distinct !DILexicalBlock(scope: !453, file: !96, line: 22, column: 41)
!465 = !DILocation(line: 22, column: 73, scope: !464, inlinedAt: !461)
!466 = !DILocation(line: 22, column: 60, scope: !464, inlinedAt: !461)
!467 = !DILocation(line: 22, column: 57, scope: !464, inlinedAt: !461, atomGroup: 4, atomRank: 2)
!468 = !DILocation(line: 22, column: 50, scope: !464, inlinedAt: !461, atomGroup: 2, atomRank: 1)
!469 = !DILocation(line: 22, column: 41, scope: !453, inlinedAt: !461, atomGroup: 3, atomRank: 1)
!470 = distinct !{!470, !452, !471}
!471 = !DILocation(line: 22, column: 74, scope: !453, inlinedAt: !461)
!472 = !DILocation(line: 22, column: 76, scope: !454, inlinedAt: !461)
!473 = !DILocalVariable(name: "m", arg: 1, scope: !474, file: !67, line: 17, type: !477)
!474 = distinct !DISubprogram(name: "TW_Clear", scope: !67, file: !67, line: 17, type: !475, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !478, keyInstructions: true)
!475 = !DISubroutineType(types: !476)
!476 = !{null, !477}
!477 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64)
!478 = !{!473}
!479 = !DILocation(line: 0, scope: !474, inlinedAt: !480)
!480 = distinct !DILocation(line: 18, column: 68, scope: !432)
!481 = !DILocation(line: 17, column: 40, scope: !474, inlinedAt: !480)
!482 = !DILocation(line: 17, column: 32, scope: !474, inlinedAt: !480)
!483 = !DILocation(line: 17, column: 43, scope: !474, inlinedAt: !480)
!484 = !DILocation(line: 18, column: 86, scope: !432)
!485 = !DILocation(line: 18, column: 123, scope: !432)
!486 = !DILocation(line: 18, column: 181, scope: !432, atomGroup: 1, atomRank: 1)
!487 = !DILocation(line: 18, column: 190, scope: !432, atomGroup: 2, atomRank: 1)
!488 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !490, atomGroup: 1, atomRank: 1)
!489 = distinct !DISubprogram(name: "td_unlock", scope: !59, file: !59, line: 17, type: !433, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!490 = distinct !DILocation(line: 18, column: 193, scope: !432)
!491 = !DILocation(line: 18, column: 205, scope: !432, atomGroup: 3, atomRank: 1)
!492 = !DISubprogram(name: "memset", scope: !493, file: !493, line: 53, type: !494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!493 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!494 = !DISubroutineType(types: !495)
!495 = !{!137, !137, !5, !53}
!496 = distinct !DISubprogram(name: "Port_TerrainConfigure", scope: !59, file: !59, line: 19, type: !497, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !499, keyInstructions: true)
!497 = !DISubroutineType(types: !498)
!498 = !{null, !5, !5}
!499 = !{!500, !501}
!500 = !DILocalVariable(name: "stage", arg: 1, scope: !496, file: !59, line: 19, type: !5)
!501 = !DILocalVariable(name: "enabled", arg: 2, scope: !496, file: !59, line: 19, type: !5)
!502 = !DILocation(line: 0, scope: !496)
!503 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !504)
!504 = distinct !DILocation(line: 19, column: 51, scope: !496)
!505 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !504, atomGroup: 1, atomRank: 3)
!506 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !504, atomGroup: 2, atomRank: 1)
!507 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !504, atomGroup: 3, atomRank: 2)
!508 = !DILocation(line: 0, scope: !440, inlinedAt: !504)
!509 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !504)
!510 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !504)
!511 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !504, atomGroup: 4, atomRank: 3)
!512 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !504, atomGroup: 6, atomRank: 1)
!513 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !504)
!514 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !504)
!515 = !DILocation(line: 19, column: 73, scope: !516)
!516 = distinct !DILexicalBlock(scope: !496, file: !59, line: 19, column: 64)
!517 = !DILocation(line: 19, column: 78, scope: !516, atomGroup: 1, atomRank: 2)
!518 = !DILocation(line: 19, column: 85, scope: !516, atomGroup: 1, atomRank: 1)
!519 = !DILocation(line: 0, scope: !454, inlinedAt: !520)
!520 = distinct !DILocation(line: 19, column: 97, scope: !521)
!521 = distinct !DILexicalBlock(scope: !516, file: !59, line: 19, column: 96)
!522 = !DILocation(line: 22, column: 65, scope: !464, inlinedAt: !520)
!523 = !DILocation(line: 22, column: 73, scope: !464, inlinedAt: !520)
!524 = !DILocation(line: 22, column: 60, scope: !464, inlinedAt: !520)
!525 = !DILocation(line: 22, column: 57, scope: !464, inlinedAt: !520, atomGroup: 4, atomRank: 2)
!526 = !DILocation(line: 22, column: 50, scope: !464, inlinedAt: !520, atomGroup: 2, atomRank: 1)
!527 = !DILocation(line: 22, column: 41, scope: !453, inlinedAt: !520, atomGroup: 3, atomRank: 1)
!528 = distinct !{!528, !529, !530}
!529 = !DILocation(line: 22, column: 41, scope: !453, inlinedAt: !520)
!530 = !DILocation(line: 22, column: 74, scope: !453, inlinedAt: !520)
!531 = !DILocation(line: 22, column: 76, scope: !454, inlinedAt: !520)
!532 = !DILocation(line: 0, scope: !474, inlinedAt: !533)
!533 = distinct !DILocation(line: 19, column: 125, scope: !521)
!534 = !DILocation(line: 17, column: 40, scope: !474, inlinedAt: !533)
!535 = !DILocation(line: 17, column: 32, scope: !474, inlinedAt: !533)
!536 = !DILocation(line: 17, column: 43, scope: !474, inlinedAt: !533)
!537 = !DILocation(line: 19, column: 143, scope: !521)
!538 = !DILocation(line: 19, column: 180, scope: !521)
!539 = !DILocation(line: 19, column: 238, scope: !521, atomGroup: 3, atomRank: 1)
!540 = !DILocation(line: 19, column: 256, scope: !521, atomGroup: 4, atomRank: 1)
!541 = !DILocation(line: 19, column: 263, scope: !521)
!542 = !DILocation(line: 19, column: 280, scope: !496, atomGroup: 5, atomRank: 1)
!543 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !544, atomGroup: 1, atomRank: 1)
!544 = distinct !DILocation(line: 19, column: 289, scope: !496)
!545 = !DILocation(line: 19, column: 301, scope: !496, atomGroup: 6, atomRank: 1)
!546 = distinct !DISubprogram(name: "Port_TerrainSetMaterial", scope: !59, file: !59, line: 20, type: !497, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !547, keyInstructions: true)
!547 = !{!548, !549}
!548 = !DILocalVariable(name: "stage", arg: 1, scope: !546, file: !59, line: 20, type: !5)
!549 = !DILocalVariable(name: "kind", arg: 2, scope: !546, file: !59, line: 20, type: !5)
!550 = !DILocation(line: 0, scope: !546)
!551 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !552)
!552 = distinct !DILocation(line: 20, column: 50, scope: !546)
!553 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !552, atomGroup: 1, atomRank: 3)
!554 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !552, atomGroup: 2, atomRank: 1)
!555 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !552, atomGroup: 3, atomRank: 2)
!556 = !DILocation(line: 0, scope: !440, inlinedAt: !552)
!557 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !552)
!558 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !552)
!559 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !552, atomGroup: 4, atomRank: 3)
!560 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !552, atomGroup: 6, atomRank: 1)
!561 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !552)
!562 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !552)
!563 = !DILocation(line: 20, column: 79, scope: !564)
!564 = distinct !DILexicalBlock(scope: !546, file: !59, line: 20, column: 63)
!565 = !DILocation(line: 20, column: 68, scope: !564, atomGroup: 1, atomRank: 2)
!566 = !DILocation(line: 20, column: 68, scope: !564, atomGroup: 1, atomRank: 1)
!567 = !DILocation(line: 20, column: 109, scope: !564, atomGroup: 3, atomRank: 1)
!568 = !DILocation(line: 20, column: 101, scope: !564, atomGroup: 2, atomRank: 1)
!569 = !DILocation(line: 20, column: 85, scope: !564)
!570 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !571, atomGroup: 1, atomRank: 1)
!571 = distinct !DILocation(line: 20, column: 127, scope: !546)
!572 = !DILocation(line: 20, column: 139, scope: !546, atomGroup: 5, atomRank: 1)
!573 = distinct !DISubprogram(name: "Port_TerrainGetMaterial", scope: !59, file: !59, line: 21, type: !574, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !576, keyInstructions: true)
!574 = !DISubroutineType(types: !575)
!575 = !{!5, !5}
!576 = !{!577, !578}
!577 = !DILocalVariable(name: "stage", arg: 1, scope: !573, file: !59, line: 21, type: !5)
!578 = !DILocalVariable(name: "kind", scope: !573, file: !59, line: 21, type: !5)
!579 = !DILocation(line: 0, scope: !573)
!580 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !581)
!581 = distinct !DILocation(line: 21, column: 49, scope: !573)
!582 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !581, atomGroup: 1, atomRank: 3)
!583 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !581, atomGroup: 2, atomRank: 1)
!584 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !581, atomGroup: 3, atomRank: 2)
!585 = !DILocation(line: 0, scope: !440, inlinedAt: !581)
!586 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !581)
!587 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !581)
!588 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !581, atomGroup: 4, atomRank: 3)
!589 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !581, atomGroup: 6, atomRank: 1)
!590 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !581)
!591 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !581)
!592 = !DILocation(line: 21, column: 80, scope: !573)
!593 = !DILocation(line: 21, column: 69, scope: !573, atomGroup: 2, atomRank: 2)
!594 = !DILocation(line: 21, column: 64, scope: !573, atomGroup: 2, atomRank: 1)
!595 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !596, atomGroup: 1, atomRank: 1)
!596 = distinct !DILocation(line: 21, column: 106, scope: !573)
!597 = !DILocation(line: 21, column: 118, scope: !573, atomGroup: 4, atomRank: 1)
!598 = distinct !DISubprogram(name: "Port_TerrainSnapshot", scope: !59, file: !59, line: 22, type: !599, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !601, keyInstructions: true)
!599 = !DISubroutineType(types: !600)
!600 = !{!5, !137}
!601 = !{!602, !603}
!602 = !DILocalVariable(name: "out", arg: 1, scope: !598, file: !59, line: 22, type: !137)
!603 = !DILocalVariable(name: "n", scope: !598, file: !59, line: 22, type: !5)
!604 = !DILocation(line: 0, scope: !598)
!605 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !606)
!606 = distinct !DILocation(line: 22, column: 42, scope: !598)
!607 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !606, atomGroup: 1, atomRank: 3)
!608 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !606, atomGroup: 2, atomRank: 1)
!609 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !606, atomGroup: 3, atomRank: 2)
!610 = !DILocation(line: 0, scope: !440, inlinedAt: !606)
!611 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !606)
!612 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !606)
!613 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !606, atomGroup: 4, atomRank: 3)
!614 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !606, atomGroup: 6, atomRank: 1)
!615 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !606)
!616 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !606)
!617 = !DILocation(line: 22, column: 52, scope: !598)
!618 = !DILocation(line: 22, column: 102, scope: !598)
!619 = !DILocation(line: 22, column: 93, scope: !598, atomGroup: 2, atomRank: 2)
!620 = !DILocation(line: 22, column: 93, scope: !598, atomGroup: 2, atomRank: 1)
!621 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !622, atomGroup: 1, atomRank: 1)
!622 = distinct !DILocation(line: 22, column: 127, scope: !598)
!623 = !DILocation(line: 22, column: 139, scope: !598, atomGroup: 4, atomRank: 1)
!624 = !DISubprogram(name: "memcpy", scope: !493, file: !493, line: 50, type: !625, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!625 = !DISubroutineType(types: !626)
!626 = !{!137, !627, !628, !53}
!627 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !137)
!628 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !138)
!629 = distinct !DISubprogram(name: "Port_TerrainAdd", scope: !59, file: !59, line: 24, type: !599, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !630, keyInstructions: true)
!630 = !{!631, !632, !633, !634, !635, !636}
!631 = !DILocalVariable(name: "event", arg: 1, scope: !629, file: !59, line: 24, type: !137)
!632 = !DILocalVariable(name: "e", scope: !629, file: !59, line: 24, type: !6)
!633 = !DILocalVariable(name: "ret", scope: !629, file: !59, line: 24, type: !5)
!634 = !DILocalVariable(name: "count", scope: !629, file: !59, line: 24, type: !5)
!635 = !DILocalVariable(name: "stage", scope: !629, file: !59, line: 24, type: !5)
!636 = !DILocalVariable(name: "next", scope: !629, file: !59, line: 24, type: !27)
!637 = distinct !DIAssignID()
!638 = !DILocation(line: 0, scope: !629)
!639 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !640)
!640 = distinct !DILocation(line: 24, column: 69, scope: !629)
!641 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !640, atomGroup: 1, atomRank: 3)
!642 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !640, atomGroup: 2, atomRank: 1)
!643 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !640, atomGroup: 3, atomRank: 2)
!644 = !DILocation(line: 0, scope: !440, inlinedAt: !640)
!645 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !640)
!646 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !640)
!647 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !640, atomGroup: 4, atomRank: 3)
!648 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !640, atomGroup: 6, atomRank: 1)
!649 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !640)
!650 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !640)
!651 = !DILocation(line: 24, column: 79, scope: !629)
!652 = !DILocation(line: 24, column: 92, scope: !629, atomGroup: 2, atomRank: 1)
!653 = distinct !DIAssignID()
!654 = !DILocation(line: 24, column: 105, scope: !629, atomGroup: 3, atomRank: 2)
!655 = !DILocation(line: 24, column: 124, scope: !656, atomGroup: 4, atomRank: 2)
!656 = distinct !DILexicalBlock(scope: !629, file: !59, line: 24, column: 124)
!657 = !DILocation(line: 24, column: 127, scope: !656, atomGroup: 4, atomRank: 1)
!658 = !DILocation(line: 24, column: 130, scope: !656)
!659 = !DILocation(line: 24, column: 130, scope: !656, atomGroup: 5, atomRank: 2)
!660 = !DILocation(line: 24, column: 127, scope: !656, atomGroup: 5, atomRank: 1)
!661 = !DILocation(line: 24, column: 175, scope: !629, atomGroup: 1331, atomRank: 2)
!662 = !DILocation(line: 24, column: 196, scope: !629, atomGroup: 1332, atomRank: 2)
!663 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !664, atomGroup: 1333, atomRank: 1)
!664 = distinct !DILocation(line: 24, column: 202, scope: !629)
!665 = !DILocation(line: 24, column: 217, scope: !666, atomGroup: 1334, atomRank: 1)
!666 = distinct !DILexicalBlock(scope: !629, file: !59, line: 24, column: 217)
!667 = !DILocation(line: 24, column: 175, scope: !629, atomGroup: 7, atomRank: 2)
!668 = !DILocation(line: 24, column: 196, scope: !629, atomGroup: 8, atomRank: 2)
!669 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !664, atomGroup: 1, atomRank: 1)
!670 = !DILocalVariable(name: "s", arg: 1, scope: !671, file: !59, line: 12, type: !137)
!671 = distinct !DISubprogram(name: "td_apply_structures", scope: !59, file: !59, line: 12, type: !672, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !674, keyInstructions: true)
!672 = !DISubroutineType(types: !673)
!673 = !{null, !137}
!674 = !{!670, !675}
!675 = !DILocalVariable(name: "t0", scope: !671, file: !59, line: 12, type: !84)
!676 = !DILocation(line: 0, scope: !671, inlinedAt: !677)
!677 = distinct !DILocation(line: 24, column: 221, scope: !666)
!678 = !DILocation(line: 12, column: 53, scope: !671, inlinedAt: !677, atomGroup: 1, atomRank: 2)
!679 = !DILocation(line: 12, column: 75, scope: !671, inlinedAt: !677)
!680 = !DILocation(line: 12, column: 106, scope: !671, inlinedAt: !677)
!681 = !DILocation(line: 24, column: 221, scope: !666)
!682 = !DILocation(line: 24, column: 256, scope: !683)
!683 = distinct !DILexicalBlock(scope: !629, file: !59, line: 24, column: 251)
!684 = !DILocation(line: 24, column: 256, scope: !683, atomGroup: 10, atomRank: 2)
!685 = !DILocation(line: 24, column: 256, scope: !683, atomGroup: 10, atomRank: 1)
!686 = !DILocation(line: 24, column: 258, scope: !683, atomGroup: 11, atomRank: 2)
!687 = !DILocation(line: 24, column: 258, scope: !683, atomGroup: 11, atomRank: 1)
!688 = !DILocation(line: 24, column: 272, scope: !683)
!689 = !DILocation(line: 24, column: 413, scope: !683)
!690 = !DILocation(line: 24, column: 421, scope: !683)
!691 = !DILocation(line: 24, column: 446, scope: !683)
!692 = !DILocation(line: 24, column: 448, scope: !683)
!693 = !DILocation(line: 24, column: 437, scope: !683)
!694 = !DILocation(line: 24, column: 463, scope: !683)
!695 = !DILocation(line: 24, column: 465, scope: !683)
!696 = !DILocation(line: 24, column: 454, scope: !683)
!697 = !DILocation(line: 24, column: 480, scope: !683)
!698 = !DILocation(line: 24, column: 482, scope: !683)
!699 = !DILocation(line: 24, column: 471, scope: !683)
!700 = !DILocation(line: 24, column: 497, scope: !683)
!701 = !DILocation(line: 24, column: 498, scope: !683)
!702 = !DILocation(line: 24, column: 488, scope: !683)
!703 = !DILocation(line: 24, column: 513, scope: !683)
!704 = !DILocation(line: 24, column: 518, scope: !683)
!705 = !DILocation(line: 24, column: 504, scope: !683)
!706 = !DILocation(line: 24, column: 263, scope: !683)
!707 = !DILocation(line: 24, column: 536, scope: !629)
!708 = !DILocation(line: 24, column: 525, scope: !629, atomGroup: 13, atomRank: 1)
!709 = distinct !DISubprogram(name: "TD_Add", scope: !8, file: !8, line: 56, type: !710, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !715, keyInstructions: true)
!710 = !DISubroutineType(types: !711)
!711 = !{!5, !712, !713}
!712 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!713 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !714, size: 64)
!714 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!715 = !{!716, !717, !718, !719, !720, !721, !722, !727}
!716 = !DILocalVariable(name: "t", arg: 1, scope: !709, file: !8, line: 56, type: !712)
!717 = !DILocalVariable(name: "e", arg: 2, scope: !709, file: !8, line: 56, type: !713)
!718 = !DILocalVariable(name: "s", scope: !709, file: !8, line: 57, type: !36)
!719 = !DILocalVariable(name: "i", scope: !709, file: !8, line: 57, type: !5)
!720 = !DILocalVariable(name: "small", scope: !709, file: !8, line: 57, type: !5)
!721 = !DILocalVariable(name: "large", scope: !709, file: !8, line: 57, type: !5)
!722 = !DILocalVariable(name: "p", scope: !723, file: !8, line: 63, type: !726)
!723 = distinct !DILexicalBlock(scope: !724, file: !8, line: 62, column: 25)
!724 = distinct !DILexicalBlock(scope: !725, file: !8, line: 62, column: 2)
!725 = distinct !DILexicalBlock(scope: !709, file: !8, line: 62, column: 2)
!726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!727 = !DILocalVariable(name: "big", scope: !728, file: !8, line: 74, type: !5)
!728 = distinct !DILexicalBlock(scope: !729, file: !8, line: 74, column: 13)
!729 = distinct !DILexicalBlock(scope: !709, file: !8, line: 74, column: 5)
!730 = distinct !DIAssignID()
!731 = !DILocation(line: 0, scope: !709)
!732 = !DILocation(line: 57, column: 2, scope: !709)
!733 = !DILocation(line: 58, column: 9, scope: !734)
!734 = distinct !DILexicalBlock(scope: !709, file: !8, line: 58, column: 5)
!735 = !DILocation(line: 58, column: 6, scope: !734, atomGroup: 3, atomRank: 2)
!736 = !DILocation(line: 58, column: 16, scope: !734, atomGroup: 3, atomRank: 1)
!737 = !DILocation(line: 58, column: 36, scope: !734)
!738 = !DILocation(line: 0, scope: !265, inlinedAt: !739)
!739 = distinct !DILocation(line: 58, column: 23, scope: !734)
!740 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !739)
!741 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !739)
!742 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !739, atomGroup: 2, atomRank: 2)
!743 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !739, atomGroup: 2, atomRank: 1)
!744 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !739)
!745 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !739)
!746 = !DILocation(line: 58, column: 39, scope: !734, atomGroup: 5, atomRank: 1)
!747 = !DILocation(line: 58, column: 55, scope: !734)
!748 = !DILocation(line: 0, scope: !265, inlinedAt: !749)
!749 = distinct !DILocation(line: 58, column: 42, scope: !734)
!750 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !749)
!751 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !749)
!752 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !749, atomGroup: 2, atomRank: 2)
!753 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !749, atomGroup: 2, atomRank: 1)
!754 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !749)
!755 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !749)
!756 = !DILocation(line: 58, column: 58, scope: !734, atomGroup: 6, atomRank: 1)
!757 = !DILocation(line: 58, column: 74, scope: !734)
!758 = !DILocation(line: 0, scope: !265, inlinedAt: !759)
!759 = distinct !DILocation(line: 58, column: 61, scope: !734)
!760 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !759)
!761 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !759)
!762 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !759, atomGroup: 2, atomRank: 2)
!763 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !759, atomGroup: 2, atomRank: 1)
!764 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !759)
!765 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !759)
!766 = !DILocation(line: 58, column: 77, scope: !734, atomGroup: 7, atomRank: 1)
!767 = !DILocation(line: 58, column: 93, scope: !734)
!768 = !DILocation(line: 0, scope: !265, inlinedAt: !769)
!769 = distinct !DILocation(line: 58, column: 80, scope: !734)
!770 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !769)
!771 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !769)
!772 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !769, atomGroup: 2, atomRank: 2)
!773 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !769, atomGroup: 2, atomRank: 1)
!774 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !769)
!775 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !769)
!776 = !DILocation(line: 58, column: 96, scope: !734, atomGroup: 8, atomRank: 1)
!777 = !DILocation(line: 58, column: 112, scope: !734)
!778 = !DILocation(line: 0, scope: !265, inlinedAt: !779)
!779 = distinct !DILocation(line: 58, column: 99, scope: !734)
!780 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !779)
!781 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !779)
!782 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !779, atomGroup: 2, atomRank: 2)
!783 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !779, atomGroup: 2, atomRank: 1)
!784 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !779)
!785 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !779)
!786 = !DILocation(line: 58, column: 115, scope: !734, atomGroup: 9, atomRank: 1)
!787 = !DILocation(line: 58, column: 320, scope: !734)
!788 = !DILocation(line: 58, column: 303, scope: !734)
!789 = !DILocation(line: 58, column: 456, scope: !734)
!790 = !DILocation(line: 58, column: 466, scope: !734, atomGroup: 10, atomRank: 2)
!791 = !DILocation(line: 59, column: 5, scope: !734, atomGroup: 10, atomRank: 1)
!792 = !DILocation(line: 59, column: 222, scope: !734)
!793 = !DILocation(line: 59, column: 205, scope: !734)
!794 = !DILocation(line: 59, column: 370, scope: !734)
!795 = !DILocation(line: 59, column: 380, scope: !734, atomGroup: 11, atomRank: 2)
!796 = !DILocation(line: 59, column: 385, scope: !734, atomGroup: 11, atomRank: 1)
!797 = !DILocation(line: 59, column: 390, scope: !734)
!798 = !DILocation(line: 59, column: 391, scope: !734, atomGroup: 12, atomRank: 2)
!799 = !DILocation(line: 59, column: 393, scope: !734, atomGroup: 12, atomRank: 1)
!800 = !DILocation(line: 59, column: 408, scope: !734)
!801 = !DILocation(line: 59, column: 413, scope: !734, atomGroup: 14, atomRank: 2)
!802 = !DILocation(line: 59, column: 416, scope: !734, atomGroup: 14, atomRank: 1)
!803 = !DILocation(line: 59, column: 638, scope: !734)
!804 = !DILocation(line: 59, column: 621, scope: !734)
!805 = !DILocation(line: 59, column: 777, scope: !734)
!806 = !DILocation(line: 59, column: 787, scope: !734, atomGroup: 16, atomRank: 2)
!807 = !DILocation(line: 59, column: 792, scope: !734, atomGroup: 16, atomRank: 1)
!808 = !DILocation(line: 59, column: 1000, scope: !734)
!809 = !DILocation(line: 59, column: 983, scope: !734)
!810 = !DILocation(line: 59, column: 1139, scope: !734)
!811 = !DILocation(line: 59, column: 1149, scope: !734, atomGroup: 17, atomRank: 2)
!812 = !DILocation(line: 59, column: 1154, scope: !734, atomGroup: 17, atomRank: 1)
!813 = !DILocation(line: 59, column: 1165, scope: !734)
!814 = !DILocation(line: 59, column: 1156, scope: !734)
!815 = !DILocation(line: 59, column: 1168, scope: !734, atomGroup: 18, atomRank: 2)
!816 = !DILocation(line: 59, column: 1182, scope: !734, atomGroup: 18, atomRank: 1)
!817 = !DILocation(line: 59, column: 1193, scope: !734)
!818 = !DILocation(line: 59, column: 1184, scope: !734)
!819 = !DILocation(line: 59, column: 1196, scope: !734, atomGroup: 19, atomRank: 2)
!820 = !DILocation(line: 59, column: 1182, scope: !734, atomGroup: 19, atomRank: 1)
!821 = !DILocation(line: 60, column: 16, scope: !709, atomGroup: 21, atomRank: 2)
!822 = !DILocation(line: 60, column: 22, scope: !709, atomGroup: 21, atomRank: 2)
!823 = !DILocation(line: 60, column: 28, scope: !709, atomGroup: 21, atomRank: 2)
!824 = !DILocation(line: 60, column: 34, scope: !709, atomGroup: 21, atomRank: 2)
!825 = !DILocation(line: 60, column: 40, scope: !709, atomGroup: 21, atomRank: 2)
!826 = !DILocation(line: 60, column: 46, scope: !709, atomGroup: 21, atomRank: 2)
!827 = !DILocation(line: 60, column: 51, scope: !709, atomGroup: 21, atomRank: 2)
!828 = !DILocation(line: 60, column: 60, scope: !709, atomGroup: 21, atomRank: 2)
!829 = !DILocation(line: 60, column: 66, scope: !709, atomGroup: 21, atomRank: 2)
!830 = !DILocation(line: 60, column: 72, scope: !709, atomGroup: 21, atomRank: 2)
!831 = !DILocation(line: 60, column: 82, scope: !709)
!832 = !DILocation(line: 60, column: 82, scope: !709, atomGroup: 21, atomRank: 2)
!833 = !DILocation(line: 60, column: 4, scope: !709, atomGroup: 21, atomRank: 1)
!834 = distinct !DIAssignID()
!835 = distinct !DIAssignID()
!836 = distinct !DIAssignID()
!837 = distinct !DIAssignID()
!838 = distinct !DIAssignID()
!839 = distinct !DIAssignID()
!840 = distinct !DIAssignID()
!841 = distinct !DIAssignID()
!842 = distinct !DIAssignID()
!843 = distinct !DIAssignID()
!844 = distinct !DIAssignID()
!845 = distinct !DIAssignID()
!846 = !DILocation(line: 61, column: 12, scope: !847, atomGroup: 22, atomRank: 2)
!847 = distinct !DILexicalBlock(scope: !709, file: !8, line: 61, column: 5)
!848 = !DILocation(line: 61, column: 12, scope: !847, atomGroup: 22, atomRank: 1)
!849 = !DILocation(line: 61, column: 21, scope: !850, atomGroup: 23, atomRank: 1)
!850 = distinct !DILexicalBlock(scope: !847, file: !8, line: 61, column: 16)
!851 = distinct !DIAssignID()
!852 = !DILocation(line: 61, column: 31, scope: !850, atomGroup: 24, atomRank: 1)
!853 = distinct !DIAssignID()
!854 = !DILocation(line: 61, column: 37, scope: !850)
!855 = !DILocation(line: 62, column: 15, scope: !724)
!856 = !DILocation(line: 62, column: 11, scope: !724, atomGroup: 334, atomRank: 1)
!857 = !DILocation(line: 62, column: 2, scope: !725, atomGroup: 335, atomRank: 1)
!858 = !DILocation(line: 63, column: 13, scope: !723, atomGroup: 28, atomRank: 2)
!859 = !DILocation(line: 0, scope: !723)
!860 = !DILocation(line: 64, column: 9, scope: !861)
!861 = distinct !DILexicalBlock(scope: !723, file: !8, line: 64, column: 6)
!862 = !DILocation(line: 64, column: 6, scope: !861, atomGroup: 29, atomRank: 2)
!863 = !DILocation(line: 64, column: 13, scope: !861, atomGroup: 29, atomRank: 1)
!864 = !DILocation(line: 64, column: 18, scope: !861)
!865 = !DILocation(line: 64, column: 19, scope: !861, atomGroup: 30, atomRank: 2)
!866 = !DILocation(line: 64, column: 13, scope: !861, atomGroup: 30, atomRank: 1)
!867 = !DILocation(line: 64, column: 28, scope: !861, atomGroup: 31, atomRank: 2)
!868 = !DILocation(line: 64, column: 23, scope: !861)
!869 = !DILocation(line: 64, column: 41, scope: !861, atomGroup: 32, atomRank: 2)
!870 = !DILocation(line: 65, column: 6, scope: !871)
!871 = distinct !DILexicalBlock(scope: !723, file: !8, line: 65, column: 6)
!872 = !DILocation(line: 65, column: 29, scope: !871)
!873 = !DILocation(line: 65, column: 30, scope: !871)
!874 = !DILocation(line: 65, column: 34, scope: !871)
!875 = !DILocation(line: 65, column: 25, scope: !871, atomGroup: 33, atomRank: 2)
!876 = !DILocation(line: 65, column: 36, scope: !871, atomGroup: 33, atomRank: 1)
!877 = !DILocation(line: 65, column: 47, scope: !871)
!878 = !DILocation(line: 65, column: 49, scope: !871)
!879 = !DILocation(line: 65, column: 38, scope: !871)
!880 = !DILocation(line: 65, column: 55, scope: !871, atomGroup: 34, atomRank: 2)
!881 = !DILocation(line: 65, column: 36, scope: !871, atomGroup: 34, atomRank: 1)
!882 = !DILocation(line: 66, column: 14, scope: !883, atomGroup: 35, atomRank: 1)
!883 = distinct !DILexicalBlock(scope: !884, file: !8, line: 66, column: 7)
!884 = distinct !DILexicalBlock(scope: !871, file: !8, line: 65, column: 60)
!885 = !DILocation(line: 66, column: 20, scope: !883)
!886 = !DILocation(line: 66, column: 17, scope: !883, atomGroup: 36, atomRank: 2)
!887 = !DILocation(line: 66, column: 24, scope: !883, atomGroup: 36, atomRank: 1)
!888 = !DILocation(line: 66, column: 26, scope: !883)
!889 = !DILocation(line: 66, column: 51, scope: !883)
!890 = !DILocation(line: 66, column: 52, scope: !883)
!891 = !DILocation(line: 66, column: 57, scope: !883)
!892 = !DILocation(line: 66, column: 47, scope: !883, atomGroup: 37, atomRank: 2)
!893 = !DILocation(line: 66, column: 71, scope: !883, atomGroup: 37, atomRank: 1)
!894 = !DILocation(line: 66, column: 101, scope: !883)
!895 = !DILocation(line: 66, column: 106, scope: !883, atomGroup: 39, atomRank: 2)
!896 = !DILocation(line: 66, column: 96, scope: !883, atomGroup: 39, atomRank: 1)
!897 = !DILocation(line: 67, column: 28, scope: !898)
!898 = distinct !DILexicalBlock(scope: !883, file: !8, line: 66, column: 109)
!899 = !DILocation(line: 67, column: 41, scope: !898)
!900 = !DILocation(line: 67, column: 33, scope: !898)
!901 = !DILocation(line: 0, scope: !215, inlinedAt: !902)
!902 = distinct !DILocation(line: 67, column: 14, scope: !898)
!903 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !902, atomGroup: 2, atomRank: 2)
!904 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !902, atomGroup: 2, atomRank: 1)
!905 = !DILocation(line: 67, column: 13, scope: !898, atomGroup: 40, atomRank: 1)
!906 = !DILocation(line: 67, column: 65, scope: !898, atomGroup: 41, atomRank: 2)
!907 = !DILocation(line: 67, column: 65, scope: !898, atomGroup: 41, atomRank: 1)
!908 = !DILocation(line: 67, column: 80, scope: !898, atomGroup: 43, atomRank: 1)
!909 = !DILocation(line: 62, column: 22, scope: !724, atomGroup: 45, atomRank: 2)
!910 = !DILocation(line: 62, column: 11, scope: !724, atomGroup: 26, atomRank: 1)
!911 = !DILocation(line: 62, column: 2, scope: !725, atomGroup: 27, atomRank: 1)
!912 = distinct !{!912, !913, !914}
!913 = !DILocation(line: 62, column: 2, scope: !725)
!914 = !DILocation(line: 71, column: 2, scope: !725)
!915 = !DILocation(line: 72, column: 52, scope: !916, atomGroup: 51, atomRank: 2)
!916 = distinct !DILexicalBlock(scope: !709, file: !8, line: 72, column: 5)
!917 = !DILocation(line: 72, column: 42, scope: !916, atomGroup: 50, atomRank: 2)
!918 = !DILocation(line: 72, column: 13, scope: !916, atomGroup: 47, atomRank: 2)
!919 = !DILocation(line: 72, column: 17, scope: !916, atomGroup: 47, atomRank: 1)
!920 = !DILocation(line: 72, column: 21, scope: !916, atomGroup: 48, atomRank: 2)
!921 = !DILocation(line: 72, column: 27, scope: !916, atomGroup: 48, atomRank: 1)
!922 = !DILocation(line: 72, column: 20, scope: !916, atomGroup: 50, atomRank: 1)
!923 = !DILocation(line: 72, column: 17, scope: !916, atomGroup: 51, atomRank: 1)
!924 = !DILocation(line: 74, column: 8, scope: !729, atomGroup: 53, atomRank: 2)
!925 = !DILocation(line: 0, scope: !728)
!926 = !DILocation(line: 74, column: 8, scope: !729, atomGroup: 53, atomRank: 1)
!927 = !DILocation(line: 74, column: 33, scope: !928, atomGroup: 56, atomRank: 1)
!928 = distinct !DILexicalBlock(scope: !929, file: !8, line: 74, column: 24)
!929 = distinct !DILexicalBlock(scope: !728, file: !8, line: 74, column: 24)
!930 = !DILocation(line: 74, column: 24, scope: !929)
!931 = !DILocation(line: 74, column: 50, scope: !932)
!932 = distinct !DILexicalBlock(scope: !928, file: !8, line: 74, column: 50)
!933 = !DILocation(line: 74, column: 62, scope: !932)
!934 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 58, atomRank: 2)
!935 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 58, atomRank: 1)
!936 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 1471, atomRank: 2)
!937 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 1471, atomRank: 1)
!938 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 1475, atomRank: 2)
!939 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 1475, atomRank: 1)
!940 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 1479, atomRank: 2)
!941 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 1479, atomRank: 1)
!942 = !DILocation(line: 74, column: 44, scope: !928, atomGroup: 1480, atomRank: 2)
!943 = !DILocation(line: 74, column: 24, scope: !929, atomGroup: 1482, atomRank: 1)
!944 = distinct !{!944, !930, !945}
!945 = !DILocation(line: 74, column: 71, scope: !929)
!946 = !DILocation(line: 74, column: 24, scope: !929, atomGroup: 57, atomRank: 1)
!947 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 1467, atomRank: 2)
!948 = !DILocation(line: 74, column: 63, scope: !932, atomGroup: 1467, atomRank: 1)
!949 = !DILocation(line: 74, column: 44, scope: !928, atomGroup: 1468, atomRank: 2)
!950 = !DILocation(line: 74, column: 24, scope: !929, atomGroup: 1470, atomRank: 1)
!951 = distinct !{!951, !952}
!952 = !{!"llvm.loop.unroll.disable"}
!953 = !DILocation(line: 74, column: 80, scope: !954, atomGroup: 62, atomRank: 2)
!954 = distinct !DILexicalBlock(scope: !728, file: !8, line: 74, column: 77)
!955 = !DILocation(line: 75, column: 5, scope: !709)
!956 = !DILocation(line: 75, column: 19, scope: !709, atomGroup: 65, atomRank: 2)
!957 = !DILocation(line: 75, column: 19, scope: !709, atomGroup: 65, atomRank: 1)
!958 = !DILocation(line: 75, column: 2, scope: !709)
!959 = !DILocation(line: 75, column: 23, scope: !709, atomGroup: 64, atomRank: 1)
!960 = !DILocation(line: 75, column: 37, scope: !709, atomGroup: 67, atomRank: 1)
!961 = !DILocation(line: 76, column: 1, scope: !709)
!962 = !DILocation(line: 76, column: 1, scope: !709, atomGroup: 68, atomRank: 1)
!963 = distinct !DISubprogram(name: "td_commit_locked", scope: !59, file: !59, line: 23, type: !964, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !966, keyInstructions: true)
!964 = !DISubroutineType(types: !965)
!965 = !{!5, !712}
!966 = !{!967, !968, !969, !970, !971}
!967 = !DILocalVariable(name: "next", arg: 1, scope: !963, file: !59, line: 23, type: !712)
!968 = !DILocalVariable(name: "in", scope: !963, file: !59, line: 23, type: !150)
!969 = !DILocalVariable(name: "walls", scope: !963, file: !59, line: 23, type: !66)
!970 = !DILocalVariable(name: "ok", scope: !963, file: !59, line: 23, type: !5)
!971 = !DILocalVariable(name: "t0", scope: !963, file: !59, line: 23, type: !84)
!972 = distinct !DIAssignID()
!973 = !DILocation(line: 0, scope: !963)
!974 = distinct !DIAssignID()
!975 = !DILocation(line: 23, column: 43, scope: !963)
!976 = !DILocation(line: 23, column: 51, scope: !963, atomGroup: 1, atomRank: 1)
!977 = distinct !DIAssignID()
!978 = !DILocation(line: 23, column: 58, scope: !963)
!979 = !DILocation(line: 23, column: 65, scope: !963, atomGroup: 2, atomRank: 1)
!980 = distinct !DIAssignID()
!981 = !DILocation(line: 23, column: 94, scope: !963, atomGroup: 3, atomRank: 2)
!982 = !DILocation(line: 23, column: 116, scope: !963)
!983 = !DILocation(line: 23, column: 155, scope: !963, atomGroup: 4, atomRank: 2)
!984 = !DILocation(line: 23, column: 184, scope: !985, atomGroup: 5, atomRank: 2)
!985 = distinct !DILexicalBlock(scope: !963, file: !59, line: 23, column: 184)
!986 = !DILocation(line: 23, column: 184, scope: !985, atomGroup: 5, atomRank: 1)
!987 = !DILocation(line: 0, scope: !474, inlinedAt: !988)
!988 = distinct !DILocation(line: 23, column: 188, scope: !989)
!989 = distinct !DILexicalBlock(scope: !985, file: !59, line: 23, column: 187)
!990 = !DILocation(line: 17, column: 40, scope: !474, inlinedAt: !988)
!991 = !DILocation(line: 17, column: 32, scope: !474, inlinedAt: !988)
!992 = !DILocation(line: 17, column: 43, scope: !474, inlinedAt: !988)
!993 = !DILocation(line: 23, column: 213, scope: !989, atomGroup: 6, atomRank: 1)
!994 = !DILocation(line: 23, column: 228, scope: !989, atomGroup: 7, atomRank: 1)
!995 = !DILocation(line: 23, column: 234, scope: !989)
!996 = !DILocation(line: 0, scope: !474, inlinedAt: !997)
!997 = distinct !DILocation(line: 23, column: 240, scope: !998)
!998 = distinct !DILexicalBlock(scope: !985, file: !59, line: 23, column: 239)
!999 = !DILocation(line: 17, column: 40, scope: !474, inlinedAt: !997)
!1000 = !DILocation(line: 17, column: 32, scope: !474, inlinedAt: !997)
!1001 = !DILocation(line: 17, column: 43, scope: !474, inlinedAt: !997)
!1002 = !DILocation(line: 23, column: 266, scope: !998)
!1003 = !DILocation(line: 23, column: 257, scope: !998)
!1004 = !DILocalVariable(name: "i", arg: 1, scope: !1005, file: !67, line: 18, type: !149)
!1005 = distinct !DISubprogram(name: "TW_InputClear", scope: !67, file: !67, line: 18, type: !1006, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1008, keyInstructions: true)
!1006 = !DISubroutineType(types: !1007)
!1007 = !{null, !149}
!1008 = !{!1004}
!1009 = !DILocation(line: 0, scope: !1005, inlinedAt: !1010)
!1010 = distinct !DILocation(line: 23, column: 351, scope: !963)
!1011 = !DILocation(line: 18, column: 46, scope: !1005, inlinedAt: !1010)
!1012 = !DILocation(line: 18, column: 38, scope: !1005, inlinedAt: !1010)
!1013 = !DILocation(line: 18, column: 51, scope: !1005, inlinedAt: !1010)
!1014 = !DILocation(line: 23, column: 370, scope: !963)
!1015 = !DILocation(line: 23, column: 406, scope: !963)
!1016 = !DILocation(line: 23, column: 396, scope: !963, atomGroup: 9, atomRank: 1)
!1017 = distinct !DISubprogram(name: "fprintf", scope: !1018, file: !1018, line: 343, type: !1019, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1036, keyInstructions: true)
!1018 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!1019 = !DISubroutineType(cc: DW_CC_nocall, types: !1020)
!1020 = !{!5, !1021, !1034, null}
!1021 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1022, size: 64)
!1022 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !1018, line: 34, baseType: !1023)
!1023 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !1018, line: 24, size: 384, align: 64, elements: !1024)
!1024 = !{!1025, !1027, !1028, !1029, !1030, !1031, !1032, !1033}
!1025 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !1023, file: !1018, line: 25, baseType: !1026, size: 64)
!1026 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 64)
!1027 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !1023, file: !1018, line: 26, baseType: !5, size: 32, offset: 64)
!1028 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !1023, file: !1018, line: 27, baseType: !1026, size: 64, offset: 128)
!1029 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !1023, file: !1018, line: 28, baseType: !5, size: 32, offset: 192)
!1030 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !1023, file: !1018, line: 29, baseType: !5, size: 32, offset: 224)
!1031 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !1023, file: !1018, line: 30, baseType: !5, size: 32, offset: 256)
!1032 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !1023, file: !1018, line: 31, baseType: !5, size: 32, offset: 288)
!1033 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !1023, file: !1018, line: 32, baseType: !1026, size: 64, offset: 320)
!1034 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1035, size: 64)
!1035 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !61)
!1036 = !{!1037, !1038, !1039, !1040}
!1037 = !DILocalVariable(name: "__stream", arg: 1, scope: !1017, file: !1018, line: 343, type: !1021)
!1038 = !DILocalVariable(name: "__format", arg: 2, scope: !1017, file: !1018, line: 343, type: !1034)
!1039 = !DILocalVariable(name: "__retval", scope: !1017, file: !1018, line: 345, type: !5)
!1040 = !DILocalVariable(name: "__local_argv", scope: !1017, file: !1018, line: 346, type: !1041)
!1041 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !59, baseType: !1026)
!1042 = distinct !DIAssignID()
!1043 = !DILocation(line: 0, scope: !1017)
!1044 = !DILocation(line: 346, column: 3, scope: !1017)
!1045 = !DILocation(line: 346, column: 35, scope: !1017)
!1046 = !DILocation(line: 347, column: 52, scope: !1017)
!1047 = !DILocation(line: 347, column: 14, scope: !1017, atomGroup: 1, atomRank: 2)
!1048 = !DILocation(line: 348, column: 3, scope: !1017)
!1049 = !DILocation(line: 350, column: 1, scope: !1017)
!1050 = !DILocation(line: 349, column: 3, scope: !1017, atomGroup: 3, atomRank: 1)
!1051 = !DISubprogram(name: "__acrt_iob_func", scope: !1018, file: !1018, line: 80, type: !1052, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1052 = !DISubroutineType(types: !1053)
!1053 = !{!1021, !84}
!1054 = distinct !DISubprogram(name: "Port_TerrainImpact", scope: !59, file: !59, line: 26, type: !599, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1055, keyInstructions: true)
!1055 = !{!1056, !1057, !1058, !1059, !1060, !1066, !1067, !1070, !1073, !1074, !1076, !1077, !1078, !1079, !1080, !1081, !1082, !1083, !1084, !1088, !1089, !1090, !1091, !1095, !1096}
!1056 = !DILocalVariable(name: "event", arg: 1, scope: !1054, file: !59, line: 26, type: !137)
!1057 = !DILocalVariable(name: "e", scope: !1054, file: !59, line: 26, type: !7)
!1058 = !DILocalVariable(name: "t", scope: !1054, file: !59, line: 26, type: !27)
!1059 = !DILocalVariable(name: "i", scope: !1054, file: !59, line: 26, type: !5)
!1060 = !DILocalVariable(name: "c", scope: !1061, file: !59, line: 31, type: !726)
!1061 = distinct !DILexicalBlock(scope: !1062, file: !59, line: 31, column: 25)
!1062 = distinct !DILexicalBlock(scope: !1063, file: !59, line: 31, column: 3)
!1063 = distinct !DILexicalBlock(scope: !1064, file: !59, line: 31, column: 3)
!1064 = distinct !DILexicalBlock(scope: !1065, file: !59, line: 28, column: 13)
!1065 = distinct !DILexicalBlock(scope: !1054, file: !59, line: 28, column: 5)
!1066 = !DILocalVariable(name: "ground", scope: !1061, file: !59, line: 31, type: !16)
!1067 = !DILocalVariable(name: "ret", scope: !1068, file: !59, line: 33, type: !5)
!1068 = distinct !DILexicalBlock(scope: !1069, file: !59, line: 32, column: 94)
!1069 = distinct !DILexicalBlock(scope: !1061, file: !59, line: 32, column: 7)
!1070 = !DILocalVariable(name: "next", scope: !1071, file: !59, line: 33, type: !27)
!1071 = distinct !DILexicalBlock(scope: !1072, file: !59, line: 33, column: 66)
!1072 = distinct !DILexicalBlock(scope: !1068, file: !59, line: 33, column: 28)
!1073 = !DILocalVariable(name: "fit", scope: !1064, file: !59, line: 36, type: !5)
!1074 = !DILocalVariable(name: "dx", scope: !1075, file: !59, line: 39, type: !16)
!1075 = distinct !DILexicalBlock(scope: !1054, file: !59, line: 39, column: 2)
!1076 = !DILocalVariable(name: "dz", scope: !1075, file: !59, line: 39, type: !16)
!1077 = !DILocalVariable(name: "len", scope: !1075, file: !59, line: 39, type: !16)
!1078 = !DILocalVariable(name: "k", scope: !1075, file: !59, line: 39, type: !5)
!1079 = !DILocalVariable(name: "start", scope: !1075, file: !59, line: 39, type: !5)
!1080 = !DILocalVariable(name: "run", scope: !1075, file: !59, line: 39, type: !5)
!1081 = !DILocalVariable(name: "best", scope: !1075, file: !59, line: 39, type: !5)
!1082 = !DILocalVariable(name: "lo", scope: !1075, file: !59, line: 39, type: !5)
!1083 = !DILocalVariable(name: "hi", scope: !1075, file: !59, line: 39, type: !5)
!1084 = !DILocalVariable(name: "u", scope: !1085, file: !59, line: 40, type: !16)
!1085 = distinct !DILexicalBlock(scope: !1086, file: !59, line: 40, column: 22)
!1086 = distinct !DILexicalBlock(scope: !1087, file: !59, line: 40, column: 3)
!1087 = distinct !DILexicalBlock(scope: !1075, file: !59, line: 40, column: 3)
!1088 = !DILocalVariable(name: "x", scope: !1085, file: !59, line: 40, type: !16)
!1089 = !DILocalVariable(name: "z", scope: !1085, file: !59, line: 40, type: !16)
!1090 = !DILocalVariable(name: "free", scope: !1085, file: !59, line: 40, type: !5)
!1091 = !DILocalVariable(name: "c", scope: !1092, file: !59, line: 41, type: !726)
!1092 = distinct !DILexicalBlock(scope: !1093, file: !59, line: 41, column: 26)
!1093 = distinct !DILexicalBlock(scope: !1094, file: !59, line: 41, column: 4)
!1094 = distinct !DILexicalBlock(scope: !1085, file: !59, line: 41, column: 4)
!1095 = !DILocalVariable(name: "u", scope: !1075, file: !59, line: 46, type: !16)
!1096 = !DILocalVariable(name: "v", scope: !1075, file: !59, line: 46, type: !16)
!1097 = distinct !DIAssignID()
!1098 = !DILocation(line: 0, scope: !1054)
!1099 = distinct !DIAssignID()
!1100 = distinct !DIAssignID()
!1101 = !DILocation(line: 0, scope: !1071)
!1102 = !DILocation(line: 26, column: 36, scope: !1054)
!1103 = !DILocation(line: 26, column: 46, scope: !1054, atomGroup: 1, atomRank: 1)
!1104 = distinct !DIAssignID()
!1105 = !DILocation(line: 26, column: 63, scope: !1054)
!1106 = !DILocation(line: 0, scope: !598, inlinedAt: !1107)
!1107 = distinct !DILocation(line: 27, column: 6, scope: !1108)
!1108 = distinct !DILexicalBlock(scope: !1054, file: !59, line: 27, column: 5)
!1109 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1110)
!1110 = distinct !DILocation(line: 22, column: 42, scope: !598, inlinedAt: !1107)
!1111 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1110, atomGroup: 1, atomRank: 3)
!1112 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1110, atomGroup: 2, atomRank: 1)
!1113 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !1110, atomGroup: 3, atomRank: 2)
!1114 = !DILocation(line: 0, scope: !440, inlinedAt: !1110)
!1115 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !1110)
!1116 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !1110)
!1117 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !1110, atomGroup: 4, atomRank: 3)
!1118 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !1110, atomGroup: 6, atomRank: 1)
!1119 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !1110)
!1120 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !1110)
!1121 = !DILocation(line: 22, column: 52, scope: !598, inlinedAt: !1107)
!1122 = !DILocation(line: 22, column: 102, scope: !598, inlinedAt: !1107)
!1123 = !DILocation(line: 22, column: 93, scope: !598, inlinedAt: !1107, atomGroup: 2, atomRank: 2)
!1124 = !DILocation(line: 22, column: 93, scope: !598, inlinedAt: !1107, atomGroup: 2, atomRank: 1)
!1125 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !1126, atomGroup: 1, atomRank: 1)
!1126 = distinct !DILocation(line: 22, column: 127, scope: !598, inlinedAt: !1107)
!1127 = !DILocation(line: 27, column: 6, scope: !1108, atomGroup: 2, atomRank: 2)
!1128 = !DILocation(line: 27, column: 5, scope: !1108, atomGroup: 2, atomRank: 1)
!1129 = !DILocation(line: 27, column: 38, scope: !1108, atomGroup: 3, atomRank: 2)
!1130 = !DILocation(line: 27, column: 31, scope: !1108, atomGroup: 3, atomRank: 1)
!1131 = !DILocation(line: 28, column: 8, scope: !1065)
!1132 = !DILocation(line: 28, column: 6, scope: !1065, atomGroup: 4, atomRank: 2)
!1133 = !DILocation(line: 28, column: 5, scope: !1065, atomGroup: 4, atomRank: 1)
!1134 = !DILocation(line: 31, column: 12, scope: !1062, atomGroup: 1348, atomRank: 1)
!1135 = !DILocation(line: 31, column: 3, scope: !1063, atomGroup: 1349, atomRank: 1)
!1136 = !DILocation(line: 31, column: 12, scope: !1062, atomGroup: 6, atomRank: 1)
!1137 = !DILocation(line: 31, column: 42, scope: !1061, atomGroup: 8, atomRank: 2)
!1138 = !DILocation(line: 0, scope: !1061)
!1139 = !DILocation(line: 31, column: 61, scope: !1061)
!1140 = !DILocation(line: 31, column: 67, scope: !1061)
!1141 = !DILocation(line: 31, column: 79, scope: !1061)
!1142 = !DILocation(line: 31, column: 75, scope: !1061)
!1143 = !DILocation(line: 31, column: 69, scope: !1061)
!1144 = !DILocation(line: 31, column: 63, scope: !1061)
!1145 = !DILocation(line: 31, column: 86, scope: !1061)
!1146 = !DILocation(line: 31, column: 98, scope: !1061)
!1147 = !DILocation(line: 31, column: 94, scope: !1061)
!1148 = !DILocation(line: 31, column: 88, scope: !1061)
!1149 = !DILocation(line: 31, column: 82, scope: !1061, atomGroup: 9, atomRank: 2)
!1150 = !DILocalVariable(name: "s", arg: 1, scope: !1151, file: !8, line: 39, type: !202)
!1151 = distinct !DISubprogram(name: "td_dist2", scope: !8, file: !8, line: 39, type: !1152, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1154, keyInstructions: true)
!1152 = !DISubroutineType(types: !1153)
!1153 = !{!16, !202, !16, !16}
!1154 = !{!1150, !1155, !1156, !1157, !1158, !1159, !1160}
!1155 = !DILocalVariable(name: "x", arg: 2, scope: !1151, file: !8, line: 39, type: !16)
!1156 = !DILocalVariable(name: "z", arg: 3, scope: !1151, file: !8, line: 39, type: !16)
!1157 = !DILocalVariable(name: "dx", scope: !1151, file: !8, line: 40, type: !16)
!1158 = !DILocalVariable(name: "dz", scope: !1151, file: !8, line: 40, type: !16)
!1159 = !DILocalVariable(name: "l", scope: !1151, file: !8, line: 40, type: !16)
!1160 = !DILocalVariable(name: "t", scope: !1151, file: !8, line: 40, type: !16)
!1161 = !DILocation(line: 0, scope: !1151, inlinedAt: !1162)
!1162 = distinct !DILocation(line: 32, column: 7, scope: !1069)
!1163 = !DILocation(line: 40, column: 14, scope: !1151, inlinedAt: !1162)
!1164 = !DILocation(line: 40, column: 16, scope: !1151, inlinedAt: !1162, atomGroup: 1, atomRank: 2)
!1165 = !DILocation(line: 40, column: 29, scope: !1151, inlinedAt: !1162)
!1166 = !DILocation(line: 40, column: 31, scope: !1151, inlinedAt: !1162, atomGroup: 2, atomRank: 2)
!1167 = !DILocation(line: 40, column: 42, scope: !1151, inlinedAt: !1162)
!1168 = !DILocation(line: 40, column: 48, scope: !1151, inlinedAt: !1162)
!1169 = !DILocation(line: 40, column: 45, scope: !1151, inlinedAt: !1162, atomGroup: 3, atomRank: 2)
!1170 = !DILocation(line: 40, column: 55, scope: !1151, inlinedAt: !1162, atomGroup: 5, atomRank: 2)
!1171 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1162, atomGroup: 5, atomRank: 1)
!1172 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !1162)
!1173 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !1162)
!1174 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !1162)
!1175 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !1162)
!1176 = !DILocalVariable(name: "a", arg: 1, scope: !1177, file: !8, line: 36, type: !16)
!1177 = distinct !DISubprogram(name: "td_clamp", scope: !8, file: !8, line: 36, type: !1178, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1180, keyInstructions: true)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{!16, !16, !16, !16}
!1180 = !{!1176, !1181, !1182}
!1181 = !DILocalVariable(name: "l", arg: 2, scope: !1177, file: !8, line: 36, type: !16)
!1182 = !DILocalVariable(name: "h", arg: 3, scope: !1177, file: !8, line: 36, type: !16)
!1183 = !DILocation(line: 0, scope: !1177, inlinedAt: !1184)
!1184 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !1162)
!1185 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !1184, atomGroup: 2, atomRank: 2)
!1186 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !1184, atomGroup: 2, atomRank: 1)
!1187 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1162)
!1188 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1162, atomGroup: 4, atomRank: 2)
!1189 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !1162)
!1190 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !1162)
!1191 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !1162, atomGroup: 6, atomRank: 2)
!1192 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !1162)
!1193 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !1162)
!1194 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !1162, atomGroup: 7, atomRank: 2)
!1195 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !1162)
!1196 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !1162)
!1197 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !1162, atomGroup: 9, atomRank: 2)
!1198 = !DILocation(line: 32, column: 32, scope: !1069)
!1199 = !DILocation(line: 32, column: 33, scope: !1069)
!1200 = !DILocation(line: 32, column: 38, scope: !1069)
!1201 = !DILocation(line: 32, column: 28, scope: !1069, atomGroup: 10, atomRank: 2)
!1202 = !DILocation(line: 32, column: 52, scope: !1069, atomGroup: 10, atomRank: 1)
!1203 = !DILocation(line: 32, column: 86, scope: !1069)
!1204 = !DILocation(line: 32, column: 82, scope: !1069)
!1205 = !DILocation(line: 32, column: 91, scope: !1069)
!1206 = !DILocation(line: 32, column: 74, scope: !1069, atomGroup: 12, atomRank: 2)
!1207 = !DILocation(line: 32, column: 68, scope: !1069, atomGroup: 12, atomRank: 1)
!1208 = !DILocation(line: 0, scope: !1068)
!1209 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1210)
!1210 = distinct !DILocation(line: 33, column: 15, scope: !1068)
!1211 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1210, atomGroup: 1, atomRank: 3)
!1212 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1210, atomGroup: 2, atomRank: 1)
!1213 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !1210, atomGroup: 3, atomRank: 2)
!1214 = !DILocation(line: 0, scope: !440, inlinedAt: !1210)
!1215 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !1210)
!1216 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !1210)
!1217 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !1210, atomGroup: 4, atomRank: 3)
!1218 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !1210, atomGroup: 6, atomRank: 1)
!1219 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !1210)
!1220 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !1210)
!1221 = !DILocation(line: 33, column: 37, scope: !1072)
!1222 = !DILocation(line: 33, column: 47, scope: !1072)
!1223 = !DILocation(line: 33, column: 43, scope: !1072, atomGroup: 14, atomRank: 2)
!1224 = !DILocation(line: 33, column: 53, scope: !1072, atomGroup: 14, atomRank: 1)
!1225 = !DILocation(line: 33, column: 58, scope: !1072)
!1226 = !DILocation(line: 33, column: 63, scope: !1072, atomGroup: 15, atomRank: 2)
!1227 = !DILocation(line: 33, column: 53, scope: !1072, atomGroup: 15, atomRank: 1)
!1228 = !DILocation(line: 33, column: 67, scope: !1071)
!1229 = !DILocation(line: 33, column: 80, scope: !1071, atomGroup: 16, atomRank: 1)
!1230 = distinct !DIAssignID()
!1231 = !DILocation(line: 33, column: 123, scope: !1071)
!1232 = !DILocation(line: 33, column: 131, scope: !1071)
!1233 = !DILocation(line: 33, column: 136, scope: !1071)
!1234 = !DILocation(line: 33, column: 128, scope: !1071)
!1235 = !DILocation(line: 0, scope: !215, inlinedAt: !1236)
!1236 = distinct !DILocation(line: 33, column: 109, scope: !1071)
!1237 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !1236, atomGroup: 2, atomRank: 2)
!1238 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !1236, atomGroup: 2, atomRank: 1)
!1239 = !DILocation(line: 33, column: 94, scope: !1071)
!1240 = !DILocation(line: 33, column: 89, scope: !1071)
!1241 = !DILocation(line: 33, column: 103, scope: !1071)
!1242 = !DILocation(line: 33, column: 108, scope: !1071, atomGroup: 17, atomRank: 1)
!1243 = !DILocation(line: 33, column: 166, scope: !1071)
!1244 = !DILocation(line: 33, column: 171, scope: !1071)
!1245 = !DILocation(line: 33, column: 171, scope: !1071, atomGroup: 18, atomRank: 2)
!1246 = !DILocation(line: 33, column: 171, scope: !1071, atomGroup: 18, atomRank: 1)
!1247 = !DILocation(line: 33, column: 179, scope: !1071)
!1248 = !DILocation(line: 33, column: 185, scope: !1071)
!1249 = !DILocation(line: 33, column: 185, scope: !1071, atomGroup: 19, atomRank: 2)
!1250 = !DILocation(line: 33, column: 185, scope: !1071, atomGroup: 19, atomRank: 1)
!1251 = distinct !DIAssignID()
!1252 = !DILocation(line: 33, column: 191, scope: !1253)
!1253 = distinct !DILexicalBlock(scope: !1071, file: !59, line: 33, column: 191)
!1254 = !DILocation(line: 33, column: 191, scope: !1253, atomGroup: 20, atomRank: 2)
!1255 = !DILocation(line: 33, column: 191, scope: !1253, atomGroup: 20, atomRank: 1)
!1256 = !DILocation(line: 33, column: 230, scope: !1072)
!1257 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !1258, atomGroup: 1341, atomRank: 1)
!1258 = distinct !DILocation(line: 33, column: 231, scope: !1068)
!1259 = !DILocation(line: 33, column: 246, scope: !1260, atomGroup: 1342, atomRank: 1)
!1260 = distinct !DILexicalBlock(scope: !1068, file: !59, line: 33, column: 246)
!1261 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !1258, atomGroup: 1338, atomRank: 1)
!1262 = !DILocation(line: 33, column: 246, scope: !1260, atomGroup: 1339, atomRank: 1)
!1263 = !DILocation(line: 33, column: 218, scope: !1264, atomGroup: 21, atomRank: 1)
!1264 = distinct !DILexicalBlock(scope: !1253, file: !59, line: 33, column: 215)
!1265 = distinct !DIAssignID()
!1266 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !1258, atomGroup: 1, atomRank: 1)
!1267 = !DILocation(line: 0, scope: !671, inlinedAt: !1268)
!1268 = distinct !DILocation(line: 33, column: 250, scope: !1260)
!1269 = !DILocation(line: 12, column: 53, scope: !671, inlinedAt: !1268, atomGroup: 1, atomRank: 2)
!1270 = !DILocation(line: 12, column: 75, scope: !671, inlinedAt: !1268)
!1271 = !DILocation(line: 12, column: 106, scope: !671, inlinedAt: !1268)
!1272 = !DILocation(line: 33, column: 250, scope: !1260)
!1273 = !DILocation(line: 31, column: 22, scope: !1062, atomGroup: 25, atomRank: 2)
!1274 = !DILocation(line: 31, column: 3, scope: !1063, atomGroup: 7, atomRank: 1)
!1275 = distinct !{!1275, !1276, !1277}
!1276 = !DILocation(line: 31, column: 3, scope: !1063)
!1277 = !DILocation(line: 35, column: 3, scope: !1063)
!1278 = !DILocation(line: 36, column: 11, scope: !1064, atomGroup: 27, atomRank: 2)
!1279 = !DILocation(line: 0, scope: !1064)
!1280 = !DILocation(line: 36, column: 31, scope: !1281, atomGroup: 28, atomRank: 2)
!1281 = distinct !DILexicalBlock(scope: !1064, file: !59, line: 36, column: 28)
!1282 = !DILocation(line: 36, column: 31, scope: !1281, atomGroup: 28, atomRank: 1)
!1283 = !DILocation(line: 36, column: 42, scope: !1281, atomGroup: 29, atomRank: 2)
!1284 = !DILocation(line: 36, column: 35, scope: !1281, atomGroup: 29, atomRank: 1)
!1285 = !DILocation(line: 39, column: 14, scope: !1075)
!1286 = !DILocation(line: 39, column: 19, scope: !1075)
!1287 = !DILocation(line: 39, column: 16, scope: !1075, atomGroup: 31, atomRank: 2)
!1288 = !DILocation(line: 0, scope: !1075)
!1289 = !DILocation(line: 39, column: 27, scope: !1075)
!1290 = !DILocation(line: 39, column: 32, scope: !1075)
!1291 = !DILocation(line: 39, column: 29, scope: !1075, atomGroup: 32, atomRank: 2)
!1292 = !DILocation(line: 39, column: 47, scope: !1075)
!1293 = !DILocation(line: 39, column: 53, scope: !1075)
!1294 = !DILocation(line: 39, column: 50, scope: !1075)
!1295 = !DILocation(line: 39, column: 39, scope: !1075, atomGroup: 33, atomRank: 2)
!1296 = !DILocation(line: 40, column: 3, scope: !1087, atomGroup: 1347, atomRank: 1)
!1297 = !DILocation(line: 40, column: 31, scope: !1085)
!1298 = !DILocation(line: 40, column: 39, scope: !1085, atomGroup: 42, atomRank: 2)
!1299 = !DILocation(line: 0, scope: !1085)
!1300 = !DILocation(line: 40, column: 63, scope: !1085)
!1301 = !DILocation(line: 40, column: 60, scope: !1085, atomGroup: 43, atomRank: 2)
!1302 = !DILocation(line: 40, column: 75, scope: !1085)
!1303 = !DILocation(line: 40, column: 72, scope: !1085, atomGroup: 44, atomRank: 2)
!1304 = !DILocation(line: 41, column: 16, scope: !1093)
!1305 = !DILocation(line: 41, column: 13, scope: !1093, atomGroup: 1344, atomRank: 1)
!1306 = !DILocation(line: 41, column: 4, scope: !1094, atomGroup: 1345, atomRank: 1)
!1307 = !DILocation(line: 41, column: 43, scope: !1092, atomGroup: 49, atomRank: 2)
!1308 = !DILocation(line: 0, scope: !1092)
!1309 = !DILocation(line: 41, column: 58, scope: !1310)
!1310 = distinct !DILexicalBlock(scope: !1092, file: !59, line: 41, column: 49)
!1311 = !DILocation(line: 41, column: 60, scope: !1310)
!1312 = !DILocation(line: 41, column: 49, scope: !1310)
!1313 = !DILocation(line: 41, column: 66, scope: !1310, atomGroup: 50, atomRank: 2)
!1314 = !DILocation(line: 41, column: 70, scope: !1310, atomGroup: 50, atomRank: 1)
!1315 = !DILocation(line: 0, scope: !1151, inlinedAt: !1316)
!1316 = distinct !DILocation(line: 41, column: 72, scope: !1310)
!1317 = !DILocation(line: 40, column: 14, scope: !1151, inlinedAt: !1316)
!1318 = !DILocation(line: 40, column: 20, scope: !1151, inlinedAt: !1316)
!1319 = !DILocation(line: 40, column: 16, scope: !1151, inlinedAt: !1316, atomGroup: 1, atomRank: 2)
!1320 = !DILocation(line: 40, column: 29, scope: !1151, inlinedAt: !1316)
!1321 = !DILocation(line: 40, column: 35, scope: !1151, inlinedAt: !1316)
!1322 = !DILocation(line: 40, column: 31, scope: !1151, inlinedAt: !1316, atomGroup: 2, atomRank: 2)
!1323 = !DILocation(line: 40, column: 42, scope: !1151, inlinedAt: !1316)
!1324 = !DILocation(line: 40, column: 48, scope: !1151, inlinedAt: !1316)
!1325 = !DILocation(line: 40, column: 45, scope: !1151, inlinedAt: !1316, atomGroup: 3, atomRank: 2)
!1326 = !DILocation(line: 40, column: 55, scope: !1151, inlinedAt: !1316, atomGroup: 5, atomRank: 2)
!1327 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1316, atomGroup: 5, atomRank: 1)
!1328 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !1316)
!1329 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !1316)
!1330 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !1316)
!1331 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !1316)
!1332 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !1316)
!1333 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !1316)
!1334 = !DILocation(line: 0, scope: !1177, inlinedAt: !1335)
!1335 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !1316)
!1336 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !1335, atomGroup: 2, atomRank: 2)
!1337 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !1335, atomGroup: 2, atomRank: 1)
!1338 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1316)
!1339 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1316, atomGroup: 4, atomRank: 2)
!1340 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !1316)
!1341 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !1316)
!1342 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !1316, atomGroup: 6, atomRank: 2)
!1343 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !1316)
!1344 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !1316)
!1345 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !1316, atomGroup: 7, atomRank: 2)
!1346 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !1316)
!1347 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !1316)
!1348 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !1316, atomGroup: 9, atomRank: 2)
!1349 = !DILocation(line: 41, column: 92, scope: !1310)
!1350 = !DILocation(line: 41, column: 93, scope: !1310)
!1351 = !DILocation(line: 41, column: 97, scope: !1310)
!1352 = !DILocation(line: 41, column: 100, scope: !1310)
!1353 = !DILocation(line: 41, column: 87, scope: !1310, atomGroup: 51, atomRank: 2)
!1354 = !DILocation(line: 41, column: 70, scope: !1310, atomGroup: 51, atomRank: 1)
!1355 = !DILocation(line: 41, column: 23, scope: !1093, atomGroup: 54, atomRank: 2)
!1356 = !DILocation(line: 41, column: 13, scope: !1093, atomGroup: 47, atomRank: 1)
!1357 = !DILocation(line: 41, column: 4, scope: !1094, atomGroup: 48, atomRank: 1)
!1358 = distinct !{!1358, !1359, !1360}
!1359 = !DILocation(line: 41, column: 4, scope: !1094)
!1360 = !DILocation(line: 41, column: 129, scope: !1094)
!1361 = !DILocation(line: 42, column: 17, scope: !1362, atomGroup: 57, atomRank: 2)
!1362 = distinct !DILexicalBlock(scope: !1363, file: !59, line: 42, column: 16)
!1363 = distinct !DILexicalBlock(scope: !1364, file: !59, line: 42, column: 12)
!1364 = distinct !DILexicalBlock(scope: !1085, file: !59, line: 42, column: 7)
!1365 = !DILocation(line: 42, column: 16, scope: !1362, atomGroup: 57, atomRank: 1)
!1366 = !DILocation(line: 42, column: 32, scope: !1363, atomGroup: 59, atomRank: 2)
!1367 = !DILocation(line: 42, column: 41, scope: !1368, atomGroup: 60, atomRank: 2)
!1368 = distinct !DILexicalBlock(scope: !1363, file: !59, line: 42, column: 38)
!1369 = !DILocation(line: 42, column: 41, scope: !1368, atomGroup: 60, atomRank: 1)
!1370 = !DILocation(line: 42, column: 71, scope: !1371)
!1371 = distinct !DILexicalBlock(scope: !1368, file: !59, line: 42, column: 47)
!1372 = !DILocation(line: 42, scope: !1364, atomGroup: 59, atomRank: 1)
!1373 = !DILocation(line: 39, column: 64, scope: !1075, atomGroup: 34, atomRank: 1)
!1374 = !DILocation(line: 40, column: 19, scope: !1086, atomGroup: 65, atomRank: 2)
!1375 = !DILocation(line: 40, column: 12, scope: !1086, atomGroup: 40, atomRank: 1)
!1376 = !DILocation(line: 40, column: 3, scope: !1087, atomGroup: 41, atomRank: 1)
!1377 = distinct !{!1377, !1378, !1379}
!1378 = !DILocation(line: 40, column: 3, scope: !1087)
!1379 = !DILocation(line: 43, column: 3, scope: !1087)
!1380 = !DILocation(line: 45, column: 8, scope: !1381, atomGroup: 67, atomRank: 2)
!1381 = distinct !DILexicalBlock(scope: !1075, file: !59, line: 45, column: 6)
!1382 = !DILocation(line: 45, column: 8, scope: !1381, atomGroup: 67, atomRank: 1)
!1383 = !DILocation(line: 45, column: 21, scope: !1384, atomGroup: 69, atomRank: 2)
!1384 = distinct !DILexicalBlock(scope: !1075, file: !59, line: 45, column: 19)
!1385 = !DILocation(line: 45, column: 21, scope: !1384, atomGroup: 69, atomRank: 1)
!1386 = !DILocation(line: 45, column: 36, scope: !1387, atomGroup: 71, atomRank: 2)
!1387 = distinct !DILexicalBlock(scope: !1075, file: !59, line: 45, column: 34)
!1388 = !DILocation(line: 45, column: 40, scope: !1387, atomGroup: 71, atomRank: 1)
!1389 = !DILocation(line: 45, column: 45, scope: !1387)
!1390 = !DILocation(line: 45, column: 42, scope: !1387)
!1391 = !DILocation(line: 45, column: 49, scope: !1387)
!1392 = !DILocation(line: 45, column: 53, scope: !1387)
!1393 = !DILocation(line: 45, column: 67, scope: !1387, atomGroup: 72, atomRank: 2)
!1394 = !DILocation(line: 45, column: 40, scope: !1387, atomGroup: 72, atomRank: 1)
!1395 = !DILocation(line: 46, column: 11, scope: !1075)
!1396 = !DILocation(line: 46, column: 20, scope: !1075, atomGroup: 74, atomRank: 2)
!1397 = !DILocation(line: 46, column: 37, scope: !1075)
!1398 = !DILocation(line: 46, column: 46, scope: !1075, atomGroup: 75, atomRank: 2)
!1399 = !DILocation(line: 46, column: 73, scope: !1075)
!1400 = !DILocation(line: 46, column: 70, scope: !1075, atomGroup: 76, atomRank: 2)
!1401 = !DILocation(line: 46, column: 65, scope: !1075, atomGroup: 76, atomRank: 1)
!1402 = distinct !DIAssignID()
!1403 = !DILocation(line: 46, column: 88, scope: !1075)
!1404 = !DILocation(line: 46, column: 85, scope: !1075, atomGroup: 77, atomRank: 2)
!1405 = !DILocation(line: 46, column: 80, scope: !1075, atomGroup: 77, atomRank: 1)
!1406 = distinct !DIAssignID()
!1407 = !DILocation(line: 46, column: 99, scope: !1075)
!1408 = !DILocation(line: 46, column: 95, scope: !1075, atomGroup: 78, atomRank: 2)
!1409 = !DILocation(line: 46, column: 95, scope: !1075, atomGroup: 78, atomRank: 1)
!1410 = distinct !DIAssignID()
!1411 = !DILocation(line: 46, column: 110, scope: !1075)
!1412 = !DILocation(line: 46, column: 106, scope: !1075, atomGroup: 79, atomRank: 2)
!1413 = !DILocation(line: 46, column: 106, scope: !1075, atomGroup: 79, atomRank: 1)
!1414 = distinct !DIAssignID()
!1415 = !DILocation(line: 46, column: 121, scope: !1075)
!1416 = !DILocation(line: 46, column: 123, scope: !1075)
!1417 = !DILocation(line: 46, column: 126, scope: !1075)
!1418 = !DILocation(line: 46, column: 131, scope: !1075)
!1419 = !DILocation(line: 46, column: 133, scope: !1075)
!1420 = !DILocation(line: 46, column: 136, scope: !1075)
!1421 = !DILocation(line: 46, column: 128, scope: !1075)
!1422 = !DILocation(line: 46, column: 117, scope: !1075, atomGroup: 80, atomRank: 2)
!1423 = !DILocation(line: 46, column: 117, scope: !1075, atomGroup: 80, atomRank: 1)
!1424 = distinct !DIAssignID()
!1425 = !DILocation(line: 48, column: 9, scope: !1054, atomGroup: 81, atomRank: 2)
!1426 = !DILocation(line: 48, column: 2, scope: !1054, atomGroup: 81, atomRank: 1)
!1427 = !DILocation(line: 49, column: 1, scope: !1054)
!1428 = !DILocation(line: 49, column: 1, scope: !1054, atomGroup: 82, atomRank: 1)
!1429 = !DILocation(line: 0, scope: !1151)
!1430 = !DILocation(line: 40, column: 14, scope: !1151)
!1431 = !DILocation(line: 40, column: 20, scope: !1151)
!1432 = !DILocation(line: 40, column: 16, scope: !1151, atomGroup: 1, atomRank: 2)
!1433 = !DILocation(line: 40, column: 29, scope: !1151)
!1434 = !DILocation(line: 40, column: 35, scope: !1151)
!1435 = !DILocation(line: 40, column: 31, scope: !1151, atomGroup: 2, atomRank: 2)
!1436 = !DILocation(line: 40, column: 42, scope: !1151)
!1437 = !DILocation(line: 40, column: 48, scope: !1151)
!1438 = !DILocation(line: 40, column: 45, scope: !1151, atomGroup: 3, atomRank: 2)
!1439 = !DILocation(line: 40, column: 55, scope: !1151, atomGroup: 5, atomRank: 2)
!1440 = !DILocation(line: 40, column: 54, scope: !1151, atomGroup: 5, atomRank: 1)
!1441 = !DILocation(line: 40, column: 82, scope: !1151)
!1442 = !DILocation(line: 40, column: 89, scope: !1151)
!1443 = !DILocation(line: 40, column: 95, scope: !1151)
!1444 = !DILocation(line: 40, column: 102, scope: !1151)
!1445 = !DILocation(line: 40, column: 92, scope: !1151)
!1446 = !DILocation(line: 40, column: 106, scope: !1151)
!1447 = !DILocation(line: 0, scope: !1177, inlinedAt: !1448)
!1448 = distinct !DILocation(line: 40, column: 70, scope: !1151)
!1449 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !1448, atomGroup: 2, atomRank: 2)
!1450 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !1448, atomGroup: 2, atomRank: 1)
!1451 = !DILocation(line: 40, column: 54, scope: !1151)
!1452 = !DILocation(line: 40, column: 54, scope: !1151, atomGroup: 4, atomRank: 2)
!1453 = !DILocation(line: 41, column: 12, scope: !1151)
!1454 = !DILocation(line: 41, column: 10, scope: !1151)
!1455 = !DILocation(line: 41, column: 3, scope: !1151, atomGroup: 6, atomRank: 2)
!1456 = !DILocation(line: 41, column: 26, scope: !1151)
!1457 = !DILocation(line: 41, column: 24, scope: !1151)
!1458 = !DILocation(line: 41, column: 17, scope: !1151, atomGroup: 7, atomRank: 2)
!1459 = !DILocation(line: 41, column: 38, scope: !1151)
!1460 = !DILocation(line: 41, column: 42, scope: !1151)
!1461 = !DILocation(line: 41, column: 40, scope: !1151, atomGroup: 9, atomRank: 2)
!1462 = !DILocation(line: 41, column: 30, scope: !1151, atomGroup: 9, atomRank: 1)
!1463 = distinct !DISubprogram(name: "TQ_Fit", scope: !1464, file: !1464, line: 7, type: !1465, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1467, keyInstructions: true)
!1464 = !DIFile(filename: "port/include/mod_terrain_charge.h", directory: "/src")
!1465 = !DISubroutineType(types: !1466)
!1466 = !{!5, !25, !6}
!1467 = !{!1468, !1469, !1470, !1471, !1472, !1473, !1477}
!1468 = !DILocalVariable(name: "t", arg: 1, scope: !1463, file: !1464, line: 7, type: !25)
!1469 = !DILocalVariable(name: "e", arg: 2, scope: !1463, file: !1464, line: 7, type: !6)
!1470 = !DILocalVariable(name: "i", scope: !1463, file: !1464, line: 7, type: !5)
!1471 = !DILocalVariable(name: "room", scope: !1463, file: !1464, line: 7, type: !16)
!1472 = !DILocalVariable(name: "original", scope: !1463, file: !1464, line: 7, type: !16)
!1473 = !DILocalVariable(name: "s", scope: !1474, file: !1464, line: 8, type: !202)
!1474 = distinct !DILexicalBlock(scope: !1475, file: !1464, line: 8, column: 25)
!1475 = distinct !DILexicalBlock(scope: !1476, file: !1464, line: 8, column: 2)
!1476 = distinct !DILexicalBlock(scope: !1463, file: !1464, line: 8, column: 2)
!1477 = !DILocalVariable(name: "d", scope: !1474, file: !1464, line: 8, type: !16)
!1478 = !DILocation(line: 0, scope: !1463)
!1479 = !DILocation(line: 7, column: 66, scope: !1463)
!1480 = !DILocation(line: 7, column: 66, scope: !1463, atomGroup: 1, atomRank: 2)
!1481 = !DILocation(line: 8, column: 15, scope: !1475)
!1482 = !DILocation(line: 8, column: 11, scope: !1475, atomGroup: 1335, atomRank: 1)
!1483 = !DILocation(line: 8, column: 2, scope: !1476, atomGroup: 1336, atomRank: 1)
!1484 = !DILocation(line: 8, column: 49, scope: !1474, atomGroup: 6, atomRank: 2)
!1485 = !DILocation(line: 0, scope: !1474)
!1486 = !DILocation(line: 8, column: 72, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1474, file: !1464, line: 8, column: 63)
!1488 = !DILocation(line: 8, column: 78, scope: !1487)
!1489 = !DILocation(line: 8, column: 74, scope: !1487)
!1490 = !DILocation(line: 8, column: 63, scope: !1487)
!1491 = !DILocation(line: 8, column: 81, scope: !1487, atomGroup: 7, atomRank: 2)
!1492 = !DILocation(line: 8, column: 81, scope: !1487, atomGroup: 7, atomRank: 1)
!1493 = !DILocation(line: 8, column: 118, scope: !1474)
!1494 = !DILocation(line: 8, column: 124, scope: !1474)
!1495 = !DILocation(line: 0, scope: !1151, inlinedAt: !1496)
!1496 = distinct !DILocation(line: 8, column: 104, scope: !1474)
!1497 = !DILocation(line: 40, column: 14, scope: !1151, inlinedAt: !1496)
!1498 = !DILocation(line: 40, column: 20, scope: !1151, inlinedAt: !1496)
!1499 = !DILocation(line: 40, column: 16, scope: !1151, inlinedAt: !1496, atomGroup: 1, atomRank: 2)
!1500 = !DILocation(line: 40, column: 29, scope: !1151, inlinedAt: !1496)
!1501 = !DILocation(line: 40, column: 35, scope: !1151, inlinedAt: !1496)
!1502 = !DILocation(line: 40, column: 31, scope: !1151, inlinedAt: !1496, atomGroup: 2, atomRank: 2)
!1503 = !DILocation(line: 40, column: 42, scope: !1151, inlinedAt: !1496)
!1504 = !DILocation(line: 40, column: 48, scope: !1151, inlinedAt: !1496)
!1505 = !DILocation(line: 40, column: 45, scope: !1151, inlinedAt: !1496, atomGroup: 3, atomRank: 2)
!1506 = !DILocation(line: 40, column: 55, scope: !1151, inlinedAt: !1496, atomGroup: 5, atomRank: 2)
!1507 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1496, atomGroup: 5, atomRank: 1)
!1508 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !1496)
!1509 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !1496)
!1510 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !1496)
!1511 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !1496)
!1512 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !1496)
!1513 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !1496)
!1514 = !DILocation(line: 0, scope: !1177, inlinedAt: !1515)
!1515 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !1496)
!1516 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !1515, atomGroup: 2, atomRank: 2)
!1517 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !1515, atomGroup: 2, atomRank: 1)
!1518 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1496)
!1519 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1496, atomGroup: 4, atomRank: 2)
!1520 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !1496)
!1521 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !1496)
!1522 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !1496, atomGroup: 6, atomRank: 2)
!1523 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !1496)
!1524 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !1496)
!1525 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !1496, atomGroup: 7, atomRank: 2)
!1526 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !1496)
!1527 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !1496)
!1528 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !1496, atomGroup: 9, atomRank: 2)
!1529 = !DILocation(line: 8, column: 98, scope: !1474)
!1530 = !DILocation(line: 8, column: 132, scope: !1474)
!1531 = !DILocation(line: 8, column: 128, scope: !1474, atomGroup: 9, atomRank: 2)
!1532 = !DILocation(line: 8, column: 138, scope: !1533, atomGroup: 10, atomRank: 2)
!1533 = distinct !DILexicalBlock(scope: !1474, file: !1464, line: 8, column: 137)
!1534 = !DILocation(line: 8, column: 138, scope: !1533, atomGroup: 10, atomRank: 1)
!1535 = !DILocation(line: 8, column: 155, scope: !1536)
!1536 = distinct !DILexicalBlock(scope: !1474, file: !1464, line: 8, column: 154)
!1537 = !DILocation(line: 8, column: 157, scope: !1536, atomGroup: 12, atomRank: 2)
!1538 = !DILocation(line: 8, column: 157, scope: !1536, atomGroup: 12, atomRank: 1)
!1539 = !DILocation(line: 8, column: 172, scope: !1475)
!1540 = !DILocation(line: 8, column: 22, scope: !1475, atomGroup: 14, atomRank: 2)
!1541 = !DILocation(line: 8, column: 11, scope: !1475, atomGroup: 4, atomRank: 1)
!1542 = !DILocation(line: 8, column: 2, scope: !1476, atomGroup: 5, atomRank: 1)
!1543 = distinct !{!1543, !1544, !1545}
!1544 = !DILocation(line: 8, column: 2, scope: !1476)
!1545 = !DILocation(line: 8, column: 172, scope: !1476)
!1546 = !DILocation(line: 7, column: 58, scope: !1463, atomGroup: 1, atomRank: 1)
!1547 = !DILocation(line: 9, column: 9, scope: !1548, atomGroup: 16, atomRank: 2)
!1548 = distinct !DILexicalBlock(scope: !1463, file: !1464, line: 9, column: 5)
!1549 = !DILocation(line: 9, column: 9, scope: !1548, atomGroup: 16, atomRank: 1)
!1550 = !DILocation(line: 9, column: 25, scope: !1463, atomGroup: 18, atomRank: 1)
!1551 = !DILocation(line: 9, column: 45, scope: !1463)
!1552 = !DILocation(line: 9, column: 34, scope: !1463)
!1553 = !DILocation(line: 9, column: 39, scope: !1463)
!1554 = !DILocation(line: 9, column: 39, scope: !1463, atomGroup: 19, atomRank: 2)
!1555 = !DILocation(line: 9, column: 39, scope: !1463, atomGroup: 19, atomRank: 1)
!1556 = !DILocation(line: 9, column: 55, scope: !1463, atomGroup: 20, atomRank: 1)
!1557 = !DILocation(line: 10, column: 1, scope: !1463, atomGroup: 21, atomRank: 1)
!1558 = !DISubprogram(name: "sqrtf", scope: !1559, file: !1559, line: 891, type: !1560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1559 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!1560 = !DISubroutineType(types: !1561)
!1561 = !{!16, !16}
!1562 = !DISubprogram(name: "fabsf", scope: !1559, file: !1559, line: 192, type: !1560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1563 = distinct !DISubprogram(name: "Port_TerrainCharge", scope: !59, file: !59, line: 52, type: !1564, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1566, keyInstructions: true)
!1564 = !DISubroutineType(types: !1565)
!1565 = !{!5, !137, !5}
!1566 = !{!1567, !1568, !1569, !1570, !1571, !1572, !1573, !1574, !1575, !1576, !1577, !1582, !1585, !1586}
!1567 = !DILocalVariable(name: "event", arg: 1, scope: !1563, file: !59, line: 52, type: !137)
!1568 = !DILocalVariable(name: "step", arg: 2, scope: !1563, file: !59, line: 52, type: !5)
!1569 = !DILocalVariable(name: "e", scope: !1563, file: !59, line: 53, type: !7)
!1570 = !DILocalVariable(name: "next", scope: !1563, file: !59, line: 53, type: !27)
!1571 = !DILocalVariable(name: "without", scope: !1563, file: !59, line: 53, type: !27)
!1572 = !DILocalVariable(name: "ret", scope: !1563, file: !59, line: 53, type: !5)
!1573 = !DILocalVariable(name: "slot", scope: !1563, file: !59, line: 53, type: !5)
!1574 = !DILocalVariable(name: "owner", scope: !1563, file: !59, line: 53, type: !5)
!1575 = !DILocalVariable(name: "i", scope: !1563, file: !59, line: 53, type: !5)
!1576 = !DILocalVariable(name: "scale", scope: !1563, file: !59, line: 53, type: !16)
!1577 = !DILocalVariable(name: "old", scope: !1578, file: !59, line: 62, type: !36)
!1578 = distinct !DILexicalBlock(scope: !1579, file: !59, line: 62, column: 14)
!1579 = distinct !DILexicalBlock(scope: !1580, file: !59, line: 62, column: 6)
!1580 = distinct !DILexicalBlock(scope: !1581, file: !59, line: 61, column: 28)
!1581 = distinct !DILexicalBlock(scope: !1563, file: !59, line: 61, column: 5)
!1582 = !DILocalVariable(name: "in", scope: !1583, file: !59, line: 66, type: !150)
!1583 = distinct !DILexicalBlock(scope: !1584, file: !59, line: 63, column: 29)
!1584 = distinct !DILexicalBlock(scope: !1580, file: !59, line: 63, column: 6)
!1585 = !DILocalVariable(name: "walls", scope: !1583, file: !59, line: 66, type: !66)
!1586 = !DILocalVariable(name: "t0", scope: !1583, file: !59, line: 66, type: !84)
!1587 = distinct !DIAssignID()
!1588 = !DILocation(line: 0, scope: !1563)
!1589 = distinct !DIAssignID()
!1590 = distinct !DIAssignID()
!1591 = distinct !DIAssignID()
!1592 = !DILocation(line: 0, scope: !1583)
!1593 = distinct !DIAssignID()
!1594 = !DILocation(line: 53, column: 2, scope: !1563)
!1595 = !DILocation(line: 53, column: 12, scope: !1563, atomGroup: 1, atomRank: 1)
!1596 = distinct !DIAssignID()
!1597 = !DILocation(line: 53, column: 29, scope: !1563)
!1598 = !DILocation(line: 53, column: 73, scope: !1563)
!1599 = !DILocation(line: 53, column: 73, scope: !1563, atomGroup: 3, atomRank: 2)
!1600 = !DILocation(line: 54, column: 12, scope: !1601, atomGroup: 4, atomRank: 1)
!1601 = distinct !DILexicalBlock(scope: !1563, file: !59, line: 54, column: 5)
!1602 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1603)
!1603 = distinct !DILocation(line: 55, column: 2, scope: !1563)
!1604 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1603, atomGroup: 1, atomRank: 3)
!1605 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !1603, atomGroup: 2, atomRank: 1)
!1606 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !1603, atomGroup: 3, atomRank: 2)
!1607 = !DILocation(line: 0, scope: !440, inlinedAt: !1603)
!1608 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !1603)
!1609 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !1603)
!1610 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !1603, atomGroup: 4, atomRank: 3)
!1611 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !1603, atomGroup: 6, atomRank: 1)
!1612 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !1603)
!1613 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !1603)
!1614 = !DILocation(line: 55, column: 17, scope: !1563, atomGroup: 9, atomRank: 1)
!1615 = distinct !DIAssignID()
!1616 = !DILocation(line: 55, column: 31, scope: !1563)
!1617 = !DILocation(line: 56, column: 16, scope: !1618)
!1618 = distinct !DILexicalBlock(scope: !1563, file: !59, line: 56, column: 5)
!1619 = !DILocation(line: 56, column: 9, scope: !1618, atomGroup: 11, atomRank: 2)
!1620 = !DILocation(line: 56, column: 21, scope: !1618, atomGroup: 11, atomRank: 1)
!1621 = !DILocation(line: 55, column: 49, scope: !1563, atomGroup: 10, atomRank: 2)
!1622 = !DILocation(line: 56, column: 45, scope: !1618)
!1623 = !DILocation(line: 56, column: 50, scope: !1618)
!1624 = !DILocation(line: 56, column: 58, scope: !1618)
!1625 = !DILocation(line: 56, column: 63, scope: !1618)
!1626 = !DILocation(line: 0, scope: !1151, inlinedAt: !1627)
!1627 = distinct !DILocation(line: 56, column: 31, scope: !1618)
!1628 = !DILocation(line: 40, column: 14, scope: !1151, inlinedAt: !1627)
!1629 = !DILocation(line: 40, column: 20, scope: !1151, inlinedAt: !1627)
!1630 = !DILocation(line: 40, column: 16, scope: !1151, inlinedAt: !1627, atomGroup: 1, atomRank: 2)
!1631 = !DILocation(line: 40, column: 29, scope: !1151, inlinedAt: !1627)
!1632 = !DILocation(line: 40, column: 35, scope: !1151, inlinedAt: !1627)
!1633 = !DILocation(line: 40, column: 31, scope: !1151, inlinedAt: !1627, atomGroup: 2, atomRank: 2)
!1634 = !DILocation(line: 40, column: 42, scope: !1151, inlinedAt: !1627)
!1635 = !DILocation(line: 40, column: 48, scope: !1151, inlinedAt: !1627)
!1636 = !DILocation(line: 40, column: 45, scope: !1151, inlinedAt: !1627, atomGroup: 3, atomRank: 2)
!1637 = !DILocation(line: 40, column: 55, scope: !1151, inlinedAt: !1627, atomGroup: 5, atomRank: 2)
!1638 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1627, atomGroup: 5, atomRank: 1)
!1639 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !1627)
!1640 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !1627)
!1641 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !1627)
!1642 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !1627)
!1643 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !1627)
!1644 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !1627)
!1645 = !DILocation(line: 0, scope: !1177, inlinedAt: !1646)
!1646 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !1627)
!1647 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !1646, atomGroup: 2, atomRank: 2)
!1648 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !1646, atomGroup: 2, atomRank: 1)
!1649 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1627)
!1650 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !1627, atomGroup: 4, atomRank: 2)
!1651 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !1627)
!1652 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !1627)
!1653 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !1627, atomGroup: 6, atomRank: 2)
!1654 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !1627)
!1655 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !1627)
!1656 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !1627, atomGroup: 7, atomRank: 2)
!1657 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !1627)
!1658 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !1627)
!1659 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !1627, atomGroup: 9, atomRank: 2)
!1660 = !DILocation(line: 56, column: 66, scope: !1618, atomGroup: 13, atomRank: 2)
!1661 = !DILocation(line: 56, column: 29, scope: !1618, atomGroup: 13, atomRank: 1)
!1662 = !DILocation(line: 57, column: 10, scope: !1563, atomGroup: 1350, atomRank: 1)
!1663 = distinct !DIAssignID()
!1664 = !DILocation(line: 58, column: 9, scope: !1665, atomGroup: 1351, atomRank: 1)
!1665 = distinct !DILexicalBlock(scope: !1563, file: !59, line: 58, column: 5)
!1666 = !DILocation(line: 57, column: 10, scope: !1563, atomGroup: 15, atomRank: 1)
!1667 = !DILocation(line: 58, column: 28, scope: !1668, atomGroup: 1355, atomRank: 1)
!1668 = distinct !DILexicalBlock(scope: !1669, file: !59, line: 58, column: 14)
!1669 = distinct !DILexicalBlock(scope: !1670, file: !59, line: 58, column: 14)
!1670 = distinct !DILexicalBlock(scope: !1665, file: !59, line: 58, column: 13)
!1671 = !DILocation(line: 58, column: 14, scope: !1669, atomGroup: 1356, atomRank: 1)
!1672 = !DILocation(line: 58, column: 14, scope: !1669)
!1673 = !DILocation(line: 58, column: 47, scope: !1668)
!1674 = !DILocation(line: 58, column: 64, scope: !1668)
!1675 = !DILocation(line: 58, column: 64, scope: !1668, atomGroup: 1483, atomRank: 1)
!1676 = !DILocation(line: 58, column: 26, scope: !1668)
!1677 = !DILocation(line: 58, column: 64, scope: !1668, atomGroup: 20, atomRank: 1)
!1678 = !DILocation(line: 58, column: 64, scope: !1668, atomGroup: 1486, atomRank: 1)
!1679 = !DILocation(line: 58, column: 28, scope: !1668, atomGroup: 1487, atomRank: 1)
!1680 = !DILocation(line: 58, column: 14, scope: !1669, atomGroup: 1488, atomRank: 1)
!1681 = distinct !{!1681, !1672, !1682}
!1682 = !DILocation(line: 58, column: 81, scope: !1669)
!1683 = !DILocation(line: 58, column: 96, scope: !1670, atomGroup: 23, atomRank: 2)
!1684 = !DILocation(line: 58, column: 96, scope: !1670, atomGroup: 23, atomRank: 1)
!1685 = distinct !DIAssignID()
!1686 = !DILocation(line: 58, column: 99, scope: !1670)
!1687 = !DILocation(line: 59, column: 20, scope: !1563)
!1688 = !DILocation(line: 59, column: 8, scope: !1563)
!1689 = !DILocation(line: 59, column: 23, scope: !1563, atomGroup: 24, atomRank: 2)
!1690 = !DILocation(line: 59, column: 49, scope: !1563)
!1691 = !DILocation(line: 59, column: 84, scope: !1563)
!1692 = !DILocation(line: 59, column: 70, scope: !1563)
!1693 = !DILocation(line: 59, column: 55, scope: !1563, atomGroup: 25, atomRank: 2)
!1694 = !DILocation(line: 60, column: 34, scope: !1563)
!1695 = !DILocation(line: 60, column: 20, scope: !1563)
!1696 = !DILocation(line: 60, column: 4, scope: !1563)
!1697 = !DILocation(line: 60, column: 5, scope: !1563)
!1698 = !DILocation(line: 60, column: 5, scope: !1563, atomGroup: 26, atomRank: 2)
!1699 = !DILocation(line: 60, column: 5, scope: !1563, atomGroup: 26, atomRank: 1)
!1700 = distinct !DIAssignID()
!1701 = !DILocation(line: 60, column: 77, scope: !1563)
!1702 = !DILocation(line: 60, column: 63, scope: !1563)
!1703 = !DILocation(line: 60, column: 43, scope: !1563)
!1704 = !DILocation(line: 60, column: 48, scope: !1563)
!1705 = !DILocation(line: 60, column: 48, scope: !1563, atomGroup: 27, atomRank: 2)
!1706 = !DILocation(line: 60, column: 48, scope: !1563, atomGroup: 27, atomRank: 1)
!1707 = distinct !DIAssignID()
!1708 = !DILocation(line: 61, column: 5, scope: !1581)
!1709 = !DILocation(line: 61, column: 24, scope: !1581, atomGroup: 28, atomRank: 2)
!1710 = !DILocation(line: 61, column: 24, scope: !1581, atomGroup: 28, atomRank: 1)
!1711 = !DILocation(line: 62, column: 10, scope: !1579, atomGroup: 29, atomRank: 1)
!1712 = !DILocation(line: 62, column: 31, scope: !1578)
!1713 = !DILocation(line: 62, column: 26, scope: !1578)
!1714 = !DILocation(line: 62, column: 26, scope: !1578, atomGroup: 30, atomRank: 1)
!1715 = distinct !DIAssignID()
!1716 = !DILocation(line: 0, scope: !1578)
!1717 = distinct !DIAssignID()
!1718 = !DILocation(line: 62, column: 48, scope: !1719)
!1719 = distinct !DILexicalBlock(scope: !1578, file: !59, line: 62, column: 46)
!1720 = !DILocation(line: 62, column: 49, scope: !1719, atomGroup: 31, atomRank: 2)
!1721 = !DILocation(line: 62, column: 49, scope: !1719, atomGroup: 31, atomRank: 1)
!1722 = !DILocation(line: 62, column: 59, scope: !1719, atomGroup: 32, atomRank: 1)
!1723 = distinct !DIAssignID()
!1724 = !DILocation(line: 62, column: 56, scope: !1719)
!1725 = !DILocation(line: 62, column: 71, scope: !1726)
!1726 = distinct !DILexicalBlock(scope: !1578, file: !59, line: 62, column: 69)
!1727 = !DILocation(line: 62, column: 76, scope: !1726, atomGroup: 33, atomRank: 2)
!1728 = !DILocation(line: 62, column: 76, scope: !1726, atomGroup: 33, atomRank: 1)
!1729 = !DILocation(line: 62, column: 94, scope: !1726, atomGroup: 34, atomRank: 1)
!1730 = distinct !DIAssignID()
!1731 = !DILocation(line: 62, column: 87, scope: !1726)
!1732 = !DILocation(line: 63, column: 6, scope: !1584)
!1733 = !DILocation(line: 63, column: 25, scope: !1584, atomGroup: 35, atomRank: 2)
!1734 = !DILocation(line: 63, column: 25, scope: !1584, atomGroup: 35, atomRank: 1)
!1735 = !DILocation(line: 63, column: 25, scope: !1584, atomGroup: 1352, atomRank: 2)
!1736 = !DILocation(line: 63, column: 25, scope: !1584, atomGroup: 1352, atomRank: 1)
!1737 = !DILocation(line: 65, column: 31, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1739, file: !59, line: 65, column: 9)
!1739 = distinct !DILexicalBlock(scope: !1583, file: !59, line: 64, column: 7)
!1740 = !DILocation(line: 65, column: 47, scope: !1738, atomGroup: 40, atomRank: 2)
!1741 = !DILocation(line: 65, column: 47, scope: !1738, atomGroup: 40, atomRank: 1)
!1742 = distinct !DIAssignID()
!1743 = !DILocation(line: 65, column: 26, scope: !1738)
!1744 = !DILocation(line: 0, scope: !1739)
!1745 = !DILocation(line: 66, column: 9, scope: !1583)
!1746 = !DILocation(line: 66, column: 15, scope: !1583)
!1747 = !DILocation(line: 66, column: 15, scope: !1583, atomGroup: 41, atomRank: 2)
!1748 = !DILocation(line: 66, column: 15, scope: !1583, atomGroup: 41, atomRank: 1)
!1749 = distinct !DIAssignID()
!1750 = !DILocation(line: 66, column: 18, scope: !1583)
!1751 = !DILocation(line: 66, column: 26, scope: !1583, atomGroup: 42, atomRank: 1)
!1752 = distinct !DIAssignID()
!1753 = !DILocation(line: 66, column: 33, scope: !1583)
!1754 = !DILocation(line: 66, column: 40, scope: !1583, atomGroup: 43, atomRank: 1)
!1755 = distinct !DIAssignID()
!1756 = !DILocation(line: 66, column: 62, scope: !1583, atomGroup: 44, atomRank: 2)
!1757 = !DILocation(line: 66, column: 84, scope: !1583)
!1758 = !DILocation(line: 67, column: 7, scope: !1759)
!1759 = distinct !DILexicalBlock(scope: !1583, file: !59, line: 67, column: 7)
!1760 = !DILocation(line: 67, column: 7, scope: !1759, atomGroup: 45, atomRank: 2)
!1761 = !DILocation(line: 67, column: 7, scope: !1759, atomGroup: 45, atomRank: 1)
!1762 = !DILocation(line: 0, scope: !474, inlinedAt: !1763)
!1763 = distinct !DILocation(line: 67, column: 35, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1759, file: !59, line: 67, column: 34)
!1765 = !DILocation(line: 17, column: 40, scope: !474, inlinedAt: !1763)
!1766 = !DILocation(line: 17, column: 32, scope: !474, inlinedAt: !1763)
!1767 = !DILocation(line: 17, column: 43, scope: !474, inlinedAt: !1763)
!1768 = !DILocation(line: 67, column: 60, scope: !1764, atomGroup: 46, atomRank: 1)
!1769 = !DILocation(line: 67, column: 75, scope: !1764, atomGroup: 47, atomRank: 1)
!1770 = !DILocation(line: 67, column: 103, scope: !1764, atomGroup: 48, atomRank: 2)
!1771 = !DILocation(line: 67, column: 98, scope: !1764, atomGroup: 48, atomRank: 1)
!1772 = !DILocation(line: 67, column: 112, scope: !1764)
!1773 = !DILocation(line: 0, scope: !474, inlinedAt: !1774)
!1774 = distinct !DILocation(line: 67, column: 118, scope: !1759)
!1775 = !DILocation(line: 17, column: 40, scope: !474, inlinedAt: !1774)
!1776 = !DILocation(line: 17, column: 32, scope: !474, inlinedAt: !1774)
!1777 = !DILocation(line: 17, column: 43, scope: !474, inlinedAt: !1774)
!1778 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !1779, atomGroup: 1353, atomRank: 1)
!1779 = distinct !DILocation(line: 71, column: 2, scope: !1563)
!1780 = !DILocation(line: 71, column: 17, scope: !1781, atomGroup: 1354, atomRank: 1)
!1781 = distinct !DILexicalBlock(scope: !1563, file: !59, line: 71, column: 17)
!1782 = !DILocation(line: 0, scope: !1005, inlinedAt: !1783)
!1783 = distinct !DILocation(line: 68, column: 4, scope: !1583)
!1784 = !DILocation(line: 18, column: 46, scope: !1005, inlinedAt: !1783)
!1785 = !DILocation(line: 18, column: 38, scope: !1005, inlinedAt: !1783)
!1786 = !DILocation(line: 18, column: 51, scope: !1005, inlinedAt: !1783)
!1787 = !DILocation(line: 68, column: 23, scope: !1583)
!1788 = !DILocation(line: 69, column: 3, scope: !1584)
!1789 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !1779, atomGroup: 1, atomRank: 1)
!1790 = !DILocation(line: 71, column: 17, scope: !1781, atomGroup: 50, atomRank: 1)
!1791 = !DILocation(line: 0, scope: !671, inlinedAt: !1792)
!1792 = distinct !DILocation(line: 71, column: 21, scope: !1781)
!1793 = !DILocation(line: 12, column: 53, scope: !671, inlinedAt: !1792, atomGroup: 1, atomRank: 2)
!1794 = !DILocation(line: 12, column: 75, scope: !671, inlinedAt: !1792)
!1795 = !DILocation(line: 12, column: 106, scope: !671, inlinedAt: !1792)
!1796 = !DILocation(line: 71, column: 21, scope: !1781)
!1797 = !DILocation(line: 72, column: 1, scope: !1563)
!1798 = !DILocation(line: 72, column: 1, scope: !1563, atomGroup: 52, atomRank: 1)
!1799 = !DISubprogram(name: "Port_TerrainProfNow", scope: !59, file: !59, line: 11, type: !1800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1800 = !DISubroutineType(types: !1801)
!1801 = !{!84}
!1802 = !DISubprogram(name: "Port_TerrainCollectStatic", scope: !59, file: !59, line: 9, type: !1803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1803 = !DISubroutineType(types: !1804)
!1804 = !{null, !137, !137}
!1805 = distinct !DISubprogram(name: "TW_Build", scope: !67, file: !67, line: 53, type: !1806, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1808, keyInstructions: true)
!1806 = !DISubroutineType(types: !1807)
!1807 = !{!5, !149, !25, !477}
!1808 = !{!1809, !1810, !1811, !1812, !1821, !1822, !1823, !1824, !1825, !1826, !1833, !1834, !1837, !1841, !1842, !1843, !1844, !1845, !1853, !1854, !1855, !1856, !1860, !1864, !1867, !1871, !1872, !1877, !1878, !1879, !1880, !1881, !1882, !1887, !1888, !1889, !1893}
!1809 = !DILocalVariable(name: "i", arg: 1, scope: !1805, file: !67, line: 53, type: !149)
!1810 = !DILocalVariable(name: "t", arg: 2, scope: !1805, file: !67, line: 53, type: !25)
!1811 = !DILocalVariable(name: "out", arg: 3, scope: !1805, file: !67, line: 53, type: !477)
!1812 = !DILocalVariable(name: "e", scope: !1805, file: !67, line: 54, type: !1813)
!1813 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1814, size: 64)
!1814 = !DIDerivedType(tag: DW_TAG_typedef, name: "TwEdge", file: !67, line: 11, baseType: !1815)
!1815 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !67, line: 11, size: 192, elements: !1816)
!1816 = !{!1817}
!1817 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !1815, file: !67, line: 11, baseType: !1818, size: 192)
!1818 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 192, elements: !1819)
!1819 = !{!1820}
!1820 = !DISubrange(count: 6)
!1821 = !DILocalVariable(name: "n", scope: !1805, file: !67, line: 54, type: !5)
!1822 = !DILocalVariable(name: "j", scope: !1805, file: !67, line: 54, type: !5)
!1823 = !DILocalVariable(name: "k", scope: !1805, file: !67, line: 54, type: !5)
!1824 = !DILocalVariable(name: "bn", scope: !1805, file: !67, line: 54, type: !5)
!1825 = !DILocalVariable(name: "cuts", scope: !1805, file: !67, line: 54, type: !71)
!1826 = !DILocalVariable(name: "a", scope: !1827, file: !67, line: 56, type: !71)
!1827 = distinct !DILexicalBlock(scope: !1828, file: !67, line: 56, column: 86)
!1828 = distinct !DILexicalBlock(scope: !1829, file: !67, line: 56, column: 70)
!1829 = distinct !DILexicalBlock(scope: !1830, file: !67, line: 56, column: 70)
!1830 = distinct !DILexicalBlock(scope: !1831, file: !67, line: 56, column: 21)
!1831 = distinct !DILexicalBlock(scope: !1832, file: !67, line: 56, column: 2)
!1832 = distinct !DILexicalBlock(scope: !1805, file: !67, line: 56, column: 2)
!1833 = !DILocalVariable(name: "b", scope: !1827, file: !67, line: 56, type: !71)
!1834 = !DILocalVariable(name: "p", scope: !1835, file: !67, line: 56, type: !71)
!1835 = distinct !DILexicalBlock(scope: !1836, file: !67, line: 56, column: 161)
!1836 = distinct !DILexicalBlock(scope: !1827, file: !67, line: 56, column: 141)
!1837 = !DILocalVariable(name: "a", scope: !1838, file: !67, line: 60, type: !71)
!1838 = distinct !DILexicalBlock(scope: !1839, file: !67, line: 59, column: 33)
!1839 = distinct !DILexicalBlock(scope: !1840, file: !67, line: 59, column: 2)
!1840 = distinct !DILexicalBlock(scope: !1805, file: !67, line: 59, column: 2)
!1841 = !DILocalVariable(name: "b", scope: !1838, file: !67, line: 60, type: !71)
!1842 = !DILocalVariable(name: "d", scope: !1838, file: !67, line: 60, type: !193)
!1843 = !DILocalVariable(name: "ll", scope: !1838, file: !67, line: 60, type: !16)
!1844 = !DILocalVariable(name: "nc", scope: !1838, file: !67, line: 60, type: !5)
!1845 = !DILocalVariable(name: "u", scope: !1846, file: !67, line: 61, type: !1850)
!1846 = distinct !DILexicalBlock(scope: !1847, file: !67, line: 61, column: 27)
!1847 = distinct !DILexicalBlock(scope: !1848, file: !67, line: 61, column: 22)
!1848 = distinct !DILexicalBlock(scope: !1849, file: !67, line: 61, column: 2)
!1849 = distinct !DILexicalBlock(scope: !1838, file: !67, line: 61, column: 2)
!1850 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 64, elements: !1851)
!1851 = !{!1852}
!1852 = !DISubrange(count: 2)
!1853 = !DILocalVariable(name: "err", scope: !1846, file: !67, line: 61, type: !16)
!1854 = !DILocalVariable(name: "q", scope: !1846, file: !67, line: 61, type: !5)
!1855 = !DILocalVariable(name: "h", scope: !1846, file: !67, line: 61, type: !5)
!1856 = !DILocalVariable(name: "v", scope: !1857, file: !67, line: 61, type: !193)
!1857 = distinct !DILexicalBlock(scope: !1858, file: !67, line: 61, column: 69)
!1858 = distinct !DILexicalBlock(scope: !1859, file: !67, line: 61, column: 53)
!1859 = distinct !DILexicalBlock(scope: !1846, file: !67, line: 61, column: 53)
!1860 = !DILocalVariable(name: "z", scope: !1861, file: !67, line: 61, type: !16)
!1861 = distinct !DILexicalBlock(scope: !1862, file: !67, line: 61, column: 171)
!1862 = distinct !DILexicalBlock(scope: !1863, file: !67, line: 61, column: 155)
!1863 = distinct !DILexicalBlock(scope: !1857, file: !67, line: 61, column: 155)
!1864 = !DILocalVariable(name: "z", scope: !1865, file: !67, line: 61, type: !16)
!1865 = distinct !DILexicalBlock(scope: !1866, file: !67, line: 61, column: 249)
!1866 = distinct !DILexicalBlock(scope: !1846, file: !67, line: 61, column: 239)
!1867 = !DILocalVariable(name: "z", scope: !1868, file: !67, line: 63, type: !16)
!1868 = distinct !DILexicalBlock(scope: !1869, file: !67, line: 63, column: 19)
!1869 = distinct !DILexicalBlock(scope: !1870, file: !67, line: 63, column: 2)
!1870 = distinct !DILexicalBlock(scope: !1838, file: !67, line: 63, column: 2)
!1871 = !DILocalVariable(name: "q", scope: !1868, file: !67, line: 63, type: !5)
!1872 = !DILocalVariable(name: "mid", scope: !1873, file: !67, line: 64, type: !16)
!1873 = distinct !DILexicalBlock(scope: !1874, file: !67, line: 64, column: 56)
!1874 = distinct !DILexicalBlock(scope: !1875, file: !67, line: 64, column: 24)
!1875 = distinct !DILexicalBlock(scope: !1876, file: !67, line: 64, column: 2)
!1876 = distinct !DILexicalBlock(scope: !1838, file: !67, line: 64, column: 2)
!1877 = !DILocalVariable(name: "p", scope: !1873, file: !67, line: 64, type: !193)
!1878 = !DILocalVariable(name: "q", scope: !1873, file: !67, line: 64, type: !193)
!1879 = !DILocalVariable(name: "h", scope: !1873, file: !67, line: 64, type: !5)
!1880 = !DILocalVariable(name: "z", scope: !1873, file: !67, line: 64, type: !5)
!1881 = !DILocalVariable(name: "covered", scope: !1873, file: !67, line: 64, type: !5)
!1882 = !DILocalVariable(name: "den", scope: !1883, file: !67, line: 65, type: !16)
!1883 = distinct !DILexicalBlock(scope: !1884, file: !67, line: 65, column: 37)
!1884 = distinct !DILexicalBlock(scope: !1885, file: !67, line: 65, column: 32)
!1885 = distinct !DILexicalBlock(scope: !1886, file: !67, line: 65, column: 2)
!1886 = distinct !DILexicalBlock(scope: !1873, file: !67, line: 65, column: 2)
!1887 = !DILocalVariable(name: "u", scope: !1883, file: !67, line: 65, type: !16)
!1888 = !DILocalVariable(name: "err", scope: !1883, file: !67, line: 65, type: !16)
!1889 = !DILocalVariable(name: "v", scope: !1890, file: !67, line: 65, type: !16)
!1890 = distinct !DILexicalBlock(scope: !1891, file: !67, line: 65, column: 76)
!1891 = distinct !DILexicalBlock(scope: !1892, file: !67, line: 65, column: 60)
!1892 = distinct !DILexicalBlock(scope: !1883, file: !67, line: 65, column: 60)
!1893 = !DILocalVariable(name: "v", scope: !1894, file: !67, line: 65, type: !16)
!1894 = distinct !DILexicalBlock(scope: !1895, file: !67, line: 65, column: 240)
!1895 = distinct !DILexicalBlock(scope: !1896, file: !67, line: 65, column: 224)
!1896 = distinct !DILexicalBlock(scope: !1883, file: !67, line: 65, column: 224)
!1897 = distinct !DIAssignID()
!1898 = !DILocalVariable(name: "s", scope: !1899, file: !67, line: 46, type: !1910)
!1899 = distinct !DISubprogram(name: "tw_skirt", scope: !67, file: !67, line: 45, type: !1900, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1902, keyInstructions: true)
!1900 = !DISubroutineType(types: !1901)
!1901 = !{null, !477, !25, !165, !165}
!1902 = !{!1903, !1904, !1905, !1906, !1898, !1907, !1908, !1909}
!1903 = !DILocalVariable(name: "m", arg: 1, scope: !1899, file: !67, line: 45, type: !477)
!1904 = !DILocalVariable(name: "t", arg: 2, scope: !1899, file: !67, line: 45, type: !25)
!1905 = !DILocalVariable(name: "a", arg: 3, scope: !1899, file: !67, line: 45, type: !165)
!1906 = !DILocalVariable(name: "b", arg: 4, scope: !1899, file: !67, line: 45, type: !165)
!1907 = !DILocalVariable(name: "v", scope: !1899, file: !67, line: 46, type: !106)
!1908 = !DILocalVariable(name: "l", scope: !1899, file: !67, line: 46, type: !16)
!1909 = !DILocalVariable(name: "k", scope: !1899, file: !67, line: 46, type: !5)
!1910 = !DIDerivedType(tag: DW_TAG_typedef, name: "TwSide", file: !67, line: 34, baseType: !1911)
!1911 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !67, line: 34, size: 320, elements: !1912)
!1912 = !{!1913, !1914, !1915, !1916}
!1913 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !1911, file: !67, line: 34, baseType: !477, size: 64)
!1914 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !1911, file: !67, line: 34, baseType: !193, size: 96, offset: 64)
!1915 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !1911, file: !67, line: 34, baseType: !193, size: 96, offset: 160)
!1916 = !DIDerivedType(tag: DW_TAG_member, name: "len2", scope: !1911, file: !67, line: 34, baseType: !16, size: 32, offset: 256)
!1917 = !DILocation(line: 0, scope: !1899, inlinedAt: !1918)
!1918 = distinct !DILocation(line: 66, column: 81, scope: !1919)
!1919 = distinct !DILexicalBlock(scope: !1920, file: !67, line: 66, column: 14)
!1920 = distinct !DILexicalBlock(scope: !1873, file: !67, line: 66, column: 5)
!1921 = distinct !DIAssignID()
!1922 = distinct !DIAssignID()
!1923 = !DILocation(line: 0, scope: !1873)
!1924 = !DILocation(line: 0, scope: !1805)
!1925 = !DILocation(line: 0, scope: !474, inlinedAt: !1926)
!1926 = distinct !DILocation(line: 54, column: 39, scope: !1805)
!1927 = !DILocation(line: 17, column: 40, scope: !474, inlinedAt: !1926)
!1928 = !DILocation(line: 17, column: 32, scope: !474, inlinedAt: !1926)
!1929 = !DILocation(line: 17, column: 43, scope: !474, inlinedAt: !1926)
!1930 = !DILocation(line: 54, column: 59, scope: !1931)
!1931 = distinct !DILexicalBlock(scope: !1805, file: !67, line: 54, column: 56)
!1932 = !DILocation(line: 54, column: 56, scope: !1931, atomGroup: 3, atomRank: 2)
!1933 = !DILocation(line: 54, column: 56, scope: !1931, atomGroup: 3, atomRank: 1)
!1934 = !DILocation(line: 54, column: 82, scope: !1935)
!1935 = distinct !DILexicalBlock(scope: !1805, file: !67, line: 54, column: 78)
!1936 = !DILocation(line: 54, column: 79, scope: !1935, atomGroup: 5, atomRank: 2)
!1937 = !DILocation(line: 54, column: 78, scope: !1935, atomGroup: 5, atomRank: 1)
!1938 = !DILocation(line: 55, column: 11, scope: !1805)
!1939 = !DILocation(line: 55, column: 15, scope: !1805)
!1940 = !DILocation(line: 55, column: 2, scope: !1805)
!1941 = !DILocation(line: 55, column: 66, scope: !1805)
!1942 = !DILocation(line: 55, column: 55, scope: !1805)
!1943 = !DILocation(line: 55, column: 69, scope: !1805)
!1944 = !DILocation(line: 55, column: 48, scope: !1805, atomGroup: 7, atomRank: 2)
!1945 = !DILocation(line: 55, column: 90, scope: !1946, atomGroup: 8, atomRank: 2)
!1946 = distinct !DILexicalBlock(scope: !1805, file: !67, line: 55, column: 89)
!1947 = !DILocation(line: 55, column: 89, scope: !1946, atomGroup: 8, atomRank: 1)
!1948 = !DILocation(line: 56, column: 15, scope: !1831)
!1949 = !DILocation(line: 56, column: 11, scope: !1831, atomGroup: 1175, atomRank: 1)
!1950 = !DILocation(line: 56, column: 2, scope: !1832, atomGroup: 1176, atomRank: 1)
!1951 = !DILocation(line: 57, column: 2, scope: !1805)
!1952 = !DILocation(line: 57, column: 40, scope: !1953, atomGroup: 1178, atomRank: 1)
!1953 = distinct !DILexicalBlock(scope: !1805, file: !67, line: 57, column: 40)
!1954 = !DILocation(line: 56, column: 25, scope: !1955, atomGroup: 13, atomRank: 2)
!1955 = distinct !DILexicalBlock(scope: !1830, file: !67, line: 56, column: 25)
!1956 = !DILocation(line: 56, column: 98, scope: !1827)
!1957 = !DILocation(line: 56, column: 26, scope: !1955, atomGroup: 13, atomRank: 1)
!1958 = !DILocation(line: 56, column: 46, scope: !1955)
!1959 = !DILocation(line: 56, column: 57, scope: !1955)
!1960 = !DILocation(line: 56, column: 29, scope: !1955)
!1961 = !DILocation(line: 56, column: 29, scope: !1955, atomGroup: 14, atomRank: 2)
!1962 = !DILocation(line: 56, column: 26, scope: !1955, atomGroup: 14, atomRank: 1)
!1963 = !DILocation(line: 56, column: 70, scope: !1829, atomGroup: 1174, atomRank: 1)
!1964 = !DILocation(line: 56, column: 95, scope: !1827)
!1965 = !DILocation(line: 0, scope: !1827)
!1966 = !DILocation(line: 56, column: 125, scope: !1827, atomGroup: 20, atomRank: 2)
!1967 = !DILocation(line: 0, scope: !378, inlinedAt: !1968)
!1968 = distinct !DILocation(line: 56, column: 141, scope: !1836)
!1969 = !DILocation(line: 14, column: 80, scope: !374, inlinedAt: !1968)
!1970 = !DILocation(line: 14, column: 85, scope: !374, inlinedAt: !1968)
!1971 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 4, atomRank: 2)
!1972 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 4, atomRank: 1)
!1973 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 243, atomRank: 2)
!1974 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 243, atomRank: 1)
!1975 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 244, atomRank: 2)
!1976 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 244, atomRank: 1)
!1977 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 248, atomRank: 2)
!1978 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 248, atomRank: 1)
!1979 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 249, atomRank: 2)
!1980 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 249, atomRank: 1)
!1981 = !DILocation(line: 14, column: 60, scope: !377, inlinedAt: !1968, atomGroup: 252, atomRank: 1)
!1982 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 6, atomRank: 2)
!1983 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 6, atomRank: 1)
!1984 = !DILocation(line: 56, column: 158, scope: !1836, atomGroup: 21, atomRank: 1)
!1985 = !DILocation(line: 56, column: 188, scope: !1827)
!1986 = !DILocation(line: 56, column: 181, scope: !1827)
!1987 = !DILocation(line: 56, column: 216, scope: !1827)
!1988 = !DILocation(line: 56, column: 201, scope: !1827)
!1989 = !DILocation(line: 56, column: 106, scope: !1827, atomGroup: 1205, atomRank: 2)
!1990 = !DILocation(line: 56, column: 125, scope: !1827, atomGroup: 1206, atomRank: 2)
!1991 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1207, atomRank: 2)
!1992 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1207, atomRank: 1)
!1993 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1208, atomRank: 2)
!1994 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1208, atomRank: 1)
!1995 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1209, atomRank: 2)
!1996 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1209, atomRank: 1)
!1997 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1210, atomRank: 2)
!1998 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1210, atomRank: 1)
!1999 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1211, atomRank: 2)
!2000 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1211, atomRank: 1)
!2001 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1212, atomRank: 2)
!2002 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1212, atomRank: 1)
!2003 = !DILocation(line: 14, column: 60, scope: !377, inlinedAt: !1968, atomGroup: 1213, atomRank: 1)
!2004 = !DILocation(line: 56, column: 158, scope: !1836, atomGroup: 1215, atomRank: 1)
!2005 = !DILocation(line: 56, column: 106, scope: !1827, atomGroup: 1219, atomRank: 2)
!2006 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1221, atomRank: 2)
!2007 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1221, atomRank: 1)
!2008 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1222, atomRank: 2)
!2009 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1222, atomRank: 1)
!2010 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1223, atomRank: 2)
!2011 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1223, atomRank: 1)
!2012 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1224, atomRank: 2)
!2013 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1224, atomRank: 1)
!2014 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1225, atomRank: 2)
!2015 = !DILocation(line: 14, column: 84, scope: !374, inlinedAt: !1968, atomGroup: 1225, atomRank: 1)
!2016 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1226, atomRank: 2)
!2017 = !DILocation(line: 14, column: 107, scope: !391, inlinedAt: !1968, atomGroup: 1226, atomRank: 1)
!2018 = !DILocation(line: 14, column: 60, scope: !377, inlinedAt: !1968, atomGroup: 1227, atomRank: 1)
!2019 = !DILocation(line: 56, column: 158, scope: !1836, atomGroup: 1229, atomRank: 1)
!2020 = !DILocation(line: 56, column: 211, scope: !1827, atomGroup: 1230, atomRank: 2)
!2021 = !DILocation(line: 56, column: 18, scope: !1831, atomGroup: 28, atomRank: 2)
!2022 = !DILocation(line: 54, column: 15, scope: !1805, atomGroup: 1, atomRank: 1)
!2023 = !DILocation(line: 56, column: 11, scope: !1831, atomGroup: 11, atomRank: 1)
!2024 = !DILocation(line: 56, column: 2, scope: !1832, atomGroup: 12, atomRank: 1)
!2025 = distinct !{!2025, !2026, !2027}
!2026 = !DILocation(line: 56, column: 2, scope: !1832)
!2027 = !DILocation(line: 56, column: 226, scope: !1832)
!2028 = !DILocation(line: 57, column: 10, scope: !1805)
!2029 = !DILocation(line: 57, column: 49, scope: !2030, atomGroup: 1177, atomRank: 1)
!2030 = distinct !DILexicalBlock(scope: !1953, file: !67, line: 57, column: 40)
!2031 = !DILocation(line: 57, column: 85, scope: !2032)
!2032 = distinct !DILexicalBlock(scope: !2030, file: !67, line: 57, column: 53)
!2033 = !DILocation(line: 16, column: 99, scope: !2034, inlinedAt: !2049)
!2034 = distinct !DILexicalBlock(scope: !2035, file: !67, line: 16, column: 99)
!2035 = distinct !DILexicalBlock(scope: !2036, file: !67, line: 16, column: 95)
!2036 = distinct !DILexicalBlock(scope: !2037, file: !67, line: 16, column: 79)
!2037 = distinct !DILexicalBlock(scope: !2038, file: !67, line: 16, column: 79)
!2038 = distinct !DISubprogram(name: "tw_edge_cmp", scope: !67, file: !67, line: 16, type: !2039, scopeLine: 16, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2041, keyInstructions: true)
!2039 = !DISubroutineType(types: !2040)
!2040 = !{!5, !138, !138}
!2041 = !{!2042, !2043, !2044, !2047, !2048}
!2042 = !DILocalVariable(name: "a", arg: 1, scope: !2038, file: !67, line: 16, type: !138)
!2043 = !DILocalVariable(name: "b", arg: 2, scope: !2038, file: !67, line: 16, type: !138)
!2044 = !DILocalVariable(name: "x", scope: !2038, file: !67, line: 16, type: !2045)
!2045 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2046, size: 64)
!2046 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1814)
!2047 = !DILocalVariable(name: "y", scope: !2038, file: !67, line: 16, type: !2045)
!2048 = !DILocalVariable(name: "k", scope: !2038, file: !67, line: 16, type: !5)
!2049 = distinct !DILocation(line: 57, column: 72, scope: !2032)
!2050 = !DILocation(line: 57, column: 69, scope: !2032, atomGroup: 34, atomRank: 1)
!2051 = !DILocation(line: 57, scope: !2032, atomGroup: 33, atomRank: 2)
!2052 = !DILocation(line: 57, column: 67, scope: !2032, atomGroup: 34, atomRank: 2)
!2053 = !DILocation(line: 57, column: 89, scope: !2032)
!2054 = !DILocation(line: 0, scope: !2038, inlinedAt: !2049)
!2055 = !DILocation(line: 16, column: 107, scope: !2034, inlinedAt: !2049)
!2056 = !DILocation(line: 16, column: 106, scope: !2034, inlinedAt: !2049, atomGroup: 6, atomRank: 1)
!2057 = !DILocation(line: 16, column: 106, scope: !2034, inlinedAt: !2049, atomGroup: 386, atomRank: 1)
!2058 = !DILocation(line: 16, column: 106, scope: !2034, inlinedAt: !2049, atomGroup: 391, atomRank: 1)
!2059 = !DILocation(line: 16, column: 106, scope: !2034, inlinedAt: !2049, atomGroup: 396, atomRank: 1)
!2060 = !DILocation(line: 16, column: 106, scope: !2034, inlinedAt: !2049, atomGroup: 401, atomRank: 1)
!2061 = !DILocation(line: 16, column: 106, scope: !2034, inlinedAt: !2049, atomGroup: 406, atomRank: 1)
!2062 = !DILocation(line: 57, column: 101, scope: !2063)
!2063 = distinct !DILexicalBlock(scope: !2032, file: !67, line: 57, column: 100)
!2064 = !DILocation(line: 57, column: 103, scope: !2063, atomGroup: 37, atomRank: 2)
!2065 = !DILocation(line: 57, column: 103, scope: !2063, atomGroup: 37, atomRank: 1)
!2066 = !DILocation(line: 57, column: 111, scope: !2063, atomGroup: 39, atomRank: 2)
!2067 = !DILocation(line: 57, column: 107, scope: !2063)
!2068 = !DILocation(line: 57, column: 115, scope: !2063, atomGroup: 38, atomRank: 1)
!2069 = !DILocation(line: 57, column: 49, scope: !2030, atomGroup: 31, atomRank: 1)
!2070 = !DILocation(line: 57, column: 40, scope: !1953, atomGroup: 32, atomRank: 1)
!2071 = distinct !{!2071, !2072, !2073}
!2072 = !DILocation(line: 57, column: 40, scope: !1953)
!2073 = !DILocation(line: 57, column: 124, scope: !1953)
!2074 = !DILocation(line: 58, column: 24, scope: !1805)
!2075 = !DILocation(line: 58, column: 27, scope: !1805)
!2076 = !DILocation(line: 58, column: 14, scope: !1805)
!2077 = !DILocation(line: 58, column: 30, scope: !1805)
!2078 = !DILocation(line: 58, column: 7, scope: !1805, atomGroup: 42, atomRank: 2)
!2079 = !DILocation(line: 58, column: 50, scope: !2080, atomGroup: 43, atomRank: 2)
!2080 = distinct !DILexicalBlock(scope: !1805, file: !67, line: 58, column: 49)
!2081 = !DILocation(line: 58, column: 49, scope: !2080, atomGroup: 43, atomRank: 1)
!2082 = !DILocation(line: 59, column: 22, scope: !1839)
!2083 = !DILocation(line: 59, column: 11, scope: !1839, atomGroup: 1204, atomRank: 2)
!2084 = !DILocation(line: 59, column: 14, scope: !1839, atomGroup: 1204, atomRank: 1)
!2085 = !DILocation(line: 59, column: 11, scope: !1839, atomGroup: 46, atomRank: 2)
!2086 = !DILocation(line: 58, column: 56, scope: !2087)
!2087 = distinct !DILexicalBlock(scope: !2080, file: !67, line: 58, column: 55)
!2088 = !DILocation(line: 58, column: 64, scope: !2087, atomGroup: 44, atomRank: 1)
!2089 = !DILocation(line: 59, column: 16, scope: !1839)
!2090 = !DILocation(line: 59, column: 2, scope: !1840, atomGroup: 47, atomRank: 1)
!2091 = !DILocation(line: 60, column: 10, scope: !1838)
!2092 = !DILocation(line: 0, scope: !1838)
!2093 = !DILocation(line: 60, column: 21, scope: !1838, atomGroup: 49, atomRank: 2)
!2094 = !DILocation(line: 60, column: 65, scope: !2095)
!2095 = distinct !DILexicalBlock(scope: !2096, file: !67, line: 60, column: 59)
!2096 = distinct !DILexicalBlock(scope: !2097, file: !67, line: 60, column: 43)
!2097 = distinct !DILexicalBlock(scope: !1838, file: !67, line: 60, column: 43)
!2098 = !DILocation(line: 60, column: 70, scope: !2095)
!2099 = !DILocation(line: 60, column: 69, scope: !2095, atomGroup: 55, atomRank: 2)
!2100 = !DILocation(line: 60, column: 83, scope: !2095)
!2101 = !DILocation(line: 60, column: 69, scope: !2095, atomGroup: 1233, atomRank: 2)
!2102 = !DILocation(line: 60, column: 77, scope: !2095, atomGroup: 1234, atomRank: 2)
!2103 = !DILocation(line: 60, column: 69, scope: !2095, atomGroup: 1238, atomRank: 2)
!2104 = !DILocation(line: 60, column: 77, scope: !2095, atomGroup: 1239, atomRank: 2)
!2105 = !DILocation(line: 60, column: 95, scope: !2106, atomGroup: 59, atomRank: 2)
!2106 = distinct !DILexicalBlock(scope: !1838, file: !67, line: 60, column: 93)
!2107 = !DILocation(line: 60, column: 95, scope: !2106, atomGroup: 59, atomRank: 1)
!2108 = !DILocation(line: 60, column: 126, scope: !1838, atomGroup: 61, atomRank: 1)
!2109 = !DILocation(line: 60, column: 136, scope: !1838, atomGroup: 62, atomRank: 1)
!2110 = !DILocation(line: 61, column: 2, scope: !1849)
!2111 = !DILocation(line: 63, column: 11, scope: !1869, atomGroup: 1190, atomRank: 1)
!2112 = !DILocation(line: 63, column: 2, scope: !1870, atomGroup: 1191, atomRank: 1)
!2113 = !DILocation(line: 63, column: 11, scope: !1869, atomGroup: 105, atomRank: 1)
!2114 = !DILocation(line: 63, column: 2, scope: !1870)
!2115 = !DILocation(line: 61, column: 23, scope: !1847, atomGroup: 66, atomRank: 2)
!2116 = !DILocation(line: 61, column: 23, scope: !1847, atomGroup: 66, atomRank: 1)
!2117 = !DILocation(line: 0, scope: !1846)
!2118 = !DILocation(line: 61, column: 110, scope: !2119)
!2119 = distinct !DILexicalBlock(scope: !2120, file: !67, line: 61, column: 104)
!2120 = distinct !DILexicalBlock(scope: !2121, file: !67, line: 61, column: 88)
!2121 = distinct !DILexicalBlock(scope: !1857, file: !67, line: 61, column: 88)
!2122 = !DILocation(line: 61, column: 124, scope: !2119)
!2123 = !DILocation(line: 61, column: 123, scope: !2119, atomGroup: 75, atomRank: 2)
!2124 = !DILocation(line: 0, scope: !1857)
!2125 = !DILocation(line: 61, column: 139, scope: !2119)
!2126 = !DILocation(line: 61, column: 133, scope: !2119, atomGroup: 76, atomRank: 2)
!2127 = !DILocation(line: 61, column: 123, scope: !2119, atomGroup: 1243, atomRank: 2)
!2128 = !DILocation(line: 61, column: 133, scope: !2119, atomGroup: 1244, atomRank: 2)
!2129 = !DILocation(line: 61, column: 123, scope: !2119, atomGroup: 1248, atomRank: 2)
!2130 = !DILocation(line: 61, column: 133, scope: !2119, atomGroup: 1249, atomRank: 2)
!2131 = !DILocation(line: 61, column: 150, scope: !1857, atomGroup: 79, atomRank: 2)
!2132 = !DILocation(line: 61, column: 189, scope: !1861)
!2133 = !DILocation(line: 61, column: 184, scope: !1861, atomGroup: 83, atomRank: 2)
!2134 = !DILocation(line: 0, scope: !1861)
!2135 = !DILocation(line: 61, column: 201, scope: !1861)
!2136 = !DILocation(line: 61, column: 184, scope: !1861, atomGroup: 1253, atomRank: 2)
!2137 = !DILocation(line: 61, column: 198, scope: !1861, atomGroup: 1254, atomRank: 2)
!2138 = !DILocation(line: 61, column: 184, scope: !1861, atomGroup: 1258, atomRank: 2)
!2139 = !DILocation(line: 61, column: 198, scope: !1861, atomGroup: 1259, atomRank: 2)
!2140 = !DILocation(line: 61, column: 123, scope: !2119, atomGroup: 1265, atomRank: 2)
!2141 = !DILocation(line: 61, column: 133, scope: !2119, atomGroup: 1266, atomRank: 2)
!2142 = !DILocation(line: 61, column: 123, scope: !2119, atomGroup: 1267, atomRank: 2)
!2143 = !DILocation(line: 61, column: 133, scope: !2119, atomGroup: 1268, atomRank: 2)
!2144 = !DILocation(line: 61, column: 123, scope: !2119, atomGroup: 1269, atomRank: 2)
!2145 = !DILocation(line: 61, column: 133, scope: !2119, atomGroup: 1270, atomRank: 2)
!2146 = !DILocation(line: 61, column: 150, scope: !1857, atomGroup: 1271, atomRank: 2)
!2147 = !DILocation(line: 61, column: 184, scope: !1861, atomGroup: 1273, atomRank: 2)
!2148 = !DILocation(line: 61, column: 198, scope: !1861, atomGroup: 1274, atomRank: 2)
!2149 = !DILocation(line: 61, column: 184, scope: !1861, atomGroup: 1275, atomRank: 2)
!2150 = !DILocation(line: 61, column: 198, scope: !1861, atomGroup: 1276, atomRank: 2)
!2151 = !DILocation(line: 61, column: 184, scope: !1861, atomGroup: 1277, atomRank: 2)
!2152 = !DILocation(line: 61, column: 198, scope: !1861, atomGroup: 1278, atomRank: 2)
!2153 = !DILocation(line: 61, column: 212, scope: !2154, atomGroup: 89, atomRank: 2)
!2154 = distinct !DILexicalBlock(scope: !1846, file: !67, line: 61, column: 209)
!2155 = !DILocation(line: 61, column: 212, scope: !2154, atomGroup: 89, atomRank: 1)
!2156 = !DILocation(line: 61, column: 243, scope: !1866, atomGroup: 91, atomRank: 2)
!2157 = !DILocation(line: 61, column: 243, scope: !1866, atomGroup: 91, atomRank: 1)
!2158 = !DILocation(line: 61, column: 288, scope: !2159, atomGroup: 95, atomRank: 2)
!2159 = distinct !DILexicalBlock(scope: !1846, file: !67, line: 61, column: 284)
!2160 = !DILocation(line: 61, column: 291, scope: !2159, atomGroup: 95, atomRank: 1)
!2161 = !DILocation(line: 0, scope: !1177, inlinedAt: !2162)
!2162 = distinct !DILocation(line: 61, column: 321, scope: !1846)
!2163 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !2162, atomGroup: 2, atomRank: 2)
!2164 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !2162, atomGroup: 2, atomRank: 1)
!2165 = !DILocation(line: 61, column: 310, scope: !1846)
!2166 = !DILocation(line: 61, column: 320, scope: !1846, atomGroup: 98, atomRank: 1)
!2167 = !DILocation(line: 0, scope: !1177, inlinedAt: !2168)
!2168 = distinct !DILocation(line: 61, column: 351, scope: !1846)
!2169 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !2168, atomGroup: 2, atomRank: 1)
!2170 = !DILocation(line: 61, column: 347, scope: !1846, atomGroup: 101, atomRank: 2)
!2171 = !DILocation(line: 61, column: 340, scope: !1846)
!2172 = !DILocation(line: 61, column: 350, scope: !1846, atomGroup: 100, atomRank: 1)
!2173 = !DILocation(line: 61, column: 370, scope: !1847)
!2174 = !DILocation(line: 60, column: 38, scope: !1838, atomGroup: 51, atomRank: 1)
!2175 = !DILocation(line: 61, column: 16, scope: !1848, atomGroup: 102, atomRank: 2)
!2176 = !DILocation(line: 61, column: 11, scope: !1848, atomGroup: 64, atomRank: 1)
!2177 = !DILocation(line: 61, column: 2, scope: !1849, atomGroup: 65, atomRank: 1)
!2178 = distinct !{!2178, !2110, !2179}
!2179 = !DILocation(line: 61, column: 370, scope: !1849)
!2180 = !DILocation(line: 64, column: 2, scope: !1876)
!2181 = !DILocation(line: 64, column: 13, scope: !1875, atomGroup: 117, atomRank: 1)
!2182 = !DILocation(line: 63, column: 28, scope: !1868)
!2183 = !DILocation(line: 63, column: 28, scope: !1868, atomGroup: 107, atomRank: 2)
!2184 = !DILocation(line: 0, scope: !1868)
!2185 = !DILocation(line: 63, column: 53, scope: !1868, atomGroup: 1189, atomRank: 1)
!2186 = !DILocation(line: 63, column: 55, scope: !1868)
!2187 = !DILocation(line: 63, column: 64, scope: !1868)
!2188 = !DILocation(line: 63, column: 44, scope: !1868, atomGroup: 110, atomRank: 1)
!2189 = !DILocation(line: 63, column: 75, scope: !2190, atomGroup: 111, atomRank: 1)
!2190 = distinct !DILexicalBlock(scope: !1868, file: !67, line: 63, column: 67)
!2191 = !DILocation(line: 63, column: 87, scope: !2190, atomGroup: 112, atomRank: 2)
!2192 = !DILocation(line: 63, column: 51, scope: !1868, atomGroup: 109, atomRank: 2)
!2193 = !DILocation(line: 63, column: 53, scope: !1868, atomGroup: 109, atomRank: 1)
!2194 = distinct !{!2194, !2195, !2196}
!2195 = !DILocation(line: 63, column: 44, scope: !1868)
!2196 = !DILocation(line: 63, column: 90, scope: !1868)
!2197 = !DILocation(line: 63, scope: !1868, atomGroup: 108, atomRank: 1)
!2198 = !DILocation(line: 63, column: 91, scope: !1868)
!2199 = !DILocation(line: 63, column: 98, scope: !1868, atomGroup: 113, atomRank: 1)
!2200 = !DILocation(line: 63, column: 16, scope: !1869, atomGroup: 114, atomRank: 2)
!2201 = !DILocation(line: 63, column: 2, scope: !1870, atomGroup: 106, atomRank: 1)
!2202 = distinct !{!2202, !2114, !2203}
!2203 = !DILocation(line: 63, column: 101, scope: !1870)
!2204 = !DILocation(line: 64, column: 24, scope: !1874)
!2205 = !DILocation(line: 64, column: 34, scope: !1874)
!2206 = !DILocation(line: 64, column: 33, scope: !1874)
!2207 = !DILocation(line: 64, column: 41, scope: !1874, atomGroup: 119, atomRank: 2)
!2208 = !DILocation(line: 64, column: 41, scope: !1874, atomGroup: 119, atomRank: 1)
!2209 = !DILocation(line: 64, column: 75, scope: !1873)
!2210 = !DILocation(line: 64, column: 86, scope: !1873, atomGroup: 120, atomRank: 2)
!2211 = !DILocation(line: 64, column: 57, scope: !1873)
!2212 = !DILocation(line: 64, column: 150, scope: !2213)
!2213 = distinct !DILexicalBlock(scope: !2214, file: !67, line: 64, column: 129)
!2214 = distinct !DILexicalBlock(scope: !1873, file: !67, line: 64, column: 129)
!2215 = !DILocation(line: 64, column: 158, scope: !2213)
!2216 = !DILocation(line: 64, column: 154, scope: !2213, atomGroup: 125, atomRank: 2)
!2217 = !DILocation(line: 64, column: 154, scope: !2213, atomGroup: 1282, atomRank: 2)
!2218 = !DILocation(line: 64, column: 154, scope: !2213, atomGroup: 1286, atomRank: 2)
!2219 = !DILocation(line: 65, column: 2, scope: !1886)
!2220 = !DILocation(line: 65, column: 33, scope: !1884, atomGroup: 131, atomRank: 2)
!2221 = !DILocation(line: 65, column: 33, scope: !1884, atomGroup: 131, atomRank: 1)
!2222 = !DILocation(line: 0, scope: !1883)
!2223 = !DILocation(line: 65, column: 85, scope: !1890)
!2224 = !DILocation(line: 65, column: 97, scope: !1890)
!2225 = !DILocation(line: 65, column: 96, scope: !1890, atomGroup: 138, atomRank: 2)
!2226 = !DILocation(line: 0, scope: !1890)
!2227 = !DILocation(line: 65, column: 113, scope: !1890)
!2228 = !DILocation(line: 65, column: 96, scope: !1890, atomGroup: 1290, atomRank: 2)
!2229 = !DILocation(line: 65, column: 110, scope: !1890, atomGroup: 1291, atomRank: 2)
!2230 = !DILocation(line: 65, column: 96, scope: !1890, atomGroup: 1296, atomRank: 2)
!2231 = !DILocation(line: 65, column: 110, scope: !1890, atomGroup: 1297, atomRank: 2)
!2232 = !DILocation(line: 65, column: 145, scope: !2233, atomGroup: 143, atomRank: 2)
!2233 = distinct !DILexicalBlock(scope: !1883, file: !67, line: 65, column: 142)
!2234 = !DILocation(line: 65, column: 145, scope: !2233, atomGroup: 143, atomRank: 1)
!2235 = !DILocation(line: 65, column: 124, scope: !1890)
!2236 = !DILocation(line: 65, column: 135, scope: !1890)
!2237 = !DILocation(line: 65, column: 117, scope: !1890, atomGroup: 140, atomRank: 2)
!2238 = !DILocation(line: 65, column: 117, scope: !1890, atomGroup: 1292, atomRank: 2)
!2239 = !DILocation(line: 65, column: 117, scope: !1890, atomGroup: 1298, atomRank: 2)
!2240 = !DILocation(line: 65, column: 170, scope: !1883, atomGroup: 145, atomRank: 2)
!2241 = !DILocation(line: 65, column: 180, scope: !2242, atomGroup: 146, atomRank: 2)
!2242 = distinct !DILexicalBlock(scope: !1883, file: !67, line: 65, column: 179)
!2243 = !DILocation(line: 65, column: 197, scope: !2242, atomGroup: 146, atomRank: 1)
!2244 = !DILocation(line: 65, column: 266, scope: !1894)
!2245 = !DILocation(line: 65, column: 264, scope: !1894)
!2246 = !DILocation(line: 65, column: 253, scope: !1894, atomGroup: 152, atomRank: 2)
!2247 = !DILocation(line: 0, scope: !1894)
!2248 = !DILocation(line: 65, column: 298, scope: !1894)
!2249 = !DILocation(line: 65, column: 253, scope: !1894, atomGroup: 1302, atomRank: 2)
!2250 = !DILocation(line: 65, column: 295, scope: !1894, atomGroup: 1303, atomRank: 2)
!2251 = !DILocation(line: 65, column: 253, scope: !1894, atomGroup: 1307, atomRank: 2)
!2252 = !DILocation(line: 65, column: 295, scope: !1894, atomGroup: 1308, atomRank: 2)
!2253 = !DILocation(line: 65, column: 308, scope: !2254, atomGroup: 156, atomRank: 2)
!2254 = distinct !DILexicalBlock(scope: !1883, file: !67, line: 65, column: 305)
!2255 = !DILocation(line: 65, column: 333, scope: !1884)
!2256 = !DILocation(line: 64, column: 119, scope: !1873, atomGroup: 121, atomRank: 1)
!2257 = !DILocation(line: 65, column: 26, scope: !1885, atomGroup: 158, atomRank: 2)
!2258 = !DILocation(line: 65, column: 11, scope: !1885, atomGroup: 129, atomRank: 2)
!2259 = !DILocation(line: 65, column: 14, scope: !1885, atomGroup: 129, atomRank: 1)
!2260 = !DILocation(line: 65, column: 2, scope: !1886, atomGroup: 130, atomRank: 1)
!2261 = distinct !{!2261, !2219, !2262}
!2262 = !DILocation(line: 65, column: 333, scope: !1886)
!2263 = !DILocation(line: 66, column: 5, scope: !1920, atomGroup: 160, atomRank: 1)
!2264 = !DILocation(line: 66, column: 37, scope: !2265)
!2265 = distinct !DILexicalBlock(scope: !2266, file: !67, line: 66, column: 31)
!2266 = distinct !DILexicalBlock(scope: !2267, file: !67, line: 66, column: 15)
!2267 = distinct !DILexicalBlock(scope: !1919, file: !67, line: 66, column: 15)
!2268 = !DILocation(line: 66, column: 42, scope: !2265)
!2269 = !DILocation(line: 66, column: 49, scope: !2265)
!2270 = !DILocation(line: 66, column: 41, scope: !2265, atomGroup: 164, atomRank: 2)
!2271 = !DILocation(line: 66, column: 36, scope: !2265, atomGroup: 164, atomRank: 1)
!2272 = !DILocation(line: 66, column: 60, scope: !2265)
!2273 = !DILocation(line: 66, column: 65, scope: !2265)
!2274 = !DILocation(line: 66, column: 74, scope: !2265)
!2275 = !DILocation(line: 66, column: 64, scope: !2265, atomGroup: 165, atomRank: 2)
!2276 = !DILocation(line: 66, column: 41, scope: !2265, atomGroup: 1312, atomRank: 2)
!2277 = !DILocation(line: 66, column: 36, scope: !2265, atomGroup: 1312, atomRank: 1)
!2278 = !DILocation(line: 66, column: 64, scope: !2265, atomGroup: 1313, atomRank: 2)
!2279 = !DILocation(line: 66, column: 41, scope: !2265, atomGroup: 1317, atomRank: 2)
!2280 = !DILocation(line: 66, column: 36, scope: !2265, atomGroup: 1317, atomRank: 1)
!2281 = !DILocation(line: 66, column: 64, scope: !2265, atomGroup: 1318, atomRank: 2)
!2282 = !DILocation(line: 46, column: 2, scope: !1899, inlinedAt: !1918)
!2283 = !DILocation(line: 46, column: 11, scope: !1899, inlinedAt: !1918)
!2284 = !DILocation(line: 46, column: 17, scope: !1899, inlinedAt: !1918, atomGroup: 1, atomRank: 1)
!2285 = distinct !DIAssignID()
!2286 = distinct !DIAssignID()
!2287 = !DILocation(line: 46, column: 38, scope: !1899, inlinedAt: !1918, atomGroup: 2, atomRank: 1)
!2288 = distinct !DIAssignID()
!2289 = !DILocation(line: 46, column: 41, scope: !1899, inlinedAt: !1918)
!2290 = !DILocation(line: 46, column: 86, scope: !2291, inlinedAt: !1918)
!2291 = distinct !DILexicalBlock(scope: !2292, file: !67, line: 46, column: 58)
!2292 = distinct !DILexicalBlock(scope: !1899, file: !67, line: 46, column: 58)
!2293 = !DILocation(line: 46, column: 85, scope: !2291, inlinedAt: !1918, atomGroup: 6, atomRank: 2)
!2294 = !DILocation(line: 46, column: 80, scope: !2291, inlinedAt: !1918, atomGroup: 6, atomRank: 1)
!2295 = !DILocation(line: 46, column: 85, scope: !2291, inlinedAt: !1918, atomGroup: 1152, atomRank: 2)
!2296 = !DILocation(line: 46, column: 80, scope: !2291, inlinedAt: !1918, atomGroup: 1152, atomRank: 1)
!2297 = !DILocation(line: 46, column: 85, scope: !2291, inlinedAt: !1918, atomGroup: 1156, atomRank: 2)
!2298 = !DILocation(line: 46, column: 80, scope: !2291, inlinedAt: !1918, atomGroup: 1156, atomRank: 1)
!2299 = !DILocation(line: 46, column: 104, scope: !1899, inlinedAt: !1918)
!2300 = !DILocation(line: 46, column: 118, scope: !1899, inlinedAt: !1918)
!2301 = !DILocation(line: 46, column: 111, scope: !1899, inlinedAt: !1918, atomGroup: 9, atomRank: 2)
!2302 = !DILocation(line: 46, column: 97, scope: !1899, inlinedAt: !1918, atomGroup: 9, atomRank: 1)
!2303 = distinct !DIAssignID()
!2304 = !DILocation(line: 46, column: 135, scope: !2305, inlinedAt: !1918, atomGroup: 10, atomRank: 2)
!2305 = distinct !DILexicalBlock(scope: !1899, file: !67, line: 46, column: 129)
!2306 = !DILocation(line: 46, column: 135, scope: !2305, inlinedAt: !1918, atomGroup: 10, atomRank: 1)
!2307 = !DILocation(line: 46, column: 159, scope: !1899, inlinedAt: !1918, atomGroup: 12, atomRank: 2)
!2308 = !DILocation(line: 47, column: 24, scope: !2309, inlinedAt: !1918, atomGroup: 16, atomRank: 2)
!2309 = distinct !DILexicalBlock(scope: !2310, file: !67, line: 47, column: 18)
!2310 = distinct !DILexicalBlock(scope: !2311, file: !67, line: 47, column: 2)
!2311 = distinct !DILexicalBlock(scope: !1899, file: !67, line: 47, column: 2)
!2312 = !DILocation(line: 47, column: 23, scope: !2309, inlinedAt: !1918, atomGroup: 16, atomRank: 1)
!2313 = !DILocation(line: 47, column: 36, scope: !2309, inlinedAt: !1918, atomGroup: 17, atomRank: 1)
!2314 = !DILocation(line: 47, column: 24, scope: !2309, inlinedAt: !1918, atomGroup: 1160, atomRank: 2)
!2315 = !DILocation(line: 47, column: 23, scope: !2309, inlinedAt: !1918, atomGroup: 1160, atomRank: 1)
!2316 = !DILocation(line: 47, column: 36, scope: !2309, inlinedAt: !1918, atomGroup: 1161, atomRank: 1)
!2317 = !DILocation(line: 47, column: 49, scope: !2309, inlinedAt: !1918, atomGroup: 1162, atomRank: 1)
!2318 = !DILocation(line: 47, column: 24, scope: !2309, inlinedAt: !1918, atomGroup: 1166, atomRank: 2)
!2319 = !DILocation(line: 47, column: 23, scope: !2309, inlinedAt: !1918, atomGroup: 1166, atomRank: 1)
!2320 = !DILocation(line: 47, column: 36, scope: !2309, inlinedAt: !1918, atomGroup: 1167, atomRank: 1)
!2321 = !DILocation(line: 47, column: 63, scope: !1899, inlinedAt: !1918)
!2322 = !DILocation(line: 47, column: 69, scope: !1899, inlinedAt: !1918)
!2323 = !DILocation(line: 47, column: 61, scope: !1899, inlinedAt: !1918, atomGroup: 21, atomRank: 2)
!2324 = !DILocation(line: 47, column: 61, scope: !1899, inlinedAt: !1918, atomGroup: 21, atomRank: 1)
!2325 = distinct !DIAssignID()
!2326 = !DILocation(line: 47, column: 79, scope: !1899, inlinedAt: !1918)
!2327 = !DILocation(line: 47, column: 85, scope: !1899, inlinedAt: !1918)
!2328 = !DILocation(line: 47, column: 77, scope: !1899, inlinedAt: !1918, atomGroup: 22, atomRank: 2)
!2329 = !DILocation(line: 47, column: 77, scope: !1899, inlinedAt: !1918, atomGroup: 22, atomRank: 1)
!2330 = distinct !DIAssignID()
!2331 = !DILocation(line: 47, column: 104, scope: !1899, inlinedAt: !1918, atomGroup: 25, atomRank: 1)
!2332 = distinct !DIAssignID()
!2333 = !DILocation(line: 47, column: 98, scope: !1899, inlinedAt: !1918, atomGroup: 24, atomRank: 1)
!2334 = distinct !DIAssignID()
!2335 = !DILocation(line: 47, column: 92, scope: !1899, inlinedAt: !1918, atomGroup: 23, atomRank: 1)
!2336 = distinct !DIAssignID()
!2337 = !DILocalVariable(name: "t", arg: 1, scope: !2338, file: !8, line: 273, type: !25)
!2338 = distinct !DISubprogram(name: "TD_Remesh", scope: !8, file: !8, line: 273, type: !2339, scopeLine: 273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2345, keyInstructions: true)
!2339 = !DISubroutineType(types: !2340)
!2340 = !{!5, !25, !165, !2341, !137}
!2341 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdEmit", file: !8, line: 29, baseType: !2342)
!2342 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2343, size: 64)
!2343 = !DISubroutineType(types: !2344)
!2344 = !{null, !165, !137}
!2345 = !{!2337, !2346, !2347, !2348}
!2346 = !DILocalVariable(name: "v", arg: 2, scope: !2338, file: !8, line: 273, type: !165)
!2347 = !DILocalVariable(name: "cb", arg: 3, scope: !2338, file: !8, line: 273, type: !2341)
!2348 = !DILocalVariable(name: "user", arg: 4, scope: !2338, file: !8, line: 273, type: !137)
!2349 = !DILocation(line: 0, scope: !2338, inlinedAt: !2350)
!2350 = distinct !DILocation(line: 48, column: 2, scope: !1899, inlinedAt: !1918)
!2351 = !DILocation(line: 273, column: 80, scope: !2338, inlinedAt: !2350, atomGroup: 1, atomRank: 2)
!2352 = !DILocation(line: 49, column: 1, scope: !1899, inlinedAt: !1918)
!2353 = !DILocation(line: 66, column: 101, scope: !1919)
!2354 = !DILocation(line: 66, column: 102, scope: !1874)
!2355 = !DILocation(line: 66, column: 102, scope: !1873)
!2356 = !DILocation(line: 64, column: 11, scope: !1875)
!2357 = !DILocation(line: 64, column: 2, scope: !1876, atomGroup: 118, atomRank: 1)
!2358 = distinct !{!2358, !2180, !2359}
!2359 = !DILocation(line: 66, column: 102, scope: !1876)
!2360 = !DILocation(line: 59, column: 30, scope: !1839, atomGroup: 170, atomRank: 2)
!2361 = !DILocation(line: 59, column: 14, scope: !1839, atomGroup: 46, atomRank: 1)
!2362 = distinct !{!2362, !2363, !2364}
!2363 = !DILocation(line: 59, column: 2, scope: !1840)
!2364 = !DILocation(line: 67, column: 2, scope: !1840)
!2365 = !DILocation(line: 68, column: 2, scope: !1805)
!2366 = !DILocation(line: 68, column: 13, scope: !1805)
!2367 = !DILocation(line: 68, column: 29, scope: !2368)
!2368 = distinct !DILexicalBlock(scope: !1805, file: !67, line: 68, column: 24)
!2369 = !DILocation(line: 68, column: 24, scope: !2368, atomGroup: 172, atomRank: 2)
!2370 = !DILocation(line: 68, column: 24, scope: !2368, atomGroup: 172, atomRank: 1)
!2371 = !DILocation(line: 0, scope: !474, inlinedAt: !2372)
!2372 = distinct !DILocation(line: 68, column: 37, scope: !2373)
!2373 = distinct !DILexicalBlock(scope: !2368, file: !67, line: 68, column: 36)
!2374 = !DILocation(line: 17, column: 40, scope: !474, inlinedAt: !2372)
!2375 = !DILocation(line: 17, column: 32, scope: !474, inlinedAt: !2372)
!2376 = !DILocation(line: 17, column: 43, scope: !474, inlinedAt: !2372)
!2377 = !DILocation(line: 68, column: 51, scope: !2373, atomGroup: 173, atomRank: 1)
!2378 = !DILocation(line: 69, column: 1, scope: !1805, atomGroup: 175, atomRank: 1)
!2379 = !DISubprogram(name: "Port_TerrainProfAdd", scope: !59, file: !59, line: 11, type: !2380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2380 = !DISubroutineType(types: !2381)
!2381 = !{null, !5, !84}
!2382 = distinct !DISubprogram(name: "Port_TerrainRemesh", scope: !59, file: !59, line: 73, type: !2383, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2385, keyInstructions: true)
!2383 = !DISubroutineType(types: !2384)
!2384 = !{!5, !137, !138, !2342, !137}
!2385 = !{!2386, !2387, !2388, !2389}
!2386 = !DILocalVariable(name: "s", arg: 1, scope: !2382, file: !59, line: 73, type: !137)
!2387 = !DILocalVariable(name: "v", arg: 2, scope: !2382, file: !59, line: 73, type: !138)
!2388 = !DILocalVariable(name: "cb", arg: 3, scope: !2382, file: !59, line: 73, type: !2342)
!2389 = !DILocalVariable(name: "u", arg: 4, scope: !2382, file: !59, line: 73, type: !137)
!2390 = !DILocation(line: 0, scope: !2382)
!2391 = !DILocation(line: 0, scope: !2338, inlinedAt: !2392)
!2392 = distinct !DILocation(line: 73, column: 89, scope: !2382)
!2393 = !DILocation(line: 273, column: 80, scope: !2338, inlinedAt: !2392, atomGroup: 1, atomRank: 2)
!2394 = !DILocation(line: 73, column: 82, scope: !2382, atomGroup: 1, atomRank: 1)
!2395 = distinct !DISubprogram(name: "Port_TerrainHasScar", scope: !59, file: !59, line: 75, type: !599, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2396, keyInstructions: true)
!2396 = !{!2397, !2398, !2399, !2400, !2401}
!2397 = !DILocalVariable(name: "point", arg: 1, scope: !2395, file: !59, line: 75, type: !137)
!2398 = !DILocalVariable(name: "p", scope: !2395, file: !59, line: 75, type: !71)
!2399 = !DILocalVariable(name: "t", scope: !2395, file: !59, line: 75, type: !27)
!2400 = !DILocalVariable(name: "i", scope: !2395, file: !59, line: 75, type: !5)
!2401 = !DILocalVariable(name: "c", scope: !2402, file: !59, line: 75, type: !726)
!2402 = distinct !DILexicalBlock(scope: !2403, file: !59, line: 75, column: 127)
!2403 = distinct !DILexicalBlock(scope: !2404, file: !59, line: 75, column: 105)
!2404 = distinct !DILexicalBlock(scope: !2395, file: !59, line: 75, column: 105)
!2405 = distinct !DIAssignID()
!2406 = !DILocation(line: 0, scope: !2395)
!2407 = !DILocation(line: 75, column: 51, scope: !2395)
!2408 = !DILocation(line: 0, scope: !598, inlinedAt: !2409)
!2409 = distinct !DILocation(line: 75, column: 71, scope: !2410)
!2410 = distinct !DILexicalBlock(scope: !2395, file: !59, line: 75, column: 70)
!2411 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2412)
!2412 = distinct !DILocation(line: 22, column: 42, scope: !598, inlinedAt: !2409)
!2413 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2412, atomGroup: 1, atomRank: 3)
!2414 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2412, atomGroup: 2, atomRank: 1)
!2415 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !2412, atomGroup: 3, atomRank: 2)
!2416 = !DILocation(line: 0, scope: !440, inlinedAt: !2412)
!2417 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !2412)
!2418 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !2412)
!2419 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !2412, atomGroup: 4, atomRank: 3)
!2420 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !2412, atomGroup: 6, atomRank: 1)
!2421 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !2412)
!2422 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !2412)
!2423 = !DILocation(line: 22, column: 52, scope: !598, inlinedAt: !2409)
!2424 = !DILocation(line: 22, column: 102, scope: !598, inlinedAt: !2409)
!2425 = !DILocation(line: 22, column: 93, scope: !598, inlinedAt: !2409, atomGroup: 2, atomRank: 2)
!2426 = !DILocation(line: 22, column: 93, scope: !598, inlinedAt: !2409, atomGroup: 2, atomRank: 1)
!2427 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !2428, atomGroup: 1, atomRank: 1)
!2428 = distinct !DILocation(line: 22, column: 127, scope: !598, inlinedAt: !2409)
!2429 = !DILocation(line: 75, column: 71, scope: !2410, atomGroup: 2, atomRank: 2)
!2430 = !DILocation(line: 75, column: 70, scope: !2410, atomGroup: 2, atomRank: 1)
!2431 = !DILocation(line: 75, column: 189, scope: !2432)
!2432 = distinct !DILexicalBlock(scope: !2402, file: !59, line: 75, column: 150)
!2433 = !DILocation(line: 75, column: 117, scope: !2403)
!2434 = !DILocation(line: 75, column: 114, scope: !2403, atomGroup: 1357, atomRank: 1)
!2435 = !DILocation(line: 75, column: 105, scope: !2404, atomGroup: 1358, atomRank: 1)
!2436 = !DILocation(line: 75, column: 144, scope: !2402, atomGroup: 7, atomRank: 2)
!2437 = !DILocation(line: 0, scope: !2402)
!2438 = !DILocation(line: 75, column: 161, scope: !2432)
!2439 = !DILocation(line: 75, column: 166, scope: !2432)
!2440 = !DILocation(line: 0, scope: !1151, inlinedAt: !2441)
!2441 = distinct !DILocation(line: 75, column: 150, scope: !2432)
!2442 = !DILocation(line: 40, column: 14, scope: !1151, inlinedAt: !2441)
!2443 = !DILocation(line: 40, column: 20, scope: !1151, inlinedAt: !2441)
!2444 = !DILocation(line: 40, column: 16, scope: !1151, inlinedAt: !2441, atomGroup: 1, atomRank: 2)
!2445 = !DILocation(line: 40, column: 29, scope: !1151, inlinedAt: !2441)
!2446 = !DILocation(line: 40, column: 35, scope: !1151, inlinedAt: !2441)
!2447 = !DILocation(line: 40, column: 31, scope: !1151, inlinedAt: !2441, atomGroup: 2, atomRank: 2)
!2448 = !DILocation(line: 40, column: 42, scope: !1151, inlinedAt: !2441)
!2449 = !DILocation(line: 40, column: 48, scope: !1151, inlinedAt: !2441)
!2450 = !DILocation(line: 40, column: 45, scope: !1151, inlinedAt: !2441, atomGroup: 3, atomRank: 2)
!2451 = !DILocation(line: 40, column: 55, scope: !1151, inlinedAt: !2441, atomGroup: 5, atomRank: 2)
!2452 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !2441, atomGroup: 5, atomRank: 1)
!2453 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !2441)
!2454 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !2441)
!2455 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !2441)
!2456 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !2441)
!2457 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !2441)
!2458 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !2441)
!2459 = !DILocation(line: 0, scope: !1177, inlinedAt: !2460)
!2460 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !2441)
!2461 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !2460, atomGroup: 2, atomRank: 2)
!2462 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !2460, atomGroup: 2, atomRank: 1)
!2463 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !2441)
!2464 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !2441, atomGroup: 4, atomRank: 2)
!2465 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !2441)
!2466 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !2441)
!2467 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !2441, atomGroup: 6, atomRank: 2)
!2468 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !2441)
!2469 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !2441)
!2470 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !2441, atomGroup: 7, atomRank: 2)
!2471 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !2441)
!2472 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !2441)
!2473 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !2441, atomGroup: 9, atomRank: 2)
!2474 = !DILocation(line: 75, column: 175, scope: !2432)
!2475 = !DILocation(line: 75, column: 176, scope: !2432)
!2476 = !DILocation(line: 75, column: 171, scope: !2432, atomGroup: 8, atomRank: 2)
!2477 = !DILocation(line: 75, column: 181, scope: !2432, atomGroup: 8, atomRank: 1)
!2478 = !DILocation(line: 75, column: 197, scope: !2432)
!2479 = !DILocation(line: 75, column: 193, scope: !2432)
!2480 = !DILocation(line: 75, column: 183, scope: !2432)
!2481 = !DILocation(line: 75, column: 204, scope: !2432)
!2482 = !DILocation(line: 75, column: 209, scope: !2432)
!2483 = !DILocation(line: 75, column: 200, scope: !2432, atomGroup: 9, atomRank: 2)
!2484 = !DILocation(line: 75, column: 181, scope: !2432, atomGroup: 9, atomRank: 1)
!2485 = !DILocation(line: 75, column: 124, scope: !2403, atomGroup: 11, atomRank: 2)
!2486 = !DILocation(line: 75, column: 114, scope: !2403, atomGroup: 5, atomRank: 1)
!2487 = !DILocation(line: 75, column: 105, scope: !2404, atomGroup: 6, atomRank: 1)
!2488 = distinct !{!2488, !2489, !2490}
!2489 = !DILocation(line: 75, column: 105, scope: !2404)
!2490 = !DILocation(line: 75, column: 221, scope: !2404)
!2491 = !DILocation(line: 75, scope: !2395, atomGroup: 3, atomRank: 1)
!2492 = !DILocation(line: 75, column: 231, scope: !2395)
!2493 = !DILocation(line: 75, column: 231, scope: !2395, atomGroup: 14, atomRank: 1)
!2494 = distinct !DISubprogram(name: "Port_TerrainActive", scope: !59, file: !59, line: 77, type: !2495, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2497, keyInstructions: true)
!2495 = !DISubroutineType(types: !2496)
!2496 = !{!5}
!2497 = !{!2498}
!2498 = !DILocalVariable(name: "n", scope: !2494, file: !59, line: 77, type: !5)
!2499 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2500)
!2500 = distinct !DILocation(line: 77, column: 36, scope: !2494)
!2501 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2500, atomGroup: 1, atomRank: 3)
!2502 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2500, atomGroup: 2, atomRank: 1)
!2503 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !2500, atomGroup: 3, atomRank: 2)
!2504 = !DILocation(line: 0, scope: !440, inlinedAt: !2500)
!2505 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !2500)
!2506 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !2500)
!2507 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !2500, atomGroup: 4, atomRank: 3)
!2508 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !2500, atomGroup: 6, atomRank: 1)
!2509 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !2500)
!2510 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !2500)
!2511 = !DILocation(line: 77, column: 57, scope: !2494)
!2512 = !DILocation(line: 77, column: 48, scope: !2494, atomGroup: 2, atomRank: 2)
!2513 = !DILocation(line: 77, column: 48, scope: !2494, atomGroup: 2, atomRank: 1)
!2514 = !DILocation(line: 0, scope: !2494)
!2515 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !2516, atomGroup: 1, atomRank: 1)
!2516 = distinct !DILocation(line: 77, column: 82, scope: !2494)
!2517 = !DILocation(line: 77, column: 94, scope: !2494, atomGroup: 4, atomRank: 1)
!2518 = distinct !DISubprogram(name: "Port_TerrainEnabled", scope: !59, file: !59, line: 79, type: !2495, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2519, keyInstructions: true)
!2519 = !{!2520}
!2520 = !DILocalVariable(name: "on", scope: !2518, file: !59, line: 79, type: !5)
!2521 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2522)
!2522 = distinct !DILocation(line: 79, column: 38, scope: !2518)
!2523 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2522, atomGroup: 1, atomRank: 3)
!2524 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2522, atomGroup: 2, atomRank: 1)
!2525 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !2522, atomGroup: 3, atomRank: 2)
!2526 = !DILocation(line: 0, scope: !440, inlinedAt: !2522)
!2527 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !2522)
!2528 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !2522)
!2529 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !2522, atomGroup: 4, atomRank: 3)
!2530 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !2522, atomGroup: 6, atomRank: 1)
!2531 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !2522)
!2532 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !2522)
!2533 = !DILocation(line: 79, column: 60, scope: !2518, atomGroup: 1, atomRank: 2)
!2534 = !DILocation(line: 0, scope: !2518)
!2535 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !2536, atomGroup: 1, atomRank: 1)
!2536 = distinct !DILocation(line: 79, column: 68, scope: !2518)
!2537 = !DILocation(line: 79, column: 80, scope: !2518, atomGroup: 3, atomRank: 1)
!2538 = distinct !DISubprogram(name: "Port_TerrainRemeshBox", scope: !59, file: !59, line: 81, type: !2539, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2541, keyInstructions: true)
!2539 = !DISubroutineType(types: !2540)
!2540 = !{!5, !137, !138, !138, !2342, !137}
!2541 = !{!2542, !2543, !2544, !2545, !2546}
!2542 = !DILocalVariable(name: "s", arg: 1, scope: !2538, file: !59, line: 81, type: !137)
!2543 = !DILocalVariable(name: "v", arg: 2, scope: !2538, file: !59, line: 81, type: !138)
!2544 = !DILocalVariable(name: "b", arg: 3, scope: !2538, file: !59, line: 81, type: !138)
!2545 = !DILocalVariable(name: "cb", arg: 4, scope: !2538, file: !59, line: 81, type: !2342)
!2546 = !DILocalVariable(name: "u", arg: 5, scope: !2538, file: !59, line: 81, type: !137)
!2547 = distinct !DIAssignID()
!2548 = !DILocalVariable(name: "tile", scope: !2549, file: !96, line: 34, type: !110)
!2549 = distinct !DISubprogram(name: "TCC_Remesh", scope: !96, file: !96, line: 33, type: !2550, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2552, keyInstructions: true)
!2550 = !DISubroutineType(types: !2551)
!2551 = !{!5, !457, !25, !165, !165, !2341, !137}
!2552 = !{!2553, !2554, !2555, !2556, !2557, !2558, !2548, !2559, !2560, !2561, !2562, !2564, !2572, !2573, !2575, !2576, !2577, !2578, !2579}
!2553 = !DILocalVariable(name: "c", arg: 1, scope: !2549, file: !96, line: 33, type: !457)
!2554 = !DILocalVariable(name: "t", arg: 2, scope: !2549, file: !96, line: 33, type: !25)
!2555 = !DILocalVariable(name: "v", arg: 3, scope: !2549, file: !96, line: 33, type: !165)
!2556 = !DILocalVariable(name: "b", arg: 4, scope: !2549, file: !96, line: 33, type: !165)
!2557 = !DILocalVariable(name: "cb", arg: 5, scope: !2549, file: !96, line: 33, type: !2341)
!2558 = !DILocalVariable(name: "u", arg: 6, scope: !2549, file: !96, line: 33, type: !137)
!2559 = !DILocalVariable(name: "i", scope: !2549, file: !96, line: 34, type: !5)
!2560 = !DILocalVariable(name: "slot", scope: !2549, file: !96, line: 34, type: !5)
!2561 = !DILocalVariable(name: "oldest", scope: !2549, file: !96, line: 34, type: !84)
!2562 = !DILocalVariable(name: "e", scope: !2549, file: !96, line: 34, type: !2563)
!2563 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!2564 = !DILocalVariable(name: "build", scope: !2549, file: !96, line: 34, type: !2565)
!2565 = !DIDerivedType(tag: DW_TAG_typedef, name: "TccBuild", file: !96, line: 21, baseType: !2566)
!2566 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !96, line: 21, size: 192, elements: !2567)
!2567 = !{!2568, !2569, !2570, !2571}
!2568 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !2566, file: !96, line: 21, baseType: !71, size: 64)
!2569 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !2566, file: !96, line: 21, baseType: !84, size: 32, offset: 64)
!2570 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !2566, file: !96, line: 21, baseType: !84, size: 32, offset: 96)
!2571 = !DIDerivedType(tag: DW_TAG_member, name: "failed", scope: !2566, file: !96, line: 21, baseType: !5, size: 32, offset: 128)
!2572 = !DILocalVariable(name: "bucket", scope: !2549, file: !96, line: 39, type: !84)
!2573 = !DILocalVariable(name: "stamp", scope: !2574, file: !96, line: 46, type: !84)
!2574 = distinct !DILexicalBlock(scope: !2549, file: !96, line: 46, column: 50)
!2575 = !DILocalVariable(name: "victim", scope: !2574, file: !96, line: 46, type: !5)
!2576 = !DILocalVariable(name: "j", scope: !2574, file: !96, line: 46, type: !5)
!2577 = !DILocalVariable(name: "p", scope: !2574, file: !96, line: 46, type: !2563)
!2578 = !DILabel(scope: !2549, name: "emit", file: !96, line: 48, column: 1)
!2579 = !DILocalVariable(name: "p", scope: !2580, file: !96, line: 49, type: !165)
!2580 = distinct !DILexicalBlock(scope: !2581, file: !96, line: 49, column: 40)
!2581 = distinct !DILexicalBlock(scope: !2582, file: !96, line: 49, column: 16)
!2582 = distinct !DILexicalBlock(scope: !2583, file: !96, line: 49, column: 16)
!2583 = distinct !DILexicalBlock(scope: !2549, file: !96, line: 49, column: 5)
!2584 = !DILocation(line: 0, scope: !2549, inlinedAt: !2585)
!2585 = distinct !DILocation(line: 81, column: 105, scope: !2538)
!2586 = distinct !DIAssignID()
!2587 = !DILocation(line: 0, scope: !2538)
!2588 = !DILocation(line: 34, column: 2, scope: !2549, inlinedAt: !2585)
!2589 = !DILocation(line: 34, column: 61, scope: !2549, inlinedAt: !2585)
!2590 = !DILocation(line: 34, column: 70, scope: !2549, inlinedAt: !2585, atomGroup: 3, atomRank: 1)
!2591 = distinct !DIAssignID()
!2592 = !DILocation(line: 35, column: 6, scope: !2593, inlinedAt: !2585, atomGroup: 4, atomRank: 2)
!2593 = distinct !DILexicalBlock(scope: !2549, file: !96, line: 35, column: 5)
!2594 = !DILocation(line: 35, column: 7, scope: !2593, inlinedAt: !2585, atomGroup: 4, atomRank: 1)
!2595 = !DILocation(line: 35, column: 13, scope: !2593, inlinedAt: !2585)
!2596 = !DILocation(line: 35, column: 10, scope: !2593, inlinedAt: !2585, atomGroup: 5, atomRank: 2)
!2597 = !DILocation(line: 35, column: 20, scope: !2593, inlinedAt: !2585, atomGroup: 5, atomRank: 1)
!2598 = !DILocation(line: 35, column: 26, scope: !2593, inlinedAt: !2585)
!2599 = !DILocation(line: 35, column: 23, scope: !2593, inlinedAt: !2585, atomGroup: 6, atomRank: 2)
!2600 = !DILocation(line: 35, column: 20, scope: !2593, inlinedAt: !2585, atomGroup: 6, atomRank: 1)
!2601 = !DILocation(line: 36, column: 6, scope: !2602, inlinedAt: !2585, atomGroup: 8, atomRank: 2)
!2602 = distinct !DILexicalBlock(scope: !2549, file: !96, line: 36, column: 5)
!2603 = !DILocation(line: 36, column: 5, scope: !2602, inlinedAt: !2585, atomGroup: 8, atomRank: 1)
!2604 = !DILocation(line: 0, scope: !2338, inlinedAt: !2605)
!2605 = distinct !DILocation(line: 36, column: 15, scope: !2602, inlinedAt: !2585)
!2606 = !DILocation(line: 273, column: 80, scope: !2338, inlinedAt: !2605, atomGroup: 1, atomRank: 2)
!2607 = !DILocation(line: 36, column: 8, scope: !2602, inlinedAt: !2585, atomGroup: 9, atomRank: 1)
!2608 = !DILocation(line: 37, column: 9, scope: !2609, inlinedAt: !2585)
!2609 = distinct !DILexicalBlock(scope: !2549, file: !96, line: 37, column: 5)
!2610 = !DILocation(line: 37, column: 6, scope: !2609, inlinedAt: !2585, atomGroup: 10, atomRank: 2)
!2611 = !DILocation(line: 37, column: 14, scope: !2609, inlinedAt: !2585, atomGroup: 10, atomRank: 1)
!2612 = !DILocation(line: 37, column: 16, scope: !2609, inlinedAt: !2585)
!2613 = !DILocation(line: 37, column: 16, scope: !2609, inlinedAt: !2585, atomGroup: 11, atomRank: 2)
!2614 = !DILocation(line: 37, column: 14, scope: !2609, inlinedAt: !2585, atomGroup: 11, atomRank: 1)
!2615 = !DILocation(line: 22, column: 41, scope: !453, inlinedAt: !2616)
!2616 = distinct !DILocation(line: 37, column: 48, scope: !2617, inlinedAt: !2585)
!2617 = distinct !DILexicalBlock(scope: !2609, file: !96, line: 37, column: 47)
!2618 = !DILocation(line: 0, scope: !454, inlinedAt: !2616)
!2619 = !DILocation(line: 22, column: 65, scope: !464, inlinedAt: !2616)
!2620 = !DILocation(line: 22, column: 73, scope: !464, inlinedAt: !2616)
!2621 = !DILocation(line: 22, column: 60, scope: !464, inlinedAt: !2616)
!2622 = !DILocation(line: 22, column: 57, scope: !464, inlinedAt: !2616, atomGroup: 4, atomRank: 2)
!2623 = !DILocation(line: 22, column: 50, scope: !464, inlinedAt: !2616, atomGroup: 2, atomRank: 1)
!2624 = !DILocation(line: 22, column: 41, scope: !453, inlinedAt: !2616, atomGroup: 3, atomRank: 1)
!2625 = distinct !{!2625, !2615, !2626}
!2626 = !DILocation(line: 22, column: 74, scope: !453, inlinedAt: !2616)
!2627 = !DILocation(line: 22, column: 76, scope: !454, inlinedAt: !2616)
!2628 = !DILocation(line: 37, column: 70, scope: !2617, inlinedAt: !2585, atomGroup: 12, atomRank: 1)
!2629 = !DILocation(line: 37, column: 81, scope: !2617, inlinedAt: !2585, atomGroup: 13, atomRank: 1)
!2630 = !DILocation(line: 37, column: 84, scope: !2617, inlinedAt: !2585)
!2631 = !DILocation(line: 38, column: 17, scope: !2549, inlinedAt: !2585)
!2632 = !DILocation(line: 38, column: 21, scope: !2549, inlinedAt: !2585)
!2633 = !DILocation(line: 38, column: 10, scope: !2549, inlinedAt: !2585)
!2634 = !DILocation(line: 38, column: 36, scope: !2549, inlinedAt: !2585, atomGroup: 14, atomRank: 2)
!2635 = !DILocation(line: 38, column: 9, scope: !2549, inlinedAt: !2585, atomGroup: 14, atomRank: 1)
!2636 = distinct !DIAssignID()
!2637 = !DILocation(line: 38, column: 66, scope: !2549, inlinedAt: !2585)
!2638 = !DILocation(line: 38, column: 70, scope: !2549, inlinedAt: !2585)
!2639 = !DILocation(line: 38, column: 59, scope: !2549, inlinedAt: !2585)
!2640 = !DILocation(line: 38, column: 85, scope: !2549, inlinedAt: !2585, atomGroup: 15, atomRank: 2)
!2641 = !DILocation(line: 38, column: 51, scope: !2549, inlinedAt: !2585)
!2642 = !DILocation(line: 38, column: 58, scope: !2549, inlinedAt: !2585, atomGroup: 15, atomRank: 1)
!2643 = distinct !DIAssignID()
!2644 = !DILocation(line: 38, column: 116, scope: !2549, inlinedAt: !2585)
!2645 = !DILocation(line: 38, column: 120, scope: !2549, inlinedAt: !2585)
!2646 = !DILocation(line: 38, column: 109, scope: !2549, inlinedAt: !2585)
!2647 = !DILocation(line: 38, column: 135, scope: !2549, inlinedAt: !2585)
!2648 = !DILocation(line: 38, column: 138, scope: !2549, inlinedAt: !2585, atomGroup: 16, atomRank: 2)
!2649 = !DILocation(line: 38, column: 100, scope: !2549, inlinedAt: !2585)
!2650 = !DILocation(line: 38, column: 107, scope: !2549, inlinedAt: !2585, atomGroup: 16, atomRank: 1)
!2651 = distinct !DIAssignID()
!2652 = !DILocation(line: 38, column: 169, scope: !2549, inlinedAt: !2585)
!2653 = !DILocation(line: 38, column: 173, scope: !2549, inlinedAt: !2585)
!2654 = !DILocation(line: 38, column: 162, scope: !2549, inlinedAt: !2585)
!2655 = !DILocation(line: 38, column: 188, scope: !2549, inlinedAt: !2585)
!2656 = !DILocation(line: 38, column: 191, scope: !2549, inlinedAt: !2585, atomGroup: 17, atomRank: 2)
!2657 = !DILocation(line: 38, column: 153, scope: !2549, inlinedAt: !2585)
!2658 = !DILocation(line: 38, column: 160, scope: !2549, inlinedAt: !2585, atomGroup: 17, atomRank: 1)
!2659 = distinct !DIAssignID()
!2660 = !DILocalVariable(name: "tri", arg: 1, scope: !2661, file: !96, line: 27, type: !138)
!2661 = distinct !DISubprogram(name: "tcc_key", scope: !96, file: !96, line: 27, type: !2662, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2664, keyInstructions: true)
!2662 = !DISubroutineType(types: !2663)
!2663 = !{!84, !138, !138}
!2664 = !{!2660, !2665, !2666, !2669, !2670}
!2665 = !DILocalVariable(name: "box", arg: 2, scope: !2661, file: !96, line: 27, type: !138)
!2666 = !DILocalVariable(name: "p", scope: !2661, file: !96, line: 28, type: !2667)
!2667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2668, size: 64)
!2668 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !87)
!2669 = !DILocalVariable(name: "h", scope: !2661, file: !96, line: 28, type: !84)
!2670 = !DILocalVariable(name: "i", scope: !2661, file: !96, line: 28, type: !5)
!2671 = !DILocation(line: 0, scope: !2661, inlinedAt: !2672)
!2672 = distinct !DILocation(line: 39, column: 18, scope: !2549, inlinedAt: !2585)
!2673 = !DILocation(line: 29, column: 2, scope: !2674, inlinedAt: !2672, atomGroup: 1360, atomRank: 1)
!2674 = distinct !DILexicalBlock(scope: !2661, file: !96, line: 29, column: 2)
!2675 = !DILocation(line: 29, column: 25, scope: !2676, inlinedAt: !2672)
!2676 = distinct !DILexicalBlock(scope: !2674, file: !96, line: 29, column: 2)
!2677 = !DILocation(line: 29, column: 24, scope: !2676, inlinedAt: !2672)
!2678 = !DILocation(line: 29, column: 30, scope: !2676, inlinedAt: !2672, atomGroup: 6, atomRank: 2)
!2679 = !DILocation(line: 29, column: 30, scope: !2676, inlinedAt: !2672, atomGroup: 1489, atomRank: 2)
!2680 = !DILocation(line: 29, column: 30, scope: !2676, inlinedAt: !2672, atomGroup: 1493, atomRank: 2)
!2681 = !DILocation(line: 29, column: 30, scope: !2676, inlinedAt: !2672, atomGroup: 1497, atomRank: 2)
!2682 = !DILocation(line: 29, column: 30, scope: !2676, inlinedAt: !2672, atomGroup: 1501, atomRank: 2)
!2683 = !DILocation(line: 29, column: 30, scope: !2676, inlinedAt: !2672, atomGroup: 1505, atomRank: 2)
!2684 = !DILocation(line: 29, column: 17, scope: !2676, inlinedAt: !2672, atomGroup: 1506, atomRank: 2)
!2685 = !DILocation(line: 29, column: 11, scope: !2676, inlinedAt: !2672, atomGroup: 1507, atomRank: 1)
!2686 = !DILocation(line: 29, column: 2, scope: !2674, inlinedAt: !2672, atomGroup: 1508, atomRank: 1)
!2687 = distinct !{!2687, !2688, !2689}
!2688 = !DILocation(line: 29, column: 2, scope: !2674, inlinedAt: !2672)
!2689 = !DILocation(line: 29, column: 31, scope: !2674, inlinedAt: !2672)
!2690 = !DILocation(line: 30, column: 24, scope: !2691, inlinedAt: !2672)
!2691 = distinct !DILexicalBlock(scope: !2692, file: !96, line: 30, column: 2)
!2692 = distinct !DILexicalBlock(scope: !2661, file: !96, line: 30, column: 2)
!2693 = !DILocation(line: 30, column: 23, scope: !2691, inlinedAt: !2672)
!2694 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 13, atomRank: 2)
!2695 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1363, atomRank: 2)
!2696 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1367, atomRank: 2)
!2697 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1371, atomRank: 2)
!2698 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1375, atomRank: 2)
!2699 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1379, atomRank: 2)
!2700 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1383, atomRank: 2)
!2701 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1387, atomRank: 2)
!2702 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1391, atomRank: 2)
!2703 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1395, atomRank: 2)
!2704 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1399, atomRank: 2)
!2705 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1403, atomRank: 2)
!2706 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1407, atomRank: 2)
!2707 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1411, atomRank: 2)
!2708 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1415, atomRank: 2)
!2709 = !DILocation(line: 30, column: 29, scope: !2691, inlinedAt: !2672, atomGroup: 1419, atomRank: 2)
!2710 = !DILocation(line: 31, column: 14, scope: !2661, inlinedAt: !2672)
!2711 = !DILocation(line: 31, column: 11, scope: !2661, inlinedAt: !2672)
!2712 = !DILocation(line: 40, column: 2, scope: !2713, inlinedAt: !2585, atomGroup: 1426, atomRank: 1)
!2713 = distinct !DILexicalBlock(scope: !2549, file: !96, line: 40, column: 2)
!2714 = !DILocation(line: 41, column: 8, scope: !2715, inlinedAt: !2585, atomGroup: 22, atomRank: 2)
!2715 = distinct !DILexicalBlock(scope: !2716, file: !96, line: 40, column: 40)
!2716 = distinct !DILexicalBlock(scope: !2713, file: !96, line: 40, column: 2)
!2717 = !DILocation(line: 41, column: 17, scope: !2718, inlinedAt: !2585)
!2718 = distinct !DILexicalBlock(scope: !2715, file: !96, line: 41, column: 14)
!2719 = !DILocation(line: 41, column: 14, scope: !2718, inlinedAt: !2585, atomGroup: 23, atomRank: 2)
!2720 = !DILocation(line: 41, column: 21, scope: !2718, inlinedAt: !2585, atomGroup: 23, atomRank: 1)
!2721 = !DILocation(line: 41, column: 24, scope: !2718, inlinedAt: !2585)
!2722 = !DILocation(line: 41, column: 24, scope: !2718, inlinedAt: !2585, atomGroup: 24, atomRank: 2)
!2723 = !DILocation(line: 41, column: 46, scope: !2718, inlinedAt: !2585, atomGroup: 24, atomRank: 1)
!2724 = !DILocation(line: 41, column: 59, scope: !2718, inlinedAt: !2585)
!2725 = !DILocation(line: 41, column: 49, scope: !2718, inlinedAt: !2585)
!2726 = !DILocation(line: 41, column: 49, scope: !2718, inlinedAt: !2585, atomGroup: 25, atomRank: 2)
!2727 = !DILocation(line: 41, column: 46, scope: !2718, inlinedAt: !2585, atomGroup: 25, atomRank: 1)
!2728 = !DILocation(line: 41, column: 80, scope: !2729, inlinedAt: !2585)
!2729 = distinct !DILexicalBlock(scope: !2718, file: !96, line: 41, column: 72)
!2730 = !DILocation(line: 41, column: 80, scope: !2729, inlinedAt: !2585, atomGroup: 26, atomRank: 2)
!2731 = !DILocation(line: 41, column: 80, scope: !2729, inlinedAt: !2585, atomGroup: 26, atomRank: 1)
!2732 = !DILocation(line: 41, column: 92, scope: !2729, inlinedAt: !2585)
!2733 = !DILocation(line: 41, column: 92, scope: !2729, inlinedAt: !2585, atomGroup: 27, atomRank: 2)
!2734 = !DILocation(line: 41, column: 92, scope: !2729, inlinedAt: !2585, atomGroup: 28, atomRank: 1)
!2735 = !DILocation(line: 41, column: 86, scope: !2729, inlinedAt: !2585)
!2736 = !DILocation(line: 41, column: 91, scope: !2729, inlinedAt: !2585, atomGroup: 27, atomRank: 1)
!2737 = !DILocation(line: 49, column: 8, scope: !2583, inlinedAt: !2585)
!2738 = !DILocation(line: 41, column: 103, scope: !2729, inlinedAt: !2585, atomGroup: 29, atomRank: 1)
!2739 = !DILocation(line: 42, column: 9, scope: !2740, inlinedAt: !2585)
!2740 = distinct !DILexicalBlock(scope: !2715, file: !96, line: 42, column: 5)
!2741 = !DILocation(line: 42, column: 6, scope: !2740, inlinedAt: !2585, atomGroup: 30, atomRank: 2)
!2742 = !DILocation(line: 42, column: 5, scope: !2740, inlinedAt: !2585, atomGroup: 30, atomRank: 1)
!2743 = !DILocation(line: 42, column: 51, scope: !2744, inlinedAt: !2585)
!2744 = distinct !DILexicalBlock(scope: !2740, file: !96, line: 42, column: 40)
!2745 = !DILocation(line: 42, column: 56, scope: !2744, inlinedAt: !2585, atomGroup: 34, atomRank: 2)
!2746 = !DILocation(line: 42, column: 46, scope: !2744, inlinedAt: !2585, atomGroup: 34, atomRank: 1)
!2747 = !DILocation(line: 40, column: 37, scope: !2716, inlinedAt: !2585, atomGroup: 37, atomRank: 2)
!2748 = !DILocation(line: 41, column: 8, scope: !2715, inlinedAt: !2585, atomGroup: 1433, atomRank: 2)
!2749 = !DILocation(line: 41, column: 14, scope: !2718, inlinedAt: !2585, atomGroup: 1434, atomRank: 2)
!2750 = !DILocation(line: 41, column: 21, scope: !2718, inlinedAt: !2585, atomGroup: 1434, atomRank: 1)
!2751 = !DILocation(line: 41, column: 24, scope: !2718, inlinedAt: !2585, atomGroup: 1435, atomRank: 2)
!2752 = !DILocation(line: 41, column: 46, scope: !2718, inlinedAt: !2585, atomGroup: 1435, atomRank: 1)
!2753 = !DILocation(line: 41, column: 49, scope: !2718, inlinedAt: !2585, atomGroup: 1436, atomRank: 2)
!2754 = !DILocation(line: 41, column: 46, scope: !2718, inlinedAt: !2585, atomGroup: 1436, atomRank: 1)
!2755 = !DILocation(line: 42, column: 6, scope: !2740, inlinedAt: !2585, atomGroup: 1437, atomRank: 2)
!2756 = !DILocation(line: 42, column: 5, scope: !2740, inlinedAt: !2585, atomGroup: 1437, atomRank: 1)
!2757 = !DILocation(line: 42, column: 40, scope: !2744, inlinedAt: !2585, atomGroup: 1438, atomRank: 2)
!2758 = !DILocation(line: 42, column: 46, scope: !2744, inlinedAt: !2585, atomGroup: 1438, atomRank: 1)
!2759 = !DILocation(line: 42, column: 56, scope: !2744, inlinedAt: !2585, atomGroup: 1439, atomRank: 2)
!2760 = !DILocation(line: 42, column: 46, scope: !2744, inlinedAt: !2585, atomGroup: 1439, atomRank: 1)
!2761 = !DILocation(line: 40, column: 37, scope: !2716, inlinedAt: !2585, atomGroup: 1440, atomRank: 2)
!2762 = !DILocation(line: 41, column: 8, scope: !2715, inlinedAt: !2585, atomGroup: 1443, atomRank: 2)
!2763 = !DILocation(line: 41, column: 14, scope: !2718, inlinedAt: !2585, atomGroup: 1444, atomRank: 2)
!2764 = !DILocation(line: 41, column: 21, scope: !2718, inlinedAt: !2585, atomGroup: 1444, atomRank: 1)
!2765 = !DILocation(line: 41, column: 24, scope: !2718, inlinedAt: !2585, atomGroup: 1445, atomRank: 2)
!2766 = !DILocation(line: 41, column: 46, scope: !2718, inlinedAt: !2585, atomGroup: 1445, atomRank: 1)
!2767 = !DILocation(line: 41, column: 49, scope: !2718, inlinedAt: !2585, atomGroup: 1446, atomRank: 2)
!2768 = !DILocation(line: 41, column: 46, scope: !2718, inlinedAt: !2585, atomGroup: 1446, atomRank: 1)
!2769 = !DILocation(line: 42, column: 6, scope: !2740, inlinedAt: !2585, atomGroup: 1447, atomRank: 2)
!2770 = !DILocation(line: 42, column: 5, scope: !2740, inlinedAt: !2585, atomGroup: 1447, atomRank: 1)
!2771 = !DILocation(line: 42, column: 40, scope: !2744, inlinedAt: !2585, atomGroup: 1448, atomRank: 2)
!2772 = !DILocation(line: 42, column: 46, scope: !2744, inlinedAt: !2585, atomGroup: 1448, atomRank: 1)
!2773 = !DILocation(line: 42, column: 56, scope: !2744, inlinedAt: !2585, atomGroup: 1449, atomRank: 2)
!2774 = !DILocation(line: 42, column: 46, scope: !2744, inlinedAt: !2585, atomGroup: 1449, atomRank: 1)
!2775 = !DILocation(line: 40, column: 37, scope: !2716, inlinedAt: !2585, atomGroup: 1450, atomRank: 2)
!2776 = !DILocation(line: 41, column: 8, scope: !2715, inlinedAt: !2585, atomGroup: 1453, atomRank: 2)
!2777 = !DILocation(line: 41, column: 14, scope: !2718, inlinedAt: !2585, atomGroup: 1454, atomRank: 2)
!2778 = !DILocation(line: 41, column: 21, scope: !2718, inlinedAt: !2585, atomGroup: 1454, atomRank: 1)
!2779 = !DILocation(line: 41, column: 24, scope: !2718, inlinedAt: !2585, atomGroup: 1455, atomRank: 2)
!2780 = !DILocation(line: 41, column: 46, scope: !2718, inlinedAt: !2585, atomGroup: 1455, atomRank: 1)
!2781 = !DILocation(line: 41, column: 49, scope: !2718, inlinedAt: !2585, atomGroup: 1456, atomRank: 2)
!2782 = !DILocation(line: 41, column: 46, scope: !2718, inlinedAt: !2585, atomGroup: 1456, atomRank: 1)
!2783 = !DILocation(line: 42, column: 6, scope: !2740, inlinedAt: !2585, atomGroup: 1457, atomRank: 2)
!2784 = !DILocation(line: 42, column: 5, scope: !2740, inlinedAt: !2585, atomGroup: 1457, atomRank: 1)
!2785 = !DILocation(line: 42, column: 40, scope: !2744, inlinedAt: !2585, atomGroup: 1458, atomRank: 2)
!2786 = !DILocation(line: 42, column: 46, scope: !2744, inlinedAt: !2585, atomGroup: 1458, atomRank: 1)
!2787 = !DILocation(line: 42, column: 56, scope: !2744, inlinedAt: !2585, atomGroup: 1459, atomRank: 2)
!2788 = !DILocation(line: 42, column: 46, scope: !2744, inlinedAt: !2585, atomGroup: 1459, atomRank: 1)
!2789 = !DILocation(line: 43, column: 11, scope: !2549, inlinedAt: !2585)
!2790 = !DILocation(line: 43, column: 11, scope: !2549, inlinedAt: !2585, atomGroup: 39, atomRank: 2)
!2791 = !DILocation(line: 43, column: 11, scope: !2549, inlinedAt: !2585, atomGroup: 39, atomRank: 1)
!2792 = !DILocalVariable(name: "t", arg: 1, scope: !2793, file: !8, line: 272, type: !25)
!2793 = distinct !DISubprogram(name: "TD_RemeshBox", scope: !8, file: !8, line: 272, type: !2794, scopeLine: 272, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2796, keyInstructions: true)
!2794 = !DISubroutineType(types: !2795)
!2795 = !{!5, !25, !165, !165, !2341, !137}
!2796 = !{!2792, !2797, !2798, !2799, !2800}
!2797 = !DILocalVariable(name: "v", arg: 2, scope: !2793, file: !8, line: 272, type: !165)
!2798 = !DILocalVariable(name: "box", arg: 3, scope: !2793, file: !8, line: 272, type: !165)
!2799 = !DILocalVariable(name: "cb", arg: 4, scope: !2793, file: !8, line: 272, type: !2341)
!2800 = !DILocalVariable(name: "user", arg: 5, scope: !2793, file: !8, line: 272, type: !137)
!2801 = !DILocation(line: 0, scope: !2793, inlinedAt: !2802)
!2802 = distinct !DILocation(line: 43, column: 16, scope: !2549, inlinedAt: !2585)
!2803 = !DILocation(line: 272, column: 99, scope: !2793, inlinedAt: !2802, atomGroup: 1, atomRank: 2)
!2804 = !DILocation(line: 44, column: 11, scope: !2805, inlinedAt: !2585)
!2805 = distinct !DILexicalBlock(scope: !2549, file: !96, line: 44, column: 5)
!2806 = !DILocation(line: 44, column: 5, scope: !2805, inlinedAt: !2585, atomGroup: 41, atomRank: 2)
!2807 = !DILocation(line: 44, column: 5, scope: !2805, inlinedAt: !2585, atomGroup: 41, atomRank: 1)
!2808 = !DILocation(line: 44, column: 30, scope: !2809, inlinedAt: !2585)
!2809 = distinct !DILexicalBlock(scope: !2805, file: !96, line: 44, column: 18)
!2810 = !DILocation(line: 44, column: 19, scope: !2809, inlinedAt: !2585)
!2811 = !DILocation(line: 0, scope: !2793, inlinedAt: !2812)
!2812 = distinct !DILocation(line: 44, column: 40, scope: !2809, inlinedAt: !2585)
!2813 = !DILocation(line: 272, column: 99, scope: !2793, inlinedAt: !2812, atomGroup: 1, atomRank: 2)
!2814 = !DILocation(line: 44, column: 33, scope: !2809, inlinedAt: !2585, atomGroup: 42, atomRank: 1)
!2815 = !DILocation(line: 45, column: 8, scope: !2549, inlinedAt: !2585)
!2816 = !DILocation(line: 45, column: 8, scope: !2549, inlinedAt: !2585, atomGroup: 43, atomRank: 2)
!2817 = !DILocation(line: 45, column: 27, scope: !2549, inlinedAt: !2585)
!2818 = !DILocation(line: 45, column: 22, scope: !2549, inlinedAt: !2585)
!2819 = !DILocation(line: 45, column: 22, scope: !2549, inlinedAt: !2585, atomGroup: 44, atomRank: 2)
!2820 = !DILocation(line: 45, column: 22, scope: !2549, inlinedAt: !2585, atomGroup: 44, atomRank: 1)
!2821 = !DILocation(line: 45, column: 41, scope: !2549, inlinedAt: !2585)
!2822 = !DILocation(line: 45, column: 33, scope: !2549, inlinedAt: !2585)
!2823 = !DILocation(line: 45, column: 44, scope: !2549, inlinedAt: !2585)
!2824 = !DILocation(line: 46, column: 11, scope: !2549, inlinedAt: !2585)
!2825 = !DILocation(line: 46, column: 23, scope: !2549, inlinedAt: !2585)
!2826 = !DILocation(line: 46, column: 26, scope: !2549, inlinedAt: !2585)
!2827 = !DILocation(line: 46, column: 16, scope: !2549, inlinedAt: !2585)
!2828 = !DILocation(line: 46, column: 31, scope: !2549, inlinedAt: !2585, atomGroup: 1429, atomRank: 1)
!2829 = !DILocation(line: 46, column: 2, scope: !2549, inlinedAt: !2585, atomGroup: 1430, atomRank: 1)
!2830 = !DILocation(line: 0, scope: !2574, inlinedAt: !2585)
!2831 = !DILocation(line: 46, column: 86, scope: !2832, inlinedAt: !2585, atomGroup: 1428, atomRank: 1)
!2832 = distinct !DILexicalBlock(scope: !2574, file: !96, line: 46, column: 86)
!2833 = !DILocation(line: 46, column: 108, scope: !2834, inlinedAt: !2585)
!2834 = distinct !DILexicalBlock(scope: !2835, file: !96, line: 46, column: 108)
!2835 = distinct !DILexicalBlock(scope: !2832, file: !96, line: 46, column: 86)
!2836 = !DILocation(line: 46, column: 116, scope: !2834, inlinedAt: !2585)
!2837 = !DILocation(line: 46, column: 108, scope: !2834, inlinedAt: !2585, atomGroup: 52, atomRank: 2)
!2838 = !DILocation(line: 46, column: 120, scope: !2834, inlinedAt: !2585, atomGroup: 52, atomRank: 1)
!2839 = !DILocation(line: 46, column: 130, scope: !2834, inlinedAt: !2585)
!2840 = !DILocation(line: 46, column: 135, scope: !2834, inlinedAt: !2585, atomGroup: 53, atomRank: 2)
!2841 = !DILocation(line: 46, column: 120, scope: !2834, inlinedAt: !2585, atomGroup: 53, atomRank: 1)
!2842 = !DILocation(line: 46, scope: !2574, inlinedAt: !2585, atomGroup: 47, atomRank: 1)
!2843 = !DILocation(line: 46, scope: !2574, inlinedAt: !2585, atomGroup: 48, atomRank: 1)
!2844 = !DILocation(line: 46, column: 102, scope: !2835, inlinedAt: !2585, atomGroup: 56, atomRank: 2)
!2845 = !DILocation(line: 46, column: 108, scope: !2834, inlinedAt: !2585, atomGroup: 1509, atomRank: 2)
!2846 = !DILocation(line: 46, column: 120, scope: !2834, inlinedAt: !2585, atomGroup: 1509, atomRank: 1)
!2847 = !DILocation(line: 46, column: 135, scope: !2834, inlinedAt: !2585, atomGroup: 1510, atomRank: 2)
!2848 = !DILocation(line: 46, column: 120, scope: !2834, inlinedAt: !2585, atomGroup: 1510, atomRank: 1)
!2849 = !DILocation(line: 46, scope: !2574, inlinedAt: !2585, atomGroup: 1511, atomRank: 1)
!2850 = !DILocation(line: 46, scope: !2574, inlinedAt: !2585, atomGroup: 1512, atomRank: 1)
!2851 = !DILocation(line: 46, column: 102, scope: !2835, inlinedAt: !2585, atomGroup: 1513, atomRank: 2)
!2852 = !DILocation(line: 46, column: 95, scope: !2835, inlinedAt: !2585, atomGroup: 1514, atomRank: 1)
!2853 = !DILocation(line: 46, column: 86, scope: !2832, inlinedAt: !2585, atomGroup: 1515, atomRank: 1)
!2854 = distinct !{!2854, !2855, !2856}
!2855 = !DILocation(line: 46, column: 86, scope: !2832, inlinedAt: !2585)
!2856 = !DILocation(line: 46, column: 172, scope: !2832, inlinedAt: !2585)
!2857 = !DILocation(line: 46, column: 182, scope: !2858, inlinedAt: !2585, atomGroup: 58, atomRank: 2)
!2858 = distinct !DILexicalBlock(scope: !2574, file: !96, line: 46, column: 176)
!2859 = !DILocation(line: 46, column: 182, scope: !2858, inlinedAt: !2585, atomGroup: 58, atomRank: 1)
!2860 = !DILocation(line: 46, column: 206, scope: !2574, inlinedAt: !2585)
!2861 = !DILocation(line: 46, column: 206, scope: !2574, inlinedAt: !2585, atomGroup: 60, atomRank: 2)
!2862 = !DILocation(line: 46, column: 227, scope: !2574, inlinedAt: !2585)
!2863 = !DILocation(line: 46, column: 222, scope: !2574, inlinedAt: !2585, atomGroup: 61, atomRank: 2)
!2864 = !DILocation(line: 46, column: 222, scope: !2574, inlinedAt: !2585, atomGroup: 61, atomRank: 1)
!2865 = !DILocation(line: 46, column: 241, scope: !2574, inlinedAt: !2585)
!2866 = !DILocation(line: 46, column: 233, scope: !2574, inlinedAt: !2585)
!2867 = !DILocation(line: 46, column: 244, scope: !2574, inlinedAt: !2585)
!2868 = !DILocation(line: 46, column: 31, scope: !2549, inlinedAt: !2585, atomGroup: 45, atomRank: 1)
!2869 = !DILocation(line: 46, column: 2, scope: !2549, inlinedAt: !2585, atomGroup: 46, atomRank: 1)
!2870 = !DILocation(line: 47, column: 2, scope: !2549, inlinedAt: !2585)
!2871 = !DILocation(line: 47, column: 35, scope: !2549, inlinedAt: !2585)
!2872 = !DILocation(line: 47, column: 25, scope: !2549, inlinedAt: !2585)
!2873 = !DILocation(line: 47, column: 59, scope: !2549, inlinedAt: !2585, atomGroup: 62, atomRank: 2)
!2874 = !DILocation(line: 47, column: 52, scope: !2549, inlinedAt: !2585, atomGroup: 62, atomRank: 1)
!2875 = !DILocation(line: 47, column: 72, scope: !2549, inlinedAt: !2585)
!2876 = !DILocation(line: 47, column: 72, scope: !2549, inlinedAt: !2585, atomGroup: 63, atomRank: 2)
!2877 = !DILocation(line: 47, column: 64, scope: !2549, inlinedAt: !2585)
!2878 = !DILocation(line: 47, column: 65, scope: !2549, inlinedAt: !2585, atomGroup: 63, atomRank: 1)
!2879 = !DILocation(line: 47, column: 89, scope: !2549, inlinedAt: !2585)
!2880 = !DILocation(line: 47, column: 92, scope: !2549, inlinedAt: !2585, atomGroup: 64, atomRank: 2)
!2881 = !DILocation(line: 47, column: 82, scope: !2549, inlinedAt: !2585, atomGroup: 64, atomRank: 1)
!2882 = !DILocation(line: 47, column: 101, scope: !2549, inlinedAt: !2585)
!2883 = !DILocation(line: 47, column: 108, scope: !2549, inlinedAt: !2585, atomGroup: 65, atomRank: 1)
!2884 = !DILocation(line: 47, column: 114, scope: !2549, inlinedAt: !2585)
!2885 = !DILocation(line: 47, column: 118, scope: !2549, inlinedAt: !2585, atomGroup: 66, atomRank: 1)
!2886 = !DILocation(line: 47, column: 130, scope: !2549, inlinedAt: !2585)
!2887 = !DILocation(line: 47, column: 130, scope: !2549, inlinedAt: !2585, atomGroup: 67, atomRank: 2)
!2888 = !DILocation(line: 47, column: 130, scope: !2549, inlinedAt: !2585, atomGroup: 68, atomRank: 1)
!2889 = !DILocation(line: 47, column: 124, scope: !2549, inlinedAt: !2585)
!2890 = !DILocation(line: 47, column: 129, scope: !2549, inlinedAt: !2585, atomGroup: 67, atomRank: 1)
!2891 = !DILocation(line: 47, column: 149, scope: !2549, inlinedAt: !2585)
!2892 = !DILocation(line: 47, column: 149, scope: !2549, inlinedAt: !2585, atomGroup: 69, atomRank: 2)
!2893 = !DILocation(line: 47, column: 149, scope: !2549, inlinedAt: !2585, atomGroup: 69, atomRank: 1)
!2894 = !DILocation(line: 47, column: 141, scope: !2549, inlinedAt: !2585)
!2895 = !DILocation(line: 48, column: 1, scope: !2549, inlinedAt: !2585)
!2896 = !DILocation(line: 49, column: 5, scope: !2583, inlinedAt: !2585, atomGroup: 70, atomRank: 2)
!2897 = !DILocation(line: 49, column: 5, scope: !2583, inlinedAt: !2585, atomGroup: 70, atomRank: 1)
!2898 = !DILocation(line: 49, column: 34, scope: !2581, inlinedAt: !2585)
!2899 = !DILocation(line: 49, column: 25, scope: !2581, inlinedAt: !2585, atomGroup: 1431, atomRank: 1)
!2900 = !DILocation(line: 49, column: 16, scope: !2582, inlinedAt: !2585, atomGroup: 1432, atomRank: 1)
!2901 = !DILocation(line: 49, column: 58, scope: !2580, inlinedAt: !2585)
!2902 = !DILocation(line: 49, column: 59, scope: !2580, inlinedAt: !2585, atomGroup: 74, atomRank: 2)
!2903 = !DILocation(line: 0, scope: !2580, inlinedAt: !2585)
!2904 = !DILocalVariable(name: "v", arg: 1, scope: !2905, file: !96, line: 24, type: !165)
!2905 = distinct !DISubprogram(name: "tcc_box_hit", scope: !96, file: !96, line: 24, type: !379, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2906, keyInstructions: true)
!2906 = !{!2904, !2907}
!2907 = !DILocalVariable(name: "b", arg: 2, scope: !2905, file: !96, line: 24, type: !165)
!2908 = !DILocation(line: 0, scope: !2905, inlinedAt: !2909)
!2909 = distinct !DILocation(line: 49, column: 68, scope: !2910, inlinedAt: !2585)
!2910 = distinct !DILexicalBlock(scope: !2580, file: !96, line: 49, column: 68)
!2911 = !DILocation(line: 24, column: 67, scope: !2905, inlinedAt: !2909)
!2912 = !DILocation(line: 24, column: 79, scope: !2905, inlinedAt: !2909)
!2913 = !DILocation(line: 24, column: 85, scope: !2905, inlinedAt: !2909)
!2914 = !DILocation(line: 0, scope: !215, inlinedAt: !2915)
!2915 = distinct !DILocation(line: 24, column: 72, scope: !2905, inlinedAt: !2909)
!2916 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !2915, atomGroup: 2, atomRank: 2)
!2917 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !2915, atomGroup: 2, atomRank: 1)
!2918 = !DILocation(line: 0, scope: !215, inlinedAt: !2919)
!2919 = distinct !DILocation(line: 24, column: 60, scope: !2905, inlinedAt: !2909)
!2920 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !2919, atomGroup: 2, atomRank: 2)
!2921 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !2919, atomGroup: 2, atomRank: 1)
!2922 = !DILocation(line: 24, column: 94, scope: !2905, inlinedAt: !2909)
!2923 = !DILocation(line: 24, column: 92, scope: !2905, inlinedAt: !2909, atomGroup: 2, atomRank: 2)
!2924 = !DILocation(line: 24, column: 98, scope: !2905, inlinedAt: !2909, atomGroup: 2, atomRank: 1)
!2925 = !DILocation(line: 0, scope: !229, inlinedAt: !2926)
!2926 = distinct !DILocation(line: 24, column: 112, scope: !2905, inlinedAt: !2909)
!2927 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !2926, atomGroup: 2, atomRank: 2)
!2928 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !2926, atomGroup: 2, atomRank: 1)
!2929 = !DILocation(line: 0, scope: !229, inlinedAt: !2930)
!2930 = distinct !DILocation(line: 24, column: 100, scope: !2905, inlinedAt: !2909)
!2931 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !2930, atomGroup: 2, atomRank: 2)
!2932 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !2930, atomGroup: 2, atomRank: 1)
!2933 = !DILocation(line: 24, column: 134, scope: !2905, inlinedAt: !2909)
!2934 = !DILocation(line: 24, column: 132, scope: !2905, inlinedAt: !2909, atomGroup: 3, atomRank: 2)
!2935 = !DILocation(line: 24, column: 138, scope: !2905, inlinedAt: !2909, atomGroup: 3, atomRank: 1)
!2936 = !DILocation(line: 24, column: 147, scope: !2905, inlinedAt: !2909)
!2937 = !DILocation(line: 24, column: 159, scope: !2905, inlinedAt: !2909)
!2938 = !DILocation(line: 24, column: 165, scope: !2905, inlinedAt: !2909)
!2939 = !DILocation(line: 0, scope: !215, inlinedAt: !2940)
!2940 = distinct !DILocation(line: 24, column: 152, scope: !2905, inlinedAt: !2909)
!2941 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !2940, atomGroup: 2, atomRank: 2)
!2942 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !2940, atomGroup: 2, atomRank: 1)
!2943 = !DILocation(line: 0, scope: !215, inlinedAt: !2944)
!2944 = distinct !DILocation(line: 24, column: 140, scope: !2905, inlinedAt: !2909)
!2945 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !2944, atomGroup: 2, atomRank: 2)
!2946 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !2944, atomGroup: 2, atomRank: 1)
!2947 = !DILocation(line: 24, column: 174, scope: !2905, inlinedAt: !2909)
!2948 = !DILocation(line: 24, column: 172, scope: !2905, inlinedAt: !2909, atomGroup: 4, atomRank: 2)
!2949 = !DILocation(line: 24, column: 178, scope: !2905, inlinedAt: !2909, atomGroup: 4, atomRank: 1)
!2950 = !DILocation(line: 0, scope: !229, inlinedAt: !2951)
!2951 = distinct !DILocation(line: 24, column: 192, scope: !2905, inlinedAt: !2909)
!2952 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !2951, atomGroup: 2, atomRank: 2)
!2953 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !2951, atomGroup: 2, atomRank: 1)
!2954 = !DILocation(line: 0, scope: !229, inlinedAt: !2955)
!2955 = distinct !DILocation(line: 24, column: 180, scope: !2905, inlinedAt: !2909)
!2956 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !2955, atomGroup: 2, atomRank: 2)
!2957 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !2955, atomGroup: 2, atomRank: 1)
!2958 = !DILocation(line: 24, column: 214, scope: !2905, inlinedAt: !2909)
!2959 = !DILocation(line: 24, column: 212, scope: !2905, inlinedAt: !2909)
!2960 = !DILocation(line: 49, column: 68, scope: !2910, inlinedAt: !2585, atomGroup: 75, atomRank: 1)
!2961 = !DILocation(line: 49, column: 85, scope: !2910, inlinedAt: !2585)
!2962 = !DILocation(line: 49, column: 37, scope: !2581, inlinedAt: !2585, atomGroup: 76, atomRank: 2)
!2963 = !DILocation(line: 49, column: 25, scope: !2581, inlinedAt: !2585, atomGroup: 72, atomRank: 1)
!2964 = !DILocation(line: 49, column: 16, scope: !2582, inlinedAt: !2585, atomGroup: 73, atomRank: 1)
!2965 = distinct !{!2965, !2966, !2967}
!2966 = !DILocation(line: 49, column: 16, scope: !2582, inlinedAt: !2585)
!2967 = !DILocation(line: 49, column: 93, scope: !2582, inlinedAt: !2585)
!2968 = !DILocation(line: 49, column: 104, scope: !2549, inlinedAt: !2585, atomGroup: 78, atomRank: 2)
!2969 = !DILocation(line: 50, column: 1, scope: !2549, inlinedAt: !2585)
!2970 = !DILocation(line: 81, column: 98, scope: !2538, atomGroup: 1, atomRank: 1)
!2971 = distinct !DISubprogram(name: "Port_TerrainWalls", scope: !59, file: !59, line: 84, type: !2383, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2972, keyInstructions: true)
!2972 = !{!2973, !2974, !2975, !2976, !2977, !2978, !2979, !2980, !2981}
!2973 = !DILocalVariable(name: "state", arg: 1, scope: !2971, file: !59, line: 84, type: !137)
!2974 = !DILocalVariable(name: "box", arg: 2, scope: !2971, file: !59, line: 84, type: !138)
!2975 = !DILocalVariable(name: "cb", arg: 3, scope: !2971, file: !59, line: 84, type: !2342)
!2976 = !DILocalVariable(name: "u", arg: 4, scope: !2971, file: !59, line: 84, type: !137)
!2977 = !DILocalVariable(name: "t", scope: !2971, file: !59, line: 85, type: !25)
!2978 = !DILocalVariable(name: "b", scope: !2971, file: !59, line: 85, type: !165)
!2979 = !DILocalVariable(name: "i", scope: !2971, file: !59, line: 85, type: !5)
!2980 = !DILocalVariable(name: "n", scope: !2971, file: !59, line: 85, type: !5)
!2981 = !DILocalVariable(name: "v", scope: !2982, file: !59, line: 87, type: !165)
!2982 = distinct !DILexicalBlock(scope: !2983, file: !59, line: 86, column: 93)
!2983 = distinct !DILexicalBlock(scope: !2984, file: !59, line: 86, column: 70)
!2984 = distinct !DILexicalBlock(scope: !2985, file: !59, line: 86, column: 70)
!2985 = distinct !DILexicalBlock(scope: !2971, file: !59, line: 86, column: 5)
!2986 = !DILocation(line: 0, scope: !2971)
!2987 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2988)
!2988 = distinct !DILocation(line: 85, column: 52, scope: !2971)
!2989 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2988, atomGroup: 1, atomRank: 3)
!2990 = !DILocation(line: 16, column: 30, scope: !436, inlinedAt: !2988, atomGroup: 2, atomRank: 1)
!2991 = !DILocation(line: 16, column: 82, scope: !440, inlinedAt: !2988, atomGroup: 3, atomRank: 2)
!2992 = !DILocation(line: 0, scope: !440, inlinedAt: !2988)
!2993 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !2988)
!2994 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !2988)
!2995 = !DILocation(line: 16, column: 110, scope: !440, inlinedAt: !2988, atomGroup: 4, atomRank: 3)
!2996 = !DILocation(line: 16, column: 104, scope: !440, inlinedAt: !2988, atomGroup: 6, atomRank: 1)
!2997 = !DILocation(line: 16, column: 151, scope: !440, inlinedAt: !2988)
!2998 = !DILocation(line: 16, column: 177, scope: !440, inlinedAt: !2988)
!2999 = !DILocation(line: 86, column: 8, scope: !2985)
!3000 = !DILocation(line: 86, column: 5, scope: !2985, atomGroup: 4, atomRank: 2)
!3001 = !DILocation(line: 86, column: 15, scope: !2985, atomGroup: 4, atomRank: 1)
!3002 = !DILocation(line: 86, column: 20, scope: !2985)
!3003 = !DILocation(line: 86, column: 37, scope: !2985)
!3004 = !DILocation(line: 86, column: 26, scope: !2985, atomGroup: 5, atomRank: 2)
!3005 = !DILocation(line: 86, column: 43, scope: !2985, atomGroup: 5, atomRank: 1)
!3006 = !DILocation(line: 86, column: 48, scope: !2985)
!3007 = !DILocation(line: 86, column: 64, scope: !2985)
!3008 = !DILocation(line: 86, column: 53, scope: !2985, atomGroup: 6, atomRank: 2)
!3009 = !DILocation(line: 86, column: 43, scope: !2985, atomGroup: 6, atomRank: 1)
!3010 = !DILocation(line: 87, column: 23, scope: !2982)
!3011 = !DILocation(line: 86, column: 70, scope: !2984, atomGroup: 1464, atomRank: 1)
!3012 = !DILocation(line: 87, column: 24, scope: !2982, atomGroup: 10, atomRank: 2)
!3013 = !DILocation(line: 0, scope: !2982)
!3014 = !DILocation(line: 87, column: 34, scope: !3015, atomGroup: 11, atomRank: 1)
!3015 = distinct !DILexicalBlock(scope: !2982, file: !59, line: 87, column: 33)
!3016 = !DILocation(line: 87, column: 44, scope: !3015)
!3017 = !DILocation(line: 87, column: 56, scope: !3015)
!3018 = !DILocation(line: 87, column: 62, scope: !3015)
!3019 = !DILocation(line: 0, scope: !215, inlinedAt: !3020)
!3020 = distinct !DILocation(line: 87, column: 49, scope: !3015)
!3021 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3020, atomGroup: 2, atomRank: 2)
!3022 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3020, atomGroup: 2, atomRank: 1)
!3023 = !DILocation(line: 0, scope: !215, inlinedAt: !3024)
!3024 = distinct !DILocation(line: 87, column: 37, scope: !3015)
!3025 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3024, atomGroup: 2, atomRank: 2)
!3026 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3024, atomGroup: 2, atomRank: 1)
!3027 = !DILocation(line: 87, column: 70, scope: !3015)
!3028 = !DILocation(line: 87, column: 69, scope: !3015, atomGroup: 12, atomRank: 2)
!3029 = !DILocation(line: 87, column: 74, scope: !3015, atomGroup: 12, atomRank: 1)
!3030 = !DILocation(line: 0, scope: !229, inlinedAt: !3031)
!3031 = distinct !DILocation(line: 87, column: 88, scope: !3015)
!3032 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3031, atomGroup: 2, atomRank: 2)
!3033 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3031, atomGroup: 2, atomRank: 1)
!3034 = !DILocation(line: 0, scope: !229, inlinedAt: !3035)
!3035 = distinct !DILocation(line: 87, column: 76, scope: !3015)
!3036 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3035, atomGroup: 2, atomRank: 2)
!3037 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3035, atomGroup: 2, atomRank: 1)
!3038 = !DILocation(line: 87, column: 109, scope: !3015)
!3039 = !DILocation(line: 87, column: 108, scope: !3015, atomGroup: 13, atomRank: 2)
!3040 = !DILocation(line: 87, column: 113, scope: !3015, atomGroup: 13, atomRank: 1)
!3041 = !DILocation(line: 87, column: 122, scope: !3015)
!3042 = !DILocation(line: 87, column: 134, scope: !3015)
!3043 = !DILocation(line: 87, column: 140, scope: !3015)
!3044 = !DILocation(line: 0, scope: !215, inlinedAt: !3045)
!3045 = distinct !DILocation(line: 87, column: 127, scope: !3015)
!3046 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3045, atomGroup: 2, atomRank: 2)
!3047 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3045, atomGroup: 2, atomRank: 1)
!3048 = !DILocation(line: 0, scope: !215, inlinedAt: !3049)
!3049 = distinct !DILocation(line: 87, column: 115, scope: !3015)
!3050 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3049, atomGroup: 2, atomRank: 2)
!3051 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3049, atomGroup: 2, atomRank: 1)
!3052 = !DILocation(line: 87, column: 148, scope: !3015)
!3053 = !DILocation(line: 87, column: 147, scope: !3015, atomGroup: 14, atomRank: 2)
!3054 = !DILocation(line: 87, column: 152, scope: !3015, atomGroup: 14, atomRank: 1)
!3055 = !DILocation(line: 0, scope: !229, inlinedAt: !3056)
!3056 = distinct !DILocation(line: 87, column: 166, scope: !3015)
!3057 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3056, atomGroup: 2, atomRank: 2)
!3058 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3056, atomGroup: 2, atomRank: 1)
!3059 = !DILocation(line: 0, scope: !229, inlinedAt: !3060)
!3060 = distinct !DILocation(line: 87, column: 154, scope: !3015)
!3061 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3060, atomGroup: 2, atomRank: 2)
!3062 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3060, atomGroup: 2, atomRank: 1)
!3063 = !DILocation(line: 87, column: 187, scope: !3015)
!3064 = !DILocation(line: 87, column: 186, scope: !3015, atomGroup: 15, atomRank: 2)
!3065 = !DILocation(line: 87, column: 34, scope: !3015, atomGroup: 15, atomRank: 1)
!3066 = !DILocation(line: 87, column: 202, scope: !2982)
!3067 = !DILocation(line: 87, column: 211, scope: !2982, atomGroup: 17, atomRank: 2)
!3068 = !DILocation(line: 86, column: 87, scope: !2983)
!3069 = !DILocation(line: 87, column: 214, scope: !2983)
!3070 = !DILocation(line: 86, column: 90, scope: !2983, atomGroup: 18, atomRank: 2)
!3071 = !DILocation(line: 86, column: 79, scope: !2983, atomGroup: 8, atomRank: 1)
!3072 = !DILocation(line: 86, column: 70, scope: !2984, atomGroup: 9, atomRank: 1)
!3073 = distinct !{!3073, !3074, !3075}
!3074 = !DILocation(line: 86, column: 70, scope: !2984)
!3075 = !DILocation(line: 87, column: 214, scope: !2984)
!3076 = !DILocation(line: 85, column: 48, scope: !2971, atomGroup: 3, atomRank: 1)
!3077 = !DILocation(line: 17, column: 29, scope: !489, inlinedAt: !3078, atomGroup: 1, atomRank: 1)
!3078 = distinct !DILocation(line: 88, column: 2, scope: !2971)
!3079 = !DILocation(line: 88, column: 14, scope: !2971, atomGroup: 21, atomRank: 1)
!3080 = distinct !DISubprogram(name: "Port_TerrainProfInfo", scope: !59, file: !59, line: 90, type: !574, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3081, keyInstructions: true)
!3081 = !{!3082, !3083, !3084}
!3082 = !DILocalVariable(name: "which", arg: 1, scope: !3080, file: !59, line: 90, type: !5)
!3083 = !DILocalVariable(name: "i", scope: !3080, file: !59, line: 90, type: !5)
!3084 = !DILocalVariable(name: "r", scope: !3080, file: !59, line: 90, type: !5)
!3085 = !DILocation(line: 0, scope: !3080)
!3086 = !DILocation(line: 90, column: 47, scope: !3080, atomGroup: 2, atomRank: 1)
!3087 = !DILocation(line: 90, column: 207, scope: !3088, atomGroup: 1465, atomRank: 1)
!3088 = distinct !DILexicalBlock(scope: !3089, file: !59, line: 90, column: 198)
!3089 = distinct !DILexicalBlock(scope: !3090, file: !59, line: 90, column: 198)
!3090 = distinct !DILexicalBlock(scope: !3080, file: !59, line: 90, column: 60)
!3091 = !DILocation(line: 90, column: 198, scope: !3089, atomGroup: 1466, atomRank: 1)
!3092 = !DILocation(line: 90, column: 207, scope: !3088, atomGroup: 8, atomRank: 1)
!3093 = !DILocation(line: 90, column: 198, scope: !3089)
!3094 = !DILocation(line: 90, column: 96, scope: !3090, atomGroup: 3, atomRank: 2)
!3095 = !DILocation(line: 90, column: 68, scope: !3090, atomGroup: 3, atomRank: 1)
!3096 = !DILocation(line: 90, column: 138, scope: !3090, atomGroup: 4, atomRank: 2)
!3097 = !DILocation(line: 90, column: 110, scope: !3090, atomGroup: 4, atomRank: 1)
!3098 = !DILocation(line: 90, column: 166, scope: !3090)
!3099 = !DILocation(line: 90, column: 157, scope: !3090, atomGroup: 6, atomRank: 2)
!3100 = !DILocation(line: 90, column: 157, scope: !3090, atomGroup: 6, atomRank: 1)
!3101 = !DILocation(line: 90, column: 150, scope: !3090, atomGroup: 5, atomRank: 1)
!3102 = !DILocation(line: 90, column: 230, scope: !3103)
!3103 = distinct !DILexicalBlock(scope: !3088, file: !59, line: 90, column: 230)
!3104 = !DILocation(line: 90, column: 248, scope: !3103)
!3105 = !DILocation(line: 90, column: 250, scope: !3103)
!3106 = !DILocation(line: 90, column: 249, scope: !3103, atomGroup: 10, atomRank: 2)
!3107 = !DILocation(line: 90, column: 249, scope: !3103, atomGroup: 10, atomRank: 1)
!3108 = !DILocation(line: 90, column: 249, scope: !3103, atomGroup: 1520, atomRank: 2)
!3109 = !DILocation(line: 90, column: 249, scope: !3103, atomGroup: 1520, atomRank: 1)
!3110 = !DILocation(line: 90, column: 224, scope: !3088, atomGroup: 1521, atomRank: 2)
!3111 = !DILocation(line: 90, column: 198, scope: !3089, atomGroup: 1523, atomRank: 1)
!3112 = distinct !{!3112, !3093, !3113}
!3113 = !DILocation(line: 90, column: 277, scope: !3089)
!3114 = !DILocation(line: 90, column: 314, scope: !3090, atomGroup: 15, atomRank: 2)
!3115 = !DILocation(line: 90, column: 295, scope: !3090, atomGroup: 15, atomRank: 1)
!3116 = !DILocation(line: 90, column: 198, scope: !3089, atomGroup: 9, atomRank: 1)
!3117 = !DILocation(line: 90, column: 249, scope: !3103, atomGroup: 1516, atomRank: 2)
!3118 = !DILocation(line: 90, column: 249, scope: !3103, atomGroup: 1516, atomRank: 1)
!3119 = !DILocation(line: 90, column: 326, scope: !3080, atomGroup: 17, atomRank: 1)
!3120 = !DILocation(line: 90, scope: !3080, atomGroup: 3, atomRank: 1)
!3121 = !DISubprogram(name: "realloc", scope: !3122, file: !3122, line: 532, type: !3123, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3122 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!3123 = !DISubroutineType(types: !3124)
!3124 = !{!137, !137, !53}
!3125 = !DISubprogram(name: "__fpclassifyf", scope: !1559, file: !1559, line: 398, type: !266, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3126 = !DISubprogram(name: "free", scope: !3122, file: !3122, line: 530, type: !672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3127 = distinct !DISubprogram(name: "td_spine_dist", scope: !8, file: !8, line: 47, type: !3128, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3130, keyInstructions: true)
!3128 = !DISubroutineType(types: !3129)
!3129 = !{!16, !202, !202}
!3130 = !{!3131, !3132, !3133, !3134, !3135, !3137, !3138, !3139, !3140, !3141, !3144}
!3131 = !DILocalVariable(name: "p", arg: 1, scope: !3127, file: !8, line: 47, type: !202)
!3132 = !DILocalVariable(name: "q", arg: 2, scope: !3127, file: !8, line: 47, type: !202)
!3133 = !DILocalVariable(name: "d", scope: !3127, file: !8, line: 48, type: !16)
!3134 = !DILocalVariable(name: "e", scope: !3127, file: !8, line: 48, type: !16)
!3135 = !DILocalVariable(name: "rx", scope: !3136, file: !8, line: 50, type: !16)
!3136 = distinct !DILexicalBlock(scope: !3127, file: !8, line: 50, column: 2)
!3137 = !DILocalVariable(name: "rz", scope: !3136, file: !8, line: 50, type: !16)
!3138 = !DILocalVariable(name: "sx", scope: !3136, file: !8, line: 50, type: !16)
!3139 = !DILocalVariable(name: "sz", scope: !3136, file: !8, line: 50, type: !16)
!3140 = !DILocalVariable(name: "den", scope: !3136, file: !8, line: 50, type: !16)
!3141 = !DILocalVariable(name: "t", scope: !3142, file: !8, line: 51, type: !16)
!3142 = distinct !DILexicalBlock(scope: !3143, file: !8, line: 51, column: 31)
!3143 = distinct !DILexicalBlock(scope: !3136, file: !8, line: 51, column: 6)
!3144 = !DILocalVariable(name: "u", scope: !3142, file: !8, line: 51, type: !16)
!3145 = !DILocation(line: 0, scope: !3127)
!3146 = !DILocation(line: 48, column: 24, scope: !3127)
!3147 = !DILocation(line: 48, column: 30, scope: !3127)
!3148 = !DILocation(line: 0, scope: !1151, inlinedAt: !3149)
!3149 = distinct !DILocation(line: 48, column: 10, scope: !3127)
!3150 = !DILocation(line: 40, column: 14, scope: !1151, inlinedAt: !3149)
!3151 = !DILocation(line: 40, column: 20, scope: !1151, inlinedAt: !3149)
!3152 = !DILocation(line: 40, column: 16, scope: !1151, inlinedAt: !3149, atomGroup: 1, atomRank: 2)
!3153 = !DILocation(line: 40, column: 29, scope: !1151, inlinedAt: !3149)
!3154 = !DILocation(line: 40, column: 35, scope: !1151, inlinedAt: !3149)
!3155 = !DILocation(line: 40, column: 31, scope: !1151, inlinedAt: !3149, atomGroup: 2, atomRank: 2)
!3156 = !DILocation(line: 40, column: 42, scope: !1151, inlinedAt: !3149)
!3157 = !DILocation(line: 40, column: 48, scope: !1151, inlinedAt: !3149)
!3158 = !DILocation(line: 40, column: 45, scope: !1151, inlinedAt: !3149, atomGroup: 3, atomRank: 2)
!3159 = !DILocation(line: 40, column: 55, scope: !1151, inlinedAt: !3149, atomGroup: 5, atomRank: 2)
!3160 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3149, atomGroup: 5, atomRank: 1)
!3161 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !3149)
!3162 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !3149)
!3163 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !3149)
!3164 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !3149)
!3165 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !3149)
!3166 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !3149)
!3167 = !DILocation(line: 0, scope: !1177, inlinedAt: !3168)
!3168 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !3149)
!3169 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !3168, atomGroup: 2, atomRank: 2)
!3170 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !3168, atomGroup: 2, atomRank: 1)
!3171 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3149)
!3172 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3149, atomGroup: 4, atomRank: 2)
!3173 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !3149)
!3174 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !3149)
!3175 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !3149, atomGroup: 6, atomRank: 2)
!3176 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !3149)
!3177 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !3149)
!3178 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !3149, atomGroup: 7, atomRank: 2)
!3179 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !3149)
!3180 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !3149)
!3181 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !3149, atomGroup: 9, atomRank: 2)
!3182 = !DILocation(line: 49, column: 18, scope: !3127)
!3183 = !DILocation(line: 49, column: 24, scope: !3127)
!3184 = !DILocation(line: 0, scope: !1151, inlinedAt: !3185)
!3185 = distinct !DILocation(line: 49, column: 4, scope: !3127)
!3186 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3185, atomGroup: 5, atomRank: 1)
!3187 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !3185)
!3188 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !3185)
!3189 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !3185)
!3190 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !3185)
!3191 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !3185)
!3192 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !3185)
!3193 = !DILocation(line: 0, scope: !1177, inlinedAt: !3194)
!3194 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !3185)
!3195 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !3194, atomGroup: 2, atomRank: 2)
!3196 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !3194, atomGroup: 2, atomRank: 1)
!3197 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3185)
!3198 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3185, atomGroup: 4, atomRank: 2)
!3199 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !3185)
!3200 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !3185)
!3201 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !3185, atomGroup: 6, atomRank: 2)
!3202 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !3185)
!3203 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !3185)
!3204 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !3185, atomGroup: 7, atomRank: 2)
!3205 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !3185)
!3206 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !3185)
!3207 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !3185, atomGroup: 9, atomRank: 2)
!3208 = !DILocation(line: 49, column: 32, scope: !3209, atomGroup: 3, atomRank: 2)
!3209 = distinct !DILexicalBlock(scope: !3127, file: !8, line: 49, column: 31)
!3210 = !DILocation(line: 49, column: 32, scope: !3209, atomGroup: 3, atomRank: 1)
!3211 = !DILocation(line: 0, scope: !1151, inlinedAt: !3212)
!3212 = distinct !DILocation(line: 49, column: 41, scope: !3127)
!3213 = !DILocation(line: 40, column: 16, scope: !1151, inlinedAt: !3212, atomGroup: 1, atomRank: 2)
!3214 = !DILocation(line: 40, column: 31, scope: !1151, inlinedAt: !3212, atomGroup: 2, atomRank: 2)
!3215 = !DILocation(line: 40, column: 42, scope: !1151, inlinedAt: !3212)
!3216 = !DILocation(line: 40, column: 48, scope: !1151, inlinedAt: !3212)
!3217 = !DILocation(line: 40, column: 45, scope: !1151, inlinedAt: !3212, atomGroup: 3, atomRank: 2)
!3218 = !DILocation(line: 40, column: 55, scope: !1151, inlinedAt: !3212, atomGroup: 5, atomRank: 2)
!3219 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3212, atomGroup: 5, atomRank: 1)
!3220 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !3212)
!3221 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !3212)
!3222 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !3212)
!3223 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !3212)
!3224 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !3212)
!3225 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !3212)
!3226 = !DILocation(line: 0, scope: !1177, inlinedAt: !3227)
!3227 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !3212)
!3228 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !3227, atomGroup: 2, atomRank: 2)
!3229 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !3227, atomGroup: 2, atomRank: 1)
!3230 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3212)
!3231 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3212, atomGroup: 4, atomRank: 2)
!3232 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !3212)
!3233 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !3212)
!3234 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !3212, atomGroup: 6, atomRank: 2)
!3235 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !3212)
!3236 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !3212)
!3237 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !3212, atomGroup: 7, atomRank: 2)
!3238 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !3212)
!3239 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !3212)
!3240 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !3212, atomGroup: 9, atomRank: 2)
!3241 = !DILocation(line: 49, column: 69, scope: !3242, atomGroup: 6, atomRank: 2)
!3242 = distinct !DILexicalBlock(scope: !3127, file: !8, line: 49, column: 68)
!3243 = !DILocation(line: 49, column: 69, scope: !3242, atomGroup: 6, atomRank: 1)
!3244 = !DILocation(line: 0, scope: !1151, inlinedAt: !3245)
!3245 = distinct !DILocation(line: 49, column: 78, scope: !3127)
!3246 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3245, atomGroup: 5, atomRank: 1)
!3247 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !3245)
!3248 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !3245)
!3249 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !3245)
!3250 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !3245)
!3251 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !3245)
!3252 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !3245)
!3253 = !DILocation(line: 0, scope: !1177, inlinedAt: !3254)
!3254 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !3245)
!3255 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !3254, atomGroup: 2, atomRank: 2)
!3256 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !3254, atomGroup: 2, atomRank: 1)
!3257 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3245)
!3258 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !3245, atomGroup: 4, atomRank: 2)
!3259 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !3245)
!3260 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !3245)
!3261 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !3245, atomGroup: 6, atomRank: 2)
!3262 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !3245)
!3263 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !3245)
!3264 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !3245, atomGroup: 7, atomRank: 2)
!3265 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !3245)
!3266 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !3245)
!3267 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !3245, atomGroup: 9, atomRank: 2)
!3268 = !DILocation(line: 49, column: 106, scope: !3269, atomGroup: 9, atomRank: 2)
!3269 = distinct !DILexicalBlock(scope: !3127, file: !8, line: 49, column: 105)
!3270 = !DILocation(line: 49, column: 106, scope: !3269, atomGroup: 9, atomRank: 1)
!3271 = !DILocation(line: 0, scope: !3136)
!3272 = !DILocation(line: 50, column: 75, scope: !3136)
!3273 = !DILocation(line: 50, column: 81, scope: !3136)
!3274 = !DILocation(line: 50, column: 78, scope: !3136, atomGroup: 15, atomRank: 2)
!3275 = !DILocation(line: 51, column: 6, scope: !3143)
!3276 = !DILocation(line: 51, column: 16, scope: !3143, atomGroup: 16, atomRank: 2)
!3277 = !DILocation(line: 51, column: 16, scope: !3143, atomGroup: 16, atomRank: 1)
!3278 = !DILocation(line: 51, column: 45, scope: !3142)
!3279 = !DILocation(line: 51, column: 51, scope: !3142)
!3280 = !DILocation(line: 51, column: 47, scope: !3142)
!3281 = !DILocation(line: 51, column: 54, scope: !3142)
!3282 = !DILocation(line: 51, column: 62, scope: !3142)
!3283 = !DILocation(line: 51, column: 68, scope: !3142)
!3284 = !DILocation(line: 51, column: 64, scope: !3142)
!3285 = !DILocation(line: 51, column: 71, scope: !3142)
!3286 = !DILocation(line: 51, column: 57, scope: !3142)
!3287 = !DILocation(line: 51, column: 75, scope: !3142, atomGroup: 17, atomRank: 2)
!3288 = !DILocation(line: 0, scope: !3142)
!3289 = !DILocation(line: 51, column: 96, scope: !3142)
!3290 = !DILocation(line: 51, column: 113, scope: !3142)
!3291 = !DILocation(line: 51, column: 99, scope: !3142)
!3292 = !DILocation(line: 51, column: 117, scope: !3142, atomGroup: 18, atomRank: 2)
!3293 = !DILocation(line: 51, column: 126, scope: !3294, atomGroup: 19, atomRank: 2)
!3294 = distinct !DILexicalBlock(scope: !3142, file: !8, line: 51, column: 125)
!3295 = !DILocation(line: 51, column: 129, scope: !3294, atomGroup: 19, atomRank: 1)
!3296 = !DILocation(line: 51, column: 152, scope: !3142)
!3297 = !DILocation(line: 52, column: 9, scope: !3127, atomGroup: 25, atomRank: 2)
!3298 = !DILocation(line: 52, column: 2, scope: !3127, atomGroup: 25, atomRank: 1)
!3299 = !DISubprogram(name: "Port_TerrainApplyStructures", scope: !59, file: !59, line: 10, type: !672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3300 = !DISubprogram(name: "__mingw_vfprintf", scope: !1018, file: !1018, line: 179, type: !3301, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3301 = !DISubroutineType(types: !3302)
!3302 = !{!5, !3303, !3304, !3305}
!3303 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1021)
!3304 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1034)
!3305 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !3306, line: 31, baseType: !3307)
!3306 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!3307 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !3306, line: 24, baseType: !1041)
!3308 = !DISubprogram(name: "qsort", scope: !3122, file: !3122, line: 435, type: !3309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3309 = !DISubroutineType(types: !3310)
!3310 = !{null, !137, !53, !53, !3311}
!3311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2039, size: 64)
!3312 = distinct !DISubprogram(name: "tw_tri_cmp", scope: !67, file: !67, line: 15, type: !2039, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3313, keyInstructions: true)
!3313 = !{!3314, !3315, !3316, !3319, !3320}
!3314 = !DILocalVariable(name: "a", arg: 1, scope: !3312, file: !67, line: 15, type: !138)
!3315 = !DILocalVariable(name: "b", arg: 2, scope: !3312, file: !67, line: 15, type: !138)
!3316 = !DILocalVariable(name: "x", scope: !3312, file: !67, line: 15, type: !3317)
!3317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3318, size: 64)
!3318 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !155)
!3319 = !DILocalVariable(name: "y", scope: !3312, file: !67, line: 15, type: !3317)
!3320 = !DILocalVariable(name: "k", scope: !3312, file: !67, line: 15, type: !5)
!3321 = !DILocation(line: 0, scope: !3312)
!3322 = !DILocation(line: 15, column: 97, scope: !3323)
!3323 = distinct !DILexicalBlock(scope: !3324, file: !67, line: 15, column: 97)
!3324 = distinct !DILexicalBlock(scope: !3325, file: !67, line: 15, column: 93)
!3325 = distinct !DILexicalBlock(scope: !3326, file: !67, line: 15, column: 77)
!3326 = distinct !DILexicalBlock(scope: !3312, file: !67, line: 15, column: 77)
!3327 = !DILocation(line: 15, column: 105, scope: !3323)
!3328 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 6, atomRank: 2)
!3329 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 6, atomRank: 1)
!3330 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 344, atomRank: 2)
!3331 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 344, atomRank: 1)
!3332 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 345, atomRank: 2)
!3333 = distinct !DILexicalBlock(scope: !3324, file: !67, line: 15, column: 126)
!3334 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 345, atomRank: 1)
!3335 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 349, atomRank: 2)
!3336 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 349, atomRank: 1)
!3337 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 350, atomRank: 2)
!3338 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 350, atomRank: 1)
!3339 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 354, atomRank: 2)
!3340 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 354, atomRank: 1)
!3341 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 355, atomRank: 2)
!3342 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 355, atomRank: 1)
!3343 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 359, atomRank: 2)
!3344 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 359, atomRank: 1)
!3345 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 360, atomRank: 2)
!3346 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 360, atomRank: 1)
!3347 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 364, atomRank: 2)
!3348 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 364, atomRank: 1)
!3349 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 365, atomRank: 2)
!3350 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 365, atomRank: 1)
!3351 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 369, atomRank: 2)
!3352 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 369, atomRank: 1)
!3353 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 370, atomRank: 2)
!3354 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 370, atomRank: 1)
!3355 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 374, atomRank: 2)
!3356 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 374, atomRank: 1)
!3357 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 375, atomRank: 2)
!3358 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 375, atomRank: 1)
!3359 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 379, atomRank: 2)
!3360 = !DILocation(line: 15, column: 104, scope: !3323, atomGroup: 379, atomRank: 1)
!3361 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 380, atomRank: 2)
!3362 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 380, atomRank: 1)
!3363 = !DILocation(line: 15, column: 77, scope: !3326, atomGroup: 383, atomRank: 1)
!3364 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 8, atomRank: 2)
!3365 = !DILocation(line: 15, column: 133, scope: !3333, atomGroup: 8, atomRank: 1)
!3366 = !DILocation(line: 15, scope: !3312, atomGroup: 7, atomRank: 1)
!3367 = !DILocation(line: 15, column: 161, scope: !3312, atomGroup: 13, atomRank: 1)
!3368 = !DISubprogram(name: "malloc", scope: !3122, file: !3122, line: 531, type: !3369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3369 = !DISubroutineType(types: !3370)
!3370 = !{!137, !53}
!3371 = !DILocation(line: 0, scope: !2038)
!3372 = !DILocation(line: 16, column: 99, scope: !2034)
!3373 = !DILocation(line: 16, column: 107, scope: !2034)
!3374 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 6, atomRank: 2)
!3375 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 6, atomRank: 1)
!3376 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 386, atomRank: 2)
!3377 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 386, atomRank: 1)
!3378 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 387, atomRank: 2)
!3379 = distinct !DILexicalBlock(scope: !2035, file: !67, line: 16, column: 128)
!3380 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 387, atomRank: 1)
!3381 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 391, atomRank: 2)
!3382 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 391, atomRank: 1)
!3383 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 392, atomRank: 2)
!3384 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 392, atomRank: 1)
!3385 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 396, atomRank: 2)
!3386 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 396, atomRank: 1)
!3387 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 397, atomRank: 2)
!3388 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 397, atomRank: 1)
!3389 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 401, atomRank: 2)
!3390 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 401, atomRank: 1)
!3391 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 402, atomRank: 2)
!3392 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 402, atomRank: 1)
!3393 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 406, atomRank: 2)
!3394 = !DILocation(line: 16, column: 106, scope: !2034, atomGroup: 406, atomRank: 1)
!3395 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 407, atomRank: 2)
!3396 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 407, atomRank: 1)
!3397 = !DILocation(line: 16, column: 79, scope: !2037, atomGroup: 410, atomRank: 1)
!3398 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 8, atomRank: 2)
!3399 = !DILocation(line: 16, column: 135, scope: !3379, atomGroup: 8, atomRank: 1)
!3400 = !DILocation(line: 16, scope: !2038, atomGroup: 7, atomRank: 1)
!3401 = !DILocation(line: 16, column: 163, scope: !2038, atomGroup: 13, atomRank: 1)
!3402 = distinct !DISubprogram(name: "tw_lower_edge", scope: !67, file: !67, line: 35, type: !2343, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3403, keyInstructions: true)
!3403 = !{!3404, !3405, !3406, !3408, !3409, !3413, !3414, !3415, !3416, !3417, !3418, !3419, !3420}
!3404 = !DILocalVariable(name: "v", arg: 1, scope: !3402, file: !67, line: 35, type: !165)
!3405 = !DILocalVariable(name: "user", arg: 2, scope: !3402, file: !67, line: 35, type: !137)
!3406 = !DILocalVariable(name: "s", scope: !3402, file: !67, line: 36, type: !3407)
!3407 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1910, size: 64)
!3408 = !DILocalVariable(name: "j", scope: !3402, file: !67, line: 36, type: !5)
!3409 = !DILocalVariable(name: "a", scope: !3410, file: !67, line: 37, type: !165)
!3410 = distinct !DILexicalBlock(scope: !3411, file: !67, line: 36, column: 38)
!3411 = distinct !DILexicalBlock(scope: !3412, file: !67, line: 36, column: 22)
!3412 = distinct !DILexicalBlock(scope: !3402, file: !67, line: 36, column: 22)
!3413 = !DILocalVariable(name: "b", scope: !3410, file: !67, line: 37, type: !165)
!3414 = !DILocalVariable(name: "ta", scope: !3410, file: !67, line: 37, type: !16)
!3415 = !DILocalVariable(name: "tb", scope: !3410, file: !67, line: 37, type: !16)
!3416 = !DILocalVariable(name: "ca", scope: !3410, file: !67, line: 38, type: !16)
!3417 = !DILocalVariable(name: "cb", scope: !3410, file: !67, line: 38, type: !16)
!3418 = !DILocalVariable(name: "up", scope: !3410, file: !67, line: 38, type: !193)
!3419 = !DILocalVariable(name: "vp", scope: !3410, file: !67, line: 38, type: !193)
!3420 = !DILocalVariable(name: "k", scope: !3410, file: !67, line: 38, type: !5)
!3421 = distinct !DIAssignID()
!3422 = !DILocation(line: 0, scope: !3410)
!3423 = distinct !DIAssignID()
!3424 = !DILocation(line: 0, scope: !3402)
!3425 = !DILocation(line: 36, column: 22, scope: !3412, atomGroup: 1137, atomRank: 1)
!3426 = !DILocation(line: 37, column: 17, scope: !3410, atomGroup: 5, atomRank: 2)
!3427 = !DILocation(line: 37, column: 34, scope: !3410)
!3428 = !DILocation(line: 37, column: 37, scope: !3410)
!3429 = !DILocation(line: 37, column: 27, scope: !3410)
!3430 = !DILocation(line: 37, column: 27, scope: !3410, atomGroup: 6, atomRank: 2)
!3431 = !DILocation(line: 37, column: 52, scope: !3410)
!3432 = !DILocation(line: 37, column: 57, scope: !3410)
!3433 = !DILocation(line: 37, column: 56, scope: !3410)
!3434 = !DILocation(line: 37, column: 66, scope: !3410)
!3435 = !DILocation(line: 37, column: 65, scope: !3410)
!3436 = !DILocation(line: 37, column: 75, scope: !3410)
!3437 = !DILocation(line: 37, column: 80, scope: !3410)
!3438 = !DILocation(line: 37, column: 79, scope: !3410)
!3439 = !DILocation(line: 37, column: 89, scope: !3410)
!3440 = !DILocation(line: 37, column: 88, scope: !3410)
!3441 = !DILocation(line: 37, column: 73, scope: !3410)
!3442 = !DILocation(line: 37, column: 101, scope: !3410)
!3443 = !DILocation(line: 37, column: 97, scope: !3410, atomGroup: 7, atomRank: 2)
!3444 = !DILocation(line: 37, column: 111, scope: !3410)
!3445 = !DILocation(line: 37, column: 115, scope: !3410)
!3446 = !DILocation(line: 37, column: 124, scope: !3410)
!3447 = !DILocation(line: 37, column: 134, scope: !3410)
!3448 = !DILocation(line: 37, column: 138, scope: !3410)
!3449 = !DILocation(line: 37, column: 147, scope: !3410)
!3450 = !DILocation(line: 37, column: 132, scope: !3410)
!3451 = !DILocation(line: 37, column: 156, scope: !3410, atomGroup: 8, atomRank: 2)
!3452 = !DILocation(line: 38, column: 25, scope: !3410)
!3453 = !DILocation(line: 38, column: 48, scope: !3410)
!3454 = !DILocation(line: 38, column: 33, scope: !3410, atomGroup: 9, atomRank: 2)
!3455 = !DILocation(line: 38, column: 2, scope: !3410)
!3456 = !DILocation(line: 39, column: 7, scope: !3457)
!3457 = distinct !DILexicalBlock(scope: !3410, file: !67, line: 39, column: 5)
!3458 = !DILocation(line: 39, column: 18, scope: !3457)
!3459 = !DILocation(line: 39, column: 10, scope: !3457, atomGroup: 11, atomRank: 2)
!3460 = !DILocation(line: 39, column: 32, scope: !3457, atomGroup: 11, atomRank: 1)
!3461 = !DILocation(line: 38, column: 74, scope: !3410)
!3462 = !DILocation(line: 38, column: 97, scope: !3410)
!3463 = !DILocation(line: 38, column: 82, scope: !3410, atomGroup: 10, atomRank: 2)
!3464 = !DILocation(line: 39, column: 36, scope: !3457)
!3465 = !DILocation(line: 39, column: 39, scope: !3457, atomGroup: 12, atomRank: 2)
!3466 = !DILocation(line: 39, column: 61, scope: !3457, atomGroup: 12, atomRank: 1)
!3467 = !DILocation(line: 39, column: 149, scope: !3457)
!3468 = !DILocation(line: 39, column: 141, scope: !3457)
!3469 = !DILocation(line: 39, column: 153, scope: !3457, atomGroup: 17, atomRank: 2)
!3470 = !DILocation(line: 39, column: 139, scope: !3457, atomGroup: 17, atomRank: 1)
!3471 = !DILocation(line: 40, column: 25, scope: !3472)
!3472 = distinct !DILexicalBlock(scope: !3473, file: !67, line: 40, column: 18)
!3473 = distinct !DILexicalBlock(scope: !3474, file: !67, line: 40, column: 2)
!3474 = distinct !DILexicalBlock(scope: !3410, file: !67, line: 40, column: 2)
!3475 = !DILocation(line: 40, column: 36, scope: !3472)
!3476 = !DILocation(line: 40, column: 35, scope: !3472)
!3477 = !DILocation(line: 40, column: 32, scope: !3472, atomGroup: 22, atomRank: 2)
!3478 = !DILocation(line: 40, column: 24, scope: !3472, atomGroup: 22, atomRank: 1)
!3479 = !DILocation(line: 40, column: 60, scope: !3472)
!3480 = !DILocation(line: 40, column: 57, scope: !3472, atomGroup: 23, atomRank: 2)
!3481 = !DILocation(line: 40, column: 49, scope: !3472, atomGroup: 23, atomRank: 1)
!3482 = !DILocation(line: 40, column: 32, scope: !3472, atomGroup: 1138, atomRank: 2)
!3483 = !DILocation(line: 40, column: 24, scope: !3472, atomGroup: 1138, atomRank: 1)
!3484 = !DILocation(line: 40, column: 57, scope: !3472, atomGroup: 1139, atomRank: 2)
!3485 = !DILocation(line: 40, column: 49, scope: !3472, atomGroup: 1139, atomRank: 1)
!3486 = !DILocation(line: 40, column: 32, scope: !3472, atomGroup: 1143, atomRank: 2)
!3487 = !DILocation(line: 40, column: 24, scope: !3472, atomGroup: 1143, atomRank: 1)
!3488 = !DILocation(line: 40, column: 57, scope: !3472, atomGroup: 1144, atomRank: 2)
!3489 = !DILocation(line: 40, column: 49, scope: !3472, atomGroup: 1144, atomRank: 1)
!3490 = !DILocation(line: 41, column: 17, scope: !3491)
!3491 = distinct !DILexicalBlock(scope: !3410, file: !67, line: 41, column: 5)
!3492 = !DILocation(line: 41, column: 16, scope: !3491)
!3493 = !DILocation(line: 41, column: 5, scope: !3491)
!3494 = !DILocation(line: 41, column: 22, scope: !3491, atomGroup: 26, atomRank: 2)
!3495 = !DILocation(line: 41, column: 36, scope: !3491, atomGroup: 26, atomRank: 1)
!3496 = !DILocation(line: 41, column: 44, scope: !3491)
!3497 = !DILocation(line: 41, column: 50, scope: !3491)
!3498 = !DILocation(line: 41, column: 49, scope: !3491)
!3499 = !DILocation(line: 41, column: 38, scope: !3491)
!3500 = !DILocation(line: 41, column: 55, scope: !3491, atomGroup: 27, atomRank: 2)
!3501 = !DILocation(line: 41, column: 36, scope: !3491, atomGroup: 27, atomRank: 1)
!3502 = !DILocation(line: 42, column: 14, scope: !3410)
!3503 = !DILocation(line: 42, column: 2, scope: !3410)
!3504 = !DILocation(line: 42, column: 37, scope: !3410)
!3505 = !DILocation(line: 42, column: 25, scope: !3410)
!3506 = !DILocation(line: 43, column: 2, scope: !3411)
!3507 = !DILocation(line: 36, column: 31, scope: !3411, atomGroup: 3, atomRank: 1)
!3508 = !DILocation(line: 36, column: 22, scope: !3412, atomGroup: 4, atomRank: 1)
!3509 = distinct !{!3509, !3510, !3511}
!3510 = !DILocation(line: 36, column: 22, scope: !3412)
!3511 = !DILocation(line: 43, column: 2, scope: !3412)
!3512 = !DILocation(line: 44, column: 1, scope: !3402, atomGroup: 31, atomRank: 1)
!3513 = distinct !DISubprogram(name: "tw_store", scope: !67, file: !67, line: 28, type: !3514, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3516, keyInstructions: true)
!3514 = !DISubroutineType(types: !3515)
!3515 = !{null, !477, !165, !165, !165}
!3516 = !{!3517, !3518, !3519, !3520, !3521, !3522, !3523, !3524, !3525, !3526, !3529, !3530}
!3517 = !DILocalVariable(name: "m", arg: 1, scope: !3513, file: !67, line: 28, type: !477)
!3518 = !DILocalVariable(name: "a", arg: 2, scope: !3513, file: !67, line: 28, type: !165)
!3519 = !DILocalVariable(name: "b", arg: 3, scope: !3513, file: !67, line: 28, type: !165)
!3520 = !DILocalVariable(name: "c", arg: 4, scope: !3513, file: !67, line: 28, type: !165)
!3521 = !DILocalVariable(name: "v", scope: !3513, file: !67, line: 29, type: !71)
!3522 = !DILocalVariable(name: "j", scope: !3513, file: !67, line: 29, type: !5)
!3523 = !DILocalVariable(name: "nx", scope: !3513, file: !67, line: 29, type: !16)
!3524 = !DILocalVariable(name: "ny", scope: !3513, file: !67, line: 29, type: !16)
!3525 = !DILocalVariable(name: "nz", scope: !3513, file: !67, line: 29, type: !16)
!3526 = !DILocalVariable(name: "cap", scope: !3527, file: !67, line: 31, type: !5)
!3527 = distinct !DILexicalBlock(scope: !3528, file: !67, line: 31, column: 18)
!3528 = distinct !DILexicalBlock(scope: !3513, file: !67, line: 31, column: 5)
!3529 = !DILocalVariable(name: "p", scope: !3527, file: !67, line: 31, type: !137)
!3530 = !DILocalVariable(name: "p", scope: !3531, file: !67, line: 32, type: !165)
!3531 = distinct !DILexicalBlock(scope: !3532, file: !67, line: 32, column: 51)
!3532 = distinct !DILexicalBlock(scope: !3533, file: !67, line: 32, column: 35)
!3533 = distinct !DILexicalBlock(scope: !3513, file: !67, line: 32, column: 35)
!3534 = !DILocation(line: 0, scope: !3513)
!3535 = !DILocation(line: 30, column: 8, scope: !3536)
!3536 = distinct !DILexicalBlock(scope: !3513, file: !67, line: 30, column: 5)
!3537 = !DILocation(line: 30, column: 5, scope: !3536, atomGroup: 4, atomRank: 2)
!3538 = !DILocation(line: 30, column: 14, scope: !3536, atomGroup: 4, atomRank: 1)
!3539 = !DILocation(line: 29, column: 101, scope: !3513)
!3540 = !DILocation(line: 29, column: 94, scope: !3513)
!3541 = !DILocation(line: 29, column: 105, scope: !3513)
!3542 = !DILocation(line: 29, column: 62, scope: !3513)
!3543 = !DILocation(line: 29, column: 31, scope: !3513)
!3544 = !DILocation(line: 29, column: 66, scope: !3513)
!3545 = !DILocation(line: 29, column: 138, scope: !3513)
!3546 = !DILocation(line: 29, column: 26, scope: !3513)
!3547 = !DILocation(line: 29, column: 30, scope: !3513)
!3548 = !DILocation(line: 29, column: 89, scope: !3513)
!3549 = !DILocation(line: 29, column: 93, scope: !3513)
!3550 = !DILocation(line: 29, column: 162, scope: !3513)
!3551 = !DILocation(line: 29, column: 150, scope: !3513, atomGroup: 3, atomRank: 2)
!3552 = !DILocation(line: 29, column: 50, scope: !3513)
!3553 = !DILocation(line: 29, column: 43, scope: !3513)
!3554 = !DILocation(line: 29, column: 54, scope: !3513)
!3555 = !DILocation(line: 29, column: 87, scope: !3513)
!3556 = !DILocation(line: 29, column: 38, scope: !3513)
!3557 = !DILocation(line: 29, column: 42, scope: !3513)
!3558 = !DILocation(line: 29, column: 111, scope: !3513)
!3559 = !DILocation(line: 29, column: 99, scope: !3513, atomGroup: 2, atomRank: 2)
!3560 = !DILocation(line: 29, column: 36, scope: !3513)
!3561 = !DILocation(line: 29, column: 60, scope: !3513)
!3562 = !DILocation(line: 29, column: 48, scope: !3513, atomGroup: 1, atomRank: 2)
!3563 = !DILocation(line: 30, column: 18, scope: !3536)
!3564 = !DILocation(line: 30, column: 24, scope: !3536)
!3565 = !DILocation(line: 30, column: 21, scope: !3536)
!3566 = !DILocation(line: 30, column: 30, scope: !3536)
!3567 = !DILocation(line: 30, column: 27, scope: !3536)
!3568 = !DILocation(line: 30, column: 33, scope: !3536, atomGroup: 5, atomRank: 2)
!3569 = !DILocation(line: 30, column: 14, scope: !3536, atomGroup: 5, atomRank: 1)
!3570 = !DILocation(line: 31, column: 8, scope: !3528)
!3571 = !DILocation(line: 31, column: 14, scope: !3528)
!3572 = !DILocation(line: 31, column: 9, scope: !3528, atomGroup: 7, atomRank: 2)
!3573 = !DILocation(line: 31, column: 9, scope: !3528, atomGroup: 7, atomRank: 1)
!3574 = !DILocation(line: 32, column: 7, scope: !3513)
!3575 = !DILocation(line: 31, column: 27, scope: !3527, atomGroup: 9, atomRank: 2)
!3576 = !DILocation(line: 31, column: 27, scope: !3527, atomGroup: 9, atomRank: 1)
!3577 = !DILocation(line: 0, scope: !3527)
!3578 = !DILocation(line: 31, column: 83, scope: !3579, atomGroup: 12, atomRank: 2)
!3579 = distinct !DILexicalBlock(scope: !3527, file: !67, line: 31, column: 80)
!3580 = !DILocation(line: 31, column: 83, scope: !3579, atomGroup: 12, atomRank: 1)
!3581 = !DILocation(line: 31, column: 102, scope: !3582, atomGroup: 13, atomRank: 1)
!3582 = distinct !DILexicalBlock(scope: !3579, file: !67, line: 31, column: 92)
!3583 = !DILocation(line: 31, column: 105, scope: !3582, atomGroup: 14, atomRank: 1)
!3584 = !DILocation(line: 31, column: 126, scope: !3527)
!3585 = !DILocation(line: 31, column: 131, scope: !3527)
!3586 = !DILocation(line: 31, column: 128, scope: !3527)
!3587 = !DILocation(line: 31, column: 134, scope: !3527)
!3588 = !DILocation(line: 31, column: 115, scope: !3527, atomGroup: 15, atomRank: 2)
!3589 = !DILocation(line: 31, column: 154, scope: !3590, atomGroup: 16, atomRank: 2)
!3590 = distinct !DILexicalBlock(scope: !3527, file: !67, line: 31, column: 153)
!3591 = !DILocation(line: 31, column: 153, scope: !3590, atomGroup: 16, atomRank: 1)
!3592 = !DILocation(line: 31, column: 166, scope: !3593, atomGroup: 17, atomRank: 1)
!3593 = distinct !DILexicalBlock(scope: !3590, file: !67, line: 31, column: 156)
!3594 = !DILocation(line: 31, column: 169, scope: !3593, atomGroup: 18, atomRank: 1)
!3595 = !DILocation(line: 31, column: 181, scope: !3527, atomGroup: 19, atomRank: 1)
!3596 = !DILocation(line: 31, column: 190, scope: !3527, atomGroup: 20, atomRank: 1)
!3597 = !DILocation(line: 32, column: 16, scope: !3513)
!3598 = !DILocation(line: 32, column: 16, scope: !3513, atomGroup: 22, atomRank: 2)
!3599 = !DILocation(line: 32, column: 16, scope: !3513, atomGroup: 22, atomRank: 1)
!3600 = !DILocation(line: 32, column: 11, scope: !3513)
!3601 = !DILocation(line: 32, column: 8, scope: !3513)
!3602 = !DILocation(line: 32, column: 8, scope: !3513, atomGroup: 21, atomRank: 2)
!3603 = !DILocation(line: 32, column: 19, scope: !3513)
!3604 = !DILocation(line: 0, scope: !3531)
!3605 = !DILocation(line: 32, column: 82, scope: !3531)
!3606 = !DILocation(line: 32, column: 102, scope: !3531)
!3607 = !DILocation(line: 32, column: 111, scope: !3531, atomGroup: 29, atomRank: 1)
!3608 = !DILocation(line: 32, column: 134, scope: !3531)
!3609 = !DILocation(line: 32, column: 143, scope: !3531, atomGroup: 32, atomRank: 1)
!3610 = !DILocation(line: 32, column: 124, scope: !3531)
!3611 = !DILocation(line: 32, column: 133, scope: !3531, atomGroup: 31, atomRank: 1)
!3612 = !DILocation(line: 32, column: 114, scope: !3531)
!3613 = !DILocation(line: 32, column: 123, scope: !3531, atomGroup: 30, atomRank: 1)
!3614 = !DILocation(line: 32, column: 147, scope: !3531)
!3615 = !DILocation(line: 32, column: 156, scope: !3531, atomGroup: 33, atomRank: 1)
!3616 = !DILocation(line: 32, column: 172, scope: !3531)
!3617 = !DILocation(line: 32, column: 177, scope: !3531)
!3618 = !DILocation(line: 32, column: 176, scope: !3531)
!3619 = !DILocation(line: 32, column: 182, scope: !3531, atomGroup: 34, atomRank: 2)
!3620 = !DILocation(line: 32, column: 161, scope: !3531)
!3621 = !DILocation(line: 32, column: 170, scope: !3531, atomGroup: 34, atomRank: 1)
!3622 = !DILocation(line: 32, column: 196, scope: !3531)
!3623 = !DILocation(line: 32, column: 200, scope: !3531, atomGroup: 35, atomRank: 2)
!3624 = !DILocation(line: 32, column: 186, scope: !3531)
!3625 = !DILocation(line: 32, column: 195, scope: !3531, atomGroup: 35, atomRank: 1)
!3626 = !DILocation(line: 32, column: 204, scope: !3531)
!3627 = !DILocation(line: 32, column: 214, scope: !3531, atomGroup: 36, atomRank: 1)
!3628 = !DILocation(line: 32, column: 90, scope: !3531)
!3629 = !DILocation(line: 32, column: 111, scope: !3531, atomGroup: 1111, atomRank: 1)
!3630 = !DILocation(line: 32, column: 143, scope: !3531, atomGroup: 1112, atomRank: 1)
!3631 = !DILocation(line: 32, column: 133, scope: !3531, atomGroup: 1113, atomRank: 1)
!3632 = !DILocation(line: 32, column: 123, scope: !3531, atomGroup: 1114, atomRank: 1)
!3633 = !DILocation(line: 32, column: 156, scope: !3531, atomGroup: 1115, atomRank: 1)
!3634 = !DILocation(line: 32, column: 182, scope: !3531, atomGroup: 1116, atomRank: 2)
!3635 = !DILocation(line: 32, column: 170, scope: !3531, atomGroup: 1116, atomRank: 1)
!3636 = !DILocation(line: 32, column: 200, scope: !3531, atomGroup: 1117, atomRank: 2)
!3637 = !DILocation(line: 32, column: 195, scope: !3531, atomGroup: 1117, atomRank: 1)
!3638 = !DILocation(line: 32, column: 214, scope: !3531, atomGroup: 1118, atomRank: 1)
!3639 = !DILocation(line: 32, column: 111, scope: !3531, atomGroup: 1123, atomRank: 1)
!3640 = !DILocation(line: 32, column: 143, scope: !3531, atomGroup: 1124, atomRank: 1)
!3641 = !DILocation(line: 32, column: 133, scope: !3531, atomGroup: 1125, atomRank: 1)
!3642 = !DILocation(line: 32, column: 123, scope: !3531, atomGroup: 1126, atomRank: 1)
!3643 = !DILocation(line: 32, column: 156, scope: !3531, atomGroup: 1127, atomRank: 1)
!3644 = !DILocation(line: 32, column: 182, scope: !3531, atomGroup: 1128, atomRank: 2)
!3645 = !DILocation(line: 32, column: 170, scope: !3531, atomGroup: 1128, atomRank: 1)
!3646 = !DILocation(line: 32, column: 200, scope: !3531, atomGroup: 1129, atomRank: 2)
!3647 = !DILocation(line: 32, column: 195, scope: !3531, atomGroup: 1129, atomRank: 1)
!3648 = !DILocation(line: 32, column: 214, scope: !3531, atomGroup: 1130, atomRank: 1)
!3649 = !DILocation(line: 33, column: 1, scope: !3513, atomGroup: 39, atomRank: 1)
!3650 = distinct !DISubprogram(name: "td_remesh_top", scope: !8, file: !8, line: 252, type: !3651, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3661, keyInstructions: true)
!3651 = !DISubroutineType(cc: DW_CC_nocall, types: !3652)
!3652 = !{!5, !25, !165, !165, !3653, !2341, !137}
!3653 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3654, size: 64)
!3654 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !3655)
!3655 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdSoil", file: !8, line: 31, baseType: !3656)
!3656 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 31, size: 256, elements: !3657)
!3657 = !{!3658, !3659, !3660}
!3658 = !DIDerivedType(tag: DW_TAG_member, name: "cb", scope: !3656, file: !8, line: 31, baseType: !2341, size: 64)
!3659 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !3656, file: !8, line: 31, baseType: !137, size: 64, offset: 64)
!3660 = !DIDerivedType(tag: DW_TAG_member, name: "rgb", scope: !3656, file: !8, line: 31, baseType: !193, size: 96, offset: 128)
!3661 = !{!3662, !3663, !3664, !3665, !3666, !3667, !3668, !3669, !3670, !3671, !3672, !3673, !3674, !3678, !3681, !3682, !3683, !3686}
!3662 = !DILocalVariable(name: "t", arg: 1, scope: !3650, file: !8, line: 252, type: !25)
!3663 = !DILocalVariable(name: "v", arg: 2, scope: !3650, file: !8, line: 252, type: !165)
!3664 = !DILocalVariable(name: "box", arg: 3, scope: !3650, file: !8, line: 252, type: !165)
!3665 = !DILocalVariable(name: "soil", arg: 4, scope: !3650, file: !8, line: 252, type: !3653)
!3666 = !DILocalVariable(name: "cb", arg: 5, scope: !3650, file: !8, line: 252, type: !2341)
!3667 = !DILocalVariable(name: "user", arg: 6, scope: !3650, file: !8, line: 252, type: !137)
!3668 = !DILocalVariable(name: "i", scope: !3650, file: !8, line: 253, type: !5)
!3669 = !DILocalVariable(name: "b", scope: !3650, file: !8, line: 253, type: !110)
!3670 = !DILocalVariable(name: "x0", scope: !3650, file: !8, line: 253, type: !16)
!3671 = !DILocalVariable(name: "x1", scope: !3650, file: !8, line: 253, type: !16)
!3672 = !DILocalVariable(name: "z0", scope: !3650, file: !8, line: 253, type: !16)
!3673 = !DILocalVariable(name: "z1", scope: !3650, file: !8, line: 253, type: !16)
!3674 = !DILocalVariable(name: "s", scope: !3675, file: !8, line: 257, type: !202)
!3675 = distinct !DILexicalBlock(scope: !3676, file: !8, line: 256, column: 25)
!3676 = distinct !DILexicalBlock(scope: !3677, file: !8, line: 256, column: 2)
!3677 = distinct !DILexicalBlock(scope: !3650, file: !8, line: 256, column: 2)
!3678 = !DILocalVariable(name: "lo", scope: !3679, file: !8, line: 259, type: !16)
!3679 = distinct !DILexicalBlock(scope: !3680, file: !8, line: 258, column: 41)
!3680 = distinct !DILexicalBlock(scope: !3675, file: !8, line: 258, column: 6)
!3681 = !DILocalVariable(name: "hi", scope: !3679, file: !8, line: 259, type: !16)
!3682 = !DILocalVariable(name: "slack", scope: !3679, file: !8, line: 259, type: !16)
!3683 = !DILocalVariable(name: "j", scope: !3684, file: !8, line: 262, type: !5)
!3684 = distinct !DILexicalBlock(scope: !3685, file: !8, line: 260, column: 40)
!3685 = distinct !DILexicalBlock(scope: !3679, file: !8, line: 260, column: 7)
!3686 = !DILocalVariable(name: "next", scope: !3687, file: !8, line: 262, type: !3690)
!3687 = distinct !DILexicalBlock(scope: !3688, file: !8, line: 262, column: 34)
!3688 = distinct !DILexicalBlock(scope: !3689, file: !8, line: 262, column: 11)
!3689 = distinct !DILexicalBlock(scope: !3684, file: !8, line: 262, column: 11)
!3690 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdNext", file: !8, line: 244, baseType: !3691)
!3691 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 244, size: 384, elements: !3692)
!3692 = !{!3693, !3694, !3695, !3696, !3697, !3698}
!3693 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !3691, file: !8, line: 244, baseType: !25, size: 64)
!3694 = !DIDerivedType(tag: DW_TAG_member, name: "cb", scope: !3691, file: !8, line: 244, baseType: !2341, size: 64, offset: 64)
!3695 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !3691, file: !8, line: 244, baseType: !137, size: 64, offset: 128)
!3696 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !3691, file: !8, line: 244, baseType: !165, size: 64, offset: 192)
!3697 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !3691, file: !8, line: 244, baseType: !5, size: 32, offset: 256)
!3698 = !DIDerivedType(tag: DW_TAG_member, name: "soil", scope: !3691, file: !8, line: 244, baseType: !3653, size: 64, offset: 320)
!3699 = !DILocation(line: 0, scope: !199, inlinedAt: !3700)
!3700 = distinct !DILocation(line: 257, column: 31, scope: !3675)
!3701 = distinct !DIAssignID()
!3702 = !DILocation(line: 0, scope: !3687)
!3703 = !DILocation(line: 0, scope: !3650)
!3704 = !DILocation(line: 254, column: 6, scope: !3705, atomGroup: 1, atomRank: 2)
!3705 = distinct !DILexicalBlock(scope: !3650, file: !8, line: 254, column: 5)
!3706 = !DILocation(line: 254, column: 7, scope: !3705, atomGroup: 1, atomRank: 1)
!3707 = !DILocation(line: 254, column: 13, scope: !3705)
!3708 = !DILocation(line: 254, column: 10, scope: !3705, atomGroup: 2, atomRank: 2)
!3709 = !DILocation(line: 254, column: 20, scope: !3705, atomGroup: 2, atomRank: 1)
!3710 = !DILocation(line: 254, column: 26, scope: !3705)
!3711 = !DILocation(line: 254, column: 23, scope: !3705, atomGroup: 3, atomRank: 2)
!3712 = !DILocation(line: 254, column: 20, scope: !3705, atomGroup: 3, atomRank: 1)
!3713 = !DILocation(line: 255, column: 12, scope: !3650)
!3714 = !DILocation(line: 255, column: 24, scope: !3650)
!3715 = !DILocation(line: 255, column: 30, scope: !3650)
!3716 = !DILocation(line: 0, scope: !215, inlinedAt: !3717)
!3717 = distinct !DILocation(line: 255, column: 17, scope: !3650)
!3718 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3717, atomGroup: 2, atomRank: 2)
!3719 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3717, atomGroup: 2, atomRank: 1)
!3720 = !DILocation(line: 0, scope: !215, inlinedAt: !3721)
!3721 = distinct !DILocation(line: 255, column: 5, scope: !3650)
!3722 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3721, atomGroup: 2, atomRank: 2)
!3723 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3721, atomGroup: 2, atomRank: 1)
!3724 = !DILocation(line: 0, scope: !229, inlinedAt: !3725)
!3725 = distinct !DILocation(line: 255, column: 53, scope: !3650)
!3726 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3725, atomGroup: 2, atomRank: 2)
!3727 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3725, atomGroup: 2, atomRank: 1)
!3728 = !DILocation(line: 0, scope: !229, inlinedAt: !3729)
!3729 = distinct !DILocation(line: 255, column: 41, scope: !3650)
!3730 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3729, atomGroup: 2, atomRank: 2)
!3731 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3729, atomGroup: 2, atomRank: 1)
!3732 = !DILocation(line: 255, column: 84, scope: !3650)
!3733 = !DILocation(line: 255, column: 96, scope: !3650)
!3734 = !DILocation(line: 255, column: 102, scope: !3650)
!3735 = !DILocation(line: 0, scope: !215, inlinedAt: !3736)
!3736 = distinct !DILocation(line: 255, column: 89, scope: !3650)
!3737 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3736, atomGroup: 2, atomRank: 2)
!3738 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3736, atomGroup: 2, atomRank: 1)
!3739 = !DILocation(line: 0, scope: !215, inlinedAt: !3740)
!3740 = distinct !DILocation(line: 255, column: 77, scope: !3650)
!3741 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3740, atomGroup: 2, atomRank: 2)
!3742 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3740, atomGroup: 2, atomRank: 1)
!3743 = !DILocation(line: 0, scope: !229, inlinedAt: !3744)
!3744 = distinct !DILocation(line: 255, column: 125, scope: !3650)
!3745 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3744, atomGroup: 2, atomRank: 2)
!3746 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3744, atomGroup: 2, atomRank: 1)
!3747 = !DILocation(line: 0, scope: !229, inlinedAt: !3748)
!3748 = distinct !DILocation(line: 255, column: 113, scope: !3650)
!3749 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3748, atomGroup: 2, atomRank: 2)
!3750 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3748, atomGroup: 2, atomRank: 1)
!3751 = !DILocation(line: 256, column: 11, scope: !3676, atomGroup: 1106, atomRank: 1)
!3752 = !DILocation(line: 256, column: 2, scope: !3677, atomGroup: 1107, atomRank: 1)
!3753 = !DILocation(line: 257, column: 19, scope: !3675, atomGroup: 12, atomRank: 2)
!3754 = !DILocation(line: 0, scope: !3675)
!3755 = !DILocation(line: 44, column: 17, scope: !199, inlinedAt: !3700)
!3756 = !DILocation(line: 44, column: 23, scope: !199, inlinedAt: !3700)
!3757 = !DILocation(line: 0, scope: !215, inlinedAt: !3758)
!3758 = distinct !DILocation(line: 44, column: 7, scope: !199, inlinedAt: !3700)
!3759 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3758, atomGroup: 2, atomRank: 2)
!3760 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3758, atomGroup: 2, atomRank: 1)
!3761 = !DILocation(line: 44, column: 30, scope: !199, inlinedAt: !3700)
!3762 = !DILocation(line: 44, column: 26, scope: !199, inlinedAt: !3700, atomGroup: 1, atomRank: 2)
!3763 = !DILocation(line: 44, column: 47, scope: !199, inlinedAt: !3700)
!3764 = !DILocation(line: 44, column: 53, scope: !199, inlinedAt: !3700)
!3765 = !DILocation(line: 0, scope: !215, inlinedAt: !3766)
!3766 = distinct !DILocation(line: 44, column: 37, scope: !199, inlinedAt: !3700)
!3767 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3766, atomGroup: 2, atomRank: 2)
!3768 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3766, atomGroup: 2, atomRank: 1)
!3769 = !DILocation(line: 44, column: 56, scope: !199, inlinedAt: !3700, atomGroup: 2, atomRank: 2)
!3770 = !DILocation(line: 0, scope: !229, inlinedAt: !3771)
!3771 = distinct !DILocation(line: 44, column: 67, scope: !199, inlinedAt: !3700)
!3772 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3771, atomGroup: 2, atomRank: 2)
!3773 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3771, atomGroup: 2, atomRank: 1)
!3774 = !DILocation(line: 44, column: 86, scope: !199, inlinedAt: !3700, atomGroup: 3, atomRank: 2)
!3775 = !DILocation(line: 0, scope: !229, inlinedAt: !3776)
!3776 = distinct !DILocation(line: 44, column: 97, scope: !199, inlinedAt: !3700)
!3777 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3776, atomGroup: 2, atomRank: 2)
!3778 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3776, atomGroup: 2, atomRank: 1)
!3779 = !DILocation(line: 44, column: 116, scope: !199, inlinedAt: !3700, atomGroup: 4, atomRank: 2)
!3780 = !DILocation(line: 258, column: 8, scope: !3680, atomGroup: 13, atomRank: 2)
!3781 = !DILocation(line: 258, column: 13, scope: !3680, atomGroup: 13, atomRank: 1)
!3782 = !DILocation(line: 259, column: 20, scope: !3679)
!3783 = !DILocation(line: 259, column: 32, scope: !3679)
!3784 = !DILocation(line: 259, column: 38, scope: !3679)
!3785 = !DILocation(line: 0, scope: !215, inlinedAt: !3786)
!3786 = distinct !DILocation(line: 259, column: 25, scope: !3679)
!3787 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3786, atomGroup: 2, atomRank: 2)
!3788 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3786, atomGroup: 2, atomRank: 1)
!3789 = !DILocation(line: 0, scope: !215, inlinedAt: !3790)
!3790 = distinct !DILocation(line: 259, column: 13, scope: !3679)
!3791 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3790, atomGroup: 2, atomRank: 2)
!3792 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3790, atomGroup: 2, atomRank: 1)
!3793 = !DILocation(line: 0, scope: !3679)
!3794 = !DILocation(line: 0, scope: !229, inlinedAt: !3795)
!3795 = distinct !DILocation(line: 259, column: 61, scope: !3679)
!3796 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3795, atomGroup: 2, atomRank: 2)
!3797 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3795, atomGroup: 2, atomRank: 1)
!3798 = !DILocation(line: 0, scope: !229, inlinedAt: !3799)
!3799 = distinct !DILocation(line: 259, column: 49, scope: !3679)
!3800 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !3799, atomGroup: 2, atomRank: 2)
!3801 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !3799, atomGroup: 2, atomRank: 1)
!3802 = !DILocation(line: 259, column: 98, scope: !3679)
!3803 = !DILocation(line: 259, column: 89, scope: !3679)
!3804 = !DILocation(line: 259, column: 111, scope: !3679)
!3805 = !DILocation(line: 259, column: 102, scope: !3679)
!3806 = !DILocation(line: 259, column: 101, scope: !3679)
!3807 = !DILocation(line: 259, column: 120, scope: !3679)
!3808 = !DILocation(line: 0, scope: !229, inlinedAt: !3809)
!3809 = distinct !DILocation(line: 259, column: 122, scope: !3679)
!3810 = !DILocation(line: 259, column: 121, scope: !3679)
!3811 = !DILocation(line: 259, column: 115, scope: !3679)
!3812 = !DILocation(line: 259, column: 156, scope: !3679)
!3813 = !DILocation(line: 259, column: 142, scope: !3679)
!3814 = !DILocation(line: 259, column: 161, scope: !3679, atomGroup: 19, atomRank: 2)
!3815 = !DILocation(line: 260, column: 14, scope: !3685)
!3816 = !DILocation(line: 260, column: 16, scope: !3685)
!3817 = !DILocation(line: 260, column: 9, scope: !3685, atomGroup: 20, atomRank: 2)
!3818 = !DILocation(line: 260, column: 22, scope: !3685, atomGroup: 20, atomRank: 1)
!3819 = !DILocation(line: 256, column: 15, scope: !3676)
!3820 = !DILocation(line: 262, column: 11, scope: !3689, atomGroup: 24, atomRank: 1)
!3821 = !DILocation(line: 262, scope: !3689, atomGroup: 22, atomRank: 1)
!3822 = !DILocation(line: 0, scope: !3684)
!3823 = !DILocation(line: 262, column: 24, scope: !3688)
!3824 = !DILocation(line: 262, column: 20, scope: !3688, atomGroup: 23, atomRank: 1)
!3825 = !DILocation(line: 262, column: 35, scope: !3687)
!3826 = !DILocation(line: 262, column: 47, scope: !3687, atomGroup: 25, atomRank: 1)
!3827 = distinct !DIAssignID()
!3828 = distinct !DIAssignID()
!3829 = distinct !DIAssignID()
!3830 = distinct !DIAssignID()
!3831 = !DILocation(line: 262, column: 63, scope: !3687, atomGroup: 25, atomRank: 2)
!3832 = distinct !DIAssignID()
!3833 = !DILocation(line: 262, column: 47, scope: !3687)
!3834 = distinct !DIAssignID()
!3835 = distinct !DIAssignID()
!3836 = !DILocation(line: 262, column: 90, scope: !3837)
!3837 = distinct !DILexicalBlock(scope: !3687, file: !8, line: 262, column: 75)
!3838 = !DILocation(line: 262, column: 75, scope: !3837)
!3839 = !DILocation(line: 262, column: 75, scope: !3837, atomGroup: 26, atomRank: 2)
!3840 = !DILocation(line: 262, column: 142, scope: !3688)
!3841 = !DILocation(line: 256, column: 22, scope: !3676, atomGroup: 31, atomRank: 2)
!3842 = !DILocation(line: 256, column: 11, scope: !3676, atomGroup: 10, atomRank: 1)
!3843 = !DILocation(line: 256, column: 2, scope: !3677, atomGroup: 11, atomRank: 1)
!3844 = distinct !{!3844, !3845, !3846}
!3845 = !DILocation(line: 256, column: 2, scope: !3677)
!3846 = !DILocation(line: 266, column: 2, scope: !3677)
!3847 = !DILocation(line: 268, column: 1, scope: !3650, atomGroup: 34, atomRank: 1)
!3848 = distinct !DISubprogram(name: "td_remesh_one", scope: !8, file: !8, line: 167, type: !3849, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3851, keyInstructions: true)
!3849 = !DISubroutineType(cc: DW_CC_nocall, types: !3850)
!3850 = !{!5, !202, !165, !165, !3653, !2341, !137}
!3851 = !{!3852, !3853, !3854, !3855, !3856, !3857, !3858, !3863, !3864, !3865, !3866, !3867, !3868, !3869, !3870, !3871, !3872, !3873, !3874, !3875, !3876, !3877, !3878, !3879, !3880, !3881, !3882, !3883, !3884, !3885, !3886, !3887, !3888, !3889, !3890, !3891, !3892, !3893, !3894, !3895, !3899, !3902, !3903, !3904, !3908, !3909, !3910, !3911, !3915, !3916, !3919, !3920, !3921, !3922, !3923, !3927, !3928, !3929, !3930, !3934, !3935, !3939, !3940, !3941, !3945, !3949, !3950, !3954, !3958, !3959, !3960, !3961, !3964, !3965, !3966, !3968, !3969}
!3852 = !DILocalVariable(name: "s", arg: 1, scope: !3848, file: !8, line: 167, type: !202)
!3853 = !DILocalVariable(name: "tri", arg: 2, scope: !3848, file: !8, line: 167, type: !165)
!3854 = !DILocalVariable(name: "box", arg: 3, scope: !3848, file: !8, line: 167, type: !165)
!3855 = !DILocalVariable(name: "soil", arg: 4, scope: !3848, file: !8, line: 167, type: !3653)
!3856 = !DILocalVariable(name: "cb", arg: 5, scope: !3848, file: !8, line: 167, type: !2341)
!3857 = !DILocalVariable(name: "user", arg: 6, scope: !3848, file: !8, line: 167, type: !137)
!3858 = !DILocalVariable(name: "rem", scope: !3848, file: !8, line: 168, type: !3859)
!3859 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 7680, elements: !3860)
!3860 = !{!3861, !3862}
!3861 = !DISubrange(count: 20)
!3862 = !DISubrange(count: 12)
!3863 = !DILocalVariable(name: "p", scope: !3848, file: !8, line: 168, type: !3859)
!3864 = !DILocalVariable(name: "q", scope: !3848, file: !8, line: 168, type: !3859)
!3865 = !DILocalVariable(name: "bb", scope: !3848, file: !8, line: 168, type: !110)
!3866 = !DILocalVariable(name: "x0", scope: !3848, file: !8, line: 168, type: !16)
!3867 = !DILocalVariable(name: "x1", scope: !3848, file: !8, line: 168, type: !16)
!3868 = !DILocalVariable(name: "z0", scope: !3848, file: !8, line: 168, type: !16)
!3869 = !DILocalVariable(name: "z1", scope: !3848, file: !8, line: 168, type: !16)
!3870 = !DILocalVariable(name: "wsum", scope: !3848, file: !8, line: 168, type: !16)
!3871 = !DILocalVariable(name: "ux", scope: !3848, file: !8, line: 169, type: !16)
!3872 = !DILocalVariable(name: "uz", scope: !3848, file: !8, line: 169, type: !16)
!3873 = !DILocalVariable(name: "len", scope: !3848, file: !8, line: 169, type: !16)
!3874 = !DILocalVariable(name: "vx", scope: !3848, file: !8, line: 169, type: !16)
!3875 = !DILocalVariable(name: "vz", scope: !3848, file: !8, line: 169, type: !16)
!3876 = !DILocalVariable(name: "a0", scope: !3848, file: !8, line: 169, type: !16)
!3877 = !DILocalVariable(name: "c0", scope: !3848, file: !8, line: 169, type: !16)
!3878 = !DILocalVariable(name: "cuts", scope: !3848, file: !8, line: 169, type: !110)
!3879 = !DILocalVariable(name: "step_s", scope: !3848, file: !8, line: 169, type: !16)
!3880 = !DILocalVariable(name: "step_t", scope: !3848, file: !8, line: 169, type: !16)
!3881 = !DILocalVariable(name: "smin", scope: !3848, file: !8, line: 169, type: !16)
!3882 = !DILocalVariable(name: "smax", scope: !3848, file: !8, line: 169, type: !16)
!3883 = !DILocalVariable(name: "tmin", scope: !3848, file: !8, line: 169, type: !16)
!3884 = !DILocalVariable(name: "tmax", scope: !3848, file: !8, line: 169, type: !16)
!3885 = !DILocalVariable(name: "i", scope: !3848, file: !8, line: 170, type: !5)
!3886 = !DILocalVariable(name: "j", scope: !3848, file: !8, line: 170, type: !5)
!3887 = !DILocalVariable(name: "k", scope: !3848, file: !8, line: 170, type: !5)
!3888 = !DILocalVariable(name: "n", scope: !3848, file: !8, line: 170, type: !5)
!3889 = !DILocalVariable(name: "ns", scope: !3848, file: !8, line: 170, type: !5)
!3890 = !DILocalVariable(name: "nt", scope: !3848, file: !8, line: 170, type: !5)
!3891 = !DILocalVariable(name: "i0", scope: !3848, file: !8, line: 170, type: !5)
!3892 = !DILocalVariable(name: "i1", scope: !3848, file: !8, line: 170, type: !5)
!3893 = !DILocalVariable(name: "j0", scope: !3848, file: !8, line: 170, type: !5)
!3894 = !DILocalVariable(name: "j1", scope: !3848, file: !8, line: 170, type: !5)
!3895 = !DILocalVariable(name: "v", scope: !3896, file: !8, line: 173, type: !165)
!3896 = distinct !DILexicalBlock(scope: !3897, file: !8, line: 173, column: 18)
!3897 = distinct !DILexicalBlock(scope: !3898, file: !8, line: 173, column: 2)
!3898 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 173, column: 2)
!3899 = !DILocalVariable(name: "d0", scope: !3900, file: !8, line: 175, type: !16)
!3900 = distinct !DILexicalBlock(scope: !3901, file: !8, line: 174, column: 13)
!3901 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 174, column: 5)
!3902 = !DILocalVariable(name: "d1", scope: !3900, file: !8, line: 175, type: !16)
!3903 = !DILocalVariable(name: "d2", scope: !3900, file: !8, line: 175, type: !16)
!3904 = !DILocalVariable(name: "lx", scope: !3905, file: !8, line: 183, type: !16)
!3905 = distinct !DILexicalBlock(scope: !3906, file: !8, line: 182, column: 24)
!3906 = distinct !DILexicalBlock(scope: !3907, file: !8, line: 182, column: 2)
!3907 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 182, column: 2)
!3908 = !DILocalVariable(name: "lz", scope: !3905, file: !8, line: 183, type: !16)
!3909 = !DILocalVariable(name: "keep", scope: !3905, file: !8, line: 183, type: !5)
!3910 = !DILocalVariable(name: "m", scope: !3905, file: !8, line: 183, type: !5)
!3911 = !DILocalVariable(name: "a", scope: !3912, file: !8, line: 192, type: !16)
!3912 = distinct !DILexicalBlock(scope: !3913, file: !8, line: 192, column: 18)
!3913 = distinct !DILexicalBlock(scope: !3914, file: !8, line: 192, column: 2)
!3914 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 192, column: 2)
!3915 = !DILocalVariable(name: "c", scope: !3912, file: !8, line: 192, type: !16)
!3916 = !DILocalVariable(name: "bs0", scope: !3917, file: !8, line: 199, type: !16)
!3917 = distinct !DILexicalBlock(scope: !3918, file: !8, line: 198, column: 9)
!3918 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 198, column: 5)
!3919 = !DILocalVariable(name: "bs1", scope: !3917, file: !8, line: 199, type: !16)
!3920 = !DILocalVariable(name: "bt0", scope: !3917, file: !8, line: 199, type: !16)
!3921 = !DILocalVariable(name: "bt1", scope: !3917, file: !8, line: 199, type: !16)
!3922 = !DILocalVariable(name: "e", scope: !3917, file: !8, line: 199, type: !5)
!3923 = !DILocalVariable(name: "x", scope: !3924, file: !8, line: 200, type: !16)
!3924 = distinct !DILexicalBlock(scope: !3925, file: !8, line: 200, column: 19)
!3925 = distinct !DILexicalBlock(scope: !3926, file: !8, line: 200, column: 3)
!3926 = distinct !DILexicalBlock(scope: !3917, file: !8, line: 200, column: 3)
!3927 = !DILocalVariable(name: "z", scope: !3924, file: !8, line: 200, type: !16)
!3928 = !DILocalVariable(name: "a", scope: !3924, file: !8, line: 200, type: !16)
!3929 = !DILocalVariable(name: "c", scope: !3924, file: !8, line: 200, type: !16)
!3930 = !DILocalVariable(name: "mi", scope: !3931, file: !8, line: 207, type: !5)
!3931 = distinct !DILexicalBlock(scope: !3932, file: !8, line: 206, column: 21)
!3932 = distinct !DILexicalBlock(scope: !3933, file: !8, line: 206, column: 2)
!3933 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 206, column: 2)
!3934 = !DILocalVariable(name: "row", scope: !3931, file: !8, line: 207, type: !3859)
!3935 = !DILocalVariable(name: "g", scope: !3931, file: !8, line: 207, type: !3936)
!3936 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 3264, elements: !3937)
!3937 = !{!1852, !195, !3938}
!3938 = !DISubrange(count: 17)
!3939 = !DILocalVariable(name: "s0", scope: !3931, file: !8, line: 208, type: !16)
!3940 = !DILocalVariable(name: "s1", scope: !3931, file: !8, line: 208, type: !16)
!3941 = !DILocalVariable(name: "tt", scope: !3942, file: !8, line: 212, type: !16)
!3942 = distinct !DILexicalBlock(scope: !3943, file: !8, line: 211, column: 24)
!3943 = distinct !DILexicalBlock(scope: !3944, file: !8, line: 211, column: 3)
!3944 = distinct !DILexicalBlock(scope: !3931, file: !8, line: 211, column: 3)
!3945 = !DILocalVariable(name: "t0", scope: !3946, file: !8, line: 216, type: !16)
!3946 = distinct !DILexicalBlock(scope: !3947, file: !8, line: 215, column: 22)
!3947 = distinct !DILexicalBlock(scope: !3948, file: !8, line: 215, column: 3)
!3948 = distinct !DILexicalBlock(scope: !3931, file: !8, line: 215, column: 3)
!3949 = !DILocalVariable(name: "t1", scope: !3946, file: !8, line: 216, type: !16)
!3950 = !DILocalVariable(name: "f", scope: !3946, file: !8, line: 216, type: !3951)
!3951 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 256, elements: !3952)
!3952 = !{!3953}
!3953 = !DISubrange(count: 8)
!3954 = !DILocalVariable(name: "c", scope: !3946, file: !8, line: 216, type: !3955)
!3955 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 352, elements: !3956)
!3956 = !{!3957}
!3957 = !DISubrange(count: 11)
!3958 = !DILocalVariable(name: "m", scope: !3946, file: !8, line: 217, type: !5)
!3959 = !DILocalVariable(name: "k2", scope: !3946, file: !8, line: 217, type: !5)
!3960 = !DILocalVariable(name: "e", scope: !3946, file: !8, line: 217, type: !5)
!3961 = !DILocalVariable(name: "nx", scope: !3962, file: !8, line: 222, type: !16)
!3962 = distinct !DILexicalBlock(scope: !3963, file: !8, line: 221, column: 70)
!3963 = distinct !DILexicalBlock(scope: !3946, file: !8, line: 221, column: 7)
!3964 = !DILocalVariable(name: "nz", scope: !3962, file: !8, line: 222, type: !16)
!3965 = !DILocalVariable(name: "cut", scope: !3962, file: !8, line: 222, type: !16)
!3966 = !DILocalVariable(name: "nx", scope: !3967, file: !8, line: 230, type: !16)
!3967 = distinct !DILexicalBlock(scope: !3963, file: !8, line: 229, column: 9)
!3968 = !DILocalVariable(name: "nz", scope: !3967, file: !8, line: 230, type: !16)
!3969 = !DILocalVariable(name: "cut", scope: !3967, file: !8, line: 230, type: !16)
!3970 = distinct !DIAssignID()
!3971 = !DILocation(line: 0, scope: !3848)
!3972 = distinct !DIAssignID()
!3973 = distinct !DIAssignID()
!3974 = !DILocation(line: 0, scope: !199, inlinedAt: !3975)
!3975 = distinct !DILocation(line: 172, column: 2, scope: !3848)
!3976 = distinct !DIAssignID()
!3977 = distinct !DIAssignID()
!3978 = !DILocation(line: 0, scope: !3931)
!3979 = distinct !DIAssignID()
!3980 = distinct !DIAssignID()
!3981 = !DILocation(line: 0, scope: !3946)
!3982 = distinct !DIAssignID()
!3983 = !DILocation(line: 168, column: 2, scope: !3848)
!3984 = !DILocation(line: 169, column: 14, scope: !3848)
!3985 = !DILocation(line: 169, column: 20, scope: !3848)
!3986 = !DILocation(line: 169, column: 16, scope: !3848, atomGroup: 2, atomRank: 2)
!3987 = !DILocation(line: 169, column: 29, scope: !3848)
!3988 = !DILocation(line: 169, column: 35, scope: !3848)
!3989 = !DILocation(line: 169, column: 31, scope: !3848, atomGroup: 3, atomRank: 2)
!3990 = !DILocation(line: 169, column: 50, scope: !3848)
!3991 = !DILocation(line: 169, column: 56, scope: !3848)
!3992 = !DILocation(line: 169, column: 53, scope: !3848)
!3993 = !DILocation(line: 169, column: 42, scope: !3848, atomGroup: 4, atomRank: 2)
!3994 = !DILocation(line: 169, column: 2, scope: !3848)
!3995 = !DILocation(line: 171, column: 12, scope: !3848)
!3996 = !DILocation(line: 171, column: 26, scope: !3848)
!3997 = !DILocation(line: 171, column: 34, scope: !3848)
!3998 = !DILocation(line: 0, scope: !215, inlinedAt: !3999)
!3999 = distinct !DILocation(line: 171, column: 19, scope: !3848)
!4000 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !3999, atomGroup: 2, atomRank: 2)
!4001 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !3999, atomGroup: 2, atomRank: 1)
!4002 = !DILocation(line: 0, scope: !215, inlinedAt: !4003)
!4003 = distinct !DILocation(line: 171, column: 5, scope: !3848)
!4004 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4003, atomGroup: 2, atomRank: 2)
!4005 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4003, atomGroup: 2, atomRank: 1)
!4006 = !DILocation(line: 0, scope: !229, inlinedAt: !4007)
!4007 = distinct !DILocation(line: 171, column: 61, scope: !3848)
!4008 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4007, atomGroup: 2, atomRank: 2)
!4009 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4007, atomGroup: 2, atomRank: 1)
!4010 = !DILocation(line: 0, scope: !229, inlinedAt: !4011)
!4011 = distinct !DILocation(line: 171, column: 47, scope: !3848)
!4012 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4011, atomGroup: 2, atomRank: 2)
!4013 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4011, atomGroup: 2, atomRank: 1)
!4014 = !DILocation(line: 171, column: 96, scope: !3848)
!4015 = !DILocation(line: 171, column: 110, scope: !3848)
!4016 = !DILocation(line: 171, column: 118, scope: !3848)
!4017 = !DILocation(line: 0, scope: !215, inlinedAt: !4018)
!4018 = distinct !DILocation(line: 171, column: 103, scope: !3848)
!4019 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4018, atomGroup: 2, atomRank: 2)
!4020 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4018, atomGroup: 2, atomRank: 1)
!4021 = !DILocation(line: 0, scope: !215, inlinedAt: !4022)
!4022 = distinct !DILocation(line: 171, column: 89, scope: !3848)
!4023 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4022, atomGroup: 2, atomRank: 2)
!4024 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4022, atomGroup: 2, atomRank: 1)
!4025 = !DILocation(line: 0, scope: !229, inlinedAt: !4026)
!4026 = distinct !DILocation(line: 171, column: 145, scope: !3848)
!4027 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4026, atomGroup: 2, atomRank: 2)
!4028 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4026, atomGroup: 2, atomRank: 1)
!4029 = !DILocation(line: 0, scope: !229, inlinedAt: !4030)
!4030 = distinct !DILocation(line: 171, column: 131, scope: !3848)
!4031 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4030, atomGroup: 2, atomRank: 2)
!4032 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4030, atomGroup: 2, atomRank: 1)
!4033 = !DILocation(line: 44, column: 17, scope: !199, inlinedAt: !3975)
!4034 = !DILocation(line: 44, column: 23, scope: !199, inlinedAt: !3975)
!4035 = !DILocation(line: 0, scope: !215, inlinedAt: !4036)
!4036 = distinct !DILocation(line: 44, column: 7, scope: !199, inlinedAt: !3975)
!4037 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4036, atomGroup: 2, atomRank: 2)
!4038 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4036, atomGroup: 2, atomRank: 1)
!4039 = !DILocation(line: 44, column: 30, scope: !199, inlinedAt: !3975)
!4040 = !DILocation(line: 44, column: 26, scope: !199, inlinedAt: !3975, atomGroup: 1, atomRank: 2)
!4041 = !DILocation(line: 44, column: 47, scope: !199, inlinedAt: !3975)
!4042 = !DILocation(line: 44, column: 53, scope: !199, inlinedAt: !3975)
!4043 = !DILocation(line: 0, scope: !215, inlinedAt: !4044)
!4044 = distinct !DILocation(line: 44, column: 37, scope: !199, inlinedAt: !3975)
!4045 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4044, atomGroup: 2, atomRank: 2)
!4046 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4044, atomGroup: 2, atomRank: 1)
!4047 = !DILocation(line: 44, column: 56, scope: !199, inlinedAt: !3975, atomGroup: 2, atomRank: 2)
!4048 = !DILocation(line: 0, scope: !229, inlinedAt: !4049)
!4049 = distinct !DILocation(line: 44, column: 67, scope: !199, inlinedAt: !3975)
!4050 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4049, atomGroup: 2, atomRank: 2)
!4051 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4049, atomGroup: 2, atomRank: 1)
!4052 = !DILocation(line: 44, column: 86, scope: !199, inlinedAt: !3975, atomGroup: 3, atomRank: 2)
!4053 = !DILocation(line: 0, scope: !229, inlinedAt: !4054)
!4054 = distinct !DILocation(line: 44, column: 97, scope: !199, inlinedAt: !3975)
!4055 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4054, atomGroup: 2, atomRank: 2)
!4056 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4054, atomGroup: 2, atomRank: 1)
!4057 = !DILocation(line: 44, column: 116, scope: !199, inlinedAt: !3975, atomGroup: 4, atomRank: 2)
!4058 = !DILocation(line: 172, column: 23, scope: !4059, atomGroup: 10, atomRank: 2)
!4059 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 172, column: 21)
!4060 = !DILocation(line: 172, column: 30, scope: !4059, atomGroup: 10, atomRank: 1)
!4061 = !DILocation(line: 173, column: 2, scope: !3898, atomGroup: 749, atomRank: 1)
!4062 = !DILocation(line: 173, column: 36, scope: !3896, atomGroup: 18, atomRank: 2)
!4063 = !DILocation(line: 0, scope: !3896)
!4064 = !DILocation(line: 173, column: 56, scope: !4065)
!4065 = distinct !DILexicalBlock(scope: !3896, file: !8, line: 173, column: 45)
!4066 = !DILocation(line: 0, scope: !265, inlinedAt: !4067)
!4067 = distinct !DILocation(line: 173, column: 46, scope: !4065)
!4068 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !4067)
!4069 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !4067)
!4070 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !4067, atomGroup: 2, atomRank: 2)
!4071 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !4067, atomGroup: 2, atomRank: 1)
!4072 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !4067)
!4073 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !4067)
!4074 = !DILocation(line: 173, column: 61, scope: !4065, atomGroup: 19, atomRank: 1)
!4075 = !DILocation(line: 173, column: 74, scope: !4065)
!4076 = !DILocation(line: 0, scope: !265, inlinedAt: !4077)
!4077 = distinct !DILocation(line: 173, column: 64, scope: !4065)
!4078 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !4077)
!4079 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !4077)
!4080 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !4077, atomGroup: 2, atomRank: 2)
!4081 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !4077, atomGroup: 2, atomRank: 1)
!4082 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !4077)
!4083 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !4077)
!4084 = !DILocation(line: 173, column: 79, scope: !4065, atomGroup: 20, atomRank: 1)
!4085 = !DILocation(line: 173, column: 92, scope: !4065)
!4086 = !DILocation(line: 0, scope: !265, inlinedAt: !4087)
!4087 = distinct !DILocation(line: 173, column: 82, scope: !4065)
!4088 = !DILocation(line: 37, column: 214, scope: !265, inlinedAt: !4087)
!4089 = !DILocation(line: 37, column: 358, scope: !265, inlinedAt: !4087)
!4090 = !DILocation(line: 37, column: 368, scope: !265, inlinedAt: !4087, atomGroup: 2, atomRank: 2)
!4091 = !DILocation(line: 37, column: 373, scope: !265, inlinedAt: !4087, atomGroup: 2, atomRank: 1)
!4092 = !DILocation(line: 37, column: 375, scope: !265, inlinedAt: !4087)
!4093 = !DILocation(line: 37, column: 383, scope: !265, inlinedAt: !4087)
!4094 = !DILocation(line: 173, column: 79, scope: !4065, atomGroup: 21, atomRank: 1)
!4095 = !DILocation(line: 173, column: 125, scope: !3896)
!4096 = !DILocation(line: 173, column: 130, scope: !3896)
!4097 = !DILocation(line: 173, column: 135, scope: !3896)
!4098 = !DILocalVariable(name: "s", arg: 1, scope: !4099, file: !8, line: 103, type: !202)
!4099 = distinct !DISubprogram(name: "td_weight", scope: !8, file: !8, line: 103, type: !4100, scopeLine: 103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4102, keyInstructions: true)
!4100 = !DISubroutineType(types: !4101)
!4101 = !{!16, !202, !16, !16, !16}
!4102 = !{!4098, !4103, !4104, !4105, !4106, !4107, !4108}
!4103 = !DILocalVariable(name: "x", arg: 2, scope: !4099, file: !8, line: 103, type: !16)
!4104 = !DILocalVariable(name: "y", arg: 3, scope: !4099, file: !8, line: 103, type: !16)
!4105 = !DILocalVariable(name: "z", arg: 4, scope: !4099, file: !8, line: 103, type: !16)
!4106 = !DILocalVariable(name: "dy", scope: !4099, file: !8, line: 104, type: !16)
!4107 = !DILocalVariable(name: "up", scope: !4099, file: !8, line: 104, type: !16)
!4108 = !DILocalVariable(name: "down", scope: !4099, file: !8, line: 104, type: !16)
!4109 = !DILocation(line: 0, scope: !4099, inlinedAt: !4110)
!4110 = distinct !DILocation(line: 173, column: 113, scope: !3896)
!4111 = !DILocation(line: 104, column: 17, scope: !4099, inlinedAt: !4110)
!4112 = !DILocation(line: 104, column: 23, scope: !4099, inlinedAt: !4110)
!4113 = !DILocation(line: 104, column: 32, scope: !4099, inlinedAt: !4110)
!4114 = !DILocation(line: 104, column: 28, scope: !4099, inlinedAt: !4110)
!4115 = !DILocation(line: 104, column: 25, scope: !4099, inlinedAt: !4110)
!4116 = !DILocation(line: 104, column: 19, scope: !4099, inlinedAt: !4110)
!4117 = !DILocation(line: 104, column: 39, scope: !4099, inlinedAt: !4110)
!4118 = !DILocation(line: 104, column: 48, scope: !4099, inlinedAt: !4110)
!4119 = !DILocation(line: 104, column: 44, scope: !4099, inlinedAt: !4110)
!4120 = !DILocation(line: 104, column: 41, scope: !4099, inlinedAt: !4110)
!4121 = !DILocation(line: 104, column: 35, scope: !4099, inlinedAt: !4110)
!4122 = !DILocation(line: 104, column: 12, scope: !4099, inlinedAt: !4110, atomGroup: 1, atomRank: 2)
!4123 = !DILocation(line: 104, column: 73, scope: !4099, inlinedAt: !4110)
!4124 = !DILocation(line: 104, column: 69, scope: !4099, inlinedAt: !4110)
!4125 = !DILocation(line: 104, column: 74, scope: !4099, inlinedAt: !4110, atomGroup: 2, atomRank: 2)
!4126 = !DILocation(line: 104, column: 95, scope: !4099, inlinedAt: !4110)
!4127 = !DILocation(line: 104, column: 100, scope: !4099, inlinedAt: !4110, atomGroup: 3, atomRank: 2)
!4128 = !DILocation(line: 105, column: 8, scope: !4129, inlinedAt: !4110)
!4129 = distinct !DILexicalBlock(scope: !4099, file: !8, line: 105, column: 5)
!4130 = !DILocation(line: 105, column: 7, scope: !4129, inlinedAt: !4110, atomGroup: 4, atomRank: 2)
!4131 = !DILocation(line: 105, column: 7, scope: !4129, inlinedAt: !4110, atomGroup: 4, atomRank: 1)
!4132 = !DILocation(line: 105, column: 31, scope: !4129, inlinedAt: !4110)
!4133 = !DILocation(line: 105, column: 34, scope: !4129, inlinedAt: !4110)
!4134 = !DILocation(line: 105, column: 38, scope: !4129, inlinedAt: !4110)
!4135 = !DILocation(line: 105, column: 29, scope: !4129, inlinedAt: !4110)
!4136 = !DILocation(line: 0, scope: !1177, inlinedAt: !4137)
!4137 = distinct !DILocation(line: 105, column: 19, scope: !4129, inlinedAt: !4110)
!4138 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !4137, atomGroup: 2, atomRank: 2)
!4139 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !4137, atomGroup: 2, atomRank: 1)
!4140 = !DILocation(line: 105, column: 12, scope: !4129, inlinedAt: !4110, atomGroup: 5, atomRank: 1)
!4141 = !DILocation(line: 106, column: 7, scope: !4142, inlinedAt: !4110, atomGroup: 6, atomRank: 2)
!4142 = distinct !DILexicalBlock(scope: !4099, file: !8, line: 106, column: 5)
!4143 = !DILocation(line: 106, column: 7, scope: !4142, inlinedAt: !4110, atomGroup: 6, atomRank: 1)
!4144 = !DILocation(line: 106, column: 34, scope: !4142, inlinedAt: !4110)
!4145 = !DILocation(line: 106, column: 40, scope: !4142, inlinedAt: !4110)
!4146 = !DILocation(line: 106, column: 30, scope: !4142, inlinedAt: !4110)
!4147 = !DILocation(line: 0, scope: !1177, inlinedAt: !4148)
!4148 = distinct !DILocation(line: 106, column: 20, scope: !4142, inlinedAt: !4110)
!4149 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !4148, atomGroup: 2, atomRank: 2)
!4150 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !4148, atomGroup: 2, atomRank: 1)
!4151 = !DILocation(line: 106, column: 13, scope: !4142, inlinedAt: !4110, atomGroup: 7, atomRank: 1)
!4152 = !DILocation(line: 173, column: 111, scope: !3896, atomGroup: 23, atomRank: 2)
!4153 = !DILocation(line: 173, column: 15, scope: !3897, atomGroup: 24, atomRank: 2)
!4154 = !DILocation(line: 173, column: 11, scope: !3897, atomGroup: 16, atomRank: 1)
!4155 = !DILocation(line: 173, column: 2, scope: !3898, atomGroup: 17, atomRank: 1)
!4156 = distinct !{!4156, !4157, !4158}
!4157 = !DILocation(line: 173, column: 2, scope: !3898)
!4158 = !DILocation(line: 173, column: 141, scope: !3898)
!4159 = !DILocation(line: 174, column: 9, scope: !3901, atomGroup: 26, atomRank: 2)
!4160 = !DILocation(line: 174, column: 9, scope: !3901, atomGroup: 26, atomRank: 1)
!4161 = !DILocation(line: 175, column: 12, scope: !3900)
!4162 = !DILocation(line: 175, column: 33, scope: !3900)
!4163 = !DILocation(line: 175, column: 39, scope: !3900)
!4164 = !DILocation(line: 175, column: 31, scope: !3900)
!4165 = !DILocation(line: 175, column: 25, scope: !3900)
!4166 = !DILocation(line: 175, column: 54, scope: !3900)
!4167 = !DILocation(line: 175, column: 60, scope: !3900)
!4168 = !DILocation(line: 175, column: 52, scope: !3900)
!4169 = !DILocation(line: 175, column: 46, scope: !3900)
!4170 = !DILocation(line: 175, column: 18, scope: !3900, atomGroup: 27, atomRank: 2)
!4171 = !DILocation(line: 0, scope: !3900)
!4172 = !DILocation(line: 175, column: 72, scope: !3900)
!4173 = !DILocation(line: 175, column: 94, scope: !3900)
!4174 = !DILocation(line: 175, column: 101, scope: !3900)
!4175 = !DILocation(line: 175, column: 92, scope: !3900)
!4176 = !DILocation(line: 175, column: 86, scope: !3900)
!4177 = !DILocation(line: 175, column: 116, scope: !3900)
!4178 = !DILocation(line: 175, column: 123, scope: !3900)
!4179 = !DILocation(line: 175, column: 114, scope: !3900)
!4180 = !DILocation(line: 175, column: 108, scope: !3900)
!4181 = !DILocation(line: 175, column: 79, scope: !3900, atomGroup: 28, atomRank: 2)
!4182 = !DILocation(line: 175, column: 135, scope: !3900)
!4183 = !DILocation(line: 175, column: 157, scope: !3900)
!4184 = !DILocation(line: 175, column: 164, scope: !3900)
!4185 = !DILocation(line: 175, column: 155, scope: !3900)
!4186 = !DILocation(line: 175, column: 149, scope: !3900)
!4187 = !DILocation(line: 175, column: 179, scope: !3900)
!4188 = !DILocation(line: 175, column: 186, scope: !3900)
!4189 = !DILocation(line: 175, column: 177, scope: !3900)
!4190 = !DILocation(line: 175, column: 171, scope: !3900)
!4191 = !DILocation(line: 175, column: 142, scope: !3900, atomGroup: 29, atomRank: 2)
!4192 = !DILocation(line: 176, column: 9, scope: !4193, atomGroup: 30, atomRank: 2)
!4193 = distinct !DILexicalBlock(scope: !3900, file: !8, line: 176, column: 6)
!4194 = !DILocation(line: 176, column: 11, scope: !4193, atomGroup: 30, atomRank: 1)
!4195 = !DILocation(line: 176, column: 29, scope: !4193, atomGroup: 33, atomRank: 2)
!4196 = !DILocation(line: 176, column: 31, scope: !4193, atomGroup: 33, atomRank: 1)
!4197 = !DILocation(line: 178, column: 8, scope: !4198, atomGroup: 37, atomRank: 2)
!4198 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 178, column: 5)
!4199 = !DILocation(line: 178, column: 8, scope: !4198, atomGroup: 37, atomRank: 1)
!4200 = !DILocation(line: 179, column: 23, scope: !3848)
!4201 = !DILocation(line: 179, column: 32, scope: !3848)
!4202 = !DILocation(line: 179, column: 26, scope: !3848, atomGroup: 45, atomRank: 2)
!4203 = !DILocation(line: 179, column: 53, scope: !3848)
!4204 = !DILocation(line: 179, column: 47, scope: !3848, atomGroup: 46, atomRank: 2)
!4205 = !DILocation(line: 180, column: 12, scope: !3848, atomGroup: 47, atomRank: 2)
!4206 = !DILocation(line: 180, column: 9, scope: !3848, atomGroup: 47, atomRank: 1)
!4207 = distinct !DIAssignID()
!4208 = !DILocation(line: 180, column: 28, scope: !3848)
!4209 = !DILocation(line: 180, column: 32, scope: !3848, atomGroup: 48, atomRank: 2)
!4210 = !DILocation(line: 180, column: 18, scope: !3848)
!4211 = !DILocation(line: 180, column: 25, scope: !3848, atomGroup: 48, atomRank: 1)
!4212 = distinct !DIAssignID()
!4213 = !DILocation(line: 180, column: 48, scope: !3848, atomGroup: 49, atomRank: 2)
!4214 = !DILocation(line: 180, column: 38, scope: !3848)
!4215 = !DILocation(line: 180, column: 45, scope: !3848, atomGroup: 49, atomRank: 1)
!4216 = distinct !DIAssignID()
!4217 = !DILocation(line: 180, column: 64, scope: !3848, atomGroup: 50, atomRank: 2)
!4218 = !DILocation(line: 180, column: 54, scope: !3848)
!4219 = !DILocation(line: 180, column: 61, scope: !3848, atomGroup: 50, atomRank: 1)
!4220 = distinct !DIAssignID()
!4221 = !DILocalVariable(name: "d", arg: 1, scope: !4222, file: !8, line: 33, type: !137)
!4222 = distinct !DISubprogram(name: "td_copy", scope: !8, file: !8, line: 33, type: !4223, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4225, keyInstructions: true)
!4223 = !DISubroutineType(types: !4224)
!4224 = !{null, !137, !138, !5}
!4225 = !{!4221, !4226, !4227, !4228, !4230}
!4226 = !DILocalVariable(name: "s", arg: 2, scope: !4222, file: !8, line: 33, type: !138)
!4227 = !DILocalVariable(name: "n", arg: 3, scope: !4222, file: !8, line: 33, type: !5)
!4228 = !DILocalVariable(name: "a", scope: !4222, file: !8, line: 33, type: !4229)
!4229 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 64)
!4230 = !DILocalVariable(name: "b", scope: !4222, file: !8, line: 33, type: !2667)
!4231 = !DILocation(line: 0, scope: !4222, inlinedAt: !4232)
!4232 = distinct !DILocation(line: 181, column: 2, scope: !3848)
!4233 = !DILocation(line: 33, column: 90, scope: !4222, inlinedAt: !4232, atomGroup: 412, atomRank: 1)
!4234 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4232, atomGroup: 7, atomRank: 2)
!4235 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4232, atomGroup: 6, atomRank: 2)
!4236 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4232, atomGroup: 6, atomRank: 1)
!4237 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4232, atomGroup: 1524, atomRank: 2)
!4238 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4232, atomGroup: 1525, atomRank: 2)
!4239 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4232, atomGroup: 1525, atomRank: 1)
!4240 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4232, atomGroup: 1529, atomRank: 2)
!4241 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4232, atomGroup: 1530, atomRank: 2)
!4242 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4232, atomGroup: 1530, atomRank: 1)
!4243 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4232, atomGroup: 1534, atomRank: 2)
!4244 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4232, atomGroup: 1535, atomRank: 2)
!4245 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4232, atomGroup: 1535, atomRank: 1)
!4246 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4232, atomGroup: 1539, atomRank: 2)
!4247 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4232, atomGroup: 1540, atomRank: 2)
!4248 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4232, atomGroup: 1541, atomRank: 2)
!4249 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4232, atomGroup: 1540, atomRank: 1)
!4250 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4232, atomGroup: 1544, atomRank: 2)
!4251 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4232, atomGroup: 1545, atomRank: 2)
!4252 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4232, atomGroup: 1546, atomRank: 2)
!4253 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4232, atomGroup: 1545, atomRank: 1)
!4254 = !DILocation(line: 33, column: 99, scope: !4222, inlinedAt: !4232, atomGroup: 1547, atomRank: 1)
!4255 = !DILocation(line: 33, column: 90, scope: !4222, inlinedAt: !4232, atomGroup: 1548, atomRank: 1)
!4256 = distinct !{!4256, !4257, !4258}
!4257 = !DILocation(line: 33, column: 90, scope: !4222, inlinedAt: !4232)
!4258 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4232)
!4259 = !DILocation(line: 179, column: 5, scope: !3848, atomGroup: 43, atomRank: 2)
!4260 = !DILocation(line: 182, column: 2, scope: !3907)
!4261 = !DILocation(line: 183, column: 13, scope: !3905, atomGroup: 55, atomRank: 2)
!4262 = !DILocation(line: 183, column: 12, scope: !3905, atomGroup: 55, atomRank: 1)
!4263 = !DILocation(line: 0, scope: !3905)
!4264 = !DILocation(line: 183, column: 25, scope: !3905, atomGroup: 57, atomRank: 1)
!4265 = !DILocation(line: 183, column: 44, scope: !3905)
!4266 = !DILocation(line: 183, column: 44, scope: !3905, atomGroup: 58, atomRank: 2)
!4267 = !DILocation(line: 183, column: 79, scope: !3905)
!4268 = !DILocation(line: 183, column: 57, scope: !3905, atomGroup: 59, atomRank: 2)
!4269 = !DILocation(line: 184, column: 7, scope: !4270, atomGroup: 60, atomRank: 2)
!4270 = distinct !DILexicalBlock(scope: !3905, file: !8, line: 184, column: 6)
!4271 = !DILocation(line: 184, column: 7, scope: !4270, atomGroup: 60, atomRank: 1)
!4272 = !DILocation(line: 184, column: 11, scope: !4270)
!4273 = !DILocation(line: 185, column: 5, scope: !3905, atomGroup: 61, atomRank: 2)
!4274 = !DILocation(line: 0, scope: !4222, inlinedAt: !4275)
!4275 = distinct !DILocation(line: 185, column: 41, scope: !3905)
!4276 = !DILocation(line: 33, column: 99, scope: !4222, inlinedAt: !4275, atomGroup: 411, atomRank: 1)
!4277 = !DILocation(line: 33, column: 90, scope: !4222, inlinedAt: !4275, atomGroup: 412, atomRank: 1)
!4278 = !DILocation(line: 185, column: 59, scope: !3905)
!4279 = !DILocation(line: 33, column: 90, scope: !4222, inlinedAt: !4275)
!4280 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 1549, atomRank: 2)
!4281 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 1550, atomRank: 2)
!4282 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 1551, atomRank: 2)
!4283 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 1550, atomRank: 1)
!4284 = !DILocation(line: 33, column: 90, scope: !4222, inlinedAt: !4275, atomGroup: 1553, atomRank: 1)
!4285 = distinct !{!4285, !952}
!4286 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 7, atomRank: 2)
!4287 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 6, atomRank: 2)
!4288 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 8, atomRank: 2)
!4289 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 6, atomRank: 1)
!4290 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 1554, atomRank: 2)
!4291 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 1555, atomRank: 2)
!4292 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 1556, atomRank: 2)
!4293 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 1555, atomRank: 1)
!4294 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 1559, atomRank: 2)
!4295 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 1560, atomRank: 2)
!4296 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 1561, atomRank: 2)
!4297 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 1560, atomRank: 1)
!4298 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 1564, atomRank: 2)
!4299 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 1565, atomRank: 2)
!4300 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 1566, atomRank: 2)
!4301 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 1565, atomRank: 1)
!4302 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 1569, atomRank: 2)
!4303 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 1570, atomRank: 2)
!4304 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 1571, atomRank: 2)
!4305 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 1570, atomRank: 1)
!4306 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 1574, atomRank: 2)
!4307 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 1575, atomRank: 2)
!4308 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 1576, atomRank: 2)
!4309 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 1575, atomRank: 1)
!4310 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 1579, atomRank: 2)
!4311 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 1580, atomRank: 2)
!4312 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 1581, atomRank: 2)
!4313 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 1580, atomRank: 1)
!4314 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275, atomGroup: 1584, atomRank: 2)
!4315 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4275, atomGroup: 1585, atomRank: 2)
!4316 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4275, atomGroup: 1586, atomRank: 2)
!4317 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4275, atomGroup: 1585, atomRank: 1)
!4318 = !DILocation(line: 33, column: 99, scope: !4222, inlinedAt: !4275, atomGroup: 1587, atomRank: 1)
!4319 = !DILocation(line: 33, column: 90, scope: !4222, inlinedAt: !4275, atomGroup: 1588, atomRank: 1)
!4320 = distinct !{!4320, !4279, !4321}
!4321 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4275)
!4322 = !DILocation(line: 182, column: 21, scope: !3906, atomGroup: 63, atomRank: 2)
!4323 = !DILocation(line: 182, column: 11, scope: !3906, atomGroup: 52, atomRank: 2)
!4324 = !DILocation(line: 182, column: 13, scope: !3906, atomGroup: 52, atomRank: 1)
!4325 = !DILocation(line: 182, column: 2, scope: !3907, atomGroup: 53, atomRank: 1)
!4326 = distinct !{!4326, !4260, !4327}
!4327 = !DILocation(line: 186, column: 2, scope: !3907)
!4328 = !DILocation(line: 187, column: 6, scope: !4329, atomGroup: 65, atomRank: 2)
!4329 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 187, column: 5)
!4330 = !DILocation(line: 187, column: 6, scope: !4329, atomGroup: 65, atomRank: 1)
!4331 = !DILocation(line: 188, column: 19, scope: !3848)
!4332 = !DILocation(line: 188, column: 20, scope: !3848)
!4333 = !DILocation(line: 188, column: 10, scope: !3848, atomGroup: 67, atomRank: 3)
!4334 = !DILocation(line: 188, column: 5, scope: !3848, atomGroup: 67, atomRank: 2)
!4335 = !DILocation(line: 188, column: 41, scope: !4336, atomGroup: 68, atomRank: 1)
!4336 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 188, column: 39)
!4337 = !DILocation(line: 188, column: 54, scope: !4338, atomGroup: 70, atomRank: 1)
!4338 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 188, column: 52)
!4339 = !DILocation(line: 189, column: 26, scope: !3848)
!4340 = !DILocation(line: 189, column: 22, scope: !3848)
!4341 = !DILocation(line: 189, column: 20, scope: !3848)
!4342 = !DILocation(line: 189, column: 37, scope: !3848)
!4343 = !DILocation(line: 189, column: 36, scope: !3848)
!4344 = !DILocation(line: 189, column: 28, scope: !3848)
!4345 = !DILocation(line: 189, column: 10, scope: !3848, atomGroup: 72, atomRank: 3)
!4346 = !DILocation(line: 190, column: 19, scope: !3848)
!4347 = !DILocation(line: 191, column: 12, scope: !3848)
!4348 = !DILocation(line: 191, column: 21, scope: !3848)
!4349 = !DILocation(line: 191, column: 25, scope: !3848)
!4350 = !DILocation(line: 191, column: 34, scope: !3848)
!4351 = !DILocation(line: 191, column: 24, scope: !3848, atomGroup: 79, atomRank: 2)
!4352 = !DILocation(line: 191, column: 70, scope: !3848)
!4353 = !DILocation(line: 191, column: 60, scope: !3848, atomGroup: 81, atomRank: 2)
!4354 = !DILocation(line: 192, column: 11, scope: !3913, atomGroup: 84, atomRank: 1)
!4355 = !DILocation(line: 192, column: 2, scope: !3914, atomGroup: 753, atomRank: 1)
!4356 = !DILocation(line: 192, column: 27, scope: !3912)
!4357 = !DILocation(line: 192, column: 36, scope: !3912)
!4358 = !DILocation(line: 192, column: 40, scope: !3912)
!4359 = !DILocation(line: 192, column: 49, scope: !3912)
!4360 = !DILocation(line: 192, column: 39, scope: !3912, atomGroup: 86, atomRank: 2)
!4361 = !DILocation(line: 0, scope: !3912)
!4362 = !DILocation(line: 192, column: 77, scope: !3912)
!4363 = !DILocation(line: 192, column: 67, scope: !3912, atomGroup: 87, atomRank: 2)
!4364 = !DILocation(line: 0, scope: !215, inlinedAt: !4365)
!4365 = distinct !DILocation(line: 192, column: 86, scope: !3912)
!4366 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4365, atomGroup: 2, atomRank: 2)
!4367 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4365, atomGroup: 2, atomRank: 1)
!4368 = !DILocation(line: 0, scope: !229, inlinedAt: !4369)
!4369 = distinct !DILocation(line: 192, column: 106, scope: !3912)
!4370 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4369, atomGroup: 2, atomRank: 2)
!4371 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4369, atomGroup: 2, atomRank: 1)
!4372 = !DILocation(line: 0, scope: !215, inlinedAt: !4373)
!4373 = distinct !DILocation(line: 192, column: 126, scope: !3912)
!4374 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4373, atomGroup: 2, atomRank: 2)
!4375 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4373, atomGroup: 2, atomRank: 1)
!4376 = !DILocation(line: 0, scope: !229, inlinedAt: !4377)
!4377 = distinct !DILocation(line: 192, column: 146, scope: !3912)
!4378 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4377, atomGroup: 2, atomRank: 2)
!4379 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4377, atomGroup: 2, atomRank: 1)
!4380 = !DILocation(line: 192, column: 15, scope: !3913, atomGroup: 92, atomRank: 2)
!4381 = !DILocation(line: 192, column: 2, scope: !3914, atomGroup: 85, atomRank: 1)
!4382 = distinct !{!4382, !4383, !4384}
!4383 = !DILocation(line: 192, column: 2, scope: !3914)
!4384 = !DILocation(line: 192, column: 161, scope: !3914)
!4385 = !DILocation(line: 189, column: 5, scope: !3848, atomGroup: 72, atomRank: 2)
!4386 = !DILocation(line: 189, column: 47, scope: !4387, atomGroup: 73, atomRank: 1)
!4387 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 189, column: 45)
!4388 = !DILocation(line: 189, column: 62, scope: !4389, atomGroup: 75, atomRank: 1)
!4389 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 189, column: 60)
!4390 = !DILocation(line: 190, column: 15, scope: !3848)
!4391 = !DILocation(line: 190, column: 13, scope: !3848)
!4392 = !DILocation(line: 190, column: 22, scope: !3848)
!4393 = !DILocation(line: 190, column: 21, scope: !3848, atomGroup: 77, atomRank: 2)
!4394 = !DILocation(line: 190, column: 38, scope: !3848, atomGroup: 78, atomRank: 2)
!4395 = !DILocation(line: 193, column: 22, scope: !3848)
!4396 = !DILocation(line: 193, column: 31, scope: !3848)
!4397 = !DILocation(line: 193, column: 10, scope: !3848, atomGroup: 94, atomRank: 3)
!4398 = !DILocation(line: 193, column: 5, scope: !3848, atomGroup: 94, atomRank: 2)
!4399 = !DILocation(line: 193, column: 60, scope: !3848)
!4400 = !DILocation(line: 193, column: 69, scope: !3848)
!4401 = !DILocation(line: 193, column: 48, scope: !3848, atomGroup: 95, atomRank: 3)
!4402 = !DILocation(line: 193, column: 43, scope: !3848, atomGroup: 95, atomRank: 2)
!4403 = !DILocation(line: 193, column: 98, scope: !3848)
!4404 = !DILocation(line: 193, column: 107, scope: !3848)
!4405 = !DILocation(line: 193, column: 86, scope: !3848, atomGroup: 96, atomRank: 3)
!4406 = !DILocation(line: 193, column: 81, scope: !3848, atomGroup: 96, atomRank: 2)
!4407 = !DILocation(line: 193, column: 136, scope: !3848)
!4408 = !DILocation(line: 193, column: 145, scope: !3848)
!4409 = !DILocation(line: 193, column: 124, scope: !3848, atomGroup: 97, atomRank: 3)
!4410 = !DILocation(line: 193, column: 119, scope: !3848, atomGroup: 97, atomRank: 2)
!4411 = !DILocation(line: 194, column: 7, scope: !4412, atomGroup: 98, atomRank: 1)
!4412 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 194, column: 5)
!4413 = !DILocation(line: 195, column: 7, scope: !4414, atomGroup: 100, atomRank: 1)
!4414 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 195, column: 5)
!4415 = !DILocation(line: 196, column: 10, scope: !4416)
!4416 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 196, column: 5)
!4417 = !DILocation(line: 196, column: 7, scope: !4416, atomGroup: 102, atomRank: 1)
!4418 = !DILocation(line: 197, column: 10, scope: !4419)
!4419 = distinct !DILexicalBlock(scope: !3848, file: !8, line: 197, column: 5)
!4420 = !DILocation(line: 197, column: 7, scope: !4419, atomGroup: 104, atomRank: 1)
!4421 = !DILocation(line: 198, column: 5, scope: !3918, atomGroup: 106, atomRank: 2)
!4422 = !DILocation(line: 198, column: 5, scope: !3918, atomGroup: 106, atomRank: 1)
!4423 = !DILocation(line: 0, scope: !3917)
!4424 = !DILocation(line: 200, column: 28, scope: !3924, atomGroup: 114, atomRank: 2)
!4425 = !DILocation(line: 0, scope: !3924)
!4426 = !DILocation(line: 200, column: 45, scope: !3924)
!4427 = !DILocation(line: 200, column: 45, scope: !3924, atomGroup: 115, atomRank: 2)
!4428 = !DILocation(line: 200, column: 63, scope: !3924)
!4429 = !DILocation(line: 200, column: 68, scope: !3924)
!4430 = !DILocation(line: 200, column: 66, scope: !3924, atomGroup: 116, atomRank: 2)
!4431 = !DILocation(line: 200, column: 80, scope: !3924)
!4432 = !DILocation(line: 200, column: 78, scope: !3924, atomGroup: 117, atomRank: 2)
!4433 = !DILocation(line: 0, scope: !215, inlinedAt: !4434)
!4434 = distinct !DILocation(line: 200, column: 88, scope: !3924)
!4435 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4434, atomGroup: 2, atomRank: 2)
!4436 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4434, atomGroup: 2, atomRank: 1)
!4437 = !DILocation(line: 0, scope: !229, inlinedAt: !4438)
!4438 = distinct !DILocation(line: 200, column: 106, scope: !3924)
!4439 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4438, atomGroup: 2, atomRank: 2)
!4440 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4438, atomGroup: 2, atomRank: 1)
!4441 = !DILocation(line: 0, scope: !215, inlinedAt: !4442)
!4442 = distinct !DILocation(line: 200, column: 124, scope: !3924)
!4443 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4442, atomGroup: 2, atomRank: 2)
!4444 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4442, atomGroup: 2, atomRank: 1)
!4445 = !DILocation(line: 0, scope: !229, inlinedAt: !4446)
!4446 = distinct !DILocation(line: 200, column: 142, scope: !3924)
!4447 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4446, atomGroup: 2, atomRank: 2)
!4448 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4446, atomGroup: 2, atomRank: 1)
!4449 = !DILocation(line: 200, column: 28, scope: !3924)
!4450 = !DILocation(line: 200, column: 28, scope: !3924, atomGroup: 770, atomRank: 2)
!4451 = !DILocation(line: 200, column: 66, scope: !3924, atomGroup: 772, atomRank: 2)
!4452 = !DILocation(line: 200, column: 78, scope: !3924, atomGroup: 773, atomRank: 2)
!4453 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4434, atomGroup: 774, atomRank: 2)
!4454 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4434, atomGroup: 774, atomRank: 1)
!4455 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4438, atomGroup: 775, atomRank: 2)
!4456 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4438, atomGroup: 775, atomRank: 1)
!4457 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4442, atomGroup: 776, atomRank: 2)
!4458 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4442, atomGroup: 776, atomRank: 1)
!4459 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4446, atomGroup: 777, atomRank: 2)
!4460 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4446, atomGroup: 777, atomRank: 1)
!4461 = !DILocation(line: 200, column: 45, scope: !3924, atomGroup: 782, atomRank: 2)
!4462 = !DILocation(line: 200, column: 66, scope: !3924, atomGroup: 783, atomRank: 2)
!4463 = !DILocation(line: 200, column: 78, scope: !3924, atomGroup: 784, atomRank: 2)
!4464 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4434, atomGroup: 785, atomRank: 2)
!4465 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4434, atomGroup: 785, atomRank: 1)
!4466 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4438, atomGroup: 786, atomRank: 2)
!4467 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4438, atomGroup: 786, atomRank: 1)
!4468 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4442, atomGroup: 787, atomRank: 2)
!4469 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4442, atomGroup: 787, atomRank: 1)
!4470 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4446, atomGroup: 788, atomRank: 2)
!4471 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4446, atomGroup: 788, atomRank: 1)
!4472 = !DILocation(line: 200, column: 66, scope: !3924, atomGroup: 794, atomRank: 2)
!4473 = !DILocation(line: 200, column: 78, scope: !3924, atomGroup: 795, atomRank: 2)
!4474 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4434, atomGroup: 796, atomRank: 2)
!4475 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4434, atomGroup: 796, atomRank: 1)
!4476 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4438, atomGroup: 797, atomRank: 2)
!4477 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4438, atomGroup: 797, atomRank: 1)
!4478 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !4442, atomGroup: 798, atomRank: 2)
!4479 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !4442, atomGroup: 798, atomRank: 1)
!4480 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !4446, atomGroup: 799, atomRank: 2)
!4481 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !4446, atomGroup: 799, atomRank: 1)
!4482 = !DILocation(line: 201, column: 17, scope: !4483)
!4483 = distinct !DILexicalBlock(scope: !3917, file: !8, line: 201, column: 6)
!4484 = !DILocation(line: 201, column: 9, scope: !4483, atomGroup: 124, atomRank: 2)
!4485 = !DILocation(line: 201, column: 24, scope: !4483, atomGroup: 124, atomRank: 1)
!4486 = !DILocation(line: 202, column: 21, scope: !3917)
!4487 = !DILocation(line: 202, column: 30, scope: !3917)
!4488 = !DILocation(line: 202, column: 10, scope: !3917)
!4489 = !DILocation(line: 202, column: 5, scope: !3917)
!4490 = !DILocation(line: 202, column: 38, scope: !3917, atomGroup: 129, atomRank: 2)
!4491 = !DILocation(line: 202, column: 45, scope: !4492, atomGroup: 130, atomRank: 1)
!4492 = distinct !DILexicalBlock(scope: !3917, file: !8, line: 202, column: 44)
!4493 = !DILocation(line: 202, column: 72, scope: !3917)
!4494 = !DILocation(line: 202, column: 81, scope: !3917)
!4495 = !DILocation(line: 202, column: 61, scope: !3917)
!4496 = !DILocation(line: 202, column: 56, scope: !3917)
!4497 = !DILocation(line: 202, column: 89, scope: !3917, atomGroup: 132, atomRank: 2)
!4498 = !DILocation(line: 202, column: 96, scope: !4499, atomGroup: 133, atomRank: 1)
!4499 = distinct !DILexicalBlock(scope: !3917, file: !8, line: 202, column: 95)
!4500 = !DILocation(line: 203, column: 21, scope: !3917)
!4501 = !DILocation(line: 203, column: 30, scope: !3917)
!4502 = !DILocation(line: 203, column: 10, scope: !3917)
!4503 = !DILocation(line: 203, column: 5, scope: !3917)
!4504 = !DILocation(line: 203, column: 38, scope: !3917, atomGroup: 135, atomRank: 2)
!4505 = !DILocation(line: 203, column: 45, scope: !4506, atomGroup: 136, atomRank: 1)
!4506 = distinct !DILexicalBlock(scope: !3917, file: !8, line: 203, column: 44)
!4507 = !DILocation(line: 203, column: 72, scope: !3917)
!4508 = !DILocation(line: 203, column: 81, scope: !3917)
!4509 = !DILocation(line: 203, column: 61, scope: !3917)
!4510 = !DILocation(line: 203, column: 56, scope: !3917)
!4511 = !DILocation(line: 203, column: 89, scope: !3917, atomGroup: 138, atomRank: 2)
!4512 = !DILocation(line: 203, column: 96, scope: !4513, atomGroup: 139, atomRank: 1)
!4513 = distinct !DILexicalBlock(scope: !3917, file: !8, line: 203, column: 95)
!4514 = !DILocation(line: 204, column: 8, scope: !4515, atomGroup: 141, atomRank: 2)
!4515 = distinct !DILexicalBlock(scope: !3917, file: !8, line: 204, column: 6)
!4516 = !DILocation(line: 204, column: 11, scope: !4515, atomGroup: 141, atomRank: 1)
!4517 = !DILocation(line: 197, column: 15, scope: !4419, atomGroup: 105, atomRank: 1)
!4518 = !DILocation(line: 195, scope: !4414, atomGroup: 100, atomRank: 1)
!4519 = !DILocation(line: 196, column: 15, scope: !4416, atomGroup: 103, atomRank: 1)
!4520 = !DILocation(line: 194, scope: !4412, atomGroup: 98, atomRank: 1)
!4521 = !DILocation(line: 206, column: 12, scope: !3932, atomGroup: 768, atomRank: 1)
!4522 = !DILocation(line: 206, column: 2, scope: !3933, atomGroup: 769, atomRank: 1)
!4523 = !DILocation(line: 207, column: 10, scope: !3931)
!4524 = !DILocation(line: 208, column: 27, scope: !3931)
!4525 = !DILocation(line: 208, column: 26, scope: !3931)
!4526 = !DILocation(line: 208, column: 19, scope: !3931, atomGroup: 147, atomRank: 2)
!4527 = !DILocation(line: 208, column: 33, scope: !3931, atomGroup: 149, atomRank: 2)
!4528 = !DILocation(line: 208, column: 32, scope: !3931, atomGroup: 149, atomRank: 1)
!4529 = !DILocation(line: 209, column: 6, scope: !3931, atomGroup: 150, atomRank: 2)
!4530 = !DILocation(line: 209, column: 37, scope: !3931, atomGroup: 151, atomRank: 2)
!4531 = !DILocation(line: 210, column: 8, scope: !4532, atomGroup: 152, atomRank: 2)
!4532 = distinct !DILexicalBlock(scope: !3931, file: !8, line: 210, column: 6)
!4533 = !DILocation(line: 210, column: 8, scope: !4532, atomGroup: 152, atomRank: 1)
!4534 = !DILocation(line: 211, column: 3, scope: !3944, atomGroup: 757, atomRank: 1)
!4535 = !DILocation(line: 215, column: 3, scope: !3948, atomGroup: 767, atomRank: 1)
!4536 = !DILocation(line: 212, column: 14, scope: !3942, atomGroup: 158, atomRank: 2)
!4537 = !DILocation(line: 212, column: 13, scope: !3942, atomGroup: 158, atomRank: 1)
!4538 = !DILocation(line: 0, scope: !3942)
!4539 = !DILocation(line: 213, column: 36, scope: !3942)
!4540 = !DILocation(line: 213, column: 33, scope: !3942)
!4541 = !DILocation(line: 213, column: 48, scope: !3942)
!4542 = !DILocation(line: 213, column: 45, scope: !3942)
!4543 = !DILocation(line: 213, column: 53, scope: !3942)
!4544 = !DILocation(line: 213, column: 65, scope: !3942)
!4545 = !DILocation(line: 213, column: 15, scope: !3942, atomGroup: 159, atomRank: 2)
!4546 = !DILocation(line: 213, column: 4, scope: !3942)
!4547 = !DILocation(line: 213, column: 14, scope: !3942, atomGroup: 159, atomRank: 1)
!4548 = !DILocation(line: 213, column: 106, scope: !3942)
!4549 = !DILocation(line: 213, column: 118, scope: !3942)
!4550 = !DILocation(line: 213, column: 126, scope: !3942)
!4551 = !DILocation(line: 213, column: 138, scope: !3942)
!4552 = !DILocation(line: 213, column: 88, scope: !3942, atomGroup: 160, atomRank: 2)
!4553 = !DILocation(line: 213, column: 77, scope: !3942)
!4554 = !DILocation(line: 213, column: 87, scope: !3942, atomGroup: 160, atomRank: 1)
!4555 = !DILocation(line: 211, column: 21, scope: !3943, atomGroup: 161, atomRank: 2)
!4556 = !DILocation(line: 211, column: 13, scope: !3943, atomGroup: 155, atomRank: 1)
!4557 = !DILocation(line: 211, column: 3, scope: !3944, atomGroup: 156, atomRank: 1)
!4558 = distinct !{!4558, !4559, !4560}
!4559 = !DILocation(line: 211, column: 3, scope: !3944)
!4560 = !DILocation(line: 214, column: 3, scope: !3944)
!4561 = !DILocation(line: 216, column: 28, scope: !3946)
!4562 = !DILocation(line: 216, column: 27, scope: !3946)
!4563 = !DILocation(line: 216, column: 20, scope: !3946, atomGroup: 166, atomRank: 2)
!4564 = !DILocation(line: 216, column: 34, scope: !3946, atomGroup: 168, atomRank: 2)
!4565 = !DILocation(line: 216, column: 33, scope: !3946, atomGroup: 168, atomRank: 1)
!4566 = !DILocation(line: 216, column: 4, scope: !3946)
!4567 = !DILocation(line: 216, column: 75, scope: !3946, atomGroup: 169, atomRank: 1)
!4568 = distinct !DIAssignID()
!4569 = distinct !DIAssignID()
!4570 = distinct !DIAssignID()
!4571 = distinct !DIAssignID()
!4572 = distinct !DIAssignID()
!4573 = distinct !DIAssignID()
!4574 = distinct !DIAssignID()
!4575 = !DILocation(line: 216, column: 109, scope: !3946)
!4576 = !DILocation(line: 216, column: 105, scope: !3946, atomGroup: 169, atomRank: 2)
!4577 = distinct !DIAssignID()
!4578 = !DILocation(line: 217, column: 10, scope: !3946, atomGroup: 170, atomRank: 2)
!4579 = !DILocation(line: 217, column: 46, scope: !3946, atomGroup: 171, atomRank: 2)
!4580 = !DILocation(line: 218, column: 8, scope: !4581, atomGroup: 172, atomRank: 2)
!4581 = distinct !DILexicalBlock(scope: !3946, file: !8, line: 218, column: 7)
!4582 = !DILocation(line: 218, column: 8, scope: !4581, atomGroup: 172, atomRank: 1)
!4583 = !DILocation(line: 219, column: 7, scope: !4584)
!4584 = distinct !DILexicalBlock(scope: !3946, file: !8, line: 219, column: 7)
!4585 = !DILocation(line: 219, column: 17, scope: !4584, atomGroup: 174, atomRank: 2)
!4586 = !DILocation(line: 219, column: 20, scope: !4584, atomGroup: 174, atomRank: 1)
!4587 = !DILocation(line: 219, column: 22, scope: !4584)
!4588 = !DILocation(line: 219, column: 32, scope: !4584, atomGroup: 175, atomRank: 2)
!4589 = !DILocation(line: 219, column: 35, scope: !4584, atomGroup: 175, atomRank: 1)
!4590 = !DILocation(line: 219, column: 37, scope: !4584)
!4591 = !DILocation(line: 219, column: 49, scope: !4584, atomGroup: 176, atomRank: 2)
!4592 = !DILocation(line: 219, column: 52, scope: !4584, atomGroup: 176, atomRank: 1)
!4593 = !DILocation(line: 219, column: 54, scope: !4584)
!4594 = !DILocation(line: 219, column: 66, scope: !4584, atomGroup: 177, atomRank: 2)
!4595 = !DILocation(line: 219, column: 69, scope: !4584, atomGroup: 177, atomRank: 1)
!4596 = !DILocation(line: 219, column: 71, scope: !4584)
!4597 = !DILocation(line: 219, column: 81, scope: !4584, atomGroup: 178, atomRank: 2)
!4598 = !DILocation(line: 219, column: 84, scope: !4584, atomGroup: 178, atomRank: 1)
!4599 = !DILocation(line: 219, column: 86, scope: !4584)
!4600 = !DILocation(line: 219, column: 96, scope: !4584, atomGroup: 179, atomRank: 2)
!4601 = !DILocation(line: 219, column: 99, scope: !4584, atomGroup: 179, atomRank: 1)
!4602 = !DILocation(line: 219, column: 101, scope: !4584)
!4603 = !DILocation(line: 219, column: 113, scope: !4584, atomGroup: 180, atomRank: 2)
!4604 = !DILocation(line: 219, column: 116, scope: !4584, atomGroup: 180, atomRank: 1)
!4605 = !DILocation(line: 219, column: 118, scope: !4584)
!4606 = !DILocation(line: 219, column: 130, scope: !4584, atomGroup: 181, atomRank: 2)
!4607 = !DILocation(line: 219, column: 116, scope: !4584, atomGroup: 181, atomRank: 1)
!4608 = !DILocation(line: 219, column: 135, scope: !4609)
!4609 = distinct !DILexicalBlock(scope: !4584, file: !8, line: 219, column: 134)
!4610 = !DILocation(line: 219, column: 172, scope: !4609, atomGroup: 182, atomRank: 1)
!4611 = !DILocation(line: 221, column: 24, scope: !3963)
!4612 = !DILocation(line: 221, column: 23, scope: !3963)
!4613 = !DILocation(line: 221, column: 7, scope: !3963)
!4614 = !DILocation(line: 221, column: 45, scope: !3963)
!4615 = !DILocation(line: 221, column: 56, scope: !3963)
!4616 = !DILocation(line: 221, column: 55, scope: !3963)
!4617 = !DILocation(line: 221, column: 39, scope: !3963)
!4618 = !DILocation(line: 221, column: 37, scope: !3963, atomGroup: 183, atomRank: 2)
!4619 = !DILocation(line: 0, scope: !3963)
!4620 = !DILocation(line: 221, column: 37, scope: !3963, atomGroup: 183, atomRank: 1)
!4621 = !DILocation(line: 222, column: 21, scope: !3962, atomGroup: 184, atomRank: 2)
!4622 = !DILocation(line: 0, scope: !3962)
!4623 = !DILocation(line: 222, column: 40, scope: !3962, atomGroup: 185, atomRank: 2)
!4624 = !DILocation(line: 222, column: 60, scope: !3962, atomGroup: 186, atomRank: 2)
!4625 = !DILocation(line: 223, column: 8, scope: !3962, atomGroup: 187, atomRank: 2)
!4626 = !DILocation(line: 224, column: 9, scope: !3962, atomGroup: 188, atomRank: 1)
!4627 = distinct !DIAssignID()
!4628 = !DILocation(line: 224, column: 16, scope: !3962, atomGroup: 189, atomRank: 1)
!4629 = distinct !DIAssignID()
!4630 = !DILocation(line: 224, column: 44, scope: !4631, atomGroup: 193, atomRank: 1)
!4631 = distinct !DILexicalBlock(scope: !4632, file: !8, line: 224, column: 35)
!4632 = distinct !DILexicalBlock(scope: !4633, file: !8, line: 224, column: 19)
!4633 = distinct !DILexicalBlock(scope: !3962, file: !8, line: 224, column: 19)
!4634 = !DILocation(line: 224, column: 75, scope: !4631, atomGroup: 194, atomRank: 2)
!4635 = !DILocation(line: 224, column: 64, scope: !4631, atomGroup: 194, atomRank: 1)
!4636 = !DILocation(line: 224, column: 108, scope: !4631, atomGroup: 195, atomRank: 2)
!4637 = !DILocation(line: 224, column: 95, scope: !4631, atomGroup: 195, atomRank: 1)
!4638 = !DILocation(line: 224, column: 45, scope: !4631)
!4639 = !DILocation(line: 224, column: 45, scope: !4631, atomGroup: 803, atomRank: 2)
!4640 = !DILocation(line: 224, column: 44, scope: !4631, atomGroup: 803, atomRank: 1)
!4641 = !DILocation(line: 224, column: 65, scope: !4631)
!4642 = !DILocation(line: 224, column: 75, scope: !4631, atomGroup: 804, atomRank: 2)
!4643 = !DILocation(line: 224, column: 64, scope: !4631, atomGroup: 804, atomRank: 1)
!4644 = !DILocation(line: 224, column: 96, scope: !4631)
!4645 = !DILocation(line: 224, column: 108, scope: !4631, atomGroup: 805, atomRank: 2)
!4646 = !DILocation(line: 224, column: 95, scope: !4631, atomGroup: 805, atomRank: 1)
!4647 = !DILocation(line: 224, column: 45, scope: !4631, atomGroup: 809, atomRank: 2)
!4648 = !DILocation(line: 224, column: 44, scope: !4631, atomGroup: 809, atomRank: 1)
!4649 = !DILocation(line: 224, column: 75, scope: !4631, atomGroup: 810, atomRank: 2)
!4650 = !DILocation(line: 224, column: 64, scope: !4631, atomGroup: 810, atomRank: 1)
!4651 = !DILocation(line: 224, column: 108, scope: !4631, atomGroup: 811, atomRank: 2)
!4652 = !DILocation(line: 224, column: 95, scope: !4631, atomGroup: 811, atomRank: 1)
!4653 = !DILocation(line: 225, column: 10, scope: !4654, atomGroup: 198, atomRank: 2)
!4654 = distinct !DILexicalBlock(scope: !3962, file: !8, line: 225, column: 8)
!4655 = !DILocation(line: 225, column: 10, scope: !4654, atomGroup: 198, atomRank: 1)
!4656 = !DILocation(line: 225, column: 14, scope: !4654)
!4657 = !DILocation(line: 226, column: 8, scope: !3962, atomGroup: 199, atomRank: 2)
!4658 = !DILocation(line: 227, column: 31, scope: !4659)
!4659 = distinct !DILexicalBlock(scope: !4660, file: !8, line: 227, column: 21)
!4660 = distinct !DILexicalBlock(scope: !4661, file: !8, line: 227, column: 5)
!4661 = distinct !DILexicalBlock(scope: !3962, file: !8, line: 227, column: 5)
!4662 = !DILocation(line: 227, column: 44, scope: !4659)
!4663 = !DILocation(line: 227, column: 43, scope: !4659, atomGroup: 203, atomRank: 2)
!4664 = !DILocation(line: 227, column: 30, scope: !4659, atomGroup: 203, atomRank: 1)
!4665 = !DILocation(line: 227, column: 79, scope: !4659)
!4666 = !DILocation(line: 227, column: 78, scope: !4659, atomGroup: 204, atomRank: 2)
!4667 = !DILocation(line: 227, column: 65, scope: !4659, atomGroup: 204, atomRank: 1)
!4668 = !DILocation(line: 227, column: 43, scope: !4659, atomGroup: 815, atomRank: 2)
!4669 = !DILocation(line: 227, column: 30, scope: !4659, atomGroup: 815, atomRank: 1)
!4670 = !DILocation(line: 227, column: 78, scope: !4659, atomGroup: 816, atomRank: 2)
!4671 = !DILocation(line: 227, column: 65, scope: !4659, atomGroup: 816, atomRank: 1)
!4672 = !DILocation(line: 227, column: 43, scope: !4659, atomGroup: 820, atomRank: 2)
!4673 = !DILocation(line: 227, column: 30, scope: !4659, atomGroup: 820, atomRank: 1)
!4674 = !DILocation(line: 227, column: 78, scope: !4659, atomGroup: 821, atomRank: 2)
!4675 = !DILocation(line: 227, column: 65, scope: !4659, atomGroup: 821, atomRank: 1)
!4676 = !DILocation(line: 228, column: 10, scope: !4677, atomGroup: 207, atomRank: 2)
!4677 = distinct !DILexicalBlock(scope: !3962, file: !8, line: 228, column: 8)
!4678 = !DILocation(line: 228, column: 10, scope: !4677, atomGroup: 207, atomRank: 1)
!4679 = !DILocation(line: 228, column: 14, scope: !4677)
!4680 = !DILocation(line: 230, column: 21, scope: !3967, atomGroup: 208, atomRank: 2)
!4681 = !DILocation(line: 0, scope: !3967)
!4682 = !DILocation(line: 230, column: 40, scope: !3967, atomGroup: 209, atomRank: 2)
!4683 = !DILocation(line: 230, column: 60, scope: !3967)
!4684 = !DILocation(line: 230, column: 68, scope: !3967, atomGroup: 210, atomRank: 2)
!4685 = !DILocation(line: 231, column: 8, scope: !3967, atomGroup: 211, atomRank: 2)
!4686 = !DILocation(line: 232, column: 9, scope: !3967, atomGroup: 212, atomRank: 1)
!4687 = distinct !DIAssignID()
!4688 = !DILocation(line: 232, column: 16, scope: !3967, atomGroup: 213, atomRank: 1)
!4689 = distinct !DIAssignID()
!4690 = !DILocation(line: 232, column: 44, scope: !4691, atomGroup: 217, atomRank: 1)
!4691 = distinct !DILexicalBlock(scope: !4692, file: !8, line: 232, column: 35)
!4692 = distinct !DILexicalBlock(scope: !4693, file: !8, line: 232, column: 19)
!4693 = distinct !DILexicalBlock(scope: !3967, file: !8, line: 232, column: 19)
!4694 = !DILocation(line: 232, column: 75, scope: !4691, atomGroup: 218, atomRank: 2)
!4695 = !DILocation(line: 232, column: 64, scope: !4691, atomGroup: 218, atomRank: 1)
!4696 = !DILocation(line: 232, column: 108, scope: !4691, atomGroup: 219, atomRank: 2)
!4697 = !DILocation(line: 232, column: 95, scope: !4691, atomGroup: 219, atomRank: 1)
!4698 = !DILocation(line: 232, column: 45, scope: !4691)
!4699 = !DILocation(line: 232, column: 45, scope: !4691, atomGroup: 825, atomRank: 2)
!4700 = !DILocation(line: 232, column: 44, scope: !4691, atomGroup: 825, atomRank: 1)
!4701 = !DILocation(line: 232, column: 65, scope: !4691)
!4702 = !DILocation(line: 232, column: 75, scope: !4691, atomGroup: 826, atomRank: 2)
!4703 = !DILocation(line: 232, column: 64, scope: !4691, atomGroup: 826, atomRank: 1)
!4704 = !DILocation(line: 232, column: 96, scope: !4691)
!4705 = !DILocation(line: 232, column: 108, scope: !4691, atomGroup: 827, atomRank: 2)
!4706 = !DILocation(line: 232, column: 95, scope: !4691, atomGroup: 827, atomRank: 1)
!4707 = !DILocation(line: 232, column: 45, scope: !4691, atomGroup: 831, atomRank: 2)
!4708 = !DILocation(line: 232, column: 44, scope: !4691, atomGroup: 831, atomRank: 1)
!4709 = !DILocation(line: 232, column: 75, scope: !4691, atomGroup: 832, atomRank: 2)
!4710 = !DILocation(line: 232, column: 64, scope: !4691, atomGroup: 832, atomRank: 1)
!4711 = !DILocation(line: 232, column: 108, scope: !4691, atomGroup: 833, atomRank: 2)
!4712 = !DILocation(line: 232, column: 95, scope: !4691, atomGroup: 833, atomRank: 1)
!4713 = !DILocation(line: 233, column: 10, scope: !4714, atomGroup: 222, atomRank: 2)
!4714 = distinct !DILexicalBlock(scope: !3967, file: !8, line: 233, column: 8)
!4715 = !DILocation(line: 233, column: 10, scope: !4714, atomGroup: 222, atomRank: 1)
!4716 = !DILocation(line: 233, column: 14, scope: !4714)
!4717 = !DILocation(line: 234, column: 8, scope: !3967, atomGroup: 223, atomRank: 2)
!4718 = !DILocation(line: 235, column: 9, scope: !3967, atomGroup: 224, atomRank: 1)
!4719 = distinct !DIAssignID()
!4720 = !DILocation(line: 235, column: 16, scope: !3967, atomGroup: 225, atomRank: 1)
!4721 = distinct !DIAssignID()
!4722 = !DILocation(line: 235, column: 45, scope: !4723, atomGroup: 229, atomRank: 2)
!4723 = distinct !DILexicalBlock(scope: !4724, file: !8, line: 235, column: 35)
!4724 = distinct !DILexicalBlock(scope: !4725, file: !8, line: 235, column: 19)
!4725 = distinct !DILexicalBlock(scope: !3967, file: !8, line: 235, column: 19)
!4726 = !DILocation(line: 235, column: 44, scope: !4723, atomGroup: 229, atomRank: 1)
!4727 = !DILocation(line: 235, column: 80, scope: !4723)
!4728 = !DILocation(line: 235, column: 79, scope: !4723, atomGroup: 230, atomRank: 2)
!4729 = !DILocation(line: 235, column: 66, scope: !4723, atomGroup: 230, atomRank: 1)
!4730 = !DILocation(line: 235, column: 115, scope: !4723)
!4731 = !DILocation(line: 235, column: 114, scope: !4723, atomGroup: 231, atomRank: 2)
!4732 = !DILocation(line: 235, column: 101, scope: !4723, atomGroup: 231, atomRank: 1)
!4733 = !DILocation(line: 235, column: 45, scope: !4723)
!4734 = !DILocation(line: 235, column: 45, scope: !4723, atomGroup: 837, atomRank: 2)
!4735 = !DILocation(line: 235, column: 44, scope: !4723, atomGroup: 837, atomRank: 1)
!4736 = !DILocation(line: 235, column: 79, scope: !4723, atomGroup: 838, atomRank: 2)
!4737 = !DILocation(line: 235, column: 66, scope: !4723, atomGroup: 838, atomRank: 1)
!4738 = !DILocation(line: 235, column: 114, scope: !4723, atomGroup: 839, atomRank: 2)
!4739 = !DILocation(line: 235, column: 101, scope: !4723, atomGroup: 839, atomRank: 1)
!4740 = !DILocation(line: 235, column: 45, scope: !4723, atomGroup: 843, atomRank: 2)
!4741 = !DILocation(line: 235, column: 44, scope: !4723, atomGroup: 843, atomRank: 1)
!4742 = !DILocation(line: 235, column: 79, scope: !4723, atomGroup: 844, atomRank: 2)
!4743 = !DILocation(line: 235, column: 66, scope: !4723, atomGroup: 844, atomRank: 1)
!4744 = !DILocation(line: 235, column: 114, scope: !4723, atomGroup: 845, atomRank: 2)
!4745 = !DILocation(line: 235, column: 101, scope: !4723, atomGroup: 845, atomRank: 1)
!4746 = !DILocation(line: 236, column: 10, scope: !4747, atomGroup: 234, atomRank: 2)
!4747 = distinct !DILexicalBlock(scope: !3967, file: !8, line: 236, column: 8)
!4748 = !DILocation(line: 236, column: 10, scope: !4747, atomGroup: 234, atomRank: 1)
!4749 = !DILocation(line: 236, column: 14, scope: !4747)
!4750 = !DILocation(line: 238, column: 3, scope: !3947)
!4751 = !DILocation(line: 215, column: 13, scope: !3947, atomGroup: 164, atomRank: 1)
!4752 = !DILocation(line: 215, column: 3, scope: !3948, atomGroup: 165, atomRank: 1)
!4753 = distinct !{!4753, !4754, !4755}
!4754 = !DILocation(line: 215, column: 3, scope: !3948)
!4755 = !DILocation(line: 238, column: 3, scope: !3948)
!4756 = !DILocation(line: 239, column: 2, scope: !3932)
!4757 = !DILocation(line: 206, column: 12, scope: !3932, atomGroup: 145, atomRank: 1)
!4758 = !DILocation(line: 206, column: 2, scope: !3933, atomGroup: 146, atomRank: 1)
!4759 = distinct !{!4759, !4760, !4761}
!4760 = !DILocation(line: 206, column: 2, scope: !3933)
!4761 = !DILocation(line: 239, column: 2, scope: !3933)
!4762 = !DILocation(line: 241, column: 1, scope: !3848)
!4763 = !DILocation(line: 241, column: 1, scope: !3848, atomGroup: 240, atomRank: 1)
!4764 = distinct !DISubprogram(name: "td_clip", scope: !8, file: !8, line: 111, type: !4765, scopeLine: 111, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4770, keyInstructions: true)
!4765 = !DISubroutineType(types: !4766)
!4766 = !{!5, !4767, !4767, !5, !16, !16, !16, !5}
!4767 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4768, size: 64)
!4768 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 384, elements: !4769)
!4769 = !{!3862}
!4770 = !{!4771, !4772, !4773, !4774, !4775, !4776, !4777, !4778, !4779, !4780, !4784, !4785, !4786, !4787, !4788}
!4771 = !DILocalVariable(name: "out", arg: 1, scope: !4764, file: !8, line: 111, type: !4767)
!4772 = !DILocalVariable(name: "in", arg: 2, scope: !4764, file: !8, line: 111, type: !4767)
!4773 = !DILocalVariable(name: "n", arg: 3, scope: !4764, file: !8, line: 111, type: !5)
!4774 = !DILocalVariable(name: "ux", arg: 4, scope: !4764, file: !8, line: 111, type: !16)
!4775 = !DILocalVariable(name: "uz", arg: 5, scope: !4764, file: !8, line: 111, type: !16)
!4776 = !DILocalVariable(name: "cut", arg: 6, scope: !4764, file: !8, line: 111, type: !16)
!4777 = !DILocalVariable(name: "keep", arg: 7, scope: !4764, file: !8, line: 111, type: !5)
!4778 = !DILocalVariable(name: "i", scope: !4764, file: !8, line: 112, type: !5)
!4779 = !DILocalVariable(name: "m", scope: !4764, file: !8, line: 112, type: !5)
!4780 = !DILocalVariable(name: "a", scope: !4781, file: !8, line: 114, type: !71)
!4781 = distinct !DILexicalBlock(scope: !4782, file: !8, line: 113, column: 18)
!4782 = distinct !DILexicalBlock(scope: !4783, file: !8, line: 113, column: 2)
!4783 = distinct !DILexicalBlock(scope: !4764, file: !8, line: 113, column: 2)
!4784 = !DILocalVariable(name: "b", scope: !4781, file: !8, line: 114, type: !71)
!4785 = !DILocalVariable(name: "da", scope: !4781, file: !8, line: 114, type: !16)
!4786 = !DILocalVariable(name: "db", scope: !4781, file: !8, line: 114, type: !16)
!4787 = !DILocalVariable(name: "ia", scope: !4781, file: !8, line: 114, type: !5)
!4788 = !DILocalVariable(name: "ib", scope: !4781, file: !8, line: 114, type: !5)
!4789 = !DILocation(line: 0, scope: !4764)
!4790 = !DILocation(line: 113, column: 11, scope: !4782, atomGroup: 459, atomRank: 1)
!4791 = !DILocation(line: 113, column: 2, scope: !4783, atomGroup: 460, atomRank: 1)
!4792 = !DILocation(line: 114, column: 11, scope: !4781)
!4793 = !DILocation(line: 0, scope: !4781)
!4794 = !DILocation(line: 114, column: 25, scope: !4781)
!4795 = !DILocation(line: 114, column: 28, scope: !4781)
!4796 = !DILocation(line: 114, column: 20, scope: !4781)
!4797 = !DILocation(line: 114, column: 36, scope: !4781)
!4798 = !DILocation(line: 114, column: 40, scope: !4781)
!4799 = !DILocation(line: 114, column: 44, scope: !4781)
!4800 = !DILocation(line: 114, column: 48, scope: !4781)
!4801 = !DILocation(line: 114, column: 43, scope: !4781)
!4802 = !DILocation(line: 114, column: 51, scope: !4781)
!4803 = !DILocation(line: 114, column: 56, scope: !4781, atomGroup: 7, atomRank: 2)
!4804 = !DILocation(line: 114, column: 66, scope: !4781)
!4805 = !DILocation(line: 114, column: 70, scope: !4781)
!4806 = !DILocation(line: 114, column: 74, scope: !4781)
!4807 = !DILocation(line: 114, column: 78, scope: !4781)
!4808 = !DILocation(line: 114, column: 73, scope: !4781)
!4809 = !DILocation(line: 114, column: 81, scope: !4781)
!4810 = !DILocation(line: 114, column: 86, scope: !4781, atomGroup: 8, atomRank: 2)
!4811 = !DILocation(line: 114, column: 101, scope: !4781, atomGroup: 9, atomRank: 3)
!4812 = !DILocation(line: 114, column: 125, scope: !4781, atomGroup: 10, atomRank: 3)
!4813 = !DILocation(line: 115, column: 8, scope: !4814, atomGroup: 11, atomRank: 1)
!4814 = distinct !DILexicalBlock(scope: !4781, file: !8, line: 115, column: 6)
!4815 = !DILocation(line: 115, column: 23, scope: !4814)
!4816 = !DILocation(line: 0, scope: !4222, inlinedAt: !4817)
!4817 = distinct !DILocation(line: 115, column: 15, scope: !4814)
!4818 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 7, atomRank: 2)
!4819 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 8, atomRank: 2)
!4820 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 6, atomRank: 1)
!4821 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 462, atomRank: 2)
!4822 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 463, atomRank: 2)
!4823 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 464, atomRank: 2)
!4824 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 463, atomRank: 1)
!4825 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 468, atomRank: 2)
!4826 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 469, atomRank: 2)
!4827 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 470, atomRank: 2)
!4828 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 469, atomRank: 1)
!4829 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 474, atomRank: 2)
!4830 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 475, atomRank: 2)
!4831 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 476, atomRank: 2)
!4832 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 475, atomRank: 1)
!4833 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 480, atomRank: 2)
!4834 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 481, atomRank: 2)
!4835 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 482, atomRank: 2)
!4836 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 481, atomRank: 1)
!4837 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 486, atomRank: 2)
!4838 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 487, atomRank: 2)
!4839 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 488, atomRank: 2)
!4840 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 487, atomRank: 1)
!4841 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 492, atomRank: 2)
!4842 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 493, atomRank: 2)
!4843 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 494, atomRank: 2)
!4844 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 493, atomRank: 1)
!4845 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 498, atomRank: 2)
!4846 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 499, atomRank: 2)
!4847 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 500, atomRank: 2)
!4848 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 499, atomRank: 1)
!4849 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 504, atomRank: 2)
!4850 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 505, atomRank: 2)
!4851 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 506, atomRank: 2)
!4852 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 505, atomRank: 1)
!4853 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 510, atomRank: 2)
!4854 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 511, atomRank: 2)
!4855 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 512, atomRank: 2)
!4856 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 511, atomRank: 1)
!4857 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 516, atomRank: 2)
!4858 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 517, atomRank: 2)
!4859 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 518, atomRank: 2)
!4860 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 517, atomRank: 1)
!4861 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 522, atomRank: 2)
!4862 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 523, atomRank: 2)
!4863 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 524, atomRank: 2)
!4864 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 523, atomRank: 1)
!4865 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 528, atomRank: 2)
!4866 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 529, atomRank: 2)
!4867 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 530, atomRank: 2)
!4868 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 529, atomRank: 1)
!4869 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 534, atomRank: 2)
!4870 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 535, atomRank: 2)
!4871 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 536, atomRank: 2)
!4872 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 535, atomRank: 1)
!4873 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 540, atomRank: 2)
!4874 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 541, atomRank: 2)
!4875 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 542, atomRank: 2)
!4876 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 541, atomRank: 1)
!4877 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 546, atomRank: 2)
!4878 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 547, atomRank: 2)
!4879 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 548, atomRank: 2)
!4880 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 547, atomRank: 1)
!4881 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 552, atomRank: 2)
!4882 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 553, atomRank: 2)
!4883 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 554, atomRank: 2)
!4884 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 553, atomRank: 1)
!4885 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 558, atomRank: 2)
!4886 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 559, atomRank: 2)
!4887 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 560, atomRank: 2)
!4888 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 559, atomRank: 1)
!4889 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 564, atomRank: 2)
!4890 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 565, atomRank: 2)
!4891 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 566, atomRank: 2)
!4892 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 565, atomRank: 1)
!4893 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 570, atomRank: 2)
!4894 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 571, atomRank: 2)
!4895 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 572, atomRank: 2)
!4896 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 571, atomRank: 1)
!4897 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 576, atomRank: 2)
!4898 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 577, atomRank: 2)
!4899 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 578, atomRank: 2)
!4900 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 577, atomRank: 1)
!4901 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 582, atomRank: 2)
!4902 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 583, atomRank: 2)
!4903 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 584, atomRank: 2)
!4904 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 583, atomRank: 1)
!4905 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 588, atomRank: 2)
!4906 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 589, atomRank: 2)
!4907 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 590, atomRank: 2)
!4908 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 589, atomRank: 1)
!4909 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 594, atomRank: 2)
!4910 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 595, atomRank: 2)
!4911 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 596, atomRank: 2)
!4912 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 595, atomRank: 1)
!4913 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 600, atomRank: 2)
!4914 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 601, atomRank: 2)
!4915 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 602, atomRank: 2)
!4916 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 601, atomRank: 1)
!4917 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 606, atomRank: 2)
!4918 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 607, atomRank: 2)
!4919 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 608, atomRank: 2)
!4920 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 607, atomRank: 1)
!4921 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 612, atomRank: 2)
!4922 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 613, atomRank: 2)
!4923 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 614, atomRank: 2)
!4924 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 613, atomRank: 1)
!4925 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 618, atomRank: 2)
!4926 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 619, atomRank: 2)
!4927 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 620, atomRank: 2)
!4928 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 619, atomRank: 1)
!4929 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 624, atomRank: 2)
!4930 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 625, atomRank: 2)
!4931 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 626, atomRank: 2)
!4932 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 625, atomRank: 1)
!4933 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 630, atomRank: 2)
!4934 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 631, atomRank: 2)
!4935 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 632, atomRank: 2)
!4936 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 631, atomRank: 1)
!4937 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 636, atomRank: 2)
!4938 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 637, atomRank: 2)
!4939 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 638, atomRank: 2)
!4940 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 637, atomRank: 1)
!4941 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 642, atomRank: 2)
!4942 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 643, atomRank: 2)
!4943 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 644, atomRank: 2)
!4944 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 643, atomRank: 1)
!4945 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 648, atomRank: 2)
!4946 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 649, atomRank: 2)
!4947 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 650, atomRank: 2)
!4948 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 649, atomRank: 1)
!4949 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 654, atomRank: 2)
!4950 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 655, atomRank: 2)
!4951 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 656, atomRank: 2)
!4952 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 655, atomRank: 1)
!4953 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 660, atomRank: 2)
!4954 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 661, atomRank: 2)
!4955 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 662, atomRank: 2)
!4956 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 661, atomRank: 1)
!4957 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 666, atomRank: 2)
!4958 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 667, atomRank: 2)
!4959 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 668, atomRank: 2)
!4960 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 667, atomRank: 1)
!4961 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 672, atomRank: 2)
!4962 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 673, atomRank: 2)
!4963 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 674, atomRank: 2)
!4964 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 673, atomRank: 1)
!4965 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 678, atomRank: 2)
!4966 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 679, atomRank: 2)
!4967 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 680, atomRank: 2)
!4968 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 679, atomRank: 1)
!4969 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 684, atomRank: 2)
!4970 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 685, atomRank: 2)
!4971 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 686, atomRank: 2)
!4972 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 685, atomRank: 1)
!4973 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 690, atomRank: 2)
!4974 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 691, atomRank: 2)
!4975 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 692, atomRank: 2)
!4976 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 691, atomRank: 1)
!4977 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 696, atomRank: 2)
!4978 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 697, atomRank: 2)
!4979 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 698, atomRank: 2)
!4980 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 697, atomRank: 1)
!4981 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 702, atomRank: 2)
!4982 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 703, atomRank: 2)
!4983 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 704, atomRank: 2)
!4984 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 703, atomRank: 1)
!4985 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 708, atomRank: 2)
!4986 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 709, atomRank: 2)
!4987 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 710, atomRank: 2)
!4988 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 709, atomRank: 1)
!4989 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 714, atomRank: 2)
!4990 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 715, atomRank: 2)
!4991 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 716, atomRank: 2)
!4992 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 715, atomRank: 1)
!4993 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 720, atomRank: 2)
!4994 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 721, atomRank: 2)
!4995 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 722, atomRank: 2)
!4996 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 721, atomRank: 1)
!4997 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 726, atomRank: 2)
!4998 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 727, atomRank: 2)
!4999 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 728, atomRank: 2)
!5000 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 727, atomRank: 1)
!5001 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !4817, atomGroup: 732, atomRank: 2)
!5002 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 733, atomRank: 2)
!5003 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !4817, atomGroup: 734, atomRank: 2)
!5004 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 733, atomRank: 1)
!5005 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !4817, atomGroup: 739, atomRank: 2)
!5006 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !4817, atomGroup: 739, atomRank: 1)
!5007 = !DILocation(line: 115, column: 28, scope: !4814, atomGroup: 13, atomRank: 2)
!5008 = !DILocation(line: 116, column: 8, scope: !5009, atomGroup: 14, atomRank: 2)
!5009 = distinct !DILexicalBlock(scope: !4781, file: !8, line: 116, column: 6)
!5010 = !DILocation(line: 116, column: 12, scope: !5009, atomGroup: 14, atomRank: 1)
!5011 = !DILocation(line: 116, column: 32, scope: !5009, atomGroup: 16, atomRank: 2)
!5012 = !DILocation(line: 116, column: 27, scope: !5009)
!5013 = !DILocation(line: 116, column: 55, scope: !5009)
!5014 = !DILocation(line: 116, column: 51, scope: !5009)
!5015 = !DILocation(line: 0, scope: !1177, inlinedAt: !5016)
!5016 = distinct !DILocation(line: 116, column: 40, scope: !5009)
!5017 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !5016, atomGroup: 2, atomRank: 2)
!5018 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !5016, atomGroup: 2, atomRank: 1)
!5019 = !DILocalVariable(name: "d", arg: 1, scope: !5020, file: !8, line: 109, type: !71)
!5020 = distinct !DISubprogram(name: "td_lerp", scope: !8, file: !8, line: 109, type: !5021, scopeLine: 109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5023, keyInstructions: true)
!5021 = !DISubroutineType(types: !5022)
!5022 = !{null, !71, !165, !165, !16}
!5023 = !{!5019, !5024, !5025, !5026, !5027}
!5024 = !DILocalVariable(name: "a", arg: 2, scope: !5020, file: !8, line: 109, type: !165)
!5025 = !DILocalVariable(name: "b", arg: 3, scope: !5020, file: !8, line: 109, type: !165)
!5026 = !DILocalVariable(name: "t", arg: 4, scope: !5020, file: !8, line: 109, type: !16)
!5027 = !DILocalVariable(name: "i", scope: !5020, file: !8, line: 109, type: !5)
!5028 = !DILocation(line: 0, scope: !5020, inlinedAt: !5029)
!5029 = distinct !DILocation(line: 116, column: 19, scope: !5009)
!5030 = !DILocation(line: 109, column: 94, scope: !5031, inlinedAt: !5029)
!5031 = distinct !DILexicalBlock(scope: !5032, file: !8, line: 109, column: 72)
!5032 = distinct !DILexicalBlock(scope: !5020, file: !8, line: 109, column: 72)
!5033 = !DILocation(line: 109, column: 100, scope: !5031, inlinedAt: !5029)
!5034 = !DILocation(line: 109, column: 104, scope: !5031, inlinedAt: !5029)
!5035 = !DILocation(line: 109, column: 110, scope: !5031, inlinedAt: !5029)
!5036 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 4, atomRank: 2)
!5037 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 4, atomRank: 1)
!5038 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 415, atomRank: 2)
!5039 = !DILocation(line: 109, column: 89, scope: !5031, inlinedAt: !5029)
!5040 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 415, atomRank: 1)
!5041 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 419, atomRank: 2)
!5042 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 419, atomRank: 1)
!5043 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 423, atomRank: 2)
!5044 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 423, atomRank: 1)
!5045 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 427, atomRank: 2)
!5046 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 427, atomRank: 1)
!5047 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 431, atomRank: 2)
!5048 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 431, atomRank: 1)
!5049 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 435, atomRank: 2)
!5050 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 435, atomRank: 1)
!5051 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 439, atomRank: 2)
!5052 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 439, atomRank: 1)
!5053 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 443, atomRank: 2)
!5054 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 443, atomRank: 1)
!5055 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 447, atomRank: 2)
!5056 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 447, atomRank: 1)
!5057 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 451, atomRank: 2)
!5058 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 451, atomRank: 1)
!5059 = !DILocation(line: 109, column: 98, scope: !5031, inlinedAt: !5029, atomGroup: 455, atomRank: 2)
!5060 = !DILocation(line: 109, column: 93, scope: !5031, inlinedAt: !5029, atomGroup: 455, atomRank: 1)
!5061 = !DILocation(line: 116, column: 19, scope: !5009)
!5062 = !DILocation(line: 113, column: 11, scope: !4782, atomGroup: 3, atomRank: 1)
!5063 = !DILocation(line: 113, column: 2, scope: !4783, atomGroup: 4, atomRank: 1)
!5064 = distinct !{!5064, !5065, !5066}
!5065 = !DILocation(line: 113, column: 2, scope: !4783)
!5066 = !DILocation(line: 117, column: 2, scope: !4783)
!5067 = !DILocation(line: 118, column: 2, scope: !4764, atomGroup: 20, atomRank: 1)
!5068 = distinct !DISubprogram(name: "td_fan", scope: !8, file: !8, line: 135, type: !5069, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5071, keyInstructions: true)
!5069 = !DISubroutineType(cc: DW_CC_nocall, types: !5070)
!5070 = !{null, !4767, !5, !202, !165, !165, !165, !165, !3653, !2341, !137}
!5071 = !{!5072, !5073, !5074, !5075, !5076, !5077, !5078, !5079, !5080, !5081, !5082, !5083, !5084, !5085, !5090, !5091, !5094, !5099, !5100, !5101}
!5072 = !DILocalVariable(name: "p", arg: 1, scope: !5068, file: !8, line: 135, type: !4767)
!5073 = !DILocalVariable(name: "n", arg: 2, scope: !5068, file: !8, line: 135, type: !5)
!5074 = !DILocalVariable(name: "s", arg: 3, scope: !5068, file: !8, line: 135, type: !202)
!5075 = !DILocalVariable(name: "h", arg: 4, scope: !5068, file: !8, line: 135, type: !165)
!5076 = !DILocalVariable(name: "shade", arg: 5, scope: !5068, file: !8, line: 135, type: !165)
!5077 = !DILocalVariable(name: "cover", arg: 6, scope: !5068, file: !8, line: 135, type: !165)
!5078 = !DILocalVariable(name: "box", arg: 7, scope: !5068, file: !8, line: 135, type: !165)
!5079 = !DILocalVariable(name: "soil", arg: 8, scope: !5068, file: !8, line: 135, type: !3653)
!5080 = !DILocalVariable(name: "cb", arg: 9, scope: !5068, file: !8, line: 135, type: !2341)
!5081 = !DILocalVariable(name: "user", arg: 10, scope: !5068, file: !8, line: 135, type: !137)
!5082 = !DILocalVariable(name: "tri", scope: !5068, file: !8, line: 136, type: !106)
!5083 = !DILocalVariable(name: "i", scope: !5068, file: !8, line: 136, type: !5)
!5084 = !DILocalVariable(name: "j", scope: !5068, file: !8, line: 136, type: !5)
!5085 = !DILocalVariable(name: "w", scope: !5086, file: !8, line: 139, type: !16)
!5086 = distinct !DILexicalBlock(scope: !5087, file: !8, line: 138, column: 23)
!5087 = distinct !DILexicalBlock(scope: !5088, file: !8, line: 138, column: 7)
!5088 = distinct !DILexicalBlock(scope: !5089, file: !8, line: 138, column: 7)
!5089 = distinct !DILexicalBlock(scope: !5068, file: !8, line: 138, column: 5)
!5090 = !DILocalVariable(name: "k", scope: !5086, file: !8, line: 139, type: !16)
!5091 = !DILocalVariable(name: "l", scope: !5092, file: !8, line: 141, type: !16)
!5092 = distinct !DILexicalBlock(scope: !5093, file: !8, line: 141, column: 11)
!5093 = distinct !DILexicalBlock(scope: !5086, file: !8, line: 141, column: 6)
!5094 = !DILocalVariable(name: "ids", scope: !5095, file: !8, line: 146, type: !5098)
!5095 = distinct !DILexicalBlock(scope: !5096, file: !8, line: 145, column: 20)
!5096 = distinct !DILexicalBlock(scope: !5097, file: !8, line: 145, column: 2)
!5097 = distinct !DILexicalBlock(scope: !5068, file: !8, line: 145, column: 2)
!5098 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 96, elements: !194)
!5099 = !DILocalVariable(name: "cx", scope: !5095, file: !8, line: 147, type: !16)
!5100 = !DILocalVariable(name: "cy", scope: !5095, file: !8, line: 147, type: !16)
!5101 = !DILocalVariable(name: "cz", scope: !5095, file: !8, line: 148, type: !16)
!5102 = distinct !DIAssignID()
!5103 = distinct !DIAssignID()
!5104 = !DILocation(line: 0, scope: !5068)
!5105 = distinct !DIAssignID()
!5106 = !DILocation(line: 0, scope: !5095)
!5107 = !DILocation(line: 136, column: 2, scope: !5068)
!5108 = !DILocalVariable(name: "p", arg: 1, scope: !5109, file: !8, line: 120, type: !4767)
!5109 = distinct !DISubprogram(name: "td_poly_in_box", scope: !8, file: !8, line: 120, type: !5110, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5112, keyInstructions: true)
!5110 = !DISubroutineType(types: !5111)
!5111 = !{!5, !4767, !5, !165}
!5112 = !{!5108, !5113, !5114, !5115, !5116, !5117, !5118, !5119}
!5113 = !DILocalVariable(name: "n", arg: 2, scope: !5109, file: !8, line: 120, type: !5)
!5114 = !DILocalVariable(name: "box", arg: 3, scope: !5109, file: !8, line: 120, type: !165)
!5115 = !DILocalVariable(name: "i", scope: !5109, file: !8, line: 121, type: !5)
!5116 = !DILocalVariable(name: "x0", scope: !5109, file: !8, line: 121, type: !16)
!5117 = !DILocalVariable(name: "x1", scope: !5109, file: !8, line: 121, type: !16)
!5118 = !DILocalVariable(name: "z0", scope: !5109, file: !8, line: 121, type: !16)
!5119 = !DILocalVariable(name: "z1", scope: !5109, file: !8, line: 121, type: !16)
!5120 = !DILocation(line: 0, scope: !5109, inlinedAt: !5121)
!5121 = distinct !DILocation(line: 137, column: 11, scope: !5122)
!5122 = distinct !DILexicalBlock(scope: !5068, file: !8, line: 137, column: 5)
!5123 = !DILocation(line: 122, column: 6, scope: !5124, inlinedAt: !5121, atomGroup: 5, atomRank: 2)
!5124 = distinct !DILexicalBlock(scope: !5109, file: !8, line: 122, column: 5)
!5125 = !DILocation(line: 122, column: 5, scope: !5124, inlinedAt: !5121, atomGroup: 5, atomRank: 1)
!5126 = !DILocation(line: 121, column: 34, scope: !5109, inlinedAt: !5121)
!5127 = !DILocation(line: 121, column: 34, scope: !5109, inlinedAt: !5121, atomGroup: 3, atomRank: 2)
!5128 = !DILocation(line: 121, column: 17, scope: !5109, inlinedAt: !5121, atomGroup: 1, atomRank: 2)
!5129 = !DILocation(line: 123, column: 11, scope: !5130, inlinedAt: !5121, atomGroup: 8, atomRank: 1)
!5130 = distinct !DILexicalBlock(scope: !5131, file: !8, line: 123, column: 2)
!5131 = distinct !DILexicalBlock(scope: !5109, file: !8, line: 123, column: 2)
!5132 = !DILocation(line: 123, column: 2, scope: !5131, inlinedAt: !5121, atomGroup: 744, atomRank: 1)
!5133 = !DILocation(line: 123, column: 32, scope: !5134, inlinedAt: !5121)
!5134 = distinct !DILexicalBlock(scope: !5130, file: !8, line: 123, column: 18)
!5135 = !DILocation(line: 0, scope: !215, inlinedAt: !5136)
!5136 = distinct !DILocation(line: 123, column: 22, scope: !5134, inlinedAt: !5121)
!5137 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !5136, atomGroup: 2, atomRank: 2)
!5138 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !5136, atomGroup: 2, atomRank: 1)
!5139 = !DILocation(line: 0, scope: !229, inlinedAt: !5140)
!5140 = distinct !DILocation(line: 123, column: 44, scope: !5134, inlinedAt: !5121)
!5141 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !5140, atomGroup: 2, atomRank: 2)
!5142 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !5140, atomGroup: 2, atomRank: 1)
!5143 = !DILocation(line: 123, column: 76, scope: !5134, inlinedAt: !5121)
!5144 = !DILocation(line: 0, scope: !215, inlinedAt: !5145)
!5145 = distinct !DILocation(line: 123, column: 66, scope: !5134, inlinedAt: !5121)
!5146 = !DILocation(line: 34, column: 46, scope: !215, inlinedAt: !5145, atomGroup: 2, atomRank: 2)
!5147 = !DILocation(line: 34, column: 45, scope: !215, inlinedAt: !5145, atomGroup: 2, atomRank: 1)
!5148 = !DILocation(line: 0, scope: !229, inlinedAt: !5149)
!5149 = distinct !DILocation(line: 123, column: 88, scope: !5134, inlinedAt: !5121)
!5150 = !DILocation(line: 35, column: 46, scope: !229, inlinedAt: !5149, atomGroup: 2, atomRank: 2)
!5151 = !DILocation(line: 35, column: 45, scope: !229, inlinedAt: !5149, atomGroup: 2, atomRank: 1)
!5152 = !DILocation(line: 123, column: 15, scope: !5130, inlinedAt: !5121, atomGroup: 14, atomRank: 2)
!5153 = !DILocation(line: 123, column: 2, scope: !5131, inlinedAt: !5121, atomGroup: 9, atomRank: 1)
!5154 = distinct !{!5154, !5155, !5156}
!5155 = !DILocation(line: 123, column: 2, scope: !5131, inlinedAt: !5121)
!5156 = !DILocation(line: 123, column: 107, scope: !5131, inlinedAt: !5121)
!5157 = !DILocation(line: 124, column: 13, scope: !5109, inlinedAt: !5121)
!5158 = !DILocation(line: 124, column: 11, scope: !5109, inlinedAt: !5121, atomGroup: 17, atomRank: 2)
!5159 = !DILocation(line: 124, column: 19, scope: !5109, inlinedAt: !5121, atomGroup: 17, atomRank: 1)
!5160 = !DILocation(line: 124, column: 25, scope: !5109, inlinedAt: !5121)
!5161 = !DILocation(line: 124, column: 23, scope: !5109, inlinedAt: !5121, atomGroup: 18, atomRank: 2)
!5162 = !DILocation(line: 124, column: 31, scope: !5109, inlinedAt: !5121, atomGroup: 18, atomRank: 1)
!5163 = !DILocation(line: 124, column: 37, scope: !5109, inlinedAt: !5121)
!5164 = !DILocation(line: 124, column: 35, scope: !5109, inlinedAt: !5121, atomGroup: 19, atomRank: 2)
!5165 = !DILocation(line: 124, column: 43, scope: !5109, inlinedAt: !5121, atomGroup: 19, atomRank: 1)
!5166 = !DILocation(line: 124, column: 49, scope: !5109, inlinedAt: !5121)
!5167 = !DILocation(line: 124, column: 47, scope: !5109, inlinedAt: !5121)
!5168 = !DILocation(line: 137, column: 8, scope: !5122, atomGroup: 2, atomRank: 1)
!5169 = !DILocation(line: 138, column: 5, scope: !5089, atomGroup: 4, atomRank: 2)
!5170 = !DILocation(line: 138, column: 5, scope: !5089, atomGroup: 4, atomRank: 1)
!5171 = !DILocation(line: 138, column: 16, scope: !5087, atomGroup: 6, atomRank: 1)
!5172 = !DILocation(line: 138, column: 7, scope: !5088, atomGroup: 856, atomRank: 1)
!5173 = !DILocation(line: 139, column: 23, scope: !5086)
!5174 = !DILocation(line: 139, column: 31, scope: !5086)
!5175 = !DILocation(line: 139, column: 39, scope: !5086)
!5176 = !DILocation(line: 0, scope: !4099, inlinedAt: !5177)
!5177 = distinct !DILocation(line: 139, column: 11, scope: !5086)
!5178 = !DILocation(line: 104, column: 17, scope: !4099, inlinedAt: !5177)
!5179 = !DILocation(line: 104, column: 23, scope: !4099, inlinedAt: !5177)
!5180 = !DILocation(line: 104, column: 32, scope: !4099, inlinedAt: !5177)
!5181 = !DILocation(line: 104, column: 28, scope: !4099, inlinedAt: !5177)
!5182 = !DILocation(line: 104, column: 25, scope: !4099, inlinedAt: !5177)
!5183 = !DILocation(line: 104, column: 19, scope: !4099, inlinedAt: !5177)
!5184 = !DILocation(line: 104, column: 39, scope: !4099, inlinedAt: !5177)
!5185 = !DILocation(line: 104, column: 48, scope: !4099, inlinedAt: !5177)
!5186 = !DILocation(line: 104, column: 44, scope: !4099, inlinedAt: !5177)
!5187 = !DILocation(line: 104, column: 41, scope: !4099, inlinedAt: !5177)
!5188 = !DILocation(line: 104, column: 35, scope: !4099, inlinedAt: !5177)
!5189 = !DILocation(line: 104, column: 12, scope: !4099, inlinedAt: !5177, atomGroup: 1, atomRank: 2)
!5190 = !DILocation(line: 104, column: 73, scope: !4099, inlinedAt: !5177)
!5191 = !DILocation(line: 104, column: 69, scope: !4099, inlinedAt: !5177)
!5192 = !DILocation(line: 104, column: 74, scope: !4099, inlinedAt: !5177, atomGroup: 2, atomRank: 2)
!5193 = !DILocation(line: 104, column: 95, scope: !4099, inlinedAt: !5177)
!5194 = !DILocation(line: 104, column: 100, scope: !4099, inlinedAt: !5177, atomGroup: 3, atomRank: 2)
!5195 = !DILocation(line: 105, column: 8, scope: !4129, inlinedAt: !5177)
!5196 = !DILocation(line: 105, column: 7, scope: !4129, inlinedAt: !5177, atomGroup: 4, atomRank: 2)
!5197 = !DILocation(line: 105, column: 7, scope: !4129, inlinedAt: !5177, atomGroup: 4, atomRank: 1)
!5198 = !DILocation(line: 105, column: 31, scope: !4129, inlinedAt: !5177)
!5199 = !DILocation(line: 105, column: 34, scope: !4129, inlinedAt: !5177)
!5200 = !DILocation(line: 105, column: 38, scope: !4129, inlinedAt: !5177)
!5201 = !DILocation(line: 105, column: 29, scope: !4129, inlinedAt: !5177)
!5202 = !DILocation(line: 0, scope: !1177, inlinedAt: !5203)
!5203 = distinct !DILocation(line: 105, column: 19, scope: !4129, inlinedAt: !5177)
!5204 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !5203, atomGroup: 2, atomRank: 2)
!5205 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !5203, atomGroup: 2, atomRank: 1)
!5206 = !DILocation(line: 105, column: 12, scope: !4129, inlinedAt: !5177, atomGroup: 5, atomRank: 1)
!5207 = !DILocation(line: 106, column: 7, scope: !4142, inlinedAt: !5177, atomGroup: 6, atomRank: 2)
!5208 = !DILocation(line: 106, column: 7, scope: !4142, inlinedAt: !5177, atomGroup: 6, atomRank: 1)
!5209 = !DILocation(line: 106, column: 34, scope: !4142, inlinedAt: !5177)
!5210 = !DILocation(line: 106, column: 40, scope: !4142, inlinedAt: !5177)
!5211 = !DILocation(line: 106, column: 30, scope: !4142, inlinedAt: !5177)
!5212 = !DILocation(line: 0, scope: !1177, inlinedAt: !5213)
!5213 = distinct !DILocation(line: 106, column: 20, scope: !4142, inlinedAt: !5177)
!5214 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !5213, atomGroup: 2, atomRank: 2)
!5215 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !5213, atomGroup: 2, atomRank: 1)
!5216 = !DILocation(line: 106, column: 13, scope: !4142, inlinedAt: !5177, atomGroup: 7, atomRank: 1)
!5217 = !DILocation(line: 0, scope: !5086)
!5218 = !DILocation(line: 139, column: 55, scope: !5086)
!5219 = !DILocation(line: 139, column: 54, scope: !5086)
!5220 = !DILocation(line: 139, column: 64, scope: !5086)
!5221 = !DILocation(line: 139, column: 51, scope: !5086, atomGroup: 9, atomRank: 2)
!5222 = !DILocation(line: 140, column: 12, scope: !5086)
!5223 = !DILocation(line: 140, column: 16, scope: !5086)
!5224 = !DILocation(line: 140, column: 10, scope: !5086, atomGroup: 10, atomRank: 2)
!5225 = !DILocation(line: 140, column: 10, scope: !5086, atomGroup: 10, atomRank: 1)
!5226 = !DILocation(line: 141, column: 6, scope: !5093, atomGroup: 11, atomRank: 1)
!5227 = !DILocation(line: 142, column: 8, scope: !5228)
!5228 = distinct !DILexicalBlock(scope: !5093, file: !8, line: 142, column: 7)
!5229 = !DILocation(line: 142, column: 15, scope: !5228)
!5230 = !DILocation(line: 142, column: 15, scope: !5228, atomGroup: 17, atomRank: 2)
!5231 = !DILocation(line: 142, column: 15, scope: !5228, atomGroup: 17, atomRank: 1)
!5232 = !DILocation(line: 142, column: 19, scope: !5228)
!5233 = !DILocation(line: 142, column: 26, scope: !5228)
!5234 = !DILocation(line: 142, column: 26, scope: !5228, atomGroup: 18, atomRank: 2)
!5235 = !DILocation(line: 142, column: 26, scope: !5228, atomGroup: 18, atomRank: 1)
!5236 = !DILocation(line: 142, column: 30, scope: !5228)
!5237 = !DILocation(line: 142, column: 37, scope: !5228)
!5238 = !DILocation(line: 142, column: 37, scope: !5228, atomGroup: 19, atomRank: 2)
!5239 = !DILocation(line: 142, column: 37, scope: !5228, atomGroup: 19, atomRank: 1)
!5240 = !DILocation(line: 138, column: 20, scope: !5087, atomGroup: 20, atomRank: 2)
!5241 = !DILocation(line: 138, column: 7, scope: !5088, atomGroup: 7, atomRank: 1)
!5242 = !DILocation(line: 141, column: 47, scope: !5092)
!5243 = !DILocation(line: 141, column: 33, scope: !5092, atomGroup: 12, atomRank: 2)
!5244 = !DILocation(line: 0, scope: !5092)
!5245 = !DILocation(line: 141, column: 58, scope: !5092)
!5246 = !DILocation(line: 141, column: 70, scope: !5092, atomGroup: 13, atomRank: 2)
!5247 = !DILocation(line: 141, column: 50, scope: !5092)
!5248 = !DILocation(line: 141, column: 57, scope: !5092, atomGroup: 13, atomRank: 1)
!5249 = !DILocation(line: 141, column: 81, scope: !5092)
!5250 = !DILocation(line: 141, column: 93, scope: !5092, atomGroup: 14, atomRank: 2)
!5251 = !DILocation(line: 141, column: 73, scope: !5092)
!5252 = !DILocation(line: 141, column: 80, scope: !5092, atomGroup: 14, atomRank: 1)
!5253 = !DILocation(line: 141, column: 104, scope: !5092)
!5254 = !DILocation(line: 141, column: 116, scope: !5092, atomGroup: 15, atomRank: 2)
!5255 = !DILocation(line: 141, column: 96, scope: !5092)
!5256 = !DILocation(line: 141, column: 103, scope: !5092, atomGroup: 15, atomRank: 1)
!5257 = !DILocation(line: 141, column: 131, scope: !5092)
!5258 = !DILocation(line: 141, column: 130, scope: !5092)
!5259 = !DILocation(line: 141, column: 139, scope: !5092, atomGroup: 16, atomRank: 2)
!5260 = !DILocation(line: 141, column: 119, scope: !5092)
!5261 = !DILocation(line: 141, column: 126, scope: !5092, atomGroup: 16, atomRank: 1)
!5262 = !DILocation(line: 141, column: 172, scope: !5092)
!5263 = !DILocation(line: 141, column: 181, scope: !5092)
!5264 = !DILocalVariable(name: "s", arg: 1, scope: !5265, file: !8, line: 128, type: !202)
!5265 = distinct !DISubprogram(name: "td_soil_uv", scope: !8, file: !8, line: 128, type: !5266, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5268, keyInstructions: true)
!5266 = !DISubroutineType(types: !5267)
!5267 = !{null, !202, !16, !16, !71, !71}
!5268 = !{!5264, !5269, !5270, !5271, !5272}
!5269 = !DILocalVariable(name: "x", arg: 2, scope: !5265, file: !8, line: 128, type: !16)
!5270 = !DILocalVariable(name: "z", arg: 3, scope: !5265, file: !8, line: 128, type: !16)
!5271 = !DILocalVariable(name: "u", arg: 4, scope: !5265, file: !8, line: 128, type: !71)
!5272 = !DILocalVariable(name: "v", arg: 5, scope: !5265, file: !8, line: 128, type: !71)
!5273 = !DILocation(line: 0, scope: !5265, inlinedAt: !5274)
!5274 = distinct !DILocation(line: 141, column: 142, scope: !5092)
!5275 = !DILocation(line: 131, column: 14, scope: !5265, inlinedAt: !5274, atomGroup: 1, atomRank: 2)
!5276 = !DILocation(line: 131, column: 12, scope: !5265, inlinedAt: !5274, atomGroup: 1, atomRank: 1)
!5277 = !DILocation(line: 131, column: 33, scope: !5265, inlinedAt: !5274, atomGroup: 2, atomRank: 2)
!5278 = !DILocation(line: 131, column: 31, scope: !5265, inlinedAt: !5274, atomGroup: 2, atomRank: 1)
!5279 = !DILocation(line: 138, column: 20, scope: !5087, atomGroup: 1098, atomRank: 2)
!5280 = !DILocation(line: 138, column: 16, scope: !5087, atomGroup: 1099, atomRank: 1)
!5281 = !DILocation(line: 138, column: 7, scope: !5088, atomGroup: 1100, atomRank: 1)
!5282 = !DILocation(line: 144, column: 33, scope: !5283)
!5283 = distinct !DILexicalBlock(scope: !5284, file: !8, line: 144, column: 33)
!5284 = distinct !DILexicalBlock(scope: !5285, file: !8, line: 144, column: 14)
!5285 = distinct !DILexicalBlock(scope: !5286, file: !8, line: 144, column: 14)
!5286 = distinct !DILexicalBlock(scope: !5287, file: !8, line: 144, column: 13)
!5287 = distinct !DILexicalBlock(scope: !5068, file: !8, line: 144, column: 5)
!5288 = !DILocation(line: 144, column: 40, scope: !5283, atomGroup: 27, atomRank: 2)
!5289 = !DILocation(line: 144, column: 40, scope: !5283, atomGroup: 27, atomRank: 1)
!5290 = !DILocation(line: 144, column: 27, scope: !5284, atomGroup: 29, atomRank: 2)
!5291 = !DILocation(line: 144, column: 23, scope: !5284, atomGroup: 25, atomRank: 1)
!5292 = !DILocation(line: 144, column: 14, scope: !5285, atomGroup: 26, atomRank: 1)
!5293 = distinct !{!5293, !5294, !5295}
!5294 = !DILocation(line: 144, column: 14, scope: !5285)
!5295 = !DILocation(line: 144, column: 55, scope: !5285)
!5296 = !DILocation(line: 144, column: 65, scope: !5297, atomGroup: 31, atomRank: 2)
!5297 = distinct !DILexicalBlock(scope: !5286, file: !8, line: 144, column: 64)
!5298 = !DILocation(line: 144, column: 65, scope: !5297, atomGroup: 31, atomRank: 1)
!5299 = !DILocation(line: 145, column: 2, scope: !5097, atomGroup: 862, atomRank: 1)
!5300 = !DILocation(line: 145, column: 13, scope: !5096, atomGroup: 34, atomRank: 1)
!5301 = !DILocation(line: 146, column: 3, scope: !5095)
!5302 = !DILocation(line: 146, column: 14, scope: !5095, atomGroup: 36, atomRank: 1)
!5303 = distinct !DIAssignID()
!5304 = distinct !DIAssignID()
!5305 = distinct !DIAssignID()
!5306 = !DILocation(line: 147, column: 13, scope: !5095)
!5307 = !DILocation(line: 147, column: 21, scope: !5095)
!5308 = !DILocation(line: 147, column: 20, scope: !5095)
!5309 = !DILocation(line: 147, column: 31, scope: !5095)
!5310 = !DILocation(line: 147, column: 41, scope: !5095)
!5311 = !DILocation(line: 147, column: 40, scope: !5095)
!5312 = !DILocation(line: 147, column: 29, scope: !5095)
!5313 = !DILocation(line: 147, column: 51, scope: !5095)
!5314 = !DILocation(line: 147, column: 58, scope: !5095)
!5315 = !DILocation(line: 147, column: 69, scope: !5095)
!5316 = !DILocation(line: 147, column: 78, scope: !5095)
!5317 = !DILocation(line: 147, column: 67, scope: !5095)
!5318 = !DILocation(line: 147, column: 49, scope: !5095, atomGroup: 37, atomRank: 2)
!5319 = !DILocation(line: 147, column: 110, scope: !5095)
!5320 = !DILocation(line: 147, column: 120, scope: !5095)
!5321 = !DILocation(line: 147, column: 119, scope: !5095)
!5322 = !DILocation(line: 147, column: 108, scope: !5095)
!5323 = !DILocation(line: 147, column: 130, scope: !5095)
!5324 = !DILocation(line: 147, column: 137, scope: !5095)
!5325 = !DILocation(line: 147, column: 146, scope: !5095)
!5326 = !DILocation(line: 147, column: 128, scope: !5095, atomGroup: 38, atomRank: 2)
!5327 = !DILocation(line: 148, column: 29, scope: !5095)
!5328 = !DILocation(line: 148, column: 67, scope: !5095)
!5329 = !DILocation(line: 148, column: 49, scope: !5095, atomGroup: 39, atomRank: 2)
!5330 = !DILocation(line: 149, column: 8, scope: !5331)
!5331 = distinct !DILexicalBlock(scope: !5095, file: !8, line: 149, column: 6)
!5332 = !DILocation(line: 149, column: 14, scope: !5331)
!5333 = !DILocation(line: 149, column: 11, scope: !5331)
!5334 = !DILocation(line: 149, column: 20, scope: !5331)
!5335 = !DILocation(line: 149, column: 17, scope: !5331)
!5336 = !DILocation(line: 149, column: 23, scope: !5331, atomGroup: 40, atomRank: 2)
!5337 = !DILocation(line: 149, column: 23, scope: !5331, atomGroup: 40, atomRank: 1)
!5338 = !DILocation(line: 150, column: 30, scope: !5339)
!5339 = distinct !DILexicalBlock(scope: !5340, file: !8, line: 150, column: 3)
!5340 = distinct !DILexicalBlock(scope: !5095, file: !8, line: 150, column: 3)
!5341 = !DILocation(line: 150, column: 38, scope: !5339)
!5342 = !DILocation(line: 150, column: 36, scope: !5339)
!5343 = !DILocation(line: 0, scope: !4222, inlinedAt: !5344)
!5344 = distinct !DILocation(line: 150, column: 19, scope: !5339)
!5345 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 7, atomRank: 2)
!5346 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 6, atomRank: 2)
!5347 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 8, atomRank: 2)
!5348 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 6, atomRank: 1)
!5349 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 863, atomRank: 2)
!5350 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 864, atomRank: 2)
!5351 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 865, atomRank: 2)
!5352 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 864, atomRank: 1)
!5353 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 868, atomRank: 2)
!5354 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 869, atomRank: 2)
!5355 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 870, atomRank: 2)
!5356 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 869, atomRank: 1)
!5357 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 873, atomRank: 2)
!5358 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 874, atomRank: 2)
!5359 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 875, atomRank: 2)
!5360 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 874, atomRank: 1)
!5361 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 878, atomRank: 2)
!5362 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 879, atomRank: 2)
!5363 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 880, atomRank: 2)
!5364 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 879, atomRank: 1)
!5365 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 883, atomRank: 2)
!5366 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 884, atomRank: 2)
!5367 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 885, atomRank: 2)
!5368 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 884, atomRank: 1)
!5369 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 888, atomRank: 2)
!5370 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 889, atomRank: 2)
!5371 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 890, atomRank: 2)
!5372 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 889, atomRank: 1)
!5373 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 893, atomRank: 2)
!5374 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 894, atomRank: 2)
!5375 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 895, atomRank: 2)
!5376 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 894, atomRank: 1)
!5377 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 898, atomRank: 2)
!5378 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 899, atomRank: 2)
!5379 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 900, atomRank: 2)
!5380 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 899, atomRank: 1)
!5381 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 903, atomRank: 2)
!5382 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 904, atomRank: 2)
!5383 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 905, atomRank: 2)
!5384 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 904, atomRank: 1)
!5385 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 908, atomRank: 2)
!5386 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 909, atomRank: 2)
!5387 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 910, atomRank: 2)
!5388 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 909, atomRank: 1)
!5389 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 913, atomRank: 2)
!5390 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 914, atomRank: 2)
!5391 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 915, atomRank: 2)
!5392 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 914, atomRank: 1)
!5393 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 918, atomRank: 2)
!5394 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 919, atomRank: 2)
!5395 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 920, atomRank: 2)
!5396 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 919, atomRank: 1)
!5397 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 923, atomRank: 2)
!5398 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 924, atomRank: 2)
!5399 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 925, atomRank: 2)
!5400 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 924, atomRank: 1)
!5401 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 928, atomRank: 2)
!5402 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 929, atomRank: 2)
!5403 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 930, atomRank: 2)
!5404 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 929, atomRank: 1)
!5405 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 933, atomRank: 2)
!5406 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 934, atomRank: 2)
!5407 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 935, atomRank: 2)
!5408 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 934, atomRank: 1)
!5409 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 938, atomRank: 2)
!5410 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 939, atomRank: 2)
!5411 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 940, atomRank: 2)
!5412 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 939, atomRank: 1)
!5413 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 943, atomRank: 2)
!5414 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 944, atomRank: 2)
!5415 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 945, atomRank: 2)
!5416 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 944, atomRank: 1)
!5417 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 948, atomRank: 2)
!5418 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 949, atomRank: 2)
!5419 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 950, atomRank: 2)
!5420 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 949, atomRank: 1)
!5421 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 953, atomRank: 2)
!5422 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 954, atomRank: 2)
!5423 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 955, atomRank: 2)
!5424 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 954, atomRank: 1)
!5425 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 958, atomRank: 2)
!5426 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 959, atomRank: 2)
!5427 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 960, atomRank: 2)
!5428 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 959, atomRank: 1)
!5429 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 963, atomRank: 2)
!5430 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 964, atomRank: 2)
!5431 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 965, atomRank: 2)
!5432 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 964, atomRank: 1)
!5433 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 968, atomRank: 2)
!5434 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 969, atomRank: 2)
!5435 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 970, atomRank: 2)
!5436 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 969, atomRank: 1)
!5437 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 973, atomRank: 2)
!5438 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 974, atomRank: 2)
!5439 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 975, atomRank: 2)
!5440 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 974, atomRank: 1)
!5441 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 978, atomRank: 2)
!5442 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 979, atomRank: 2)
!5443 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 980, atomRank: 2)
!5444 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 979, atomRank: 1)
!5445 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 983, atomRank: 2)
!5446 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 984, atomRank: 2)
!5447 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 985, atomRank: 2)
!5448 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 984, atomRank: 1)
!5449 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 988, atomRank: 2)
!5450 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 989, atomRank: 2)
!5451 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 990, atomRank: 2)
!5452 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 989, atomRank: 1)
!5453 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 993, atomRank: 2)
!5454 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 994, atomRank: 2)
!5455 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 995, atomRank: 2)
!5456 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 994, atomRank: 1)
!5457 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 998, atomRank: 2)
!5458 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 999, atomRank: 2)
!5459 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1000, atomRank: 2)
!5460 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 999, atomRank: 1)
!5461 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1003, atomRank: 2)
!5462 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1004, atomRank: 2)
!5463 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1005, atomRank: 2)
!5464 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1004, atomRank: 1)
!5465 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1008, atomRank: 2)
!5466 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1009, atomRank: 2)
!5467 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1010, atomRank: 2)
!5468 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1009, atomRank: 1)
!5469 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1013, atomRank: 2)
!5470 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1014, atomRank: 2)
!5471 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1015, atomRank: 2)
!5472 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1014, atomRank: 1)
!5473 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1018, atomRank: 2)
!5474 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1019, atomRank: 2)
!5475 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1020, atomRank: 2)
!5476 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1019, atomRank: 1)
!5477 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1023, atomRank: 2)
!5478 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1024, atomRank: 2)
!5479 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1025, atomRank: 2)
!5480 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1024, atomRank: 1)
!5481 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1028, atomRank: 2)
!5482 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1029, atomRank: 2)
!5483 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1030, atomRank: 2)
!5484 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1029, atomRank: 1)
!5485 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1033, atomRank: 2)
!5486 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1034, atomRank: 2)
!5487 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1035, atomRank: 2)
!5488 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1034, atomRank: 1)
!5489 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1038, atomRank: 2)
!5490 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1039, atomRank: 2)
!5491 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1040, atomRank: 2)
!5492 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1039, atomRank: 1)
!5493 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1043, atomRank: 2)
!5494 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1044, atomRank: 2)
!5495 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1045, atomRank: 2)
!5496 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1044, atomRank: 1)
!5497 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1048, atomRank: 2)
!5498 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1049, atomRank: 2)
!5499 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1050, atomRank: 2)
!5500 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1049, atomRank: 1)
!5501 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1053, atomRank: 2)
!5502 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1054, atomRank: 2)
!5503 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1055, atomRank: 2)
!5504 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1054, atomRank: 1)
!5505 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1058, atomRank: 2)
!5506 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1059, atomRank: 2)
!5507 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1060, atomRank: 2)
!5508 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1059, atomRank: 1)
!5509 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1063, atomRank: 2)
!5510 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1064, atomRank: 2)
!5511 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1065, atomRank: 2)
!5512 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1064, atomRank: 1)
!5513 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1068, atomRank: 2)
!5514 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1069, atomRank: 2)
!5515 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1070, atomRank: 2)
!5516 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1069, atomRank: 1)
!5517 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1073, atomRank: 2)
!5518 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1074, atomRank: 2)
!5519 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1075, atomRank: 2)
!5520 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1074, atomRank: 1)
!5521 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1078, atomRank: 2)
!5522 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1079, atomRank: 2)
!5523 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1080, atomRank: 2)
!5524 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1079, atomRank: 1)
!5525 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1083, atomRank: 2)
!5526 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1084, atomRank: 2)
!5527 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1085, atomRank: 2)
!5528 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1084, atomRank: 1)
!5529 = !DILocation(line: 33, column: 109, scope: !4222, inlinedAt: !5344, atomGroup: 1088, atomRank: 2)
!5530 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1089, atomRank: 2)
!5531 = !DILocation(line: 33, column: 104, scope: !4222, inlinedAt: !5344, atomGroup: 1090, atomRank: 2)
!5532 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1089, atomRank: 1)
!5533 = !DILocation(line: 33, column: 107, scope: !4222, inlinedAt: !5344, atomGroup: 1094, atomRank: 2)
!5534 = !DILocation(line: 33, column: 106, scope: !4222, inlinedAt: !5344, atomGroup: 1094, atomRank: 1)
!5535 = !DILocation(line: 150, column: 16, scope: !5339, atomGroup: 45, atomRank: 2)
!5536 = !DILocation(line: 150, column: 12, scope: !5339, atomGroup: 43, atomRank: 1)
!5537 = !DILocation(line: 150, column: 3, scope: !5340, atomGroup: 44, atomRank: 1)
!5538 = distinct !{!5538, !5539, !5540}
!5539 = !DILocation(line: 150, column: 3, scope: !5340)
!5540 = !DILocation(line: 150, column: 50, scope: !5340)
!5541 = !DILocation(line: 151, column: 7, scope: !5542, atomGroup: 47, atomRank: 1)
!5542 = distinct !DILexicalBlock(scope: !5095, file: !8, line: 151, column: 6)
!5543 = !DILocation(line: 151, column: 14, scope: !5542)
!5544 = !DILocation(line: 151, column: 33, scope: !5542)
!5545 = !DILocalVariable(name: "v", arg: 1, scope: !5546, file: !8, line: 251, type: !165)
!5546 = distinct !DISubprogram(name: "td_next_emit", scope: !8, file: !8, line: 251, type: !2343, scopeLine: 251, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5547, keyInstructions: true)
!5547 = !{!5545, !5548, !5549}
!5548 = !DILocalVariable(name: "u", arg: 2, scope: !5546, file: !8, line: 251, type: !137)
!5549 = !DILocalVariable(name: "n", scope: !5546, file: !8, line: 251, type: !5550)
!5550 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3690, size: 64)
!5551 = !DILocation(line: 0, scope: !5546, inlinedAt: !5552)
!5552 = distinct !DILocation(line: 151, column: 44, scope: !5542)
!5553 = !DILocation(line: 251, column: 77, scope: !5546, inlinedAt: !5552)
!5554 = !DILocation(line: 251, column: 84, scope: !5546, inlinedAt: !5552)
!5555 = !DILocation(line: 251, column: 93, scope: !5546, inlinedAt: !5552)
!5556 = !DILocation(line: 251, column: 100, scope: !5546, inlinedAt: !5552)
!5557 = !DILocation(line: 251, column: 108, scope: !5546, inlinedAt: !5552)
!5558 = !DILocation(line: 251, column: 114, scope: !5546, inlinedAt: !5552)
!5559 = !DILocalVariable(name: "next", scope: !5560, file: !8, line: 248, type: !3690)
!5560 = distinct !DILexicalBlock(scope: !5561, file: !8, line: 248, column: 29)
!5561 = distinct !DILexicalBlock(scope: !5562, file: !8, line: 248, column: 2)
!5562 = distinct !DILexicalBlock(scope: !5563, file: !8, line: 248, column: 2)
!5563 = distinct !DISubprogram(name: "td_remesh_from", scope: !8, file: !8, line: 246, type: !5564, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5566, keyInstructions: true)
!5564 = !DISubroutineType(types: !5565)
!5565 = !{null, !25, !165, !5, !165, !3653, !2341, !137}
!5566 = !{!5567, !5568, !5569, !5570, !5571, !5572, !5573, !5574, !5559}
!5567 = !DILocalVariable(name: "t", arg: 1, scope: !5563, file: !8, line: 246, type: !25)
!5568 = !DILocalVariable(name: "v", arg: 2, scope: !5563, file: !8, line: 246, type: !165)
!5569 = !DILocalVariable(name: "start", arg: 3, scope: !5563, file: !8, line: 246, type: !5)
!5570 = !DILocalVariable(name: "box", arg: 4, scope: !5563, file: !8, line: 246, type: !165)
!5571 = !DILocalVariable(name: "soil", arg: 5, scope: !5563, file: !8, line: 246, type: !3653)
!5572 = !DILocalVariable(name: "cb", arg: 6, scope: !5563, file: !8, line: 246, type: !2341)
!5573 = !DILocalVariable(name: "user", arg: 7, scope: !5563, file: !8, line: 246, type: !137)
!5574 = !DILocalVariable(name: "i", scope: !5563, file: !8, line: 247, type: !5)
!5575 = !DILocation(line: 0, scope: !5560, inlinedAt: !5576)
!5576 = distinct !DILocation(line: 251, column: 59, scope: !5546, inlinedAt: !5552)
!5577 = !DILocation(line: 0, scope: !5563, inlinedAt: !5576)
!5578 = !DILocation(line: 248, column: 6, scope: !5562, inlinedAt: !5576)
!5579 = !DILocation(line: 248, scope: !5562, inlinedAt: !5576, atomGroup: 1, atomRank: 1)
!5580 = !DILocation(line: 248, column: 19, scope: !5561, inlinedAt: !5576)
!5581 = !DILocation(line: 248, column: 15, scope: !5561, inlinedAt: !5576, atomGroup: 2, atomRank: 1)
!5582 = !DILocation(line: 248, column: 2, scope: !5562, inlinedAt: !5576, atomGroup: 3, atomRank: 1)
!5583 = !DILocation(line: 248, column: 30, scope: !5560, inlinedAt: !5576)
!5584 = !DILocation(line: 248, column: 42, scope: !5560, inlinedAt: !5576, atomGroup: 4, atomRank: 1)
!5585 = distinct !DIAssignID()
!5586 = distinct !DIAssignID()
!5587 = distinct !DIAssignID()
!5588 = distinct !DIAssignID()
!5589 = !DILocation(line: 248, column: 58, scope: !5560, inlinedAt: !5576, atomGroup: 4, atomRank: 2)
!5590 = distinct !DIAssignID()
!5591 = !DILocation(line: 248, column: 42, scope: !5560, inlinedAt: !5576)
!5592 = distinct !DIAssignID()
!5593 = distinct !DIAssignID()
!5594 = !DILocation(line: 248, column: 85, scope: !5595, inlinedAt: !5576)
!5595 = distinct !DILexicalBlock(scope: !5560, file: !8, line: 248, column: 70)
!5596 = !DILocation(line: 248, column: 70, scope: !5595, inlinedAt: !5576)
!5597 = !DILocation(line: 248, column: 70, scope: !5595, inlinedAt: !5576, atomGroup: 5, atomRank: 2)
!5598 = !DILocation(line: 248, column: 135, scope: !5561, inlinedAt: !5576)
!5599 = !DILocation(line: 249, column: 6, scope: !5600, inlinedAt: !5576, atomGroup: 9, atomRank: 2)
!5600 = distinct !DILexicalBlock(scope: !5563, file: !8, line: 249, column: 5)
!5601 = !DILocation(line: 249, column: 5, scope: !5600, inlinedAt: !5576, atomGroup: 9, atomRank: 1)
!5602 = !DILocation(line: 249, column: 11, scope: !5600, inlinedAt: !5576)
!5603 = !DILocation(line: 152, column: 2, scope: !5096)
!5604 = !DILocation(line: 145, column: 11, scope: !5096)
!5605 = !DILocation(line: 145, column: 2, scope: !5097, atomGroup: 35, atomRank: 1)
!5606 = distinct !{!5606, !5607, !5608}
!5607 = !DILocation(line: 145, column: 2, scope: !5097)
!5608 = !DILocation(line: 152, column: 2, scope: !5097)
!5609 = !DILocation(line: 153, column: 1, scope: !5068)
!5610 = !DILocation(line: 153, column: 1, scope: !5068, atomGroup: 51, atomRank: 1)
!5611 = !DISubprogram(name: "ceilf", scope: !1559, file: !1559, line: 917, type: !1560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5612 = !DISubprogram(name: "floorf", scope: !1559, file: !1559, line: 921, type: !1560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5613 = distinct !DISubprogram(name: "td_profile", scope: !8, file: !8, line: 78, type: !5614, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5616, keyInstructions: true)
!5614 = !DISubroutineType(types: !5615)
!5615 = !{!16, !202, !16, !16, !71, !71}
!5616 = !{!5617, !5618, !5619, !5620, !5621, !5622, !5623, !5624, !5625, !5626, !5627, !5628, !5629, !5630}
!5617 = !DILocalVariable(name: "s", arg: 1, scope: !5613, file: !8, line: 78, type: !202)
!5618 = !DILocalVariable(name: "x", arg: 2, scope: !5613, file: !8, line: 78, type: !16)
!5619 = !DILocalVariable(name: "z", arg: 3, scope: !5613, file: !8, line: 78, type: !16)
!5620 = !DILocalVariable(name: "shade", arg: 4, scope: !5613, file: !8, line: 78, type: !71)
!5621 = !DILocalVariable(name: "cover", arg: 5, scope: !5613, file: !8, line: 78, type: !71)
!5622 = !DILocalVariable(name: "q", scope: !5613, file: !8, line: 79, type: !16)
!5623 = !DILocalVariable(name: "k", scope: !5613, file: !8, line: 79, type: !16)
!5624 = !DILocalVariable(name: "ph", scope: !5613, file: !8, line: 79, type: !16)
!5625 = !DILocalVariable(name: "n", scope: !5613, file: !8, line: 79, type: !16)
!5626 = !DILocalVariable(name: "f", scope: !5613, file: !8, line: 79, type: !16)
!5627 = !DILocalVariable(name: "lip", scope: !5613, file: !8, line: 79, type: !16)
!5628 = !DILocalVariable(name: "scorch", scope: !5613, file: !8, line: 79, type: !16)
!5629 = !DILocalVariable(name: "p", scope: !5613, file: !8, line: 79, type: !16)
!5630 = !DILocalVariable(name: "u", scope: !5631, file: !8, line: 94, type: !16)
!5631 = distinct !DILexicalBlock(scope: !5632, file: !8, line: 94, column: 13)
!5632 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 94, column: 5)
!5633 = !DILocation(line: 0, scope: !5613)
!5634 = !DILocation(line: 0, scope: !1151, inlinedAt: !5635)
!5635 = distinct !DILocation(line: 79, column: 16, scope: !5613)
!5636 = !DILocation(line: 40, column: 14, scope: !1151, inlinedAt: !5635)
!5637 = !DILocation(line: 40, column: 20, scope: !1151, inlinedAt: !5635)
!5638 = !DILocation(line: 40, column: 16, scope: !1151, inlinedAt: !5635, atomGroup: 1, atomRank: 2)
!5639 = !DILocation(line: 40, column: 29, scope: !1151, inlinedAt: !5635)
!5640 = !DILocation(line: 40, column: 35, scope: !1151, inlinedAt: !5635)
!5641 = !DILocation(line: 40, column: 31, scope: !1151, inlinedAt: !5635, atomGroup: 2, atomRank: 2)
!5642 = !DILocation(line: 40, column: 42, scope: !1151, inlinedAt: !5635)
!5643 = !DILocation(line: 40, column: 48, scope: !1151, inlinedAt: !5635)
!5644 = !DILocation(line: 40, column: 45, scope: !1151, inlinedAt: !5635, atomGroup: 3, atomRank: 2)
!5645 = !DILocation(line: 40, column: 55, scope: !1151, inlinedAt: !5635, atomGroup: 5, atomRank: 2)
!5646 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !5635, atomGroup: 5, atomRank: 1)
!5647 = !DILocation(line: 40, column: 82, scope: !1151, inlinedAt: !5635)
!5648 = !DILocation(line: 40, column: 89, scope: !1151, inlinedAt: !5635)
!5649 = !DILocation(line: 40, column: 95, scope: !1151, inlinedAt: !5635)
!5650 = !DILocation(line: 40, column: 102, scope: !1151, inlinedAt: !5635)
!5651 = !DILocation(line: 40, column: 92, scope: !1151, inlinedAt: !5635)
!5652 = !DILocation(line: 40, column: 106, scope: !1151, inlinedAt: !5635)
!5653 = !DILocation(line: 0, scope: !1177, inlinedAt: !5654)
!5654 = distinct !DILocation(line: 40, column: 70, scope: !1151, inlinedAt: !5635)
!5655 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !5654, atomGroup: 2, atomRank: 2)
!5656 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !5654, atomGroup: 2, atomRank: 1)
!5657 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !5635)
!5658 = !DILocation(line: 40, column: 54, scope: !1151, inlinedAt: !5635, atomGroup: 4, atomRank: 2)
!5659 = !DILocation(line: 41, column: 12, scope: !1151, inlinedAt: !5635)
!5660 = !DILocation(line: 41, column: 10, scope: !1151, inlinedAt: !5635)
!5661 = !DILocation(line: 41, column: 3, scope: !1151, inlinedAt: !5635, atomGroup: 6, atomRank: 2)
!5662 = !DILocation(line: 41, column: 26, scope: !1151, inlinedAt: !5635)
!5663 = !DILocation(line: 41, column: 24, scope: !1151, inlinedAt: !5635)
!5664 = !DILocation(line: 41, column: 17, scope: !1151, inlinedAt: !5635, atomGroup: 7, atomRank: 2)
!5665 = !DILocation(line: 41, column: 38, scope: !1151, inlinedAt: !5635)
!5666 = !DILocation(line: 41, column: 42, scope: !1151, inlinedAt: !5635)
!5667 = !DILocation(line: 41, column: 40, scope: !1151, inlinedAt: !5635, atomGroup: 9, atomRank: 2)
!5668 = !DILocation(line: 79, column: 10, scope: !5613)
!5669 = !DILocation(line: 79, column: 36, scope: !5613)
!5670 = !DILocation(line: 79, column: 32, scope: !5613, atomGroup: 1, atomRank: 2)
!5671 = !DILocation(line: 79, column: 65, scope: !5613)
!5672 = !DILocation(line: 79, column: 85, scope: !5613)
!5673 = !DILocation(line: 80, column: 17, scope: !5674, atomGroup: 6, atomRank: 1)
!5674 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 80, column: 5)
!5675 = !DILocation(line: 81, column: 17, scope: !5676, atomGroup: 8, atomRank: 1)
!5676 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 81, column: 5)
!5677 = !DILocation(line: 82, column: 6, scope: !5678, atomGroup: 9, atomRank: 2)
!5678 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 82, column: 5)
!5679 = !DILocation(line: 82, column: 6, scope: !5678, atomGroup: 9, atomRank: 1)
!5680 = !DILocation(line: 79, column: 67, scope: !5613)
!5681 = !DILocation(line: 79, column: 87, scope: !5613)
!5682 = !DILocation(line: 79, column: 81, scope: !5613, atomGroup: 3, atomRank: 2)
!5683 = !DILocation(line: 79, column: 53, scope: !5613, atomGroup: 2, atomRank: 2)
!5684 = !DILocation(line: 83, column: 24, scope: !5613)
!5685 = !DILocation(line: 83, column: 26, scope: !5613)
!5686 = !DILocation(line: 83, column: 18, scope: !5613)
!5687 = !DILocation(line: 83, column: 17, scope: !5613)
!5688 = !DILocation(line: 83, column: 51, scope: !5613)
!5689 = !DILocation(line: 83, column: 53, scope: !5613)
!5690 = !DILocation(line: 83, column: 81, scope: !5613)
!5691 = !DILocation(line: 83, column: 67, scope: !5613)
!5692 = !DILocation(line: 83, column: 45, scope: !5613)
!5693 = !DILocation(line: 83, column: 44, scope: !5613)
!5694 = !DILocation(line: 83, column: 30, scope: !5613, atomGroup: 11, atomRank: 2)
!5695 = !DILocation(line: 84, column: 32, scope: !5613)
!5696 = !DILocation(line: 84, column: 18, scope: !5613)
!5697 = !DILocation(line: 84, column: 3, scope: !5613, atomGroup: 12, atomRank: 2)
!5698 = !DILocation(line: 85, column: 6, scope: !5699, atomGroup: 13, atomRank: 2)
!5699 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 85, column: 5)
!5700 = !DILocation(line: 85, column: 6, scope: !5699, atomGroup: 13, atomRank: 1)
!5701 = !DILocation(line: 86, column: 29, scope: !5702)
!5702 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 86, column: 5)
!5703 = !DILocation(line: 86, column: 32, scope: !5702)
!5704 = !DILocation(line: 0, scope: !1177, inlinedAt: !5705)
!5705 = distinct !DILocation(line: 86, column: 18, scope: !5702)
!5706 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !5705, atomGroup: 2, atomRank: 2)
!5707 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !5705, atomGroup: 2, atomRank: 1)
!5708 = !DILocation(line: 86, column: 17, scope: !5702, atomGroup: 16, atomRank: 1)
!5709 = !DILocation(line: 87, column: 6, scope: !5710, atomGroup: 17, atomRank: 2)
!5710 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 87, column: 5)
!5711 = !DILocation(line: 87, column: 6, scope: !5710, atomGroup: 17, atomRank: 1)
!5712 = !DILocation(line: 87, column: 63, scope: !5710)
!5713 = !DILocation(line: 87, column: 60, scope: !5710)
!5714 = !DILocation(line: 87, column: 78, scope: !5710)
!5715 = !DILocation(line: 87, column: 42, scope: !5710)
!5716 = !DILocation(line: 87, column: 41, scope: !5710, atomGroup: 18, atomRank: 2)
!5717 = !DILocation(line: 87, column: 21, scope: !5710)
!5718 = !DILocation(line: 88, column: 6, scope: !5719, atomGroup: 19, atomRank: 2)
!5719 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 88, column: 5)
!5720 = !DILocation(line: 88, column: 6, scope: !5719, atomGroup: 19, atomRank: 1)
!5721 = !DILocation(line: 89, column: 11, scope: !5722)
!5722 = distinct !DILexicalBlock(scope: !5719, file: !8, line: 88, column: 22)
!5723 = !DILocation(line: 89, column: 13, scope: !5722, atomGroup: 21, atomRank: 2)
!5724 = !DILocation(line: 89, column: 16, scope: !5722, atomGroup: 21, atomRank: 1)
!5725 = !DILocation(line: 89, column: 59, scope: !5722)
!5726 = !DILocation(line: 89, column: 85, scope: !5722)
!5727 = !DILocation(line: 89, column: 82, scope: !5722)
!5728 = !DILocation(line: 89, column: 100, scope: !5722)
!5729 = !DILocation(line: 89, column: 64, scope: !5722)
!5730 = !DILocation(line: 89, column: 63, scope: !5722, atomGroup: 22, atomRank: 2)
!5731 = !DILocation(line: 90, column: 20, scope: !5732, atomGroup: 24, atomRank: 2)
!5732 = distinct !DILexicalBlock(scope: !5722, file: !8, line: 90, column: 6)
!5733 = !DILocation(line: 90, column: 18, scope: !5732, atomGroup: 24, atomRank: 1)
!5734 = !DILocation(line: 91, column: 13, scope: !5722)
!5735 = !DILocation(line: 91, column: 18, scope: !5722, atomGroup: 25, atomRank: 2)
!5736 = !DILocation(line: 91, column: 3, scope: !5722, atomGroup: 25, atomRank: 1)
!5737 = !DILocation(line: 93, column: 3, scope: !5613, atomGroup: 26, atomRank: 2)
!5738 = !DILocation(line: 94, column: 8, scope: !5632)
!5739 = !DILocation(line: 94, column: 5, scope: !5632, atomGroup: 27, atomRank: 2)
!5740 = !DILocation(line: 94, column: 5, scope: !5632, atomGroup: 27, atomRank: 1)
!5741 = !DILocation(line: 94, column: 33, scope: !5631)
!5742 = !DILocation(line: 94, column: 48, scope: !5631)
!5743 = !DILocation(line: 0, scope: !1177, inlinedAt: !5744)
!5744 = distinct !DILocation(line: 94, column: 22, scope: !5631)
!5745 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !5744, atomGroup: 2, atomRank: 2)
!5746 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !5744, atomGroup: 2, atomRank: 1)
!5747 = !DILocation(line: 0, scope: !5631)
!5748 = !DILocation(line: 94, column: 73, scope: !5631)
!5749 = !DILocation(line: 94, column: 80, scope: !5631)
!5750 = !DILocation(line: 94, column: 78, scope: !5631)
!5751 = !DILocation(line: 94, column: 75, scope: !5631)
!5752 = !DILocation(line: 94, column: 71, scope: !5631, atomGroup: 29, atomRank: 2)
!5753 = !DILocation(line: 94, column: 84, scope: !5631)
!5754 = !DILocation(line: 95, column: 13, scope: !5755)
!5755 = distinct !DILexicalBlock(scope: !5632, file: !8, line: 95, column: 10)
!5756 = !DILocation(line: 0, scope: !5755)
!5757 = !DILocation(line: 95, column: 18, scope: !5755, atomGroup: 30, atomRank: 1)
!5758 = !DILocation(line: 95, column: 32, scope: !5755, atomGroup: 32, atomRank: 2)
!5759 = !DILocation(line: 95, column: 30, scope: !5755)
!5760 = !DILocation(line: 0, scope: !5632)
!5761 = !DILocation(line: 97, column: 19, scope: !5762)
!5762 = distinct !DILexicalBlock(scope: !5613, file: !8, line: 97, column: 5)
!5763 = !DILocation(line: 97, column: 40, scope: !5762)
!5764 = !DILocation(line: 97, column: 26, scope: !5762, atomGroup: 35, atomRank: 2)
!5765 = !DILocation(line: 97, column: 17, scope: !5762, atomGroup: 35, atomRank: 1)
!5766 = !DILocation(line: 98, column: 12, scope: !5613)
!5767 = !DILocation(line: 98, column: 17, scope: !5613, atomGroup: 36, atomRank: 2)
!5768 = !DILocation(line: 98, column: 2, scope: !5613, atomGroup: 36, atomRank: 1)
!5769 = !DILocation(line: 99, column: 1, scope: !5613, atomGroup: 37, atomRank: 1)
!5770 = distinct !DISubprogram(name: "td_half", scope: !8, file: !8, line: 157, type: !5771, scopeLine: 157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5773, keyInstructions: true)
!5771 = !DISubroutineType(cc: DW_CC_nocall, types: !5772)
!5772 = !{null, !4767, !5, !202, !165, !165, !165, !3653, !2341, !137}
!5773 = !{!5774, !5775, !5776, !5777, !5778, !5779, !5780, !5781, !5782, !5783, !5786, !5787, !5788, !5789, !5793}
!5774 = !DILocalVariable(name: "p", arg: 1, scope: !5770, file: !8, line: 157, type: !4767)
!5775 = !DILocalVariable(name: "n", arg: 2, scope: !5770, file: !8, line: 157, type: !5)
!5776 = !DILocalVariable(name: "s", arg: 3, scope: !5770, file: !8, line: 157, type: !202)
!5777 = !DILocalVariable(name: "f", arg: 4, scope: !5770, file: !8, line: 157, type: !165)
!5778 = !DILocalVariable(name: "c", arg: 5, scope: !5770, file: !8, line: 157, type: !165)
!5779 = !DILocalVariable(name: "box", arg: 6, scope: !5770, file: !8, line: 157, type: !165)
!5780 = !DILocalVariable(name: "soil", arg: 7, scope: !5770, file: !8, line: 157, type: !3653)
!5781 = !DILocalVariable(name: "cb", arg: 8, scope: !5770, file: !8, line: 157, type: !2341)
!5782 = !DILocalVariable(name: "user", arg: 9, scope: !5770, file: !8, line: 157, type: !137)
!5783 = !DILocalVariable(name: "h", scope: !5770, file: !8, line: 158, type: !5784)
!5784 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 640, elements: !5785)
!5785 = !{!3861}
!5786 = !DILocalVariable(name: "sh", scope: !5770, file: !8, line: 158, type: !5784)
!5787 = !DILocalVariable(name: "cv", scope: !5770, file: !8, line: 158, type: !5784)
!5788 = !DILocalVariable(name: "i", scope: !5770, file: !8, line: 158, type: !5)
!5789 = !DILocalVariable(name: "a", scope: !5790, file: !8, line: 161, type: !16)
!5790 = distinct !DILexicalBlock(scope: !5791, file: !8, line: 160, column: 18)
!5791 = distinct !DILexicalBlock(scope: !5792, file: !8, line: 160, column: 2)
!5792 = distinct !DILexicalBlock(scope: !5770, file: !8, line: 160, column: 2)
!5793 = !DILocalVariable(name: "b", scope: !5790, file: !8, line: 161, type: !16)
!5794 = distinct !DIAssignID()
!5795 = !DILocation(line: 0, scope: !5770)
!5796 = distinct !DIAssignID()
!5797 = distinct !DIAssignID()
!5798 = !DILocation(line: 158, column: 2, scope: !5770)
!5799 = !DILocation(line: 160, column: 11, scope: !5791, atomGroup: 2, atomRank: 1)
!5800 = !DILocation(line: 160, column: 2, scope: !5792, atomGroup: 1104, atomRank: 1)
!5801 = !DILocation(line: 161, column: 21, scope: !5790)
!5802 = !DILocation(line: 161, column: 28, scope: !5790)
!5803 = !DILocation(line: 161, column: 34, scope: !5790)
!5804 = !DILocation(line: 161, column: 41, scope: !5790)
!5805 = !DILocation(line: 161, column: 33, scope: !5790)
!5806 = !DILocation(line: 161, column: 46, scope: !5790)
!5807 = !DILocation(line: 161, column: 52, scope: !5790)
!5808 = !DILocation(line: 0, scope: !1177, inlinedAt: !5809)
!5809 = distinct !DILocation(line: 161, column: 11, scope: !5790)
!5810 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !5809, atomGroup: 2, atomRank: 2)
!5811 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !5809, atomGroup: 2, atomRank: 1)
!5812 = !DILocation(line: 161, column: 62, scope: !5790, atomGroup: 4, atomRank: 2)
!5813 = !DILocation(line: 0, scope: !5790)
!5814 = !DILocation(line: 161, column: 87, scope: !5790)
!5815 = !DILocation(line: 161, column: 100, scope: !5790)
!5816 = !DILocation(line: 161, column: 92, scope: !5790)
!5817 = !DILocation(line: 161, column: 105, scope: !5790)
!5818 = !DILocation(line: 161, column: 111, scope: !5790)
!5819 = !DILocation(line: 0, scope: !1177, inlinedAt: !5820)
!5820 = distinct !DILocation(line: 161, column: 70, scope: !5790)
!5821 = !DILocation(line: 36, column: 56, scope: !1177, inlinedAt: !5820, atomGroup: 2, atomRank: 2)
!5822 = !DILocation(line: 36, column: 55, scope: !1177, inlinedAt: !5820, atomGroup: 2, atomRank: 1)
!5823 = !DILocation(line: 161, column: 121, scope: !5790, atomGroup: 5, atomRank: 2)
!5824 = !DILocation(line: 162, column: 14, scope: !5790)
!5825 = !DILocation(line: 162, column: 12, scope: !5790)
!5826 = !DILocation(line: 162, column: 21, scope: !5790)
!5827 = !DILocation(line: 162, column: 19, scope: !5790, atomGroup: 6, atomRank: 2)
!5828 = !DILocation(line: 162, column: 3, scope: !5790)
!5829 = !DILocation(line: 162, column: 7, scope: !5790, atomGroup: 6, atomRank: 1)
!5830 = !DILocation(line: 162, column: 39, scope: !5790)
!5831 = !DILocation(line: 162, column: 37, scope: !5790)
!5832 = !DILocation(line: 162, column: 46, scope: !5790)
!5833 = !DILocation(line: 162, column: 44, scope: !5790, atomGroup: 7, atomRank: 2)
!5834 = !DILocation(line: 162, column: 27, scope: !5790)
!5835 = !DILocation(line: 162, column: 32, scope: !5790, atomGroup: 7, atomRank: 1)
!5836 = !DILocation(line: 162, column: 64, scope: !5790)
!5837 = !DILocation(line: 162, column: 62, scope: !5790)
!5838 = !DILocation(line: 162, column: 71, scope: !5790)
!5839 = !DILocation(line: 162, column: 69, scope: !5790, atomGroup: 8, atomRank: 2)
!5840 = !DILocation(line: 162, column: 52, scope: !5790)
!5841 = !DILocation(line: 162, column: 57, scope: !5790, atomGroup: 8, atomRank: 1)
!5842 = !DILocation(line: 160, column: 15, scope: !5791, atomGroup: 9, atomRank: 2)
!5843 = !DILocation(line: 160, column: 2, scope: !5792, atomGroup: 3, atomRank: 1)
!5844 = distinct !{!5844, !5845, !5846}
!5845 = !DILocation(line: 160, column: 2, scope: !5792)
!5846 = !DILocation(line: 163, column: 2, scope: !5792)
!5847 = !DILocation(line: 164, column: 2, scope: !5770)
!5848 = !DILocation(line: 165, column: 1, scope: !5770)
!5849 = !DILocation(line: 165, column: 1, scope: !5770, atomGroup: 11, atomRank: 1)
!5850 = !DISubprogram(name: "sinf", scope: !1559, file: !1559, line: 654, type: !1560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5851 = !DISubprogram(name: "powf", scope: !1559, file: !1559, line: 884, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5852 = !DISubprogram(name: "memcmp", scope: !493, file: !493, line: 49, type: !5853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5853 = !DISubroutineType(types: !5854)
!5854 = !{!5, !138, !138, !53}
!5855 = distinct !DISubprogram(name: "tcc_collect", scope: !96, file: !96, line: 23, type: !2343, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5856, keyInstructions: true)
!5856 = !{!5857, !5858, !5859, !5861, !5864}
!5857 = !DILocalVariable(name: "v", arg: 1, scope: !5855, file: !96, line: 23, type: !165)
!5858 = !DILocalVariable(name: "user", arg: 2, scope: !5855, file: !96, line: 23, type: !137)
!5859 = !DILocalVariable(name: "b", scope: !5855, file: !96, line: 23, type: !5860)
!5860 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2565, size: 64)
!5861 = !DILocalVariable(name: "cap", scope: !5862, file: !96, line: 23, type: !84)
!5862 = distinct !DILexicalBlock(scope: !5863, file: !96, line: 23, column: 102)
!5863 = distinct !DILexicalBlock(scope: !5855, file: !96, line: 23, column: 89)
!5864 = !DILocalVariable(name: "p", scope: !5862, file: !96, line: 23, type: !137)
!5865 = !DILocation(line: 0, scope: !5855)
!5866 = !DILocation(line: 23, column: 72, scope: !5867)
!5867 = distinct !DILexicalBlock(scope: !5855, file: !96, line: 23, column: 69)
!5868 = !DILocation(line: 23, column: 69, scope: !5867, atomGroup: 2, atomRank: 2)
!5869 = !DILocation(line: 23, column: 69, scope: !5867, atomGroup: 2, atomRank: 1)
!5870 = !DILocation(line: 23, column: 92, scope: !5863)
!5871 = !DILocation(line: 23, column: 98, scope: !5863)
!5872 = !DILocation(line: 23, column: 93, scope: !5863, atomGroup: 4, atomRank: 2)
!5873 = !DILocation(line: 23, column: 93, scope: !5863, atomGroup: 4, atomRank: 1)
!5874 = !DILocation(line: 23, column: 269, scope: !5855)
!5875 = !DILocation(line: 23, column: 116, scope: !5862, atomGroup: 6, atomRank: 2)
!5876 = !DILocation(line: 23, column: 116, scope: !5862, atomGroup: 6, atomRank: 1)
!5877 = !DILocation(line: 0, scope: !5862)
!5878 = !DILocation(line: 23, column: 148, scope: !5879)
!5879 = distinct !DILexicalBlock(scope: !5862, file: !96, line: 23, column: 145)
!5880 = !DILocation(line: 23, column: 153, scope: !5879, atomGroup: 7, atomRank: 2)
!5881 = !DILocation(line: 23, column: 153, scope: !5879, atomGroup: 7, atomRank: 1)
!5882 = !DILocation(line: 23, column: 177, scope: !5883, atomGroup: 8, atomRank: 1)
!5883 = distinct !DILexicalBlock(scope: !5879, file: !96, line: 23, column: 167)
!5884 = !DILocation(line: 23, column: 180, scope: !5883, atomGroup: 9, atomRank: 1)
!5885 = !DILocation(line: 23, column: 201, scope: !5862)
!5886 = !DILocation(line: 23, column: 203, scope: !5862)
!5887 = !DILocation(line: 23, column: 190, scope: !5862, atomGroup: 10, atomRank: 2)
!5888 = !DILocation(line: 23, column: 217, scope: !5889, atomGroup: 11, atomRank: 2)
!5889 = distinct !DILexicalBlock(scope: !5862, file: !96, line: 23, column: 216)
!5890 = !DILocation(line: 23, column: 216, scope: !5889, atomGroup: 11, atomRank: 1)
!5891 = !DILocation(line: 23, column: 229, scope: !5892, atomGroup: 12, atomRank: 1)
!5892 = distinct !DILexicalBlock(scope: !5889, file: !96, line: 23, column: 219)
!5893 = !DILocation(line: 23, column: 232, scope: !5892, atomGroup: 13, atomRank: 1)
!5894 = !DILocation(line: 23, column: 244, scope: !5862, atomGroup: 14, atomRank: 1)
!5895 = !DILocation(line: 23, column: 253, scope: !5862, atomGroup: 15, atomRank: 1)
!5896 = !DILocation(line: 23, column: 275, scope: !5855)
!5897 = !DILocation(line: 23, column: 275, scope: !5855, atomGroup: 16, atomRank: 2)
!5898 = !DILocation(line: 23, column: 275, scope: !5855, atomGroup: 16, atomRank: 1)
!5899 = !DILocation(line: 23, column: 277, scope: !5855)
!5900 = !DILocation(line: 23, column: 270, scope: !5855)
!5901 = !DILocation(line: 23, column: 259, scope: !5855)
!5902 = !DILocation(line: 23, column: 288, scope: !5855)
!5903 = !DILocation(line: 23, column: 288, scope: !5855, atomGroup: 17, atomRank: 1)
