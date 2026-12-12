; ModuleID = '/src/src/sys/save.c'
source_filename = "/src/src/sys/save.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.ItemInfo = type { [20 x i8], i32, [16 x i8] }
%struct.SaveSlot = type { i32, [3 x i32] }

@gSaveData = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Save_UnlockAll(ptr noundef captures(none) initializes((3088, 3112)) %0) local_unnamed_addr #0 !dbg !42 {
    #dbg_value(ptr %0, !172, !DIExpression(), !178)
    #dbg_value(ptr addrspace(271) %198, !173, !DIExpression(), !178)
    #dbg_value(i32 0, !175, !DIExpression(), !178)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3088
    #dbg_value(i32 0, !175, !DIExpression(), !178)
    #dbg_value(i64 0, !175, !DIExpression(), !178)
  store i64 0, ptr %2, align 8, !dbg !179
    #dbg_value(i64 1, !175, !DIExpression(), !178)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3096, !dbg !182
  store i64 0, ptr %3, align 8, !dbg !183
    #dbg_value(i64 2, !175, !DIExpression(), !178)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3104, !dbg !182
  store i64 0, ptr %4, align 8, !dbg !184
    #dbg_value(i64 3, !175, !DIExpression(), !178)
  br label %5, !dbg !185

5:                                                ; preds = %17, %1
  %6 = phi i32 [ 0, %1 ], [ %28, %17 ]
    #dbg_value(i32 %6, !175, !DIExpression(), !178)
  %7 = and i32 %6, 62, !dbg !186
  %8 = zext nneg i32 %7 to i64, !dbg !189
  %9 = shl nuw nsw i64 1, %8, !dbg !189
  %10 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !190
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3088, !dbg !191
  %12 = lshr i32 %6, 6, !dbg !192
  %13 = getelementptr inbounds nuw i64, ptr addrspace(271) %11, i32 %12, !dbg !193
  %14 = load i64, ptr addrspace(271) %13, align 8, !dbg !194
  %15 = or i64 %14, %9, !dbg !195
  store i64 %15, ptr addrspace(271) %13, align 8, !dbg !196
    #dbg_value(i32 %6, !175, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !178)
  %16 = icmp eq i32 %6, 160, !dbg !197
  br i1 %16, label %29, label %17, !dbg !198, !llvm.loop !199

17:                                               ; preds = %5
    #dbg_value(i32 %6, !175, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !178)
    #dbg_value(i32 %6, !175, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !178)
  %18 = and i32 %6, 62, !dbg !186
  %19 = or disjoint i32 %18, 1, !dbg !186
  %20 = zext nneg i32 %19 to i64, !dbg !189
  %21 = shl nuw i64 1, %20, !dbg !189
  %22 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !190
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 3088, !dbg !191
  %24 = lshr i32 %6, 6, !dbg !192
  %25 = getelementptr inbounds nuw i64, ptr addrspace(271) %23, i32 %24, !dbg !193
  %26 = load i64, ptr addrspace(271) %25, align 8, !dbg !194
  %27 = or i64 %26, %21, !dbg !201
  store i64 %27, ptr addrspace(271) %25, align 8, !dbg !202
  %28 = add nuw nsw i32 %6, 2, !dbg !203
    #dbg_value(i32 %28, !175, !DIExpression(), !178)
  br label %5, !dbg !204

29:                                               ; preds = %5
  %30 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !205
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 3112, !dbg !206
  store i64 0, ptr addrspace(271) %31, align 8, !dbg !207
    #dbg_value(i32 0, !175, !DIExpression(), !178)
  br label %32, !dbg !208

32:                                               ; preds = %50, %29
  %33 = phi i64 [ 0, %29 ], [ %56, %50 ]
    #dbg_value(i64 %33, !175, !DIExpression(), !178)
  %34 = shl nuw nsw i64 1, %33, !dbg !209
  %35 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !212
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 3112, !dbg !213
  %37 = load i64, ptr addrspace(271) %36, align 8, !dbg !214
  %38 = or i64 %37, %34, !dbg !215
  store i64 %38, ptr addrspace(271) %36, align 8, !dbg !216
    #dbg_value(i64 %33, !175, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !178)
  %39 = shl nuw nsw i64 2, %33, !dbg !209
  %40 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !212
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 3112, !dbg !213
  %42 = load i64, ptr addrspace(271) %41, align 8, !dbg !214
  %43 = or i64 %42, %39, !dbg !217
  store i64 %43, ptr addrspace(271) %41, align 8, !dbg !218
    #dbg_value(i64 %33, !175, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !178)
  %44 = shl nuw nsw i64 4, %33, !dbg !209
  %45 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !212
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 3112, !dbg !213
  %47 = load i64, ptr addrspace(271) %46, align 8, !dbg !214
  %48 = or i64 %47, %44, !dbg !219
  store i64 %48, ptr addrspace(271) %46, align 8, !dbg !220
    #dbg_value(i64 %33, !175, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !178)
  %49 = icmp eq i64 %33, 32, !dbg !221
  br i1 %49, label %57, label %50, !dbg !222, !llvm.loop !223

50:                                               ; preds = %32
    #dbg_value(i64 %33, !175, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !178)
    #dbg_value(i64 %33, !175, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !178)
  %51 = shl nuw nsw i64 8, %33, !dbg !209
  %52 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !212
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 3112, !dbg !213
  %54 = load i64, ptr addrspace(271) %53, align 8, !dbg !214
  %55 = or i64 %54, %51, !dbg !226
  store i64 %55, ptr addrspace(271) %53, align 8, !dbg !227
  %56 = add nuw nsw i64 %33, 4, !dbg !228
    #dbg_value(i64 %56, !175, !DIExpression(), !178)
  br label %32, !dbg !229

57:                                               ; preds = %32
    #dbg_value(i32 0, !175, !DIExpression(), !178)
  %58 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 3120, !dbg !233
  %60 = load i32, ptr addrspace(271) %59, align 8, !dbg !234
  %61 = or i32 %60, 1, !dbg !235
  store i32 %61, ptr addrspace(271) %59, align 8, !dbg !236
    #dbg_value(i32 1, !175, !DIExpression(), !178)
  %62 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 3120, !dbg !233
  %64 = load i32, ptr addrspace(271) %63, align 8, !dbg !234
  %65 = or i32 %64, 2, !dbg !237
  store i32 %65, ptr addrspace(271) %63, align 8, !dbg !238
    #dbg_value(i32 2, !175, !DIExpression(), !178)
  %66 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 3120, !dbg !233
  %68 = load i32, ptr addrspace(271) %67, align 8, !dbg !234
  %69 = or i32 %68, 4, !dbg !239
  store i32 %69, ptr addrspace(271) %67, align 8, !dbg !240
    #dbg_value(i32 3, !175, !DIExpression(), !178)
  %70 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 3120, !dbg !233
  %72 = load i32, ptr addrspace(271) %71, align 8, !dbg !234
  %73 = or i32 %72, 8, !dbg !241
  store i32 %73, ptr addrspace(271) %71, align 8, !dbg !242
    #dbg_value(i32 4, !175, !DIExpression(), !178)
  %74 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 3120, !dbg !233
  %76 = load i32, ptr addrspace(271) %75, align 8, !dbg !234
  %77 = or i32 %76, 16, !dbg !243
  store i32 %77, ptr addrspace(271) %75, align 8, !dbg !244
    #dbg_value(i32 5, !175, !DIExpression(), !178)
  %78 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 3120, !dbg !233
  %80 = load i32, ptr addrspace(271) %79, align 8, !dbg !234
  %81 = or i32 %80, 32, !dbg !245
  store i32 %81, ptr addrspace(271) %79, align 8, !dbg !246
    #dbg_value(i32 6, !175, !DIExpression(), !178)
  %82 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 3120, !dbg !233
  %84 = load i32, ptr addrspace(271) %83, align 8, !dbg !234
  %85 = or i32 %84, 64, !dbg !247
  store i32 %85, ptr addrspace(271) %83, align 8, !dbg !248
    #dbg_value(i32 7, !175, !DIExpression(), !178)
  %86 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 3120, !dbg !233
  %88 = load i32, ptr addrspace(271) %87, align 8, !dbg !234
  %89 = or i32 %88, 128, !dbg !249
  store i32 %89, ptr addrspace(271) %87, align 8, !dbg !250
    #dbg_value(i32 8, !175, !DIExpression(), !178)
  %90 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 3120, !dbg !233
  %92 = load i32, ptr addrspace(271) %91, align 8, !dbg !234
  %93 = or i32 %92, 256, !dbg !251
  store i32 %93, ptr addrspace(271) %91, align 8, !dbg !252
    #dbg_value(i32 9, !175, !DIExpression(), !178)
  %94 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 3120, !dbg !233
  %96 = load i32, ptr addrspace(271) %95, align 8, !dbg !234
  %97 = or i32 %96, 512, !dbg !253
  store i32 %97, ptr addrspace(271) %95, align 8, !dbg !254
    #dbg_value(i32 10, !175, !DIExpression(), !178)
  %98 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 3120, !dbg !233
  %100 = load i32, ptr addrspace(271) %99, align 8, !dbg !234
  %101 = or i32 %100, 1024, !dbg !255
  store i32 %101, ptr addrspace(271) %99, align 8, !dbg !256
    #dbg_value(i32 11, !175, !DIExpression(), !178)
  %102 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 3120, !dbg !233
  %104 = load i32, ptr addrspace(271) %103, align 8, !dbg !234
  %105 = or i32 %104, 2048, !dbg !257
  store i32 %105, ptr addrspace(271) %103, align 8, !dbg !258
    #dbg_value(i32 12, !175, !DIExpression(), !178)
  %106 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 3120, !dbg !233
  %108 = load i32, ptr addrspace(271) %107, align 8, !dbg !234
  %109 = or i32 %108, 4096, !dbg !259
  store i32 %109, ptr addrspace(271) %107, align 8, !dbg !260
    #dbg_value(i32 13, !175, !DIExpression(), !178)
  %110 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 3120, !dbg !233
  %112 = load i32, ptr addrspace(271) %111, align 8, !dbg !234
  %113 = or i32 %112, 8192, !dbg !261
  store i32 %113, ptr addrspace(271) %111, align 8, !dbg !262
    #dbg_value(i32 14, !175, !DIExpression(), !178)
  %114 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 3120, !dbg !233
  %116 = load i32, ptr addrspace(271) %115, align 8, !dbg !234
  %117 = or i32 %116, 16384, !dbg !263
  store i32 %117, ptr addrspace(271) %115, align 8, !dbg !264
    #dbg_value(i32 15, !175, !DIExpression(), !178)
  %118 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 3120, !dbg !233
  %120 = load i32, ptr addrspace(271) %119, align 8, !dbg !234
  %121 = or i32 %120, 32768, !dbg !265
  store i32 %121, ptr addrspace(271) %119, align 8, !dbg !266
    #dbg_value(i32 16, !175, !DIExpression(), !178)
  %122 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 3120, !dbg !233
  %124 = load i32, ptr addrspace(271) %123, align 8, !dbg !234
  %125 = or i32 %124, 65536, !dbg !267
  store i32 %125, ptr addrspace(271) %123, align 8, !dbg !268
    #dbg_value(i32 17, !175, !DIExpression(), !178)
  %126 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 3120, !dbg !233
  %128 = load i32, ptr addrspace(271) %127, align 8, !dbg !234
  %129 = or i32 %128, 131072, !dbg !269
  store i32 %129, ptr addrspace(271) %127, align 8, !dbg !270
    #dbg_value(i32 18, !175, !DIExpression(), !178)
  %130 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 3120, !dbg !233
  %132 = load i32, ptr addrspace(271) %131, align 8, !dbg !234
  %133 = or i32 %132, 262144, !dbg !271
  store i32 %133, ptr addrspace(271) %131, align 8, !dbg !272
    #dbg_value(i32 19, !175, !DIExpression(), !178)
  %134 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !230
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 3120, !dbg !233
  %136 = load i32, ptr addrspace(271) %135, align 8, !dbg !234
  %137 = or i32 %136, 524288, !dbg !273
  store i32 %137, ptr addrspace(271) %135, align 8, !dbg !274
    #dbg_value(i32 20, !175, !DIExpression(), !178)
    #dbg_value(i32 0, !175, !DIExpression(), !178)
  %138 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !275
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 8, !dbg !278
  %140 = load i32, ptr addrspace(271) %139, align 8, !dbg !279
  %141 = or i32 %140, 1, !dbg !280
  store i32 %141, ptr addrspace(271) %139, align 8, !dbg !281
    #dbg_value(i32 1, !175, !DIExpression(), !178)
  %142 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !275
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 8, !dbg !278
  %144 = load i32, ptr addrspace(271) %143, align 8, !dbg !279
  %145 = or i32 %144, 2, !dbg !282
  store i32 %145, ptr addrspace(271) %143, align 8, !dbg !283
    #dbg_value(i32 2, !175, !DIExpression(), !178)
  %146 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !275
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 8, !dbg !278
  %148 = load i32, ptr addrspace(271) %147, align 8, !dbg !279
  %149 = or i32 %148, 4, !dbg !284
  store i32 %149, ptr addrspace(271) %147, align 8, !dbg !285
    #dbg_value(i32 3, !175, !DIExpression(), !178)
  %150 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !275
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 8, !dbg !278
  %152 = load i32, ptr addrspace(271) %151, align 8, !dbg !279
  %153 = or i32 %152, 8, !dbg !286
  store i32 %153, ptr addrspace(271) %151, align 8, !dbg !287
    #dbg_value(i32 4, !175, !DIExpression(), !178)
  %154 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !275
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 8, !dbg !278
  %156 = load i32, ptr addrspace(271) %155, align 8, !dbg !279
  %157 = or i32 %156, 16, !dbg !288
  store i32 %157, ptr addrspace(271) %155, align 8, !dbg !289
    #dbg_value(i32 5, !175, !DIExpression(), !178)
  %158 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !275
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 8, !dbg !278
  %160 = load i32, ptr addrspace(271) %159, align 8, !dbg !279
  %161 = or i32 %160, 32, !dbg !290
  store i32 %161, ptr addrspace(271) %159, align 8, !dbg !291
    #dbg_value(i32 6, !175, !DIExpression(), !178)
  %162 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !275
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 8, !dbg !278
  %164 = load i32, ptr addrspace(271) %163, align 8, !dbg !279
  %165 = or i32 %164, 64, !dbg !292
  store i32 %165, ptr addrspace(271) %163, align 8, !dbg !293
    #dbg_value(i32 7, !175, !DIExpression(), !178)
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 11976
    #dbg_value(i32 0, !175, !DIExpression(), !178)
  br label %167, !dbg !294

167:                                              ; preds = %57, %178
  %168 = phi i64 [ 0, %57 ], [ %179, %178 ]
    #dbg_value(i64 %168, !175, !DIExpression(), !178)
  %169 = getelementptr inbounds nuw i8, ptr %166, i64 %168, !dbg !295
  %170 = load i8, ptr %169, align 1, !dbg !298
  %171 = or i8 %170, 1, !dbg !299
  store i8 %171, ptr %169, align 1, !dbg !300
  %172 = tail call i32 @Rand_Range(i32 noundef 100) #7, !dbg !301
  %173 = and i32 %172, 1, !dbg !303
  %174 = icmp eq i32 %173, 0, !dbg !304
  br i1 %174, label %178, label %175, !dbg !305

175:                                              ; preds = %167
  %176 = load i8, ptr %169, align 1, !dbg !306
  %177 = or i8 %176, 2, !dbg !308
  store i8 %177, ptr %169, align 1, !dbg !309
  br label %178, !dbg !310

178:                                              ; preds = %167, %175
  %179 = add nuw nsw i64 %168, 1, !dbg !311
    #dbg_value(i64 %179, !175, !DIExpression(), !178)
  %180 = icmp eq i64 %179, 350, !dbg !312
  br i1 %180, label %181, label %167, !dbg !313, !llvm.loop !314

181:                                              ; preds = %178
  %182 = getelementptr inbounds nuw i8, ptr %0, i64 12328, !dbg !317
  store i32 4850000, ptr %182, align 8, !dbg !318
    #dbg_value(i32 0, !175, !DIExpression(), !178)
    #dbg_value(i64 0, !175, !DIExpression(), !178)
  %183 = getelementptr inbounds nuw i8, ptr %0, i64 11608, !dbg !319
  store i32 -1, ptr %183, align 8, !dbg !322
    #dbg_value(i64 1, !175, !DIExpression(), !178)
  %184 = getelementptr inbounds nuw i8, ptr %0, i64 11636, !dbg !319
  store i32 -1, ptr %184, align 4, !dbg !323
    #dbg_value(i64 2, !175, !DIExpression(), !178)
  %185 = getelementptr inbounds nuw i8, ptr %0, i64 11664, !dbg !319
  store i32 -1, ptr %185, align 8, !dbg !324
    #dbg_value(i64 3, !175, !DIExpression(), !178)
  %186 = getelementptr inbounds nuw i8, ptr %0, i64 11692, !dbg !319
  store i32 -1, ptr %186, align 4, !dbg !325
    #dbg_value(i64 4, !175, !DIExpression(), !178)
  %187 = getelementptr inbounds nuw i8, ptr %0, i64 11720, !dbg !319
  store i32 -1, ptr %187, align 8, !dbg !326
    #dbg_value(i64 5, !175, !DIExpression(), !178)
  %188 = getelementptr inbounds nuw i8, ptr %0, i64 11748, !dbg !319
  store i32 -1, ptr %188, align 4, !dbg !327
    #dbg_value(i64 6, !175, !DIExpression(), !178)
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 11776, !dbg !319
  store i32 -1, ptr %189, align 8, !dbg !328
    #dbg_value(i64 7, !175, !DIExpression(), !178)
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 11804, !dbg !319
  store i32 -1, ptr %190, align 4, !dbg !329
    #dbg_value(i64 8, !175, !DIExpression(), !178)
  %191 = getelementptr inbounds nuw i8, ptr %0, i64 11832, !dbg !319
  store i32 -1, ptr %191, align 8, !dbg !330
    #dbg_value(i64 9, !175, !DIExpression(), !178)
  %192 = getelementptr inbounds nuw i8, ptr %0, i64 11860, !dbg !319
  store i32 -1, ptr %192, align 4, !dbg !331
    #dbg_value(i64 10, !175, !DIExpression(), !178)
  %193 = getelementptr inbounds nuw i8, ptr %0, i64 11888, !dbg !319
  store i32 -1, ptr %193, align 8, !dbg !332
    #dbg_value(i64 11, !175, !DIExpression(), !178)
  %194 = getelementptr inbounds nuw i8, ptr %0, i64 11916, !dbg !319
  store i32 -1, ptr %194, align 4, !dbg !333
    #dbg_value(i64 12, !175, !DIExpression(), !178)
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 11944, !dbg !319
  store i32 -1, ptr %195, align 8, !dbg !334
    #dbg_value(i64 13, !175, !DIExpression(), !178)
  %196 = getelementptr inbounds nuw i8, ptr %0, i64 11972, !dbg !319
  store i32 -1, ptr %196, align 4, !dbg !335
    #dbg_value(i64 14, !175, !DIExpression(), !178)
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !336
  %198 = addrspacecast ptr %197 to ptr addrspace(271), !dbg !337
  %199 = getelementptr inbounds nuw i8, ptr %0, i64 524, !dbg !338
  store i32 20, ptr %199, align 4, !dbg !339
  %200 = getelementptr inbounds nuw i8, ptr %0, i64 520, !dbg !340
  %201 = load i32, ptr %200, align 8, !dbg !341
  %202 = or i32 %201, 1, !dbg !342
  store i32 %202, ptr %200, align 8, !dbg !343
    #dbg_value(i32 0, !175, !DIExpression(), !178)
    #dbg_value(i64 0, !175, !DIExpression(), !178)
  %203 = load i32, ptr addrspace(271) %198, align 8, !dbg !344
  %204 = or i32 %203, 3, !dbg !347
  store i32 %204, ptr addrspace(271) %198, align 8, !dbg !348
  %205 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !349
  %206 = addrspacecast ptr %205 to ptr addrspace(271), !dbg !350
    #dbg_value(ptr addrspace(271) %206, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %206, align 4, !dbg !351
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %207, align 8, !dbg !353
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %208, align 4, !dbg !355
    #dbg_value(i64 1, !175, !DIExpression(), !178)
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 16, !dbg !356
  %210 = load i32, ptr addrspace(271) %209, align 8, !dbg !344
  %211 = or i32 %210, 3, !dbg !357
  store i32 %211, ptr addrspace(271) %209, align 8, !dbg !358
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !349
  %213 = addrspacecast ptr %212 to ptr addrspace(271), !dbg !359
    #dbg_value(ptr addrspace(271) %213, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %213, align 4, !dbg !360
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %214, align 8, !dbg !361
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %215, align 4, !dbg !362
    #dbg_value(i64 2, !175, !DIExpression(), !178)
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 32, !dbg !356
  %217 = load i32, ptr addrspace(271) %216, align 8, !dbg !344
  %218 = or i32 %217, 3, !dbg !363
  store i32 %218, ptr addrspace(271) %216, align 8, !dbg !364
  %219 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !349
  %220 = addrspacecast ptr %219 to ptr addrspace(271), !dbg !365
    #dbg_value(ptr addrspace(271) %220, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %220, align 4, !dbg !366
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %221, align 8, !dbg !367
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %222, align 4, !dbg !368
    #dbg_value(i64 3, !175, !DIExpression(), !178)
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 48, !dbg !356
  %224 = load i32, ptr addrspace(271) %223, align 8, !dbg !344
  %225 = or i32 %224, 3, !dbg !369
  store i32 %225, ptr addrspace(271) %223, align 8, !dbg !370
  %226 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !349
  %227 = addrspacecast ptr %226 to ptr addrspace(271), !dbg !371
    #dbg_value(ptr addrspace(271) %227, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %227, align 4, !dbg !372
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %228, align 8, !dbg !373
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %229, align 4, !dbg !374
    #dbg_value(i64 4, !175, !DIExpression(), !178)
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 64, !dbg !356
  %231 = load i32, ptr addrspace(271) %230, align 8, !dbg !344
  %232 = or i32 %231, 3, !dbg !375
  store i32 %232, ptr addrspace(271) %230, align 8, !dbg !376
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !349
  %234 = addrspacecast ptr %233 to ptr addrspace(271), !dbg !377
    #dbg_value(ptr addrspace(271) %234, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %234, align 4, !dbg !378
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %235, align 8, !dbg !379
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %236, align 4, !dbg !380
    #dbg_value(i64 5, !175, !DIExpression(), !178)
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 80, !dbg !356
  %238 = load i32, ptr addrspace(271) %237, align 8, !dbg !344
  %239 = or i32 %238, 3, !dbg !381
  store i32 %239, ptr addrspace(271) %237, align 8, !dbg !382
  %240 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !349
  %241 = addrspacecast ptr %240 to ptr addrspace(271), !dbg !383
    #dbg_value(ptr addrspace(271) %241, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %241, align 4, !dbg !384
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %242, align 8, !dbg !385
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %243, align 4, !dbg !386
    #dbg_value(i64 6, !175, !DIExpression(), !178)
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 96, !dbg !356
  %245 = load i32, ptr addrspace(271) %244, align 8, !dbg !344
  %246 = or i32 %245, 3, !dbg !387
  store i32 %246, ptr addrspace(271) %244, align 8, !dbg !388
  %247 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !349
  %248 = addrspacecast ptr %247 to ptr addrspace(271), !dbg !389
    #dbg_value(ptr addrspace(271) %248, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %248, align 4, !dbg !390
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %249, align 8, !dbg !391
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %250, align 4, !dbg !392
    #dbg_value(i64 7, !175, !DIExpression(), !178)
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 112, !dbg !356
  %252 = load i32, ptr addrspace(271) %251, align 8, !dbg !344
  %253 = or i32 %252, 3, !dbg !393
  store i32 %253, ptr addrspace(271) %251, align 8, !dbg !394
  %254 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !349
  %255 = addrspacecast ptr %254 to ptr addrspace(271), !dbg !395
    #dbg_value(ptr addrspace(271) %255, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %255, align 4, !dbg !396
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %256, align 8, !dbg !397
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %257, align 4, !dbg !398
    #dbg_value(i64 8, !175, !DIExpression(), !178)
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 128, !dbg !356
  %259 = load i32, ptr addrspace(271) %258, align 8, !dbg !344
  %260 = or i32 %259, 3, !dbg !399
  store i32 %260, ptr addrspace(271) %258, align 8, !dbg !400
  %261 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !349
  %262 = addrspacecast ptr %261 to ptr addrspace(271), !dbg !401
    #dbg_value(ptr addrspace(271) %262, !176, !DIExpression(), !178)
  store i32 65535, ptr addrspace(271) %262, align 4, !dbg !402
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 4, !dbg !352
  store i32 65535, ptr addrspace(271) %263, align 8, !dbg !403
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 8, !dbg !354
  store i32 65535, ptr addrspace(271) %264, align 4, !dbg !404
    #dbg_value(i64 9, !175, !DIExpression(), !178)
  ret void, !dbg !405
}

; Function Attrs: noimplicitfloat
declare !dbg !406 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Save_SetDefaults(ptr noundef %0) local_unnamed_addr #0 !dbg !410 {
    #dbg_value(ptr %0, !412, !DIExpression(), !415)
  %2 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !416
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !416
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !416
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !417
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !417
    #dbg_value(ptr addrspace(271) %168, !414, !DIExpression(), !415)
  tail call void @Progress_ClearSession() #7, !dbg !418
  %7 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 16384) #7, !dbg !419
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !420
  %9 = load i32, ptr %8, align 8, !dbg !421
  %10 = or i32 %9, 3, !dbg !422
  store i32 %10, ptr %8, align 8, !dbg !423
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !424
  %12 = load i32, ptr %11, align 4, !dbg !425
  %13 = or i32 %12, 1, !dbg !426
  store i32 %13, ptr %11, align 4, !dbg !427
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !428
  %15 = load i32, ptr %14, align 4, !dbg !429
  %16 = or i32 %15, 1, !dbg !430
  store i32 %16, ptr %14, align 4, !dbg !431
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !432
  store i32 1, ptr %17, align 4, !dbg !433
  %18 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !434
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 3124, !dbg !439
  store i32 3, ptr addrspace(271) %19, align 4, !dbg !440
  %20 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !441
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 3128, !dbg !441
  store i32 2, ptr addrspace(271) %21, align 4, !dbg !442
  %22 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !443
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 3132, !dbg !443
  store i32 2, ptr addrspace(271) %23, align 4, !dbg !444
  %24 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !445
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 3136, !dbg !445
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !446
  %26 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !447
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 3140, !dbg !447
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !448
  %28 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !449
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 3144, !dbg !449
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !450
    #dbg_value(i32 0, !413, !DIExpression(), !415)
  br label %30, !dbg !451

30:                                               ; preds = %58, %1
  %31 = phi i32 [ 0, %1 ], [ %59, %58 ]
    #dbg_value(i32 %31, !413, !DIExpression(), !415)
  %32 = trunc nuw i32 %31 to i8, !dbg !452
  switch i8 %32, label %33 [
    i8 -96, label %43
    i8 8, label %43
    i8 -102, label %43
    i8 10, label %43
    i8 24, label %43
    i8 38, label %43
    i8 54, label %43
    i8 -98, label %43
    i8 70, label %43
    i8 -104, label %43
    i8 72, label %43
    i8 -100, label %43
    i8 76, label %43
    i8 -106, label %43
    i8 110, label %43
    i8 120, label %43
  ], !dbg !452

33:                                               ; preds = %30
  %34 = and i32 %31, 62, !dbg !455
  %35 = zext nneg i32 %34 to i64, !dbg !457
  %36 = shl nuw nsw i64 1, %35, !dbg !457
  %37 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !458
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 3088, !dbg !459
  %39 = lshr i32 %31, 6, !dbg !460
  %40 = getelementptr inbounds nuw i64, ptr addrspace(271) %38, i32 %39, !dbg !461
  %41 = load i64, ptr addrspace(271) %40, align 8, !dbg !462
  %42 = or i64 %41, %36, !dbg !463
  store i64 %42, ptr addrspace(271) %40, align 8, !dbg !464
  br label %43, !dbg !465

43:                                               ; preds = %30, %30, %30, %30, %30, %30, %33, %30, %30, %30, %30, %30, %30, %30, %30, %30, %30
  %44 = or disjoint i32 %31, 1, !dbg !466
    #dbg_value(i32 %44, !413, !DIExpression(), !415)
  %45 = icmp eq i32 %31, 160, !dbg !467
  br i1 %45, label %60, label %46, !dbg !468, !llvm.loop !469

46:                                               ; preds = %43
    #dbg_value(i32 %44, !413, !DIExpression(), !415)
  %47 = trunc nuw i32 %44 to i8, !dbg !472
  switch i8 %47, label %48 [
    i8 7, label %58
    i8 97, label %58
    i8 9, label %58
    i8 -97, label %58
    i8 -107, label %58
    i8 -99, label %58
    i8 -105, label %58
    i8 69, label %58
    i8 -101, label %58
    i8 71, label %58
    i8 -111, label %58
    i8 75, label %58
    i8 -103, label %58
  ], !dbg !472

48:                                               ; preds = %46
  %49 = and i32 %44, 63, !dbg !455
  %50 = zext nneg i32 %49 to i64, !dbg !457
  %51 = shl nuw i64 1, %50, !dbg !457
  %52 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !458
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 3088, !dbg !459
  %54 = lshr i32 %31, 6, !dbg !460
  %55 = getelementptr inbounds nuw i64, ptr addrspace(271) %53, i32 %54, !dbg !461
  %56 = load i64, ptr addrspace(271) %55, align 8, !dbg !462
  %57 = or i64 %56, %51, !dbg !473
  store i64 %57, ptr addrspace(271) %55, align 8, !dbg !474
  br label %58, !dbg !475

58:                                               ; preds = %46, %46, %46, %46, %46, %46, %46, %46, %48, %46, %46, %46, %46, %46
  %59 = add nuw nsw i32 %31, 2, !dbg !476
    #dbg_value(i32 %59, !413, !DIExpression(), !415)
  br label %30, !dbg !477

60:                                               ; preds = %43, %84
  %61 = phi i64 [ %85, %84 ], [ 0, %43 ]
    #dbg_value(i64 %61, !413, !DIExpression(), !415)
  %62 = trunc nuw nsw i64 %61 to i32, !dbg !478
  %63 = sub i32 %62, 18, !dbg !478
  %64 = call i32 @llvm.fshl.i32(i32 %63, i32 %63, i32 31), !dbg !478
  switch i32 %64, label %65 [
    i32 7, label %71
    i32 0, label %71
    i32 2, label %71
    i32 1, label %71
  ], !dbg !478

65:                                               ; preds = %60
  %66 = shl nuw nsw i64 1, %61, !dbg !481
  %67 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !483
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 3112, !dbg !484
  %69 = load i64, ptr addrspace(271) %68, align 8, !dbg !485
  %70 = or i64 %69, %66, !dbg !486
  store i64 %70, ptr addrspace(271) %68, align 8, !dbg !487
  br label %71, !dbg !488

71:                                               ; preds = %60, %60, %65, %60, %60
    #dbg_value(i64 %61, !413, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !415)
  %72 = icmp eq i64 %61, 34, !dbg !489
  br i1 %72, label %86, label %73, !dbg !490, !llvm.loop !491

73:                                               ; preds = %71
    #dbg_value(i64 %61, !413, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !415)
    #dbg_value(i64 %61, !413, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !415)
  %74 = trunc i64 %61 to i32, !dbg !494
  %75 = or disjoint i32 %74, 1, !dbg !494
  %76 = sub i32 %75, 17, !dbg !494
  %77 = call i32 @llvm.fshl.i32(i32 %76, i32 %76, i32 31), !dbg !494
  switch i32 %77, label %78 [
    i32 0, label %84
    i32 2, label %84
    i32 1, label %84
    i32 7, label %84
  ], !dbg !494

78:                                               ; preds = %73
  %79 = shl nuw nsw i64 2, %61, !dbg !481
  %80 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !483
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 3112, !dbg !484
  %82 = load i64, ptr addrspace(271) %81, align 8, !dbg !485
  %83 = or i64 %82, %79, !dbg !495
  store i64 %83, ptr addrspace(271) %81, align 8, !dbg !496
  br label %84, !dbg !497

84:                                               ; preds = %73, %73, %78, %73, %73
  %85 = add nuw nsw i64 %61, 2, !dbg !498
    #dbg_value(i64 %85, !413, !DIExpression(), !415)
  br label %60, !dbg !499

86:                                               ; preds = %71
    #dbg_value(i32 0, !413, !DIExpression(), !415)
  %87 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 3120, !dbg !503
  %89 = load i32, ptr addrspace(271) %88, align 8, !dbg !504
  %90 = or i32 %89, 1, !dbg !505
  store i32 %90, ptr addrspace(271) %88, align 8, !dbg !506
    #dbg_value(i32 1, !413, !DIExpression(), !415)
  %91 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 3120, !dbg !503
  %93 = load i32, ptr addrspace(271) %92, align 8, !dbg !504
  %94 = or i32 %93, 2, !dbg !507
  store i32 %94, ptr addrspace(271) %92, align 8, !dbg !508
    #dbg_value(i32 2, !413, !DIExpression(), !415)
  %95 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 3120, !dbg !503
  %97 = load i32, ptr addrspace(271) %96, align 8, !dbg !504
  %98 = or i32 %97, 4, !dbg !509
  store i32 %98, ptr addrspace(271) %96, align 8, !dbg !510
    #dbg_value(i32 3, !413, !DIExpression(), !415)
  %99 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 3120, !dbg !503
  %101 = load i32, ptr addrspace(271) %100, align 8, !dbg !504
  %102 = or i32 %101, 8, !dbg !511
  store i32 %102, ptr addrspace(271) %100, align 8, !dbg !512
    #dbg_value(i32 4, !413, !DIExpression(), !415)
  %103 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 3120, !dbg !503
  %105 = load i32, ptr addrspace(271) %104, align 8, !dbg !504
  %106 = or i32 %105, 16, !dbg !513
  store i32 %106, ptr addrspace(271) %104, align 8, !dbg !514
    #dbg_value(i32 5, !413, !DIExpression(), !415)
  %107 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 3120, !dbg !503
  %109 = load i32, ptr addrspace(271) %108, align 8, !dbg !504
  %110 = or i32 %109, 32, !dbg !515
  store i32 %110, ptr addrspace(271) %108, align 8, !dbg !516
    #dbg_value(i32 6, !413, !DIExpression(), !415)
  %111 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 3120, !dbg !503
  %113 = load i32, ptr addrspace(271) %112, align 8, !dbg !504
  %114 = or i32 %113, 64, !dbg !517
  store i32 %114, ptr addrspace(271) %112, align 8, !dbg !518
    #dbg_value(i32 7, !413, !DIExpression(), !415)
  %115 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 3120, !dbg !503
  %117 = load i32, ptr addrspace(271) %116, align 8, !dbg !504
  %118 = or i32 %117, 128, !dbg !519
  store i32 %118, ptr addrspace(271) %116, align 8, !dbg !520
    #dbg_value(i32 8, !413, !DIExpression(), !415)
  %119 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 3120, !dbg !503
  %121 = load i32, ptr addrspace(271) %120, align 8, !dbg !504
  %122 = or i32 %121, 256, !dbg !521
  store i32 %122, ptr addrspace(271) %120, align 8, !dbg !522
    #dbg_value(i32 9, !413, !DIExpression(), !415)
  %123 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 3120, !dbg !503
  %125 = load i32, ptr addrspace(271) %124, align 8, !dbg !504
  %126 = or i32 %125, 512, !dbg !523
  store i32 %126, ptr addrspace(271) %124, align 8, !dbg !524
    #dbg_value(i32 10, !413, !DIExpression(), !415)
  %127 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 3120, !dbg !503
  %129 = load i32, ptr addrspace(271) %128, align 8, !dbg !504
  %130 = or i32 %129, 1024, !dbg !525
  store i32 %130, ptr addrspace(271) %128, align 8, !dbg !526
    #dbg_value(i32 11, !413, !DIExpression(), !415)
  %131 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 3120, !dbg !503
  %133 = load i32, ptr addrspace(271) %132, align 8, !dbg !504
  %134 = or i32 %133, 2048, !dbg !527
  store i32 %134, ptr addrspace(271) %132, align 8, !dbg !528
    #dbg_value(i32 12, !413, !DIExpression(), !415)
  %135 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 3120, !dbg !503
  %137 = load i32, ptr addrspace(271) %136, align 8, !dbg !504
  %138 = or i32 %137, 4096, !dbg !529
  store i32 %138, ptr addrspace(271) %136, align 8, !dbg !530
    #dbg_value(i32 13, !413, !DIExpression(), !415)
  %139 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 3120, !dbg !503
  %141 = load i32, ptr addrspace(271) %140, align 8, !dbg !504
  %142 = or i32 %141, 8192, !dbg !531
  store i32 %142, ptr addrspace(271) %140, align 8, !dbg !532
    #dbg_value(i32 14, !413, !DIExpression(), !415)
  %143 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 3120, !dbg !503
  %145 = load i32, ptr addrspace(271) %144, align 8, !dbg !504
  %146 = or i32 %145, 16384, !dbg !533
  store i32 %146, ptr addrspace(271) %144, align 8, !dbg !534
    #dbg_value(i32 15, !413, !DIExpression(), !415)
  %147 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 3120, !dbg !503
  %149 = load i32, ptr addrspace(271) %148, align 8, !dbg !504
  %150 = or i32 %149, 32768, !dbg !535
  store i32 %150, ptr addrspace(271) %148, align 8, !dbg !536
    #dbg_value(i32 16, !413, !DIExpression(), !415)
  %151 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 3120, !dbg !503
  %153 = load i32, ptr addrspace(271) %152, align 8, !dbg !504
  %154 = or i32 %153, 65536, !dbg !537
  store i32 %154, ptr addrspace(271) %152, align 8, !dbg !538
    #dbg_value(i32 17, !413, !DIExpression(), !415)
  %155 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 3120, !dbg !503
  %157 = load i32, ptr addrspace(271) %156, align 8, !dbg !504
  %158 = or i32 %157, 131072, !dbg !539
  store i32 %158, ptr addrspace(271) %156, align 8, !dbg !540
    #dbg_value(i32 18, !413, !DIExpression(), !415)
  %159 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 3120, !dbg !503
  %161 = load i32, ptr addrspace(271) %160, align 8, !dbg !504
  %162 = or i32 %161, 262144, !dbg !541
  store i32 %162, ptr addrspace(271) %160, align 8, !dbg !542
    #dbg_value(i32 19, !413, !DIExpression(), !415)
  %163 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !500
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 3120, !dbg !503
  %165 = load i32, ptr addrspace(271) %164, align 8, !dbg !504
  %166 = or i32 %165, 524288, !dbg !543
  store i32 %166, ptr addrspace(271) %164, align 8, !dbg !544
    #dbg_value(i32 20, !413, !DIExpression(), !415)
  %167 = and i32 %6, -4, !dbg !545
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %167, !dbg !546
  br label %169, !dbg !547

169:                                              ; preds = %86, %190
  %170 = phi i32 [ %191, %190 ], [ 0, %86 ]
    #dbg_value(i32 %170, !413, !DIExpression(), !415)
  %171 = getelementptr inbounds nuw %struct.ItemInfo, ptr addrspace(271) %168, i32 %170, !dbg !548
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 20, !dbg !552
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !552
  %174 = and i32 %173, 2, !dbg !553
  %175 = icmp eq i32 %174, 0, !dbg !554
  br i1 %175, label %190, label %176, !dbg !555

176:                                              ; preds = %169
    #dbg_value(i32 %170, !556, !DIExpression(), !561)
  %177 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !564
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 11976, !dbg !566
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 %170, !dbg !564
  %180 = load i8, ptr addrspace(271) %179, align 1, !dbg !564
  %181 = and i8 %180, 1, !dbg !567
  %182 = icmp eq i8 %181, 0, !dbg !568
  br i1 %182, label %183, label %190, !dbg !569

183:                                              ; preds = %176
  %184 = or disjoint i8 %180, 1, !dbg !570
  store i8 %184, ptr addrspace(271) %179, align 1, !dbg !572
  %185 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !573
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 11976, !dbg !574
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 %170, !dbg !573
  %188 = load i8, ptr addrspace(271) %187, align 1, !dbg !575
  %189 = or i8 %188, 2, !dbg !576
  store i8 %189, ptr addrspace(271) %187, align 1, !dbg !577
  br label %190, !dbg !578

190:                                              ; preds = %183, %176, %169
  %191 = add nuw nsw i32 %170, 1, !dbg !579
    #dbg_value(i32 %191, !413, !DIExpression(), !415)
  %192 = icmp eq i32 %191, 350, !dbg !580
  br i1 %192, label %193, label %169, !dbg !581, !llvm.loop !582

193:                                              ; preds = %190
    #dbg_value(i64 0, !413, !DIExpression(), !415)
  %194 = getelementptr inbounds nuw i8, ptr %0, i64 11608, !dbg !584
  store i32 -1, ptr %194, align 4, !dbg !587
    #dbg_value(i64 1, !413, !DIExpression(), !415)
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 11636, !dbg !584
  store i32 -1, ptr %195, align 4, !dbg !588
    #dbg_value(i64 2, !413, !DIExpression(), !415)
  %196 = getelementptr inbounds nuw i8, ptr %0, i64 11664, !dbg !584
  store i32 -1, ptr %196, align 4, !dbg !589
    #dbg_value(i64 3, !413, !DIExpression(), !415)
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 11692, !dbg !584
  store i32 -1, ptr %197, align 4, !dbg !590
    #dbg_value(i64 4, !413, !DIExpression(), !415)
  %198 = getelementptr inbounds nuw i8, ptr %0, i64 11720, !dbg !584
  store i32 -1, ptr %198, align 4, !dbg !591
    #dbg_value(i64 5, !413, !DIExpression(), !415)
  %199 = getelementptr inbounds nuw i8, ptr %0, i64 11748, !dbg !584
  store i32 -1, ptr %199, align 4, !dbg !592
    #dbg_value(i64 6, !413, !DIExpression(), !415)
  %200 = getelementptr inbounds nuw i8, ptr %0, i64 11776, !dbg !584
  store i32 -1, ptr %200, align 4, !dbg !593
    #dbg_value(i64 7, !413, !DIExpression(), !415)
  %201 = getelementptr inbounds nuw i8, ptr %0, i64 11804, !dbg !584
  store i32 -1, ptr %201, align 4, !dbg !594
    #dbg_value(i64 8, !413, !DIExpression(), !415)
  %202 = getelementptr inbounds nuw i8, ptr %0, i64 11832, !dbg !584
  store i32 -1, ptr %202, align 4, !dbg !595
    #dbg_value(i64 9, !413, !DIExpression(), !415)
  %203 = getelementptr inbounds nuw i8, ptr %0, i64 11860, !dbg !584
  store i32 -1, ptr %203, align 4, !dbg !596
    #dbg_value(i64 10, !413, !DIExpression(), !415)
  %204 = getelementptr inbounds nuw i8, ptr %0, i64 11888, !dbg !584
  store i32 -1, ptr %204, align 4, !dbg !597
    #dbg_value(i64 11, !413, !DIExpression(), !415)
  %205 = getelementptr inbounds nuw i8, ptr %0, i64 11916, !dbg !584
  store i32 -1, ptr %205, align 4, !dbg !598
    #dbg_value(i64 12, !413, !DIExpression(), !415)
  %206 = getelementptr inbounds nuw i8, ptr %0, i64 11944, !dbg !584
  store i32 -1, ptr %206, align 4, !dbg !599
    #dbg_value(i64 13, !413, !DIExpression(), !415)
  %207 = getelementptr inbounds nuw i8, ptr %0, i64 11972, !dbg !584
  store i32 -1, ptr %207, align 4, !dbg !600
    #dbg_value(i64 14, !413, !DIExpression(), !415)
  %208 = getelementptr inbounds nuw i8, ptr %0, i64 524, !dbg !601
  store i32 5, ptr %208, align 4, !dbg !602
  %209 = getelementptr inbounds nuw i8, ptr %0, i64 1916, !dbg !603
  store i32 99, ptr %209, align 4, !dbg !604
    #dbg_value(i32 0, !413, !DIExpression(), !415)
  %210 = getelementptr inbounds nuw i8, ptr %0, i64 5644
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 5708
    #dbg_value(i64 0, !413, !DIExpression(), !415)
  store i32 2, ptr %210, align 4, !dbg !605
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 5648, !dbg !608
  store i32 1, ptr %212, align 4, !dbg !609
  %213 = getelementptr inbounds nuw i8, ptr %0, i64 5652, !dbg !610
  store i32 0, ptr %213, align 4, !dbg !611
  %214 = getelementptr inbounds nuw i8, ptr %0, i64 5656, !dbg !612
  store i32 3, ptr %214, align 4, !dbg !613
  %215 = getelementptr inbounds nuw i8, ptr %0, i64 5660, !dbg !614
  store i32 4, ptr %215, align 4, !dbg !615
  %216 = getelementptr inbounds nuw i8, ptr %0, i64 5664, !dbg !616
  store i32 5, ptr %216, align 4, !dbg !617
  %217 = getelementptr inbounds nuw i8, ptr %0, i64 5668, !dbg !618
  store i32 6, ptr %217, align 4, !dbg !619
  %218 = getelementptr inbounds nuw i8, ptr %0, i64 5672, !dbg !620
  store i32 7, ptr %218, align 4, !dbg !621
  store i32 2, ptr %211, align 4, !dbg !622
  %219 = getelementptr inbounds nuw i8, ptr %0, i64 5712, !dbg !623
  store i32 1, ptr %219, align 4, !dbg !624
  %220 = getelementptr inbounds nuw i8, ptr %0, i64 5716, !dbg !625
  store i32 0, ptr %220, align 4, !dbg !626
  %221 = getelementptr inbounds nuw i8, ptr %0, i64 5720, !dbg !627
  store i32 3, ptr %221, align 4, !dbg !628
  %222 = getelementptr inbounds nuw i8, ptr %0, i64 5724, !dbg !629
  store i32 4, ptr %222, align 4, !dbg !630
  %223 = getelementptr inbounds nuw i8, ptr %0, i64 5728, !dbg !631
  store i32 5, ptr %223, align 4, !dbg !632
  %224 = getelementptr inbounds nuw i8, ptr %0, i64 5732, !dbg !633
  store i32 6, ptr %224, align 4, !dbg !634
  %225 = getelementptr inbounds nuw i8, ptr %0, i64 5736, !dbg !635
  store i32 7, ptr %225, align 4, !dbg !636
    #dbg_value(i64 1, !413, !DIExpression(), !415)
  %226 = getelementptr inbounds nuw i8, ptr %0, i64 5676, !dbg !637
  store i32 2, ptr %226, align 4, !dbg !638
  %227 = getelementptr inbounds nuw i8, ptr %0, i64 5680, !dbg !608
  store i32 1, ptr %227, align 4, !dbg !639
  %228 = getelementptr inbounds nuw i8, ptr %0, i64 5684, !dbg !610
  store i32 0, ptr %228, align 4, !dbg !640
  %229 = getelementptr inbounds nuw i8, ptr %0, i64 5688, !dbg !612
  store i32 3, ptr %229, align 4, !dbg !641
  %230 = getelementptr inbounds nuw i8, ptr %0, i64 5692, !dbg !614
  store i32 4, ptr %230, align 4, !dbg !642
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 5696, !dbg !616
  store i32 5, ptr %231, align 4, !dbg !643
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 5700, !dbg !618
  store i32 6, ptr %232, align 4, !dbg !644
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 5704, !dbg !620
  store i32 7, ptr %233, align 4, !dbg !645
  %234 = getelementptr inbounds nuw i8, ptr %0, i64 5740, !dbg !646
  store i32 2, ptr %234, align 4, !dbg !647
  %235 = getelementptr inbounds nuw i8, ptr %0, i64 5744, !dbg !623
  store i32 1, ptr %235, align 4, !dbg !648
  %236 = getelementptr inbounds nuw i8, ptr %0, i64 5748, !dbg !625
  store i32 0, ptr %236, align 4, !dbg !649
  %237 = getelementptr inbounds nuw i8, ptr %0, i64 5752, !dbg !627
  store i32 3, ptr %237, align 4, !dbg !650
  %238 = getelementptr inbounds nuw i8, ptr %0, i64 5756, !dbg !629
  store i32 4, ptr %238, align 4, !dbg !651
  %239 = getelementptr inbounds nuw i8, ptr %0, i64 5760, !dbg !631
  store i32 5, ptr %239, align 4, !dbg !652
  %240 = getelementptr inbounds nuw i8, ptr %0, i64 5764, !dbg !633
  store i32 6, ptr %240, align 4, !dbg !653
  %241 = getelementptr inbounds nuw i8, ptr %0, i64 5768, !dbg !635
  store i32 7, ptr %241, align 4, !dbg !654
    #dbg_value(i64 2, !413, !DIExpression(), !415)
  %242 = getelementptr inbounds nuw i8, ptr %0, i64 5640, !dbg !655
  %243 = load i32, ptr %242, align 8, !dbg !656
  %244 = or i32 %243, 7, !dbg !657
  store i32 %244, ptr %242, align 8, !dbg !658
  %245 = getelementptr inbounds nuw i8, ptr %0, i64 5780, !dbg !659
  store i32 0, ptr %245, align 4, !dbg !660
  %246 = getelementptr inbounds nuw i8, ptr %0, i64 5800, !dbg !661
  store i32 9, ptr %246, align 8, !dbg !662
  %247 = getelementptr inbounds nuw i8, ptr %0, i64 5804, !dbg !663
  store i32 9, ptr %247, align 4, !dbg !664
  ret void, !dbg !665
}

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local void @Progress_ClearSession() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !667 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Save_ResetRules() local_unnamed_addr #2 !dbg !435 {
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !671
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 3124, !dbg !672
  store i32 3, ptr addrspace(271) %2, align 4, !dbg !673
  %3 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !674
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3128, !dbg !674
  store i32 2, ptr addrspace(271) %4, align 4, !dbg !675
  %5 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !676
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3132, !dbg !676
  store i32 2, ptr addrspace(271) %6, align 4, !dbg !677
  %7 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !678
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3136, !dbg !678
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !679
  %9 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !680
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3140, !dbg !680
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !681
  %11 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !682
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3144, !dbg !682
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !683
  ret void, !dbg !684
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Save_AddItem(i32 noundef %0) local_unnamed_addr #3 !dbg !557 {
    #dbg_value(i32 %0, !556, !DIExpression(), !685)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !686
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 11976, !dbg !687
  %4 = getelementptr inbounds i8, ptr addrspace(271) %3, i32 %0, !dbg !686
  %5 = load i8, ptr addrspace(271) %4, align 1, !dbg !686
  %6 = and i8 %5, 1, !dbg !688
  %7 = icmp eq i8 %6, 0, !dbg !689
  br i1 %7, label %8, label %15, !dbg !690

8:                                                ; preds = %1
  %9 = or disjoint i8 %5, 1, !dbg !691
  store i8 %9, ptr addrspace(271) %4, align 1, !dbg !692
  %10 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !693
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 11976, !dbg !694
  %12 = getelementptr inbounds i8, ptr addrspace(271) %11, i32 %0, !dbg !693
  %13 = load i8, ptr addrspace(271) %12, align 1, !dbg !695
  %14 = or i8 %13, 2, !dbg !696
  store i8 %14, ptr addrspace(271) %12, align 1, !dbg !697
  br label %15, !dbg !698

15:                                               ; preds = %8, %1
  ret void, !dbg !699
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @Save_Stub266600(ptr noundef readnone captures(none) %0) local_unnamed_addr #4 !dbg !700 {
    #dbg_value(ptr %0, !702, !DIExpression(), !703)
  ret void, !dbg !704
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Save_Init() local_unnamed_addr #0 !dbg !705 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 16384, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !706
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !707
  store ptr addrspace(271) %2, ptr @gSaveData, align 4, !dbg !708
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 16384) #7, !dbg !709
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !710
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !710
  tail call void @Save_SetDefaults(ptr noundef %5) #8, !dbg !711
  ret void, !dbg !712
}

; Function Attrs: noimplicitfloat
declare !dbg !713 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Save_AddMoney(i32 noundef %0) local_unnamed_addr #3 !dbg !717 {
    #dbg_value(i32 %0, !719, !DIExpression(), !721)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !722
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12328, !dbg !723
  %4 = load i32, ptr addrspace(271) %3, align 8, !dbg !723
  %5 = sext i32 %4 to i64, !dbg !724
  %6 = sext i32 %0 to i64, !dbg !725
  %7 = add nsw i64 %5, %6, !dbg !726
    #dbg_value(i64 %7, !720, !DIExpression(), !721)
  %8 = tail call i64 @llvm.smax.i64(i64 %7, i64 0), !dbg !727
  %9 = tail call i64 @llvm.umin.i64(i64 %8, i64 999999999), !dbg !727
  %10 = trunc nuw nsw i64 %9 to i32, !dbg !727
  store i32 %10, ptr addrspace(271) %3, align 8, !dbg !728
  ret void, !dbg !729
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Save_GetMoney() local_unnamed_addr #5 !dbg !730 {
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !733
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !734
  br i1 %2, label %6, label %3, !dbg !735

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12328, !dbg !736
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !736
  br label %6, !dbg !733

6:                                                ; preds = %0, %3
  %7 = phi i32 [ %5, %3 ], [ 0, %0 ], !dbg !737
  ret i32 %7, !dbg !738
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Save_GrantDragonBall(i32 noundef %0) local_unnamed_addr #3 !dbg !739 {
    #dbg_value(i32 %0, !743, !DIExpression(), !745)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !746
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !748
  %4 = add i32 %0, -8, !dbg !749
  %5 = icmp ult i32 %4, -7, !dbg !749
  %6 = or i1 %5, %3, !dbg !749
  br i1 %6, label %16, label %7, !dbg !749

7:                                                ; preds = %1
  %8 = add nsw i32 %0, -1, !dbg !750
  %9 = shl nuw nsw i32 1, %8, !dbg !751
    #dbg_value(i32 %9, !744, !DIExpression(), !745)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !752
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !752
  %12 = and i32 %11, %9, !dbg !754
  %13 = icmp eq i32 %12, 0, !dbg !755
  br i1 %13, label %14, label %16, !dbg !756

14:                                               ; preds = %7
  %15 = or i32 %11, %9, !dbg !757
  store i32 %15, ptr addrspace(271) %10, align 8, !dbg !758
  br label %16, !dbg !759

16:                                               ; preds = %7, %1, %14
  %17 = phi i32 [ 1, %14 ], [ 0, %1 ], [ 0, %7 ], !dbg !745
  ret i32 %17, !dbg !760
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @Save_GetStoryBits() local_unnamed_addr #5 !dbg !761 {
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !762
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !763
  br i1 %2, label %7, label %3, !dbg !764

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !765
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !766
  %6 = lshr i32 %5, 24, !dbg !767
  br label %7, !dbg !762

7:                                                ; preds = %0, %3
  %8 = phi i32 [ %6, %3 ], [ 0, %0 ], !dbg !768
  ret i32 %8, !dbg !769
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Save_OrStoryBits(i32 noundef %0) local_unnamed_addr #3 !dbg !770 {
    #dbg_value(i32 %0, !772, !DIExpression(), !773)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !774
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !776
  br i1 %3, label %9, label %4, !dbg !777

4:                                                ; preds = %1
  %5 = shl i32 %0, 24, !dbg !778
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !780
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !781
  %8 = or i32 %7, %5, !dbg !782
  store i32 %8, ptr addrspace(271) %6, align 8, !dbg !783
  br label %9, !dbg !784

9:                                                ; preds = %4, %1
  ret void, !dbg !785
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @Save_GetStoryBitsGroup(i32 noundef %0) local_unnamed_addr #5 !dbg !786 {
    #dbg_value(i32 %0, !788, !DIExpression(), !789)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !790
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !791
  %4 = icmp ult i32 %0, 9, !dbg !792
  %5 = and i1 %4, %3, !dbg !792
  br i1 %5, label %6, label %11, !dbg !792

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !793
  %8 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %7, i32 %0, !dbg !794
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !795
  %10 = lshr i32 %9, 24, !dbg !796
  br label %11, !dbg !790

11:                                               ; preds = %1, %6
  %12 = phi i32 [ %10, %6 ], [ 0, %1 ], !dbg !797
  ret i32 %12, !dbg !798
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Save_OrStoryBitsGroup(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !799 {
    #dbg_value(i32 %0, !803, !DIExpression(), !805)
    #dbg_value(i32 %1, !804, !DIExpression(), !805)
  %3 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !806
  %4 = icmp ne ptr addrspace(271) %3, null, !dbg !808
  %5 = icmp ult i32 %0, 9, !dbg !809
  %6 = and i1 %5, %4, !dbg !809
  br i1 %6, label %7, label %13, !dbg !809

7:                                                ; preds = %2
  %8 = shl i32 %1, 24, !dbg !810
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !812
  %10 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %9, i32 %0, !dbg !813
  %11 = load i32, ptr addrspace(271) %10, align 8, !dbg !814
  %12 = or i32 %11, %8, !dbg !815
  store i32 %12, ptr addrspace(271) %10, align 8, !dbg !816
  br label %13, !dbg !817

13:                                               ; preds = %7, %2
  ret void, !dbg !818
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 4) i32 @Save_GetStoryRank(i32 noundef %0) local_unnamed_addr #5 !dbg !819 {
    #dbg_value(i32 %0, !821, !DIExpression(), !822)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !823
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !825
  %4 = icmp ugt i32 %0, 71, !dbg !826
  %5 = or i1 %4, %3, !dbg !826
  br i1 %5, label %16, label %6, !dbg !826

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !827
  %8 = lshr i32 %0, 3, !dbg !828
  %9 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %7, i32 %8, !dbg !829
  %10 = load i32, ptr addrspace(271) %9, align 8, !dbg !830
  %11 = shl nuw nsw i32 %0, 1, !dbg !831
  %12 = and i32 %11, 14, !dbg !831
  %13 = add nuw nsw i32 %12, 8, !dbg !832
  %14 = lshr i32 %10, %13, !dbg !833
  %15 = and i32 %14, 3, !dbg !834
  br label %16, !dbg !835

16:                                               ; preds = %1, %6
  %17 = phi i32 [ %15, %6 ], [ 0, %1 ], !dbg !822
  ret i32 %17, !dbg !836
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Save_ClearStoryRank(i32 noundef %0) local_unnamed_addr #3 !dbg !837 {
    #dbg_value(i32 %0, !839, !DIExpression(), !840)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !841
  %3 = icmp ne ptr addrspace(271) %2, null, !dbg !843
  %4 = icmp ult i32 %0, 72, !dbg !844
  %5 = and i1 %4, %3, !dbg !844
  br i1 %5, label %6, label %16, !dbg !844

6:                                                ; preds = %1
  %7 = shl nuw nsw i32 %0, 1, !dbg !845
  %8 = and i32 %7, 14, !dbg !845
  %9 = shl nuw nsw i32 768, %8, !dbg !846
  %10 = xor i32 %9, -1, !dbg !847
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !848
  %12 = lshr i32 %0, 3, !dbg !849
  %13 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %11, i32 %12, !dbg !850
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !851
  %15 = and i32 %14, %10, !dbg !852
  store i32 %15, ptr addrspace(271) %13, align 8, !dbg !853
  br label %16, !dbg !850

16:                                               ; preds = %6, %1
  ret void, !dbg !854
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Save_RaiseStoryRank(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !855 {
    #dbg_value(i32 %0, !857, !DIExpression(), !862)
    #dbg_value(i32 %1, !858, !DIExpression(), !862)
  %3 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !863
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !865
  %5 = icmp ugt i32 %0, 71, !dbg !866
  %6 = or i1 %5, %4, !dbg !866
  %7 = add i32 %1, -4, !dbg !866
  %8 = icmp ult i32 %7, -3, !dbg !866
  %9 = or i1 %8, %6, !dbg !866
  br i1 %9, label %27, label %10, !dbg !866

10:                                               ; preds = %2
    #dbg_value(i32 %0, !821, !DIExpression(), !867)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !870
  %12 = lshr i32 %0, 3, !dbg !871
  %13 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %11, i32 %12, !dbg !872
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !873
  %15 = shl nuw nsw i32 %0, 1, !dbg !874
  %16 = and i32 %15, 14, !dbg !874
  %17 = add nuw nsw i32 %16, 8, !dbg !875
  %18 = lshr i32 %14, %17, !dbg !876
  %19 = and i32 %18, 3, !dbg !877
  %20 = icmp samesign ugt i32 %1, %19, !dbg !878
  br i1 %20, label %21, label %27, !dbg !879

21:                                               ; preds = %10
    #dbg_value(i32 %17, !859, !DIExpression(), !862)
    #dbg_value(i32 %14, !860, !DIExpression(), !862)
  %22 = shl nuw nsw i32 768, %16, !dbg !880
    #dbg_value(i32 %22, !861, !DIExpression(), !862)
  %23 = xor i32 %22, -1, !dbg !881
  %24 = and i32 %14, %23, !dbg !882
  %25 = shl nuw nsw i32 %1, %17, !dbg !883
  %26 = or i32 %24, %25, !dbg !884
  store i32 %26, ptr addrspace(271) %13, align 8, !dbg !885
  br label %27, !dbg !886

27:                                               ; preds = %10, %2, %21
  ret void, !dbg !887
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #6

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!34, !35, !36, !37, !38, !39, !40}
!llvm.ident = !{!41}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/save.c", directory: "/src")
!2 = !{!3, !22, !23, !32, !16, !29}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "ItemInfo", file: !5, line: 137, baseType: !6)
!5 = !DIFile(filename: "include/sys/save.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ItemInfo", file: !5, line: 133, size: 320, elements: !7)
!7 = !{!8, !15, !18}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 134, baseType: !9, size: 160)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 160, elements: !13)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !{!14}
!14 = !DISubrange(count: 20)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !6, file: !5, line: 135, baseType: !16, size: 32, offset: 160)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !17)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !6, file: !5, line: 136, baseType: !19, size: 128, offset: 192)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 16)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "ItemFile", file: !5, line: 131, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ItemFile", file: !5, line: 127, size: 96, elements: !26)
!26 = !{!27, !28, !31}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !25, file: !5, line: 128, baseType: !16, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "charaOffset", scope: !25, file: !5, line: 129, baseType: !29, size: 32, offset: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !30)
!30 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "itemOffset", scope: !25, file: !5, line: 130, baseType: !29, size: 32, offset: 64)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !11, line: 19, baseType: !33)
!33 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!34 = !{i32 7, !"Dwarf Version", i32 4}
!35 = !{i32 2, !"Debug Info Version", i32 3}
!36 = !{i32 1, !"wchar_size", i32 2}
!37 = !{i32 8, !"PIC Level", i32 2}
!38 = !{i32 7, !"uwtable", i32 2}
!39 = !{i32 1, !"MaxTLSAlign", i32 65536}
!40 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!41 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!42 = distinct !DISubprogram(name: "Save_UnlockAll", scope: !43, file: !43, line: 12, type: !44, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !171, keyInstructions: true)
!43 = !DIFile(filename: "src/sys/save.c", directory: "/src")
!44 = !DISubroutineType(types: !45)
!45 = !{null, !46}
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveData", file: !5, line: 124, baseType: !48)
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveData", file: !5, line: 80, size: 131072, elements: !49)
!49 = !{!50, !51, !52, !53, !54, !66, !70, !71, !72, !76, !77, !81, !82, !83, !84, !88, !92, !93, !94, !98, !102, !103, !104, !108, !109, !113, !114, !119, !120, !123, !124, !125, !126, !127, !128, !129, !130, !134, !149, !160, !164, !166, !167}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !48, file: !5, line: 81, baseType: !16, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !48, file: !5, line: 82, baseType: !16, size: 32, offset: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unlockFlags", scope: !48, file: !5, line: 83, baseType: !16, size: 32, offset: 64)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !48, file: !5, line: 84, baseType: !16, size: 32, offset: 96)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !48, file: !5, line: 85, baseType: !55, size: 1152, offset: 128)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 1152, elements: !64)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveSlot", file: !5, line: 62, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveSlot", file: !5, line: 59, size: 128, elements: !58)
!58 = !{!59, !60}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !57, file: !5, line: 60, baseType: !16, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !57, file: !5, line: 61, baseType: !61, size: 96, offset: 32)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 96, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 3)
!64 = !{!65}
!65 = !DISubrange(count: 9)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !48, file: !5, line: 86, baseType: !67, size: 2880, offset: 1280)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 2880, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 360)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk208", scope: !48, file: !5, line: 87, baseType: !16, size: 32, offset: 4160)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !48, file: !5, line: 88, baseType: !16, size: 32, offset: 4192)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk210", scope: !48, file: !5, line: 89, baseType: !73, size: 11104, offset: 4224)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 11104, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 1388)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk77C", scope: !48, file: !5, line: 90, baseType: !16, size: 32, offset: 15328)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk780", scope: !48, file: !5, line: 91, baseType: !78, size: 5184, offset: 15360)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 5184, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 648)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unkA08", scope: !48, file: !5, line: 92, baseType: !16, size: 32, offset: 20544)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0C", scope: !48, file: !5, line: 93, baseType: !16, size: 32, offset: 20576)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unkA10", scope: !48, file: !5, line: 94, baseType: !16, size: 32, offset: 20608)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unkA14", scope: !48, file: !5, line: 95, baseType: !85, size: 4064, offset: 20640)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 4064, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 508)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !48, file: !5, line: 96, baseType: !89, size: 192, offset: 24704)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 192, elements: !62)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !91)
!91 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "stageBits", scope: !48, file: !5, line: 97, baseType: !90, size: 64, offset: 24896)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "bgmBits", scope: !48, file: !5, line: 98, baseType: !29, size: 32, offset: 24960)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !48, file: !5, line: 99, baseType: !95, size: 192, offset: 24992)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 192, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 6)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unkC4C", scope: !48, file: !5, line: 100, baseType: !99, size: 7648, offset: 25184)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 7648, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 956)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk1008", scope: !48, file: !5, line: 101, baseType: !16, size: 32, offset: 32832)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk100C", scope: !48, file: !5, line: 102, baseType: !16, size: 32, offset: 32864)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unk1010", scope: !48, file: !5, line: 103, baseType: !105, size: 4032, offset: 32896)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 4032, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 504)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk1208", scope: !48, file: !5, line: 104, baseType: !16, size: 32, offset: 36928)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unk120C", scope: !48, file: !5, line: 105, baseType: !110, size: 8160, offset: 36960)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 8160, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 1020)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !48, file: !5, line: 106, baseType: !16, size: 32, offset: 45120)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !48, file: !5, line: 107, baseType: !115, size: 512, offset: 45152)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 512, elements: !116)
!116 = !{!117, !118}
!117 = !DISubrange(count: 2)
!118 = !DISubrange(count: 8)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "keyEdit", scope: !48, file: !5, line: 108, baseType: !115, size: 512, offset: 45664)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk168C", scope: !48, file: !5, line: 109, baseType: !121, size: 64, offset: 46176)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 64, elements: !122)
!122 = !{!117}
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unk1694", scope: !48, file: !5, line: 110, baseType: !16, size: 32, offset: 46240)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk1698", scope: !48, file: !5, line: 111, baseType: !16, size: 32, offset: 46272)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "screenX", scope: !48, file: !5, line: 112, baseType: !16, size: 32, offset: 46304)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "screenY", scope: !48, file: !5, line: 113, baseType: !16, size: 32, offset: 46336)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "soundMode", scope: !48, file: !5, line: 114, baseType: !16, size: 32, offset: 46368)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "bgmVolume", scope: !48, file: !5, line: 115, baseType: !16, size: 32, offset: 46400)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "seVolume", scope: !48, file: !5, line: 116, baseType: !16, size: 32, offset: 46432)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk16B0", scope: !48, file: !5, line: 117, baseType: !131, size: 2752, offset: 46464)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 2752, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 344)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "custom", scope: !48, file: !5, line: 118, baseType: !135, size: 43456, offset: 49216)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !136, size: 43456, elements: !147)
!136 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveCustom", file: !5, line: 70, baseType: !137)
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveCustom", file: !5, line: 65, size: 448, elements: !138)
!138 = !{!139, !144, !145, !146}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !137, file: !5, line: 66, baseType: !140, size: 384)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !141, size: 384, elements: !143)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !11, line: 16, baseType: !142)
!142 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!143 = !{!63, !118}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !137, file: !5, line: 67, baseType: !16, size: 32, offset: 384)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !137, file: !5, line: 68, baseType: !141, size: 16, offset: 416)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unk36", scope: !137, file: !5, line: 69, baseType: !141, size: 16, offset: 432)
!147 = !{!148}
!148 = !DISubrange(count: 97)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !48, file: !5, line: 119, baseType: !150, size: 3136, offset: 92672)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !151, size: 3136, elements: !158)
!151 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveRec", file: !5, line: 78, baseType: !152)
!152 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveRec", file: !5, line: 73, size: 224, elements: !153)
!153 = !{!154, !155, !156, !157}
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !152, file: !5, line: 74, baseType: !9, size: 160)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !152, file: !5, line: 75, baseType: !141, size: 16, offset: 160)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !152, file: !5, line: 76, baseType: !141, size: 16, offset: 176)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !152, file: !5, line: 77, baseType: !16, size: 32, offset: 192)
!158 = !{!159}
!159 = !DISubrange(count: 14)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !48, file: !5, line: 120, baseType: !161, size: 2800, offset: 95808)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 2800, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 350)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "unk3026", scope: !48, file: !5, line: 121, baseType: !165, size: 16, offset: 98608)
!165 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 16, elements: !122)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !48, file: !5, line: 122, baseType: !16, size: 32, offset: 98624)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk302C", scope: !48, file: !5, line: 123, baseType: !168, size: 32416, offset: 98656)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 32416, elements: !169)
!169 = !{!170}
!170 = !DISubrange(count: 4052)
!171 = !{!172, !173, !175, !176}
!172 = !DILocalVariable(name: "opt", arg: 1, scope: !42, file: !43, line: 12, type: !46)
!173 = !DILocalVariable(name: "slot", scope: !42, file: !43, line: 13, type: !174)
!174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!175 = !DILocalVariable(name: "i", scope: !42, file: !43, line: 14, type: !16)
!176 = !DILocalVariable(name: "v", scope: !42, file: !43, line: 15, type: !177)
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!178 = !DILocation(line: 0, scope: !42)
!179 = !DILocation(line: 18, column: 27, scope: !180, atomGroup: 5, atomRank: 1)
!180 = distinct !DILexicalBlock(scope: !181, file: !43, line: 17, column: 29)
!181 = distinct !DILexicalBlock(scope: !42, file: !43, line: 17, column: 5)
!182 = !DILocation(line: 18, column: 9, scope: !180)
!183 = !DILocation(line: 18, column: 27, scope: !180, atomGroup: 87, atomRank: 1)
!184 = !DILocation(line: 18, column: 27, scope: !180, atomGroup: 91, atomRank: 1)
!185 = !DILocation(line: 20, column: 5, scope: !42)
!186 = !DILocation(line: 21, column: 64, scope: !187)
!187 = distinct !DILexicalBlock(scope: !188, file: !43, line: 20, column: 31)
!188 = distinct !DILexicalBlock(scope: !42, file: !43, line: 20, column: 5)
!189 = !DILocation(line: 21, column: 56, scope: !187)
!190 = !DILocation(line: 21, column: 13, scope: !187)
!191 = !DILocation(line: 21, column: 25, scope: !187)
!192 = !DILocation(line: 21, column: 41, scope: !187)
!193 = !DILocation(line: 21, column: 10, scope: !187)
!194 = !DILocation(line: 21, column: 48, scope: !187)
!195 = !DILocation(line: 21, column: 48, scope: !187, atomGroup: 11, atomRank: 2)
!196 = !DILocation(line: 21, column: 48, scope: !187, atomGroup: 11, atomRank: 1)
!197 = !DILocation(line: 20, column: 19, scope: !188, atomGroup: 9, atomRank: 1)
!198 = !DILocation(line: 20, column: 5, scope: !42, atomGroup: 10, atomRank: 1)
!199 = distinct !{!199, !185, !200}
!200 = !DILocation(line: 22, column: 5, scope: !42)
!201 = !DILocation(line: 21, column: 48, scope: !187, atomGroup: 431, atomRank: 2)
!202 = !DILocation(line: 21, column: 48, scope: !187, atomGroup: 431, atomRank: 1)
!203 = !DILocation(line: 20, column: 27, scope: !188, atomGroup: 432, atomRank: 2)
!204 = !DILocation(line: 20, column: 5, scope: !42, atomGroup: 434, atomRank: 1)
!205 = !DILocation(line: 23, column: 5, scope: !42)
!206 = !DILocation(line: 23, column: 16, scope: !42)
!207 = !DILocation(line: 23, column: 26, scope: !42, atomGroup: 14, atomRank: 1)
!208 = !DILocation(line: 24, column: 5, scope: !42, atomGroup: 77, atomRank: 1)
!209 = !DILocation(line: 25, column: 37, scope: !210)
!210 = distinct !DILexicalBlock(scope: !211, file: !43, line: 24, column: 30)
!211 = distinct !DILexicalBlock(scope: !42, file: !43, line: 24, column: 5)
!212 = !DILocation(line: 25, column: 9, scope: !210)
!213 = !DILocation(line: 25, column: 20, scope: !210)
!214 = !DILocation(line: 25, column: 30, scope: !210)
!215 = !DILocation(line: 25, column: 30, scope: !210, atomGroup: 18, atomRank: 2)
!216 = !DILocation(line: 25, column: 30, scope: !210, atomGroup: 18, atomRank: 1)
!217 = !DILocation(line: 25, column: 30, scope: !210, atomGroup: 435, atomRank: 2)
!218 = !DILocation(line: 25, column: 30, scope: !210, atomGroup: 435, atomRank: 1)
!219 = !DILocation(line: 25, column: 30, scope: !210, atomGroup: 439, atomRank: 2)
!220 = !DILocation(line: 25, column: 30, scope: !210, atomGroup: 439, atomRank: 1)
!221 = !DILocation(line: 24, column: 19, scope: !211, atomGroup: 441, atomRank: 1)
!222 = !DILocation(line: 24, column: 5, scope: !42, atomGroup: 442, atomRank: 1)
!223 = distinct !{!223, !224, !225}
!224 = !DILocation(line: 24, column: 5, scope: !42)
!225 = !DILocation(line: 26, column: 5, scope: !42)
!226 = !DILocation(line: 25, column: 30, scope: !210, atomGroup: 443, atomRank: 2)
!227 = !DILocation(line: 25, column: 30, scope: !210, atomGroup: 443, atomRank: 1)
!228 = !DILocation(line: 24, column: 26, scope: !211, atomGroup: 444, atomRank: 2)
!229 = !DILocation(line: 24, column: 5, scope: !42, atomGroup: 446, atomRank: 1)
!230 = !DILocation(line: 31, column: 9, scope: !231)
!231 = distinct !DILexicalBlock(scope: !232, file: !43, line: 27, column: 30)
!232 = distinct !DILexicalBlock(scope: !42, file: !43, line: 27, column: 5)
!233 = !DILocation(line: 31, column: 20, scope: !231)
!234 = !DILocation(line: 31, column: 28, scope: !231)
!235 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 26, atomRank: 2)
!236 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 26, atomRank: 1)
!237 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 95, atomRank: 2)
!238 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 95, atomRank: 1)
!239 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 98, atomRank: 2)
!240 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 98, atomRank: 1)
!241 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 101, atomRank: 2)
!242 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 101, atomRank: 1)
!243 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 104, atomRank: 2)
!244 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 104, atomRank: 1)
!245 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 107, atomRank: 2)
!246 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 107, atomRank: 1)
!247 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 110, atomRank: 2)
!248 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 110, atomRank: 1)
!249 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 113, atomRank: 2)
!250 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 113, atomRank: 1)
!251 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 116, atomRank: 2)
!252 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 116, atomRank: 1)
!253 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 119, atomRank: 2)
!254 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 119, atomRank: 1)
!255 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 122, atomRank: 2)
!256 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 122, atomRank: 1)
!257 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 125, atomRank: 2)
!258 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 125, atomRank: 1)
!259 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 128, atomRank: 2)
!260 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 128, atomRank: 1)
!261 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 131, atomRank: 2)
!262 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 131, atomRank: 1)
!263 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 134, atomRank: 2)
!264 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 134, atomRank: 1)
!265 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 137, atomRank: 2)
!266 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 137, atomRank: 1)
!267 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 140, atomRank: 2)
!268 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 140, atomRank: 1)
!269 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 143, atomRank: 2)
!270 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 143, atomRank: 1)
!271 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 146, atomRank: 2)
!272 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 146, atomRank: 1)
!273 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 149, atomRank: 2)
!274 = !DILocation(line: 31, column: 28, scope: !231, atomGroup: 149, atomRank: 1)
!275 = !DILocation(line: 34, column: 9, scope: !276)
!276 = distinct !DILexicalBlock(scope: !277, file: !43, line: 33, column: 29)
!277 = distinct !DILexicalBlock(scope: !42, file: !43, line: 33, column: 5)
!278 = !DILocation(line: 34, column: 20, scope: !276)
!279 = !DILocation(line: 34, column: 32, scope: !276)
!280 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 32, atomRank: 2)
!281 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 32, atomRank: 1)
!282 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 152, atomRank: 2)
!283 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 152, atomRank: 1)
!284 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 156, atomRank: 2)
!285 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 156, atomRank: 1)
!286 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 160, atomRank: 2)
!287 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 160, atomRank: 1)
!288 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 164, atomRank: 2)
!289 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 164, atomRank: 1)
!290 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 168, atomRank: 2)
!291 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 168, atomRank: 1)
!292 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 172, atomRank: 2)
!293 = !DILocation(line: 34, column: 32, scope: !276, atomGroup: 172, atomRank: 1)
!294 = !DILocation(line: 36, column: 5, scope: !42, atomGroup: 82, atomRank: 1)
!295 = !DILocation(line: 37, column: 9, scope: !296)
!296 = distinct !DILexicalBlock(scope: !297, file: !43, line: 36, column: 31)
!297 = distinct !DILexicalBlock(scope: !42, file: !43, line: 36, column: 5)
!298 = !DILocation(line: 37, column: 22, scope: !296)
!299 = !DILocation(line: 37, column: 22, scope: !296, atomGroup: 38, atomRank: 3)
!300 = !DILocation(line: 37, column: 22, scope: !296, atomGroup: 38, atomRank: 1)
!301 = !DILocation(line: 38, column: 13, scope: !302)
!302 = distinct !DILexicalBlock(scope: !296, file: !43, line: 38, column: 13)
!303 = !DILocation(line: 38, column: 29, scope: !302)
!304 = !DILocation(line: 38, column: 29, scope: !302, atomGroup: 39, atomRank: 2)
!305 = !DILocation(line: 38, column: 29, scope: !302, atomGroup: 39, atomRank: 1)
!306 = !DILocation(line: 39, column: 26, scope: !307)
!307 = distinct !DILexicalBlock(scope: !302, file: !43, line: 38, column: 34)
!308 = !DILocation(line: 39, column: 26, scope: !307, atomGroup: 40, atomRank: 3)
!309 = !DILocation(line: 39, column: 26, scope: !307, atomGroup: 40, atomRank: 1)
!310 = !DILocation(line: 40, column: 9, scope: !307)
!311 = !DILocation(line: 36, column: 27, scope: !297, atomGroup: 41, atomRank: 2)
!312 = !DILocation(line: 36, column: 19, scope: !297, atomGroup: 36, atomRank: 1)
!313 = !DILocation(line: 36, column: 5, scope: !42, atomGroup: 37, atomRank: 1)
!314 = distinct !{!314, !315, !316}
!315 = !DILocation(line: 36, column: 5, scope: !42)
!316 = !DILocation(line: 41, column: 5, scope: !42)
!317 = !DILocation(line: 42, column: 10, scope: !42)
!318 = !DILocation(line: 42, column: 16, scope: !42, atomGroup: 43, atomRank: 1)
!319 = !DILocation(line: 44, column: 21, scope: !320)
!320 = distinct !DILexicalBlock(scope: !321, file: !43, line: 43, column: 30)
!321 = distinct !DILexicalBlock(scope: !42, file: !43, line: 43, column: 5)
!322 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 47, atomRank: 1)
!323 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 176, atomRank: 1)
!324 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 180, atomRank: 1)
!325 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 184, atomRank: 1)
!326 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 188, atomRank: 1)
!327 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 192, atomRank: 1)
!328 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 196, atomRank: 1)
!329 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 200, atomRank: 1)
!330 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 204, atomRank: 1)
!331 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 208, atomRank: 1)
!332 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 212, atomRank: 1)
!333 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 216, atomRank: 1)
!334 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 220, atomRank: 1)
!335 = !DILocation(line: 44, column: 27, scope: !320, atomGroup: 224, atomRank: 1)
!336 = !DILocation(line: 13, column: 43, scope: !42)
!337 = !DILocation(line: 13, column: 38, scope: !42, atomGroup: 1, atomRank: 2)
!338 = !DILocation(line: 46, column: 10, scope: !42)
!339 = !DILocation(line: 46, column: 17, scope: !42, atomGroup: 50, atomRank: 1)
!340 = !DILocation(line: 47, column: 10, scope: !42)
!341 = !DILocation(line: 47, column: 17, scope: !42)
!342 = !DILocation(line: 47, column: 17, scope: !42, atomGroup: 51, atomRank: 2)
!343 = !DILocation(line: 47, column: 17, scope: !42, atomGroup: 51, atomRank: 1)
!344 = !DILocation(line: 49, column: 23, scope: !345)
!345 = distinct !DILexicalBlock(scope: !346, file: !43, line: 48, column: 29)
!346 = distinct !DILexicalBlock(scope: !42, file: !43, line: 48, column: 5)
!347 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 55, atomRank: 2)
!348 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 55, atomRank: 1)
!349 = !DILocation(line: 50, column: 26, scope: !345)
!350 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 56, atomRank: 2)
!351 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 57, atomRank: 1)
!352 = !DILocation(line: 52, column: 9, scope: !345)
!353 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 58, atomRank: 1)
!354 = !DILocation(line: 53, column: 9, scope: !345)
!355 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 59, atomRank: 1)
!356 = !DILocation(line: 49, column: 9, scope: !345)
!357 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 228, atomRank: 2)
!358 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 228, atomRank: 1)
!359 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 229, atomRank: 2)
!360 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 230, atomRank: 1)
!361 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 231, atomRank: 1)
!362 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 232, atomRank: 1)
!363 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 236, atomRank: 2)
!364 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 236, atomRank: 1)
!365 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 237, atomRank: 2)
!366 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 238, atomRank: 1)
!367 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 239, atomRank: 1)
!368 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 240, atomRank: 1)
!369 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 244, atomRank: 2)
!370 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 244, atomRank: 1)
!371 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 245, atomRank: 2)
!372 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 246, atomRank: 1)
!373 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 247, atomRank: 1)
!374 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 248, atomRank: 1)
!375 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 252, atomRank: 2)
!376 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 252, atomRank: 1)
!377 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 253, atomRank: 2)
!378 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 254, atomRank: 1)
!379 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 255, atomRank: 1)
!380 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 256, atomRank: 1)
!381 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 260, atomRank: 2)
!382 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 260, atomRank: 1)
!383 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 261, atomRank: 2)
!384 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 262, atomRank: 1)
!385 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 263, atomRank: 1)
!386 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 264, atomRank: 1)
!387 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 268, atomRank: 2)
!388 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 268, atomRank: 1)
!389 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 269, atomRank: 2)
!390 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 270, atomRank: 1)
!391 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 271, atomRank: 1)
!392 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 272, atomRank: 1)
!393 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 276, atomRank: 2)
!394 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 276, atomRank: 1)
!395 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 277, atomRank: 2)
!396 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 278, atomRank: 1)
!397 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 279, atomRank: 1)
!398 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 280, atomRank: 1)
!399 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 284, atomRank: 2)
!400 = !DILocation(line: 49, column: 23, scope: !345, atomGroup: 284, atomRank: 1)
!401 = !DILocation(line: 50, column: 13, scope: !345, atomGroup: 285, atomRank: 2)
!402 = !DILocation(line: 51, column: 14, scope: !345, atomGroup: 286, atomRank: 1)
!403 = !DILocation(line: 52, column: 14, scope: !345, atomGroup: 287, atomRank: 1)
!404 = !DILocation(line: 53, column: 14, scope: !345, atomGroup: 288, atomRank: 1)
!405 = !DILocation(line: 55, column: 1, scope: !42, atomGroup: 62, atomRank: 1)
!406 = !DISubprogram(name: "Rand_Range", scope: !407, file: !407, line: 17, type: !408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!407 = !DIFile(filename: "include/sys/rand.h", directory: "/src")
!408 = !DISubroutineType(types: !409)
!409 = !{!29, !29}
!410 = distinct !DISubprogram(name: "Save_SetDefaults", scope: !43, file: !43, line: 58, type: !44, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !411, keyInstructions: true)
!411 = !{!412, !413, !414}
!412 = !DILocalVariable(name: "opt", arg: 1, scope: !410, file: !43, line: 58, type: !46)
!413 = !DILocalVariable(name: "i", scope: !410, file: !43, line: 59, type: !16)
!414 = !DILocalVariable(name: "info", scope: !410, file: !43, line: 60, type: !3)
!415 = !DILocation(line: 0, scope: !410)
!416 = !DILocation(line: 62, column: 63, scope: !410)
!417 = !DILocation(line: 62, column: 136, scope: !410)
!418 = !DILocation(line: 63, column: 5, scope: !410)
!419 = !DILocation(line: 64, column: 5, scope: !410)
!420 = !DILocation(line: 65, column: 10, scope: !410)
!421 = !DILocation(line: 65, column: 24, scope: !410)
!422 = !DILocation(line: 65, column: 24, scope: !410, atomGroup: 2, atomRank: 2)
!423 = !DILocation(line: 65, column: 24, scope: !410, atomGroup: 2, atomRank: 1)
!424 = !DILocation(line: 66, column: 18, scope: !410)
!425 = !DILocation(line: 66, column: 25, scope: !410)
!426 = !DILocation(line: 66, column: 25, scope: !410, atomGroup: 3, atomRank: 2)
!427 = !DILocation(line: 66, column: 25, scope: !410, atomGroup: 3, atomRank: 1)
!428 = !DILocation(line: 67, column: 5, scope: !410)
!429 = !DILocation(line: 67, column: 25, scope: !410)
!430 = !DILocation(line: 67, column: 25, scope: !410, atomGroup: 4, atomRank: 2)
!431 = !DILocation(line: 67, column: 25, scope: !410, atomGroup: 4, atomRank: 1)
!432 = !DILocation(line: 68, column: 10, scope: !410)
!433 = !DILocation(line: 68, column: 15, scope: !410, atomGroup: 5, atomRank: 1)
!434 = !DILocation(line: 270, column: 5, scope: !435, inlinedAt: !438)
!435 = distinct !DISubprogram(name: "Save_ResetRules", scope: !43, file: !43, line: 269, type: !436, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!436 = !DISubroutineType(types: !437)
!437 = !{null}
!438 = distinct !DILocation(line: 69, column: 5, scope: !410)
!439 = !DILocation(line: 270, column: 16, scope: !435, inlinedAt: !438)
!440 = !DILocation(line: 270, column: 24, scope: !435, inlinedAt: !438, atomGroup: 1, atomRank: 1)
!441 = !DILocation(line: 271, column: 5, scope: !435, inlinedAt: !438)
!442 = !DILocation(line: 271, column: 24, scope: !435, inlinedAt: !438, atomGroup: 2, atomRank: 1)
!443 = !DILocation(line: 272, column: 5, scope: !435, inlinedAt: !438)
!444 = !DILocation(line: 272, column: 24, scope: !435, inlinedAt: !438, atomGroup: 3, atomRank: 1)
!445 = !DILocation(line: 273, column: 5, scope: !435, inlinedAt: !438)
!446 = !DILocation(line: 273, column: 24, scope: !435, inlinedAt: !438, atomGroup: 4, atomRank: 1)
!447 = !DILocation(line: 274, column: 5, scope: !435, inlinedAt: !438)
!448 = !DILocation(line: 274, column: 24, scope: !435, inlinedAt: !438, atomGroup: 5, atomRank: 1)
!449 = !DILocation(line: 275, column: 5, scope: !435, inlinedAt: !438)
!450 = !DILocation(line: 275, column: 24, scope: !435, inlinedAt: !438, atomGroup: 6, atomRank: 1)
!451 = !DILocation(line: 70, column: 5, scope: !410, atomGroup: 293, atomRank: 1)
!452 = !DILocation(line: 71, column: 9, scope: !453, atomGroup: 9, atomRank: 1)
!453 = distinct !DILexicalBlock(scope: !454, file: !43, line: 70, column: 31)
!454 = distinct !DILexicalBlock(scope: !410, file: !43, line: 70, column: 5)
!455 = !DILocation(line: 103, column: 68, scope: !456)
!456 = distinct !DILexicalBlock(scope: !453, file: !43, line: 71, column: 20)
!457 = !DILocation(line: 103, column: 60, scope: !456)
!458 = !DILocation(line: 103, column: 17, scope: !456)
!459 = !DILocation(line: 103, column: 29, scope: !456)
!460 = !DILocation(line: 103, column: 45, scope: !456)
!461 = !DILocation(line: 103, column: 14, scope: !456)
!462 = !DILocation(line: 103, column: 52, scope: !456)
!463 = !DILocation(line: 103, column: 52, scope: !456, atomGroup: 11, atomRank: 2)
!464 = !DILocation(line: 103, column: 52, scope: !456, atomGroup: 11, atomRank: 1)
!465 = !DILocation(line: 104, column: 13, scope: !456, atomGroup: 12, atomRank: 1)
!466 = !DILocation(line: 70, column: 27, scope: !454, atomGroup: 13, atomRank: 2)
!467 = !DILocation(line: 70, column: 19, scope: !454, atomGroup: 7, atomRank: 1)
!468 = !DILocation(line: 70, column: 5, scope: !410, atomGroup: 8, atomRank: 1)
!469 = distinct !{!469, !470, !471}
!470 = !DILocation(line: 70, column: 5, scope: !410)
!471 = !DILocation(line: 106, column: 5, scope: !410)
!472 = !DILocation(line: 71, column: 9, scope: !453, atomGroup: 447, atomRank: 1)
!473 = !DILocation(line: 103, column: 52, scope: !456, atomGroup: 448, atomRank: 2)
!474 = !DILocation(line: 103, column: 52, scope: !456, atomGroup: 448, atomRank: 1)
!475 = !DILocation(line: 104, column: 13, scope: !456, atomGroup: 449, atomRank: 1)
!476 = !DILocation(line: 70, column: 27, scope: !454, atomGroup: 450, atomRank: 2)
!477 = !DILocation(line: 70, column: 5, scope: !410, atomGroup: 452, atomRank: 1)
!478 = !DILocation(line: 108, column: 9, scope: !479, atomGroup: 18, atomRank: 1)
!479 = distinct !DILexicalBlock(scope: !480, file: !43, line: 107, column: 30)
!480 = distinct !DILexicalBlock(scope: !410, file: !43, line: 107, column: 5)
!481 = !DILocation(line: 119, column: 41, scope: !482)
!482 = distinct !DILexicalBlock(scope: !479, file: !43, line: 108, column: 20)
!483 = !DILocation(line: 119, column: 13, scope: !482)
!484 = !DILocation(line: 119, column: 24, scope: !482)
!485 = !DILocation(line: 119, column: 34, scope: !482)
!486 = !DILocation(line: 119, column: 34, scope: !482, atomGroup: 20, atomRank: 2)
!487 = !DILocation(line: 119, column: 34, scope: !482, atomGroup: 20, atomRank: 1)
!488 = !DILocation(line: 120, column: 13, scope: !482, atomGroup: 21, atomRank: 1)
!489 = !DILocation(line: 107, column: 19, scope: !480, atomGroup: 16, atomRank: 1)
!490 = !DILocation(line: 107, column: 5, scope: !410, atomGroup: 17, atomRank: 1)
!491 = distinct !{!491, !492, !493}
!492 = !DILocation(line: 107, column: 5, scope: !410)
!493 = !DILocation(line: 122, column: 5, scope: !410)
!494 = !DILocation(line: 108, column: 9, scope: !479, atomGroup: 453, atomRank: 1)
!495 = !DILocation(line: 119, column: 34, scope: !482, atomGroup: 454, atomRank: 2)
!496 = !DILocation(line: 119, column: 34, scope: !482, atomGroup: 454, atomRank: 1)
!497 = !DILocation(line: 120, column: 13, scope: !482, atomGroup: 455, atomRank: 1)
!498 = !DILocation(line: 107, column: 26, scope: !480, atomGroup: 456, atomRank: 2)
!499 = !DILocation(line: 107, column: 5, scope: !410, atomGroup: 458, atomRank: 1)
!500 = !DILocation(line: 127, column: 9, scope: !501)
!501 = distinct !DILexicalBlock(scope: !502, file: !43, line: 123, column: 30)
!502 = distinct !DILexicalBlock(scope: !410, file: !43, line: 123, column: 5)
!503 = !DILocation(line: 127, column: 20, scope: !501)
!504 = !DILocation(line: 127, column: 28, scope: !501)
!505 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 29, atomRank: 2)
!506 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 29, atomRank: 1)
!507 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 303, atomRank: 2)
!508 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 303, atomRank: 1)
!509 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 306, atomRank: 2)
!510 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 306, atomRank: 1)
!511 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 309, atomRank: 2)
!512 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 309, atomRank: 1)
!513 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 312, atomRank: 2)
!514 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 312, atomRank: 1)
!515 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 315, atomRank: 2)
!516 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 315, atomRank: 1)
!517 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 318, atomRank: 2)
!518 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 318, atomRank: 1)
!519 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 321, atomRank: 2)
!520 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 321, atomRank: 1)
!521 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 324, atomRank: 2)
!522 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 324, atomRank: 1)
!523 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 327, atomRank: 2)
!524 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 327, atomRank: 1)
!525 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 330, atomRank: 2)
!526 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 330, atomRank: 1)
!527 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 333, atomRank: 2)
!528 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 333, atomRank: 1)
!529 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 336, atomRank: 2)
!530 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 336, atomRank: 1)
!531 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 339, atomRank: 2)
!532 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 339, atomRank: 1)
!533 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 342, atomRank: 2)
!534 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 342, atomRank: 1)
!535 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 345, atomRank: 2)
!536 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 345, atomRank: 1)
!537 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 348, atomRank: 2)
!538 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 348, atomRank: 1)
!539 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 351, atomRank: 2)
!540 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 351, atomRank: 1)
!541 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 354, atomRank: 2)
!542 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 354, atomRank: 1)
!543 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 357, atomRank: 2)
!544 = !DILocation(line: 127, column: 28, scope: !501, atomGroup: 357, atomRank: 1)
!545 = !DILocation(line: 62, column: 151, scope: !410)
!546 = !DILocation(line: 62, column: 83, scope: !410, atomGroup: 1, atomRank: 2)
!547 = !DILocation(line: 129, column: 5, scope: !410)
!548 = !DILocation(line: 130, column: 13, scope: !549)
!549 = distinct !DILexicalBlock(scope: !550, file: !43, line: 130, column: 13)
!550 = distinct !DILexicalBlock(scope: !551, file: !43, line: 129, column: 31)
!551 = distinct !DILexicalBlock(scope: !410, file: !43, line: 129, column: 5)
!552 = !DILocation(line: 130, column: 21, scope: !549)
!553 = !DILocation(line: 130, column: 27, scope: !549)
!554 = !DILocation(line: 130, column: 27, scope: !549, atomGroup: 35, atomRank: 2)
!555 = !DILocation(line: 130, column: 27, scope: !549, atomGroup: 35, atomRank: 1)
!556 = !DILocalVariable(name: "idx", arg: 1, scope: !557, file: !43, line: 176, type: !16)
!557 = distinct !DISubprogram(name: "Save_AddItem", scope: !43, file: !43, line: 176, type: !558, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !560, keyInstructions: true)
!558 = !DISubroutineType(types: !559)
!559 = !{null, !16}
!560 = !{!556}
!561 = !DILocation(line: 0, scope: !557, inlinedAt: !562)
!562 = distinct !DILocation(line: 131, column: 13, scope: !563)
!563 = distinct !DILexicalBlock(scope: !549, file: !43, line: 130, column: 32)
!564 = !DILocation(line: 177, column: 11, scope: !565, inlinedAt: !562)
!565 = distinct !DILexicalBlock(scope: !557, file: !43, line: 177, column: 9)
!566 = !DILocation(line: 177, column: 22, scope: !565, inlinedAt: !562)
!567 = !DILocation(line: 177, column: 32, scope: !565, inlinedAt: !562)
!568 = !DILocation(line: 177, column: 32, scope: !565, inlinedAt: !562, atomGroup: 1, atomRank: 2)
!569 = !DILocation(line: 177, column: 9, scope: !565, inlinedAt: !562, atomGroup: 1, atomRank: 1)
!570 = !DILocation(line: 178, column: 30, scope: !571, inlinedAt: !562, atomGroup: 2, atomRank: 3)
!571 = distinct !DILexicalBlock(scope: !565, file: !43, line: 177, column: 38)
!572 = !DILocation(line: 178, column: 30, scope: !571, inlinedAt: !562, atomGroup: 2, atomRank: 1)
!573 = !DILocation(line: 179, column: 9, scope: !571, inlinedAt: !562)
!574 = !DILocation(line: 179, column: 20, scope: !571, inlinedAt: !562)
!575 = !DILocation(line: 179, column: 30, scope: !571, inlinedAt: !562)
!576 = !DILocation(line: 179, column: 30, scope: !571, inlinedAt: !562, atomGroup: 3, atomRank: 3)
!577 = !DILocation(line: 179, column: 30, scope: !571, inlinedAt: !562, atomGroup: 3, atomRank: 1)
!578 = !DILocation(line: 180, column: 5, scope: !571, inlinedAt: !562)
!579 = !DILocation(line: 129, column: 27, scope: !551, atomGroup: 36, atomRank: 2)
!580 = !DILocation(line: 129, column: 19, scope: !551, atomGroup: 33, atomRank: 1)
!581 = !DILocation(line: 129, column: 5, scope: !410, atomGroup: 34, atomRank: 1)
!582 = distinct !{!582, !547, !583}
!583 = !DILocation(line: 133, column: 5, scope: !410)
!584 = !DILocation(line: 135, column: 21, scope: !585)
!585 = distinct !DILexicalBlock(scope: !586, file: !43, line: 134, column: 30)
!586 = distinct !DILexicalBlock(scope: !410, file: !43, line: 134, column: 5)
!587 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 41, atomRank: 1)
!588 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 360, atomRank: 1)
!589 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 364, atomRank: 1)
!590 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 368, atomRank: 1)
!591 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 372, atomRank: 1)
!592 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 376, atomRank: 1)
!593 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 380, atomRank: 1)
!594 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 384, atomRank: 1)
!595 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 388, atomRank: 1)
!596 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 392, atomRank: 1)
!597 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 396, atomRank: 1)
!598 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 400, atomRank: 1)
!599 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 404, atomRank: 1)
!600 = !DILocation(line: 135, column: 27, scope: !585, atomGroup: 408, atomRank: 1)
!601 = !DILocation(line: 137, column: 10, scope: !410)
!602 = !DILocation(line: 137, column: 17, scope: !410, atomGroup: 44, atomRank: 1)
!603 = !DILocation(line: 138, column: 10, scope: !410)
!604 = !DILocation(line: 138, column: 17, scope: !410, atomGroup: 45, atomRank: 1)
!605 = !DILocation(line: 140, column: 24, scope: !606, atomGroup: 49, atomRank: 1)
!606 = distinct !DILexicalBlock(scope: !607, file: !43, line: 139, column: 29)
!607 = distinct !DILexicalBlock(scope: !410, file: !43, line: 139, column: 5)
!608 = !DILocation(line: 141, column: 9, scope: !606)
!609 = !DILocation(line: 141, column: 24, scope: !606, atomGroup: 50, atomRank: 1)
!610 = !DILocation(line: 142, column: 9, scope: !606)
!611 = !DILocation(line: 142, column: 24, scope: !606, atomGroup: 51, atomRank: 1)
!612 = !DILocation(line: 143, column: 9, scope: !606)
!613 = !DILocation(line: 143, column: 24, scope: !606, atomGroup: 52, atomRank: 1)
!614 = !DILocation(line: 144, column: 9, scope: !606)
!615 = !DILocation(line: 144, column: 24, scope: !606, atomGroup: 53, atomRank: 1)
!616 = !DILocation(line: 145, column: 9, scope: !606)
!617 = !DILocation(line: 145, column: 24, scope: !606, atomGroup: 54, atomRank: 1)
!618 = !DILocation(line: 146, column: 9, scope: !606)
!619 = !DILocation(line: 146, column: 24, scope: !606, atomGroup: 55, atomRank: 1)
!620 = !DILocation(line: 147, column: 9, scope: !606)
!621 = !DILocation(line: 147, column: 24, scope: !606, atomGroup: 56, atomRank: 1)
!622 = !DILocation(line: 148, column: 28, scope: !606, atomGroup: 57, atomRank: 1)
!623 = !DILocation(line: 149, column: 9, scope: !606)
!624 = !DILocation(line: 149, column: 28, scope: !606, atomGroup: 58, atomRank: 1)
!625 = !DILocation(line: 150, column: 9, scope: !606)
!626 = !DILocation(line: 150, column: 28, scope: !606, atomGroup: 59, atomRank: 1)
!627 = !DILocation(line: 151, column: 9, scope: !606)
!628 = !DILocation(line: 151, column: 28, scope: !606, atomGroup: 60, atomRank: 1)
!629 = !DILocation(line: 152, column: 9, scope: !606)
!630 = !DILocation(line: 152, column: 28, scope: !606, atomGroup: 61, atomRank: 1)
!631 = !DILocation(line: 153, column: 9, scope: !606)
!632 = !DILocation(line: 153, column: 28, scope: !606, atomGroup: 62, atomRank: 1)
!633 = !DILocation(line: 154, column: 9, scope: !606)
!634 = !DILocation(line: 154, column: 28, scope: !606, atomGroup: 63, atomRank: 1)
!635 = !DILocation(line: 155, column: 9, scope: !606)
!636 = !DILocation(line: 155, column: 28, scope: !606, atomGroup: 64, atomRank: 1)
!637 = !DILocation(line: 140, column: 9, scope: !606)
!638 = !DILocation(line: 140, column: 24, scope: !606, atomGroup: 412, atomRank: 1)
!639 = !DILocation(line: 141, column: 24, scope: !606, atomGroup: 413, atomRank: 1)
!640 = !DILocation(line: 142, column: 24, scope: !606, atomGroup: 414, atomRank: 1)
!641 = !DILocation(line: 143, column: 24, scope: !606, atomGroup: 415, atomRank: 1)
!642 = !DILocation(line: 144, column: 24, scope: !606, atomGroup: 416, atomRank: 1)
!643 = !DILocation(line: 145, column: 24, scope: !606, atomGroup: 417, atomRank: 1)
!644 = !DILocation(line: 146, column: 24, scope: !606, atomGroup: 418, atomRank: 1)
!645 = !DILocation(line: 147, column: 24, scope: !606, atomGroup: 419, atomRank: 1)
!646 = !DILocation(line: 148, column: 9, scope: !606)
!647 = !DILocation(line: 148, column: 28, scope: !606, atomGroup: 420, atomRank: 1)
!648 = !DILocation(line: 149, column: 28, scope: !606, atomGroup: 421, atomRank: 1)
!649 = !DILocation(line: 150, column: 28, scope: !606, atomGroup: 422, atomRank: 1)
!650 = !DILocation(line: 151, column: 28, scope: !606, atomGroup: 423, atomRank: 1)
!651 = !DILocation(line: 152, column: 28, scope: !606, atomGroup: 424, atomRank: 1)
!652 = !DILocation(line: 153, column: 28, scope: !606, atomGroup: 425, atomRank: 1)
!653 = !DILocation(line: 154, column: 28, scope: !606, atomGroup: 426, atomRank: 1)
!654 = !DILocation(line: 155, column: 28, scope: !606, atomGroup: 427, atomRank: 1)
!655 = !DILocation(line: 157, column: 10, scope: !410)
!656 = !DILocation(line: 157, column: 16, scope: !410)
!657 = !DILocation(line: 157, column: 16, scope: !410, atomGroup: 67, atomRank: 2)
!658 = !DILocation(line: 157, column: 16, scope: !410, atomGroup: 67, atomRank: 1)
!659 = !DILocation(line: 158, column: 10, scope: !410)
!660 = !DILocation(line: 158, column: 18, scope: !410, atomGroup: 68, atomRank: 1)
!661 = !DILocation(line: 159, column: 10, scope: !410)
!662 = !DILocation(line: 159, column: 20, scope: !410, atomGroup: 69, atomRank: 1)
!663 = !DILocation(line: 160, column: 10, scope: !410)
!664 = !DILocation(line: 160, column: 19, scope: !410, atomGroup: 70, atomRank: 1)
!665 = !DILocation(line: 161, column: 1, scope: !410, atomGroup: 71, atomRank: 1)
!666 = !DISubprogram(name: "Progress_ClearSession", scope: !43, file: !43, line: 9, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = !DISubprogram(name: "memset", scope: !43, file: !43, line: 7, type: !668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!668 = !DISubroutineType(types: !669)
!669 = !{!670, !670, !16, !29}
!670 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!671 = !DILocation(line: 270, column: 5, scope: !435)
!672 = !DILocation(line: 270, column: 16, scope: !435)
!673 = !DILocation(line: 270, column: 24, scope: !435, atomGroup: 1, atomRank: 1)
!674 = !DILocation(line: 271, column: 5, scope: !435)
!675 = !DILocation(line: 271, column: 24, scope: !435, atomGroup: 2, atomRank: 1)
!676 = !DILocation(line: 272, column: 5, scope: !435)
!677 = !DILocation(line: 272, column: 24, scope: !435, atomGroup: 3, atomRank: 1)
!678 = !DILocation(line: 273, column: 5, scope: !435)
!679 = !DILocation(line: 273, column: 24, scope: !435, atomGroup: 4, atomRank: 1)
!680 = !DILocation(line: 274, column: 5, scope: !435)
!681 = !DILocation(line: 274, column: 24, scope: !435, atomGroup: 5, atomRank: 1)
!682 = !DILocation(line: 275, column: 5, scope: !435)
!683 = !DILocation(line: 275, column: 24, scope: !435, atomGroup: 6, atomRank: 1)
!684 = !DILocation(line: 276, column: 1, scope: !435, atomGroup: 7, atomRank: 1)
!685 = !DILocation(line: 0, scope: !557)
!686 = !DILocation(line: 177, column: 11, scope: !565)
!687 = !DILocation(line: 177, column: 22, scope: !565)
!688 = !DILocation(line: 177, column: 32, scope: !565)
!689 = !DILocation(line: 177, column: 32, scope: !565, atomGroup: 1, atomRank: 2)
!690 = !DILocation(line: 177, column: 9, scope: !565, atomGroup: 1, atomRank: 1)
!691 = !DILocation(line: 178, column: 30, scope: !571, atomGroup: 2, atomRank: 3)
!692 = !DILocation(line: 178, column: 30, scope: !571, atomGroup: 2, atomRank: 1)
!693 = !DILocation(line: 179, column: 9, scope: !571)
!694 = !DILocation(line: 179, column: 20, scope: !571)
!695 = !DILocation(line: 179, column: 30, scope: !571)
!696 = !DILocation(line: 179, column: 30, scope: !571, atomGroup: 3, atomRank: 3)
!697 = !DILocation(line: 179, column: 30, scope: !571, atomGroup: 3, atomRank: 1)
!698 = !DILocation(line: 180, column: 5, scope: !571)
!699 = !DILocation(line: 181, column: 1, scope: !557, atomGroup: 4, atomRank: 1)
!700 = distinct !DISubprogram(name: "Save_Stub266600", scope: !43, file: !43, line: 164, type: !44, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !701, keyInstructions: true)
!701 = !{!702}
!702 = !DILocalVariable(name: "opt", arg: 1, scope: !700, file: !43, line: 164, type: !46)
!703 = !DILocation(line: 0, scope: !700)
!704 = !DILocation(line: 165, column: 1, scope: !700, atomGroup: 1, atomRank: 1)
!705 = distinct !DISubprogram(name: "Save_Init", scope: !43, file: !43, line: 168, type: !436, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!706 = !DILocation(line: 169, column: 17, scope: !705, atomGroup: 1, atomRank: 3)
!707 = !DILocation(line: 169, column: 17, scope: !705, atomGroup: 1, atomRank: 2)
!708 = !DILocation(line: 169, column: 15, scope: !705, atomGroup: 1, atomRank: 1)
!709 = !DILocation(line: 170, column: 5, scope: !705)
!710 = !DILocation(line: 171, column: 22, scope: !705)
!711 = !DILocation(line: 171, column: 5, scope: !705)
!712 = !DILocation(line: 173, column: 1, scope: !705, atomGroup: 2, atomRank: 1)
!713 = !DISubprogram(name: "Heap_Alloc", scope: !714, file: !714, line: 23, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!714 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!715 = !DISubroutineType(types: !716)
!716 = !{!670, !16, !29, !16, !16}
!717 = distinct !DISubprogram(name: "Save_AddMoney", scope: !43, file: !43, line: 184, type: !558, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !718, keyInstructions: true)
!718 = !{!719, !720}
!719 = !DILocalVariable(name: "amount", arg: 1, scope: !717, file: !43, line: 184, type: !16)
!720 = !DILocalVariable(name: "total", scope: !717, file: !43, line: 186, type: !32)
!721 = !DILocation(line: 0, scope: !717)
!722 = !DILocation(line: 186, column: 22, scope: !717)
!723 = !DILocation(line: 186, column: 33, scope: !717)
!724 = !DILocation(line: 186, column: 17, scope: !717)
!725 = !DILocation(line: 186, column: 41, scope: !717)
!726 = !DILocation(line: 186, column: 39, scope: !717, atomGroup: 1, atomRank: 2)
!727 = !DILocation(line: 187, column: 24, scope: !717, atomGroup: 3, atomRank: 1)
!728 = !DILocation(line: 187, column: 22, scope: !717, atomGroup: 2, atomRank: 1)
!729 = !DILocation(line: 196, column: 1, scope: !717, atomGroup: 5, atomRank: 1)
!730 = distinct !DISubprogram(name: "Save_GetMoney", scope: !43, file: !43, line: 202, type: !731, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!731 = !DISubroutineType(types: !732)
!732 = !{!16}
!733 = !DILocation(line: 202, column: 34, scope: !730)
!734 = !DILocation(line: 202, column: 44, scope: !730, atomGroup: 2, atomRank: 2)
!735 = !DILocation(line: 202, column: 34, scope: !730, atomGroup: 2, atomRank: 1)
!736 = !DILocation(line: 202, column: 62, scope: !730)
!737 = !DILocation(line: 202, column: 34, scope: !730, atomGroup: 1, atomRank: 2)
!738 = !DILocation(line: 202, column: 27, scope: !730, atomGroup: 1, atomRank: 1)
!739 = distinct !DISubprogram(name: "Save_GrantDragonBall", scope: !43, file: !43, line: 206, type: !740, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !742, keyInstructions: true)
!740 = !DISubroutineType(types: !741)
!741 = !{!16, !16}
!742 = !{!743, !744}
!743 = !DILocalVariable(name: "ball", arg: 1, scope: !739, file: !43, line: 206, type: !16)
!744 = !DILocalVariable(name: "mask", scope: !739, file: !43, line: 207, type: !16)
!745 = !DILocation(line: 0, scope: !739)
!746 = !DILocation(line: 209, column: 9, scope: !747)
!747 = distinct !DILexicalBlock(scope: !739, file: !43, line: 209, column: 9)
!748 = !DILocation(line: 209, column: 19, scope: !747, atomGroup: 1, atomRank: 2)
!749 = !DILocation(line: 209, column: 24, scope: !747, atomGroup: 1, atomRank: 1)
!750 = !DILocation(line: 212, column: 23, scope: !739)
!751 = !DILocation(line: 212, column: 14, scope: !739, atomGroup: 5, atomRank: 2)
!752 = !DILocation(line: 213, column: 20, scope: !753)
!753 = distinct !DILexicalBlock(scope: !739, file: !43, line: 213, column: 9)
!754 = !DILocation(line: 213, column: 32, scope: !753)
!755 = !DILocation(line: 213, column: 32, scope: !753, atomGroup: 6, atomRank: 2)
!756 = !DILocation(line: 213, column: 32, scope: !753, atomGroup: 6, atomRank: 1)
!757 = !DILocation(line: 216, column: 28, scope: !739, atomGroup: 8, atomRank: 2)
!758 = !DILocation(line: 216, column: 28, scope: !739, atomGroup: 8, atomRank: 1)
!759 = !DILocation(line: 217, column: 5, scope: !739, atomGroup: 9, atomRank: 1)
!760 = !DILocation(line: 218, column: 1, scope: !739, atomGroup: 10, atomRank: 1)
!761 = distinct !DISubprogram(name: "Save_GetStoryBits", scope: !43, file: !43, line: 220, type: !731, scopeLine: 220, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!762 = !DILocation(line: 221, column: 12, scope: !761)
!763 = !DILocation(line: 221, column: 22, scope: !761, atomGroup: 2, atomRank: 2)
!764 = !DILocation(line: 221, column: 12, scope: !761, atomGroup: 2, atomRank: 1)
!765 = !DILocation(line: 221, column: 41, scope: !761)
!766 = !DILocation(line: 221, column: 49, scope: !761)
!767 = !DILocation(line: 221, column: 55, scope: !761)
!768 = !DILocation(line: 221, column: 12, scope: !761, atomGroup: 1, atomRank: 2)
!769 = !DILocation(line: 221, column: 5, scope: !761, atomGroup: 1, atomRank: 1)
!770 = distinct !DISubprogram(name: "Save_OrStoryBits", scope: !43, file: !43, line: 224, type: !558, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !771, keyInstructions: true)
!771 = !{!772}
!772 = !DILocalVariable(name: "bits", arg: 1, scope: !770, file: !43, line: 224, type: !16)
!773 = !DILocation(line: 0, scope: !770)
!774 = !DILocation(line: 225, column: 9, scope: !775)
!775 = distinct !DILexicalBlock(scope: !770, file: !43, line: 225, column: 9)
!776 = !DILocation(line: 225, column: 19, scope: !775, atomGroup: 1, atomRank: 2)
!777 = !DILocation(line: 225, column: 19, scope: !775, atomGroup: 1, atomRank: 1)
!778 = !DILocation(line: 226, column: 51, scope: !779)
!779 = distinct !DILexicalBlock(scope: !775, file: !43, line: 225, column: 25)
!780 = !DILocation(line: 226, column: 20, scope: !779)
!781 = !DILocation(line: 226, column: 34, scope: !779)
!782 = !DILocation(line: 226, column: 34, scope: !779, atomGroup: 2, atomRank: 2)
!783 = !DILocation(line: 226, column: 34, scope: !779, atomGroup: 2, atomRank: 1)
!784 = !DILocation(line: 227, column: 5, scope: !779)
!785 = !DILocation(line: 228, column: 1, scope: !770, atomGroup: 3, atomRank: 1)
!786 = distinct !DISubprogram(name: "Save_GetStoryBitsGroup", scope: !43, file: !43, line: 232, type: !740, scopeLine: 232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !787, keyInstructions: true)
!787 = !{!788}
!788 = !DILocalVariable(name: "group", arg: 1, scope: !786, file: !43, line: 232, type: !16)
!789 = !DILocation(line: 0, scope: !786)
!790 = !DILocation(line: 233, column: 12, scope: !786)
!791 = !DILocation(line: 233, column: 22, scope: !786, atomGroup: 2, atomRank: 2)
!792 = !DILocation(line: 233, column: 27, scope: !786, atomGroup: 2, atomRank: 1)
!793 = !DILocation(line: 233, column: 73, scope: !786)
!794 = !DILocation(line: 233, column: 62, scope: !786)
!795 = !DILocation(line: 233, column: 85, scope: !786)
!796 = !DILocation(line: 233, column: 91, scope: !786)
!797 = !DILocation(line: 233, column: 12, scope: !786, atomGroup: 1, atomRank: 2)
!798 = !DILocation(line: 233, column: 5, scope: !786, atomGroup: 1, atomRank: 1)
!799 = distinct !DISubprogram(name: "Save_OrStoryBitsGroup", scope: !43, file: !43, line: 236, type: !800, scopeLine: 236, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !802, keyInstructions: true)
!800 = !DISubroutineType(types: !801)
!801 = !{null, !16, !16}
!802 = !{!803, !804}
!803 = !DILocalVariable(name: "group", arg: 1, scope: !799, file: !43, line: 236, type: !16)
!804 = !DILocalVariable(name: "bits", arg: 2, scope: !799, file: !43, line: 236, type: !16)
!805 = !DILocation(line: 0, scope: !799)
!806 = !DILocation(line: 237, column: 9, scope: !807)
!807 = distinct !DILexicalBlock(scope: !799, file: !43, line: 237, column: 9)
!808 = !DILocation(line: 237, column: 19, scope: !807, atomGroup: 1, atomRank: 2)
!809 = !DILocation(line: 237, column: 24, scope: !807, atomGroup: 1, atomRank: 1)
!810 = !DILocation(line: 238, column: 66, scope: !811)
!811 = distinct !DILexicalBlock(scope: !807, file: !43, line: 237, column: 52)
!812 = !DILocation(line: 238, column: 20, scope: !811)
!813 = !DILocation(line: 238, column: 9, scope: !811)
!814 = !DILocation(line: 238, column: 38, scope: !811)
!815 = !DILocation(line: 238, column: 38, scope: !811, atomGroup: 4, atomRank: 2)
!816 = !DILocation(line: 238, column: 38, scope: !811, atomGroup: 4, atomRank: 1)
!817 = !DILocation(line: 239, column: 5, scope: !811)
!818 = !DILocation(line: 240, column: 1, scope: !799, atomGroup: 5, atomRank: 1)
!819 = distinct !DISubprogram(name: "Save_GetStoryRank", scope: !43, file: !43, line: 246, type: !740, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !820, keyInstructions: true)
!820 = !{!821}
!821 = !DILocalVariable(name: "chapter", arg: 1, scope: !819, file: !43, line: 246, type: !16)
!822 = !DILocation(line: 0, scope: !819)
!823 = !DILocation(line: 247, column: 9, scope: !824)
!824 = distinct !DILexicalBlock(scope: !819, file: !43, line: 247, column: 9)
!825 = !DILocation(line: 247, column: 19, scope: !824, atomGroup: 1, atomRank: 2)
!826 = !DILocation(line: 247, column: 24, scope: !824, atomGroup: 1, atomRank: 1)
!827 = !DILocation(line: 248, column: 29, scope: !819)
!828 = !DILocation(line: 248, column: 42, scope: !819)
!829 = !DILocation(line: 248, column: 18, scope: !819)
!830 = !DILocation(line: 248, column: 47, scope: !819)
!831 = !DILocation(line: 248, column: 75, scope: !819)
!832 = !DILocation(line: 248, column: 59, scope: !819)
!833 = !DILocation(line: 248, column: 53, scope: !819)
!834 = !DILocation(line: 248, column: 81, scope: !819, atomGroup: 5, atomRank: 2)
!835 = !DILocation(line: 248, column: 5, scope: !819, atomGroup: 5, atomRank: 1)
!836 = !DILocation(line: 249, column: 1, scope: !819, atomGroup: 6, atomRank: 1)
!837 = distinct !DISubprogram(name: "Save_ClearStoryRank", scope: !43, file: !43, line: 251, type: !558, scopeLine: 251, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !838, keyInstructions: true)
!838 = !{!839}
!839 = !DILocalVariable(name: "chapter", arg: 1, scope: !837, file: !43, line: 251, type: !16)
!840 = !DILocation(line: 0, scope: !837)
!841 = !DILocation(line: 252, column: 8, scope: !842)
!842 = distinct !DILexicalBlock(scope: !837, file: !43, line: 252, column: 8)
!843 = !DILocation(line: 252, column: 8, scope: !842, atomGroup: 1, atomRank: 2)
!844 = !DILocation(line: 252, column: 18, scope: !842, atomGroup: 1, atomRank: 1)
!845 = !DILocation(line: 253, column: 67, scope: !842)
!846 = !DILocation(line: 253, column: 50, scope: !842)
!847 = !DILocation(line: 253, column: 45, scope: !842)
!848 = !DILocation(line: 253, column: 20, scope: !842)
!849 = !DILocation(line: 253, column: 32, scope: !842)
!850 = !DILocation(line: 253, column: 9, scope: !842)
!851 = !DILocation(line: 253, column: 42, scope: !842)
!852 = !DILocation(line: 253, column: 42, scope: !842, atomGroup: 4, atomRank: 2)
!853 = !DILocation(line: 253, column: 42, scope: !842, atomGroup: 4, atomRank: 1)
!854 = !DILocation(line: 254, column: 1, scope: !837, atomGroup: 5, atomRank: 1)
!855 = distinct !DISubprogram(name: "Save_RaiseStoryRank", scope: !43, file: !43, line: 256, type: !800, scopeLine: 256, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !856, keyInstructions: true)
!856 = !{!857, !858, !859, !860, !861}
!857 = !DILocalVariable(name: "chapter", arg: 1, scope: !855, file: !43, line: 256, type: !16)
!858 = !DILocalVariable(name: "rank", arg: 2, scope: !855, file: !43, line: 256, type: !16)
!859 = !DILocalVariable(name: "shift", scope: !855, file: !43, line: 257, type: !16)
!860 = !DILocalVariable(name: "flags", scope: !855, file: !43, line: 258, type: !29)
!861 = !DILocalVariable(name: "mask", scope: !855, file: !43, line: 258, type: !29)
!862 = !DILocation(line: 0, scope: !855)
!863 = !DILocation(line: 259, column: 9, scope: !864)
!864 = distinct !DILexicalBlock(scope: !855, file: !43, line: 259, column: 9)
!865 = !DILocation(line: 259, column: 19, scope: !864, atomGroup: 1, atomRank: 2)
!866 = !DILocation(line: 259, column: 24, scope: !864, atomGroup: 1, atomRank: 1)
!867 = !DILocation(line: 0, scope: !819, inlinedAt: !868)
!868 = distinct !DILocation(line: 260, column: 17, scope: !869)
!869 = distinct !DILexicalBlock(scope: !855, file: !43, line: 260, column: 9)
!870 = !DILocation(line: 248, column: 29, scope: !819, inlinedAt: !868)
!871 = !DILocation(line: 248, column: 42, scope: !819, inlinedAt: !868)
!872 = !DILocation(line: 248, column: 18, scope: !819, inlinedAt: !868)
!873 = !DILocation(line: 248, column: 47, scope: !819, inlinedAt: !868)
!874 = !DILocation(line: 248, column: 75, scope: !819, inlinedAt: !868)
!875 = !DILocation(line: 248, column: 59, scope: !819, inlinedAt: !868)
!876 = !DILocation(line: 248, column: 53, scope: !819, inlinedAt: !868)
!877 = !DILocation(line: 248, column: 81, scope: !819, inlinedAt: !868, atomGroup: 5, atomRank: 2)
!878 = !DILocation(line: 260, column: 14, scope: !869, atomGroup: 7, atomRank: 2)
!879 = !DILocation(line: 260, column: 14, scope: !869, atomGroup: 7, atomRank: 1)
!880 = !DILocation(line: 263, column: 15, scope: !855, atomGroup: 11, atomRank: 2)
!881 = !DILocation(line: 264, column: 57, scope: !855)
!882 = !DILocation(line: 264, column: 55, scope: !855)
!883 = !DILocation(line: 264, column: 77, scope: !855)
!884 = !DILocation(line: 264, column: 64, scope: !855, atomGroup: 12, atomRank: 2)
!885 = !DILocation(line: 264, column: 40, scope: !855, atomGroup: 12, atomRank: 1)
!886 = !DILocation(line: 265, column: 1, scope: !855)
!887 = !DILocation(line: 265, column: 1, scope: !855, atomGroup: 13, atomRank: 1)
