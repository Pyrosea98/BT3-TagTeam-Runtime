; ModuleID = '/src/port/build/gen/src/src/battle/view_b.c'
source_filename = "/src/port/build/gen/src/src/battle/view_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @TextBox_SetMaxWidth(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !67 {
    #dbg_value(ptr %0, !100, !DIExpression(), !102)
    #dbg_value(i32 %1, !101, !DIExpression(), !102)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !103
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !103
  store i32 %1, ptr addrspace(271) %4, align 4, !dbg !104
  %5 = load i32, ptr addrspace(271) %3, align 4, !dbg !105
  %6 = or i32 %5, 8, !dbg !106
  store i32 %6, ptr addrspace(271) %3, align 4, !dbg !107
  ret void, !dbg !108
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @TextBox_SetMaxHeight(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !109 {
    #dbg_value(ptr %0, !111, !DIExpression(), !113)
    #dbg_value(i32 %1, !112, !DIExpression(), !113)
  %3 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !114
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !114
  store i32 %1, ptr addrspace(271) %4, align 4, !dbg !115
  %5 = load i32, ptr addrspace(271) %3, align 4, !dbg !116
  %6 = or i32 %5, 16, !dbg !117
  store i32 %6, ptr addrspace(271) %3, align 4, !dbg !118
  ret void, !dbg !119
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @TextBox_SetMaxSize(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !120 {
    #dbg_value(ptr %0, !124, !DIExpression(), !127)
    #dbg_value(i32 %1, !125, !DIExpression(), !127)
    #dbg_value(i32 %2, !126, !DIExpression(), !127)
    #dbg_value(ptr %0, !100, !DIExpression(), !128)
    #dbg_value(i32 %1, !101, !DIExpression(), !128)
  %4 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !130
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 40, !dbg !130
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !131
  %6 = load i32, ptr addrspace(271) %4, align 4, !dbg !132
  %7 = or i32 %6, 8, !dbg !133
  store i32 %7, ptr addrspace(271) %4, align 4, !dbg !134
    #dbg_value(ptr %0, !111, !DIExpression(), !135)
    #dbg_value(i32 %2, !112, !DIExpression(), !135)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 44, !dbg !137
  store i32 %2, ptr addrspace(271) %8, align 4, !dbg !138
  %9 = load i32, ptr addrspace(271) %4, align 4, !dbg !139
  %10 = or i32 %9, 16, !dbg !140
  store i32 %10, ptr addrspace(271) %4, align 4, !dbg !141
  ret void, !dbg !142
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @TextBox_SetLineOffsets(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !143 {
    #dbg_value(ptr %0, !147, !DIExpression(), !153)
    #dbg_value(i32 %1, !148, !DIExpression(), !153)
    #dbg_value(i32 %2, !149, !DIExpression(), !153)
    #dbg_value(i32 %3, !150, !DIExpression(), !153)
    #dbg_value(i32 %4, !151, !DIExpression(), !153)
    #dbg_value(i32 %5, !152, !DIExpression(), !153)
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !154
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !155
  %9 = or i32 %8, 32, !dbg !156
  store i32 %9, ptr addrspace(271) %7, align 4, !dbg !157
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !158
  store i32 %1, ptr addrspace(271) %10, align 4, !dbg !159
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !160
  store i32 %2, ptr addrspace(271) %11, align 4, !dbg !161
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !162
  store i32 %3, ptr addrspace(271) %12, align 4, !dbg !163
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !164
  store i32 %4, ptr addrspace(271) %13, align 4, !dbg !165
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !166
  store i32 %5, ptr addrspace(271) %14, align 4, !dbg !167
  ret void, !dbg !168
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @TextBox_SetSpacing(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !169 {
    #dbg_value(ptr %0, !171, !DIExpression(), !174)
    #dbg_value(i32 %1, !172, !DIExpression(), !174)
    #dbg_value(i32 %2, !173, !DIExpression(), !174)
  %4 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !175
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !176
  %6 = or i32 %5, 64, !dbg !177
  store i32 %6, ptr addrspace(271) %4, align 4, !dbg !178
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !179
  store i32 %1, ptr addrspace(271) %7, align 4, !dbg !180
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 76, !dbg !181
  store i32 %2, ptr addrspace(271) %8, align 4, !dbg !182
  ret void, !dbg !183
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @TextBox_DrawClip(ptr noundef captures(none) %0, ptr noundef readonly captures(address_is_null) %1) #1 !dbg !184 {
    #dbg_value(ptr %0, !213, !DIExpression(), !216)
    #dbg_value(ptr %1, !214, !DIExpression(), !216)
  %3 = icmp eq ptr %1, null, !dbg !217
  br i1 %3, label %4, label %7, !dbg !219

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 27
  %6 = load i8, ptr %5, align 1, !dbg !220
  br label %126, !dbg !219

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !222
  %9 = load i32, ptr %8, align 4, !dbg !222
  %10 = sitofp i32 %9 to float, !dbg !224
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !225
  %12 = load float, ptr %11, align 4, !dbg !225
  %13 = fadd float %12, %10, !dbg !226
  %14 = fptosi float %13 to i32, !dbg !227
  store i32 %14, ptr %8, align 4, !dbg !228
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !229
  %16 = load i32, ptr %15, align 4, !dbg !229
  %17 = sitofp i32 %16 to float, !dbg !230
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !231
  %19 = load float, ptr %18, align 4, !dbg !231
  %20 = fadd float %19, %17, !dbg !232
  %21 = fptosi float %20 to i32, !dbg !233
  store i32 %21, ptr %15, align 4, !dbg !234
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !235
  %23 = load i8, ptr %22, align 4, !dbg !236
  %24 = uitofp i8 %23 to float, !dbg !237
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !238
  %26 = load float, ptr %25, align 4, !dbg !239
  %27 = fmul float %26, %24, !dbg !240
  %28 = fptosi float %27 to i32, !dbg !241
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !242
  %30 = load i16, ptr %29, align 4, !dbg !243
  %31 = sext i16 %30 to i32, !dbg !244
  %32 = add nsw i32 %28, %31, !dbg !245
    #dbg_value(i32 %32, !246, !DIExpression(), !251)
  %33 = tail call i32 @llvm.smax.i32(i32 %32, i32 0), !dbg !253
  %34 = tail call i32 @llvm.umin.i32(i32 %33, i32 255), !dbg !253
  %35 = trunc nuw i32 %34 to i8, !dbg !254
  store i8 %35, ptr %22, align 4, !dbg !255
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 25, !dbg !256
  %37 = load i8, ptr %36, align 1, !dbg !256
  %38 = uitofp i8 %37 to float, !dbg !257
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !258
  %40 = load float, ptr %39, align 4, !dbg !258
  %41 = fmul float %40, %38, !dbg !259
  %42 = fptosi float %41 to i32, !dbg !260
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 102, !dbg !261
  %44 = load i16, ptr %43, align 2, !dbg !261
  %45 = sext i16 %44 to i32, !dbg !262
  %46 = add nsw i32 %42, %45, !dbg !263
    #dbg_value(i32 %46, !246, !DIExpression(), !264)
  %47 = tail call i32 @llvm.smax.i32(i32 %46, i32 0), !dbg !266
  %48 = tail call i32 @llvm.umin.i32(i32 %47, i32 255), !dbg !266
  %49 = trunc nuw i32 %48 to i8, !dbg !267
  store i8 %49, ptr %36, align 1, !dbg !268
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 26, !dbg !269
  %51 = load i8, ptr %50, align 2, !dbg !269
  %52 = uitofp i8 %51 to float, !dbg !270
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !271
  %54 = load float, ptr %53, align 4, !dbg !271
  %55 = fmul float %54, %52, !dbg !272
  %56 = fptosi float %55 to i32, !dbg !273
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !274
  %58 = load i16, ptr %57, align 4, !dbg !274
  %59 = sext i16 %58 to i32, !dbg !275
  %60 = add nsw i32 %56, %59, !dbg !276
    #dbg_value(i32 %60, !246, !DIExpression(), !277)
  %61 = tail call i32 @llvm.smax.i32(i32 %60, i32 0), !dbg !279
  %62 = tail call i32 @llvm.umin.i32(i32 %61, i32 255), !dbg !279
  %63 = trunc nuw i32 %62 to i8, !dbg !280
  store i8 %63, ptr %50, align 2, !dbg !281
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 27, !dbg !282
  %65 = load i8, ptr %64, align 1, !dbg !282
  %66 = uitofp i8 %65 to float, !dbg !283
  %67 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !284
  %68 = load float, ptr %67, align 4, !dbg !284
  %69 = fmul float %68, %66, !dbg !285
  %70 = fptosi float %69 to i32, !dbg !286
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 106, !dbg !287
  %72 = load i16, ptr %71, align 2, !dbg !287
  %73 = sext i16 %72 to i32, !dbg !288
  %74 = add nsw i32 %70, %73, !dbg !289
    #dbg_value(i32 %74, !246, !DIExpression(), !290)
  %75 = tail call i32 @llvm.smax.i32(i32 %74, i32 0), !dbg !292
  %76 = tail call i32 @llvm.umin.i32(i32 %75, i32 255), !dbg !292
  %77 = trunc nuw i32 %76 to i8, !dbg !293
  store i8 %77, ptr %64, align 1, !dbg !294
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !295
  %79 = load i8, ptr %78, align 4, !dbg !296
  %80 = uitofp i8 %79 to float, !dbg !297
  %81 = load float, ptr %25, align 4, !dbg !298
  %82 = fmul float %81, %80, !dbg !299
  %83 = fptosi float %82 to i32, !dbg !300
  %84 = load i16, ptr %29, align 4, !dbg !301
  %85 = sext i16 %84 to i32, !dbg !302
  %86 = add nsw i32 %83, %85, !dbg !303
    #dbg_value(i32 %86, !246, !DIExpression(), !304)
  %87 = tail call i32 @llvm.smax.i32(i32 %86, i32 0), !dbg !306
  %88 = tail call i32 @llvm.umin.i32(i32 %87, i32 255), !dbg !306
  %89 = trunc nuw i32 %88 to i8, !dbg !307
  store i8 %89, ptr %78, align 4, !dbg !308
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 29, !dbg !309
  %91 = load i8, ptr %90, align 1, !dbg !309
  %92 = uitofp i8 %91 to float, !dbg !310
  %93 = load float, ptr %39, align 4, !dbg !311
  %94 = fmul float %93, %92, !dbg !312
  %95 = fptosi float %94 to i32, !dbg !313
  %96 = load i16, ptr %43, align 2, !dbg !314
  %97 = sext i16 %96 to i32, !dbg !315
  %98 = add nsw i32 %95, %97, !dbg !316
    #dbg_value(i32 %98, !246, !DIExpression(), !317)
  %99 = tail call i32 @llvm.smax.i32(i32 %98, i32 0), !dbg !319
  %100 = tail call i32 @llvm.umin.i32(i32 %99, i32 255), !dbg !319
  %101 = trunc nuw i32 %100 to i8, !dbg !320
  store i8 %101, ptr %90, align 1, !dbg !321
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 30, !dbg !322
  %103 = load i8, ptr %102, align 2, !dbg !322
  %104 = uitofp i8 %103 to float, !dbg !323
  %105 = load float, ptr %53, align 4, !dbg !324
  %106 = fmul float %105, %104, !dbg !325
  %107 = fptosi float %106 to i32, !dbg !326
  %108 = load i16, ptr %57, align 4, !dbg !327
  %109 = sext i16 %108 to i32, !dbg !328
  %110 = add nsw i32 %107, %109, !dbg !329
    #dbg_value(i32 %110, !246, !DIExpression(), !330)
  %111 = tail call i32 @llvm.smax.i32(i32 %110, i32 0), !dbg !332
  %112 = tail call i32 @llvm.umin.i32(i32 %111, i32 255), !dbg !332
  %113 = trunc nuw i32 %112 to i8, !dbg !333
  store i8 %113, ptr %102, align 2, !dbg !334
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 31, !dbg !335
  %115 = load i8, ptr %114, align 1, !dbg !335
  %116 = uitofp i8 %115 to float, !dbg !336
  %117 = load float, ptr %67, align 4, !dbg !337
  %118 = fmul float %117, %116, !dbg !338
  %119 = fptosi float %118 to i32, !dbg !339
  %120 = load i16, ptr %71, align 2, !dbg !340
  %121 = sext i16 %120 to i32, !dbg !341
  %122 = add nsw i32 %119, %121, !dbg !342
    #dbg_value(i32 %122, !246, !DIExpression(), !343)
  %123 = tail call i32 @llvm.smax.i32(i32 %122, i32 0), !dbg !345
  %124 = tail call i32 @llvm.umin.i32(i32 %123, i32 255), !dbg !345
  %125 = trunc nuw i32 %124 to i8, !dbg !346
  store i8 %125, ptr %114, align 1, !dbg !347
  br label %126, !dbg !348

126:                                              ; preds = %4, %7
  %127 = phi i8 [ %6, %4 ], [ %77, %7 ], !dbg !220
  %128 = icmp eq i8 %127, 0, !dbg !349
  br i1 %128, label %188, label %129, !dbg !350

129:                                              ; preds = %126
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 27, !dbg !220
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !351
  %132 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !352
  %133 = load i8, ptr %132, align 4, !dbg !354
  %134 = zext i8 %133 to i32, !dbg !354
  %135 = getelementptr inbounds nuw i8, ptr %0, i64 30, !dbg !355
  %136 = load i8, ptr %135, align 2, !dbg !355
  %137 = zext i8 %136 to i32, !dbg !355
  %138 = shl nuw nsw i32 %137, 16, !dbg !356
  %139 = getelementptr inbounds nuw i8, ptr %0, i64 31, !dbg !357
  %140 = load i8, ptr %139, align 1, !dbg !357
  %141 = zext i8 %140 to i32, !dbg !357
  %142 = shl nuw i32 %141, 24, !dbg !358
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 29, !dbg !359
  %144 = load i8, ptr %143, align 1, !dbg !359
  %145 = zext i8 %144 to i32, !dbg !359
  %146 = shl nuw nsw i32 %145, 8, !dbg !360
  %147 = or disjoint i32 %138, %134, !dbg !361
  %148 = or disjoint i32 %147, %142, !dbg !362
  %149 = or disjoint i32 %148, %146, !dbg !363
    #dbg_value(i32 %149, !215, !DIExpression(), !216)
  tail call void @Font_PushStyle() #4, !dbg !364
  %150 = load i32, ptr %0, align 4, !dbg !365
  tail call void @Font_SetAlign(i32 noundef %150) #4, !dbg !366
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !367
  %152 = load float, ptr %151, align 4, !dbg !367
  %153 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !368
  %154 = load float, ptr %153, align 4, !dbg !368
  tail call void @Font_SetScaleXY(float noundef %152, float noundef %154) #4, !dbg !369
  %155 = load i8, ptr %131, align 4, !dbg !370
  %156 = zext i8 %155 to i32, !dbg !370
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 25, !dbg !371
  %158 = load i8, ptr %157, align 1, !dbg !371
  %159 = zext i8 %158 to i32, !dbg !371
  %160 = getelementptr inbounds nuw i8, ptr %0, i64 26, !dbg !372
  %161 = load i8, ptr %160, align 2, !dbg !372
  %162 = zext i8 %161 to i32, !dbg !372
  %163 = load i8, ptr %130, align 1, !dbg !373
  %164 = zext i8 %163 to i32, !dbg !373
  tail call void @Font_SetColorRGBA(i32 noundef %156, i32 noundef %159, i32 noundef %162, i32 noundef %164) #4, !dbg !374
  tail call void @Font_SetShadowMode(i32 noundef 2) #4, !dbg !375
  tail call void @Font_SetShadowOffset(i32 noundef 1, i32 noundef 2) #4, !dbg !376
  tail call void @Font_SetShadowColor(i32 noundef %149) #4, !dbg !377
  %165 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !378
  %166 = load i32, ptr %165, align 4, !dbg !379
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !380
  %168 = load i32, ptr %167, align 4, !dbg !380
  %169 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !381
  %170 = load i32, ptr %169, align 4, !dbg !381
  %171 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !382
  %172 = load i32, ptr %171, align 4, !dbg !382
  tail call void @Font_SetClip(i32 noundef %166, i32 noundef %168, i32 noundef %170, i32 noundef %172) #4, !dbg !383
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !384
  %174 = load i32, ptr %173, align 4, !dbg !384
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !385
  %176 = load i32, ptr %175, align 4, !dbg !385
  tail call void @Font_SetSpacing(i32 noundef %174, i32 noundef %176) #4, !dbg !386
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !387
  %178 = load i32, ptr %177, align 4, !dbg !387
  %179 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !388
  %180 = load i32, ptr %179, align 4, !dbg !388
  %181 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !389
  %182 = load ptr addrspace(271), ptr %181, align 4, !dbg !389
  %183 = addrspacecast ptr addrspace(271) %182 to ptr, !dbg !390
  tail call void @Font_PrintAt(i32 noundef %178, i32 noundef %180, ptr noundef %183) #4, !dbg !391
  tail call void @Font_PopStyle() #4, !dbg !392
  %184 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !393
  %185 = load i32, ptr %184, align 4, !dbg !393
  %186 = icmp eq i32 %185, 1, !dbg !395
  br i1 %186, label %188, label %187, !dbg !396

187:                                              ; preds = %129
  tail call void @Font_FlushAll() #4, !dbg !397
  tail call void @Gfx_AddDefaultEnv() #4, !dbg !399
  br label %188, !dbg !400

188:                                              ; preds = %129, %187, %126
  ret i32 undef, !dbg !401
}

; Function Attrs: noimplicitfloat
declare !dbg !402 dso_local void @Font_PushStyle() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !405 dso_local void @Font_SetAlign(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !408 dso_local void @Font_SetScaleXY(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !411 dso_local void @Font_SetColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !414 dso_local void @Font_SetShadowMode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !415 dso_local void @Font_SetShadowOffset(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !418 dso_local void @Font_SetShadowColor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !421 dso_local void @Font_SetClip(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !422 dso_local void @Font_SetSpacing(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !423 dso_local void @Font_PrintAt(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !427 dso_local void @Font_PopStyle() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local void @Font_FlushAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !429 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TextBox_AttachLine(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef %5) local_unnamed_addr #1 !dbg !430 {
    #dbg_value(ptr %0, !451, !DIExpression(), !463)
    #dbg_value(ptr %1, !452, !DIExpression(), !463)
    #dbg_value(i32 %2, !453, !DIExpression(), !463)
    #dbg_value(i32 %3, !454, !DIExpression(), !463)
    #dbg_value(i32 %4, !455, !DIExpression(), !463)
    #dbg_value(ptr %5, !456, !DIExpression(), !463)
  %7 = icmp slt i32 %4, 0, !dbg !464
  br i1 %7, label %11, label %8, !dbg !466

8:                                                ; preds = %6
  %9 = load i32, ptr %1, align 4, !dbg !467
  %10 = icmp slt i32 %9, 0, !dbg !468
  br i1 %10, label %11, label %12, !dbg !469

11:                                               ; preds = %8, %6
  tail call void @Flash_ClipSetCallbackC(ptr noundef %0, ptr noundef %1, ptr noundef null, ptr noundef null) #4, !dbg !470
  br label %165, !dbg !472

12:                                               ; preds = %8
    #dbg_value(i32 0, !458, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !463)
    #dbg_value(i32 0, !458, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !463)
  %13 = tail call float @Flash_ClipGetAlpha(ptr noundef %0, ptr noundef nonnull %1) #4, !dbg !473
    #dbg_value(float %13, !461, !DIExpression(), !463)
  %14 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !474
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !474
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !474
  %17 = getelementptr inbounds nuw i32, ptr addrspace(271) %16, i32 %4, !dbg !475
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !475
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !475
  %20 = and i32 %19, -4, !dbg !476
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 %20, !dbg !477
    #dbg_value(ptr addrspace(271) %21, !462, !DIExpression(), !463)
  %22 = load i32, ptr addrspace(271) %14, align 4, !dbg !478
  %23 = and i32 %22, 8, !dbg !480
  %24 = icmp eq i32 %23, 0, !dbg !481
  br i1 %24, label %35, label %25, !dbg !482

25:                                               ; preds = %12
  %26 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !483
  %27 = tail call i32 @Font_GetWidth(ptr noundef %26) #4, !dbg !485
    #dbg_value(i32 %27, !457, !DIExpression(), !463)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 40, !dbg !486
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !486
  %30 = icmp slt i32 %29, %27, !dbg !488
  br i1 %30, label %31, label %35, !dbg !489

31:                                               ; preds = %25
  %32 = sitofp i32 %29 to float, !dbg !490
  %33 = sitofp i32 %27 to float, !dbg !492
  %34 = fdiv float %32, %33, !dbg !493
    #dbg_value(float %34, !460, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !463)
  br label %35, !dbg !494

35:                                               ; preds = %12, %25, %31
  %36 = phi float [ %34, %31 ], [ 1.000000e+00, %25 ], [ 1.000000e+00, %12 ], !dbg !495
    #dbg_value(float %36, !460, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !463)
  %37 = load i32, ptr addrspace(271) %14, align 4, !dbg !496
  %38 = and i32 %37, 16, !dbg !498
  %39 = icmp eq i32 %38, 0, !dbg !499
  br i1 %39, label %50, label %40, !dbg !500

40:                                               ; preds = %35
  %41 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !501
  %42 = tail call i32 @Font_GetHeight(ptr noundef %41) #4, !dbg !503
    #dbg_value(i32 %42, !457, !DIExpression(), !463)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 44, !dbg !504
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !504
  %45 = icmp slt i32 %44, %42, !dbg !506
  br i1 %45, label %46, label %50, !dbg !507

46:                                               ; preds = %40
  %47 = sitofp i32 %44 to float, !dbg !508
  %48 = sitofp i32 %42 to float, !dbg !510
  %49 = fdiv float %47, %48, !dbg !511
    #dbg_value(float %49, !460, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !463)
  br label %50, !dbg !512

50:                                               ; preds = %35, %40, %46
  %51 = phi float [ %49, %46 ], [ 1.000000e+00, %40 ], [ 1.000000e+00, %35 ], !dbg !513
    #dbg_value(float %51, !460, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !463)
  %52 = load i32, ptr addrspace(271) %14, align 4, !dbg !514
  %53 = and i32 %52, 32, !dbg !516
  %54 = icmp eq i32 %53, 0, !dbg !517
  br i1 %54, label %65, label %55, !dbg !518

55:                                               ; preds = %50
  %56 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !519
  %57 = tail call i32 @Font_CountLines(ptr noundef %56) #4, !dbg !521
  %58 = add i32 %57, -1, !dbg !522
  %59 = icmp ult i32 %58, 5, !dbg !522
  br i1 %59, label %60, label %65, !dbg !522

60:                                               ; preds = %55
  %61 = shl nuw nsw i32 %58, 2, !dbg !522
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %61, !dbg !523
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 20, !dbg !523
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !523
  br label %65, !dbg !525

65:                                               ; preds = %55, %60, %50
  %66 = phi i32 [ 0, %55 ], [ 0, %50 ], [ %64, %60 ], !dbg !526
    #dbg_value(i32 %66, !458, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !463)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !525
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !525
  %69 = add nsw i32 %68, %2, !dbg !527
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !528
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 88, !dbg !529
  store i32 %69, ptr addrspace(271) %71, align 4, !dbg !530
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !531
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !531
  %74 = add i32 %66, %3, !dbg !532
  %75 = add i32 %74, %73, !dbg !533
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 92, !dbg !534
  store i32 %75, ptr addrspace(271) %76, align 4, !dbg !535
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !536
  store float %36, ptr addrspace(271) %77, align 4, !dbg !537
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 100, !dbg !538
  store float %51, ptr addrspace(271) %78, align 4, !dbg !539
  %79 = load i32, ptr addrspace(271) %14, align 4, !dbg !540
  %80 = and i32 %79, 2, !dbg !542
  %81 = icmp eq i32 %80, 0, !dbg !543
  br i1 %81, label %92, label %82, !dbg !544

82:                                               ; preds = %65
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !545
  %84 = load i8, ptr addrspace(271) %83, align 4, !dbg !547
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 49, !dbg !548
  %86 = load i8, ptr addrspace(271) %85, align 1, !dbg !549
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 50, !dbg !550
  %88 = load i8, ptr addrspace(271) %87, align 2, !dbg !551
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 51, !dbg !552
  %90 = load i8, ptr addrspace(271) %89, align 1, !dbg !552
  %91 = uitofp i8 %90 to float, !dbg !552
  br label %92, !dbg !553

92:                                               ; preds = %65, %82
  %93 = phi float [ %91, %82 ], [ 1.280000e+02, %65 ]
  %94 = phi i8 [ %84, %82 ], [ -1, %65 ], !dbg !554
  %95 = phi i8 [ %86, %82 ], [ -1, %65 ], !dbg !555
  %96 = phi i8 [ %88, %82 ], [ -1, %65 ], !dbg !556
  %97 = fmul float %13, %93, !dbg !557
  %98 = fptoui float %97 to i32, !dbg !558
  %99 = trunc i32 %98 to i8, !dbg !559
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 104, !dbg !560
  store i8 %94, ptr addrspace(271) %100, align 4, !dbg !554
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 105, !dbg !560
  store i8 %95, ptr addrspace(271) %101, align 1, !dbg !555
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 106, !dbg !560
  store i8 %96, ptr addrspace(271) %102, align 2, !dbg !556
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 107, !dbg !560
  store i8 %99, ptr addrspace(271) %103, align 1, !dbg !561
  %104 = load i32, ptr addrspace(271) %14, align 4, !dbg !562
  %105 = and i32 %104, 4, !dbg !564
  %106 = icmp eq i32 %105, 0, !dbg !565
  br i1 %106, label %117, label %107, !dbg !566

107:                                              ; preds = %92
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !567
  %109 = load i8, ptr addrspace(271) %108, align 4, !dbg !569
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 53, !dbg !570
  %111 = load i8, ptr addrspace(271) %110, align 1, !dbg !571
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 54, !dbg !572
  %113 = load i8, ptr addrspace(271) %112, align 2, !dbg !573
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 55, !dbg !574
  %115 = load i8, ptr addrspace(271) %114, align 1, !dbg !574
  %116 = uitofp i8 %115 to float, !dbg !574
  br label %117, !dbg !575

117:                                              ; preds = %92, %107
  %118 = phi float [ %116, %107 ], [ 6.400000e+01, %92 ]
  %119 = phi i8 [ %109, %107 ], [ 32, %92 ], !dbg !576
  %120 = phi i8 [ %111, %107 ], [ 32, %92 ], !dbg !577
  %121 = phi i8 [ %113, %107 ], [ 32, %92 ], !dbg !578
  %122 = fmul float %13, %118, !dbg !579
  %123 = fptoui float %122 to i32, !dbg !580
  %124 = trunc i32 %123 to i8, !dbg !581
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 108, !dbg !582
  store i8 %119, ptr addrspace(271) %125, align 4, !dbg !576
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 109, !dbg !582
  store i8 %120, ptr addrspace(271) %126, align 1, !dbg !577
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 110, !dbg !582
  store i8 %121, ptr addrspace(271) %127, align 2, !dbg !578
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 111, !dbg !582
  store i8 %124, ptr addrspace(271) %128, align 1, !dbg !583
  %129 = load i32, ptr addrspace(271) %14, align 4, !dbg !584
  %130 = and i32 %129, 1, !dbg !586
  %131 = icmp eq i32 %130, 0, !dbg !587
  br i1 %131, label %141, label %132, !dbg !588

132:                                              ; preds = %117
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !589
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !591
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 60, !dbg !592
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !593
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !594
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !595
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 68, !dbg !596
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !597
  br label %141, !dbg !598

141:                                              ; preds = %117, %132
  %142 = phi i32 [ %138, %132 ], [ 511, %117 ], !dbg !599
  %143 = phi i32 [ %140, %132 ], [ 447, %117 ], !dbg !600
  %144 = phi i32 [ %134, %132 ], [ 0, %117 ], !dbg !601
  %145 = phi i32 [ %136, %132 ], [ 0, %117 ], !dbg !602
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 120, !dbg !603
  store i32 %142, ptr addrspace(271) %146, align 4, !dbg !599
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 124, !dbg !603
  store i32 %143, ptr addrspace(271) %147, align 4, !dbg !600
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 112, !dbg !603
  store i32 %144, ptr addrspace(271) %148, align 4, !dbg !601
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 116, !dbg !603
  store i32 %145, ptr addrspace(271) %149, align 4, !dbg !602
  %150 = load i32, ptr addrspace(271) %14, align 4, !dbg !604
  %151 = and i32 %150, 64, !dbg !606
  %152 = icmp eq i32 %151, 0, !dbg !607
  br i1 %152, label %158, label %153, !dbg !608

153:                                              ; preds = %141
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 72, !dbg !609
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !611
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 76, !dbg !612
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !613
  br label %158, !dbg !614

158:                                              ; preds = %141, %153
  %159 = phi i32 [ %155, %153 ], [ 0, %141 ], !dbg !615
  %160 = phi i32 [ %157, %153 ], [ 0, %141 ], !dbg !616
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 132, !dbg !617
  store i32 %159, ptr addrspace(271) %161, align 4, !dbg !615
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 136, !dbg !617
  store i32 %160, ptr addrspace(271) %162, align 4, !dbg !616
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 84, !dbg !618
  store ptr addrspace(271) %21, ptr addrspace(271) %163, align 4, !dbg !619
  %164 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !620
  tail call void @Flash_ClipSetCallbackC(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull @TextBox_DrawClip, ptr noundef %164) #4, !dbg !621
  br label %165, !dbg !622

165:                                              ; preds = %158, %11
  ret void, !dbg !623
}

; Function Attrs: noimplicitfloat
declare !dbg !624 dso_local void @Flash_ClipSetCallbackC(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !628 dso_local float @Flash_ClipGetAlpha(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !631 dso_local i32 @Font_GetWidth(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !634 dso_local i32 @Font_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local i32 @Font_CountLines(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @TextBox_AttachString(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, ptr noundef %5) local_unnamed_addr #1 !dbg !636 {
    #dbg_value(ptr %0, !640, !DIExpression(), !650)
    #dbg_value(ptr %1, !641, !DIExpression(), !650)
    #dbg_value(i32 %2, !642, !DIExpression(), !650)
    #dbg_value(i32 %3, !643, !DIExpression(), !650)
    #dbg_value(ptr %4, !644, !DIExpression(), !650)
    #dbg_value(ptr %5, !645, !DIExpression(), !650)
  %7 = load i32, ptr %1, align 4, !dbg !651
  %8 = icmp slt i32 %7, 0, !dbg !653
  br i1 %8, label %9, label %10, !dbg !654

9:                                                ; preds = %6
  tail call void @Flash_ClipSetCallbackC(ptr noundef %0, ptr noundef nonnull %1, ptr noundef null, ptr noundef null) #4, !dbg !655
  br label %154, !dbg !657

10:                                               ; preds = %6
    #dbg_value(i32 0, !647, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !650)
    #dbg_value(i32 0, !647, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !650)
  %11 = tail call float @Flash_ClipGetAlpha(ptr noundef %0, ptr noundef nonnull %1) #4, !dbg !658
    #dbg_value(float %11, !649, !DIExpression(), !650)
  %12 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !659
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !659
  %14 = and i32 %13, 8, !dbg !661
  %15 = icmp eq i32 %14, 0, !dbg !662
  br i1 %15, label %25, label %16, !dbg !663

16:                                               ; preds = %10
  %17 = tail call i32 @Font_GetWidth(ptr noundef %4) #4, !dbg !664
    #dbg_value(i32 %17, !646, !DIExpression(), !650)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 40, !dbg !666
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !666
  %20 = icmp slt i32 %19, %17, !dbg !668
  br i1 %20, label %21, label %25, !dbg !669

21:                                               ; preds = %16
  %22 = sitofp i32 %19 to float, !dbg !670
  %23 = sitofp i32 %17 to float, !dbg !672
  %24 = fdiv float %22, %23, !dbg !673
    #dbg_value(float %24, !648, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !650)
  br label %25, !dbg !674

25:                                               ; preds = %10, %16, %21
  %26 = phi float [ %24, %21 ], [ 1.000000e+00, %16 ], [ 1.000000e+00, %10 ], !dbg !675
    #dbg_value(float %26, !648, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !650)
  %27 = load i32, ptr addrspace(271) %12, align 4, !dbg !676
  %28 = and i32 %27, 16, !dbg !678
  %29 = icmp eq i32 %28, 0, !dbg !679
  br i1 %29, label %39, label %30, !dbg !680

30:                                               ; preds = %25
  %31 = tail call i32 @Font_GetHeight(ptr noundef %4) #4, !dbg !681
    #dbg_value(i32 %31, !646, !DIExpression(), !650)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 44, !dbg !683
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !683
  %34 = icmp slt i32 %33, %31, !dbg !685
  br i1 %34, label %35, label %39, !dbg !686

35:                                               ; preds = %30
  %36 = sitofp i32 %33 to float, !dbg !687
  %37 = sitofp i32 %31 to float, !dbg !689
  %38 = fdiv float %36, %37, !dbg !690
    #dbg_value(float %38, !648, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !650)
  br label %39, !dbg !691

39:                                               ; preds = %25, %30, %35
  %40 = phi float [ %38, %35 ], [ 1.000000e+00, %30 ], [ 1.000000e+00, %25 ], !dbg !692
    #dbg_value(float %40, !648, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !650)
  %41 = load i32, ptr addrspace(271) %12, align 4, !dbg !693
  %42 = and i32 %41, 32, !dbg !695
  %43 = icmp eq i32 %42, 0, !dbg !696
  br i1 %43, label %53, label %44, !dbg !697

44:                                               ; preds = %39
  %45 = tail call i32 @Font_CountLines(ptr noundef %4) #4, !dbg !698
  %46 = add i32 %45, -1, !dbg !700
  %47 = icmp ult i32 %46, 5, !dbg !700
  br i1 %47, label %48, label %53, !dbg !700

48:                                               ; preds = %44
  %49 = shl nuw nsw i32 %46, 2, !dbg !700
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 %49, !dbg !701
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 20, !dbg !701
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !701
  br label %53, !dbg !703

53:                                               ; preds = %44, %48, %39
  %54 = phi i32 [ 0, %44 ], [ 0, %39 ], [ %52, %48 ], !dbg !704
    #dbg_value(i32 %54, !647, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !650)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !703
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !703
  %57 = add nsw i32 %56, %2, !dbg !705
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 80, !dbg !706
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 88, !dbg !707
  store i32 %57, ptr addrspace(271) %59, align 4, !dbg !708
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !709
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !709
  %62 = add i32 %54, %3, !dbg !710
  %63 = add i32 %62, %61, !dbg !711
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 92, !dbg !712
  store i32 %63, ptr addrspace(271) %64, align 4, !dbg !713
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96, !dbg !714
  store float %26, ptr addrspace(271) %65, align 4, !dbg !715
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 100, !dbg !716
  store float %40, ptr addrspace(271) %66, align 4, !dbg !717
  %67 = load i32, ptr addrspace(271) %12, align 4, !dbg !718
  %68 = and i32 %67, 2, !dbg !720
  %69 = icmp eq i32 %68, 0, !dbg !721
  br i1 %69, label %80, label %70, !dbg !722

70:                                               ; preds = %53
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !723
  %72 = load i8, ptr addrspace(271) %71, align 4, !dbg !725
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 49, !dbg !726
  %74 = load i8, ptr addrspace(271) %73, align 1, !dbg !727
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 50, !dbg !728
  %76 = load i8, ptr addrspace(271) %75, align 2, !dbg !729
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 51, !dbg !730
  %78 = load i8, ptr addrspace(271) %77, align 1, !dbg !730
  %79 = uitofp i8 %78 to float, !dbg !730
  br label %80, !dbg !731

80:                                               ; preds = %53, %70
  %81 = phi float [ %79, %70 ], [ 1.280000e+02, %53 ]
  %82 = phi i8 [ %72, %70 ], [ -1, %53 ], !dbg !732
  %83 = phi i8 [ %74, %70 ], [ -1, %53 ], !dbg !733
  %84 = phi i8 [ %76, %70 ], [ -1, %53 ], !dbg !734
  %85 = fmul float %11, %81, !dbg !735
  %86 = fptoui float %85 to i32, !dbg !736
  %87 = trunc i32 %86 to i8, !dbg !737
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 104, !dbg !738
  store i8 %82, ptr addrspace(271) %88, align 4, !dbg !732
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 105, !dbg !738
  store i8 %83, ptr addrspace(271) %89, align 1, !dbg !733
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 106, !dbg !738
  store i8 %84, ptr addrspace(271) %90, align 2, !dbg !734
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 107, !dbg !738
  store i8 %87, ptr addrspace(271) %91, align 1, !dbg !739
  %92 = load i32, ptr addrspace(271) %12, align 4, !dbg !740
  %93 = and i32 %92, 4, !dbg !742
  %94 = icmp eq i32 %93, 0, !dbg !743
  br i1 %94, label %105, label %95, !dbg !744

95:                                               ; preds = %80
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 52, !dbg !745
  %97 = load i8, ptr addrspace(271) %96, align 4, !dbg !747
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 53, !dbg !748
  %99 = load i8, ptr addrspace(271) %98, align 1, !dbg !749
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 54, !dbg !750
  %101 = load i8, ptr addrspace(271) %100, align 2, !dbg !751
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 55, !dbg !752
  %103 = load i8, ptr addrspace(271) %102, align 1, !dbg !752
  %104 = uitofp i8 %103 to float, !dbg !752
  br label %105, !dbg !753

105:                                              ; preds = %80, %95
  %106 = phi float [ %104, %95 ], [ 6.400000e+01, %80 ]
  %107 = phi i8 [ %97, %95 ], [ 32, %80 ], !dbg !754
  %108 = phi i8 [ %99, %95 ], [ 32, %80 ], !dbg !755
  %109 = phi i8 [ %101, %95 ], [ 32, %80 ], !dbg !756
  %110 = fmul float %11, %106, !dbg !757
  %111 = fptoui float %110 to i32, !dbg !758
  %112 = trunc i32 %111 to i8, !dbg !759
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 108, !dbg !760
  store i8 %107, ptr addrspace(271) %113, align 4, !dbg !754
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 109, !dbg !760
  store i8 %108, ptr addrspace(271) %114, align 1, !dbg !755
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 110, !dbg !760
  store i8 %109, ptr addrspace(271) %115, align 2, !dbg !756
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 111, !dbg !760
  store i8 %112, ptr addrspace(271) %116, align 1, !dbg !761
  %117 = load i32, ptr addrspace(271) %12, align 4, !dbg !762
  %118 = and i32 %117, 1, !dbg !764
  %119 = icmp eq i32 %118, 0, !dbg !765
  br i1 %119, label %129, label %120, !dbg !766

120:                                              ; preds = %105
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !767
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !769
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 60, !dbg !770
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !771
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !772
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !773
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 68, !dbg !774
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !775
  br label %129, !dbg !776

129:                                              ; preds = %105, %120
  %130 = phi i32 [ %126, %120 ], [ 511, %105 ], !dbg !777
  %131 = phi i32 [ %128, %120 ], [ 447, %105 ], !dbg !778
  %132 = phi i32 [ %122, %120 ], [ 0, %105 ], !dbg !779
  %133 = phi i32 [ %124, %120 ], [ 0, %105 ], !dbg !780
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 120, !dbg !781
  store i32 %130, ptr addrspace(271) %134, align 4, !dbg !777
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 124, !dbg !781
  store i32 %131, ptr addrspace(271) %135, align 4, !dbg !778
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 112, !dbg !781
  store i32 %132, ptr addrspace(271) %136, align 4, !dbg !779
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 116, !dbg !781
  store i32 %133, ptr addrspace(271) %137, align 4, !dbg !780
  %138 = load i32, ptr addrspace(271) %12, align 4, !dbg !782
  %139 = and i32 %138, 64, !dbg !784
  %140 = icmp eq i32 %139, 0, !dbg !785
  br i1 %140, label %146, label %141, !dbg !786

141:                                              ; preds = %129
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !787
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !789
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 76, !dbg !790
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !791
  br label %146, !dbg !792

146:                                              ; preds = %129, %141
  %147 = phi i32 [ %143, %141 ], [ 0, %129 ], !dbg !793
  %148 = phi i32 [ %145, %141 ], [ 0, %129 ], !dbg !794
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 132, !dbg !795
  store i32 %147, ptr addrspace(271) %149, align 4, !dbg !793
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 136, !dbg !795
  store i32 %148, ptr addrspace(271) %150, align 4, !dbg !794
  %151 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !796
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 84, !dbg !797
  store ptr addrspace(271) %151, ptr addrspace(271) %152, align 4, !dbg !798
  %153 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !799
  tail call void @Flash_ClipSetCallbackC(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull @TextBox_DrawClip, ptr noundef %153) #4, !dbg !800
  br label %154, !dbg !801

154:                                              ; preds = %146, %9
  ret void, !dbg !802
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!59, !60, !61, !62, !63, !64, !65}
!llvm.ident = !{!66}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/battle/view_b.c", directory: "/src")
!2 = !{!3, !46, !9, !40, !55, !56, !57}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBoxFull", file: !5, line: 59, baseType: !6)
!5 = !DIFile(filename: "include/battle/view_b.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBoxFull", file: !5, line: 44, size: 1120, elements: !7)
!7 = !{!8, !12, !14, !15, !16, !17, !21, !22, !23, !29, !30, !32, !33, !34}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !6, file: !5, line: 45, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !6, file: !5, line: 46, baseType: !13, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !6, file: !5, line: 47, baseType: !9, size: 32, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !6, file: !5, line: 48, baseType: !9, size: 32, offset: 96)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !6, file: !5, line: 49, baseType: !9, size: 32, offset: 128)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "lineY", scope: !6, file: !5, line: 50, baseType: !18, size: 160, offset: 160)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 160, elements: !19)
!19 = !{!20}
!20 = !DISubrange(count: 5)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "maxW", scope: !6, file: !5, line: 51, baseType: !9, size: 32, offset: 320)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "maxH", scope: !6, file: !5, line: 52, baseType: !9, size: 32, offset: 352)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !6, file: !5, line: 53, baseType: !24, size: 32, offset: 384)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 32, elements: !27)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !26)
!26 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!27 = !{!28}
!28 = !DISubrange(count: 4)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "shadow", scope: !6, file: !5, line: 54, baseType: !24, size: 32, offset: 416)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "clip", scope: !6, file: !5, line: 55, baseType: !31, size: 128, offset: 448)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !27)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "spacingX", scope: !6, file: !5, line: 56, baseType: !9, size: 32, offset: 576)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "spacingY", scope: !6, file: !5, line: 57, baseType: !9, size: 32, offset: 608)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !6, file: !5, line: 58, baseType: !35, size: 480, offset: 640)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBoxDraw", file: !5, line: 42, baseType: !36)
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBoxDraw", file: !5, line: 29, size: 480, elements: !37)
!37 = !{!38, !39, !43, !44, !45, !48, !49, !50, !51, !52, !53, !54}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !36, file: !5, line: 30, baseType: !9, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !36, file: !5, line: 31, baseType: !40, size: 32, offset: 32)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !42)
!42 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !36, file: !5, line: 32, baseType: !9, size: 32, offset: 64)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !36, file: !5, line: 33, baseType: !9, size: 32, offset: 96)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !36, file: !5, line: 34, baseType: !46, size: 32, offset: 128)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !47)
!47 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !36, file: !5, line: 35, baseType: !46, size: 32, offset: 160)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !36, file: !5, line: 36, baseType: !24, size: 32, offset: 192)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "shadow", scope: !36, file: !5, line: 37, baseType: !24, size: 32, offset: 224)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "clip", scope: !36, file: !5, line: 38, baseType: !31, size: 128, offset: 256)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "noFlush", scope: !36, file: !5, line: 39, baseType: !9, size: 32, offset: 384)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "spacingX", scope: !36, file: !5, line: 40, baseType: !9, size: 32, offset: 416)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "spacingY", scope: !36, file: !5, line: 41, baseType: !9, size: 32, offset: 448)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !58)
!58 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!59 = !{i32 7, !"Dwarf Version", i32 4}
!60 = !{i32 2, !"Debug Info Version", i32 3}
!61 = !{i32 1, !"wchar_size", i32 2}
!62 = !{i32 8, !"PIC Level", i32 2}
!63 = !{i32 7, !"uwtable", i32 2}
!64 = !{i32 1, !"MaxTLSAlign", i32 65536}
!65 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!66 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!67 = distinct !DISubprogram(name: "TextBox_SetMaxWidth", scope: !68, file: !68, line: 38, type: !69, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !99, keyInstructions: true)
!68 = !DIFile(filename: "port/build/gen/src/src/battle/view_b.c", directory: "/src")
!69 = !DISubroutineType(types: !70)
!70 = !{null, !71, !9}
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBox", file: !73, line: 84, baseType: !74)
!73 = !DIFile(filename: "include/battle/view_a.h", directory: "/src")
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBox", file: !73, line: 69, size: 1120, elements: !75)
!75 = !{!76, !77, !78, !79, !80, !81, !85, !86, !87, !88, !92, !93, !97, !98}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !74, file: !73, line: 70, baseType: !9, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !74, file: !73, line: 71, baseType: !13, size: 32, offset: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !74, file: !73, line: 72, baseType: !9, size: 32, offset: 64)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !74, file: !73, line: 73, baseType: !9, size: 32, offset: 96)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !74, file: !73, line: 74, baseType: !9, size: 32, offset: 128)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !74, file: !73, line: 75, baseType: !82, size: 224, offset: 160)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 224, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 28)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !74, file: !73, line: 76, baseType: !24, size: 32, offset: 384)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !74, file: !73, line: 77, baseType: !24, size: 32, offset: 416)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "rect", scope: !74, file: !73, line: 78, baseType: !31, size: 128, offset: 448)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !74, file: !73, line: 79, baseType: !89, size: 64, offset: 576)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 64, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 8)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !74, file: !73, line: 80, baseType: !9, size: 32, offset: 640)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !74, file: !73, line: 81, baseType: !94, size: 352, offset: 672)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 352, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 44)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !74, file: !73, line: 82, baseType: !9, size: 32, offset: 1024)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !74, file: !73, line: 83, baseType: !89, size: 64, offset: 1056)
!99 = !{!100, !101}
!100 = !DILocalVariable(name: "box", arg: 1, scope: !67, file: !68, line: 38, type: !71)
!101 = !DILocalVariable(name: "w", arg: 2, scope: !67, file: !68, line: 38, type: !9)
!102 = !DILocation(line: 0, scope: !67)
!103 = !DILocation(line: 39, column: 45, scope: !67)
!104 = !DILocation(line: 39, column: 50, scope: !67, atomGroup: 1, atomRank: 1)
!105 = !DILocation(line: 40, column: 51, scope: !67)
!106 = !DILocation(line: 40, column: 51, scope: !67, atomGroup: 2, atomRank: 2)
!107 = !DILocation(line: 40, column: 51, scope: !67, atomGroup: 2, atomRank: 1)
!108 = !DILocation(line: 41, column: 1, scope: !67, atomGroup: 3, atomRank: 1)
!109 = distinct !DISubprogram(name: "TextBox_SetMaxHeight", scope: !68, file: !68, line: 44, type: !69, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !110, keyInstructions: true)
!110 = !{!111, !112}
!111 = !DILocalVariable(name: "box", arg: 1, scope: !109, file: !68, line: 44, type: !71)
!112 = !DILocalVariable(name: "h", arg: 2, scope: !109, file: !68, line: 44, type: !9)
!113 = !DILocation(line: 0, scope: !109)
!114 = !DILocation(line: 45, column: 45, scope: !109)
!115 = !DILocation(line: 45, column: 50, scope: !109, atomGroup: 1, atomRank: 1)
!116 = !DILocation(line: 46, column: 51, scope: !109)
!117 = !DILocation(line: 46, column: 51, scope: !109, atomGroup: 2, atomRank: 2)
!118 = !DILocation(line: 46, column: 51, scope: !109, atomGroup: 2, atomRank: 1)
!119 = !DILocation(line: 47, column: 1, scope: !109, atomGroup: 3, atomRank: 1)
!120 = distinct !DISubprogram(name: "TextBox_SetMaxSize", scope: !68, file: !68, line: 50, type: !121, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !123, keyInstructions: true)
!121 = !DISubroutineType(types: !122)
!122 = !{null, !71, !9, !9}
!123 = !{!124, !125, !126}
!124 = !DILocalVariable(name: "box", arg: 1, scope: !120, file: !68, line: 50, type: !71)
!125 = !DILocalVariable(name: "w", arg: 2, scope: !120, file: !68, line: 50, type: !9)
!126 = !DILocalVariable(name: "h", arg: 3, scope: !120, file: !68, line: 50, type: !9)
!127 = !DILocation(line: 0, scope: !120)
!128 = !DILocation(line: 0, scope: !67, inlinedAt: !129)
!129 = distinct !DILocation(line: 51, column: 5, scope: !120)
!130 = !DILocation(line: 39, column: 45, scope: !67, inlinedAt: !129)
!131 = !DILocation(line: 39, column: 50, scope: !67, inlinedAt: !129, atomGroup: 1, atomRank: 1)
!132 = !DILocation(line: 40, column: 51, scope: !67, inlinedAt: !129)
!133 = !DILocation(line: 40, column: 51, scope: !67, inlinedAt: !129, atomGroup: 2, atomRank: 2)
!134 = !DILocation(line: 40, column: 51, scope: !67, inlinedAt: !129, atomGroup: 2, atomRank: 1)
!135 = !DILocation(line: 0, scope: !109, inlinedAt: !136)
!136 = distinct !DILocation(line: 52, column: 5, scope: !120)
!137 = !DILocation(line: 45, column: 45, scope: !109, inlinedAt: !136)
!138 = !DILocation(line: 45, column: 50, scope: !109, inlinedAt: !136, atomGroup: 1, atomRank: 1)
!139 = !DILocation(line: 46, column: 51, scope: !109, inlinedAt: !136)
!140 = !DILocation(line: 46, column: 51, scope: !109, inlinedAt: !136, atomGroup: 2, atomRank: 2)
!141 = !DILocation(line: 46, column: 51, scope: !109, inlinedAt: !136, atomGroup: 2, atomRank: 1)
!142 = !DILocation(line: 53, column: 1, scope: !120, atomGroup: 1, atomRank: 1)
!143 = distinct !DISubprogram(name: "TextBox_SetLineOffsets", scope: !68, file: !68, line: 56, type: !144, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !146, keyInstructions: true)
!144 = !DISubroutineType(types: !145)
!145 = !{null, !71, !9, !9, !9, !9, !9}
!146 = !{!147, !148, !149, !150, !151, !152}
!147 = !DILocalVariable(name: "box", arg: 1, scope: !143, file: !68, line: 56, type: !71)
!148 = !DILocalVariable(name: "y1", arg: 2, scope: !143, file: !68, line: 56, type: !9)
!149 = !DILocalVariable(name: "y2", arg: 3, scope: !143, file: !68, line: 56, type: !9)
!150 = !DILocalVariable(name: "y3", arg: 4, scope: !143, file: !68, line: 56, type: !9)
!151 = !DILocalVariable(name: "y4", arg: 5, scope: !143, file: !68, line: 56, type: !9)
!152 = !DILocalVariable(name: "y5", arg: 6, scope: !143, file: !68, line: 56, type: !9)
!153 = !DILocation(line: 0, scope: !143)
!154 = !DILocation(line: 57, column: 45, scope: !143)
!155 = !DILocation(line: 57, column: 51, scope: !143)
!156 = !DILocation(line: 57, column: 51, scope: !143, atomGroup: 1, atomRank: 2)
!157 = !DILocation(line: 57, column: 51, scope: !143, atomGroup: 1, atomRank: 1)
!158 = !DILocation(line: 58, column: 45, scope: !143)
!159 = !DILocation(line: 58, column: 54, scope: !143, atomGroup: 2, atomRank: 1)
!160 = !DILocation(line: 59, column: 5, scope: !143)
!161 = !DILocation(line: 59, column: 54, scope: !143, atomGroup: 3, atomRank: 1)
!162 = !DILocation(line: 60, column: 5, scope: !143)
!163 = !DILocation(line: 60, column: 54, scope: !143, atomGroup: 4, atomRank: 1)
!164 = !DILocation(line: 61, column: 5, scope: !143)
!165 = !DILocation(line: 61, column: 54, scope: !143, atomGroup: 5, atomRank: 1)
!166 = !DILocation(line: 62, column: 5, scope: !143)
!167 = !DILocation(line: 62, column: 54, scope: !143, atomGroup: 6, atomRank: 1)
!168 = !DILocation(line: 63, column: 1, scope: !143, atomGroup: 7, atomRank: 1)
!169 = distinct !DISubprogram(name: "TextBox_SetSpacing", scope: !68, file: !68, line: 66, type: !121, scopeLine: 66, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !170, keyInstructions: true)
!170 = !{!171, !172, !173}
!171 = !DILocalVariable(name: "box", arg: 1, scope: !169, file: !68, line: 66, type: !71)
!172 = !DILocalVariable(name: "x", arg: 2, scope: !169, file: !68, line: 66, type: !9)
!173 = !DILocalVariable(name: "y", arg: 3, scope: !169, file: !68, line: 66, type: !9)
!174 = !DILocation(line: 0, scope: !169)
!175 = !DILocation(line: 67, column: 45, scope: !169)
!176 = !DILocation(line: 67, column: 51, scope: !169)
!177 = !DILocation(line: 67, column: 51, scope: !169, atomGroup: 1, atomRank: 2)
!178 = !DILocation(line: 67, column: 51, scope: !169, atomGroup: 1, atomRank: 1)
!179 = !DILocation(line: 68, column: 45, scope: !169)
!180 = !DILocation(line: 68, column: 54, scope: !169, atomGroup: 2, atomRank: 1)
!181 = !DILocation(line: 69, column: 45, scope: !169)
!182 = !DILocation(line: 69, column: 54, scope: !169, atomGroup: 3, atomRank: 1)
!183 = !DILocation(line: 70, column: 1, scope: !169, atomGroup: 4, atomRank: 1)
!184 = distinct !DISubprogram(name: "TextBox_DrawClip", scope: !68, file: !68, line: 100, type: !185, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !212, keyInstructions: true)
!185 = !DISubroutineType(types: !186)
!186 = !{!9, !187, !188}
!187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !189, size: 64)
!189 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBoxClipProp", file: !5, line: 70, baseType: !190)
!190 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBoxClipProp", file: !5, line: 62, size: 864, elements: !191)
!191 = !{!192, !196, !197, !201, !202, !206, !208}
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !190, file: !5, line: 63, baseType: !193, size: 448)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 448, elements: !194)
!194 = !{!195}
!195 = !DISubrange(count: 56)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !190, file: !5, line: 64, baseType: !46, size: 32, offset: 448)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !190, file: !5, line: 65, baseType: !198, size: 64, offset: 480)
!198 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 64, elements: !199)
!199 = !{!200}
!200 = !DISubrange(count: 2)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !190, file: !5, line: 66, baseType: !46, size: 32, offset: 544)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !190, file: !5, line: 67, baseType: !203, size: 96, offset: 576)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 96, elements: !204)
!204 = !{!205}
!205 = !DISubrange(count: 3)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "mul", scope: !190, file: !5, line: 68, baseType: !207, size: 128, offset: 672)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 128, elements: !27)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "add", scope: !190, file: !5, line: 69, baseType: !209, size: 64, offset: 800)
!209 = !DICompositeType(tag: DW_TAG_array_type, baseType: !210, size: 64, elements: !27)
!210 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !10, line: 15, baseType: !211)
!211 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!212 = !{!213, !214, !215}
!213 = !DILocalVariable(name: "draw", arg: 1, scope: !184, file: !68, line: 100, type: !187)
!214 = !DILocalVariable(name: "prop", arg: 2, scope: !184, file: !68, line: 100, type: !188)
!215 = !DILocalVariable(name: "shadow", scope: !184, file: !68, line: 101, type: !57)
!216 = !DILocation(line: 0, scope: !184)
!217 = !DILocation(line: 103, column: 14, scope: !218, atomGroup: 1, atomRank: 2)
!218 = distinct !DILexicalBlock(scope: !184, file: !68, line: 103, column: 9)
!219 = !DILocation(line: 103, column: 14, scope: !218, atomGroup: 1, atomRank: 1)
!220 = !DILocation(line: 115, column: 9, scope: !221)
!221 = distinct !DILexicalBlock(scope: !184, file: !68, line: 115, column: 9)
!222 = !DILocation(line: 104, column: 30, scope: !223)
!223 = distinct !DILexicalBlock(scope: !218, file: !68, line: 103, column: 20)
!224 = !DILocation(line: 104, column: 19, scope: !223)
!225 = !DILocation(line: 104, column: 40, scope: !223)
!226 = !DILocation(line: 104, column: 32, scope: !223, atomGroup: 2, atomRank: 3)
!227 = !DILocation(line: 104, column: 19, scope: !223, atomGroup: 2, atomRank: 2)
!228 = !DILocation(line: 104, column: 17, scope: !223, atomGroup: 2, atomRank: 1)
!229 = !DILocation(line: 105, column: 30, scope: !223)
!230 = !DILocation(line: 105, column: 19, scope: !223)
!231 = !DILocation(line: 105, column: 40, scope: !223)
!232 = !DILocation(line: 105, column: 32, scope: !223, atomGroup: 3, atomRank: 3)
!233 = !DILocation(line: 105, column: 19, scope: !223, atomGroup: 3, atomRank: 2)
!234 = !DILocation(line: 105, column: 17, scope: !223, atomGroup: 3, atomRank: 1)
!235 = !DILocation(line: 106, column: 64, scope: !223)
!236 = !DILocation(line: 106, column: 58, scope: !223)
!237 = !DILocation(line: 106, column: 52, scope: !223)
!238 = !DILocation(line: 106, column: 83, scope: !223)
!239 = !DILocation(line: 106, column: 77, scope: !223)
!240 = !DILocation(line: 106, column: 74, scope: !223)
!241 = !DILocation(line: 106, column: 46, scope: !223)
!242 = !DILocation(line: 106, column: 101, scope: !223)
!243 = !DILocation(line: 106, column: 95, scope: !223)
!244 = !DILocation(line: 106, column: 94, scope: !223)
!245 = !DILocation(line: 106, column: 92, scope: !223)
!246 = !DILocalVariable(name: "c", arg: 1, scope: !247, file: !68, line: 93, type: !9)
!247 = distinct !DISubprogram(name: "TextBox_ClampByte", scope: !68, file: !68, line: 93, type: !248, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !250, keyInstructions: true)
!248 = !DISubroutineType(types: !249)
!249 = !{!25, !9}
!250 = !{!246}
!251 = !DILocation(line: 0, scope: !247, inlinedAt: !252)
!252 = distinct !DILocation(line: 106, column: 28, scope: !223)
!253 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !252, atomGroup: 2, atomRank: 1)
!254 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !252, atomGroup: 1, atomRank: 2)
!255 = !DILocation(line: 106, column: 26, scope: !223, atomGroup: 4, atomRank: 1)
!256 = !DILocation(line: 107, column: 58, scope: !223)
!257 = !DILocation(line: 107, column: 52, scope: !223)
!258 = !DILocation(line: 107, column: 77, scope: !223)
!259 = !DILocation(line: 107, column: 74, scope: !223)
!260 = !DILocation(line: 107, column: 46, scope: !223)
!261 = !DILocation(line: 107, column: 95, scope: !223)
!262 = !DILocation(line: 107, column: 94, scope: !223)
!263 = !DILocation(line: 107, column: 92, scope: !223)
!264 = !DILocation(line: 0, scope: !247, inlinedAt: !265)
!265 = distinct !DILocation(line: 107, column: 28, scope: !223)
!266 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !265, atomGroup: 2, atomRank: 1)
!267 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !265, atomGroup: 1, atomRank: 2)
!268 = !DILocation(line: 107, column: 26, scope: !223, atomGroup: 5, atomRank: 1)
!269 = !DILocation(line: 108, column: 58, scope: !223)
!270 = !DILocation(line: 108, column: 52, scope: !223)
!271 = !DILocation(line: 108, column: 77, scope: !223)
!272 = !DILocation(line: 108, column: 74, scope: !223)
!273 = !DILocation(line: 108, column: 46, scope: !223)
!274 = !DILocation(line: 108, column: 95, scope: !223)
!275 = !DILocation(line: 108, column: 94, scope: !223)
!276 = !DILocation(line: 108, column: 92, scope: !223)
!277 = !DILocation(line: 0, scope: !247, inlinedAt: !278)
!278 = distinct !DILocation(line: 108, column: 28, scope: !223)
!279 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !278, atomGroup: 2, atomRank: 1)
!280 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !278, atomGroup: 1, atomRank: 2)
!281 = !DILocation(line: 108, column: 26, scope: !223, atomGroup: 6, atomRank: 1)
!282 = !DILocation(line: 109, column: 58, scope: !223)
!283 = !DILocation(line: 109, column: 52, scope: !223)
!284 = !DILocation(line: 109, column: 77, scope: !223)
!285 = !DILocation(line: 109, column: 74, scope: !223)
!286 = !DILocation(line: 109, column: 46, scope: !223)
!287 = !DILocation(line: 109, column: 95, scope: !223)
!288 = !DILocation(line: 109, column: 94, scope: !223)
!289 = !DILocation(line: 109, column: 92, scope: !223)
!290 = !DILocation(line: 0, scope: !247, inlinedAt: !291)
!291 = distinct !DILocation(line: 109, column: 28, scope: !223)
!292 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !291, atomGroup: 2, atomRank: 1)
!293 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !291, atomGroup: 1, atomRank: 2)
!294 = !DILocation(line: 109, column: 26, scope: !223, atomGroup: 7, atomRank: 1)
!295 = !DILocation(line: 110, column: 65, scope: !223)
!296 = !DILocation(line: 110, column: 59, scope: !223)
!297 = !DILocation(line: 110, column: 53, scope: !223)
!298 = !DILocation(line: 110, column: 79, scope: !223)
!299 = !DILocation(line: 110, column: 76, scope: !223)
!300 = !DILocation(line: 110, column: 47, scope: !223)
!301 = !DILocation(line: 110, column: 97, scope: !223)
!302 = !DILocation(line: 110, column: 96, scope: !223)
!303 = !DILocation(line: 110, column: 94, scope: !223)
!304 = !DILocation(line: 0, scope: !247, inlinedAt: !305)
!305 = distinct !DILocation(line: 110, column: 29, scope: !223)
!306 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !305, atomGroup: 2, atomRank: 1)
!307 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !305, atomGroup: 1, atomRank: 2)
!308 = !DILocation(line: 110, column: 27, scope: !223, atomGroup: 8, atomRank: 1)
!309 = !DILocation(line: 111, column: 59, scope: !223)
!310 = !DILocation(line: 111, column: 53, scope: !223)
!311 = !DILocation(line: 111, column: 79, scope: !223)
!312 = !DILocation(line: 111, column: 76, scope: !223)
!313 = !DILocation(line: 111, column: 47, scope: !223)
!314 = !DILocation(line: 111, column: 97, scope: !223)
!315 = !DILocation(line: 111, column: 96, scope: !223)
!316 = !DILocation(line: 111, column: 94, scope: !223)
!317 = !DILocation(line: 0, scope: !247, inlinedAt: !318)
!318 = distinct !DILocation(line: 111, column: 29, scope: !223)
!319 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !318, atomGroup: 2, atomRank: 1)
!320 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !318, atomGroup: 1, atomRank: 2)
!321 = !DILocation(line: 111, column: 27, scope: !223, atomGroup: 9, atomRank: 1)
!322 = !DILocation(line: 112, column: 59, scope: !223)
!323 = !DILocation(line: 112, column: 53, scope: !223)
!324 = !DILocation(line: 112, column: 79, scope: !223)
!325 = !DILocation(line: 112, column: 76, scope: !223)
!326 = !DILocation(line: 112, column: 47, scope: !223)
!327 = !DILocation(line: 112, column: 97, scope: !223)
!328 = !DILocation(line: 112, column: 96, scope: !223)
!329 = !DILocation(line: 112, column: 94, scope: !223)
!330 = !DILocation(line: 0, scope: !247, inlinedAt: !331)
!331 = distinct !DILocation(line: 112, column: 29, scope: !223)
!332 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !331, atomGroup: 2, atomRank: 1)
!333 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !331, atomGroup: 1, atomRank: 2)
!334 = !DILocation(line: 112, column: 27, scope: !223, atomGroup: 10, atomRank: 1)
!335 = !DILocation(line: 113, column: 59, scope: !223)
!336 = !DILocation(line: 113, column: 53, scope: !223)
!337 = !DILocation(line: 113, column: 79, scope: !223)
!338 = !DILocation(line: 113, column: 76, scope: !223)
!339 = !DILocation(line: 113, column: 47, scope: !223)
!340 = !DILocation(line: 113, column: 97, scope: !223)
!341 = !DILocation(line: 113, column: 96, scope: !223)
!342 = !DILocation(line: 113, column: 94, scope: !223)
!343 = !DILocation(line: 0, scope: !247, inlinedAt: !344)
!344 = distinct !DILocation(line: 113, column: 29, scope: !223)
!345 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !344, atomGroup: 2, atomRank: 1)
!346 = !DILocation(line: 94, column: 12, scope: !247, inlinedAt: !344, atomGroup: 1, atomRank: 2)
!347 = !DILocation(line: 113, column: 27, scope: !223, atomGroup: 11, atomRank: 1)
!348 = !DILocation(line: 114, column: 5, scope: !223)
!349 = !DILocation(line: 115, column: 24, scope: !221, atomGroup: 12, atomRank: 2)
!350 = !DILocation(line: 115, column: 24, scope: !221, atomGroup: 12, atomRank: 1)
!351 = !DILocation(line: 115, column: 15, scope: !221)
!352 = !DILocation(line: 116, column: 25, scope: !353)
!353 = distinct !DILexicalBlock(scope: !221, file: !68, line: 115, column: 30)
!354 = !DILocation(line: 116, column: 19, scope: !353)
!355 = !DILocation(line: 116, column: 38, scope: !353)
!356 = !DILocation(line: 116, column: 54, scope: !353)
!357 = !DILocation(line: 116, column: 66, scope: !353)
!358 = !DILocation(line: 116, column: 82, scope: !353)
!359 = !DILocation(line: 116, column: 92, scope: !353)
!360 = !DILocation(line: 116, column: 108, scope: !353)
!361 = !DILocation(line: 116, column: 89, scope: !353)
!362 = !DILocation(line: 116, column: 35, scope: !353)
!363 = !DILocation(line: 116, column: 62, scope: !353, atomGroup: 13, atomRank: 2)
!364 = !DILocation(line: 117, column: 9, scope: !353)
!365 = !DILocation(line: 118, column: 29, scope: !353)
!366 = !DILocation(line: 118, column: 9, scope: !353)
!367 = !DILocation(line: 119, column: 31, scope: !353)
!368 = !DILocation(line: 119, column: 45, scope: !353)
!369 = !DILocation(line: 119, column: 9, scope: !353)
!370 = !DILocation(line: 120, column: 27, scope: !353)
!371 = !DILocation(line: 120, column: 43, scope: !353)
!372 = !DILocation(line: 120, column: 59, scope: !353)
!373 = !DILocation(line: 120, column: 75, scope: !353)
!374 = !DILocation(line: 120, column: 9, scope: !353)
!375 = !DILocation(line: 121, column: 9, scope: !353)
!376 = !DILocation(line: 122, column: 9, scope: !353)
!377 = !DILocation(line: 123, column: 9, scope: !353)
!378 = !DILocation(line: 124, column: 28, scope: !353)
!379 = !DILocation(line: 124, column: 22, scope: !353)
!380 = !DILocation(line: 124, column: 37, scope: !353)
!381 = !DILocation(line: 124, column: 52, scope: !353)
!382 = !DILocation(line: 124, column: 67, scope: !353)
!383 = !DILocation(line: 124, column: 9, scope: !353)
!384 = !DILocation(line: 125, column: 31, scope: !353)
!385 = !DILocation(line: 125, column: 47, scope: !353)
!386 = !DILocation(line: 125, column: 9, scope: !353)
!387 = !DILocation(line: 126, column: 28, scope: !353)
!388 = !DILocation(line: 126, column: 37, scope: !353)
!389 = !DILocation(line: 126, column: 46, scope: !353)
!390 = !DILocation(line: 126, column: 40, scope: !353)
!391 = !DILocation(line: 126, column: 9, scope: !353)
!392 = !DILocation(line: 127, column: 9, scope: !353)
!393 = !DILocation(line: 128, column: 19, scope: !394)
!394 = distinct !DILexicalBlock(scope: !353, file: !68, line: 128, column: 13)
!395 = !DILocation(line: 128, column: 27, scope: !394, atomGroup: 14, atomRank: 2)
!396 = !DILocation(line: 128, column: 27, scope: !394, atomGroup: 14, atomRank: 1)
!397 = !DILocation(line: 129, column: 13, scope: !398)
!398 = distinct !DILexicalBlock(scope: !394, file: !68, line: 128, column: 33)
!399 = !DILocation(line: 130, column: 13, scope: !398)
!400 = !DILocation(line: 131, column: 9, scope: !398)
!401 = !DILocation(line: 133, column: 1, scope: !184, atomGroup: 15, atomRank: 1)
!402 = !DISubprogram(name: "Font_PushStyle", scope: !68, file: !68, line: 24, type: !403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!403 = !DISubroutineType(types: !404)
!404 = !{null}
!405 = !DISubprogram(name: "Font_SetAlign", scope: !68, file: !68, line: 27, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!406 = !DISubroutineType(types: !407)
!407 = !{null, !9}
!408 = !DISubprogram(name: "Font_SetScaleXY", scope: !68, file: !68, line: 26, type: !409, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!409 = !DISubroutineType(types: !410)
!410 = !{null, !46, !46}
!411 = !DISubprogram(name: "Font_SetColorRGBA", scope: !68, file: !68, line: 31, type: !412, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!412 = !DISubroutineType(types: !413)
!413 = !{null, !9, !9, !9, !9}
!414 = !DISubprogram(name: "Font_SetShadowMode", scope: !68, file: !68, line: 28, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!415 = !DISubprogram(name: "Font_SetShadowOffset", scope: !68, file: !68, line: 30, type: !416, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!416 = !DISubroutineType(types: !417)
!417 = !{null, !9, !9}
!418 = !DISubprogram(name: "Font_SetShadowColor", scope: !68, file: !68, line: 29, type: !419, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!419 = !DISubroutineType(types: !420)
!420 = !{null, !57}
!421 = !DISubprogram(name: "Font_SetClip", scope: !68, file: !68, line: 32, type: !412, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!422 = !DISubprogram(name: "Font_SetSpacing", scope: !68, file: !68, line: 33, type: !416, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!423 = !DISubprogram(name: "Font_PrintAt", scope: !68, file: !68, line: 23, type: !424, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!424 = !DISubroutineType(types: !425)
!425 = !{null, !9, !9, !426}
!426 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!427 = !DISubprogram(name: "Font_PopStyle", scope: !68, file: !68, line: 25, type: !403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!428 = !DISubprogram(name: "Font_FlushAll", scope: !68, file: !68, line: 19, type: !403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !68, file: !68, line: 17, type: !403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = distinct !DISubprogram(name: "TextBox_AttachLine", scope: !68, file: !68, line: 232, type: !431, scopeLine: 232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !450, keyInstructions: true)
!431 = !DISubroutineType(types: !432)
!432 = !{null, !433, !444, !9, !9, !9, !71}
!433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !434, size: 64)
!434 = !DIDerivedType(tag: DW_TAG_typedef, name: "Flash", file: !73, line: 30, baseType: !435)
!435 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Flash", file: !73, line: 26, size: 352, elements: !436)
!436 = !{!437, !439, !440}
!437 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !435, file: !73, line: 27, baseType: !438, size: 96)
!438 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !204)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !435, file: !73, line: 28, baseType: !9, size: 32, offset: 96)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !435, file: !73, line: 29, baseType: !441, size: 224, offset: 128)
!441 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 224, elements: !442)
!442 = !{!443}
!443 = !DISubrange(count: 7)
!444 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !445, size: 64)
!445 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashRef", file: !73, line: 36, baseType: !446)
!446 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashRef", file: !73, line: 33, size: 64, elements: !447)
!447 = !{!448, !449}
!448 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !446, file: !73, line: 34, baseType: !9, size: 32)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !446, file: !73, line: 35, baseType: !9, size: 32, offset: 32)
!450 = !{!451, !452, !453, !454, !455, !456, !457, !458, !460, !461, !462}
!451 = !DILocalVariable(name: "flash", arg: 1, scope: !430, file: !68, line: 232, type: !433)
!452 = !DILocalVariable(name: "ref", arg: 2, scope: !430, file: !68, line: 232, type: !444)
!453 = !DILocalVariable(name: "x", arg: 3, scope: !430, file: !68, line: 232, type: !9)
!454 = !DILocalVariable(name: "y", arg: 4, scope: !430, file: !68, line: 232, type: !9)
!455 = !DILocalVariable(name: "line", arg: 5, scope: !430, file: !68, line: 232, type: !9)
!456 = !DILocalVariable(name: "box", arg: 6, scope: !430, file: !68, line: 232, type: !71)
!457 = !DILocalVariable(name: "size", scope: !430, file: !68, line: 233, type: !9)
!458 = !DILocalVariable(name: "ofs", scope: !430, file: !68, line: 234, type: !459)
!459 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, elements: !199)
!460 = !DILocalVariable(name: "scale", scope: !430, file: !68, line: 235, type: !198)
!461 = !DILocalVariable(name: "alpha", scope: !430, file: !68, line: 236, type: !46)
!462 = !DILocalVariable(name: "str", scope: !430, file: !68, line: 237, type: !40)
!463 = !DILocation(line: 0, scope: !430)
!464 = !DILocation(line: 239, column: 14, scope: !465, atomGroup: 1, atomRank: 2)
!465 = distinct !DILexicalBlock(scope: !430, file: !68, line: 239, column: 9)
!466 = !DILocation(line: 239, column: 18, scope: !465, atomGroup: 1, atomRank: 1)
!467 = !DILocation(line: 239, column: 26, scope: !465)
!468 = !DILocation(line: 239, column: 29, scope: !465, atomGroup: 2, atomRank: 2)
!469 = !DILocation(line: 239, column: 18, scope: !465, atomGroup: 2, atomRank: 1)
!470 = !DILocation(line: 240, column: 9, scope: !471)
!471 = distinct !DILexicalBlock(scope: !465, file: !68, line: 239, column: 34)
!472 = !DILocation(line: 241, column: 9, scope: !471, atomGroup: 3, atomRank: 1)
!473 = !DILocation(line: 244, column: 37, scope: !430, atomGroup: 6, atomRank: 2)
!474 = !DILocation(line: 244, column: 161, scope: !430)
!475 = !DILocation(line: 244, column: 170, scope: !430)
!476 = !DILocation(line: 244, column: 256, scope: !430)
!477 = !DILocation(line: 244, column: 166, scope: !430, atomGroup: 7, atomRank: 2)
!478 = !DILocation(line: 244, column: 308, scope: !479)
!479 = distinct !DILexicalBlock(scope: !430, file: !68, line: 244, column: 268)
!480 = !DILocation(line: 244, column: 314, scope: !479)
!481 = !DILocation(line: 244, column: 314, scope: !479, atomGroup: 8, atomRank: 2)
!482 = !DILocation(line: 244, column: 314, scope: !479, atomGroup: 8, atomRank: 1)
!483 = !DILocation(line: 244, column: 342, scope: !484)
!484 = distinct !DILexicalBlock(scope: !479, file: !68, line: 244, column: 319)
!485 = !DILocation(line: 244, column: 328, scope: !484, atomGroup: 9, atomRank: 2)
!486 = !DILocation(line: 244, column: 392, scope: !487)
!487 = distinct !DILexicalBlock(scope: !484, file: !68, line: 244, column: 352)
!488 = !DILocation(line: 244, column: 397, scope: !487, atomGroup: 10, atomRank: 2)
!489 = !DILocation(line: 244, column: 397, scope: !487, atomGroup: 10, atomRank: 1)
!490 = !DILocation(line: 244, column: 418, scope: !491)
!491 = distinct !DILexicalBlock(scope: !487, file: !68, line: 244, column: 405)
!492 = !DILocation(line: 244, column: 470, scope: !491)
!493 = !DILocation(line: 244, column: 468, scope: !491, atomGroup: 11, atomRank: 2)
!494 = !DILocation(line: 244, column: 481, scope: !491)
!495 = !DILocation(line: 244, scope: !479, atomGroup: 11, atomRank: 1)
!496 = !DILocation(line: 244, column: 599, scope: !497)
!497 = distinct !DILexicalBlock(scope: !430, file: !68, line: 244, column: 559)
!498 = !DILocation(line: 244, column: 605, scope: !497)
!499 = !DILocation(line: 244, column: 605, scope: !497, atomGroup: 14, atomRank: 2)
!500 = !DILocation(line: 244, column: 605, scope: !497, atomGroup: 14, atomRank: 1)
!501 = !DILocation(line: 244, column: 637, scope: !502)
!502 = distinct !DILexicalBlock(scope: !497, file: !68, line: 244, column: 613)
!503 = !DILocation(line: 244, column: 622, scope: !502, atomGroup: 15, atomRank: 2)
!504 = !DILocation(line: 244, column: 687, scope: !505)
!505 = distinct !DILexicalBlock(scope: !502, file: !68, line: 244, column: 647)
!506 = !DILocation(line: 244, column: 692, scope: !505, atomGroup: 16, atomRank: 2)
!507 = !DILocation(line: 244, column: 692, scope: !505, atomGroup: 16, atomRank: 1)
!508 = !DILocation(line: 244, column: 713, scope: !509)
!509 = distinct !DILexicalBlock(scope: !505, file: !68, line: 244, column: 700)
!510 = !DILocation(line: 244, column: 765, scope: !509)
!511 = !DILocation(line: 244, column: 763, scope: !509, atomGroup: 17, atomRank: 2)
!512 = !DILocation(line: 244, column: 776, scope: !509)
!513 = !DILocation(line: 244, scope: !497, atomGroup: 17, atomRank: 1)
!514 = !DILocation(line: 244, column: 894, scope: !515)
!515 = distinct !DILexicalBlock(scope: !430, file: !68, line: 244, column: 854)
!516 = !DILocation(line: 244, column: 900, scope: !515)
!517 = !DILocation(line: 244, column: 900, scope: !515, atomGroup: 20, atomRank: 2)
!518 = !DILocation(line: 244, column: 900, scope: !515, atomGroup: 20, atomRank: 1)
!519 = !DILocation(line: 244, column: 934, scope: !520)
!520 = distinct !DILexicalBlock(scope: !515, file: !68, line: 244, column: 908)
!521 = !DILocation(line: 244, column: 918, scope: !520, atomGroup: 21, atomRank: 2)
!522 = !DILocation(line: 244, column: 910, scope: !520, atomGroup: 21, atomRank: 1)
!523 = !DILocation(line: 244, scope: !524)
!524 = distinct !DILexicalBlock(scope: !520, file: !68, line: 244, column: 940)
!525 = !DILocation(line: 244, column: 1419, scope: !430)
!526 = !DILocation(line: 244, scope: !430, atomGroup: 4, atomRank: 1)
!527 = !DILocation(line: 244, column: 1421, scope: !430, atomGroup: 32, atomRank: 2)
!528 = !DILocation(line: 244, column: 1361, scope: !430)
!529 = !DILocation(line: 244, column: 1366, scope: !430)
!530 = !DILocation(line: 244, column: 1368, scope: !430, atomGroup: 32, atomRank: 1)
!531 = !DILocation(line: 244, column: 1524, scope: !430)
!532 = !DILocation(line: 244, column: 1482, scope: !430)
!533 = !DILocation(line: 244, column: 1526, scope: !430, atomGroup: 33, atomRank: 2)
!534 = !DILocation(line: 244, column: 1471, scope: !430)
!535 = !DILocation(line: 244, column: 1473, scope: !430, atomGroup: 33, atomRank: 1)
!536 = !DILocation(line: 244, column: 1576, scope: !430)
!537 = !DILocation(line: 244, column: 1583, scope: !430, atomGroup: 34, atomRank: 1)
!538 = !DILocation(line: 244, column: 1640, scope: !430)
!539 = !DILocation(line: 244, column: 1647, scope: !430, atomGroup: 35, atomRank: 1)
!540 = !DILocation(line: 244, column: 1703, scope: !541)
!541 = distinct !DILexicalBlock(scope: !430, file: !68, line: 244, column: 1663)
!542 = !DILocation(line: 244, column: 1709, scope: !541)
!543 = !DILocation(line: 244, column: 1709, scope: !541, atomGroup: 36, atomRank: 2)
!544 = !DILocation(line: 244, column: 1709, scope: !541, atomGroup: 36, atomRank: 1)
!545 = !DILocation(line: 244, column: 1812, scope: !546)
!546 = distinct !DILexicalBlock(scope: !541, file: !68, line: 244, column: 1714)
!547 = !DILocation(line: 244, column: 1772, scope: !546, atomGroup: 37, atomRank: 2)
!548 = !DILocation(line: 244, column: 1878, scope: !546)
!549 = !DILocation(line: 244, column: 1878, scope: !546, atomGroup: 38, atomRank: 2)
!550 = !DILocation(line: 244, column: 1984, scope: !546)
!551 = !DILocation(line: 244, column: 1984, scope: !546, atomGroup: 39, atomRank: 2)
!552 = !DILocation(line: 244, column: 2096, scope: !546)
!553 = !DILocation(line: 244, column: 2155, scope: !546)
!554 = !DILocation(line: 244, scope: !541, atomGroup: 37, atomRank: 1)
!555 = !DILocation(line: 244, scope: !541, atomGroup: 38, atomRank: 1)
!556 = !DILocation(line: 244, scope: !541, atomGroup: 39, atomRank: 1)
!557 = !DILocation(line: 244, scope: !541, atomGroup: 40, atomRank: 4)
!558 = !DILocation(line: 244, scope: !541, atomGroup: 40, atomRank: 3)
!559 = !DILocation(line: 244, scope: !541, atomGroup: 40, atomRank: 2)
!560 = !DILocation(line: 244, scope: !541)
!561 = !DILocation(line: 244, scope: !541, atomGroup: 40, atomRank: 1)
!562 = !DILocation(line: 244, column: 2482, scope: !563)
!563 = distinct !DILexicalBlock(scope: !430, file: !68, line: 244, column: 2442)
!564 = !DILocation(line: 244, column: 2488, scope: !563)
!565 = !DILocation(line: 244, column: 2488, scope: !563, atomGroup: 45, atomRank: 2)
!566 = !DILocation(line: 244, column: 2488, scope: !563, atomGroup: 45, atomRank: 1)
!567 = !DILocation(line: 244, column: 2592, scope: !568)
!568 = distinct !DILexicalBlock(scope: !563, file: !68, line: 244, column: 2493)
!569 = !DILocation(line: 244, column: 2552, scope: !568, atomGroup: 46, atomRank: 2)
!570 = !DILocation(line: 244, column: 2660, scope: !568)
!571 = !DILocation(line: 244, column: 2660, scope: !568, atomGroup: 47, atomRank: 2)
!572 = !DILocation(line: 244, column: 2768, scope: !568)
!573 = !DILocation(line: 244, column: 2768, scope: !568, atomGroup: 48, atomRank: 2)
!574 = !DILocation(line: 244, column: 2882, scope: !568)
!575 = !DILocation(line: 244, column: 2942, scope: !568)
!576 = !DILocation(line: 244, scope: !563, atomGroup: 46, atomRank: 1)
!577 = !DILocation(line: 244, scope: !563, atomGroup: 47, atomRank: 1)
!578 = !DILocation(line: 244, scope: !563, atomGroup: 48, atomRank: 1)
!579 = !DILocation(line: 244, scope: !563, atomGroup: 49, atomRank: 4)
!580 = !DILocation(line: 244, scope: !563, atomGroup: 49, atomRank: 3)
!581 = !DILocation(line: 244, scope: !563, atomGroup: 49, atomRank: 2)
!582 = !DILocation(line: 244, scope: !563)
!583 = !DILocation(line: 244, scope: !563, atomGroup: 49, atomRank: 1)
!584 = !DILocation(line: 244, column: 3273, scope: !585)
!585 = distinct !DILexicalBlock(scope: !430, file: !68, line: 244, column: 3233)
!586 = !DILocation(line: 244, column: 3279, scope: !585)
!587 = !DILocation(line: 244, column: 3279, scope: !585, atomGroup: 54, atomRank: 2)
!588 = !DILocation(line: 244, column: 3279, scope: !585, atomGroup: 54, atomRank: 1)
!589 = !DILocation(line: 244, column: 3381, scope: !590)
!590 = distinct !DILexicalBlock(scope: !585, file: !68, line: 244, column: 3284)
!591 = !DILocation(line: 244, column: 3341, scope: !590, atomGroup: 55, atomRank: 2)
!592 = !DILocation(line: 244, column: 3445, scope: !590)
!593 = !DILocation(line: 244, column: 3445, scope: !590, atomGroup: 56, atomRank: 2)
!594 = !DILocation(line: 244, column: 3549, scope: !590)
!595 = !DILocation(line: 244, column: 3549, scope: !590, atomGroup: 57, atomRank: 2)
!596 = !DILocation(line: 244, column: 3653, scope: !590)
!597 = !DILocation(line: 244, column: 3653, scope: !590, atomGroup: 58, atomRank: 2)
!598 = !DILocation(line: 244, column: 3702, scope: !590)
!599 = !DILocation(line: 244, scope: !585, atomGroup: 57, atomRank: 1)
!600 = !DILocation(line: 244, scope: !585, atomGroup: 58, atomRank: 1)
!601 = !DILocation(line: 244, scope: !585, atomGroup: 55, atomRank: 1)
!602 = !DILocation(line: 244, scope: !585, atomGroup: 56, atomRank: 1)
!603 = !DILocation(line: 244, scope: !585)
!604 = !DILocation(line: 244, column: 3997, scope: !605)
!605 = distinct !DILexicalBlock(scope: !430, file: !68, line: 244, column: 3957)
!606 = !DILocation(line: 244, column: 4003, scope: !605)
!607 = !DILocation(line: 244, column: 4003, scope: !605, atomGroup: 63, atomRank: 2)
!608 = !DILocation(line: 244, column: 4003, scope: !605, atomGroup: 63, atomRank: 1)
!609 = !DILocation(line: 244, column: 4109, scope: !610)
!610 = distinct !DILexicalBlock(scope: !605, file: !68, line: 244, column: 4011)
!611 = !DILocation(line: 244, column: 4109, scope: !610, atomGroup: 64, atomRank: 2)
!612 = !DILocation(line: 244, column: 4215, scope: !610)
!613 = !DILocation(line: 244, column: 4215, scope: !610, atomGroup: 65, atomRank: 2)
!614 = !DILocation(line: 244, column: 4225, scope: !610)
!615 = !DILocation(line: 244, scope: !605, atomGroup: 64, atomRank: 1)
!616 = !DILocation(line: 244, scope: !605, atomGroup: 65, atomRank: 1)
!617 = !DILocation(line: 244, scope: !605)
!618 = !DILocation(line: 244, column: 4399, scope: !430)
!619 = !DILocation(line: 244, column: 4403, scope: !430, atomGroup: 68, atomRank: 1)
!620 = !DILocation(line: 244, column: 4463, scope: !430)
!621 = !DILocation(line: 244, column: 4410, scope: !430)
!622 = !DILocation(line: 246, column: 1, scope: !430)
!623 = !DILocation(line: 246, column: 1, scope: !430, atomGroup: 69, atomRank: 1)
!624 = !DISubprogram(name: "Flash_ClipSetCallbackC", scope: !68, file: !68, line: 15, type: !625, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!625 = !DISubroutineType(types: !626)
!626 = !{null, !433, !444, !627, !627}
!627 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!628 = !DISubprogram(name: "Flash_ClipGetAlpha", scope: !68, file: !68, line: 16, type: !629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!629 = !DISubroutineType(types: !630)
!630 = !{!46, !433, !444}
!631 = !DISubprogram(name: "Font_GetWidth", scope: !68, file: !68, line: 20, type: !632, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!632 = !DISubroutineType(types: !633)
!633 = !{!9, !426}
!634 = !DISubprogram(name: "Font_GetHeight", scope: !68, file: !68, line: 21, type: !632, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!635 = !DISubprogram(name: "Font_CountLines", scope: !68, file: !68, line: 22, type: !632, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = distinct !DISubprogram(name: "TextBox_AttachString", scope: !68, file: !68, line: 249, type: !637, scopeLine: 249, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !639, keyInstructions: true)
!637 = !DISubroutineType(types: !638)
!638 = !{null, !433, !444, !9, !9, !426, !71}
!639 = !{!640, !641, !642, !643, !644, !645, !646, !647, !648, !649}
!640 = !DILocalVariable(name: "flash", arg: 1, scope: !636, file: !68, line: 249, type: !433)
!641 = !DILocalVariable(name: "ref", arg: 2, scope: !636, file: !68, line: 249, type: !444)
!642 = !DILocalVariable(name: "x", arg: 3, scope: !636, file: !68, line: 249, type: !9)
!643 = !DILocalVariable(name: "y", arg: 4, scope: !636, file: !68, line: 249, type: !9)
!644 = !DILocalVariable(name: "str", arg: 5, scope: !636, file: !68, line: 249, type: !426)
!645 = !DILocalVariable(name: "box", arg: 6, scope: !636, file: !68, line: 249, type: !71)
!646 = !DILocalVariable(name: "size", scope: !636, file: !68, line: 250, type: !9)
!647 = !DILocalVariable(name: "ofs", scope: !636, file: !68, line: 251, type: !459)
!648 = !DILocalVariable(name: "scale", scope: !636, file: !68, line: 252, type: !198)
!649 = !DILocalVariable(name: "alpha", scope: !636, file: !68, line: 253, type: !46)
!650 = !DILocation(line: 0, scope: !636)
!651 = !DILocation(line: 255, column: 14, scope: !652)
!652 = distinct !DILexicalBlock(scope: !636, file: !68, line: 255, column: 9)
!653 = !DILocation(line: 255, column: 17, scope: !652, atomGroup: 1, atomRank: 2)
!654 = !DILocation(line: 255, column: 17, scope: !652, atomGroup: 1, atomRank: 1)
!655 = !DILocation(line: 256, column: 9, scope: !656)
!656 = distinct !DILexicalBlock(scope: !652, file: !68, line: 255, column: 22)
!657 = !DILocation(line: 257, column: 9, scope: !656, atomGroup: 2, atomRank: 1)
!658 = !DILocation(line: 260, column: 37, scope: !636, atomGroup: 5, atomRank: 2)
!659 = !DILocation(line: 260, column: 113, scope: !660)
!660 = distinct !DILexicalBlock(scope: !636, file: !68, line: 260, column: 73)
!661 = !DILocation(line: 260, column: 119, scope: !660)
!662 = !DILocation(line: 260, column: 119, scope: !660, atomGroup: 6, atomRank: 2)
!663 = !DILocation(line: 260, column: 119, scope: !660, atomGroup: 6, atomRank: 1)
!664 = !DILocation(line: 260, column: 133, scope: !665, atomGroup: 7, atomRank: 2)
!665 = distinct !DILexicalBlock(scope: !660, file: !68, line: 260, column: 124)
!666 = !DILocation(line: 260, column: 197, scope: !667)
!667 = distinct !DILexicalBlock(scope: !665, file: !68, line: 260, column: 157)
!668 = !DILocation(line: 260, column: 202, scope: !667, atomGroup: 8, atomRank: 2)
!669 = !DILocation(line: 260, column: 202, scope: !667, atomGroup: 8, atomRank: 1)
!670 = !DILocation(line: 260, column: 223, scope: !671)
!671 = distinct !DILexicalBlock(scope: !667, file: !68, line: 260, column: 210)
!672 = !DILocation(line: 260, column: 275, scope: !671)
!673 = !DILocation(line: 260, column: 273, scope: !671, atomGroup: 9, atomRank: 2)
!674 = !DILocation(line: 260, column: 286, scope: !671)
!675 = !DILocation(line: 260, scope: !660, atomGroup: 9, atomRank: 1)
!676 = !DILocation(line: 260, column: 404, scope: !677)
!677 = distinct !DILexicalBlock(scope: !636, file: !68, line: 260, column: 364)
!678 = !DILocation(line: 260, column: 410, scope: !677)
!679 = !DILocation(line: 260, column: 410, scope: !677, atomGroup: 12, atomRank: 2)
!680 = !DILocation(line: 260, column: 410, scope: !677, atomGroup: 12, atomRank: 1)
!681 = !DILocation(line: 260, column: 427, scope: !682, atomGroup: 13, atomRank: 2)
!682 = distinct !DILexicalBlock(scope: !677, file: !68, line: 260, column: 418)
!683 = !DILocation(line: 260, column: 492, scope: !684)
!684 = distinct !DILexicalBlock(scope: !682, file: !68, line: 260, column: 452)
!685 = !DILocation(line: 260, column: 497, scope: !684, atomGroup: 14, atomRank: 2)
!686 = !DILocation(line: 260, column: 497, scope: !684, atomGroup: 14, atomRank: 1)
!687 = !DILocation(line: 260, column: 518, scope: !688)
!688 = distinct !DILexicalBlock(scope: !684, file: !68, line: 260, column: 505)
!689 = !DILocation(line: 260, column: 570, scope: !688)
!690 = !DILocation(line: 260, column: 568, scope: !688, atomGroup: 15, atomRank: 2)
!691 = !DILocation(line: 260, column: 581, scope: !688)
!692 = !DILocation(line: 260, scope: !677, atomGroup: 15, atomRank: 1)
!693 = !DILocation(line: 260, column: 699, scope: !694)
!694 = distinct !DILexicalBlock(scope: !636, file: !68, line: 260, column: 659)
!695 = !DILocation(line: 260, column: 705, scope: !694)
!696 = !DILocation(line: 260, column: 705, scope: !694, atomGroup: 18, atomRank: 2)
!697 = !DILocation(line: 260, column: 705, scope: !694, atomGroup: 18, atomRank: 1)
!698 = !DILocation(line: 260, column: 723, scope: !699, atomGroup: 19, atomRank: 2)
!699 = distinct !DILexicalBlock(scope: !694, file: !68, line: 260, column: 713)
!700 = !DILocation(line: 260, column: 715, scope: !699, atomGroup: 19, atomRank: 1)
!701 = !DILocation(line: 260, scope: !702)
!702 = distinct !DILexicalBlock(scope: !699, file: !68, line: 260, column: 745)
!703 = !DILocation(line: 260, column: 1224, scope: !636)
!704 = !DILocation(line: 260, scope: !636, atomGroup: 3, atomRank: 1)
!705 = !DILocation(line: 260, column: 1226, scope: !636, atomGroup: 30, atomRank: 2)
!706 = !DILocation(line: 260, column: 1166, scope: !636)
!707 = !DILocation(line: 260, column: 1171, scope: !636)
!708 = !DILocation(line: 260, column: 1173, scope: !636, atomGroup: 30, atomRank: 1)
!709 = !DILocation(line: 260, column: 1329, scope: !636)
!710 = !DILocation(line: 260, column: 1287, scope: !636)
!711 = !DILocation(line: 260, column: 1331, scope: !636, atomGroup: 31, atomRank: 2)
!712 = !DILocation(line: 260, column: 1276, scope: !636)
!713 = !DILocation(line: 260, column: 1278, scope: !636, atomGroup: 31, atomRank: 1)
!714 = !DILocation(line: 260, column: 1381, scope: !636)
!715 = !DILocation(line: 260, column: 1388, scope: !636, atomGroup: 32, atomRank: 1)
!716 = !DILocation(line: 260, column: 1445, scope: !636)
!717 = !DILocation(line: 260, column: 1452, scope: !636, atomGroup: 33, atomRank: 1)
!718 = !DILocation(line: 260, column: 1508, scope: !719)
!719 = distinct !DILexicalBlock(scope: !636, file: !68, line: 260, column: 1468)
!720 = !DILocation(line: 260, column: 1514, scope: !719)
!721 = !DILocation(line: 260, column: 1514, scope: !719, atomGroup: 34, atomRank: 2)
!722 = !DILocation(line: 260, column: 1514, scope: !719, atomGroup: 34, atomRank: 1)
!723 = !DILocation(line: 260, column: 1617, scope: !724)
!724 = distinct !DILexicalBlock(scope: !719, file: !68, line: 260, column: 1519)
!725 = !DILocation(line: 260, column: 1577, scope: !724, atomGroup: 35, atomRank: 2)
!726 = !DILocation(line: 260, column: 1683, scope: !724)
!727 = !DILocation(line: 260, column: 1683, scope: !724, atomGroup: 36, atomRank: 2)
!728 = !DILocation(line: 260, column: 1789, scope: !724)
!729 = !DILocation(line: 260, column: 1789, scope: !724, atomGroup: 37, atomRank: 2)
!730 = !DILocation(line: 260, column: 1901, scope: !724)
!731 = !DILocation(line: 260, column: 1960, scope: !724)
!732 = !DILocation(line: 260, scope: !719, atomGroup: 35, atomRank: 1)
!733 = !DILocation(line: 260, scope: !719, atomGroup: 36, atomRank: 1)
!734 = !DILocation(line: 260, scope: !719, atomGroup: 37, atomRank: 1)
!735 = !DILocation(line: 260, scope: !719, atomGroup: 38, atomRank: 4)
!736 = !DILocation(line: 260, scope: !719, atomGroup: 38, atomRank: 3)
!737 = !DILocation(line: 260, scope: !719, atomGroup: 38, atomRank: 2)
!738 = !DILocation(line: 260, scope: !719)
!739 = !DILocation(line: 260, scope: !719, atomGroup: 38, atomRank: 1)
!740 = !DILocation(line: 260, column: 2287, scope: !741)
!741 = distinct !DILexicalBlock(scope: !636, file: !68, line: 260, column: 2247)
!742 = !DILocation(line: 260, column: 2293, scope: !741)
!743 = !DILocation(line: 260, column: 2293, scope: !741, atomGroup: 43, atomRank: 2)
!744 = !DILocation(line: 260, column: 2293, scope: !741, atomGroup: 43, atomRank: 1)
!745 = !DILocation(line: 260, column: 2397, scope: !746)
!746 = distinct !DILexicalBlock(scope: !741, file: !68, line: 260, column: 2298)
!747 = !DILocation(line: 260, column: 2357, scope: !746, atomGroup: 44, atomRank: 2)
!748 = !DILocation(line: 260, column: 2465, scope: !746)
!749 = !DILocation(line: 260, column: 2465, scope: !746, atomGroup: 45, atomRank: 2)
!750 = !DILocation(line: 260, column: 2573, scope: !746)
!751 = !DILocation(line: 260, column: 2573, scope: !746, atomGroup: 46, atomRank: 2)
!752 = !DILocation(line: 260, column: 2687, scope: !746)
!753 = !DILocation(line: 260, column: 2747, scope: !746)
!754 = !DILocation(line: 260, scope: !741, atomGroup: 44, atomRank: 1)
!755 = !DILocation(line: 260, scope: !741, atomGroup: 45, atomRank: 1)
!756 = !DILocation(line: 260, scope: !741, atomGroup: 46, atomRank: 1)
!757 = !DILocation(line: 260, scope: !741, atomGroup: 47, atomRank: 4)
!758 = !DILocation(line: 260, scope: !741, atomGroup: 47, atomRank: 3)
!759 = !DILocation(line: 260, scope: !741, atomGroup: 47, atomRank: 2)
!760 = !DILocation(line: 260, scope: !741)
!761 = !DILocation(line: 260, scope: !741, atomGroup: 47, atomRank: 1)
!762 = !DILocation(line: 260, column: 3078, scope: !763)
!763 = distinct !DILexicalBlock(scope: !636, file: !68, line: 260, column: 3038)
!764 = !DILocation(line: 260, column: 3084, scope: !763)
!765 = !DILocation(line: 260, column: 3084, scope: !763, atomGroup: 52, atomRank: 2)
!766 = !DILocation(line: 260, column: 3084, scope: !763, atomGroup: 52, atomRank: 1)
!767 = !DILocation(line: 260, column: 3186, scope: !768)
!768 = distinct !DILexicalBlock(scope: !763, file: !68, line: 260, column: 3089)
!769 = !DILocation(line: 260, column: 3146, scope: !768, atomGroup: 53, atomRank: 2)
!770 = !DILocation(line: 260, column: 3250, scope: !768)
!771 = !DILocation(line: 260, column: 3250, scope: !768, atomGroup: 54, atomRank: 2)
!772 = !DILocation(line: 260, column: 3354, scope: !768)
!773 = !DILocation(line: 260, column: 3354, scope: !768, atomGroup: 55, atomRank: 2)
!774 = !DILocation(line: 260, column: 3458, scope: !768)
!775 = !DILocation(line: 260, column: 3458, scope: !768, atomGroup: 56, atomRank: 2)
!776 = !DILocation(line: 260, column: 3507, scope: !768)
!777 = !DILocation(line: 260, scope: !763, atomGroup: 55, atomRank: 1)
!778 = !DILocation(line: 260, scope: !763, atomGroup: 56, atomRank: 1)
!779 = !DILocation(line: 260, scope: !763, atomGroup: 53, atomRank: 1)
!780 = !DILocation(line: 260, scope: !763, atomGroup: 54, atomRank: 1)
!781 = !DILocation(line: 260, scope: !763)
!782 = !DILocation(line: 260, column: 3802, scope: !783)
!783 = distinct !DILexicalBlock(scope: !636, file: !68, line: 260, column: 3762)
!784 = !DILocation(line: 260, column: 3808, scope: !783)
!785 = !DILocation(line: 260, column: 3808, scope: !783, atomGroup: 61, atomRank: 2)
!786 = !DILocation(line: 260, column: 3808, scope: !783, atomGroup: 61, atomRank: 1)
!787 = !DILocation(line: 260, column: 3914, scope: !788)
!788 = distinct !DILexicalBlock(scope: !783, file: !68, line: 260, column: 3816)
!789 = !DILocation(line: 260, column: 3914, scope: !788, atomGroup: 62, atomRank: 2)
!790 = !DILocation(line: 260, column: 4020, scope: !788)
!791 = !DILocation(line: 260, column: 4020, scope: !788, atomGroup: 63, atomRank: 2)
!792 = !DILocation(line: 260, column: 4030, scope: !788)
!793 = !DILocation(line: 260, scope: !783, atomGroup: 62, atomRank: 1)
!794 = !DILocation(line: 260, scope: !783, atomGroup: 63, atomRank: 1)
!795 = !DILocation(line: 260, scope: !783)
!796 = !DILocation(line: 260, column: 4210, scope: !636, atomGroup: 66, atomRank: 2)
!797 = !DILocation(line: 260, column: 4204, scope: !636)
!798 = !DILocation(line: 260, column: 4208, scope: !636, atomGroup: 66, atomRank: 1)
!799 = !DILocation(line: 260, column: 4268, scope: !636)
!800 = !DILocation(line: 260, column: 4215, scope: !636)
!801 = !DILocation(line: 262, column: 1, scope: !636)
!802 = !DILocation(line: 262, column: 1, scope: !636, atomGroup: 67, atomRank: 1)
