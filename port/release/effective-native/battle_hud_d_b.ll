; ModuleID = '/tmp/bt3/src/battle/hud_d_b.c'
source_filename = "/tmp/bt3/src/battle/hud_d_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.HudDSprite = type { i32, i16, i16, [4 x i16], [4 x i16], i8, i8, i8, i8 }
%union.HudNoticeVec = type { [2 x float] }

@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@gHudNotice = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [22 x i8] c"BT3_ESENCIA_INTERFACE\00", align 1, !dbg !0
@__const.HudNotice_UpdateFight.ofs = private unnamed_addr constant [12 x [2 x i16]] [[2 x i16] [i16 40, i16 -70], [2 x i16] [i16 190, i16 -40], [2 x i16] [i16 190, i16 40], [2 x i16] [i16 90, i16 90], [2 x i16] [i16 -109, i16 -61], [2 x i16] [i16 -160, i16 -20], [2 x i16] [i16 -210, i16 10], [2 x i16] [i16 -170, i16 60], [2 x i16] [i16 30, i16 -60], [2 x i16] [i16 160, i16 -30], [2 x i16] [i16 -150, i16 30], [2 x i16] [i16 -100, i16 60]], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_GsBeginAdd() #0 !dbg !29 {
  %1 = alloca [20 x i32], align 16, !DIAssignID !39
    #dbg_assign(i1 poison, !33, !DIExpression(), !39, ptr %1, !DIExpression(), !40)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !41
  store i32 268435460, ptr %1, align 16, !dbg !42, !DIAssignID !43
    #dbg_assign(i32 268435460, !33, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !43, ptr %1, !DIExpression(), !40)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !44
  store i32 0, ptr %2, align 4, !dbg !42, !DIAssignID !45
    #dbg_assign(i32 0, !33, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !45, ptr %2, !DIExpression(), !40)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !44
  store i32 268435456, ptr %3, align 8, !dbg !42, !DIAssignID !46
    #dbg_assign(i32 268435456, !33, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !46, ptr %3, !DIExpression(), !40)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !44
  store i32 1342177284, ptr %4, align 4, !dbg !42, !DIAssignID !47
    #dbg_assign(i32 1342177284, !33, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !47, ptr %4, !DIExpression(), !40)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !44
  store i32 32771, ptr %5, align 16, !dbg !42, !DIAssignID !48
    #dbg_assign(i32 32771, !33, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !48, ptr %5, !DIExpression(), !40)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !44
  store i32 268435456, ptr %6, align 4, !dbg !42, !DIAssignID !49
    #dbg_assign(i32 268435456, !33, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !49, ptr %6, !DIExpression(), !40)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !44
  store i32 14, ptr %7, align 8, !dbg !42, !DIAssignID !50
    #dbg_assign(i32 14, !33, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !50, ptr %7, !DIExpression(), !40)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !44
  store i32 0, ptr %8, align 4, !dbg !42, !DIAssignID !51
    #dbg_assign(i32 0, !33, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !51, ptr %8, !DIExpression(), !40)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !44
  store i32 208923, ptr %9, align 16, !dbg !42, !DIAssignID !52
    #dbg_assign(i32 208923, !33, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !52, ptr %9, !DIExpression(), !40)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !44
  store i32 0, ptr %10, align 4, !dbg !42, !DIAssignID !53
    #dbg_assign(i32 0, !33, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !53, ptr %10, !DIExpression(), !40)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !44
  store i32 71, ptr %11, align 8, !dbg !42, !DIAssignID !54
    #dbg_assign(i32 71, !33, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !54, ptr %11, !DIExpression(), !40)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !44
  store i32 0, ptr %12, align 4, !dbg !42, !DIAssignID !55
    #dbg_assign(i32 0, !33, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !55, ptr %12, !DIExpression(), !40)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !44
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !56
  %15 = and i32 %14, 1, !dbg !57
  %16 = icmp eq i32 %15, 0, !dbg !58
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !59
  store i32 %17, ptr %13, align 16, !dbg !42, !DIAssignID !60
    #dbg_assign(i32 %17, !33, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !60, ptr %13, !DIExpression(), !40)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !44
  store i32 -16777216, ptr %18, align 4, !dbg !42, !DIAssignID !61
    #dbg_assign(i32 -16777216, !33, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !61, ptr %18, !DIExpression(), !40)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !44
  store i32 77, ptr %19, align 8, !dbg !42, !DIAssignID !62
    #dbg_assign(i32 77, !33, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !62, ptr %19, !DIExpression(), !40)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !44
  store i32 0, ptr %20, align 4, !dbg !42, !DIAssignID !63
    #dbg_assign(i32 0, !33, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !63, ptr %20, !DIExpression(), !40)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !44
  store i32 88, ptr %21, align 16, !dbg !42, !DIAssignID !64
    #dbg_assign(i32 88, !33, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !64, ptr %21, !DIExpression(), !40)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !44
  store i32 0, ptr %22, align 4, !dbg !42, !DIAssignID !65
    #dbg_assign(i32 0, !33, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !65, ptr %22, !DIExpression(), !40)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !44
  store i32 67, ptr %23, align 8, !dbg !42, !DIAssignID !66
    #dbg_assign(i32 67, !33, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !66, ptr %23, !DIExpression(), !40)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !44
  store i32 0, ptr %24, align 4, !dbg !42, !DIAssignID !67
    #dbg_assign(i32 0, !33, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !67, ptr %24, !DIExpression(), !40)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 80) #5, !dbg !68
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !69
  ret void, !dbg !70
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !71 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_GsEndAdd() #0 !dbg !76 {
  %1 = alloca [20 x i32], align 16, !DIAssignID !79
    #dbg_assign(i1 poison, !78, !DIExpression(), !79, ptr %1, !DIExpression(), !80)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !81
  store i32 268435460, ptr %1, align 16, !dbg !82, !DIAssignID !83
    #dbg_assign(i32 268435460, !78, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !83, ptr %1, !DIExpression(), !80)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !84
  store i32 0, ptr %2, align 4, !dbg !82, !DIAssignID !85
    #dbg_assign(i32 0, !78, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !85, ptr %2, !DIExpression(), !80)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !84
  store i32 268435456, ptr %3, align 8, !dbg !82, !DIAssignID !86
    #dbg_assign(i32 268435456, !78, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !86, ptr %3, !DIExpression(), !80)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !84
  store i32 1342177284, ptr %4, align 4, !dbg !82, !DIAssignID !87
    #dbg_assign(i32 1342177284, !78, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !87, ptr %4, !DIExpression(), !80)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !84
  store i32 32771, ptr %5, align 16, !dbg !82, !DIAssignID !88
    #dbg_assign(i32 32771, !78, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !88, ptr %5, !DIExpression(), !80)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !84
  store i32 268435456, ptr %6, align 4, !dbg !82, !DIAssignID !89
    #dbg_assign(i32 268435456, !78, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !89, ptr %6, !DIExpression(), !80)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !84
  store i32 14, ptr %7, align 8, !dbg !82, !DIAssignID !90
    #dbg_assign(i32 14, !78, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !90, ptr %7, !DIExpression(), !80)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !84
  store i32 0, ptr %8, align 4, !dbg !82, !DIAssignID !91
    #dbg_assign(i32 0, !78, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !91, ptr %8, !DIExpression(), !80)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !84
  store i32 196608, ptr %9, align 16, !dbg !82, !DIAssignID !92
    #dbg_assign(i32 196608, !78, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !92, ptr %9, !DIExpression(), !80)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !84
  store i32 0, ptr %10, align 4, !dbg !82, !DIAssignID !93
    #dbg_assign(i32 0, !78, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !93, ptr %10, !DIExpression(), !80)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !84
  store i32 71, ptr %11, align 8, !dbg !82, !DIAssignID !94
    #dbg_assign(i32 71, !78, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !94, ptr %11, !DIExpression(), !80)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !84
  store i32 0, ptr %12, align 4, !dbg !82, !DIAssignID !95
    #dbg_assign(i32 0, !78, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !95, ptr %12, !DIExpression(), !80)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !84
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !96
  %15 = and i32 %14, 1, !dbg !97
  %16 = icmp eq i32 %15, 0, !dbg !98
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !99
  store i32 %17, ptr %13, align 16, !dbg !82, !DIAssignID !100
    #dbg_assign(i32 %17, !78, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !100, ptr %13, !DIExpression(), !80)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !84
  store i32 0, ptr %18, align 4, !dbg !82, !DIAssignID !101
    #dbg_assign(i32 0, !78, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !101, ptr %18, !DIExpression(), !80)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !84
  store i32 77, ptr %19, align 8, !dbg !82, !DIAssignID !102
    #dbg_assign(i32 77, !78, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !102, ptr %19, !DIExpression(), !80)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !84
  store i32 0, ptr %20, align 4, !dbg !82, !DIAssignID !103
    #dbg_assign(i32 0, !78, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !103, ptr %20, !DIExpression(), !80)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !84
  store i32 68, ptr %21, align 16, !dbg !82, !DIAssignID !104
    #dbg_assign(i32 68, !78, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !104, ptr %21, !DIExpression(), !80)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !84
  store i32 0, ptr %22, align 4, !dbg !82, !DIAssignID !105
    #dbg_assign(i32 0, !78, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !105, ptr %22, !DIExpression(), !80)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !84
  store i32 67, ptr %23, align 8, !dbg !82, !DIAssignID !106
    #dbg_assign(i32 67, !78, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !106, ptr %23, !DIExpression(), !80)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !84
  store i32 0, ptr %24, align 4, !dbg !82, !DIAssignID !107
    #dbg_assign(i32 0, !78, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !107, ptr %24, !DIExpression(), !80)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 80) #5, !dbg !108
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !109
  ret void, !dbg !110
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_GsBeginAddAlpha() #0 !dbg !111 {
  %1 = alloca [24 x i32], align 16, !DIAssignID !117
    #dbg_assign(i1 poison, !113, !DIExpression(), !117, ptr %1, !DIExpression(), !118)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !119
  store i32 268435461, ptr %1, align 16, !dbg !120, !DIAssignID !121
    #dbg_assign(i32 268435461, !113, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !121, ptr %1, !DIExpression(), !118)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !122
  store i32 0, ptr %2, align 4, !dbg !120, !DIAssignID !123
    #dbg_assign(i32 0, !113, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !123, ptr %2, !DIExpression(), !118)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !122
  store i32 268435456, ptr %3, align 8, !dbg !120, !DIAssignID !124
    #dbg_assign(i32 268435456, !113, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !124, ptr %3, !DIExpression(), !118)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !122
  store i32 1342177285, ptr %4, align 4, !dbg !120, !DIAssignID !125
    #dbg_assign(i32 1342177285, !113, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !125, ptr %4, !DIExpression(), !118)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !122
  store i32 32772, ptr %5, align 16, !dbg !120, !DIAssignID !126
    #dbg_assign(i32 32772, !113, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !126, ptr %5, !DIExpression(), !118)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !122
  store i32 268435456, ptr %6, align 4, !dbg !120, !DIAssignID !127
    #dbg_assign(i32 268435456, !113, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !127, ptr %6, !DIExpression(), !118)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !122
  store i32 14, ptr %7, align 8, !dbg !120, !DIAssignID !128
    #dbg_assign(i32 14, !113, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !128, ptr %7, !DIExpression(), !118)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !122
  store i32 0, ptr %8, align 4, !dbg !120, !DIAssignID !129
    #dbg_assign(i32 0, !113, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !129, ptr %8, !DIExpression(), !118)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !122
  store i32 208923, ptr %9, align 16, !dbg !120, !DIAssignID !130
    #dbg_assign(i32 208923, !113, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !130, ptr %9, !DIExpression(), !118)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !122
  store i32 0, ptr %10, align 4, !dbg !120, !DIAssignID !131
    #dbg_assign(i32 0, !113, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !131, ptr %10, !DIExpression(), !118)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !122
  store i32 71, ptr %11, align 8, !dbg !120, !DIAssignID !132
    #dbg_assign(i32 71, !113, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !132, ptr %11, !DIExpression(), !118)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !122
  store i32 0, ptr %12, align 4, !dbg !120, !DIAssignID !133
    #dbg_assign(i32 0, !113, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !133, ptr %12, !DIExpression(), !118)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !122
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !134
  %15 = and i32 %14, 1, !dbg !135
  %16 = icmp eq i32 %15, 0, !dbg !136
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !137
  store i32 %17, ptr %13, align 16, !dbg !120, !DIAssignID !138
    #dbg_assign(i32 %17, !113, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !138, ptr %13, !DIExpression(), !118)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !122
  store i32 16777215, ptr %18, align 4, !dbg !120, !DIAssignID !139
    #dbg_assign(i32 16777215, !113, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !139, ptr %18, !DIExpression(), !118)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !122
  store i32 76, ptr %19, align 8, !dbg !120, !DIAssignID !140
    #dbg_assign(i32 76, !113, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !140, ptr %19, !DIExpression(), !118)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !122
  store i32 0, ptr %20, align 4, !dbg !120, !DIAssignID !141
    #dbg_assign(i32 0, !113, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !141, ptr %20, !DIExpression(), !118)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !122
  store i32 %17, ptr %21, align 16, !dbg !120, !DIAssignID !142
    #dbg_assign(i32 %17, !113, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !142, ptr %21, !DIExpression(), !118)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !122
  store i32 -16777216, ptr %22, align 4, !dbg !120, !DIAssignID !143
    #dbg_assign(i32 -16777216, !113, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !143, ptr %22, !DIExpression(), !118)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !122
  store i32 77, ptr %23, align 8, !dbg !120, !DIAssignID !144
    #dbg_assign(i32 77, !113, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !144, ptr %23, !DIExpression(), !118)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !122
  store i32 0, ptr %24, align 4, !dbg !120, !DIAssignID !145
    #dbg_assign(i32 0, !113, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !145, ptr %24, !DIExpression(), !118)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !122
  store i32 88, ptr %25, align 16, !dbg !120, !DIAssignID !146
    #dbg_assign(i32 88, !113, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !146, ptr %25, !DIExpression(), !118)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !122
  store i32 0, ptr %26, align 4, !dbg !120, !DIAssignID !147
    #dbg_assign(i32 0, !113, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !147, ptr %26, !DIExpression(), !118)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !122
  store i32 67, ptr %27, align 8, !dbg !120, !DIAssignID !148
    #dbg_assign(i32 67, !113, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !148, ptr %27, !DIExpression(), !118)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !122
  store i32 0, ptr %28, align 4, !dbg !120, !DIAssignID !149
    #dbg_assign(i32 0, !113, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !149, ptr %28, !DIExpression(), !118)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 96) #5, !dbg !150
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !151
  ret void, !dbg !152
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_GsEndAddAlpha() #0 !dbg !153 {
  %1 = alloca [24 x i32], align 16, !DIAssignID !156
    #dbg_assign(i1 poison, !155, !DIExpression(), !156, ptr %1, !DIExpression(), !157)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !158
  store i32 268435461, ptr %1, align 16, !dbg !159, !DIAssignID !160
    #dbg_assign(i32 268435461, !155, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !160, ptr %1, !DIExpression(), !157)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !161
  store i32 0, ptr %2, align 4, !dbg !159, !DIAssignID !162
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !162, ptr %2, !DIExpression(), !157)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !161
  store i32 268435456, ptr %3, align 8, !dbg !159, !DIAssignID !163
    #dbg_assign(i32 268435456, !155, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !163, ptr %3, !DIExpression(), !157)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !161
  store i32 1342177285, ptr %4, align 4, !dbg !159, !DIAssignID !164
    #dbg_assign(i32 1342177285, !155, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !164, ptr %4, !DIExpression(), !157)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !161
  store i32 32772, ptr %5, align 16, !dbg !159, !DIAssignID !165
    #dbg_assign(i32 32772, !155, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !165, ptr %5, !DIExpression(), !157)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !161
  store i32 268435456, ptr %6, align 4, !dbg !159, !DIAssignID !166
    #dbg_assign(i32 268435456, !155, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !166, ptr %6, !DIExpression(), !157)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !161
  store i32 14, ptr %7, align 8, !dbg !159, !DIAssignID !167
    #dbg_assign(i32 14, !155, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !167, ptr %7, !DIExpression(), !157)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !161
  store i32 0, ptr %8, align 4, !dbg !159, !DIAssignID !168
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !168, ptr %8, !DIExpression(), !157)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !161
  store i32 196608, ptr %9, align 16, !dbg !159, !DIAssignID !169
    #dbg_assign(i32 196608, !155, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !169, ptr %9, !DIExpression(), !157)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !161
  store i32 0, ptr %10, align 4, !dbg !159, !DIAssignID !170
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !170, ptr %10, !DIExpression(), !157)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !161
  store i32 71, ptr %11, align 8, !dbg !159, !DIAssignID !171
    #dbg_assign(i32 71, !155, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !171, ptr %11, !DIExpression(), !157)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !161
  store i32 0, ptr %12, align 4, !dbg !159, !DIAssignID !172
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !172, ptr %12, !DIExpression(), !157)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !161
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !173
  %15 = and i32 %14, 1, !dbg !174
  %16 = icmp eq i32 %15, 0, !dbg !175
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !176
  store i32 %17, ptr %13, align 16, !dbg !159, !DIAssignID !177
    #dbg_assign(i32 %17, !155, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !177, ptr %13, !DIExpression(), !157)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !161
  store i32 0, ptr %18, align 4, !dbg !159, !DIAssignID !178
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !178, ptr %18, !DIExpression(), !157)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !161
  store i32 76, ptr %19, align 8, !dbg !159, !DIAssignID !179
    #dbg_assign(i32 76, !155, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !179, ptr %19, !DIExpression(), !157)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !161
  store i32 0, ptr %20, align 4, !dbg !159, !DIAssignID !180
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !180, ptr %20, !DIExpression(), !157)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !161
  store i32 %17, ptr %21, align 16, !dbg !159, !DIAssignID !181
    #dbg_assign(i32 %17, !155, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !181, ptr %21, !DIExpression(), !157)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !161
  store i32 0, ptr %22, align 4, !dbg !159, !DIAssignID !182
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !182, ptr %22, !DIExpression(), !157)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !161
  store i32 77, ptr %23, align 8, !dbg !159, !DIAssignID !183
    #dbg_assign(i32 77, !155, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !183, ptr %23, !DIExpression(), !157)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !161
  store i32 0, ptr %24, align 4, !dbg !159, !DIAssignID !184
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !184, ptr %24, !DIExpression(), !157)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !161
  store i32 68, ptr %25, align 16, !dbg !159, !DIAssignID !185
    #dbg_assign(i32 68, !155, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !185, ptr %25, !DIExpression(), !157)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !161
  store i32 0, ptr %26, align 4, !dbg !159, !DIAssignID !186
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !186, ptr %26, !DIExpression(), !157)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !161
  store i32 67, ptr %27, align 8, !dbg !159, !DIAssignID !187
    #dbg_assign(i32 67, !155, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !187, ptr %27, !DIExpression(), !157)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !161
  store i32 0, ptr %28, align 4, !dbg !159, !DIAssignID !188
    #dbg_assign(i32 0, !155, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !188, ptr %28, !DIExpression(), !157)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 96) #5, !dbg !189
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !190
  ret void, !dbg !191
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_GsBeginMask() #0 !dbg !192 {
  %1 = alloca [24 x i32], align 16, !DIAssignID !195
    #dbg_assign(i1 poison, !194, !DIExpression(), !195, ptr %1, !DIExpression(), !196)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !197
  store i32 268435461, ptr %1, align 16, !dbg !198, !DIAssignID !199
    #dbg_assign(i32 268435461, !194, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !199, ptr %1, !DIExpression(), !196)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !200
  store i32 0, ptr %2, align 4, !dbg !198, !DIAssignID !201
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !201, ptr %2, !DIExpression(), !196)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !200
  store i32 268435456, ptr %3, align 8, !dbg !198, !DIAssignID !202
    #dbg_assign(i32 268435456, !194, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !202, ptr %3, !DIExpression(), !196)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !200
  store i32 1342177285, ptr %4, align 4, !dbg !198, !DIAssignID !203
    #dbg_assign(i32 1342177285, !194, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !203, ptr %4, !DIExpression(), !196)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !200
  store i32 32772, ptr %5, align 16, !dbg !198, !DIAssignID !204
    #dbg_assign(i32 32772, !194, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !204, ptr %5, !DIExpression(), !196)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !200
  store i32 268435456, ptr %6, align 4, !dbg !198, !DIAssignID !205
    #dbg_assign(i32 268435456, !194, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !205, ptr %6, !DIExpression(), !196)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !200
  store i32 14, ptr %7, align 8, !dbg !198, !DIAssignID !206
    #dbg_assign(i32 14, !194, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !206, ptr %7, !DIExpression(), !196)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !200
  store i32 0, ptr %8, align 4, !dbg !198, !DIAssignID !207
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !207, ptr %8, !DIExpression(), !196)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !200
  store i32 1, ptr %9, align 16, !dbg !198, !DIAssignID !208
    #dbg_assign(i32 1, !194, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !208, ptr %9, !DIExpression(), !196)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !200
  store i32 0, ptr %10, align 4, !dbg !198, !DIAssignID !209
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !209, ptr %10, !DIExpression(), !196)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !200
  store i32 74, ptr %11, align 8, !dbg !198, !DIAssignID !210
    #dbg_assign(i32 74, !194, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !210, ptr %11, !DIExpression(), !196)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !200
  store i32 0, ptr %12, align 4, !dbg !198, !DIAssignID !211
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !211, ptr %12, !DIExpression(), !196)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !200
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !212
  %15 = and i32 %14, 1, !dbg !213
  %16 = icmp eq i32 %15, 0, !dbg !214
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !215
  store i32 %17, ptr %13, align 16, !dbg !198, !DIAssignID !216
    #dbg_assign(i32 %17, !194, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !216, ptr %13, !DIExpression(), !196)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !200
  store i32 16777215, ptr %18, align 4, !dbg !198, !DIAssignID !217
    #dbg_assign(i32 16777215, !194, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !217, ptr %18, !DIExpression(), !196)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !200
  store i32 76, ptr %19, align 8, !dbg !198, !DIAssignID !218
    #dbg_assign(i32 76, !194, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !218, ptr %19, !DIExpression(), !196)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !200
  store i32 0, ptr %20, align 4, !dbg !198, !DIAssignID !219
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !219, ptr %20, !DIExpression(), !196)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !200
  store i32 245760, ptr %21, align 16, !dbg !198, !DIAssignID !220
    #dbg_assign(i32 245760, !194, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !220, ptr %21, !DIExpression(), !196)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !200
  store i32 0, ptr %22, align 4, !dbg !198, !DIAssignID !221
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !221, ptr %22, !DIExpression(), !196)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !200
  store i32 72, ptr %23, align 8, !dbg !198, !DIAssignID !222
    #dbg_assign(i32 72, !194, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !222, ptr %23, !DIExpression(), !196)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !200
  store i32 0, ptr %24, align 4, !dbg !198, !DIAssignID !223
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !223, ptr %24, !DIExpression(), !196)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !200
  store i32 %17, ptr %25, align 16, !dbg !198, !DIAssignID !224
    #dbg_assign(i32 %17, !194, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !224, ptr %25, !DIExpression(), !196)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !200
  store i32 0, ptr %26, align 4, !dbg !198, !DIAssignID !225
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !225, ptr %26, !DIExpression(), !196)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !200
  store i32 77, ptr %27, align 8, !dbg !198, !DIAssignID !226
    #dbg_assign(i32 77, !194, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !226, ptr %27, !DIExpression(), !196)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !200
  store i32 0, ptr %28, align 4, !dbg !198, !DIAssignID !227
    #dbg_assign(i32 0, !194, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !227, ptr %28, !DIExpression(), !196)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 96) #5, !dbg !228
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !229
  ret void, !dbg !230
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_GsEndMask() #0 !dbg !231 {
  %1 = alloca [24 x i32], align 16, !DIAssignID !234
    #dbg_assign(i1 poison, !233, !DIExpression(), !234, ptr %1, !DIExpression(), !235)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !236
  store i32 268435461, ptr %1, align 16, !dbg !237, !DIAssignID !238
    #dbg_assign(i32 268435461, !233, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !238, ptr %1, !DIExpression(), !235)
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !239
  store i32 0, ptr %2, align 4, !dbg !237, !DIAssignID !240
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !240, ptr %2, !DIExpression(), !235)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !239
  store i32 268435456, ptr %3, align 8, !dbg !237, !DIAssignID !241
    #dbg_assign(i32 268435456, !233, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !241, ptr %3, !DIExpression(), !235)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !239
  store i32 1342177285, ptr %4, align 4, !dbg !237, !DIAssignID !242
    #dbg_assign(i32 1342177285, !233, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !242, ptr %4, !DIExpression(), !235)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !239
  store i32 32772, ptr %5, align 16, !dbg !237, !DIAssignID !243
    #dbg_assign(i32 32772, !233, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !243, ptr %5, !DIExpression(), !235)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !239
  store i32 268435456, ptr %6, align 4, !dbg !237, !DIAssignID !244
    #dbg_assign(i32 268435456, !233, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !244, ptr %6, !DIExpression(), !235)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !239
  store i32 14, ptr %7, align 8, !dbg !237, !DIAssignID !245
    #dbg_assign(i32 14, !233, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !245, ptr %7, !DIExpression(), !235)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !239
  store i32 0, ptr %8, align 4, !dbg !237, !DIAssignID !246
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !246, ptr %8, !DIExpression(), !235)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !239
  store i32 0, ptr %9, align 16, !dbg !237, !DIAssignID !247
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !247, ptr %9, !DIExpression(), !235)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !239
  store i32 0, ptr %10, align 4, !dbg !237, !DIAssignID !248
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !248, ptr %10, !DIExpression(), !235)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !239
  store i32 74, ptr %11, align 8, !dbg !237, !DIAssignID !249
    #dbg_assign(i32 74, !233, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !249, ptr %11, !DIExpression(), !235)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !239
  store i32 0, ptr %12, align 4, !dbg !237, !DIAssignID !250
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !250, ptr %12, !DIExpression(), !235)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !239
  %14 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !251
  %15 = and i32 %14, 1, !dbg !252
  %16 = icmp eq i32 %15, 0, !dbg !253
  %17 = select i1 %16, i32 524400, i32 524288, !dbg !254
  store i32 %17, ptr %13, align 16, !dbg !237, !DIAssignID !255
    #dbg_assign(i32 %17, !233, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !255, ptr %13, !DIExpression(), !235)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !239
  store i32 0, ptr %18, align 4, !dbg !237, !DIAssignID !256
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !256, ptr %18, !DIExpression(), !235)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !239
  store i32 76, ptr %19, align 8, !dbg !237, !DIAssignID !257
    #dbg_assign(i32 76, !233, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !257, ptr %19, !DIExpression(), !235)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !239
  store i32 0, ptr %20, align 4, !dbg !237, !DIAssignID !258
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !258, ptr %20, !DIExpression(), !235)
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !239
  store i32 196608, ptr %21, align 16, !dbg !237, !DIAssignID !259
    #dbg_assign(i32 196608, !233, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !259, ptr %21, !DIExpression(), !235)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !239
  store i32 0, ptr %22, align 4, !dbg !237, !DIAssignID !260
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !260, ptr %22, !DIExpression(), !235)
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !239
  store i32 72, ptr %23, align 8, !dbg !237, !DIAssignID !261
    #dbg_assign(i32 72, !233, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !261, ptr %23, !DIExpression(), !235)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 76, !dbg !239
  store i32 0, ptr %24, align 4, !dbg !237, !DIAssignID !262
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !262, ptr %24, !DIExpression(), !235)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !239
  store i32 %17, ptr %25, align 16, !dbg !237, !DIAssignID !263
    #dbg_assign(i32 %17, !233, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !263, ptr %25, !DIExpression(), !235)
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !239
  store i32 0, ptr %26, align 4, !dbg !237, !DIAssignID !264
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !264, ptr %26, !DIExpression(), !235)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !239
  store i32 77, ptr %27, align 8, !dbg !237, !DIAssignID !265
    #dbg_assign(i32 77, !233, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !265, ptr %27, !DIExpression(), !235)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !239
  store i32 0, ptr %28, align 4, !dbg !237, !DIAssignID !266
    #dbg_assign(i32 0, !233, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !266, ptr %28, !DIExpression(), !235)
  call void @Dma_AddData(ptr noundef nonnull %1, i32 noundef 96) #5, !dbg !267
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !268
  ret void, !dbg !269
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawNode(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !270 {
    #dbg_value(ptr %0, !317, !DIExpression(), !319)
    #dbg_value(i32 0, !318, !DIExpression(), !319)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %3 = load i32, ptr %2, align 4, !dbg !320
  %4 = icmp eq i32 %3, 0, !dbg !322
  br i1 %4, label %19, label %5, !dbg !323

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %7, !dbg !323

7:                                                ; preds = %5, %7
  %8 = phi i32 [ 0, %5 ], [ %16, %7 ]
    #dbg_value(i32 %8, !318, !DIExpression(), !319)
  %9 = load ptr addrspace(271), ptr %6, align 4, !dbg !324
  %10 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %9, i32 %8, !dbg !326
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !326
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !326
  %13 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !327
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !328
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !327
  tail call void @HudSprite_Draw(ptr noundef %12, ptr noundef %15, i32 noundef 0) #5, !dbg !329
  %16 = add nuw i32 %8, 1, !dbg !330
    #dbg_value(i32 %16, !318, !DIExpression(), !319)
  %17 = load i32, ptr %2, align 4, !dbg !320
  %18 = icmp ult i32 %16, %17, !dbg !331
  br i1 %18, label %7, label %19, !dbg !332, !llvm.loop !333

19:                                               ; preds = %7, %1
  ret void, !dbg !336
}

; Function Attrs: noimplicitfloat
declare !dbg !337 dso_local void @HudSprite_Draw(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawSpin() local_unnamed_addr #0 !dbg !341 {
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginAdd) #5, !dbg !347
    #dbg_value(i32 0, !343, !DIExpression(), !348)
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 0, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !351
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %3, i32 0), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
    #dbg_value(ptr addrspace(271) %3, !344, !DIExpression(), !350)
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !352
  %5 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !355
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %4, ptr noundef %6, i32 noundef 0) #5, !dbg !357
  %7 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 1, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !351
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %9, i32 1), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !358
    #dbg_value(ptr addrspace(271) %10, !344, !DIExpression(), !350)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !352
  %12 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !355
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %11, ptr noundef %13, i32 noundef 0) #5, !dbg !357
  %14 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 2, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !351
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %16, i32 2), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 56, !dbg !359
    #dbg_value(ptr addrspace(271) %17, !344, !DIExpression(), !350)
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !352
  %19 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !355
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %18, ptr noundef %20, i32 noundef 0) #5, !dbg !357
  %21 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 3, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !351
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %23, i32 3), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 84, !dbg !360
    #dbg_value(ptr addrspace(271) %24, !344, !DIExpression(), !350)
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !352
  %26 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !355
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %25, ptr noundef %27, i32 noundef 0) #5, !dbg !357
  %28 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 4, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !351
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %30, i32 4), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 112, !dbg !361
    #dbg_value(ptr addrspace(271) %31, !344, !DIExpression(), !350)
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !352
  %33 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !355
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %32, ptr noundef %34, i32 noundef 0) #5, !dbg !357
  %35 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 5, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !351
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %37, i32 5), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 140, !dbg !362
    #dbg_value(ptr addrspace(271) %38, !344, !DIExpression(), !350)
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !352
  %40 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !355
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %39, ptr noundef %41, i32 noundef 0) #5, !dbg !357
  %42 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 6, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !351
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %44, i32 6), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 168, !dbg !363
    #dbg_value(ptr addrspace(271) %45, !344, !DIExpression(), !350)
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !352
  %47 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !355
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %46, ptr noundef %48, i32 noundef 0) #5, !dbg !357
  %49 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 7, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 4, !dbg !351
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %51, i32 7), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 196, !dbg !364
    #dbg_value(ptr addrspace(271) %52, !344, !DIExpression(), !350)
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !352
  %54 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !355
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %53, ptr noundef %55, i32 noundef 0) #5, !dbg !357
  %56 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 8, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !351
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %58, i32 8), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 224, !dbg !365
    #dbg_value(ptr addrspace(271) %59, !344, !DIExpression(), !350)
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !352
  %61 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !355
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %60, ptr noundef %62, i32 noundef 0) #5, !dbg !357
  %63 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 9, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 4, !dbg !351
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %65, i32 9), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 252, !dbg !366
    #dbg_value(ptr addrspace(271) %66, !344, !DIExpression(), !350)
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !352
  %68 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !355
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %67, ptr noundef %69, i32 noundef 0) #5, !dbg !357
  %70 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 10, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 4, !dbg !351
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %72, i32 10), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 280, !dbg !367
    #dbg_value(ptr addrspace(271) %73, !344, !DIExpression(), !350)
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !352
  %75 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !355
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %74, ptr noundef %76, i32 noundef 0) #5, !dbg !357
  %77 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 11, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 4, !dbg !351
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %79, i32 11), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 308, !dbg !368
    #dbg_value(ptr addrspace(271) %80, !344, !DIExpression(), !350)
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !352
  %82 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !355
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %81, ptr noundef %83, i32 noundef 0) #5, !dbg !357
  %84 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 12, !343, !DIExpression(), !348)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 4, !dbg !351
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !351
    #dbg_value(!DIArgList(ptr addrspace(271) %86, i32 12), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !350)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 336, !dbg !369
    #dbg_value(ptr addrspace(271) %87, !344, !DIExpression(), !350)
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !352
  %89 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !355
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !356
  tail call void @HudSprite_Draw(ptr noundef %88, ptr noundef %90, i32 noundef 0) #5, !dbg !357
  %91 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !349
    #dbg_value(i32 13, !343, !DIExpression(), !348)
    #dbg_value(i32 13, !343, !DIExpression(), !348)
    #dbg_value(ptr addrspace(271) poison, !344, !DIExpression(DW_OP_plus_uconst, 364, DW_OP_stack_value), !350)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !351
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !351
    #dbg_value(ptr addrspace(271) %93, !344, !DIExpression(DW_OP_plus_uconst, 364, DW_OP_stack_value), !350)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 364, !dbg !370
    #dbg_value(ptr addrspace(271) %94, !344, !DIExpression(), !350)
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !371
  %96 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !373
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !374
  tail call void @HudSprite_Draw(ptr noundef %95, ptr noundef %97, i32 noundef 1) #5, !dbg !375
    #dbg_value(i32 14, !343, !DIExpression(), !348)
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndAdd) #5, !dbg !376
  ret void, !dbg !377
}

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local void @HudGfx_CallBegin(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !382 dso_local void @HudGfx_CallEnd(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawReady() local_unnamed_addr #0 !dbg !383 {
  %1 = alloca [4 x [4 x float]], align 16, !DIAssignID !399
    #dbg_assign(i1 poison, !385, !DIExpression(), !399, ptr %1, !DIExpression(), !400)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !401
  %2 = tail call ptr @getenv(ptr noundef nonnull @.str) #5, !dbg !402
  %3 = icmp eq ptr %2, null, !dbg !403
  br i1 %3, label %29, label %4, !dbg !404

4:                                                ; preds = %0
  %5 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !405
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !406
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !407
    #dbg_value(i32 %7, !392, !DIExpression(), !408)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !409
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !410
    #dbg_value(float %9, !396, !DIExpression(), !408)
  %10 = icmp slt i32 %7, 2, !dbg !411
  br i1 %10, label %11, label %14, !dbg !412

11:                                               ; preds = %4
  %12 = fmul float %9, 1.200000e+02, !dbg !413
  %13 = fptosi float %12 to i32, !dbg !414
  br label %27, !dbg !415

14:                                               ; preds = %4
  switch i32 %7, label %26 [
    i32 2, label %15
    i32 3, label %27
    i32 4, label %19
  ], !dbg !416

15:                                               ; preds = %14
  %16 = fmul float %9, 1.350000e+02, !dbg !417
  %17 = fptosi float %16 to i32, !dbg !418
  %18 = add nsw i32 %17, 120, !dbg !419
  br label %27, !dbg !420

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !421
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !421
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 27, !dbg !422
  %23 = load i8, ptr addrspace(271) %22, align 1, !dbg !422
  %24 = zext i8 %23 to i32, !dbg !423
  %25 = shl nuw nsw i32 %24, 1, !dbg !424
  br label %27, !dbg !425

26:                                               ; preds = %14
  br label %27, !dbg !426

27:                                               ; preds = %14, %26, %15, %19, %11
  %28 = phi i32 [ %13, %11 ], [ %18, %15 ], [ 255, %14 ], [ %25, %19 ], [ 0, %26 ], !dbg !427
    #dbg_value(i32 %28, !398, !DIExpression(), !408)
  tail call void @Port_EsenciaRoundCue(i32 noundef 1, i32 noundef %28) #5, !dbg !426
  br label %132

29:                                               ; preds = %0
  tail call void @HudGfx_ClearAlpha() #5, !dbg !428
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginMask) #5, !dbg !429
  tail call void @Vu0Cur_Push() #5, !dbg !430
  %30 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !431
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !432
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !432
    #dbg_value(ptr addrspace(271) %32, !389, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !400)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %1) #5, !dbg !433
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 116, !dbg !434
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !434
  call void @Mtx_RotateZ(ptr noundef nonnull %1, ptr noundef nonnull %1, float noundef %34) #5, !dbg !435
  call void @Vu0Cur_MulMtx(ptr noundef nonnull %1) #5, !dbg !436
  %35 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !437
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !438
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !438
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 392, !dbg !437
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !439
  %40 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !440
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !441
  call void @HudSprite_Draw(ptr noundef %39, ptr noundef %41, i32 noundef 0) #5, !dbg !442
  call void @Vu0Cur_Pop() #5, !dbg !443
  %42 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !444
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 4, !dbg !445
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !445
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !446
  %46 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !447
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !448
  call void @HudSprite_Draw(ptr noundef %45, ptr noundef %47, i32 noundef 1) #5, !dbg !449
  call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndMask) #5, !dbg !450
    #dbg_value(i32 0, !391, !DIExpression(), !400)
    #dbg_value(i32 0, !391, !DIExpression(), !400)
  %48 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !454
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !454
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 28, !dbg !451
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !455
  %53 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !456
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %52, ptr noundef %54, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 1, !391, !DIExpression(), !400)
  %55 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !454
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !454
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 56, !dbg !451
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !455
  %60 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !456
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %59, ptr noundef %61, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 2, !391, !DIExpression(), !400)
  %62 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !454
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !454
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 84, !dbg !451
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !455
  %67 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !456
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %66, ptr noundef %68, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 3, !391, !DIExpression(), !400)
  %69 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 4, !dbg !454
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !454
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 112, !dbg !451
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !455
  %74 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !456
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %73, ptr noundef %75, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 4, !391, !DIExpression(), !400)
  %76 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 4, !dbg !454
  %78 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !454
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 140, !dbg !451
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !455
  %81 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !456
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %80, ptr noundef %82, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 5, !391, !DIExpression(), !400)
  %83 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !454
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !454
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 168, !dbg !451
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !455
  %88 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !456
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %87, ptr noundef %89, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 6, !391, !DIExpression(), !400)
  %90 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 4, !dbg !454
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !454
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 196, !dbg !451
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !455
  %95 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !456
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %94, ptr noundef %96, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 7, !391, !DIExpression(), !400)
  %97 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 4, !dbg !454
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !454
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 224, !dbg !451
  %101 = addrspacecast ptr addrspace(271) %100 to ptr, !dbg !455
  %102 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !456
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %101, ptr noundef %103, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 8, !391, !DIExpression(), !400)
  %104 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 4, !dbg !454
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !454
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 252, !dbg !451
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !455
  %109 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !456
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %108, ptr noundef %110, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 9, !391, !DIExpression(), !400)
  %111 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 4, !dbg !454
  %113 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !454
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 280, !dbg !451
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !455
  %116 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !456
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %115, ptr noundef %117, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 10, !391, !DIExpression(), !400)
  %118 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 4, !dbg !454
  %120 = load ptr addrspace(271), ptr addrspace(271) %119, align 4, !dbg !454
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 308, !dbg !451
  %122 = addrspacecast ptr addrspace(271) %121 to ptr, !dbg !455
  %123 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !456
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %122, ptr noundef %124, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 11, !391, !DIExpression(), !400)
  %125 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !451
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 4, !dbg !454
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !454
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 336, !dbg !451
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !455
  %130 = load ptr addrspace(271), ptr addrspace(271) %125, align 4, !dbg !456
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !457
  call void @HudSprite_Draw(ptr noundef %129, ptr noundef %131, i32 noundef 0) #5, !dbg !458
    #dbg_value(i32 12, !391, !DIExpression(), !400)
  br label %132, !dbg !459

132:                                              ; preds = %29, %27
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !459
  ret void, !dbg !460
}

; Function Attrs: noimplicitfloat
declare !dbg !461 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !467 dso_local void @Port_EsenciaRoundCue(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !470 dso_local void @HudGfx_ClearAlpha() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !471 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !472 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !477 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !480 dso_local void @Vu0Cur_MulMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !481 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateReady() local_unnamed_addr #0 !dbg !482 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !501
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !502
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !502
    #dbg_value(ptr addrspace(271) %3, !484, !DIExpression(), !503)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 392, !dbg !504
    #dbg_value(ptr addrspace(271) %4, !485, !DIExpression(), !503)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !505
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !505
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !506
    #dbg_value(ptr addrspace(271) %7, !486, !DIExpression(), !503)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !507
    #dbg_value(ptr addrspace(271) %8, !487, !DIExpression(), !503)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !508
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !509
  switch i32 %10, label %175 [
    i32 0, label %11
    i32 1, label %26
    i32 2, label %47
    i32 3, label %72
    i32 4, label %85
    i32 5, label %149
  ], !dbg !510

11:                                               ; preds = %0
  %12 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !511
  tail call void @HudSprite_Show(ptr noundef %12, i32 noundef 1) #5, !dbg !512
  %13 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !513
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !514
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !513
  tail call void @HudSprite_InitTex(ptr noundef %12, ptr noundef %15, i32 noundef 0, i32 noundef 0) #5, !dbg !515
  tail call void @HudSprite_Center(ptr noundef %12) #5, !dbg !516
  %16 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !517
  tail call void @HudSprite_Show(ptr noundef %16, i32 noundef 1) #5, !dbg !518
  tail call void @HudSprite_SetRect(ptr noundef %16, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 4) #5, !dbg !519
  tail call void @HudSprite_Center(ptr noundef %16) #5, !dbg !520
  %17 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !521
  tail call void @HudNode_SetRot(ptr noundef %17, float noundef 0.000000e+00) #5, !dbg !522
  %18 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !523
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !524
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !525
  tail call void @Ramp_Start(ptr noundef %20, float noundef 0x3FC9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !526
  %21 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !527
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !528
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !529
  %24 = add nsw i32 %23, 1, !dbg !530
  store i32 %24, ptr addrspace(271) %22, align 4, !dbg !531
  %25 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !532
  br label %26, !dbg !527

26:                                               ; preds = %0, %11
  %27 = phi ptr addrspace(271) [ %25, %11 ], [ %1, %0 ], !dbg !532
  %28 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !533
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 20, !dbg !534
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !535
  %31 = tail call i32 @Ramp_Step(ptr noundef %30) #5, !dbg !536
    #dbg_value(i32 %31, !493, !DIExpression(), !503)
  %32 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !537
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 36, !dbg !538
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !539
    #dbg_value(float %34, !496, !DIExpression(), !503)
  %35 = fmul float %34, 4.800000e+02, !dbg !540
    #dbg_value(float %35, !496, !DIExpression(), !503)
  %36 = fadd float %35, 3.200000e+01, !dbg !541
    #dbg_value(float %36, !496, !DIExpression(), !503)
  tail call void @HudSprite_Show(ptr noundef %28, i32 noundef 1) #5, !dbg !542
  %37 = fptosi float %36 to i32, !dbg !543
  tail call void @HudSprite_SetRect(ptr noundef %28, i32 noundef 0, i32 noundef %37, i32 noundef 0, i32 noundef 4) #5, !dbg !544
  tail call void @HudSprite_Center(ptr noundef %28) #5, !dbg !545
  %38 = icmp eq i32 %31, 0, !dbg !546
  br i1 %38, label %175, label %39, !dbg !548

39:                                               ; preds = %26
  %40 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !549
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 20, !dbg !551
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !552
  tail call void @Ramp_Start(ptr noundef %42, float noundef 0x3FD70A3D60000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !553
  %43 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !554
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 12, !dbg !555
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !556
  %46 = add nsw i32 %45, 1, !dbg !557
  store i32 %46, ptr addrspace(271) %44, align 4, !dbg !558
  br label %175, !dbg !559

47:                                               ; preds = %0
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !560
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !561
  %50 = tail call i32 @Ramp_Step(ptr noundef %49) #5, !dbg !562
    #dbg_value(i32 %50, !493, !DIExpression(), !503)
  %51 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !563
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 36, !dbg !564
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !565
    #dbg_value(float %53, !496, !DIExpression(), !503)
  %54 = fmul float %53, 1.240000e+02, !dbg !566
    #dbg_value(float %54, !496, !DIExpression(), !503)
  %55 = fadd float %54, 4.000000e+00, !dbg !567
    #dbg_value(float %55, !496, !DIExpression(), !503)
  %56 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !568
  tail call void @HudSprite_Show(ptr noundef %56, i32 noundef 1) #5, !dbg !569
  %57 = fptosi float %55 to i32, !dbg !570
  tail call void @HudSprite_SetRect(ptr noundef %56, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef %57) #5, !dbg !571
  tail call void @HudSprite_Center(ptr noundef %56) #5, !dbg !572
  %58 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !573
  %59 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !574
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 36, !dbg !575
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !575
  %62 = fmul float %61, 0xC00921FB40000000, !dbg !576
  tail call void @HudNode_SetRot(ptr noundef %58, float noundef %62) #5, !dbg !577
  %63 = icmp eq i32 %50, 0, !dbg !578
  br i1 %63, label %175, label %64, !dbg !580

64:                                               ; preds = %47
  %65 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !581
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 44, !dbg !583
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !584
  tail call void @Ramp_Start(ptr noundef %67, float noundef 0x3FF1999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !585
  %68 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !586
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 12, !dbg !587
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !588
  %71 = add nsw i32 %70, 1, !dbg !589
  store i32 %71, ptr addrspace(271) %69, align 4, !dbg !590
  br label %175, !dbg !591

72:                                               ; preds = %0
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 44, !dbg !592
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !594
  %75 = tail call i32 @Ramp_Step(ptr noundef %74) #5, !dbg !595
  %76 = icmp eq i32 %75, 0, !dbg !596
  br i1 %76, label %175, label %77, !dbg !597

77:                                               ; preds = %72
  %78 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !598
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 44, !dbg !600
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !601
  tail call void @Ramp_Start(ptr noundef %80, float noundef 0x3FDB851EA0000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !602
  %81 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !603
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 12, !dbg !604
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !605
  %84 = add nsw i32 %83, 1, !dbg !606
  store i32 %84, ptr addrspace(271) %82, align 4, !dbg !607
  br label %175, !dbg !608

85:                                               ; preds = %0
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 44, !dbg !609
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !610
  %88 = tail call i32 @Ramp_Step(ptr noundef %87) #5, !dbg !611
    #dbg_value(i32 %88, !493, !DIExpression(), !503)
  %89 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !612
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 60, !dbg !613
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !613
  %92 = tail call float @Port_powf(float noundef %91, float noundef 3.000000e+00) #5, !dbg !614
    #dbg_value(float %92, !495, !DIExpression(), !503)
  %93 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !615
  tail call void @HudSprite_Show(ptr noundef %93, i32 noundef 1) #5, !dbg !616
  %94 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !617
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !618
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !617
  tail call void @HudSprite_InitTex(ptr noundef %93, ptr noundef %96, i32 noundef 0, i32 noundef 0) #5, !dbg !619
  tail call void @HudSprite_Center(ptr noundef %93) #5, !dbg !620
  %97 = fsub float 1.000000e+00, %92, !dbg !621
  %98 = fmul float %97, 5.000000e-01, !dbg !622
  %99 = fadd float %98, 1.000000e+00, !dbg !623
  tail call void @HudSprite_Scale(ptr noundef %93, float noundef %99, float noundef %99) #5, !dbg !624
  %100 = fmul float %92, 1.280000e+02, !dbg !625
  %101 = fptoui float %100 to i8, !dbg !626
  %102 = zext i8 %101 to i32, !dbg !626
  tail call void @HudSprite_SetColor(ptr noundef %93, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %102) #5, !dbg !627
  %103 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !628
  tail call void @HudSprite_Show(ptr noundef %103, i32 noundef 1) #5, !dbg !629
  tail call void @HudSprite_InitPlain(ptr noundef %103, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !630
  tail call void @HudSprite_SetRect(ptr noundef %103, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 128) #5, !dbg !631
  tail call void @HudSprite_Center(ptr noundef %103) #5, !dbg !632
  tail call void @HudSprite_Scale(ptr noundef %103, float noundef %99, float noundef %99) #5, !dbg !633
    #dbg_value(i32 0, !494, !DIExpression(), !503)
  br label %104, !dbg !634

104:                                              ; preds = %85, %104
  %105 = phi i64 [ 0, %85 ], [ %140, %104 ]
    #dbg_value(i64 %105, !494, !DIExpression(), !503)
  %106 = trunc nuw nsw i64 %105 to i32, !dbg !635
  %107 = getelementptr inbounds nuw %struct.HudDSprite, ptr addrspace(271) %8, i32 %106, !dbg !635
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !636
  tail call void @HudSprite_Show(ptr noundef %108, i32 noundef 1) #5, !dbg !637
  %109 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !638
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !639
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !638
  tail call void @HudSprite_InitTex(ptr noundef %108, ptr noundef %111, i32 noundef 0, i32 noundef 0) #5, !dbg !640
  tail call void @HudSprite_Center(ptr noundef %108) #5, !dbg !641
  %112 = getelementptr inbounds nuw [2 x i16], ptr @__const.HudNotice_UpdateFight.ofs, i64 %105, !dbg !642
  %113 = load i16, ptr %112, align 4, !dbg !642
  %114 = sitofp i16 %113 to float, !dbg !642
  %115 = fmul float %97, %114, !dbg !643
  %116 = fptosi float %115 to i32, !dbg !644
  %117 = getelementptr inbounds nuw i8, ptr %112, i64 2, !dbg !645
  %118 = load i16, ptr %117, align 2, !dbg !645
  %119 = sitofp i16 %118 to float, !dbg !645
  %120 = fmul float %97, %119, !dbg !646
  %121 = fptosi float %120 to i32, !dbg !647
  tail call void @HudSprite_Move(ptr noundef %108, i32 noundef %116, i32 noundef %121) #5, !dbg !648
  %122 = icmp samesign ult i64 %105, 6, !dbg !649
  %123 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !651
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 60, !dbg !651
  %125 = load float, ptr addrspace(271) %124, align 4, !dbg !651
  %126 = trunc i64 %105 to i32, !dbg !652
  %127 = sub i32 11, %126, !dbg !652
  %128 = select i1 %122, i32 %106, i32 %127, !dbg !652
  %129 = uitofp nneg i32 %128 to float, !dbg !651
  %130 = fdiv float %129, 3.000000e+01, !dbg !651
  %131 = fsub float %125, %130, !dbg !651
    #dbg_value(float %131, !497, !DIExpression(), !653)
  %132 = fcmp olt float %131, 0.000000e+00, !dbg !654
  %133 = fcmp ogt float %131, 1.000000e+00, !dbg !655
  %134 = select i1 %133, float 1.000000e+00, float %131, !dbg !655
  %135 = select i1 %132, float 0.000000e+00, float %134, !dbg !655
  %136 = tail call float @Port_powf(float noundef %135, float noundef 3.000000e+00) #5, !dbg !656
    #dbg_value(float %136, !497, !DIExpression(), !653)
  %137 = fmul float %136, 6.400000e+01, !dbg !657
    #dbg_value(float %137, !497, !DIExpression(), !653)
  %138 = fptoui float %137 to i8, !dbg !658
  %139 = zext i8 %138 to i32, !dbg !658
  tail call void @HudSprite_SetColor(ptr noundef %108, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %139) #5, !dbg !659
  %140 = add nuw nsw i64 %105, 1, !dbg !660
    #dbg_value(i64 %140, !494, !DIExpression(), !503)
  %141 = icmp eq i64 %140, 12, !dbg !661
  br i1 %141, label %142, label %104, !dbg !662, !llvm.loop !663

142:                                              ; preds = %104
  %143 = icmp eq i32 %88, 0, !dbg !666
  br i1 %143, label %175, label %144, !dbg !668

144:                                              ; preds = %142
  %145 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !669
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 12, !dbg !671
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !672
  %148 = add nsw i32 %147, 1, !dbg !673
  store i32 %148, ptr addrspace(271) %146, align 4, !dbg !674
  br label %175, !dbg !675

149:                                              ; preds = %0
  %150 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !676
  tail call void @HudSprite_Show(ptr noundef %150, i32 noundef 0) #5, !dbg !677
  %151 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !678
  tail call void @HudSprite_Show(ptr noundef %151, i32 noundef 0) #5, !dbg !679
    #dbg_value(i32 0, !494, !DIExpression(), !503)
  %152 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %152, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 1, !494, !DIExpression(), !503)
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !684
  %154 = addrspacecast ptr addrspace(271) %153 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %154, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 2, !494, !DIExpression(), !503)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 84, !dbg !684
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %156, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 3, !494, !DIExpression(), !503)
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !684
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %158, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 4, !494, !DIExpression(), !503)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 140, !dbg !684
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %160, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 5, !494, !DIExpression(), !503)
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !684
  %162 = addrspacecast ptr addrspace(271) %161 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %162, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 6, !494, !DIExpression(), !503)
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 196, !dbg !684
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %164, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 7, !494, !DIExpression(), !503)
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !684
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %166, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 8, !494, !DIExpression(), !503)
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 252, !dbg !684
  %168 = addrspacecast ptr addrspace(271) %167 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %168, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 9, !494, !DIExpression(), !503)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 280, !dbg !684
  %170 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %170, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 10, !494, !DIExpression(), !503)
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 308, !dbg !684
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %172, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 11, !494, !DIExpression(), !503)
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 336, !dbg !684
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !680
  tail call void @HudSprite_Show(ptr noundef %174, i32 noundef 0) #5, !dbg !683
    #dbg_value(i32 12, !494, !DIExpression(), !503)
  br label %175, !dbg !685

175:                                              ; preds = %149, %142, %144, %72, %77, %47, %64, %26, %39, %0
  ret void, !dbg !685
}

; Function Attrs: noimplicitfloat
declare !dbg !686 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !689 dso_local void @HudSprite_InitTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !692 dso_local void @HudSprite_Center(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !695 dso_local void @HudSprite_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !698 dso_local void @HudNode_SetRot(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !701 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !715 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local float @Port_powf(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local void @HudSprite_Scale(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !724 dso_local void @HudSprite_SetColor(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !725 dso_local void @HudSprite_InitPlain(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !726 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawFight() local_unnamed_addr #0 !dbg !729 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str) #5, !dbg !736
  %2 = icmp eq ptr %1, null, !dbg !737
  br i1 %2, label %26, label %3, !dbg !738

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !739
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !740
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !741
    #dbg_value(i32 %6, !732, !DIExpression(), !742)
  %7 = icmp slt i32 %6, 2, !dbg !743
  br i1 %7, label %8, label %15, !dbg !744

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !745
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !745
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 27, !dbg !746
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !746
  %13 = zext i8 %12 to i32, !dbg !747
  %14 = shl nuw nsw i32 %13, 1, !dbg !748
  br label %24, !dbg !749

15:                                               ; preds = %3
  %16 = icmp samesign ult i32 %6, 5, !dbg !750
  br i1 %16, label %24, label %17, !dbg !751

17:                                               ; preds = %15
  %18 = icmp eq i32 %6, 5, !dbg !752
  br i1 %18, label %19, label %24, !dbg !753

19:                                               ; preds = %17
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !754
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !754
  %22 = fmul float %21, 2.550000e+02, !dbg !755
  %23 = fptosi float %22 to i32, !dbg !756
  br label %24, !dbg !757

24:                                               ; preds = %15, %17, %19, %8
  %25 = phi i32 [ %14, %8 ], [ 255, %15 ], [ %23, %19 ], [ 0, %17 ], !dbg !758
    #dbg_value(i32 %25, !735, !DIExpression(), !742)
  tail call void @Port_EsenciaRoundCue(i32 noundef 2, i32 noundef %25) #5, !dbg !759
  br label %137

26:                                               ; preds = %0
  tail call void @HudGfx_ClearAlpha() #5, !dbg !760
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginMask) #5, !dbg !761
  %27 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !762
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !763
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !763
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 392, !dbg !762
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !764
  %32 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !765
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !766
  tail call void @HudSprite_Draw(ptr noundef %31, ptr noundef %33, i32 noundef 0) #5, !dbg !767
  %34 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !768
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 4, !dbg !769
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !769
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !770
  %38 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !771
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !772
  tail call void @HudSprite_Draw(ptr noundef %37, ptr noundef %39, i32 noundef 1) #5, !dbg !773
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndMask) #5, !dbg !774
    #dbg_value(i32 0, !731, !DIExpression(), !775)
    #dbg_value(i32 0, !731, !DIExpression(), !775)
  %40 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !779
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !779
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 28, !dbg !776
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !780
  %45 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !781
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %44, ptr noundef %46, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 1, !731, !DIExpression(), !775)
  %47 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 4, !dbg !779
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !779
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 56, !dbg !776
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !780
  %52 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !781
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %51, ptr noundef %53, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 2, !731, !DIExpression(), !775)
  %54 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 4, !dbg !779
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !779
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 84, !dbg !776
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !780
  %59 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !781
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %58, ptr noundef %60, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 3, !731, !DIExpression(), !775)
  %61 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !779
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !779
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 112, !dbg !776
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !780
  %66 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !781
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %65, ptr noundef %67, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 4, !731, !DIExpression(), !775)
  %68 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 4, !dbg !779
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !779
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 140, !dbg !776
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !780
  %73 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !781
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %72, ptr noundef %74, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 5, !731, !DIExpression(), !775)
  %75 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !779
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !779
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 168, !dbg !776
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !780
  %80 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !781
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %79, ptr noundef %81, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 6, !731, !DIExpression(), !775)
  %82 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 4, !dbg !779
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !779
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 196, !dbg !776
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !780
  %87 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !781
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %86, ptr noundef %88, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 7, !731, !DIExpression(), !775)
  %89 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !779
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !779
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 224, !dbg !776
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !780
  %94 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !781
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %93, ptr noundef %95, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 8, !731, !DIExpression(), !775)
  %96 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 4, !dbg !779
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !779
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 252, !dbg !776
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !780
  %101 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !781
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %100, ptr noundef %102, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 9, !731, !DIExpression(), !775)
  %103 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 4, !dbg !779
  %105 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !779
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 280, !dbg !776
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !780
  %108 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !781
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %107, ptr noundef %109, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 10, !731, !DIExpression(), !775)
  %110 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 4, !dbg !779
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !779
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 308, !dbg !776
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !780
  %115 = load ptr addrspace(271), ptr addrspace(271) %110, align 4, !dbg !781
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %114, ptr noundef %116, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 11, !731, !DIExpression(), !775)
  %117 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !776
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 4, !dbg !779
  %119 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !779
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 336, !dbg !776
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !780
  %122 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !781
  %123 = addrspacecast ptr addrspace(271) %122 to ptr, !dbg !782
  tail call void @HudSprite_Draw(ptr noundef %121, ptr noundef %123, i32 noundef 0) #5, !dbg !783
    #dbg_value(i32 12, !731, !DIExpression(), !775)
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginAddAlpha) #5, !dbg !784
  %124 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !785
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 4, !dbg !786
  %126 = load ptr addrspace(271), ptr addrspace(271) %125, align 4, !dbg !786
  %127 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !787
  %128 = load ptr addrspace(271), ptr addrspace(271) %124, align 4, !dbg !788
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !789
  tail call void @HudSprite_Draw(ptr noundef %127, ptr noundef %129, i32 noundef 0) #5, !dbg !790
  %130 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !791
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 4, !dbg !792
  %132 = load ptr addrspace(271), ptr addrspace(271) %131, align 4, !dbg !792
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 364, !dbg !791
  %134 = addrspacecast ptr addrspace(271) %133 to ptr, !dbg !793
  %135 = load ptr addrspace(271), ptr addrspace(271) %130, align 4, !dbg !794
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !795
  tail call void @HudSprite_Draw(ptr noundef %134, ptr noundef %136, i32 noundef 1) #5, !dbg !796
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndAddAlpha) #5, !dbg !797
  br label %137, !dbg !798

137:                                              ; preds = %26, %24
  ret void, !dbg !799
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateFight() local_unnamed_addr #0 !dbg !800 {
  %1 = alloca %union.HudNoticeVec, align 4, !DIAssignID !829
    #dbg_assign(i1 poison, !807, !DIExpression(), !829, ptr %1, !DIExpression(), !830)
  %2 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !831
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !832
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !832
    #dbg_value(ptr addrspace(271) %4, !802, !DIExpression(), !830)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !833
    #dbg_value(ptr addrspace(271) %5, !804, !DIExpression(), !830)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 364, !dbg !834
    #dbg_value(ptr addrspace(271) %6, !805, !DIExpression(), !830)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 392, !dbg !835
    #dbg_value(ptr addrspace(271) %7, !806, !DIExpression(), !830)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !836
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !837
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !838
  switch i32 %9, label %156 [
    i32 0, label %10
    i32 1, label %24
    i32 2, label %110
    i32 3, label %119
    i32 4, label %128
    i32 5, label %137
    i32 6, label %148
  ], !dbg !839

10:                                               ; preds = %0
  %11 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !840
  tail call void @HudSprite_Show(ptr noundef %11, i32 noundef 1) #5, !dbg !841
  %12 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !842
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !843
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !842
  tail call void @HudSprite_InitTex(ptr noundef %11, ptr noundef %14, i32 noundef 1, i32 noundef 0) #5, !dbg !844
  tail call void @HudSprite_Center(ptr noundef %11) #5, !dbg !845
  %15 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !846
  tail call void @HudSprite_Show(ptr noundef %15, i32 noundef 1) #5, !dbg !847
  tail call void @HudSprite_InitPlain(ptr noundef %15, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !848
  tail call void @HudSprite_SetRect(ptr noundef %15, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 448) #5, !dbg !849
  tail call void @HudSprite_Center(ptr noundef %15) #5, !dbg !850
  %16 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !851
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 44, !dbg !852
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !853
  tail call void @Ramp_Start(ptr noundef %18, float noundef 0x3FDB851EA0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !854
  %19 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !855
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !856
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !857
  %22 = add nsw i32 %21, 1, !dbg !858
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !859
  %23 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !860
  br label %24, !dbg !855

24:                                               ; preds = %0, %10
  %25 = phi ptr addrspace(271) [ %23, %10 ], [ %2, %0 ], !dbg !860
  %26 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !861
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 44, !dbg !862
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !863
  %29 = tail call i32 @Ramp_Step(ptr noundef %28) #5, !dbg !864
    #dbg_value(i32 %29, !816, !DIExpression(), !830)
  %30 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !865
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 60, !dbg !866
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !866
  %33 = tail call float @Port_powf(float noundef %32, float noundef 3.000000e+00) #5, !dbg !867
    #dbg_value(float %33, !818, !DIExpression(), !830)
  tail call void @HudSprite_Show(ptr noundef %26, i32 noundef 1) #5, !dbg !868
  %34 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !869
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !870
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !869
  tail call void @HudSprite_InitTex(ptr noundef %26, ptr noundef %36, i32 noundef 1, i32 noundef 0) #5, !dbg !871
  tail call void @HudSprite_Center(ptr noundef %26) #5, !dbg !872
  %37 = fsub float 1.000000e+00, %33, !dbg !873
  %38 = fmul float %37, 5.000000e-01, !dbg !874
  %39 = fadd float %38, 1.000000e+00, !dbg !875
  tail call void @HudSprite_Scale(ptr noundef %26, float noundef %39, float noundef %39) #5, !dbg !876
  %40 = fmul float %33, 1.280000e+02, !dbg !877
  %41 = fptoui float %40 to i8, !dbg !878
  %42 = zext i8 %41 to i32, !dbg !878
  tail call void @HudSprite_SetColor(ptr noundef %26, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %42) #5, !dbg !879
    #dbg_value(i32 0, !817, !DIExpression(), !830)
  br label %43, !dbg !880

43:                                               ; preds = %24, %43
  %44 = phi i64 [ 0, %24 ], [ %79, %43 ]
    #dbg_value(i64 %44, !817, !DIExpression(), !830)
  %45 = trunc nuw nsw i64 %44 to i32, !dbg !881
  %46 = getelementptr inbounds nuw %struct.HudDSprite, ptr addrspace(271) %5, i32 %45, !dbg !881
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !882
  tail call void @HudSprite_Show(ptr noundef %47, i32 noundef 1) #5, !dbg !883
  %48 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !884
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !885
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !884
  tail call void @HudSprite_InitTex(ptr noundef %47, ptr noundef %50, i32 noundef 1, i32 noundef 0) #5, !dbg !886
  tail call void @HudSprite_Center(ptr noundef %47) #5, !dbg !887
  %51 = getelementptr inbounds nuw [2 x i16], ptr @__const.HudNotice_UpdateFight.ofs, i64 %44, !dbg !888
  %52 = load i16, ptr %51, align 4, !dbg !888
  %53 = sitofp i16 %52 to float, !dbg !888
  %54 = fmul float %37, %53, !dbg !889
  %55 = fptosi float %54 to i32, !dbg !890
  %56 = getelementptr inbounds nuw i8, ptr %51, i64 2, !dbg !891
  %57 = load i16, ptr %56, align 2, !dbg !891
  %58 = sitofp i16 %57 to float, !dbg !891
  %59 = fmul float %37, %58, !dbg !892
  %60 = fptosi float %59 to i32, !dbg !893
  tail call void @HudSprite_Move(ptr noundef %47, i32 noundef %55, i32 noundef %60) #5, !dbg !894
  %61 = icmp samesign ult i64 %44, 6, !dbg !895
  %62 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !897
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 60, !dbg !897
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !897
  %65 = trunc i64 %44 to i32, !dbg !898
  %66 = sub i32 11, %65, !dbg !898
  %67 = select i1 %61, i32 %45, i32 %66, !dbg !898
  %68 = uitofp nneg i32 %67 to float, !dbg !897
  %69 = fdiv float %68, 3.000000e+01, !dbg !897
  %70 = fsub float %64, %69, !dbg !897
    #dbg_value(float %70, !819, !DIExpression(), !899)
  %71 = fcmp olt float %70, 0.000000e+00, !dbg !900
  %72 = fcmp ogt float %70, 1.000000e+00, !dbg !901
  %73 = select i1 %72, float 1.000000e+00, float %70, !dbg !901
  %74 = select i1 %71, float 0.000000e+00, float %73, !dbg !901
  %75 = tail call float @Port_powf(float noundef %74, float noundef 3.000000e+00) #5, !dbg !902
    #dbg_value(float %75, !819, !DIExpression(), !899)
  %76 = fmul float %75, 6.400000e+01, !dbg !903
    #dbg_value(float %76, !819, !DIExpression(), !899)
  %77 = fptoui float %76 to i8, !dbg !904
  %78 = zext i8 %77 to i32, !dbg !904
  tail call void @HudSprite_SetColor(ptr noundef %47, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %78) #5, !dbg !905
  %79 = add nuw nsw i64 %44, 1, !dbg !906
    #dbg_value(i64 %79, !817, !DIExpression(), !830)
  %80 = icmp eq i64 %79, 12, !dbg !907
  br i1 %80, label %81, label %43, !dbg !908, !llvm.loop !909

81:                                               ; preds = %43
  %82 = icmp eq i32 %29, 0, !dbg !912
  br i1 %82, label %156, label %83, !dbg !914

83:                                               ; preds = %81
    #dbg_value(i32 0, !817, !DIExpression(), !830)
  %84 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %84, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 1, !817, !DIExpression(), !830)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !920
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %86, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 2, !817, !DIExpression(), !830)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !920
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %88, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 3, !817, !DIExpression(), !830)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !920
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %90, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 4, !817, !DIExpression(), !830)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 140, !dbg !920
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %92, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 5, !817, !DIExpression(), !830)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 168, !dbg !920
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %94, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 6, !817, !DIExpression(), !830)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 196, !dbg !920
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %96, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 7, !817, !DIExpression(), !830)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 224, !dbg !920
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %98, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 8, !817, !DIExpression(), !830)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 252, !dbg !920
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %100, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 9, !817, !DIExpression(), !830)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 280, !dbg !920
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %102, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 10, !817, !DIExpression(), !830)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 308, !dbg !920
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %104, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 11, !817, !DIExpression(), !830)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 336, !dbg !920
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !915
  tail call void @HudSprite_Show(ptr noundef %106, i32 noundef 0) #5, !dbg !919
    #dbg_value(i32 12, !817, !DIExpression(), !830)
  tail call void @HudSprite_SetColor(ptr noundef %26, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !921
  %107 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !922
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 44, !dbg !923
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !924
  tail call void @Ramp_Start(ptr noundef %109, float noundef 0x3FD9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !925
  br label %151, !dbg !926

110:                                              ; preds = %0
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !927
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !929
  %113 = tail call i32 @Ramp_Step(ptr noundef %112) #5, !dbg !930
  %114 = icmp eq i32 %113, 0, !dbg !931
  br i1 %114, label %156, label %115, !dbg !932

115:                                              ; preds = %110
  %116 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !933
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 44, !dbg !935
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !936
  tail call void @Ramp_Start(ptr noundef %118, float noundef 0x3FDCCCCCC0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !937
  br label %151, !dbg !938

119:                                              ; preds = %0
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !939
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !941
  %122 = tail call i32 @Ramp_Step(ptr noundef %121) #5, !dbg !942
  %123 = icmp eq i32 %122, 0, !dbg !943
  br i1 %123, label %156, label %124, !dbg !944

124:                                              ; preds = %119
  %125 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !945
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 44, !dbg !947
  %127 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !948
  tail call void @Ramp_Start(ptr noundef %127, float noundef 0x3FC9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !949
  br label %151, !dbg !950

128:                                              ; preds = %0
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !951
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !953
  %131 = tail call i32 @Ramp_Step(ptr noundef %130) #5, !dbg !954
  %132 = icmp eq i32 %131, 0, !dbg !955
  br i1 %132, label %156, label %133, !dbg !956

133:                                              ; preds = %128
  %134 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !957
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 44, !dbg !959
  %136 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !960
  tail call void @Ramp_Start(ptr noundef %136, float noundef 0x3FC9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !961
  br label %151, !dbg !962

137:                                              ; preds = %0
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !963
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !964
  %140 = tail call i32 @Ramp_Step(ptr noundef %139) #5, !dbg !965
    #dbg_value(i32 %140, !816, !DIExpression(), !830)
  %141 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !966
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 60, !dbg !967
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !968
    #dbg_value(float %143, !818, !DIExpression(), !830)
  %144 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !969
  %145 = fmul float %143, 6.400000e+01, !dbg !970
  %146 = fptosi float %145 to i32, !dbg !971
  tail call void @HudSprite_SetRect(ptr noundef %144, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef %146) #5, !dbg !972
  tail call void @HudSprite_Center(ptr noundef %144) #5, !dbg !973
  %147 = icmp eq i32 %140, 0, !dbg !974
  br i1 %147, label %156, label %151, !dbg !976

148:                                              ; preds = %0
  %149 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !977
  tail call void @HudSprite_Show(ptr noundef %149, i32 noundef 0) #5, !dbg !978
  %150 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !979
  tail call void @HudSprite_Show(ptr noundef %150, i32 noundef 0) #5, !dbg !980
  br label %285, !dbg !981

151:                                              ; preds = %137, %83, %115, %124, %133
  %152 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !982
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 12, !dbg !982
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !982
  %155 = add nsw i32 %154, 1, !dbg !982
  store i32 %155, ptr addrspace(271) %153, align 4, !dbg !982
  br label %156, !dbg !983

156:                                              ; preds = %151, %137, %128, %119, %110, %81, %0
  %157 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !983
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 12, !dbg !984
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !984
  switch i32 %159, label %283 [
    i32 2, label %160
    i32 3, label %205
    i32 4, label %227
  ], !dbg !985

160:                                              ; preds = %156
  %161 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !986
  %162 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !988
  call void @HudSprite_Show(ptr noundef %162, i32 noundef 1) #5, !dbg !989
  %163 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !990
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !991
  %165 = addrspacecast ptr addrspace(271) %164 to ptr, !dbg !990
  call void @HudSprite_InitTex(ptr noundef %162, ptr noundef %165, i32 noundef 7, i32 noundef 0) #5, !dbg !992
  call void @HudSprite_SetRect(ptr noundef %162, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !993
  %166 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !994
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 16, !dbg !995
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !995
  %169 = mul nsw i32 %168, 42, !dbg !996
  %170 = add nsw i32 %169, 42, !dbg !997
  call void @HudSprite_SetUv(ptr noundef %162, i32 noundef 0, i32 noundef 512, i32 noundef %169, i32 noundef %170) #5, !dbg !998
  call void @HudSprite_Center(ptr noundef %162) #5, !dbg !999
  %171 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1000
  store float 0.000000e+00, ptr %171, align 4, !dbg !1001, !DIAssignID !1002
    #dbg_assign(float 0.000000e+00, !807, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1002, ptr %171, !DIExpression(), !830)
  %172 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1003
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 60, !dbg !1004
  %174 = load float, ptr addrspace(271) %173, align 4, !dbg !1004
  %175 = fsub float 1.000000e+00, %174, !dbg !1005
    #dbg_assign(float %175, !807, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1006, ptr %1, !DIExpression(), !830)
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !1007
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 382, !dbg !1008
  %178 = load i16, ptr addrspace(271) %177, align 2, !dbg !1008
  %179 = sext i16 %178 to i32, !dbg !1008
  %180 = load i16, ptr addrspace(271) %176, align 4, !dbg !1009
  %181 = sext i16 %180 to i32, !dbg !1009
  %182 = sub nsw i32 %179, %181, !dbg !1010
  %183 = sitofp i32 %182 to float, !dbg !1011
  %184 = fneg float %183, !dbg !1012
  %185 = fmul float %175, %184, !dbg !1012
  store float %185, ptr %1, align 4, !dbg !1013, !DIAssignID !1014
    #dbg_assign(float %185, !807, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1014, ptr %1, !DIExpression(), !830)
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 386, !dbg !1015
  %187 = load i16, ptr addrspace(271) %186, align 2, !dbg !1015
  %188 = sext i16 %187 to i32, !dbg !1015
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !1016
  %190 = load i16, ptr addrspace(271) %189, align 4, !dbg !1016
  %191 = sext i16 %190 to i32, !dbg !1016
  %192 = sub nsw i32 %188, %191, !dbg !1017
  %193 = sitofp i32 %192 to float, !dbg !1018
  %194 = call float @llvm.copysign.f32(float 0.000000e+00, float %193), !dbg !1019
  store float %194, ptr %171, align 4, !dbg !1020, !DIAssignID !1021
    #dbg_assign(float %194, !807, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1021, ptr %171, !DIExpression(), !830)
  %195 = fptosi float %185 to i32, !dbg !1022
  call void @HudSprite_Move(ptr noundef %162, i32 noundef %195, i32 noundef 0) #5, !dbg !1023
  call void @HudSprite_SetColor(ptr noundef %162, i32 noundef 192, i32 noundef 112, i32 noundef 96, i32 noundef 128) #5, !dbg !1024
  %196 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1025
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 16, !dbg !1026
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !1027
  %199 = add nsw i32 %198, 1, !dbg !1028
  store i32 %199, ptr addrspace(271) %197, align 4, !dbg !1029
  %200 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1030
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 16, !dbg !1032
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1032
  %203 = icmp sgt i32 %202, 2, !dbg !1033
  br i1 %203, label %204, label %285, !dbg !1034

204:                                              ; preds = %160
  store i32 0, ptr addrspace(271) %201, align 4, !dbg !1035
  br label %285, !dbg !1037

205:                                              ; preds = %156
  %206 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !1038
  %207 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1040
  call void @HudSprite_Show(ptr noundef %207, i32 noundef 1) #5, !dbg !1041
  %208 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1042
  %209 = load ptr addrspace(271), ptr addrspace(271) %208, align 4, !dbg !1043
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !1042
  call void @HudSprite_InitTex(ptr noundef %207, ptr noundef %210, i32 noundef 7, i32 noundef 0) #5, !dbg !1044
  call void @HudSprite_SetRect(ptr noundef %207, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !1045
  %211 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1046
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 16, !dbg !1047
  %213 = load i32, ptr addrspace(271) %212, align 4, !dbg !1047
  %214 = mul nsw i32 %213, 42, !dbg !1048
  %215 = add nsw i32 %214, 42, !dbg !1049
  call void @HudSprite_SetUv(ptr noundef %207, i32 noundef 0, i32 noundef 512, i32 noundef %214, i32 noundef %215) #5, !dbg !1050
  call void @HudSprite_Center(ptr noundef %207) #5, !dbg !1051
  %216 = call i32 @Rand_IntRange(i32 noundef -16, i32 noundef 16) #5, !dbg !1052
  store i32 %216, ptr %1, align 4, !dbg !1053, !DIAssignID !1054
    #dbg_assign(i32 %216, !807, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1054, ptr %1, !DIExpression(), !830)
  %217 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1055
  store i32 0, ptr %217, align 4, !dbg !1056, !DIAssignID !1057
    #dbg_assign(i32 0, !807, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1057, ptr %217, !DIExpression(), !830)
  call void @HudSprite_Move(ptr noundef %207, i32 noundef %216, i32 noundef 0) #5, !dbg !1058
  call void @HudSprite_SetColor(ptr noundef %207, i32 noundef 192, i32 noundef 112, i32 noundef 96, i32 noundef 128) #5, !dbg !1059
  %218 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1060
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !1061
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1062
  %221 = add nsw i32 %220, 1, !dbg !1063
  store i32 %221, ptr addrspace(271) %219, align 4, !dbg !1064
  %222 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1065
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 16, !dbg !1067
  %224 = load i32, ptr addrspace(271) %223, align 4, !dbg !1067
  %225 = icmp sgt i32 %224, 2, !dbg !1068
  br i1 %225, label %226, label %285, !dbg !1069

226:                                              ; preds = %205
  store i32 0, ptr addrspace(271) %223, align 4, !dbg !1070
  br label %285, !dbg !1072

227:                                              ; preds = %156
  %228 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !1073
  %229 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1074
  call void @HudSprite_Show(ptr noundef %229, i32 noundef 1) #5, !dbg !1075
  %230 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1076
  %231 = load ptr addrspace(271), ptr addrspace(271) %230, align 4, !dbg !1077
  %232 = addrspacecast ptr addrspace(271) %231 to ptr, !dbg !1076
  call void @HudSprite_InitTex(ptr noundef %229, ptr noundef %232, i32 noundef 7, i32 noundef 0) #5, !dbg !1078
  call void @HudSprite_SetRect(ptr noundef %229, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !1079
  %233 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1080
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 16, !dbg !1081
  %235 = load i32, ptr addrspace(271) %234, align 4, !dbg !1081
  %236 = mul nsw i32 %235, 42, !dbg !1082
  %237 = add nsw i32 %236, 42, !dbg !1083
  call void @HudSprite_SetUv(ptr noundef %229, i32 noundef 0, i32 noundef 512, i32 noundef %236, i32 noundef %237) #5, !dbg !1084
  call void @HudSprite_Center(ptr noundef %229) #5, !dbg !1085
  %238 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1086
  store float 0.000000e+00, ptr %238, align 4, !dbg !1087, !DIAssignID !1088
    #dbg_assign(float 0.000000e+00, !807, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1088, ptr %238, !DIExpression(), !830)
  %239 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1089
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 60, !dbg !1090
  %241 = load float, ptr addrspace(271) %240, align 4, !dbg !1090
  %242 = fsub float 1.000000e+00, %241, !dbg !1091
    #dbg_assign(float %242, !807, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1092, ptr %1, !DIExpression(), !830)
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !1093
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 382, !dbg !1094
  %245 = load i16, ptr addrspace(271) %244, align 2, !dbg !1094
  %246 = sext i16 %245 to i32, !dbg !1094
  %247 = load i16, ptr addrspace(271) %243, align 4, !dbg !1095
  %248 = sext i16 %247 to i32, !dbg !1095
  %249 = sub nsw i32 %246, %248, !dbg !1096
  %250 = sitofp i32 %249 to float, !dbg !1097
  %251 = fmul float %242, %250, !dbg !1098
  store float %251, ptr %1, align 4, !dbg !1099, !DIAssignID !1100
    #dbg_assign(float %251, !807, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1100, ptr %1, !DIExpression(), !830)
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 386, !dbg !1101
  %253 = load i16, ptr addrspace(271) %252, align 2, !dbg !1101
  %254 = sext i16 %253 to i32, !dbg !1101
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !1102
  %256 = load i16, ptr addrspace(271) %255, align 4, !dbg !1102
  %257 = sext i16 %256 to i32, !dbg !1102
  %258 = sub nsw i32 %254, %257, !dbg !1103
  %259 = sitofp i32 %258 to float, !dbg !1104
  %260 = call float @llvm.copysign.f32(float 0.000000e+00, float %259), !dbg !1105
  store float %260, ptr %238, align 4, !dbg !1106, !DIAssignID !1107
    #dbg_assign(float %260, !807, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1107, ptr %238, !DIExpression(), !830)
  %261 = fptosi float %251 to i32, !dbg !1108
  call void @HudSprite_Move(ptr noundef %229, i32 noundef %261, i32 noundef 0) #5, !dbg !1109
  %262 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1110
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 60, !dbg !1111
  %264 = load float, ptr addrspace(271) %263, align 4, !dbg !1112
    #dbg_value(float %264, !823, !DIExpression(), !1113)
  %265 = fmul float %264, 1.920000e+02, !dbg !1114
  %266 = fptoui float %265 to i8, !dbg !1115
  %267 = zext i8 %266 to i32, !dbg !1115
  %268 = fmul float %264, 1.120000e+02, !dbg !1116
  %269 = fptoui float %268 to i8, !dbg !1117
  %270 = zext i8 %269 to i32, !dbg !1117
  %271 = fmul float %264, 9.600000e+01, !dbg !1118
  %272 = fptoui float %271 to i8, !dbg !1119
  %273 = zext i8 %272 to i32, !dbg !1119
  call void @HudSprite_SetColor(ptr noundef %229, i32 noundef %267, i32 noundef %270, i32 noundef %273, i32 noundef 128) #5, !dbg !1120
  %274 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1121
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 16, !dbg !1122
  %276 = load i32, ptr addrspace(271) %275, align 4, !dbg !1123
  %277 = add nsw i32 %276, 1, !dbg !1124
  store i32 %277, ptr addrspace(271) %275, align 4, !dbg !1125
  %278 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1126
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 16, !dbg !1128
  %280 = load i32, ptr addrspace(271) %279, align 4, !dbg !1128
  %281 = icmp sgt i32 %280, 2, !dbg !1129
  br i1 %281, label %282, label %285, !dbg !1130

282:                                              ; preds = %227
  store i32 0, ptr addrspace(271) %279, align 4, !dbg !1131
  br label %285, !dbg !1133

283:                                              ; preds = %156
  %284 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1134
  tail call void @HudSprite_Show(ptr noundef %284, i32 noundef 0) #5, !dbg !1136
  br label %285

285:                                              ; preds = %204, %160, %283, %282, %227, %205, %226, %148
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !1137
  ret void, !dbg !1138
}

; Function Attrs: noimplicitfloat
declare !dbg !1139 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1142 dso_local void @HudSprite_SetUv(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1143 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawKo() local_unnamed_addr #0 !dbg !1147 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1150
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1152
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1152
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1153
  %5 = and i32 %4, 1, !dbg !1154
  %6 = icmp eq i32 %5, 0, !dbg !1155
  br i1 %6, label %7, label %12, !dbg !1156

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 27, !dbg !1157
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !1157
  %10 = zext i8 %9 to i32, !dbg !1158
  %11 = shl nuw nsw i32 %10, 1, !dbg !1159
  br label %12, !dbg !1160

12:                                               ; preds = %0, %7
  %13 = phi i32 [ %11, %7 ], [ 0, %0 ], !dbg !1160
  %14 = tail call i32 @Port_EsenciaFinishCue(i32 noundef 2, i32 noundef %13) #5, !dbg !1161
  %15 = icmp eq i32 %14, 0, !dbg !1162
  br i1 %15, label %16, label %71, !dbg !1163

16:                                               ; preds = %12
  tail call void @HudGfx_ClearAlpha() #5, !dbg !1164
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginMask) #5, !dbg !1165
  %17 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1166
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !1167
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !1167
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 392, !dbg !1166
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1168
  %22 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !1169
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1170
  tail call void @HudSprite_Draw(ptr noundef %21, ptr noundef %23, i32 noundef 0) #5, !dbg !1171
  %24 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1172
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !1173
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1173
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1174
  %28 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !1175
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1176
  tail call void @HudSprite_Draw(ptr noundef %27, ptr noundef %29, i32 noundef 1) #5, !dbg !1177
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndMask) #5, !dbg !1178
    #dbg_value(i32 0, !1149, !DIExpression(), !1179)
    #dbg_value(i32 0, !1149, !DIExpression(), !1179)
  %30 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1180
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !1183
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1183
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !1180
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1184
  %35 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !1185
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1186
  tail call void @HudSprite_Draw(ptr noundef %34, ptr noundef %36, i32 noundef 0) #5, !dbg !1187
    #dbg_value(i32 1, !1149, !DIExpression(), !1179)
  %37 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1180
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !1183
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !1183
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 56, !dbg !1180
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1184
  %42 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !1185
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !1186
  tail call void @HudSprite_Draw(ptr noundef %41, ptr noundef %43, i32 noundef 0) #5, !dbg !1187
    #dbg_value(i32 2, !1149, !DIExpression(), !1179)
  %44 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1180
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !1183
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !1183
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 84, !dbg !1180
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1184
  %49 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !1185
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1186
  tail call void @HudSprite_Draw(ptr noundef %48, ptr noundef %50, i32 noundef 0) #5, !dbg !1187
    #dbg_value(i32 3, !1149, !DIExpression(), !1179)
  %51 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1180
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !1183
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1183
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 112, !dbg !1180
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1184
  %56 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !1185
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1186
  tail call void @HudSprite_Draw(ptr noundef %55, ptr noundef %57, i32 noundef 0) #5, !dbg !1187
    #dbg_value(i32 4, !1149, !DIExpression(), !1179)
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginAddAlpha) #5, !dbg !1188
  %58 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1189
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !1190
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !1190
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1191
  %62 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !1192
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1193
  tail call void @HudSprite_Draw(ptr noundef %61, ptr noundef %63, i32 noundef 0) #5, !dbg !1194
  %64 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1195
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 4, !dbg !1196
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !1196
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 364, !dbg !1195
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1197
  %69 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !1198
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !1199
  tail call void @HudSprite_Draw(ptr noundef %68, ptr noundef %70, i32 noundef 1) #5, !dbg !1200
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndAddAlpha) #5, !dbg !1201
  br label %71, !dbg !1202

71:                                               ; preds = %12, %16
  ret void, !dbg !1203
}

; Function Attrs: noimplicitfloat
declare !dbg !1204 dso_local i32 @Port_EsenciaFinishCue(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateKo() local_unnamed_addr #0 !dbg !1207 {
  %1 = alloca %union.HudNoticeVec, align 4, !DIAssignID !1227
    #dbg_assign(i1 poison, !1213, !DIExpression(), !1227, ptr %1, !DIExpression(), !1228)
  %2 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1229
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !1230
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1230
    #dbg_value(ptr addrspace(271) %4, !1209, !DIExpression(), !1228)
    #dbg_value(ptr addrspace(271) %4, !1210, !DIExpression(DW_OP_plus_uconst, 28, DW_OP_stack_value), !1228)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 364, !dbg !1231
    #dbg_value(ptr addrspace(271) %5, !1211, !DIExpression(), !1228)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 392, !dbg !1232
    #dbg_value(ptr addrspace(271) %6, !1212, !DIExpression(), !1228)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !1233
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !1234
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1235
  switch i32 %8, label %354 [
    i32 0, label %9
    i32 1, label %31
    i32 2, label %160
    i32 3, label %293
    i32 4, label %306
    i32 5, label %319
    i32 6, label %332
    i32 7, label %349
  ], !dbg !1236

9:                                                ; preds = %0
  %10 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1237
  tail call void @HudSprite_Show(ptr noundef %10, i32 noundef 1) #5, !dbg !1238
  %11 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1239
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1240
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1239
  tail call void @HudSprite_InitTex(ptr noundef %10, ptr noundef %13, i32 noundef 2, i32 noundef 0) #5, !dbg !1241
  tail call void @HudSprite_Center(ptr noundef %10) #5, !dbg !1242
  %14 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1243
  tail call void @HudSprite_Show(ptr noundef %14, i32 noundef 1) #5, !dbg !1244
  tail call void @HudSprite_InitPlain(ptr noundef %14, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !1245
  tail call void @HudSprite_SetRect(ptr noundef %14, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 448) #5, !dbg !1246
  tail call void @HudSprite_Center(ptr noundef %14) #5, !dbg !1247
    #dbg_value(ptr addrspace(271) undef, !1214, !DIExpression(), !1228)
    #dbg_value(i32 3, !1215, !DIExpression(), !1228)
  %15 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1248
    #dbg_value(ptr addrspace(271) %15, !1217, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1249)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 68, !dbg !1250
    #dbg_value(ptr addrspace(271) %16, !1214, !DIExpression(), !1228)
  store float 0.000000e+00, ptr addrspace(271) %16, align 4, !dbg !1251
    #dbg_value(i32 2, !1215, !DIExpression(), !1228)
  %17 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1248
    #dbg_value(ptr addrspace(271) %17, !1217, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1249)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 72, !dbg !1252
    #dbg_value(ptr addrspace(271) %18, !1214, !DIExpression(), !1228)
  store float 0.000000e+00, ptr addrspace(271) %18, align 4, !dbg !1253
    #dbg_value(i32 1, !1215, !DIExpression(), !1228)
  %19 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1248
    #dbg_value(ptr addrspace(271) %19, !1217, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1249)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 76, !dbg !1254
    #dbg_value(ptr addrspace(271) %20, !1214, !DIExpression(), !1228)
  store float 0.000000e+00, ptr addrspace(271) %20, align 4, !dbg !1255
    #dbg_value(i32 0, !1215, !DIExpression(), !1228)
  %21 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1248
    #dbg_value(ptr addrspace(271) %21, !1217, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1249)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 80, !dbg !1256
    #dbg_value(ptr addrspace(271) %22, !1214, !DIExpression(), !1228)
  store float 0.000000e+00, ptr addrspace(271) %22, align 4, !dbg !1257
    #dbg_value(i32 -1, !1215, !DIExpression(), !1228)
  %23 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1258
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 44, !dbg !1259
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1260
  tail call void @Ramp_Start(ptr noundef %25, float noundef 0x3FC3333320000000, float noundef 0.000000e+00, float noundef 5.000000e-01) #5, !dbg !1261
  %26 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1262
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 12, !dbg !1263
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1264
  %29 = add nsw i32 %28, 1, !dbg !1265
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !1266
  %30 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1267
  br label %31, !dbg !1262

31:                                               ; preds = %0, %9
  %32 = phi ptr addrspace(271) [ %30, %9 ], [ %2, %0 ], !dbg !1267
  %33 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1268
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 60, !dbg !1269
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1269
  %36 = fmul float %35, 0x400921FB40000000, !dbg !1270
  %37 = tail call float @Mathf_Sin(float noundef %36) #5, !dbg !1271
    #dbg_value(float %37, !1216, !DIExpression(), !1228)
    #dbg_value(i32 0, !1215, !DIExpression(), !1228)
  %38 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1272
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 76, !dbg !1272
  %40 = load float, ptr addrspace(271) %39, align 4, !dbg !1275
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 80, !dbg !1276
  store float %40, ptr addrspace(271) %41, align 4, !dbg !1277
    #dbg_value(i32 1, !1215, !DIExpression(), !1228)
  %42 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1272
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 72, !dbg !1272
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !1278
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 76, !dbg !1276
  store float %44, ptr addrspace(271) %45, align 4, !dbg !1279
    #dbg_value(i32 2, !1215, !DIExpression(), !1228)
  %46 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1272
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 68, !dbg !1280
  %48 = load float, ptr addrspace(271) %47, align 4, !dbg !1281
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 72, !dbg !1276
  store float %48, ptr addrspace(271) %49, align 4, !dbg !1282
    #dbg_value(i32 3, !1215, !DIExpression(), !1228)
  %50 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1283
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 68, !dbg !1284
  store float %37, ptr addrspace(271) %51, align 4, !dbg !1285
  tail call void @HudSprite_Show(ptr noundef %33, i32 noundef 1) #5, !dbg !1286
  %52 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1287
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1288
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1287
  tail call void @HudSprite_InitTex(ptr noundef %33, ptr noundef %54, i32 noundef 2, i32 noundef 0) #5, !dbg !1289
  tail call void @HudSprite_Center(ptr noundef %33) #5, !dbg !1290
  %55 = fmul float %37, 0x3FD9999980000000, !dbg !1291
  %56 = fadd float %55, 1.000000e+00, !dbg !1292
  tail call void @HudSprite_Scale(ptr noundef %33, float noundef %56, float noundef %56) #5, !dbg !1293
  %57 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1294
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 60, !dbg !1295
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !1295
  %60 = fmul float %59, 2.560000e+02, !dbg !1296
  %61 = fcmp olt float %60, 0.000000e+00, !dbg !1297
  br i1 %61, label %67, label %62, !dbg !1298

62:                                               ; preds = %31
  %63 = fcmp ogt float %60, 1.280000e+02, !dbg !1299
  br i1 %63, label %67, label %64, !dbg !1300

64:                                               ; preds = %62
  %65 = fptoui float %60 to i8, !dbg !1301
  %66 = zext i8 %65 to i32, !dbg !1301
  br label %67, !dbg !1302

67:                                               ; preds = %64, %62, %31
  %68 = phi i32 [ 0, %31 ], [ %66, %64 ], [ 128, %62 ], !dbg !1303
    #dbg_value(float poison, !1216, !DIExpression(), !1228)
  tail call void @HudSprite_SetColor(ptr noundef %33, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %68) #5, !dbg !1304
    #dbg_value(i32 0, !1215, !DIExpression(), !1228)
    #dbg_value(i32 0, !1215, !DIExpression(), !1228)
  %69 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1305
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 68, !dbg !1308
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 72, !dbg !1305
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !1309
    #dbg_value(float %72, !1216, !DIExpression(), !1228)
  %73 = load float, ptr addrspace(271) %70, align 4, !dbg !1310
  %74 = fcmp une float %72, %73, !dbg !1312
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !1313
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !1313
  %77 = zext i1 %74 to i32
  tail call void @HudSprite_Show(ptr noundef %76, i32 noundef %77) #5, !dbg !1313
  %78 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1314
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !1315
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1314
  tail call void @HudSprite_InitTex(ptr noundef %76, ptr noundef %80, i32 noundef 2, i32 noundef 0) #5, !dbg !1316
  tail call void @HudSprite_Center(ptr noundef %76) #5, !dbg !1317
  %81 = fmul float %72, 0x3FD9999980000000, !dbg !1318
  %82 = fadd float %81, 1.000000e+00, !dbg !1319
  tail call void @HudSprite_Scale(ptr noundef %76, float noundef %82, float noundef %82) #5, !dbg !1320
  %83 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1321
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 60, !dbg !1322
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !1322
  %86 = fmul float %85, 2.560000e+02, !dbg !1323
  %87 = fcmp olt float %86, 0.000000e+00, !dbg !1324
  br i1 %87, label %93, label %88, !dbg !1325

88:                                               ; preds = %67
  %89 = fcmp ogt float %86, 4.800000e+01, !dbg !1326
  br i1 %89, label %93, label %90, !dbg !1327

90:                                               ; preds = %88
  %91 = fptoui float %86 to i8, !dbg !1328
  %92 = zext i8 %91 to i32, !dbg !1328
  br label %93, !dbg !1329

93:                                               ; preds = %90, %88, %67
  %94 = phi i32 [ 0, %67 ], [ %92, %90 ], [ 48, %88 ], !dbg !1330
    #dbg_value(float poison, !1216, !DIExpression(), !1228)
  tail call void @HudSprite_SetColor(ptr noundef %76, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %94) #5, !dbg !1331
    #dbg_value(i32 1, !1215, !DIExpression(), !1228)
  %95 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1305
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 68, !dbg !1308
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 76, !dbg !1305
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !1332
    #dbg_value(float %98, !1216, !DIExpression(), !1228)
  %99 = load float, ptr addrspace(271) %96, align 4, !dbg !1310
  %100 = fcmp une float %98, %99, !dbg !1333
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !1313
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !1313
  %103 = zext i1 %100 to i32
  tail call void @HudSprite_Show(ptr noundef %102, i32 noundef %103) #5, !dbg !1313
  %104 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1314
  %105 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !1315
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !1314
  tail call void @HudSprite_InitTex(ptr noundef %102, ptr noundef %106, i32 noundef 2, i32 noundef 0) #5, !dbg !1316
  tail call void @HudSprite_Center(ptr noundef %102) #5, !dbg !1317
  %107 = fmul float %98, 0x3FD9999980000000, !dbg !1318
  %108 = fadd float %107, 1.000000e+00, !dbg !1319
  tail call void @HudSprite_Scale(ptr noundef %102, float noundef %108, float noundef %108) #5, !dbg !1320
  %109 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1321
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 60, !dbg !1322
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !1322
  %112 = fmul float %111, 2.560000e+02, !dbg !1323
  %113 = fcmp olt float %112, 0.000000e+00, !dbg !1334
  br i1 %113, label %119, label %114, !dbg !1335

114:                                              ; preds = %93
  %115 = fcmp ogt float %112, 4.800000e+01, !dbg !1336
  br i1 %115, label %119, label %116, !dbg !1337

116:                                              ; preds = %114
  %117 = fptoui float %112 to i8, !dbg !1328
  %118 = zext i8 %117 to i32, !dbg !1328
  br label %119, !dbg !1329

119:                                              ; preds = %116, %114, %93
  %120 = phi i32 [ 0, %93 ], [ %118, %116 ], [ 48, %114 ], !dbg !1338
    #dbg_value(float poison, !1216, !DIExpression(), !1228)
  tail call void @HudSprite_SetColor(ptr noundef %102, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %120) #5, !dbg !1331
    #dbg_value(i32 2, !1215, !DIExpression(), !1228)
  %121 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1305
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 68, !dbg !1308
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 80, !dbg !1305
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !1339
    #dbg_value(float %124, !1216, !DIExpression(), !1228)
  %125 = load float, ptr addrspace(271) %122, align 4, !dbg !1310
  %126 = fcmp une float %124, %125, !dbg !1340
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !1313
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !1313
  %129 = zext i1 %126 to i32
  tail call void @HudSprite_Show(ptr noundef %128, i32 noundef %129) #5, !dbg !1313
  %130 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1314
  %131 = load ptr addrspace(271), ptr addrspace(271) %130, align 4, !dbg !1315
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !1314
  tail call void @HudSprite_InitTex(ptr noundef %128, ptr noundef %132, i32 noundef 2, i32 noundef 0) #5, !dbg !1316
  tail call void @HudSprite_Center(ptr noundef %128) #5, !dbg !1317
  %133 = fmul float %124, 0x3FD9999980000000, !dbg !1318
  %134 = fadd float %133, 1.000000e+00, !dbg !1319
  tail call void @HudSprite_Scale(ptr noundef %128, float noundef %134, float noundef %134) #5, !dbg !1320
  %135 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1321
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 60, !dbg !1322
  %137 = load float, ptr addrspace(271) %136, align 4, !dbg !1322
  %138 = fmul float %137, 2.560000e+02, !dbg !1323
  %139 = fcmp olt float %138, 0.000000e+00, !dbg !1341
  br i1 %139, label %145, label %140, !dbg !1342

140:                                              ; preds = %119
  %141 = fcmp ogt float %138, 4.800000e+01, !dbg !1343
  br i1 %141, label %145, label %142, !dbg !1344

142:                                              ; preds = %140
  %143 = fptoui float %138 to i8, !dbg !1328
  %144 = zext i8 %143 to i32, !dbg !1328
  br label %145, !dbg !1329

145:                                              ; preds = %142, %140, %119
  %146 = phi i32 [ 0, %119 ], [ %144, %142 ], [ 48, %140 ], !dbg !1345
    #dbg_value(float poison, !1216, !DIExpression(), !1228)
  tail call void @HudSprite_SetColor(ptr noundef %128, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %146) #5, !dbg !1331
    #dbg_value(i32 3, !1215, !DIExpression(), !1228)
  %147 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1346
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 44, !dbg !1348
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !1349
  %150 = tail call i32 @Ramp_Step(ptr noundef %149) #5, !dbg !1350
  %151 = icmp eq i32 %150, 0, !dbg !1351
  br i1 %151, label %354, label %152, !dbg !1352

152:                                              ; preds = %145
  %153 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1353
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 44, !dbg !1355
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !1356
  tail call void @Ramp_Start(ptr noundef %155, float noundef 0x3FD9999980000000, float noundef 5.000000e-01, float noundef 1.000000e+00) #5, !dbg !1357
  %156 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1358
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 12, !dbg !1359
  %158 = load i32, ptr addrspace(271) %157, align 4, !dbg !1360
  %159 = add nsw i32 %158, 1, !dbg !1361
  store i32 %159, ptr addrspace(271) %157, align 4, !dbg !1362
  br label %354, !dbg !1363

160:                                              ; preds = %0
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 60, !dbg !1364
  %162 = load float, ptr addrspace(271) %161, align 4, !dbg !1364
  %163 = fmul float %162, 0x400921FB40000000, !dbg !1365
  %164 = tail call float @Mathf_Sin(float noundef %163) #5, !dbg !1366
    #dbg_value(float %164, !1216, !DIExpression(), !1228)
    #dbg_value(i32 0, !1215, !DIExpression(), !1228)
  %165 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1367
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 76, !dbg !1367
  %167 = load float, ptr addrspace(271) %166, align 4, !dbg !1370
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 80, !dbg !1371
  store float %167, ptr addrspace(271) %168, align 4, !dbg !1372
    #dbg_value(i32 1, !1215, !DIExpression(), !1228)
  %169 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1367
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 72, !dbg !1367
  %171 = load float, ptr addrspace(271) %170, align 4, !dbg !1373
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 76, !dbg !1371
  store float %171, ptr addrspace(271) %172, align 4, !dbg !1374
    #dbg_value(i32 2, !1215, !DIExpression(), !1228)
  %173 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1367
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 68, !dbg !1375
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !1376
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 72, !dbg !1371
  store float %175, ptr addrspace(271) %176, align 4, !dbg !1377
    #dbg_value(i32 3, !1215, !DIExpression(), !1228)
  %177 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1378
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 68, !dbg !1379
  store float %164, ptr addrspace(271) %178, align 4, !dbg !1380
  %179 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1381
  tail call void @HudSprite_Show(ptr noundef %179, i32 noundef 1) #5, !dbg !1382
  %180 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1383
  %181 = load ptr addrspace(271), ptr addrspace(271) %180, align 4, !dbg !1384
  %182 = addrspacecast ptr addrspace(271) %181 to ptr, !dbg !1383
  tail call void @HudSprite_InitTex(ptr noundef %179, ptr noundef %182, i32 noundef 2, i32 noundef 0) #5, !dbg !1385
  tail call void @HudSprite_Center(ptr noundef %179) #5, !dbg !1386
  %183 = fmul float %164, 0x3FD9999980000000, !dbg !1387
  %184 = fadd float %183, 1.000000e+00, !dbg !1388
  tail call void @HudSprite_Scale(ptr noundef %179, float noundef %184, float noundef %184) #5, !dbg !1389
  %185 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1390
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 60, !dbg !1391
  %187 = load float, ptr addrspace(271) %186, align 4, !dbg !1391
  %188 = fmul float %187, 2.560000e+02, !dbg !1392
  %189 = fcmp olt float %188, 0.000000e+00, !dbg !1393
  br i1 %189, label %195, label %190, !dbg !1394

190:                                              ; preds = %160
  %191 = fcmp ogt float %188, 1.280000e+02, !dbg !1395
  br i1 %191, label %195, label %192, !dbg !1396

192:                                              ; preds = %190
  %193 = fptoui float %188 to i8, !dbg !1397
  %194 = zext i8 %193 to i32, !dbg !1397
  br label %195, !dbg !1398

195:                                              ; preds = %192, %190, %160
  %196 = phi i32 [ 0, %160 ], [ %194, %192 ], [ 128, %190 ], !dbg !1399
    #dbg_value(float poison, !1216, !DIExpression(), !1228)
  tail call void @HudSprite_SetColor(ptr noundef %179, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %196) #5, !dbg !1400
    #dbg_value(i32 0, !1215, !DIExpression(), !1228)
    #dbg_value(i32 0, !1215, !DIExpression(), !1228)
  %197 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1401
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 68, !dbg !1404
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 72, !dbg !1401
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !1405
    #dbg_value(float %200, !1216, !DIExpression(), !1228)
  %201 = load float, ptr addrspace(271) %198, align 4, !dbg !1406
  %202 = fcmp une float %200, %201, !dbg !1408
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !1409
  %204 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !1409
  %205 = zext i1 %202 to i32
  tail call void @HudSprite_Show(ptr noundef %204, i32 noundef %205) #5, !dbg !1409
  %206 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1410
  %207 = load ptr addrspace(271), ptr addrspace(271) %206, align 4, !dbg !1411
  %208 = addrspacecast ptr addrspace(271) %207 to ptr, !dbg !1410
  tail call void @HudSprite_InitTex(ptr noundef %204, ptr noundef %208, i32 noundef 2, i32 noundef 0) #5, !dbg !1412
  tail call void @HudSprite_Center(ptr noundef %204) #5, !dbg !1413
  %209 = fmul float %200, 0x3FD9999980000000, !dbg !1414
  %210 = fadd float %209, 1.000000e+00, !dbg !1415
  tail call void @HudSprite_Scale(ptr noundef %204, float noundef %210, float noundef %210) #5, !dbg !1416
  %211 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1417
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 60, !dbg !1418
  %213 = load float, ptr addrspace(271) %212, align 4, !dbg !1418
  %214 = fmul float %213, 2.560000e+02, !dbg !1419
  %215 = fcmp olt float %214, 0.000000e+00, !dbg !1420
  br i1 %215, label %221, label %216, !dbg !1421

216:                                              ; preds = %195
  %217 = fcmp ogt float %214, 4.800000e+01, !dbg !1422
  br i1 %217, label %221, label %218, !dbg !1423

218:                                              ; preds = %216
  %219 = fptoui float %214 to i8, !dbg !1424
  %220 = zext i8 %219 to i32, !dbg !1424
  br label %221, !dbg !1425

221:                                              ; preds = %218, %216, %195
  %222 = phi i32 [ 0, %195 ], [ %220, %218 ], [ 48, %216 ], !dbg !1426
    #dbg_value(float poison, !1216, !DIExpression(), !1228)
  tail call void @HudSprite_SetColor(ptr noundef %204, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %222) #5, !dbg !1427
    #dbg_value(i32 1, !1215, !DIExpression(), !1228)
  %223 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1401
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 68, !dbg !1404
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 76, !dbg !1401
  %226 = load float, ptr addrspace(271) %225, align 4, !dbg !1428
    #dbg_value(float %226, !1216, !DIExpression(), !1228)
  %227 = load float, ptr addrspace(271) %224, align 4, !dbg !1406
  %228 = fcmp une float %226, %227, !dbg !1429
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !1409
  %230 = addrspacecast ptr addrspace(271) %229 to ptr, !dbg !1409
  %231 = zext i1 %228 to i32
  tail call void @HudSprite_Show(ptr noundef %230, i32 noundef %231) #5, !dbg !1409
  %232 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1410
  %233 = load ptr addrspace(271), ptr addrspace(271) %232, align 4, !dbg !1411
  %234 = addrspacecast ptr addrspace(271) %233 to ptr, !dbg !1410
  tail call void @HudSprite_InitTex(ptr noundef %230, ptr noundef %234, i32 noundef 2, i32 noundef 0) #5, !dbg !1412
  tail call void @HudSprite_Center(ptr noundef %230) #5, !dbg !1413
  %235 = fmul float %226, 0x3FD9999980000000, !dbg !1414
  %236 = fadd float %235, 1.000000e+00, !dbg !1415
  tail call void @HudSprite_Scale(ptr noundef %230, float noundef %236, float noundef %236) #5, !dbg !1416
  %237 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1417
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 60, !dbg !1418
  %239 = load float, ptr addrspace(271) %238, align 4, !dbg !1418
  %240 = fmul float %239, 2.560000e+02, !dbg !1419
  %241 = fcmp olt float %240, 0.000000e+00, !dbg !1430
  br i1 %241, label %247, label %242, !dbg !1431

242:                                              ; preds = %221
  %243 = fcmp ogt float %240, 4.800000e+01, !dbg !1432
  br i1 %243, label %247, label %244, !dbg !1433

244:                                              ; preds = %242
  %245 = fptoui float %240 to i8, !dbg !1424
  %246 = zext i8 %245 to i32, !dbg !1424
  br label %247, !dbg !1425

247:                                              ; preds = %244, %242, %221
  %248 = phi i32 [ 0, %221 ], [ %246, %244 ], [ 48, %242 ], !dbg !1434
    #dbg_value(float poison, !1216, !DIExpression(), !1228)
  tail call void @HudSprite_SetColor(ptr noundef %230, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %248) #5, !dbg !1427
    #dbg_value(i32 2, !1215, !DIExpression(), !1228)
  %249 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1401
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 68, !dbg !1404
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 80, !dbg !1401
  %252 = load float, ptr addrspace(271) %251, align 4, !dbg !1435
    #dbg_value(float %252, !1216, !DIExpression(), !1228)
  %253 = load float, ptr addrspace(271) %250, align 4, !dbg !1406
  %254 = fcmp une float %252, %253, !dbg !1436
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !1409
  %256 = addrspacecast ptr addrspace(271) %255 to ptr, !dbg !1409
  %257 = zext i1 %254 to i32
  tail call void @HudSprite_Show(ptr noundef %256, i32 noundef %257) #5, !dbg !1409
  %258 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1410
  %259 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !1411
  %260 = addrspacecast ptr addrspace(271) %259 to ptr, !dbg !1410
  tail call void @HudSprite_InitTex(ptr noundef %256, ptr noundef %260, i32 noundef 2, i32 noundef 0) #5, !dbg !1412
  tail call void @HudSprite_Center(ptr noundef %256) #5, !dbg !1413
  %261 = fmul float %252, 0x3FD9999980000000, !dbg !1414
  %262 = fadd float %261, 1.000000e+00, !dbg !1415
  tail call void @HudSprite_Scale(ptr noundef %256, float noundef %262, float noundef %262) #5, !dbg !1416
  %263 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1417
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 60, !dbg !1418
  %265 = load float, ptr addrspace(271) %264, align 4, !dbg !1418
  %266 = fmul float %265, 2.560000e+02, !dbg !1419
  %267 = fcmp olt float %266, 0.000000e+00, !dbg !1437
  br i1 %267, label %273, label %268, !dbg !1438

268:                                              ; preds = %247
  %269 = fcmp ogt float %266, 4.800000e+01, !dbg !1439
  br i1 %269, label %273, label %270, !dbg !1440

270:                                              ; preds = %268
  %271 = fptoui float %266 to i8, !dbg !1424
  %272 = zext i8 %271 to i32, !dbg !1424
  br label %273, !dbg !1425

273:                                              ; preds = %270, %268, %247
  %274 = phi i32 [ 0, %247 ], [ %272, %270 ], [ 48, %268 ], !dbg !1441
    #dbg_value(float poison, !1216, !DIExpression(), !1228)
  tail call void @HudSprite_SetColor(ptr noundef %256, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %274) #5, !dbg !1427
    #dbg_value(i32 3, !1215, !DIExpression(), !1228)
  %275 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1442
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 44, !dbg !1444
  %277 = addrspacecast ptr addrspace(271) %276 to ptr, !dbg !1445
  %278 = tail call i32 @Ramp_Step(ptr noundef %277) #5, !dbg !1446
  %279 = icmp eq i32 %278, 0, !dbg !1447
  br i1 %279, label %354, label %280, !dbg !1448

280:                                              ; preds = %273
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !1449
  %282 = load i32, ptr addrspace(271) %281, align 4, !dbg !1450
  %283 = and i32 %282, 1, !dbg !1451
  %284 = icmp eq i32 %283, 0, !dbg !1452
  br i1 %284, label %354, label %285, !dbg !1453

285:                                              ; preds = %280
  %286 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1454
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 44, !dbg !1456
  %288 = addrspacecast ptr addrspace(271) %287 to ptr, !dbg !1457
  tail call void @Ramp_Start(ptr noundef %288, float noundef 0x3FC9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1458
  %289 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1459
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 12, !dbg !1460
  %291 = load i32, ptr addrspace(271) %290, align 4, !dbg !1461
  %292 = add nsw i32 %291, 1, !dbg !1462
  store i32 %292, ptr addrspace(271) %290, align 4, !dbg !1463
  br label %354, !dbg !1464

293:                                              ; preds = %0
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !1465
  %295 = addrspacecast ptr addrspace(271) %294 to ptr, !dbg !1467
  %296 = tail call i32 @Ramp_Step(ptr noundef %295) #5, !dbg !1468
  %297 = icmp eq i32 %296, 0, !dbg !1469
  br i1 %297, label %354, label %298, !dbg !1470

298:                                              ; preds = %293
  %299 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1471
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 44, !dbg !1473
  %301 = addrspacecast ptr addrspace(271) %300 to ptr, !dbg !1474
  tail call void @Ramp_Start(ptr noundef %301, float noundef 0x3FE1999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1475
  %302 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1476
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 12, !dbg !1477
  %304 = load i32, ptr addrspace(271) %303, align 4, !dbg !1478
  %305 = add nsw i32 %304, 1, !dbg !1479
  store i32 %305, ptr addrspace(271) %303, align 4, !dbg !1480
  br label %354, !dbg !1481

306:                                              ; preds = %0
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !1482
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !1484
  %309 = tail call i32 @Ramp_Step(ptr noundef %308) #5, !dbg !1485
  %310 = icmp eq i32 %309, 0, !dbg !1486
  br i1 %310, label %354, label %311, !dbg !1487

311:                                              ; preds = %306
  %312 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1488
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 44, !dbg !1490
  %314 = addrspacecast ptr addrspace(271) %313 to ptr, !dbg !1491
  tail call void @Ramp_Start(ptr noundef %314, float noundef 0x3FD9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1492
  %315 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1493
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 12, !dbg !1494
  %317 = load i32, ptr addrspace(271) %316, align 4, !dbg !1495
  %318 = add nsw i32 %317, 1, !dbg !1496
  store i32 %318, ptr addrspace(271) %316, align 4, !dbg !1497
  br label %354, !dbg !1498

319:                                              ; preds = %0
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !1499
  %321 = addrspacecast ptr addrspace(271) %320 to ptr, !dbg !1501
  %322 = tail call i32 @Ramp_Step(ptr noundef %321) #5, !dbg !1502
  %323 = icmp eq i32 %322, 0, !dbg !1503
  br i1 %323, label %354, label %324, !dbg !1504

324:                                              ; preds = %319
  %325 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1505
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 44, !dbg !1507
  %327 = addrspacecast ptr addrspace(271) %326 to ptr, !dbg !1508
  tail call void @Ramp_Start(ptr noundef %327, float noundef 0x3FC9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1509
  %328 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1510
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 12, !dbg !1511
  %330 = load i32, ptr addrspace(271) %329, align 4, !dbg !1512
  %331 = add nsw i32 %330, 1, !dbg !1513
  store i32 %331, ptr addrspace(271) %329, align 4, !dbg !1514
  br label %354, !dbg !1515

332:                                              ; preds = %0
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !1516
  %334 = addrspacecast ptr addrspace(271) %333 to ptr, !dbg !1518
  %335 = tail call i32 @Ramp_Step(ptr noundef %334) #5, !dbg !1519
  %336 = icmp eq i32 %335, 0, !dbg !1520
  br i1 %336, label %342, label %337, !dbg !1521

337:                                              ; preds = %332
  %338 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1522
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %338, i32 12, !dbg !1524
  %340 = load i32, ptr addrspace(271) %339, align 4, !dbg !1525
  %341 = add nsw i32 %340, 1, !dbg !1526
  store i32 %341, ptr addrspace(271) %339, align 4, !dbg !1527
  br label %342, !dbg !1528

342:                                              ; preds = %337, %332
  %343 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1529
  %344 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1530
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %344, i32 60, !dbg !1531
  %346 = load float, ptr addrspace(271) %345, align 4, !dbg !1531
  %347 = fmul float %346, 6.400000e+01, !dbg !1532
  %348 = fptosi float %347 to i32, !dbg !1533
  tail call void @HudSprite_SetRect(ptr noundef %343, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef %348) #5, !dbg !1534
  tail call void @HudSprite_Center(ptr noundef %343) #5, !dbg !1535
  br label %354, !dbg !1536

349:                                              ; preds = %0
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !1537
    #dbg_value(ptr addrspace(271) %350, !1210, !DIExpression(), !1228)
  %351 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1538
  tail call void @HudSprite_Show(ptr noundef %351, i32 noundef 0) #5, !dbg !1539
  %352 = addrspacecast ptr addrspace(271) %350 to ptr, !dbg !1540
  tail call void @HudSprite_Show(ptr noundef %352, i32 noundef 0) #5, !dbg !1541
  %353 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1542
  tail call void @HudSprite_Show(ptr noundef %353, i32 noundef 0) #5, !dbg !1543
  br label %480, !dbg !1544

354:                                              ; preds = %319, %324, %306, %311, %293, %298, %273, %280, %285, %145, %152, %0, %342
  %355 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1545
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 12, !dbg !1546
  %357 = load i32, ptr addrspace(271) %356, align 4, !dbg !1546
  switch i32 %357, label %478 [
    i32 3, label %358
    i32 4, label %403
    i32 5, label %425
  ], !dbg !1547

358:                                              ; preds = %354
  %359 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !1548
  %360 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1550
  call void @HudSprite_Show(ptr noundef %360, i32 noundef 1) #5, !dbg !1551
  %361 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1552
  %362 = load ptr addrspace(271), ptr addrspace(271) %361, align 4, !dbg !1553
  %363 = addrspacecast ptr addrspace(271) %362 to ptr, !dbg !1552
  call void @HudSprite_InitTex(ptr noundef %360, ptr noundef %363, i32 noundef 7, i32 noundef 0) #5, !dbg !1554
  call void @HudSprite_SetRect(ptr noundef %360, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !1555
  %364 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1556
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %364, i32 16, !dbg !1557
  %366 = load i32, ptr addrspace(271) %365, align 4, !dbg !1557
  %367 = mul nsw i32 %366, 42, !dbg !1558
  %368 = add nsw i32 %367, 42, !dbg !1559
  call void @HudSprite_SetUv(ptr noundef %360, i32 noundef 0, i32 noundef 512, i32 noundef %367, i32 noundef %368) #5, !dbg !1560
  call void @HudSprite_Center(ptr noundef %360) #5, !dbg !1561
  %369 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1562
  store float 0.000000e+00, ptr %369, align 4, !dbg !1563, !DIAssignID !1564
    #dbg_assign(float 0.000000e+00, !1213, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1564, ptr %369, !DIExpression(), !1228)
  %370 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1565
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 60, !dbg !1566
  %372 = load float, ptr addrspace(271) %371, align 4, !dbg !1566
  %373 = fsub float 1.000000e+00, %372, !dbg !1567
    #dbg_assign(float %373, !1213, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1568, ptr %1, !DIExpression(), !1228)
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !1569
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 382, !dbg !1570
  %376 = load i16, ptr addrspace(271) %375, align 2, !dbg !1570
  %377 = sext i16 %376 to i32, !dbg !1570
  %378 = load i16, ptr addrspace(271) %374, align 4, !dbg !1571
  %379 = sext i16 %378 to i32, !dbg !1571
  %380 = sub nsw i32 %377, %379, !dbg !1572
  %381 = sitofp i32 %380 to float, !dbg !1573
  %382 = fneg float %381, !dbg !1574
  %383 = fmul float %373, %382, !dbg !1574
  store float %383, ptr %1, align 4, !dbg !1575, !DIAssignID !1576
    #dbg_assign(float %383, !1213, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1576, ptr %1, !DIExpression(), !1228)
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 386, !dbg !1577
  %385 = load i16, ptr addrspace(271) %384, align 2, !dbg !1577
  %386 = sext i16 %385 to i32, !dbg !1577
  %387 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !1578
  %388 = load i16, ptr addrspace(271) %387, align 4, !dbg !1578
  %389 = sext i16 %388 to i32, !dbg !1578
  %390 = sub nsw i32 %386, %389, !dbg !1579
  %391 = sitofp i32 %390 to float, !dbg !1580
  %392 = call float @llvm.copysign.f32(float 0.000000e+00, float %391), !dbg !1581
  store float %392, ptr %369, align 4, !dbg !1582, !DIAssignID !1583
    #dbg_assign(float %392, !1213, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1583, ptr %369, !DIExpression(), !1228)
  %393 = fptosi float %383 to i32, !dbg !1584
  call void @HudSprite_Move(ptr noundef %360, i32 noundef %393, i32 noundef 0) #5, !dbg !1585
  call void @HudSprite_SetColor(ptr noundef %360, i32 noundef 255, i32 noundef 96, i32 noundef 96, i32 noundef 128) #5, !dbg !1586
  %394 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1587
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 16, !dbg !1588
  %396 = load i32, ptr addrspace(271) %395, align 4, !dbg !1589
  %397 = add nsw i32 %396, 1, !dbg !1590
  store i32 %397, ptr addrspace(271) %395, align 4, !dbg !1591
  %398 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1592
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %398, i32 16, !dbg !1594
  %400 = load i32, ptr addrspace(271) %399, align 4, !dbg !1594
  %401 = icmp sgt i32 %400, 2, !dbg !1595
  br i1 %401, label %402, label %480, !dbg !1596

402:                                              ; preds = %358
  store i32 0, ptr addrspace(271) %399, align 4, !dbg !1597
  br label %480, !dbg !1599

403:                                              ; preds = %354
  %404 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !1600
  %405 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1602
  call void @HudSprite_Show(ptr noundef %405, i32 noundef 1) #5, !dbg !1603
  %406 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1604
  %407 = load ptr addrspace(271), ptr addrspace(271) %406, align 4, !dbg !1605
  %408 = addrspacecast ptr addrspace(271) %407 to ptr, !dbg !1604
  call void @HudSprite_InitTex(ptr noundef %405, ptr noundef %408, i32 noundef 7, i32 noundef 0) #5, !dbg !1606
  call void @HudSprite_SetRect(ptr noundef %405, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !1607
  %409 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1608
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %409, i32 16, !dbg !1609
  %411 = load i32, ptr addrspace(271) %410, align 4, !dbg !1609
  %412 = mul nsw i32 %411, 42, !dbg !1610
  %413 = add nsw i32 %412, 42, !dbg !1611
  call void @HudSprite_SetUv(ptr noundef %405, i32 noundef 0, i32 noundef 512, i32 noundef %412, i32 noundef %413) #5, !dbg !1612
  call void @HudSprite_Center(ptr noundef %405) #5, !dbg !1613
  %414 = call i32 @Rand_IntRange(i32 noundef -16, i32 noundef 16) #5, !dbg !1614
  store i32 %414, ptr %1, align 4, !dbg !1615, !DIAssignID !1616
    #dbg_assign(i32 %414, !1213, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1616, ptr %1, !DIExpression(), !1228)
  %415 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1617
  store i32 0, ptr %415, align 4, !dbg !1618, !DIAssignID !1619
    #dbg_assign(i32 0, !1213, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1619, ptr %415, !DIExpression(), !1228)
  call void @HudSprite_Move(ptr noundef %405, i32 noundef %414, i32 noundef 0) #5, !dbg !1620
  call void @HudSprite_SetColor(ptr noundef %405, i32 noundef 255, i32 noundef 96, i32 noundef 96, i32 noundef 128) #5, !dbg !1621
  %416 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1622
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %416, i32 16, !dbg !1623
  %418 = load i32, ptr addrspace(271) %417, align 4, !dbg !1624
  %419 = add nsw i32 %418, 1, !dbg !1625
  store i32 %419, ptr addrspace(271) %417, align 4, !dbg !1626
  %420 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1627
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %420, i32 16, !dbg !1629
  %422 = load i32, ptr addrspace(271) %421, align 4, !dbg !1629
  %423 = icmp sgt i32 %422, 2, !dbg !1630
  br i1 %423, label %424, label %480, !dbg !1631

424:                                              ; preds = %403
  store i32 0, ptr addrspace(271) %421, align 4, !dbg !1632
  br label %480, !dbg !1634

425:                                              ; preds = %354
  %426 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !1635
  %427 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1636
  call void @HudSprite_Show(ptr noundef %427, i32 noundef 1) #5, !dbg !1637
  %428 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1638
  %429 = load ptr addrspace(271), ptr addrspace(271) %428, align 4, !dbg !1639
  %430 = addrspacecast ptr addrspace(271) %429 to ptr, !dbg !1638
  call void @HudSprite_InitTex(ptr noundef %427, ptr noundef %430, i32 noundef 7, i32 noundef 0) #5, !dbg !1640
  call void @HudSprite_SetRect(ptr noundef %427, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !1641
  %431 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1642
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 16, !dbg !1643
  %433 = load i32, ptr addrspace(271) %432, align 4, !dbg !1643
  %434 = mul nsw i32 %433, 42, !dbg !1644
  %435 = add nsw i32 %434, 42, !dbg !1645
  call void @HudSprite_SetUv(ptr noundef %427, i32 noundef 0, i32 noundef 512, i32 noundef %434, i32 noundef %435) #5, !dbg !1646
  call void @HudSprite_Center(ptr noundef %427) #5, !dbg !1647
  %436 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1648
  store float 0.000000e+00, ptr %436, align 4, !dbg !1649, !DIAssignID !1650
    #dbg_assign(float 0.000000e+00, !1213, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1650, ptr %436, !DIExpression(), !1228)
  %437 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1651
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %437, i32 60, !dbg !1652
  %439 = load float, ptr addrspace(271) %438, align 4, !dbg !1652
  %440 = fsub float 1.000000e+00, %439, !dbg !1653
    #dbg_assign(float %440, !1213, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1654, ptr %1, !DIExpression(), !1228)
  %441 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !1655
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 382, !dbg !1656
  %443 = load i16, ptr addrspace(271) %442, align 2, !dbg !1656
  %444 = sext i16 %443 to i32, !dbg !1656
  %445 = load i16, ptr addrspace(271) %441, align 4, !dbg !1657
  %446 = sext i16 %445 to i32, !dbg !1657
  %447 = sub nsw i32 %444, %446, !dbg !1658
  %448 = sitofp i32 %447 to float, !dbg !1659
  %449 = fmul float %440, %448, !dbg !1660
  store float %449, ptr %1, align 4, !dbg !1661, !DIAssignID !1662
    #dbg_assign(float %449, !1213, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1662, ptr %1, !DIExpression(), !1228)
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 386, !dbg !1663
  %451 = load i16, ptr addrspace(271) %450, align 2, !dbg !1663
  %452 = sext i16 %451 to i32, !dbg !1663
  %453 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !1664
  %454 = load i16, ptr addrspace(271) %453, align 4, !dbg !1664
  %455 = sext i16 %454 to i32, !dbg !1664
  %456 = sub nsw i32 %452, %455, !dbg !1665
  %457 = sitofp i32 %456 to float, !dbg !1666
  %458 = call float @llvm.copysign.f32(float 0.000000e+00, float %457), !dbg !1667
  store float %458, ptr %436, align 4, !dbg !1668, !DIAssignID !1669
    #dbg_assign(float %458, !1213, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1669, ptr %436, !DIExpression(), !1228)
  %459 = fptosi float %449 to i32, !dbg !1670
  call void @HudSprite_Move(ptr noundef %427, i32 noundef %459, i32 noundef 0) #5, !dbg !1671
  %460 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1672
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %460, i32 60, !dbg !1673
  %462 = load float, ptr addrspace(271) %461, align 4, !dbg !1674
    #dbg_value(float %462, !1221, !DIExpression(), !1675)
  %463 = fmul float %462, 2.550000e+02, !dbg !1676
  %464 = fptoui float %463 to i8, !dbg !1677
  %465 = zext i8 %464 to i32, !dbg !1677
  %466 = fmul float %462, 9.600000e+01, !dbg !1678
  %467 = fptoui float %466 to i8, !dbg !1679
  %468 = zext i8 %467 to i32, !dbg !1679
  call void @HudSprite_SetColor(ptr noundef %427, i32 noundef %465, i32 noundef %468, i32 noundef %468, i32 noundef 128) #5, !dbg !1680
  %469 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1681
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 16, !dbg !1682
  %471 = load i32, ptr addrspace(271) %470, align 4, !dbg !1683
  %472 = add nsw i32 %471, 1, !dbg !1684
  store i32 %472, ptr addrspace(271) %470, align 4, !dbg !1685
  %473 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1686
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %473, i32 16, !dbg !1688
  %475 = load i32, ptr addrspace(271) %474, align 4, !dbg !1688
  %476 = icmp sgt i32 %475, 2, !dbg !1689
  br i1 %476, label %477, label %480, !dbg !1690

477:                                              ; preds = %425
  store i32 0, ptr addrspace(271) %474, align 4, !dbg !1691
  br label %480, !dbg !1693

478:                                              ; preds = %354
  %479 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1694
  tail call void @HudSprite_Show(ptr noundef %479, i32 noundef 0) #5, !dbg !1696
  br label %480

480:                                              ; preds = %402, %358, %478, %477, %425, %403, %424, %349
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !1697
  ret void, !dbg !1698
}

; Function Attrs: noimplicitfloat
declare !dbg !1699 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawBandA() local_unnamed_addr #0 !dbg !1703 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1707
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !1708
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1709
    #dbg_value(i32 %3, !1705, !DIExpression(), !1710)
  %4 = and i32 %3, -5, !dbg !1711
  %5 = icmp eq i32 %4, 2, !dbg !1711
  br i1 %5, label %6, label %11, !dbg !1711

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1712
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !1712
  %9 = fmul float %8, 2.550000e+02, !dbg !1713
  %10 = fptosi float %9 to i32, !dbg !1714
  br label %15, !dbg !1715

11:                                               ; preds = %0
  %12 = add i32 %3, -3, !dbg !1716
  %13 = icmp ult i32 %12, 3, !dbg !1716
  %14 = select i1 %13, i32 255, i32 0, !dbg !1717
  br label %15, !dbg !1715

15:                                               ; preds = %11, %6
  %16 = phi i32 [ %10, %6 ], [ %14, %11 ], !dbg !1718
    #dbg_value(i32 %16, !1706, !DIExpression(), !1710)
  %17 = tail call i32 @Port_EsenciaFinishCue(i32 noundef 3, i32 noundef %16) #5, !dbg !1719
  %18 = icmp eq i32 %17, 0, !dbg !1721
  br i1 %18, label %19, label %40, !dbg !1722

19:                                               ; preds = %15
  tail call void @HudGfx_ClearAlpha() #5, !dbg !1723
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginMask) #5, !dbg !1724
  %20 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1725
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !1726
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !1726
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 392, !dbg !1725
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1727
  %25 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1728
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1729
  tail call void @HudSprite_Draw(ptr noundef %24, ptr noundef %26, i32 noundef 0) #5, !dbg !1730
  %27 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1731
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !1732
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !1732
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1733
  %31 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1734
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1735
  tail call void @HudSprite_Draw(ptr noundef %30, ptr noundef %32, i32 noundef 1) #5, !dbg !1736
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndMask) #5, !dbg !1737
  %33 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1738
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !1739
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !1739
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 28, !dbg !1738
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1740
  %38 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !1741
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !1742
  tail call void @HudSprite_Draw(ptr noundef %37, ptr noundef %39, i32 noundef 0) #5, !dbg !1743
  br label %40, !dbg !1744

40:                                               ; preds = %15, %19
  ret void, !dbg !1745
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateBandA() local_unnamed_addr #0 !dbg !1746 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1760
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1761
    #dbg_value(ptr addrspace(271) %2, !1748, !DIExpression(), !1762)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1763
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1763
    #dbg_value(ptr addrspace(271) %4, !1750, !DIExpression(), !1762)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 392, !dbg !1764
    #dbg_value(ptr addrspace(271) %5, !1751, !DIExpression(), !1762)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !1765
    #dbg_value(ptr addrspace(271) %6, !1752, !DIExpression(), !1762)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !1766
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1767
  switch i32 %8, label %130 [
    i32 0, label %9
    i32 1, label %23
    i32 2, label %38
    i32 3, label %53
    i32 4, label %62
    i32 5, label %88
    i32 6, label %97
    i32 7, label %112
    i32 8, label %126
  ], !dbg !1768

9:                                                ; preds = %0
  %10 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1769
  tail call void @HudSprite_Show(ptr noundef %10, i32 noundef 1) #5, !dbg !1770
  %11 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1771
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1772
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1771
  tail call void @HudSprite_InitTex(ptr noundef %10, ptr noundef %13, i32 noundef 3, i32 noundef 0) #5, !dbg !1773
  tail call void @HudSprite_SetRect(ptr noundef %10, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !1774
  tail call void @HudSprite_SetUv(ptr noundef %10, i32 noundef 0, i32 noundef 512, i32 noundef 64, i32 noundef 128) #5, !dbg !1775
  %14 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1776
  tail call void @HudSprite_Show(ptr noundef %14, i32 noundef 0) #5, !dbg !1777
  %15 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1778
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1779
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1778
  tail call void @HudSprite_InitTex(ptr noundef %14, ptr noundef %17, i32 noundef 3, i32 noundef 0) #5, !dbg !1780
  tail call void @HudSprite_SetRect(ptr noundef %14, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !1781
  tail call void @HudSprite_SetUv(ptr noundef %14, i32 noundef 0, i32 noundef 512, i32 noundef 64, i32 noundef 128) #5, !dbg !1782
  %18 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1783
  tail call void @Ramp_Start(ptr noundef %18, float noundef 0x3FCEB851E0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1784
  %19 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1785
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !1786
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1787
  %22 = add nsw i32 %21, 1, !dbg !1788
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !1789
  br label %23, !dbg !1785

23:                                               ; preds = %0, %9
  %24 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1790
    #dbg_value(float 1.000000e+00, !1755, !DIExpression(), !1762)
  %25 = tail call i32 @Ramp_Step(ptr noundef %24) #5, !dbg !1791
    #dbg_value(i32 %25, !1753, !DIExpression(), !1762)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1792
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !1792
  %28 = fsub float 1.000000e+00, %27, !dbg !1793
    #dbg_value(float %28, !1754, !DIExpression(), !1762)
  %29 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1794
  tail call void @HudSprite_Show(ptr noundef %29, i32 noundef 1) #5, !dbg !1795
  tail call void @HudSprite_InitPlain(ptr noundef %29, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !1796
  tail call void @HudSprite_SetRect(ptr noundef %29, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 4) #5, !dbg !1797
  tail call void @HudSprite_Center(ptr noundef %29) #5, !dbg !1798
  %30 = fmul float %28, -5.120000e+02, !dbg !1799
  %31 = fptosi float %30 to i32, !dbg !1800
  tail call void @HudSprite_Move(ptr noundef %29, i32 noundef %31, i32 noundef 0) #5, !dbg !1801
  %32 = icmp eq i32 %25, 0, !dbg !1802
  br i1 %32, label %130, label %33, !dbg !1804

33:                                               ; preds = %23
  tail call void @Ramp_Start(ptr noundef %24, float noundef 0x3FCEB851E0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1805
  %34 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1807
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 12, !dbg !1808
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1809
  %37 = add nsw i32 %36, 1, !dbg !1810
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !1811
  br label %130, !dbg !1812

38:                                               ; preds = %0
  %39 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1813
  %40 = tail call i32 @Ramp_Step(ptr noundef %39) #5, !dbg !1814
    #dbg_value(i32 %40, !1753, !DIExpression(), !1762)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1815
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !1815
  %43 = fmul float %42, 6.000000e+01, !dbg !1816
  %44 = fadd float %43, 4.000000e+00, !dbg !1817
    #dbg_value(float %44, !1754, !DIExpression(), !1762)
  %45 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1818
  tail call void @HudSprite_InitPlain(ptr noundef %45, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !1819
  %46 = fptosi float %44 to i32, !dbg !1820
  tail call void @HudSprite_SetRect(ptr noundef %45, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef %46) #5, !dbg !1821
  tail call void @HudSprite_Center(ptr noundef %45) #5, !dbg !1822
  %47 = icmp eq i32 %40, 0, !dbg !1823
  br i1 %47, label %130, label %48, !dbg !1825

48:                                               ; preds = %38
  tail call void @Ramp_Start(ptr noundef %39, float noundef 2.500000e-01, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1826
  %49 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1828
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 12, !dbg !1829
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1830
  %52 = add nsw i32 %51, 1, !dbg !1831
  store i32 %52, ptr addrspace(271) %50, align 4, !dbg !1832
  br label %130, !dbg !1833

53:                                               ; preds = %0
  %54 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1834
  %55 = tail call i32 @Ramp_Step(ptr noundef %54) #5, !dbg !1836
  %56 = icmp eq i32 %55, 0, !dbg !1837
  br i1 %56, label %130, label %57, !dbg !1838

57:                                               ; preds = %53
  tail call void @Ramp_Start(ptr noundef %54, float noundef 0x3FE47AE140000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1839
  %58 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1841
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 12, !dbg !1842
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1843
  %61 = add nsw i32 %60, 1, !dbg !1844
  store i32 %61, ptr addrspace(271) %59, align 4, !dbg !1845
  br label %130, !dbg !1846

62:                                               ; preds = %0
  %63 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1847
  %64 = tail call i32 @Ramp_Step(ptr noundef %63) #5, !dbg !1848
    #dbg_value(i32 %64, !1753, !DIExpression(), !1762)
  %65 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1849
  tail call void @HudSprite_Show(ptr noundef %65, i32 noundef 1) #5, !dbg !1850
  %66 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1851
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !1852
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1851
  tail call void @HudSprite_InitTex(ptr noundef %65, ptr noundef %68, i32 noundef 3, i32 noundef 0) #5, !dbg !1853
  tail call void @HudSprite_SetRect(ptr noundef %65, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !1854
  tail call void @HudSprite_SetUv(ptr noundef %65, i32 noundef 0, i32 noundef 512, i32 noundef 64, i32 noundef 128) #5, !dbg !1855
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1856
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !1856
  %71 = tail call float @Port_powf(float noundef %70, float noundef 3.000000e+00) #5, !dbg !1857
  %72 = fmul float %71, 1.280000e+02, !dbg !1858
  %73 = fptoui float %72 to i8, !dbg !1859
    #dbg_value(i8 %73, !1756, !DIExpression(), !1860)
    #dbg_value(ptr addrspace(271) %6, !1759, !DIExpression(), !1860)
  %74 = zext i8 %73 to i32, !dbg !1861
  tail call void @HudSprite_SetColor(ptr noundef %65, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %74) #5, !dbg !1862
    #dbg_value(float 1.000000e+00, !1755, !DIExpression(), !1762)
  %75 = load float, ptr addrspace(271) %69, align 4, !dbg !1863
  %76 = tail call float @Port_powf(float noundef %75, float noundef 3.000000e+00) #5, !dbg !1864
  %77 = fsub float 1.000000e+00, %76, !dbg !1865
  %78 = fadd float %77, 1.000000e+00, !dbg !1866
    #dbg_value(float %78, !1754, !DIExpression(), !1762)
  tail call void @HudSprite_Scale(ptr noundef %65, float noundef %78, float noundef %78) #5, !dbg !1867
  %79 = icmp eq i32 %64, 0, !dbg !1868
  br i1 %79, label %130, label %80, !dbg !1870

80:                                               ; preds = %62
  %81 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1871
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 44, !dbg !1873
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !1874
  tail call void @Ramp_Start(ptr noundef %83, float noundef 0x3FE3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1875
  %84 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1876
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 12, !dbg !1877
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1878
  %87 = add nsw i32 %86, 1, !dbg !1879
  store i32 %87, ptr addrspace(271) %85, align 4, !dbg !1880
  br label %130, !dbg !1881

88:                                               ; preds = %0
  %89 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1882
  %90 = tail call i32 @Ramp_Step(ptr noundef %89) #5, !dbg !1884
  %91 = icmp eq i32 %90, 0, !dbg !1885
  br i1 %91, label %130, label %92, !dbg !1886

92:                                               ; preds = %88
  tail call void @Ramp_Start(ptr noundef %89, float noundef 0x3FCEB851E0000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1887
  %93 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1889
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 12, !dbg !1890
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1891
  %96 = add nsw i32 %95, 1, !dbg !1892
  store i32 %96, ptr addrspace(271) %94, align 4, !dbg !1893
  br label %130, !dbg !1894

97:                                               ; preds = %0
  %98 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1895
  %99 = tail call i32 @Ramp_Step(ptr noundef %98) #5, !dbg !1896
    #dbg_value(i32 %99, !1753, !DIExpression(), !1762)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1897
  %101 = load float, ptr addrspace(271) %100, align 4, !dbg !1897
  %102 = fmul float %101, 6.000000e+01, !dbg !1898
  %103 = fadd float %102, 4.000000e+00, !dbg !1899
    #dbg_value(float %103, !1754, !DIExpression(), !1762)
  %104 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1900
  tail call void @HudSprite_InitPlain(ptr noundef %104, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !1901
  %105 = fptosi float %103 to i32, !dbg !1902
  tail call void @HudSprite_SetRect(ptr noundef %104, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef %105) #5, !dbg !1903
  tail call void @HudSprite_Center(ptr noundef %104) #5, !dbg !1904
  %106 = icmp eq i32 %99, 0, !dbg !1905
  br i1 %106, label %130, label %107, !dbg !1907

107:                                              ; preds = %97
  tail call void @Ramp_Start(ptr noundef %98, float noundef 0x3FCEB851E0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1908
  %108 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1910
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 12, !dbg !1911
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1912
  %111 = add nsw i32 %110, 1, !dbg !1913
  store i32 %111, ptr addrspace(271) %109, align 4, !dbg !1914
  br label %130, !dbg !1915

112:                                              ; preds = %0
  %113 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1916
  %114 = tail call i32 @Ramp_Step(ptr noundef %113) #5, !dbg !1917
    #dbg_value(i32 %114, !1753, !DIExpression(), !1762)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1918
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !1919
    #dbg_value(float %116, !1754, !DIExpression(), !1762)
  %117 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1920
  tail call void @HudSprite_SetRect(ptr noundef %117, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 4) #5, !dbg !1921
  tail call void @HudSprite_Center(ptr noundef %117) #5, !dbg !1922
  %118 = fmul float %116, 5.120000e+02, !dbg !1923
  %119 = fptosi float %118 to i32, !dbg !1924
  tail call void @HudSprite_Move(ptr noundef %117, i32 noundef %119, i32 noundef 0) #5, !dbg !1925
  %120 = icmp eq i32 %114, 0, !dbg !1926
  br i1 %120, label %130, label %121, !dbg !1928

121:                                              ; preds = %112
  %122 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1929
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 12, !dbg !1931
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1932
  %125 = add nsw i32 %124, 1, !dbg !1933
  store i32 %125, ptr addrspace(271) %123, align 4, !dbg !1934
  br label %130, !dbg !1935

126:                                              ; preds = %0
  %127 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1936
  tail call void @HudSprite_Show(ptr noundef %127, i32 noundef 0) #5, !dbg !1937
  %128 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1938
  tail call void @HudSprite_Show(ptr noundef %128, i32 noundef 0) #5, !dbg !1939
  %129 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1940
  tail call void @HudSprite_Show(ptr noundef %129, i32 noundef 0) #5, !dbg !1941
  br label %130, !dbg !1942

130:                                              ; preds = %112, %121, %97, %107, %88, %92, %62, %80, %53, %57, %38, %48, %23, %33, %0, %126
  ret void, !dbg !1943
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawBandB() local_unnamed_addr #0 !dbg !1944 {
  tail call void @HudGfx_ClearAlpha() #5, !dbg !1945
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginMask) #5, !dbg !1946
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1947
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1948
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1948
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 392, !dbg !1947
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1949
  %6 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1950
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1951
  tail call void @HudSprite_Draw(ptr noundef %5, ptr noundef %7, i32 noundef 0) #5, !dbg !1952
  %8 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1953
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1954
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1954
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1955
  %12 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1956
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1957
  tail call void @HudSprite_Draw(ptr noundef %11, ptr noundef %13, i32 noundef 1) #5, !dbg !1958
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndMask) #5, !dbg !1959
  %14 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1960
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !1961
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1961
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 28, !dbg !1960
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1962
  %19 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !1963
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1964
  tail call void @HudSprite_Draw(ptr noundef %18, ptr noundef %20, i32 noundef 0) #5, !dbg !1965
  ret void, !dbg !1966
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateBandB() local_unnamed_addr #0 !dbg !1967 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1980
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1981
    #dbg_value(ptr addrspace(271) %2, !1969, !DIExpression(), !1982)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1983
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1983
    #dbg_value(ptr addrspace(271) %4, !1970, !DIExpression(), !1982)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 392, !dbg !1984
    #dbg_value(ptr addrspace(271) %5, !1971, !DIExpression(), !1982)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !1985
    #dbg_value(ptr addrspace(271) %6, !1972, !DIExpression(), !1982)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !1986
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1987
  switch i32 %8, label %130 [
    i32 0, label %9
    i32 1, label %23
    i32 2, label %38
    i32 3, label %53
    i32 4, label %62
    i32 5, label %88
    i32 6, label %97
    i32 7, label %112
    i32 8, label %126
  ], !dbg !1988

9:                                                ; preds = %0
  %10 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1989
  tail call void @HudSprite_Show(ptr noundef %10, i32 noundef 1) #5, !dbg !1990
  %11 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1991
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !1992
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1991
  tail call void @HudSprite_InitTex(ptr noundef %10, ptr noundef %13, i32 noundef 3, i32 noundef 0) #5, !dbg !1993
  tail call void @HudSprite_SetRect(ptr noundef %10, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !1994
  tail call void @HudSprite_SetUv(ptr noundef %10, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 64) #5, !dbg !1995
  %14 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1996
  tail call void @HudSprite_Show(ptr noundef %14, i32 noundef 0) #5, !dbg !1997
  %15 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !1998
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1999
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1998
  tail call void @HudSprite_InitTex(ptr noundef %14, ptr noundef %17, i32 noundef 3, i32 noundef 0) #5, !dbg !2000
  tail call void @HudSprite_SetRect(ptr noundef %14, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !2001
  tail call void @HudSprite_SetUv(ptr noundef %14, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 64) #5, !dbg !2002
  %18 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2003
  tail call void @Ramp_Start(ptr noundef %18, float noundef 0x3FCEB851E0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2004
  %19 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2005
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !2006
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2007
  %22 = add nsw i32 %21, 1, !dbg !2008
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !2009
  br label %23, !dbg !2005

23:                                               ; preds = %0, %9
  %24 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2010
    #dbg_value(float 1.000000e+00, !1975, !DIExpression(), !1982)
  %25 = tail call i32 @Ramp_Step(ptr noundef %24) #5, !dbg !2011
    #dbg_value(i32 %25, !1973, !DIExpression(), !1982)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2012
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !2012
  %28 = fsub float 1.000000e+00, %27, !dbg !2013
    #dbg_value(float %28, !1974, !DIExpression(), !1982)
  %29 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2014
  tail call void @HudSprite_Show(ptr noundef %29, i32 noundef 1) #5, !dbg !2015
  tail call void @HudSprite_InitPlain(ptr noundef %29, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !2016
  tail call void @HudSprite_SetRect(ptr noundef %29, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 4) #5, !dbg !2017
  tail call void @HudSprite_Center(ptr noundef %29) #5, !dbg !2018
  %30 = fmul float %28, -5.120000e+02, !dbg !2019
  %31 = fptosi float %30 to i32, !dbg !2020
  tail call void @HudSprite_Move(ptr noundef %29, i32 noundef %31, i32 noundef 0) #5, !dbg !2021
  %32 = icmp eq i32 %25, 0, !dbg !2022
  br i1 %32, label %130, label %33, !dbg !2024

33:                                               ; preds = %23
  tail call void @Ramp_Start(ptr noundef %24, float noundef 0x3FCEB851E0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2025
  %34 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2027
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 12, !dbg !2028
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2029
  %37 = add nsw i32 %36, 1, !dbg !2030
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !2031
  br label %130, !dbg !2032

38:                                               ; preds = %0
  %39 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2033
  %40 = tail call i32 @Ramp_Step(ptr noundef %39) #5, !dbg !2034
    #dbg_value(i32 %40, !1973, !DIExpression(), !1982)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2035
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !2035
  %43 = fmul float %42, 6.000000e+01, !dbg !2036
  %44 = fadd float %43, 4.000000e+00, !dbg !2037
    #dbg_value(float %44, !1974, !DIExpression(), !1982)
  %45 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2038
  tail call void @HudSprite_InitPlain(ptr noundef %45, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !2039
  %46 = fptosi float %44 to i32, !dbg !2040
  tail call void @HudSprite_SetRect(ptr noundef %45, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef %46) #5, !dbg !2041
  tail call void @HudSprite_Center(ptr noundef %45) #5, !dbg !2042
  %47 = icmp eq i32 %40, 0, !dbg !2043
  br i1 %47, label %130, label %48, !dbg !2045

48:                                               ; preds = %38
  tail call void @Ramp_Start(ptr noundef %39, float noundef 2.500000e-01, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2046
  %49 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2048
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 12, !dbg !2049
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !2050
  %52 = add nsw i32 %51, 1, !dbg !2051
  store i32 %52, ptr addrspace(271) %50, align 4, !dbg !2052
  br label %130, !dbg !2053

53:                                               ; preds = %0
  %54 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2054
  %55 = tail call i32 @Ramp_Step(ptr noundef %54) #5, !dbg !2056
  %56 = icmp eq i32 %55, 0, !dbg !2057
  br i1 %56, label %130, label %57, !dbg !2058

57:                                               ; preds = %53
  tail call void @Ramp_Start(ptr noundef %54, float noundef 0x3FE47AE140000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2059
  %58 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2061
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 12, !dbg !2062
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !2063
  %61 = add nsw i32 %60, 1, !dbg !2064
  store i32 %61, ptr addrspace(271) %59, align 4, !dbg !2065
  br label %130, !dbg !2066

62:                                               ; preds = %0
  %63 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2067
  %64 = tail call i32 @Ramp_Step(ptr noundef %63) #5, !dbg !2068
    #dbg_value(i32 %64, !1973, !DIExpression(), !1982)
  %65 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2069
  tail call void @HudSprite_Show(ptr noundef %65, i32 noundef 1) #5, !dbg !2070
  %66 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2071
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2072
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !2071
  tail call void @HudSprite_InitTex(ptr noundef %65, ptr noundef %68, i32 noundef 3, i32 noundef 0) #5, !dbg !2073
  tail call void @HudSprite_SetRect(ptr noundef %65, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !2074
  tail call void @HudSprite_SetUv(ptr noundef %65, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 64) #5, !dbg !2075
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2076
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !2076
  %71 = tail call float @Port_powf(float noundef %70, float noundef 3.000000e+00) #5, !dbg !2077
  %72 = fmul float %71, 1.280000e+02, !dbg !2078
  %73 = fptoui float %72 to i8, !dbg !2079
    #dbg_value(i8 %73, !1976, !DIExpression(), !2080)
    #dbg_value(ptr addrspace(271) %6, !1979, !DIExpression(), !2080)
  %74 = zext i8 %73 to i32, !dbg !2081
  tail call void @HudSprite_SetColor(ptr noundef %65, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %74) #5, !dbg !2082
    #dbg_value(float 1.000000e+00, !1975, !DIExpression(), !1982)
  %75 = load float, ptr addrspace(271) %69, align 4, !dbg !2083
  %76 = tail call float @Port_powf(float noundef %75, float noundef 3.000000e+00) #5, !dbg !2084
  %77 = fsub float 1.000000e+00, %76, !dbg !2085
  %78 = fadd float %77, 1.000000e+00, !dbg !2086
    #dbg_value(float %78, !1974, !DIExpression(), !1982)
  tail call void @HudSprite_Scale(ptr noundef %65, float noundef %78, float noundef %78) #5, !dbg !2087
  %79 = icmp eq i32 %64, 0, !dbg !2088
  br i1 %79, label %130, label %80, !dbg !2090

80:                                               ; preds = %62
  %81 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2091
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 44, !dbg !2093
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !2094
  tail call void @Ramp_Start(ptr noundef %83, float noundef 0x3FE3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2095
  %84 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2096
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 12, !dbg !2097
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !2098
  %87 = add nsw i32 %86, 1, !dbg !2099
  store i32 %87, ptr addrspace(271) %85, align 4, !dbg !2100
  br label %130, !dbg !2101

88:                                               ; preds = %0
  %89 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2102
  %90 = tail call i32 @Ramp_Step(ptr noundef %89) #5, !dbg !2104
  %91 = icmp eq i32 %90, 0, !dbg !2105
  br i1 %91, label %130, label %92, !dbg !2106

92:                                               ; preds = %88
  tail call void @Ramp_Start(ptr noundef %89, float noundef 0x3FCEB851E0000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2107
  %93 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2109
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 12, !dbg !2110
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !2111
  %96 = add nsw i32 %95, 1, !dbg !2112
  store i32 %96, ptr addrspace(271) %94, align 4, !dbg !2113
  br label %130, !dbg !2114

97:                                               ; preds = %0
  %98 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2115
  %99 = tail call i32 @Ramp_Step(ptr noundef %98) #5, !dbg !2116
    #dbg_value(i32 %99, !1973, !DIExpression(), !1982)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2117
  %101 = load float, ptr addrspace(271) %100, align 4, !dbg !2117
  %102 = fmul float %101, 6.000000e+01, !dbg !2118
  %103 = fadd float %102, 4.000000e+00, !dbg !2119
    #dbg_value(float %103, !1974, !DIExpression(), !1982)
  %104 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2120
  tail call void @HudSprite_InitPlain(ptr noundef %104, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 128) #5, !dbg !2121
  %105 = fptosi float %103 to i32, !dbg !2122
  tail call void @HudSprite_SetRect(ptr noundef %104, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef %105) #5, !dbg !2123
  tail call void @HudSprite_Center(ptr noundef %104) #5, !dbg !2124
  %106 = icmp eq i32 %99, 0, !dbg !2125
  br i1 %106, label %130, label %107, !dbg !2127

107:                                              ; preds = %97
  tail call void @Ramp_Start(ptr noundef %98, float noundef 0x3FCEB851E0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2128
  %108 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2130
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 12, !dbg !2131
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !2132
  %111 = add nsw i32 %110, 1, !dbg !2133
  store i32 %111, ptr addrspace(271) %109, align 4, !dbg !2134
  br label %130, !dbg !2135

112:                                              ; preds = %0
  %113 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2136
  %114 = tail call i32 @Ramp_Step(ptr noundef %113) #5, !dbg !2137
    #dbg_value(i32 %114, !1973, !DIExpression(), !1982)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2138
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !2139
    #dbg_value(float %116, !1974, !DIExpression(), !1982)
  %117 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2140
  tail call void @HudSprite_SetRect(ptr noundef %117, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 4) #5, !dbg !2141
  tail call void @HudSprite_Center(ptr noundef %117) #5, !dbg !2142
  %118 = fmul float %116, 5.120000e+02, !dbg !2143
  %119 = fptosi float %118 to i32, !dbg !2144
  tail call void @HudSprite_Move(ptr noundef %117, i32 noundef %119, i32 noundef 0) #5, !dbg !2145
  %120 = icmp eq i32 %114, 0, !dbg !2146
  br i1 %120, label %130, label %121, !dbg !2148

121:                                              ; preds = %112
  %122 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2149
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 12, !dbg !2151
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !2152
  %125 = add nsw i32 %124, 1, !dbg !2153
  store i32 %125, ptr addrspace(271) %123, align 4, !dbg !2154
  br label %130, !dbg !2155

126:                                              ; preds = %0
  %127 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2156
  tail call void @HudSprite_Show(ptr noundef %127, i32 noundef 0) #5, !dbg !2157
  %128 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2158
  tail call void @HudSprite_Show(ptr noundef %128, i32 noundef 0) #5, !dbg !2159
  %129 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2160
  tail call void @HudSprite_Show(ptr noundef %129, i32 noundef 0) #5, !dbg !2161
  br label %130, !dbg !2162

130:                                              ; preds = %112, %121, %97, %107, %88, %92, %62, %80, %53, %57, %38, %48, %23, %33, %0, %126
  ret void, !dbg !2163
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateSpinA(ptr noundef %0) local_unnamed_addr #0 !dbg !2164 {
    #dbg_value(ptr %0, !2166, !DIExpression(), !2178)
  %2 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2179
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !2180
    #dbg_value(ptr addrspace(271) %3, !2167, !DIExpression(), !2178)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2181
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2181
    #dbg_value(ptr addrspace(271) %5, !2168, !DIExpression(), !2178)
    #dbg_value(ptr addrspace(271) %5, !2169, !DIExpression(DW_OP_plus_uconst, 364, DW_OP_stack_value), !2178)
    #dbg_value(float 0.000000e+00, !2170, !DIExpression(), !2178)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !2182
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2183
  switch i32 %7, label %81 [
    i32 0, label %8
    i32 1, label %18
    i32 2, label %48
    i32 3, label %53
    i32 4, label %72
  ], !dbg !2184

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2185
  tail call void @HudSprite_Show(ptr noundef %9, i32 noundef 1) #5, !dbg !2186
  %10 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2187
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2188
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2187
  tail call void @HudSprite_InitTex(ptr noundef %9, ptr noundef %12, i32 noundef 4, i32 noundef 0) #5, !dbg !2189
  tail call void @HudSprite_SetRect(ptr noundef %9, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !2190
  tail call void @HudSprite_SetUv(ptr noundef %9, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 64) #5, !dbg !2191
  %13 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2192
  tail call void @Ramp_Start(ptr noundef %13, float noundef 0x3FEA8F5C20000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2193
  %14 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2194
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !2195
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2196
  %17 = add nsw i32 %16, 1, !dbg !2197
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !2198
  br label %18, !dbg !2194

18:                                               ; preds = %1, %8
  %19 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2199
  %20 = tail call i32 @Ramp_Step(ptr noundef %19) #5, !dbg !2200
    #dbg_value(i32 %20, !2171, !DIExpression(), !2178)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2201
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2201
  %23 = tail call float @Port_powf(float noundef %22, float noundef 3.000000e+00) #5, !dbg !2202
  %24 = fmul float %23, 1.500000e+00, !dbg !2203
  %25 = fmul float %24, 0x401921FB40000000, !dbg !2204
    #dbg_value(float %25, !2170, !DIExpression(), !2178)
  %26 = fcmp ogt float %25, 0x400921FB40000000, !dbg !2205
  br i1 %26, label %27, label %31, !dbg !2206

27:                                               ; preds = %18, %27
  %28 = phi float [ %29, %27 ], [ %25, %18 ]
    #dbg_value(float %28, !2170, !DIExpression(), !2178)
  %29 = fadd float %28, 0xC01921FB40000000, !dbg !2207
    #dbg_value(float %29, !2170, !DIExpression(), !2178)
  %30 = fcmp ogt float %29, 0x400921FB40000000, !dbg !2209
  br i1 %30, label %27, label %31, !dbg !2210, !llvm.loop !2211

31:                                               ; preds = %27, %18
  %32 = phi float [ %25, %18 ], [ %29, %27 ], !dbg !2214
  %33 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2215
  %34 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2216
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2217
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2216
  tail call void @HudSprite_InitTex(ptr noundef %33, ptr noundef %36, i32 noundef 4, i32 noundef 0) #5, !dbg !2218
  tail call void @HudSprite_SetRect(ptr noundef %33, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !2219
  tail call void @HudSprite_SetUv(ptr noundef %33, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 64) #5, !dbg !2220
  %37 = load float, ptr addrspace(271) %21, align 4, !dbg !2221
  %38 = tail call float @Port_powf(float noundef %37, float noundef 3.000000e+00) #5, !dbg !2222
  %39 = fsub float 1.000000e+00, %38, !dbg !2223
    #dbg_value(float %39, !2172, !DIExpression(), !2178)
  %40 = fmul float %39, 1.280000e+02, !dbg !2224
  %41 = fptoui float %40 to i8, !dbg !2225
  %42 = zext i8 %41 to i32, !dbg !2225
  tail call void @HudSprite_SetColor(ptr noundef %33, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %42) #5, !dbg !2226
    #dbg_value(float 1.000000e+00, !2173, !DIExpression(), !2178)
  %43 = load float, ptr addrspace(271) %21, align 4, !dbg !2227
  %44 = tail call float @Port_powf(float noundef %43, float noundef 3.000000e+00) #5, !dbg !2228
  %45 = fadd float %44, 1.000000e+00, !dbg !2229
    #dbg_value(float %45, !2172, !DIExpression(), !2178)
  tail call void @HudSprite_Scale(ptr noundef %33, float noundef %45, float noundef %45) #5, !dbg !2230
  %46 = icmp eq i32 %20, 0, !dbg !2231
  br i1 %46, label %81, label %47, !dbg !2233

47:                                               ; preds = %31
  tail call void @Ramp_Start(ptr noundef %19, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2234
    #dbg_value(float 0.000000e+00, !2170, !DIExpression(), !2178)
  br label %76, !dbg !2236

48:                                               ; preds = %1
  %49 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2237
  %50 = tail call i32 @Ramp_Step(ptr noundef %49) #5, !dbg !2239
  %51 = icmp eq i32 %50, 0, !dbg !2240
  br i1 %51, label %81, label %52, !dbg !2241

52:                                               ; preds = %48
  tail call void @Ramp_Start(ptr noundef %49, float noundef 0x3FCD70A3C0000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2242
  br label %76, !dbg !2244

53:                                               ; preds = %1
  %54 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2245
  %55 = tail call i32 @Ramp_Step(ptr noundef %54) #5, !dbg !2246
    #dbg_value(i32 %55, !2171, !DIExpression(), !2178)
  %56 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2247
  %57 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2248
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !2249
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !2248
  tail call void @HudSprite_InitTex(ptr noundef %56, ptr noundef %59, i32 noundef 4, i32 noundef 0) #5, !dbg !2250
  tail call void @HudSprite_SetRect(ptr noundef %56, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !2251
  tail call void @HudSprite_SetUv(ptr noundef %56, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 64) #5, !dbg !2252
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2253
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !2253
  %62 = tail call float @Port_powf(float noundef %61, float noundef 3.000000e+00) #5, !dbg !2254
  %63 = fmul float %62, 1.280000e+02, !dbg !2255
  %64 = fptoui float %63 to i8, !dbg !2256
    #dbg_value(i8 %64, !2174, !DIExpression(), !2257)
    #dbg_value(ptr addrspace(271) %5, !2177, !DIExpression(), !2257)
  %65 = zext i8 %64 to i32, !dbg !2258
  tail call void @HudSprite_SetColor(ptr noundef %56, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %65) #5, !dbg !2259
  %66 = load float, ptr addrspace(271) %60, align 4, !dbg !2260
  %67 = tail call float @Port_powf(float noundef %66, float noundef 3.000000e+00) #5, !dbg !2261
  %68 = fsub float 2.000000e+00, %67, !dbg !2262
    #dbg_value(float %68, !2172, !DIExpression(), !2178)
  tail call void @HudSprite_Scale(ptr noundef %56, float noundef %68, float noundef %68) #5, !dbg !2263
  %69 = icmp eq i32 %55, 0, !dbg !2264
  br i1 %69, label %81, label %70, !dbg !2266

70:                                               ; preds = %53
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 27, !dbg !2267
  store i8 0, ptr addrspace(271) %71, align 1, !dbg !2269
  br label %76, !dbg !2270

72:                                               ; preds = %1
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 364, !dbg !2271
    #dbg_value(ptr addrspace(271) %73, !2169, !DIExpression(), !2178)
  %74 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2272
  tail call void @HudSprite_Show(ptr noundef %74, i32 noundef 0) #5, !dbg !2273
  %75 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !2274
  tail call void @HudSprite_Show(ptr noundef %75, i32 noundef 0) #5, !dbg !2275
  br label %83, !dbg !2276

76:                                               ; preds = %47, %52, %70
  %77 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2214
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 12, !dbg !2214
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !2214
  %80 = add nsw i32 %79, 1, !dbg !2214
  store i32 %80, ptr addrspace(271) %78, align 4, !dbg !2214
  br label %81, !dbg !2277

81:                                               ; preds = %76, %53, %48, %31, %1
  %82 = phi float [ 0.000000e+00, %1 ], [ 0.000000e+00, %48 ], [ %32, %31 ], [ 0.000000e+00, %53 ], [ 0.000000e+00, %76 ], !dbg !2178
    #dbg_value(float %82, !2170, !DIExpression(), !2178)
  tail call void @HudNode_SetRot(ptr noundef %0, float noundef %82) #5, !dbg !2277
  br label %83, !dbg !2278

83:                                               ; preds = %81, %72
  ret void, !dbg !2279
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateSpinB(ptr noundef %0) local_unnamed_addr #0 !dbg !2280 {
    #dbg_value(ptr %0, !2282, !DIExpression(), !2294)
  %2 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2295
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !2296
    #dbg_value(ptr addrspace(271) %3, !2283, !DIExpression(), !2294)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2297
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2297
    #dbg_value(ptr addrspace(271) %5, !2284, !DIExpression(), !2294)
    #dbg_value(ptr addrspace(271) %5, !2285, !DIExpression(DW_OP_plus_uconst, 364, DW_OP_stack_value), !2294)
    #dbg_value(float 0.000000e+00, !2286, !DIExpression(), !2294)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !2298
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2299
  switch i32 %7, label %81 [
    i32 0, label %8
    i32 1, label %18
    i32 2, label %48
    i32 3, label %53
    i32 4, label %72
  ], !dbg !2300

8:                                                ; preds = %1
  %9 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2301
  tail call void @HudSprite_Show(ptr noundef %9, i32 noundef 1) #5, !dbg !2302
  %10 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2303
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2304
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2303
  tail call void @HudSprite_InitTex(ptr noundef %9, ptr noundef %12, i32 noundef 4, i32 noundef 0) #5, !dbg !2305
  tail call void @HudSprite_SetRect(ptr noundef %9, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !2306
  tail call void @HudSprite_SetUv(ptr noundef %9, i32 noundef 0, i32 noundef 512, i32 noundef 64, i32 noundef 128) #5, !dbg !2307
  %13 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2308
  tail call void @Ramp_Start(ptr noundef %13, float noundef 0x3FEA8F5C20000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2309
  %14 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2310
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !2311
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2312
  %17 = add nsw i32 %16, 1, !dbg !2313
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !2314
  br label %18, !dbg !2310

18:                                               ; preds = %1, %8
  %19 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2315
  %20 = tail call i32 @Ramp_Step(ptr noundef %19) #5, !dbg !2316
    #dbg_value(i32 %20, !2287, !DIExpression(), !2294)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2317
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2317
  %23 = tail call float @Port_powf(float noundef %22, float noundef 3.000000e+00) #5, !dbg !2318
  %24 = fmul float %23, 1.500000e+00, !dbg !2319
  %25 = fmul float %24, 0x401921FB40000000, !dbg !2320
    #dbg_value(float %25, !2286, !DIExpression(), !2294)
  %26 = fcmp ogt float %25, 0x400921FB40000000, !dbg !2321
  br i1 %26, label %27, label %31, !dbg !2322

27:                                               ; preds = %18, %27
  %28 = phi float [ %29, %27 ], [ %25, %18 ]
    #dbg_value(float %28, !2286, !DIExpression(), !2294)
  %29 = fadd float %28, 0xC01921FB40000000, !dbg !2323
    #dbg_value(float %29, !2286, !DIExpression(), !2294)
  %30 = fcmp ogt float %29, 0x400921FB40000000, !dbg !2325
  br i1 %30, label %27, label %31, !dbg !2326, !llvm.loop !2327

31:                                               ; preds = %27, %18
  %32 = phi float [ %25, %18 ], [ %29, %27 ], !dbg !2330
  %33 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2331
  %34 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2332
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2333
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2332
  tail call void @HudSprite_InitTex(ptr noundef %33, ptr noundef %36, i32 noundef 4, i32 noundef 0) #5, !dbg !2334
  tail call void @HudSprite_SetRect(ptr noundef %33, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !2335
  tail call void @HudSprite_SetUv(ptr noundef %33, i32 noundef 0, i32 noundef 512, i32 noundef 64, i32 noundef 128) #5, !dbg !2336
  %37 = load float, ptr addrspace(271) %21, align 4, !dbg !2337
  %38 = tail call float @Port_powf(float noundef %37, float noundef 3.000000e+00) #5, !dbg !2338
  %39 = fsub float 1.000000e+00, %38, !dbg !2339
    #dbg_value(float %39, !2288, !DIExpression(), !2294)
  %40 = fmul float %39, 1.280000e+02, !dbg !2340
  %41 = fptoui float %40 to i8, !dbg !2341
  %42 = zext i8 %41 to i32, !dbg !2341
  tail call void @HudSprite_SetColor(ptr noundef %33, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %42) #5, !dbg !2342
    #dbg_value(float 1.000000e+00, !2289, !DIExpression(), !2294)
  %43 = load float, ptr addrspace(271) %21, align 4, !dbg !2343
  %44 = tail call float @Port_powf(float noundef %43, float noundef 3.000000e+00) #5, !dbg !2344
  %45 = fadd float %44, 1.000000e+00, !dbg !2345
    #dbg_value(float %45, !2288, !DIExpression(), !2294)
  tail call void @HudSprite_Scale(ptr noundef %33, float noundef %45, float noundef %45) #5, !dbg !2346
  %46 = icmp eq i32 %20, 0, !dbg !2347
  br i1 %46, label %81, label %47, !dbg !2349

47:                                               ; preds = %31
  tail call void @Ramp_Start(ptr noundef %19, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2350
    #dbg_value(float 0.000000e+00, !2286, !DIExpression(), !2294)
  br label %76, !dbg !2352

48:                                               ; preds = %1
  %49 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2353
  %50 = tail call i32 @Ramp_Step(ptr noundef %49) #5, !dbg !2355
  %51 = icmp eq i32 %50, 0, !dbg !2356
  br i1 %51, label %81, label %52, !dbg !2357

52:                                               ; preds = %48
  tail call void @Ramp_Start(ptr noundef %49, float noundef 0x3FCD70A3C0000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2358
  br label %76, !dbg !2360

53:                                               ; preds = %1
  %54 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2361
  %55 = tail call i32 @Ramp_Step(ptr noundef %54) #5, !dbg !2362
    #dbg_value(i32 %55, !2287, !DIExpression(), !2294)
  %56 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2363
  %57 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2364
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !2365
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !2364
  tail call void @HudSprite_InitTex(ptr noundef %56, ptr noundef %59, i32 noundef 4, i32 noundef 0) #5, !dbg !2366
  tail call void @HudSprite_SetRect(ptr noundef %56, i32 noundef -256, i32 noundef 256, i32 noundef -32, i32 noundef 32) #5, !dbg !2367
  tail call void @HudSprite_SetUv(ptr noundef %56, i32 noundef 0, i32 noundef 512, i32 noundef 64, i32 noundef 128) #5, !dbg !2368
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2369
  %61 = load float, ptr addrspace(271) %60, align 4, !dbg !2369
  %62 = tail call float @Port_powf(float noundef %61, float noundef 3.000000e+00) #5, !dbg !2370
  %63 = fmul float %62, 1.280000e+02, !dbg !2371
  %64 = fptoui float %63 to i8, !dbg !2372
    #dbg_value(i8 %64, !2290, !DIExpression(), !2373)
    #dbg_value(ptr addrspace(271) %5, !2293, !DIExpression(), !2373)
  %65 = zext i8 %64 to i32, !dbg !2374
  tail call void @HudSprite_SetColor(ptr noundef %56, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %65) #5, !dbg !2375
  %66 = load float, ptr addrspace(271) %60, align 4, !dbg !2376
  %67 = tail call float @Port_powf(float noundef %66, float noundef 3.000000e+00) #5, !dbg !2377
  %68 = fsub float 2.000000e+00, %67, !dbg !2378
    #dbg_value(float %68, !2288, !DIExpression(), !2294)
  tail call void @HudSprite_Scale(ptr noundef %56, float noundef %68, float noundef %68) #5, !dbg !2379
  %69 = icmp eq i32 %55, 0, !dbg !2380
  br i1 %69, label %81, label %70, !dbg !2382

70:                                               ; preds = %53
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 27, !dbg !2383
  store i8 0, ptr addrspace(271) %71, align 1, !dbg !2385
  br label %76, !dbg !2386

72:                                               ; preds = %1
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 364, !dbg !2387
    #dbg_value(ptr addrspace(271) %73, !2285, !DIExpression(), !2294)
  %74 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2388
  tail call void @HudSprite_Show(ptr noundef %74, i32 noundef 0) #5, !dbg !2389
  %75 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !2390
  tail call void @HudSprite_Show(ptr noundef %75, i32 noundef 0) #5, !dbg !2391
  br label %83, !dbg !2392

76:                                               ; preds = %47, %52, %70
  %77 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2330
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 12, !dbg !2330
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !2330
  %80 = add nsw i32 %79, 1, !dbg !2330
  store i32 %80, ptr addrspace(271) %78, align 4, !dbg !2330
  br label %81, !dbg !2393

81:                                               ; preds = %76, %53, %48, %31, %1
  %82 = phi float [ 0.000000e+00, %1 ], [ 0.000000e+00, %48 ], [ %32, %31 ], [ 0.000000e+00, %53 ], [ 0.000000e+00, %76 ], !dbg !2294
    #dbg_value(float %82, !2286, !DIExpression(), !2294)
  tail call void @HudNode_SetRot(ptr noundef %0, float noundef %82) #5, !dbg !2393
  br label %83, !dbg !2394

83:                                               ; preds = %81, %72
  ret void, !dbg !2395
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_DrawTrail() local_unnamed_addr #0 !dbg !2396 {
  %1 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2400
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !2401
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2401
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !2402
  %5 = and i32 %4, 1, !dbg !2403
  %6 = icmp eq i32 %5, 0, !dbg !2404
  br i1 %6, label %7, label %13, !dbg !2405

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 27, !dbg !2406
  %9 = load i8, ptr addrspace(271) %8, align 1, !dbg !2406
  %10 = zext i8 %9 to i32, !dbg !2407
  %11 = shl nuw nsw i32 %10, 1, !dbg !2408
    #dbg_value(i32 %11, !2398, !DIExpression(), !2409)
  %12 = icmp eq i8 %9, 0, !dbg !2410
  br i1 %12, label %13, label %27, !dbg !2412

13:                                               ; preds = %0, %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !2413
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2413
  %16 = icmp eq i32 %15, 1, !dbg !2414
  br i1 %16, label %17, label %27, !dbg !2415

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !2416
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2417
  %20 = and i32 %19, 1, !dbg !2418
  %21 = icmp eq i32 %20, 0, !dbg !2419
  br i1 %21, label %22, label %27, !dbg !2420

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 55, !dbg !2421
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !2421
  %25 = zext i8 %24 to i32, !dbg !2422
  %26 = shl nuw nsw i32 %25, 1, !dbg !2423
    #dbg_value(i32 %26, !2398, !DIExpression(), !2409)
  br label %27, !dbg !2424

27:                                               ; preds = %22, %17, %13, %7
  %28 = phi i32 [ %11, %7 ], [ 0, %17 ], [ %26, %22 ], [ 0, %13 ], !dbg !2409
    #dbg_value(i32 %28, !2398, !DIExpression(), !2409)
  %29 = tail call i32 @Port_EsenciaFinishCue(i32 noundef 6, i32 noundef %28) #5, !dbg !2425
  %30 = icmp eq i32 %29, 0, !dbg !2427
  br i1 %30, label %31, label %107, !dbg !2428

31:                                               ; preds = %27
  tail call void @HudGfx_ClearAlpha() #5, !dbg !2429
  %32 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2430
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !2431
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !2431
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !2432
  %36 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !2433
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !2434
  tail call void @HudSprite_Draw(ptr noundef %35, ptr noundef %37, i32 noundef 0) #5, !dbg !2435
    #dbg_value(i32 0, !2399, !DIExpression(), !2409)
    #dbg_value(i32 0, !2399, !DIExpression(), !2409)
  %38 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2436
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !2439
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !2439
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 28, !dbg !2436
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2440
  %43 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2441
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !2442
  tail call void @HudSprite_Draw(ptr noundef %42, ptr noundef %44, i32 noundef 0) #5, !dbg !2443
    #dbg_value(i32 1, !2399, !DIExpression(), !2409)
  %45 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2436
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !2439
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !2439
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 56, !dbg !2436
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2440
  %50 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !2441
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2442
  tail call void @HudSprite_Draw(ptr noundef %49, ptr noundef %51, i32 noundef 0) #5, !dbg !2443
    #dbg_value(i32 2, !2399, !DIExpression(), !2409)
  %52 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2436
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !2439
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !2439
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 84, !dbg !2436
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !2440
  %57 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !2441
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !2442
  tail call void @HudSprite_Draw(ptr noundef %56, ptr noundef %58, i32 noundef 0) #5, !dbg !2443
    #dbg_value(i32 3, !2399, !DIExpression(), !2409)
  %59 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2436
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 4, !dbg !2439
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !2439
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 112, !dbg !2436
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !2440
  %64 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !2441
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !2442
  tail call void @HudSprite_Draw(ptr noundef %63, ptr noundef %65, i32 noundef 0) #5, !dbg !2443
    #dbg_value(i32 4, !2399, !DIExpression(), !2409)
  %66 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2436
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 4, !dbg !2439
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !2439
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 140, !dbg !2436
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !2440
  %71 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2441
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2442
  tail call void @HudSprite_Draw(ptr noundef %70, ptr noundef %72, i32 noundef 0) #5, !dbg !2443
    #dbg_value(i32 5, !2399, !DIExpression(), !2409)
  %73 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2436
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4, !dbg !2439
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !2439
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 168, !dbg !2436
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !2440
  %78 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !2441
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !2442
  tail call void @HudSprite_Draw(ptr noundef %77, ptr noundef %79, i32 noundef 0) #5, !dbg !2443
    #dbg_value(i32 6, !2399, !DIExpression(), !2409)
  %80 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2436
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !2439
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !2439
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 196, !dbg !2436
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !2440
  %85 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !2441
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !2442
  tail call void @HudSprite_Draw(ptr noundef %84, ptr noundef %86, i32 noundef 0) #5, !dbg !2443
    #dbg_value(i32 7, !2399, !DIExpression(), !2409)
  %87 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2436
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 4, !dbg !2439
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !2439
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 224, !dbg !2436
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !2440
  %92 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !2441
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !2442
  tail call void @HudSprite_Draw(ptr noundef %91, ptr noundef %93, i32 noundef 0) #5, !dbg !2443
    #dbg_value(i32 8, !2399, !DIExpression(), !2409)
  tail call void @HudGfx_CallBegin(ptr noundef nonnull @HudNotice_GsBeginAddAlpha) #5, !dbg !2444
  %94 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2445
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 4, !dbg !2446
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !2446
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !2447
  %98 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !2448
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !2449
  tail call void @HudSprite_Draw(ptr noundef %97, ptr noundef %99, i32 noundef 0) #5, !dbg !2450
  %100 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2451
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 4, !dbg !2452
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !2452
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 364, !dbg !2451
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !2453
  %105 = load ptr addrspace(271), ptr addrspace(271) %100, align 4, !dbg !2454
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !2455
  tail call void @HudSprite_Draw(ptr noundef %104, ptr noundef %106, i32 noundef 1) #5, !dbg !2456
  tail call void @HudGfx_CallEnd(ptr noundef nonnull @HudNotice_GsEndAddAlpha) #5, !dbg !2457
  br label %107, !dbg !2458

107:                                              ; preds = %27, %31
  ret void, !dbg !2459
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudNotice_UpdateTrail() local_unnamed_addr #0 !dbg !2460 {
  %1 = alloca %union.HudNoticeVec, align 4, !DIAssignID !2486
    #dbg_assign(i1 poison, !2466, !DIExpression(), !2486, ptr %1, !DIExpression(), !2487)
  %2 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2488
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !2489
    #dbg_value(ptr addrspace(271) %3, !2462, !DIExpression(), !2487)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !2490
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !2490
    #dbg_value(ptr addrspace(271) %5, !2463, !DIExpression(), !2487)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !2491
    #dbg_value(ptr addrspace(271) %6, !2464, !DIExpression(), !2487)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 364, !dbg !2492
    #dbg_value(ptr addrspace(271) %7, !2465, !DIExpression(), !2487)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !2493
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !2494
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2495
  switch i32 %9, label %237 [
    i32 0, label %10
    i32 1, label %35
    i32 2, label %157
    i32 3, label %166
    i32 4, label %175
    i32 5, label %184
    i32 6, label %193
    i32 7, label %219
  ], !dbg !2496

10:                                               ; preds = %0
  %11 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2497
  tail call void @HudSprite_Show(ptr noundef %11, i32 noundef 0) #5, !dbg !2498
  %12 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2499
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !2500
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2499
  tail call void @HudSprite_InitTex(ptr noundef %11, ptr noundef %14, i32 noundef 5, i32 noundef 0) #5, !dbg !2501
  tail call void @HudSprite_Center(ptr noundef %11) #5, !dbg !2502
  %15 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2503
  tail call void @HudSprite_Show(ptr noundef %15, i32 noundef 0) #5, !dbg !2504
    #dbg_value(i32 0, !2469, !DIExpression(), !2487)
  br label %16, !dbg !2505

16:                                               ; preds = %10, %16
  %17 = phi i32 [ 0, %10 ], [ %26, %16 ]
    #dbg_value(i32 %17, !2469, !DIExpression(), !2487)
  %18 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2506
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 68, !dbg !2509
  %20 = getelementptr inbounds nuw float, ptr addrspace(271) %19, i32 %17, !dbg !2506
  store float 1.000000e+00, ptr addrspace(271) %20, align 4, !dbg !2510
  %21 = getelementptr inbounds nuw %struct.HudDSprite, ptr addrspace(271) %6, i32 %17, !dbg !2511
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2512
  tail call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #5, !dbg !2513
  %23 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2514
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2515
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2514
  tail call void @HudSprite_InitTex(ptr noundef %22, ptr noundef %25, i32 noundef 5, i32 noundef 0) #5, !dbg !2516
  tail call void @HudSprite_Center(ptr noundef %22) #5, !dbg !2517
  %26 = add nuw nsw i32 %17, 1, !dbg !2518
    #dbg_value(i32 %26, !2469, !DIExpression(), !2487)
  %27 = icmp eq i32 %26, 8, !dbg !2519
  br i1 %27, label %28, label %16, !dbg !2520, !llvm.loop !2521

28:                                               ; preds = %16
  %29 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2524
  tail call void @Ramp_Start(ptr noundef %29, float noundef 0x3FEDC28F40000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2525
  %30 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2526
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !2527
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !2528
  %33 = add nsw i32 %32, 1, !dbg !2529
  store i32 %33, ptr addrspace(271) %31, align 4, !dbg !2530
  %34 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2531
  br label %35, !dbg !2526

35:                                               ; preds = %28, %0
  %36 = phi ptr addrspace(271) [ %34, %28 ], [ %2, %0 ], !dbg !2531
  %37 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2534
    #dbg_value(i32 6, !2469, !DIExpression(), !2487)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 92, !dbg !2531
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !2535
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 96, !dbg !2536
  store float %39, ptr addrspace(271) %40, align 4, !dbg !2537
    #dbg_value(i32 5, !2469, !DIExpression(), !2487)
  %41 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2531
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 88, !dbg !2531
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !2538
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 92, !dbg !2536
  store float %43, ptr addrspace(271) %44, align 4, !dbg !2539
    #dbg_value(i32 4, !2469, !DIExpression(), !2487)
  %45 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2531
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 84, !dbg !2531
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !2540
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 88, !dbg !2536
  store float %47, ptr addrspace(271) %48, align 4, !dbg !2541
    #dbg_value(i32 3, !2469, !DIExpression(), !2487)
  %49 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2531
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 80, !dbg !2531
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !2542
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 84, !dbg !2536
  store float %51, ptr addrspace(271) %52, align 4, !dbg !2543
    #dbg_value(i32 2, !2469, !DIExpression(), !2487)
  %53 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2531
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 76, !dbg !2531
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !2544
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 80, !dbg !2536
  store float %55, ptr addrspace(271) %56, align 4, !dbg !2545
    #dbg_value(i32 1, !2469, !DIExpression(), !2487)
  %57 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2531
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 72, !dbg !2531
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !2546
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 76, !dbg !2536
  store float %59, ptr addrspace(271) %60, align 4, !dbg !2547
    #dbg_value(i32 0, !2469, !DIExpression(), !2487)
  %61 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2531
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 68, !dbg !2548
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !2549
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 72, !dbg !2536
  store float %63, ptr addrspace(271) %64, align 4, !dbg !2550
    #dbg_value(i32 -1, !2469, !DIExpression(), !2487)
  %65 = tail call i32 @Ramp_Step(ptr noundef %37) #5, !dbg !2551
    #dbg_value(i32 %65, !2468, !DIExpression(), !2487)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2552
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !2553
  %68 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2554
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 68, !dbg !2555
  store float %67, ptr addrspace(271) %69, align 4, !dbg !2556
    #dbg_value(i32 0, !2469, !DIExpression(), !2487)
  %70 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2557
  tail call void @HudSprite_Show(ptr noundef %70, i32 noundef 1) #5, !dbg !2560
  %71 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2561
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !2562
  %73 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2563
  %74 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !2561
  tail call void @HudSprite_InitTex(ptr noundef %73, ptr noundef %74, i32 noundef 5, i32 noundef 0) #5, !dbg !2564
    #dbg_value(ptr addrspace(271) %6, !2467, !DIExpression(), !2487)
  tail call void @HudSprite_Center(ptr noundef %73) #5, !dbg !2565
  %75 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2566
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 68, !dbg !2567
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !2566
  %78 = fsub float 1.000000e+00, %77, !dbg !2568
  %79 = tail call float @Port_powf(float noundef %78, float noundef 3.000000e+00) #5, !dbg !2569
  %80 = fsub float 1.000000e+00, %79, !dbg !2570
    #dbg_value(float %80, !2470, !DIExpression(), !2571)
  %81 = fadd float %80, 1.000000e+00, !dbg !2572
    #dbg_value(float %81, !2470, !DIExpression(), !2571)
  tail call void @HudSprite_Scale(ptr noundef %73, float noundef %81, float noundef %81) #5, !dbg !2573
  %82 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2574
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 68, !dbg !2575
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !2574
  %85 = fsub float 1.000000e+00, %84, !dbg !2576
  %86 = tail call float @Port_powf(float noundef %85, float noundef 3.000000e+00) #5, !dbg !2577
  %87 = fadd float %86, -1.000000e+00, !dbg !2578
  %88 = fadd float %87, 1.000000e+00, !dbg !2578
  %89 = fmul float %88, 1.280000e+02, !dbg !2579
  %90 = fptoui float %89 to i8, !dbg !2580
    #dbg_value(i8 %90, !2474, !DIExpression(), !2581)
    #dbg_value(ptr addrspace(271) %6, !2476, !DIExpression(), !2581)
  %91 = zext i8 %90 to i32, !dbg !2582
  tail call void @HudSprite_SetColor(ptr noundef %73, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %91) #5, !dbg !2583
    #dbg_value(i32 1, !2469, !DIExpression(), !2487)
  br label %92, !dbg !2584

92:                                               ; preds = %92, %35
  %93 = phi i32 [ 1, %35 ], [ %126, %92 ]
    #dbg_value(i32 %93, !2469, !DIExpression(), !2487)
  %94 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2585
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 68, !dbg !2588
  %96 = load float, ptr addrspace(271) %95, align 4, !dbg !2585
  %97 = getelementptr float, ptr addrspace(271) %95, i32 %93, !dbg !2589
  %98 = getelementptr i8, ptr addrspace(271) %97, i32 -4, !dbg !2589
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !2589
  %100 = fcmp une float %96, %99, !dbg !2590
  %101 = getelementptr inbounds nuw %struct.HudDSprite, ptr addrspace(271) %6, i32 %93, !dbg !2591
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !2591
  %103 = zext i1 %100 to i32
  tail call void @HudSprite_Show(ptr noundef %102, i32 noundef %103) #5, !dbg !2591
  %104 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2561
  %105 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !2562
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !2561
  tail call void @HudSprite_InitTex(ptr noundef %102, ptr noundef %106, i32 noundef 5, i32 noundef 0) #5, !dbg !2564
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %93), !2467, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2487)
  tail call void @HudSprite_Center(ptr noundef %102) #5, !dbg !2565
  %107 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2566
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 68, !dbg !2567
  %109 = getelementptr inbounds nuw float, ptr addrspace(271) %108, i32 %93, !dbg !2566
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !2566
  %111 = fsub float 1.000000e+00, %110, !dbg !2568
  %112 = tail call float @Port_powf(float noundef %111, float noundef 3.000000e+00) #5, !dbg !2569
  %113 = fsub float 1.000000e+00, %112, !dbg !2592
    #dbg_value(float %113, !2470, !DIExpression(), !2571)
  %114 = fadd float %113, 1.000000e+00, !dbg !2593
    #dbg_value(float %114, !2470, !DIExpression(), !2571)
  tail call void @HudSprite_Scale(ptr noundef %102, float noundef %114, float noundef %114) #5, !dbg !2573
  %115 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2574
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 68, !dbg !2575
  %117 = getelementptr inbounds nuw float, ptr addrspace(271) %116, i32 %93, !dbg !2574
  %118 = load float, ptr addrspace(271) %117, align 4, !dbg !2574
  %119 = fsub float 1.000000e+00, %118, !dbg !2576
  %120 = tail call float @Port_powf(float noundef %119, float noundef 3.000000e+00) #5, !dbg !2577
  %121 = fadd float %120, -1.000000e+00, !dbg !2578
  %122 = fadd float %121, 1.000000e+00, !dbg !2578
  %123 = fmul float %122, 1.280000e+02, !dbg !2594
  %124 = fptoui float %123 to i8, !dbg !2595
    #dbg_value(i8 %124, !2474, !DIExpression(), !2581)
    #dbg_value(!DIArgList(ptr addrspace(271) %6, i32 %93), !2476, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 28, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2581)
  %125 = zext i8 %124 to i32, !dbg !2582
  tail call void @HudSprite_SetColor(ptr noundef %102, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %125) #5, !dbg !2583
  %126 = add nuw nsw i32 %93, 1, !dbg !2596
    #dbg_value(i32 %126, !2469, !DIExpression(), !2487)
  %127 = icmp eq i32 %126, 8, !dbg !2597
  br i1 %127, label %128, label %92, !dbg !2598, !llvm.loop !2599

128:                                              ; preds = %92
  %129 = icmp eq i32 %65, 0, !dbg !2603
  br i1 %129, label %237, label %130, !dbg !2605

130:                                              ; preds = %128
  %131 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2606
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 68, !dbg !2607
  %133 = load float, ptr addrspace(271) %132, align 4, !dbg !2606
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 96, !dbg !2608
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !2608
  %136 = fcmp oeq float %133, %135, !dbg !2609
  br i1 %136, label %137, label %237, !dbg !2610

137:                                              ; preds = %130
  tail call void @Ramp_Start(ptr noundef %37, float noundef 0x3FD6666660000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2611
    #dbg_value(i32 0, !2469, !DIExpression(), !2487)
  tail call void @HudSprite_Show(ptr noundef %73, i32 noundef 0) #5, !dbg !2613
    #dbg_value(i32 1, !2469, !DIExpression(), !2487)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !2616
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !2617
  tail call void @HudSprite_Show(ptr noundef %139, i32 noundef 0) #5, !dbg !2613
    #dbg_value(i32 2, !2469, !DIExpression(), !2487)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !2616
  %141 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !2617
  tail call void @HudSprite_Show(ptr noundef %141, i32 noundef 0) #5, !dbg !2613
    #dbg_value(i32 3, !2469, !DIExpression(), !2487)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !2616
  %143 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !2617
  tail call void @HudSprite_Show(ptr noundef %143, i32 noundef 0) #5, !dbg !2613
    #dbg_value(i32 4, !2469, !DIExpression(), !2487)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 140, !dbg !2616
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !2617
  tail call void @HudSprite_Show(ptr noundef %145, i32 noundef 0) #5, !dbg !2613
    #dbg_value(i32 5, !2469, !DIExpression(), !2487)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 168, !dbg !2616
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !2617
  tail call void @HudSprite_Show(ptr noundef %147, i32 noundef 0) #5, !dbg !2613
    #dbg_value(i32 6, !2469, !DIExpression(), !2487)
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 196, !dbg !2616
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !2617
  tail call void @HudSprite_Show(ptr noundef %149, i32 noundef 0) #5, !dbg !2613
    #dbg_value(i32 7, !2469, !DIExpression(), !2487)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 224, !dbg !2616
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !2617
  tail call void @HudSprite_Show(ptr noundef %151, i32 noundef 0) #5, !dbg !2613
    #dbg_value(i32 8, !2469, !DIExpression(), !2487)
  %152 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2618
  tail call void @HudSprite_Show(ptr noundef %152, i32 noundef 1) #5, !dbg !2619
  %153 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2620
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 12, !dbg !2621
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !2622
  %156 = add nsw i32 %155, 1, !dbg !2623
  store i32 %156, ptr addrspace(271) %154, align 4, !dbg !2624
  br label %237, !dbg !2625

157:                                              ; preds = %0
  %158 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2626
  %159 = tail call i32 @Ramp_Step(ptr noundef %158) #5, !dbg !2628
  %160 = icmp eq i32 %159, 0, !dbg !2629
  br i1 %160, label %237, label %161, !dbg !2630

161:                                              ; preds = %157
  tail call void @Ramp_Start(ptr noundef %158, float noundef 0x3FE9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2631
  %162 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2633
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 12, !dbg !2634
  %164 = load i32, ptr addrspace(271) %163, align 4, !dbg !2635
  %165 = add nsw i32 %164, 1, !dbg !2636
  store i32 %165, ptr addrspace(271) %163, align 4, !dbg !2637
  br label %237, !dbg !2638

166:                                              ; preds = %0
  %167 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2639
  %168 = tail call i32 @Ramp_Step(ptr noundef %167) #5, !dbg !2641
  %169 = icmp eq i32 %168, 0, !dbg !2642
  br i1 %169, label %237, label %170, !dbg !2643

170:                                              ; preds = %166
  tail call void @Ramp_Start(ptr noundef %167, float noundef 0x3FD6666660000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2644
  %171 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2646
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 12, !dbg !2647
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !2648
  %174 = add nsw i32 %173, 1, !dbg !2649
  store i32 %174, ptr addrspace(271) %172, align 4, !dbg !2650
  br label %237, !dbg !2651

175:                                              ; preds = %0
  %176 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2652
  %177 = tail call i32 @Ramp_Step(ptr noundef %176) #5, !dbg !2654
  %178 = icmp eq i32 %177, 0, !dbg !2655
  br i1 %178, label %237, label %179, !dbg !2656

179:                                              ; preds = %175
  tail call void @Ramp_Start(ptr noundef %176, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2657
  %180 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2659
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 12, !dbg !2660
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !2661
  %183 = add nsw i32 %182, 1, !dbg !2662
  store i32 %183, ptr addrspace(271) %181, align 4, !dbg !2663
  br label %237, !dbg !2664

184:                                              ; preds = %0
  %185 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2665
  %186 = tail call i32 @Ramp_Step(ptr noundef %185) #5, !dbg !2667
  %187 = icmp eq i32 %186, 0, !dbg !2668
  br i1 %187, label %237, label %188, !dbg !2669

188:                                              ; preds = %184
  tail call void @Ramp_Start(ptr noundef %185, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2670
  %189 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2672
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 12, !dbg !2673
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !2674
  %192 = add nsw i32 %191, 1, !dbg !2675
  store i32 %192, ptr addrspace(271) %190, align 4, !dbg !2676
  br label %237, !dbg !2677

193:                                              ; preds = %0
  %194 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2678
  tail call void @HudSprite_Show(ptr noundef %194, i32 noundef 1) #5, !dbg !2679
  %195 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2680
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !2681
  %197 = addrspacecast ptr addrspace(271) %196 to ptr, !dbg !2680
  tail call void @HudSprite_InitTex(ptr noundef %194, ptr noundef %197, i32 noundef 5, i32 noundef 0) #5, !dbg !2682
  tail call void @HudSprite_Center(ptr noundef %194) #5, !dbg !2683
  %198 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2684
  %199 = tail call i32 @Ramp_Step(ptr noundef %198) #5, !dbg !2685
  %200 = icmp eq i32 %199, 0, !dbg !2686
  br i1 %200, label %207, label %201, !dbg !2687

201:                                              ; preds = %193
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 27, !dbg !2688
  store i8 0, ptr addrspace(271) %202, align 1, !dbg !2690
  %203 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2691
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 12, !dbg !2692
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !2693
  %206 = add nsw i32 %205, 1, !dbg !2694
  store i32 %206, ptr addrspace(271) %204, align 4, !dbg !2695
  br label %237, !dbg !2696

207:                                              ; preds = %193
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2697
  %209 = load float, ptr addrspace(271) %208, align 4, !dbg !2697
  %210 = tail call float @Port_powf(float noundef %209, float noundef 3.000000e+00) #5, !dbg !2698
  %211 = fmul float %210, 1.280000e+02, !dbg !2699
  %212 = fptoui float %211 to i8, !dbg !2700
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 27, !dbg !2701
  store i8 %212, ptr addrspace(271) %213, align 1, !dbg !2702
  %214 = load float, ptr addrspace(271) %208, align 4, !dbg !2703
  %215 = tail call float @Port_powf(float noundef %214, float noundef 3.000000e+00) #5, !dbg !2704
  %216 = fsub float 1.000000e+00, %215, !dbg !2705
  %217 = fmul float %216, 0x3FD3333320000000, !dbg !2706
  %218 = fadd float %217, 1.000000e+00, !dbg !2707
    #dbg_value(float %218, !2477, !DIExpression(), !2708)
  tail call void @HudSprite_Scale(ptr noundef %194, float noundef %218, float noundef %218) #5, !dbg !2709
  br label %237

219:                                              ; preds = %0
  %220 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2710
  tail call void @HudSprite_Show(ptr noundef %220, i32 noundef 0) #5, !dbg !2711
  %221 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2712
  tail call void @HudSprite_Show(ptr noundef %221, i32 noundef 0) #5, !dbg !2713
    #dbg_value(i32 0, !2469, !DIExpression(), !2487)
  %222 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2714
  tail call void @HudSprite_Show(ptr noundef %222, i32 noundef 0) #5, !dbg !2717
    #dbg_value(i32 1, !2469, !DIExpression(), !2487)
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !2718
  %224 = addrspacecast ptr addrspace(271) %223 to ptr, !dbg !2714
  tail call void @HudSprite_Show(ptr noundef %224, i32 noundef 0) #5, !dbg !2717
    #dbg_value(i32 2, !2469, !DIExpression(), !2487)
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !2718
  %226 = addrspacecast ptr addrspace(271) %225 to ptr, !dbg !2714
  tail call void @HudSprite_Show(ptr noundef %226, i32 noundef 0) #5, !dbg !2717
    #dbg_value(i32 3, !2469, !DIExpression(), !2487)
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !2718
  %228 = addrspacecast ptr addrspace(271) %227 to ptr, !dbg !2714
  tail call void @HudSprite_Show(ptr noundef %228, i32 noundef 0) #5, !dbg !2717
    #dbg_value(i32 4, !2469, !DIExpression(), !2487)
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 140, !dbg !2718
  %230 = addrspacecast ptr addrspace(271) %229 to ptr, !dbg !2714
  tail call void @HudSprite_Show(ptr noundef %230, i32 noundef 0) #5, !dbg !2717
    #dbg_value(i32 5, !2469, !DIExpression(), !2487)
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 168, !dbg !2718
  %232 = addrspacecast ptr addrspace(271) %231 to ptr, !dbg !2714
  tail call void @HudSprite_Show(ptr noundef %232, i32 noundef 0) #5, !dbg !2717
    #dbg_value(i32 6, !2469, !DIExpression(), !2487)
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 196, !dbg !2718
  %234 = addrspacecast ptr addrspace(271) %233 to ptr, !dbg !2714
  tail call void @HudSprite_Show(ptr noundef %234, i32 noundef 0) #5, !dbg !2717
    #dbg_value(i32 7, !2469, !DIExpression(), !2487)
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 224, !dbg !2718
  %236 = addrspacecast ptr addrspace(271) %235 to ptr, !dbg !2714
  tail call void @HudSprite_Show(ptr noundef %236, i32 noundef 0) #5, !dbg !2717
    #dbg_value(i32 8, !2469, !DIExpression(), !2487)
  br label %362, !dbg !2719

237:                                              ; preds = %201, %207, %184, %188, %175, %179, %166, %170, %157, %161, %128, %130, %137, %0
  %238 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2720
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 12, !dbg !2721
  %240 = load i32, ptr addrspace(271) %239, align 4, !dbg !2721
  switch i32 %240, label %360 [
    i32 2, label %241
    i32 3, label %285
    i32 4, label %307
  ], !dbg !2722

241:                                              ; preds = %237
  %242 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !2723
  %243 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2725
  call void @HudSprite_Show(ptr noundef %243, i32 noundef 1) #5, !dbg !2726
  %244 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2727
  %245 = load ptr addrspace(271), ptr addrspace(271) %244, align 4, !dbg !2728
  %246 = addrspacecast ptr addrspace(271) %245 to ptr, !dbg !2727
  call void @HudSprite_InitTex(ptr noundef %243, ptr noundef %246, i32 noundef 7, i32 noundef 0) #5, !dbg !2729
  call void @HudSprite_SetRect(ptr noundef %243, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !2730
  %247 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2731
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 16, !dbg !2732
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !2732
  %250 = mul nsw i32 %249, 42, !dbg !2733
  %251 = add nsw i32 %250, 42, !dbg !2734
  call void @HudSprite_SetUv(ptr noundef %243, i32 noundef 0, i32 noundef 512, i32 noundef %250, i32 noundef %251) #5, !dbg !2735
  call void @HudSprite_Center(ptr noundef %243) #5, !dbg !2736
  %252 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2737
    #dbg_assign(float 0.000000e+00, !2466, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2738, ptr %252, !DIExpression(), !2487)
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2739
  %254 = load float, ptr addrspace(271) %253, align 4, !dbg !2739
  %255 = fsub float 1.000000e+00, %254, !dbg !2740
    #dbg_assign(float %255, !2466, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2741, ptr %1, !DIExpression(), !2487)
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 380, !dbg !2742
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 382, !dbg !2743
  %258 = load i16, ptr addrspace(271) %257, align 2, !dbg !2743
  %259 = sext i16 %258 to i32, !dbg !2743
  %260 = load i16, ptr addrspace(271) %256, align 4, !dbg !2744
  %261 = sext i16 %260 to i32, !dbg !2744
  %262 = sub nsw i32 %259, %261, !dbg !2745
  %263 = sitofp i32 %262 to float, !dbg !2746
  %264 = fneg float %263, !dbg !2747
  %265 = fmul float %255, %264, !dbg !2747
  store float %265, ptr %1, align 4, !dbg !2748, !DIAssignID !2749
    #dbg_assign(float %265, !2466, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2749, ptr %1, !DIExpression(), !2487)
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 386, !dbg !2750
  %267 = load i16, ptr addrspace(271) %266, align 2, !dbg !2750
  %268 = sext i16 %267 to i32, !dbg !2750
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 384, !dbg !2751
  %270 = load i16, ptr addrspace(271) %269, align 4, !dbg !2751
  %271 = sext i16 %270 to i32, !dbg !2751
  %272 = sub nsw i32 %268, %271, !dbg !2752
  %273 = sitofp i32 %272 to float, !dbg !2753
  %274 = call float @llvm.copysign.f32(float 0.000000e+00, float %273), !dbg !2754
  store float %274, ptr %252, align 4, !dbg !2755, !DIAssignID !2756
    #dbg_assign(float %274, !2466, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2756, ptr %252, !DIExpression(), !2487)
  %275 = fptosi float %265 to i32, !dbg !2757
  call void @HudSprite_Move(ptr noundef %243, i32 noundef %275, i32 noundef 0) #5, !dbg !2758
  call void @HudSprite_SetColor(ptr noundef %243, i32 noundef 192, i32 noundef 112, i32 noundef 96, i32 noundef 128) #5, !dbg !2759
  %276 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2760
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 16, !dbg !2761
  %278 = load i32, ptr addrspace(271) %277, align 4, !dbg !2762
  %279 = add nsw i32 %278, 1, !dbg !2763
  store i32 %279, ptr addrspace(271) %277, align 4, !dbg !2764
  %280 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2765
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 16, !dbg !2767
  %282 = load i32, ptr addrspace(271) %281, align 4, !dbg !2767
  %283 = icmp sgt i32 %282, 2, !dbg !2768
  br i1 %283, label %284, label %362, !dbg !2769

284:                                              ; preds = %241
  store i32 0, ptr addrspace(271) %281, align 4, !dbg !2770
  br label %362, !dbg !2772

285:                                              ; preds = %237
  %286 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !2773
  %287 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2775
  call void @HudSprite_Show(ptr noundef %287, i32 noundef 1) #5, !dbg !2776
  %288 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2777
  %289 = load ptr addrspace(271), ptr addrspace(271) %288, align 4, !dbg !2778
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !2777
  call void @HudSprite_InitTex(ptr noundef %287, ptr noundef %290, i32 noundef 7, i32 noundef 0) #5, !dbg !2779
  call void @HudSprite_SetRect(ptr noundef %287, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !2780
  %291 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2781
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 16, !dbg !2782
  %293 = load i32, ptr addrspace(271) %292, align 4, !dbg !2782
  %294 = mul nsw i32 %293, 42, !dbg !2783
  %295 = add nsw i32 %294, 42, !dbg !2784
  call void @HudSprite_SetUv(ptr noundef %287, i32 noundef 0, i32 noundef 512, i32 noundef %294, i32 noundef %295) #5, !dbg !2785
  call void @HudSprite_Center(ptr noundef %287) #5, !dbg !2786
  %296 = call i32 @Rand_IntRange(i32 noundef -16, i32 noundef 16) #5, !dbg !2787
  store i32 %296, ptr %1, align 4, !dbg !2788, !DIAssignID !2789
    #dbg_assign(i32 %296, !2466, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2789, ptr %1, !DIExpression(), !2487)
  %297 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2790
  store i32 0, ptr %297, align 4, !dbg !2791, !DIAssignID !2792
    #dbg_assign(i32 0, !2466, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2792, ptr %297, !DIExpression(), !2487)
  call void @HudSprite_Move(ptr noundef %287, i32 noundef %296, i32 noundef 0) #5, !dbg !2793
  call void @HudSprite_SetColor(ptr noundef %287, i32 noundef 192, i32 noundef 112, i32 noundef 96, i32 noundef 128) #5, !dbg !2794
  %298 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2795
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 16, !dbg !2796
  %300 = load i32, ptr addrspace(271) %299, align 4, !dbg !2797
  %301 = add nsw i32 %300, 1, !dbg !2798
  store i32 %301, ptr addrspace(271) %299, align 4, !dbg !2799
  %302 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2800
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 16, !dbg !2802
  %304 = load i32, ptr addrspace(271) %303, align 4, !dbg !2802
  %305 = icmp sgt i32 %304, 2, !dbg !2803
  br i1 %305, label %306, label %362, !dbg !2804

306:                                              ; preds = %285
  store i32 0, ptr addrspace(271) %303, align 4, !dbg !2805
  br label %362, !dbg !2807

307:                                              ; preds = %237
  %308 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #5, !dbg !2808
  %309 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2809
  call void @HudSprite_Show(ptr noundef %309, i32 noundef 1) #5, !dbg !2810
  %310 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2811
  %311 = load ptr addrspace(271), ptr addrspace(271) %310, align 4, !dbg !2812
  %312 = addrspacecast ptr addrspace(271) %311 to ptr, !dbg !2811
  call void @HudSprite_InitTex(ptr noundef %309, ptr noundef %312, i32 noundef 7, i32 noundef 0) #5, !dbg !2813
  call void @HudSprite_SetRect(ptr noundef %309, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 42) #5, !dbg !2814
  %313 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2815
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 16, !dbg !2816
  %315 = load i32, ptr addrspace(271) %314, align 4, !dbg !2816
  %316 = mul nsw i32 %315, 42, !dbg !2817
  %317 = add nsw i32 %316, 42, !dbg !2818
  call void @HudSprite_SetUv(ptr noundef %309, i32 noundef 0, i32 noundef 512, i32 noundef %316, i32 noundef %317) #5, !dbg !2819
  call void @HudSprite_Center(ptr noundef %309) #5, !dbg !2820
  %318 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2821
    #dbg_assign(float 0.000000e+00, !2466, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2822, ptr %318, !DIExpression(), !2487)
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !2823
  %320 = load float, ptr addrspace(271) %319, align 4, !dbg !2823
  %321 = fsub float 1.000000e+00, %320, !dbg !2824
    #dbg_assign(float %321, !2466, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2825, ptr %1, !DIExpression(), !2487)
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 380, !dbg !2826
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 382, !dbg !2827
  %324 = load i16, ptr addrspace(271) %323, align 2, !dbg !2827
  %325 = sext i16 %324 to i32, !dbg !2827
  %326 = load i16, ptr addrspace(271) %322, align 4, !dbg !2828
  %327 = sext i16 %326 to i32, !dbg !2828
  %328 = sub nsw i32 %325, %327, !dbg !2829
  %329 = sitofp i32 %328 to float, !dbg !2830
  %330 = fmul float %321, %329, !dbg !2831
  store float %330, ptr %1, align 4, !dbg !2832, !DIAssignID !2833
    #dbg_assign(float %330, !2466, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2833, ptr %1, !DIExpression(), !2487)
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 386, !dbg !2834
  %332 = load i16, ptr addrspace(271) %331, align 2, !dbg !2834
  %333 = sext i16 %332 to i32, !dbg !2834
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 384, !dbg !2835
  %335 = load i16, ptr addrspace(271) %334, align 4, !dbg !2835
  %336 = sext i16 %335 to i32, !dbg !2835
  %337 = sub nsw i32 %333, %336, !dbg !2836
  %338 = sitofp i32 %337 to float, !dbg !2837
  %339 = call float @llvm.copysign.f32(float 0.000000e+00, float %338), !dbg !2838
  store float %339, ptr %318, align 4, !dbg !2839, !DIAssignID !2840
    #dbg_assign(float %339, !2466, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2840, ptr %318, !DIExpression(), !2487)
  %340 = fptosi float %330 to i32, !dbg !2841
  call void @HudSprite_Move(ptr noundef %309, i32 noundef %340, i32 noundef 0) #5, !dbg !2842
  %341 = load float, ptr addrspace(271) %319, align 4, !dbg !2843
    #dbg_value(float %341, !2480, !DIExpression(), !2844)
  %342 = fmul float %341, 1.920000e+02, !dbg !2845
  %343 = fptoui float %342 to i8, !dbg !2846
  %344 = zext i8 %343 to i32, !dbg !2846
  %345 = fmul float %341, 1.120000e+02, !dbg !2847
  %346 = fptoui float %345 to i8, !dbg !2848
  %347 = zext i8 %346 to i32, !dbg !2848
  %348 = fmul float %341, 9.600000e+01, !dbg !2849
  %349 = fptoui float %348 to i8, !dbg !2850
  %350 = zext i8 %349 to i32, !dbg !2850
  call void @HudSprite_SetColor(ptr noundef %309, i32 noundef %344, i32 noundef %347, i32 noundef %350, i32 noundef 128) #5, !dbg !2851
  %351 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2852
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 16, !dbg !2853
  %353 = load i32, ptr addrspace(271) %352, align 4, !dbg !2854
  %354 = add nsw i32 %353, 1, !dbg !2855
  store i32 %354, ptr addrspace(271) %352, align 4, !dbg !2856
  %355 = load ptr addrspace(271), ptr @gHudNotice, align 4, !dbg !2857
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 16, !dbg !2859
  %357 = load i32, ptr addrspace(271) %356, align 4, !dbg !2859
  %358 = icmp sgt i32 %357, 2, !dbg !2860
  br i1 %358, label %359, label %362, !dbg !2861

359:                                              ; preds = %307
  store i32 0, ptr addrspace(271) %356, align 4, !dbg !2862
  br label %362, !dbg !2864

360:                                              ; preds = %237
  %361 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2865
  tail call void @HudSprite_Show(ptr noundef %361, i32 noundef 0) #5, !dbg !2867
  br label %362

362:                                              ; preds = %219, %284, %241, %360, %359, %307, %285, %306
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !2719
  ret void, !dbg !2868
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.copysign.f32(float, float) #3

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!21, !22, !23, !24, !25, !26, !27}
!llvm.ident = !{!28}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 179, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/hud_d_b.c", directory: "/tmp/bt3")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 22)
!7 = distinct !DICompileUnit(language: DW_LANG_C89, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !9, globals: !20, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/tmp/bt3/src/battle/hud_d_b.c", directory: "/tmp/bt3")
!9 = !{!10, !13, !15, !17}
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!12 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !14)
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !16)
!16 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !19)
!19 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!20 = !{!0}
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 2}
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"uwtable", i32 2}
!26 = !{i32 1, !"MaxTLSAlign", i32 65536}
!27 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!28 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!29 = distinct !DISubprogram(name: "HudNotice_GsBeginAdd", scope: !2, file: !2, line: 57, type: !30, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !32, keyInstructions: true)
!30 = !DISubroutineType(types: !31)
!31 = !{null}
!32 = !{!33}
!33 = !DILocalVariable(name: "pkt", scope: !29, file: !2, line: 58, type: !34)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 640, elements: !37)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !36)
!36 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!37 = !{!38}
!38 = !DISubrange(count: 20)
!39 = distinct !DIAssignID()
!40 = !DILocation(line: 0, scope: !29)
!41 = !DILocation(line: 58, column: 5, scope: !29)
!42 = !DILocation(line: 58, column: 19, scope: !29, atomGroup: 1, atomRank: 1)
!43 = distinct !DIAssignID()
!44 = !DILocation(line: 58, column: 19, scope: !29)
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
!56 = !DILocation(line: 62, column: 17, scope: !29)
!57 = !DILocation(line: 62, column: 23, scope: !29)
!58 = !DILocation(line: 62, column: 10, scope: !29)
!59 = !DILocation(line: 62, column: 10, scope: !29, atomGroup: 1, atomRank: 3)
!60 = distinct !DIAssignID()
!61 = distinct !DIAssignID()
!62 = distinct !DIAssignID()
!63 = distinct !DIAssignID()
!64 = distinct !DIAssignID()
!65 = distinct !DIAssignID()
!66 = distinct !DIAssignID()
!67 = distinct !DIAssignID()
!68 = !DILocation(line: 66, column: 5, scope: !29)
!69 = !DILocation(line: 67, column: 1, scope: !29)
!70 = !DILocation(line: 67, column: 1, scope: !29, atomGroup: 2, atomRank: 1)
!71 = !DISubprogram(name: "Dma_AddData", scope: !72, file: !72, line: 120, type: !73, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!72 = !DIFile(filename: "include/sys/dma.h", directory: "/tmp/bt3")
!73 = !DISubroutineType(types: !74)
!74 = !{null, !75, !13}
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!76 = distinct !DISubprogram(name: "HudNotice_GsEndAdd", scope: !2, file: !2, line: 70, type: !30, scopeLine: 70, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !77, keyInstructions: true)
!77 = !{!78}
!78 = !DILocalVariable(name: "pkt", scope: !76, file: !2, line: 71, type: !34)
!79 = distinct !DIAssignID()
!80 = !DILocation(line: 0, scope: !76)
!81 = !DILocation(line: 71, column: 5, scope: !76)
!82 = !DILocation(line: 71, column: 19, scope: !76, atomGroup: 1, atomRank: 1)
!83 = distinct !DIAssignID()
!84 = !DILocation(line: 71, column: 19, scope: !76)
!85 = distinct !DIAssignID()
!86 = distinct !DIAssignID()
!87 = distinct !DIAssignID()
!88 = distinct !DIAssignID()
!89 = distinct !DIAssignID()
!90 = distinct !DIAssignID()
!91 = distinct !DIAssignID()
!92 = distinct !DIAssignID()
!93 = distinct !DIAssignID()
!94 = distinct !DIAssignID()
!95 = distinct !DIAssignID()
!96 = !DILocation(line: 75, column: 17, scope: !76)
!97 = !DILocation(line: 75, column: 23, scope: !76)
!98 = !DILocation(line: 75, column: 10, scope: !76)
!99 = !DILocation(line: 75, column: 10, scope: !76, atomGroup: 1, atomRank: 3)
!100 = distinct !DIAssignID()
!101 = distinct !DIAssignID()
!102 = distinct !DIAssignID()
!103 = distinct !DIAssignID()
!104 = distinct !DIAssignID()
!105 = distinct !DIAssignID()
!106 = distinct !DIAssignID()
!107 = distinct !DIAssignID()
!108 = !DILocation(line: 79, column: 5, scope: !76)
!109 = !DILocation(line: 80, column: 1, scope: !76)
!110 = !DILocation(line: 80, column: 1, scope: !76, atomGroup: 2, atomRank: 1)
!111 = distinct !DISubprogram(name: "HudNotice_GsBeginAddAlpha", scope: !2, file: !2, line: 83, type: !30, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !112, keyInstructions: true)
!112 = !{!113}
!113 = !DILocalVariable(name: "pkt", scope: !111, file: !2, line: 84, type: !114)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 768, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 24)
!117 = distinct !DIAssignID()
!118 = !DILocation(line: 0, scope: !111)
!119 = !DILocation(line: 84, column: 5, scope: !111)
!120 = !DILocation(line: 84, column: 19, scope: !111, atomGroup: 1, atomRank: 1)
!121 = distinct !DIAssignID()
!122 = !DILocation(line: 84, column: 19, scope: !111)
!123 = distinct !DIAssignID()
!124 = distinct !DIAssignID()
!125 = distinct !DIAssignID()
!126 = distinct !DIAssignID()
!127 = distinct !DIAssignID()
!128 = distinct !DIAssignID()
!129 = distinct !DIAssignID()
!130 = distinct !DIAssignID()
!131 = distinct !DIAssignID()
!132 = distinct !DIAssignID()
!133 = distinct !DIAssignID()
!134 = !DILocation(line: 88, column: 17, scope: !111)
!135 = !DILocation(line: 88, column: 23, scope: !111)
!136 = !DILocation(line: 88, column: 10, scope: !111)
!137 = !DILocation(line: 88, column: 10, scope: !111, atomGroup: 1, atomRank: 3)
!138 = distinct !DIAssignID()
!139 = distinct !DIAssignID()
!140 = distinct !DIAssignID()
!141 = distinct !DIAssignID()
!142 = distinct !DIAssignID()
!143 = distinct !DIAssignID()
!144 = distinct !DIAssignID()
!145 = distinct !DIAssignID()
!146 = distinct !DIAssignID()
!147 = distinct !DIAssignID()
!148 = distinct !DIAssignID()
!149 = distinct !DIAssignID()
!150 = !DILocation(line: 93, column: 5, scope: !111)
!151 = !DILocation(line: 94, column: 1, scope: !111)
!152 = !DILocation(line: 94, column: 1, scope: !111, atomGroup: 2, atomRank: 1)
!153 = distinct !DISubprogram(name: "HudNotice_GsEndAddAlpha", scope: !2, file: !2, line: 97, type: !30, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !154, keyInstructions: true)
!154 = !{!155}
!155 = !DILocalVariable(name: "pkt", scope: !153, file: !2, line: 98, type: !114)
!156 = distinct !DIAssignID()
!157 = !DILocation(line: 0, scope: !153)
!158 = !DILocation(line: 98, column: 5, scope: !153)
!159 = !DILocation(line: 98, column: 19, scope: !153, atomGroup: 1, atomRank: 1)
!160 = distinct !DIAssignID()
!161 = !DILocation(line: 98, column: 19, scope: !153)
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
!173 = !DILocation(line: 102, column: 17, scope: !153)
!174 = !DILocation(line: 102, column: 23, scope: !153)
!175 = !DILocation(line: 102, column: 10, scope: !153)
!176 = !DILocation(line: 102, column: 10, scope: !153, atomGroup: 1, atomRank: 3)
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
!188 = distinct !DIAssignID()
!189 = !DILocation(line: 107, column: 5, scope: !153)
!190 = !DILocation(line: 108, column: 1, scope: !153)
!191 = !DILocation(line: 108, column: 1, scope: !153, atomGroup: 2, atomRank: 1)
!192 = distinct !DISubprogram(name: "HudNotice_GsBeginMask", scope: !2, file: !2, line: 112, type: !30, scopeLine: 112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !193, keyInstructions: true)
!193 = !{!194}
!194 = !DILocalVariable(name: "pkt", scope: !192, file: !2, line: 113, type: !114)
!195 = distinct !DIAssignID()
!196 = !DILocation(line: 0, scope: !192)
!197 = !DILocation(line: 113, column: 5, scope: !192)
!198 = !DILocation(line: 113, column: 19, scope: !192, atomGroup: 1, atomRank: 1)
!199 = distinct !DIAssignID()
!200 = !DILocation(line: 113, column: 19, scope: !192)
!201 = distinct !DIAssignID()
!202 = distinct !DIAssignID()
!203 = distinct !DIAssignID()
!204 = distinct !DIAssignID()
!205 = distinct !DIAssignID()
!206 = distinct !DIAssignID()
!207 = distinct !DIAssignID()
!208 = distinct !DIAssignID()
!209 = distinct !DIAssignID()
!210 = distinct !DIAssignID()
!211 = distinct !DIAssignID()
!212 = !DILocation(line: 117, column: 17, scope: !192)
!213 = !DILocation(line: 117, column: 23, scope: !192)
!214 = !DILocation(line: 117, column: 10, scope: !192)
!215 = !DILocation(line: 117, column: 10, scope: !192, atomGroup: 1, atomRank: 3)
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
!228 = !DILocation(line: 122, column: 5, scope: !192)
!229 = !DILocation(line: 123, column: 1, scope: !192)
!230 = !DILocation(line: 123, column: 1, scope: !192, atomGroup: 2, atomRank: 1)
!231 = distinct !DISubprogram(name: "HudNotice_GsEndMask", scope: !2, file: !2, line: 126, type: !30, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !232, keyInstructions: true)
!232 = !{!233}
!233 = !DILocalVariable(name: "pkt", scope: !231, file: !2, line: 127, type: !114)
!234 = distinct !DIAssignID()
!235 = !DILocation(line: 0, scope: !231)
!236 = !DILocation(line: 127, column: 5, scope: !231)
!237 = !DILocation(line: 127, column: 19, scope: !231, atomGroup: 1, atomRank: 1)
!238 = distinct !DIAssignID()
!239 = !DILocation(line: 127, column: 19, scope: !231)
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
!251 = !DILocation(line: 131, column: 17, scope: !231)
!252 = !DILocation(line: 131, column: 23, scope: !231)
!253 = !DILocation(line: 131, column: 10, scope: !231)
!254 = !DILocation(line: 131, column: 10, scope: !231, atomGroup: 1, atomRank: 3)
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
!267 = !DILocation(line: 136, column: 5, scope: !231)
!268 = !DILocation(line: 137, column: 1, scope: !231)
!269 = !DILocation(line: 137, column: 1, scope: !231, atomGroup: 2, atomRank: 1)
!270 = distinct !DISubprogram(name: "HudNotice_DrawNode", scope: !2, file: !2, line: 140, type: !271, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !316, keyInstructions: true)
!271 = !DISubroutineType(types: !272)
!272 = !{null, !273}
!273 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !274, size: 64)
!274 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudDNode", file: !275, line: 39, baseType: !276)
!275 = !DIFile(filename: "include/battle/hud_d.h", directory: "/tmp/bt3")
!276 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudDNode", file: !275, line: 24, size: 448, elements: !277)
!277 = !{!278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !307, !308, !311, !315}
!278 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !276, file: !275, line: 25, baseType: !35, size: 32)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !276, file: !275, line: 26, baseType: !18, size: 32, offset: 32)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !276, file: !275, line: 27, baseType: !18, size: 32, offset: 64)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !276, file: !275, line: 28, baseType: !18, size: 32, offset: 96)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !276, file: !275, line: 29, baseType: !13, size: 32, offset: 128)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !276, file: !275, line: 30, baseType: !13, size: 32, offset: 160)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !276, file: !275, line: 31, baseType: !13, size: 32, offset: 192)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !276, file: !275, line: 32, baseType: !13, size: 32, offset: 224)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "sprCount", scope: !276, file: !275, line: 33, baseType: !35, size: 32, offset: 256)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "sprList", scope: !276, file: !275, line: 34, baseType: !288, size: 32, offset: 288)
!288 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !289, size: 32)
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 32)
!290 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudDSprite", file: !275, line: 21, baseType: !291)
!291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudDSprite", file: !275, line: 14, size: 224, elements: !292)
!292 = !{!293, !294, !297, !298, !302, !303, !304, !305, !306}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !291, file: !275, line: 15, baseType: !35, size: 32)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !291, file: !275, line: 16, baseType: !295, size: 16, offset: 32)
!295 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !11, line: 15, baseType: !296)
!296 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !291, file: !275, line: 17, baseType: !295, size: 16, offset: 48)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !291, file: !275, line: 18, baseType: !299, size: 64, offset: 64)
!299 = !DICompositeType(tag: DW_TAG_array_type, baseType: !295, size: 64, elements: !300)
!300 = !{!301}
!301 = !DISubrange(count: 4)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !291, file: !275, line: 19, baseType: !299, size: 64, offset: 128)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !291, file: !275, line: 20, baseType: !15, size: 8, offset: 192)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !291, file: !275, line: 20, baseType: !15, size: 8, offset: 200)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !291, file: !275, line: 20, baseType: !15, size: 8, offset: 208)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !291, file: !275, line: 20, baseType: !15, size: 8, offset: 216)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !276, file: !275, line: 35, baseType: !35, size: 32, offset: 320)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "childList", scope: !276, file: !275, line: 36, baseType: !309, size: 32, offset: 352)
!309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !310, size: 32)
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 32)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !276, file: !275, line: 37, baseType: !312, size: 32, offset: 384)
!312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !313, size: 32)
!313 = !DISubroutineType(types: !314)
!314 = !{null, null}
!315 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !276, file: !275, line: 38, baseType: !312, size: 32, offset: 416)
!316 = !{!317, !318}
!317 = !DILocalVariable(name: "node", arg: 1, scope: !270, file: !2, line: 140, type: !273)
!318 = !DILocalVariable(name: "i", scope: !270, file: !2, line: 141, type: !35)
!319 = !DILocation(line: 0, scope: !270)
!320 = !DILocation(line: 143, column: 27, scope: !321)
!321 = distinct !DILexicalBlock(scope: !270, file: !2, line: 143, column: 5)
!322 = !DILocation(line: 143, column: 19, scope: !321, atomGroup: 101, atomRank: 1)
!323 = !DILocation(line: 143, column: 5, scope: !270, atomGroup: 102, atomRank: 1)
!324 = !DILocation(line: 144, column: 30, scope: !325)
!325 = distinct !DILexicalBlock(scope: !321, file: !2, line: 143, column: 42)
!326 = !DILocation(line: 144, column: 24, scope: !325)
!327 = !DILocation(line: 144, column: 42, scope: !325)
!328 = !DILocation(line: 144, column: 54, scope: !325)
!329 = !DILocation(line: 144, column: 9, scope: !325)
!330 = !DILocation(line: 143, column: 38, scope: !321, atomGroup: 4, atomRank: 2)
!331 = !DILocation(line: 143, column: 19, scope: !321, atomGroup: 2, atomRank: 1)
!332 = !DILocation(line: 143, column: 5, scope: !270, atomGroup: 3, atomRank: 1)
!333 = distinct !{!333, !334, !335}
!334 = !DILocation(line: 143, column: 5, scope: !270)
!335 = !DILocation(line: 145, column: 5, scope: !270)
!336 = !DILocation(line: 146, column: 1, scope: !270, atomGroup: 6, atomRank: 1)
!337 = !DISubprogram(name: "HudSprite_Draw", scope: !275, file: !275, line: 63, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DISubroutineType(types: !339)
!339 = !{null, !340, !75, !13}
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 64)
!341 = distinct !DISubprogram(name: "HudNotice_DrawSpin", scope: !2, file: !2, line: 150, type: !30, scopeLine: 150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !342, keyInstructions: true)
!342 = !{!343, !344}
!343 = !DILocalVariable(name: "i", scope: !341, file: !2, line: 151, type: !13)
!344 = !DILocalVariable(name: "spr", scope: !345, file: !2, line: 155, type: !289)
!345 = distinct !DILexicalBlock(scope: !346, file: !2, line: 154, column: 30)
!346 = distinct !DILexicalBlock(scope: !341, file: !2, line: 154, column: 5)
!347 = !DILocation(line: 153, column: 5, scope: !341)
!348 = !DILocation(line: 0, scope: !341)
!349 = !DILocation(line: 155, column: 44, scope: !345)
!350 = !DILocation(line: 0, scope: !345)
!351 = !DILocation(line: 155, column: 56, scope: !345)
!352 = !DILocation(line: 160, column: 28, scope: !353)
!353 = distinct !DILexicalBlock(scope: !354, file: !2, line: 159, column: 16)
!354 = distinct !DILexicalBlock(scope: !345, file: !2, line: 157, column: 13)
!355 = !DILocation(line: 160, column: 45, scope: !353)
!356 = !DILocation(line: 160, column: 33, scope: !353)
!357 = !DILocation(line: 160, column: 13, scope: !353)
!358 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 390, atomRank: 2)
!359 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 394, atomRank: 2)
!360 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 398, atomRank: 2)
!361 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 402, atomRank: 2)
!362 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 406, atomRank: 2)
!363 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 410, atomRank: 2)
!364 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 414, atomRank: 2)
!365 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 418, atomRank: 2)
!366 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 422, atomRank: 2)
!367 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 426, atomRank: 2)
!368 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 430, atomRank: 2)
!369 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 434, atomRank: 2)
!370 = !DILocation(line: 155, column: 44, scope: !345, atomGroup: 105, atomRank: 2)
!371 = !DILocation(line: 158, column: 28, scope: !372)
!372 = distinct !DILexicalBlock(scope: !354, file: !2, line: 157, column: 22)
!373 = !DILocation(line: 158, column: 45, scope: !372)
!374 = !DILocation(line: 158, column: 33, scope: !372)
!375 = !DILocation(line: 158, column: 13, scope: !372)
!376 = !DILocation(line: 163, column: 5, scope: !341)
!377 = !DILocation(line: 164, column: 1, scope: !341, atomGroup: 8, atomRank: 1)
!378 = !DISubprogram(name: "HudGfx_CallBegin", scope: !2, file: !2, line: 35, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !381}
!381 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!382 = !DISubprogram(name: "HudGfx_CallEnd", scope: !2, file: !2, line: 36, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!383 = distinct !DISubprogram(name: "HudNotice_DrawReady", scope: !2, file: !2, line: 173, type: !30, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !384, keyInstructions: true)
!384 = !{!385, !389, !391, !392, !396, !398}
!385 = !DILocalVariable(name: "m", scope: !383, file: !2, line: 174, type: !386)
!386 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudDMtx", file: !2, line: 20, baseType: !387)
!387 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 512, elements: !388)
!388 = !{!301, !301}
!389 = !DILocalVariable(name: "node", scope: !383, file: !2, line: 175, type: !390)
!390 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !274, size: 32)
!391 = !DILocalVariable(name: "i", scope: !383, file: !2, line: 176, type: !13)
!392 = !DILocalVariable(name: "state", scope: !393, file: !2, line: 180, type: !395)
!393 = distinct !DILexicalBlock(scope: !394, file: !2, line: 179, column: 42)
!394 = distinct !DILexicalBlock(scope: !383, file: !2, line: 179, column: 9)
!395 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!396 = !DILocalVariable(name: "ramp", scope: !393, file: !2, line: 181, type: !397)
!397 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!398 = !DILocalVariable(name: "alpha", scope: !393, file: !2, line: 182, type: !395)
!399 = distinct !DIAssignID()
!400 = !DILocation(line: 0, scope: !383)
!401 = !DILocation(line: 174, column: 5, scope: !383)
!402 = !DILocation(line: 179, column: 9, scope: !394)
!403 = !DILocation(line: 179, column: 9, scope: !394, atomGroup: 1, atomRank: 2)
!404 = !DILocation(line: 179, column: 9, scope: !394, atomGroup: 1, atomRank: 1)
!405 = !DILocation(line: 180, column: 25, scope: !393)
!406 = !DILocation(line: 180, column: 37, scope: !393)
!407 = !DILocation(line: 180, column: 37, scope: !393, atomGroup: 2, atomRank: 2)
!408 = !DILocation(line: 0, scope: !393)
!409 = !DILocation(line: 181, column: 42, scope: !393)
!410 = !DILocation(line: 181, column: 42, scope: !393, atomGroup: 3, atomRank: 2)
!411 = !DILocation(line: 182, column: 30, scope: !393, atomGroup: 5, atomRank: 2)
!412 = !DILocation(line: 182, column: 25, scope: !393, atomGroup: 5, atomRank: 1)
!413 = !DILocation(line: 182, column: 43, scope: !393)
!414 = !DILocation(line: 182, column: 33, scope: !393)
!415 = !DILocation(line: 182, column: 25, scope: !393)
!416 = !DILocation(line: 182, column: 59, scope: !393, atomGroup: 6, atomRank: 1)
!417 = !DILocation(line: 183, column: 39, scope: !393)
!418 = !DILocation(line: 183, column: 29, scope: !393)
!419 = !DILocation(line: 183, column: 28, scope: !393)
!420 = !DILocation(line: 182, column: 59, scope: !393)
!421 = !DILocation(line: 184, column: 37, scope: !393)
!422 = !DILocation(line: 184, column: 44, scope: !393)
!423 = !DILocation(line: 184, column: 25, scope: !393)
!424 = !DILocation(line: 184, column: 45, scope: !393)
!425 = !DILocation(line: 183, column: 68, scope: !393)
!426 = !DILocation(line: 185, column: 9, scope: !393)
!427 = !DILocation(line: 182, column: 25, scope: !393, atomGroup: 4, atomRank: 2)
!428 = !DILocation(line: 189, column: 5, scope: !383)
!429 = !DILocation(line: 190, column: 5, scope: !383)
!430 = !DILocation(line: 191, column: 5, scope: !383)
!431 = !DILocation(line: 192, column: 13, scope: !383)
!432 = !DILocation(line: 192, column: 25, scope: !383)
!433 = !DILocation(line: 193, column: 5, scope: !383)
!434 = !DILocation(line: 194, column: 29, scope: !383)
!435 = !DILocation(line: 194, column: 5, scope: !383)
!436 = !DILocation(line: 195, column: 5, scope: !383)
!437 = !DILocation(line: 196, column: 21, scope: !383)
!438 = !DILocation(line: 196, column: 33, scope: !383)
!439 = !DILocation(line: 196, column: 20, scope: !383)
!440 = !DILocation(line: 196, column: 54, scope: !383)
!441 = !DILocation(line: 196, column: 42, scope: !383)
!442 = !DILocation(line: 196, column: 5, scope: !383)
!443 = !DILocation(line: 197, column: 5, scope: !383)
!444 = !DILocation(line: 198, column: 21, scope: !383)
!445 = !DILocation(line: 198, column: 33, scope: !383)
!446 = !DILocation(line: 198, column: 20, scope: !383)
!447 = !DILocation(line: 198, column: 53, scope: !383)
!448 = !DILocation(line: 198, column: 41, scope: !383)
!449 = !DILocation(line: 198, column: 5, scope: !383)
!450 = !DILocation(line: 199, column: 5, scope: !383)
!451 = !DILocation(line: 201, column: 25, scope: !452)
!452 = distinct !DILexicalBlock(scope: !453, file: !2, line: 200, column: 30)
!453 = distinct !DILexicalBlock(scope: !383, file: !2, line: 200, column: 5)
!454 = !DILocation(line: 201, column: 37, scope: !452)
!455 = !DILocation(line: 201, column: 24, scope: !452)
!456 = !DILocation(line: 201, column: 61, scope: !452)
!457 = !DILocation(line: 201, column: 49, scope: !452)
!458 = !DILocation(line: 201, column: 9, scope: !452)
!459 = !DILocation(line: 203, column: 1, scope: !383)
!460 = !DILocation(line: 203, column: 1, scope: !383, atomGroup: 16, atomRank: 1)
!461 = !DISubprogram(name: "getenv", scope: !2, file: !2, line: 169, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!462 = !DISubroutineType(types: !463)
!463 = !{!464, !465}
!464 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !466, size: 64)
!466 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!467 = !DISubprogram(name: "Port_EsenciaRoundCue", scope: !2, file: !2, line: 170, type: !468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!468 = !DISubroutineType(types: !469)
!469 = !{null, !13, !13}
!470 = !DISubprogram(name: "HudGfx_ClearAlpha", scope: !2, file: !2, line: 46, type: !30, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!471 = !DISubprogram(name: "Vu0Cur_Push", scope: !2, file: !2, line: 51, type: !30, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!472 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !2, file: !2, line: 49, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!473 = !DISubroutineType(types: !474)
!474 = !{null, !475}
!475 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !476, size: 64)
!476 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 128, elements: !300)
!477 = !DISubprogram(name: "Mtx_RotateZ", scope: !2, file: !2, line: 50, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!478 = !DISubroutineType(types: !479)
!479 = !{null, !475, !475, !18}
!480 = !DISubprogram(name: "Vu0Cur_MulMtx", scope: !2, file: !2, line: 53, type: !473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!481 = !DISubprogram(name: "Vu0Cur_Pop", scope: !2, file: !2, line: 52, type: !30, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!482 = distinct !DISubprogram(name: "HudNotice_UpdateReady", scope: !2, file: !2, line: 208, type: !30, scopeLine: 208, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !483, keyInstructions: true)
!483 = !{!484, !485, !486, !487, !488, !493, !494, !495, !496, !497}
!484 = !DILocalVariable(name: "word", scope: !482, file: !2, line: 209, type: !289)
!485 = !DILocalVariable(name: "band", scope: !482, file: !2, line: 210, type: !289)
!486 = !DILocalVariable(name: "node", scope: !482, file: !2, line: 211, type: !390)
!487 = !DILocalVariable(name: "part", scope: !482, file: !2, line: 212, type: !289)
!488 = !DILocalVariable(name: "ofs", scope: !482, file: !2, line: 213, type: !489)
!489 = !DICompositeType(tag: DW_TAG_array_type, baseType: !295, size: 384, elements: !490)
!490 = !{!491, !492}
!491 = !DISubrange(count: 12)
!492 = !DISubrange(count: 2)
!493 = !DILocalVariable(name: "done", scope: !482, file: !2, line: 217, type: !13)
!494 = !DILocalVariable(name: "i", scope: !482, file: !2, line: 218, type: !13)
!495 = !DILocalVariable(name: "t", scope: !482, file: !2, line: 219, type: !18)
!496 = !DILocalVariable(name: "v", scope: !482, file: !2, line: 220, type: !18)
!497 = !DILocalVariable(name: "a", scope: !498, file: !2, line: 281, type: !18)
!498 = distinct !DILexicalBlock(scope: !499, file: !2, line: 280, column: 34)
!499 = distinct !DILexicalBlock(scope: !500, file: !2, line: 280, column: 9)
!500 = distinct !DILexicalBlock(scope: !482, file: !2, line: 222, column: 32)
!501 = !DILocation(line: 209, column: 41, scope: !482)
!502 = !DILocation(line: 209, column: 53, scope: !482)
!503 = !DILocation(line: 0, scope: !482)
!504 = !DILocation(line: 210, column: 41, scope: !482, atomGroup: 2, atomRank: 2)
!505 = !DILocation(line: 211, column: 51, scope: !482)
!506 = !DILocation(line: 211, column: 39, scope: !482, atomGroup: 3, atomRank: 2)
!507 = !DILocation(line: 212, column: 41, scope: !482, atomGroup: 4, atomRank: 2)
!508 = !DILocation(line: 222, column: 25, scope: !482)
!509 = !DILocation(line: 222, column: 25, scope: !482, atomGroup: 6, atomRank: 2)
!510 = !DILocation(line: 222, column: 5, scope: !482, atomGroup: 6, atomRank: 1)
!511 = !DILocation(line: 224, column: 24, scope: !500)
!512 = !DILocation(line: 224, column: 9, scope: !500)
!513 = !DILocation(line: 225, column: 33, scope: !500)
!514 = !DILocation(line: 225, column: 45, scope: !500)
!515 = !DILocation(line: 225, column: 9, scope: !500)
!516 = !DILocation(line: 226, column: 9, scope: !500)
!517 = !DILocation(line: 227, column: 24, scope: !500)
!518 = !DILocation(line: 227, column: 9, scope: !500)
!519 = !DILocation(line: 228, column: 9, scope: !500)
!520 = !DILocation(line: 229, column: 9, scope: !500)
!521 = !DILocation(line: 230, column: 24, scope: !500)
!522 = !DILocation(line: 230, column: 9, scope: !500)
!523 = !DILocation(line: 231, column: 21, scope: !500)
!524 = !DILocation(line: 231, column: 33, scope: !500)
!525 = !DILocation(line: 231, column: 20, scope: !500)
!526 = !DILocation(line: 231, column: 9, scope: !500)
!527 = !DILocation(line: 232, column: 9, scope: !500)
!528 = !DILocation(line: 232, column: 21, scope: !500)
!529 = !DILocation(line: 232, column: 26, scope: !500)
!530 = !DILocation(line: 232, column: 26, scope: !500, atomGroup: 7, atomRank: 2)
!531 = !DILocation(line: 232, column: 26, scope: !500, atomGroup: 7, atomRank: 1)
!532 = !DILocation(line: 235, column: 27, scope: !500)
!533 = !DILocation(line: 239, column: 24, scope: !500)
!534 = !DILocation(line: 235, column: 39, scope: !500)
!535 = !DILocation(line: 235, column: 26, scope: !500)
!536 = !DILocation(line: 235, column: 16, scope: !500, atomGroup: 8, atomRank: 2)
!537 = !DILocation(line: 236, column: 13, scope: !500)
!538 = !DILocation(line: 236, column: 31, scope: !500)
!539 = !DILocation(line: 236, column: 31, scope: !500, atomGroup: 9, atomRank: 2)
!540 = !DILocation(line: 237, column: 11, scope: !500, atomGroup: 10, atomRank: 2)
!541 = !DILocation(line: 238, column: 11, scope: !500, atomGroup: 11, atomRank: 2)
!542 = !DILocation(line: 239, column: 9, scope: !500)
!543 = !DILocation(line: 240, column: 36, scope: !500)
!544 = !DILocation(line: 240, column: 9, scope: !500)
!545 = !DILocation(line: 241, column: 9, scope: !500)
!546 = !DILocation(line: 242, column: 13, scope: !547, atomGroup: 12, atomRank: 2)
!547 = distinct !DILexicalBlock(scope: !500, file: !2, line: 242, column: 13)
!548 = !DILocation(line: 242, column: 13, scope: !547, atomGroup: 12, atomRank: 1)
!549 = !DILocation(line: 243, column: 25, scope: !550)
!550 = distinct !DILexicalBlock(scope: !547, file: !2, line: 242, column: 19)
!551 = !DILocation(line: 243, column: 37, scope: !550)
!552 = !DILocation(line: 243, column: 24, scope: !550)
!553 = !DILocation(line: 243, column: 13, scope: !550)
!554 = !DILocation(line: 244, column: 13, scope: !550)
!555 = !DILocation(line: 244, column: 25, scope: !550)
!556 = !DILocation(line: 244, column: 30, scope: !550)
!557 = !DILocation(line: 244, column: 30, scope: !550, atomGroup: 13, atomRank: 2)
!558 = !DILocation(line: 244, column: 30, scope: !550, atomGroup: 13, atomRank: 1)
!559 = !DILocation(line: 245, column: 9, scope: !550)
!560 = !DILocation(line: 248, column: 39, scope: !500)
!561 = !DILocation(line: 248, column: 26, scope: !500)
!562 = !DILocation(line: 248, column: 16, scope: !500, atomGroup: 15, atomRank: 2)
!563 = !DILocation(line: 249, column: 13, scope: !500)
!564 = !DILocation(line: 249, column: 31, scope: !500)
!565 = !DILocation(line: 249, column: 31, scope: !500, atomGroup: 16, atomRank: 2)
!566 = !DILocation(line: 250, column: 11, scope: !500, atomGroup: 17, atomRank: 2)
!567 = !DILocation(line: 251, column: 11, scope: !500, atomGroup: 18, atomRank: 2)
!568 = !DILocation(line: 252, column: 24, scope: !500)
!569 = !DILocation(line: 252, column: 9, scope: !500)
!570 = !DILocation(line: 253, column: 44, scope: !500)
!571 = !DILocation(line: 253, column: 9, scope: !500)
!572 = !DILocation(line: 254, column: 9, scope: !500)
!573 = !DILocation(line: 255, column: 24, scope: !500)
!574 = !DILocation(line: 255, column: 31, scope: !500)
!575 = !DILocation(line: 255, column: 49, scope: !500)
!576 = !DILocation(line: 255, column: 55, scope: !500)
!577 = !DILocation(line: 255, column: 9, scope: !500)
!578 = !DILocation(line: 256, column: 13, scope: !579, atomGroup: 19, atomRank: 2)
!579 = distinct !DILexicalBlock(scope: !500, file: !2, line: 256, column: 13)
!580 = !DILocation(line: 256, column: 13, scope: !579, atomGroup: 19, atomRank: 1)
!581 = !DILocation(line: 257, column: 25, scope: !582)
!582 = distinct !DILexicalBlock(scope: !579, file: !2, line: 256, column: 19)
!583 = !DILocation(line: 257, column: 37, scope: !582)
!584 = !DILocation(line: 257, column: 24, scope: !582)
!585 = !DILocation(line: 257, column: 13, scope: !582)
!586 = !DILocation(line: 258, column: 13, scope: !582)
!587 = !DILocation(line: 258, column: 25, scope: !582)
!588 = !DILocation(line: 258, column: 30, scope: !582)
!589 = !DILocation(line: 258, column: 30, scope: !582, atomGroup: 20, atomRank: 2)
!590 = !DILocation(line: 258, column: 30, scope: !582, atomGroup: 20, atomRank: 1)
!591 = !DILocation(line: 259, column: 9, scope: !582)
!592 = !DILocation(line: 262, column: 36, scope: !593)
!593 = distinct !DILexicalBlock(scope: !500, file: !2, line: 262, column: 13)
!594 = !DILocation(line: 262, column: 23, scope: !593)
!595 = !DILocation(line: 262, column: 13, scope: !593)
!596 = !DILocation(line: 262, column: 13, scope: !593, atomGroup: 22, atomRank: 2)
!597 = !DILocation(line: 262, column: 13, scope: !593, atomGroup: 22, atomRank: 1)
!598 = !DILocation(line: 263, column: 25, scope: !599)
!599 = distinct !DILexicalBlock(scope: !593, file: !2, line: 262, column: 44)
!600 = !DILocation(line: 263, column: 37, scope: !599)
!601 = !DILocation(line: 263, column: 24, scope: !599)
!602 = !DILocation(line: 263, column: 13, scope: !599)
!603 = !DILocation(line: 264, column: 13, scope: !599)
!604 = !DILocation(line: 264, column: 25, scope: !599)
!605 = !DILocation(line: 264, column: 30, scope: !599)
!606 = !DILocation(line: 264, column: 30, scope: !599, atomGroup: 23, atomRank: 2)
!607 = !DILocation(line: 264, column: 30, scope: !599, atomGroup: 23, atomRank: 1)
!608 = !DILocation(line: 265, column: 9, scope: !599)
!609 = !DILocation(line: 268, column: 39, scope: !500)
!610 = !DILocation(line: 268, column: 26, scope: !500)
!611 = !DILocation(line: 268, column: 16, scope: !500, atomGroup: 25, atomRank: 2)
!612 = !DILocation(line: 269, column: 23, scope: !500)
!613 = !DILocation(line: 269, column: 41, scope: !500)
!614 = !DILocation(line: 269, column: 13, scope: !500, atomGroup: 26, atomRank: 2)
!615 = !DILocation(line: 270, column: 24, scope: !500)
!616 = !DILocation(line: 270, column: 9, scope: !500)
!617 = !DILocation(line: 271, column: 33, scope: !500)
!618 = !DILocation(line: 271, column: 45, scope: !500)
!619 = !DILocation(line: 271, column: 9, scope: !500)
!620 = !DILocation(line: 272, column: 9, scope: !500)
!621 = !DILocation(line: 273, column: 46, scope: !500)
!622 = !DILocation(line: 273, column: 51, scope: !500)
!623 = !DILocation(line: 273, column: 67, scope: !500)
!624 = !DILocation(line: 273, column: 9, scope: !500)
!625 = !DILocation(line: 274, column: 59, scope: !500)
!626 = !DILocation(line: 274, column: 52, scope: !500)
!627 = !DILocation(line: 274, column: 9, scope: !500)
!628 = !DILocation(line: 275, column: 24, scope: !500)
!629 = !DILocation(line: 275, column: 9, scope: !500)
!630 = !DILocation(line: 276, column: 9, scope: !500)
!631 = !DILocation(line: 277, column: 9, scope: !500)
!632 = !DILocation(line: 278, column: 9, scope: !500)
!633 = !DILocation(line: 279, column: 9, scope: !500)
!634 = !DILocation(line: 280, column: 9, scope: !500, atomGroup: 137, atomRank: 1)
!635 = !DILocation(line: 284, column: 29, scope: !498)
!636 = !DILocation(line: 284, column: 28, scope: !498)
!637 = !DILocation(line: 284, column: 13, scope: !498)
!638 = !DILocation(line: 285, column: 41, scope: !498)
!639 = !DILocation(line: 285, column: 53, scope: !498)
!640 = !DILocation(line: 285, column: 13, scope: !498)
!641 = !DILocation(line: 286, column: 13, scope: !498)
!642 = !DILocation(line: 287, column: 44, scope: !498)
!643 = !DILocation(line: 287, column: 54, scope: !498)
!644 = !DILocation(line: 287, column: 38, scope: !498)
!645 = !DILocation(line: 287, column: 84, scope: !498)
!646 = !DILocation(line: 287, column: 94, scope: !498)
!647 = !DILocation(line: 287, column: 78, scope: !498)
!648 = !DILocation(line: 287, column: 13, scope: !498)
!649 = !DILocation(line: 288, column: 19, scope: !650, atomGroup: 30, atomRank: 2)
!650 = distinct !DILexicalBlock(scope: !498, file: !2, line: 288, column: 17)
!651 = !DILocation(line: 0, scope: !650)
!652 = !DILocation(line: 288, column: 19, scope: !650, atomGroup: 30, atomRank: 1)
!653 = !DILocation(line: 0, scope: !498)
!654 = !DILocation(line: 293, column: 32, scope: !498, atomGroup: 34, atomRank: 2)
!655 = !DILocation(line: 293, column: 28, scope: !498, atomGroup: 34, atomRank: 1)
!656 = !DILocation(line: 293, column: 17, scope: !498, atomGroup: 33, atomRank: 2)
!657 = !DILocation(line: 294, column: 15, scope: !498, atomGroup: 36, atomRank: 2)
!658 = !DILocation(line: 295, column: 60, scope: !498)
!659 = !DILocation(line: 295, column: 13, scope: !498)
!660 = !DILocation(line: 280, column: 30, scope: !499, atomGroup: 37, atomRank: 2)
!661 = !DILocation(line: 280, column: 23, scope: !499, atomGroup: 28, atomRank: 1)
!662 = !DILocation(line: 280, column: 9, scope: !500, atomGroup: 29, atomRank: 1)
!663 = distinct !{!663, !664, !665}
!664 = !DILocation(line: 280, column: 9, scope: !500)
!665 = !DILocation(line: 296, column: 9, scope: !500)
!666 = !DILocation(line: 297, column: 13, scope: !667, atomGroup: 39, atomRank: 2)
!667 = distinct !DILexicalBlock(scope: !500, file: !2, line: 297, column: 13)
!668 = !DILocation(line: 297, column: 13, scope: !667, atomGroup: 39, atomRank: 1)
!669 = !DILocation(line: 298, column: 13, scope: !670)
!670 = distinct !DILexicalBlock(scope: !667, file: !2, line: 297, column: 19)
!671 = !DILocation(line: 298, column: 25, scope: !670)
!672 = !DILocation(line: 298, column: 30, scope: !670)
!673 = !DILocation(line: 298, column: 30, scope: !670, atomGroup: 40, atomRank: 2)
!674 = !DILocation(line: 298, column: 30, scope: !670, atomGroup: 40, atomRank: 1)
!675 = !DILocation(line: 299, column: 9, scope: !670)
!676 = !DILocation(line: 302, column: 24, scope: !500)
!677 = !DILocation(line: 302, column: 9, scope: !500)
!678 = !DILocation(line: 303, column: 24, scope: !500)
!679 = !DILocation(line: 303, column: 9, scope: !500)
!680 = !DILocation(line: 305, column: 28, scope: !681)
!681 = distinct !DILexicalBlock(scope: !682, file: !2, line: 304, column: 34)
!682 = distinct !DILexicalBlock(scope: !500, file: !2, line: 304, column: 9)
!683 = !DILocation(line: 305, column: 13, scope: !681)
!684 = !DILocation(line: 305, column: 29, scope: !681)
!685 = !DILocation(line: 309, column: 1, scope: !482, atomGroup: 48, atomRank: 1)
!686 = !DISubprogram(name: "HudSprite_Show", scope: !2, file: !2, line: 37, type: !687, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!687 = !DISubroutineType(types: !688)
!688 = !{null, !340, !13}
!689 = !DISubprogram(name: "HudSprite_InitTex", scope: !2, file: !2, line: 45, type: !690, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!690 = !DISubroutineType(types: !691)
!691 = !{null, !340, !75, !13, !13}
!692 = !DISubprogram(name: "HudSprite_Center", scope: !2, file: !2, line: 44, type: !693, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!693 = !DISubroutineType(types: !694)
!694 = !{null, !340}
!695 = !DISubprogram(name: "HudSprite_SetRect", scope: !2, file: !2, line: 38, type: !696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!696 = !DISubroutineType(types: !697)
!697 = !{null, !340, !13, !13, !13, !13}
!698 = !DISubprogram(name: "HudNode_SetRot", scope: !275, file: !275, line: 67, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!699 = !DISubroutineType(types: !700)
!700 = !{null, !273, !18}
!701 = !DISubprogram(name: "Ramp_Start", scope: !702, file: !702, line: 40, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!702 = !DIFile(filename: "include/sys/ramp.h", directory: "/tmp/bt3")
!703 = !DISubroutineType(types: !704)
!704 = !{null, !705, !18, !18, !18}
!705 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !706, size: 64)
!706 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !702, line: 37, baseType: !707)
!707 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !702, line: 30, size: 192, elements: !708)
!708 = !{!709, !710, !711, !712, !713, !714}
!709 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !707, file: !702, line: 31, baseType: !13, size: 32)
!710 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !707, file: !702, line: 32, baseType: !13, size: 32, offset: 32)
!711 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !707, file: !702, line: 33, baseType: !18, size: 32, offset: 64)
!712 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !707, file: !702, line: 34, baseType: !18, size: 32, offset: 96)
!713 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !707, file: !702, line: 35, baseType: !18, size: 32, offset: 128)
!714 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !707, file: !702, line: 36, baseType: !18, size: 32, offset: 160)
!715 = !DISubprogram(name: "Ramp_Step", scope: !702, file: !702, line: 41, type: !716, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!716 = !DISubroutineType(types: !717)
!717 = !{!13, !705}
!718 = !DISubprogram(name: "Port_powf", scope: !2, file: !2, line: 48, type: !719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubroutineType(types: !720)
!720 = !{!19, !18, !18}
!721 = !DISubprogram(name: "HudSprite_Scale", scope: !2, file: !2, line: 43, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DISubroutineType(types: !723)
!723 = !{null, !340, !18, !18}
!724 = !DISubprogram(name: "HudSprite_SetColor", scope: !2, file: !2, line: 40, type: !696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!725 = !DISubprogram(name: "HudSprite_InitPlain", scope: !2, file: !2, line: 41, type: !696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!726 = !DISubprogram(name: "HudSprite_Move", scope: !2, file: !2, line: 42, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!727 = !DISubroutineType(types: !728)
!728 = !{null, !340, !13, !13}
!729 = distinct !DISubprogram(name: "HudNotice_DrawFight", scope: !2, file: !2, line: 313, type: !30, scopeLine: 313, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !730, keyInstructions: true)
!730 = !{!731, !732, !735}
!731 = !DILocalVariable(name: "i", scope: !729, file: !2, line: 314, type: !13)
!732 = !DILocalVariable(name: "state", scope: !733, file: !2, line: 318, type: !395)
!733 = distinct !DILexicalBlock(scope: !734, file: !2, line: 317, column: 42)
!734 = distinct !DILexicalBlock(scope: !729, file: !2, line: 317, column: 9)
!735 = !DILocalVariable(name: "alpha", scope: !733, file: !2, line: 319, type: !395)
!736 = !DILocation(line: 317, column: 9, scope: !734)
!737 = !DILocation(line: 317, column: 9, scope: !734, atomGroup: 1, atomRank: 2)
!738 = !DILocation(line: 317, column: 9, scope: !734, atomGroup: 1, atomRank: 1)
!739 = !DILocation(line: 318, column: 25, scope: !733)
!740 = !DILocation(line: 318, column: 37, scope: !733)
!741 = !DILocation(line: 318, column: 37, scope: !733, atomGroup: 2, atomRank: 2)
!742 = !DILocation(line: 0, scope: !733)
!743 = !DILocation(line: 319, column: 30, scope: !733, atomGroup: 4, atomRank: 2)
!744 = !DILocation(line: 319, column: 25, scope: !733, atomGroup: 4, atomRank: 1)
!745 = !DILocation(line: 319, column: 45, scope: !733)
!746 = !DILocation(line: 319, column: 52, scope: !733)
!747 = !DILocation(line: 319, column: 33, scope: !733)
!748 = !DILocation(line: 319, column: 53, scope: !733)
!749 = !DILocation(line: 319, column: 25, scope: !733)
!750 = !DILocation(line: 320, column: 30, scope: !733, atomGroup: 5, atomRank: 2)
!751 = !DILocation(line: 320, column: 25, scope: !733, atomGroup: 5, atomRank: 1)
!752 = !DILocation(line: 320, column: 42, scope: !733, atomGroup: 6, atomRank: 2)
!753 = !DILocation(line: 320, column: 37, scope: !733, atomGroup: 6, atomRank: 1)
!754 = !DILocation(line: 320, column: 70, scope: !733)
!755 = !DILocation(line: 320, column: 75, scope: !733)
!756 = !DILocation(line: 320, column: 46, scope: !733)
!757 = !DILocation(line: 320, column: 37, scope: !733)
!758 = !DILocation(line: 319, column: 25, scope: !733, atomGroup: 3, atomRank: 2)
!759 = !DILocation(line: 321, column: 9, scope: !733)
!760 = !DILocation(line: 325, column: 5, scope: !729)
!761 = !DILocation(line: 326, column: 5, scope: !729)
!762 = !DILocation(line: 327, column: 21, scope: !729)
!763 = !DILocation(line: 327, column: 33, scope: !729)
!764 = !DILocation(line: 327, column: 20, scope: !729)
!765 = !DILocation(line: 327, column: 54, scope: !729)
!766 = !DILocation(line: 327, column: 42, scope: !729)
!767 = !DILocation(line: 327, column: 5, scope: !729)
!768 = !DILocation(line: 328, column: 21, scope: !729)
!769 = !DILocation(line: 328, column: 33, scope: !729)
!770 = !DILocation(line: 328, column: 20, scope: !729)
!771 = !DILocation(line: 328, column: 53, scope: !729)
!772 = !DILocation(line: 328, column: 41, scope: !729)
!773 = !DILocation(line: 328, column: 5, scope: !729)
!774 = !DILocation(line: 329, column: 5, scope: !729)
!775 = !DILocation(line: 0, scope: !729)
!776 = !DILocation(line: 331, column: 25, scope: !777)
!777 = distinct !DILexicalBlock(scope: !778, file: !2, line: 330, column: 30)
!778 = distinct !DILexicalBlock(scope: !729, file: !2, line: 330, column: 5)
!779 = !DILocation(line: 331, column: 37, scope: !777)
!780 = !DILocation(line: 331, column: 24, scope: !777)
!781 = !DILocation(line: 331, column: 61, scope: !777)
!782 = !DILocation(line: 331, column: 49, scope: !777)
!783 = !DILocation(line: 331, column: 9, scope: !777)
!784 = !DILocation(line: 333, column: 5, scope: !729)
!785 = !DILocation(line: 334, column: 21, scope: !729)
!786 = !DILocation(line: 334, column: 33, scope: !729)
!787 = !DILocation(line: 334, column: 20, scope: !729)
!788 = !DILocation(line: 334, column: 53, scope: !729)
!789 = !DILocation(line: 334, column: 41, scope: !729)
!790 = !DILocation(line: 334, column: 5, scope: !729)
!791 = !DILocation(line: 335, column: 21, scope: !729)
!792 = !DILocation(line: 335, column: 33, scope: !729)
!793 = !DILocation(line: 335, column: 20, scope: !729)
!794 = !DILocation(line: 335, column: 54, scope: !729)
!795 = !DILocation(line: 335, column: 42, scope: !729)
!796 = !DILocation(line: 335, column: 5, scope: !729)
!797 = !DILocation(line: 336, column: 5, scope: !729)
!798 = !DILocation(line: 337, column: 1, scope: !729)
!799 = !DILocation(line: 337, column: 1, scope: !729, atomGroup: 13, atomRank: 1)
!800 = distinct !DISubprogram(name: "HudNotice_UpdateFight", scope: !2, file: !2, line: 343, type: !30, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !801, keyInstructions: true)
!801 = !{!802, !803, !804, !805, !806, !807, !816, !817, !818, !819, !823}
!802 = !DILocalVariable(name: "word", scope: !800, file: !2, line: 344, type: !289)
!803 = !DILocalVariable(name: "ofs", scope: !800, file: !2, line: 345, type: !489)
!804 = !DILocalVariable(name: "part", scope: !800, file: !2, line: 349, type: !289)
!805 = !DILocalVariable(name: "streak", scope: !800, file: !2, line: 350, type: !289)
!806 = !DILocalVariable(name: "band", scope: !800, file: !2, line: 351, type: !289)
!807 = !DILocalVariable(name: "d", scope: !800, file: !2, line: 352, type: !808)
!808 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudNoticeVec", file: !2, line: 26, baseType: !809)
!809 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "HudNoticeVec", file: !2, line: 23, size: 64, elements: !810)
!810 = !{!811, !814}
!811 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !809, file: !2, line: 24, baseType: !812, size: 64)
!812 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 64, elements: !813)
!813 = !{!492}
!814 = !DIDerivedType(tag: DW_TAG_member, name: "i", scope: !809, file: !2, line: 25, baseType: !815, size: 64)
!815 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 64, elements: !813)
!816 = !DILocalVariable(name: "done", scope: !800, file: !2, line: 353, type: !13)
!817 = !DILocalVariable(name: "i", scope: !800, file: !2, line: 354, type: !13)
!818 = !DILocalVariable(name: "t", scope: !800, file: !2, line: 355, type: !18)
!819 = !DILocalVariable(name: "a", scope: !820, file: !2, line: 378, type: !18)
!820 = distinct !DILexicalBlock(scope: !821, file: !2, line: 377, column: 34)
!821 = distinct !DILexicalBlock(scope: !822, file: !2, line: 377, column: 9)
!822 = distinct !DILexicalBlock(scope: !800, file: !2, line: 357, column: 32)
!823 = !DILocalVariable(name: "v", scope: !824, file: !2, line: 480, type: !18)
!824 = distinct !DILexicalBlock(scope: !825, file: !2, line: 479, column: 9)
!825 = distinct !DILexicalBlock(scope: !826, file: !2, line: 467, column: 40)
!826 = distinct !DILexicalBlock(scope: !827, file: !2, line: 467, column: 16)
!827 = distinct !DILexicalBlock(scope: !828, file: !2, line: 452, column: 16)
!828 = distinct !DILexicalBlock(scope: !800, file: !2, line: 435, column: 9)
!829 = distinct !DIAssignID()
!830 = !DILocation(line: 0, scope: !800)
!831 = !DILocation(line: 344, column: 41, scope: !800)
!832 = !DILocation(line: 344, column: 53, scope: !800)
!833 = !DILocation(line: 349, column: 41, scope: !800, atomGroup: 3, atomRank: 2)
!834 = !DILocation(line: 350, column: 43, scope: !800, atomGroup: 4, atomRank: 2)
!835 = !DILocation(line: 351, column: 41, scope: !800, atomGroup: 5, atomRank: 2)
!836 = !DILocation(line: 352, column: 5, scope: !800)
!837 = !DILocation(line: 357, column: 25, scope: !800)
!838 = !DILocation(line: 357, column: 25, scope: !800, atomGroup: 6, atomRank: 2)
!839 = !DILocation(line: 357, column: 5, scope: !800, atomGroup: 6, atomRank: 1)
!840 = !DILocation(line: 359, column: 24, scope: !822)
!841 = !DILocation(line: 359, column: 9, scope: !822)
!842 = !DILocation(line: 360, column: 33, scope: !822)
!843 = !DILocation(line: 360, column: 45, scope: !822)
!844 = !DILocation(line: 360, column: 9, scope: !822)
!845 = !DILocation(line: 361, column: 9, scope: !822)
!846 = !DILocation(line: 362, column: 24, scope: !822)
!847 = !DILocation(line: 362, column: 9, scope: !822)
!848 = !DILocation(line: 363, column: 9, scope: !822)
!849 = !DILocation(line: 364, column: 9, scope: !822)
!850 = !DILocation(line: 365, column: 9, scope: !822)
!851 = !DILocation(line: 366, column: 21, scope: !822)
!852 = !DILocation(line: 366, column: 33, scope: !822)
!853 = !DILocation(line: 366, column: 20, scope: !822)
!854 = !DILocation(line: 366, column: 9, scope: !822)
!855 = !DILocation(line: 367, column: 9, scope: !822)
!856 = !DILocation(line: 367, column: 21, scope: !822)
!857 = !DILocation(line: 367, column: 26, scope: !822)
!858 = !DILocation(line: 367, column: 26, scope: !822, atomGroup: 7, atomRank: 2)
!859 = !DILocation(line: 367, column: 26, scope: !822, atomGroup: 7, atomRank: 1)
!860 = !DILocation(line: 370, column: 27, scope: !822)
!861 = !DILocation(line: 372, column: 24, scope: !822)
!862 = !DILocation(line: 370, column: 39, scope: !822)
!863 = !DILocation(line: 370, column: 26, scope: !822)
!864 = !DILocation(line: 370, column: 16, scope: !822, atomGroup: 8, atomRank: 2)
!865 = !DILocation(line: 371, column: 23, scope: !822)
!866 = !DILocation(line: 371, column: 41, scope: !822)
!867 = !DILocation(line: 371, column: 13, scope: !822, atomGroup: 9, atomRank: 2)
!868 = !DILocation(line: 372, column: 9, scope: !822)
!869 = !DILocation(line: 373, column: 33, scope: !822)
!870 = !DILocation(line: 373, column: 45, scope: !822)
!871 = !DILocation(line: 373, column: 9, scope: !822)
!872 = !DILocation(line: 374, column: 9, scope: !822)
!873 = !DILocation(line: 375, column: 46, scope: !822)
!874 = !DILocation(line: 375, column: 51, scope: !822)
!875 = !DILocation(line: 375, column: 67, scope: !822)
!876 = !DILocation(line: 375, column: 9, scope: !822)
!877 = !DILocation(line: 376, column: 59, scope: !822)
!878 = !DILocation(line: 376, column: 52, scope: !822)
!879 = !DILocation(line: 376, column: 9, scope: !822)
!880 = !DILocation(line: 377, column: 9, scope: !822, atomGroup: 196, atomRank: 1)
!881 = !DILocation(line: 380, column: 29, scope: !820)
!882 = !DILocation(line: 380, column: 28, scope: !820)
!883 = !DILocation(line: 380, column: 13, scope: !820)
!884 = !DILocation(line: 381, column: 41, scope: !820)
!885 = !DILocation(line: 381, column: 53, scope: !820)
!886 = !DILocation(line: 381, column: 13, scope: !820)
!887 = !DILocation(line: 382, column: 13, scope: !820)
!888 = !DILocation(line: 383, column: 44, scope: !820)
!889 = !DILocation(line: 383, column: 54, scope: !820)
!890 = !DILocation(line: 383, column: 38, scope: !820)
!891 = !DILocation(line: 383, column: 84, scope: !820)
!892 = !DILocation(line: 383, column: 94, scope: !820)
!893 = !DILocation(line: 383, column: 78, scope: !820)
!894 = !DILocation(line: 383, column: 13, scope: !820)
!895 = !DILocation(line: 384, column: 19, scope: !896, atomGroup: 13, atomRank: 2)
!896 = distinct !DILexicalBlock(scope: !820, file: !2, line: 384, column: 17)
!897 = !DILocation(line: 0, scope: !896)
!898 = !DILocation(line: 384, column: 19, scope: !896, atomGroup: 13, atomRank: 1)
!899 = !DILocation(line: 0, scope: !820)
!900 = !DILocation(line: 389, column: 32, scope: !820, atomGroup: 17, atomRank: 2)
!901 = !DILocation(line: 389, column: 28, scope: !820, atomGroup: 17, atomRank: 1)
!902 = !DILocation(line: 389, column: 17, scope: !820, atomGroup: 16, atomRank: 2)
!903 = !DILocation(line: 390, column: 15, scope: !820, atomGroup: 19, atomRank: 2)
!904 = !DILocation(line: 391, column: 60, scope: !820)
!905 = !DILocation(line: 391, column: 13, scope: !820)
!906 = !DILocation(line: 377, column: 30, scope: !821, atomGroup: 20, atomRank: 2)
!907 = !DILocation(line: 377, column: 23, scope: !821, atomGroup: 11, atomRank: 1)
!908 = !DILocation(line: 377, column: 9, scope: !822, atomGroup: 12, atomRank: 1)
!909 = distinct !{!909, !910, !911}
!910 = !DILocation(line: 377, column: 9, scope: !822)
!911 = !DILocation(line: 392, column: 9, scope: !822)
!912 = !DILocation(line: 393, column: 13, scope: !913, atomGroup: 22, atomRank: 2)
!913 = distinct !DILexicalBlock(scope: !822, file: !2, line: 393, column: 13)
!914 = !DILocation(line: 393, column: 13, scope: !913, atomGroup: 22, atomRank: 1)
!915 = !DILocation(line: 395, column: 32, scope: !916)
!916 = distinct !DILexicalBlock(scope: !917, file: !2, line: 394, column: 38)
!917 = distinct !DILexicalBlock(scope: !918, file: !2, line: 394, column: 13)
!918 = distinct !DILexicalBlock(scope: !913, file: !2, line: 393, column: 19)
!919 = !DILocation(line: 395, column: 17, scope: !916)
!920 = !DILocation(line: 395, column: 33, scope: !916)
!921 = !DILocation(line: 397, column: 13, scope: !918)
!922 = !DILocation(line: 398, column: 25, scope: !918)
!923 = !DILocation(line: 398, column: 37, scope: !918)
!924 = !DILocation(line: 398, column: 24, scope: !918)
!925 = !DILocation(line: 398, column: 13, scope: !918)
!926 = !DILocation(line: 400, column: 9, scope: !918)
!927 = !DILocation(line: 403, column: 36, scope: !928)
!928 = distinct !DILexicalBlock(scope: !822, file: !2, line: 403, column: 13)
!929 = !DILocation(line: 403, column: 23, scope: !928)
!930 = !DILocation(line: 403, column: 13, scope: !928)
!931 = !DILocation(line: 403, column: 13, scope: !928, atomGroup: 30, atomRank: 2)
!932 = !DILocation(line: 403, column: 13, scope: !928, atomGroup: 30, atomRank: 1)
!933 = !DILocation(line: 404, column: 25, scope: !934)
!934 = distinct !DILexicalBlock(scope: !928, file: !2, line: 403, column: 44)
!935 = !DILocation(line: 404, column: 37, scope: !934)
!936 = !DILocation(line: 404, column: 24, scope: !934)
!937 = !DILocation(line: 404, column: 13, scope: !934)
!938 = !DILocation(line: 406, column: 9, scope: !934)
!939 = !DILocation(line: 409, column: 36, scope: !940)
!940 = distinct !DILexicalBlock(scope: !822, file: !2, line: 409, column: 13)
!941 = !DILocation(line: 409, column: 23, scope: !940)
!942 = !DILocation(line: 409, column: 13, scope: !940)
!943 = !DILocation(line: 409, column: 13, scope: !940, atomGroup: 33, atomRank: 2)
!944 = !DILocation(line: 409, column: 13, scope: !940, atomGroup: 33, atomRank: 1)
!945 = !DILocation(line: 410, column: 25, scope: !946)
!946 = distinct !DILexicalBlock(scope: !940, file: !2, line: 409, column: 44)
!947 = !DILocation(line: 410, column: 37, scope: !946)
!948 = !DILocation(line: 410, column: 24, scope: !946)
!949 = !DILocation(line: 410, column: 13, scope: !946)
!950 = !DILocation(line: 412, column: 9, scope: !946)
!951 = !DILocation(line: 415, column: 36, scope: !952)
!952 = distinct !DILexicalBlock(scope: !822, file: !2, line: 415, column: 13)
!953 = !DILocation(line: 415, column: 23, scope: !952)
!954 = !DILocation(line: 415, column: 13, scope: !952)
!955 = !DILocation(line: 415, column: 13, scope: !952, atomGroup: 36, atomRank: 2)
!956 = !DILocation(line: 415, column: 13, scope: !952, atomGroup: 36, atomRank: 1)
!957 = !DILocation(line: 416, column: 25, scope: !958)
!958 = distinct !DILexicalBlock(scope: !952, file: !2, line: 415, column: 44)
!959 = !DILocation(line: 416, column: 37, scope: !958)
!960 = !DILocation(line: 416, column: 24, scope: !958)
!961 = !DILocation(line: 416, column: 13, scope: !958)
!962 = !DILocation(line: 418, column: 9, scope: !958)
!963 = !DILocation(line: 421, column: 39, scope: !822)
!964 = !DILocation(line: 421, column: 26, scope: !822)
!965 = !DILocation(line: 421, column: 16, scope: !822, atomGroup: 39, atomRank: 2)
!966 = !DILocation(line: 422, column: 13, scope: !822)
!967 = !DILocation(line: 422, column: 31, scope: !822)
!968 = !DILocation(line: 422, column: 31, scope: !822, atomGroup: 40, atomRank: 2)
!969 = !DILocation(line: 423, column: 27, scope: !822)
!970 = !DILocation(line: 423, column: 52, scope: !822)
!971 = !DILocation(line: 423, column: 44, scope: !822)
!972 = !DILocation(line: 423, column: 9, scope: !822)
!973 = !DILocation(line: 424, column: 9, scope: !822)
!974 = !DILocation(line: 425, column: 13, scope: !975, atomGroup: 41, atomRank: 2)
!975 = distinct !DILexicalBlock(scope: !822, file: !2, line: 425, column: 13)
!976 = !DILocation(line: 425, column: 13, scope: !975, atomGroup: 41, atomRank: 1)
!977 = !DILocation(line: 430, column: 24, scope: !822)
!978 = !DILocation(line: 430, column: 9, scope: !822)
!979 = !DILocation(line: 431, column: 24, scope: !822)
!980 = !DILocation(line: 431, column: 9, scope: !822)
!981 = !DILocation(line: 432, column: 9, scope: !822, atomGroup: 44, atomRank: 1)
!982 = !DILocation(line: 0, scope: !822)
!983 = !DILocation(line: 435, column: 9, scope: !828)
!984 = !DILocation(line: 435, column: 21, scope: !828)
!985 = !DILocation(line: 435, column: 27, scope: !828, atomGroup: 45, atomRank: 1)
!986 = !DILocation(line: 436, column: 9, scope: !987)
!987 = distinct !DILexicalBlock(scope: !828, file: !2, line: 435, column: 33)
!988 = !DILocation(line: 437, column: 24, scope: !987)
!989 = !DILocation(line: 437, column: 9, scope: !987)
!990 = !DILocation(line: 438, column: 35, scope: !987)
!991 = !DILocation(line: 438, column: 47, scope: !987)
!992 = !DILocation(line: 438, column: 9, scope: !987)
!993 = !DILocation(line: 439, column: 9, scope: !987)
!994 = !DILocation(line: 440, column: 41, scope: !987)
!995 = !DILocation(line: 440, column: 53, scope: !987)
!996 = !DILocation(line: 440, column: 60, scope: !987)
!997 = !DILocation(line: 440, column: 90, scope: !987)
!998 = !DILocation(line: 440, column: 9, scope: !987)
!999 = !DILocation(line: 441, column: 9, scope: !987)
!1000 = !DILocation(line: 442, column: 9, scope: !987)
!1001 = !DILocation(line: 442, column: 16, scope: !987, atomGroup: 46, atomRank: 1)
!1002 = distinct !DIAssignID()
!1003 = !DILocation(line: 443, column: 34, scope: !987)
!1004 = !DILocation(line: 443, column: 52, scope: !987)
!1005 = !DILocation(line: 443, column: 32, scope: !987, atomGroup: 47, atomRank: 2)
!1006 = distinct !DIAssignID()
!1007 = !DILocation(line: 444, column: 38, scope: !987)
!1008 = !DILocation(line: 444, column: 30, scope: !987)
!1009 = !DILocation(line: 444, column: 46, scope: !987)
!1010 = !DILocation(line: 444, column: 44, scope: !987)
!1011 = !DILocation(line: 444, column: 29, scope: !987)
!1012 = !DILocation(line: 444, column: 18, scope: !987, atomGroup: 48, atomRank: 2)
!1013 = !DILocation(line: 444, column: 16, scope: !987, atomGroup: 48, atomRank: 1)
!1014 = distinct !DIAssignID()
!1015 = !DILocation(line: 445, column: 28, scope: !987)
!1016 = !DILocation(line: 445, column: 44, scope: !987)
!1017 = !DILocation(line: 445, column: 42, scope: !987)
!1018 = !DILocation(line: 445, column: 27, scope: !987)
!1019 = !DILocation(line: 445, column: 25, scope: !987, atomGroup: 49, atomRank: 2)
!1020 = !DILocation(line: 445, column: 16, scope: !987, atomGroup: 49, atomRank: 1)
!1021 = distinct !DIAssignID()
!1022 = !DILocation(line: 446, column: 32, scope: !987)
!1023 = !DILocation(line: 446, column: 9, scope: !987)
!1024 = !DILocation(line: 447, column: 9, scope: !987)
!1025 = !DILocation(line: 448, column: 9, scope: !987)
!1026 = !DILocation(line: 448, column: 21, scope: !987)
!1027 = !DILocation(line: 448, column: 27, scope: !987)
!1028 = !DILocation(line: 448, column: 27, scope: !987, atomGroup: 50, atomRank: 2)
!1029 = !DILocation(line: 448, column: 27, scope: !987, atomGroup: 50, atomRank: 1)
!1030 = !DILocation(line: 449, column: 13, scope: !1031)
!1031 = distinct !DILexicalBlock(scope: !987, file: !2, line: 449, column: 13)
!1032 = !DILocation(line: 449, column: 25, scope: !1031)
!1033 = !DILocation(line: 449, column: 32, scope: !1031, atomGroup: 51, atomRank: 2)
!1034 = !DILocation(line: 449, column: 32, scope: !1031, atomGroup: 51, atomRank: 1)
!1035 = !DILocation(line: 450, column: 32, scope: !1036, atomGroup: 52, atomRank: 1)
!1036 = distinct !DILexicalBlock(scope: !1031, file: !2, line: 449, column: 38)
!1037 = !DILocation(line: 451, column: 9, scope: !1036)
!1038 = !DILocation(line: 453, column: 9, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !827, file: !2, line: 452, column: 40)
!1040 = !DILocation(line: 454, column: 24, scope: !1039)
!1041 = !DILocation(line: 454, column: 9, scope: !1039)
!1042 = !DILocation(line: 455, column: 35, scope: !1039)
!1043 = !DILocation(line: 455, column: 47, scope: !1039)
!1044 = !DILocation(line: 455, column: 9, scope: !1039)
!1045 = !DILocation(line: 456, column: 9, scope: !1039)
!1046 = !DILocation(line: 457, column: 41, scope: !1039)
!1047 = !DILocation(line: 457, column: 53, scope: !1039)
!1048 = !DILocation(line: 457, column: 60, scope: !1039)
!1049 = !DILocation(line: 457, column: 90, scope: !1039)
!1050 = !DILocation(line: 457, column: 9, scope: !1039)
!1051 = !DILocation(line: 458, column: 9, scope: !1039)
!1052 = !DILocation(line: 459, column: 18, scope: !1039, atomGroup: 54, atomRank: 2)
!1053 = !DILocation(line: 459, column: 16, scope: !1039, atomGroup: 54, atomRank: 1)
!1054 = distinct !DIAssignID()
!1055 = !DILocation(line: 460, column: 9, scope: !1039)
!1056 = !DILocation(line: 460, column: 16, scope: !1039, atomGroup: 55, atomRank: 1)
!1057 = distinct !DIAssignID()
!1058 = !DILocation(line: 461, column: 9, scope: !1039)
!1059 = !DILocation(line: 462, column: 9, scope: !1039)
!1060 = !DILocation(line: 463, column: 9, scope: !1039)
!1061 = !DILocation(line: 463, column: 21, scope: !1039)
!1062 = !DILocation(line: 463, column: 27, scope: !1039)
!1063 = !DILocation(line: 463, column: 27, scope: !1039, atomGroup: 56, atomRank: 2)
!1064 = !DILocation(line: 463, column: 27, scope: !1039, atomGroup: 56, atomRank: 1)
!1065 = !DILocation(line: 464, column: 13, scope: !1066)
!1066 = distinct !DILexicalBlock(scope: !1039, file: !2, line: 464, column: 13)
!1067 = !DILocation(line: 464, column: 25, scope: !1066)
!1068 = !DILocation(line: 464, column: 32, scope: !1066, atomGroup: 57, atomRank: 2)
!1069 = !DILocation(line: 464, column: 32, scope: !1066, atomGroup: 57, atomRank: 1)
!1070 = !DILocation(line: 465, column: 32, scope: !1071, atomGroup: 58, atomRank: 1)
!1071 = distinct !DILexicalBlock(scope: !1066, file: !2, line: 464, column: 38)
!1072 = !DILocation(line: 466, column: 9, scope: !1071)
!1073 = !DILocation(line: 468, column: 9, scope: !825)
!1074 = !DILocation(line: 469, column: 24, scope: !825)
!1075 = !DILocation(line: 469, column: 9, scope: !825)
!1076 = !DILocation(line: 470, column: 35, scope: !825)
!1077 = !DILocation(line: 470, column: 47, scope: !825)
!1078 = !DILocation(line: 470, column: 9, scope: !825)
!1079 = !DILocation(line: 471, column: 9, scope: !825)
!1080 = !DILocation(line: 472, column: 41, scope: !825)
!1081 = !DILocation(line: 472, column: 53, scope: !825)
!1082 = !DILocation(line: 472, column: 60, scope: !825)
!1083 = !DILocation(line: 472, column: 90, scope: !825)
!1084 = !DILocation(line: 472, column: 9, scope: !825)
!1085 = !DILocation(line: 473, column: 9, scope: !825)
!1086 = !DILocation(line: 474, column: 9, scope: !825)
!1087 = !DILocation(line: 474, column: 16, scope: !825, atomGroup: 60, atomRank: 1)
!1088 = distinct !DIAssignID()
!1089 = !DILocation(line: 475, column: 34, scope: !825)
!1090 = !DILocation(line: 475, column: 52, scope: !825)
!1091 = !DILocation(line: 475, column: 32, scope: !825, atomGroup: 61, atomRank: 2)
!1092 = distinct !DIAssignID()
!1093 = !DILocation(line: 476, column: 36, scope: !825)
!1094 = !DILocation(line: 476, column: 28, scope: !825)
!1095 = !DILocation(line: 476, column: 44, scope: !825)
!1096 = !DILocation(line: 476, column: 42, scope: !825)
!1097 = !DILocation(line: 476, column: 27, scope: !825)
!1098 = !DILocation(line: 476, column: 25, scope: !825, atomGroup: 62, atomRank: 2)
!1099 = !DILocation(line: 476, column: 16, scope: !825, atomGroup: 62, atomRank: 1)
!1100 = distinct !DIAssignID()
!1101 = !DILocation(line: 477, column: 28, scope: !825)
!1102 = !DILocation(line: 477, column: 44, scope: !825)
!1103 = !DILocation(line: 477, column: 42, scope: !825)
!1104 = !DILocation(line: 477, column: 27, scope: !825)
!1105 = !DILocation(line: 477, column: 25, scope: !825, atomGroup: 63, atomRank: 2)
!1106 = !DILocation(line: 477, column: 16, scope: !825, atomGroup: 63, atomRank: 1)
!1107 = distinct !DIAssignID()
!1108 = !DILocation(line: 478, column: 32, scope: !825)
!1109 = !DILocation(line: 478, column: 9, scope: !825)
!1110 = !DILocation(line: 480, column: 21, scope: !824)
!1111 = !DILocation(line: 480, column: 39, scope: !824)
!1112 = !DILocation(line: 480, column: 39, scope: !824, atomGroup: 64, atomRank: 2)
!1113 = !DILocation(line: 0, scope: !824)
!1114 = !DILocation(line: 482, column: 47, scope: !824)
!1115 = !DILocation(line: 482, column: 40, scope: !824)
!1116 = !DILocation(line: 482, column: 72, scope: !824)
!1117 = !DILocation(line: 482, column: 65, scope: !824)
!1118 = !DILocation(line: 482, column: 97, scope: !824)
!1119 = !DILocation(line: 482, column: 90, scope: !824)
!1120 = !DILocation(line: 482, column: 13, scope: !824)
!1121 = !DILocation(line: 484, column: 9, scope: !825)
!1122 = !DILocation(line: 484, column: 21, scope: !825)
!1123 = !DILocation(line: 484, column: 27, scope: !825)
!1124 = !DILocation(line: 484, column: 27, scope: !825, atomGroup: 65, atomRank: 2)
!1125 = !DILocation(line: 484, column: 27, scope: !825, atomGroup: 65, atomRank: 1)
!1126 = !DILocation(line: 485, column: 13, scope: !1127)
!1127 = distinct !DILexicalBlock(scope: !825, file: !2, line: 485, column: 13)
!1128 = !DILocation(line: 485, column: 25, scope: !1127)
!1129 = !DILocation(line: 485, column: 32, scope: !1127, atomGroup: 66, atomRank: 2)
!1130 = !DILocation(line: 485, column: 32, scope: !1127, atomGroup: 66, atomRank: 1)
!1131 = !DILocation(line: 486, column: 32, scope: !1132, atomGroup: 67, atomRank: 1)
!1132 = distinct !DILexicalBlock(scope: !1127, file: !2, line: 485, column: 38)
!1133 = !DILocation(line: 487, column: 9, scope: !1132)
!1134 = !DILocation(line: 489, column: 24, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !826, file: !2, line: 488, column: 12)
!1136 = !DILocation(line: 489, column: 9, scope: !1135)
!1137 = !DILocation(line: 491, column: 1, scope: !800)
!1138 = !DILocation(line: 491, column: 1, scope: !800, atomGroup: 68, atomRank: 1)
!1139 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 47, type: !1140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1140 = !DISubroutineType(types: !1141)
!1141 = !{!75, !75, !13, !13}
!1142 = !DISubprogram(name: "HudSprite_SetUv", scope: !2, file: !2, line: 39, type: !696, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1143 = !DISubprogram(name: "Rand_IntRange", scope: !1144, file: !1144, line: 12, type: !1145, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1144 = !DIFile(filename: "include/sys/randf.h", directory: "/tmp/bt3")
!1145 = !DISubroutineType(types: !1146)
!1146 = !{!13, !13, !13}
!1147 = distinct !DISubprogram(name: "HudNotice_DrawKo", scope: !2, file: !2, line: 494, type: !30, scopeLine: 494, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1148, keyInstructions: true)
!1148 = !{!1149}
!1149 = !DILocalVariable(name: "i", scope: !1147, file: !2, line: 498, type: !13)
!1150 = !DILocation(line: 496, column: 34, scope: !1151)
!1151 = distinct !DILexicalBlock(scope: !1147, file: !2, line: 496, column: 9)
!1152 = !DILocation(line: 496, column: 46, scope: !1151)
!1153 = !DILocation(line: 496, column: 53, scope: !1151)
!1154 = !DILocation(line: 496, column: 58, scope: !1151)
!1155 = !DILocation(line: 496, column: 58, scope: !1151, atomGroup: 1, atomRank: 2)
!1156 = !DILocation(line: 496, column: 33, scope: !1151, atomGroup: 1, atomRank: 1)
!1157 = !DILocation(line: 496, column: 87, scope: !1151)
!1158 = !DILocation(line: 496, column: 68, scope: !1151)
!1159 = !DILocation(line: 496, column: 88, scope: !1151)
!1160 = !DILocation(line: 496, column: 33, scope: !1151)
!1161 = !DILocation(line: 496, column: 9, scope: !1151)
!1162 = !DILocation(line: 496, column: 9, scope: !1151, atomGroup: 2, atomRank: 2)
!1163 = !DILocation(line: 496, column: 9, scope: !1151, atomGroup: 2, atomRank: 1)
!1164 = !DILocation(line: 500, column: 5, scope: !1147)
!1165 = !DILocation(line: 501, column: 5, scope: !1147)
!1166 = !DILocation(line: 502, column: 21, scope: !1147)
!1167 = !DILocation(line: 502, column: 33, scope: !1147)
!1168 = !DILocation(line: 502, column: 20, scope: !1147)
!1169 = !DILocation(line: 502, column: 54, scope: !1147)
!1170 = !DILocation(line: 502, column: 42, scope: !1147)
!1171 = !DILocation(line: 502, column: 5, scope: !1147)
!1172 = !DILocation(line: 503, column: 21, scope: !1147)
!1173 = !DILocation(line: 503, column: 33, scope: !1147)
!1174 = !DILocation(line: 503, column: 20, scope: !1147)
!1175 = !DILocation(line: 503, column: 53, scope: !1147)
!1176 = !DILocation(line: 503, column: 41, scope: !1147)
!1177 = !DILocation(line: 503, column: 5, scope: !1147)
!1178 = !DILocation(line: 504, column: 5, scope: !1147)
!1179 = !DILocation(line: 0, scope: !1147)
!1180 = !DILocation(line: 506, column: 25, scope: !1181)
!1181 = distinct !DILexicalBlock(scope: !1182, file: !2, line: 505, column: 29)
!1182 = distinct !DILexicalBlock(scope: !1147, file: !2, line: 505, column: 5)
!1183 = !DILocation(line: 506, column: 37, scope: !1181)
!1184 = !DILocation(line: 506, column: 24, scope: !1181)
!1185 = !DILocation(line: 506, column: 61, scope: !1181)
!1186 = !DILocation(line: 506, column: 49, scope: !1181)
!1187 = !DILocation(line: 506, column: 9, scope: !1181)
!1188 = !DILocation(line: 508, column: 5, scope: !1147)
!1189 = !DILocation(line: 509, column: 21, scope: !1147)
!1190 = !DILocation(line: 509, column: 33, scope: !1147)
!1191 = !DILocation(line: 509, column: 20, scope: !1147)
!1192 = !DILocation(line: 509, column: 53, scope: !1147)
!1193 = !DILocation(line: 509, column: 41, scope: !1147)
!1194 = !DILocation(line: 509, column: 5, scope: !1147)
!1195 = !DILocation(line: 510, column: 21, scope: !1147)
!1196 = !DILocation(line: 510, column: 33, scope: !1147)
!1197 = !DILocation(line: 510, column: 20, scope: !1147)
!1198 = !DILocation(line: 510, column: 54, scope: !1147)
!1199 = !DILocation(line: 510, column: 42, scope: !1147)
!1200 = !DILocation(line: 510, column: 5, scope: !1147)
!1201 = !DILocation(line: 511, column: 5, scope: !1147)
!1202 = !DILocation(line: 512, column: 1, scope: !1147)
!1203 = !DILocation(line: 512, column: 1, scope: !1147, atomGroup: 9, atomRank: 1)
!1204 = !DISubprogram(name: "Port_EsenciaFinishCue", scope: !2, file: !2, line: 171, type: !1205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1205 = !DISubroutineType(types: !1206)
!1206 = !{!14, !13, !13}
!1207 = distinct !DISubprogram(name: "HudNotice_UpdateKo", scope: !2, file: !2, line: 518, type: !30, scopeLine: 518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1208, keyInstructions: true)
!1208 = !{!1209, !1210, !1211, !1212, !1213, !1214, !1215, !1216, !1217, !1221}
!1209 = !DILocalVariable(name: "word", scope: !1207, file: !2, line: 519, type: !289)
!1210 = !DILocalVariable(name: "part", scope: !1207, file: !2, line: 520, type: !289)
!1211 = !DILocalVariable(name: "streak", scope: !1207, file: !2, line: 521, type: !289)
!1212 = !DILocalVariable(name: "band", scope: !1207, file: !2, line: 522, type: !289)
!1213 = !DILocalVariable(name: "d", scope: !1207, file: !2, line: 523, type: !808)
!1214 = !DILocalVariable(name: "p", scope: !1207, file: !2, line: 524, type: !17)
!1215 = !DILocalVariable(name: "i", scope: !1207, file: !2, line: 525, type: !13)
!1216 = !DILocalVariable(name: "s", scope: !1207, file: !2, line: 526, type: !18)
!1217 = !DILocalVariable(name: "base", scope: !1218, file: !2, line: 541, type: !17)
!1218 = distinct !DILexicalBlock(scope: !1219, file: !2, line: 540, column: 34)
!1219 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 540, column: 9)
!1220 = distinct !DILexicalBlock(scope: !1207, file: !2, line: 528, column: 32)
!1221 = !DILocalVariable(name: "v", scope: !1222, file: !2, line: 686, type: !18)
!1222 = distinct !DILexicalBlock(scope: !1223, file: !2, line: 685, column: 9)
!1223 = distinct !DILexicalBlock(scope: !1224, file: !2, line: 673, column: 40)
!1224 = distinct !DILexicalBlock(scope: !1225, file: !2, line: 673, column: 16)
!1225 = distinct !DILexicalBlock(scope: !1226, file: !2, line: 658, column: 16)
!1226 = distinct !DILexicalBlock(scope: !1207, file: !2, line: 641, column: 9)
!1227 = distinct !DIAssignID()
!1228 = !DILocation(line: 0, scope: !1207)
!1229 = !DILocation(line: 519, column: 41, scope: !1207)
!1230 = !DILocation(line: 519, column: 53, scope: !1207)
!1231 = !DILocation(line: 521, column: 43, scope: !1207, atomGroup: 3, atomRank: 2)
!1232 = !DILocation(line: 522, column: 41, scope: !1207, atomGroup: 4, atomRank: 2)
!1233 = !DILocation(line: 523, column: 5, scope: !1207)
!1234 = !DILocation(line: 528, column: 25, scope: !1207)
!1235 = !DILocation(line: 528, column: 25, scope: !1207, atomGroup: 5, atomRank: 2)
!1236 = !DILocation(line: 528, column: 5, scope: !1207, atomGroup: 5, atomRank: 1)
!1237 = !DILocation(line: 530, column: 24, scope: !1220)
!1238 = !DILocation(line: 530, column: 9, scope: !1220)
!1239 = !DILocation(line: 531, column: 33, scope: !1220)
!1240 = !DILocation(line: 531, column: 45, scope: !1220)
!1241 = !DILocation(line: 531, column: 9, scope: !1220)
!1242 = !DILocation(line: 532, column: 9, scope: !1220)
!1243 = !DILocation(line: 533, column: 24, scope: !1220)
!1244 = !DILocation(line: 533, column: 9, scope: !1220)
!1245 = !DILocation(line: 534, column: 9, scope: !1220)
!1246 = !DILocation(line: 535, column: 9, scope: !1220)
!1247 = !DILocation(line: 536, column: 9, scope: !1220)
!1248 = !DILocation(line: 541, column: 65, scope: !1218)
!1249 = !DILocation(line: 0, scope: !1218)
!1250 = !DILocation(line: 543, column: 18, scope: !1218, atomGroup: 10, atomRank: 2)
!1251 = !DILocation(line: 544, column: 16, scope: !1218, atomGroup: 11, atomRank: 1)
!1252 = !DILocation(line: 543, column: 18, scope: !1218, atomGroup: 259, atomRank: 2)
!1253 = !DILocation(line: 544, column: 16, scope: !1218, atomGroup: 260, atomRank: 1)
!1254 = !DILocation(line: 543, column: 18, scope: !1218, atomGroup: 265, atomRank: 2)
!1255 = !DILocation(line: 544, column: 16, scope: !1218, atomGroup: 266, atomRank: 1)
!1256 = !DILocation(line: 543, column: 18, scope: !1218, atomGroup: 271, atomRank: 2)
!1257 = !DILocation(line: 544, column: 16, scope: !1218, atomGroup: 272, atomRank: 1)
!1258 = !DILocation(line: 546, column: 21, scope: !1220)
!1259 = !DILocation(line: 546, column: 33, scope: !1220)
!1260 = !DILocation(line: 546, column: 20, scope: !1220)
!1261 = !DILocation(line: 546, column: 9, scope: !1220)
!1262 = !DILocation(line: 547, column: 9, scope: !1220)
!1263 = !DILocation(line: 547, column: 21, scope: !1220)
!1264 = !DILocation(line: 547, column: 26, scope: !1220)
!1265 = !DILocation(line: 547, column: 26, scope: !1220, atomGroup: 14, atomRank: 2)
!1266 = !DILocation(line: 547, column: 26, scope: !1220, atomGroup: 14, atomRank: 1)
!1267 = !DILocation(line: 550, column: 23, scope: !1220)
!1268 = !DILocation(line: 555, column: 24, scope: !1220)
!1269 = !DILocation(line: 550, column: 41, scope: !1220)
!1270 = !DILocation(line: 550, column: 47, scope: !1220)
!1271 = !DILocation(line: 550, column: 13, scope: !1220, atomGroup: 15, atomRank: 2)
!1272 = !DILocation(line: 552, column: 40, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1274, file: !2, line: 551, column: 33)
!1274 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 551, column: 9)
!1275 = !DILocation(line: 552, column: 40, scope: !1273, atomGroup: 19, atomRank: 2)
!1276 = !DILocation(line: 552, column: 13, scope: !1273)
!1277 = !DILocation(line: 552, column: 38, scope: !1273, atomGroup: 19, atomRank: 1)
!1278 = !DILocation(line: 552, column: 40, scope: !1273, atomGroup: 276, atomRank: 2)
!1279 = !DILocation(line: 552, column: 38, scope: !1273, atomGroup: 276, atomRank: 1)
!1280 = !DILocation(line: 552, column: 52, scope: !1273)
!1281 = !DILocation(line: 552, column: 40, scope: !1273, atomGroup: 280, atomRank: 2)
!1282 = !DILocation(line: 552, column: 38, scope: !1273, atomGroup: 280, atomRank: 1)
!1283 = !DILocation(line: 554, column: 9, scope: !1220)
!1284 = !DILocation(line: 554, column: 21, scope: !1220)
!1285 = !DILocation(line: 554, column: 30, scope: !1220, atomGroup: 22, atomRank: 1)
!1286 = !DILocation(line: 555, column: 9, scope: !1220)
!1287 = !DILocation(line: 556, column: 33, scope: !1220)
!1288 = !DILocation(line: 556, column: 45, scope: !1220)
!1289 = !DILocation(line: 556, column: 9, scope: !1220)
!1290 = !DILocation(line: 557, column: 9, scope: !1220)
!1291 = !DILocation(line: 558, column: 33, scope: !1220)
!1292 = !DILocation(line: 558, column: 49, scope: !1220)
!1293 = !DILocation(line: 558, column: 9, scope: !1220)
!1294 = !DILocation(line: 559, column: 15, scope: !1220)
!1295 = !DILocation(line: 559, column: 33, scope: !1220)
!1296 = !DILocation(line: 559, column: 39, scope: !1220)
!1297 = !DILocation(line: 559, column: 56, scope: !1220, atomGroup: 24, atomRank: 2)
!1298 = !DILocation(line: 559, column: 14, scope: !1220, atomGroup: 24, atomRank: 1)
!1299 = !DILocation(line: 559, column: 91, scope: !1220, atomGroup: 25, atomRank: 2)
!1300 = !DILocation(line: 559, column: 77, scope: !1220, atomGroup: 25, atomRank: 1)
!1301 = !DILocation(line: 560, column: 52, scope: !1220)
!1302 = !DILocation(line: 559, column: 77, scope: !1220)
!1303 = !DILocation(line: 559, column: 14, scope: !1220, atomGroup: 23, atomRank: 2)
!1304 = !DILocation(line: 560, column: 9, scope: !1220)
!1305 = !DILocation(line: 562, column: 17, scope: !1306)
!1306 = distinct !DILexicalBlock(scope: !1307, file: !2, line: 561, column: 33)
!1307 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 561, column: 9)
!1308 = !DILocation(line: 562, column: 29, scope: !1306)
!1309 = !DILocation(line: 562, column: 17, scope: !1306, atomGroup: 29, atomRank: 2)
!1310 = !DILocation(line: 563, column: 22, scope: !1311)
!1311 = distinct !DILexicalBlock(scope: !1306, file: !2, line: 563, column: 17)
!1312 = !DILocation(line: 563, column: 19, scope: !1311, atomGroup: 30, atomRank: 2)
!1313 = !DILocation(line: 0, scope: !1311)
!1314 = !DILocation(line: 568, column: 45, scope: !1306)
!1315 = !DILocation(line: 568, column: 57, scope: !1306)
!1316 = !DILocation(line: 568, column: 13, scope: !1306)
!1317 = !DILocation(line: 569, column: 13, scope: !1306)
!1318 = !DILocation(line: 570, column: 45, scope: !1306)
!1319 = !DILocation(line: 570, column: 61, scope: !1306)
!1320 = !DILocation(line: 570, column: 13, scope: !1306)
!1321 = !DILocation(line: 571, column: 19, scope: !1306)
!1322 = !DILocation(line: 571, column: 37, scope: !1306)
!1323 = !DILocation(line: 571, column: 43, scope: !1306)
!1324 = !DILocation(line: 571, column: 60, scope: !1306, atomGroup: 32, atomRank: 2)
!1325 = !DILocation(line: 571, column: 18, scope: !1306, atomGroup: 32, atomRank: 1)
!1326 = !DILocation(line: 571, column: 95, scope: !1306, atomGroup: 33, atomRank: 2)
!1327 = !DILocation(line: 571, column: 81, scope: !1306, atomGroup: 33, atomRank: 1)
!1328 = !DILocation(line: 572, column: 64, scope: !1306)
!1329 = !DILocation(line: 571, column: 81, scope: !1306)
!1330 = !DILocation(line: 571, column: 18, scope: !1306, atomGroup: 31, atomRank: 2)
!1331 = !DILocation(line: 572, column: 13, scope: !1306)
!1332 = !DILocation(line: 562, column: 17, scope: !1306, atomGroup: 452, atomRank: 2)
!1333 = !DILocation(line: 563, column: 19, scope: !1311, atomGroup: 453, atomRank: 2)
!1334 = !DILocation(line: 571, column: 60, scope: !1306, atomGroup: 454, atomRank: 2)
!1335 = !DILocation(line: 571, column: 18, scope: !1306, atomGroup: 454, atomRank: 1)
!1336 = !DILocation(line: 571, column: 95, scope: !1306, atomGroup: 455, atomRank: 2)
!1337 = !DILocation(line: 571, column: 81, scope: !1306, atomGroup: 455, atomRank: 1)
!1338 = !DILocation(line: 571, column: 18, scope: !1306, atomGroup: 456, atomRank: 2)
!1339 = !DILocation(line: 562, column: 17, scope: !1306, atomGroup: 459, atomRank: 2)
!1340 = !DILocation(line: 563, column: 19, scope: !1311, atomGroup: 460, atomRank: 2)
!1341 = !DILocation(line: 571, column: 60, scope: !1306, atomGroup: 461, atomRank: 2)
!1342 = !DILocation(line: 571, column: 18, scope: !1306, atomGroup: 461, atomRank: 1)
!1343 = !DILocation(line: 571, column: 95, scope: !1306, atomGroup: 462, atomRank: 2)
!1344 = !DILocation(line: 571, column: 81, scope: !1306, atomGroup: 462, atomRank: 1)
!1345 = !DILocation(line: 571, column: 18, scope: !1306, atomGroup: 463, atomRank: 2)
!1346 = !DILocation(line: 574, column: 24, scope: !1347)
!1347 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 574, column: 13)
!1348 = !DILocation(line: 574, column: 36, scope: !1347)
!1349 = !DILocation(line: 574, column: 23, scope: !1347)
!1350 = !DILocation(line: 574, column: 13, scope: !1347)
!1351 = !DILocation(line: 574, column: 13, scope: !1347, atomGroup: 36, atomRank: 2)
!1352 = !DILocation(line: 574, column: 13, scope: !1347, atomGroup: 36, atomRank: 1)
!1353 = !DILocation(line: 575, column: 25, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !1347, file: !2, line: 574, column: 44)
!1355 = !DILocation(line: 575, column: 37, scope: !1354)
!1356 = !DILocation(line: 575, column: 24, scope: !1354)
!1357 = !DILocation(line: 575, column: 13, scope: !1354)
!1358 = !DILocation(line: 576, column: 13, scope: !1354)
!1359 = !DILocation(line: 576, column: 25, scope: !1354)
!1360 = !DILocation(line: 576, column: 30, scope: !1354)
!1361 = !DILocation(line: 576, column: 30, scope: !1354, atomGroup: 37, atomRank: 2)
!1362 = !DILocation(line: 576, column: 30, scope: !1354, atomGroup: 37, atomRank: 1)
!1363 = !DILocation(line: 577, column: 9, scope: !1354)
!1364 = !DILocation(line: 580, column: 41, scope: !1220)
!1365 = !DILocation(line: 580, column: 47, scope: !1220)
!1366 = !DILocation(line: 580, column: 13, scope: !1220, atomGroup: 39, atomRank: 2)
!1367 = !DILocation(line: 582, column: 40, scope: !1368)
!1368 = distinct !DILexicalBlock(scope: !1369, file: !2, line: 581, column: 33)
!1369 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 581, column: 9)
!1370 = !DILocation(line: 582, column: 40, scope: !1368, atomGroup: 43, atomRank: 2)
!1371 = !DILocation(line: 582, column: 13, scope: !1368)
!1372 = !DILocation(line: 582, column: 38, scope: !1368, atomGroup: 43, atomRank: 1)
!1373 = !DILocation(line: 582, column: 40, scope: !1368, atomGroup: 250, atomRank: 2)
!1374 = !DILocation(line: 582, column: 38, scope: !1368, atomGroup: 250, atomRank: 1)
!1375 = !DILocation(line: 582, column: 52, scope: !1368)
!1376 = !DILocation(line: 582, column: 40, scope: !1368, atomGroup: 254, atomRank: 2)
!1377 = !DILocation(line: 582, column: 38, scope: !1368, atomGroup: 254, atomRank: 1)
!1378 = !DILocation(line: 584, column: 9, scope: !1220)
!1379 = !DILocation(line: 584, column: 21, scope: !1220)
!1380 = !DILocation(line: 584, column: 30, scope: !1220, atomGroup: 46, atomRank: 1)
!1381 = !DILocation(line: 585, column: 24, scope: !1220)
!1382 = !DILocation(line: 585, column: 9, scope: !1220)
!1383 = !DILocation(line: 586, column: 33, scope: !1220)
!1384 = !DILocation(line: 586, column: 45, scope: !1220)
!1385 = !DILocation(line: 586, column: 9, scope: !1220)
!1386 = !DILocation(line: 587, column: 9, scope: !1220)
!1387 = !DILocation(line: 588, column: 33, scope: !1220)
!1388 = !DILocation(line: 588, column: 49, scope: !1220)
!1389 = !DILocation(line: 588, column: 9, scope: !1220)
!1390 = !DILocation(line: 589, column: 15, scope: !1220)
!1391 = !DILocation(line: 589, column: 33, scope: !1220)
!1392 = !DILocation(line: 589, column: 39, scope: !1220)
!1393 = !DILocation(line: 589, column: 56, scope: !1220, atomGroup: 48, atomRank: 2)
!1394 = !DILocation(line: 589, column: 14, scope: !1220, atomGroup: 48, atomRank: 1)
!1395 = !DILocation(line: 589, column: 91, scope: !1220, atomGroup: 49, atomRank: 2)
!1396 = !DILocation(line: 589, column: 77, scope: !1220, atomGroup: 49, atomRank: 1)
!1397 = !DILocation(line: 590, column: 52, scope: !1220)
!1398 = !DILocation(line: 589, column: 77, scope: !1220)
!1399 = !DILocation(line: 589, column: 14, scope: !1220, atomGroup: 47, atomRank: 2)
!1400 = !DILocation(line: 590, column: 9, scope: !1220)
!1401 = !DILocation(line: 592, column: 17, scope: !1402)
!1402 = distinct !DILexicalBlock(scope: !1403, file: !2, line: 591, column: 33)
!1403 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 591, column: 9)
!1404 = !DILocation(line: 592, column: 29, scope: !1402)
!1405 = !DILocation(line: 592, column: 17, scope: !1402, atomGroup: 53, atomRank: 2)
!1406 = !DILocation(line: 593, column: 22, scope: !1407)
!1407 = distinct !DILexicalBlock(scope: !1402, file: !2, line: 593, column: 17)
!1408 = !DILocation(line: 593, column: 19, scope: !1407, atomGroup: 54, atomRank: 2)
!1409 = !DILocation(line: 0, scope: !1407)
!1410 = !DILocation(line: 598, column: 45, scope: !1402)
!1411 = !DILocation(line: 598, column: 57, scope: !1402)
!1412 = !DILocation(line: 598, column: 13, scope: !1402)
!1413 = !DILocation(line: 599, column: 13, scope: !1402)
!1414 = !DILocation(line: 600, column: 45, scope: !1402)
!1415 = !DILocation(line: 600, column: 61, scope: !1402)
!1416 = !DILocation(line: 600, column: 13, scope: !1402)
!1417 = !DILocation(line: 601, column: 19, scope: !1402)
!1418 = !DILocation(line: 601, column: 37, scope: !1402)
!1419 = !DILocation(line: 601, column: 43, scope: !1402)
!1420 = !DILocation(line: 601, column: 60, scope: !1402, atomGroup: 56, atomRank: 2)
!1421 = !DILocation(line: 601, column: 18, scope: !1402, atomGroup: 56, atomRank: 1)
!1422 = !DILocation(line: 601, column: 95, scope: !1402, atomGroup: 57, atomRank: 2)
!1423 = !DILocation(line: 601, column: 81, scope: !1402, atomGroup: 57, atomRank: 1)
!1424 = !DILocation(line: 602, column: 64, scope: !1402)
!1425 = !DILocation(line: 601, column: 81, scope: !1402)
!1426 = !DILocation(line: 601, column: 18, scope: !1402, atomGroup: 55, atomRank: 2)
!1427 = !DILocation(line: 602, column: 13, scope: !1402)
!1428 = !DILocation(line: 592, column: 17, scope: !1402, atomGroup: 438, atomRank: 2)
!1429 = !DILocation(line: 593, column: 19, scope: !1407, atomGroup: 439, atomRank: 2)
!1430 = !DILocation(line: 601, column: 60, scope: !1402, atomGroup: 440, atomRank: 2)
!1431 = !DILocation(line: 601, column: 18, scope: !1402, atomGroup: 440, atomRank: 1)
!1432 = !DILocation(line: 601, column: 95, scope: !1402, atomGroup: 441, atomRank: 2)
!1433 = !DILocation(line: 601, column: 81, scope: !1402, atomGroup: 441, atomRank: 1)
!1434 = !DILocation(line: 601, column: 18, scope: !1402, atomGroup: 442, atomRank: 2)
!1435 = !DILocation(line: 592, column: 17, scope: !1402, atomGroup: 445, atomRank: 2)
!1436 = !DILocation(line: 593, column: 19, scope: !1407, atomGroup: 446, atomRank: 2)
!1437 = !DILocation(line: 601, column: 60, scope: !1402, atomGroup: 447, atomRank: 2)
!1438 = !DILocation(line: 601, column: 18, scope: !1402, atomGroup: 447, atomRank: 1)
!1439 = !DILocation(line: 601, column: 95, scope: !1402, atomGroup: 448, atomRank: 2)
!1440 = !DILocation(line: 601, column: 81, scope: !1402, atomGroup: 448, atomRank: 1)
!1441 = !DILocation(line: 601, column: 18, scope: !1402, atomGroup: 449, atomRank: 2)
!1442 = !DILocation(line: 604, column: 24, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 604, column: 13)
!1444 = !DILocation(line: 604, column: 36, scope: !1443)
!1445 = !DILocation(line: 604, column: 23, scope: !1443)
!1446 = !DILocation(line: 604, column: 13, scope: !1443)
!1447 = !DILocation(line: 604, column: 13, scope: !1443, atomGroup: 60, atomRank: 2)
!1448 = !DILocation(line: 604, column: 43, scope: !1443, atomGroup: 60, atomRank: 1)
!1449 = !DILocation(line: 604, column: 47, scope: !1443)
!1450 = !DILocation(line: 604, column: 55, scope: !1443)
!1451 = !DILocation(line: 604, column: 61, scope: !1443)
!1452 = !DILocation(line: 604, column: 61, scope: !1443, atomGroup: 61, atomRank: 2)
!1453 = !DILocation(line: 604, column: 43, scope: !1443, atomGroup: 61, atomRank: 1)
!1454 = !DILocation(line: 605, column: 25, scope: !1455)
!1455 = distinct !DILexicalBlock(scope: !1443, file: !2, line: 604, column: 67)
!1456 = !DILocation(line: 605, column: 37, scope: !1455)
!1457 = !DILocation(line: 605, column: 24, scope: !1455)
!1458 = !DILocation(line: 605, column: 13, scope: !1455)
!1459 = !DILocation(line: 606, column: 13, scope: !1455)
!1460 = !DILocation(line: 606, column: 25, scope: !1455)
!1461 = !DILocation(line: 606, column: 30, scope: !1455)
!1462 = !DILocation(line: 606, column: 30, scope: !1455, atomGroup: 62, atomRank: 2)
!1463 = !DILocation(line: 606, column: 30, scope: !1455, atomGroup: 62, atomRank: 1)
!1464 = !DILocation(line: 607, column: 9, scope: !1455)
!1465 = !DILocation(line: 610, column: 36, scope: !1466)
!1466 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 610, column: 13)
!1467 = !DILocation(line: 610, column: 23, scope: !1466)
!1468 = !DILocation(line: 610, column: 13, scope: !1466)
!1469 = !DILocation(line: 610, column: 13, scope: !1466, atomGroup: 64, atomRank: 2)
!1470 = !DILocation(line: 610, column: 13, scope: !1466, atomGroup: 64, atomRank: 1)
!1471 = !DILocation(line: 611, column: 25, scope: !1472)
!1472 = distinct !DILexicalBlock(scope: !1466, file: !2, line: 610, column: 44)
!1473 = !DILocation(line: 611, column: 37, scope: !1472)
!1474 = !DILocation(line: 611, column: 24, scope: !1472)
!1475 = !DILocation(line: 611, column: 13, scope: !1472)
!1476 = !DILocation(line: 612, column: 13, scope: !1472)
!1477 = !DILocation(line: 612, column: 25, scope: !1472)
!1478 = !DILocation(line: 612, column: 30, scope: !1472)
!1479 = !DILocation(line: 612, column: 30, scope: !1472, atomGroup: 65, atomRank: 2)
!1480 = !DILocation(line: 612, column: 30, scope: !1472, atomGroup: 65, atomRank: 1)
!1481 = !DILocation(line: 613, column: 9, scope: !1472)
!1482 = !DILocation(line: 616, column: 36, scope: !1483)
!1483 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 616, column: 13)
!1484 = !DILocation(line: 616, column: 23, scope: !1483)
!1485 = !DILocation(line: 616, column: 13, scope: !1483)
!1486 = !DILocation(line: 616, column: 13, scope: !1483, atomGroup: 67, atomRank: 2)
!1487 = !DILocation(line: 616, column: 13, scope: !1483, atomGroup: 67, atomRank: 1)
!1488 = !DILocation(line: 617, column: 25, scope: !1489)
!1489 = distinct !DILexicalBlock(scope: !1483, file: !2, line: 616, column: 44)
!1490 = !DILocation(line: 617, column: 37, scope: !1489)
!1491 = !DILocation(line: 617, column: 24, scope: !1489)
!1492 = !DILocation(line: 617, column: 13, scope: !1489)
!1493 = !DILocation(line: 618, column: 13, scope: !1489)
!1494 = !DILocation(line: 618, column: 25, scope: !1489)
!1495 = !DILocation(line: 618, column: 30, scope: !1489)
!1496 = !DILocation(line: 618, column: 30, scope: !1489, atomGroup: 68, atomRank: 2)
!1497 = !DILocation(line: 618, column: 30, scope: !1489, atomGroup: 68, atomRank: 1)
!1498 = !DILocation(line: 619, column: 9, scope: !1489)
!1499 = !DILocation(line: 622, column: 36, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 622, column: 13)
!1501 = !DILocation(line: 622, column: 23, scope: !1500)
!1502 = !DILocation(line: 622, column: 13, scope: !1500)
!1503 = !DILocation(line: 622, column: 13, scope: !1500, atomGroup: 70, atomRank: 2)
!1504 = !DILocation(line: 622, column: 13, scope: !1500, atomGroup: 70, atomRank: 1)
!1505 = !DILocation(line: 623, column: 25, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1500, file: !2, line: 622, column: 44)
!1507 = !DILocation(line: 623, column: 37, scope: !1506)
!1508 = !DILocation(line: 623, column: 24, scope: !1506)
!1509 = !DILocation(line: 623, column: 13, scope: !1506)
!1510 = !DILocation(line: 624, column: 13, scope: !1506)
!1511 = !DILocation(line: 624, column: 25, scope: !1506)
!1512 = !DILocation(line: 624, column: 30, scope: !1506)
!1513 = !DILocation(line: 624, column: 30, scope: !1506, atomGroup: 71, atomRank: 2)
!1514 = !DILocation(line: 624, column: 30, scope: !1506, atomGroup: 71, atomRank: 1)
!1515 = !DILocation(line: 625, column: 9, scope: !1506)
!1516 = !DILocation(line: 628, column: 36, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 628, column: 13)
!1518 = !DILocation(line: 628, column: 23, scope: !1517)
!1519 = !DILocation(line: 628, column: 13, scope: !1517)
!1520 = !DILocation(line: 628, column: 13, scope: !1517, atomGroup: 73, atomRank: 2)
!1521 = !DILocation(line: 628, column: 13, scope: !1517, atomGroup: 73, atomRank: 1)
!1522 = !DILocation(line: 629, column: 13, scope: !1523)
!1523 = distinct !DILexicalBlock(scope: !1517, file: !2, line: 628, column: 44)
!1524 = !DILocation(line: 629, column: 25, scope: !1523)
!1525 = !DILocation(line: 629, column: 30, scope: !1523)
!1526 = !DILocation(line: 629, column: 30, scope: !1523, atomGroup: 74, atomRank: 2)
!1527 = !DILocation(line: 629, column: 30, scope: !1523, atomGroup: 74, atomRank: 1)
!1528 = !DILocation(line: 630, column: 9, scope: !1523)
!1529 = !DILocation(line: 631, column: 27, scope: !1220)
!1530 = !DILocation(line: 631, column: 50, scope: !1220)
!1531 = !DILocation(line: 631, column: 68, scope: !1220)
!1532 = !DILocation(line: 631, column: 74, scope: !1220)
!1533 = !DILocation(line: 631, column: 44, scope: !1220)
!1534 = !DILocation(line: 631, column: 9, scope: !1220)
!1535 = !DILocation(line: 632, column: 9, scope: !1220)
!1536 = !DILocation(line: 633, column: 9, scope: !1220, atomGroup: 75, atomRank: 1)
!1537 = !DILocation(line: 520, column: 41, scope: !1207, atomGroup: 2, atomRank: 2)
!1538 = !DILocation(line: 635, column: 24, scope: !1220)
!1539 = !DILocation(line: 635, column: 9, scope: !1220)
!1540 = !DILocation(line: 636, column: 24, scope: !1220)
!1541 = !DILocation(line: 636, column: 9, scope: !1220)
!1542 = !DILocation(line: 637, column: 24, scope: !1220)
!1543 = !DILocation(line: 637, column: 9, scope: !1220)
!1544 = !DILocation(line: 638, column: 9, scope: !1220, atomGroup: 76, atomRank: 1)
!1545 = !DILocation(line: 641, column: 9, scope: !1226)
!1546 = !DILocation(line: 641, column: 21, scope: !1226)
!1547 = !DILocation(line: 641, column: 27, scope: !1226, atomGroup: 77, atomRank: 1)
!1548 = !DILocation(line: 642, column: 9, scope: !1549)
!1549 = distinct !DILexicalBlock(scope: !1226, file: !2, line: 641, column: 33)
!1550 = !DILocation(line: 643, column: 24, scope: !1549)
!1551 = !DILocation(line: 643, column: 9, scope: !1549)
!1552 = !DILocation(line: 644, column: 35, scope: !1549)
!1553 = !DILocation(line: 644, column: 47, scope: !1549)
!1554 = !DILocation(line: 644, column: 9, scope: !1549)
!1555 = !DILocation(line: 645, column: 9, scope: !1549)
!1556 = !DILocation(line: 646, column: 41, scope: !1549)
!1557 = !DILocation(line: 646, column: 53, scope: !1549)
!1558 = !DILocation(line: 646, column: 60, scope: !1549)
!1559 = !DILocation(line: 646, column: 90, scope: !1549)
!1560 = !DILocation(line: 646, column: 9, scope: !1549)
!1561 = !DILocation(line: 647, column: 9, scope: !1549)
!1562 = !DILocation(line: 648, column: 9, scope: !1549)
!1563 = !DILocation(line: 648, column: 16, scope: !1549, atomGroup: 78, atomRank: 1)
!1564 = distinct !DIAssignID()
!1565 = !DILocation(line: 649, column: 34, scope: !1549)
!1566 = !DILocation(line: 649, column: 52, scope: !1549)
!1567 = !DILocation(line: 649, column: 32, scope: !1549, atomGroup: 79, atomRank: 2)
!1568 = distinct !DIAssignID()
!1569 = !DILocation(line: 650, column: 38, scope: !1549)
!1570 = !DILocation(line: 650, column: 30, scope: !1549)
!1571 = !DILocation(line: 650, column: 46, scope: !1549)
!1572 = !DILocation(line: 650, column: 44, scope: !1549)
!1573 = !DILocation(line: 650, column: 29, scope: !1549)
!1574 = !DILocation(line: 650, column: 18, scope: !1549, atomGroup: 80, atomRank: 2)
!1575 = !DILocation(line: 650, column: 16, scope: !1549, atomGroup: 80, atomRank: 1)
!1576 = distinct !DIAssignID()
!1577 = !DILocation(line: 651, column: 28, scope: !1549)
!1578 = !DILocation(line: 651, column: 44, scope: !1549)
!1579 = !DILocation(line: 651, column: 42, scope: !1549)
!1580 = !DILocation(line: 651, column: 27, scope: !1549)
!1581 = !DILocation(line: 651, column: 25, scope: !1549, atomGroup: 81, atomRank: 2)
!1582 = !DILocation(line: 651, column: 16, scope: !1549, atomGroup: 81, atomRank: 1)
!1583 = distinct !DIAssignID()
!1584 = !DILocation(line: 652, column: 32, scope: !1549)
!1585 = !DILocation(line: 652, column: 9, scope: !1549)
!1586 = !DILocation(line: 653, column: 9, scope: !1549)
!1587 = !DILocation(line: 654, column: 9, scope: !1549)
!1588 = !DILocation(line: 654, column: 21, scope: !1549)
!1589 = !DILocation(line: 654, column: 27, scope: !1549)
!1590 = !DILocation(line: 654, column: 27, scope: !1549, atomGroup: 82, atomRank: 2)
!1591 = !DILocation(line: 654, column: 27, scope: !1549, atomGroup: 82, atomRank: 1)
!1592 = !DILocation(line: 655, column: 13, scope: !1593)
!1593 = distinct !DILexicalBlock(scope: !1549, file: !2, line: 655, column: 13)
!1594 = !DILocation(line: 655, column: 25, scope: !1593)
!1595 = !DILocation(line: 655, column: 32, scope: !1593, atomGroup: 83, atomRank: 2)
!1596 = !DILocation(line: 655, column: 32, scope: !1593, atomGroup: 83, atomRank: 1)
!1597 = !DILocation(line: 656, column: 32, scope: !1598, atomGroup: 84, atomRank: 1)
!1598 = distinct !DILexicalBlock(scope: !1593, file: !2, line: 655, column: 38)
!1599 = !DILocation(line: 657, column: 9, scope: !1598)
!1600 = !DILocation(line: 659, column: 9, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1225, file: !2, line: 658, column: 40)
!1602 = !DILocation(line: 660, column: 24, scope: !1601)
!1603 = !DILocation(line: 660, column: 9, scope: !1601)
!1604 = !DILocation(line: 661, column: 35, scope: !1601)
!1605 = !DILocation(line: 661, column: 47, scope: !1601)
!1606 = !DILocation(line: 661, column: 9, scope: !1601)
!1607 = !DILocation(line: 662, column: 9, scope: !1601)
!1608 = !DILocation(line: 663, column: 41, scope: !1601)
!1609 = !DILocation(line: 663, column: 53, scope: !1601)
!1610 = !DILocation(line: 663, column: 60, scope: !1601)
!1611 = !DILocation(line: 663, column: 90, scope: !1601)
!1612 = !DILocation(line: 663, column: 9, scope: !1601)
!1613 = !DILocation(line: 664, column: 9, scope: !1601)
!1614 = !DILocation(line: 665, column: 18, scope: !1601, atomGroup: 86, atomRank: 2)
!1615 = !DILocation(line: 665, column: 16, scope: !1601, atomGroup: 86, atomRank: 1)
!1616 = distinct !DIAssignID()
!1617 = !DILocation(line: 666, column: 9, scope: !1601)
!1618 = !DILocation(line: 666, column: 16, scope: !1601, atomGroup: 87, atomRank: 1)
!1619 = distinct !DIAssignID()
!1620 = !DILocation(line: 667, column: 9, scope: !1601)
!1621 = !DILocation(line: 668, column: 9, scope: !1601)
!1622 = !DILocation(line: 669, column: 9, scope: !1601)
!1623 = !DILocation(line: 669, column: 21, scope: !1601)
!1624 = !DILocation(line: 669, column: 27, scope: !1601)
!1625 = !DILocation(line: 669, column: 27, scope: !1601, atomGroup: 88, atomRank: 2)
!1626 = !DILocation(line: 669, column: 27, scope: !1601, atomGroup: 88, atomRank: 1)
!1627 = !DILocation(line: 670, column: 13, scope: !1628)
!1628 = distinct !DILexicalBlock(scope: !1601, file: !2, line: 670, column: 13)
!1629 = !DILocation(line: 670, column: 25, scope: !1628)
!1630 = !DILocation(line: 670, column: 32, scope: !1628, atomGroup: 89, atomRank: 2)
!1631 = !DILocation(line: 670, column: 32, scope: !1628, atomGroup: 89, atomRank: 1)
!1632 = !DILocation(line: 671, column: 32, scope: !1633, atomGroup: 90, atomRank: 1)
!1633 = distinct !DILexicalBlock(scope: !1628, file: !2, line: 670, column: 38)
!1634 = !DILocation(line: 672, column: 9, scope: !1633)
!1635 = !DILocation(line: 674, column: 9, scope: !1223)
!1636 = !DILocation(line: 675, column: 24, scope: !1223)
!1637 = !DILocation(line: 675, column: 9, scope: !1223)
!1638 = !DILocation(line: 676, column: 35, scope: !1223)
!1639 = !DILocation(line: 676, column: 47, scope: !1223)
!1640 = !DILocation(line: 676, column: 9, scope: !1223)
!1641 = !DILocation(line: 677, column: 9, scope: !1223)
!1642 = !DILocation(line: 678, column: 41, scope: !1223)
!1643 = !DILocation(line: 678, column: 53, scope: !1223)
!1644 = !DILocation(line: 678, column: 60, scope: !1223)
!1645 = !DILocation(line: 678, column: 90, scope: !1223)
!1646 = !DILocation(line: 678, column: 9, scope: !1223)
!1647 = !DILocation(line: 679, column: 9, scope: !1223)
!1648 = !DILocation(line: 680, column: 9, scope: !1223)
!1649 = !DILocation(line: 680, column: 16, scope: !1223, atomGroup: 92, atomRank: 1)
!1650 = distinct !DIAssignID()
!1651 = !DILocation(line: 681, column: 34, scope: !1223)
!1652 = !DILocation(line: 681, column: 52, scope: !1223)
!1653 = !DILocation(line: 681, column: 32, scope: !1223, atomGroup: 93, atomRank: 2)
!1654 = distinct !DIAssignID()
!1655 = !DILocation(line: 682, column: 36, scope: !1223)
!1656 = !DILocation(line: 682, column: 28, scope: !1223)
!1657 = !DILocation(line: 682, column: 44, scope: !1223)
!1658 = !DILocation(line: 682, column: 42, scope: !1223)
!1659 = !DILocation(line: 682, column: 27, scope: !1223)
!1660 = !DILocation(line: 682, column: 25, scope: !1223, atomGroup: 94, atomRank: 2)
!1661 = !DILocation(line: 682, column: 16, scope: !1223, atomGroup: 94, atomRank: 1)
!1662 = distinct !DIAssignID()
!1663 = !DILocation(line: 683, column: 28, scope: !1223)
!1664 = !DILocation(line: 683, column: 44, scope: !1223)
!1665 = !DILocation(line: 683, column: 42, scope: !1223)
!1666 = !DILocation(line: 683, column: 27, scope: !1223)
!1667 = !DILocation(line: 683, column: 25, scope: !1223, atomGroup: 95, atomRank: 2)
!1668 = !DILocation(line: 683, column: 16, scope: !1223, atomGroup: 95, atomRank: 1)
!1669 = distinct !DIAssignID()
!1670 = !DILocation(line: 684, column: 32, scope: !1223)
!1671 = !DILocation(line: 684, column: 9, scope: !1223)
!1672 = !DILocation(line: 686, column: 21, scope: !1222)
!1673 = !DILocation(line: 686, column: 39, scope: !1222)
!1674 = !DILocation(line: 686, column: 39, scope: !1222, atomGroup: 96, atomRank: 2)
!1675 = !DILocation(line: 0, scope: !1222)
!1676 = !DILocation(line: 688, column: 47, scope: !1222)
!1677 = !DILocation(line: 688, column: 40, scope: !1222)
!1678 = !DILocation(line: 688, column: 72, scope: !1222)
!1679 = !DILocation(line: 688, column: 65, scope: !1222)
!1680 = !DILocation(line: 688, column: 13, scope: !1222)
!1681 = !DILocation(line: 690, column: 9, scope: !1223)
!1682 = !DILocation(line: 690, column: 21, scope: !1223)
!1683 = !DILocation(line: 690, column: 27, scope: !1223)
!1684 = !DILocation(line: 690, column: 27, scope: !1223, atomGroup: 97, atomRank: 2)
!1685 = !DILocation(line: 690, column: 27, scope: !1223, atomGroup: 97, atomRank: 1)
!1686 = !DILocation(line: 691, column: 13, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1223, file: !2, line: 691, column: 13)
!1688 = !DILocation(line: 691, column: 25, scope: !1687)
!1689 = !DILocation(line: 691, column: 32, scope: !1687, atomGroup: 98, atomRank: 2)
!1690 = !DILocation(line: 691, column: 32, scope: !1687, atomGroup: 98, atomRank: 1)
!1691 = !DILocation(line: 692, column: 32, scope: !1692, atomGroup: 99, atomRank: 1)
!1692 = distinct !DILexicalBlock(scope: !1687, file: !2, line: 691, column: 38)
!1693 = !DILocation(line: 693, column: 9, scope: !1692)
!1694 = !DILocation(line: 695, column: 24, scope: !1695)
!1695 = distinct !DILexicalBlock(scope: !1224, file: !2, line: 694, column: 12)
!1696 = !DILocation(line: 695, column: 9, scope: !1695)
!1697 = !DILocation(line: 697, column: 1, scope: !1207)
!1698 = !DILocation(line: 697, column: 1, scope: !1207, atomGroup: 100, atomRank: 1)
!1699 = !DISubprogram(name: "Mathf_Sin", scope: !1700, file: !1700, line: 13, type: !1701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1700 = !DIFile(filename: "include/sys/mathf.h", directory: "/tmp/bt3")
!1701 = !DISubroutineType(types: !1702)
!1702 = !{!18, !18}
!1703 = distinct !DISubprogram(name: "HudNotice_DrawBandA", scope: !2, file: !2, line: 700, type: !30, scopeLine: 700, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1704, keyInstructions: true)
!1704 = !{!1705, !1706}
!1705 = !DILocalVariable(name: "state", scope: !1703, file: !2, line: 702, type: !13)
!1706 = !DILocalVariable(name: "alpha", scope: !1703, file: !2, line: 703, type: !13)
!1707 = !DILocation(line: 702, column: 15, scope: !1703)
!1708 = !DILocation(line: 702, column: 27, scope: !1703)
!1709 = !DILocation(line: 702, column: 27, scope: !1703, atomGroup: 1, atomRank: 2)
!1710 = !DILocation(line: 0, scope: !1703)
!1711 = !DILocation(line: 703, column: 23, scope: !1703, atomGroup: 3, atomRank: 1)
!1712 = !DILocation(line: 703, column: 60, scope: !1703)
!1713 = !DILocation(line: 703, column: 65, scope: !1703)
!1714 = !DILocation(line: 703, column: 36, scope: !1703)
!1715 = !DILocation(line: 703, column: 15, scope: !1703)
!1716 = !DILocation(line: 704, column: 17, scope: !1703, atomGroup: 5, atomRank: 1)
!1717 = !DILocation(line: 704, column: 9, scope: !1703)
!1718 = !DILocation(line: 703, column: 15, scope: !1703, atomGroup: 2, atomRank: 2)
!1719 = !DILocation(line: 705, column: 9, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1703, file: !2, line: 705, column: 9)
!1721 = !DILocation(line: 705, column: 9, scope: !1720, atomGroup: 6, atomRank: 2)
!1722 = !DILocation(line: 705, column: 9, scope: !1720, atomGroup: 6, atomRank: 1)
!1723 = !DILocation(line: 707, column: 5, scope: !1703)
!1724 = !DILocation(line: 708, column: 5, scope: !1703)
!1725 = !DILocation(line: 709, column: 21, scope: !1703)
!1726 = !DILocation(line: 709, column: 33, scope: !1703)
!1727 = !DILocation(line: 709, column: 20, scope: !1703)
!1728 = !DILocation(line: 709, column: 54, scope: !1703)
!1729 = !DILocation(line: 709, column: 42, scope: !1703)
!1730 = !DILocation(line: 709, column: 5, scope: !1703)
!1731 = !DILocation(line: 710, column: 21, scope: !1703)
!1732 = !DILocation(line: 710, column: 33, scope: !1703)
!1733 = !DILocation(line: 710, column: 20, scope: !1703)
!1734 = !DILocation(line: 710, column: 53, scope: !1703)
!1735 = !DILocation(line: 710, column: 41, scope: !1703)
!1736 = !DILocation(line: 710, column: 5, scope: !1703)
!1737 = !DILocation(line: 711, column: 5, scope: !1703)
!1738 = !DILocation(line: 712, column: 21, scope: !1703)
!1739 = !DILocation(line: 712, column: 33, scope: !1703)
!1740 = !DILocation(line: 712, column: 20, scope: !1703)
!1741 = !DILocation(line: 712, column: 53, scope: !1703)
!1742 = !DILocation(line: 712, column: 41, scope: !1703)
!1743 = !DILocation(line: 712, column: 5, scope: !1703)
!1744 = !DILocation(line: 713, column: 1, scope: !1703)
!1745 = !DILocation(line: 713, column: 1, scope: !1703, atomGroup: 8, atomRank: 1)
!1746 = distinct !DISubprogram(name: "HudNotice_UpdateBandA", scope: !2, file: !2, line: 719, type: !30, scopeLine: 719, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1747, keyInstructions: true)
!1747 = !{!1748, !1750, !1751, !1752, !1753, !1754, !1755, !1756, !1759}
!1748 = !DILocalVariable(name: "ramp", scope: !1746, file: !2, line: 720, type: !1749)
!1749 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !706, size: 32)
!1750 = !DILocalVariable(name: "word", scope: !1746, file: !2, line: 721, type: !289)
!1751 = !DILocalVariable(name: "band", scope: !1746, file: !2, line: 722, type: !289)
!1752 = !DILocalVariable(name: "copy", scope: !1746, file: !2, line: 723, type: !289)
!1753 = !DILocalVariable(name: "done", scope: !1746, file: !2, line: 724, type: !13)
!1754 = !DILocalVariable(name: "v", scope: !1746, file: !2, line: 725, type: !18)
!1755 = !DILocalVariable(name: "one", scope: !1746, file: !2, line: 726, type: !18)
!1756 = !DILocalVariable(name: "__r2l1", scope: !1757, file: !2, line: 778, type: !15)
!1757 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 778, column: 10)
!1758 = distinct !DILexicalBlock(scope: !1746, file: !2, line: 728, column: 32)
!1759 = !DILocalVariable(name: "__r2l2", scope: !1757, file: !2, line: 778, type: !289)
!1760 = !DILocation(line: 720, column: 35, scope: !1746)
!1761 = !DILocation(line: 720, column: 47, scope: !1746, atomGroup: 1, atomRank: 2)
!1762 = !DILocation(line: 0, scope: !1746)
!1763 = !DILocation(line: 721, column: 53, scope: !1746)
!1764 = !DILocation(line: 722, column: 41, scope: !1746, atomGroup: 3, atomRank: 2)
!1765 = !DILocation(line: 723, column: 41, scope: !1746, atomGroup: 4, atomRank: 2)
!1766 = !DILocation(line: 728, column: 25, scope: !1746)
!1767 = !DILocation(line: 728, column: 25, scope: !1746, atomGroup: 5, atomRank: 2)
!1768 = !DILocation(line: 728, column: 5, scope: !1746, atomGroup: 5, atomRank: 1)
!1769 = !DILocation(line: 730, column: 24, scope: !1758)
!1770 = !DILocation(line: 730, column: 9, scope: !1758)
!1771 = !DILocation(line: 731, column: 33, scope: !1758)
!1772 = !DILocation(line: 731, column: 45, scope: !1758)
!1773 = !DILocation(line: 731, column: 9, scope: !1758)
!1774 = !DILocation(line: 732, column: 9, scope: !1758)
!1775 = !DILocation(line: 733, column: 9, scope: !1758)
!1776 = !DILocation(line: 734, column: 24, scope: !1758)
!1777 = !DILocation(line: 734, column: 9, scope: !1758)
!1778 = !DILocation(line: 735, column: 33, scope: !1758)
!1779 = !DILocation(line: 735, column: 45, scope: !1758)
!1780 = !DILocation(line: 735, column: 9, scope: !1758)
!1781 = !DILocation(line: 736, column: 9, scope: !1758)
!1782 = !DILocation(line: 737, column: 9, scope: !1758)
!1783 = !DILocation(line: 738, column: 20, scope: !1758)
!1784 = !DILocation(line: 738, column: 9, scope: !1758)
!1785 = !DILocation(line: 739, column: 9, scope: !1758)
!1786 = !DILocation(line: 739, column: 21, scope: !1758)
!1787 = !DILocation(line: 739, column: 26, scope: !1758)
!1788 = !DILocation(line: 739, column: 26, scope: !1758, atomGroup: 6, atomRank: 2)
!1789 = !DILocation(line: 739, column: 26, scope: !1758, atomGroup: 6, atomRank: 1)
!1790 = !DILocation(line: 743, column: 26, scope: !1758)
!1791 = !DILocation(line: 743, column: 16, scope: !1758, atomGroup: 8, atomRank: 2)
!1792 = !DILocation(line: 744, column: 25, scope: !1758)
!1793 = !DILocation(line: 744, column: 17, scope: !1758, atomGroup: 9, atomRank: 2)
!1794 = !DILocation(line: 745, column: 24, scope: !1758)
!1795 = !DILocation(line: 745, column: 9, scope: !1758)
!1796 = !DILocation(line: 746, column: 9, scope: !1758)
!1797 = !DILocation(line: 747, column: 9, scope: !1758)
!1798 = !DILocation(line: 748, column: 9, scope: !1758)
!1799 = !DILocation(line: 749, column: 38, scope: !1758)
!1800 = !DILocation(line: 749, column: 30, scope: !1758)
!1801 = !DILocation(line: 749, column: 9, scope: !1758)
!1802 = !DILocation(line: 750, column: 13, scope: !1803, atomGroup: 10, atomRank: 2)
!1803 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 750, column: 13)
!1804 = !DILocation(line: 750, column: 13, scope: !1803, atomGroup: 10, atomRank: 1)
!1805 = !DILocation(line: 751, column: 13, scope: !1806)
!1806 = distinct !DILexicalBlock(scope: !1803, file: !2, line: 750, column: 19)
!1807 = !DILocation(line: 752, column: 13, scope: !1806)
!1808 = !DILocation(line: 752, column: 25, scope: !1806)
!1809 = !DILocation(line: 752, column: 30, scope: !1806)
!1810 = !DILocation(line: 752, column: 30, scope: !1806, atomGroup: 11, atomRank: 2)
!1811 = !DILocation(line: 752, column: 30, scope: !1806, atomGroup: 11, atomRank: 1)
!1812 = !DILocation(line: 753, column: 9, scope: !1806)
!1813 = !DILocation(line: 756, column: 26, scope: !1758)
!1814 = !DILocation(line: 756, column: 16, scope: !1758, atomGroup: 13, atomRank: 2)
!1815 = !DILocation(line: 757, column: 19, scope: !1758)
!1816 = !DILocation(line: 757, column: 25, scope: !1758)
!1817 = !DILocation(line: 757, column: 41, scope: !1758, atomGroup: 14, atomRank: 2)
!1818 = !DILocation(line: 758, column: 29, scope: !1758)
!1819 = !DILocation(line: 758, column: 9, scope: !1758)
!1820 = !DILocation(line: 759, column: 44, scope: !1758)
!1821 = !DILocation(line: 759, column: 9, scope: !1758)
!1822 = !DILocation(line: 760, column: 9, scope: !1758)
!1823 = !DILocation(line: 761, column: 13, scope: !1824, atomGroup: 15, atomRank: 2)
!1824 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 761, column: 13)
!1825 = !DILocation(line: 761, column: 13, scope: !1824, atomGroup: 15, atomRank: 1)
!1826 = !DILocation(line: 762, column: 13, scope: !1827)
!1827 = distinct !DILexicalBlock(scope: !1824, file: !2, line: 761, column: 19)
!1828 = !DILocation(line: 763, column: 13, scope: !1827)
!1829 = !DILocation(line: 763, column: 25, scope: !1827)
!1830 = !DILocation(line: 763, column: 30, scope: !1827)
!1831 = !DILocation(line: 763, column: 30, scope: !1827, atomGroup: 16, atomRank: 2)
!1832 = !DILocation(line: 763, column: 30, scope: !1827, atomGroup: 16, atomRank: 1)
!1833 = !DILocation(line: 764, column: 9, scope: !1827)
!1834 = !DILocation(line: 767, column: 23, scope: !1835)
!1835 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 767, column: 13)
!1836 = !DILocation(line: 767, column: 13, scope: !1835)
!1837 = !DILocation(line: 767, column: 13, scope: !1835, atomGroup: 18, atomRank: 2)
!1838 = !DILocation(line: 767, column: 13, scope: !1835, atomGroup: 18, atomRank: 1)
!1839 = !DILocation(line: 768, column: 13, scope: !1840)
!1840 = distinct !DILexicalBlock(scope: !1835, file: !2, line: 767, column: 30)
!1841 = !DILocation(line: 769, column: 13, scope: !1840)
!1842 = !DILocation(line: 769, column: 25, scope: !1840)
!1843 = !DILocation(line: 769, column: 30, scope: !1840)
!1844 = !DILocation(line: 769, column: 30, scope: !1840, atomGroup: 19, atomRank: 2)
!1845 = !DILocation(line: 769, column: 30, scope: !1840, atomGroup: 19, atomRank: 1)
!1846 = !DILocation(line: 770, column: 9, scope: !1840)
!1847 = !DILocation(line: 773, column: 26, scope: !1758)
!1848 = !DILocation(line: 773, column: 16, scope: !1758, atomGroup: 21, atomRank: 2)
!1849 = !DILocation(line: 774, column: 24, scope: !1758)
!1850 = !DILocation(line: 774, column: 9, scope: !1758)
!1851 = !DILocation(line: 775, column: 33, scope: !1758)
!1852 = !DILocation(line: 775, column: 45, scope: !1758)
!1853 = !DILocation(line: 775, column: 9, scope: !1758)
!1854 = !DILocation(line: 776, column: 9, scope: !1758)
!1855 = !DILocation(line: 777, column: 9, scope: !1758)
!1856 = !DILocation(line: 778, column: 55, scope: !1757)
!1857 = !DILocation(line: 778, column: 39, scope: !1757)
!1858 = !DILocation(line: 778, column: 77, scope: !1757, atomGroup: 22, atomRank: 3)
!1859 = !DILocation(line: 778, column: 34, scope: !1757, atomGroup: 22, atomRank: 2)
!1860 = !DILocation(line: 0, scope: !1757)
!1861 = !DILocation(line: 778, column: 170, scope: !1757)
!1862 = !DILocation(line: 778, column: 125, scope: !1757)
!1863 = !DILocation(line: 780, column: 36, scope: !1758)
!1864 = !DILocation(line: 780, column: 20, scope: !1758)
!1865 = !DILocation(line: 780, column: 18, scope: !1758)
!1866 = !DILocation(line: 780, column: 59, scope: !1758, atomGroup: 25, atomRank: 2)
!1867 = !DILocation(line: 781, column: 9, scope: !1758)
!1868 = !DILocation(line: 782, column: 13, scope: !1869, atomGroup: 26, atomRank: 2)
!1869 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 782, column: 13)
!1870 = !DILocation(line: 782, column: 13, scope: !1869, atomGroup: 26, atomRank: 1)
!1871 = !DILocation(line: 783, column: 25, scope: !1872)
!1872 = distinct !DILexicalBlock(scope: !1869, file: !2, line: 782, column: 19)
!1873 = !DILocation(line: 783, column: 37, scope: !1872)
!1874 = !DILocation(line: 783, column: 24, scope: !1872)
!1875 = !DILocation(line: 783, column: 13, scope: !1872)
!1876 = !DILocation(line: 784, column: 13, scope: !1872)
!1877 = !DILocation(line: 784, column: 25, scope: !1872)
!1878 = !DILocation(line: 784, column: 30, scope: !1872)
!1879 = !DILocation(line: 784, column: 30, scope: !1872, atomGroup: 27, atomRank: 2)
!1880 = !DILocation(line: 784, column: 30, scope: !1872, atomGroup: 27, atomRank: 1)
!1881 = !DILocation(line: 785, column: 9, scope: !1872)
!1882 = !DILocation(line: 788, column: 23, scope: !1883)
!1883 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 788, column: 13)
!1884 = !DILocation(line: 788, column: 13, scope: !1883)
!1885 = !DILocation(line: 788, column: 13, scope: !1883, atomGroup: 29, atomRank: 2)
!1886 = !DILocation(line: 788, column: 13, scope: !1883, atomGroup: 29, atomRank: 1)
!1887 = !DILocation(line: 789, column: 13, scope: !1888)
!1888 = distinct !DILexicalBlock(scope: !1883, file: !2, line: 788, column: 30)
!1889 = !DILocation(line: 790, column: 13, scope: !1888)
!1890 = !DILocation(line: 790, column: 25, scope: !1888)
!1891 = !DILocation(line: 790, column: 30, scope: !1888)
!1892 = !DILocation(line: 790, column: 30, scope: !1888, atomGroup: 30, atomRank: 2)
!1893 = !DILocation(line: 790, column: 30, scope: !1888, atomGroup: 30, atomRank: 1)
!1894 = !DILocation(line: 791, column: 9, scope: !1888)
!1895 = !DILocation(line: 794, column: 26, scope: !1758)
!1896 = !DILocation(line: 794, column: 16, scope: !1758, atomGroup: 32, atomRank: 2)
!1897 = !DILocation(line: 795, column: 19, scope: !1758)
!1898 = !DILocation(line: 795, column: 25, scope: !1758)
!1899 = !DILocation(line: 795, column: 41, scope: !1758, atomGroup: 33, atomRank: 2)
!1900 = !DILocation(line: 796, column: 29, scope: !1758)
!1901 = !DILocation(line: 796, column: 9, scope: !1758)
!1902 = !DILocation(line: 797, column: 44, scope: !1758)
!1903 = !DILocation(line: 797, column: 9, scope: !1758)
!1904 = !DILocation(line: 798, column: 9, scope: !1758)
!1905 = !DILocation(line: 799, column: 13, scope: !1906, atomGroup: 34, atomRank: 2)
!1906 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 799, column: 13)
!1907 = !DILocation(line: 799, column: 13, scope: !1906, atomGroup: 34, atomRank: 1)
!1908 = !DILocation(line: 800, column: 13, scope: !1909)
!1909 = distinct !DILexicalBlock(scope: !1906, file: !2, line: 799, column: 19)
!1910 = !DILocation(line: 801, column: 13, scope: !1909)
!1911 = !DILocation(line: 801, column: 25, scope: !1909)
!1912 = !DILocation(line: 801, column: 30, scope: !1909)
!1913 = !DILocation(line: 801, column: 30, scope: !1909, atomGroup: 35, atomRank: 2)
!1914 = !DILocation(line: 801, column: 30, scope: !1909, atomGroup: 35, atomRank: 1)
!1915 = !DILocation(line: 802, column: 9, scope: !1909)
!1916 = !DILocation(line: 805, column: 26, scope: !1758)
!1917 = !DILocation(line: 805, column: 16, scope: !1758, atomGroup: 37, atomRank: 2)
!1918 = !DILocation(line: 806, column: 19, scope: !1758)
!1919 = !DILocation(line: 806, column: 19, scope: !1758, atomGroup: 38, atomRank: 2)
!1920 = !DILocation(line: 807, column: 27, scope: !1758)
!1921 = !DILocation(line: 807, column: 9, scope: !1758)
!1922 = !DILocation(line: 808, column: 9, scope: !1758)
!1923 = !DILocation(line: 809, column: 38, scope: !1758)
!1924 = !DILocation(line: 809, column: 30, scope: !1758)
!1925 = !DILocation(line: 809, column: 9, scope: !1758)
!1926 = !DILocation(line: 810, column: 13, scope: !1927, atomGroup: 39, atomRank: 2)
!1927 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 810, column: 13)
!1928 = !DILocation(line: 810, column: 13, scope: !1927, atomGroup: 39, atomRank: 1)
!1929 = !DILocation(line: 811, column: 13, scope: !1930)
!1930 = distinct !DILexicalBlock(scope: !1927, file: !2, line: 810, column: 19)
!1931 = !DILocation(line: 811, column: 25, scope: !1930)
!1932 = !DILocation(line: 811, column: 30, scope: !1930)
!1933 = !DILocation(line: 811, column: 30, scope: !1930, atomGroup: 40, atomRank: 2)
!1934 = !DILocation(line: 811, column: 30, scope: !1930, atomGroup: 40, atomRank: 1)
!1935 = !DILocation(line: 812, column: 9, scope: !1930)
!1936 = !DILocation(line: 815, column: 24, scope: !1758)
!1937 = !DILocation(line: 815, column: 9, scope: !1758)
!1938 = !DILocation(line: 816, column: 24, scope: !1758)
!1939 = !DILocation(line: 816, column: 9, scope: !1758)
!1940 = !DILocation(line: 817, column: 24, scope: !1758)
!1941 = !DILocation(line: 817, column: 9, scope: !1758)
!1942 = !DILocation(line: 818, column: 9, scope: !1758, atomGroup: 42, atomRank: 1)
!1943 = !DILocation(line: 820, column: 1, scope: !1746, atomGroup: 43, atomRank: 1)
!1944 = distinct !DISubprogram(name: "HudNotice_DrawBandB", scope: !2, file: !2, line: 823, type: !30, scopeLine: 823, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!1945 = !DILocation(line: 824, column: 5, scope: !1944)
!1946 = !DILocation(line: 825, column: 5, scope: !1944)
!1947 = !DILocation(line: 826, column: 21, scope: !1944)
!1948 = !DILocation(line: 826, column: 33, scope: !1944)
!1949 = !DILocation(line: 826, column: 20, scope: !1944)
!1950 = !DILocation(line: 826, column: 54, scope: !1944)
!1951 = !DILocation(line: 826, column: 42, scope: !1944)
!1952 = !DILocation(line: 826, column: 5, scope: !1944)
!1953 = !DILocation(line: 827, column: 21, scope: !1944)
!1954 = !DILocation(line: 827, column: 33, scope: !1944)
!1955 = !DILocation(line: 827, column: 20, scope: !1944)
!1956 = !DILocation(line: 827, column: 53, scope: !1944)
!1957 = !DILocation(line: 827, column: 41, scope: !1944)
!1958 = !DILocation(line: 827, column: 5, scope: !1944)
!1959 = !DILocation(line: 828, column: 5, scope: !1944)
!1960 = !DILocation(line: 829, column: 21, scope: !1944)
!1961 = !DILocation(line: 829, column: 33, scope: !1944)
!1962 = !DILocation(line: 829, column: 20, scope: !1944)
!1963 = !DILocation(line: 829, column: 53, scope: !1944)
!1964 = !DILocation(line: 829, column: 41, scope: !1944)
!1965 = !DILocation(line: 829, column: 5, scope: !1944)
!1966 = !DILocation(line: 830, column: 1, scope: !1944, atomGroup: 1, atomRank: 1)
!1967 = distinct !DISubprogram(name: "HudNotice_UpdateBandB", scope: !2, file: !2, line: 836, type: !30, scopeLine: 836, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1968, keyInstructions: true)
!1968 = !{!1969, !1970, !1971, !1972, !1973, !1974, !1975, !1976, !1979}
!1969 = !DILocalVariable(name: "ramp", scope: !1967, file: !2, line: 837, type: !1749)
!1970 = !DILocalVariable(name: "word", scope: !1967, file: !2, line: 838, type: !289)
!1971 = !DILocalVariable(name: "band", scope: !1967, file: !2, line: 839, type: !289)
!1972 = !DILocalVariable(name: "copy", scope: !1967, file: !2, line: 840, type: !289)
!1973 = !DILocalVariable(name: "done", scope: !1967, file: !2, line: 841, type: !13)
!1974 = !DILocalVariable(name: "v", scope: !1967, file: !2, line: 842, type: !18)
!1975 = !DILocalVariable(name: "one", scope: !1967, file: !2, line: 843, type: !18)
!1976 = !DILocalVariable(name: "__r2l3", scope: !1977, file: !2, line: 895, type: !15)
!1977 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 895, column: 10)
!1978 = distinct !DILexicalBlock(scope: !1967, file: !2, line: 845, column: 32)
!1979 = !DILocalVariable(name: "__r2l4", scope: !1977, file: !2, line: 895, type: !289)
!1980 = !DILocation(line: 837, column: 35, scope: !1967)
!1981 = !DILocation(line: 837, column: 47, scope: !1967, atomGroup: 1, atomRank: 2)
!1982 = !DILocation(line: 0, scope: !1967)
!1983 = !DILocation(line: 838, column: 53, scope: !1967)
!1984 = !DILocation(line: 839, column: 41, scope: !1967, atomGroup: 3, atomRank: 2)
!1985 = !DILocation(line: 840, column: 41, scope: !1967, atomGroup: 4, atomRank: 2)
!1986 = !DILocation(line: 845, column: 25, scope: !1967)
!1987 = !DILocation(line: 845, column: 25, scope: !1967, atomGroup: 5, atomRank: 2)
!1988 = !DILocation(line: 845, column: 5, scope: !1967, atomGroup: 5, atomRank: 1)
!1989 = !DILocation(line: 847, column: 24, scope: !1978)
!1990 = !DILocation(line: 847, column: 9, scope: !1978)
!1991 = !DILocation(line: 848, column: 33, scope: !1978)
!1992 = !DILocation(line: 848, column: 45, scope: !1978)
!1993 = !DILocation(line: 848, column: 9, scope: !1978)
!1994 = !DILocation(line: 849, column: 9, scope: !1978)
!1995 = !DILocation(line: 850, column: 9, scope: !1978)
!1996 = !DILocation(line: 851, column: 24, scope: !1978)
!1997 = !DILocation(line: 851, column: 9, scope: !1978)
!1998 = !DILocation(line: 852, column: 33, scope: !1978)
!1999 = !DILocation(line: 852, column: 45, scope: !1978)
!2000 = !DILocation(line: 852, column: 9, scope: !1978)
!2001 = !DILocation(line: 853, column: 9, scope: !1978)
!2002 = !DILocation(line: 854, column: 9, scope: !1978)
!2003 = !DILocation(line: 855, column: 20, scope: !1978)
!2004 = !DILocation(line: 855, column: 9, scope: !1978)
!2005 = !DILocation(line: 856, column: 9, scope: !1978)
!2006 = !DILocation(line: 856, column: 21, scope: !1978)
!2007 = !DILocation(line: 856, column: 26, scope: !1978)
!2008 = !DILocation(line: 856, column: 26, scope: !1978, atomGroup: 6, atomRank: 2)
!2009 = !DILocation(line: 856, column: 26, scope: !1978, atomGroup: 6, atomRank: 1)
!2010 = !DILocation(line: 860, column: 26, scope: !1978)
!2011 = !DILocation(line: 860, column: 16, scope: !1978, atomGroup: 8, atomRank: 2)
!2012 = !DILocation(line: 861, column: 25, scope: !1978)
!2013 = !DILocation(line: 861, column: 17, scope: !1978, atomGroup: 9, atomRank: 2)
!2014 = !DILocation(line: 862, column: 24, scope: !1978)
!2015 = !DILocation(line: 862, column: 9, scope: !1978)
!2016 = !DILocation(line: 863, column: 9, scope: !1978)
!2017 = !DILocation(line: 864, column: 9, scope: !1978)
!2018 = !DILocation(line: 865, column: 9, scope: !1978)
!2019 = !DILocation(line: 866, column: 38, scope: !1978)
!2020 = !DILocation(line: 866, column: 30, scope: !1978)
!2021 = !DILocation(line: 866, column: 9, scope: !1978)
!2022 = !DILocation(line: 867, column: 13, scope: !2023, atomGroup: 10, atomRank: 2)
!2023 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 867, column: 13)
!2024 = !DILocation(line: 867, column: 13, scope: !2023, atomGroup: 10, atomRank: 1)
!2025 = !DILocation(line: 868, column: 13, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !2023, file: !2, line: 867, column: 19)
!2027 = !DILocation(line: 869, column: 13, scope: !2026)
!2028 = !DILocation(line: 869, column: 25, scope: !2026)
!2029 = !DILocation(line: 869, column: 30, scope: !2026)
!2030 = !DILocation(line: 869, column: 30, scope: !2026, atomGroup: 11, atomRank: 2)
!2031 = !DILocation(line: 869, column: 30, scope: !2026, atomGroup: 11, atomRank: 1)
!2032 = !DILocation(line: 870, column: 9, scope: !2026)
!2033 = !DILocation(line: 873, column: 26, scope: !1978)
!2034 = !DILocation(line: 873, column: 16, scope: !1978, atomGroup: 13, atomRank: 2)
!2035 = !DILocation(line: 874, column: 19, scope: !1978)
!2036 = !DILocation(line: 874, column: 25, scope: !1978)
!2037 = !DILocation(line: 874, column: 41, scope: !1978, atomGroup: 14, atomRank: 2)
!2038 = !DILocation(line: 875, column: 29, scope: !1978)
!2039 = !DILocation(line: 875, column: 9, scope: !1978)
!2040 = !DILocation(line: 876, column: 44, scope: !1978)
!2041 = !DILocation(line: 876, column: 9, scope: !1978)
!2042 = !DILocation(line: 877, column: 9, scope: !1978)
!2043 = !DILocation(line: 878, column: 13, scope: !2044, atomGroup: 15, atomRank: 2)
!2044 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 878, column: 13)
!2045 = !DILocation(line: 878, column: 13, scope: !2044, atomGroup: 15, atomRank: 1)
!2046 = !DILocation(line: 879, column: 13, scope: !2047)
!2047 = distinct !DILexicalBlock(scope: !2044, file: !2, line: 878, column: 19)
!2048 = !DILocation(line: 880, column: 13, scope: !2047)
!2049 = !DILocation(line: 880, column: 25, scope: !2047)
!2050 = !DILocation(line: 880, column: 30, scope: !2047)
!2051 = !DILocation(line: 880, column: 30, scope: !2047, atomGroup: 16, atomRank: 2)
!2052 = !DILocation(line: 880, column: 30, scope: !2047, atomGroup: 16, atomRank: 1)
!2053 = !DILocation(line: 881, column: 9, scope: !2047)
!2054 = !DILocation(line: 884, column: 23, scope: !2055)
!2055 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 884, column: 13)
!2056 = !DILocation(line: 884, column: 13, scope: !2055)
!2057 = !DILocation(line: 884, column: 13, scope: !2055, atomGroup: 18, atomRank: 2)
!2058 = !DILocation(line: 884, column: 13, scope: !2055, atomGroup: 18, atomRank: 1)
!2059 = !DILocation(line: 885, column: 13, scope: !2060)
!2060 = distinct !DILexicalBlock(scope: !2055, file: !2, line: 884, column: 30)
!2061 = !DILocation(line: 886, column: 13, scope: !2060)
!2062 = !DILocation(line: 886, column: 25, scope: !2060)
!2063 = !DILocation(line: 886, column: 30, scope: !2060)
!2064 = !DILocation(line: 886, column: 30, scope: !2060, atomGroup: 19, atomRank: 2)
!2065 = !DILocation(line: 886, column: 30, scope: !2060, atomGroup: 19, atomRank: 1)
!2066 = !DILocation(line: 887, column: 9, scope: !2060)
!2067 = !DILocation(line: 890, column: 26, scope: !1978)
!2068 = !DILocation(line: 890, column: 16, scope: !1978, atomGroup: 21, atomRank: 2)
!2069 = !DILocation(line: 891, column: 24, scope: !1978)
!2070 = !DILocation(line: 891, column: 9, scope: !1978)
!2071 = !DILocation(line: 892, column: 33, scope: !1978)
!2072 = !DILocation(line: 892, column: 45, scope: !1978)
!2073 = !DILocation(line: 892, column: 9, scope: !1978)
!2074 = !DILocation(line: 893, column: 9, scope: !1978)
!2075 = !DILocation(line: 894, column: 9, scope: !1978)
!2076 = !DILocation(line: 895, column: 55, scope: !1977)
!2077 = !DILocation(line: 895, column: 39, scope: !1977)
!2078 = !DILocation(line: 895, column: 77, scope: !1977, atomGroup: 22, atomRank: 3)
!2079 = !DILocation(line: 895, column: 34, scope: !1977, atomGroup: 22, atomRank: 2)
!2080 = !DILocation(line: 0, scope: !1977)
!2081 = !DILocation(line: 895, column: 170, scope: !1977)
!2082 = !DILocation(line: 895, column: 125, scope: !1977)
!2083 = !DILocation(line: 897, column: 36, scope: !1978)
!2084 = !DILocation(line: 897, column: 20, scope: !1978)
!2085 = !DILocation(line: 897, column: 18, scope: !1978)
!2086 = !DILocation(line: 897, column: 59, scope: !1978, atomGroup: 25, atomRank: 2)
!2087 = !DILocation(line: 898, column: 9, scope: !1978)
!2088 = !DILocation(line: 899, column: 13, scope: !2089, atomGroup: 26, atomRank: 2)
!2089 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 899, column: 13)
!2090 = !DILocation(line: 899, column: 13, scope: !2089, atomGroup: 26, atomRank: 1)
!2091 = !DILocation(line: 900, column: 25, scope: !2092)
!2092 = distinct !DILexicalBlock(scope: !2089, file: !2, line: 899, column: 19)
!2093 = !DILocation(line: 900, column: 37, scope: !2092)
!2094 = !DILocation(line: 900, column: 24, scope: !2092)
!2095 = !DILocation(line: 900, column: 13, scope: !2092)
!2096 = !DILocation(line: 901, column: 13, scope: !2092)
!2097 = !DILocation(line: 901, column: 25, scope: !2092)
!2098 = !DILocation(line: 901, column: 30, scope: !2092)
!2099 = !DILocation(line: 901, column: 30, scope: !2092, atomGroup: 27, atomRank: 2)
!2100 = !DILocation(line: 901, column: 30, scope: !2092, atomGroup: 27, atomRank: 1)
!2101 = !DILocation(line: 902, column: 9, scope: !2092)
!2102 = !DILocation(line: 905, column: 23, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 905, column: 13)
!2104 = !DILocation(line: 905, column: 13, scope: !2103)
!2105 = !DILocation(line: 905, column: 13, scope: !2103, atomGroup: 29, atomRank: 2)
!2106 = !DILocation(line: 905, column: 13, scope: !2103, atomGroup: 29, atomRank: 1)
!2107 = !DILocation(line: 906, column: 13, scope: !2108)
!2108 = distinct !DILexicalBlock(scope: !2103, file: !2, line: 905, column: 30)
!2109 = !DILocation(line: 907, column: 13, scope: !2108)
!2110 = !DILocation(line: 907, column: 25, scope: !2108)
!2111 = !DILocation(line: 907, column: 30, scope: !2108)
!2112 = !DILocation(line: 907, column: 30, scope: !2108, atomGroup: 30, atomRank: 2)
!2113 = !DILocation(line: 907, column: 30, scope: !2108, atomGroup: 30, atomRank: 1)
!2114 = !DILocation(line: 908, column: 9, scope: !2108)
!2115 = !DILocation(line: 911, column: 26, scope: !1978)
!2116 = !DILocation(line: 911, column: 16, scope: !1978, atomGroup: 32, atomRank: 2)
!2117 = !DILocation(line: 912, column: 19, scope: !1978)
!2118 = !DILocation(line: 912, column: 25, scope: !1978)
!2119 = !DILocation(line: 912, column: 41, scope: !1978, atomGroup: 33, atomRank: 2)
!2120 = !DILocation(line: 913, column: 29, scope: !1978)
!2121 = !DILocation(line: 913, column: 9, scope: !1978)
!2122 = !DILocation(line: 914, column: 44, scope: !1978)
!2123 = !DILocation(line: 914, column: 9, scope: !1978)
!2124 = !DILocation(line: 915, column: 9, scope: !1978)
!2125 = !DILocation(line: 916, column: 13, scope: !2126, atomGroup: 34, atomRank: 2)
!2126 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 916, column: 13)
!2127 = !DILocation(line: 916, column: 13, scope: !2126, atomGroup: 34, atomRank: 1)
!2128 = !DILocation(line: 917, column: 13, scope: !2129)
!2129 = distinct !DILexicalBlock(scope: !2126, file: !2, line: 916, column: 19)
!2130 = !DILocation(line: 918, column: 13, scope: !2129)
!2131 = !DILocation(line: 918, column: 25, scope: !2129)
!2132 = !DILocation(line: 918, column: 30, scope: !2129)
!2133 = !DILocation(line: 918, column: 30, scope: !2129, atomGroup: 35, atomRank: 2)
!2134 = !DILocation(line: 918, column: 30, scope: !2129, atomGroup: 35, atomRank: 1)
!2135 = !DILocation(line: 919, column: 9, scope: !2129)
!2136 = !DILocation(line: 922, column: 26, scope: !1978)
!2137 = !DILocation(line: 922, column: 16, scope: !1978, atomGroup: 37, atomRank: 2)
!2138 = !DILocation(line: 923, column: 19, scope: !1978)
!2139 = !DILocation(line: 923, column: 19, scope: !1978, atomGroup: 38, atomRank: 2)
!2140 = !DILocation(line: 924, column: 27, scope: !1978)
!2141 = !DILocation(line: 924, column: 9, scope: !1978)
!2142 = !DILocation(line: 925, column: 9, scope: !1978)
!2143 = !DILocation(line: 926, column: 38, scope: !1978)
!2144 = !DILocation(line: 926, column: 30, scope: !1978)
!2145 = !DILocation(line: 926, column: 9, scope: !1978)
!2146 = !DILocation(line: 927, column: 13, scope: !2147, atomGroup: 39, atomRank: 2)
!2147 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 927, column: 13)
!2148 = !DILocation(line: 927, column: 13, scope: !2147, atomGroup: 39, atomRank: 1)
!2149 = !DILocation(line: 928, column: 13, scope: !2150)
!2150 = distinct !DILexicalBlock(scope: !2147, file: !2, line: 927, column: 19)
!2151 = !DILocation(line: 928, column: 25, scope: !2150)
!2152 = !DILocation(line: 928, column: 30, scope: !2150)
!2153 = !DILocation(line: 928, column: 30, scope: !2150, atomGroup: 40, atomRank: 2)
!2154 = !DILocation(line: 928, column: 30, scope: !2150, atomGroup: 40, atomRank: 1)
!2155 = !DILocation(line: 929, column: 9, scope: !2150)
!2156 = !DILocation(line: 932, column: 24, scope: !1978)
!2157 = !DILocation(line: 932, column: 9, scope: !1978)
!2158 = !DILocation(line: 933, column: 24, scope: !1978)
!2159 = !DILocation(line: 933, column: 9, scope: !1978)
!2160 = !DILocation(line: 934, column: 24, scope: !1978)
!2161 = !DILocation(line: 934, column: 9, scope: !1978)
!2162 = !DILocation(line: 935, column: 9, scope: !1978, atomGroup: 42, atomRank: 1)
!2163 = !DILocation(line: 937, column: 1, scope: !1967, atomGroup: 43, atomRank: 1)
!2164 = distinct !DISubprogram(name: "HudNotice_UpdateSpinA", scope: !2, file: !2, line: 943, type: !271, scopeLine: 943, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2165, keyInstructions: true)
!2165 = !{!2166, !2167, !2168, !2169, !2170, !2171, !2172, !2173, !2174, !2177}
!2166 = !DILocalVariable(name: "node", arg: 1, scope: !2164, file: !2, line: 943, type: !273)
!2167 = !DILocalVariable(name: "ramp", scope: !2164, file: !2, line: 944, type: !1749)
!2168 = !DILocalVariable(name: "word", scope: !2164, file: !2, line: 945, type: !289)
!2169 = !DILocalVariable(name: "streak", scope: !2164, file: !2, line: 946, type: !289)
!2170 = !DILocalVariable(name: "rot", scope: !2164, file: !2, line: 947, type: !18)
!2171 = !DILocalVariable(name: "done", scope: !2164, file: !2, line: 948, type: !13)
!2172 = !DILocalVariable(name: "v", scope: !2164, file: !2, line: 949, type: !18)
!2173 = !DILocalVariable(name: "one", scope: !2164, file: !2, line: 950, type: !18)
!2174 = !DILocalVariable(name: "__r2l5", scope: !2175, file: !2, line: 992, type: !15)
!2175 = distinct !DILexicalBlock(scope: !2176, file: !2, line: 992, column: 10)
!2176 = distinct !DILexicalBlock(scope: !2164, file: !2, line: 952, column: 32)
!2177 = !DILocalVariable(name: "__r2l6", scope: !2175, file: !2, line: 992, type: !289)
!2178 = !DILocation(line: 0, scope: !2164)
!2179 = !DILocation(line: 944, column: 35, scope: !2164)
!2180 = !DILocation(line: 944, column: 47, scope: !2164, atomGroup: 1, atomRank: 2)
!2181 = !DILocation(line: 945, column: 53, scope: !2164)
!2182 = !DILocation(line: 952, column: 25, scope: !2164)
!2183 = !DILocation(line: 952, column: 25, scope: !2164, atomGroup: 5, atomRank: 2)
!2184 = !DILocation(line: 952, column: 5, scope: !2164, atomGroup: 5, atomRank: 1)
!2185 = !DILocation(line: 954, column: 24, scope: !2176)
!2186 = !DILocation(line: 954, column: 9, scope: !2176)
!2187 = !DILocation(line: 955, column: 33, scope: !2176)
!2188 = !DILocation(line: 955, column: 45, scope: !2176)
!2189 = !DILocation(line: 955, column: 9, scope: !2176)
!2190 = !DILocation(line: 956, column: 9, scope: !2176)
!2191 = !DILocation(line: 957, column: 9, scope: !2176)
!2192 = !DILocation(line: 958, column: 20, scope: !2176)
!2193 = !DILocation(line: 958, column: 9, scope: !2176)
!2194 = !DILocation(line: 959, column: 9, scope: !2176)
!2195 = !DILocation(line: 959, column: 21, scope: !2176)
!2196 = !DILocation(line: 959, column: 26, scope: !2176)
!2197 = !DILocation(line: 959, column: 26, scope: !2176, atomGroup: 6, atomRank: 2)
!2198 = !DILocation(line: 959, column: 26, scope: !2176, atomGroup: 6, atomRank: 1)
!2199 = !DILocation(line: 962, column: 26, scope: !2176)
!2200 = !DILocation(line: 962, column: 16, scope: !2176, atomGroup: 7, atomRank: 2)
!2201 = !DILocation(line: 963, column: 31, scope: !2176)
!2202 = !DILocation(line: 963, column: 15, scope: !2176)
!2203 = !DILocation(line: 963, column: 53, scope: !2176)
!2204 = !DILocation(line: 963, column: 69, scope: !2176, atomGroup: 8, atomRank: 2)
!2205 = !DILocation(line: 964, column: 20, scope: !2176, atomGroup: 284, atomRank: 1)
!2206 = !DILocation(line: 964, column: 9, scope: !2176, atomGroup: 285, atomRank: 1)
!2207 = !DILocation(line: 965, column: 17, scope: !2208, atomGroup: 11, atomRank: 2)
!2208 = distinct !DILexicalBlock(scope: !2176, file: !2, line: 964, column: 37)
!2209 = !DILocation(line: 964, column: 20, scope: !2176, atomGroup: 9, atomRank: 1)
!2210 = !DILocation(line: 964, column: 9, scope: !2176, atomGroup: 10, atomRank: 1)
!2211 = distinct !{!2211, !2212, !2213}
!2212 = !DILocation(line: 964, column: 9, scope: !2176)
!2213 = !DILocation(line: 966, column: 9, scope: !2176)
!2214 = !DILocation(line: 0, scope: !2176)
!2215 = !DILocation(line: 967, column: 27, scope: !2176)
!2216 = !DILocation(line: 967, column: 33, scope: !2176)
!2217 = !DILocation(line: 967, column: 45, scope: !2176)
!2218 = !DILocation(line: 967, column: 9, scope: !2176)
!2219 = !DILocation(line: 968, column: 9, scope: !2176)
!2220 = !DILocation(line: 969, column: 9, scope: !2176)
!2221 = !DILocation(line: 970, column: 45, scope: !2176)
!2222 = !DILocation(line: 970, column: 29, scope: !2176)
!2223 = !DILocation(line: 970, column: 27, scope: !2176, atomGroup: 12, atomRank: 2)
!2224 = !DILocation(line: 971, column: 59, scope: !2176)
!2225 = !DILocation(line: 971, column: 52, scope: !2176)
!2226 = !DILocation(line: 971, column: 9, scope: !2176)
!2227 = !DILocation(line: 973, column: 29, scope: !2176)
!2228 = !DILocation(line: 973, column: 13, scope: !2176)
!2229 = !DILocation(line: 973, column: 51, scope: !2176, atomGroup: 14, atomRank: 2)
!2230 = !DILocation(line: 974, column: 9, scope: !2176)
!2231 = !DILocation(line: 975, column: 13, scope: !2232, atomGroup: 15, atomRank: 2)
!2232 = distinct !DILexicalBlock(scope: !2176, file: !2, line: 975, column: 13)
!2233 = !DILocation(line: 975, column: 13, scope: !2232, atomGroup: 15, atomRank: 1)
!2234 = !DILocation(line: 976, column: 13, scope: !2235)
!2235 = distinct !DILexicalBlock(scope: !2232, file: !2, line: 975, column: 19)
!2236 = !DILocation(line: 979, column: 9, scope: !2235)
!2237 = !DILocation(line: 982, column: 23, scope: !2238)
!2238 = distinct !DILexicalBlock(scope: !2176, file: !2, line: 982, column: 13)
!2239 = !DILocation(line: 982, column: 13, scope: !2238)
!2240 = !DILocation(line: 982, column: 13, scope: !2238, atomGroup: 19, atomRank: 2)
!2241 = !DILocation(line: 982, column: 13, scope: !2238, atomGroup: 19, atomRank: 1)
!2242 = !DILocation(line: 983, column: 13, scope: !2243)
!2243 = distinct !DILexicalBlock(scope: !2238, file: !2, line: 982, column: 30)
!2244 = !DILocation(line: 985, column: 9, scope: !2243)
!2245 = !DILocation(line: 988, column: 26, scope: !2176)
!2246 = !DILocation(line: 988, column: 16, scope: !2176, atomGroup: 22, atomRank: 2)
!2247 = !DILocation(line: 989, column: 27, scope: !2176)
!2248 = !DILocation(line: 989, column: 33, scope: !2176)
!2249 = !DILocation(line: 989, column: 45, scope: !2176)
!2250 = !DILocation(line: 989, column: 9, scope: !2176)
!2251 = !DILocation(line: 990, column: 9, scope: !2176)
!2252 = !DILocation(line: 991, column: 9, scope: !2176)
!2253 = !DILocation(line: 992, column: 55, scope: !2175)
!2254 = !DILocation(line: 992, column: 39, scope: !2175)
!2255 = !DILocation(line: 992, column: 77, scope: !2175, atomGroup: 23, atomRank: 3)
!2256 = !DILocation(line: 992, column: 34, scope: !2175, atomGroup: 23, atomRank: 2)
!2257 = !DILocation(line: 0, scope: !2175)
!2258 = !DILocation(line: 992, column: 170, scope: !2175)
!2259 = !DILocation(line: 992, column: 125, scope: !2175)
!2260 = !DILocation(line: 993, column: 45, scope: !2176)
!2261 = !DILocation(line: 993, column: 29, scope: !2176)
!2262 = !DILocation(line: 993, column: 27, scope: !2176, atomGroup: 25, atomRank: 2)
!2263 = !DILocation(line: 994, column: 9, scope: !2176)
!2264 = !DILocation(line: 995, column: 13, scope: !2265, atomGroup: 26, atomRank: 2)
!2265 = distinct !DILexicalBlock(scope: !2176, file: !2, line: 995, column: 13)
!2266 = !DILocation(line: 995, column: 13, scope: !2265, atomGroup: 26, atomRank: 1)
!2267 = !DILocation(line: 996, column: 19, scope: !2268)
!2268 = distinct !DILexicalBlock(scope: !2265, file: !2, line: 995, column: 19)
!2269 = !DILocation(line: 996, column: 21, scope: !2268, atomGroup: 27, atomRank: 1)
!2270 = !DILocation(line: 998, column: 9, scope: !2268)
!2271 = !DILocation(line: 946, column: 43, scope: !2164, atomGroup: 3, atomRank: 2)
!2272 = !DILocation(line: 1001, column: 24, scope: !2176)
!2273 = !DILocation(line: 1001, column: 9, scope: !2176)
!2274 = !DILocation(line: 1002, column: 24, scope: !2176)
!2275 = !DILocation(line: 1002, column: 9, scope: !2176)
!2276 = !DILocation(line: 1003, column: 9, scope: !2176, atomGroup: 30, atomRank: 1)
!2277 = !DILocation(line: 1005, column: 5, scope: !2164)
!2278 = !DILocation(line: 1006, column: 1, scope: !2164)
!2279 = !DILocation(line: 1006, column: 1, scope: !2164, atomGroup: 31, atomRank: 1)
!2280 = distinct !DISubprogram(name: "HudNotice_UpdateSpinB", scope: !2, file: !2, line: 1012, type: !271, scopeLine: 1012, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2281, keyInstructions: true)
!2281 = !{!2282, !2283, !2284, !2285, !2286, !2287, !2288, !2289, !2290, !2293}
!2282 = !DILocalVariable(name: "node", arg: 1, scope: !2280, file: !2, line: 1012, type: !273)
!2283 = !DILocalVariable(name: "ramp", scope: !2280, file: !2, line: 1013, type: !1749)
!2284 = !DILocalVariable(name: "word", scope: !2280, file: !2, line: 1014, type: !289)
!2285 = !DILocalVariable(name: "streak", scope: !2280, file: !2, line: 1015, type: !289)
!2286 = !DILocalVariable(name: "rot", scope: !2280, file: !2, line: 1016, type: !18)
!2287 = !DILocalVariable(name: "done", scope: !2280, file: !2, line: 1017, type: !13)
!2288 = !DILocalVariable(name: "v", scope: !2280, file: !2, line: 1018, type: !18)
!2289 = !DILocalVariable(name: "one", scope: !2280, file: !2, line: 1019, type: !18)
!2290 = !DILocalVariable(name: "__r2l7", scope: !2291, file: !2, line: 1061, type: !15)
!2291 = distinct !DILexicalBlock(scope: !2292, file: !2, line: 1061, column: 10)
!2292 = distinct !DILexicalBlock(scope: !2280, file: !2, line: 1021, column: 32)
!2293 = !DILocalVariable(name: "__r2l8", scope: !2291, file: !2, line: 1061, type: !289)
!2294 = !DILocation(line: 0, scope: !2280)
!2295 = !DILocation(line: 1013, column: 35, scope: !2280)
!2296 = !DILocation(line: 1013, column: 47, scope: !2280, atomGroup: 1, atomRank: 2)
!2297 = !DILocation(line: 1014, column: 53, scope: !2280)
!2298 = !DILocation(line: 1021, column: 25, scope: !2280)
!2299 = !DILocation(line: 1021, column: 25, scope: !2280, atomGroup: 5, atomRank: 2)
!2300 = !DILocation(line: 1021, column: 5, scope: !2280, atomGroup: 5, atomRank: 1)
!2301 = !DILocation(line: 1023, column: 24, scope: !2292)
!2302 = !DILocation(line: 1023, column: 9, scope: !2292)
!2303 = !DILocation(line: 1024, column: 33, scope: !2292)
!2304 = !DILocation(line: 1024, column: 45, scope: !2292)
!2305 = !DILocation(line: 1024, column: 9, scope: !2292)
!2306 = !DILocation(line: 1025, column: 9, scope: !2292)
!2307 = !DILocation(line: 1026, column: 9, scope: !2292)
!2308 = !DILocation(line: 1027, column: 20, scope: !2292)
!2309 = !DILocation(line: 1027, column: 9, scope: !2292)
!2310 = !DILocation(line: 1028, column: 9, scope: !2292)
!2311 = !DILocation(line: 1028, column: 21, scope: !2292)
!2312 = !DILocation(line: 1028, column: 26, scope: !2292)
!2313 = !DILocation(line: 1028, column: 26, scope: !2292, atomGroup: 6, atomRank: 2)
!2314 = !DILocation(line: 1028, column: 26, scope: !2292, atomGroup: 6, atomRank: 1)
!2315 = !DILocation(line: 1031, column: 26, scope: !2292)
!2316 = !DILocation(line: 1031, column: 16, scope: !2292, atomGroup: 7, atomRank: 2)
!2317 = !DILocation(line: 1032, column: 31, scope: !2292)
!2318 = !DILocation(line: 1032, column: 15, scope: !2292)
!2319 = !DILocation(line: 1032, column: 53, scope: !2292)
!2320 = !DILocation(line: 1032, column: 69, scope: !2292, atomGroup: 8, atomRank: 2)
!2321 = !DILocation(line: 1033, column: 20, scope: !2292, atomGroup: 286, atomRank: 1)
!2322 = !DILocation(line: 1033, column: 9, scope: !2292, atomGroup: 287, atomRank: 1)
!2323 = !DILocation(line: 1034, column: 17, scope: !2324, atomGroup: 11, atomRank: 2)
!2324 = distinct !DILexicalBlock(scope: !2292, file: !2, line: 1033, column: 37)
!2325 = !DILocation(line: 1033, column: 20, scope: !2292, atomGroup: 9, atomRank: 1)
!2326 = !DILocation(line: 1033, column: 9, scope: !2292, atomGroup: 10, atomRank: 1)
!2327 = distinct !{!2327, !2328, !2329}
!2328 = !DILocation(line: 1033, column: 9, scope: !2292)
!2329 = !DILocation(line: 1035, column: 9, scope: !2292)
!2330 = !DILocation(line: 0, scope: !2292)
!2331 = !DILocation(line: 1036, column: 27, scope: !2292)
!2332 = !DILocation(line: 1036, column: 33, scope: !2292)
!2333 = !DILocation(line: 1036, column: 45, scope: !2292)
!2334 = !DILocation(line: 1036, column: 9, scope: !2292)
!2335 = !DILocation(line: 1037, column: 9, scope: !2292)
!2336 = !DILocation(line: 1038, column: 9, scope: !2292)
!2337 = !DILocation(line: 1039, column: 45, scope: !2292)
!2338 = !DILocation(line: 1039, column: 29, scope: !2292)
!2339 = !DILocation(line: 1039, column: 27, scope: !2292, atomGroup: 12, atomRank: 2)
!2340 = !DILocation(line: 1040, column: 59, scope: !2292)
!2341 = !DILocation(line: 1040, column: 52, scope: !2292)
!2342 = !DILocation(line: 1040, column: 9, scope: !2292)
!2343 = !DILocation(line: 1042, column: 29, scope: !2292)
!2344 = !DILocation(line: 1042, column: 13, scope: !2292)
!2345 = !DILocation(line: 1042, column: 51, scope: !2292, atomGroup: 14, atomRank: 2)
!2346 = !DILocation(line: 1043, column: 9, scope: !2292)
!2347 = !DILocation(line: 1044, column: 13, scope: !2348, atomGroup: 15, atomRank: 2)
!2348 = distinct !DILexicalBlock(scope: !2292, file: !2, line: 1044, column: 13)
!2349 = !DILocation(line: 1044, column: 13, scope: !2348, atomGroup: 15, atomRank: 1)
!2350 = !DILocation(line: 1045, column: 13, scope: !2351)
!2351 = distinct !DILexicalBlock(scope: !2348, file: !2, line: 1044, column: 19)
!2352 = !DILocation(line: 1048, column: 9, scope: !2351)
!2353 = !DILocation(line: 1051, column: 23, scope: !2354)
!2354 = distinct !DILexicalBlock(scope: !2292, file: !2, line: 1051, column: 13)
!2355 = !DILocation(line: 1051, column: 13, scope: !2354)
!2356 = !DILocation(line: 1051, column: 13, scope: !2354, atomGroup: 19, atomRank: 2)
!2357 = !DILocation(line: 1051, column: 13, scope: !2354, atomGroup: 19, atomRank: 1)
!2358 = !DILocation(line: 1052, column: 13, scope: !2359)
!2359 = distinct !DILexicalBlock(scope: !2354, file: !2, line: 1051, column: 30)
!2360 = !DILocation(line: 1054, column: 9, scope: !2359)
!2361 = !DILocation(line: 1057, column: 26, scope: !2292)
!2362 = !DILocation(line: 1057, column: 16, scope: !2292, atomGroup: 22, atomRank: 2)
!2363 = !DILocation(line: 1058, column: 27, scope: !2292)
!2364 = !DILocation(line: 1058, column: 33, scope: !2292)
!2365 = !DILocation(line: 1058, column: 45, scope: !2292)
!2366 = !DILocation(line: 1058, column: 9, scope: !2292)
!2367 = !DILocation(line: 1059, column: 9, scope: !2292)
!2368 = !DILocation(line: 1060, column: 9, scope: !2292)
!2369 = !DILocation(line: 1061, column: 55, scope: !2291)
!2370 = !DILocation(line: 1061, column: 39, scope: !2291)
!2371 = !DILocation(line: 1061, column: 77, scope: !2291, atomGroup: 23, atomRank: 3)
!2372 = !DILocation(line: 1061, column: 34, scope: !2291, atomGroup: 23, atomRank: 2)
!2373 = !DILocation(line: 0, scope: !2291)
!2374 = !DILocation(line: 1061, column: 170, scope: !2291)
!2375 = !DILocation(line: 1061, column: 125, scope: !2291)
!2376 = !DILocation(line: 1062, column: 45, scope: !2292)
!2377 = !DILocation(line: 1062, column: 29, scope: !2292)
!2378 = !DILocation(line: 1062, column: 27, scope: !2292, atomGroup: 25, atomRank: 2)
!2379 = !DILocation(line: 1063, column: 9, scope: !2292)
!2380 = !DILocation(line: 1064, column: 13, scope: !2381, atomGroup: 26, atomRank: 2)
!2381 = distinct !DILexicalBlock(scope: !2292, file: !2, line: 1064, column: 13)
!2382 = !DILocation(line: 1064, column: 13, scope: !2381, atomGroup: 26, atomRank: 1)
!2383 = !DILocation(line: 1065, column: 19, scope: !2384)
!2384 = distinct !DILexicalBlock(scope: !2381, file: !2, line: 1064, column: 19)
!2385 = !DILocation(line: 1065, column: 21, scope: !2384, atomGroup: 27, atomRank: 1)
!2386 = !DILocation(line: 1067, column: 9, scope: !2384)
!2387 = !DILocation(line: 1015, column: 43, scope: !2280, atomGroup: 3, atomRank: 2)
!2388 = !DILocation(line: 1070, column: 24, scope: !2292)
!2389 = !DILocation(line: 1070, column: 9, scope: !2292)
!2390 = !DILocation(line: 1071, column: 24, scope: !2292)
!2391 = !DILocation(line: 1071, column: 9, scope: !2292)
!2392 = !DILocation(line: 1072, column: 9, scope: !2292, atomGroup: 30, atomRank: 1)
!2393 = !DILocation(line: 1074, column: 5, scope: !2280)
!2394 = !DILocation(line: 1075, column: 1, scope: !2280)
!2395 = !DILocation(line: 1075, column: 1, scope: !2280, atomGroup: 31, atomRank: 1)
!2396 = distinct !DISubprogram(name: "HudNotice_DrawTrail", scope: !2, file: !2, line: 1078, type: !30, scopeLine: 1078, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2397, keyInstructions: true)
!2397 = !{!2398, !2399}
!2398 = !DILocalVariable(name: "alpha", scope: !2396, file: !2, line: 1080, type: !13)
!2399 = !DILocalVariable(name: "i", scope: !2396, file: !2, line: 1084, type: !13)
!2400 = !DILocation(line: 1080, column: 16, scope: !2396)
!2401 = !DILocation(line: 1080, column: 28, scope: !2396)
!2402 = !DILocation(line: 1080, column: 35, scope: !2396)
!2403 = !DILocation(line: 1080, column: 40, scope: !2396)
!2404 = !DILocation(line: 1080, column: 40, scope: !2396, atomGroup: 2, atomRank: 2)
!2405 = !DILocation(line: 1080, column: 15, scope: !2396, atomGroup: 2, atomRank: 1)
!2406 = !DILocation(line: 1080, column: 69, scope: !2396)
!2407 = !DILocation(line: 1080, column: 50, scope: !2396)
!2408 = !DILocation(line: 1080, column: 70, scope: !2396)
!2409 = !DILocation(line: 0, scope: !2396)
!2410 = !DILocation(line: 1081, column: 10, scope: !2411, atomGroup: 3, atomRank: 2)
!2411 = distinct !DILexicalBlock(scope: !2396, file: !2, line: 1081, column: 9)
!2412 = !DILocation(line: 1081, column: 16, scope: !2411, atomGroup: 3, atomRank: 1)
!2413 = !DILocation(line: 1081, column: 31, scope: !2411)
!2414 = !DILocation(line: 1081, column: 36, scope: !2411, atomGroup: 4, atomRank: 2)
!2415 = !DILocation(line: 1081, column: 40, scope: !2411, atomGroup: 4, atomRank: 1)
!2416 = !DILocation(line: 1081, column: 45, scope: !2411)
!2417 = !DILocation(line: 1081, column: 64, scope: !2411)
!2418 = !DILocation(line: 1081, column: 69, scope: !2411)
!2419 = !DILocation(line: 1081, column: 69, scope: !2411, atomGroup: 5, atomRank: 2)
!2420 = !DILocation(line: 1081, column: 40, scope: !2411, atomGroup: 5, atomRank: 1)
!2421 = !DILocation(line: 1081, column: 99, scope: !2411)
!2422 = !DILocation(line: 1081, column: 80, scope: !2411)
!2423 = !DILocation(line: 1081, column: 100, scope: !2411, atomGroup: 6, atomRank: 2)
!2424 = !DILocation(line: 1081, column: 74, scope: !2411)
!2425 = !DILocation(line: 1082, column: 9, scope: !2426)
!2426 = distinct !DILexicalBlock(scope: !2396, file: !2, line: 1082, column: 9)
!2427 = !DILocation(line: 1082, column: 9, scope: !2426, atomGroup: 7, atomRank: 2)
!2428 = !DILocation(line: 1082, column: 9, scope: !2426, atomGroup: 7, atomRank: 1)
!2429 = !DILocation(line: 1086, column: 5, scope: !2396)
!2430 = !DILocation(line: 1087, column: 21, scope: !2396)
!2431 = !DILocation(line: 1087, column: 33, scope: !2396)
!2432 = !DILocation(line: 1087, column: 20, scope: !2396)
!2433 = !DILocation(line: 1087, column: 53, scope: !2396)
!2434 = !DILocation(line: 1087, column: 41, scope: !2396)
!2435 = !DILocation(line: 1087, column: 5, scope: !2396)
!2436 = !DILocation(line: 1089, column: 25, scope: !2437)
!2437 = distinct !DILexicalBlock(scope: !2438, file: !2, line: 1088, column: 29)
!2438 = distinct !DILexicalBlock(scope: !2396, file: !2, line: 1088, column: 5)
!2439 = !DILocation(line: 1089, column: 37, scope: !2437)
!2440 = !DILocation(line: 1089, column: 24, scope: !2437)
!2441 = !DILocation(line: 1089, column: 61, scope: !2437)
!2442 = !DILocation(line: 1089, column: 49, scope: !2437)
!2443 = !DILocation(line: 1089, column: 9, scope: !2437)
!2444 = !DILocation(line: 1091, column: 5, scope: !2396)
!2445 = !DILocation(line: 1092, column: 21, scope: !2396)
!2446 = !DILocation(line: 1092, column: 33, scope: !2396)
!2447 = !DILocation(line: 1092, column: 20, scope: !2396)
!2448 = !DILocation(line: 1092, column: 53, scope: !2396)
!2449 = !DILocation(line: 1092, column: 41, scope: !2396)
!2450 = !DILocation(line: 1092, column: 5, scope: !2396)
!2451 = !DILocation(line: 1093, column: 21, scope: !2396)
!2452 = !DILocation(line: 1093, column: 33, scope: !2396)
!2453 = !DILocation(line: 1093, column: 20, scope: !2396)
!2454 = !DILocation(line: 1093, column: 54, scope: !2396)
!2455 = !DILocation(line: 1093, column: 42, scope: !2396)
!2456 = !DILocation(line: 1093, column: 5, scope: !2396)
!2457 = !DILocation(line: 1094, column: 5, scope: !2396)
!2458 = !DILocation(line: 1095, column: 1, scope: !2396)
!2459 = !DILocation(line: 1095, column: 1, scope: !2396, atomGroup: 14, atomRank: 1)
!2460 = distinct !DISubprogram(name: "HudNotice_UpdateTrail", scope: !2, file: !2, line: 1102, type: !30, scopeLine: 1102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2461, keyInstructions: true)
!2461 = !{!2462, !2463, !2464, !2465, !2466, !2467, !2468, !2469, !2470, !2474, !2476, !2477, !2480}
!2462 = !DILocalVariable(name: "ramp", scope: !2460, file: !2, line: 1103, type: !1749)
!2463 = !DILocalVariable(name: "word", scope: !2460, file: !2, line: 1104, type: !289)
!2464 = !DILocalVariable(name: "part", scope: !2460, file: !2, line: 1105, type: !289)
!2465 = !DILocalVariable(name: "streak", scope: !2460, file: !2, line: 1106, type: !289)
!2466 = !DILocalVariable(name: "d", scope: !2460, file: !2, line: 1107, type: !808)
!2467 = !DILocalVariable(name: "spr", scope: !2460, file: !2, line: 1108, type: !289)
!2468 = !DILocalVariable(name: "done", scope: !2460, file: !2, line: 1109, type: !13)
!2469 = !DILocalVariable(name: "i", scope: !2460, file: !2, line: 1110, type: !13)
!2470 = !DILocalVariable(name: "a", scope: !2471, file: !2, line: 1134, type: !18)
!2471 = distinct !DILexicalBlock(scope: !2472, file: !2, line: 1133, column: 33)
!2472 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1133, column: 9)
!2473 = distinct !DILexicalBlock(scope: !2460, file: !2, line: 1112, column: 32)
!2474 = !DILocalVariable(name: "__r2l9", scope: !2475, file: !2, line: 1151, type: !15)
!2475 = distinct !DILexicalBlock(scope: !2471, file: !2, line: 1151, column: 14)
!2476 = !DILocalVariable(name: "__r2l10", scope: !2475, file: !2, line: 1151, type: !289)
!2477 = !DILocalVariable(name: "a", scope: !2478, file: !2, line: 1194, type: !18)
!2478 = distinct !DILexicalBlock(scope: !2479, file: !2, line: 1193, column: 16)
!2479 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1190, column: 13)
!2480 = !DILocalVariable(name: "v", scope: !2481, file: !2, line: 1255, type: !18)
!2481 = distinct !DILexicalBlock(scope: !2482, file: !2, line: 1254, column: 9)
!2482 = distinct !DILexicalBlock(scope: !2483, file: !2, line: 1242, column: 40)
!2483 = distinct !DILexicalBlock(scope: !2484, file: !2, line: 1242, column: 16)
!2484 = distinct !DILexicalBlock(scope: !2485, file: !2, line: 1227, column: 16)
!2485 = distinct !DILexicalBlock(scope: !2460, file: !2, line: 1210, column: 9)
!2486 = distinct !DIAssignID()
!2487 = !DILocation(line: 0, scope: !2460)
!2488 = !DILocation(line: 1103, column: 35, scope: !2460)
!2489 = !DILocation(line: 1103, column: 47, scope: !2460, atomGroup: 1, atomRank: 2)
!2490 = !DILocation(line: 1104, column: 53, scope: !2460)
!2491 = !DILocation(line: 1105, column: 41, scope: !2460, atomGroup: 3, atomRank: 2)
!2492 = !DILocation(line: 1106, column: 43, scope: !2460, atomGroup: 4, atomRank: 2)
!2493 = !DILocation(line: 1107, column: 5, scope: !2460)
!2494 = !DILocation(line: 1112, column: 25, scope: !2460)
!2495 = !DILocation(line: 1112, column: 25, scope: !2460, atomGroup: 5, atomRank: 2)
!2496 = !DILocation(line: 1112, column: 5, scope: !2460, atomGroup: 5, atomRank: 1)
!2497 = !DILocation(line: 1114, column: 24, scope: !2473)
!2498 = !DILocation(line: 1114, column: 9, scope: !2473)
!2499 = !DILocation(line: 1115, column: 33, scope: !2473)
!2500 = !DILocation(line: 1115, column: 45, scope: !2473)
!2501 = !DILocation(line: 1115, column: 9, scope: !2473)
!2502 = !DILocation(line: 1116, column: 9, scope: !2473)
!2503 = !DILocation(line: 1117, column: 24, scope: !2473)
!2504 = !DILocation(line: 1117, column: 9, scope: !2473)
!2505 = !DILocation(line: 1118, column: 9, scope: !2473, atomGroup: 309, atomRank: 1)
!2506 = !DILocation(line: 1119, column: 13, scope: !2507)
!2507 = distinct !DILexicalBlock(scope: !2508, file: !2, line: 1118, column: 33)
!2508 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1118, column: 9)
!2509 = !DILocation(line: 1119, column: 25, scope: !2507)
!2510 = !DILocation(line: 1119, column: 34, scope: !2507, atomGroup: 9, atomRank: 1)
!2511 = !DILocation(line: 1120, column: 29, scope: !2507)
!2512 = !DILocation(line: 1120, column: 28, scope: !2507)
!2513 = !DILocation(line: 1120, column: 13, scope: !2507)
!2514 = !DILocation(line: 1121, column: 41, scope: !2507)
!2515 = !DILocation(line: 1121, column: 53, scope: !2507)
!2516 = !DILocation(line: 1121, column: 13, scope: !2507)
!2517 = !DILocation(line: 1122, column: 13, scope: !2507)
!2518 = !DILocation(line: 1118, column: 29, scope: !2508, atomGroup: 10, atomRank: 2)
!2519 = !DILocation(line: 1118, column: 23, scope: !2508, atomGroup: 7, atomRank: 1)
!2520 = !DILocation(line: 1118, column: 9, scope: !2473, atomGroup: 8, atomRank: 1)
!2521 = distinct !{!2521, !2522, !2523}
!2522 = !DILocation(line: 1118, column: 9, scope: !2473)
!2523 = !DILocation(line: 1123, column: 9, scope: !2473)
!2524 = !DILocation(line: 1124, column: 20, scope: !2473)
!2525 = !DILocation(line: 1124, column: 9, scope: !2473)
!2526 = !DILocation(line: 1125, column: 9, scope: !2473)
!2527 = !DILocation(line: 1125, column: 21, scope: !2473)
!2528 = !DILocation(line: 1125, column: 26, scope: !2473)
!2529 = !DILocation(line: 1125, column: 26, scope: !2473, atomGroup: 12, atomRank: 2)
!2530 = !DILocation(line: 1125, column: 26, scope: !2473, atomGroup: 12, atomRank: 1)
!2531 = !DILocation(line: 1129, column: 40, scope: !2532)
!2532 = distinct !DILexicalBlock(scope: !2533, file: !2, line: 1128, column: 34)
!2533 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1128, column: 9)
!2534 = !DILocation(line: 1131, column: 26, scope: !2473)
!2535 = !DILocation(line: 1129, column: 40, scope: !2532, atomGroup: 16, atomRank: 2)
!2536 = !DILocation(line: 1129, column: 13, scope: !2532)
!2537 = !DILocation(line: 1129, column: 38, scope: !2532, atomGroup: 16, atomRank: 1)
!2538 = !DILocation(line: 1129, column: 40, scope: !2532, atomGroup: 337, atomRank: 2)
!2539 = !DILocation(line: 1129, column: 38, scope: !2532, atomGroup: 337, atomRank: 1)
!2540 = !DILocation(line: 1129, column: 40, scope: !2532, atomGroup: 341, atomRank: 2)
!2541 = !DILocation(line: 1129, column: 38, scope: !2532, atomGroup: 341, atomRank: 1)
!2542 = !DILocation(line: 1129, column: 40, scope: !2532, atomGroup: 345, atomRank: 2)
!2543 = !DILocation(line: 1129, column: 38, scope: !2532, atomGroup: 345, atomRank: 1)
!2544 = !DILocation(line: 1129, column: 40, scope: !2532, atomGroup: 349, atomRank: 2)
!2545 = !DILocation(line: 1129, column: 38, scope: !2532, atomGroup: 349, atomRank: 1)
!2546 = !DILocation(line: 1129, column: 40, scope: !2532, atomGroup: 353, atomRank: 2)
!2547 = !DILocation(line: 1129, column: 38, scope: !2532, atomGroup: 353, atomRank: 1)
!2548 = !DILocation(line: 1129, column: 52, scope: !2532)
!2549 = !DILocation(line: 1129, column: 40, scope: !2532, atomGroup: 357, atomRank: 2)
!2550 = !DILocation(line: 1129, column: 38, scope: !2532, atomGroup: 357, atomRank: 1)
!2551 = !DILocation(line: 1131, column: 16, scope: !2473, atomGroup: 19, atomRank: 2)
!2552 = !DILocation(line: 1132, column: 38, scope: !2473)
!2553 = !DILocation(line: 1132, column: 38, scope: !2473, atomGroup: 20, atomRank: 2)
!2554 = !DILocation(line: 1132, column: 9, scope: !2473)
!2555 = !DILocation(line: 1132, column: 21, scope: !2473)
!2556 = !DILocation(line: 1132, column: 30, scope: !2473, atomGroup: 20, atomRank: 1)
!2557 = !DILocation(line: 1143, column: 32, scope: !2558)
!2558 = distinct !DILexicalBlock(scope: !2559, file: !2, line: 1142, column: 20)
!2559 = distinct !DILexicalBlock(scope: !2471, file: !2, line: 1136, column: 17)
!2560 = !DILocation(line: 1143, column: 17, scope: !2558)
!2561 = !DILocation(line: 1145, column: 41, scope: !2471)
!2562 = !DILocation(line: 1145, column: 53, scope: !2471)
!2563 = !DILocation(line: 1145, column: 31, scope: !2471)
!2564 = !DILocation(line: 1145, column: 13, scope: !2471)
!2565 = !DILocation(line: 1147, column: 13, scope: !2471)
!2566 = !DILocation(line: 1148, column: 59, scope: !2471)
!2567 = !DILocation(line: 1148, column: 71, scope: !2471)
!2568 = !DILocation(line: 1148, column: 57, scope: !2471)
!2569 = !DILocation(line: 1148, column: 33, scope: !2471)
!2570 = !DILocation(line: 1148, column: 31, scope: !2471, atomGroup: 363, atomRank: 2)
!2571 = !DILocation(line: 0, scope: !2471)
!2572 = !DILocation(line: 1149, column: 15, scope: !2471, atomGroup: 364, atomRank: 2)
!2573 = !DILocation(line: 1150, column: 13, scope: !2471)
!2574 = !DILocation(line: 1151, column: 103, scope: !2475)
!2575 = !DILocation(line: 1151, column: 115, scope: !2475)
!2576 = !DILocation(line: 1151, column: 101, scope: !2475)
!2577 = !DILocation(line: 1151, column: 77, scope: !2475)
!2578 = !DILocation(line: 1151, column: 58, scope: !2475)
!2579 = !DILocation(line: 1151, column: 142, scope: !2475, atomGroup: 365, atomRank: 3)
!2580 = !DILocation(line: 1151, column: 38, scope: !2475, atomGroup: 365, atomRank: 2)
!2581 = !DILocation(line: 0, scope: !2475)
!2582 = !DILocation(line: 1151, column: 236, scope: !2475)
!2583 = !DILocation(line: 1151, column: 190, scope: !2475)
!2584 = !DILocation(line: 1133, column: 9, scope: !2473, atomGroup: 313, atomRank: 1)
!2585 = !DILocation(line: 1137, column: 21, scope: !2586)
!2586 = distinct !DILexicalBlock(scope: !2587, file: !2, line: 1137, column: 21)
!2587 = distinct !DILexicalBlock(scope: !2559, file: !2, line: 1136, column: 24)
!2588 = !DILocation(line: 1137, column: 33, scope: !2586)
!2589 = !DILocation(line: 1137, column: 45, scope: !2586)
!2590 = !DILocation(line: 1137, column: 42, scope: !2586, atomGroup: 25, atomRank: 2)
!2591 = !DILocation(line: 0, scope: !2586)
!2592 = !DILocation(line: 1148, column: 31, scope: !2471, atomGroup: 27, atomRank: 2)
!2593 = !DILocation(line: 1149, column: 15, scope: !2471, atomGroup: 28, atomRank: 2)
!2594 = !DILocation(line: 1151, column: 142, scope: !2475, atomGroup: 29, atomRank: 3)
!2595 = !DILocation(line: 1151, column: 38, scope: !2475, atomGroup: 29, atomRank: 2)
!2596 = !DILocation(line: 1133, column: 29, scope: !2472, atomGroup: 31, atomRank: 2)
!2597 = !DILocation(line: 1133, column: 23, scope: !2472, atomGroup: 22, atomRank: 1)
!2598 = !DILocation(line: 1133, column: 9, scope: !2473, atomGroup: 23, atomRank: 1)
!2599 = distinct !{!2599, !2600, !2601, !2602}
!2600 = !DILocation(line: 1133, column: 9, scope: !2473)
!2601 = !DILocation(line: 1152, column: 9, scope: !2473)
!2602 = !{!"llvm.loop.peeled.count", i32 1}
!2603 = !DILocation(line: 1153, column: 13, scope: !2604, atomGroup: 33, atomRank: 2)
!2604 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1153, column: 13)
!2605 = !DILocation(line: 1153, column: 18, scope: !2604, atomGroup: 33, atomRank: 1)
!2606 = !DILocation(line: 1153, column: 21, scope: !2604)
!2607 = !DILocation(line: 1153, column: 33, scope: !2604)
!2608 = !DILocation(line: 1153, column: 45, scope: !2604)
!2609 = !DILocation(line: 1153, column: 42, scope: !2604, atomGroup: 34, atomRank: 2)
!2610 = !DILocation(line: 1153, column: 18, scope: !2604, atomGroup: 34, atomRank: 1)
!2611 = !DILocation(line: 1154, column: 13, scope: !2612)
!2612 = distinct !DILexicalBlock(scope: !2604, file: !2, line: 1153, column: 67)
!2613 = !DILocation(line: 1156, column: 17, scope: !2614)
!2614 = distinct !DILexicalBlock(scope: !2615, file: !2, line: 1155, column: 37)
!2615 = distinct !DILexicalBlock(scope: !2612, file: !2, line: 1155, column: 13)
!2616 = !DILocation(line: 1156, column: 33, scope: !2614)
!2617 = !DILocation(line: 1156, column: 32, scope: !2614)
!2618 = !DILocation(line: 1158, column: 28, scope: !2612)
!2619 = !DILocation(line: 1158, column: 13, scope: !2612)
!2620 = !DILocation(line: 1159, column: 13, scope: !2612)
!2621 = !DILocation(line: 1159, column: 25, scope: !2612)
!2622 = !DILocation(line: 1159, column: 30, scope: !2612)
!2623 = !DILocation(line: 1159, column: 30, scope: !2612, atomGroup: 40, atomRank: 2)
!2624 = !DILocation(line: 1159, column: 30, scope: !2612, atomGroup: 40, atomRank: 1)
!2625 = !DILocation(line: 1160, column: 9, scope: !2612)
!2626 = !DILocation(line: 1163, column: 23, scope: !2627)
!2627 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1163, column: 13)
!2628 = !DILocation(line: 1163, column: 13, scope: !2627)
!2629 = !DILocation(line: 1163, column: 13, scope: !2627, atomGroup: 42, atomRank: 2)
!2630 = !DILocation(line: 1163, column: 13, scope: !2627, atomGroup: 42, atomRank: 1)
!2631 = !DILocation(line: 1164, column: 13, scope: !2632)
!2632 = distinct !DILexicalBlock(scope: !2627, file: !2, line: 1163, column: 30)
!2633 = !DILocation(line: 1165, column: 13, scope: !2632)
!2634 = !DILocation(line: 1165, column: 25, scope: !2632)
!2635 = !DILocation(line: 1165, column: 30, scope: !2632)
!2636 = !DILocation(line: 1165, column: 30, scope: !2632, atomGroup: 43, atomRank: 2)
!2637 = !DILocation(line: 1165, column: 30, scope: !2632, atomGroup: 43, atomRank: 1)
!2638 = !DILocation(line: 1166, column: 9, scope: !2632)
!2639 = !DILocation(line: 1169, column: 23, scope: !2640)
!2640 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1169, column: 13)
!2641 = !DILocation(line: 1169, column: 13, scope: !2640)
!2642 = !DILocation(line: 1169, column: 13, scope: !2640, atomGroup: 45, atomRank: 2)
!2643 = !DILocation(line: 1169, column: 13, scope: !2640, atomGroup: 45, atomRank: 1)
!2644 = !DILocation(line: 1170, column: 13, scope: !2645)
!2645 = distinct !DILexicalBlock(scope: !2640, file: !2, line: 1169, column: 30)
!2646 = !DILocation(line: 1171, column: 13, scope: !2645)
!2647 = !DILocation(line: 1171, column: 25, scope: !2645)
!2648 = !DILocation(line: 1171, column: 30, scope: !2645)
!2649 = !DILocation(line: 1171, column: 30, scope: !2645, atomGroup: 46, atomRank: 2)
!2650 = !DILocation(line: 1171, column: 30, scope: !2645, atomGroup: 46, atomRank: 1)
!2651 = !DILocation(line: 1172, column: 9, scope: !2645)
!2652 = !DILocation(line: 1175, column: 23, scope: !2653)
!2653 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1175, column: 13)
!2654 = !DILocation(line: 1175, column: 13, scope: !2653)
!2655 = !DILocation(line: 1175, column: 13, scope: !2653, atomGroup: 48, atomRank: 2)
!2656 = !DILocation(line: 1175, column: 13, scope: !2653, atomGroup: 48, atomRank: 1)
!2657 = !DILocation(line: 1176, column: 13, scope: !2658)
!2658 = distinct !DILexicalBlock(scope: !2653, file: !2, line: 1175, column: 30)
!2659 = !DILocation(line: 1177, column: 13, scope: !2658)
!2660 = !DILocation(line: 1177, column: 25, scope: !2658)
!2661 = !DILocation(line: 1177, column: 30, scope: !2658)
!2662 = !DILocation(line: 1177, column: 30, scope: !2658, atomGroup: 49, atomRank: 2)
!2663 = !DILocation(line: 1177, column: 30, scope: !2658, atomGroup: 49, atomRank: 1)
!2664 = !DILocation(line: 1178, column: 9, scope: !2658)
!2665 = !DILocation(line: 1181, column: 23, scope: !2666)
!2666 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1181, column: 13)
!2667 = !DILocation(line: 1181, column: 13, scope: !2666)
!2668 = !DILocation(line: 1181, column: 13, scope: !2666, atomGroup: 51, atomRank: 2)
!2669 = !DILocation(line: 1181, column: 13, scope: !2666, atomGroup: 51, atomRank: 1)
!2670 = !DILocation(line: 1182, column: 13, scope: !2671)
!2671 = distinct !DILexicalBlock(scope: !2666, file: !2, line: 1181, column: 30)
!2672 = !DILocation(line: 1183, column: 13, scope: !2671)
!2673 = !DILocation(line: 1183, column: 25, scope: !2671)
!2674 = !DILocation(line: 1183, column: 30, scope: !2671)
!2675 = !DILocation(line: 1183, column: 30, scope: !2671, atomGroup: 52, atomRank: 2)
!2676 = !DILocation(line: 1183, column: 30, scope: !2671, atomGroup: 52, atomRank: 1)
!2677 = !DILocation(line: 1184, column: 9, scope: !2671)
!2678 = !DILocation(line: 1187, column: 24, scope: !2473)
!2679 = !DILocation(line: 1187, column: 9, scope: !2473)
!2680 = !DILocation(line: 1188, column: 33, scope: !2473)
!2681 = !DILocation(line: 1188, column: 45, scope: !2473)
!2682 = !DILocation(line: 1188, column: 9, scope: !2473)
!2683 = !DILocation(line: 1189, column: 9, scope: !2473)
!2684 = !DILocation(line: 1190, column: 23, scope: !2479)
!2685 = !DILocation(line: 1190, column: 13, scope: !2479)
!2686 = !DILocation(line: 1190, column: 13, scope: !2479, atomGroup: 54, atomRank: 2)
!2687 = !DILocation(line: 1190, column: 13, scope: !2479, atomGroup: 54, atomRank: 1)
!2688 = !DILocation(line: 1191, column: 19, scope: !2689)
!2689 = distinct !DILexicalBlock(scope: !2479, file: !2, line: 1190, column: 30)
!2690 = !DILocation(line: 1191, column: 21, scope: !2689, atomGroup: 55, atomRank: 1)
!2691 = !DILocation(line: 1192, column: 13, scope: !2689)
!2692 = !DILocation(line: 1192, column: 25, scope: !2689)
!2693 = !DILocation(line: 1192, column: 30, scope: !2689)
!2694 = !DILocation(line: 1192, column: 30, scope: !2689, atomGroup: 56, atomRank: 2)
!2695 = !DILocation(line: 1192, column: 30, scope: !2689, atomGroup: 56, atomRank: 1)
!2696 = !DILocation(line: 1193, column: 9, scope: !2689)
!2697 = !DILocation(line: 1196, column: 44, scope: !2478)
!2698 = !DILocation(line: 1196, column: 28, scope: !2478)
!2699 = !DILocation(line: 1196, column: 66, scope: !2478, atomGroup: 57, atomRank: 3)
!2700 = !DILocation(line: 1196, column: 23, scope: !2478, atomGroup: 57, atomRank: 2)
!2701 = !DILocation(line: 1196, column: 19, scope: !2478)
!2702 = !DILocation(line: 1196, column: 21, scope: !2478, atomGroup: 57, atomRank: 1)
!2703 = !DILocation(line: 1197, column: 50, scope: !2478)
!2704 = !DILocation(line: 1197, column: 34, scope: !2478)
!2705 = !DILocation(line: 1197, column: 32, scope: !2478)
!2706 = !DILocation(line: 1197, column: 73, scope: !2478)
!2707 = !DILocation(line: 1197, column: 89, scope: !2478, atomGroup: 58, atomRank: 2)
!2708 = !DILocation(line: 0, scope: !2478)
!2709 = !DILocation(line: 1198, column: 13, scope: !2478)
!2710 = !DILocation(line: 1202, column: 24, scope: !2473)
!2711 = !DILocation(line: 1202, column: 9, scope: !2473)
!2712 = !DILocation(line: 1203, column: 24, scope: !2473)
!2713 = !DILocation(line: 1203, column: 9, scope: !2473)
!2714 = !DILocation(line: 1205, column: 28, scope: !2715)
!2715 = distinct !DILexicalBlock(scope: !2716, file: !2, line: 1204, column: 33)
!2716 = distinct !DILexicalBlock(scope: !2473, file: !2, line: 1204, column: 9)
!2717 = !DILocation(line: 1205, column: 13, scope: !2715)
!2718 = !DILocation(line: 1205, column: 29, scope: !2715)
!2719 = !DILocation(line: 1266, column: 1, scope: !2460)
!2720 = !DILocation(line: 1210, column: 9, scope: !2485)
!2721 = !DILocation(line: 1210, column: 21, scope: !2485)
!2722 = !DILocation(line: 1210, column: 27, scope: !2485, atomGroup: 66, atomRank: 1)
!2723 = !DILocation(line: 1211, column: 9, scope: !2724)
!2724 = distinct !DILexicalBlock(scope: !2485, file: !2, line: 1210, column: 33)
!2725 = !DILocation(line: 1212, column: 24, scope: !2724)
!2726 = !DILocation(line: 1212, column: 9, scope: !2724)
!2727 = !DILocation(line: 1213, column: 35, scope: !2724)
!2728 = !DILocation(line: 1213, column: 47, scope: !2724)
!2729 = !DILocation(line: 1213, column: 9, scope: !2724)
!2730 = !DILocation(line: 1214, column: 9, scope: !2724)
!2731 = !DILocation(line: 1215, column: 41, scope: !2724)
!2732 = !DILocation(line: 1215, column: 53, scope: !2724)
!2733 = !DILocation(line: 1215, column: 60, scope: !2724)
!2734 = !DILocation(line: 1215, column: 90, scope: !2724)
!2735 = !DILocation(line: 1215, column: 9, scope: !2724)
!2736 = !DILocation(line: 1216, column: 9, scope: !2724)
!2737 = !DILocation(line: 1217, column: 9, scope: !2724)
!2738 = distinct !DIAssignID()
!2739 = !DILocation(line: 1218, column: 40, scope: !2724)
!2740 = !DILocation(line: 1218, column: 32, scope: !2724, atomGroup: 68, atomRank: 2)
!2741 = distinct !DIAssignID()
!2742 = !DILocation(line: 1219, column: 38, scope: !2724)
!2743 = !DILocation(line: 1219, column: 30, scope: !2724)
!2744 = !DILocation(line: 1219, column: 46, scope: !2724)
!2745 = !DILocation(line: 1219, column: 44, scope: !2724)
!2746 = !DILocation(line: 1219, column: 29, scope: !2724)
!2747 = !DILocation(line: 1219, column: 18, scope: !2724, atomGroup: 69, atomRank: 2)
!2748 = !DILocation(line: 1219, column: 16, scope: !2724, atomGroup: 69, atomRank: 1)
!2749 = distinct !DIAssignID()
!2750 = !DILocation(line: 1220, column: 28, scope: !2724)
!2751 = !DILocation(line: 1220, column: 44, scope: !2724)
!2752 = !DILocation(line: 1220, column: 42, scope: !2724)
!2753 = !DILocation(line: 1220, column: 27, scope: !2724)
!2754 = !DILocation(line: 1220, column: 25, scope: !2724, atomGroup: 70, atomRank: 2)
!2755 = !DILocation(line: 1220, column: 16, scope: !2724, atomGroup: 70, atomRank: 1)
!2756 = distinct !DIAssignID()
!2757 = !DILocation(line: 1221, column: 32, scope: !2724)
!2758 = !DILocation(line: 1221, column: 9, scope: !2724)
!2759 = !DILocation(line: 1222, column: 9, scope: !2724)
!2760 = !DILocation(line: 1223, column: 9, scope: !2724)
!2761 = !DILocation(line: 1223, column: 21, scope: !2724)
!2762 = !DILocation(line: 1223, column: 27, scope: !2724)
!2763 = !DILocation(line: 1223, column: 27, scope: !2724, atomGroup: 71, atomRank: 2)
!2764 = !DILocation(line: 1223, column: 27, scope: !2724, atomGroup: 71, atomRank: 1)
!2765 = !DILocation(line: 1224, column: 13, scope: !2766)
!2766 = distinct !DILexicalBlock(scope: !2724, file: !2, line: 1224, column: 13)
!2767 = !DILocation(line: 1224, column: 25, scope: !2766)
!2768 = !DILocation(line: 1224, column: 32, scope: !2766, atomGroup: 72, atomRank: 2)
!2769 = !DILocation(line: 1224, column: 32, scope: !2766, atomGroup: 72, atomRank: 1)
!2770 = !DILocation(line: 1225, column: 32, scope: !2771, atomGroup: 73, atomRank: 1)
!2771 = distinct !DILexicalBlock(scope: !2766, file: !2, line: 1224, column: 38)
!2772 = !DILocation(line: 1226, column: 9, scope: !2771)
!2773 = !DILocation(line: 1228, column: 9, scope: !2774)
!2774 = distinct !DILexicalBlock(scope: !2484, file: !2, line: 1227, column: 40)
!2775 = !DILocation(line: 1229, column: 24, scope: !2774)
!2776 = !DILocation(line: 1229, column: 9, scope: !2774)
!2777 = !DILocation(line: 1230, column: 35, scope: !2774)
!2778 = !DILocation(line: 1230, column: 47, scope: !2774)
!2779 = !DILocation(line: 1230, column: 9, scope: !2774)
!2780 = !DILocation(line: 1231, column: 9, scope: !2774)
!2781 = !DILocation(line: 1232, column: 41, scope: !2774)
!2782 = !DILocation(line: 1232, column: 53, scope: !2774)
!2783 = !DILocation(line: 1232, column: 60, scope: !2774)
!2784 = !DILocation(line: 1232, column: 90, scope: !2774)
!2785 = !DILocation(line: 1232, column: 9, scope: !2774)
!2786 = !DILocation(line: 1233, column: 9, scope: !2774)
!2787 = !DILocation(line: 1234, column: 18, scope: !2774, atomGroup: 75, atomRank: 2)
!2788 = !DILocation(line: 1234, column: 16, scope: !2774, atomGroup: 75, atomRank: 1)
!2789 = distinct !DIAssignID()
!2790 = !DILocation(line: 1235, column: 9, scope: !2774)
!2791 = !DILocation(line: 1235, column: 16, scope: !2774, atomGroup: 76, atomRank: 1)
!2792 = distinct !DIAssignID()
!2793 = !DILocation(line: 1236, column: 9, scope: !2774)
!2794 = !DILocation(line: 1237, column: 9, scope: !2774)
!2795 = !DILocation(line: 1238, column: 9, scope: !2774)
!2796 = !DILocation(line: 1238, column: 21, scope: !2774)
!2797 = !DILocation(line: 1238, column: 27, scope: !2774)
!2798 = !DILocation(line: 1238, column: 27, scope: !2774, atomGroup: 77, atomRank: 2)
!2799 = !DILocation(line: 1238, column: 27, scope: !2774, atomGroup: 77, atomRank: 1)
!2800 = !DILocation(line: 1239, column: 13, scope: !2801)
!2801 = distinct !DILexicalBlock(scope: !2774, file: !2, line: 1239, column: 13)
!2802 = !DILocation(line: 1239, column: 25, scope: !2801)
!2803 = !DILocation(line: 1239, column: 32, scope: !2801, atomGroup: 78, atomRank: 2)
!2804 = !DILocation(line: 1239, column: 32, scope: !2801, atomGroup: 78, atomRank: 1)
!2805 = !DILocation(line: 1240, column: 32, scope: !2806, atomGroup: 79, atomRank: 1)
!2806 = distinct !DILexicalBlock(scope: !2801, file: !2, line: 1239, column: 38)
!2807 = !DILocation(line: 1241, column: 9, scope: !2806)
!2808 = !DILocation(line: 1243, column: 9, scope: !2482)
!2809 = !DILocation(line: 1244, column: 24, scope: !2482)
!2810 = !DILocation(line: 1244, column: 9, scope: !2482)
!2811 = !DILocation(line: 1245, column: 35, scope: !2482)
!2812 = !DILocation(line: 1245, column: 47, scope: !2482)
!2813 = !DILocation(line: 1245, column: 9, scope: !2482)
!2814 = !DILocation(line: 1246, column: 9, scope: !2482)
!2815 = !DILocation(line: 1247, column: 41, scope: !2482)
!2816 = !DILocation(line: 1247, column: 53, scope: !2482)
!2817 = !DILocation(line: 1247, column: 60, scope: !2482)
!2818 = !DILocation(line: 1247, column: 90, scope: !2482)
!2819 = !DILocation(line: 1247, column: 9, scope: !2482)
!2820 = !DILocation(line: 1248, column: 9, scope: !2482)
!2821 = !DILocation(line: 1249, column: 9, scope: !2482)
!2822 = distinct !DIAssignID()
!2823 = !DILocation(line: 1250, column: 40, scope: !2482)
!2824 = !DILocation(line: 1250, column: 32, scope: !2482, atomGroup: 82, atomRank: 2)
!2825 = distinct !DIAssignID()
!2826 = !DILocation(line: 1251, column: 36, scope: !2482)
!2827 = !DILocation(line: 1251, column: 28, scope: !2482)
!2828 = !DILocation(line: 1251, column: 44, scope: !2482)
!2829 = !DILocation(line: 1251, column: 42, scope: !2482)
!2830 = !DILocation(line: 1251, column: 27, scope: !2482)
!2831 = !DILocation(line: 1251, column: 25, scope: !2482, atomGroup: 83, atomRank: 2)
!2832 = !DILocation(line: 1251, column: 16, scope: !2482, atomGroup: 83, atomRank: 1)
!2833 = distinct !DIAssignID()
!2834 = !DILocation(line: 1252, column: 28, scope: !2482)
!2835 = !DILocation(line: 1252, column: 44, scope: !2482)
!2836 = !DILocation(line: 1252, column: 42, scope: !2482)
!2837 = !DILocation(line: 1252, column: 27, scope: !2482)
!2838 = !DILocation(line: 1252, column: 25, scope: !2482, atomGroup: 84, atomRank: 2)
!2839 = !DILocation(line: 1252, column: 16, scope: !2482, atomGroup: 84, atomRank: 1)
!2840 = distinct !DIAssignID()
!2841 = !DILocation(line: 1253, column: 32, scope: !2482)
!2842 = !DILocation(line: 1253, column: 9, scope: !2482)
!2843 = !DILocation(line: 1255, column: 27, scope: !2481, atomGroup: 85, atomRank: 2)
!2844 = !DILocation(line: 0, scope: !2481)
!2845 = !DILocation(line: 1257, column: 47, scope: !2481)
!2846 = !DILocation(line: 1257, column: 40, scope: !2481)
!2847 = !DILocation(line: 1257, column: 72, scope: !2481)
!2848 = !DILocation(line: 1257, column: 65, scope: !2481)
!2849 = !DILocation(line: 1257, column: 97, scope: !2481)
!2850 = !DILocation(line: 1257, column: 90, scope: !2481)
!2851 = !DILocation(line: 1257, column: 13, scope: !2481)
!2852 = !DILocation(line: 1259, column: 9, scope: !2482)
!2853 = !DILocation(line: 1259, column: 21, scope: !2482)
!2854 = !DILocation(line: 1259, column: 27, scope: !2482)
!2855 = !DILocation(line: 1259, column: 27, scope: !2482, atomGroup: 86, atomRank: 2)
!2856 = !DILocation(line: 1259, column: 27, scope: !2482, atomGroup: 86, atomRank: 1)
!2857 = !DILocation(line: 1260, column: 13, scope: !2858)
!2858 = distinct !DILexicalBlock(scope: !2482, file: !2, line: 1260, column: 13)
!2859 = !DILocation(line: 1260, column: 25, scope: !2858)
!2860 = !DILocation(line: 1260, column: 32, scope: !2858, atomGroup: 87, atomRank: 2)
!2861 = !DILocation(line: 1260, column: 32, scope: !2858, atomGroup: 87, atomRank: 1)
!2862 = !DILocation(line: 1261, column: 32, scope: !2863, atomGroup: 88, atomRank: 1)
!2863 = distinct !DILexicalBlock(scope: !2858, file: !2, line: 1260, column: 38)
!2864 = !DILocation(line: 1262, column: 9, scope: !2863)
!2865 = !DILocation(line: 1264, column: 24, scope: !2866)
!2866 = distinct !DILexicalBlock(scope: !2483, file: !2, line: 1263, column: 12)
!2867 = !DILocation(line: 1264, column: 9, scope: !2866)
!2868 = !DILocation(line: 1266, column: 1, scope: !2460, atomGroup: 89, atomRank: 1)
