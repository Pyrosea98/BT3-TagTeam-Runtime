; ModuleID = '/src/src/battle/hud_a_b.c'
source_filename = "/src/src/battle/hud_a_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.Ramp = type { i32, i32, float, float, float, float }
%struct.HudNode = type { i32, float, [2 x i32], i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@gHudTeam = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_GsBeginMask() #0 !dbg !147 {
  %1 = alloca [24 x i32], align 16, !DIAssignID !155
    #dbg_assign(i1 poison, !151, !DIExpression(), !155, ptr %1, !DIExpression(), !156)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !157
  store i32 268435461, ptr %1, align 16, !dbg !158, !DIAssignID !159
    #dbg_assign(i32 268435461, !151, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !159, ptr %1, !DIExpression(), !156)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !160
  store i32 0, ptr %2, align 4, !dbg !158, !DIAssignID !161
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !161, ptr %2, !DIExpression(), !156)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !160
  store i32 268435456, ptr %3, align 8, !dbg !158, !DIAssignID !162
    #dbg_assign(i32 268435456, !151, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !162, ptr %3, !DIExpression(), !156)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !160
  store i32 1342177285, ptr %4, align 4, !dbg !158, !DIAssignID !163
    #dbg_assign(i32 1342177285, !151, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !163, ptr %4, !DIExpression(), !156)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !160
  store i32 32772, ptr %5, align 16, !dbg !158, !DIAssignID !164
    #dbg_assign(i32 32772, !151, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !164, ptr %5, !DIExpression(), !156)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !160
  store i32 268435456, ptr %6, align 4, !dbg !158, !DIAssignID !165
    #dbg_assign(i32 268435456, !151, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !165, ptr %6, !DIExpression(), !156)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !160
  store i32 14, ptr %7, align 8, !dbg !158, !DIAssignID !166
    #dbg_assign(i32 14, !151, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !166, ptr %7, !DIExpression(), !156)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !160
  store i32 0, ptr %8, align 4, !dbg !158, !DIAssignID !167
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !167, ptr %8, !DIExpression(), !156)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !160
  store i32 212992, ptr %9, align 16, !dbg !158, !DIAssignID !168
    #dbg_assign(i32 212992, !151, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !168, ptr %9, !DIExpression(), !156)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !160
  store i32 0, ptr %10, align 4, !dbg !158, !DIAssignID !169
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !169, ptr %10, !DIExpression(), !156)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !160
  store i32 71, ptr %11, align 8, !dbg !158, !DIAssignID !170
    #dbg_assign(i32 71, !151, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !170, ptr %11, !DIExpression(), !156)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !160
  store i32 0, ptr %12, align 4, !dbg !158, !DIAssignID !171
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !171, ptr %12, !DIExpression(), !156)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !160
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !172
  %15 = and i32 %14, 1, !dbg !173
  %16 = icmp eq i32 %15, 0, !dbg !174
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !175
  store i32 %17, ptr %13, align 16, !dbg !158, !DIAssignID !176
    #dbg_assign(i32 %17, !151, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !176, ptr %13, !DIExpression(), !156)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !160
  store i32 16777215, ptr %18, align 4, !dbg !158, !DIAssignID !177
    #dbg_assign(i32 16777215, !151, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !177, ptr %18, !DIExpression(), !156)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !160
  store i32 77, ptr %19, align 8, !dbg !158, !DIAssignID !178
    #dbg_assign(i32 77, !151, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !178, ptr %19, !DIExpression(), !156)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !160
  store i32 0, ptr %20, align 4, !dbg !158, !DIAssignID !179
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !179, ptr %20, !DIExpression(), !156)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !160
  store i32 1, ptr %21, align 16, !dbg !158, !DIAssignID !180
    #dbg_assign(i32 1, !151, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !180, ptr %21, !DIExpression(), !156)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !160
  store i32 0, ptr %22, align 4, !dbg !158, !DIAssignID !181
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !181, ptr %22, !DIExpression(), !156)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !160
  store i32 75, ptr %23, align 8, !dbg !158, !DIAssignID !182
    #dbg_assign(i32 75, !151, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !182, ptr %23, !DIExpression(), !156)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !160
  store i32 0, ptr %24, align 4, !dbg !158, !DIAssignID !183
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !183, ptr %24, !DIExpression(), !156)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !160
  store i32 196623, ptr %25, align 16, !dbg !158, !DIAssignID !184
    #dbg_assign(i32 196623, !151, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !184, ptr %25, !DIExpression(), !156)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !160
  store i32 0, ptr %26, align 4, !dbg !158, !DIAssignID !185
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !185, ptr %26, !DIExpression(), !156)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !160
  store i32 72, ptr %27, align 8, !dbg !158, !DIAssignID !186
    #dbg_assign(i32 72, !151, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !186, ptr %27, !DIExpression(), !156)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !160
  store i32 0, ptr %28, align 4, !dbg !158, !DIAssignID !187
    #dbg_assign(i32 0, !151, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !187, ptr %28, !DIExpression(), !156)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 96) #6, !dbg !188
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !189
  ret void, !dbg !190
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !191 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_GsEndMask() #0 !dbg !196 {
  %1 = alloca [24 x i32], align 16, !DIAssignID !199
    #dbg_assign(i1 poison, !198, !DIExpression(), !199, ptr %1, !DIExpression(), !200)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !201
  store i32 268435461, ptr %1, align 16, !dbg !202, !DIAssignID !203
    #dbg_assign(i32 268435461, !198, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !203, ptr %1, !DIExpression(), !200)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !204
  store i32 0, ptr %2, align 4, !dbg !202, !DIAssignID !205
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !205, ptr %2, !DIExpression(), !200)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !204
  store i32 268435456, ptr %3, align 8, !dbg !202, !DIAssignID !206
    #dbg_assign(i32 268435456, !198, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !206, ptr %3, !DIExpression(), !200)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !204
  store i32 1342177285, ptr %4, align 4, !dbg !202, !DIAssignID !207
    #dbg_assign(i32 1342177285, !198, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !207, ptr %4, !DIExpression(), !200)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !204
  store i32 32772, ptr %5, align 16, !dbg !202, !DIAssignID !208
    #dbg_assign(i32 32772, !198, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !208, ptr %5, !DIExpression(), !200)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !204
  store i32 268435456, ptr %6, align 4, !dbg !202, !DIAssignID !209
    #dbg_assign(i32 268435456, !198, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !209, ptr %6, !DIExpression(), !200)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !204
  store i32 14, ptr %7, align 8, !dbg !202, !DIAssignID !210
    #dbg_assign(i32 14, !198, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !210, ptr %7, !DIExpression(), !200)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !204
  store i32 0, ptr %8, align 4, !dbg !202, !DIAssignID !211
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !211, ptr %8, !DIExpression(), !200)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !204
  store i32 196608, ptr %9, align 16, !dbg !202, !DIAssignID !212
    #dbg_assign(i32 196608, !198, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !212, ptr %9, !DIExpression(), !200)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !204
  store i32 0, ptr %10, align 4, !dbg !202, !DIAssignID !213
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !213, ptr %10, !DIExpression(), !200)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !204
  store i32 71, ptr %11, align 8, !dbg !202, !DIAssignID !214
    #dbg_assign(i32 71, !198, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !214, ptr %11, !DIExpression(), !200)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !204
  store i32 0, ptr %12, align 4, !dbg !202, !DIAssignID !215
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !215, ptr %12, !DIExpression(), !200)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !204
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !216
  %15 = and i32 %14, 1, !dbg !217
  %16 = icmp eq i32 %15, 0, !dbg !218
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !219
  store i32 %17, ptr %13, align 16, !dbg !202, !DIAssignID !220
    #dbg_assign(i32 %17, !198, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !220, ptr %13, !DIExpression(), !200)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !204
  store i32 0, ptr %18, align 4, !dbg !202, !DIAssignID !221
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !221, ptr %18, !DIExpression(), !200)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !204
  store i32 77, ptr %19, align 8, !dbg !202, !DIAssignID !222
    #dbg_assign(i32 77, !198, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !222, ptr %19, !DIExpression(), !200)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !204
  store i32 0, ptr %20, align 4, !dbg !202, !DIAssignID !223
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !223, ptr %20, !DIExpression(), !200)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !204
  store i32 0, ptr %21, align 16, !dbg !202, !DIAssignID !224
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !224, ptr %21, !DIExpression(), !200)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !204
  store i32 0, ptr %22, align 4, !dbg !202, !DIAssignID !225
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !225, ptr %22, !DIExpression(), !200)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !204
  store i32 75, ptr %23, align 8, !dbg !202, !DIAssignID !226
    #dbg_assign(i32 75, !198, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !226, ptr %23, !DIExpression(), !200)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !204
  store i32 0, ptr %24, align 4, !dbg !202, !DIAssignID !227
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !227, ptr %24, !DIExpression(), !200)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !204
  store i32 196608, ptr %25, align 16, !dbg !202, !DIAssignID !228
    #dbg_assign(i32 196608, !198, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !228, ptr %25, !DIExpression(), !200)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !204
  store i32 0, ptr %26, align 4, !dbg !202, !DIAssignID !229
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !229, ptr %26, !DIExpression(), !200)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !204
  store i32 72, ptr %27, align 8, !dbg !202, !DIAssignID !230
    #dbg_assign(i32 72, !198, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !230, ptr %27, !DIExpression(), !200)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !204
  store i32 0, ptr %28, align 4, !dbg !202, !DIAssignID !231
    #dbg_assign(i32 0, !198, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !231, ptr %28, !DIExpression(), !200)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 96) #6, !dbg !232
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !233
  ret void, !dbg !234
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_UpdateRoot(ptr noundef %0) #0 !dbg !235 {
    #dbg_value(ptr %0, !237, !DIExpression(), !245)
  %2 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !246
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !247
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !248
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !248
  %6 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %3, i32 %5, !dbg !249
    #dbg_value(ptr addrspace(271) %6, !238, !DIExpression(), !245)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !250
  %8 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %7, i32 %5, !dbg !251
    #dbg_value(ptr addrspace(271) %8, !240, !DIExpression(), !245)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 216, !dbg !252
  %10 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %9, i32 %5, !dbg !253
    #dbg_value(ptr addrspace(271) %10, !241, !DIExpression(), !245)
  %11 = tail call ptr @Battle_GetWork() #6, !dbg !254
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 6640, !dbg !256
  %13 = load i64, ptr %12, align 8, !dbg !256
  %14 = and i64 %13, 256, !dbg !257
  %15 = icmp eq i64 %14, 0, !dbg !258
  br i1 %15, label %16, label %27, !dbg !259

16:                                               ; preds = %1
  %17 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !260
  %18 = tail call i32 @Ramp_Step(ptr noundef %17) #6, !dbg !262
  %19 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !263
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !265
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !265
  %22 = icmp eq i32 %21, 0, !dbg !266
  br i1 %22, label %23, label %27, !dbg !267

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 304, !dbg !268
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !270
  %26 = tail call i32 @Ramp_Step(ptr noundef %25) #6, !dbg !271
  br label %27, !dbg !272

27:                                               ; preds = %16, %23, %1
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !273
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !273
  %30 = fmul float %29, -2.560000e+02, !dbg !274
  %31 = fptosi float %30 to i32, !dbg !275
  %32 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !276
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 320, !dbg !277
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !277
  %35 = fmul float %34, -2.560000e+02, !dbg !278
  %36 = fptosi float %35 to i32, !dbg !279
  %37 = add i32 %31, 12, !dbg !280
  %38 = add i32 %37, %36, !dbg !281
  %39 = fmul float %29, -2.240000e+02, !dbg !282
  %40 = fptosi float %39 to i32, !dbg !283
  %41 = fmul float %34, -2.240000e+02, !dbg !284
  %42 = fptosi float %41 to i32, !dbg !285
  %43 = add i32 %40, 66, !dbg !286
  %44 = add i32 %43, %42, !dbg !287
  tail call void @HudNode_SetPos(ptr noundef %0, i32 noundef %38, i32 noundef %44) #6, !dbg !288
  %45 = tail call ptr @Battle_GetWork() #6, !dbg !289
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 6640, !dbg !291
  %47 = load i64, ptr %46, align 8, !dbg !291
  %48 = and i64 %47, 256, !dbg !292
  %49 = icmp eq i64 %48, 0, !dbg !293
  br i1 %49, label %50, label %67, !dbg !294

50:                                               ; preds = %27
  %51 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !295
  %52 = tail call i32 @Ramp_Step(ptr noundef %51) #6, !dbg !298
  %53 = icmp eq i32 %52, 0, !dbg !299
  br i1 %53, label %55, label %54, !dbg !300

54:                                               ; preds = %50
  tail call void @Ramp_Stop(ptr noundef %51) #6, !dbg !301
  br label %55, !dbg !303

55:                                               ; preds = %54, %50
  %56 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !304
  %57 = tail call i32 @Ramp_Step(ptr noundef %56) #6, !dbg !306
  %58 = icmp eq i32 %57, 0, !dbg !307
  br i1 %58, label %60, label %59, !dbg !308

59:                                               ; preds = %55
  tail call void @Ramp_Stop(ptr noundef %56) #6, !dbg !309
  br label %60, !dbg !311

60:                                               ; preds = %55, %59
  %61 = phi i32 [ 1, %59 ], [ 0, %55 ]
  %62 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !312
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 264, !dbg !312
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 12, !dbg !312
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !312
  %66 = getelementptr inbounds i32, ptr addrspace(271) %63, i32 %65, !dbg !312
  store i32 %61, ptr addrspace(271) %66, align 4, !dbg !312
  br label %67, !dbg !313

67:                                               ; preds = %60, %27
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !313
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !313
  %70 = fcmp ogt float %69, 0.000000e+00, !dbg !315
  %71 = fneg float %69, !dbg !316
  %72 = fcmp olt float %69, 0.000000e+00, !dbg !316
  %73 = select i1 %72, float %69, float 0.000000e+00, !dbg !316
  %74 = select i1 %70, float %71, float %73, !dbg !316
  %75 = select i1 %70, float %69, float %73, !dbg !316
    #dbg_value(float %75, !244, !DIExpression(), !245)
    #dbg_value(float %74, !243, !DIExpression(), !245)
  %76 = fmul float %74, 1.280000e+02, !dbg !317
    #dbg_value(float %76, !243, !DIExpression(), !245)
  %77 = fmul float %75, 3.200000e+01, !dbg !318
    #dbg_value(float %77, !244, !DIExpression(), !245)
  %78 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !319
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 8, !dbg !320
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !320
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 56, !dbg !319
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !321
  %83 = fptosi float %76 to i32, !dbg !322
  %84 = fptosi float %77 to i32, !dbg !323
  tail call void @HudNode_SetPos(ptr noundef %82, i32 noundef %83, i32 noundef %84) #6, !dbg !324
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !325
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !325
  %87 = fcmp ogt float %86, 0.000000e+00, !dbg !327
  %88 = fneg float %86, !dbg !328
  %89 = fcmp olt float %86, 0.000000e+00, !dbg !328
  %90 = select i1 %89, float %86, float 0.000000e+00, !dbg !328
  %91 = select i1 %87, float %88, float %90, !dbg !328
  %92 = select i1 %87, float %86, float %90, !dbg !328
    #dbg_value(float %92, !244, !DIExpression(), !245)
    #dbg_value(float %91, !243, !DIExpression(), !245)
  %93 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !329
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 8, !dbg !330
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !330
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 112, !dbg !331
    #dbg_value(ptr addrspace(271) %96, !242, !DIExpression(), !245)
  %97 = fmul float %91, 1.280000e+02, !dbg !332
    #dbg_value(float %97, !243, !DIExpression(), !245)
  %98 = fmul float %92, 3.200000e+01, !dbg !333
    #dbg_value(float %98, !244, !DIExpression(), !245)
  %99 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !334
  %100 = fptosi float %97 to i32, !dbg !335
  %101 = fptosi float %98 to i32, !dbg !336
  tail call void @HudNode_SetPos(ptr noundef %99, i32 noundef %100, i32 noundef %101) #6, !dbg !337
  %102 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !338
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 264, !dbg !340
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 12, !dbg !341
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !341
  %106 = getelementptr inbounds i32, ptr addrspace(271) %103, i32 %105, !dbg !338
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !338
  %108 = icmp eq i32 %107, 0, !dbg !342
  %109 = zext i1 %108 to i32
  tail call void @HudNode_Show(ptr noundef %99, i32 noundef %109) #6, !dbg !343
  ret void, !dbg !344
}

; Function Attrs: noimplicitfloat
declare !dbg !345 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !505 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !509 dso_local void @HudNode_SetPos(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !512 dso_local void @Ramp_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !515 dso_local void @HudNode_Show(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_UpdateFaceA() #0 !dbg !518 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !519
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !521
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !522
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !522
  %5 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %4, !dbg !519
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !519
  %7 = icmp sgt i32 %6, 1, !dbg !523
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !524
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !524
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 168, !dbg !524
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !524
  br i1 %7, label %12, label %18, !dbg !525

12:                                               ; preds = %0
  tail call void @HudNode_SetPos(ptr noundef %11, i32 noundef 14, i32 noundef 0) #6, !dbg !526
  %13 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !528
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !529
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !529
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 448, !dbg !528
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !530
  tail call void @HudNode_Show(ptr noundef %17, i32 noundef 1) #6, !dbg !531
  br label %29, !dbg !532

18:                                               ; preds = %0
  tail call void @HudNode_SetPos(ptr noundef %11, i32 noundef 0, i32 noundef 0) #6, !dbg !533
  %19 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !535
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !536
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !536
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 448, !dbg !535
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !537
  tail call void @HudNode_Show(ptr noundef %23, i32 noundef 0) #6, !dbg !538
  %24 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !539
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 48, !dbg !540
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !541
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !541
  %28 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %25, i32 %27, !dbg !539
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 4, !dbg !542
  br label %29

29:                                               ; preds = %18, %12
  ret void, !dbg !543
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_UpdateFaceB() #0 !dbg !544 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !545
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !547
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !548
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !548
  %5 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %4, !dbg !545
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !545
  %7 = icmp sgt i32 %6, 1, !dbg !549
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !550
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !550
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 224, !dbg !550
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !550
  br i1 %7, label %12, label %18, !dbg !551

12:                                               ; preds = %0
  tail call void @HudNode_SetPos(ptr noundef %11, i32 noundef 14, i32 noundef 0) #6, !dbg !552
  %13 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !554
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !555
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !555
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 448, !dbg !554
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !556
  tail call void @HudNode_Show(ptr noundef %17, i32 noundef 1) #6, !dbg !557
  br label %29, !dbg !558

18:                                               ; preds = %0
  tail call void @HudNode_SetPos(ptr noundef %11, i32 noundef 0, i32 noundef 0) #6, !dbg !559
  %19 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !561
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !562
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !562
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 448, !dbg !561
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !563
  tail call void @HudNode_Show(ptr noundef %23, i32 noundef 0) #6, !dbg !564
  %24 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !565
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 48, !dbg !566
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !567
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !567
  %28 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %25, i32 %27, !dbg !565
  store ptr addrspace(271) null, ptr addrspace(271) %28, align 4, !dbg !568
  br label %29

29:                                               ; preds = %18, %12
  ret void, !dbg !569
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_UpdateHpA() #0 !dbg !570 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !574
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !575
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !575
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !576
    #dbg_value(ptr addrspace(271) %4, !572, !DIExpression(), !577)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !578
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !579
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !579
  %8 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %7, !dbg !580
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !580
  %10 = sitofp i32 %9 to float, !dbg !581
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !582
  %12 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %7, !dbg !583
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !583
  %14 = sitofp i32 %13 to float, !dbg !584
  %15 = fdiv float %10, %14, !dbg !585
    #dbg_value(float %15, !573, !DIExpression(), !577)
  %16 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !586
  tail call void @HudSprite_SetRect(ptr noundef %16, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !587
  %17 = fmul float %15, 3.000000e+01, !dbg !588
  %18 = fptosi float %17 to i32, !dbg !589
  tail call void @HudSprite_Move(ptr noundef %16, i32 noundef %18, i32 noundef 0) #6, !dbg !590
  ret void, !dbg !591
}

; Function Attrs: noimplicitfloat
declare !dbg !592 dso_local void @HudSprite_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !596 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_UpdateHpB() #0 !dbg !599 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !603
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !604
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !604
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !605
    #dbg_value(ptr addrspace(271) %4, !601, !DIExpression(), !606)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 288, !dbg !607
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !608
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !608
  %8 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %7, !dbg !609
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !609
  %10 = sitofp i32 %9 to float, !dbg !610
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 296, !dbg !611
  %12 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %7, !dbg !612
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !612
  %14 = sitofp i32 %13 to float, !dbg !613
  %15 = fdiv float %10, %14, !dbg !614
    #dbg_value(float %15, !602, !DIExpression(), !606)
  %16 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !615
  tail call void @HudSprite_SetRect(ptr noundef %16, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !616
  %17 = fmul float %15, 3.000000e+01, !dbg !617
  %18 = fptosi float %17 to i32, !dbg !618
  tail call void @HudSprite_Move(ptr noundef %16, i32 noundef %18, i32 noundef 0) #6, !dbg !619
  ret void, !dbg !620
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_DrawHpA() #0 !dbg !621 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !622
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !623
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !623
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !622
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !624
  tail call void @HudSprite_DrawAlphaClear(ptr noundef %5) #6, !dbg !625
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudTeam_GsBeginMask) #6, !dbg !626
  %6 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !627
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !628
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !628
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !627
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !629
  %11 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !630
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !631
  tail call void @HudSprite_Draw(ptr noundef %10, ptr noundef %12, i32 noundef 1) #6, !dbg !632
  %13 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !633
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !634
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !634
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 84, !dbg !633
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !635
  %18 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !636
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !637
  tail call void @HudSprite_Draw(ptr noundef %17, ptr noundef %19, i32 noundef 0) #6, !dbg !638
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudTeam_GsEndMask) #6, !dbg !639
  ret void, !dbg !640
}

; Function Attrs: noimplicitfloat
declare !dbg !641 dso_local void @HudSprite_DrawAlphaClear(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !644 dso_local void @HudGfx_CallBegin(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !648 dso_local void @HudSprite_Draw(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !652 dso_local void @HudGfx_CallEnd(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_DrawHpB() #0 !dbg !653 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !654
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !655
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !655
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !654
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !656
  tail call void @HudSprite_DrawAlphaClear(ptr noundef %5) #6, !dbg !657
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudTeam_GsBeginMask) #6, !dbg !658
  %6 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !659
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !660
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !660
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 56, !dbg !659
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !661
  %11 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !662
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !663
  tail call void @HudSprite_Draw(ptr noundef %10, ptr noundef %12, i32 noundef 1) #6, !dbg !664
  %13 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !665
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !666
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !666
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 112, !dbg !665
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !667
  %18 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !668
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !669
  tail call void @HudSprite_Draw(ptr noundef %17, ptr noundef %19, i32 noundef 0) #6, !dbg !670
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudTeam_GsEndMask) #6, !dbg !671
  ret void, !dbg !672
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_UpdateGauge() #0 !dbg !673 {
    #dbg_value(i32 100000, !675, !DIExpression(), !683)
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !684
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 32, !dbg !685
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !686
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !686
  %5 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %4, !dbg !684
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !687
    #dbg_value(i32 %6, !676, !DIExpression(), !683)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !688
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !688
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 140, !dbg !689
    #dbg_value(ptr addrspace(271) %9, !677, !DIExpression(), !683)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 56, !dbg !690
  %11 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %10, i32 %4, !dbg !691
    #dbg_value(ptr addrspace(271) %11, !678, !DIExpression(), !683)
  %12 = sitofp i32 %6 to float, !dbg !692
  %13 = fdiv float %12, 1.000000e+05, !dbg !693
    #dbg_value(float %13, !679, !DIExpression(), !683)
  %14 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !694
  tail call void @HudSprite_SetRect(ptr noundef %14, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !695
  %15 = fmul float %13, 3.000000e+01, !dbg !696
  %16 = fptosi float %15 to i32, !dbg !697
  tail call void @HudSprite_Move(ptr noundef %14, i32 noundef %16, i32 noundef 0) #6, !dbg !698
  %17 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !699
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !700
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !700
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 196, !dbg !701
    #dbg_value(ptr addrspace(271) %20, !677, !DIExpression(), !683)
  %21 = icmp eq i32 %6, 100000, !dbg !702
  %22 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !703
  br i1 %21, label %23, label %45, !dbg !704

23:                                               ; preds = %0
  tail call void @HudSprite_Show(ptr noundef %22, i32 noundef 1) #6, !dbg !705
  %24 = tail call ptr @Battle_GetWork() #6, !dbg !706
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 6640, !dbg !708
  %26 = load i64, ptr %25, align 8, !dbg !708
  %27 = and i64 %26, 256, !dbg !709
  %28 = icmp eq i64 %27, 0, !dbg !710
  br i1 %28, label %29, label %39, !dbg !711

29:                                               ; preds = %23
  %30 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !712
  %31 = tail call i32 @Ramp_Step(ptr noundef %30) #6, !dbg !714
    #dbg_value(i32 %31, !680, !DIExpression(), !715)
  %32 = icmp eq i32 %31, 0, !dbg !716
    #dbg_value(i32 poison, !680, !DIExpression(), !715)
  br i1 %32, label %39, label %33, !dbg !718

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !719
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !719
  %36 = fcmp oeq float %35, 0.000000e+00, !dbg !722
  br i1 %36, label %37, label %38, !dbg !723

37:                                               ; preds = %33
  tail call void @Ramp_Start(ptr noundef %30, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #6, !dbg !724
  br label %39, !dbg !726

38:                                               ; preds = %33
  tail call void @Ramp_Start(ptr noundef %30, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #6, !dbg !727
  br label %39

39:                                               ; preds = %23, %37, %38, %29
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !729
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !729
  %42 = fmul float %41, 1.280000e+02, !dbg !730
  %43 = fptoui float %42 to i8, !dbg !731
  %44 = zext i8 %43 to i32, !dbg !731
  br label %46, !dbg !732

45:                                               ; preds = %0
  tail call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #6, !dbg !733
  br label %46

46:                                               ; preds = %45, %39
  %47 = phi i32 [ 128, %45 ], [ %44, %39 ]
  tail call void @HudSprite_SetColor(ptr noundef %22, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %47) #6, !dbg !703
  ret void, !dbg !735
}

; Function Attrs: noimplicitfloat
declare !dbg !736 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !739 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !742 dso_local void @HudSprite_SetColor(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_DrawGauge() #0 !dbg !743 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !744
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !745
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !745
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !744
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !746
  tail call void @HudSprite_DrawAlphaClear(ptr noundef %5) #6, !dbg !747
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudTeam_GsBeginMask) #6, !dbg !748
  %6 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !749
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !750
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !750
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 140, !dbg !749
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !751
  %11 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !752
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !753
  tail call void @HudSprite_Draw(ptr noundef %10, ptr noundef %12, i32 noundef 1) #6, !dbg !754
  %13 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !755
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !756
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !756
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 168, !dbg !755
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !757
  %18 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !758
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !759
  tail call void @HudSprite_Draw(ptr noundef %17, ptr noundef %19, i32 noundef 0) #6, !dbg !760
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudTeam_GsEndMask) #6, !dbg !761
  %20 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !762
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !763
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !763
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 196, !dbg !762
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !764
  %25 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !765
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !766
  tail call void @HudSprite_Draw(ptr noundef %24, ptr noundef %26, i32 noundef 0) #6, !dbg !767
  ret void, !dbg !768
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_DrawSprites(ptr noundef readonly captures(none) %0) #0 !dbg !769 {
    #dbg_value(ptr %0, !771, !DIExpression(), !773)
    #dbg_value(i32 0, !772, !DIExpression(), !773)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i32, ptr %2, align 4, !dbg !774
  %4 = icmp eq i32 %3, 0, !dbg !776
  br i1 %4, label %19, label %5, !dbg !777

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %7, !dbg !777

7:                                                ; preds = %5, %7
  %8 = phi i32 [ 0, %5 ], [ %16, %7 ]
    #dbg_value(i32 %8, !772, !DIExpression(), !773)
  %9 = load ptr addrspace(271), ptr %6, align 4, !dbg !778
  %10 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %8, !dbg !780
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !780
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !780
  %13 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !781
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !782
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !781
  tail call void @HudSprite_Draw(ptr noundef %12, ptr noundef %15, i32 noundef 0) #6, !dbg !783
  %16 = add nuw i32 %8, 1, !dbg !784
    #dbg_value(i32 %16, !772, !DIExpression(), !773)
  %17 = load i32, ptr %2, align 4, !dbg !774
  %18 = icmp ult i32 %16, %17, !dbg !785
  br i1 %18, label %7, label %19, !dbg !786, !llvm.loop !787

19:                                               ; preds = %7, %1
  ret void, !dbg !790
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudTeam_ClearFaceTexMark(i32 noundef %0) local_unnamed_addr #3 !dbg !791 {
    #dbg_value(i32 %0, !795, !DIExpression(), !799)
  %2 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !800
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 48, !dbg !801
  %4 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %3, i32 %0, !dbg !800
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !800
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !802
  br i1 %6, label %13, label %7, !dbg !803

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !804
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !805
    #dbg_value(ptr addrspace(271) %9, !796, !DIExpression(), !806)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !807
  br i1 %10, label %13, label %11, !dbg !809

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !810
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !812
  br label %13, !dbg !813

13:                                               ; preds = %7, %11, %1
  ret void, !dbg !814
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @HudTeam_DrawFaceA() #0 !dbg !815 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !820
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !821
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !821
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !822
  %5 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !823
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !824
  tail call void @HudSprite_Draw(ptr noundef %4, ptr noundef %6, i32 noundef 0) #6, !dbg !825
  %7 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !826
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 272, !dbg !828
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !829
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !829
  %11 = getelementptr inbounds i32, ptr addrspace(271) %8, i32 %10, !dbg !826
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !826
  %13 = icmp sgt i32 %12, -1, !dbg !830
  br i1 %13, label %14, label %57, !dbg !831

14:                                               ; preds = %0
  %15 = tail call ptr @BattleSide_GetMember(i32 noundef %10, i32 noundef %12) #6, !dbg !832
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 88, !dbg !834
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !835
  %18 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !836
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 48, !dbg !837
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !838
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !838
  %22 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %19, i32 %21, !dbg !836
  store ptr addrspace(271) %17, ptr addrspace(271) %22, align 4, !dbg !839
  %23 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !840
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !842
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !843
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !843
  %27 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %24, i32 %26, !dbg !840
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !840
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !844
  br i1 %29, label %57, label %30, !dbg !845

30:                                               ; preds = %14
    #dbg_value(i32 %26, !795, !DIExpression(), !846)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !849
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !850
    #dbg_value(ptr addrspace(271) %32, !796, !DIExpression(), !851)
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !852
  br i1 %33, label %42, label %34, !dbg !853

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 40, !dbg !854
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !855
  %36 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !856
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 12
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !857
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 48
  %40 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %39, i32 %38
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !858
  br label %42, !dbg !859

42:                                               ; preds = %30, %34
  %43 = phi ptr addrspace(271) [ %28, %30 ], [ %41, %34 ], !dbg !858
  %44 = phi ptr addrspace(271) [ %23, %30 ], [ %36, %34 ], !dbg !856
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !860
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !860
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 224, !dbg !861
    #dbg_value(ptr addrspace(271) %47, !819, !DIExpression(), !862)
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !863
  %49 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !858
  tail call void @HudSprite_InitTex(ptr noundef %48, ptr noundef %49, i32 noundef 0, i32 noundef 0) #6, !dbg !864
  tail call void @HudSprite_Move(ptr noundef %48, i32 noundef -10, i32 noundef -11) #6, !dbg !865
  %50 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !866
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 48, !dbg !867
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 12, !dbg !868
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !868
  %54 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %51, i32 %53, !dbg !866
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !866
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !866
  tail call void @HudSprite_DrawAt(ptr noundef %48, ptr noundef %56, i32 noundef 0, i32 noundef 11264, i32 noundef 11472) #6, !dbg !869
  br label %57, !dbg !870

57:                                               ; preds = %14, %42, %0
  ret i32 undef, !dbg !871
}

; Function Attrs: noimplicitfloat
declare !dbg !872 dso_local ptr @BattleSide_GetMember(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !884 dso_local void @HudSprite_InitTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !887 dso_local void @HudSprite_DrawAt(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @HudTeam_DrawFaceB() #0 !dbg !890 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !893
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !894
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !894
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !895
  %5 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !896
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !897
  tail call void @HudSprite_Draw(ptr noundef %4, ptr noundef %6, i32 noundef 0) #6, !dbg !898
  %7 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !899
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 280, !dbg !901
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !902
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !902
  %11 = getelementptr inbounds i32, ptr addrspace(271) %8, i32 %10, !dbg !899
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !899
  %13 = icmp sgt i32 %12, -1, !dbg !903
  br i1 %13, label %14, label %57, !dbg !904

14:                                               ; preds = %0
  %15 = tail call ptr @BattleSide_GetMember(i32 noundef %10, i32 noundef %12) #6, !dbg !905
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 88, !dbg !907
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !908
  %18 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !909
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 48, !dbg !910
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !911
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !911
  %22 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %19, i32 %21, !dbg !909
  store ptr addrspace(271) %17, ptr addrspace(271) %22, align 4, !dbg !912
  %23 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !913
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !915
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !916
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !916
  %27 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %24, i32 %26, !dbg !913
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !913
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !917
  br i1 %29, label %57, label %30, !dbg !918

30:                                               ; preds = %14
    #dbg_value(i32 %26, !795, !DIExpression(), !919)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !922
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !923
    #dbg_value(ptr addrspace(271) %32, !796, !DIExpression(), !924)
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !925
  br i1 %33, label %42, label %34, !dbg !926

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 40, !dbg !927
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !928
  %36 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !929
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 12
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !930
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 48
  %40 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %39, i32 %38
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !931
  br label %42, !dbg !932

42:                                               ; preds = %30, %34
  %43 = phi ptr addrspace(271) [ %28, %30 ], [ %41, %34 ], !dbg !931
  %44 = phi ptr addrspace(271) [ %23, %30 ], [ %36, %34 ], !dbg !929
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !933
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !933
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 252, !dbg !934
    #dbg_value(ptr addrspace(271) %47, !892, !DIExpression(), !935)
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !936
  %49 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !931
  tail call void @HudSprite_InitTex(ptr noundef %48, ptr noundef %49, i32 noundef 0, i32 noundef 0) #6, !dbg !937
  tail call void @HudSprite_Move(ptr noundef %48, i32 noundef -10, i32 noundef -11) #6, !dbg !938
  %50 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !939
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 48, !dbg !940
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 12, !dbg !941
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !941
  %54 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %51, i32 %53, !dbg !939
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !939
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !939
  tail call void @HudSprite_DrawAt(ptr noundef %48, ptr noundef %56, i32 noundef 0, i32 noundef 11264, i32 noundef 11472) #6, !dbg !942
  br label %57, !dbg !943

57:                                               ; preds = %14, %42, %0
  ret i32 undef, !dbg !944
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_SelectSide(i32 noundef %0) local_unnamed_addr #0 !dbg !945 {
    #dbg_value(i32 %0, !947, !DIExpression(), !949)
  %2 = tail call i32 @Port_HudSwap() #6, !dbg !950
  %3 = icmp ne i32 %0, %2, !dbg !951
  %4 = zext i1 %3 to i32, !dbg !952
    #dbg_value(i32 %4, !948, !DIExpression(), !949)
  %5 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !953
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !954
  store i32 %0, ptr addrspace(271) %6, align 4, !dbg !955
  %7 = tail call i32 @Port_HudSwap() #6, !dbg !956
  %8 = icmp eq i32 %0, %7, !dbg !957
  %9 = select i1 %8, i32 16, i32 17, !dbg !957
  tail call void @Port_GsMarker(i32 noundef %9) #6, !dbg !958
  %10 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !959
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !960
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !960
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !961
  %14 = and i32 %13, -3, !dbg !962
  %15 = select i1 %3, i32 2, i32 0, !dbg !963
  %16 = or disjoint i32 %14, %15, !dbg !964
  store i32 %16, ptr addrspace(271) %12, align 4, !dbg !965
  %17 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !966
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !967
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !967
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 224, !dbg !966
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !968
  tail call void @HudSprite_SetMirror(ptr noundef %21, i32 noundef %4) #6, !dbg !969
  %22 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !970
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !971
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !971
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 252, !dbg !970
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !972
  tail call void @HudSprite_SetMirror(ptr noundef %26, i32 noundef %4) #6, !dbg !973
  %27 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !974
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !975
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !975
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !976
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 104, !dbg !977
  %32 = getelementptr inbounds i32, ptr addrspace(271) %31, i32 %0, !dbg !978
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !978
  tail call void @HudNode_Show(ptr noundef %30, i32 noundef %33) #6, !dbg !979
  ret void, !dbg !980
}

; Function Attrs: noimplicitfloat
declare !dbg !981 dso_local i32 @Port_HudSwap() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !984 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !985 dso_local void @HudSprite_SetMirror(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudTeam_SetTargetHp(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !986 {
    #dbg_value(i32 %0, !990, !DIExpression(), !992)
    #dbg_value(i32 %1, !991, !DIExpression(), !992)
  %3 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !993
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !994
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !993
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !995
  ret void, !dbg !996
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudTeam_SetTargetHpMax(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !997 {
    #dbg_value(i32 %0, !999, !DIExpression(), !1001)
    #dbg_value(i32 %1, !1000, !DIExpression(), !1001)
  %3 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1002
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1003
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !1002
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !1004
  ret void, !dbg !1005
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_SetSwitchGauge(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1006 {
    #dbg_value(i32 %0, !1008, !DIExpression(), !1010)
    #dbg_value(i32 %1, !1009, !DIExpression(), !1010)
  %3 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1011
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !1013
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !1011
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1011
  %7 = icmp ne i32 %6, 100000, !dbg !1014
  %8 = icmp eq i32 %1, 100000
  %9 = and i1 %8, %7, !dbg !1015
  br i1 %9, label %10, label %15, !dbg !1015

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !1016
  %12 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %11, i32 %0, !dbg !1018
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1019
  tail call void @Ramp_Start(ptr noundef %13, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #6, !dbg !1020
  %14 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1021
  br label %15, !dbg !1022

15:                                               ; preds = %10, %2
  %16 = phi ptr addrspace(271) [ %14, %10 ], [ %3, %2 ], !dbg !1021
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 32, !dbg !1023
  %18 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %0, !dbg !1021
  store i32 %1, ptr addrspace(271) %18, align 4, !dbg !1024
  ret void, !dbg !1025
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudTeam_SetTarget(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1026 {
    #dbg_value(i32 %0, !1028, !DIExpression(), !1030)
    #dbg_value(i32 %1, !1029, !DIExpression(), !1030)
  %3 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1031
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 272, !dbg !1032
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !1031
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !1033
  ret void, !dbg !1034
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudTeam_SetReserveCount(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !1035 {
    #dbg_value(i32 %0, !1037, !DIExpression(), !1039)
    #dbg_value(i32 %1, !1038, !DIExpression(), !1039)
  %3 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1040
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !1041
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !1040
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !1042
  %6 = icmp ne i32 %1, 0, !dbg !1043
  %7 = zext i1 %6 to i32, !dbg !1044
  %8 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1045
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 104, !dbg !1046
  %10 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %0, !dbg !1045
  store i32 %7, ptr addrspace(271) %10, align 4, !dbg !1047
  ret void, !dbg !1048
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_SlideOut(float noundef %0) local_unnamed_addr #0 !dbg !1049 {
    #dbg_value(float %0, !1053, !DIExpression(), !1054)
  %2 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1055
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 304, !dbg !1056
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1057
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 0.000000e+00, float noundef 1.000000e+00) #6, !dbg !1058
  ret void, !dbg !1059
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_SlideIn(float noundef %0) local_unnamed_addr #0 !dbg !1060 {
    #dbg_value(float %0, !1062, !DIExpression(), !1063)
  %2 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1064
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 304, !dbg !1065
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1066
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 1.000000e+00, float noundef 0.000000e+00) #6, !dbg !1067
  ret void, !dbg !1068
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_SetSwitching(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1069 {
    #dbg_value(i32 %0, !1071, !DIExpression(), !1073)
    #dbg_value(i32 %1, !1072, !DIExpression(), !1073)
  %3 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1074
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !1076
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !1074
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1074
  %7 = icmp eq i32 %6, %1, !dbg !1077
  br i1 %7, label %15, label %8, !dbg !1078

8:                                                ; preds = %2
  %9 = icmp eq i32 %1, 0, !dbg !1079
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !1082
  %11 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %10, i32 %0, !dbg !1082
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1082
  br i1 %9, label %14, label %13, !dbg !1083

13:                                               ; preds = %8
  tail call void @Ramp_Start(ptr noundef %12, float noundef 0x3FD3333320000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #6, !dbg !1084
  br label %15, !dbg !1086

14:                                               ; preds = %8
  tail call void @Ramp_Start(ptr noundef %12, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #6, !dbg !1087
  br label %15

15:                                               ; preds = %13, %14, %2
  %16 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1089
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 160, !dbg !1090
  %18 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %0, !dbg !1089
  store i32 %1, ptr addrspace(271) %18, align 4, !dbg !1091
  ret void, !dbg !1092
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_StartFlipNext(i32 noundef %0) local_unnamed_addr #0 !dbg !1093 {
    #dbg_value(i32 %0, !1095, !DIExpression(), !1098)
  %2 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1099
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !1100
  %4 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %3, i32 %0, !dbg !1101
    #dbg_value(ptr addrspace(271) %4, !1096, !DIExpression(), !1098)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 216, !dbg !1102
  %6 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %5, i32 %0, !dbg !1103
    #dbg_value(ptr addrspace(271) %6, !1097, !DIExpression(), !1098)
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1104
  tail call void @Ramp_Start(ptr noundef %7, float noundef 2.500000e-01, float noundef 1.000000e+00, float noundef 0.000000e+00) #6, !dbg !1105
  %8 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1106
  tail call void @Ramp_Start(ptr noundef %8, float noundef 2.500000e-01, float noundef 0.000000e+00, float noundef -1.000000e+00) #6, !dbg !1107
  %9 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1108
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 272, !dbg !1109
  %11 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %0, !dbg !1108
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1110
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 280, !dbg !1111
  %14 = getelementptr inbounds i32, ptr addrspace(271) %13, i32 %0, !dbg !1112
  store i32 %12, ptr addrspace(271) %14, align 4, !dbg !1113
  %15 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1114
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !1115
  %17 = getelementptr inbounds i32, ptr addrspace(271) %16, i32 %0, !dbg !1114
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1116
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 288, !dbg !1117
  %20 = getelementptr inbounds i32, ptr addrspace(271) %19, i32 %0, !dbg !1118
  store i32 %18, ptr addrspace(271) %20, align 4, !dbg !1119
  %21 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1120
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 24, !dbg !1121
  %23 = getelementptr inbounds i32, ptr addrspace(271) %22, i32 %0, !dbg !1120
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1122
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 296, !dbg !1123
  %26 = getelementptr inbounds i32, ptr addrspace(271) %25, i32 %0, !dbg !1124
  store i32 %24, ptr addrspace(271) %26, align 4, !dbg !1125
  %27 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1126
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 264, !dbg !1127
  %29 = getelementptr inbounds i32, ptr addrspace(271) %28, i32 %0, !dbg !1126
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !1128
  ret void, !dbg !1129
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_StartFlipPrev(i32 noundef %0) local_unnamed_addr #0 !dbg !1130 {
    #dbg_value(i32 %0, !1132, !DIExpression(), !1135)
  %2 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1136
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !1137
  %4 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %3, i32 %0, !dbg !1138
    #dbg_value(ptr addrspace(271) %4, !1133, !DIExpression(), !1135)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 216, !dbg !1139
  %6 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %5, i32 %0, !dbg !1140
    #dbg_value(ptr addrspace(271) %6, !1134, !DIExpression(), !1135)
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1141
  tail call void @Ramp_Start(ptr noundef %7, float noundef 2.500000e-01, float noundef -1.000000e+00, float noundef 0.000000e+00) #6, !dbg !1142
  %8 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1143
  tail call void @Ramp_Start(ptr noundef %8, float noundef 2.500000e-01, float noundef 0.000000e+00, float noundef 1.000000e+00) #6, !dbg !1144
  %9 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1145
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 272, !dbg !1146
  %11 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %0, !dbg !1145
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1147
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 280, !dbg !1148
  %14 = getelementptr inbounds i32, ptr addrspace(271) %13, i32 %0, !dbg !1149
  store i32 %12, ptr addrspace(271) %14, align 4, !dbg !1150
  %15 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1151
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !1152
  %17 = getelementptr inbounds i32, ptr addrspace(271) %16, i32 %0, !dbg !1151
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1153
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 288, !dbg !1154
  %20 = getelementptr inbounds i32, ptr addrspace(271) %19, i32 %0, !dbg !1155
  store i32 %18, ptr addrspace(271) %20, align 4, !dbg !1156
  %21 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1157
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 24, !dbg !1158
  %23 = getelementptr inbounds i32, ptr addrspace(271) %22, i32 %0, !dbg !1157
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1159
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 296, !dbg !1160
  %26 = getelementptr inbounds i32, ptr addrspace(271) %25, i32 %0, !dbg !1161
  store i32 %24, ptr addrspace(271) %26, align 4, !dbg !1162
  %27 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1163
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 264, !dbg !1164
  %29 = getelementptr inbounds i32, ptr addrspace(271) %28, i32 %0, !dbg !1163
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !1165
  ret void, !dbg !1166
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_Init(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1167 {
    #dbg_value(ptr %0, !1172, !DIExpression(), !1176)
    #dbg_value(ptr %1, !1173, !DIExpression(), !1176)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 328, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1177
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1178
  store ptr addrspace(271) %4, ptr @gHudTeam, align 4, !dbg !1179
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 328) #6, !dbg !1180
  %6 = tail call ptr @Heap_Alloc(i32 noundef 336, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1181
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1182
  %8 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1183
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1184
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !1185
  %10 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1186
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1187
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1187
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1186
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 336) #6, !dbg !1188
  %15 = tail call ptr @Heap_Alloc(i32 noundef 504, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1189
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1190
  %17 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1191
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !1192
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !1193
  %19 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1194
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !1195
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1195
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1194
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 504) #6, !dbg !1196
  %24 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1197
  %25 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1198
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 4, !dbg !1199
  %26 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1200
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !1201
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1201
    #dbg_value(ptr addrspace(271) %28, !1174, !DIExpression(), !1176)
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1202
  tail call void @HudSprite_Show(ptr noundef %29, i32 noundef 1) #6, !dbg !1203
  tail call void @HudSprite_InitTex(ptr noundef %29, ptr noundef %1, i32 noundef 23, i32 noundef 0) #6, !dbg !1204
  tail call void @HudSprite_SetRect(ptr noundef %29, i32 noundef 0, i32 noundef 94, i32 noundef 0, i32 noundef 20) #6, !dbg !1205
  tail call void @HudSprite_SetUv(ptr noundef %29, i32 noundef 0, i32 noundef 94, i32 noundef 0, i32 noundef 20) #6, !dbg !1206
  %30 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1207
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !1208
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1208
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 224, !dbg !1209
    #dbg_value(ptr addrspace(271) %33, !1174, !DIExpression(), !1176)
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1210
  tail call void @HudSprite_Show(ptr noundef %34, i32 noundef 1) #6, !dbg !1211
  tail call void @HudSprite_InitPlain(ptr noundef %34, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #6, !dbg !1212
  tail call void @HudSprite_SetRect(ptr noundef %34, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #6, !dbg !1213
  %35 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1214
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !1215
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !1215
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 252, !dbg !1216
    #dbg_value(ptr addrspace(271) %38, !1174, !DIExpression(), !1176)
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1217
  tail call void @HudSprite_Show(ptr noundef %39, i32 noundef 1) #6, !dbg !1218
  tail call void @HudSprite_InitPlain(ptr noundef %39, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #6, !dbg !1219
  tail call void @HudSprite_SetRect(ptr noundef %39, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #6, !dbg !1220
  %40 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1221
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !1222
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !1222
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 28, !dbg !1223
    #dbg_value(ptr addrspace(271) %43, !1174, !DIExpression(), !1176)
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1224
  tail call void @HudSprite_Show(ptr noundef %44, i32 noundef 1) #6, !dbg !1225
  tail call void @HudSprite_InitTex(ptr noundef %44, ptr noundef %1, i32 noundef 24, i32 noundef 0) #6, !dbg !1226
  tail call void @HudSprite_SetRect(ptr noundef %44, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !1227
  tail call void @HudSprite_SetUv(ptr noundef %44, i32 noundef 0, i32 noundef 32, i32 noundef 16, i32 noundef 32) #6, !dbg !1228
  %45 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1229
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !1230
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !1230
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 84, !dbg !1231
    #dbg_value(ptr addrspace(271) %48, !1174, !DIExpression(), !1176)
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1232
  tail call void @HudSprite_Show(ptr noundef %49, i32 noundef 1) #6, !dbg !1233
  tail call void @HudSprite_InitTex(ptr noundef %49, ptr noundef %1, i32 noundef 24, i32 noundef 0) #6, !dbg !1234
  tail call void @HudSprite_SetRect(ptr noundef %49, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !1235
  tail call void @HudSprite_SetUv(ptr noundef %49, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !1236
  %50 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1237
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !1238
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !1238
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 56, !dbg !1239
    #dbg_value(ptr addrspace(271) %53, !1174, !DIExpression(), !1176)
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1240
  tail call void @HudSprite_Show(ptr noundef %54, i32 noundef 1) #6, !dbg !1241
  tail call void @HudSprite_InitTex(ptr noundef %54, ptr noundef %1, i32 noundef 24, i32 noundef 0) #6, !dbg !1242
  tail call void @HudSprite_SetRect(ptr noundef %54, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !1243
  tail call void @HudSprite_SetUv(ptr noundef %54, i32 noundef 0, i32 noundef 32, i32 noundef 16, i32 noundef 32) #6, !dbg !1244
  %55 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1245
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !1246
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !1246
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 112, !dbg !1247
    #dbg_value(ptr addrspace(271) %58, !1174, !DIExpression(), !1176)
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1248
  tail call void @HudSprite_Show(ptr noundef %59, i32 noundef 1) #6, !dbg !1249
  tail call void @HudSprite_InitTex(ptr noundef %59, ptr noundef %1, i32 noundef 24, i32 noundef 0) #6, !dbg !1250
  tail call void @HudSprite_SetRect(ptr noundef %59, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !1251
  tail call void @HudSprite_SetUv(ptr noundef %59, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !1252
  %60 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1253
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !1254
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !1254
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 140, !dbg !1255
    #dbg_value(ptr addrspace(271) %63, !1174, !DIExpression(), !1176)
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1256
  tail call void @HudSprite_Show(ptr noundef %64, i32 noundef 1) #6, !dbg !1257
  tail call void @HudSprite_InitTex(ptr noundef %64, ptr noundef %1, i32 noundef 24, i32 noundef 0) #6, !dbg !1258
  tail call void @HudSprite_SetRect(ptr noundef %64, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !1259
  tail call void @HudSprite_SetUv(ptr noundef %64, i32 noundef 0, i32 noundef 32, i32 noundef 16, i32 noundef 32) #6, !dbg !1260
  %65 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1261
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !1262
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !1262
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 168, !dbg !1263
    #dbg_value(ptr addrspace(271) %68, !1174, !DIExpression(), !1176)
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1264
  tail call void @HudSprite_Show(ptr noundef %69, i32 noundef 1) #6, !dbg !1265
  tail call void @HudSprite_InitTex(ptr noundef %69, ptr noundef %1, i32 noundef 24, i32 noundef 0) #6, !dbg !1266
  tail call void @HudSprite_SetRect(ptr noundef %69, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 16) #6, !dbg !1267
  tail call void @HudSprite_SetUv(ptr noundef %69, i32 noundef 64, i32 noundef 96, i32 noundef 0, i32 noundef 16) #6, !dbg !1268
  %70 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1269
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 4, !dbg !1270
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !1270
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 196, !dbg !1271
    #dbg_value(ptr addrspace(271) %73, !1174, !DIExpression(), !1176)
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !1272
  tail call void @HudSprite_Show(ptr noundef %74, i32 noundef 0) #6, !dbg !1273
  tail call void @HudSprite_InitTex(ptr noundef %74, ptr noundef %1, i32 noundef 17, i32 noundef 0) #6, !dbg !1274
  tail call void @HudSprite_SetRect(ptr noundef %74, i32 noundef 0, i32 noundef 48, i32 noundef 0, i32 noundef 16) #6, !dbg !1275
  tail call void @HudSprite_SetUv(ptr noundef %74, i32 noundef 0, i32 noundef 48, i32 noundef 32, i32 noundef 48) #6, !dbg !1276
  tail call void @HudSprite_Move(ptr noundef %74, i32 noundef -3, i32 noundef -3) #6, !dbg !1277
  %75 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1278
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !1279
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !1279
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 280, !dbg !1280
    #dbg_value(ptr addrspace(271) %78, !1174, !DIExpression(), !1176)
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !1281
  tail call void @HudSprite_Show(ptr noundef %79, i32 noundef 1) #6, !dbg !1282
  tail call void @HudSprite_InitTex(ptr noundef %79, ptr noundef %1, i32 noundef 23, i32 noundef 0) #6, !dbg !1283
  tail call void @HudSprite_SetRect(ptr noundef %79, i32 noundef 0, i32 noundef 30, i32 noundef 0, i32 noundef 20) #6, !dbg !1284
  tail call void @HudSprite_SetUv(ptr noundef %79, i32 noundef 96, i32 noundef 126, i32 noundef 0, i32 noundef 20) #6, !dbg !1285
  %80 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1286
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !1287
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !1287
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 308, !dbg !1288
    #dbg_value(ptr addrspace(271) %83, !1174, !DIExpression(), !1176)
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1289
  tail call void @HudSprite_Show(ptr noundef %84, i32 noundef 1) #6, !dbg !1290
  tail call void @HudSprite_InitTex(ptr noundef %84, ptr noundef %1, i32 noundef 24, i32 noundef 0) #6, !dbg !1291
  tail call void @HudSprite_SetRect(ptr noundef %84, i32 noundef 0, i32 noundef 16, i32 noundef 0, i32 noundef 16) #6, !dbg !1292
  tail call void @HudSprite_SetUv(ptr noundef %84, i32 noundef 64, i32 noundef 80, i32 noundef 16, i32 noundef 32) #6, !dbg !1293
  tail call void @HudSprite_Move(ptr noundef %84, i32 noundef -1, i32 noundef 3) #6, !dbg !1294
  %85 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1295
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 8, !dbg !1296
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !1296
    #dbg_value(ptr addrspace(271) %87, !1175, !DIExpression(DW_OP_plus_uconst, 280, DW_OP_stack_value), !1176)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 296, !dbg !1297
  store i32 46, ptr addrspace(271) %88, align 4, !dbg !1298
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 300, !dbg !1299
  store i32 4, ptr addrspace(271) %89, align 4, !dbg !1300
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 312, !dbg !1301
  store i32 2, ptr addrspace(271) %90, align 4, !dbg !1302
  %91 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1303
  %92 = addrspacecast ptr %91 to ptr addrspace(271), !dbg !1304
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 316, !dbg !1305
  store ptr addrspace(271) %92, ptr addrspace(271) %93, align 4, !dbg !1306
  %94 = load i32, ptr addrspace(271) %90, align 4, !dbg !1307
  %95 = shl i32 %94, 2, !dbg !1308
  %96 = tail call ptr @memset(ptr noundef %91, i32 noundef 0, i32 noundef %95) #6, !dbg !1309
  %97 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1310
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 4, !dbg !1311
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !1311
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 28, !dbg !1312
  %101 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !1313
  store ptr addrspace(271) %100, ptr addrspace(271) %101, align 4, !dbg !1314
  %102 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1315
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !1316
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !1316
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 84, !dbg !1317
  %106 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !1318
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 4, !dbg !1319
  store ptr addrspace(271) %105, ptr addrspace(271) %107, align 4, !dbg !1320
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 328, !dbg !1321
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_UpdateHpA to ptr addrspace(271)), ptr addrspace(271) %108, align 4, !dbg !1322
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 332, !dbg !1323
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawHpA to ptr addrspace(271)), ptr addrspace(271) %109, align 4, !dbg !1324
  %110 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1325
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 8, !dbg !1326
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !1326
    #dbg_value(ptr addrspace(271) %112, !1175, !DIExpression(DW_OP_plus_uconst, 336, DW_OP_stack_value), !1176)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 352, !dbg !1327
  store i32 46, ptr addrspace(271) %113, align 4, !dbg !1328
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 356, !dbg !1329
  store i32 4, ptr addrspace(271) %114, align 4, !dbg !1330
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 368, !dbg !1331
  store i32 2, ptr addrspace(271) %115, align 4, !dbg !1332
  %116 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1333
  %117 = addrspacecast ptr %116 to ptr addrspace(271), !dbg !1334
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 372, !dbg !1335
  store ptr addrspace(271) %117, ptr addrspace(271) %118, align 4, !dbg !1336
  %119 = load i32, ptr addrspace(271) %115, align 4, !dbg !1337
  %120 = shl i32 %119, 2, !dbg !1338
  %121 = tail call ptr @memset(ptr noundef %116, i32 noundef 0, i32 noundef %120) #6, !dbg !1339
  %122 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1340
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 4, !dbg !1341
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !1341
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 56, !dbg !1342
  %126 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !1343
  store ptr addrspace(271) %125, ptr addrspace(271) %126, align 4, !dbg !1344
  %127 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1345
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 4, !dbg !1346
  %129 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !1346
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 112, !dbg !1347
  %131 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !1348
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 4, !dbg !1349
  store ptr addrspace(271) %130, ptr addrspace(271) %132, align 4, !dbg !1350
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 384, !dbg !1351
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_UpdateHpB to ptr addrspace(271)), ptr addrspace(271) %133, align 4, !dbg !1352
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 388, !dbg !1353
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawHpB to ptr addrspace(271)), ptr addrspace(271) %134, align 4, !dbg !1354
  %135 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1355
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 8, !dbg !1356
  %137 = load ptr addrspace(271), ptr addrspace(271) %136, align 4, !dbg !1356
    #dbg_value(ptr addrspace(271) %137, !1175, !DIExpression(DW_OP_plus_uconst, 392, DW_OP_stack_value), !1176)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 408, !dbg !1357
  store i32 41, ptr addrspace(271) %138, align 4, !dbg !1358
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 424, !dbg !1359
  store i32 3, ptr addrspace(271) %139, align 4, !dbg !1360
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 412, !dbg !1361
  store i32 12, ptr addrspace(271) %140, align 4, !dbg !1362
  %141 = tail call ptr @Heap_Alloc(i32 noundef 12, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1363
  %142 = addrspacecast ptr %141 to ptr addrspace(271), !dbg !1364
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 428, !dbg !1365
  store ptr addrspace(271) %142, ptr addrspace(271) %143, align 4, !dbg !1366
  %144 = load i32, ptr addrspace(271) %139, align 4, !dbg !1367
  %145 = shl i32 %144, 2, !dbg !1368
  %146 = tail call ptr @memset(ptr noundef %141, i32 noundef 0, i32 noundef %145) #6, !dbg !1369
  %147 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1370
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 4, !dbg !1371
  %149 = load ptr addrspace(271), ptr addrspace(271) %148, align 4, !dbg !1371
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 140, !dbg !1372
  %151 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !1373
  store ptr addrspace(271) %150, ptr addrspace(271) %151, align 4, !dbg !1374
  %152 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1375
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 4, !dbg !1376
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !1376
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 168, !dbg !1377
  %156 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !1378
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 4, !dbg !1379
  store ptr addrspace(271) %155, ptr addrspace(271) %157, align 4, !dbg !1380
  %158 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1381
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 4, !dbg !1382
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !1382
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 196, !dbg !1383
  %162 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !1384
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 8, !dbg !1385
  store ptr addrspace(271) %161, ptr addrspace(271) %163, align 4, !dbg !1386
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 440, !dbg !1387
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_UpdateGauge to ptr addrspace(271)), ptr addrspace(271) %164, align 4, !dbg !1388
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 444, !dbg !1389
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawGauge to ptr addrspace(271)), ptr addrspace(271) %165, align 4, !dbg !1390
  %166 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1391
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 8, !dbg !1392
  %168 = load ptr addrspace(271), ptr addrspace(271) %167, align 4, !dbg !1392
    #dbg_value(ptr addrspace(271) %168, !1175, !DIExpression(DW_OP_plus_uconst, 448, DW_OP_stack_value), !1176)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 480, !dbg !1393
  store i32 2, ptr addrspace(271) %169, align 4, !dbg !1394
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 464, !dbg !1395
  store i32 0, ptr addrspace(271) %170, align 4, !dbg !1396
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 468, !dbg !1397
  store i32 0, ptr addrspace(271) %171, align 4, !dbg !1398
  %172 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1399
  %173 = addrspacecast ptr %172 to ptr addrspace(271), !dbg !1400
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 484, !dbg !1401
  store ptr addrspace(271) %173, ptr addrspace(271) %174, align 4, !dbg !1402
  %175 = load i32, ptr addrspace(271) %169, align 4, !dbg !1403
  %176 = shl i32 %175, 2, !dbg !1404
  %177 = tail call ptr @memset(ptr noundef %172, i32 noundef 0, i32 noundef %176) #6, !dbg !1405
  %178 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1406
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 4, !dbg !1407
  %180 = load ptr addrspace(271), ptr addrspace(271) %179, align 4, !dbg !1407
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 280, !dbg !1408
  %182 = load ptr addrspace(271), ptr addrspace(271) %174, align 4, !dbg !1409
  store ptr addrspace(271) %181, ptr addrspace(271) %182, align 4, !dbg !1410
  %183 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1411
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 4, !dbg !1412
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !1412
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 308, !dbg !1413
  %187 = load ptr addrspace(271), ptr addrspace(271) %174, align 4, !dbg !1414
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 4, !dbg !1415
  store ptr addrspace(271) %186, ptr addrspace(271) %188, align 4, !dbg !1416
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 500, !dbg !1417
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %189, align 4, !dbg !1418
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 496, !dbg !1419
  store ptr addrspace(271) null, ptr addrspace(271) %190, align 4, !dbg !1420
  %191 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1421
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 8, !dbg !1422
  %193 = load ptr addrspace(271), ptr addrspace(271) %192, align 4, !dbg !1422
    #dbg_value(ptr addrspace(271) %193, !1175, !DIExpression(DW_OP_plus_uconst, 168, DW_OP_stack_value), !1176)
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 184, !dbg !1423
  store i32 14, ptr addrspace(271) %194, align 4, !dbg !1424
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 200, !dbg !1425
  store i32 2, ptr addrspace(271) %195, align 4, !dbg !1426
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 188, !dbg !1427
  store i32 0, ptr addrspace(271) %196, align 4, !dbg !1428
  %197 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1429
  %198 = addrspacecast ptr %197 to ptr addrspace(271), !dbg !1430
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 204, !dbg !1431
  store ptr addrspace(271) %198, ptr addrspace(271) %199, align 4, !dbg !1432
  %200 = load i32, ptr addrspace(271) %195, align 4, !dbg !1433
  %201 = shl i32 %200, 2, !dbg !1434
  %202 = tail call ptr @memset(ptr noundef %197, i32 noundef 0, i32 noundef %201) #6, !dbg !1435
  %203 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1436
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 4, !dbg !1437
  %205 = load ptr addrspace(271), ptr addrspace(271) %204, align 4, !dbg !1437
  %206 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !1438
  store ptr addrspace(271) %205, ptr addrspace(271) %206, align 4, !dbg !1439
  %207 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1440
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 4, !dbg !1441
  %209 = load ptr addrspace(271), ptr addrspace(271) %208, align 4, !dbg !1441
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 224, !dbg !1442
  %211 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !1443
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 4, !dbg !1444
  store ptr addrspace(271) %210, ptr addrspace(271) %212, align 4, !dbg !1445
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 208, !dbg !1446
  store i32 2, ptr addrspace(271) %213, align 4, !dbg !1447
  %214 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1448
  %215 = addrspacecast ptr %214 to ptr addrspace(271), !dbg !1449
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 212, !dbg !1450
  store ptr addrspace(271) %215, ptr addrspace(271) %216, align 4, !dbg !1451
  %217 = load i32, ptr addrspace(271) %213, align 4, !dbg !1452
  %218 = shl i32 %217, 2, !dbg !1453
  %219 = tail call ptr @memset(ptr noundef %214, i32 noundef 0, i32 noundef %218) #6, !dbg !1454
  %220 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1455
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 8, !dbg !1456
  %222 = load ptr addrspace(271), ptr addrspace(271) %221, align 4, !dbg !1456
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 280, !dbg !1457
  %224 = load ptr addrspace(271), ptr addrspace(271) %216, align 4, !dbg !1458
  store ptr addrspace(271) %223, ptr addrspace(271) %224, align 4, !dbg !1459
  %225 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1460
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 8, !dbg !1461
  %227 = load ptr addrspace(271), ptr addrspace(271) %226, align 4, !dbg !1461
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 392, !dbg !1462
  %229 = load ptr addrspace(271), ptr addrspace(271) %216, align 4, !dbg !1463
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 4, !dbg !1464
  store ptr addrspace(271) %228, ptr addrspace(271) %230, align 4, !dbg !1465
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 216, !dbg !1466
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_UpdateFaceA to ptr addrspace(271)), ptr addrspace(271) %231, align 4, !dbg !1467
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 220, !dbg !1468
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawFaceA to ptr addrspace(271)), ptr addrspace(271) %232, align 4, !dbg !1469
  %233 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1470
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 8, !dbg !1471
  %235 = load ptr addrspace(271), ptr addrspace(271) %234, align 4, !dbg !1471
    #dbg_value(ptr addrspace(271) %235, !1175, !DIExpression(DW_OP_plus_uconst, 224, DW_OP_stack_value), !1176)
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 240, !dbg !1472
  store i32 14, ptr addrspace(271) %236, align 4, !dbg !1473
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 256, !dbg !1474
  store i32 2, ptr addrspace(271) %237, align 4, !dbg !1475
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 244, !dbg !1476
  store i32 0, ptr addrspace(271) %238, align 4, !dbg !1477
  %239 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1478
  %240 = addrspacecast ptr %239 to ptr addrspace(271), !dbg !1479
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 260, !dbg !1480
  store ptr addrspace(271) %240, ptr addrspace(271) %241, align 4, !dbg !1481
  %242 = load i32, ptr addrspace(271) %237, align 4, !dbg !1482
  %243 = shl i32 %242, 2, !dbg !1483
  %244 = tail call ptr @memset(ptr noundef %239, i32 noundef 0, i32 noundef %243) #6, !dbg !1484
  %245 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1485
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 4, !dbg !1486
  %247 = load ptr addrspace(271), ptr addrspace(271) %246, align 4, !dbg !1486
  %248 = load ptr addrspace(271), ptr addrspace(271) %241, align 4, !dbg !1487
  store ptr addrspace(271) %247, ptr addrspace(271) %248, align 4, !dbg !1488
  %249 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1489
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 4, !dbg !1490
  %251 = load ptr addrspace(271), ptr addrspace(271) %250, align 4, !dbg !1490
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 252, !dbg !1491
  %253 = load ptr addrspace(271), ptr addrspace(271) %241, align 4, !dbg !1492
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 4, !dbg !1493
  store ptr addrspace(271) %252, ptr addrspace(271) %254, align 4, !dbg !1494
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 264, !dbg !1495
  store i32 2, ptr addrspace(271) %255, align 4, !dbg !1496
  %256 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1497
  %257 = addrspacecast ptr %256 to ptr addrspace(271), !dbg !1498
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 268, !dbg !1499
  store ptr addrspace(271) %257, ptr addrspace(271) %258, align 4, !dbg !1500
  %259 = load i32, ptr addrspace(271) %255, align 4, !dbg !1501
  %260 = shl i32 %259, 2, !dbg !1502
  %261 = tail call ptr @memset(ptr noundef %256, i32 noundef 0, i32 noundef %260) #6, !dbg !1503
  %262 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1504
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 8, !dbg !1505
  %264 = load ptr addrspace(271), ptr addrspace(271) %263, align 4, !dbg !1505
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 336, !dbg !1506
  %266 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !1507
  store ptr addrspace(271) %265, ptr addrspace(271) %266, align 4, !dbg !1508
  %267 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1509
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 8, !dbg !1510
  %269 = load ptr addrspace(271), ptr addrspace(271) %268, align 4, !dbg !1510
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 392, !dbg !1511
  %271 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !1512
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 4, !dbg !1513
  store ptr addrspace(271) %270, ptr addrspace(271) %272, align 4, !dbg !1514
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 272, !dbg !1515
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_UpdateFaceB to ptr addrspace(271)), ptr addrspace(271) %273, align 4, !dbg !1516
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 276, !dbg !1517
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawFaceB to ptr addrspace(271)), ptr addrspace(271) %274, align 4, !dbg !1518
  %275 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1519
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 8, !dbg !1520
  %277 = load ptr addrspace(271), ptr addrspace(271) %276, align 4, !dbg !1520
    #dbg_value(ptr addrspace(271) %277, !1175, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !1176)
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 96, !dbg !1521
  store i32 2, ptr addrspace(271) %278, align 4, !dbg !1522
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 72, !dbg !1523
  store i32 0, ptr addrspace(271) %279, align 4, !dbg !1524
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 76, !dbg !1525
  store i32 0, ptr addrspace(271) %280, align 4, !dbg !1526
  %281 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1527
  %282 = addrspacecast ptr %281 to ptr addrspace(271), !dbg !1528
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 100, !dbg !1529
  store ptr addrspace(271) %282, ptr addrspace(271) %283, align 4, !dbg !1530
  %284 = load i32, ptr addrspace(271) %278, align 4, !dbg !1531
  %285 = shl i32 %284, 2, !dbg !1532
  %286 = tail call ptr @memset(ptr noundef %281, i32 noundef 0, i32 noundef %285) #6, !dbg !1533
  %287 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1534
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 8, !dbg !1535
  %289 = load ptr addrspace(271), ptr addrspace(271) %288, align 4, !dbg !1535
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 168, !dbg !1536
  %291 = load ptr addrspace(271), ptr addrspace(271) %283, align 4, !dbg !1537
  store ptr addrspace(271) %290, ptr addrspace(271) %291, align 4, !dbg !1538
  %292 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1539
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 8, !dbg !1540
  %294 = load ptr addrspace(271), ptr addrspace(271) %293, align 4, !dbg !1540
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 448, !dbg !1541
  %296 = load ptr addrspace(271), ptr addrspace(271) %283, align 4, !dbg !1542
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 4, !dbg !1543
  store ptr addrspace(271) %295, ptr addrspace(271) %297, align 4, !dbg !1544
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 108, !dbg !1545
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %298, align 4, !dbg !1546
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 104, !dbg !1547
  store ptr addrspace(271) null, ptr addrspace(271) %299, align 4, !dbg !1548
  %300 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1549
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 8, !dbg !1550
  %302 = load ptr addrspace(271), ptr addrspace(271) %301, align 4, !dbg !1550
    #dbg_value(ptr addrspace(271) %302, !1175, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !1176)
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 152, !dbg !1551
  store i32 2, ptr addrspace(271) %303, align 4, !dbg !1552
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 128, !dbg !1553
  store i32 0, ptr addrspace(271) %304, align 4, !dbg !1554
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 132, !dbg !1555
  store i32 0, ptr addrspace(271) %305, align 4, !dbg !1556
  %306 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1557
  %307 = addrspacecast ptr %306 to ptr addrspace(271), !dbg !1558
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 156, !dbg !1559
  store ptr addrspace(271) %307, ptr addrspace(271) %308, align 4, !dbg !1560
  %309 = load i32, ptr addrspace(271) %303, align 4, !dbg !1561
  %310 = shl i32 %309, 2, !dbg !1562
  %311 = tail call ptr @memset(ptr noundef %306, i32 noundef 0, i32 noundef %310) #6, !dbg !1563
  %312 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1564
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 8, !dbg !1565
  %314 = load ptr addrspace(271), ptr addrspace(271) %313, align 4, !dbg !1565
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %314, i32 224, !dbg !1566
  %316 = load ptr addrspace(271), ptr addrspace(271) %308, align 4, !dbg !1567
  store ptr addrspace(271) %315, ptr addrspace(271) %316, align 4, !dbg !1568
  %317 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1569
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 8, !dbg !1570
  %319 = load ptr addrspace(271), ptr addrspace(271) %318, align 4, !dbg !1570
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %319, i32 448, !dbg !1571
  %321 = load ptr addrspace(271), ptr addrspace(271) %308, align 4, !dbg !1572
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 4, !dbg !1573
  store ptr addrspace(271) %320, ptr addrspace(271) %322, align 4, !dbg !1574
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 164, !dbg !1575
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %323, align 4, !dbg !1576
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 160, !dbg !1577
  store ptr addrspace(271) null, ptr addrspace(271) %324, align 4, !dbg !1578
  %325 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1579
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 8, !dbg !1580
  %327 = load ptr addrspace(271), ptr addrspace(271) %326, align 4, !dbg !1580
    #dbg_value(ptr addrspace(271) %327, !1175, !DIExpression(), !1176)
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 20, !dbg !1581
  store i32 66, ptr addrspace(271) %328, align 4, !dbg !1582
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 16, !dbg !1583
  store i32 12, ptr addrspace(271) %329, align 4, !dbg !1584
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 40, !dbg !1585
  store i32 2, ptr addrspace(271) %330, align 4, !dbg !1586
  %331 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !1587
  %332 = addrspacecast ptr %331 to ptr addrspace(271), !dbg !1588
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 44, !dbg !1589
  store ptr addrspace(271) %332, ptr addrspace(271) %333, align 4, !dbg !1590
  %334 = load i32, ptr addrspace(271) %330, align 4, !dbg !1591
  %335 = shl i32 %334, 2, !dbg !1592
  %336 = tail call ptr @memset(ptr noundef %331, i32 noundef 0, i32 noundef %335) #6, !dbg !1593
  %337 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1594
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 8, !dbg !1595
  %339 = load ptr addrspace(271), ptr addrspace(271) %338, align 4, !dbg !1595
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 56, !dbg !1596
  %341 = load ptr addrspace(271), ptr addrspace(271) %333, align 4, !dbg !1597
  store ptr addrspace(271) %340, ptr addrspace(271) %341, align 4, !dbg !1598
  %342 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1599
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %342, i32 8, !dbg !1600
  %344 = load ptr addrspace(271), ptr addrspace(271) %343, align 4, !dbg !1600
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %344, i32 112, !dbg !1601
  %346 = load ptr addrspace(271), ptr addrspace(271) %333, align 4, !dbg !1602
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %346, i32 4, !dbg !1603
  store ptr addrspace(271) %345, ptr addrspace(271) %347, align 4, !dbg !1604
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 52, !dbg !1605
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %348, align 4, !dbg !1606
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 48, !dbg !1607
  store ptr addrspace(271) addrspacecast (ptr @HudTeam_UpdateRoot to ptr addrspace(271)), ptr addrspace(271) %349, align 4, !dbg !1608
  %350 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1609
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 8, !dbg !1610
  %352 = load ptr addrspace(271), ptr addrspace(271) %351, align 4, !dbg !1611
  store ptr addrspace(271) %352, ptr %0, align 4, !dbg !1612
  ret void, !dbg !1613
}

; Function Attrs: noimplicitfloat
declare !dbg !1614 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1618 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1621 dso_local void @HudSprite_SetUv(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1622 dso_local void @HudSprite_InitPlain(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_Term() local_unnamed_addr #0 !dbg !1623 {
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1626
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1628
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1628
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1629
  br i1 %4, label %8, label %5, !dbg !1630

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1631
  tail call void @Heap_Free(ptr noundef %6) #6, !dbg !1633
  %7 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1634
  br label %8, !dbg !1638

8:                                                ; preds = %5, %0
  %9 = phi ptr addrspace(271) [ %1, %0 ], [ %7, %5 ]
  br label %10, !dbg !1639

10:                                               ; preds = %8, %34
  %11 = phi ptr addrspace(271) [ %35, %34 ], [ %9, %8 ]
  %12 = phi i32 [ %36, %34 ], [ 0, %8 ]
    #dbg_value(i32 %12, !1625, !DIExpression(), !1640)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1641
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1641
  %15 = getelementptr inbounds nuw %struct.HudNode, ptr addrspace(271) %14, i32 %12, !dbg !1634
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 36, !dbg !1642
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1642
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1643
  br i1 %18, label %24, label %19, !dbg !1644

19:                                               ; preds = %10
  %20 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1645
  tail call void @Heap_Free(ptr noundef %20) #6, !dbg !1647
  %21 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1648
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1650
  br label %24, !dbg !1651

24:                                               ; preds = %19, %10
  %25 = phi ptr addrspace(271) [ %23, %19 ], [ %14, %10 ], !dbg !1650
  %26 = phi ptr addrspace(271) [ %21, %19 ], [ %11, %10 ], !dbg !1648
  %27 = getelementptr inbounds nuw %struct.HudNode, ptr addrspace(271) %25, i32 %12, !dbg !1648
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 44, !dbg !1652
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !1652
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !1653
  br i1 %30, label %34, label %31, !dbg !1654

31:                                               ; preds = %24
  %32 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1655
  tail call void @Heap_Free(ptr noundef %32) #6, !dbg !1657
  %33 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1634
  br label %34, !dbg !1658

34:                                               ; preds = %24, %31
  %35 = phi ptr addrspace(271) [ %26, %24 ], [ %33, %31 ]
  %36 = add nuw nsw i32 %12, 1, !dbg !1659
    #dbg_value(i32 %36, !1625, !DIExpression(), !1640)
  %37 = icmp eq i32 %36, 9, !dbg !1660
  br i1 %37, label %38, label %10, !dbg !1661, !llvm.loop !1662

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !1664
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !1664
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !1666
  br i1 %41, label %45, label %42, !dbg !1667

42:                                               ; preds = %38
  %43 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1668
  tail call void @Heap_Free(ptr noundef %43) #6, !dbg !1670
  %44 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1671
  br label %45, !dbg !1673

45:                                               ; preds = %42, %38
  %46 = phi ptr addrspace(271) [ %44, %42 ], [ %35, %38 ], !dbg !1671
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !1674
  br i1 %47, label %50, label %48, !dbg !1675

48:                                               ; preds = %45
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1676
  tail call void @Heap_Free(ptr noundef %49) #6, !dbg !1678
  br label %50, !dbg !1679

50:                                               ; preds = %48, %45
  ret void, !dbg !1680
}

; Function Attrs: noimplicitfloat
declare !dbg !1681 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTeam_Reset() local_unnamed_addr #0 !dbg !1684 {
    #dbg_value(i32 0, !1686, !DIExpression(), !1687)
    #dbg_value(i32 0, !1686, !DIExpression(), !1687)
  %1 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1688
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !1691
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1692
  %3 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1693
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !1694
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !1695
  %5 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1696
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !1697
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !1698
  %7 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1699
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !1700
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1701
  %9 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1702
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !1703
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !1704
  %11 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1705
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 160, !dbg !1706
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !1707
  %13 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1708
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 264, !dbg !1709
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !1710
  %15 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1711
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 272, !dbg !1712
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !1713
  %17 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1714
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 280, !dbg !1715
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !1716
  %19 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1717
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 288, !dbg !1718
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !1719
  %21 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1720
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 296, !dbg !1721
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !1722
  %23 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1723
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 56, !dbg !1724
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1725
  %26 = tail call ptr @memset(ptr noundef %25, i32 noundef 0, i32 noundef 24) #6, !dbg !1726
  %27 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1727
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 112, !dbg !1728
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1729
  %30 = tail call ptr @memset(ptr noundef %29, i32 noundef 0, i32 noundef 24) #6, !dbg !1730
  %31 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1731
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 168, !dbg !1732
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1733
  %34 = tail call ptr @memset(ptr noundef %33, i32 noundef 0, i32 noundef 24) #6, !dbg !1734
  %35 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1735
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 216, !dbg !1736
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1737
  %38 = tail call ptr @memset(ptr noundef %37, i32 noundef 0, i32 noundef 24) #6, !dbg !1738
    #dbg_value(i32 1, !1686, !DIExpression(), !1687)
  %39 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1688
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 20, !dbg !1688
  store i32 0, ptr addrspace(271) %40, align 4, !dbg !1739
  %41 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1693
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 28, !dbg !1693
  store i32 0, ptr addrspace(271) %42, align 4, !dbg !1740
  %43 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1696
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 36, !dbg !1696
  store i32 0, ptr addrspace(271) %44, align 4, !dbg !1741
  %45 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1699
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 44, !dbg !1699
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !1742
  %47 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1702
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 108, !dbg !1702
  store i32 0, ptr addrspace(271) %48, align 4, !dbg !1743
  %49 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1705
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 164, !dbg !1705
  store i32 0, ptr addrspace(271) %50, align 4, !dbg !1744
  %51 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1708
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 268, !dbg !1708
  store i32 0, ptr addrspace(271) %52, align 4, !dbg !1745
  %53 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1711
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 276, !dbg !1711
  store i32 0, ptr addrspace(271) %54, align 4, !dbg !1746
  %55 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1714
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 284, !dbg !1714
  store i32 0, ptr addrspace(271) %56, align 4, !dbg !1747
  %57 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1717
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 292, !dbg !1717
  store i32 0, ptr addrspace(271) %58, align 4, !dbg !1748
  %59 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1720
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 300, !dbg !1720
  store i32 0, ptr addrspace(271) %60, align 4, !dbg !1749
  %61 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1723
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 80, !dbg !1723
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1725
  %64 = tail call ptr @memset(ptr noundef %63, i32 noundef 0, i32 noundef 24) #6, !dbg !1726
  %65 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1727
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 136, !dbg !1727
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1729
  %68 = tail call ptr @memset(ptr noundef %67, i32 noundef 0, i32 noundef 24) #6, !dbg !1730
  %69 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1731
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 192, !dbg !1731
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !1733
  %72 = tail call ptr @memset(ptr noundef %71, i32 noundef 0, i32 noundef 24) #6, !dbg !1734
  %73 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1735
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 240, !dbg !1735
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1737
  %76 = tail call ptr @memset(ptr noundef %75, i32 noundef 0, i32 noundef 24) #6, !dbg !1738
    #dbg_value(i32 2, !1686, !DIExpression(), !1687)
  %77 = load ptr addrspace(271), ptr @gHudTeam, align 4, !dbg !1750
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 304, !dbg !1751
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !1752
  %80 = tail call ptr @memset(ptr noundef %79, i32 noundef 0, i32 noundef 24) #6, !dbg !1753
  ret void, !dbg !1754
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!139, !140, !141, !142, !143, !144, !145}
!llvm.ident = !{!146}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHudTeam", scope: !2, file: !69, line: 39, type: !70, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !68, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/hud_a_b.c", directory: "/src")
!4 = !{!5, !8, !10, !12, !14}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !9)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !11)
!11 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !13)
!13 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudNode", file: !19, line: 53, baseType: !20)
!19 = !DIFile(filename: "include/battle/hud_a.h", directory: "/src")
!20 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudNode", file: !19, line: 54, size: 448, elements: !21)
!21 = !{!22, !25, !26, !30, !31, !32, !33, !34, !35, !59, !60, !63, !67}
!22 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !20, file: !19, line: 55, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !24)
!24 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !20, file: !19, line: 56, baseType: !10, size: 32, offset: 32)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !20, file: !19, line: 57, baseType: !27, size: 64, offset: 64)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 64, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 2)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !20, file: !19, line: 58, baseType: !8, size: 32, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !20, file: !19, line: 59, baseType: !8, size: 32, offset: 160)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !20, file: !19, line: 60, baseType: !8, size: 32, offset: 192)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !20, file: !19, line: 61, baseType: !8, size: 32, offset: 224)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "spriteCount", scope: !20, file: !19, line: 62, baseType: !23, size: 32, offset: 256)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "sprites", scope: !20, file: !19, line: 63, baseType: !36, size: 32, offset: 288)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudSprite", file: !19, line: 37, baseType: !39)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudSprite", file: !19, line: 29, size: 224, elements: !40)
!40 = !{!41, !42, !45, !46, !54, !55, !56, !57, !58}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !39, file: !19, line: 30, baseType: !23, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !39, file: !19, line: 31, baseType: !43, size: 16, offset: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !44)
!44 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !39, file: !19, line: 32, baseType: !43, size: 16, offset: 48)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !39, file: !19, line: 33, baseType: !47, size: 64, offset: 64)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudRect", file: !19, line: 26, baseType: !48)
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudRect", file: !19, line: 21, size: 64, elements: !49)
!49 = !{!50, !51, !52, !53}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !48, file: !19, line: 22, baseType: !43, size: 16)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !48, file: !19, line: 23, baseType: !43, size: 16, offset: 16)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !48, file: !19, line: 24, baseType: !43, size: 16, offset: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !48, file: !19, line: 25, baseType: !43, size: 16, offset: 48)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !39, file: !19, line: 35, baseType: !47, size: 64, offset: 128)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !39, file: !19, line: 36, baseType: !12, size: 8, offset: 192)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !39, file: !19, line: 36, baseType: !12, size: 8, offset: 200)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !39, file: !19, line: 36, baseType: !12, size: 8, offset: 208)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !39, file: !19, line: 36, baseType: !12, size: 8, offset: 216)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !20, file: !19, line: 64, baseType: !23, size: 32, offset: 320)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !20, file: !19, line: 65, baseType: !61, size: 32, offset: 352)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !20, file: !19, line: 66, baseType: !64, size: 32, offset: 384)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 32)
!65 = !DISubroutineType(types: !66)
!66 = !{null, null}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !20, file: !19, line: 68, baseType: !14, size: 32, offset: 416)
!68 = !{!0}
!69 = !DIFile(filename: "src/battle/hud_a_b.c", directory: "/src")
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudTeam", file: !19, line: 138, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudTeam", file: !19, line: 114, size: 2624, elements: !73)
!73 = !{!74, !98, !99, !100, !101, !107, !112, !114, !126, !127, !128, !129, !130, !131, !132, !137, !138}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !72, file: !19, line: 115, baseType: !75, size: 32)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudRes", file: !19, line: 51, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudRes", file: !19, line: 47, size: 160, elements: !78)
!78 = !{!79, !80, !84}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !77, file: !19, line: 48, baseType: !8, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !77, file: !19, line: 49, baseType: !81, size: 96, offset: 32)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 3)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !77, file: !19, line: 50, baseType: !85, size: 32, offset: 128)
!85 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !86, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudTex", file: !19, line: 44, baseType: !87)
!87 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudTex", file: !19, line: 40, size: 512, elements: !88)
!88 = !{!89, !93, !94}
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !87, file: !19, line: 41, baseType: !90, size: 320)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 320, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 40)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !87, file: !19, line: 42, baseType: !8, size: 32, offset: 320)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !87, file: !19, line: 43, baseType: !95, size: 160, offset: 352)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 160, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 20)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "sprites", scope: !72, file: !19, line: 116, baseType: !37, size: 32, offset: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !72, file: !19, line: 117, baseType: !62, size: 32, offset: 64)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !72, file: !19, line: 118, baseType: !8, size: 32, offset: 96)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !72, file: !19, line: 119, baseType: !102, size: 128, offset: 128)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudTeamHp", file: !19, line: 109, baseType: !103)
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudTeamHp", file: !19, line: 106, size: 128, elements: !104)
!104 = !{!105, !106}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !103, file: !19, line: 107, baseType: !27, size: 64)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !103, file: !19, line: 108, baseType: !27, size: 64, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "sw", scope: !72, file: !19, line: 123, baseType: !108, size: 128, offset: 256)
!108 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !72, file: !19, line: 120, size: 128, elements: !109)
!109 = !{!110, !111}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !108, file: !19, line: 121, baseType: !27, size: 64)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "reserve", scope: !108, file: !19, line: 122, baseType: !27, size: 64, offset: 64)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "faceRes", scope: !72, file: !19, line: 124, baseType: !113, size: 64, offset: 384)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 64, elements: !28)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !72, file: !19, line: 125, baseType: !115, size: 384, offset: 448)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !116, size: 384, elements: !28)
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !117, line: 37, baseType: !118)
!117 = !DIFile(filename: "include/sys/ramp.h", directory: "/src")
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !117, line: 30, size: 192, elements: !119)
!119 = !{!120, !121, !122, !123, !124, !125}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !118, file: !117, line: 31, baseType: !8, size: 32)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !118, file: !117, line: 32, baseType: !8, size: 32, offset: 32)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !118, file: !117, line: 33, baseType: !10, size: 32, offset: 64)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !118, file: !117, line: 34, baseType: !10, size: 32, offset: 96)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !118, file: !117, line: 35, baseType: !10, size: 32, offset: 128)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !118, file: !117, line: 36, baseType: !10, size: 32, offset: 160)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "shown", scope: !72, file: !19, line: 126, baseType: !27, size: 64, offset: 832)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "slide", scope: !72, file: !19, line: 127, baseType: !115, size: 384, offset: 896)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "switching", scope: !72, file: !19, line: 128, baseType: !27, size: 64, offset: 1280)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "flipA", scope: !72, file: !19, line: 129, baseType: !115, size: 384, offset: 1344)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "flipB", scope: !72, file: !19, line: 130, baseType: !115, size: 384, offset: 1728)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "flipDone", scope: !72, file: !19, line: 131, baseType: !27, size: 64, offset: 2112)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !72, file: !19, line: 135, baseType: !133, size: 128, offset: 2176)
!133 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !72, file: !19, line: 132, size: 128, elements: !134)
!134 = !{!135, !136}
!135 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !133, file: !19, line: 133, baseType: !27, size: 64)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !133, file: !19, line: 134, baseType: !27, size: 64, offset: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "prevHp", scope: !72, file: !19, line: 136, baseType: !102, size: 128, offset: 2304)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "hide", scope: !72, file: !19, line: 137, baseType: !116, size: 192, offset: 2432)
!139 = !{i32 7, !"Dwarf Version", i32 4}
!140 = !{i32 2, !"Debug Info Version", i32 3}
!141 = !{i32 1, !"wchar_size", i32 2}
!142 = !{i32 8, !"PIC Level", i32 2}
!143 = !{i32 7, !"uwtable", i32 2}
!144 = !{i32 1, !"MaxTLSAlign", i32 65536}
!145 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!146 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!147 = distinct !DISubprogram(name: "HudTeam_GsBeginMask", scope: !69, file: !69, line: 69, type: !148, scopeLine: 69, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !150, keyInstructions: true)
!148 = !DISubroutineType(types: !149)
!149 = !{null}
!150 = !{!151}
!151 = !DILocalVariable(name: "pkt", scope: !147, file: !69, line: 70, type: !152)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 768, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 24)
!155 = distinct !DIAssignID()
!156 = !DILocation(line: 0, scope: !147)
!157 = !DILocation(line: 70, column: 5, scope: !147)
!158 = !DILocation(line: 70, column: 19, scope: !147, atomGroup: 1, atomRank: 1)
!159 = distinct !DIAssignID()
!160 = !DILocation(line: 70, column: 19, scope: !147)
!161 = distinct !DIAssignID()
!162 = distinct !DIAssignID()
!163 = distinct !DIAssignID()
!164 = distinct !DIAssignID()
!165 = distinct !DIAssignID()
!166 = distinct !DIAssignID()
!167 = distinct !DIAssignID()
!168 = distinct !DIAssignID()
!169 = distinct !DIAssignID()
!170 = distinct !DIAssignID()
!171 = distinct !DIAssignID()
!172 = !DILocation(line: 74, column: 17, scope: !147)
!173 = !DILocation(line: 74, column: 23, scope: !147)
!174 = !DILocation(line: 74, column: 10, scope: !147)
!175 = !DILocation(line: 74, column: 10, scope: !147, atomGroup: 1, atomRank: 3)
!176 = distinct !DIAssignID()
!177 = distinct !DIAssignID()
!178 = distinct !DIAssignID()
!179 = distinct !DIAssignID()
!180 = distinct !DIAssignID()
!181 = distinct !DIAssignID()
!182 = distinct !DIAssignID()
!183 = distinct !DIAssignID()
!184 = distinct !DIAssignID()
!185 = distinct !DIAssignID()
!186 = distinct !DIAssignID()
!187 = distinct !DIAssignID()
!188 = !DILocation(line: 79, column: 5, scope: !147)
!189 = !DILocation(line: 80, column: 1, scope: !147)
!190 = !DILocation(line: 80, column: 1, scope: !147, atomGroup: 2, atomRank: 1)
!191 = !DISubprogram(name: "Dma_AddData", scope: !192, file: !192, line: 120, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!192 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!193 = !DISubroutineType(types: !194)
!194 = !{null, !195, !8}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!196 = distinct !DISubprogram(name: "HudTeam_GsEndMask", scope: !69, file: !69, line: 83, type: !148, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !197, keyInstructions: true)
!197 = !{!198}
!198 = !DILocalVariable(name: "pkt", scope: !196, file: !69, line: 84, type: !152)
!199 = distinct !DIAssignID()
!200 = !DILocation(line: 0, scope: !196)
!201 = !DILocation(line: 84, column: 5, scope: !196)
!202 = !DILocation(line: 84, column: 19, scope: !196, atomGroup: 1, atomRank: 1)
!203 = distinct !DIAssignID()
!204 = !DILocation(line: 84, column: 19, scope: !196)
!205 = distinct !DIAssignID()
!206 = distinct !DIAssignID()
!207 = distinct !DIAssignID()
!208 = distinct !DIAssignID()
!209 = distinct !DIAssignID()
!210 = distinct !DIAssignID()
!211 = distinct !DIAssignID()
!212 = distinct !DIAssignID()
!213 = distinct !DIAssignID()
!214 = distinct !DIAssignID()
!215 = distinct !DIAssignID()
!216 = !DILocation(line: 88, column: 17, scope: !196)
!217 = !DILocation(line: 88, column: 23, scope: !196)
!218 = !DILocation(line: 88, column: 10, scope: !196)
!219 = !DILocation(line: 88, column: 10, scope: !196, atomGroup: 1, atomRank: 3)
!220 = distinct !DIAssignID()
!221 = distinct !DIAssignID()
!222 = distinct !DIAssignID()
!223 = distinct !DIAssignID()
!224 = distinct !DIAssignID()
!225 = distinct !DIAssignID()
!226 = distinct !DIAssignID()
!227 = distinct !DIAssignID()
!228 = distinct !DIAssignID()
!229 = distinct !DIAssignID()
!230 = distinct !DIAssignID()
!231 = distinct !DIAssignID()
!232 = !DILocation(line: 93, column: 5, scope: !196)
!233 = !DILocation(line: 94, column: 1, scope: !196)
!234 = !DILocation(line: 94, column: 1, scope: !196, atomGroup: 2, atomRank: 1)
!235 = distinct !DISubprogram(name: "HudTeam_UpdateRoot", scope: !69, file: !69, line: 98, type: !15, scopeLine: 98, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !236, keyInstructions: true)
!236 = !{!237, !238, !240, !241, !242, !243, !244}
!237 = !DILocalVariable(name: "node", arg: 1, scope: !235, file: !69, line: 98, type: !17)
!238 = !DILocalVariable(name: "slide", scope: !235, file: !69, line: 99, type: !239)
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 32)
!240 = !DILocalVariable(name: "flipA", scope: !235, file: !69, line: 100, type: !239)
!241 = !DILocalVariable(name: "flipB", scope: !235, file: !69, line: 101, type: !239)
!242 = !DILocalVariable(name: "group", scope: !235, file: !69, line: 102, type: !62)
!243 = !DILocalVariable(name: "x", scope: !235, file: !69, line: 103, type: !10)
!244 = !DILocalVariable(name: "y", scope: !235, file: !69, line: 104, type: !10)
!245 = !DILocation(line: 0, scope: !235)
!246 = !DILocation(line: 99, column: 36, scope: !235)
!247 = !DILocation(line: 99, column: 46, scope: !235)
!248 = !DILocation(line: 99, column: 62, scope: !235)
!249 = !DILocation(line: 99, column: 36, scope: !235, atomGroup: 1, atomRank: 2)
!250 = !DILocation(line: 100, column: 46, scope: !235)
!251 = !DILocation(line: 100, column: 36, scope: !235, atomGroup: 2, atomRank: 2)
!252 = !DILocation(line: 101, column: 46, scope: !235)
!253 = !DILocation(line: 101, column: 36, scope: !235, atomGroup: 3, atomRank: 2)
!254 = !DILocation(line: 106, column: 11, scope: !255)
!255 = distinct !DILexicalBlock(scope: !235, file: !69, line: 106, column: 9)
!256 = !DILocation(line: 106, column: 29, scope: !255)
!257 = !DILocation(line: 106, column: 35, scope: !255)
!258 = !DILocation(line: 106, column: 35, scope: !255, atomGroup: 4, atomRank: 2)
!259 = !DILocation(line: 106, column: 9, scope: !255, atomGroup: 4, atomRank: 1)
!260 = !DILocation(line: 107, column: 19, scope: !261)
!261 = distinct !DILexicalBlock(scope: !255, file: !69, line: 106, column: 45)
!262 = !DILocation(line: 107, column: 9, scope: !261)
!263 = !DILocation(line: 108, column: 13, scope: !264)
!264 = distinct !DILexicalBlock(scope: !261, file: !69, line: 108, column: 13)
!265 = !DILocation(line: 108, column: 23, scope: !264)
!266 = !DILocation(line: 108, column: 28, scope: !264, atomGroup: 5, atomRank: 2)
!267 = !DILocation(line: 108, column: 28, scope: !264, atomGroup: 5, atomRank: 1)
!268 = !DILocation(line: 109, column: 34, scope: !269)
!269 = distinct !DILexicalBlock(scope: !264, file: !69, line: 108, column: 34)
!270 = !DILocation(line: 109, column: 23, scope: !269)
!271 = !DILocation(line: 109, column: 13, scope: !269)
!272 = !DILocation(line: 110, column: 9, scope: !269)
!273 = !DILocation(line: 112, column: 39, scope: !235)
!274 = !DILocation(line: 112, column: 45, scope: !235)
!275 = !DILocation(line: 112, column: 26, scope: !235)
!276 = !DILocation(line: 112, column: 73, scope: !235)
!277 = !DILocation(line: 112, column: 88, scope: !235)
!278 = !DILocation(line: 112, column: 94, scope: !235)
!279 = !DILocation(line: 112, column: 67, scope: !235)
!280 = !DILocation(line: 112, column: 65, scope: !235)
!281 = !DILocation(line: 112, column: 114, scope: !235)
!282 = !DILocation(line: 113, column: 38, scope: !235)
!283 = !DILocation(line: 113, column: 19, scope: !235)
!284 = !DILocation(line: 113, column: 87, scope: !235)
!285 = !DILocation(line: 113, column: 60, scope: !235)
!286 = !DILocation(line: 113, column: 58, scope: !235)
!287 = !DILocation(line: 113, column: 107, scope: !235)
!288 = !DILocation(line: 112, column: 5, scope: !235)
!289 = !DILocation(line: 114, column: 11, scope: !290)
!290 = distinct !DILexicalBlock(scope: !235, file: !69, line: 114, column: 9)
!291 = !DILocation(line: 114, column: 29, scope: !290)
!292 = !DILocation(line: 114, column: 35, scope: !290)
!293 = !DILocation(line: 114, column: 35, scope: !290, atomGroup: 6, atomRank: 2)
!294 = !DILocation(line: 114, column: 9, scope: !290, atomGroup: 6, atomRank: 1)
!295 = !DILocation(line: 115, column: 23, scope: !296)
!296 = distinct !DILexicalBlock(scope: !297, file: !69, line: 115, column: 13)
!297 = distinct !DILexicalBlock(scope: !290, file: !69, line: 114, column: 45)
!298 = !DILocation(line: 115, column: 13, scope: !296)
!299 = !DILocation(line: 115, column: 13, scope: !296, atomGroup: 7, atomRank: 2)
!300 = !DILocation(line: 115, column: 13, scope: !296, atomGroup: 7, atomRank: 1)
!301 = !DILocation(line: 116, column: 13, scope: !302)
!302 = distinct !DILexicalBlock(scope: !296, file: !69, line: 115, column: 31)
!303 = !DILocation(line: 117, column: 9, scope: !302)
!304 = !DILocation(line: 118, column: 23, scope: !305)
!305 = distinct !DILexicalBlock(scope: !297, file: !69, line: 118, column: 13)
!306 = !DILocation(line: 118, column: 13, scope: !305)
!307 = !DILocation(line: 118, column: 13, scope: !305, atomGroup: 8, atomRank: 2)
!308 = !DILocation(line: 118, column: 13, scope: !305, atomGroup: 8, atomRank: 1)
!309 = !DILocation(line: 119, column: 13, scope: !310)
!310 = distinct !DILexicalBlock(scope: !305, file: !69, line: 118, column: 31)
!311 = !DILocation(line: 121, column: 9, scope: !310)
!312 = !DILocation(line: 0, scope: !305)
!313 = !DILocation(line: 125, column: 25, scope: !314)
!314 = distinct !DILexicalBlock(scope: !235, file: !69, line: 125, column: 9)
!315 = !DILocation(line: 125, column: 16, scope: !314, atomGroup: 11, atomRank: 2)
!316 = !DILocation(line: 125, column: 16, scope: !314, atomGroup: 11, atomRank: 1)
!317 = !DILocation(line: 135, column: 7, scope: !235, atomGroup: 19, atomRank: 2)
!318 = !DILocation(line: 136, column: 7, scope: !235, atomGroup: 20, atomRank: 2)
!319 = !DILocation(line: 137, column: 21, scope: !235)
!320 = !DILocation(line: 137, column: 31, scope: !235)
!321 = !DILocation(line: 137, column: 20, scope: !235)
!322 = !DILocation(line: 137, column: 41, scope: !235)
!323 = !DILocation(line: 137, column: 49, scope: !235)
!324 = !DILocation(line: 137, column: 5, scope: !235)
!325 = !DILocation(line: 138, column: 25, scope: !326)
!326 = distinct !DILexicalBlock(scope: !235, file: !69, line: 138, column: 9)
!327 = !DILocation(line: 138, column: 16, scope: !326, atomGroup: 21, atomRank: 2)
!328 = !DILocation(line: 138, column: 16, scope: !326, atomGroup: 21, atomRank: 1)
!329 = !DILocation(line: 148, column: 14, scope: !235)
!330 = !DILocation(line: 148, column: 24, scope: !235)
!331 = !DILocation(line: 148, column: 14, scope: !235, atomGroup: 29, atomRank: 2)
!332 = !DILocation(line: 149, column: 7, scope: !235, atomGroup: 30, atomRank: 2)
!333 = !DILocation(line: 150, column: 7, scope: !235, atomGroup: 31, atomRank: 2)
!334 = !DILocation(line: 151, column: 20, scope: !235)
!335 = !DILocation(line: 151, column: 27, scope: !235)
!336 = !DILocation(line: 151, column: 35, scope: !235)
!337 = !DILocation(line: 151, column: 5, scope: !235)
!338 = !DILocation(line: 152, column: 9, scope: !339)
!339 = distinct !DILexicalBlock(scope: !235, file: !69, line: 152, column: 9)
!340 = !DILocation(line: 152, column: 19, scope: !339)
!341 = !DILocation(line: 152, column: 38, scope: !339)
!342 = !DILocation(line: 152, column: 9, scope: !339, atomGroup: 32, atomRank: 2)
!343 = !DILocation(line: 0, scope: !339)
!344 = !DILocation(line: 157, column: 1, scope: !235, atomGroup: 33, atomRank: 1)
!345 = !DISubprogram(name: "Battle_GetWork", scope: !346, file: !346, line: 263, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!346 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!347 = !DISubroutineType(types: !348)
!348 = !{!349}
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !350, size: 64)
!350 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !346, line: 260, baseType: !351)
!351 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !346, line: 252, size: 53248, elements: !352)
!352 = !{!353, !449, !459, !485, !502, !503, !504}
!353 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !351, file: !346, line: 253, baseType: !354, size: 11584)
!354 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !346, line: 210, baseType: !355)
!355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !346, line: 201, size: 11584, elements: !356)
!356 = !{!357, !361, !362, !375, !387, !388, !447, !448}
!357 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !355, file: !346, line: 202, baseType: !358, size: 32)
!358 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 32, elements: !359)
!359 = !{!360}
!360 = !DISubrange(count: 4)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !355, file: !346, line: 203, baseType: !8, size: 32, offset: 32)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !355, file: !346, line: 204, baseType: !363, size: 288, offset: 64)
!363 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !346, line: 189, baseType: !364)
!364 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !346, line: 179, size: 288, elements: !365)
!365 = !{!366, !367, !368, !369, !370, !371, !372, !373, !374}
!366 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !364, file: !346, line: 180, baseType: !8, size: 32)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !364, file: !346, line: 181, baseType: !8, size: 32, offset: 32)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !364, file: !346, line: 182, baseType: !8, size: 32, offset: 64)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !364, file: !346, line: 183, baseType: !8, size: 32, offset: 96)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !364, file: !346, line: 184, baseType: !8, size: 32, offset: 128)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !364, file: !346, line: 185, baseType: !8, size: 32, offset: 160)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !364, file: !346, line: 186, baseType: !8, size: 32, offset: 192)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !364, file: !346, line: 187, baseType: !8, size: 32, offset: 224)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !364, file: !346, line: 188, baseType: !8, size: 32, offset: 256)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !355, file: !346, line: 205, baseType: !376, size: 1152, offset: 352)
!376 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !346, line: 198, baseType: !377)
!377 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !346, line: 192, size: 1152, elements: !378)
!378 = !{!379, !380, !381, !382, !383}
!379 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !377, file: !346, line: 193, baseType: !8, size: 32)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !377, file: !346, line: 194, baseType: !27, size: 64, offset: 32)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !377, file: !346, line: 195, baseType: !27, size: 64, offset: 96)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !377, file: !346, line: 196, baseType: !8, size: 32, offset: 160)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !377, file: !346, line: 197, baseType: !384, size: 960, offset: 192)
!384 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 960, elements: !385)
!385 = !{!386}
!386 = !DISubrange(count: 120)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !355, file: !346, line: 206, baseType: !8, size: 32, offset: 1504)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !355, file: !346, line: 207, baseType: !389, size: 9984, offset: 1536)
!389 = !DICompositeType(tag: DW_TAG_array_type, baseType: !390, size: 9984, elements: !28)
!390 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !346, line: 176, baseType: !391)
!391 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !346, line: 162, size: 4992, elements: !392)
!392 = !{!393, !394, !425, !426, !427, !428, !429, !430, !431, !437, !444, !445, !446}
!393 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !391, file: !346, line: 163, baseType: !8, size: 32)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !391, file: !346, line: 164, baseType: !395, size: 4000, offset: 32)
!395 = !DICompositeType(tag: DW_TAG_array_type, baseType: !396, size: 4000, elements: !423)
!396 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !346, line: 147, baseType: !397)
!397 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !346, line: 132, size: 800, elements: !398)
!398 = !{!399, !400, !401, !402, !403, !404, !414, !416, !417, !419, !421}
!399 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !397, file: !346, line: 133, baseType: !8, size: 32)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !397, file: !346, line: 134, baseType: !8, size: 32, offset: 32)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !397, file: !346, line: 135, baseType: !8, size: 32, offset: 64)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !397, file: !346, line: 136, baseType: !8, size: 32, offset: 96)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !397, file: !346, line: 137, baseType: !10, size: 32, offset: 128)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !397, file: !346, line: 138, baseType: !405, size: 128, offset: 160)
!405 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !346, line: 129, baseType: !406)
!406 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !346, line: 127, size: 128, elements: !407)
!407 = !{!408}
!408 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !406, file: !346, line: 128, baseType: !409, size: 128)
!409 = !DICompositeType(tag: DW_TAG_array_type, baseType: !410, size: 128, elements: !412)
!410 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !411)
!411 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!412 = !{!413}
!413 = !DISubrange(count: 8)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !397, file: !346, line: 139, baseType: !415, size: 256, offset: 288)
!415 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 256, elements: !412)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !397, file: !346, line: 141, baseType: !8, size: 32, offset: 544)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !397, file: !346, line: 143, baseType: !418, size: 128, offset: 576)
!418 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !359)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !397, file: !346, line: 144, baseType: !420, size: 32, offset: 704)
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!421 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !397, file: !346, line: 146, baseType: !422, size: 64, offset: 736)
!422 = !DICompositeType(tag: DW_TAG_array_type, baseType: !420, size: 64, elements: !28)
!423 = !{!424}
!424 = !DISubrange(count: 5)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !391, file: !346, line: 165, baseType: !8, size: 32, offset: 4032)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !391, file: !346, line: 166, baseType: !8, size: 32, offset: 4064)
!427 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !391, file: !346, line: 167, baseType: !8, size: 32, offset: 4096)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !391, file: !346, line: 168, baseType: !8, size: 32, offset: 4128)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !391, file: !346, line: 169, baseType: !8, size: 32, offset: 4160)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !391, file: !346, line: 170, baseType: !8, size: 32, offset: 4192)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !391, file: !346, line: 171, baseType: !432, size: 512, offset: 4224)
!432 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !346, line: 159, baseType: !433)
!433 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !346, line: 157, size: 512, elements: !434)
!434 = !{!435}
!435 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !433, file: !346, line: 158, baseType: !436, size: 512)
!436 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !412)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !391, file: !346, line: 172, baseType: !438, size: 96, offset: 4736)
!438 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !346, line: 154, baseType: !439)
!439 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !346, line: 150, size: 96, elements: !440)
!440 = !{!441, !442, !443}
!441 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !439, file: !346, line: 151, baseType: !8, size: 32)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !439, file: !346, line: 152, baseType: !8, size: 32, offset: 32)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !439, file: !346, line: 153, baseType: !8, size: 32, offset: 64)
!444 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !391, file: !346, line: 173, baseType: !438, size: 96, offset: 4832)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !391, file: !346, line: 174, baseType: !8, size: 32, offset: 4928)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !391, file: !346, line: 175, baseType: !8, size: 32, offset: 4960)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !355, file: !346, line: 208, baseType: !8, size: 32, offset: 11520)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !355, file: !346, line: 209, baseType: !8, size: 32, offset: 11552)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !351, file: !346, line: 254, baseType: !450, size: 40064, offset: 11584)
!450 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !346, line: 217, baseType: !451)
!451 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !346, line: 213, size: 40064, elements: !452)
!452 = !{!453, !454, !455}
!453 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !451, file: !346, line: 214, baseType: !8, size: 32)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !451, file: !346, line: 215, baseType: !8, size: 32, offset: 32)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !451, file: !346, line: 216, baseType: !456, size: 40000, offset: 64)
!456 = !DICompositeType(tag: DW_TAG_array_type, baseType: !396, size: 40000, elements: !457)
!457 = !{!458}
!458 = !DISubrange(count: 50)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !351, file: !346, line: 255, baseType: !460, size: 576, offset: 51648)
!460 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !346, line: 233, baseType: !461)
!461 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !346, line: 221, size: 576, elements: !462)
!462 = !{!463, !464, !465, !466, !467, !468, !469, !470, !471, !473, !484}
!463 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !461, file: !346, line: 222, baseType: !8, size: 32)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !461, file: !346, line: 223, baseType: !8, size: 32, offset: 32)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !461, file: !346, line: 224, baseType: !8, size: 32, offset: 64)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !461, file: !346, line: 225, baseType: !8, size: 32, offset: 96)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !461, file: !346, line: 226, baseType: !5, size: 64, offset: 128)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !461, file: !346, line: 227, baseType: !8, size: 32, offset: 192)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !461, file: !346, line: 228, baseType: !27, size: 64, offset: 224)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !461, file: !346, line: 229, baseType: !27, size: 64, offset: 288)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !461, file: !346, line: 230, baseType: !472, size: 64, offset: 352)
!472 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !28)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !461, file: !346, line: 231, baseType: !474, size: 128, offset: 416)
!474 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !346, line: 124, baseType: !475)
!475 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !346, line: 116, size: 128, elements: !476)
!476 = !{!477, !478, !479, !480, !481, !482, !483}
!477 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !475, file: !346, line: 117, baseType: !23, size: 32)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !475, file: !346, line: 118, baseType: !43, size: 16, offset: 32)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !475, file: !346, line: 119, baseType: !43, size: 16, offset: 48)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !475, file: !346, line: 120, baseType: !43, size: 16, offset: 64)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !475, file: !346, line: 121, baseType: !43, size: 16, offset: 80)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !475, file: !346, line: 122, baseType: !43, size: 16, offset: 96)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !475, file: !346, line: 123, baseType: !43, size: 16, offset: 112)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !461, file: !346, line: 232, baseType: !8, size: 32, offset: 544)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !351, file: !346, line: 256, baseType: !486, size: 896, offset: 52224)
!486 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !346, line: 249, baseType: !487)
!487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !346, line: 243, size: 896, elements: !488)
!488 = !{!489, !490, !491, !500, !501}
!489 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !487, file: !346, line: 244, baseType: !8, size: 32)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !487, file: !346, line: 245, baseType: !8, size: 32, offset: 32)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !487, file: !346, line: 246, baseType: !492, size: 768, offset: 64)
!492 = !DICompositeType(tag: DW_TAG_array_type, baseType: !493, size: 768, elements: !28)
!493 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !346, line: 240, baseType: !494)
!494 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !346, line: 236, size: 384, elements: !495)
!495 = !{!496, !498, !499}
!496 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !494, file: !346, line: 237, baseType: !497, size: 128)
!497 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !28)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !494, file: !346, line: 238, baseType: !497, size: 128, offset: 128)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !494, file: !346, line: 239, baseType: !497, size: 128, offset: 256)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !487, file: !346, line: 247, baseType: !8, size: 32, offset: 832)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !487, file: !346, line: 248, baseType: !8, size: 32, offset: 864)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !351, file: !346, line: 257, baseType: !5, size: 64, offset: 53120)
!503 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !351, file: !346, line: 258, baseType: !8, size: 32, offset: 53184)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !351, file: !346, line: 259, baseType: !8, size: 32, offset: 53216)
!505 = !DISubprogram(name: "Ramp_Step", scope: !117, file: !117, line: 41, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!506 = !DISubroutineType(types: !507)
!507 = !{!8, !508}
!508 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 64)
!509 = !DISubprogram(name: "HudNode_SetPos", scope: !69, file: !69, line: 65, type: !510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!510 = !DISubroutineType(types: !511)
!511 = !{null, !17, !8, !8}
!512 = !DISubprogram(name: "Ramp_Stop", scope: !117, file: !117, line: 39, type: !513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!513 = !DISubroutineType(types: !514)
!514 = !{null, !508}
!515 = !DISubprogram(name: "HudNode_Show", scope: !69, file: !69, line: 64, type: !516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!516 = !DISubroutineType(types: !517)
!517 = !{null, !17, !8}
!518 = distinct !DISubprogram(name: "HudTeam_UpdateFaceA", scope: !69, file: !69, line: 160, type: !148, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!519 = !DILocation(line: 161, column: 9, scope: !520)
!520 = distinct !DILexicalBlock(scope: !518, file: !69, line: 161, column: 9)
!521 = !DILocation(line: 161, column: 22, scope: !520)
!522 = !DILocation(line: 161, column: 40, scope: !520)
!523 = !DILocation(line: 161, column: 46, scope: !520, atomGroup: 1, atomRank: 2)
!524 = !DILocation(line: 0, scope: !520)
!525 = !DILocation(line: 161, column: 46, scope: !520, atomGroup: 1, atomRank: 1)
!526 = !DILocation(line: 162, column: 9, scope: !527)
!527 = distinct !DILexicalBlock(scope: !520, file: !69, line: 161, column: 52)
!528 = !DILocation(line: 163, column: 23, scope: !527)
!529 = !DILocation(line: 163, column: 33, scope: !527)
!530 = !DILocation(line: 163, column: 22, scope: !527)
!531 = !DILocation(line: 163, column: 9, scope: !527)
!532 = !DILocation(line: 164, column: 5, scope: !527)
!533 = !DILocation(line: 165, column: 9, scope: !534)
!534 = distinct !DILexicalBlock(scope: !520, file: !69, line: 164, column: 12)
!535 = !DILocation(line: 166, column: 23, scope: !534)
!536 = !DILocation(line: 166, column: 33, scope: !534)
!537 = !DILocation(line: 166, column: 22, scope: !534)
!538 = !DILocation(line: 166, column: 9, scope: !534)
!539 = !DILocation(line: 167, column: 9, scope: !534)
!540 = !DILocation(line: 167, column: 19, scope: !534)
!541 = !DILocation(line: 167, column: 37, scope: !534)
!542 = !DILocation(line: 167, column: 43, scope: !534, atomGroup: 2, atomRank: 1)
!543 = !DILocation(line: 169, column: 1, scope: !518, atomGroup: 3, atomRank: 1)
!544 = distinct !DISubprogram(name: "HudTeam_UpdateFaceB", scope: !69, file: !69, line: 172, type: !148, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!545 = !DILocation(line: 173, column: 9, scope: !546)
!546 = distinct !DILexicalBlock(scope: !544, file: !69, line: 173, column: 9)
!547 = !DILocation(line: 173, column: 22, scope: !546)
!548 = !DILocation(line: 173, column: 40, scope: !546)
!549 = !DILocation(line: 173, column: 46, scope: !546, atomGroup: 1, atomRank: 2)
!550 = !DILocation(line: 0, scope: !546)
!551 = !DILocation(line: 173, column: 46, scope: !546, atomGroup: 1, atomRank: 1)
!552 = !DILocation(line: 174, column: 9, scope: !553)
!553 = distinct !DILexicalBlock(scope: !546, file: !69, line: 173, column: 52)
!554 = !DILocation(line: 175, column: 23, scope: !553)
!555 = !DILocation(line: 175, column: 33, scope: !553)
!556 = !DILocation(line: 175, column: 22, scope: !553)
!557 = !DILocation(line: 175, column: 9, scope: !553)
!558 = !DILocation(line: 176, column: 5, scope: !553)
!559 = !DILocation(line: 177, column: 9, scope: !560)
!560 = distinct !DILexicalBlock(scope: !546, file: !69, line: 176, column: 12)
!561 = !DILocation(line: 178, column: 23, scope: !560)
!562 = !DILocation(line: 178, column: 33, scope: !560)
!563 = !DILocation(line: 178, column: 22, scope: !560)
!564 = !DILocation(line: 178, column: 9, scope: !560)
!565 = !DILocation(line: 179, column: 9, scope: !560)
!566 = !DILocation(line: 179, column: 19, scope: !560)
!567 = !DILocation(line: 179, column: 37, scope: !560)
!568 = !DILocation(line: 179, column: 43, scope: !560, atomGroup: 2, atomRank: 1)
!569 = !DILocation(line: 181, column: 1, scope: !544, atomGroup: 3, atomRank: 1)
!570 = distinct !DISubprogram(name: "HudTeam_UpdateHpA", scope: !69, file: !69, line: 184, type: !148, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !571, keyInstructions: true)
!571 = !{!572, !573}
!572 = !DILocalVariable(name: "spr", scope: !570, file: !69, line: 185, type: !37)
!573 = !DILocalVariable(name: "rate", scope: !570, file: !69, line: 186, type: !10)
!574 = !DILocation(line: 185, column: 39, scope: !570)
!575 = !DILocation(line: 185, column: 49, scope: !570)
!576 = !DILocation(line: 185, column: 39, scope: !570, atomGroup: 1, atomRank: 2)
!577 = !DILocation(line: 0, scope: !570)
!578 = !DILocation(line: 186, column: 31, scope: !570)
!579 = !DILocation(line: 186, column: 48, scope: !570)
!580 = !DILocation(line: 186, column: 21, scope: !570)
!581 = !DILocation(line: 186, column: 16, scope: !570)
!582 = !DILocation(line: 186, column: 74, scope: !570)
!583 = !DILocation(line: 186, column: 61, scope: !570)
!584 = !DILocation(line: 186, column: 56, scope: !570)
!585 = !DILocation(line: 186, column: 54, scope: !570, atomGroup: 2, atomRank: 2)
!586 = !DILocation(line: 188, column: 23, scope: !570)
!587 = !DILocation(line: 188, column: 5, scope: !570)
!588 = !DILocation(line: 189, column: 36, scope: !570)
!589 = !DILocation(line: 189, column: 25, scope: !570)
!590 = !DILocation(line: 189, column: 5, scope: !570)
!591 = !DILocation(line: 190, column: 1, scope: !570, atomGroup: 3, atomRank: 1)
!592 = !DISubprogram(name: "HudSprite_SetRect", scope: !69, file: !69, line: 55, type: !593, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!593 = !DISubroutineType(types: !594)
!594 = !{null, !595, !8, !8, !8, !8}
!595 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!596 = !DISubprogram(name: "HudSprite_Move", scope: !69, file: !69, line: 59, type: !597, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!597 = !DISubroutineType(types: !598)
!598 = !{null, !595, !8, !8}
!599 = distinct !DISubprogram(name: "HudTeam_UpdateHpB", scope: !69, file: !69, line: 193, type: !148, scopeLine: 193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !600, keyInstructions: true)
!600 = !{!601, !602}
!601 = !DILocalVariable(name: "spr", scope: !599, file: !69, line: 194, type: !37)
!602 = !DILocalVariable(name: "rate", scope: !599, file: !69, line: 195, type: !10)
!603 = !DILocation(line: 194, column: 39, scope: !599)
!604 = !DILocation(line: 194, column: 49, scope: !599)
!605 = !DILocation(line: 194, column: 39, scope: !599, atomGroup: 1, atomRank: 2)
!606 = !DILocation(line: 0, scope: !599)
!607 = !DILocation(line: 195, column: 31, scope: !599)
!608 = !DILocation(line: 195, column: 52, scope: !599)
!609 = !DILocation(line: 195, column: 21, scope: !599)
!610 = !DILocation(line: 195, column: 16, scope: !599)
!611 = !DILocation(line: 195, column: 82, scope: !599)
!612 = !DILocation(line: 195, column: 65, scope: !599)
!613 = !DILocation(line: 195, column: 60, scope: !599)
!614 = !DILocation(line: 195, column: 58, scope: !599, atomGroup: 2, atomRank: 2)
!615 = !DILocation(line: 197, column: 23, scope: !599)
!616 = !DILocation(line: 197, column: 5, scope: !599)
!617 = !DILocation(line: 198, column: 36, scope: !599)
!618 = !DILocation(line: 198, column: 25, scope: !599)
!619 = !DILocation(line: 198, column: 5, scope: !599)
!620 = !DILocation(line: 199, column: 1, scope: !599, atomGroup: 3, atomRank: 1)
!621 = distinct !DISubprogram(name: "HudTeam_DrawHpA", scope: !69, file: !69, line: 202, type: !148, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!622 = !DILocation(line: 203, column: 31, scope: !621)
!623 = !DILocation(line: 203, column: 41, scope: !621)
!624 = !DILocation(line: 203, column: 30, scope: !621)
!625 = !DILocation(line: 203, column: 5, scope: !621)
!626 = !DILocation(line: 204, column: 5, scope: !621)
!627 = !DILocation(line: 205, column: 21, scope: !621)
!628 = !DILocation(line: 205, column: 31, scope: !621)
!629 = !DILocation(line: 205, column: 20, scope: !621)
!630 = !DILocation(line: 205, column: 53, scope: !621)
!631 = !DILocation(line: 205, column: 43, scope: !621)
!632 = !DILocation(line: 205, column: 5, scope: !621)
!633 = !DILocation(line: 206, column: 21, scope: !621)
!634 = !DILocation(line: 206, column: 31, scope: !621)
!635 = !DILocation(line: 206, column: 20, scope: !621)
!636 = !DILocation(line: 206, column: 53, scope: !621)
!637 = !DILocation(line: 206, column: 43, scope: !621)
!638 = !DILocation(line: 206, column: 5, scope: !621)
!639 = !DILocation(line: 207, column: 5, scope: !621)
!640 = !DILocation(line: 208, column: 1, scope: !621, atomGroup: 1, atomRank: 1)
!641 = !DISubprogram(name: "HudSprite_DrawAlphaClear", scope: !69, file: !69, line: 61, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!642 = !DISubroutineType(types: !643)
!643 = !{null, !595}
!644 = !DISubprogram(name: "HudGfx_CallBegin", scope: !69, file: !69, line: 42, type: !645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!645 = !DISubroutineType(types: !646)
!646 = !{null, !647}
!647 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 64)
!648 = !DISubprogram(name: "HudSprite_Draw", scope: !69, file: !69, line: 63, type: !649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!649 = !DISubroutineType(types: !650)
!650 = !{null, !595, !651, !8}
!651 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 64)
!652 = !DISubprogram(name: "HudGfx_CallEnd", scope: !69, file: !69, line: 43, type: !645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!653 = distinct !DISubprogram(name: "HudTeam_DrawHpB", scope: !69, file: !69, line: 211, type: !148, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!654 = !DILocation(line: 212, column: 31, scope: !653)
!655 = !DILocation(line: 212, column: 41, scope: !653)
!656 = !DILocation(line: 212, column: 30, scope: !653)
!657 = !DILocation(line: 212, column: 5, scope: !653)
!658 = !DILocation(line: 213, column: 5, scope: !653)
!659 = !DILocation(line: 214, column: 21, scope: !653)
!660 = !DILocation(line: 214, column: 31, scope: !653)
!661 = !DILocation(line: 214, column: 20, scope: !653)
!662 = !DILocation(line: 214, column: 53, scope: !653)
!663 = !DILocation(line: 214, column: 43, scope: !653)
!664 = !DILocation(line: 214, column: 5, scope: !653)
!665 = !DILocation(line: 215, column: 21, scope: !653)
!666 = !DILocation(line: 215, column: 31, scope: !653)
!667 = !DILocation(line: 215, column: 20, scope: !653)
!668 = !DILocation(line: 215, column: 53, scope: !653)
!669 = !DILocation(line: 215, column: 43, scope: !653)
!670 = !DILocation(line: 215, column: 5, scope: !653)
!671 = !DILocation(line: 216, column: 5, scope: !653)
!672 = !DILocation(line: 217, column: 1, scope: !653, atomGroup: 1, atomRank: 1)
!673 = distinct !DISubprogram(name: "HudTeam_UpdateGauge", scope: !69, file: !69, line: 221, type: !148, scopeLine: 221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !674, keyInstructions: true)
!674 = !{!675, !676, !677, !678, !679, !680}
!675 = !DILocalVariable(name: "full", scope: !673, file: !69, line: 222, type: !8)
!676 = !DILocalVariable(name: "gauge", scope: !673, file: !69, line: 223, type: !8)
!677 = !DILocalVariable(name: "spr", scope: !673, file: !69, line: 224, type: !37)
!678 = !DILocalVariable(name: "flash", scope: !673, file: !69, line: 225, type: !239)
!679 = !DILocalVariable(name: "rate", scope: !673, file: !69, line: 226, type: !10)
!680 = !DILocalVariable(name: "done", scope: !681, file: !69, line: 232, type: !8)
!681 = distinct !DILexicalBlock(scope: !682, file: !69, line: 231, column: 24)
!682 = distinct !DILexicalBlock(scope: !673, file: !69, line: 231, column: 9)
!683 = !DILocation(line: 0, scope: !673)
!684 = !DILocation(line: 223, column: 17, scope: !673)
!685 = !DILocation(line: 223, column: 27, scope: !673)
!686 = !DILocation(line: 223, column: 46, scope: !673)
!687 = !DILocation(line: 223, column: 17, scope: !673, atomGroup: 2, atomRank: 2)
!688 = !DILocation(line: 224, column: 49, scope: !673)
!689 = !DILocation(line: 224, column: 39, scope: !673, atomGroup: 3, atomRank: 2)
!690 = !DILocation(line: 225, column: 46, scope: !673)
!691 = !DILocation(line: 225, column: 36, scope: !673, atomGroup: 4, atomRank: 2)
!692 = !DILocation(line: 226, column: 16, scope: !673)
!693 = !DILocation(line: 226, column: 27, scope: !673, atomGroup: 5, atomRank: 2)
!694 = !DILocation(line: 228, column: 23, scope: !673)
!695 = !DILocation(line: 228, column: 5, scope: !673)
!696 = !DILocation(line: 229, column: 36, scope: !673)
!697 = !DILocation(line: 229, column: 25, scope: !673)
!698 = !DILocation(line: 229, column: 5, scope: !673)
!699 = !DILocation(line: 230, column: 12, scope: !673)
!700 = !DILocation(line: 230, column: 22, scope: !673)
!701 = !DILocation(line: 230, column: 12, scope: !673, atomGroup: 6, atomRank: 2)
!702 = !DILocation(line: 231, column: 15, scope: !682, atomGroup: 7, atomRank: 2)
!703 = !DILocation(line: 0, scope: !682)
!704 = !DILocation(line: 231, column: 15, scope: !682, atomGroup: 7, atomRank: 1)
!705 = !DILocation(line: 234, column: 9, scope: !681)
!706 = !DILocation(line: 235, column: 15, scope: !707)
!707 = distinct !DILexicalBlock(scope: !681, file: !69, line: 235, column: 13)
!708 = !DILocation(line: 235, column: 33, scope: !707)
!709 = !DILocation(line: 235, column: 39, scope: !707)
!710 = !DILocation(line: 235, column: 39, scope: !707, atomGroup: 8, atomRank: 2)
!711 = !DILocation(line: 235, column: 13, scope: !707, atomGroup: 8, atomRank: 1)
!712 = !DILocation(line: 236, column: 30, scope: !713)
!713 = distinct !DILexicalBlock(scope: !707, file: !69, line: 235, column: 49)
!714 = !DILocation(line: 236, column: 20, scope: !713, atomGroup: 9, atomRank: 2)
!715 = !DILocation(line: 0, scope: !681)
!716 = !DILocation(line: 240, column: 13, scope: !717, atomGroup: 11, atomRank: 2)
!717 = distinct !DILexicalBlock(scope: !681, file: !69, line: 240, column: 13)
!718 = !DILocation(line: 240, column: 13, scope: !717, atomGroup: 11, atomRank: 1)
!719 = !DILocation(line: 241, column: 24, scope: !720)
!720 = distinct !DILexicalBlock(scope: !721, file: !69, line: 241, column: 17)
!721 = distinct !DILexicalBlock(scope: !717, file: !69, line: 240, column: 19)
!722 = !DILocation(line: 241, column: 30, scope: !720, atomGroup: 12, atomRank: 2)
!723 = !DILocation(line: 241, column: 30, scope: !720, atomGroup: 12, atomRank: 1)
!724 = !DILocation(line: 242, column: 17, scope: !725)
!725 = distinct !DILexicalBlock(scope: !720, file: !69, line: 241, column: 41)
!726 = !DILocation(line: 243, column: 13, scope: !725)
!727 = !DILocation(line: 244, column: 17, scope: !728)
!728 = distinct !DILexicalBlock(scope: !720, file: !69, line: 243, column: 20)
!729 = !DILocation(line: 247, column: 63, scope: !681)
!730 = !DILocation(line: 247, column: 69, scope: !681)
!731 = !DILocation(line: 247, column: 51, scope: !681)
!732 = !DILocation(line: 248, column: 5, scope: !681)
!733 = !DILocation(line: 249, column: 9, scope: !734)
!734 = distinct !DILexicalBlock(scope: !682, file: !69, line: 248, column: 12)
!735 = !DILocation(line: 252, column: 1, scope: !673, atomGroup: 13, atomRank: 1)
!736 = !DISubprogram(name: "HudSprite_Show", scope: !69, file: !69, line: 44, type: !737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!737 = !DISubroutineType(types: !738)
!738 = !{null, !595, !8}
!739 = !DISubprogram(name: "Ramp_Start", scope: !117, file: !117, line: 40, type: !740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!740 = !DISubroutineType(types: !741)
!741 = !{null, !508, !10, !10, !10}
!742 = !DISubprogram(name: "HudSprite_SetColor", scope: !69, file: !69, line: 57, type: !593, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!743 = distinct !DISubprogram(name: "HudTeam_DrawGauge", scope: !69, file: !69, line: 255, type: !148, scopeLine: 255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!744 = !DILocation(line: 256, column: 31, scope: !743)
!745 = !DILocation(line: 256, column: 41, scope: !743)
!746 = !DILocation(line: 256, column: 30, scope: !743)
!747 = !DILocation(line: 256, column: 5, scope: !743)
!748 = !DILocation(line: 257, column: 5, scope: !743)
!749 = !DILocation(line: 258, column: 21, scope: !743)
!750 = !DILocation(line: 258, column: 31, scope: !743)
!751 = !DILocation(line: 258, column: 20, scope: !743)
!752 = !DILocation(line: 258, column: 53, scope: !743)
!753 = !DILocation(line: 258, column: 43, scope: !743)
!754 = !DILocation(line: 258, column: 5, scope: !743)
!755 = !DILocation(line: 259, column: 21, scope: !743)
!756 = !DILocation(line: 259, column: 31, scope: !743)
!757 = !DILocation(line: 259, column: 20, scope: !743)
!758 = !DILocation(line: 259, column: 53, scope: !743)
!759 = !DILocation(line: 259, column: 43, scope: !743)
!760 = !DILocation(line: 259, column: 5, scope: !743)
!761 = !DILocation(line: 260, column: 5, scope: !743)
!762 = !DILocation(line: 261, column: 21, scope: !743)
!763 = !DILocation(line: 261, column: 31, scope: !743)
!764 = !DILocation(line: 261, column: 20, scope: !743)
!765 = !DILocation(line: 261, column: 53, scope: !743)
!766 = !DILocation(line: 261, column: 43, scope: !743)
!767 = !DILocation(line: 261, column: 5, scope: !743)
!768 = !DILocation(line: 262, column: 1, scope: !743, atomGroup: 1, atomRank: 1)
!769 = distinct !DISubprogram(name: "HudTeam_DrawSprites", scope: !69, file: !69, line: 265, type: !15, scopeLine: 265, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !770, keyInstructions: true)
!770 = !{!771, !772}
!771 = !DILocalVariable(name: "node", arg: 1, scope: !769, file: !69, line: 265, type: !17)
!772 = !DILocalVariable(name: "i", scope: !769, file: !69, line: 266, type: !23)
!773 = !DILocation(line: 0, scope: !769)
!774 = !DILocation(line: 268, column: 27, scope: !775)
!775 = distinct !DILexicalBlock(scope: !769, file: !69, line: 268, column: 5)
!776 = !DILocation(line: 268, column: 19, scope: !775, atomGroup: 109, atomRank: 1)
!777 = !DILocation(line: 268, column: 5, scope: !769, atomGroup: 110, atomRank: 1)
!778 = !DILocation(line: 269, column: 30, scope: !779)
!779 = distinct !DILexicalBlock(scope: !775, file: !69, line: 268, column: 45)
!780 = !DILocation(line: 269, column: 24, scope: !779)
!781 = !DILocation(line: 269, column: 42, scope: !779)
!782 = !DILocation(line: 269, column: 52, scope: !779)
!783 = !DILocation(line: 269, column: 9, scope: !779)
!784 = !DILocation(line: 268, column: 41, scope: !775, atomGroup: 4, atomRank: 2)
!785 = !DILocation(line: 268, column: 19, scope: !775, atomGroup: 2, atomRank: 1)
!786 = !DILocation(line: 268, column: 5, scope: !769, atomGroup: 3, atomRank: 1)
!787 = distinct !{!787, !788, !789}
!788 = !DILocation(line: 268, column: 5, scope: !769)
!789 = !DILocation(line: 270, column: 5, scope: !769)
!790 = !DILocation(line: 271, column: 1, scope: !769, atomGroup: 6, atomRank: 1)
!791 = distinct !DISubprogram(name: "HudTeam_ClearFaceTexMark", scope: !69, file: !69, line: 274, type: !792, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !794, keyInstructions: true)
!792 = !DISubroutineType(types: !793)
!793 = !{null, !8}
!794 = !{!795, !796}
!795 = !DILocalVariable(name: "side", arg: 1, scope: !791, file: !69, line: 274, type: !8)
!796 = !DILocalVariable(name: "tex", scope: !797, file: !69, line: 276, type: !85)
!797 = distinct !DILexicalBlock(scope: !798, file: !69, line: 275, column: 39)
!798 = distinct !DILexicalBlock(scope: !791, file: !69, line: 275, column: 9)
!799 = !DILocation(line: 0, scope: !791)
!800 = !DILocation(line: 275, column: 9, scope: !798)
!801 = !DILocation(line: 275, column: 19, scope: !798)
!802 = !DILocation(line: 275, column: 33, scope: !798, atomGroup: 1, atomRank: 2)
!803 = !DILocation(line: 275, column: 33, scope: !798, atomGroup: 1, atomRank: 1)
!804 = !DILocation(line: 276, column: 64, scope: !797)
!805 = !DILocation(line: 276, column: 64, scope: !797, atomGroup: 2, atomRank: 2)
!806 = !DILocation(line: 0, scope: !797)
!807 = !DILocation(line: 278, column: 17, scope: !808, atomGroup: 3, atomRank: 2)
!808 = distinct !DILexicalBlock(scope: !797, file: !69, line: 278, column: 13)
!809 = !DILocation(line: 278, column: 17, scope: !808, atomGroup: 3, atomRank: 1)
!810 = !DILocation(line: 279, column: 18, scope: !811)
!811 = distinct !DILexicalBlock(scope: !808, file: !69, line: 278, column: 23)
!812 = !DILocation(line: 279, column: 23, scope: !811, atomGroup: 4, atomRank: 1)
!813 = !DILocation(line: 280, column: 9, scope: !811)
!814 = !DILocation(line: 282, column: 1, scope: !791, atomGroup: 5, atomRank: 1)
!815 = distinct !DISubprogram(name: "HudTeam_DrawFaceA", scope: !69, file: !69, line: 286, type: !816, scopeLine: 286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !818, keyInstructions: true)
!816 = !DISubroutineType(types: !817)
!817 = !{!8}
!818 = !{!819}
!819 = !DILocalVariable(name: "spr", scope: !815, file: !69, line: 287, type: !37)
!820 = !DILocation(line: 289, column: 21, scope: !815)
!821 = !DILocation(line: 289, column: 31, scope: !815)
!822 = !DILocation(line: 289, column: 20, scope: !815)
!823 = !DILocation(line: 289, column: 53, scope: !815)
!824 = !DILocation(line: 289, column: 43, scope: !815)
!825 = !DILocation(line: 289, column: 5, scope: !815)
!826 = !DILocation(line: 290, column: 9, scope: !827)
!827 = distinct !DILexicalBlock(scope: !815, file: !69, line: 290, column: 9)
!828 = !DILocation(line: 290, column: 19, scope: !827)
!829 = !DILocation(line: 290, column: 40, scope: !827)
!830 = !DILocation(line: 290, column: 46, scope: !827, atomGroup: 1, atomRank: 2)
!831 = !DILocation(line: 290, column: 46, scope: !827, atomGroup: 1, atomRank: 1)
!832 = !DILocation(line: 292, column: 13, scope: !833)
!833 = distinct !DILexicalBlock(scope: !827, file: !69, line: 290, column: 52)
!834 = !DILocation(line: 292, column: 89, scope: !833)
!835 = !DILocation(line: 292, column: 89, scope: !833, atomGroup: 2, atomRank: 2)
!836 = !DILocation(line: 291, column: 9, scope: !833)
!837 = !DILocation(line: 291, column: 19, scope: !833)
!838 = !DILocation(line: 291, column: 37, scope: !833)
!839 = !DILocation(line: 291, column: 43, scope: !833, atomGroup: 2, atomRank: 1)
!840 = !DILocation(line: 293, column: 13, scope: !841)
!841 = distinct !DILexicalBlock(scope: !833, file: !69, line: 293, column: 13)
!842 = !DILocation(line: 293, column: 23, scope: !841)
!843 = !DILocation(line: 293, column: 41, scope: !841)
!844 = !DILocation(line: 293, column: 47, scope: !841, atomGroup: 3, atomRank: 2)
!845 = !DILocation(line: 293, column: 47, scope: !841, atomGroup: 3, atomRank: 1)
!846 = !DILocation(line: 0, scope: !791, inlinedAt: !847)
!847 = distinct !DILocation(line: 294, column: 13, scope: !848)
!848 = distinct !DILexicalBlock(scope: !841, file: !69, line: 293, column: 53)
!849 = !DILocation(line: 276, column: 64, scope: !797, inlinedAt: !847)
!850 = !DILocation(line: 276, column: 64, scope: !797, inlinedAt: !847, atomGroup: 2, atomRank: 2)
!851 = !DILocation(line: 0, scope: !797, inlinedAt: !847)
!852 = !DILocation(line: 278, column: 17, scope: !808, inlinedAt: !847, atomGroup: 3, atomRank: 2)
!853 = !DILocation(line: 278, column: 17, scope: !808, inlinedAt: !847, atomGroup: 3, atomRank: 1)
!854 = !DILocation(line: 279, column: 18, scope: !811, inlinedAt: !847)
!855 = !DILocation(line: 279, column: 23, scope: !811, inlinedAt: !847, atomGroup: 4, atomRank: 1)
!856 = !DILocation(line: 295, column: 20, scope: !848)
!857 = !DILocation(line: 296, column: 64, scope: !848)
!858 = !DILocation(line: 296, column: 36, scope: !848)
!859 = !DILocation(line: 280, column: 9, scope: !811, inlinedAt: !847)
!860 = !DILocation(line: 295, column: 30, scope: !848)
!861 = !DILocation(line: 295, column: 20, scope: !848, atomGroup: 4, atomRank: 2)
!862 = !DILocation(line: 0, scope: !815)
!863 = !DILocation(line: 296, column: 31, scope: !848)
!864 = !DILocation(line: 296, column: 13, scope: !848)
!865 = !DILocation(line: 297, column: 13, scope: !848)
!866 = !DILocation(line: 298, column: 35, scope: !848)
!867 = !DILocation(line: 298, column: 45, scope: !848)
!868 = !DILocation(line: 298, column: 63, scope: !848)
!869 = !DILocation(line: 298, column: 13, scope: !848)
!870 = !DILocation(line: 299, column: 9, scope: !848)
!871 = !DILocation(line: 301, column: 1, scope: !815, atomGroup: 5, atomRank: 1)
!872 = !DISubprogram(name: "BattleSide_GetMember", scope: !69, file: !69, line: 36, type: !873, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!873 = !DISubroutineType(types: !874)
!874 = !{!875, !8, !8}
!875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !876, size: 64)
!876 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudTeamMember", file: !69, line: 33, baseType: !877)
!877 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudTeamMember", file: !69, line: 30, size: 736, elements: !878)
!878 = !{!879, !883}
!879 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !877, file: !69, line: 31, baseType: !880, size: 704)
!880 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 704, elements: !881)
!881 = !{!882}
!882 = !DISubrange(count: 88)
!883 = !DIDerivedType(tag: DW_TAG_member, name: "faceRes", scope: !877, file: !69, line: 32, baseType: !75, size: 32, offset: 704)
!884 = !DISubprogram(name: "HudSprite_InitTex", scope: !69, file: !69, line: 60, type: !885, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!885 = !DISubroutineType(types: !886)
!886 = !{null, !595, !651, !8, !8}
!887 = !DISubprogram(name: "HudSprite_DrawAt", scope: !69, file: !69, line: 62, type: !888, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!888 = !DISubroutineType(types: !889)
!889 = !{null, !595, !651, !8, !8, !8}
!890 = distinct !DISubprogram(name: "HudTeam_DrawFaceB", scope: !69, file: !69, line: 304, type: !816, scopeLine: 304, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !891, keyInstructions: true)
!891 = !{!892}
!892 = !DILocalVariable(name: "spr", scope: !890, file: !69, line: 305, type: !37)
!893 = !DILocation(line: 307, column: 21, scope: !890)
!894 = !DILocation(line: 307, column: 31, scope: !890)
!895 = !DILocation(line: 307, column: 20, scope: !890)
!896 = !DILocation(line: 307, column: 53, scope: !890)
!897 = !DILocation(line: 307, column: 43, scope: !890)
!898 = !DILocation(line: 307, column: 5, scope: !890)
!899 = !DILocation(line: 308, column: 9, scope: !900)
!900 = distinct !DILexicalBlock(scope: !890, file: !69, line: 308, column: 9)
!901 = !DILocation(line: 308, column: 26, scope: !900)
!902 = !DILocation(line: 308, column: 41, scope: !900)
!903 = !DILocation(line: 308, column: 47, scope: !900, atomGroup: 1, atomRank: 2)
!904 = !DILocation(line: 308, column: 47, scope: !900, atomGroup: 1, atomRank: 1)
!905 = !DILocation(line: 310, column: 13, scope: !906)
!906 = distinct !DILexicalBlock(scope: !900, file: !69, line: 308, column: 53)
!907 = !DILocation(line: 310, column: 90, scope: !906)
!908 = !DILocation(line: 310, column: 90, scope: !906, atomGroup: 2, atomRank: 2)
!909 = !DILocation(line: 309, column: 9, scope: !906)
!910 = !DILocation(line: 309, column: 19, scope: !906)
!911 = !DILocation(line: 309, column: 37, scope: !906)
!912 = !DILocation(line: 309, column: 43, scope: !906, atomGroup: 2, atomRank: 1)
!913 = !DILocation(line: 311, column: 13, scope: !914)
!914 = distinct !DILexicalBlock(scope: !906, file: !69, line: 311, column: 13)
!915 = !DILocation(line: 311, column: 23, scope: !914)
!916 = !DILocation(line: 311, column: 41, scope: !914)
!917 = !DILocation(line: 311, column: 47, scope: !914, atomGroup: 3, atomRank: 2)
!918 = !DILocation(line: 311, column: 47, scope: !914, atomGroup: 3, atomRank: 1)
!919 = !DILocation(line: 0, scope: !791, inlinedAt: !920)
!920 = distinct !DILocation(line: 312, column: 13, scope: !921)
!921 = distinct !DILexicalBlock(scope: !914, file: !69, line: 311, column: 53)
!922 = !DILocation(line: 276, column: 64, scope: !797, inlinedAt: !920)
!923 = !DILocation(line: 276, column: 64, scope: !797, inlinedAt: !920, atomGroup: 2, atomRank: 2)
!924 = !DILocation(line: 0, scope: !797, inlinedAt: !920)
!925 = !DILocation(line: 278, column: 17, scope: !808, inlinedAt: !920, atomGroup: 3, atomRank: 2)
!926 = !DILocation(line: 278, column: 17, scope: !808, inlinedAt: !920, atomGroup: 3, atomRank: 1)
!927 = !DILocation(line: 279, column: 18, scope: !811, inlinedAt: !920)
!928 = !DILocation(line: 279, column: 23, scope: !811, inlinedAt: !920, atomGroup: 4, atomRank: 1)
!929 = !DILocation(line: 313, column: 20, scope: !921)
!930 = !DILocation(line: 314, column: 64, scope: !921)
!931 = !DILocation(line: 314, column: 36, scope: !921)
!932 = !DILocation(line: 280, column: 9, scope: !811, inlinedAt: !920)
!933 = !DILocation(line: 313, column: 30, scope: !921)
!934 = !DILocation(line: 313, column: 20, scope: !921, atomGroup: 4, atomRank: 2)
!935 = !DILocation(line: 0, scope: !890)
!936 = !DILocation(line: 314, column: 31, scope: !921)
!937 = !DILocation(line: 314, column: 13, scope: !921)
!938 = !DILocation(line: 315, column: 13, scope: !921)
!939 = !DILocation(line: 316, column: 35, scope: !921)
!940 = !DILocation(line: 316, column: 45, scope: !921)
!941 = !DILocation(line: 316, column: 63, scope: !921)
!942 = !DILocation(line: 316, column: 13, scope: !921)
!943 = !DILocation(line: 317, column: 9, scope: !921)
!944 = !DILocation(line: 319, column: 1, scope: !890, atomGroup: 5, atomRank: 1)
!945 = distinct !DISubprogram(name: "HudTeam_SelectSide", scope: !69, file: !69, line: 332, type: !792, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !946, keyInstructions: true)
!946 = !{!947, !948}
!947 = !DILocalVariable(name: "side", arg: 1, scope: !945, file: !69, line: 332, type: !8)
!948 = !DILocalVariable(name: "mirror", scope: !945, file: !69, line: 333, type: !8)
!949 = !DILocation(line: 0, scope: !945)
!950 = !DILocation(line: 333, column: 28, scope: !945)
!951 = !DILocation(line: 333, column: 44, scope: !945, atomGroup: 1, atomRank: 3)
!952 = !DILocation(line: 333, column: 44, scope: !945, atomGroup: 1, atomRank: 2)
!953 = !DILocation(line: 335, column: 5, scope: !945)
!954 = !DILocation(line: 335, column: 15, scope: !945)
!955 = !DILocation(line: 335, column: 20, scope: !945, atomGroup: 2, atomRank: 1)
!956 = !DILocation(line: 337, column: 29, scope: !945)
!957 = !DILocation(line: 337, column: 19, scope: !945)
!958 = !DILocation(line: 337, column: 5, scope: !945)
!959 = !DILocation(line: 339, column: 33, scope: !945)
!960 = !DILocation(line: 339, column: 43, scope: !945)
!961 = !DILocation(line: 339, column: 52, scope: !945)
!962 = !DILocation(line: 339, column: 58, scope: !945)
!963 = !DILocation(line: 339, column: 74, scope: !945)
!964 = !DILocation(line: 339, column: 64, scope: !945, atomGroup: 3, atomRank: 2)
!965 = !DILocation(line: 339, column: 30, scope: !945, atomGroup: 3, atomRank: 1)
!966 = !DILocation(line: 340, column: 26, scope: !945)
!967 = !DILocation(line: 340, column: 36, scope: !945)
!968 = !DILocation(line: 340, column: 25, scope: !945)
!969 = !DILocation(line: 340, column: 5, scope: !945)
!970 = !DILocation(line: 341, column: 26, scope: !945)
!971 = !DILocation(line: 341, column: 36, scope: !945)
!972 = !DILocation(line: 341, column: 25, scope: !945)
!973 = !DILocation(line: 341, column: 5, scope: !945)
!974 = !DILocation(line: 342, column: 19, scope: !945)
!975 = !DILocation(line: 342, column: 29, scope: !945)
!976 = !DILocation(line: 342, column: 18, scope: !945)
!977 = !DILocation(line: 342, column: 49, scope: !945)
!978 = !DILocation(line: 342, column: 39, scope: !945)
!979 = !DILocation(line: 342, column: 5, scope: !945)
!980 = !DILocation(line: 343, column: 1, scope: !945, atomGroup: 4, atomRank: 1)
!981 = !DISubprogram(name: "Port_HudSwap", scope: !69, file: !69, line: 49, type: !982, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!982 = !DISubroutineType(types: !983)
!983 = !{!9}
!984 = !DISubprogram(name: "Port_GsMarker", scope: !69, file: !69, line: 329, type: !792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!985 = !DISubprogram(name: "HudSprite_SetMirror", scope: !69, file: !69, line: 54, type: !737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!986 = distinct !DISubprogram(name: "HudTeam_SetTargetHp", scope: !69, file: !69, line: 346, type: !987, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !989, keyInstructions: true)
!987 = !DISubroutineType(types: !988)
!988 = !{null, !8, !8}
!989 = !{!990, !991}
!990 = !DILocalVariable(name: "side", arg: 1, scope: !986, file: !69, line: 346, type: !8)
!991 = !DILocalVariable(name: "hp", arg: 2, scope: !986, file: !69, line: 346, type: !8)
!992 = !DILocation(line: 0, scope: !986)
!993 = !DILocation(line: 347, column: 5, scope: !986)
!994 = !DILocation(line: 347, column: 15, scope: !986)
!995 = !DILocation(line: 347, column: 28, scope: !986, atomGroup: 1, atomRank: 1)
!996 = !DILocation(line: 348, column: 1, scope: !986, atomGroup: 2, atomRank: 1)
!997 = distinct !DISubprogram(name: "HudTeam_SetTargetHpMax", scope: !69, file: !69, line: 351, type: !987, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !998, keyInstructions: true)
!998 = !{!999, !1000}
!999 = !DILocalVariable(name: "side", arg: 1, scope: !997, file: !69, line: 351, type: !8)
!1000 = !DILocalVariable(name: "hpMax", arg: 2, scope: !997, file: !69, line: 351, type: !8)
!1001 = !DILocation(line: 0, scope: !997)
!1002 = !DILocation(line: 352, column: 5, scope: !997)
!1003 = !DILocation(line: 352, column: 18, scope: !997)
!1004 = !DILocation(line: 352, column: 28, scope: !997, atomGroup: 1, atomRank: 1)
!1005 = !DILocation(line: 353, column: 1, scope: !997, atomGroup: 2, atomRank: 1)
!1006 = distinct !DISubprogram(name: "HudTeam_SetSwitchGauge", scope: !69, file: !69, line: 356, type: !987, scopeLine: 356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1007, keyInstructions: true)
!1007 = !{!1008, !1009}
!1008 = !DILocalVariable(name: "side", arg: 1, scope: !1006, file: !69, line: 356, type: !8)
!1009 = !DILocalVariable(name: "gauge", arg: 2, scope: !1006, file: !69, line: 356, type: !8)
!1010 = !DILocation(line: 0, scope: !1006)
!1011 = !DILocation(line: 357, column: 9, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1006, file: !69, line: 357, column: 9)
!1013 = !DILocation(line: 357, column: 19, scope: !1012)
!1014 = !DILocation(line: 357, column: 34, scope: !1012, atomGroup: 1, atomRank: 2)
!1015 = !DILocation(line: 357, column: 44, scope: !1012, atomGroup: 1, atomRank: 1)
!1016 = !DILocation(line: 358, column: 31, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !1012, file: !69, line: 357, column: 64)
!1018 = !DILocation(line: 358, column: 21, scope: !1017)
!1019 = !DILocation(line: 358, column: 20, scope: !1017)
!1020 = !DILocation(line: 358, column: 9, scope: !1017)
!1021 = !DILocation(line: 360, column: 5, scope: !1006)
!1022 = !DILocation(line: 359, column: 5, scope: !1017)
!1023 = !DILocation(line: 360, column: 15, scope: !1006)
!1024 = !DILocation(line: 360, column: 30, scope: !1006, atomGroup: 3, atomRank: 1)
!1025 = !DILocation(line: 361, column: 1, scope: !1006, atomGroup: 4, atomRank: 1)
!1026 = distinct !DISubprogram(name: "HudTeam_SetTarget", scope: !69, file: !69, line: 364, type: !987, scopeLine: 364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1027, keyInstructions: true)
!1027 = !{!1028, !1029}
!1028 = !DILocalVariable(name: "side", arg: 1, scope: !1026, file: !69, line: 364, type: !8)
!1029 = !DILocalVariable(name: "member", arg: 2, scope: !1026, file: !69, line: 364, type: !8)
!1030 = !DILocation(line: 0, scope: !1026)
!1031 = !DILocation(line: 365, column: 5, scope: !1026)
!1032 = !DILocation(line: 365, column: 15, scope: !1026)
!1033 = !DILocation(line: 365, column: 32, scope: !1026, atomGroup: 1, atomRank: 1)
!1034 = !DILocation(line: 366, column: 1, scope: !1026, atomGroup: 2, atomRank: 1)
!1035 = distinct !DISubprogram(name: "HudTeam_SetReserveCount", scope: !69, file: !69, line: 369, type: !987, scopeLine: 369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1036, keyInstructions: true)
!1036 = !{!1037, !1038}
!1037 = !DILocalVariable(name: "side", arg: 1, scope: !1035, file: !69, line: 369, type: !8)
!1038 = !DILocalVariable(name: "count", arg: 2, scope: !1035, file: !69, line: 369, type: !8)
!1039 = !DILocation(line: 0, scope: !1035)
!1040 = !DILocation(line: 370, column: 5, scope: !1035)
!1041 = !DILocation(line: 370, column: 18, scope: !1035)
!1042 = !DILocation(line: 370, column: 32, scope: !1035, atomGroup: 1, atomRank: 1)
!1043 = !DILocation(line: 371, column: 35, scope: !1035, atomGroup: 2, atomRank: 3)
!1044 = !DILocation(line: 371, column: 35, scope: !1035, atomGroup: 2, atomRank: 2)
!1045 = !DILocation(line: 371, column: 5, scope: !1035)
!1046 = !DILocation(line: 371, column: 15, scope: !1035)
!1047 = !DILocation(line: 371, column: 27, scope: !1035, atomGroup: 2, atomRank: 1)
!1048 = !DILocation(line: 372, column: 1, scope: !1035, atomGroup: 3, atomRank: 1)
!1049 = distinct !DISubprogram(name: "HudTeam_SlideOut", scope: !69, file: !69, line: 375, type: !1050, scopeLine: 375, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1052, keyInstructions: true)
!1050 = !DISubroutineType(types: !1051)
!1051 = !{null, !10}
!1052 = !{!1053}
!1053 = !DILocalVariable(name: "seconds", arg: 1, scope: !1049, file: !69, line: 375, type: !10)
!1054 = !DILocation(line: 0, scope: !1049)
!1055 = !DILocation(line: 376, column: 17, scope: !1049)
!1056 = !DILocation(line: 376, column: 27, scope: !1049)
!1057 = !DILocation(line: 376, column: 16, scope: !1049)
!1058 = !DILocation(line: 376, column: 5, scope: !1049)
!1059 = !DILocation(line: 377, column: 1, scope: !1049, atomGroup: 1, atomRank: 1)
!1060 = distinct !DISubprogram(name: "HudTeam_SlideIn", scope: !69, file: !69, line: 380, type: !1050, scopeLine: 380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1061, keyInstructions: true)
!1061 = !{!1062}
!1062 = !DILocalVariable(name: "seconds", arg: 1, scope: !1060, file: !69, line: 380, type: !10)
!1063 = !DILocation(line: 0, scope: !1060)
!1064 = !DILocation(line: 381, column: 17, scope: !1060)
!1065 = !DILocation(line: 381, column: 27, scope: !1060)
!1066 = !DILocation(line: 381, column: 16, scope: !1060)
!1067 = !DILocation(line: 381, column: 5, scope: !1060)
!1068 = !DILocation(line: 382, column: 1, scope: !1060, atomGroup: 1, atomRank: 1)
!1069 = distinct !DISubprogram(name: "HudTeam_SetSwitching", scope: !69, file: !69, line: 385, type: !987, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1070, keyInstructions: true)
!1070 = !{!1071, !1072}
!1071 = !DILocalVariable(name: "side", arg: 1, scope: !1069, file: !69, line: 385, type: !8)
!1072 = !DILocalVariable(name: "on", arg: 2, scope: !1069, file: !69, line: 385, type: !8)
!1073 = !DILocation(line: 0, scope: !1069)
!1074 = !DILocation(line: 386, column: 9, scope: !1075)
!1075 = distinct !DILexicalBlock(scope: !1069, file: !69, line: 386, column: 9)
!1076 = !DILocation(line: 386, column: 19, scope: !1075)
!1077 = !DILocation(line: 386, column: 35, scope: !1075, atomGroup: 1, atomRank: 2)
!1078 = !DILocation(line: 386, column: 35, scope: !1075, atomGroup: 1, atomRank: 1)
!1079 = !DILocation(line: 387, column: 13, scope: !1080, atomGroup: 2, atomRank: 2)
!1080 = distinct !DILexicalBlock(scope: !1081, file: !69, line: 387, column: 13)
!1081 = distinct !DILexicalBlock(scope: !1075, file: !69, line: 386, column: 42)
!1082 = !DILocation(line: 0, scope: !1080)
!1083 = !DILocation(line: 387, column: 13, scope: !1080, atomGroup: 2, atomRank: 1)
!1084 = !DILocation(line: 388, column: 13, scope: !1085)
!1085 = distinct !DILexicalBlock(scope: !1080, file: !69, line: 387, column: 17)
!1086 = !DILocation(line: 389, column: 9, scope: !1085)
!1087 = !DILocation(line: 390, column: 13, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1080, file: !69, line: 389, column: 16)
!1089 = !DILocation(line: 393, column: 5, scope: !1069)
!1090 = !DILocation(line: 393, column: 15, scope: !1069)
!1091 = !DILocation(line: 393, column: 31, scope: !1069, atomGroup: 3, atomRank: 1)
!1092 = !DILocation(line: 394, column: 1, scope: !1069, atomGroup: 4, atomRank: 1)
!1093 = distinct !DISubprogram(name: "HudTeam_StartFlipNext", scope: !69, file: !69, line: 398, type: !792, scopeLine: 398, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1094, keyInstructions: true)
!1094 = !{!1095, !1096, !1097}
!1095 = !DILocalVariable(name: "side", arg: 1, scope: !1093, file: !69, line: 398, type: !8)
!1096 = !DILocalVariable(name: "flipA", scope: !1093, file: !69, line: 399, type: !239)
!1097 = !DILocalVariable(name: "flipB", scope: !1093, file: !69, line: 400, type: !239)
!1098 = !DILocation(line: 0, scope: !1093)
!1099 = !DILocation(line: 399, column: 36, scope: !1093)
!1100 = !DILocation(line: 399, column: 46, scope: !1093)
!1101 = !DILocation(line: 399, column: 36, scope: !1093, atomGroup: 1, atomRank: 2)
!1102 = !DILocation(line: 400, column: 46, scope: !1093)
!1103 = !DILocation(line: 400, column: 36, scope: !1093, atomGroup: 2, atomRank: 2)
!1104 = !DILocation(line: 402, column: 16, scope: !1093)
!1105 = !DILocation(line: 402, column: 5, scope: !1093)
!1106 = !DILocation(line: 403, column: 16, scope: !1093)
!1107 = !DILocation(line: 403, column: 5, scope: !1093)
!1108 = !DILocation(line: 404, column: 35, scope: !1093)
!1109 = !DILocation(line: 404, column: 45, scope: !1093)
!1110 = !DILocation(line: 404, column: 35, scope: !1093, atomGroup: 3, atomRank: 2)
!1111 = !DILocation(line: 404, column: 22, scope: !1093)
!1112 = !DILocation(line: 404, column: 5, scope: !1093)
!1113 = !DILocation(line: 404, column: 33, scope: !1093, atomGroup: 3, atomRank: 1)
!1114 = !DILocation(line: 405, column: 34, scope: !1093)
!1115 = !DILocation(line: 405, column: 44, scope: !1093)
!1116 = !DILocation(line: 405, column: 34, scope: !1093, atomGroup: 4, atomRank: 2)
!1117 = !DILocation(line: 405, column: 15, scope: !1093)
!1118 = !DILocation(line: 405, column: 5, scope: !1093)
!1119 = !DILocation(line: 405, column: 32, scope: !1093, atomGroup: 4, atomRank: 1)
!1120 = !DILocation(line: 406, column: 34, scope: !1093)
!1121 = !DILocation(line: 406, column: 47, scope: !1093)
!1122 = !DILocation(line: 406, column: 34, scope: !1093, atomGroup: 5, atomRank: 2)
!1123 = !DILocation(line: 406, column: 22, scope: !1093)
!1124 = !DILocation(line: 406, column: 5, scope: !1093)
!1125 = !DILocation(line: 406, column: 32, scope: !1093, atomGroup: 5, atomRank: 1)
!1126 = !DILocation(line: 407, column: 5, scope: !1093)
!1127 = !DILocation(line: 407, column: 15, scope: !1093)
!1128 = !DILocation(line: 407, column: 30, scope: !1093, atomGroup: 6, atomRank: 1)
!1129 = !DILocation(line: 408, column: 1, scope: !1093, atomGroup: 7, atomRank: 1)
!1130 = distinct !DISubprogram(name: "HudTeam_StartFlipPrev", scope: !69, file: !69, line: 411, type: !792, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1131, keyInstructions: true)
!1131 = !{!1132, !1133, !1134}
!1132 = !DILocalVariable(name: "side", arg: 1, scope: !1130, file: !69, line: 411, type: !8)
!1133 = !DILocalVariable(name: "flipA", scope: !1130, file: !69, line: 412, type: !239)
!1134 = !DILocalVariable(name: "flipB", scope: !1130, file: !69, line: 413, type: !239)
!1135 = !DILocation(line: 0, scope: !1130)
!1136 = !DILocation(line: 412, column: 36, scope: !1130)
!1137 = !DILocation(line: 412, column: 46, scope: !1130)
!1138 = !DILocation(line: 412, column: 36, scope: !1130, atomGroup: 1, atomRank: 2)
!1139 = !DILocation(line: 413, column: 46, scope: !1130)
!1140 = !DILocation(line: 413, column: 36, scope: !1130, atomGroup: 2, atomRank: 2)
!1141 = !DILocation(line: 415, column: 16, scope: !1130)
!1142 = !DILocation(line: 415, column: 5, scope: !1130)
!1143 = !DILocation(line: 416, column: 16, scope: !1130)
!1144 = !DILocation(line: 416, column: 5, scope: !1130)
!1145 = !DILocation(line: 417, column: 35, scope: !1130)
!1146 = !DILocation(line: 417, column: 45, scope: !1130)
!1147 = !DILocation(line: 417, column: 35, scope: !1130, atomGroup: 3, atomRank: 2)
!1148 = !DILocation(line: 417, column: 22, scope: !1130)
!1149 = !DILocation(line: 417, column: 5, scope: !1130)
!1150 = !DILocation(line: 417, column: 33, scope: !1130, atomGroup: 3, atomRank: 1)
!1151 = !DILocation(line: 418, column: 34, scope: !1130)
!1152 = !DILocation(line: 418, column: 44, scope: !1130)
!1153 = !DILocation(line: 418, column: 34, scope: !1130, atomGroup: 4, atomRank: 2)
!1154 = !DILocation(line: 418, column: 15, scope: !1130)
!1155 = !DILocation(line: 418, column: 5, scope: !1130)
!1156 = !DILocation(line: 418, column: 32, scope: !1130, atomGroup: 4, atomRank: 1)
!1157 = !DILocation(line: 419, column: 34, scope: !1130)
!1158 = !DILocation(line: 419, column: 47, scope: !1130)
!1159 = !DILocation(line: 419, column: 34, scope: !1130, atomGroup: 5, atomRank: 2)
!1160 = !DILocation(line: 419, column: 22, scope: !1130)
!1161 = !DILocation(line: 419, column: 5, scope: !1130)
!1162 = !DILocation(line: 419, column: 32, scope: !1130, atomGroup: 5, atomRank: 1)
!1163 = !DILocation(line: 420, column: 5, scope: !1130)
!1164 = !DILocation(line: 420, column: 15, scope: !1130)
!1165 = !DILocation(line: 420, column: 30, scope: !1130, atomGroup: 6, atomRank: 1)
!1166 = !DILocation(line: 421, column: 1, scope: !1130, atomGroup: 7, atomRank: 1)
!1167 = distinct !DISubprogram(name: "HudTeam_Init", scope: !69, file: !69, line: 424, type: !1168, scopeLine: 424, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1171, keyInstructions: true)
!1168 = !DISubroutineType(types: !1169)
!1169 = !{null, !1170, !651}
!1170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!1171 = !{!1172, !1173, !1174, !1175}
!1172 = !DILocalVariable(name: "out", arg: 1, scope: !1167, file: !69, line: 424, type: !1170)
!1173 = !DILocalVariable(name: "res", arg: 2, scope: !1167, file: !69, line: 424, type: !651)
!1174 = !DILocalVariable(name: "spr", scope: !1167, file: !69, line: 425, type: !37)
!1175 = !DILocalVariable(name: "node", scope: !1167, file: !69, line: 426, type: !62)
!1176 = !DILocation(line: 0, scope: !1167)
!1177 = !DILocation(line: 428, column: 16, scope: !1167, atomGroup: 1, atomRank: 3)
!1178 = !DILocation(line: 428, column: 16, scope: !1167, atomGroup: 1, atomRank: 2)
!1179 = !DILocation(line: 428, column: 14, scope: !1167, atomGroup: 1, atomRank: 1)
!1180 = !DILocation(line: 429, column: 5, scope: !1167)
!1181 = !DILocation(line: 430, column: 25, scope: !1167, atomGroup: 2, atomRank: 3)
!1182 = !DILocation(line: 430, column: 25, scope: !1167, atomGroup: 2, atomRank: 2)
!1183 = !DILocation(line: 430, column: 5, scope: !1167)
!1184 = !DILocation(line: 430, column: 15, scope: !1167)
!1185 = !DILocation(line: 430, column: 23, scope: !1167, atomGroup: 2, atomRank: 1)
!1186 = !DILocation(line: 431, column: 12, scope: !1167)
!1187 = !DILocation(line: 431, column: 22, scope: !1167)
!1188 = !DILocation(line: 431, column: 5, scope: !1167)
!1189 = !DILocation(line: 432, column: 23, scope: !1167, atomGroup: 3, atomRank: 3)
!1190 = !DILocation(line: 432, column: 23, scope: !1167, atomGroup: 3, atomRank: 2)
!1191 = !DILocation(line: 432, column: 5, scope: !1167)
!1192 = !DILocation(line: 432, column: 15, scope: !1167)
!1193 = !DILocation(line: 432, column: 21, scope: !1167, atomGroup: 3, atomRank: 1)
!1194 = !DILocation(line: 433, column: 12, scope: !1167)
!1195 = !DILocation(line: 433, column: 22, scope: !1167)
!1196 = !DILocation(line: 433, column: 5, scope: !1167)
!1197 = !DILocation(line: 434, column: 21, scope: !1167, atomGroup: 4, atomRank: 2)
!1198 = !DILocation(line: 434, column: 5, scope: !1167)
!1199 = !DILocation(line: 434, column: 19, scope: !1167, atomGroup: 4, atomRank: 1)
!1200 = !DILocation(line: 436, column: 12, scope: !1167)
!1201 = !DILocation(line: 436, column: 22, scope: !1167)
!1202 = !DILocation(line: 437, column: 20, scope: !1167)
!1203 = !DILocation(line: 437, column: 5, scope: !1167)
!1204 = !DILocation(line: 438, column: 5, scope: !1167)
!1205 = !DILocation(line: 439, column: 5, scope: !1167)
!1206 = !DILocation(line: 440, column: 5, scope: !1167)
!1207 = !DILocation(line: 442, column: 12, scope: !1167)
!1208 = !DILocation(line: 442, column: 22, scope: !1167)
!1209 = !DILocation(line: 442, column: 12, scope: !1167, atomGroup: 6, atomRank: 2)
!1210 = !DILocation(line: 443, column: 20, scope: !1167)
!1211 = !DILocation(line: 443, column: 5, scope: !1167)
!1212 = !DILocation(line: 444, column: 5, scope: !1167)
!1213 = !DILocation(line: 445, column: 5, scope: !1167)
!1214 = !DILocation(line: 447, column: 12, scope: !1167)
!1215 = !DILocation(line: 447, column: 22, scope: !1167)
!1216 = !DILocation(line: 447, column: 12, scope: !1167, atomGroup: 7, atomRank: 2)
!1217 = !DILocation(line: 448, column: 20, scope: !1167)
!1218 = !DILocation(line: 448, column: 5, scope: !1167)
!1219 = !DILocation(line: 449, column: 5, scope: !1167)
!1220 = !DILocation(line: 450, column: 5, scope: !1167)
!1221 = !DILocation(line: 452, column: 12, scope: !1167)
!1222 = !DILocation(line: 452, column: 22, scope: !1167)
!1223 = !DILocation(line: 452, column: 12, scope: !1167, atomGroup: 8, atomRank: 2)
!1224 = !DILocation(line: 453, column: 20, scope: !1167)
!1225 = !DILocation(line: 453, column: 5, scope: !1167)
!1226 = !DILocation(line: 454, column: 5, scope: !1167)
!1227 = !DILocation(line: 455, column: 5, scope: !1167)
!1228 = !DILocation(line: 456, column: 5, scope: !1167)
!1229 = !DILocation(line: 458, column: 12, scope: !1167)
!1230 = !DILocation(line: 458, column: 22, scope: !1167)
!1231 = !DILocation(line: 458, column: 12, scope: !1167, atomGroup: 9, atomRank: 2)
!1232 = !DILocation(line: 459, column: 20, scope: !1167)
!1233 = !DILocation(line: 459, column: 5, scope: !1167)
!1234 = !DILocation(line: 460, column: 5, scope: !1167)
!1235 = !DILocation(line: 461, column: 5, scope: !1167)
!1236 = !DILocation(line: 462, column: 5, scope: !1167)
!1237 = !DILocation(line: 464, column: 12, scope: !1167)
!1238 = !DILocation(line: 464, column: 22, scope: !1167)
!1239 = !DILocation(line: 464, column: 12, scope: !1167, atomGroup: 10, atomRank: 2)
!1240 = !DILocation(line: 465, column: 20, scope: !1167)
!1241 = !DILocation(line: 465, column: 5, scope: !1167)
!1242 = !DILocation(line: 466, column: 5, scope: !1167)
!1243 = !DILocation(line: 467, column: 5, scope: !1167)
!1244 = !DILocation(line: 468, column: 5, scope: !1167)
!1245 = !DILocation(line: 470, column: 12, scope: !1167)
!1246 = !DILocation(line: 470, column: 22, scope: !1167)
!1247 = !DILocation(line: 470, column: 12, scope: !1167, atomGroup: 11, atomRank: 2)
!1248 = !DILocation(line: 471, column: 20, scope: !1167)
!1249 = !DILocation(line: 471, column: 5, scope: !1167)
!1250 = !DILocation(line: 472, column: 5, scope: !1167)
!1251 = !DILocation(line: 473, column: 5, scope: !1167)
!1252 = !DILocation(line: 474, column: 5, scope: !1167)
!1253 = !DILocation(line: 476, column: 12, scope: !1167)
!1254 = !DILocation(line: 476, column: 22, scope: !1167)
!1255 = !DILocation(line: 476, column: 12, scope: !1167, atomGroup: 12, atomRank: 2)
!1256 = !DILocation(line: 477, column: 20, scope: !1167)
!1257 = !DILocation(line: 477, column: 5, scope: !1167)
!1258 = !DILocation(line: 478, column: 5, scope: !1167)
!1259 = !DILocation(line: 479, column: 5, scope: !1167)
!1260 = !DILocation(line: 480, column: 5, scope: !1167)
!1261 = !DILocation(line: 482, column: 12, scope: !1167)
!1262 = !DILocation(line: 482, column: 22, scope: !1167)
!1263 = !DILocation(line: 482, column: 12, scope: !1167, atomGroup: 13, atomRank: 2)
!1264 = !DILocation(line: 483, column: 20, scope: !1167)
!1265 = !DILocation(line: 483, column: 5, scope: !1167)
!1266 = !DILocation(line: 484, column: 5, scope: !1167)
!1267 = !DILocation(line: 485, column: 5, scope: !1167)
!1268 = !DILocation(line: 486, column: 5, scope: !1167)
!1269 = !DILocation(line: 488, column: 12, scope: !1167)
!1270 = !DILocation(line: 488, column: 22, scope: !1167)
!1271 = !DILocation(line: 488, column: 12, scope: !1167, atomGroup: 14, atomRank: 2)
!1272 = !DILocation(line: 489, column: 20, scope: !1167)
!1273 = !DILocation(line: 489, column: 5, scope: !1167)
!1274 = !DILocation(line: 490, column: 5, scope: !1167)
!1275 = !DILocation(line: 491, column: 5, scope: !1167)
!1276 = !DILocation(line: 492, column: 5, scope: !1167)
!1277 = !DILocation(line: 493, column: 5, scope: !1167)
!1278 = !DILocation(line: 495, column: 12, scope: !1167)
!1279 = !DILocation(line: 495, column: 22, scope: !1167)
!1280 = !DILocation(line: 495, column: 12, scope: !1167, atomGroup: 15, atomRank: 2)
!1281 = !DILocation(line: 496, column: 20, scope: !1167)
!1282 = !DILocation(line: 496, column: 5, scope: !1167)
!1283 = !DILocation(line: 497, column: 5, scope: !1167)
!1284 = !DILocation(line: 498, column: 5, scope: !1167)
!1285 = !DILocation(line: 499, column: 5, scope: !1167)
!1286 = !DILocation(line: 501, column: 12, scope: !1167)
!1287 = !DILocation(line: 501, column: 22, scope: !1167)
!1288 = !DILocation(line: 501, column: 12, scope: !1167, atomGroup: 16, atomRank: 2)
!1289 = !DILocation(line: 502, column: 20, scope: !1167)
!1290 = !DILocation(line: 502, column: 5, scope: !1167)
!1291 = !DILocation(line: 503, column: 5, scope: !1167)
!1292 = !DILocation(line: 504, column: 5, scope: !1167)
!1293 = !DILocation(line: 505, column: 5, scope: !1167)
!1294 = !DILocation(line: 506, column: 5, scope: !1167)
!1295 = !DILocation(line: 508, column: 13, scope: !1167)
!1296 = !DILocation(line: 508, column: 23, scope: !1167)
!1297 = !DILocation(line: 509, column: 11, scope: !1167)
!1298 = !DILocation(line: 509, column: 13, scope: !1167, atomGroup: 18, atomRank: 1)
!1299 = !DILocation(line: 510, column: 11, scope: !1167)
!1300 = !DILocation(line: 510, column: 13, scope: !1167, atomGroup: 19, atomRank: 1)
!1301 = !DILocation(line: 511, column: 11, scope: !1167)
!1302 = !DILocation(line: 511, column: 23, scope: !1167, atomGroup: 20, atomRank: 1)
!1303 = !DILocation(line: 512, column: 21, scope: !1167, atomGroup: 21, atomRank: 3)
!1304 = !DILocation(line: 512, column: 21, scope: !1167, atomGroup: 21, atomRank: 2)
!1305 = !DILocation(line: 512, column: 11, scope: !1167)
!1306 = !DILocation(line: 512, column: 19, scope: !1167, atomGroup: 21, atomRank: 1)
!1307 = !DILocation(line: 513, column: 36, scope: !1167)
!1308 = !DILocation(line: 513, column: 48, scope: !1167)
!1309 = !DILocation(line: 513, column: 5, scope: !1167)
!1310 = !DILocation(line: 514, column: 25, scope: !1167)
!1311 = !DILocation(line: 514, column: 35, scope: !1167)
!1312 = !DILocation(line: 514, column: 25, scope: !1167, atomGroup: 22, atomRank: 2)
!1313 = !DILocation(line: 514, column: 11, scope: !1167)
!1314 = !DILocation(line: 514, column: 22, scope: !1167, atomGroup: 22, atomRank: 1)
!1315 = !DILocation(line: 515, column: 25, scope: !1167)
!1316 = !DILocation(line: 515, column: 35, scope: !1167)
!1317 = !DILocation(line: 515, column: 25, scope: !1167, atomGroup: 23, atomRank: 2)
!1318 = !DILocation(line: 515, column: 11, scope: !1167)
!1319 = !DILocation(line: 515, column: 5, scope: !1167)
!1320 = !DILocation(line: 515, column: 22, scope: !1167, atomGroup: 23, atomRank: 1)
!1321 = !DILocation(line: 516, column: 11, scope: !1167)
!1322 = !DILocation(line: 516, column: 18, scope: !1167, atomGroup: 24, atomRank: 1)
!1323 = !DILocation(line: 517, column: 11, scope: !1167)
!1324 = !DILocation(line: 517, column: 16, scope: !1167, atomGroup: 25, atomRank: 1)
!1325 = !DILocation(line: 519, column: 13, scope: !1167)
!1326 = !DILocation(line: 519, column: 23, scope: !1167)
!1327 = !DILocation(line: 520, column: 11, scope: !1167)
!1328 = !DILocation(line: 520, column: 13, scope: !1167, atomGroup: 27, atomRank: 1)
!1329 = !DILocation(line: 521, column: 11, scope: !1167)
!1330 = !DILocation(line: 521, column: 13, scope: !1167, atomGroup: 28, atomRank: 1)
!1331 = !DILocation(line: 522, column: 11, scope: !1167)
!1332 = !DILocation(line: 522, column: 23, scope: !1167, atomGroup: 29, atomRank: 1)
!1333 = !DILocation(line: 523, column: 21, scope: !1167, atomGroup: 30, atomRank: 3)
!1334 = !DILocation(line: 523, column: 21, scope: !1167, atomGroup: 30, atomRank: 2)
!1335 = !DILocation(line: 523, column: 11, scope: !1167)
!1336 = !DILocation(line: 523, column: 19, scope: !1167, atomGroup: 30, atomRank: 1)
!1337 = !DILocation(line: 524, column: 36, scope: !1167)
!1338 = !DILocation(line: 524, column: 48, scope: !1167)
!1339 = !DILocation(line: 524, column: 5, scope: !1167)
!1340 = !DILocation(line: 525, column: 25, scope: !1167)
!1341 = !DILocation(line: 525, column: 35, scope: !1167)
!1342 = !DILocation(line: 525, column: 25, scope: !1167, atomGroup: 31, atomRank: 2)
!1343 = !DILocation(line: 525, column: 11, scope: !1167)
!1344 = !DILocation(line: 525, column: 22, scope: !1167, atomGroup: 31, atomRank: 1)
!1345 = !DILocation(line: 526, column: 25, scope: !1167)
!1346 = !DILocation(line: 526, column: 35, scope: !1167)
!1347 = !DILocation(line: 526, column: 25, scope: !1167, atomGroup: 32, atomRank: 2)
!1348 = !DILocation(line: 526, column: 11, scope: !1167)
!1349 = !DILocation(line: 526, column: 5, scope: !1167)
!1350 = !DILocation(line: 526, column: 22, scope: !1167, atomGroup: 32, atomRank: 1)
!1351 = !DILocation(line: 527, column: 11, scope: !1167)
!1352 = !DILocation(line: 527, column: 18, scope: !1167, atomGroup: 33, atomRank: 1)
!1353 = !DILocation(line: 528, column: 11, scope: !1167)
!1354 = !DILocation(line: 528, column: 16, scope: !1167, atomGroup: 34, atomRank: 1)
!1355 = !DILocation(line: 530, column: 13, scope: !1167)
!1356 = !DILocation(line: 530, column: 23, scope: !1167)
!1357 = !DILocation(line: 531, column: 11, scope: !1167)
!1358 = !DILocation(line: 531, column: 13, scope: !1167, atomGroup: 36, atomRank: 1)
!1359 = !DILocation(line: 532, column: 11, scope: !1167)
!1360 = !DILocation(line: 532, column: 23, scope: !1167, atomGroup: 37, atomRank: 1)
!1361 = !DILocation(line: 533, column: 11, scope: !1167)
!1362 = !DILocation(line: 533, column: 13, scope: !1167, atomGroup: 38, atomRank: 1)
!1363 = !DILocation(line: 534, column: 21, scope: !1167, atomGroup: 39, atomRank: 3)
!1364 = !DILocation(line: 534, column: 21, scope: !1167, atomGroup: 39, atomRank: 2)
!1365 = !DILocation(line: 534, column: 11, scope: !1167)
!1366 = !DILocation(line: 534, column: 19, scope: !1167, atomGroup: 39, atomRank: 1)
!1367 = !DILocation(line: 535, column: 36, scope: !1167)
!1368 = !DILocation(line: 535, column: 48, scope: !1167)
!1369 = !DILocation(line: 535, column: 5, scope: !1167)
!1370 = !DILocation(line: 536, column: 25, scope: !1167)
!1371 = !DILocation(line: 536, column: 35, scope: !1167)
!1372 = !DILocation(line: 536, column: 25, scope: !1167, atomGroup: 40, atomRank: 2)
!1373 = !DILocation(line: 536, column: 11, scope: !1167)
!1374 = !DILocation(line: 536, column: 22, scope: !1167, atomGroup: 40, atomRank: 1)
!1375 = !DILocation(line: 537, column: 25, scope: !1167)
!1376 = !DILocation(line: 537, column: 35, scope: !1167)
!1377 = !DILocation(line: 537, column: 25, scope: !1167, atomGroup: 41, atomRank: 2)
!1378 = !DILocation(line: 537, column: 11, scope: !1167)
!1379 = !DILocation(line: 537, column: 5, scope: !1167)
!1380 = !DILocation(line: 537, column: 22, scope: !1167, atomGroup: 41, atomRank: 1)
!1381 = !DILocation(line: 538, column: 25, scope: !1167)
!1382 = !DILocation(line: 538, column: 35, scope: !1167)
!1383 = !DILocation(line: 538, column: 25, scope: !1167, atomGroup: 42, atomRank: 2)
!1384 = !DILocation(line: 538, column: 11, scope: !1167)
!1385 = !DILocation(line: 538, column: 5, scope: !1167)
!1386 = !DILocation(line: 538, column: 22, scope: !1167, atomGroup: 42, atomRank: 1)
!1387 = !DILocation(line: 539, column: 11, scope: !1167)
!1388 = !DILocation(line: 539, column: 18, scope: !1167, atomGroup: 43, atomRank: 1)
!1389 = !DILocation(line: 540, column: 11, scope: !1167)
!1390 = !DILocation(line: 540, column: 16, scope: !1167, atomGroup: 44, atomRank: 1)
!1391 = !DILocation(line: 542, column: 13, scope: !1167)
!1392 = !DILocation(line: 542, column: 23, scope: !1167)
!1393 = !DILocation(line: 543, column: 11, scope: !1167)
!1394 = !DILocation(line: 543, column: 23, scope: !1167, atomGroup: 46, atomRank: 1)
!1395 = !DILocation(line: 544, column: 11, scope: !1167)
!1396 = !DILocation(line: 544, column: 13, scope: !1167, atomGroup: 47, atomRank: 1)
!1397 = !DILocation(line: 545, column: 11, scope: !1167)
!1398 = !DILocation(line: 545, column: 13, scope: !1167, atomGroup: 48, atomRank: 1)
!1399 = !DILocation(line: 546, column: 21, scope: !1167, atomGroup: 49, atomRank: 3)
!1400 = !DILocation(line: 546, column: 21, scope: !1167, atomGroup: 49, atomRank: 2)
!1401 = !DILocation(line: 546, column: 11, scope: !1167)
!1402 = !DILocation(line: 546, column: 19, scope: !1167, atomGroup: 49, atomRank: 1)
!1403 = !DILocation(line: 547, column: 36, scope: !1167)
!1404 = !DILocation(line: 547, column: 48, scope: !1167)
!1405 = !DILocation(line: 547, column: 5, scope: !1167)
!1406 = !DILocation(line: 548, column: 25, scope: !1167)
!1407 = !DILocation(line: 548, column: 35, scope: !1167)
!1408 = !DILocation(line: 548, column: 25, scope: !1167, atomGroup: 50, atomRank: 2)
!1409 = !DILocation(line: 548, column: 11, scope: !1167)
!1410 = !DILocation(line: 548, column: 22, scope: !1167, atomGroup: 50, atomRank: 1)
!1411 = !DILocation(line: 549, column: 25, scope: !1167)
!1412 = !DILocation(line: 549, column: 35, scope: !1167)
!1413 = !DILocation(line: 549, column: 25, scope: !1167, atomGroup: 51, atomRank: 2)
!1414 = !DILocation(line: 549, column: 11, scope: !1167)
!1415 = !DILocation(line: 549, column: 5, scope: !1167)
!1416 = !DILocation(line: 549, column: 22, scope: !1167, atomGroup: 51, atomRank: 1)
!1417 = !DILocation(line: 550, column: 11, scope: !1167)
!1418 = !DILocation(line: 550, column: 16, scope: !1167, atomGroup: 52, atomRank: 1)
!1419 = !DILocation(line: 551, column: 11, scope: !1167)
!1420 = !DILocation(line: 551, column: 18, scope: !1167, atomGroup: 53, atomRank: 1)
!1421 = !DILocation(line: 553, column: 13, scope: !1167)
!1422 = !DILocation(line: 553, column: 23, scope: !1167)
!1423 = !DILocation(line: 554, column: 11, scope: !1167)
!1424 = !DILocation(line: 554, column: 13, scope: !1167, atomGroup: 55, atomRank: 1)
!1425 = !DILocation(line: 555, column: 11, scope: !1167)
!1426 = !DILocation(line: 555, column: 23, scope: !1167, atomGroup: 56, atomRank: 1)
!1427 = !DILocation(line: 556, column: 11, scope: !1167)
!1428 = !DILocation(line: 556, column: 13, scope: !1167, atomGroup: 57, atomRank: 1)
!1429 = !DILocation(line: 557, column: 21, scope: !1167, atomGroup: 58, atomRank: 3)
!1430 = !DILocation(line: 557, column: 21, scope: !1167, atomGroup: 58, atomRank: 2)
!1431 = !DILocation(line: 557, column: 11, scope: !1167)
!1432 = !DILocation(line: 557, column: 19, scope: !1167, atomGroup: 58, atomRank: 1)
!1433 = !DILocation(line: 558, column: 36, scope: !1167)
!1434 = !DILocation(line: 558, column: 48, scope: !1167)
!1435 = !DILocation(line: 558, column: 5, scope: !1167)
!1436 = !DILocation(line: 559, column: 25, scope: !1167)
!1437 = !DILocation(line: 559, column: 35, scope: !1167)
!1438 = !DILocation(line: 559, column: 11, scope: !1167)
!1439 = !DILocation(line: 559, column: 22, scope: !1167, atomGroup: 59, atomRank: 1)
!1440 = !DILocation(line: 560, column: 25, scope: !1167)
!1441 = !DILocation(line: 560, column: 35, scope: !1167)
!1442 = !DILocation(line: 560, column: 25, scope: !1167, atomGroup: 60, atomRank: 2)
!1443 = !DILocation(line: 560, column: 11, scope: !1167)
!1444 = !DILocation(line: 560, column: 5, scope: !1167)
!1445 = !DILocation(line: 560, column: 22, scope: !1167, atomGroup: 60, atomRank: 1)
!1446 = !DILocation(line: 561, column: 11, scope: !1167)
!1447 = !DILocation(line: 561, column: 22, scope: !1167, atomGroup: 61, atomRank: 1)
!1448 = !DILocation(line: 562, column: 22, scope: !1167, atomGroup: 62, atomRank: 3)
!1449 = !DILocation(line: 562, column: 22, scope: !1167, atomGroup: 62, atomRank: 2)
!1450 = !DILocation(line: 562, column: 11, scope: !1167)
!1451 = !DILocation(line: 562, column: 20, scope: !1167, atomGroup: 62, atomRank: 1)
!1452 = !DILocation(line: 563, column: 37, scope: !1167)
!1453 = !DILocation(line: 563, column: 48, scope: !1167)
!1454 = !DILocation(line: 563, column: 5, scope: !1167)
!1455 = !DILocation(line: 564, column: 26, scope: !1167)
!1456 = !DILocation(line: 564, column: 36, scope: !1167)
!1457 = !DILocation(line: 564, column: 26, scope: !1167, atomGroup: 63, atomRank: 2)
!1458 = !DILocation(line: 564, column: 11, scope: !1167)
!1459 = !DILocation(line: 564, column: 23, scope: !1167, atomGroup: 63, atomRank: 1)
!1460 = !DILocation(line: 565, column: 26, scope: !1167)
!1461 = !DILocation(line: 565, column: 36, scope: !1167)
!1462 = !DILocation(line: 565, column: 26, scope: !1167, atomGroup: 64, atomRank: 2)
!1463 = !DILocation(line: 565, column: 11, scope: !1167)
!1464 = !DILocation(line: 565, column: 5, scope: !1167)
!1465 = !DILocation(line: 565, column: 23, scope: !1167, atomGroup: 64, atomRank: 1)
!1466 = !DILocation(line: 566, column: 11, scope: !1167)
!1467 = !DILocation(line: 566, column: 18, scope: !1167, atomGroup: 65, atomRank: 1)
!1468 = !DILocation(line: 567, column: 11, scope: !1167)
!1469 = !DILocation(line: 567, column: 16, scope: !1167, atomGroup: 66, atomRank: 1)
!1470 = !DILocation(line: 569, column: 13, scope: !1167)
!1471 = !DILocation(line: 569, column: 23, scope: !1167)
!1472 = !DILocation(line: 570, column: 11, scope: !1167)
!1473 = !DILocation(line: 570, column: 13, scope: !1167, atomGroup: 68, atomRank: 1)
!1474 = !DILocation(line: 571, column: 11, scope: !1167)
!1475 = !DILocation(line: 571, column: 23, scope: !1167, atomGroup: 69, atomRank: 1)
!1476 = !DILocation(line: 572, column: 11, scope: !1167)
!1477 = !DILocation(line: 572, column: 13, scope: !1167, atomGroup: 70, atomRank: 1)
!1478 = !DILocation(line: 573, column: 21, scope: !1167, atomGroup: 71, atomRank: 3)
!1479 = !DILocation(line: 573, column: 21, scope: !1167, atomGroup: 71, atomRank: 2)
!1480 = !DILocation(line: 573, column: 11, scope: !1167)
!1481 = !DILocation(line: 573, column: 19, scope: !1167, atomGroup: 71, atomRank: 1)
!1482 = !DILocation(line: 574, column: 36, scope: !1167)
!1483 = !DILocation(line: 574, column: 48, scope: !1167)
!1484 = !DILocation(line: 574, column: 5, scope: !1167)
!1485 = !DILocation(line: 575, column: 25, scope: !1167)
!1486 = !DILocation(line: 575, column: 35, scope: !1167)
!1487 = !DILocation(line: 575, column: 11, scope: !1167)
!1488 = !DILocation(line: 575, column: 22, scope: !1167, atomGroup: 72, atomRank: 1)
!1489 = !DILocation(line: 576, column: 25, scope: !1167)
!1490 = !DILocation(line: 576, column: 35, scope: !1167)
!1491 = !DILocation(line: 576, column: 25, scope: !1167, atomGroup: 73, atomRank: 2)
!1492 = !DILocation(line: 576, column: 11, scope: !1167)
!1493 = !DILocation(line: 576, column: 5, scope: !1167)
!1494 = !DILocation(line: 576, column: 22, scope: !1167, atomGroup: 73, atomRank: 1)
!1495 = !DILocation(line: 577, column: 11, scope: !1167)
!1496 = !DILocation(line: 577, column: 22, scope: !1167, atomGroup: 74, atomRank: 1)
!1497 = !DILocation(line: 578, column: 22, scope: !1167, atomGroup: 75, atomRank: 3)
!1498 = !DILocation(line: 578, column: 22, scope: !1167, atomGroup: 75, atomRank: 2)
!1499 = !DILocation(line: 578, column: 11, scope: !1167)
!1500 = !DILocation(line: 578, column: 20, scope: !1167, atomGroup: 75, atomRank: 1)
!1501 = !DILocation(line: 579, column: 37, scope: !1167)
!1502 = !DILocation(line: 579, column: 48, scope: !1167)
!1503 = !DILocation(line: 579, column: 5, scope: !1167)
!1504 = !DILocation(line: 580, column: 26, scope: !1167)
!1505 = !DILocation(line: 580, column: 36, scope: !1167)
!1506 = !DILocation(line: 580, column: 26, scope: !1167, atomGroup: 76, atomRank: 2)
!1507 = !DILocation(line: 580, column: 11, scope: !1167)
!1508 = !DILocation(line: 580, column: 23, scope: !1167, atomGroup: 76, atomRank: 1)
!1509 = !DILocation(line: 581, column: 26, scope: !1167)
!1510 = !DILocation(line: 581, column: 36, scope: !1167)
!1511 = !DILocation(line: 581, column: 26, scope: !1167, atomGroup: 77, atomRank: 2)
!1512 = !DILocation(line: 581, column: 11, scope: !1167)
!1513 = !DILocation(line: 581, column: 5, scope: !1167)
!1514 = !DILocation(line: 581, column: 23, scope: !1167, atomGroup: 77, atomRank: 1)
!1515 = !DILocation(line: 582, column: 11, scope: !1167)
!1516 = !DILocation(line: 582, column: 18, scope: !1167, atomGroup: 78, atomRank: 1)
!1517 = !DILocation(line: 583, column: 11, scope: !1167)
!1518 = !DILocation(line: 583, column: 16, scope: !1167, atomGroup: 79, atomRank: 1)
!1519 = !DILocation(line: 585, column: 13, scope: !1167)
!1520 = !DILocation(line: 585, column: 23, scope: !1167)
!1521 = !DILocation(line: 586, column: 11, scope: !1167)
!1522 = !DILocation(line: 586, column: 22, scope: !1167, atomGroup: 81, atomRank: 1)
!1523 = !DILocation(line: 587, column: 11, scope: !1167)
!1524 = !DILocation(line: 587, column: 13, scope: !1167, atomGroup: 82, atomRank: 1)
!1525 = !DILocation(line: 588, column: 11, scope: !1167)
!1526 = !DILocation(line: 588, column: 13, scope: !1167, atomGroup: 83, atomRank: 1)
!1527 = !DILocation(line: 589, column: 22, scope: !1167, atomGroup: 84, atomRank: 3)
!1528 = !DILocation(line: 589, column: 22, scope: !1167, atomGroup: 84, atomRank: 2)
!1529 = !DILocation(line: 589, column: 11, scope: !1167)
!1530 = !DILocation(line: 589, column: 20, scope: !1167, atomGroup: 84, atomRank: 1)
!1531 = !DILocation(line: 590, column: 37, scope: !1167)
!1532 = !DILocation(line: 590, column: 48, scope: !1167)
!1533 = !DILocation(line: 590, column: 5, scope: !1167)
!1534 = !DILocation(line: 591, column: 26, scope: !1167)
!1535 = !DILocation(line: 591, column: 36, scope: !1167)
!1536 = !DILocation(line: 591, column: 26, scope: !1167, atomGroup: 85, atomRank: 2)
!1537 = !DILocation(line: 591, column: 11, scope: !1167)
!1538 = !DILocation(line: 591, column: 23, scope: !1167, atomGroup: 85, atomRank: 1)
!1539 = !DILocation(line: 592, column: 26, scope: !1167)
!1540 = !DILocation(line: 592, column: 36, scope: !1167)
!1541 = !DILocation(line: 592, column: 26, scope: !1167, atomGroup: 86, atomRank: 2)
!1542 = !DILocation(line: 592, column: 11, scope: !1167)
!1543 = !DILocation(line: 592, column: 5, scope: !1167)
!1544 = !DILocation(line: 592, column: 23, scope: !1167, atomGroup: 86, atomRank: 1)
!1545 = !DILocation(line: 593, column: 11, scope: !1167)
!1546 = !DILocation(line: 593, column: 16, scope: !1167, atomGroup: 87, atomRank: 1)
!1547 = !DILocation(line: 594, column: 11, scope: !1167)
!1548 = !DILocation(line: 594, column: 18, scope: !1167, atomGroup: 88, atomRank: 1)
!1549 = !DILocation(line: 596, column: 13, scope: !1167)
!1550 = !DILocation(line: 596, column: 23, scope: !1167)
!1551 = !DILocation(line: 597, column: 11, scope: !1167)
!1552 = !DILocation(line: 597, column: 22, scope: !1167, atomGroup: 90, atomRank: 1)
!1553 = !DILocation(line: 598, column: 11, scope: !1167)
!1554 = !DILocation(line: 598, column: 13, scope: !1167, atomGroup: 91, atomRank: 1)
!1555 = !DILocation(line: 599, column: 11, scope: !1167)
!1556 = !DILocation(line: 599, column: 13, scope: !1167, atomGroup: 92, atomRank: 1)
!1557 = !DILocation(line: 600, column: 22, scope: !1167, atomGroup: 93, atomRank: 3)
!1558 = !DILocation(line: 600, column: 22, scope: !1167, atomGroup: 93, atomRank: 2)
!1559 = !DILocation(line: 600, column: 11, scope: !1167)
!1560 = !DILocation(line: 600, column: 20, scope: !1167, atomGroup: 93, atomRank: 1)
!1561 = !DILocation(line: 601, column: 37, scope: !1167)
!1562 = !DILocation(line: 601, column: 48, scope: !1167)
!1563 = !DILocation(line: 601, column: 5, scope: !1167)
!1564 = !DILocation(line: 602, column: 26, scope: !1167)
!1565 = !DILocation(line: 602, column: 36, scope: !1167)
!1566 = !DILocation(line: 602, column: 26, scope: !1167, atomGroup: 94, atomRank: 2)
!1567 = !DILocation(line: 602, column: 11, scope: !1167)
!1568 = !DILocation(line: 602, column: 23, scope: !1167, atomGroup: 94, atomRank: 1)
!1569 = !DILocation(line: 603, column: 26, scope: !1167)
!1570 = !DILocation(line: 603, column: 36, scope: !1167)
!1571 = !DILocation(line: 603, column: 26, scope: !1167, atomGroup: 95, atomRank: 2)
!1572 = !DILocation(line: 603, column: 11, scope: !1167)
!1573 = !DILocation(line: 603, column: 5, scope: !1167)
!1574 = !DILocation(line: 603, column: 23, scope: !1167, atomGroup: 95, atomRank: 1)
!1575 = !DILocation(line: 604, column: 11, scope: !1167)
!1576 = !DILocation(line: 604, column: 16, scope: !1167, atomGroup: 96, atomRank: 1)
!1577 = !DILocation(line: 605, column: 11, scope: !1167)
!1578 = !DILocation(line: 605, column: 18, scope: !1167, atomGroup: 97, atomRank: 1)
!1579 = !DILocation(line: 607, column: 13, scope: !1167)
!1580 = !DILocation(line: 607, column: 23, scope: !1167)
!1581 = !DILocation(line: 608, column: 11, scope: !1167)
!1582 = !DILocation(line: 608, column: 13, scope: !1167, atomGroup: 99, atomRank: 1)
!1583 = !DILocation(line: 609, column: 11, scope: !1167)
!1584 = !DILocation(line: 609, column: 13, scope: !1167, atomGroup: 100, atomRank: 1)
!1585 = !DILocation(line: 610, column: 11, scope: !1167)
!1586 = !DILocation(line: 610, column: 22, scope: !1167, atomGroup: 101, atomRank: 1)
!1587 = !DILocation(line: 611, column: 22, scope: !1167, atomGroup: 102, atomRank: 3)
!1588 = !DILocation(line: 611, column: 22, scope: !1167, atomGroup: 102, atomRank: 2)
!1589 = !DILocation(line: 611, column: 11, scope: !1167)
!1590 = !DILocation(line: 611, column: 20, scope: !1167, atomGroup: 102, atomRank: 1)
!1591 = !DILocation(line: 612, column: 37, scope: !1167)
!1592 = !DILocation(line: 612, column: 48, scope: !1167)
!1593 = !DILocation(line: 612, column: 5, scope: !1167)
!1594 = !DILocation(line: 613, column: 26, scope: !1167)
!1595 = !DILocation(line: 613, column: 36, scope: !1167)
!1596 = !DILocation(line: 613, column: 26, scope: !1167, atomGroup: 103, atomRank: 2)
!1597 = !DILocation(line: 613, column: 11, scope: !1167)
!1598 = !DILocation(line: 613, column: 23, scope: !1167, atomGroup: 103, atomRank: 1)
!1599 = !DILocation(line: 614, column: 26, scope: !1167)
!1600 = !DILocation(line: 614, column: 36, scope: !1167)
!1601 = !DILocation(line: 614, column: 26, scope: !1167, atomGroup: 104, atomRank: 2)
!1602 = !DILocation(line: 614, column: 11, scope: !1167)
!1603 = !DILocation(line: 614, column: 5, scope: !1167)
!1604 = !DILocation(line: 614, column: 23, scope: !1167, atomGroup: 104, atomRank: 1)
!1605 = !DILocation(line: 615, column: 11, scope: !1167)
!1606 = !DILocation(line: 615, column: 16, scope: !1167, atomGroup: 105, atomRank: 1)
!1607 = !DILocation(line: 616, column: 11, scope: !1167)
!1608 = !DILocation(line: 616, column: 18, scope: !1167, atomGroup: 106, atomRank: 1)
!1609 = !DILocation(line: 618, column: 12, scope: !1167)
!1610 = !DILocation(line: 618, column: 22, scope: !1167)
!1611 = !DILocation(line: 618, column: 22, scope: !1167, atomGroup: 107, atomRank: 2)
!1612 = !DILocation(line: 618, column: 10, scope: !1167, atomGroup: 107, atomRank: 1)
!1613 = !DILocation(line: 619, column: 1, scope: !1167, atomGroup: 108, atomRank: 1)
!1614 = !DISubprogram(name: "Heap_Alloc", scope: !1615, file: !1615, line: 23, type: !1616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1615 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!1616 = !DISubroutineType(types: !1617)
!1617 = !{!195, !8, !23, !8, !8}
!1618 = !DISubprogram(name: "memset", scope: !69, file: !69, line: 35, type: !1619, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1619 = !DISubroutineType(types: !1620)
!1620 = !{!195, !195, !8, !23}
!1621 = !DISubprogram(name: "HudSprite_SetUv", scope: !69, file: !69, line: 56, type: !593, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1622 = !DISubprogram(name: "HudSprite_InitPlain", scope: !69, file: !69, line: 58, type: !593, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1623 = distinct !DISubprogram(name: "HudTeam_Term", scope: !69, file: !69, line: 622, type: !148, scopeLine: 622, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1624, keyInstructions: true)
!1624 = !{!1625}
!1625 = !DILocalVariable(name: "i", scope: !1623, file: !69, line: 623, type: !8)
!1626 = !DILocation(line: 625, column: 9, scope: !1627)
!1627 = distinct !DILexicalBlock(scope: !1623, file: !69, line: 625, column: 9)
!1628 = !DILocation(line: 625, column: 19, scope: !1627)
!1629 = !DILocation(line: 625, column: 27, scope: !1627, atomGroup: 1, atomRank: 2)
!1630 = !DILocation(line: 625, column: 27, scope: !1627, atomGroup: 1, atomRank: 1)
!1631 = !DILocation(line: 626, column: 19, scope: !1632)
!1632 = distinct !DILexicalBlock(scope: !1627, file: !69, line: 625, column: 33)
!1633 = !DILocation(line: 626, column: 9, scope: !1632)
!1634 = !DILocation(line: 629, column: 13, scope: !1635)
!1635 = distinct !DILexicalBlock(scope: !1636, file: !69, line: 629, column: 13)
!1636 = distinct !DILexicalBlock(scope: !1637, file: !69, line: 628, column: 29)
!1637 = distinct !DILexicalBlock(scope: !1623, file: !69, line: 628, column: 5)
!1638 = !DILocation(line: 627, column: 5, scope: !1632)
!1639 = !DILocation(line: 628, column: 5, scope: !1623)
!1640 = !DILocation(line: 0, scope: !1623)
!1641 = !DILocation(line: 629, column: 23, scope: !1635)
!1642 = !DILocation(line: 629, column: 32, scope: !1635)
!1643 = !DILocation(line: 629, column: 40, scope: !1635, atomGroup: 5, atomRank: 2)
!1644 = !DILocation(line: 629, column: 40, scope: !1635, atomGroup: 5, atomRank: 1)
!1645 = !DILocation(line: 630, column: 23, scope: !1646)
!1646 = distinct !DILexicalBlock(scope: !1635, file: !69, line: 629, column: 46)
!1647 = !DILocation(line: 630, column: 13, scope: !1646)
!1648 = !DILocation(line: 632, column: 13, scope: !1649)
!1649 = distinct !DILexicalBlock(scope: !1636, file: !69, line: 632, column: 13)
!1650 = !DILocation(line: 632, column: 23, scope: !1649)
!1651 = !DILocation(line: 631, column: 9, scope: !1646)
!1652 = !DILocation(line: 632, column: 32, scope: !1649)
!1653 = !DILocation(line: 632, column: 41, scope: !1649, atomGroup: 6, atomRank: 2)
!1654 = !DILocation(line: 632, column: 41, scope: !1649, atomGroup: 6, atomRank: 1)
!1655 = !DILocation(line: 633, column: 23, scope: !1656)
!1656 = distinct !DILexicalBlock(scope: !1649, file: !69, line: 632, column: 47)
!1657 = !DILocation(line: 633, column: 13, scope: !1656)
!1658 = !DILocation(line: 634, column: 9, scope: !1656)
!1659 = !DILocation(line: 628, column: 25, scope: !1637, atomGroup: 7, atomRank: 2)
!1660 = !DILocation(line: 628, column: 19, scope: !1637, atomGroup: 3, atomRank: 1)
!1661 = !DILocation(line: 628, column: 5, scope: !1623, atomGroup: 4, atomRank: 1)
!1662 = distinct !{!1662, !1639, !1663}
!1663 = !DILocation(line: 635, column: 5, scope: !1623)
!1664 = !DILocation(line: 636, column: 19, scope: !1665)
!1665 = distinct !DILexicalBlock(scope: !1623, file: !69, line: 636, column: 9)
!1666 = !DILocation(line: 636, column: 25, scope: !1665, atomGroup: 9, atomRank: 2)
!1667 = !DILocation(line: 636, column: 25, scope: !1665, atomGroup: 9, atomRank: 1)
!1668 = !DILocation(line: 637, column: 19, scope: !1669)
!1669 = distinct !DILexicalBlock(scope: !1665, file: !69, line: 636, column: 31)
!1670 = !DILocation(line: 637, column: 9, scope: !1669)
!1671 = !DILocation(line: 639, column: 9, scope: !1672)
!1672 = distinct !DILexicalBlock(scope: !1623, file: !69, line: 639, column: 9)
!1673 = !DILocation(line: 638, column: 5, scope: !1669)
!1674 = !DILocation(line: 639, column: 18, scope: !1672, atomGroup: 10, atomRank: 2)
!1675 = !DILocation(line: 639, column: 18, scope: !1672, atomGroup: 10, atomRank: 1)
!1676 = !DILocation(line: 640, column: 19, scope: !1677)
!1677 = distinct !DILexicalBlock(scope: !1672, file: !69, line: 639, column: 24)
!1678 = !DILocation(line: 640, column: 9, scope: !1677)
!1679 = !DILocation(line: 641, column: 5, scope: !1677)
!1680 = !DILocation(line: 642, column: 1, scope: !1623, atomGroup: 11, atomRank: 1)
!1681 = !DISubprogram(name: "Heap_Free", scope: !1615, file: !1615, line: 24, type: !1682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1682 = !DISubroutineType(types: !1683)
!1683 = !{null, !195}
!1684 = distinct !DISubprogram(name: "HudTeam_Reset", scope: !69, file: !69, line: 645, type: !148, scopeLine: 645, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1685, keyInstructions: true)
!1685 = !{!1686}
!1686 = !DILocalVariable(name: "i", scope: !1684, file: !69, line: 646, type: !8)
!1687 = !DILocation(line: 0, scope: !1684)
!1688 = !DILocation(line: 649, column: 9, scope: !1689)
!1689 = distinct !DILexicalBlock(scope: !1690, file: !69, line: 648, column: 29)
!1690 = distinct !DILexicalBlock(scope: !1684, file: !69, line: 648, column: 5)
!1691 = !DILocation(line: 649, column: 19, scope: !1689)
!1692 = !DILocation(line: 649, column: 29, scope: !1689, atomGroup: 4, atomRank: 1)
!1693 = !DILocation(line: 650, column: 9, scope: !1689)
!1694 = !DILocation(line: 650, column: 22, scope: !1689)
!1695 = !DILocation(line: 650, column: 29, scope: !1689, atomGroup: 5, atomRank: 1)
!1696 = !DILocation(line: 651, column: 9, scope: !1689)
!1697 = !DILocation(line: 651, column: 19, scope: !1689)
!1698 = !DILocation(line: 651, column: 31, scope: !1689, atomGroup: 6, atomRank: 1)
!1699 = !DILocation(line: 652, column: 9, scope: !1689)
!1700 = !DILocation(line: 652, column: 22, scope: !1689)
!1701 = !DILocation(line: 652, column: 33, scope: !1689, atomGroup: 7, atomRank: 1)
!1702 = !DILocation(line: 653, column: 9, scope: !1689)
!1703 = !DILocation(line: 653, column: 19, scope: !1689)
!1704 = !DILocation(line: 653, column: 28, scope: !1689, atomGroup: 8, atomRank: 1)
!1705 = !DILocation(line: 654, column: 9, scope: !1689)
!1706 = !DILocation(line: 654, column: 19, scope: !1689)
!1707 = !DILocation(line: 654, column: 32, scope: !1689, atomGroup: 9, atomRank: 1)
!1708 = !DILocation(line: 655, column: 9, scope: !1689)
!1709 = !DILocation(line: 655, column: 19, scope: !1689)
!1710 = !DILocation(line: 655, column: 31, scope: !1689, atomGroup: 10, atomRank: 1)
!1711 = !DILocation(line: 656, column: 9, scope: !1689)
!1712 = !DILocation(line: 656, column: 19, scope: !1689)
!1713 = !DILocation(line: 656, column: 33, scope: !1689, atomGroup: 11, atomRank: 1)
!1714 = !DILocation(line: 657, column: 9, scope: !1689)
!1715 = !DILocation(line: 657, column: 26, scope: !1689)
!1716 = !DILocation(line: 657, column: 34, scope: !1689, atomGroup: 12, atomRank: 1)
!1717 = !DILocation(line: 658, column: 9, scope: !1689)
!1718 = !DILocation(line: 658, column: 19, scope: !1689)
!1719 = !DILocation(line: 658, column: 33, scope: !1689, atomGroup: 13, atomRank: 1)
!1720 = !DILocation(line: 659, column: 9, scope: !1689)
!1721 = !DILocation(line: 659, column: 26, scope: !1689)
!1722 = !DILocation(line: 659, column: 33, scope: !1689, atomGroup: 14, atomRank: 1)
!1723 = !DILocation(line: 660, column: 17, scope: !1689)
!1724 = !DILocation(line: 660, column: 27, scope: !1689)
!1725 = !DILocation(line: 660, column: 16, scope: !1689)
!1726 = !DILocation(line: 660, column: 9, scope: !1689)
!1727 = !DILocation(line: 661, column: 17, scope: !1689)
!1728 = !DILocation(line: 661, column: 27, scope: !1689)
!1729 = !DILocation(line: 661, column: 16, scope: !1689)
!1730 = !DILocation(line: 661, column: 9, scope: !1689)
!1731 = !DILocation(line: 662, column: 17, scope: !1689)
!1732 = !DILocation(line: 662, column: 27, scope: !1689)
!1733 = !DILocation(line: 662, column: 16, scope: !1689)
!1734 = !DILocation(line: 662, column: 9, scope: !1689)
!1735 = !DILocation(line: 663, column: 17, scope: !1689)
!1736 = !DILocation(line: 663, column: 27, scope: !1689)
!1737 = !DILocation(line: 663, column: 16, scope: !1689)
!1738 = !DILocation(line: 663, column: 9, scope: !1689)
!1739 = !DILocation(line: 649, column: 29, scope: !1689, atomGroup: 115, atomRank: 1)
!1740 = !DILocation(line: 650, column: 29, scope: !1689, atomGroup: 116, atomRank: 1)
!1741 = !DILocation(line: 651, column: 31, scope: !1689, atomGroup: 117, atomRank: 1)
!1742 = !DILocation(line: 652, column: 33, scope: !1689, atomGroup: 118, atomRank: 1)
!1743 = !DILocation(line: 653, column: 28, scope: !1689, atomGroup: 119, atomRank: 1)
!1744 = !DILocation(line: 654, column: 32, scope: !1689, atomGroup: 120, atomRank: 1)
!1745 = !DILocation(line: 655, column: 31, scope: !1689, atomGroup: 121, atomRank: 1)
!1746 = !DILocation(line: 656, column: 33, scope: !1689, atomGroup: 122, atomRank: 1)
!1747 = !DILocation(line: 657, column: 34, scope: !1689, atomGroup: 123, atomRank: 1)
!1748 = !DILocation(line: 658, column: 33, scope: !1689, atomGroup: 124, atomRank: 1)
!1749 = !DILocation(line: 659, column: 33, scope: !1689, atomGroup: 125, atomRank: 1)
!1750 = !DILocation(line: 665, column: 13, scope: !1684)
!1751 = !DILocation(line: 665, column: 23, scope: !1684)
!1752 = !DILocation(line: 665, column: 12, scope: !1684)
!1753 = !DILocation(line: 665, column: 5, scope: !1684)
!1754 = !DILocation(line: 666, column: 1, scope: !1684, atomGroup: 17, atomRank: 1)
