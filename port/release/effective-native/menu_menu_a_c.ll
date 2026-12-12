; ModuleID = '/tmp/bt3/src/menu/menu_a_c.c'
source_filename = "/tmp/bt3/src/menu/menu_a_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.ColorFade = type { i32, i8, i8, i8, i8, i32, i32 }
%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }

@gTitle = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMenuArc1 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@gColorFade = external local_unnamed_addr global %struct.ColorFade, align 4
@.str = private unnamed_addr constant [11 x i8] c"mc_kumo_%d\00", align 1, !dbg !25
@.str.1 = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !32
@.str.2 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !37
@.str.3 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !39
@.str.4 = private unnamed_addr constant [21 x i8] c"mc_press_start_plate\00", align 1, !dbg !44
@.str.5 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !49
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gPortOverlayOpen = external local_unnamed_addr global i32, align 4
@.str.6 = private unnamed_addr constant [8 x i8] c"fl_skip\00", align 1, !dbg !54
@.str.7 = private unnamed_addr constant [11 x i8] c"fl_menu_in\00", align 1, !dbg !59
@.str.8 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !61
@.str.9 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !66
@.str.10 = private unnamed_addr constant [15 x i8] c"skip_copyright\00", align 1, !dbg !71

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Title_Idle(ptr readnone captures(none) %0) local_unnamed_addr #0 !dbg !127 {
    #dbg_value(ptr poison, !132, !DIExpression(), !133)
  %2 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !134
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 196, !dbg !136
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !137
  %5 = add nsw i32 %4, 1, !dbg !138
  store i32 %5, ptr addrspace(271) %3, align 4, !dbg !139
  %6 = icmp sgt i32 %4, 1799, !dbg !140
  br i1 %6, label %7, label %10, !dbg !141

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !142
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 196, !dbg !144
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !145
  tail call void @PrivateSession_Start(i32 noundef -1, i32 noundef 1) #4, !dbg !146
  br label %10, !dbg !147

10:                                               ; preds = %7, %1
  ret void, !dbg !148
}

; Function Attrs: noimplicitfloat
declare !dbg !149 dso_local void @PrivateSession_Start(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Title_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !152 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !158
    #dbg_assign(i1 poison, !157, !DIExpression(), !158, ptr %2, !DIExpression(), !159)
    #dbg_value(i32 %0, !156, !DIExpression(), !159)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !160
    #dbg_assign(ptr addrspace(271) null, !157, !DIExpression(), !161, ptr %2, !DIExpression(), !159)
  %3 = load ptr addrspace(271), ptr @gMenuArc1, align 4, !dbg !162
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !164
  br i1 %4, label %5, label %12, !dbg !165

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !166
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !168
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !168
  %9 = add nsw i32 %8, 1, !dbg !169
  %10 = tail call ptr @File_LoadSync(i32 noundef %9, ptr noundef null, i32 noundef 0) #4, !dbg !170
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !171
  store ptr addrspace(271) %11, ptr @gMenuArc1, align 4, !dbg !172
  br label %12, !dbg !173

12:                                               ; preds = %5, %1
  %13 = tail call ptr @Heap_Alloc(i32 noundef 208, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !174
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !175
  store ptr addrspace(271) %14, ptr @gTitle, align 4, !dbg !176
  %15 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 208) #4, !dbg !177
  %16 = load ptr addrspace(271), ptr @gMenuArc1, align 4, !dbg !178
  %17 = getelementptr inbounds i32, ptr addrspace(271) %16, i32 %0, !dbg !179
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !179
  %19 = and i32 %18, -4, !dbg !180
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 %19, !dbg !181
  %21 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !182
  store ptr addrspace(271) %20, ptr addrspace(271) %21, align 4, !dbg !183
  %22 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !184
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !185
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !184
  %25 = tail call ptr @Sprite_Unpack(ptr noundef %24, ptr noundef null, ptr noundef null) #4, !dbg !186
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !187
  %27 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !188
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !189
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 4, !dbg !190
  %29 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !191
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !192
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !192
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !193
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !193
  %34 = and i32 %33, -4, !dbg !194
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 %34, !dbg !195
  store ptr addrspace(271) %35, ptr %2, align 4, !dbg !196, !DIAssignID !197
    #dbg_assign(ptr addrspace(271) %35, !157, !DIExpression(), !197, ptr %2, !DIExpression(), !159)
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !198
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %36, ptr noundef %36) #4, !dbg !199
  %37 = load ptr addrspace(271), ptr %2, align 4, !dbg !200
  %38 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !201
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 56, !dbg !202
  store ptr addrspace(271) %37, ptr addrspace(271) %39, align 4, !dbg !203
  %40 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !204
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !205
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !205
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 8, !dbg !206
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !206
  %45 = and i32 %44, -4, !dbg !207
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 %45, !dbg !208
  store ptr addrspace(271) %46, ptr %2, align 4, !dbg !209, !DIAssignID !210
    #dbg_assign(ptr addrspace(271) %46, !157, !DIExpression(), !210, ptr %2, !DIExpression(), !159)
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !211
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %47, ptr noundef %47) #4, !dbg !212
  %48 = load ptr addrspace(271), ptr %2, align 4, !dbg !213
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 16, !dbg !214
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !214
  %51 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !215
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 132, !dbg !215
  store ptr addrspace(271) %50, ptr addrspace(271) %52, align 4, !dbg !216
  %53 = load ptr addrspace(271), ptr %2, align 4, !dbg !217
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 16, !dbg !218
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !218
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 64, !dbg !219
  %57 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !220
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 140, !dbg !220
  store ptr addrspace(271) %56, ptr addrspace(271) %58, align 4, !dbg !221
  %59 = load ptr addrspace(271), ptr %2, align 4, !dbg !222
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 16, !dbg !223
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !223
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 128, !dbg !224
  %63 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !225
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 148, !dbg !225
  store ptr addrspace(271) %62, ptr addrspace(271) %64, align 4, !dbg !226
  %65 = load ptr addrspace(271), ptr %2, align 4, !dbg !227
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !228
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !228
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 192, !dbg !229
  %69 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !230
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 144, !dbg !230
  store ptr addrspace(271) %68, ptr addrspace(271) %70, align 4, !dbg !231
  %71 = load ptr addrspace(271), ptr %2, align 4, !dbg !232
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 16, !dbg !233
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !233
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 256, !dbg !234
  %75 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !235
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 128, !dbg !235
  store ptr addrspace(271) %74, ptr addrspace(271) %76, align 4, !dbg !236
  %77 = load ptr addrspace(271), ptr %2, align 4, !dbg !237
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 16, !dbg !238
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !238
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 320, !dbg !239
  %81 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !240
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 136, !dbg !240
  store ptr addrspace(271) %80, ptr addrspace(271) %82, align 4, !dbg !241
  %83 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !242
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !243
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !243
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 12, !dbg !244
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !244
  %88 = and i32 %87, -4, !dbg !245
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 %88, !dbg !246
  store ptr addrspace(271) %89, ptr %2, align 4, !dbg !247, !DIAssignID !248
    #dbg_assign(ptr addrspace(271) %89, !157, !DIExpression(), !248, ptr %2, !DIExpression(), !159)
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !249
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %90, ptr noundef %90) #4, !dbg !250
  %91 = load ptr addrspace(271), ptr %2, align 4, !dbg !251
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 16, !dbg !252
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !252
  %94 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !253
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 100, !dbg !253
  store ptr addrspace(271) %93, ptr addrspace(271) %95, align 4, !dbg !254
  %96 = load ptr addrspace(271), ptr %2, align 4, !dbg !255
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 16, !dbg !256
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !256
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 64, !dbg !257
  %100 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !258
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 104, !dbg !258
  store ptr addrspace(271) %99, ptr addrspace(271) %101, align 4, !dbg !259
  %102 = load ptr addrspace(271), ptr %2, align 4, !dbg !260
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !261
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !261
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 128, !dbg !262
  %106 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !263
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 108, !dbg !263
  store ptr addrspace(271) %105, ptr addrspace(271) %107, align 4, !dbg !264
  %108 = load ptr addrspace(271), ptr %2, align 4, !dbg !265
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 16, !dbg !266
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !266
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 192, !dbg !267
  %112 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !268
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 112, !dbg !268
  store ptr addrspace(271) %111, ptr addrspace(271) %113, align 4, !dbg !269
  %114 = load ptr addrspace(271), ptr %2, align 4, !dbg !270
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 16, !dbg !271
  %116 = load ptr addrspace(271), ptr addrspace(271) %115, align 4, !dbg !271
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 256, !dbg !272
  %118 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !273
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 116, !dbg !273
  store ptr addrspace(271) %117, ptr addrspace(271) %119, align 4, !dbg !274
  %120 = load ptr addrspace(271), ptr %2, align 4, !dbg !275
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 16, !dbg !276
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !276
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 320, !dbg !277
  %124 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !278
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 120, !dbg !278
  store ptr addrspace(271) %123, ptr addrspace(271) %125, align 4, !dbg !279
  %126 = load ptr addrspace(271), ptr %2, align 4, !dbg !280
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 16, !dbg !281
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !281
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 384, !dbg !282
  %130 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !283
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 124, !dbg !283
  store ptr addrspace(271) %129, ptr addrspace(271) %131, align 4, !dbg !284
  %132 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !285
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 4, !dbg !286
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !286
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 56, !dbg !287
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !287
  %137 = and i32 %136, -4, !dbg !288
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 %137, !dbg !289
  store ptr addrspace(271) %138, ptr %2, align 4, !dbg !290, !DIAssignID !291
    #dbg_assign(ptr addrspace(271) %138, !157, !DIExpression(), !291, ptr %2, !DIExpression(), !159)
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !292
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %139, ptr noundef %139) #4, !dbg !293
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !294
  %141 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !295
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 164, !dbg !296
  store ptr addrspace(271) %140, ptr addrspace(271) %142, align 4, !dbg !297
  %143 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !298
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 4, !dbg !299
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !299
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 20, !dbg !300
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !300
  %148 = and i32 %147, -4, !dbg !301
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 %148, !dbg !302
  store ptr addrspace(271) %149, ptr %2, align 4, !dbg !303, !DIAssignID !304
    #dbg_assign(ptr addrspace(271) %149, !157, !DIExpression(), !304, ptr %2, !DIExpression(), !159)
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !305
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %150, ptr noundef %150) #4, !dbg !306
  %151 = load ptr addrspace(271), ptr %2, align 4, !dbg !307
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 16, !dbg !308
  %153 = load ptr addrspace(271), ptr addrspace(271) %152, align 4, !dbg !308
  %154 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !309
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 152, !dbg !309
  store ptr addrspace(271) %153, ptr addrspace(271) %155, align 4, !dbg !310
  %156 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !311
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 4, !dbg !312
  %158 = load ptr addrspace(271), ptr addrspace(271) %157, align 4, !dbg !312
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 24, !dbg !313
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !313
  %161 = and i32 %160, -4, !dbg !314
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 %161, !dbg !315
  store ptr addrspace(271) %162, ptr %2, align 4, !dbg !316, !DIAssignID !317
    #dbg_assign(ptr addrspace(271) %162, !157, !DIExpression(), !317, ptr %2, !DIExpression(), !159)
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !318
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %163, ptr noundef %163) #4, !dbg !319
  %164 = load ptr addrspace(271), ptr %2, align 4, !dbg !320
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 16, !dbg !321
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !321
  %167 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !322
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 76, !dbg !322
  store ptr addrspace(271) %166, ptr addrspace(271) %168, align 4, !dbg !323
  %169 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !324
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 4, !dbg !325
  %171 = load ptr addrspace(271), ptr addrspace(271) %170, align 4, !dbg !325
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 28, !dbg !326
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !326
  %174 = and i32 %173, -4, !dbg !327
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 %174, !dbg !328
  store ptr addrspace(271) %175, ptr %2, align 4, !dbg !329, !DIAssignID !330
    #dbg_assign(ptr addrspace(271) %175, !157, !DIExpression(), !330, ptr %2, !DIExpression(), !159)
  %176 = addrspacecast ptr addrspace(271) %175 to ptr, !dbg !331
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %176, ptr noundef %176) #4, !dbg !332
  %177 = load ptr addrspace(271), ptr %2, align 4, !dbg !333
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !334
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !334
  %180 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !335
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 72, !dbg !335
  store ptr addrspace(271) %179, ptr addrspace(271) %181, align 4, !dbg !336
  %182 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !337
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 4, !dbg !338
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !338
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 32, !dbg !339
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !339
  %187 = and i32 %186, -4, !dbg !340
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 %187, !dbg !341
  store ptr addrspace(271) %188, ptr %2, align 4, !dbg !342, !DIAssignID !343
    #dbg_assign(ptr addrspace(271) %188, !157, !DIExpression(), !343, ptr %2, !DIExpression(), !159)
  %189 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !344
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %189, ptr noundef %189) #4, !dbg !345
  %190 = load ptr addrspace(271), ptr %2, align 4, !dbg !346
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 16, !dbg !347
  %192 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !347
  %193 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !348
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 84, !dbg !348
  store ptr addrspace(271) %192, ptr addrspace(271) %194, align 4, !dbg !349
  %195 = load ptr addrspace(271), ptr %2, align 4, !dbg !350
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 16, !dbg !351
  %197 = load ptr addrspace(271), ptr addrspace(271) %196, align 4, !dbg !351
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 64, !dbg !352
  %199 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !353
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 96, !dbg !353
  store ptr addrspace(271) %198, ptr addrspace(271) %200, align 4, !dbg !354
  %201 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !355
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 4, !dbg !356
  %203 = load ptr addrspace(271), ptr addrspace(271) %202, align 4, !dbg !356
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 36, !dbg !357
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !357
  %206 = and i32 %205, -4, !dbg !358
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 %206, !dbg !359
  store ptr addrspace(271) %207, ptr %2, align 4, !dbg !360, !DIAssignID !361
    #dbg_assign(ptr addrspace(271) %207, !157, !DIExpression(), !361, ptr %2, !DIExpression(), !159)
  %208 = addrspacecast ptr addrspace(271) %207 to ptr, !dbg !362
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %208, ptr noundef %208) #4, !dbg !363
  %209 = load ptr addrspace(271), ptr %2, align 4, !dbg !364
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 16, !dbg !365
  %211 = load ptr addrspace(271), ptr addrspace(271) %210, align 4, !dbg !365
  %212 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !366
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 80, !dbg !366
  store ptr addrspace(271) %211, ptr addrspace(271) %213, align 4, !dbg !367
  %214 = load ptr addrspace(271), ptr %2, align 4, !dbg !368
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 16, !dbg !369
  %216 = load ptr addrspace(271), ptr addrspace(271) %215, align 4, !dbg !369
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 64, !dbg !370
  %218 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !371
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 92, !dbg !371
  store ptr addrspace(271) %217, ptr addrspace(271) %219, align 4, !dbg !372
  %220 = load ptr addrspace(271), ptr %2, align 4, !dbg !373
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 16, !dbg !374
  %222 = load ptr addrspace(271), ptr addrspace(271) %221, align 4, !dbg !374
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 128, !dbg !375
  %224 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !376
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 88, !dbg !376
  store ptr addrspace(271) %223, ptr addrspace(271) %225, align 4, !dbg !377
  %226 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !378
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 4, !dbg !379
  %228 = load ptr addrspace(271), ptr addrspace(271) %227, align 4, !dbg !379
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 40, !dbg !380
  %230 = load i32, ptr addrspace(271) %229, align 4, !dbg !380
  %231 = and i32 %230, -4, !dbg !381
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 %231, !dbg !382
  store ptr addrspace(271) %232, ptr %2, align 4, !dbg !383, !DIAssignID !384
    #dbg_assign(ptr addrspace(271) %232, !157, !DIExpression(), !384, ptr %2, !DIExpression(), !159)
  %233 = addrspacecast ptr addrspace(271) %232 to ptr, !dbg !385
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %233, ptr noundef %233) #4, !dbg !386
  %234 = load ptr addrspace(271), ptr %2, align 4, !dbg !387
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 16, !dbg !388
  %236 = load ptr addrspace(271), ptr addrspace(271) %235, align 4, !dbg !388
  %237 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !389
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 60, !dbg !390
  store ptr addrspace(271) %236, ptr addrspace(271) %238, align 4, !dbg !391
  %239 = load ptr addrspace(271), ptr %2, align 4, !dbg !392
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 16, !dbg !393
  %241 = load ptr addrspace(271), ptr addrspace(271) %240, align 4, !dbg !393
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 64, !dbg !394
  %243 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !395
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 64, !dbg !395
  store ptr addrspace(271) %242, ptr addrspace(271) %244, align 4, !dbg !396
  %245 = load ptr addrspace(271), ptr %2, align 4, !dbg !397
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 16, !dbg !398
  %247 = load ptr addrspace(271), ptr addrspace(271) %246, align 4, !dbg !398
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 128, !dbg !399
  %249 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !400
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 68, !dbg !400
  store ptr addrspace(271) %248, ptr addrspace(271) %250, align 4, !dbg !401
  %251 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !402
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 12, !dbg !403
  %253 = addrspacecast ptr addrspace(271) %252 to ptr, !dbg !404
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 4, !dbg !405
  %255 = load ptr addrspace(271), ptr addrspace(271) %254, align 4, !dbg !405
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 44, !dbg !406
  %257 = load i32, ptr addrspace(271) %256, align 4, !dbg !406
  %258 = and i32 %257, -4, !dbg !407
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 %258, !dbg !408
  %260 = addrspacecast ptr addrspace(271) %259 to ptr, !dbg !409
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 60, !dbg !410
  %262 = addrspacecast ptr addrspace(271) %261 to ptr, !dbg !411
  call void @Flash_Create(ptr noundef %253, ptr noundef %260, ptr noundef %262) #4, !dbg !412
  %263 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !413
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 12, !dbg !414
  %265 = addrspacecast ptr addrspace(271) %264 to ptr, !dbg !415
  call void @Flash_Play(ptr noundef %265, i32 noundef 1) #4, !dbg !416
  %266 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !417
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 4, !dbg !418
  %268 = load ptr addrspace(271), ptr addrspace(271) %267, align 4, !dbg !418
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 48, !dbg !419
  %270 = load i32, ptr addrspace(271) %269, align 4, !dbg !419
  %271 = and i32 %270, -4, !dbg !420
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 %271, !dbg !421
  %273 = addrspacecast ptr addrspace(271) %272 to ptr, !dbg !422
  call void @Dialog_Init(ptr noundef %273, ptr noundef null, i32 noundef 0) #4, !dbg !423
  call void @McFlow_Init(i32 noundef 1) #4, !dbg !424
  %274 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !425
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 20, !dbg !427
  %276 = load i32, ptr addrspace(271) %275, align 4, !dbg !427
  %277 = and i32 %276, 8, !dbg !428
  %278 = icmp eq i32 %277, 0, !dbg !429
  %279 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !430
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 180, !dbg !430
  %281 = select i1 %278, i32 1, i32 2
  %282 = lshr exact i32 %277, 3
  store i32 %281, ptr addrspace(271) %280, align 4, !dbg !430
  %283 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !430
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 172, !dbg !430
  store i32 %282, ptr addrspace(271) %284, align 4, !dbg !430
  %285 = call i32 @Rand_Range(i32 noundef 6) #4, !dbg !431
  %286 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !432
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 192, !dbg !433
  store i32 %285, ptr addrspace(271) %287, align 4, !dbg !434
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !435
  ret void, !dbg !436
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !437 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !441 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !444 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !447 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !450 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !453 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !457 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !460 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !463 dso_local void @McFlow_Init(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !464 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Title_Term() local_unnamed_addr #0 !dbg !467 {
  tail call void @Dialog_Term() #4, !dbg !472
  tail call void @McFlow_Term() #4, !dbg !473
    #dbg_value(i32 0, !471, !DIExpression(), !474)
    #dbg_value(i32 poison, !471, !DIExpression(), !474)
  %1 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !475
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !478
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !479
  tail call void @Flash_Destroy(ptr noundef %3) #4, !dbg !480
    #dbg_value(i32 poison, !471, !DIExpression(), !474)
  %4 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !481
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !483
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !483
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !484
  br i1 %7, label %13, label %8, !dbg !485

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !486
  tail call void @Heap_Free(ptr noundef %9) #4, !dbg !488
  %10 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !489
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !490
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !491
  %12 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !492
  br label %13, !dbg !494

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !492
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !495
  br i1 %15, label %18, label %16, !dbg !496

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !497
  tail call void @Heap_Free(ptr noundef %17) #4, !dbg !499
  store ptr addrspace(271) null, ptr @gTitle, align 4, !dbg !500
  br label %18, !dbg !501

18:                                               ; preds = %16, %13
  ret void, !dbg !502
}

; Function Attrs: noimplicitfloat
declare !dbg !503 dso_local void @Dialog_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !504 dso_local void @McFlow_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !505 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !508 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Title_Draw() local_unnamed_addr #0 !dbg !511 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !538
    #dbg_assign(i1 poison, !513, !DIExpression(), !538, ptr %1, !DIExpression(), !539)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !540
    #dbg_assign(i1 poison, !519, !DIExpression(), !540, ptr %2, !DIExpression(), !539)
  %3 = alloca [64 x i8], align 16, !DIAssignID !541
    #dbg_assign(i1 poison, !528, !DIExpression(), !541, ptr %3, !DIExpression(), !539)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !542
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !543
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !544
  %4 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !545
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184, !dbg !546
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !546
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 172, !dbg !547
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !547
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 180, !dbg !548
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !548
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 8), align 4, !dbg !549
  tail call void @Port_EsenciaTitle(i32 noundef %6, i32 noundef %8, i32 noundef %10, i32 noundef %11) #4, !dbg !550
  %12 = tail call i32 @Port_EsenciaTitleReady() #4, !dbg !551
  %13 = icmp eq i32 %12, 0, !dbg !552
  br i1 %13, label %16, label %14, !dbg !553

14:                                               ; preds = %0
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 8), align 4, !dbg !554
    #dbg_value(i32 %15, !535, !DIExpression(), !555)
  store i32 128, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 8), align 4, !dbg !556
  tail call void @ColorFade_Draw() #4, !dbg !557
  store i32 %15, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 8), align 4, !dbg !558
  br label %50

16:                                               ; preds = %0
  %17 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !559
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 56, !dbg !560
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !560
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !559
  tail call void @Sprite_DrawPicture(ptr noundef %20, i32 noundef 0, i32 noundef 0, i32 noundef 128) #4, !dbg !561
  %21 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !562
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !563
    #dbg_value(ptr addrspace(271) %22, !533, !DIExpression(), !539)
    #dbg_value(i32 0, !532, !DIExpression(), !539)
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 8
    #dbg_value(i32 0, !532, !DIExpression(), !539)
  %26 = addrspacecast ptr addrspace(271) %22 to ptr
    #dbg_value(i32 0, !532, !DIExpression(), !539)
  store i32 0, ptr %23, align 4, !dbg !564, !DIAssignID !567
    #dbg_assign(i32 0, !519, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !567, ptr %23, !DIExpression(), !539)
  store i32 256, ptr %24, align 4, !dbg !568, !DIAssignID !569
    #dbg_assign(i32 256, !519, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !569, ptr %24, !DIExpression(), !539)
  store i32 0, ptr %2, align 4, !dbg !570, !DIAssignID !571
    #dbg_assign(i32 0, !519, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !571, ptr %2, !DIExpression(), !539)
  store i32 512, ptr %25, align 4, !dbg !572, !DIAssignID !573
    #dbg_assign(i32 512, !519, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !573, ptr %25, !DIExpression(), !539)
  %27 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef 1) #4, !dbg !574
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !575
  %28 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !576
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 200, !dbg !577
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !578
  call void @FlashAnim_Scroll(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %30, ptr noundef null, float noundef 0xBFE6C16C00000000, float noundef 0.000000e+00) #4, !dbg !579
    #dbg_value(i32 1, !532, !DIExpression(), !539)
  store i32 0, ptr %23, align 4, !dbg !580, !DIAssignID !567
    #dbg_assign(i32 0, !519, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !567, ptr %23, !DIExpression(), !539)
  store i32 256, ptr %24, align 4, !dbg !581, !DIAssignID !569
    #dbg_assign(i32 256, !519, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !569, ptr %24, !DIExpression(), !539)
  store i32 0, ptr %2, align 4, !dbg !582, !DIAssignID !571
    #dbg_assign(i32 0, !519, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !571, ptr %2, !DIExpression(), !539)
  store i32 512, ptr %25, align 4, !dbg !583, !DIAssignID !573
    #dbg_assign(i32 512, !519, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !573, ptr %25, !DIExpression(), !539)
  %31 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef 2) #4, !dbg !574
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !575
  %32 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !576
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 204, !dbg !576
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !578
  call void @FlashAnim_Scroll(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %34, ptr noundef null, float noundef 0xBFF1111100000000, float noundef 0.000000e+00) #4, !dbg !579
    #dbg_value(i32 2, !532, !DIExpression(), !539)
    #dbg_value(i32 0, !532, !DIExpression(), !539)
    #dbg_value(i32 0, !532, !DIExpression(), !539)
  store i32 0, ptr %23, align 4, !dbg !584, !DIAssignID !587
    #dbg_assign(i32 0, !519, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !587, ptr %23, !DIExpression(), !539)
  store i32 32, ptr %24, align 4, !dbg !588, !DIAssignID !589
    #dbg_assign(i32 32, !519, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !589, ptr %24, !DIExpression(), !539)
  store i32 0, ptr %2, align 4, !dbg !590, !DIAssignID !591
    #dbg_assign(i32 0, !519, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !591, ptr %2, !DIExpression(), !539)
  store i32 512, ptr %25, align 4, !dbg !592, !DIAssignID !593
    #dbg_assign(i32 512, !519, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !593, ptr %25, !DIExpression(), !539)
  %35 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef 1) #4, !dbg !594
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !595
  %36 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !596
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 180, !dbg !597
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !597
  %39 = icmp sgt i32 %38, 0, !dbg !598
  %40 = select i1 %39, float 1.000000e+00, float 5.000000e-01, !dbg !599
  call void @Flash_ClipSetColor(ptr noundef %26, ptr noundef nonnull %1, float noundef %40) #4, !dbg !600
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef nonnull %3, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #4, !dbg !601
  call void @Flash_ClipSetUv(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !602
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef nonnull %3, ptr noundef nonnull @.str.3, ptr noundef nonnull %1) #4, !dbg !603
  call void @Flash_ClipSetUv(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !604
    #dbg_value(i32 1, !532, !DIExpression(), !539)
  store i32 32, ptr %23, align 4, !dbg !605, !DIAssignID !587
    #dbg_assign(i32 32, !519, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !587, ptr %23, !DIExpression(), !539)
  store i32 64, ptr %24, align 4, !dbg !606, !DIAssignID !589
    #dbg_assign(i32 64, !519, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !589, ptr %24, !DIExpression(), !539)
  store i32 0, ptr %2, align 4, !dbg !607, !DIAssignID !591
    #dbg_assign(i32 0, !519, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !591, ptr %2, !DIExpression(), !539)
  store i32 512, ptr %25, align 4, !dbg !608, !DIAssignID !593
    #dbg_assign(i32 512, !519, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !593, ptr %25, !DIExpression(), !539)
  %41 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef 2) #4, !dbg !594
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !595
  %42 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !596
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 180, !dbg !597
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !597
  %45 = icmp sgt i32 %44, 1, !dbg !598
  %46 = select i1 %45, float 1.000000e+00, float 5.000000e-01, !dbg !599
  call void @Flash_ClipSetColor(ptr noundef %26, ptr noundef nonnull %1, float noundef %46) #4, !dbg !600
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef nonnull %3, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #4, !dbg !601
  call void @Flash_ClipSetUv(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !602
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef nonnull %3, ptr noundef nonnull @.str.3, ptr noundef nonnull %1) #4, !dbg !603
  call void @Flash_ClipSetUv(ptr noundef %26, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !604
    #dbg_value(i32 2, !532, !DIExpression(), !539)
    #dbg_value(i32 poison, !532, !DIExpression(), !539)
  %47 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !609
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 12, !dbg !612
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !613
  call void @Flash_Draw(ptr noundef %49) #4, !dbg !614
  br label %50, !dbg !615

50:                                               ; preds = %16, %14
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !615
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !615
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !615
  ret void, !dbg !616
}

; Function Attrs: noimplicitfloat
declare !dbg !617 dso_local void @Port_EsenciaTitle(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !620 dso_local i32 @Port_EsenciaTitleReady() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !623 dso_local void @ColorFade_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !625 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !628 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !634 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !638 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !643 dso_local void @Flash_ClipSetColor(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !646 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !649 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Title_ClipGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !650 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !660
    #dbg_assign(i1 poison, !657, !DIExpression(), !660, ptr %4, !DIExpression(), !661)
  %5 = alloca [64 x i8], align 16, !DIAssignID !662
    #dbg_assign(i1 poison, !658, !DIExpression(), !662, ptr %5, !DIExpression(), !661)
    #dbg_value(i32 %0, !654, !DIExpression(), !661)
    #dbg_value(i32 %1, !655, !DIExpression(), !661)
    #dbg_value(ptr %2, !656, !DIExpression(), !661)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !663
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !664
  %6 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !665
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %0), !659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 12, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !661)
  switch i32 %1, label %14 [
    i32 1, label %7
    i32 2, label %9
  ], !dbg !666

7:                                                ; preds = %3
  %8 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.4) #4, !dbg !667
  br label %14, !dbg !669

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 172, !dbg !670
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !670
  %12 = add nsw i32 %11, 1, !dbg !671
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.1, i32 noundef %12) #4, !dbg !672
  br label %14, !dbg !673

14:                                               ; preds = %3, %9, %7
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !674
    #dbg_value(!DIArgList(ptr addrspace(271) %15, i32 %0), !659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !661)
  %16 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %15, i32 %0, !dbg !675
    #dbg_value(ptr addrspace(271) %16, !659, !DIExpression(), !661)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !676
  call void @Flash_FindLabel(ptr noundef %17, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #4, !dbg !677
  call void @Flash_ClipGotoLabel(ptr noundef %17, ptr noundef nonnull %4, ptr noundef %2) #4, !dbg !678
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !679
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !679
  ret void, !dbg !680
}

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Title_Update() local_unnamed_addr #0 !dbg !684 {
    #dbg_value(i32 0, !686, !DIExpression(), !687)
    #dbg_value(i32 poison, !686, !DIExpression(), !687)
  %1 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !688
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !691
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !692
  tail call void @Flash_Advance(ptr noundef %3) #4, !dbg !693
    #dbg_value(i32 poison, !686, !DIExpression(), !687)
  %4 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !694
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !696
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !696
  %7 = and i32 %6, 1, !dbg !697
  %8 = icmp eq i32 %7, 0, !dbg !698
  br i1 %8, label %11, label %9, !dbg !699

9:                                                ; preds = %0
  %10 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 55) #4, !dbg !700
  br label %11, !dbg !702

11:                                               ; preds = %9, %0
  ret void, !dbg !703
}

; Function Attrs: noimplicitfloat
declare !dbg !704 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Title_OnCardDone(ptr noundef writeonly captures(address_is_null) %0) #3 !dbg !708 {
    #dbg_value(ptr %0, !710, !DIExpression(), !711)
  %2 = icmp eq ptr %0, null, !dbg !712
  br i1 %2, label %4, label %3, !dbg !714

3:                                                ; preds = %1
  store i32 0, ptr %0, align 4, !dbg !715
  br label %4, !dbg !717

4:                                                ; preds = %3, %1
  %5 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !718
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 168, !dbg !719
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !720
  %8 = or i32 %7, 1, !dbg !721
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !722
  %9 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !723
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 168, !dbg !724
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !725
  %12 = or i32 %11, 2, !dbg !726
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !727
  %13 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !728
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 176, !dbg !729
  store i32 15, ptr addrspace(271) %14, align 4, !dbg !730
  ret void, !dbg !731
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Title_OnCardCancel() #0 !dbg !732 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !733
    #dbg_assign(i1 poison, !657, !DIExpression(), !733, ptr %1, !DIExpression(), !734)
  %2 = alloca [64 x i8], align 16, !DIAssignID !736
    #dbg_assign(i1 poison, !658, !DIExpression(), !736, ptr %2, !DIExpression(), !734)
    #dbg_value(i32 0, !654, !DIExpression(), !734)
    #dbg_value(i32 2, !655, !DIExpression(), !734)
    #dbg_value(ptr @.str.5, !656, !DIExpression(), !734)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !737
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !738
  %3 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !739
    #dbg_value(!DIArgList(ptr addrspace(271) %3, i32 0), !659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 12, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !734)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172, !dbg !740
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !740
  %6 = add nsw i32 %5, 1, !dbg !741
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.1, i32 noundef %6) #4, !dbg !742
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !743
    #dbg_value(!DIArgList(ptr addrspace(271) %8, i32 0), !659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !734)
    #dbg_value(ptr addrspace(271) %8, !659, !DIExpression(), !734)
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !744
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #4, !dbg !745
  call void @Flash_ClipGotoLabel(ptr noundef %9, ptr noundef nonnull %1, ptr noundef nonnull @.str.5) #4, !dbg !746
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !747
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !747
  ret void, !dbg !748
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Title_Input(ptr noundef %0) local_unnamed_addr #0 !dbg !749 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !752
    #dbg_assign(i1 poison, !657, !DIExpression(), !752, ptr %2, !DIExpression(), !753)
  %3 = alloca [64 x i8], align 16, !DIAssignID !758
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !759
    #dbg_assign(i1 poison, !657, !DIExpression(), !759, ptr %4, !DIExpression(), !760)
  %5 = alloca [64 x i8], align 16, !DIAssignID !762
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !763
    #dbg_assign(i1 poison, !657, !DIExpression(), !763, ptr %6, !DIExpression(), !764)
  %7 = alloca [64 x i8], align 16, !DIAssignID !768
    #dbg_value(ptr %0, !751, !DIExpression(), !769)
  %8 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 328), align 8, !dbg !770
  %9 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 336), align 16, !dbg !772
  %10 = tail call i32 @PrivateSession_Tick(i32 noundef %8, i32 noundef %9) #4, !dbg !773
  %11 = icmp ne i32 %10, 0, !dbg !774
  %12 = load i32, ptr @gPortOverlayOpen, align 4
  %13 = icmp ne i32 %12, 0
  %14 = select i1 %11, i1 true, i1 %13, !dbg !775
  br i1 %14, label %174, label %15, !dbg !775

15:                                               ; preds = %1
  %16 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !776
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 184, !dbg !778
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !778
  %19 = icmp eq i32 %18, 0, !dbg !779
  br i1 %19, label %20, label %30, !dbg !780

20:                                               ; preds = %15
  %21 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !781
  %22 = and i32 %21, 4096, !dbg !784
  %23 = icmp eq i32 %22, 0, !dbg !785
  br i1 %23, label %30, label %24, !dbg !786

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !787
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !789
  tail call void @Flash_GotoLabel(ptr noundef %26, ptr noundef nonnull @.str.6, i32 noundef 1) #4, !dbg !790
  %27 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !791
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 184, !dbg !792
  store i32 1, ptr addrspace(271) %28, align 4, !dbg !793
  %29 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !794
  br label %174, !dbg !795

30:                                               ; preds = %20, %15
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 20, !dbg !796
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !796
  %33 = and i32 %32, 2, !dbg !798
  %34 = icmp eq i32 %33, 0, !dbg !799
  br i1 %34, label %174, label %35, !dbg !800

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 168, !dbg !801
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !801
  %38 = and i32 %37, 4, !dbg !802
  %39 = icmp eq i32 %38, 0, !dbg !803
  br i1 %39, label %40, label %58, !dbg !804

40:                                               ; preds = %35
    #dbg_assign(i1 poison, !658, !DIExpression(), !768, ptr %7, !DIExpression(), !764)
    #dbg_value(i32 0, !654, !DIExpression(), !764)
    #dbg_value(i32 1, !655, !DIExpression(), !764)
    #dbg_value(ptr @.str.5, !656, !DIExpression(), !764)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !805
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !806
    #dbg_value(!DIArgList(ptr addrspace(271) %16, i32 0), !659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 12, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !764)
  %41 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.4) #4, !dbg !807
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !808
    #dbg_value(ptr addrspace(271) %42, !659, !DIExpression(), !764)
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !809
  call void @Flash_FindLabel(ptr noundef %43, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #4, !dbg !810
  call void @Flash_ClipGotoLabel(ptr noundef %43, ptr noundef nonnull %6, ptr noundef nonnull @.str.5) #4, !dbg !811
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !812
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !812
  %44 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !813
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 184, !dbg !814
  store i32 1, ptr addrspace(271) %45, align 4, !dbg !815
  %46 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !816
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 168, !dbg !817
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !818
  %49 = or i32 %48, 4, !dbg !819
  store i32 %49, ptr addrspace(271) %47, align 4, !dbg !820
  %50 = call i32 @Rand_Range(i32 noundef 7) #4, !dbg !821
  %51 = icmp eq i32 %50, 0, !dbg !823
  br i1 %51, label %56, label %52, !dbg !824

52:                                               ; preds = %40
  %53 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !825
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 192, !dbg !827
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !827
  br label %56, !dbg !828

56:                                               ; preds = %40, %52
  %57 = phi i32 [ %55, %52 ], [ 64, %40 ]
  call void @Voice_PlayWithSubtitle(ptr noundef null, i32 noundef 34553, i32 noundef %57) #4, !dbg !829
  br label %58, !dbg !830

58:                                               ; preds = %56, %35
  %59 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !830
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 184, !dbg !831
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !832
  switch i32 %61, label %174 [
    i32 1, label %62
    i32 2, label %96
  ], !dbg !833

62:                                               ; preds = %58
  %63 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !834
  %64 = and i32 %63, 4096, !dbg !835
  %65 = icmp eq i32 %64, 0, !dbg !836
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 196, !dbg !837
  br i1 %65, label %89, label %67, !dbg !838

67:                                               ; preds = %62
  store i32 0, ptr addrspace(271) %66, align 4, !dbg !839
  %68 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !840
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 12, !dbg !841
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !842
  call void @Flash_GotoLabel(ptr noundef %70, ptr noundef nonnull @.str.7, i32 noundef 1) #4, !dbg !843
    #dbg_assign(i1 poison, !658, !DIExpression(), !762, ptr %5, !DIExpression(), !760)
    #dbg_value(i32 0, !654, !DIExpression(), !760)
    #dbg_value(i32 1, !655, !DIExpression(), !760)
    #dbg_value(ptr @.str.8, !656, !DIExpression(), !760)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !844
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !845
  %71 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !846
    #dbg_value(!DIArgList(ptr addrspace(271) %71, i32 0), !659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 12, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !760)
  %72 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.4) #4, !dbg !847
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 12, !dbg !848
    #dbg_value(ptr addrspace(271) %73, !659, !DIExpression(), !760)
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !849
  call void @Flash_FindLabel(ptr noundef %74, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #4, !dbg !850
  call void @Flash_ClipGotoLabel(ptr noundef %74, ptr noundef nonnull %4, ptr noundef nonnull @.str.8) #4, !dbg !851
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !852
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !852
    #dbg_assign(i1 poison, !658, !DIExpression(), !758, ptr %3, !DIExpression(), !753)
    #dbg_value(i32 0, !654, !DIExpression(), !753)
    #dbg_value(i32 2, !655, !DIExpression(), !753)
    #dbg_value(ptr @.str.5, !656, !DIExpression(), !753)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !853
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !854
  %75 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !855
    #dbg_value(!DIArgList(ptr addrspace(271) %75, i32 0), !659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 12, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !753)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 172, !dbg !856
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !856
  %78 = add nsw i32 %77, 1, !dbg !857
  %79 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef %78) #4, !dbg !858
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 12, !dbg !859
    #dbg_value(ptr addrspace(271) %80, !659, !DIExpression(), !753)
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !860
  call void @Flash_FindLabel(ptr noundef %81, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #4, !dbg !861
  call void @Flash_ClipGotoLabel(ptr noundef %81, ptr noundef nonnull %2, ptr noundef nonnull @.str.5) #4, !dbg !862
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !863
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !863
  %82 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !864
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 184, !dbg !865
  store i32 2, ptr addrspace(271) %83, align 4, !dbg !866
  %84 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !867
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 192, !dbg !868
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !868
  %87 = add nsw i32 %86, 6, !dbg !869
  call void @Voice_PlayWithSubtitle(ptr noundef null, i32 noundef 34553, i32 noundef %87) #4, !dbg !870
  %88 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 56) #4, !dbg !871
  br label %174, !dbg !872

89:                                               ; preds = %62
    #dbg_value(ptr %0, !132, !DIExpression(), !873)
  %90 = load i32, ptr addrspace(271) %66, align 4, !dbg !876
  %91 = add nsw i32 %90, 1, !dbg !877
  store i32 %91, ptr addrspace(271) %66, align 4, !dbg !878
  %92 = icmp sgt i32 %90, 1799, !dbg !879
  br i1 %92, label %93, label %174, !dbg !880

93:                                               ; preds = %89
  %94 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !881
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 196, !dbg !882
  store i32 0, ptr addrspace(271) %95, align 4, !dbg !883
  call void @PrivateSession_Start(i32 noundef -1, i32 noundef 1) #4, !dbg !884
  br label %174, !dbg !885

96:                                               ; preds = %58
  %97 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !886
  %98 = and i32 %97, 1024, !dbg !888
  %99 = icmp eq i32 %98, 0, !dbg !889
  br i1 %99, label %103, label %100, !dbg !890

100:                                              ; preds = %96
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 196, !dbg !891
  store i32 0, ptr addrspace(271) %101, align 4, !dbg !893
  %102 = call i32 @Ui_QuitAsk() #4, !dbg !894
  br label %174, !dbg !895

103:                                              ; preds = %96
  %104 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !896
  %105 = and i32 %104, 8, !dbg !898
  %106 = icmp eq i32 %105, 0, !dbg !899
  br i1 %106, label %128, label %107, !dbg !900

107:                                              ; preds = %103
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 196, !dbg !901
  store i32 0, ptr addrspace(271) %108, align 4, !dbg !903
  %109 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !904
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 180, !dbg !906
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !906
  %112 = icmp sgt i32 %111, 1, !dbg !907
  br i1 %112, label %113, label %174, !dbg !908

113:                                              ; preds = %107
  call void @Title_ClipGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.9) #6, !dbg !909
  %114 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !911
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 172, !dbg !912
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !913
  %117 = add nsw i32 %116, -1, !dbg !914
  store i32 %117, ptr addrspace(271) %115, align 4, !dbg !915
  %118 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !916
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 172, !dbg !918
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !918
  %121 = icmp slt i32 %120, 0, !dbg !919
  br i1 %121, label %122, label %126, !dbg !920

122:                                              ; preds = %113
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 180, !dbg !921
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !921
  %125 = add nsw i32 %124, -1, !dbg !923
  store i32 %125, ptr addrspace(271) %119, align 4, !dbg !924
  br label %126, !dbg !925

126:                                              ; preds = %122, %113
  call void @Title_ClipGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.5) #6, !dbg !926
  %127 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !927
  br label %174, !dbg !928

128:                                              ; preds = %103
  %129 = and i32 %104, 4, !dbg !929
  %130 = icmp eq i32 %129, 0, !dbg !931
  br i1 %130, label %151, label %131, !dbg !932

131:                                              ; preds = %128
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 196, !dbg !933
  store i32 0, ptr addrspace(271) %132, align 4, !dbg !935
  %133 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !936
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 180, !dbg !938
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !938
  %136 = icmp sgt i32 %135, 1, !dbg !939
  br i1 %136, label %137, label %174, !dbg !940

137:                                              ; preds = %131
  call void @Title_ClipGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.9) #6, !dbg !941
  %138 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !943
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 172, !dbg !944
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !945
  %141 = add nsw i32 %140, 1, !dbg !946
  store i32 %141, ptr addrspace(271) %139, align 4, !dbg !947
  %142 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !948
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 172, !dbg !950
  %144 = load i32, ptr addrspace(271) %143, align 4, !dbg !950
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 180, !dbg !951
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !951
  %147 = icmp slt i32 %144, %146, !dbg !952
  br i1 %147, label %149, label %148, !dbg !953

148:                                              ; preds = %137
  store i32 0, ptr addrspace(271) %143, align 4, !dbg !954
  br label %149, !dbg !956

149:                                              ; preds = %148, %137
  call void @Title_ClipGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.5) #6, !dbg !957
  %150 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !958
  br label %174, !dbg !959

151:                                              ; preds = %128
  %152 = and i32 %97, 512, !dbg !960
  %153 = icmp eq i32 %152, 0, !dbg !962
  br i1 %153, label %173, label %154, !dbg !963

154:                                              ; preds = %151
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 196, !dbg !964
  store i32 0, ptr addrspace(271) %155, align 4, !dbg !966
  call void @Title_ClipGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.8) #6, !dbg !967
  %156 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !968
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 172, !dbg !969
  %158 = load i32, ptr addrspace(271) %157, align 4, !dbg !970
  switch i32 %158, label %171 [
    i32 0, label %159
    i32 1, label %160
  ], !dbg !971

159:                                              ; preds = %154
  call void @McFlow_Start(i32 noundef 3) #4, !dbg !972
  call void @McFlow_SetDoneCb(i32 noundef 0, ptr noundef nonnull @Title_OnCardDone, ptr noundef %0) #4, !dbg !974
  call void @McFlow_SetDoneCb(i32 noundef 1, ptr noundef nonnull @Title_OnCardCancel, ptr noundef null) #4, !dbg !975
  br label %171, !dbg !976

160:                                              ; preds = %154
  store i32 0, ptr %0, align 4, !dbg !977
  %161 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !978
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 168, !dbg !979
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !980
  %164 = or i32 %163, 1, !dbg !981
  store i32 %164, ptr addrspace(271) %162, align 4, !dbg !982
  %165 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !983
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 168, !dbg !984
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !985
  %168 = or i32 %167, 2, !dbg !986
  store i32 %168, ptr addrspace(271) %166, align 4, !dbg !987
  %169 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !988
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 176, !dbg !989
  store i32 15, ptr addrspace(271) %170, align 4, !dbg !990
  br label %171, !dbg !991

171:                                              ; preds = %154, %160, %159
  %172 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !992
  br label %174, !dbg !993

173:                                              ; preds = %151
  call void @Title_Idle(ptr poison) #6, !dbg !994
  br label %174

174:                                              ; preds = %93, %89, %126, %107, %171, %173, %131, %149, %67, %30, %1, %24, %58, %100
  ret void, !dbg !996
}

; Function Attrs: noimplicitfloat
declare !dbg !997 dso_local i32 @PrivateSession_Tick(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1000 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1003 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1006 dso_local i32 @Ui_QuitAsk() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1007 dso_local void @McFlow_Start(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1008 dso_local void @McFlow_SetDoneCb(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Title_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !1011 {
  %2 = alloca i32, align 4, !DIAssignID !1018
    #dbg_assign(i1 poison, !1016, !DIExpression(), !1018, ptr %2, !DIExpression(), !1019)
    #dbg_value(i32 %0, !1015, !DIExpression(), !1019)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1020
  store i32 1, ptr %2, align 4, !dbg !1021, !DIAssignID !1022
    #dbg_assign(i32 1, !1016, !DIExpression(), !1022, ptr %2, !DIExpression(), !1019)
    #dbg_value(i32 0, !1017, !DIExpression(), !1019)
  tail call void @Title_Init(i32 noundef %0) #6, !dbg !1023
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !1024
  br label %3, !dbg !1025

3:                                                ; preds = %47, %1
  %4 = phi i32 [ 0, %1 ], [ %44, %47 ]
  br label %5, !dbg !1026

5:                                                ; preds = %3, %37
  br label %6, !dbg !1026

6:                                                ; preds = %22, %5
    #dbg_value(i32 %4, !1017, !DIExpression(), !1019)
  %7 = tail call i32 @Port_NetFixedStart() #4, !dbg !1027
  %8 = icmp eq i32 %7, 0, !dbg !1028
  br i1 %8, label %9, label %12, !dbg !1026

9:                                                ; preds = %6
  %10 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.10, i32 noundef 0) #4, !dbg !1029
  %11 = icmp eq i32 %10, 0, !dbg !1030
  br i1 %11, label %12, label %48, !dbg !1031

12:                                               ; preds = %6, %9
  tail call void @Gfx_BeginFrame() #4, !dbg !1032
  tail call void @Pad_Update() #4, !dbg !1034
  tail call void @Snd_Update() #4, !dbg !1035
  tail call void @ColorFade_Update() #4, !dbg !1036
  %13 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1037
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 164, !dbg !1038
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1038
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1037
  tail call void @Sprite_DrawPicture(ptr noundef %16, i32 noundef 0, i32 noundef 0, i32 noundef 128) #4, !dbg !1039
  tail call void @ColorFade_Draw() #4, !dbg !1040
  tail call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !1041
  tail call void @Dma_Flush() #4, !dbg !1042
  tail call void @File_Stub264D90() #4, !dbg !1043
  %17 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1044
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !1046
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1046
  %20 = and i32 %19, 256, !dbg !1047
  %21 = icmp eq i32 %20, 0, !dbg !1048
  br i1 %21, label %23, label %22, !dbg !1049

22:                                               ; preds = %12, %31
  br label %6, !dbg !1027

23:                                               ; preds = %12
  %24 = tail call i32 @ColorFade_IsInDone() #4, !dbg !1050
  %25 = icmp eq i32 %24, 0, !dbg !1052
  br i1 %25, label %31, label %26, !dbg !1053

26:                                               ; preds = %23
  %27 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1054
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 168, !dbg !1056
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1057
  %30 = or i32 %29, 8, !dbg !1058
  store i32 %30, ptr addrspace(271) %28, align 4, !dbg !1059
  br label %31, !dbg !1060

31:                                               ; preds = %26, %23
  %32 = tail call i32 @ColorFade_IsFadingOut() #4, !dbg !1061
  %33 = icmp eq i32 %32, 0, !dbg !1063
  br i1 %33, label %34, label %22, !dbg !1064

34:                                               ; preds = %31
  %35 = tail call i32 @ColorFade_IsOutDone() #4, !dbg !1065
  %36 = icmp eq i32 %35, 0, !dbg !1067
  br i1 %36, label %37, label %48, !dbg !1068

37:                                               ; preds = %34
  %38 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1069
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 168, !dbg !1071
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1071
  %41 = and i32 %40, 8, !dbg !1072
  %42 = icmp eq i32 %41, 0, !dbg !1073
  br i1 %42, label %5, label %43, !dbg !1074

43:                                               ; preds = %37
  %44 = add nuw nsw i32 %4, 1, !dbg !1075
    #dbg_value(i32 %44, !1017, !DIExpression(), !1019)
  %45 = icmp samesign ugt i32 %4, 299, !dbg !1077
  br i1 %45, label %46, label %47, !dbg !1079

46:                                               ; preds = %43
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !1080
  br label %47, !dbg !1082

47:                                               ; preds = %46, %43
  br label %3, !dbg !1026

48:                                               ; preds = %34, %9
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !1083
  br label %49, !dbg !1084

49:                                               ; preds = %94, %48
  call void @Gfx_BeginFrame() #4, !dbg !1085
  call void @Pad_Update() #4, !dbg !1088
  call void @Snd_Update() #4, !dbg !1089
  call void @ColorFade_Update() #4, !dbg !1090
  %50 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1091
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 20, !dbg !1093
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1093
  %53 = and i32 %52, 256, !dbg !1094
  %54 = icmp eq i32 %53, 0, !dbg !1095
  br i1 %54, label %55, label %66, !dbg !1096

55:                                               ; preds = %49
    #dbg_value(i32 poison, !686, !DIExpression(), !1097)
  %56 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1100
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 12, !dbg !1101
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1102
  call void @Flash_Advance(ptr noundef %58) #4, !dbg !1103
  %59 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1104
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 28, !dbg !1105
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1105
  %62 = and i32 %61, 1, !dbg !1106
  %63 = icmp eq i32 %62, 0, !dbg !1107
  br i1 %63, label %66, label %64, !dbg !1108

64:                                               ; preds = %55
  %65 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 55) #4, !dbg !1109
  br label %66, !dbg !1110

66:                                               ; preds = %64, %55, %49
  call void @Title_Draw() #6, !dbg !1111
  %67 = call i32 @McFlow_Update() #4, !dbg !1112
  %68 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1113
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 188, !dbg !1114
  store i32 %67, ptr addrspace(271) %69, align 4, !dbg !1115
  call void @ColorFade_Draw() #4, !dbg !1116
  call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !1117
  call void @Dma_Flush() #4, !dbg !1118
  call void @File_Stub264D90() #4, !dbg !1119
  %70 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1120
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 20, !dbg !1122
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1122
  %73 = and i32 %72, 256, !dbg !1123
  %74 = icmp eq i32 %73, 0, !dbg !1124
  br i1 %74, label %75, label %94, !dbg !1125

75:                                               ; preds = %66
  %76 = call i32 @ColorFade_IsFadingOut() #4, !dbg !1126
  %77 = icmp eq i32 %76, 0, !dbg !1128
  br i1 %77, label %79, label %78, !dbg !1129

78:                                               ; preds = %75
  call void @Voice_FadeOutStep(i32 noundef 0) #4, !dbg !1130
  call void @Bgm_FadeOutStep() #4, !dbg !1132
  br label %94, !dbg !1133

79:                                               ; preds = %75
  %80 = call i32 @ColorFade_IsOutDone() #4, !dbg !1134
  %81 = icmp eq i32 %80, 0, !dbg !1136
  br i1 %81, label %82, label %100, !dbg !1137

82:                                               ; preds = %79
  %83 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1138
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 168, !dbg !1140
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1140
  %86 = and i32 %85, 2, !dbg !1141
  %87 = icmp eq i32 %86, 0, !dbg !1142
  br i1 %87, label %95, label %88, !dbg !1143

88:                                               ; preds = %82
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 176, !dbg !1144
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1147
  %91 = add nsw i32 %90, -1, !dbg !1148
  store i32 %91, ptr addrspace(271) %89, align 4, !dbg !1149
  %92 = icmp eq i32 %90, 0, !dbg !1150
  br i1 %92, label %93, label %94, !dbg !1151

93:                                               ; preds = %88
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !1152
  br label %94, !dbg !1154

94:                                               ; preds = %93, %88, %99, %95, %78, %66
  br label %49, !dbg !1085

95:                                               ; preds = %82
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 188, !dbg !1155
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1155
  %98 = icmp eq i32 %97, 0, !dbg !1157
  br i1 %98, label %99, label %94, !dbg !1158

99:                                               ; preds = %95
  call void @Title_Input(ptr noundef nonnull %2) #6, !dbg !1159
  br label %94, !dbg !1161

100:                                              ; preds = %79
  %101 = load i32, ptr %2, align 4, !dbg !1162
  %102 = icmp eq i32 %101, 0, !dbg !1164
  br i1 %102, label %103, label %108, !dbg !1165

103:                                              ; preds = %100
  %104 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1166
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 20, !dbg !1168
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1169
  %107 = or i32 %106, 8, !dbg !1170
  store i32 %107, ptr addrspace(271) %105, align 4, !dbg !1171
  br label %108, !dbg !1172

108:                                              ; preds = %103, %100
  %109 = call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #4, !dbg !1173
  call void @Port_EsenciaTitle(i32 noundef -1, i32 noundef 0, i32 noundef 0, i32 noundef 0) #4, !dbg !1174
  call void @Dialog_Term() #4, !dbg !1175
  call void @McFlow_Term() #4, !dbg !1177
    #dbg_value(i32 poison, !471, !DIExpression(), !1178)
  %110 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1179
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 12, !dbg !1180
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !1181
  call void @Flash_Destroy(ptr noundef %112) #4, !dbg !1182
  %113 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1183
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 4, !dbg !1184
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !1184
  %116 = icmp eq ptr addrspace(271) %115, null, !dbg !1185
  br i1 %116, label %122, label %117, !dbg !1186

117:                                              ; preds = %108
  %118 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !1187
  call void @Heap_Free(ptr noundef %118) #4, !dbg !1188
  %119 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1189
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 4, !dbg !1190
  store ptr addrspace(271) null, ptr addrspace(271) %120, align 4, !dbg !1191
  %121 = load ptr addrspace(271), ptr @gTitle, align 4, !dbg !1192
  br label %122, !dbg !1193

122:                                              ; preds = %117, %108
  %123 = phi ptr addrspace(271) [ %121, %117 ], [ %113, %108 ], !dbg !1192
  %124 = icmp eq ptr addrspace(271) %123, null, !dbg !1194
  br i1 %124, label %127, label %125, !dbg !1195

125:                                              ; preds = %122
  %126 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !1196
  call void @Heap_Free(ptr noundef %126) #4, !dbg !1197
  store ptr addrspace(271) null, ptr @gTitle, align 4, !dbg !1198
  br label %127, !dbg !1199

127:                                              ; preds = %122, %125
  call void @Dma_ResetBuffers() #4, !dbg !1200
  %128 = load i32, ptr %2, align 4, !dbg !1201
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1202
  ret i32 %128, !dbg !1203
}

; Function Attrs: noimplicitfloat
declare !dbg !1204 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1207 dso_local i32 @Port_NetFixedStart() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1208 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1211 dso_local void @Gfx_BeginFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1212 dso_local void @Pad_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1214 dso_local void @Snd_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1215 dso_local void @ColorFade_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1216 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1217 dso_local void @Dma_Flush() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1218 dso_local void @File_Stub264D90() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1219 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1222 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1223 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1224 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1225 dso_local i32 @McFlow_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1226 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1227 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1228 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1233 dso_local void @Dma_ResetBuffers() local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!119, !120, !121, !122, !123, !124, !125}
!llvm.ident = !{!126}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gTitle", scope: !2, file: !27, line: 11, type: !76, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !24, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_a_c.c", directory: "/tmp/bt3")
!4 = !{!5, !9, !12}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !14, line: 50, baseType: !15)
!14 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !14, line: 47, size: 160, elements: !16)
!16 = !{!17, !23}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !15, file: !14, line: 48, baseType: !18, size: 128)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !21)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !{!22}
!22 = !DISubrange(count: 4)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !15, file: !14, line: 49, baseType: !9, size: 32, offset: 128)
!24 = !{!0, !25, !32, !37, !39, !44, !49, !54, !59, !61, !66, !71}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !27, line: 164, type: !28, isLocal: true, isDefinition: true)
!27 = !DIFile(filename: "src/menu/menu_a_c.c", directory: "/tmp/bt3")
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 88, elements: !30)
!29 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!30 = !{!31}
!31 = !DISubrange(count: 11)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !27, line: 173, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 136, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 17)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !27, line: 176, type: !34, isLocal: true, isDefinition: true)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(scope: null, file: !27, line: 178, type: !41, isLocal: true, isDefinition: true)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 128, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 16)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(scope: null, file: !27, line: 194, type: !46, isLocal: true, isDefinition: true)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 168, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 21)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !27, line: 226, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 96, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 12)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !27, line: 239, type: !56, isLocal: true, isDefinition: true)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 64, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 8)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !27, line: 262, type: !28, isLocal: true, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !27, line: 263, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 48, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 6)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !27, line: 283, type: !68, isLocal: true, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 104, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 13)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(scope: null, file: !27, line: 341, type: !73, isLocal: true, isDefinition: true)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 120, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 15)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "Title", file: !14, line: 235, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Title", file: !14, line: 218, size: 1664, elements: !79)
!79 = !{!80, !81, !82, !83, !99, !100, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !78, file: !14, line: 219, baseType: !5, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !78, file: !14, line: 220, baseType: !5, size: 32, offset: 32)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !78, file: !14, line: 221, baseType: !19, size: 32, offset: 64)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !78, file: !14, line: 222, baseType: !84, size: 352, offset: 96)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 352, elements: !97)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !14, line: 27, baseType: !86)
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !14, line: 20, size: 352, elements: !87)
!87 = !{!88, !89, !92, !93, !94, !95}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !86, file: !14, line: 21, baseType: !9, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !86, file: !14, line: 22, baseType: !90, size: 32, offset: 32)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !86, file: !14, line: 23, baseType: !6, size: 32, offset: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !86, file: !14, line: 24, baseType: !6, size: 32, offset: 96)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !86, file: !14, line: 25, baseType: !6, size: 32, offset: 128)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !86, file: !14, line: 26, baseType: !96, size: 192, offset: 160)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !64)
!97 = !{!98}
!98 = !DISubrange(count: 1)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !78, file: !14, line: 223, baseType: !91, size: 32, offset: 448)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !78, file: !14, line: 224, baseType: !101, size: 832, offset: 480)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 832, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 26)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "logo", scope: !78, file: !14, line: 225, baseType: !91, size: 32, offset: 1312)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !78, file: !14, line: 226, baseType: !19, size: 32, offset: 1344)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !78, file: !14, line: 227, baseType: !19, size: 32, offset: 1376)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !78, file: !14, line: 228, baseType: !19, size: 32, offset: 1408)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "itemCount", scope: !78, file: !14, line: 229, baseType: !19, size: 32, offset: 1440)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !78, file: !14, line: 230, baseType: !19, size: 32, offset: 1472)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "mcState", scope: !78, file: !14, line: 231, baseType: !19, size: 32, offset: 1504)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "voice", scope: !78, file: !14, line: 232, baseType: !19, size: 32, offset: 1536)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !78, file: !14, line: 233, baseType: !19, size: 32, offset: 1568)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "cloud", scope: !78, file: !14, line: 234, baseType: !114, size: 64, offset: 1600)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !115, size: 64, elements: !117)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !116)
!116 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!117 = !{!118}
!118 = !DISubrange(count: 2)
!119 = !{i32 7, !"Dwarf Version", i32 4}
!120 = !{i32 2, !"Debug Info Version", i32 3}
!121 = !{i32 1, !"wchar_size", i32 2}
!122 = !{i32 8, !"PIC Level", i32 2}
!123 = !{i32 7, !"uwtable", i32 2}
!124 = !{i32 1, !"MaxTLSAlign", i32 65536}
!125 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!126 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!127 = distinct !DISubprogram(name: "Title_Idle", scope: !27, file: !27, line: 34, type: !128, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !131, keyInstructions: true)
!128 = !DISubroutineType(types: !129)
!129 = !{null, !130}
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!131 = !{!132}
!132 = !DILocalVariable(name: "result", arg: 1, scope: !127, file: !27, line: 34, type: !130)
!133 = !DILocation(line: 0, scope: !127)
!134 = !DILocation(line: 35, column: 11, scope: !135)
!135 = distinct !DILexicalBlock(scope: !127, file: !27, line: 35, column: 9)
!136 = !DILocation(line: 35, column: 19, scope: !135)
!137 = !DILocation(line: 35, column: 9, scope: !135)
!138 = !DILocation(line: 35, column: 9, scope: !135, atomGroup: 1, atomRank: 2)
!139 = !DILocation(line: 35, column: 9, scope: !135, atomGroup: 1, atomRank: 1)
!140 = !DILocation(line: 35, column: 24, scope: !135, atomGroup: 2, atomRank: 2)
!141 = !DILocation(line: 35, column: 24, scope: !135, atomGroup: 2, atomRank: 1)
!142 = !DILocation(line: 36, column: 9, scope: !143)
!143 = distinct !DILexicalBlock(scope: !135, file: !27, line: 35, column: 33)
!144 = !DILocation(line: 36, column: 17, scope: !143)
!145 = !DILocation(line: 36, column: 22, scope: !143, atomGroup: 3, atomRank: 1)
!146 = !DILocation(line: 37, column: 9, scope: !143)
!147 = !DILocation(line: 38, column: 9, scope: !143, atomGroup: 4, atomRank: 1)
!148 = !DILocation(line: 53, column: 1, scope: !127, atomGroup: 5, atomRank: 1)
!149 = !DISubprogram(name: "PrivateSession_Start", scope: !27, file: !27, line: 33, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!150 = !DISubroutineType(types: !151)
!151 = !{null, !20, !20}
!152 = distinct !DISubprogram(name: "Title_Init", scope: !27, file: !27, line: 60, type: !153, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !155, keyInstructions: true)
!153 = !DISubroutineType(types: !154)
!154 = !{null, !19}
!155 = !{!156, !157}
!156 = !DILocalVariable(name: "section", arg: 1, scope: !152, file: !27, line: 60, type: !19)
!157 = !DILocalVariable(name: "res", scope: !152, file: !27, line: 61, type: !12)
!158 = distinct !DIAssignID()
!159 = !DILocation(line: 0, scope: !152)
!160 = !DILocation(line: 61, column: 5, scope: !152)
!161 = distinct !DIAssignID()
!162 = !DILocation(line: 63, column: 9, scope: !163)
!163 = distinct !DILexicalBlock(scope: !152, file: !27, line: 63, column: 9)
!164 = !DILocation(line: 63, column: 19, scope: !163, atomGroup: 2, atomRank: 2)
!165 = !DILocation(line: 63, column: 19, scope: !163, atomGroup: 2, atomRank: 1)
!166 = !DILocation(line: 64, column: 35, scope: !167)
!167 = distinct !DILexicalBlock(scope: !163, file: !27, line: 63, column: 25)
!168 = !DILocation(line: 64, column: 46, scope: !167)
!169 = !DILocation(line: 64, column: 55, scope: !167)
!170 = !DILocation(line: 64, column: 21, scope: !167, atomGroup: 3, atomRank: 3)
!171 = !DILocation(line: 64, column: 21, scope: !167, atomGroup: 3, atomRank: 2)
!172 = !DILocation(line: 64, column: 19, scope: !167, atomGroup: 3, atomRank: 1)
!173 = !DILocation(line: 65, column: 5, scope: !167)
!174 = !DILocation(line: 66, column: 14, scope: !152, atomGroup: 4, atomRank: 3)
!175 = !DILocation(line: 66, column: 14, scope: !152, atomGroup: 4, atomRank: 2)
!176 = !DILocation(line: 66, column: 12, scope: !152, atomGroup: 4, atomRank: 1)
!177 = !DILocation(line: 67, column: 5, scope: !152)
!178 = !DILocation(line: 68, column: 67, scope: !152)
!179 = !DILocation(line: 68, column: 82, scope: !152)
!180 = !DILocation(line: 68, column: 134, scope: !152)
!181 = !DILocation(line: 68, column: 78, scope: !152, atomGroup: 5, atomRank: 2)
!182 = !DILocation(line: 68, column: 5, scope: !152)
!183 = !DILocation(line: 68, column: 18, scope: !152, atomGroup: 5, atomRank: 1)
!184 = !DILocation(line: 69, column: 33, scope: !152)
!185 = !DILocation(line: 69, column: 41, scope: !152)
!186 = !DILocation(line: 69, column: 19, scope: !152, atomGroup: 6, atomRank: 3)
!187 = !DILocation(line: 69, column: 19, scope: !152, atomGroup: 6, atomRank: 2)
!188 = !DILocation(line: 69, column: 5, scope: !152)
!189 = !DILocation(line: 69, column: 13, scope: !152)
!190 = !DILocation(line: 69, column: 17, scope: !152, atomGroup: 6, atomRank: 1)
!191 = !DILocation(line: 70, column: 62, scope: !152)
!192 = !DILocation(line: 70, column: 70, scope: !152)
!193 = !DILocation(line: 70, column: 79, scope: !152)
!194 = !DILocation(line: 70, column: 127, scope: !152)
!195 = !DILocation(line: 70, column: 75, scope: !152, atomGroup: 7, atomRank: 2)
!196 = !DILocation(line: 70, column: 9, scope: !152, atomGroup: 7, atomRank: 1)
!197 = distinct !DIAssignID()
!198 = !DILocation(line: 70, column: 161, scope: !152)
!199 = !DILocation(line: 70, column: 135, scope: !152)
!200 = !DILocation(line: 71, column: 18, scope: !152, atomGroup: 8, atomRank: 2)
!201 = !DILocation(line: 71, column: 5, scope: !152)
!202 = !DILocation(line: 71, column: 13, scope: !152)
!203 = !DILocation(line: 71, column: 16, scope: !152, atomGroup: 8, atomRank: 1)
!204 = !DILocation(line: 72, column: 62, scope: !152)
!205 = !DILocation(line: 72, column: 70, scope: !152)
!206 = !DILocation(line: 72, column: 79, scope: !152)
!207 = !DILocation(line: 72, column: 127, scope: !152)
!208 = !DILocation(line: 72, column: 75, scope: !152, atomGroup: 9, atomRank: 2)
!209 = !DILocation(line: 72, column: 9, scope: !152, atomGroup: 9, atomRank: 1)
!210 = distinct !DIAssignID()
!211 = !DILocation(line: 72, column: 161, scope: !152)
!212 = !DILocation(line: 72, column: 135, scope: !152)
!213 = !DILocation(line: 73, column: 25, scope: !152)
!214 = !DILocation(line: 73, column: 31, scope: !152)
!215 = !DILocation(line: 73, column: 5, scope: !152)
!216 = !DILocation(line: 73, column: 21, scope: !152, atomGroup: 10, atomRank: 1)
!217 = !DILocation(line: 74, column: 25, scope: !152)
!218 = !DILocation(line: 74, column: 31, scope: !152)
!219 = !DILocation(line: 74, column: 35, scope: !152, atomGroup: 11, atomRank: 2)
!220 = !DILocation(line: 74, column: 5, scope: !152)
!221 = !DILocation(line: 74, column: 21, scope: !152, atomGroup: 11, atomRank: 1)
!222 = !DILocation(line: 75, column: 25, scope: !152)
!223 = !DILocation(line: 75, column: 31, scope: !152)
!224 = !DILocation(line: 75, column: 35, scope: !152, atomGroup: 12, atomRank: 2)
!225 = !DILocation(line: 75, column: 5, scope: !152)
!226 = !DILocation(line: 75, column: 21, scope: !152, atomGroup: 12, atomRank: 1)
!227 = !DILocation(line: 76, column: 25, scope: !152)
!228 = !DILocation(line: 76, column: 31, scope: !152)
!229 = !DILocation(line: 76, column: 35, scope: !152, atomGroup: 13, atomRank: 2)
!230 = !DILocation(line: 76, column: 5, scope: !152)
!231 = !DILocation(line: 76, column: 21, scope: !152, atomGroup: 13, atomRank: 1)
!232 = !DILocation(line: 77, column: 25, scope: !152)
!233 = !DILocation(line: 77, column: 31, scope: !152)
!234 = !DILocation(line: 77, column: 35, scope: !152, atomGroup: 14, atomRank: 2)
!235 = !DILocation(line: 77, column: 5, scope: !152)
!236 = !DILocation(line: 77, column: 21, scope: !152, atomGroup: 14, atomRank: 1)
!237 = !DILocation(line: 78, column: 25, scope: !152)
!238 = !DILocation(line: 78, column: 31, scope: !152)
!239 = !DILocation(line: 78, column: 35, scope: !152, atomGroup: 15, atomRank: 2)
!240 = !DILocation(line: 78, column: 5, scope: !152)
!241 = !DILocation(line: 78, column: 21, scope: !152, atomGroup: 15, atomRank: 1)
!242 = !DILocation(line: 79, column: 62, scope: !152)
!243 = !DILocation(line: 79, column: 70, scope: !152)
!244 = !DILocation(line: 79, column: 79, scope: !152)
!245 = !DILocation(line: 79, column: 127, scope: !152)
!246 = !DILocation(line: 79, column: 75, scope: !152, atomGroup: 16, atomRank: 2)
!247 = !DILocation(line: 79, column: 9, scope: !152, atomGroup: 16, atomRank: 1)
!248 = distinct !DIAssignID()
!249 = !DILocation(line: 79, column: 161, scope: !152)
!250 = !DILocation(line: 79, column: 135, scope: !152)
!251 = !DILocation(line: 80, column: 25, scope: !152)
!252 = !DILocation(line: 80, column: 31, scope: !152)
!253 = !DILocation(line: 80, column: 5, scope: !152)
!254 = !DILocation(line: 80, column: 21, scope: !152, atomGroup: 17, atomRank: 1)
!255 = !DILocation(line: 81, column: 25, scope: !152)
!256 = !DILocation(line: 81, column: 31, scope: !152)
!257 = !DILocation(line: 81, column: 35, scope: !152, atomGroup: 18, atomRank: 2)
!258 = !DILocation(line: 81, column: 5, scope: !152)
!259 = !DILocation(line: 81, column: 21, scope: !152, atomGroup: 18, atomRank: 1)
!260 = !DILocation(line: 82, column: 25, scope: !152)
!261 = !DILocation(line: 82, column: 31, scope: !152)
!262 = !DILocation(line: 82, column: 35, scope: !152, atomGroup: 19, atomRank: 2)
!263 = !DILocation(line: 82, column: 5, scope: !152)
!264 = !DILocation(line: 82, column: 21, scope: !152, atomGroup: 19, atomRank: 1)
!265 = !DILocation(line: 83, column: 25, scope: !152)
!266 = !DILocation(line: 83, column: 31, scope: !152)
!267 = !DILocation(line: 83, column: 35, scope: !152, atomGroup: 20, atomRank: 2)
!268 = !DILocation(line: 83, column: 5, scope: !152)
!269 = !DILocation(line: 83, column: 21, scope: !152, atomGroup: 20, atomRank: 1)
!270 = !DILocation(line: 84, column: 25, scope: !152)
!271 = !DILocation(line: 84, column: 31, scope: !152)
!272 = !DILocation(line: 84, column: 35, scope: !152, atomGroup: 21, atomRank: 2)
!273 = !DILocation(line: 84, column: 5, scope: !152)
!274 = !DILocation(line: 84, column: 21, scope: !152, atomGroup: 21, atomRank: 1)
!275 = !DILocation(line: 85, column: 25, scope: !152)
!276 = !DILocation(line: 85, column: 31, scope: !152)
!277 = !DILocation(line: 85, column: 35, scope: !152, atomGroup: 22, atomRank: 2)
!278 = !DILocation(line: 85, column: 5, scope: !152)
!279 = !DILocation(line: 85, column: 21, scope: !152, atomGroup: 22, atomRank: 1)
!280 = !DILocation(line: 86, column: 25, scope: !152)
!281 = !DILocation(line: 86, column: 31, scope: !152)
!282 = !DILocation(line: 86, column: 35, scope: !152, atomGroup: 23, atomRank: 2)
!283 = !DILocation(line: 86, column: 5, scope: !152)
!284 = !DILocation(line: 86, column: 21, scope: !152, atomGroup: 23, atomRank: 1)
!285 = !DILocation(line: 87, column: 62, scope: !152)
!286 = !DILocation(line: 87, column: 70, scope: !152)
!287 = !DILocation(line: 87, column: 79, scope: !152)
!288 = !DILocation(line: 87, column: 128, scope: !152)
!289 = !DILocation(line: 87, column: 75, scope: !152, atomGroup: 24, atomRank: 2)
!290 = !DILocation(line: 87, column: 9, scope: !152, atomGroup: 24, atomRank: 1)
!291 = distinct !DIAssignID()
!292 = !DILocation(line: 87, column: 162, scope: !152)
!293 = !DILocation(line: 87, column: 136, scope: !152)
!294 = !DILocation(line: 88, column: 20, scope: !152, atomGroup: 25, atomRank: 2)
!295 = !DILocation(line: 88, column: 5, scope: !152)
!296 = !DILocation(line: 88, column: 13, scope: !152)
!297 = !DILocation(line: 88, column: 18, scope: !152, atomGroup: 25, atomRank: 1)
!298 = !DILocation(line: 89, column: 62, scope: !152)
!299 = !DILocation(line: 89, column: 70, scope: !152)
!300 = !DILocation(line: 89, column: 79, scope: !152)
!301 = !DILocation(line: 89, column: 127, scope: !152)
!302 = !DILocation(line: 89, column: 75, scope: !152, atomGroup: 26, atomRank: 2)
!303 = !DILocation(line: 89, column: 9, scope: !152, atomGroup: 26, atomRank: 1)
!304 = distinct !DIAssignID()
!305 = !DILocation(line: 89, column: 161, scope: !152)
!306 = !DILocation(line: 89, column: 135, scope: !152)
!307 = !DILocation(line: 90, column: 25, scope: !152)
!308 = !DILocation(line: 90, column: 31, scope: !152)
!309 = !DILocation(line: 90, column: 5, scope: !152)
!310 = !DILocation(line: 90, column: 21, scope: !152, atomGroup: 27, atomRank: 1)
!311 = !DILocation(line: 91, column: 62, scope: !152)
!312 = !DILocation(line: 91, column: 70, scope: !152)
!313 = !DILocation(line: 91, column: 79, scope: !152)
!314 = !DILocation(line: 91, column: 127, scope: !152)
!315 = !DILocation(line: 91, column: 75, scope: !152, atomGroup: 28, atomRank: 2)
!316 = !DILocation(line: 91, column: 9, scope: !152, atomGroup: 28, atomRank: 1)
!317 = distinct !DIAssignID()
!318 = !DILocation(line: 91, column: 161, scope: !152)
!319 = !DILocation(line: 91, column: 135, scope: !152)
!320 = !DILocation(line: 92, column: 24, scope: !152)
!321 = !DILocation(line: 92, column: 30, scope: !152)
!322 = !DILocation(line: 92, column: 5, scope: !152)
!323 = !DILocation(line: 92, column: 20, scope: !152, atomGroup: 29, atomRank: 1)
!324 = !DILocation(line: 93, column: 62, scope: !152)
!325 = !DILocation(line: 93, column: 70, scope: !152)
!326 = !DILocation(line: 93, column: 79, scope: !152)
!327 = !DILocation(line: 93, column: 127, scope: !152)
!328 = !DILocation(line: 93, column: 75, scope: !152, atomGroup: 30, atomRank: 2)
!329 = !DILocation(line: 93, column: 9, scope: !152, atomGroup: 30, atomRank: 1)
!330 = distinct !DIAssignID()
!331 = !DILocation(line: 93, column: 161, scope: !152)
!332 = !DILocation(line: 93, column: 135, scope: !152)
!333 = !DILocation(line: 94, column: 24, scope: !152)
!334 = !DILocation(line: 94, column: 30, scope: !152)
!335 = !DILocation(line: 94, column: 5, scope: !152)
!336 = !DILocation(line: 94, column: 20, scope: !152, atomGroup: 31, atomRank: 1)
!337 = !DILocation(line: 95, column: 62, scope: !152)
!338 = !DILocation(line: 95, column: 70, scope: !152)
!339 = !DILocation(line: 95, column: 79, scope: !152)
!340 = !DILocation(line: 95, column: 127, scope: !152)
!341 = !DILocation(line: 95, column: 75, scope: !152, atomGroup: 32, atomRank: 2)
!342 = !DILocation(line: 95, column: 9, scope: !152, atomGroup: 32, atomRank: 1)
!343 = distinct !DIAssignID()
!344 = !DILocation(line: 95, column: 161, scope: !152)
!345 = !DILocation(line: 95, column: 135, scope: !152)
!346 = !DILocation(line: 96, column: 24, scope: !152)
!347 = !DILocation(line: 96, column: 30, scope: !152)
!348 = !DILocation(line: 96, column: 5, scope: !152)
!349 = !DILocation(line: 96, column: 20, scope: !152, atomGroup: 33, atomRank: 1)
!350 = !DILocation(line: 97, column: 24, scope: !152)
!351 = !DILocation(line: 97, column: 30, scope: !152)
!352 = !DILocation(line: 97, column: 34, scope: !152, atomGroup: 34, atomRank: 2)
!353 = !DILocation(line: 97, column: 5, scope: !152)
!354 = !DILocation(line: 97, column: 20, scope: !152, atomGroup: 34, atomRank: 1)
!355 = !DILocation(line: 98, column: 62, scope: !152)
!356 = !DILocation(line: 98, column: 70, scope: !152)
!357 = !DILocation(line: 98, column: 79, scope: !152)
!358 = !DILocation(line: 98, column: 127, scope: !152)
!359 = !DILocation(line: 98, column: 75, scope: !152, atomGroup: 35, atomRank: 2)
!360 = !DILocation(line: 98, column: 9, scope: !152, atomGroup: 35, atomRank: 1)
!361 = distinct !DIAssignID()
!362 = !DILocation(line: 98, column: 161, scope: !152)
!363 = !DILocation(line: 98, column: 135, scope: !152)
!364 = !DILocation(line: 99, column: 24, scope: !152)
!365 = !DILocation(line: 99, column: 30, scope: !152)
!366 = !DILocation(line: 99, column: 5, scope: !152)
!367 = !DILocation(line: 99, column: 20, scope: !152, atomGroup: 36, atomRank: 1)
!368 = !DILocation(line: 100, column: 24, scope: !152)
!369 = !DILocation(line: 100, column: 30, scope: !152)
!370 = !DILocation(line: 100, column: 34, scope: !152, atomGroup: 37, atomRank: 2)
!371 = !DILocation(line: 100, column: 5, scope: !152)
!372 = !DILocation(line: 100, column: 20, scope: !152, atomGroup: 37, atomRank: 1)
!373 = !DILocation(line: 101, column: 24, scope: !152)
!374 = !DILocation(line: 101, column: 30, scope: !152)
!375 = !DILocation(line: 101, column: 34, scope: !152, atomGroup: 38, atomRank: 2)
!376 = !DILocation(line: 101, column: 5, scope: !152)
!377 = !DILocation(line: 101, column: 20, scope: !152, atomGroup: 38, atomRank: 1)
!378 = !DILocation(line: 102, column: 62, scope: !152)
!379 = !DILocation(line: 102, column: 70, scope: !152)
!380 = !DILocation(line: 102, column: 79, scope: !152)
!381 = !DILocation(line: 102, column: 128, scope: !152)
!382 = !DILocation(line: 102, column: 75, scope: !152, atomGroup: 39, atomRank: 2)
!383 = !DILocation(line: 102, column: 9, scope: !152, atomGroup: 39, atomRank: 1)
!384 = distinct !DIAssignID()
!385 = !DILocation(line: 102, column: 162, scope: !152)
!386 = !DILocation(line: 102, column: 136, scope: !152)
!387 = !DILocation(line: 103, column: 24, scope: !152)
!388 = !DILocation(line: 103, column: 30, scope: !152)
!389 = !DILocation(line: 103, column: 5, scope: !152)
!390 = !DILocation(line: 103, column: 13, scope: !152)
!391 = !DILocation(line: 103, column: 20, scope: !152, atomGroup: 40, atomRank: 1)
!392 = !DILocation(line: 104, column: 24, scope: !152)
!393 = !DILocation(line: 104, column: 30, scope: !152)
!394 = !DILocation(line: 104, column: 34, scope: !152, atomGroup: 41, atomRank: 2)
!395 = !DILocation(line: 104, column: 5, scope: !152)
!396 = !DILocation(line: 104, column: 20, scope: !152, atomGroup: 41, atomRank: 1)
!397 = !DILocation(line: 105, column: 24, scope: !152)
!398 = !DILocation(line: 105, column: 30, scope: !152)
!399 = !DILocation(line: 105, column: 34, scope: !152, atomGroup: 42, atomRank: 2)
!400 = !DILocation(line: 105, column: 5, scope: !152)
!401 = !DILocation(line: 105, column: 20, scope: !152, atomGroup: 42, atomRank: 1)
!402 = !DILocation(line: 106, column: 19, scope: !152)
!403 = !DILocation(line: 106, column: 27, scope: !152)
!404 = !DILocation(line: 106, column: 18, scope: !152)
!405 = !DILocation(line: 106, column: 69, scope: !152)
!406 = !DILocation(line: 106, column: 78, scope: !152)
!407 = !DILocation(line: 106, column: 127, scope: !152)
!408 = !DILocation(line: 106, column: 74, scope: !152)
!409 = !DILocation(line: 106, column: 37, scope: !152)
!410 = !DILocation(line: 106, column: 143, scope: !152)
!411 = !DILocation(line: 106, column: 135, scope: !152)
!412 = !DILocation(line: 106, column: 5, scope: !152)
!413 = !DILocation(line: 107, column: 17, scope: !152)
!414 = !DILocation(line: 107, column: 25, scope: !152)
!415 = !DILocation(line: 107, column: 16, scope: !152)
!416 = !DILocation(line: 107, column: 5, scope: !152)
!417 = !DILocation(line: 108, column: 41, scope: !152)
!418 = !DILocation(line: 108, column: 49, scope: !152)
!419 = !DILocation(line: 108, column: 58, scope: !152)
!420 = !DILocation(line: 108, column: 107, scope: !152)
!421 = !DILocation(line: 108, column: 54, scope: !152)
!422 = !DILocation(line: 108, column: 17, scope: !152)
!423 = !DILocation(line: 108, column: 5, scope: !152)
!424 = !DILocation(line: 109, column: 5, scope: !152)
!425 = !DILocation(line: 110, column: 9, scope: !426)
!426 = distinct !DILexicalBlock(scope: !152, file: !27, line: 110, column: 9)
!427 = !DILocation(line: 110, column: 20, scope: !426)
!428 = !DILocation(line: 110, column: 26, scope: !426)
!429 = !DILocation(line: 110, column: 26, scope: !426, atomGroup: 43, atomRank: 2)
!430 = !DILocation(line: 0, scope: !426)
!431 = !DILocation(line: 117, column: 21, scope: !152, atomGroup: 48, atomRank: 2)
!432 = !DILocation(line: 117, column: 5, scope: !152)
!433 = !DILocation(line: 117, column: 13, scope: !152)
!434 = !DILocation(line: 117, column: 19, scope: !152, atomGroup: 48, atomRank: 1)
!435 = !DILocation(line: 118, column: 1, scope: !152)
!436 = !DILocation(line: 118, column: 1, scope: !152, atomGroup: 49, atomRank: 1)
!437 = !DISubprogram(name: "File_LoadSync", scope: !14, file: !14, line: 89, type: !438, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!438 = !DISubroutineType(types: !439)
!439 = !{!440, !19, !440, !19}
!440 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!441 = !DISubprogram(name: "Heap_Alloc", scope: !14, file: !14, line: 90, type: !442, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!442 = !DISubroutineType(types: !443)
!443 = !{!440, !19, !6, !19, !19}
!444 = !DISubprogram(name: "memset", scope: !14, file: !14, line: 88, type: !445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!445 = !DISubroutineType(types: !446)
!446 = !{!440, !440, !19, !6}
!447 = !DISubprogram(name: "Sprite_Unpack", scope: !14, file: !14, line: 92, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!448 = !DISubroutineType(types: !449)
!449 = !{!440, !440, !440, !130}
!450 = !DISubprogram(name: "Res_RelocateOffsets", scope: !14, file: !14, line: 94, type: !451, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!451 = !DISubroutineType(types: !452)
!452 = !{null, !440, !440, !440}
!453 = !DISubprogram(name: "Flash_Create", scope: !14, file: !14, line: 99, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!454 = !DISubroutineType(types: !455)
!455 = !{null, !456, !440, !440}
!456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!457 = !DISubprogram(name: "Flash_Play", scope: !14, file: !14, line: 103, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!458 = !DISubroutineType(types: !459)
!459 = !{null, !456, !19}
!460 = !DISubprogram(name: "Dialog_Init", scope: !14, file: !14, line: 148, type: !461, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!461 = !DISubroutineType(types: !462)
!462 = !{null, !440, !440, !19}
!463 = !DISubprogram(name: "McFlow_Init", scope: !14, file: !14, line: 150, type: !153, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!464 = !DISubprogram(name: "Rand_Range", scope: !14, file: !14, line: 98, type: !465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!465 = !DISubroutineType(types: !466)
!466 = !{!6, !6}
!467 = distinct !DISubprogram(name: "Title_Term", scope: !27, file: !27, line: 121, type: !468, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !470, keyInstructions: true)
!468 = !DISubroutineType(types: !469)
!469 = !{null}
!470 = !{!471}
!471 = !DILocalVariable(name: "i", scope: !467, file: !27, line: 122, type: !19)
!472 = !DILocation(line: 124, column: 5, scope: !467)
!473 = !DILocation(line: 125, column: 5, scope: !467)
!474 = !DILocation(line: 0, scope: !467)
!475 = !DILocation(line: 127, column: 24, scope: !476)
!476 = distinct !DILexicalBlock(scope: !477, file: !27, line: 126, column: 29)
!477 = distinct !DILexicalBlock(scope: !467, file: !27, line: 126, column: 5)
!478 = !DILocation(line: 127, column: 32, scope: !476)
!479 = !DILocation(line: 127, column: 23, scope: !476)
!480 = !DILocation(line: 127, column: 9, scope: !476)
!481 = !DILocation(line: 129, column: 9, scope: !482)
!482 = distinct !DILexicalBlock(scope: !467, file: !27, line: 129, column: 9)
!483 = !DILocation(line: 129, column: 17, scope: !482)
!484 = !DILocation(line: 129, column: 21, scope: !482, atomGroup: 6, atomRank: 2)
!485 = !DILocation(line: 129, column: 21, scope: !482, atomGroup: 6, atomRank: 1)
!486 = !DILocation(line: 130, column: 19, scope: !487)
!487 = distinct !DILexicalBlock(scope: !482, file: !27, line: 129, column: 27)
!488 = !DILocation(line: 130, column: 9, scope: !487)
!489 = !DILocation(line: 131, column: 9, scope: !487)
!490 = !DILocation(line: 131, column: 17, scope: !487)
!491 = !DILocation(line: 131, column: 21, scope: !487, atomGroup: 7, atomRank: 1)
!492 = !DILocation(line: 133, column: 9, scope: !493)
!493 = distinct !DILexicalBlock(scope: !467, file: !27, line: 133, column: 9)
!494 = !DILocation(line: 132, column: 5, scope: !487)
!495 = !DILocation(line: 133, column: 16, scope: !493, atomGroup: 8, atomRank: 2)
!496 = !DILocation(line: 133, column: 16, scope: !493, atomGroup: 8, atomRank: 1)
!497 = !DILocation(line: 134, column: 19, scope: !498)
!498 = distinct !DILexicalBlock(scope: !493, file: !27, line: 133, column: 22)
!499 = !DILocation(line: 134, column: 9, scope: !498)
!500 = !DILocation(line: 135, column: 16, scope: !498, atomGroup: 9, atomRank: 1)
!501 = !DILocation(line: 136, column: 5, scope: !498)
!502 = !DILocation(line: 137, column: 1, scope: !467, atomGroup: 10, atomRank: 1)
!503 = !DISubprogram(name: "Dialog_Term", scope: !14, file: !14, line: 149, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!504 = !DISubprogram(name: "McFlow_Term", scope: !14, file: !14, line: 151, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!505 = !DISubprogram(name: "Flash_Destroy", scope: !14, file: !14, line: 100, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!506 = !DISubroutineType(types: !507)
!507 = !{null, !456}
!508 = !DISubprogram(name: "Heap_Free", scope: !14, file: !14, line: 91, type: !509, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!509 = !DISubroutineType(types: !510)
!510 = !{null, !440}
!511 = distinct !DISubprogram(name: "Title_Draw", scope: !27, file: !27, line: 140, type: !468, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !512, keyInstructions: true)
!512 = !{!513, !519, !528, !532, !533, !535}
!513 = !DILocalVariable(name: "ref", scope: !511, file: !27, line: 141, type: !514)
!514 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !14, line: 35, baseType: !515)
!515 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !14, line: 32, size: 64, elements: !516)
!516 = !{!517, !518}
!517 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !515, file: !14, line: 33, baseType: !19, size: 32)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !515, file: !14, line: 34, baseType: !19, size: 32, offset: 32)
!519 = !DILocalVariable(name: "uv", scope: !511, file: !27, line: 142, type: !520)
!520 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !14, line: 44, baseType: !521)
!521 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !14, line: 38, size: 160, elements: !522)
!522 = !{!523, !524, !525, !526, !527}
!523 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !521, file: !14, line: 39, baseType: !19, size: 32)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !521, file: !14, line: 40, baseType: !19, size: 32, offset: 32)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !521, file: !14, line: 41, baseType: !19, size: 32, offset: 64)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !521, file: !14, line: 42, baseType: !19, size: 32, offset: 96)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !521, file: !14, line: 43, baseType: !19, size: 32, offset: 128)
!528 = !DILocalVariable(name: "name", scope: !511, file: !27, line: 143, type: !529)
!529 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 512, elements: !530)
!530 = !{!531}
!531 = !DISubrange(count: 64)
!532 = !DILocalVariable(name: "i", scope: !511, file: !27, line: 144, type: !19)
!533 = !DILocalVariable(name: "flash", scope: !511, file: !27, line: 145, type: !534)
!534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!535 = !DILocalVariable(name: "alpha", scope: !536, file: !27, line: 150, type: !19)
!536 = distinct !DILexicalBlock(scope: !537, file: !27, line: 149, column: 35)
!537 = distinct !DILexicalBlock(scope: !511, file: !27, line: 149, column: 9)
!538 = distinct !DIAssignID()
!539 = !DILocation(line: 0, scope: !511)
!540 = distinct !DIAssignID()
!541 = distinct !DIAssignID()
!542 = !DILocation(line: 141, column: 5, scope: !511)
!543 = !DILocation(line: 142, column: 5, scope: !511)
!544 = !DILocation(line: 143, column: 5, scope: !511)
!545 = !DILocation(line: 148, column: 23, scope: !511)
!546 = !DILocation(line: 148, column: 31, scope: !511)
!547 = !DILocation(line: 148, column: 45, scope: !511)
!548 = !DILocation(line: 148, column: 60, scope: !511)
!549 = !DILocation(line: 148, column: 81, scope: !511)
!550 = !DILocation(line: 148, column: 5, scope: !511)
!551 = !DILocation(line: 149, column: 9, scope: !537)
!552 = !DILocation(line: 149, column: 9, scope: !537, atomGroup: 1, atomRank: 2)
!553 = !DILocation(line: 149, column: 9, scope: !537, atomGroup: 1, atomRank: 1)
!554 = !DILocation(line: 150, column: 32, scope: !536, atomGroup: 2, atomRank: 2)
!555 = !DILocation(line: 0, scope: !536)
!556 = !DILocation(line: 151, column: 26, scope: !536, atomGroup: 3, atomRank: 1)
!557 = !DILocation(line: 152, column: 9, scope: !536)
!558 = !DILocation(line: 153, column: 26, scope: !536, atomGroup: 4, atomRank: 1)
!559 = !DILocation(line: 157, column: 24, scope: !511)
!560 = !DILocation(line: 157, column: 32, scope: !511)
!561 = !DILocation(line: 157, column: 5, scope: !511)
!562 = !DILocation(line: 158, column: 14, scope: !511)
!563 = !DILocation(line: 158, column: 22, scope: !511)
!564 = !DILocation(line: 160, column: 15, scope: !565, atomGroup: 10, atomRank: 1)
!565 = distinct !DILexicalBlock(scope: !566, file: !27, line: 159, column: 29)
!566 = distinct !DILexicalBlock(scope: !511, file: !27, line: 159, column: 5)
!567 = distinct !DIAssignID()
!568 = !DILocation(line: 161, column: 15, scope: !565, atomGroup: 11, atomRank: 1)
!569 = distinct !DIAssignID()
!570 = !DILocation(line: 162, column: 15, scope: !565, atomGroup: 12, atomRank: 1)
!571 = distinct !DIAssignID()
!572 = !DILocation(line: 163, column: 15, scope: !565, atomGroup: 13, atomRank: 1)
!573 = distinct !DIAssignID()
!574 = !DILocation(line: 164, column: 9, scope: !565)
!575 = !DILocation(line: 165, column: 9, scope: !565)
!576 = !DILocation(line: 166, column: 45, scope: !565)
!577 = !DILocation(line: 166, column: 53, scope: !565)
!578 = !DILocation(line: 166, column: 44, scope: !565)
!579 = !DILocation(line: 166, column: 9, scope: !565)
!580 = !DILocation(line: 160, column: 15, scope: !565, atomGroup: 56, atomRank: 1)
!581 = !DILocation(line: 161, column: 15, scope: !565, atomGroup: 57, atomRank: 1)
!582 = !DILocation(line: 162, column: 15, scope: !565, atomGroup: 58, atomRank: 1)
!583 = !DILocation(line: 163, column: 15, scope: !565, atomGroup: 59, atomRank: 1)
!584 = !DILocation(line: 169, column: 15, scope: !585, atomGroup: 19, atomRank: 1)
!585 = distinct !DILexicalBlock(scope: !586, file: !27, line: 168, column: 29)
!586 = distinct !DILexicalBlock(scope: !511, file: !27, line: 168, column: 5)
!587 = distinct !DIAssignID()
!588 = !DILocation(line: 170, column: 15, scope: !585, atomGroup: 20, atomRank: 1)
!589 = distinct !DIAssignID()
!590 = !DILocation(line: 171, column: 15, scope: !585, atomGroup: 21, atomRank: 1)
!591 = distinct !DIAssignID()
!592 = !DILocation(line: 172, column: 15, scope: !585, atomGroup: 22, atomRank: 1)
!593 = distinct !DIAssignID()
!594 = !DILocation(line: 173, column: 9, scope: !585)
!595 = !DILocation(line: 174, column: 9, scope: !585)
!596 = !DILocation(line: 175, column: 45, scope: !585)
!597 = !DILocation(line: 175, column: 53, scope: !585)
!598 = !DILocation(line: 175, column: 43, scope: !585)
!599 = !DILocation(line: 175, column: 41, scope: !585)
!600 = !DILocation(line: 175, column: 9, scope: !585)
!601 = !DILocation(line: 176, column: 9, scope: !585)
!602 = !DILocation(line: 177, column: 9, scope: !585)
!603 = !DILocation(line: 178, column: 9, scope: !585)
!604 = !DILocation(line: 179, column: 9, scope: !585)
!605 = !DILocation(line: 169, column: 15, scope: !585, atomGroup: 62, atomRank: 1)
!606 = !DILocation(line: 170, column: 15, scope: !585, atomGroup: 63, atomRank: 1)
!607 = !DILocation(line: 171, column: 15, scope: !585, atomGroup: 64, atomRank: 1)
!608 = !DILocation(line: 172, column: 15, scope: !585, atomGroup: 65, atomRank: 1)
!609 = !DILocation(line: 182, column: 21, scope: !610)
!610 = distinct !DILexicalBlock(scope: !611, file: !27, line: 181, column: 29)
!611 = distinct !DILexicalBlock(scope: !511, file: !27, line: 181, column: 5)
!612 = !DILocation(line: 182, column: 29, scope: !610)
!613 = !DILocation(line: 182, column: 20, scope: !610)
!614 = !DILocation(line: 182, column: 9, scope: !610)
!615 = !DILocation(line: 184, column: 1, scope: !511)
!616 = !DILocation(line: 184, column: 1, scope: !511, atomGroup: 30, atomRank: 1)
!617 = !DISubprogram(name: "Port_EsenciaTitle", scope: !27, file: !27, line: 6, type: !618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!618 = !DISubroutineType(types: !619)
!619 = !{null, !20, !20, !20, !20}
!620 = !DISubprogram(name: "Port_EsenciaTitleReady", scope: !27, file: !27, line: 7, type: !621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!621 = !DISubroutineType(types: !622)
!622 = !{!20}
!623 = !DISubprogram(name: "ColorFade_Draw", scope: !624, file: !624, line: 33, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!624 = !DIFile(filename: "include/sys/color_fade.h", directory: "/tmp/bt3")
!625 = !DISubprogram(name: "Sprite_DrawPicture", scope: !14, file: !14, line: 93, type: !626, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!626 = !DISubroutineType(types: !627)
!627 = !{null, !440, !19, !19, !19}
!628 = !DISubprogram(name: "sprintf", scope: !14, file: !14, line: 87, type: !629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!629 = !DISubroutineType(types: !630)
!630 = !{!19, !631, !632, null}
!631 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!632 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !633, size: 64)
!633 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!634 = !DISubprogram(name: "Flash_FindLabel", scope: !14, file: !14, line: 105, type: !635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !456, !631, !631, !637}
!637 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !514, size: 64)
!638 = !DISubprogram(name: "FlashAnim_Scroll", scope: !14, file: !14, line: 115, type: !639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!639 = !DISubroutineType(types: !640)
!640 = !{null, !456, !637, !641, !642, !642, !115, !115}
!641 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !520, size: 64)
!642 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!643 = !DISubprogram(name: "Flash_ClipSetColor", scope: !14, file: !14, line: 147, type: !644, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!644 = !DISubroutineType(types: !645)
!645 = !{null, !456, !637, !115}
!646 = !DISubprogram(name: "Flash_ClipSetUv", scope: !14, file: !14, line: 108, type: !647, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!647 = !DISubroutineType(types: !648)
!648 = !{null, !456, !637, !641}
!649 = !DISubprogram(name: "Flash_Draw", scope: !14, file: !14, line: 102, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!650 = distinct !DISubprogram(name: "Title_ClipGoto", scope: !27, file: !27, line: 187, type: !651, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !653, keyInstructions: true)
!651 = !DISubroutineType(types: !652)
!652 = !{null, !19, !19, !631}
!653 = !{!654, !655, !656, !657, !658, !659}
!654 = !DILocalVariable(name: "idx", arg: 1, scope: !650, file: !27, line: 187, type: !19)
!655 = !DILocalVariable(name: "kind", arg: 2, scope: !650, file: !27, line: 187, type: !19)
!656 = !DILocalVariable(name: "label", arg: 3, scope: !650, file: !27, line: 187, type: !631)
!657 = !DILocalVariable(name: "ref", scope: !650, file: !27, line: 188, type: !514)
!658 = !DILocalVariable(name: "name", scope: !650, file: !27, line: 189, type: !529)
!659 = !DILocalVariable(name: "flash", scope: !650, file: !27, line: 190, type: !534)
!660 = distinct !DIAssignID()
!661 = !DILocation(line: 0, scope: !650)
!662 = distinct !DIAssignID()
!663 = !DILocation(line: 188, column: 5, scope: !650)
!664 = !DILocation(line: 189, column: 5, scope: !650)
!665 = !DILocation(line: 190, column: 38, scope: !650)
!666 = !DILocation(line: 192, column: 5, scope: !650, atomGroup: 2, atomRank: 1)
!667 = !DILocation(line: 194, column: 9, scope: !668)
!668 = distinct !DILexicalBlock(scope: !650, file: !27, line: 192, column: 19)
!669 = !DILocation(line: 195, column: 9, scope: !668, atomGroup: 3, atomRank: 1)
!670 = !DILocation(line: 197, column: 51, scope: !668)
!671 = !DILocation(line: 197, column: 58, scope: !668)
!672 = !DILocation(line: 197, column: 9, scope: !668)
!673 = !DILocation(line: 198, column: 9, scope: !668, atomGroup: 4, atomRank: 1)
!674 = !DILocation(line: 190, column: 46, scope: !650)
!675 = !DILocation(line: 190, column: 38, scope: !650, atomGroup: 1, atomRank: 2)
!676 = !DILocation(line: 200, column: 21, scope: !650)
!677 = !DILocation(line: 200, column: 5, scope: !650)
!678 = !DILocation(line: 201, column: 5, scope: !650)
!679 = !DILocation(line: 202, column: 1, scope: !650)
!680 = !DILocation(line: 202, column: 1, scope: !650, atomGroup: 5, atomRank: 1)
!681 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !14, file: !14, line: 106, type: !682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubroutineType(types: !683)
!683 = !{null, !456, !637, !631}
!684 = distinct !DISubprogram(name: "Title_Update", scope: !27, file: !27, line: 205, type: !468, scopeLine: 205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !685, keyInstructions: true)
!685 = !{!686}
!686 = !DILocalVariable(name: "i", scope: !684, file: !27, line: 206, type: !19)
!687 = !DILocation(line: 0, scope: !684)
!688 = !DILocation(line: 209, column: 24, scope: !689)
!689 = distinct !DILexicalBlock(scope: !690, file: !27, line: 208, column: 29)
!690 = distinct !DILexicalBlock(scope: !684, file: !27, line: 208, column: 5)
!691 = !DILocation(line: 209, column: 32, scope: !689)
!692 = !DILocation(line: 209, column: 23, scope: !689)
!693 = !DILocation(line: 209, column: 9, scope: !689)
!694 = !DILocation(line: 211, column: 9, scope: !695)
!695 = distinct !DILexicalBlock(scope: !684, file: !27, line: 211, column: 9)
!696 = !DILocation(line: 211, column: 26, scope: !695)
!697 = !DILocation(line: 211, column: 29, scope: !695)
!698 = !DILocation(line: 211, column: 29, scope: !695, atomGroup: 6, atomRank: 2)
!699 = !DILocation(line: 211, column: 29, scope: !695, atomGroup: 6, atomRank: 1)
!700 = !DILocation(line: 212, column: 9, scope: !701)
!701 = distinct !DILexicalBlock(scope: !695, file: !27, line: 211, column: 34)
!702 = !DILocation(line: 213, column: 5, scope: !701)
!703 = !DILocation(line: 214, column: 1, scope: !684, atomGroup: 7, atomRank: 1)
!704 = !DISubprogram(name: "Flash_Advance", scope: !14, file: !14, line: 101, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!705 = !DISubprogram(name: "Snd_PlaySe", scope: !14, file: !14, line: 130, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{!19, !6, !19}
!708 = distinct !DISubprogram(name: "Title_OnCardDone", scope: !27, file: !27, line: 217, type: !128, scopeLine: 217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !709, keyInstructions: true)
!709 = !{!710}
!710 = !DILocalVariable(name: "result", arg: 1, scope: !708, file: !27, line: 217, type: !130)
!711 = !DILocation(line: 0, scope: !708)
!712 = !DILocation(line: 218, column: 16, scope: !713, atomGroup: 1, atomRank: 2)
!713 = distinct !DILexicalBlock(scope: !708, file: !27, line: 218, column: 9)
!714 = !DILocation(line: 218, column: 16, scope: !713, atomGroup: 1, atomRank: 1)
!715 = !DILocation(line: 219, column: 17, scope: !716, atomGroup: 2, atomRank: 1)
!716 = distinct !DILexicalBlock(scope: !713, file: !27, line: 218, column: 22)
!717 = !DILocation(line: 220, column: 5, scope: !716)
!718 = !DILocation(line: 221, column: 5, scope: !708)
!719 = !DILocation(line: 221, column: 13, scope: !708)
!720 = !DILocation(line: 221, column: 19, scope: !708)
!721 = !DILocation(line: 221, column: 19, scope: !708, atomGroup: 3, atomRank: 2)
!722 = !DILocation(line: 221, column: 19, scope: !708, atomGroup: 3, atomRank: 1)
!723 = !DILocation(line: 221, column: 25, scope: !708)
!724 = !DILocation(line: 221, column: 33, scope: !708)
!725 = !DILocation(line: 221, column: 39, scope: !708)
!726 = !DILocation(line: 221, column: 39, scope: !708, atomGroup: 4, atomRank: 2)
!727 = !DILocation(line: 221, column: 39, scope: !708, atomGroup: 4, atomRank: 1)
!728 = !DILocation(line: 221, column: 45, scope: !708)
!729 = !DILocation(line: 221, column: 53, scope: !708)
!730 = !DILocation(line: 221, column: 59, scope: !708, atomGroup: 5, atomRank: 1)
!731 = !DILocation(line: 222, column: 1, scope: !708, atomGroup: 6, atomRank: 1)
!732 = distinct !DISubprogram(name: "Title_OnCardCancel", scope: !27, file: !27, line: 225, type: !468, scopeLine: 225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!733 = distinct !DIAssignID()
!734 = !DILocation(line: 0, scope: !650, inlinedAt: !735)
!735 = distinct !DILocation(line: 226, column: 5, scope: !732)
!736 = distinct !DIAssignID()
!737 = !DILocation(line: 188, column: 5, scope: !650, inlinedAt: !735)
!738 = !DILocation(line: 189, column: 5, scope: !650, inlinedAt: !735)
!739 = !DILocation(line: 190, column: 38, scope: !650, inlinedAt: !735)
!740 = !DILocation(line: 197, column: 51, scope: !668, inlinedAt: !735)
!741 = !DILocation(line: 197, column: 58, scope: !668, inlinedAt: !735)
!742 = !DILocation(line: 197, column: 9, scope: !668, inlinedAt: !735)
!743 = !DILocation(line: 190, column: 46, scope: !650, inlinedAt: !735)
!744 = !DILocation(line: 200, column: 21, scope: !650, inlinedAt: !735)
!745 = !DILocation(line: 200, column: 5, scope: !650, inlinedAt: !735)
!746 = !DILocation(line: 201, column: 5, scope: !650, inlinedAt: !735)
!747 = !DILocation(line: 202, column: 1, scope: !650, inlinedAt: !735)
!748 = !DILocation(line: 227, column: 1, scope: !732, atomGroup: 1, atomRank: 1)
!749 = distinct !DISubprogram(name: "Title_Input", scope: !27, file: !27, line: 230, type: !128, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !750, keyInstructions: true)
!750 = !{!751}
!751 = !DILocalVariable(name: "result", arg: 1, scope: !749, file: !27, line: 230, type: !130)
!752 = distinct !DIAssignID()
!753 = !DILocation(line: 0, scope: !650, inlinedAt: !754)
!754 = distinct !DILocation(line: 264, column: 13, scope: !755)
!755 = distinct !DILexicalBlock(scope: !756, file: !27, line: 260, column: 43)
!756 = distinct !DILexicalBlock(scope: !757, file: !27, line: 260, column: 13)
!757 = distinct !DILexicalBlock(scope: !749, file: !27, line: 258, column: 28)
!758 = distinct !DIAssignID()
!759 = distinct !DIAssignID()
!760 = !DILocation(line: 0, scope: !650, inlinedAt: !761)
!761 = distinct !DILocation(line: 263, column: 13, scope: !755)
!762 = distinct !DIAssignID()
!763 = distinct !DIAssignID()
!764 = !DILocation(line: 0, scope: !650, inlinedAt: !765)
!765 = distinct !DILocation(line: 249, column: 9, scope: !766)
!766 = distinct !DILexicalBlock(scope: !767, file: !27, line: 248, column: 31)
!767 = distinct !DILexicalBlock(scope: !749, file: !27, line: 248, column: 9)
!768 = distinct !DIAssignID()
!769 = !DILocation(line: 0, scope: !749)
!770 = !DILocation(line: 231, column: 36, scope: !771)
!771 = distinct !DILexicalBlock(scope: !749, file: !27, line: 231, column: 8)
!772 = !DILocation(line: 231, column: 49, scope: !771)
!773 = !DILocation(line: 231, column: 8, scope: !771)
!774 = !DILocation(line: 231, column: 8, scope: !771, atomGroup: 1, atomRank: 2)
!775 = !DILocation(line: 231, column: 8, scope: !771, atomGroup: 1, atomRank: 1)
!776 = !DILocation(line: 237, column: 9, scope: !777)
!777 = distinct !DILexicalBlock(scope: !749, file: !27, line: 237, column: 9)
!778 = !DILocation(line: 237, column: 17, scope: !777)
!779 = !DILocation(line: 237, column: 23, scope: !777, atomGroup: 5, atomRank: 2)
!780 = !DILocation(line: 237, column: 23, scope: !777, atomGroup: 5, atomRank: 1)
!781 = !DILocation(line: 238, column: 21, scope: !782)
!782 = distinct !DILexicalBlock(scope: !783, file: !27, line: 238, column: 13)
!783 = distinct !DILexicalBlock(scope: !777, file: !27, line: 237, column: 29)
!784 = !DILocation(line: 238, column: 33, scope: !782)
!785 = !DILocation(line: 238, column: 33, scope: !782, atomGroup: 6, atomRank: 2)
!786 = !DILocation(line: 238, column: 33, scope: !782, atomGroup: 6, atomRank: 1)
!787 = !DILocation(line: 239, column: 38, scope: !788)
!788 = distinct !DILexicalBlock(scope: !782, file: !27, line: 238, column: 43)
!789 = !DILocation(line: 239, column: 29, scope: !788)
!790 = !DILocation(line: 239, column: 13, scope: !788)
!791 = !DILocation(line: 240, column: 13, scope: !788)
!792 = !DILocation(line: 240, column: 21, scope: !788)
!793 = !DILocation(line: 240, column: 27, scope: !788, atomGroup: 7, atomRank: 1)
!794 = !DILocation(line: 241, column: 13, scope: !788)
!795 = !DILocation(line: 242, column: 13, scope: !788, atomGroup: 8, atomRank: 1)
!796 = !DILocation(line: 245, column: 28, scope: !797)
!797 = distinct !DILexicalBlock(scope: !749, file: !27, line: 245, column: 9)
!798 = !DILocation(line: 245, column: 34, scope: !797)
!799 = !DILocation(line: 245, column: 34, scope: !797, atomGroup: 9, atomRank: 2)
!800 = !DILocation(line: 245, column: 9, scope: !797, atomGroup: 9, atomRank: 1)
!801 = !DILocation(line: 248, column: 19, scope: !767)
!802 = !DILocation(line: 248, column: 25, scope: !767)
!803 = !DILocation(line: 248, column: 25, scope: !767, atomGroup: 11, atomRank: 2)
!804 = !DILocation(line: 248, column: 9, scope: !767, atomGroup: 11, atomRank: 1)
!805 = !DILocation(line: 188, column: 5, scope: !650, inlinedAt: !765)
!806 = !DILocation(line: 189, column: 5, scope: !650, inlinedAt: !765)
!807 = !DILocation(line: 194, column: 9, scope: !668, inlinedAt: !765)
!808 = !DILocation(line: 190, column: 46, scope: !650, inlinedAt: !765)
!809 = !DILocation(line: 200, column: 21, scope: !650, inlinedAt: !765)
!810 = !DILocation(line: 200, column: 5, scope: !650, inlinedAt: !765)
!811 = !DILocation(line: 201, column: 5, scope: !650, inlinedAt: !765)
!812 = !DILocation(line: 202, column: 1, scope: !650, inlinedAt: !765)
!813 = !DILocation(line: 250, column: 9, scope: !766)
!814 = !DILocation(line: 250, column: 17, scope: !766)
!815 = !DILocation(line: 250, column: 23, scope: !766, atomGroup: 12, atomRank: 1)
!816 = !DILocation(line: 251, column: 9, scope: !766)
!817 = !DILocation(line: 251, column: 17, scope: !766)
!818 = !DILocation(line: 251, column: 23, scope: !766)
!819 = !DILocation(line: 251, column: 23, scope: !766, atomGroup: 13, atomRank: 2)
!820 = !DILocation(line: 251, column: 23, scope: !766, atomGroup: 13, atomRank: 1)
!821 = !DILocation(line: 252, column: 13, scope: !822)
!822 = distinct !DILexicalBlock(scope: !766, file: !27, line: 252, column: 13)
!823 = !DILocation(line: 252, column: 27, scope: !822, atomGroup: 14, atomRank: 2)
!824 = !DILocation(line: 252, column: 27, scope: !822, atomGroup: 14, atomRank: 1)
!825 = !DILocation(line: 253, column: 47, scope: !826)
!826 = distinct !DILexicalBlock(scope: !822, file: !27, line: 252, column: 33)
!827 = !DILocation(line: 253, column: 55, scope: !826)
!828 = !DILocation(line: 254, column: 9, scope: !826)
!829 = !DILocation(line: 0, scope: !822)
!830 = !DILocation(line: 258, column: 13, scope: !749)
!831 = !DILocation(line: 258, column: 21, scope: !749)
!832 = !DILocation(line: 258, column: 21, scope: !749, atomGroup: 15, atomRank: 2)
!833 = !DILocation(line: 258, column: 5, scope: !749, atomGroup: 15, atomRank: 1)
!834 = !DILocation(line: 260, column: 21, scope: !756)
!835 = !DILocation(line: 260, column: 33, scope: !756)
!836 = !DILocation(line: 260, column: 33, scope: !756, atomGroup: 16, atomRank: 2)
!837 = !DILocation(line: 0, scope: !756)
!838 = !DILocation(line: 260, column: 33, scope: !756, atomGroup: 16, atomRank: 1)
!839 = !DILocation(line: 261, column: 26, scope: !755, atomGroup: 17, atomRank: 1)
!840 = !DILocation(line: 262, column: 30, scope: !755)
!841 = !DILocation(line: 262, column: 38, scope: !755)
!842 = !DILocation(line: 262, column: 29, scope: !755)
!843 = !DILocation(line: 262, column: 13, scope: !755)
!844 = !DILocation(line: 188, column: 5, scope: !650, inlinedAt: !761)
!845 = !DILocation(line: 189, column: 5, scope: !650, inlinedAt: !761)
!846 = !DILocation(line: 190, column: 38, scope: !650, inlinedAt: !761)
!847 = !DILocation(line: 194, column: 9, scope: !668, inlinedAt: !761)
!848 = !DILocation(line: 190, column: 46, scope: !650, inlinedAt: !761)
!849 = !DILocation(line: 200, column: 21, scope: !650, inlinedAt: !761)
!850 = !DILocation(line: 200, column: 5, scope: !650, inlinedAt: !761)
!851 = !DILocation(line: 201, column: 5, scope: !650, inlinedAt: !761)
!852 = !DILocation(line: 202, column: 1, scope: !650, inlinedAt: !761)
!853 = !DILocation(line: 188, column: 5, scope: !650, inlinedAt: !754)
!854 = !DILocation(line: 189, column: 5, scope: !650, inlinedAt: !754)
!855 = !DILocation(line: 190, column: 38, scope: !650, inlinedAt: !754)
!856 = !DILocation(line: 197, column: 51, scope: !668, inlinedAt: !754)
!857 = !DILocation(line: 197, column: 58, scope: !668, inlinedAt: !754)
!858 = !DILocation(line: 197, column: 9, scope: !668, inlinedAt: !754)
!859 = !DILocation(line: 190, column: 46, scope: !650, inlinedAt: !754)
!860 = !DILocation(line: 200, column: 21, scope: !650, inlinedAt: !754)
!861 = !DILocation(line: 200, column: 5, scope: !650, inlinedAt: !754)
!862 = !DILocation(line: 201, column: 5, scope: !650, inlinedAt: !754)
!863 = !DILocation(line: 202, column: 1, scope: !650, inlinedAt: !754)
!864 = !DILocation(line: 265, column: 13, scope: !755)
!865 = !DILocation(line: 265, column: 21, scope: !755)
!866 = !DILocation(line: 265, column: 27, scope: !755, atomGroup: 18, atomRank: 1)
!867 = !DILocation(line: 266, column: 47, scope: !755)
!868 = !DILocation(line: 266, column: 55, scope: !755)
!869 = !DILocation(line: 266, column: 61, scope: !755)
!870 = !DILocation(line: 266, column: 13, scope: !755)
!871 = !DILocation(line: 267, column: 13, scope: !755)
!872 = !DILocation(line: 268, column: 9, scope: !755)
!873 = !DILocation(line: 0, scope: !127, inlinedAt: !874)
!874 = distinct !DILocation(line: 269, column: 13, scope: !875)
!875 = distinct !DILexicalBlock(scope: !756, file: !27, line: 268, column: 16)
!876 = !DILocation(line: 35, column: 9, scope: !135, inlinedAt: !874)
!877 = !DILocation(line: 35, column: 9, scope: !135, inlinedAt: !874, atomGroup: 1, atomRank: 2)
!878 = !DILocation(line: 35, column: 9, scope: !135, inlinedAt: !874, atomGroup: 1, atomRank: 1)
!879 = !DILocation(line: 35, column: 24, scope: !135, inlinedAt: !874, atomGroup: 2, atomRank: 2)
!880 = !DILocation(line: 35, column: 24, scope: !135, inlinedAt: !874, atomGroup: 2, atomRank: 1)
!881 = !DILocation(line: 36, column: 9, scope: !143, inlinedAt: !874)
!882 = !DILocation(line: 36, column: 17, scope: !143, inlinedAt: !874)
!883 = !DILocation(line: 36, column: 22, scope: !143, inlinedAt: !874, atomGroup: 3, atomRank: 1)
!884 = !DILocation(line: 37, column: 9, scope: !143, inlinedAt: !874)
!885 = !DILocation(line: 38, column: 9, scope: !143, inlinedAt: !874, atomGroup: 4, atomRank: 1)
!886 = !DILocation(line: 274, column: 21, scope: !887)
!887 = distinct !DILexicalBlock(scope: !757, file: !27, line: 274, column: 13)
!888 = !DILocation(line: 274, column: 33, scope: !887)
!889 = !DILocation(line: 274, column: 33, scope: !887, atomGroup: 20, atomRank: 2)
!890 = !DILocation(line: 274, column: 33, scope: !887, atomGroup: 20, atomRank: 1)
!891 = !DILocation(line: 275, column: 21, scope: !892)
!892 = distinct !DILexicalBlock(scope: !887, file: !27, line: 274, column: 47)
!893 = !DILocation(line: 275, column: 26, scope: !892, atomGroup: 21, atomRank: 1)
!894 = !DILocation(line: 276, column: 13, scope: !892)
!895 = !DILocation(line: 277, column: 13, scope: !892, atomGroup: 22, atomRank: 1)
!896 = !DILocation(line: 280, column: 21, scope: !897)
!897 = distinct !DILexicalBlock(scope: !757, file: !27, line: 280, column: 13)
!898 = !DILocation(line: 280, column: 32, scope: !897)
!899 = !DILocation(line: 280, column: 32, scope: !897, atomGroup: 23, atomRank: 2)
!900 = !DILocation(line: 280, column: 32, scope: !897, atomGroup: 23, atomRank: 1)
!901 = !DILocation(line: 281, column: 21, scope: !902)
!902 = distinct !DILexicalBlock(scope: !897, file: !27, line: 280, column: 37)
!903 = !DILocation(line: 281, column: 26, scope: !902, atomGroup: 24, atomRank: 1)
!904 = !DILocation(line: 282, column: 17, scope: !905)
!905 = distinct !DILexicalBlock(scope: !902, file: !27, line: 282, column: 17)
!906 = !DILocation(line: 282, column: 25, scope: !905)
!907 = !DILocation(line: 282, column: 35, scope: !905, atomGroup: 25, atomRank: 2)
!908 = !DILocation(line: 282, column: 35, scope: !905, atomGroup: 25, atomRank: 1)
!909 = !DILocation(line: 283, column: 17, scope: !910)
!910 = distinct !DILexicalBlock(scope: !905, file: !27, line: 282, column: 41)
!911 = !DILocation(line: 284, column: 17, scope: !910)
!912 = !DILocation(line: 284, column: 25, scope: !910)
!913 = !DILocation(line: 284, column: 31, scope: !910)
!914 = !DILocation(line: 284, column: 31, scope: !910, atomGroup: 26, atomRank: 2)
!915 = !DILocation(line: 284, column: 31, scope: !910, atomGroup: 26, atomRank: 1)
!916 = !DILocation(line: 285, column: 21, scope: !917)
!917 = distinct !DILexicalBlock(scope: !910, file: !27, line: 285, column: 21)
!918 = !DILocation(line: 285, column: 29, scope: !917)
!919 = !DILocation(line: 285, column: 36, scope: !917, atomGroup: 27, atomRank: 2)
!920 = !DILocation(line: 285, column: 36, scope: !917, atomGroup: 27, atomRank: 1)
!921 = !DILocation(line: 286, column: 46, scope: !922)
!922 = distinct !DILexicalBlock(scope: !917, file: !27, line: 285, column: 41)
!923 = !DILocation(line: 286, column: 56, scope: !922, atomGroup: 28, atomRank: 2)
!924 = !DILocation(line: 286, column: 36, scope: !922, atomGroup: 28, atomRank: 1)
!925 = !DILocation(line: 287, column: 17, scope: !922)
!926 = !DILocation(line: 288, column: 17, scope: !910)
!927 = !DILocation(line: 289, column: 17, scope: !910)
!928 = !DILocation(line: 290, column: 13, scope: !910)
!929 = !DILocation(line: 291, column: 39, scope: !930)
!930 = distinct !DILexicalBlock(scope: !897, file: !27, line: 291, column: 20)
!931 = !DILocation(line: 291, column: 39, scope: !930, atomGroup: 29, atomRank: 2)
!932 = !DILocation(line: 291, column: 39, scope: !930, atomGroup: 29, atomRank: 1)
!933 = !DILocation(line: 292, column: 21, scope: !934)
!934 = distinct !DILexicalBlock(scope: !930, file: !27, line: 291, column: 44)
!935 = !DILocation(line: 292, column: 26, scope: !934, atomGroup: 30, atomRank: 1)
!936 = !DILocation(line: 293, column: 17, scope: !937)
!937 = distinct !DILexicalBlock(scope: !934, file: !27, line: 293, column: 17)
!938 = !DILocation(line: 293, column: 25, scope: !937)
!939 = !DILocation(line: 293, column: 35, scope: !937, atomGroup: 31, atomRank: 2)
!940 = !DILocation(line: 293, column: 35, scope: !937, atomGroup: 31, atomRank: 1)
!941 = !DILocation(line: 294, column: 17, scope: !942)
!942 = distinct !DILexicalBlock(scope: !937, file: !27, line: 293, column: 41)
!943 = !DILocation(line: 295, column: 17, scope: !942)
!944 = !DILocation(line: 295, column: 25, scope: !942)
!945 = !DILocation(line: 295, column: 31, scope: !942)
!946 = !DILocation(line: 295, column: 31, scope: !942, atomGroup: 32, atomRank: 2)
!947 = !DILocation(line: 295, column: 31, scope: !942, atomGroup: 32, atomRank: 1)
!948 = !DILocation(line: 296, column: 21, scope: !949)
!949 = distinct !DILexicalBlock(scope: !942, file: !27, line: 296, column: 21)
!950 = !DILocation(line: 296, column: 29, scope: !949)
!951 = !DILocation(line: 296, column: 47, scope: !949)
!952 = !DILocation(line: 296, column: 36, scope: !949, atomGroup: 33, atomRank: 2)
!953 = !DILocation(line: 296, column: 36, scope: !949, atomGroup: 33, atomRank: 1)
!954 = !DILocation(line: 297, column: 36, scope: !955, atomGroup: 34, atomRank: 1)
!955 = distinct !DILexicalBlock(scope: !949, file: !27, line: 296, column: 58)
!956 = !DILocation(line: 298, column: 17, scope: !955)
!957 = !DILocation(line: 299, column: 17, scope: !942)
!958 = !DILocation(line: 300, column: 17, scope: !942)
!959 = !DILocation(line: 301, column: 13, scope: !942)
!960 = !DILocation(line: 302, column: 40, scope: !961)
!961 = distinct !DILexicalBlock(scope: !930, file: !27, line: 302, column: 20)
!962 = !DILocation(line: 302, column: 40, scope: !961, atomGroup: 35, atomRank: 2)
!963 = !DILocation(line: 302, column: 40, scope: !961, atomGroup: 35, atomRank: 1)
!964 = !DILocation(line: 303, column: 21, scope: !965)
!965 = distinct !DILexicalBlock(scope: !961, file: !27, line: 302, column: 49)
!966 = !DILocation(line: 303, column: 26, scope: !965, atomGroup: 36, atomRank: 1)
!967 = !DILocation(line: 304, column: 13, scope: !965)
!968 = !DILocation(line: 305, column: 21, scope: !965)
!969 = !DILocation(line: 305, column: 29, scope: !965)
!970 = !DILocation(line: 305, column: 29, scope: !965, atomGroup: 37, atomRank: 2)
!971 = !DILocation(line: 305, column: 13, scope: !965, atomGroup: 37, atomRank: 1)
!972 = !DILocation(line: 307, column: 17, scope: !973)
!973 = distinct !DILexicalBlock(scope: !965, file: !27, line: 305, column: 37)
!974 = !DILocation(line: 308, column: 17, scope: !973)
!975 = !DILocation(line: 309, column: 17, scope: !973)
!976 = !DILocation(line: 310, column: 17, scope: !973, atomGroup: 38, atomRank: 1)
!977 = !DILocation(line: 312, column: 25, scope: !973, atomGroup: 39, atomRank: 1)
!978 = !DILocation(line: 313, column: 17, scope: !973)
!979 = !DILocation(line: 313, column: 25, scope: !973)
!980 = !DILocation(line: 313, column: 31, scope: !973)
!981 = !DILocation(line: 313, column: 31, scope: !973, atomGroup: 40, atomRank: 2)
!982 = !DILocation(line: 313, column: 31, scope: !973, atomGroup: 40, atomRank: 1)
!983 = !DILocation(line: 313, column: 37, scope: !973)
!984 = !DILocation(line: 313, column: 45, scope: !973)
!985 = !DILocation(line: 313, column: 51, scope: !973)
!986 = !DILocation(line: 313, column: 51, scope: !973, atomGroup: 41, atomRank: 2)
!987 = !DILocation(line: 313, column: 51, scope: !973, atomGroup: 41, atomRank: 1)
!988 = !DILocation(line: 313, column: 57, scope: !973)
!989 = !DILocation(line: 313, column: 65, scope: !973)
!990 = !DILocation(line: 313, column: 71, scope: !973, atomGroup: 42, atomRank: 1)
!991 = !DILocation(line: 314, column: 17, scope: !973, atomGroup: 43, atomRank: 1)
!992 = !DILocation(line: 316, column: 13, scope: !965)
!993 = !DILocation(line: 317, column: 9, scope: !965)
!994 = !DILocation(line: 318, column: 13, scope: !995)
!995 = distinct !DILexicalBlock(scope: !961, file: !27, line: 317, column: 16)
!996 = !DILocation(line: 322, column: 1, scope: !749, atomGroup: 45, atomRank: 1)
!997 = !DISubprogram(name: "PrivateSession_Tick", scope: !27, file: !27, line: 33, type: !998, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!998 = !DISubroutineType(types: !999)
!999 = !{!20, !8, !8}
!1000 = !DISubprogram(name: "Flash_GotoLabel", scope: !14, file: !14, line: 104, type: !1001, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1001 = !DISubroutineType(types: !1002)
!1002 = !{null, !456, !631, !19}
!1003 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !14, file: !14, line: 127, type: !1004, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{null, !440, !19, !19}
!1006 = !DISubprogram(name: "Ui_QuitAsk", scope: !27, file: !27, line: 23, type: !621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1007 = !DISubprogram(name: "McFlow_Start", scope: !14, file: !14, line: 152, type: !153, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1008 = !DISubprogram(name: "McFlow_SetDoneCb", scope: !14, file: !14, line: 154, type: !1009, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1009 = !DISubroutineType(types: !1010)
!1010 = !{null, !19, !440, !440}
!1011 = distinct !DISubprogram(name: "Title_Run", scope: !27, file: !27, line: 331, type: !1012, scopeLine: 331, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1014, keyInstructions: true)
!1012 = !DISubroutineType(types: !1013)
!1013 = !{!19, !19}
!1014 = !{!1015, !1016, !1017}
!1015 = !DILocalVariable(name: "section", arg: 1, scope: !1011, file: !27, line: 331, type: !19)
!1016 = !DILocalVariable(name: "result", scope: !1011, file: !27, line: 332, type: !19)
!1017 = !DILocalVariable(name: "wait", scope: !1011, file: !27, line: 333, type: !19)
!1018 = distinct !DIAssignID()
!1019 = !DILocation(line: 0, scope: !1011)
!1020 = !DILocation(line: 332, column: 5, scope: !1011)
!1021 = !DILocation(line: 332, column: 9, scope: !1011, atomGroup: 1, atomRank: 1)
!1022 = distinct !DIAssignID()
!1023 = !DILocation(line: 335, column: 5, scope: !1011)
!1024 = !DILocation(line: 336, column: 5, scope: !1011)
!1025 = !DILocation(line: 341, column: 5, scope: !1011)
!1026 = !DILocation(line: 341, column: 33, scope: !1011, atomGroup: 3, atomRank: 1)
!1027 = !DILocation(line: 341, column: 12, scope: !1011)
!1028 = !DILocation(line: 341, column: 12, scope: !1011, atomGroup: 3, atomRank: 2)
!1029 = !DILocation(line: 341, column: 37, scope: !1011)
!1030 = !DILocation(line: 341, column: 36, scope: !1011)
!1031 = !DILocation(line: 341, column: 5, scope: !1011, atomGroup: 4, atomRank: 1)
!1032 = !DILocation(line: 345, column: 9, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1011, file: !27, line: 341, column: 72)
!1034 = !DILocation(line: 346, column: 9, scope: !1033)
!1035 = !DILocation(line: 347, column: 9, scope: !1033)
!1036 = !DILocation(line: 348, column: 9, scope: !1033)
!1037 = !DILocation(line: 349, column: 28, scope: !1033)
!1038 = !DILocation(line: 349, column: 36, scope: !1033)
!1039 = !DILocation(line: 349, column: 9, scope: !1033)
!1040 = !DILocation(line: 350, column: 9, scope: !1033)
!1041 = !DILocation(line: 351, column: 9, scope: !1033)
!1042 = !DILocation(line: 352, column: 9, scope: !1033)
!1043 = !DILocation(line: 353, column: 9, scope: !1033)
!1044 = !DILocation(line: 354, column: 13, scope: !1045)
!1045 = distinct !DILexicalBlock(scope: !1033, file: !27, line: 354, column: 13)
!1046 = !DILocation(line: 354, column: 24, scope: !1045)
!1047 = !DILocation(line: 354, column: 30, scope: !1045)
!1048 = !DILocation(line: 354, column: 30, scope: !1045, atomGroup: 5, atomRank: 2)
!1049 = !DILocation(line: 354, column: 30, scope: !1045, atomGroup: 5, atomRank: 1)
!1050 = !DILocation(line: 357, column: 13, scope: !1051)
!1051 = distinct !DILexicalBlock(scope: !1033, file: !27, line: 357, column: 13)
!1052 = !DILocation(line: 357, column: 13, scope: !1051, atomGroup: 7, atomRank: 2)
!1053 = !DILocation(line: 357, column: 13, scope: !1051, atomGroup: 7, atomRank: 1)
!1054 = !DILocation(line: 358, column: 13, scope: !1055)
!1055 = distinct !DILexicalBlock(scope: !1051, file: !27, line: 357, column: 35)
!1056 = !DILocation(line: 358, column: 21, scope: !1055)
!1057 = !DILocation(line: 358, column: 27, scope: !1055)
!1058 = !DILocation(line: 358, column: 27, scope: !1055, atomGroup: 8, atomRank: 2)
!1059 = !DILocation(line: 358, column: 27, scope: !1055, atomGroup: 8, atomRank: 1)
!1060 = !DILocation(line: 359, column: 9, scope: !1055)
!1061 = !DILocation(line: 360, column: 13, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !1033, file: !27, line: 360, column: 13)
!1063 = !DILocation(line: 360, column: 13, scope: !1062, atomGroup: 9, atomRank: 2)
!1064 = !DILocation(line: 360, column: 13, scope: !1062, atomGroup: 9, atomRank: 1)
!1065 = !DILocation(line: 363, column: 13, scope: !1066)
!1066 = distinct !DILexicalBlock(scope: !1033, file: !27, line: 363, column: 13)
!1067 = !DILocation(line: 363, column: 13, scope: !1066, atomGroup: 11, atomRank: 2)
!1068 = !DILocation(line: 363, column: 13, scope: !1066, atomGroup: 11, atomRank: 1)
!1069 = !DILocation(line: 366, column: 13, scope: !1070)
!1070 = distinct !DILexicalBlock(scope: !1033, file: !27, line: 366, column: 13)
!1071 = !DILocation(line: 366, column: 21, scope: !1070)
!1072 = !DILocation(line: 366, column: 27, scope: !1070)
!1073 = !DILocation(line: 366, column: 27, scope: !1070, atomGroup: 13, atomRank: 2)
!1074 = !DILocation(line: 366, column: 27, scope: !1070, atomGroup: 13, atomRank: 1)
!1075 = !DILocation(line: 367, column: 17, scope: !1076, atomGroup: 14, atomRank: 2)
!1076 = distinct !DILexicalBlock(scope: !1070, file: !27, line: 366, column: 32)
!1077 = !DILocation(line: 368, column: 22, scope: !1078, atomGroup: 15, atomRank: 2)
!1078 = distinct !DILexicalBlock(scope: !1076, file: !27, line: 368, column: 17)
!1079 = !DILocation(line: 368, column: 22, scope: !1078, atomGroup: 15, atomRank: 1)
!1080 = !DILocation(line: 369, column: 17, scope: !1081)
!1081 = distinct !DILexicalBlock(scope: !1078, file: !27, line: 368, column: 29)
!1082 = !DILocation(line: 370, column: 13, scope: !1081)
!1083 = !DILocation(line: 373, column: 5, scope: !1011)
!1084 = !DILocation(line: 374, column: 5, scope: !1011)
!1085 = !DILocation(line: 375, column: 9, scope: !1086)
!1086 = distinct !DILexicalBlock(scope: !1087, file: !27, line: 374, column: 14)
!1087 = distinct !DILexicalBlock(scope: !1011, file: !27, line: 374, column: 5)
!1088 = !DILocation(line: 376, column: 9, scope: !1086)
!1089 = !DILocation(line: 377, column: 9, scope: !1086)
!1090 = !DILocation(line: 378, column: 9, scope: !1086)
!1091 = !DILocation(line: 379, column: 15, scope: !1092)
!1092 = distinct !DILexicalBlock(scope: !1086, file: !27, line: 379, column: 13)
!1093 = !DILocation(line: 379, column: 26, scope: !1092)
!1094 = !DILocation(line: 379, column: 32, scope: !1092)
!1095 = !DILocation(line: 379, column: 32, scope: !1092, atomGroup: 16, atomRank: 2)
!1096 = !DILocation(line: 379, column: 13, scope: !1092, atomGroup: 16, atomRank: 1)
!1097 = !DILocation(line: 0, scope: !684, inlinedAt: !1098)
!1098 = distinct !DILocation(line: 380, column: 13, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1092, file: !27, line: 379, column: 42)
!1100 = !DILocation(line: 209, column: 24, scope: !689, inlinedAt: !1098)
!1101 = !DILocation(line: 209, column: 32, scope: !689, inlinedAt: !1098)
!1102 = !DILocation(line: 209, column: 23, scope: !689, inlinedAt: !1098)
!1103 = !DILocation(line: 209, column: 9, scope: !689, inlinedAt: !1098)
!1104 = !DILocation(line: 211, column: 9, scope: !695, inlinedAt: !1098)
!1105 = !DILocation(line: 211, column: 26, scope: !695, inlinedAt: !1098)
!1106 = !DILocation(line: 211, column: 29, scope: !695, inlinedAt: !1098)
!1107 = !DILocation(line: 211, column: 29, scope: !695, inlinedAt: !1098, atomGroup: 6, atomRank: 2)
!1108 = !DILocation(line: 211, column: 29, scope: !695, inlinedAt: !1098, atomGroup: 6, atomRank: 1)
!1109 = !DILocation(line: 212, column: 9, scope: !701, inlinedAt: !1098)
!1110 = !DILocation(line: 213, column: 5, scope: !701, inlinedAt: !1098)
!1111 = !DILocation(line: 382, column: 9, scope: !1086)
!1112 = !DILocation(line: 383, column: 27, scope: !1086, atomGroup: 17, atomRank: 2)
!1113 = !DILocation(line: 383, column: 9, scope: !1086)
!1114 = !DILocation(line: 383, column: 17, scope: !1086)
!1115 = !DILocation(line: 383, column: 25, scope: !1086, atomGroup: 17, atomRank: 1)
!1116 = !DILocation(line: 384, column: 9, scope: !1086)
!1117 = !DILocation(line: 385, column: 9, scope: !1086)
!1118 = !DILocation(line: 386, column: 9, scope: !1086)
!1119 = !DILocation(line: 387, column: 9, scope: !1086)
!1120 = !DILocation(line: 388, column: 13, scope: !1121)
!1121 = distinct !DILexicalBlock(scope: !1086, file: !27, line: 388, column: 13)
!1122 = !DILocation(line: 388, column: 24, scope: !1121)
!1123 = !DILocation(line: 388, column: 30, scope: !1121)
!1124 = !DILocation(line: 388, column: 30, scope: !1121, atomGroup: 18, atomRank: 2)
!1125 = !DILocation(line: 388, column: 30, scope: !1121, atomGroup: 18, atomRank: 1)
!1126 = !DILocation(line: 391, column: 13, scope: !1127)
!1127 = distinct !DILexicalBlock(scope: !1086, file: !27, line: 391, column: 13)
!1128 = !DILocation(line: 391, column: 13, scope: !1127, atomGroup: 20, atomRank: 2)
!1129 = !DILocation(line: 391, column: 13, scope: !1127, atomGroup: 20, atomRank: 1)
!1130 = !DILocation(line: 392, column: 13, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1127, file: !27, line: 391, column: 38)
!1132 = !DILocation(line: 393, column: 13, scope: !1131)
!1133 = !DILocation(line: 394, column: 13, scope: !1131, atomGroup: 21, atomRank: 1)
!1134 = !DILocation(line: 396, column: 13, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !1086, file: !27, line: 396, column: 13)
!1136 = !DILocation(line: 396, column: 13, scope: !1135, atomGroup: 22, atomRank: 2)
!1137 = !DILocation(line: 396, column: 13, scope: !1135, atomGroup: 22, atomRank: 1)
!1138 = !DILocation(line: 399, column: 13, scope: !1139)
!1139 = distinct !DILexicalBlock(scope: !1086, file: !27, line: 399, column: 13)
!1140 = !DILocation(line: 399, column: 21, scope: !1139)
!1141 = !DILocation(line: 399, column: 27, scope: !1139)
!1142 = !DILocation(line: 399, column: 27, scope: !1139, atomGroup: 24, atomRank: 2)
!1143 = !DILocation(line: 399, column: 27, scope: !1139, atomGroup: 24, atomRank: 1)
!1144 = !DILocation(line: 400, column: 27, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1146, file: !27, line: 400, column: 17)
!1146 = distinct !DILexicalBlock(scope: !1139, file: !27, line: 399, column: 32)
!1147 = !DILocation(line: 400, column: 17, scope: !1145)
!1148 = !DILocation(line: 400, column: 17, scope: !1145, atomGroup: 25, atomRank: 2)
!1149 = !DILocation(line: 400, column: 17, scope: !1145, atomGroup: 25, atomRank: 1)
!1150 = !DILocation(line: 400, column: 33, scope: !1145, atomGroup: 26, atomRank: 2)
!1151 = !DILocation(line: 400, column: 33, scope: !1145, atomGroup: 26, atomRank: 1)
!1152 = !DILocation(line: 401, column: 17, scope: !1153)
!1153 = distinct !DILexicalBlock(scope: !1145, file: !27, line: 400, column: 40)
!1154 = !DILocation(line: 402, column: 13, scope: !1153)
!1155 = !DILocation(line: 403, column: 28, scope: !1156)
!1156 = distinct !DILexicalBlock(scope: !1139, file: !27, line: 403, column: 20)
!1157 = !DILocation(line: 403, column: 36, scope: !1156, atomGroup: 27, atomRank: 2)
!1158 = !DILocation(line: 403, column: 36, scope: !1156, atomGroup: 27, atomRank: 1)
!1159 = !DILocation(line: 404, column: 13, scope: !1160)
!1160 = distinct !DILexicalBlock(scope: !1156, file: !27, line: 403, column: 42)
!1161 = !DILocation(line: 405, column: 9, scope: !1160)
!1162 = !DILocation(line: 407, column: 9, scope: !1163)
!1163 = distinct !DILexicalBlock(scope: !1011, file: !27, line: 407, column: 9)
!1164 = !DILocation(line: 407, column: 16, scope: !1163, atomGroup: 29, atomRank: 2)
!1165 = !DILocation(line: 407, column: 16, scope: !1163, atomGroup: 29, atomRank: 1)
!1166 = !DILocation(line: 408, column: 9, scope: !1167)
!1167 = distinct !DILexicalBlock(scope: !1163, file: !27, line: 407, column: 22)
!1168 = !DILocation(line: 408, column: 20, scope: !1167)
!1169 = !DILocation(line: 408, column: 26, scope: !1167)
!1170 = !DILocation(line: 408, column: 26, scope: !1167, atomGroup: 30, atomRank: 2)
!1171 = !DILocation(line: 408, column: 26, scope: !1167, atomGroup: 30, atomRank: 1)
!1172 = !DILocation(line: 409, column: 5, scope: !1167)
!1173 = !DILocation(line: 410, column: 5, scope: !1011)
!1174 = !DILocation(line: 412, column: 5, scope: !1011)
!1175 = !DILocation(line: 124, column: 5, scope: !467, inlinedAt: !1176)
!1176 = distinct !DILocation(line: 414, column: 5, scope: !1011)
!1177 = !DILocation(line: 125, column: 5, scope: !467, inlinedAt: !1176)
!1178 = !DILocation(line: 0, scope: !467, inlinedAt: !1176)
!1179 = !DILocation(line: 127, column: 24, scope: !476, inlinedAt: !1176)
!1180 = !DILocation(line: 127, column: 32, scope: !476, inlinedAt: !1176)
!1181 = !DILocation(line: 127, column: 23, scope: !476, inlinedAt: !1176)
!1182 = !DILocation(line: 127, column: 9, scope: !476, inlinedAt: !1176)
!1183 = !DILocation(line: 129, column: 9, scope: !482, inlinedAt: !1176)
!1184 = !DILocation(line: 129, column: 17, scope: !482, inlinedAt: !1176)
!1185 = !DILocation(line: 129, column: 21, scope: !482, inlinedAt: !1176, atomGroup: 6, atomRank: 2)
!1186 = !DILocation(line: 129, column: 21, scope: !482, inlinedAt: !1176, atomGroup: 6, atomRank: 1)
!1187 = !DILocation(line: 130, column: 19, scope: !487, inlinedAt: !1176)
!1188 = !DILocation(line: 130, column: 9, scope: !487, inlinedAt: !1176)
!1189 = !DILocation(line: 131, column: 9, scope: !487, inlinedAt: !1176)
!1190 = !DILocation(line: 131, column: 17, scope: !487, inlinedAt: !1176)
!1191 = !DILocation(line: 131, column: 21, scope: !487, inlinedAt: !1176, atomGroup: 7, atomRank: 1)
!1192 = !DILocation(line: 133, column: 9, scope: !493, inlinedAt: !1176)
!1193 = !DILocation(line: 132, column: 5, scope: !487, inlinedAt: !1176)
!1194 = !DILocation(line: 133, column: 16, scope: !493, inlinedAt: !1176, atomGroup: 8, atomRank: 2)
!1195 = !DILocation(line: 133, column: 16, scope: !493, inlinedAt: !1176, atomGroup: 8, atomRank: 1)
!1196 = !DILocation(line: 134, column: 19, scope: !498, inlinedAt: !1176)
!1197 = !DILocation(line: 134, column: 9, scope: !498, inlinedAt: !1176)
!1198 = !DILocation(line: 135, column: 16, scope: !498, inlinedAt: !1176, atomGroup: 9, atomRank: 1)
!1199 = !DILocation(line: 136, column: 5, scope: !498, inlinedAt: !1176)
!1200 = !DILocation(line: 415, column: 5, scope: !1011)
!1201 = !DILocation(line: 416, column: 12, scope: !1011, atomGroup: 32, atomRank: 2)
!1202 = !DILocation(line: 417, column: 1, scope: !1011)
!1203 = !DILocation(line: 416, column: 5, scope: !1011, atomGroup: 32, atomRank: 1)
!1204 = !DISubprogram(name: "ColorFade_StartIn", scope: !624, file: !624, line: 35, type: !1205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1205 = !DISubroutineType(types: !1206)
!1206 = !{null, !19, !19, !19, !19}
!1207 = !DISubprogram(name: "Port_NetFixedStart", scope: !27, file: !27, line: 326, type: !621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1208 = !DISubprogram(name: "Port_Setting", scope: !27, file: !27, line: 325, type: !1209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1209 = !DISubroutineType(types: !1210)
!1210 = !{!20, !632, !20}
!1211 = !DISubprogram(name: "Gfx_BeginFrame", scope: !14, file: !14, line: 133, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1212 = !DISubprogram(name: "Pad_Update", scope: !1213, file: !1213, line: 145, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1213 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!1214 = !DISubprogram(name: "Snd_Update", scope: !14, file: !14, line: 131, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1215 = !DISubprogram(name: "ColorFade_Update", scope: !624, file: !624, line: 34, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1216 = !DISubprogram(name: "Gfx_EndFrame", scope: !14, file: !14, line: 134, type: !153, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1217 = !DISubprogram(name: "Dma_Flush", scope: !14, file: !14, line: 135, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1218 = !DISubprogram(name: "File_Stub264D90", scope: !14, file: !14, line: 137, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1219 = !DISubprogram(name: "ColorFade_IsInDone", scope: !624, file: !624, line: 37, type: !1220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1220 = !DISubroutineType(types: !1221)
!1221 = !{!19}
!1222 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !624, file: !624, line: 40, type: !1220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1223 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !624, file: !624, line: 38, type: !1220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1224 = !DISubprogram(name: "ColorFade_StartOut", scope: !624, file: !624, line: 36, type: !1205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1225 = !DISubprogram(name: "McFlow_Update", scope: !14, file: !14, line: 153, type: !1220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1226 = !DISubprogram(name: "Voice_FadeOutStep", scope: !14, file: !14, line: 128, type: !153, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1227 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !14, file: !14, line: 129, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1228 = !DISubprogram(name: "sceGsSyncPath", scope: !14, file: !14, line: 138, type: !1229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1229 = !DISubroutineType(types: !1230)
!1230 = !{!19, !19, !1231}
!1231 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !1232)
!1232 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1233 = !DISubprogram(name: "Dma_ResetBuffers", scope: !14, file: !14, line: 136, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
