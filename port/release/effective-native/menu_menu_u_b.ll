; ModuleID = '/src/src/menu/menu_u_b.c'
source_filename = "/src/src/menu/menu_u_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.USimTrain = type { i32, i32, i32, i32, i32, i32 }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }

@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gSimRockRank = external local_unnamed_addr global i32, align 4
@gSimTrain1 = external local_unnamed_addr global [5 x %struct.USimTrain], align 16
@gSimRockSpeed = external local_unnamed_addr global i32, align 4
@gSimRockLeft = external local_unnamed_addr global i32, align 4
@gSimRockHits = external local_unnamed_addr global i32, align 4
@gSimRockX = external local_unnamed_addr global i32, align 4
@gSimRockFlags = external local_unnamed_addr global i8, align 1
@.str = private unnamed_addr constant [10 x i8] c"mc_rock00\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [13 x i8] c"mc_lose_text\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [15 x i8] c"mc_count_num00\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [15 x i8] c"mc_count_num01\00", align 1, !dbg !17

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @SimEv32(ptr noundef %0) local_unnamed_addr #0 !dbg !30 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !135
    #dbg_assign(i1 poison, !111, !DIExpression(), !135, ptr %2, !DIExpression(), !136)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !137
    #dbg_assign(i1 poison, !117, !DIExpression(), !137, ptr %3, !DIExpression(), !136)
    #dbg_value(ptr %0, !110, !DIExpression(), !136)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !138
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !139
    #dbg_value(i32 0, !126, !DIExpression(), !136)
    #dbg_value(i32 poison, !127, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !136)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2920, !dbg !140
  %5 = load i32, ptr %4, align 4, !dbg !141
  switch i32 %5, label %254 [
    i32 0, label %6
    i32 1, label %11
    i32 2, label %20
    i32 3, label %25
    i32 4, label %32
    i32 5, label %40
    i32 6, label %46
    i32 7, label %51
    i32 8, label %69
    i32 9, label %75
    i32 10, label %80
    i32 11, label %87
    i32 12, label %137
    i32 13, label %160
    i32 14, label %170
    i32 15, label %179
    i32 16, label %194
    i32 17, label %210
    i32 18, label %223
    i32 19, label %229
    i32 20, label %235
    i32 21, label %240
    i32 22, label %252
  ], !dbg !142

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2936, !dbg !143
  store i32 11, ptr %7, align 4, !dbg !144
  tail call void @SimDay_Cmd(i32 noundef 5) #4, !dbg !145
  %8 = load i32, ptr %4, align 4, !dbg !146
  %9 = add nsw i32 %8, 1, !dbg !147
  store i32 %9, ptr %4, align 4, !dbg !148
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !149
  store i32 0, ptr %10, align 4, !dbg !150
  br label %254, !dbg !151

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !152
  store i32 98, ptr %12, align 4, !dbg !153
  %13 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 23) #4, !dbg !154
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !155
  %15 = load i32, ptr %14, align 4, !dbg !156
  %16 = or i32 %15, 128, !dbg !157
  store i32 %16, ptr %14, align 4, !dbg !158
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !159
  store i32 0, ptr %17, align 4, !dbg !160
  %18 = load i32, ptr %4, align 4, !dbg !161
  %19 = add nsw i32 %18, 1, !dbg !162
  store i32 %19, ptr %4, align 4, !dbg !163
  br label %254, !dbg !164

20:                                               ; preds = %1
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !165
  store i32 -1, ptr %21, align 4, !dbg !166
  tail call void @SimDay_Cmd(i32 noundef 25) #4, !dbg !167
  %22 = load i32, ptr %4, align 4, !dbg !168
  %23 = add nsw i32 %22, 1, !dbg !169
  store i32 %23, ptr %4, align 4, !dbg !170
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !171
  store i32 0, ptr %24, align 4, !dbg !172
  br label %254, !dbg !173

25:                                               ; preds = %1
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !174
  store i32 -1, ptr %26, align 4, !dbg !175
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 2936, !dbg !176
  store i32 2, ptr %27, align 4, !dbg !177
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 2940, !dbg !178
  store i32 0, ptr %28, align 4, !dbg !179
  tail call void @SimDay_Cmd(i32 noundef 5) #4, !dbg !180
  %29 = load i32, ptr %4, align 4, !dbg !181
  %30 = add nsw i32 %29, 1, !dbg !182
  store i32 %30, ptr %4, align 4, !dbg !183
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !184
  store i32 0, ptr %31, align 4, !dbg !185
  br label %254, !dbg !186

32:                                               ; preds = %1
  tail call void @SimDay_Cmd(i32 noundef 6) #4, !dbg !187
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !188
  store i32 184, ptr %33, align 4, !dbg !189
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !190
  %35 = load i32, ptr %34, align 4, !dbg !191
  %36 = or i32 %35, 128, !dbg !192
  store i32 %36, ptr %34, align 4, !dbg !193
  %37 = load i32, ptr %4, align 4, !dbg !194
  %38 = add nsw i32 %37, 1, !dbg !195
  store i32 %38, ptr %4, align 4, !dbg !196
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !197
  store i32 0, ptr %39, align 4, !dbg !198
  br label %254, !dbg !199

40:                                               ; preds = %1
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !200
  store i32 185, ptr %41, align 4, !dbg !201
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !202
  %43 = load i32, ptr %42, align 4, !dbg !203
  %44 = or i32 %43, 128, !dbg !204
  store i32 %44, ptr %42, align 4, !dbg !205
  store i32 6, ptr %4, align 4, !dbg !206
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !207
  store i32 0, ptr %45, align 4, !dbg !208
  br label %254, !dbg !209

46:                                               ; preds = %1
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !210
  store i32 186, ptr %47, align 4, !dbg !211
  tail call void @SimDay_Cmd(i32 noundef 17) #4, !dbg !212
  %48 = load i32, ptr %4, align 4, !dbg !213
  %49 = add nsw i32 %48, 1, !dbg !214
  store i32 %49, ptr %4, align 4, !dbg !215
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !216
  store i32 0, ptr %50, align 4, !dbg !217
  br label %254, !dbg !218

51:                                               ; preds = %1
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !219
  store i32 -1, ptr %52, align 4, !dbg !220
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 2956, !dbg !221
  %54 = load i32, ptr %53, align 4, !dbg !221
  %55 = icmp eq i32 %54, 0, !dbg !223
  br i1 %55, label %56, label %58, !dbg !224

56:                                               ; preds = %51
  store i32 19, ptr %4, align 4, !dbg !225
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !227
  store i32 0, ptr %57, align 4, !dbg !228
  br label %254, !dbg !229

58:                                               ; preds = %51
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 2948, !dbg !230
  %60 = load i32, ptr %59, align 4, !dbg !232
  store i32 %60, ptr @gSimRockRank, align 4, !dbg !233
  %61 = sext i32 %60 to i64, !dbg !234
  %62 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain1, i64 %61, !dbg !234
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 4, !dbg !235
  %64 = load i32, ptr %63, align 4, !dbg !235
  %65 = mul nsw i32 %64, 3, !dbg !236
  %66 = add nsw i32 %65, 3, !dbg !237
  store i32 %66, ptr @gSimRockSpeed, align 4, !dbg !238
  %67 = load i32, ptr %62, align 8, !dbg !239
  store i32 %67, ptr @gSimRockLeft, align 4, !dbg !240
  store i32 0, ptr @gSimRockHits, align 4, !dbg !241
  store i32 0, ptr @gSimRockX, align 4, !dbg !242
  store i8 0, ptr @gSimRockFlags, align 1, !dbg !243
  store i32 8, ptr %4, align 4, !dbg !244
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !245
  store i32 0, ptr %68, align 4, !dbg !246
  br label %254

69:                                               ; preds = %1
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !247
  store i32 188, ptr %70, align 4, !dbg !248
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !249
  %72 = load i32, ptr %71, align 4, !dbg !250
  %73 = or i32 %72, 128, !dbg !251
  store i32 %73, ptr %71, align 4, !dbg !252
  store i32 9, ptr %4, align 4, !dbg !253
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !254
  store i32 0, ptr %74, align 4, !dbg !255
  br label %254, !dbg !256

75:                                               ; preds = %1
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68577) #4, !dbg !257
  tail call void @Bgm_Stop() #4, !dbg !258
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !259
  store i32 189, ptr %76, align 4, !dbg !260
  tail call void @SimDay_Cmd(i32 noundef 55) #4, !dbg !261
  %77 = load i32, ptr %4, align 4, !dbg !262
  %78 = add nsw i32 %77, 1, !dbg !263
  store i32 %78, ptr %4, align 4, !dbg !264
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !265
  store i32 0, ptr %79, align 4, !dbg !266
  br label %254, !dbg !267

80:                                               ; preds = %1
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !268
  %82 = load i32, ptr %81, align 4, !dbg !268
  %83 = and i32 %82, 1, !dbg !270
  %84 = icmp eq i32 %83, 0, !dbg !271
  br i1 %84, label %254, label %85, !dbg !272

85:                                               ; preds = %80
  store i32 11, ptr %4, align 4, !dbg !273
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !275
  store i32 0, ptr %86, align 4, !dbg !276
  br label %254, !dbg !277

87:                                               ; preds = %1
  %88 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !278
    #dbg_value(i32 %88, !127, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !136)
  %89 = and i32 %88, 512, !dbg !279
    #dbg_value(i32 %89, !127, !DIExpression(), !136)
  %90 = load i8, ptr @gSimRockFlags, align 1, !dbg !280
    #dbg_value(i8 %90, !282, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !288)
    #dbg_value(i32 1, !287, !DIExpression(), !288)
  %91 = and i8 %90, 1, !dbg !290
  %92 = icmp eq i8 %91, 0, !dbg !291
  %93 = icmp ne i32 %89, 0
  %94 = select i1 %92, i1 %93, i1 false, !dbg !292
  br i1 %94, label %95, label %99, !dbg !292

95:                                               ; preds = %87
  tail call void @SimDay_Cmd(i32 noundef 56) #4, !dbg !293
  %96 = load i8, ptr @gSimRockFlags, align 1, !dbg !295
  %97 = or i8 %96, 1, !dbg !296
  store i8 %97, ptr @gSimRockFlags, align 1, !dbg !297
  %98 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 33) #4, !dbg !298
  br label %99, !dbg !299

99:                                               ; preds = %95, %87
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !300
  %101 = load i32, ptr %100, align 4, !dbg !300
  %102 = and i32 %101, 32, !dbg !302
  %103 = icmp eq i32 %102, 0, !dbg !303
  br i1 %103, label %107, label %104, !dbg !304

104:                                              ; preds = %99
  %105 = load i8, ptr @gSimRockFlags, align 1, !dbg !305
  %106 = and i8 %105, -2, !dbg !307
  store i8 %106, ptr @gSimRockFlags, align 1, !dbg !308
  br label %107, !dbg !309

107:                                              ; preds = %104, %99
  %108 = and i32 %101, 16, !dbg !310
  %109 = icmp ne i32 %108, 0, !dbg !312
  %110 = load i32, ptr @gSimRockX, align 4, !dbg !313
  %111 = add i32 %110, 412
  %112 = icmp ult i32 %111, 71
  %113 = select i1 %109, i1 %112, i1 false, !dbg !314
  br i1 %113, label %114, label %124, !dbg !314

114:                                              ; preds = %107
  tail call void @SimDay_Cmd(i32 noundef 57) #4, !dbg !315
  %115 = load i32, ptr %4, align 4, !dbg !319
  %116 = add nsw i32 %115, 1, !dbg !320
  store i32 %116, ptr %4, align 4, !dbg !321
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !322
  store i32 0, ptr %117, align 4, !dbg !323
  %118 = load i8, ptr @gSimRockFlags, align 1, !dbg !324
  %119 = and i8 %118, -2, !dbg !325
  store i8 %119, ptr @gSimRockFlags, align 1, !dbg !326
  %120 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 34) #4, !dbg !327
  %121 = load i32, ptr @gSimRockHits, align 4, !dbg !328
  %122 = add nsw i32 %121, 1, !dbg !329
  store i32 %122, ptr @gSimRockHits, align 4, !dbg !330
  %123 = load i32, ptr @gSimRockX, align 4, !dbg !313
  br label %124, !dbg !331

124:                                              ; preds = %114, %107
  %125 = phi i32 [ %110, %107 ], [ %123, %114 ], !dbg !313
  %126 = load i32, ptr @gSimRockSpeed, align 4, !dbg !332
  %127 = sub nsw i32 %125, %126, !dbg !333
  store i32 %127, ptr @gSimRockX, align 4, !dbg !334
  %128 = icmp slt i32 %127, -700, !dbg !335
  br i1 %128, label %129, label %254, !dbg !337

129:                                              ; preds = %124
  %130 = load i32, ptr @gSimRockLeft, align 4, !dbg !338
  %131 = icmp eq i32 %130, 0, !dbg !341
  br i1 %131, label %135, label %132, !dbg !342

132:                                              ; preds = %129
  store i32 0, ptr @gSimRockX, align 4, !dbg !343
  %133 = add nsw i32 %130, -1, !dbg !344
  store i32 %133, ptr @gSimRockLeft, align 4, !dbg !345
  %134 = icmp eq i32 %133, 0, !dbg !346
  br i1 %134, label %135, label %254, !dbg !347

135:                                              ; preds = %132, %129
  store i32 13, ptr %4, align 4, !dbg !348
  %136 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !350
  store i32 0, ptr %136, align 4, !dbg !351
  br label %254, !dbg !352

137:                                              ; preds = %1
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !353
  %139 = load i32, ptr %138, align 4, !dbg !353
  %140 = and i32 %139, 4, !dbg !355
  %141 = icmp eq i32 %140, 0, !dbg !356
  br i1 %141, label %254, label %142, !dbg !357

142:                                              ; preds = %137
  store i32 0, ptr @gSimRockX, align 4, !dbg !358
  %143 = load i32, ptr @gSimRockLeft, align 4, !dbg !360
  %144 = add nsw i32 %143, -1, !dbg !361
  store i32 %144, ptr @gSimRockLeft, align 4, !dbg !362
  %145 = icmp eq i32 %144, 0, !dbg !363
  br i1 %145, label %146, label %158, !dbg !365

146:                                              ; preds = %142
  %147 = load i32, ptr @gSimRockHits, align 4, !dbg !366
  %148 = load i32, ptr @gSimRockRank, align 4, !dbg !369
  %149 = sext i32 %148 to i64, !dbg !370
  %150 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain1, i64 %149, !dbg !370
  %151 = load i32, ptr %150, align 8, !dbg !371
  %152 = icmp eq i32 %147, %151, !dbg !372
  br i1 %152, label %153, label %156, !dbg !373

153:                                              ; preds = %146
  %154 = load i8, ptr @gSimRockFlags, align 1, !dbg !374
  %155 = or i8 %154, 2, !dbg !376
  store i8 %155, ptr @gSimRockFlags, align 1, !dbg !377
  br label %156, !dbg !378

156:                                              ; preds = %153, %146
  store i32 13, ptr %4, align 4, !dbg !379
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !380
  store i32 0, ptr %157, align 4, !dbg !381
  br label %254, !dbg !382

158:                                              ; preds = %142
  tail call void @SimDay_Cmd(i32 noundef 58) #4, !dbg !383
  store i32 11, ptr %4, align 4, !dbg !385
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !386
  store i32 0, ptr %159, align 4, !dbg !387
  br label %254

160:                                              ; preds = %1
  %161 = load i8, ptr @gSimRockFlags, align 1, !dbg !388
    #dbg_value(i8 %161, !282, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !390)
    #dbg_value(i32 2, !287, !DIExpression(), !390)
  %162 = and i8 %161, 2, !dbg !392
  %163 = icmp eq i8 %162, 0, !dbg !393
  %164 = select i1 %163, i32 60, i32 59
  %165 = select i1 %163, i32 32, i32 31
  tail call void @SimDay_Cmd(i32 noundef %164) #4, !dbg !394
  %166 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef %165) #4, !dbg !394
  %167 = load i32, ptr %4, align 4, !dbg !395
  %168 = add nsw i32 %167, 1, !dbg !396
  store i32 %168, ptr %4, align 4, !dbg !397
  %169 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !398
  store i32 0, ptr %169, align 4, !dbg !399
  br label %254, !dbg !400

170:                                              ; preds = %1
  %171 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !401
  %172 = load i32, ptr %171, align 4, !dbg !401
  %173 = and i32 %172, 2, !dbg !403
  %174 = icmp eq i32 %173, 0, !dbg !404
  br i1 %174, label %254, label %175, !dbg !405

175:                                              ; preds = %170
  tail call void @SimDay_Cmd(i32 noundef 61) #4, !dbg !406
  %176 = load i32, ptr %4, align 4, !dbg !408
  %177 = add nsw i32 %176, 1, !dbg !409
  store i32 %177, ptr %4, align 4, !dbg !410
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !411
  store i32 0, ptr %178, align 4, !dbg !412
  br label %254, !dbg !413

179:                                              ; preds = %1
  %180 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !414
  %181 = load i32, ptr %180, align 4, !dbg !414
  %182 = and i32 %181, 8, !dbg !416
  %183 = icmp eq i32 %182, 0, !dbg !417
  br i1 %183, label %254, label %184, !dbg !418

184:                                              ; preds = %179
  tail call void @StreamSe_Stop(i32 noundef 0) #4, !dbg !419
  tail call void @SimDay_PlayBgm() #4, !dbg !421
  tail call void @SimDay_Cmd(i32 noundef 62) #4, !dbg !422
  %185 = load i8, ptr @gSimRockFlags, align 1, !dbg !423
    #dbg_value(i8 %185, !282, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !425)
    #dbg_value(i32 2, !287, !DIExpression(), !425)
  %186 = and i8 %185, 2, !dbg !427
  %187 = icmp eq i8 %186, 0, !dbg !428
  br i1 %187, label %192, label %188, !dbg !429

188:                                              ; preds = %184
  %189 = load i32, ptr %4, align 4, !dbg !430
  %190 = add nsw i32 %189, 1, !dbg !432
  store i32 %190, ptr %4, align 4, !dbg !433
  %191 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !434
  store i32 0, ptr %191, align 4, !dbg !435
  br label %254, !dbg !436

192:                                              ; preds = %184
  store i32 17, ptr %4, align 4, !dbg !437
  %193 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !439
  store i32 0, ptr %193, align 4, !dbg !440
  br label %254

194:                                              ; preds = %1
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !441
  store i32 190, ptr %195, align 4, !dbg !442
  %196 = load i32, ptr @gSimRockRank, align 4, !dbg !443
  %197 = sext i32 %196 to i64, !dbg !444
  %198 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain1, i64 %197, !dbg !444
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 12, !dbg !445
  %200 = load i32, ptr %199, align 4, !dbg !445
  tail call void @SimDay_AddChange(i32 noundef 0, i32 noundef %200) #4, !dbg !446
  %201 = load i32, ptr @gSimRockRank, align 4, !dbg !447
  %202 = sext i32 %201 to i64, !dbg !448
  %203 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain1, i64 %202, !dbg !448
  %204 = getelementptr inbounds nuw i8, ptr %203, i64 8, !dbg !449
  %205 = load i32, ptr %204, align 8, !dbg !449
  tail call void @SimDay_AddChange(i32 noundef 3, i32 noundef %205) #4, !dbg !450
  tail call void @SimDay_Cmd(i32 noundef 26) #4, !dbg !451
  %206 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !452
  %207 = load i32, ptr %206, align 4, !dbg !453
  %208 = or i32 %207, 128, !dbg !454
  store i32 %208, ptr %206, align 4, !dbg !455
  %209 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !456
  store i32 0, ptr %209, align 4, !dbg !457
  store i32 18, ptr %4, align 4, !dbg !458
  br label %254, !dbg !459

210:                                              ; preds = %1
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !460
  store i32 192, ptr %211, align 4, !dbg !461
  %212 = load i32, ptr @gSimRockRank, align 4, !dbg !462
  %213 = sext i32 %212 to i64, !dbg !463
  %214 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain1, i64 %213, !dbg !463
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 16, !dbg !464
  %216 = load i32, ptr %215, align 8, !dbg !464
  tail call void @SimDay_AddChange(i32 noundef 0, i32 noundef %216) #4, !dbg !465
  tail call void @SimDay_Cmd(i32 noundef 26) #4, !dbg !466
  %217 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !467
  %218 = load i32, ptr %217, align 4, !dbg !468
  %219 = or i32 %218, 128, !dbg !469
  store i32 %219, ptr %217, align 4, !dbg !470
  %220 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !471
  store i32 0, ptr %220, align 4, !dbg !472
  %221 = load i32, ptr %4, align 4, !dbg !473
  %222 = add nsw i32 %221, 1, !dbg !474
  store i32 %222, ptr %4, align 4, !dbg !475
  br label %254, !dbg !476

223:                                              ; preds = %1
  %224 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !477
  store i32 191, ptr %224, align 4, !dbg !478
  %225 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !479
  %226 = load i32, ptr %225, align 4, !dbg !480
  %227 = or i32 %226, 128, !dbg !481
  store i32 %227, ptr %225, align 4, !dbg !482
  store i32 22, ptr %4, align 4, !dbg !483
  %228 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !484
  store i32 0, ptr %228, align 4, !dbg !485
  br label %254, !dbg !486

229:                                              ; preds = %1
  %230 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !487
  store i32 187, ptr %230, align 4, !dbg !488
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !489
  %232 = load i32, ptr %231, align 4, !dbg !490
  %233 = or i32 %232, 128, !dbg !491
  store i32 %233, ptr %231, align 4, !dbg !492
  store i32 20, ptr %4, align 4, !dbg !493
  %234 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !494
  store i32 0, ptr %234, align 4, !dbg !495
  br label %254, !dbg !496

235:                                              ; preds = %1
  %236 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !497
  store i32 -1, ptr %236, align 4, !dbg !498
  tail call void @SimDay_Cmd(i32 noundef 7) #4, !dbg !499
  %237 = load i32, ptr %4, align 4, !dbg !500
  %238 = add nsw i32 %237, 1, !dbg !501
  store i32 %238, ptr %4, align 4, !dbg !502
  %239 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !503
  store i32 0, ptr %239, align 4, !dbg !504
  br label %254, !dbg !505

240:                                              ; preds = %1
  %241 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !506
  store i32 99, ptr %241, align 4, !dbg !507
  %242 = tail call i32 @Rand_Range(i32 noundef 3) #4, !dbg !508
  %243 = sub nsw i32 0, %242, !dbg !509
    #dbg_value(i32 %243, !130, !DIExpression(), !510)
  tail call void @SimDay_AddChange(i32 noundef 0, i32 noundef %243) #4, !dbg !511
  %244 = tail call i32 @Rand_Range(i32 noundef 3) #4, !dbg !512
  %245 = sub nsw i32 0, %244, !dbg !513
    #dbg_value(i32 %245, !133, !DIExpression(), !514)
  tail call void @SimDay_AddChange(i32 noundef 1, i32 noundef %245) #4, !dbg !515
  tail call void @SimDay_Cmd(i32 noundef 26) #4, !dbg !516
  %246 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !517
  %247 = load i32, ptr %246, align 4, !dbg !518
  %248 = or i32 %247, 128, !dbg !519
  store i32 %248, ptr %246, align 4, !dbg !520
  %249 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !521
  store i32 0, ptr %249, align 4, !dbg !522
  %250 = load i32, ptr %4, align 4, !dbg !523
  %251 = add nsw i32 %250, 1, !dbg !524
  store i32 %251, ptr %4, align 4, !dbg !525
  br label %254, !dbg !526

252:                                              ; preds = %1
  %253 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !527
  store i32 -1, ptr %253, align 4, !dbg !528
    #dbg_value(i32 1, !126, !DIExpression(), !136)
  br label %254, !dbg !529

254:                                              ; preds = %179, %192, %188, %170, %175, %137, %158, %156, %124, %135, %132, %80, %85, %56, %58, %1, %252, %240, %235, %229, %223, %210, %194, %160, %75, %69, %46, %40, %32, %25, %20, %11, %6
  %255 = phi i32 [ 0, %1 ], [ 0, %6 ], [ 0, %11 ], [ 0, %20 ], [ 0, %25 ], [ 0, %32 ], [ 0, %40 ], [ 0, %46 ], [ 0, %56 ], [ 0, %58 ], [ 0, %69 ], [ 0, %75 ], [ 0, %85 ], [ 0, %80 ], [ 0, %135 ], [ 0, %132 ], [ 0, %124 ], [ 0, %156 ], [ 0, %158 ], [ 0, %137 ], [ 0, %160 ], [ 0, %175 ], [ 0, %170 ], [ 0, %188 ], [ 0, %192 ], [ 0, %179 ], [ 0, %194 ], [ 0, %210 ], [ 0, %223 ], [ 0, %229 ], [ 0, %235 ], [ 0, %240 ], [ 1, %252 ], !dbg !136
    #dbg_value(i32 %255, !126, !DIExpression(), !136)
  %256 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !530
  %257 = addrspacecast ptr %256 to ptr addrspace(271), !dbg !531
    #dbg_value(ptr addrspace(271) %257, !128, !DIExpression(), !136)
  call void @Flash_FindLabel(ptr noundef nonnull %256, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %2) #4, !dbg !532
  %258 = load i32, ptr @gSimRockX, align 4, !dbg !533
  call void @Flash_ClipSetOffset(ptr noundef nonnull %256, ptr noundef nonnull %2, i32 noundef %258, i32 noundef 0) #4, !dbg !534
  %259 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !535
  store i32 512, ptr %259, align 4, !dbg !536, !DIAssignID !537
    #dbg_assign(i32 512, !117, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !537, ptr %259, !DIExpression(), !136)
  store i32 0, ptr %3, align 4, !dbg !538, !DIAssignID !539
    #dbg_assign(i32 0, !117, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !539, ptr %3, !DIExpression(), !136)
  %260 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !540
  store i32 128, ptr %260, align 4, !dbg !541, !DIAssignID !542
    #dbg_assign(i32 128, !117, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !542, ptr %260, !DIExpression(), !136)
  %261 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !543
  store i32 256, ptr %261, align 4, !dbg !544, !DIAssignID !545
    #dbg_assign(i32 256, !117, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !545, ptr %261, !DIExpression(), !136)
  call void @Flash_FindLabel(ptr noundef nonnull %256, ptr noundef null, ptr noundef nonnull @.str.1, ptr noundef nonnull %2) #4, !dbg !546
  call void @Flash_ClipSetUv(ptr noundef nonnull %256, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !547
  store i32 384, ptr %259, align 4, !dbg !548, !DIAssignID !549
    #dbg_assign(i32 384, !117, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !549, ptr %259, !DIExpression(), !136)
  store i32 256, ptr %3, align 4, !dbg !550, !DIAssignID !551
    #dbg_assign(i32 256, !117, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !551, ptr %3, !DIExpression(), !136)
  store i32 0, ptr %260, align 4, !dbg !552, !DIAssignID !553
    #dbg_assign(i32 0, !117, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !553, ptr %260, !DIExpression(), !136)
  store i32 128, ptr %261, align 4, !dbg !554, !DIAssignID !555
    #dbg_assign(i32 128, !117, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !555, ptr %261, !DIExpression(), !136)
  call void @Flash_FindLabel(ptr noundef nonnull %256, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #4, !dbg !556
  call void @Flash_ClipSetUv(ptr noundef nonnull %256, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !557
  store i32 256, ptr %259, align 4, !dbg !558, !DIAssignID !559
    #dbg_assign(i32 256, !117, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !559, ptr %259, !DIExpression(), !136)
  store i32 128, ptr %3, align 4, !dbg !560, !DIAssignID !561
    #dbg_assign(i32 128, !117, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !561, ptr %3, !DIExpression(), !136)
  store i32 0, ptr %260, align 4, !dbg !562, !DIAssignID !563
    #dbg_assign(i32 0, !117, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !563, ptr %260, !DIExpression(), !136)
  store i32 128, ptr %261, align 4, !dbg !564, !DIAssignID !565
    #dbg_assign(i32 128, !117, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !565, ptr %261, !DIExpression(), !136)
  call void @Flash_FindLabel(ptr noundef nonnull %256, ptr noundef null, ptr noundef nonnull @.str.3, ptr noundef nonnull %2) #4, !dbg !566
  call void @Flash_ClipSetUv(ptr noundef nonnull %256, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !567
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 16, !dbg !568
  %263 = load i32, ptr addrspace(271) %262, align 4, !dbg !568
  %264 = and i32 %263, 1, !dbg !570
  %265 = icmp eq i32 %264, 0, !dbg !571
  br i1 %265, label %269, label %266, !dbg !572

266:                                              ; preds = %254
  %267 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 59) #4, !dbg !573
  %268 = load i32, ptr addrspace(271) %262, align 4, !dbg !575
  br label %269, !dbg !577

269:                                              ; preds = %266, %254
  %270 = phi i32 [ %268, %266 ], [ %263, %254 ], !dbg !575
  %271 = and i32 %270, 2, !dbg !578
  %272 = icmp eq i32 %271, 0, !dbg !579
  br i1 %272, label %275, label %273, !dbg !580

273:                                              ; preds = %269
  %274 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 60) #4, !dbg !581
  br label %275, !dbg !583

275:                                              ; preds = %273, %269
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !584
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !584
  ret i32 %255, !dbg !585
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !586 dso_local void @SimDay_Cmd(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !589 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !592 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !595 dso_local void @Bgm_Stop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !598 dso_local void @StreamSe_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !599 dso_local void @SimDay_PlayBgm() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !600 dso_local void @SimDay_AddChange(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !601 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !604 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !610 dso_local void @Flash_ClipSetOffset(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !613 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!19}
!llvm.module.flags = !{!22, !23, !24, !25, !26, !27, !28}
!llvm.ident = !{!29}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 237, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/menu/menu_u_b.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 10)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 243, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 13)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 249, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 15)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 255, type: !14, isLocal: true, isDefinition: true)
!19 = distinct !DICompileUnit(language: DW_LANG_C89, file: !20, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !21, splitDebugInlining: false, nameTableKind: None)
!20 = !DIFile(filename: "/src/src/menu/menu_u_b.c", directory: "/src")
!21 = !{!0, !7, !12, !17}
!22 = !{i32 7, !"Dwarf Version", i32 4}
!23 = !{i32 2, !"Debug Info Version", i32 3}
!24 = !{i32 1, !"wchar_size", i32 2}
!25 = !{i32 8, !"PIC Level", i32 2}
!26 = !{i32 7, !"uwtable", i32 2}
!27 = !{i32 1, !"MaxTLSAlign", i32 65536}
!28 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!29 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!30 = distinct !DISubprogram(name: "SimEv32", scope: !2, file: !2, line: 18, type: !31, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !109, keyInstructions: true)
!31 = !DISubroutineType(types: !32)
!32 = !{!33, !36}
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !34, line: 17, baseType: !35)
!34 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!35 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "USimDay", file: !38, line: 44, baseType: !39)
!38 = !DIFile(filename: "include/menu/menu_u.h", directory: "/src")
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "USimDay", file: !38, line: 17, size: 23680, elements: !40)
!40 = !{!41, !47, !69, !73, !74, !75, !77, !78, !79, !80, !84, !85, !86, !87, !88, !89, !93, !97, !98, !99, !100, !101, !102, !103, !104, !108}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !39, file: !38, line: 18, baseType: !42, size: 256)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 256, elements: !45)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !34, line: 14, baseType: !44)
!44 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!45 = !{!46}
!46 = !DISubrange(count: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !39, file: !38, line: 19, baseType: !48, size: 2464, offset: 256)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 2464, elements: !67)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !50, line: 27, baseType: !51)
!50 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !50, line: 20, size: 352, elements: !52)
!52 = !{!53, !55, !58, !61, !62, !63}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !51, file: !50, line: 21, baseType: !54, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !51, file: !50, line: 22, baseType: !56, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !51, file: !50, line: 23, baseType: !59, size: 32, offset: 64)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !34, line: 18, baseType: !60)
!60 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !51, file: !50, line: 24, baseType: !59, size: 32, offset: 96)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !51, file: !50, line: 25, baseType: !59, size: 32, offset: 128)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !51, file: !50, line: 26, baseType: !64, size: 192, offset: 160)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 192, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 6)
!67 = !{!68}
!68 = !DISubrange(count: 7)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk154", scope: !39, file: !38, line: 20, baseType: !70, size: 8160, offset: 2720)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 8160, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 1020)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !39, file: !38, line: 21, baseType: !33, size: 32, offset: 10880)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unk554", scope: !39, file: !38, line: 22, baseType: !33, size: 32, offset: 10912)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !39, file: !38, line: 23, baseType: !76, size: 416, offset: 10944)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 416, elements: !10)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !39, file: !38, line: 24, baseType: !33, size: 32, offset: 11360)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !39, file: !38, line: 25, baseType: !33, size: 32, offset: 11392)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "prevState", scope: !39, file: !38, line: 26, baseType: !33, size: 32, offset: 11424)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk598", scope: !39, file: !38, line: 27, baseType: !81, size: 64, offset: 11456)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 64, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 2)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "msgLine", scope: !39, file: !38, line: 28, baseType: !33, size: 32, offset: 11520)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "menuText", scope: !39, file: !38, line: 29, baseType: !33, size: 32, offset: 11552)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !39, file: !38, line: 30, baseType: !33, size: 32, offset: 11584)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk5AC", scope: !39, file: !38, line: 31, baseType: !33, size: 32, offset: 11616)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "day", scope: !39, file: !38, line: 32, baseType: !33, size: 32, offset: 11648)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "preview", scope: !39, file: !38, line: 33, baseType: !90, size: 160, offset: 11680)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 160, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 5)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C8", scope: !39, file: !38, line: 34, baseType: !94, size: 11488, offset: 11840)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 11488, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 1436)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !39, file: !38, line: 35, baseType: !33, size: 32, offset: 23328)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !39, file: !38, line: 36, baseType: !33, size: 32, offset: 23360)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "seqTimer", scope: !39, file: !38, line: 37, baseType: !33, size: 32, offset: 23392)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "lastEvent", scope: !39, file: !38, line: 38, baseType: !33, size: 32, offset: 23424)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !39, file: !38, line: 39, baseType: !33, size: 32, offset: 23456)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "faceA", scope: !39, file: !38, line: 40, baseType: !33, size: 32, offset: 23488)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "faceB", scope: !39, file: !38, line: 41, baseType: !33, size: 32, offset: 23520)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !39, file: !38, line: 42, baseType: !105, size: 96, offset: 23552)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 96, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 3)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unkB8C", scope: !39, file: !38, line: 43, baseType: !33, size: 32, offset: 23648)
!109 = !{!110, !111, !117, !126, !127, !128, !130, !133}
!110 = !DILocalVariable(name: "day", arg: 1, scope: !30, file: !2, line: 18, type: !36)
!111 = !DILocalVariable(name: "ref", scope: !30, file: !2, line: 19, type: !112)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !50, line: 35, baseType: !113)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !50, line: 32, size: 64, elements: !114)
!114 = !{!115, !116}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !113, file: !50, line: 33, baseType: !33, size: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !113, file: !50, line: 34, baseType: !33, size: 32, offset: 32)
!117 = !DILocalVariable(name: "uv", scope: !30, file: !2, line: 20, type: !118)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !50, line: 44, baseType: !119)
!119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !50, line: 38, size: 160, elements: !120)
!120 = !{!121, !122, !123, !124, !125}
!121 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !119, file: !50, line: 39, baseType: !33, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !119, file: !50, line: 40, baseType: !33, size: 32, offset: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !119, file: !50, line: 41, baseType: !33, size: 32, offset: 64)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !119, file: !50, line: 42, baseType: !33, size: 32, offset: 96)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !119, file: !50, line: 43, baseType: !33, size: 32, offset: 128)
!126 = !DILocalVariable(name: "done", scope: !30, file: !2, line: 21, type: !33)
!127 = !DILocalVariable(name: "ok", scope: !30, file: !2, line: 22, type: !33)
!128 = !DILocalVariable(name: "flash", scope: !30, file: !2, line: 23, type: !129)
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 32)
!130 = !DILocalVariable(name: "__r2l1", scope: !131, file: !2, line: 223, type: !33)
!131 = distinct !DILexicalBlock(scope: !132, file: !2, line: 223, column: 10)
!132 = distinct !DILexicalBlock(scope: !30, file: !2, line: 25, column: 23)
!133 = !DILocalVariable(name: "__r2l2", scope: !134, file: !2, line: 224, type: !33)
!134 = distinct !DILexicalBlock(scope: !132, file: !2, line: 224, column: 10)
!135 = distinct !DIAssignID()
!136 = !DILocation(line: 0, scope: !30)
!137 = distinct !DIAssignID()
!138 = !DILocation(line: 19, column: 5, scope: !30)
!139 = !DILocation(line: 20, column: 5, scope: !30)
!140 = !DILocation(line: 25, column: 18, scope: !30)
!141 = !DILocation(line: 25, column: 18, scope: !30, atomGroup: 3, atomRank: 2)
!142 = !DILocation(line: 25, column: 5, scope: !30, atomGroup: 3, atomRank: 1)
!143 = !DILocation(line: 27, column: 14, scope: !132)
!144 = !DILocation(line: 27, column: 20, scope: !132, atomGroup: 4, atomRank: 1)
!145 = !DILocation(line: 28, column: 9, scope: !132)
!146 = !DILocation(line: 29, column: 17, scope: !132)
!147 = !DILocation(line: 29, column: 17, scope: !132, atomGroup: 5, atomRank: 2)
!148 = !DILocation(line: 29, column: 17, scope: !132, atomGroup: 5, atomRank: 1)
!149 = !DILocation(line: 30, column: 14, scope: !132)
!150 = !DILocation(line: 30, column: 23, scope: !132, atomGroup: 6, atomRank: 1)
!151 = !DILocation(line: 31, column: 9, scope: !132, atomGroup: 7, atomRank: 1)
!152 = !DILocation(line: 33, column: 14, scope: !132)
!153 = !DILocation(line: 33, column: 22, scope: !132, atomGroup: 8, atomRank: 1)
!154 = !DILocation(line: 34, column: 9, scope: !132)
!155 = !DILocation(line: 35, column: 14, scope: !132)
!156 = !DILocation(line: 35, column: 20, scope: !132)
!157 = !DILocation(line: 35, column: 20, scope: !132, atomGroup: 9, atomRank: 2)
!158 = !DILocation(line: 35, column: 20, scope: !132, atomGroup: 9, atomRank: 1)
!159 = !DILocation(line: 36, column: 14, scope: !132)
!160 = !DILocation(line: 36, column: 23, scope: !132, atomGroup: 10, atomRank: 1)
!161 = !DILocation(line: 37, column: 17, scope: !132)
!162 = !DILocation(line: 37, column: 17, scope: !132, atomGroup: 11, atomRank: 2)
!163 = !DILocation(line: 37, column: 17, scope: !132, atomGroup: 11, atomRank: 1)
!164 = !DILocation(line: 38, column: 9, scope: !132, atomGroup: 12, atomRank: 1)
!165 = !DILocation(line: 40, column: 14, scope: !132)
!166 = !DILocation(line: 40, column: 22, scope: !132, atomGroup: 13, atomRank: 1)
!167 = !DILocation(line: 41, column: 9, scope: !132)
!168 = !DILocation(line: 42, column: 17, scope: !132)
!169 = !DILocation(line: 42, column: 17, scope: !132, atomGroup: 14, atomRank: 2)
!170 = !DILocation(line: 42, column: 17, scope: !132, atomGroup: 14, atomRank: 1)
!171 = !DILocation(line: 43, column: 14, scope: !132)
!172 = !DILocation(line: 43, column: 23, scope: !132, atomGroup: 15, atomRank: 1)
!173 = !DILocation(line: 44, column: 9, scope: !132, atomGroup: 16, atomRank: 1)
!174 = !DILocation(line: 46, column: 14, scope: !132)
!175 = !DILocation(line: 46, column: 22, scope: !132, atomGroup: 17, atomRank: 1)
!176 = !DILocation(line: 47, column: 14, scope: !132)
!177 = !DILocation(line: 47, column: 20, scope: !132, atomGroup: 18, atomRank: 1)
!178 = !DILocation(line: 48, column: 14, scope: !132)
!179 = !DILocation(line: 48, column: 20, scope: !132, atomGroup: 19, atomRank: 1)
!180 = !DILocation(line: 49, column: 9, scope: !132)
!181 = !DILocation(line: 50, column: 17, scope: !132)
!182 = !DILocation(line: 50, column: 17, scope: !132, atomGroup: 20, atomRank: 2)
!183 = !DILocation(line: 50, column: 17, scope: !132, atomGroup: 20, atomRank: 1)
!184 = !DILocation(line: 51, column: 14, scope: !132)
!185 = !DILocation(line: 51, column: 23, scope: !132, atomGroup: 21, atomRank: 1)
!186 = !DILocation(line: 52, column: 9, scope: !132, atomGroup: 22, atomRank: 1)
!187 = !DILocation(line: 54, column: 9, scope: !132)
!188 = !DILocation(line: 55, column: 14, scope: !132)
!189 = !DILocation(line: 55, column: 22, scope: !132, atomGroup: 23, atomRank: 1)
!190 = !DILocation(line: 56, column: 14, scope: !132)
!191 = !DILocation(line: 56, column: 20, scope: !132)
!192 = !DILocation(line: 56, column: 20, scope: !132, atomGroup: 24, atomRank: 2)
!193 = !DILocation(line: 56, column: 20, scope: !132, atomGroup: 24, atomRank: 1)
!194 = !DILocation(line: 57, column: 17, scope: !132)
!195 = !DILocation(line: 57, column: 17, scope: !132, atomGroup: 25, atomRank: 2)
!196 = !DILocation(line: 57, column: 17, scope: !132, atomGroup: 25, atomRank: 1)
!197 = !DILocation(line: 58, column: 14, scope: !132)
!198 = !DILocation(line: 58, column: 23, scope: !132, atomGroup: 26, atomRank: 1)
!199 = !DILocation(line: 59, column: 9, scope: !132, atomGroup: 27, atomRank: 1)
!200 = !DILocation(line: 61, column: 14, scope: !132)
!201 = !DILocation(line: 61, column: 22, scope: !132, atomGroup: 28, atomRank: 1)
!202 = !DILocation(line: 62, column: 14, scope: !132)
!203 = !DILocation(line: 62, column: 20, scope: !132)
!204 = !DILocation(line: 62, column: 20, scope: !132, atomGroup: 29, atomRank: 2)
!205 = !DILocation(line: 62, column: 20, scope: !132, atomGroup: 29, atomRank: 1)
!206 = !DILocation(line: 63, column: 17, scope: !132, atomGroup: 30, atomRank: 1)
!207 = !DILocation(line: 64, column: 14, scope: !132)
!208 = !DILocation(line: 64, column: 23, scope: !132, atomGroup: 31, atomRank: 1)
!209 = !DILocation(line: 65, column: 9, scope: !132, atomGroup: 32, atomRank: 1)
!210 = !DILocation(line: 67, column: 14, scope: !132)
!211 = !DILocation(line: 67, column: 22, scope: !132, atomGroup: 33, atomRank: 1)
!212 = !DILocation(line: 68, column: 9, scope: !132)
!213 = !DILocation(line: 69, column: 17, scope: !132)
!214 = !DILocation(line: 69, column: 17, scope: !132, atomGroup: 34, atomRank: 2)
!215 = !DILocation(line: 69, column: 17, scope: !132, atomGroup: 34, atomRank: 1)
!216 = !DILocation(line: 70, column: 14, scope: !132)
!217 = !DILocation(line: 70, column: 23, scope: !132, atomGroup: 35, atomRank: 1)
!218 = !DILocation(line: 71, column: 9, scope: !132, atomGroup: 36, atomRank: 1)
!219 = !DILocation(line: 73, column: 14, scope: !132)
!220 = !DILocation(line: 73, column: 22, scope: !132, atomGroup: 37, atomRank: 1)
!221 = !DILocation(line: 74, column: 18, scope: !222)
!222 = distinct !DILexicalBlock(scope: !132, file: !2, line: 74, column: 13)
!223 = !DILocation(line: 74, column: 25, scope: !222, atomGroup: 38, atomRank: 2)
!224 = !DILocation(line: 74, column: 25, scope: !222, atomGroup: 38, atomRank: 1)
!225 = !DILocation(line: 75, column: 22, scope: !226, atomGroup: 39, atomRank: 1)
!226 = distinct !DILexicalBlock(scope: !222, file: !2, line: 74, column: 31)
!227 = !DILocation(line: 76, column: 18, scope: !226)
!228 = !DILocation(line: 76, column: 27, scope: !226, atomGroup: 40, atomRank: 1)
!229 = !DILocation(line: 77, column: 9, scope: !226)
!230 = !DILocation(line: 78, column: 28, scope: !231)
!231 = distinct !DILexicalBlock(scope: !222, file: !2, line: 77, column: 16)
!232 = !DILocation(line: 78, column: 28, scope: !231, atomGroup: 41, atomRank: 2)
!233 = !DILocation(line: 78, column: 26, scope: !231, atomGroup: 41, atomRank: 1)
!234 = !DILocation(line: 79, column: 29, scope: !231)
!235 = !DILocation(line: 79, column: 54, scope: !231)
!236 = !DILocation(line: 79, column: 60, scope: !231)
!237 = !DILocation(line: 79, column: 64, scope: !231, atomGroup: 42, atomRank: 2)
!238 = !DILocation(line: 79, column: 27, scope: !231, atomGroup: 42, atomRank: 1)
!239 = !DILocation(line: 80, column: 53, scope: !231, atomGroup: 43, atomRank: 2)
!240 = !DILocation(line: 80, column: 26, scope: !231, atomGroup: 43, atomRank: 1)
!241 = !DILocation(line: 81, column: 26, scope: !231, atomGroup: 44, atomRank: 1)
!242 = !DILocation(line: 82, column: 23, scope: !231, atomGroup: 45, atomRank: 1)
!243 = !DILocation(line: 83, column: 27, scope: !231, atomGroup: 46, atomRank: 1)
!244 = !DILocation(line: 84, column: 21, scope: !231, atomGroup: 47, atomRank: 1)
!245 = !DILocation(line: 85, column: 18, scope: !231)
!246 = !DILocation(line: 85, column: 27, scope: !231, atomGroup: 48, atomRank: 1)
!247 = !DILocation(line: 89, column: 14, scope: !132)
!248 = !DILocation(line: 89, column: 22, scope: !132, atomGroup: 50, atomRank: 1)
!249 = !DILocation(line: 90, column: 14, scope: !132)
!250 = !DILocation(line: 90, column: 20, scope: !132)
!251 = !DILocation(line: 90, column: 20, scope: !132, atomGroup: 51, atomRank: 2)
!252 = !DILocation(line: 90, column: 20, scope: !132, atomGroup: 51, atomRank: 1)
!253 = !DILocation(line: 91, column: 17, scope: !132, atomGroup: 52, atomRank: 1)
!254 = !DILocation(line: 92, column: 14, scope: !132)
!255 = !DILocation(line: 92, column: 23, scope: !132, atomGroup: 53, atomRank: 1)
!256 = !DILocation(line: 93, column: 9, scope: !132, atomGroup: 54, atomRank: 1)
!257 = !DILocation(line: 95, column: 9, scope: !132)
!258 = !DILocation(line: 96, column: 9, scope: !132)
!259 = !DILocation(line: 97, column: 14, scope: !132)
!260 = !DILocation(line: 97, column: 22, scope: !132, atomGroup: 55, atomRank: 1)
!261 = !DILocation(line: 98, column: 9, scope: !132)
!262 = !DILocation(line: 99, column: 17, scope: !132)
!263 = !DILocation(line: 99, column: 17, scope: !132, atomGroup: 56, atomRank: 2)
!264 = !DILocation(line: 99, column: 17, scope: !132, atomGroup: 56, atomRank: 1)
!265 = !DILocation(line: 100, column: 14, scope: !132)
!266 = !DILocation(line: 100, column: 23, scope: !132, atomGroup: 57, atomRank: 1)
!267 = !DILocation(line: 101, column: 9, scope: !132, atomGroup: 58, atomRank: 1)
!268 = !DILocation(line: 103, column: 27, scope: !269)
!269 = distinct !DILexicalBlock(scope: !132, file: !2, line: 103, column: 13)
!270 = !DILocation(line: 103, column: 32, scope: !269)
!271 = !DILocation(line: 103, column: 32, scope: !269, atomGroup: 59, atomRank: 2)
!272 = !DILocation(line: 103, column: 32, scope: !269, atomGroup: 59, atomRank: 1)
!273 = !DILocation(line: 104, column: 21, scope: !274, atomGroup: 60, atomRank: 1)
!274 = distinct !DILexicalBlock(scope: !269, file: !2, line: 103, column: 37)
!275 = !DILocation(line: 105, column: 18, scope: !274)
!276 = !DILocation(line: 105, column: 27, scope: !274, atomGroup: 61, atomRank: 1)
!277 = !DILocation(line: 106, column: 9, scope: !274)
!278 = !DILocation(line: 22, column: 22, scope: !30)
!279 = !DILocation(line: 22, column: 34, scope: !30, atomGroup: 2, atomRank: 2)
!280 = !DILocation(line: 109, column: 27, scope: !281)
!281 = distinct !DILexicalBlock(scope: !132, file: !2, line: 109, column: 13)
!282 = !DILocalVariable(name: "flags", arg: 1, scope: !283, file: !2, line: 6, type: !33)
!283 = distinct !DISubprogram(name: "SimRock_Test", scope: !2, file: !2, line: 6, type: !284, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !19, retainedNodes: !286, keyInstructions: true)
!284 = !DISubroutineType(types: !285)
!285 = !{!33, !33, !33}
!286 = !{!282, !287}
!287 = !DILocalVariable(name: "bit", arg: 2, scope: !283, file: !2, line: 6, type: !33)
!288 = !DILocation(line: 0, scope: !283, inlinedAt: !289)
!289 = distinct !DILocation(line: 109, column: 14, scope: !281)
!290 = !DILocation(line: 7, column: 18, scope: !283, inlinedAt: !289, atomGroup: 1, atomRank: 2)
!291 = !DILocation(line: 109, column: 14, scope: !281, atomGroup: 63, atomRank: 2)
!292 = !DILocation(line: 109, column: 45, scope: !281, atomGroup: 63, atomRank: 1)
!293 = !DILocation(line: 110, column: 13, scope: !294)
!294 = distinct !DILexicalBlock(scope: !281, file: !2, line: 109, column: 52)
!295 = !DILocation(line: 111, column: 27, scope: !294)
!296 = !DILocation(line: 111, column: 27, scope: !294, atomGroup: 65, atomRank: 3)
!297 = !DILocation(line: 111, column: 27, scope: !294, atomGroup: 65, atomRank: 1)
!298 = !DILocation(line: 112, column: 13, scope: !294)
!299 = !DILocation(line: 113, column: 9, scope: !294)
!300 = !DILocation(line: 114, column: 27, scope: !301)
!301 = distinct !DILexicalBlock(scope: !132, file: !2, line: 114, column: 13)
!302 = !DILocation(line: 114, column: 32, scope: !301)
!303 = !DILocation(line: 114, column: 32, scope: !301, atomGroup: 66, atomRank: 2)
!304 = !DILocation(line: 114, column: 32, scope: !301, atomGroup: 66, atomRank: 1)
!305 = !DILocation(line: 115, column: 27, scope: !306)
!306 = distinct !DILexicalBlock(scope: !301, file: !2, line: 114, column: 40)
!307 = !DILocation(line: 115, column: 27, scope: !306, atomGroup: 67, atomRank: 3)
!308 = !DILocation(line: 115, column: 27, scope: !306, atomGroup: 67, atomRank: 1)
!309 = !DILocation(line: 116, column: 9, scope: !306)
!310 = !DILocation(line: 117, column: 32, scope: !311)
!311 = distinct !DILexicalBlock(scope: !132, file: !2, line: 117, column: 13)
!312 = !DILocation(line: 117, column: 32, scope: !311, atomGroup: 68, atomRank: 2)
!313 = !DILocation(line: 127, column: 19, scope: !132)
!314 = !DILocation(line: 117, column: 32, scope: !311, atomGroup: 68, atomRank: 1)
!315 = !DILocation(line: 119, column: 17, scope: !316)
!316 = distinct !DILexicalBlock(scope: !317, file: !2, line: 118, column: 57)
!317 = distinct !DILexicalBlock(scope: !318, file: !2, line: 118, column: 17)
!318 = distinct !DILexicalBlock(scope: !311, file: !2, line: 117, column: 40)
!319 = !DILocation(line: 120, column: 25, scope: !316)
!320 = !DILocation(line: 120, column: 25, scope: !316, atomGroup: 71, atomRank: 2)
!321 = !DILocation(line: 120, column: 25, scope: !316, atomGroup: 71, atomRank: 1)
!322 = !DILocation(line: 121, column: 22, scope: !316)
!323 = !DILocation(line: 121, column: 31, scope: !316, atomGroup: 72, atomRank: 1)
!324 = !DILocation(line: 122, column: 31, scope: !316)
!325 = !DILocation(line: 122, column: 31, scope: !316, atomGroup: 73, atomRank: 3)
!326 = !DILocation(line: 122, column: 31, scope: !316, atomGroup: 73, atomRank: 1)
!327 = !DILocation(line: 123, column: 17, scope: !316)
!328 = !DILocation(line: 124, column: 29, scope: !316)
!329 = !DILocation(line: 124, column: 29, scope: !316, atomGroup: 74, atomRank: 2)
!330 = !DILocation(line: 124, column: 29, scope: !316, atomGroup: 74, atomRank: 1)
!331 = !DILocation(line: 125, column: 13, scope: !316)
!332 = !DILocation(line: 127, column: 22, scope: !132)
!333 = !DILocation(line: 127, column: 19, scope: !132, atomGroup: 75, atomRank: 2)
!334 = !DILocation(line: 127, column: 19, scope: !132, atomGroup: 75, atomRank: 1)
!335 = !DILocation(line: 128, column: 23, scope: !336, atomGroup: 76, atomRank: 2)
!336 = distinct !DILexicalBlock(scope: !132, file: !2, line: 128, column: 13)
!337 = !DILocation(line: 128, column: 23, scope: !336, atomGroup: 76, atomRank: 1)
!338 = !DILocation(line: 129, column: 17, scope: !339)
!339 = distinct !DILexicalBlock(scope: !340, file: !2, line: 129, column: 17)
!340 = distinct !DILexicalBlock(scope: !336, file: !2, line: 128, column: 31)
!341 = !DILocation(line: 129, column: 30, scope: !339, atomGroup: 77, atomRank: 2)
!342 = !DILocation(line: 129, column: 35, scope: !339, atomGroup: 77, atomRank: 1)
!343 = !DILocation(line: 129, column: 49, scope: !339, atomGroup: 78, atomRank: 1)
!344 = !DILocation(line: 129, column: 54, scope: !339, atomGroup: 79, atomRank: 2)
!345 = !DILocation(line: 129, column: 54, scope: !339, atomGroup: 79, atomRank: 1)
!346 = !DILocation(line: 129, column: 69, scope: !339, atomGroup: 80, atomRank: 2)
!347 = !DILocation(line: 129, column: 35, scope: !339, atomGroup: 80, atomRank: 1)
!348 = !DILocation(line: 130, column: 26, scope: !349, atomGroup: 81, atomRank: 1)
!349 = distinct !DILexicalBlock(scope: !339, file: !2, line: 129, column: 76)
!350 = !DILocation(line: 131, column: 22, scope: !349)
!351 = !DILocation(line: 131, column: 31, scope: !349, atomGroup: 82, atomRank: 1)
!352 = !DILocation(line: 132, column: 13, scope: !349)
!353 = !DILocation(line: 136, column: 27, scope: !354)
!354 = distinct !DILexicalBlock(scope: !132, file: !2, line: 136, column: 13)
!355 = !DILocation(line: 136, column: 32, scope: !354)
!356 = !DILocation(line: 136, column: 32, scope: !354, atomGroup: 84, atomRank: 2)
!357 = !DILocation(line: 136, column: 32, scope: !354, atomGroup: 84, atomRank: 1)
!358 = !DILocation(line: 137, column: 23, scope: !359, atomGroup: 85, atomRank: 1)
!359 = distinct !DILexicalBlock(scope: !354, file: !2, line: 136, column: 37)
!360 = !DILocation(line: 138, column: 25, scope: !359)
!361 = !DILocation(line: 138, column: 25, scope: !359, atomGroup: 86, atomRank: 2)
!362 = !DILocation(line: 138, column: 25, scope: !359, atomGroup: 86, atomRank: 1)
!363 = !DILocation(line: 139, column: 30, scope: !364, atomGroup: 87, atomRank: 2)
!364 = distinct !DILexicalBlock(scope: !359, file: !2, line: 139, column: 17)
!365 = !DILocation(line: 139, column: 30, scope: !364, atomGroup: 87, atomRank: 1)
!366 = !DILocation(line: 140, column: 21, scope: !367)
!367 = distinct !DILexicalBlock(scope: !368, file: !2, line: 140, column: 21)
!368 = distinct !DILexicalBlock(scope: !364, file: !2, line: 139, column: 36)
!369 = !DILocation(line: 140, column: 48, scope: !367)
!370 = !DILocation(line: 140, column: 37, scope: !367)
!371 = !DILocation(line: 140, column: 62, scope: !367)
!372 = !DILocation(line: 140, column: 34, scope: !367, atomGroup: 88, atomRank: 2)
!373 = !DILocation(line: 140, column: 34, scope: !367, atomGroup: 88, atomRank: 1)
!374 = !DILocation(line: 141, column: 35, scope: !375)
!375 = distinct !DILexicalBlock(scope: !367, file: !2, line: 140, column: 69)
!376 = !DILocation(line: 141, column: 35, scope: !375, atomGroup: 89, atomRank: 3)
!377 = !DILocation(line: 141, column: 35, scope: !375, atomGroup: 89, atomRank: 1)
!378 = !DILocation(line: 144, column: 17, scope: !375)
!379 = !DILocation(line: 145, column: 26, scope: !368, atomGroup: 92, atomRank: 1)
!380 = !DILocation(line: 146, column: 22, scope: !368)
!381 = !DILocation(line: 146, column: 31, scope: !368, atomGroup: 93, atomRank: 1)
!382 = !DILocation(line: 147, column: 13, scope: !368)
!383 = !DILocation(line: 148, column: 17, scope: !384)
!384 = distinct !DILexicalBlock(scope: !364, file: !2, line: 147, column: 20)
!385 = !DILocation(line: 149, column: 26, scope: !384, atomGroup: 94, atomRank: 1)
!386 = !DILocation(line: 150, column: 22, scope: !384)
!387 = !DILocation(line: 150, column: 31, scope: !384, atomGroup: 95, atomRank: 1)
!388 = !DILocation(line: 155, column: 26, scope: !389)
!389 = distinct !DILexicalBlock(scope: !132, file: !2, line: 155, column: 13)
!390 = !DILocation(line: 0, scope: !283, inlinedAt: !391)
!391 = distinct !DILocation(line: 155, column: 13, scope: !389)
!392 = !DILocation(line: 7, column: 18, scope: !283, inlinedAt: !391, atomGroup: 1, atomRank: 2)
!393 = !DILocation(line: 155, column: 13, scope: !389, atomGroup: 97, atomRank: 2)
!394 = !DILocation(line: 0, scope: !389)
!395 = !DILocation(line: 162, column: 17, scope: !132)
!396 = !DILocation(line: 162, column: 17, scope: !132, atomGroup: 98, atomRank: 2)
!397 = !DILocation(line: 162, column: 17, scope: !132, atomGroup: 98, atomRank: 1)
!398 = !DILocation(line: 163, column: 14, scope: !132)
!399 = !DILocation(line: 163, column: 23, scope: !132, atomGroup: 99, atomRank: 1)
!400 = !DILocation(line: 164, column: 9, scope: !132, atomGroup: 100, atomRank: 1)
!401 = !DILocation(line: 166, column: 27, scope: !402)
!402 = distinct !DILexicalBlock(scope: !132, file: !2, line: 166, column: 13)
!403 = !DILocation(line: 166, column: 32, scope: !402)
!404 = !DILocation(line: 166, column: 32, scope: !402, atomGroup: 101, atomRank: 2)
!405 = !DILocation(line: 166, column: 32, scope: !402, atomGroup: 101, atomRank: 1)
!406 = !DILocation(line: 167, column: 13, scope: !407)
!407 = distinct !DILexicalBlock(scope: !402, file: !2, line: 166, column: 37)
!408 = !DILocation(line: 168, column: 21, scope: !407)
!409 = !DILocation(line: 168, column: 21, scope: !407, atomGroup: 102, atomRank: 2)
!410 = !DILocation(line: 168, column: 21, scope: !407, atomGroup: 102, atomRank: 1)
!411 = !DILocation(line: 169, column: 18, scope: !407)
!412 = !DILocation(line: 169, column: 27, scope: !407, atomGroup: 103, atomRank: 1)
!413 = !DILocation(line: 170, column: 9, scope: !407)
!414 = !DILocation(line: 173, column: 27, scope: !415)
!415 = distinct !DILexicalBlock(scope: !132, file: !2, line: 173, column: 13)
!416 = !DILocation(line: 173, column: 32, scope: !415)
!417 = !DILocation(line: 173, column: 32, scope: !415, atomGroup: 105, atomRank: 2)
!418 = !DILocation(line: 173, column: 32, scope: !415, atomGroup: 105, atomRank: 1)
!419 = !DILocation(line: 174, column: 13, scope: !420)
!420 = distinct !DILexicalBlock(scope: !415, file: !2, line: 173, column: 37)
!421 = !DILocation(line: 175, column: 13, scope: !420)
!422 = !DILocation(line: 176, column: 13, scope: !420)
!423 = !DILocation(line: 177, column: 30, scope: !424)
!424 = distinct !DILexicalBlock(scope: !420, file: !2, line: 177, column: 17)
!425 = !DILocation(line: 0, scope: !283, inlinedAt: !426)
!426 = distinct !DILocation(line: 177, column: 17, scope: !424)
!427 = !DILocation(line: 7, column: 18, scope: !283, inlinedAt: !426, atomGroup: 1, atomRank: 2)
!428 = !DILocation(line: 177, column: 17, scope: !424, atomGroup: 106, atomRank: 2)
!429 = !DILocation(line: 177, column: 17, scope: !424, atomGroup: 106, atomRank: 1)
!430 = !DILocation(line: 178, column: 25, scope: !431)
!431 = distinct !DILexicalBlock(scope: !424, file: !2, line: 177, column: 49)
!432 = !DILocation(line: 178, column: 25, scope: !431, atomGroup: 107, atomRank: 2)
!433 = !DILocation(line: 178, column: 25, scope: !431, atomGroup: 107, atomRank: 1)
!434 = !DILocation(line: 179, column: 22, scope: !431)
!435 = !DILocation(line: 179, column: 31, scope: !431, atomGroup: 108, atomRank: 1)
!436 = !DILocation(line: 180, column: 13, scope: !431)
!437 = !DILocation(line: 181, column: 26, scope: !438, atomGroup: 109, atomRank: 1)
!438 = distinct !DILexicalBlock(scope: !424, file: !2, line: 180, column: 20)
!439 = !DILocation(line: 182, column: 22, scope: !438)
!440 = !DILocation(line: 182, column: 31, scope: !438, atomGroup: 110, atomRank: 1)
!441 = !DILocation(line: 187, column: 14, scope: !132)
!442 = !DILocation(line: 187, column: 22, scope: !132, atomGroup: 112, atomRank: 1)
!443 = !DILocation(line: 188, column: 40, scope: !132)
!444 = !DILocation(line: 188, column: 29, scope: !132)
!445 = !DILocation(line: 188, column: 54, scope: !132)
!446 = !DILocation(line: 188, column: 9, scope: !132)
!447 = !DILocation(line: 189, column: 40, scope: !132)
!448 = !DILocation(line: 189, column: 29, scope: !132)
!449 = !DILocation(line: 189, column: 54, scope: !132)
!450 = !DILocation(line: 189, column: 9, scope: !132)
!451 = !DILocation(line: 190, column: 9, scope: !132)
!452 = !DILocation(line: 191, column: 14, scope: !132)
!453 = !DILocation(line: 191, column: 20, scope: !132)
!454 = !DILocation(line: 191, column: 20, scope: !132, atomGroup: 113, atomRank: 2)
!455 = !DILocation(line: 191, column: 20, scope: !132, atomGroup: 113, atomRank: 1)
!456 = !DILocation(line: 192, column: 14, scope: !132)
!457 = !DILocation(line: 192, column: 23, scope: !132, atomGroup: 114, atomRank: 1)
!458 = !DILocation(line: 193, column: 18, scope: !132, atomGroup: 115, atomRank: 1)
!459 = !DILocation(line: 194, column: 9, scope: !132, atomGroup: 116, atomRank: 1)
!460 = !DILocation(line: 196, column: 14, scope: !132)
!461 = !DILocation(line: 196, column: 22, scope: !132, atomGroup: 117, atomRank: 1)
!462 = !DILocation(line: 197, column: 40, scope: !132)
!463 = !DILocation(line: 197, column: 29, scope: !132)
!464 = !DILocation(line: 197, column: 54, scope: !132)
!465 = !DILocation(line: 197, column: 9, scope: !132)
!466 = !DILocation(line: 198, column: 9, scope: !132)
!467 = !DILocation(line: 199, column: 14, scope: !132)
!468 = !DILocation(line: 199, column: 20, scope: !132)
!469 = !DILocation(line: 199, column: 20, scope: !132, atomGroup: 118, atomRank: 2)
!470 = !DILocation(line: 199, column: 20, scope: !132, atomGroup: 118, atomRank: 1)
!471 = !DILocation(line: 200, column: 14, scope: !132)
!472 = !DILocation(line: 200, column: 23, scope: !132, atomGroup: 119, atomRank: 1)
!473 = !DILocation(line: 201, column: 17, scope: !132)
!474 = !DILocation(line: 201, column: 17, scope: !132, atomGroup: 120, atomRank: 2)
!475 = !DILocation(line: 201, column: 17, scope: !132, atomGroup: 120, atomRank: 1)
!476 = !DILocation(line: 202, column: 9, scope: !132, atomGroup: 121, atomRank: 1)
!477 = !DILocation(line: 204, column: 14, scope: !132)
!478 = !DILocation(line: 204, column: 22, scope: !132, atomGroup: 122, atomRank: 1)
!479 = !DILocation(line: 205, column: 14, scope: !132)
!480 = !DILocation(line: 205, column: 20, scope: !132)
!481 = !DILocation(line: 205, column: 20, scope: !132, atomGroup: 123, atomRank: 2)
!482 = !DILocation(line: 205, column: 20, scope: !132, atomGroup: 123, atomRank: 1)
!483 = !DILocation(line: 206, column: 18, scope: !132, atomGroup: 124, atomRank: 1)
!484 = !DILocation(line: 207, column: 14, scope: !132)
!485 = !DILocation(line: 207, column: 23, scope: !132, atomGroup: 125, atomRank: 1)
!486 = !DILocation(line: 208, column: 9, scope: !132, atomGroup: 126, atomRank: 1)
!487 = !DILocation(line: 210, column: 14, scope: !132)
!488 = !DILocation(line: 210, column: 22, scope: !132, atomGroup: 127, atomRank: 1)
!489 = !DILocation(line: 211, column: 14, scope: !132)
!490 = !DILocation(line: 211, column: 20, scope: !132)
!491 = !DILocation(line: 211, column: 20, scope: !132, atomGroup: 128, atomRank: 2)
!492 = !DILocation(line: 211, column: 20, scope: !132, atomGroup: 128, atomRank: 1)
!493 = !DILocation(line: 212, column: 17, scope: !132, atomGroup: 129, atomRank: 1)
!494 = !DILocation(line: 213, column: 14, scope: !132)
!495 = !DILocation(line: 213, column: 23, scope: !132, atomGroup: 130, atomRank: 1)
!496 = !DILocation(line: 214, column: 9, scope: !132, atomGroup: 131, atomRank: 1)
!497 = !DILocation(line: 216, column: 14, scope: !132)
!498 = !DILocation(line: 216, column: 22, scope: !132, atomGroup: 132, atomRank: 1)
!499 = !DILocation(line: 217, column: 9, scope: !132)
!500 = !DILocation(line: 218, column: 17, scope: !132)
!501 = !DILocation(line: 218, column: 17, scope: !132, atomGroup: 133, atomRank: 2)
!502 = !DILocation(line: 218, column: 17, scope: !132, atomGroup: 133, atomRank: 1)
!503 = !DILocation(line: 219, column: 14, scope: !132)
!504 = !DILocation(line: 219, column: 23, scope: !132, atomGroup: 134, atomRank: 1)
!505 = !DILocation(line: 220, column: 9, scope: !132, atomGroup: 135, atomRank: 1)
!506 = !DILocation(line: 222, column: 14, scope: !132)
!507 = !DILocation(line: 222, column: 22, scope: !132, atomGroup: 136, atomRank: 1)
!508 = !DILocation(line: 223, column: 35, scope: !131)
!509 = !DILocation(line: 223, column: 34, scope: !131, atomGroup: 137, atomRank: 2)
!510 = !DILocation(line: 0, scope: !131)
!511 = !DILocation(line: 223, column: 51, scope: !131)
!512 = !DILocation(line: 224, column: 35, scope: !134)
!513 = !DILocation(line: 224, column: 34, scope: !134, atomGroup: 138, atomRank: 2)
!514 = !DILocation(line: 0, scope: !134)
!515 = !DILocation(line: 224, column: 51, scope: !134)
!516 = !DILocation(line: 225, column: 9, scope: !132)
!517 = !DILocation(line: 226, column: 14, scope: !132)
!518 = !DILocation(line: 226, column: 20, scope: !132)
!519 = !DILocation(line: 226, column: 20, scope: !132, atomGroup: 139, atomRank: 2)
!520 = !DILocation(line: 226, column: 20, scope: !132, atomGroup: 139, atomRank: 1)
!521 = !DILocation(line: 227, column: 14, scope: !132)
!522 = !DILocation(line: 227, column: 23, scope: !132, atomGroup: 140, atomRank: 1)
!523 = !DILocation(line: 228, column: 17, scope: !132)
!524 = !DILocation(line: 228, column: 17, scope: !132, atomGroup: 141, atomRank: 2)
!525 = !DILocation(line: 228, column: 17, scope: !132, atomGroup: 141, atomRank: 1)
!526 = !DILocation(line: 229, column: 9, scope: !132, atomGroup: 142, atomRank: 1)
!527 = !DILocation(line: 231, column: 14, scope: !132)
!528 = !DILocation(line: 231, column: 22, scope: !132, atomGroup: 143, atomRank: 1)
!529 = !DILocation(line: 233, column: 9, scope: !132, atomGroup: 145, atomRank: 1)
!530 = !DILocation(line: 236, column: 14, scope: !30, atomGroup: 146, atomRank: 3)
!531 = !DILocation(line: 236, column: 13, scope: !30, atomGroup: 146, atomRank: 2)
!532 = !DILocation(line: 237, column: 5, scope: !30)
!533 = !DILocation(line: 238, column: 38, scope: !30)
!534 = !DILocation(line: 238, column: 5, scope: !30)
!535 = !DILocation(line: 239, column: 8, scope: !30)
!536 = !DILocation(line: 239, column: 11, scope: !30, atomGroup: 147, atomRank: 1)
!537 = distinct !DIAssignID()
!538 = !DILocation(line: 240, column: 11, scope: !30, atomGroup: 148, atomRank: 1)
!539 = distinct !DIAssignID()
!540 = !DILocation(line: 241, column: 8, scope: !30)
!541 = !DILocation(line: 241, column: 11, scope: !30, atomGroup: 149, atomRank: 1)
!542 = distinct !DIAssignID()
!543 = !DILocation(line: 242, column: 8, scope: !30)
!544 = !DILocation(line: 242, column: 11, scope: !30, atomGroup: 150, atomRank: 1)
!545 = distinct !DIAssignID()
!546 = !DILocation(line: 243, column: 5, scope: !30)
!547 = !DILocation(line: 244, column: 5, scope: !30)
!548 = !DILocation(line: 245, column: 11, scope: !30, atomGroup: 151, atomRank: 1)
!549 = distinct !DIAssignID()
!550 = !DILocation(line: 246, column: 11, scope: !30, atomGroup: 152, atomRank: 1)
!551 = distinct !DIAssignID()
!552 = !DILocation(line: 247, column: 11, scope: !30, atomGroup: 153, atomRank: 1)
!553 = distinct !DIAssignID()
!554 = !DILocation(line: 248, column: 11, scope: !30, atomGroup: 154, atomRank: 1)
!555 = distinct !DIAssignID()
!556 = !DILocation(line: 249, column: 5, scope: !30)
!557 = !DILocation(line: 250, column: 5, scope: !30)
!558 = !DILocation(line: 251, column: 11, scope: !30, atomGroup: 155, atomRank: 1)
!559 = distinct !DIAssignID()
!560 = !DILocation(line: 252, column: 11, scope: !30, atomGroup: 156, atomRank: 1)
!561 = distinct !DIAssignID()
!562 = !DILocation(line: 253, column: 11, scope: !30, atomGroup: 157, atomRank: 1)
!563 = distinct !DIAssignID()
!564 = !DILocation(line: 254, column: 11, scope: !30, atomGroup: 158, atomRank: 1)
!565 = distinct !DIAssignID()
!566 = !DILocation(line: 255, column: 5, scope: !30)
!567 = !DILocation(line: 256, column: 5, scope: !30)
!568 = !DILocation(line: 257, column: 16, scope: !569)
!569 = distinct !DILexicalBlock(scope: !30, file: !2, line: 257, column: 9)
!570 = !DILocation(line: 257, column: 19, scope: !569)
!571 = !DILocation(line: 257, column: 19, scope: !569, atomGroup: 159, atomRank: 2)
!572 = !DILocation(line: 257, column: 19, scope: !569, atomGroup: 159, atomRank: 1)
!573 = !DILocation(line: 258, column: 9, scope: !574)
!574 = distinct !DILexicalBlock(scope: !569, file: !2, line: 257, column: 24)
!575 = !DILocation(line: 260, column: 16, scope: !576)
!576 = distinct !DILexicalBlock(scope: !30, file: !2, line: 260, column: 9)
!577 = !DILocation(line: 259, column: 5, scope: !574)
!578 = !DILocation(line: 260, column: 19, scope: !576)
!579 = !DILocation(line: 260, column: 19, scope: !576, atomGroup: 160, atomRank: 2)
!580 = !DILocation(line: 260, column: 19, scope: !576, atomGroup: 160, atomRank: 1)
!581 = !DILocation(line: 261, column: 9, scope: !582)
!582 = distinct !DILexicalBlock(scope: !576, file: !2, line: 260, column: 24)
!583 = !DILocation(line: 262, column: 5, scope: !582)
!584 = !DILocation(line: 264, column: 1, scope: !30)
!585 = !DILocation(line: 263, column: 5, scope: !30, atomGroup: 162, atomRank: 1)
!586 = !DISubprogram(name: "SimDay_Cmd", scope: !38, file: !38, line: 94, type: !587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!587 = !DISubroutineType(types: !588)
!588 = !{null, !33}
!589 = !DISubprogram(name: "Snd_PlaySe", scope: !38, file: !38, line: 12, type: !590, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!590 = !DISubroutineType(types: !591)
!591 = !{!33, !59, !33}
!592 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !50, file: !50, line: 165, type: !593, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!593 = !DISubroutineType(types: !594)
!594 = !{null, !33, !33}
!595 = !DISubprogram(name: "Bgm_Stop", scope: !38, file: !38, line: 61, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!596 = !DISubroutineType(types: !597)
!597 = !{null}
!598 = !DISubprogram(name: "StreamSe_Stop", scope: !38, file: !38, line: 60, type: !587, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!599 = !DISubprogram(name: "SimDay_PlayBgm", scope: !38, file: !38, line: 62, type: !596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!600 = !DISubprogram(name: "SimDay_AddChange", scope: !38, file: !38, line: 91, type: !593, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!601 = !DISubprogram(name: "Rand_Range", scope: !38, file: !38, line: 14, type: !602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!602 = !DISubroutineType(types: !603)
!603 = !{!33, !33}
!604 = !DISubprogram(name: "Flash_FindLabel", scope: !50, file: !50, line: 105, type: !605, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!605 = !DISubroutineType(types: !606)
!606 = !{null, !607, !608, !608, !609}
!607 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 64)
!608 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!609 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 64)
!610 = !DISubprogram(name: "Flash_ClipSetOffset", scope: !38, file: !38, line: 59, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!611 = !DISubroutineType(types: !612)
!612 = !{null, !607, !609, !33, !33}
!613 = !DISubprogram(name: "Flash_ClipSetUv", scope: !50, file: !50, line: 108, type: !614, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!614 = !DISubroutineType(types: !615)
!615 = !{null, !607, !609, !616}
!616 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 64)
