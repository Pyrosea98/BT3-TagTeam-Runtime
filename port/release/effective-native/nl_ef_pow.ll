; ModuleID = '/src/port/third_party/newlib_libm/ef_pow.c'
source_filename = "/src/port/third_party/newlib_libm/ef_pow.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@bp = internal unnamed_addr constant [2 x float] [float 1.000000e+00, float 1.500000e+00], align 4, !dbg !0
@dp_l = internal unnamed_addr constant [2 x float] [float 0.000000e+00, float 0x3EBA39FB80000000], align 4, !dbg !67
@dp_h = internal unnamed_addr constant [2 x float] [float 0.000000e+00, float 0x3FE2B80000000000], align 4, !dbg !72

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @__ieee754_powf(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !82 {
    #dbg_value(float %0, !86, !DIExpression(), !179)
    #dbg_value(float %1, !87, !DIExpression(), !179)
    #dbg_value(float %0, !114, !DIExpression(), !180)
  %3 = bitcast float %0 to i32, !dbg !181
    #dbg_value(i32 %3, !109, !DIExpression(), !179)
    #dbg_value(float %1, !122, !DIExpression(), !182)
  %4 = bitcast float %1 to i32, !dbg !183
    #dbg_value(i32 %4, !110, !DIExpression(), !179)
  %5 = and i32 %3, 2147483647, !dbg !184
    #dbg_value(i32 %5, !111, !DIExpression(), !179)
  %6 = and i32 %4, 2147483647, !dbg !185
    #dbg_value(i32 %6, !112, !DIExpression(), !179)
  %7 = icmp eq i32 %6, 0, !dbg !186
  br i1 %7, label %331, label %8, !dbg !188

8:                                                ; preds = %2
  %9 = icmp samesign ugt i32 %5, 2139095040, !dbg !189
  %10 = icmp samesign ugt i32 %6, 2139095040
  %11 = select i1 %9, i1 true, i1 %10, !dbg !191
  br i1 %11, label %12, label %14, !dbg !191

12:                                               ; preds = %8
  %13 = fadd float %0, %1, !dbg !192
  br label %331, !dbg !193

14:                                               ; preds = %8
    #dbg_value(i32 0, !107, !DIExpression(), !179)
  %15 = icmp slt i32 %3, 0, !dbg !194
  br i1 %15, label %16, label %29, !dbg !196

16:                                               ; preds = %14
  %17 = icmp samesign ugt i32 %6, 1266679807, !dbg !197
  br i1 %17, label %29, label %18, !dbg !200

18:                                               ; preds = %16
  %19 = icmp samesign ugt i32 %6, 1065353215, !dbg !201
  br i1 %19, label %20, label %29, !dbg !203

20:                                               ; preds = %18
  %21 = lshr i32 %6, 23, !dbg !204
    #dbg_value(i32 %21, !106, !DIExpression(DW_OP_constu, 127, DW_OP_minus, DW_OP_stack_value), !179)
  %22 = sub nuw nsw i32 150, %21, !dbg !206
  %23 = lshr i32 %6, %22, !dbg !207
    #dbg_value(i32 %23, !105, !DIExpression(), !179)
  %24 = shl i32 %23, %22, !dbg !208
  %25 = icmp eq i32 %24, %6, !dbg !210
  br i1 %25, label %26, label %29, !dbg !211

26:                                               ; preds = %20
  %27 = and i32 %23, 1, !dbg !212
  %28 = sub nuw nsw i32 2, %27, !dbg !213
    #dbg_value(i32 %28, !107, !DIExpression(), !179)
  br label %29, !dbg !214

29:                                               ; preds = %16, %20, %26, %18, %14
  %30 = phi i32 [ 0, %14 ], [ %28, %26 ], [ 0, %20 ], [ 0, %18 ], [ 2, %16 ], !dbg !179
    #dbg_value(i32 %30, !107, !DIExpression(), !179)
  switch i32 %6, label %48 [
    i32 2139095040, label %31
    i32 1065353216, label %44
  ], !dbg !215

31:                                               ; preds = %29
  %32 = icmp eq i32 %5, 1065353216, !dbg !217
  br i1 %32, label %33, label %35, !dbg !220

33:                                               ; preds = %31
  %34 = fsub float %1, %1, !dbg !221
  br label %331, !dbg !222

35:                                               ; preds = %31
  %36 = icmp samesign ugt i32 %5, 1065353216, !dbg !223
  br i1 %36, label %37, label %40, !dbg !225

37:                                               ; preds = %35
  %38 = icmp sgt i32 %4, -1, !dbg !226
  %39 = select i1 %38, float %1, float 0.000000e+00, !dbg !227
  br label %331, !dbg !228

40:                                               ; preds = %35
  %41 = icmp slt i32 %4, 0, !dbg !229
  %42 = fneg float %1, !dbg !230
  %43 = select i1 %41, float %42, float 0.000000e+00, !dbg !230
  br label %331, !dbg !231

44:                                               ; preds = %29
  %45 = icmp slt i32 %4, 0, !dbg !232
  br i1 %45, label %46, label %331, !dbg !236

46:                                               ; preds = %44
  %47 = fdiv float 1.000000e+00, %0, !dbg !237
  br label %331, !dbg !238

48:                                               ; preds = %29
  %49 = icmp eq i32 %4, 1073741824, !dbg !239
  br i1 %49, label %50, label %52, !dbg !241

50:                                               ; preds = %48
  %51 = fmul float %0, %0, !dbg !242
  br label %331, !dbg !243

52:                                               ; preds = %48
  %53 = icmp eq i32 %4, 1056964608, !dbg !244
  %54 = icmp sgt i32 %3, -1
  %55 = and i1 %54, %53, !dbg !246
  br i1 %55, label %56, label %58, !dbg !246

56:                                               ; preds = %52
  %57 = tail call float @__ieee754_sqrtf(float noundef %0) #2, !dbg !247
  br label %331, !dbg !250

58:                                               ; preds = %52
  %59 = tail call float @Port_fabsf(float noundef %0) #2, !dbg !251
    #dbg_value(float %59, !89, !DIExpression(), !179)
  %60 = icmp eq i32 %5, 0
  %61 = and i32 %3, 1073741823, !dbg !252
  %62 = icmp eq i32 %61, 1065353216, !dbg !252
  %63 = or i1 %62, %60, !dbg !252
  br i1 %63, label %64, label %79, !dbg !252

64:                                               ; preds = %58
    #dbg_value(float %59, !88, !DIExpression(), !179)
  %65 = icmp slt i32 %4, 0, !dbg !254
  %66 = fdiv float 1.000000e+00, %59, !dbg !257
  %67 = select i1 %65, float %66, float %59, !dbg !257
    #dbg_value(float %67, !88, !DIExpression(), !179)
  br i1 %15, label %68, label %331, !dbg !258

68:                                               ; preds = %64
  %69 = add nsw i32 %5, -1065353216, !dbg !260
  %70 = or disjoint i32 %30, %69, !dbg !263
  %71 = icmp eq i32 %70, 0, !dbg !264
  br i1 %71, label %72, label %75, !dbg !265

72:                                               ; preds = %68
  %73 = fsub float %67, %67, !dbg !266
  %74 = fdiv float %73, %73, !dbg !268
    #dbg_value(float %74, !88, !DIExpression(), !179)
  br label %331, !dbg !269

75:                                               ; preds = %68
  %76 = icmp eq i32 %30, 1, !dbg !270
  %77 = fneg float %67
  %78 = select i1 %76, float %77, float %67, !dbg !272
  br label %331, !dbg !272

79:                                               ; preds = %58
  %80 = lshr i32 %3, 31, !dbg !273
  %81 = add nsw i32 %80, -1, !dbg !275
  %82 = or i32 %30, %81, !dbg !276
  %83 = icmp eq i32 %82, 0, !dbg !277
  br i1 %83, label %84, label %87, !dbg !278

84:                                               ; preds = %79
  %85 = fsub float %0, %0, !dbg !279
  %86 = fdiv float %85, %85, !dbg !280
  br label %331, !dbg !281

87:                                               ; preds = %79
  %88 = icmp samesign ugt i32 %6, 1291845632, !dbg !282
  br i1 %88, label %89, label %117, !dbg !283

89:                                               ; preds = %87
  %90 = icmp samesign ult i32 %5, 1065353208, !dbg !284
  br i1 %90, label %91, label %94, !dbg !286

91:                                               ; preds = %89
  %92 = icmp slt i32 %4, 0, !dbg !287
  %93 = select i1 %92, float 0x7FF0000000000000, float 0.000000e+00, !dbg !288
  br label %331, !dbg !289

94:                                               ; preds = %89
  %95 = icmp samesign ugt i32 %5, 1065353223, !dbg !290
  br i1 %95, label %96, label %99, !dbg !292

96:                                               ; preds = %94
  %97 = icmp sgt i32 %4, 0, !dbg !293
  %98 = select i1 %97, float 0x7FF0000000000000, float 0.000000e+00, !dbg !294
  br label %331, !dbg !295

99:                                               ; preds = %94
  %100 = fadd float %0, -1.000000e+00, !dbg !296
    #dbg_value(float %100, !99, !DIExpression(), !179)
  %101 = fmul float %100, %100, !dbg !297
  %102 = fmul float %100, 2.500000e-01, !dbg !298
  %103 = fsub float 0x3FD5555540000000, %102, !dbg !299
  %104 = fmul float %100, %103, !dbg !300
  %105 = fsub float 5.000000e-01, %104, !dbg !301
  %106 = fmul float %101, %105, !dbg !302
    #dbg_value(float %106, !102, !DIExpression(), !179)
  %107 = fmul float %100, 0x3FF7154000000000, !dbg !303
    #dbg_value(float %107, !100, !DIExpression(), !179)
  %108 = fmul float %100, 0x3EDD94AE00000000, !dbg !304
  %109 = fmul float %106, 0x3FF7154760000000, !dbg !305
  %110 = fsub float %108, %109, !dbg !306
    #dbg_value(float %110, !101, !DIExpression(), !179)
  %111 = fadd float %107, %110, !dbg !307
    #dbg_value(float %111, !95, !DIExpression(), !179)
    #dbg_value(float %111, !124, !DIExpression(), !308)
  %112 = bitcast float %111 to i32, !dbg !309
    #dbg_value(i32 %112, !113, !DIExpression(), !179)
  %113 = and i32 %112, -4096, !dbg !310
  %114 = bitcast i32 %113 to float, !dbg !311
    #dbg_value(float %114, !128, !DIExpression(), !312)
    #dbg_value(float %114, !95, !DIExpression(), !179)
  %115 = fsub float %114, %107, !dbg !313
  %116 = fsub float %110, %115, !dbg !314
    #dbg_value(float %116, !96, !DIExpression(), !179)
  br label %216, !dbg !315

117:                                              ; preds = %87
    #dbg_value(i32 0, !108, !DIExpression(), !179)
  %118 = icmp samesign ult i32 %5, 8388608, !dbg !316
  %119 = fmul float %59, 0x4170000000000000, !dbg !317
  %120 = bitcast float %119 to i32, !dbg !317
  %121 = select i1 %118, i32 %120, i32 %5, !dbg !317
    #dbg_value(i32 poison, !108, !DIExpression(), !179)
    #dbg_value(i32 %121, !111, !DIExpression(), !179)
  %122 = ashr i32 %121, 23, !dbg !318
  %123 = select i1 %118, i32 -151, i32 -127, !dbg !319
  %124 = add nsw i32 %123, %122, !dbg !320
    #dbg_value(i32 %124, !108, !DIExpression(), !179)
  %125 = and i32 %121, 8388607, !dbg !321
    #dbg_value(i32 %125, !105, !DIExpression(), !179)
  %126 = or disjoint i32 %125, 1065353216, !dbg !322
    #dbg_value(i32 %126, !111, !DIExpression(), !179)
  %127 = icmp samesign ult i32 %125, 1885298, !dbg !323
  br i1 %127, label %133, label %128, !dbg !325

128:                                              ; preds = %117
  %129 = icmp samesign ult i32 %125, 6140887, !dbg !326
  br i1 %129, label %133, label %130, !dbg !328

130:                                              ; preds = %128
    #dbg_value(i32 0, !106, !DIExpression(), !179)
  %131 = add nsw i32 %124, 1, !dbg !329
    #dbg_value(i32 %131, !108, !DIExpression(), !179)
  %132 = or disjoint i32 %125, 1056964608, !dbg !331
    #dbg_value(i32 %132, !111, !DIExpression(), !179)
  br label %133

133:                                              ; preds = %128, %117, %130
  %134 = phi i32 [ %132, %130 ], [ %126, %117 ], [ %126, %128 ], !dbg !332
  %135 = phi i32 [ %131, %130 ], [ %124, %117 ], [ %124, %128 ], !dbg !332
  %136 = phi i32 [ 0, %130 ], [ 0, %117 ], [ 1, %128 ], !dbg !333
    #dbg_value(i32 %136, !106, !DIExpression(), !179)
    #dbg_value(i32 %135, !108, !DIExpression(), !179)
    #dbg_value(i32 %134, !111, !DIExpression(), !179)
  %137 = bitcast i32 %134 to float, !dbg !334
    #dbg_value(float %137, !140, !DIExpression(), !335)
    #dbg_value(float %137, !89, !DIExpression(), !179)
  %138 = zext nneg i32 %136 to i64, !dbg !336
  %139 = getelementptr inbounds nuw float, ptr @bp, i64 %138, !dbg !336
  %140 = load float, ptr %139, align 4, !dbg !336
  %141 = fsub float %137, %140, !dbg !337
    #dbg_value(float %141, !100, !DIExpression(), !179)
  %142 = fadd float %140, %137, !dbg !338
  %143 = fdiv float 1.000000e+00, %142, !dbg !339
    #dbg_value(float %143, !101, !DIExpression(), !179)
  %144 = fmul float %141, %143, !dbg !340
    #dbg_value(float %144, !98, !DIExpression(), !179)
    #dbg_value(float %144, !132, !DIExpression(), !332)
    #dbg_value(float %144, !142, !DIExpression(), !341)
  %145 = bitcast float %144 to i32, !dbg !342
    #dbg_value(i32 %145, !113, !DIExpression(), !179)
  %146 = and i32 %145, -4096, !dbg !343
  %147 = bitcast i32 %146 to float, !dbg !344
    #dbg_value(float %147, !144, !DIExpression(), !345)
    #dbg_value(float %147, !132, !DIExpression(), !332)
  %148 = lshr i32 %134, 1, !dbg !346
  %149 = or i32 %148, 536870912, !dbg !347
  %150 = add nuw nsw i32 %149, 262144, !dbg !348
  %151 = shl nuw nsw i32 %136, 21, !dbg !349
  %152 = add nuw nsw i32 %150, %151, !dbg !350
  %153 = bitcast i32 %152 to float, !dbg !351
    #dbg_value(float %153, !146, !DIExpression(), !352)
    #dbg_value(float %153, !134, !DIExpression(), !332)
  %154 = fsub float %140, %153, !dbg !353
  %155 = fadd float %154, %137, !dbg !353
    #dbg_value(float %155, !135, !DIExpression(), !332)
  %156 = fmul float %153, %147, !dbg !354
  %157 = fsub float %141, %156, !dbg !355
  %158 = fmul float %155, %147, !dbg !356
  %159 = fsub float %157, %158, !dbg !357
  %160 = fmul float %143, %159, !dbg !358
    #dbg_value(float %160, !133, !DIExpression(), !332)
  %161 = fmul float %144, %144, !dbg !359
    #dbg_value(float %161, !130, !DIExpression(), !332)
  %162 = fmul float %161, %161, !dbg !360
  %163 = fmul float %161, 0x3FCA7E2840000000, !dbg !361
  %164 = fadd float %163, 0x3FCD864AA0000000, !dbg !362
  %165 = fmul float %161, %164, !dbg !363
  %166 = fadd float %165, 0x3FD17460A0000000, !dbg !364
  %167 = fmul float %161, %166, !dbg !365
  %168 = fadd float %167, 0x3FD5555560000000, !dbg !366
  %169 = fmul float %161, %168, !dbg !367
  %170 = fadd float %169, 0x3FDB6DB6E0000000, !dbg !368
  %171 = fmul float %161, %170, !dbg !369
  %172 = fadd float %171, 0x3FE3333340000000, !dbg !370
  %173 = fmul float %162, %172, !dbg !371
    #dbg_value(float %173, !97, !DIExpression(), !179)
  %174 = fadd float %144, %147, !dbg !372
  %175 = fmul float %174, %160, !dbg !373
  %176 = fadd float %175, %173, !dbg !374
    #dbg_value(float %176, !97, !DIExpression(), !179)
  %177 = fmul float %147, %147, !dbg !375
    #dbg_value(float %177, !130, !DIExpression(), !332)
  %178 = fadd float %177, 3.000000e+00, !dbg !376
  %179 = fadd float %178, %176, !dbg !377
    #dbg_value(float %179, !134, !DIExpression(), !332)
    #dbg_value(float %179, !148, !DIExpression(), !378)
  %180 = bitcast float %179 to i32, !dbg !379
    #dbg_value(i32 %180, !113, !DIExpression(), !179)
  %181 = and i32 %180, -4096, !dbg !380
  %182 = bitcast i32 %181 to float, !dbg !381
    #dbg_value(float %182, !150, !DIExpression(), !382)
    #dbg_value(float %182, !134, !DIExpression(), !332)
  %183 = fadd float %182, -3.000000e+00, !dbg !383
  %184 = fsub float %183, %177, !dbg !384
  %185 = fsub float %176, %184, !dbg !385
    #dbg_value(float %185, !135, !DIExpression(), !332)
  %186 = fmul float %147, %182, !dbg !386
    #dbg_value(float %186, !100, !DIExpression(), !179)
  %187 = fmul float %160, %182, !dbg !387
  %188 = fmul float %144, %185, !dbg !388
  %189 = fadd float %187, %188, !dbg !389
    #dbg_value(float %189, !101, !DIExpression(), !179)
  %190 = fadd float %186, %189, !dbg !390
    #dbg_value(float %190, !92, !DIExpression(), !179)
    #dbg_value(float %190, !152, !DIExpression(), !391)
  %191 = bitcast float %190 to i32, !dbg !392
    #dbg_value(i32 %191, !113, !DIExpression(), !179)
  %192 = and i32 %191, -4096, !dbg !393
  %193 = bitcast i32 %192 to float, !dbg !394
    #dbg_value(float %193, !154, !DIExpression(), !395)
    #dbg_value(float %193, !92, !DIExpression(), !179)
  %194 = fsub float %193, %186, !dbg !396
  %195 = fsub float %189, %194, !dbg !397
    #dbg_value(float %195, !93, !DIExpression(), !179)
  %196 = fmul float %193, 0x3FEEC70000000000, !dbg !398
    #dbg_value(float %196, !90, !DIExpression(), !179)
  %197 = fmul float %193, 0x3ED3B87400000000, !dbg !399
  %198 = fmul float %195, 0x3FEEC709E0000000, !dbg !400
  %199 = fadd float %197, %198, !dbg !401
  %200 = getelementptr inbounds nuw float, ptr @dp_l, i64 %138, !dbg !402
  %201 = load float, ptr %200, align 4, !dbg !402
  %202 = fadd float %201, %199, !dbg !403
    #dbg_value(float %202, !91, !DIExpression(), !179)
  %203 = sitofp i32 %135 to float, !dbg !404
    #dbg_value(float %203, !99, !DIExpression(), !179)
  %204 = fadd float %196, %202, !dbg !405
  %205 = getelementptr inbounds nuw float, ptr @dp_h, i64 %138, !dbg !406
  %206 = load float, ptr %205, align 4, !dbg !406
  %207 = fadd float %206, %204, !dbg !407
  %208 = fadd float %207, %203, !dbg !408
    #dbg_value(float %208, !95, !DIExpression(), !179)
    #dbg_value(float %208, !156, !DIExpression(), !409)
  %209 = bitcast float %208 to i32, !dbg !410
    #dbg_value(i32 %209, !113, !DIExpression(), !179)
  %210 = and i32 %209, -4096, !dbg !411
  %211 = bitcast i32 %210 to float, !dbg !412
    #dbg_value(float %211, !158, !DIExpression(), !413)
    #dbg_value(float %211, !95, !DIExpression(), !179)
  %212 = fsub float %211, %203, !dbg !414
  %213 = fsub float %212, %206, !dbg !415
  %214 = fsub float %213, %196, !dbg !416
  %215 = fsub float %202, %214, !dbg !417
    #dbg_value(float %215, !96, !DIExpression(), !179)
  br label %216

216:                                              ; preds = %133, %99
  %217 = phi float [ %116, %99 ], [ %215, %133 ], !dbg !418
  %218 = phi float [ %114, %99 ], [ %211, %133 ], !dbg !418
    #dbg_value(float %218, !95, !DIExpression(), !179)
    #dbg_value(float %217, !96, !DIExpression(), !179)
    #dbg_value(float 1.000000e+00, !98, !DIExpression(), !179)
  %219 = add nsw i32 %30, -1, !dbg !419
  %220 = or i32 %219, %81, !dbg !421
  %221 = icmp eq i32 %220, 0, !dbg !422
  %222 = select i1 %221, float -1.000000e+00, float 1.000000e+00, !dbg !423
    #dbg_value(float %222, !98, !DIExpression(), !179)
    #dbg_value(i32 %4, !113, !DIExpression(), !179)
  %223 = and i32 %4, -4096, !dbg !424
  %224 = bitcast i32 %223 to float, !dbg !425
    #dbg_value(float %224, !162, !DIExpression(), !426)
    #dbg_value(float %224, !94, !DIExpression(), !179)
  %225 = fsub float %1, %224, !dbg !427
  %226 = fmul float %225, %218, !dbg !428
  %227 = fmul float %1, %217, !dbg !429
  %228 = fadd float %227, %226, !dbg !430
    #dbg_value(float %228, !93, !DIExpression(), !179)
  %229 = fmul float %218, %224, !dbg !431
    #dbg_value(float %229, !92, !DIExpression(), !179)
  %230 = fadd float %229, %228, !dbg !432
    #dbg_value(float %230, !88, !DIExpression(), !179)
    #dbg_value(float %230, !164, !DIExpression(), !433)
  %231 = bitcast float %230 to i32, !dbg !434
    #dbg_value(i32 %231, !105, !DIExpression(), !179)
  %232 = and i32 %231, 2147483647, !dbg !435
    #dbg_value(i32 %232, !103, !DIExpression(), !179)
  %233 = icmp sgt i32 %231, 0, !dbg !436
  br i1 %233, label %234, label %248, !dbg !438

234:                                              ; preds = %216
  %235 = icmp samesign ugt i32 %232, 1124073472, !dbg !439
  br i1 %235, label %236, label %239, !dbg !442

236:                                              ; preds = %234
  %237 = fmul float %222, 0x46293E5940000000, !dbg !443
  %238 = fmul float %237, 0x46293E5940000000, !dbg !444
  br label %331, !dbg !445

239:                                              ; preds = %234
  %240 = icmp eq i32 %232, 1124073472, !dbg !446
  br i1 %240, label %241, label %261, !dbg !448

241:                                              ; preds = %239
  %242 = fadd float %228, 0x3E67154780000000, !dbg !449
  %243 = fsub float %230, %229, !dbg !451
  %244 = fcmp ogt float %242, %243, !dbg !452
  br i1 %244, label %245, label %263, !dbg !453

245:                                              ; preds = %241
  %246 = fmul float %222, 0x46293E5940000000, !dbg !454
  %247 = fmul float %246, 0x46293E5940000000, !dbg !455
  br label %331, !dbg !456

248:                                              ; preds = %216
  %249 = icmp samesign ugt i32 %232, 1125515264, !dbg !457
  br i1 %249, label %250, label %253, !dbg !460

250:                                              ; preds = %248
  %251 = fmul float %222, 0x39B4484C00000000, !dbg !461
  %252 = fmul float %251, 0x39B4484C00000000, !dbg !462
  br label %331, !dbg !463

253:                                              ; preds = %248
  %254 = icmp ne i32 %232, 1125515264, !dbg !464
  %255 = fsub float %230, %229
  %256 = fcmp ugt float %228, %255
  %257 = or i1 %256, %254, !dbg !466
  br i1 %257, label %261, label %258, !dbg !466

258:                                              ; preds = %253
  %259 = fmul float %222, 0x39B4484C00000000, !dbg !467
  %260 = fmul float %259, 0x39B4484C00000000, !dbg !469
  br label %331, !dbg !470

261:                                              ; preds = %253, %239
    #dbg_value(i32 %232, !106, !DIExpression(DW_OP_constu, 23, DW_OP_shr, DW_OP_constu, 127, DW_OP_minus, DW_OP_stack_value), !179)
    #dbg_value(i32 0, !108, !DIExpression(), !179)
  %262 = icmp samesign ugt i32 %232, 1056964608, !dbg !471
  br i1 %262, label %263, label %284, !dbg !472

263:                                              ; preds = %241, %261
  %264 = lshr i32 %232, 23, !dbg !473
    #dbg_value(i32 %264, !106, !DIExpression(DW_OP_constu, 127, DW_OP_minus, DW_OP_stack_value), !179)
  %265 = add nsw i32 %264, -126, !dbg !474
  %266 = lshr i32 8388608, %265, !dbg !475
  %267 = add nsw i32 %266, %231, !dbg !476
    #dbg_value(i32 %267, !108, !DIExpression(), !179)
  %268 = lshr i32 %267, 23, !dbg !477
  %269 = and i32 %268, 255, !dbg !477
  %270 = add nsw i32 %269, -127, !dbg !478
    #dbg_value(i32 %270, !106, !DIExpression(), !179)
  %271 = ashr i32 -8388608, %270, !dbg !479
  %272 = and i32 %271, %267, !dbg !480
  %273 = bitcast i32 %272 to float, !dbg !481
    #dbg_value(float %273, !166, !DIExpression(), !482)
    #dbg_value(float %273, !99, !DIExpression(), !179)
  %274 = and i32 %267, 8388607, !dbg !483
  %275 = or disjoint i32 %274, 8388608, !dbg !484
  %276 = sub nsw i32 150, %269, !dbg !485
  %277 = lshr i32 %275, %276, !dbg !486
    #dbg_value(i32 %277, !108, !DIExpression(), !179)
  %278 = icmp slt i32 %231, 0, !dbg !487
  %279 = sub nsw i32 0, %277
  %280 = select i1 %278, i32 %279, i32 %277, !dbg !489
    #dbg_value(i32 %280, !108, !DIExpression(), !179)
  %281 = fsub float %229, %273, !dbg !490
    #dbg_value(float %281, !92, !DIExpression(), !179)
  %282 = fadd float %228, %281, !dbg !491
  %283 = bitcast float %282 to i32, !dbg !492
  br label %284, !dbg !493

284:                                              ; preds = %263, %261
  %285 = phi i32 [ %283, %263 ], [ %231, %261 ], !dbg !492
  %286 = phi i32 [ %280, %263 ], [ 0, %261 ], !dbg !179
  %287 = phi float [ %281, %263 ], [ %229, %261 ], !dbg !179
    #dbg_value(float %287, !92, !DIExpression(), !179)
    #dbg_value(i32 %286, !108, !DIExpression(), !179)
    #dbg_value(float poison, !99, !DIExpression(), !179)
    #dbg_value(float poison, !170, !DIExpression(), !494)
    #dbg_value(i32 %285, !113, !DIExpression(), !179)
  %288 = and i32 %285, -4096, !dbg !495
  %289 = bitcast i32 %288 to float, !dbg !496
    #dbg_value(float %289, !172, !DIExpression(), !497)
    #dbg_value(float %289, !99, !DIExpression(), !179)
  %290 = fmul float %289, 0x3FE62E4000000000, !dbg !498
    #dbg_value(float %290, !100, !DIExpression(), !179)
  %291 = fsub float %289, %287, !dbg !499
  %292 = fsub float %228, %291, !dbg !500
  %293 = fmul float %292, 0x3FE62E4300000000, !dbg !501
  %294 = fmul float %289, 0x3EB7F7D180000000, !dbg !502
  %295 = fadd float %294, %293, !dbg !503
    #dbg_value(float %295, !101, !DIExpression(), !179)
  %296 = fadd float %290, %295, !dbg !504
    #dbg_value(float %296, !88, !DIExpression(), !179)
  %297 = fsub float %296, %290, !dbg !505
  %298 = fsub float %295, %297, !dbg !506
    #dbg_value(float %298, !102, !DIExpression(), !179)
  %299 = fmul float %296, %296, !dbg !507
    #dbg_value(float %299, !99, !DIExpression(), !179)
  %300 = fmul float %299, 0x3E66376980000000, !dbg !508
  %301 = fadd float %300, 0xBEBBBD41C0000000, !dbg !509
  %302 = fmul float %299, %301, !dbg !510
  %303 = fadd float %302, 0x3F11566AA0000000, !dbg !511
  %304 = fmul float %299, %303, !dbg !512
  %305 = fadd float %304, 0xBF66C16C20000000, !dbg !513
  %306 = fmul float %299, %305, !dbg !514
  %307 = fadd float %306, 0x3FC5555560000000, !dbg !515
  %308 = fmul float %299, %307, !dbg !516
  %309 = fsub float %296, %308, !dbg !517
    #dbg_value(float %309, !95, !DIExpression(), !179)
  %310 = fmul float %296, %309, !dbg !518
  %311 = fadd float %309, -2.000000e+00, !dbg !519
  %312 = fdiv float %310, %311, !dbg !520
  %313 = fmul float %296, %298, !dbg !521
  %314 = fadd float %298, %313, !dbg !522
  %315 = fsub float %312, %314, !dbg !523
    #dbg_value(float %315, !97, !DIExpression(), !179)
  %316 = fsub float %296, %315, !dbg !524
  %317 = fadd float %316, 1.000000e+00, !dbg !524
    #dbg_value(float %317, !88, !DIExpression(), !179)
    #dbg_value(float %317, !174, !DIExpression(), !525)
  %318 = bitcast float %317 to i32, !dbg !526
    #dbg_value(i32 %318, !105, !DIExpression(), !179)
  %319 = shl i32 %286, 23, !dbg !527
  %320 = add nsw i32 %319, %318, !dbg !528
    #dbg_value(i32 %320, !105, !DIExpression(), !179)
  %321 = icmp slt i32 %320, 8388608, !dbg !529
  br i1 %321, label %322, label %326, !dbg !530

322:                                              ; preds = %284
  %323 = fpext float %317 to double, !dbg !531
  %324 = tail call i32 @Port_scalbnf(double noundef %323, i32 noundef %286) #2, !dbg !532
  %325 = sitofp i32 %324 to float, !dbg !533
    #dbg_value(float %325, !88, !DIExpression(), !179)
  br label %328, !dbg !534

326:                                              ; preds = %284
  %327 = bitcast i32 %320 to float, !dbg !535
    #dbg_value(float %327, !176, !DIExpression(), !536)
    #dbg_value(float %327, !88, !DIExpression(), !179)
  br label %328

328:                                              ; preds = %326, %322
  %329 = phi float [ %325, %322 ], [ %327, %326 ], !dbg !537
    #dbg_value(float %329, !88, !DIExpression(), !179)
  %330 = fmul float %222, %329, !dbg !538
  br label %331, !dbg !539

331:                                              ; preds = %75, %64, %72, %44, %2, %328, %258, %250, %245, %236, %96, %91, %84, %56, %50, %46, %40, %37, %33, %12
  %332 = phi float [ %260, %258 ], [ %13, %12 ], [ %34, %33 ], [ %39, %37 ], [ %43, %40 ], [ %47, %46 ], [ 1.000000e+00, %2 ], [ %51, %50 ], [ %57, %56 ], [ %0, %44 ], [ %86, %84 ], [ %93, %91 ], [ %98, %96 ], [ %238, %236 ], [ %247, %245 ], [ %330, %328 ], [ %252, %250 ], [ %74, %72 ], [ %67, %64 ], [ %78, %75 ], !dbg !179
  ret float %332, !dbg !540
}

; Function Attrs: noimplicitfloat
declare !dbg !541 dso_local float @__ieee754_sqrtf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !544 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !546 dso_local i32 @Port_scalbnf(...) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!74, !75, !76, !77, !78, !79, !80}
!llvm.ident = !{!81}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "bp", scope: !2, file: !13, line: 27, type: !69, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/third_party/newlib_libm/ef_pow.c", directory: "/src")
!4 = !{!5, !8, !9}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !6, line: 40, baseType: !7)
!6 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !{!11, !15, !17, !19, !21, !23, !25, !27, !29, !31, !33, !35, !37, !39, !41, !43, !45, !47, !49, !51, !53, !55, !57, !59, !61, !63, !65, !0, !67, !72}
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression(DW_OP_constu, 1065353216, DW_OP_stack_value))
!12 = distinct !DIGlobalVariable(name: "one", scope: !2, file: !13, line: 31, type: !14, isLocal: true, isDefinition: true)
!13 = !DIFile(filename: "port/third_party/newlib_libm/ef_pow.c", directory: "/src")
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression(DW_OP_constu, 0, DW_OP_stack_value))
!16 = distinct !DIGlobalVariable(name: "zero", scope: !2, file: !13, line: 30, type: !14, isLocal: true, isDefinition: true)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression(DW_OP_constu, 1900671690, DW_OP_stack_value))
!18 = distinct !DIGlobalVariable(name: "huge", scope: !2, file: !13, line: 34, type: !14, isLocal: true, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression(DW_OP_constu, 228737632, DW_OP_stack_value))
!20 = distinct !DIGlobalVariable(name: "tiny", scope: !2, file: !13, line: 35, type: !14, isLocal: true, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression(DW_OP_constu, 1069066752, DW_OP_stack_value))
!22 = distinct !DIGlobalVariable(name: "ivln2_h", scope: !2, file: !13, line: 56, type: !14, isLocal: true, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression(DW_OP_constu, 921478512, DW_OP_stack_value))
!24 = distinct !DIGlobalVariable(name: "ivln2_l", scope: !2, file: !13, line: 57, type: !14, isLocal: true, isDefinition: true)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression(DW_OP_constu, 1069066811, DW_OP_stack_value))
!26 = distinct !DIGlobalVariable(name: "ivln2", scope: !2, file: !13, line: 55, type: !14, isLocal: true, isDefinition: true)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression(DW_OP_constu, 1266679808, DW_OP_stack_value))
!28 = distinct !DIGlobalVariable(name: "two24", scope: !2, file: !13, line: 33, type: !14, isLocal: true, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression(DW_OP_constu, 1058642330, DW_OP_stack_value))
!30 = distinct !DIGlobalVariable(name: "L1", scope: !2, file: !13, line: 37, type: !14, isLocal: true, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression(DW_OP_constu, 1054567863, DW_OP_stack_value))
!32 = distinct !DIGlobalVariable(name: "L2", scope: !2, file: !13, line: 38, type: !14, isLocal: true, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression(DW_OP_constu, 1051372203, DW_OP_stack_value))
!34 = distinct !DIGlobalVariable(name: "L3", scope: !2, file: !13, line: 39, type: !14, isLocal: true, isDefinition: true)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression(DW_OP_constu, 1049338629, DW_OP_stack_value))
!36 = distinct !DIGlobalVariable(name: "L4", scope: !2, file: !13, line: 40, type: !14, isLocal: true, isDefinition: true)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression(DW_OP_constu, 1047278165, DW_OP_stack_value))
!38 = distinct !DIGlobalVariable(name: "L5", scope: !2, file: !13, line: 41, type: !14, isLocal: true, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression(DW_OP_constu, 1045688642, DW_OP_stack_value))
!40 = distinct !DIGlobalVariable(name: "L6", scope: !2, file: !13, line: 42, type: !14, isLocal: true, isDefinition: true)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression(DW_OP_constu, 1064712192, DW_OP_stack_value))
!42 = distinct !DIGlobalVariable(name: "cp_h", scope: !2, file: !13, line: 53, type: !14, isLocal: true, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression(DW_OP_constu, 916308896, DW_OP_stack_value))
!44 = distinct !DIGlobalVariable(name: "cp_l", scope: !2, file: !13, line: 54, type: !14, isLocal: true, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression(DW_OP_constu, 1064712271, DW_OP_stack_value))
!46 = distinct !DIGlobalVariable(name: "cp", scope: !2, file: !13, line: 52, type: !14, isLocal: true, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression(DW_OP_constu, 859351612, DW_OP_stack_value))
!48 = distinct !DIGlobalVariable(name: "ovt", scope: !2, file: !13, line: 51, type: !14, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression(DW_OP_constu, 1060205056, DW_OP_stack_value))
!50 = distinct !DIGlobalVariable(name: "lg2_h", scope: !2, file: !13, line: 49, type: !14, isLocal: true, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression(DW_OP_constu, 1060205080, DW_OP_stack_value))
!52 = distinct !DIGlobalVariable(name: "lg2", scope: !2, file: !13, line: 48, type: !14, isLocal: true, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression(DW_OP_constu, 901758604, DW_OP_stack_value))
!54 = distinct !DIGlobalVariable(name: "lg2_l", scope: !2, file: !13, line: 50, type: !14, isLocal: true, isDefinition: true)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression(DW_OP_constu, 1042983595, DW_OP_stack_value))
!56 = distinct !DIGlobalVariable(name: "P1", scope: !2, file: !13, line: 43, type: !14, isLocal: true, isDefinition: true)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression(DW_OP_constu, 3140881249, DW_OP_stack_value))
!58 = distinct !DIGlobalVariable(name: "P2", scope: !2, file: !13, line: 44, type: !14, isLocal: true, isDefinition: true)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression(DW_OP_constu, 948613973, DW_OP_stack_value))
!60 = distinct !DIGlobalVariable(name: "P3", scope: !2, file: !13, line: 45, type: !14, isLocal: true, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression(DW_OP_constu, 3051219470, DW_OP_stack_value))
!62 = distinct !DIGlobalVariable(name: "P4", scope: !2, file: !13, line: 46, type: !14, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression(DW_OP_constu, 858897228, DW_OP_stack_value))
!64 = distinct !DIGlobalVariable(name: "P5", scope: !2, file: !13, line: 47, type: !14, isLocal: true, isDefinition: true)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression(DW_OP_constu, 1073741824, DW_OP_stack_value))
!66 = distinct !DIGlobalVariable(name: "two", scope: !2, file: !13, line: 32, type: !14, isLocal: true, isDefinition: true)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "dp_l", scope: !2, file: !13, line: 29, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 64, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 2)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(name: "dp_h", scope: !2, file: !13, line: 28, type: !69, isLocal: true, isDefinition: true)
!74 = !{i32 7, !"Dwarf Version", i32 4}
!75 = !{i32 2, !"Debug Info Version", i32 3}
!76 = !{i32 1, !"wchar_size", i32 2}
!77 = !{i32 8, !"PIC Level", i32 2}
!78 = !{i32 7, !"uwtable", i32 2}
!79 = !{i32 1, !"MaxTLSAlign", i32 65536}
!80 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!81 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!82 = distinct !DISubprogram(name: "__ieee754_powf", scope: !13, file: !13, line: 60, type: !83, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !85, keyInstructions: true)
!83 = !DISubroutineType(types: !84)
!84 = !{!8, !8, !8}
!85 = !{!86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !122, !124, !128, !130, !132, !133, !134, !135, !136, !140, !142, !144, !146, !148, !150, !152, !154, !156, !158, !160, !162, !164, !166, !170, !172, !174, !176}
!86 = !DILocalVariable(name: "x", arg: 1, scope: !82, file: !13, line: 60, type: !8)
!87 = !DILocalVariable(name: "y", arg: 2, scope: !82, file: !13, line: 60, type: !8)
!88 = !DILocalVariable(name: "z", scope: !82, file: !13, line: 66, type: !8)
!89 = !DILocalVariable(name: "ax", scope: !82, file: !13, line: 66, type: !8)
!90 = !DILocalVariable(name: "z_h", scope: !82, file: !13, line: 66, type: !8)
!91 = !DILocalVariable(name: "z_l", scope: !82, file: !13, line: 66, type: !8)
!92 = !DILocalVariable(name: "p_h", scope: !82, file: !13, line: 66, type: !8)
!93 = !DILocalVariable(name: "p_l", scope: !82, file: !13, line: 66, type: !8)
!94 = !DILocalVariable(name: "y1", scope: !82, file: !13, line: 67, type: !8)
!95 = !DILocalVariable(name: "t1", scope: !82, file: !13, line: 67, type: !8)
!96 = !DILocalVariable(name: "t2", scope: !82, file: !13, line: 67, type: !8)
!97 = !DILocalVariable(name: "r", scope: !82, file: !13, line: 67, type: !8)
!98 = !DILocalVariable(name: "s", scope: !82, file: !13, line: 67, type: !8)
!99 = !DILocalVariable(name: "t", scope: !82, file: !13, line: 67, type: !8)
!100 = !DILocalVariable(name: "u", scope: !82, file: !13, line: 67, type: !8)
!101 = !DILocalVariable(name: "v", scope: !82, file: !13, line: 67, type: !8)
!102 = !DILocalVariable(name: "w", scope: !82, file: !13, line: 67, type: !8)
!103 = !DILocalVariable(name: "i", scope: !82, file: !13, line: 68, type: !104)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !6, line: 39, baseType: !9)
!105 = !DILocalVariable(name: "j", scope: !82, file: !13, line: 68, type: !104)
!106 = !DILocalVariable(name: "k", scope: !82, file: !13, line: 68, type: !104)
!107 = !DILocalVariable(name: "yisint", scope: !82, file: !13, line: 68, type: !104)
!108 = !DILocalVariable(name: "n", scope: !82, file: !13, line: 68, type: !104)
!109 = !DILocalVariable(name: "hx", scope: !82, file: !13, line: 69, type: !104)
!110 = !DILocalVariable(name: "hy", scope: !82, file: !13, line: 69, type: !104)
!111 = !DILocalVariable(name: "ix", scope: !82, file: !13, line: 69, type: !104)
!112 = !DILocalVariable(name: "iy", scope: !82, file: !13, line: 69, type: !104)
!113 = !DILocalVariable(name: "is", scope: !82, file: !13, line: 69, type: !104)
!114 = !DILocalVariable(name: "gf_u", scope: !115, file: !13, line: 71, type: !116)
!115 = distinct !DILexicalBlock(scope: !82, file: !13, line: 71, column: 5)
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "ieee_float_shape_type", file: !117, line: 345, baseType: !118)
!117 = !DIFile(filename: "port/third_party/newlib_libm/fdlibm.h", directory: "/src")
!118 = distinct !DICompositeType(tag: DW_TAG_union_type, file: !117, line: 341, size: 32, elements: !119)
!119 = !{!120, !121}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !118, file: !117, line: 343, baseType: !8, size: 32)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "word", scope: !118, file: !117, line: 344, baseType: !5, size: 32)
!122 = !DILocalVariable(name: "gf_u", scope: !123, file: !13, line: 72, type: !116)
!123 = distinct !DILexicalBlock(scope: !82, file: !13, line: 72, column: 5)
!124 = !DILocalVariable(name: "gf_u", scope: !125, file: !13, line: 145, type: !116)
!125 = distinct !DILexicalBlock(scope: !126, file: !13, line: 145, column: 9)
!126 = distinct !DILexicalBlock(scope: !127, file: !13, line: 134, column: 20)
!127 = distinct !DILexicalBlock(scope: !82, file: !13, line: 134, column: 5)
!128 = !DILocalVariable(name: "sf_u", scope: !129, file: !13, line: 146, type: !116)
!129 = distinct !DILexicalBlock(scope: !126, file: !13, line: 146, column: 9)
!130 = !DILocalVariable(name: "s2", scope: !131, file: !13, line: 149, type: !8)
!131 = distinct !DILexicalBlock(scope: !127, file: !13, line: 148, column: 9)
!132 = !DILocalVariable(name: "s_h", scope: !131, file: !13, line: 149, type: !8)
!133 = !DILocalVariable(name: "s_l", scope: !131, file: !13, line: 149, type: !8)
!134 = !DILocalVariable(name: "t_h", scope: !131, file: !13, line: 149, type: !8)
!135 = !DILocalVariable(name: "t_l", scope: !131, file: !13, line: 149, type: !8)
!136 = !DILocalVariable(name: "gf_u", scope: !137, file: !13, line: 153, type: !116)
!137 = distinct !DILexicalBlock(scope: !138, file: !13, line: 153, column: 29)
!138 = distinct !DILexicalBlock(scope: !139, file: !13, line: 153, column: 3)
!139 = distinct !DILexicalBlock(scope: !131, file: !13, line: 152, column: 9)
!140 = !DILocalVariable(name: "sf_u", scope: !141, file: !13, line: 161, type: !116)
!141 = distinct !DILexicalBlock(scope: !131, file: !13, line: 161, column: 9)
!142 = !DILocalVariable(name: "gf_u", scope: !143, file: !13, line: 168, type: !116)
!143 = distinct !DILexicalBlock(scope: !131, file: !13, line: 168, column: 9)
!144 = !DILocalVariable(name: "sf_u", scope: !145, file: !13, line: 169, type: !116)
!145 = distinct !DILexicalBlock(scope: !131, file: !13, line: 169, column: 9)
!146 = !DILocalVariable(name: "sf_u", scope: !147, file: !13, line: 171, type: !116)
!147 = distinct !DILexicalBlock(scope: !131, file: !13, line: 171, column: 9)
!148 = !DILocalVariable(name: "gf_u", scope: !149, file: !13, line: 180, type: !116)
!149 = distinct !DILexicalBlock(scope: !131, file: !13, line: 180, column: 9)
!150 = !DILocalVariable(name: "sf_u", scope: !151, file: !13, line: 181, type: !116)
!151 = distinct !DILexicalBlock(scope: !131, file: !13, line: 181, column: 9)
!152 = !DILocalVariable(name: "gf_u", scope: !153, file: !13, line: 188, type: !116)
!153 = distinct !DILexicalBlock(scope: !131, file: !13, line: 188, column: 9)
!154 = !DILocalVariable(name: "sf_u", scope: !155, file: !13, line: 189, type: !116)
!155 = distinct !DILexicalBlock(scope: !131, file: !13, line: 189, column: 9)
!156 = !DILocalVariable(name: "gf_u", scope: !157, file: !13, line: 196, type: !116)
!157 = distinct !DILexicalBlock(scope: !131, file: !13, line: 196, column: 9)
!158 = !DILocalVariable(name: "sf_u", scope: !159, file: !13, line: 197, type: !116)
!159 = distinct !DILexicalBlock(scope: !131, file: !13, line: 197, column: 9)
!160 = !DILocalVariable(name: "gf_u", scope: !161, file: !13, line: 206, type: !116)
!161 = distinct !DILexicalBlock(scope: !82, file: !13, line: 206, column: 5)
!162 = !DILocalVariable(name: "sf_u", scope: !163, file: !13, line: 207, type: !116)
!163 = distinct !DILexicalBlock(scope: !82, file: !13, line: 207, column: 5)
!164 = !DILocalVariable(name: "gf_u", scope: !165, file: !13, line: 211, type: !116)
!165 = distinct !DILexicalBlock(scope: !82, file: !13, line: 211, column: 5)
!166 = !DILocalVariable(name: "sf_u", scope: !167, file: !13, line: 232, type: !116)
!167 = distinct !DILexicalBlock(scope: !168, file: !13, line: 232, column: 9)
!168 = distinct !DILexicalBlock(scope: !169, file: !13, line: 229, column: 19)
!169 = distinct !DILexicalBlock(scope: !82, file: !13, line: 229, column: 5)
!170 = !DILocalVariable(name: "gf_u", scope: !171, file: !13, line: 238, type: !116)
!171 = distinct !DILexicalBlock(scope: !82, file: !13, line: 238, column: 5)
!172 = !DILocalVariable(name: "sf_u", scope: !173, file: !13, line: 239, type: !116)
!173 = distinct !DILexicalBlock(scope: !82, file: !13, line: 239, column: 5)
!174 = !DILocalVariable(name: "gf_u", scope: !175, file: !13, line: 248, type: !116)
!175 = distinct !DILexicalBlock(scope: !82, file: !13, line: 248, column: 5)
!176 = !DILocalVariable(name: "sf_u", scope: !177, file: !13, line: 251, type: !116)
!177 = distinct !DILexicalBlock(scope: !178, file: !13, line: 251, column: 10)
!178 = distinct !DILexicalBlock(scope: !82, file: !13, line: 250, column: 5)
!179 = !DILocation(line: 0, scope: !82)
!180 = !DILocation(line: 0, scope: !115)
!181 = !DILocation(line: 71, column: 65, scope: !115, atomGroup: 2, atomRank: 2)
!182 = !DILocation(line: 0, scope: !123)
!183 = !DILocation(line: 72, column: 65, scope: !123, atomGroup: 4, atomRank: 2)
!184 = !DILocation(line: 73, column: 9, scope: !82, atomGroup: 5, atomRank: 2)
!185 = !DILocation(line: 73, column: 29, scope: !82, atomGroup: 6, atomRank: 2)
!186 = !DILocation(line: 76, column: 10, scope: !187, atomGroup: 7, atomRank: 2)
!187 = distinct !DILexicalBlock(scope: !82, file: !13, line: 76, column: 5)
!188 = !DILocation(line: 76, column: 5, scope: !187, atomGroup: 7, atomRank: 1)
!189 = !DILocation(line: 79, column: 10, scope: !190, atomGroup: 9, atomRank: 2)
!190 = distinct !DILexicalBlock(scope: !82, file: !13, line: 79, column: 5)
!191 = !DILocation(line: 79, column: 24, scope: !190, atomGroup: 9, atomRank: 1)
!192 = !DILocation(line: 81, column: 11, scope: !190, atomGroup: 11, atomRank: 2)
!193 = !DILocation(line: 81, column: 3, scope: !190, atomGroup: 11, atomRank: 1)
!194 = !DILocation(line: 89, column: 7, scope: !195, atomGroup: 13, atomRank: 2)
!195 = distinct !DILexicalBlock(scope: !82, file: !13, line: 89, column: 5)
!196 = !DILocation(line: 89, column: 7, scope: !195, atomGroup: 13, atomRank: 1)
!197 = !DILocation(line: 90, column: 11, scope: !198, atomGroup: 14, atomRank: 2)
!198 = distinct !DILexicalBlock(scope: !199, file: !13, line: 90, column: 9)
!199 = distinct !DILexicalBlock(scope: !195, file: !13, line: 89, column: 11)
!200 = !DILocation(line: 90, column: 11, scope: !198, atomGroup: 14, atomRank: 1)
!201 = !DILocation(line: 91, column: 16, scope: !202, atomGroup: 16, atomRank: 2)
!202 = distinct !DILexicalBlock(scope: !198, file: !13, line: 91, column: 14)
!203 = !DILocation(line: 91, column: 16, scope: !202, atomGroup: 16, atomRank: 1)
!204 = !DILocation(line: 92, column: 10, scope: !205)
!205 = distinct !DILexicalBlock(scope: !202, file: !13, line: 91, column: 30)
!206 = !DILocation(line: 93, column: 14, scope: !205)
!207 = !DILocation(line: 93, column: 9, scope: !205, atomGroup: 18, atomRank: 2)
!208 = !DILocation(line: 94, column: 8, scope: !209)
!209 = distinct !DILexicalBlock(scope: !205, file: !13, line: 94, column: 6)
!210 = !DILocation(line: 94, column: 17, scope: !209, atomGroup: 19, atomRank: 2)
!211 = !DILocation(line: 94, column: 17, scope: !209, atomGroup: 19, atomRank: 1)
!212 = !DILocation(line: 94, column: 36, scope: !209)
!213 = !DILocation(line: 94, column: 33, scope: !209, atomGroup: 20, atomRank: 2)
!214 = !DILocation(line: 94, column: 23, scope: !209)
!215 = !DILocation(line: 99, column: 6, scope: !216, atomGroup: 21, atomRank: 1)
!216 = distinct !DILexicalBlock(scope: !82, file: !13, line: 99, column: 6)
!217 = !DILocation(line: 100, column: 12, scope: !218, atomGroup: 22, atomRank: 2)
!218 = distinct !DILexicalBlock(scope: !219, file: !13, line: 100, column: 10)
!219 = distinct !DILexicalBlock(scope: !216, file: !13, line: 99, column: 27)
!220 = !DILocation(line: 100, column: 12, scope: !218, atomGroup: 22, atomRank: 1)
!221 = !DILocation(line: 101, column: 19, scope: !218, atomGroup: 23, atomRank: 2)
!222 = !DILocation(line: 101, column: 10, scope: !218, atomGroup: 23, atomRank: 1)
!223 = !DILocation(line: 102, column: 18, scope: !224, atomGroup: 24, atomRank: 2)
!224 = distinct !DILexicalBlock(scope: !218, file: !13, line: 102, column: 15)
!225 = !DILocation(line: 102, column: 18, scope: !224, atomGroup: 24, atomRank: 1)
!226 = !DILocation(line: 103, column: 20, scope: !224, atomGroup: 26, atomRank: 2)
!227 = !DILocation(line: 103, column: 17, scope: !224, atomGroup: 26, atomRank: 1)
!228 = !DILocation(line: 103, column: 10, scope: !224, atomGroup: 25, atomRank: 1)
!229 = !DILocation(line: 105, column: 20, scope: !224, atomGroup: 28, atomRank: 2)
!230 = !DILocation(line: 105, column: 17, scope: !224, atomGroup: 28, atomRank: 1)
!231 = !DILocation(line: 105, column: 10, scope: !224, atomGroup: 27, atomRank: 1)
!232 = !DILocation(line: 108, column: 11, scope: !233, atomGroup: 30, atomRank: 2)
!233 = distinct !DILexicalBlock(scope: !234, file: !13, line: 108, column: 9)
!234 = distinct !DILexicalBlock(scope: !235, file: !13, line: 107, column: 21)
!235 = distinct !DILexicalBlock(scope: !82, file: !13, line: 107, column: 5)
!236 = !DILocation(line: 108, column: 11, scope: !233, atomGroup: 30, atomRank: 1)
!237 = !DILocation(line: 108, column: 25, scope: !233, atomGroup: 31, atomRank: 2)
!238 = !DILocation(line: 108, column: 15, scope: !233, atomGroup: 31, atomRank: 1)
!239 = !DILocation(line: 110, column: 7, scope: !240, atomGroup: 33, atomRank: 2)
!240 = distinct !DILexicalBlock(scope: !82, file: !13, line: 110, column: 5)
!241 = !DILocation(line: 110, column: 7, scope: !240, atomGroup: 33, atomRank: 1)
!242 = !DILocation(line: 110, column: 29, scope: !240, atomGroup: 34, atomRank: 2)
!243 = !DILocation(line: 110, column: 21, scope: !240, atomGroup: 34, atomRank: 1)
!244 = !DILocation(line: 111, column: 7, scope: !245, atomGroup: 35, atomRank: 2)
!245 = distinct !DILexicalBlock(scope: !82, file: !13, line: 111, column: 5)
!246 = !DILocation(line: 111, column: 7, scope: !245, atomGroup: 35, atomRank: 1)
!247 = !DILocation(line: 113, column: 13, scope: !248, atomGroup: 37, atomRank: 2)
!248 = distinct !DILexicalBlock(scope: !249, file: !13, line: 112, column: 9)
!249 = distinct !DILexicalBlock(scope: !245, file: !13, line: 111, column: 21)
!250 = !DILocation(line: 113, column: 6, scope: !248, atomGroup: 37, atomRank: 1)
!251 = !DILocation(line: 116, column: 7, scope: !82, atomGroup: 38, atomRank: 2)
!252 = !DILocation(line: 118, column: 24, scope: !253, atomGroup: 39, atomRank: 1)
!253 = distinct !DILexicalBlock(scope: !82, file: !13, line: 118, column: 5)
!254 = !DILocation(line: 120, column: 11, scope: !255, atomGroup: 43, atomRank: 2)
!255 = distinct !DILexicalBlock(scope: !256, file: !13, line: 120, column: 9)
!256 = distinct !DILexicalBlock(scope: !253, file: !13, line: 118, column: 52)
!257 = !DILocation(line: 120, column: 11, scope: !255, atomGroup: 43, atomRank: 1)
!258 = !DILocation(line: 121, column: 11, scope: !259, atomGroup: 45, atomRank: 1)
!259 = distinct !DILexicalBlock(scope: !256, file: !13, line: 121, column: 9)
!260 = !DILocation(line: 122, column: 10, scope: !261)
!261 = distinct !DILexicalBlock(scope: !262, file: !13, line: 122, column: 6)
!262 = distinct !DILexicalBlock(scope: !259, file: !13, line: 121, column: 15)
!263 = !DILocation(line: 122, column: 22, scope: !261)
!264 = !DILocation(line: 122, column: 30, scope: !261, atomGroup: 46, atomRank: 2)
!265 = !DILocation(line: 122, column: 30, scope: !261, atomGroup: 46, atomRank: 1)
!266 = !DILocation(line: 123, column: 13, scope: !267)
!267 = distinct !DILexicalBlock(scope: !261, file: !13, line: 122, column: 35)
!268 = !DILocation(line: 123, column: 16, scope: !267, atomGroup: 47, atomRank: 2)
!269 = !DILocation(line: 124, column: 3, scope: !267)
!270 = !DILocation(line: 124, column: 19, scope: !271, atomGroup: 48, atomRank: 2)
!271 = distinct !DILexicalBlock(scope: !261, file: !13, line: 124, column: 13)
!272 = !DILocation(line: 124, column: 19, scope: !271, atomGroup: 48, atomRank: 1)
!273 = !DILocation(line: 131, column: 20, scope: !274)
!274 = distinct !DILexicalBlock(scope: !82, file: !13, line: 131, column: 5)
!275 = !DILocation(line: 131, column: 25, scope: !274)
!276 = !DILocation(line: 131, column: 28, scope: !274)
!277 = !DILocation(line: 131, column: 36, scope: !274, atomGroup: 51, atomRank: 2)
!278 = !DILocation(line: 131, column: 36, scope: !274, atomGroup: 51, atomRank: 1)
!279 = !DILocation(line: 131, column: 50, scope: !274)
!280 = !DILocation(line: 131, column: 53, scope: !274, atomGroup: 52, atomRank: 2)
!281 = !DILocation(line: 131, column: 41, scope: !274, atomGroup: 52, atomRank: 1)
!282 = !DILocation(line: 134, column: 7, scope: !127, atomGroup: 53, atomRank: 2)
!283 = !DILocation(line: 134, column: 7, scope: !127, atomGroup: 53, atomRank: 1)
!284 = !DILocation(line: 136, column: 11, scope: !285, atomGroup: 54, atomRank: 2)
!285 = distinct !DILexicalBlock(scope: !126, file: !13, line: 136, column: 9)
!286 = !DILocation(line: 136, column: 11, scope: !285, atomGroup: 54, atomRank: 1)
!287 = !DILocation(line: 136, column: 34, scope: !285)
!288 = !DILocation(line: 136, column: 31, scope: !285, atomGroup: 55, atomRank: 2)
!289 = !DILocation(line: 136, column: 24, scope: !285, atomGroup: 55, atomRank: 1)
!290 = !DILocation(line: 137, column: 11, scope: !291, atomGroup: 56, atomRank: 2)
!291 = distinct !DILexicalBlock(scope: !126, file: !13, line: 137, column: 9)
!292 = !DILocation(line: 137, column: 11, scope: !291, atomGroup: 56, atomRank: 1)
!293 = !DILocation(line: 137, column: 34, scope: !291)
!294 = !DILocation(line: 137, column: 31, scope: !291, atomGroup: 57, atomRank: 2)
!295 = !DILocation(line: 137, column: 24, scope: !291, atomGroup: 57, atomRank: 1)
!296 = !DILocation(line: 140, column: 11, scope: !126, atomGroup: 58, atomRank: 2)
!297 = !DILocation(line: 141, column: 12, scope: !126)
!298 = !DILocation(line: 141, column: 49, scope: !126)
!299 = !DILocation(line: 141, column: 47, scope: !126)
!300 = !DILocation(line: 141, column: 32, scope: !126)
!301 = !DILocation(line: 141, column: 30, scope: !126)
!302 = !DILocation(line: 141, column: 15, scope: !126, atomGroup: 59, atomRank: 2)
!303 = !DILocation(line: 142, column: 17, scope: !126, atomGroup: 60, atomRank: 2)
!304 = !DILocation(line: 143, column: 11, scope: !126)
!305 = !DILocation(line: 143, column: 21, scope: !126)
!306 = !DILocation(line: 143, column: 19, scope: !126, atomGroup: 61, atomRank: 2)
!307 = !DILocation(line: 144, column: 12, scope: !126, atomGroup: 62, atomRank: 2)
!308 = !DILocation(line: 0, scope: !125)
!309 = !DILocation(line: 145, column: 70, scope: !125, atomGroup: 64, atomRank: 2)
!310 = !DILocation(line: 146, column: 54, scope: !129, atomGroup: 65, atomRank: 2)
!311 = !DILocation(line: 146, column: 49, scope: !129, atomGroup: 65, atomRank: 1)
!312 = !DILocation(line: 0, scope: !129)
!313 = !DILocation(line: 147, column: 16, scope: !126)
!314 = !DILocation(line: 147, column: 12, scope: !126, atomGroup: 67, atomRank: 2)
!315 = !DILocation(line: 148, column: 2, scope: !126)
!316 = !DILocation(line: 152, column: 14, scope: !139, atomGroup: 69, atomRank: 2)
!317 = !DILocation(line: 152, column: 9, scope: !139, atomGroup: 69, atomRank: 1)
!318 = !DILocation(line: 154, column: 16, scope: !131)
!319 = !DILocation(line: 154, column: 21, scope: !131)
!320 = !DILocation(line: 154, column: 8, scope: !131, atomGroup: 74, atomRank: 2)
!321 = !DILocation(line: 155, column: 12, scope: !131, atomGroup: 75, atomRank: 2)
!322 = !DILocation(line: 157, column: 12, scope: !131, atomGroup: 76, atomRank: 2)
!323 = !DILocation(line: 158, column: 10, scope: !324, atomGroup: 77, atomRank: 2)
!324 = distinct !DILexicalBlock(scope: !131, file: !13, line: 158, column: 9)
!325 = !DILocation(line: 158, column: 10, scope: !324, atomGroup: 77, atomRank: 1)
!326 = !DILocation(line: 159, column: 15, scope: !327, atomGroup: 79, atomRank: 2)
!327 = distinct !DILexicalBlock(scope: !324, file: !13, line: 159, column: 14)
!328 = !DILocation(line: 159, column: 15, scope: !327, atomGroup: 79, atomRank: 1)
!329 = !DILocation(line: 160, column: 17, scope: !330, atomGroup: 82, atomRank: 2)
!330 = distinct !DILexicalBlock(scope: !327, file: !13, line: 160, column: 11)
!331 = !DILocation(line: 160, column: 24, scope: !330, atomGroup: 83, atomRank: 2)
!332 = !DILocation(line: 0, scope: !131)
!333 = !DILocation(line: 0, scope: !324)
!334 = !DILocation(line: 161, column: 49, scope: !141, atomGroup: 84, atomRank: 1)
!335 = !DILocation(line: 0, scope: !141)
!336 = !DILocation(line: 164, column: 13, scope: !131)
!337 = !DILocation(line: 164, column: 12, scope: !131, atomGroup: 86, atomRank: 2)
!338 = !DILocation(line: 165, column: 17, scope: !131)
!339 = !DILocation(line: 165, column: 13, scope: !131, atomGroup: 87, atomRank: 2)
!340 = !DILocation(line: 166, column: 11, scope: !131, atomGroup: 88, atomRank: 2)
!341 = !DILocation(line: 0, scope: !143)
!342 = !DILocation(line: 168, column: 71, scope: !143, atomGroup: 91, atomRank: 2)
!343 = !DILocation(line: 169, column: 54, scope: !145, atomGroup: 92, atomRank: 2)
!344 = !DILocation(line: 169, column: 49, scope: !145, atomGroup: 92, atomRank: 1)
!345 = !DILocation(line: 0, scope: !145)
!346 = !DILocation(line: 171, column: 56, scope: !147)
!347 = !DILocation(line: 171, column: 60, scope: !147)
!348 = !DILocation(line: 171, column: 72, scope: !147)
!349 = !DILocation(line: 171, column: 85, scope: !147)
!350 = !DILocation(line: 171, column: 82, scope: !147, atomGroup: 94, atomRank: 2)
!351 = !DILocation(line: 171, column: 49, scope: !147, atomGroup: 94, atomRank: 1)
!352 = !DILocation(line: 0, scope: !147)
!353 = !DILocation(line: 172, column: 15, scope: !131, atomGroup: 96, atomRank: 2)
!354 = !DILocation(line: 173, column: 21, scope: !131)
!355 = !DILocation(line: 173, column: 17, scope: !131)
!356 = !DILocation(line: 173, column: 30, scope: !131)
!357 = !DILocation(line: 173, column: 26, scope: !131)
!358 = !DILocation(line: 173, column: 13, scope: !131, atomGroup: 97, atomRank: 2)
!359 = !DILocation(line: 175, column: 12, scope: !131, atomGroup: 98, atomRank: 2)
!360 = !DILocation(line: 176, column: 12, scope: !131)
!361 = !DILocation(line: 176, column: 50, scope: !131)
!362 = !DILocation(line: 176, column: 47, scope: !131)
!363 = !DILocation(line: 176, column: 43, scope: !131)
!364 = !DILocation(line: 176, column: 40, scope: !131)
!365 = !DILocation(line: 176, column: 36, scope: !131)
!366 = !DILocation(line: 176, column: 33, scope: !131)
!367 = !DILocation(line: 176, column: 29, scope: !131)
!368 = !DILocation(line: 176, column: 26, scope: !131)
!369 = !DILocation(line: 176, column: 22, scope: !131)
!370 = !DILocation(line: 176, column: 19, scope: !131)
!371 = !DILocation(line: 176, column: 15, scope: !131, atomGroup: 99, atomRank: 2)
!372 = !DILocation(line: 177, column: 19, scope: !131)
!373 = !DILocation(line: 177, column: 14, scope: !131)
!374 = !DILocation(line: 177, column: 8, scope: !131, atomGroup: 100, atomRank: 2)
!375 = !DILocation(line: 178, column: 14, scope: !131, atomGroup: 101, atomRank: 2)
!376 = !DILocation(line: 179, column: 25, scope: !131)
!377 = !DILocation(line: 179, column: 28, scope: !131, atomGroup: 102, atomRank: 2)
!378 = !DILocation(line: 0, scope: !149)
!379 = !DILocation(line: 180, column: 71, scope: !149, atomGroup: 104, atomRank: 2)
!380 = !DILocation(line: 181, column: 54, scope: !151, atomGroup: 105, atomRank: 2)
!381 = !DILocation(line: 181, column: 49, scope: !151, atomGroup: 105, atomRank: 1)
!382 = !DILocation(line: 0, scope: !151)
!383 = !DILocation(line: 182, column: 19, scope: !131)
!384 = !DILocation(line: 182, column: 34, scope: !131)
!385 = !DILocation(line: 182, column: 13, scope: !131, atomGroup: 107, atomRank: 2)
!386 = !DILocation(line: 184, column: 13, scope: !131, atomGroup: 108, atomRank: 2)
!387 = !DILocation(line: 185, column: 13, scope: !131)
!388 = !DILocation(line: 185, column: 21, scope: !131)
!389 = !DILocation(line: 185, column: 17, scope: !131, atomGroup: 109, atomRank: 2)
!390 = !DILocation(line: 187, column: 13, scope: !131, atomGroup: 110, atomRank: 2)
!391 = !DILocation(line: 0, scope: !153)
!392 = !DILocation(line: 188, column: 71, scope: !153, atomGroup: 112, atomRank: 2)
!393 = !DILocation(line: 189, column: 54, scope: !155, atomGroup: 113, atomRank: 2)
!394 = !DILocation(line: 189, column: 49, scope: !155, atomGroup: 113, atomRank: 1)
!395 = !DILocation(line: 0, scope: !155)
!396 = !DILocation(line: 190, column: 18, scope: !131)
!397 = !DILocation(line: 190, column: 13, scope: !131, atomGroup: 115, atomRank: 2)
!398 = !DILocation(line: 191, column: 16, scope: !131, atomGroup: 116, atomRank: 2)
!399 = !DILocation(line: 192, column: 16, scope: !131)
!400 = !DILocation(line: 192, column: 24, scope: !131)
!401 = !DILocation(line: 192, column: 20, scope: !131)
!402 = !DILocation(line: 192, column: 28, scope: !131)
!403 = !DILocation(line: 192, column: 27, scope: !131, atomGroup: 117, atomRank: 2)
!404 = !DILocation(line: 194, column: 10, scope: !131, atomGroup: 118, atomRank: 2)
!405 = !DILocation(line: 195, column: 17, scope: !131)
!406 = !DILocation(line: 195, column: 23, scope: !131)
!407 = !DILocation(line: 195, column: 22, scope: !131)
!408 = !DILocation(line: 195, column: 31, scope: !131, atomGroup: 119, atomRank: 2)
!409 = !DILocation(line: 0, scope: !157)
!410 = !DILocation(line: 196, column: 70, scope: !157, atomGroup: 121, atomRank: 2)
!411 = !DILocation(line: 197, column: 54, scope: !159, atomGroup: 122, atomRank: 2)
!412 = !DILocation(line: 197, column: 49, scope: !159, atomGroup: 122, atomRank: 1)
!413 = !DILocation(line: 0, scope: !159)
!414 = !DILocation(line: 198, column: 20, scope: !131)
!415 = !DILocation(line: 198, column: 23, scope: !131)
!416 = !DILocation(line: 198, column: 32, scope: !131)
!417 = !DILocation(line: 198, column: 14, scope: !131, atomGroup: 124, atomRank: 2)
!418 = !DILocation(line: 0, scope: !127)
!419 = !DILocation(line: 202, column: 36, scope: !420)
!420 = distinct !DILexicalBlock(scope: !82, file: !13, line: 202, column: 5)
!421 = !DILocation(line: 202, column: 28, scope: !420)
!422 = !DILocation(line: 202, column: 40, scope: !420, atomGroup: 126, atomRank: 2)
!423 = !DILocation(line: 202, column: 40, scope: !420, atomGroup: 126, atomRank: 1)
!424 = !DILocation(line: 207, column: 50, scope: !163, atomGroup: 130, atomRank: 2)
!425 = !DILocation(line: 207, column: 45, scope: !163, atomGroup: 130, atomRank: 1)
!426 = !DILocation(line: 0, scope: !163)
!427 = !DILocation(line: 208, column: 10, scope: !82)
!428 = !DILocation(line: 208, column: 14, scope: !82)
!429 = !DILocation(line: 208, column: 19, scope: !82)
!430 = !DILocation(line: 208, column: 17, scope: !82, atomGroup: 132, atomRank: 2)
!431 = !DILocation(line: 209, column: 10, scope: !82, atomGroup: 133, atomRank: 2)
!432 = !DILocation(line: 210, column: 9, scope: !82, atomGroup: 134, atomRank: 2)
!433 = !DILocation(line: 0, scope: !165)
!434 = !DILocation(line: 211, column: 64, scope: !165, atomGroup: 136, atomRank: 2)
!435 = !DILocation(line: 212, column: 7, scope: !82, atomGroup: 137, atomRank: 2)
!436 = !DILocation(line: 213, column: 7, scope: !437, atomGroup: 138, atomRank: 2)
!437 = distinct !DILexicalBlock(scope: !82, file: !13, line: 213, column: 6)
!438 = !DILocation(line: 213, column: 7, scope: !437, atomGroup: 138, atomRank: 1)
!439 = !DILocation(line: 214, column: 11, scope: !440, atomGroup: 139, atomRank: 2)
!440 = distinct !DILexicalBlock(scope: !441, file: !13, line: 214, column: 10)
!441 = distinct !DILexicalBlock(scope: !437, file: !13, line: 213, column: 11)
!442 = !DILocation(line: 214, column: 11, scope: !440, atomGroup: 139, atomRank: 1)
!443 = !DILocation(line: 215, column: 18, scope: !440)
!444 = !DILocation(line: 215, column: 23, scope: !440, atomGroup: 140, atomRank: 2)
!445 = !DILocation(line: 215, column: 10, scope: !440, atomGroup: 140, atomRank: 1)
!446 = !DILocation(line: 216, column: 16, scope: !447, atomGroup: 141, atomRank: 2)
!447 = distinct !DILexicalBlock(scope: !440, file: !13, line: 216, column: 15)
!448 = !DILocation(line: 216, column: 16, scope: !447, atomGroup: 141, atomRank: 1)
!449 = !DILocation(line: 217, column: 16, scope: !450)
!450 = distinct !DILexicalBlock(scope: !447, file: !13, line: 217, column: 13)
!451 = !DILocation(line: 217, column: 22, scope: !450)
!452 = !DILocation(line: 217, column: 20, scope: !450, atomGroup: 142, atomRank: 2)
!453 = !DILocation(line: 217, column: 20, scope: !450, atomGroup: 142, atomRank: 1)
!454 = !DILocation(line: 217, column: 36, scope: !450)
!455 = !DILocation(line: 217, column: 41, scope: !450, atomGroup: 143, atomRank: 2)
!456 = !DILocation(line: 217, column: 28, scope: !450, atomGroup: 143, atomRank: 1)
!457 = !DILocation(line: 219, column: 11, scope: !458, atomGroup: 144, atomRank: 2)
!458 = distinct !DILexicalBlock(scope: !459, file: !13, line: 219, column: 10)
!459 = distinct !DILexicalBlock(scope: !437, file: !13, line: 218, column: 16)
!460 = !DILocation(line: 219, column: 11, scope: !458, atomGroup: 144, atomRank: 1)
!461 = !DILocation(line: 220, column: 18, scope: !458)
!462 = !DILocation(line: 220, column: 23, scope: !458, atomGroup: 145, atomRank: 2)
!463 = !DILocation(line: 220, column: 10, scope: !458, atomGroup: 145, atomRank: 1)
!464 = !DILocation(line: 221, column: 16, scope: !465, atomGroup: 146, atomRank: 2)
!465 = distinct !DILexicalBlock(scope: !458, file: !13, line: 221, column: 15)
!466 = !DILocation(line: 221, column: 16, scope: !465, atomGroup: 146, atomRank: 1)
!467 = !DILocation(line: 222, column: 33, scope: !468)
!468 = distinct !DILexicalBlock(scope: !465, file: !13, line: 222, column: 13)
!469 = !DILocation(line: 222, column: 38, scope: !468, atomGroup: 148, atomRank: 2)
!470 = !DILocation(line: 222, column: 25, scope: !468, atomGroup: 148, atomRank: 1)
!471 = !DILocation(line: 229, column: 6, scope: !169, atomGroup: 151, atomRank: 2)
!472 = !DILocation(line: 229, column: 6, scope: !169, atomGroup: 151, atomRank: 1)
!473 = !DILocation(line: 227, column: 8, scope: !82)
!474 = !DILocation(line: 230, column: 27, scope: !168)
!475 = !DILocation(line: 230, column: 23, scope: !168)
!476 = !DILocation(line: 230, column: 11, scope: !168, atomGroup: 152, atomRank: 2)
!477 = !DILocation(line: 231, column: 25, scope: !168)
!478 = !DILocation(line: 231, column: 30, scope: !168, atomGroup: 153, atomRank: 2)
!479 = !DILocation(line: 232, column: 54, scope: !167)
!480 = !DILocation(line: 232, column: 53, scope: !167, atomGroup: 154, atomRank: 2)
!481 = !DILocation(line: 232, column: 49, scope: !167, atomGroup: 154, atomRank: 1)
!482 = !DILocation(line: 0, scope: !167)
!483 = !DILocation(line: 233, column: 13, scope: !168)
!484 = !DILocation(line: 233, column: 25, scope: !168)
!485 = !DILocation(line: 233, column: 42, scope: !168)
!486 = !DILocation(line: 233, column: 37, scope: !168, atomGroup: 156, atomRank: 2)
!487 = !DILocation(line: 234, column: 10, scope: !488, atomGroup: 157, atomRank: 2)
!488 = distinct !DILexicalBlock(scope: !168, file: !13, line: 234, column: 9)
!489 = !DILocation(line: 234, column: 10, scope: !488, atomGroup: 157, atomRank: 1)
!490 = !DILocation(line: 235, column: 10, scope: !168, atomGroup: 159, atomRank: 2)
!491 = !DILocation(line: 237, column: 9, scope: !82, atomGroup: 160, atomRank: 2)
!492 = !DILocation(line: 238, column: 65, scope: !171, atomGroup: 162, atomRank: 2)
!493 = !DILocation(line: 236, column: 2, scope: !168)
!494 = !DILocation(line: 0, scope: !171)
!495 = !DILocation(line: 239, column: 50, scope: !173, atomGroup: 163, atomRank: 2)
!496 = !DILocation(line: 239, column: 45, scope: !173, atomGroup: 163, atomRank: 1)
!497 = !DILocation(line: 0, scope: !173)
!498 = !DILocation(line: 240, column: 7, scope: !82, atomGroup: 165, atomRank: 2)
!499 = !DILocation(line: 241, column: 13, scope: !82)
!500 = !DILocation(line: 241, column: 10, scope: !82)
!501 = !DILocation(line: 241, column: 19, scope: !82)
!502 = !DILocation(line: 241, column: 25, scope: !82)
!503 = !DILocation(line: 241, column: 23, scope: !82, atomGroup: 166, atomRank: 2)
!504 = !DILocation(line: 242, column: 7, scope: !82, atomGroup: 167, atomRank: 2)
!505 = !DILocation(line: 243, column: 10, scope: !82)
!506 = !DILocation(line: 243, column: 7, scope: !82, atomGroup: 168, atomRank: 2)
!507 = !DILocation(line: 244, column: 7, scope: !82, atomGroup: 169, atomRank: 2)
!508 = !DILocation(line: 245, column: 36, scope: !82)
!509 = !DILocation(line: 245, column: 34, scope: !82)
!510 = !DILocation(line: 245, column: 30, scope: !82)
!511 = !DILocation(line: 245, column: 28, scope: !82)
!512 = !DILocation(line: 245, column: 24, scope: !82)
!513 = !DILocation(line: 245, column: 22, scope: !82)
!514 = !DILocation(line: 245, column: 18, scope: !82)
!515 = !DILocation(line: 245, column: 16, scope: !82)
!516 = !DILocation(line: 245, column: 12, scope: !82)
!517 = !DILocation(line: 245, column: 9, scope: !82, atomGroup: 170, atomRank: 2)
!518 = !DILocation(line: 246, column: 8, scope: !82)
!519 = !DILocation(line: 246, column: 16, scope: !82)
!520 = !DILocation(line: 246, column: 12, scope: !82)
!521 = !DILocation(line: 246, column: 26, scope: !82)
!522 = !DILocation(line: 246, column: 24, scope: !82)
!523 = !DILocation(line: 246, column: 21, scope: !82, atomGroup: 171, atomRank: 2)
!524 = !DILocation(line: 247, column: 9, scope: !82, atomGroup: 172, atomRank: 2)
!525 = !DILocation(line: 0, scope: !175)
!526 = !DILocation(line: 248, column: 64, scope: !175, atomGroup: 174, atomRank: 2)
!527 = !DILocation(line: 249, column: 9, scope: !82)
!528 = !DILocation(line: 249, column: 4, scope: !82, atomGroup: 175, atomRank: 2)
!529 = !DILocation(line: 250, column: 12, scope: !178, atomGroup: 176, atomRank: 2)
!530 = !DILocation(line: 250, column: 12, scope: !178, atomGroup: 176, atomRank: 1)
!531 = !DILocation(line: 250, column: 34, scope: !178)
!532 = !DILocation(line: 250, column: 21, scope: !178, atomGroup: 177, atomRank: 3)
!533 = !DILocation(line: 250, column: 21, scope: !178, atomGroup: 177, atomRank: 2)
!534 = !DILocation(line: 250, column: 17, scope: !178)
!535 = !DILocation(line: 251, column: 50, scope: !177, atomGroup: 178, atomRank: 1)
!536 = !DILocation(line: 0, scope: !177)
!537 = !DILocation(line: 0, scope: !178)
!538 = !DILocation(line: 252, column: 10, scope: !82, atomGroup: 180, atomRank: 2)
!539 = !DILocation(line: 252, column: 2, scope: !82, atomGroup: 180, atomRank: 1)
!540 = !DILocation(line: 253, column: 1, scope: !82, atomGroup: 181, atomRank: 1)
!541 = !DISubprogram(name: "__ieee754_sqrtf", scope: !117, file: !117, line: 196, type: !542, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!542 = !DISubroutineType(types: !543)
!543 = !{!8, !8}
!544 = !DISubprogram(name: "Port_fabsf", scope: !545, file: !545, line: 14, type: !542, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!545 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!546 = !DISubprogram(name: "Port_scalbnf", scope: !13, file: !13, line: 250, type: !547, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!547 = !DISubroutineType(types: !548)
!548 = !{!9}
