; ModuleID = '/src/src/battle/view_a.c'
source_filename = "/src/src/battle/view_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.FlashRef = type { i32, i32 }
%struct.FlashUv = type { i32, i32, i32, i32, i32 }
%struct.TextBox = type { i32, i32, i32, i32, i32, [28 x i8], [4 x i8], [4 x i8], [4 x i32], [8 x i8], i32, [44 x i8], i32, [8 x i8] }
%struct.GetWinItem = type { i8, [39 x i8] }

@gGetWin = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [10 x i8] c"title_get\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [19 x i8] c"mc_icon_get_1_loop\00", align 1, !dbg !21
@.str.2 = private unnamed_addr constant [19 x i8] c"mc_icon_get_2_loop\00", align 1, !dbg !26
@.str.3 = private unnamed_addr constant [14 x i8] c"mc_pay_num_%d\00", align 1, !dbg !28
@.str.4 = private unnamed_addr constant [20 x i8] c"mc_battle_text_base\00", align 1, !dbg !33
@.str.5 = private unnamed_addr constant [16 x i8] c"mc_dammy_text_1\00", align 1, !dbg !38
@sPortStoryReward = internal unnamed_addr global i32 -1, align 4, !dbg !72
@sPortStoryRewardText = internal global [2 x [192 x i16]] zeroinitializer, align 16, !dbg !64
@.str.6 = private unnamed_addr constant [15 x i8] c"mc_text_base_1\00", align 1, !dbg !43
@.str.7 = private unnamed_addr constant [15 x i8] c"mc_text_base_2\00", align 1, !dbg !48
@.str.8 = private unnamed_addr constant [16 x i8] c"mc_dammy_text_2\00", align 1, !dbg !50
@.str.9 = private unnamed_addr constant [10 x i8] c"fl_get_in\00", align 1, !dbg !52
@.str.10 = private unnamed_addr constant [11 x i8] c"fl_get_out\00", align 1, !dbg !54
@.str.11 = private unnamed_addr constant [12 x i8] c"fl_next_get\00", align 1, !dbg !59
@switch.table.GetWin_Draw = private unnamed_addr constant [9 x i32] [i32 64, i32 poison, i32 128, i32 128, i32 128, i32 192, i32 poison, i32 64, i32 128], align 4
@switch.table.GetWin_Draw.12 = private unnamed_addr constant [9 x i32] [i32 128, i32 poison, i32 192, i32 192, i32 192, i32 256, i32 poison, i32 128, i32 192], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GetWin_Init(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !162 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !177
    #dbg_assign(i1 poison, !169, !DIExpression(), !177, ptr %3, !DIExpression(), !178)
    #dbg_value(ptr %0, !167, !DIExpression(), !178)
    #dbg_value(i32 %1, !168, !DIExpression(), !178)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !179
    #dbg_assign(ptr addrspace(271) null, !169, !DIExpression(), !180, ptr %3, !DIExpression(), !178)
  %4 = tail call ptr @Heap_Alloc(i32 noundef 848, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !181
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !182
  store ptr addrspace(271) %5, ptr @gGetWin, align 4, !dbg !183
  %6 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 848) #6, !dbg !184
  %7 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !185
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !186
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !186
  %10 = and i32 %9, -4, !dbg !187
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %10, !dbg !188
  store ptr addrspace(271) %11, ptr %3, align 4, !dbg !189, !DIAssignID !190
    #dbg_assign(ptr addrspace(271) %11, !169, !DIExpression(), !190, ptr %3, !DIExpression(), !178)
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !191
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %12, ptr noundef %12) #6, !dbg !192
  %13 = load ptr addrspace(271), ptr %3, align 4, !dbg !193
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !194
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !195
  %16 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !196
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 764, !dbg !197
  store ptr addrspace(271) %15, ptr addrspace(271) %17, align 4, !dbg !198
  %18 = load ptr addrspace(271), ptr %3, align 4, !dbg !199
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !200
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !200
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !201
  %22 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !202
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 812, !dbg !202
  store ptr addrspace(271) %21, ptr addrspace(271) %23, align 4, !dbg !203
  %24 = load ptr addrspace(271), ptr %3, align 4, !dbg !204
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !205
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !205
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 128, !dbg !206
  %28 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !207
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 772, !dbg !207
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !208
  %30 = load ptr addrspace(271), ptr %3, align 4, !dbg !209
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !210
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !210
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 192, !dbg !211
  %34 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !212
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 768, !dbg !212
  store ptr addrspace(271) %33, ptr addrspace(271) %35, align 4, !dbg !213
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !214
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !214
  %38 = and i32 %37, -4, !dbg !215
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %38, !dbg !216
  store ptr addrspace(271) %39, ptr %3, align 4, !dbg !217, !DIAssignID !218
    #dbg_assign(ptr addrspace(271) %39, !169, !DIExpression(), !218, ptr %3, !DIExpression(), !178)
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !219
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %40, ptr noundef %40) #6, !dbg !220
  %41 = load ptr addrspace(271), ptr %3, align 4, !dbg !221
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !222
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !222
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 64, !dbg !223
  %45 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !224
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 784, !dbg !224
  store ptr addrspace(271) %44, ptr addrspace(271) %46, align 4, !dbg !225
  %47 = load ptr addrspace(271), ptr %3, align 4, !dbg !226
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 16, !dbg !227
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !228
  %50 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !229
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 788, !dbg !229
  store ptr addrspace(271) %49, ptr addrspace(271) %51, align 4, !dbg !230
  %52 = load ptr addrspace(271), ptr %3, align 4, !dbg !231
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 16, !dbg !232
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !232
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 128, !dbg !233
  %56 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !234
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 796, !dbg !234
  store ptr addrspace(271) %55, ptr addrspace(271) %57, align 4, !dbg !235
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !236
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !236
  %60 = and i32 %59, -4, !dbg !237
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %60, !dbg !238
  store ptr addrspace(271) %61, ptr %3, align 4, !dbg !239, !DIAssignID !240
    #dbg_assign(ptr addrspace(271) %61, !169, !DIExpression(), !240, ptr %3, !DIExpression(), !178)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !241
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %62, ptr noundef %62) #6, !dbg !242
  %63 = load ptr addrspace(271), ptr %3, align 4, !dbg !243
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !244
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !244
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 64, !dbg !245
  %67 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !246
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 800, !dbg !246
  store ptr addrspace(271) %66, ptr addrspace(271) %68, align 4, !dbg !247
  %69 = load ptr addrspace(271), ptr %3, align 4, !dbg !248
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !249
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !249
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 128, !dbg !250
  %73 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !251
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 804, !dbg !251
  store ptr addrspace(271) %72, ptr addrspace(271) %74, align 4, !dbg !252
  %75 = load ptr addrspace(271), ptr %3, align 4, !dbg !253
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 16, !dbg !254
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !255
  %78 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !256
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 808, !dbg !256
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !257
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !258
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !258
  %82 = and i32 %81, -4, !dbg !259
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %82, !dbg !260
  store ptr addrspace(271) %83, ptr %3, align 4, !dbg !261, !DIAssignID !262
    #dbg_assign(ptr addrspace(271) %83, !169, !DIExpression(), !262, ptr %3, !DIExpression(), !178)
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !263
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %84, ptr noundef %84) #6, !dbg !264
  %85 = load ptr addrspace(271), ptr %3, align 4, !dbg !265
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 16, !dbg !266
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !267
  %88 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !268
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 792, !dbg !268
  store ptr addrspace(271) %87, ptr addrspace(271) %89, align 4, !dbg !269
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !270
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !270
  %92 = and i32 %91, -4, !dbg !271
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %92, !dbg !272
  %94 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !273
  store ptr addrspace(271) %93, ptr addrspace(271) %94, align 4, !dbg !274
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !275
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !275
  %97 = and i32 %96, -4, !dbg !276
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %97, !dbg !277
  %99 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !278
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 4, !dbg !278
  store ptr addrspace(271) %98, ptr addrspace(271) %100, align 4, !dbg !279
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !280
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !280
  %103 = and i32 %102, -4, !dbg !281
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %103, !dbg !282
  %105 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !283
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 8, !dbg !283
  store ptr addrspace(271) %104, ptr addrspace(271) %106, align 4, !dbg !284
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !285
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !285
  %109 = and i32 %108, -4, !dbg !286
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %109, !dbg !287
  %111 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !288
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 12, !dbg !288
  store ptr addrspace(271) %110, ptr addrspace(271) %112, align 4, !dbg !289
  %113 = load i32, ptr addrspace(271) %107, align 4, !dbg !290
  %114 = and i32 %113, -4, !dbg !291
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %114, !dbg !292
  %116 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !293
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !293
  store ptr addrspace(271) %115, ptr addrspace(271) %117, align 4, !dbg !294
  %118 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !295
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 20, !dbg !296
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !297
  %121 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !298
  %122 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !298
  call void @TextBox_Init(ptr noundef %120, ptr noundef %122, i32 noundef 0) #6, !dbg !299
  %123 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !300
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 160, !dbg !300
  %125 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !301
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 4, !dbg !302
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !302
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !302
  call void @TextBox_Init(ptr noundef %125, ptr noundef %128, i32 noundef 0) #6, !dbg !303
  %129 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !304
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 300, !dbg !304
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !305
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 8, !dbg !306
  %133 = load ptr addrspace(271), ptr addrspace(271) %132, align 4, !dbg !306
  %134 = addrspacecast ptr addrspace(271) %133 to ptr, !dbg !306
  call void @TextBox_Init(ptr noundef %131, ptr noundef %134, i32 noundef 0) #6, !dbg !307
  %135 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !308
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 440, !dbg !308
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !309
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 12, !dbg !310
  %139 = load ptr addrspace(271), ptr addrspace(271) %138, align 4, !dbg !310
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !310
  call void @TextBox_Init(ptr noundef %137, ptr noundef %140, i32 noundef 0) #6, !dbg !311
  %141 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !312
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 580, !dbg !312
  %143 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !313
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 16, !dbg !314
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !314
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !314
  call void @TextBox_Init(ptr noundef %143, ptr noundef %146, i32 noundef 0) #6, !dbg !315
  %147 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !316
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 160, !dbg !316
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !317
  call void @TextBox_SetColor(ptr noundef %149, i32 noundef -65408) #6, !dbg !318
    #dbg_value(i32 0, !176, !DIExpression(), !178)
    #dbg_value(i32 0, !176, !DIExpression(), !178)
  %150 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !319
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 20, !dbg !322
  %152 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !323
  call void @TextBox_SetUnk80(ptr noundef %152, i32 noundef 1) #6, !dbg !324
  %153 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !325
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 20, !dbg !326
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !327
  call void @TextBox_SetUnk50(ptr noundef %155, i32 noundef 1) #6, !dbg !328
  %156 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !329
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 20, !dbg !330
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !331
  call void @TextBox_SetUnkC(ptr noundef %158, i32 noundef 256, i32 noundef 0) #6, !dbg !332
    #dbg_value(i32 1, !176, !DIExpression(), !178)
  %159 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !319
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 160, !dbg !319
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !323
  call void @TextBox_SetUnk80(ptr noundef %161, i32 noundef 1) #6, !dbg !324
  %162 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !325
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 160, !dbg !325
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !327
  call void @TextBox_SetUnk50(ptr noundef %164, i32 noundef 1) #6, !dbg !328
  %165 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !329
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 160, !dbg !329
  %167 = addrspacecast ptr addrspace(271) %166 to ptr, !dbg !331
  call void @TextBox_SetUnkC(ptr noundef %167, i32 noundef 256, i32 noundef 0) #6, !dbg !332
    #dbg_value(i32 2, !176, !DIExpression(), !178)
  %168 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !319
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 300, !dbg !319
  %170 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !323
  call void @TextBox_SetUnk80(ptr noundef %170, i32 noundef 1) #6, !dbg !324
  %171 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !325
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 300, !dbg !325
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !327
  call void @TextBox_SetUnk50(ptr noundef %173, i32 noundef 1) #6, !dbg !328
  %174 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !329
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 300, !dbg !329
  %176 = addrspacecast ptr addrspace(271) %175 to ptr, !dbg !331
  call void @TextBox_SetUnkC(ptr noundef %176, i32 noundef 256, i32 noundef 0) #6, !dbg !332
    #dbg_value(i32 3, !176, !DIExpression(), !178)
  %177 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !319
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 440, !dbg !319
  %179 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !323
  call void @TextBox_SetUnk80(ptr noundef %179, i32 noundef 1) #6, !dbg !324
  %180 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !325
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 440, !dbg !325
  %182 = addrspacecast ptr addrspace(271) %181 to ptr, !dbg !327
  call void @TextBox_SetUnk50(ptr noundef %182, i32 noundef 1) #6, !dbg !328
  %183 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !329
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 440, !dbg !329
  %185 = addrspacecast ptr addrspace(271) %184 to ptr, !dbg !331
  call void @TextBox_SetUnkC(ptr noundef %185, i32 noundef 256, i32 noundef 0) #6, !dbg !332
    #dbg_value(i32 4, !176, !DIExpression(), !178)
  %186 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !319
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 580, !dbg !319
  %188 = addrspacecast ptr addrspace(271) %187 to ptr, !dbg !323
  call void @TextBox_SetUnk80(ptr noundef %188, i32 noundef 1) #6, !dbg !324
  %189 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !325
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 580, !dbg !325
  %191 = addrspacecast ptr addrspace(271) %190 to ptr, !dbg !327
  call void @TextBox_SetUnk50(ptr noundef %191, i32 noundef 1) #6, !dbg !328
  %192 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !329
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 580, !dbg !329
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !331
  call void @TextBox_SetUnkC(ptr noundef %194, i32 noundef 256, i32 noundef 0) #6, !dbg !332
    #dbg_value(i32 5, !176, !DIExpression(), !178)
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !333
  %196 = load i32, ptr addrspace(271) %195, align 4, !dbg !333
  %197 = and i32 %196, -4, !dbg !334
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %197, !dbg !335
  %199 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !336
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 816, !dbg !337
  store ptr addrspace(271) %198, ptr addrspace(271) %200, align 4, !dbg !338
  %201 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !339
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 720, !dbg !340
  %203 = addrspacecast ptr addrspace(271) %202 to ptr, !dbg !339
  %204 = icmp eq i32 %1, 1, !dbg !341
  %205 = select i1 %204, i32 5, i32 6, !dbg !342
  %206 = getelementptr inbounds nuw i32, ptr addrspace(271) %7, i32 %205, !dbg !343
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !343
  %208 = and i32 %207, -4, !dbg !344
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 %208, !dbg !345
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !346
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 764, !dbg !347
  %212 = addrspacecast ptr addrspace(271) %211 to ptr, !dbg !348
  call void @Flash_Create(ptr noundef %203, ptr noundef %210, ptr noundef %212) #6, !dbg !349
  %213 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !350
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 720, !dbg !351
  %215 = addrspacecast ptr addrspace(271) %214 to ptr, !dbg !350
  call void @Flash_Play(ptr noundef %215, i32 noundef 1) #6, !dbg !352
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !353
  ret void, !dbg !354
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !355 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !360 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !363 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !366 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !370 dso_local void @TextBox_SetColor(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !373 dso_local void @TextBox_SetUnk80(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !376 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !377 dso_local void @TextBox_SetUnkC(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !380 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !384 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GetWin_Term() local_unnamed_addr #0 !dbg !387 {
  %1 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !390
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 720, !dbg !391
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !390
  tail call void @Flash_Destroy(ptr noundef %3) #6, !dbg !392
  %4 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !393
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !395
  br i1 %5, label %8, label %6, !dbg !396

6:                                                ; preds = %0
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !397
  tail call void @Heap_Free(ptr noundef %7) #6, !dbg !399
  store ptr addrspace(271) null, ptr @gGetWin, align 4, !dbg !400
  br label %8, !dbg !401

8:                                                ; preds = %6, %0
  ret void, !dbg !402
}

; Function Attrs: noimplicitfloat
declare !dbg !403 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !406 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GetWin_Draw() local_unnamed_addr #0 !dbg !409 {
  %1 = alloca %struct.FlashRef, align 4, !DIAssignID !434
    #dbg_assign(i1 poison, !411, !DIExpression(), !434, ptr %1, !DIExpression(), !435)
  %2 = alloca %struct.FlashUv, align 4, !DIAssignID !436
    #dbg_assign(i1 poison, !417, !DIExpression(), !436, ptr %2, !DIExpression(), !435)
  %3 = alloca [64 x i8], align 16, !DIAssignID !437
    #dbg_assign(i1 poison, !426, !DIExpression(), !437, ptr %3, !DIExpression(), !435)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !438
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !439
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !440
  %4 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !441
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 720, !dbg !442
    #dbg_value(ptr addrspace(271) %5, !430, !DIExpression(), !435)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 820, !dbg !443
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !444
    #dbg_value(i32 %7, !432, !DIExpression(), !435)
    #dbg_value(i32 0, !433, !DIExpression(), !435)
    #dbg_value(i32 poison, !433, !DIExpression(), !435)
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !445
  tail call void @Flash_Advance(ptr noundef %8) #6, !dbg !448
    #dbg_value(i32 poison, !433, !DIExpression(), !435)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !449
  store i32 0, ptr %9, align 4, !dbg !450, !DIAssignID !451
    #dbg_assign(i32 0, !417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !451, ptr %9, !DIExpression(), !435)
  %10 = add i32 %7, -1, !dbg !452
  %11 = icmp ult i32 %10, 9, !dbg !452
  %12 = trunc i32 %10 to i16, !dbg !453
  %13 = lshr i16 445, %12, !dbg !453
  %14 = trunc i16 %13 to i1, !dbg !453
  %15 = select i1 %11, i1 %14, i1 false, !dbg !452
  br i1 %15, label %16, label %23, !dbg !452

16:                                               ; preds = %0
  %17 = zext nneg i32 %10 to i64, !dbg !452
  %18 = getelementptr inbounds nuw i32, ptr @switch.table.GetWin_Draw, i64 %17, !dbg !452
  %19 = load i32, ptr %18, align 4, !dbg !452
  %20 = zext nneg i32 %10 to i64, !dbg !452
  %21 = getelementptr inbounds nuw i32, ptr @switch.table.GetWin_Draw.12, i64 %20, !dbg !452
  %22 = load i32, ptr %21, align 4, !dbg !452
  store i32 %19, ptr %9, align 4, !dbg !454, !DIAssignID !456
  br label %23, !dbg !457

23:                                               ; preds = %0, %16
  %24 = phi i32 [ 64, %0 ], [ %22, %16 ], !dbg !458
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !457
  store i32 %24, ptr %25, align 4, !dbg !459, !DIAssignID !460
    #dbg_assign(i32 %24, !417, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !460, ptr %25, !DIExpression(), !435)
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !461
  store i32 512, ptr %26, align 4, !dbg !462, !DIAssignID !463
    #dbg_assign(i32 512, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !463, ptr %26, !DIExpression(), !435)
  store i32 0, ptr %2, align 4, !dbg !464, !DIAssignID !465
    #dbg_assign(i32 0, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !465, ptr %2, !DIExpression(), !435)
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %1) #6, !dbg !466
  call void @Flash_ClipSetUv(ptr noundef %8, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !467
  %27 = add i32 %7, -7, !dbg !468
  %28 = icmp ult i32 %27, 3, !dbg !468
  %29 = zext i1 %28 to i32
  call void @Flash_ClipSetTex(ptr noundef %8, ptr noundef nonnull %1, i32 noundef %29) #6, !dbg !470
  store i32 0, ptr %2, align 4, !dbg !471, !DIAssignID !472
    #dbg_assign(i32 0, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !472, ptr %2, !DIExpression(), !435)
  store i32 0, ptr %9, align 4, !dbg !473, !DIAssignID !474
    #dbg_assign(i32 0, !417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !474, ptr %9, !DIExpression(), !435)
  store i32 64, ptr %26, align 4, !dbg !475, !DIAssignID !476
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !476, ptr %26, !DIExpression(), !435)
  store i32 64, ptr %25, align 4, !dbg !477, !DIAssignID !478
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !478, ptr %25, !DIExpression(), !435)
  switch i32 %7, label %39 [
    i32 0, label %30
    i32 1, label %31
    i32 3, label %32
    i32 4, label %33
    i32 5, label %34
    i32 6, label %35
    i32 8, label %36
    i32 7, label %37
    i32 9, label %38
  ], !dbg !479

30:                                               ; preds = %23
  store i32 64, ptr %2, align 4, !dbg !480, !DIAssignID !482
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !482, ptr %2, !DIExpression(), !435)
  store i32 128, ptr %26, align 4, !dbg !483, !DIAssignID !484
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !484, ptr %26, !DIExpression(), !435)
  br label %39, !dbg !485

31:                                               ; preds = %23
  store i32 128, ptr %2, align 4, !dbg !486, !DIAssignID !487
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !487, ptr %2, !DIExpression(), !435)
  store i32 192, ptr %26, align 4, !dbg !488, !DIAssignID !489
    #dbg_assign(i32 192, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !489, ptr %26, !DIExpression(), !435)
  br label %39, !dbg !490

32:                                               ; preds = %23
  store i32 192, ptr %2, align 4, !dbg !491, !DIAssignID !492
    #dbg_assign(i32 192, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !492, ptr %2, !DIExpression(), !435)
  store i32 256, ptr %26, align 4, !dbg !493, !DIAssignID !494
    #dbg_assign(i32 256, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !494, ptr %26, !DIExpression(), !435)
  br label %39, !dbg !495

33:                                               ; preds = %23
  store i32 64, ptr %9, align 4, !dbg !496, !DIAssignID !497
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !497, ptr %9, !DIExpression(), !435)
  store i32 128, ptr %25, align 4, !dbg !498, !DIAssignID !499
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !499, ptr %25, !DIExpression(), !435)
  br label %39, !dbg !500

34:                                               ; preds = %23
  store i32 64, ptr %9, align 4, !dbg !501, !DIAssignID !502
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !502, ptr %9, !DIExpression(), !435)
  store i32 64, ptr %2, align 4, !dbg !503, !DIAssignID !504
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !504, ptr %2, !DIExpression(), !435)
  store i32 128, ptr %25, align 4, !dbg !505, !DIAssignID !506
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !506, ptr %25, !DIExpression(), !435)
  store i32 128, ptr %26, align 4, !dbg !507, !DIAssignID !508
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !508, ptr %26, !DIExpression(), !435)
  br label %39, !dbg !509

35:                                               ; preds = %23
  store i32 64, ptr %9, align 4, !dbg !510, !DIAssignID !511
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !511, ptr %9, !DIExpression(), !435)
  store i32 128, ptr %25, align 4, !dbg !512, !DIAssignID !513
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !513, ptr %25, !DIExpression(), !435)
  store i32 128, ptr %2, align 4, !dbg !514, !DIAssignID !515
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !515, ptr %2, !DIExpression(), !435)
  store i32 192, ptr %26, align 4, !dbg !516, !DIAssignID !517
    #dbg_assign(i32 192, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !517, ptr %26, !DIExpression(), !435)
  br label %39, !dbg !518

36:                                               ; preds = %23
  store i32 128, ptr %26, align 4, !dbg !519, !DIAssignID !520
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !520, ptr %26, !DIExpression(), !435)
    #dbg_assign(i32 0, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !521, ptr %2, !DIExpression(), !435)
  store i32 128, ptr %25, align 4, !dbg !522, !DIAssignID !523
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !523, ptr %25, !DIExpression(), !435)
  br label %39, !dbg !524

37:                                               ; preds = %23
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !525, ptr %26, !DIExpression(), !435)
  store i32 0, ptr %2, align 4, !dbg !526, !DIAssignID !527
    #dbg_assign(i32 0, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !527, ptr %2, !DIExpression(), !435)
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !528, ptr %25, !DIExpression(), !435)
  br label %39, !dbg !529

38:                                               ; preds = %23
  store i32 64, ptr %9, align 4, !dbg !530, !DIAssignID !531
    #dbg_assign(i32 64, !417, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !531, ptr %9, !DIExpression(), !435)
  store i32 128, ptr %25, align 4, !dbg !532, !DIAssignID !533
    #dbg_assign(i32 128, !417, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !533, ptr %25, !DIExpression(), !435)
  store i32 192, ptr %2, align 4, !dbg !534, !DIAssignID !535
    #dbg_assign(i32 192, !417, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !535, ptr %2, !DIExpression(), !435)
  store i32 256, ptr %26, align 4, !dbg !536, !DIAssignID !537
    #dbg_assign(i32 256, !417, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !537, ptr %26, !DIExpression(), !435)
  br label %39, !dbg !538

39:                                               ; preds = %23, %38, %37, %36, %35, %34, %33, %32, %31, %30
  %40 = icmp ne i32 %7, 8, !dbg !539
  %41 = select i1 %40, ptr @.str.1, ptr @.str.2, !dbg !540
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull %41, ptr noundef nonnull %1) #6, !dbg !541
  call void @Flash_ClipSetUv(ptr noundef %8, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !542
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #6, !dbg !543
  %42 = icmp eq i32 %7, 8, !dbg !544
  %43 = zext i1 %42 to i32, !dbg !544
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %43) #6, !dbg !545
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.1, ptr noundef nonnull %1) #6, !dbg !546
  %44 = zext i1 %40 to i32, !dbg !547
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %44) #6, !dbg !548
    #dbg_value(i32 0, !433, !DIExpression(), !435)
  %45 = icmp eq i32 %7, 6
  %46 = zext i1 %45 to i32
    #dbg_value(i32 0, !433, !DIExpression(), !435)
  %47 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 0) #6, !dbg !549
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !552
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %46) #6, !dbg !553
    #dbg_value(i32 1, !433, !DIExpression(), !435)
  %48 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 1) #6, !dbg !549
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !552
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %46) #6, !dbg !553
    #dbg_value(i32 2, !433, !DIExpression(), !435)
  %49 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 2) #6, !dbg !549
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !552
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %46) #6, !dbg !553
    #dbg_value(i32 3, !433, !DIExpression(), !435)
  %50 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 3) #6, !dbg !549
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !552
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %46) #6, !dbg !553
    #dbg_value(i32 4, !433, !DIExpression(), !435)
  %51 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 4) #6, !dbg !549
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !552
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %46) #6, !dbg !553
    #dbg_value(i32 5, !433, !DIExpression(), !435)
  %52 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 5) #6, !dbg !549
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !552
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %46) #6, !dbg !553
    #dbg_value(i32 6, !433, !DIExpression(), !435)
  %53 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 6) #6, !dbg !549
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !552
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %46) #6, !dbg !553
    #dbg_value(i32 7, !433, !DIExpression(), !435)
  br i1 %45, label %54, label %58, !dbg !554

54:                                               ; preds = %39
  %55 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !556
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 836, !dbg !558
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !558
  call void @Num_Draw(ptr noundef %8, ptr noundef nonnull @.str.3, i32 noundef 0, i32 noundef 7, i32 noundef %57, i32 noundef 32, i32 noundef 32, i32 noundef 0) #6, !dbg !559
  br label %58, !dbg !560

58:                                               ; preds = %54, %39
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #6, !dbg !561
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %43) #6, !dbg !562
  %59 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !563
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 832, !dbg !565
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !565
  %62 = icmp sgt i32 %61, -1, !dbg !566
  br i1 %62, label %63, label %81, !dbg !567

63:                                               ; preds = %58
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #6, !dbg !568
  %64 = load i32, ptr @sPortStoryReward, align 4, !dbg !570
  %65 = icmp sgt i32 %64, -1, !dbg !572
  %66 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !573
  br i1 %65, label %67, label %73, !dbg !574

67:                                               ; preds = %63
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 20, !dbg !575
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 824, !dbg !576
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !576
  %71 = getelementptr inbounds %struct.TextBox, ptr addrspace(271) %68, i32 %70, !dbg !577
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !578
  call void @TextBox_AttachString(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, ptr noundef nonnull @sPortStoryRewardText, ptr noundef %72) #6, !dbg !579
  br label %82, !dbg !579

73:                                               ; preds = %63
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 832, !dbg !580
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !580
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 20, !dbg !581
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 824, !dbg !582
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !582
  %79 = getelementptr inbounds %struct.TextBox, ptr addrspace(271) %76, i32 %78, !dbg !583
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !584
  call void @TextBox_AttachLine(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %75, ptr noundef %80) #6, !dbg !585
  br label %82

81:                                               ; preds = %58
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #6, !dbg !586
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !588
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #6, !dbg !589
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !590
  br label %82

82:                                               ; preds = %67, %73, %81
  %83 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !591
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 720, !dbg !592
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !591
  call void @Flash_Draw(ptr noundef %85) #6, !dbg !593
  %86 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !594
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 836, !dbg !596
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !596
  %89 = icmp sgt i32 %88, -1, !dbg !597
  br i1 %89, label %90, label %128, !dbg !598

90:                                               ; preds = %82
  br i1 %42, label %91, label %102, !dbg !599

91:                                               ; preds = %90
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 840, !dbg !602
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !602
  %94 = icmp eq i32 %93, 0, !dbg !605
  br i1 %94, label %101, label %95, !dbg !606

95:                                               ; preds = %91
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 20, !dbg !607
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 828, !dbg !609
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !609
  %99 = getelementptr inbounds %struct.TextBox, ptr addrspace(271) %96, i32 %98, !dbg !610
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !611
  call void @TextBox_SetLineOffsets(ptr noundef %100, i32 noundef 12, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #6, !dbg !612
  br label %101, !dbg !613

101:                                              ; preds = %91, %95
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #6, !dbg !614
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !615
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #6, !dbg !616
  br label %103, !dbg !617

102:                                              ; preds = %90
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #6, !dbg !616
  br i1 %45, label %121, label %103, !dbg !617

103:                                              ; preds = %101, %102
  %104 = load i32, ptr @sPortStoryReward, align 4, !dbg !619
  %105 = icmp sgt i32 %104, -1, !dbg !622
  %106 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !623
  br i1 %105, label %107, label %113, !dbg !624

107:                                              ; preds = %103
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 20, !dbg !625
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 828, !dbg !626
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !626
  %111 = getelementptr inbounds %struct.TextBox, ptr addrspace(271) %108, i32 %110, !dbg !627
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !628
  call void @TextBox_AttachString(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sPortStoryRewardText, i64 384), ptr noundef %112) #6, !dbg !629
  br label %121, !dbg !629

113:                                              ; preds = %103
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 836, !dbg !630
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !630
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 20, !dbg !631
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 828, !dbg !632
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !632
  %119 = getelementptr inbounds %struct.TextBox, ptr addrspace(271) %116, i32 %118, !dbg !633
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !634
  call void @TextBox_AttachLine(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %115, ptr noundef %120) #6, !dbg !635
  br label %121

121:                                              ; preds = %107, %113, %102
  %122 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !636
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 20, !dbg !637
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 828, !dbg !638
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !638
  %126 = getelementptr inbounds %struct.TextBox, ptr addrspace(271) %123, i32 %125, !dbg !636
  %127 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !639
  call void @TextBox_SetLineOffsets(ptr noundef %127, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #6, !dbg !640
  br label %129, !dbg !641

128:                                              ; preds = %82
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #6, !dbg !642
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %46) #6, !dbg !644
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #6, !dbg !645
  call void @Flash_ClipSetFlags(ptr noundef %8, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !646
  br label %129

129:                                              ; preds = %128, %121
  call void @Font_FlushAll() #6, !dbg !647
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !648
  ret void, !dbg !649
}

; Function Attrs: noimplicitfloat
declare !dbg !650 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !651 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !656 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !660 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !671 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !674 dso_local void @TextBox_AttachString(ptr noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !682 dso_local void @TextBox_SetLineOffsets(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !685 dso_local void @Font_FlushAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GetWin_Open() local_unnamed_addr #0 !dbg !686 {
  %1 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !687
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 720, !dbg !688
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !687
  tail call void @Flash_GotoLabel(ptr noundef %3, ptr noundef nonnull @.str.9, i32 noundef 1) #6, !dbg !689
  %4 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !690
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 844, !dbg !691
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !691
  %7 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef %6) #6, !dbg !692
  ret void, !dbg !693
}

; Function Attrs: noimplicitfloat
declare !dbg !694 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !697 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GetWin_Close() local_unnamed_addr #0 !dbg !701 {
  %1 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !702
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 720, !dbg !703
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !702
  tail call void @Flash_GotoLabel(ptr noundef %3, ptr noundef nonnull @.str.10, i32 noundef 1) #6, !dbg !704
  ret void, !dbg !705
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GetWin_Next() local_unnamed_addr #0 !dbg !706 {
  %1 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !707
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 720, !dbg !708
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !707
  tail call void @Flash_GotoLabel(ptr noundef %3, ptr noundef nonnull @.str.11, i32 noundef 1) #6, !dbg !709
  %4 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !710
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 844, !dbg !711
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !711
  %7 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef %6) #6, !dbg !712
  ret void, !dbg !713
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @GetWin_IsAnimating() local_unnamed_addr #3 !dbg !714 {
  %1 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !717
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 732, !dbg !719
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !719
  %4 = and i32 %3, 1, !dbg !720
  ret i32 %4, !dbg !721
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @GetWin_Setup(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !722 {
    #dbg_value(i32 %0, !726, !DIExpression(), !731)
    #dbg_value(i32 %1, !727, !DIExpression(), !731)
  store i32 -1, ptr @sPortStoryReward, align 4, !dbg !732
  %3 = icmp eq i32 %0, 8, !dbg !733
  %4 = icmp sgt i32 %1, 255
  %5 = and i1 %3, %4, !dbg !735
  br i1 %5, label %6, label %14, !dbg !735

6:                                                ; preds = %2
  %7 = add nsw i32 %1, -256, !dbg !736
  %8 = tail call i32 @Port_StoryRewardText(i32 noundef %7, i32 noundef 0, ptr noundef nonnull @sPortStoryRewardText, i32 noundef 192) #6, !dbg !737
  %9 = icmp eq i32 %8, 0, !dbg !738
  br i1 %9, label %39, label %10, !dbg !739

10:                                               ; preds = %6
  %11 = tail call i32 @Port_StoryRewardText(i32 noundef %7, i32 noundef 1, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sPortStoryRewardText, i64 384), i32 noundef 192) #6, !dbg !740
  %12 = icmp eq i32 %11, 0, !dbg !741
  br i1 %12, label %39, label %13, !dbg !742

13:                                               ; preds = %10
  store i32 %7, ptr @sPortStoryReward, align 4, !dbg !743
  br label %39, !dbg !744

14:                                               ; preds = %2
  %15 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !745
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 832, !dbg !746
  store i32 -1, ptr addrspace(271) %16, align 4, !dbg !747
  %17 = tail call i32 @llvm.abs.i32(i32 %1, i1 true), !dbg !748
  %18 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !749
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 836, !dbg !750
  store i32 %17, ptr addrspace(271) %19, align 4, !dbg !751
  %20 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !752
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 840, !dbg !753
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !754
  %22 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !755
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 828, !dbg !756
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !757
  %24 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !758
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 824, !dbg !759
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !760
  switch i32 %0, label %38 [
    i32 2, label %26
    i32 7, label %36
  ], !dbg !761

26:                                               ; preds = %14
  %27 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !762
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 816, !dbg !763
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !763
  %30 = getelementptr inbounds %struct.GetWinItem, ptr addrspace(271) %29, i32 %1, !dbg !762
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !764
    #dbg_value(i8 %31, !728, !DIExpression(), !765)
    #dbg_value(i32 5, !726, !DIExpression(), !731)
  %32 = icmp eq i8 %31, 1, !dbg !766
  %33 = select i1 %32, i32 4, i32 5, !dbg !768
    #dbg_value(i32 %33, !726, !DIExpression(), !731)
  %34 = icmp eq i8 %31, 0, !dbg !769
  %35 = select i1 %34, i32 3, i32 %33, !dbg !771
    #dbg_value(i32 %35, !726, !DIExpression(), !731)
  br label %133, !dbg !772

36:                                               ; preds = %14
  %37 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !773
  br label %133, !dbg !776

38:                                               ; preds = %14
  br i1 %3, label %61, label %112, !dbg !777

39:                                               ; preds = %13, %10, %6
  %40 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !745
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 832, !dbg !746
  store i32 -1, ptr addrspace(271) %41, align 4, !dbg !779
  %42 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !749
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 836, !dbg !750
  store i32 %1, ptr addrspace(271) %43, align 4, !dbg !780
  %44 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !752
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 840, !dbg !753
  store i32 0, ptr addrspace(271) %45, align 4, !dbg !781
  %46 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !755
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 828, !dbg !756
  store i32 0, ptr addrspace(271) %47, align 4, !dbg !782
  %48 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !758
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 824, !dbg !759
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !783
  %50 = load i32, ptr @sPortStoryReward, align 4, !dbg !784
  %51 = icmp sgt i32 %50, -1, !dbg !787
  br i1 %51, label %52, label %61, !dbg !788

52:                                               ; preds = %39
  %53 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !789
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 820, !dbg !791
  store i32 8, ptr addrspace(271) %54, align 4, !dbg !792
  %55 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !793
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 844, !dbg !794
  store i32 8, ptr addrspace(271) %56, align 4, !dbg !795
  %57 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !796
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 836, !dbg !797
  store i32 0, ptr addrspace(271) %58, align 4, !dbg !798
  %59 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !799
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 832, !dbg !800
  store i32 0, ptr addrspace(271) %60, align 4, !dbg !801
  br label %139, !dbg !802

61:                                               ; preds = %38, %39
  %62 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !803
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 844, !dbg !804
  store i32 8, ptr addrspace(271) %63, align 4, !dbg !805
  %64 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !806
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 836, !dbg !807
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !808
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 832, !dbg !809
  store i32 %66, ptr addrspace(271) %67, align 4, !dbg !810
  %68 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !811
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 832, !dbg !813
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !813
  %71 = icmp slt i32 %70, 3, !dbg !814
  br i1 %71, label %86, label %72, !dbg !815

72:                                               ; preds = %61
  %73 = icmp samesign ult i32 %70, 7, !dbg !816
  br i1 %73, label %86, label %74, !dbg !818

74:                                               ; preds = %72
  %75 = icmp samesign ult i32 %70, 14
  br i1 %75, label %86, label %76, !dbg !819

76:                                               ; preds = %74
  %77 = icmp samesign ult i32 %70, 19
  br i1 %77, label %86, label %78, !dbg !821

78:                                               ; preds = %76
  %79 = icmp samesign ult i32 %70, 35
  br i1 %79, label %86, label %80, !dbg !823

80:                                               ; preds = %78
  %81 = icmp samesign ult i32 %70, 40
  br i1 %81, label %86, label %82, !dbg !825

82:                                               ; preds = %80
  %83 = icmp samesign ult i32 %70, 44
  br i1 %83, label %86, label %84, !dbg !827

84:                                               ; preds = %82
  %85 = icmp samesign ult i32 %70, 48
  br i1 %85, label %86, label %88, !dbg !829

86:                                               ; preds = %84, %82, %80, %78, %76, %74, %72, %61
  %87 = phi i32 [ 0, %61 ], [ 2, %74 ], [ 4, %78 ], [ 6, %82 ], [ 5, %80 ], [ 3, %76 ], [ 1, %72 ], [ 7, %84 ]
  store i32 %87, ptr addrspace(271) %69, align 4, !dbg !831
  br label %88, !dbg !832

88:                                               ; preds = %86, %84
  %89 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !832
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 824, !dbg !833
  store i32 3, ptr addrspace(271) %90, align 4, !dbg !834
  %91 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !835
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 828, !dbg !836
  store i32 4, ptr addrspace(271) %92, align 4, !dbg !837
  %93 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !838
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 836, !dbg !839
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !840
  %96 = add nsw i32 %95, 8, !dbg !841
  store i32 %96, ptr addrspace(271) %94, align 4, !dbg !842
  %97 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !843
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 824, !dbg !845
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !845
  %100 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %97, i32 %99, !dbg !843
  %101 = load ptr addrspace(271), ptr addrspace(271) %100, align 4, !dbg !843
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 836, !dbg !846
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !846
  %104 = getelementptr i32, ptr addrspace(271) %101, i32 %103, !dbg !847
  %105 = getelementptr i8, ptr addrspace(271) %104, i32 4, !dbg !847
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !847
  %107 = and i32 %106, -4, !dbg !848
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 %107, !dbg !849
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !850
  %110 = tail call i32 @Font_CountLines(ptr noundef %109) #6, !dbg !851
  %111 = icmp sgt i32 %110, 0, !dbg !852
  br i1 %111, label %139, label %146, !dbg !853

112:                                              ; preds = %38
  switch i32 %0, label %146 [
    i32 0, label %113
    i32 6, label %139
    i32 1, label %121
    i32 9, label %127
  ], !dbg !854

113:                                              ; preds = %112
  %114 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !856
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 836, !dbg !858
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !859
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 832, !dbg !860
  store i32 %116, ptr addrspace(271) %117, align 4, !dbg !861
  %118 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !862
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 824, !dbg !863
  store i32 0, ptr addrspace(271) %119, align 4, !dbg !864
  %120 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !865
  br label %133, !dbg !866

121:                                              ; preds = %112
  %122 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !867
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 836, !dbg !871
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !872
  %125 = add nsw i32 %124, 56, !dbg !873
  store i32 %125, ptr addrspace(271) %123, align 4, !dbg !874
  %126 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !875
  br label %133, !dbg !876

127:                                              ; preds = %112
  %128 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !877
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 836, !dbg !880
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !881
  %131 = add nsw i32 %130, 91, !dbg !882
  store i32 %131, ptr addrspace(271) %129, align 4, !dbg !883
  %132 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !884
  br label %133, !dbg !885

133:                                              ; preds = %36, %113, %121, %127, %26
  %134 = phi ptr addrspace(271) [ %27, %26 ], [ %132, %127 ], [ %126, %121 ], [ %120, %113 ], [ %37, %36 ]
  %135 = phi i32 [ 2, %26 ], [ 4, %127 ], [ 3, %121 ], [ 1, %113 ], [ 3, %36 ]
  %136 = phi i32 [ 6, %26 ], [ 8, %127 ], [ 7, %121 ], [ 7, %113 ], [ 7, %36 ]
  %137 = phi i32 [ %35, %26 ], [ 9, %127 ], [ 1, %121 ], [ 0, %113 ], [ 7, %36 ]
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 828, !dbg !886
  store i32 %135, ptr addrspace(271) %138, align 4, !dbg !886
  br label %139, !dbg !886

139:                                              ; preds = %88, %112, %133, %52
  %140 = phi i32 [ 824, %52 ], [ 840, %88 ], [ 844, %112 ], [ 844, %133 ]
  %141 = phi i32 [ 3, %52 ], [ 1, %88 ], [ %0, %112 ], [ %136, %133 ]
  %142 = phi i32 [ 828, %52 ], [ 820, %88 ], [ 820, %112 ], [ 820, %133 ]
  %143 = phi i32 [ 4, %52 ], [ 8, %88 ], [ %0, %112 ], [ %137, %133 ]
  %144 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !886
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 %140, !dbg !886
  store i32 %141, ptr addrspace(271) %145, align 4, !dbg !886
  br label %146, !dbg !731

146:                                              ; preds = %139, %88, %112
  %147 = phi i32 [ 820, %112 ], [ 820, %88 ], [ %142, %139 ]
  %148 = phi i32 [ %0, %112 ], [ 8, %88 ], [ %143, %139 ]
  %149 = load ptr addrspace(271), ptr @gGetWin, align 4, !dbg !731
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 %147, !dbg !731
  store i32 %148, ptr addrspace(271) %150, align 4, !dbg !731
  ret void, !dbg !887
}

; Function Attrs: noimplicitfloat
declare !dbg !888 dso_local i32 @Port_StoryRewardText(i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !891 dso_local i32 @Font_CountLines(ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!154, !155, !156, !157, !158, !159, !160}
!llvm.ident = !{!161}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gGetWin", scope: !2, file: !16, line: 39, type: !75, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/view_a.c", directory: "/src")
!4 = !{!5, !6, !10}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !12)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !{!0, !14, !21, !26, !28, !33, !38, !43, !48, !50, !52, !54, !59, !64, !72}
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !16, line: 144, type: !17, isLocal: true, isDefinition: true)
!16 = !DIFile(filename: "src/battle/view_a.c", directory: "/src")
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 80, elements: !19)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!19 = !{!20}
!20 = !DISubrange(count: 10)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !16, line: 202, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 152, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 19)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !16, line: 202, type: !23, isLocal: true, isDefinition: true)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !16, line: 210, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 112, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 14)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !16, line: 218, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 160, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 20)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !16, line: 222, type: !40, isLocal: true, isDefinition: true)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 128, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 16)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !16, line: 229, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 120, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 15)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !16, line: 241, type: !45, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !16, line: 244, type: !40, isLocal: true, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !16, line: 264, type: !17, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !16, line: 270, type: !56, isLocal: true, isDefinition: true)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 88, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 11)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !16, line: 275, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 96, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 12)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(name: "sPortStoryRewardText", scope: !2, file: !16, line: 45, type: !66, isLocal: true, isDefinition: true)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 6144, elements: !69)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !8, line: 16, baseType: !68)
!68 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!69 = !{!70, !71}
!70 = !DISubrange(count: 2)
!71 = !DISubrange(count: 192)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(name: "sPortStoryReward", scope: !2, file: !16, line: 44, type: !74, isLocal: true, isDefinition: true)
!74 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "GetWin", file: !77, line: 129, baseType: !78)
!77 = !DIFile(filename: "include/battle/view_a.h", directory: "/src")
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GetWin", file: !77, line: 116, size: 6784, elements: !79)
!79 = !{!80, !84, !117, !133, !137, !147, !148, !149, !150, !151, !152, !153}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !78, file: !77, line: 117, baseType: !81, size: 160)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 160, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 5)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !78, file: !77, line: 118, baseType: !85, size: 5600, offset: 160)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 5600, elements: !82)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBox", file: !77, line: 84, baseType: !87)
!87 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBox", file: !77, line: 69, size: 1120, elements: !88)
!88 = !{!89, !91, !92, !93, !94, !95, !99, !103, !104, !106, !110, !111, !115, !116}
!89 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !87, file: !77, line: 70, baseType: !90, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !74)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !87, file: !77, line: 71, baseType: !5, size: 32, offset: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !87, file: !77, line: 72, baseType: !90, size: 32, offset: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !87, file: !77, line: 73, baseType: !90, size: 32, offset: 96)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !87, file: !77, line: 74, baseType: !90, size: 32, offset: 128)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !87, file: !77, line: 75, baseType: !96, size: 224, offset: 160)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 224, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 28)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !87, file: !77, line: 76, baseType: !100, size: 32, offset: 384)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 32, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 4)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !87, file: !77, line: 77, baseType: !100, size: 32, offset: 416)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "rect", scope: !87, file: !77, line: 78, baseType: !105, size: 128, offset: 448)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 128, elements: !101)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !87, file: !77, line: 79, baseType: !107, size: 64, offset: 576)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 64, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 8)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !87, file: !77, line: 80, baseType: !90, size: 32, offset: 640)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !87, file: !77, line: 81, baseType: !112, size: 352, offset: 672)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 352, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 44)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !87, file: !77, line: 82, baseType: !90, size: 32, offset: 1024)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !87, file: !77, line: 83, baseType: !107, size: 64, offset: 1056)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !78, file: !77, line: 119, baseType: !118, size: 352, offset: 5760)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 352, elements: !131)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "Flash", file: !77, line: 30, baseType: !120)
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Flash", file: !77, line: 26, size: 352, elements: !121)
!121 = !{!122, !126, !127}
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !120, file: !77, line: 27, baseType: !123, size: 96)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 96, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 3)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !120, file: !77, line: 28, baseType: !90, size: 32, offset: 96)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !120, file: !77, line: 29, baseType: !128, size: 224, offset: 128)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 224, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 7)
!131 = !{!132}
!132 = !DISubrange(count: 1)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !78, file: !77, line: 120, baseType: !134, size: 416, offset: 6112)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 416, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 13)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !78, file: !77, line: 121, baseType: !138, size: 32, offset: 6528)
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 32)
!139 = !DIDerivedType(tag: DW_TAG_typedef, name: "GetWinItem", file: !77, line: 114, baseType: !140)
!140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GetWinItem", file: !77, line: 111, size: 320, elements: !141)
!141 = !{!142, !143}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !140, file: !77, line: 112, baseType: !7, size: 8)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !140, file: !77, line: 113, baseType: !144, size: 312, offset: 8)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 312, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 39)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !78, file: !77, line: 122, baseType: !90, size: 32, offset: 6560)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "box1", scope: !78, file: !77, line: 123, baseType: !90, size: 32, offset: 6592)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "box2", scope: !78, file: !77, line: 124, baseType: !90, size: 32, offset: 6624)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "line1", scope: !78, file: !77, line: 125, baseType: !90, size: 32, offset: 6656)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "line2", scope: !78, file: !77, line: 126, baseType: !90, size: 32, offset: 6688)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "tall", scope: !78, file: !77, line: 127, baseType: !90, size: 32, offset: 6720)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !78, file: !77, line: 128, baseType: !90, size: 32, offset: 6752)
!154 = !{i32 7, !"Dwarf Version", i32 4}
!155 = !{i32 2, !"Debug Info Version", i32 3}
!156 = !{i32 1, !"wchar_size", i32 2}
!157 = !{i32 8, !"PIC Level", i32 2}
!158 = !{i32 7, !"uwtable", i32 2}
!159 = !{i32 1, !"MaxTLSAlign", i32 65536}
!160 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!161 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!162 = distinct !DISubprogram(name: "GetWin_Init", scope: !16, file: !16, line: 49, type: !163, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !166, keyInstructions: true)
!163 = !DISubroutineType(types: !164)
!164 = !{null, !165, !90}
!165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!166 = !{!167, !168, !169, !176}
!167 = !DILocalVariable(name: "pack", arg: 1, scope: !162, file: !16, line: 49, type: !165)
!168 = !DILocalVariable(name: "lang", arg: 2, scope: !162, file: !16, line: 49, type: !90)
!169 = !DILocalVariable(name: "res", scope: !162, file: !16, line: 50, type: !170)
!170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !171, size: 32)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashTexRes", file: !77, line: 55, baseType: !172)
!172 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashTexRes", file: !77, line: 52, size: 160, elements: !173)
!173 = !{!174, !175}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !172, file: !77, line: 53, baseType: !105, size: 128)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !172, file: !77, line: 54, baseType: !6, size: 32, offset: 128)
!176 = !DILocalVariable(name: "i", scope: !162, file: !16, line: 51, type: !90)
!177 = distinct !DIAssignID()
!178 = !DILocation(line: 0, scope: !162)
!179 = !DILocation(line: 50, column: 5, scope: !162)
!180 = distinct !DIAssignID()
!181 = !DILocation(line: 53, column: 15, scope: !162, atomGroup: 2, atomRank: 3)
!182 = !DILocation(line: 53, column: 15, scope: !162, atomGroup: 2, atomRank: 2)
!183 = !DILocation(line: 53, column: 13, scope: !162, atomGroup: 2, atomRank: 1)
!184 = !DILocation(line: 54, column: 5, scope: !162)
!185 = !DILocation(line: 56, column: 37, scope: !162)
!186 = !DILocation(line: 56, column: 70, scope: !162)
!187 = !DILocation(line: 56, column: 111, scope: !162)
!188 = !DILocation(line: 56, column: 66, scope: !162, atomGroup: 3, atomRank: 2)
!189 = !DILocation(line: 56, column: 9, scope: !162, atomGroup: 3, atomRank: 1)
!190 = distinct !DIAssignID()
!191 = !DILocation(line: 57, column: 31, scope: !162)
!192 = !DILocation(line: 57, column: 5, scope: !162)
!193 = !DILocation(line: 58, column: 23, scope: !162)
!194 = !DILocation(line: 58, column: 28, scope: !162)
!195 = !DILocation(line: 58, column: 28, scope: !162, atomGroup: 4, atomRank: 2)
!196 = !DILocation(line: 58, column: 5, scope: !162)
!197 = !DILocation(line: 58, column: 14, scope: !162)
!198 = !DILocation(line: 58, column: 21, scope: !162, atomGroup: 4, atomRank: 1)
!199 = !DILocation(line: 59, column: 24, scope: !162)
!200 = !DILocation(line: 59, column: 29, scope: !162)
!201 = !DILocation(line: 59, column: 33, scope: !162, atomGroup: 5, atomRank: 2)
!202 = !DILocation(line: 59, column: 5, scope: !162)
!203 = !DILocation(line: 59, column: 22, scope: !162, atomGroup: 5, atomRank: 1)
!204 = !DILocation(line: 60, column: 23, scope: !162)
!205 = !DILocation(line: 60, column: 28, scope: !162)
!206 = !DILocation(line: 60, column: 32, scope: !162, atomGroup: 6, atomRank: 2)
!207 = !DILocation(line: 60, column: 5, scope: !162)
!208 = !DILocation(line: 60, column: 21, scope: !162, atomGroup: 6, atomRank: 1)
!209 = !DILocation(line: 61, column: 23, scope: !162)
!210 = !DILocation(line: 61, column: 28, scope: !162)
!211 = !DILocation(line: 61, column: 32, scope: !162, atomGroup: 7, atomRank: 2)
!212 = !DILocation(line: 61, column: 5, scope: !162)
!213 = !DILocation(line: 61, column: 21, scope: !162, atomGroup: 7, atomRank: 1)
!214 = !DILocation(line: 63, column: 70, scope: !162)
!215 = !DILocation(line: 63, column: 111, scope: !162)
!216 = !DILocation(line: 63, column: 66, scope: !162, atomGroup: 8, atomRank: 2)
!217 = !DILocation(line: 63, column: 9, scope: !162, atomGroup: 8, atomRank: 1)
!218 = distinct !DIAssignID()
!219 = !DILocation(line: 64, column: 31, scope: !162)
!220 = !DILocation(line: 64, column: 5, scope: !162)
!221 = !DILocation(line: 65, column: 23, scope: !162)
!222 = !DILocation(line: 65, column: 28, scope: !162)
!223 = !DILocation(line: 65, column: 32, scope: !162, atomGroup: 9, atomRank: 2)
!224 = !DILocation(line: 65, column: 5, scope: !162)
!225 = !DILocation(line: 65, column: 21, scope: !162, atomGroup: 9, atomRank: 1)
!226 = !DILocation(line: 66, column: 23, scope: !162)
!227 = !DILocation(line: 66, column: 28, scope: !162)
!228 = !DILocation(line: 66, column: 28, scope: !162, atomGroup: 10, atomRank: 2)
!229 = !DILocation(line: 66, column: 5, scope: !162)
!230 = !DILocation(line: 66, column: 21, scope: !162, atomGroup: 10, atomRank: 1)
!231 = !DILocation(line: 67, column: 23, scope: !162)
!232 = !DILocation(line: 67, column: 28, scope: !162)
!233 = !DILocation(line: 67, column: 32, scope: !162, atomGroup: 11, atomRank: 2)
!234 = !DILocation(line: 67, column: 5, scope: !162)
!235 = !DILocation(line: 67, column: 21, scope: !162, atomGroup: 11, atomRank: 1)
!236 = !DILocation(line: 69, column: 70, scope: !162)
!237 = !DILocation(line: 69, column: 111, scope: !162)
!238 = !DILocation(line: 69, column: 66, scope: !162, atomGroup: 12, atomRank: 2)
!239 = !DILocation(line: 69, column: 9, scope: !162, atomGroup: 12, atomRank: 1)
!240 = distinct !DIAssignID()
!241 = !DILocation(line: 70, column: 31, scope: !162)
!242 = !DILocation(line: 70, column: 5, scope: !162)
!243 = !DILocation(line: 71, column: 23, scope: !162)
!244 = !DILocation(line: 71, column: 28, scope: !162)
!245 = !DILocation(line: 71, column: 32, scope: !162, atomGroup: 13, atomRank: 2)
!246 = !DILocation(line: 71, column: 5, scope: !162)
!247 = !DILocation(line: 71, column: 21, scope: !162, atomGroup: 13, atomRank: 1)
!248 = !DILocation(line: 72, column: 24, scope: !162)
!249 = !DILocation(line: 72, column: 29, scope: !162)
!250 = !DILocation(line: 72, column: 33, scope: !162, atomGroup: 14, atomRank: 2)
!251 = !DILocation(line: 72, column: 5, scope: !162)
!252 = !DILocation(line: 72, column: 22, scope: !162, atomGroup: 14, atomRank: 1)
!253 = !DILocation(line: 73, column: 24, scope: !162)
!254 = !DILocation(line: 73, column: 29, scope: !162)
!255 = !DILocation(line: 73, column: 29, scope: !162, atomGroup: 15, atomRank: 2)
!256 = !DILocation(line: 73, column: 5, scope: !162)
!257 = !DILocation(line: 73, column: 22, scope: !162, atomGroup: 15, atomRank: 1)
!258 = !DILocation(line: 75, column: 70, scope: !162)
!259 = !DILocation(line: 75, column: 111, scope: !162)
!260 = !DILocation(line: 75, column: 66, scope: !162, atomGroup: 16, atomRank: 2)
!261 = !DILocation(line: 75, column: 9, scope: !162, atomGroup: 16, atomRank: 1)
!262 = distinct !DIAssignID()
!263 = !DILocation(line: 76, column: 31, scope: !162)
!264 = !DILocation(line: 76, column: 5, scope: !162)
!265 = !DILocation(line: 77, column: 23, scope: !162)
!266 = !DILocation(line: 77, column: 28, scope: !162)
!267 = !DILocation(line: 77, column: 28, scope: !162, atomGroup: 17, atomRank: 2)
!268 = !DILocation(line: 77, column: 5, scope: !162)
!269 = !DILocation(line: 77, column: 21, scope: !162, atomGroup: 17, atomRank: 1)
!270 = !DILocation(line: 79, column: 83, scope: !162)
!271 = !DILocation(line: 79, column: 124, scope: !162)
!272 = !DILocation(line: 79, column: 79, scope: !162, atomGroup: 18, atomRank: 2)
!273 = !DILocation(line: 79, column: 5, scope: !162)
!274 = !DILocation(line: 79, column: 22, scope: !162, atomGroup: 18, atomRank: 1)
!275 = !DILocation(line: 80, column: 83, scope: !162)
!276 = !DILocation(line: 80, column: 124, scope: !162)
!277 = !DILocation(line: 80, column: 79, scope: !162, atomGroup: 19, atomRank: 2)
!278 = !DILocation(line: 80, column: 5, scope: !162)
!279 = !DILocation(line: 80, column: 22, scope: !162, atomGroup: 19, atomRank: 1)
!280 = !DILocation(line: 81, column: 83, scope: !162)
!281 = !DILocation(line: 81, column: 124, scope: !162)
!282 = !DILocation(line: 81, column: 79, scope: !162, atomGroup: 20, atomRank: 2)
!283 = !DILocation(line: 81, column: 5, scope: !162)
!284 = !DILocation(line: 81, column: 22, scope: !162, atomGroup: 20, atomRank: 1)
!285 = !DILocation(line: 82, column: 83, scope: !162)
!286 = !DILocation(line: 82, column: 125, scope: !162)
!287 = !DILocation(line: 82, column: 79, scope: !162, atomGroup: 21, atomRank: 2)
!288 = !DILocation(line: 82, column: 5, scope: !162)
!289 = !DILocation(line: 82, column: 22, scope: !162, atomGroup: 21, atomRank: 1)
!290 = !DILocation(line: 83, column: 83, scope: !162)
!291 = !DILocation(line: 83, column: 125, scope: !162)
!292 = !DILocation(line: 83, column: 79, scope: !162, atomGroup: 22, atomRank: 2)
!293 = !DILocation(line: 83, column: 5, scope: !162)
!294 = !DILocation(line: 83, column: 22, scope: !162, atomGroup: 22, atomRank: 1)
!295 = !DILocation(line: 85, column: 19, scope: !162)
!296 = !DILocation(line: 85, column: 28, scope: !162)
!297 = !DILocation(line: 85, column: 18, scope: !162)
!298 = !DILocation(line: 85, column: 36, scope: !162)
!299 = !DILocation(line: 85, column: 5, scope: !162)
!300 = !DILocation(line: 86, column: 19, scope: !162)
!301 = !DILocation(line: 86, column: 18, scope: !162)
!302 = !DILocation(line: 86, column: 36, scope: !162)
!303 = !DILocation(line: 86, column: 5, scope: !162)
!304 = !DILocation(line: 87, column: 19, scope: !162)
!305 = !DILocation(line: 87, column: 18, scope: !162)
!306 = !DILocation(line: 87, column: 36, scope: !162)
!307 = !DILocation(line: 87, column: 5, scope: !162)
!308 = !DILocation(line: 88, column: 19, scope: !162)
!309 = !DILocation(line: 88, column: 18, scope: !162)
!310 = !DILocation(line: 88, column: 36, scope: !162)
!311 = !DILocation(line: 88, column: 5, scope: !162)
!312 = !DILocation(line: 89, column: 19, scope: !162)
!313 = !DILocation(line: 89, column: 18, scope: !162)
!314 = !DILocation(line: 89, column: 36, scope: !162)
!315 = !DILocation(line: 89, column: 5, scope: !162)
!316 = !DILocation(line: 90, column: 23, scope: !162)
!317 = !DILocation(line: 90, column: 22, scope: !162)
!318 = !DILocation(line: 90, column: 5, scope: !162)
!319 = !DILocation(line: 93, column: 27, scope: !320)
!320 = distinct !DILexicalBlock(scope: !321, file: !16, line: 92, column: 29)
!321 = distinct !DILexicalBlock(scope: !162, file: !16, line: 92, column: 5)
!322 = !DILocation(line: 93, column: 36, scope: !320)
!323 = !DILocation(line: 93, column: 26, scope: !320)
!324 = !DILocation(line: 93, column: 9, scope: !320)
!325 = !DILocation(line: 94, column: 27, scope: !320)
!326 = !DILocation(line: 94, column: 36, scope: !320)
!327 = !DILocation(line: 94, column: 26, scope: !320)
!328 = !DILocation(line: 94, column: 9, scope: !320)
!329 = !DILocation(line: 95, column: 26, scope: !320)
!330 = !DILocation(line: 95, column: 35, scope: !320)
!331 = !DILocation(line: 95, column: 25, scope: !320)
!332 = !DILocation(line: 95, column: 9, scope: !320)
!333 = !DILocation(line: 98, column: 81, scope: !162)
!334 = !DILocation(line: 98, column: 123, scope: !162)
!335 = !DILocation(line: 98, column: 77, scope: !162, atomGroup: 28, atomRank: 2)
!336 = !DILocation(line: 98, column: 5, scope: !162)
!337 = !DILocation(line: 98, column: 14, scope: !162)
!338 = !DILocation(line: 98, column: 20, scope: !162, atomGroup: 28, atomRank: 1)
!339 = !DILocation(line: 99, column: 18, scope: !162)
!340 = !DILocation(line: 99, column: 27, scope: !162)
!341 = !DILocation(line: 99, column: 130, scope: !162)
!342 = !DILocation(line: 99, column: 125, scope: !162)
!343 = !DILocation(line: 99, column: 93, scope: !162)
!344 = !DILocation(line: 99, column: 150, scope: !162)
!345 = !DILocation(line: 99, column: 89, scope: !162)
!346 = !DILocation(line: 99, column: 34, scope: !162)
!347 = !DILocation(line: 99, column: 168, scope: !162)
!348 = !DILocation(line: 99, column: 159, scope: !162)
!349 = !DILocation(line: 99, column: 5, scope: !162)
!350 = !DILocation(line: 100, column: 16, scope: !162)
!351 = !DILocation(line: 100, column: 25, scope: !162)
!352 = !DILocation(line: 100, column: 5, scope: !162)
!353 = !DILocation(line: 101, column: 1, scope: !162)
!354 = !DILocation(line: 101, column: 1, scope: !162, atomGroup: 29, atomRank: 1)
!355 = !DISubprogram(name: "Heap_Alloc", scope: !356, file: !356, line: 23, type: !357, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!356 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!357 = !DISubroutineType(types: !358)
!358 = !{!359, !90, !11, !90, !90}
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!360 = !DISubprogram(name: "memset", scope: !16, file: !16, line: 15, type: !361, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!361 = !DISubroutineType(types: !362)
!362 = !{!359, !359, !90, !11}
!363 = !DISubprogram(name: "Res_RelocateOffsets", scope: !16, file: !16, line: 18, type: !364, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!364 = !DISubroutineType(types: !365)
!365 = !{null, !359, !359, !359}
!366 = !DISubprogram(name: "TextBox_Init", scope: !77, file: !77, line: 86, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!367 = !DISubroutineType(types: !368)
!368 = !{null, !369, !359, !11}
!369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !86, size: 64)
!370 = !DISubprogram(name: "TextBox_SetColor", scope: !77, file: !77, line: 91, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!371 = !DISubroutineType(types: !372)
!372 = !{null, !369, !11}
!373 = !DISubprogram(name: "TextBox_SetUnk80", scope: !77, file: !77, line: 88, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DISubroutineType(types: !375)
!375 = !{null, !369, !90}
!376 = !DISubprogram(name: "TextBox_SetUnk50", scope: !77, file: !77, line: 87, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!377 = !DISubprogram(name: "TextBox_SetUnkC", scope: !77, file: !77, line: 89, type: !378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !369, !90, !90}
!380 = !DISubprogram(name: "Flash_Create", scope: !16, file: !16, line: 19, type: !381, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!381 = !DISubroutineType(types: !382)
!382 = !{null, !383, !359, !359}
!383 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 64)
!384 = !DISubprogram(name: "Flash_Play", scope: !16, file: !16, line: 23, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!385 = !DISubroutineType(types: !386)
!386 = !{null, !383, !90}
!387 = distinct !DISubprogram(name: "GetWin_Term", scope: !16, file: !16, line: 104, type: !388, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!388 = !DISubroutineType(types: !389)
!389 = !{null}
!390 = !DILocation(line: 105, column: 19, scope: !387)
!391 = !DILocation(line: 105, column: 28, scope: !387)
!392 = !DILocation(line: 105, column: 5, scope: !387)
!393 = !DILocation(line: 106, column: 9, scope: !394)
!394 = distinct !DILexicalBlock(scope: !387, file: !16, line: 106, column: 9)
!395 = !DILocation(line: 106, column: 17, scope: !394, atomGroup: 1, atomRank: 2)
!396 = !DILocation(line: 106, column: 17, scope: !394, atomGroup: 1, atomRank: 1)
!397 = !DILocation(line: 107, column: 19, scope: !398)
!398 = distinct !DILexicalBlock(scope: !394, file: !16, line: 106, column: 23)
!399 = !DILocation(line: 107, column: 9, scope: !398)
!400 = !DILocation(line: 108, column: 17, scope: !398, atomGroup: 2, atomRank: 1)
!401 = !DILocation(line: 109, column: 5, scope: !398)
!402 = !DILocation(line: 110, column: 1, scope: !387, atomGroup: 3, atomRank: 1)
!403 = !DISubprogram(name: "Flash_Destroy", scope: !16, file: !16, line: 20, type: !404, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!404 = !DISubroutineType(types: !405)
!405 = !{null, !383}
!406 = !DISubprogram(name: "Heap_Free", scope: !356, file: !356, line: 24, type: !407, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!407 = !DISubroutineType(types: !408)
!408 = !{null, !359}
!409 = distinct !DISubprogram(name: "GetWin_Draw", scope: !16, file: !16, line: 113, type: !388, scopeLine: 113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !410, keyInstructions: true)
!410 = !{!411, !417, !426, !430, !432, !433}
!411 = !DILocalVariable(name: "ref", scope: !409, file: !16, line: 114, type: !412)
!412 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashRef", file: !77, line: 36, baseType: !413)
!413 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashRef", file: !77, line: 33, size: 64, elements: !414)
!414 = !{!415, !416}
!415 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !413, file: !77, line: 34, baseType: !90, size: 32)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !413, file: !77, line: 35, baseType: !90, size: 32, offset: 32)
!417 = !DILocalVariable(name: "uv", scope: !409, file: !16, line: 115, type: !418)
!418 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashUv", file: !77, line: 45, baseType: !419)
!419 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashUv", file: !77, line: 39, size: 160, elements: !420)
!420 = !{!421, !422, !423, !424, !425}
!421 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !419, file: !77, line: 40, baseType: !90, size: 32)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !419, file: !77, line: 41, baseType: !90, size: 32, offset: 32)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !419, file: !77, line: 42, baseType: !90, size: 32, offset: 64)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !419, file: !77, line: 43, baseType: !90, size: 32, offset: 96)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !419, file: !77, line: 44, baseType: !90, size: 32, offset: 128)
!426 = !DILocalVariable(name: "name", scope: !409, file: !16, line: 116, type: !427)
!427 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 512, elements: !428)
!428 = !{!429}
!429 = !DISubrange(count: 64)
!430 = !DILocalVariable(name: "flash", scope: !409, file: !16, line: 117, type: !431)
!431 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 32)
!432 = !DILocalVariable(name: "kind", scope: !409, file: !16, line: 118, type: !90)
!433 = !DILocalVariable(name: "i", scope: !409, file: !16, line: 119, type: !90)
!434 = distinct !DIAssignID()
!435 = !DILocation(line: 0, scope: !409)
!436 = distinct !DIAssignID()
!437 = distinct !DIAssignID()
!438 = !DILocation(line: 114, column: 5, scope: !409)
!439 = !DILocation(line: 115, column: 5, scope: !409)
!440 = !DILocation(line: 116, column: 5, scope: !409)
!441 = !DILocation(line: 117, column: 36, scope: !409)
!442 = !DILocation(line: 117, column: 45, scope: !409)
!443 = !DILocation(line: 118, column: 25, scope: !409)
!444 = !DILocation(line: 118, column: 25, scope: !409, atomGroup: 2, atomRank: 2)
!445 = !DILocation(line: 122, column: 23, scope: !446)
!446 = distinct !DILexicalBlock(scope: !447, file: !16, line: 121, column: 29)
!447 = distinct !DILexicalBlock(scope: !409, file: !16, line: 121, column: 5)
!448 = !DILocation(line: 122, column: 9, scope: !446)
!449 = !DILocation(line: 125, column: 8, scope: !409)
!450 = !DILocation(line: 125, column: 11, scope: !409, atomGroup: 8, atomRank: 1)
!451 = distinct !DIAssignID()
!452 = !DILocation(line: 126, column: 5, scope: !409, atomGroup: 9, atomRank: 1)
!453 = !DILocation(line: 126, column: 5, scope: !409, atomGroup: 121, atomRank: 1)
!454 = !DILocation(line: 0, scope: !455)
!455 = distinct !DILexicalBlock(scope: !409, file: !16, line: 126, column: 19)
!456 = distinct !DIAssignID()
!457 = !DILocation(line: 141, column: 8, scope: !409)
!458 = !DILocation(line: 141, column: 16, scope: !409)
!459 = !DILocation(line: 141, column: 11, scope: !409, atomGroup: 16, atomRank: 1)
!460 = distinct !DIAssignID()
!461 = !DILocation(line: 142, column: 8, scope: !409)
!462 = !DILocation(line: 142, column: 11, scope: !409, atomGroup: 17, atomRank: 1)
!463 = distinct !DIAssignID()
!464 = !DILocation(line: 143, column: 11, scope: !409, atomGroup: 18, atomRank: 1)
!465 = distinct !DIAssignID()
!466 = !DILocation(line: 144, column: 5, scope: !409)
!467 = !DILocation(line: 145, column: 5, scope: !409)
!468 = !DILocation(line: 146, column: 19, scope: !469, atomGroup: 19, atomRank: 1)
!469 = distinct !DILexicalBlock(scope: !409, file: !16, line: 146, column: 9)
!470 = !DILocation(line: 0, scope: !469)
!471 = !DILocation(line: 152, column: 11, scope: !409, atomGroup: 21, atomRank: 1)
!472 = distinct !DIAssignID()
!473 = !DILocation(line: 153, column: 11, scope: !409, atomGroup: 22, atomRank: 1)
!474 = distinct !DIAssignID()
!475 = !DILocation(line: 154, column: 11, scope: !409, atomGroup: 23, atomRank: 1)
!476 = distinct !DIAssignID()
!477 = !DILocation(line: 155, column: 11, scope: !409, atomGroup: 24, atomRank: 1)
!478 = distinct !DIAssignID()
!479 = !DILocation(line: 156, column: 5, scope: !409, atomGroup: 25, atomRank: 1)
!480 = !DILocation(line: 158, column: 15, scope: !481, atomGroup: 26, atomRank: 1)
!481 = distinct !DILexicalBlock(scope: !409, file: !16, line: 156, column: 19)
!482 = distinct !DIAssignID()
!483 = !DILocation(line: 159, column: 15, scope: !481, atomGroup: 27, atomRank: 1)
!484 = distinct !DIAssignID()
!485 = !DILocation(line: 160, column: 9, scope: !481, atomGroup: 28, atomRank: 1)
!486 = !DILocation(line: 162, column: 15, scope: !481, atomGroup: 29, atomRank: 1)
!487 = distinct !DIAssignID()
!488 = !DILocation(line: 163, column: 15, scope: !481, atomGroup: 30, atomRank: 1)
!489 = distinct !DIAssignID()
!490 = !DILocation(line: 164, column: 9, scope: !481, atomGroup: 31, atomRank: 1)
!491 = !DILocation(line: 166, column: 15, scope: !481, atomGroup: 32, atomRank: 1)
!492 = distinct !DIAssignID()
!493 = !DILocation(line: 167, column: 15, scope: !481, atomGroup: 33, atomRank: 1)
!494 = distinct !DIAssignID()
!495 = !DILocation(line: 168, column: 9, scope: !481, atomGroup: 34, atomRank: 1)
!496 = !DILocation(line: 170, column: 15, scope: !481, atomGroup: 35, atomRank: 1)
!497 = distinct !DIAssignID()
!498 = !DILocation(line: 171, column: 15, scope: !481, atomGroup: 36, atomRank: 1)
!499 = distinct !DIAssignID()
!500 = !DILocation(line: 172, column: 9, scope: !481, atomGroup: 37, atomRank: 1)
!501 = !DILocation(line: 174, column: 15, scope: !481, atomGroup: 38, atomRank: 1)
!502 = distinct !DIAssignID()
!503 = !DILocation(line: 175, column: 15, scope: !481, atomGroup: 39, atomRank: 1)
!504 = distinct !DIAssignID()
!505 = !DILocation(line: 176, column: 15, scope: !481, atomGroup: 40, atomRank: 1)
!506 = distinct !DIAssignID()
!507 = !DILocation(line: 177, column: 15, scope: !481, atomGroup: 41, atomRank: 1)
!508 = distinct !DIAssignID()
!509 = !DILocation(line: 178, column: 9, scope: !481, atomGroup: 42, atomRank: 1)
!510 = !DILocation(line: 180, column: 15, scope: !481, atomGroup: 43, atomRank: 1)
!511 = distinct !DIAssignID()
!512 = !DILocation(line: 181, column: 15, scope: !481, atomGroup: 44, atomRank: 1)
!513 = distinct !DIAssignID()
!514 = !DILocation(line: 182, column: 15, scope: !481, atomGroup: 45, atomRank: 1)
!515 = distinct !DIAssignID()
!516 = !DILocation(line: 183, column: 15, scope: !481, atomGroup: 46, atomRank: 1)
!517 = distinct !DIAssignID()
!518 = !DILocation(line: 184, column: 9, scope: !481, atomGroup: 47, atomRank: 1)
!519 = !DILocation(line: 186, column: 15, scope: !481, atomGroup: 48, atomRank: 1)
!520 = distinct !DIAssignID()
!521 = distinct !DIAssignID()
!522 = !DILocation(line: 188, column: 15, scope: !481, atomGroup: 50, atomRank: 1)
!523 = distinct !DIAssignID()
!524 = !DILocation(line: 189, column: 9, scope: !481, atomGroup: 51, atomRank: 1)
!525 = distinct !DIAssignID()
!526 = !DILocation(line: 192, column: 15, scope: !481, atomGroup: 53, atomRank: 1)
!527 = distinct !DIAssignID()
!528 = distinct !DIAssignID()
!529 = !DILocation(line: 194, column: 9, scope: !481, atomGroup: 55, atomRank: 1)
!530 = !DILocation(line: 196, column: 15, scope: !481, atomGroup: 56, atomRank: 1)
!531 = distinct !DIAssignID()
!532 = !DILocation(line: 197, column: 15, scope: !481, atomGroup: 57, atomRank: 1)
!533 = distinct !DIAssignID()
!534 = !DILocation(line: 198, column: 15, scope: !481, atomGroup: 58, atomRank: 1)
!535 = distinct !DIAssignID()
!536 = !DILocation(line: 199, column: 15, scope: !481, atomGroup: 59, atomRank: 1)
!537 = distinct !DIAssignID()
!538 = !DILocation(line: 200, column: 9, scope: !481, atomGroup: 60, atomRank: 1)
!539 = !DILocation(line: 202, column: 36, scope: !409)
!540 = !DILocation(line: 202, column: 31, scope: !409)
!541 = !DILocation(line: 202, column: 5, scope: !409)
!542 = !DILocation(line: 203, column: 5, scope: !409)
!543 = !DILocation(line: 204, column: 5, scope: !409)
!544 = !DILocation(line: 205, column: 45, scope: !409)
!545 = !DILocation(line: 205, column: 5, scope: !409)
!546 = !DILocation(line: 206, column: 5, scope: !409)
!547 = !DILocation(line: 207, column: 45, scope: !409)
!548 = !DILocation(line: 207, column: 5, scope: !409)
!549 = !DILocation(line: 210, column: 9, scope: !550)
!550 = distinct !DILexicalBlock(scope: !551, file: !16, line: 209, column: 29)
!551 = distinct !DILexicalBlock(scope: !409, file: !16, line: 209, column: 5)
!552 = !DILocation(line: 211, column: 9, scope: !550)
!553 = !DILocation(line: 212, column: 9, scope: !550)
!554 = !DILocation(line: 214, column: 14, scope: !555, atomGroup: 66, atomRank: 1)
!555 = distinct !DILexicalBlock(scope: !409, file: !16, line: 214, column: 9)
!556 = !DILocation(line: 215, column: 49, scope: !557)
!557 = distinct !DILexicalBlock(scope: !555, file: !16, line: 214, column: 20)
!558 = !DILocation(line: 215, column: 58, scope: !557)
!559 = !DILocation(line: 215, column: 9, scope: !557)
!560 = !DILocation(line: 216, column: 5, scope: !557)
!561 = !DILocation(line: 218, column: 5, scope: !409)
!562 = !DILocation(line: 219, column: 5, scope: !409)
!563 = !DILocation(line: 221, column: 9, scope: !564)
!564 = distinct !DILexicalBlock(scope: !409, file: !16, line: 221, column: 9)
!565 = !DILocation(line: 221, column: 18, scope: !564)
!566 = !DILocation(line: 221, column: 24, scope: !564, atomGroup: 67, atomRank: 2)
!567 = !DILocation(line: 221, column: 24, scope: !564, atomGroup: 67, atomRank: 1)
!568 = !DILocation(line: 222, column: 9, scope: !569)
!569 = distinct !DILexicalBlock(scope: !564, file: !16, line: 221, column: 30)
!570 = !DILocation(line: 224, column: 12, scope: !571)
!571 = distinct !DILexicalBlock(scope: !569, file: !16, line: 224, column: 12)
!572 = !DILocation(line: 224, column: 28, scope: !571, atomGroup: 68, atomRank: 2)
!573 = !DILocation(line: 0, scope: !571)
!574 = !DILocation(line: 224, column: 28, scope: !571, atomGroup: 68, atomRank: 1)
!575 = !DILocation(line: 224, column: 102, scope: !571)
!576 = !DILocation(line: 224, column: 115, scope: !571)
!577 = !DILocation(line: 224, column: 93, scope: !571)
!578 = !DILocation(line: 224, column: 92, scope: !571)
!579 = !DILocation(line: 224, column: 32, scope: !571)
!580 = !DILocation(line: 227, column: 56, scope: !571)
!581 = !DILocation(line: 227, column: 73, scope: !571)
!582 = !DILocation(line: 227, column: 86, scope: !571)
!583 = !DILocation(line: 227, column: 64, scope: !571)
!584 = !DILocation(line: 227, column: 63, scope: !571)
!585 = !DILocation(line: 227, column: 9, scope: !571)
!586 = !DILocation(line: 229, column: 9, scope: !587)
!587 = distinct !DILexicalBlock(scope: !564, file: !16, line: 228, column: 12)
!588 = !DILocation(line: 230, column: 9, scope: !587)
!589 = !DILocation(line: 231, column: 9, scope: !587)
!590 = !DILocation(line: 232, column: 9, scope: !587)
!591 = !DILocation(line: 234, column: 16, scope: !409)
!592 = !DILocation(line: 234, column: 25, scope: !409)
!593 = !DILocation(line: 234, column: 5, scope: !409)
!594 = !DILocation(line: 236, column: 9, scope: !595)
!595 = distinct !DILexicalBlock(scope: !409, file: !16, line: 236, column: 9)
!596 = !DILocation(line: 236, column: 18, scope: !595)
!597 = !DILocation(line: 236, column: 24, scope: !595, atomGroup: 69, atomRank: 2)
!598 = !DILocation(line: 236, column: 24, scope: !595, atomGroup: 69, atomRank: 1)
!599 = !DILocation(line: 237, column: 18, scope: !600, atomGroup: 70, atomRank: 1)
!600 = distinct !DILexicalBlock(scope: !601, file: !16, line: 237, column: 13)
!601 = distinct !DILexicalBlock(scope: !595, file: !16, line: 236, column: 30)
!602 = !DILocation(line: 238, column: 26, scope: !603)
!603 = distinct !DILexicalBlock(scope: !604, file: !16, line: 238, column: 17)
!604 = distinct !DILexicalBlock(scope: !600, file: !16, line: 237, column: 24)
!605 = !DILocation(line: 238, column: 31, scope: !603, atomGroup: 71, atomRank: 2)
!606 = !DILocation(line: 238, column: 31, scope: !603, atomGroup: 71, atomRank: 1)
!607 = !DILocation(line: 239, column: 50, scope: !608)
!608 = distinct !DILexicalBlock(scope: !603, file: !16, line: 238, column: 37)
!609 = !DILocation(line: 239, column: 63, scope: !608)
!610 = !DILocation(line: 239, column: 41, scope: !608)
!611 = !DILocation(line: 239, column: 40, scope: !608)
!612 = !DILocation(line: 239, column: 17, scope: !608)
!613 = !DILocation(line: 240, column: 13, scope: !608)
!614 = !DILocation(line: 241, column: 13, scope: !604)
!615 = !DILocation(line: 242, column: 13, scope: !604)
!616 = !DILocation(line: 244, column: 9, scope: !601)
!617 = !DILocation(line: 245, column: 18, scope: !618, atomGroup: 72, atomRank: 1)
!618 = distinct !DILexicalBlock(scope: !601, file: !16, line: 245, column: 13)
!619 = !DILocation(line: 247, column: 16, scope: !620)
!620 = distinct !DILexicalBlock(scope: !621, file: !16, line: 247, column: 16)
!621 = distinct !DILexicalBlock(scope: !618, file: !16, line: 245, column: 24)
!622 = !DILocation(line: 247, column: 32, scope: !620, atomGroup: 73, atomRank: 2)
!623 = !DILocation(line: 0, scope: !620)
!624 = !DILocation(line: 247, column: 32, scope: !620, atomGroup: 73, atomRank: 1)
!625 = !DILocation(line: 247, column: 106, scope: !620)
!626 = !DILocation(line: 247, column: 119, scope: !620)
!627 = !DILocation(line: 247, column: 97, scope: !620)
!628 = !DILocation(line: 247, column: 96, scope: !620)
!629 = !DILocation(line: 247, column: 36, scope: !620)
!630 = !DILocation(line: 250, column: 60, scope: !620)
!631 = !DILocation(line: 250, column: 77, scope: !620)
!632 = !DILocation(line: 250, column: 90, scope: !620)
!633 = !DILocation(line: 250, column: 68, scope: !620)
!634 = !DILocation(line: 250, column: 67, scope: !620)
!635 = !DILocation(line: 250, column: 13, scope: !620)
!636 = !DILocation(line: 252, column: 33, scope: !601)
!637 = !DILocation(line: 252, column: 42, scope: !601)
!638 = !DILocation(line: 252, column: 55, scope: !601)
!639 = !DILocation(line: 252, column: 32, scope: !601)
!640 = !DILocation(line: 252, column: 9, scope: !601)
!641 = !DILocation(line: 253, column: 5, scope: !601)
!642 = !DILocation(line: 254, column: 9, scope: !643)
!643 = distinct !DILexicalBlock(scope: !595, file: !16, line: 253, column: 12)
!644 = !DILocation(line: 255, column: 9, scope: !643)
!645 = !DILocation(line: 256, column: 9, scope: !643)
!646 = !DILocation(line: 257, column: 9, scope: !643)
!647 = !DILocation(line: 259, column: 5, scope: !409)
!648 = !DILocation(line: 260, column: 1, scope: !409)
!649 = !DILocation(line: 260, column: 1, scope: !409, atomGroup: 74, atomRank: 1)
!650 = !DISubprogram(name: "Flash_Advance", scope: !16, file: !16, line: 21, type: !404, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!651 = !DISubprogram(name: "Flash_FindLabel", scope: !16, file: !16, line: 25, type: !652, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!652 = !DISubroutineType(types: !653)
!653 = !{null, !383, !654, !654, !655}
!654 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!655 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !412, size: 64)
!656 = !DISubprogram(name: "Flash_ClipSetUv", scope: !16, file: !16, line: 28, type: !657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!657 = !DISubroutineType(types: !658)
!658 = !{null, !383, !655, !659}
!659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !418, size: 64)
!660 = !DISubprogram(name: "Flash_ClipSetTex", scope: !16, file: !16, line: 27, type: !661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!661 = !DISubroutineType(types: !662)
!662 = !{null, !383, !655, !90}
!663 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !16, file: !16, line: 26, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubroutineType(types: !665)
!665 = !{null, !383, !655, !90, !90}
!666 = !DISubprogram(name: "sprintf", scope: !16, file: !16, line: 16, type: !667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = !DISubroutineType(types: !668)
!668 = !{!90, !654, !669, null}
!669 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !670, size: 64)
!670 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!671 = !DISubprogram(name: "Num_Draw_", linkageName: "Num_Draw", scope: !16, file: !16, line: 32, type: !672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!672 = !DISubroutineType(types: !673)
!673 = !{null, !383, !654, !90, !90, !90, !90, !90, !90}
!674 = !DISubprogram(name: "TextBox_AttachString", scope: !16, file: !16, line: 43, type: !675, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!675 = !DISubroutineType(types: !676)
!676 = !{null, !383, !655, !90, !90, !677, !369}
!677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!678 = !DISubprogram(name: "TextBox_AttachLine", scope: !16, file: !16, line: 36, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DISubroutineType(types: !680)
!680 = !{null, !383, !655, !90, !90, !90, !369}
!681 = !DISubprogram(name: "Flash_Draw", scope: !16, file: !16, line: 22, type: !404, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubprogram(name: "TextBox_SetLineOffsets", scope: !16, file: !16, line: 35, type: !683, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!683 = !DISubroutineType(types: !684)
!684 = !{null, !369, !90, !90, !90, !90, !90}
!685 = !DISubprogram(name: "Font_FlushAll", scope: !16, file: !16, line: 29, type: !388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!686 = distinct !DISubprogram(name: "GetWin_Open", scope: !16, file: !16, line: 263, type: !388, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!687 = !DILocation(line: 264, column: 21, scope: !686)
!688 = !DILocation(line: 264, column: 30, scope: !686)
!689 = !DILocation(line: 264, column: 5, scope: !686)
!690 = !DILocation(line: 265, column: 19, scope: !686)
!691 = !DILocation(line: 265, column: 28, scope: !686)
!692 = !DILocation(line: 265, column: 5, scope: !686)
!693 = !DILocation(line: 266, column: 1, scope: !686, atomGroup: 1, atomRank: 1)
!694 = !DISubprogram(name: "Flash_GotoLabel", scope: !16, file: !16, line: 24, type: !695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!695 = !DISubroutineType(types: !696)
!696 = !{null, !383, !654, !90}
!697 = !DISubprogram(name: "Snd_PlaySe", scope: !698, file: !698, line: 199, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!698 = !DIFile(filename: "include/sys/snd.h", directory: "/src")
!699 = !DISubroutineType(types: !700)
!700 = !{!90, !11, !90}
!701 = distinct !DISubprogram(name: "GetWin_Close", scope: !16, file: !16, line: 269, type: !388, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!702 = !DILocation(line: 270, column: 21, scope: !701)
!703 = !DILocation(line: 270, column: 30, scope: !701)
!704 = !DILocation(line: 270, column: 5, scope: !701)
!705 = !DILocation(line: 271, column: 1, scope: !701, atomGroup: 1, atomRank: 1)
!706 = distinct !DISubprogram(name: "GetWin_Next", scope: !16, file: !16, line: 274, type: !388, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!707 = !DILocation(line: 275, column: 21, scope: !706)
!708 = !DILocation(line: 275, column: 30, scope: !706)
!709 = !DILocation(line: 275, column: 5, scope: !706)
!710 = !DILocation(line: 276, column: 19, scope: !706)
!711 = !DILocation(line: 276, column: 28, scope: !706)
!712 = !DILocation(line: 276, column: 5, scope: !706)
!713 = !DILocation(line: 277, column: 1, scope: !706, atomGroup: 1, atomRank: 1)
!714 = distinct !DISubprogram(name: "GetWin_IsAnimating", scope: !16, file: !16, line: 280, type: !715, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!715 = !DISubroutineType(types: !716)
!716 = !{!90}
!717 = !DILocation(line: 281, column: 9, scope: !718)
!718 = distinct !DILexicalBlock(scope: !714, file: !16, line: 281, column: 9)
!719 = !DILocation(line: 281, column: 27, scope: !718)
!720 = !DILocation(line: 281, column: 33, scope: !718)
!721 = !DILocation(line: 285, column: 1, scope: !714, atomGroup: 4, atomRank: 1)
!722 = distinct !DISubprogram(name: "GetWin_Setup", scope: !16, file: !16, line: 288, type: !723, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !725, keyInstructions: true)
!723 = !DISubroutineType(types: !724)
!724 = !{null, !90, !90}
!725 = !{!726, !727, !728}
!726 = !DILocalVariable(name: "kind", arg: 1, scope: !722, file: !16, line: 288, type: !90)
!727 = !DILocalVariable(name: "value", arg: 2, scope: !722, file: !16, line: 288, type: !90)
!728 = !DILocalVariable(name: "type", scope: !729, file: !16, line: 299, type: !7)
!729 = distinct !DILexicalBlock(scope: !730, file: !16, line: 298, column: 20)
!730 = distinct !DILexicalBlock(scope: !722, file: !16, line: 298, column: 9)
!731 = !DILocation(line: 0, scope: !722)
!732 = !DILocation(line: 290, column: 21, scope: !722, atomGroup: 1, atomRank: 1)
!733 = !DILocation(line: 291, column: 12, scope: !734, atomGroup: 2, atomRank: 2)
!734 = distinct !DILexicalBlock(scope: !722, file: !16, line: 291, column: 8)
!735 = !DILocation(line: 291, column: 16, scope: !734, atomGroup: 2, atomRank: 1)
!736 = !DILocation(line: 291, column: 61, scope: !734)
!737 = !DILocation(line: 291, column: 35, scope: !734)
!738 = !DILocation(line: 291, column: 35, scope: !734, atomGroup: 4, atomRank: 2)
!739 = !DILocation(line: 291, column: 99, scope: !734, atomGroup: 4, atomRank: 1)
!740 = !DILocation(line: 291, column: 102, scope: !734)
!741 = !DILocation(line: 291, column: 102, scope: !734, atomGroup: 5, atomRank: 2)
!742 = !DILocation(line: 291, column: 99, scope: !734, atomGroup: 5, atomRank: 1)
!743 = !DILocation(line: 291, column: 182, scope: !734, atomGroup: 6, atomRank: 1)
!744 = !DILocation(line: 291, column: 166, scope: !734)
!745 = !DILocation(line: 293, column: 5, scope: !722)
!746 = !DILocation(line: 293, column: 14, scope: !722)
!747 = !DILocation(line: 293, column: 20, scope: !722, atomGroup: 7, atomRank: 1)
!748 = !DILocation(line: 294, column: 22, scope: !722, atomGroup: 8, atomRank: 2)
!749 = !DILocation(line: 294, column: 5, scope: !722)
!750 = !DILocation(line: 294, column: 14, scope: !722)
!751 = !DILocation(line: 294, column: 20, scope: !722, atomGroup: 8, atomRank: 1)
!752 = !DILocation(line: 295, column: 5, scope: !722)
!753 = !DILocation(line: 295, column: 14, scope: !722)
!754 = !DILocation(line: 295, column: 19, scope: !722, atomGroup: 9, atomRank: 1)
!755 = !DILocation(line: 296, column: 21, scope: !722)
!756 = !DILocation(line: 296, column: 30, scope: !722)
!757 = !DILocation(line: 296, column: 35, scope: !722, atomGroup: 11, atomRank: 1)
!758 = !DILocation(line: 296, column: 5, scope: !722)
!759 = !DILocation(line: 296, column: 14, scope: !722)
!760 = !DILocation(line: 296, column: 19, scope: !722, atomGroup: 10, atomRank: 1)
!761 = !DILocation(line: 298, column: 14, scope: !730, atomGroup: 12, atomRank: 1)
!762 = !DILocation(line: 299, column: 19, scope: !729)
!763 = !DILocation(line: 299, column: 28, scope: !729)
!764 = !DILocation(line: 299, column: 41, scope: !729, atomGroup: 13, atomRank: 2)
!765 = !DILocation(line: 0, scope: !729)
!766 = !DILocation(line: 302, column: 18, scope: !767, atomGroup: 15, atomRank: 2)
!767 = distinct !DILexicalBlock(scope: !729, file: !16, line: 302, column: 13)
!768 = !DILocation(line: 302, column: 18, scope: !767, atomGroup: 15, atomRank: 1)
!769 = !DILocation(line: 305, column: 18, scope: !770, atomGroup: 17, atomRank: 2)
!770 = distinct !DILexicalBlock(scope: !729, file: !16, line: 305, column: 13)
!771 = !DILocation(line: 305, column: 18, scope: !770, atomGroup: 17, atomRank: 1)
!772 = !DILocation(line: 314, column: 5, scope: !729)
!773 = !DILocation(line: 315, column: 9, scope: !774)
!774 = distinct !DILexicalBlock(scope: !775, file: !16, line: 314, column: 27)
!775 = distinct !DILexicalBlock(scope: !730, file: !16, line: 314, column: 16)
!776 = !DILocation(line: 317, column: 5, scope: !774)
!777 = !DILocation(line: 317, column: 21, scope: !778, atomGroup: 25, atomRank: 1)
!778 = distinct !DILexicalBlock(scope: !775, file: !16, line: 317, column: 16)
!779 = !DILocation(line: 293, column: 20, scope: !722, atomGroup: 116, atomRank: 1)
!780 = !DILocation(line: 294, column: 20, scope: !722, atomGroup: 117, atomRank: 1)
!781 = !DILocation(line: 295, column: 19, scope: !722, atomGroup: 118, atomRank: 1)
!782 = !DILocation(line: 296, column: 35, scope: !722, atomGroup: 119, atomRank: 1)
!783 = !DILocation(line: 296, column: 19, scope: !722, atomGroup: 120, atomRank: 1)
!784 = !DILocation(line: 319, column: 12, scope: !785)
!785 = distinct !DILexicalBlock(scope: !786, file: !16, line: 319, column: 12)
!786 = distinct !DILexicalBlock(scope: !778, file: !16, line: 317, column: 27)
!787 = !DILocation(line: 319, column: 28, scope: !785, atomGroup: 26, atomRank: 2)
!788 = !DILocation(line: 319, column: 28, scope: !785, atomGroup: 26, atomRank: 1)
!789 = !DILocation(line: 319, column: 33, scope: !790)
!790 = distinct !DILexicalBlock(scope: !785, file: !16, line: 319, column: 32)
!791 = !DILocation(line: 319, column: 42, scope: !790)
!792 = !DILocation(line: 319, column: 46, scope: !790, atomGroup: 27, atomRank: 1)
!793 = !DILocation(line: 319, column: 49, scope: !790)
!794 = !DILocation(line: 319, column: 58, scope: !790)
!795 = !DILocation(line: 319, column: 60, scope: !790, atomGroup: 28, atomRank: 1)
!796 = !DILocation(line: 319, column: 78, scope: !790)
!797 = !DILocation(line: 319, column: 87, scope: !790)
!798 = !DILocation(line: 319, column: 92, scope: !790, atomGroup: 30, atomRank: 1)
!799 = !DILocation(line: 319, column: 63, scope: !790)
!800 = !DILocation(line: 319, column: 72, scope: !790)
!801 = !DILocation(line: 319, column: 77, scope: !790, atomGroup: 29, atomRank: 1)
!802 = !DILocation(line: 319, column: 127, scope: !790, atomGroup: 33, atomRank: 1)
!803 = !DILocation(line: 321, column: 9, scope: !786)
!804 = !DILocation(line: 321, column: 18, scope: !786)
!805 = !DILocation(line: 321, column: 21, scope: !786, atomGroup: 34, atomRank: 1)
!806 = !DILocation(line: 322, column: 26, scope: !786)
!807 = !DILocation(line: 322, column: 35, scope: !786)
!808 = !DILocation(line: 322, column: 35, scope: !786, atomGroup: 35, atomRank: 2)
!809 = !DILocation(line: 322, column: 18, scope: !786)
!810 = !DILocation(line: 322, column: 24, scope: !786, atomGroup: 35, atomRank: 1)
!811 = !DILocation(line: 323, column: 13, scope: !812)
!812 = distinct !DILexicalBlock(scope: !786, file: !16, line: 323, column: 13)
!813 = !DILocation(line: 323, column: 22, scope: !812)
!814 = !DILocation(line: 323, column: 28, scope: !812, atomGroup: 36, atomRank: 2)
!815 = !DILocation(line: 323, column: 28, scope: !812, atomGroup: 36, atomRank: 1)
!816 = !DILocation(line: 325, column: 58, scope: !817, atomGroup: 39, atomRank: 2)
!817 = distinct !DILexicalBlock(scope: !812, file: !16, line: 325, column: 20)
!818 = !DILocation(line: 325, column: 40, scope: !817, atomGroup: 39, atomRank: 1)
!819 = !DILocation(line: 327, column: 40, scope: !820, atomGroup: 41, atomRank: 1)
!820 = distinct !DILexicalBlock(scope: !817, file: !16, line: 327, column: 20)
!821 = !DILocation(line: 329, column: 41, scope: !822, atomGroup: 44, atomRank: 1)
!822 = distinct !DILexicalBlock(scope: !820, file: !16, line: 329, column: 20)
!823 = !DILocation(line: 331, column: 41, scope: !824, atomGroup: 47, atomRank: 1)
!824 = distinct !DILexicalBlock(scope: !822, file: !16, line: 331, column: 20)
!825 = !DILocation(line: 333, column: 41, scope: !826, atomGroup: 50, atomRank: 1)
!826 = distinct !DILexicalBlock(scope: !824, file: !16, line: 333, column: 20)
!827 = !DILocation(line: 335, column: 41, scope: !828, atomGroup: 53, atomRank: 1)
!828 = distinct !DILexicalBlock(scope: !826, file: !16, line: 335, column: 20)
!829 = !DILocation(line: 337, column: 41, scope: !830, atomGroup: 56, atomRank: 1)
!830 = distinct !DILexicalBlock(scope: !828, file: !16, line: 337, column: 20)
!831 = !DILocation(line: 0, scope: !812)
!832 = !DILocation(line: 340, column: 9, scope: !786)
!833 = !DILocation(line: 340, column: 18, scope: !786)
!834 = !DILocation(line: 340, column: 23, scope: !786, atomGroup: 59, atomRank: 1)
!835 = !DILocation(line: 341, column: 9, scope: !786)
!836 = !DILocation(line: 341, column: 18, scope: !786)
!837 = !DILocation(line: 341, column: 23, scope: !786, atomGroup: 60, atomRank: 1)
!838 = !DILocation(line: 342, column: 9, scope: !786)
!839 = !DILocation(line: 342, column: 18, scope: !786)
!840 = !DILocation(line: 342, column: 24, scope: !786)
!841 = !DILocation(line: 342, column: 24, scope: !786, atomGroup: 61, atomRank: 2)
!842 = !DILocation(line: 342, column: 24, scope: !786, atomGroup: 61, atomRank: 1)
!843 = !DILocation(line: 343, column: 78, scope: !844)
!844 = distinct !DILexicalBlock(scope: !786, file: !16, line: 343, column: 13)
!845 = !DILocation(line: 343, column: 101, scope: !844)
!846 = !DILocation(line: 343, column: 177, scope: !844)
!847 = !DILocation(line: 343, column: 112, scope: !844)
!848 = !DILocation(line: 343, column: 194, scope: !844)
!849 = !DILocation(line: 343, column: 108, scope: !844)
!850 = !DILocation(line: 343, column: 29, scope: !844)
!851 = !DILocation(line: 343, column: 13, scope: !844)
!852 = !DILocation(line: 343, column: 203, scope: !844, atomGroup: 62, atomRank: 2)
!853 = !DILocation(line: 343, column: 203, scope: !844, atomGroup: 62, atomRank: 1)
!854 = !DILocation(line: 346, column: 21, scope: !855, atomGroup: 64, atomRank: 1)
!855 = distinct !DILexicalBlock(scope: !778, file: !16, line: 346, column: 16)
!856 = !DILocation(line: 347, column: 26, scope: !857)
!857 = distinct !DILexicalBlock(scope: !855, file: !16, line: 346, column: 27)
!858 = !DILocation(line: 347, column: 35, scope: !857)
!859 = !DILocation(line: 347, column: 35, scope: !857, atomGroup: 65, atomRank: 2)
!860 = !DILocation(line: 347, column: 18, scope: !857)
!861 = !DILocation(line: 347, column: 24, scope: !857, atomGroup: 65, atomRank: 1)
!862 = !DILocation(line: 348, column: 9, scope: !857)
!863 = !DILocation(line: 348, column: 18, scope: !857)
!864 = !DILocation(line: 348, column: 23, scope: !857, atomGroup: 66, atomRank: 1)
!865 = !DILocation(line: 349, column: 9, scope: !857)
!866 = !DILocation(line: 351, column: 5, scope: !857)
!867 = !DILocation(line: 354, column: 9, scope: !868)
!868 = distinct !DILexicalBlock(scope: !869, file: !16, line: 353, column: 27)
!869 = distinct !DILexicalBlock(scope: !870, file: !16, line: 353, column: 16)
!870 = distinct !DILexicalBlock(scope: !855, file: !16, line: 351, column: 16)
!871 = !DILocation(line: 354, column: 18, scope: !868)
!872 = !DILocation(line: 354, column: 24, scope: !868)
!873 = !DILocation(line: 354, column: 24, scope: !868, atomGroup: 72, atomRank: 2)
!874 = !DILocation(line: 354, column: 24, scope: !868, atomGroup: 72, atomRank: 1)
!875 = !DILocation(line: 355, column: 9, scope: !868)
!876 = !DILocation(line: 357, column: 5, scope: !868)
!877 = !DILocation(line: 358, column: 9, scope: !878)
!878 = distinct !DILexicalBlock(scope: !879, file: !16, line: 357, column: 27)
!879 = distinct !DILexicalBlock(scope: !869, file: !16, line: 357, column: 16)
!880 = !DILocation(line: 358, column: 18, scope: !878)
!881 = !DILocation(line: 358, column: 24, scope: !878)
!882 = !DILocation(line: 358, column: 24, scope: !878, atomGroup: 76, atomRank: 2)
!883 = !DILocation(line: 358, column: 24, scope: !878, atomGroup: 76, atomRank: 1)
!884 = !DILocation(line: 359, column: 9, scope: !878)
!885 = !DILocation(line: 361, column: 5, scope: !878)
!886 = !DILocation(line: 0, scope: !730)
!887 = !DILocation(line: 363, column: 1, scope: !722, atomGroup: 80, atomRank: 1)
!888 = !DISubprogram(name: "Port_StoryRewardText", scope: !16, file: !16, line: 42, type: !889, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!889 = !DISubroutineType(types: !890)
!890 = !{!74, !74, !74, !677, !74}
!891 = !DISubprogram(name: "Font_CountLines", scope: !16, file: !16, line: 30, type: !892, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!892 = !DISubroutineType(types: !893)
!893 = !{!90, !677}
