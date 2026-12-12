; ModuleID = '/src/src/battle/hud_c_c.c'
source_filename = "/src/src/battle/hud_c_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.HudCTex = type { [8 x i8], i32, i32, [8 x i8], i32, i32, i32, i32, i32, i32, i64, i32, i32 }

@gGfx = external local_unnamed_addr global %struct.Gfx, align 8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGfx_CallBegin(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !21 {
    #dbg_value(ptr %0, !26, !DIExpression(), !27)
  tail call void %0(i32 noundef 0) #8, !dbg !28
  ret void, !dbg !29
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGfx_CallEnd(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !30 {
    #dbg_value(ptr %0, !32, !DIExpression(), !33)
  tail call void %0(i32 noundef 0) #8, !dbg !34
  ret void, !dbg !35
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudSprite_Show(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !36 {
    #dbg_value(ptr %0, !76, !DIExpression(), !78)
    #dbg_value(i32 %1, !77, !DIExpression(), !78)
  %3 = icmp eq i32 %1, 0, !dbg !79
  %4 = zext i1 %3 to i8, !dbg !80
  %5 = load i8, ptr %0, align 4, !dbg !80
  %6 = and i8 %5, -2, !dbg !80
  %7 = or disjoint i8 %6, %4, !dbg !81
  store i8 %7, ptr %0, align 4, !dbg !82
  ret void, !dbg !83
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudSprite_SetMirror(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !84 {
    #dbg_value(ptr %0, !86, !DIExpression(), !88)
    #dbg_value(i32 %1, !87, !DIExpression(), !88)
  %3 = trunc i32 %1 to i8, !dbg !89
  %4 = load i8, ptr %0, align 4, !dbg !89
  %5 = shl i8 %3, 1, !dbg !89
  %6 = and i8 %5, 2, !dbg !89
  %7 = and i8 %4, -3, !dbg !89
  %8 = or disjoint i8 %7, %6, !dbg !90
  store i8 %8, ptr %0, align 4, !dbg !91
  ret void, !dbg !92
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @HudSprite_SetRect(ptr noundef writeonly captures(none) initializes((8, 16)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !93 {
    #dbg_value(ptr %0, !97, !DIExpression(), !102)
    #dbg_value(i32 %1, !98, !DIExpression(), !102)
    #dbg_value(i32 %2, !99, !DIExpression(), !102)
    #dbg_value(i32 %3, !100, !DIExpression(), !102)
    #dbg_value(i32 %4, !101, !DIExpression(), !102)
  %6 = trunc i32 %1 to i16, !dbg !103
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !104
  store i16 %6, ptr %7, align 4, !dbg !105
  %8 = trunc i32 %2 to i16, !dbg !106
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !107
  store i16 %8, ptr %9, align 2, !dbg !108
  %10 = trunc i32 %3 to i16, !dbg !109
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !110
  store i16 %10, ptr %11, align 4, !dbg !111
  %12 = trunc i32 %4 to i16, !dbg !112
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !113
  store i16 %12, ptr %13, align 2, !dbg !114
  ret void, !dbg !115
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @HudSprite_SetUv(ptr noundef writeonly captures(none) initializes((16, 24)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !116 {
    #dbg_value(ptr %0, !118, !DIExpression(), !123)
    #dbg_value(i32 %1, !119, !DIExpression(), !123)
    #dbg_value(i32 %2, !120, !DIExpression(), !123)
    #dbg_value(i32 %3, !121, !DIExpression(), !123)
    #dbg_value(i32 %4, !122, !DIExpression(), !123)
  %6 = trunc i32 %1 to i16, !dbg !124
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !125
  store i16 %6, ptr %7, align 4, !dbg !126
  %8 = trunc i32 %2 to i16, !dbg !127
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !128
  store i16 %8, ptr %9, align 2, !dbg !129
  %10 = trunc i32 %3 to i16, !dbg !130
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !131
  store i16 %10, ptr %11, align 4, !dbg !132
  %12 = trunc i32 %4 to i16, !dbg !133
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !134
  store i16 %12, ptr %13, align 2, !dbg !135
  ret void, !dbg !136
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @HudSprite_SetTex(ptr noundef writeonly captures(none) initializes((4, 8)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !137 {
    #dbg_value(ptr %0, !141, !DIExpression(), !144)
    #dbg_value(i32 %1, !142, !DIExpression(), !144)
    #dbg_value(i32 %2, !143, !DIExpression(), !144)
  %4 = trunc i32 %1 to i16, !dbg !145
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !146
  store i16 %4, ptr %5, align 4, !dbg !147
  %6 = trunc i32 %2 to i16, !dbg !148
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !149
  store i16 %6, ptr %7, align 2, !dbg !150
  ret void, !dbg !151
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @HudSprite_SetColor(ptr noundef writeonly captures(none) initializes((24, 28)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !152 {
    #dbg_value(ptr %0, !154, !DIExpression(), !159)
    #dbg_value(i32 %1, !155, !DIExpression(), !159)
    #dbg_value(i32 %2, !156, !DIExpression(), !159)
    #dbg_value(i32 %3, !157, !DIExpression(), !159)
    #dbg_value(i32 %4, !158, !DIExpression(), !159)
  %6 = trunc i32 %1 to i8, !dbg !160
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !161
  store i8 %6, ptr %7, align 4, !dbg !162
  %8 = trunc i32 %2 to i8, !dbg !163
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 25, !dbg !164
  store i8 %8, ptr %9, align 1, !dbg !165
  %10 = trunc i32 %3 to i8, !dbg !166
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 26, !dbg !167
  store i8 %10, ptr %11, align 2, !dbg !168
  %12 = trunc i32 %4 to i8, !dbg !169
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 27, !dbg !170
  store i8 %12, ptr %13, align 1, !dbg !171
  ret void, !dbg !172
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudSprite_InitPlain(ptr noundef initializes((4, 6)) %0, i8 noundef %1, i8 noundef %2, i8 noundef %3, i8 noundef %4) local_unnamed_addr #0 !dbg !173 {
    #dbg_value(ptr %0, !177, !DIExpression(), !182)
    #dbg_value(i8 %1, !178, !DIExpression(), !182)
    #dbg_value(i8 %2, !179, !DIExpression(), !182)
    #dbg_value(i8 %3, !180, !DIExpression(), !182)
    #dbg_value(i8 %4, !181, !DIExpression(), !182)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !183
  store i16 -1, ptr %6, align 4, !dbg !184
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !185
  %8 = tail call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i32 noundef 8) #8, !dbg !186
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !187
  store i8 %1, ptr %9, align 4, !dbg !188
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 25, !dbg !189
  store i8 %2, ptr %10, align 1, !dbg !190
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 26, !dbg !191
  store i8 %3, ptr %11, align 2, !dbg !192
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 27, !dbg !193
  store i8 %4, ptr %12, align 1, !dbg !194
  ret void, !dbg !195
}

; Function Attrs: noimplicitfloat
declare !dbg !196 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudSprite_Move(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !200 {
    #dbg_value(ptr %0, !202, !DIExpression(), !205)
    #dbg_value(i32 %1, !203, !DIExpression(), !205)
    #dbg_value(i32 %2, !204, !DIExpression(), !205)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !206
  %5 = load i16, ptr %4, align 4, !dbg !207
  %6 = trunc i32 %1 to i16, !dbg !208
  %7 = add i16 %5, %6, !dbg !208
  store i16 %7, ptr %4, align 4, !dbg !209
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !210
  %9 = load i16, ptr %8, align 2, !dbg !211
  %10 = add i16 %9, %6, !dbg !212
  store i16 %10, ptr %8, align 2, !dbg !213
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !214
  %12 = load i16, ptr %11, align 4, !dbg !215
  %13 = trunc i32 %2 to i16, !dbg !216
  %14 = add i16 %12, %13, !dbg !216
  store i16 %14, ptr %11, align 4, !dbg !217
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !218
  %16 = load i16, ptr %15, align 2, !dbg !219
  %17 = add i16 %16, %13, !dbg !220
  store i16 %17, ptr %15, align 2, !dbg !221
  ret void, !dbg !222
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudSprite_MoveUv(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !223 {
    #dbg_value(ptr %0, !225, !DIExpression(), !228)
    #dbg_value(i32 %1, !226, !DIExpression(), !228)
    #dbg_value(i32 %2, !227, !DIExpression(), !228)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !229
  %5 = load i16, ptr %4, align 4, !dbg !230
  %6 = trunc i32 %1 to i16, !dbg !231
  %7 = add i16 %5, %6, !dbg !231
  store i16 %7, ptr %4, align 4, !dbg !232
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !233
  %9 = load i16, ptr %8, align 2, !dbg !234
  %10 = add i16 %9, %6, !dbg !235
  store i16 %10, ptr %8, align 2, !dbg !236
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !237
  %12 = load i16, ptr %11, align 4, !dbg !238
  %13 = trunc i32 %2 to i16, !dbg !239
  %14 = add i16 %12, %13, !dbg !239
  store i16 %14, ptr %11, align 4, !dbg !240
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !241
  %16 = load i16, ptr %15, align 2, !dbg !242
  %17 = add i16 %16, %13, !dbg !243
  store i16 %17, ptr %15, align 2, !dbg !244
  ret void, !dbg !245
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudSprite_FlipU(ptr noundef captures(none) %0) local_unnamed_addr #1 !dbg !246 {
    #dbg_value(ptr %0, !250, !DIExpression(), !252)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !253
  %3 = load i16, ptr %2, align 4, !dbg !254
    #dbg_value(i16 %3, !251, !DIExpression(), !252)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !255
  %5 = load i16, ptr %4, align 2, !dbg !256
  store i16 %5, ptr %2, align 4, !dbg !257
  store i16 %3, ptr %4, align 2, !dbg !258
  ret void, !dbg !259
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudSprite_FlipV(ptr noundef captures(none) %0) local_unnamed_addr #1 !dbg !260 {
    #dbg_value(ptr %0, !262, !DIExpression(), !264)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !265
  %3 = load i16, ptr %2, align 4, !dbg !266
    #dbg_value(i16 %3, !263, !DIExpression(), !264)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !267
  %5 = load i16, ptr %4, align 2, !dbg !268
  store i16 %5, ptr %2, align 4, !dbg !269
  store i16 %3, ptr %4, align 2, !dbg !270
  ret void, !dbg !271
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudSprite_Scale(ptr noundef captures(none) %0, float noundef %1, float noundef %2) local_unnamed_addr #1 !dbg !272 {
    #dbg_value(ptr %0, !278, !DIExpression(), !281)
    #dbg_value(float %1, !279, !DIExpression(), !281)
    #dbg_value(float %2, !280, !DIExpression(), !281)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !282
  %5 = load i16, ptr %4, align 4, !dbg !282
  %6 = sitofp i16 %5 to float, !dbg !283
  %7 = fmul float %1, %6, !dbg !284
  %8 = fptosi float %7 to i16, !dbg !285
  store i16 %8, ptr %4, align 4, !dbg !286
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !287
  %10 = load i16, ptr %9, align 2, !dbg !287
  %11 = sitofp i16 %10 to float, !dbg !288
  %12 = fmul float %1, %11, !dbg !289
  %13 = fptosi float %12 to i16, !dbg !290
  store i16 %13, ptr %9, align 2, !dbg !291
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !292
  %15 = load i16, ptr %14, align 4, !dbg !292
  %16 = sitofp i16 %15 to float, !dbg !293
  %17 = fmul float %2, %16, !dbg !294
  %18 = fptosi float %17 to i16, !dbg !295
  store i16 %18, ptr %14, align 4, !dbg !296
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !297
  %20 = load i16, ptr %19, align 2, !dbg !297
  %21 = sitofp i16 %20 to float, !dbg !298
  %22 = fmul float %2, %21, !dbg !299
  %23 = fptosi float %22 to i16, !dbg !300
  store i16 %23, ptr %19, align 2, !dbg !301
  ret void, !dbg !302
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HudSprite_Center(ptr noundef captures(none) %0) local_unnamed_addr #1 !dbg !303 {
    #dbg_value(ptr %0, !305, !DIExpression(), !308)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !309
  %3 = load i16, ptr %2, align 4, !dbg !309
  %4 = sext i16 %3 to i32, !dbg !310
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !311
  %6 = load i16, ptr %5, align 2, !dbg !311
  %7 = sext i16 %6 to i32, !dbg !312
  %8 = add nsw i32 %7, %4, !dbg !313
  %9 = sdiv i32 %8, 2, !dbg !314
    #dbg_value(i32 %9, !306, !DIExpression(), !308)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !315
  %11 = load i16, ptr %10, align 4, !dbg !315
  %12 = sext i16 %11 to i32, !dbg !316
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !317
  %14 = load i16, ptr %13, align 2, !dbg !317
  %15 = sext i16 %14 to i32, !dbg !318
  %16 = add nsw i32 %15, %12, !dbg !319
  %17 = sdiv i32 %16, 2, !dbg !320
    #dbg_value(i32 %17, !307, !DIExpression(), !308)
  %18 = trunc nsw i32 %9 to i16, !dbg !321
  %19 = sub i16 %3, %18, !dbg !321
  store i16 %19, ptr %2, align 4, !dbg !322
  %20 = sub i16 %6, %18, !dbg !323
  store i16 %20, ptr %5, align 2, !dbg !324
  %21 = trunc nsw i32 %17 to i16, !dbg !325
  %22 = sub i16 %11, %21, !dbg !325
  store i16 %22, ptr %10, align 4, !dbg !326
  %23 = sub i16 %14, %21, !dbg !327
  store i16 %23, ptr %13, align 2, !dbg !328
  ret void, !dbg !329
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudSprite_InitTex(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #5 !dbg !330 {
    #dbg_value(ptr %0, !365, !DIExpression(), !374)
    #dbg_value(ptr %1, !366, !DIExpression(), !374)
    #dbg_value(i32 %2, !367, !DIExpression(), !374)
    #dbg_value(i32 %3, !368, !DIExpression(), !374)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !375
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !375
  %7 = getelementptr inbounds %struct.HudCTex, ptr addrspace(271) %6, i32 %2, !dbg !376
    #dbg_value(ptr addrspace(271) %7, !369, !DIExpression(), !374)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !377
  br i1 %8, label %37, label %9, !dbg !378

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !379
  %11 = load i64, ptr addrspace(271) %10, align 8, !dbg !379
  %12 = trunc i64 %11 to i32, !dbg !380
  %13 = lshr i32 %12, 26, !dbg !380
  %14 = and i32 %13, 15, !dbg !380
  %15 = shl nuw nsw i32 1, %14, !dbg !381
    #dbg_value(i32 %15, !370, !DIExpression(), !382)
  %16 = lshr i64 %11, 30, !dbg !383
  %17 = trunc i64 %16 to i16, !dbg !384
  %18 = and i16 %17, 15, !dbg !384
  %19 = shl nuw i16 1, %18, !dbg !385
    #dbg_value(!DIArgList(i32 1, i64 %16), !373, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 15, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !382)
    #dbg_value(ptr %0, !141, !DIExpression(), !386)
    #dbg_value(i32 %2, !142, !DIExpression(), !386)
    #dbg_value(i32 %3, !143, !DIExpression(), !386)
  %20 = trunc i32 %2 to i16, !dbg !388
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !389
  store i16 %20, ptr %21, align 4, !dbg !390
  %22 = trunc i32 %3 to i16, !dbg !391
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !392
  store i16 %22, ptr %23, align 2, !dbg !393
    #dbg_value(ptr %0, !97, !DIExpression(), !394)
    #dbg_value(i32 0, !98, !DIExpression(), !394)
    #dbg_value(i32 %15, !99, !DIExpression(), !394)
    #dbg_value(i32 0, !100, !DIExpression(), !394)
    #dbg_value(!DIArgList(i32 1, i64 %16), !101, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 15, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !394)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !396
  store i16 0, ptr %24, align 4, !dbg !397
  %25 = trunc nuw i32 %15 to i16, !dbg !398
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !399
  store i16 %25, ptr %26, align 2, !dbg !400
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !401
  store i16 0, ptr %27, align 4, !dbg !402
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !403
  store i16 %19, ptr %28, align 2, !dbg !404
    #dbg_value(ptr %0, !118, !DIExpression(), !405)
    #dbg_value(i32 0, !119, !DIExpression(), !405)
    #dbg_value(i32 %15, !120, !DIExpression(), !405)
    #dbg_value(i32 0, !121, !DIExpression(), !405)
    #dbg_value(!DIArgList(i32 1, i64 %16), !122, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 15, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !405)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !407
  store i16 0, ptr %29, align 4, !dbg !408
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !409
  store i16 %25, ptr %30, align 2, !dbg !410
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !411
  store i16 0, ptr %31, align 4, !dbg !412
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !413
  store i16 %19, ptr %32, align 2, !dbg !414
    #dbg_value(ptr %0, !154, !DIExpression(), !415)
    #dbg_value(i32 128, !155, !DIExpression(), !415)
    #dbg_value(i32 128, !156, !DIExpression(), !415)
    #dbg_value(i32 128, !157, !DIExpression(), !415)
    #dbg_value(i32 128, !158, !DIExpression(), !415)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !417
  store i8 -128, ptr %33, align 4, !dbg !418
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 25, !dbg !419
  store i8 -128, ptr %34, align 1, !dbg !420
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 26, !dbg !421
  store i8 -128, ptr %35, align 2, !dbg !422
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 27, !dbg !423
  store i8 -128, ptr %36, align 1, !dbg !424
  br label %37, !dbg !425

37:                                               ; preds = %9, %4
  ret void, !dbg !426
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudRes_UploadTex(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !427 {
  %6 = alloca [12 x i32], align 16, !DIAssignID !456
    #dbg_assign(i1 poison, !436, !DIExpression(), !456, ptr %6, !DIExpression(), !457)
    #dbg_value(ptr %0, !431, !DIExpression(), !457)
    #dbg_value(i32 %1, !432, !DIExpression(), !457)
    #dbg_value(i32 %2, !433, !DIExpression(), !457)
    #dbg_value(i32 %3, !434, !DIExpression(), !457)
    #dbg_value(i32 %4, !435, !DIExpression(), !457)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !458
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %6, i8 0, i64 48, i1 false), !dbg !459, !DIAssignID !460
    #dbg_assign(i8 0, !436, !DIExpression(), !460, ptr %6, !DIExpression(), !457)
  store i32 268435458, ptr %6, align 16, !dbg !459, !DIAssignID !461
    #dbg_assign(i32 268435458, !436, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !461, ptr %6, !DIExpression(), !457)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !462
  store i32 1342177282, ptr %7, align 4, !dbg !459, !DIAssignID !463
    #dbg_assign(i32 1342177282, !436, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !463, ptr %7, !DIExpression(), !457)
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !462
  store i32 32769, ptr %8, align 16, !dbg !459, !DIAssignID !464
    #dbg_assign(i32 32769, !436, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !464, ptr %8, !DIExpression(), !457)
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !462
  store i32 268435456, ptr %9, align 4, !dbg !459, !DIAssignID !465
    #dbg_assign(i32 268435456, !436, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !465, ptr %9, !DIExpression(), !457)
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !462
  store i32 14, ptr %10, align 8, !dbg !459, !DIAssignID !466
    #dbg_assign(i32 14, !436, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !466, ptr %10, !DIExpression(), !457)
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !462
  store i32 80, ptr %11, align 8, !dbg !459, !DIAssignID !467
    #dbg_assign(i32 80, !436, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !467, ptr %11, !DIExpression(), !457)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !468
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !468
  %14 = getelementptr inbounds %struct.HudCTex, ptr addrspace(271) %13, i32 %1, !dbg !469
    #dbg_value(ptr addrspace(271) %14, !440, !DIExpression(), !457)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !470
  %16 = load i32, ptr addrspace(271) %15, align 8, !dbg !471
    #dbg_value(i32 %16, !441, !DIExpression(), !457)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 28, !dbg !472
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !473
    #dbg_value(i32 %18, !442, !DIExpression(), !457)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 40, !dbg !474
  %20 = load i32, ptr addrspace(271) %19, align 8, !dbg !474
  %21 = icmp eq i32 %20, 0, !dbg !475
  br i1 %21, label %22, label %63, !dbg !476

22:                                               ; preds = %5
  store i32 1, ptr addrspace(271) %19, align 8, !dbg !477
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !478
  %24 = load i32, ptr addrspace(271) %23, align 8, !dbg !478
  %25 = icmp eq i32 %24, 0, !dbg !479
  br i1 %25, label %42, label %26, !dbg !480

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 32, !dbg !481
  %28 = load i32, ptr addrspace(271) %27, align 8, !dbg !481
  %29 = add nsw i32 %28, %3, !dbg !482
    #dbg_value(i32 %29, !443, !DIExpression(), !483)
  %30 = sext i32 %29 to i64, !dbg !484
  %31 = shl nsw i64 %30, 32, !dbg !485
  %32 = zext i32 %16 to i64, !dbg !486
  %33 = shl i64 %32, 48, !dbg !487
  %34 = or i64 %31, %33, !dbg !488
    #dbg_assign(i32 0, !436, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !489, ptr %6, !DIExpression(DW_OP_plus_uconst, 32), !457)
  %35 = lshr exact i64 %34, 32, !dbg !490
  %36 = trunc nuw i64 %35 to i32, !dbg !491
  %37 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !492
  store i32 %36, ptr %37, align 4, !dbg !493, !DIAssignID !494
    #dbg_assign(i32 %36, !436, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !494, ptr %37, !DIExpression(), !457)
  call void @Dma_AddData(ptr noundef nonnull %6, i32 noundef 48) #8, !dbg !495
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !496
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 8, !dbg !496
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !497
  %41 = load i32, ptr addrspace(271) %23, align 8, !dbg !498
  call void @Dma_AddRef(ptr noundef %40, i32 noundef %41) #8, !dbg !499
  br label %42, !dbg !500

42:                                               ; preds = %26, %22
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !501
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !501
  %45 = icmp eq i32 %44, 0, !dbg !502
  br i1 %45, label %63, label %46, !dbg !503

46:                                               ; preds = %42
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 36, !dbg !504
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !504
  %49 = add nsw i32 %48, %4, !dbg !505
    #dbg_value(i32 %49, !448, !DIExpression(), !506)
  %50 = sext i32 %49 to i64, !dbg !507
  %51 = shl nsw i64 %50, 32, !dbg !508
  %52 = zext i32 %18 to i64, !dbg !509
  %53 = shl i64 %52, 48, !dbg !510
  %54 = or i64 %51, %53, !dbg !511
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !512
  store i32 0, ptr %55, align 16, !dbg !513, !DIAssignID !514
    #dbg_assign(i32 0, !436, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !514, ptr %55, !DIExpression(), !457)
  %56 = lshr exact i64 %54, 32, !dbg !515
  %57 = trunc nuw i64 %56 to i32, !dbg !516
  %58 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !517
  store i32 %57, ptr %58, align 4, !dbg !518, !DIAssignID !519
    #dbg_assign(i32 %57, !436, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !519, ptr %58, !DIExpression(), !457)
  call void @Dma_AddData(ptr noundef nonnull %6, i32 noundef 48) #8, !dbg !520
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 60, !dbg !521
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !521
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !522
  %62 = load i32, ptr addrspace(271) %43, align 4, !dbg !523
  call void @Dma_AddRef(ptr noundef %61, i32 noundef %62) #8, !dbg !524
  br label %63, !dbg !525

63:                                               ; preds = %42, %46, %5
  %64 = load ptr addrspace(271), ptr %12, align 4, !dbg !526
  %65 = getelementptr %struct.HudCTex, ptr addrspace(271) %64, i32 %1, !dbg !527
  %66 = getelementptr %struct.HudCTex, ptr addrspace(271) %65, i32 %2, !dbg !527
    #dbg_value(ptr addrspace(271) %66, !440, !DIExpression(), !457)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 40, !dbg !528
  %68 = load i32, ptr addrspace(271) %67, align 8, !dbg !528
  %69 = icmp eq i32 %68, 0, !dbg !529
  br i1 %69, label %70, label %91, !dbg !530

70:                                               ; preds = %63
  store i32 1, ptr addrspace(271) %67, align 8, !dbg !531
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 12, !dbg !532
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !532
  %73 = icmp eq i32 %72, 0, !dbg !533
  br i1 %73, label %91, label %74, !dbg !534

74:                                               ; preds = %70
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 36, !dbg !535
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !535
  %77 = add nsw i32 %76, %4, !dbg !536
    #dbg_value(i32 %77, !451, !DIExpression(), !537)
  %78 = sext i32 %77 to i64, !dbg !538
  %79 = shl nsw i64 %78, 32, !dbg !539
  %80 = zext i32 %18 to i64, !dbg !540
  %81 = shl i64 %80, 48, !dbg !541
  %82 = or i64 %79, %81, !dbg !542
  %83 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !543
  store i32 0, ptr %83, align 16, !dbg !544, !DIAssignID !545
    #dbg_assign(i32 0, !436, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !545, ptr %83, !DIExpression(), !457)
  %84 = lshr exact i64 %82, 32, !dbg !546
  %85 = trunc nuw i64 %84 to i32, !dbg !547
  %86 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !548
  store i32 %85, ptr %86, align 4, !dbg !549, !DIAssignID !550
    #dbg_assign(i32 %85, !436, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !550, ptr %86, !DIExpression(), !457)
  call void @Dma_AddData(ptr noundef nonnull %6, i32 noundef 48) #8, !dbg !551
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 60, !dbg !552
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !552
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !553
  %90 = load i32, ptr addrspace(271) %71, align 4, !dbg !554
  call void @Dma_AddRef(ptr noundef %89, i32 noundef %90) #8, !dbg !555
  br label %91, !dbg !556

91:                                               ; preds = %70, %74, %63
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !557
  ret void, !dbg !558
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !559 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !563 dso_local void @Dma_AddRef(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudSprite_DrawAlphaClear(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !564 {
  %2 = alloca [4 x [4 x float]], align 16, !DIAssignID !573
    #dbg_assign(i1 poison, !567, !DIExpression(), !573, ptr %2, !DIExpression(), !574)
    #dbg_value(ptr %0, !566, !DIExpression(), !574)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !575
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !576
  %4 = load i16, ptr %3, align 4, !dbg !577
  %5 = sitofp i16 %4 to float, !dbg !578
  store float %5, ptr %2, align 16, !dbg !579, !DIAssignID !580
    #dbg_assign(float %5, !567, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !580, ptr %2, !DIExpression(), !574)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !581
  %7 = load i16, ptr %6, align 4, !dbg !582
  %8 = sitofp i16 %7 to float, !dbg !583
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !584
  store float %8, ptr %9, align 4, !dbg !585, !DIAssignID !586
    #dbg_assign(float %8, !567, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !586, ptr %9, !DIExpression(), !574)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !587
  store float 1.000000e+00, ptr %10, align 4, !dbg !588, !DIAssignID !589
    #dbg_assign(float 1.000000e+00, !567, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !589, ptr %10, !DIExpression(), !574)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !590
  %12 = load i16, ptr %11, align 2, !dbg !591
  %13 = sitofp i16 %12 to float, !dbg !592
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !593
  store float %13, ptr %14, align 16, !dbg !594, !DIAssignID !595
    #dbg_assign(float %13, !567, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !595, ptr %14, !DIExpression(), !574)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !596
  store float %8, ptr %15, align 4, !dbg !597, !DIAssignID !598
    #dbg_assign(float %8, !567, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !598, ptr %15, !DIExpression(), !574)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !599
  store float 1.000000e+00, ptr %16, align 4, !dbg !600, !DIAssignID !601
    #dbg_assign(float 1.000000e+00, !567, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !601, ptr %16, !DIExpression(), !574)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !602
  store float %5, ptr %17, align 16, !dbg !603, !DIAssignID !604
    #dbg_assign(float %5, !567, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !604, ptr %17, !DIExpression(), !574)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !605
  %19 = load i16, ptr %18, align 2, !dbg !606
  %20 = sitofp i16 %19 to float, !dbg !607
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !608
  store float %20, ptr %21, align 4, !dbg !609, !DIAssignID !610
    #dbg_assign(float %20, !567, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !610, ptr %21, !DIExpression(), !574)
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !611
  store float 1.000000e+00, ptr %22, align 4, !dbg !612, !DIAssignID !613
    #dbg_assign(float 1.000000e+00, !567, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !613, ptr %22, !DIExpression(), !574)
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !614
  store float %13, ptr %23, align 16, !dbg !615, !DIAssignID !616
    #dbg_assign(float %13, !567, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !616, ptr %23, !DIExpression(), !574)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !617
  store float %20, ptr %24, align 4, !dbg !618, !DIAssignID !619
    #dbg_assign(float %20, !567, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !619, ptr %24, !DIExpression(), !574)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !620
  store float 1.000000e+00, ptr %25, align 4, !dbg !621, !DIAssignID !622
    #dbg_assign(float 1.000000e+00, !567, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !622, ptr %25, !DIExpression(), !574)
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %2, ptr noundef nonnull %2) #8, !dbg !623
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %14, ptr noundef nonnull %14) #8, !dbg !624
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %17, ptr noundef nonnull %17) #8, !dbg !625
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %23, ptr noundef nonnull %23) #8, !dbg !626
  %26 = load float, ptr %9, align 4, !dbg !627
  %27 = fptosi float %26 to i32, !dbg !627
  %28 = call i32 @Sprite_ConvY(i32 noundef %27) #8, !dbg !628
  %29 = sitofp i32 %28 to float, !dbg !629
  store float %29, ptr %9, align 4, !dbg !630, !DIAssignID !631
    #dbg_assign(float %29, !567, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !631, ptr %9, !DIExpression(), !574)
  %30 = load float, ptr %15, align 4, !dbg !632
  %31 = fptosi float %30 to i32, !dbg !632
  %32 = call i32 @Sprite_ConvY(i32 noundef %31) #8, !dbg !633
  %33 = sitofp i32 %32 to float, !dbg !634
  store float %33, ptr %15, align 4, !dbg !635, !DIAssignID !636
    #dbg_assign(float %33, !567, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !636, ptr %15, !DIExpression(), !574)
  %34 = load float, ptr %21, align 4, !dbg !637
  %35 = fptosi float %34 to i32, !dbg !637
  %36 = call i32 @Sprite_ConvY(i32 noundef %35) #8, !dbg !638
  %37 = sitofp i32 %36 to float, !dbg !639
  store float %37, ptr %21, align 4, !dbg !640, !DIAssignID !641
    #dbg_assign(float %37, !567, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !641, ptr %21, !DIExpression(), !574)
  %38 = load float, ptr %24, align 4, !dbg !642
  %39 = fptosi float %38 to i32, !dbg !642
  %40 = call i32 @Sprite_ConvY(i32 noundef %39) #8, !dbg !643
  %41 = sitofp i32 %40 to float, !dbg !644
  store float %41, ptr %24, align 4, !dbg !645, !DIAssignID !646
    #dbg_assign(float %41, !567, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !646, ptr %24, !DIExpression(), !574)
  %42 = call ptr @Dma_BeginDirect() #8, !dbg !647
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !648
    #dbg_value(ptr addrspace(271) %43, !571, !DIExpression(), !574)
  store i64 1152921504606846981, ptr addrspace(271) %43, align 8, !dbg !649
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !650
  store i64 14, ptr addrspace(271) %44, align 8, !dbg !651
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !652
    #dbg_value(ptr addrspace(271) %45, !571, !DIExpression(), !574)
  store i64 68, ptr addrspace(271) %45, align 8, !dbg !653
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 24, !dbg !654
  store i64 66, ptr addrspace(271) %46, align 8, !dbg !655
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 32, !dbg !656
    #dbg_value(ptr addrspace(271) %47, !571, !DIExpression(), !574)
  store i64 196608, ptr addrspace(271) %47, align 8, !dbg !657
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 40, !dbg !658
  store i64 71, ptr addrspace(271) %48, align 8, !dbg !659
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 48, !dbg !660
    #dbg_value(ptr addrspace(271) %49, !571, !DIExpression(), !574)
  store i64 0, ptr addrspace(271) %49, align 8, !dbg !661
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 56, !dbg !662
  store i64 74, ptr addrspace(271) %50, align 8, !dbg !663
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 64, !dbg !664
    #dbg_value(ptr addrspace(271) %51, !571, !DIExpression(), !574)
  store i64 4575657221408423936, ptr addrspace(271) %51, align 8, !dbg !665
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 72, !dbg !666
  store i64 1, ptr addrspace(271) %52, align 8, !dbg !667
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 80, !dbg !668
    #dbg_value(ptr addrspace(271) %53, !571, !DIExpression(), !574)
  store i64 68, ptr addrspace(271) %53, align 8, !dbg !669
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 88, !dbg !670
  store i64 0, ptr addrspace(271) %54, align 8, !dbg !671
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 96, !dbg !672
    #dbg_value(ptr addrspace(271) %55, !571, !DIExpression(), !574)
  store i64 4899916394579132417, ptr addrspace(271) %55, align 8, !dbg !673
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 104, !dbg !674
  store i64 21845, ptr addrspace(271) %56, align 8, !dbg !675
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 112, !dbg !676
    #dbg_value(ptr addrspace(271) %57, !571, !DIExpression(), !574)
  %58 = load float, ptr %2, align 16, !dbg !677
  %59 = fptosi float %58 to i32, !dbg !678
  %60 = shl i32 %59, 4, !dbg !679
  %61 = add nsw i32 %60, 28672, !dbg !680
  %62 = sext i32 %61 to i64, !dbg !681
  %63 = load float, ptr %9, align 4, !dbg !682
  %64 = fptosi float %63 to i32, !dbg !683
  %65 = call i32 @Sprite_ConvY(i32 noundef %64) #8, !dbg !684
  %66 = shl i32 %65, 4, !dbg !685
  %67 = add nsw i32 %66, 29184, !dbg !686
  %68 = sext i32 %67 to i64, !dbg !687
  %69 = shl nsw i64 %68, 16, !dbg !688
  %70 = or i64 %69, %62, !dbg !689
  store i64 %70, ptr addrspace(271) %57, align 8, !dbg !690
  %71 = load float, ptr %14, align 16, !dbg !691
  %72 = fptosi float %71 to i32, !dbg !692
  %73 = shl i32 %72, 4, !dbg !693
  %74 = add nsw i32 %73, 28672, !dbg !694
  %75 = sext i32 %74 to i64, !dbg !695
  %76 = load float, ptr %15, align 4, !dbg !696
  %77 = fptosi float %76 to i32, !dbg !697
  %78 = call i32 @Sprite_ConvY(i32 noundef %77) #8, !dbg !698
  %79 = shl i32 %78, 4, !dbg !699
  %80 = add nsw i32 %79, 29184, !dbg !700
  %81 = sext i32 %80 to i64, !dbg !701
  %82 = shl nsw i64 %81, 16, !dbg !702
  %83 = or i64 %82, %75, !dbg !703
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 120, !dbg !704
  store i64 %83, ptr addrspace(271) %84, align 8, !dbg !705
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 128, !dbg !706
    #dbg_value(ptr addrspace(271) %85, !571, !DIExpression(), !574)
  %86 = load float, ptr %17, align 16, !dbg !707
  %87 = fptosi float %86 to i32, !dbg !708
  %88 = shl i32 %87, 4, !dbg !709
  %89 = add nsw i32 %88, 28672, !dbg !710
  %90 = sext i32 %89 to i64, !dbg !711
  %91 = load float, ptr %21, align 4, !dbg !712
  %92 = fptosi float %91 to i32, !dbg !713
  %93 = call i32 @Sprite_ConvY(i32 noundef %92) #8, !dbg !714
  %94 = shl i32 %93, 4, !dbg !715
  %95 = add nsw i32 %94, 29184, !dbg !716
  %96 = sext i32 %95 to i64, !dbg !717
  %97 = shl nsw i64 %96, 16, !dbg !718
  %98 = or i64 %97, %90, !dbg !719
  store i64 %98, ptr addrspace(271) %85, align 8, !dbg !720
  %99 = load float, ptr %23, align 16, !dbg !721
  %100 = fptosi float %99 to i32, !dbg !722
  %101 = shl i32 %100, 4, !dbg !723
  %102 = add nsw i32 %101, 28672, !dbg !724
  %103 = sext i32 %102 to i64, !dbg !725
  %104 = load float, ptr %24, align 4, !dbg !726
  %105 = fptosi float %104 to i32, !dbg !727
  %106 = call i32 @Sprite_ConvY(i32 noundef %105) #8, !dbg !728
  %107 = shl i32 %106, 4, !dbg !729
  %108 = add nsw i32 %107, 29184, !dbg !730
  %109 = sext i32 %108 to i64, !dbg !731
  %110 = shl nsw i64 %109, 16, !dbg !732
  %111 = or i64 %110, %103, !dbg !733
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 136, !dbg !734
  store i64 %111, ptr addrspace(271) %112, align 8, !dbg !735
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 144, !dbg !736
    #dbg_value(ptr addrspace(271) %113, !571, !DIExpression(), !574)
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !737
  call void @Dma_EndDirect(ptr noundef %114) #8, !dbg !738
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !739
  ret void, !dbg !740
}

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @Vu0Cur_MulVec4(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !745 dso_local i32 @Sprite_ConvY(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !749 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !753 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudSprite_DrawAlphaSet(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !756 {
  %2 = alloca [4 x [4 x float]], align 16, !DIAssignID !761
    #dbg_assign(i1 poison, !759, !DIExpression(), !761, ptr %2, !DIExpression(), !762)
    #dbg_value(ptr %0, !758, !DIExpression(), !762)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !763
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !764
  %4 = load i16, ptr %3, align 4, !dbg !765
  %5 = sitofp i16 %4 to float, !dbg !766
  store float %5, ptr %2, align 16, !dbg !767, !DIAssignID !768
    #dbg_assign(float %5, !759, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !768, ptr %2, !DIExpression(), !762)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !769
  %7 = load i16, ptr %6, align 4, !dbg !770
  %8 = sitofp i16 %7 to float, !dbg !771
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !772
  store float %8, ptr %9, align 4, !dbg !773, !DIAssignID !774
    #dbg_assign(float %8, !759, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !774, ptr %9, !DIExpression(), !762)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !775
  store float 1.000000e+00, ptr %10, align 4, !dbg !776, !DIAssignID !777
    #dbg_assign(float 1.000000e+00, !759, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !777, ptr %10, !DIExpression(), !762)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !778
  %12 = load i16, ptr %11, align 2, !dbg !779
  %13 = sitofp i16 %12 to float, !dbg !780
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !781
  store float %13, ptr %14, align 16, !dbg !782, !DIAssignID !783
    #dbg_assign(float %13, !759, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !783, ptr %14, !DIExpression(), !762)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !784
  store float %8, ptr %15, align 4, !dbg !785, !DIAssignID !786
    #dbg_assign(float %8, !759, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !786, ptr %15, !DIExpression(), !762)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !787
  store float 1.000000e+00, ptr %16, align 4, !dbg !788, !DIAssignID !789
    #dbg_assign(float 1.000000e+00, !759, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !789, ptr %16, !DIExpression(), !762)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !790
  store float %5, ptr %17, align 16, !dbg !791, !DIAssignID !792
    #dbg_assign(float %5, !759, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !792, ptr %17, !DIExpression(), !762)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !793
  %19 = load i16, ptr %18, align 2, !dbg !794
  %20 = sitofp i16 %19 to float, !dbg !795
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !796
  store float %20, ptr %21, align 4, !dbg !797, !DIAssignID !798
    #dbg_assign(float %20, !759, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !798, ptr %21, !DIExpression(), !762)
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !799
  store float 1.000000e+00, ptr %22, align 4, !dbg !800, !DIAssignID !801
    #dbg_assign(float 1.000000e+00, !759, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !801, ptr %22, !DIExpression(), !762)
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !802
  store float %13, ptr %23, align 16, !dbg !803, !DIAssignID !804
    #dbg_assign(float %13, !759, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !804, ptr %23, !DIExpression(), !762)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !805
  store float %20, ptr %24, align 4, !dbg !806, !DIAssignID !807
    #dbg_assign(float %20, !759, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !807, ptr %24, !DIExpression(), !762)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !808
  store float 1.000000e+00, ptr %25, align 4, !dbg !809, !DIAssignID !810
    #dbg_assign(float 1.000000e+00, !759, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !810, ptr %25, !DIExpression(), !762)
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %2, ptr noundef nonnull %2) #8, !dbg !811
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %14, ptr noundef nonnull %14) #8, !dbg !812
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %17, ptr noundef nonnull %17) #8, !dbg !813
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %23, ptr noundef nonnull %23) #8, !dbg !814
  %26 = load float, ptr %9, align 4, !dbg !815
  %27 = fptosi float %26 to i32, !dbg !815
  %28 = call i32 @Sprite_ConvY(i32 noundef %27) #8, !dbg !816
  %29 = sitofp i32 %28 to float, !dbg !817
  store float %29, ptr %9, align 4, !dbg !818, !DIAssignID !819
    #dbg_assign(float %29, !759, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !819, ptr %9, !DIExpression(), !762)
  %30 = load float, ptr %15, align 4, !dbg !820
  %31 = fptosi float %30 to i32, !dbg !820
  %32 = call i32 @Sprite_ConvY(i32 noundef %31) #8, !dbg !821
  %33 = sitofp i32 %32 to float, !dbg !822
  store float %33, ptr %15, align 4, !dbg !823, !DIAssignID !824
    #dbg_assign(float %33, !759, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !824, ptr %15, !DIExpression(), !762)
  %34 = load float, ptr %21, align 4, !dbg !825
  %35 = fptosi float %34 to i32, !dbg !825
  %36 = call i32 @Sprite_ConvY(i32 noundef %35) #8, !dbg !826
  %37 = sitofp i32 %36 to float, !dbg !827
  store float %37, ptr %21, align 4, !dbg !828, !DIAssignID !829
    #dbg_assign(float %37, !759, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !829, ptr %21, !DIExpression(), !762)
  %38 = load float, ptr %24, align 4, !dbg !830
  %39 = fptosi float %38 to i32, !dbg !830
  %40 = call i32 @Sprite_ConvY(i32 noundef %39) #8, !dbg !831
  %41 = sitofp i32 %40 to float, !dbg !832
  store float %41, ptr %24, align 4, !dbg !833, !DIAssignID !834
    #dbg_assign(float %41, !759, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !834, ptr %24, !DIExpression(), !762)
  %42 = call ptr @Dma_BeginDirect() #8, !dbg !835
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !836
    #dbg_value(ptr addrspace(271) %43, !760, !DIExpression(), !762)
  store i64 1152921504606846981, ptr addrspace(271) %43, align 8, !dbg !837
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !838
  store i64 14, ptr addrspace(271) %44, align 8, !dbg !839
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !840
    #dbg_value(ptr addrspace(271) %45, !760, !DIExpression(), !762)
  store i64 68, ptr addrspace(271) %45, align 8, !dbg !841
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 24, !dbg !842
  store i64 66, ptr addrspace(271) %46, align 8, !dbg !843
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 32, !dbg !844
    #dbg_value(ptr addrspace(271) %47, !760, !DIExpression(), !762)
  store i64 196608, ptr addrspace(271) %47, align 8, !dbg !845
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 40, !dbg !846
  store i64 71, ptr addrspace(271) %48, align 8, !dbg !847
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 48, !dbg !848
    #dbg_value(ptr addrspace(271) %49, !760, !DIExpression(), !762)
  store i64 0, ptr addrspace(271) %49, align 8, !dbg !849
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 56, !dbg !850
  store i64 74, ptr addrspace(271) %50, align 8, !dbg !851
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 64, !dbg !852
    #dbg_value(ptr addrspace(271) %51, !760, !DIExpression(), !762)
  store i64 4575657225686614016, ptr addrspace(271) %51, align 8, !dbg !853
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 72, !dbg !854
  store i64 1, ptr addrspace(271) %52, align 8, !dbg !855
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 80, !dbg !856
    #dbg_value(ptr addrspace(271) %53, !760, !DIExpression(), !762)
  store i64 68, ptr addrspace(271) %53, align 8, !dbg !857
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 88, !dbg !858
  store i64 0, ptr addrspace(271) %54, align 8, !dbg !859
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 96, !dbg !860
    #dbg_value(ptr addrspace(271) %55, !760, !DIExpression(), !762)
  store i64 4899916394579132417, ptr addrspace(271) %55, align 8, !dbg !861
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 104, !dbg !862
  store i64 21845, ptr addrspace(271) %56, align 8, !dbg !863
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 112, !dbg !864
    #dbg_value(ptr addrspace(271) %57, !760, !DIExpression(), !762)
  %58 = load float, ptr %2, align 16, !dbg !865
  %59 = fptosi float %58 to i32, !dbg !866
  %60 = shl i32 %59, 4, !dbg !867
  %61 = add nsw i32 %60, 28672, !dbg !868
  %62 = sext i32 %61 to i64, !dbg !869
  %63 = load float, ptr %9, align 4, !dbg !870
  %64 = fptosi float %63 to i32, !dbg !871
  %65 = call i32 @Sprite_ConvY(i32 noundef %64) #8, !dbg !872
  %66 = shl i32 %65, 4, !dbg !873
  %67 = add nsw i32 %66, 29184, !dbg !874
  %68 = sext i32 %67 to i64, !dbg !875
  %69 = shl nsw i64 %68, 16, !dbg !876
  %70 = or i64 %69, %62, !dbg !877
  store i64 %70, ptr addrspace(271) %57, align 8, !dbg !878
  %71 = load float, ptr %14, align 16, !dbg !879
  %72 = fptosi float %71 to i32, !dbg !880
  %73 = shl i32 %72, 4, !dbg !881
  %74 = add nsw i32 %73, 28672, !dbg !882
  %75 = sext i32 %74 to i64, !dbg !883
  %76 = load float, ptr %15, align 4, !dbg !884
  %77 = fptosi float %76 to i32, !dbg !885
  %78 = call i32 @Sprite_ConvY(i32 noundef %77) #8, !dbg !886
  %79 = shl i32 %78, 4, !dbg !887
  %80 = add nsw i32 %79, 29184, !dbg !888
  %81 = sext i32 %80 to i64, !dbg !889
  %82 = shl nsw i64 %81, 16, !dbg !890
  %83 = or i64 %82, %75, !dbg !891
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 120, !dbg !892
  store i64 %83, ptr addrspace(271) %84, align 8, !dbg !893
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 128, !dbg !894
    #dbg_value(ptr addrspace(271) %85, !760, !DIExpression(), !762)
  %86 = load float, ptr %17, align 16, !dbg !895
  %87 = fptosi float %86 to i32, !dbg !896
  %88 = shl i32 %87, 4, !dbg !897
  %89 = add nsw i32 %88, 28672, !dbg !898
  %90 = sext i32 %89 to i64, !dbg !899
  %91 = load float, ptr %21, align 4, !dbg !900
  %92 = fptosi float %91 to i32, !dbg !901
  %93 = call i32 @Sprite_ConvY(i32 noundef %92) #8, !dbg !902
  %94 = shl i32 %93, 4, !dbg !903
  %95 = add nsw i32 %94, 29184, !dbg !904
  %96 = sext i32 %95 to i64, !dbg !905
  %97 = shl nsw i64 %96, 16, !dbg !906
  %98 = or i64 %97, %90, !dbg !907
  store i64 %98, ptr addrspace(271) %85, align 8, !dbg !908
  %99 = load float, ptr %23, align 16, !dbg !909
  %100 = fptosi float %99 to i32, !dbg !910
  %101 = shl i32 %100, 4, !dbg !911
  %102 = add nsw i32 %101, 28672, !dbg !912
  %103 = sext i32 %102 to i64, !dbg !913
  %104 = load float, ptr %24, align 4, !dbg !914
  %105 = fptosi float %104 to i32, !dbg !915
  %106 = call i32 @Sprite_ConvY(i32 noundef %105) #8, !dbg !916
  %107 = shl i32 %106, 4, !dbg !917
  %108 = add nsw i32 %107, 29184, !dbg !918
  %109 = sext i32 %108 to i64, !dbg !919
  %110 = shl nsw i64 %109, 16, !dbg !920
  %111 = or i64 %110, %103, !dbg !921
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 136, !dbg !922
  store i64 %111, ptr addrspace(271) %112, align 8, !dbg !923
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 144, !dbg !924
    #dbg_value(ptr addrspace(271) %113, !760, !DIExpression(), !762)
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !925
  call void @Dma_EndDirect(ptr noundef %114) #8, !dbg !926
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !927
  ret void, !dbg !928
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGfx_ClearAlpha() local_unnamed_addr #0 !dbg !929 {
  %1 = tail call ptr @Dma_BeginDirect() #8, !dbg !937
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !938
    #dbg_value(ptr addrspace(271) %2, !933, !DIExpression(), !939)
  store i64 1152921504606846979, ptr addrspace(271) %2, align 8, !dbg !940
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !941
  store i64 14, ptr addrspace(271) %3, align 8, !dbg !942
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !943
    #dbg_value(ptr addrspace(271) %4, !933, !DIExpression(), !939)
  store i64 4575657221408423936, ptr addrspace(271) %4, align 8, !dbg !944
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !945
  store i64 1, ptr addrspace(271) %5, align 8, !dbg !946
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !947
    #dbg_value(ptr addrspace(271) %6, !933, !DIExpression(), !939)
  store i64 822083808, ptr addrspace(271) %6, align 8, !dbg !948
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 40, !dbg !949
  store i64 78, ptr addrspace(271) %7, align 8, !dbg !950
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !951
    #dbg_value(ptr addrspace(271) %8, !933, !DIExpression(), !939)
  store i64 70, ptr addrspace(271) %8, align 8, !dbg !952
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 56, !dbg !953
  store i64 0, ptr addrspace(271) %9, align 8, !dbg !954
    #dbg_value(ptr addrspace(271) %2, !933, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !939)
    #dbg_value(ptr addrspace(271) %2, !936, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !939)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 80, !dbg !955
    #dbg_value(ptr addrspace(271) %10, !933, !DIExpression(), !939)
    #dbg_value(i32 0, !934, !DIExpression(), !939)
    #dbg_value(i32 0, !935, !DIExpression(), !939)
    #dbg_value(ptr addrspace(271) %10, !933, !DIExpression(), !939)
    #dbg_value(i64 0, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
    #dbg_value(i64 0, !934, !DIExpression(), !939)
  store i64 1912631296, ptr addrspace(271) %10, align 8, !dbg !956
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !959
  store i64 2382393856, ptr addrspace(271) %11, align 8, !dbg !960
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 96, !dbg !961
    #dbg_value(ptr addrspace(271) %12, !933, !DIExpression(), !939)
    #dbg_value(i64 1, !934, !DIExpression(), !939)
    #dbg_value(i64 1, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912631808, ptr addrspace(271) %12, align 8, !dbg !962
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 104, !dbg !959
  store i64 2382394368, ptr addrspace(271) %13, align 8, !dbg !963
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !964
    #dbg_value(ptr addrspace(271) %14, !933, !DIExpression(), !939)
    #dbg_value(i64 2, !934, !DIExpression(), !939)
    #dbg_value(i64 2, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912632320, ptr addrspace(271) %14, align 8, !dbg !965
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !959
  store i64 2382394880, ptr addrspace(271) %15, align 8, !dbg !966
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 128, !dbg !967
    #dbg_value(ptr addrspace(271) %16, !933, !DIExpression(), !939)
    #dbg_value(i64 3, !934, !DIExpression(), !939)
    #dbg_value(i64 3, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912632832, ptr addrspace(271) %16, align 8, !dbg !968
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !959
  store i64 2382395392, ptr addrspace(271) %17, align 8, !dbg !969
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !970
    #dbg_value(ptr addrspace(271) %18, !933, !DIExpression(), !939)
    #dbg_value(i64 4, !934, !DIExpression(), !939)
    #dbg_value(i64 4, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912633344, ptr addrspace(271) %18, align 8, !dbg !971
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 152, !dbg !959
  store i64 2382395904, ptr addrspace(271) %19, align 8, !dbg !972
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 160, !dbg !973
    #dbg_value(ptr addrspace(271) %20, !933, !DIExpression(), !939)
    #dbg_value(i64 5, !934, !DIExpression(), !939)
    #dbg_value(i64 5, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912633856, ptr addrspace(271) %20, align 8, !dbg !974
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !959
  store i64 2382396416, ptr addrspace(271) %21, align 8, !dbg !975
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !976
    #dbg_value(ptr addrspace(271) %22, !933, !DIExpression(), !939)
    #dbg_value(i64 6, !934, !DIExpression(), !939)
    #dbg_value(i64 6, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912634368, ptr addrspace(271) %22, align 8, !dbg !977
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 184, !dbg !959
  store i64 2382396928, ptr addrspace(271) %23, align 8, !dbg !978
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 192, !dbg !979
    #dbg_value(ptr addrspace(271) %24, !933, !DIExpression(), !939)
    #dbg_value(i64 7, !934, !DIExpression(), !939)
    #dbg_value(i64 7, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912634880, ptr addrspace(271) %24, align 8, !dbg !980
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 200, !dbg !959
  store i64 2382397440, ptr addrspace(271) %25, align 8, !dbg !981
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 208, !dbg !982
    #dbg_value(ptr addrspace(271) %26, !933, !DIExpression(), !939)
    #dbg_value(i64 8, !934, !DIExpression(), !939)
    #dbg_value(i64 8, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912635392, ptr addrspace(271) %26, align 8, !dbg !983
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 216, !dbg !959
  store i64 2382397952, ptr addrspace(271) %27, align 8, !dbg !984
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 224, !dbg !985
    #dbg_value(ptr addrspace(271) %28, !933, !DIExpression(), !939)
    #dbg_value(i64 9, !934, !DIExpression(), !939)
    #dbg_value(i64 9, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912635904, ptr addrspace(271) %28, align 8, !dbg !986
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 232, !dbg !959
  store i64 2382398464, ptr addrspace(271) %29, align 8, !dbg !987
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 240, !dbg !988
    #dbg_value(ptr addrspace(271) %30, !933, !DIExpression(), !939)
    #dbg_value(i64 10, !934, !DIExpression(), !939)
    #dbg_value(i64 10, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912636416, ptr addrspace(271) %30, align 8, !dbg !989
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 248, !dbg !959
  store i64 2382398976, ptr addrspace(271) %31, align 8, !dbg !990
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 256, !dbg !991
    #dbg_value(ptr addrspace(271) %32, !933, !DIExpression(), !939)
    #dbg_value(i64 11, !934, !DIExpression(), !939)
    #dbg_value(i64 11, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912636928, ptr addrspace(271) %32, align 8, !dbg !992
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 264, !dbg !959
  store i64 2382399488, ptr addrspace(271) %33, align 8, !dbg !993
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 272, !dbg !994
    #dbg_value(ptr addrspace(271) %34, !933, !DIExpression(), !939)
    #dbg_value(i64 12, !934, !DIExpression(), !939)
    #dbg_value(i64 12, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912637440, ptr addrspace(271) %34, align 8, !dbg !995
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 280, !dbg !959
  store i64 2382400000, ptr addrspace(271) %35, align 8, !dbg !996
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 288, !dbg !997
    #dbg_value(ptr addrspace(271) %36, !933, !DIExpression(), !939)
    #dbg_value(i64 13, !934, !DIExpression(), !939)
    #dbg_value(i64 13, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912637952, ptr addrspace(271) %36, align 8, !dbg !998
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 296, !dbg !959
  store i64 2382400512, ptr addrspace(271) %37, align 8, !dbg !999
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 304, !dbg !1000
    #dbg_value(ptr addrspace(271) %38, !933, !DIExpression(), !939)
    #dbg_value(i64 14, !934, !DIExpression(), !939)
    #dbg_value(i64 14, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912638464, ptr addrspace(271) %38, align 8, !dbg !1001
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 312, !dbg !959
  store i64 2382401024, ptr addrspace(271) %39, align 8, !dbg !1002
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 320, !dbg !1003
    #dbg_value(ptr addrspace(271) %40, !933, !DIExpression(), !939)
    #dbg_value(i64 15, !934, !DIExpression(), !939)
    #dbg_value(i64 15, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  store i64 1912638976, ptr addrspace(271) %40, align 8, !dbg !1004
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 328, !dbg !959
  store i64 2382401536, ptr addrspace(271) %41, align 8, !dbg !1005
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 336, !dbg !1006
    #dbg_value(ptr addrspace(271) %42, !933, !DIExpression(), !939)
    #dbg_value(i64 16, !934, !DIExpression(), !939)
    #dbg_value(i64 16, !935, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !939)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !1007
    #dbg_value(ptr addrspace(271) %43, !933, !DIExpression(), !939)
    #dbg_value(ptr addrspace(271) %43, !936, !DIExpression(), !939)
  store i64 2594073385365438480, ptr addrspace(271) %43, align 8, !dbg !1008
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 72, !dbg !1009
  store i64 85, ptr addrspace(271) %44, align 8, !dbg !1010
  store i64 1152921504606846978, ptr addrspace(271) %42, align 8, !dbg !1011
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 344, !dbg !1012
  store i64 14, ptr addrspace(271) %45, align 8, !dbg !1013
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 352, !dbg !1014
    #dbg_value(ptr addrspace(271) %46, !933, !DIExpression(), !939)
  store i64 4575657223564329088, ptr addrspace(271) %46, align 8, !dbg !1015
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 360, !dbg !1016
  store i64 1, ptr addrspace(271) %47, align 8, !dbg !1017
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 368, !dbg !1018
    #dbg_value(ptr addrspace(271) %48, !933, !DIExpression(), !939)
  store i64 5117051104, ptr addrspace(271) %48, align 8, !dbg !1019
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 376, !dbg !1020
  store i64 78, ptr addrspace(271) %49, align 8, !dbg !1021
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 384, !dbg !1022
    #dbg_value(ptr addrspace(271) %50, !933, !DIExpression(), !939)
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1023
  tail call void @Dma_EndDirect(ptr noundef %51) #8, !dbg !1024
  ret void, !dbg !1025
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGfx_SetEnv() local_unnamed_addr #0 !dbg !1026 {
  %1 = alloca [88 x i32], align 16, !DIAssignID !1032
    #dbg_assign(i1 poison, !1028, !DIExpression(), !1032, ptr %1, !DIExpression(), !1033)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #9, !dbg !1034
  store i32 268435477, ptr %1, align 16, !dbg !1035, !DIAssignID !1036
    #dbg_assign(i32 268435477, !1028, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1036, ptr %1, !DIExpression(), !1033)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1037
  store i32 0, ptr %2, align 4, !dbg !1035, !DIAssignID !1038
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1038, ptr %2, !DIExpression(), !1033)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1037
  store i32 268435456, ptr %3, align 8, !dbg !1035, !DIAssignID !1039
    #dbg_assign(i32 268435456, !1028, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1039, ptr %3, !DIExpression(), !1033)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1037
  store i32 1342177301, ptr %4, align 4, !dbg !1035, !DIAssignID !1040
    #dbg_assign(i32 1342177301, !1028, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1040, ptr %4, !DIExpression(), !1033)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1037
  store i32 32788, ptr %5, align 16, !dbg !1035, !DIAssignID !1041
    #dbg_assign(i32 32788, !1028, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1041, ptr %5, !DIExpression(), !1033)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1037
  store i32 268435456, ptr %6, align 4, !dbg !1035, !DIAssignID !1042
    #dbg_assign(i32 268435456, !1028, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1042, ptr %6, !DIExpression(), !1033)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1037
  store i32 14, ptr %7, align 8, !dbg !1035, !DIAssignID !1043
    #dbg_assign(i32 14, !1028, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1043, ptr %7, !DIExpression(), !1033)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1037
  store i32 0, ptr %8, align 4, !dbg !1035, !DIAssignID !1044
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1044, ptr %8, !DIExpression(), !1033)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1037
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !1045
  %11 = and i32 %10, 1, !dbg !1046
  %12 = icmp eq i32 %11, 0, !dbg !1047
  %13 = select i1 %12, i32 524400, i32 524288, !dbg !1048
  store i32 %13, ptr %9, align 16, !dbg !1035, !DIAssignID !1049
    #dbg_assign(i32 %13, !1028, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1049, ptr %9, !DIExpression(), !1033)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1037
  store i32 0, ptr %14, align 4, !dbg !1035, !DIAssignID !1050
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1050, ptr %14, !DIExpression(), !1033)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1037
  store i32 76, ptr %15, align 8, !dbg !1035, !DIAssignID !1051
    #dbg_assign(i32 76, !1028, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1051, ptr %15, !DIExpression(), !1033)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !1037
  store i32 0, ptr %16, align 4, !dbg !1035, !DIAssignID !1052
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1052, ptr %16, !DIExpression(), !1033)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1037
  store i32 %13, ptr %17, align 16, !dbg !1035, !DIAssignID !1053
    #dbg_assign(i32 %13, !1028, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1053, ptr %17, !DIExpression(), !1033)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1037
  store i32 0, ptr %18, align 4, !dbg !1035, !DIAssignID !1054
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1054, ptr %18, !DIExpression(), !1033)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1037
  store i32 77, ptr %19, align 8, !dbg !1035, !DIAssignID !1055
    #dbg_assign(i32 77, !1028, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1055, ptr %19, !DIExpression(), !1033)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !1037
  store i32 0, ptr %20, align 4, !dbg !1035, !DIAssignID !1056
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1056, ptr %20, !DIExpression(), !1033)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !1037
  store i32 822083808, ptr %21, align 16, !dbg !1035, !DIAssignID !1057
    #dbg_assign(i32 822083808, !1028, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !1057, ptr %21, !DIExpression(), !1033)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !1037
  store i32 1, ptr %22, align 4, !dbg !1035, !DIAssignID !1058
    #dbg_assign(i32 1, !1028, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !1058, ptr %22, !DIExpression(), !1033)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !1037
  store i32 78, ptr %23, align 8, !dbg !1035, !DIAssignID !1059
    #dbg_assign(i32 78, !1028, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !1059, ptr %23, !DIExpression(), !1033)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !1037
  store i32 0, ptr %24, align 4, !dbg !1035, !DIAssignID !1060
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !1060, ptr %24, !DIExpression(), !1033)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !1037
  store i32 822083808, ptr %25, align 16, !dbg !1035, !DIAssignID !1061
    #dbg_assign(i32 822083808, !1028, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1061, ptr %25, !DIExpression(), !1033)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !1037
  store i32 1, ptr %26, align 4, !dbg !1035, !DIAssignID !1062
    #dbg_assign(i32 1, !1028, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1062, ptr %26, !DIExpression(), !1033)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !1037
  store i32 79, ptr %27, align 8, !dbg !1035, !DIAssignID !1063
    #dbg_assign(i32 79, !1028, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !1063, ptr %27, !DIExpression(), !1033)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !1037
  store i32 0, ptr %28, align 4, !dbg !1035, !DIAssignID !1064
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !1064, ptr %28, !DIExpression(), !1033)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !1037
  store i32 28672, ptr %29, align 16, !dbg !1035, !DIAssignID !1065
    #dbg_assign(i32 28672, !1028, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !1065, ptr %29, !DIExpression(), !1033)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !1037
  store i32 29184, ptr %30, align 4, !dbg !1035, !DIAssignID !1066
    #dbg_assign(i32 29184, !1028, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !1066, ptr %30, !DIExpression(), !1033)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !1037
  store i32 24, ptr %31, align 8, !dbg !1035, !DIAssignID !1067
    #dbg_assign(i32 24, !1028, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !1067, ptr %31, !DIExpression(), !1033)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !1037
  store i32 0, ptr %32, align 4, !dbg !1035, !DIAssignID !1068
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !1068, ptr %32, !DIExpression(), !1033)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !1037
  store i32 28672, ptr %33, align 16, !dbg !1035, !DIAssignID !1069
    #dbg_assign(i32 28672, !1028, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1069, ptr %33, !DIExpression(), !1033)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !1037
  store i32 29184, ptr %34, align 4, !dbg !1035, !DIAssignID !1070
    #dbg_assign(i32 29184, !1028, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !1070, ptr %34, !DIExpression(), !1033)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !1037
  store i32 25, ptr %35, align 8, !dbg !1035, !DIAssignID !1071
    #dbg_assign(i32 25, !1028, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !1071, ptr %35, !DIExpression(), !1033)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !1037
  store i32 0, ptr %36, align 4, !dbg !1035, !DIAssignID !1072
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !1072, ptr %36, !DIExpression(), !1033)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !1037
  store i32 33488896, ptr %37, align 16, !dbg !1035, !DIAssignID !1073
    #dbg_assign(i32 33488896, !1028, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !1073, ptr %37, !DIExpression(), !1033)
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !1037
  store i32 29294592, ptr %38, align 4, !dbg !1035, !DIAssignID !1074
    #dbg_assign(i32 29294592, !1028, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !1074, ptr %38, !DIExpression(), !1033)
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !1037
  store i32 64, ptr %39, align 8, !dbg !1035, !DIAssignID !1075
    #dbg_assign(i32 64, !1028, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !1075, ptr %39, !DIExpression(), !1033)
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !1037
  store i32 0, ptr %40, align 4, !dbg !1035, !DIAssignID !1076
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !1076, ptr %40, !DIExpression(), !1033)
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !1037
  store i32 33488896, ptr %41, align 16, !dbg !1035, !DIAssignID !1077
    #dbg_assign(i32 33488896, !1028, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !1077, ptr %41, !DIExpression(), !1033)
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !1037
  store i32 29294592, ptr %42, align 4, !dbg !1035, !DIAssignID !1078
    #dbg_assign(i32 29294592, !1028, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !1078, ptr %42, !DIExpression(), !1033)
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !1037
  store i32 65, ptr %43, align 8, !dbg !1035, !DIAssignID !1079
    #dbg_assign(i32 65, !1028, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !1079, ptr %43, !DIExpression(), !1033)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !1037
  store i32 0, ptr %44, align 4, !dbg !1035, !DIAssignID !1080
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !1080, ptr %44, !DIExpression(), !1033)
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !1037
  store i32 68, ptr %45, align 16, !dbg !1035, !DIAssignID !1081
    #dbg_assign(i32 68, !1028, !DIExpression(DW_OP_LLVM_fragment, 1280, 32), !1081, ptr %45, !DIExpression(), !1033)
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !1037
  store i32 0, ptr %46, align 4, !dbg !1035, !DIAssignID !1082
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1312, 32), !1082, ptr %46, !DIExpression(), !1033)
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !1037
  store i32 66, ptr %47, align 8, !dbg !1035, !DIAssignID !1083
    #dbg_assign(i32 66, !1028, !DIExpression(DW_OP_LLVM_fragment, 1344, 32), !1083, ptr %47, !DIExpression(), !1033)
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !1037
  store i32 0, ptr %48, align 4, !dbg !1035, !DIAssignID !1084
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1376, 32), !1084, ptr %48, !DIExpression(), !1033)
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !1037
  store i32 68, ptr %49, align 16, !dbg !1035, !DIAssignID !1085
    #dbg_assign(i32 68, !1028, !DIExpression(DW_OP_LLVM_fragment, 1408, 32), !1085, ptr %49, !DIExpression(), !1033)
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !1037
  store i32 0, ptr %50, align 4, !dbg !1035, !DIAssignID !1086
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1440, 32), !1086, ptr %50, !DIExpression(), !1033)
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !1037
  store i32 67, ptr %51, align 8, !dbg !1035, !DIAssignID !1087
    #dbg_assign(i32 67, !1028, !DIExpression(DW_OP_LLVM_fragment, 1472, 32), !1087, ptr %51, !DIExpression(), !1033)
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 188, !dbg !1037
  store i32 0, ptr %52, align 4, !dbg !1035, !DIAssignID !1088
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1504, 32), !1088, ptr %52, !DIExpression(), !1033)
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !1037
  store i32 196608, ptr %53, align 16, !dbg !1035, !DIAssignID !1089
    #dbg_assign(i32 196608, !1028, !DIExpression(DW_OP_LLVM_fragment, 1536, 32), !1089, ptr %53, !DIExpression(), !1033)
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 196, !dbg !1037
  store i32 0, ptr %54, align 4, !dbg !1035, !DIAssignID !1090
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1568, 32), !1090, ptr %54, !DIExpression(), !1033)
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !1037
  store i32 71, ptr %55, align 8, !dbg !1035, !DIAssignID !1091
    #dbg_assign(i32 71, !1028, !DIExpression(DW_OP_LLVM_fragment, 1600, 32), !1091, ptr %55, !DIExpression(), !1033)
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 204, !dbg !1037
  store i32 0, ptr %56, align 4, !dbg !1035, !DIAssignID !1092
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1632, 32), !1092, ptr %56, !DIExpression(), !1033)
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 208, !dbg !1037
  store i32 196608, ptr %57, align 16, !dbg !1035, !DIAssignID !1093
    #dbg_assign(i32 196608, !1028, !DIExpression(DW_OP_LLVM_fragment, 1664, 32), !1093, ptr %57, !DIExpression(), !1033)
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 212, !dbg !1037
  store i32 0, ptr %58, align 4, !dbg !1035, !DIAssignID !1094
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1696, 32), !1094, ptr %58, !DIExpression(), !1033)
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 216, !dbg !1037
  store i32 72, ptr %59, align 8, !dbg !1035, !DIAssignID !1095
    #dbg_assign(i32 72, !1028, !DIExpression(DW_OP_LLVM_fragment, 1728, 32), !1095, ptr %59, !DIExpression(), !1033)
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 220, !dbg !1037
  store i32 0, ptr %60, align 4, !dbg !1035, !DIAssignID !1096
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1760, 32), !1096, ptr %60, !DIExpression(), !1033)
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 224, !dbg !1037
  store i32 96, ptr %61, align 16, !dbg !1035, !DIAssignID !1097
    #dbg_assign(i32 96, !1028, !DIExpression(DW_OP_LLVM_fragment, 1792, 32), !1097, ptr %61, !DIExpression(), !1033)
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 228, !dbg !1037
  store i32 0, ptr %62, align 4, !dbg !1035, !DIAssignID !1098
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1824, 32), !1098, ptr %62, !DIExpression(), !1033)
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 232, !dbg !1037
  store i32 20, ptr %63, align 8, !dbg !1035, !DIAssignID !1099
    #dbg_assign(i32 20, !1028, !DIExpression(DW_OP_LLVM_fragment, 1856, 32), !1099, ptr %63, !DIExpression(), !1033)
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 236, !dbg !1037
  store i32 0, ptr %64, align 4, !dbg !1035, !DIAssignID !1100
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1888, 32), !1100, ptr %64, !DIExpression(), !1033)
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 240, !dbg !1037
  store i32 96, ptr %65, align 16, !dbg !1035, !DIAssignID !1101
    #dbg_assign(i32 96, !1028, !DIExpression(DW_OP_LLVM_fragment, 1920, 32), !1101, ptr %65, !DIExpression(), !1033)
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 244, !dbg !1037
  store i32 0, ptr %66, align 4, !dbg !1035, !DIAssignID !1102
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 1952, 32), !1102, ptr %66, !DIExpression(), !1033)
  %67 = getelementptr inbounds nuw i8, ptr %1, i64 248, !dbg !1037
  store i32 21, ptr %67, align 8, !dbg !1035, !DIAssignID !1103
    #dbg_assign(i32 21, !1028, !DIExpression(DW_OP_LLVM_fragment, 1984, 32), !1103, ptr %67, !DIExpression(), !1033)
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 252, !dbg !1037
  store i32 0, ptr %68, align 4, !dbg !1035, !DIAssignID !1104
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2016, 32), !1104, ptr %68, !DIExpression(), !1033)
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 256, !dbg !1037
  store i32 0, ptr %69, align 16, !dbg !1035, !DIAssignID !1105
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2048, 32), !1105, ptr %69, !DIExpression(), !1033)
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 260, !dbg !1037
  store i32 0, ptr %70, align 4, !dbg !1035, !DIAssignID !1106
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2080, 32), !1106, ptr %70, !DIExpression(), !1033)
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 264, !dbg !1037
  store i32 74, ptr %71, align 8, !dbg !1035, !DIAssignID !1107
    #dbg_assign(i32 74, !1028, !DIExpression(DW_OP_LLVM_fragment, 2112, 32), !1107, ptr %71, !DIExpression(), !1033)
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 268, !dbg !1037
  store i32 0, ptr %72, align 4, !dbg !1035, !DIAssignID !1108
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2144, 32), !1108, ptr %72, !DIExpression(), !1033)
  %73 = getelementptr inbounds nuw i8, ptr %1, i64 272, !dbg !1037
  store i32 0, ptr %73, align 16, !dbg !1035, !DIAssignID !1109
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2176, 32), !1109, ptr %73, !DIExpression(), !1033)
  %74 = getelementptr inbounds nuw i8, ptr %1, i64 276, !dbg !1037
  store i32 0, ptr %74, align 4, !dbg !1035, !DIAssignID !1110
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2208, 32), !1110, ptr %74, !DIExpression(), !1033)
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 280, !dbg !1037
  store i32 75, ptr %75, align 8, !dbg !1035, !DIAssignID !1111
    #dbg_assign(i32 75, !1028, !DIExpression(DW_OP_LLVM_fragment, 2240, 32), !1111, ptr %75, !DIExpression(), !1033)
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 284, !dbg !1037
  store i32 0, ptr %76, align 4, !dbg !1035, !DIAssignID !1112
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2272, 32), !1112, ptr %76, !DIExpression(), !1033)
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !1037
  store i32 0, ptr %77, align 16, !dbg !1035, !DIAssignID !1113
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2304, 32), !1113, ptr %77, !DIExpression(), !1033)
  %78 = getelementptr inbounds nuw i8, ptr %1, i64 292, !dbg !1037
  store i32 0, ptr %78, align 4, !dbg !1035, !DIAssignID !1114
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2336, 32), !1114, ptr %78, !DIExpression(), !1033)
  %79 = getelementptr inbounds nuw i8, ptr %1, i64 296, !dbg !1037
  store i32 8, ptr %79, align 8, !dbg !1035, !DIAssignID !1115
    #dbg_assign(i32 8, !1028, !DIExpression(DW_OP_LLVM_fragment, 2368, 32), !1115, ptr %79, !DIExpression(), !1033)
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 300, !dbg !1037
  store i32 0, ptr %80, align 4, !dbg !1035, !DIAssignID !1116
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2400, 32), !1116, ptr %80, !DIExpression(), !1033)
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 304, !dbg !1037
  store i32 0, ptr %81, align 16, !dbg !1035, !DIAssignID !1117
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2432, 32), !1117, ptr %81, !DIExpression(), !1033)
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 308, !dbg !1037
  store i32 0, ptr %82, align 4, !dbg !1035, !DIAssignID !1118
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2464, 32), !1118, ptr %82, !DIExpression(), !1033)
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 312, !dbg !1037
  store i32 9, ptr %83, align 8, !dbg !1035, !DIAssignID !1119
    #dbg_assign(i32 9, !1028, !DIExpression(DW_OP_LLVM_fragment, 2496, 32), !1119, ptr %83, !DIExpression(), !1033)
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 316, !dbg !1037
  store i32 0, ptr %84, align 4, !dbg !1035, !DIAssignID !1120
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2528, 32), !1120, ptr %84, !DIExpression(), !1033)
  %85 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !1037
  store i32 1, ptr %85, align 16, !dbg !1035, !DIAssignID !1121
    #dbg_assign(i32 1, !1028, !DIExpression(DW_OP_LLVM_fragment, 2560, 32), !1121, ptr %85, !DIExpression(), !1033)
  %86 = getelementptr inbounds nuw i8, ptr %1, i64 324, !dbg !1037
  store i32 0, ptr %86, align 4, !dbg !1035, !DIAssignID !1122
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2592, 32), !1122, ptr %86, !DIExpression(), !1033)
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 328, !dbg !1037
  store i32 70, ptr %87, align 8, !dbg !1035, !DIAssignID !1123
    #dbg_assign(i32 70, !1028, !DIExpression(DW_OP_LLVM_fragment, 2624, 32), !1123, ptr %87, !DIExpression(), !1033)
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 332, !dbg !1037
  store i32 0, ptr %88, align 4, !dbg !1035, !DIAssignID !1124
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2656, 32), !1124, ptr %88, !DIExpression(), !1033)
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 336, !dbg !1037
  store i32 1, ptr %89, align 16, !dbg !1035, !DIAssignID !1125
    #dbg_assign(i32 1, !1028, !DIExpression(DW_OP_LLVM_fragment, 2688, 32), !1125, ptr %89, !DIExpression(), !1033)
  %90 = getelementptr inbounds nuw i8, ptr %1, i64 340, !dbg !1037
  store i32 0, ptr %90, align 4, !dbg !1035, !DIAssignID !1126
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2720, 32), !1126, ptr %90, !DIExpression(), !1033)
  %91 = getelementptr inbounds nuw i8, ptr %1, i64 344, !dbg !1037
  store i32 26, ptr %91, align 8, !dbg !1035, !DIAssignID !1127
    #dbg_assign(i32 26, !1028, !DIExpression(DW_OP_LLVM_fragment, 2752, 32), !1127, ptr %91, !DIExpression(), !1033)
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 348, !dbg !1037
  store i32 0, ptr %92, align 4, !dbg !1035, !DIAssignID !1128
    #dbg_assign(i32 0, !1028, !DIExpression(DW_OP_LLVM_fragment, 2784, 32), !1128, ptr %92, !DIExpression(), !1033)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 352) #8, !dbg !1129
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #9, !dbg !1130
  ret void, !dbg !1131
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudSprite_DrawAt(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i8 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !1132 {
  %6 = alloca [4 x [4 x float]], align 16, !DIAssignID !1155
    #dbg_assign(i1 poison, !1141, !DIExpression(), !1155, ptr %6, !DIExpression(), !1156)
    #dbg_value(ptr %0, !1136, !DIExpression(), !1156)
    #dbg_value(ptr %1, !1137, !DIExpression(), !1156)
    #dbg_value(i8 %2, !1138, !DIExpression(), !1156)
    #dbg_value(i32 %3, !1139, !DIExpression(), !1156)
    #dbg_value(i32 %4, !1140, !DIExpression(), !1156)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !1157
    #dbg_value(ptr addrspace(271) null, !1146, !DIExpression(), !1156)
    #dbg_value(ptr addrspace(271) null, !1147, !DIExpression(), !1156)
  %7 = icmp eq i8 %2, 0, !dbg !1158
    #dbg_value(i1 %7, !1150, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1156)
  %8 = load i32, ptr %0, align 4, !dbg !1159
  %9 = and i32 %8, 1, !dbg !1161
  %10 = icmp eq i32 %9, 0, !dbg !1162
  br i1 %10, label %11, label %209, !dbg !1163

11:                                               ; preds = %5
  %12 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 64) #8, !dbg !1164
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1165
  %14 = load i16, ptr %13, align 4, !dbg !1165
  %15 = icmp sgt i16 %14, -1, !dbg !1167
  br i1 %15, label %16, label %29, !dbg !1168

16:                                               ; preds = %11
  %17 = zext nneg i16 %14 to i32, !dbg !1169
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !1170
  %19 = load i16, ptr %18, align 2, !dbg !1170
  %20 = zext i16 %19 to i32, !dbg !1172
  call void @HudRes_UploadTex(ptr noundef %1, i32 noundef %17, i32 noundef %20, i32 noundef %3, i32 noundef %4) #10, !dbg !1173
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1174
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !1174
  %23 = load i16, ptr %13, align 4, !dbg !1175
  %24 = sext i16 %23 to i32, !dbg !1176
  %25 = getelementptr %struct.HudCTex, ptr addrspace(271) %22, i32 %24, !dbg !1176
    #dbg_value(ptr addrspace(271) %25, !1146, !DIExpression(), !1156)
  %26 = load i16, ptr %18, align 2, !dbg !1177
  %27 = zext i16 %26 to i32, !dbg !1178
  %28 = getelementptr %struct.HudCTex, ptr addrspace(271) %25, i32 %27, !dbg !1179
    #dbg_value(ptr addrspace(271) %28, !1147, !DIExpression(), !1156)
  br label %29, !dbg !1180

29:                                               ; preds = %16, %11
  %30 = phi ptr addrspace(271) [ %25, %16 ], [ null, %11 ], !dbg !1156
  %31 = phi ptr addrspace(271) [ %28, %16 ], [ null, %11 ], !dbg !1156
    #dbg_value(ptr addrspace(271) %31, !1147, !DIExpression(), !1156)
    #dbg_value(ptr addrspace(271) %30, !1146, !DIExpression(), !1156)
  %32 = call ptr @Dma_BeginDirect() #8, !dbg !1181
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !1182
    #dbg_value(ptr addrspace(271) %33, !1148, !DIExpression(), !1156)
    #dbg_value(ptr addrspace(271) %33, !1149, !DIExpression(), !1156)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !1183
    #dbg_value(ptr addrspace(271) %34, !1148, !DIExpression(), !1156)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1184
  %36 = load i16, ptr %35, align 4, !dbg !1185
  %37 = sitofp i16 %36 to float, !dbg !1186
  store float %37, ptr %6, align 16, !dbg !1187, !DIAssignID !1188
    #dbg_assign(float %37, !1141, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1188, ptr %6, !DIExpression(), !1156)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1189
  %39 = load i16, ptr %38, align 4, !dbg !1190
  %40 = sitofp i16 %39 to float, !dbg !1191
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1192
  store float %40, ptr %41, align 4, !dbg !1193, !DIAssignID !1194
    #dbg_assign(float %40, !1141, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1194, ptr %41, !DIExpression(), !1156)
  %42 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1195
  store float 1.000000e+00, ptr %42, align 4, !dbg !1196, !DIAssignID !1197
    #dbg_assign(float 1.000000e+00, !1141, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1197, ptr %42, !DIExpression(), !1156)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !1198
  %44 = load i16, ptr %43, align 2, !dbg !1199
  %45 = sitofp i16 %44 to float, !dbg !1200
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !1201
  store float %45, ptr %46, align 16, !dbg !1202, !DIAssignID !1203
    #dbg_assign(float %45, !1141, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1203, ptr %46, !DIExpression(), !1156)
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !1204
  store float %40, ptr %47, align 4, !dbg !1205, !DIAssignID !1206
    #dbg_assign(float %40, !1141, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1206, ptr %47, !DIExpression(), !1156)
  %48 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !1207
  store float 1.000000e+00, ptr %48, align 4, !dbg !1208, !DIAssignID !1209
    #dbg_assign(float 1.000000e+00, !1141, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1209, ptr %48, !DIExpression(), !1156)
  %49 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !1210
  store float %37, ptr %49, align 16, !dbg !1211, !DIAssignID !1212
    #dbg_assign(float %37, !1141, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1212, ptr %49, !DIExpression(), !1156)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !1213
  %51 = load i16, ptr %50, align 2, !dbg !1214
  %52 = sitofp i16 %51 to float, !dbg !1215
  %53 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !1216
  store float %52, ptr %53, align 4, !dbg !1217, !DIAssignID !1218
    #dbg_assign(float %52, !1141, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1218, ptr %53, !DIExpression(), !1156)
  %54 = getelementptr inbounds nuw i8, ptr %6, i64 44, !dbg !1219
  store float 1.000000e+00, ptr %54, align 4, !dbg !1220, !DIAssignID !1221
    #dbg_assign(float 1.000000e+00, !1141, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1221, ptr %54, !DIExpression(), !1156)
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !1222
  store float %45, ptr %55, align 16, !dbg !1223, !DIAssignID !1224
    #dbg_assign(float %45, !1141, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1224, ptr %55, !DIExpression(), !1156)
  %56 = getelementptr inbounds nuw i8, ptr %6, i64 52, !dbg !1225
  store float %52, ptr %56, align 4, !dbg !1226, !DIAssignID !1227
    #dbg_assign(float %52, !1141, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1227, ptr %56, !DIExpression(), !1156)
  %57 = getelementptr inbounds nuw i8, ptr %6, i64 60, !dbg !1228
  store float 1.000000e+00, ptr %57, align 4, !dbg !1229, !DIAssignID !1230
    #dbg_assign(float 1.000000e+00, !1141, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1230, ptr %57, !DIExpression(), !1156)
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %6) #8, !dbg !1231
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %46, ptr noundef nonnull %46) #8, !dbg !1232
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %49, ptr noundef nonnull %49) #8, !dbg !1233
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %55, ptr noundef nonnull %55) #8, !dbg !1234
  %58 = load float, ptr %41, align 4, !dbg !1235
  %59 = fptosi float %58 to i32, !dbg !1235
  %60 = call i32 @Sprite_ConvY(i32 noundef %59) #8, !dbg !1236
  %61 = sitofp i32 %60 to float, !dbg !1237
  store float %61, ptr %41, align 4, !dbg !1238, !DIAssignID !1239
    #dbg_assign(float %61, !1141, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1239, ptr %41, !DIExpression(), !1156)
  %62 = load float, ptr %47, align 4, !dbg !1240
  %63 = fptosi float %62 to i32, !dbg !1240
  %64 = call i32 @Sprite_ConvY(i32 noundef %63) #8, !dbg !1241
  %65 = sitofp i32 %64 to float, !dbg !1242
  store float %65, ptr %47, align 4, !dbg !1243, !DIAssignID !1244
    #dbg_assign(float %65, !1141, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1244, ptr %47, !DIExpression(), !1156)
  %66 = load float, ptr %53, align 4, !dbg !1245
  %67 = fptosi float %66 to i32, !dbg !1245
  %68 = call i32 @Sprite_ConvY(i32 noundef %67) #8, !dbg !1246
  %69 = sitofp i32 %68 to float, !dbg !1247
  store float %69, ptr %53, align 4, !dbg !1248, !DIAssignID !1249
    #dbg_assign(float %69, !1141, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1249, ptr %53, !DIExpression(), !1156)
  %70 = load float, ptr %56, align 4, !dbg !1250
  %71 = fptosi float %70 to i32, !dbg !1250
  %72 = call i32 @Sprite_ConvY(i32 noundef %71) #8, !dbg !1251
  %73 = sitofp i32 %72 to float, !dbg !1252
  store float %73, ptr %56, align 4, !dbg !1253, !DIAssignID !1254
    #dbg_assign(float %73, !1141, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1254, ptr %56, !DIExpression(), !1156)
  %74 = load i32, ptr %0, align 4, !dbg !1255
  %75 = and i32 %74, 2, !dbg !1257
  %76 = icmp eq i32 %75, 0, !dbg !1258
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !1259
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1259
  %79 = select i1 %76, ptr %78, ptr %77, !dbg !1259
  %80 = select i1 %76, ptr %77, ptr %78, !dbg !1259
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !1260
  %82 = load i16, ptr %81, align 2, !dbg !1260
  %83 = sext i16 %82 to i32, !dbg !1260
  %84 = load i16, ptr %80, align 2, !dbg !1260
  %85 = sext i16 %84 to i32, !dbg !1260
  %86 = load i16, ptr %79, align 2, !dbg !1260
  %87 = sext i16 %86 to i32, !dbg !1260
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1260
  %89 = load i16, ptr %88, align 4, !dbg !1260
  %90 = sext i16 %89 to i32, !dbg !1260
    #dbg_value(i32 %83, !1142, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1156)
    #dbg_value(i32 %85, !1142, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1156)
    #dbg_value(i32 %83, !1142, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1156)
    #dbg_value(i32 %87, !1142, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1156)
    #dbg_value(i32 %87, !1142, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1156)
    #dbg_value(i32 %90, !1142, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1156)
    #dbg_value(i32 %85, !1142, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1156)
    #dbg_value(i32 %90, !1142, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1156)
  %91 = load i16, ptr %13, align 4, !dbg !1261
  %92 = icmp sgt i16 %91, -1, !dbg !1262
  br i1 %92, label %93, label %118, !dbg !1263

93:                                               ; preds = %29
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !1264
  %95 = load i32, ptr addrspace(271) %94, align 8, !dbg !1264
  %96 = add nsw i32 %95, %3, !dbg !1265
    #dbg_value(i32 %96, !1151, !DIExpression(), !1266)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 36, !dbg !1267
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1267
  %99 = add nsw i32 %98, %4, !dbg !1268
  %100 = zext i32 %99 to i64, !dbg !1269
  %101 = shl i64 %100, 37, !dbg !1270
    #dbg_value(i64 %101, !1154, !DIExpression(), !1266)
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1271
  %103 = load i32, ptr %102, align 4, !dbg !1271
  %104 = zext i32 %103 to i64, !dbg !1271
  store i64 %104, ptr addrspace(271) %34, align 8, !dbg !1272
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 48, !dbg !1273
  %106 = load i64, ptr addrspace(271) %105, align 8, !dbg !1273
  %107 = sext i32 %96 to i64, !dbg !1274
  %108 = or i64 %106, %107, !dbg !1275
  %109 = or i64 %108, %101, !dbg !1275
  %110 = or i64 %109, 17179869184, !dbg !1275
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !1276
  store i64 %110, ptr addrspace(271) %111, align 8, !dbg !1277
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !1278
    #dbg_value(ptr addrspace(271) %112, !1148, !DIExpression(), !1156)
  %113 = load i64, ptr addrspace(271) %105, align 8, !dbg !1279
  %114 = or i64 %113, %107, !dbg !1280
  %115 = or i64 %114, %101, !dbg !1280
  %116 = or i64 %115, 17179869184, !dbg !1280
  store i64 %116, ptr addrspace(271) %112, align 8, !dbg !1281
  %117 = select i1 %7, i64 340, i64 852, !dbg !1282
    #dbg_value(ptr addrspace(271) %128, !1148, !DIExpression(), !1156)
  br label %123, !dbg !1283

118:                                              ; preds = %29
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1284
  %120 = load i32, ptr %119, align 4, !dbg !1284
  %121 = zext i32 %120 to i64, !dbg !1284
  store i64 %121, ptr addrspace(271) %34, align 8, !dbg !1286
  %122 = select i1 %7, i64 68, i64 580, !dbg !1287
    #dbg_value(ptr addrspace(271) %128, !1148, !DIExpression(), !1156)
  br label %123

123:                                              ; preds = %118, %93
  %124 = phi i32 [ 24, %118 ], [ 40, %93 ]
  %125 = phi i64 [ %122, %118 ], [ %117, %93 ]
  %126 = phi i32 [ 32, %118 ], [ 48, %93 ]
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 %124, !dbg !1288
  store i64 %125, ptr addrspace(271) %127, align 8, !dbg !1288
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 %126, !dbg !1288
    #dbg_value(ptr addrspace(271) %128, !1148, !DIExpression(), !1156)
  %129 = shl nsw i32 %87, 4, !dbg !1289
  %130 = or disjoint i32 %129, 8, !dbg !1290
  %131 = sext i32 %130 to i64, !dbg !1291
  %132 = shl nsw i32 %90, 4, !dbg !1292
  %133 = or disjoint i32 %132, 8, !dbg !1293
  %134 = sext i32 %133 to i64, !dbg !1294
  %135 = shl nsw i64 %134, 16, !dbg !1295
  %136 = or i64 %135, %131, !dbg !1296
  store i64 %136, ptr addrspace(271) %128, align 8, !dbg !1297
  %137 = load float, ptr %6, align 16, !dbg !1298
  %138 = fptosi float %137 to i32, !dbg !1299
  %139 = shl i32 %138, 4, !dbg !1300
  %140 = add nsw i32 %139, 28672, !dbg !1301
  %141 = sext i32 %140 to i64, !dbg !1302
  %142 = load float, ptr %41, align 4, !dbg !1303
  %143 = fptosi float %142 to i32, !dbg !1304
  %144 = shl i32 %143, 4, !dbg !1305
  %145 = add nsw i32 %144, 29184, !dbg !1306
  %146 = sext i32 %145 to i64, !dbg !1307
  %147 = shl nsw i64 %146, 16, !dbg !1308
  %148 = or i64 %147, %141, !dbg !1309
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 8, !dbg !1310
  store i64 %148, ptr addrspace(271) %149, align 8, !dbg !1311
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !1312
    #dbg_value(ptr addrspace(271) %150, !1148, !DIExpression(), !1156)
  %151 = shl nsw i32 %85, 4, !dbg !1313
  %152 = or disjoint i32 %151, 8, !dbg !1314
  %153 = sext i32 %152 to i64, !dbg !1315
  %154 = or i64 %135, %153, !dbg !1316
  store i64 %154, ptr addrspace(271) %150, align 8, !dbg !1317
  %155 = load float, ptr %46, align 16, !dbg !1318
  %156 = fptosi float %155 to i32, !dbg !1319
  %157 = shl i32 %156, 4, !dbg !1320
  %158 = add nsw i32 %157, 28672, !dbg !1321
  %159 = sext i32 %158 to i64, !dbg !1322
  %160 = load float, ptr %47, align 4, !dbg !1323
  %161 = fptosi float %160 to i32, !dbg !1324
  %162 = shl i32 %161, 4, !dbg !1325
  %163 = add nsw i32 %162, 29184, !dbg !1326
  %164 = sext i32 %163 to i64, !dbg !1327
  %165 = shl nsw i64 %164, 16, !dbg !1328
  %166 = or i64 %165, %159, !dbg !1329
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 24, !dbg !1330
  store i64 %166, ptr addrspace(271) %167, align 8, !dbg !1331
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 32, !dbg !1332
    #dbg_value(ptr addrspace(271) %168, !1148, !DIExpression(), !1156)
  %169 = shl nsw i32 %83, 4, !dbg !1333
  %170 = or disjoint i32 %169, 8, !dbg !1334
  %171 = sext i32 %170 to i64, !dbg !1335
  %172 = shl nsw i64 %171, 16, !dbg !1336
  %173 = or i64 %172, %131, !dbg !1337
  store i64 %173, ptr addrspace(271) %168, align 8, !dbg !1338
  %174 = load float, ptr %49, align 16, !dbg !1339
  %175 = fptosi float %174 to i32, !dbg !1340
  %176 = shl i32 %175, 4, !dbg !1341
  %177 = add nsw i32 %176, 28672, !dbg !1342
  %178 = sext i32 %177 to i64, !dbg !1343
  %179 = load float, ptr %53, align 4, !dbg !1344
  %180 = fptosi float %179 to i32, !dbg !1345
  %181 = shl i32 %180, 4, !dbg !1346
  %182 = add nsw i32 %181, 29184, !dbg !1347
  %183 = sext i32 %182 to i64, !dbg !1348
  %184 = shl nsw i64 %183, 16, !dbg !1349
  %185 = or i64 %184, %178, !dbg !1350
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 40, !dbg !1351
  store i64 %185, ptr addrspace(271) %186, align 8, !dbg !1352
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 48, !dbg !1353
    #dbg_value(ptr addrspace(271) %187, !1148, !DIExpression(), !1156)
  %188 = or i64 %172, %153, !dbg !1354
  store i64 %188, ptr addrspace(271) %187, align 8, !dbg !1355
  %189 = load float, ptr %55, align 16, !dbg !1356
  %190 = fptosi float %189 to i32, !dbg !1357
  %191 = shl i32 %190, 4, !dbg !1358
  %192 = add nsw i32 %191, 28672, !dbg !1359
  %193 = sext i32 %192 to i64, !dbg !1360
  %194 = load float, ptr %56, align 4, !dbg !1361
  %195 = fptosi float %194 to i32, !dbg !1362
  %196 = shl i32 %195, 4, !dbg !1363
  %197 = add nsw i32 %196, 29184, !dbg !1364
  %198 = sext i32 %197 to i64, !dbg !1365
  %199 = shl nsw i64 %198, 16, !dbg !1366
  %200 = or i64 %199, %193, !dbg !1367
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 56, !dbg !1368
  store i64 %200, ptr addrspace(271) %201, align 8, !dbg !1369
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 64, !dbg !1370
    #dbg_value(ptr addrspace(271) %202, !1148, !DIExpression(), !1156)
  %203 = load i16, ptr %13, align 4, !dbg !1371
  %204 = icmp sgt i16 %203, -1, !dbg !1373
  %205 = select i1 %204, i64 -4323455642275643391, i64 -6629298651489337343, !dbg !1374
  %206 = select i1 %204, i64 91617345341041, i64 357880255233, !dbg !1374
  store i64 %205, ptr addrspace(271) %33, align 8, !dbg !1375
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8, !dbg !1375
  store i64 %206, ptr addrspace(271) %207, align 8, !dbg !1375
  %208 = addrspacecast ptr addrspace(271) %202 to ptr, !dbg !1376
  call void @Dma_EndDirect(ptr noundef %208) #8, !dbg !1377
  br label %209, !dbg !1378

209:                                              ; preds = %5, %123
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !1378
  ret void, !dbg !1379
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudSprite_DrawGradient(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i8 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !1380 {
  %6 = alloca [4 x [4 x float]], align 16, !DIAssignID !1398
    #dbg_assign(i1 poison, !1387, !DIExpression(), !1398, ptr %6, !DIExpression(), !1399)
    #dbg_value(ptr %0, !1382, !DIExpression(), !1399)
    #dbg_value(ptr %1, !1383, !DIExpression(), !1399)
    #dbg_value(i8 %2, !1384, !DIExpression(), !1399)
    #dbg_value(i32 %3, !1385, !DIExpression(), !1399)
    #dbg_value(i32 %4, !1386, !DIExpression(), !1399)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #9, !dbg !1400
    #dbg_value(ptr addrspace(271) null, !1389, !DIExpression(), !1399)
    #dbg_value(ptr addrspace(271) null, !1390, !DIExpression(), !1399)
  %7 = icmp eq i8 %2, 0, !dbg !1401
    #dbg_value(i1 %7, !1393, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1399)
  %8 = load i32, ptr %0, align 4, !dbg !1402
  %9 = and i32 %8, 1, !dbg !1404
  %10 = icmp eq i32 %9, 0, !dbg !1405
  br i1 %10, label %11, label %213, !dbg !1406

11:                                               ; preds = %5
  %12 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 64) #8, !dbg !1407
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1408
  %14 = load i16, ptr %13, align 4, !dbg !1408
  %15 = icmp sgt i16 %14, -1, !dbg !1410
  br i1 %15, label %16, label %29, !dbg !1411

16:                                               ; preds = %11
  %17 = zext nneg i16 %14 to i32, !dbg !1412
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !1413
  %19 = load i16, ptr %18, align 2, !dbg !1413
  %20 = zext i16 %19 to i32, !dbg !1415
  call void @HudRes_UploadTex(ptr noundef %1, i32 noundef %17, i32 noundef %20, i32 noundef 10752, i32 noundef 11392) #10, !dbg !1416
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1417
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !1417
  %23 = load i16, ptr %13, align 4, !dbg !1418
  %24 = sext i16 %23 to i32, !dbg !1419
  %25 = getelementptr %struct.HudCTex, ptr addrspace(271) %22, i32 %24, !dbg !1419
    #dbg_value(ptr addrspace(271) %25, !1389, !DIExpression(), !1399)
  %26 = load i16, ptr %18, align 2, !dbg !1420
  %27 = zext i16 %26 to i32, !dbg !1421
  %28 = getelementptr %struct.HudCTex, ptr addrspace(271) %25, i32 %27, !dbg !1422
    #dbg_value(ptr addrspace(271) %28, !1390, !DIExpression(), !1399)
  br label %29, !dbg !1423

29:                                               ; preds = %16, %11
  %30 = phi ptr addrspace(271) [ %25, %16 ], [ null, %11 ], !dbg !1399
  %31 = phi ptr addrspace(271) [ %28, %16 ], [ null, %11 ], !dbg !1399
    #dbg_value(ptr addrspace(271) %31, !1390, !DIExpression(), !1399)
    #dbg_value(ptr addrspace(271) %30, !1389, !DIExpression(), !1399)
  %32 = call ptr @Dma_BeginDirect() #8, !dbg !1424
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !1425
    #dbg_value(ptr addrspace(271) %33, !1391, !DIExpression(), !1399)
    #dbg_value(ptr addrspace(271) %33, !1392, !DIExpression(), !1399)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 16, !dbg !1426
    #dbg_value(ptr addrspace(271) %34, !1391, !DIExpression(), !1399)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1427
  %36 = load i16, ptr %35, align 4, !dbg !1428
  %37 = sitofp i16 %36 to float, !dbg !1429
  store float %37, ptr %6, align 16, !dbg !1430, !DIAssignID !1431
    #dbg_assign(float %37, !1387, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1431, ptr %6, !DIExpression(), !1399)
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1432
  %39 = load i16, ptr %38, align 4, !dbg !1433
  %40 = sitofp i16 %39 to float, !dbg !1434
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1435
  store float %40, ptr %41, align 4, !dbg !1436, !DIAssignID !1437
    #dbg_assign(float %40, !1387, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1437, ptr %41, !DIExpression(), !1399)
  %42 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1438
  store float 1.000000e+00, ptr %42, align 4, !dbg !1439, !DIAssignID !1440
    #dbg_assign(float 1.000000e+00, !1387, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1440, ptr %42, !DIExpression(), !1399)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !1441
  %44 = load i16, ptr %43, align 2, !dbg !1442
  %45 = sitofp i16 %44 to float, !dbg !1443
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !1444
  store float %45, ptr %46, align 16, !dbg !1445, !DIAssignID !1446
    #dbg_assign(float %45, !1387, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1446, ptr %46, !DIExpression(), !1399)
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !1447
  store float %40, ptr %47, align 4, !dbg !1448, !DIAssignID !1449
    #dbg_assign(float %40, !1387, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1449, ptr %47, !DIExpression(), !1399)
  %48 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !1450
  store float 1.000000e+00, ptr %48, align 4, !dbg !1451, !DIAssignID !1452
    #dbg_assign(float 1.000000e+00, !1387, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1452, ptr %48, !DIExpression(), !1399)
  %49 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !1453
  store float %37, ptr %49, align 16, !dbg !1454, !DIAssignID !1455
    #dbg_assign(float %37, !1387, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1455, ptr %49, !DIExpression(), !1399)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !1456
  %51 = load i16, ptr %50, align 2, !dbg !1457
  %52 = sitofp i16 %51 to float, !dbg !1458
  %53 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !1459
  store float %52, ptr %53, align 4, !dbg !1460, !DIAssignID !1461
    #dbg_assign(float %52, !1387, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1461, ptr %53, !DIExpression(), !1399)
  %54 = getelementptr inbounds nuw i8, ptr %6, i64 44, !dbg !1462
  store float 1.000000e+00, ptr %54, align 4, !dbg !1463, !DIAssignID !1464
    #dbg_assign(float 1.000000e+00, !1387, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !1464, ptr %54, !DIExpression(), !1399)
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !1465
  store float %45, ptr %55, align 16, !dbg !1466, !DIAssignID !1467
    #dbg_assign(float %45, !1387, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1467, ptr %55, !DIExpression(), !1399)
  %56 = getelementptr inbounds nuw i8, ptr %6, i64 52, !dbg !1468
  store float %52, ptr %56, align 4, !dbg !1469, !DIAssignID !1470
    #dbg_assign(float %52, !1387, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1470, ptr %56, !DIExpression(), !1399)
  %57 = getelementptr inbounds nuw i8, ptr %6, i64 60, !dbg !1471
  store float 1.000000e+00, ptr %57, align 4, !dbg !1472, !DIAssignID !1473
    #dbg_assign(float 1.000000e+00, !1387, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !1473, ptr %57, !DIExpression(), !1399)
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %6, ptr noundef nonnull %6) #8, !dbg !1474
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %46, ptr noundef nonnull %46) #8, !dbg !1475
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %49, ptr noundef nonnull %49) #8, !dbg !1476
  call void @Vu0Cur_MulVec4(ptr noundef nonnull %55, ptr noundef nonnull %55) #8, !dbg !1477
  %58 = load float, ptr %41, align 4, !dbg !1478
  %59 = fptosi float %58 to i32, !dbg !1478
  %60 = call i32 @Sprite_ConvY(i32 noundef %59) #8, !dbg !1479
  %61 = sitofp i32 %60 to float, !dbg !1480
  store float %61, ptr %41, align 4, !dbg !1481, !DIAssignID !1482
    #dbg_assign(float %61, !1387, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1482, ptr %41, !DIExpression(), !1399)
  %62 = load float, ptr %47, align 4, !dbg !1483
  %63 = fptosi float %62 to i32, !dbg !1483
  %64 = call i32 @Sprite_ConvY(i32 noundef %63) #8, !dbg !1484
  %65 = sitofp i32 %64 to float, !dbg !1485
  store float %65, ptr %47, align 4, !dbg !1486, !DIAssignID !1487
    #dbg_assign(float %65, !1387, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1487, ptr %47, !DIExpression(), !1399)
  %66 = load float, ptr %53, align 4, !dbg !1488
  %67 = fptosi float %66 to i32, !dbg !1488
  %68 = call i32 @Sprite_ConvY(i32 noundef %67) #8, !dbg !1489
  %69 = sitofp i32 %68 to float, !dbg !1490
  store float %69, ptr %53, align 4, !dbg !1491, !DIAssignID !1492
    #dbg_assign(float %69, !1387, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1492, ptr %53, !DIExpression(), !1399)
  %70 = load float, ptr %56, align 4, !dbg !1493
  %71 = fptosi float %70 to i32, !dbg !1493
  %72 = call i32 @Sprite_ConvY(i32 noundef %71) #8, !dbg !1494
  %73 = sitofp i32 %72 to float, !dbg !1495
  store float %73, ptr %56, align 4, !dbg !1496, !DIAssignID !1497
    #dbg_assign(float %73, !1387, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1497, ptr %56, !DIExpression(), !1399)
  %74 = load i32, ptr %0, align 4, !dbg !1498
  %75 = and i32 %74, 2, !dbg !1500
  %76 = icmp eq i32 %75, 0, !dbg !1501
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !1502
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1502
  %79 = select i1 %76, ptr %78, ptr %77, !dbg !1502
  %80 = select i1 %76, ptr %77, ptr %78, !dbg !1502
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !1503
  %82 = load i16, ptr %81, align 2, !dbg !1503
  %83 = sext i16 %82 to i32, !dbg !1503
  %84 = load i16, ptr %80, align 2, !dbg !1503
  %85 = sext i16 %84 to i32, !dbg !1503
  %86 = load i16, ptr %79, align 2, !dbg !1503
  %87 = sext i16 %86 to i32, !dbg !1503
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1503
  %89 = load i16, ptr %88, align 4, !dbg !1503
  %90 = sext i16 %89 to i32, !dbg !1503
    #dbg_value(i32 %83, !1388, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1399)
    #dbg_value(i32 %85, !1388, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1399)
    #dbg_value(i32 %83, !1388, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1399)
    #dbg_value(i32 %87, !1388, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1399)
    #dbg_value(i32 %87, !1388, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1399)
    #dbg_value(i32 %90, !1388, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1399)
    #dbg_value(i32 %85, !1388, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1399)
    #dbg_value(i32 %90, !1388, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1399)
  %91 = load i16, ptr %13, align 4, !dbg !1504
  %92 = icmp sgt i16 %91, -1, !dbg !1505
  br i1 %92, label %93, label %117, !dbg !1506

93:                                               ; preds = %29
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !1507
  %95 = load i32, ptr addrspace(271) %94, align 8, !dbg !1507
  %96 = add nsw i32 %95, 10752, !dbg !1508
    #dbg_value(i32 %96, !1394, !DIExpression(), !1509)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 36, !dbg !1510
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1510
  %99 = add nsw i32 %98, 11392, !dbg !1511
  %100 = zext i32 %99 to i64, !dbg !1512
  %101 = shl i64 %100, 37, !dbg !1513
    #dbg_value(i64 %101, !1397, !DIExpression(), !1509)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 48, !dbg !1514
  %103 = load i64, ptr addrspace(271) %102, align 8, !dbg !1514
  %104 = sext i32 %96 to i64, !dbg !1515
  %105 = or i64 %103, %104, !dbg !1516
  %106 = or i64 %105, %101, !dbg !1517
  %107 = or i64 %106, 17179869184, !dbg !1517
  store i64 %107, ptr addrspace(271) %34, align 8, !dbg !1518
  %108 = load i64, ptr addrspace(271) %102, align 8, !dbg !1519
  %109 = or i64 %108, %104, !dbg !1520
  %110 = or i64 %109, %101, !dbg !1520
  %111 = or i64 %110, 17179869184, !dbg !1520
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !1521
    #dbg_value(ptr addrspace(271) %112, !1391, !DIExpression(), !1399)
  %113 = select i1 %7, i64 340, i64 852, !dbg !1522
  store i64 %113, ptr addrspace(271) %112, align 8, !dbg !1523
  %114 = call i32 @llvm.bswap.i32(i32 %3), !dbg !1524
  %115 = zext i32 %114 to i64, !dbg !1524
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 40, !dbg !1525
  store i64 %115, ptr addrspace(271) %116, align 8, !dbg !1526
    #dbg_value(ptr addrspace(271) %125, !1391, !DIExpression(), !1399)
  br label %121, !dbg !1527

117:                                              ; preds = %29
  %118 = select i1 %7, i64 68, i64 580, !dbg !1528
  store i64 %118, ptr addrspace(271) %34, align 8, !dbg !1530
  %119 = call i32 @llvm.bswap.i32(i32 %3), !dbg !1531
  %120 = zext i32 %119 to i64, !dbg !1531
    #dbg_value(ptr addrspace(271) %125, !1391, !DIExpression(), !1399)
  br label %121

121:                                              ; preds = %117, %93
  %122 = phi i32 [ 32, %117 ], [ 48, %93 ]
  %123 = phi i64 [ %120, %117 ], [ %115, %93 ], !dbg !1532
  %124 = phi i64 [ %120, %117 ], [ %111, %93 ], !dbg !1533
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 %122, !dbg !1533
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 24, !dbg !1533
  store i64 %124, ptr addrspace(271) %126, align 8, !dbg !1533
    #dbg_value(ptr addrspace(271) %125, !1391, !DIExpression(), !1399)
  %127 = shl nsw i32 %87, 4, !dbg !1534
  %128 = or disjoint i32 %127, 8, !dbg !1535
  %129 = sext i32 %128 to i64, !dbg !1536
  %130 = shl nsw i32 %90, 4, !dbg !1537
  %131 = or disjoint i32 %130, 8, !dbg !1538
  %132 = sext i32 %131 to i64, !dbg !1539
  %133 = shl nsw i64 %132, 16, !dbg !1540
  %134 = or i64 %133, %129, !dbg !1541
  store i64 %134, ptr addrspace(271) %125, align 8, !dbg !1542
  %135 = load float, ptr %6, align 16, !dbg !1543
  %136 = fptosi float %135 to i32, !dbg !1544
  %137 = shl i32 %136, 4, !dbg !1545
  %138 = add nsw i32 %137, 28672, !dbg !1546
  %139 = sext i32 %138 to i64, !dbg !1547
  %140 = load float, ptr %41, align 4, !dbg !1548
  %141 = fptosi float %140 to i32, !dbg !1549
  %142 = shl i32 %141, 4, !dbg !1550
  %143 = add nsw i32 %142, 29184, !dbg !1551
  %144 = sext i32 %143 to i64, !dbg !1552
  %145 = shl nsw i64 %144, 16, !dbg !1553
  %146 = or i64 %145, %139, !dbg !1554
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 8, !dbg !1555
  store i64 %146, ptr addrspace(271) %147, align 8, !dbg !1556
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 16, !dbg !1557
    #dbg_value(ptr addrspace(271) %148, !1391, !DIExpression(), !1399)
  %149 = call i32 @llvm.bswap.i32(i32 %4), !dbg !1558
  %150 = zext i32 %149 to i64, !dbg !1558
  store i64 %150, ptr addrspace(271) %148, align 8, !dbg !1559
  %151 = shl nsw i32 %85, 4, !dbg !1560
  %152 = or disjoint i32 %151, 8, !dbg !1561
  %153 = sext i32 %152 to i64, !dbg !1562
  %154 = or i64 %133, %153, !dbg !1563
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 24, !dbg !1564
  store i64 %154, ptr addrspace(271) %155, align 8, !dbg !1565
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 32, !dbg !1566
    #dbg_value(ptr addrspace(271) %156, !1391, !DIExpression(), !1399)
  %157 = load float, ptr %46, align 16, !dbg !1567
  %158 = fptosi float %157 to i32, !dbg !1568
  %159 = shl i32 %158, 4, !dbg !1569
  %160 = add nsw i32 %159, 28672, !dbg !1570
  %161 = sext i32 %160 to i64, !dbg !1571
  %162 = load float, ptr %47, align 4, !dbg !1572
  %163 = fptosi float %162 to i32, !dbg !1573
  %164 = shl i32 %163, 4, !dbg !1574
  %165 = add nsw i32 %164, 29184, !dbg !1575
  %166 = sext i32 %165 to i64, !dbg !1576
  %167 = shl nsw i64 %166, 16, !dbg !1577
  %168 = or i64 %167, %161, !dbg !1578
  store i64 %168, ptr addrspace(271) %156, align 8, !dbg !1579
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 40, !dbg !1580
  store i64 %123, ptr addrspace(271) %169, align 8, !dbg !1581
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 48, !dbg !1582
    #dbg_value(ptr addrspace(271) %170, !1391, !DIExpression(), !1399)
  %171 = shl nsw i32 %83, 4, !dbg !1583
  %172 = or disjoint i32 %171, 8, !dbg !1584
  %173 = sext i32 %172 to i64, !dbg !1585
  %174 = shl nsw i64 %173, 16, !dbg !1586
  %175 = or i64 %174, %129, !dbg !1587
  store i64 %175, ptr addrspace(271) %170, align 8, !dbg !1588
  %176 = load float, ptr %49, align 16, !dbg !1589
  %177 = fptosi float %176 to i32, !dbg !1590
  %178 = shl i32 %177, 4, !dbg !1591
  %179 = add nsw i32 %178, 28672, !dbg !1592
  %180 = sext i32 %179 to i64, !dbg !1593
  %181 = load float, ptr %53, align 4, !dbg !1594
  %182 = fptosi float %181 to i32, !dbg !1595
  %183 = shl i32 %182, 4, !dbg !1596
  %184 = add nsw i32 %183, 29184, !dbg !1597
  %185 = sext i32 %184 to i64, !dbg !1598
  %186 = shl nsw i64 %185, 16, !dbg !1599
  %187 = or i64 %186, %180, !dbg !1600
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 56, !dbg !1601
  store i64 %187, ptr addrspace(271) %188, align 8, !dbg !1602
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 64, !dbg !1603
    #dbg_value(ptr addrspace(271) %189, !1391, !DIExpression(), !1399)
  store i64 %150, ptr addrspace(271) %189, align 8, !dbg !1604
  %190 = or i64 %174, %153, !dbg !1605
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 72, !dbg !1606
  store i64 %190, ptr addrspace(271) %191, align 8, !dbg !1607
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 80, !dbg !1608
    #dbg_value(ptr addrspace(271) %192, !1391, !DIExpression(), !1399)
  %193 = load float, ptr %55, align 16, !dbg !1609
  %194 = fptosi float %193 to i32, !dbg !1610
  %195 = shl i32 %194, 4, !dbg !1611
  %196 = add nsw i32 %195, 28672, !dbg !1612
  %197 = sext i32 %196 to i64, !dbg !1613
  %198 = load float, ptr %56, align 4, !dbg !1614
  %199 = fptosi float %198 to i32, !dbg !1615
  %200 = shl i32 %199, 4, !dbg !1616
  %201 = add nsw i32 %200, 29184, !dbg !1617
  %202 = sext i32 %201 to i64, !dbg !1618
  %203 = shl nsw i64 %202, 16, !dbg !1619
  %204 = or i64 %203, %197, !dbg !1620
  store i64 %204, ptr addrspace(271) %192, align 8, !dbg !1621
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 88, !dbg !1622
  store i64 0, ptr addrspace(271) %205, align 8, !dbg !1623
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 96, !dbg !1624
    #dbg_value(ptr addrspace(271) %206, !1391, !DIExpression(), !1399)
  %207 = load i16, ptr %13, align 4, !dbg !1625
  %208 = icmp sgt i16 %207, -1, !dbg !1627
  %209 = select i1 %208, i64 -864691128455102463, i64 -3170534137668796415, !dbg !1628
  %210 = select i1 %208, i64 374171594535407719, i64 1461607791153936, !dbg !1628
  store i64 %209, ptr addrspace(271) %33, align 8, !dbg !1629
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 8, !dbg !1629
  store i64 %210, ptr addrspace(271) %211, align 8, !dbg !1629
  %212 = addrspacecast ptr addrspace(271) %206 to ptr, !dbg !1630
  call void @Dma_EndDirect(ptr noundef %212) #8, !dbg !1631
  br label %213, !dbg !1632

213:                                              ; preds = %5, %121
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #9, !dbg !1632
  ret void, !dbg !1633
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.bswap.i32(i32) #7

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nounwind }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!13, !14, !15, !16, !17, !18, !19}
!llvm.ident = !{!20}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/hud_c_c.c", directory: "/src")
!2 = !{!3, !6, !9, !11}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!4 = !DISubroutineType(types: !5)
!5 = !{null, !6}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !7, line: 19, baseType: !10)
!10 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !12)
!12 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!13 = !{i32 7, !"Dwarf Version", i32 4}
!14 = !{i32 2, !"Debug Info Version", i32 3}
!15 = !{i32 1, !"wchar_size", i32 2}
!16 = !{i32 8, !"PIC Level", i32 2}
!17 = !{i32 7, !"uwtable", i32 2}
!18 = !{i32 1, !"MaxTLSAlign", i32 65536}
!19 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!20 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!21 = distinct !DISubprogram(name: "HudGfx_CallBegin", scope: !22, file: !22, line: 31, type: !23, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !25, keyInstructions: true)
!22 = !DIFile(filename: "src/battle/hud_c_c.c", directory: "/src")
!23 = !DISubroutineType(types: !24)
!24 = !{null, !3}
!25 = !{!26}
!26 = !DILocalVariable(name: "fn", arg: 1, scope: !21, file: !22, line: 31, type: !3)
!27 = !DILocation(line: 0, scope: !21)
!28 = !DILocation(line: 32, column: 5, scope: !21)
!29 = !DILocation(line: 33, column: 1, scope: !21, atomGroup: 1, atomRank: 1)
!30 = distinct !DISubprogram(name: "HudGfx_CallEnd", scope: !22, file: !22, line: 36, type: !23, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !31, keyInstructions: true)
!31 = !{!32}
!32 = !DILocalVariable(name: "fn", arg: 1, scope: !30, file: !22, line: 36, type: !3)
!33 = !DILocation(line: 0, scope: !30)
!34 = !DILocation(line: 37, column: 5, scope: !30)
!35 = !DILocation(line: 38, column: 1, scope: !30, atomGroup: 1, atomRank: 1)
!36 = distinct !DISubprogram(name: "HudSprite_Show", scope: !22, file: !22, line: 41, type: !37, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !75, keyInstructions: true)
!37 = !DISubroutineType(types: !38)
!38 = !{null, !39, !6}
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCSprite", file: !41, line: 38, baseType: !42)
!41 = !DIFile(filename: "include/battle/hud_c.h", directory: "/src")
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCSprite", file: !41, line: 16, size: 224, elements: !43)
!43 = !{!44, !55, !58, !61, !62, !63, !64, !65, !66, !67, !68, !69, !72, !73, !74}
!44 = !DIDerivedType(tag: DW_TAG_member, scope: !42, file: !41, line: 17, baseType: !45, size: 32)
!45 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !42, file: !41, line: 17, size: 32, elements: !46)
!46 = !{!47, !50}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !45, file: !41, line: 18, baseType: !48, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !49)
!49 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!50 = !DIDerivedType(tag: DW_TAG_member, scope: !45, file: !41, line: 19, baseType: !51, size: 32)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !45, file: !41, line: 19, size: 32, elements: !52)
!52 = !{!53, !54}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "hidden", scope: !51, file: !41, line: 20, baseType: !48, size: 1, flags: DIFlagBitField, extraData: i64 0)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "mirror", scope: !51, file: !41, line: 21, baseType: !48, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !42, file: !41, line: 24, baseType: !56, size: 16, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !7, line: 15, baseType: !57)
!57 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !42, file: !41, line: 25, baseType: !59, size: 16, offset: 48)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !60)
!60 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !42, file: !41, line: 26, baseType: !56, size: 16, offset: 64)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !42, file: !41, line: 27, baseType: !56, size: 16, offset: 80)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !42, file: !41, line: 28, baseType: !56, size: 16, offset: 96)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !42, file: !41, line: 29, baseType: !56, size: 16, offset: 112)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !42, file: !41, line: 30, baseType: !56, size: 16, offset: 128)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !42, file: !41, line: 31, baseType: !56, size: 16, offset: 144)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !42, file: !41, line: 32, baseType: !56, size: 16, offset: 160)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !42, file: !41, line: 33, baseType: !56, size: 16, offset: 176)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !42, file: !41, line: 34, baseType: !70, size: 8, offset: 192)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !71)
!71 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !42, file: !41, line: 35, baseType: !70, size: 8, offset: 200)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !42, file: !41, line: 36, baseType: !70, size: 8, offset: 208)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !42, file: !41, line: 37, baseType: !70, size: 8, offset: 216)
!75 = !{!76, !77}
!76 = !DILocalVariable(name: "spr", arg: 1, scope: !36, file: !22, line: 41, type: !39)
!77 = !DILocalVariable(name: "show", arg: 2, scope: !36, file: !22, line: 41, type: !6)
!78 = !DILocation(line: 0, scope: !36)
!79 = !DILocation(line: 42, column: 24, scope: !36)
!80 = !DILocation(line: 42, column: 17, scope: !36)
!81 = !DILocation(line: 42, column: 17, scope: !36, atomGroup: 1, atomRank: 2)
!82 = !DILocation(line: 42, column: 17, scope: !36, atomGroup: 1, atomRank: 1)
!83 = !DILocation(line: 43, column: 1, scope: !36, atomGroup: 2, atomRank: 1)
!84 = distinct !DISubprogram(name: "HudSprite_SetMirror", scope: !22, file: !22, line: 46, type: !37, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !85, keyInstructions: true)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "spr", arg: 1, scope: !84, file: !22, line: 46, type: !39)
!87 = !DILocalVariable(name: "mirror", arg: 2, scope: !84, file: !22, line: 46, type: !6)
!88 = !DILocation(line: 0, scope: !84)
!89 = !DILocation(line: 47, column: 17, scope: !84)
!90 = !DILocation(line: 47, column: 17, scope: !84, atomGroup: 1, atomRank: 2)
!91 = !DILocation(line: 47, column: 17, scope: !84, atomGroup: 1, atomRank: 1)
!92 = !DILocation(line: 48, column: 1, scope: !84, atomGroup: 2, atomRank: 1)
!93 = distinct !DISubprogram(name: "HudSprite_SetRect", scope: !22, file: !22, line: 51, type: !94, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !96, keyInstructions: true)
!94 = !DISubroutineType(types: !95)
!95 = !{null, !39, !6, !6, !6, !6}
!96 = !{!97, !98, !99, !100, !101}
!97 = !DILocalVariable(name: "spr", arg: 1, scope: !93, file: !22, line: 51, type: !39)
!98 = !DILocalVariable(name: "x0", arg: 2, scope: !93, file: !22, line: 51, type: !6)
!99 = !DILocalVariable(name: "x1", arg: 3, scope: !93, file: !22, line: 51, type: !6)
!100 = !DILocalVariable(name: "y0", arg: 4, scope: !93, file: !22, line: 51, type: !6)
!101 = !DILocalVariable(name: "y1", arg: 5, scope: !93, file: !22, line: 51, type: !6)
!102 = !DILocation(line: 0, scope: !93)
!103 = !DILocation(line: 52, column: 15, scope: !93, atomGroup: 1, atomRank: 2)
!104 = !DILocation(line: 52, column: 10, scope: !93)
!105 = !DILocation(line: 52, column: 13, scope: !93, atomGroup: 1, atomRank: 1)
!106 = !DILocation(line: 53, column: 15, scope: !93, atomGroup: 2, atomRank: 2)
!107 = !DILocation(line: 53, column: 10, scope: !93)
!108 = !DILocation(line: 53, column: 13, scope: !93, atomGroup: 2, atomRank: 1)
!109 = !DILocation(line: 54, column: 15, scope: !93, atomGroup: 3, atomRank: 2)
!110 = !DILocation(line: 54, column: 10, scope: !93)
!111 = !DILocation(line: 54, column: 13, scope: !93, atomGroup: 3, atomRank: 1)
!112 = !DILocation(line: 55, column: 15, scope: !93, atomGroup: 4, atomRank: 2)
!113 = !DILocation(line: 55, column: 10, scope: !93)
!114 = !DILocation(line: 55, column: 13, scope: !93, atomGroup: 4, atomRank: 1)
!115 = !DILocation(line: 56, column: 1, scope: !93, atomGroup: 5, atomRank: 1)
!116 = distinct !DISubprogram(name: "HudSprite_SetUv", scope: !22, file: !22, line: 59, type: !94, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !117, keyInstructions: true)
!117 = !{!118, !119, !120, !121, !122}
!118 = !DILocalVariable(name: "spr", arg: 1, scope: !116, file: !22, line: 59, type: !39)
!119 = !DILocalVariable(name: "u0", arg: 2, scope: !116, file: !22, line: 59, type: !6)
!120 = !DILocalVariable(name: "u1", arg: 3, scope: !116, file: !22, line: 59, type: !6)
!121 = !DILocalVariable(name: "v0", arg: 4, scope: !116, file: !22, line: 59, type: !6)
!122 = !DILocalVariable(name: "v1", arg: 5, scope: !116, file: !22, line: 59, type: !6)
!123 = !DILocation(line: 0, scope: !116)
!124 = !DILocation(line: 60, column: 15, scope: !116, atomGroup: 1, atomRank: 2)
!125 = !DILocation(line: 60, column: 10, scope: !116)
!126 = !DILocation(line: 60, column: 13, scope: !116, atomGroup: 1, atomRank: 1)
!127 = !DILocation(line: 61, column: 15, scope: !116, atomGroup: 2, atomRank: 2)
!128 = !DILocation(line: 61, column: 10, scope: !116)
!129 = !DILocation(line: 61, column: 13, scope: !116, atomGroup: 2, atomRank: 1)
!130 = !DILocation(line: 62, column: 15, scope: !116, atomGroup: 3, atomRank: 2)
!131 = !DILocation(line: 62, column: 10, scope: !116)
!132 = !DILocation(line: 62, column: 13, scope: !116, atomGroup: 3, atomRank: 1)
!133 = !DILocation(line: 63, column: 15, scope: !116, atomGroup: 4, atomRank: 2)
!134 = !DILocation(line: 63, column: 10, scope: !116)
!135 = !DILocation(line: 63, column: 13, scope: !116, atomGroup: 4, atomRank: 1)
!136 = !DILocation(line: 64, column: 1, scope: !116, atomGroup: 5, atomRank: 1)
!137 = distinct !DISubprogram(name: "HudSprite_SetTex", scope: !22, file: !22, line: 67, type: !138, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !140, keyInstructions: true)
!138 = !DISubroutineType(types: !139)
!139 = !{null, !39, !6, !6}
!140 = !{!141, !142, !143}
!141 = !DILocalVariable(name: "spr", arg: 1, scope: !137, file: !22, line: 67, type: !39)
!142 = !DILocalVariable(name: "tex", arg: 2, scope: !137, file: !22, line: 67, type: !6)
!143 = !DILocalVariable(name: "sub", arg: 3, scope: !137, file: !22, line: 67, type: !6)
!144 = !DILocation(line: 0, scope: !137)
!145 = !DILocation(line: 68, column: 16, scope: !137, atomGroup: 1, atomRank: 2)
!146 = !DILocation(line: 68, column: 10, scope: !137)
!147 = !DILocation(line: 68, column: 14, scope: !137, atomGroup: 1, atomRank: 1)
!148 = !DILocation(line: 69, column: 19, scope: !137, atomGroup: 2, atomRank: 2)
!149 = !DILocation(line: 69, column: 10, scope: !137)
!150 = !DILocation(line: 69, column: 17, scope: !137, atomGroup: 2, atomRank: 1)
!151 = !DILocation(line: 70, column: 1, scope: !137, atomGroup: 3, atomRank: 1)
!152 = distinct !DISubprogram(name: "HudSprite_SetColor", scope: !22, file: !22, line: 73, type: !94, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !153, keyInstructions: true)
!153 = !{!154, !155, !156, !157, !158}
!154 = !DILocalVariable(name: "spr", arg: 1, scope: !152, file: !22, line: 73, type: !39)
!155 = !DILocalVariable(name: "r", arg: 2, scope: !152, file: !22, line: 73, type: !6)
!156 = !DILocalVariable(name: "g", arg: 3, scope: !152, file: !22, line: 73, type: !6)
!157 = !DILocalVariable(name: "b", arg: 4, scope: !152, file: !22, line: 73, type: !6)
!158 = !DILocalVariable(name: "a", arg: 5, scope: !152, file: !22, line: 73, type: !6)
!159 = !DILocation(line: 0, scope: !152)
!160 = !DILocation(line: 74, column: 14, scope: !152, atomGroup: 1, atomRank: 2)
!161 = !DILocation(line: 74, column: 10, scope: !152)
!162 = !DILocation(line: 74, column: 12, scope: !152, atomGroup: 1, atomRank: 1)
!163 = !DILocation(line: 75, column: 14, scope: !152, atomGroup: 2, atomRank: 2)
!164 = !DILocation(line: 75, column: 10, scope: !152)
!165 = !DILocation(line: 75, column: 12, scope: !152, atomGroup: 2, atomRank: 1)
!166 = !DILocation(line: 76, column: 14, scope: !152, atomGroup: 3, atomRank: 2)
!167 = !DILocation(line: 76, column: 10, scope: !152)
!168 = !DILocation(line: 76, column: 12, scope: !152, atomGroup: 3, atomRank: 1)
!169 = !DILocation(line: 77, column: 14, scope: !152, atomGroup: 4, atomRank: 2)
!170 = !DILocation(line: 77, column: 10, scope: !152)
!171 = !DILocation(line: 77, column: 12, scope: !152, atomGroup: 4, atomRank: 1)
!172 = !DILocation(line: 78, column: 1, scope: !152, atomGroup: 5, atomRank: 1)
!173 = distinct !DISubprogram(name: "HudSprite_InitPlain", scope: !22, file: !22, line: 81, type: !174, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !176, keyInstructions: true)
!174 = !DISubroutineType(types: !175)
!175 = !{null, !39, !70, !70, !70, !70}
!176 = !{!177, !178, !179, !180, !181}
!177 = !DILocalVariable(name: "spr", arg: 1, scope: !173, file: !22, line: 81, type: !39)
!178 = !DILocalVariable(name: "r", arg: 2, scope: !173, file: !22, line: 81, type: !70)
!179 = !DILocalVariable(name: "g", arg: 3, scope: !173, file: !22, line: 81, type: !70)
!180 = !DILocalVariable(name: "b", arg: 4, scope: !173, file: !22, line: 81, type: !70)
!181 = !DILocalVariable(name: "a", arg: 5, scope: !173, file: !22, line: 81, type: !70)
!182 = !DILocation(line: 0, scope: !173)
!183 = !DILocation(line: 82, column: 10, scope: !173)
!184 = !DILocation(line: 82, column: 14, scope: !173, atomGroup: 1, atomRank: 1)
!185 = !DILocation(line: 83, column: 18, scope: !173)
!186 = !DILocation(line: 83, column: 5, scope: !173)
!187 = !DILocation(line: 84, column: 10, scope: !173)
!188 = !DILocation(line: 84, column: 12, scope: !173, atomGroup: 2, atomRank: 1)
!189 = !DILocation(line: 85, column: 10, scope: !173)
!190 = !DILocation(line: 85, column: 12, scope: !173, atomGroup: 3, atomRank: 1)
!191 = !DILocation(line: 86, column: 10, scope: !173)
!192 = !DILocation(line: 86, column: 12, scope: !173, atomGroup: 4, atomRank: 1)
!193 = !DILocation(line: 87, column: 10, scope: !173)
!194 = !DILocation(line: 87, column: 12, scope: !173, atomGroup: 5, atomRank: 1)
!195 = !DILocation(line: 88, column: 1, scope: !173, atomGroup: 6, atomRank: 1)
!196 = !DISubprogram(name: "memset", scope: !22, file: !22, line: 24, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!197 = !DISubroutineType(types: !198)
!198 = !{!199, !199, !6, !48}
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!200 = distinct !DISubprogram(name: "HudSprite_Move", scope: !22, file: !22, line: 91, type: !138, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !201, keyInstructions: true)
!201 = !{!202, !203, !204}
!202 = !DILocalVariable(name: "spr", arg: 1, scope: !200, file: !22, line: 91, type: !39)
!203 = !DILocalVariable(name: "dx", arg: 2, scope: !200, file: !22, line: 91, type: !6)
!204 = !DILocalVariable(name: "dy", arg: 3, scope: !200, file: !22, line: 91, type: !6)
!205 = !DILocation(line: 0, scope: !200)
!206 = !DILocation(line: 92, column: 10, scope: !200)
!207 = !DILocation(line: 92, column: 13, scope: !200)
!208 = !DILocation(line: 92, column: 13, scope: !200, atomGroup: 1, atomRank: 2)
!209 = !DILocation(line: 92, column: 13, scope: !200, atomGroup: 1, atomRank: 1)
!210 = !DILocation(line: 93, column: 10, scope: !200)
!211 = !DILocation(line: 93, column: 13, scope: !200)
!212 = !DILocation(line: 93, column: 13, scope: !200, atomGroup: 2, atomRank: 2)
!213 = !DILocation(line: 93, column: 13, scope: !200, atomGroup: 2, atomRank: 1)
!214 = !DILocation(line: 94, column: 10, scope: !200)
!215 = !DILocation(line: 94, column: 13, scope: !200)
!216 = !DILocation(line: 94, column: 13, scope: !200, atomGroup: 3, atomRank: 2)
!217 = !DILocation(line: 94, column: 13, scope: !200, atomGroup: 3, atomRank: 1)
!218 = !DILocation(line: 95, column: 10, scope: !200)
!219 = !DILocation(line: 95, column: 13, scope: !200)
!220 = !DILocation(line: 95, column: 13, scope: !200, atomGroup: 4, atomRank: 2)
!221 = !DILocation(line: 95, column: 13, scope: !200, atomGroup: 4, atomRank: 1)
!222 = !DILocation(line: 96, column: 1, scope: !200, atomGroup: 5, atomRank: 1)
!223 = distinct !DISubprogram(name: "HudSprite_MoveUv", scope: !22, file: !22, line: 99, type: !138, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !224, keyInstructions: true)
!224 = !{!225, !226, !227}
!225 = !DILocalVariable(name: "spr", arg: 1, scope: !223, file: !22, line: 99, type: !39)
!226 = !DILocalVariable(name: "du", arg: 2, scope: !223, file: !22, line: 99, type: !6)
!227 = !DILocalVariable(name: "dv", arg: 3, scope: !223, file: !22, line: 99, type: !6)
!228 = !DILocation(line: 0, scope: !223)
!229 = !DILocation(line: 100, column: 10, scope: !223)
!230 = !DILocation(line: 100, column: 13, scope: !223)
!231 = !DILocation(line: 100, column: 13, scope: !223, atomGroup: 1, atomRank: 2)
!232 = !DILocation(line: 100, column: 13, scope: !223, atomGroup: 1, atomRank: 1)
!233 = !DILocation(line: 101, column: 10, scope: !223)
!234 = !DILocation(line: 101, column: 13, scope: !223)
!235 = !DILocation(line: 101, column: 13, scope: !223, atomGroup: 2, atomRank: 2)
!236 = !DILocation(line: 101, column: 13, scope: !223, atomGroup: 2, atomRank: 1)
!237 = !DILocation(line: 102, column: 10, scope: !223)
!238 = !DILocation(line: 102, column: 13, scope: !223)
!239 = !DILocation(line: 102, column: 13, scope: !223, atomGroup: 3, atomRank: 2)
!240 = !DILocation(line: 102, column: 13, scope: !223, atomGroup: 3, atomRank: 1)
!241 = !DILocation(line: 103, column: 10, scope: !223)
!242 = !DILocation(line: 103, column: 13, scope: !223)
!243 = !DILocation(line: 103, column: 13, scope: !223, atomGroup: 4, atomRank: 2)
!244 = !DILocation(line: 103, column: 13, scope: !223, atomGroup: 4, atomRank: 1)
!245 = !DILocation(line: 104, column: 1, scope: !223, atomGroup: 5, atomRank: 1)
!246 = distinct !DISubprogram(name: "HudSprite_FlipU", scope: !22, file: !22, line: 107, type: !247, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !249, keyInstructions: true)
!247 = !DISubroutineType(types: !248)
!248 = !{null, !39}
!249 = !{!250, !251}
!250 = !DILocalVariable(name: "spr", arg: 1, scope: !246, file: !22, line: 107, type: !39)
!251 = !DILocalVariable(name: "t", scope: !246, file: !22, line: 108, type: !56)
!252 = !DILocation(line: 0, scope: !246)
!253 = !DILocation(line: 108, column: 18, scope: !246)
!254 = !DILocation(line: 108, column: 18, scope: !246, atomGroup: 1, atomRank: 2)
!255 = !DILocation(line: 110, column: 20, scope: !246)
!256 = !DILocation(line: 110, column: 20, scope: !246, atomGroup: 2, atomRank: 2)
!257 = !DILocation(line: 110, column: 13, scope: !246, atomGroup: 2, atomRank: 1)
!258 = !DILocation(line: 111, column: 13, scope: !246, atomGroup: 3, atomRank: 1)
!259 = !DILocation(line: 112, column: 1, scope: !246, atomGroup: 4, atomRank: 1)
!260 = distinct !DISubprogram(name: "HudSprite_FlipV", scope: !22, file: !22, line: 115, type: !247, scopeLine: 115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !261, keyInstructions: true)
!261 = !{!262, !263}
!262 = !DILocalVariable(name: "spr", arg: 1, scope: !260, file: !22, line: 115, type: !39)
!263 = !DILocalVariable(name: "t", scope: !260, file: !22, line: 116, type: !56)
!264 = !DILocation(line: 0, scope: !260)
!265 = !DILocation(line: 116, column: 18, scope: !260)
!266 = !DILocation(line: 116, column: 18, scope: !260, atomGroup: 1, atomRank: 2)
!267 = !DILocation(line: 118, column: 20, scope: !260)
!268 = !DILocation(line: 118, column: 20, scope: !260, atomGroup: 2, atomRank: 2)
!269 = !DILocation(line: 118, column: 13, scope: !260, atomGroup: 2, atomRank: 1)
!270 = !DILocation(line: 119, column: 13, scope: !260, atomGroup: 3, atomRank: 1)
!271 = !DILocation(line: 120, column: 1, scope: !260, atomGroup: 4, atomRank: 1)
!272 = distinct !DISubprogram(name: "HudSprite_Scale", scope: !22, file: !22, line: 123, type: !273, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !277, keyInstructions: true)
!273 = !DISubroutineType(types: !274)
!274 = !{null, !39, !275, !275}
!275 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !276)
!276 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!277 = !{!278, !279, !280}
!278 = !DILocalVariable(name: "spr", arg: 1, scope: !272, file: !22, line: 123, type: !39)
!279 = !DILocalVariable(name: "sx", arg: 2, scope: !272, file: !22, line: 123, type: !275)
!280 = !DILocalVariable(name: "sy", arg: 3, scope: !272, file: !22, line: 123, type: !275)
!281 = !DILocation(line: 0, scope: !272)
!282 = !DILocation(line: 124, column: 20, scope: !272)
!283 = !DILocation(line: 124, column: 15, scope: !272)
!284 = !DILocation(line: 124, column: 23, scope: !272, atomGroup: 1, atomRank: 3)
!285 = !DILocation(line: 124, column: 15, scope: !272, atomGroup: 1, atomRank: 2)
!286 = !DILocation(line: 124, column: 13, scope: !272, atomGroup: 1, atomRank: 1)
!287 = !DILocation(line: 125, column: 20, scope: !272)
!288 = !DILocation(line: 125, column: 15, scope: !272)
!289 = !DILocation(line: 125, column: 23, scope: !272, atomGroup: 2, atomRank: 3)
!290 = !DILocation(line: 125, column: 15, scope: !272, atomGroup: 2, atomRank: 2)
!291 = !DILocation(line: 125, column: 13, scope: !272, atomGroup: 2, atomRank: 1)
!292 = !DILocation(line: 126, column: 20, scope: !272)
!293 = !DILocation(line: 126, column: 15, scope: !272)
!294 = !DILocation(line: 126, column: 23, scope: !272, atomGroup: 3, atomRank: 3)
!295 = !DILocation(line: 126, column: 15, scope: !272, atomGroup: 3, atomRank: 2)
!296 = !DILocation(line: 126, column: 13, scope: !272, atomGroup: 3, atomRank: 1)
!297 = !DILocation(line: 127, column: 20, scope: !272)
!298 = !DILocation(line: 127, column: 15, scope: !272)
!299 = !DILocation(line: 127, column: 23, scope: !272, atomGroup: 4, atomRank: 3)
!300 = !DILocation(line: 127, column: 15, scope: !272, atomGroup: 4, atomRank: 2)
!301 = !DILocation(line: 127, column: 13, scope: !272, atomGroup: 4, atomRank: 1)
!302 = !DILocation(line: 128, column: 1, scope: !272, atomGroup: 5, atomRank: 1)
!303 = distinct !DISubprogram(name: "HudSprite_Center", scope: !22, file: !22, line: 131, type: !247, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !304, keyInstructions: true)
!304 = !{!305, !306, !307}
!305 = !DILocalVariable(name: "spr", arg: 1, scope: !303, file: !22, line: 131, type: !39)
!306 = !DILocalVariable(name: "cx", scope: !303, file: !22, line: 132, type: !6)
!307 = !DILocalVariable(name: "cy", scope: !303, file: !22, line: 133, type: !6)
!308 = !DILocation(line: 0, scope: !303)
!309 = !DILocation(line: 132, column: 20, scope: !303)
!310 = !DILocation(line: 132, column: 15, scope: !303)
!311 = !DILocation(line: 132, column: 30, scope: !303)
!312 = !DILocation(line: 132, column: 25, scope: !303)
!313 = !DILocation(line: 132, column: 23, scope: !303)
!314 = !DILocation(line: 132, column: 34, scope: !303, atomGroup: 1, atomRank: 2)
!315 = !DILocation(line: 133, column: 20, scope: !303)
!316 = !DILocation(line: 133, column: 15, scope: !303)
!317 = !DILocation(line: 133, column: 30, scope: !303)
!318 = !DILocation(line: 133, column: 25, scope: !303)
!319 = !DILocation(line: 133, column: 23, scope: !303)
!320 = !DILocation(line: 133, column: 34, scope: !303, atomGroup: 2, atomRank: 2)
!321 = !DILocation(line: 135, column: 13, scope: !303, atomGroup: 3, atomRank: 2)
!322 = !DILocation(line: 135, column: 13, scope: !303, atomGroup: 3, atomRank: 1)
!323 = !DILocation(line: 136, column: 13, scope: !303, atomGroup: 4, atomRank: 2)
!324 = !DILocation(line: 136, column: 13, scope: !303, atomGroup: 4, atomRank: 1)
!325 = !DILocation(line: 137, column: 13, scope: !303, atomGroup: 5, atomRank: 2)
!326 = !DILocation(line: 137, column: 13, scope: !303, atomGroup: 5, atomRank: 1)
!327 = !DILocation(line: 138, column: 13, scope: !303, atomGroup: 6, atomRank: 2)
!328 = !DILocation(line: 138, column: 13, scope: !303, atomGroup: 6, atomRank: 1)
!329 = !DILocation(line: 139, column: 1, scope: !303, atomGroup: 7, atomRank: 1)
!330 = distinct !DISubprogram(name: "HudSprite_InitTex", scope: !22, file: !22, line: 143, type: !331, scopeLine: 143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !364, keyInstructions: true)
!331 = !DISubroutineType(types: !332)
!332 = !{null, !39, !333, !6, !6}
!333 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !334, size: 64)
!334 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCRes", file: !41, line: 65, baseType: !335)
!335 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCRes", file: !41, line: 61, size: 160, elements: !336)
!336 = !{!337, !338, !342}
!337 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !335, file: !41, line: 62, baseType: !6, size: 32)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !335, file: !41, line: 63, baseType: !339, size: 96, offset: 32)
!339 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 96, elements: !340)
!340 = !{!341}
!341 = !DISubrange(count: 3)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !335, file: !41, line: 64, baseType: !343, size: 32, offset: 128)
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !344, size: 32)
!344 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCTex", file: !41, line: 58, baseType: !345)
!345 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCTex", file: !41, line: 44, size: 512, elements: !346)
!346 = !{!347, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !363}
!347 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !345, file: !41, line: 45, baseType: !348, size: 64)
!348 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 64, elements: !349)
!349 = !{!350}
!350 = !DISubrange(count: 8)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "imageSize", scope: !345, file: !41, line: 46, baseType: !6, size: 32, offset: 64)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !345, file: !41, line: 47, baseType: !6, size: 32, offset: 96)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !345, file: !41, line: 48, baseType: !348, size: 64, offset: 128)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "imageWidth", scope: !345, file: !41, line: 49, baseType: !6, size: 32, offset: 192)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "clutWidth", scope: !345, file: !41, line: 50, baseType: !6, size: 32, offset: 224)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "imageBlock", scope: !345, file: !41, line: 51, baseType: !6, size: 32, offset: 256)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlock", scope: !345, file: !41, line: 52, baseType: !6, size: 32, offset: 288)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !345, file: !41, line: 53, baseType: !6, size: 32, offset: 320)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !345, file: !41, line: 54, baseType: !6, size: 32, offset: 352)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !345, file: !41, line: 55, baseType: !11, size: 64, offset: 384)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "image", scope: !345, file: !41, line: 56, baseType: !362, size: 32, offset: 448)
!362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !345, file: !41, line: 57, baseType: !362, size: 32, offset: 480)
!364 = !{!365, !366, !367, !368, !369, !370, !373}
!365 = !DILocalVariable(name: "spr", arg: 1, scope: !330, file: !22, line: 143, type: !39)
!366 = !DILocalVariable(name: "res", arg: 2, scope: !330, file: !22, line: 143, type: !333)
!367 = !DILocalVariable(name: "tex", arg: 3, scope: !330, file: !22, line: 143, type: !6)
!368 = !DILocalVariable(name: "sub", arg: 4, scope: !330, file: !22, line: 143, type: !6)
!369 = !DILocalVariable(name: "t", scope: !330, file: !22, line: 144, type: !343)
!370 = !DILocalVariable(name: "w", scope: !371, file: !22, line: 147, type: !6)
!371 = distinct !DILexicalBlock(scope: !372, file: !22, line: 146, column: 17)
!372 = distinct !DILexicalBlock(scope: !330, file: !22, line: 146, column: 9)
!373 = !DILocalVariable(name: "h", scope: !371, file: !22, line: 148, type: !6)
!374 = !DILocation(line: 0, scope: !330)
!375 = !DILocation(line: 144, column: 40, scope: !330)
!376 = !DILocation(line: 144, column: 35, scope: !330, atomGroup: 1, atomRank: 2)
!377 = !DILocation(line: 146, column: 11, scope: !372, atomGroup: 2, atomRank: 2)
!378 = !DILocation(line: 146, column: 11, scope: !372, atomGroup: 2, atomRank: 1)
!379 = !DILocation(line: 147, column: 32, scope: !371)
!380 = !DILocation(line: 147, column: 22, scope: !371)
!381 = !DILocation(line: 147, column: 19, scope: !371, atomGroup: 3, atomRank: 2)
!382 = !DILocation(line: 0, scope: !371)
!383 = !DILocation(line: 148, column: 37, scope: !371)
!384 = !DILocation(line: 148, column: 22, scope: !371)
!385 = !DILocation(line: 148, column: 19, scope: !371, atomGroup: 4, atomRank: 2)
!386 = !DILocation(line: 0, scope: !137, inlinedAt: !387)
!387 = distinct !DILocation(line: 150, column: 9, scope: !371)
!388 = !DILocation(line: 68, column: 16, scope: !137, inlinedAt: !387, atomGroup: 1, atomRank: 2)
!389 = !DILocation(line: 68, column: 10, scope: !137, inlinedAt: !387)
!390 = !DILocation(line: 68, column: 14, scope: !137, inlinedAt: !387, atomGroup: 1, atomRank: 1)
!391 = !DILocation(line: 69, column: 19, scope: !137, inlinedAt: !387, atomGroup: 2, atomRank: 2)
!392 = !DILocation(line: 69, column: 10, scope: !137, inlinedAt: !387)
!393 = !DILocation(line: 69, column: 17, scope: !137, inlinedAt: !387, atomGroup: 2, atomRank: 1)
!394 = !DILocation(line: 0, scope: !93, inlinedAt: !395)
!395 = distinct !DILocation(line: 151, column: 9, scope: !371)
!396 = !DILocation(line: 52, column: 10, scope: !93, inlinedAt: !395)
!397 = !DILocation(line: 52, column: 13, scope: !93, inlinedAt: !395, atomGroup: 1, atomRank: 1)
!398 = !DILocation(line: 53, column: 15, scope: !93, inlinedAt: !395, atomGroup: 2, atomRank: 2)
!399 = !DILocation(line: 53, column: 10, scope: !93, inlinedAt: !395)
!400 = !DILocation(line: 53, column: 13, scope: !93, inlinedAt: !395, atomGroup: 2, atomRank: 1)
!401 = !DILocation(line: 54, column: 10, scope: !93, inlinedAt: !395)
!402 = !DILocation(line: 54, column: 13, scope: !93, inlinedAt: !395, atomGroup: 3, atomRank: 1)
!403 = !DILocation(line: 55, column: 10, scope: !93, inlinedAt: !395)
!404 = !DILocation(line: 55, column: 13, scope: !93, inlinedAt: !395, atomGroup: 4, atomRank: 1)
!405 = !DILocation(line: 0, scope: !116, inlinedAt: !406)
!406 = distinct !DILocation(line: 152, column: 9, scope: !371)
!407 = !DILocation(line: 60, column: 10, scope: !116, inlinedAt: !406)
!408 = !DILocation(line: 60, column: 13, scope: !116, inlinedAt: !406, atomGroup: 1, atomRank: 1)
!409 = !DILocation(line: 61, column: 10, scope: !116, inlinedAt: !406)
!410 = !DILocation(line: 61, column: 13, scope: !116, inlinedAt: !406, atomGroup: 2, atomRank: 1)
!411 = !DILocation(line: 62, column: 10, scope: !116, inlinedAt: !406)
!412 = !DILocation(line: 62, column: 13, scope: !116, inlinedAt: !406, atomGroup: 3, atomRank: 1)
!413 = !DILocation(line: 63, column: 10, scope: !116, inlinedAt: !406)
!414 = !DILocation(line: 63, column: 13, scope: !116, inlinedAt: !406, atomGroup: 4, atomRank: 1)
!415 = !DILocation(line: 0, scope: !152, inlinedAt: !416)
!416 = distinct !DILocation(line: 153, column: 9, scope: !371)
!417 = !DILocation(line: 74, column: 10, scope: !152, inlinedAt: !416)
!418 = !DILocation(line: 74, column: 12, scope: !152, inlinedAt: !416, atomGroup: 1, atomRank: 1)
!419 = !DILocation(line: 75, column: 10, scope: !152, inlinedAt: !416)
!420 = !DILocation(line: 75, column: 12, scope: !152, inlinedAt: !416, atomGroup: 2, atomRank: 1)
!421 = !DILocation(line: 76, column: 10, scope: !152, inlinedAt: !416)
!422 = !DILocation(line: 76, column: 12, scope: !152, inlinedAt: !416, atomGroup: 3, atomRank: 1)
!423 = !DILocation(line: 77, column: 10, scope: !152, inlinedAt: !416)
!424 = !DILocation(line: 77, column: 12, scope: !152, inlinedAt: !416, atomGroup: 4, atomRank: 1)
!425 = !DILocation(line: 154, column: 5, scope: !371)
!426 = !DILocation(line: 155, column: 1, scope: !330, atomGroup: 5, atomRank: 1)
!427 = distinct !DISubprogram(name: "HudRes_UploadTex", scope: !22, file: !22, line: 160, type: !428, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !430, keyInstructions: true)
!428 = !DISubroutineType(types: !429)
!429 = !{null, !333, !6, !6, !6, !6}
!430 = !{!431, !432, !433, !434, !435, !436, !440, !441, !442, !443, !448, !451}
!431 = !DILocalVariable(name: "res", arg: 1, scope: !427, file: !22, line: 160, type: !333)
!432 = !DILocalVariable(name: "tex", arg: 2, scope: !427, file: !22, line: 160, type: !6)
!433 = !DILocalVariable(name: "sub", arg: 3, scope: !427, file: !22, line: 160, type: !6)
!434 = !DILocalVariable(name: "tbp", arg: 4, scope: !427, file: !22, line: 160, type: !6)
!435 = !DILocalVariable(name: "cbp", arg: 5, scope: !427, file: !22, line: 160, type: !6)
!436 = !DILocalVariable(name: "pkt", scope: !427, file: !22, line: 161, type: !437)
!437 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 384, elements: !438)
!438 = !{!439}
!439 = !DISubrange(count: 12)
!440 = !DILocalVariable(name: "t", scope: !427, file: !22, line: 165, type: !343)
!441 = !DILocalVariable(name: "imageWidth", scope: !427, file: !22, line: 166, type: !6)
!442 = !DILocalVariable(name: "clutWidth", scope: !427, file: !22, line: 167, type: !6)
!443 = !DILocalVariable(name: "block", scope: !444, file: !22, line: 172, type: !6)
!444 = distinct !DILexicalBlock(scope: !445, file: !22, line: 171, column: 32)
!445 = distinct !DILexicalBlock(scope: !446, file: !22, line: 171, column: 13)
!446 = distinct !DILexicalBlock(scope: !447, file: !22, line: 169, column: 19)
!447 = distinct !DILexicalBlock(scope: !427, file: !22, line: 169, column: 9)
!448 = !DILocalVariable(name: "block", scope: !449, file: !22, line: 180, type: !6)
!449 = distinct !DILexicalBlock(scope: !450, file: !22, line: 179, column: 31)
!450 = distinct !DILexicalBlock(scope: !446, file: !22, line: 179, column: 13)
!451 = !DILocalVariable(name: "block", scope: !452, file: !22, line: 192, type: !6)
!452 = distinct !DILexicalBlock(scope: !453, file: !22, line: 191, column: 31)
!453 = distinct !DILexicalBlock(scope: !454, file: !22, line: 191, column: 13)
!454 = distinct !DILexicalBlock(scope: !455, file: !22, line: 189, column: 19)
!455 = distinct !DILexicalBlock(scope: !427, file: !22, line: 189, column: 9)
!456 = distinct !DIAssignID()
!457 = !DILocation(line: 0, scope: !427)
!458 = !DILocation(line: 161, column: 5, scope: !427)
!459 = !DILocation(line: 161, column: 9, scope: !427, atomGroup: 1, atomRank: 1)
!460 = distinct !DIAssignID()
!461 = distinct !DIAssignID()
!462 = !DILocation(line: 161, column: 9, scope: !427)
!463 = distinct !DIAssignID()
!464 = distinct !DIAssignID()
!465 = distinct !DIAssignID()
!466 = distinct !DIAssignID()
!467 = distinct !DIAssignID()
!468 = !DILocation(line: 165, column: 40, scope: !427)
!469 = !DILocation(line: 165, column: 35, scope: !427, atomGroup: 2, atomRank: 2)
!470 = !DILocation(line: 166, column: 25, scope: !427)
!471 = !DILocation(line: 166, column: 25, scope: !427, atomGroup: 3, atomRank: 2)
!472 = !DILocation(line: 167, column: 24, scope: !427)
!473 = !DILocation(line: 167, column: 24, scope: !427, atomGroup: 4, atomRank: 2)
!474 = !DILocation(line: 169, column: 13, scope: !447)
!475 = !DILocation(line: 169, column: 10, scope: !447, atomGroup: 5, atomRank: 2)
!476 = !DILocation(line: 169, column: 9, scope: !447, atomGroup: 5, atomRank: 1)
!477 = !DILocation(line: 170, column: 17, scope: !446, atomGroup: 6, atomRank: 1)
!478 = !DILocation(line: 171, column: 16, scope: !445)
!479 = !DILocation(line: 171, column: 26, scope: !445, atomGroup: 7, atomRank: 2)
!480 = !DILocation(line: 171, column: 26, scope: !445, atomGroup: 7, atomRank: 1)
!481 = !DILocation(line: 172, column: 28, scope: !444)
!482 = !DILocation(line: 172, column: 39, scope: !444, atomGroup: 8, atomRank: 2)
!483 = !DILocation(line: 0, scope: !444)
!484 = !DILocation(line: 174, column: 24, scope: !444)
!485 = !DILocation(line: 174, column: 37, scope: !444)
!486 = !DILocation(line: 174, column: 47, scope: !444)
!487 = !DILocation(line: 174, column: 65, scope: !444)
!488 = !DILocation(line: 174, column: 44, scope: !444, atomGroup: 9, atomRank: 3)
!489 = distinct !DIAssignID()
!490 = !DILocation(line: 175, column: 73, scope: !444, atomGroup: 10, atomRank: 3)
!491 = !DILocation(line: 175, column: 22, scope: !444, atomGroup: 10, atomRank: 2)
!492 = !DILocation(line: 175, column: 13, scope: !444)
!493 = !DILocation(line: 175, column: 20, scope: !444, atomGroup: 10, atomRank: 1)
!494 = distinct !DIAssignID()
!495 = !DILocation(line: 176, column: 13, scope: !444)
!496 = !DILocation(line: 177, column: 27, scope: !444)
!497 = !DILocation(line: 177, column: 24, scope: !444)
!498 = !DILocation(line: 177, column: 37, scope: !444)
!499 = !DILocation(line: 177, column: 13, scope: !444)
!500 = !DILocation(line: 178, column: 9, scope: !444)
!501 = !DILocation(line: 179, column: 16, scope: !450)
!502 = !DILocation(line: 179, column: 25, scope: !450, atomGroup: 11, atomRank: 2)
!503 = !DILocation(line: 179, column: 25, scope: !450, atomGroup: 11, atomRank: 1)
!504 = !DILocation(line: 180, column: 28, scope: !449)
!505 = !DILocation(line: 180, column: 38, scope: !449, atomGroup: 12, atomRank: 2)
!506 = !DILocation(line: 0, scope: !449)
!507 = !DILocation(line: 182, column: 24, scope: !449)
!508 = !DILocation(line: 182, column: 37, scope: !449)
!509 = !DILocation(line: 182, column: 47, scope: !449)
!510 = !DILocation(line: 182, column: 64, scope: !449)
!511 = !DILocation(line: 182, column: 44, scope: !449, atomGroup: 13, atomRank: 3)
!512 = !DILocation(line: 182, column: 13, scope: !449)
!513 = !DILocation(line: 182, column: 20, scope: !449, atomGroup: 13, atomRank: 1)
!514 = distinct !DIAssignID()
!515 = !DILocation(line: 183, column: 72, scope: !449, atomGroup: 14, atomRank: 3)
!516 = !DILocation(line: 183, column: 22, scope: !449, atomGroup: 14, atomRank: 2)
!517 = !DILocation(line: 183, column: 13, scope: !449)
!518 = !DILocation(line: 183, column: 20, scope: !449, atomGroup: 14, atomRank: 1)
!519 = distinct !DIAssignID()
!520 = !DILocation(line: 184, column: 13, scope: !449)
!521 = !DILocation(line: 185, column: 27, scope: !449)
!522 = !DILocation(line: 185, column: 24, scope: !449)
!523 = !DILocation(line: 185, column: 36, scope: !449)
!524 = !DILocation(line: 185, column: 13, scope: !449)
!525 = !DILocation(line: 186, column: 9, scope: !449)
!526 = !DILocation(line: 188, column: 15, scope: !427)
!527 = !DILocation(line: 188, column: 10, scope: !427, atomGroup: 15, atomRank: 2)
!528 = !DILocation(line: 189, column: 13, scope: !455)
!529 = !DILocation(line: 189, column: 10, scope: !455, atomGroup: 16, atomRank: 2)
!530 = !DILocation(line: 189, column: 9, scope: !455, atomGroup: 16, atomRank: 1)
!531 = !DILocation(line: 190, column: 17, scope: !454, atomGroup: 17, atomRank: 1)
!532 = !DILocation(line: 191, column: 16, scope: !453)
!533 = !DILocation(line: 191, column: 25, scope: !453, atomGroup: 18, atomRank: 2)
!534 = !DILocation(line: 191, column: 25, scope: !453, atomGroup: 18, atomRank: 1)
!535 = !DILocation(line: 192, column: 28, scope: !452)
!536 = !DILocation(line: 192, column: 38, scope: !452, atomGroup: 19, atomRank: 2)
!537 = !DILocation(line: 0, scope: !452)
!538 = !DILocation(line: 194, column: 24, scope: !452)
!539 = !DILocation(line: 194, column: 37, scope: !452)
!540 = !DILocation(line: 194, column: 47, scope: !452)
!541 = !DILocation(line: 194, column: 64, scope: !452)
!542 = !DILocation(line: 194, column: 44, scope: !452, atomGroup: 20, atomRank: 3)
!543 = !DILocation(line: 194, column: 13, scope: !452)
!544 = !DILocation(line: 194, column: 20, scope: !452, atomGroup: 20, atomRank: 1)
!545 = distinct !DIAssignID()
!546 = !DILocation(line: 195, column: 72, scope: !452, atomGroup: 21, atomRank: 3)
!547 = !DILocation(line: 195, column: 22, scope: !452, atomGroup: 21, atomRank: 2)
!548 = !DILocation(line: 195, column: 13, scope: !452)
!549 = !DILocation(line: 195, column: 20, scope: !452, atomGroup: 21, atomRank: 1)
!550 = distinct !DIAssignID()
!551 = !DILocation(line: 196, column: 13, scope: !452)
!552 = !DILocation(line: 197, column: 27, scope: !452)
!553 = !DILocation(line: 197, column: 24, scope: !452)
!554 = !DILocation(line: 197, column: 36, scope: !452)
!555 = !DILocation(line: 197, column: 13, scope: !452)
!556 = !DILocation(line: 198, column: 9, scope: !452)
!557 = !DILocation(line: 200, column: 1, scope: !427)
!558 = !DILocation(line: 200, column: 1, scope: !427, atomGroup: 22, atomRank: 1)
!559 = !DISubprogram(name: "Dma_AddData", scope: !560, file: !560, line: 120, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!560 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!561 = !DISubroutineType(types: !562)
!562 = !{null, !199, !6}
!563 = !DISubprogram(name: "Dma_AddRef", scope: !560, file: !560, line: 121, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!564 = distinct !DISubprogram(name: "HudSprite_DrawAlphaClear", scope: !22, file: !22, line: 210, type: !247, scopeLine: 210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !565, keyInstructions: true)
!565 = !{!566, !567, !571}
!566 = !DILocalVariable(name: "spr", arg: 1, scope: !564, file: !22, line: 210, type: !39)
!567 = !DILocalVariable(name: "v", scope: !564, file: !22, line: 211, type: !568)
!568 = !DICompositeType(tag: DW_TAG_array_type, baseType: !275, size: 512, elements: !569)
!569 = !{!570, !570}
!570 = !DISubrange(count: 4)
!571 = !DILocalVariable(name: "p", scope: !564, file: !22, line: 212, type: !572)
!572 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!573 = distinct !DIAssignID()
!574 = !DILocation(line: 0, scope: !564)
!575 = !DILocation(line: 211, column: 5, scope: !564)
!576 = !DILocation(line: 214, column: 20, scope: !564)
!577 = !DILocation(line: 214, column: 20, scope: !564, atomGroup: 1, atomRank: 3)
!578 = !DILocation(line: 214, column: 15, scope: !564, atomGroup: 1, atomRank: 2)
!579 = !DILocation(line: 214, column: 13, scope: !564, atomGroup: 1, atomRank: 1)
!580 = distinct !DIAssignID()
!581 = !DILocation(line: 215, column: 20, scope: !564)
!582 = !DILocation(line: 215, column: 20, scope: !564, atomGroup: 2, atomRank: 3)
!583 = !DILocation(line: 215, column: 15, scope: !564, atomGroup: 2, atomRank: 2)
!584 = !DILocation(line: 215, column: 5, scope: !564)
!585 = !DILocation(line: 215, column: 13, scope: !564, atomGroup: 2, atomRank: 1)
!586 = distinct !DIAssignID()
!587 = !DILocation(line: 216, column: 5, scope: !564)
!588 = !DILocation(line: 216, column: 13, scope: !564, atomGroup: 3, atomRank: 1)
!589 = distinct !DIAssignID()
!590 = !DILocation(line: 217, column: 20, scope: !564)
!591 = !DILocation(line: 217, column: 20, scope: !564, atomGroup: 4, atomRank: 3)
!592 = !DILocation(line: 217, column: 15, scope: !564, atomGroup: 4, atomRank: 2)
!593 = !DILocation(line: 217, column: 5, scope: !564)
!594 = !DILocation(line: 217, column: 13, scope: !564, atomGroup: 4, atomRank: 1)
!595 = distinct !DIAssignID()
!596 = !DILocation(line: 218, column: 5, scope: !564)
!597 = !DILocation(line: 218, column: 13, scope: !564, atomGroup: 5, atomRank: 1)
!598 = distinct !DIAssignID()
!599 = !DILocation(line: 219, column: 5, scope: !564)
!600 = !DILocation(line: 219, column: 13, scope: !564, atomGroup: 6, atomRank: 1)
!601 = distinct !DIAssignID()
!602 = !DILocation(line: 220, column: 5, scope: !564)
!603 = !DILocation(line: 220, column: 13, scope: !564, atomGroup: 7, atomRank: 1)
!604 = distinct !DIAssignID()
!605 = !DILocation(line: 221, column: 20, scope: !564)
!606 = !DILocation(line: 221, column: 20, scope: !564, atomGroup: 8, atomRank: 3)
!607 = !DILocation(line: 221, column: 15, scope: !564, atomGroup: 8, atomRank: 2)
!608 = !DILocation(line: 221, column: 5, scope: !564)
!609 = !DILocation(line: 221, column: 13, scope: !564, atomGroup: 8, atomRank: 1)
!610 = distinct !DIAssignID()
!611 = !DILocation(line: 222, column: 5, scope: !564)
!612 = !DILocation(line: 222, column: 13, scope: !564, atomGroup: 9, atomRank: 1)
!613 = distinct !DIAssignID()
!614 = !DILocation(line: 223, column: 5, scope: !564)
!615 = !DILocation(line: 223, column: 13, scope: !564, atomGroup: 10, atomRank: 1)
!616 = distinct !DIAssignID()
!617 = !DILocation(line: 224, column: 5, scope: !564)
!618 = !DILocation(line: 224, column: 13, scope: !564, atomGroup: 11, atomRank: 1)
!619 = distinct !DIAssignID()
!620 = !DILocation(line: 225, column: 5, scope: !564)
!621 = !DILocation(line: 225, column: 13, scope: !564, atomGroup: 12, atomRank: 1)
!622 = distinct !DIAssignID()
!623 = !DILocation(line: 226, column: 5, scope: !564)
!624 = !DILocation(line: 227, column: 5, scope: !564)
!625 = !DILocation(line: 228, column: 5, scope: !564)
!626 = !DILocation(line: 229, column: 5, scope: !564)
!627 = !DILocation(line: 230, column: 28, scope: !564)
!628 = !DILocation(line: 230, column: 15, scope: !564, atomGroup: 13, atomRank: 3)
!629 = !DILocation(line: 230, column: 15, scope: !564, atomGroup: 13, atomRank: 2)
!630 = !DILocation(line: 230, column: 13, scope: !564, atomGroup: 13, atomRank: 1)
!631 = distinct !DIAssignID()
!632 = !DILocation(line: 231, column: 28, scope: !564)
!633 = !DILocation(line: 231, column: 15, scope: !564, atomGroup: 14, atomRank: 3)
!634 = !DILocation(line: 231, column: 15, scope: !564, atomGroup: 14, atomRank: 2)
!635 = !DILocation(line: 231, column: 13, scope: !564, atomGroup: 14, atomRank: 1)
!636 = distinct !DIAssignID()
!637 = !DILocation(line: 232, column: 28, scope: !564)
!638 = !DILocation(line: 232, column: 15, scope: !564, atomGroup: 15, atomRank: 3)
!639 = !DILocation(line: 232, column: 15, scope: !564, atomGroup: 15, atomRank: 2)
!640 = !DILocation(line: 232, column: 13, scope: !564, atomGroup: 15, atomRank: 1)
!641 = distinct !DIAssignID()
!642 = !DILocation(line: 233, column: 28, scope: !564)
!643 = !DILocation(line: 233, column: 15, scope: !564, atomGroup: 16, atomRank: 3)
!644 = !DILocation(line: 233, column: 15, scope: !564, atomGroup: 16, atomRank: 2)
!645 = !DILocation(line: 233, column: 13, scope: !564, atomGroup: 16, atomRank: 1)
!646 = distinct !DIAssignID()
!647 = !DILocation(line: 234, column: 9, scope: !564, atomGroup: 17, atomRank: 3)
!648 = !DILocation(line: 234, column: 9, scope: !564, atomGroup: 17, atomRank: 2)
!649 = !DILocation(line: 235, column: 10, scope: !564, atomGroup: 18, atomRank: 1)
!650 = !DILocation(line: 236, column: 5, scope: !564)
!651 = !DILocation(line: 236, column: 10, scope: !564, atomGroup: 19, atomRank: 1)
!652 = !DILocation(line: 237, column: 7, scope: !564, atomGroup: 20, atomRank: 2)
!653 = !DILocation(line: 238, column: 10, scope: !564, atomGroup: 21, atomRank: 1)
!654 = !DILocation(line: 239, column: 5, scope: !564)
!655 = !DILocation(line: 239, column: 10, scope: !564, atomGroup: 22, atomRank: 1)
!656 = !DILocation(line: 240, column: 7, scope: !564, atomGroup: 23, atomRank: 2)
!657 = !DILocation(line: 241, column: 10, scope: !564, atomGroup: 24, atomRank: 1)
!658 = !DILocation(line: 242, column: 5, scope: !564)
!659 = !DILocation(line: 242, column: 10, scope: !564, atomGroup: 25, atomRank: 1)
!660 = !DILocation(line: 243, column: 7, scope: !564, atomGroup: 26, atomRank: 2)
!661 = !DILocation(line: 244, column: 10, scope: !564, atomGroup: 27, atomRank: 1)
!662 = !DILocation(line: 245, column: 5, scope: !564)
!663 = !DILocation(line: 245, column: 10, scope: !564, atomGroup: 28, atomRank: 1)
!664 = !DILocation(line: 246, column: 7, scope: !564, atomGroup: 29, atomRank: 2)
!665 = !DILocation(line: 247, column: 10, scope: !564, atomGroup: 30, atomRank: 1)
!666 = !DILocation(line: 248, column: 5, scope: !564)
!667 = !DILocation(line: 248, column: 10, scope: !564, atomGroup: 31, atomRank: 1)
!668 = !DILocation(line: 249, column: 7, scope: !564, atomGroup: 32, atomRank: 2)
!669 = !DILocation(line: 250, column: 10, scope: !564, atomGroup: 33, atomRank: 1)
!670 = !DILocation(line: 251, column: 5, scope: !564)
!671 = !DILocation(line: 251, column: 10, scope: !564, atomGroup: 34, atomRank: 1)
!672 = !DILocation(line: 252, column: 7, scope: !564, atomGroup: 35, atomRank: 2)
!673 = !DILocation(line: 253, column: 10, scope: !564, atomGroup: 36, atomRank: 1)
!674 = !DILocation(line: 254, column: 5, scope: !564)
!675 = !DILocation(line: 254, column: 10, scope: !564, atomGroup: 37, atomRank: 1)
!676 = !DILocation(line: 255, column: 7, scope: !564, atomGroup: 38, atomRank: 2)
!677 = !DILocation(line: 256, column: 20, scope: !564)
!678 = !DILocation(line: 256, column: 15, scope: !564)
!679 = !DILocation(line: 256, column: 30, scope: !564)
!680 = !DILocation(line: 256, column: 36, scope: !564)
!681 = !DILocation(line: 256, column: 13, scope: !564)
!682 = !DILocation(line: 256, column: 74, scope: !564)
!683 = !DILocation(line: 256, column: 69, scope: !564)
!684 = !DILocation(line: 256, column: 56, scope: !564)
!685 = !DILocation(line: 256, column: 85, scope: !564)
!686 = !DILocation(line: 256, column: 91, scope: !564)
!687 = !DILocation(line: 256, column: 49, scope: !564)
!688 = !DILocation(line: 256, column: 101, scope: !564)
!689 = !DILocation(line: 256, column: 46, scope: !564, atomGroup: 39, atomRank: 2)
!690 = !DILocation(line: 256, column: 10, scope: !564, atomGroup: 39, atomRank: 1)
!691 = !DILocation(line: 257, column: 20, scope: !564)
!692 = !DILocation(line: 257, column: 15, scope: !564)
!693 = !DILocation(line: 257, column: 30, scope: !564)
!694 = !DILocation(line: 257, column: 36, scope: !564)
!695 = !DILocation(line: 257, column: 13, scope: !564)
!696 = !DILocation(line: 257, column: 74, scope: !564)
!697 = !DILocation(line: 257, column: 69, scope: !564)
!698 = !DILocation(line: 257, column: 56, scope: !564)
!699 = !DILocation(line: 257, column: 85, scope: !564)
!700 = !DILocation(line: 257, column: 91, scope: !564)
!701 = !DILocation(line: 257, column: 49, scope: !564)
!702 = !DILocation(line: 257, column: 101, scope: !564)
!703 = !DILocation(line: 257, column: 46, scope: !564, atomGroup: 40, atomRank: 2)
!704 = !DILocation(line: 257, column: 5, scope: !564)
!705 = !DILocation(line: 257, column: 10, scope: !564, atomGroup: 40, atomRank: 1)
!706 = !DILocation(line: 258, column: 7, scope: !564, atomGroup: 41, atomRank: 2)
!707 = !DILocation(line: 259, column: 20, scope: !564)
!708 = !DILocation(line: 259, column: 15, scope: !564)
!709 = !DILocation(line: 259, column: 30, scope: !564)
!710 = !DILocation(line: 259, column: 36, scope: !564)
!711 = !DILocation(line: 259, column: 13, scope: !564)
!712 = !DILocation(line: 259, column: 74, scope: !564)
!713 = !DILocation(line: 259, column: 69, scope: !564)
!714 = !DILocation(line: 259, column: 56, scope: !564)
!715 = !DILocation(line: 259, column: 85, scope: !564)
!716 = !DILocation(line: 259, column: 91, scope: !564)
!717 = !DILocation(line: 259, column: 49, scope: !564)
!718 = !DILocation(line: 259, column: 101, scope: !564)
!719 = !DILocation(line: 259, column: 46, scope: !564, atomGroup: 42, atomRank: 2)
!720 = !DILocation(line: 259, column: 10, scope: !564, atomGroup: 42, atomRank: 1)
!721 = !DILocation(line: 260, column: 20, scope: !564)
!722 = !DILocation(line: 260, column: 15, scope: !564)
!723 = !DILocation(line: 260, column: 30, scope: !564)
!724 = !DILocation(line: 260, column: 36, scope: !564)
!725 = !DILocation(line: 260, column: 13, scope: !564)
!726 = !DILocation(line: 260, column: 74, scope: !564)
!727 = !DILocation(line: 260, column: 69, scope: !564)
!728 = !DILocation(line: 260, column: 56, scope: !564)
!729 = !DILocation(line: 260, column: 85, scope: !564)
!730 = !DILocation(line: 260, column: 91, scope: !564)
!731 = !DILocation(line: 260, column: 49, scope: !564)
!732 = !DILocation(line: 260, column: 101, scope: !564)
!733 = !DILocation(line: 260, column: 46, scope: !564, atomGroup: 43, atomRank: 2)
!734 = !DILocation(line: 260, column: 5, scope: !564)
!735 = !DILocation(line: 260, column: 10, scope: !564, atomGroup: 43, atomRank: 1)
!736 = !DILocation(line: 261, column: 7, scope: !564, atomGroup: 44, atomRank: 2)
!737 = !DILocation(line: 262, column: 19, scope: !564)
!738 = !DILocation(line: 262, column: 5, scope: !564)
!739 = !DILocation(line: 263, column: 1, scope: !564)
!740 = !DILocation(line: 263, column: 1, scope: !564, atomGroup: 45, atomRank: 1)
!741 = !DISubprogram(name: "Vu0Cur_MulVec4", scope: !22, file: !22, line: 25, type: !742, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = !DISubroutineType(types: !743)
!743 = !{null, !744, !744}
!744 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !275, size: 64)
!745 = !DISubprogram(name: "Sprite_ConvY", scope: !746, file: !746, line: 42, type: !747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!746 = !DIFile(filename: "include/sys/sprite.h", directory: "/src")
!747 = !DISubroutineType(types: !748)
!748 = !{!6, !6}
!749 = !DISubprogram(name: "Dma_BeginDirect", scope: !560, file: !560, line: 125, type: !750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!750 = !DISubroutineType(types: !751)
!751 = !{!752}
!752 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!753 = !DISubprogram(name: "Dma_EndDirect", scope: !560, file: !560, line: 126, type: !754, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!754 = !DISubroutineType(types: !755)
!755 = !{null, !752}
!756 = distinct !DISubprogram(name: "HudSprite_DrawAlphaSet", scope: !22, file: !22, line: 266, type: !247, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !757, keyInstructions: true)
!757 = !{!758, !759, !760}
!758 = !DILocalVariable(name: "spr", arg: 1, scope: !756, file: !22, line: 266, type: !39)
!759 = !DILocalVariable(name: "v", scope: !756, file: !22, line: 267, type: !568)
!760 = !DILocalVariable(name: "p", scope: !756, file: !22, line: 268, type: !572)
!761 = distinct !DIAssignID()
!762 = !DILocation(line: 0, scope: !756)
!763 = !DILocation(line: 267, column: 5, scope: !756)
!764 = !DILocation(line: 270, column: 20, scope: !756)
!765 = !DILocation(line: 270, column: 20, scope: !756, atomGroup: 1, atomRank: 3)
!766 = !DILocation(line: 270, column: 15, scope: !756, atomGroup: 1, atomRank: 2)
!767 = !DILocation(line: 270, column: 13, scope: !756, atomGroup: 1, atomRank: 1)
!768 = distinct !DIAssignID()
!769 = !DILocation(line: 271, column: 20, scope: !756)
!770 = !DILocation(line: 271, column: 20, scope: !756, atomGroup: 2, atomRank: 3)
!771 = !DILocation(line: 271, column: 15, scope: !756, atomGroup: 2, atomRank: 2)
!772 = !DILocation(line: 271, column: 5, scope: !756)
!773 = !DILocation(line: 271, column: 13, scope: !756, atomGroup: 2, atomRank: 1)
!774 = distinct !DIAssignID()
!775 = !DILocation(line: 272, column: 5, scope: !756)
!776 = !DILocation(line: 272, column: 13, scope: !756, atomGroup: 3, atomRank: 1)
!777 = distinct !DIAssignID()
!778 = !DILocation(line: 273, column: 20, scope: !756)
!779 = !DILocation(line: 273, column: 20, scope: !756, atomGroup: 4, atomRank: 3)
!780 = !DILocation(line: 273, column: 15, scope: !756, atomGroup: 4, atomRank: 2)
!781 = !DILocation(line: 273, column: 5, scope: !756)
!782 = !DILocation(line: 273, column: 13, scope: !756, atomGroup: 4, atomRank: 1)
!783 = distinct !DIAssignID()
!784 = !DILocation(line: 274, column: 5, scope: !756)
!785 = !DILocation(line: 274, column: 13, scope: !756, atomGroup: 5, atomRank: 1)
!786 = distinct !DIAssignID()
!787 = !DILocation(line: 275, column: 5, scope: !756)
!788 = !DILocation(line: 275, column: 13, scope: !756, atomGroup: 6, atomRank: 1)
!789 = distinct !DIAssignID()
!790 = !DILocation(line: 276, column: 5, scope: !756)
!791 = !DILocation(line: 276, column: 13, scope: !756, atomGroup: 7, atomRank: 1)
!792 = distinct !DIAssignID()
!793 = !DILocation(line: 277, column: 20, scope: !756)
!794 = !DILocation(line: 277, column: 20, scope: !756, atomGroup: 8, atomRank: 3)
!795 = !DILocation(line: 277, column: 15, scope: !756, atomGroup: 8, atomRank: 2)
!796 = !DILocation(line: 277, column: 5, scope: !756)
!797 = !DILocation(line: 277, column: 13, scope: !756, atomGroup: 8, atomRank: 1)
!798 = distinct !DIAssignID()
!799 = !DILocation(line: 278, column: 5, scope: !756)
!800 = !DILocation(line: 278, column: 13, scope: !756, atomGroup: 9, atomRank: 1)
!801 = distinct !DIAssignID()
!802 = !DILocation(line: 279, column: 5, scope: !756)
!803 = !DILocation(line: 279, column: 13, scope: !756, atomGroup: 10, atomRank: 1)
!804 = distinct !DIAssignID()
!805 = !DILocation(line: 280, column: 5, scope: !756)
!806 = !DILocation(line: 280, column: 13, scope: !756, atomGroup: 11, atomRank: 1)
!807 = distinct !DIAssignID()
!808 = !DILocation(line: 281, column: 5, scope: !756)
!809 = !DILocation(line: 281, column: 13, scope: !756, atomGroup: 12, atomRank: 1)
!810 = distinct !DIAssignID()
!811 = !DILocation(line: 282, column: 5, scope: !756)
!812 = !DILocation(line: 283, column: 5, scope: !756)
!813 = !DILocation(line: 284, column: 5, scope: !756)
!814 = !DILocation(line: 285, column: 5, scope: !756)
!815 = !DILocation(line: 286, column: 28, scope: !756)
!816 = !DILocation(line: 286, column: 15, scope: !756, atomGroup: 13, atomRank: 3)
!817 = !DILocation(line: 286, column: 15, scope: !756, atomGroup: 13, atomRank: 2)
!818 = !DILocation(line: 286, column: 13, scope: !756, atomGroup: 13, atomRank: 1)
!819 = distinct !DIAssignID()
!820 = !DILocation(line: 287, column: 28, scope: !756)
!821 = !DILocation(line: 287, column: 15, scope: !756, atomGroup: 14, atomRank: 3)
!822 = !DILocation(line: 287, column: 15, scope: !756, atomGroup: 14, atomRank: 2)
!823 = !DILocation(line: 287, column: 13, scope: !756, atomGroup: 14, atomRank: 1)
!824 = distinct !DIAssignID()
!825 = !DILocation(line: 288, column: 28, scope: !756)
!826 = !DILocation(line: 288, column: 15, scope: !756, atomGroup: 15, atomRank: 3)
!827 = !DILocation(line: 288, column: 15, scope: !756, atomGroup: 15, atomRank: 2)
!828 = !DILocation(line: 288, column: 13, scope: !756, atomGroup: 15, atomRank: 1)
!829 = distinct !DIAssignID()
!830 = !DILocation(line: 289, column: 28, scope: !756)
!831 = !DILocation(line: 289, column: 15, scope: !756, atomGroup: 16, atomRank: 3)
!832 = !DILocation(line: 289, column: 15, scope: !756, atomGroup: 16, atomRank: 2)
!833 = !DILocation(line: 289, column: 13, scope: !756, atomGroup: 16, atomRank: 1)
!834 = distinct !DIAssignID()
!835 = !DILocation(line: 290, column: 9, scope: !756, atomGroup: 17, atomRank: 3)
!836 = !DILocation(line: 290, column: 9, scope: !756, atomGroup: 17, atomRank: 2)
!837 = !DILocation(line: 291, column: 10, scope: !756, atomGroup: 18, atomRank: 1)
!838 = !DILocation(line: 292, column: 5, scope: !756)
!839 = !DILocation(line: 292, column: 10, scope: !756, atomGroup: 19, atomRank: 1)
!840 = !DILocation(line: 293, column: 7, scope: !756, atomGroup: 20, atomRank: 2)
!841 = !DILocation(line: 294, column: 10, scope: !756, atomGroup: 21, atomRank: 1)
!842 = !DILocation(line: 295, column: 5, scope: !756)
!843 = !DILocation(line: 295, column: 10, scope: !756, atomGroup: 22, atomRank: 1)
!844 = !DILocation(line: 296, column: 7, scope: !756, atomGroup: 23, atomRank: 2)
!845 = !DILocation(line: 297, column: 10, scope: !756, atomGroup: 24, atomRank: 1)
!846 = !DILocation(line: 298, column: 5, scope: !756)
!847 = !DILocation(line: 298, column: 10, scope: !756, atomGroup: 25, atomRank: 1)
!848 = !DILocation(line: 299, column: 7, scope: !756, atomGroup: 26, atomRank: 2)
!849 = !DILocation(line: 300, column: 10, scope: !756, atomGroup: 27, atomRank: 1)
!850 = !DILocation(line: 301, column: 5, scope: !756)
!851 = !DILocation(line: 301, column: 10, scope: !756, atomGroup: 28, atomRank: 1)
!852 = !DILocation(line: 302, column: 7, scope: !756, atomGroup: 29, atomRank: 2)
!853 = !DILocation(line: 303, column: 10, scope: !756, atomGroup: 30, atomRank: 1)
!854 = !DILocation(line: 304, column: 5, scope: !756)
!855 = !DILocation(line: 304, column: 10, scope: !756, atomGroup: 31, atomRank: 1)
!856 = !DILocation(line: 305, column: 7, scope: !756, atomGroup: 32, atomRank: 2)
!857 = !DILocation(line: 306, column: 10, scope: !756, atomGroup: 33, atomRank: 1)
!858 = !DILocation(line: 307, column: 5, scope: !756)
!859 = !DILocation(line: 307, column: 10, scope: !756, atomGroup: 34, atomRank: 1)
!860 = !DILocation(line: 308, column: 7, scope: !756, atomGroup: 35, atomRank: 2)
!861 = !DILocation(line: 309, column: 10, scope: !756, atomGroup: 36, atomRank: 1)
!862 = !DILocation(line: 310, column: 5, scope: !756)
!863 = !DILocation(line: 310, column: 10, scope: !756, atomGroup: 37, atomRank: 1)
!864 = !DILocation(line: 311, column: 7, scope: !756, atomGroup: 38, atomRank: 2)
!865 = !DILocation(line: 312, column: 20, scope: !756)
!866 = !DILocation(line: 312, column: 15, scope: !756)
!867 = !DILocation(line: 312, column: 30, scope: !756)
!868 = !DILocation(line: 312, column: 36, scope: !756)
!869 = !DILocation(line: 312, column: 13, scope: !756)
!870 = !DILocation(line: 312, column: 74, scope: !756)
!871 = !DILocation(line: 312, column: 69, scope: !756)
!872 = !DILocation(line: 312, column: 56, scope: !756)
!873 = !DILocation(line: 312, column: 85, scope: !756)
!874 = !DILocation(line: 312, column: 91, scope: !756)
!875 = !DILocation(line: 312, column: 49, scope: !756)
!876 = !DILocation(line: 312, column: 101, scope: !756)
!877 = !DILocation(line: 312, column: 46, scope: !756, atomGroup: 39, atomRank: 2)
!878 = !DILocation(line: 312, column: 10, scope: !756, atomGroup: 39, atomRank: 1)
!879 = !DILocation(line: 313, column: 20, scope: !756)
!880 = !DILocation(line: 313, column: 15, scope: !756)
!881 = !DILocation(line: 313, column: 30, scope: !756)
!882 = !DILocation(line: 313, column: 36, scope: !756)
!883 = !DILocation(line: 313, column: 13, scope: !756)
!884 = !DILocation(line: 313, column: 74, scope: !756)
!885 = !DILocation(line: 313, column: 69, scope: !756)
!886 = !DILocation(line: 313, column: 56, scope: !756)
!887 = !DILocation(line: 313, column: 85, scope: !756)
!888 = !DILocation(line: 313, column: 91, scope: !756)
!889 = !DILocation(line: 313, column: 49, scope: !756)
!890 = !DILocation(line: 313, column: 101, scope: !756)
!891 = !DILocation(line: 313, column: 46, scope: !756, atomGroup: 40, atomRank: 2)
!892 = !DILocation(line: 313, column: 5, scope: !756)
!893 = !DILocation(line: 313, column: 10, scope: !756, atomGroup: 40, atomRank: 1)
!894 = !DILocation(line: 314, column: 7, scope: !756, atomGroup: 41, atomRank: 2)
!895 = !DILocation(line: 315, column: 20, scope: !756)
!896 = !DILocation(line: 315, column: 15, scope: !756)
!897 = !DILocation(line: 315, column: 30, scope: !756)
!898 = !DILocation(line: 315, column: 36, scope: !756)
!899 = !DILocation(line: 315, column: 13, scope: !756)
!900 = !DILocation(line: 315, column: 74, scope: !756)
!901 = !DILocation(line: 315, column: 69, scope: !756)
!902 = !DILocation(line: 315, column: 56, scope: !756)
!903 = !DILocation(line: 315, column: 85, scope: !756)
!904 = !DILocation(line: 315, column: 91, scope: !756)
!905 = !DILocation(line: 315, column: 49, scope: !756)
!906 = !DILocation(line: 315, column: 101, scope: !756)
!907 = !DILocation(line: 315, column: 46, scope: !756, atomGroup: 42, atomRank: 2)
!908 = !DILocation(line: 315, column: 10, scope: !756, atomGroup: 42, atomRank: 1)
!909 = !DILocation(line: 316, column: 20, scope: !756)
!910 = !DILocation(line: 316, column: 15, scope: !756)
!911 = !DILocation(line: 316, column: 30, scope: !756)
!912 = !DILocation(line: 316, column: 36, scope: !756)
!913 = !DILocation(line: 316, column: 13, scope: !756)
!914 = !DILocation(line: 316, column: 74, scope: !756)
!915 = !DILocation(line: 316, column: 69, scope: !756)
!916 = !DILocation(line: 316, column: 56, scope: !756)
!917 = !DILocation(line: 316, column: 85, scope: !756)
!918 = !DILocation(line: 316, column: 91, scope: !756)
!919 = !DILocation(line: 316, column: 49, scope: !756)
!920 = !DILocation(line: 316, column: 101, scope: !756)
!921 = !DILocation(line: 316, column: 46, scope: !756, atomGroup: 43, atomRank: 2)
!922 = !DILocation(line: 316, column: 5, scope: !756)
!923 = !DILocation(line: 316, column: 10, scope: !756, atomGroup: 43, atomRank: 1)
!924 = !DILocation(line: 317, column: 7, scope: !756, atomGroup: 44, atomRank: 2)
!925 = !DILocation(line: 318, column: 19, scope: !756)
!926 = !DILocation(line: 318, column: 5, scope: !756)
!927 = !DILocation(line: 319, column: 1, scope: !756)
!928 = !DILocation(line: 319, column: 1, scope: !756, atomGroup: 45, atomRank: 1)
!929 = distinct !DISubprogram(name: "HudGfx_ClearAlpha", scope: !22, file: !22, line: 323, type: !930, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !932, keyInstructions: true)
!930 = !DISubroutineType(types: !931)
!931 = !{null}
!932 = !{!933, !934, !935, !936}
!933 = !DILocalVariable(name: "p", scope: !929, file: !22, line: 324, type: !572)
!934 = !DILocalVariable(name: "i", scope: !929, file: !22, line: 325, type: !6)
!935 = !DILocalVariable(name: "n", scope: !929, file: !22, line: 326, type: !6)
!936 = !DILocalVariable(name: "tag", scope: !929, file: !22, line: 327, type: !572)
!937 = !DILocation(line: 324, column: 30, scope: !929, atomGroup: 1, atomRank: 3)
!938 = !DILocation(line: 324, column: 30, scope: !929, atomGroup: 1, atomRank: 2)
!939 = !DILocation(line: 0, scope: !929)
!940 = !DILocation(line: 329, column: 10, scope: !929, atomGroup: 2, atomRank: 1)
!941 = !DILocation(line: 330, column: 5, scope: !929)
!942 = !DILocation(line: 330, column: 10, scope: !929, atomGroup: 3, atomRank: 1)
!943 = !DILocation(line: 331, column: 7, scope: !929, atomGroup: 4, atomRank: 2)
!944 = !DILocation(line: 332, column: 10, scope: !929, atomGroup: 5, atomRank: 1)
!945 = !DILocation(line: 333, column: 5, scope: !929)
!946 = !DILocation(line: 333, column: 10, scope: !929, atomGroup: 6, atomRank: 1)
!947 = !DILocation(line: 334, column: 7, scope: !929, atomGroup: 7, atomRank: 2)
!948 = !DILocation(line: 335, column: 10, scope: !929, atomGroup: 8, atomRank: 1)
!949 = !DILocation(line: 336, column: 5, scope: !929)
!950 = !DILocation(line: 336, column: 10, scope: !929, atomGroup: 9, atomRank: 1)
!951 = !DILocation(line: 337, column: 7, scope: !929, atomGroup: 10, atomRank: 2)
!952 = !DILocation(line: 338, column: 10, scope: !929, atomGroup: 11, atomRank: 1)
!953 = !DILocation(line: 339, column: 5, scope: !929)
!954 = !DILocation(line: 339, column: 10, scope: !929, atomGroup: 12, atomRank: 1)
!955 = !DILocation(line: 342, column: 7, scope: !929, atomGroup: 15, atomRank: 2)
!956 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 20, atomRank: 1)
!957 = distinct !DILexicalBlock(scope: !958, file: !22, line: 344, column: 30)
!958 = distinct !DILexicalBlock(scope: !929, file: !22, line: 344, column: 5)
!959 = !DILocation(line: 346, column: 9, scope: !957)
!960 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 21, atomRank: 1)
!961 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 22, atomRank: 2)
!962 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 83, atomRank: 1)
!963 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 84, atomRank: 1)
!964 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 85, atomRank: 2)
!965 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 89, atomRank: 1)
!966 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 90, atomRank: 1)
!967 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 91, atomRank: 2)
!968 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 95, atomRank: 1)
!969 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 96, atomRank: 1)
!970 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 97, atomRank: 2)
!971 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 101, atomRank: 1)
!972 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 102, atomRank: 1)
!973 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 103, atomRank: 2)
!974 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 107, atomRank: 1)
!975 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 108, atomRank: 1)
!976 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 109, atomRank: 2)
!977 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 113, atomRank: 1)
!978 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 114, atomRank: 1)
!979 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 115, atomRank: 2)
!980 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 119, atomRank: 1)
!981 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 120, atomRank: 1)
!982 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 121, atomRank: 2)
!983 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 125, atomRank: 1)
!984 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 126, atomRank: 1)
!985 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 127, atomRank: 2)
!986 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 131, atomRank: 1)
!987 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 132, atomRank: 1)
!988 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 133, atomRank: 2)
!989 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 137, atomRank: 1)
!990 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 138, atomRank: 1)
!991 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 139, atomRank: 2)
!992 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 143, atomRank: 1)
!993 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 144, atomRank: 1)
!994 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 145, atomRank: 2)
!995 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 149, atomRank: 1)
!996 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 150, atomRank: 1)
!997 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 151, atomRank: 2)
!998 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 155, atomRank: 1)
!999 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 156, atomRank: 1)
!1000 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 157, atomRank: 2)
!1001 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 161, atomRank: 1)
!1002 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 162, atomRank: 1)
!1003 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 163, atomRank: 2)
!1004 = !DILocation(line: 345, column: 14, scope: !957, atomGroup: 167, atomRank: 1)
!1005 = !DILocation(line: 346, column: 14, scope: !957, atomGroup: 168, atomRank: 1)
!1006 = !DILocation(line: 347, column: 11, scope: !957, atomGroup: 169, atomRank: 2)
!1007 = !DILocation(line: 340, column: 7, scope: !929, atomGroup: 13, atomRank: 2)
!1008 = !DILocation(line: 350, column: 12, scope: !929, atomGroup: 26, atomRank: 1)
!1009 = !DILocation(line: 351, column: 5, scope: !929)
!1010 = !DILocation(line: 351, column: 12, scope: !929, atomGroup: 27, atomRank: 1)
!1011 = !DILocation(line: 352, column: 10, scope: !929, atomGroup: 28, atomRank: 1)
!1012 = !DILocation(line: 353, column: 5, scope: !929)
!1013 = !DILocation(line: 353, column: 10, scope: !929, atomGroup: 29, atomRank: 1)
!1014 = !DILocation(line: 354, column: 7, scope: !929, atomGroup: 30, atomRank: 2)
!1015 = !DILocation(line: 355, column: 10, scope: !929, atomGroup: 31, atomRank: 1)
!1016 = !DILocation(line: 356, column: 5, scope: !929)
!1017 = !DILocation(line: 356, column: 10, scope: !929, atomGroup: 32, atomRank: 1)
!1018 = !DILocation(line: 357, column: 7, scope: !929, atomGroup: 33, atomRank: 2)
!1019 = !DILocation(line: 358, column: 10, scope: !929, atomGroup: 34, atomRank: 1)
!1020 = !DILocation(line: 359, column: 5, scope: !929)
!1021 = !DILocation(line: 359, column: 10, scope: !929, atomGroup: 35, atomRank: 1)
!1022 = !DILocation(line: 360, column: 7, scope: !929, atomGroup: 36, atomRank: 2)
!1023 = !DILocation(line: 361, column: 19, scope: !929)
!1024 = !DILocation(line: 361, column: 5, scope: !929)
!1025 = !DILocation(line: 362, column: 1, scope: !929, atomGroup: 37, atomRank: 1)
!1026 = distinct !DISubprogram(name: "HudGfx_SetEnv", scope: !22, file: !22, line: 369, type: !930, scopeLine: 369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1027, keyInstructions: true)
!1027 = !{!1028}
!1028 = !DILocalVariable(name: "pkt", scope: !1026, file: !22, line: 370, type: !1029)
!1029 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 2816, elements: !1030)
!1030 = !{!1031}
!1031 = !DISubrange(count: 88)
!1032 = distinct !DIAssignID()
!1033 = !DILocation(line: 0, scope: !1026)
!1034 = !DILocation(line: 370, column: 5, scope: !1026)
!1035 = !DILocation(line: 370, column: 19, scope: !1026, atomGroup: 1, atomRank: 1)
!1036 = distinct !DIAssignID()
!1037 = !DILocation(line: 370, column: 19, scope: !1026)
!1038 = distinct !DIAssignID()
!1039 = distinct !DIAssignID()
!1040 = distinct !DIAssignID()
!1041 = distinct !DIAssignID()
!1042 = distinct !DIAssignID()
!1043 = distinct !DIAssignID()
!1044 = distinct !DIAssignID()
!1045 = !DILocation(line: 373, column: 17, scope: !1026)
!1046 = !DILocation(line: 373, column: 23, scope: !1026)
!1047 = !DILocation(line: 373, column: 10, scope: !1026)
!1048 = !DILocation(line: 373, column: 10, scope: !1026, atomGroup: 1, atomRank: 2)
!1049 = distinct !DIAssignID()
!1050 = distinct !DIAssignID()
!1051 = distinct !DIAssignID()
!1052 = distinct !DIAssignID()
!1053 = distinct !DIAssignID()
!1054 = distinct !DIAssignID()
!1055 = distinct !DIAssignID()
!1056 = distinct !DIAssignID()
!1057 = distinct !DIAssignID()
!1058 = distinct !DIAssignID()
!1059 = distinct !DIAssignID()
!1060 = distinct !DIAssignID()
!1061 = distinct !DIAssignID()
!1062 = distinct !DIAssignID()
!1063 = distinct !DIAssignID()
!1064 = distinct !DIAssignID()
!1065 = distinct !DIAssignID()
!1066 = distinct !DIAssignID()
!1067 = distinct !DIAssignID()
!1068 = distinct !DIAssignID()
!1069 = distinct !DIAssignID()
!1070 = distinct !DIAssignID()
!1071 = distinct !DIAssignID()
!1072 = distinct !DIAssignID()
!1073 = distinct !DIAssignID()
!1074 = distinct !DIAssignID()
!1075 = distinct !DIAssignID()
!1076 = distinct !DIAssignID()
!1077 = distinct !DIAssignID()
!1078 = distinct !DIAssignID()
!1079 = distinct !DIAssignID()
!1080 = distinct !DIAssignID()
!1081 = distinct !DIAssignID()
!1082 = distinct !DIAssignID()
!1083 = distinct !DIAssignID()
!1084 = distinct !DIAssignID()
!1085 = distinct !DIAssignID()
!1086 = distinct !DIAssignID()
!1087 = distinct !DIAssignID()
!1088 = distinct !DIAssignID()
!1089 = distinct !DIAssignID()
!1090 = distinct !DIAssignID()
!1091 = distinct !DIAssignID()
!1092 = distinct !DIAssignID()
!1093 = distinct !DIAssignID()
!1094 = distinct !DIAssignID()
!1095 = distinct !DIAssignID()
!1096 = distinct !DIAssignID()
!1097 = distinct !DIAssignID()
!1098 = distinct !DIAssignID()
!1099 = distinct !DIAssignID()
!1100 = distinct !DIAssignID()
!1101 = distinct !DIAssignID()
!1102 = distinct !DIAssignID()
!1103 = distinct !DIAssignID()
!1104 = distinct !DIAssignID()
!1105 = distinct !DIAssignID()
!1106 = distinct !DIAssignID()
!1107 = distinct !DIAssignID()
!1108 = distinct !DIAssignID()
!1109 = distinct !DIAssignID()
!1110 = distinct !DIAssignID()
!1111 = distinct !DIAssignID()
!1112 = distinct !DIAssignID()
!1113 = distinct !DIAssignID()
!1114 = distinct !DIAssignID()
!1115 = distinct !DIAssignID()
!1116 = distinct !DIAssignID()
!1117 = distinct !DIAssignID()
!1118 = distinct !DIAssignID()
!1119 = distinct !DIAssignID()
!1120 = distinct !DIAssignID()
!1121 = distinct !DIAssignID()
!1122 = distinct !DIAssignID()
!1123 = distinct !DIAssignID()
!1124 = distinct !DIAssignID()
!1125 = distinct !DIAssignID()
!1126 = distinct !DIAssignID()
!1127 = distinct !DIAssignID()
!1128 = distinct !DIAssignID()
!1129 = !DILocation(line: 395, column: 5, scope: !1026)
!1130 = !DILocation(line: 396, column: 1, scope: !1026)
!1131 = !DILocation(line: 396, column: 1, scope: !1026, atomGroup: 2, atomRank: 1)
!1132 = distinct !DISubprogram(name: "HudSprite_DrawAt", scope: !22, file: !22, line: 400, type: !1133, scopeLine: 400, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1135, keyInstructions: true)
!1133 = !DISubroutineType(types: !1134)
!1134 = !{null, !39, !333, !70, !6, !6}
!1135 = !{!1136, !1137, !1138, !1139, !1140, !1141, !1142, !1146, !1147, !1148, !1149, !1150, !1151, !1154}
!1136 = !DILocalVariable(name: "spr", arg: 1, scope: !1132, file: !22, line: 400, type: !39)
!1137 = !DILocalVariable(name: "res", arg: 2, scope: !1132, file: !22, line: 400, type: !333)
!1138 = !DILocalVariable(name: "ctx2", arg: 3, scope: !1132, file: !22, line: 400, type: !70)
!1139 = !DILocalVariable(name: "tbp", arg: 4, scope: !1132, file: !22, line: 400, type: !6)
!1140 = !DILocalVariable(name: "cbp", arg: 5, scope: !1132, file: !22, line: 400, type: !6)
!1141 = !DILocalVariable(name: "v", scope: !1132, file: !22, line: 401, type: !568)
!1142 = !DILocalVariable(name: "uv", scope: !1132, file: !22, line: 402, type: !1143)
!1143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 256, elements: !1144)
!1144 = !{!570, !1145}
!1145 = !DISubrange(count: 2)
!1146 = !DILocalVariable(name: "t", scope: !1132, file: !22, line: 403, type: !343)
!1147 = !DILocalVariable(name: "pal", scope: !1132, file: !22, line: 404, type: !343)
!1148 = !DILocalVariable(name: "p", scope: !1132, file: !22, line: 405, type: !572)
!1149 = !DILocalVariable(name: "tag", scope: !1132, file: !22, line: 406, type: !572)
!1150 = !DILocalVariable(name: "ctx", scope: !1132, file: !22, line: 407, type: !6)
!1151 = !DILocalVariable(name: "block", scope: !1152, file: !22, line: 461, type: !6)
!1152 = distinct !DILexicalBlock(scope: !1153, file: !22, line: 460, column: 24)
!1153 = distinct !DILexicalBlock(scope: !1132, file: !22, line: 460, column: 9)
!1154 = !DILocalVariable(name: "clut", scope: !1152, file: !22, line: 462, type: !11)
!1155 = distinct !DIAssignID()
!1156 = !DILocation(line: 0, scope: !1132)
!1157 = !DILocation(line: 401, column: 5, scope: !1132)
!1158 = !DILocation(line: 407, column: 20, scope: !1132, atomGroup: 3, atomRank: 3)
!1159 = !DILocation(line: 409, column: 14, scope: !1160)
!1160 = distinct !DILexicalBlock(scope: !1132, file: !22, line: 409, column: 9)
!1161 = !DILocation(line: 409, column: 20, scope: !1160)
!1162 = !DILocation(line: 409, column: 20, scope: !1160, atomGroup: 4, atomRank: 2)
!1163 = !DILocation(line: 409, column: 20, scope: !1160, atomGroup: 4, atomRank: 1)
!1164 = !DILocation(line: 412, column: 5, scope: !1132)
!1165 = !DILocation(line: 413, column: 14, scope: !1166)
!1166 = distinct !DILexicalBlock(scope: !1132, file: !22, line: 413, column: 9)
!1167 = !DILocation(line: 413, column: 18, scope: !1166, atomGroup: 6, atomRank: 2)
!1168 = !DILocation(line: 413, column: 18, scope: !1166, atomGroup: 6, atomRank: 1)
!1169 = !DILocation(line: 413, column: 9, scope: !1166)
!1170 = !DILocation(line: 414, column: 46, scope: !1171)
!1171 = distinct !DILexicalBlock(scope: !1166, file: !22, line: 413, column: 24)
!1172 = !DILocation(line: 414, column: 41, scope: !1171)
!1173 = !DILocation(line: 414, column: 9, scope: !1171)
!1174 = !DILocation(line: 415, column: 19, scope: !1171)
!1175 = !DILocation(line: 415, column: 28, scope: !1171)
!1176 = !DILocation(line: 415, column: 14, scope: !1171, atomGroup: 7, atomRank: 2)
!1177 = !DILocation(line: 416, column: 41, scope: !1171)
!1178 = !DILocation(line: 416, column: 36, scope: !1171)
!1179 = !DILocation(line: 416, column: 16, scope: !1171, atomGroup: 8, atomRank: 2)
!1180 = !DILocation(line: 417, column: 5, scope: !1171)
!1181 = !DILocation(line: 418, column: 9, scope: !1132, atomGroup: 9, atomRank: 3)
!1182 = !DILocation(line: 418, column: 9, scope: !1132, atomGroup: 9, atomRank: 2)
!1183 = !DILocation(line: 420, column: 7, scope: !1132, atomGroup: 11, atomRank: 2)
!1184 = !DILocation(line: 421, column: 20, scope: !1132)
!1185 = !DILocation(line: 421, column: 20, scope: !1132, atomGroup: 12, atomRank: 3)
!1186 = !DILocation(line: 421, column: 15, scope: !1132, atomGroup: 12, atomRank: 2)
!1187 = !DILocation(line: 421, column: 13, scope: !1132, atomGroup: 12, atomRank: 1)
!1188 = distinct !DIAssignID()
!1189 = !DILocation(line: 422, column: 20, scope: !1132)
!1190 = !DILocation(line: 422, column: 20, scope: !1132, atomGroup: 13, atomRank: 3)
!1191 = !DILocation(line: 422, column: 15, scope: !1132, atomGroup: 13, atomRank: 2)
!1192 = !DILocation(line: 422, column: 5, scope: !1132)
!1193 = !DILocation(line: 422, column: 13, scope: !1132, atomGroup: 13, atomRank: 1)
!1194 = distinct !DIAssignID()
!1195 = !DILocation(line: 423, column: 5, scope: !1132)
!1196 = !DILocation(line: 423, column: 13, scope: !1132, atomGroup: 14, atomRank: 1)
!1197 = distinct !DIAssignID()
!1198 = !DILocation(line: 424, column: 20, scope: !1132)
!1199 = !DILocation(line: 424, column: 20, scope: !1132, atomGroup: 15, atomRank: 3)
!1200 = !DILocation(line: 424, column: 15, scope: !1132, atomGroup: 15, atomRank: 2)
!1201 = !DILocation(line: 424, column: 5, scope: !1132)
!1202 = !DILocation(line: 424, column: 13, scope: !1132, atomGroup: 15, atomRank: 1)
!1203 = distinct !DIAssignID()
!1204 = !DILocation(line: 425, column: 5, scope: !1132)
!1205 = !DILocation(line: 425, column: 13, scope: !1132, atomGroup: 16, atomRank: 1)
!1206 = distinct !DIAssignID()
!1207 = !DILocation(line: 426, column: 5, scope: !1132)
!1208 = !DILocation(line: 426, column: 13, scope: !1132, atomGroup: 17, atomRank: 1)
!1209 = distinct !DIAssignID()
!1210 = !DILocation(line: 427, column: 5, scope: !1132)
!1211 = !DILocation(line: 427, column: 13, scope: !1132, atomGroup: 18, atomRank: 1)
!1212 = distinct !DIAssignID()
!1213 = !DILocation(line: 428, column: 20, scope: !1132)
!1214 = !DILocation(line: 428, column: 20, scope: !1132, atomGroup: 19, atomRank: 3)
!1215 = !DILocation(line: 428, column: 15, scope: !1132, atomGroup: 19, atomRank: 2)
!1216 = !DILocation(line: 428, column: 5, scope: !1132)
!1217 = !DILocation(line: 428, column: 13, scope: !1132, atomGroup: 19, atomRank: 1)
!1218 = distinct !DIAssignID()
!1219 = !DILocation(line: 429, column: 5, scope: !1132)
!1220 = !DILocation(line: 429, column: 13, scope: !1132, atomGroup: 20, atomRank: 1)
!1221 = distinct !DIAssignID()
!1222 = !DILocation(line: 430, column: 5, scope: !1132)
!1223 = !DILocation(line: 430, column: 13, scope: !1132, atomGroup: 21, atomRank: 1)
!1224 = distinct !DIAssignID()
!1225 = !DILocation(line: 431, column: 5, scope: !1132)
!1226 = !DILocation(line: 431, column: 13, scope: !1132, atomGroup: 22, atomRank: 1)
!1227 = distinct !DIAssignID()
!1228 = !DILocation(line: 432, column: 5, scope: !1132)
!1229 = !DILocation(line: 432, column: 13, scope: !1132, atomGroup: 23, atomRank: 1)
!1230 = distinct !DIAssignID()
!1231 = !DILocation(line: 433, column: 5, scope: !1132)
!1232 = !DILocation(line: 434, column: 5, scope: !1132)
!1233 = !DILocation(line: 435, column: 5, scope: !1132)
!1234 = !DILocation(line: 436, column: 5, scope: !1132)
!1235 = !DILocation(line: 437, column: 28, scope: !1132)
!1236 = !DILocation(line: 437, column: 15, scope: !1132, atomGroup: 24, atomRank: 3)
!1237 = !DILocation(line: 437, column: 15, scope: !1132, atomGroup: 24, atomRank: 2)
!1238 = !DILocation(line: 437, column: 13, scope: !1132, atomGroup: 24, atomRank: 1)
!1239 = distinct !DIAssignID()
!1240 = !DILocation(line: 438, column: 28, scope: !1132)
!1241 = !DILocation(line: 438, column: 15, scope: !1132, atomGroup: 25, atomRank: 3)
!1242 = !DILocation(line: 438, column: 15, scope: !1132, atomGroup: 25, atomRank: 2)
!1243 = !DILocation(line: 438, column: 13, scope: !1132, atomGroup: 25, atomRank: 1)
!1244 = distinct !DIAssignID()
!1245 = !DILocation(line: 439, column: 28, scope: !1132)
!1246 = !DILocation(line: 439, column: 15, scope: !1132, atomGroup: 26, atomRank: 3)
!1247 = !DILocation(line: 439, column: 15, scope: !1132, atomGroup: 26, atomRank: 2)
!1248 = !DILocation(line: 439, column: 13, scope: !1132, atomGroup: 26, atomRank: 1)
!1249 = distinct !DIAssignID()
!1250 = !DILocation(line: 440, column: 28, scope: !1132)
!1251 = !DILocation(line: 440, column: 15, scope: !1132, atomGroup: 27, atomRank: 3)
!1252 = !DILocation(line: 440, column: 15, scope: !1132, atomGroup: 27, atomRank: 2)
!1253 = !DILocation(line: 440, column: 13, scope: !1132, atomGroup: 27, atomRank: 1)
!1254 = distinct !DIAssignID()
!1255 = !DILocation(line: 441, column: 14, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1132, file: !22, line: 441, column: 9)
!1257 = !DILocation(line: 441, column: 20, scope: !1256)
!1258 = !DILocation(line: 441, column: 20, scope: !1256, atomGroup: 28, atomRank: 2)
!1259 = !DILocation(line: 441, column: 20, scope: !1256, atomGroup: 28, atomRank: 1)
!1260 = !DILocation(line: 0, scope: !1256)
!1261 = !DILocation(line: 460, column: 14, scope: !1153)
!1262 = !DILocation(line: 460, column: 18, scope: !1153, atomGroup: 45, atomRank: 2)
!1263 = !DILocation(line: 460, column: 18, scope: !1153, atomGroup: 45, atomRank: 1)
!1264 = !DILocation(line: 461, column: 24, scope: !1152)
!1265 = !DILocation(line: 461, column: 35, scope: !1152, atomGroup: 46, atomRank: 2)
!1266 = !DILocation(line: 0, scope: !1152)
!1267 = !DILocation(line: 462, column: 31, scope: !1152)
!1268 = !DILocation(line: 462, column: 41, scope: !1152)
!1269 = !DILocation(line: 462, column: 20, scope: !1152)
!1270 = !DILocation(line: 462, column: 48, scope: !1152, atomGroup: 47, atomRank: 2)
!1271 = !DILocation(line: 464, column: 26, scope: !1152)
!1272 = !DILocation(line: 464, column: 14, scope: !1152, atomGroup: 48, atomRank: 1)
!1273 = !DILocation(line: 465, column: 19, scope: !1152)
!1274 = !DILocation(line: 465, column: 33, scope: !1152)
!1275 = !DILocation(line: 465, column: 39, scope: !1152, atomGroup: 49, atomRank: 2)
!1276 = !DILocation(line: 465, column: 9, scope: !1152)
!1277 = !DILocation(line: 465, column: 14, scope: !1152, atomGroup: 49, atomRank: 1)
!1278 = !DILocation(line: 466, column: 11, scope: !1152, atomGroup: 50, atomRank: 2)
!1279 = !DILocation(line: 467, column: 19, scope: !1152)
!1280 = !DILocation(line: 467, column: 39, scope: !1152, atomGroup: 51, atomRank: 2)
!1281 = !DILocation(line: 467, column: 14, scope: !1152, atomGroup: 51, atomRank: 1)
!1282 = !DILocation(line: 468, column: 32, scope: !1152, atomGroup: 52, atomRank: 2)
!1283 = !DILocation(line: 470, column: 5, scope: !1152)
!1284 = !DILocation(line: 471, column: 26, scope: !1285)
!1285 = distinct !DILexicalBlock(scope: !1153, file: !22, line: 470, column: 12)
!1286 = !DILocation(line: 471, column: 14, scope: !1285, atomGroup: 54, atomRank: 1)
!1287 = !DILocation(line: 472, column: 32, scope: !1285, atomGroup: 55, atomRank: 2)
!1288 = !DILocation(line: 0, scope: !1153)
!1289 = !DILocation(line: 475, column: 23, scope: !1132)
!1290 = !DILocation(line: 475, column: 29, scope: !1132)
!1291 = !DILocation(line: 475, column: 12, scope: !1132)
!1292 = !DILocation(line: 475, column: 53, scope: !1132)
!1293 = !DILocation(line: 475, column: 59, scope: !1132)
!1294 = !DILocation(line: 475, column: 37, scope: !1132)
!1295 = !DILocation(line: 475, column: 64, scope: !1132)
!1296 = !DILocation(line: 475, column: 34, scope: !1132, atomGroup: 57, atomRank: 2)
!1297 = !DILocation(line: 475, column: 10, scope: !1132, atomGroup: 57, atomRank: 1)
!1298 = !DILocation(line: 476, column: 20, scope: !1132)
!1299 = !DILocation(line: 476, column: 15, scope: !1132)
!1300 = !DILocation(line: 476, column: 30, scope: !1132)
!1301 = !DILocation(line: 476, column: 36, scope: !1132)
!1302 = !DILocation(line: 476, column: 13, scope: !1132)
!1303 = !DILocation(line: 476, column: 61, scope: !1132)
!1304 = !DILocation(line: 476, column: 56, scope: !1132)
!1305 = !DILocation(line: 476, column: 71, scope: !1132)
!1306 = !DILocation(line: 476, column: 77, scope: !1132)
!1307 = !DILocation(line: 476, column: 49, scope: !1132)
!1308 = !DILocation(line: 476, column: 87, scope: !1132)
!1309 = !DILocation(line: 476, column: 46, scope: !1132, atomGroup: 58, atomRank: 2)
!1310 = !DILocation(line: 476, column: 5, scope: !1132)
!1311 = !DILocation(line: 476, column: 10, scope: !1132, atomGroup: 58, atomRank: 1)
!1312 = !DILocation(line: 477, column: 7, scope: !1132, atomGroup: 59, atomRank: 2)
!1313 = !DILocation(line: 478, column: 23, scope: !1132)
!1314 = !DILocation(line: 478, column: 29, scope: !1132)
!1315 = !DILocation(line: 478, column: 12, scope: !1132)
!1316 = !DILocation(line: 478, column: 34, scope: !1132, atomGroup: 60, atomRank: 2)
!1317 = !DILocation(line: 478, column: 10, scope: !1132, atomGroup: 60, atomRank: 1)
!1318 = !DILocation(line: 479, column: 20, scope: !1132)
!1319 = !DILocation(line: 479, column: 15, scope: !1132)
!1320 = !DILocation(line: 479, column: 30, scope: !1132)
!1321 = !DILocation(line: 479, column: 36, scope: !1132)
!1322 = !DILocation(line: 479, column: 13, scope: !1132)
!1323 = !DILocation(line: 479, column: 61, scope: !1132)
!1324 = !DILocation(line: 479, column: 56, scope: !1132)
!1325 = !DILocation(line: 479, column: 71, scope: !1132)
!1326 = !DILocation(line: 479, column: 77, scope: !1132)
!1327 = !DILocation(line: 479, column: 49, scope: !1132)
!1328 = !DILocation(line: 479, column: 87, scope: !1132)
!1329 = !DILocation(line: 479, column: 46, scope: !1132, atomGroup: 61, atomRank: 2)
!1330 = !DILocation(line: 479, column: 5, scope: !1132)
!1331 = !DILocation(line: 479, column: 10, scope: !1132, atomGroup: 61, atomRank: 1)
!1332 = !DILocation(line: 480, column: 7, scope: !1132, atomGroup: 62, atomRank: 2)
!1333 = !DILocation(line: 481, column: 53, scope: !1132)
!1334 = !DILocation(line: 481, column: 59, scope: !1132)
!1335 = !DILocation(line: 481, column: 37, scope: !1132)
!1336 = !DILocation(line: 481, column: 64, scope: !1132)
!1337 = !DILocation(line: 481, column: 34, scope: !1132, atomGroup: 63, atomRank: 2)
!1338 = !DILocation(line: 481, column: 10, scope: !1132, atomGroup: 63, atomRank: 1)
!1339 = !DILocation(line: 482, column: 20, scope: !1132)
!1340 = !DILocation(line: 482, column: 15, scope: !1132)
!1341 = !DILocation(line: 482, column: 30, scope: !1132)
!1342 = !DILocation(line: 482, column: 36, scope: !1132)
!1343 = !DILocation(line: 482, column: 13, scope: !1132)
!1344 = !DILocation(line: 482, column: 61, scope: !1132)
!1345 = !DILocation(line: 482, column: 56, scope: !1132)
!1346 = !DILocation(line: 482, column: 71, scope: !1132)
!1347 = !DILocation(line: 482, column: 77, scope: !1132)
!1348 = !DILocation(line: 482, column: 49, scope: !1132)
!1349 = !DILocation(line: 482, column: 87, scope: !1132)
!1350 = !DILocation(line: 482, column: 46, scope: !1132, atomGroup: 64, atomRank: 2)
!1351 = !DILocation(line: 482, column: 5, scope: !1132)
!1352 = !DILocation(line: 482, column: 10, scope: !1132, atomGroup: 64, atomRank: 1)
!1353 = !DILocation(line: 483, column: 7, scope: !1132, atomGroup: 65, atomRank: 2)
!1354 = !DILocation(line: 484, column: 34, scope: !1132, atomGroup: 66, atomRank: 2)
!1355 = !DILocation(line: 484, column: 10, scope: !1132, atomGroup: 66, atomRank: 1)
!1356 = !DILocation(line: 485, column: 20, scope: !1132)
!1357 = !DILocation(line: 485, column: 15, scope: !1132)
!1358 = !DILocation(line: 485, column: 30, scope: !1132)
!1359 = !DILocation(line: 485, column: 36, scope: !1132)
!1360 = !DILocation(line: 485, column: 13, scope: !1132)
!1361 = !DILocation(line: 485, column: 61, scope: !1132)
!1362 = !DILocation(line: 485, column: 56, scope: !1132)
!1363 = !DILocation(line: 485, column: 71, scope: !1132)
!1364 = !DILocation(line: 485, column: 77, scope: !1132)
!1365 = !DILocation(line: 485, column: 49, scope: !1132)
!1366 = !DILocation(line: 485, column: 87, scope: !1132)
!1367 = !DILocation(line: 485, column: 46, scope: !1132, atomGroup: 67, atomRank: 2)
!1368 = !DILocation(line: 485, column: 5, scope: !1132)
!1369 = !DILocation(line: 485, column: 10, scope: !1132, atomGroup: 67, atomRank: 1)
!1370 = !DILocation(line: 486, column: 7, scope: !1132, atomGroup: 68, atomRank: 2)
!1371 = !DILocation(line: 487, column: 14, scope: !1372)
!1372 = distinct !DILexicalBlock(scope: !1132, file: !22, line: 487, column: 9)
!1373 = !DILocation(line: 487, column: 18, scope: !1372, atomGroup: 69, atomRank: 2)
!1374 = !DILocation(line: 487, column: 18, scope: !1372, atomGroup: 69, atomRank: 1)
!1375 = !DILocation(line: 0, scope: !1372)
!1376 = !DILocation(line: 494, column: 19, scope: !1132)
!1377 = !DILocation(line: 494, column: 5, scope: !1132)
!1378 = !DILocation(line: 495, column: 1, scope: !1132)
!1379 = !DILocation(line: 495, column: 1, scope: !1132, atomGroup: 74, atomRank: 1)
!1380 = distinct !DISubprogram(name: "HudSprite_DrawGradient", scope: !22, file: !22, line: 503, type: !1133, scopeLine: 503, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1381, keyInstructions: true)
!1381 = !{!1382, !1383, !1384, !1385, !1386, !1387, !1388, !1389, !1390, !1391, !1392, !1393, !1394, !1397}
!1382 = !DILocalVariable(name: "spr", arg: 1, scope: !1380, file: !22, line: 503, type: !39)
!1383 = !DILocalVariable(name: "res", arg: 2, scope: !1380, file: !22, line: 503, type: !333)
!1384 = !DILocalVariable(name: "ctx2", arg: 3, scope: !1380, file: !22, line: 503, type: !70)
!1385 = !DILocalVariable(name: "colorL", arg: 4, scope: !1380, file: !22, line: 503, type: !6)
!1386 = !DILocalVariable(name: "colorR", arg: 5, scope: !1380, file: !22, line: 503, type: !6)
!1387 = !DILocalVariable(name: "v", scope: !1380, file: !22, line: 504, type: !568)
!1388 = !DILocalVariable(name: "uv", scope: !1380, file: !22, line: 505, type: !1143)
!1389 = !DILocalVariable(name: "t", scope: !1380, file: !22, line: 506, type: !343)
!1390 = !DILocalVariable(name: "pal", scope: !1380, file: !22, line: 507, type: !343)
!1391 = !DILocalVariable(name: "p", scope: !1380, file: !22, line: 508, type: !572)
!1392 = !DILocalVariable(name: "tag", scope: !1380, file: !22, line: 509, type: !572)
!1393 = !DILocalVariable(name: "ctx", scope: !1380, file: !22, line: 510, type: !6)
!1394 = !DILocalVariable(name: "block", scope: !1395, file: !22, line: 564, type: !6)
!1395 = distinct !DILexicalBlock(scope: !1396, file: !22, line: 563, column: 24)
!1396 = distinct !DILexicalBlock(scope: !1380, file: !22, line: 563, column: 9)
!1397 = !DILocalVariable(name: "clut", scope: !1395, file: !22, line: 565, type: !11)
!1398 = distinct !DIAssignID()
!1399 = !DILocation(line: 0, scope: !1380)
!1400 = !DILocation(line: 504, column: 5, scope: !1380)
!1401 = !DILocation(line: 510, column: 20, scope: !1380, atomGroup: 3, atomRank: 3)
!1402 = !DILocation(line: 512, column: 14, scope: !1403)
!1403 = distinct !DILexicalBlock(scope: !1380, file: !22, line: 512, column: 9)
!1404 = !DILocation(line: 512, column: 20, scope: !1403)
!1405 = !DILocation(line: 512, column: 20, scope: !1403, atomGroup: 4, atomRank: 2)
!1406 = !DILocation(line: 512, column: 20, scope: !1403, atomGroup: 4, atomRank: 1)
!1407 = !DILocation(line: 515, column: 5, scope: !1380)
!1408 = !DILocation(line: 516, column: 14, scope: !1409)
!1409 = distinct !DILexicalBlock(scope: !1380, file: !22, line: 516, column: 9)
!1410 = !DILocation(line: 516, column: 18, scope: !1409, atomGroup: 6, atomRank: 2)
!1411 = !DILocation(line: 516, column: 18, scope: !1409, atomGroup: 6, atomRank: 1)
!1412 = !DILocation(line: 516, column: 9, scope: !1409)
!1413 = !DILocation(line: 517, column: 46, scope: !1414)
!1414 = distinct !DILexicalBlock(scope: !1409, file: !22, line: 516, column: 24)
!1415 = !DILocation(line: 517, column: 41, scope: !1414)
!1416 = !DILocation(line: 517, column: 9, scope: !1414)
!1417 = !DILocation(line: 518, column: 19, scope: !1414)
!1418 = !DILocation(line: 518, column: 28, scope: !1414)
!1419 = !DILocation(line: 518, column: 14, scope: !1414, atomGroup: 7, atomRank: 2)
!1420 = !DILocation(line: 519, column: 41, scope: !1414)
!1421 = !DILocation(line: 519, column: 36, scope: !1414)
!1422 = !DILocation(line: 519, column: 16, scope: !1414, atomGroup: 8, atomRank: 2)
!1423 = !DILocation(line: 520, column: 5, scope: !1414)
!1424 = !DILocation(line: 521, column: 9, scope: !1380, atomGroup: 9, atomRank: 3)
!1425 = !DILocation(line: 521, column: 9, scope: !1380, atomGroup: 9, atomRank: 2)
!1426 = !DILocation(line: 523, column: 7, scope: !1380, atomGroup: 11, atomRank: 2)
!1427 = !DILocation(line: 524, column: 20, scope: !1380)
!1428 = !DILocation(line: 524, column: 20, scope: !1380, atomGroup: 12, atomRank: 3)
!1429 = !DILocation(line: 524, column: 15, scope: !1380, atomGroup: 12, atomRank: 2)
!1430 = !DILocation(line: 524, column: 13, scope: !1380, atomGroup: 12, atomRank: 1)
!1431 = distinct !DIAssignID()
!1432 = !DILocation(line: 525, column: 20, scope: !1380)
!1433 = !DILocation(line: 525, column: 20, scope: !1380, atomGroup: 13, atomRank: 3)
!1434 = !DILocation(line: 525, column: 15, scope: !1380, atomGroup: 13, atomRank: 2)
!1435 = !DILocation(line: 525, column: 5, scope: !1380)
!1436 = !DILocation(line: 525, column: 13, scope: !1380, atomGroup: 13, atomRank: 1)
!1437 = distinct !DIAssignID()
!1438 = !DILocation(line: 526, column: 5, scope: !1380)
!1439 = !DILocation(line: 526, column: 13, scope: !1380, atomGroup: 14, atomRank: 1)
!1440 = distinct !DIAssignID()
!1441 = !DILocation(line: 527, column: 20, scope: !1380)
!1442 = !DILocation(line: 527, column: 20, scope: !1380, atomGroup: 15, atomRank: 3)
!1443 = !DILocation(line: 527, column: 15, scope: !1380, atomGroup: 15, atomRank: 2)
!1444 = !DILocation(line: 527, column: 5, scope: !1380)
!1445 = !DILocation(line: 527, column: 13, scope: !1380, atomGroup: 15, atomRank: 1)
!1446 = distinct !DIAssignID()
!1447 = !DILocation(line: 528, column: 5, scope: !1380)
!1448 = !DILocation(line: 528, column: 13, scope: !1380, atomGroup: 16, atomRank: 1)
!1449 = distinct !DIAssignID()
!1450 = !DILocation(line: 529, column: 5, scope: !1380)
!1451 = !DILocation(line: 529, column: 13, scope: !1380, atomGroup: 17, atomRank: 1)
!1452 = distinct !DIAssignID()
!1453 = !DILocation(line: 530, column: 5, scope: !1380)
!1454 = !DILocation(line: 530, column: 13, scope: !1380, atomGroup: 18, atomRank: 1)
!1455 = distinct !DIAssignID()
!1456 = !DILocation(line: 531, column: 20, scope: !1380)
!1457 = !DILocation(line: 531, column: 20, scope: !1380, atomGroup: 19, atomRank: 3)
!1458 = !DILocation(line: 531, column: 15, scope: !1380, atomGroup: 19, atomRank: 2)
!1459 = !DILocation(line: 531, column: 5, scope: !1380)
!1460 = !DILocation(line: 531, column: 13, scope: !1380, atomGroup: 19, atomRank: 1)
!1461 = distinct !DIAssignID()
!1462 = !DILocation(line: 532, column: 5, scope: !1380)
!1463 = !DILocation(line: 532, column: 13, scope: !1380, atomGroup: 20, atomRank: 1)
!1464 = distinct !DIAssignID()
!1465 = !DILocation(line: 533, column: 5, scope: !1380)
!1466 = !DILocation(line: 533, column: 13, scope: !1380, atomGroup: 21, atomRank: 1)
!1467 = distinct !DIAssignID()
!1468 = !DILocation(line: 534, column: 5, scope: !1380)
!1469 = !DILocation(line: 534, column: 13, scope: !1380, atomGroup: 22, atomRank: 1)
!1470 = distinct !DIAssignID()
!1471 = !DILocation(line: 535, column: 5, scope: !1380)
!1472 = !DILocation(line: 535, column: 13, scope: !1380, atomGroup: 23, atomRank: 1)
!1473 = distinct !DIAssignID()
!1474 = !DILocation(line: 536, column: 5, scope: !1380)
!1475 = !DILocation(line: 537, column: 5, scope: !1380)
!1476 = !DILocation(line: 538, column: 5, scope: !1380)
!1477 = !DILocation(line: 539, column: 5, scope: !1380)
!1478 = !DILocation(line: 540, column: 28, scope: !1380)
!1479 = !DILocation(line: 540, column: 15, scope: !1380, atomGroup: 24, atomRank: 3)
!1480 = !DILocation(line: 540, column: 15, scope: !1380, atomGroup: 24, atomRank: 2)
!1481 = !DILocation(line: 540, column: 13, scope: !1380, atomGroup: 24, atomRank: 1)
!1482 = distinct !DIAssignID()
!1483 = !DILocation(line: 541, column: 28, scope: !1380)
!1484 = !DILocation(line: 541, column: 15, scope: !1380, atomGroup: 25, atomRank: 3)
!1485 = !DILocation(line: 541, column: 15, scope: !1380, atomGroup: 25, atomRank: 2)
!1486 = !DILocation(line: 541, column: 13, scope: !1380, atomGroup: 25, atomRank: 1)
!1487 = distinct !DIAssignID()
!1488 = !DILocation(line: 542, column: 28, scope: !1380)
!1489 = !DILocation(line: 542, column: 15, scope: !1380, atomGroup: 26, atomRank: 3)
!1490 = !DILocation(line: 542, column: 15, scope: !1380, atomGroup: 26, atomRank: 2)
!1491 = !DILocation(line: 542, column: 13, scope: !1380, atomGroup: 26, atomRank: 1)
!1492 = distinct !DIAssignID()
!1493 = !DILocation(line: 543, column: 28, scope: !1380)
!1494 = !DILocation(line: 543, column: 15, scope: !1380, atomGroup: 27, atomRank: 3)
!1495 = !DILocation(line: 543, column: 15, scope: !1380, atomGroup: 27, atomRank: 2)
!1496 = !DILocation(line: 543, column: 13, scope: !1380, atomGroup: 27, atomRank: 1)
!1497 = distinct !DIAssignID()
!1498 = !DILocation(line: 544, column: 14, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1380, file: !22, line: 544, column: 9)
!1500 = !DILocation(line: 544, column: 20, scope: !1499)
!1501 = !DILocation(line: 544, column: 20, scope: !1499, atomGroup: 28, atomRank: 2)
!1502 = !DILocation(line: 544, column: 20, scope: !1499, atomGroup: 28, atomRank: 1)
!1503 = !DILocation(line: 0, scope: !1499)
!1504 = !DILocation(line: 563, column: 14, scope: !1396)
!1505 = !DILocation(line: 563, column: 18, scope: !1396, atomGroup: 45, atomRank: 2)
!1506 = !DILocation(line: 563, column: 18, scope: !1396, atomGroup: 45, atomRank: 1)
!1507 = !DILocation(line: 564, column: 24, scope: !1395)
!1508 = !DILocation(line: 564, column: 35, scope: !1395, atomGroup: 46, atomRank: 2)
!1509 = !DILocation(line: 0, scope: !1395)
!1510 = !DILocation(line: 565, column: 31, scope: !1395)
!1511 = !DILocation(line: 565, column: 41, scope: !1395)
!1512 = !DILocation(line: 565, column: 20, scope: !1395)
!1513 = !DILocation(line: 565, column: 51, scope: !1395, atomGroup: 47, atomRank: 2)
!1514 = !DILocation(line: 567, column: 19, scope: !1395)
!1515 = !DILocation(line: 567, column: 33, scope: !1395)
!1516 = !DILocation(line: 567, column: 31, scope: !1395)
!1517 = !DILocation(line: 567, column: 39, scope: !1395, atomGroup: 48, atomRank: 2)
!1518 = !DILocation(line: 567, column: 14, scope: !1395, atomGroup: 48, atomRank: 1)
!1519 = !DILocation(line: 568, column: 19, scope: !1395)
!1520 = !DILocation(line: 568, column: 39, scope: !1395, atomGroup: 49, atomRank: 2)
!1521 = !DILocation(line: 569, column: 11, scope: !1395, atomGroup: 50, atomRank: 2)
!1522 = !DILocation(line: 570, column: 32, scope: !1395, atomGroup: 51, atomRank: 2)
!1523 = !DILocation(line: 570, column: 14, scope: !1395, atomGroup: 51, atomRank: 1)
!1524 = !DILocation(line: 571, column: 128, scope: !1395, atomGroup: 52, atomRank: 2)
!1525 = !DILocation(line: 571, column: 9, scope: !1395)
!1526 = !DILocation(line: 571, column: 14, scope: !1395, atomGroup: 52, atomRank: 1)
!1527 = !DILocation(line: 573, column: 5, scope: !1395)
!1528 = !DILocation(line: 574, column: 32, scope: !1529, atomGroup: 54, atomRank: 2)
!1529 = distinct !DILexicalBlock(scope: !1396, file: !22, line: 573, column: 12)
!1530 = !DILocation(line: 574, column: 14, scope: !1529, atomGroup: 54, atomRank: 1)
!1531 = !DILocation(line: 575, column: 128, scope: !1529, atomGroup: 55, atomRank: 2)
!1532 = !DILocation(line: 585, column: 124, scope: !1380, atomGroup: 64, atomRank: 2)
!1533 = !DILocation(line: 0, scope: !1396)
!1534 = !DILocation(line: 578, column: 23, scope: !1380)
!1535 = !DILocation(line: 578, column: 29, scope: !1380)
!1536 = !DILocation(line: 578, column: 12, scope: !1380)
!1537 = !DILocation(line: 578, column: 53, scope: !1380)
!1538 = !DILocation(line: 578, column: 59, scope: !1380)
!1539 = !DILocation(line: 578, column: 37, scope: !1380)
!1540 = !DILocation(line: 578, column: 64, scope: !1380)
!1541 = !DILocation(line: 578, column: 34, scope: !1380, atomGroup: 57, atomRank: 2)
!1542 = !DILocation(line: 578, column: 10, scope: !1380, atomGroup: 57, atomRank: 1)
!1543 = !DILocation(line: 579, column: 20, scope: !1380)
!1544 = !DILocation(line: 579, column: 15, scope: !1380)
!1545 = !DILocation(line: 579, column: 30, scope: !1380)
!1546 = !DILocation(line: 579, column: 36, scope: !1380)
!1547 = !DILocation(line: 579, column: 13, scope: !1380)
!1548 = !DILocation(line: 579, column: 61, scope: !1380)
!1549 = !DILocation(line: 579, column: 56, scope: !1380)
!1550 = !DILocation(line: 579, column: 71, scope: !1380)
!1551 = !DILocation(line: 579, column: 77, scope: !1380)
!1552 = !DILocation(line: 579, column: 49, scope: !1380)
!1553 = !DILocation(line: 579, column: 87, scope: !1380)
!1554 = !DILocation(line: 579, column: 46, scope: !1380, atomGroup: 58, atomRank: 2)
!1555 = !DILocation(line: 579, column: 5, scope: !1380)
!1556 = !DILocation(line: 579, column: 10, scope: !1380, atomGroup: 58, atomRank: 1)
!1557 = !DILocation(line: 580, column: 7, scope: !1380, atomGroup: 59, atomRank: 2)
!1558 = !DILocation(line: 581, column: 124, scope: !1380, atomGroup: 60, atomRank: 2)
!1559 = !DILocation(line: 581, column: 10, scope: !1380, atomGroup: 60, atomRank: 1)
!1560 = !DILocation(line: 582, column: 23, scope: !1380)
!1561 = !DILocation(line: 582, column: 29, scope: !1380)
!1562 = !DILocation(line: 582, column: 12, scope: !1380)
!1563 = !DILocation(line: 582, column: 34, scope: !1380, atomGroup: 61, atomRank: 2)
!1564 = !DILocation(line: 582, column: 5, scope: !1380)
!1565 = !DILocation(line: 582, column: 10, scope: !1380, atomGroup: 61, atomRank: 1)
!1566 = !DILocation(line: 583, column: 7, scope: !1380, atomGroup: 62, atomRank: 2)
!1567 = !DILocation(line: 584, column: 20, scope: !1380)
!1568 = !DILocation(line: 584, column: 15, scope: !1380)
!1569 = !DILocation(line: 584, column: 30, scope: !1380)
!1570 = !DILocation(line: 584, column: 36, scope: !1380)
!1571 = !DILocation(line: 584, column: 13, scope: !1380)
!1572 = !DILocation(line: 584, column: 61, scope: !1380)
!1573 = !DILocation(line: 584, column: 56, scope: !1380)
!1574 = !DILocation(line: 584, column: 71, scope: !1380)
!1575 = !DILocation(line: 584, column: 77, scope: !1380)
!1576 = !DILocation(line: 584, column: 49, scope: !1380)
!1577 = !DILocation(line: 584, column: 87, scope: !1380)
!1578 = !DILocation(line: 584, column: 46, scope: !1380, atomGroup: 63, atomRank: 2)
!1579 = !DILocation(line: 584, column: 10, scope: !1380, atomGroup: 63, atomRank: 1)
!1580 = !DILocation(line: 585, column: 5, scope: !1380)
!1581 = !DILocation(line: 585, column: 10, scope: !1380, atomGroup: 64, atomRank: 1)
!1582 = !DILocation(line: 586, column: 7, scope: !1380, atomGroup: 65, atomRank: 2)
!1583 = !DILocation(line: 587, column: 53, scope: !1380)
!1584 = !DILocation(line: 587, column: 59, scope: !1380)
!1585 = !DILocation(line: 587, column: 37, scope: !1380)
!1586 = !DILocation(line: 587, column: 64, scope: !1380)
!1587 = !DILocation(line: 587, column: 34, scope: !1380, atomGroup: 66, atomRank: 2)
!1588 = !DILocation(line: 587, column: 10, scope: !1380, atomGroup: 66, atomRank: 1)
!1589 = !DILocation(line: 588, column: 20, scope: !1380)
!1590 = !DILocation(line: 588, column: 15, scope: !1380)
!1591 = !DILocation(line: 588, column: 30, scope: !1380)
!1592 = !DILocation(line: 588, column: 36, scope: !1380)
!1593 = !DILocation(line: 588, column: 13, scope: !1380)
!1594 = !DILocation(line: 588, column: 61, scope: !1380)
!1595 = !DILocation(line: 588, column: 56, scope: !1380)
!1596 = !DILocation(line: 588, column: 71, scope: !1380)
!1597 = !DILocation(line: 588, column: 77, scope: !1380)
!1598 = !DILocation(line: 588, column: 49, scope: !1380)
!1599 = !DILocation(line: 588, column: 87, scope: !1380)
!1600 = !DILocation(line: 588, column: 46, scope: !1380, atomGroup: 67, atomRank: 2)
!1601 = !DILocation(line: 588, column: 5, scope: !1380)
!1602 = !DILocation(line: 588, column: 10, scope: !1380, atomGroup: 67, atomRank: 1)
!1603 = !DILocation(line: 589, column: 7, scope: !1380, atomGroup: 68, atomRank: 2)
!1604 = !DILocation(line: 590, column: 10, scope: !1380, atomGroup: 69, atomRank: 1)
!1605 = !DILocation(line: 591, column: 34, scope: !1380, atomGroup: 70, atomRank: 2)
!1606 = !DILocation(line: 591, column: 5, scope: !1380)
!1607 = !DILocation(line: 591, column: 10, scope: !1380, atomGroup: 70, atomRank: 1)
!1608 = !DILocation(line: 592, column: 7, scope: !1380, atomGroup: 71, atomRank: 2)
!1609 = !DILocation(line: 593, column: 20, scope: !1380)
!1610 = !DILocation(line: 593, column: 15, scope: !1380)
!1611 = !DILocation(line: 593, column: 30, scope: !1380)
!1612 = !DILocation(line: 593, column: 36, scope: !1380)
!1613 = !DILocation(line: 593, column: 13, scope: !1380)
!1614 = !DILocation(line: 593, column: 61, scope: !1380)
!1615 = !DILocation(line: 593, column: 56, scope: !1380)
!1616 = !DILocation(line: 593, column: 71, scope: !1380)
!1617 = !DILocation(line: 593, column: 77, scope: !1380)
!1618 = !DILocation(line: 593, column: 49, scope: !1380)
!1619 = !DILocation(line: 593, column: 87, scope: !1380)
!1620 = !DILocation(line: 593, column: 46, scope: !1380, atomGroup: 72, atomRank: 2)
!1621 = !DILocation(line: 593, column: 10, scope: !1380, atomGroup: 72, atomRank: 1)
!1622 = !DILocation(line: 594, column: 5, scope: !1380)
!1623 = !DILocation(line: 594, column: 10, scope: !1380, atomGroup: 73, atomRank: 1)
!1624 = !DILocation(line: 595, column: 7, scope: !1380, atomGroup: 74, atomRank: 2)
!1625 = !DILocation(line: 596, column: 14, scope: !1626)
!1626 = distinct !DILexicalBlock(scope: !1380, file: !22, line: 596, column: 9)
!1627 = !DILocation(line: 596, column: 18, scope: !1626, atomGroup: 75, atomRank: 2)
!1628 = !DILocation(line: 596, column: 18, scope: !1626, atomGroup: 75, atomRank: 1)
!1629 = !DILocation(line: 0, scope: !1626)
!1630 = !DILocation(line: 603, column: 19, scope: !1380)
!1631 = !DILocation(line: 603, column: 5, scope: !1380)
!1632 = !DILocation(line: 604, column: 1, scope: !1380)
!1633 = !DILocation(line: 604, column: 1, scope: !1380, atomGroup: 80, atomRank: 1)
