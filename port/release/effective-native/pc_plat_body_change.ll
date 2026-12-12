; ModuleID = '/src/port/src/plat_body_change.c'
source_filename = "/src/port/src/plat_body_change.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x %struct.BtlMember] }
%struct.BtlMember = type { i32, i32, i32, [7 x i32], [4 x i32], i32, i32, %struct.BtlMemberGauge, [44 x i8] }
%struct.BtlMemberGauge = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@bc = internal global %struct.anon zeroinitializer, align 4, !dbg !0
@deniedValid = internal global [16 x i32] zeroinitializer, align 16, !dbg !75
@denied = internal unnamed_addr global [16 x %struct.BtlMember] zeroinitializer, align 16, !dbg !67
@deniedSlot = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !72
@.str = private unnamed_addr constant [68 x i8] c"bt3: body change captured actual pair %d/%d bodies %d:%d <-> %d:%d\0A\00", align 1, !dbg !55
@.str.1 = private unnamed_addr constant [97 x i8] c"bt3: body change committed actual pair %d/%d; controllers/teams retained, body gauges preserved\0A\00", align 1, !dbg !62
@probe.frames = internal unnamed_addr global i32 0, align 4, !dbg !77
@probe.started = internal unnamed_addr global i1 false, align 4, !dbg !118
@.str.2 = private unnamed_addr constant [22 x i8] c"BT3_BODY_CHANGE_PROBE\00", align 1, !dbg !92
@.str.3 = private unnamed_addr constant [66 x i8] c"bt3: owned body change probe requested native ultimate action %x\0A\00", align 1, !dbg !97

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_BodyChangeReset() local_unnamed_addr #0 !dbg !127 {
  %1 = tail call ptr @memset(ptr noundef nonnull @bc, i32 noundef 0, i64 noundef 364) #10, !dbg !128
  %2 = tail call ptr @memset(ptr noundef nonnull @deniedValid, i32 noundef 0, i64 noundef 64) #10, !dbg !129
  ret void, !dbg !130
}

; Function Attrs: noimplicitfloat
declare !dbg !131 dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_BodyChangeForm(ptr noundef captures(address_is_null) %0) local_unnamed_addr #0 !dbg !138 {
    #dbg_value(ptr %0, !142, !DIExpression(), !158)
  %2 = tail call i32 @BtlChar_GetCount() #10, !dbg !159
    #dbg_value(i32 %2, !146, !DIExpression(), !158)
  %3 = tail call i32 @Port_NetActive() #10, !dbg !160
  %4 = icmp eq i32 %3, 0, !dbg !162
  br i1 %4, label %5, label %184, !dbg !163

5:                                                ; preds = %1
  %6 = tail call i32 @BattleReplay_IsActive() #10, !dbg !164
  %7 = icmp eq i32 %6, 0, !dbg !165
  %8 = icmp ne ptr %0, null
  %9 = and i1 %8, %7, !dbg !166
  br i1 %9, label %10, label %184, !dbg !166

10:                                               ; preds = %5
    #dbg_value(ptr %0, !167, !DIExpression(), !173)
    #dbg_value(i32 3728, !172, !DIExpression(), !173)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3728, !dbg !175
  %12 = load i32, ptr %11, align 4, !dbg !176
  %13 = icmp eq i32 %12, 640, !dbg !177
  br i1 %13, label %14, label %184, !dbg !178

14:                                               ; preds = %10
    #dbg_value(ptr %0, !167, !DIExpression(), !179)
    #dbg_value(i32 0, !172, !DIExpression(), !179)
  %15 = load i32, ptr %0, align 4, !dbg !181
    #dbg_value(i32 %15, !143, !DIExpression(), !158)
  %16 = icmp slt i32 %15, 0, !dbg !182
  br i1 %16, label %184, label %17, !dbg !184

17:                                               ; preds = %14
  %18 = icmp sge i32 %15, %2, !dbg !185
  %19 = icmp samesign ugt i32 %15, 15
  %20 = or i1 %18, %19, !dbg !186
  br i1 %20, label %184, label %21, !dbg !186

21:                                               ; preds = %17
    #dbg_value(ptr %0, !187, !DIExpression(), !194)
    #dbg_value(ptr %0, !167, !DIExpression(), !196)
    #dbg_value(i32 2452, !172, !DIExpression(), !196)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !198
  %23 = load i32, ptr %22, align 4, !dbg !199
    #dbg_value(i32 %23, !192, !DIExpression(), !194)
    #dbg_value(ptr %0, !167, !DIExpression(), !200)
    #dbg_value(i32 2456, !172, !DIExpression(), !200)
    #dbg_value(i32 poison, !193, !DIExpression(), !194)
  %24 = icmp sgt i32 %23, -1, !dbg !202
  br i1 %24, label %25, label %184, !dbg !203

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 2456, !dbg !204
  %27 = load i32, ptr %26, align 4, !dbg !205
    #dbg_value(i32 %27, !193, !DIExpression(), !194)
  %28 = icmp slt i32 %23, %27, !dbg !206
  %29 = icmp slt i32 %27, 6
  %30 = and i1 %28, %29, !dbg !207
  br i1 %30, label %31, label %184, !dbg !207

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !208
  %33 = zext nneg i32 %23 to i64, !dbg !209
  %34 = mul nuw nsw i64 %33, 164, !dbg !210
  %35 = getelementptr inbounds nuw i8, ptr %32, i64 %34, !dbg !211
    #dbg_value(ptr %35, !149, !DIExpression(), !158)
  %36 = load i32, ptr %35, align 4, !dbg !212
  %37 = icmp eq i32 %36, 86, !dbg !213
  br i1 %37, label %38, label %184, !dbg !214

38:                                               ; preds = %31
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 28), align 4, !dbg !215
  %40 = icmp eq i32 %39, 0, !dbg !216
  br i1 %40, label %41, label %72, !dbg !217

41:                                               ; preds = %38
  %42 = tail call i32 @llvm.umin.i32(i32 %2, i32 16), !dbg !218
    #dbg_value(i32 0, !145, !DIExpression(), !158)
  br label %43, !dbg !218

43:                                               ; preds = %41, %68
  %44 = phi i32 [ %69, %68 ], [ 0, %41 ]
    #dbg_value(i32 %44, !145, !DIExpression(), !158)
  %45 = tail call ptr @BtlChar_Get(i32 noundef %44) #10, !dbg !219
    #dbg_value(ptr %45, !151, !DIExpression(), !220)
  %46 = icmp eq ptr %45, null, !dbg !221
  br i1 %46, label %68, label %47, !dbg !222

47:                                               ; preds = %43
    #dbg_value(ptr %45, !187, !DIExpression(), !223)
    #dbg_value(ptr %45, !167, !DIExpression(), !225)
    #dbg_value(i32 2452, !172, !DIExpression(), !225)
  %48 = getelementptr inbounds nuw i8, ptr %45, i64 2452, !dbg !227
  %49 = load i32, ptr %48, align 4, !dbg !228
    #dbg_value(i32 %49, !192, !DIExpression(), !223)
    #dbg_value(ptr %45, !167, !DIExpression(), !229)
    #dbg_value(i32 2456, !172, !DIExpression(), !229)
    #dbg_value(i32 poison, !193, !DIExpression(), !223)
  %50 = icmp sgt i32 %49, -1, !dbg !231
  br i1 %50, label %51, label %68, !dbg !232

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr %45, i64 2456, !dbg !233
  %53 = load i32, ptr %52, align 4, !dbg !234
    #dbg_value(i32 %53, !193, !DIExpression(), !223)
  %54 = icmp slt i32 %49, %53, !dbg !235
  %55 = icmp slt i32 %53, 6
  %56 = and i1 %54, %55, !dbg !236
  br i1 %56, label %57, label %68, !dbg !236

57:                                               ; preds = %51
  %58 = getelementptr inbounds nuw i8, ptr %45, i64 2468, !dbg !237
  %59 = zext nneg i32 %49 to i64, !dbg !238
  %60 = mul nuw nsw i64 %59, 164, !dbg !239
  %61 = getelementptr inbounds nuw i8, ptr %58, i64 %60, !dbg !240
    #dbg_value(ptr %61, !157, !DIExpression(), !220)
  %62 = load i32, ptr %61, align 4, !dbg !241
  %63 = icmp eq i32 %62, 86, !dbg !243
  br i1 %63, label %64, label %68, !dbg !244

64:                                               ; preds = %57
  %65 = shl nuw nsw i32 1, %44, !dbg !245
  %66 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 32), align 4, !dbg !246
  %67 = or i32 %66, %65, !dbg !247
  store i32 %67, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 32), align 4, !dbg !248
  br label %68, !dbg !249

68:                                               ; preds = %47, %51, %43, %64, %57
  %69 = add nuw nsw i32 %44, 1, !dbg !250
    #dbg_value(i32 %69, !145, !DIExpression(), !158)
  %70 = icmp eq i32 %69, %42, !dbg !251
  br i1 %70, label %71, label %43, !dbg !252, !llvm.loop !253

71:                                               ; preds = %68
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 28), align 4, !dbg !255
  br label %72, !dbg !256

72:                                               ; preds = %71, %38
  %73 = zext nneg i32 %15 to i64, !dbg !257
  %74 = getelementptr inbounds nuw %struct.BtlMember, ptr @denied, i64 %73, !dbg !257
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) %74, ptr noundef nonnull align 4 dereferenceable(164) %35, i64 164, i1 false), !dbg !258
    #dbg_value(ptr %0, !167, !DIExpression(), !259)
    #dbg_value(i32 2452, !172, !DIExpression(), !259)
  %75 = load i32, ptr %22, align 4, !dbg !261
  %76 = getelementptr inbounds nuw i32, ptr @deniedSlot, i64 %73, !dbg !262
  store i32 %75, ptr %76, align 4, !dbg !263
  %77 = getelementptr inbounds nuw i32, ptr @deniedValid, i64 %73, !dbg !264
  store i32 1, ptr %77, align 4, !dbg !265
  tail call fastcc void @form(ptr noundef %0, ptr noundef nonnull %35) #11, !dbg !266
    #dbg_value(ptr %0, !167, !DIExpression(), !267)
    #dbg_value(i32 3736, !172, !DIExpression(), !267)
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 3736, !dbg !269
  %79 = load i32, ptr %78, align 4, !dbg !270
    #dbg_value(i32 %79, !144, !DIExpression(), !158)
    #dbg_value(ptr %0, !167, !DIExpression(), !271)
    #dbg_value(i32 2376, !172, !DIExpression(), !271)
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !273
  %81 = load i32, ptr %80, align 4, !dbg !274
    #dbg_value(i32 %81, !147, !DIExpression(), !158)
  %82 = load i32, ptr @bc, align 4, !dbg !275
  %83 = icmp eq i32 %82, 0, !dbg !277
  br i1 %83, label %84, label %184, !dbg !278

84:                                               ; preds = %72
  %85 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 32), align 4, !dbg !279
  %86 = shl nuw nsw i32 1, %15, !dbg !280
  %87 = and i32 %85, %86, !dbg !281
  %88 = icmp eq i32 %87, 0, !dbg !282
  br i1 %88, label %184, label %89, !dbg !283

89:                                               ; preds = %84
    #dbg_value(ptr %0, !167, !DIExpression(), !284)
    #dbg_value(i32 3732, !172, !DIExpression(), !284)
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 3732, !dbg !286
  %91 = load i32, ptr %90, align 4, !dbg !287
  %92 = icmp ne i32 %91, %15, !dbg !288
  %93 = add i32 %81, -304, !dbg !289
  %94 = icmp ult i32 %93, -3, !dbg !289
  %95 = select i1 %92, i1 true, i1 %94, !dbg !289
  %96 = icmp slt i32 %79, 0
  %97 = select i1 %95, i1 true, i1 %96, !dbg !289
  br i1 %97, label %184, label %98, !dbg !289

98:                                               ; preds = %89
  %99 = icmp sge i32 %79, %2, !dbg !290
  %100 = icmp samesign ugt i32 %79, 15
  %101 = or i1 %99, %100, !dbg !291
  br i1 %101, label %184, label %102, !dbg !291

102:                                              ; preds = %98
  %103 = tail call i32 @Port_IsEnemy(i32 noundef %15, i32 noundef %79) #10, !dbg !292
  %104 = icmp eq i32 %103, 0, !dbg !293
  br i1 %104, label %184, label %105, !dbg !294

105:                                              ; preds = %102
  %106 = tail call ptr @BtlChar_Get(i32 noundef %79) #10, !dbg !295
    #dbg_value(ptr %106, !148, !DIExpression(), !158)
  %107 = icmp eq ptr %106, null, !dbg !296
  br i1 %107, label %184, label %108, !dbg !297

108:                                              ; preds = %105
    #dbg_value(ptr %106, !187, !DIExpression(), !298)
    #dbg_value(ptr %106, !167, !DIExpression(), !300)
    #dbg_value(i32 2452, !172, !DIExpression(), !300)
  %109 = getelementptr inbounds nuw i8, ptr %106, i64 2452, !dbg !302
  %110 = load i32, ptr %109, align 4, !dbg !303
    #dbg_value(i32 %110, !192, !DIExpression(), !298)
    #dbg_value(ptr %106, !167, !DIExpression(), !304)
    #dbg_value(i32 2456, !172, !DIExpression(), !304)
    #dbg_value(i32 poison, !193, !DIExpression(), !298)
  %111 = icmp sgt i32 %110, -1, !dbg !306
  br i1 %111, label %112, label %184, !dbg !307

112:                                              ; preds = %108
  %113 = getelementptr inbounds nuw i8, ptr %106, i64 2456, !dbg !308
  %114 = load i32, ptr %113, align 4, !dbg !309
    #dbg_value(i32 %114, !193, !DIExpression(), !298)
  %115 = icmp slt i32 %110, %114, !dbg !310
  %116 = icmp slt i32 %114, 6
  %117 = and i1 %115, %116, !dbg !311
  br i1 %117, label %118, label %184, !dbg !311

118:                                              ; preds = %112
  %119 = getelementptr inbounds nuw i8, ptr %106, i64 2468, !dbg !312
  %120 = zext nneg i32 %110 to i64, !dbg !313
  %121 = mul nuw nsw i64 %120, 164, !dbg !314
  %122 = getelementptr inbounds nuw i8, ptr %119, i64 %121, !dbg !315
    #dbg_value(ptr %122, !150, !DIExpression(), !158)
  %123 = getelementptr inbounds nuw i8, ptr %35, i64 8, !dbg !316
  %124 = load i32, ptr %123, align 4, !dbg !316
  %125 = icmp eq i32 %124, 0, !dbg !318
  br i1 %125, label %184, label %126, !dbg !319

126:                                              ; preds = %118
  %127 = getelementptr inbounds nuw i8, ptr %122, i64 8, !dbg !320
  %128 = load i32, ptr %127, align 4, !dbg !320
  %129 = icmp eq i32 %128, 0, !dbg !321
  br i1 %129, label %184, label %130, !dbg !322

130:                                              ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr %35, i64 64, !dbg !323
  %132 = load i32, ptr %131, align 4, !dbg !324
  %133 = icmp slt i32 %132, 1, !dbg !325
  br i1 %133, label %184, label %134, !dbg !326

134:                                              ; preds = %130
  %135 = getelementptr inbounds nuw i8, ptr %122, i64 64, !dbg !327
  %136 = load i32, ptr %135, align 4, !dbg !328
  %137 = icmp slt i32 %136, 1, !dbg !329
  br i1 %137, label %184, label %138, !dbg !330

138:                                              ; preds = %134
  %139 = getelementptr inbounds nuw i8, ptr %35, i64 68, !dbg !331
  %140 = load i32, ptr %139, align 4, !dbg !331
  %141 = icmp slt i32 %140, 1, !dbg !332
  br i1 %141, label %184, label %142, !dbg !333

142:                                              ; preds = %138
  %143 = getelementptr inbounds nuw i8, ptr %122, i64 68, !dbg !334
  %144 = load i32, ptr %143, align 4, !dbg !334
  %145 = icmp slt i32 %144, 1, !dbg !335
  %146 = icmp samesign ugt i32 %132, %140
  %147 = or i1 %146, %145, !dbg !336
  %148 = icmp sgt i32 %136, %144
  %149 = or i1 %148, %147, !dbg !336
  br i1 %149, label %184, label %150, !dbg !336

150:                                              ; preds = %142
    #dbg_value(ptr %106, !167, !DIExpression(), !337)
    #dbg_value(i32 3728, !172, !DIExpression(), !337)
  %151 = getelementptr inbounds nuw i8, ptr %106, i64 3728, !dbg !340
  %152 = load i32, ptr %151, align 4, !dbg !341
  %153 = icmp eq i32 %152, 640, !dbg !342
  br i1 %153, label %154, label %184, !dbg !343

154:                                              ; preds = %150
    #dbg_value(ptr %106, !167, !DIExpression(), !344)
    #dbg_value(i32 3732, !172, !DIExpression(), !344)
  %155 = getelementptr inbounds nuw i8, ptr %106, i64 3732, !dbg !346
  %156 = load i32, ptr %155, align 4, !dbg !347
  %157 = icmp eq i32 %156, %15, !dbg !348
  br i1 %157, label %158, label %184, !dbg !349

158:                                              ; preds = %154
    #dbg_value(ptr %106, !167, !DIExpression(), !350)
    #dbg_value(i32 3736, !172, !DIExpression(), !350)
  %159 = getelementptr inbounds nuw i8, ptr %106, i64 3736, !dbg !352
  %160 = load i32, ptr %159, align 4, !dbg !353
  %161 = icmp eq i32 %160, %79, !dbg !354
  br i1 %161, label %162, label %184, !dbg !355

162:                                              ; preds = %158
    #dbg_value(ptr %106, !167, !DIExpression(), !356)
    #dbg_value(i32 2376, !172, !DIExpression(), !356)
  %163 = getelementptr inbounds nuw i8, ptr %106, i64 2376, !dbg !358
  %164 = load i32, ptr %163, align 4, !dbg !359
    #dbg_value(ptr %106, !167, !DIExpression(), !360)
    #dbg_value(i32 2376, !172, !DIExpression(), !360)
  %165 = add i32 %164, -316, !dbg !362
  %166 = icmp ult i32 %165, -3, !dbg !362
  br i1 %166, label %184, label %167, !dbg !362

167:                                              ; preds = %162
  %168 = getelementptr inbounds nuw i8, ptr %35, i64 116, !dbg !363
  %169 = load i32, ptr %168, align 4, !dbg !363
  %170 = icmp eq i32 %169, 0, !dbg !365
  br i1 %170, label %171, label %184, !dbg !366

171:                                              ; preds = %167
  %172 = getelementptr inbounds nuw i8, ptr %122, i64 116, !dbg !367
  %173 = load i32, ptr %172, align 4, !dbg !367
  %174 = icmp eq i32 %173, 0, !dbg !368
  br i1 %174, label %175, label %184, !dbg !369

175:                                              ; preds = %171
  store i32 1, ptr @bc, align 4, !dbg !370
  store i32 %15, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 4), align 4, !dbg !371
  store i32 %79, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 8), align 4, !dbg !372
    #dbg_value(ptr %0, !167, !DIExpression(), !373)
    #dbg_value(i32 2452, !172, !DIExpression(), !373)
  %176 = load i32, ptr %22, align 4, !dbg !375
  store i32 %176, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 12), align 4, !dbg !376
    #dbg_value(ptr %106, !167, !DIExpression(), !377)
    #dbg_value(i32 2452, !172, !DIExpression(), !377)
  store i32 %110, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 16), align 4, !dbg !379
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) getelementptr inbounds nuw (i8, ptr @bc, i64 36), ptr noundef nonnull align 4 dereferenceable(164) %35, i64 164, i1 false), !dbg !380
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) getelementptr inbounds nuw (i8, ptr @bc, i64 200), ptr noundef nonnull align 4 dereferenceable(164) %122, i64 164, i1 false), !dbg !381
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 24), align 4, !dbg !382
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 20), align 4, !dbg !383
  store i32 0, ptr %77, align 4, !dbg !384
  tail call fastcc void @form(ptr noundef %0, ptr noundef nonnull %122) #11, !dbg !385
  %177 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !386
  %178 = load i32, ptr %35, align 4, !dbg !387
  %179 = getelementptr inbounds nuw i8, ptr %35, i64 4, !dbg !388
  %180 = load i32, ptr %179, align 4, !dbg !388
  %181 = load i32, ptr %122, align 4, !dbg !389
  %182 = getelementptr inbounds nuw i8, ptr %122, i64 4, !dbg !390
  %183 = load i32, ptr %182, align 4, !dbg !390
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %177, ptr noundef @.str, i32 noundef %15, i32 noundef %79, i32 noundef %178, i32 noundef %180, i32 noundef %181, i32 noundef %183) #11, !dbg !391
  br label %184, !dbg !392

184:                                              ; preds = %108, %112, %105, %21, %25, %167, %171, %150, %154, %158, %162, %118, %126, %130, %134, %138, %142, %72, %84, %89, %98, %102, %14, %17, %31, %1, %5, %10, %175
  %185 = phi i32 [ 1, %175 ], [ 0, %1 ], [ 0, %14 ], [ 1, %72 ], [ 0, %21 ], [ 1, %150 ], [ 0, %10 ], [ 0, %5 ], [ 0, %31 ], [ 1, %167 ], [ 0, %17 ], [ 1, %102 ], [ 1, %98 ], [ 1, %89 ], [ 1, %84 ], [ 1, %142 ], [ 1, %138 ], [ 1, %134 ], [ 1, %130 ], [ 1, %126 ], [ 1, %118 ], [ 1, %108 ], [ 1, %162 ], [ 1, %158 ], [ 1, %154 ], [ 1, %171 ], [ 0, %25 ], [ 1, %105 ], [ 1, %112 ], !dbg !158
  ret i32 %185, !dbg !393
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !394 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !397 dso_local i32 @Port_NetActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !398 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !399 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define internal fastcc void @form(ptr noundef nonnull writeonly captures(none) initializes((4812, 4860)) %0, ptr noundef readonly captures(none) %1) unnamed_addr #4 !dbg !402 {
    #dbg_value(ptr %0, !408, !DIExpression(), !412)
    #dbg_value(ptr %1, !409, !DIExpression(), !412)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4812, !dbg !413
    #dbg_value(ptr %3, !410, !DIExpression(), !412)
    #dbg_value(i32 0, !411, !DIExpression(), !412)
    #dbg_value(i64 0, !411, !DIExpression(), !412)
  store i32 -1, ptr %3, align 4, !dbg !414
    #dbg_value(i64 1, !411, !DIExpression(), !412)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !417
  store i32 -1, ptr %4, align 4, !dbg !418
    #dbg_value(i64 2, !411, !DIExpression(), !412)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !417
  store i32 -1, ptr %5, align 4, !dbg !419
    #dbg_value(i64 3, !411, !DIExpression(), !412)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !417
  store i32 -1, ptr %6, align 4, !dbg !420
    #dbg_value(i64 4, !411, !DIExpression(), !412)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4828, !dbg !417
  store i32 -1, ptr %7, align 4, !dbg !421
    #dbg_value(i64 5, !411, !DIExpression(), !412)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !417
  store i32 -1, ptr %8, align 4, !dbg !422
    #dbg_value(i64 6, !411, !DIExpression(), !412)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !417
  store i32 -1, ptr %9, align 4, !dbg !423
    #dbg_value(i64 7, !411, !DIExpression(), !412)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !417
  store i32 -1, ptr %10, align 4, !dbg !424
    #dbg_value(i64 8, !411, !DIExpression(), !412)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !417
  store i32 -1, ptr %11, align 4, !dbg !425
    #dbg_value(i64 9, !411, !DIExpression(), !412)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4848, !dbg !417
  store i32 -1, ptr %12, align 4, !dbg !426
    #dbg_value(i64 10, !411, !DIExpression(), !412)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4852, !dbg !417
  store i32 -1, ptr %13, align 4, !dbg !427
    #dbg_value(i64 11, !411, !DIExpression(), !412)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4856, !dbg !417
  store i32 -1, ptr %14, align 4, !dbg !428
    #dbg_value(i64 12, !411, !DIExpression(), !412)
  %15 = load i32, ptr %1, align 4, !dbg !429
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !430
  store i32 %15, ptr %16, align 4, !dbg !431
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !432
  %18 = load i32, ptr %17, align 4, !dbg !433
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !434
  store i32 %18, ptr %19, align 4, !dbg !435
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4828, !dbg !436
  store i32 0, ptr %20, align 4, !dbg !437
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !438
  store i32 0, ptr %21, align 4, !dbg !439
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !440
  %23 = load i32, ptr %22, align 4, !dbg !441
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !442
  store i32 %23, ptr %24, align 4, !dbg !443
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4852, !dbg !444
  store i32 0, ptr %25, align 4, !dbg !445
  ret void, !dbg !446
}

; Function Attrs: noimplicitfloat
declare !dbg !447 dso_local i32 @Port_IsEnemy(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #5 !dbg !450 {
  %3 = alloca ptr, align 8, !DIAssignID !475
    #dbg_assign(i1 poison, !473, !DIExpression(), !475, ptr %3, !DIExpression(), !476)
    #dbg_value(ptr %0, !470, !DIExpression(), !476)
    #dbg_value(ptr %1, !471, !DIExpression(), !476)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !477
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !478
  %4 = load ptr, ptr %3, align 8, !dbg !479
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #10, !dbg !480
    #dbg_value(i32 %5, !472, !DIExpression(), !476)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !481
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !482
  ret void, !dbg !483
}

; Function Attrs: noimplicitfloat
declare !dbg !484 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_BodyChangeQueue(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !487 {
    #dbg_value(i32 %0, !491, !DIExpression(), !494)
    #dbg_value(i32 %1, !492, !DIExpression(), !494)
  %3 = tail call ptr @getenv(ptr noundef nonnull @.str.2) #10, !dbg !495
  %4 = icmp eq ptr %3, null, !dbg !498
  %5 = load i1, ptr @probe.started, align 4
  %6 = select i1 %4, i1 true, i1 %5, !dbg !499
  br i1 %6, label %51, label %7, !dbg !499

7:                                                ; preds = %2
  %8 = tail call i32 @BtlSeq_GetState() #10, !dbg !500
  %9 = icmp eq i32 %8, 3, !dbg !501
  br i1 %9, label %10, label %51, !dbg !502

10:                                               ; preds = %7
  %11 = tail call ptr @BtlChar_Get(i32 noundef 0) #10, !dbg !503
    #dbg_value(ptr %11, !83, !DIExpression(), !504)
  %12 = tail call ptr @BtlChar_Get(i32 noundef 1) #10, !dbg !505
    #dbg_value(ptr %12, !84, !DIExpression(), !504)
  %13 = icmp eq ptr %11, null, !dbg !506
  br i1 %13, label %51, label %14, !dbg !507

14:                                               ; preds = %10
    #dbg_value(ptr %11, !187, !DIExpression(), !508)
    #dbg_value(ptr %11, !167, !DIExpression(), !510)
    #dbg_value(i32 2452, !172, !DIExpression(), !510)
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 2452, !dbg !512
  %16 = load i32, ptr %15, align 4, !dbg !513
    #dbg_value(i32 %16, !192, !DIExpression(), !508)
    #dbg_value(ptr %11, !167, !DIExpression(), !514)
    #dbg_value(i32 2456, !172, !DIExpression(), !514)
    #dbg_value(i32 poison, !193, !DIExpression(), !508)
  %17 = icmp sgt i32 %16, -1, !dbg !516
  br i1 %17, label %18, label %51, !dbg !517

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr %11, i64 2456, !dbg !518
  %20 = load i32, ptr %19, align 4, !dbg !519
    #dbg_value(i32 %20, !193, !DIExpression(), !508)
  %21 = icmp slt i32 %16, %20, !dbg !520
  %22 = icmp slt i32 %20, 6
  %23 = and i1 %21, %22, !dbg !521
  br i1 %23, label %24, label %51, !dbg !521

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 2468, !dbg !522
  %26 = zext nneg i32 %16 to i64, !dbg !523
  %27 = mul nuw nsw i64 %26, 164, !dbg !524
  %28 = getelementptr inbounds nuw i8, ptr %25, i64 %27, !dbg !525
    #dbg_value(ptr %28, !85, !DIExpression(), !504)
  %29 = load i32, ptr %28, align 4, !dbg !526
  %30 = icmp eq i32 %29, 86, !dbg !528
  %31 = icmp ne ptr %12, null
  %32 = select i1 %30, i1 %31, i1 false, !dbg !529
  br i1 %32, label %33, label %51, !dbg !529

33:                                               ; preds = %24
    #dbg_value(ptr %11, !167, !DIExpression(), !530)
    #dbg_value(i32 2376, !172, !DIExpression(), !530)
  %34 = getelementptr inbounds nuw i8, ptr %11, i64 2376, !dbg !532
  %35 = load i32, ptr %34, align 4, !dbg !533
  %36 = icmp sgt i32 %35, 55, !dbg !534
  br i1 %36, label %51, label %37, !dbg !535

37:                                               ; preds = %33
    #dbg_value(ptr %12, !167, !DIExpression(), !536)
    #dbg_value(i32 2376, !172, !DIExpression(), !536)
  %38 = getelementptr inbounds nuw i8, ptr %12, i64 2376, !dbg !538
  %39 = load i32, ptr %38, align 4, !dbg !539
  %40 = icmp sgt i32 %39, 55, !dbg !540
  br i1 %40, label %51, label %41, !dbg !541

41:                                               ; preds = %37
  %42 = load i32, ptr @probe.frames, align 4, !dbg !542
  %43 = add nsw i32 %42, 1, !dbg !544
  store i32 %43, ptr @probe.frames, align 4, !dbg !545
  %44 = icmp slt i32 %42, 59, !dbg !546
  br i1 %44, label %51, label %45, !dbg !547

45:                                               ; preds = %41
  %46 = tail call i32 @BtlCtrl_UseTechnique(i32 noundef 0, i32 noundef 4) #10, !dbg !548
  %47 = icmp eq i32 %46, 0, !dbg !549
  br i1 %47, label %51, label %48, !dbg !550

48:                                               ; preds = %45
  %49 = tail call i32 @BtlAct_GetTechniqueAction(ptr noundef nonnull %11, i32 noundef 4) #10, !dbg !551
    #dbg_value(i32 %49, !89, !DIExpression(), !552)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %11, i32 noundef 286) #10, !dbg !553
    #dbg_value(i32 288, !86, !DIExpression(), !552)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %11, i32 noundef 288) #10, !dbg !554
    #dbg_value(i32 289, !86, !DIExpression(), !552)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %11, i32 noundef 289) #10, !dbg !554
    #dbg_value(i32 290, !86, !DIExpression(), !552)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %11, i32 noundef 290) #10, !dbg !554
    #dbg_value(i32 291, !86, !DIExpression(), !552)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %11, i32 noundef 291) #10, !dbg !554
    #dbg_value(i32 292, !86, !DIExpression(), !552)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %11, i32 noundef 292) #10, !dbg !554
    #dbg_value(i32 293, !86, !DIExpression(), !552)
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %11, i32 noundef 0, i32 noundef 261) #10, !dbg !557
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %11, i32 noundef 1, i32 noundef %49) #10, !dbg !558
  tail call void @BtlAct_Request(ptr noundef nonnull %11, i32 noundef 261) #10, !dbg !559
  store i1 true, ptr @probe.started, align 4, !dbg !560
  %50 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !561
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %50, ptr noundef @.str.3, i32 noundef %49) #11, !dbg !562
  br label %51, !dbg !563

51:                                               ; preds = %2, %7, %10, %14, %18, %24, %33, %37, %41, %45, %48
  %52 = load i32, ptr @bc, align 4, !dbg !564
  %53 = icmp eq i32 %52, 0, !dbg !566
  br i1 %53, label %86, label %54, !dbg !567

54:                                               ; preds = %51
  %55 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 24), align 4, !dbg !568
  %56 = icmp eq i32 %55, 0, !dbg !570
  br i1 %56, label %57, label %80, !dbg !571

57:                                               ; preds = %54
  %58 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 20), align 4, !dbg !572
  %59 = and i32 %58, 1, !dbg !573
  %60 = icmp eq i32 %59, 0, !dbg !574
  br i1 %60, label %86, label %61, !dbg !575

61:                                               ; preds = %57
  %62 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 4), align 4, !dbg !576
  %63 = icmp eq i32 %0, %62, !dbg !577
  %64 = icmp eq i32 %1, 5
  %65 = and i1 %64, %63, !dbg !578
  br i1 %65, label %66, label %86, !dbg !578

66:                                               ; preds = %61
  %67 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 8), align 4, !dbg !579
  %68 = tail call ptr @BtlChar_Get(i32 noundef %67) #10, !dbg !581
    #dbg_value(ptr %68, !493, !DIExpression(), !494)
  %69 = icmp eq ptr %68, null, !dbg !582
  br i1 %69, label %86, label %70, !dbg !584

70:                                               ; preds = %66
    #dbg_value(ptr %68, !167, !DIExpression(), !585)
    #dbg_value(i32 2452, !172, !DIExpression(), !585)
  %71 = getelementptr inbounds nuw i8, ptr %68, i64 2452, !dbg !587
  %72 = load i32, ptr %71, align 4, !dbg !588
  %73 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 16), align 4, !dbg !589
  %74 = icmp eq i32 %72, %73, !dbg !590
  br i1 %74, label %75, label %86, !dbg !591

75:                                               ; preds = %70
  tail call fastcc void @form(ptr noundef %68, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @bc, i64 36)) #11, !dbg !592
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 24), align 4, !dbg !593
  %76 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 8), align 4, !dbg !594
  %77 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 36), align 4, !dbg !595
  %78 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 40), align 4, !dbg !596
  %79 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 132), align 4, !dbg !597
  tail call void @BtlChange_RequestChara(i32 noundef %76, i32 noundef %77, i32 noundef %78, i32 noundef %79, i32 noundef -1, i32 noundef -1, i32 noundef -1) #10, !dbg !598
  br label %86, !dbg !599

80:                                               ; preds = %54
  %81 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 8), align 4, !dbg !601
  %82 = icmp eq i32 %0, %81, !dbg !602
  %83 = icmp eq i32 %1, 3
  %84 = and i1 %83, %82, !dbg !603
  br i1 %84, label %85, label %86, !dbg !603

85:                                               ; preds = %80
  tail call void @BtlChange_SetReady(i32 noundef %0) #10, !dbg !604
  br label %86, !dbg !604

86:                                               ; preds = %75, %57, %61, %80, %85, %66, %70, %51
  ret void, !dbg !605
}

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local void @BtlChange_RequestChara(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !609 dso_local void @BtlChange_SetReady(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_BodyChangeBeforeLoaded(ptr noundef captures(none) %0) local_unnamed_addr #6 !dbg !612 {
    #dbg_value(ptr %0, !616, !DIExpression(), !619)
    #dbg_value(ptr %0, !167, !DIExpression(), !620)
    #dbg_value(i32 0, !172, !DIExpression(), !620)
  %2 = load i32, ptr %0, align 4, !dbg !622
    #dbg_value(i32 %2, !617, !DIExpression(), !619)
  %3 = load i32, ptr @bc, align 4, !dbg !623
  %4 = icmp eq i32 %3, 0, !dbg !625
  br i1 %4, label %36, label %5, !dbg !626

5:                                                ; preds = %1
    #dbg_value(ptr %0, !187, !DIExpression(), !627)
    #dbg_value(ptr %0, !167, !DIExpression(), !629)
    #dbg_value(i32 2452, !172, !DIExpression(), !629)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !631
  %7 = load i32, ptr %6, align 4, !dbg !632
    #dbg_value(i32 %7, !192, !DIExpression(), !627)
    #dbg_value(ptr %0, !167, !DIExpression(), !633)
    #dbg_value(i32 2456, !172, !DIExpression(), !633)
    #dbg_value(i32 poison, !193, !DIExpression(), !627)
  %8 = icmp sgt i32 %7, -1, !dbg !635
  br i1 %8, label %9, label %36, !dbg !636

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 2456, !dbg !637
  %11 = load i32, ptr %10, align 4, !dbg !638
    #dbg_value(i32 %11, !193, !DIExpression(), !627)
  %12 = icmp slt i32 %7, %11, !dbg !639
  %13 = icmp slt i32 %11, 6
  %14 = and i1 %12, %13, !dbg !640
  br i1 %14, label %15, label %36, !dbg !640

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !641
  %17 = zext nneg i32 %7 to i64, !dbg !642
  %18 = mul nuw nsw i64 %17, 164, !dbg !643
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 %18, !dbg !644
    #dbg_value(ptr %19, !618, !DIExpression(), !619)
  %20 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 4), align 4, !dbg !645
  %21 = icmp eq i32 %2, %20, !dbg !647
    #dbg_value(ptr %0, !167, !DIExpression(), !648)
    #dbg_value(i32 2452, !172, !DIExpression(), !648)
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 12), align 4
  %23 = icmp eq i32 %7, %22
  %24 = select i1 %21, i1 %23, i1 false, !dbg !650
  br i1 %24, label %25, label %26, !dbg !650

25:                                               ; preds = %15
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) %19, ptr noundef nonnull align 4 dereferenceable(164) getelementptr inbounds nuw (i8, ptr @bc, i64 200), i64 164, i1 false), !dbg !651
  br label %26, !dbg !652

26:                                               ; preds = %25, %15
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 8), align 4, !dbg !653
  %28 = icmp eq i32 %2, %27, !dbg !655
  %29 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 24), align 4
  %30 = icmp ne i32 %29, 0
  %31 = select i1 %28, i1 %30, i1 false, !dbg !656
    #dbg_value(ptr %0, !167, !DIExpression(), !657)
    #dbg_value(i32 2452, !172, !DIExpression(), !657)
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 16), align 4
  %33 = icmp eq i32 %7, %32
  %34 = select i1 %31, i1 %33, i1 false, !dbg !656
  br i1 %34, label %35, label %36, !dbg !656

35:                                               ; preds = %26
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) %19, ptr noundef nonnull align 4 dereferenceable(164) getelementptr inbounds nuw (i8, ptr @bc, i64 36), i64 164, i1 false), !dbg !659
  br label %36, !dbg !660

36:                                               ; preds = %5, %9, %26, %35, %1
  ret void, !dbg !661
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_BodyChangeLoaded(ptr noundef %0) local_unnamed_addr #0 !dbg !662 {
    #dbg_value(ptr %0, !664, !DIExpression(), !666)
    #dbg_value(ptr %0, !167, !DIExpression(), !667)
    #dbg_value(i32 0, !172, !DIExpression(), !667)
  %2 = load i32, ptr %0, align 4, !dbg !669
    #dbg_value(i32 %2, !665, !DIExpression(), !666)
  %3 = icmp ugt i32 %2, 15, !dbg !670
  br i1 %3, label %132, label %4, !dbg !670

4:                                                ; preds = %1
  %5 = zext nneg i32 %2 to i64, !dbg !672
  %6 = getelementptr inbounds nuw i32, ptr @deniedValid, i64 %5, !dbg !672
  %7 = load i32, ptr %6, align 4, !dbg !672
  %8 = icmp eq i32 %7, 0, !dbg !674
  br i1 %8, label %40, label %9, !dbg !675

9:                                                ; preds = %4
    #dbg_value(ptr %0, !167, !DIExpression(), !676)
    #dbg_value(i32 2452, !172, !DIExpression(), !676)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 2452, !dbg !678
  %11 = load i32, ptr %10, align 4, !dbg !679
  %12 = getelementptr inbounds nuw i32, ptr @deniedSlot, i64 %5, !dbg !680
  %13 = load i32, ptr %12, align 4, !dbg !680
  %14 = icmp eq i32 %11, %13, !dbg !681
  br i1 %14, label %15, label %40, !dbg !682

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw %struct.BtlMember, ptr @denied, i64 %5, !dbg !683
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 112, !dbg !685
  %18 = load i32, ptr %17, align 4, !dbg !685
    #dbg_value(i32 %2, !686, !DIExpression(), !696)
    #dbg_value(i32 %13, !691, !DIExpression(), !696)
    #dbg_value(ptr %16, !692, !DIExpression(), !696)
    #dbg_value(i32 %18, !693, !DIExpression(), !696)
  %19 = tail call ptr @BtlChar_Get(i32 noundef %2) #10, !dbg !698
    #dbg_value(ptr %19, !694, !DIExpression(), !696)
  %20 = icmp eq ptr %19, null, !dbg !699
  br i1 %20, label %39, label %21, !dbg !701

21:                                               ; preds = %15
    #dbg_value(ptr %19, !167, !DIExpression(), !702)
    #dbg_value(i32 2452, !172, !DIExpression(), !702)
  %22 = getelementptr inbounds nuw i8, ptr %19, i64 2452, !dbg !704
  %23 = load i32, ptr %22, align 4, !dbg !705
  %24 = icmp eq i32 %23, %11, !dbg !706
    #dbg_value(ptr %19, !187, !DIExpression(), !707)
    #dbg_value(ptr %19, !167, !DIExpression(), !709)
    #dbg_value(i32 2452, !172, !DIExpression(), !709)
    #dbg_value(i32 %23, !192, !DIExpression(), !707)
    #dbg_value(ptr %19, !167, !DIExpression(), !711)
    #dbg_value(i32 2456, !172, !DIExpression(), !711)
    #dbg_value(i32 poison, !193, !DIExpression(), !707)
  %25 = icmp sgt i32 %23, -1
  %26 = and i1 %24, %25, !dbg !713
  br i1 %26, label %27, label %39, !dbg !713

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr %19, i64 2456, !dbg !714
  %29 = load i32, ptr %28, align 4, !dbg !715
    #dbg_value(i32 %29, !193, !DIExpression(), !707)
  %30 = icmp slt i32 %11, %29, !dbg !716
  %31 = icmp slt i32 %29, 6
  %32 = and i1 %30, %31, !dbg !717
  br i1 %32, label %33, label %39, !dbg !717

33:                                               ; preds = %27
  %34 = getelementptr inbounds nuw i8, ptr %19, i64 2468, !dbg !718
  %35 = zext nneg i32 %11 to i64, !dbg !719
  %36 = mul nuw nsw i64 %35, 164, !dbg !720
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 %36, !dbg !721
    #dbg_value(ptr %37, !695, !DIExpression(), !696)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) %37, ptr noundef nonnull readonly align 4 dereferenceable(164) %16, i64 164, i1 false), !dbg !722
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 112, !dbg !723
  store i32 %18, ptr %38, align 4, !dbg !724
  br label %39, !dbg !725

39:                                               ; preds = %15, %21, %27, %33
  store i32 0, ptr %6, align 4, !dbg !726
  br label %132, !dbg !727

40:                                               ; preds = %9, %4
  %41 = load i32, ptr @bc, align 4, !dbg !728
  %42 = icmp eq i32 %41, 0, !dbg !730
  br i1 %42, label %132, label %43, !dbg !731

43:                                               ; preds = %40
  %44 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 4), align 4, !dbg !732
  %45 = icmp eq i32 %2, %44, !dbg !734
  br i1 %45, label %46, label %71, !dbg !735

46:                                               ; preds = %43
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 12), align 4, !dbg !736
    #dbg_value(i32 %2, !686, !DIExpression(), !738)
    #dbg_value(i32 %47, !691, !DIExpression(), !738)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @bc, i64 200), !692, !DIExpression(), !738)
    #dbg_value(i32 1, !693, !DIExpression(), !738)
  %48 = tail call ptr @BtlChar_Get(i32 noundef %2) #10, !dbg !740
    #dbg_value(ptr %48, !694, !DIExpression(), !738)
  %49 = icmp eq ptr %48, null, !dbg !741
  br i1 %49, label %68, label %50, !dbg !742

50:                                               ; preds = %46
    #dbg_value(ptr %48, !167, !DIExpression(), !743)
    #dbg_value(i32 2452, !172, !DIExpression(), !743)
  %51 = getelementptr inbounds nuw i8, ptr %48, i64 2452, !dbg !745
  %52 = load i32, ptr %51, align 4, !dbg !746
  %53 = icmp eq i32 %52, %47, !dbg !747
    #dbg_value(ptr %48, !187, !DIExpression(), !748)
    #dbg_value(ptr %48, !167, !DIExpression(), !750)
    #dbg_value(i32 2452, !172, !DIExpression(), !750)
    #dbg_value(i32 %52, !192, !DIExpression(), !748)
    #dbg_value(ptr %48, !167, !DIExpression(), !752)
    #dbg_value(i32 2456, !172, !DIExpression(), !752)
    #dbg_value(i32 poison, !193, !DIExpression(), !748)
  %54 = icmp sgt i32 %52, -1
  %55 = and i1 %53, %54, !dbg !754
  br i1 %55, label %56, label %68, !dbg !754

56:                                               ; preds = %50
  %57 = getelementptr inbounds nuw i8, ptr %48, i64 2456, !dbg !755
  %58 = load i32, ptr %57, align 4, !dbg !756
    #dbg_value(i32 %58, !193, !DIExpression(), !748)
  %59 = icmp slt i32 %47, %58, !dbg !757
  %60 = icmp slt i32 %58, 6
  %61 = and i1 %59, %60, !dbg !758
  br i1 %61, label %62, label %68, !dbg !758

62:                                               ; preds = %56
  %63 = getelementptr inbounds nuw i8, ptr %48, i64 2468, !dbg !759
  %64 = zext nneg i32 %47 to i64, !dbg !760
  %65 = mul nuw nsw i64 %64, 164, !dbg !761
  %66 = getelementptr inbounds nuw i8, ptr %63, i64 %65, !dbg !762
    #dbg_value(ptr %66, !695, !DIExpression(), !738)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) %66, ptr noundef nonnull readonly align 4 dereferenceable(164) getelementptr inbounds nuw (i8, ptr @bc, i64 200), i64 164, i1 false), !dbg !763
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 112, !dbg !764
  store i32 1, ptr %67, align 4, !dbg !765
  br label %68, !dbg !766

68:                                               ; preds = %46, %50, %56, %62
  %69 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 20), align 4, !dbg !767
  %70 = or i32 %69, 1, !dbg !768
  store i32 %70, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 20), align 4, !dbg !769
  br label %71, !dbg !770

71:                                               ; preds = %68, %43
  %72 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 8), align 4, !dbg !771
  %73 = icmp eq i32 %2, %72, !dbg !773
  %74 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 24), align 4
  %75 = icmp ne i32 %74, 0
  %76 = select i1 %73, i1 %75, i1 false, !dbg !774
  br i1 %76, label %77, label %132, !dbg !774

77:                                               ; preds = %71
  %78 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 4), align 4, !dbg !775
  %79 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 12), align 4, !dbg !777
    #dbg_value(i32 %78, !686, !DIExpression(), !778)
    #dbg_value(i32 %79, !691, !DIExpression(), !778)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @bc, i64 200), !692, !DIExpression(), !778)
    #dbg_value(i32 1, !693, !DIExpression(), !778)
  %80 = tail call ptr @BtlChar_Get(i32 noundef %78) #10, !dbg !780
    #dbg_value(ptr %80, !694, !DIExpression(), !778)
  %81 = icmp eq ptr %80, null, !dbg !781
  br i1 %81, label %100, label %82, !dbg !782

82:                                               ; preds = %77
    #dbg_value(ptr %80, !167, !DIExpression(), !783)
    #dbg_value(i32 2452, !172, !DIExpression(), !783)
  %83 = getelementptr inbounds nuw i8, ptr %80, i64 2452, !dbg !785
  %84 = load i32, ptr %83, align 4, !dbg !786
  %85 = icmp eq i32 %84, %79, !dbg !787
    #dbg_value(ptr %80, !187, !DIExpression(), !788)
    #dbg_value(ptr %80, !167, !DIExpression(), !790)
    #dbg_value(i32 2452, !172, !DIExpression(), !790)
    #dbg_value(i32 %84, !192, !DIExpression(), !788)
    #dbg_value(ptr %80, !167, !DIExpression(), !792)
    #dbg_value(i32 2456, !172, !DIExpression(), !792)
    #dbg_value(i32 poison, !193, !DIExpression(), !788)
  %86 = icmp sgt i32 %84, -1
  %87 = and i1 %85, %86, !dbg !794
  br i1 %87, label %88, label %100, !dbg !794

88:                                               ; preds = %82
  %89 = getelementptr inbounds nuw i8, ptr %80, i64 2456, !dbg !795
  %90 = load i32, ptr %89, align 4, !dbg !796
    #dbg_value(i32 %90, !193, !DIExpression(), !788)
  %91 = icmp slt i32 %79, %90, !dbg !797
  %92 = icmp slt i32 %90, 6
  %93 = and i1 %91, %92, !dbg !798
  br i1 %93, label %94, label %100, !dbg !798

94:                                               ; preds = %88
  %95 = getelementptr inbounds nuw i8, ptr %80, i64 2468, !dbg !799
  %96 = zext nneg i32 %79 to i64, !dbg !800
  %97 = mul nuw nsw i64 %96, 164, !dbg !801
  %98 = getelementptr inbounds nuw i8, ptr %95, i64 %97, !dbg !802
    #dbg_value(ptr %98, !695, !DIExpression(), !778)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) %98, ptr noundef nonnull readonly align 4 dereferenceable(164) getelementptr inbounds nuw (i8, ptr @bc, i64 200), i64 164, i1 false), !dbg !803
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 112, !dbg !804
  store i32 1, ptr %99, align 4, !dbg !805
  br label %100, !dbg !806

100:                                              ; preds = %77, %82, %88, %94
  %101 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 16), align 4, !dbg !807
    #dbg_value(i32 %2, !686, !DIExpression(), !808)
    #dbg_value(i32 %101, !691, !DIExpression(), !808)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @bc, i64 36), !692, !DIExpression(), !808)
    #dbg_value(i32 0, !693, !DIExpression(), !808)
  %102 = tail call ptr @BtlChar_Get(i32 noundef %2) #10, !dbg !810
    #dbg_value(ptr %102, !694, !DIExpression(), !808)
  %103 = icmp eq ptr %102, null, !dbg !811
  br i1 %103, label %122, label %104, !dbg !812

104:                                              ; preds = %100
    #dbg_value(ptr %102, !167, !DIExpression(), !813)
    #dbg_value(i32 2452, !172, !DIExpression(), !813)
  %105 = getelementptr inbounds nuw i8, ptr %102, i64 2452, !dbg !815
  %106 = load i32, ptr %105, align 4, !dbg !816
  %107 = icmp eq i32 %106, %101, !dbg !817
    #dbg_value(ptr %102, !187, !DIExpression(), !818)
    #dbg_value(ptr %102, !167, !DIExpression(), !820)
    #dbg_value(i32 2452, !172, !DIExpression(), !820)
    #dbg_value(i32 %106, !192, !DIExpression(), !818)
    #dbg_value(ptr %102, !167, !DIExpression(), !822)
    #dbg_value(i32 2456, !172, !DIExpression(), !822)
    #dbg_value(i32 poison, !193, !DIExpression(), !818)
  %108 = icmp sgt i32 %106, -1
  %109 = and i1 %107, %108, !dbg !824
  br i1 %109, label %110, label %122, !dbg !824

110:                                              ; preds = %104
  %111 = getelementptr inbounds nuw i8, ptr %102, i64 2456, !dbg !825
  %112 = load i32, ptr %111, align 4, !dbg !826
    #dbg_value(i32 %112, !193, !DIExpression(), !818)
  %113 = icmp slt i32 %101, %112, !dbg !827
  %114 = icmp slt i32 %112, 6
  %115 = and i1 %113, %114, !dbg !828
  br i1 %115, label %116, label %122, !dbg !828

116:                                              ; preds = %110
  %117 = getelementptr inbounds nuw i8, ptr %102, i64 2468, !dbg !829
  %118 = zext nneg i32 %101 to i64, !dbg !830
  %119 = mul nuw nsw i64 %118, 164, !dbg !831
  %120 = getelementptr inbounds nuw i8, ptr %117, i64 %119, !dbg !832
    #dbg_value(ptr %120, !695, !DIExpression(), !808)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(164) %120, ptr noundef nonnull readonly align 4 dereferenceable(164) getelementptr inbounds nuw (i8, ptr @bc, i64 36), i64 164, i1 false), !dbg !833
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 112, !dbg !834
  store i32 0, ptr %121, align 4, !dbg !835
  br label %122, !dbg !836

122:                                              ; preds = %100, %104, %110, %116
  %123 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 20), align 4, !dbg !837
  %124 = or i32 %123, 2, !dbg !838
  store i32 %124, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 20), align 4, !dbg !839
  tail call void @BtlChange_SetDone(i32 noundef %2) #10, !dbg !840
  %125 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 4), align 4, !dbg !841
  %126 = tail call ptr @BtlChar_Get(i32 noundef %125) #10, !dbg !842
  tail call void @BtlAct_Request(ptr noundef %126, i32 noundef 11) #10, !dbg !843
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #10, !dbg !844
  %127 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 4), align 4, !dbg !845
  %128 = tail call ptr @BtlChar_Get(i32 noundef %127) #10, !dbg !846
  tail call void @BtlChar_SetFlag(ptr noundef %128, i32 noundef 85) #10, !dbg !847
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #10, !dbg !848
  %129 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !849
  %130 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 4), align 4, !dbg !850
  %131 = load i32, ptr getelementptr inbounds nuw (i8, ptr @bc, i64 8), align 4, !dbg !851
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %129, ptr noundef @.str.1, i32 noundef %130, i32 noundef %131) #11, !dbg !852
  store i32 0, ptr @bc, align 4, !dbg !853
  br label %132, !dbg !854

132:                                              ; preds = %71, %122, %40, %1, %39
  ret void, !dbg !855
}

; Function Attrs: noimplicitfloat
declare !dbg !856 dso_local void @BtlChange_SetDone(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !857 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !860 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: noimplicitfloat nounwind
declare !dbg !861 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: noimplicitfloat
declare !dbg !869 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !873 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !876 dso_local i32 @BtlCtrl_UseTechnique(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !879 dso_local i32 @BtlAct_GetTechniqueAction(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !880 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !883 dso_local void @BtlAct_SetQueue(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #9

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #12 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!119, !120, !121, !122, !123, !124, !125}
!llvm.ident = !{!126}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "bc", scope: !2, file: !57, line: 19, type: !102, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !54, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/plat_body_change.c", directory: "/src")
!4 = !{!5, !6, !10, !13, !53}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 8, baseType: !9)
!8 = !DIFile(filename: "include/types.h", directory: "/src")
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 5, baseType: !12)
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMember", file: !15, line: 68, baseType: !16)
!15 = !DIFile(filename: "include/battle/btl_char_member.h", directory: "/src")
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMember", file: !15, line: 58, size: 1312, elements: !17)
!17 = !{!18, !19, !20, !21, !25, !29, !30, !31, !49}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !16, file: !15, line: 59, baseType: !7, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !16, file: !15, line: 60, baseType: !7, size: 32, offset: 32)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !16, file: !15, line: 61, baseType: !7, size: 32, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !16, file: !15, line: 62, baseType: !22, size: 224, offset: 96)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 224, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 7)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !16, file: !15, line: 63, baseType: !26, size: 128, offset: 320)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 128, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 4)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !16, file: !15, line: 64, baseType: !7, size: 32, offset: 448)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !16, file: !15, line: 65, baseType: !7, size: 32, offset: 480)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !16, file: !15, line: 66, baseType: !32, size: 448, offset: 512)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberGauge", file: !15, line: 55, baseType: !33)
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberGauge", file: !15, line: 40, size: 448, elements: !34)
!34 = !{!35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !33, file: !15, line: 41, baseType: !7, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !33, file: !15, line: 42, baseType: !7, size: 32, offset: 32)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !33, file: !15, line: 43, baseType: !7, size: 32, offset: 64)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !33, file: !15, line: 44, baseType: !7, size: 32, offset: 96)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !33, file: !15, line: 45, baseType: !7, size: 32, offset: 128)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !33, file: !15, line: 46, baseType: !7, size: 32, offset: 160)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !33, file: !15, line: 47, baseType: !7, size: 32, offset: 192)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !33, file: !15, line: 48, baseType: !7, size: 32, offset: 224)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !33, file: !15, line: 49, baseType: !7, size: 32, offset: 256)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !33, file: !15, line: 50, baseType: !7, size: 32, offset: 288)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !33, file: !15, line: 51, baseType: !7, size: 32, offset: 320)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !33, file: !15, line: 52, baseType: !7, size: 32, offset: 352)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !33, file: !15, line: 53, baseType: !7, size: 32, offset: 384)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "fused", scope: !33, file: !15, line: 54, baseType: !7, size: 32, offset: 416)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !16, file: !15, line: 67, baseType: !50, size: 352, offset: 960)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 352, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 44)
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!54 = !{!55, !62, !0, !67, !72, !75, !77, !90, !92, !97}
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(scope: null, file: !57, line: 48, type: !58, isLocal: true, isDefinition: true)
!57 = !DIFile(filename: "port/src/plat_body_change.c", directory: "/src")
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 544, elements: !60)
!59 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!60 = !{!61}
!61 = !DISubrange(count: 68)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !57, line: 94, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 776, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 97)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "denied", scope: !2, file: !57, line: 20, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 20992, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 16)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(name: "deniedSlot", scope: !2, file: !57, line: 21, type: !74, isLocal: true, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !70)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "deniedValid", scope: !2, file: !57, line: 21, type: !74, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "frames", scope: !79, file: !57, line: 53, type: !9, isLocal: true, isDefinition: true)
!79 = distinct !DISubprogram(name: "probe", scope: !57, file: !57, line: 52, type: !80, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !82, keyInstructions: true)
!80 = !DISubroutineType(types: !81)
!81 = !{null}
!82 = !{!83, !84, !85, !86, !89}
!83 = !DILocalVariable(name: "c", scope: !79, file: !57, line: 53, type: !5)
!84 = !DILocalVariable(name: "target", scope: !79, file: !57, line: 53, type: !5)
!85 = !DILocalVariable(name: "m", scope: !79, file: !57, line: 53, type: !13)
!86 = !DILocalVariable(name: "f", scope: !87, file: !57, line: 58, type: !9)
!87 = distinct !DILexicalBlock(scope: !88, file: !57, line: 58, column: 31)
!88 = distinct !DILexicalBlock(scope: !79, file: !57, line: 58, column: 5)
!89 = !DILocalVariable(name: "action", scope: !87, file: !57, line: 58, type: !9)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(name: "started", scope: !79, file: !57, line: 53, type: !9, isLocal: true, isDefinition: true)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !57, line: 55, type: !94, isLocal: true, isDefinition: true)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 176, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 22)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(scope: null, file: !57, line: 58, type: !99, isLocal: true, isDefinition: true)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 528, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 66)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !57, line: 15, size: 2912, elements: !103)
!103 = !{!104, !105, !106, !107, !108, !109, !110, !111, !112, !114}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !102, file: !57, line: 16, baseType: !9, size: 32)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "source", scope: !102, file: !57, line: 16, baseType: !9, size: 32, offset: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !102, file: !57, line: 16, baseType: !9, size: 32, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "sourceSlot", scope: !102, file: !57, line: 16, baseType: !9, size: 32, offset: 96)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "targetSlot", scope: !102, file: !57, line: 16, baseType: !9, size: 32, offset: 128)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "loaded", scope: !102, file: !57, line: 16, baseType: !9, size: 32, offset: 160)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "queued", scope: !102, file: !57, line: 16, baseType: !9, size: 32, offset: 192)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "ownersReady", scope: !102, file: !57, line: 16, baseType: !9, size: 32, offset: 224)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "owners", scope: !102, file: !57, line: 17, baseType: !113, size: 32, offset: 256)
!113 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !102, file: !57, line: 18, baseType: !115, size: 2624, offset: 288)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 2624, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 2)
!118 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!119 = !{i32 7, !"Dwarf Version", i32 4}
!120 = !{i32 2, !"Debug Info Version", i32 3}
!121 = !{i32 1, !"wchar_size", i32 2}
!122 = !{i32 8, !"PIC Level", i32 2}
!123 = !{i32 7, !"uwtable", i32 2}
!124 = !{i32 1, !"MaxTLSAlign", i32 65536}
!125 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!126 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!127 = distinct !DISubprogram(name: "Port_BodyChangeReset", scope: !57, file: !57, line: 29, type: !80, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!128 = !DILocation(line: 29, column: 33, scope: !127)
!129 = !DILocation(line: 29, column: 58, scope: !127)
!130 = !DILocation(line: 29, column: 100, scope: !127, atomGroup: 1, atomRank: 1)
!131 = !DISubprogram(name: "memset", scope: !132, file: !132, line: 53, type: !133, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!132 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!133 = !DISubroutineType(types: !134)
!134 = !{!5, !5, !9, !135}
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !136, line: 40, baseType: !137)
!136 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!137 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!138 = distinct !DISubprogram(name: "Port_BodyChangeForm", scope: !57, file: !57, line: 32, type: !139, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !141, keyInstructions: true)
!139 = !DISubroutineType(types: !140)
!140 = !{!9, !5}
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !157}
!142 = !DILocalVariable(name: "actor", arg: 1, scope: !138, file: !57, line: 32, type: !5)
!143 = !DILocalVariable(name: "s", scope: !138, file: !57, line: 33, type: !9)
!144 = !DILocalVariable(name: "t", scope: !138, file: !57, line: 33, type: !9)
!145 = !DILocalVariable(name: "i", scope: !138, file: !57, line: 33, type: !9)
!146 = !DILocalVariable(name: "n", scope: !138, file: !57, line: 33, type: !9)
!147 = !DILocalVariable(name: "action", scope: !138, file: !57, line: 33, type: !9)
!148 = !DILocalVariable(name: "victim", scope: !138, file: !57, line: 33, type: !5)
!149 = !DILocalVariable(name: "a", scope: !138, file: !57, line: 33, type: !13)
!150 = !DILocalVariable(name: "b", scope: !138, file: !57, line: 33, type: !13)
!151 = !DILocalVariable(name: "p", scope: !152, file: !57, line: 36, type: !5)
!152 = distinct !DILexicalBlock(scope: !153, file: !57, line: 36, column: 44)
!153 = distinct !DILexicalBlock(scope: !154, file: !57, line: 36, column: 22)
!154 = distinct !DILexicalBlock(scope: !155, file: !57, line: 36, column: 22)
!155 = distinct !DILexicalBlock(scope: !156, file: !57, line: 36, column: 21)
!156 = distinct !DILexicalBlock(scope: !138, file: !57, line: 36, column: 5)
!157 = !DILocalVariable(name: "m", scope: !152, file: !57, line: 36, type: !13)
!158 = !DILocation(line: 0, scope: !138)
!159 = !DILocation(line: 33, column: 14, scope: !138, atomGroup: 1, atomRank: 2)
!160 = !DILocation(line: 34, column: 5, scope: !161)
!161 = distinct !DILexicalBlock(scope: !138, file: !57, line: 34, column: 5)
!162 = !DILocation(line: 34, column: 5, scope: !161, atomGroup: 2, atomRank: 2)
!163 = !DILocation(line: 34, column: 21, scope: !161, atomGroup: 2, atomRank: 1)
!164 = !DILocation(line: 34, column: 23, scope: !161)
!165 = !DILocation(line: 34, column: 23, scope: !161, atomGroup: 3, atomRank: 2)
!166 = !DILocation(line: 34, column: 46, scope: !161, atomGroup: 3, atomRank: 1)
!167 = !DILocalVariable(name: "p", arg: 1, scope: !168, file: !57, line: 22, type: !5)
!168 = distinct !DISubprogram(name: "rd", scope: !57, file: !57, line: 22, type: !169, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !171, keyInstructions: true)
!169 = !DISubroutineType(types: !170)
!170 = !{!9, !5, !9}
!171 = !{!167, !172}
!172 = !DILocalVariable(name: "off", arg: 2, scope: !168, file: !57, line: 22, type: !9)
!173 = !DILocation(line: 0, scope: !168, inlinedAt: !174)
!174 = distinct !DILocation(line: 34, column: 56, scope: !161)
!175 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !174)
!176 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !174, atomGroup: 1, atomRank: 2)
!177 = !DILocation(line: 34, column: 71, scope: !161, atomGroup: 5, atomRank: 2)
!178 = !DILocation(line: 34, column: 54, scope: !161, atomGroup: 5, atomRank: 1)
!179 = !DILocation(line: 0, scope: !168, inlinedAt: !180)
!180 = distinct !DILocation(line: 35, column: 4, scope: !138)
!181 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !180, atomGroup: 1, atomRank: 2)
!182 = !DILocation(line: 35, column: 20, scope: !183, atomGroup: 8, atomRank: 2)
!183 = distinct !DILexicalBlock(scope: !138, file: !57, line: 35, column: 19)
!184 = !DILocation(line: 35, column: 22, scope: !183, atomGroup: 8, atomRank: 1)
!185 = !DILocation(line: 35, column: 25, scope: !183, atomGroup: 9, atomRank: 2)
!186 = !DILocation(line: 35, column: 28, scope: !183, atomGroup: 9, atomRank: 1)
!187 = !DILocalVariable(name: "p", arg: 1, scope: !188, file: !57, line: 24, type: !5)
!188 = distinct !DISubprogram(name: "member", scope: !57, file: !57, line: 24, type: !189, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !191, keyInstructions: true)
!189 = !DISubroutineType(types: !190)
!190 = !{!13, !5}
!191 = !{!187, !192, !193}
!192 = !DILocalVariable(name: "slot", scope: !188, file: !57, line: 24, type: !9)
!193 = !DILocalVariable(name: "count", scope: !188, file: !57, line: 24, type: !9)
!194 = !DILocation(line: 0, scope: !188, inlinedAt: !195)
!195 = distinct !DILocation(line: 35, column: 40, scope: !183)
!196 = !DILocation(line: 0, scope: !168, inlinedAt: !197)
!197 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !195)
!198 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !197)
!199 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !197, atomGroup: 1, atomRank: 2)
!200 = !DILocation(line: 0, scope: !168, inlinedAt: !201)
!201 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !195)
!202 = !DILocation(line: 24, column: 85, scope: !188, inlinedAt: !195, atomGroup: 4, atomRank: 2)
!203 = !DILocation(line: 24, column: 88, scope: !188, inlinedAt: !195, atomGroup: 4, atomRank: 1)
!204 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !201)
!205 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !201, atomGroup: 1, atomRank: 2)
!206 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !195, atomGroup: 5, atomRank: 2)
!207 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !195, atomGroup: 5, atomRank: 1)
!208 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !195)
!209 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !195)
!210 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !195)
!211 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !195)
!212 = !DILocation(line: 35, column: 72, scope: !183)
!213 = !DILocation(line: 35, column: 77, scope: !183, atomGroup: 13, atomRank: 2)
!214 = !DILocation(line: 35, column: 67, scope: !183, atomGroup: 13, atomRank: 1)
!215 = !DILocation(line: 36, column: 9, scope: !156)
!216 = !DILocation(line: 36, column: 6, scope: !156, atomGroup: 15, atomRank: 2)
!217 = !DILocation(line: 36, column: 5, scope: !156, atomGroup: 15, atomRank: 1)
!218 = !DILocation(line: 36, column: 22, scope: !154)
!219 = !DILocation(line: 36, column: 52, scope: !152, atomGroup: 19, atomRank: 2)
!220 = !DILocation(line: 0, scope: !152)
!221 = !DILocation(line: 36, column: 79, scope: !152, atomGroup: 21, atomRank: 2)
!222 = !DILocation(line: 36, column: 79, scope: !152, atomGroup: 21, atomRank: 1)
!223 = !DILocation(line: 0, scope: !188, inlinedAt: !224)
!224 = distinct !DILocation(line: 36, column: 81, scope: !152)
!225 = !DILocation(line: 0, scope: !168, inlinedAt: !226)
!226 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !224)
!227 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !226)
!228 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !226, atomGroup: 1, atomRank: 2)
!229 = !DILocation(line: 0, scope: !168, inlinedAt: !230)
!230 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !224)
!231 = !DILocation(line: 24, column: 85, scope: !188, inlinedAt: !224, atomGroup: 4, atomRank: 2)
!232 = !DILocation(line: 24, column: 88, scope: !188, inlinedAt: !224, atomGroup: 4, atomRank: 1)
!233 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !230)
!234 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !230, atomGroup: 1, atomRank: 2)
!235 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !224, atomGroup: 5, atomRank: 2)
!236 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !224, atomGroup: 5, atomRank: 1)
!237 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !224)
!238 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !224)
!239 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !224)
!240 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !224)
!241 = !DILocation(line: 36, column: 112, scope: !242)
!242 = distinct !DILexicalBlock(scope: !152, file: !57, line: 36, column: 106)
!243 = !DILocation(line: 36, column: 117, scope: !242, atomGroup: 23, atomRank: 2)
!244 = !DILocation(line: 36, column: 107, scope: !242, atomGroup: 23, atomRank: 1)
!245 = !DILocation(line: 36, column: 135, scope: !242)
!246 = !DILocation(line: 36, column: 131, scope: !242)
!247 = !DILocation(line: 36, column: 131, scope: !242, atomGroup: 24, atomRank: 2)
!248 = !DILocation(line: 36, column: 131, scope: !242, atomGroup: 24, atomRank: 1)
!249 = !DILocation(line: 36, column: 122, scope: !242)
!250 = !DILocation(line: 36, column: 41, scope: !153, atomGroup: 25, atomRank: 2)
!251 = !DILocation(line: 36, column: 33, scope: !153, atomGroup: 17, atomRank: 1)
!252 = !DILocation(line: 36, column: 22, scope: !154, atomGroup: 18, atomRank: 1)
!253 = distinct !{!253, !218, !254}
!254 = !DILocation(line: 36, column: 139, scope: !154)
!255 = !DILocation(line: 36, column: 154, scope: !155, atomGroup: 27, atomRank: 1)
!256 = !DILocation(line: 36, column: 157, scope: !155)
!257 = !DILocation(line: 38, column: 2, scope: !138)
!258 = !DILocation(line: 38, column: 12, scope: !138, atomGroup: 28, atomRank: 1)
!259 = !DILocation(line: 0, scope: !168, inlinedAt: !260)
!260 = distinct !DILocation(line: 38, column: 29, scope: !138)
!261 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !260, atomGroup: 1, atomRank: 2)
!262 = !DILocation(line: 38, column: 15, scope: !138)
!263 = !DILocation(line: 38, column: 28, scope: !138, atomGroup: 29, atomRank: 1)
!264 = !DILocation(line: 38, column: 45, scope: !138)
!265 = !DILocation(line: 38, column: 59, scope: !138, atomGroup: 30, atomRank: 1)
!266 = !DILocation(line: 38, column: 62, scope: !138)
!267 = !DILocation(line: 0, scope: !168, inlinedAt: !268)
!268 = distinct !DILocation(line: 39, column: 4, scope: !138)
!269 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !268)
!270 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !268, atomGroup: 1, atomRank: 2)
!271 = !DILocation(line: 0, scope: !168, inlinedAt: !272)
!272 = distinct !DILocation(line: 39, column: 27, scope: !138)
!273 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !272)
!274 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !272, atomGroup: 1, atomRank: 2)
!275 = !DILocation(line: 40, column: 8, scope: !276)
!276 = distinct !DILexicalBlock(scope: !138, file: !57, line: 40, column: 5)
!277 = !DILocation(line: 40, column: 5, scope: !276, atomGroup: 33, atomRank: 2)
!278 = !DILocation(line: 40, column: 14, scope: !276, atomGroup: 33, atomRank: 1)
!279 = !DILocation(line: 40, column: 21, scope: !276)
!280 = !DILocation(line: 40, column: 31, scope: !276)
!281 = !DILocation(line: 40, column: 27, scope: !276)
!282 = !DILocation(line: 40, column: 27, scope: !276, atomGroup: 34, atomRank: 2)
!283 = !DILocation(line: 40, column: 36, scope: !276, atomGroup: 34, atomRank: 1)
!284 = !DILocation(line: 0, scope: !168, inlinedAt: !285)
!285 = distinct !DILocation(line: 40, column: 38, scope: !276)
!286 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !285)
!287 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !285, atomGroup: 1, atomRank: 2)
!288 = !DILocation(line: 40, column: 53, scope: !276, atomGroup: 35, atomRank: 2)
!289 = !DILocation(line: 40, column: 56, scope: !276, atomGroup: 35, atomRank: 1)
!290 = !DILocation(line: 40, column: 88, scope: !276, atomGroup: 39, atomRank: 2)
!291 = !DILocation(line: 40, column: 91, scope: !276, atomGroup: 39, atomRank: 1)
!292 = !DILocation(line: 40, column: 101, scope: !276)
!293 = !DILocation(line: 40, column: 101, scope: !276, atomGroup: 41, atomRank: 2)
!294 = !DILocation(line: 40, column: 98, scope: !276, atomGroup: 41, atomRank: 1)
!295 = !DILocation(line: 41, column: 9, scope: !138, atomGroup: 43, atomRank: 2)
!296 = !DILocation(line: 41, column: 26, scope: !138, atomGroup: 45, atomRank: 2)
!297 = !DILocation(line: 41, column: 26, scope: !138, atomGroup: 45, atomRank: 1)
!298 = !DILocation(line: 0, scope: !188, inlinedAt: !299)
!299 = distinct !DILocation(line: 41, column: 33, scope: !138)
!300 = !DILocation(line: 0, scope: !168, inlinedAt: !301)
!301 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !299)
!302 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !301)
!303 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !301, atomGroup: 1, atomRank: 2)
!304 = !DILocation(line: 0, scope: !168, inlinedAt: !305)
!305 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !299)
!306 = !DILocation(line: 24, column: 85, scope: !188, inlinedAt: !299, atomGroup: 4, atomRank: 2)
!307 = !DILocation(line: 24, column: 88, scope: !188, inlinedAt: !299, atomGroup: 4, atomRank: 1)
!308 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !305)
!309 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !305, atomGroup: 1, atomRank: 2)
!310 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !299, atomGroup: 5, atomRank: 2)
!311 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !299, atomGroup: 5, atomRank: 1)
!312 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !299)
!313 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !299)
!314 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !299)
!315 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !299)
!316 = !DILocation(line: 42, column: 13, scope: !317)
!317 = distinct !DILexicalBlock(scope: !138, file: !57, line: 42, column: 5)
!318 = !DILocation(line: 42, column: 10, scope: !317, atomGroup: 47, atomRank: 2)
!319 = !DILocation(line: 42, column: 20, scope: !317, atomGroup: 47, atomRank: 1)
!320 = !DILocation(line: 42, column: 26, scope: !317)
!321 = !DILocation(line: 42, column: 23, scope: !317, atomGroup: 48, atomRank: 2)
!322 = !DILocation(line: 42, column: 33, scope: !317, atomGroup: 48, atomRank: 1)
!323 = !DILocation(line: 42, column: 38, scope: !317)
!324 = !DILocation(line: 42, column: 44, scope: !317)
!325 = !DILocation(line: 42, column: 50, scope: !317, atomGroup: 49, atomRank: 2)
!326 = !DILocation(line: 42, column: 53, scope: !317, atomGroup: 49, atomRank: 1)
!327 = !DILocation(line: 42, column: 58, scope: !317)
!328 = !DILocation(line: 42, column: 64, scope: !317)
!329 = !DILocation(line: 42, column: 70, scope: !317, atomGroup: 50, atomRank: 2)
!330 = !DILocation(line: 42, column: 73, scope: !317, atomGroup: 50, atomRank: 1)
!331 = !DILocation(line: 42, column: 84, scope: !317)
!332 = !DILocation(line: 42, column: 93, scope: !317, atomGroup: 51, atomRank: 2)
!333 = !DILocation(line: 42, column: 96, scope: !317, atomGroup: 51, atomRank: 1)
!334 = !DILocation(line: 42, column: 107, scope: !317)
!335 = !DILocation(line: 42, column: 116, scope: !317, atomGroup: 52, atomRank: 2)
!336 = !DILocation(line: 42, column: 119, scope: !317, atomGroup: 52, atomRank: 1)
!337 = !DILocation(line: 0, scope: !168, inlinedAt: !338)
!338 = distinct !DILocation(line: 43, column: 5, scope: !339)
!339 = distinct !DILexicalBlock(scope: !138, file: !57, line: 43, column: 5)
!340 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !338)
!341 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !338, atomGroup: 1, atomRank: 2)
!342 = !DILocation(line: 43, column: 21, scope: !339, atomGroup: 56, atomRank: 2)
!343 = !DILocation(line: 43, column: 28, scope: !339, atomGroup: 56, atomRank: 1)
!344 = !DILocation(line: 0, scope: !168, inlinedAt: !345)
!345 = distinct !DILocation(line: 43, column: 30, scope: !339)
!346 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !345)
!347 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !345, atomGroup: 1, atomRank: 2)
!348 = !DILocation(line: 43, column: 46, scope: !339, atomGroup: 57, atomRank: 2)
!349 = !DILocation(line: 43, column: 49, scope: !339, atomGroup: 57, atomRank: 1)
!350 = !DILocation(line: 0, scope: !168, inlinedAt: !351)
!351 = distinct !DILocation(line: 43, column: 51, scope: !339)
!352 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !351)
!353 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !351, atomGroup: 1, atomRank: 2)
!354 = !DILocation(line: 43, column: 67, scope: !339, atomGroup: 58, atomRank: 2)
!355 = !DILocation(line: 43, column: 70, scope: !339, atomGroup: 58, atomRank: 1)
!356 = !DILocation(line: 0, scope: !168, inlinedAt: !357)
!357 = distinct !DILocation(line: 43, column: 72, scope: !339)
!358 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !357)
!359 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !357, atomGroup: 1, atomRank: 2)
!360 = !DILocation(line: 0, scope: !168, inlinedAt: !361)
!361 = distinct !DILocation(line: 43, column: 94, scope: !339)
!362 = !DILocation(line: 43, column: 92, scope: !339, atomGroup: 59, atomRank: 1)
!363 = !DILocation(line: 45, column: 14, scope: !364)
!364 = distinct !DILexicalBlock(scope: !138, file: !57, line: 45, column: 5)
!365 = !DILocation(line: 45, column: 5, scope: !364, atomGroup: 62, atomRank: 2)
!366 = !DILocation(line: 45, column: 19, scope: !364, atomGroup: 62, atomRank: 1)
!367 = !DILocation(line: 45, column: 30, scope: !364)
!368 = !DILocation(line: 45, column: 21, scope: !364, atomGroup: 63, atomRank: 2)
!369 = !DILocation(line: 45, column: 19, scope: !364, atomGroup: 63, atomRank: 1)
!370 = !DILocation(line: 46, column: 11, scope: !138, atomGroup: 65, atomRank: 1)
!371 = !DILocation(line: 46, column: 23, scope: !138, atomGroup: 66, atomRank: 1)
!372 = !DILocation(line: 46, column: 35, scope: !138, atomGroup: 67, atomRank: 1)
!373 = !DILocation(line: 0, scope: !168, inlinedAt: !374)
!374 = distinct !DILocation(line: 46, column: 52, scope: !138)
!375 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !374, atomGroup: 1, atomRank: 2)
!376 = !DILocation(line: 46, column: 51, scope: !138, atomGroup: 68, atomRank: 1)
!377 = !DILocation(line: 0, scope: !168, inlinedAt: !378)
!378 = distinct !DILocation(line: 46, column: 82, scope: !138)
!379 = !DILocation(line: 46, column: 81, scope: !138, atomGroup: 69, atomRank: 1)
!380 = !DILocation(line: 46, column: 110, scope: !138, atomGroup: 70, atomRank: 1)
!381 = !DILocation(line: 46, column: 124, scope: !138, atomGroup: 71, atomRank: 1)
!382 = !DILocation(line: 46, column: 146, scope: !138, atomGroup: 73, atomRank: 1)
!383 = !DILocation(line: 46, column: 136, scope: !138, atomGroup: 72, atomRank: 1)
!384 = !DILocation(line: 47, column: 16, scope: !138, atomGroup: 74, atomRank: 1)
!385 = !DILocation(line: 47, column: 19, scope: !138)
!386 = !DILocation(line: 48, column: 11, scope: !138)
!387 = !DILocation(line: 48, column: 109, scope: !138)
!388 = !DILocation(line: 48, column: 118, scope: !138)
!389 = !DILocation(line: 48, column: 129, scope: !138)
!390 = !DILocation(line: 48, column: 138, scope: !138)
!391 = !DILocation(line: 48, column: 2, scope: !138)
!392 = !DILocation(line: 49, column: 2, scope: !138, atomGroup: 75, atomRank: 1)
!393 = !DILocation(line: 50, column: 1, scope: !138, atomGroup: 76, atomRank: 1)
!394 = !DISubprogram(name: "BtlChar_GetCount", scope: !57, file: !57, line: 11, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!395 = !DISubroutineType(types: !396)
!396 = !{!7}
!397 = !DISubprogram(name: "Port_NetActive", scope: !57, file: !57, line: 11, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!398 = !DISubprogram(name: "BattleReplay_IsActive", scope: !57, file: !57, line: 11, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!399 = !DISubprogram(name: "BtlChar_Get", scope: !57, file: !57, line: 10, type: !400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!400 = !DISubroutineType(types: !401)
!401 = !{!5, !7}
!402 = distinct !DISubprogram(name: "form", scope: !57, file: !57, line: 25, type: !403, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !407, keyInstructions: true)
!403 = !DISubroutineType(types: !404)
!404 = !{null, !5, !405}
!405 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !406, size: 64)
!406 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!407 = !{!408, !409, !410, !411}
!408 = !DILocalVariable(name: "p", arg: 1, scope: !402, file: !57, line: 25, type: !5)
!409 = !DILocalVariable(name: "m", arg: 2, scope: !402, file: !57, line: 25, type: !405)
!410 = !DILocalVariable(name: "f", scope: !402, file: !57, line: 26, type: !53)
!411 = !DILocalVariable(name: "i", scope: !402, file: !57, line: 26, type: !9)
!412 = !DILocation(line: 0, scope: !402)
!413 = !DILocation(line: 26, column: 22, scope: !402, atomGroup: 1, atomRank: 2)
!414 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 5, atomRank: 1)
!415 = distinct !DILexicalBlock(scope: !416, file: !57, line: 26, column: 37)
!416 = distinct !DILexicalBlock(scope: !402, file: !57, line: 26, column: 37)
!417 = !DILocation(line: 26, column: 54, scope: !415)
!418 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 79, atomRank: 1)
!419 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 83, atomRank: 1)
!420 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 87, atomRank: 1)
!421 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 91, atomRank: 1)
!422 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 95, atomRank: 1)
!423 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 99, atomRank: 1)
!424 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 103, atomRank: 1)
!425 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 107, atomRank: 1)
!426 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 111, atomRank: 1)
!427 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 115, atomRank: 1)
!428 = !DILocation(line: 26, column: 58, scope: !415, atomGroup: 119, atomRank: 1)
!429 = !DILocation(line: 27, column: 10, scope: !402, atomGroup: 8, atomRank: 2)
!430 = !DILocation(line: 27, column: 2, scope: !402)
!431 = !DILocation(line: 27, column: 6, scope: !402, atomGroup: 8, atomRank: 1)
!432 = !DILocation(line: 27, column: 24, scope: !402)
!433 = !DILocation(line: 27, column: 24, scope: !402, atomGroup: 9, atomRank: 2)
!434 = !DILocation(line: 27, column: 16, scope: !402)
!435 = !DILocation(line: 27, column: 20, scope: !402, atomGroup: 9, atomRank: 1)
!436 = !DILocation(line: 27, column: 37, scope: !402)
!437 = !DILocation(line: 27, column: 41, scope: !402, atomGroup: 11, atomRank: 1)
!438 = !DILocation(line: 27, column: 32, scope: !402)
!439 = !DILocation(line: 27, column: 36, scope: !402, atomGroup: 10, atomRank: 1)
!440 = !DILocation(line: 27, column: 58, scope: !402)
!441 = !DILocation(line: 27, column: 58, scope: !402, atomGroup: 12, atomRank: 2)
!442 = !DILocation(line: 27, column: 44, scope: !402)
!443 = !DILocation(line: 27, column: 48, scope: !402, atomGroup: 12, atomRank: 1)
!444 = !DILocation(line: 27, column: 66, scope: !402)
!445 = !DILocation(line: 27, column: 71, scope: !402, atomGroup: 13, atomRank: 1)
!446 = !DILocation(line: 28, column: 1, scope: !402, atomGroup: 14, atomRank: 1)
!447 = !DISubprogram(name: "Port_IsEnemy", scope: !57, file: !57, line: 11, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!448 = !DISubroutineType(types: !449)
!449 = !{!7, !7, !7}
!450 = distinct !DISubprogram(name: "fprintf", scope: !451, file: !451, line: 343, type: !452, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !469, keyInstructions: true)
!451 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!452 = !DISubroutineType(cc: DW_CC_nocall, types: !453)
!453 = !{!9, !454, !467, null}
!454 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !455, size: 64)
!455 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !451, line: 34, baseType: !456)
!456 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !451, line: 24, size: 384, align: 64, elements: !457)
!457 = !{!458, !460, !461, !462, !463, !464, !465, !466}
!458 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !456, file: !451, line: 25, baseType: !459, size: 64)
!459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !456, file: !451, line: 26, baseType: !9, size: 32, offset: 64)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !456, file: !451, line: 27, baseType: !459, size: 64, offset: 128)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !456, file: !451, line: 28, baseType: !9, size: 32, offset: 192)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !456, file: !451, line: 29, baseType: !9, size: 32, offset: 224)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !456, file: !451, line: 30, baseType: !9, size: 32, offset: 256)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !456, file: !451, line: 31, baseType: !9, size: 32, offset: 288)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !456, file: !451, line: 32, baseType: !459, size: 64, offset: 320)
!467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !468, size: 64)
!468 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !59)
!469 = !{!470, !471, !472, !473}
!470 = !DILocalVariable(name: "__stream", arg: 1, scope: !450, file: !451, line: 343, type: !454)
!471 = !DILocalVariable(name: "__format", arg: 2, scope: !450, file: !451, line: 343, type: !467)
!472 = !DILocalVariable(name: "__retval", scope: !450, file: !451, line: 345, type: !9)
!473 = !DILocalVariable(name: "__local_argv", scope: !450, file: !451, line: 346, type: !474)
!474 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !57, baseType: !459)
!475 = distinct !DIAssignID()
!476 = !DILocation(line: 0, scope: !450)
!477 = !DILocation(line: 346, column: 3, scope: !450)
!478 = !DILocation(line: 346, column: 35, scope: !450)
!479 = !DILocation(line: 347, column: 52, scope: !450)
!480 = !DILocation(line: 347, column: 14, scope: !450, atomGroup: 1, atomRank: 2)
!481 = !DILocation(line: 348, column: 3, scope: !450)
!482 = !DILocation(line: 350, column: 1, scope: !450)
!483 = !DILocation(line: 349, column: 3, scope: !450, atomGroup: 3, atomRank: 1)
!484 = !DISubprogram(name: "__acrt_iob_func", scope: !451, file: !451, line: 80, type: !485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!485 = !DISubroutineType(types: !486)
!486 = !{!454, !113}
!487 = distinct !DISubprogram(name: "Port_BodyChangeQueue", scope: !57, file: !57, line: 60, type: !488, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !490, keyInstructions: true)
!488 = !DISubroutineType(types: !489)
!489 = !{null, !9, !9}
!490 = !{!491, !492, !493}
!491 = !DILocalVariable(name: "owner", arg: 1, scope: !487, file: !57, line: 60, type: !9)
!492 = !DILocalVariable(name: "state", arg: 2, scope: !487, file: !57, line: 60, type: !9)
!493 = !DILocalVariable(name: "victim", scope: !487, file: !57, line: 61, type: !5)
!494 = !DILocation(line: 0, scope: !487)
!495 = !DILocation(line: 55, column: 6, scope: !496, inlinedAt: !497)
!496 = distinct !DILexicalBlock(scope: !79, file: !57, line: 55, column: 5)
!497 = distinct !DILocation(line: 61, column: 15, scope: !487)
!498 = !DILocation(line: 55, column: 6, scope: !496, inlinedAt: !497, atomGroup: 1, atomRank: 2)
!499 = !DILocation(line: 55, column: 37, scope: !496, inlinedAt: !497, atomGroup: 1, atomRank: 1)
!500 = !DILocation(line: 55, column: 48, scope: !496, inlinedAt: !497)
!501 = !DILocation(line: 55, column: 65, scope: !496, inlinedAt: !497, atomGroup: 3, atomRank: 2)
!502 = !DILocation(line: 55, column: 46, scope: !496, inlinedAt: !497, atomGroup: 3, atomRank: 1)
!503 = !DILocation(line: 56, column: 4, scope: !79, inlinedAt: !497, atomGroup: 5, atomRank: 2)
!504 = !DILocation(line: 0, scope: !79, inlinedAt: !497)
!505 = !DILocation(line: 56, column: 26, scope: !79, inlinedAt: !497, atomGroup: 6, atomRank: 2)
!506 = !DILocation(line: 56, column: 43, scope: !79, inlinedAt: !497, atomGroup: 8, atomRank: 2)
!507 = !DILocation(line: 56, column: 43, scope: !79, inlinedAt: !497, atomGroup: 8, atomRank: 1)
!508 = !DILocation(line: 0, scope: !188, inlinedAt: !509)
!509 = distinct !DILocation(line: 56, column: 45, scope: !79, inlinedAt: !497)
!510 = !DILocation(line: 0, scope: !168, inlinedAt: !511)
!511 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !509)
!512 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !511)
!513 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !511, atomGroup: 1, atomRank: 2)
!514 = !DILocation(line: 0, scope: !168, inlinedAt: !515)
!515 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !509)
!516 = !DILocation(line: 24, column: 85, scope: !188, inlinedAt: !509, atomGroup: 4, atomRank: 2)
!517 = !DILocation(line: 24, column: 88, scope: !188, inlinedAt: !509, atomGroup: 4, atomRank: 1)
!518 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !515)
!519 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !515, atomGroup: 1, atomRank: 2)
!520 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !509, atomGroup: 5, atomRank: 2)
!521 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !509, atomGroup: 5, atomRank: 1)
!522 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !509)
!523 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !509)
!524 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !509)
!525 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !509)
!526 = !DILocation(line: 56, column: 77, scope: !527, inlinedAt: !497)
!527 = distinct !DILexicalBlock(scope: !79, file: !57, line: 56, column: 70)
!528 = !DILocation(line: 56, column: 82, scope: !527, inlinedAt: !497, atomGroup: 10, atomRank: 2)
!529 = !DILocation(line: 56, column: 86, scope: !527, inlinedAt: !497, atomGroup: 10, atomRank: 1)
!530 = !DILocation(line: 0, scope: !168, inlinedAt: !531)
!531 = distinct !DILocation(line: 56, column: 97, scope: !527, inlinedAt: !497)
!532 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !531)
!533 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !531, atomGroup: 1, atomRank: 2)
!534 = !DILocation(line: 56, column: 108, scope: !527, inlinedAt: !497, atomGroup: 12, atomRank: 2)
!535 = !DILocation(line: 56, column: 113, scope: !527, inlinedAt: !497, atomGroup: 12, atomRank: 1)
!536 = !DILocation(line: 0, scope: !168, inlinedAt: !537)
!537 = distinct !DILocation(line: 56, column: 115, scope: !527, inlinedAt: !497)
!538 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !537)
!539 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !537, atomGroup: 1, atomRank: 2)
!540 = !DILocation(line: 56, column: 131, scope: !527, inlinedAt: !497, atomGroup: 13, atomRank: 2)
!541 = !DILocation(line: 56, column: 113, scope: !527, inlinedAt: !497, atomGroup: 13, atomRank: 1)
!542 = !DILocation(line: 57, column: 5, scope: !543, inlinedAt: !497)
!543 = distinct !DILexicalBlock(scope: !79, file: !57, line: 57, column: 5)
!544 = !DILocation(line: 57, column: 5, scope: !543, inlinedAt: !497, atomGroup: 15, atomRank: 2)
!545 = !DILocation(line: 57, column: 5, scope: !543, inlinedAt: !497, atomGroup: 15, atomRank: 1)
!546 = !DILocation(line: 57, column: 13, scope: !543, inlinedAt: !497, atomGroup: 16, atomRank: 2)
!547 = !DILocation(line: 57, column: 13, scope: !543, inlinedAt: !497, atomGroup: 16, atomRank: 1)
!548 = !DILocation(line: 58, column: 5, scope: !88, inlinedAt: !497)
!549 = !DILocation(line: 58, column: 5, scope: !88, inlinedAt: !497, atomGroup: 18, atomRank: 2)
!550 = !DILocation(line: 58, column: 5, scope: !88, inlinedAt: !497, atomGroup: 18, atomRank: 1)
!551 = !DILocation(line: 58, column: 45, scope: !87, inlinedAt: !497, atomGroup: 19, atomRank: 2)
!552 = !DILocation(line: 0, scope: !87, inlinedAt: !497)
!553 = !DILocation(line: 58, column: 76, scope: !87, inlinedAt: !497)
!554 = !DILocation(line: 58, column: 128, scope: !555, inlinedAt: !497)
!555 = distinct !DILexicalBlock(scope: !556, file: !57, line: 58, column: 103)
!556 = distinct !DILexicalBlock(scope: !87, file: !57, line: 58, column: 103)
!557 = !DILocation(line: 58, column: 151, scope: !87, inlinedAt: !497)
!558 = !DILocation(line: 58, column: 178, scope: !87, inlinedAt: !497)
!559 = !DILocation(line: 58, column: 206, scope: !87, inlinedAt: !497)
!560 = !DILocation(line: 58, column: 237, scope: !87, inlinedAt: !497, atomGroup: 25, atomRank: 1)
!561 = !DILocation(line: 58, column: 249, scope: !87, inlinedAt: !497)
!562 = !DILocation(line: 58, column: 240, scope: !87, inlinedAt: !497)
!563 = !DILocation(line: 58, column: 346, scope: !87, inlinedAt: !497)
!564 = !DILocation(line: 61, column: 30, scope: !565)
!565 = distinct !DILexicalBlock(scope: !487, file: !57, line: 61, column: 26)
!566 = !DILocation(line: 61, column: 27, scope: !565, atomGroup: 1, atomRank: 2)
!567 = !DILocation(line: 61, column: 26, scope: !565, atomGroup: 1, atomRank: 1)
!568 = !DILocation(line: 62, column: 9, scope: !569)
!569 = distinct !DILexicalBlock(scope: !487, file: !57, line: 62, column: 5)
!570 = !DILocation(line: 62, column: 6, scope: !569, atomGroup: 3, atomRank: 2)
!571 = !DILocation(line: 62, column: 15, scope: !569, atomGroup: 3, atomRank: 1)
!572 = !DILocation(line: 62, column: 21, scope: !569)
!573 = !DILocation(line: 62, column: 27, scope: !569)
!574 = !DILocation(line: 62, column: 27, scope: !569, atomGroup: 4, atomRank: 2)
!575 = !DILocation(line: 62, column: 30, scope: !569, atomGroup: 4, atomRank: 1)
!576 = !DILocation(line: 62, column: 42, scope: !569)
!577 = !DILocation(line: 62, column: 37, scope: !569, atomGroup: 5, atomRank: 2)
!578 = !DILocation(line: 62, column: 48, scope: !569, atomGroup: 5, atomRank: 1)
!579 = !DILocation(line: 63, column: 25, scope: !580)
!580 = distinct !DILexicalBlock(scope: !569, file: !57, line: 62, column: 59)
!581 = !DILocation(line: 63, column: 10, scope: !580, atomGroup: 7, atomRank: 2)
!582 = !DILocation(line: 63, column: 37, scope: !583, atomGroup: 8, atomRank: 2)
!583 = distinct !DILexicalBlock(scope: !580, file: !57, line: 63, column: 36)
!584 = !DILocation(line: 63, column: 43, scope: !583, atomGroup: 8, atomRank: 1)
!585 = !DILocation(line: 0, scope: !168, inlinedAt: !586)
!586 = distinct !DILocation(line: 63, column: 45, scope: !583)
!587 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !586)
!588 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !586, atomGroup: 1, atomRank: 2)
!589 = !DILocation(line: 63, column: 66, scope: !583)
!590 = !DILocation(line: 63, column: 61, scope: !583, atomGroup: 9, atomRank: 2)
!591 = !DILocation(line: 63, column: 43, scope: !583, atomGroup: 9, atomRank: 1)
!592 = !DILocation(line: 64, column: 3, scope: !580)
!593 = !DILocation(line: 64, column: 37, scope: !580, atomGroup: 11, atomRank: 1)
!594 = !DILocation(line: 65, column: 29, scope: !580)
!595 = !DILocation(line: 65, column: 47, scope: !580)
!596 = !DILocation(line: 65, column: 64, scope: !580)
!597 = !DILocation(line: 65, column: 89, scope: !580)
!598 = !DILocation(line: 65, column: 3, scope: !580)
!599 = !DILocation(line: 67, column: 14, scope: !600, atomGroup: 12, atomRank: 1)
!600 = distinct !DILexicalBlock(scope: !487, file: !57, line: 67, column: 5)
!601 = !DILocation(line: 67, column: 26, scope: !600)
!602 = !DILocation(line: 67, column: 21, scope: !600, atomGroup: 13, atomRank: 2)
!603 = !DILocation(line: 67, column: 32, scope: !600, atomGroup: 13, atomRank: 1)
!604 = !DILocation(line: 67, column: 43, scope: !600)
!605 = !DILocation(line: 68, column: 1, scope: !487, atomGroup: 15, atomRank: 1)
!606 = !DISubprogram(name: "BtlChange_RequestChara", scope: !57, file: !57, line: 12, type: !607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = !DISubroutineType(types: !608)
!608 = !{null, !7, !7, !7, !7, !7, !7, !7}
!609 = !DISubprogram(name: "BtlChange_SetReady", scope: !57, file: !57, line: 12, type: !610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!610 = !DISubroutineType(types: !611)
!611 = !{null, !7}
!612 = distinct !DISubprogram(name: "Port_BodyChangeBeforeLoaded", scope: !57, file: !57, line: 75, type: !613, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !615, keyInstructions: true)
!613 = !DISubroutineType(types: !614)
!614 = !{null, !5}
!615 = !{!616, !617, !618}
!616 = !DILocalVariable(name: "actor", arg: 1, scope: !612, file: !57, line: 75, type: !5)
!617 = !DILocalVariable(name: "side", scope: !612, file: !57, line: 76, type: !9)
!618 = !DILocalVariable(name: "m", scope: !612, file: !57, line: 76, type: !13)
!619 = !DILocation(line: 0, scope: !612)
!620 = !DILocation(line: 0, scope: !168, inlinedAt: !621)
!621 = distinct !DILocation(line: 76, column: 11, scope: !612)
!622 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !621, atomGroup: 1, atomRank: 2)
!623 = !DILocation(line: 77, column: 9, scope: !624)
!624 = distinct !DILexicalBlock(scope: !612, file: !57, line: 77, column: 5)
!625 = !DILocation(line: 77, column: 6, scope: !624, atomGroup: 2, atomRank: 2)
!626 = !DILocation(line: 77, column: 15, scope: !624, atomGroup: 2, atomRank: 1)
!627 = !DILocation(line: 0, scope: !188, inlinedAt: !628)
!628 = distinct !DILocation(line: 77, column: 20, scope: !624)
!629 = !DILocation(line: 0, scope: !168, inlinedAt: !630)
!630 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !628)
!631 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !630)
!632 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !630, atomGroup: 1, atomRank: 2)
!633 = !DILocation(line: 0, scope: !168, inlinedAt: !634)
!634 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !628)
!635 = !DILocation(line: 24, column: 85, scope: !188, inlinedAt: !628, atomGroup: 4, atomRank: 2)
!636 = !DILocation(line: 24, column: 88, scope: !188, inlinedAt: !628, atomGroup: 4, atomRank: 1)
!637 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !634)
!638 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !634, atomGroup: 1, atomRank: 2)
!639 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !628, atomGroup: 5, atomRank: 2)
!640 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !628, atomGroup: 5, atomRank: 1)
!641 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !628)
!642 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !628)
!643 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !628)
!644 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !628)
!645 = !DILocation(line: 78, column: 14, scope: !646)
!646 = distinct !DILexicalBlock(scope: !612, file: !57, line: 78, column: 5)
!647 = !DILocation(line: 78, column: 9, scope: !646, atomGroup: 6, atomRank: 2)
!648 = !DILocation(line: 0, scope: !168, inlinedAt: !649)
!649 = distinct !DILocation(line: 78, column: 22, scope: !646)
!650 = !DILocation(line: 78, column: 20, scope: !646, atomGroup: 6, atomRank: 1)
!651 = !DILocation(line: 78, column: 56, scope: !646, atomGroup: 8, atomRank: 1)
!652 = !DILocation(line: 78, column: 53, scope: !646)
!653 = !DILocation(line: 79, column: 14, scope: !654)
!654 = distinct !DILexicalBlock(scope: !612, file: !57, line: 79, column: 5)
!655 = !DILocation(line: 79, column: 9, scope: !654, atomGroup: 9, atomRank: 2)
!656 = !DILocation(line: 79, column: 20, scope: !654, atomGroup: 9, atomRank: 1)
!657 = !DILocation(line: 0, scope: !168, inlinedAt: !658)
!658 = distinct !DILocation(line: 79, column: 33, scope: !654)
!659 = !DILocation(line: 79, column: 67, scope: !654, atomGroup: 12, atomRank: 1)
!660 = !DILocation(line: 79, column: 64, scope: !654)
!661 = !DILocation(line: 80, column: 1, scope: !612, atomGroup: 13, atomRank: 1)
!662 = distinct !DISubprogram(name: "Port_BodyChangeLoaded", scope: !57, file: !57, line: 84, type: !613, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !663, keyInstructions: true)
!663 = !{!664, !665}
!664 = !DILocalVariable(name: "actor", arg: 1, scope: !662, file: !57, line: 84, type: !5)
!665 = !DILocalVariable(name: "side", scope: !662, file: !57, line: 85, type: !9)
!666 = !DILocation(line: 0, scope: !662)
!667 = !DILocation(line: 0, scope: !168, inlinedAt: !668)
!668 = distinct !DILocation(line: 85, column: 11, scope: !662)
!669 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !668, atomGroup: 1, atomRank: 2)
!670 = !DILocation(line: 85, column: 32, scope: !671, atomGroup: 2, atomRank: 1)
!671 = distinct !DILexicalBlock(scope: !662, file: !57, line: 85, column: 26)
!672 = !DILocation(line: 86, column: 5, scope: !673)
!673 = distinct !DILexicalBlock(scope: !662, file: !57, line: 86, column: 5)
!674 = !DILocation(line: 86, column: 5, scope: !673, atomGroup: 5, atomRank: 2)
!675 = !DILocation(line: 86, column: 22, scope: !673, atomGroup: 5, atomRank: 1)
!676 = !DILocation(line: 0, scope: !168, inlinedAt: !677)
!677 = distinct !DILocation(line: 86, column: 24, scope: !673)
!678 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !677)
!679 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !677, atomGroup: 1, atomRank: 2)
!680 = !DILocation(line: 86, column: 41, scope: !673)
!681 = !DILocation(line: 86, column: 39, scope: !673, atomGroup: 6, atomRank: 2)
!682 = !DILocation(line: 86, column: 22, scope: !673, atomGroup: 6, atomRank: 1)
!683 = !DILocation(line: 86, column: 90, scope: !684)
!684 = distinct !DILexicalBlock(scope: !673, file: !57, line: 86, column: 58)
!685 = !DILocation(line: 86, column: 122, scope: !684)
!686 = !DILocalVariable(name: "side", arg: 1, scope: !687, file: !57, line: 69, type: !9)
!687 = distinct !DISubprogram(name: "publish", scope: !57, file: !57, line: 69, type: !688, scopeLine: 69, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !690, keyInstructions: true)
!688 = !DISubroutineType(types: !689)
!689 = !{null, !9, !9, !405, !9}
!690 = !{!686, !691, !692, !693, !694, !695}
!691 = !DILocalVariable(name: "slot", arg: 2, scope: !687, file: !57, line: 69, type: !9)
!692 = !DILocalVariable(name: "m", arg: 3, scope: !687, file: !57, line: 69, type: !405)
!693 = !DILocalVariable(name: "restrictAbilities", arg: 4, scope: !687, file: !57, line: 69, type: !9)
!694 = !DILocalVariable(name: "p", scope: !687, file: !57, line: 70, type: !5)
!695 = !DILocalVariable(name: "dst", scope: !687, file: !57, line: 70, type: !13)
!696 = !DILocation(line: 0, scope: !687, inlinedAt: !697)
!697 = distinct !DILocation(line: 86, column: 59, scope: !684)
!698 = !DILocation(line: 70, column: 9, scope: !687, inlinedAt: !697, atomGroup: 1, atomRank: 2)
!699 = !DILocation(line: 70, column: 45, scope: !700, inlinedAt: !697, atomGroup: 2, atomRank: 2)
!700 = distinct !DILexicalBlock(scope: !687, file: !57, line: 70, column: 44)
!701 = !DILocation(line: 70, column: 46, scope: !700, inlinedAt: !697, atomGroup: 2, atomRank: 1)
!702 = !DILocation(line: 0, scope: !168, inlinedAt: !703)
!703 = distinct !DILocation(line: 70, column: 48, scope: !700, inlinedAt: !697)
!704 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !703)
!705 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !703, atomGroup: 1, atomRank: 2)
!706 = !DILocation(line: 70, column: 59, scope: !700, inlinedAt: !697, atomGroup: 3, atomRank: 2)
!707 = !DILocation(line: 0, scope: !188, inlinedAt: !708)
!708 = distinct !DILocation(line: 70, column: 77, scope: !687, inlinedAt: !697)
!709 = !DILocation(line: 0, scope: !168, inlinedAt: !710)
!710 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !708)
!711 = !DILocation(line: 0, scope: !168, inlinedAt: !712)
!712 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !708)
!713 = !DILocation(line: 70, column: 46, scope: !700, inlinedAt: !697, atomGroup: 3, atomRank: 1)
!714 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !712)
!715 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !712, atomGroup: 1, atomRank: 2)
!716 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !708, atomGroup: 5, atomRank: 2)
!717 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !708, atomGroup: 5, atomRank: 1)
!718 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !708)
!719 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !708)
!720 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !708)
!721 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !708)
!722 = !DILocation(line: 71, column: 7, scope: !687, inlinedAt: !697, atomGroup: 8, atomRank: 1)
!723 = !DILocation(line: 71, column: 21, scope: !687, inlinedAt: !697)
!724 = !DILocation(line: 71, column: 26, scope: !687, inlinedAt: !697, atomGroup: 9, atomRank: 1)
!725 = !DILocation(line: 72, column: 1, scope: !687, inlinedAt: !697)
!726 = !DILocation(line: 86, column: 146, scope: !684, atomGroup: 7, atomRank: 1)
!727 = !DILocation(line: 86, column: 149, scope: !684, atomGroup: 8, atomRank: 1)
!728 = !DILocation(line: 87, column: 9, scope: !729)
!729 = distinct !DILexicalBlock(scope: !662, file: !57, line: 87, column: 5)
!730 = !DILocation(line: 87, column: 6, scope: !729, atomGroup: 9, atomRank: 2)
!731 = !DILocation(line: 87, column: 5, scope: !729, atomGroup: 9, atomRank: 1)
!732 = !DILocation(line: 88, column: 14, scope: !733)
!733 = distinct !DILexicalBlock(scope: !662, file: !57, line: 88, column: 5)
!734 = !DILocation(line: 88, column: 9, scope: !733, atomGroup: 11, atomRank: 2)
!735 = !DILocation(line: 88, column: 9, scope: !733, atomGroup: 11, atomRank: 1)
!736 = !DILocation(line: 88, column: 38, scope: !737)
!737 = distinct !DILexicalBlock(scope: !733, file: !57, line: 88, column: 21)
!738 = !DILocation(line: 0, scope: !687, inlinedAt: !739)
!739 = distinct !DILocation(line: 88, column: 22, scope: !737)
!740 = !DILocation(line: 70, column: 9, scope: !687, inlinedAt: !739, atomGroup: 1, atomRank: 2)
!741 = !DILocation(line: 70, column: 45, scope: !700, inlinedAt: !739, atomGroup: 2, atomRank: 2)
!742 = !DILocation(line: 70, column: 46, scope: !700, inlinedAt: !739, atomGroup: 2, atomRank: 1)
!743 = !DILocation(line: 0, scope: !168, inlinedAt: !744)
!744 = distinct !DILocation(line: 70, column: 48, scope: !700, inlinedAt: !739)
!745 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !744)
!746 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !744, atomGroup: 1, atomRank: 2)
!747 = !DILocation(line: 70, column: 59, scope: !700, inlinedAt: !739, atomGroup: 3, atomRank: 2)
!748 = !DILocation(line: 0, scope: !188, inlinedAt: !749)
!749 = distinct !DILocation(line: 70, column: 77, scope: !687, inlinedAt: !739)
!750 = !DILocation(line: 0, scope: !168, inlinedAt: !751)
!751 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !749)
!752 = !DILocation(line: 0, scope: !168, inlinedAt: !753)
!753 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !749)
!754 = !DILocation(line: 70, column: 46, scope: !700, inlinedAt: !739, atomGroup: 3, atomRank: 1)
!755 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !753)
!756 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !753, atomGroup: 1, atomRank: 2)
!757 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !749, atomGroup: 5, atomRank: 2)
!758 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !749, atomGroup: 5, atomRank: 1)
!759 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !749)
!760 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !749)
!761 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !749)
!762 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !749)
!763 = !DILocation(line: 71, column: 7, scope: !687, inlinedAt: !739, atomGroup: 8, atomRank: 1)
!764 = !DILocation(line: 71, column: 21, scope: !687, inlinedAt: !739)
!765 = !DILocation(line: 71, column: 26, scope: !687, inlinedAt: !739, atomGroup: 9, atomRank: 1)
!766 = !DILocation(line: 72, column: 1, scope: !687, inlinedAt: !739)
!767 = !DILocation(line: 88, column: 73, scope: !737)
!768 = !DILocation(line: 88, column: 73, scope: !737, atomGroup: 12, atomRank: 2)
!769 = !DILocation(line: 88, column: 73, scope: !737, atomGroup: 12, atomRank: 1)
!770 = !DILocation(line: 88, column: 77, scope: !737)
!771 = !DILocation(line: 89, column: 14, scope: !772)
!772 = distinct !DILexicalBlock(scope: !662, file: !57, line: 89, column: 5)
!773 = !DILocation(line: 89, column: 9, scope: !772, atomGroup: 13, atomRank: 2)
!774 = !DILocation(line: 89, column: 20, scope: !772, atomGroup: 13, atomRank: 1)
!775 = !DILocation(line: 90, column: 14, scope: !776)
!776 = distinct !DILexicalBlock(scope: !772, file: !57, line: 89, column: 32)
!777 = !DILocation(line: 90, column: 24, scope: !776)
!778 = !DILocation(line: 0, scope: !687, inlinedAt: !779)
!779 = distinct !DILocation(line: 90, column: 3, scope: !776)
!780 = !DILocation(line: 70, column: 9, scope: !687, inlinedAt: !779, atomGroup: 1, atomRank: 2)
!781 = !DILocation(line: 70, column: 45, scope: !700, inlinedAt: !779, atomGroup: 2, atomRank: 2)
!782 = !DILocation(line: 70, column: 46, scope: !700, inlinedAt: !779, atomGroup: 2, atomRank: 1)
!783 = !DILocation(line: 0, scope: !168, inlinedAt: !784)
!784 = distinct !DILocation(line: 70, column: 48, scope: !700, inlinedAt: !779)
!785 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !784)
!786 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !784, atomGroup: 1, atomRank: 2)
!787 = !DILocation(line: 70, column: 59, scope: !700, inlinedAt: !779, atomGroup: 3, atomRank: 2)
!788 = !DILocation(line: 0, scope: !188, inlinedAt: !789)
!789 = distinct !DILocation(line: 70, column: 77, scope: !687, inlinedAt: !779)
!790 = !DILocation(line: 0, scope: !168, inlinedAt: !791)
!791 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !789)
!792 = !DILocation(line: 0, scope: !168, inlinedAt: !793)
!793 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !789)
!794 = !DILocation(line: 70, column: 46, scope: !700, inlinedAt: !779, atomGroup: 3, atomRank: 1)
!795 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !793)
!796 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !793, atomGroup: 1, atomRank: 2)
!797 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !789, atomGroup: 5, atomRank: 2)
!798 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !789, atomGroup: 5, atomRank: 1)
!799 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !789)
!800 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !789)
!801 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !789)
!802 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !789)
!803 = !DILocation(line: 71, column: 7, scope: !687, inlinedAt: !779, atomGroup: 8, atomRank: 1)
!804 = !DILocation(line: 71, column: 21, scope: !687, inlinedAt: !779)
!805 = !DILocation(line: 71, column: 26, scope: !687, inlinedAt: !779, atomGroup: 9, atomRank: 1)
!806 = !DILocation(line: 72, column: 1, scope: !687, inlinedAt: !779)
!807 = !DILocation(line: 90, column: 66, scope: !776)
!808 = !DILocation(line: 0, scope: !687, inlinedAt: !809)
!809 = distinct !DILocation(line: 90, column: 50, scope: !776)
!810 = !DILocation(line: 70, column: 9, scope: !687, inlinedAt: !809, atomGroup: 1, atomRank: 2)
!811 = !DILocation(line: 70, column: 45, scope: !700, inlinedAt: !809, atomGroup: 2, atomRank: 2)
!812 = !DILocation(line: 70, column: 46, scope: !700, inlinedAt: !809, atomGroup: 2, atomRank: 1)
!813 = !DILocation(line: 0, scope: !168, inlinedAt: !814)
!814 = distinct !DILocation(line: 70, column: 48, scope: !700, inlinedAt: !809)
!815 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !814)
!816 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !814, atomGroup: 1, atomRank: 2)
!817 = !DILocation(line: 70, column: 59, scope: !700, inlinedAt: !809, atomGroup: 3, atomRank: 2)
!818 = !DILocation(line: 0, scope: !188, inlinedAt: !819)
!819 = distinct !DILocation(line: 70, column: 77, scope: !687, inlinedAt: !809)
!820 = !DILocation(line: 0, scope: !168, inlinedAt: !821)
!821 = distinct !DILocation(line: 24, column: 44, scope: !188, inlinedAt: !819)
!822 = !DILocation(line: 0, scope: !168, inlinedAt: !823)
!823 = distinct !DILocation(line: 24, column: 62, scope: !188, inlinedAt: !819)
!824 = !DILocation(line: 70, column: 46, scope: !700, inlinedAt: !809, atomGroup: 3, atomRank: 1)
!825 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !823)
!826 = !DILocation(line: 22, column: 38, scope: !168, inlinedAt: !823, atomGroup: 1, atomRank: 2)
!827 = !DILocation(line: 24, column: 94, scope: !188, inlinedAt: !819, atomGroup: 5, atomRank: 2)
!828 = !DILocation(line: 24, column: 100, scope: !188, inlinedAt: !819, atomGroup: 5, atomRank: 1)
!829 = !DILocation(line: 24, column: 130, scope: !188, inlinedAt: !819)
!830 = !DILocation(line: 24, column: 137, scope: !188, inlinedAt: !819)
!831 = !DILocation(line: 24, column: 141, scope: !188, inlinedAt: !819)
!832 = !DILocation(line: 24, column: 136, scope: !188, inlinedAt: !819)
!833 = !DILocation(line: 71, column: 7, scope: !687, inlinedAt: !809, atomGroup: 8, atomRank: 1)
!834 = !DILocation(line: 71, column: 21, scope: !687, inlinedAt: !809)
!835 = !DILocation(line: 71, column: 26, scope: !687, inlinedAt: !809, atomGroup: 9, atomRank: 1)
!836 = !DILocation(line: 72, column: 1, scope: !687, inlinedAt: !809)
!837 = !DILocation(line: 90, column: 101, scope: !776)
!838 = !DILocation(line: 90, column: 101, scope: !776, atomGroup: 15, atomRank: 2)
!839 = !DILocation(line: 90, column: 101, scope: !776, atomGroup: 15, atomRank: 1)
!840 = !DILocation(line: 91, column: 3, scope: !776)
!841 = !DILocation(line: 92, column: 33, scope: !776)
!842 = !DILocation(line: 92, column: 18, scope: !776)
!843 = !DILocation(line: 92, column: 3, scope: !776)
!844 = !DILocation(line: 92, column: 46, scope: !776)
!845 = !DILocation(line: 93, column: 34, scope: !776)
!846 = !DILocation(line: 93, column: 19, scope: !776)
!847 = !DILocation(line: 93, column: 3, scope: !776)
!848 = !DILocation(line: 93, column: 48, scope: !776)
!849 = !DILocation(line: 94, column: 12, scope: !776)
!850 = !DILocation(line: 94, column: 135, scope: !776)
!851 = !DILocation(line: 94, column: 145, scope: !776)
!852 = !DILocation(line: 94, column: 3, scope: !776)
!853 = !DILocation(line: 95, column: 12, scope: !776, atomGroup: 16, atomRank: 1)
!854 = !DILocation(line: 96, column: 2, scope: !776)
!855 = !DILocation(line: 97, column: 1, scope: !662, atomGroup: 17, atomRank: 1)
!856 = !DISubprogram(name: "BtlChange_SetDone", scope: !57, file: !57, line: 12, type: !610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = !DISubprogram(name: "BtlAct_Request", scope: !57, file: !57, line: 13, type: !858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!858 = !DISubroutineType(types: !859)
!859 = !{null, !5, !7}
!860 = !DISubprogram(name: "BtlChar_SetFlag", scope: !57, file: !57, line: 13, type: !858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!861 = !DISubprogram(name: "__mingw_vfprintf", scope: !451, file: !451, line: 179, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!862 = !DISubroutineType(types: !863)
!863 = !{!9, !864, !865, !866}
!864 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !454)
!865 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !467)
!866 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !867, line: 31, baseType: !868)
!867 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!868 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !867, line: 24, baseType: !474)
!869 = !DISubprogram(name: "getenv", scope: !870, file: !870, line: 441, type: !871, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!870 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!871 = !DISubroutineType(types: !872)
!872 = !{!459, !467}
!873 = !DISubprogram(name: "BtlSeq_GetState", scope: !57, file: !57, line: 54, type: !874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!874 = !DISubroutineType(types: !875)
!875 = !{!9}
!876 = !DISubprogram(name: "BtlCtrl_UseTechnique", scope: !57, file: !57, line: 54, type: !877, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!877 = !DISubroutineType(types: !878)
!878 = !{!9, !9, !9}
!879 = !DISubprogram(name: "BtlAct_GetTechniqueAction", scope: !57, file: !57, line: 54, type: !169, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!880 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !57, file: !57, line: 54, type: !881, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!881 = !DISubroutineType(types: !882)
!882 = !{null, !5, !9}
!883 = !DISubprogram(name: "BtlAct_SetQueue", scope: !57, file: !57, line: 54, type: !884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!884 = !DISubroutineType(types: !885)
!885 = !{null, !5, !113, !9}
