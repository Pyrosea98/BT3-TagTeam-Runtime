; ModuleID = '/src/src/battle/hud_a_d.c'
source_filename = "/src/src/battle/hud_a_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }

@gHudGauge = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_GsBeginMask() local_unnamed_addr #0 !dbg !89 {
  %1 = alloca [24 x i32], align 16, !DIAssignID !97
    #dbg_assign(i1 poison, !93, !DIExpression(), !97, ptr %1, !DIExpression(), !98)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !99
  store i32 268435461, ptr %1, align 16, !dbg !100, !DIAssignID !101
    #dbg_assign(i32 268435461, !93, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !101, ptr %1, !DIExpression(), !98)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !102
  store i32 0, ptr %2, align 4, !dbg !100, !DIAssignID !103
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !103, ptr %2, !DIExpression(), !98)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !102
  store i32 268435456, ptr %3, align 8, !dbg !100, !DIAssignID !104
    #dbg_assign(i32 268435456, !93, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !104, ptr %3, !DIExpression(), !98)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !102
  store i32 1342177285, ptr %4, align 4, !dbg !100, !DIAssignID !105
    #dbg_assign(i32 1342177285, !93, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !105, ptr %4, !DIExpression(), !98)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !102
  store i32 32772, ptr %5, align 16, !dbg !100, !DIAssignID !106
    #dbg_assign(i32 32772, !93, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !106, ptr %5, !DIExpression(), !98)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !102
  store i32 268435456, ptr %6, align 4, !dbg !100, !DIAssignID !107
    #dbg_assign(i32 268435456, !93, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !107, ptr %6, !DIExpression(), !98)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !102
  store i32 14, ptr %7, align 8, !dbg !100, !DIAssignID !108
    #dbg_assign(i32 14, !93, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !108, ptr %7, !DIExpression(), !98)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !102
  store i32 0, ptr %8, align 4, !dbg !100, !DIAssignID !109
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !109, ptr %8, !DIExpression(), !98)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !102
  store i32 212992, ptr %9, align 16, !dbg !100, !DIAssignID !110
    #dbg_assign(i32 212992, !93, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !110, ptr %9, !DIExpression(), !98)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !102
  store i32 0, ptr %10, align 4, !dbg !100, !DIAssignID !111
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !111, ptr %10, !DIExpression(), !98)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !102
  store i32 71, ptr %11, align 8, !dbg !100, !DIAssignID !112
    #dbg_assign(i32 71, !93, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !112, ptr %11, !DIExpression(), !98)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !102
  store i32 0, ptr %12, align 4, !dbg !100, !DIAssignID !113
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !113, ptr %12, !DIExpression(), !98)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !102
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !114
  %15 = and i32 %14, 1, !dbg !115
  %16 = icmp eq i32 %15, 0, !dbg !116
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !117
  store i32 %17, ptr %13, align 16, !dbg !100, !DIAssignID !118
    #dbg_assign(i32 %17, !93, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !118, ptr %13, !DIExpression(), !98)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !102
  store i32 16777215, ptr %18, align 4, !dbg !100, !DIAssignID !119
    #dbg_assign(i32 16777215, !93, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !119, ptr %18, !DIExpression(), !98)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !102
  store i32 77, ptr %19, align 8, !dbg !100, !DIAssignID !120
    #dbg_assign(i32 77, !93, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !120, ptr %19, !DIExpression(), !98)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !102
  store i32 0, ptr %20, align 4, !dbg !100, !DIAssignID !121
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !121, ptr %20, !DIExpression(), !98)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !102
  store i32 1, ptr %21, align 16, !dbg !100, !DIAssignID !122
    #dbg_assign(i32 1, !93, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !122, ptr %21, !DIExpression(), !98)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !102
  store i32 0, ptr %22, align 4, !dbg !100, !DIAssignID !123
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !123, ptr %22, !DIExpression(), !98)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !102
  store i32 75, ptr %23, align 8, !dbg !100, !DIAssignID !124
    #dbg_assign(i32 75, !93, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !124, ptr %23, !DIExpression(), !98)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !102
  store i32 0, ptr %24, align 4, !dbg !100, !DIAssignID !125
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !125, ptr %24, !DIExpression(), !98)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !102
  store i32 196623, ptr %25, align 16, !dbg !100, !DIAssignID !126
    #dbg_assign(i32 196623, !93, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !126, ptr %25, !DIExpression(), !98)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !102
  store i32 0, ptr %26, align 4, !dbg !100, !DIAssignID !127
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !127, ptr %26, !DIExpression(), !98)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !102
  store i32 72, ptr %27, align 8, !dbg !100, !DIAssignID !128
    #dbg_assign(i32 72, !93, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !128, ptr %27, !DIExpression(), !98)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !102
  store i32 0, ptr %28, align 4, !dbg !100, !DIAssignID !129
    #dbg_assign(i32 0, !93, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !129, ptr %28, !DIExpression(), !98)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 96) #4, !dbg !130
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !131
  ret void, !dbg !132
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !133 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_GsEndMask() local_unnamed_addr #0 !dbg !138 {
  %1 = alloca [24 x i32], align 16, !DIAssignID !141
    #dbg_assign(i1 poison, !140, !DIExpression(), !141, ptr %1, !DIExpression(), !142)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !143
  store i32 268435461, ptr %1, align 16, !dbg !144, !DIAssignID !145
    #dbg_assign(i32 268435461, !140, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !145, ptr %1, !DIExpression(), !142)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !146
  store i32 0, ptr %2, align 4, !dbg !144, !DIAssignID !147
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !147, ptr %2, !DIExpression(), !142)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !146
  store i32 268435456, ptr %3, align 8, !dbg !144, !DIAssignID !148
    #dbg_assign(i32 268435456, !140, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !148, ptr %3, !DIExpression(), !142)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !146
  store i32 1342177285, ptr %4, align 4, !dbg !144, !DIAssignID !149
    #dbg_assign(i32 1342177285, !140, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !149, ptr %4, !DIExpression(), !142)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !146
  store i32 32772, ptr %5, align 16, !dbg !144, !DIAssignID !150
    #dbg_assign(i32 32772, !140, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !150, ptr %5, !DIExpression(), !142)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !146
  store i32 268435456, ptr %6, align 4, !dbg !144, !DIAssignID !151
    #dbg_assign(i32 268435456, !140, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !151, ptr %6, !DIExpression(), !142)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !146
  store i32 14, ptr %7, align 8, !dbg !144, !DIAssignID !152
    #dbg_assign(i32 14, !140, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !152, ptr %7, !DIExpression(), !142)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !146
  store i32 0, ptr %8, align 4, !dbg !144, !DIAssignID !153
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !153, ptr %8, !DIExpression(), !142)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !146
  store i32 196608, ptr %9, align 16, !dbg !144, !DIAssignID !154
    #dbg_assign(i32 196608, !140, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !154, ptr %9, !DIExpression(), !142)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !146
  store i32 0, ptr %10, align 4, !dbg !144, !DIAssignID !155
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !155, ptr %10, !DIExpression(), !142)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !146
  store i32 71, ptr %11, align 8, !dbg !144, !DIAssignID !156
    #dbg_assign(i32 71, !140, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !156, ptr %11, !DIExpression(), !142)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !146
  store i32 0, ptr %12, align 4, !dbg !144, !DIAssignID !157
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !157, ptr %12, !DIExpression(), !142)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !146
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !158
  %15 = and i32 %14, 1, !dbg !159
  %16 = icmp eq i32 %15, 0, !dbg !160
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !161
  store i32 %17, ptr %13, align 16, !dbg !144, !DIAssignID !162
    #dbg_assign(i32 %17, !140, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !162, ptr %13, !DIExpression(), !142)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !146
  store i32 0, ptr %18, align 4, !dbg !144, !DIAssignID !163
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !163, ptr %18, !DIExpression(), !142)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !146
  store i32 77, ptr %19, align 8, !dbg !144, !DIAssignID !164
    #dbg_assign(i32 77, !140, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !164, ptr %19, !DIExpression(), !142)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !146
  store i32 0, ptr %20, align 4, !dbg !144, !DIAssignID !165
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !165, ptr %20, !DIExpression(), !142)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !146
  store i32 0, ptr %21, align 16, !dbg !144, !DIAssignID !166
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !166, ptr %21, !DIExpression(), !142)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !146
  store i32 0, ptr %22, align 4, !dbg !144, !DIAssignID !167
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !167, ptr %22, !DIExpression(), !142)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !146
  store i32 75, ptr %23, align 8, !dbg !144, !DIAssignID !168
    #dbg_assign(i32 75, !140, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !168, ptr %23, !DIExpression(), !142)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !146
  store i32 0, ptr %24, align 4, !dbg !144, !DIAssignID !169
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !169, ptr %24, !DIExpression(), !142)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !146
  store i32 196608, ptr %25, align 16, !dbg !144, !DIAssignID !170
    #dbg_assign(i32 196608, !140, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !170, ptr %25, !DIExpression(), !142)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !146
  store i32 0, ptr %26, align 4, !dbg !144, !DIAssignID !171
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !171, ptr %26, !DIExpression(), !142)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !146
  store i32 72, ptr %27, align 8, !dbg !144, !DIAssignID !172
    #dbg_assign(i32 72, !140, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !172, ptr %27, !DIExpression(), !142)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !146
  store i32 0, ptr %28, align 4, !dbg !144, !DIAssignID !173
    #dbg_assign(i32 0, !140, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !173, ptr %28, !DIExpression(), !142)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 96) #4, !dbg !174
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !175
  ret void, !dbg !176
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_GsBeginMask2() local_unnamed_addr #0 !dbg !177 {
  %1 = alloca [32 x i32], align 16, !DIAssignID !183
    #dbg_assign(i1 poison, !179, !DIExpression(), !183, ptr %1, !DIExpression(), !184)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !185
  store i32 268435463, ptr %1, align 16, !dbg !186, !DIAssignID !187
    #dbg_assign(i32 268435463, !179, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !187, ptr %1, !DIExpression(), !184)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !188
  store i32 0, ptr %2, align 4, !dbg !186, !DIAssignID !189
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !189, ptr %2, !DIExpression(), !184)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !188
  store i32 268435456, ptr %3, align 8, !dbg !186, !DIAssignID !190
    #dbg_assign(i32 268435456, !179, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !190, ptr %3, !DIExpression(), !184)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !188
  store i32 1342177287, ptr %4, align 4, !dbg !186, !DIAssignID !191
    #dbg_assign(i32 1342177287, !179, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !191, ptr %4, !DIExpression(), !184)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !188
  store i32 32774, ptr %5, align 16, !dbg !186, !DIAssignID !192
    #dbg_assign(i32 32774, !179, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !192, ptr %5, !DIExpression(), !184)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !188
  store i32 268435456, ptr %6, align 4, !dbg !186, !DIAssignID !193
    #dbg_assign(i32 268435456, !179, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !193, ptr %6, !DIExpression(), !184)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !188
  store i32 14, ptr %7, align 8, !dbg !186, !DIAssignID !194
    #dbg_assign(i32 14, !179, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !194, ptr %7, !DIExpression(), !184)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !188
  store i32 0, ptr %8, align 4, !dbg !186, !DIAssignID !195
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !195, ptr %8, !DIExpression(), !184)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !188
  store i32 72, ptr %9, align 16, !dbg !186, !DIAssignID !196
    #dbg_assign(i32 72, !179, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !196, ptr %9, !DIExpression(), !184)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !188
  store i32 0, ptr %10, align 4, !dbg !186, !DIAssignID !197
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !197, ptr %10, !DIExpression(), !184)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !188
  store i32 67, ptr %11, align 8, !dbg !186, !DIAssignID !198
    #dbg_assign(i32 67, !179, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !198, ptr %11, !DIExpression(), !184)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !188
  store i32 0, ptr %12, align 4, !dbg !186, !DIAssignID !199
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !199, ptr %12, !DIExpression(), !184)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !188
  store i32 245760, ptr %13, align 16, !dbg !186, !DIAssignID !200
    #dbg_assign(i32 245760, !179, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !200, ptr %13, !DIExpression(), !184)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !188
  store i32 0, ptr %14, align 4, !dbg !186, !DIAssignID !201
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !201, ptr %14, !DIExpression(), !184)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !188
  store i32 72, ptr %15, align 8, !dbg !186, !DIAssignID !202
    #dbg_assign(i32 72, !179, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !202, ptr %15, !DIExpression(), !184)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !188
  store i32 0, ptr %16, align 4, !dbg !186, !DIAssignID !203
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !203, ptr %16, !DIExpression(), !184)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !188
  store i32 198651, ptr %17, align 16, !dbg !186, !DIAssignID !204
    #dbg_assign(i32 198651, !179, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !204, ptr %17, !DIExpression(), !184)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !188
  store i32 0, ptr %18, align 4, !dbg !186, !DIAssignID !205
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !205, ptr %18, !DIExpression(), !184)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !188
  store i32 71, ptr %19, align 8, !dbg !186, !DIAssignID !206
    #dbg_assign(i32 71, !179, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !206, ptr %19, !DIExpression(), !184)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !188
  store i32 0, ptr %20, align 4, !dbg !186, !DIAssignID !207
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !207, ptr %20, !DIExpression(), !184)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !188
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !208
  %23 = and i32 %22, 1, !dbg !209
  %24 = icmp eq i32 %23, 0, !dbg !210
  %25 = select i1 %24, i32 524400, i32 524288, !dbg !211
  store i32 %25, ptr %21, align 16, !dbg !186, !DIAssignID !212
    #dbg_assign(i32 %25, !179, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !212, ptr %21, !DIExpression(), !184)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !188
  store i32 16777215, ptr %26, align 4, !dbg !186, !DIAssignID !213
    #dbg_assign(i32 16777215, !179, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !213, ptr %26, !DIExpression(), !184)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !188
  store i32 76, ptr %27, align 8, !dbg !186, !DIAssignID !214
    #dbg_assign(i32 76, !179, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !214, ptr %27, !DIExpression(), !184)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !188
  store i32 0, ptr %28, align 4, !dbg !186, !DIAssignID !215
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !215, ptr %28, !DIExpression(), !184)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !188
  store i32 1, ptr %29, align 16, !dbg !186, !DIAssignID !216
    #dbg_assign(i32 1, !179, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !216, ptr %29, !DIExpression(), !184)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !188
  store i32 0, ptr %30, align 4, !dbg !186, !DIAssignID !217
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !217, ptr %30, !DIExpression(), !184)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !188
  store i32 74, ptr %31, align 8, !dbg !186, !DIAssignID !218
    #dbg_assign(i32 74, !179, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !218, ptr %31, !DIExpression(), !184)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !188
  store i32 0, ptr %32, align 4, !dbg !186, !DIAssignID !219
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !219, ptr %32, !DIExpression(), !184)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !188
  store i32 1, ptr %33, align 16, !dbg !186, !DIAssignID !220
    #dbg_assign(i32 1, !179, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !220, ptr %33, !DIExpression(), !184)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !188
  store i32 0, ptr %34, align 4, !dbg !186, !DIAssignID !221
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !221, ptr %34, !DIExpression(), !184)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !188
  store i32 75, ptr %35, align 8, !dbg !186, !DIAssignID !222
    #dbg_assign(i32 75, !179, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !222, ptr %35, !DIExpression(), !184)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !188
  store i32 0, ptr %36, align 4, !dbg !186, !DIAssignID !223
    #dbg_assign(i32 0, !179, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !223, ptr %36, !DIExpression(), !184)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 128) #4, !dbg !224
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !225
  ret void, !dbg !226
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_GsEndMask2() local_unnamed_addr #0 !dbg !227 {
  %1 = alloca [32 x i32], align 16, !DIAssignID !230
    #dbg_assign(i1 poison, !229, !DIExpression(), !230, ptr %1, !DIExpression(), !231)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #3, !dbg !232
  store i32 268435463, ptr %1, align 16, !dbg !233, !DIAssignID !234
    #dbg_assign(i32 268435463, !229, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !234, ptr %1, !DIExpression(), !231)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !235
  store i32 0, ptr %2, align 4, !dbg !233, !DIAssignID !236
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !236, ptr %2, !DIExpression(), !231)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !235
  store i32 268435456, ptr %3, align 8, !dbg !233, !DIAssignID !237
    #dbg_assign(i32 268435456, !229, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !237, ptr %3, !DIExpression(), !231)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !235
  store i32 1342177287, ptr %4, align 4, !dbg !233, !DIAssignID !238
    #dbg_assign(i32 1342177287, !229, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !238, ptr %4, !DIExpression(), !231)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !235
  store i32 32774, ptr %5, align 16, !dbg !233, !DIAssignID !239
    #dbg_assign(i32 32774, !229, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !239, ptr %5, !DIExpression(), !231)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !235
  store i32 268435456, ptr %6, align 4, !dbg !233, !DIAssignID !240
    #dbg_assign(i32 268435456, !229, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !240, ptr %6, !DIExpression(), !231)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !235
  store i32 14, ptr %7, align 8, !dbg !233, !DIAssignID !241
    #dbg_assign(i32 14, !229, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !241, ptr %7, !DIExpression(), !231)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !235
  store i32 0, ptr %8, align 4, !dbg !233, !DIAssignID !242
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !242, ptr %8, !DIExpression(), !231)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !235
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !243
  %11 = and i32 %10, 1, !dbg !244
  %12 = icmp eq i32 %11, 0, !dbg !245
  %13 = select i1 %12, i32 524400, i32 524288, !dbg !246
  store i32 %13, ptr %9, align 16, !dbg !233, !DIAssignID !247
    #dbg_assign(i32 %13, !229, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !247, ptr %9, !DIExpression(), !231)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !235
  store i32 0, ptr %14, align 4, !dbg !233, !DIAssignID !248
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !248, ptr %14, !DIExpression(), !231)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !235
  store i32 77, ptr %15, align 8, !dbg !233, !DIAssignID !249
    #dbg_assign(i32 77, !229, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !249, ptr %15, !DIExpression(), !231)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !235
  store i32 0, ptr %16, align 4, !dbg !233, !DIAssignID !250
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !250, ptr %16, !DIExpression(), !231)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !235
  store i32 68, ptr %17, align 16, !dbg !233, !DIAssignID !251
    #dbg_assign(i32 68, !229, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !251, ptr %17, !DIExpression(), !231)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !235
  store i32 0, ptr %18, align 4, !dbg !233, !DIAssignID !252
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !252, ptr %18, !DIExpression(), !231)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !235
  store i32 67, ptr %19, align 8, !dbg !233, !DIAssignID !253
    #dbg_assign(i32 67, !229, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !253, ptr %19, !DIExpression(), !231)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !235
  store i32 0, ptr %20, align 4, !dbg !233, !DIAssignID !254
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !254, ptr %20, !DIExpression(), !231)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !235
  store i32 %13, ptr %21, align 16, !dbg !233, !DIAssignID !255
    #dbg_assign(i32 %13, !229, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !255, ptr %21, !DIExpression(), !231)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !235
  store i32 0, ptr %22, align 4, !dbg !233, !DIAssignID !256
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !256, ptr %22, !DIExpression(), !231)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !235
  store i32 76, ptr %23, align 8, !dbg !233, !DIAssignID !257
    #dbg_assign(i32 76, !229, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !257, ptr %23, !DIExpression(), !231)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !235
  store i32 0, ptr %24, align 4, !dbg !233, !DIAssignID !258
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !258, ptr %24, !DIExpression(), !231)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !235
  store i32 0, ptr %25, align 16, !dbg !233, !DIAssignID !259
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !259, ptr %25, !DIExpression(), !231)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !235
  store i32 0, ptr %26, align 4, !dbg !233, !DIAssignID !260
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !260, ptr %26, !DIExpression(), !231)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !235
  store i32 74, ptr %27, align 8, !dbg !233, !DIAssignID !261
    #dbg_assign(i32 74, !229, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !261, ptr %27, !DIExpression(), !231)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !235
  store i32 0, ptr %28, align 4, !dbg !233, !DIAssignID !262
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !262, ptr %28, !DIExpression(), !231)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !235
  store i32 0, ptr %29, align 16, !dbg !233, !DIAssignID !263
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !263, ptr %29, !DIExpression(), !231)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !235
  store i32 0, ptr %30, align 4, !dbg !233, !DIAssignID !264
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !264, ptr %30, !DIExpression(), !231)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !235
  store i32 75, ptr %31, align 8, !dbg !233, !DIAssignID !265
    #dbg_assign(i32 75, !229, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !265, ptr %31, !DIExpression(), !231)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !235
  store i32 0, ptr %32, align 4, !dbg !233, !DIAssignID !266
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !266, ptr %32, !DIExpression(), !231)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !235
  store i32 196608, ptr %33, align 16, !dbg !233, !DIAssignID !267
    #dbg_assign(i32 196608, !229, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !267, ptr %33, !DIExpression(), !231)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !235
  store i32 0, ptr %34, align 4, !dbg !233, !DIAssignID !268
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !268, ptr %34, !DIExpression(), !231)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !235
  store i32 72, ptr %35, align 8, !dbg !233, !DIAssignID !269
    #dbg_assign(i32 72, !229, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !269, ptr %35, !DIExpression(), !231)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !235
  store i32 0, ptr %36, align 4, !dbg !233, !DIAssignID !270
    #dbg_assign(i32 0, !229, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !270, ptr %36, !DIExpression(), !231)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 128) #4, !dbg !271
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #3, !dbg !272
  ret void, !dbg !273
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudGauge_UpdateHp() local_unnamed_addr #0 !dbg !274 {
  %1 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !284
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !285
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !286
    #dbg_value(i32 %3, !278, !DIExpression(), !287)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !288
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %3, !dbg !289
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !289
  %7 = srem i32 %6, 10000, !dbg !290
    #dbg_value(i32 %7, !279, !DIExpression(), !287)
  %8 = sdiv i32 %6, 10000, !dbg !291
    #dbg_value(i32 %8, !280, !DIExpression(), !287)
  %9 = icmp eq i32 %7, 0, !dbg !292
  %10 = add i32 %6, -10000
  %11 = icmp ult i32 %10, -19999
  %12 = and i1 %9, %11, !dbg !294
  %13 = sext i1 %12 to i32, !dbg !294
  %14 = add nsw i32 %8, %13, !dbg !294
    #dbg_value(i32 %14, !280, !DIExpression(), !287)
    #dbg_value(i32 poison, !279, !DIExpression(), !287)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !295
  %16 = getelementptr inbounds i32, ptr addrspace(271) %15, i32 %3, !dbg !297
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !297
  %18 = icmp eq i32 %6, %17, !dbg !298
  br i1 %18, label %44, label %19, !dbg !299

19:                                               ; preds = %0
  %20 = select i1 %12, i32 10000, i32 %7, !dbg !294
    #dbg_value(i32 %20, !279, !DIExpression(), !287)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !300
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !300
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 168, !dbg !302
    #dbg_value(ptr addrspace(271) %23, !277, !DIExpression(), !287)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 140, !dbg !303
    #dbg_value(ptr addrspace(271) %24, !276, !DIExpression(), !287)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 148, !dbg !304
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 176, !dbg !305
  %27 = load i64, ptr addrspace(271) %26, align 4, !dbg !306
  store i64 %27, ptr addrspace(271) %25, align 4, !dbg !306
  %28 = mul nsw i32 %20, 160, !dbg !307
  %29 = sdiv i32 %28, 10000, !dbg !308
    #dbg_value(i32 %29, !283, !DIExpression(), !287)
  %30 = icmp slt i32 %20, 188, !dbg !309
  %31 = icmp ne i32 %20, 0
  %32 = and i1 %30, %31, !dbg !311
  br i1 %32, label %33, label %38, !dbg !311

33:                                               ; preds = %19
  %34 = load i32, ptr addrspace(271) %16, align 4, !dbg !312
  %35 = icmp ne i32 %34, 0, !dbg !313
  %36 = icmp eq i32 %14, 0
  %37 = select i1 %35, i1 %36, i1 false, !dbg !314
  br i1 %37, label %39, label %38, !dbg !314

38:                                               ; preds = %33, %19
  br label %39

39:                                               ; preds = %33, %38
  %40 = phi i32 [ %29, %38 ], [ 3, %33 ]
  %41 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !315
  tail call void @HudSprite_Move(ptr noundef %41, i32 noundef %40, i32 noundef 0) #4, !dbg !315
  %42 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !316
  %43 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !317
  tail call void @HudSprite_Show(ptr noundef %43, i32 noundef 1) #4, !dbg !318
  tail call void @HudSprite_Show(ptr noundef %42, i32 noundef 1) #4, !dbg !319
  br label %51, !dbg !320

44:                                               ; preds = %0
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !321
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !321
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 140, !dbg !323
    #dbg_value(ptr addrspace(271) %47, !277, !DIExpression(), !287)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 168, !dbg !324
    #dbg_value(ptr addrspace(271) %48, !276, !DIExpression(), !287)
  %49 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !325
  tail call void @HudSprite_Show(ptr noundef %49, i32 noundef 0) #4, !dbg !326
  %50 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !327
  tail call void @HudSprite_Show(ptr noundef %50, i32 noundef 0) #4, !dbg !328
  br label %51

51:                                               ; preds = %44, %39
  %52 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !329
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 48, !dbg !330
  %54 = getelementptr inbounds i32, ptr addrspace(271) %53, i32 %3, !dbg !329
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !329
  %56 = srem i32 %55, 10000, !dbg !331
    #dbg_value(i32 %56, !281, !DIExpression(), !287)
  %57 = sdiv i32 %55, 10000, !dbg !332
    #dbg_value(i32 %57, !282, !DIExpression(), !287)
  %58 = icmp eq i32 %56, 0, !dbg !333
  %59 = add i32 %55, -10000
  %60 = icmp ult i32 %59, -19999
  %61 = and i1 %58, %60, !dbg !335
  %62 = select i1 %61, i32 10000, i32 %56, !dbg !335
  %63 = sext i1 %61 to i32, !dbg !335
  %64 = add nsw i32 %57, %63, !dbg !335
    #dbg_value(i32 %64, !282, !DIExpression(), !287)
    #dbg_value(i32 %62, !281, !DIExpression(), !287)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !336
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !336
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 224, !dbg !337
    #dbg_value(ptr addrspace(271) %67, !277, !DIExpression(), !287)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 196, !dbg !338
    #dbg_value(ptr addrspace(271) %68, !276, !DIExpression(), !287)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 204, !dbg !339
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 232, !dbg !340
  %71 = load i64, ptr addrspace(271) %70, align 4, !dbg !341
  store i64 %71, ptr addrspace(271) %69, align 4, !dbg !341
  %72 = mul nsw i32 %62, 160, !dbg !342
  %73 = sdiv i32 %72, 10000, !dbg !343
    #dbg_value(i32 %73, !283, !DIExpression(), !287)
  %74 = icmp slt i32 %64, %14, !dbg !344
  %75 = select i1 %74, i32 0, i32 %73, !dbg !346
    #dbg_value(i32 %75, !283, !DIExpression(), !287)
  %76 = icmp slt i32 %75, 3, !dbg !347
  %77 = icmp ne i32 %62, 0
  %78 = and i1 %77, %76, !dbg !349
  %79 = icmp eq i32 %14, 0
  %80 = select i1 %78, i1 %79, i1 false, !dbg !349
  %81 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !350
  %82 = select i1 %80, i32 3, i32 %75
  tail call void @HudSprite_Move(ptr noundef %81, i32 noundef %82, i32 noundef 0) #4, !dbg !350
  %83 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !351
  %84 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !352
  tail call void @HudSprite_Show(ptr noundef %84, i32 noundef 1) #4, !dbg !353
  tail call void @HudSprite_Show(ptr noundef %83, i32 noundef 1) #4, !dbg !354
  %85 = icmp sgt i32 %14, 6, !dbg !355
  br i1 %85, label %91, label %86, !dbg !357

86:                                               ; preds = %51
  %87 = icmp sgt i32 %14, 1, !dbg !358
  br i1 %87, label %91, label %88, !dbg !360

88:                                               ; preds = %86
  %89 = icmp eq i32 %14, 1, !dbg !361
  %90 = select i1 %89, i32 4, i32 3
  br label %91

91:                                               ; preds = %88, %86, %51
  %92 = phi i32 [ 5, %51 ], [ 1, %86 ], [ %90, %88 ]
  tail call void @HudSprite_SetTex(ptr noundef %84, i32 noundef 8, i32 noundef %92) #4, !dbg !363
  %93 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !364
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !365
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !365
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 112, !dbg !364
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !366
  tail call void @HudSprite_Show(ptr noundef %97, i32 noundef 1) #4, !dbg !367
  %98 = icmp eq i32 %14, %64, !dbg !368
  %99 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !370
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 4, !dbg !370
  %101 = load ptr addrspace(271), ptr addrspace(271) %100, align 4, !dbg !370
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 28, !dbg !370
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !370
  br i1 %98, label %104, label %115, !dbg !371

104:                                              ; preds = %91
  tail call void @HudSprite_Show(ptr noundef %103, i32 noundef 0) #4, !dbg !372
  %105 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !374
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 4, !dbg !375
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !375
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 56, !dbg !374
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !376
  tail call void @HudSprite_Show(ptr noundef %109, i32 noundef 0) #4, !dbg !377
  %110 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !378
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 4, !dbg !379
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !379
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 84, !dbg !378
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !380
  tail call void @HudSprite_Show(ptr noundef %114, i32 noundef 1) #4, !dbg !381
  br label %137, !dbg !382

115:                                              ; preds = %91
  tail call void @HudSprite_Show(ptr noundef %103, i32 noundef 1) #4, !dbg !383
  %116 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !385
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 4, !dbg !386
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !386
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 56, !dbg !385
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !387
  tail call void @HudSprite_Show(ptr noundef %120, i32 noundef 1) #4, !dbg !388
  %121 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !389
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 4, !dbg !390
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !390
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 84, !dbg !389
  %125 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !391
  tail call void @HudSprite_Show(ptr noundef %125, i32 noundef 1) #4, !dbg !392
  %126 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !393
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 4, !dbg !394
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !394
    #dbg_value(ptr addrspace(271) %128, !276, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !287)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 64, !dbg !395
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 92, !dbg !396
  %131 = load i64, ptr addrspace(271) %130, align 4, !dbg !397
  store i64 %131, ptr addrspace(271) %129, align 4, !dbg !397
  %132 = add nsw i32 %64, 1, !dbg !398
  %133 = icmp eq i32 %14, %132, !dbg !400
  br i1 %133, label %134, label %137, !dbg !401

134:                                              ; preds = %115
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 56, !dbg !402
    #dbg_value(ptr addrspace(271) %135, !276, !DIExpression(), !287)
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !403
  tail call void @HudSprite_Move(ptr noundef %136, i32 noundef %73, i32 noundef 0) #4, !dbg !405
  br label %137, !dbg !406

137:                                              ; preds = %115, %134, %104
  %138 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !407
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 4, !dbg !408
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !408
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 84, !dbg !409
    #dbg_value(ptr addrspace(271) %141, !276, !DIExpression(), !287)
  %142 = icmp sgt i32 %14, 7, !dbg !410
  br i1 %142, label %143, label %145, !dbg !412

143:                                              ; preds = %137
  %144 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !413
  tail call void @HudSprite_SetTex(ptr noundef %144, i32 noundef 8, i32 noundef 5) #4, !dbg !415
  br label %163, !dbg !416

145:                                              ; preds = %137
  %146 = icmp sgt i32 %14, 2, !dbg !417
  br i1 %146, label %147, label %149, !dbg !419

147:                                              ; preds = %145
  %148 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !420
  tail call void @HudSprite_SetTex(ptr noundef %148, i32 noundef 8, i32 noundef 1) #4, !dbg !422
  br label %163, !dbg !423

149:                                              ; preds = %145
  %150 = icmp eq i32 %14, 2, !dbg !424
  br i1 %150, label %151, label %153, !dbg !426

151:                                              ; preds = %149
  %152 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !427
  tail call void @HudSprite_SetTex(ptr noundef %152, i32 noundef 8, i32 noundef 4) #4, !dbg !429
  br label %163, !dbg !430

153:                                              ; preds = %149
  %154 = icmp sgt i32 %14, 0, !dbg !431
  %155 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !433
  br i1 %154, label %156, label %157, !dbg !434

156:                                              ; preds = %153
  tail call void @HudSprite_SetTex(ptr noundef %155, i32 noundef 8, i32 noundef 3) #4, !dbg !435
  br label %163, !dbg !437

157:                                              ; preds = %153
  tail call void @HudSprite_Show(ptr noundef %155, i32 noundef 0) #4, !dbg !438
  %158 = load ptr addrspace(271), ptr @gHudGauge, align 4, !dbg !440
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 4, !dbg !441
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !441
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 112, !dbg !440
  %162 = addrspacecast ptr addrspace(271) %161 to ptr, !dbg !442
  tail call void @HudSprite_Show(ptr noundef %162, i32 noundef 0) #4, !dbg !443
  br label %163

163:                                              ; preds = %147, %156, %157, %151, %143
  ret void, !dbg !444
}

; Function Attrs: noimplicitfloat
declare !dbg !445 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !449 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !452 dso_local void @HudSprite_SetTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!81, !82, !83, !84, !85, !86, !87}
!llvm.ident = !{!88}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHudGauge", scope: !2, file: !9, line: 16, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/hud_a_d.c", directory: "/src")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!8 = !{!0}
!9 = !DIFile(filename: "src/battle/hud_a_d.c", directory: "/src")
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudGauge", file: !12, line: 163, baseType: !13)
!12 = !DIFile(filename: "include/battle/hud_a.h", directory: "/src")
!13 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudGauge", file: !12, line: 154, size: 448, elements: !14)
!14 = !{!15, !43, !68, !72, !73, !77}
!15 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !13, file: !12, line: 155, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudRes", file: !12, line: 51, baseType: !18)
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudRes", file: !12, line: 47, size: 160, elements: !19)
!19 = !{!20, !23, !27}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !18, file: !12, line: 48, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !22)
!22 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !18, file: !12, line: 49, baseType: !24, size: 96, offset: 32)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 3)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !18, file: !12, line: 50, baseType: !28, size: 32, offset: 128)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudTex", file: !12, line: 44, baseType: !30)
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudTex", file: !12, line: 40, size: 512, elements: !31)
!31 = !{!32, !38, !39}
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !30, file: !12, line: 41, baseType: !33, size: 320)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 320, elements: !36)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !35)
!35 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!36 = !{!37}
!37 = !DISubrange(count: 40)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !30, file: !12, line: 42, baseType: !21, size: 32, offset: 320)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !30, file: !12, line: 43, baseType: !40, size: 160, offset: 352)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 160, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 20)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "sprites", scope: !13, file: !12, line: 156, baseType: !44, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudSprite", file: !12, line: 37, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudSprite", file: !12, line: 29, size: 224, elements: !47)
!47 = !{!48, !51, !54, !55, !63, !64, !65, !66, !67}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !46, file: !12, line: 30, baseType: !49, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !50)
!50 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !46, file: !12, line: 31, baseType: !52, size: 16, offset: 32)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !53)
!53 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !46, file: !12, line: 32, baseType: !52, size: 16, offset: 48)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !46, file: !12, line: 33, baseType: !56, size: 64, offset: 64)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudRect", file: !12, line: 26, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudRect", file: !12, line: 21, size: 64, elements: !58)
!58 = !{!59, !60, !61, !62}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !57, file: !12, line: 22, baseType: !52, size: 16)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !57, file: !12, line: 23, baseType: !52, size: 16, offset: 16)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !57, file: !12, line: 24, baseType: !52, size: 16, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !57, file: !12, line: 25, baseType: !52, size: 16, offset: 48)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !46, file: !12, line: 35, baseType: !56, size: 64, offset: 128)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !46, file: !12, line: 36, baseType: !34, size: 8, offset: 192)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !46, file: !12, line: 36, baseType: !34, size: 8, offset: 200)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !46, file: !12, line: 36, baseType: !34, size: 8, offset: 208)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !46, file: !12, line: 36, baseType: !34, size: 8, offset: 216)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !13, file: !12, line: 157, baseType: !69, size: 224, offset: 64)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 224, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 28)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !13, file: !12, line: 158, baseType: !21, size: 32, offset: 288)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "hpShown", scope: !13, file: !12, line: 159, baseType: !74, size: 64, offset: 320)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 2)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !13, file: !12, line: 162, baseType: !78, size: 64, offset: 384)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !13, file: !12, line: 160, size: 64, elements: !79)
!79 = !{!80}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !78, file: !12, line: 161, baseType: !74, size: 64)
!81 = !{i32 7, !"Dwarf Version", i32 4}
!82 = !{i32 2, !"Debug Info Version", i32 3}
!83 = !{i32 1, !"wchar_size", i32 2}
!84 = !{i32 8, !"PIC Level", i32 2}
!85 = !{i32 7, !"uwtable", i32 2}
!86 = !{i32 1, !"MaxTLSAlign", i32 65536}
!87 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!88 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!89 = distinct !DISubprogram(name: "HudGauge_GsBeginMask", scope: !9, file: !9, line: 19, type: !90, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !92, keyInstructions: true)
!90 = !DISubroutineType(types: !91)
!91 = !{null}
!92 = !{!93}
!93 = !DILocalVariable(name: "pkt", scope: !89, file: !9, line: 20, type: !94)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 768, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 24)
!97 = distinct !DIAssignID()
!98 = !DILocation(line: 0, scope: !89)
!99 = !DILocation(line: 20, column: 5, scope: !89)
!100 = !DILocation(line: 20, column: 19, scope: !89, atomGroup: 1, atomRank: 1)
!101 = distinct !DIAssignID()
!102 = !DILocation(line: 20, column: 19, scope: !89)
!103 = distinct !DIAssignID()
!104 = distinct !DIAssignID()
!105 = distinct !DIAssignID()
!106 = distinct !DIAssignID()
!107 = distinct !DIAssignID()
!108 = distinct !DIAssignID()
!109 = distinct !DIAssignID()
!110 = distinct !DIAssignID()
!111 = distinct !DIAssignID()
!112 = distinct !DIAssignID()
!113 = distinct !DIAssignID()
!114 = !DILocation(line: 24, column: 17, scope: !89)
!115 = !DILocation(line: 24, column: 23, scope: !89)
!116 = !DILocation(line: 24, column: 10, scope: !89)
!117 = !DILocation(line: 24, column: 10, scope: !89, atomGroup: 1, atomRank: 3)
!118 = distinct !DIAssignID()
!119 = distinct !DIAssignID()
!120 = distinct !DIAssignID()
!121 = distinct !DIAssignID()
!122 = distinct !DIAssignID()
!123 = distinct !DIAssignID()
!124 = distinct !DIAssignID()
!125 = distinct !DIAssignID()
!126 = distinct !DIAssignID()
!127 = distinct !DIAssignID()
!128 = distinct !DIAssignID()
!129 = distinct !DIAssignID()
!130 = !DILocation(line: 29, column: 5, scope: !89)
!131 = !DILocation(line: 30, column: 1, scope: !89)
!132 = !DILocation(line: 30, column: 1, scope: !89, atomGroup: 2, atomRank: 1)
!133 = !DISubprogram(name: "Dma_AddData", scope: !134, file: !134, line: 120, type: !135, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!134 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!135 = !DISubroutineType(types: !136)
!136 = !{null, !137, !21}
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!138 = distinct !DISubprogram(name: "HudGauge_GsEndMask", scope: !9, file: !9, line: 33, type: !90, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !139, keyInstructions: true)
!139 = !{!140}
!140 = !DILocalVariable(name: "pkt", scope: !138, file: !9, line: 34, type: !94)
!141 = distinct !DIAssignID()
!142 = !DILocation(line: 0, scope: !138)
!143 = !DILocation(line: 34, column: 5, scope: !138)
!144 = !DILocation(line: 34, column: 19, scope: !138, atomGroup: 1, atomRank: 1)
!145 = distinct !DIAssignID()
!146 = !DILocation(line: 34, column: 19, scope: !138)
!147 = distinct !DIAssignID()
!148 = distinct !DIAssignID()
!149 = distinct !DIAssignID()
!150 = distinct !DIAssignID()
!151 = distinct !DIAssignID()
!152 = distinct !DIAssignID()
!153 = distinct !DIAssignID()
!154 = distinct !DIAssignID()
!155 = distinct !DIAssignID()
!156 = distinct !DIAssignID()
!157 = distinct !DIAssignID()
!158 = !DILocation(line: 38, column: 17, scope: !138)
!159 = !DILocation(line: 38, column: 23, scope: !138)
!160 = !DILocation(line: 38, column: 10, scope: !138)
!161 = !DILocation(line: 38, column: 10, scope: !138, atomGroup: 1, atomRank: 3)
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
!172 = distinct !DIAssignID()
!173 = distinct !DIAssignID()
!174 = !DILocation(line: 43, column: 5, scope: !138)
!175 = !DILocation(line: 44, column: 1, scope: !138)
!176 = !DILocation(line: 44, column: 1, scope: !138, atomGroup: 2, atomRank: 1)
!177 = distinct !DISubprogram(name: "HudGauge_GsBeginMask2", scope: !9, file: !9, line: 48, type: !90, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !178, keyInstructions: true)
!178 = !{!179}
!179 = !DILocalVariable(name: "pkt", scope: !177, file: !9, line: 49, type: !180)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 1024, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 32)
!183 = distinct !DIAssignID()
!184 = !DILocation(line: 0, scope: !177)
!185 = !DILocation(line: 49, column: 5, scope: !177)
!186 = !DILocation(line: 49, column: 19, scope: !177, atomGroup: 1, atomRank: 1)
!187 = distinct !DIAssignID()
!188 = !DILocation(line: 49, column: 19, scope: !177)
!189 = distinct !DIAssignID()
!190 = distinct !DIAssignID()
!191 = distinct !DIAssignID()
!192 = distinct !DIAssignID()
!193 = distinct !DIAssignID()
!194 = distinct !DIAssignID()
!195 = distinct !DIAssignID()
!196 = distinct !DIAssignID()
!197 = distinct !DIAssignID()
!198 = distinct !DIAssignID()
!199 = distinct !DIAssignID()
!200 = distinct !DIAssignID()
!201 = distinct !DIAssignID()
!202 = distinct !DIAssignID()
!203 = distinct !DIAssignID()
!204 = distinct !DIAssignID()
!205 = distinct !DIAssignID()
!206 = distinct !DIAssignID()
!207 = distinct !DIAssignID()
!208 = !DILocation(line: 55, column: 17, scope: !177)
!209 = !DILocation(line: 55, column: 23, scope: !177)
!210 = !DILocation(line: 55, column: 10, scope: !177)
!211 = !DILocation(line: 55, column: 10, scope: !177, atomGroup: 1, atomRank: 3)
!212 = distinct !DIAssignID()
!213 = distinct !DIAssignID()
!214 = distinct !DIAssignID()
!215 = distinct !DIAssignID()
!216 = distinct !DIAssignID()
!217 = distinct !DIAssignID()
!218 = distinct !DIAssignID()
!219 = distinct !DIAssignID()
!220 = distinct !DIAssignID()
!221 = distinct !DIAssignID()
!222 = distinct !DIAssignID()
!223 = distinct !DIAssignID()
!224 = !DILocation(line: 60, column: 5, scope: !177)
!225 = !DILocation(line: 61, column: 1, scope: !177)
!226 = !DILocation(line: 61, column: 1, scope: !177, atomGroup: 2, atomRank: 1)
!227 = distinct !DISubprogram(name: "HudGauge_GsEndMask2", scope: !9, file: !9, line: 64, type: !90, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !228, keyInstructions: true)
!228 = !{!229}
!229 = !DILocalVariable(name: "pkt", scope: !227, file: !9, line: 65, type: !180)
!230 = distinct !DIAssignID()
!231 = !DILocation(line: 0, scope: !227)
!232 = !DILocation(line: 65, column: 5, scope: !227)
!233 = !DILocation(line: 65, column: 19, scope: !227, atomGroup: 1, atomRank: 1)
!234 = distinct !DIAssignID()
!235 = !DILocation(line: 65, column: 19, scope: !227)
!236 = distinct !DIAssignID()
!237 = distinct !DIAssignID()
!238 = distinct !DIAssignID()
!239 = distinct !DIAssignID()
!240 = distinct !DIAssignID()
!241 = distinct !DIAssignID()
!242 = distinct !DIAssignID()
!243 = !DILocation(line: 68, column: 17, scope: !227)
!244 = !DILocation(line: 68, column: 23, scope: !227)
!245 = !DILocation(line: 68, column: 10, scope: !227)
!246 = !DILocation(line: 68, column: 10, scope: !227, atomGroup: 1, atomRank: 3)
!247 = distinct !DIAssignID()
!248 = distinct !DIAssignID()
!249 = distinct !DIAssignID()
!250 = distinct !DIAssignID()
!251 = distinct !DIAssignID()
!252 = distinct !DIAssignID()
!253 = distinct !DIAssignID()
!254 = distinct !DIAssignID()
!255 = distinct !DIAssignID()
!256 = distinct !DIAssignID()
!257 = distinct !DIAssignID()
!258 = distinct !DIAssignID()
!259 = distinct !DIAssignID()
!260 = distinct !DIAssignID()
!261 = distinct !DIAssignID()
!262 = distinct !DIAssignID()
!263 = distinct !DIAssignID()
!264 = distinct !DIAssignID()
!265 = distinct !DIAssignID()
!266 = distinct !DIAssignID()
!267 = distinct !DIAssignID()
!268 = distinct !DIAssignID()
!269 = distinct !DIAssignID()
!270 = distinct !DIAssignID()
!271 = !DILocation(line: 76, column: 5, scope: !227)
!272 = !DILocation(line: 77, column: 1, scope: !227)
!273 = !DILocation(line: 77, column: 1, scope: !227, atomGroup: 2, atomRank: 1)
!274 = distinct !DISubprogram(name: "HudGauge_UpdateHp", scope: !9, file: !9, line: 81, type: !90, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !275, keyInstructions: true)
!275 = !{!276, !277, !278, !279, !280, !281, !282, !283}
!276 = !DILocalVariable(name: "bar", scope: !274, file: !9, line: 82, type: !44)
!277 = !DILocalVariable(name: "tip", scope: !274, file: !9, line: 83, type: !44)
!278 = !DILocalVariable(name: "side", scope: !274, file: !9, line: 84, type: !21)
!279 = !DILocalVariable(name: "rem", scope: !274, file: !9, line: 85, type: !21)
!280 = !DILocalVariable(name: "bars", scope: !274, file: !9, line: 86, type: !21)
!281 = !DILocalVariable(name: "rem2", scope: !274, file: !9, line: 87, type: !21)
!282 = !DILocalVariable(name: "bars2", scope: !274, file: !9, line: 88, type: !21)
!283 = !DILocalVariable(name: "w", scope: !274, file: !9, line: 89, type: !21)
!284 = !DILocation(line: 84, column: 16, scope: !274)
!285 = !DILocation(line: 84, column: 27, scope: !274)
!286 = !DILocation(line: 84, column: 27, scope: !274, atomGroup: 1, atomRank: 2)
!287 = !DILocation(line: 0, scope: !274)
!288 = !DILocation(line: 91, column: 22, scope: !274)
!289 = !DILocation(line: 91, column: 11, scope: !274)
!290 = !DILocation(line: 91, column: 36, scope: !274, atomGroup: 2, atomRank: 2)
!291 = !DILocation(line: 92, column: 37, scope: !274, atomGroup: 3, atomRank: 2)
!292 = !DILocation(line: 93, column: 13, scope: !293, atomGroup: 4, atomRank: 2)
!293 = distinct !DILexicalBlock(scope: !274, file: !9, line: 93, column: 9)
!294 = !DILocation(line: 93, column: 18, scope: !293, atomGroup: 4, atomRank: 1)
!295 = !DILocation(line: 97, column: 48, scope: !296)
!296 = distinct !DILexicalBlock(scope: !274, file: !9, line: 97, column: 9)
!297 = !DILocation(line: 97, column: 37, scope: !296)
!298 = !DILocation(line: 97, column: 34, scope: !296, atomGroup: 8, atomRank: 2)
!299 = !DILocation(line: 97, column: 34, scope: !296, atomGroup: 8, atomRank: 1)
!300 = !DILocation(line: 98, column: 27, scope: !301)
!301 = distinct !DILexicalBlock(scope: !296, file: !9, line: 97, column: 62)
!302 = !DILocation(line: 98, column: 16, scope: !301, atomGroup: 9, atomRank: 2)
!303 = !DILocation(line: 99, column: 16, scope: !301, atomGroup: 10, atomRank: 2)
!304 = !DILocation(line: 100, column: 14, scope: !301)
!305 = !DILocation(line: 100, column: 25, scope: !301)
!306 = !DILocation(line: 100, column: 25, scope: !301, atomGroup: 11, atomRank: 1)
!307 = !DILocation(line: 101, column: 17, scope: !301)
!308 = !DILocation(line: 101, column: 23, scope: !301, atomGroup: 12, atomRank: 2)
!309 = !DILocation(line: 102, column: 15, scope: !310, atomGroup: 13, atomRank: 2)
!310 = distinct !DILexicalBlock(scope: !301, file: !9, line: 102, column: 13)
!311 = !DILocation(line: 102, column: 19, scope: !310, atomGroup: 13, atomRank: 1)
!312 = !DILocation(line: 102, column: 34, scope: !310)
!313 = !DILocation(line: 102, column: 58, scope: !310, atomGroup: 15, atomRank: 2)
!314 = !DILocation(line: 102, column: 63, scope: !310, atomGroup: 15, atomRank: 1)
!315 = !DILocation(line: 0, scope: !310)
!316 = !DILocation(line: 108, column: 24, scope: !301)
!317 = !DILocation(line: 107, column: 24, scope: !301)
!318 = !DILocation(line: 107, column: 9, scope: !301)
!319 = !DILocation(line: 108, column: 9, scope: !301)
!320 = !DILocation(line: 109, column: 5, scope: !301)
!321 = !DILocation(line: 110, column: 27, scope: !322)
!322 = distinct !DILexicalBlock(scope: !296, file: !9, line: 109, column: 12)
!323 = !DILocation(line: 110, column: 16, scope: !322, atomGroup: 17, atomRank: 2)
!324 = !DILocation(line: 111, column: 16, scope: !322, atomGroup: 18, atomRank: 2)
!325 = !DILocation(line: 112, column: 24, scope: !322)
!326 = !DILocation(line: 112, column: 9, scope: !322)
!327 = !DILocation(line: 113, column: 24, scope: !322)
!328 = !DILocation(line: 113, column: 9, scope: !322)
!329 = !DILocation(line: 116, column: 12, scope: !274)
!330 = !DILocation(line: 116, column: 23, scope: !274)
!331 = !DILocation(line: 116, column: 36, scope: !274, atomGroup: 19, atomRank: 2)
!332 = !DILocation(line: 117, column: 37, scope: !274, atomGroup: 20, atomRank: 2)
!333 = !DILocation(line: 118, column: 14, scope: !334, atomGroup: 21, atomRank: 2)
!334 = distinct !DILexicalBlock(scope: !274, file: !9, line: 118, column: 9)
!335 = !DILocation(line: 118, column: 19, scope: !334, atomGroup: 21, atomRank: 1)
!336 = !DILocation(line: 122, column: 23, scope: !274)
!337 = !DILocation(line: 122, column: 12, scope: !274, atomGroup: 25, atomRank: 2)
!338 = !DILocation(line: 123, column: 12, scope: !274, atomGroup: 26, atomRank: 2)
!339 = !DILocation(line: 124, column: 10, scope: !274)
!340 = !DILocation(line: 124, column: 21, scope: !274)
!341 = !DILocation(line: 124, column: 21, scope: !274, atomGroup: 27, atomRank: 1)
!342 = !DILocation(line: 125, column: 14, scope: !274)
!343 = !DILocation(line: 125, column: 20, scope: !274, atomGroup: 28, atomRank: 2)
!344 = !DILocation(line: 126, column: 15, scope: !345, atomGroup: 29, atomRank: 2)
!345 = distinct !DILexicalBlock(scope: !274, file: !9, line: 126, column: 9)
!346 = !DILocation(line: 126, column: 15, scope: !345, atomGroup: 29, atomRank: 1)
!347 = !DILocation(line: 129, column: 11, scope: !348, atomGroup: 31, atomRank: 2)
!348 = distinct !DILexicalBlock(scope: !274, file: !9, line: 129, column: 9)
!349 = !DILocation(line: 129, column: 15, scope: !348, atomGroup: 31, atomRank: 1)
!350 = !DILocation(line: 0, scope: !348)
!351 = !DILocation(line: 135, column: 20, scope: !274)
!352 = !DILocation(line: 134, column: 20, scope: !274)
!353 = !DILocation(line: 134, column: 5, scope: !274)
!354 = !DILocation(line: 135, column: 5, scope: !274)
!355 = !DILocation(line: 136, column: 14, scope: !356, atomGroup: 34, atomRank: 2)
!356 = distinct !DILexicalBlock(scope: !274, file: !9, line: 136, column: 9)
!357 = !DILocation(line: 136, column: 14, scope: !356, atomGroup: 34, atomRank: 1)
!358 = !DILocation(line: 138, column: 21, scope: !359, atomGroup: 35, atomRank: 2)
!359 = distinct !DILexicalBlock(scope: !356, file: !9, line: 138, column: 16)
!360 = !DILocation(line: 138, column: 21, scope: !359, atomGroup: 35, atomRank: 1)
!361 = !DILocation(line: 140, column: 21, scope: !362, atomGroup: 36, atomRank: 2)
!362 = distinct !DILexicalBlock(scope: !359, file: !9, line: 140, column: 16)
!363 = !DILocation(line: 0, scope: !356)
!364 = !DILocation(line: 145, column: 21, scope: !274)
!365 = !DILocation(line: 145, column: 32, scope: !274)
!366 = !DILocation(line: 145, column: 20, scope: !274)
!367 = !DILocation(line: 145, column: 5, scope: !274)
!368 = !DILocation(line: 146, column: 14, scope: !369, atomGroup: 37, atomRank: 2)
!369 = distinct !DILexicalBlock(scope: !274, file: !9, line: 146, column: 9)
!370 = !DILocation(line: 0, scope: !369)
!371 = !DILocation(line: 146, column: 14, scope: !369, atomGroup: 37, atomRank: 1)
!372 = !DILocation(line: 147, column: 9, scope: !373)
!373 = distinct !DILexicalBlock(scope: !369, file: !9, line: 146, column: 24)
!374 = !DILocation(line: 148, column: 25, scope: !373)
!375 = !DILocation(line: 148, column: 36, scope: !373)
!376 = !DILocation(line: 148, column: 24, scope: !373)
!377 = !DILocation(line: 148, column: 9, scope: !373)
!378 = !DILocation(line: 149, column: 25, scope: !373)
!379 = !DILocation(line: 149, column: 36, scope: !373)
!380 = !DILocation(line: 149, column: 24, scope: !373)
!381 = !DILocation(line: 149, column: 9, scope: !373)
!382 = !DILocation(line: 150, column: 5, scope: !373)
!383 = !DILocation(line: 151, column: 9, scope: !384)
!384 = distinct !DILexicalBlock(scope: !369, file: !9, line: 150, column: 12)
!385 = !DILocation(line: 152, column: 25, scope: !384)
!386 = !DILocation(line: 152, column: 36, scope: !384)
!387 = !DILocation(line: 152, column: 24, scope: !384)
!388 = !DILocation(line: 152, column: 9, scope: !384)
!389 = !DILocation(line: 153, column: 25, scope: !384)
!390 = !DILocation(line: 153, column: 36, scope: !384)
!391 = !DILocation(line: 153, column: 24, scope: !384)
!392 = !DILocation(line: 153, column: 9, scope: !384)
!393 = !DILocation(line: 154, column: 16, scope: !384)
!394 = !DILocation(line: 154, column: 27, scope: !384)
!395 = !DILocation(line: 155, column: 14, scope: !384)
!396 = !DILocation(line: 155, column: 42, scope: !384)
!397 = !DILocation(line: 155, column: 42, scope: !384, atomGroup: 39, atomRank: 1)
!398 = !DILocation(line: 156, column: 27, scope: !399)
!399 = distinct !DILexicalBlock(scope: !384, file: !9, line: 156, column: 13)
!400 = !DILocation(line: 156, column: 18, scope: !399, atomGroup: 40, atomRank: 2)
!401 = !DILocation(line: 156, column: 18, scope: !399, atomGroup: 40, atomRank: 1)
!402 = !DILocation(line: 154, column: 16, scope: !384, atomGroup: 38, atomRank: 2)
!403 = !DILocation(line: 157, column: 28, scope: !404)
!404 = distinct !DILexicalBlock(scope: !399, file: !9, line: 156, column: 32)
!405 = !DILocation(line: 157, column: 13, scope: !404)
!406 = !DILocation(line: 158, column: 9, scope: !404)
!407 = !DILocation(line: 160, column: 12, scope: !274)
!408 = !DILocation(line: 160, column: 23, scope: !274)
!409 = !DILocation(line: 160, column: 12, scope: !274, atomGroup: 41, atomRank: 2)
!410 = !DILocation(line: 161, column: 18, scope: !411, atomGroup: 42, atomRank: 2)
!411 = distinct !DILexicalBlock(scope: !274, file: !9, line: 161, column: 9)
!412 = !DILocation(line: 161, column: 18, scope: !411, atomGroup: 42, atomRank: 1)
!413 = !DILocation(line: 162, column: 26, scope: !414)
!414 = distinct !DILexicalBlock(scope: !411, file: !9, line: 161, column: 24)
!415 = !DILocation(line: 162, column: 9, scope: !414)
!416 = !DILocation(line: 163, column: 5, scope: !414)
!417 = !DILocation(line: 163, column: 25, scope: !418, atomGroup: 43, atomRank: 2)
!418 = distinct !DILexicalBlock(scope: !411, file: !9, line: 163, column: 16)
!419 = !DILocation(line: 163, column: 25, scope: !418, atomGroup: 43, atomRank: 1)
!420 = !DILocation(line: 164, column: 26, scope: !421)
!421 = distinct !DILexicalBlock(scope: !418, file: !9, line: 163, column: 31)
!422 = !DILocation(line: 164, column: 9, scope: !421)
!423 = !DILocation(line: 165, column: 5, scope: !421)
!424 = !DILocation(line: 165, column: 25, scope: !425, atomGroup: 44, atomRank: 2)
!425 = distinct !DILexicalBlock(scope: !418, file: !9, line: 165, column: 16)
!426 = !DILocation(line: 165, column: 25, scope: !425, atomGroup: 44, atomRank: 1)
!427 = !DILocation(line: 166, column: 26, scope: !428)
!428 = distinct !DILexicalBlock(scope: !425, file: !9, line: 165, column: 30)
!429 = !DILocation(line: 166, column: 9, scope: !428)
!430 = !DILocation(line: 167, column: 5, scope: !428)
!431 = !DILocation(line: 167, column: 25, scope: !432, atomGroup: 45, atomRank: 2)
!432 = distinct !DILexicalBlock(scope: !425, file: !9, line: 167, column: 16)
!433 = !DILocation(line: 0, scope: !432)
!434 = !DILocation(line: 167, column: 25, scope: !432, atomGroup: 45, atomRank: 1)
!435 = !DILocation(line: 168, column: 9, scope: !436)
!436 = distinct !DILexicalBlock(scope: !432, file: !9, line: 167, column: 31)
!437 = !DILocation(line: 169, column: 5, scope: !436)
!438 = !DILocation(line: 170, column: 9, scope: !439)
!439 = distinct !DILexicalBlock(scope: !432, file: !9, line: 169, column: 12)
!440 = !DILocation(line: 171, column: 25, scope: !439)
!441 = !DILocation(line: 171, column: 36, scope: !439)
!442 = !DILocation(line: 171, column: 24, scope: !439)
!443 = !DILocation(line: 171, column: 9, scope: !439)
!444 = !DILocation(line: 173, column: 1, scope: !274, atomGroup: 46, atomRank: 1)
!445 = !DISubprogram(name: "HudSprite_Move", scope: !9, file: !9, line: 13, type: !446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!446 = !DISubroutineType(types: !447)
!447 = !{null, !448, !21, !21}
!448 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!449 = !DISubprogram(name: "HudSprite_Show", scope: !9, file: !9, line: 11, type: !450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!450 = !DISubroutineType(types: !451)
!451 = !{null, !448, !21}
!452 = !DISubprogram(name: "HudSprite_SetTex", scope: !9, file: !9, line: 12, type: !446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
