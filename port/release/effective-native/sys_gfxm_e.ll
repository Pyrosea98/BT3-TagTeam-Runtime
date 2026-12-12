; ModuleID = '/src/src/sys/gfxm_e.c'
source_filename = "/src/src/sys/gfxm_e.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }

@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@__const.ObjGs_AddFlatShadowEnv.pkt = private unnamed_addr constant [32 x i32] [i32 268435463, i32 0, i32 268435456, i32 1342177287, i32 32774, i32 268435456, i32 14, i32 0, i32 822083808, i32 1, i32 78, i32 0, i32 344064, i32 0, i32 71, i32 0, i32 1, i32 0, i32 74, i32 0, i32 100, i32 70, i32 66, i32 0, i32 0, i32 0, i32 26, i32 0, i32 72, i32 0, i32 27, i32 0], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddFrameMaskOpaque(i32 noundef %0) local_unnamed_addr #0 !dbg !14 {
  %2 = alloca [20 x i32], align 16, !DIAssignID !26
    #dbg_assign(i1 poison, !22, !DIExpression(), !26, ptr %2, !DIExpression(), !27)
    #dbg_value(i32 %0, !21, !DIExpression(), !27)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !28
  store i32 268435460, ptr %2, align 16, !dbg !29, !DIAssignID !30
    #dbg_assign(i32 268435460, !22, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !30, ptr %2, !DIExpression(), !27)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !31
  store i32 0, ptr %3, align 4, !dbg !29, !DIAssignID !32
    #dbg_assign(i32 0, !22, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !32, ptr %3, !DIExpression(), !27)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !31
  store i32 268435456, ptr %4, align 8, !dbg !29, !DIAssignID !33
    #dbg_assign(i32 268435456, !22, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !33, ptr %4, !DIExpression(), !27)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !31
  store i32 1342177284, ptr %5, align 4, !dbg !29, !DIAssignID !34
    #dbg_assign(i32 1342177284, !22, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !34, ptr %5, !DIExpression(), !27)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !31
  store i32 32771, ptr %6, align 16, !dbg !29, !DIAssignID !35
    #dbg_assign(i32 32771, !22, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !35, ptr %6, !DIExpression(), !27)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !31
  store i32 268435456, ptr %7, align 4, !dbg !29, !DIAssignID !36
    #dbg_assign(i32 268435456, !22, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !36, ptr %7, !DIExpression(), !27)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !31
  store i32 14, ptr %8, align 8, !dbg !29, !DIAssignID !37
    #dbg_assign(i32 14, !22, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !37, ptr %8, !DIExpression(), !27)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !31
  store i32 0, ptr %9, align 4, !dbg !29, !DIAssignID !38
    #dbg_assign(i32 0, !22, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !38, ptr %9, !DIExpression(), !27)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !31
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !39
  %12 = and i32 %11, 1, !dbg !40
  %13 = icmp eq i32 %12, 0, !dbg !41
  %14 = or i32 %0, -16777216, !dbg !42
  %15 = select i1 %13, i32 524400, i32 524288, !dbg !43
  store i32 %15, ptr %10, align 16, !dbg !29, !DIAssignID !44
    #dbg_assign(i32 %15, !22, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !44, ptr %10, !DIExpression(), !27)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !31
  store i32 %14, ptr %16, align 4, !dbg !29, !DIAssignID !45
    #dbg_assign(i32 %14, !22, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !45, ptr %16, !DIExpression(), !27)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !31
  store i32 76, ptr %17, align 8, !dbg !29, !DIAssignID !46
    #dbg_assign(i32 76, !22, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !46, ptr %17, !DIExpression(), !27)
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !31
  store i32 0, ptr %18, align 4, !dbg !29, !DIAssignID !47
    #dbg_assign(i32 0, !22, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !47, ptr %18, !DIExpression(), !27)
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !31
  store i32 68, ptr %19, align 16, !dbg !29, !DIAssignID !48
    #dbg_assign(i32 68, !22, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !48, ptr %19, !DIExpression(), !27)
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !31
  store i32 0, ptr %20, align 4, !dbg !29, !DIAssignID !49
    #dbg_assign(i32 0, !22, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !49, ptr %20, !DIExpression(), !27)
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !31
  store i32 66, ptr %21, align 8, !dbg !29, !DIAssignID !50
    #dbg_assign(i32 66, !22, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !50, ptr %21, !DIExpression(), !27)
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !31
  store i32 0, ptr %22, align 4, !dbg !29, !DIAssignID !51
    #dbg_assign(i32 0, !22, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !51, ptr %22, !DIExpression(), !27)
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !31
  store i32 327680, ptr %23, align 16, !dbg !29, !DIAssignID !52
    #dbg_assign(i32 327680, !22, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !52, ptr %23, !DIExpression(), !27)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !31
  store i32 0, ptr %24, align 4, !dbg !29, !DIAssignID !53
    #dbg_assign(i32 0, !22, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !53, ptr %24, !DIExpression(), !27)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !31
  store i32 71, ptr %25, align 8, !dbg !29, !DIAssignID !54
    #dbg_assign(i32 71, !22, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !54, ptr %25, !DIExpression(), !27)
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !31
  store i32 0, ptr %26, align 4, !dbg !29, !DIAssignID !55
    #dbg_assign(i32 0, !22, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !55, ptr %26, !DIExpression(), !27)
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 80) #5, !dbg !56
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !57
  ret void, !dbg !58
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !59 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddFrameMaskBlend(i32 noundef %0) local_unnamed_addr #0 !dbg !66 {
  %2 = alloca [20 x i32], align 16, !DIAssignID !70
    #dbg_assign(i1 poison, !69, !DIExpression(), !70, ptr %2, !DIExpression(), !71)
    #dbg_value(i32 %0, !68, !DIExpression(), !71)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !72
  store i32 268435460, ptr %2, align 16, !dbg !73, !DIAssignID !74
    #dbg_assign(i32 268435460, !69, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !74, ptr %2, !DIExpression(), !71)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !75
  store i32 0, ptr %3, align 4, !dbg !73, !DIAssignID !76
    #dbg_assign(i32 0, !69, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !76, ptr %3, !DIExpression(), !71)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !75
  store i32 268435456, ptr %4, align 8, !dbg !73, !DIAssignID !77
    #dbg_assign(i32 268435456, !69, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !77, ptr %4, !DIExpression(), !71)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !75
  store i32 1342177284, ptr %5, align 4, !dbg !73, !DIAssignID !78
    #dbg_assign(i32 1342177284, !69, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !78, ptr %5, !DIExpression(), !71)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !75
  store i32 32771, ptr %6, align 16, !dbg !73, !DIAssignID !79
    #dbg_assign(i32 32771, !69, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !79, ptr %6, !DIExpression(), !71)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !75
  store i32 268435456, ptr %7, align 4, !dbg !73, !DIAssignID !80
    #dbg_assign(i32 268435456, !69, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !80, ptr %7, !DIExpression(), !71)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !75
  store i32 14, ptr %8, align 8, !dbg !73, !DIAssignID !81
    #dbg_assign(i32 14, !69, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !81, ptr %8, !DIExpression(), !71)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !75
  store i32 0, ptr %9, align 4, !dbg !73, !DIAssignID !82
    #dbg_assign(i32 0, !69, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !82, ptr %9, !DIExpression(), !71)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !75
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !83
  %12 = and i32 %11, 1, !dbg !84
  %13 = icmp eq i32 %12, 0, !dbg !85
  %14 = select i1 %13, i32 524400, i32 524288, !dbg !86
  store i32 %14, ptr %10, align 16, !dbg !73, !DIAssignID !87
    #dbg_assign(i32 %14, !69, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !87, ptr %10, !DIExpression(), !71)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !75
  store i32 %0, ptr %15, align 4, !dbg !73, !DIAssignID !88
    #dbg_assign(i32 %0, !69, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !88, ptr %15, !DIExpression(), !71)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !75
  store i32 76, ptr %16, align 8, !dbg !73, !DIAssignID !89
    #dbg_assign(i32 76, !69, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !89, ptr %16, !DIExpression(), !71)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !75
  store i32 0, ptr %17, align 4, !dbg !73, !DIAssignID !90
    #dbg_assign(i32 0, !69, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !90, ptr %17, !DIExpression(), !71)
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !75
  store i32 100, ptr %18, align 16, !dbg !73, !DIAssignID !91
    #dbg_assign(i32 100, !69, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !91, ptr %18, !DIExpression(), !71)
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !75
  store i32 128, ptr %19, align 4, !dbg !73, !DIAssignID !92
    #dbg_assign(i32 128, !69, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !92, ptr %19, !DIExpression(), !71)
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !75
  store i32 66, ptr %20, align 8, !dbg !73, !DIAssignID !93
    #dbg_assign(i32 66, !69, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !93, ptr %20, !DIExpression(), !71)
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !75
  store i32 0, ptr %21, align 4, !dbg !73, !DIAssignID !94
    #dbg_assign(i32 0, !69, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !94, ptr %21, !DIExpression(), !71)
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !75
  store i32 327680, ptr %22, align 16, !dbg !73, !DIAssignID !95
    #dbg_assign(i32 327680, !69, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !95, ptr %22, !DIExpression(), !71)
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 68, !dbg !75
  store i32 0, ptr %23, align 4, !dbg !73, !DIAssignID !96
    #dbg_assign(i32 0, !69, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !96, ptr %23, !DIExpression(), !71)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !75
  store i32 71, ptr %24, align 8, !dbg !73, !DIAssignID !97
    #dbg_assign(i32 71, !69, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !97, ptr %24, !DIExpression(), !71)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 76, !dbg !75
  store i32 0, ptr %25, align 4, !dbg !73, !DIAssignID !98
    #dbg_assign(i32 0, !69, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !98, ptr %25, !DIExpression(), !71)
  call void @Dma_AddData(ptr noundef nonnull %2, i32 noundef 80) #5, !dbg !99
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !100
  ret void, !dbg !101
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddFlatShadowEnv() local_unnamed_addr #0 !dbg !102 {
  %1 = alloca [32 x i32], align 16, !DIAssignID !110
    #dbg_assign(i1 poison, !106, !DIExpression(), !110, ptr %1, !DIExpression(), !111)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !112
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %1, ptr noundef nonnull align 16 dereferenceable(128) @__const.ObjGs_AddFlatShadowEnv.pkt, i64 128, i1 false), !dbg !113, !DIAssignID !114
    #dbg_assign(i1 poison, !106, !DIExpression(), !114, ptr %1, !DIExpression(), !111)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 128) #5, !dbg !115
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !116
  ret void, !dbg !117
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddShadowTexEnv(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !118 {
  %3 = alloca [48 x i32], align 16, !DIAssignID !128
    #dbg_assign(i1 poison, !124, !DIExpression(), !128, ptr %3, !DIExpression(), !129)
    #dbg_value(i32 %0, !122, !DIExpression(), !129)
    #dbg_value(i32 %1, !123, !DIExpression(), !129)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !130
  store i32 268435467, ptr %3, align 16, !dbg !131, !DIAssignID !132
    #dbg_assign(i32 268435467, !124, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !132, ptr %3, !DIExpression(), !129)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !133
  store i32 0, ptr %4, align 4, !dbg !131, !DIAssignID !134
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !134, ptr %4, !DIExpression(), !129)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !133
  store i32 268435456, ptr %5, align 8, !dbg !131, !DIAssignID !135
    #dbg_assign(i32 268435456, !124, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !135, ptr %5, !DIExpression(), !129)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !133
  store i32 1342177291, ptr %6, align 4, !dbg !131, !DIAssignID !136
    #dbg_assign(i32 1342177291, !124, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !136, ptr %6, !DIExpression(), !129)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !133
  store i32 32778, ptr %7, align 16, !dbg !131, !DIAssignID !137
    #dbg_assign(i32 32778, !124, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !137, ptr %7, !DIExpression(), !129)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !133
  store i32 268435456, ptr %8, align 4, !dbg !131, !DIAssignID !138
    #dbg_assign(i32 268435456, !124, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !138, ptr %8, !DIExpression(), !129)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !133
  store i32 14, ptr %9, align 8, !dbg !131, !DIAssignID !139
    #dbg_assign(i32 14, !124, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !139, ptr %9, !DIExpression(), !129)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !133
  store i32 0, ptr %10, align 4, !dbg !131, !DIAssignID !140
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !140, ptr %10, !DIExpression(), !129)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !133
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !141
  %13 = and i32 %12, 1, !dbg !142
  %14 = icmp eq i32 %13, 0, !dbg !143
  %15 = select i1 %14, i32 524400, i32 524288, !dbg !144
  store i32 %15, ptr %11, align 16, !dbg !131, !DIAssignID !145
    #dbg_assign(i32 %15, !124, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !145, ptr %11, !DIExpression(), !129)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !133
  store i32 0, ptr %16, align 4, !dbg !131, !DIAssignID !146
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !146, ptr %16, !DIExpression(), !129)
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !133
  store i32 76, ptr %17, align 8, !dbg !131, !DIAssignID !147
    #dbg_assign(i32 76, !124, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !147, ptr %17, !DIExpression(), !129)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !133
  store i32 0, ptr %18, align 4, !dbg !131, !DIAssignID !148
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !148, ptr %18, !DIExpression(), !129)
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !133
  store i32 822083808, ptr %19, align 16, !dbg !131, !DIAssignID !149
    #dbg_assign(i32 822083808, !124, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !149, ptr %19, !DIExpression(), !129)
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !133
  store i32 1, ptr %20, align 4, !dbg !131, !DIAssignID !150
    #dbg_assign(i32 1, !124, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !150, ptr %20, !DIExpression(), !129)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !133
  store i32 78, ptr %21, align 8, !dbg !131, !DIAssignID !151
    #dbg_assign(i32 78, !124, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !151, ptr %21, !DIExpression(), !129)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !133
  store i32 0, ptr %22, align 4, !dbg !131, !DIAssignID !152
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !152, ptr %22, !DIExpression(), !129)
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !133
  store i32 68, ptr %23, align 16, !dbg !131, !DIAssignID !153
    #dbg_assign(i32 68, !124, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !153, ptr %23, !DIExpression(), !129)
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 68, !dbg !133
  store i32 128, ptr %24, align 4, !dbg !131, !DIAssignID !154
    #dbg_assign(i32 128, !124, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !154, ptr %24, !DIExpression(), !129)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 72, !dbg !133
  store i32 66, ptr %25, align 8, !dbg !131, !DIAssignID !155
    #dbg_assign(i32 66, !124, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !155, ptr %25, !DIExpression(), !129)
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 76, !dbg !133
  store i32 0, ptr %26, align 4, !dbg !131, !DIAssignID !156
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !156, ptr %26, !DIExpression(), !129)
  %27 = getelementptr inbounds nuw i8, ptr %3, i64 80, !dbg !133
  store i32 344079, ptr %27, align 16, !dbg !131, !DIAssignID !157
    #dbg_assign(i32 344079, !124, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !157, ptr %27, !DIExpression(), !129)
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 84, !dbg !133
  store i32 0, ptr %28, align 4, !dbg !131, !DIAssignID !158
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !158, ptr %28, !DIExpression(), !129)
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !133
  store i32 71, ptr %29, align 8, !dbg !131, !DIAssignID !159
    #dbg_assign(i32 71, !124, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !159, ptr %29, !DIExpression(), !129)
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 92, !dbg !133
  store i32 0, ptr %30, align 4, !dbg !131, !DIAssignID !160
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !160, ptr %30, !DIExpression(), !129)
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 96, !dbg !133
  store i32 0, ptr %31, align 16, !dbg !131, !DIAssignID !161
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !161, ptr %31, !DIExpression(), !129)
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 100, !dbg !133
  store i32 0, ptr %32, align 4, !dbg !131, !DIAssignID !162
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !162, ptr %32, !DIExpression(), !129)
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 104, !dbg !133
  store i32 20, ptr %33, align 8, !dbg !131, !DIAssignID !163
    #dbg_assign(i32 20, !124, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !163, ptr %33, !DIExpression(), !129)
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 108, !dbg !133
  store i32 0, ptr %34, align 4, !dbg !131, !DIAssignID !164
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !164, ptr %34, !DIExpression(), !129)
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 112, !dbg !133
  store i32 1, ptr %35, align 16, !dbg !131, !DIAssignID !165
    #dbg_assign(i32 1, !124, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !165, ptr %35, !DIExpression(), !129)
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 116, !dbg !133
  store i32 0, ptr %36, align 4, !dbg !131, !DIAssignID !166
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !166, ptr %36, !DIExpression(), !129)
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 120, !dbg !133
  store i32 74, ptr %37, align 8, !dbg !131, !DIAssignID !167
    #dbg_assign(i32 74, !124, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !167, ptr %37, !DIExpression(), !129)
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 124, !dbg !133
  store i32 0, ptr %38, align 4, !dbg !131, !DIAssignID !168
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !168, ptr %38, !DIExpression(), !129)
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 128, !dbg !133
  store i32 5, ptr %39, align 16, !dbg !131, !DIAssignID !169
    #dbg_assign(i32 5, !124, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !169, ptr %39, !DIExpression(), !129)
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 132, !dbg !133
  store i32 0, ptr %40, align 4, !dbg !131, !DIAssignID !170
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !170, ptr %40, !DIExpression(), !129)
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 136, !dbg !133
  store i32 8, ptr %41, align 8, !dbg !131, !DIAssignID !171
    #dbg_assign(i32 8, !124, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !171, ptr %41, !DIExpression(), !129)
  %42 = getelementptr inbounds nuw i8, ptr %3, i64 140, !dbg !133
  store i32 0, ptr %42, align 4, !dbg !131, !DIAssignID !172
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !172, ptr %42, !DIExpression(), !129)
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 144, !dbg !133
  store i32 1, ptr %43, align 16, !dbg !131, !DIAssignID !173
    #dbg_assign(i32 1, !124, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !173, ptr %43, !DIExpression(), !129)
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 148, !dbg !133
  store i32 0, ptr %44, align 4, !dbg !131, !DIAssignID !174
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !174, ptr %44, !DIExpression(), !129)
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 152, !dbg !133
  store i32 70, ptr %45, align 8, !dbg !131, !DIAssignID !175
    #dbg_assign(i32 70, !124, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !175, ptr %45, !DIExpression(), !129)
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 156, !dbg !133
  store i32 0, ptr %46, align 4, !dbg !131, !DIAssignID !176
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !176, ptr %46, !DIExpression(), !129)
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 160, !dbg !133
  store i32 32896, ptr %47, align 16, !dbg !131, !DIAssignID !177
    #dbg_assign(i32 32896, !124, !DIExpression(DW_OP_LLVM_fragment, 1280, 32), !177, ptr %47, !DIExpression(), !129)
  %48 = getelementptr inbounds nuw i8, ptr %3, i64 164, !dbg !133
  store i32 128, ptr %48, align 4, !dbg !131, !DIAssignID !178
    #dbg_assign(i32 128, !124, !DIExpression(DW_OP_LLVM_fragment, 1312, 32), !178, ptr %48, !DIExpression(), !129)
  %49 = getelementptr inbounds nuw i8, ptr %3, i64 168, !dbg !133
  store i32 59, ptr %49, align 8, !dbg !131, !DIAssignID !179
    #dbg_assign(i32 59, !124, !DIExpression(DW_OP_LLVM_fragment, 1344, 32), !179, ptr %49, !DIExpression(), !129)
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 172, !dbg !133
  store i32 0, ptr %50, align 4, !dbg !131, !DIAssignID !180
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 1376, 32), !180, ptr %50, !DIExpression(), !129)
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 176, !dbg !133
  %52 = sext i32 %0 to i64, !dbg !181
  %53 = sext i32 %1 to i64, !dbg !182
  %54 = shl nsw i64 %53, 14, !dbg !183
  %55 = or i64 %54, %52, !dbg !184
  %56 = or i64 %55, 26307723264, !dbg !184
  store i64 %56, ptr %51, align 16, !dbg !131, !DIAssignID !185
    #dbg_assign(i64 %56, !124, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 1408, 32), !185, ptr %51, !DIExpression(), !129)
    #dbg_assign(i64 %56, !124, !DIExpression(DW_OP_constu, 32, DW_OP_shr, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value, DW_OP_LLVM_fragment, 1440, 32), !185, ptr %3, !DIExpression(DW_OP_plus_uconst, 180), !129)
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 184, !dbg !133
  store i32 6, ptr %57, align 8, !dbg !131, !DIAssignID !186
    #dbg_assign(i32 6, !124, !DIExpression(DW_OP_LLVM_fragment, 1472, 32), !186, ptr %57, !DIExpression(), !129)
  %58 = getelementptr inbounds nuw i8, ptr %3, i64 188, !dbg !133
  store i32 0, ptr %58, align 4, !dbg !131, !DIAssignID !187
    #dbg_assign(i32 0, !124, !DIExpression(DW_OP_LLVM_fragment, 1504, 32), !187, ptr %58, !DIExpression(), !129)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 192) #5, !dbg !188
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !189
  ret void, !dbg !190
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ObjGs_AddDefaultEnv() local_unnamed_addr #0 !dbg !191 {
  %1 = alloca [52 x i32], align 16, !DIAssignID !197
    #dbg_assign(i1 poison, !193, !DIExpression(), !197, ptr %1, !DIExpression(), !198)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !199
  store i32 268435468, ptr %1, align 16, !dbg !200, !DIAssignID !201
    #dbg_assign(i32 268435468, !193, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !201, ptr %1, !DIExpression(), !198)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !202
  store i32 0, ptr %2, align 4, !dbg !200, !DIAssignID !203
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !203, ptr %2, !DIExpression(), !198)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !202
  store i32 268435456, ptr %3, align 8, !dbg !200, !DIAssignID !204
    #dbg_assign(i32 268435456, !193, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !204, ptr %3, !DIExpression(), !198)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !202
  store i32 1342177292, ptr %4, align 4, !dbg !200, !DIAssignID !205
    #dbg_assign(i32 1342177292, !193, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !205, ptr %4, !DIExpression(), !198)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !202
  store i32 32779, ptr %5, align 16, !dbg !200, !DIAssignID !206
    #dbg_assign(i32 32779, !193, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !206, ptr %5, !DIExpression(), !198)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !202
  store i32 268435456, ptr %6, align 4, !dbg !200, !DIAssignID !207
    #dbg_assign(i32 268435456, !193, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !207, ptr %6, !DIExpression(), !198)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !202
  store i32 14, ptr %7, align 8, !dbg !200, !DIAssignID !208
    #dbg_assign(i32 14, !193, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !208, ptr %7, !DIExpression(), !198)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !202
  store i32 0, ptr %8, align 4, !dbg !200, !DIAssignID !209
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !209, ptr %8, !DIExpression(), !198)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !202
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !210
  %11 = and i32 %10, 1, !dbg !211
  %12 = icmp eq i32 %11, 0, !dbg !212
  %13 = select i1 %12, i32 524400, i32 524288, !dbg !213
  store i32 %13, ptr %9, align 16, !dbg !200, !DIAssignID !214
    #dbg_assign(i32 %13, !193, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !214, ptr %9, !DIExpression(), !198)
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !202
  store i32 0, ptr %14, align 4, !dbg !200, !DIAssignID !215
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !215, ptr %14, !DIExpression(), !198)
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !202
  store i32 76, ptr %15, align 8, !dbg !200, !DIAssignID !216
    #dbg_assign(i32 76, !193, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !216, ptr %15, !DIExpression(), !198)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !202
  store i32 0, ptr %16, align 4, !dbg !200, !DIAssignID !217
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !217, ptr %16, !DIExpression(), !198)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !202
  store i32 822083808, ptr %17, align 16, !dbg !200, !DIAssignID !218
    #dbg_assign(i32 822083808, !193, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !218, ptr %17, !DIExpression(), !198)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !202
  store i32 0, ptr %18, align 4, !dbg !200, !DIAssignID !219
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !219, ptr %18, !DIExpression(), !198)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !202
  store i32 78, ptr %19, align 8, !dbg !200, !DIAssignID !220
    #dbg_assign(i32 78, !193, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !220, ptr %19, !DIExpression(), !198)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !202
  store i32 0, ptr %20, align 4, !dbg !200, !DIAssignID !221
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !221, ptr %20, !DIExpression(), !198)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !202
  store i32 68, ptr %21, align 16, !dbg !200, !DIAssignID !222
    #dbg_assign(i32 68, !193, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !222, ptr %21, !DIExpression(), !198)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !202
  store i32 0, ptr %22, align 4, !dbg !200, !DIAssignID !223
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !223, ptr %22, !DIExpression(), !198)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !202
  store i32 66, ptr %23, align 8, !dbg !200, !DIAssignID !224
    #dbg_assign(i32 66, !193, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !224, ptr %23, !DIExpression(), !198)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !202
  store i32 0, ptr %24, align 4, !dbg !200, !DIAssignID !225
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !225, ptr %24, !DIExpression(), !198)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !202
  store i32 327680, ptr %25, align 16, !dbg !200, !DIAssignID !226
    #dbg_assign(i32 327680, !193, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !226, ptr %25, !DIExpression(), !198)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !202
  store i32 0, ptr %26, align 4, !dbg !200, !DIAssignID !227
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !227, ptr %26, !DIExpression(), !198)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !202
  store i32 71, ptr %27, align 8, !dbg !200, !DIAssignID !228
    #dbg_assign(i32 71, !193, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !228, ptr %27, !DIExpression(), !198)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !202
  store i32 0, ptr %28, align 4, !dbg !200, !DIAssignID !229
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !229, ptr %28, !DIExpression(), !198)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !202
  store i32 96, ptr %29, align 16, !dbg !200, !DIAssignID !230
    #dbg_assign(i32 96, !193, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !230, ptr %29, !DIExpression(), !198)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !202
  store i32 0, ptr %30, align 4, !dbg !200, !DIAssignID !231
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 800, 32), !231, ptr %30, !DIExpression(), !198)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !202
  store i32 20, ptr %31, align 8, !dbg !200, !DIAssignID !232
    #dbg_assign(i32 20, !193, !DIExpression(DW_OP_LLVM_fragment, 832, 32), !232, ptr %31, !DIExpression(), !198)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 108, !dbg !202
  store i32 0, ptr %32, align 4, !dbg !200, !DIAssignID !233
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 864, 32), !233, ptr %32, !DIExpression(), !198)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !202
  store i32 0, ptr %33, align 16, !dbg !200, !DIAssignID !234
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !234, ptr %33, !DIExpression(), !198)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 116, !dbg !202
  store i32 0, ptr %34, align 4, !dbg !200, !DIAssignID !235
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !235, ptr %34, !DIExpression(), !198)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 120, !dbg !202
  store i32 74, ptr %35, align 8, !dbg !200, !DIAssignID !236
    #dbg_assign(i32 74, !193, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !236, ptr %35, !DIExpression(), !198)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 124, !dbg !202
  store i32 0, ptr %36, align 4, !dbg !200, !DIAssignID !237
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !237, ptr %36, !DIExpression(), !198)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 128, !dbg !202
  store i32 0, ptr %37, align 16, !dbg !200, !DIAssignID !238
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !238, ptr %37, !DIExpression(), !198)
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 132, !dbg !202
  store i32 0, ptr %38, align 4, !dbg !200, !DIAssignID !239
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1056, 32), !239, ptr %38, !DIExpression(), !198)
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 136, !dbg !202
  store i32 8, ptr %39, align 8, !dbg !200, !DIAssignID !240
    #dbg_assign(i32 8, !193, !DIExpression(DW_OP_LLVM_fragment, 1088, 32), !240, ptr %39, !DIExpression(), !198)
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 140, !dbg !202
  store i32 0, ptr %40, align 4, !dbg !200, !DIAssignID !241
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1120, 32), !241, ptr %40, !DIExpression(), !198)
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !202
  store i32 1, ptr %41, align 16, !dbg !200, !DIAssignID !242
    #dbg_assign(i32 1, !193, !DIExpression(DW_OP_LLVM_fragment, 1152, 32), !242, ptr %41, !DIExpression(), !198)
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 148, !dbg !202
  store i32 0, ptr %42, align 4, !dbg !200, !DIAssignID !243
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1184, 32), !243, ptr %42, !DIExpression(), !198)
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !202
  store i32 70, ptr %43, align 8, !dbg !200, !DIAssignID !244
    #dbg_assign(i32 70, !193, !DIExpression(DW_OP_LLVM_fragment, 1216, 32), !244, ptr %43, !DIExpression(), !198)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 156, !dbg !202
  store i32 0, ptr %44, align 4, !dbg !200, !DIAssignID !245
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1248, 32), !245, ptr %44, !DIExpression(), !198)
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !202
  store i32 -2139062144, ptr %45, align 16, !dbg !200, !DIAssignID !246
    #dbg_assign(i32 -2139062144, !193, !DIExpression(DW_OP_LLVM_fragment, 1280, 32), !246, ptr %45, !DIExpression(), !198)
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 164, !dbg !202
  store i32 1065353216, ptr %46, align 4, !dbg !200, !DIAssignID !247
    #dbg_assign(i32 1065353216, !193, !DIExpression(DW_OP_LLVM_fragment, 1312, 32), !247, ptr %46, !DIExpression(), !198)
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 168, !dbg !202
  store i32 1, ptr %47, align 8, !dbg !200, !DIAssignID !248
    #dbg_assign(i32 1, !193, !DIExpression(DW_OP_LLVM_fragment, 1344, 32), !248, ptr %47, !DIExpression(), !198)
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !202
  store i32 0, ptr %48, align 4, !dbg !200, !DIAssignID !249
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1376, 32), !249, ptr %48, !DIExpression(), !198)
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 176, !dbg !202
  store i32 1, ptr %49, align 16, !dbg !200, !DIAssignID !250
    #dbg_assign(i32 1, !193, !DIExpression(DW_OP_LLVM_fragment, 1408, 32), !250, ptr %49, !DIExpression(), !198)
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !202
  store i32 0, ptr %50, align 4, !dbg !200, !DIAssignID !251
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1440, 32), !251, ptr %50, !DIExpression(), !198)
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 184, !dbg !202
  store i32 26, ptr %51, align 8, !dbg !200, !DIAssignID !252
    #dbg_assign(i32 26, !193, !DIExpression(DW_OP_LLVM_fragment, 1472, 32), !252, ptr %51, !DIExpression(), !198)
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 188, !dbg !202
  store i32 0, ptr %52, align 4, !dbg !200, !DIAssignID !253
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1504, 32), !253, ptr %52, !DIExpression(), !198)
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 192, !dbg !202
  store i32 28672, ptr %53, align 16, !dbg !200, !DIAssignID !254
    #dbg_assign(i32 28672, !193, !DIExpression(DW_OP_LLVM_fragment, 1536, 32), !254, ptr %53, !DIExpression(), !198)
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 196, !dbg !202
  store i32 29184, ptr %54, align 4, !dbg !200, !DIAssignID !255
    #dbg_assign(i32 29184, !193, !DIExpression(DW_OP_LLVM_fragment, 1568, 32), !255, ptr %54, !DIExpression(), !198)
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 200, !dbg !202
  store i32 24, ptr %55, align 8, !dbg !200, !DIAssignID !256
    #dbg_assign(i32 24, !193, !DIExpression(DW_OP_LLVM_fragment, 1600, 32), !256, ptr %55, !DIExpression(), !198)
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 204, !dbg !202
  store i32 0, ptr %56, align 4, !dbg !200, !DIAssignID !257
    #dbg_assign(i32 0, !193, !DIExpression(DW_OP_LLVM_fragment, 1632, 32), !257, ptr %56, !DIExpression(), !198)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 208) #5, !dbg !258
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !259
  ret void, !dbg !260
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!6, !7, !8, !9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/gfxm_e.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !{i32 7, !"Dwarf Version", i32 4}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 1, !"wchar_size", i32 2}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{i32 1, !"MaxTLSAlign", i32 65536}
!12 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!13 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!14 = distinct !DISubprogram(name: "ObjGs_AddFrameMaskOpaque", scope: !15, file: !15, line: 22, type: !16, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !20, keyInstructions: true)
!15 = !DIFile(filename: "src/sys/gfxm_e.c", directory: "/src")
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18}
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !19)
!19 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!20 = !{!21, !22}
!21 = !DILocalVariable(name: "mask", arg: 1, scope: !14, file: !15, line: 22, type: !18)
!22 = !DILocalVariable(name: "pkt", scope: !14, file: !15, line: 23, type: !23)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 640, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 20)
!26 = distinct !DIAssignID()
!27 = !DILocation(line: 0, scope: !14)
!28 = !DILocation(line: 23, column: 5, scope: !14)
!29 = !DILocation(line: 23, column: 19, scope: !14, atomGroup: 1, atomRank: 1)
!30 = distinct !DIAssignID()
!31 = !DILocation(line: 23, column: 19, scope: !14)
!32 = distinct !DIAssignID()
!33 = distinct !DIAssignID()
!34 = distinct !DIAssignID()
!35 = distinct !DIAssignID()
!36 = distinct !DIAssignID()
!37 = distinct !DIAssignID()
!38 = distinct !DIAssignID()
!39 = !DILocation(line: 26, column: 22, scope: !14)
!40 = !DILocation(line: 26, column: 28, scope: !14)
!41 = !DILocation(line: 26, column: 16, scope: !14)
!42 = !DILocation(line: 26, column: 97, scope: !14)
!43 = !DILocation(line: 26, column: 83, scope: !14, atomGroup: 1, atomRank: 3)
!44 = distinct !DIAssignID()
!45 = distinct !DIAssignID()
!46 = distinct !DIAssignID()
!47 = distinct !DIAssignID()
!48 = distinct !DIAssignID()
!49 = distinct !DIAssignID()
!50 = distinct !DIAssignID()
!51 = distinct !DIAssignID()
!52 = distinct !DIAssignID()
!53 = distinct !DIAssignID()
!54 = distinct !DIAssignID()
!55 = distinct !DIAssignID()
!56 = !DILocation(line: 31, column: 5, scope: !14)
!57 = !DILocation(line: 32, column: 1, scope: !14)
!58 = !DILocation(line: 32, column: 1, scope: !14, atomGroup: 2, atomRank: 1)
!59 = !DISubprogram(name: "Dma_AddData", scope: !60, file: !60, line: 120, type: !61, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!60 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!61 = !DISubroutineType(types: !62)
!62 = !{null, !63, !64}
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !65)
!65 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!66 = distinct !DISubprogram(name: "ObjGs_AddFrameMaskBlend", scope: !15, file: !15, line: 35, type: !16, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !67, keyInstructions: true)
!67 = !{!68, !69}
!68 = !DILocalVariable(name: "mask", arg: 1, scope: !66, file: !15, line: 35, type: !18)
!69 = !DILocalVariable(name: "pkt", scope: !66, file: !15, line: 36, type: !23)
!70 = distinct !DIAssignID()
!71 = !DILocation(line: 0, scope: !66)
!72 = !DILocation(line: 36, column: 5, scope: !66)
!73 = !DILocation(line: 36, column: 19, scope: !66, atomGroup: 1, atomRank: 1)
!74 = distinct !DIAssignID()
!75 = !DILocation(line: 36, column: 19, scope: !66)
!76 = distinct !DIAssignID()
!77 = distinct !DIAssignID()
!78 = distinct !DIAssignID()
!79 = distinct !DIAssignID()
!80 = distinct !DIAssignID()
!81 = distinct !DIAssignID()
!82 = distinct !DIAssignID()
!83 = !DILocation(line: 39, column: 22, scope: !66)
!84 = !DILocation(line: 39, column: 28, scope: !66)
!85 = !DILocation(line: 39, column: 16, scope: !66)
!86 = !DILocation(line: 39, column: 45, scope: !66)
!87 = distinct !DIAssignID()
!88 = distinct !DIAssignID()
!89 = distinct !DIAssignID()
!90 = distinct !DIAssignID()
!91 = distinct !DIAssignID()
!92 = distinct !DIAssignID()
!93 = distinct !DIAssignID()
!94 = distinct !DIAssignID()
!95 = distinct !DIAssignID()
!96 = distinct !DIAssignID()
!97 = distinct !DIAssignID()
!98 = distinct !DIAssignID()
!99 = !DILocation(line: 44, column: 5, scope: !66)
!100 = !DILocation(line: 45, column: 1, scope: !66)
!101 = !DILocation(line: 45, column: 1, scope: !66, atomGroup: 2, atomRank: 1)
!102 = distinct !DISubprogram(name: "ObjGs_AddFlatShadowEnv", scope: !15, file: !15, line: 49, type: !103, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !105, keyInstructions: true)
!103 = !DISubroutineType(types: !104)
!104 = !{null}
!105 = !{!106}
!106 = !DILocalVariable(name: "pkt", scope: !102, file: !15, line: 50, type: !107)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 1024, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 32)
!110 = distinct !DIAssignID()
!111 = !DILocation(line: 0, scope: !102)
!112 = !DILocation(line: 50, column: 5, scope: !102)
!113 = !DILocation(line: 50, column: 9, scope: !102, atomGroup: 1, atomRank: 1)
!114 = distinct !DIAssignID()
!115 = !DILocation(line: 61, column: 5, scope: !102)
!116 = !DILocation(line: 62, column: 1, scope: !102)
!117 = !DILocation(line: 62, column: 1, scope: !102, atomGroup: 2, atomRank: 1)
!118 = distinct !DISubprogram(name: "ObjGs_AddShadowTexEnv", scope: !15, file: !15, line: 69, type: !119, scopeLine: 69, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !121, keyInstructions: true)
!119 = !DISubroutineType(types: !120)
!120 = !{null, !64, !64}
!121 = !{!122, !123, !124}
!122 = !DILocalVariable(name: "tbp", arg: 1, scope: !118, file: !15, line: 69, type: !64)
!123 = !DILocalVariable(name: "tbw", arg: 2, scope: !118, file: !15, line: 69, type: !64)
!124 = !DILocalVariable(name: "pkt", scope: !118, file: !15, line: 70, type: !125)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 1536, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 48)
!128 = distinct !DIAssignID()
!129 = !DILocation(line: 0, scope: !118)
!130 = !DILocation(line: 70, column: 5, scope: !118)
!131 = !DILocation(line: 70, column: 19, scope: !118, atomGroup: 1, atomRank: 1)
!132 = distinct !DIAssignID()
!133 = !DILocation(line: 70, column: 19, scope: !118)
!134 = distinct !DIAssignID()
!135 = distinct !DIAssignID()
!136 = distinct !DIAssignID()
!137 = distinct !DIAssignID()
!138 = distinct !DIAssignID()
!139 = distinct !DIAssignID()
!140 = distinct !DIAssignID()
!141 = !DILocation(line: 73, column: 16, scope: !118)
!142 = !DILocation(line: 73, column: 22, scope: !118)
!143 = !DILocation(line: 73, column: 9, scope: !118)
!144 = !DILocation(line: 73, column: 9, scope: !118, atomGroup: 1, atomRank: 2)
!145 = distinct !DIAssignID()
!146 = distinct !DIAssignID()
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
!158 = distinct !DIAssignID()
!159 = distinct !DIAssignID()
!160 = distinct !DIAssignID()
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
!172 = distinct !DIAssignID()
!173 = distinct !DIAssignID()
!174 = distinct !DIAssignID()
!175 = distinct !DIAssignID()
!176 = distinct !DIAssignID()
!177 = distinct !DIAssignID()
!178 = distinct !DIAssignID()
!179 = distinct !DIAssignID()
!180 = distinct !DIAssignID()
!181 = !DILocation(line: 82, column: 10, scope: !118)
!182 = !DILocation(line: 82, column: 24, scope: !118)
!183 = !DILocation(line: 82, column: 35, scope: !118)
!184 = !DILocation(line: 82, column: 42, scope: !118, atomGroup: 1, atomRank: 3)
!185 = distinct !DIAssignID()
!186 = distinct !DIAssignID()
!187 = distinct !DIAssignID()
!188 = !DILocation(line: 85, column: 5, scope: !118)
!189 = !DILocation(line: 86, column: 1, scope: !118)
!190 = !DILocation(line: 86, column: 1, scope: !118, atomGroup: 2, atomRank: 1)
!191 = distinct !DISubprogram(name: "ObjGs_AddDefaultEnv", scope: !15, file: !15, line: 90, type: !103, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !192, keyInstructions: true)
!192 = !{!193}
!193 = !DILocalVariable(name: "pkt", scope: !191, file: !15, line: 91, type: !194)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 1664, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 52)
!197 = distinct !DIAssignID()
!198 = !DILocation(line: 0, scope: !191)
!199 = !DILocation(line: 91, column: 5, scope: !191)
!200 = !DILocation(line: 91, column: 19, scope: !191, atomGroup: 1, atomRank: 1)
!201 = distinct !DIAssignID()
!202 = !DILocation(line: 91, column: 19, scope: !191)
!203 = distinct !DIAssignID()
!204 = distinct !DIAssignID()
!205 = distinct !DIAssignID()
!206 = distinct !DIAssignID()
!207 = distinct !DIAssignID()
!208 = distinct !DIAssignID()
!209 = distinct !DIAssignID()
!210 = !DILocation(line: 94, column: 16, scope: !191)
!211 = !DILocation(line: 94, column: 22, scope: !191)
!212 = !DILocation(line: 94, column: 9, scope: !191)
!213 = !DILocation(line: 94, column: 9, scope: !191, atomGroup: 1, atomRank: 2)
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
!224 = distinct !DIAssignID()
!225 = distinct !DIAssignID()
!226 = distinct !DIAssignID()
!227 = distinct !DIAssignID()
!228 = distinct !DIAssignID()
!229 = distinct !DIAssignID()
!230 = distinct !DIAssignID()
!231 = distinct !DIAssignID()
!232 = distinct !DIAssignID()
!233 = distinct !DIAssignID()
!234 = distinct !DIAssignID()
!235 = distinct !DIAssignID()
!236 = distinct !DIAssignID()
!237 = distinct !DIAssignID()
!238 = distinct !DIAssignID()
!239 = distinct !DIAssignID()
!240 = distinct !DIAssignID()
!241 = distinct !DIAssignID()
!242 = distinct !DIAssignID()
!243 = distinct !DIAssignID()
!244 = distinct !DIAssignID()
!245 = distinct !DIAssignID()
!246 = distinct !DIAssignID()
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
!258 = !DILocation(line: 107, column: 5, scope: !191)
!259 = !DILocation(line: 108, column: 1, scope: !191)
!260 = !DILocation(line: 108, column: 1, scope: !191, atomGroup: 2, atomRank: 1)
