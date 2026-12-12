; ModuleID = '/src/src/battle/eft_m.c'
source_filename = "/src/src/battle/eft_m.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftVec = type { float, float, float, float }
%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftSpdTex = type { i64, i64 }
%struct.EftAuraPrmKind = type { [2 x float], [2 x float], [2 x float], float, float }
%struct.EftAuraSpark = type { i32, i8, i8, i8, i8, float, float, float, float, float, float, float, [12 x i8], %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, i32, [12 x i8] }
%struct.EftAuraCfgSpark = type { i32, i32 }
%struct.EftAuraFlame = type { i32, i8, i8, i8, i8, i8, i8, i8, i8, float, float, float, float, float, float, float, float, float, float, float, float, float, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, i32, [12 x i8] }
%struct.EftAuraCfgFlame = type { i8, i32, i32 }

@__const.EftSpdLine_SpawnStreakRing.up = private unnamed_addr constant %struct.EftVec { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 16
@gEftSpdLine = external local_unnamed_addr global i32, align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4
@gEftAuraPrm = external local_unnamed_addr global i32, align 4
@gEftAuraCfg = external local_unnamed_addr global i32, align 4
@gEftAuraPool = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftSpdLine_SpawnStreakRing(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #0 !dbg !25 {
  %8 = alloca %struct.EftVec, align 16, !DIAssignID !84
    #dbg_assign(i1 poison, !40, !DIExpression(), !84, ptr %8, !DIExpression(), !85)
  %9 = alloca %struct.EftVec, align 16, !DIAssignID !86
    #dbg_assign(i1 poison, !49, !DIExpression(), !86, ptr %9, !DIExpression(), !85)
  %10 = alloca %struct.EftVec, align 16, !DIAssignID !87
    #dbg_assign(i1 poison, !50, !DIExpression(), !87, ptr %10, !DIExpression(), !85)
  %11 = alloca %struct.EftVec, align 16, !DIAssignID !88
    #dbg_assign(i1 poison, !51, !DIExpression(), !88, ptr %11, !DIExpression(), !85)
  %12 = alloca %struct.EftVec, align 16, !DIAssignID !89
    #dbg_assign(i1 poison, !52, !DIExpression(), !89, ptr %12, !DIExpression(), !85)
  %13 = alloca %struct.EftVec, align 16, !DIAssignID !90
    #dbg_assign(i1 poison, !53, !DIExpression(), !90, ptr %13, !DIExpression(), !85)
  %14 = alloca %struct.EftVec, align 16, !DIAssignID !91
    #dbg_assign(i1 poison, !54, !DIExpression(), !91, ptr %14, !DIExpression(), !85)
    #dbg_assign(i1 poison, !80, !DIExpression(), !92, ptr poison, !DIExpression(), !93)
    #dbg_assign(i1 poison, !81, !DIExpression(), !94, ptr poison, !DIExpression(), !93)
    #dbg_assign(i1 poison, !82, !DIExpression(), !95, ptr poison, !DIExpression(), !93)
  %15 = alloca %struct.EftVec, align 16
  %16 = alloca %struct.EftVec, align 16
  %17 = alloca %struct.EftVec, align 16
    #dbg_value(i32 %0, !33, !DIExpression(), !85)
    #dbg_value(ptr %1, !34, !DIExpression(), !85)
    #dbg_value(i32 %2, !35, !DIExpression(), !85)
    #dbg_value(i32 %3, !36, !DIExpression(), !85)
    #dbg_value(float %4, !37, !DIExpression(), !85)
    #dbg_value(float %5, !38, !DIExpression(), !85)
    #dbg_value(float %6, !39, !DIExpression(), !85)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !96
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !97
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !98
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !99
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !100
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %12, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftSpdLine_SpawnStreakRing.up, i64 16, i1 false), !dbg !101, !DIAssignID !102
    #dbg_assign(i1 poison, !52, !DIExpression(), !102, ptr %12, !DIExpression(), !85)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !103
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !104
  %18 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !105
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !107
  br i1 %19, label %74, label %20, !dbg !108

20:                                               ; preds = %7
    #dbg_value(float 0x3FE9999980000000, !56, !DIExpression(), !85)
  %21 = tail call float @BtlCharApi_GetPartUnk5C(i32 noundef %0, i32 noundef %2) #12, !dbg !109
  %22 = fmul float %21, 0x3FD9999980000000, !dbg !110
    #dbg_value(float %22, !55, !DIExpression(), !85)
  %23 = fcmp olt float %22, 0x3FE9999980000000, !dbg !111
  br i1 %23, label %24, label %28, !dbg !113

24:                                               ; preds = %20
  %25 = tail call float @BtlCharApi_GetHeight(i32 noundef %0) #12, !dbg !114
  %26 = fmul float %25, 0x3FA9999980000000, !dbg !116
  %27 = fmul float %26, 0x3FE9999980000000, !dbg !117
    #dbg_value(float %27, !55, !DIExpression(), !85)
  br label %28, !dbg !118

28:                                               ; preds = %24, %20
  %29 = phi float [ %27, %24 ], [ %22, %20 ], !dbg !85
    #dbg_value(float %29, !55, !DIExpression(), !85)
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef %1, float noundef -1.000000e+00) #12, !dbg !119
  call void @Vec3_Normalize(ptr noundef nonnull %10, ptr noundef nonnull %10) #12, !dbg !120
  call void @Vec3_Cross(ptr noundef nonnull %14, ptr noundef nonnull %10, ptr noundef nonnull %12) #12, !dbg !121
  call void @Vec3_Normalize(ptr noundef nonnull %14, ptr noundef nonnull %14) #12, !dbg !122
  call void @Vec3_Cross(ptr noundef nonnull %13, ptr noundef nonnull %10, ptr noundef nonnull %14) #12, !dbg !123
  call void @Vec3_Normalize(ptr noundef nonnull %13, ptr noundef nonnull %13) #12, !dbg !124
    #dbg_value(i32 0, !61, !DIExpression(), !85)
  %30 = icmp sgt i32 %3, 0, !dbg !125
  br i1 %30, label %31, label %74, !dbg !126

31:                                               ; preds = %28, %31
  %32 = phi i32 [ %72, %31 ], [ 0, %28 ]
    #dbg_value(i32 %32, !61, !DIExpression(), !85)
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %2, ptr noundef nonnull %8) #12, !dbg !127
  %33 = call i32 @Port_Rand() #12, !dbg !128
  %34 = sitofp i32 %33 to float, !dbg !129
  %35 = fdiv float %34, 0x41DFFFFFE0000000, !dbg !130
  %36 = fmul float %35, 0x401921FB40000000, !dbg !131
    #dbg_value(float %36, !57, !DIExpression(), !85)
  %37 = call i32 @Port_Rand() #12, !dbg !132
  %38 = sitofp i32 %37 to float, !dbg !133
  %39 = fdiv float %38, 0x41DFFFFFE0000000, !dbg !134
  %40 = fmul float %39, 0x3FFCCCCCC0000000, !dbg !135
  %41 = fadd float %40, 0x3FB9999980000000, !dbg !136
  %42 = fmul float %29, %41, !dbg !137
    #dbg_value(float %42, !58, !DIExpression(), !85)
  %43 = call i32 @Port_Rand() #12, !dbg !138
  %44 = sitofp i32 %43 to float, !dbg !139
  %45 = fdiv float %44, 0x41DFFFFFE0000000, !dbg !140
  %46 = fmul float %45, 2.000000e+00, !dbg !141
  %47 = fadd float %46, 1.500000e+00, !dbg !142
  %48 = fmul float %29, %47, !dbg !143
    #dbg_value(float %48, !59, !DIExpression(), !85)
  %49 = call float @Mathf_Cos(float noundef %36) #12, !dbg !144
  %50 = fmul float %49, %42, !dbg !145
    #dbg_value(float %50, !62, !DIExpression(), !146)
    #dbg_value(ptr addrspace(271) poison, !66, !DIExpression(), !146)
    #dbg_value(ptr addrspace(271) poison, !67, !DIExpression(), !146)
  call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef nonnull %14, float noundef %50) #12, !dbg !147
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %11) #12, !dbg !148
  %51 = call float @Mathf_Sin(float noundef %36) #12, !dbg !149
  %52 = fmul float %51, %42, !dbg !150
    #dbg_value(float %52, !68, !DIExpression(), !151)
    #dbg_value(ptr addrspace(271) poison, !70, !DIExpression(), !151)
    #dbg_value(ptr addrspace(271) poison, !71, !DIExpression(), !151)
  call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef nonnull %13, float noundef %52) #12, !dbg !152
  call void @Vec4_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %11) #12, !dbg !153
  call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef nonnull %10, float noundef %48) #12, !dbg !154
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %11) #12, !dbg !155
  %53 = call i32 @Port_Rand() #12, !dbg !156
  %54 = sitofp i32 %53 to float, !dbg !157
  %55 = fdiv float %54, 0x41DFFFFFE0000000, !dbg !158
  %56 = fmul float %55, 3.000000e+00, !dbg !159
  %57 = fadd float %56, 2.000000e+00, !dbg !160
  %58 = fmul float %29, %57, !dbg !161
    #dbg_value(float %58, !72, !DIExpression(), !162)
    #dbg_value(ptr addrspace(271) poison, !74, !DIExpression(), !162)
    #dbg_value(ptr addrspace(271) poison, !75, !DIExpression(), !162)
  call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef nonnull %10, float noundef %58) #12, !dbg !163
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %8, ptr noundef nonnull %11) #12, !dbg !164
  %59 = call i32 @Port_Rand() #12, !dbg !165
  %60 = sitofp i32 %59 to float, !dbg !166
  %61 = fdiv float %60, 0x41DFFFFFE0000000, !dbg !167
  %62 = fmul float %61, 2.000000e+00, !dbg !168
  %63 = fadd float %62, 5.000000e-01, !dbg !169
  %64 = call float @BtlCharApi_GetHeight(i32 noundef %0) #12, !dbg !170
  %65 = fmul float %64, 0x3FA9999980000000, !dbg !171
  %66 = fmul float %65, %63, !dbg !172
    #dbg_value(float %66, !60, !DIExpression(), !85)
    #dbg_value(float 0x3FB3333320000000, !76, !DIExpression(), !93)
  %67 = call i32 @Port_Rand() #12, !dbg !173
  %68 = sitofp i32 %67 to float, !dbg !174
  %69 = fdiv float %68, 0x41DFFFFFE0000000, !dbg !175
  %70 = fmul float %6, %69, !dbg !176
  %71 = fadd float %5, %70, !dbg !177
    #dbg_value(float %71, !78, !DIExpression(), !93)
    #dbg_value(float %66, !79, !DIExpression(), !93)
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #11, !dbg !178
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %17, ptr noundef nonnull align 16 dereferenceable(16) %10, i64 16, i1 false), !dbg !179, !DIAssignID !180
    #dbg_assign(i1 poison, !80, !DIExpression(), !180, ptr poison, !DIExpression(), !93)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #11, !dbg !178
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %16, ptr noundef nonnull align 16 dereferenceable(16) %9, i64 16, i1 false), !dbg !181, !DIAssignID !182
    #dbg_assign(i1 poison, !81, !DIExpression(), !182, ptr poison, !DIExpression(), !93)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #11, !dbg !178
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %15, ptr noundef nonnull align 16 dereferenceable(16) %8, i64 16, i1 false), !dbg !183, !DIAssignID !184
    #dbg_assign(i1 poison, !82, !DIExpression(), !184, ptr poison, !DIExpression(), !93)
    #dbg_value(i32 %0, !83, !DIExpression(), !93)
  call void @EftSpdLine_AddStreak(i32 noundef %0, ptr dead_on_return noundef nonnull %15, ptr dead_on_return noundef nonnull %16, ptr dead_on_return noundef nonnull %17, float noundef %66, float noundef %71, float noundef 0x3FB3333320000000) #13, !dbg !178
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #11, !dbg !178
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #11, !dbg !178
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #11, !dbg !178
  %72 = add nuw nsw i32 %32, 1, !dbg !185
    #dbg_value(i32 %72, !61, !DIExpression(), !85)
  %73 = icmp eq i32 %72, %3, !dbg !186
  br i1 %73, label %74, label %31, !dbg !187, !llvm.loop !188

74:                                               ; preds = %31, %28, %7
  %75 = phi i32 [ 0, %7 ], [ 1, %28 ], [ 1, %31 ], !dbg !85
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !191
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !191
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !191
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !191
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !191
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !191
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !191
  ret i32 %75, !dbg !192
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: noimplicitfloat
declare !dbg !193 dso_local float @BtlCharApi_GetPartUnk5C(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !196 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !199 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !202 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !205 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !208 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !211 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !214 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !217 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !218 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !219 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_AddStreak(i32 noundef %0, ptr dead_on_return noundef %1, ptr dead_on_return noundef %2, ptr dead_on_return noundef %3, float noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #0 !dbg !220 {
    #dbg_value(i32 %0, !224, !DIExpression(), !265)
    #dbg_value(ptr %1, !225, !DIExpression(DW_OP_deref), !265)
    #dbg_value(ptr %2, !226, !DIExpression(DW_OP_deref), !265)
    #dbg_value(ptr %3, !227, !DIExpression(DW_OP_deref), !265)
    #dbg_value(float %4, !228, !DIExpression(), !265)
    #dbg_value(float %5, !229, !DIExpression(), !265)
    #dbg_value(float %6, !230, !DIExpression(), !265)
  %8 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !266
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2400, !dbg !275
    #dbg_value(ptr addrspace(271) %9, !272, !DIExpression(), !276)
    #dbg_value(i32 0, !273, !DIExpression(), !276)
  br label %10, !dbg !277

10:                                               ; preds = %44, %7
  %11 = phi i32 [ 0, %7 ], [ %45, %44 ]
  %12 = phi ptr addrspace(271) [ %9, %7 ], [ %46, %44 ]
    #dbg_value(i32 %11, !273, !DIExpression(), !276)
    #dbg_value(ptr addrspace(271) %12, !272, !DIExpression(), !276)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 68, !dbg !278
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !278
  %15 = icmp eq i32 %14, 0, !dbg !282
  br i1 %15, label %24, label %28, !dbg !283

16:                                               ; preds = %40
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 384
  br label %24, !dbg !284

18:                                               ; preds = %36
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 288
  br label %24, !dbg !284

20:                                               ; preds = %32
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 192
  br label %24, !dbg !284

22:                                               ; preds = %28
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 96
  br label %24, !dbg !284

24:                                               ; preds = %10, %22, %20, %18, %16
  %25 = phi ptr addrspace(271) [ %23, %22 ], [ %21, %20 ], [ %19, %18 ], [ %17, %16 ], [ %12, %10 ]
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !284
  %27 = tail call ptr @memset(ptr noundef %26, i32 noundef 0, i32 noundef 96) #12, !dbg !286
  br label %48, !dbg !287

28:                                               ; preds = %10
    #dbg_value(i32 %11, !273, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !276)
    #dbg_value(ptr addrspace(271) %12, !272, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !276)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 164, !dbg !278
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !278
  %31 = icmp eq i32 %30, 0, !dbg !288
  br i1 %31, label %22, label %32, !dbg !289

32:                                               ; preds = %28
    #dbg_value(i32 %11, !273, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !276)
    #dbg_value(ptr addrspace(271) %12, !272, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !276)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 260, !dbg !278
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !278
  %35 = icmp eq i32 %34, 0, !dbg !290
  br i1 %35, label %20, label %36, !dbg !291

36:                                               ; preds = %32
    #dbg_value(i32 %11, !273, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !276)
    #dbg_value(ptr addrspace(271) %12, !272, !DIExpression(DW_OP_plus_uconst, 288, DW_OP_stack_value), !276)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 356, !dbg !278
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !278
  %39 = icmp eq i32 %38, 0, !dbg !292
  br i1 %39, label %18, label %40, !dbg !293

40:                                               ; preds = %36
    #dbg_value(i32 %11, !273, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !276)
    #dbg_value(ptr addrspace(271) %12, !272, !DIExpression(DW_OP_plus_uconst, 384, DW_OP_stack_value), !276)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 452, !dbg !278
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !278
  %43 = icmp eq i32 %42, 0, !dbg !294
  br i1 %43, label %16, label %44, !dbg !295

44:                                               ; preds = %40
  %45 = add nuw nsw i32 %11, 5, !dbg !296
    #dbg_value(i32 %45, !273, !DIExpression(), !276)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 480, !dbg !297
    #dbg_value(ptr addrspace(271) %46, !272, !DIExpression(), !276)
  %47 = icmp eq i32 %45, 40, !dbg !298
  br i1 %47, label %48, label %10, !dbg !299, !llvm.loop !300

48:                                               ; preds = %44, %24
  %49 = phi ptr [ %26, %24 ], [ null, %44 ], !dbg !276
  %50 = addrspacecast ptr %49 to ptr addrspace(271), !dbg !303
    #dbg_value(ptr addrspace(271) %50, !231, !DIExpression(), !265)
  %51 = icmp eq ptr addrspace(271) %50, null, !dbg !304
  br i1 %51, label %93, label %52, !dbg !305

52:                                               ; preds = %48
  %53 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !306
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 6332, !dbg !307
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !307
  %56 = icmp eq ptr addrspace(271) %55, null, !dbg !308
  br i1 %56, label %57, label %58, !dbg !309

57:                                               ; preds = %52
  store ptr addrspace(271) %50, ptr addrspace(271) %54, align 4, !dbg !310
  br label %61, !dbg !312

58:                                               ; preds = %52
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 6336, !dbg !313
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 8, !dbg !314
    #dbg_value(ptr addrspace(271) %60, !260, !DIExpression(), !315)
  br label %61

61:                                               ; preds = %58, %57
  %62 = phi ptr addrspace(271) [ null, %57 ], [ %60, %58 ], !dbg !316
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 76, !dbg !316
  store ptr addrspace(271) %62, ptr addrspace(271) %63, align 4, !dbg !316
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 80, !dbg !316
  store ptr addrspace(271) null, ptr addrspace(271) %64, align 4, !dbg !316
  %65 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !317
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 6336, !dbg !319
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 8, !dbg !319
  %68 = icmp eq ptr addrspace(271) %67, null, !dbg !320
  br i1 %68, label %72, label %69, !dbg !321

69:                                               ; preds = %61
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 80, !dbg !322
  store ptr addrspace(271) %50, ptr addrspace(271) %70, align 4, !dbg !324
  %71 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !325
  br label %72, !dbg !326

72:                                               ; preds = %69, %61
  %73 = phi ptr addrspace(271) [ %71, %69 ], [ %65, %61 ], !dbg !325
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 6336, !dbg !327
  store ptr addrspace(271) %50, ptr addrspace(271) %74, align 8, !dbg !328
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 48, !dbg !329
  store i32 %0, ptr addrspace(271) %75, align 4, !dbg !330
  tail call void @Vec4_Copy(ptr noundef %49, ptr noundef %1) #12, !dbg !331
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !332
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !333
  tail call void @Vec4_Copy(ptr noundef %77, ptr noundef %2) #12, !dbg !334
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 32, !dbg !335
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !336
  tail call void @Vec4_Copy(ptr noundef %79, ptr noundef %3) #12, !dbg !337
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 52, !dbg !338
  store float %4, ptr addrspace(271) %80, align 4, !dbg !339
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 56, !dbg !340
  store float %6, ptr addrspace(271) %81, align 4, !dbg !341
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 60, !dbg !342
  store float 1.600000e+02, ptr addrspace(271) %82, align 4, !dbg !343
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 68, !dbg !344
  store i32 1, ptr addrspace(271) %83, align 4, !dbg !345
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 72, !dbg !346
  store i8 0, ptr addrspace(271) %84, align 4, !dbg !347
  %85 = fmul float %5, 3.000000e+01, !dbg !348
  %86 = fdiv float 1.600000e+02, %85, !dbg !349
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 64, !dbg !350
  store float %86, ptr addrspace(271) %87, align 4, !dbg !351
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 73, !dbg !352
  store i8 0, ptr addrspace(271) %88, align 1, !dbg !353
  %89 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !354
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 6244, !dbg !355
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !356
  %92 = add nsw i32 %91, 1, !dbg !357
  store i32 %92, ptr addrspace(271) %90, align 4, !dbg !358
  br label %93, !dbg !359

93:                                               ; preds = %72, %48
  ret void, !dbg !360
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_Init() local_unnamed_addr #0 !dbg !361 {
  %1 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !382
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !383
  br i1 %2, label %3, label %8, !dbg !384

3:                                                ; preds = %0
    #dbg_value(i64 6352, !365, !DIExpression(), !385)
  %4 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !386
    #dbg_value(i32 %4, !370, !DIExpression(), !385)
  %5 = tail call ptr @BtlPool_Alloc(i32 noundef %4, i32 noundef 6352) #12, !dbg !387
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !388
  store ptr addrspace(271) %6, ptr @gEftSpdLine, align 4, !dbg !389
  %7 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 6352) #12, !dbg !390
  br label %8, !dbg !391

8:                                                ; preds = %3, %0
  %9 = tail call ptr @BtlScene_GetCommonEntry(i32 noundef 567) #12, !dbg !392
    #dbg_value(ptr %9, !371, !DIExpression(), !393)
  %10 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !394
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 6248, !dbg !395
    #dbg_value(ptr addrspace(271) %11, !374, !DIExpression(), !393)
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !396
  tail call void @EftTexSet_Load4(ptr noundef %12, ptr noundef %9) #12, !dbg !397
  ret void, !dbg !398
}

; Function Attrs: noimplicitfloat
declare !dbg !399 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !400 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !404 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !407 dso_local ptr @BtlScene_GetCommonEntry(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !410 dso_local void @EftTexSet_Load4(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_Term() local_unnamed_addr #0 !dbg !414 {
  %1 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !467
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !468
  br i1 %2, label %6, label %3, !dbg !469

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !416, !DIExpression(), !470)
  %4 = tail call i32 @BtlPool_GetCurrent() #12, !dbg !471
    #dbg_value(i32 %4, !466, !DIExpression(), !470)
  %5 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !472
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #12, !dbg !473
  store ptr addrspace(271) null, ptr @gEftSpdLine, align 4, !dbg !474
  br label %6, !dbg !475

6:                                                ; preds = %3, %0
  ret void, !dbg !476
}

; Function Attrs: noimplicitfloat
declare !dbg !477 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_Update() local_unnamed_addr #0 !dbg !480 {
  %1 = tail call ptr @Battle_GetWork() #12, !dbg !481
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !489
  %3 = load i64, ptr %2, align 8, !dbg !489
  %4 = and i64 %3, 256, !dbg !490
  %5 = icmp eq i64 %4, 0, !dbg !491
  br i1 %5, label %6, label %44, !dbg !492

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !493
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 6324, !dbg !495
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !496
    #dbg_value(ptr addrspace(271) %9, !485, !DIExpression(), !497)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !498
  br i1 %10, label %44, label %11, !dbg !499

11:                                               ; preds = %6, %42
  %12 = phi ptr addrspace(271) [ %16, %42 ], [ %9, %6 ]
    #dbg_value(ptr addrspace(271) %12, !485, !DIExpression(), !497)
    #dbg_value(ptr addrspace(271) %12, !486, !DIExpression(), !497)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !500
  %14 = tail call i32 @EftSpdLine_StepTrail(ptr noundef %13) #13, !dbg !502
    #dbg_value(i32 %14, !487, !DIExpression(), !497)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 76, !dbg !503
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !504
    #dbg_value(ptr addrspace(271) %16, !485, !DIExpression(), !497)
  %17 = icmp eq i32 %14, 0, !dbg !505
  br i1 %17, label %42, label %18, !dbg !507

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !508
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !510
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !511
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !511
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !513
  br i1 %22, label %23, label %26, !dbg !514

23:                                               ; preds = %18
  %24 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !515
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 6324, !dbg !517
  store ptr addrspace(271) %16, ptr addrspace(271) %25, align 4, !dbg !518
  br label %28, !dbg !519

26:                                               ; preds = %18
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 76, !dbg !520
  store ptr addrspace(271) %16, ptr addrspace(271) %27, align 4, !dbg !522
  br label %28

28:                                               ; preds = %26, %23
  %29 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !523
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !525
  %31 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !526
  br i1 %30, label %32, label %35, !dbg !527

32:                                               ; preds = %28
  %33 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !528
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 6328, !dbg !530
  store ptr addrspace(271) %31, ptr addrspace(271) %34, align 8, !dbg !531
  br label %37, !dbg !532

35:                                               ; preds = %28
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 72, !dbg !533
  store ptr addrspace(271) %31, ptr addrspace(271) %36, align 4, !dbg !535
  br label %37

37:                                               ; preds = %35, %32
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !536
  store ptr addrspace(271) null, ptr addrspace(271) %15, align 4, !dbg !537
  %38 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !538
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 6240, !dbg !539
  %40 = load i32, ptr addrspace(271) %39, align 8, !dbg !540
  %41 = add nsw i32 %40, -1, !dbg !541
  store i32 %41, ptr addrspace(271) %39, align 8, !dbg !542
  br label %42, !dbg !543

42:                                               ; preds = %37, %11
    #dbg_value(ptr addrspace(271) %16, !485, !DIExpression(), !497)
  %43 = icmp eq ptr addrspace(271) %16, null, !dbg !544
  br i1 %43, label %44, label %11, !dbg !545, !llvm.loop !546

44:                                               ; preds = %42, %0, %6
  tail call void @EftSpdLine_UpdateStreaks() #13, !dbg !549
    #dbg_value(i32 1, !550, !DIExpression(), !556)
    #dbg_value(i32 0, !555, !DIExpression(), !556)
  %45 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !558
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 6240, !dbg !560
  %47 = load i32, ptr addrspace(271) %46, align 8, !dbg !560
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 6244, !dbg !561
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !561
  %50 = sub i32 0, %49, !dbg !562
  %51 = icmp eq i32 %47, %50, !dbg !562
  br i1 %51, label %56, label %52, !dbg !563

52:                                               ; preds = %44
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 6248, !dbg !564
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !566
  tail call void @EftTexSet_Keep4(ptr noundef %54, i32 noundef 1, i32 noundef 0) #12, !dbg !567
  %55 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !568
  br label %56, !dbg !569

56:                                               ; preds = %44, %52
  %57 = phi ptr addrspace(271) [ %55, %52 ], [ %45, %44 ]
  %58 = phi i32 [ 1, %52 ], [ 0, %44 ]
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 6320, !dbg !570
  store i32 %58, ptr addrspace(271) %59, align 8, !dbg !570
  ret void, !dbg !571
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_UpdateTrails() local_unnamed_addr #0 !dbg !483 {
  %1 = tail call ptr @Battle_GetWork() #12, !dbg !572
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !573
  %3 = load i64, ptr %2, align 8, !dbg !573
  %4 = and i64 %3, 256, !dbg !574
  %5 = icmp eq i64 %4, 0, !dbg !575
  br i1 %5, label %6, label %44, !dbg !576

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !577
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 6324, !dbg !578
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !579
    #dbg_value(ptr addrspace(271) %9, !485, !DIExpression(), !580)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !581
  br i1 %10, label %44, label %11, !dbg !582

11:                                               ; preds = %6, %42
  %12 = phi ptr addrspace(271) [ %16, %42 ], [ %9, %6 ]
    #dbg_value(ptr addrspace(271) %12, !485, !DIExpression(), !580)
    #dbg_value(ptr addrspace(271) %12, !486, !DIExpression(), !580)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !583
  %14 = tail call i32 @EftSpdLine_StepTrail(ptr noundef %13) #13, !dbg !584
    #dbg_value(i32 %14, !487, !DIExpression(), !580)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 76, !dbg !585
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !586
    #dbg_value(ptr addrspace(271) %16, !485, !DIExpression(), !580)
  %17 = icmp eq i32 %14, 0, !dbg !587
  br i1 %17, label %42, label %18, !dbg !588

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !589
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !590
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 72, !dbg !591
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !591
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !592
  br i1 %22, label %23, label %26, !dbg !593

23:                                               ; preds = %18
  %24 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !594
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 6324, !dbg !595
  store ptr addrspace(271) %16, ptr addrspace(271) %25, align 4, !dbg !596
  br label %28, !dbg !597

26:                                               ; preds = %18
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 76, !dbg !598
  store ptr addrspace(271) %16, ptr addrspace(271) %27, align 4, !dbg !599
  br label %28

28:                                               ; preds = %26, %23
  %29 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !600
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !601
  %31 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !602
  br i1 %30, label %32, label %35, !dbg !603

32:                                               ; preds = %28
  %33 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !604
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 6328, !dbg !605
  store ptr addrspace(271) %31, ptr addrspace(271) %34, align 8, !dbg !606
  br label %37, !dbg !607

35:                                               ; preds = %28
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 72, !dbg !608
  store ptr addrspace(271) %31, ptr addrspace(271) %36, align 4, !dbg !609
  br label %37

37:                                               ; preds = %35, %32
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !610
  store ptr addrspace(271) null, ptr addrspace(271) %15, align 4, !dbg !611
  %38 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !612
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 6240, !dbg !613
  %40 = load i32, ptr addrspace(271) %39, align 8, !dbg !614
  %41 = add nsw i32 %40, -1, !dbg !615
  store i32 %41, ptr addrspace(271) %39, align 8, !dbg !616
  br label %42, !dbg !617

42:                                               ; preds = %37, %11
    #dbg_value(ptr addrspace(271) %16, !485, !DIExpression(), !580)
  %43 = icmp eq ptr addrspace(271) %16, null, !dbg !618
  br i1 %43, label %44, label %11, !dbg !619, !llvm.loop !620

44:                                               ; preds = %42, %6, %0
  ret void, !dbg !623
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_UpdateStreaks() local_unnamed_addr #0 !dbg !624 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !629
  %2 = tail call ptr @Battle_GetWork() #12, !dbg !630
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 6640, !dbg !632
  %4 = load i64, ptr %3, align 8, !dbg !632
  %5 = and i64 %4, 256, !dbg !633
  %6 = icmp eq i64 %5, 0, !dbg !634
  br i1 %6, label %7, label %68, !dbg !635

7:                                                ; preds = %0
  %8 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !636
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 6332, !dbg !638
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !639
    #dbg_value(ptr addrspace(271) %10, !626, !DIExpression(), !640)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !641
  br i1 %11, label %68, label %12, !dbg !642

12:                                               ; preds = %7, %65
  %13 = phi ptr addrspace(271) [ %66, %65 ], [ %10, %7 ]
    #dbg_value(ptr addrspace(271) %13, !626, !DIExpression(), !640)
    #dbg_value(ptr addrspace(271) %13, !627, !DIExpression(), !640)
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !643
    #dbg_assign(i1 poison, !645, !DIExpression(), !629, ptr %1, !DIExpression(), !651)
    #dbg_value(ptr %14, !650, !DIExpression(), !651)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #11, !dbg !653
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 68, !dbg !654
  %16 = load i32, ptr %15, align 4, !dbg !654
  %17 = and i32 %16, 1, !dbg !656
  %18 = icmp eq i32 %17, 0, !dbg !657
  br i1 %18, label %19, label %22, !dbg !658

19:                                               ; preds = %12
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 60
  %21 = load float, ptr %20, align 4, !dbg !659
  br label %32, !dbg !658

22:                                               ; preds = %12
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 32, !dbg !661
  %24 = getelementptr inbounds nuw i8, ptr %14, i64 52, !dbg !663
  %25 = load float, ptr %24, align 4, !dbg !663
  call void @Vec4_Scale(ptr noundef nonnull %1, ptr noundef nonnull %23, float noundef %25) #12, !dbg !664
  call void @Vec4_Add(ptr noundef nonnull %14, ptr noundef nonnull %14, ptr noundef nonnull %1) #12, !dbg !665
  %26 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !666
  call void @Vec4_Add(ptr noundef nonnull %26, ptr noundef nonnull %26, ptr noundef nonnull %1) #12, !dbg !667
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 64, !dbg !668
  %28 = load float, ptr %27, align 4, !dbg !668
  %29 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !669
  %30 = load float, ptr %29, align 4, !dbg !670
  %31 = fsub float %30, %28, !dbg !671
  store float %31, ptr %29, align 4, !dbg !672
  br label %32, !dbg !673

32:                                               ; preds = %22, %19
  %33 = phi float [ %21, %19 ], [ %31, %22 ], !dbg !659
  %34 = fcmp ugt float %33, 0.000000e+00, !dbg !674
  br i1 %34, label %35, label %38, !dbg !675

35:                                               ; preds = %32
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !676
    #dbg_value(i32 0, !628, !DIExpression(), !640)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !677
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !678
    #dbg_value(ptr addrspace(271) %37, !626, !DIExpression(), !640)
  br label %65, !dbg !679

38:                                               ; preds = %32
  %39 = getelementptr inbounds nuw i8, ptr %14, i64 60, !dbg !659
  store float 0.000000e+00, ptr %39, align 4, !dbg !681
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !676
    #dbg_value(i32 1, !628, !DIExpression(), !640)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !677
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !683
    #dbg_value(ptr addrspace(271) %41, !626, !DIExpression(), !640)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 68, !dbg !684
  store i32 0, ptr addrspace(271) %42, align 4, !dbg !686
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 76, !dbg !687
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !687
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !689
  br i1 %45, label %46, label %49, !dbg !690

46:                                               ; preds = %38
  %47 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !691
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 6332, !dbg !693
  store ptr addrspace(271) %41, ptr addrspace(271) %48, align 4, !dbg !694
  br label %51, !dbg !695

49:                                               ; preds = %38
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 80, !dbg !696
  store ptr addrspace(271) %41, ptr addrspace(271) %50, align 4, !dbg !698
  br label %51

51:                                               ; preds = %49, %46
  %52 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !699
  %53 = icmp eq ptr addrspace(271) %52, null, !dbg !701
  %54 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !702
  br i1 %53, label %55, label %58, !dbg !703

55:                                               ; preds = %51
  %56 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !704
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 6336, !dbg !706
  store ptr addrspace(271) %54, ptr addrspace(271) %57, align 8, !dbg !707
  br label %60, !dbg !708

58:                                               ; preds = %51
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 76, !dbg !709
  store ptr addrspace(271) %54, ptr addrspace(271) %59, align 4, !dbg !711
  br label %60

60:                                               ; preds = %58, %55
  store ptr addrspace(271) null, ptr addrspace(271) %43, align 4, !dbg !712
  store ptr addrspace(271) null, ptr addrspace(271) %40, align 4, !dbg !713
  %61 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !714
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 6244, !dbg !715
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !716
  %64 = add nsw i32 %63, -1, !dbg !717
  store i32 %64, ptr addrspace(271) %62, align 4, !dbg !718
  br label %65, !dbg !719

65:                                               ; preds = %35, %60
  %66 = phi ptr addrspace(271) [ %37, %35 ], [ %41, %60 ]
    #dbg_value(ptr addrspace(271) %66, !626, !DIExpression(), !640)
  %67 = icmp eq ptr addrspace(271) %66, null, !dbg !720
  br i1 %67, label %68, label %12, !dbg !721, !llvm.loop !722

68:                                               ; preds = %65, %7, %0
  ret void, !dbg !725
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_UpdateTexture(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !551 {
    #dbg_value(i32 %0, !550, !DIExpression(), !726)
    #dbg_value(i32 %1, !555, !DIExpression(), !726)
  %3 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !727
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 6240, !dbg !728
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !728
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 6244, !dbg !729
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !729
  %8 = sub i32 0, %7, !dbg !730
  %9 = icmp eq i32 %5, %8, !dbg !730
  br i1 %9, label %14, label %10, !dbg !731

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 6248, !dbg !732
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !733
  tail call void @EftTexSet_Keep4(ptr noundef %12, i32 noundef %0, i32 noundef %1) #12, !dbg !734
  %13 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !735
  br label %14, !dbg !736

14:                                               ; preds = %2, %10
  %15 = phi ptr addrspace(271) [ %13, %10 ], [ %3, %2 ]
  %16 = phi i32 [ 1, %10 ], [ 0, %2 ]
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 6320, !dbg !737
  store i32 %16, ptr addrspace(271) %17, align 8, !dbg !737
  ret void, !dbg !738
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftSpdLine_Stub() local_unnamed_addr #4 !dbg !739 {
  ret void, !dbg !740
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_Draw() local_unnamed_addr #0 !dbg !741 {
  tail call void @Vu0Cur_Push() #12, !dbg !742
  %1 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !743
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 320, !dbg !744
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !745
  tail call void @Vu0Cur_LoadMtx(ptr noundef %3) #12, !dbg !746
  tail call void @EftSpdLine_DrawTrails() #13, !dbg !747
  tail call void @EftSpdLine_DrawStreaks() #13, !dbg !748
  tail call void @Vu0Cur_Pop() #12, !dbg !749
  ret void, !dbg !750
}

; Function Attrs: noimplicitfloat
declare !dbg !751 dso_local void @Vu0Cur_Push() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !752 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_DrawTrails() local_unnamed_addr #0 !dbg !762 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !769
    #dbg_assign(i1 poison, !764, !DIExpression(), !769, ptr %1, !DIExpression(), !770)
  %2 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !771
    #dbg_assign(i1 poison, !765, !DIExpression(), !771, ptr %2, !DIExpression(), !770)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #11, !dbg !772
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !773
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !774
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !775
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !776
  call void @Mtx_Copy(ptr noundef nonnull %1, ptr noundef %5) #12, !dbg !777
  %6 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !778
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 6324, !dbg !779
    #dbg_value(ptr addrspace(271) poison, !767, !DIExpression(), !770)
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !780
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !781
  br i1 %9, label %36, label %10, !dbg !783

10:                                               ; preds = %0, %32
  %11 = phi ptr addrspace(271) [ %34, %32 ], [ %8, %0 ]
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !784
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !784
  %14 = and i32 %13, 1, !dbg !787
  %15 = icmp eq i32 %14, 0, !dbg !788
  br i1 %15, label %32, label %16, !dbg !789

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !790
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !790
  %19 = call i32 @BtlScene_IsCharInView(i32 noundef %18) #12, !dbg !792
    #dbg_value(i32 %19, !768, !DIExpression(), !770)
  %20 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !793
  call void @EftSpdLine_BuildTrailQuad(ptr noundef nonnull %2, ptr noundef %20) #13, !dbg !794
  %21 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !795
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 6248, !dbg !796
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 68, !dbg !797
  %24 = load i8, ptr addrspace(271) %23, align 4, !dbg !797
  %25 = zext i8 %24 to i32, !dbg !795
  %26 = getelementptr inbounds nuw %struct.EftSpdTex, ptr addrspace(271) %22, i32 %25, !dbg !795
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !798
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !799
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !799
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 69, !dbg !800
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !800
  call void @EftSpdLine_DrawQuad(ptr noundef nonnull %2, ptr nonnull poison, ptr noundef %27, float noundef 2.550000e+02, float noundef 2.550000e+02, float noundef 2.550000e+02, float noundef %29, i8 noundef %31, i32 noundef %19) #13, !dbg !801
  br label %32, !dbg !802

32:                                               ; preds = %10, %16
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 76, !dbg !803
    #dbg_value(ptr addrspace(271) poison, !767, !DIExpression(), !770)
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !804
    #dbg_value(ptr addrspace(271) %34, !767, !DIExpression(), !770)
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !805
  br i1 %35, label %36, label %10, !dbg !806, !llvm.loop !807

36:                                               ; preds = %32, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !810
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !810
  ret void, !dbg !811
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_DrawStreaks() local_unnamed_addr #0 !dbg !812 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !818
    #dbg_assign(i1 poison, !814, !DIExpression(), !818, ptr %1, !DIExpression(), !819)
  %2 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !820
    #dbg_assign(i1 poison, !815, !DIExpression(), !820, ptr %2, !DIExpression(), !819)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #11, !dbg !821
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !822
  %3 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !823
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 6320, !dbg !825
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !825
  %6 = icmp eq i32 %5, 0, !dbg !826
  br i1 %6, label %41, label %7, !dbg !827

7:                                                ; preds = %0
  %8 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !828
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 320, !dbg !829
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !830
  call void @Mtx_Copy(ptr noundef nonnull %1, ptr noundef %10) #12, !dbg !831
  %11 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !832
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 6332, !dbg !833
    #dbg_value(ptr addrspace(271) poison, !816, !DIExpression(), !819)
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !834
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !835
  br i1 %14, label %41, label %15, !dbg !837

15:                                               ; preds = %7, %37
  %16 = phi ptr addrspace(271) [ %39, %37 ], [ %13, %7 ]
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 68, !dbg !838
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !838
  %19 = and i32 %18, 1, !dbg !841
  %20 = icmp eq i32 %19, 0, !dbg !842
  br i1 %20, label %37, label %21, !dbg !843

21:                                               ; preds = %15
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 48, !dbg !844
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !844
  %24 = call i32 @BtlScene_IsCharInView(i32 noundef %23) #12, !dbg !846
    #dbg_value(i32 %24, !817, !DIExpression(), !819)
  %25 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !847
  call void @EftSpdLine_BuildStreakQuad(ptr noundef nonnull %2, ptr noundef %25) #13, !dbg !848
  %26 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !849
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 6248, !dbg !850
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 72, !dbg !851
  %29 = load i8, ptr addrspace(271) %28, align 4, !dbg !851
  %30 = zext i8 %29 to i32, !dbg !849
  %31 = getelementptr inbounds nuw %struct.EftSpdTex, ptr addrspace(271) %27, i32 %30, !dbg !849
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !852
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 60, !dbg !853
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !853
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 73, !dbg !854
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !854
  call void @EftSpdLine_DrawQuad(ptr noundef nonnull %2, ptr nonnull poison, ptr noundef %32, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %34, i8 noundef %36, i32 noundef %24) #13, !dbg !855
  br label %37, !dbg !856

37:                                               ; preds = %15, %21
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 80, !dbg !857
    #dbg_value(ptr addrspace(271) poison, !816, !DIExpression(), !819)
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !858
    #dbg_value(ptr addrspace(271) %39, !816, !DIExpression(), !819)
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !859
  br i1 %40, label %41, label %15, !dbg !860, !llvm.loop !861

41:                                               ; preds = %37, %7, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !864
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #11, !dbg !864
  ret void, !dbg !865
}

; Function Attrs: noimplicitfloat
declare !dbg !866 dso_local void @Vu0Cur_Pop() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @EftSpdLine_AllocTrail() local_unnamed_addr #0 !dbg !867 {
  %1 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !874
    #dbg_value(i32 0, !873, !DIExpression(), !875)
    #dbg_value(ptr addrspace(271) %1, !872, !DIExpression(), !875)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !876
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !876
  %4 = icmp eq i32 %3, 0, !dbg !880
  br i1 %4, label %5, label %9, !dbg !881

5:                                                ; preds = %149, %144, %139, %134, %129, %124, %119, %114, %109, %104, %99, %94, %89, %84, %79, %74, %69, %64, %59, %54, %49, %44, %39, %34, %29, %24, %19, %14, %9, %0
  %6 = phi ptr addrspace(271) [ %1, %0 ], [ %10, %9 ], [ %15, %14 ], [ %20, %19 ], [ %25, %24 ], [ %30, %29 ], [ %35, %34 ], [ %40, %39 ], [ %45, %44 ], [ %50, %49 ], [ %55, %54 ], [ %60, %59 ], [ %65, %64 ], [ %70, %69 ], [ %75, %74 ], [ %80, %79 ], [ %85, %84 ], [ %90, %89 ], [ %95, %94 ], [ %100, %99 ], [ %105, %104 ], [ %110, %109 ], [ %115, %114 ], [ %120, %119 ], [ %125, %124 ], [ %130, %129 ], [ %135, %134 ], [ %140, %139 ], [ %145, %144 ], [ %150, %149 ]
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !882
  %8 = tail call ptr @memset(ptr noundef %7, i32 noundef 0, i32 noundef 80) #12, !dbg !884
  br label %154, !dbg !885

9:                                                ; preds = %0
    #dbg_value(i32 1, !873, !DIExpression(), !875)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 80, !dbg !886
    #dbg_value(ptr addrspace(271) %10, !872, !DIExpression(), !875)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 144, !dbg !876
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !876
  %13 = icmp eq i32 %12, 0, !dbg !887
  br i1 %13, label %5, label %14, !dbg !888

14:                                               ; preds = %9
    #dbg_value(i32 2, !873, !DIExpression(), !875)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 160, !dbg !889
    #dbg_value(ptr addrspace(271) %15, !872, !DIExpression(), !875)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 224, !dbg !876
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !876
  %18 = icmp eq i32 %17, 0, !dbg !890
  br i1 %18, label %5, label %19, !dbg !891

19:                                               ; preds = %14
    #dbg_value(i32 3, !873, !DIExpression(), !875)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 240, !dbg !892
    #dbg_value(ptr addrspace(271) %20, !872, !DIExpression(), !875)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 304, !dbg !876
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !876
  %23 = icmp eq i32 %22, 0, !dbg !893
  br i1 %23, label %5, label %24, !dbg !894

24:                                               ; preds = %19
    #dbg_value(i32 4, !873, !DIExpression(), !875)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 320, !dbg !895
    #dbg_value(ptr addrspace(271) %25, !872, !DIExpression(), !875)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 384, !dbg !876
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !876
  %28 = icmp eq i32 %27, 0, !dbg !896
  br i1 %28, label %5, label %29, !dbg !897

29:                                               ; preds = %24
    #dbg_value(i32 5, !873, !DIExpression(), !875)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 400, !dbg !898
    #dbg_value(ptr addrspace(271) %30, !872, !DIExpression(), !875)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 464, !dbg !876
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !876
  %33 = icmp eq i32 %32, 0, !dbg !899
  br i1 %33, label %5, label %34, !dbg !900

34:                                               ; preds = %29
    #dbg_value(i32 6, !873, !DIExpression(), !875)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 480, !dbg !901
    #dbg_value(ptr addrspace(271) %35, !872, !DIExpression(), !875)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 544, !dbg !876
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !876
  %38 = icmp eq i32 %37, 0, !dbg !902
  br i1 %38, label %5, label %39, !dbg !903

39:                                               ; preds = %34
    #dbg_value(i32 7, !873, !DIExpression(), !875)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 560, !dbg !904
    #dbg_value(ptr addrspace(271) %40, !872, !DIExpression(), !875)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 624, !dbg !876
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !876
  %43 = icmp eq i32 %42, 0, !dbg !905
  br i1 %43, label %5, label %44, !dbg !906

44:                                               ; preds = %39
    #dbg_value(i32 8, !873, !DIExpression(), !875)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 640, !dbg !907
    #dbg_value(ptr addrspace(271) %45, !872, !DIExpression(), !875)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 704, !dbg !876
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !876
  %48 = icmp eq i32 %47, 0, !dbg !908
  br i1 %48, label %5, label %49, !dbg !909

49:                                               ; preds = %44
    #dbg_value(i32 9, !873, !DIExpression(), !875)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 720, !dbg !910
    #dbg_value(ptr addrspace(271) %50, !872, !DIExpression(), !875)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 784, !dbg !876
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !876
  %53 = icmp eq i32 %52, 0, !dbg !911
  br i1 %53, label %5, label %54, !dbg !912

54:                                               ; preds = %49
    #dbg_value(i32 10, !873, !DIExpression(), !875)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 800, !dbg !913
    #dbg_value(ptr addrspace(271) %55, !872, !DIExpression(), !875)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 864, !dbg !876
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !876
  %58 = icmp eq i32 %57, 0, !dbg !914
  br i1 %58, label %5, label %59, !dbg !915

59:                                               ; preds = %54
    #dbg_value(i32 11, !873, !DIExpression(), !875)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 880, !dbg !916
    #dbg_value(ptr addrspace(271) %60, !872, !DIExpression(), !875)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 944, !dbg !876
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !876
  %63 = icmp eq i32 %62, 0, !dbg !917
  br i1 %63, label %5, label %64, !dbg !918

64:                                               ; preds = %59
    #dbg_value(i32 12, !873, !DIExpression(), !875)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 960, !dbg !919
    #dbg_value(ptr addrspace(271) %65, !872, !DIExpression(), !875)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1024, !dbg !876
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !876
  %68 = icmp eq i32 %67, 0, !dbg !920
  br i1 %68, label %5, label %69, !dbg !921

69:                                               ; preds = %64
    #dbg_value(i32 13, !873, !DIExpression(), !875)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1040, !dbg !922
    #dbg_value(ptr addrspace(271) %70, !872, !DIExpression(), !875)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1104, !dbg !876
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !876
  %73 = icmp eq i32 %72, 0, !dbg !923
  br i1 %73, label %5, label %74, !dbg !924

74:                                               ; preds = %69
    #dbg_value(i32 14, !873, !DIExpression(), !875)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1120, !dbg !925
    #dbg_value(ptr addrspace(271) %75, !872, !DIExpression(), !875)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1184, !dbg !876
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !876
  %78 = icmp eq i32 %77, 0, !dbg !926
  br i1 %78, label %5, label %79, !dbg !927

79:                                               ; preds = %74
    #dbg_value(i32 15, !873, !DIExpression(), !875)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1200, !dbg !928
    #dbg_value(ptr addrspace(271) %80, !872, !DIExpression(), !875)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1264, !dbg !876
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !876
  %83 = icmp eq i32 %82, 0, !dbg !929
  br i1 %83, label %5, label %84, !dbg !930

84:                                               ; preds = %79
    #dbg_value(i32 16, !873, !DIExpression(), !875)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1280, !dbg !931
    #dbg_value(ptr addrspace(271) %85, !872, !DIExpression(), !875)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1344, !dbg !876
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !876
  %88 = icmp eq i32 %87, 0, !dbg !932
  br i1 %88, label %5, label %89, !dbg !933

89:                                               ; preds = %84
    #dbg_value(i32 17, !873, !DIExpression(), !875)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1360, !dbg !934
    #dbg_value(ptr addrspace(271) %90, !872, !DIExpression(), !875)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1424, !dbg !876
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !876
  %93 = icmp eq i32 %92, 0, !dbg !935
  br i1 %93, label %5, label %94, !dbg !936

94:                                               ; preds = %89
    #dbg_value(i32 18, !873, !DIExpression(), !875)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1440, !dbg !937
    #dbg_value(ptr addrspace(271) %95, !872, !DIExpression(), !875)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1504, !dbg !876
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !876
  %98 = icmp eq i32 %97, 0, !dbg !938
  br i1 %98, label %5, label %99, !dbg !939

99:                                               ; preds = %94
    #dbg_value(i32 19, !873, !DIExpression(), !875)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1520, !dbg !940
    #dbg_value(ptr addrspace(271) %100, !872, !DIExpression(), !875)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1584, !dbg !876
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !876
  %103 = icmp eq i32 %102, 0, !dbg !941
  br i1 %103, label %5, label %104, !dbg !942

104:                                              ; preds = %99
    #dbg_value(i32 20, !873, !DIExpression(), !875)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1600, !dbg !943
    #dbg_value(ptr addrspace(271) %105, !872, !DIExpression(), !875)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1664, !dbg !876
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !876
  %108 = icmp eq i32 %107, 0, !dbg !944
  br i1 %108, label %5, label %109, !dbg !945

109:                                              ; preds = %104
    #dbg_value(i32 21, !873, !DIExpression(), !875)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1680, !dbg !946
    #dbg_value(ptr addrspace(271) %110, !872, !DIExpression(), !875)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1744, !dbg !876
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !876
  %113 = icmp eq i32 %112, 0, !dbg !947
  br i1 %113, label %5, label %114, !dbg !948

114:                                              ; preds = %109
    #dbg_value(i32 22, !873, !DIExpression(), !875)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1760, !dbg !949
    #dbg_value(ptr addrspace(271) %115, !872, !DIExpression(), !875)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1824, !dbg !876
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !876
  %118 = icmp eq i32 %117, 0, !dbg !950
  br i1 %118, label %5, label %119, !dbg !951

119:                                              ; preds = %114
    #dbg_value(i32 23, !873, !DIExpression(), !875)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1840, !dbg !952
    #dbg_value(ptr addrspace(271) %120, !872, !DIExpression(), !875)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1904, !dbg !876
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !876
  %123 = icmp eq i32 %122, 0, !dbg !953
  br i1 %123, label %5, label %124, !dbg !954

124:                                              ; preds = %119
    #dbg_value(i32 24, !873, !DIExpression(), !875)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1920, !dbg !955
    #dbg_value(ptr addrspace(271) %125, !872, !DIExpression(), !875)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1984, !dbg !876
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !876
  %128 = icmp eq i32 %127, 0, !dbg !956
  br i1 %128, label %5, label %129, !dbg !957

129:                                              ; preds = %124
    #dbg_value(i32 25, !873, !DIExpression(), !875)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2000, !dbg !958
    #dbg_value(ptr addrspace(271) %130, !872, !DIExpression(), !875)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2064, !dbg !876
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !876
  %133 = icmp eq i32 %132, 0, !dbg !959
  br i1 %133, label %5, label %134, !dbg !960

134:                                              ; preds = %129
    #dbg_value(i32 26, !873, !DIExpression(), !875)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2080, !dbg !961
    #dbg_value(ptr addrspace(271) %135, !872, !DIExpression(), !875)
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2144, !dbg !876
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !876
  %138 = icmp eq i32 %137, 0, !dbg !962
  br i1 %138, label %5, label %139, !dbg !963

139:                                              ; preds = %134
    #dbg_value(i32 27, !873, !DIExpression(), !875)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2160, !dbg !964
    #dbg_value(ptr addrspace(271) %140, !872, !DIExpression(), !875)
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2224, !dbg !876
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !876
  %143 = icmp eq i32 %142, 0, !dbg !965
  br i1 %143, label %5, label %144, !dbg !966

144:                                              ; preds = %139
    #dbg_value(i32 28, !873, !DIExpression(), !875)
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2240, !dbg !967
    #dbg_value(ptr addrspace(271) %145, !872, !DIExpression(), !875)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2304, !dbg !876
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !876
  %148 = icmp eq i32 %147, 0, !dbg !968
  br i1 %148, label %5, label %149, !dbg !969

149:                                              ; preds = %144
    #dbg_value(i32 29, !873, !DIExpression(), !875)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2320, !dbg !970
    #dbg_value(ptr addrspace(271) %150, !872, !DIExpression(), !875)
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2384, !dbg !876
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !876
  %153 = icmp eq i32 %152, 0, !dbg !971
  br i1 %153, label %5, label %154, !dbg !972

154:                                              ; preds = %149, %5
  %155 = phi ptr [ %7, %5 ], [ null, %149 ], !dbg !875
  ret ptr %155, !dbg !973
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_AddTrail(i32 noundef %0, ptr dead_on_return noundef %1, ptr dead_on_return noundef %2) local_unnamed_addr #0 !dbg !974 {
    #dbg_value(i32 %0, !978, !DIExpression(), !988)
    #dbg_value(ptr %1, !979, !DIExpression(DW_OP_deref), !988)
    #dbg_value(ptr %2, !980, !DIExpression(DW_OP_deref), !988)
  %4 = tail call ptr @EftSpdLine_AllocTrail() #13, !dbg !989
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !990
    #dbg_value(ptr addrspace(271) %5, !981, !DIExpression(), !988)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !991
  br i1 %6, label %53, label %7, !dbg !992

7:                                                ; preds = %3
  %8 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !993
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 6324, !dbg !994
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !994
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !995
  br i1 %11, label %12, label %13, !dbg !996

12:                                               ; preds = %7
  store ptr addrspace(271) %5, ptr addrspace(271) %9, align 4, !dbg !997
  br label %16, !dbg !999

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 6328, !dbg !1000
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 8, !dbg !1001
    #dbg_value(ptr addrspace(271) %15, !983, !DIExpression(), !1002)
  br label %16

16:                                               ; preds = %13, %12
  %17 = phi ptr addrspace(271) [ null, %12 ], [ %15, %13 ], !dbg !1003
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !1003
  store ptr addrspace(271) %17, ptr addrspace(271) %18, align 4, !dbg !1003
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 76, !dbg !1003
  store ptr addrspace(271) null, ptr addrspace(271) %19, align 4, !dbg !1003
  %20 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !1004
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 6328, !dbg !1006
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !1006
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !1007
  br i1 %23, label %27, label %24, !dbg !1008

24:                                               ; preds = %16
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 76, !dbg !1009
  store ptr addrspace(271) %5, ptr addrspace(271) %25, align 4, !dbg !1011
  %26 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !1012
  br label %27, !dbg !1013

27:                                               ; preds = %24, %16
  %28 = phi ptr addrspace(271) [ %26, %24 ], [ %20, %16 ], !dbg !1012
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 6328, !dbg !1014
  store ptr addrspace(271) %5, ptr addrspace(271) %29, align 8, !dbg !1015
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !1016
  store i32 %0, ptr addrspace(271) %30, align 4, !dbg !1017
  tail call void @Vec4_Copy(ptr noundef %4, ptr noundef %1) #12, !dbg !1018
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !1019
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1020
  tail call void @Vec4_Copy(ptr noundef %32, ptr noundef %1) #12, !dbg !1021
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !1022
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1023
  tail call void @Vec4_Copy(ptr noundef %34, ptr noundef %2) #12, !dbg !1024
  %35 = tail call i32 @Port_Rand() #12, !dbg !1025
    #dbg_value(i32 %35, !982, !DIExpression(), !988)
  %36 = sitofp i32 %35 to float, !dbg !1026
  %37 = fdiv float %36, 0x41DFFFFFE0000000, !dbg !1027
  %38 = fmul float %37, 0x3FB9999980000000, !dbg !1028
  %39 = fadd float %38, 0x3FA9999980000000, !dbg !1029
  %40 = tail call float @BtlCharApi_GetHeight(i32 noundef %0) #12, !dbg !1030
  %41 = fmul float %40, 0x3FA9999980000000, !dbg !1031
  %42 = fmul float %41, %39, !dbg !1032
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52, !dbg !1033
  store float %42, ptr addrspace(271) %43, align 4, !dbg !1034
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !1035
  store float 6.400000e+01, ptr addrspace(271) %44, align 4, !dbg !1036
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !1037
  store float 2.000000e+00, ptr addrspace(271) %45, align 4, !dbg !1038
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !1039
  store i32 1, ptr addrspace(271) %46, align 4, !dbg !1040
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68, !dbg !1041
  store i8 0, ptr addrspace(271) %47, align 4, !dbg !1042
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 69, !dbg !1043
  store i8 0, ptr addrspace(271) %48, align 1, !dbg !1044
  %49 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !1045
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 6240, !dbg !1046
  %51 = load i32, ptr addrspace(271) %50, align 8, !dbg !1047
  %52 = add nsw i32 %51, 1, !dbg !1048
  store i32 %52, ptr addrspace(271) %50, align 8, !dbg !1049
  br label %53, !dbg !1050

53:                                               ; preds = %27, %3
  ret void, !dbg !1051
}

; Function Attrs: noimplicitfloat
declare !dbg !1052 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1053 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftSpdLine_StepTrail(ptr noundef %0) local_unnamed_addr #0 !dbg !1065 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1084
    #dbg_assign(i1 poison, !1070, !DIExpression(), !1084, ptr %2, !DIExpression(), !1085)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1086
    #dbg_assign(i1 poison, !1071, !DIExpression(), !1086, ptr %3, !DIExpression(), !1085)
    #dbg_value(ptr %0, !1069, !DIExpression(), !1085)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !1087
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1088
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1089
  %5 = load i32, ptr %4, align 4, !dbg !1089
  %6 = and i32 %5, 1, !dbg !1090
  %7 = icmp eq i32 %6, 0, !dbg !1091
  br i1 %7, label %8, label %11, !dbg !1092

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 60
  %10 = load float, ptr %9, align 4, !dbg !1093
  br label %31, !dbg !1092

11:                                               ; preds = %1
    #dbg_value(float 0x3FA9999980000000, !1072, !DIExpression(), !1085)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1095
  %13 = load i32, ptr %12, align 4, !dbg !1095
  call void @BtlCharApi_GetFrameMove(i32 noundef %13, ptr noundef nonnull %3) #12, !dbg !1096
  %14 = load i32, ptr %12, align 4, !dbg !1097
  %15 = call float @BtlCharApi_GetHeight(i32 noundef %14) #12, !dbg !1098
  %16 = fmul float %15, 0x3FA9999980000000, !dbg !1099
  %17 = fmul float %16, 0x3FC9999980000000, !dbg !1100
    #dbg_value(float %17, !1074, !DIExpression(), !1101)
    #dbg_value(ptr %3, !1078, !DIExpression(), !1101)
    #dbg_value(ptr %2, !1079, !DIExpression(), !1101)
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %3, float noundef %17) #12, !dbg !1102
  call void @Vec4_Add(ptr noundef nonnull %0, ptr noundef nonnull %0, ptr noundef nonnull %2) #12, !dbg !1103
  %18 = call i32 @Port_Rand() #12, !dbg !1104
    #dbg_value(i32 %18, !1073, !DIExpression(), !1085)
  %19 = sitofp i32 %18 to float, !dbg !1105
  %20 = fdiv float %19, 0x41DFFFFFE0000000, !dbg !1106
  %21 = fmul float %20, 0x3FE9999980000000, !dbg !1107
  %22 = fadd float %21, 0x3FE9999980000000, !dbg !1108
  %23 = load i32, ptr %12, align 4, !dbg !1109
  %24 = call float @BtlCharApi_GetHeight(i32 noundef %23) #12, !dbg !1110
  %25 = fmul float %24, 0xBFA9999980000000, !dbg !1111
  %26 = fmul float %25, %22, !dbg !1111
    #dbg_value(float %26, !1080, !DIExpression(), !1112)
    #dbg_value(ptr %3, !1082, !DIExpression(), !1112)
    #dbg_value(ptr %2, !1083, !DIExpression(), !1112)
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %3, float noundef %26) #12, !dbg !1113
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1114
  call void @Vec4_Add(ptr noundef nonnull %27, ptr noundef nonnull %0, ptr noundef nonnull %2) #12, !dbg !1115
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1116
  %29 = load float, ptr %28, align 4, !dbg !1117
  %30 = fadd float %29, -1.000000e+00, !dbg !1118
  store float %30, ptr %28, align 4, !dbg !1119
  br label %31, !dbg !1120

31:                                               ; preds = %8, %11
  %32 = phi float [ %10, %8 ], [ %30, %11 ], !dbg !1093
  %33 = fcmp ugt float %32, 0.000000e+00, !dbg !1121
  br i1 %33, label %36, label %34, !dbg !1122

34:                                               ; preds = %31
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1093
  store float 0.000000e+00, ptr %35, align 4, !dbg !1123
  br label %36, !dbg !1125

36:                                               ; preds = %31, %34
  %37 = phi i32 [ 1, %34 ], [ 0, %31 ], !dbg !1085
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1126
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1126
  ret i32 %37, !dbg !1127
}

; Function Attrs: noimplicitfloat
declare !dbg !1128 dso_local void @BtlCharApi_GetFrameMove(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1131 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1134 dso_local i32 @BtlScene_IsCharInView(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_BuildTrailQuad(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1137 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1151
    #dbg_assign(i1 poison, !1143, !DIExpression(), !1151, ptr %3, !DIExpression(), !1152)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1153
    #dbg_assign(i1 poison, !1144, !DIExpression(), !1153, ptr %4, !DIExpression(), !1152)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1154
    #dbg_assign(i1 poison, !1145, !DIExpression(), !1154, ptr %5, !DIExpression(), !1152)
  %6 = alloca %struct.Mtx44, align 4, !DIAssignID !1155
    #dbg_assign(i1 poison, !1146, !DIExpression(), !1155, ptr %6, !DIExpression(), !1152)
    #dbg_value(ptr %0, !1141, !DIExpression(), !1152)
    #dbg_value(ptr %1, !1142, !DIExpression(), !1152)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1156
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1157
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1158
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1159
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1160
    #dbg_value(ptr addrspace(271) poison, !1147, !DIExpression(), !1152)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1161
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1162
    #dbg_value(ptr addrspace(271) %9, !1148, !DIExpression(), !1152)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1163
    #dbg_value(ptr addrspace(271) poison, !1149, !DIExpression(), !1152)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1164
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1165
    #dbg_value(ptr addrspace(271) %12, !1150, !DIExpression(), !1152)
  %13 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1166
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !1167
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1168
  call void @Mtx_InverseRT(ptr noundef nonnull %6, ptr noundef %15) #12, !dbg !1169
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !1170
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %16) #12, !dbg !1171
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef nonnull %7) #12, !dbg !1172
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !1173
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %10, ptr noundef nonnull %4) #12, !dbg !1174
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #12, !dbg !1175
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1176
  %18 = load float, ptr %17, align 4, !dbg !1176
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %18) #12, !dbg !1177
  call void @Vec4_Add(ptr noundef %0, ptr noundef nonnull %7, ptr noundef nonnull %5) #12, !dbg !1178
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull %5) #12, !dbg !1179
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1180
  store float 1.000000e+00, ptr addrspace(271) %19, align 4, !dbg !1181
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1182
  store float 1.000000e+00, ptr %20, align 4, !dbg !1183
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef %1) #12, !dbg !1184
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !1185
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %10, ptr noundef nonnull %4) #12, !dbg !1186
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #12, !dbg !1187
  %21 = load float, ptr %17, align 4, !dbg !1188
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %21) #12, !dbg !1189
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1190
  call void @Vec4_Add(ptr noundef nonnull %22, ptr noundef %1, ptr noundef nonnull %5) #12, !dbg !1191
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef %1, ptr noundef nonnull %5) #12, !dbg !1192
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !1193
  store float 1.000000e+00, ptr addrspace(271) %23, align 4, !dbg !1194
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1195
  store float 1.000000e+00, ptr %24, align 4, !dbg !1196
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1197
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1197
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1197
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1197
  ret void, !dbg !1198
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_DrawQuad(ptr noundef %0, ptr readnone captures(none) %1, ptr noundef readonly captures(none) %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, i8 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !1199 {
  %10 = alloca [9 x [48 x i8]], align 16, !DIAssignID !1221
    #dbg_assign(i1 poison, !1212, !DIExpression(), !1221, ptr %10, !DIExpression(), !1222)
  %11 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1223
    #dbg_assign(i1 poison, !1217, !DIExpression(), !1223, ptr %11, !DIExpression(), !1222)
  %12 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1224
    #dbg_assign(i1 poison, !1218, !DIExpression(), !1224, ptr %12, !DIExpression(), !1222)
  %13 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !1225
    #dbg_assign(i1 poison, !1219, !DIExpression(), !1225, ptr %13, !DIExpression(), !1222)
    #dbg_value(ptr %0, !1203, !DIExpression(), !1222)
    #dbg_value(ptr poison, !1204, !DIExpression(), !1222)
    #dbg_value(ptr %2, !1205, !DIExpression(), !1222)
    #dbg_value(float %3, !1206, !DIExpression(), !1222)
    #dbg_value(float %4, !1207, !DIExpression(), !1222)
    #dbg_value(float %5, !1208, !DIExpression(), !1222)
    #dbg_value(float %6, !1209, !DIExpression(), !1222)
    #dbg_value(i8 %7, !1210, !DIExpression(), !1222)
    #dbg_value(i32 %8, !1211, !DIExpression(), !1222)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !1226
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !1227
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !1228
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !1229
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef %0) #12, !dbg !1230
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !1231
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1232
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef nonnull %15) #12, !dbg !1233
  %16 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !1234
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1235
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef nonnull %17) #12, !dbg !1236
  %18 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !1237
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1238
  call void @Vec4_Copy(ptr noundef nonnull %18, ptr noundef nonnull %19) #12, !dbg !1239
  call void @Vec4_Set(ptr noundef nonnull %12, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !1240
  %20 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !1241
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef 1.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !1242
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 32, !dbg !1243
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !1244
  %22 = getelementptr inbounds nuw i8, ptr %12, i64 48, !dbg !1245
  call void @Vec4_Set(ptr noundef nonnull %22, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #12, !dbg !1246
  call void @Vec4_Set(ptr noundef nonnull %13, float noundef %3, float noundef %4, float noundef %5, float noundef %6) #12, !dbg !1247
  %23 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !1248
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef %3, float noundef %4, float noundef %5, float noundef %6) #12, !dbg !1249
  %24 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !1250
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %3, float noundef %4, float noundef %5, float noundef %6) #12, !dbg !1251
  %25 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !1252
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %3, float noundef %4, float noundef %5, float noundef %6) #12, !dbg !1253
  %26 = call ptr @memset(ptr noundef nonnull %10, i32 noundef 0, i32 noundef 432) #12, !dbg !1254
    #dbg_value(i32 0, !1220, !DIExpression(), !1222)
  %27 = getelementptr inbounds nuw i8, ptr %10, i64 48
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 96
  %29 = zext i8 %7 to i32
    #dbg_value(i64 0, !1220, !DIExpression(), !1222)
  call void @ClipVtx_Set(ptr noundef nonnull %10, ptr noundef nonnull %11, ptr noundef nonnull %12, ptr noundef nonnull %13) #12, !dbg !1255
  call void @ClipVtx_Set(ptr noundef nonnull %27, ptr noundef nonnull %14, ptr noundef nonnull %20, ptr noundef nonnull %23) #12, !dbg !1258
  call void @ClipVtx_Set(ptr noundef nonnull %28, ptr noundef nonnull %16, ptr noundef nonnull %21, ptr noundef nonnull %24) #12, !dbg !1259
  %30 = load i64, ptr %2, align 8, !dbg !1260
  call void @EftGfx_DrawPolyAvgZFront(ptr noundef nonnull %10, i32 noundef %29, i32 noundef 0, i32 noundef 0, i32 noundef %8, i32 noundef 0, i64 noundef %30, i32 noundef 0) #12, !dbg !1261
    #dbg_value(i64 1, !1220, !DIExpression(), !1222)
  call void @ClipVtx_Set(ptr noundef nonnull %10, ptr noundef nonnull %14, ptr noundef nonnull %20, ptr noundef nonnull %23) #12, !dbg !1255
  call void @ClipVtx_Set(ptr noundef nonnull %27, ptr noundef nonnull %16, ptr noundef nonnull %21, ptr noundef nonnull %24) #12, !dbg !1258
  call void @ClipVtx_Set(ptr noundef nonnull %28, ptr noundef nonnull %18, ptr noundef nonnull %22, ptr noundef nonnull %25) #12, !dbg !1259
  %31 = load i64, ptr %2, align 8, !dbg !1260
  call void @EftGfx_DrawPolyAvgZFront(ptr noundef nonnull %10, i32 noundef %29, i32 noundef 0, i32 noundef 0, i32 noundef %8, i32 noundef 0, i64 noundef %31, i32 noundef 0) #12, !dbg !1261
    #dbg_value(i64 2, !1220, !DIExpression(), !1222)
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !1262
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !1262
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !1262
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !1262
  ret void, !dbg !1263
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @EftSpdLine_AllocStreak() local_unnamed_addr #0 !dbg !267 {
  %1 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !1264
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 2400, !dbg !1265
    #dbg_value(ptr addrspace(271) %2, !272, !DIExpression(), !1266)
    #dbg_value(i32 0, !273, !DIExpression(), !1266)
  br label %3, !dbg !1267

3:                                                ; preds = %37, %0
  %4 = phi i32 [ 0, %0 ], [ %38, %37 ]
  %5 = phi ptr addrspace(271) [ %2, %0 ], [ %39, %37 ]
    #dbg_value(i32 %4, !273, !DIExpression(), !1266)
    #dbg_value(ptr addrspace(271) %5, !272, !DIExpression(), !1266)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68, !dbg !1268
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1268
  %8 = icmp eq i32 %7, 0, !dbg !1269
  br i1 %8, label %17, label %21, !dbg !1270

9:                                                ; preds = %33
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 384
  br label %17, !dbg !1271

11:                                               ; preds = %29
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288
  br label %17, !dbg !1271

13:                                               ; preds = %25
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 192
  br label %17, !dbg !1271

15:                                               ; preds = %21
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96
  br label %17, !dbg !1271

17:                                               ; preds = %3, %15, %13, %11, %9
  %18 = phi ptr addrspace(271) [ %16, %15 ], [ %14, %13 ], [ %12, %11 ], [ %10, %9 ], [ %5, %3 ]
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1271
  %20 = tail call ptr @memset(ptr noundef %19, i32 noundef 0, i32 noundef 96) #12, !dbg !1272
  br label %41, !dbg !1273

21:                                               ; preds = %3
    #dbg_value(i32 %4, !273, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1266)
    #dbg_value(ptr addrspace(271) %5, !272, !DIExpression(DW_OP_plus_uconst, 96, DW_OP_stack_value), !1266)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !1268
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1268
  %24 = icmp eq i32 %23, 0, !dbg !1274
  br i1 %24, label %15, label %25, !dbg !1275

25:                                               ; preds = %21
    #dbg_value(i32 %4, !273, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1266)
    #dbg_value(ptr addrspace(271) %5, !272, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !1266)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 260, !dbg !1268
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1268
  %28 = icmp eq i32 %27, 0, !dbg !1276
  br i1 %28, label %13, label %29, !dbg !1277

29:                                               ; preds = %25
    #dbg_value(i32 %4, !273, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1266)
    #dbg_value(ptr addrspace(271) %5, !272, !DIExpression(DW_OP_plus_uconst, 288, DW_OP_stack_value), !1266)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 356, !dbg !1268
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1268
  %32 = icmp eq i32 %31, 0, !dbg !1278
  br i1 %32, label %11, label %33, !dbg !1279

33:                                               ; preds = %29
    #dbg_value(i32 %4, !273, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1266)
    #dbg_value(ptr addrspace(271) %5, !272, !DIExpression(DW_OP_plus_uconst, 384, DW_OP_stack_value), !1266)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 452, !dbg !1268
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1268
  %36 = icmp eq i32 %35, 0, !dbg !1280
  br i1 %36, label %9, label %37, !dbg !1281

37:                                               ; preds = %33
  %38 = add nuw nsw i32 %4, 5, !dbg !1282
    #dbg_value(i32 %38, !273, !DIExpression(), !1266)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 480, !dbg !1283
    #dbg_value(ptr addrspace(271) %39, !272, !DIExpression(), !1266)
  %40 = icmp eq i32 %38, 40, !dbg !1284
  br i1 %40, label %41, label %3, !dbg !1285, !llvm.loop !1286

41:                                               ; preds = %37, %17
  %42 = phi ptr [ %19, %17 ], [ null, %37 ], !dbg !1266
  ret ptr %42, !dbg !1289
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftSpdLine_StepStreak(ptr noundef %0) local_unnamed_addr #0 !dbg !646 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1290
    #dbg_assign(i1 poison, !645, !DIExpression(), !1290, ptr %2, !DIExpression(), !1291)
    #dbg_value(ptr %0, !650, !DIExpression(), !1291)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11, !dbg !1292
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1293
  %4 = load i32, ptr %3, align 4, !dbg !1293
  %5 = and i32 %4, 1, !dbg !1294
  %6 = icmp eq i32 %5, 0, !dbg !1295
  br i1 %6, label %7, label %10, !dbg !1296

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 60
  %9 = load float, ptr %8, align 4, !dbg !1297
  br label %20, !dbg !1296

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1298
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1299
  %13 = load float, ptr %12, align 4, !dbg !1299
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %11, float noundef %13) #12, !dbg !1300
  call void @Vec4_Add(ptr noundef nonnull %0, ptr noundef nonnull %0, ptr noundef nonnull %2) #12, !dbg !1301
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1302
  call void @Vec4_Add(ptr noundef nonnull %14, ptr noundef nonnull %14, ptr noundef nonnull %2) #12, !dbg !1303
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1304
  %16 = load float, ptr %15, align 4, !dbg !1304
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1305
  %18 = load float, ptr %17, align 4, !dbg !1306
  %19 = fsub float %18, %16, !dbg !1307
  store float %19, ptr %17, align 4, !dbg !1308
  br label %20, !dbg !1309

20:                                               ; preds = %7, %10
  %21 = phi float [ %9, %7 ], [ %19, %10 ], !dbg !1297
  %22 = fcmp ugt float %21, 0.000000e+00, !dbg !1310
  br i1 %22, label %25, label %23, !dbg !1311

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !1297
  store float 0.000000e+00, ptr %24, align 4, !dbg !1312
  br label %25, !dbg !1313

25:                                               ; preds = %20, %23
  %26 = phi i32 [ 1, %23 ], [ 0, %20 ], !dbg !1291
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11, !dbg !1314
  ret i32 %26, !dbg !1315
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftSpdLine_BuildStreakQuad(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1316 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1330
    #dbg_assign(i1 poison, !1322, !DIExpression(), !1330, ptr %3, !DIExpression(), !1331)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1332
    #dbg_assign(i1 poison, !1323, !DIExpression(), !1332, ptr %4, !DIExpression(), !1331)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1333
    #dbg_assign(i1 poison, !1324, !DIExpression(), !1333, ptr %5, !DIExpression(), !1331)
  %6 = alloca %struct.Mtx44, align 4, !DIAssignID !1334
    #dbg_assign(i1 poison, !1325, !DIExpression(), !1334, ptr %6, !DIExpression(), !1331)
    #dbg_value(ptr %0, !1320, !DIExpression(), !1331)
    #dbg_value(ptr %1, !1321, !DIExpression(), !1331)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1335
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1336
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1337
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1338
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1339
    #dbg_value(ptr addrspace(271) poison, !1326, !DIExpression(), !1331)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1340
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1341
    #dbg_value(ptr addrspace(271) %9, !1327, !DIExpression(), !1331)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1342
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1343
    #dbg_value(ptr addrspace(271) %11, !1328, !DIExpression(), !1331)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1344
    #dbg_value(ptr addrspace(271) poison, !1329, !DIExpression(), !1331)
  %13 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1345
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !1346
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1347
  call void @Mtx_InverseRT(ptr noundef nonnull %6, ptr noundef %15) #12, !dbg !1348
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !1349
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %16) #12, !dbg !1350
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef %1) #12, !dbg !1351
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !1352
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %12, ptr noundef nonnull %4) #12, !dbg !1353
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #12, !dbg !1354
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1355
  %18 = load float, ptr %17, align 4, !dbg !1355
  %19 = fmul float %18, 5.000000e-01, !dbg !1356
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %19) #12, !dbg !1357
  call void @Vec4_Add(ptr noundef %0, ptr noundef %1, ptr noundef nonnull %5) #12, !dbg !1358
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef %1, ptr noundef nonnull %5) #12, !dbg !1359
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1360
  store float 1.000000e+00, ptr addrspace(271) %20, align 4, !dbg !1361
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1362
  store float 1.000000e+00, ptr %21, align 4, !dbg !1363
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef nonnull %7) #12, !dbg !1364
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !1365
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %12, ptr noundef nonnull %4) #12, !dbg !1366
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #12, !dbg !1367
  %22 = load float, ptr %17, align 4, !dbg !1368
  %23 = fmul float %22, 5.000000e-01, !dbg !1369
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %23) #12, !dbg !1370
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1371
  call void @Vec4_Add(ptr noundef nonnull %24, ptr noundef nonnull %7, ptr noundef nonnull %5) #12, !dbg !1372
  call void @Vec4_Sub(ptr noundef nonnull %10, ptr noundef nonnull %7, ptr noundef nonnull %5) #12, !dbg !1373
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !1374
  store float 1.000000e+00, ptr addrspace(271) %25, align 4, !dbg !1375
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1376
  store float 1.000000e+00, ptr %26, align 4, !dbg !1377
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1378
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1378
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1378
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1378
  ret void, !dbg !1379
}

; Function Attrs: noimplicitfloat
declare !dbg !1380 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1381 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1384 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1387 dso_local void @EftGfx_DrawPolyAvgZFront(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1390 dso_local void @EftTexSet_Keep4(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_GetSparkDir(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1393 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1406
    #dbg_assign(i1 poison, !1399, !DIExpression(), !1406, ptr %3, !DIExpression(), !1407)
    #dbg_value(ptr %0, !1397, !DIExpression(), !1407)
    #dbg_value(i32 %1, !1398, !DIExpression(), !1407)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1408
  call void @BtlCharApi_GetVelocity(i32 noundef %1, ptr noundef nonnull %3) #12, !dbg !1409
  %4 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1410
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 380, !dbg !1411
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !1411
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %6) #12, !dbg !1412
    #dbg_value(float 1.000000e+00, !1400, !DIExpression(), !1413)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1414
  %8 = load float, ptr %7, align 4, !dbg !1414
  %9 = fneg float %8, !dbg !1415
    #dbg_value(float %9, !1402, !DIExpression(), !1413)
  %10 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1416
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !1417
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !1417
  %13 = call i32 @Port_Rand() #12, !dbg !1418
  %14 = sitofp i32 %13 to float, !dbg !1419
  %15 = fdiv float %14, 0x41DFFFFFE0000000, !dbg !1420
  %16 = fmul float %12, %15, !dbg !1421
    #dbg_value(float %16, !1403, !DIExpression(), !1413)
  %17 = load float, ptr %3, align 4, !dbg !1422
  %18 = fneg float %17, !dbg !1423
    #dbg_value(float %18, !1404, !DIExpression(), !1413)
    #dbg_value(ptr %0, !1405, !DIExpression(), !1413)
  call void @Vec4_Set(ptr noundef %0, float noundef %18, float noundef %16, float noundef %9, float noundef 1.000000e+00) #12, !dbg !1424
  call void @Vec3_Normalize(ptr noundef %0, ptr noundef %0) #12, !dbg !1425
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1426
  ret void, !dbg !1427
}

; Function Attrs: noimplicitfloat
declare !dbg !1428 dso_local void @BtlCharApi_GetVelocity(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_GetSparkDirAlt(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1429 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1455
    #dbg_assign(i1 poison, !1433, !DIExpression(), !1455, ptr %3, !DIExpression(), !1456)
    #dbg_value(ptr %0, !1431, !DIExpression(), !1456)
    #dbg_value(i32 %1, !1432, !DIExpression(), !1456)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !1457
  call void @BtlCharApi_GetVelocity(i32 noundef %1, ptr noundef nonnull %3) #12, !dbg !1458
  %4 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1459
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 384, !dbg !1460
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !1460
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %6) #12, !dbg !1461
  %7 = call i32 @BtlCharApi_GetActionFxKind(i32 noundef %1) #12, !dbg !1462
    #dbg_value(i32 %7, !1434, !DIExpression(), !1456)
  switch i32 %7, label %14 [
    i32 3, label %8
    i32 4, label %11
  ], !dbg !1463

8:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !1435, !DIExpression(), !1464)
  %9 = call float @BtlCharApi_GetFallSpeed(i32 noundef %1) #12, !dbg !1465
  %10 = fsub float 1.000000e+00, %9, !dbg !1466
    #dbg_value(float %10, !1439, !DIExpression(), !1464)
    #dbg_value(float 0.000000e+00, !1440, !DIExpression(), !1464)
    #dbg_value(ptr %0, !1441, !DIExpression(), !1464)
  call void @Vec3_Set(ptr noundef %0, float noundef 0.000000e+00, float noundef %10, float noundef 0.000000e+00) #12, !dbg !1467
  br label %27, !dbg !1468

11:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !1442, !DIExpression(), !1469)
  %12 = call float @BtlCharApi_GetFallSpeed(i32 noundef %1) #12, !dbg !1470
  %13 = fsub float -1.000000e+00, %12, !dbg !1471
    #dbg_value(float %13, !1446, !DIExpression(), !1469)
    #dbg_value(float 0.000000e+00, !1447, !DIExpression(), !1469)
    #dbg_value(ptr %0, !1448, !DIExpression(), !1469)
  call void @Vec3_Set(ptr noundef %0, float noundef 0.000000e+00, float noundef %13, float noundef 0.000000e+00) #12, !dbg !1472
  br label %27, !dbg !1473

14:                                               ; preds = %2
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1474
  %16 = load float, ptr %15, align 4, !dbg !1474
  %17 = fneg float %16, !dbg !1475
    #dbg_value(float %17, !1449, !DIExpression(), !1476)
  %18 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1477
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !1478
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !1478
  %21 = call i32 @Port_Rand() #12, !dbg !1479
  %22 = sitofp i32 %21 to float, !dbg !1480
  %23 = fdiv float %22, 0x41DFFFFFE0000000, !dbg !1481
  %24 = fmul float %20, %23, !dbg !1482
    #dbg_value(float %24, !1452, !DIExpression(), !1476)
  %25 = load float, ptr %3, align 4, !dbg !1483
  %26 = fneg float %25, !dbg !1484
    #dbg_value(float %26, !1453, !DIExpression(), !1476)
    #dbg_value(ptr %0, !1454, !DIExpression(), !1476)
  call void @Vec3_Set(ptr noundef %0, float noundef %26, float noundef %24, float noundef %17) #12, !dbg !1485
  br label %27

27:                                               ; preds = %11, %14, %8
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1486
  store float 1.000000e+00, ptr %28, align 4, !dbg !1487
  call void @Vec3_Normalize(ptr noundef %0, ptr noundef %0) #12, !dbg !1488
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !1489
  ret void, !dbg !1490
}

; Function Attrs: noimplicitfloat
declare !dbg !1491 dso_local i32 @BtlCharApi_GetActionFxKind(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1492 dso_local float @BtlCharApi_GetFallSpeed(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1493 dso_local void @Vec3_Set(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_GetFlameSideDir(ptr noundef %0, ptr noundef %1, i32 noundef %2, float noundef %3, float noundef %4, float noundef %5) local_unnamed_addr #0 !dbg !1496 {
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1560
    #dbg_assign(i1 poison, !1557, !DIExpression(), !1560, ptr %7, !DIExpression(), !1561)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1562
    #dbg_assign(i1 poison, !1558, !DIExpression(), !1562, ptr %8, !DIExpression(), !1561)
    #dbg_value(ptr %0, !1551, !DIExpression(), !1561)
    #dbg_value(ptr %1, !1552, !DIExpression(), !1561)
    #dbg_value(i32 %2, !1553, !DIExpression(), !1561)
    #dbg_value(float %3, !1554, !DIExpression(), !1561)
    #dbg_value(float %4, !1555, !DIExpression(), !1561)
    #dbg_value(float %5, !1556, !DIExpression(), !1561)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1563
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1564
    #dbg_value(float 1.000000e+00, !1559, !DIExpression(), !1561)
  %9 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1565
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 416, !dbg !1566
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !1566
  %12 = fmul float %3, %11, !dbg !1567
  %13 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1568
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 388, !dbg !1569
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !1569
  %16 = fmul float %12, %15, !dbg !1570
  %17 = fadd float %5, %16, !dbg !1571
    #dbg_value(float %17, !1556, !DIExpression(), !1561)
  call void @BtlCharApi_GetDir(i32 noundef %2, ptr noundef nonnull %7) #12, !dbg !1572
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1573
  store float 0.000000e+00, ptr %18, align 4, !dbg !1574, !DIAssignID !1575
    #dbg_assign(float 0.000000e+00, !1557, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1575, ptr %18, !DIExpression(), !1561)
  %19 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !1576
  store float 1.000000e+00, ptr %19, align 4, !dbg !1577, !DIAssignID !1578
    #dbg_assign(float 1.000000e+00, !1557, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1578, ptr %19, !DIExpression(), !1561)
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #12, !dbg !1579
  %20 = call i32 @Port_Rand() #12, !dbg !1580
  %21 = and i32 %20, 1, !dbg !1582
  %22 = icmp eq i32 %21, 0, !dbg !1583
  %23 = fneg float %17
  %24 = select i1 %22, float %17, float %23, !dbg !1584
    #dbg_value(float %24, !1556, !DIExpression(), !1561)
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %24) #12, !dbg !1585
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 784, !dbg !1586
  %26 = load float, ptr %25, align 4, !dbg !1587
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 792, !dbg !1588
  %28 = load float, ptr %27, align 4, !dbg !1588
  call void @Vec4_Set(ptr noundef nonnull %8, float noundef %26, float noundef 0.000000e+00, float noundef %28, float noundef 1.000000e+00) #12, !dbg !1589
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !1590
  call void @Vec3_Sub(ptr noundef %1, ptr noundef nonnull %8, ptr noundef nonnull %29) #12, !dbg !1591
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1592
  store float 1.000000e+00, ptr %30, align 4, !dbg !1593
  call void @Vec3_Normalize(ptr noundef %1, ptr noundef %1) #12, !dbg !1594
  call void @Vec3_Scale(ptr noundef %1, ptr noundef %1, float noundef %4) #12, !dbg !1595
  %31 = load float, ptr %7, align 4, !dbg !1596
  %32 = load float, ptr %1, align 4, !dbg !1597
  %33 = fadd float %31, %32, !dbg !1598
  store float %33, ptr %1, align 4, !dbg !1599
  %34 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1600
  %35 = load float, ptr %34, align 4, !dbg !1600
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1601
  %37 = load float, ptr %36, align 4, !dbg !1602
  %38 = fadd float %35, %37, !dbg !1603
  store float %38, ptr %36, align 4, !dbg !1604
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1605
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1605
  ret void, !dbg !1606
}

; Function Attrs: noimplicitfloat
declare !dbg !1607 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1608 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1609 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_GetFlameDragDir(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 %3, i32 noundef %4) local_unnamed_addr #0 !dbg !1610 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1627
    #dbg_assign(i1 poison, !1619, !DIExpression(), !1627, ptr %6, !DIExpression(), !1628)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1629
    #dbg_assign(i1 poison, !1620, !DIExpression(), !1629, ptr %7, !DIExpression(), !1628)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1630
    #dbg_assign(i1 poison, !1621, !DIExpression(), !1630, ptr %8, !DIExpression(), !1628)
    #dbg_value(ptr %0, !1614, !DIExpression(), !1628)
    #dbg_value(ptr %1, !1615, !DIExpression(), !1628)
    #dbg_value(ptr %2, !1616, !DIExpression(), !1628)
    #dbg_value(i32 poison, !1617, !DIExpression(), !1628)
    #dbg_value(i32 %4, !1618, !DIExpression(), !1628)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !1631
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1632
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1633
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !1634
  call void @Vec3_Sub(ptr noundef nonnull %7, ptr noundef %1, ptr noundef nonnull %9) #12, !dbg !1635
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !1636
  %11 = sext i32 %4 to i64, !dbg !1637
  %12 = getelementptr inbounds %struct.Vec4, ptr %10, i64 %11, !dbg !1637
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1638
  call void @Vec3_Sub(ptr noundef nonnull %8, ptr noundef nonnull %12, ptr noundef nonnull %13) #12, !dbg !1639
  call void @Vec3_Sub(ptr noundef nonnull %6, ptr noundef nonnull %7, ptr noundef nonnull %8) #12, !dbg !1640
    #dbg_value(float 1.000000e+00, !1622, !DIExpression(), !1628)
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1641
  store float 1.000000e+00, ptr %14, align 4, !dbg !1642, !DIAssignID !1643
    #dbg_assign(float 1.000000e+00, !1619, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1643, ptr %14, !DIExpression(), !1628)
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #12, !dbg !1644
  %15 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %6) #12, !dbg !1645
  %16 = call float @Port_sqrtf(float noundef %15) #12, !dbg !1646
  %17 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1647
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 392, !dbg !1648
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !1648
  %20 = fmul float %16, %19, !dbg !1649
    #dbg_value(float %20, !1623, !DIExpression(), !1650)
    #dbg_value(ptr %6, !1625, !DIExpression(), !1650)
    #dbg_value(ptr %6, !1626, !DIExpression(), !1650)
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %20) #12, !dbg !1651
  call void @Vec3_Scale(ptr noundef %2, ptr noundef nonnull %6, float noundef -1.000000e+00) #12, !dbg !1652
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1653
  store float 1.000000e+00, ptr %21, align 4, !dbg !1654
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1655
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1655
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !1655
  ret void, !dbg !1656
}

; Function Attrs: noimplicitfloat
declare !dbg !1657 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1660 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_GetFlameOutDir(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5) local_unnamed_addr #0 !dbg !1663 {
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1679
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1679, ptr %7, !DIExpression(), !1680)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1681
    #dbg_assign(i1 poison, !1675, !DIExpression(), !1681, ptr %8, !DIExpression(), !1680)
    #dbg_value(ptr %0, !1667, !DIExpression(), !1680)
    #dbg_value(ptr %1, !1668, !DIExpression(), !1680)
    #dbg_value(i32 %2, !1669, !DIExpression(), !1680)
    #dbg_value(i32 %3, !1670, !DIExpression(), !1680)
    #dbg_value(float %4, !1671, !DIExpression(), !1680)
    #dbg_value(float %5, !1672, !DIExpression(), !1680)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1682
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1683
  %9 = tail call float @BtlCharApi_GetSpeed(i32 noundef %2) #12, !dbg !1684
  %10 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1685
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 396, !dbg !1686
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !1686
  %13 = fmul float %9, %12, !dbg !1687
    #dbg_value(float %13, !1677, !DIExpression(), !1680)
    #dbg_value(float 1.000000e+00, !1676, !DIExpression(), !1680)
  %14 = tail call i32 @Port_Rand() #12, !dbg !1688
    #dbg_value(float poison, !1678, !DIExpression(), !1680)
  %15 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !1689
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 416, !dbg !1690
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !1690
    #dbg_value(float poison, !1672, !DIExpression(), !1680)
  %18 = fcmp ogt float %13, 1.000000e+00, !dbg !1691
  %19 = select i1 %18, float 1.000000e+00, float %13, !dbg !1693
  %20 = fmul float %4, %17, !dbg !1694
  %21 = fadd float %5, %20, !dbg !1695
    #dbg_value(float %21, !1672, !DIExpression(), !1680)
  %22 = sitofp i32 %14 to float, !dbg !1696
  %23 = fdiv float %22, 0x41DFFFFFE0000000, !dbg !1697
    #dbg_value(float %23, !1678, !DIExpression(), !1680)
    #dbg_value(float %19, !1677, !DIExpression(), !1680)
  %24 = fsub float 1.000000e+00, %19, !dbg !1698
  %25 = fmul float %24, %21, !dbg !1699
    #dbg_value(float %25, !1672, !DIExpression(), !1680)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !1700
  %27 = load float, ptr %26, align 4, !dbg !1701
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 800, !dbg !1702
  %29 = load float, ptr %28, align 4, !dbg !1703
  %30 = fsub float %27, %29, !dbg !1704
    #dbg_value(float %30, !1674, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1680)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !1705
  %32 = load float, ptr %31, align 4, !dbg !1705
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 808, !dbg !1706
  %34 = load float, ptr %33, align 4, !dbg !1706
  %35 = fsub float %32, %34, !dbg !1707
    #dbg_value(float %35, !1674, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1680)
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !1708
  store float 0.000000e+00, ptr %36, align 4, !dbg !1709, !DIAssignID !1710
    #dbg_assign(float 0.000000e+00, !1673, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1710, ptr %36, !DIExpression(), !1680)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !1711
  %38 = load float, ptr %37, align 4, !dbg !1712
  %39 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1713
  store float %38, ptr %39, align 4, !dbg !1714, !DIAssignID !1715
    #dbg_assign(float %38, !1673, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1715, ptr %39, !DIExpression(), !1680)
  %40 = fmul float %23, %30, !dbg !1716
  %41 = fadd float %29, %40, !dbg !1717
  store float %41, ptr %7, align 4, !dbg !1718, !DIAssignID !1719
    #dbg_assign(float %41, !1673, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1719, ptr %7, !DIExpression(), !1680)
  %42 = fmul float %23, %35, !dbg !1720
  %43 = fadd float %34, %42, !dbg !1721
  %44 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1722
  store float %43, ptr %44, align 4, !dbg !1723, !DIAssignID !1724
    #dbg_assign(float %43, !1673, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1724, ptr %44, !DIExpression(), !1680)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1725
  %46 = sext i32 %3 to i64, !dbg !1726
  %47 = getelementptr inbounds %struct.Vec4, ptr %45, i64 %46, !dbg !1726
  call void @Vec3_Copy(ptr noundef nonnull %8, ptr noundef nonnull %47) #12, !dbg !1727
  %48 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !1728
  store float 0.000000e+00, ptr %48, align 4, !dbg !1729, !DIAssignID !1730
    #dbg_assign(float 0.000000e+00, !1675, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1730, ptr %48, !DIExpression(), !1680)
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %7) #12, !dbg !1731
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #12, !dbg !1732
  %49 = load float, ptr %8, align 4, !dbg !1733
  %50 = fmul float %25, %49, !dbg !1734
  %51 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1735
  %52 = load float, ptr %51, align 4, !dbg !1735
  %53 = fmul float %25, %52, !dbg !1736
  %54 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1737
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 400, !dbg !1738
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !1738
  %57 = fmul float %53, %56, !dbg !1739
  %58 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1740
  %59 = load float, ptr %58, align 4, !dbg !1740
  %60 = fmul float %25, %59, !dbg !1741
  call void @Vec4_Set(ptr noundef %1, float noundef %50, float noundef %57, float noundef %60, float noundef 1.000000e+00) #12, !dbg !1742
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1743
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1743
  ret void, !dbg !1744
}

; Function Attrs: noimplicitfloat
declare !dbg !1745 dso_local float @BtlCharApi_GetSpeed(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1746 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_TurnFlame(ptr noundef %0, ptr noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !1747 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1797
    #dbg_assign(i1 poison, !1791, !DIExpression(), !1797, ptr %4, !DIExpression(), !1798)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1799
    #dbg_assign(i1 poison, !1792, !DIExpression(), !1799, ptr %5, !DIExpression(), !1798)
    #dbg_value(ptr %0, !1788, !DIExpression(), !1798)
    #dbg_value(ptr %1, !1789, !DIExpression(), !1798)
    #dbg_value(float %2, !1790, !DIExpression(), !1798)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !1800
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !1801
  %6 = fmul float %2, %2, !dbg !1802
  %7 = fmul float %2, %6, !dbg !1803
    #dbg_value(float %7, !1793, !DIExpression(), !1798)
    #dbg_value(float 1.000000e+00, !1794, !DIExpression(), !1798)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !1804
    #dbg_value(ptr addrspace(271) poison, !1795, !DIExpression(), !1798)
  %9 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1805
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 5, !dbg !1806
  %11 = load i8, ptr %10, align 1, !dbg !1806
  %12 = zext i8 %11 to i32, !dbg !1805
  %13 = getelementptr inbounds nuw %struct.EftAuraPrmKind, ptr addrspace(271) %9, i32 %12, !dbg !1805
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 284, !dbg !1807
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !1808
    #dbg_value(float %15, !1796, !DIExpression(), !1798)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1809
  %17 = fsub float 1.000000e+00, %7, !dbg !1810
  %18 = fmul float %17, 0x3FB9999980000000, !dbg !1811
  %19 = fmul float %18, %15, !dbg !1812
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef nonnull %16, float noundef %19) #12, !dbg !1813
  call void @Vec3_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %5) #12, !dbg !1814
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1815
  %21 = fsub float 1.000000e+00, %2, !dbg !1816
  %22 = fmul float %21, 0x3FB47AE140000000, !dbg !1817
  %23 = fmul float %22, %15, !dbg !1818
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef nonnull %20, float noundef %23) #12, !dbg !1819
  call void @Vec3_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %5) #12, !dbg !1820
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !1821
  call void @Vec3_Sub(ptr noundef nonnull %4, ptr noundef %1, ptr noundef nonnull %24) #12, !dbg !1822
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1823
  store float 1.000000e+00, ptr %25, align 4, !dbg !1824, !DIAssignID !1825
    #dbg_assign(float 1.000000e+00, !1791, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1825, ptr %25, !DIExpression(), !1798)
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !1826
  %26 = fmul float %7, 0x3FC3333320000000, !dbg !1827
  %27 = fmul float %26, %15, !dbg !1828
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef nonnull %4, float noundef %27) #12, !dbg !1829
  call void @Vec3_Add(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %5) #12, !dbg !1830
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !1831
  store float 1.000000e+00, ptr %28, align 4, !dbg !1832
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #12, !dbg !1833
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !1834
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !1834
  ret void, !dbg !1835
}

; Function Attrs: noimplicitfloat
declare !dbg !1836 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftAura_AccelFlame(ptr noundef captures(none) %0, float noundef %1) local_unnamed_addr #5 !dbg !1837 {
    #dbg_value(ptr %0, !1841, !DIExpression(), !1843)
    #dbg_value(float %1, !1842, !DIExpression(), !1843)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1844
  %4 = load float, ptr %3, align 4, !dbg !1844
  %5 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !1845
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !1845
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !1845
  %8 = fsub float 1.000000e+00, %1, !dbg !1846
  %9 = fmul float %8, %7, !dbg !1847
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 5, !dbg !1848
  %11 = load i8, ptr %10, align 1, !dbg !1848
  %12 = zext i8 %11 to i32, !dbg !1849
  %13 = getelementptr inbounds nuw %struct.EftAuraPrmKind, ptr addrspace(271) %5, i32 %12, !dbg !1849
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 288, !dbg !1850
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !1850
  %16 = fmul float %9, %15, !dbg !1851
  %17 = fadd float %4, %16, !dbg !1852
  %18 = fmul float %1, 0x3FC9999980000000, !dbg !1853
  %19 = fadd float %18, 0x3FE9999980000000, !dbg !1854
  %20 = fmul float %19, %17, !dbg !1855
  store float %20, ptr %3, align 4, !dbg !1856
  ret void, !dbg !1857
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_GetPartOffset(ptr noundef %0, ptr noundef writeonly captures(none) initializes((0, 16)) %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5) local_unnamed_addr #0 !dbg !1858 {
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1868
    #dbg_assign(i1 poison, !1866, !DIExpression(), !1868, ptr %7, !DIExpression(), !1869)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1870
    #dbg_assign(i1 poison, !1867, !DIExpression(), !1870, ptr %8, !DIExpression(), !1869)
    #dbg_value(ptr %0, !1860, !DIExpression(), !1869)
    #dbg_value(ptr %1, !1861, !DIExpression(), !1869)
    #dbg_value(i32 %2, !1862, !DIExpression(), !1869)
    #dbg_value(i32 %3, !1863, !DIExpression(), !1869)
    #dbg_value(float %4, !1864, !DIExpression(), !1869)
    #dbg_value(float %5, !1865, !DIExpression(), !1869)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !1871
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !1872
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 800, !dbg !1873
  %10 = load float, ptr %9, align 4, !dbg !1874
  store float %10, ptr %7, align 4, !dbg !1875, !DIAssignID !1876
    #dbg_assign(float %10, !1866, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1876, ptr %7, !DIExpression(), !1869)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !1877
  %12 = load float, ptr %11, align 4, !dbg !1878
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1879
  store float %12, ptr %13, align 4, !dbg !1880, !DIAssignID !1881
    #dbg_assign(float %12, !1866, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1881, ptr %13, !DIExpression(), !1869)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 808, !dbg !1882
  %15 = load float, ptr %14, align 4, !dbg !1883
  %16 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1884
  store float %15, ptr %16, align 4, !dbg !1885, !DIAssignID !1886
    #dbg_assign(float %15, !1866, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1886, ptr %16, !DIExpression(), !1869)
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !1887
  store float 0.000000e+00, ptr %17, align 4, !dbg !1888, !DIAssignID !1889
    #dbg_assign(float 0.000000e+00, !1866, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1889, ptr %17, !DIExpression(), !1869)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !1890
  %19 = sext i32 %3 to i64, !dbg !1891
  %20 = getelementptr inbounds %struct.Vec4, ptr %18, i64 %19, !dbg !1891
  call void @Vec3_Copy(ptr noundef nonnull %8, ptr noundef nonnull %20) #12, !dbg !1892
  call void @Vec3_Sub(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %7) #12, !dbg !1893
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !1894
  store float 1.000000e+00, ptr %21, align 4, !dbg !1895, !DIAssignID !1896
    #dbg_assign(float 1.000000e+00, !1867, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1896, ptr %21, !DIExpression(), !1869)
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #12, !dbg !1897
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1898
  store float 0.000000e+00, ptr %22, align 4, !dbg !1899
  %23 = load float, ptr %8, align 4, !dbg !1900
  %24 = fmul float %4, %23, !dbg !1901
  store float %24, ptr %1, align 4, !dbg !1902
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1903
  %26 = load float, ptr %25, align 4, !dbg !1903
  %27 = fmul float %5, %26, !dbg !1904
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1905
  store float %27, ptr %28, align 4, !dbg !1906
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1907
  %30 = load float, ptr %29, align 4, !dbg !1907
  %31 = fmul float %4, %30, !dbg !1908
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1909
  store float %31, ptr %32, align 4, !dbg !1910
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !1911
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !1911
  ret void, !dbg !1912
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftAura_AllocSpark() local_unnamed_addr #6 !dbg !1913 {
  %1 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1946
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !1948
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1948
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1949
  br i1 %4, label %8, label %5, !dbg !1950

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %3, !1944, !DIExpression(), !1951)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 160, !dbg !1952
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1954
  store ptr addrspace(271) %7, ptr addrspace(271) %2, align 4, !dbg !1955
  br label %19, !dbg !1956

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 40, !dbg !1957
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1957
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !1959
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1959
  %13 = icmp slt i32 %10, %12, !dbg !1960
  br i1 %13, label %14, label %28, !dbg !1961

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !1962
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1962
  %17 = add nsw i32 %10, 1, !dbg !1964
  store i32 %17, ptr addrspace(271) %9, align 4, !dbg !1965
  %18 = getelementptr inbounds %struct.EftAuraSpark, ptr addrspace(271) %16, i32 %10, !dbg !1966
    #dbg_value(ptr addrspace(271) %18, !1944, !DIExpression(), !1951)
  br label %19

19:                                               ; preds = %14, %5
  %20 = phi ptr addrspace(271) [ %3, %5 ], [ %18, %14 ], !dbg !1967
    #dbg_value(ptr addrspace(271) %20, !1944, !DIExpression(), !1951)
  %21 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1968
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 32, !dbg !1969
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1970
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 160, !dbg !1971
  store ptr addrspace(271) %23, ptr addrspace(271) %24, align 4, !dbg !1972
  %25 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1973
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 32, !dbg !1974
  store ptr addrspace(271) %20, ptr addrspace(271) %26, align 4, !dbg !1975
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !1976
  %27 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1977
  br label %28, !dbg !1978

28:                                               ; preds = %8, %19
  %29 = phi ptr [ %27, %19 ], [ null, %8 ], !dbg !1951
  ret ptr %29, !dbg !1979
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftAura_FreeSparks(i32 noundef %0) local_unnamed_addr #7 !dbg !1980 {
    #dbg_value(i32 %0, !1984, !DIExpression(), !1988)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !1989
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !1990
    #dbg_value(ptr addrspace(271) %3, !1985, !DIExpression(), !1988)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !1991
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1992
  br i1 %5, label %25, label %6, !dbg !1993

6:                                                ; preds = %1, %21
  %7 = phi ptr addrspace(271) [ %23, %21 ], [ %4, %1 ]
  %8 = phi ptr addrspace(271) [ %22, %21 ], [ %3, %1 ]
    #dbg_value(ptr addrspace(271) %8, !1985, !DIExpression(), !1988)
    #dbg_value(ptr addrspace(271) %7, !1987, !DIExpression(), !1988)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1994
  %10 = load i8, ptr addrspace(271) %9, align 4, !dbg !1994
  %11 = zext i8 %10 to i32, !dbg !1997
  %12 = icmp eq i32 %0, %11, !dbg !1998
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 160, !dbg !1999
  br i1 %12, label %14, label %21, !dbg !2000

14:                                               ; preds = %6
  %15 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2001
  store ptr addrspace(271) %15, ptr addrspace(271) %8, align 4, !dbg !2003
  %16 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2004
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 28, !dbg !2005
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !2006
  store ptr addrspace(271) %18, ptr addrspace(271) %13, align 4, !dbg !2007
  %19 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2008
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 28, !dbg !2009
  store ptr addrspace(271) %7, ptr addrspace(271) %20, align 4, !dbg !2010
  br label %21

21:                                               ; preds = %6, %14
  %22 = phi ptr addrspace(271) [ %8, %14 ], [ %13, %6 ], !dbg !1988
    #dbg_value(ptr addrspace(271) %22, !1985, !DIExpression(), !1988)
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1991
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !2011
  br i1 %24, label %25, label %6, !dbg !2012, !llvm.loop !2013

25:                                               ; preds = %21, %1
  ret void, !dbg !2016
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAura_SpawnSpark(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, ptr noundef %4, float noundef %5) local_unnamed_addr #0 !dbg !2017 {
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !2031
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !2032
    #dbg_assign(i1 poison, !2027, !DIExpression(), !2032, ptr %8, !DIExpression(), !2033)
    #dbg_value(ptr %0, !2021, !DIExpression(), !2033)
    #dbg_value(i32 %1, !2022, !DIExpression(), !2033)
    #dbg_value(i32 %2, !2023, !DIExpression(), !2033)
    #dbg_value(i32 %3, !2024, !DIExpression(), !2033)
    #dbg_value(ptr %4, !2025, !DIExpression(), !2033)
    #dbg_value(float %5, !2026, !DIExpression(), !2033)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !2034
  %9 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2035
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !2037
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !2037
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !2038
  br i1 %12, label %16, label %13, !dbg !2039

13:                                               ; preds = %6
    #dbg_value(ptr addrspace(271) %11, !1944, !DIExpression(), !2040)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 160, !dbg !2041
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2042
  store ptr addrspace(271) %15, ptr addrspace(271) %10, align 4, !dbg !2043
  br label %27, !dbg !2044

16:                                               ; preds = %6
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !2045
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2045
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !2046
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2046
  %21 = icmp slt i32 %18, %20, !dbg !2047
  br i1 %21, label %22, label %36, !dbg !2048

22:                                               ; preds = %16
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !2049
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2049
  %25 = add nsw i32 %18, 1, !dbg !2050
  store i32 %25, ptr addrspace(271) %17, align 4, !dbg !2051
  %26 = getelementptr inbounds %struct.EftAuraSpark, ptr addrspace(271) %24, i32 %18, !dbg !2052
    #dbg_value(ptr addrspace(271) %26, !1944, !DIExpression(), !2040)
  br label %27

27:                                               ; preds = %22, %13
  %28 = phi ptr addrspace(271) [ %11, %13 ], [ %26, %22 ], !dbg !2053
    #dbg_value(ptr addrspace(271) %28, !1944, !DIExpression(), !2040)
  %29 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2054
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 32, !dbg !2055
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !2056
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 160, !dbg !2057
  store ptr addrspace(271) %31, ptr addrspace(271) %32, align 4, !dbg !2058
  %33 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2059
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 32, !dbg !2060
  store ptr addrspace(271) %28, ptr addrspace(271) %34, align 4, !dbg !2061
  store i32 0, ptr addrspace(271) %28, align 4, !dbg !2062
  %35 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2063
  br label %36, !dbg !2064

36:                                               ; preds = %16, %27
  %37 = phi ptr [ %35, %27 ], [ null, %16 ], !dbg !2040
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !2065
    #dbg_value(ptr addrspace(271) %38, !2028, !DIExpression(), !2033)
  %39 = tail call i32 @Port_Rand() #12, !dbg !2066
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2067
  %41 = load i32, ptr %40, align 4, !dbg !2067
  %42 = srem i32 %39, %41, !dbg !2068
    #dbg_value(i32 %42, !2029, !DIExpression(), !2033)
  %43 = icmp eq ptr addrspace(271) %38, null, !dbg !2069
  br i1 %43, label %209, label %44, !dbg !2071

44:                                               ; preds = %36
  %45 = trunc i32 %1 to i8, !dbg !2072
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !2073
  store i8 %45, ptr addrspace(271) %46, align 4, !dbg !2074
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !2075
  %47 = load i32, ptr %0, align 4, !dbg !2076
  %48 = lshr i32 %47, 4, !dbg !2078
  %49 = and i32 %48, 8, !dbg !2078
  store i32 %49, ptr addrspace(271) %38, align 4, !dbg !2079
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2080
  %51 = load i32, ptr %50, align 4, !dbg !2080
  %52 = add nsw i32 %51, -9, !dbg !2082
  %53 = icmp ult i32 %52, 2, !dbg !2083
  br i1 %53, label %54, label %56, !dbg !2084

54:                                               ; preds = %44
  %55 = or disjoint i32 %49, 16, !dbg !2085
  store i32 %55, ptr addrspace(271) %38, align 4, !dbg !2087
  br label %56, !dbg !2088

56:                                               ; preds = %54, %44
  %57 = phi i32 [ %55, %54 ], [ %49, %44 ]
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2089
  %59 = load i32, ptr %58, align 4, !dbg !2089
  %60 = icmp eq i32 %59, 1, !dbg !2091
  br i1 %60, label %61, label %63, !dbg !2092

61:                                               ; preds = %56
  %62 = or i32 %57, 2, !dbg !2093
  store i32 %62, ptr addrspace(271) %38, align 4, !dbg !2095
  br label %63, !dbg !2096

63:                                               ; preds = %61, %56
  %64 = trunc i32 %2 to i8, !dbg !2097
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 5, !dbg !2098
  store i8 %64, ptr addrspace(271) %65, align 1, !dbg !2099
  %66 = trunc i32 %3 to i8, !dbg !2100
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 6, !dbg !2101
  store i8 %66, ptr addrspace(271) %67, align 2, !dbg !2102
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !2103
  store float 0.000000e+00, ptr addrspace(271) %68, align 4, !dbg !2104
  %69 = load i32, ptr addrspace(271) %38, align 4, !dbg !2105
  %70 = and i32 %69, 16, !dbg !2107
  %71 = icmp eq i32 %70, 0, !dbg !2108
  %72 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2109
  %73 = select i1 %71, i32 448, i32 456
  %74 = select i1 %71, i32 452, i32 460
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 %73, !dbg !2109
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !2109
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 %74, !dbg !2109
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !2109
  %79 = tail call i32 @Port_Rand() #12, !dbg !2109
  %80 = sitofp i32 %79 to float, !dbg !2109
  %81 = fdiv float %80, 0x41DFFFFFE0000000, !dbg !2109
  %82 = fmul float %78, %81, !dbg !2109
  %83 = fadd float %76, %82, !dbg !2109
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !2109
  store float %83, ptr addrspace(271) %84, align 4, !dbg !2109
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 32, !dbg !2110
  store float %5, ptr addrspace(271) %85, align 4, !dbg !2111
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 64, !dbg !2112
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !2113
  tail call void @Vec4_Copy(ptr noundef %87, ptr noundef %4) #12, !dbg !2114
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 80, !dbg !2115
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !2116
  tail call void @Vec4_Set(ptr noundef %89, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2117
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 7, !dbg !2118
  store i8 1, ptr addrspace(271) %90, align 1, !dbg !2119
  %91 = load i32, ptr %0, align 4, !dbg !2120
  %92 = and i32 %91, 32, !dbg !2122
  %93 = icmp eq i32 %92, 0, !dbg !2123
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 112, !dbg !2124
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !2124
  %96 = sext i32 %42 to i64, !dbg !2124
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 124, !dbg !2124
  br i1 %93, label %98, label %139, !dbg !2125

98:                                               ; preds = %63
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 1104, !dbg !2126
  %100 = getelementptr inbounds %struct.Vec4, ptr %99, i64 %96, !dbg !2128
  tail call void @Vec3_Copy(ptr noundef %95, ptr noundef nonnull %100) #12, !dbg !2129
  store float 0.000000e+00, ptr addrspace(271) %97, align 4, !dbg !2130
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 12, !dbg !2131
  %102 = load float, ptr %101, align 4, !dbg !2131
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !2132
  %104 = load float, ptr %103, align 4, !dbg !2132
  %105 = fmul float %102, %104, !dbg !2133
    #dbg_value(float %105, !2030, !DIExpression(), !2033)
    #dbg_assign(i1 poison, !1399, !DIExpression(), !2031, ptr %7, !DIExpression(), !2134)
    #dbg_value(ptr %8, !1397, !DIExpression(), !2134)
    #dbg_value(i32 %1, !1398, !DIExpression(), !2134)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !2136
  call void @BtlCharApi_GetVelocity(i32 noundef %1, ptr noundef nonnull %7) #12, !dbg !2137
  %106 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2138
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 380, !dbg !2139
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !2139
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %108) #12, !dbg !2140
    #dbg_value(float 1.000000e+00, !1400, !DIExpression(), !2141)
  %109 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2142
  %110 = load float, ptr %109, align 4, !dbg !2142
  %111 = fneg float %110, !dbg !2143
    #dbg_value(float %111, !1402, !DIExpression(), !2141)
  %112 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2144
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 12, !dbg !2145
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !2145
  %115 = call i32 @Port_Rand() #12, !dbg !2146
  %116 = sitofp i32 %115 to float, !dbg !2147
  %117 = fdiv float %116, 0x41DFFFFFE0000000, !dbg !2148
  %118 = fmul float %114, %117, !dbg !2149
    #dbg_value(float %118, !1403, !DIExpression(), !2141)
  %119 = load float, ptr %7, align 4, !dbg !2150
  %120 = fneg float %119, !dbg !2151
    #dbg_value(float %120, !1404, !DIExpression(), !2141)
    #dbg_value(ptr %8, !1405, !DIExpression(), !2141)
  call void @Vec4_Set(ptr noundef nonnull %8, float noundef %120, float noundef %118, float noundef %111, float noundef 1.000000e+00) #12, !dbg !2152
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #12, !dbg !2153
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !2154
  %121 = load i32, ptr addrspace(271) %38, align 4, !dbg !2155
  %122 = and i32 %121, 8, !dbg !2157
  %123 = icmp eq i32 %122, 0, !dbg !2158
  %124 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2159
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 24, !dbg !2159
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 28, !dbg !2159
  br i1 %123, label %133, label %127, !dbg !2160

127:                                              ; preds = %98
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 488, !dbg !2161
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !2163
  store float %129, ptr addrspace(271) %125, align 4, !dbg !2164
  %130 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2165
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 492, !dbg !2165
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !2166
  store float %132, ptr addrspace(271) %126, align 4, !dbg !2167
  br label %162, !dbg !2168

133:                                              ; preds = %98
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 480, !dbg !2169
  %135 = load float, ptr addrspace(271) %134, align 4, !dbg !2171
  store float %135, ptr addrspace(271) %125, align 4, !dbg !2172
  %136 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2173
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 484, !dbg !2173
  %138 = load float, ptr addrspace(271) %137, align 4, !dbg !2174
  store float %138, ptr addrspace(271) %126, align 4, !dbg !2175
  br label %162

139:                                              ; preds = %63
  %140 = getelementptr inbounds nuw i8, ptr %0, i64 1168, !dbg !2176
  %141 = getelementptr inbounds %struct.Vec4, ptr %140, i64 %96, !dbg !2178
  tail call void @Vec3_Copy(ptr noundef %95, ptr noundef nonnull %141) #12, !dbg !2179
  store float 0.000000e+00, ptr addrspace(271) %97, align 4, !dbg !2180
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 12, !dbg !2181
  %143 = load float, ptr %142, align 4, !dbg !2182
    #dbg_value(float %143, !2030, !DIExpression(), !2033)
  call void @EftAura_GetSparkDirAlt(ptr noundef nonnull %8, i32 noundef %1) #13, !dbg !2183
  %144 = load i32, ptr addrspace(271) %38, align 4, !dbg !2184
  %145 = and i32 %144, 8, !dbg !2186
  %146 = icmp eq i32 %145, 0, !dbg !2187
  %147 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2188
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 24, !dbg !2188
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 28, !dbg !2188
  br i1 %146, label %156, label %150, !dbg !2189

150:                                              ; preds = %139
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 504, !dbg !2190
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !2192
  store float %152, ptr addrspace(271) %148, align 4, !dbg !2193
  %153 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2194
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 508, !dbg !2194
  %155 = load float, ptr addrspace(271) %154, align 4, !dbg !2195
  store float %155, ptr addrspace(271) %149, align 4, !dbg !2196
  br label %162, !dbg !2197

156:                                              ; preds = %139
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 496, !dbg !2198
  %158 = load float, ptr addrspace(271) %157, align 4, !dbg !2200
  store float %158, ptr addrspace(271) %148, align 4, !dbg !2201
  %159 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2202
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 500, !dbg !2202
  %161 = load float, ptr addrspace(271) %160, align 4, !dbg !2203
  store float %161, ptr addrspace(271) %149, align 4, !dbg !2204
  br label %162

162:                                              ; preds = %150, %156, %127, %133
  %163 = phi float [ %143, %150 ], [ %143, %156 ], [ %105, %127 ], [ %105, %133 ], !dbg !2124
    #dbg_value(float %163, !2030, !DIExpression(), !2033)
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 96, !dbg !2205
  %165 = addrspacecast ptr addrspace(271) %164 to ptr, !dbg !2206
  call void @Vec4_Copy(ptr noundef %165, ptr noundef nonnull %8) #12, !dbg !2207
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 108, !dbg !2208
  store float 1.000000e+00, ptr addrspace(271) %166, align 4, !dbg !2209
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 128, !dbg !2210
  %168 = addrspacecast ptr addrspace(271) %167 to ptr, !dbg !2211
  call void @Vec3_Set(ptr noundef %168, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00) #12, !dbg !2212
  %169 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2213
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 440, !dbg !2214
  %171 = load float, ptr addrspace(271) %170, align 4, !dbg !2214
  %172 = fdiv float %163, %171, !dbg !2215
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 140, !dbg !2216
  store float %172, ptr addrspace(271) %173, align 4, !dbg !2217
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 144, !dbg !2218
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !2219
  call void @Vec4_Set(ptr noundef %175, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !2220
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !2221
  store float 0.000000e+00, ptr addrspace(271) %176, align 4, !dbg !2222
  %177 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2223
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 468, !dbg !2224
  %179 = load float, ptr addrspace(271) %178, align 4, !dbg !2224
  %180 = fmul float %179, 0x400921FB40000000, !dbg !2225
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 20, !dbg !2226
  store float %180, ptr addrspace(271) %181, align 4, !dbg !2227
  %182 = call i32 @Port_Rand() #12, !dbg !2228
  %183 = and i32 %182, 1, !dbg !2230
  %184 = icmp eq i32 %183, 0, !dbg !2231
  br i1 %184, label %188, label %185, !dbg !2232

185:                                              ; preds = %162
  %186 = load float, ptr addrspace(271) %181, align 4, !dbg !2233
  %187 = fneg float %186, !dbg !2235
  store float %187, ptr addrspace(271) %181, align 4, !dbg !2236
  br label %188, !dbg !2237

188:                                              ; preds = %185, %162
  %189 = load i32, ptr addrspace(271) %38, align 4, !dbg !2238
  %190 = and i32 %189, 4, !dbg !2240
  %191 = icmp eq i32 %190, 0, !dbg !2241
  br i1 %191, label %192, label %195, !dbg !2242

192:                                              ; preds = %188
  %193 = and i32 %189, 2, !dbg !2243
  %194 = icmp eq i32 %193, 0, !dbg !2245
  br i1 %194, label %209, label %195, !dbg !2246

195:                                              ; preds = %192, %188
  %196 = phi i32 [ 512, %188 ], [ 520, %192 ]
  %197 = phi i32 [ 516, %188 ], [ 524, %192 ]
  %198 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2247
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 %196, !dbg !2247
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !2247
  %201 = load float, ptr addrspace(271) %181, align 4, !dbg !2247
  %202 = fmul float %200, %201, !dbg !2247
  store float %202, ptr addrspace(271) %181, align 4, !dbg !2247
  %203 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2247
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 %197, !dbg !2247
  %205 = load float, ptr addrspace(271) %204, align 4, !dbg !2247
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 28, !dbg !2247
  %207 = load float, ptr addrspace(271) %206, align 4, !dbg !2247
  %208 = fmul float %205, %207, !dbg !2247
  store float %208, ptr addrspace(271) %206, align 4, !dbg !2247
  br label %209, !dbg !2248

209:                                              ; preds = %195, %192, %36
  %210 = phi i32 [ 0, %36 ], [ 1, %192 ], [ 1, %195 ], !dbg !2033
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !2248
  ret i32 %210, !dbg !2249
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !2250 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2278
    #dbg_assign(i1 poison, !2258, !DIExpression(), !2278, ptr %5, !DIExpression(), !2279)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !2280
    #dbg_assign(i1 poison, !2259, !DIExpression(), !2280, ptr %6, !DIExpression(), !2279)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !2281
    #dbg_assign(i1 poison, !2260, !DIExpression(), !2281, ptr %7, !DIExpression(), !2279)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !2282
    #dbg_assign(i1 poison, !2261, !DIExpression(), !2282, ptr %8, !DIExpression(), !2279)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !2283
    #dbg_assign(i1 poison, !2262, !DIExpression(), !2283, ptr %9, !DIExpression(), !2279)
    #dbg_value(ptr %0, !2254, !DIExpression(), !2279)
    #dbg_value(i32 %1, !2255, !DIExpression(), !2279)
    #dbg_value(i32 %2, !2256, !DIExpression(), !2279)
    #dbg_value(i32 %3, !2257, !DIExpression(), !2279)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !2284
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !2285
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !2286
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !2287
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !2288
    #dbg_value(i32 1, !2263, !DIExpression(), !2279)
  %10 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2289
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 464, !dbg !2290
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !2290
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2291
  %14 = load float, ptr %13, align 4, !dbg !2291
  %15 = fmul float %12, %14, !dbg !2292
    #dbg_value(float %15, !2264, !DIExpression(), !2279)
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !2293
  %16 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2294
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1188, !dbg !2295
  %18 = sext i32 %2 to i64, !dbg !2294
  %19 = getelementptr inbounds %struct.EftAuraCfgSpark, ptr addrspace(271) %17, i32 %2, !dbg !2294
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2296
    #dbg_value(i32 %20, !2267, !DIExpression(), !2279)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !2297
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2298
    #dbg_value(i32 %22, !2266, !DIExpression(), !2279)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 816, !dbg !2299
  %24 = getelementptr inbounds %struct.Vec4, ptr %23, i64 %18, !dbg !2300
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %24) #12, !dbg !2301
  call void @Vec4_Set(ptr noundef nonnull %7, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !2302
  %25 = icmp sgt i32 %22, -1, !dbg !2303
  br i1 %25, label %26, label %35, !dbg !2305

26:                                               ; preds = %4
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %22, ptr noundef nonnull %6) #12, !dbg !2306
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %6, ptr noundef nonnull %5) #12, !dbg !2308
  %27 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %8) #12, !dbg !2309
  %28 = call float @Port_sqrtf(float noundef %27) #12, !dbg !2310
    #dbg_value(float %28, !2265, !DIExpression(), !2279)
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %8) #12, !dbg !2311
  %29 = fcmp olt float %15, %28, !dbg !2312
  br i1 %29, label %30, label %35, !dbg !2314

30:                                               ; preds = %26
  %31 = fdiv float %28, %15, !dbg !2315
  %32 = fadd float %31, 1.000000e+00, !dbg !2317
  %33 = fptosi float %32 to i32, !dbg !2318
    #dbg_value(i32 %33, !2263, !DIExpression(), !2279)
    #dbg_value(i32 0, !2268, !DIExpression(), !2279)
  %34 = icmp sgt i32 %33, 0, !dbg !2319
  br i1 %34, label %35, label %47, !dbg !2320

35:                                               ; preds = %4, %26, %30
  %36 = phi i32 [ %33, %30 ], [ 1, %26 ], [ 1, %4 ]
  %37 = icmp ne i32 %3, 0
  br label %38, !dbg !2320

38:                                               ; preds = %38, %35
  %39 = phi i32 [ 0, %35 ], [ %44, %38 ]
    #dbg_value(i32 %39, !2268, !DIExpression(), !2279)
  %40 = call i32 @Port_Rand() #12, !dbg !2321
  %41 = sitofp i32 %40 to float, !dbg !2322
  %42 = fdiv float %41, 0x41DFFFFFE0000000, !dbg !2323
    #dbg_value(float %42, !2269, !DIExpression(), !2324)
    #dbg_value(ptr %9, !2273, !DIExpression(), !2324)
    #dbg_value(i32 %20, !2274, !DIExpression(), !2324)
    #dbg_value(i32 %2, !2275, !DIExpression(), !2324)
    #dbg_value(i32 %1, !2276, !DIExpression(), !2324)
    #dbg_value(ptr %0, !2277, !DIExpression(), !2324)
  %43 = call i32 @EftAura_SpawnSpark(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %20, ptr noundef nonnull %9, float noundef %42) #13, !dbg !2325
    #dbg_value(i32 %39, !2268, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2279)
  %44 = add nuw nsw i32 %39, 1
    #dbg_value(i32 %44, !2268, !DIExpression(), !2279)
  %45 = icmp eq i32 %44, %36
  %46 = select i1 %37, i1 true, i1 %45, !dbg !2326
  br i1 %46, label %47, label %38, !dbg !2326, !llvm.loop !2328

47:                                               ; preds = %38, %30
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !2331
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !2331
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !2331
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !2331
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2331
  ret void, !dbg !2332
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_StepSparks(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2333 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2350
    #dbg_assign(i1 poison, !2339, !DIExpression(), !2350, ptr %3, !DIExpression(), !2351)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2352
    #dbg_assign(i1 poison, !2340, !DIExpression(), !2352, ptr %4, !DIExpression(), !2351)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2353
    #dbg_assign(i1 poison, !2341, !DIExpression(), !2353, ptr %5, !DIExpression(), !2351)
    #dbg_value(ptr %0, !2337, !DIExpression(), !2351)
    #dbg_value(i32 %1, !2338, !DIExpression(), !2351)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !2354
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !2355
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !2356
    #dbg_value(float 1.000000e+00, !2346, !DIExpression(), !2351)
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !2357
  %6 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2358
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !2359
    #dbg_value(ptr addrspace(271) %7, !2342, !DIExpression(), !2351)
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !2360
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2361
  br i1 %9, label %129, label %10, !dbg !2362

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 816
  br label %12, !dbg !2362

12:                                               ; preds = %10, %125
  %13 = phi ptr addrspace(271) [ %8, %10 ], [ %127, %125 ]
  %14 = phi ptr addrspace(271) [ %7, %10 ], [ %126, %125 ]
    #dbg_value(ptr addrspace(271) %14, !2342, !DIExpression(), !2351)
    #dbg_value(ptr addrspace(271) %13, !2343, !DIExpression(), !2351)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !2363
  %16 = load i8, ptr addrspace(271) %15, align 4, !dbg !2363
  %17 = zext i8 %16 to i32, !dbg !2366
  %18 = icmp eq i32 %1, %17, !dbg !2367
  br i1 %18, label %19, label %123, !dbg !2368

19:                                               ; preds = %12
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !2369
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2369
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !2372
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !2372
  %24 = fcmp olt float %21, %23, !dbg !2373
  br i1 %24, label %36, label %25, !dbg !2374

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 5, !dbg !2375
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !2375
  %28 = zext i8 %27 to i32, !dbg !2377
  call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef %28, i32 noundef 1) #13, !dbg !2378
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 160, !dbg !2379
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !2380
  store ptr addrspace(271) %30, ptr addrspace(271) %14, align 4, !dbg !2381
  %31 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2382
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 28, !dbg !2383
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !2384
  store ptr addrspace(271) %33, ptr addrspace(271) %29, align 4, !dbg !2385
  %34 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2386
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 28, !dbg !2387
  store ptr addrspace(271) %13, ptr addrspace(271) %35, align 4, !dbg !2388
  br label %125, !dbg !2389

36:                                               ; preds = %19
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !2390
    #dbg_value(ptr addrspace(271) %37, !2344, !DIExpression(), !2351)
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2392
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 5, !dbg !2393
  %40 = load i8, ptr addrspace(271) %39, align 1, !dbg !2393
  %41 = zext i8 %40 to i64, !dbg !2394
  %42 = getelementptr inbounds nuw %struct.Vec4, ptr %11, i64 %41, !dbg !2394
  call void @Vec4_Copy(ptr noundef %38, ptr noundef nonnull %42) #12, !dbg !2395
  %43 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2396
  %44 = load i8, ptr addrspace(271) %39, align 1, !dbg !2397
  %45 = zext i8 %44 to i32, !dbg !2396
  %46 = getelementptr inbounds nuw %struct.EftAuraCfgSpark, ptr addrspace(271) %43, i32 %45, !dbg !2396
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1192, !dbg !2398
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !2399
    #dbg_value(i32 %48, !2349, !DIExpression(), !2351)
  %49 = icmp sgt i32 %48, -1, !dbg !2400
  br i1 %49, label %50, label %55, !dbg !2402

50:                                               ; preds = %36
  %51 = load i8, ptr addrspace(271) %15, align 4, !dbg !2403
  %52 = zext i8 %51 to i32, !dbg !2405
  call void @BtlCharApi_GetNodePos(i32 noundef %52, i32 noundef %48, ptr noundef nonnull %4) #12, !dbg !2406
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %38) #12, !dbg !2407
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !2408
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !2408
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef nonnull %3, float noundef %54) #12, !dbg !2409
  call void @Vec4_Add(ptr noundef %38, ptr noundef %38, ptr noundef nonnull %5) #12, !dbg !2410
  br label %55, !dbg !2411

55:                                               ; preds = %50, %36
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 60, !dbg !2412
  store float 1.000000e+00, ptr addrspace(271) %56, align 4, !dbg !2413
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 96, !dbg !2414
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !2415
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28, !dbg !2416
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !2416
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef %58, float noundef %60) #12, !dbg !2417
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 80, !dbg !2418
    #dbg_value(ptr addrspace(271) %61, !2345, !DIExpression(), !2351)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !2419
  call void @Vec4_Add(ptr noundef %62, ptr noundef %62, ptr noundef nonnull %5) #12, !dbg !2420
  %63 = load float, ptr addrspace(271) %20, align 4, !dbg !2421
  %64 = load float, ptr addrspace(271) %22, align 4, !dbg !2422
  %65 = fdiv float %63, %64, !dbg !2423
    #dbg_value(float %65, !2347, !DIExpression(), !2351)
  %66 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2424
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 472, !dbg !2425
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !2425
  %69 = fmul float %65, %68, !dbg !2426
  %70 = load float, ptr addrspace(271) %59, align 4, !dbg !2427
  %71 = fadd float %70, %69, !dbg !2428
  store float %71, ptr addrspace(271) %59, align 4, !dbg !2429
  %72 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2430
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 476, !dbg !2431
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !2431
  %75 = fmul float %65, %74, !dbg !2432
  %76 = fmul float %71, %75, !dbg !2433
  store float %76, ptr addrspace(271) %59, align 4, !dbg !2434
  call void @Vec4_Add(ptr noundef %38, ptr noundef %38, ptr noundef %62) #12, !dbg !2435
  store float 1.000000e+00, ptr addrspace(271) %56, align 4, !dbg !2436
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !2437
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !2437
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !2438
  %80 = load float, ptr addrspace(271) %79, align 4, !dbg !2439
  %81 = fadd float %78, %80, !dbg !2440
  store float %81, ptr addrspace(271) %79, align 4, !dbg !2441
  %82 = fcmp ult float %81, 0x400921FB40000000, !dbg !2442
  br i1 %82, label %83, label %85, !dbg !2444

83:                                               ; preds = %55
  %84 = fcmp ugt float %81, 0xC00921FB40000000, !dbg !2445
  br i1 %84, label %88, label %85, !dbg !2447

85:                                               ; preds = %83, %55
  %86 = phi float [ 0xC01921FB40000000, %55 ], [ 0x401921FB40000000, %83 ]
  %87 = fadd float %81, %86, !dbg !2448
  store float %87, ptr addrspace(271) %79, align 4, !dbg !2448
  br label %88, !dbg !2449

88:                                               ; preds = %85, %83
  %89 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !2449
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 444, !dbg !2450
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !2451
    #dbg_value(float %91, !2348, !DIExpression(), !2351)
  %92 = load float, ptr addrspace(271) %22, align 4, !dbg !2452
  %93 = load float, ptr addrspace(271) %20, align 4, !dbg !2454
  %94 = fsub float %92, %93, !dbg !2455
  %95 = fcmp ugt float %94, %91, !dbg !2456
  br i1 %95, label %106, label %96, !dbg !2457

96:                                               ; preds = %88
  %97 = load i32, ptr addrspace(271) %13, align 4, !dbg !2458
  %98 = and i32 %97, 1, !dbg !2461
  %99 = icmp eq i32 %98, 0, !dbg !2462
  br i1 %99, label %100, label %113, !dbg !2463

100:                                              ; preds = %96
  %101 = or disjoint i32 %97, 1, !dbg !2464
  store i32 %101, ptr addrspace(271) %13, align 4, !dbg !2466
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 124, !dbg !2467
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !2467
  %104 = fneg float %103, !dbg !2468
  %105 = fdiv float %104, %91, !dbg !2469
  br label %110, !dbg !2470

106:                                              ; preds = %88
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 440, !dbg !2471
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !2471
  %109 = fcmp olt float %108, %93, !dbg !2473
  br i1 %109, label %110, label %113, !dbg !2474

110:                                              ; preds = %106, %100
  %111 = phi float [ %105, %100 ], [ 0.000000e+00, %106 ]
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 140, !dbg !2475
  store float %111, ptr addrspace(271) %112, align 4, !dbg !2475
  br label %113, !dbg !2476

113:                                              ; preds = %110, %106, %96
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 140, !dbg !2476
  %115 = load float, ptr addrspace(271) %114, align 4, !dbg !2476
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 124, !dbg !2477
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !2478
  %118 = fadd float %115, %117, !dbg !2479
  %119 = fcmp olt float %118, 0.000000e+00, !dbg !2480
  %120 = select i1 %119, float 0.000000e+00, float %118, !dbg !2482
  store float %120, ptr addrspace(271) %116, align 4, !dbg !2483
  %121 = fadd float %93, 1.000000e+00, !dbg !2484
  store float %121, ptr addrspace(271) %20, align 4, !dbg !2485
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 160, !dbg !2486
    #dbg_value(ptr addrspace(271) %122, !2342, !DIExpression(), !2351)
  br label %125

123:                                              ; preds = %12
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 160, !dbg !2487
    #dbg_value(ptr addrspace(271) %124, !2342, !DIExpression(), !2351)
  br label %125

125:                                              ; preds = %25, %113, %123
  %126 = phi ptr addrspace(271) [ %122, %113 ], [ %14, %25 ], [ %124, %123 ], !dbg !2351
    #dbg_value(ptr addrspace(271) %126, !2342, !DIExpression(), !2351)
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !2360
  %128 = icmp eq ptr addrspace(271) %127, null, !dbg !2489
  br i1 %128, label %129, label %12, !dbg !2490, !llvm.loop !2491

129:                                              ; preds = %125, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !2494
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !2494
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !2494
  ret void, !dbg !2495
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_UpdateSparks(ptr noundef %0, i32 noundef %1, ptr noundef captures(none) %2) local_unnamed_addr #0 !dbg !2496 {
    #dbg_value(ptr %0, !2500, !DIExpression(), !2504)
    #dbg_value(i32 %1, !2501, !DIExpression(), !2504)
    #dbg_value(ptr %2, !2502, !DIExpression(), !2504)
  %4 = load i32, ptr %2, align 4, !dbg !2505
  %5 = and i32 %4, 1, !dbg !2507
  %6 = icmp eq i32 %5, 0, !dbg !2508
  br i1 %6, label %7, label %10, !dbg !2509

7:                                                ; preds = %3
    #dbg_value(i32 0, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 0, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 1, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 1, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 2, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 2, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 3, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 3, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 4, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 4, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 5, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 5, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 6, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 6, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 7, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 7, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 8, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 8, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 9, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 9, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 10, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 10, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 11, !2503, !DIExpression(), !2504)
  tail call void @EftAura_SpawnSparks(ptr noundef %0, i32 noundef %1, i32 noundef 11, i32 noundef 0) #13, !dbg !2510
    #dbg_value(i32 12, !2503, !DIExpression(), !2504)
  %8 = load i32, ptr %2, align 4, !dbg !2514
  %9 = or i32 %8, 1, !dbg !2515
  store i32 %9, ptr %2, align 4, !dbg !2516
  br label %10, !dbg !2517

10:                                               ; preds = %7, %3
  tail call void @EftAura_StepSparks(ptr noundef %0, i32 noundef %1) #13, !dbg !2518
  ret void, !dbg !2519
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_DrawSparks(ptr noundef readonly captures(none) %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !2520 {
    #dbg_value(ptr %0, !2524, !DIExpression(), !2532)
    #dbg_value(i32 %1, !2525, !DIExpression(), !2532)
    #dbg_value(float %2, !2526, !DIExpression(), !2532)
  %4 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2533
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !2534
    #dbg_value(ptr addrspace(271) %5, !2527, !DIExpression(), !2532)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 648, !dbg !2535
    #dbg_value(ptr addrspace(271) %6, !2528, !DIExpression(), !2532)
  %7 = load i32, ptr %0, align 4, !dbg !2536
  %8 = and i32 %7, 32, !dbg !2538
  %9 = icmp eq i32 %8, 0, !dbg !2539
  br i1 %9, label %10, label %17, !dbg !2540

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2541
  %12 = load float, ptr %11, align 4, !dbg !2541
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2543
  %14 = load float, ptr %13, align 4, !dbg !2543
  %15 = fmul float %12, %14, !dbg !2544
  %16 = fmul float %2, %15, !dbg !2545
    #dbg_value(float %16, !2531, !DIExpression(), !2532)
  br label %17

17:                                               ; preds = %3, %10
  %18 = phi float [ %16, %10 ], [ %2, %3 ], !dbg !2546
    #dbg_value(float %18, !2531, !DIExpression(), !2532)
    #dbg_value(ptr addrspace(271) %5, !2527, !DIExpression(), !2532)
  %19 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2547
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !2548
  br i1 %20, label %78, label %21, !dbg !2549

21:                                               ; preds = %17
  %22 = addrspacecast ptr addrspace(271) %6 to ptr
  br label %23, !dbg !2549

23:                                               ; preds = %21, %74
  %24 = phi ptr addrspace(271) [ %19, %21 ], [ %76, %74 ]
    #dbg_value(ptr addrspace(271) %24, !2530, !DIExpression(), !2532)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !2550
  %26 = load i8, ptr addrspace(271) %25, align 4, !dbg !2550
  %27 = zext i8 %26 to i32, !dbg !2553
  %28 = icmp eq i32 %1, %27, !dbg !2554
  br i1 %28, label %29, label %74, !dbg !2555

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 112, !dbg !2556
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !2558
  %32 = fmul float %31, 2.550000e+02, !dbg !2559
  %33 = fptoui float %32 to i32, !dbg !2560
  %34 = trunc i32 %33 to i8, !dbg !2560
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 116, !dbg !2561
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !2561
  %37 = fmul float %36, 2.550000e+02, !dbg !2562
  %38 = fptoui float %37 to i32, !dbg !2563
  %39 = trunc i32 %38 to i8, !dbg !2563
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 120, !dbg !2564
  %41 = load float, ptr addrspace(271) %40, align 4, !dbg !2564
  %42 = fmul float %41, 2.550000e+02, !dbg !2565
  %43 = fptoui float %42 to i32, !dbg !2566
  %44 = trunc i32 %43 to i8, !dbg !2566
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 124, !dbg !2567
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !2567
  %47 = fmul float %46, 2.550000e+02, !dbg !2568
  %48 = fmul float %18, %47, !dbg !2569
  %49 = fptoui float %48 to i32, !dbg !2570
  %50 = trunc i32 %49 to i8, !dbg !2570
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 48, !dbg !2571
  %52 = load float, ptr addrspace(271) %51, align 4, !dbg !2572
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 52, !dbg !2573
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !2573
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 56, !dbg !2574
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !2574
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 144, !dbg !2575
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !2576
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 148, !dbg !2577
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !2577
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 152, !dbg !2578
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !2578
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 156, !dbg !2579
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !2579
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !2580
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !2580
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 24, !dbg !2581
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !2581
  %69 = fmul float %68, 4.096000e+03, !dbg !2582
  %70 = fptoui float %69 to i32, !dbg !2583
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 7, !dbg !2584
  %72 = load i8, ptr addrspace(271) %71, align 1, !dbg !2584
  %73 = zext i8 %72 to i32, !dbg !2585
  tail call void @EftSpr_DrawRot(i8 noundef %34, i8 noundef %39, i8 noundef %44, i8 noundef %50, float noundef %52, float noundef %54, float noundef %56, float noundef %58, float noundef %60, float noundef %62, float noundef %64, float noundef %66, i32 noundef 0, i32 noundef 0, i32 noundef 64, i32 noundef 64, i32 noundef 0, i32 noundef %70, i32 noundef 0, i32 noundef %73, ptr noundef %22) #12, !dbg !2586
  br label %74, !dbg !2587

74:                                               ; preds = %29, %23
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 160, !dbg !2588
    #dbg_value(ptr addrspace(271) %75, !2527, !DIExpression(), !2532)
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !2547
  %77 = icmp eq ptr addrspace(271) %76, null, !dbg !2589
  br i1 %77, label %78, label %23, !dbg !2590, !llvm.loop !2591

78:                                               ; preds = %74, %17
  ret void, !dbg !2594
}

; Function Attrs: noimplicitfloat
declare !dbg !2595 dso_local void @EftSpr_DrawRot(i8 noundef, i8 noundef, i8 noundef, i8 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftAura_AllocFlame() local_unnamed_addr #6 !dbg !2598 {
  %1 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2604
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !2606
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2606
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !2607
  br i1 %4, label %8, label %5, !dbg !2608

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %3, !2602, !DIExpression(), !2609)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !2610
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2612
  store ptr addrspace(271) %7, ptr addrspace(271) %2, align 4, !dbg !2613
  br label %19, !dbg !2614

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2615
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2615
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !2617
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2617
  %13 = icmp slt i32 %10, %12, !dbg !2618
  br i1 %13, label %14, label %28, !dbg !2619

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !2620
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !2620
  %17 = add nsw i32 %10, 1, !dbg !2622
  store i32 %17, ptr addrspace(271) %9, align 4, !dbg !2623
  %18 = getelementptr inbounds %struct.EftAuraFlame, ptr addrspace(271) %16, i32 %10, !dbg !2624
    #dbg_value(ptr addrspace(271) %18, !2602, !DIExpression(), !2609)
  br label %19

19:                                               ; preds = %14, %5
  %20 = phi ptr addrspace(271) [ %3, %5 ], [ %18, %14 ], !dbg !2625
    #dbg_value(ptr addrspace(271) %20, !2602, !DIExpression(), !2609)
  %21 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2626
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !2627
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !2628
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 192, !dbg !2629
  store ptr addrspace(271) %23, ptr addrspace(271) %24, align 4, !dbg !2630
  %25 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !2631
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 20, !dbg !2632
  store ptr addrspace(271) %20, ptr addrspace(271) %26, align 4, !dbg !2633
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !2634
  %27 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2635
  br label %28, !dbg !2636

28:                                               ; preds = %8, %19
  %29 = phi ptr [ %27, %19 ], [ null, %8 ], !dbg !2609
  ret ptr %29, !dbg !2637
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 8192) i32 @EftAura_GetFlameFlags(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #8 !dbg !2638 {
    #dbg_value(ptr %0, !2642, !DIExpression(), !2647)
    #dbg_value(i32 %1, !2643, !DIExpression(), !2647)
    #dbg_value(i32 %2, !2644, !DIExpression(), !2647)
    #dbg_value(i32 %3, !2645, !DIExpression(), !2647)
    #dbg_value(i32 2048, !2646, !DIExpression(), !2647)
  %5 = icmp eq i32 %2, 0, !dbg !2648
  %6 = icmp eq i32 %3, 0, !dbg !2650
  %7 = select i1 %6, i32 0, i32 1024, !dbg !2650
  %8 = select i1 %5, i32 %7, i32 2048, !dbg !2650
    #dbg_value(i32 %8, !2646, !DIExpression(), !2647)
  %9 = load i32, ptr %0, align 4, !dbg !2651
  %10 = shl i32 %9, 1, !dbg !2653
  %11 = and i32 %10, 256, !dbg !2653
  %12 = or disjoint i32 %11, %8, !dbg !2653
    #dbg_value(i32 %12, !2646, !DIExpression(), !2647)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2654
  %14 = load i32, ptr %13, align 4, !dbg !2654
  %15 = add nsw i32 %14, -9, !dbg !2656
  %16 = icmp ult i32 %15, 2, !dbg !2657
  %17 = or disjoint i32 %12, 512, !dbg !2658
  %18 = select i1 %16, i32 %17, i32 %12, !dbg !2658
    #dbg_value(i32 %18, !2646, !DIExpression(), !2647)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2659
  %20 = load i32, ptr %19, align 4, !dbg !2659
  switch i32 %20, label %25 [
    i32 1, label %21
    i32 2, label %23
  ], !dbg !2661

21:                                               ; preds = %4
  %22 = or disjoint i32 %18, 32, !dbg !2662
    #dbg_value(i32 %22, !2646, !DIExpression(), !2647)
  br label %25, !dbg !2664

23:                                               ; preds = %4
  %24 = or disjoint i32 %18, 64, !dbg !2665
    #dbg_value(i32 %24, !2646, !DIExpression(), !2647)
  br label %25, !dbg !2668

25:                                               ; preds = %4, %23, %21
  %26 = phi i32 [ %22, %21 ], [ %24, %23 ], [ %18, %4 ], !dbg !2647
    #dbg_value(i32 %26, !2646, !DIExpression(), !2647)
  %27 = shl i32 %9, 7, !dbg !2669
  %28 = and i32 %27, 4096, !dbg !2669
  %29 = or i32 %26, %28, !dbg !2669
    #dbg_value(i32 %29, !2646, !DIExpression(), !2647)
  ret i32 %29, !dbg !2671
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftAura_GetFlameLife(i32 noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !2672 {
    #dbg_value(i32 %0, !2676, !DIExpression(), !2681)
    #dbg_value(float %1, !2677, !DIExpression(), !2681)
  %3 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2682
    #dbg_value(ptr addrspace(271) %3, !2678, !DIExpression(DW_OP_plus_uconst, 28, DW_OP_stack_value), !2681)
  %4 = and i32 %0, 512, !dbg !2683
  %5 = icmp eq i32 %4, 0, !dbg !2685
  br i1 %5, label %9, label %6, !dbg !2686

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !2687
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !2687
    #dbg_value(float %21, !2680, !DIExpression(), !2681)
  br label %14, !dbg !2689

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !2690
    #dbg_value(ptr addrspace(271) %10, !2678, !DIExpression(), !2681)
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !2691
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !2693
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !2693
    #dbg_value(float %21, !2680, !DIExpression(), !2681)
  br label %14

14:                                               ; preds = %9, %6
  %15 = phi float [ %13, %9 ], [ %8, %6 ]
  %16 = phi float [ %11, %9 ], [ %8, %6 ]
  %17 = tail call i32 @Port_Rand() #12, !dbg !2694
  %18 = sitofp i32 %17 to float, !dbg !2694
  %19 = fdiv float %18, 0x41DFFFFFE0000000, !dbg !2694
  %20 = fmul float %15, %19, !dbg !2694
  %21 = fadd float %16, %20, !dbg !2694
    #dbg_value(float %21, !2680, !DIExpression(), !2681)
  %22 = and i32 %0, 32, !dbg !2695
  %23 = icmp eq i32 %22, 0, !dbg !2697
  br i1 %23, label %28, label %24, !dbg !2698

24:                                               ; preds = %14
  %25 = fmul float %1, 0x3FC3333320000000, !dbg !2699
  %26 = fsub float 1.000000e+00, %25, !dbg !2701
  %27 = fmul float %26, %21, !dbg !2702
    #dbg_value(float %27, !2680, !DIExpression(), !2681)
  br label %33, !dbg !2703

28:                                               ; preds = %14
  %29 = and i32 %0, 128, !dbg !2704
  %30 = icmp eq i32 %29, 0, !dbg !2706
  %31 = fmul float %21, 0x3FEB333320000000
  %32 = select i1 %30, float %21, float %31, !dbg !2707
  br label %33, !dbg !2707

33:                                               ; preds = %28, %24
  %34 = phi float [ %27, %24 ], [ %32, %28 ], !dbg !2681
    #dbg_value(float %34, !2680, !DIExpression(), !2681)
  ret float %34, !dbg !2708
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftAura_GetFlameSpeed(i32 noundef %0, i32 noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !2709 {
    #dbg_value(i32 %0, !2713, !DIExpression(), !2719)
    #dbg_value(i32 %1, !2714, !DIExpression(), !2719)
    #dbg_value(float %2, !2715, !DIExpression(), !2719)
    #dbg_value(float %3, !2716, !DIExpression(), !2719)
  %5 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2720
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52, !dbg !2721
    #dbg_value(ptr addrspace(271) %6, !2717, !DIExpression(), !2719)
  %7 = tail call float @BtlCharApi_GetSpeed(i32 noundef %1) #12, !dbg !2722
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 60, !dbg !2723
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !2723
  %10 = fmul float %7, %9, !dbg !2724
  %11 = load float, ptr addrspace(271) %6, align 4, !dbg !2725
  %12 = fadd float %10, %11, !dbg !2726
  %13 = fmul float %2, %12, !dbg !2727
    #dbg_value(float %13, !2718, !DIExpression(), !2719)
  %14 = and i32 %0, 2048
  %15 = icmp eq i32 %14, 0
  %16 = and i32 %0, 2304, !dbg !2728
  %17 = icmp eq i32 %16, 2304, !dbg !2728
  br i1 %17, label %18, label %22, !dbg !2728

18:                                               ; preds = %4
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !2730
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !2730
  %21 = fadd float %13, %20, !dbg !2734
    #dbg_value(float %21, !2718, !DIExpression(), !2719)
  br label %22, !dbg !2735

22:                                               ; preds = %18, %4
  %23 = phi float [ %21, %18 ], [ %13, %4 ], !dbg !2719
    #dbg_value(float %23, !2718, !DIExpression(), !2719)
  %24 = and i32 %0, 128, !dbg !2736
  %25 = icmp eq i32 %24, 0, !dbg !2738
  br i1 %25, label %30, label %26, !dbg !2739

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 68, !dbg !2740
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !2740
  %29 = fadd float %23, %28, !dbg !2742
    #dbg_value(float %29, !2718, !DIExpression(), !2719)
  br label %38, !dbg !2743

30:                                               ; preds = %22
  %31 = and i32 %0, 32, !dbg !2744
  %32 = icmp eq i32 %31, 0, !dbg !2746
  br i1 %32, label %38, label %33, !dbg !2747

33:                                               ; preds = %30
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !2748
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !2748
  %36 = fmul float %3, %35, !dbg !2750
  %37 = fadd float %23, %36, !dbg !2751
    #dbg_value(float %37, !2718, !DIExpression(), !2719)
  br label %38, !dbg !2752

38:                                               ; preds = %30, %33, %26
  %39 = phi float [ %29, %26 ], [ %37, %33 ], [ %23, %30 ], !dbg !2719
    #dbg_value(float %39, !2718, !DIExpression(), !2719)
  br i1 %15, label %40, label %48, !dbg !2753

40:                                               ; preds = %38
  %41 = and i32 %0, 1024, !dbg !2755
  %42 = icmp eq i32 %41, 0, !dbg !2758
  %43 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2759
  br i1 %42, label %46, label %44, !dbg !2760

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 84, !dbg !2761
    #dbg_value(ptr addrspace(271) %45, !2717, !DIExpression(), !2719)
  br label %51, !dbg !2763

46:                                               ; preds = %40
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 76, !dbg !2764
    #dbg_value(ptr addrspace(271) %47, !2717, !DIExpression(), !2719)
  br label %51

48:                                               ; preds = %38
  %49 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2766
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 92, !dbg !2766
    #dbg_value(ptr addrspace(271) %50, !2717, !DIExpression(), !2719)
  br label %51

51:                                               ; preds = %44, %46, %48
  %52 = phi ptr addrspace(271) [ %50, %48 ], [ %45, %44 ], [ %47, %46 ], !dbg !2768
    #dbg_value(ptr addrspace(271) %52, !2717, !DIExpression(), !2719)
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !2769
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 4, !dbg !2770
  %55 = load float, ptr addrspace(271) %54, align 4, !dbg !2770
  %56 = tail call i32 @Port_Rand() #12, !dbg !2771
  %57 = sitofp i32 %56 to float, !dbg !2772
  %58 = fdiv float %57, 0x41DFFFFFE0000000, !dbg !2773
  %59 = fmul float %55, %58, !dbg !2774
  %60 = fadd float %53, %59, !dbg !2775
  %61 = fmul float %39, %60, !dbg !2776
  ret float %61, !dbg !2777
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftAura_GetFlameAlpha(ptr noundef readnone captures(none) %0, i32 noundef %1, float noundef %2) local_unnamed_addr #9 !dbg !2778 {
    #dbg_value(ptr %0, !2782, !DIExpression(), !2787)
    #dbg_value(i32 %1, !2783, !DIExpression(), !2787)
    #dbg_value(float %2, !2784, !DIExpression(), !2787)
  %4 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2788
    #dbg_value(ptr addrspace(271) %4, !2785, !DIExpression(DW_OP_plus_uconst, 356, DW_OP_stack_value), !2787)
    #dbg_value(ptr addrspace(271) %4, !2786, !DIExpression(DW_OP_plus_uconst, 364, DW_OP_stack_value), !2787)
  %5 = and i32 %1, 2048, !dbg !2789
  %6 = icmp eq i32 %5, 0, !dbg !2791
  %7 = select i1 %6, i32 356, i32 360, !dbg !2792
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %7, !dbg !2792
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !2793
    #dbg_value(float poison, !2784, !DIExpression(), !2787)
  %10 = and i32 %1, 128, !dbg !2794
  %11 = icmp eq i32 %10, 0, !dbg !2796
  %12 = and i32 %1, 32, !dbg !2797
  %13 = icmp eq i32 %12, 0, !dbg !2797
  %14 = select i1 %6, i32 364, i32 368, !dbg !2797
  %15 = select i1 %13, i32 %14, i32 376, !dbg !2797
  %16 = select i1 %11, i32 %15, i32 372, !dbg !2797
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %16, !dbg !2798
  %18 = fmul float %2, %9, !dbg !2793
    #dbg_value(float %18, !2784, !DIExpression(), !2787)
  %19 = load float, ptr addrspace(271) %17, align 4, !dbg !2798
  %20 = fmul float %18, %19, !dbg !2798
    #dbg_value(float %20, !2784, !DIExpression(), !2787)
  ret float %20, !dbg !2799
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftAura_GetFlameStretch(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2800 {
    #dbg_value(ptr %0, !2804, !DIExpression(), !2813)
    #dbg_value(i32 %1, !2805, !DIExpression(), !2813)
    #dbg_value(i32 %2, !2806, !DIExpression(), !2813)
  %4 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2814
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 132, !dbg !2815
    #dbg_value(ptr addrspace(271) %5, !2807, !DIExpression(), !2813)
    #dbg_value(ptr addrspace(271) %4, !2808, !DIExpression(DW_OP_plus_uconst, 156, DW_OP_stack_value), !2813)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 188, !dbg !2816
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 5, !dbg !2817
  %8 = load i8, ptr %7, align 1, !dbg !2817
  %9 = zext i8 %8 to i32, !dbg !2818
  %10 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %6, i32 %9, !dbg !2818
    #dbg_value(ptr addrspace(271) %10, !2809, !DIExpression(), !2813)
    #dbg_value(!DIArgList(ptr addrspace(271) %4, i32 %2), !2810, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 100, DW_OP_LLVM_arg, 1, DW_OP_constu, 4, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2813)
    #dbg_value(float poison, !2811, !DIExpression(), !2813)
  %11 = load i32, ptr %0, align 4, !dbg !2819
  %12 = and i32 %11, 4096, !dbg !2821
  %13 = icmp eq i32 %12, 0, !dbg !2822
  br i1 %13, label %14, label %65, !dbg !2823

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 100, !dbg !2824
    #dbg_value(!DIArgList(ptr addrspace(271) %15, i32 %2), !2810, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 4, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !2813)
  %16 = getelementptr inbounds float, ptr addrspace(271) %15, i32 %2, !dbg !2825
    #dbg_value(ptr addrspace(271) %16, !2810, !DIExpression(), !2813)
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !2826
    #dbg_value(float %17, !2811, !DIExpression(), !2813)
  %18 = and i32 %11, 256, !dbg !2827
  %19 = icmp eq i32 %18, 0, !dbg !2829
  %20 = and i32 %11, 2048, !dbg !2830
  %21 = icmp eq i32 %20, 0, !dbg !2830
  %22 = select i1 %21, i32 156, i32 160, !dbg !2831
  %23 = select i1 %21, i32 164, i32 168, !dbg !2831
  %24 = select i1 %19, i32 %22, i32 %23, !dbg !2831
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %24, !dbg !2830
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !2830
  %27 = fmul float %17, %26, !dbg !2830
    #dbg_value(float %27, !2811, !DIExpression(), !2813)
  %28 = and i32 %11, 128, !dbg !2832
  %29 = icmp eq i32 %28, 0, !dbg !2834
  br i1 %29, label %33, label %30, !dbg !2835

30:                                               ; preds = %14
  %31 = load float, ptr addrspace(271) %5, align 4, !dbg !2836
  %32 = fmul float %27, %31, !dbg !2838
    #dbg_value(float %32, !2811, !DIExpression(), !2813)
  br label %47, !dbg !2839

33:                                               ; preds = %14
  %34 = and i32 %11, 32, !dbg !2840
  %35 = icmp eq i32 %34, 0, !dbg !2842
  br i1 %35, label %40, label %36, !dbg !2843

36:                                               ; preds = %33
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 136, !dbg !2844
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !2844
  %39 = fmul float %27, %38, !dbg !2846
    #dbg_value(float %39, !2811, !DIExpression(), !2813)
  br label %47, !dbg !2847

40:                                               ; preds = %33
  %41 = and i32 %11, 64, !dbg !2848
  %42 = icmp eq i32 %41, 0, !dbg !2850
  br i1 %42, label %47, label %43, !dbg !2851

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 140, !dbg !2852
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !2852
  %46 = fmul float %27, %45, !dbg !2854
    #dbg_value(float %46, !2811, !DIExpression(), !2813)
  br label %47, !dbg !2855

47:                                               ; preds = %36, %43, %40, %30
  %48 = phi float [ %32, %30 ], [ %39, %36 ], [ %46, %43 ], [ %27, %40 ], !dbg !2813
    #dbg_value(float %48, !2811, !DIExpression(), !2813)
  %49 = load float, ptr addrspace(271) %10, align 4, !dbg !2856
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2857
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !2857
  %52 = tail call i32 @Port_Rand() #12, !dbg !2858
  %53 = sitofp i32 %52 to float, !dbg !2859
  %54 = fdiv float %53, 0x41DFFFFFE0000000, !dbg !2860
  %55 = fmul float %51, %54, !dbg !2861
  %56 = fadd float %49, %55, !dbg !2862
    #dbg_value(float %56, !2812, !DIExpression(), !2813)
  %57 = tail call float @BtlCharApi_GetSpeed(i32 noundef %1) #12, !dbg !2863
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !2864
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !2864
  %60 = fmul float %57, %59, !dbg !2865
  %61 = fadd float %60, %56, !dbg !2866
    #dbg_value(float %61, !2812, !DIExpression(), !2813)
  %62 = fcmp ogt float %61, 1.000000e+00, !dbg !2867
  %63 = select i1 %62, float 1.000000e+00, float %61, !dbg !2869
    #dbg_value(float %63, !2812, !DIExpression(), !2813)
  %64 = fmul float %48, %63, !dbg !2870
  br label %65, !dbg !2871

65:                                               ; preds = %3, %47
  %66 = phi float [ %64, %47 ], [ 0.000000e+00, %3 ], !dbg !2813
  ret float %66, !dbg !2872
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @EftAura_GetFlameSize(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #9 !dbg !2873 {
    #dbg_value(ptr %0, !2875, !DIExpression(), !2879)
    #dbg_value(i32 %1, !2876, !DIExpression(), !2879)
    #dbg_value(i32 %2, !2877, !DIExpression(), !2879)
  %4 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2880
    #dbg_value(float poison, !2878, !DIExpression(), !2879)
  %5 = load i32, ptr %0, align 4, !dbg !2881
  %6 = and i32 %5, 4096, !dbg !2883
  %7 = icmp eq i32 %6, 0, !dbg !2884
  br i1 %7, label %8, label %31, !dbg !2885

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 116, !dbg !2886
  %10 = getelementptr inbounds float, ptr addrspace(271) %9, i32 %2, !dbg !2880
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !2887
    #dbg_value(float %11, !2878, !DIExpression(), !2879)
  %12 = and i32 %5, 256, !dbg !2888
  %13 = icmp eq i32 %12, 0, !dbg !2890
  %14 = select i1 %13, i32 172, i32 180, !dbg !2891
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %14, !dbg !2891
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !2892
  %17 = fmul float %11, %16, !dbg !2892
    #dbg_value(float %17, !2878, !DIExpression(), !2879)
  %18 = and i32 %5, 128, !dbg !2893
  %19 = icmp eq i32 %18, 0, !dbg !2895
  br i1 %19, label %20, label %26, !dbg !2896

20:                                               ; preds = %8
  %21 = and i32 %5, 32, !dbg !2897
  %22 = icmp eq i32 %21, 0, !dbg !2899
  br i1 %22, label %23, label %26, !dbg !2900

23:                                               ; preds = %20
  %24 = and i32 %5, 64, !dbg !2901
  %25 = icmp eq i32 %24, 0, !dbg !2903
  br i1 %25, label %31, label %26, !dbg !2904

26:                                               ; preds = %23, %20, %8
  %27 = phi i32 [ 144, %8 ], [ 148, %20 ], [ 152, %23 ]
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %27, !dbg !2905
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !2905
  %30 = fmul float %17, %29, !dbg !2905
  br label %31, !dbg !2906

31:                                               ; preds = %26, %23, %3
  %32 = phi float [ 0.000000e+00, %3 ], [ %17, %23 ], [ %30, %26 ], !dbg !2879
  ret float %32, !dbg !2906
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @EftAura_GetFlameEnd(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2907 {
    #dbg_value(ptr %0, !2911, !DIExpression(), !2915)
    #dbg_value(i32 %1, !2912, !DIExpression(), !2915)
  %3 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !2916
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !2917
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 5, !dbg !2918
  %6 = load i8, ptr %5, align 1, !dbg !2918
  %7 = zext i8 %6 to i32, !dbg !2916
  %8 = getelementptr inbounds nuw [3 x float], ptr addrspace(271) %4, i32 %7, !dbg !2916
    #dbg_value(ptr addrspace(271) %8, !2913, !DIExpression(), !2915)
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !2919
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2920
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !2920
  %12 = tail call i32 @Port_Rand() #12, !dbg !2921
  %13 = sitofp i32 %12 to float, !dbg !2922
  %14 = fdiv float %13, 0x41DFFFFFE0000000, !dbg !2923
  %15 = fmul float %11, %14, !dbg !2924
  %16 = fadd float %9, %15, !dbg !2925
    #dbg_value(float %16, !2914, !DIExpression(), !2915)
  %17 = tail call float @BtlCharApi_GetSpeed(i32 noundef %1) #12, !dbg !2926
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !2927
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2927
  %20 = fmul float %17, %19, !dbg !2928
  %21 = fsub float %16, %20, !dbg !2929
    #dbg_value(float %21, !2914, !DIExpression(), !2915)
  %22 = load i32, ptr %0, align 4, !dbg !2930
  %23 = and i32 %22, 2048, !dbg !2932
  %24 = icmp eq i32 %23, 0, !dbg !2933
  br i1 %24, label %25, label %28, !dbg !2934

25:                                               ; preds = %2
  %26 = fcmp olt float %21, 0x3FE4CCCCC0000000, !dbg !2935
  br i1 %26, label %27, label %31, !dbg !2938

27:                                               ; preds = %25
    #dbg_value(float 0x3FE4CCCCC0000000, !2914, !DIExpression(), !2915)
  br label %31, !dbg !2939

28:                                               ; preds = %2
  %29 = fcmp olt float %21, 0x3FECCCCCC0000000, !dbg !2941
  br i1 %29, label %30, label %31, !dbg !2944

30:                                               ; preds = %28
    #dbg_value(float 0x3FECCCCCC0000000, !2914, !DIExpression(), !2915)
  br label %31, !dbg !2945

31:                                               ; preds = %28, %30, %25, %27
  %32 = phi float [ 0x3FECCCCCC0000000, %30 ], [ %21, %28 ], [ 0x3FE4CCCCC0000000, %27 ], [ %21, %25 ], !dbg !2915
    #dbg_value(float %32, !2914, !DIExpression(), !2915)
  ret float %32, !dbg !2947
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAura_SpawnFlame(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3, ptr noundef %4, float noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #0 !dbg !2948 {
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !2991
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !2992
    #dbg_assign(i1 poison, !2960, !DIExpression(), !2992, ptr %10, !DIExpression(), !2993)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !2994
    #dbg_assign(i1 poison, !2961, !DIExpression(), !2994, ptr %11, !DIExpression(), !2993)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !2995
    #dbg_assign(i1 poison, !2962, !DIExpression(), !2995, ptr %12, !DIExpression(), !2993)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !2996
    #dbg_assign(i1 poison, !2963, !DIExpression(), !2996, ptr %13, !DIExpression(), !2993)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !2997
    #dbg_assign(i1 poison, !2964, !DIExpression(), !2997, ptr %14, !DIExpression(), !2993)
    #dbg_value(ptr %0, !2952, !DIExpression(), !2993)
    #dbg_value(i32 %1, !2953, !DIExpression(), !2993)
    #dbg_value(i32 %2, !2954, !DIExpression(), !2993)
    #dbg_value(ptr %3, !2955, !DIExpression(), !2993)
    #dbg_value(ptr %4, !2956, !DIExpression(), !2993)
    #dbg_value(float %5, !2957, !DIExpression(), !2993)
    #dbg_value(i32 %6, !2958, !DIExpression(), !2993)
    #dbg_value(i32 %7, !2959, !DIExpression(), !2993)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !2998
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !2999
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !3000
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !3001
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #11, !dbg !3002
  %15 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3003
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !3005
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !3005
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !3006
  br i1 %18, label %22, label %19, !dbg !3007

19:                                               ; preds = %8
    #dbg_value(ptr addrspace(271) %17, !2602, !DIExpression(), !3008)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 192, !dbg !3009
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !3010
  store ptr addrspace(271) %21, ptr addrspace(271) %16, align 4, !dbg !3011
  br label %33, !dbg !3012

22:                                               ; preds = %8
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 36, !dbg !3013
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !3013
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !3014
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3014
  %27 = icmp slt i32 %24, %26, !dbg !3015
  br i1 %27, label %28, label %42, !dbg !3016

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !3017
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !3017
  %31 = add nsw i32 %24, 1, !dbg !3018
  store i32 %31, ptr addrspace(271) %23, align 4, !dbg !3019
  %32 = getelementptr inbounds %struct.EftAuraFlame, ptr addrspace(271) %30, i32 %24, !dbg !3020
    #dbg_value(ptr addrspace(271) %32, !2602, !DIExpression(), !3008)
  br label %33

33:                                               ; preds = %28, %19
  %34 = phi ptr addrspace(271) [ %17, %19 ], [ %32, %28 ], !dbg !3021
    #dbg_value(ptr addrspace(271) %34, !2602, !DIExpression(), !3008)
  %35 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3022
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 20, !dbg !3023
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !3024
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 192, !dbg !3025
  store ptr addrspace(271) %37, ptr addrspace(271) %38, align 4, !dbg !3026
  %39 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3027
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 20, !dbg !3028
  store ptr addrspace(271) %34, ptr addrspace(271) %40, align 4, !dbg !3029
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !3030
  %41 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3031
  br label %42, !dbg !3032

42:                                               ; preds = %22, %33
  %43 = phi ptr [ %41, %33 ], [ null, %22 ], !dbg !3008
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !3033
    #dbg_value(ptr addrspace(271) %44, !2965, !DIExpression(), !2993)
  %45 = tail call i32 @Port_Rand() #12, !dbg !3034
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3035
  %47 = load i32, ptr %46, align 4, !dbg !3035
  %48 = srem i32 %45, %47, !dbg !3036
    #dbg_value(i32 %48, !2966, !DIExpression(), !2993)
  call void @Vec4_Set(ptr noundef nonnull %11, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3037
  call void @Vec4_Set(ptr noundef nonnull %12, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3038
  call void @Vec4_Set(ptr noundef nonnull %13, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3039
  %49 = icmp eq ptr addrspace(271) %44, null, !dbg !3040
  br i1 %49, label %336, label %50, !dbg !3042

50:                                               ; preds = %42
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !3043
  %52 = load float, ptr %51, align 4, !dbg !3044
    #dbg_value(float %52, !2967, !DIExpression(), !2993)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !3045
  %54 = load float, ptr %53, align 4, !dbg !3046
    #dbg_value(float %54, !2968, !DIExpression(), !2993)
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !3047
  %56 = load float, ptr %55, align 4, !dbg !3048
    #dbg_value(float %56, !2969, !DIExpression(), !2993)
  %57 = trunc i32 %1 to i8, !dbg !3049
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 7, !dbg !3050
  store i8 %57, ptr addrspace(271) %58, align 1, !dbg !3051
  %59 = trunc i32 %2 to i8, !dbg !3052
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 9, !dbg !3053
  store i8 %59, ptr addrspace(271) %60, align 1, !dbg !3054
  %61 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !3055
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 1040, !dbg !3056
  %63 = getelementptr inbounds %struct.EftAuraCfgFlame, ptr addrspace(271) %62, i32 %2, !dbg !3055
  %64 = load i8, ptr addrspace(271) %63, align 4, !dbg !3057
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !3058
  store i8 %64, ptr addrspace(271) %65, align 4, !dbg !3059
    #dbg_value(ptr %0, !2642, !DIExpression(), !3060)
    #dbg_value(i32 %1, !2643, !DIExpression(), !3060)
    #dbg_value(i32 %7, !2644, !DIExpression(), !3060)
    #dbg_value(i32 %6, !2645, !DIExpression(), !3060)
    #dbg_value(i32 2048, !2646, !DIExpression(), !3060)
  %66 = icmp eq i32 %7, 0, !dbg !3062
  %67 = icmp eq i32 %6, 0, !dbg !3063
  %68 = select i1 %67, i32 0, i32 1024, !dbg !3063
  %69 = select i1 %66, i32 %68, i32 2048, !dbg !3063
    #dbg_value(i32 %69, !2646, !DIExpression(), !3060)
  %70 = load i32, ptr %0, align 4, !dbg !3064
  %71 = shl i32 %70, 1, !dbg !3065
  %72 = and i32 %71, 256, !dbg !3065
  %73 = or disjoint i32 %72, %69, !dbg !3065
    #dbg_value(i32 %73, !2646, !DIExpression(), !3060)
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3066
  %75 = load i32, ptr %74, align 4, !dbg !3066
  %76 = add nsw i32 %75, -9, !dbg !3067
  %77 = icmp ult i32 %76, 2, !dbg !3068
  %78 = or disjoint i32 %73, 512, !dbg !3069
  %79 = select i1 %77, i32 %78, i32 %73, !dbg !3069
    #dbg_value(i32 %79, !2646, !DIExpression(), !3060)
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !3070
  %81 = load i32, ptr %80, align 4, !dbg !3070
  switch i32 %81, label %86 [
    i32 1, label %82
    i32 2, label %84
  ], !dbg !3071

82:                                               ; preds = %50
  %83 = or disjoint i32 %79, 32, !dbg !3072
    #dbg_value(i32 %83, !2646, !DIExpression(), !3060)
  br label %86, !dbg !3073

84:                                               ; preds = %50
  %85 = or disjoint i32 %79, 64, !dbg !3074
    #dbg_value(i32 %85, !2646, !DIExpression(), !3060)
  br label %86, !dbg !3075

86:                                               ; preds = %50, %82, %84
  %87 = phi i32 [ %83, %82 ], [ %85, %84 ], [ %79, %50 ], !dbg !3060
    #dbg_value(i32 %87, !2646, !DIExpression(), !3060)
  %88 = shl i32 %70, 7, !dbg !3076
  %89 = and i32 %88, 4096, !dbg !3076
  %90 = or i32 %87, %89, !dbg !3076
    #dbg_value(i32 %90, !2646, !DIExpression(), !3060)
  store i32 %90, ptr addrspace(271) %44, align 4, !dbg !3077
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !3078
  br i1 %66, label %92, label %99, !dbg !3080

92:                                               ; preds = %86
  store i8 0, ptr addrspace(271) %91, align 4, !dbg !3081
  %93 = load i32, ptr addrspace(271) %44, align 4, !dbg !3083
  %94 = and i32 %93, 1024, !dbg !3085
  %95 = icmp eq i32 %94, 0, !dbg !3086
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 5, !dbg !3087
  br i1 %95, label %98, label %97, !dbg !3088

97:                                               ; preds = %92
  store i8 1, ptr addrspace(271) %96, align 1, !dbg !3089
  br label %101, !dbg !3091

98:                                               ; preds = %92
  store i8 0, ptr addrspace(271) %96, align 1, !dbg !3092
  br label %101

99:                                               ; preds = %86
  store i8 1, ptr addrspace(271) %91, align 4, !dbg !3094
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 5, !dbg !3096
  store i8 2, ptr addrspace(271) %100, align 1, !dbg !3097
  br label %101

101:                                              ; preds = %97, %98, %99
  %102 = load i32, ptr addrspace(271) %44, align 4, !dbg !3098
  %103 = call float @EftAura_GetFlameLife(i32 noundef %102, float noundef %56) #13, !dbg !3099
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !3100
  store float %103, ptr addrspace(271) %104, align 4, !dbg !3101
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 20, !dbg !3102
  store float %103, ptr addrspace(271) %105, align 4, !dbg !3103
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !3104
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !3105
  call void @Vec4_Copy(ptr noundef %107, ptr noundef %4) #12, !dbg !3106
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 52, !dbg !3107
  store float %5, ptr addrspace(271) %108, align 4, !dbg !3108
  %109 = load i32, ptr addrspace(271) %44, align 4, !dbg !3109
  %110 = call float @EftAura_GetFlameSpeed(i32 noundef %109, i32 noundef %1, float noundef %54, float noundef %56) #13, !dbg !3110
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 48, !dbg !3111
  store float %110, ptr addrspace(271) %111, align 4, !dbg !3112
  %112 = fmul float %52, %56, !dbg !3113
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 56, !dbg !3114
  store float %112, ptr addrspace(271) %113, align 4, !dbg !3115
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !3116
  %115 = load float, ptr %114, align 4, !dbg !3116
  %116 = fmul float %54, %115, !dbg !3117
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !3118
  store float %116, ptr addrspace(271) %117, align 4, !dbg !3119
    #dbg_value(ptr %43, !2875, !DIExpression(), !3120)
    #dbg_value(i32 %1, !2876, !DIExpression(), !3120)
    #dbg_value(i32 0, !2877, !DIExpression(), !3120)
  %118 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3122
    #dbg_value(float poison, !2878, !DIExpression(), !3120)
  %119 = load i32, ptr %43, align 4, !dbg !3123
  %120 = and i32 %119, 4096, !dbg !3124
  %121 = icmp eq i32 %120, 0, !dbg !3125
  br i1 %121, label %122, label %144, !dbg !3126

122:                                              ; preds = %101
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 116, !dbg !3127
  %124 = load float, ptr addrspace(271) %123, align 4, !dbg !3128
    #dbg_value(float %124, !2878, !DIExpression(), !3120)
  %125 = and i32 %119, 256, !dbg !3129
  %126 = icmp eq i32 %125, 0, !dbg !3130
  %127 = select i1 %126, i32 172, i32 180, !dbg !3131
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 %127, !dbg !3131
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !3132
  %130 = fmul float %124, %129, !dbg !3132
    #dbg_value(float %130, !2878, !DIExpression(), !3120)
  %131 = and i32 %119, 128, !dbg !3133
  %132 = icmp eq i32 %131, 0, !dbg !3134
  br i1 %132, label %133, label %139, !dbg !3135

133:                                              ; preds = %122
  %134 = and i32 %119, 32, !dbg !3136
  %135 = icmp eq i32 %134, 0, !dbg !3137
  br i1 %135, label %136, label %139, !dbg !3138

136:                                              ; preds = %133
  %137 = and i32 %119, 64, !dbg !3139
  %138 = icmp eq i32 %137, 0, !dbg !3140
  br i1 %138, label %144, label %139, !dbg !3141

139:                                              ; preds = %136, %133, %122
  %140 = phi i32 [ 144, %122 ], [ 148, %133 ], [ 152, %136 ]
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 %140, !dbg !3142
  %142 = load float, ptr addrspace(271) %141, align 4, !dbg !3142
  %143 = fmul float %130, %142, !dbg !3142
  br label %144, !dbg !3143

144:                                              ; preds = %101, %136, %139
  %145 = phi float [ 0.000000e+00, %101 ], [ %130, %136 ], [ %143, %139 ], !dbg !3120
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 28, !dbg !3144
  store float %145, ptr addrspace(271) %146, align 4, !dbg !3145
  %147 = call float @EftAura_GetFlameStretch(ptr noundef nonnull %43, i32 noundef %1, i32 noundef 0) #13, !dbg !3146
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !3147
  store float %147, ptr addrspace(271) %148, align 4, !dbg !3148
  %149 = load float, ptr addrspace(271) %105, align 4, !dbg !3149
  %150 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3150
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 4, !dbg !3151
  %152 = load float, ptr addrspace(271) %151, align 4, !dbg !3151
  %153 = fmul float %149, %152, !dbg !3152
    #dbg_value(float %153, !2970, !DIExpression(), !2993)
    #dbg_value(ptr %43, !2875, !DIExpression(), !3153)
    #dbg_value(i32 %1, !2876, !DIExpression(), !3153)
    #dbg_value(i32 1, !2877, !DIExpression(), !3153)
    #dbg_value(float poison, !2878, !DIExpression(), !3153)
  %154 = load i32, ptr %43, align 4, !dbg !3155
  %155 = and i32 %154, 4096, !dbg !3156
  %156 = icmp eq i32 %155, 0, !dbg !3157
  br i1 %156, label %157, label %179, !dbg !3158

157:                                              ; preds = %144
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 120, !dbg !3159
  %159 = load float, ptr addrspace(271) %158, align 4, !dbg !3160
    #dbg_value(float %159, !2878, !DIExpression(), !3153)
  %160 = and i32 %154, 256, !dbg !3161
  %161 = icmp eq i32 %160, 0, !dbg !3162
  %162 = select i1 %161, i32 172, i32 180, !dbg !3163
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 %162, !dbg !3163
  %164 = load float, ptr addrspace(271) %163, align 4, !dbg !3164
  %165 = fmul float %159, %164, !dbg !3164
    #dbg_value(float %165, !2878, !DIExpression(), !3153)
  %166 = and i32 %154, 128, !dbg !3165
  %167 = icmp eq i32 %166, 0, !dbg !3166
  br i1 %167, label %168, label %174, !dbg !3167

168:                                              ; preds = %157
  %169 = and i32 %154, 32, !dbg !3168
  %170 = icmp eq i32 %169, 0, !dbg !3169
  br i1 %170, label %171, label %174, !dbg !3170

171:                                              ; preds = %168
  %172 = and i32 %154, 64, !dbg !3171
  %173 = icmp eq i32 %172, 0, !dbg !3172
  br i1 %173, label %179, label %174, !dbg !3173

174:                                              ; preds = %171, %168, %157
  %175 = phi i32 [ 144, %157 ], [ 148, %168 ], [ 152, %171 ]
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 %175, !dbg !3174
  %177 = load float, ptr addrspace(271) %176, align 4, !dbg !3174
  %178 = fmul float %165, %177, !dbg !3174
  br label %179, !dbg !3175

179:                                              ; preds = %144, %171, %174
  %180 = phi float [ 0.000000e+00, %144 ], [ %165, %171 ], [ %178, %174 ], !dbg !3153
  %181 = load float, ptr addrspace(271) %146, align 4, !dbg !3176
  %182 = fsub float %180, %181, !dbg !3177
  %183 = fdiv float %182, %153, !dbg !3178
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 36, !dbg !3179
  store float %183, ptr addrspace(271) %184, align 4, !dbg !3180
  %185 = call float @EftAura_GetFlameStretch(ptr noundef nonnull %43, i32 noundef %1, i32 noundef 1) #13, !dbg !3181
  %186 = load float, ptr addrspace(271) %148, align 4, !dbg !3182
  %187 = fsub float %185, %186, !dbg !3183
  %188 = fdiv float %187, %153, !dbg !3184
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 40, !dbg !3185
  store float %188, ptr addrspace(271) %189, align 4, !dbg !3186
  %190 = call float @EftAura_GetFlameEnd(ptr noundef nonnull %43, i32 noundef %1) #13, !dbg !3187
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 44, !dbg !3188
  store float %190, ptr addrspace(271) %191, align 4, !dbg !3189
    #dbg_assign(i1 poison, !1399, !DIExpression(), !2991, ptr %9, !DIExpression(), !3190)
    #dbg_value(ptr %10, !1397, !DIExpression(), !3190)
    #dbg_value(i32 %1, !1398, !DIExpression(), !3190)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !3192
  call void @BtlCharApi_GetVelocity(i32 noundef %1, ptr noundef nonnull %9) #12, !dbg !3193
  %192 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3194
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 380, !dbg !3195
  %194 = load float, ptr addrspace(271) %193, align 4, !dbg !3195
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef %194) #12, !dbg !3196
    #dbg_value(float 1.000000e+00, !1400, !DIExpression(), !3197)
  %195 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !3198
  %196 = load float, ptr %195, align 4, !dbg !3198
  %197 = fneg float %196, !dbg !3199
    #dbg_value(float %197, !1402, !DIExpression(), !3197)
  %198 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3200
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 12, !dbg !3201
  %200 = load float, ptr addrspace(271) %199, align 4, !dbg !3201
  %201 = call i32 @Port_Rand() #12, !dbg !3202
  %202 = sitofp i32 %201 to float, !dbg !3203
  %203 = fdiv float %202, 0x41DFFFFFE0000000, !dbg !3204
  %204 = fmul float %200, %203, !dbg !3205
    #dbg_value(float %204, !1403, !DIExpression(), !3197)
  %205 = load float, ptr %9, align 4, !dbg !3206
  %206 = fneg float %205, !dbg !3207
    #dbg_value(float %206, !1404, !DIExpression(), !3197)
    #dbg_value(ptr %10, !1405, !DIExpression(), !3197)
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef %206, float noundef %204, float noundef %197, float noundef 1.000000e+00) #12, !dbg !3208
  call void @Vec3_Normalize(ptr noundef nonnull %10, ptr noundef nonnull %10) #12, !dbg !3209
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !3210
  call void @EftAura_GetFlameDragDir(ptr noundef nonnull %0, ptr noundef %3, ptr noundef nonnull %12, i32 poison, i32 noundef %2) #13, !dbg !3211
  %207 = load i32, ptr addrspace(271) %44, align 4, !dbg !3212
  %208 = and i32 %207, 256, !dbg !3214
  %209 = icmp eq i32 %208, 0, !dbg !3215
  br i1 %209, label %218, label %210, !dbg !3216

210:                                              ; preds = %179
  %211 = call i32 @Port_Rand() #12, !dbg !3217
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3219
  %213 = load i32, ptr %212, align 4, !dbg !3219
  %214 = srem i32 %211, %213, !dbg !3220
  %215 = trunc i32 %214 to i8, !dbg !3221
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 6, !dbg !3222
  store i8 %215, ptr addrspace(271) %216, align 2, !dbg !3223
  %217 = load i32, ptr addrspace(271) %44, align 4, !dbg !3224
  br label %218, !dbg !3225

218:                                              ; preds = %210, %179
  %219 = phi i32 [ %217, %210 ], [ %207, %179 ], !dbg !3224
  %220 = and i32 %219, 2048, !dbg !3226
  %221 = icmp eq i32 %220, 0, !dbg !3227
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 11, !dbg !3228
  br i1 %221, label %223, label %239, !dbg !3229

223:                                              ; preds = %218
  store i8 0, ptr addrspace(271) %222, align 1, !dbg !3230
  %224 = call i32 @Port_Rand() #12, !dbg !3231
  %225 = sitofp i32 %224 to float, !dbg !3232
  %226 = fdiv float %225, 0x41DFFFFFE0000000, !dbg !3233
  %227 = fmul float %226, 0x3FC9999980000000, !dbg !3234
  %228 = fadd float %227, 1.000000e+00, !dbg !3235
    #dbg_value(float %228, !2985, !DIExpression(), !3236)
  %229 = getelementptr inbounds nuw i8, ptr %0, i64 1008, !dbg !3237
    #dbg_value(ptr %229, !2989, !DIExpression(), !3236)
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 96, !dbg !3238
    #dbg_value(ptr addrspace(271) %230, !2990, !DIExpression(), !3236)
  %231 = addrspacecast ptr addrspace(271) %230 to ptr, !dbg !3239
  call void @Vec3_Scale(ptr noundef %231, ptr noundef nonnull %229, float noundef %228) #12, !dbg !3240
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 108, !dbg !3241
  store float 0.000000e+00, ptr addrspace(271) %232, align 4, !dbg !3242
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 1024, !dbg !3243
  call void @Vec4_Sub(ptr noundef nonnull %14, ptr noundef nonnull %233, ptr noundef %231) #12, !dbg !3244
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 112, !dbg !3245
  %235 = addrspacecast ptr addrspace(271) %234 to ptr, !dbg !3246
  %236 = load float, ptr addrspace(271) %105, align 4, !dbg !3247
  %237 = fdiv float 1.000000e+00, %236, !dbg !3248
  call void @Vec3_Scale(ptr noundef %235, ptr noundef nonnull %14, float noundef %237) #12, !dbg !3249
  %238 = getelementptr inbounds nuw i8, ptr %0, i64 1020, !dbg !3250
    #dbg_value(ptr %0, !2782, !DIExpression(), !3251)
    #dbg_value(i32 poison, !2783, !DIExpression(), !3251)
    #dbg_value(float poison, !2784, !DIExpression(), !3251)
    #dbg_value(ptr addrspace(271) %255, !2785, !DIExpression(DW_OP_plus_uconst, 356, DW_OP_stack_value), !3251)
    #dbg_value(ptr addrspace(271) %255, !2786, !DIExpression(DW_OP_plus_uconst, 364, DW_OP_stack_value), !3251)
    #dbg_value(float poison, !2784, !DIExpression(), !3251)
    #dbg_value(float %269, !2784, !DIExpression(), !3251)
    #dbg_value(float %271, !2784, !DIExpression(), !3251)
  br label %251, !dbg !3253

239:                                              ; preds = %218
  store i8 1, ptr addrspace(271) %222, align 1, !dbg !3254
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 96, !dbg !3256
  %241 = addrspacecast ptr addrspace(271) %240 to ptr, !dbg !3257
  %242 = getelementptr inbounds nuw i8, ptr %0, i64 1040, !dbg !3258
  %243 = sext i32 %48 to i64, !dbg !3259
  %244 = getelementptr inbounds %struct.Vec4, ptr %242, i64 %243, !dbg !3259
  call void @Vec3_Scale(ptr noundef %241, ptr noundef nonnull %244, float noundef 1.000000e+00) #12, !dbg !3260
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 108, !dbg !3261
  store float 0.000000e+00, ptr addrspace(271) %245, align 4, !dbg !3262
  call void @Vec4_Sub(ptr noundef nonnull %14, ptr noundef nonnull %244, ptr noundef %241) #12, !dbg !3263
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 112, !dbg !3264
  %247 = addrspacecast ptr addrspace(271) %246 to ptr, !dbg !3265
  %248 = load float, ptr addrspace(271) %105, align 4, !dbg !3266
  %249 = fdiv float 1.000000e+00, %248, !dbg !3267
  call void @Vec3_Scale(ptr noundef %247, ptr noundef nonnull %14, float noundef %249) #12, !dbg !3268
  %250 = getelementptr inbounds nuw i8, ptr %244, i64 12, !dbg !3269
    #dbg_value(ptr %0, !2782, !DIExpression(), !3270)
    #dbg_value(i32 poison, !2783, !DIExpression(), !3270)
    #dbg_value(float poison, !2784, !DIExpression(), !3270)
    #dbg_value(ptr addrspace(271) %255, !2785, !DIExpression(DW_OP_plus_uconst, 356, DW_OP_stack_value), !3270)
    #dbg_value(ptr addrspace(271) %255, !2786, !DIExpression(DW_OP_plus_uconst, 364, DW_OP_stack_value), !3270)
    #dbg_value(float poison, !2784, !DIExpression(), !3270)
    #dbg_value(float %269, !2784, !DIExpression(), !3270)
    #dbg_value(float %271, !2784, !DIExpression(), !3270)
  br label %251

251:                                              ; preds = %239, %223
  %252 = phi ptr [ %250, %239 ], [ %238, %223 ]
  %253 = load float, ptr %252, align 4, !dbg !3228
  %254 = load i32, ptr addrspace(271) %44, align 4, !dbg !3228
  %255 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3272
  %256 = and i32 %254, 2048, !dbg !3273
  %257 = icmp eq i32 %256, 0, !dbg !3274
  %258 = select i1 %257, i32 356, i32 360, !dbg !3275
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 %258, !dbg !3276
  %260 = load float, ptr addrspace(271) %259, align 4, !dbg !3277
  %261 = and i32 %254, 128, !dbg !3278
  %262 = icmp eq i32 %261, 0, !dbg !3279
  %263 = and i32 %254, 32, !dbg !3280
  %264 = icmp eq i32 %263, 0, !dbg !3281
  %265 = select i1 %257, i32 364, i32 368, !dbg !3282
  %266 = select i1 %264, i32 %265, i32 376, !dbg !3283
  %267 = select i1 %262, i32 %266, i32 372, !dbg !3284
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 %267, !dbg !3285
  %269 = fmul float %253, %260, !dbg !3277
  %270 = load float, ptr addrspace(271) %268, align 4, !dbg !3285
  %271 = fmul float %269, %270, !dbg !3285
  %272 = fmul float %54, %271, !dbg !3228
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 44, !dbg !3228
  %274 = load float, ptr addrspace(271) %273, align 4, !dbg !3228
  %275 = fdiv float %272, %274, !dbg !3228
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 124, !dbg !3228
  store float %275, ptr addrspace(271) %276, align 4, !dbg !3228
  %277 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3286
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 260, !dbg !3287
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 5, !dbg !3288
  %280 = load i8, ptr addrspace(271) %279, align 1, !dbg !3288
  %281 = zext i8 %280 to i32, !dbg !3289
  %282 = getelementptr inbounds nuw %struct.EftAuraPrmKind, ptr addrspace(271) %278, i32 %281, !dbg !3289
    #dbg_value(ptr addrspace(271) %282, !2974, !DIExpression(), !2993)
  %283 = load float, ptr addrspace(271) %282, align 4, !dbg !3290
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 4, !dbg !3291
  %285 = load float, ptr addrspace(271) %284, align 4, !dbg !3291
  %286 = call i32 @Port_Rand() #12, !dbg !3292
  %287 = sitofp i32 %286 to float, !dbg !3293
  %288 = fdiv float %287, 0x41DFFFFFE0000000, !dbg !3294
  %289 = fmul float %285, %288, !dbg !3295
  %290 = fadd float %283, %289, !dbg !3296
    #dbg_value(float %290, !2971, !DIExpression(), !2993)
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 8, !dbg !3297
  %292 = load float, ptr addrspace(271) %291, align 4, !dbg !3298
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 12, !dbg !3299
  %294 = load float, ptr addrspace(271) %293, align 4, !dbg !3299
  %295 = call i32 @Port_Rand() #12, !dbg !3300
  %296 = sitofp i32 %295 to float, !dbg !3301
  %297 = fdiv float %296, 0x41DFFFFFE0000000, !dbg !3302
  %298 = fmul float %294, %297, !dbg !3303
  %299 = fadd float %292, %298, !dbg !3304
    #dbg_value(float %299, !2972, !DIExpression(), !2993)
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 16, !dbg !3305
  %301 = load float, ptr addrspace(271) %300, align 4, !dbg !3306
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 20, !dbg !3307
  %303 = load float, ptr addrspace(271) %302, align 4, !dbg !3307
  %304 = call i32 @Port_Rand() #12, !dbg !3308
  %305 = sitofp i32 %304 to float, !dbg !3309
  %306 = fdiv float %305, 0x41DFFFFFE0000000, !dbg !3310
  %307 = fmul float %303, %306, !dbg !3311
  %308 = fadd float %301, %307, !dbg !3312
    #dbg_value(float %308, !2973, !DIExpression(), !2993)
  %309 = load float, ptr addrspace(271) %113, align 4, !dbg !3313
  call void @EftAura_GetFlameSideDir(ptr noundef nonnull %0, ptr noundef nonnull %11, i32 noundef %1, float noundef %309, float noundef %290, float noundef %299) #13, !dbg !3314
  %310 = load i8, ptr addrspace(271) %60, align 1, !dbg !3315
  %311 = zext i8 %310 to i32, !dbg !3316
  %312 = load float, ptr addrspace(271) %113, align 4, !dbg !3317
  call void @EftAura_GetFlameOutDir(ptr noundef nonnull %0, ptr noundef nonnull %13, i32 noundef %1, i32 noundef %311, float noundef %312, float noundef %308) #13, !dbg !3318
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 160, !dbg !3319
  %314 = addrspacecast ptr addrspace(271) %313 to ptr, !dbg !3320
  call void @Vec4_Add(ptr noundef %314, ptr noundef nonnull %10, ptr noundef nonnull %12) #12, !dbg !3321
  call void @Vec3_Normalize(ptr noundef %314, ptr noundef %314) #12, !dbg !3322
  call void @Vec4_Add(ptr noundef nonnull %10, ptr noundef nonnull %10, ptr noundef nonnull %11) #12, !dbg !3323
  call void @Vec4_Add(ptr noundef nonnull %10, ptr noundef nonnull %10, ptr noundef nonnull %12) #12, !dbg !3324
  call void @Vec3_Normalize(ptr noundef nonnull %10, ptr noundef nonnull %10) #12, !dbg !3325
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 128, !dbg !3326
  %316 = addrspacecast ptr addrspace(271) %315 to ptr, !dbg !3327
  call void @Vec4_Add(ptr noundef %316, ptr noundef nonnull %13, ptr noundef nonnull %10) #12, !dbg !3328
  call void @Vec3_Normalize(ptr noundef %316, ptr noundef %316) #12, !dbg !3329
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 144, !dbg !3330
  %318 = addrspacecast ptr addrspace(271) %317 to ptr, !dbg !3331
  call void @Vec4_Copy(ptr noundef %318, ptr noundef %316) #12, !dbg !3332
  call void @Vec4_Sub(ptr noundef %314, ptr noundef %316, ptr noundef %314) #12, !dbg !3333
  call void @Vec3_Normalize(ptr noundef %314, ptr noundef %314) #12, !dbg !3334
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 176, !dbg !3335
  %320 = addrspacecast ptr addrspace(271) %319 to ptr, !dbg !3336
  %321 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3337
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 8, !dbg !3338
  %323 = load float, ptr addrspace(271) %322, align 4, !dbg !3338
  call void @Vec3_Scale(ptr noundef %320, ptr noundef %316, float noundef %323) #12, !dbg !3339
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 80, !dbg !3340
  %325 = addrspacecast ptr addrspace(271) %324 to ptr, !dbg !3341
  call void @Vec4_Add(ptr noundef %325, ptr noundef %3, ptr noundef %4) #12, !dbg !3342
  call void @Vec4_Add(ptr noundef %325, ptr noundef %325, ptr noundef %320) #12, !dbg !3343
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 92, !dbg !3344
  store float 1.000000e+00, ptr addrspace(271) %326, align 4, !dbg !3345
  %327 = load float, ptr addrspace(271) %105, align 4, !dbg !3346
  %328 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3347
  %329 = load float, ptr addrspace(271) %328, align 4, !dbg !3348
  %330 = fmul float %327, %329, !dbg !3349
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 12, !dbg !3350
  store float %330, ptr addrspace(271) %331, align 4, !dbg !3351
  %332 = call i32 @Port_Rand() #12, !dbg !3352
  %333 = srem i32 %332, 2, !dbg !3353
  %334 = trunc nsw i32 %333 to i8, !dbg !3354
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 10, !dbg !3355
  store i8 %334, ptr addrspace(271) %335, align 2, !dbg !3356
  br label %336, !dbg !3357

336:                                              ; preds = %42, %251
  %337 = phi i32 [ 1, %251 ], [ 0, %42 ], !dbg !2993
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #11, !dbg !3358
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !3358
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !3358
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !3358
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !3358
  ret i32 %337, !dbg !3359
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftAura_SpawnFlames(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !3360 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3393
    #dbg_assign(i1 poison, !1866, !DIExpression(), !3393, ptr %5, !DIExpression(), !3394)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !3396
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !3397
    #dbg_assign(i1 poison, !3366, !DIExpression(), !3397, ptr %7, !DIExpression(), !3398)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !3399
    #dbg_assign(i1 poison, !3367, !DIExpression(), !3399, ptr %8, !DIExpression(), !3398)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !3400
    #dbg_assign(i1 poison, !3368, !DIExpression(), !3400, ptr %9, !DIExpression(), !3398)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !3401
    #dbg_assign(i1 poison, !3369, !DIExpression(), !3401, ptr %10, !DIExpression(), !3398)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !3402
    #dbg_assign(i1 poison, !3370, !DIExpression(), !3402, ptr %11, !DIExpression(), !3398)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !3403
    #dbg_assign(i1 poison, !3371, !DIExpression(), !3403, ptr %12, !DIExpression(), !3398)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !3404
    #dbg_assign(i1 poison, !3372, !DIExpression(), !3404, ptr %13, !DIExpression(), !3398)
    #dbg_value(ptr %0, !3362, !DIExpression(), !3398)
    #dbg_value(i32 %1, !3363, !DIExpression(), !3398)
    #dbg_value(i32 %2, !3364, !DIExpression(), !3398)
    #dbg_value(i32 %3, !3365, !DIExpression(), !3398)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !3405
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !3406
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #11, !dbg !3407
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #11, !dbg !3408
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #11, !dbg !3409
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #11, !dbg !3410
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #11, !dbg !3411
    #dbg_value(i32 0, !3373, !DIExpression(), !3398)
    #dbg_value(i32 1, !3374, !DIExpression(), !3398)
    #dbg_value(float 1.000000e+00, !3375, !DIExpression(), !3398)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !3412
  %15 = load float, ptr %14, align 4, !dbg !3413
    #dbg_value(float %15, !3376, !DIExpression(), !3398)
  %16 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3414
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !3415
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !3415
  %19 = fmul float %15, %18, !dbg !3416
    #dbg_value(float %19, !3377, !DIExpression(), !3398)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !3417
  %21 = sext i32 %2 to i64, !dbg !3418
  %22 = getelementptr inbounds %struct.Vec4, ptr %20, i64 %21, !dbg !3418
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %22) #12, !dbg !3419
  call void @Vec4_Set(ptr noundef nonnull %9, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3420
  %23 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !3421
  %24 = getelementptr %struct.EftAuraCfgFlame, ptr addrspace(271) %23, i32 %2, !dbg !3421
  %25 = getelementptr i8, ptr addrspace(271) %24, i32 1044, !dbg !3422
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3423
    #dbg_value(i32 %26, !3381, !DIExpression(), !3398)
  %27 = icmp sgt i32 %26, -1, !dbg !3424
  br i1 %27, label %28, label %37, !dbg !3426

28:                                               ; preds = %4
  call void @BtlCharApi_GetNodePos(i32 noundef %1, i32 noundef %26, ptr noundef nonnull %8) #12, !dbg !3427
  call void @Vec4_Sub(ptr noundef nonnull %10, ptr noundef nonnull %8, ptr noundef nonnull %7) #12, !dbg !3429
  %29 = call float @Vec3_Dot(ptr noundef nonnull %10, ptr noundef nonnull %10) #12, !dbg !3430
  %30 = call float @Port_sqrtf(float noundef %29) #12, !dbg !3431
    #dbg_value(float %30, !3378, !DIExpression(), !3398)
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %10) #12, !dbg !3432
  %31 = fcmp olt float %19, %30, !dbg !3433
  br i1 %31, label %32, label %37, !dbg !3435

32:                                               ; preds = %28
  %33 = fdiv float %30, %19, !dbg !3436
  %34 = fadd float %33, 1.000000e+00, !dbg !3438
  %35 = fptosi float %34 to i32, !dbg !3439
    #dbg_value(i32 %35, !3374, !DIExpression(), !3398)
    #dbg_value(i32 0, !3383, !DIExpression(), !3398)
    #dbg_value(i32 0, !3373, !DIExpression(), !3398)
  %36 = icmp sgt i32 %35, 0, !dbg !3440
  br i1 %36, label %37, label %118, !dbg !3441

37:                                               ; preds = %4, %28, %32
  %38 = phi i32 [ %35, %32 ], [ 1, %28 ], [ 1, %4 ]
  %39 = icmp slt i32 %2, 2
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 800
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 116
  %42 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 808
  %44 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %45 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %47 = getelementptr inbounds nuw i8, ptr %13, i64 12
  %48 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %49 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %50 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %51 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %53 = shl nuw i32 1, %2
  %54 = xor i32 %53, -1
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %56 = icmp sgt i32 %2, 5
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 52
  %58 = icmp ne i32 %3, 0
  br label %59, !dbg !3441

59:                                               ; preds = %114, %37
  %60 = phi i32 [ 0, %37 ], [ %115, %114 ]
    #dbg_value(i32 %60, !3383, !DIExpression(), !3398)
  %61 = call i32 @Port_Rand() #12, !dbg !3442
  %62 = sitofp i32 %61 to float, !dbg !3442
  %63 = fdiv float %62, 0x41DFFFFFE0000000, !dbg !3442
  %64 = fmul float %63, 0x3FD9999980000000, !dbg !3444
  %65 = fadd float %64, 0x3FD3333320000000, !dbg !3444
  %66 = select i1 %39, float %65, float %63, !dbg !3444
    #dbg_value(float %66, !3379, !DIExpression(), !3398)
  call void @Vec3_Scale(ptr noundef nonnull %12, ptr noundef nonnull %9, float noundef %66) #12, !dbg !3445
  %67 = call i32 @Port_Rand() #12, !dbg !3446
  %68 = sitofp i32 %67 to float, !dbg !3447
  %69 = fdiv float %68, 0x41DFFFFFE0000000, !dbg !3448
  %70 = fmul float %69, 0x3FA9999980000000, !dbg !3449
  %71 = fadd float %70, 0x3FD3333320000000, !dbg !3450
    #dbg_value(float %71, !3380, !DIExpression(), !3398)
  %72 = call i32 @Port_Rand() #12, !dbg !3451
  %73 = sitofp i32 %72 to float, !dbg !3452
  %74 = fdiv float %73, 0x41DFFFFFE0000000, !dbg !3453
  %75 = fmul float %74, 0x3FA9999980000000, !dbg !3454
  %76 = fadd float %75, 0x3FD3333320000000, !dbg !3455
    #dbg_value(float %76, !3384, !DIExpression(), !3456)
    #dbg_value(float %71, !3388, !DIExpression(), !3456)
    #dbg_value(i32 %2, !3389, !DIExpression(), !3456)
    #dbg_value(i32 %1, !3390, !DIExpression(), !3456)
    #dbg_value(ptr %13, !3391, !DIExpression(), !3456)
    #dbg_value(ptr %0, !3392, !DIExpression(), !3456)
    #dbg_assign(i1 poison, !1867, !DIExpression(), !3396, ptr %6, !DIExpression(), !3394)
    #dbg_value(ptr %0, !1860, !DIExpression(), !3394)
    #dbg_value(ptr %13, !1861, !DIExpression(), !3394)
    #dbg_value(i32 %1, !1862, !DIExpression(), !3394)
    #dbg_value(i32 %2, !1863, !DIExpression(), !3394)
    #dbg_value(float %71, !1864, !DIExpression(), !3394)
    #dbg_value(float %76, !1865, !DIExpression(), !3394)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !3457
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !3458
  %77 = load float, ptr %40, align 4, !dbg !3459
  store float %77, ptr %5, align 4, !dbg !3460, !DIAssignID !3461
    #dbg_assign(float %77, !1866, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3461, ptr %5, !DIExpression(), !3394)
  %78 = load float, ptr %41, align 4, !dbg !3462
  store float %78, ptr %42, align 4, !dbg !3463, !DIAssignID !3464
    #dbg_assign(float %78, !1866, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3464, ptr %42, !DIExpression(), !3394)
  %79 = load float, ptr %43, align 4, !dbg !3465
  store float %79, ptr %44, align 4, !dbg !3466, !DIAssignID !3467
    #dbg_assign(float %79, !1866, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3467, ptr %44, !DIExpression(), !3394)
  store float 0.000000e+00, ptr %45, align 4, !dbg !3468, !DIAssignID !3469
    #dbg_assign(float 0.000000e+00, !1866, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3469, ptr %45, !DIExpression(), !3394)
  call void @Vec3_Copy(ptr noundef nonnull %6, ptr noundef nonnull %22) #12, !dbg !3470
  call void @Vec3_Sub(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %5) #12, !dbg !3471
  store float 1.000000e+00, ptr %46, align 4, !dbg !3472, !DIAssignID !3473
    #dbg_assign(float 1.000000e+00, !1867, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3473, ptr %46, !DIExpression(), !3394)
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #12, !dbg !3474
  store float 0.000000e+00, ptr %47, align 4, !dbg !3475, !DIAssignID !3476
    #dbg_assign(float 0.000000e+00, !3372, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3476, ptr %47, !DIExpression(), !3398)
  %80 = load float, ptr %6, align 4, !dbg !3477
  %81 = fmul float %71, %80, !dbg !3478
  store float %81, ptr %13, align 4, !dbg !3479, !DIAssignID !3480
    #dbg_assign(float %81, !3372, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3480, ptr %13, !DIExpression(), !3398)
  %82 = load float, ptr %48, align 4, !dbg !3481
  %83 = fmul float %76, %82, !dbg !3482
  store float %83, ptr %49, align 4, !dbg !3483, !DIAssignID !3484
    #dbg_assign(float %83, !3372, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3484, ptr %49, !DIExpression(), !3398)
  %84 = load float, ptr %50, align 4, !dbg !3485
  %85 = fmul float %71, %84, !dbg !3486
  store float %85, ptr %51, align 4, !dbg !3487, !DIAssignID !3488
    #dbg_assign(float %85, !3372, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3488, ptr %51, !DIExpression(), !3398)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !3489
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !3489
  call void @Vec4_Scale(ptr noundef nonnull %13, ptr noundef nonnull %13, float noundef %15) #12, !dbg !3490
  call void @Vec3_Copy(ptr noundef nonnull %11, ptr noundef nonnull %13) #12, !dbg !3491
  %86 = load i32, ptr %52, align 4, !dbg !3492
  %87 = and i32 %86, %53, !dbg !3494
  %88 = icmp ne i32 %87, 0, !dbg !3495
  %89 = or i32 %86, %53, !dbg !3496
  %90 = and i32 %86, %54, !dbg !3496
  %91 = select i1 %88, i32 %90, i32 %89, !dbg !3496
  store i32 %91, ptr %52, align 4, !dbg !3497
    #dbg_value(i1 %88, !3382, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3398)
  %92 = load i32, ptr %55, align 4, !dbg !3498
  %93 = add nsw i32 %92, -1, !dbg !3500
  %94 = icmp ult i32 %93, 2, !dbg !3501
  %95 = select i1 %94, i1 %56, i1 %88, !dbg !3502
  %96 = zext i1 %95 to i32, !dbg !3502
    #dbg_value(i32 %96, !3382, !DIExpression(), !3398)
  %97 = call i32 @EftAura_SpawnFlame(ptr noundef nonnull %0, i32 noundef %1, i32 noundef %2, ptr noundef nonnull %7, ptr noundef nonnull %11, float noundef %66, i32 noundef %96, i32 noundef 0) #13, !dbg !3503
    #dbg_value(i32 %97, !3373, !DIExpression(), !3398)
  %98 = icmp eq i32 %97, 0, !dbg !3504
  br i1 %98, label %114, label %99, !dbg !3506

99:                                               ; preds = %59
  %100 = load i32, ptr %57, align 4, !dbg !3507
  %101 = add nsw i32 %100, 1, !dbg !3509
  store i32 %101, ptr %57, align 4, !dbg !3510
  %102 = icmp slt i32 %100, 44, !dbg !3511
  br i1 %102, label %103, label %114, !dbg !3513

103:                                              ; preds = %99
  br i1 %39, label %108, label %104, !dbg !3514

104:                                              ; preds = %103
  %105 = call i32 @Port_Rand() #12, !dbg !3517
  %106 = and i32 %105, 1, !dbg !3518
  %107 = icmp eq i32 %106, 0, !dbg !3519
  br i1 %107, label %108, label %114, !dbg !3520

108:                                              ; preds = %104, %103
  %109 = call i32 @EftAura_SpawnFlame(ptr noundef nonnull %0, i32 noundef %1, i32 noundef %2, ptr noundef nonnull %7, ptr noundef nonnull %11, float noundef %66, i32 noundef 0, i32 noundef 1) #13, !dbg !3521
  %110 = icmp eq i32 %109, 0, !dbg !3524
  br i1 %110, label %114, label %111, !dbg !3525

111:                                              ; preds = %108
  %112 = load i32, ptr %57, align 4, !dbg !3526
  %113 = add nsw i32 %112, 1, !dbg !3528
  store i32 %113, ptr %57, align 4, !dbg !3529
  br label %114, !dbg !3530

114:                                              ; preds = %99, %108, %111, %104, %59
    #dbg_value(i32 %60, !3383, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3398)
  %115 = add nuw nsw i32 %60, 1
    #dbg_value(i32 %97, !3373, !DIExpression(), !3398)
    #dbg_value(i32 %115, !3383, !DIExpression(), !3398)
  %116 = icmp eq i32 %115, %38
  %117 = select i1 %58, i1 true, i1 %116, !dbg !3531
  br i1 %117, label %118, label %59, !dbg !3531, !llvm.loop !3533

118:                                              ; preds = %114, %32
  %119 = phi i32 [ 0, %32 ], [ %97, %114 ], !dbg !3398
    #dbg_value(i32 %119, !3373, !DIExpression(), !3398)
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #11, !dbg !3536
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #11, !dbg !3536
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #11, !dbg !3536
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #11, !dbg !3536
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #11, !dbg !3536
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !3536
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !3536
  ret i32 %119, !dbg !3537
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @EftAura_Start(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #10 !dbg !3538 {
    #dbg_value(ptr %0, !3542, !DIExpression(), !3545)
    #dbg_value(ptr %1, !3543, !DIExpression(), !3545)
    #dbg_value(i32 %2, !3544, !DIExpression(), !3545)
  %4 = load i32, ptr %0, align 4, !dbg !3546
  %5 = or i32 %4, 1, !dbg !3547
  store i32 %5, ptr %0, align 4, !dbg !3548
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3549
  %7 = load i32, ptr %6, align 4, !dbg !3549
  %8 = icmp eq i32 %7, 0, !dbg !3551
  %9 = select i1 %8, i32 17, i32 33, !dbg !3552
  %10 = or i32 %9, %4, !dbg !3552
  store i32 %10, ptr %0, align 4, !dbg !3553
  %11 = icmp eq i32 %2, 0, !dbg !3554
  br i1 %11, label %23, label %12, !dbg !3556

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !3557
  store float 0.000000e+00, ptr %13, align 4, !dbg !3559
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !3560
  store i32 0, ptr %14, align 4, !dbg !3561
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !3562
  store float 0.000000e+00, ptr %15, align 4, !dbg !3563
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3564
  store i32 0, ptr %16, align 4, !dbg !3565
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !3566
  store float 0.000000e+00, ptr %17, align 4, !dbg !3567
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3568
  store i32 0, ptr %18, align 4, !dbg !3569
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !3570
  store float 1.000000e+00, ptr %19, align 4, !dbg !3571
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !3572
  store float 1.000000e+00, ptr %20, align 4, !dbg !3573
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !3574
  store float 1.000000e+00, ptr %21, align 4, !dbg !3575
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3576
  store i32 1, ptr %22, align 4, !dbg !3577
  br label %23, !dbg !3578

23:                                               ; preds = %12, %3
  ret void, !dbg !3579
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftAura_FreeFlames(i32 noundef %0) local_unnamed_addr #7 !dbg !3580 {
    #dbg_value(i32 %0, !3582, !DIExpression(), !3586)
  %2 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3587
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !3588
    #dbg_value(ptr addrspace(271) %3, !3583, !DIExpression(), !3586)
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !3589
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3590
  br i1 %5, label %25, label %6, !dbg !3591

6:                                                ; preds = %1, %21
  %7 = phi ptr addrspace(271) [ %23, %21 ], [ %4, %1 ]
  %8 = phi ptr addrspace(271) [ %22, %21 ], [ %3, %1 ]
    #dbg_value(ptr addrspace(271) %8, !3583, !DIExpression(), !3586)
    #dbg_value(ptr addrspace(271) %7, !3585, !DIExpression(), !3586)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 7, !dbg !3592
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !3592
  %11 = zext i8 %10 to i32, !dbg !3595
  %12 = icmp eq i32 %0, %11, !dbg !3596
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 192, !dbg !3597
  br i1 %12, label %14, label %21, !dbg !3598

14:                                               ; preds = %6
  %15 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3599
  store ptr addrspace(271) %15, ptr addrspace(271) %8, align 4, !dbg !3601
  %16 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3602
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !3603
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !3604
  store ptr addrspace(271) %18, ptr addrspace(271) %13, align 4, !dbg !3605
  %19 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3606
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !3607
  store ptr addrspace(271) %7, ptr addrspace(271) %20, align 4, !dbg !3608
  br label %21

21:                                               ; preds = %6, %14
  %22 = phi ptr addrspace(271) [ %8, %14 ], [ %13, %6 ], !dbg !3586
    #dbg_value(ptr addrspace(271) %22, !3583, !DIExpression(), !3586)
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !3589
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !3609
  br i1 %24, label %25, label %6, !dbg !3610, !llvm.loop !3611

25:                                               ; preds = %21, %1
  ret void, !dbg !3614
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_StepFlames(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3615 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3629
    #dbg_assign(i1 poison, !3619, !DIExpression(), !3629, ptr %3, !DIExpression(), !3630)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3631
    #dbg_assign(i1 poison, !3620, !DIExpression(), !3631, ptr %4, !DIExpression(), !3630)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3632
    #dbg_assign(i1 poison, !3621, !DIExpression(), !3632, ptr %5, !DIExpression(), !3630)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !3633
    #dbg_assign(i1 poison, !3622, !DIExpression(), !3633, ptr %6, !DIExpression(), !3630)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !3634
    #dbg_assign(i1 poison, !3623, !DIExpression(), !3634, ptr %7, !DIExpression(), !3630)
    #dbg_value(ptr %0, !3617, !DIExpression(), !3630)
    #dbg_value(i32 %1, !3618, !DIExpression(), !3630)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11, !dbg !3635
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !3636
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !3637
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !3638
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !3639
  %8 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3640
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !3641
    #dbg_value(ptr addrspace(271) %9, !3624, !DIExpression(), !3630)
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !3642
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !3643
  br i1 %11, label %287, label %12, !dbg !3644

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 52
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 144
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 464
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 60
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 1036
  br label %18, !dbg !3644

18:                                               ; preds = %12, %283
  %19 = phi ptr addrspace(271) [ %10, %12 ], [ %285, %283 ]
  %20 = phi ptr addrspace(271) [ %9, %12 ], [ %284, %283 ]
    #dbg_value(ptr addrspace(271) %20, !3624, !DIExpression(), !3630)
    #dbg_value(ptr addrspace(271) %19, !3625, !DIExpression(), !3630)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 7, !dbg !3645
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !3645
  %23 = zext i8 %22 to i32, !dbg !3648
  %24 = icmp eq i32 %1, %23, !dbg !3649
  br i1 %24, label %25, label %281, !dbg !3650

25:                                               ; preds = %18
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !3651
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !3651
  %28 = fcmp ogt float %27, 0.000000e+00, !dbg !3654
  br i1 %28, label %29, label %258, !dbg !3655

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 9, !dbg !3656
  %31 = load i8, ptr addrspace(271) %30, align 1, !dbg !3656
  %32 = zext i8 %31 to i64, !dbg !3658
  %33 = getelementptr inbounds nuw %struct.Vec4, ptr %14, i64 %32, !dbg !3658
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %33) #12, !dbg !3659
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %4) #12, !dbg !3660
  %34 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !3661
  %35 = load i8, ptr addrspace(271) %30, align 1, !dbg !3663
  %36 = zext i8 %35 to i32, !dbg !3661
  %37 = getelementptr inbounds nuw %struct.EftAuraCfgFlame, ptr addrspace(271) %34, i32 %36, !dbg !3661
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1044, !dbg !3664
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !3664
  %40 = icmp sgt i32 %39, -1, !dbg !3665
  br i1 %40, label %41, label %46, !dbg !3666

41:                                               ; preds = %29
  %42 = zext i8 %35 to i64, !dbg !3661
  %43 = getelementptr inbounds nuw %struct.Vec4, ptr %15, i64 %42, !dbg !3667
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %43) #12, !dbg !3669
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %4) #12, !dbg !3670
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 52, !dbg !3671
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !3671
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %45) #12, !dbg !3672
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %7) #12, !dbg !3673
  br label %46, !dbg !3674

46:                                               ; preds = %41, %29
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 64, !dbg !3675
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !3676
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef %48) #12, !dbg !3677
  %49 = load float, ptr addrspace(271) %26, align 4, !dbg !3678
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 20, !dbg !3679
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !3679
  %52 = fdiv float %49, %51, !dbg !3680
    #dbg_value(float %52, !3628, !DIExpression(), !3630)
  %53 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !3681
  call void @EftAura_TurnFlame(ptr noundef %53, ptr noundef nonnull %3, float noundef %52) #13, !dbg !3682
    #dbg_value(ptr %53, !1841, !DIExpression(), !3683)
    #dbg_value(float %52, !1842, !DIExpression(), !3683)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 48, !dbg !3685
  %55 = load float, ptr %54, align 4, !dbg !3685
  %56 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3686
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 56, !dbg !3686
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !3686
  %59 = fsub float 1.000000e+00, %52, !dbg !3687
  %60 = fmul float %59, %58, !dbg !3688
  %61 = getelementptr inbounds nuw i8, ptr %53, i64 5, !dbg !3689
  %62 = load i8, ptr %61, align 1, !dbg !3689
  %63 = zext i8 %62 to i32, !dbg !3690
  %64 = getelementptr inbounds nuw %struct.EftAuraPrmKind, ptr addrspace(271) %56, i32 %63, !dbg !3690
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 288, !dbg !3691
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !3691
  %67 = fmul float %60, %66, !dbg !3692
  %68 = fadd float %55, %67, !dbg !3693
  %69 = fmul float %52, 0x3FC9999980000000, !dbg !3694
  %70 = fadd float %69, 0x3FE9999980000000, !dbg !3695
  %71 = fmul float %70, %68, !dbg !3696
  store float %71, ptr %54, align 4, !dbg !3697
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 128, !dbg !3698
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !3699
  %74 = load float, ptr %16, align 4, !dbg !3700
  %75 = fadd float %71, %74, !dbg !3701
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef %73, float noundef %75) #12, !dbg !3702
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 176, !dbg !3703
    #dbg_value(ptr addrspace(271) %76, !3626, !DIExpression(), !3630)
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !3704
  call void @Vec3_Add(ptr noundef %77, ptr noundef %77, ptr noundef nonnull %7) #12, !dbg !3705
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 80, !dbg !3706
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !3707
  call void @Vec4_Add(ptr noundef %79, ptr noundef nonnull %3, ptr noundef %77) #12, !dbg !3708
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 92, !dbg !3709
  store float 1.000000e+00, ptr addrspace(271) %80, align 4, !dbg !3710
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 36, !dbg !3711
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !3711
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 28, !dbg !3712
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !3713
  %85 = fadd float %82, %84, !dbg !3714
  store float %85, ptr addrspace(271) %83, align 4, !dbg !3715
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 40, !dbg !3716
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !3716
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !3717
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !3718
  %90 = fadd float %87, %89, !dbg !3719
  store float %90, ptr addrspace(271) %88, align 4, !dbg !3720
  %91 = fcmp olt float %85, 0.000000e+00, !dbg !3721
  br i1 %91, label %92, label %93, !dbg !3723

92:                                               ; preds = %46
  store float 0.000000e+00, ptr addrspace(271) %83, align 4, !dbg !3724
  br label %93, !dbg !3726

93:                                               ; preds = %92, %46
  %94 = phi float [ 0.000000e+00, %92 ], [ %85, %46 ]
  %95 = fcmp olt float %90, 0.000000e+00, !dbg !3727
  br i1 %95, label %96, label %97, !dbg !3729

96:                                               ; preds = %93
  store float 0.000000e+00, ptr addrspace(271) %88, align 4, !dbg !3730
  br label %97, !dbg !3732

97:                                               ; preds = %96, %93
  %98 = load i32, ptr addrspace(271) %19, align 4, !dbg !3733
  %99 = and i32 %98, 8, !dbg !3735
  %100 = icmp eq i32 %99, 0, !dbg !3736
  br i1 %100, label %101, label %148, !dbg !3737

101:                                              ; preds = %97
  %102 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3738
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !3741
  %104 = load float, ptr addrspace(271) %103, align 4, !dbg !3741
  %105 = load float, ptr addrspace(271) %26, align 4, !dbg !3742
  %106 = load float, ptr addrspace(271) %50, align 4, !dbg !3743
  %107 = fdiv float %105, %106, !dbg !3744
  %108 = fsub float 1.000000e+00, %107, !dbg !3745
  %109 = fcmp olt float %104, %108, !dbg !3746
  br i1 %109, label %110, label %148, !dbg !3747

110:                                              ; preds = %101
  %111 = load i8, ptr addrspace(271) %21, align 1, !dbg !3748
    #dbg_value(ptr %53, !2875, !DIExpression(), !3750)
    #dbg_value(i8 %111, !2876, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3750)
    #dbg_value(i32 2, !2877, !DIExpression(), !3750)
    #dbg_value(float poison, !2878, !DIExpression(), !3750)
  %112 = and i32 %98, 4096, !dbg !3752
  %113 = icmp eq i32 %112, 0, !dbg !3753
  br i1 %113, label %114, label %136, !dbg !3754

114:                                              ; preds = %110
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 124, !dbg !3755
  %116 = load float, ptr addrspace(271) %115, align 4, !dbg !3756
    #dbg_value(float %116, !2878, !DIExpression(), !3750)
  %117 = and i32 %98, 256, !dbg !3757
  %118 = icmp eq i32 %117, 0, !dbg !3758
  %119 = select i1 %118, i32 172, i32 180, !dbg !3759
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 %119, !dbg !3759
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !3760
  %122 = fmul float %116, %121, !dbg !3760
    #dbg_value(float %122, !2878, !DIExpression(), !3750)
  %123 = and i32 %98, 128, !dbg !3761
  %124 = icmp eq i32 %123, 0, !dbg !3762
  br i1 %124, label %125, label %131, !dbg !3763

125:                                              ; preds = %114
  %126 = and i32 %98, 32, !dbg !3764
  %127 = icmp eq i32 %126, 0, !dbg !3765
  br i1 %127, label %128, label %131, !dbg !3766

128:                                              ; preds = %125
  %129 = and i32 %98, 64, !dbg !3767
  %130 = icmp eq i32 %129, 0, !dbg !3768
  br i1 %130, label %136, label %131, !dbg !3769

131:                                              ; preds = %128, %125, %114
  %132 = phi i32 [ 144, %114 ], [ 148, %125 ], [ 152, %128 ]
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 %132, !dbg !3770
  %134 = load float, ptr addrspace(271) %133, align 4, !dbg !3770
  %135 = fmul float %122, %134, !dbg !3770
  br label %136, !dbg !3771

136:                                              ; preds = %110, %128, %131
  %137 = phi float [ 0.000000e+00, %110 ], [ %122, %128 ], [ %135, %131 ], !dbg !3750
  %138 = fsub float %137, %94, !dbg !3772
  %139 = fdiv float %138, %105, !dbg !3773
  store float %139, ptr addrspace(271) %81, align 4, !dbg !3774
  %140 = zext i8 %111 to i32, !dbg !3775
  %141 = call float @EftAura_GetFlameStretch(ptr noundef nonnull %53, i32 noundef %140, i32 noundef 2) #13, !dbg !3776
  %142 = load float, ptr addrspace(271) %88, align 4, !dbg !3777
  %143 = fsub float %141, %142, !dbg !3778
  %144 = load float, ptr addrspace(271) %26, align 4, !dbg !3779
  %145 = fdiv float %143, %144, !dbg !3780
  store float %145, ptr addrspace(271) %86, align 4, !dbg !3781
  %146 = load i32, ptr addrspace(271) %19, align 4, !dbg !3782
  %147 = or i32 %146, 8, !dbg !3783
  store i32 %147, ptr addrspace(271) %19, align 4, !dbg !3784
  br label %148, !dbg !3785

148:                                              ; preds = %101, %136, %97
  %149 = phi i32 [ %98, %101 ], [ %147, %136 ], [ %98, %97 ], !dbg !3786
  %150 = and i32 %149, 1, !dbg !3788
  %151 = icmp eq i32 %150, 0, !dbg !3789
  br i1 %151, label %152, label %163, !dbg !3790

152:                                              ; preds = %148
  %153 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3791
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 44, !dbg !3794
  %155 = load float, ptr addrspace(271) %154, align 4, !dbg !3794
  %156 = load float, ptr addrspace(271) %50, align 4, !dbg !3795
  %157 = load float, ptr addrspace(271) %26, align 4, !dbg !3796
  %158 = fsub float %156, %157, !dbg !3797
  %159 = fcmp ugt float %155, %158, !dbg !3798
  br i1 %159, label %163, label %160, !dbg !3799

160:                                              ; preds = %152
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 124, !dbg !3800
  store float 0.000000e+00, ptr addrspace(271) %161, align 4, !dbg !3802
  %162 = or disjoint i32 %149, 1, !dbg !3803
  store i32 %162, ptr addrspace(271) %19, align 4, !dbg !3804
  br label %163, !dbg !3805

163:                                              ; preds = %152, %160, %148
  %164 = phi i32 [ %149, %152 ], [ %162, %160 ], [ %149, %148 ], !dbg !3806
  %165 = and i32 %164, 2, !dbg !3808
  %166 = icmp eq i32 %165, 0, !dbg !3809
  br i1 %166, label %167, label %183, !dbg !3810

167:                                              ; preds = %163
  %168 = load float, ptr addrspace(271) %26, align 4, !dbg !3811
  %169 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3814
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 48, !dbg !3815
  %171 = load float, ptr addrspace(271) %170, align 4, !dbg !3815
  %172 = fcmp ugt float %168, %171, !dbg !3816
  br i1 %172, label %183, label %173, !dbg !3817

173:                                              ; preds = %167
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 108, !dbg !3818
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !3818
  %176 = load float, ptr %17, align 4, !dbg !3820
  %177 = fsub float %175, %176, !dbg !3821
  %178 = fadd float %168, 1.000000e+00, !dbg !3822
  %179 = fdiv float -1.000000e+00, %178, !dbg !3823
  %180 = fmul float %179, %177, !dbg !3823
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 124, !dbg !3824
  store float %180, ptr addrspace(271) %181, align 4, !dbg !3825
  %182 = or disjoint i32 %164, 2, !dbg !3826
  store i32 %182, ptr addrspace(271) %19, align 4, !dbg !3827
  br label %183, !dbg !3828

183:                                              ; preds = %167, %173, %163
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !3829
    #dbg_value(ptr addrspace(271) %184, !3627, !DIExpression(), !3630)
  %185 = addrspacecast ptr addrspace(271) %184 to ptr, !dbg !3830
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 112, !dbg !3831
  %187 = addrspacecast ptr addrspace(271) %186 to ptr, !dbg !3832
  call void @Vec4_Add(ptr noundef %185, ptr noundef %185, ptr noundef %187) #12, !dbg !3833
  call void @Vec4_Clamp(ptr noundef %185, ptr noundef %185, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !3834
  %188 = load float, ptr addrspace(271) %26, align 4, !dbg !3835
  %189 = fadd float %188, -1.000000e+00, !dbg !3836
  store float %189, ptr addrspace(271) %26, align 4, !dbg !3837
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !3838
  %191 = load float, ptr addrspace(271) %190, align 4, !dbg !3838
  %192 = fcmp ugt float %189, %191, !dbg !3840
  br i1 %192, label %256, label %193, !dbg !3841

193:                                              ; preds = %183
  %194 = load i32, ptr addrspace(271) %19, align 4, !dbg !3842
  %195 = and i32 %194, 16, !dbg !3845
  %196 = icmp eq i32 %195, 0, !dbg !3846
  br i1 %196, label %197, label %237, !dbg !3847

197:                                              ; preds = %193
  %198 = load i8, ptr addrspace(271) %21, align 1, !dbg !3848
    #dbg_value(ptr %53, !2875, !DIExpression(), !3850)
    #dbg_value(i8 %198, !2876, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3850)
    #dbg_value(i32 3, !2877, !DIExpression(), !3850)
  %199 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !3852
    #dbg_value(float poison, !2878, !DIExpression(), !3850)
  %200 = and i32 %194, 4096, !dbg !3853
  %201 = icmp eq i32 %200, 0, !dbg !3854
  br i1 %201, label %202, label %224, !dbg !3855

202:                                              ; preds = %197
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 128, !dbg !3852
  %204 = load float, ptr addrspace(271) %203, align 4, !dbg !3856
    #dbg_value(float %204, !2878, !DIExpression(), !3850)
  %205 = and i32 %194, 256, !dbg !3857
  %206 = icmp eq i32 %205, 0, !dbg !3858
  %207 = select i1 %206, i32 172, i32 180, !dbg !3859
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 %207, !dbg !3859
  %209 = load float, ptr addrspace(271) %208, align 4, !dbg !3860
  %210 = fmul float %204, %209, !dbg !3860
    #dbg_value(float %210, !2878, !DIExpression(), !3850)
  %211 = and i32 %194, 128, !dbg !3861
  %212 = icmp eq i32 %211, 0, !dbg !3862
  br i1 %212, label %213, label %219, !dbg !3863

213:                                              ; preds = %202
  %214 = and i32 %194, 32, !dbg !3864
  %215 = icmp eq i32 %214, 0, !dbg !3865
  br i1 %215, label %216, label %219, !dbg !3866

216:                                              ; preds = %213
  %217 = and i32 %194, 64, !dbg !3867
  %218 = icmp eq i32 %217, 0, !dbg !3868
  br i1 %218, label %224, label %219, !dbg !3869

219:                                              ; preds = %216, %213, %202
  %220 = phi i32 [ 144, %202 ], [ 148, %213 ], [ 152, %216 ]
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 %220, !dbg !3870
  %222 = load float, ptr addrspace(271) %221, align 4, !dbg !3870
  %223 = fmul float %210, %222, !dbg !3870
  br label %224, !dbg !3871

224:                                              ; preds = %197, %216, %219
  %225 = phi float [ 0.000000e+00, %197 ], [ %210, %216 ], [ %223, %219 ], !dbg !3850
  %226 = load float, ptr addrspace(271) %83, align 4, !dbg !3872
  %227 = fsub float %225, %226, !dbg !3873
  %228 = fdiv float %227, %189, !dbg !3874
  store float %228, ptr addrspace(271) %81, align 4, !dbg !3875
  %229 = zext i8 %198 to i32, !dbg !3876
  %230 = call float @EftAura_GetFlameStretch(ptr noundef nonnull %53, i32 noundef %229, i32 noundef 3) #13, !dbg !3877
  %231 = load float, ptr addrspace(271) %88, align 4, !dbg !3878
  %232 = fsub float %230, %231, !dbg !3879
  %233 = load float, ptr addrspace(271) %26, align 4, !dbg !3880
  %234 = fdiv float %232, %233, !dbg !3881
  store float %234, ptr addrspace(271) %86, align 4, !dbg !3882
  %235 = load i32, ptr addrspace(271) %19, align 4, !dbg !3883
  %236 = or i32 %235, 16, !dbg !3884
  store i32 %236, ptr addrspace(271) %19, align 4, !dbg !3885
  br label %237, !dbg !3886

237:                                              ; preds = %224, %193
  %238 = phi i32 [ %236, %224 ], [ %194, %193 ], !dbg !3887
  %239 = and i32 %238, 4, !dbg !3889
  %240 = icmp eq i32 %239, 0, !dbg !3890
  br i1 %240, label %241, label %256, !dbg !3891

241:                                              ; preds = %237
  %242 = and i32 %238, 2048, !dbg !3892
  %243 = icmp eq i32 %242, 0, !dbg !3895
  br i1 %243, label %244, label %253, !dbg !3896

244:                                              ; preds = %241
  %245 = load i8, ptr addrspace(271) %21, align 1, !dbg !3897
  %246 = zext i8 %245 to i32, !dbg !3899
  %247 = load i8, ptr addrspace(271) %30, align 1, !dbg !3900
  %248 = zext i8 %247 to i32, !dbg !3901
  %249 = call i32 @EftAura_SpawnFlames(ptr noundef nonnull %0, i32 noundef %246, i32 noundef %248, i32 noundef 1) #13, !dbg !3902
  %250 = icmp eq i32 %249, 0, !dbg !3903
  br i1 %250, label %256, label %251, !dbg !3904

251:                                              ; preds = %244
  %252 = load i32, ptr addrspace(271) %19, align 4, !dbg !3905
  br label %253, !dbg !3907

253:                                              ; preds = %241, %251
  %254 = phi i32 [ %252, %251 ], [ %238, %241 ]
  %255 = or i32 %254, 4, !dbg !3908
  store i32 %255, ptr addrspace(271) %19, align 4, !dbg !3908
  br label %256, !dbg !3909

256:                                              ; preds = %253, %237, %244, %183
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 192, !dbg !3909
    #dbg_value(ptr addrspace(271) %257, !3624, !DIExpression(), !3630)
  br label %283, !dbg !3910

258:                                              ; preds = %25
  %259 = load i32, ptr addrspace(271) %19, align 4, !dbg !3911
  %260 = and i32 %259, 4, !dbg !3913
  %261 = icmp eq i32 %260, 0, !dbg !3914
  br i1 %261, label %262, label %271, !dbg !3915

262:                                              ; preds = %258
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 9, !dbg !3916
  %264 = load i8, ptr addrspace(271) %263, align 1, !dbg !3916
  %265 = zext i8 %264 to i32, !dbg !3919
  %266 = call i32 @EftAura_SpawnFlames(ptr noundef %0, i32 noundef %1, i32 noundef %265, i32 noundef 1) #13, !dbg !3920
  %267 = icmp eq i32 %266, 0, !dbg !3921
  br i1 %267, label %283, label %268, !dbg !3922

268:                                              ; preds = %262
  %269 = load i32, ptr addrspace(271) %19, align 4, !dbg !3923
  %270 = or i32 %269, 4, !dbg !3925
  store i32 %270, ptr addrspace(271) %19, align 4, !dbg !3926
  br label %283, !dbg !3927

271:                                              ; preds = %258
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 192, !dbg !3928
  %273 = load ptr addrspace(271), ptr addrspace(271) %272, align 4, !dbg !3930
  store ptr addrspace(271) %273, ptr addrspace(271) %20, align 4, !dbg !3931
  %274 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3932
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 16, !dbg !3933
  %276 = load ptr addrspace(271), ptr addrspace(271) %275, align 4, !dbg !3934
  store ptr addrspace(271) %276, ptr addrspace(271) %272, align 4, !dbg !3935
  %277 = load ptr addrspace(271), ptr @gEftAuraPool, align 4, !dbg !3936
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 16, !dbg !3937
  store ptr addrspace(271) %19, ptr addrspace(271) %278, align 4, !dbg !3938
  %279 = load i32, ptr %13, align 4, !dbg !3939
  %280 = add nsw i32 %279, -1, !dbg !3940
  store i32 %280, ptr %13, align 4, !dbg !3941
  br label %283

281:                                              ; preds = %18
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 192, !dbg !3942
    #dbg_value(ptr addrspace(271) %282, !3624, !DIExpression(), !3630)
  br label %283

283:                                              ; preds = %256, %262, %268, %271, %281
  %284 = phi ptr addrspace(271) [ %257, %256 ], [ %20, %271 ], [ %20, %268 ], [ %20, %262 ], [ %282, %281 ], !dbg !3630
    #dbg_value(ptr addrspace(271) %284, !3624, !DIExpression(), !3630)
  %285 = load ptr addrspace(271), ptr addrspace(271) %284, align 4, !dbg !3642
  %286 = icmp eq ptr addrspace(271) %285, null, !dbg !3944
  br i1 %286, label %287, label %18, !dbg !3945, !llvm.loop !3946

287:                                              ; preds = %283, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !3949
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !3949
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !3949
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !3949
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11, !dbg !3949
  ret void, !dbg !3950
}

; Function Attrs: noimplicitfloat
declare !dbg !3951 dso_local void @Vec4_Clamp(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_UpdateState(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3954 {
    #dbg_value(ptr %0, !3956, !DIExpression(), !3961)
    #dbg_value(i32 %1, !3957, !DIExpression(), !3961)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 36
  %4 = load i32, ptr %3, align 4, !dbg !3962
  %5 = icmp slt i32 %4, 10, !dbg !3963
  br i1 %5, label %6, label %12, !dbg !3964

6:                                                ; preds = %2, %6
  %7 = phi i32 [ %10, %6 ], [ %4, %2 ]
  %8 = tail call i32 @EftAura_SpawnFlames(ptr noundef nonnull %0, i32 noundef %1, i32 noundef %7, i32 noundef 0) #13, !dbg !3965
  %9 = load i32, ptr %3, align 4, !dbg !3967
  %10 = add nsw i32 %9, 1, !dbg !3968
  store i32 %10, ptr %3, align 4, !dbg !3969
  %11 = icmp slt i32 %9, 9, !dbg !3970
  br i1 %11, label %6, label %12, !dbg !3971, !llvm.loop !3972

12:                                               ; preds = %6, %2
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !3975
  %14 = load i32, ptr %13, align 4, !dbg !3975
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 76
  switch i32 %14, label %35 [
    i32 0, label %16
    i32 1, label %18
    i32 2, label %24
  ], !dbg !3977

16:                                               ; preds = %12
  %17 = load float, ptr %15, align 4, !dbg !3978
  br label %56, !dbg !3977

18:                                               ; preds = %12
  %19 = load float, ptr %15, align 4, !dbg !3979
  %20 = fadd float %19, 0x3FC3333320000000, !dbg !3983
  store float %20, ptr %15, align 4, !dbg !3984
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !3985
  store float 0x3FF3333320000000, ptr %21, align 4, !dbg !3986
  %22 = fcmp ult float %20, 1.000000e+00, !dbg !3987
  br i1 %22, label %56, label %23, !dbg !3989

23:                                               ; preds = %18
  store float 1.000000e+00, ptr %15, align 4, !dbg !3990
  br label %56, !dbg !3992

24:                                               ; preds = %12
  store float 1.000000e+00, ptr %15, align 4, !dbg !3993
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3996
  %26 = load float, ptr %25, align 4, !dbg !3997
  %27 = fadd float %26, 1.000000e+00, !dbg !3998
  store float %27, ptr %25, align 4, !dbg !3999
  %28 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !4000
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 412, !dbg !4002
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !4002
  %31 = fcmp ugt float %30, %27, !dbg !4003
  br i1 %31, label %56, label %32, !dbg !4004

32:                                               ; preds = %24
  store i32 3, ptr %13, align 4, !dbg !4005
  store float 0.000000e+00, ptr %25, align 4, !dbg !4007
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4008
  store i32 1, ptr %33, align 4, !dbg !4009
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4010
  store i32 1, ptr %34, align 4, !dbg !4011
  br label %56, !dbg !4012

35:                                               ; preds = %12
  %36 = load float, ptr %15, align 4, !dbg !4013
  %37 = fadd float %36, 0xBFB9999980000000, !dbg !4015
  store float %37, ptr %15, align 4, !dbg !4016
  %38 = fcmp ugt float %37, 0.000000e+00, !dbg !4017
  br i1 %38, label %39, label %42, !dbg !4019

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 68
  %41 = load float, ptr %40, align 4, !dbg !4020
  br label %48, !dbg !4019

42:                                               ; preds = %35
  store float 0.000000e+00, ptr %15, align 4, !dbg !4022
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !4024
  %44 = load float, ptr %43, align 4, !dbg !4025
  %45 = fadd float %44, 0xBFC9999980000000, !dbg !4026
  store float %45, ptr %43, align 4, !dbg !4027
  %46 = fcmp ugt float %45, 1.000000e+00, !dbg !4028
  br i1 %46, label %48, label %47, !dbg !4030

47:                                               ; preds = %42
  store float 1.000000e+00, ptr %43, align 4, !dbg !4031
  br label %54, !dbg !4033

48:                                               ; preds = %39, %42
  %49 = phi float [ %37, %39 ], [ 0.000000e+00, %42 ]
  %50 = phi float [ %41, %39 ], [ %45, %42 ], !dbg !4020
  %51 = fcmp ugt float %50, 1.000000e+00, !dbg !4034
  %52 = fcmp ugt float %49, 0.000000e+00
  %53 = or i1 %51, %52, !dbg !4035
  br i1 %53, label %56, label %54, !dbg !4035

54:                                               ; preds = %48, %47
  %55 = phi float [ 0.000000e+00, %47 ], [ %49, %48 ]
  store i32 0, ptr %13, align 4, !dbg !4036
  br label %56, !dbg !4038

56:                                               ; preds = %16, %23, %18, %48, %54, %24, %32
  %57 = phi float [ %17, %16 ], [ 1.000000e+00, %23 ], [ %20, %18 ], [ %49, %48 ], [ 1.000000e+00, %32 ], [ %55, %54 ], [ 1.000000e+00, %24 ], !dbg !3978
  %58 = load ptr addrspace(271), ptr @gEftAuraCfg, align 4, !dbg !4039
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 420, !dbg !4040
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !4040
  %61 = fmul float %60, %57, !dbg !4041
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !4042
  store float %61, ptr %62, align 4, !dbg !4043
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4044
  %64 = load i32, ptr %63, align 4, !dbg !4044
  %65 = icmp eq i32 %64, 1, !dbg !4046
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !4047
  %67 = load float, ptr %66, align 4, !dbg !4047
  br i1 %65, label %68, label %78, !dbg !4048

68:                                               ; preds = %56
  %69 = fcmp ogt float %67, 0.000000e+00, !dbg !4049
  br i1 %69, label %70, label %90, !dbg !4052

70:                                               ; preds = %68
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 436, !dbg !4053
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !4053
  %73 = fdiv float 1.000000e+00, %72, !dbg !4055
  %74 = fsub float %67, %73, !dbg !4056
  store float %74, ptr %66, align 4, !dbg !4057
  %75 = fcmp ugt float %74, 0.000000e+00, !dbg !4058
  br i1 %75, label %90, label %76, !dbg !4060

76:                                               ; preds = %70
  store float 0.000000e+00, ptr %66, align 4, !dbg !4061
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !4063
  store float 0.000000e+00, ptr %77, align 4, !dbg !4064
  store i32 0, ptr %63, align 4, !dbg !4065
  br label %90, !dbg !4066

78:                                               ; preds = %56
  %79 = fcmp olt float %67, 1.000000e+00, !dbg !4067
  br i1 %79, label %80, label %90, !dbg !4069

80:                                               ; preds = %78
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 432, !dbg !4070
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !4070
  %83 = fdiv float 1.000000e+00, %82, !dbg !4072
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !4073
  %85 = load float, ptr %84, align 4, !dbg !4074
  %86 = fadd float %85, %83, !dbg !4075
  store float %86, ptr %84, align 4, !dbg !4076
  %87 = fadd float %67, %86, !dbg !4077
  store float %87, ptr %66, align 4, !dbg !4078
  %88 = fcmp ult float %87, 1.000000e+00, !dbg !4079
  br i1 %88, label %90, label %89, !dbg !4081

89:                                               ; preds = %80
  store float 1.000000e+00, ptr %66, align 4, !dbg !4082
  store float 0.000000e+00, ptr %84, align 4, !dbg !4084
  br label %90, !dbg !4085

90:                                               ; preds = %78, %89, %80, %68, %76, %70
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4086
  %92 = load i32, ptr %91, align 4, !dbg !4086
  %93 = icmp eq i32 %92, 1, !dbg !4088
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !4089
  %95 = load float, ptr %94, align 4, !dbg !4089
  br i1 %93, label %96, label %106, !dbg !4090

96:                                               ; preds = %90
  %97 = fcmp ogt float %95, 0.000000e+00, !dbg !4091
  br i1 %97, label %98, label %118, !dbg !4094

98:                                               ; preds = %96
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 428, !dbg !4095
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !4095
  %101 = fdiv float 1.000000e+00, %100, !dbg !4097
  %102 = fsub float %95, %101, !dbg !4098
  store float %102, ptr %94, align 4, !dbg !4099
  %103 = fcmp ugt float %102, 0.000000e+00, !dbg !4100
  br i1 %103, label %118, label %104, !dbg !4102

104:                                              ; preds = %98
  store float 0.000000e+00, ptr %94, align 4, !dbg !4103
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !4105
  store float 0.000000e+00, ptr %105, align 4, !dbg !4106
  store i32 0, ptr %91, align 4, !dbg !4107
  br label %118, !dbg !4108

106:                                              ; preds = %90
  %107 = fcmp olt float %95, 1.000000e+00, !dbg !4109
  br i1 %107, label %108, label %118, !dbg !4111

108:                                              ; preds = %106
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 424, !dbg !4112
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !4112
  %111 = fdiv float 1.000000e+00, %110, !dbg !4114
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !4115
  %113 = load float, ptr %112, align 4, !dbg !4116
  %114 = fadd float %113, %111, !dbg !4117
  store float %114, ptr %112, align 4, !dbg !4118
  %115 = fadd float %95, %114, !dbg !4119
  store float %115, ptr %94, align 4, !dbg !4120
  %116 = fcmp ult float %115, 1.000000e+00, !dbg !4121
  br i1 %116, label %118, label %117, !dbg !4123

117:                                              ; preds = %108
  store float 1.000000e+00, ptr %94, align 4, !dbg !4124
  store float 0.000000e+00, ptr %112, align 4, !dbg !4126
  br label %118, !dbg !4127

118:                                              ; preds = %106, %117, %108, %96, %104, %98
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4128
  %120 = load i32, ptr %119, align 4, !dbg !4128
  switch i32 %120, label %130 [
    i32 0, label %145
    i32 1, label %121
  ], !dbg !4129

121:                                              ; preds = %118
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 404, !dbg !4130
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !4130
  %124 = fdiv float 1.000000e+00, %123, !dbg !4133
    #dbg_value(float %124, !3958, !DIExpression(), !4134)
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4135
  %126 = load float, ptr %125, align 4, !dbg !4136
  %127 = fadd float %126, %124, !dbg !4137
  store float %127, ptr %125, align 4, !dbg !4138
  %128 = fcmp ult float %127, 1.000000e+00, !dbg !4139
  br i1 %128, label %145, label %129, !dbg !4141

129:                                              ; preds = %121
  store float 1.000000e+00, ptr %125, align 4, !dbg !4142
  br label %144, !dbg !4144

130:                                              ; preds = %118
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 408, !dbg !4145
  %132 = load float, ptr addrspace(271) %131, align 4, !dbg !4145
  %133 = fdiv float 1.000000e+00, %132, !dbg !4147
    #dbg_value(float %133, !3958, !DIExpression(), !4134)
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4148
  %135 = load float, ptr %134, align 4, !dbg !4149
  %136 = fsub float %135, %133, !dbg !4150
  store float %136, ptr %134, align 4, !dbg !4151
  %137 = fcmp ugt float %136, 0.000000e+00, !dbg !4152
  br i1 %137, label %145, label %138, !dbg !4154

138:                                              ; preds = %130
  %139 = icmp eq i32 %120, 3, !dbg !4155
  br i1 %139, label %140, label %143, !dbg !4158

140:                                              ; preds = %138
  %141 = load i32, ptr %0, align 4, !dbg !4159
  %142 = or i32 %141, 2, !dbg !4161
  store i32 %142, ptr %0, align 4, !dbg !4162
  br label %143, !dbg !4163

143:                                              ; preds = %140, %138
  store float 0.000000e+00, ptr %134, align 4, !dbg !4164
  br label %144, !dbg !4165

144:                                              ; preds = %143, %129
  store i32 0, ptr %119, align 4, !dbg !4166
  br label %145, !dbg !4167

145:                                              ; preds = %144, %121, %130, %118
  tail call void @EftAura_StepFlames(ptr noundef nonnull %0, i32 noundef %1) #13, !dbg !4167
  ret void, !dbg !4168
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftAura_BuildFlameMtx(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !4169 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !4185
    #dbg_assign(i1 poison, !4176, !DIExpression(), !4185, ptr %4, !DIExpression(), !4186)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !4187
    #dbg_assign(i1 poison, !4177, !DIExpression(), !4187, ptr %5, !DIExpression(), !4186)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !4188
    #dbg_assign(i1 poison, !4178, !DIExpression(), !4188, ptr %6, !DIExpression(), !4186)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !4189
    #dbg_assign(i1 poison, !4179, !DIExpression(), !4189, ptr %7, !DIExpression(), !4186)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !4190
    #dbg_assign(i1 poison, !4180, !DIExpression(), !4190, ptr %8, !DIExpression(), !4186)
    #dbg_value(ptr %0, !4173, !DIExpression(), !4186)
    #dbg_value(ptr %1, !4174, !DIExpression(), !4186)
    #dbg_value(ptr %2, !4175, !DIExpression(), !4186)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11, !dbg !4191
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11, !dbg !4192
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #11, !dbg !4193
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #11, !dbg !4194
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #11, !dbg !4195
    #dbg_value(float 1.000000e+00, !4181, !DIExpression(), !4186)
    #dbg_value(float 0.000000e+00, !4182, !DIExpression(), !4186)
  %9 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4196
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !4196
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !4197
  store float %11, ptr %8, align 4, !dbg !4198, !DIAssignID !4199
    #dbg_assign(float %11, !4180, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4199, ptr %8, !DIExpression(), !4186)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 88, !dbg !4200
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !4201
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !4202
  store float %13, ptr %14, align 4, !dbg !4203, !DIAssignID !4204
    #dbg_assign(float %13, !4180, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4204, ptr %14, !DIExpression(), !4186)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 104, !dbg !4205
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !4206
  %17 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !4207
  store float %16, ptr %17, align 4, !dbg !4208, !DIAssignID !4209
    #dbg_assign(float %16, !4180, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4209, ptr %17, !DIExpression(), !4186)
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !4210
  store float 1.000000e+00, ptr %18, align 4, !dbg !4211, !DIAssignID !4212
    #dbg_assign(float 1.000000e+00, !4180, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4212, ptr %18, !DIExpression(), !4186)
  %19 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef %1) #12, !dbg !4213
    #dbg_value(float %19, !4183, !DIExpression(), !4186)
  %20 = fcmp olt float %19, 0.000000e+00, !dbg !4214
  br i1 %20, label %21, label %27, !dbg !4216

21:                                               ; preds = %3
  %22 = fneg float %19, !dbg !4217
  %23 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !4219
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !4220
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !4220
  %26 = fmul float %25, %22, !dbg !4221
    #dbg_value(float %26, !4184, !DIExpression(), !4186)
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %8, float noundef -1.000000e+00) #12, !dbg !4222
    #dbg_assign(float 1.000000e+00, !4176, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4223, ptr %34, !DIExpression(), !4186)
  br label %32, !dbg !4224

27:                                               ; preds = %3
  %28 = load ptr addrspace(271), ptr @gEftAuraPrm, align 4, !dbg !4225
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 20, !dbg !4227
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !4227
  %31 = fmul float %19, %30, !dbg !4228
    #dbg_value(float %31, !4184, !DIExpression(), !4186)
  call void @Vec3_Copy(ptr noundef nonnull %4, ptr noundef nonnull %8) #12, !dbg !4229
    #dbg_assign(float 1.000000e+00, !4176, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4223, ptr %34, !DIExpression(), !4186)
  br label %32

32:                                               ; preds = %27, %21
  %33 = phi float [ %26, %21 ], [ %31, %27 ], !dbg !4230
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !4230
  store float 1.000000e+00, ptr %34, align 4, !dbg !4230, !DIAssignID !4223
    #dbg_value(float %33, !4184, !DIExpression(), !4186)
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef %1, ptr noundef nonnull %4) #12, !dbg !4231
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !4232
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %33) #12, !dbg !4233
  %35 = load float, ptr %1, align 4, !dbg !4234
  %36 = load float, ptr %4, align 4, !dbg !4235
  %37 = fadd float %35, %36, !dbg !4236
  store float %37, ptr %7, align 4, !dbg !4237, !DIAssignID !4238
    #dbg_assign(float %37, !4179, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4238, ptr %7, !DIExpression(), !4186)
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4239
  %39 = load float, ptr %38, align 4, !dbg !4239
  %40 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !4240
  %41 = load float, ptr %40, align 4, !dbg !4240
  %42 = fadd float %39, %41, !dbg !4241
  %43 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !4242
  store float %42, ptr %43, align 4, !dbg !4243, !DIAssignID !4244
    #dbg_assign(float %42, !4179, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4244, ptr %43, !DIExpression(), !4186)
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4245
  %45 = load float, ptr %44, align 4, !dbg !4245
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !4246
  %47 = load float, ptr %46, align 4, !dbg !4246
  %48 = fadd float %45, %47, !dbg !4247
  %49 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !4248
  store float %48, ptr %49, align 4, !dbg !4249, !DIAssignID !4250
    #dbg_assign(float %48, !4179, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4250, ptr %49, !DIExpression(), !4186)
  %50 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !4251
  store float 1.000000e+00, ptr %50, align 4, !dbg !4252, !DIAssignID !4253
    #dbg_assign(float 1.000000e+00, !4179, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4253, ptr %50, !DIExpression(), !4186)
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #12, !dbg !4254
  call void @Vec3_Cross(ptr noundef nonnull %5, ptr noundef nonnull %8, ptr noundef nonnull %7) #12, !dbg !4255
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #12, !dbg !4256
  call void @Vec3_Cross(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull %7) #12, !dbg !4257
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #12, !dbg !4258
  call void @Mtx_StoreIdentity(ptr noundef %0) #12, !dbg !4259
  %51 = load float, ptr %5, align 4, !dbg !4260
  store float %51, ptr %0, align 4, !dbg !4261
  %52 = load float, ptr %6, align 4, !dbg !4262
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4263
  store float %52, ptr %53, align 4, !dbg !4264
  %54 = load float, ptr %7, align 4, !dbg !4265
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4266
  store float %54, ptr %55, align 4, !dbg !4267
  %56 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !4268
  %57 = load float, ptr %56, align 4, !dbg !4269
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4270
  store float %57, ptr %58, align 4, !dbg !4271
  %59 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !4272
  %60 = load float, ptr %59, align 4, !dbg !4273
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4274
  store float %60, ptr %61, align 4, !dbg !4275
  %62 = load float, ptr %43, align 4, !dbg !4276
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4277
  store float %62, ptr %63, align 4, !dbg !4278
  %64 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !4279
  %65 = load float, ptr %64, align 4, !dbg !4280
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4281
  store float %65, ptr %66, align 4, !dbg !4282
  %67 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !4283
  %68 = load float, ptr %67, align 4, !dbg !4284
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4285
  store float %68, ptr %69, align 4, !dbg !4286
  %70 = load float, ptr %49, align 4, !dbg !4287
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4288
  store float %70, ptr %71, align 4, !dbg !4289
  %72 = load float, ptr %2, align 4, !dbg !4290
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !4291
  store float %72, ptr %73, align 4, !dbg !4292
  %74 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4293
  %75 = load float, ptr %74, align 4, !dbg !4294
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !4295
  store float %75, ptr %76, align 4, !dbg !4296
  %77 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4297
  %78 = load float, ptr %77, align 4, !dbg !4298
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4299
  store float %78, ptr %79, align 4, !dbg !4300
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #11, !dbg !4301
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #11, !dbg !4301
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #11, !dbg !4301
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11, !dbg !4301
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11, !dbg !4301
  ret void, !dbg !4302
}

; Function Attrs: noimplicitfloat
declare !dbg !4303 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #3

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nounwind }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!17, !18, !19, !20, !21, !22, !23}
!llvm.ident = !{!24}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/eft_m.c", directory: "/src")
!2 = !{!3, !13, !15}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !5, line: 13, baseType: !6)
!5 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !5, line: 8, size: 128, elements: !7)
!7 = !{!8, !10, !11, !12}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !6, file: !5, line: 9, baseType: !9, size: 32)
!9 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!10 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !6, file: !5, line: 10, baseType: !9, size: 32, offset: 32)
!11 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !6, file: !5, line: 11, baseType: !9, size: 32, offset: 64)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !6, file: !5, line: 12, baseType: !9, size: 32, offset: 96)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !14, line: 21, baseType: !9)
!14 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !14, line: 18, baseType: !16)
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !{i32 7, !"Dwarf Version", i32 4}
!18 = !{i32 2, !"Debug Info Version", i32 3}
!19 = !{i32 1, !"wchar_size", i32 2}
!20 = !{i32 8, !"PIC Level", i32 2}
!21 = !{i32 7, !"uwtable", i32 2}
!22 = !{i32 1, !"MaxTLSAlign", i32 65536}
!23 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!24 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!25 = distinct !DISubprogram(name: "EftSpdLine_SpawnStreakRing", scope: !26, file: !26, line: 74, type: !27, scopeLine: 74, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !32, keyInstructions: true)
!26 = !DIFile(filename: "src/battle/eft_m.c", directory: "/src")
!27 = !DISubroutineType(types: !28)
!28 = !{!29, !29, !31, !29, !29, !13, !13, !13}
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !14, line: 17, baseType: !30)
!30 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!32 = !{!33, !34, !35, !36, !37, !38, !39, !40, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !66, !67, !68, !70, !71, !72, !74, !75, !76, !78, !79, !80, !81, !82, !83}
!33 = !DILocalVariable(name: "objId", arg: 1, scope: !25, file: !26, line: 74, type: !29)
!34 = !DILocalVariable(name: "dir", arg: 2, scope: !25, file: !26, line: 74, type: !31)
!35 = !DILocalVariable(name: "node", arg: 3, scope: !25, file: !26, line: 74, type: !29)
!36 = !DILocalVariable(name: "count", arg: 4, scope: !25, file: !26, line: 74, type: !29)
!37 = !DILocalVariable(name: "unused", arg: 5, scope: !25, file: !26, line: 74, type: !13)
!38 = !DILocalVariable(name: "lifeMin", arg: 6, scope: !25, file: !26, line: 74, type: !13)
!39 = !DILocalVariable(name: "lifeRange", arg: 7, scope: !25, file: !26, line: 74, type: !13)
!40 = !DILocalVariable(name: "pos", scope: !25, file: !26, line: 75, type: !41)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVec", file: !42, line: 22, baseType: !43)
!42 = !DIFile(filename: "include/battle/eft_m.h", directory: "/src")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVec", file: !42, line: 17, size: 128, align: 128, elements: !44)
!44 = !{!45, !46, !47, !48}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !43, file: !42, line: 18, baseType: !13, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !43, file: !42, line: 19, baseType: !13, size: 32, offset: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !43, file: !42, line: 20, baseType: !13, size: 32, offset: 64)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !43, file: !42, line: 21, baseType: !13, size: 32, offset: 96)
!49 = !DILocalVariable(name: "tail", scope: !25, file: !26, line: 76, type: !41)
!50 = !DILocalVariable(name: "back", scope: !25, file: !26, line: 77, type: !41)
!51 = !DILocalVariable(name: "tmp", scope: !25, file: !26, line: 78, type: !41)
!52 = !DILocalVariable(name: "up", scope: !25, file: !26, line: 79, type: !41)
!53 = !DILocalVariable(name: "side2", scope: !25, file: !26, line: 80, type: !41)
!54 = !DILocalVariable(name: "side", scope: !25, file: !26, line: 81, type: !41)
!55 = !DILocalVariable(name: "size", scope: !25, file: !26, line: 82, type: !13)
!56 = !DILocalVariable(name: "minSize", scope: !25, file: !26, line: 83, type: !13)
!57 = !DILocalVariable(name: "ang", scope: !25, file: !26, line: 84, type: !13)
!58 = !DILocalVariable(name: "radius", scope: !25, file: !26, line: 85, type: !13)
!59 = !DILocalVariable(name: "dist", scope: !25, file: !26, line: 86, type: !13)
!60 = !DILocalVariable(name: "speed", scope: !25, file: !26, line: 87, type: !13)
!61 = !DILocalVariable(name: "i", scope: !25, file: !26, line: 88, type: !29)
!62 = !DILocalVariable(name: "__r2l1", scope: !63, file: !26, line: 109, type: !13)
!63 = distinct !DILexicalBlock(scope: !64, file: !26, line: 109, column: 10)
!64 = distinct !DILexicalBlock(scope: !65, file: !26, line: 104, column: 33)
!65 = distinct !DILexicalBlock(scope: !25, file: !26, line: 104, column: 5)
!66 = !DILocalVariable(name: "__r2l2", scope: !63, file: !26, line: 109, type: !3)
!67 = !DILocalVariable(name: "__r2l3", scope: !63, file: !26, line: 109, type: !3)
!68 = !DILocalVariable(name: "__r2l4", scope: !69, file: !26, line: 111, type: !13)
!69 = distinct !DILexicalBlock(scope: !64, file: !26, line: 111, column: 10)
!70 = !DILocalVariable(name: "__r2l5", scope: !69, file: !26, line: 111, type: !3)
!71 = !DILocalVariable(name: "__r2l6", scope: !69, file: !26, line: 111, type: !3)
!72 = !DILocalVariable(name: "__r2l7", scope: !73, file: !26, line: 115, type: !9)
!73 = distinct !DILexicalBlock(scope: !64, file: !26, line: 115, column: 10)
!74 = !DILocalVariable(name: "__r2l8", scope: !73, file: !26, line: 115, type: !3)
!75 = !DILocalVariable(name: "__r2l9", scope: !73, file: !26, line: 115, type: !3)
!76 = !DILocalVariable(name: "__r2l10", scope: !77, file: !26, line: 118, type: !9)
!77 = distinct !DILexicalBlock(scope: !64, file: !26, line: 118, column: 10)
!78 = !DILocalVariable(name: "__r2l11", scope: !77, file: !26, line: 118, type: !9)
!79 = !DILocalVariable(name: "__r2l12", scope: !77, file: !26, line: 118, type: !13)
!80 = !DILocalVariable(name: "__r2l13", scope: !77, file: !26, line: 118, type: !41)
!81 = !DILocalVariable(name: "__r2l14", scope: !77, file: !26, line: 118, type: !41)
!82 = !DILocalVariable(name: "__r2l15", scope: !77, file: !26, line: 118, type: !41)
!83 = !DILocalVariable(name: "__r2l16", scope: !77, file: !26, line: 118, type: !29)
!84 = distinct !DIAssignID()
!85 = !DILocation(line: 0, scope: !25)
!86 = distinct !DIAssignID()
!87 = distinct !DIAssignID()
!88 = distinct !DIAssignID()
!89 = distinct !DIAssignID()
!90 = distinct !DIAssignID()
!91 = distinct !DIAssignID()
!92 = distinct !DIAssignID()
!93 = !DILocation(line: 0, scope: !77)
!94 = distinct !DIAssignID()
!95 = distinct !DIAssignID()
!96 = !DILocation(line: 75, column: 5, scope: !25)
!97 = !DILocation(line: 76, column: 5, scope: !25)
!98 = !DILocation(line: 77, column: 5, scope: !25)
!99 = !DILocation(line: 78, column: 5, scope: !25)
!100 = !DILocation(line: 79, column: 5, scope: !25)
!101 = !DILocation(line: 79, column: 12, scope: !25, atomGroup: 1, atomRank: 1)
!102 = distinct !DIAssignID()
!103 = !DILocation(line: 80, column: 5, scope: !25)
!104 = !DILocation(line: 81, column: 5, scope: !25)
!105 = !DILocation(line: 90, column: 9, scope: !106)
!106 = distinct !DILexicalBlock(scope: !25, file: !26, line: 90, column: 9)
!107 = !DILocation(line: 90, column: 21, scope: !106, atomGroup: 2, atomRank: 2)
!108 = !DILocation(line: 90, column: 21, scope: !106, atomGroup: 2, atomRank: 1)
!109 = !DILocation(line: 94, column: 12, scope: !25)
!110 = !DILocation(line: 94, column: 49, scope: !25, atomGroup: 5, atomRank: 2)
!111 = !DILocation(line: 95, column: 14, scope: !112, atomGroup: 6, atomRank: 2)
!112 = distinct !DILexicalBlock(scope: !25, file: !26, line: 95, column: 9)
!113 = !DILocation(line: 95, column: 14, scope: !112, atomGroup: 6, atomRank: 1)
!114 = !DILocation(line: 96, column: 16, scope: !115)
!115 = distinct !DILexicalBlock(scope: !112, file: !26, line: 95, column: 25)
!116 = !DILocation(line: 96, column: 44, scope: !115)
!117 = !DILocation(line: 96, column: 60, scope: !115, atomGroup: 7, atomRank: 2)
!118 = !DILocation(line: 97, column: 5, scope: !115)
!119 = !DILocation(line: 98, column: 5, scope: !25)
!120 = !DILocation(line: 99, column: 5, scope: !25)
!121 = !DILocation(line: 100, column: 5, scope: !25)
!122 = !DILocation(line: 101, column: 5, scope: !25)
!123 = !DILocation(line: 102, column: 5, scope: !25)
!124 = !DILocation(line: 103, column: 5, scope: !25)
!125 = !DILocation(line: 104, column: 19, scope: !65, atomGroup: 71, atomRank: 1)
!126 = !DILocation(line: 104, column: 5, scope: !25, atomGroup: 72, atomRank: 1)
!127 = !DILocation(line: 105, column: 9, scope: !64)
!128 = !DILocation(line: 106, column: 21, scope: !64)
!129 = !DILocation(line: 106, column: 16, scope: !64)
!130 = !DILocation(line: 106, column: 33, scope: !64)
!131 = !DILocation(line: 106, column: 48, scope: !64, atomGroup: 11, atomRank: 2)
!132 = !DILocation(line: 107, column: 25, scope: !64)
!133 = !DILocation(line: 107, column: 20, scope: !64)
!134 = !DILocation(line: 107, column: 37, scope: !64)
!135 = !DILocation(line: 107, column: 52, scope: !64)
!136 = !DILocation(line: 107, column: 68, scope: !64)
!137 = !DILocation(line: 107, column: 85, scope: !64, atomGroup: 12, atomRank: 2)
!138 = !DILocation(line: 108, column: 23, scope: !64)
!139 = !DILocation(line: 108, column: 18, scope: !64)
!140 = !DILocation(line: 108, column: 35, scope: !64)
!141 = !DILocation(line: 108, column: 50, scope: !64)
!142 = !DILocation(line: 108, column: 66, scope: !64)
!143 = !DILocation(line: 108, column: 83, scope: !64, atomGroup: 13, atomRank: 2)
!144 = !DILocation(line: 109, column: 34, scope: !63)
!145 = !DILocation(line: 109, column: 49, scope: !63, atomGroup: 14, atomRank: 2)
!146 = !DILocation(line: 0, scope: !63)
!147 = !DILocation(line: 109, column: 175, scope: !63)
!148 = !DILocation(line: 110, column: 9, scope: !64)
!149 = !DILocation(line: 111, column: 34, scope: !69)
!150 = !DILocation(line: 111, column: 49, scope: !69, atomGroup: 17, atomRank: 2)
!151 = !DILocation(line: 0, scope: !69)
!152 = !DILocation(line: 111, column: 176, scope: !69)
!153 = !DILocation(line: 112, column: 9, scope: !64)
!154 = !DILocation(line: 113, column: 9, scope: !64)
!155 = !DILocation(line: 114, column: 9, scope: !64)
!156 = !DILocation(line: 115, column: 41, scope: !73)
!157 = !DILocation(line: 115, column: 36, scope: !73)
!158 = !DILocation(line: 115, column: 53, scope: !73)
!159 = !DILocation(line: 115, column: 68, scope: !73)
!160 = !DILocation(line: 115, column: 84, scope: !73)
!161 = !DILocation(line: 115, column: 101, scope: !73, atomGroup: 20, atomRank: 2)
!162 = !DILocation(line: 0, scope: !73)
!163 = !DILocation(line: 115, column: 225, scope: !73)
!164 = !DILocation(line: 116, column: 9, scope: !64)
!165 = !DILocation(line: 117, column: 24, scope: !64)
!166 = !DILocation(line: 117, column: 19, scope: !64)
!167 = !DILocation(line: 117, column: 36, scope: !64)
!168 = !DILocation(line: 117, column: 51, scope: !64)
!169 = !DILocation(line: 117, column: 67, scope: !64)
!170 = !DILocation(line: 117, column: 87, scope: !64)
!171 = !DILocation(line: 117, column: 115, scope: !64)
!172 = !DILocation(line: 117, column: 84, scope: !64, atomGroup: 23, atomRank: 2)
!173 = !DILocation(line: 118, column: 80, scope: !77)
!174 = !DILocation(line: 118, column: 75, scope: !77)
!175 = !DILocation(line: 118, column: 92, scope: !77)
!176 = !DILocation(line: 118, column: 107, scope: !77)
!177 = !DILocation(line: 118, column: 119, scope: !77, atomGroup: 25, atomRank: 2)
!178 = !DILocation(line: 118, column: 282, scope: !77)
!179 = !DILocation(line: 118, column: 185, scope: !77, atomGroup: 27, atomRank: 1)
!180 = distinct !DIAssignID()
!181 = !DILocation(line: 118, column: 215, scope: !77, atomGroup: 28, atomRank: 1)
!182 = distinct !DIAssignID()
!183 = !DILocation(line: 118, column: 245, scope: !77, atomGroup: 29, atomRank: 1)
!184 = distinct !DIAssignID()
!185 = !DILocation(line: 104, column: 29, scope: !65, atomGroup: 31, atomRank: 2)
!186 = !DILocation(line: 104, column: 19, scope: !65, atomGroup: 9, atomRank: 1)
!187 = !DILocation(line: 104, column: 5, scope: !25, atomGroup: 10, atomRank: 1)
!188 = distinct !{!188, !189, !190}
!189 = !DILocation(line: 104, column: 5, scope: !25)
!190 = !DILocation(line: 119, column: 5, scope: !25)
!191 = !DILocation(line: 121, column: 1, scope: !25)
!192 = !DILocation(line: 121, column: 1, scope: !25, atomGroup: 34, atomRank: 1)
!193 = !DISubprogram(name: "BtlCharApi_GetPartUnk5C", scope: !26, file: !26, line: 64, type: !194, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!194 = !DISubroutineType(types: !195)
!195 = !{!13, !29, !29}
!196 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !26, file: !26, line: 63, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!197 = !DISubroutineType(types: !198)
!198 = !{!13, !29}
!199 = !DISubprogram(name: "Vec4_Scale", scope: !26, file: !26, line: 41, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !31, !31, !13}
!202 = !DISubprogram(name: "Vec3_Normalize", scope: !26, file: !26, line: 45, type: !203, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !31, !31}
!205 = !DISubprogram(name: "Vec3_Cross", scope: !26, file: !26, line: 44, type: !206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!206 = !DISubroutineType(types: !207)
!207 = !{null, !31, !31, !31}
!208 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !26, file: !26, line: 65, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!209 = !DISubroutineType(types: !210)
!210 = !{null, !29, !29, !31}
!211 = !DISubprogram(name: "Port_Rand", scope: !26, file: !26, line: 28, type: !212, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!212 = !DISubroutineType(types: !213)
!213 = !{!29}
!214 = !DISubprogram(name: "Mathf_Cos", scope: !26, file: !26, line: 32, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!215 = !DISubroutineType(types: !216)
!216 = !{!13, !13}
!217 = !DISubprogram(name: "Vec4_Add", scope: !26, file: !26, line: 37, type: !206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!218 = !DISubprogram(name: "Mathf_Sin", scope: !26, file: !26, line: 31, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!219 = !DISubprogram(name: "Vec4_Sub", scope: !26, file: !26, line: 39, type: !206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!220 = distinct !DISubprogram(name: "EftSpdLine_AddStreak", scope: !26, file: !26, line: 298, type: !221, scopeLine: 298, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !223, keyInstructions: true)
!221 = !DISubroutineType(types: !222)
!222 = !{null, !29, !41, !41, !41, !13, !13, !13}
!223 = !{!224, !225, !226, !227, !228, !229, !230, !231, !260}
!224 = !DILocalVariable(name: "objId", arg: 1, scope: !220, file: !26, line: 298, type: !29)
!225 = !DILocalVariable(name: "pos", arg: 2, scope: !220, file: !26, line: 298, type: !41)
!226 = !DILocalVariable(name: "tail", arg: 3, scope: !220, file: !26, line: 298, type: !41)
!227 = !DILocalVariable(name: "dir", arg: 4, scope: !220, file: !26, line: 298, type: !41)
!228 = !DILocalVariable(name: "speed", arg: 5, scope: !220, file: !26, line: 298, type: !13)
!229 = !DILocalVariable(name: "life", arg: 6, scope: !220, file: !26, line: 298, type: !13)
!230 = !DILocalVariable(name: "width", arg: 7, scope: !220, file: !26, line: 298, type: !13)
!231 = !DILocalVariable(name: "p", scope: !220, file: !26, line: 299, type: !232)
!232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !233, size: 32)
!233 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSpdStreak", file: !42, line: 60, baseType: !234)
!234 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSpdStreak", file: !42, line: 44, size: 768, elements: !235)
!235 = !{!236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !248, !249, !253, !255, !256}
!236 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !234, file: !42, line: 45, baseType: !4, size: 128)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !234, file: !42, line: 46, baseType: !4, size: 128, offset: 128)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !234, file: !42, line: 47, baseType: !4, size: 128, offset: 256)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !234, file: !42, line: 48, baseType: !29, size: 32, offset: 384)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !234, file: !42, line: 49, baseType: !13, size: 32, offset: 416)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !234, file: !42, line: 50, baseType: !13, size: 32, offset: 448)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !234, file: !42, line: 51, baseType: !13, size: 32, offset: 480)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !234, file: !42, line: 52, baseType: !13, size: 32, offset: 512)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !234, file: !42, line: 53, baseType: !29, size: 32, offset: 544)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !234, file: !42, line: 54, baseType: !246, size: 8, offset: 576)
!246 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !14, line: 14, baseType: !247)
!247 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !234, file: !42, line: 55, baseType: !246, size: 8, offset: 584)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A", scope: !234, file: !42, line: 56, baseType: !250, size: 16, offset: 592)
!250 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 16, elements: !251)
!251 = !{!252}
!252 = !DISubrange(count: 2)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !234, file: !42, line: 57, baseType: !254, size: 32, offset: 608)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !234, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !234, file: !42, line: 58, baseType: !254, size: 32, offset: 640)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !234, file: !42, line: 59, baseType: !257, size: 96, offset: 672)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 96, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 12)
!260 = !DILocalVariable(name: "last", scope: !261, file: !26, line: 307, type: !232)
!261 = distinct !DILexicalBlock(scope: !262, file: !26, line: 306, column: 16)
!262 = distinct !DILexicalBlock(scope: !263, file: !26, line: 302, column: 13)
!263 = distinct !DILexicalBlock(scope: !264, file: !26, line: 301, column: 17)
!264 = distinct !DILexicalBlock(scope: !220, file: !26, line: 301, column: 9)
!265 = !DILocation(line: 0, scope: !220)
!266 = !DILocation(line: 285, column: 39, scope: !267, inlinedAt: !274)
!267 = distinct !DISubprogram(name: "EftSpdLine_AllocStreak", scope: !26, file: !26, line: 284, type: !268, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !271, keyInstructions: true)
!268 = !DISubroutineType(types: !269)
!269 = !{!270}
!270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !233, size: 64)
!271 = !{!272, !273}
!272 = !DILocalVariable(name: "p", scope: !267, file: !26, line: 285, type: !232)
!273 = !DILocalVariable(name: "i", scope: !267, file: !26, line: 286, type: !29)
!274 = distinct !DILocation(line: 299, column: 39, scope: !220)
!275 = !DILocation(line: 285, column: 52, scope: !267, inlinedAt: !274)
!276 = !DILocation(line: 0, scope: !267, inlinedAt: !274)
!277 = !DILocation(line: 288, column: 5, scope: !267, inlinedAt: !274, atomGroup: 70, atomRank: 1)
!278 = !DILocation(line: 289, column: 16, scope: !279, inlinedAt: !274)
!279 = distinct !DILexicalBlock(scope: !280, file: !26, line: 289, column: 13)
!280 = distinct !DILexicalBlock(scope: !281, file: !26, line: 288, column: 35)
!281 = distinct !DILexicalBlock(scope: !267, file: !26, line: 288, column: 5)
!282 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 5, atomRank: 2)
!283 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 5, atomRank: 1)
!284 = !DILocation(line: 290, column: 20, scope: !285, inlinedAt: !274)
!285 = distinct !DILexicalBlock(scope: !279, file: !26, line: 289, column: 28)
!286 = !DILocation(line: 290, column: 13, scope: !285, inlinedAt: !274)
!287 = !DILocation(line: 291, column: 13, scope: !285, inlinedAt: !274, atomGroup: 6, atomRank: 1)
!288 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 300, atomRank: 2)
!289 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 300, atomRank: 1)
!290 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 305, atomRank: 2)
!291 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 305, atomRank: 1)
!292 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 310, atomRank: 2)
!293 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 310, atomRank: 1)
!294 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 315, atomRank: 2)
!295 = !DILocation(line: 289, column: 22, scope: !279, inlinedAt: !274, atomGroup: 315, atomRank: 1)
!296 = !DILocation(line: 288, column: 26, scope: !281, inlinedAt: !274, atomGroup: 316, atomRank: 2)
!297 = !DILocation(line: 288, column: 31, scope: !281, inlinedAt: !274, atomGroup: 317, atomRank: 2)
!298 = !DILocation(line: 288, column: 19, scope: !281, inlinedAt: !274, atomGroup: 318, atomRank: 1)
!299 = !DILocation(line: 288, column: 5, scope: !267, inlinedAt: !274, atomGroup: 319, atomRank: 1)
!300 = distinct !{!300, !301, !302}
!301 = !DILocation(line: 288, column: 5, scope: !267, inlinedAt: !274)
!302 = !DILocation(line: 293, column: 5, scope: !267, inlinedAt: !274)
!303 = !DILocation(line: 299, column: 39, scope: !220, atomGroup: 1, atomRank: 2)
!304 = !DILocation(line: 301, column: 11, scope: !264, atomGroup: 2, atomRank: 2)
!305 = !DILocation(line: 301, column: 11, scope: !264, atomGroup: 2, atomRank: 1)
!306 = !DILocation(line: 302, column: 13, scope: !262)
!307 = !DILocation(line: 302, column: 26, scope: !262)
!308 = !DILocation(line: 302, column: 37, scope: !262, atomGroup: 3, atomRank: 2)
!309 = !DILocation(line: 302, column: 37, scope: !262, atomGroup: 3, atomRank: 1)
!310 = !DILocation(line: 303, column: 37, scope: !311, atomGroup: 4, atomRank: 1)
!311 = distinct !DILexicalBlock(scope: !262, file: !26, line: 302, column: 43)
!312 = !DILocation(line: 306, column: 9, scope: !311)
!313 = !DILocation(line: 307, column: 63, scope: !261)
!314 = !DILocation(line: 307, column: 63, scope: !261, atomGroup: 7, atomRank: 2)
!315 = !DILocation(line: 0, scope: !261)
!316 = !DILocation(line: 0, scope: !262)
!317 = !DILocation(line: 312, column: 13, scope: !318)
!318 = distinct !DILexicalBlock(scope: !263, file: !26, line: 312, column: 13)
!319 = !DILocation(line: 312, column: 26, scope: !318)
!320 = !DILocation(line: 312, column: 37, scope: !318, atomGroup: 10, atomRank: 2)
!321 = !DILocation(line: 312, column: 37, scope: !318, atomGroup: 10, atomRank: 1)
!322 = !DILocation(line: 313, column: 38, scope: !323)
!323 = distinct !DILexicalBlock(scope: !318, file: !26, line: 312, column: 43)
!324 = !DILocation(line: 313, column: 43, scope: !323, atomGroup: 11, atomRank: 1)
!325 = !DILocation(line: 315, column: 9, scope: !263)
!326 = !DILocation(line: 314, column: 9, scope: !323)
!327 = !DILocation(line: 315, column: 22, scope: !263)
!328 = !DILocation(line: 315, column: 33, scope: !263, atomGroup: 12, atomRank: 1)
!329 = !DILocation(line: 316, column: 12, scope: !263)
!330 = !DILocation(line: 316, column: 18, scope: !263, atomGroup: 13, atomRank: 1)
!331 = !DILocation(line: 317, column: 9, scope: !263)
!332 = !DILocation(line: 318, column: 23, scope: !263)
!333 = !DILocation(line: 318, column: 19, scope: !263)
!334 = !DILocation(line: 318, column: 9, scope: !263)
!335 = !DILocation(line: 319, column: 23, scope: !263)
!336 = !DILocation(line: 319, column: 19, scope: !263)
!337 = !DILocation(line: 319, column: 9, scope: !263)
!338 = !DILocation(line: 320, column: 12, scope: !263)
!339 = !DILocation(line: 320, column: 18, scope: !263, atomGroup: 14, atomRank: 1)
!340 = !DILocation(line: 321, column: 12, scope: !263)
!341 = !DILocation(line: 321, column: 18, scope: !263, atomGroup: 15, atomRank: 1)
!342 = !DILocation(line: 322, column: 12, scope: !263)
!343 = !DILocation(line: 322, column: 18, scope: !263, atomGroup: 16, atomRank: 1)
!344 = !DILocation(line: 323, column: 12, scope: !263)
!345 = !DILocation(line: 323, column: 18, scope: !263, atomGroup: 17, atomRank: 1)
!346 = !DILocation(line: 324, column: 12, scope: !263)
!347 = !DILocation(line: 324, column: 16, scope: !263, atomGroup: 18, atomRank: 1)
!348 = !DILocation(line: 325, column: 41, scope: !263)
!349 = !DILocation(line: 325, column: 33, scope: !263, atomGroup: 19, atomRank: 2)
!350 = !DILocation(line: 325, column: 12, scope: !263)
!351 = !DILocation(line: 325, column: 17, scope: !263, atomGroup: 19, atomRank: 1)
!352 = !DILocation(line: 326, column: 12, scope: !263)
!353 = !DILocation(line: 326, column: 18, scope: !263, atomGroup: 20, atomRank: 1)
!354 = !DILocation(line: 327, column: 9, scope: !263)
!355 = !DILocation(line: 327, column: 22, scope: !263)
!356 = !DILocation(line: 327, column: 33, scope: !263)
!357 = !DILocation(line: 327, column: 33, scope: !263, atomGroup: 21, atomRank: 2)
!358 = !DILocation(line: 327, column: 33, scope: !263, atomGroup: 21, atomRank: 1)
!359 = !DILocation(line: 328, column: 5, scope: !263)
!360 = !DILocation(line: 329, column: 1, scope: !220, atomGroup: 22, atomRank: 1)
!361 = distinct !DISubprogram(name: "EftSpdLine_Init", scope: !26, file: !26, line: 124, type: !362, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !364, keyInstructions: true)
!362 = !DISubroutineType(types: !363)
!363 = !{null}
!364 = !{!365, !370, !371, !374}
!365 = !DILocalVariable(name: "__r2l17", scope: !366, file: !26, line: 126, type: !369)
!366 = distinct !DILexicalBlock(scope: !367, file: !26, line: 126, column: 24)
!367 = distinct !DILexicalBlock(scope: !368, file: !26, line: 125, column: 27)
!368 = distinct !DILexicalBlock(scope: !361, file: !26, line: 125, column: 9)
!369 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!370 = !DILocalVariable(name: "__r2l18", scope: !366, file: !26, line: 126, type: !29)
!371 = !DILocalVariable(name: "__r2l19", scope: !372, file: !26, line: 129, type: !373)
!372 = distinct !DILexicalBlock(scope: !361, file: !26, line: 129, column: 6)
!373 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!374 = !DILocalVariable(name: "__r2l20", scope: !372, file: !26, line: 129, type: !375)
!375 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !376, size: 32)
!376 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSpdTex", file: !42, line: 65, baseType: !377)
!377 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSpdTex", file: !42, line: 62, size: 128, elements: !378)
!378 = !{!379, !381}
!379 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !377, file: !42, line: 63, baseType: !380, size: 64)
!380 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !14, line: 20, baseType: !369)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !377, file: !42, line: 64, baseType: !380, size: 64, offset: 64)
!382 = !DILocation(line: 125, column: 9, scope: !368)
!383 = !DILocation(line: 125, column: 21, scope: !368, atomGroup: 1, atomRank: 2)
!384 = !DILocation(line: 125, column: 21, scope: !368, atomGroup: 1, atomRank: 1)
!385 = !DILocation(line: 0, scope: !366)
!386 = !DILocation(line: 126, column: 97, scope: !366, atomGroup: 4, atomRank: 2)
!387 = !DILocation(line: 126, column: 120, scope: !366, atomGroup: 2, atomRank: 2)
!388 = !DILocation(line: 126, column: 23, scope: !367, atomGroup: 2, atomRank: 2)
!389 = !DILocation(line: 126, column: 21, scope: !367, atomGroup: 2, atomRank: 1)
!390 = !DILocation(line: 127, column: 9, scope: !367)
!391 = !DILocation(line: 128, column: 5, scope: !367)
!392 = !DILocation(line: 129, column: 31, scope: !372, atomGroup: 5, atomRank: 2)
!393 = !DILocation(line: 0, scope: !372)
!394 = !DILocation(line: 129, column: 87, scope: !372)
!395 = !DILocation(line: 129, column: 100, scope: !372)
!396 = !DILocation(line: 129, column: 122, scope: !372)
!397 = !DILocation(line: 129, column: 106, scope: !372)
!398 = !DILocation(line: 130, column: 1, scope: !361, atomGroup: 7, atomRank: 1)
!399 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !26, file: !26, line: 58, type: !212, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!400 = !DISubprogram(name: "BtlPool_Alloc", scope: !26, file: !26, line: 59, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!401 = !DISubroutineType(types: !402)
!402 = !{!403, !29, !29}
!403 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!404 = !DISubprogram(name: "memset", scope: !26, file: !26, line: 29, type: !405, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!405 = !DISubroutineType(types: !406)
!406 = !{!403, !403, !29, !15}
!407 = !DISubprogram(name: "BtlScene_GetCommonEntry", scope: !26, file: !26, line: 61, type: !408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!408 = !DISubroutineType(types: !409)
!409 = !{!373, !29}
!410 = !DISubprogram(name: "EftTexSet_Load4", scope: !26, file: !26, line: 55, type: !411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!411 = !DISubroutineType(types: !412)
!412 = !{null, !413, !373}
!413 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !376, size: 64)
!414 = distinct !DISubprogram(name: "EftSpdLine_Term", scope: !26, file: !26, line: 133, type: !362, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !415, keyInstructions: true)
!415 = !{!416, !466}
!416 = !DILocalVariable(name: "__r2l21", scope: !417, file: !26, line: 135, type: !420)
!417 = distinct !DILexicalBlock(scope: !418, file: !26, line: 135, column: 10)
!418 = distinct !DILexicalBlock(scope: !419, file: !26, line: 134, column: 27)
!419 = distinct !DILexicalBlock(scope: !414, file: !26, line: 134, column: 9)
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !421, size: 32)
!421 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSpdLineWork", file: !42, line: 81, baseType: !422)
!422 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSpdLineWork", file: !42, line: 68, size: 50816, elements: !423)
!423 = !{!424, !445, !449, !450, !451, !455, !459, !460, !462, !463, !464, !465}
!424 = !DIDerivedType(tag: DW_TAG_member, name: "trails", scope: !422, file: !42, line: 69, baseType: !425, size: 19200)
!425 = !DICompositeType(tag: DW_TAG_array_type, baseType: !426, size: 19200, elements: !443)
!426 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSpdTrail", file: !42, line: 41, baseType: !427)
!427 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSpdTrail", file: !42, line: 27, size: 640, elements: !428)
!428 = !{!429, !430, !431, !432, !433, !434, !435, !436, !437, !438, !439, !440, !442}
!429 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !427, file: !42, line: 28, baseType: !4, size: 128)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !427, file: !42, line: 29, baseType: !4, size: 128, offset: 128)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !427, file: !42, line: 30, baseType: !4, size: 128, offset: 256)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !427, file: !42, line: 31, baseType: !29, size: 32, offset: 384)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !427, file: !42, line: 32, baseType: !13, size: 32, offset: 416)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !427, file: !42, line: 33, baseType: !13, size: 32, offset: 448)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !427, file: !42, line: 34, baseType: !13, size: 32, offset: 480)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !427, file: !42, line: 35, baseType: !29, size: 32, offset: 512)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !427, file: !42, line: 36, baseType: !246, size: 8, offset: 544)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !427, file: !42, line: 37, baseType: !246, size: 8, offset: 552)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "unk46", scope: !427, file: !42, line: 38, baseType: !250, size: 16, offset: 560)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !427, file: !42, line: 39, baseType: !441, size: 32, offset: 576)
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !427, size: 32)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !427, file: !42, line: 40, baseType: !441, size: 32, offset: 608)
!443 = !{!444}
!444 = !DISubrange(count: 30)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "streaks", scope: !422, file: !42, line: 70, baseType: !446, size: 30720, offset: 19200)
!446 = !DICompositeType(tag: DW_TAG_array_type, baseType: !233, size: 30720, elements: !447)
!447 = !{!448}
!448 = !DISubrange(count: 40)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "trailCount", scope: !422, file: !42, line: 71, baseType: !29, size: 32, offset: 49920)
!450 = !DIDerivedType(tag: DW_TAG_member, name: "streakCount", scope: !422, file: !42, line: 72, baseType: !29, size: 32, offset: 49952)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !422, file: !42, line: 73, baseType: !452, size: 512, offset: 49984)
!452 = !DICompositeType(tag: DW_TAG_array_type, baseType: !376, size: 512, elements: !453)
!453 = !{!454}
!454 = !DISubrange(count: 4)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "unk18A8", scope: !422, file: !42, line: 74, baseType: !456, size: 64, offset: 50496)
!456 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 64, elements: !457)
!457 = !{!458}
!458 = !DISubrange(count: 8)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "texReady", scope: !422, file: !42, line: 75, baseType: !29, size: 32, offset: 50560)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "trailHead", scope: !422, file: !42, line: 76, baseType: !461, size: 32, offset: 50592)
!461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !426, size: 32)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "trailTail", scope: !422, file: !42, line: 77, baseType: !461, size: 32, offset: 50624)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "streakHead", scope: !422, file: !42, line: 78, baseType: !232, size: 32, offset: 50656)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "streakTail", scope: !422, file: !42, line: 79, baseType: !232, size: 32, offset: 50688)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "unk18C4", scope: !422, file: !42, line: 80, baseType: !257, size: 96, offset: 50720)
!466 = !DILocalVariable(name: "__r2l22", scope: !417, file: !26, line: 135, type: !29)
!467 = !DILocation(line: 134, column: 9, scope: !419)
!468 = !DILocation(line: 134, column: 21, scope: !419, atomGroup: 1, atomRank: 2)
!469 = !DILocation(line: 134, column: 21, scope: !419, atomGroup: 1, atomRank: 1)
!470 = !DILocation(line: 0, scope: !417)
!471 = !DILocation(line: 135, column: 72, scope: !417, atomGroup: 3, atomRank: 2)
!472 = !DILocation(line: 135, column: 117, scope: !417)
!473 = !DILocation(line: 135, column: 95, scope: !417)
!474 = !DILocation(line: 136, column: 21, scope: !418, atomGroup: 4, atomRank: 1)
!475 = !DILocation(line: 137, column: 5, scope: !418)
!476 = !DILocation(line: 138, column: 1, scope: !414, atomGroup: 5, atomRank: 1)
!477 = !DISubprogram(name: "BtlPool_Free", scope: !26, file: !26, line: 60, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!478 = !DISubroutineType(types: !479)
!479 = !{null, !29, !403}
!480 = distinct !DISubprogram(name: "EftSpdLine_Update", scope: !26, file: !26, line: 141, type: !362, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!481 = !DILocation(line: 215, column: 11, scope: !482, inlinedAt: !488)
!482 = distinct !DILexicalBlock(scope: !483, file: !26, line: 215, column: 9)
!483 = distinct !DISubprogram(name: "EftSpdLine_UpdateTrails", scope: !26, file: !26, line: 210, type: !362, scopeLine: 210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !484, keyInstructions: true)
!484 = !{!485, !486, !487}
!485 = !DILocalVariable(name: "p", scope: !483, file: !26, line: 211, type: !461)
!486 = !DILocalVariable(name: "cur", scope: !483, file: !26, line: 212, type: !461)
!487 = !DILocalVariable(name: "done", scope: !483, file: !26, line: 213, type: !29)
!488 = distinct !DILocation(line: 142, column: 5, scope: !480)
!489 = !DILocation(line: 215, column: 29, scope: !482, inlinedAt: !488)
!490 = !DILocation(line: 215, column: 35, scope: !482, inlinedAt: !488)
!491 = !DILocation(line: 215, column: 35, scope: !482, inlinedAt: !488, atomGroup: 1, atomRank: 2)
!492 = !DILocation(line: 215, column: 9, scope: !482, inlinedAt: !488, atomGroup: 1, atomRank: 1)
!493 = !DILocation(line: 216, column: 13, scope: !494, inlinedAt: !488)
!494 = distinct !DILexicalBlock(scope: !482, file: !26, line: 215, column: 45)
!495 = !DILocation(line: 216, column: 26, scope: !494, inlinedAt: !488)
!496 = !DILocation(line: 216, column: 26, scope: !494, inlinedAt: !488, atomGroup: 2, atomRank: 2)
!497 = !DILocation(line: 0, scope: !483, inlinedAt: !488)
!498 = !DILocation(line: 217, column: 18, scope: !494, inlinedAt: !488, atomGroup: 73, atomRank: 1)
!499 = !DILocation(line: 217, column: 9, scope: !494, inlinedAt: !488, atomGroup: 74, atomRank: 1)
!500 = !DILocation(line: 219, column: 41, scope: !501, inlinedAt: !488)
!501 = distinct !DILexicalBlock(scope: !494, file: !26, line: 217, column: 24)
!502 = !DILocation(line: 219, column: 20, scope: !501, inlinedAt: !488, atomGroup: 6, atomRank: 2)
!503 = !DILocation(line: 220, column: 20, scope: !501, inlinedAt: !488)
!504 = !DILocation(line: 220, column: 20, scope: !501, inlinedAt: !488, atomGroup: 7, atomRank: 2)
!505 = !DILocation(line: 221, column: 17, scope: !506, inlinedAt: !488, atomGroup: 8, atomRank: 2)
!506 = distinct !DILexicalBlock(scope: !501, file: !26, line: 221, column: 17)
!507 = !DILocation(line: 221, column: 17, scope: !506, inlinedAt: !488, atomGroup: 8, atomRank: 1)
!508 = !DILocation(line: 222, column: 22, scope: !509, inlinedAt: !488)
!509 = distinct !DILexicalBlock(scope: !506, file: !26, line: 221, column: 23)
!510 = !DILocation(line: 222, column: 28, scope: !509, inlinedAt: !488, atomGroup: 9, atomRank: 1)
!511 = !DILocation(line: 223, column: 26, scope: !512, inlinedAt: !488)
!512 = distinct !DILexicalBlock(scope: !509, file: !26, line: 223, column: 21)
!513 = !DILocation(line: 223, column: 31, scope: !512, inlinedAt: !488, atomGroup: 10, atomRank: 2)
!514 = !DILocation(line: 223, column: 31, scope: !512, inlinedAt: !488, atomGroup: 10, atomRank: 1)
!515 = !DILocation(line: 224, column: 21, scope: !516, inlinedAt: !488)
!516 = distinct !DILexicalBlock(scope: !512, file: !26, line: 223, column: 37)
!517 = !DILocation(line: 224, column: 34, scope: !516, inlinedAt: !488)
!518 = !DILocation(line: 224, column: 44, scope: !516, inlinedAt: !488, atomGroup: 11, atomRank: 1)
!519 = !DILocation(line: 225, column: 17, scope: !516, inlinedAt: !488)
!520 = !DILocation(line: 226, column: 32, scope: !521, inlinedAt: !488)
!521 = distinct !DILexicalBlock(scope: !512, file: !26, line: 225, column: 24)
!522 = !DILocation(line: 226, column: 37, scope: !521, inlinedAt: !488, atomGroup: 12, atomRank: 1)
!523 = !DILocation(line: 228, column: 26, scope: !524, inlinedAt: !488)
!524 = distinct !DILexicalBlock(scope: !509, file: !26, line: 228, column: 21)
!525 = !DILocation(line: 228, column: 31, scope: !524, inlinedAt: !488, atomGroup: 13, atomRank: 2)
!526 = !DILocation(line: 0, scope: !524, inlinedAt: !488)
!527 = !DILocation(line: 228, column: 31, scope: !524, inlinedAt: !488, atomGroup: 13, atomRank: 1)
!528 = !DILocation(line: 229, column: 21, scope: !529, inlinedAt: !488)
!529 = distinct !DILexicalBlock(scope: !524, file: !26, line: 228, column: 37)
!530 = !DILocation(line: 229, column: 34, scope: !529, inlinedAt: !488)
!531 = !DILocation(line: 229, column: 44, scope: !529, inlinedAt: !488, atomGroup: 14, atomRank: 1)
!532 = !DILocation(line: 230, column: 17, scope: !529, inlinedAt: !488)
!533 = !DILocation(line: 231, column: 32, scope: !534, inlinedAt: !488)
!534 = distinct !DILexicalBlock(scope: !524, file: !26, line: 230, column: 24)
!535 = !DILocation(line: 231, column: 37, scope: !534, inlinedAt: !488, atomGroup: 15, atomRank: 1)
!536 = !DILocation(line: 233, column: 27, scope: !509, inlinedAt: !488, atomGroup: 16, atomRank: 1)
!537 = !DILocation(line: 234, column: 27, scope: !509, inlinedAt: !488, atomGroup: 17, atomRank: 1)
!538 = !DILocation(line: 235, column: 17, scope: !509, inlinedAt: !488)
!539 = !DILocation(line: 235, column: 30, scope: !509, inlinedAt: !488)
!540 = !DILocation(line: 235, column: 40, scope: !509, inlinedAt: !488)
!541 = !DILocation(line: 235, column: 40, scope: !509, inlinedAt: !488, atomGroup: 18, atomRank: 2)
!542 = !DILocation(line: 235, column: 40, scope: !509, inlinedAt: !488, atomGroup: 18, atomRank: 1)
!543 = !DILocation(line: 236, column: 13, scope: !509, inlinedAt: !488)
!544 = !DILocation(line: 217, column: 18, scope: !494, inlinedAt: !488, atomGroup: 3, atomRank: 1)
!545 = !DILocation(line: 217, column: 9, scope: !494, inlinedAt: !488, atomGroup: 4, atomRank: 1)
!546 = distinct !{!546, !547, !548}
!547 = !DILocation(line: 217, column: 9, scope: !494, inlinedAt: !488)
!548 = !DILocation(line: 237, column: 9, scope: !494, inlinedAt: !488)
!549 = !DILocation(line: 143, column: 5, scope: !480)
!550 = !DILocalVariable(name: "a", arg: 1, scope: !551, file: !26, line: 496, type: !29)
!551 = distinct !DISubprogram(name: "EftSpdLine_UpdateTexture", scope: !26, file: !26, line: 496, type: !552, scopeLine: 496, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !554, keyInstructions: true)
!552 = !DISubroutineType(types: !553)
!553 = !{null, !29, !29}
!554 = !{!550, !555}
!555 = !DILocalVariable(name: "b", arg: 2, scope: !551, file: !26, line: 496, type: !29)
!556 = !DILocation(line: 0, scope: !551, inlinedAt: !557)
!557 = distinct !DILocation(line: 144, column: 5, scope: !480)
!558 = !DILocation(line: 497, column: 9, scope: !559, inlinedAt: !557)
!559 = distinct !DILexicalBlock(scope: !551, file: !26, line: 497, column: 9)
!560 = !DILocation(line: 497, column: 22, scope: !559, inlinedAt: !557)
!561 = !DILocation(line: 497, column: 48, scope: !559, inlinedAt: !557)
!562 = !DILocation(line: 497, column: 60, scope: !559, inlinedAt: !557, atomGroup: 1, atomRank: 2)
!563 = !DILocation(line: 497, column: 60, scope: !559, inlinedAt: !557, atomGroup: 1, atomRank: 1)
!564 = !DILocation(line: 498, column: 38, scope: !565, inlinedAt: !557)
!565 = distinct !DILexicalBlock(scope: !559, file: !26, line: 497, column: 66)
!566 = !DILocation(line: 498, column: 25, scope: !565, inlinedAt: !557)
!567 = !DILocation(line: 498, column: 9, scope: !565, inlinedAt: !557)
!568 = !DILocation(line: 499, column: 9, scope: !565, inlinedAt: !557)
!569 = !DILocation(line: 500, column: 5, scope: !565, inlinedAt: !557)
!570 = !DILocation(line: 0, scope: !559, inlinedAt: !557)
!571 = !DILocation(line: 145, column: 1, scope: !480, atomGroup: 1, atomRank: 1)
!572 = !DILocation(line: 215, column: 11, scope: !482)
!573 = !DILocation(line: 215, column: 29, scope: !482)
!574 = !DILocation(line: 215, column: 35, scope: !482)
!575 = !DILocation(line: 215, column: 35, scope: !482, atomGroup: 1, atomRank: 2)
!576 = !DILocation(line: 215, column: 9, scope: !482, atomGroup: 1, atomRank: 1)
!577 = !DILocation(line: 216, column: 13, scope: !494)
!578 = !DILocation(line: 216, column: 26, scope: !494)
!579 = !DILocation(line: 216, column: 26, scope: !494, atomGroup: 2, atomRank: 2)
!580 = !DILocation(line: 0, scope: !483)
!581 = !DILocation(line: 217, column: 18, scope: !494, atomGroup: 73, atomRank: 1)
!582 = !DILocation(line: 217, column: 9, scope: !494, atomGroup: 74, atomRank: 1)
!583 = !DILocation(line: 219, column: 41, scope: !501)
!584 = !DILocation(line: 219, column: 20, scope: !501, atomGroup: 6, atomRank: 2)
!585 = !DILocation(line: 220, column: 20, scope: !501)
!586 = !DILocation(line: 220, column: 20, scope: !501, atomGroup: 7, atomRank: 2)
!587 = !DILocation(line: 221, column: 17, scope: !506, atomGroup: 8, atomRank: 2)
!588 = !DILocation(line: 221, column: 17, scope: !506, atomGroup: 8, atomRank: 1)
!589 = !DILocation(line: 222, column: 22, scope: !509)
!590 = !DILocation(line: 222, column: 28, scope: !509, atomGroup: 9, atomRank: 1)
!591 = !DILocation(line: 223, column: 26, scope: !512)
!592 = !DILocation(line: 223, column: 31, scope: !512, atomGroup: 10, atomRank: 2)
!593 = !DILocation(line: 223, column: 31, scope: !512, atomGroup: 10, atomRank: 1)
!594 = !DILocation(line: 224, column: 21, scope: !516)
!595 = !DILocation(line: 224, column: 34, scope: !516)
!596 = !DILocation(line: 224, column: 44, scope: !516, atomGroup: 11, atomRank: 1)
!597 = !DILocation(line: 225, column: 17, scope: !516)
!598 = !DILocation(line: 226, column: 32, scope: !521)
!599 = !DILocation(line: 226, column: 37, scope: !521, atomGroup: 12, atomRank: 1)
!600 = !DILocation(line: 228, column: 26, scope: !524)
!601 = !DILocation(line: 228, column: 31, scope: !524, atomGroup: 13, atomRank: 2)
!602 = !DILocation(line: 0, scope: !524)
!603 = !DILocation(line: 228, column: 31, scope: !524, atomGroup: 13, atomRank: 1)
!604 = !DILocation(line: 229, column: 21, scope: !529)
!605 = !DILocation(line: 229, column: 34, scope: !529)
!606 = !DILocation(line: 229, column: 44, scope: !529, atomGroup: 14, atomRank: 1)
!607 = !DILocation(line: 230, column: 17, scope: !529)
!608 = !DILocation(line: 231, column: 32, scope: !534)
!609 = !DILocation(line: 231, column: 37, scope: !534, atomGroup: 15, atomRank: 1)
!610 = !DILocation(line: 233, column: 27, scope: !509, atomGroup: 16, atomRank: 1)
!611 = !DILocation(line: 234, column: 27, scope: !509, atomGroup: 17, atomRank: 1)
!612 = !DILocation(line: 235, column: 17, scope: !509)
!613 = !DILocation(line: 235, column: 30, scope: !509)
!614 = !DILocation(line: 235, column: 40, scope: !509)
!615 = !DILocation(line: 235, column: 40, scope: !509, atomGroup: 18, atomRank: 2)
!616 = !DILocation(line: 235, column: 40, scope: !509, atomGroup: 18, atomRank: 1)
!617 = !DILocation(line: 236, column: 13, scope: !509)
!618 = !DILocation(line: 217, column: 18, scope: !494, atomGroup: 3, atomRank: 1)
!619 = !DILocation(line: 217, column: 9, scope: !494, atomGroup: 4, atomRank: 1)
!620 = distinct !{!620, !621, !622}
!621 = !DILocation(line: 217, column: 9, scope: !494)
!622 = !DILocation(line: 237, column: 9, scope: !494)
!623 = !DILocation(line: 239, column: 1, scope: !483, atomGroup: 19, atomRank: 1)
!624 = distinct !DISubprogram(name: "EftSpdLine_UpdateStreaks", scope: !26, file: !26, line: 332, type: !362, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !625, keyInstructions: true)
!625 = !{!626, !627, !628}
!626 = !DILocalVariable(name: "p", scope: !624, file: !26, line: 333, type: !232)
!627 = !DILocalVariable(name: "cur", scope: !624, file: !26, line: 334, type: !232)
!628 = !DILocalVariable(name: "done", scope: !624, file: !26, line: 335, type: !29)
!629 = distinct !DIAssignID()
!630 = !DILocation(line: 337, column: 11, scope: !631)
!631 = distinct !DILexicalBlock(scope: !624, file: !26, line: 337, column: 9)
!632 = !DILocation(line: 337, column: 29, scope: !631)
!633 = !DILocation(line: 337, column: 35, scope: !631)
!634 = !DILocation(line: 337, column: 35, scope: !631, atomGroup: 1, atomRank: 2)
!635 = !DILocation(line: 337, column: 9, scope: !631, atomGroup: 1, atomRank: 1)
!636 = !DILocation(line: 338, column: 13, scope: !637)
!637 = distinct !DILexicalBlock(scope: !631, file: !26, line: 337, column: 45)
!638 = !DILocation(line: 338, column: 26, scope: !637)
!639 = !DILocation(line: 338, column: 26, scope: !637, atomGroup: 2, atomRank: 2)
!640 = !DILocation(line: 0, scope: !624)
!641 = !DILocation(line: 339, column: 18, scope: !637, atomGroup: 77, atomRank: 1)
!642 = !DILocation(line: 339, column: 9, scope: !637, atomGroup: 78, atomRank: 1)
!643 = !DILocation(line: 341, column: 42, scope: !644)
!644 = distinct !DILexicalBlock(scope: !637, file: !26, line: 339, column: 24)
!645 = !DILocalVariable(name: "move", scope: !646, file: !26, line: 365, type: !4)
!646 = distinct !DISubprogram(name: "EftSpdLine_StepStreak", scope: !26, file: !26, line: 364, type: !647, scopeLine: 364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !649, keyInstructions: true)
!647 = !DISubroutineType(types: !648)
!648 = !{!29, !270}
!649 = !{!650, !645}
!650 = !DILocalVariable(name: "p", arg: 1, scope: !646, file: !26, line: 364, type: !270)
!651 = !DILocation(line: 0, scope: !646, inlinedAt: !652)
!652 = distinct !DILocation(line: 341, column: 20, scope: !644)
!653 = !DILocation(line: 365, column: 5, scope: !646, inlinedAt: !652)
!654 = !DILocation(line: 367, column: 12, scope: !655, inlinedAt: !652)
!655 = distinct !DILexicalBlock(scope: !646, file: !26, line: 367, column: 9)
!656 = !DILocation(line: 367, column: 18, scope: !655, inlinedAt: !652)
!657 = !DILocation(line: 367, column: 18, scope: !655, inlinedAt: !652, atomGroup: 1, atomRank: 2)
!658 = !DILocation(line: 367, column: 18, scope: !655, inlinedAt: !652, atomGroup: 1, atomRank: 1)
!659 = !DILocation(line: 373, column: 12, scope: !660, inlinedAt: !652)
!660 = distinct !DILexicalBlock(scope: !646, file: !26, line: 373, column: 9)
!661 = !DILocation(line: 368, column: 31, scope: !662, inlinedAt: !652)
!662 = distinct !DILexicalBlock(scope: !655, file: !26, line: 367, column: 23)
!663 = !DILocation(line: 368, column: 39, scope: !662, inlinedAt: !652)
!664 = !DILocation(line: 368, column: 9, scope: !662, inlinedAt: !652)
!665 = !DILocation(line: 369, column: 9, scope: !662, inlinedAt: !652)
!666 = !DILocation(line: 370, column: 22, scope: !662, inlinedAt: !652)
!667 = !DILocation(line: 370, column: 9, scope: !662, inlinedAt: !652)
!668 = !DILocation(line: 371, column: 24, scope: !662, inlinedAt: !652)
!669 = !DILocation(line: 371, column: 12, scope: !662, inlinedAt: !652)
!670 = !DILocation(line: 371, column: 18, scope: !662, inlinedAt: !652)
!671 = !DILocation(line: 371, column: 18, scope: !662, inlinedAt: !652, atomGroup: 2, atomRank: 2)
!672 = !DILocation(line: 371, column: 18, scope: !662, inlinedAt: !652, atomGroup: 2, atomRank: 1)
!673 = !DILocation(line: 372, column: 5, scope: !662, inlinedAt: !652)
!674 = !DILocation(line: 373, column: 18, scope: !660, inlinedAt: !652, atomGroup: 3, atomRank: 2)
!675 = !DILocation(line: 373, column: 18, scope: !660, inlinedAt: !652, atomGroup: 3, atomRank: 1)
!676 = !DILocation(line: 378, column: 1, scope: !646, inlinedAt: !652)
!677 = !DILocation(line: 342, column: 20, scope: !644)
!678 = !DILocation(line: 342, column: 20, scope: !644, atomGroup: 75, atomRank: 2)
!679 = !DILocation(line: 343, column: 17, scope: !680, atomGroup: 76, atomRank: 1)
!680 = distinct !DILexicalBlock(scope: !644, file: !26, line: 343, column: 17)
!681 = !DILocation(line: 374, column: 18, scope: !682, inlinedAt: !652, atomGroup: 4, atomRank: 1)
!682 = distinct !DILexicalBlock(scope: !660, file: !26, line: 373, column: 29)
!683 = !DILocation(line: 342, column: 20, scope: !644, atomGroup: 7, atomRank: 2)
!684 = !DILocation(line: 344, column: 22, scope: !685)
!685 = distinct !DILexicalBlock(scope: !680, file: !26, line: 343, column: 23)
!686 = !DILocation(line: 344, column: 28, scope: !685, atomGroup: 9, atomRank: 1)
!687 = !DILocation(line: 345, column: 26, scope: !688)
!688 = distinct !DILexicalBlock(scope: !685, file: !26, line: 345, column: 21)
!689 = !DILocation(line: 345, column: 31, scope: !688, atomGroup: 10, atomRank: 2)
!690 = !DILocation(line: 345, column: 31, scope: !688, atomGroup: 10, atomRank: 1)
!691 = !DILocation(line: 346, column: 21, scope: !692)
!692 = distinct !DILexicalBlock(scope: !688, file: !26, line: 345, column: 37)
!693 = !DILocation(line: 346, column: 34, scope: !692)
!694 = !DILocation(line: 346, column: 45, scope: !692, atomGroup: 11, atomRank: 1)
!695 = !DILocation(line: 347, column: 17, scope: !692)
!696 = !DILocation(line: 348, column: 32, scope: !697)
!697 = distinct !DILexicalBlock(scope: !688, file: !26, line: 347, column: 24)
!698 = !DILocation(line: 348, column: 37, scope: !697, atomGroup: 12, atomRank: 1)
!699 = !DILocation(line: 350, column: 26, scope: !700)
!700 = distinct !DILexicalBlock(scope: !685, file: !26, line: 350, column: 21)
!701 = !DILocation(line: 350, column: 31, scope: !700, atomGroup: 13, atomRank: 2)
!702 = !DILocation(line: 0, scope: !700)
!703 = !DILocation(line: 350, column: 31, scope: !700, atomGroup: 13, atomRank: 1)
!704 = !DILocation(line: 351, column: 21, scope: !705)
!705 = distinct !DILexicalBlock(scope: !700, file: !26, line: 350, column: 37)
!706 = !DILocation(line: 351, column: 34, scope: !705)
!707 = !DILocation(line: 351, column: 45, scope: !705, atomGroup: 14, atomRank: 1)
!708 = !DILocation(line: 352, column: 17, scope: !705)
!709 = !DILocation(line: 353, column: 32, scope: !710)
!710 = distinct !DILexicalBlock(scope: !700, file: !26, line: 352, column: 24)
!711 = !DILocation(line: 353, column: 37, scope: !710, atomGroup: 15, atomRank: 1)
!712 = !DILocation(line: 355, column: 27, scope: !685, atomGroup: 16, atomRank: 1)
!713 = !DILocation(line: 356, column: 27, scope: !685, atomGroup: 17, atomRank: 1)
!714 = !DILocation(line: 357, column: 17, scope: !685)
!715 = !DILocation(line: 357, column: 30, scope: !685)
!716 = !DILocation(line: 357, column: 41, scope: !685)
!717 = !DILocation(line: 357, column: 41, scope: !685, atomGroup: 18, atomRank: 2)
!718 = !DILocation(line: 357, column: 41, scope: !685, atomGroup: 18, atomRank: 1)
!719 = !DILocation(line: 358, column: 13, scope: !685)
!720 = !DILocation(line: 339, column: 18, scope: !637, atomGroup: 3, atomRank: 1)
!721 = !DILocation(line: 339, column: 9, scope: !637, atomGroup: 4, atomRank: 1)
!722 = distinct !{!722, !723, !724}
!723 = !DILocation(line: 339, column: 9, scope: !637)
!724 = !DILocation(line: 359, column: 9, scope: !637)
!725 = !DILocation(line: 361, column: 1, scope: !624, atomGroup: 19, atomRank: 1)
!726 = !DILocation(line: 0, scope: !551)
!727 = !DILocation(line: 497, column: 9, scope: !559)
!728 = !DILocation(line: 497, column: 22, scope: !559)
!729 = !DILocation(line: 497, column: 48, scope: !559)
!730 = !DILocation(line: 497, column: 60, scope: !559, atomGroup: 1, atomRank: 2)
!731 = !DILocation(line: 497, column: 60, scope: !559, atomGroup: 1, atomRank: 1)
!732 = !DILocation(line: 498, column: 38, scope: !565)
!733 = !DILocation(line: 498, column: 25, scope: !565)
!734 = !DILocation(line: 498, column: 9, scope: !565)
!735 = !DILocation(line: 499, column: 9, scope: !565)
!736 = !DILocation(line: 500, column: 5, scope: !565)
!737 = !DILocation(line: 0, scope: !559)
!738 = !DILocation(line: 503, column: 1, scope: !551, atomGroup: 4, atomRank: 1)
!739 = distinct !DISubprogram(name: "EftSpdLine_Stub", scope: !26, file: !26, line: 148, type: !362, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!740 = !DILocation(line: 149, column: 1, scope: !739, atomGroup: 1, atomRank: 1)
!741 = distinct !DISubprogram(name: "EftSpdLine_Draw", scope: !26, file: !26, line: 152, type: !362, scopeLine: 152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!742 = !DILocation(line: 153, column: 5, scope: !741)
!743 = !DILocation(line: 154, column: 21, scope: !741)
!744 = !DILocation(line: 154, column: 34, scope: !741)
!745 = !DILocation(line: 154, column: 20, scope: !741)
!746 = !DILocation(line: 154, column: 5, scope: !741)
!747 = !DILocation(line: 155, column: 5, scope: !741)
!748 = !DILocation(line: 156, column: 5, scope: !741)
!749 = !DILocation(line: 157, column: 5, scope: !741)
!750 = !DILocation(line: 158, column: 1, scope: !741, atomGroup: 1, atomRank: 1)
!751 = !DISubprogram(name: "Vu0Cur_Push", scope: !26, file: !26, line: 50, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!752 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !26, file: !26, line: 51, type: !753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!753 = !DISubroutineType(types: !754)
!754 = !{null, !755}
!755 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !756, size: 64)
!756 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !5, line: 27, baseType: !757)
!757 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !5, line: 25, size: 512, elements: !758)
!758 = !{!759}
!759 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !757, file: !5, line: 26, baseType: !760, size: 512)
!760 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !761)
!761 = !{!454, !454}
!762 = distinct !DISubprogram(name: "EftSpdLine_DrawTrails", scope: !26, file: !26, line: 266, type: !362, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !763, keyInstructions: true)
!763 = !{!764, !765, !767, !768}
!764 = !DILocalVariable(name: "mtx", scope: !762, file: !26, line: 267, type: !756)
!765 = !DILocalVariable(name: "quad", scope: !762, file: !26, line: 268, type: !766)
!766 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 512, elements: !453)
!767 = !DILocalVariable(name: "p", scope: !762, file: !26, line: 269, type: !461)
!768 = !DILocalVariable(name: "inView", scope: !762, file: !26, line: 270, type: !29)
!769 = distinct !DIAssignID()
!770 = !DILocation(line: 0, scope: !762)
!771 = distinct !DIAssignID()
!772 = !DILocation(line: 267, column: 5, scope: !762)
!773 = !DILocation(line: 268, column: 5, scope: !762)
!774 = !DILocation(line: 272, column: 21, scope: !762)
!775 = !DILocation(line: 272, column: 34, scope: !762)
!776 = !DILocation(line: 272, column: 20, scope: !762)
!777 = !DILocation(line: 272, column: 5, scope: !762)
!778 = !DILocation(line: 273, column: 14, scope: !762)
!779 = !DILocation(line: 273, column: 27, scope: !762)
!780 = !DILocation(line: 273, scope: !762, atomGroup: 83, atomRank: 2)
!781 = !DILocation(line: 273, column: 40, scope: !782, atomGroup: 84, atomRank: 1)
!782 = distinct !DILexicalBlock(scope: !762, file: !26, line: 273, column: 5)
!783 = !DILocation(line: 273, column: 5, scope: !762, atomGroup: 85, atomRank: 1)
!784 = !DILocation(line: 274, column: 16, scope: !785)
!785 = distinct !DILexicalBlock(scope: !786, file: !26, line: 274, column: 13)
!786 = distinct !DILexicalBlock(scope: !782, file: !26, line: 273, column: 59)
!787 = !DILocation(line: 274, column: 22, scope: !785)
!788 = !DILocation(line: 274, column: 22, scope: !785, atomGroup: 4, atomRank: 2)
!789 = !DILocation(line: 274, column: 22, scope: !785, atomGroup: 4, atomRank: 1)
!790 = !DILocation(line: 275, column: 47, scope: !791)
!791 = distinct !DILexicalBlock(scope: !785, file: !26, line: 274, column: 27)
!792 = !DILocation(line: 275, column: 22, scope: !791, atomGroup: 5, atomRank: 2)
!793 = !DILocation(line: 276, column: 45, scope: !791)
!794 = !DILocation(line: 276, column: 13, scope: !791)
!795 = !DILocation(line: 277, column: 46, scope: !791)
!796 = !DILocation(line: 277, column: 59, scope: !791)
!797 = !DILocation(line: 277, column: 66, scope: !791)
!798 = !DILocation(line: 277, column: 45, scope: !791)
!799 = !DILocation(line: 277, column: 120, scope: !791)
!800 = !DILocation(line: 277, column: 130, scope: !791)
!801 = !DILocation(line: 277, column: 13, scope: !791)
!802 = !DILocation(line: 279, column: 9, scope: !791)
!803 = !DILocation(line: 273, column: 53, scope: !782)
!804 = !DILocation(line: 273, scope: !762, atomGroup: 1, atomRank: 2)
!805 = !DILocation(line: 273, column: 40, scope: !782, atomGroup: 2, atomRank: 1)
!806 = !DILocation(line: 273, column: 5, scope: !762, atomGroup: 3, atomRank: 1)
!807 = distinct !{!807, !808, !809}
!808 = !DILocation(line: 273, column: 5, scope: !762)
!809 = !DILocation(line: 280, column: 5, scope: !762)
!810 = !DILocation(line: 281, column: 1, scope: !762)
!811 = !DILocation(line: 281, column: 1, scope: !762, atomGroup: 8, atomRank: 1)
!812 = distinct !DISubprogram(name: "EftSpdLine_DrawStreaks", scope: !26, file: !26, line: 381, type: !362, scopeLine: 381, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !813, keyInstructions: true)
!813 = !{!814, !815, !816, !817}
!814 = !DILocalVariable(name: "mtx", scope: !812, file: !26, line: 382, type: !756)
!815 = !DILocalVariable(name: "quad", scope: !812, file: !26, line: 383, type: !766)
!816 = !DILocalVariable(name: "p", scope: !812, file: !26, line: 384, type: !232)
!817 = !DILocalVariable(name: "inView", scope: !812, file: !26, line: 385, type: !29)
!818 = distinct !DIAssignID()
!819 = !DILocation(line: 0, scope: !812)
!820 = distinct !DIAssignID()
!821 = !DILocation(line: 382, column: 5, scope: !812)
!822 = !DILocation(line: 383, column: 5, scope: !812)
!823 = !DILocation(line: 387, column: 9, scope: !824)
!824 = distinct !DILexicalBlock(scope: !812, file: !26, line: 387, column: 9)
!825 = !DILocation(line: 387, column: 22, scope: !824)
!826 = !DILocation(line: 387, column: 31, scope: !824, atomGroup: 1, atomRank: 2)
!827 = !DILocation(line: 387, column: 31, scope: !824, atomGroup: 1, atomRank: 1)
!828 = !DILocation(line: 390, column: 21, scope: !812)
!829 = !DILocation(line: 390, column: 34, scope: !812)
!830 = !DILocation(line: 390, column: 20, scope: !812)
!831 = !DILocation(line: 390, column: 5, scope: !812)
!832 = !DILocation(line: 391, column: 14, scope: !812)
!833 = !DILocation(line: 391, column: 27, scope: !812)
!834 = !DILocation(line: 391, scope: !812, atomGroup: 86, atomRank: 2)
!835 = !DILocation(line: 391, column: 41, scope: !836, atomGroup: 87, atomRank: 1)
!836 = distinct !DILexicalBlock(scope: !812, file: !26, line: 391, column: 5)
!837 = !DILocation(line: 391, column: 5, scope: !812, atomGroup: 88, atomRank: 1)
!838 = !DILocation(line: 392, column: 16, scope: !839)
!839 = distinct !DILexicalBlock(scope: !840, file: !26, line: 392, column: 13)
!840 = distinct !DILexicalBlock(scope: !836, file: !26, line: 391, column: 60)
!841 = !DILocation(line: 392, column: 22, scope: !839)
!842 = !DILocation(line: 392, column: 22, scope: !839, atomGroup: 6, atomRank: 2)
!843 = !DILocation(line: 392, column: 22, scope: !839, atomGroup: 6, atomRank: 1)
!844 = !DILocation(line: 393, column: 47, scope: !845)
!845 = distinct !DILexicalBlock(scope: !839, file: !26, line: 392, column: 27)
!846 = !DILocation(line: 393, column: 22, scope: !845, atomGroup: 7, atomRank: 2)
!847 = !DILocation(line: 394, column: 46, scope: !845)
!848 = !DILocation(line: 394, column: 13, scope: !845)
!849 = !DILocation(line: 395, column: 46, scope: !845)
!850 = !DILocation(line: 395, column: 59, scope: !845)
!851 = !DILocation(line: 395, column: 66, scope: !845)
!852 = !DILocation(line: 395, column: 45, scope: !845)
!853 = !DILocation(line: 395, column: 99, scope: !845)
!854 = !DILocation(line: 395, column: 109, scope: !845)
!855 = !DILocation(line: 395, column: 13, scope: !845)
!856 = !DILocation(line: 396, column: 9, scope: !845)
!857 = !DILocation(line: 391, column: 54, scope: !836)
!858 = !DILocation(line: 391, scope: !812, atomGroup: 3, atomRank: 2)
!859 = !DILocation(line: 391, column: 41, scope: !836, atomGroup: 4, atomRank: 1)
!860 = !DILocation(line: 391, column: 5, scope: !812, atomGroup: 5, atomRank: 1)
!861 = distinct !{!861, !862, !863}
!862 = !DILocation(line: 391, column: 5, scope: !812)
!863 = !DILocation(line: 397, column: 5, scope: !812)
!864 = !DILocation(line: 398, column: 1, scope: !812)
!865 = !DILocation(line: 398, column: 1, scope: !812, atomGroup: 10, atomRank: 1)
!866 = !DISubprogram(name: "Vu0Cur_Pop", scope: !26, file: !26, line: 52, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!867 = distinct !DISubprogram(name: "EftSpdLine_AllocTrail", scope: !26, file: !26, line: 161, type: !868, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !871, keyInstructions: true)
!868 = !DISubroutineType(types: !869)
!869 = !{!870}
!870 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !426, size: 64)
!871 = !{!872, !873}
!872 = !DILocalVariable(name: "p", scope: !867, file: !26, line: 162, type: !461)
!873 = !DILocalVariable(name: "i", scope: !867, file: !26, line: 163, type: !29)
!874 = !DILocation(line: 162, column: 38, scope: !867)
!875 = !DILocation(line: 0, scope: !867)
!876 = !DILocation(line: 166, column: 16, scope: !877)
!877 = distinct !DILexicalBlock(scope: !878, file: !26, line: 166, column: 13)
!878 = distinct !DILexicalBlock(scope: !879, file: !26, line: 165, column: 35)
!879 = distinct !DILexicalBlock(scope: !867, file: !26, line: 165, column: 5)
!880 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 5, atomRank: 2)
!881 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 5, atomRank: 1)
!882 = !DILocation(line: 167, column: 20, scope: !883)
!883 = distinct !DILexicalBlock(scope: !877, file: !26, line: 166, column: 28)
!884 = !DILocation(line: 167, column: 13, scope: !883)
!885 = !DILocation(line: 168, column: 13, scope: !883, atomGroup: 6, atomRank: 1)
!886 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 8, atomRank: 2)
!887 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 91, atomRank: 2)
!888 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 91, atomRank: 1)
!889 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 93, atomRank: 2)
!890 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 96, atomRank: 2)
!891 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 96, atomRank: 1)
!892 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 98, atomRank: 2)
!893 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 101, atomRank: 2)
!894 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 101, atomRank: 1)
!895 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 103, atomRank: 2)
!896 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 106, atomRank: 2)
!897 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 106, atomRank: 1)
!898 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 108, atomRank: 2)
!899 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 111, atomRank: 2)
!900 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 111, atomRank: 1)
!901 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 113, atomRank: 2)
!902 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 116, atomRank: 2)
!903 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 116, atomRank: 1)
!904 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 118, atomRank: 2)
!905 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 121, atomRank: 2)
!906 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 121, atomRank: 1)
!907 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 123, atomRank: 2)
!908 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 126, atomRank: 2)
!909 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 126, atomRank: 1)
!910 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 128, atomRank: 2)
!911 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 131, atomRank: 2)
!912 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 131, atomRank: 1)
!913 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 133, atomRank: 2)
!914 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 136, atomRank: 2)
!915 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 136, atomRank: 1)
!916 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 138, atomRank: 2)
!917 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 141, atomRank: 2)
!918 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 141, atomRank: 1)
!919 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 143, atomRank: 2)
!920 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 146, atomRank: 2)
!921 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 146, atomRank: 1)
!922 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 148, atomRank: 2)
!923 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 151, atomRank: 2)
!924 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 151, atomRank: 1)
!925 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 153, atomRank: 2)
!926 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 156, atomRank: 2)
!927 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 156, atomRank: 1)
!928 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 158, atomRank: 2)
!929 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 161, atomRank: 2)
!930 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 161, atomRank: 1)
!931 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 163, atomRank: 2)
!932 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 166, atomRank: 2)
!933 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 166, atomRank: 1)
!934 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 168, atomRank: 2)
!935 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 171, atomRank: 2)
!936 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 171, atomRank: 1)
!937 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 173, atomRank: 2)
!938 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 176, atomRank: 2)
!939 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 176, atomRank: 1)
!940 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 178, atomRank: 2)
!941 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 181, atomRank: 2)
!942 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 181, atomRank: 1)
!943 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 183, atomRank: 2)
!944 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 186, atomRank: 2)
!945 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 186, atomRank: 1)
!946 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 188, atomRank: 2)
!947 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 191, atomRank: 2)
!948 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 191, atomRank: 1)
!949 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 193, atomRank: 2)
!950 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 196, atomRank: 2)
!951 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 196, atomRank: 1)
!952 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 198, atomRank: 2)
!953 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 201, atomRank: 2)
!954 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 201, atomRank: 1)
!955 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 203, atomRank: 2)
!956 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 206, atomRank: 2)
!957 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 206, atomRank: 1)
!958 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 208, atomRank: 2)
!959 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 211, atomRank: 2)
!960 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 211, atomRank: 1)
!961 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 213, atomRank: 2)
!962 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 216, atomRank: 2)
!963 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 216, atomRank: 1)
!964 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 218, atomRank: 2)
!965 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 221, atomRank: 2)
!966 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 221, atomRank: 1)
!967 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 223, atomRank: 2)
!968 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 226, atomRank: 2)
!969 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 226, atomRank: 1)
!970 = !DILocation(line: 165, column: 31, scope: !879, atomGroup: 228, atomRank: 2)
!971 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 231, atomRank: 2)
!972 = !DILocation(line: 166, column: 22, scope: !877, atomGroup: 231, atomRank: 1)
!973 = !DILocation(line: 172, column: 1, scope: !867, atomGroup: 11, atomRank: 1)
!974 = distinct !DISubprogram(name: "EftSpdLine_AddTrail", scope: !26, file: !26, line: 175, type: !975, scopeLine: 175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !977, keyInstructions: true)
!975 = !DISubroutineType(types: !976)
!976 = !{null, !29, !41, !41}
!977 = !{!978, !979, !980, !981, !982, !983}
!978 = !DILocalVariable(name: "objId", arg: 1, scope: !974, file: !26, line: 175, type: !29)
!979 = !DILocalVariable(name: "pos", arg: 2, scope: !974, file: !26, line: 175, type: !41)
!980 = !DILocalVariable(name: "dir", arg: 3, scope: !974, file: !26, line: 175, type: !41)
!981 = !DILocalVariable(name: "p", scope: !974, file: !26, line: 176, type: !461)
!982 = !DILocalVariable(name: "r", scope: !974, file: !26, line: 177, type: !29)
!983 = !DILocalVariable(name: "last", scope: !984, file: !26, line: 185, type: !461)
!984 = distinct !DILexicalBlock(scope: !985, file: !26, line: 184, column: 16)
!985 = distinct !DILexicalBlock(scope: !986, file: !26, line: 180, column: 13)
!986 = distinct !DILexicalBlock(scope: !987, file: !26, line: 179, column: 17)
!987 = distinct !DILexicalBlock(scope: !974, file: !26, line: 179, column: 9)
!988 = !DILocation(line: 0, scope: !974)
!989 = !DILocation(line: 176, column: 38, scope: !974, atomGroup: 1, atomRank: 3)
!990 = !DILocation(line: 176, column: 38, scope: !974, atomGroup: 1, atomRank: 2)
!991 = !DILocation(line: 179, column: 11, scope: !987, atomGroup: 2, atomRank: 2)
!992 = !DILocation(line: 179, column: 11, scope: !987, atomGroup: 2, atomRank: 1)
!993 = !DILocation(line: 180, column: 13, scope: !985)
!994 = !DILocation(line: 180, column: 26, scope: !985)
!995 = !DILocation(line: 180, column: 36, scope: !985, atomGroup: 3, atomRank: 2)
!996 = !DILocation(line: 180, column: 36, scope: !985, atomGroup: 3, atomRank: 1)
!997 = !DILocation(line: 181, column: 36, scope: !998, atomGroup: 4, atomRank: 1)
!998 = distinct !DILexicalBlock(scope: !985, file: !26, line: 180, column: 42)
!999 = !DILocation(line: 184, column: 9, scope: !998)
!1000 = !DILocation(line: 185, column: 62, scope: !984)
!1001 = !DILocation(line: 185, column: 62, scope: !984, atomGroup: 7, atomRank: 2)
!1002 = !DILocation(line: 0, scope: !984)
!1003 = !DILocation(line: 0, scope: !985)
!1004 = !DILocation(line: 190, column: 13, scope: !1005)
!1005 = distinct !DILexicalBlock(scope: !986, file: !26, line: 190, column: 13)
!1006 = !DILocation(line: 190, column: 26, scope: !1005)
!1007 = !DILocation(line: 190, column: 36, scope: !1005, atomGroup: 10, atomRank: 2)
!1008 = !DILocation(line: 190, column: 36, scope: !1005, atomGroup: 10, atomRank: 1)
!1009 = !DILocation(line: 191, column: 37, scope: !1010)
!1010 = distinct !DILexicalBlock(scope: !1005, file: !26, line: 190, column: 42)
!1011 = !DILocation(line: 191, column: 42, scope: !1010, atomGroup: 11, atomRank: 1)
!1012 = !DILocation(line: 193, column: 9, scope: !986)
!1013 = !DILocation(line: 192, column: 9, scope: !1010)
!1014 = !DILocation(line: 193, column: 22, scope: !986)
!1015 = !DILocation(line: 193, column: 32, scope: !986, atomGroup: 12, atomRank: 1)
!1016 = !DILocation(line: 194, column: 12, scope: !986)
!1017 = !DILocation(line: 194, column: 18, scope: !986, atomGroup: 13, atomRank: 1)
!1018 = !DILocation(line: 195, column: 9, scope: !986)
!1019 = !DILocation(line: 196, column: 23, scope: !986)
!1020 = !DILocation(line: 196, column: 19, scope: !986)
!1021 = !DILocation(line: 196, column: 9, scope: !986)
!1022 = !DILocation(line: 197, column: 23, scope: !986)
!1023 = !DILocation(line: 197, column: 19, scope: !986)
!1024 = !DILocation(line: 197, column: 9, scope: !986)
!1025 = !DILocation(line: 198, column: 13, scope: !986, atomGroup: 14, atomRank: 2)
!1026 = !DILocation(line: 199, column: 21, scope: !986)
!1027 = !DILocation(line: 199, column: 28, scope: !986)
!1028 = !DILocation(line: 199, column: 42, scope: !986)
!1029 = !DILocation(line: 199, column: 58, scope: !986)
!1030 = !DILocation(line: 199, column: 78, scope: !986)
!1031 = !DILocation(line: 199, column: 106, scope: !986)
!1032 = !DILocation(line: 199, column: 75, scope: !986, atomGroup: 15, atomRank: 2)
!1033 = !DILocation(line: 199, column: 12, scope: !986)
!1034 = !DILocation(line: 199, column: 18, scope: !986, atomGroup: 15, atomRank: 1)
!1035 = !DILocation(line: 200, column: 12, scope: !986)
!1036 = !DILocation(line: 200, column: 18, scope: !986, atomGroup: 16, atomRank: 1)
!1037 = !DILocation(line: 201, column: 12, scope: !986)
!1038 = !DILocation(line: 201, column: 17, scope: !986, atomGroup: 17, atomRank: 1)
!1039 = !DILocation(line: 202, column: 12, scope: !986)
!1040 = !DILocation(line: 202, column: 18, scope: !986, atomGroup: 18, atomRank: 1)
!1041 = !DILocation(line: 203, column: 12, scope: !986)
!1042 = !DILocation(line: 203, column: 16, scope: !986, atomGroup: 19, atomRank: 1)
!1043 = !DILocation(line: 204, column: 12, scope: !986)
!1044 = !DILocation(line: 204, column: 18, scope: !986, atomGroup: 20, atomRank: 1)
!1045 = !DILocation(line: 205, column: 9, scope: !986)
!1046 = !DILocation(line: 205, column: 22, scope: !986)
!1047 = !DILocation(line: 205, column: 32, scope: !986)
!1048 = !DILocation(line: 205, column: 32, scope: !986, atomGroup: 21, atomRank: 2)
!1049 = !DILocation(line: 205, column: 32, scope: !986, atomGroup: 21, atomRank: 1)
!1050 = !DILocation(line: 206, column: 5, scope: !986)
!1051 = !DILocation(line: 207, column: 1, scope: !974, atomGroup: 22, atomRank: 1)
!1052 = !DISubprogram(name: "Vec4_Copy", scope: !26, file: !26, line: 35, type: !203, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1053 = !DISubprogram(name: "Battle_GetWork", scope: !26, file: !26, line: 57, type: !1054, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1054 = !DISubroutineType(types: !1055)
!1055 = !{!1056}
!1056 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1057, size: 64)
!1057 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftMBattleWork", file: !26, line: 14, baseType: !1058)
!1058 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftMBattleWork", file: !26, line: 11, size: 53184, elements: !1059)
!1059 = !{!1060, !1064}
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1058, file: !26, line: 12, baseType: !1061, size: 53120)
!1061 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 53120, elements: !1062)
!1062 = !{!1063}
!1063 = !DISubrange(count: 6640)
!1064 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1058, file: !26, line: 13, baseType: !380, size: 64, offset: 53120)
!1065 = distinct !DISubprogram(name: "EftSpdLine_StepTrail", scope: !26, file: !26, line: 242, type: !1066, scopeLine: 242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1068, keyInstructions: true)
!1066 = !DISubroutineType(types: !1067)
!1067 = !{!29, !870}
!1068 = !{!1069, !1070, !1071, !1072, !1073, !1074, !1078, !1079, !1080, !1082, !1083}
!1069 = !DILocalVariable(name: "p", arg: 1, scope: !1065, file: !26, line: 242, type: !870)
!1070 = !DILocalVariable(name: "tmp", scope: !1065, file: !26, line: 243, type: !4)
!1071 = !DILocalVariable(name: "move", scope: !1065, file: !26, line: 244, type: !4)
!1072 = !DILocalVariable(name: "unit", scope: !1065, file: !26, line: 245, type: !13)
!1073 = !DILocalVariable(name: "r", scope: !1065, file: !26, line: 246, type: !29)
!1074 = !DILocalVariable(name: "__r2l23", scope: !1075, file: !26, line: 251, type: !9)
!1075 = distinct !DILexicalBlock(scope: !1076, file: !26, line: 251, column: 10)
!1076 = distinct !DILexicalBlock(scope: !1077, file: !26, line: 248, column: 23)
!1077 = distinct !DILexicalBlock(scope: !1065, file: !26, line: 248, column: 9)
!1078 = !DILocalVariable(name: "__r2l24", scope: !1075, file: !26, line: 251, type: !31)
!1079 = !DILocalVariable(name: "__r2l25", scope: !1075, file: !26, line: 251, type: !31)
!1080 = !DILocalVariable(name: "__r2l26", scope: !1081, file: !26, line: 254, type: !9)
!1081 = distinct !DILexicalBlock(scope: !1076, file: !26, line: 254, column: 10)
!1082 = !DILocalVariable(name: "__r2l27", scope: !1081, file: !26, line: 254, type: !31)
!1083 = !DILocalVariable(name: "__r2l28", scope: !1081, file: !26, line: 254, type: !31)
!1084 = distinct !DIAssignID()
!1085 = !DILocation(line: 0, scope: !1065)
!1086 = distinct !DIAssignID()
!1087 = !DILocation(line: 243, column: 5, scope: !1065)
!1088 = !DILocation(line: 244, column: 5, scope: !1065)
!1089 = !DILocation(line: 248, column: 12, scope: !1077)
!1090 = !DILocation(line: 248, column: 18, scope: !1077)
!1091 = !DILocation(line: 248, column: 18, scope: !1077, atomGroup: 1, atomRank: 2)
!1092 = !DILocation(line: 248, column: 18, scope: !1077, atomGroup: 1, atomRank: 1)
!1093 = !DILocation(line: 258, column: 12, scope: !1094)
!1094 = distinct !DILexicalBlock(scope: !1065, file: !26, line: 258, column: 9)
!1095 = !DILocation(line: 250, column: 36, scope: !1076)
!1096 = !DILocation(line: 250, column: 9, scope: !1076)
!1097 = !DILocation(line: 251, column: 59, scope: !1075)
!1098 = !DILocation(line: 251, column: 35, scope: !1075)
!1099 = !DILocation(line: 251, column: 66, scope: !1075)
!1100 = !DILocation(line: 251, column: 73, scope: !1075, atomGroup: 3, atomRank: 2)
!1101 = !DILocation(line: 0, scope: !1075)
!1102 = !DILocation(line: 251, column: 152, scope: !1075)
!1103 = !DILocation(line: 252, column: 9, scope: !1076)
!1104 = !DILocation(line: 253, column: 13, scope: !1076, atomGroup: 6, atomRank: 2)
!1105 = !DILocation(line: 254, column: 38, scope: !1081)
!1106 = !DILocation(line: 254, column: 45, scope: !1081)
!1107 = !DILocation(line: 254, column: 59, scope: !1081)
!1108 = !DILocation(line: 254, column: 75, scope: !1081)
!1109 = !DILocation(line: 254, column: 119, scope: !1081)
!1110 = !DILocation(line: 254, column: 95, scope: !1081)
!1111 = !DILocation(line: 254, column: 35, scope: !1081, atomGroup: 7, atomRank: 2)
!1112 = !DILocation(line: 0, scope: !1081)
!1113 = !DILocation(line: 254, column: 198, scope: !1081)
!1114 = !DILocation(line: 255, column: 22, scope: !1076)
!1115 = !DILocation(line: 255, column: 9, scope: !1076)
!1116 = !DILocation(line: 256, column: 12, scope: !1076)
!1117 = !DILocation(line: 256, column: 17, scope: !1076)
!1118 = !DILocation(line: 256, column: 17, scope: !1076, atomGroup: 10, atomRank: 2)
!1119 = !DILocation(line: 256, column: 17, scope: !1076, atomGroup: 10, atomRank: 1)
!1120 = !DILocation(line: 257, column: 5, scope: !1076)
!1121 = !DILocation(line: 258, column: 17, scope: !1094, atomGroup: 11, atomRank: 2)
!1122 = !DILocation(line: 258, column: 17, scope: !1094, atomGroup: 11, atomRank: 1)
!1123 = !DILocation(line: 259, column: 17, scope: !1124, atomGroup: 12, atomRank: 1)
!1124 = distinct !DILexicalBlock(scope: !1094, file: !26, line: 258, column: 28)
!1125 = !DILocation(line: 260, column: 9, scope: !1124, atomGroup: 13, atomRank: 1)
!1126 = !DILocation(line: 263, column: 1, scope: !1065)
!1127 = !DILocation(line: 263, column: 1, scope: !1065, atomGroup: 15, atomRank: 1)
!1128 = !DISubprogram(name: "BtlCharApi_GetFrameMove", scope: !26, file: !26, line: 66, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1129 = !DISubroutineType(types: !1130)
!1130 = !{null, !29, !31}
!1131 = !DISubprogram(name: "Mtx_Copy", scope: !26, file: !26, line: 48, type: !1132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1132 = !DISubroutineType(types: !1133)
!1133 = !{null, !755, !755}
!1134 = !DISubprogram(name: "BtlScene_IsCharInView", scope: !26, file: !26, line: 62, type: !1135, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1135 = !DISubroutineType(types: !1136)
!1136 = !{!29, !29}
!1137 = distinct !DISubprogram(name: "EftSpdLine_BuildTrailQuad", scope: !26, file: !26, line: 401, type: !1138, scopeLine: 401, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1140, keyInstructions: true)
!1138 = !DISubroutineType(types: !1139)
!1139 = !{null, !31, !870}
!1140 = !{!1141, !1142, !1143, !1144, !1145, !1146, !1147, !1148, !1149, !1150}
!1141 = !DILocalVariable(name: "out", arg: 1, scope: !1137, file: !26, line: 401, type: !31)
!1142 = !DILocalVariable(name: "p", arg: 2, scope: !1137, file: !26, line: 401, type: !870)
!1143 = !DILocalVariable(name: "eye", scope: !1137, file: !26, line: 402, type: !4)
!1144 = !DILocalVariable(name: "toEye", scope: !1137, file: !26, line: 403, type: !4)
!1145 = !DILocalVariable(name: "side", scope: !1137, file: !26, line: 404, type: !4)
!1146 = !DILocalVariable(name: "inv", scope: !1137, file: !26, line: 405, type: !756)
!1147 = !DILocalVariable(name: "first", scope: !1137, file: !26, line: 406, type: !3)
!1148 = !DILocalVariable(name: "out1", scope: !1137, file: !26, line: 407, type: !3)
!1149 = !DILocalVariable(name: "dir", scope: !1137, file: !26, line: 408, type: !3)
!1150 = !DILocalVariable(name: "out3", scope: !1137, file: !26, line: 409, type: !3)
!1151 = distinct !DIAssignID()
!1152 = !DILocation(line: 0, scope: !1137)
!1153 = distinct !DIAssignID()
!1154 = distinct !DIAssignID()
!1155 = distinct !DIAssignID()
!1156 = !DILocation(line: 402, column: 5, scope: !1137)
!1157 = !DILocation(line: 403, column: 5, scope: !1137)
!1158 = !DILocation(line: 404, column: 5, scope: !1137)
!1159 = !DILocation(line: 405, column: 5, scope: !1137)
!1160 = !DILocation(line: 406, column: 39, scope: !1137, atomGroup: 1, atomRank: 3)
!1161 = !DILocation(line: 407, column: 35, scope: !1137, atomGroup: 2, atomRank: 3)
!1162 = !DILocation(line: 407, column: 34, scope: !1137, atomGroup: 2, atomRank: 2)
!1163 = !DILocation(line: 408, column: 37, scope: !1137, atomGroup: 3, atomRank: 3)
!1164 = !DILocation(line: 409, column: 35, scope: !1137, atomGroup: 4, atomRank: 3)
!1165 = !DILocation(line: 409, column: 34, scope: !1137, atomGroup: 4, atomRank: 2)
!1166 = !DILocation(line: 411, column: 26, scope: !1137)
!1167 = !DILocation(line: 411, column: 39, scope: !1137)
!1168 = !DILocation(line: 411, column: 25, scope: !1137)
!1169 = !DILocation(line: 411, column: 5, scope: !1137)
!1170 = !DILocation(line: 412, column: 45, scope: !1137)
!1171 = !DILocation(line: 412, column: 5, scope: !1137)
!1172 = !DILocation(line: 413, column: 5, scope: !1137)
!1173 = !DILocation(line: 414, column: 5, scope: !1137)
!1174 = !DILocation(line: 415, column: 5, scope: !1137)
!1175 = !DILocation(line: 416, column: 5, scope: !1137)
!1176 = !DILocation(line: 417, column: 33, scope: !1137)
!1177 = !DILocation(line: 417, column: 5, scope: !1137)
!1178 = !DILocation(line: 418, column: 5, scope: !1137)
!1179 = !DILocation(line: 419, column: 5, scope: !1137)
!1180 = !DILocation(line: 420, column: 11, scope: !1137)
!1181 = !DILocation(line: 420, column: 13, scope: !1137, atomGroup: 5, atomRank: 1)
!1182 = !DILocation(line: 421, column: 10, scope: !1137)
!1183 = !DILocation(line: 421, column: 12, scope: !1137, atomGroup: 6, atomRank: 1)
!1184 = !DILocation(line: 422, column: 5, scope: !1137)
!1185 = !DILocation(line: 423, column: 5, scope: !1137)
!1186 = !DILocation(line: 424, column: 5, scope: !1137)
!1187 = !DILocation(line: 425, column: 5, scope: !1137)
!1188 = !DILocation(line: 426, column: 33, scope: !1137)
!1189 = !DILocation(line: 426, column: 5, scope: !1137)
!1190 = !DILocation(line: 427, column: 15, scope: !1137)
!1191 = !DILocation(line: 427, column: 5, scope: !1137)
!1192 = !DILocation(line: 428, column: 5, scope: !1137)
!1193 = !DILocation(line: 429, column: 11, scope: !1137)
!1194 = !DILocation(line: 429, column: 13, scope: !1137, atomGroup: 7, atomRank: 1)
!1195 = !DILocation(line: 430, column: 12, scope: !1137)
!1196 = !DILocation(line: 430, column: 14, scope: !1137, atomGroup: 8, atomRank: 1)
!1197 = !DILocation(line: 431, column: 1, scope: !1137)
!1198 = !DILocation(line: 431, column: 1, scope: !1137, atomGroup: 9, atomRank: 1)
!1199 = distinct !DISubprogram(name: "EftSpdLine_DrawQuad", scope: !26, file: !26, line: 467, type: !1200, scopeLine: 467, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1202, keyInstructions: true)
!1200 = !DISubroutineType(types: !1201)
!1201 = !{null, !31, !755, !413, !13, !13, !13, !13, !246, !29}
!1202 = !{!1203, !1204, !1205, !1206, !1207, !1208, !1209, !1210, !1211, !1212, !1217, !1218, !1219, !1220}
!1203 = !DILocalVariable(name: "quad", arg: 1, scope: !1199, file: !26, line: 467, type: !31)
!1204 = !DILocalVariable(name: "mtx", arg: 2, scope: !1199, file: !26, line: 467, type: !755)
!1205 = !DILocalVariable(name: "tex", arg: 3, scope: !1199, file: !26, line: 467, type: !413)
!1206 = !DILocalVariable(name: "r", arg: 4, scope: !1199, file: !26, line: 467, type: !13)
!1207 = !DILocalVariable(name: "g", arg: 5, scope: !1199, file: !26, line: 467, type: !13)
!1208 = !DILocalVariable(name: "b", arg: 6, scope: !1199, file: !26, line: 467, type: !13)
!1209 = !DILocalVariable(name: "a", arg: 7, scope: !1199, file: !26, line: 467, type: !13)
!1210 = !DILocalVariable(name: "blend", arg: 8, scope: !1199, file: !26, line: 467, type: !246)
!1211 = !DILocalVariable(name: "inView", arg: 9, scope: !1199, file: !26, line: 467, type: !29)
!1212 = !DILocalVariable(name: "prim", scope: !1199, file: !26, line: 468, type: !1213)
!1213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 3456, elements: !1214)
!1214 = !{!1215, !1216}
!1215 = !DISubrange(count: 9)
!1216 = !DISubrange(count: 48)
!1217 = !DILocalVariable(name: "pos", scope: !1199, file: !26, line: 469, type: !766)
!1218 = !DILocalVariable(name: "uv", scope: !1199, file: !26, line: 470, type: !766)
!1219 = !DILocalVariable(name: "col", scope: !1199, file: !26, line: 471, type: !766)
!1220 = !DILocalVariable(name: "i", scope: !1199, file: !26, line: 472, type: !29)
!1221 = distinct !DIAssignID()
!1222 = !DILocation(line: 0, scope: !1199)
!1223 = distinct !DIAssignID()
!1224 = distinct !DIAssignID()
!1225 = distinct !DIAssignID()
!1226 = !DILocation(line: 468, column: 5, scope: !1199)
!1227 = !DILocation(line: 469, column: 5, scope: !1199)
!1228 = !DILocation(line: 470, column: 5, scope: !1199)
!1229 = !DILocation(line: 471, column: 5, scope: !1199)
!1230 = !DILocation(line: 474, column: 5, scope: !1199)
!1231 = !DILocation(line: 475, column: 16, scope: !1199)
!1232 = !DILocation(line: 475, column: 25, scope: !1199)
!1233 = !DILocation(line: 475, column: 5, scope: !1199)
!1234 = !DILocation(line: 476, column: 16, scope: !1199)
!1235 = !DILocation(line: 476, column: 25, scope: !1199)
!1236 = !DILocation(line: 476, column: 5, scope: !1199)
!1237 = !DILocation(line: 477, column: 16, scope: !1199)
!1238 = !DILocation(line: 477, column: 25, scope: !1199)
!1239 = !DILocation(line: 477, column: 5, scope: !1199)
!1240 = !DILocation(line: 478, column: 5, scope: !1199)
!1241 = !DILocation(line: 479, column: 15, scope: !1199)
!1242 = !DILocation(line: 479, column: 5, scope: !1199)
!1243 = !DILocation(line: 480, column: 15, scope: !1199)
!1244 = !DILocation(line: 480, column: 5, scope: !1199)
!1245 = !DILocation(line: 481, column: 15, scope: !1199)
!1246 = !DILocation(line: 481, column: 5, scope: !1199)
!1247 = !DILocation(line: 482, column: 5, scope: !1199)
!1248 = !DILocation(line: 483, column: 15, scope: !1199)
!1249 = !DILocation(line: 483, column: 5, scope: !1199)
!1250 = !DILocation(line: 484, column: 15, scope: !1199)
!1251 = !DILocation(line: 484, column: 5, scope: !1199)
!1252 = !DILocation(line: 485, column: 15, scope: !1199)
!1253 = !DILocation(line: 485, column: 5, scope: !1199)
!1254 = !DILocation(line: 486, column: 5, scope: !1199)
!1255 = !DILocation(line: 488, column: 9, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1257, file: !26, line: 487, column: 29)
!1257 = distinct !DILexicalBlock(scope: !1199, file: !26, line: 487, column: 5)
!1258 = !DILocation(line: 489, column: 9, scope: !1256)
!1259 = !DILocation(line: 490, column: 9, scope: !1256)
!1260 = !DILocation(line: 491, column: 69, scope: !1256)
!1261 = !DILocation(line: 491, column: 9, scope: !1256)
!1262 = !DILocation(line: 493, column: 1, scope: !1199)
!1263 = !DILocation(line: 493, column: 1, scope: !1199, atomGroup: 6, atomRank: 1)
!1264 = !DILocation(line: 285, column: 39, scope: !267)
!1265 = !DILocation(line: 285, column: 52, scope: !267)
!1266 = !DILocation(line: 0, scope: !267)
!1267 = !DILocation(line: 288, column: 5, scope: !267, atomGroup: 70, atomRank: 1)
!1268 = !DILocation(line: 289, column: 16, scope: !279)
!1269 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 5, atomRank: 2)
!1270 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 5, atomRank: 1)
!1271 = !DILocation(line: 290, column: 20, scope: !285)
!1272 = !DILocation(line: 290, column: 13, scope: !285)
!1273 = !DILocation(line: 291, column: 13, scope: !285, atomGroup: 6, atomRank: 1)
!1274 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 320, atomRank: 2)
!1275 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 320, atomRank: 1)
!1276 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 325, atomRank: 2)
!1277 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 325, atomRank: 1)
!1278 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 330, atomRank: 2)
!1279 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 330, atomRank: 1)
!1280 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 335, atomRank: 2)
!1281 = !DILocation(line: 289, column: 22, scope: !279, atomGroup: 335, atomRank: 1)
!1282 = !DILocation(line: 288, column: 26, scope: !281, atomGroup: 336, atomRank: 2)
!1283 = !DILocation(line: 288, column: 31, scope: !281, atomGroup: 337, atomRank: 2)
!1284 = !DILocation(line: 288, column: 19, scope: !281, atomGroup: 338, atomRank: 1)
!1285 = !DILocation(line: 288, column: 5, scope: !267, atomGroup: 339, atomRank: 1)
!1286 = distinct !{!1286, !1287, !1288}
!1287 = !DILocation(line: 288, column: 5, scope: !267)
!1288 = !DILocation(line: 293, column: 5, scope: !267)
!1289 = !DILocation(line: 295, column: 1, scope: !267, atomGroup: 11, atomRank: 1)
!1290 = distinct !DIAssignID()
!1291 = !DILocation(line: 0, scope: !646)
!1292 = !DILocation(line: 365, column: 5, scope: !646)
!1293 = !DILocation(line: 367, column: 12, scope: !655)
!1294 = !DILocation(line: 367, column: 18, scope: !655)
!1295 = !DILocation(line: 367, column: 18, scope: !655, atomGroup: 1, atomRank: 2)
!1296 = !DILocation(line: 367, column: 18, scope: !655, atomGroup: 1, atomRank: 1)
!1297 = !DILocation(line: 373, column: 12, scope: !660)
!1298 = !DILocation(line: 368, column: 31, scope: !662)
!1299 = !DILocation(line: 368, column: 39, scope: !662)
!1300 = !DILocation(line: 368, column: 9, scope: !662)
!1301 = !DILocation(line: 369, column: 9, scope: !662)
!1302 = !DILocation(line: 370, column: 22, scope: !662)
!1303 = !DILocation(line: 370, column: 9, scope: !662)
!1304 = !DILocation(line: 371, column: 24, scope: !662)
!1305 = !DILocation(line: 371, column: 12, scope: !662)
!1306 = !DILocation(line: 371, column: 18, scope: !662)
!1307 = !DILocation(line: 371, column: 18, scope: !662, atomGroup: 2, atomRank: 2)
!1308 = !DILocation(line: 371, column: 18, scope: !662, atomGroup: 2, atomRank: 1)
!1309 = !DILocation(line: 372, column: 5, scope: !662)
!1310 = !DILocation(line: 373, column: 18, scope: !660, atomGroup: 3, atomRank: 2)
!1311 = !DILocation(line: 373, column: 18, scope: !660, atomGroup: 3, atomRank: 1)
!1312 = !DILocation(line: 374, column: 18, scope: !682, atomGroup: 4, atomRank: 1)
!1313 = !DILocation(line: 375, column: 9, scope: !682, atomGroup: 5, atomRank: 1)
!1314 = !DILocation(line: 378, column: 1, scope: !646)
!1315 = !DILocation(line: 378, column: 1, scope: !646, atomGroup: 7, atomRank: 1)
!1316 = distinct !DISubprogram(name: "EftSpdLine_BuildStreakQuad", scope: !26, file: !26, line: 434, type: !1317, scopeLine: 434, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1319, keyInstructions: true)
!1317 = !DISubroutineType(types: !1318)
!1318 = !{null, !31, !270}
!1319 = !{!1320, !1321, !1322, !1323, !1324, !1325, !1326, !1327, !1328, !1329}
!1320 = !DILocalVariable(name: "out", arg: 1, scope: !1316, file: !26, line: 434, type: !31)
!1321 = !DILocalVariable(name: "p", arg: 2, scope: !1316, file: !26, line: 434, type: !270)
!1322 = !DILocalVariable(name: "eye", scope: !1316, file: !26, line: 435, type: !4)
!1323 = !DILocalVariable(name: "toEye", scope: !1316, file: !26, line: 436, type: !4)
!1324 = !DILocalVariable(name: "side", scope: !1316, file: !26, line: 437, type: !4)
!1325 = !DILocalVariable(name: "inv", scope: !1316, file: !26, line: 438, type: !756)
!1326 = !DILocalVariable(name: "second", scope: !1316, file: !26, line: 439, type: !3)
!1327 = !DILocalVariable(name: "out1", scope: !1316, file: !26, line: 440, type: !3)
!1328 = !DILocalVariable(name: "out3", scope: !1316, file: !26, line: 441, type: !3)
!1329 = !DILocalVariable(name: "dir", scope: !1316, file: !26, line: 442, type: !3)
!1330 = distinct !DIAssignID()
!1331 = !DILocation(line: 0, scope: !1316)
!1332 = distinct !DIAssignID()
!1333 = distinct !DIAssignID()
!1334 = distinct !DIAssignID()
!1335 = !DILocation(line: 435, column: 5, scope: !1316)
!1336 = !DILocation(line: 436, column: 5, scope: !1316)
!1337 = !DILocation(line: 437, column: 5, scope: !1316)
!1338 = !DILocation(line: 438, column: 5, scope: !1316)
!1339 = !DILocation(line: 439, column: 40, scope: !1316, atomGroup: 1, atomRank: 3)
!1340 = !DILocation(line: 440, column: 35, scope: !1316, atomGroup: 2, atomRank: 3)
!1341 = !DILocation(line: 440, column: 34, scope: !1316, atomGroup: 2, atomRank: 2)
!1342 = !DILocation(line: 441, column: 35, scope: !1316, atomGroup: 3, atomRank: 3)
!1343 = !DILocation(line: 441, column: 34, scope: !1316, atomGroup: 3, atomRank: 2)
!1344 = !DILocation(line: 442, column: 37, scope: !1316, atomGroup: 4, atomRank: 3)
!1345 = !DILocation(line: 444, column: 26, scope: !1316)
!1346 = !DILocation(line: 444, column: 39, scope: !1316)
!1347 = !DILocation(line: 444, column: 25, scope: !1316)
!1348 = !DILocation(line: 444, column: 5, scope: !1316)
!1349 = !DILocation(line: 445, column: 45, scope: !1316)
!1350 = !DILocation(line: 445, column: 5, scope: !1316)
!1351 = !DILocation(line: 446, column: 5, scope: !1316)
!1352 = !DILocation(line: 447, column: 5, scope: !1316)
!1353 = !DILocation(line: 448, column: 5, scope: !1316)
!1354 = !DILocation(line: 449, column: 5, scope: !1316)
!1355 = !DILocation(line: 450, column: 33, scope: !1316)
!1356 = !DILocation(line: 450, column: 39, scope: !1316)
!1357 = !DILocation(line: 450, column: 5, scope: !1316)
!1358 = !DILocation(line: 451, column: 5, scope: !1316)
!1359 = !DILocation(line: 452, column: 5, scope: !1316)
!1360 = !DILocation(line: 453, column: 11, scope: !1316)
!1361 = !DILocation(line: 453, column: 13, scope: !1316, atomGroup: 5, atomRank: 1)
!1362 = !DILocation(line: 454, column: 10, scope: !1316)
!1363 = !DILocation(line: 454, column: 12, scope: !1316, atomGroup: 6, atomRank: 1)
!1364 = !DILocation(line: 455, column: 5, scope: !1316)
!1365 = !DILocation(line: 456, column: 5, scope: !1316)
!1366 = !DILocation(line: 457, column: 5, scope: !1316)
!1367 = !DILocation(line: 458, column: 5, scope: !1316)
!1368 = !DILocation(line: 459, column: 33, scope: !1316)
!1369 = !DILocation(line: 459, column: 39, scope: !1316)
!1370 = !DILocation(line: 459, column: 5, scope: !1316)
!1371 = !DILocation(line: 460, column: 15, scope: !1316)
!1372 = !DILocation(line: 460, column: 5, scope: !1316)
!1373 = !DILocation(line: 461, column: 5, scope: !1316)
!1374 = !DILocation(line: 462, column: 11, scope: !1316)
!1375 = !DILocation(line: 462, column: 13, scope: !1316, atomGroup: 7, atomRank: 1)
!1376 = !DILocation(line: 463, column: 12, scope: !1316)
!1377 = !DILocation(line: 463, column: 14, scope: !1316, atomGroup: 8, atomRank: 1)
!1378 = !DILocation(line: 464, column: 1, scope: !1316)
!1379 = !DILocation(line: 464, column: 1, scope: !1316, atomGroup: 9, atomRank: 1)
!1380 = !DISubprogram(name: "Mtx_InverseRT", scope: !26, file: !26, line: 49, type: !1132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1381 = !DISubprogram(name: "Vec4_Set", scope: !26, file: !26, line: 33, type: !1382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1382 = !DISubroutineType(types: !1383)
!1383 = !{null, !31, !13, !13, !13, !13}
!1384 = !DISubprogram(name: "ClipVtx_Set", scope: !26, file: !26, line: 53, type: !1385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1385 = !DISubroutineType(types: !1386)
!1386 = !{null, !403, !31, !31, !31}
!1387 = !DISubprogram(name: "EftGfx_DrawPolyAvgZFront", scope: !26, file: !26, line: 54, type: !1388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1388 = !DISubroutineType(types: !1389)
!1389 = !{null, !403, !29, !29, !29, !29, !29, !380, !29}
!1390 = !DISubprogram(name: "EftTexSet_Keep4", scope: !26, file: !26, line: 56, type: !1391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1391 = !DISubroutineType(types: !1392)
!1392 = !{null, !413, !29, !29}
!1393 = distinct !DISubprogram(name: "EftAura_GetSparkDir", scope: !26, file: !26, line: 511, type: !1394, scopeLine: 511, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1396, keyInstructions: true)
!1394 = !DISubroutineType(types: !1395)
!1395 = !{null, !31, !29}
!1396 = !{!1397, !1398, !1399, !1400, !1402, !1403, !1404, !1405}
!1397 = !DILocalVariable(name: "out", arg: 1, scope: !1393, file: !26, line: 511, type: !31)
!1398 = !DILocalVariable(name: "objId", arg: 2, scope: !1393, file: !26, line: 511, type: !29)
!1399 = !DILocalVariable(name: "vel", scope: !1393, file: !26, line: 512, type: !4)
!1400 = !DILocalVariable(name: "__r2l29", scope: !1401, file: !26, line: 516, type: !9)
!1401 = distinct !DILexicalBlock(scope: !1393, file: !26, line: 516, column: 6)
!1402 = !DILocalVariable(name: "__r2l30", scope: !1401, file: !26, line: 516, type: !9)
!1403 = !DILocalVariable(name: "__r2l31", scope: !1401, file: !26, line: 516, type: !9)
!1404 = !DILocalVariable(name: "__r2l32", scope: !1401, file: !26, line: 516, type: !9)
!1405 = !DILocalVariable(name: "__r2l33", scope: !1401, file: !26, line: 516, type: !31)
!1406 = distinct !DIAssignID()
!1407 = !DILocation(line: 0, scope: !1393)
!1408 = !DILocation(line: 512, column: 5, scope: !1393)
!1409 = !DILocation(line: 514, column: 5, scope: !1393)
!1410 = !DILocation(line: 515, column: 28, scope: !1393)
!1411 = !DILocation(line: 515, column: 41, scope: !1393)
!1412 = !DILocation(line: 515, column: 5, scope: !1393)
!1413 = !DILocation(line: 0, scope: !1401)
!1414 = !DILocation(line: 516, column: 75, scope: !1401)
!1415 = !DILocation(line: 516, column: 70, scope: !1401, atomGroup: 2, atomRank: 2)
!1416 = !DILocation(line: 516, column: 102, scope: !1401)
!1417 = !DILocation(line: 516, column: 115, scope: !1401)
!1418 = !DILocation(line: 516, column: 133, scope: !1401)
!1419 = !DILocation(line: 516, column: 128, scope: !1401)
!1420 = !DILocation(line: 516, column: 145, scope: !1401)
!1421 = !DILocation(line: 516, column: 125, scope: !1401, atomGroup: 3, atomRank: 2)
!1422 = !DILocation(line: 516, column: 190, scope: !1401)
!1423 = !DILocation(line: 516, column: 185, scope: !1401, atomGroup: 4, atomRank: 2)
!1424 = !DILocation(line: 516, column: 223, scope: !1401)
!1425 = !DILocation(line: 517, column: 5, scope: !1393)
!1426 = !DILocation(line: 518, column: 1, scope: !1393)
!1427 = !DILocation(line: 518, column: 1, scope: !1393, atomGroup: 6, atomRank: 1)
!1428 = !DISubprogram(name: "BtlCharApi_GetVelocity", scope: !26, file: !26, line: 67, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1429 = distinct !DISubprogram(name: "EftAura_GetSparkDirAlt", scope: !26, file: !26, line: 521, type: !1394, scopeLine: 521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1430, keyInstructions: true)
!1430 = !{!1431, !1432, !1433, !1434, !1435, !1439, !1440, !1441, !1442, !1446, !1447, !1448, !1449, !1452, !1453, !1454}
!1431 = !DILocalVariable(name: "out", arg: 1, scope: !1429, file: !26, line: 521, type: !31)
!1432 = !DILocalVariable(name: "objId", arg: 2, scope: !1429, file: !26, line: 521, type: !29)
!1433 = !DILocalVariable(name: "vel", scope: !1429, file: !26, line: 522, type: !4)
!1434 = !DILocalVariable(name: "kind", scope: !1429, file: !26, line: 523, type: !29)
!1435 = !DILocalVariable(name: "__r2l34", scope: !1436, file: !26, line: 529, type: !9)
!1436 = distinct !DILexicalBlock(scope: !1437, file: !26, line: 529, column: 10)
!1437 = distinct !DILexicalBlock(scope: !1438, file: !26, line: 528, column: 20)
!1438 = distinct !DILexicalBlock(scope: !1429, file: !26, line: 528, column: 9)
!1439 = !DILocalVariable(name: "__r2l35", scope: !1436, file: !26, line: 529, type: !9)
!1440 = !DILocalVariable(name: "__r2l36", scope: !1436, file: !26, line: 529, type: !9)
!1441 = !DILocalVariable(name: "__r2l37", scope: !1436, file: !26, line: 529, type: !31)
!1442 = !DILocalVariable(name: "__r2l38", scope: !1443, file: !26, line: 531, type: !9)
!1443 = distinct !DILexicalBlock(scope: !1444, file: !26, line: 531, column: 10)
!1444 = distinct !DILexicalBlock(scope: !1445, file: !26, line: 530, column: 27)
!1445 = distinct !DILexicalBlock(scope: !1438, file: !26, line: 530, column: 16)
!1446 = !DILocalVariable(name: "__r2l39", scope: !1443, file: !26, line: 531, type: !9)
!1447 = !DILocalVariable(name: "__r2l40", scope: !1443, file: !26, line: 531, type: !9)
!1448 = !DILocalVariable(name: "__r2l41", scope: !1443, file: !26, line: 531, type: !31)
!1449 = !DILocalVariable(name: "__r2l42", scope: !1450, file: !26, line: 533, type: !9)
!1450 = distinct !DILexicalBlock(scope: !1451, file: !26, line: 533, column: 10)
!1451 = distinct !DILexicalBlock(scope: !1445, file: !26, line: 532, column: 12)
!1452 = !DILocalVariable(name: "__r2l43", scope: !1450, file: !26, line: 533, type: !9)
!1453 = !DILocalVariable(name: "__r2l44", scope: !1450, file: !26, line: 533, type: !9)
!1454 = !DILocalVariable(name: "__r2l45", scope: !1450, file: !26, line: 533, type: !31)
!1455 = distinct !DIAssignID()
!1456 = !DILocation(line: 0, scope: !1429)
!1457 = !DILocation(line: 522, column: 5, scope: !1429)
!1458 = !DILocation(line: 525, column: 5, scope: !1429)
!1459 = !DILocation(line: 526, column: 28, scope: !1429)
!1460 = !DILocation(line: 526, column: 41, scope: !1429)
!1461 = !DILocation(line: 526, column: 5, scope: !1429)
!1462 = !DILocation(line: 527, column: 12, scope: !1429, atomGroup: 1, atomRank: 2)
!1463 = !DILocation(line: 528, column: 14, scope: !1438, atomGroup: 2, atomRank: 1)
!1464 = !DILocation(line: 0, scope: !1436)
!1465 = !DILocation(line: 529, column: 83, scope: !1436)
!1466 = !DILocation(line: 529, column: 81, scope: !1436, atomGroup: 4, atomRank: 2)
!1467 = !DILocation(line: 529, column: 177, scope: !1436)
!1468 = !DILocation(line: 530, column: 5, scope: !1437)
!1469 = !DILocation(line: 0, scope: !1443)
!1470 = !DILocation(line: 531, column: 86, scope: !1443)
!1471 = !DILocation(line: 531, column: 84, scope: !1443, atomGroup: 9, atomRank: 2)
!1472 = !DILocation(line: 531, column: 180, scope: !1443)
!1473 = !DILocation(line: 532, column: 5, scope: !1444)
!1474 = !DILocation(line: 533, column: 40, scope: !1450)
!1475 = !DILocation(line: 533, column: 35, scope: !1450, atomGroup: 12, atomRank: 2)
!1476 = !DILocation(line: 0, scope: !1450)
!1477 = !DILocation(line: 533, column: 67, scope: !1450)
!1478 = !DILocation(line: 533, column: 80, scope: !1450)
!1479 = !DILocation(line: 533, column: 98, scope: !1450)
!1480 = !DILocation(line: 533, column: 93, scope: !1450)
!1481 = !DILocation(line: 533, column: 110, scope: !1450)
!1482 = !DILocation(line: 533, column: 90, scope: !1450, atomGroup: 13, atomRank: 2)
!1483 = !DILocation(line: 533, column: 155, scope: !1450)
!1484 = !DILocation(line: 533, column: 150, scope: !1450, atomGroup: 14, atomRank: 2)
!1485 = !DILocation(line: 533, column: 188, scope: !1450)
!1486 = !DILocation(line: 535, column: 10, scope: !1429)
!1487 = !DILocation(line: 535, column: 12, scope: !1429, atomGroup: 16, atomRank: 1)
!1488 = !DILocation(line: 536, column: 5, scope: !1429)
!1489 = !DILocation(line: 537, column: 1, scope: !1429)
!1490 = !DILocation(line: 537, column: 1, scope: !1429, atomGroup: 17, atomRank: 1)
!1491 = !DISubprogram(name: "BtlCharApi_GetActionFxKind", scope: !26, file: !26, line: 71, type: !1135, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1492 = !DISubprogram(name: "BtlCharApi_GetFallSpeed", scope: !26, file: !26, line: 70, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1493 = !DISubprogram(name: "Vec3_Set", scope: !26, file: !26, line: 34, type: !1494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{null, !31, !13, !13, !13}
!1496 = distinct !DISubprogram(name: "EftAura_GetFlameSideDir", scope: !26, file: !26, line: 540, type: !1497, scopeLine: 540, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1550, keyInstructions: true)
!1497 = !DISubroutineType(types: !1498)
!1498 = !{null, !1499, !31, !29, !13, !13, !13}
!1499 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1500, size: 64)
!1500 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAura", file: !42, line: 153, baseType: !1501)
!1501 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAura", file: !42, line: 112, size: 9856, elements: !1502)
!1502 = !{!1503, !1504, !1505, !1506, !1507, !1508, !1509, !1510, !1511, !1512, !1513, !1514, !1515, !1516, !1517, !1518, !1519, !1520, !1521, !1522, !1523, !1524, !1525, !1526, !1527, !1528, !1529, !1530, !1531, !1535, !1536, !1537, !1541, !1542, !1543, !1545, !1546, !1547, !1548, !1549}
!1503 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1501, file: !42, line: 113, baseType: !29, size: 32)
!1504 = !DIDerivedType(tag: DW_TAG_member, name: "altMask", scope: !1501, file: !42, line: 114, baseType: !15, size: 32, offset: 32)
!1505 = !DIDerivedType(tag: DW_TAG_member, name: "fadeA", scope: !1501, file: !42, line: 115, baseType: !29, size: 32, offset: 64)
!1506 = !DIDerivedType(tag: DW_TAG_member, name: "fadeB", scope: !1501, file: !42, line: 116, baseType: !29, size: 32, offset: 96)
!1507 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !1501, file: !42, line: 117, baseType: !29, size: 32, offset: 128)
!1508 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1501, file: !42, line: 118, baseType: !29, size: 32, offset: 160)
!1509 = !DIDerivedType(tag: DW_TAG_member, name: "colorCount", scope: !1501, file: !42, line: 119, baseType: !29, size: 32, offset: 192)
!1510 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1501, file: !42, line: 120, baseType: !29, size: 32, offset: 224)
!1511 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !1501, file: !42, line: 121, baseType: !29, size: 32, offset: 256)
!1512 = !DIDerivedType(tag: DW_TAG_member, name: "partsStarted", scope: !1501, file: !42, line: 122, baseType: !29, size: 32, offset: 288)
!1513 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !1501, file: !42, line: 123, baseType: !29, size: 32, offset: 320)
!1514 = !DIDerivedType(tag: DW_TAG_member, name: "burst", scope: !1501, file: !42, line: 124, baseType: !29, size: 32, offset: 352)
!1515 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !1501, file: !42, line: 125, baseType: !29, size: 32, offset: 384)
!1516 = !DIDerivedType(tag: DW_TAG_member, name: "flameCount", scope: !1501, file: !42, line: 126, baseType: !29, size: 32, offset: 416)
!1517 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !1501, file: !42, line: 127, baseType: !13, size: 32, offset: 448)
!1518 = !DIDerivedType(tag: DW_TAG_member, name: "burstSpeed", scope: !1501, file: !42, line: 128, baseType: !13, size: 32, offset: 480)
!1519 = !DIDerivedType(tag: DW_TAG_member, name: "burstTime", scope: !1501, file: !42, line: 129, baseType: !13, size: 32, offset: 512)
!1520 = !DIDerivedType(tag: DW_TAG_member, name: "lifeScale", scope: !1501, file: !42, line: 130, baseType: !13, size: 32, offset: 544)
!1521 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !1501, file: !42, line: 131, baseType: !13, size: 32, offset: 576)
!1522 = !DIDerivedType(tag: DW_TAG_member, name: "burstLevel", scope: !1501, file: !42, line: 132, baseType: !13, size: 32, offset: 608)
!1523 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !1501, file: !42, line: 133, baseType: !13, size: 32, offset: 640)
!1524 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !1501, file: !42, line: 134, baseType: !13, size: 32, offset: 672)
!1525 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !1501, file: !42, line: 135, baseType: !13, size: 32, offset: 704)
!1526 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !1501, file: !42, line: 136, baseType: !13, size: 32, offset: 736)
!1527 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1501, file: !42, line: 137, baseType: !13, size: 32, offset: 768)
!1528 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !1501, file: !42, line: 138, baseType: !257, size: 96, offset: 800)
!1529 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1501, file: !42, line: 139, baseType: !4, size: 128, offset: 896)
!1530 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !1501, file: !42, line: 140, baseType: !4, size: 128, offset: 1024)
!1531 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !1501, file: !42, line: 141, baseType: !1532, size: 1280, offset: 1152)
!1532 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 1280, elements: !1533)
!1533 = !{!1534}
!1534 = !DISubrange(count: 10)
!1535 = !DIDerivedType(tag: DW_TAG_member, name: "partPrev", scope: !1501, file: !42, line: 142, baseType: !1532, size: 1280, offset: 2432)
!1536 = !DIDerivedType(tag: DW_TAG_member, name: "partEnd", scope: !1501, file: !42, line: 143, baseType: !1532, size: 1280, offset: 3712)
!1537 = !DIDerivedType(tag: DW_TAG_member, name: "unk270", scope: !1501, file: !42, line: 144, baseType: !1538, size: 1280, offset: 4992)
!1538 = !DICompositeType(tag: DW_TAG_array_type, baseType: !246, size: 1280, elements: !1539)
!1539 = !{!1540}
!1540 = !DISubrange(count: 160)
!1541 = !DIDerivedType(tag: DW_TAG_member, name: "unk310", scope: !1501, file: !42, line: 145, baseType: !4, size: 128, offset: 6272)
!1542 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !1501, file: !42, line: 146, baseType: !4, size: 128, offset: 6400)
!1543 = !DIDerivedType(tag: DW_TAG_member, name: "sparkPos", scope: !1501, file: !42, line: 147, baseType: !1544, size: 1536, offset: 6528)
!1544 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 1536, elements: !258)
!1545 = !DIDerivedType(tag: DW_TAG_member, name: "colorStart", scope: !1501, file: !42, line: 148, baseType: !4, size: 128, offset: 8064)
!1546 = !DIDerivedType(tag: DW_TAG_member, name: "colorEnd", scope: !1501, file: !42, line: 149, baseType: !4, size: 128, offset: 8192)
!1547 = !DIDerivedType(tag: DW_TAG_member, name: "colorAlt", scope: !1501, file: !42, line: 150, baseType: !766, size: 512, offset: 8320)
!1548 = !DIDerivedType(tag: DW_TAG_member, name: "sparkColor", scope: !1501, file: !42, line: 151, baseType: !766, size: 512, offset: 8832)
!1549 = !DIDerivedType(tag: DW_TAG_member, name: "sparkColorAlt", scope: !1501, file: !42, line: 152, baseType: !766, size: 512, offset: 9344)
!1550 = !{!1551, !1552, !1553, !1554, !1555, !1556, !1557, !1558, !1559}
!1551 = !DILocalVariable(name: "aura", arg: 1, scope: !1496, file: !26, line: 540, type: !1499)
!1552 = !DILocalVariable(name: "out", arg: 2, scope: !1496, file: !26, line: 540, type: !31)
!1553 = !DILocalVariable(name: "objId", arg: 3, scope: !1496, file: !26, line: 540, type: !29)
!1554 = !DILocalVariable(name: "power", arg: 4, scope: !1496, file: !26, line: 540, type: !13)
!1555 = !DILocalVariable(name: "away", arg: 5, scope: !1496, file: !26, line: 540, type: !13)
!1556 = !DILocalVariable(name: "side", arg: 6, scope: !1496, file: !26, line: 540, type: !13)
!1557 = !DILocalVariable(name: "dir", scope: !1496, file: !26, line: 541, type: !4)
!1558 = !DILocalVariable(name: "centre", scope: !1496, file: !26, line: 542, type: !4)
!1559 = !DILocalVariable(name: "one", scope: !1496, file: !26, line: 543, type: !13)
!1560 = distinct !DIAssignID()
!1561 = !DILocation(line: 0, scope: !1496)
!1562 = distinct !DIAssignID()
!1563 = !DILocation(line: 541, column: 5, scope: !1496)
!1564 = !DILocation(line: 542, column: 5, scope: !1496)
!1565 = !DILocation(line: 545, column: 13, scope: !1496)
!1566 = !DILocation(line: 545, column: 26, scope: !1496)
!1567 = !DILocation(line: 545, column: 33, scope: !1496)
!1568 = !DILocation(line: 545, column: 43, scope: !1496)
!1569 = !DILocation(line: 545, column: 56, scope: !1496)
!1570 = !DILocation(line: 545, column: 41, scope: !1496)
!1571 = !DILocation(line: 545, column: 10, scope: !1496, atomGroup: 2, atomRank: 2)
!1572 = !DILocation(line: 546, column: 5, scope: !1496)
!1573 = !DILocation(line: 547, column: 9, scope: !1496)
!1574 = !DILocation(line: 547, column: 11, scope: !1496, atomGroup: 3, atomRank: 1)
!1575 = distinct !DIAssignID()
!1576 = !DILocation(line: 548, column: 9, scope: !1496)
!1577 = !DILocation(line: 548, column: 11, scope: !1496, atomGroup: 4, atomRank: 1)
!1578 = distinct !DIAssignID()
!1579 = !DILocation(line: 549, column: 5, scope: !1496)
!1580 = !DILocation(line: 550, column: 9, scope: !1581)
!1581 = distinct !DILexicalBlock(scope: !1496, file: !26, line: 550, column: 9)
!1582 = !DILocation(line: 550, column: 21, scope: !1581)
!1583 = !DILocation(line: 550, column: 21, scope: !1581, atomGroup: 5, atomRank: 2)
!1584 = !DILocation(line: 550, column: 21, scope: !1581, atomGroup: 5, atomRank: 1)
!1585 = !DILocation(line: 553, column: 5, scope: !1496)
!1586 = !DILocation(line: 554, column: 29, scope: !1496)
!1587 = !DILocation(line: 554, column: 36, scope: !1496)
!1588 = !DILocation(line: 554, column: 60, scope: !1496)
!1589 = !DILocation(line: 554, column: 5, scope: !1496)
!1590 = !DILocation(line: 555, column: 35, scope: !1496)
!1591 = !DILocation(line: 555, column: 5, scope: !1496)
!1592 = !DILocation(line: 556, column: 10, scope: !1496)
!1593 = !DILocation(line: 556, column: 12, scope: !1496, atomGroup: 7, atomRank: 1)
!1594 = !DILocation(line: 557, column: 5, scope: !1496)
!1595 = !DILocation(line: 558, column: 5, scope: !1496)
!1596 = !DILocation(line: 559, column: 19, scope: !1496)
!1597 = !DILocation(line: 559, column: 12, scope: !1496)
!1598 = !DILocation(line: 559, column: 12, scope: !1496, atomGroup: 8, atomRank: 2)
!1599 = !DILocation(line: 559, column: 12, scope: !1496, atomGroup: 8, atomRank: 1)
!1600 = !DILocation(line: 560, column: 19, scope: !1496)
!1601 = !DILocation(line: 560, column: 10, scope: !1496)
!1602 = !DILocation(line: 560, column: 12, scope: !1496)
!1603 = !DILocation(line: 560, column: 12, scope: !1496, atomGroup: 9, atomRank: 2)
!1604 = !DILocation(line: 560, column: 12, scope: !1496, atomGroup: 9, atomRank: 1)
!1605 = !DILocation(line: 561, column: 1, scope: !1496)
!1606 = !DILocation(line: 561, column: 1, scope: !1496, atomGroup: 10, atomRank: 1)
!1607 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !26, file: !26, line: 68, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1608 = !DISubprogram(name: "Vec3_Sub", scope: !26, file: !26, line: 40, type: !206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1609 = !DISubprogram(name: "Vec3_Scale", scope: !26, file: !26, line: 42, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1610 = distinct !DISubprogram(name: "EftAura_GetFlameDragDir", scope: !26, file: !26, line: 564, type: !1611, scopeLine: 564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1613, keyInstructions: true)
!1611 = !DISubroutineType(types: !1612)
!1612 = !{null, !1499, !31, !31, !29, !29}
!1613 = !{!1614, !1615, !1616, !1617, !1618, !1619, !1620, !1621, !1622, !1623, !1625, !1626}
!1614 = !DILocalVariable(name: "aura", arg: 1, scope: !1610, file: !26, line: 564, type: !1499)
!1615 = !DILocalVariable(name: "pos", arg: 2, scope: !1610, file: !26, line: 564, type: !31)
!1616 = !DILocalVariable(name: "out", arg: 3, scope: !1610, file: !26, line: 564, type: !31)
!1617 = !DILocalVariable(name: "objId", arg: 4, scope: !1610, file: !26, line: 564, type: !29)
!1618 = !DILocalVariable(name: "part", arg: 5, scope: !1610, file: !26, line: 564, type: !29)
!1619 = !DILocalVariable(name: "d", scope: !1610, file: !26, line: 565, type: !4)
!1620 = !DILocalVariable(name: "now", scope: !1610, file: !26, line: 566, type: !4)
!1621 = !DILocalVariable(name: "before", scope: !1610, file: !26, line: 567, type: !4)
!1622 = !DILocalVariable(name: "one", scope: !1610, file: !26, line: 568, type: !13)
!1623 = !DILocalVariable(name: "__r2l46", scope: !1624, file: !26, line: 576, type: !9)
!1624 = distinct !DILexicalBlock(scope: !1610, file: !26, line: 576, column: 6)
!1625 = !DILocalVariable(name: "__r2l47", scope: !1624, file: !26, line: 576, type: !31)
!1626 = !DILocalVariable(name: "__r2l48", scope: !1624, file: !26, line: 576, type: !31)
!1627 = distinct !DIAssignID()
!1628 = !DILocation(line: 0, scope: !1610)
!1629 = distinct !DIAssignID()
!1630 = distinct !DIAssignID()
!1631 = !DILocation(line: 565, column: 5, scope: !1610)
!1632 = !DILocation(line: 566, column: 5, scope: !1610)
!1633 = !DILocation(line: 567, column: 5, scope: !1610)
!1634 = !DILocation(line: 570, column: 32, scope: !1610)
!1635 = !DILocation(line: 570, column: 5, scope: !1610)
!1636 = !DILocation(line: 571, column: 30, scope: !1610)
!1637 = !DILocation(line: 571, column: 24, scope: !1610)
!1638 = !DILocation(line: 571, column: 53, scope: !1610)
!1639 = !DILocation(line: 571, column: 5, scope: !1610)
!1640 = !DILocation(line: 572, column: 5, scope: !1610)
!1641 = !DILocation(line: 574, column: 7, scope: !1610)
!1642 = !DILocation(line: 574, column: 9, scope: !1610, atomGroup: 2, atomRank: 1)
!1643 = distinct !DIAssignID()
!1644 = !DILocation(line: 575, column: 5, scope: !1610)
!1645 = !DILocation(line: 576, column: 42, scope: !1624)
!1646 = !DILocation(line: 576, column: 31, scope: !1624)
!1647 = !DILocation(line: 576, column: 62, scope: !1624)
!1648 = !DILocation(line: 576, column: 75, scope: !1624)
!1649 = !DILocation(line: 576, column: 60, scope: !1624, atomGroup: 3, atomRank: 2)
!1650 = !DILocation(line: 0, scope: !1624)
!1651 = !DILocation(line: 576, column: 138, scope: !1624)
!1652 = !DILocation(line: 577, column: 5, scope: !1610)
!1653 = !DILocation(line: 578, column: 10, scope: !1610)
!1654 = !DILocation(line: 578, column: 12, scope: !1610, atomGroup: 6, atomRank: 1)
!1655 = !DILocation(line: 579, column: 1, scope: !1610)
!1656 = !DILocation(line: 579, column: 1, scope: !1610, atomGroup: 7, atomRank: 1)
!1657 = !DISubprogram(name: "Port_sqrtf", scope: !26, file: !26, line: 30, type: !1658, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1658 = !DISubroutineType(types: !1659)
!1659 = !{!9, !13}
!1660 = !DISubprogram(name: "Vec3_Dot", scope: !26, file: !26, line: 43, type: !1661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1661 = !DISubroutineType(types: !1662)
!1662 = !{!13, !31, !31}
!1663 = distinct !DISubprogram(name: "EftAura_GetFlameOutDir", scope: !26, file: !26, line: 582, type: !1664, scopeLine: 582, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1666, keyInstructions: true)
!1664 = !DISubroutineType(types: !1665)
!1665 = !{null, !1499, !31, !29, !29, !13, !13}
!1666 = !{!1667, !1668, !1669, !1670, !1671, !1672, !1673, !1674, !1675, !1676, !1677, !1678}
!1667 = !DILocalVariable(name: "aura", arg: 1, scope: !1663, file: !26, line: 582, type: !1499)
!1668 = !DILocalVariable(name: "out", arg: 2, scope: !1663, file: !26, line: 582, type: !31)
!1669 = !DILocalVariable(name: "objId", arg: 3, scope: !1663, file: !26, line: 582, type: !29)
!1670 = !DILocalVariable(name: "part", arg: 4, scope: !1663, file: !26, line: 582, type: !29)
!1671 = !DILocalVariable(name: "power", arg: 5, scope: !1663, file: !26, line: 582, type: !13)
!1672 = !DILocalVariable(name: "amount", arg: 6, scope: !1663, file: !26, line: 582, type: !13)
!1673 = !DILocalVariable(name: "from", scope: !1663, file: !26, line: 583, type: !4)
!1674 = !DILocalVariable(name: "span", scope: !1663, file: !26, line: 584, type: !4)
!1675 = !DILocalVariable(name: "d", scope: !1663, file: !26, line: 585, type: !4)
!1676 = !DILocalVariable(name: "one", scope: !1663, file: !26, line: 586, type: !13)
!1677 = !DILocalVariable(name: "ratio", scope: !1663, file: !26, line: 587, type: !13)
!1678 = !DILocalVariable(name: "t", scope: !1663, file: !26, line: 588, type: !13)
!1679 = distinct !DIAssignID()
!1680 = !DILocation(line: 0, scope: !1663)
!1681 = distinct !DIAssignID()
!1682 = !DILocation(line: 583, column: 5, scope: !1663)
!1683 = !DILocation(line: 585, column: 5, scope: !1663)
!1684 = !DILocation(line: 590, column: 13, scope: !1663)
!1685 = !DILocation(line: 590, column: 42, scope: !1663)
!1686 = !DILocation(line: 590, column: 55, scope: !1663)
!1687 = !DILocation(line: 590, column: 40, scope: !1663, atomGroup: 1, atomRank: 2)
!1688 = !DILocation(line: 592, column: 15, scope: !1663)
!1689 = !DILocation(line: 593, column: 15, scope: !1663)
!1690 = !DILocation(line: 593, column: 28, scope: !1663)
!1691 = !DILocation(line: 594, column: 13, scope: !1692, atomGroup: 5, atomRank: 2)
!1692 = distinct !DILexicalBlock(scope: !1663, file: !26, line: 594, column: 9)
!1693 = !DILocation(line: 594, column: 13, scope: !1692, atomGroup: 5, atomRank: 1)
!1694 = !DILocation(line: 593, column: 35, scope: !1663)
!1695 = !DILocation(line: 593, column: 12, scope: !1663, atomGroup: 4, atomRank: 2)
!1696 = !DILocation(line: 592, column: 10, scope: !1663)
!1697 = !DILocation(line: 592, column: 27, scope: !1663, atomGroup: 3, atomRank: 2)
!1698 = !DILocation(line: 597, column: 19, scope: !1663)
!1699 = !DILocation(line: 597, column: 12, scope: !1663, atomGroup: 7, atomRank: 2)
!1700 = !DILocation(line: 598, column: 20, scope: !1663)
!1701 = !DILocation(line: 598, column: 24, scope: !1663)
!1702 = !DILocation(line: 598, column: 34, scope: !1663)
!1703 = !DILocation(line: 598, column: 39, scope: !1663)
!1704 = !DILocation(line: 598, column: 26, scope: !1663, atomGroup: 8, atomRank: 2)
!1705 = !DILocation(line: 599, column: 24, scope: !1663)
!1706 = !DILocation(line: 599, column: 39, scope: !1663)
!1707 = !DILocation(line: 599, column: 26, scope: !1663, atomGroup: 9, atomRank: 2)
!1708 = !DILocation(line: 600, column: 10, scope: !1663)
!1709 = !DILocation(line: 600, column: 12, scope: !1663, atomGroup: 10, atomRank: 1)
!1710 = distinct !DIAssignID()
!1711 = !DILocation(line: 601, column: 24, scope: !1663)
!1712 = !DILocation(line: 601, column: 24, scope: !1663, atomGroup: 11, atomRank: 2)
!1713 = !DILocation(line: 601, column: 10, scope: !1663)
!1714 = !DILocation(line: 601, column: 12, scope: !1663, atomGroup: 11, atomRank: 1)
!1715 = distinct !DIAssignID()
!1716 = !DILocation(line: 602, column: 36, scope: !1663)
!1717 = !DILocation(line: 602, column: 27, scope: !1663, atomGroup: 12, atomRank: 2)
!1718 = !DILocation(line: 602, column: 12, scope: !1663, atomGroup: 12, atomRank: 1)
!1719 = distinct !DIAssignID()
!1720 = !DILocation(line: 603, column: 36, scope: !1663)
!1721 = !DILocation(line: 603, column: 27, scope: !1663, atomGroup: 13, atomRank: 2)
!1722 = !DILocation(line: 603, column: 10, scope: !1663)
!1723 = !DILocation(line: 603, column: 12, scope: !1663, atomGroup: 13, atomRank: 1)
!1724 = distinct !DIAssignID()
!1725 = !DILocation(line: 604, column: 26, scope: !1663)
!1726 = !DILocation(line: 604, column: 20, scope: !1663)
!1727 = !DILocation(line: 604, column: 5, scope: !1663)
!1728 = !DILocation(line: 605, column: 7, scope: !1663)
!1729 = !DILocation(line: 605, column: 9, scope: !1663, atomGroup: 14, atomRank: 1)
!1730 = distinct !DIAssignID()
!1731 = !DILocation(line: 606, column: 5, scope: !1663)
!1732 = !DILocation(line: 607, column: 5, scope: !1663)
!1733 = !DILocation(line: 608, column: 21, scope: !1663)
!1734 = !DILocation(line: 608, column: 23, scope: !1663)
!1735 = !DILocation(line: 608, column: 35, scope: !1663)
!1736 = !DILocation(line: 608, column: 37, scope: !1663)
!1737 = !DILocation(line: 608, column: 48, scope: !1663)
!1738 = !DILocation(line: 608, column: 61, scope: !1663)
!1739 = !DILocation(line: 608, column: 46, scope: !1663)
!1740 = !DILocation(line: 608, column: 72, scope: !1663)
!1741 = !DILocation(line: 608, column: 74, scope: !1663)
!1742 = !DILocation(line: 608, column: 5, scope: !1663)
!1743 = !DILocation(line: 609, column: 1, scope: !1663)
!1744 = !DILocation(line: 609, column: 1, scope: !1663, atomGroup: 15, atomRank: 1)
!1745 = !DISubprogram(name: "BtlCharApi_GetSpeed", scope: !26, file: !26, line: 69, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1746 = !DISubprogram(name: "Vec3_Copy", scope: !26, file: !26, line: 36, type: !203, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1747 = distinct !DISubprogram(name: "EftAura_TurnFlame", scope: !26, file: !26, line: 612, type: !1748, scopeLine: 612, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1787, keyInstructions: true)
!1748 = !DISubroutineType(types: !1749)
!1749 = !{null, !1750, !31, !13}
!1750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1751, size: 64)
!1751 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraFlame", file: !42, line: 191, baseType: !1752)
!1752 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraFlame", file: !42, line: 156, size: 1664, elements: !1753)
!1753 = !{!1754, !1755, !1756, !1757, !1758, !1759, !1760, !1761, !1762, !1763, !1764, !1765, !1766, !1767, !1768, !1769, !1770, !1771, !1772, !1773, !1774, !1775, !1776, !1777, !1778, !1779, !1780, !1781, !1782, !1783, !1784, !1786}
!1754 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1752, file: !42, line: 157, baseType: !29, size: 32)
!1755 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1752, file: !42, line: 160, baseType: !246, size: 8, offset: 32)
!1756 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !1752, file: !42, line: 161, baseType: !246, size: 8, offset: 40)
!1757 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !1752, file: !42, line: 162, baseType: !246, size: 8, offset: 48)
!1758 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1752, file: !42, line: 163, baseType: !246, size: 8, offset: 56)
!1759 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1752, file: !42, line: 164, baseType: !246, size: 8, offset: 64)
!1760 = !DIDerivedType(tag: DW_TAG_member, name: "part", scope: !1752, file: !42, line: 165, baseType: !246, size: 8, offset: 72)
!1761 = !DIDerivedType(tag: DW_TAG_member, name: "flip", scope: !1752, file: !42, line: 166, baseType: !246, size: 8, offset: 80)
!1762 = !DIDerivedType(tag: DW_TAG_member, name: "alt", scope: !1752, file: !42, line: 167, baseType: !246, size: 8, offset: 88)
!1763 = !DIDerivedType(tag: DW_TAG_member, name: "endTime", scope: !1752, file: !42, line: 168, baseType: !13, size: 32, offset: 96)
!1764 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1752, file: !42, line: 169, baseType: !13, size: 32, offset: 128)
!1765 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1752, file: !42, line: 170, baseType: !13, size: 32, offset: 160)
!1766 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !1752, file: !42, line: 171, baseType: !13, size: 32, offset: 192)
!1767 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1752, file: !42, line: 172, baseType: !13, size: 32, offset: 224)
!1768 = !DIDerivedType(tag: DW_TAG_member, name: "stretch", scope: !1752, file: !42, line: 173, baseType: !13, size: 32, offset: 256)
!1769 = !DIDerivedType(tag: DW_TAG_member, name: "sizeRate", scope: !1752, file: !42, line: 174, baseType: !13, size: 32, offset: 288)
!1770 = !DIDerivedType(tag: DW_TAG_member, name: "stretchRate", scope: !1752, file: !42, line: 175, baseType: !13, size: 32, offset: 320)
!1771 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !1752, file: !42, line: 176, baseType: !13, size: 32, offset: 352)
!1772 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !1752, file: !42, line: 177, baseType: !13, size: 32, offset: 384)
!1773 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !1752, file: !42, line: 178, baseType: !13, size: 32, offset: 416)
!1774 = !DIDerivedType(tag: DW_TAG_member, name: "power", scope: !1752, file: !42, line: 179, baseType: !13, size: 32, offset: 448)
!1775 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !1752, file: !42, line: 180, baseType: !13, size: 32, offset: 480)
!1776 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !1752, file: !42, line: 181, baseType: !4, size: 128, offset: 512)
!1777 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1752, file: !42, line: 182, baseType: !4, size: 128, offset: 640)
!1778 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1752, file: !42, line: 183, baseType: !4, size: 128, offset: 768)
!1779 = !DIDerivedType(tag: DW_TAG_member, name: "colorRate", scope: !1752, file: !42, line: 184, baseType: !4, size: 128, offset: 896)
!1780 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1752, file: !42, line: 185, baseType: !4, size: 128, offset: 1024)
!1781 = !DIDerivedType(tag: DW_TAG_member, name: "dirStart", scope: !1752, file: !42, line: 186, baseType: !4, size: 128, offset: 1152)
!1782 = !DIDerivedType(tag: DW_TAG_member, name: "dirTurn", scope: !1752, file: !42, line: 187, baseType: !4, size: 128, offset: 1280)
!1783 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !1752, file: !42, line: 188, baseType: !4, size: 128, offset: 1408)
!1784 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1752, file: !42, line: 189, baseType: !1785, size: 32, offset: 1536)
!1785 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1752, size: 32)
!1786 = !DIDerivedType(tag: DW_TAG_member, name: "unkC4", scope: !1752, file: !42, line: 190, baseType: !257, size: 96, offset: 1568)
!1787 = !{!1788, !1789, !1790, !1791, !1792, !1793, !1794, !1795, !1796}
!1788 = !DILocalVariable(name: "f", arg: 1, scope: !1747, file: !26, line: 612, type: !1750)
!1789 = !DILocalVariable(name: "pos", arg: 2, scope: !1747, file: !26, line: 612, type: !31)
!1790 = !DILocalVariable(name: "t", arg: 3, scope: !1747, file: !26, line: 612, type: !13)
!1791 = !DILocalVariable(name: "d", scope: !1747, file: !26, line: 613, type: !4)
!1792 = !DILocalVariable(name: "tmp", scope: !1747, file: !26, line: 614, type: !4)
!1793 = !DILocalVariable(name: "t3", scope: !1747, file: !26, line: 615, type: !13)
!1794 = !DILocalVariable(name: "one", scope: !1747, file: !26, line: 616, type: !13)
!1795 = !DILocalVariable(name: "dir", scope: !1747, file: !26, line: 617, type: !3)
!1796 = !DILocalVariable(name: "turn", scope: !1747, file: !26, line: 618, type: !13)
!1797 = distinct !DIAssignID()
!1798 = !DILocation(line: 0, scope: !1747)
!1799 = distinct !DIAssignID()
!1800 = !DILocation(line: 613, column: 5, scope: !1747)
!1801 = !DILocation(line: 614, column: 5, scope: !1747)
!1802 = !DILocation(line: 615, column: 16, scope: !1747)
!1803 = !DILocation(line: 615, column: 20, scope: !1747, atomGroup: 1, atomRank: 2)
!1804 = !DILocation(line: 617, column: 37, scope: !1747, atomGroup: 3, atomRank: 3)
!1805 = !DILocation(line: 618, column: 16, scope: !1747)
!1806 = !DILocation(line: 618, column: 37, scope: !1747)
!1807 = !DILocation(line: 618, column: 43, scope: !1747)
!1808 = !DILocation(line: 618, column: 43, scope: !1747, atomGroup: 4, atomRank: 2)
!1809 = !DILocation(line: 620, column: 26, scope: !1747)
!1810 = !DILocation(line: 620, column: 41, scope: !1747)
!1811 = !DILocation(line: 620, column: 47, scope: !1747)
!1812 = !DILocation(line: 620, column: 63, scope: !1747)
!1813 = !DILocation(line: 620, column: 5, scope: !1747)
!1814 = !DILocation(line: 621, column: 5, scope: !1747)
!1815 = !DILocation(line: 622, column: 26, scope: !1747)
!1816 = !DILocation(line: 622, column: 40, scope: !1747)
!1817 = !DILocation(line: 622, column: 45, scope: !1747)
!1818 = !DILocation(line: 622, column: 61, scope: !1747)
!1819 = !DILocation(line: 622, column: 5, scope: !1747)
!1820 = !DILocation(line: 623, column: 5, scope: !1747)
!1821 = !DILocation(line: 624, column: 27, scope: !1747)
!1822 = !DILocation(line: 624, column: 5, scope: !1747)
!1823 = !DILocation(line: 625, column: 7, scope: !1747)
!1824 = !DILocation(line: 625, column: 9, scope: !1747, atomGroup: 5, atomRank: 1)
!1825 = distinct !DIAssignID()
!1826 = !DILocation(line: 626, column: 5, scope: !1747)
!1827 = !DILocation(line: 627, column: 29, scope: !1747)
!1828 = !DILocation(line: 627, column: 45, scope: !1747)
!1829 = !DILocation(line: 627, column: 5, scope: !1747)
!1830 = !DILocation(line: 628, column: 5, scope: !1747)
!1831 = !DILocation(line: 629, column: 12, scope: !1747)
!1832 = !DILocation(line: 629, column: 14, scope: !1747, atomGroup: 6, atomRank: 1)
!1833 = !DILocation(line: 630, column: 5, scope: !1747)
!1834 = !DILocation(line: 631, column: 1, scope: !1747)
!1835 = !DILocation(line: 631, column: 1, scope: !1747, atomGroup: 7, atomRank: 1)
!1836 = !DISubprogram(name: "Vec3_Add", scope: !26, file: !26, line: 38, type: !206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1837 = distinct !DISubprogram(name: "EftAura_AccelFlame", scope: !26, file: !26, line: 634, type: !1838, scopeLine: 634, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1840, keyInstructions: true)
!1838 = !DISubroutineType(types: !1839)
!1839 = !{null, !1750, !13}
!1840 = !{!1841, !1842}
!1841 = !DILocalVariable(name: "f", arg: 1, scope: !1837, file: !26, line: 634, type: !1750)
!1842 = !DILocalVariable(name: "t", arg: 2, scope: !1837, file: !26, line: 634, type: !13)
!1843 = !DILocation(line: 0, scope: !1837)
!1844 = !DILocation(line: 635, column: 20, scope: !1837)
!1845 = !DILocation(line: 635, column: 28, scope: !1837)
!1846 = !DILocation(line: 635, column: 67, scope: !1837)
!1847 = !DILocation(line: 635, column: 50, scope: !1837)
!1848 = !DILocation(line: 635, column: 95, scope: !1837)
!1849 = !DILocation(line: 635, column: 74, scope: !1837)
!1850 = !DILocation(line: 635, column: 101, scope: !1837)
!1851 = !DILocation(line: 635, column: 72, scope: !1837)
!1852 = !DILocation(line: 635, column: 26, scope: !1837)
!1853 = !DILocation(line: 635, column: 113, scope: !1837)
!1854 = !DILocation(line: 635, column: 129, scope: !1837)
!1855 = !DILocation(line: 635, column: 108, scope: !1837, atomGroup: 1, atomRank: 2)
!1856 = !DILocation(line: 635, column: 14, scope: !1837, atomGroup: 1, atomRank: 1)
!1857 = !DILocation(line: 636, column: 1, scope: !1837, atomGroup: 2, atomRank: 1)
!1858 = distinct !DISubprogram(name: "EftAura_GetPartOffset", scope: !26, file: !26, line: 639, type: !1664, scopeLine: 639, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1859, keyInstructions: true)
!1859 = !{!1860, !1861, !1862, !1863, !1864, !1865, !1866, !1867}
!1860 = !DILocalVariable(name: "aura", arg: 1, scope: !1858, file: !26, line: 639, type: !1499)
!1861 = !DILocalVariable(name: "out", arg: 2, scope: !1858, file: !26, line: 639, type: !31)
!1862 = !DILocalVariable(name: "objId", arg: 3, scope: !1858, file: !26, line: 639, type: !29)
!1863 = !DILocalVariable(name: "part", arg: 4, scope: !1858, file: !26, line: 639, type: !29)
!1864 = !DILocalVariable(name: "radial", arg: 5, scope: !1858, file: !26, line: 639, type: !13)
!1865 = !DILocalVariable(name: "vertical", arg: 6, scope: !1858, file: !26, line: 639, type: !13)
!1866 = !DILocalVariable(name: "from", scope: !1858, file: !26, line: 640, type: !4)
!1867 = !DILocalVariable(name: "d", scope: !1858, file: !26, line: 641, type: !4)
!1868 = distinct !DIAssignID()
!1869 = !DILocation(line: 0, scope: !1858)
!1870 = distinct !DIAssignID()
!1871 = !DILocation(line: 640, column: 5, scope: !1858)
!1872 = !DILocation(line: 641, column: 5, scope: !1858)
!1873 = !DILocation(line: 643, column: 20, scope: !1858)
!1874 = !DILocation(line: 643, column: 25, scope: !1858, atomGroup: 1, atomRank: 2)
!1875 = !DILocation(line: 643, column: 12, scope: !1858, atomGroup: 1, atomRank: 1)
!1876 = distinct !DIAssignID()
!1877 = !DILocation(line: 644, column: 24, scope: !1858)
!1878 = !DILocation(line: 644, column: 24, scope: !1858, atomGroup: 2, atomRank: 2)
!1879 = !DILocation(line: 644, column: 10, scope: !1858)
!1880 = !DILocation(line: 644, column: 12, scope: !1858, atomGroup: 2, atomRank: 1)
!1881 = distinct !DIAssignID()
!1882 = !DILocation(line: 645, column: 25, scope: !1858)
!1883 = !DILocation(line: 645, column: 25, scope: !1858, atomGroup: 3, atomRank: 2)
!1884 = !DILocation(line: 645, column: 10, scope: !1858)
!1885 = !DILocation(line: 645, column: 12, scope: !1858, atomGroup: 3, atomRank: 1)
!1886 = distinct !DIAssignID()
!1887 = !DILocation(line: 646, column: 10, scope: !1858)
!1888 = !DILocation(line: 646, column: 12, scope: !1858, atomGroup: 4, atomRank: 1)
!1889 = distinct !DIAssignID()
!1890 = !DILocation(line: 647, column: 26, scope: !1858)
!1891 = !DILocation(line: 647, column: 20, scope: !1858)
!1892 = !DILocation(line: 647, column: 5, scope: !1858)
!1893 = !DILocation(line: 648, column: 5, scope: !1858)
!1894 = !DILocation(line: 649, column: 7, scope: !1858)
!1895 = !DILocation(line: 649, column: 9, scope: !1858, atomGroup: 5, atomRank: 1)
!1896 = distinct !DIAssignID()
!1897 = !DILocation(line: 650, column: 5, scope: !1858)
!1898 = !DILocation(line: 651, column: 10, scope: !1858)
!1899 = !DILocation(line: 651, column: 12, scope: !1858, atomGroup: 6, atomRank: 1)
!1900 = !DILocation(line: 652, column: 16, scope: !1858)
!1901 = !DILocation(line: 652, column: 18, scope: !1858, atomGroup: 7, atomRank: 2)
!1902 = !DILocation(line: 652, column: 12, scope: !1858, atomGroup: 7, atomRank: 1)
!1903 = !DILocation(line: 653, column: 16, scope: !1858)
!1904 = !DILocation(line: 653, column: 18, scope: !1858, atomGroup: 8, atomRank: 2)
!1905 = !DILocation(line: 653, column: 10, scope: !1858)
!1906 = !DILocation(line: 653, column: 12, scope: !1858, atomGroup: 8, atomRank: 1)
!1907 = !DILocation(line: 654, column: 16, scope: !1858)
!1908 = !DILocation(line: 654, column: 18, scope: !1858, atomGroup: 9, atomRank: 2)
!1909 = !DILocation(line: 654, column: 10, scope: !1858)
!1910 = !DILocation(line: 654, column: 12, scope: !1858, atomGroup: 9, atomRank: 1)
!1911 = !DILocation(line: 655, column: 1, scope: !1858)
!1912 = !DILocation(line: 655, column: 1, scope: !1858, atomGroup: 10, atomRank: 1)
!1913 = distinct !DISubprogram(name: "EftAura_AllocSpark", scope: !26, file: !26, line: 658, type: !1914, scopeLine: 658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1943, keyInstructions: true)
!1914 = !DISubroutineType(types: !1915)
!1915 = !{!1916}
!1916 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1917, size: 64)
!1917 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraSpark", file: !42, line: 217, baseType: !1918)
!1918 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraSpark", file: !42, line: 194, size: 1408, elements: !1919)
!1919 = !{!1920, !1921, !1922, !1923, !1924, !1925, !1926, !1927, !1928, !1929, !1930, !1931, !1932, !1933, !1934, !1935, !1936, !1937, !1938, !1939, !1940, !1942}
!1920 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1918, file: !42, line: 195, baseType: !29, size: 32)
!1921 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1918, file: !42, line: 196, baseType: !246, size: 8, offset: 32)
!1922 = !DIDerivedType(tag: DW_TAG_member, name: "emitter", scope: !1918, file: !42, line: 197, baseType: !246, size: 8, offset: 40)
!1923 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !1918, file: !42, line: 198, baseType: !246, size: 8, offset: 48)
!1924 = !DIDerivedType(tag: DW_TAG_member, name: "unk7", scope: !1918, file: !42, line: 199, baseType: !246, size: 8, offset: 56)
!1925 = !DIDerivedType(tag: DW_TAG_member, name: "age", scope: !1918, file: !42, line: 200, baseType: !13, size: 32, offset: 64)
!1926 = !DIDerivedType(tag: DW_TAG_member, name: "life", scope: !1918, file: !42, line: 201, baseType: !13, size: 32, offset: 96)
!1927 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !1918, file: !42, line: 202, baseType: !13, size: 32, offset: 128)
!1928 = !DIDerivedType(tag: DW_TAG_member, name: "rotSpeed", scope: !1918, file: !42, line: 203, baseType: !13, size: 32, offset: 160)
!1929 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1918, file: !42, line: 204, baseType: !13, size: 32, offset: 192)
!1930 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !1918, file: !42, line: 205, baseType: !13, size: 32, offset: 224)
!1931 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !1918, file: !42, line: 206, baseType: !13, size: 32, offset: 256)
!1932 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1918, file: !42, line: 207, baseType: !257, size: 96, offset: 288)
!1933 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1918, file: !42, line: 208, baseType: !4, size: 128, offset: 384)
!1934 = !DIDerivedType(tag: DW_TAG_member, name: "offset", scope: !1918, file: !42, line: 209, baseType: !4, size: 128, offset: 512)
!1935 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !1918, file: !42, line: 210, baseType: !4, size: 128, offset: 640)
!1936 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1918, file: !42, line: 211, baseType: !4, size: 128, offset: 768)
!1937 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !1918, file: !42, line: 212, baseType: !4, size: 128, offset: 896)
!1938 = !DIDerivedType(tag: DW_TAG_member, name: "colorRate", scope: !1918, file: !42, line: 213, baseType: !4, size: 128, offset: 1024)
!1939 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !1918, file: !42, line: 214, baseType: !4, size: 128, offset: 1152)
!1940 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1918, file: !42, line: 215, baseType: !1941, size: 32, offset: 1280)
!1941 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1918, size: 32)
!1942 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !1918, file: !42, line: 216, baseType: !257, size: 96, offset: 1312)
!1943 = !{!1944}
!1944 = !DILocalVariable(name: "p", scope: !1913, file: !26, line: 659, type: !1945)
!1945 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1917, size: 32)
!1946 = !DILocation(line: 661, column: 9, scope: !1947)
!1947 = distinct !DILexicalBlock(scope: !1913, file: !26, line: 661, column: 9)
!1948 = !DILocation(line: 661, column: 23, scope: !1947)
!1949 = !DILocation(line: 661, column: 33, scope: !1947, atomGroup: 1, atomRank: 2)
!1950 = !DILocation(line: 661, column: 33, scope: !1947, atomGroup: 1, atomRank: 1)
!1951 = !DILocation(line: 0, scope: !1913)
!1952 = !DILocation(line: 663, column: 38, scope: !1953)
!1953 = distinct !DILexicalBlock(scope: !1947, file: !26, line: 661, column: 39)
!1954 = !DILocation(line: 663, column: 38, scope: !1953, atomGroup: 3, atomRank: 2)
!1955 = !DILocation(line: 663, column: 33, scope: !1953, atomGroup: 3, atomRank: 1)
!1956 = !DILocation(line: 664, column: 5, scope: !1953)
!1957 = !DILocation(line: 664, column: 30, scope: !1958)
!1958 = distinct !DILexicalBlock(scope: !1947, file: !26, line: 664, column: 16)
!1959 = !DILocation(line: 664, column: 57, scope: !1958)
!1960 = !DILocation(line: 664, column: 40, scope: !1958, atomGroup: 4, atomRank: 2)
!1961 = !DILocation(line: 664, column: 40, scope: !1958, atomGroup: 4, atomRank: 1)
!1962 = !DILocation(line: 665, column: 28, scope: !1963)
!1963 = distinct !DILexicalBlock(scope: !1958, file: !26, line: 664, column: 71)
!1964 = !DILocation(line: 665, column: 58, scope: !1963, atomGroup: 6, atomRank: 2)
!1965 = !DILocation(line: 665, column: 58, scope: !1963, atomGroup: 6, atomRank: 1)
!1966 = !DILocation(line: 665, column: 14, scope: !1963, atomGroup: 5, atomRank: 2)
!1967 = !DILocation(line: 0, scope: !1947)
!1968 = !DILocation(line: 669, column: 15, scope: !1913)
!1969 = !DILocation(line: 669, column: 29, scope: !1913)
!1970 = !DILocation(line: 669, column: 29, scope: !1913, atomGroup: 8, atomRank: 2)
!1971 = !DILocation(line: 669, column: 8, scope: !1913)
!1972 = !DILocation(line: 669, column: 13, scope: !1913, atomGroup: 8, atomRank: 1)
!1973 = !DILocation(line: 670, column: 5, scope: !1913)
!1974 = !DILocation(line: 670, column: 19, scope: !1913)
!1975 = !DILocation(line: 670, column: 29, scope: !1913, atomGroup: 9, atomRank: 1)
!1976 = !DILocation(line: 671, column: 14, scope: !1913, atomGroup: 10, atomRank: 1)
!1977 = !DILocation(line: 672, column: 12, scope: !1913, atomGroup: 11, atomRank: 2)
!1978 = !DILocation(line: 672, column: 5, scope: !1913, atomGroup: 11, atomRank: 1)
!1979 = !DILocation(line: 673, column: 1, scope: !1913, atomGroup: 12, atomRank: 1)
!1980 = distinct !DISubprogram(name: "EftAura_FreeSparks", scope: !26, file: !26, line: 676, type: !1981, scopeLine: 676, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1983, keyInstructions: true)
!1981 = !DISubroutineType(types: !1982)
!1982 = !{null, !29}
!1983 = !{!1984, !1985, !1987}
!1984 = !DILocalVariable(name: "objId", arg: 1, scope: !1980, file: !26, line: 676, type: !29)
!1985 = !DILocalVariable(name: "link", scope: !1980, file: !26, line: 677, type: !1986)
!1986 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1945, size: 32)
!1987 = !DILocalVariable(name: "p", scope: !1980, file: !26, line: 678, type: !1945)
!1988 = !DILocation(line: 0, scope: !1980)
!1989 = !DILocation(line: 677, column: 60, scope: !1980)
!1990 = !DILocation(line: 677, column: 74, scope: !1980, atomGroup: 1, atomRank: 2)
!1991 = !DILocation(line: 680, column: 12, scope: !1980)
!1992 = !DILocation(line: 680, column: 18, scope: !1980, atomGroup: 236, atomRank: 1)
!1993 = !DILocation(line: 680, column: 5, scope: !1980, atomGroup: 237, atomRank: 1)
!1994 = !DILocation(line: 682, column: 16, scope: !1995)
!1995 = distinct !DILexicalBlock(scope: !1996, file: !26, line: 682, column: 13)
!1996 = distinct !DILexicalBlock(scope: !1980, file: !26, line: 680, column: 24)
!1997 = !DILocation(line: 682, column: 13, scope: !1995)
!1998 = !DILocation(line: 682, column: 22, scope: !1995, atomGroup: 5, atomRank: 2)
!1999 = !DILocation(line: 0, scope: !1995)
!2000 = !DILocation(line: 682, column: 22, scope: !1995, atomGroup: 5, atomRank: 1)
!2001 = !DILocation(line: 685, column: 24, scope: !2002, atomGroup: 7, atomRank: 2)
!2002 = distinct !DILexicalBlock(scope: !1995, file: !26, line: 684, column: 16)
!2003 = !DILocation(line: 685, column: 19, scope: !2002, atomGroup: 7, atomRank: 1)
!2004 = !DILocation(line: 686, column: 23, scope: !2002)
!2005 = !DILocation(line: 686, column: 37, scope: !2002)
!2006 = !DILocation(line: 686, column: 37, scope: !2002, atomGroup: 8, atomRank: 2)
!2007 = !DILocation(line: 686, column: 21, scope: !2002, atomGroup: 8, atomRank: 1)
!2008 = !DILocation(line: 687, column: 13, scope: !2002)
!2009 = !DILocation(line: 687, column: 27, scope: !2002)
!2010 = !DILocation(line: 687, column: 37, scope: !2002, atomGroup: 9, atomRank: 1)
!2011 = !DILocation(line: 680, column: 18, scope: !1980, atomGroup: 2, atomRank: 1)
!2012 = !DILocation(line: 680, column: 5, scope: !1980, atomGroup: 3, atomRank: 1)
!2013 = distinct !{!2013, !2014, !2015}
!2014 = !DILocation(line: 680, column: 5, scope: !1980)
!2015 = !DILocation(line: 689, column: 5, scope: !1980)
!2016 = !DILocation(line: 690, column: 1, scope: !1980, atomGroup: 10, atomRank: 1)
!2017 = distinct !DISubprogram(name: "EftAura_SpawnSpark", scope: !26, file: !26, line: 693, type: !2018, scopeLine: 693, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2020, keyInstructions: true)
!2018 = !DISubroutineType(types: !2019)
!2019 = !{!29, !1499, !29, !29, !29, !31, !13}
!2020 = !{!2021, !2022, !2023, !2024, !2025, !2026, !2027, !2028, !2029, !2030}
!2021 = !DILocalVariable(name: "aura", arg: 1, scope: !2017, file: !26, line: 693, type: !1499)
!2022 = !DILocalVariable(name: "objId", arg: 2, scope: !2017, file: !26, line: 693, type: !29)
!2023 = !DILocalVariable(name: "emitter", arg: 3, scope: !2017, file: !26, line: 693, type: !29)
!2024 = !DILocalVariable(name: "kind", arg: 4, scope: !2017, file: !26, line: 693, type: !29)
!2025 = !DILocalVariable(name: "offset", arg: 5, scope: !2017, file: !26, line: 693, type: !31)
!2026 = !DILocalVariable(name: "follow", arg: 6, scope: !2017, file: !26, line: 693, type: !13)
!2027 = !DILocalVariable(name: "dir", scope: !2017, file: !26, line: 694, type: !4)
!2028 = !DILocalVariable(name: "s", scope: !2017, file: !26, line: 695, type: !1945)
!2029 = !DILocalVariable(name: "color", scope: !2017, file: !26, line: 696, type: !29)
!2030 = !DILocalVariable(name: "alpha", scope: !2017, file: !26, line: 697, type: !13)
!2031 = distinct !DIAssignID()
!2032 = distinct !DIAssignID()
!2033 = !DILocation(line: 0, scope: !2017)
!2034 = !DILocation(line: 694, column: 5, scope: !2017)
!2035 = !DILocation(line: 661, column: 9, scope: !1947, inlinedAt: !2036)
!2036 = distinct !DILocation(line: 695, column: 39, scope: !2017)
!2037 = !DILocation(line: 661, column: 23, scope: !1947, inlinedAt: !2036)
!2038 = !DILocation(line: 661, column: 33, scope: !1947, inlinedAt: !2036, atomGroup: 1, atomRank: 2)
!2039 = !DILocation(line: 661, column: 33, scope: !1947, inlinedAt: !2036, atomGroup: 1, atomRank: 1)
!2040 = !DILocation(line: 0, scope: !1913, inlinedAt: !2036)
!2041 = !DILocation(line: 663, column: 38, scope: !1953, inlinedAt: !2036)
!2042 = !DILocation(line: 663, column: 38, scope: !1953, inlinedAt: !2036, atomGroup: 3, atomRank: 2)
!2043 = !DILocation(line: 663, column: 33, scope: !1953, inlinedAt: !2036, atomGroup: 3, atomRank: 1)
!2044 = !DILocation(line: 664, column: 5, scope: !1953, inlinedAt: !2036)
!2045 = !DILocation(line: 664, column: 30, scope: !1958, inlinedAt: !2036)
!2046 = !DILocation(line: 664, column: 57, scope: !1958, inlinedAt: !2036)
!2047 = !DILocation(line: 664, column: 40, scope: !1958, inlinedAt: !2036, atomGroup: 4, atomRank: 2)
!2048 = !DILocation(line: 664, column: 40, scope: !1958, inlinedAt: !2036, atomGroup: 4, atomRank: 1)
!2049 = !DILocation(line: 665, column: 28, scope: !1963, inlinedAt: !2036)
!2050 = !DILocation(line: 665, column: 58, scope: !1963, inlinedAt: !2036, atomGroup: 6, atomRank: 2)
!2051 = !DILocation(line: 665, column: 58, scope: !1963, inlinedAt: !2036, atomGroup: 6, atomRank: 1)
!2052 = !DILocation(line: 665, column: 14, scope: !1963, inlinedAt: !2036, atomGroup: 5, atomRank: 2)
!2053 = !DILocation(line: 0, scope: !1947, inlinedAt: !2036)
!2054 = !DILocation(line: 669, column: 15, scope: !1913, inlinedAt: !2036)
!2055 = !DILocation(line: 669, column: 29, scope: !1913, inlinedAt: !2036)
!2056 = !DILocation(line: 669, column: 29, scope: !1913, inlinedAt: !2036, atomGroup: 8, atomRank: 2)
!2057 = !DILocation(line: 669, column: 8, scope: !1913, inlinedAt: !2036)
!2058 = !DILocation(line: 669, column: 13, scope: !1913, inlinedAt: !2036, atomGroup: 8, atomRank: 1)
!2059 = !DILocation(line: 670, column: 5, scope: !1913, inlinedAt: !2036)
!2060 = !DILocation(line: 670, column: 19, scope: !1913, inlinedAt: !2036)
!2061 = !DILocation(line: 670, column: 29, scope: !1913, inlinedAt: !2036, atomGroup: 9, atomRank: 1)
!2062 = !DILocation(line: 671, column: 14, scope: !1913, inlinedAt: !2036, atomGroup: 10, atomRank: 1)
!2063 = !DILocation(line: 672, column: 12, scope: !1913, inlinedAt: !2036, atomGroup: 11, atomRank: 2)
!2064 = !DILocation(line: 672, column: 5, scope: !1913, inlinedAt: !2036, atomGroup: 11, atomRank: 1)
!2065 = !DILocation(line: 695, column: 39, scope: !2017, atomGroup: 1, atomRank: 2)
!2066 = !DILocation(line: 696, column: 17, scope: !2017)
!2067 = !DILocation(line: 696, column: 37, scope: !2017)
!2068 = !DILocation(line: 696, column: 29, scope: !2017, atomGroup: 2, atomRank: 2)
!2069 = !DILocation(line: 699, column: 11, scope: !2070, atomGroup: 3, atomRank: 2)
!2070 = distinct !DILexicalBlock(scope: !2017, file: !26, line: 699, column: 9)
!2071 = !DILocation(line: 699, column: 11, scope: !2070, atomGroup: 3, atomRank: 1)
!2072 = !DILocation(line: 702, column: 16, scope: !2017, atomGroup: 5, atomRank: 2)
!2073 = !DILocation(line: 702, column: 8, scope: !2017)
!2074 = !DILocation(line: 702, column: 14, scope: !2017, atomGroup: 5, atomRank: 1)
!2075 = !DILocation(line: 703, column: 14, scope: !2017, atomGroup: 6, atomRank: 1)
!2076 = !DILocation(line: 704, column: 15, scope: !2077)
!2077 = distinct !DILexicalBlock(scope: !2017, file: !26, line: 704, column: 9)
!2078 = !DILocation(line: 704, column: 21, scope: !2077, atomGroup: 7, atomRank: 1)
!2079 = !DILocation(line: 0, scope: !2077)
!2080 = !DILocation(line: 707, column: 21, scope: !2081)
!2081 = distinct !DILexicalBlock(scope: !2017, file: !26, line: 707, column: 9)
!2082 = !DILocation(line: 707, column: 26, scope: !2081)
!2083 = !DILocation(line: 707, column: 31, scope: !2081, atomGroup: 9, atomRank: 2)
!2084 = !DILocation(line: 707, column: 31, scope: !2081, atomGroup: 9, atomRank: 1)
!2085 = !DILocation(line: 708, column: 18, scope: !2086, atomGroup: 10, atomRank: 2)
!2086 = distinct !DILexicalBlock(scope: !2081, file: !26, line: 707, column: 36)
!2087 = !DILocation(line: 708, column: 18, scope: !2086, atomGroup: 10, atomRank: 1)
!2088 = !DILocation(line: 709, column: 5, scope: !2086)
!2089 = !DILocation(line: 710, column: 15, scope: !2090)
!2090 = distinct !DILexicalBlock(scope: !2017, file: !26, line: 710, column: 9)
!2091 = !DILocation(line: 710, column: 21, scope: !2090, atomGroup: 11, atomRank: 2)
!2092 = !DILocation(line: 710, column: 21, scope: !2090, atomGroup: 11, atomRank: 1)
!2093 = !DILocation(line: 711, column: 18, scope: !2094, atomGroup: 12, atomRank: 2)
!2094 = distinct !DILexicalBlock(scope: !2090, file: !26, line: 710, column: 27)
!2095 = !DILocation(line: 711, column: 18, scope: !2094, atomGroup: 12, atomRank: 1)
!2096 = !DILocation(line: 712, column: 5, scope: !2094)
!2097 = !DILocation(line: 713, column: 18, scope: !2017, atomGroup: 13, atomRank: 2)
!2098 = !DILocation(line: 713, column: 8, scope: !2017)
!2099 = !DILocation(line: 713, column: 16, scope: !2017, atomGroup: 13, atomRank: 1)
!2100 = !DILocation(line: 714, column: 15, scope: !2017, atomGroup: 14, atomRank: 2)
!2101 = !DILocation(line: 714, column: 8, scope: !2017)
!2102 = !DILocation(line: 714, column: 13, scope: !2017, atomGroup: 14, atomRank: 1)
!2103 = !DILocation(line: 715, column: 8, scope: !2017)
!2104 = !DILocation(line: 715, column: 12, scope: !2017, atomGroup: 15, atomRank: 1)
!2105 = !DILocation(line: 716, column: 12, scope: !2106)
!2106 = distinct !DILexicalBlock(scope: !2017, file: !26, line: 716, column: 9)
!2107 = !DILocation(line: 716, column: 18, scope: !2106)
!2108 = !DILocation(line: 716, column: 18, scope: !2106, atomGroup: 16, atomRank: 2)
!2109 = !DILocation(line: 0, scope: !2106)
!2110 = !DILocation(line: 721, column: 8, scope: !2017)
!2111 = !DILocation(line: 721, column: 15, scope: !2017, atomGroup: 19, atomRank: 1)
!2112 = !DILocation(line: 722, column: 19, scope: !2017)
!2113 = !DILocation(line: 722, column: 15, scope: !2017)
!2114 = !DILocation(line: 722, column: 5, scope: !2017)
!2115 = !DILocation(line: 723, column: 18, scope: !2017)
!2116 = !DILocation(line: 723, column: 14, scope: !2017)
!2117 = !DILocation(line: 723, column: 5, scope: !2017)
!2118 = !DILocation(line: 724, column: 8, scope: !2017)
!2119 = !DILocation(line: 724, column: 13, scope: !2017, atomGroup: 20, atomRank: 1)
!2120 = !DILocation(line: 725, column: 17, scope: !2121)
!2121 = distinct !DILexicalBlock(scope: !2017, file: !26, line: 725, column: 9)
!2122 = !DILocation(line: 725, column: 23, scope: !2121)
!2123 = !DILocation(line: 725, column: 23, scope: !2121, atomGroup: 21, atomRank: 2)
!2124 = !DILocation(line: 0, scope: !2121)
!2125 = !DILocation(line: 725, column: 9, scope: !2121, atomGroup: 21, atomRank: 1)
!2126 = !DILocation(line: 726, column: 37, scope: !2127)
!2127 = distinct !DILexicalBlock(scope: !2121, file: !26, line: 725, column: 32)
!2128 = !DILocation(line: 726, column: 31, scope: !2127)
!2129 = !DILocation(line: 726, column: 9, scope: !2127)
!2130 = !DILocation(line: 727, column: 20, scope: !2127, atomGroup: 22, atomRank: 1)
!2131 = !DILocation(line: 728, column: 41, scope: !2127)
!2132 = !DILocation(line: 728, column: 51, scope: !2127)
!2133 = !DILocation(line: 728, column: 43, scope: !2127, atomGroup: 23, atomRank: 2)
!2134 = !DILocation(line: 0, scope: !1393, inlinedAt: !2135)
!2135 = distinct !DILocation(line: 729, column: 9, scope: !2127)
!2136 = !DILocation(line: 512, column: 5, scope: !1393, inlinedAt: !2135)
!2137 = !DILocation(line: 514, column: 5, scope: !1393, inlinedAt: !2135)
!2138 = !DILocation(line: 515, column: 28, scope: !1393, inlinedAt: !2135)
!2139 = !DILocation(line: 515, column: 41, scope: !1393, inlinedAt: !2135)
!2140 = !DILocation(line: 515, column: 5, scope: !1393, inlinedAt: !2135)
!2141 = !DILocation(line: 0, scope: !1401, inlinedAt: !2135)
!2142 = !DILocation(line: 516, column: 75, scope: !1401, inlinedAt: !2135)
!2143 = !DILocation(line: 516, column: 70, scope: !1401, inlinedAt: !2135, atomGroup: 2, atomRank: 2)
!2144 = !DILocation(line: 516, column: 102, scope: !1401, inlinedAt: !2135)
!2145 = !DILocation(line: 516, column: 115, scope: !1401, inlinedAt: !2135)
!2146 = !DILocation(line: 516, column: 133, scope: !1401, inlinedAt: !2135)
!2147 = !DILocation(line: 516, column: 128, scope: !1401, inlinedAt: !2135)
!2148 = !DILocation(line: 516, column: 145, scope: !1401, inlinedAt: !2135)
!2149 = !DILocation(line: 516, column: 125, scope: !1401, inlinedAt: !2135, atomGroup: 3, atomRank: 2)
!2150 = !DILocation(line: 516, column: 190, scope: !1401, inlinedAt: !2135)
!2151 = !DILocation(line: 516, column: 185, scope: !1401, inlinedAt: !2135, atomGroup: 4, atomRank: 2)
!2152 = !DILocation(line: 516, column: 223, scope: !1401, inlinedAt: !2135)
!2153 = !DILocation(line: 517, column: 5, scope: !1393, inlinedAt: !2135)
!2154 = !DILocation(line: 518, column: 1, scope: !1393, inlinedAt: !2135)
!2155 = !DILocation(line: 730, column: 16, scope: !2156)
!2156 = distinct !DILexicalBlock(scope: !2127, file: !26, line: 730, column: 13)
!2157 = !DILocation(line: 730, column: 22, scope: !2156)
!2158 = !DILocation(line: 730, column: 22, scope: !2156, atomGroup: 24, atomRank: 2)
!2159 = !DILocation(line: 0, scope: !2156)
!2160 = !DILocation(line: 730, column: 22, scope: !2156, atomGroup: 24, atomRank: 1)
!2161 = !DILocation(line: 731, column: 23, scope: !2162)
!2162 = distinct !DILexicalBlock(scope: !2156, file: !26, line: 730, column: 27)
!2163 = !DILocation(line: 731, column: 23, scope: !2162, atomGroup: 25, atomRank: 2)
!2164 = !DILocation(line: 731, column: 21, scope: !2162, atomGroup: 25, atomRank: 1)
!2165 = !DILocation(line: 732, column: 24, scope: !2162)
!2166 = !DILocation(line: 732, column: 24, scope: !2162, atomGroup: 26, atomRank: 2)
!2167 = !DILocation(line: 732, column: 22, scope: !2162, atomGroup: 26, atomRank: 1)
!2168 = !DILocation(line: 733, column: 9, scope: !2162)
!2169 = !DILocation(line: 734, column: 36, scope: !2170)
!2170 = distinct !DILexicalBlock(scope: !2156, file: !26, line: 733, column: 16)
!2171 = !DILocation(line: 734, column: 23, scope: !2170, atomGroup: 27, atomRank: 2)
!2172 = !DILocation(line: 734, column: 21, scope: !2170, atomGroup: 27, atomRank: 1)
!2173 = !DILocation(line: 735, column: 24, scope: !2170)
!2174 = !DILocation(line: 735, column: 24, scope: !2170, atomGroup: 28, atomRank: 2)
!2175 = !DILocation(line: 735, column: 22, scope: !2170, atomGroup: 28, atomRank: 1)
!2176 = !DILocation(line: 738, column: 37, scope: !2177)
!2177 = distinct !DILexicalBlock(scope: !2121, file: !26, line: 737, column: 12)
!2178 = !DILocation(line: 738, column: 31, scope: !2177)
!2179 = !DILocation(line: 738, column: 9, scope: !2177)
!2180 = !DILocation(line: 739, column: 20, scope: !2177, atomGroup: 29, atomRank: 1)
!2181 = !DILocation(line: 740, column: 44, scope: !2177)
!2182 = !DILocation(line: 740, column: 44, scope: !2177, atomGroup: 30, atomRank: 2)
!2183 = !DILocation(line: 741, column: 9, scope: !2177)
!2184 = !DILocation(line: 742, column: 16, scope: !2185)
!2185 = distinct !DILexicalBlock(scope: !2177, file: !26, line: 742, column: 13)
!2186 = !DILocation(line: 742, column: 22, scope: !2185)
!2187 = !DILocation(line: 742, column: 22, scope: !2185, atomGroup: 31, atomRank: 2)
!2188 = !DILocation(line: 0, scope: !2185)
!2189 = !DILocation(line: 742, column: 22, scope: !2185, atomGroup: 31, atomRank: 1)
!2190 = !DILocation(line: 743, column: 23, scope: !2191)
!2191 = distinct !DILexicalBlock(scope: !2185, file: !26, line: 742, column: 27)
!2192 = !DILocation(line: 743, column: 23, scope: !2191, atomGroup: 32, atomRank: 2)
!2193 = !DILocation(line: 743, column: 21, scope: !2191, atomGroup: 32, atomRank: 1)
!2194 = !DILocation(line: 744, column: 24, scope: !2191)
!2195 = !DILocation(line: 744, column: 24, scope: !2191, atomGroup: 33, atomRank: 2)
!2196 = !DILocation(line: 744, column: 22, scope: !2191, atomGroup: 33, atomRank: 1)
!2197 = !DILocation(line: 745, column: 9, scope: !2191)
!2198 = !DILocation(line: 746, column: 23, scope: !2199)
!2199 = distinct !DILexicalBlock(scope: !2185, file: !26, line: 745, column: 16)
!2200 = !DILocation(line: 746, column: 23, scope: !2199, atomGroup: 34, atomRank: 2)
!2201 = !DILocation(line: 746, column: 21, scope: !2199, atomGroup: 34, atomRank: 1)
!2202 = !DILocation(line: 747, column: 24, scope: !2199)
!2203 = !DILocation(line: 747, column: 24, scope: !2199, atomGroup: 35, atomRank: 2)
!2204 = !DILocation(line: 747, column: 22, scope: !2199, atomGroup: 35, atomRank: 1)
!2205 = !DILocation(line: 750, column: 19, scope: !2017)
!2206 = !DILocation(line: 750, column: 15, scope: !2017)
!2207 = !DILocation(line: 750, column: 5, scope: !2017)
!2208 = !DILocation(line: 751, column: 12, scope: !2017)
!2209 = !DILocation(line: 751, column: 14, scope: !2017, atomGroup: 36, atomRank: 1)
!2210 = !DILocation(line: 752, column: 18, scope: !2017)
!2211 = !DILocation(line: 752, column: 14, scope: !2017)
!2212 = !DILocation(line: 752, column: 5, scope: !2017)
!2213 = !DILocation(line: 753, column: 30, scope: !2017)
!2214 = !DILocation(line: 753, column: 43, scope: !2017)
!2215 = !DILocation(line: 753, column: 28, scope: !2017, atomGroup: 37, atomRank: 2)
!2216 = !DILocation(line: 753, column: 18, scope: !2017)
!2217 = !DILocation(line: 753, column: 20, scope: !2017, atomGroup: 37, atomRank: 1)
!2218 = !DILocation(line: 754, column: 18, scope: !2017)
!2219 = !DILocation(line: 754, column: 14, scope: !2017)
!2220 = !DILocation(line: 754, column: 5, scope: !2017)
!2221 = !DILocation(line: 755, column: 8, scope: !2017)
!2222 = !DILocation(line: 755, column: 12, scope: !2017, atomGroup: 38, atomRank: 1)
!2223 = !DILocation(line: 756, column: 19, scope: !2017)
!2224 = !DILocation(line: 756, column: 32, scope: !2017)
!2225 = !DILocation(line: 756, column: 46, scope: !2017, atomGroup: 39, atomRank: 2)
!2226 = !DILocation(line: 756, column: 8, scope: !2017)
!2227 = !DILocation(line: 756, column: 17, scope: !2017, atomGroup: 39, atomRank: 1)
!2228 = !DILocation(line: 757, column: 9, scope: !2229)
!2229 = distinct !DILexicalBlock(scope: !2017, file: !26, line: 757, column: 9)
!2230 = !DILocation(line: 757, column: 21, scope: !2229)
!2231 = !DILocation(line: 757, column: 21, scope: !2229, atomGroup: 40, atomRank: 2)
!2232 = !DILocation(line: 757, column: 21, scope: !2229, atomGroup: 40, atomRank: 1)
!2233 = !DILocation(line: 758, column: 27, scope: !2234)
!2234 = distinct !DILexicalBlock(scope: !2229, file: !26, line: 757, column: 26)
!2235 = !DILocation(line: 758, column: 23, scope: !2234, atomGroup: 41, atomRank: 2)
!2236 = !DILocation(line: 758, column: 21, scope: !2234, atomGroup: 41, atomRank: 1)
!2237 = !DILocation(line: 759, column: 5, scope: !2234)
!2238 = !DILocation(line: 760, column: 12, scope: !2239)
!2239 = distinct !DILexicalBlock(scope: !2017, file: !26, line: 760, column: 9)
!2240 = !DILocation(line: 760, column: 18, scope: !2239)
!2241 = !DILocation(line: 760, column: 18, scope: !2239, atomGroup: 42, atomRank: 2)
!2242 = !DILocation(line: 760, column: 18, scope: !2239, atomGroup: 42, atomRank: 1)
!2243 = !DILocation(line: 763, column: 25, scope: !2244)
!2244 = distinct !DILexicalBlock(scope: !2239, file: !26, line: 763, column: 16)
!2245 = !DILocation(line: 763, column: 25, scope: !2244, atomGroup: 45, atomRank: 2)
!2246 = !DILocation(line: 763, column: 25, scope: !2244, atomGroup: 45, atomRank: 1)
!2247 = !DILocation(line: 0, scope: !2239)
!2248 = !DILocation(line: 768, column: 1, scope: !2017)
!2249 = !DILocation(line: 768, column: 1, scope: !2017, atomGroup: 49, atomRank: 1)
!2250 = distinct !DISubprogram(name: "EftAura_SpawnSparks", scope: !26, file: !26, line: 771, type: !2251, scopeLine: 771, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2253, keyInstructions: true)
!2251 = !DISubroutineType(types: !2252)
!2252 = !{null, !1499, !29, !29, !29}
!2253 = !{!2254, !2255, !2256, !2257, !2258, !2259, !2260, !2261, !2262, !2263, !2264, !2265, !2266, !2267, !2268, !2269, !2273, !2274, !2275, !2276, !2277}
!2254 = !DILocalVariable(name: "aura", arg: 1, scope: !2250, file: !26, line: 771, type: !1499)
!2255 = !DILocalVariable(name: "objId", arg: 2, scope: !2250, file: !26, line: 771, type: !29)
!2256 = !DILocalVariable(name: "emitter", arg: 3, scope: !2250, file: !26, line: 771, type: !29)
!2257 = !DILocalVariable(name: "once", arg: 4, scope: !2250, file: !26, line: 771, type: !29)
!2258 = !DILocalVariable(name: "pos", scope: !2250, file: !26, line: 772, type: !4)
!2259 = !DILocalVariable(name: "nodePos", scope: !2250, file: !26, line: 773, type: !4)
!2260 = !DILocalVariable(name: "delta", scope: !2250, file: !26, line: 774, type: !4)
!2261 = !DILocalVariable(name: "d", scope: !2250, file: !26, line: 775, type: !4)
!2262 = !DILocalVariable(name: "offset", scope: !2250, file: !26, line: 776, type: !4)
!2263 = !DILocalVariable(name: "count", scope: !2250, file: !26, line: 777, type: !29)
!2264 = !DILocalVariable(name: "step", scope: !2250, file: !26, line: 778, type: !13)
!2265 = !DILocalVariable(name: "len", scope: !2250, file: !26, line: 779, type: !13)
!2266 = !DILocalVariable(name: "node", scope: !2250, file: !26, line: 780, type: !29)
!2267 = !DILocalVariable(name: "kind", scope: !2250, file: !26, line: 781, type: !29)
!2268 = !DILocalVariable(name: "i", scope: !2250, file: !26, line: 782, type: !29)
!2269 = !DILocalVariable(name: "__r2l49", scope: !2270, file: !26, line: 800, type: !9)
!2270 = distinct !DILexicalBlock(scope: !2271, file: !26, line: 800, column: 10)
!2271 = distinct !DILexicalBlock(scope: !2272, file: !26, line: 799, column: 33)
!2272 = distinct !DILexicalBlock(scope: !2250, file: !26, line: 799, column: 5)
!2273 = !DILocalVariable(name: "__r2l50", scope: !2270, file: !26, line: 800, type: !31)
!2274 = !DILocalVariable(name: "__r2l51", scope: !2270, file: !26, line: 800, type: !29)
!2275 = !DILocalVariable(name: "__r2l52", scope: !2270, file: !26, line: 800, type: !29)
!2276 = !DILocalVariable(name: "__r2l53", scope: !2270, file: !26, line: 800, type: !29)
!2277 = !DILocalVariable(name: "__r2l54", scope: !2270, file: !26, line: 800, type: !1499)
!2278 = distinct !DIAssignID()
!2279 = !DILocation(line: 0, scope: !2250)
!2280 = distinct !DIAssignID()
!2281 = distinct !DIAssignID()
!2282 = distinct !DIAssignID()
!2283 = distinct !DIAssignID()
!2284 = !DILocation(line: 772, column: 5, scope: !2250)
!2285 = !DILocation(line: 773, column: 5, scope: !2250)
!2286 = !DILocation(line: 774, column: 5, scope: !2250)
!2287 = !DILocation(line: 775, column: 5, scope: !2250)
!2288 = !DILocation(line: 776, column: 5, scope: !2250)
!2289 = !DILocation(line: 784, column: 12, scope: !2250)
!2290 = !DILocation(line: 784, column: 25, scope: !2250)
!2291 = !DILocation(line: 784, column: 43, scope: !2250)
!2292 = !DILocation(line: 784, column: 35, scope: !2250, atomGroup: 2, atomRank: 2)
!2293 = !DILocation(line: 785, column: 5, scope: !2250)
!2294 = !DILocation(line: 786, column: 12, scope: !2250)
!2295 = !DILocation(line: 786, column: 25, scope: !2250)
!2296 = !DILocation(line: 786, column: 40, scope: !2250, atomGroup: 3, atomRank: 2)
!2297 = !DILocation(line: 787, column: 40, scope: !2250)
!2298 = !DILocation(line: 787, column: 40, scope: !2250, atomGroup: 4, atomRank: 2)
!2299 = !DILocation(line: 788, column: 28, scope: !2250)
!2300 = !DILocation(line: 788, column: 22, scope: !2250)
!2301 = !DILocation(line: 788, column: 5, scope: !2250)
!2302 = !DILocation(line: 789, column: 5, scope: !2250)
!2303 = !DILocation(line: 790, column: 14, scope: !2304, atomGroup: 5, atomRank: 2)
!2304 = distinct !DILexicalBlock(scope: !2250, file: !26, line: 790, column: 9)
!2305 = !DILocation(line: 790, column: 14, scope: !2304, atomGroup: 5, atomRank: 1)
!2306 = !DILocation(line: 791, column: 9, scope: !2307)
!2307 = distinct !DILexicalBlock(scope: !2304, file: !26, line: 790, column: 20)
!2308 = !DILocation(line: 792, column: 9, scope: !2307)
!2309 = !DILocation(line: 793, column: 26, scope: !2307)
!2310 = !DILocation(line: 793, column: 15, scope: !2307, atomGroup: 6, atomRank: 2)
!2311 = !DILocation(line: 794, column: 9, scope: !2307)
!2312 = !DILocation(line: 795, column: 18, scope: !2313, atomGroup: 7, atomRank: 2)
!2313 = distinct !DILexicalBlock(scope: !2307, file: !26, line: 795, column: 13)
!2314 = !DILocation(line: 795, column: 18, scope: !2313, atomGroup: 7, atomRank: 1)
!2315 = !DILocation(line: 796, column: 25, scope: !2316)
!2316 = distinct !DILexicalBlock(scope: !2313, file: !26, line: 795, column: 25)
!2317 = !DILocation(line: 796, column: 32, scope: !2316, atomGroup: 8, atomRank: 3)
!2318 = !DILocation(line: 796, column: 21, scope: !2316, atomGroup: 8, atomRank: 2)
!2319 = !DILocation(line: 799, column: 19, scope: !2272, atomGroup: 238, atomRank: 1)
!2320 = !DILocation(line: 799, column: 5, scope: !2250, atomGroup: 239, atomRank: 1)
!2321 = !DILocation(line: 800, column: 41, scope: !2270)
!2322 = !DILocation(line: 800, column: 36, scope: !2270)
!2323 = !DILocation(line: 800, column: 53, scope: !2270, atomGroup: 12, atomRank: 2)
!2324 = !DILocation(line: 0, scope: !2270)
!2325 = !DILocation(line: 800, column: 227, scope: !2270)
!2326 = !DILocation(line: 801, column: 13, scope: !2327, atomGroup: 18, atomRank: 1)
!2327 = distinct !DILexicalBlock(scope: !2271, file: !26, line: 801, column: 13)
!2328 = distinct !{!2328, !2329, !2330}
!2329 = !DILocation(line: 799, column: 5, scope: !2250)
!2330 = !DILocation(line: 804, column: 5, scope: !2250)
!2331 = !DILocation(line: 805, column: 1, scope: !2250)
!2332 = !DILocation(line: 805, column: 1, scope: !2250, atomGroup: 22, atomRank: 1)
!2333 = distinct !DISubprogram(name: "EftAura_StepSparks", scope: !26, file: !26, line: 808, type: !2334, scopeLine: 808, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2336, keyInstructions: true)
!2334 = !DISubroutineType(types: !2335)
!2335 = !{null, !1499, !29}
!2336 = !{!2337, !2338, !2339, !2340, !2341, !2342, !2343, !2344, !2345, !2346, !2347, !2348, !2349}
!2337 = !DILocalVariable(name: "aura", arg: 1, scope: !2333, file: !26, line: 808, type: !1499)
!2338 = !DILocalVariable(name: "objId", arg: 2, scope: !2333, file: !26, line: 808, type: !29)
!2339 = !DILocalVariable(name: "tmp", scope: !2333, file: !26, line: 809, type: !4)
!2340 = !DILocalVariable(name: "nodePos", scope: !2333, file: !26, line: 810, type: !4)
!2341 = !DILocalVariable(name: "move", scope: !2333, file: !26, line: 811, type: !4)
!2342 = !DILocalVariable(name: "link", scope: !2333, file: !26, line: 812, type: !1986)
!2343 = !DILocalVariable(name: "s", scope: !2333, file: !26, line: 813, type: !1945)
!2344 = !DILocalVariable(name: "pos", scope: !2333, file: !26, line: 814, type: !3)
!2345 = !DILocalVariable(name: "drift", scope: !2333, file: !26, line: 815, type: !3)
!2346 = !DILocalVariable(name: "one", scope: !2333, file: !26, line: 816, type: !13)
!2347 = !DILocalVariable(name: "t", scope: !2333, file: !26, line: 817, type: !13)
!2348 = !DILocalVariable(name: "fadeOut", scope: !2333, file: !26, line: 818, type: !13)
!2349 = !DILocalVariable(name: "node", scope: !2333, file: !26, line: 819, type: !29)
!2350 = distinct !DIAssignID()
!2351 = !DILocation(line: 0, scope: !2333)
!2352 = distinct !DIAssignID()
!2353 = distinct !DIAssignID()
!2354 = !DILocation(line: 809, column: 5, scope: !2333)
!2355 = !DILocation(line: 810, column: 5, scope: !2333)
!2356 = !DILocation(line: 811, column: 5, scope: !2333)
!2357 = !DILocation(line: 821, column: 5, scope: !2333)
!2358 = !DILocation(line: 822, column: 13, scope: !2333)
!2359 = !DILocation(line: 822, column: 27, scope: !2333, atomGroup: 2, atomRank: 2)
!2360 = !DILocation(line: 823, column: 12, scope: !2333)
!2361 = !DILocation(line: 823, column: 18, scope: !2333, atomGroup: 241, atomRank: 1)
!2362 = !DILocation(line: 823, column: 5, scope: !2333, atomGroup: 242, atomRank: 1)
!2363 = !DILocation(line: 825, column: 16, scope: !2364)
!2364 = distinct !DILexicalBlock(scope: !2365, file: !26, line: 825, column: 13)
!2365 = distinct !DILexicalBlock(scope: !2333, file: !26, line: 823, column: 24)
!2366 = !DILocation(line: 825, column: 13, scope: !2364)
!2367 = !DILocation(line: 825, column: 22, scope: !2364, atomGroup: 6, atomRank: 2)
!2368 = !DILocation(line: 825, column: 22, scope: !2364, atomGroup: 6, atomRank: 1)
!2369 = !DILocation(line: 826, column: 18, scope: !2370)
!2370 = distinct !DILexicalBlock(scope: !2371, file: !26, line: 826, column: 13)
!2371 = distinct !DILexicalBlock(scope: !2364, file: !26, line: 825, column: 32)
!2372 = !DILocation(line: 826, column: 27, scope: !2370)
!2373 = !DILocation(line: 826, column: 22, scope: !2370, atomGroup: 7, atomRank: 2)
!2374 = !DILocation(line: 826, column: 13, scope: !2370, atomGroup: 7, atomRank: 1)
!2375 = !DILocation(line: 827, column: 52, scope: !2376)
!2376 = distinct !DILexicalBlock(scope: !2370, file: !26, line: 826, column: 34)
!2377 = !DILocation(line: 827, column: 49, scope: !2376)
!2378 = !DILocation(line: 827, column: 13, scope: !2376)
!2379 = !DILocation(line: 828, column: 24, scope: !2376)
!2380 = !DILocation(line: 828, column: 24, scope: !2376, atomGroup: 8, atomRank: 2)
!2381 = !DILocation(line: 828, column: 19, scope: !2376, atomGroup: 8, atomRank: 1)
!2382 = !DILocation(line: 829, column: 23, scope: !2376)
!2383 = !DILocation(line: 829, column: 37, scope: !2376)
!2384 = !DILocation(line: 829, column: 37, scope: !2376, atomGroup: 9, atomRank: 2)
!2385 = !DILocation(line: 829, column: 21, scope: !2376, atomGroup: 9, atomRank: 1)
!2386 = !DILocation(line: 830, column: 13, scope: !2376)
!2387 = !DILocation(line: 830, column: 27, scope: !2376)
!2388 = !DILocation(line: 830, column: 37, scope: !2376, atomGroup: 10, atomRank: 1)
!2389 = !DILocation(line: 831, column: 9, scope: !2376)
!2390 = !DILocation(line: 832, column: 23, scope: !2391, atomGroup: 11, atomRank: 2)
!2391 = distinct !DILexicalBlock(scope: !2370, file: !26, line: 831, column: 16)
!2392 = !DILocation(line: 833, column: 23, scope: !2391)
!2393 = !DILocation(line: 833, column: 47, scope: !2391)
!2394 = !DILocation(line: 833, column: 29, scope: !2391)
!2395 = !DILocation(line: 833, column: 13, scope: !2391)
!2396 = !DILocation(line: 834, column: 20, scope: !2391)
!2397 = !DILocation(line: 834, column: 42, scope: !2391)
!2398 = !DILocation(line: 834, column: 51, scope: !2391)
!2399 = !DILocation(line: 834, column: 51, scope: !2391, atomGroup: 12, atomRank: 2)
!2400 = !DILocation(line: 835, column: 22, scope: !2401, atomGroup: 13, atomRank: 2)
!2401 = distinct !DILexicalBlock(scope: !2391, file: !26, line: 835, column: 17)
!2402 = !DILocation(line: 835, column: 22, scope: !2401, atomGroup: 13, atomRank: 1)
!2403 = !DILocation(line: 836, column: 42, scope: !2404)
!2404 = distinct !DILexicalBlock(scope: !2401, file: !26, line: 835, column: 28)
!2405 = !DILocation(line: 836, column: 39, scope: !2404)
!2406 = !DILocation(line: 836, column: 17, scope: !2404)
!2407 = !DILocation(line: 837, column: 17, scope: !2404)
!2408 = !DILocation(line: 838, column: 44, scope: !2404)
!2409 = !DILocation(line: 838, column: 17, scope: !2404)
!2410 = !DILocation(line: 839, column: 17, scope: !2404)
!2411 = !DILocation(line: 840, column: 13, scope: !2404)
!2412 = !DILocation(line: 841, column: 20, scope: !2391)
!2413 = !DILocation(line: 841, column: 22, scope: !2391, atomGroup: 14, atomRank: 1)
!2414 = !DILocation(line: 842, column: 35, scope: !2391)
!2415 = !DILocation(line: 842, column: 31, scope: !2391)
!2416 = !DILocation(line: 842, column: 43, scope: !2391)
!2417 = !DILocation(line: 842, column: 13, scope: !2391)
!2418 = !DILocation(line: 843, column: 25, scope: !2391, atomGroup: 15, atomRank: 2)
!2419 = !DILocation(line: 844, column: 22, scope: !2391)
!2420 = !DILocation(line: 844, column: 13, scope: !2391)
!2421 = !DILocation(line: 845, column: 20, scope: !2391)
!2422 = !DILocation(line: 845, column: 29, scope: !2391)
!2423 = !DILocation(line: 845, column: 24, scope: !2391, atomGroup: 16, atomRank: 2)
!2424 = !DILocation(line: 846, column: 25, scope: !2391)
!2425 = !DILocation(line: 846, column: 38, scope: !2391)
!2426 = !DILocation(line: 846, column: 49, scope: !2391)
!2427 = !DILocation(line: 846, column: 22, scope: !2391)
!2428 = !DILocation(line: 846, column: 22, scope: !2391, atomGroup: 17, atomRank: 2)
!2429 = !DILocation(line: 846, column: 22, scope: !2391, atomGroup: 17, atomRank: 1)
!2430 = !DILocation(line: 847, column: 25, scope: !2391)
!2431 = !DILocation(line: 847, column: 38, scope: !2391)
!2432 = !DILocation(line: 847, column: 48, scope: !2391)
!2433 = !DILocation(line: 847, column: 22, scope: !2391, atomGroup: 18, atomRank: 2)
!2434 = !DILocation(line: 847, column: 22, scope: !2391, atomGroup: 18, atomRank: 1)
!2435 = !DILocation(line: 848, column: 13, scope: !2391)
!2436 = !DILocation(line: 849, column: 22, scope: !2391, atomGroup: 19, atomRank: 1)
!2437 = !DILocation(line: 850, column: 26, scope: !2391)
!2438 = !DILocation(line: 850, column: 16, scope: !2391)
!2439 = !DILocation(line: 850, column: 20, scope: !2391)
!2440 = !DILocation(line: 850, column: 20, scope: !2391, atomGroup: 20, atomRank: 2)
!2441 = !DILocation(line: 850, column: 20, scope: !2391, atomGroup: 20, atomRank: 1)
!2442 = !DILocation(line: 851, column: 24, scope: !2443, atomGroup: 21, atomRank: 2)
!2443 = distinct !DILexicalBlock(scope: !2391, file: !26, line: 851, column: 17)
!2444 = !DILocation(line: 851, column: 24, scope: !2443, atomGroup: 21, atomRank: 1)
!2445 = !DILocation(line: 853, column: 31, scope: !2446, atomGroup: 23, atomRank: 2)
!2446 = distinct !DILexicalBlock(scope: !2443, file: !26, line: 853, column: 24)
!2447 = !DILocation(line: 853, column: 31, scope: !2446, atomGroup: 23, atomRank: 1)
!2448 = !DILocation(line: 0, scope: !2443)
!2449 = !DILocation(line: 856, column: 23, scope: !2391)
!2450 = !DILocation(line: 856, column: 36, scope: !2391)
!2451 = !DILocation(line: 856, column: 36, scope: !2391, atomGroup: 25, atomRank: 2)
!2452 = !DILocation(line: 857, column: 20, scope: !2453)
!2453 = distinct !DILexicalBlock(scope: !2391, file: !26, line: 857, column: 17)
!2454 = !DILocation(line: 857, column: 30, scope: !2453)
!2455 = !DILocation(line: 857, column: 25, scope: !2453)
!2456 = !DILocation(line: 857, column: 34, scope: !2453, atomGroup: 26, atomRank: 2)
!2457 = !DILocation(line: 857, column: 34, scope: !2453, atomGroup: 26, atomRank: 1)
!2458 = !DILocation(line: 858, column: 26, scope: !2459)
!2459 = distinct !DILexicalBlock(scope: !2460, file: !26, line: 858, column: 21)
!2460 = distinct !DILexicalBlock(scope: !2453, file: !26, line: 857, column: 46)
!2461 = !DILocation(line: 858, column: 32, scope: !2459)
!2462 = !DILocation(line: 858, column: 32, scope: !2459, atomGroup: 27, atomRank: 2)
!2463 = !DILocation(line: 858, column: 21, scope: !2459, atomGroup: 27, atomRank: 1)
!2464 = !DILocation(line: 859, column: 30, scope: !2465, atomGroup: 28, atomRank: 2)
!2465 = distinct !DILexicalBlock(scope: !2459, file: !26, line: 858, column: 38)
!2466 = !DILocation(line: 859, column: 30, scope: !2465, atomGroup: 28, atomRank: 1)
!2467 = !DILocation(line: 860, column: 48, scope: !2465)
!2468 = !DILocation(line: 860, column: 38, scope: !2465)
!2469 = !DILocation(line: 860, column: 50, scope: !2465, atomGroup: 29, atomRank: 2)
!2470 = !DILocation(line: 861, column: 17, scope: !2465)
!2471 = !DILocation(line: 862, column: 37, scope: !2472)
!2472 = distinct !DILexicalBlock(scope: !2453, file: !26, line: 862, column: 24)
!2473 = !DILocation(line: 862, column: 49, scope: !2472, atomGroup: 30, atomRank: 2)
!2474 = !DILocation(line: 862, column: 49, scope: !2472, atomGroup: 30, atomRank: 1)
!2475 = !DILocation(line: 0, scope: !2453)
!2476 = !DILocation(line: 865, column: 40, scope: !2391)
!2477 = !DILocation(line: 865, column: 22, scope: !2391)
!2478 = !DILocation(line: 865, column: 24, scope: !2391)
!2479 = !DILocation(line: 865, column: 24, scope: !2391, atomGroup: 32, atomRank: 2)
!2480 = !DILocation(line: 866, column: 28, scope: !2481, atomGroup: 33, atomRank: 2)
!2481 = distinct !DILexicalBlock(scope: !2391, file: !26, line: 866, column: 17)
!2482 = !DILocation(line: 866, column: 28, scope: !2481, atomGroup: 33, atomRank: 1)
!2483 = !DILocation(line: 0, scope: !2391)
!2484 = !DILocation(line: 869, column: 20, scope: !2391, atomGroup: 35, atomRank: 2)
!2485 = !DILocation(line: 869, column: 20, scope: !2391, atomGroup: 35, atomRank: 1)
!2486 = !DILocation(line: 870, column: 24, scope: !2391, atomGroup: 36, atomRank: 2)
!2487 = !DILocation(line: 873, column: 24, scope: !2488, atomGroup: 37, atomRank: 2)
!2488 = distinct !DILexicalBlock(scope: !2364, file: !26, line: 872, column: 16)
!2489 = !DILocation(line: 823, column: 18, scope: !2333, atomGroup: 3, atomRank: 1)
!2490 = !DILocation(line: 823, column: 5, scope: !2333, atomGroup: 4, atomRank: 1)
!2491 = distinct !{!2491, !2492, !2493}
!2492 = !DILocation(line: 823, column: 5, scope: !2333)
!2493 = !DILocation(line: 875, column: 5, scope: !2333)
!2494 = !DILocation(line: 876, column: 1, scope: !2333)
!2495 = !DILocation(line: 876, column: 1, scope: !2333, atomGroup: 38, atomRank: 1)
!2496 = distinct !DISubprogram(name: "EftAura_UpdateSparks", scope: !26, file: !26, line: 879, type: !2497, scopeLine: 879, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2499, keyInstructions: true)
!2497 = !DISubroutineType(types: !2498)
!2498 = !{null, !1499, !29, !373}
!2499 = !{!2500, !2501, !2502, !2503}
!2500 = !DILocalVariable(name: "aura", arg: 1, scope: !2496, file: !26, line: 879, type: !1499)
!2501 = !DILocalVariable(name: "objId", arg: 2, scope: !2496, file: !26, line: 879, type: !29)
!2502 = !DILocalVariable(name: "state", arg: 3, scope: !2496, file: !26, line: 879, type: !373)
!2503 = !DILocalVariable(name: "i", scope: !2496, file: !26, line: 880, type: !29)
!2504 = !DILocation(line: 0, scope: !2496)
!2505 = !DILocation(line: 882, column: 11, scope: !2506)
!2506 = distinct !DILexicalBlock(scope: !2496, file: !26, line: 882, column: 9)
!2507 = !DILocation(line: 882, column: 18, scope: !2506)
!2508 = !DILocation(line: 882, column: 18, scope: !2506, atomGroup: 1, atomRank: 2)
!2509 = !DILocation(line: 882, column: 9, scope: !2506, atomGroup: 1, atomRank: 1)
!2510 = !DILocation(line: 884, column: 13, scope: !2511)
!2511 = distinct !DILexicalBlock(scope: !2512, file: !26, line: 883, column: 34)
!2512 = distinct !DILexicalBlock(scope: !2513, file: !26, line: 883, column: 9)
!2513 = distinct !DILexicalBlock(scope: !2506, file: !26, line: 882, column: 24)
!2514 = !DILocation(line: 886, column: 16, scope: !2513)
!2515 = !DILocation(line: 886, column: 16, scope: !2513, atomGroup: 7, atomRank: 2)
!2516 = !DILocation(line: 886, column: 16, scope: !2513, atomGroup: 7, atomRank: 1)
!2517 = !DILocation(line: 887, column: 5, scope: !2513)
!2518 = !DILocation(line: 888, column: 5, scope: !2496)
!2519 = !DILocation(line: 889, column: 1, scope: !2496, atomGroup: 8, atomRank: 1)
!2520 = distinct !DISubprogram(name: "EftAura_DrawSparks", scope: !26, file: !26, line: 892, type: !2521, scopeLine: 892, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2523, keyInstructions: true)
!2521 = !DISubroutineType(types: !2522)
!2522 = !{null, !1499, !29, !13}
!2523 = !{!2524, !2525, !2526, !2527, !2528, !2530, !2531}
!2524 = !DILocalVariable(name: "aura", arg: 1, scope: !2520, file: !26, line: 892, type: !1499)
!2525 = !DILocalVariable(name: "objId", arg: 2, scope: !2520, file: !26, line: 892, type: !29)
!2526 = !DILocalVariable(name: "alpha", arg: 3, scope: !2520, file: !26, line: 892, type: !13)
!2527 = !DILocalVariable(name: "link", scope: !2520, file: !26, line: 893, type: !1986)
!2528 = !DILocalVariable(name: "tex", scope: !2520, file: !26, line: 894, type: !2529)
!2529 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!2530 = !DILocalVariable(name: "s", scope: !2520, file: !26, line: 895, type: !1945)
!2531 = !DILocalVariable(name: "a", scope: !2520, file: !26, line: 896, type: !13)
!2532 = !DILocation(line: 0, scope: !2520)
!2533 = !DILocation(line: 893, column: 60, scope: !2520)
!2534 = !DILocation(line: 893, column: 74, scope: !2520, atomGroup: 1, atomRank: 2)
!2535 = !DILocation(line: 894, column: 47, scope: !2520, atomGroup: 2, atomRank: 2)
!2536 = !DILocation(line: 898, column: 15, scope: !2537)
!2537 = distinct !DILexicalBlock(scope: !2520, file: !26, line: 898, column: 9)
!2538 = !DILocation(line: 898, column: 21, scope: !2537)
!2539 = !DILocation(line: 898, column: 21, scope: !2537, atomGroup: 3, atomRank: 2)
!2540 = !DILocation(line: 898, column: 21, scope: !2537, atomGroup: 3, atomRank: 1)
!2541 = !DILocation(line: 901, column: 19, scope: !2542)
!2542 = distinct !DILexicalBlock(scope: !2537, file: !26, line: 900, column: 12)
!2543 = !DILocation(line: 901, column: 33, scope: !2542)
!2544 = !DILocation(line: 901, column: 25, scope: !2542)
!2545 = !DILocation(line: 901, column: 39, scope: !2542, atomGroup: 5, atomRank: 2)
!2546 = !DILocation(line: 0, scope: !2537)
!2547 = !DILocation(line: 903, column: 12, scope: !2520)
!2548 = !DILocation(line: 903, column: 18, scope: !2520, atomGroup: 278, atomRank: 1)
!2549 = !DILocation(line: 903, column: 5, scope: !2520, atomGroup: 279, atomRank: 1)
!2550 = !DILocation(line: 905, column: 16, scope: !2551)
!2551 = distinct !DILexicalBlock(scope: !2552, file: !26, line: 905, column: 13)
!2552 = distinct !DILexicalBlock(scope: !2520, file: !26, line: 903, column: 24)
!2553 = !DILocation(line: 905, column: 13, scope: !2551)
!2554 = !DILocation(line: 905, column: 22, scope: !2551, atomGroup: 9, atomRank: 2)
!2555 = !DILocation(line: 905, column: 22, scope: !2551, atomGroup: 9, atomRank: 1)
!2556 = !DILocation(line: 906, column: 37, scope: !2557)
!2557 = distinct !DILexicalBlock(scope: !2551, file: !26, line: 905, column: 32)
!2558 = !DILocation(line: 906, column: 43, scope: !2557)
!2559 = !DILocation(line: 906, column: 45, scope: !2557)
!2560 = !DILocation(line: 906, column: 28, scope: !2557)
!2561 = !DILocation(line: 906, column: 78, scope: !2557)
!2562 = !DILocation(line: 906, column: 80, scope: !2557)
!2563 = !DILocation(line: 906, column: 63, scope: !2557)
!2564 = !DILocation(line: 906, column: 113, scope: !2557)
!2565 = !DILocation(line: 906, column: 115, scope: !2557)
!2566 = !DILocation(line: 906, column: 98, scope: !2557)
!2567 = !DILocation(line: 907, column: 42, scope: !2557)
!2568 = !DILocation(line: 907, column: 44, scope: !2557)
!2569 = !DILocation(line: 907, column: 60, scope: !2557)
!2570 = !DILocation(line: 907, column: 27, scope: !2557)
!2571 = !DILocation(line: 907, column: 69, scope: !2557)
!2572 = !DILocation(line: 907, column: 73, scope: !2557)
!2573 = !DILocation(line: 907, column: 83, scope: !2557)
!2574 = !DILocation(line: 907, column: 93, scope: !2557)
!2575 = !DILocation(line: 907, column: 99, scope: !2557)
!2576 = !DILocation(line: 907, column: 102, scope: !2557)
!2577 = !DILocation(line: 907, column: 111, scope: !2557)
!2578 = !DILocation(line: 907, column: 120, scope: !2557)
!2579 = !DILocation(line: 908, column: 33, scope: !2557)
!2580 = !DILocation(line: 908, column: 39, scope: !2557)
!2581 = !DILocation(line: 908, column: 74, scope: !2557)
!2582 = !DILocation(line: 908, column: 79, scope: !2557)
!2583 = !DILocation(line: 908, column: 65, scope: !2557)
!2584 = !DILocation(line: 908, column: 103, scope: !2557)
!2585 = !DILocation(line: 908, column: 100, scope: !2557)
!2586 = !DILocation(line: 906, column: 13, scope: !2557)
!2587 = !DILocation(line: 909, column: 9, scope: !2557)
!2588 = !DILocation(line: 910, column: 20, scope: !2552, atomGroup: 10, atomRank: 2)
!2589 = !DILocation(line: 903, column: 18, scope: !2520, atomGroup: 6, atomRank: 1)
!2590 = !DILocation(line: 903, column: 5, scope: !2520, atomGroup: 7, atomRank: 1)
!2591 = distinct !{!2591, !2592, !2593}
!2592 = !DILocation(line: 903, column: 5, scope: !2520)
!2593 = !DILocation(line: 911, column: 5, scope: !2520)
!2594 = !DILocation(line: 912, column: 1, scope: !2520, atomGroup: 11, atomRank: 1)
!2595 = !DISubprogram(name: "EftSpr_DrawRot", scope: !26, file: !26, line: 507, type: !2596, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2596 = !DISubroutineType(types: !2597)
!2597 = !{null, !246, !246, !246, !246, !13, !13, !13, !13, !13, !13, !13, !13, !29, !29, !29, !29, !29, !15, !29, !29, !403}
!2598 = distinct !DISubprogram(name: "EftAura_AllocFlame", scope: !26, file: !26, line: 915, type: !2599, scopeLine: 915, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2601, keyInstructions: true)
!2599 = !DISubroutineType(types: !2600)
!2600 = !{!1750}
!2601 = !{!2602}
!2602 = !DILocalVariable(name: "p", scope: !2598, file: !26, line: 916, type: !2603)
!2603 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1751, size: 32)
!2604 = !DILocation(line: 918, column: 9, scope: !2605)
!2605 = distinct !DILexicalBlock(scope: !2598, file: !26, line: 918, column: 9)
!2606 = !DILocation(line: 918, column: 23, scope: !2605)
!2607 = !DILocation(line: 918, column: 33, scope: !2605, atomGroup: 1, atomRank: 2)
!2608 = !DILocation(line: 918, column: 33, scope: !2605, atomGroup: 1, atomRank: 1)
!2609 = !DILocation(line: 0, scope: !2598)
!2610 = !DILocation(line: 920, column: 38, scope: !2611)
!2611 = distinct !DILexicalBlock(scope: !2605, file: !26, line: 918, column: 39)
!2612 = !DILocation(line: 920, column: 38, scope: !2611, atomGroup: 3, atomRank: 2)
!2613 = !DILocation(line: 920, column: 33, scope: !2611, atomGroup: 3, atomRank: 1)
!2614 = !DILocation(line: 921, column: 5, scope: !2611)
!2615 = !DILocation(line: 921, column: 30, scope: !2616)
!2616 = distinct !DILexicalBlock(scope: !2605, file: !26, line: 921, column: 16)
!2617 = !DILocation(line: 921, column: 57, scope: !2616)
!2618 = !DILocation(line: 921, column: 40, scope: !2616, atomGroup: 4, atomRank: 2)
!2619 = !DILocation(line: 921, column: 40, scope: !2616, atomGroup: 4, atomRank: 1)
!2620 = !DILocation(line: 922, column: 28, scope: !2621)
!2621 = distinct !DILexicalBlock(scope: !2616, file: !26, line: 921, column: 71)
!2622 = !DILocation(line: 922, column: 58, scope: !2621, atomGroup: 6, atomRank: 2)
!2623 = !DILocation(line: 922, column: 58, scope: !2621, atomGroup: 6, atomRank: 1)
!2624 = !DILocation(line: 922, column: 14, scope: !2621, atomGroup: 5, atomRank: 2)
!2625 = !DILocation(line: 0, scope: !2605)
!2626 = !DILocation(line: 926, column: 15, scope: !2598)
!2627 = !DILocation(line: 926, column: 29, scope: !2598)
!2628 = !DILocation(line: 926, column: 29, scope: !2598, atomGroup: 8, atomRank: 2)
!2629 = !DILocation(line: 926, column: 8, scope: !2598)
!2630 = !DILocation(line: 926, column: 13, scope: !2598, atomGroup: 8, atomRank: 1)
!2631 = !DILocation(line: 927, column: 5, scope: !2598)
!2632 = !DILocation(line: 927, column: 19, scope: !2598)
!2633 = !DILocation(line: 927, column: 29, scope: !2598, atomGroup: 9, atomRank: 1)
!2634 = !DILocation(line: 928, column: 14, scope: !2598, atomGroup: 10, atomRank: 1)
!2635 = !DILocation(line: 929, column: 12, scope: !2598, atomGroup: 11, atomRank: 2)
!2636 = !DILocation(line: 929, column: 5, scope: !2598, atomGroup: 11, atomRank: 1)
!2637 = !DILocation(line: 930, column: 1, scope: !2598, atomGroup: 12, atomRank: 1)
!2638 = distinct !DISubprogram(name: "EftAura_GetFlameFlags", scope: !26, file: !26, line: 933, type: !2639, scopeLine: 933, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2641, keyInstructions: true)
!2639 = !DISubroutineType(types: !2640)
!2640 = !{!29, !1499, !29, !29, !29}
!2641 = !{!2642, !2643, !2644, !2645, !2646}
!2642 = !DILocalVariable(name: "aura", arg: 1, scope: !2638, file: !26, line: 933, type: !1499)
!2643 = !DILocalVariable(name: "objId", arg: 2, scope: !2638, file: !26, line: 933, type: !29)
!2644 = !DILocalVariable(name: "second", arg: 3, scope: !2638, file: !26, line: 933, type: !29)
!2645 = !DILocalVariable(name: "alt", arg: 4, scope: !2638, file: !26, line: 933, type: !29)
!2646 = !DILocalVariable(name: "flags", scope: !2638, file: !26, line: 934, type: !29)
!2647 = !DILocation(line: 0, scope: !2638)
!2648 = !DILocation(line: 936, column: 16, scope: !2649, atomGroup: 2, atomRank: 2)
!2649 = distinct !DILexicalBlock(scope: !2638, file: !26, line: 936, column: 9)
!2650 = !DILocation(line: 936, column: 16, scope: !2649, atomGroup: 2, atomRank: 1)
!2651 = !DILocation(line: 943, column: 15, scope: !2652)
!2652 = distinct !DILexicalBlock(scope: !2638, file: !26, line: 943, column: 9)
!2653 = !DILocation(line: 943, column: 21, scope: !2652, atomGroup: 6, atomRank: 1)
!2654 = !DILocation(line: 946, column: 21, scope: !2655)
!2655 = distinct !DILexicalBlock(scope: !2638, file: !26, line: 946, column: 9)
!2656 = !DILocation(line: 946, column: 26, scope: !2655)
!2657 = !DILocation(line: 946, column: 31, scope: !2655, atomGroup: 8, atomRank: 2)
!2658 = !DILocation(line: 946, column: 31, scope: !2655, atomGroup: 8, atomRank: 1)
!2659 = !DILocation(line: 949, column: 15, scope: !2660)
!2660 = distinct !DILexicalBlock(scope: !2638, file: !26, line: 949, column: 9)
!2661 = !DILocation(line: 949, column: 21, scope: !2660, atomGroup: 10, atomRank: 1)
!2662 = !DILocation(line: 950, column: 15, scope: !2663, atomGroup: 11, atomRank: 2)
!2663 = distinct !DILexicalBlock(scope: !2660, file: !26, line: 949, column: 27)
!2664 = !DILocation(line: 951, column: 5, scope: !2663)
!2665 = !DILocation(line: 952, column: 15, scope: !2666, atomGroup: 13, atomRank: 2)
!2666 = distinct !DILexicalBlock(scope: !2667, file: !26, line: 951, column: 34)
!2667 = distinct !DILexicalBlock(scope: !2660, file: !26, line: 951, column: 16)
!2668 = !DILocation(line: 953, column: 5, scope: !2666)
!2669 = !DILocation(line: 954, column: 21, scope: !2670, atomGroup: 14, atomRank: 1)
!2670 = distinct !DILexicalBlock(scope: !2638, file: !26, line: 954, column: 9)
!2671 = !DILocation(line: 957, column: 5, scope: !2638, atomGroup: 17, atomRank: 1)
!2672 = distinct !DISubprogram(name: "EftAura_GetFlameLife", scope: !26, file: !26, line: 961, type: !2673, scopeLine: 961, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2675, keyInstructions: true)
!2673 = !DISubroutineType(types: !2674)
!2674 = !{!13, !29, !13}
!2675 = !{!2676, !2677, !2678, !2680}
!2676 = !DILocalVariable(name: "flags", arg: 1, scope: !2672, file: !26, line: 961, type: !29)
!2677 = !DILocalVariable(name: "burst", arg: 2, scope: !2672, file: !26, line: 961, type: !13)
!2678 = !DILocalVariable(name: "p", scope: !2672, file: !26, line: 962, type: !2679)
!2679 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!2680 = !DILocalVariable(name: "life", scope: !2672, file: !26, line: 963, type: !13)
!2681 = !DILocation(line: 0, scope: !2672)
!2682 = !DILocation(line: 962, column: 30, scope: !2672)
!2683 = !DILocation(line: 965, column: 15, scope: !2684)
!2684 = distinct !DILexicalBlock(scope: !2672, file: !26, line: 965, column: 9)
!2685 = !DILocation(line: 965, column: 15, scope: !2684, atomGroup: 2, atomRank: 2)
!2686 = !DILocation(line: 965, column: 15, scope: !2684, atomGroup: 2, atomRank: 1)
!2687 = !DILocation(line: 966, column: 16, scope: !2688)
!2688 = distinct !DILexicalBlock(scope: !2684, file: !26, line: 965, column: 24)
!2689 = !DILocation(line: 967, column: 5, scope: !2688)
!2690 = !DILocation(line: 962, column: 43, scope: !2672)
!2691 = !DILocation(line: 968, column: 16, scope: !2692)
!2692 = distinct !DILexicalBlock(scope: !2684, file: !26, line: 967, column: 12)
!2693 = !DILocation(line: 968, column: 23, scope: !2692)
!2694 = !DILocation(line: 0, scope: !2684)
!2695 = !DILocation(line: 970, column: 15, scope: !2696)
!2696 = distinct !DILexicalBlock(scope: !2672, file: !26, line: 970, column: 9)
!2697 = !DILocation(line: 970, column: 15, scope: !2696, atomGroup: 5, atomRank: 2)
!2698 = !DILocation(line: 970, column: 15, scope: !2696, atomGroup: 5, atomRank: 1)
!2699 = !DILocation(line: 971, column: 39, scope: !2700)
!2700 = distinct !DILexicalBlock(scope: !2696, file: !26, line: 970, column: 23)
!2701 = !DILocation(line: 971, column: 31, scope: !2700)
!2702 = !DILocation(line: 971, column: 14, scope: !2700, atomGroup: 6, atomRank: 2)
!2703 = !DILocation(line: 972, column: 5, scope: !2700)
!2704 = !DILocation(line: 972, column: 22, scope: !2705)
!2705 = distinct !DILexicalBlock(scope: !2696, file: !26, line: 972, column: 16)
!2706 = !DILocation(line: 972, column: 22, scope: !2705, atomGroup: 7, atomRank: 2)
!2707 = !DILocation(line: 972, column: 22, scope: !2705, atomGroup: 7, atomRank: 1)
!2708 = !DILocation(line: 975, column: 5, scope: !2672, atomGroup: 10, atomRank: 1)
!2709 = distinct !DISubprogram(name: "EftAura_GetFlameSpeed", scope: !26, file: !26, line: 979, type: !2710, scopeLine: 979, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2712, keyInstructions: true)
!2710 = !DISubroutineType(types: !2711)
!2711 = !{!13, !29, !29, !13, !13}
!2712 = !{!2713, !2714, !2715, !2716, !2717, !2718}
!2713 = !DILocalVariable(name: "flags", arg: 1, scope: !2709, file: !26, line: 979, type: !29)
!2714 = !DILocalVariable(name: "objId", arg: 2, scope: !2709, file: !26, line: 979, type: !29)
!2715 = !DILocalVariable(name: "level", arg: 3, scope: !2709, file: !26, line: 979, type: !13)
!2716 = !DILocalVariable(name: "burst", arg: 4, scope: !2709, file: !26, line: 979, type: !13)
!2717 = !DILocalVariable(name: "p", scope: !2709, file: !26, line: 980, type: !2679)
!2718 = !DILocalVariable(name: "speed", scope: !2709, file: !26, line: 981, type: !13)
!2719 = !DILocation(line: 0, scope: !2709)
!2720 = !DILocation(line: 980, column: 30, scope: !2709)
!2721 = !DILocation(line: 980, column: 43, scope: !2709)
!2722 = !DILocation(line: 983, column: 14, scope: !2709)
!2723 = !DILocation(line: 983, column: 43, scope: !2709)
!2724 = !DILocation(line: 983, column: 41, scope: !2709)
!2725 = !DILocation(line: 983, column: 50, scope: !2709)
!2726 = !DILocation(line: 983, column: 48, scope: !2709)
!2727 = !DILocation(line: 983, column: 56, scope: !2709, atomGroup: 2, atomRank: 2)
!2728 = !DILocation(line: 984, column: 15, scope: !2729, atomGroup: 3, atomRank: 1)
!2729 = distinct !DILexicalBlock(scope: !2709, file: !26, line: 984, column: 9)
!2730 = !DILocation(line: 986, column: 22, scope: !2731)
!2731 = distinct !DILexicalBlock(scope: !2732, file: !26, line: 985, column: 28)
!2732 = distinct !DILexicalBlock(scope: !2733, file: !26, line: 985, column: 13)
!2733 = distinct !DILexicalBlock(scope: !2729, file: !26, line: 984, column: 24)
!2734 = !DILocation(line: 986, column: 19, scope: !2731, atomGroup: 5, atomRank: 2)
!2735 = !DILocation(line: 987, column: 9, scope: !2731)
!2736 = !DILocation(line: 989, column: 15, scope: !2737)
!2737 = distinct !DILexicalBlock(scope: !2709, file: !26, line: 989, column: 9)
!2738 = !DILocation(line: 989, column: 15, scope: !2737, atomGroup: 6, atomRank: 2)
!2739 = !DILocation(line: 989, column: 15, scope: !2737, atomGroup: 6, atomRank: 1)
!2740 = !DILocation(line: 990, column: 18, scope: !2741)
!2741 = distinct !DILexicalBlock(scope: !2737, file: !26, line: 989, column: 23)
!2742 = !DILocation(line: 990, column: 15, scope: !2741, atomGroup: 7, atomRank: 2)
!2743 = !DILocation(line: 991, column: 5, scope: !2741)
!2744 = !DILocation(line: 991, column: 22, scope: !2745)
!2745 = distinct !DILexicalBlock(scope: !2737, file: !26, line: 991, column: 16)
!2746 = !DILocation(line: 991, column: 22, scope: !2745, atomGroup: 8, atomRank: 2)
!2747 = !DILocation(line: 991, column: 22, scope: !2745, atomGroup: 8, atomRank: 1)
!2748 = !DILocation(line: 992, column: 18, scope: !2749)
!2749 = distinct !DILexicalBlock(scope: !2745, file: !26, line: 991, column: 30)
!2750 = !DILocation(line: 992, column: 23, scope: !2749)
!2751 = !DILocation(line: 992, column: 15, scope: !2749, atomGroup: 9, atomRank: 2)
!2752 = !DILocation(line: 993, column: 5, scope: !2749)
!2753 = !DILocation(line: 994, column: 9, scope: !2754, atomGroup: 10, atomRank: 1)
!2754 = distinct !DILexicalBlock(scope: !2709, file: !26, line: 994, column: 9)
!2755 = !DILocation(line: 995, column: 19, scope: !2756)
!2756 = distinct !DILexicalBlock(scope: !2757, file: !26, line: 995, column: 13)
!2757 = distinct !DILexicalBlock(scope: !2754, file: !26, line: 994, column: 27)
!2758 = !DILocation(line: 995, column: 19, scope: !2756, atomGroup: 11, atomRank: 2)
!2759 = !DILocation(line: 0, scope: !2756)
!2760 = !DILocation(line: 995, column: 19, scope: !2756, atomGroup: 11, atomRank: 1)
!2761 = !DILocation(line: 996, column: 17, scope: !2762)
!2762 = distinct !DILexicalBlock(scope: !2756, file: !26, line: 995, column: 28)
!2763 = !DILocation(line: 997, column: 9, scope: !2762)
!2764 = !DILocation(line: 998, column: 30, scope: !2765)
!2765 = distinct !DILexicalBlock(scope: !2756, file: !26, line: 997, column: 16)
!2766 = !DILocation(line: 1001, column: 13, scope: !2767)
!2767 = distinct !DILexicalBlock(scope: !2754, file: !26, line: 1000, column: 12)
!2768 = !DILocation(line: 0, scope: !2754)
!2769 = !DILocation(line: 1003, column: 21, scope: !2709)
!2770 = !DILocation(line: 1003, column: 28, scope: !2709)
!2771 = !DILocation(line: 1003, column: 41, scope: !2709)
!2772 = !DILocation(line: 1003, column: 36, scope: !2709)
!2773 = !DILocation(line: 1003, column: 53, scope: !2709)
!2774 = !DILocation(line: 1003, column: 33, scope: !2709)
!2775 = !DILocation(line: 1003, column: 26, scope: !2709)
!2776 = !DILocation(line: 1003, column: 18, scope: !2709, atomGroup: 16, atomRank: 2)
!2777 = !DILocation(line: 1003, column: 5, scope: !2709, atomGroup: 16, atomRank: 1)
!2778 = distinct !DISubprogram(name: "EftAura_GetFlameAlpha", scope: !26, file: !26, line: 1007, type: !2779, scopeLine: 1007, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2781, keyInstructions: true)
!2779 = !DISubroutineType(types: !2780)
!2780 = !{!13, !1499, !29, !13}
!2781 = !{!2782, !2783, !2784, !2785, !2786}
!2782 = !DILocalVariable(name: "aura", arg: 1, scope: !2778, file: !26, line: 1007, type: !1499)
!2783 = !DILocalVariable(name: "flags", arg: 2, scope: !2778, file: !26, line: 1007, type: !29)
!2784 = !DILocalVariable(name: "alpha", arg: 3, scope: !2778, file: !26, line: 1007, type: !13)
!2785 = !DILocalVariable(name: "base", scope: !2778, file: !26, line: 1008, type: !2679)
!2786 = !DILocalVariable(name: "mul", scope: !2778, file: !26, line: 1009, type: !2679)
!2787 = !DILocation(line: 0, scope: !2778)
!2788 = !DILocation(line: 1008, column: 33, scope: !2778)
!2789 = !DILocation(line: 1011, column: 17, scope: !2790)
!2790 = distinct !DILexicalBlock(scope: !2778, file: !26, line: 1011, column: 9)
!2791 = !DILocation(line: 1011, column: 17, scope: !2790, atomGroup: 3, atomRank: 2)
!2792 = !DILocation(line: 1011, column: 9, scope: !2790, atomGroup: 3, atomRank: 1)
!2793 = !DILocation(line: 0, scope: !2790)
!2794 = !DILocation(line: 1016, column: 15, scope: !2795)
!2795 = distinct !DILexicalBlock(scope: !2778, file: !26, line: 1016, column: 9)
!2796 = !DILocation(line: 1016, column: 15, scope: !2795, atomGroup: 6, atomRank: 2)
!2797 = !DILocation(line: 1016, column: 15, scope: !2795, atomGroup: 6, atomRank: 1)
!2798 = !DILocation(line: 0, scope: !2795)
!2799 = !DILocation(line: 1025, column: 5, scope: !2778, atomGroup: 14, atomRank: 1)
!2800 = distinct !DISubprogram(name: "EftAura_GetFlameStretch", scope: !26, file: !26, line: 1029, type: !2801, scopeLine: 1029, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2803, keyInstructions: true)
!2801 = !DISubroutineType(types: !2802)
!2802 = !{!13, !1750, !29, !29}
!2803 = !{!2804, !2805, !2806, !2807, !2808, !2809, !2810, !2811, !2812}
!2804 = !DILocalVariable(name: "f", arg: 1, scope: !2800, file: !26, line: 1029, type: !1750)
!2805 = !DILocalVariable(name: "objId", arg: 2, scope: !2800, file: !26, line: 1029, type: !29)
!2806 = !DILocalVariable(name: "phase", arg: 3, scope: !2800, file: !26, line: 1029, type: !29)
!2807 = !DILocalVariable(name: "mul", scope: !2800, file: !26, line: 1030, type: !2679)
!2808 = !DILocalVariable(name: "kind", scope: !2800, file: !26, line: 1031, type: !2679)
!2809 = !DILocalVariable(name: "rnd", scope: !2800, file: !26, line: 1032, type: !2679)
!2810 = !DILocalVariable(name: "st", scope: !2800, file: !26, line: 1033, type: !2679)
!2811 = !DILocalVariable(name: "v", scope: !2800, file: !26, line: 1034, type: !13)
!2812 = !DILocalVariable(name: "k", scope: !2800, file: !26, line: 1035, type: !13)
!2813 = !DILocation(line: 0, scope: !2800)
!2814 = !DILocation(line: 1030, column: 32, scope: !2800)
!2815 = !DILocation(line: 1030, column: 45, scope: !2800)
!2816 = !DILocation(line: 1032, column: 45, scope: !2800)
!2817 = !DILocation(line: 1032, column: 60, scope: !2800)
!2818 = !DILocation(line: 1032, column: 32, scope: !2800)
!2819 = !DILocation(line: 1037, column: 12, scope: !2820)
!2820 = distinct !DILexicalBlock(scope: !2800, file: !26, line: 1037, column: 9)
!2821 = !DILocation(line: 1037, column: 18, scope: !2820)
!2822 = !DILocation(line: 1037, column: 18, scope: !2820, atomGroup: 6, atomRank: 2)
!2823 = !DILocation(line: 1037, column: 18, scope: !2820, atomGroup: 6, atomRank: 1)
!2824 = !DILocation(line: 1033, column: 45, scope: !2800)
!2825 = !DILocation(line: 1033, column: 32, scope: !2800, atomGroup: 4, atomRank: 2)
!2826 = !DILocation(line: 1034, column: 13, scope: !2800, atomGroup: 5, atomRank: 2)
!2827 = !DILocation(line: 1040, column: 18, scope: !2828)
!2828 = distinct !DILexicalBlock(scope: !2800, file: !26, line: 1040, column: 9)
!2829 = !DILocation(line: 1040, column: 18, scope: !2828, atomGroup: 8, atomRank: 2)
!2830 = !DILocation(line: 0, scope: !2828)
!2831 = !DILocation(line: 1040, column: 18, scope: !2828, atomGroup: 8, atomRank: 1)
!2832 = !DILocation(line: 1051, column: 18, scope: !2833)
!2833 = distinct !DILexicalBlock(scope: !2800, file: !26, line: 1051, column: 9)
!2834 = !DILocation(line: 1051, column: 18, scope: !2833, atomGroup: 15, atomRank: 2)
!2835 = !DILocation(line: 1051, column: 18, scope: !2833, atomGroup: 15, atomRank: 1)
!2836 = !DILocation(line: 1052, column: 14, scope: !2837)
!2837 = distinct !DILexicalBlock(scope: !2833, file: !26, line: 1051, column: 26)
!2838 = !DILocation(line: 1052, column: 11, scope: !2837, atomGroup: 16, atomRank: 2)
!2839 = !DILocation(line: 1053, column: 5, scope: !2837)
!2840 = !DILocation(line: 1053, column: 25, scope: !2841)
!2841 = distinct !DILexicalBlock(scope: !2833, file: !26, line: 1053, column: 16)
!2842 = !DILocation(line: 1053, column: 25, scope: !2841, atomGroup: 17, atomRank: 2)
!2843 = !DILocation(line: 1053, column: 25, scope: !2841, atomGroup: 17, atomRank: 1)
!2844 = !DILocation(line: 1054, column: 14, scope: !2845)
!2845 = distinct !DILexicalBlock(scope: !2841, file: !26, line: 1053, column: 33)
!2846 = !DILocation(line: 1054, column: 11, scope: !2845, atomGroup: 18, atomRank: 2)
!2847 = !DILocation(line: 1055, column: 5, scope: !2845)
!2848 = !DILocation(line: 1055, column: 25, scope: !2849)
!2849 = distinct !DILexicalBlock(scope: !2841, file: !26, line: 1055, column: 16)
!2850 = !DILocation(line: 1055, column: 25, scope: !2849, atomGroup: 19, atomRank: 2)
!2851 = !DILocation(line: 1055, column: 25, scope: !2849, atomGroup: 19, atomRank: 1)
!2852 = !DILocation(line: 1056, column: 14, scope: !2853)
!2853 = distinct !DILexicalBlock(scope: !2849, file: !26, line: 1055, column: 33)
!2854 = !DILocation(line: 1056, column: 11, scope: !2853, atomGroup: 20, atomRank: 2)
!2855 = !DILocation(line: 1057, column: 5, scope: !2853)
!2856 = !DILocation(line: 1058, column: 9, scope: !2800)
!2857 = !DILocation(line: 1058, column: 18, scope: !2800)
!2858 = !DILocation(line: 1058, column: 33, scope: !2800)
!2859 = !DILocation(line: 1058, column: 28, scope: !2800)
!2860 = !DILocation(line: 1058, column: 45, scope: !2800)
!2861 = !DILocation(line: 1058, column: 25, scope: !2800)
!2862 = !DILocation(line: 1058, column: 16, scope: !2800, atomGroup: 21, atomRank: 2)
!2863 = !DILocation(line: 1059, column: 10, scope: !2800)
!2864 = !DILocation(line: 1059, column: 39, scope: !2800)
!2865 = !DILocation(line: 1059, column: 37, scope: !2800)
!2866 = !DILocation(line: 1059, column: 7, scope: !2800, atomGroup: 22, atomRank: 2)
!2867 = !DILocation(line: 1060, column: 23, scope: !2868, atomGroup: 23, atomRank: 2)
!2868 = distinct !DILexicalBlock(scope: !2800, file: !26, line: 1060, column: 9)
!2869 = !DILocation(line: 1060, column: 23, scope: !2868, atomGroup: 23, atomRank: 1)
!2870 = !DILocation(line: 1063, column: 14, scope: !2800, atomGroup: 25, atomRank: 2)
!2871 = !DILocation(line: 1063, column: 5, scope: !2800, atomGroup: 25, atomRank: 1)
!2872 = !DILocation(line: 1064, column: 1, scope: !2800, atomGroup: 26, atomRank: 1)
!2873 = distinct !DISubprogram(name: "EftAura_GetFlameSize", scope: !26, file: !26, line: 1067, type: !2801, scopeLine: 1067, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2874, keyInstructions: true)
!2874 = !{!2875, !2876, !2877, !2878}
!2875 = !DILocalVariable(name: "f", arg: 1, scope: !2873, file: !26, line: 1067, type: !1750)
!2876 = !DILocalVariable(name: "objId", arg: 2, scope: !2873, file: !26, line: 1067, type: !29)
!2877 = !DILocalVariable(name: "phase", arg: 3, scope: !2873, file: !26, line: 1067, type: !29)
!2878 = !DILocalVariable(name: "v", scope: !2873, file: !26, line: 1068, type: !13)
!2879 = !DILocation(line: 0, scope: !2873)
!2880 = !DILocation(line: 1068, column: 13, scope: !2873)
!2881 = !DILocation(line: 1070, column: 12, scope: !2882)
!2882 = distinct !DILexicalBlock(scope: !2873, file: !26, line: 1070, column: 9)
!2883 = !DILocation(line: 1070, column: 18, scope: !2882)
!2884 = !DILocation(line: 1070, column: 18, scope: !2882, atomGroup: 2, atomRank: 2)
!2885 = !DILocation(line: 1070, column: 18, scope: !2882, atomGroup: 2, atomRank: 1)
!2886 = !DILocation(line: 1068, column: 26, scope: !2873)
!2887 = !DILocation(line: 1068, column: 13, scope: !2873, atomGroup: 1, atomRank: 2)
!2888 = !DILocation(line: 1073, column: 18, scope: !2889)
!2889 = distinct !DILexicalBlock(scope: !2873, file: !26, line: 1073, column: 9)
!2890 = !DILocation(line: 1073, column: 18, scope: !2889, atomGroup: 4, atomRank: 2)
!2891 = !DILocation(line: 1073, column: 18, scope: !2889, atomGroup: 4, atomRank: 1)
!2892 = !DILocation(line: 0, scope: !2889)
!2893 = !DILocation(line: 1082, column: 18, scope: !2894)
!2894 = distinct !DILexicalBlock(scope: !2873, file: !26, line: 1082, column: 9)
!2895 = !DILocation(line: 1082, column: 18, scope: !2894, atomGroup: 9, atomRank: 2)
!2896 = !DILocation(line: 1082, column: 18, scope: !2894, atomGroup: 9, atomRank: 1)
!2897 = !DILocation(line: 1084, column: 25, scope: !2898)
!2898 = distinct !DILexicalBlock(scope: !2894, file: !26, line: 1084, column: 16)
!2899 = !DILocation(line: 1084, column: 25, scope: !2898, atomGroup: 11, atomRank: 2)
!2900 = !DILocation(line: 1084, column: 25, scope: !2898, atomGroup: 11, atomRank: 1)
!2901 = !DILocation(line: 1086, column: 25, scope: !2902)
!2902 = distinct !DILexicalBlock(scope: !2898, file: !26, line: 1086, column: 16)
!2903 = !DILocation(line: 1086, column: 25, scope: !2902, atomGroup: 13, atomRank: 2)
!2904 = !DILocation(line: 1086, column: 25, scope: !2902, atomGroup: 13, atomRank: 1)
!2905 = !DILocation(line: 0, scope: !2894)
!2906 = !DILocation(line: 1090, column: 1, scope: !2873, atomGroup: 16, atomRank: 1)
!2907 = distinct !DISubprogram(name: "EftAura_GetFlameEnd", scope: !26, file: !26, line: 1093, type: !2908, scopeLine: 1093, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2910, keyInstructions: true)
!2908 = !DISubroutineType(types: !2909)
!2909 = !{!13, !1750, !29}
!2910 = !{!2911, !2912, !2913, !2914}
!2911 = !DILocalVariable(name: "f", arg: 1, scope: !2907, file: !26, line: 1093, type: !1750)
!2912 = !DILocalVariable(name: "objId", arg: 2, scope: !2907, file: !26, line: 1093, type: !29)
!2913 = !DILocalVariable(name: "p", scope: !2907, file: !26, line: 1094, type: !2679)
!2914 = !DILocalVariable(name: "v", scope: !2907, file: !26, line: 1095, type: !13)
!2915 = !DILocation(line: 0, scope: !2907)
!2916 = !DILocation(line: 1094, column: 30, scope: !2907)
!2917 = !DILocation(line: 1094, column: 43, scope: !2907)
!2918 = !DILocation(line: 1094, column: 50, scope: !2907)
!2919 = !DILocation(line: 1097, column: 9, scope: !2907)
!2920 = !DILocation(line: 1097, column: 16, scope: !2907)
!2921 = !DILocation(line: 1097, column: 29, scope: !2907)
!2922 = !DILocation(line: 1097, column: 24, scope: !2907)
!2923 = !DILocation(line: 1097, column: 41, scope: !2907)
!2924 = !DILocation(line: 1097, column: 21, scope: !2907)
!2925 = !DILocation(line: 1097, column: 14, scope: !2907, atomGroup: 2, atomRank: 2)
!2926 = !DILocation(line: 1098, column: 10, scope: !2907)
!2927 = !DILocation(line: 1098, column: 39, scope: !2907)
!2928 = !DILocation(line: 1098, column: 37, scope: !2907)
!2929 = !DILocation(line: 1098, column: 7, scope: !2907, atomGroup: 3, atomRank: 2)
!2930 = !DILocation(line: 1099, column: 14, scope: !2931)
!2931 = distinct !DILexicalBlock(scope: !2907, file: !26, line: 1099, column: 9)
!2932 = !DILocation(line: 1099, column: 20, scope: !2931)
!2933 = !DILocation(line: 1099, column: 20, scope: !2931, atomGroup: 4, atomRank: 2)
!2934 = !DILocation(line: 1099, column: 9, scope: !2931, atomGroup: 4, atomRank: 1)
!2935 = !DILocation(line: 1100, column: 15, scope: !2936, atomGroup: 5, atomRank: 2)
!2936 = distinct !DILexicalBlock(scope: !2937, file: !26, line: 1100, column: 13)
!2937 = distinct !DILexicalBlock(scope: !2931, file: !26, line: 1099, column: 30)
!2938 = !DILocation(line: 1100, column: 15, scope: !2936, atomGroup: 5, atomRank: 1)
!2939 = !DILocation(line: 1102, column: 9, scope: !2940)
!2940 = distinct !DILexicalBlock(scope: !2936, file: !26, line: 1100, column: 32)
!2941 = !DILocation(line: 1104, column: 15, scope: !2942, atomGroup: 7, atomRank: 2)
!2942 = distinct !DILexicalBlock(scope: !2943, file: !26, line: 1104, column: 13)
!2943 = distinct !DILexicalBlock(scope: !2931, file: !26, line: 1103, column: 12)
!2944 = !DILocation(line: 1104, column: 15, scope: !2942, atomGroup: 7, atomRank: 1)
!2945 = !DILocation(line: 1106, column: 9, scope: !2946)
!2946 = distinct !DILexicalBlock(scope: !2942, file: !26, line: 1104, column: 32)
!2947 = !DILocation(line: 1108, column: 5, scope: !2907, atomGroup: 10, atomRank: 1)
!2948 = distinct !DISubprogram(name: "EftAura_SpawnFlame", scope: !26, file: !26, line: 1112, type: !2949, scopeLine: 1112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2951, keyInstructions: true)
!2949 = !DISubroutineType(types: !2950)
!2950 = !{!29, !1499, !29, !29, !31, !31, !13, !29, !29}
!2951 = !{!2952, !2953, !2954, !2955, !2956, !2957, !2958, !2959, !2960, !2961, !2962, !2963, !2964, !2965, !2966, !2967, !2968, !2969, !2970, !2971, !2972, !2973, !2974, !2985, !2989, !2990}
!2952 = !DILocalVariable(name: "aura", arg: 1, scope: !2948, file: !26, line: 1112, type: !1499)
!2953 = !DILocalVariable(name: "objId", arg: 2, scope: !2948, file: !26, line: 1112, type: !29)
!2954 = !DILocalVariable(name: "part", arg: 3, scope: !2948, file: !26, line: 1112, type: !29)
!2955 = !DILocalVariable(name: "pos", arg: 4, scope: !2948, file: !26, line: 1112, type: !31)
!2956 = !DILocalVariable(name: "offset", arg: 5, scope: !2948, file: !26, line: 1112, type: !31)
!2957 = !DILocalVariable(name: "follow", arg: 6, scope: !2948, file: !26, line: 1112, type: !13)
!2958 = !DILocalVariable(name: "alt", arg: 7, scope: !2948, file: !26, line: 1112, type: !29)
!2959 = !DILocalVariable(name: "second", arg: 8, scope: !2948, file: !26, line: 1112, type: !29)
!2960 = !DILocalVariable(name: "dir", scope: !2948, file: !26, line: 1113, type: !4)
!2961 = !DILocalVariable(name: "side", scope: !2948, file: !26, line: 1114, type: !4)
!2962 = !DILocalVariable(name: "drag", scope: !2948, file: !26, line: 1115, type: !4)
!2963 = !DILocalVariable(name: "out", scope: !2948, file: !26, line: 1116, type: !4)
!2964 = !DILocalVariable(name: "d", scope: !2948, file: !26, line: 1117, type: !4)
!2965 = !DILocalVariable(name: "f", scope: !2948, file: !26, line: 1118, type: !2603)
!2966 = !DILocalVariable(name: "color", scope: !2948, file: !26, line: 1119, type: !29)
!2967 = !DILocalVariable(name: "lifeScale", scope: !2948, file: !26, line: 1120, type: !13)
!2968 = !DILocalVariable(name: "level", scope: !2948, file: !26, line: 1121, type: !13)
!2969 = !DILocalVariable(name: "burst", scope: !2948, file: !26, line: 1122, type: !13)
!2970 = !DILocalVariable(name: "grow", scope: !2948, file: !26, line: 1123, type: !13)
!2971 = !DILocalVariable(name: "r1", scope: !2948, file: !26, line: 1124, type: !13)
!2972 = !DILocalVariable(name: "r2", scope: !2948, file: !26, line: 1125, type: !13)
!2973 = !DILocalVariable(name: "r3", scope: !2948, file: !26, line: 1126, type: !13)
!2974 = !DILocalVariable(name: "kind", scope: !2948, file: !26, line: 1127, type: !2975)
!2975 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2976, size: 32)
!2976 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftAuraPrmKind", file: !42, line: 283, baseType: !2977)
!2977 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftAuraPrmKind", file: !42, line: 277, size: 256, elements: !2978)
!2978 = !{!2979, !2981, !2982, !2983, !2984}
!2979 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !2977, file: !42, line: 278, baseType: !2980, size: 64)
!2980 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 64, elements: !251)
!2981 = !DIDerivedType(tag: DW_TAG_member, name: "away", scope: !2977, file: !42, line: 279, baseType: !2980, size: 64, offset: 64)
!2982 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !2977, file: !42, line: 280, baseType: !2980, size: 64, offset: 128)
!2983 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !2977, file: !42, line: 281, baseType: !13, size: 32, offset: 192)
!2984 = !DIDerivedType(tag: DW_TAG_member, name: "accel", scope: !2977, file: !42, line: 282, baseType: !13, size: 32, offset: 224)
!2985 = !DILocalVariable(name: "__r2l55", scope: !2986, file: !26, line: 1172, type: !9)
!2986 = distinct !DILexicalBlock(scope: !2987, file: !26, line: 1172, column: 10)
!2987 = distinct !DILexicalBlock(scope: !2988, file: !26, line: 1170, column: 30)
!2988 = distinct !DILexicalBlock(scope: !2948, file: !26, line: 1170, column: 9)
!2989 = !DILocalVariable(name: "__r2l56", scope: !2986, file: !26, line: 1172, type: !31)
!2990 = !DILocalVariable(name: "__r2l57", scope: !2986, file: !26, line: 1172, type: !3)
!2991 = distinct !DIAssignID()
!2992 = distinct !DIAssignID()
!2993 = !DILocation(line: 0, scope: !2948)
!2994 = distinct !DIAssignID()
!2995 = distinct !DIAssignID()
!2996 = distinct !DIAssignID()
!2997 = distinct !DIAssignID()
!2998 = !DILocation(line: 1113, column: 5, scope: !2948)
!2999 = !DILocation(line: 1114, column: 5, scope: !2948)
!3000 = !DILocation(line: 1115, column: 5, scope: !2948)
!3001 = !DILocation(line: 1116, column: 5, scope: !2948)
!3002 = !DILocation(line: 1117, column: 5, scope: !2948)
!3003 = !DILocation(line: 918, column: 9, scope: !2605, inlinedAt: !3004)
!3004 = distinct !DILocation(line: 1118, column: 39, scope: !2948)
!3005 = !DILocation(line: 918, column: 23, scope: !2605, inlinedAt: !3004)
!3006 = !DILocation(line: 918, column: 33, scope: !2605, inlinedAt: !3004, atomGroup: 1, atomRank: 2)
!3007 = !DILocation(line: 918, column: 33, scope: !2605, inlinedAt: !3004, atomGroup: 1, atomRank: 1)
!3008 = !DILocation(line: 0, scope: !2598, inlinedAt: !3004)
!3009 = !DILocation(line: 920, column: 38, scope: !2611, inlinedAt: !3004)
!3010 = !DILocation(line: 920, column: 38, scope: !2611, inlinedAt: !3004, atomGroup: 3, atomRank: 2)
!3011 = !DILocation(line: 920, column: 33, scope: !2611, inlinedAt: !3004, atomGroup: 3, atomRank: 1)
!3012 = !DILocation(line: 921, column: 5, scope: !2611, inlinedAt: !3004)
!3013 = !DILocation(line: 921, column: 30, scope: !2616, inlinedAt: !3004)
!3014 = !DILocation(line: 921, column: 57, scope: !2616, inlinedAt: !3004)
!3015 = !DILocation(line: 921, column: 40, scope: !2616, inlinedAt: !3004, atomGroup: 4, atomRank: 2)
!3016 = !DILocation(line: 921, column: 40, scope: !2616, inlinedAt: !3004, atomGroup: 4, atomRank: 1)
!3017 = !DILocation(line: 922, column: 28, scope: !2621, inlinedAt: !3004)
!3018 = !DILocation(line: 922, column: 58, scope: !2621, inlinedAt: !3004, atomGroup: 6, atomRank: 2)
!3019 = !DILocation(line: 922, column: 58, scope: !2621, inlinedAt: !3004, atomGroup: 6, atomRank: 1)
!3020 = !DILocation(line: 922, column: 14, scope: !2621, inlinedAt: !3004, atomGroup: 5, atomRank: 2)
!3021 = !DILocation(line: 0, scope: !2605, inlinedAt: !3004)
!3022 = !DILocation(line: 926, column: 15, scope: !2598, inlinedAt: !3004)
!3023 = !DILocation(line: 926, column: 29, scope: !2598, inlinedAt: !3004)
!3024 = !DILocation(line: 926, column: 29, scope: !2598, inlinedAt: !3004, atomGroup: 8, atomRank: 2)
!3025 = !DILocation(line: 926, column: 8, scope: !2598, inlinedAt: !3004)
!3026 = !DILocation(line: 926, column: 13, scope: !2598, inlinedAt: !3004, atomGroup: 8, atomRank: 1)
!3027 = !DILocation(line: 927, column: 5, scope: !2598, inlinedAt: !3004)
!3028 = !DILocation(line: 927, column: 19, scope: !2598, inlinedAt: !3004)
!3029 = !DILocation(line: 927, column: 29, scope: !2598, inlinedAt: !3004, atomGroup: 9, atomRank: 1)
!3030 = !DILocation(line: 928, column: 14, scope: !2598, inlinedAt: !3004, atomGroup: 10, atomRank: 1)
!3031 = !DILocation(line: 929, column: 12, scope: !2598, inlinedAt: !3004, atomGroup: 11, atomRank: 2)
!3032 = !DILocation(line: 929, column: 5, scope: !2598, inlinedAt: !3004, atomGroup: 11, atomRank: 1)
!3033 = !DILocation(line: 1118, column: 39, scope: !2948, atomGroup: 1, atomRank: 2)
!3034 = !DILocation(line: 1119, column: 17, scope: !2948)
!3035 = !DILocation(line: 1119, column: 37, scope: !2948)
!3036 = !DILocation(line: 1119, column: 29, scope: !2948, atomGroup: 2, atomRank: 2)
!3037 = !DILocation(line: 1129, column: 5, scope: !2948)
!3038 = !DILocation(line: 1130, column: 5, scope: !2948)
!3039 = !DILocation(line: 1131, column: 5, scope: !2948)
!3040 = !DILocation(line: 1132, column: 11, scope: !3041, atomGroup: 3, atomRank: 2)
!3041 = distinct !DILexicalBlock(scope: !2948, file: !26, line: 1132, column: 9)
!3042 = !DILocation(line: 1132, column: 11, scope: !3041, atomGroup: 3, atomRank: 1)
!3043 = !DILocation(line: 1135, column: 23, scope: !2948)
!3044 = !DILocation(line: 1135, column: 23, scope: !2948, atomGroup: 5, atomRank: 2)
!3045 = !DILocation(line: 1136, column: 19, scope: !2948)
!3046 = !DILocation(line: 1136, column: 19, scope: !2948, atomGroup: 6, atomRank: 2)
!3047 = !DILocation(line: 1137, column: 19, scope: !2948)
!3048 = !DILocation(line: 1137, column: 19, scope: !2948, atomGroup: 7, atomRank: 2)
!3049 = !DILocation(line: 1138, column: 16, scope: !2948, atomGroup: 8, atomRank: 2)
!3050 = !DILocation(line: 1138, column: 8, scope: !2948)
!3051 = !DILocation(line: 1138, column: 14, scope: !2948, atomGroup: 8, atomRank: 1)
!3052 = !DILocation(line: 1139, column: 15, scope: !2948, atomGroup: 9, atomRank: 2)
!3053 = !DILocation(line: 1139, column: 8, scope: !2948)
!3054 = !DILocation(line: 1139, column: 13, scope: !2948, atomGroup: 9, atomRank: 1)
!3055 = !DILocation(line: 1140, column: 15, scope: !2948)
!3056 = !DILocation(line: 1140, column: 28, scope: !2948)
!3057 = !DILocation(line: 1140, column: 40, scope: !2948, atomGroup: 10, atomRank: 2)
!3058 = !DILocation(line: 1140, column: 8, scope: !2948)
!3059 = !DILocation(line: 1140, column: 13, scope: !2948, atomGroup: 10, atomRank: 1)
!3060 = !DILocation(line: 0, scope: !2638, inlinedAt: !3061)
!3061 = distinct !DILocation(line: 1141, column: 16, scope: !2948)
!3062 = !DILocation(line: 936, column: 16, scope: !2649, inlinedAt: !3061, atomGroup: 2, atomRank: 2)
!3063 = !DILocation(line: 936, column: 16, scope: !2649, inlinedAt: !3061, atomGroup: 2, atomRank: 1)
!3064 = !DILocation(line: 943, column: 15, scope: !2652, inlinedAt: !3061)
!3065 = !DILocation(line: 943, column: 21, scope: !2652, inlinedAt: !3061, atomGroup: 6, atomRank: 1)
!3066 = !DILocation(line: 946, column: 21, scope: !2655, inlinedAt: !3061)
!3067 = !DILocation(line: 946, column: 26, scope: !2655, inlinedAt: !3061)
!3068 = !DILocation(line: 946, column: 31, scope: !2655, inlinedAt: !3061, atomGroup: 8, atomRank: 2)
!3069 = !DILocation(line: 946, column: 31, scope: !2655, inlinedAt: !3061, atomGroup: 8, atomRank: 1)
!3070 = !DILocation(line: 949, column: 15, scope: !2660, inlinedAt: !3061)
!3071 = !DILocation(line: 949, column: 21, scope: !2660, inlinedAt: !3061, atomGroup: 10, atomRank: 1)
!3072 = !DILocation(line: 950, column: 15, scope: !2663, inlinedAt: !3061, atomGroup: 11, atomRank: 2)
!3073 = !DILocation(line: 951, column: 5, scope: !2663, inlinedAt: !3061)
!3074 = !DILocation(line: 952, column: 15, scope: !2666, inlinedAt: !3061, atomGroup: 13, atomRank: 2)
!3075 = !DILocation(line: 953, column: 5, scope: !2666, inlinedAt: !3061)
!3076 = !DILocation(line: 954, column: 21, scope: !2670, inlinedAt: !3061, atomGroup: 14, atomRank: 1)
!3077 = !DILocation(line: 1141, column: 14, scope: !2948, atomGroup: 11, atomRank: 1)
!3078 = !DILocation(line: 0, scope: !3079)
!3079 = distinct !DILexicalBlock(scope: !2948, file: !26, line: 1142, column: 9)
!3080 = !DILocation(line: 1142, column: 16, scope: !3079, atomGroup: 12, atomRank: 1)
!3081 = !DILocation(line: 1143, column: 17, scope: !3082, atomGroup: 13, atomRank: 1)
!3082 = distinct !DILexicalBlock(scope: !3079, file: !26, line: 1142, column: 22)
!3083 = !DILocation(line: 1144, column: 16, scope: !3084)
!3084 = distinct !DILexicalBlock(scope: !3082, file: !26, line: 1144, column: 13)
!3085 = !DILocation(line: 1144, column: 22, scope: !3084)
!3086 = !DILocation(line: 1144, column: 22, scope: !3084, atomGroup: 14, atomRank: 2)
!3087 = !DILocation(line: 0, scope: !3084)
!3088 = !DILocation(line: 1144, column: 22, scope: !3084, atomGroup: 14, atomRank: 1)
!3089 = !DILocation(line: 1145, column: 21, scope: !3090, atomGroup: 15, atomRank: 1)
!3090 = distinct !DILexicalBlock(scope: !3084, file: !26, line: 1144, column: 31)
!3091 = !DILocation(line: 1146, column: 9, scope: !3090)
!3092 = !DILocation(line: 1147, column: 21, scope: !3093, atomGroup: 16, atomRank: 1)
!3093 = distinct !DILexicalBlock(scope: !3084, file: !26, line: 1146, column: 16)
!3094 = !DILocation(line: 1150, column: 17, scope: !3095, atomGroup: 17, atomRank: 1)
!3095 = distinct !DILexicalBlock(scope: !3079, file: !26, line: 1149, column: 12)
!3096 = !DILocation(line: 1151, column: 12, scope: !3095)
!3097 = !DILocation(line: 1151, column: 17, scope: !3095, atomGroup: 18, atomRank: 1)
!3098 = !DILocation(line: 1153, column: 49, scope: !2948)
!3099 = !DILocation(line: 1153, column: 25, scope: !2948, atomGroup: 19, atomRank: 2)
!3100 = !DILocation(line: 1153, column: 18, scope: !2948)
!3101 = !DILocation(line: 1153, column: 23, scope: !2948, atomGroup: 20, atomRank: 1)
!3102 = !DILocation(line: 1153, column: 8, scope: !2948)
!3103 = !DILocation(line: 1153, column: 13, scope: !2948, atomGroup: 19, atomRank: 1)
!3104 = !DILocation(line: 1154, column: 19, scope: !2948)
!3105 = !DILocation(line: 1154, column: 15, scope: !2948)
!3106 = !DILocation(line: 1154, column: 5, scope: !2948)
!3107 = !DILocation(line: 1155, column: 8, scope: !2948)
!3108 = !DILocation(line: 1155, column: 15, scope: !2948, atomGroup: 21, atomRank: 1)
!3109 = !DILocation(line: 1156, column: 41, scope: !2948)
!3110 = !DILocation(line: 1156, column: 16, scope: !2948, atomGroup: 22, atomRank: 2)
!3111 = !DILocation(line: 1156, column: 8, scope: !2948)
!3112 = !DILocation(line: 1156, column: 14, scope: !2948, atomGroup: 22, atomRank: 1)
!3113 = !DILocation(line: 1157, column: 26, scope: !2948, atomGroup: 23, atomRank: 2)
!3114 = !DILocation(line: 1157, column: 8, scope: !2948)
!3115 = !DILocation(line: 1157, column: 14, scope: !2948, atomGroup: 23, atomRank: 1)
!3116 = !DILocation(line: 1158, column: 22, scope: !2948)
!3117 = !DILocation(line: 1158, column: 28, scope: !2948, atomGroup: 24, atomRank: 2)
!3118 = !DILocation(line: 1158, column: 8, scope: !2948)
!3119 = !DILocation(line: 1158, column: 14, scope: !2948, atomGroup: 24, atomRank: 1)
!3120 = !DILocation(line: 0, scope: !2873, inlinedAt: !3121)
!3121 = distinct !DILocation(line: 1159, column: 15, scope: !2948)
!3122 = !DILocation(line: 1068, column: 13, scope: !2873, inlinedAt: !3121)
!3123 = !DILocation(line: 1070, column: 12, scope: !2882, inlinedAt: !3121)
!3124 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3121)
!3125 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3121, atomGroup: 2, atomRank: 2)
!3126 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3121, atomGroup: 2, atomRank: 1)
!3127 = !DILocation(line: 1068, column: 26, scope: !2873, inlinedAt: !3121)
!3128 = !DILocation(line: 1068, column: 13, scope: !2873, inlinedAt: !3121, atomGroup: 1, atomRank: 2)
!3129 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3121)
!3130 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3121, atomGroup: 4, atomRank: 2)
!3131 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3121, atomGroup: 4, atomRank: 1)
!3132 = !DILocation(line: 0, scope: !2889, inlinedAt: !3121)
!3133 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3121)
!3134 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3121, atomGroup: 9, atomRank: 2)
!3135 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3121, atomGroup: 9, atomRank: 1)
!3136 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3121)
!3137 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3121, atomGroup: 11, atomRank: 2)
!3138 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3121, atomGroup: 11, atomRank: 1)
!3139 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3121)
!3140 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3121, atomGroup: 13, atomRank: 2)
!3141 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3121, atomGroup: 13, atomRank: 1)
!3142 = !DILocation(line: 0, scope: !2894, inlinedAt: !3121)
!3143 = !DILocation(line: 1090, column: 1, scope: !2873, inlinedAt: !3121, atomGroup: 16, atomRank: 1)
!3144 = !DILocation(line: 1159, column: 8, scope: !2948)
!3145 = !DILocation(line: 1159, column: 13, scope: !2948, atomGroup: 25, atomRank: 1)
!3146 = !DILocation(line: 1160, column: 18, scope: !2948, atomGroup: 26, atomRank: 2)
!3147 = !DILocation(line: 1160, column: 8, scope: !2948)
!3148 = !DILocation(line: 1160, column: 16, scope: !2948, atomGroup: 26, atomRank: 1)
!3149 = !DILocation(line: 1161, column: 15, scope: !2948)
!3150 = !DILocation(line: 1161, column: 22, scope: !2948)
!3151 = !DILocation(line: 1161, column: 35, scope: !2948)
!3152 = !DILocation(line: 1161, column: 20, scope: !2948, atomGroup: 27, atomRank: 2)
!3153 = !DILocation(line: 0, scope: !2873, inlinedAt: !3154)
!3154 = distinct !DILocation(line: 1162, column: 20, scope: !2948)
!3155 = !DILocation(line: 1070, column: 12, scope: !2882, inlinedAt: !3154)
!3156 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3154)
!3157 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3154, atomGroup: 2, atomRank: 2)
!3158 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3154, atomGroup: 2, atomRank: 1)
!3159 = !DILocation(line: 1068, column: 13, scope: !2873, inlinedAt: !3154)
!3160 = !DILocation(line: 1068, column: 13, scope: !2873, inlinedAt: !3154, atomGroup: 1, atomRank: 2)
!3161 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3154)
!3162 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3154, atomGroup: 4, atomRank: 2)
!3163 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3154, atomGroup: 4, atomRank: 1)
!3164 = !DILocation(line: 0, scope: !2889, inlinedAt: !3154)
!3165 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3154)
!3166 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3154, atomGroup: 9, atomRank: 2)
!3167 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3154, atomGroup: 9, atomRank: 1)
!3168 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3154)
!3169 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3154, atomGroup: 11, atomRank: 2)
!3170 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3154, atomGroup: 11, atomRank: 1)
!3171 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3154)
!3172 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3154, atomGroup: 13, atomRank: 2)
!3173 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3154, atomGroup: 13, atomRank: 1)
!3174 = !DILocation(line: 0, scope: !2894, inlinedAt: !3154)
!3175 = !DILocation(line: 1090, column: 1, scope: !2873, inlinedAt: !3154, atomGroup: 16, atomRank: 1)
!3176 = !DILocation(line: 1162, column: 59, scope: !2948)
!3177 = !DILocation(line: 1162, column: 54, scope: !2948)
!3178 = !DILocation(line: 1162, column: 65, scope: !2948, atomGroup: 28, atomRank: 2)
!3179 = !DILocation(line: 1162, column: 8, scope: !2948)
!3180 = !DILocation(line: 1162, column: 17, scope: !2948, atomGroup: 28, atomRank: 1)
!3181 = !DILocation(line: 1163, column: 23, scope: !2948)
!3182 = !DILocation(line: 1163, column: 65, scope: !2948)
!3183 = !DILocation(line: 1163, column: 60, scope: !2948)
!3184 = !DILocation(line: 1163, column: 74, scope: !2948, atomGroup: 29, atomRank: 2)
!3185 = !DILocation(line: 1163, column: 8, scope: !2948)
!3186 = !DILocation(line: 1163, column: 20, scope: !2948, atomGroup: 29, atomRank: 1)
!3187 = !DILocation(line: 1164, column: 14, scope: !2948, atomGroup: 30, atomRank: 2)
!3188 = !DILocation(line: 1164, column: 8, scope: !2948)
!3189 = !DILocation(line: 1164, column: 12, scope: !2948, atomGroup: 30, atomRank: 1)
!3190 = !DILocation(line: 0, scope: !1393, inlinedAt: !3191)
!3191 = distinct !DILocation(line: 1165, column: 5, scope: !2948)
!3192 = !DILocation(line: 512, column: 5, scope: !1393, inlinedAt: !3191)
!3193 = !DILocation(line: 514, column: 5, scope: !1393, inlinedAt: !3191)
!3194 = !DILocation(line: 515, column: 28, scope: !1393, inlinedAt: !3191)
!3195 = !DILocation(line: 515, column: 41, scope: !1393, inlinedAt: !3191)
!3196 = !DILocation(line: 515, column: 5, scope: !1393, inlinedAt: !3191)
!3197 = !DILocation(line: 0, scope: !1401, inlinedAt: !3191)
!3198 = !DILocation(line: 516, column: 75, scope: !1401, inlinedAt: !3191)
!3199 = !DILocation(line: 516, column: 70, scope: !1401, inlinedAt: !3191, atomGroup: 2, atomRank: 2)
!3200 = !DILocation(line: 516, column: 102, scope: !1401, inlinedAt: !3191)
!3201 = !DILocation(line: 516, column: 115, scope: !1401, inlinedAt: !3191)
!3202 = !DILocation(line: 516, column: 133, scope: !1401, inlinedAt: !3191)
!3203 = !DILocation(line: 516, column: 128, scope: !1401, inlinedAt: !3191)
!3204 = !DILocation(line: 516, column: 145, scope: !1401, inlinedAt: !3191)
!3205 = !DILocation(line: 516, column: 125, scope: !1401, inlinedAt: !3191, atomGroup: 3, atomRank: 2)
!3206 = !DILocation(line: 516, column: 190, scope: !1401, inlinedAt: !3191)
!3207 = !DILocation(line: 516, column: 185, scope: !1401, inlinedAt: !3191, atomGroup: 4, atomRank: 2)
!3208 = !DILocation(line: 516, column: 223, scope: !1401, inlinedAt: !3191)
!3209 = !DILocation(line: 517, column: 5, scope: !1393, inlinedAt: !3191)
!3210 = !DILocation(line: 518, column: 1, scope: !1393, inlinedAt: !3191)
!3211 = !DILocation(line: 1166, column: 5, scope: !2948)
!3212 = !DILocation(line: 1167, column: 12, scope: !3213)
!3213 = distinct !DILexicalBlock(scope: !2948, file: !26, line: 1167, column: 9)
!3214 = !DILocation(line: 1167, column: 18, scope: !3213)
!3215 = !DILocation(line: 1167, column: 18, scope: !3213, atomGroup: 31, atomRank: 2)
!3216 = !DILocation(line: 1167, column: 18, scope: !3213, atomGroup: 31, atomRank: 1)
!3217 = !DILocation(line: 1168, column: 18, scope: !3218)
!3218 = distinct !DILexicalBlock(scope: !3213, file: !26, line: 1167, column: 27)
!3219 = !DILocation(line: 1168, column: 38, scope: !3218)
!3220 = !DILocation(line: 1168, column: 30, scope: !3218, atomGroup: 32, atomRank: 3)
!3221 = !DILocation(line: 1168, column: 18, scope: !3218, atomGroup: 32, atomRank: 2)
!3222 = !DILocation(line: 1168, column: 12, scope: !3218)
!3223 = !DILocation(line: 1168, column: 16, scope: !3218, atomGroup: 32, atomRank: 1)
!3224 = !DILocation(line: 1170, column: 14, scope: !2988)
!3225 = !DILocation(line: 1169, column: 5, scope: !3218)
!3226 = !DILocation(line: 1170, column: 20, scope: !2988)
!3227 = !DILocation(line: 1170, column: 20, scope: !2988, atomGroup: 33, atomRank: 2)
!3228 = !DILocation(line: 0, scope: !2988)
!3229 = !DILocation(line: 1170, column: 9, scope: !2988, atomGroup: 33, atomRank: 1)
!3230 = !DILocation(line: 1171, column: 16, scope: !2987, atomGroup: 34, atomRank: 1)
!3231 = !DILocation(line: 1172, column: 41, scope: !2986)
!3232 = !DILocation(line: 1172, column: 36, scope: !2986)
!3233 = !DILocation(line: 1172, column: 53, scope: !2986)
!3234 = !DILocation(line: 1172, column: 68, scope: !2986)
!3235 = !DILocation(line: 1172, column: 84, scope: !2986, atomGroup: 35, atomRank: 2)
!3236 = !DILocation(line: 0, scope: !2986)
!3237 = !DILocation(line: 1172, column: 132, scope: !2986, atomGroup: 36, atomRank: 2)
!3238 = !DILocation(line: 1172, column: 172, scope: !2986, atomGroup: 37, atomRank: 2)
!3239 = !DILocation(line: 1172, column: 191, scope: !2986)
!3240 = !DILocation(line: 1172, column: 180, scope: !2986)
!3241 = !DILocation(line: 1173, column: 18, scope: !2987)
!3242 = !DILocation(line: 1173, column: 20, scope: !2987, atomGroup: 38, atomRank: 1)
!3243 = !DILocation(line: 1174, column: 29, scope: !2987)
!3244 = !DILocation(line: 1174, column: 9, scope: !2987)
!3245 = !DILocation(line: 1175, column: 24, scope: !2987)
!3246 = !DILocation(line: 1175, column: 20, scope: !2987)
!3247 = !DILocation(line: 1175, column: 58, scope: !2987)
!3248 = !DILocation(line: 1175, column: 53, scope: !2987)
!3249 = !DILocation(line: 1175, column: 9, scope: !2987)
!3250 = !DILocation(line: 1176, column: 81, scope: !2987)
!3251 = !DILocation(line: 0, scope: !2778, inlinedAt: !3252)
!3252 = distinct !DILocation(line: 1176, column: 26, scope: !2987)
!3253 = !DILocation(line: 1177, column: 5, scope: !2987)
!3254 = !DILocation(line: 1178, column: 16, scope: !3255, atomGroup: 40, atomRank: 1)
!3255 = distinct !DILexicalBlock(scope: !2988, file: !26, line: 1177, column: 12)
!3256 = !DILocation(line: 1179, column: 24, scope: !3255)
!3257 = !DILocation(line: 1179, column: 20, scope: !3255)
!3258 = !DILocation(line: 1179, column: 38, scope: !3255)
!3259 = !DILocation(line: 1179, column: 32, scope: !3255)
!3260 = !DILocation(line: 1179, column: 9, scope: !3255)
!3261 = !DILocation(line: 1180, column: 18, scope: !3255)
!3262 = !DILocation(line: 1180, column: 20, scope: !3255, atomGroup: 41, atomRank: 1)
!3263 = !DILocation(line: 1181, column: 9, scope: !3255)
!3264 = !DILocation(line: 1182, column: 24, scope: !3255)
!3265 = !DILocation(line: 1182, column: 20, scope: !3255)
!3266 = !DILocation(line: 1182, column: 58, scope: !3255)
!3267 = !DILocation(line: 1182, column: 53, scope: !3255)
!3268 = !DILocation(line: 1182, column: 9, scope: !3255)
!3269 = !DILocation(line: 1183, column: 86, scope: !3255)
!3270 = !DILocation(line: 0, scope: !2778, inlinedAt: !3271)
!3271 = distinct !DILocation(line: 1183, column: 26, scope: !3255)
!3272 = !DILocation(line: 1008, column: 33, scope: !2778, inlinedAt: !3228)
!3273 = !DILocation(line: 1011, column: 17, scope: !2790, inlinedAt: !3228)
!3274 = !DILocation(line: 1011, column: 17, scope: !2790, inlinedAt: !3228, atomGroup: 288, atomRank: 1)
!3275 = !DILocation(line: 1011, column: 9, scope: !2790, inlinedAt: !3228, atomGroup: 287, atomRank: 1)
!3276 = !DILocation(line: 1011, column: 9, scope: !2790, inlinedAt: !3228, atomGroup: 286, atomRank: 1)
!3277 = !DILocation(line: 0, scope: !2790, inlinedAt: !3228)
!3278 = !DILocation(line: 1016, column: 15, scope: !2795, inlinedAt: !3228)
!3279 = !DILocation(line: 1016, column: 15, scope: !2795, inlinedAt: !3228, atomGroup: 285, atomRank: 1)
!3280 = !DILocation(line: 1016, column: 15, scope: !2795, inlinedAt: !3228, atomGroup: 284, atomRank: 1)
!3281 = !DILocation(line: 1016, column: 15, scope: !2795, inlinedAt: !3228, atomGroup: 283, atomRank: 1)
!3282 = !DILocation(line: 1016, column: 15, scope: !2795, inlinedAt: !3228, atomGroup: 282, atomRank: 1)
!3283 = !DILocation(line: 1016, column: 15, scope: !2795, inlinedAt: !3228, atomGroup: 281, atomRank: 1)
!3284 = !DILocation(line: 1016, column: 15, scope: !2795, inlinedAt: !3228, atomGroup: 280, atomRank: 1)
!3285 = !DILocation(line: 0, scope: !2795, inlinedAt: !3228)
!3286 = !DILocation(line: 1185, column: 13, scope: !2948)
!3287 = !DILocation(line: 1185, column: 26, scope: !2948)
!3288 = !DILocation(line: 1185, column: 34, scope: !2948)
!3289 = !DILocation(line: 1185, column: 13, scope: !2948, atomGroup: 43, atomRank: 2)
!3290 = !DILocation(line: 1186, column: 10, scope: !2948)
!3291 = !DILocation(line: 1186, column: 26, scope: !2948)
!3292 = !DILocation(line: 1186, column: 48, scope: !2948)
!3293 = !DILocation(line: 1186, column: 43, scope: !2948)
!3294 = !DILocation(line: 1186, column: 60, scope: !2948)
!3295 = !DILocation(line: 1186, column: 40, scope: !2948)
!3296 = !DILocation(line: 1186, column: 24, scope: !2948, atomGroup: 44, atomRank: 2)
!3297 = !DILocation(line: 1187, column: 16, scope: !2948)
!3298 = !DILocation(line: 1187, column: 10, scope: !2948)
!3299 = !DILocation(line: 1187, column: 26, scope: !2948)
!3300 = !DILocation(line: 1187, column: 48, scope: !2948)
!3301 = !DILocation(line: 1187, column: 43, scope: !2948)
!3302 = !DILocation(line: 1187, column: 60, scope: !2948)
!3303 = !DILocation(line: 1187, column: 40, scope: !2948)
!3304 = !DILocation(line: 1187, column: 24, scope: !2948, atomGroup: 45, atomRank: 2)
!3305 = !DILocation(line: 1188, column: 16, scope: !2948)
!3306 = !DILocation(line: 1188, column: 10, scope: !2948)
!3307 = !DILocation(line: 1188, column: 25, scope: !2948)
!3308 = !DILocation(line: 1188, column: 46, scope: !2948)
!3309 = !DILocation(line: 1188, column: 41, scope: !2948)
!3310 = !DILocation(line: 1188, column: 58, scope: !2948)
!3311 = !DILocation(line: 1188, column: 38, scope: !2948)
!3312 = !DILocation(line: 1188, column: 23, scope: !2948, atomGroup: 46, atomRank: 2)
!3313 = !DILocation(line: 1189, column: 52, scope: !2948)
!3314 = !DILocation(line: 1189, column: 5, scope: !2948)
!3315 = !DILocation(line: 1190, column: 50, scope: !2948)
!3316 = !DILocation(line: 1190, column: 47, scope: !2948)
!3317 = !DILocation(line: 1190, column: 59, scope: !2948)
!3318 = !DILocation(line: 1190, column: 5, scope: !2948)
!3319 = !DILocation(line: 1191, column: 18, scope: !2948)
!3320 = !DILocation(line: 1191, column: 14, scope: !2948)
!3321 = !DILocation(line: 1191, column: 5, scope: !2948)
!3322 = !DILocation(line: 1192, column: 5, scope: !2948)
!3323 = !DILocation(line: 1193, column: 5, scope: !2948)
!3324 = !DILocation(line: 1194, column: 5, scope: !2948)
!3325 = !DILocation(line: 1195, column: 5, scope: !2948)
!3326 = !DILocation(line: 1196, column: 18, scope: !2948)
!3327 = !DILocation(line: 1196, column: 14, scope: !2948)
!3328 = !DILocation(line: 1196, column: 5, scope: !2948)
!3329 = !DILocation(line: 1197, column: 5, scope: !2948)
!3330 = !DILocation(line: 1198, column: 19, scope: !2948)
!3331 = !DILocation(line: 1198, column: 15, scope: !2948)
!3332 = !DILocation(line: 1198, column: 5, scope: !2948)
!3333 = !DILocation(line: 1199, column: 5, scope: !2948)
!3334 = !DILocation(line: 1200, column: 5, scope: !2948)
!3335 = !DILocation(line: 1201, column: 20, scope: !2948)
!3336 = !DILocation(line: 1201, column: 16, scope: !2948)
!3337 = !DILocation(line: 1201, column: 35, scope: !2948)
!3338 = !DILocation(line: 1201, column: 48, scope: !2948)
!3339 = !DILocation(line: 1201, column: 5, scope: !2948)
!3340 = !DILocation(line: 1202, column: 18, scope: !2948)
!3341 = !DILocation(line: 1202, column: 14, scope: !2948)
!3342 = !DILocation(line: 1202, column: 5, scope: !2948)
!3343 = !DILocation(line: 1203, column: 5, scope: !2948)
!3344 = !DILocation(line: 1204, column: 12, scope: !2948)
!3345 = !DILocation(line: 1204, column: 14, scope: !2948, atomGroup: 47, atomRank: 1)
!3346 = !DILocation(line: 1205, column: 21, scope: !2948)
!3347 = !DILocation(line: 1205, column: 28, scope: !2948)
!3348 = !DILocation(line: 1205, column: 41, scope: !2948)
!3349 = !DILocation(line: 1205, column: 26, scope: !2948, atomGroup: 48, atomRank: 2)
!3350 = !DILocation(line: 1205, column: 8, scope: !2948)
!3351 = !DILocation(line: 1205, column: 16, scope: !2948, atomGroup: 48, atomRank: 1)
!3352 = !DILocation(line: 1206, column: 15, scope: !2948)
!3353 = !DILocation(line: 1206, column: 27, scope: !2948, atomGroup: 49, atomRank: 3)
!3354 = !DILocation(line: 1206, column: 15, scope: !2948, atomGroup: 49, atomRank: 2)
!3355 = !DILocation(line: 1206, column: 8, scope: !2948)
!3356 = !DILocation(line: 1206, column: 13, scope: !2948, atomGroup: 49, atomRank: 1)
!3357 = !DILocation(line: 1207, column: 5, scope: !2948, atomGroup: 50, atomRank: 1)
!3358 = !DILocation(line: 1208, column: 1, scope: !2948)
!3359 = !DILocation(line: 1208, column: 1, scope: !2948, atomGroup: 51, atomRank: 1)
!3360 = distinct !DISubprogram(name: "EftAura_SpawnFlames", scope: !26, file: !26, line: 1212, type: !2639, scopeLine: 1212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3361, keyInstructions: true)
!3361 = !{!3362, !3363, !3364, !3365, !3366, !3367, !3368, !3369, !3370, !3371, !3372, !3373, !3374, !3375, !3376, !3377, !3378, !3379, !3380, !3381, !3382, !3383, !3384, !3388, !3389, !3390, !3391, !3392}
!3362 = !DILocalVariable(name: "aura", arg: 1, scope: !3360, file: !26, line: 1212, type: !1499)
!3363 = !DILocalVariable(name: "objId", arg: 2, scope: !3360, file: !26, line: 1212, type: !29)
!3364 = !DILocalVariable(name: "part", arg: 3, scope: !3360, file: !26, line: 1212, type: !29)
!3365 = !DILocalVariable(name: "once", arg: 4, scope: !3360, file: !26, line: 1212, type: !29)
!3366 = !DILocalVariable(name: "pos", scope: !3360, file: !26, line: 1213, type: !4)
!3367 = !DILocalVariable(name: "nodePos", scope: !3360, file: !26, line: 1214, type: !4)
!3368 = !DILocalVariable(name: "delta", scope: !3360, file: !26, line: 1215, type: !4)
!3369 = !DILocalVariable(name: "d", scope: !3360, file: !26, line: 1216, type: !4)
!3370 = !DILocalVariable(name: "offset", scope: !3360, file: !26, line: 1217, type: !4)
!3371 = !DILocalVariable(name: "along", scope: !3360, file: !26, line: 1218, type: !4)
!3372 = !DILocalVariable(name: "radial", scope: !3360, file: !26, line: 1219, type: !4)
!3373 = !DILocalVariable(name: "ret", scope: !3360, file: !26, line: 1220, type: !29)
!3374 = !DILocalVariable(name: "count", scope: !3360, file: !26, line: 1221, type: !29)
!3375 = !DILocalVariable(name: "one", scope: !3360, file: !26, line: 1222, type: !13)
!3376 = !DILocalVariable(name: "scale", scope: !3360, file: !26, line: 1223, type: !13)
!3377 = !DILocalVariable(name: "step", scope: !3360, file: !26, line: 1224, type: !13)
!3378 = !DILocalVariable(name: "len", scope: !3360, file: !26, line: 1225, type: !13)
!3379 = !DILocalVariable(name: "t", scope: !3360, file: !26, line: 1226, type: !13)
!3380 = !DILocalVariable(name: "r1", scope: !3360, file: !26, line: 1227, type: !13)
!3381 = !DILocalVariable(name: "node", scope: !3360, file: !26, line: 1228, type: !29)
!3382 = !DILocalVariable(name: "alt", scope: !3360, file: !26, line: 1229, type: !29)
!3383 = !DILocalVariable(name: "i", scope: !3360, file: !26, line: 1230, type: !29)
!3384 = !DILocalVariable(name: "__r2l58", scope: !3385, file: !26, line: 1252, type: !9)
!3385 = distinct !DILexicalBlock(scope: !3386, file: !26, line: 1252, column: 10)
!3386 = distinct !DILexicalBlock(scope: !3387, file: !26, line: 1244, column: 33)
!3387 = distinct !DILexicalBlock(scope: !3360, file: !26, line: 1244, column: 5)
!3388 = !DILocalVariable(name: "__r2l59", scope: !3385, file: !26, line: 1252, type: !13)
!3389 = !DILocalVariable(name: "__r2l60", scope: !3385, file: !26, line: 1252, type: !29)
!3390 = !DILocalVariable(name: "__r2l61", scope: !3385, file: !26, line: 1252, type: !29)
!3391 = !DILocalVariable(name: "__r2l62", scope: !3385, file: !26, line: 1252, type: !31)
!3392 = !DILocalVariable(name: "__r2l63", scope: !3385, file: !26, line: 1252, type: !1499)
!3393 = distinct !DIAssignID()
!3394 = !DILocation(line: 0, scope: !1858, inlinedAt: !3395)
!3395 = distinct !DILocation(line: 1252, column: 254, scope: !3385)
!3396 = distinct !DIAssignID()
!3397 = distinct !DIAssignID()
!3398 = !DILocation(line: 0, scope: !3360)
!3399 = distinct !DIAssignID()
!3400 = distinct !DIAssignID()
!3401 = distinct !DIAssignID()
!3402 = distinct !DIAssignID()
!3403 = distinct !DIAssignID()
!3404 = distinct !DIAssignID()
!3405 = !DILocation(line: 1213, column: 5, scope: !3360)
!3406 = !DILocation(line: 1214, column: 5, scope: !3360)
!3407 = !DILocation(line: 1215, column: 5, scope: !3360)
!3408 = !DILocation(line: 1216, column: 5, scope: !3360)
!3409 = !DILocation(line: 1217, column: 5, scope: !3360)
!3410 = !DILocation(line: 1218, column: 5, scope: !3360)
!3411 = !DILocation(line: 1219, column: 5, scope: !3360)
!3412 = !DILocation(line: 1223, column: 23, scope: !3360)
!3413 = !DILocation(line: 1223, column: 23, scope: !3360, atomGroup: 4, atomRank: 2)
!3414 = !DILocation(line: 1224, column: 16, scope: !3360)
!3415 = !DILocation(line: 1224, column: 29, scope: !3360)
!3416 = !DILocation(line: 1224, column: 39, scope: !3360, atomGroup: 5, atomRank: 2)
!3417 = !DILocation(line: 1232, column: 28, scope: !3360)
!3418 = !DILocation(line: 1232, column: 22, scope: !3360)
!3419 = !DILocation(line: 1232, column: 5, scope: !3360)
!3420 = !DILocation(line: 1233, column: 5, scope: !3360)
!3421 = !DILocation(line: 1234, column: 12, scope: !3360)
!3422 = !DILocation(line: 1234, column: 37, scope: !3360)
!3423 = !DILocation(line: 1234, column: 37, scope: !3360, atomGroup: 6, atomRank: 2)
!3424 = !DILocation(line: 1235, column: 14, scope: !3425, atomGroup: 7, atomRank: 2)
!3425 = distinct !DILexicalBlock(scope: !3360, file: !26, line: 1235, column: 9)
!3426 = !DILocation(line: 1235, column: 14, scope: !3425, atomGroup: 7, atomRank: 1)
!3427 = !DILocation(line: 1236, column: 9, scope: !3428)
!3428 = distinct !DILexicalBlock(scope: !3425, file: !26, line: 1235, column: 20)
!3429 = !DILocation(line: 1237, column: 9, scope: !3428)
!3430 = !DILocation(line: 1238, column: 26, scope: !3428)
!3431 = !DILocation(line: 1238, column: 15, scope: !3428, atomGroup: 8, atomRank: 2)
!3432 = !DILocation(line: 1239, column: 9, scope: !3428)
!3433 = !DILocation(line: 1240, column: 18, scope: !3434, atomGroup: 9, atomRank: 2)
!3434 = distinct !DILexicalBlock(scope: !3428, file: !26, line: 1240, column: 13)
!3435 = !DILocation(line: 1240, column: 18, scope: !3434, atomGroup: 9, atomRank: 1)
!3436 = !DILocation(line: 1241, column: 25, scope: !3437)
!3437 = distinct !DILexicalBlock(scope: !3434, file: !26, line: 1240, column: 25)
!3438 = !DILocation(line: 1241, column: 32, scope: !3437, atomGroup: 10, atomRank: 3)
!3439 = !DILocation(line: 1241, column: 21, scope: !3437, atomGroup: 10, atomRank: 2)
!3440 = !DILocation(line: 1244, column: 19, scope: !3387, atomGroup: 289, atomRank: 1)
!3441 = !DILocation(line: 1244, column: 5, scope: !3360, atomGroup: 290, atomRank: 1)
!3442 = !DILocation(line: 0, scope: !3443)
!3443 = distinct !DILexicalBlock(scope: !3386, file: !26, line: 1245, column: 13)
!3444 = !DILocation(line: 1245, column: 18, scope: !3443, atomGroup: 14, atomRank: 1)
!3445 = !DILocation(line: 1250, column: 9, scope: !3386)
!3446 = !DILocation(line: 1251, column: 20, scope: !3386)
!3447 = !DILocation(line: 1251, column: 15, scope: !3386)
!3448 = !DILocation(line: 1251, column: 32, scope: !3386)
!3449 = !DILocation(line: 1251, column: 47, scope: !3386)
!3450 = !DILocation(line: 1251, column: 63, scope: !3386, atomGroup: 17, atomRank: 2)
!3451 = !DILocation(line: 1252, column: 41, scope: !3385)
!3452 = !DILocation(line: 1252, column: 36, scope: !3385)
!3453 = !DILocation(line: 1252, column: 53, scope: !3385)
!3454 = !DILocation(line: 1252, column: 68, scope: !3385)
!3455 = !DILocation(line: 1252, column: 84, scope: !3385, atomGroup: 18, atomRank: 2)
!3456 = !DILocation(line: 0, scope: !3385)
!3457 = !DILocation(line: 640, column: 5, scope: !1858, inlinedAt: !3395)
!3458 = !DILocation(line: 641, column: 5, scope: !1858, inlinedAt: !3395)
!3459 = !DILocation(line: 643, column: 25, scope: !1858, inlinedAt: !3395, atomGroup: 1, atomRank: 2)
!3460 = !DILocation(line: 643, column: 12, scope: !1858, inlinedAt: !3395, atomGroup: 1, atomRank: 1)
!3461 = distinct !DIAssignID()
!3462 = !DILocation(line: 644, column: 24, scope: !1858, inlinedAt: !3395, atomGroup: 2, atomRank: 2)
!3463 = !DILocation(line: 644, column: 12, scope: !1858, inlinedAt: !3395, atomGroup: 2, atomRank: 1)
!3464 = distinct !DIAssignID()
!3465 = !DILocation(line: 645, column: 25, scope: !1858, inlinedAt: !3395, atomGroup: 3, atomRank: 2)
!3466 = !DILocation(line: 645, column: 12, scope: !1858, inlinedAt: !3395, atomGroup: 3, atomRank: 1)
!3467 = distinct !DIAssignID()
!3468 = !DILocation(line: 646, column: 12, scope: !1858, inlinedAt: !3395, atomGroup: 4, atomRank: 1)
!3469 = distinct !DIAssignID()
!3470 = !DILocation(line: 647, column: 5, scope: !1858, inlinedAt: !3395)
!3471 = !DILocation(line: 648, column: 5, scope: !1858, inlinedAt: !3395)
!3472 = !DILocation(line: 649, column: 9, scope: !1858, inlinedAt: !3395, atomGroup: 5, atomRank: 1)
!3473 = distinct !DIAssignID()
!3474 = !DILocation(line: 650, column: 5, scope: !1858, inlinedAt: !3395)
!3475 = !DILocation(line: 651, column: 12, scope: !1858, inlinedAt: !3395, atomGroup: 6, atomRank: 1)
!3476 = distinct !DIAssignID()
!3477 = !DILocation(line: 652, column: 16, scope: !1858, inlinedAt: !3395)
!3478 = !DILocation(line: 652, column: 18, scope: !1858, inlinedAt: !3395, atomGroup: 7, atomRank: 2)
!3479 = !DILocation(line: 652, column: 12, scope: !1858, inlinedAt: !3395, atomGroup: 7, atomRank: 1)
!3480 = distinct !DIAssignID()
!3481 = !DILocation(line: 653, column: 16, scope: !1858, inlinedAt: !3395)
!3482 = !DILocation(line: 653, column: 18, scope: !1858, inlinedAt: !3395, atomGroup: 8, atomRank: 2)
!3483 = !DILocation(line: 653, column: 12, scope: !1858, inlinedAt: !3395, atomGroup: 8, atomRank: 1)
!3484 = distinct !DIAssignID()
!3485 = !DILocation(line: 654, column: 16, scope: !1858, inlinedAt: !3395)
!3486 = !DILocation(line: 654, column: 18, scope: !1858, inlinedAt: !3395, atomGroup: 9, atomRank: 2)
!3487 = !DILocation(line: 654, column: 12, scope: !1858, inlinedAt: !3395, atomGroup: 9, atomRank: 1)
!3488 = distinct !DIAssignID()
!3489 = !DILocation(line: 655, column: 1, scope: !1858, inlinedAt: !3395)
!3490 = !DILocation(line: 1253, column: 9, scope: !3386)
!3491 = !DILocation(line: 1254, column: 9, scope: !3386)
!3492 = !DILocation(line: 1255, column: 19, scope: !3493)
!3493 = distinct !DILexicalBlock(scope: !3386, file: !26, line: 1255, column: 13)
!3494 = !DILocation(line: 1255, column: 27, scope: !3493)
!3495 = !DILocation(line: 1255, column: 27, scope: !3493, atomGroup: 24, atomRank: 2)
!3496 = !DILocation(line: 1255, column: 27, scope: !3493, atomGroup: 24, atomRank: 1)
!3497 = !DILocation(line: 0, scope: !3493)
!3498 = !DILocation(line: 1262, column: 25, scope: !3499)
!3499 = distinct !DILexicalBlock(scope: !3386, file: !26, line: 1262, column: 13)
!3500 = !DILocation(line: 1262, column: 31, scope: !3499)
!3501 = !DILocation(line: 1262, column: 36, scope: !3499, atomGroup: 29, atomRank: 2)
!3502 = !DILocation(line: 1262, column: 36, scope: !3499, atomGroup: 29, atomRank: 1)
!3503 = !DILocation(line: 1269, column: 15, scope: !3386, atomGroup: 33, atomRank: 2)
!3504 = !DILocation(line: 1270, column: 17, scope: !3505, atomGroup: 34, atomRank: 2)
!3505 = distinct !DILexicalBlock(scope: !3386, file: !26, line: 1270, column: 13)
!3506 = !DILocation(line: 1270, column: 17, scope: !3505, atomGroup: 34, atomRank: 1)
!3507 = !DILocation(line: 1271, column: 29, scope: !3508)
!3508 = distinct !DILexicalBlock(scope: !3505, file: !26, line: 1270, column: 23)
!3509 = !DILocation(line: 1271, column: 29, scope: !3508, atomGroup: 35, atomRank: 2)
!3510 = !DILocation(line: 1271, column: 29, scope: !3508, atomGroup: 35, atomRank: 1)
!3511 = !DILocation(line: 1272, column: 34, scope: !3512, atomGroup: 36, atomRank: 2)
!3512 = distinct !DILexicalBlock(scope: !3508, file: !26, line: 1272, column: 17)
!3513 = !DILocation(line: 1272, column: 34, scope: !3512, atomGroup: 36, atomRank: 1)
!3514 = !DILocation(line: 1273, column: 30, scope: !3515, atomGroup: 37, atomRank: 1)
!3515 = distinct !DILexicalBlock(scope: !3516, file: !26, line: 1273, column: 21)
!3516 = distinct !DILexicalBlock(scope: !3512, file: !26, line: 1272, column: 40)
!3517 = !DILocation(line: 1273, column: 35, scope: !3515)
!3518 = !DILocation(line: 1273, column: 47, scope: !3515)
!3519 = !DILocation(line: 1273, column: 47, scope: !3515, atomGroup: 38, atomRank: 2)
!3520 = !DILocation(line: 1273, column: 30, scope: !3515, atomGroup: 38, atomRank: 1)
!3521 = !DILocation(line: 1274, column: 25, scope: !3522)
!3522 = distinct !DILexicalBlock(scope: !3523, file: !26, line: 1274, column: 25)
!3523 = distinct !DILexicalBlock(scope: !3515, file: !26, line: 1273, column: 53)
!3524 = !DILocation(line: 1274, column: 25, scope: !3522, atomGroup: 39, atomRank: 2)
!3525 = !DILocation(line: 1274, column: 25, scope: !3522, atomGroup: 39, atomRank: 1)
!3526 = !DILocation(line: 1275, column: 41, scope: !3527)
!3527 = distinct !DILexicalBlock(scope: !3522, file: !26, line: 1274, column: 88)
!3528 = !DILocation(line: 1275, column: 41, scope: !3527, atomGroup: 40, atomRank: 2)
!3529 = !DILocation(line: 1275, column: 41, scope: !3527, atomGroup: 40, atomRank: 1)
!3530 = !DILocation(line: 1276, column: 21, scope: !3527)
!3531 = !DILocation(line: 1280, column: 13, scope: !3532, atomGroup: 41, atomRank: 1)
!3532 = distinct !DILexicalBlock(scope: !3386, file: !26, line: 1280, column: 13)
!3533 = distinct !{!3533, !3534, !3535}
!3534 = !DILocation(line: 1244, column: 5, scope: !3360)
!3535 = !DILocation(line: 1283, column: 5, scope: !3360)
!3536 = !DILocation(line: 1285, column: 1, scope: !3360)
!3537 = !DILocation(line: 1284, column: 5, scope: !3360, atomGroup: 46, atomRank: 1)
!3538 = distinct !DISubprogram(name: "EftAura_Start", scope: !26, file: !26, line: 1288, type: !3539, scopeLine: 1288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3541, keyInstructions: true)
!3539 = !DISubroutineType(types: !3540)
!3540 = !{null, !1499, !373, !29}
!3541 = !{!3542, !3543, !3544}
!3542 = !DILocalVariable(name: "aura", arg: 1, scope: !3538, file: !26, line: 1288, type: !1499)
!3543 = !DILocalVariable(name: "arg", arg: 2, scope: !3538, file: !26, line: 1288, type: !373)
!3544 = !DILocalVariable(name: "reset", arg: 3, scope: !3538, file: !26, line: 1288, type: !29)
!3545 = !DILocation(line: 0, scope: !3538)
!3546 = !DILocation(line: 1289, column: 17, scope: !3538)
!3547 = !DILocation(line: 1289, column: 17, scope: !3538, atomGroup: 1, atomRank: 2)
!3548 = !DILocation(line: 1289, column: 17, scope: !3538, atomGroup: 1, atomRank: 1)
!3549 = !DILocation(line: 1290, column: 9, scope: !3550)
!3550 = distinct !DILexicalBlock(scope: !3538, file: !26, line: 1290, column: 9)
!3551 = !DILocation(line: 1290, column: 16, scope: !3550, atomGroup: 2, atomRank: 2)
!3552 = !DILocation(line: 1290, column: 16, scope: !3550, atomGroup: 2, atomRank: 1)
!3553 = !DILocation(line: 0, scope: !3550)
!3554 = !DILocation(line: 1295, column: 9, scope: !3555, atomGroup: 5, atomRank: 2)
!3555 = distinct !DILexicalBlock(scope: !3538, file: !26, line: 1295, column: 9)
!3556 = !DILocation(line: 1295, column: 9, scope: !3555, atomGroup: 5, atomRank: 1)
!3557 = !DILocation(line: 1296, column: 15, scope: !3558)
!3558 = distinct !DILexicalBlock(scope: !3555, file: !26, line: 1295, column: 16)
!3559 = !DILocation(line: 1296, column: 21, scope: !3558, atomGroup: 6, atomRank: 1)
!3560 = !DILocation(line: 1297, column: 15, scope: !3558)
!3561 = !DILocation(line: 1297, column: 21, scope: !3558, atomGroup: 7, atomRank: 1)
!3562 = !DILocation(line: 1298, column: 15, scope: !3558)
!3563 = !DILocation(line: 1298, column: 26, scope: !3558, atomGroup: 8, atomRank: 1)
!3564 = !DILocation(line: 1299, column: 15, scope: !3558)
!3565 = !DILocation(line: 1299, column: 21, scope: !3558, atomGroup: 9, atomRank: 1)
!3566 = !DILocation(line: 1300, column: 15, scope: !3558)
!3567 = !DILocation(line: 1300, column: 21, scope: !3558, atomGroup: 10, atomRank: 1)
!3568 = !DILocation(line: 1301, column: 15, scope: !3558)
!3569 = !DILocation(line: 1301, column: 21, scope: !3558, atomGroup: 11, atomRank: 1)
!3570 = !DILocation(line: 1302, column: 15, scope: !3558)
!3571 = !DILocation(line: 1302, column: 25, scope: !3558, atomGroup: 12, atomRank: 1)
!3572 = !DILocation(line: 1303, column: 15, scope: !3558)
!3573 = !DILocation(line: 1303, column: 21, scope: !3558, atomGroup: 13, atomRank: 1)
!3574 = !DILocation(line: 1304, column: 15, scope: !3558)
!3575 = !DILocation(line: 1304, column: 21, scope: !3558, atomGroup: 14, atomRank: 1)
!3576 = !DILocation(line: 1305, column: 15, scope: !3558)
!3577 = !DILocation(line: 1305, column: 20, scope: !3558, atomGroup: 15, atomRank: 1)
!3578 = !DILocation(line: 1306, column: 5, scope: !3558)
!3579 = !DILocation(line: 1307, column: 1, scope: !3538, atomGroup: 16, atomRank: 1)
!3580 = distinct !DISubprogram(name: "EftAura_FreeFlames", scope: !26, file: !26, line: 1310, type: !1981, scopeLine: 1310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3581, keyInstructions: true)
!3581 = !{!3582, !3583, !3585}
!3582 = !DILocalVariable(name: "objId", arg: 1, scope: !3580, file: !26, line: 1310, type: !29)
!3583 = !DILocalVariable(name: "link", scope: !3580, file: !26, line: 1311, type: !3584)
!3584 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2603, size: 32)
!3585 = !DILocalVariable(name: "p", scope: !3580, file: !26, line: 1312, type: !2603)
!3586 = !DILocation(line: 0, scope: !3580)
!3587 = !DILocation(line: 1311, column: 60, scope: !3580)
!3588 = !DILocation(line: 1311, column: 74, scope: !3580, atomGroup: 1, atomRank: 2)
!3589 = !DILocation(line: 1314, column: 12, scope: !3580)
!3590 = !DILocation(line: 1314, column: 18, scope: !3580, atomGroup: 292, atomRank: 1)
!3591 = !DILocation(line: 1314, column: 5, scope: !3580, atomGroup: 293, atomRank: 1)
!3592 = !DILocation(line: 1316, column: 16, scope: !3593)
!3593 = distinct !DILexicalBlock(scope: !3594, file: !26, line: 1316, column: 13)
!3594 = distinct !DILexicalBlock(scope: !3580, file: !26, line: 1314, column: 24)
!3595 = !DILocation(line: 1316, column: 13, scope: !3593)
!3596 = !DILocation(line: 1316, column: 22, scope: !3593, atomGroup: 5, atomRank: 2)
!3597 = !DILocation(line: 0, scope: !3593)
!3598 = !DILocation(line: 1316, column: 22, scope: !3593, atomGroup: 5, atomRank: 1)
!3599 = !DILocation(line: 1319, column: 24, scope: !3600, atomGroup: 7, atomRank: 2)
!3600 = distinct !DILexicalBlock(scope: !3593, file: !26, line: 1318, column: 16)
!3601 = !DILocation(line: 1319, column: 19, scope: !3600, atomGroup: 7, atomRank: 1)
!3602 = !DILocation(line: 1320, column: 23, scope: !3600)
!3603 = !DILocation(line: 1320, column: 37, scope: !3600)
!3604 = !DILocation(line: 1320, column: 37, scope: !3600, atomGroup: 8, atomRank: 2)
!3605 = !DILocation(line: 1320, column: 21, scope: !3600, atomGroup: 8, atomRank: 1)
!3606 = !DILocation(line: 1321, column: 13, scope: !3600)
!3607 = !DILocation(line: 1321, column: 27, scope: !3600)
!3608 = !DILocation(line: 1321, column: 37, scope: !3600, atomGroup: 9, atomRank: 1)
!3609 = !DILocation(line: 1314, column: 18, scope: !3580, atomGroup: 2, atomRank: 1)
!3610 = !DILocation(line: 1314, column: 5, scope: !3580, atomGroup: 3, atomRank: 1)
!3611 = distinct !{!3611, !3612, !3613}
!3612 = !DILocation(line: 1314, column: 5, scope: !3580)
!3613 = !DILocation(line: 1323, column: 5, scope: !3580)
!3614 = !DILocation(line: 1324, column: 1, scope: !3580, atomGroup: 10, atomRank: 1)
!3615 = distinct !DISubprogram(name: "EftAura_StepFlames", scope: !26, file: !26, line: 1328, type: !2334, scopeLine: 1328, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3616, keyInstructions: true)
!3616 = !{!3617, !3618, !3619, !3620, !3621, !3622, !3623, !3624, !3625, !3626, !3627, !3628}
!3617 = !DILocalVariable(name: "aura", arg: 1, scope: !3615, file: !26, line: 1328, type: !1499)
!3618 = !DILocalVariable(name: "objId", arg: 2, scope: !3615, file: !26, line: 1328, type: !29)
!3619 = !DILocalVariable(name: "pos", scope: !3615, file: !26, line: 1329, type: !4)
!3620 = !DILocalVariable(name: "base", scope: !3615, file: !26, line: 1330, type: !4)
!3621 = !DILocalVariable(name: "end", scope: !3615, file: !26, line: 1331, type: !4)
!3622 = !DILocalVariable(name: "d", scope: !3615, file: !26, line: 1332, type: !4)
!3623 = !DILocalVariable(name: "tmp", scope: !3615, file: !26, line: 1333, type: !4)
!3624 = !DILocalVariable(name: "link", scope: !3615, file: !26, line: 1334, type: !3584)
!3625 = !DILocalVariable(name: "f", scope: !3615, file: !26, line: 1335, type: !2603)
!3626 = !DILocalVariable(name: "move", scope: !3615, file: !26, line: 1336, type: !3)
!3627 = !DILocalVariable(name: "color", scope: !3615, file: !26, line: 1337, type: !3)
!3628 = !DILocalVariable(name: "t", scope: !3615, file: !26, line: 1338, type: !13)
!3629 = distinct !DIAssignID()
!3630 = !DILocation(line: 0, scope: !3615)
!3631 = distinct !DIAssignID()
!3632 = distinct !DIAssignID()
!3633 = distinct !DIAssignID()
!3634 = distinct !DIAssignID()
!3635 = !DILocation(line: 1329, column: 5, scope: !3615)
!3636 = !DILocation(line: 1330, column: 5, scope: !3615)
!3637 = !DILocation(line: 1331, column: 5, scope: !3615)
!3638 = !DILocation(line: 1332, column: 5, scope: !3615)
!3639 = !DILocation(line: 1333, column: 5, scope: !3615)
!3640 = !DILocation(line: 1340, column: 13, scope: !3615)
!3641 = !DILocation(line: 1340, column: 27, scope: !3615, atomGroup: 1, atomRank: 2)
!3642 = !DILocation(line: 1341, column: 12, scope: !3615)
!3643 = !DILocation(line: 1341, column: 18, scope: !3615, atomGroup: 294, atomRank: 1)
!3644 = !DILocation(line: 1341, column: 5, scope: !3615, atomGroup: 295, atomRank: 1)
!3645 = !DILocation(line: 1343, column: 16, scope: !3646)
!3646 = distinct !DILexicalBlock(scope: !3647, file: !26, line: 1343, column: 13)
!3647 = distinct !DILexicalBlock(scope: !3615, file: !26, line: 1341, column: 24)
!3648 = !DILocation(line: 1343, column: 13, scope: !3646)
!3649 = !DILocation(line: 1343, column: 22, scope: !3646, atomGroup: 5, atomRank: 2)
!3650 = !DILocation(line: 1343, column: 22, scope: !3646, atomGroup: 5, atomRank: 1)
!3651 = !DILocation(line: 1344, column: 29, scope: !3652)
!3652 = distinct !DILexicalBlock(scope: !3653, file: !26, line: 1344, column: 17)
!3653 = distinct !DILexicalBlock(scope: !3646, file: !26, line: 1343, column: 32)
!3654 = !DILocation(line: 1344, column: 24, scope: !3652, atomGroup: 6, atomRank: 2)
!3655 = !DILocation(line: 1344, column: 24, scope: !3652, atomGroup: 6, atomRank: 1)
!3656 = !DILocation(line: 1345, column: 49, scope: !3657)
!3657 = distinct !DILexicalBlock(scope: !3652, file: !26, line: 1344, column: 35)
!3658 = !DILocation(line: 1345, column: 35, scope: !3657)
!3659 = !DILocation(line: 1345, column: 17, scope: !3657)
!3660 = !DILocation(line: 1346, column: 17, scope: !3657)
!3661 = !DILocation(line: 1347, column: 21, scope: !3662)
!3662 = distinct !DILexicalBlock(scope: !3657, file: !26, line: 1347, column: 21)
!3663 = !DILocation(line: 1347, column: 43, scope: !3662)
!3664 = !DILocation(line: 1347, column: 49, scope: !3662)
!3665 = !DILocation(line: 1347, column: 54, scope: !3662, atomGroup: 7, atomRank: 2)
!3666 = !DILocation(line: 1347, column: 54, scope: !3662, atomGroup: 7, atomRank: 1)
!3667 = !DILocation(line: 1348, column: 38, scope: !3668)
!3668 = distinct !DILexicalBlock(scope: !3662, file: !26, line: 1347, column: 60)
!3669 = !DILocation(line: 1348, column: 21, scope: !3668)
!3670 = !DILocation(line: 1349, column: 21, scope: !3668)
!3671 = !DILocation(line: 1350, column: 45, scope: !3668)
!3672 = !DILocation(line: 1350, column: 21, scope: !3668)
!3673 = !DILocation(line: 1351, column: 21, scope: !3668)
!3674 = !DILocation(line: 1352, column: 17, scope: !3668)
!3675 = !DILocation(line: 1353, column: 42, scope: !3657)
!3676 = !DILocation(line: 1353, column: 38, scope: !3657)
!3677 = !DILocation(line: 1353, column: 17, scope: !3657)
!3678 = !DILocation(line: 1354, column: 24, scope: !3657)
!3679 = !DILocation(line: 1354, column: 34, scope: !3657)
!3680 = !DILocation(line: 1354, column: 29, scope: !3657, atomGroup: 8, atomRank: 2)
!3681 = !DILocation(line: 1355, column: 35, scope: !3657)
!3682 = !DILocation(line: 1355, column: 17, scope: !3657)
!3683 = !DILocation(line: 0, scope: !1837, inlinedAt: !3684)
!3684 = distinct !DILocation(line: 1356, column: 17, scope: !3657)
!3685 = !DILocation(line: 635, column: 20, scope: !1837, inlinedAt: !3684)
!3686 = !DILocation(line: 635, column: 28, scope: !1837, inlinedAt: !3684)
!3687 = !DILocation(line: 635, column: 67, scope: !1837, inlinedAt: !3684)
!3688 = !DILocation(line: 635, column: 50, scope: !1837, inlinedAt: !3684)
!3689 = !DILocation(line: 635, column: 95, scope: !1837, inlinedAt: !3684)
!3690 = !DILocation(line: 635, column: 74, scope: !1837, inlinedAt: !3684)
!3691 = !DILocation(line: 635, column: 101, scope: !1837, inlinedAt: !3684)
!3692 = !DILocation(line: 635, column: 72, scope: !1837, inlinedAt: !3684)
!3693 = !DILocation(line: 635, column: 26, scope: !1837, inlinedAt: !3684)
!3694 = !DILocation(line: 635, column: 113, scope: !1837, inlinedAt: !3684)
!3695 = !DILocation(line: 635, column: 129, scope: !1837, inlinedAt: !3684)
!3696 = !DILocation(line: 635, column: 108, scope: !1837, inlinedAt: !3684, atomGroup: 1, atomRank: 2)
!3697 = !DILocation(line: 635, column: 14, scope: !1837, inlinedAt: !3684, atomGroup: 1, atomRank: 1)
!3698 = !DILocation(line: 1357, column: 38, scope: !3657)
!3699 = !DILocation(line: 1357, column: 34, scope: !3657)
!3700 = !DILocation(line: 1357, column: 60, scope: !3657)
!3701 = !DILocation(line: 1357, column: 52, scope: !3657)
!3702 = !DILocation(line: 1357, column: 17, scope: !3657)
!3703 = !DILocation(line: 1358, column: 28, scope: !3657, atomGroup: 9, atomRank: 2)
!3704 = !DILocation(line: 1359, column: 26, scope: !3657)
!3705 = !DILocation(line: 1359, column: 17, scope: !3657)
!3706 = !DILocation(line: 1360, column: 30, scope: !3657)
!3707 = !DILocation(line: 1360, column: 26, scope: !3657)
!3708 = !DILocation(line: 1360, column: 17, scope: !3657)
!3709 = !DILocation(line: 1361, column: 24, scope: !3657)
!3710 = !DILocation(line: 1361, column: 26, scope: !3657, atomGroup: 10, atomRank: 1)
!3711 = !DILocation(line: 1362, column: 31, scope: !3657)
!3712 = !DILocation(line: 1362, column: 20, scope: !3657)
!3713 = !DILocation(line: 1362, column: 25, scope: !3657)
!3714 = !DILocation(line: 1362, column: 25, scope: !3657, atomGroup: 11, atomRank: 2)
!3715 = !DILocation(line: 1362, column: 25, scope: !3657, atomGroup: 11, atomRank: 1)
!3716 = !DILocation(line: 1363, column: 34, scope: !3657)
!3717 = !DILocation(line: 1363, column: 20, scope: !3657)
!3718 = !DILocation(line: 1363, column: 28, scope: !3657)
!3719 = !DILocation(line: 1363, column: 28, scope: !3657, atomGroup: 12, atomRank: 2)
!3720 = !DILocation(line: 1363, column: 28, scope: !3657, atomGroup: 12, atomRank: 1)
!3721 = !DILocation(line: 1364, column: 29, scope: !3722, atomGroup: 13, atomRank: 2)
!3722 = distinct !DILexicalBlock(scope: !3657, file: !26, line: 1364, column: 21)
!3723 = !DILocation(line: 1364, column: 29, scope: !3722, atomGroup: 13, atomRank: 1)
!3724 = !DILocation(line: 1365, column: 29, scope: !3725, atomGroup: 14, atomRank: 1)
!3725 = distinct !DILexicalBlock(scope: !3722, file: !26, line: 1364, column: 39)
!3726 = !DILocation(line: 1366, column: 17, scope: !3725)
!3727 = !DILocation(line: 1367, column: 32, scope: !3728, atomGroup: 15, atomRank: 2)
!3728 = distinct !DILexicalBlock(scope: !3657, file: !26, line: 1367, column: 21)
!3729 = !DILocation(line: 1367, column: 32, scope: !3728, atomGroup: 15, atomRank: 1)
!3730 = !DILocation(line: 1368, column: 32, scope: !3731, atomGroup: 16, atomRank: 1)
!3731 = distinct !DILexicalBlock(scope: !3728, file: !26, line: 1367, column: 42)
!3732 = !DILocation(line: 1369, column: 17, scope: !3731)
!3733 = !DILocation(line: 1370, column: 26, scope: !3734)
!3734 = distinct !DILexicalBlock(scope: !3657, file: !26, line: 1370, column: 21)
!3735 = !DILocation(line: 1370, column: 32, scope: !3734)
!3736 = !DILocation(line: 1370, column: 32, scope: !3734, atomGroup: 17, atomRank: 2)
!3737 = !DILocation(line: 1370, column: 21, scope: !3734, atomGroup: 17, atomRank: 1)
!3738 = !DILocation(line: 1371, column: 25, scope: !3739)
!3739 = distinct !DILexicalBlock(scope: !3740, file: !26, line: 1371, column: 25)
!3740 = distinct !DILexicalBlock(scope: !3734, file: !26, line: 1370, column: 38)
!3741 = !DILocation(line: 1371, column: 38, scope: !3739)
!3742 = !DILocation(line: 1371, column: 69, scope: !3739)
!3743 = !DILocation(line: 1371, column: 79, scope: !3739)
!3744 = !DILocation(line: 1371, column: 74, scope: !3739)
!3745 = !DILocation(line: 1371, column: 64, scope: !3739)
!3746 = !DILocation(line: 1371, column: 48, scope: !3739, atomGroup: 18, atomRank: 2)
!3747 = !DILocation(line: 1371, column: 48, scope: !3739, atomGroup: 18, atomRank: 1)
!3748 = !DILocation(line: 1372, column: 67, scope: !3749)
!3749 = distinct !DILexicalBlock(scope: !3739, file: !26, line: 1371, column: 85)
!3750 = !DILocation(line: 0, scope: !2873, inlinedAt: !3751)
!3751 = distinct !DILocation(line: 1372, column: 40, scope: !3749)
!3752 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3751)
!3753 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3751, atomGroup: 2, atomRank: 2)
!3754 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3751, atomGroup: 2, atomRank: 1)
!3755 = !DILocation(line: 1068, column: 13, scope: !2873, inlinedAt: !3751)
!3756 = !DILocation(line: 1068, column: 13, scope: !2873, inlinedAt: !3751, atomGroup: 1, atomRank: 2)
!3757 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3751)
!3758 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3751, atomGroup: 4, atomRank: 2)
!3759 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3751, atomGroup: 4, atomRank: 1)
!3760 = !DILocation(line: 0, scope: !2889, inlinedAt: !3751)
!3761 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3751)
!3762 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3751, atomGroup: 9, atomRank: 2)
!3763 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3751, atomGroup: 9, atomRank: 1)
!3764 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3751)
!3765 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3751, atomGroup: 11, atomRank: 2)
!3766 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3751, atomGroup: 11, atomRank: 1)
!3767 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3751)
!3768 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3751, atomGroup: 13, atomRank: 2)
!3769 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3751, atomGroup: 13, atomRank: 1)
!3770 = !DILocation(line: 0, scope: !2894, inlinedAt: !3751)
!3771 = !DILocation(line: 1090, column: 1, scope: !2873, inlinedAt: !3751, atomGroup: 16, atomRank: 1)
!3772 = !DILocation(line: 1372, column: 77, scope: !3749)
!3773 = !DILocation(line: 1372, column: 88, scope: !3749, atomGroup: 19, atomRank: 2)
!3774 = !DILocation(line: 1372, column: 37, scope: !3749, atomGroup: 19, atomRank: 1)
!3775 = !DILocation(line: 1373, column: 70, scope: !3749)
!3776 = !DILocation(line: 1373, column: 43, scope: !3749)
!3777 = !DILocation(line: 1373, column: 88, scope: !3749)
!3778 = !DILocation(line: 1373, column: 83, scope: !3749)
!3779 = !DILocation(line: 1373, column: 102, scope: !3749)
!3780 = !DILocation(line: 1373, column: 97, scope: !3749, atomGroup: 20, atomRank: 2)
!3781 = !DILocation(line: 1373, column: 40, scope: !3749, atomGroup: 20, atomRank: 1)
!3782 = !DILocation(line: 1374, column: 34, scope: !3749)
!3783 = !DILocation(line: 1374, column: 34, scope: !3749, atomGroup: 21, atomRank: 2)
!3784 = !DILocation(line: 1374, column: 34, scope: !3749, atomGroup: 21, atomRank: 1)
!3785 = !DILocation(line: 1375, column: 21, scope: !3749)
!3786 = !DILocation(line: 1377, column: 26, scope: !3787)
!3787 = distinct !DILexicalBlock(scope: !3657, file: !26, line: 1377, column: 21)
!3788 = !DILocation(line: 1377, column: 32, scope: !3787)
!3789 = !DILocation(line: 1377, column: 32, scope: !3787, atomGroup: 22, atomRank: 2)
!3790 = !DILocation(line: 1377, column: 21, scope: !3787, atomGroup: 22, atomRank: 1)
!3791 = !DILocation(line: 1378, column: 25, scope: !3792)
!3792 = distinct !DILexicalBlock(scope: !3793, file: !26, line: 1378, column: 25)
!3793 = distinct !DILexicalBlock(scope: !3787, file: !26, line: 1377, column: 38)
!3794 = !DILocation(line: 1378, column: 38, scope: !3792)
!3795 = !DILocation(line: 1378, column: 51, scope: !3792)
!3796 = !DILocation(line: 1378, column: 61, scope: !3792)
!3797 = !DILocation(line: 1378, column: 56, scope: !3792)
!3798 = !DILocation(line: 1378, column: 45, scope: !3792, atomGroup: 23, atomRank: 2)
!3799 = !DILocation(line: 1378, column: 45, scope: !3792, atomGroup: 23, atomRank: 1)
!3800 = !DILocation(line: 1379, column: 38, scope: !3801)
!3801 = distinct !DILexicalBlock(scope: !3792, file: !26, line: 1378, column: 67)
!3802 = !DILocation(line: 1379, column: 40, scope: !3801, atomGroup: 24, atomRank: 1)
!3803 = !DILocation(line: 1380, column: 34, scope: !3801, atomGroup: 25, atomRank: 2)
!3804 = !DILocation(line: 1380, column: 34, scope: !3801, atomGroup: 25, atomRank: 1)
!3805 = !DILocation(line: 1381, column: 21, scope: !3801)
!3806 = !DILocation(line: 1383, column: 26, scope: !3807)
!3807 = distinct !DILexicalBlock(scope: !3657, file: !26, line: 1383, column: 21)
!3808 = !DILocation(line: 1383, column: 32, scope: !3807)
!3809 = !DILocation(line: 1383, column: 32, scope: !3807, atomGroup: 26, atomRank: 2)
!3810 = !DILocation(line: 1383, column: 21, scope: !3807, atomGroup: 26, atomRank: 1)
!3811 = !DILocation(line: 1384, column: 28, scope: !3812)
!3812 = distinct !DILexicalBlock(scope: !3813, file: !26, line: 1384, column: 25)
!3813 = distinct !DILexicalBlock(scope: !3807, file: !26, line: 1383, column: 38)
!3814 = !DILocation(line: 1384, column: 36, scope: !3812)
!3815 = !DILocation(line: 1384, column: 49, scope: !3812)
!3816 = !DILocation(line: 1384, column: 33, scope: !3812, atomGroup: 27, atomRank: 2)
!3817 = !DILocation(line: 1384, column: 33, scope: !3812, atomGroup: 27, atomRank: 1)
!3818 = !DILocation(line: 1385, column: 54, scope: !3819)
!3819 = distinct !DILexicalBlock(scope: !3812, file: !26, line: 1384, column: 58)
!3820 = !DILocation(line: 1385, column: 73, scope: !3819)
!3821 = !DILocation(line: 1385, column: 56, scope: !3819)
!3822 = !DILocation(line: 1385, column: 104, scope: !3819)
!3823 = !DILocation(line: 1385, column: 42, scope: !3819, atomGroup: 28, atomRank: 2)
!3824 = !DILocation(line: 1385, column: 38, scope: !3819)
!3825 = !DILocation(line: 1385, column: 40, scope: !3819, atomGroup: 28, atomRank: 1)
!3826 = !DILocation(line: 1386, column: 34, scope: !3819, atomGroup: 29, atomRank: 2)
!3827 = !DILocation(line: 1386, column: 34, scope: !3819, atomGroup: 29, atomRank: 1)
!3828 = !DILocation(line: 1387, column: 21, scope: !3819)
!3829 = !DILocation(line: 1389, column: 29, scope: !3657, atomGroup: 30, atomRank: 2)
!3830 = !DILocation(line: 1390, column: 26, scope: !3657)
!3831 = !DILocation(line: 1390, column: 44, scope: !3657)
!3832 = !DILocation(line: 1390, column: 40, scope: !3657)
!3833 = !DILocation(line: 1390, column: 17, scope: !3657)
!3834 = !DILocation(line: 1391, column: 17, scope: !3657)
!3835 = !DILocation(line: 1392, column: 25, scope: !3657)
!3836 = !DILocation(line: 1392, column: 25, scope: !3657, atomGroup: 31, atomRank: 2)
!3837 = !DILocation(line: 1392, column: 25, scope: !3657, atomGroup: 31, atomRank: 1)
!3838 = !DILocation(line: 1393, column: 35, scope: !3839)
!3839 = distinct !DILexicalBlock(scope: !3657, file: !26, line: 1393, column: 21)
!3840 = !DILocation(line: 1393, column: 29, scope: !3839, atomGroup: 32, atomRank: 2)
!3841 = !DILocation(line: 1393, column: 29, scope: !3839, atomGroup: 32, atomRank: 1)
!3842 = !DILocation(line: 1394, column: 30, scope: !3843)
!3843 = distinct !DILexicalBlock(scope: !3844, file: !26, line: 1394, column: 25)
!3844 = distinct !DILexicalBlock(scope: !3839, file: !26, line: 1393, column: 44)
!3845 = !DILocation(line: 1394, column: 36, scope: !3843)
!3846 = !DILocation(line: 1394, column: 36, scope: !3843, atomGroup: 33, atomRank: 2)
!3847 = !DILocation(line: 1394, column: 25, scope: !3843, atomGroup: 33, atomRank: 1)
!3848 = !DILocation(line: 1395, column: 67, scope: !3849)
!3849 = distinct !DILexicalBlock(scope: !3843, file: !26, line: 1394, column: 45)
!3850 = !DILocation(line: 0, scope: !2873, inlinedAt: !3851)
!3851 = distinct !DILocation(line: 1395, column: 40, scope: !3849)
!3852 = !DILocation(line: 1068, column: 13, scope: !2873, inlinedAt: !3851)
!3853 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3851)
!3854 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3851, atomGroup: 2, atomRank: 2)
!3855 = !DILocation(line: 1070, column: 18, scope: !2882, inlinedAt: !3851, atomGroup: 2, atomRank: 1)
!3856 = !DILocation(line: 1068, column: 13, scope: !2873, inlinedAt: !3851, atomGroup: 1, atomRank: 2)
!3857 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3851)
!3858 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3851, atomGroup: 4, atomRank: 2)
!3859 = !DILocation(line: 1073, column: 18, scope: !2889, inlinedAt: !3851, atomGroup: 4, atomRank: 1)
!3860 = !DILocation(line: 0, scope: !2889, inlinedAt: !3851)
!3861 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3851)
!3862 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3851, atomGroup: 9, atomRank: 2)
!3863 = !DILocation(line: 1082, column: 18, scope: !2894, inlinedAt: !3851, atomGroup: 9, atomRank: 1)
!3864 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3851)
!3865 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3851, atomGroup: 11, atomRank: 2)
!3866 = !DILocation(line: 1084, column: 25, scope: !2898, inlinedAt: !3851, atomGroup: 11, atomRank: 1)
!3867 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3851)
!3868 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3851, atomGroup: 13, atomRank: 2)
!3869 = !DILocation(line: 1086, column: 25, scope: !2902, inlinedAt: !3851, atomGroup: 13, atomRank: 1)
!3870 = !DILocation(line: 0, scope: !2894, inlinedAt: !3851)
!3871 = !DILocation(line: 1090, column: 1, scope: !2873, inlinedAt: !3851, atomGroup: 16, atomRank: 1)
!3872 = !DILocation(line: 1395, column: 82, scope: !3849)
!3873 = !DILocation(line: 1395, column: 77, scope: !3849)
!3874 = !DILocation(line: 1395, column: 88, scope: !3849, atomGroup: 34, atomRank: 2)
!3875 = !DILocation(line: 1395, column: 37, scope: !3849, atomGroup: 34, atomRank: 1)
!3876 = !DILocation(line: 1396, column: 70, scope: !3849)
!3877 = !DILocation(line: 1396, column: 43, scope: !3849)
!3878 = !DILocation(line: 1396, column: 88, scope: !3849)
!3879 = !DILocation(line: 1396, column: 83, scope: !3849)
!3880 = !DILocation(line: 1396, column: 102, scope: !3849)
!3881 = !DILocation(line: 1396, column: 97, scope: !3849, atomGroup: 35, atomRank: 2)
!3882 = !DILocation(line: 1396, column: 40, scope: !3849, atomGroup: 35, atomRank: 1)
!3883 = !DILocation(line: 1397, column: 34, scope: !3849)
!3884 = !DILocation(line: 1397, column: 34, scope: !3849, atomGroup: 36, atomRank: 2)
!3885 = !DILocation(line: 1397, column: 34, scope: !3849, atomGroup: 36, atomRank: 1)
!3886 = !DILocation(line: 1398, column: 21, scope: !3849)
!3887 = !DILocation(line: 1399, column: 30, scope: !3888)
!3888 = distinct !DILexicalBlock(scope: !3844, file: !26, line: 1399, column: 25)
!3889 = !DILocation(line: 1399, column: 36, scope: !3888)
!3890 = !DILocation(line: 1399, column: 36, scope: !3888, atomGroup: 37, atomRank: 2)
!3891 = !DILocation(line: 1399, column: 25, scope: !3888, atomGroup: 37, atomRank: 1)
!3892 = !DILocation(line: 1400, column: 38, scope: !3893)
!3893 = distinct !DILexicalBlock(scope: !3894, file: !26, line: 1400, column: 29)
!3894 = distinct !DILexicalBlock(scope: !3888, file: !26, line: 1399, column: 42)
!3895 = !DILocation(line: 1400, column: 38, scope: !3893, atomGroup: 38, atomRank: 2)
!3896 = !DILocation(line: 1400, column: 38, scope: !3893, atomGroup: 38, atomRank: 1)
!3897 = !DILocation(line: 1402, column: 65, scope: !3898)
!3898 = distinct !DILexicalBlock(scope: !3893, file: !26, line: 1402, column: 36)
!3899 = !DILocation(line: 1402, column: 62, scope: !3898)
!3900 = !DILocation(line: 1402, column: 75, scope: !3898)
!3901 = !DILocation(line: 1402, column: 72, scope: !3898)
!3902 = !DILocation(line: 1402, column: 36, scope: !3898)
!3903 = !DILocation(line: 1402, column: 36, scope: !3898, atomGroup: 40, atomRank: 2)
!3904 = !DILocation(line: 1402, column: 36, scope: !3898, atomGroup: 40, atomRank: 1)
!3905 = !DILocation(line: 1403, column: 38, scope: !3906)
!3906 = distinct !DILexicalBlock(scope: !3898, file: !26, line: 1402, column: 85)
!3907 = !DILocation(line: 1404, column: 25, scope: !3906)
!3908 = !DILocation(line: 0, scope: !3893)
!3909 = !DILocation(line: 1407, column: 28, scope: !3657, atomGroup: 42, atomRank: 2)
!3910 = !DILocation(line: 1408, column: 13, scope: !3657)
!3911 = !DILocation(line: 1408, column: 29, scope: !3912)
!3912 = distinct !DILexicalBlock(scope: !3652, file: !26, line: 1408, column: 24)
!3913 = !DILocation(line: 1408, column: 35, scope: !3912)
!3914 = !DILocation(line: 1408, column: 35, scope: !3912, atomGroup: 43, atomRank: 2)
!3915 = !DILocation(line: 1408, column: 24, scope: !3912, atomGroup: 43, atomRank: 1)
!3916 = !DILocation(line: 1409, column: 60, scope: !3917)
!3917 = distinct !DILexicalBlock(scope: !3918, file: !26, line: 1409, column: 21)
!3918 = distinct !DILexicalBlock(scope: !3912, file: !26, line: 1408, column: 41)
!3919 = !DILocation(line: 1409, column: 57, scope: !3917)
!3920 = !DILocation(line: 1409, column: 21, scope: !3917)
!3921 = !DILocation(line: 1409, column: 21, scope: !3917, atomGroup: 44, atomRank: 2)
!3922 = !DILocation(line: 1409, column: 21, scope: !3917, atomGroup: 44, atomRank: 1)
!3923 = !DILocation(line: 1410, column: 30, scope: !3924)
!3924 = distinct !DILexicalBlock(scope: !3917, file: !26, line: 1409, column: 70)
!3925 = !DILocation(line: 1410, column: 30, scope: !3924, atomGroup: 45, atomRank: 2)
!3926 = !DILocation(line: 1410, column: 30, scope: !3924, atomGroup: 45, atomRank: 1)
!3927 = !DILocation(line: 1411, column: 17, scope: !3924)
!3928 = !DILocation(line: 1413, column: 28, scope: !3929)
!3929 = distinct !DILexicalBlock(scope: !3912, file: !26, line: 1412, column: 20)
!3930 = !DILocation(line: 1413, column: 28, scope: !3929, atomGroup: 46, atomRank: 2)
!3931 = !DILocation(line: 1413, column: 23, scope: !3929, atomGroup: 46, atomRank: 1)
!3932 = !DILocation(line: 1414, column: 27, scope: !3929)
!3933 = !DILocation(line: 1414, column: 41, scope: !3929)
!3934 = !DILocation(line: 1414, column: 41, scope: !3929, atomGroup: 47, atomRank: 2)
!3935 = !DILocation(line: 1414, column: 25, scope: !3929, atomGroup: 47, atomRank: 1)
!3936 = !DILocation(line: 1415, column: 17, scope: !3929)
!3937 = !DILocation(line: 1415, column: 31, scope: !3929)
!3938 = !DILocation(line: 1415, column: 41, scope: !3929, atomGroup: 48, atomRank: 1)
!3939 = !DILocation(line: 1416, column: 33, scope: !3929)
!3940 = !DILocation(line: 1416, column: 33, scope: !3929, atomGroup: 49, atomRank: 2)
!3941 = !DILocation(line: 1416, column: 33, scope: !3929, atomGroup: 49, atomRank: 1)
!3942 = !DILocation(line: 1419, column: 24, scope: !3943, atomGroup: 50, atomRank: 2)
!3943 = distinct !DILexicalBlock(scope: !3646, file: !26, line: 1418, column: 16)
!3944 = !DILocation(line: 1341, column: 18, scope: !3615, atomGroup: 2, atomRank: 1)
!3945 = !DILocation(line: 1341, column: 5, scope: !3615, atomGroup: 3, atomRank: 1)
!3946 = distinct !{!3946, !3947, !3948}
!3947 = !DILocation(line: 1341, column: 5, scope: !3615)
!3948 = !DILocation(line: 1421, column: 5, scope: !3615)
!3949 = !DILocation(line: 1422, column: 1, scope: !3615)
!3950 = !DILocation(line: 1422, column: 1, scope: !3615, atomGroup: 51, atomRank: 1)
!3951 = !DISubprogram(name: "Vec4_Clamp", scope: !26, file: !26, line: 46, type: !3952, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3952 = !DISubroutineType(types: !3953)
!3953 = !{null, !31, !31, !13, !13}
!3954 = distinct !DISubprogram(name: "EftAura_UpdateState", scope: !26, file: !26, line: 1425, type: !2334, scopeLine: 1425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3955, keyInstructions: true)
!3955 = !{!3956, !3957, !3958}
!3956 = !DILocalVariable(name: "aura", arg: 1, scope: !3954, file: !26, line: 1425, type: !1499)
!3957 = !DILocalVariable(name: "objId", arg: 2, scope: !3954, file: !26, line: 1425, type: !29)
!3958 = !DILocalVariable(name: "step", scope: !3959, file: !26, line: 1496, type: !13)
!3959 = distinct !DILexicalBlock(scope: !3960, file: !26, line: 1495, column: 26)
!3960 = distinct !DILexicalBlock(scope: !3954, file: !26, line: 1495, column: 9)
!3961 = !DILocation(line: 0, scope: !3954)
!3962 = !DILocation(line: 1426, column: 18, scope: !3954)
!3963 = !DILocation(line: 1426, column: 31, scope: !3954, atomGroup: 296, atomRank: 1)
!3964 = !DILocation(line: 1426, column: 5, scope: !3954, atomGroup: 297, atomRank: 1)
!3965 = !DILocation(line: 1427, column: 9, scope: !3966)
!3966 = distinct !DILexicalBlock(scope: !3954, file: !26, line: 1426, column: 37)
!3967 = !DILocation(line: 1428, column: 27, scope: !3966)
!3968 = !DILocation(line: 1428, column: 27, scope: !3966, atomGroup: 3, atomRank: 2)
!3969 = !DILocation(line: 1428, column: 27, scope: !3966, atomGroup: 3, atomRank: 1)
!3970 = !DILocation(line: 1426, column: 31, scope: !3954, atomGroup: 1, atomRank: 1)
!3971 = !DILocation(line: 1426, column: 5, scope: !3954, atomGroup: 2, atomRank: 1)
!3972 = distinct !{!3972, !3973, !3974}
!3973 = !DILocation(line: 1426, column: 5, scope: !3954)
!3974 = !DILocation(line: 1429, column: 5, scope: !3954)
!3975 = !DILocation(line: 1430, column: 15, scope: !3976)
!3976 = distinct !DILexicalBlock(scope: !3954, file: !26, line: 1430, column: 9)
!3977 = !DILocation(line: 1430, column: 21, scope: !3976, atomGroup: 4, atomRank: 1)
!3978 = !DILocation(line: 1460, column: 56, scope: !3954)
!3979 = !DILocation(line: 1432, column: 30, scope: !3980)
!3980 = distinct !DILexicalBlock(scope: !3981, file: !26, line: 1431, column: 31)
!3981 = distinct !DILexicalBlock(scope: !3982, file: !26, line: 1431, column: 13)
!3982 = distinct !DILexicalBlock(scope: !3976, file: !26, line: 1430, column: 27)
!3983 = !DILocation(line: 1432, column: 30, scope: !3980, atomGroup: 6, atomRank: 2)
!3984 = !DILocation(line: 1432, column: 30, scope: !3980, atomGroup: 6, atomRank: 1)
!3985 = !DILocation(line: 1433, column: 19, scope: !3980)
!3986 = !DILocation(line: 1433, column: 29, scope: !3980, atomGroup: 7, atomRank: 1)
!3987 = !DILocation(line: 1434, column: 31, scope: !3988, atomGroup: 8, atomRank: 2)
!3988 = distinct !DILexicalBlock(scope: !3980, file: !26, line: 1434, column: 17)
!3989 = !DILocation(line: 1434, column: 31, scope: !3988, atomGroup: 8, atomRank: 1)
!3990 = !DILocation(line: 1435, column: 34, scope: !3991, atomGroup: 9, atomRank: 1)
!3991 = distinct !DILexicalBlock(scope: !3988, file: !26, line: 1434, column: 52)
!3992 = !DILocation(line: 1436, column: 13, scope: !3991)
!3993 = !DILocation(line: 1438, column: 30, scope: !3994, atomGroup: 11, atomRank: 1)
!3994 = distinct !DILexicalBlock(scope: !3995, file: !26, line: 1437, column: 38)
!3995 = distinct !DILexicalBlock(scope: !3981, file: !26, line: 1437, column: 20)
!3996 = !DILocation(line: 1439, column: 19, scope: !3994)
!3997 = !DILocation(line: 1439, column: 29, scope: !3994)
!3998 = !DILocation(line: 1439, column: 29, scope: !3994, atomGroup: 12, atomRank: 2)
!3999 = !DILocation(line: 1439, column: 29, scope: !3994, atomGroup: 12, atomRank: 1)
!4000 = !DILocation(line: 1440, column: 17, scope: !4001)
!4001 = distinct !DILexicalBlock(scope: !3994, file: !26, line: 1440, column: 17)
!4002 = !DILocation(line: 1440, column: 30, scope: !4001)
!4003 = !DILocation(line: 1440, column: 40, scope: !4001, atomGroup: 13, atomRank: 2)
!4004 = !DILocation(line: 1440, column: 40, scope: !4001, atomGroup: 13, atomRank: 1)
!4005 = !DILocation(line: 1441, column: 29, scope: !4006, atomGroup: 14, atomRank: 1)
!4006 = distinct !DILexicalBlock(scope: !4001, file: !26, line: 1440, column: 60)
!4007 = !DILocation(line: 1442, column: 33, scope: !4006, atomGroup: 15, atomRank: 1)
!4008 = !DILocation(line: 1443, column: 23, scope: !4006)
!4009 = !DILocation(line: 1443, column: 29, scope: !4006, atomGroup: 16, atomRank: 1)
!4010 = !DILocation(line: 1444, column: 23, scope: !4006)
!4011 = !DILocation(line: 1444, column: 29, scope: !4006, atomGroup: 17, atomRank: 1)
!4012 = !DILocation(line: 1445, column: 13, scope: !4006)
!4013 = !DILocation(line: 1447, column: 30, scope: !4014)
!4014 = distinct !DILexicalBlock(scope: !3995, file: !26, line: 1446, column: 16)
!4015 = !DILocation(line: 1447, column: 30, scope: !4014, atomGroup: 18, atomRank: 2)
!4016 = !DILocation(line: 1447, column: 30, scope: !4014, atomGroup: 18, atomRank: 1)
!4017 = !DILocation(line: 1448, column: 34, scope: !4018, atomGroup: 19, atomRank: 2)
!4018 = distinct !DILexicalBlock(scope: !4014, file: !26, line: 1448, column: 17)
!4019 = !DILocation(line: 1448, column: 34, scope: !4018, atomGroup: 19, atomRank: 1)
!4020 = !DILocation(line: 1455, column: 23, scope: !4021)
!4021 = distinct !DILexicalBlock(scope: !4014, file: !26, line: 1455, column: 17)
!4022 = !DILocation(line: 1449, column: 34, scope: !4023, atomGroup: 20, atomRank: 1)
!4023 = distinct !DILexicalBlock(scope: !4018, file: !26, line: 1448, column: 45)
!4024 = !DILocation(line: 1450, column: 23, scope: !4023)
!4025 = !DILocation(line: 1450, column: 33, scope: !4023)
!4026 = !DILocation(line: 1450, column: 33, scope: !4023, atomGroup: 21, atomRank: 2)
!4027 = !DILocation(line: 1450, column: 33, scope: !4023, atomGroup: 21, atomRank: 1)
!4028 = !DILocation(line: 1451, column: 37, scope: !4029, atomGroup: 22, atomRank: 2)
!4029 = distinct !DILexicalBlock(scope: !4023, file: !26, line: 1451, column: 21)
!4030 = !DILocation(line: 1451, column: 37, scope: !4029, atomGroup: 22, atomRank: 1)
!4031 = !DILocation(line: 1452, column: 37, scope: !4032, atomGroup: 23, atomRank: 1)
!4032 = distinct !DILexicalBlock(scope: !4029, file: !26, line: 1451, column: 55)
!4033 = !DILocation(line: 1455, column: 50, scope: !4021, atomGroup: 299, atomRank: 1)
!4034 = !DILocation(line: 1455, column: 33, scope: !4021, atomGroup: 24, atomRank: 2)
!4035 = !DILocation(line: 1455, column: 50, scope: !4021, atomGroup: 24, atomRank: 1)
!4036 = !DILocation(line: 1456, column: 29, scope: !4037, atomGroup: 26, atomRank: 1)
!4037 = distinct !DILexicalBlock(scope: !4021, file: !26, line: 1455, column: 81)
!4038 = !DILocation(line: 1457, column: 13, scope: !4037)
!4039 = !DILocation(line: 1460, column: 24, scope: !3954)
!4040 = !DILocation(line: 1460, column: 37, scope: !3954)
!4041 = !DILocation(line: 1460, column: 48, scope: !3954, atomGroup: 27, atomRank: 2)
!4042 = !DILocation(line: 1460, column: 11, scope: !3954)
!4043 = !DILocation(line: 1460, column: 22, scope: !3954, atomGroup: 27, atomRank: 1)
!4044 = !DILocation(line: 1461, column: 15, scope: !4045)
!4045 = distinct !DILexicalBlock(scope: !3954, file: !26, line: 1461, column: 9)
!4046 = !DILocation(line: 1461, column: 21, scope: !4045, atomGroup: 28, atomRank: 2)
!4047 = !DILocation(line: 0, scope: !4045)
!4048 = !DILocation(line: 1461, column: 21, scope: !4045, atomGroup: 28, atomRank: 1)
!4049 = !DILocation(line: 1462, column: 20, scope: !4050, atomGroup: 29, atomRank: 2)
!4050 = distinct !DILexicalBlock(scope: !4051, file: !26, line: 1462, column: 13)
!4051 = distinct !DILexicalBlock(scope: !4045, file: !26, line: 1461, column: 27)
!4052 = !DILocation(line: 1462, column: 20, scope: !4050, atomGroup: 29, atomRank: 1)
!4053 = !DILocation(line: 1463, column: 57, scope: !4054)
!4054 = distinct !DILexicalBlock(scope: !4050, file: !26, line: 1462, column: 35)
!4055 = !DILocation(line: 1463, column: 42, scope: !4054)
!4056 = !DILocation(line: 1463, column: 25, scope: !4054, atomGroup: 30, atomRank: 2)
!4057 = !DILocation(line: 1463, column: 25, scope: !4054, atomGroup: 30, atomRank: 1)
!4058 = !DILocation(line: 1464, column: 29, scope: !4059, atomGroup: 31, atomRank: 2)
!4059 = distinct !DILexicalBlock(scope: !4054, file: !26, line: 1464, column: 17)
!4060 = !DILocation(line: 1464, column: 29, scope: !4059, atomGroup: 31, atomRank: 1)
!4061 = !DILocation(line: 1465, column: 29, scope: !4062, atomGroup: 32, atomRank: 1)
!4062 = distinct !DILexicalBlock(scope: !4059, file: !26, line: 1464, column: 40)
!4063 = !DILocation(line: 1466, column: 23, scope: !4062)
!4064 = !DILocation(line: 1466, column: 29, scope: !4062, atomGroup: 33, atomRank: 1)
!4065 = !DILocation(line: 1467, column: 29, scope: !4062, atomGroup: 34, atomRank: 1)
!4066 = !DILocation(line: 1468, column: 13, scope: !4062)
!4067 = !DILocation(line: 1470, column: 28, scope: !4068, atomGroup: 35, atomRank: 2)
!4068 = distinct !DILexicalBlock(scope: !4045, file: !26, line: 1470, column: 16)
!4069 = !DILocation(line: 1470, column: 28, scope: !4068, atomGroup: 35, atomRank: 1)
!4070 = !DILocation(line: 1471, column: 53, scope: !4071)
!4071 = distinct !DILexicalBlock(scope: !4068, file: !26, line: 1470, column: 45)
!4072 = !DILocation(line: 1471, column: 38, scope: !4071)
!4073 = !DILocation(line: 1471, column: 15, scope: !4071)
!4074 = !DILocation(line: 1471, column: 21, scope: !4071)
!4075 = !DILocation(line: 1471, column: 21, scope: !4071, atomGroup: 36, atomRank: 2)
!4076 = !DILocation(line: 1471, column: 21, scope: !4071, atomGroup: 36, atomRank: 1)
!4077 = !DILocation(line: 1472, column: 21, scope: !4071, atomGroup: 37, atomRank: 2)
!4078 = !DILocation(line: 1472, column: 21, scope: !4071, atomGroup: 37, atomRank: 1)
!4079 = !DILocation(line: 1473, column: 27, scope: !4080, atomGroup: 38, atomRank: 2)
!4080 = distinct !DILexicalBlock(scope: !4071, file: !26, line: 1473, column: 13)
!4081 = !DILocation(line: 1473, column: 27, scope: !4080, atomGroup: 38, atomRank: 1)
!4082 = !DILocation(line: 1474, column: 25, scope: !4083, atomGroup: 39, atomRank: 1)
!4083 = distinct !DILexicalBlock(scope: !4080, file: !26, line: 1473, column: 43)
!4084 = !DILocation(line: 1475, column: 25, scope: !4083, atomGroup: 40, atomRank: 1)
!4085 = !DILocation(line: 1476, column: 9, scope: !4083)
!4086 = !DILocation(line: 1478, column: 15, scope: !4087)
!4087 = distinct !DILexicalBlock(scope: !3954, file: !26, line: 1478, column: 9)
!4088 = !DILocation(line: 1478, column: 21, scope: !4087, atomGroup: 41, atomRank: 2)
!4089 = !DILocation(line: 0, scope: !4087)
!4090 = !DILocation(line: 1478, column: 21, scope: !4087, atomGroup: 41, atomRank: 1)
!4091 = !DILocation(line: 1479, column: 20, scope: !4092, atomGroup: 42, atomRank: 2)
!4092 = distinct !DILexicalBlock(scope: !4093, file: !26, line: 1479, column: 13)
!4093 = distinct !DILexicalBlock(scope: !4087, file: !26, line: 1478, column: 27)
!4094 = !DILocation(line: 1479, column: 20, scope: !4092, atomGroup: 42, atomRank: 1)
!4095 = !DILocation(line: 1480, column: 57, scope: !4096)
!4096 = distinct !DILexicalBlock(scope: !4092, file: !26, line: 1479, column: 35)
!4097 = !DILocation(line: 1480, column: 42, scope: !4096)
!4098 = !DILocation(line: 1480, column: 25, scope: !4096, atomGroup: 43, atomRank: 2)
!4099 = !DILocation(line: 1480, column: 25, scope: !4096, atomGroup: 43, atomRank: 1)
!4100 = !DILocation(line: 1481, column: 29, scope: !4101, atomGroup: 44, atomRank: 2)
!4101 = distinct !DILexicalBlock(scope: !4096, file: !26, line: 1481, column: 17)
!4102 = !DILocation(line: 1481, column: 29, scope: !4101, atomGroup: 44, atomRank: 1)
!4103 = !DILocation(line: 1482, column: 29, scope: !4104, atomGroup: 45, atomRank: 1)
!4104 = distinct !DILexicalBlock(scope: !4101, file: !26, line: 1481, column: 40)
!4105 = !DILocation(line: 1483, column: 23, scope: !4104)
!4106 = !DILocation(line: 1483, column: 29, scope: !4104, atomGroup: 46, atomRank: 1)
!4107 = !DILocation(line: 1484, column: 29, scope: !4104, atomGroup: 47, atomRank: 1)
!4108 = !DILocation(line: 1485, column: 13, scope: !4104)
!4109 = !DILocation(line: 1487, column: 28, scope: !4110, atomGroup: 48, atomRank: 2)
!4110 = distinct !DILexicalBlock(scope: !4087, file: !26, line: 1487, column: 16)
!4111 = !DILocation(line: 1487, column: 28, scope: !4110, atomGroup: 48, atomRank: 1)
!4112 = !DILocation(line: 1488, column: 53, scope: !4113)
!4113 = distinct !DILexicalBlock(scope: !4110, file: !26, line: 1487, column: 45)
!4114 = !DILocation(line: 1488, column: 38, scope: !4113)
!4115 = !DILocation(line: 1488, column: 15, scope: !4113)
!4116 = !DILocation(line: 1488, column: 21, scope: !4113)
!4117 = !DILocation(line: 1488, column: 21, scope: !4113, atomGroup: 49, atomRank: 2)
!4118 = !DILocation(line: 1488, column: 21, scope: !4113, atomGroup: 49, atomRank: 1)
!4119 = !DILocation(line: 1489, column: 21, scope: !4113, atomGroup: 50, atomRank: 2)
!4120 = !DILocation(line: 1489, column: 21, scope: !4113, atomGroup: 50, atomRank: 1)
!4121 = !DILocation(line: 1490, column: 27, scope: !4122, atomGroup: 51, atomRank: 2)
!4122 = distinct !DILexicalBlock(scope: !4113, file: !26, line: 1490, column: 13)
!4123 = !DILocation(line: 1490, column: 27, scope: !4122, atomGroup: 51, atomRank: 1)
!4124 = !DILocation(line: 1491, column: 25, scope: !4125, atomGroup: 52, atomRank: 1)
!4125 = distinct !DILexicalBlock(scope: !4122, file: !26, line: 1490, column: 43)
!4126 = !DILocation(line: 1492, column: 25, scope: !4125, atomGroup: 53, atomRank: 1)
!4127 = !DILocation(line: 1493, column: 9, scope: !4125)
!4128 = !DILocation(line: 1495, column: 15, scope: !3960)
!4129 = !DILocation(line: 1495, column: 20, scope: !3960, atomGroup: 54, atomRank: 1)
!4130 = !DILocation(line: 1499, column: 49, scope: !4131)
!4131 = distinct !DILexicalBlock(scope: !4132, file: !26, line: 1498, column: 30)
!4132 = distinct !DILexicalBlock(scope: !3959, file: !26, line: 1498, column: 13)
!4133 = !DILocation(line: 1499, column: 34, scope: !4131, atomGroup: 56, atomRank: 2)
!4134 = !DILocation(line: 0, scope: !3959)
!4135 = !DILocation(line: 1500, column: 19, scope: !4131)
!4136 = !DILocation(line: 1500, column: 25, scope: !4131)
!4137 = !DILocation(line: 1500, column: 25, scope: !4131, atomGroup: 57, atomRank: 2)
!4138 = !DILocation(line: 1500, column: 25, scope: !4131, atomGroup: 57, atomRank: 1)
!4139 = !DILocation(line: 1501, column: 31, scope: !4140, atomGroup: 58, atomRank: 2)
!4140 = distinct !DILexicalBlock(scope: !4131, file: !26, line: 1501, column: 17)
!4141 = !DILocation(line: 1501, column: 31, scope: !4140, atomGroup: 58, atomRank: 1)
!4142 = !DILocation(line: 1502, column: 29, scope: !4143, atomGroup: 59, atomRank: 1)
!4143 = distinct !DILexicalBlock(scope: !4140, file: !26, line: 1501, column: 47)
!4144 = !DILocation(line: 1504, column: 13, scope: !4143)
!4145 = !DILocation(line: 1506, column: 49, scope: !4146)
!4146 = distinct !DILexicalBlock(scope: !4132, file: !26, line: 1505, column: 16)
!4147 = !DILocation(line: 1506, column: 34, scope: !4146, atomGroup: 61, atomRank: 2)
!4148 = !DILocation(line: 1507, column: 19, scope: !4146)
!4149 = !DILocation(line: 1507, column: 25, scope: !4146)
!4150 = !DILocation(line: 1507, column: 25, scope: !4146, atomGroup: 62, atomRank: 2)
!4151 = !DILocation(line: 1507, column: 25, scope: !4146, atomGroup: 62, atomRank: 1)
!4152 = !DILocation(line: 1508, column: 29, scope: !4153, atomGroup: 63, atomRank: 2)
!4153 = distinct !DILexicalBlock(scope: !4146, file: !26, line: 1508, column: 17)
!4154 = !DILocation(line: 1508, column: 29, scope: !4153, atomGroup: 63, atomRank: 1)
!4155 = !DILocation(line: 1509, column: 32, scope: !4156, atomGroup: 64, atomRank: 2)
!4156 = distinct !DILexicalBlock(scope: !4157, file: !26, line: 1509, column: 21)
!4157 = distinct !DILexicalBlock(scope: !4153, file: !26, line: 1508, column: 40)
!4158 = !DILocation(line: 1509, column: 32, scope: !4156, atomGroup: 64, atomRank: 1)
!4159 = !DILocation(line: 1510, column: 33, scope: !4160)
!4160 = distinct !DILexicalBlock(scope: !4156, file: !26, line: 1509, column: 38)
!4161 = !DILocation(line: 1510, column: 33, scope: !4160, atomGroup: 65, atomRank: 2)
!4162 = !DILocation(line: 1510, column: 33, scope: !4160, atomGroup: 65, atomRank: 1)
!4163 = !DILocation(line: 1511, column: 17, scope: !4160)
!4164 = !DILocation(line: 1512, column: 29, scope: !4157, atomGroup: 66, atomRank: 1)
!4165 = !DILocation(line: 1514, column: 13, scope: !4157)
!4166 = !DILocation(line: 0, scope: !4132)
!4167 = !DILocation(line: 1517, column: 5, scope: !3954)
!4168 = !DILocation(line: 1518, column: 1, scope: !3954, atomGroup: 68, atomRank: 1)
!4169 = distinct !DISubprogram(name: "EftAura_BuildFlameMtx", scope: !26, file: !26, line: 1521, type: !4170, scopeLine: 1521, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !4172, keyInstructions: true)
!4170 = !DISubroutineType(types: !4171)
!4171 = !{null, !755, !31, !31}
!4172 = !{!4173, !4174, !4175, !4176, !4177, !4178, !4179, !4180, !4181, !4182, !4183, !4184}
!4173 = !DILocalVariable(name: "out", arg: 1, scope: !4169, file: !26, line: 1521, type: !755)
!4174 = !DILocalVariable(name: "dir", arg: 2, scope: !4169, file: !26, line: 1521, type: !31)
!4175 = !DILocalVariable(name: "pos", arg: 3, scope: !4169, file: !26, line: 1521, type: !31)
!4176 = !DILocalVariable(name: "v", scope: !4169, file: !26, line: 1522, type: !4)
!4177 = !DILocalVariable(name: "x", scope: !4169, file: !26, line: 1523, type: !4)
!4178 = !DILocalVariable(name: "y", scope: !4169, file: !26, line: 1524, type: !4)
!4179 = !DILocalVariable(name: "z", scope: !4169, file: !26, line: 1525, type: !4)
!4180 = !DILocalVariable(name: "view", scope: !4169, file: !26, line: 1526, type: !4)
!4181 = !DILocalVariable(name: "one", scope: !4169, file: !26, line: 1527, type: !13)
!4182 = !DILocalVariable(name: "zero", scope: !4169, file: !26, line: 1528, type: !13)
!4183 = !DILocalVariable(name: "d", scope: !4169, file: !26, line: 1529, type: !13)
!4184 = !DILocalVariable(name: "lean", scope: !4169, file: !26, line: 1530, type: !13)
!4185 = distinct !DIAssignID()
!4186 = !DILocation(line: 0, scope: !4169)
!4187 = distinct !DIAssignID()
!4188 = distinct !DIAssignID()
!4189 = distinct !DIAssignID()
!4190 = distinct !DIAssignID()
!4191 = !DILocation(line: 1522, column: 5, scope: !4169)
!4192 = !DILocation(line: 1523, column: 5, scope: !4169)
!4193 = !DILocation(line: 1524, column: 5, scope: !4169)
!4194 = !DILocation(line: 1525, column: 5, scope: !4169)
!4195 = !DILocation(line: 1526, column: 5, scope: !4169)
!4196 = !DILocation(line: 1532, column: 14, scope: !4169)
!4197 = !DILocation(line: 1532, column: 14, scope: !4169, atomGroup: 3, atomRank: 2)
!4198 = !DILocation(line: 1532, column: 12, scope: !4169, atomGroup: 3, atomRank: 1)
!4199 = distinct !DIAssignID()
!4200 = !DILocation(line: 1533, column: 14, scope: !4169)
!4201 = !DILocation(line: 1533, column: 14, scope: !4169, atomGroup: 4, atomRank: 2)
!4202 = !DILocation(line: 1533, column: 10, scope: !4169)
!4203 = !DILocation(line: 1533, column: 12, scope: !4169, atomGroup: 4, atomRank: 1)
!4204 = distinct !DIAssignID()
!4205 = !DILocation(line: 1534, column: 14, scope: !4169)
!4206 = !DILocation(line: 1534, column: 14, scope: !4169, atomGroup: 5, atomRank: 2)
!4207 = !DILocation(line: 1534, column: 10, scope: !4169)
!4208 = !DILocation(line: 1534, column: 12, scope: !4169, atomGroup: 5, atomRank: 1)
!4209 = distinct !DIAssignID()
!4210 = !DILocation(line: 1535, column: 10, scope: !4169)
!4211 = !DILocation(line: 1535, column: 12, scope: !4169, atomGroup: 6, atomRank: 1)
!4212 = distinct !DIAssignID()
!4213 = !DILocation(line: 1536, column: 9, scope: !4169, atomGroup: 7, atomRank: 2)
!4214 = !DILocation(line: 1537, column: 11, scope: !4215, atomGroup: 8, atomRank: 2)
!4215 = distinct !DILexicalBlock(scope: !4169, file: !26, line: 1537, column: 9)
!4216 = !DILocation(line: 1537, column: 11, scope: !4215, atomGroup: 8, atomRank: 1)
!4217 = !DILocation(line: 1538, column: 16, scope: !4218)
!4218 = distinct !DILexicalBlock(scope: !4215, file: !26, line: 1537, column: 19)
!4219 = !DILocation(line: 1538, column: 21, scope: !4218)
!4220 = !DILocation(line: 1538, column: 34, scope: !4218)
!4221 = !DILocation(line: 1538, column: 19, scope: !4218, atomGroup: 9, atomRank: 2)
!4222 = !DILocation(line: 1539, column: 9, scope: !4218)
!4223 = distinct !DIAssignID()
!4224 = !DILocation(line: 1541, column: 5, scope: !4218)
!4225 = !DILocation(line: 1542, column: 20, scope: !4226)
!4226 = distinct !DILexicalBlock(scope: !4215, file: !26, line: 1541, column: 12)
!4227 = !DILocation(line: 1542, column: 33, scope: !4226)
!4228 = !DILocation(line: 1542, column: 18, scope: !4226, atomGroup: 11, atomRank: 2)
!4229 = !DILocation(line: 1543, column: 9, scope: !4226)
!4230 = !DILocation(line: 0, scope: !4215)
!4231 = !DILocation(line: 1546, column: 5, scope: !4169)
!4232 = !DILocation(line: 1547, column: 5, scope: !4169)
!4233 = !DILocation(line: 1548, column: 5, scope: !4169)
!4234 = !DILocation(line: 1549, column: 16, scope: !4169)
!4235 = !DILocation(line: 1549, column: 22, scope: !4169)
!4236 = !DILocation(line: 1549, column: 18, scope: !4169, atomGroup: 13, atomRank: 2)
!4237 = !DILocation(line: 1549, column: 9, scope: !4169, atomGroup: 13, atomRank: 1)
!4238 = distinct !DIAssignID()
!4239 = !DILocation(line: 1550, column: 16, scope: !4169)
!4240 = !DILocation(line: 1550, column: 22, scope: !4169)
!4241 = !DILocation(line: 1550, column: 18, scope: !4169, atomGroup: 14, atomRank: 2)
!4242 = !DILocation(line: 1550, column: 7, scope: !4169)
!4243 = !DILocation(line: 1550, column: 9, scope: !4169, atomGroup: 14, atomRank: 1)
!4244 = distinct !DIAssignID()
!4245 = !DILocation(line: 1551, column: 16, scope: !4169)
!4246 = !DILocation(line: 1551, column: 22, scope: !4169)
!4247 = !DILocation(line: 1551, column: 18, scope: !4169, atomGroup: 15, atomRank: 2)
!4248 = !DILocation(line: 1551, column: 7, scope: !4169)
!4249 = !DILocation(line: 1551, column: 9, scope: !4169, atomGroup: 15, atomRank: 1)
!4250 = distinct !DIAssignID()
!4251 = !DILocation(line: 1552, column: 7, scope: !4169)
!4252 = !DILocation(line: 1552, column: 9, scope: !4169, atomGroup: 16, atomRank: 1)
!4253 = distinct !DIAssignID()
!4254 = !DILocation(line: 1553, column: 5, scope: !4169)
!4255 = !DILocation(line: 1554, column: 5, scope: !4169)
!4256 = !DILocation(line: 1555, column: 5, scope: !4169)
!4257 = !DILocation(line: 1556, column: 5, scope: !4169)
!4258 = !DILocation(line: 1557, column: 5, scope: !4169)
!4259 = !DILocation(line: 1558, column: 5, scope: !4169)
!4260 = !DILocation(line: 1559, column: 22, scope: !4169, atomGroup: 17, atomRank: 2)
!4261 = !DILocation(line: 1559, column: 18, scope: !4169, atomGroup: 17, atomRank: 1)
!4262 = !DILocation(line: 1560, column: 22, scope: !4169, atomGroup: 18, atomRank: 2)
!4263 = !DILocation(line: 1560, column: 5, scope: !4169)
!4264 = !DILocation(line: 1560, column: 18, scope: !4169, atomGroup: 18, atomRank: 1)
!4265 = !DILocation(line: 1561, column: 22, scope: !4169, atomGroup: 19, atomRank: 2)
!4266 = !DILocation(line: 1561, column: 5, scope: !4169)
!4267 = !DILocation(line: 1561, column: 18, scope: !4169, atomGroup: 19, atomRank: 1)
!4268 = !DILocation(line: 1562, column: 22, scope: !4169)
!4269 = !DILocation(line: 1562, column: 22, scope: !4169, atomGroup: 20, atomRank: 2)
!4270 = !DILocation(line: 1562, column: 5, scope: !4169)
!4271 = !DILocation(line: 1562, column: 18, scope: !4169, atomGroup: 20, atomRank: 1)
!4272 = !DILocation(line: 1563, column: 22, scope: !4169)
!4273 = !DILocation(line: 1563, column: 22, scope: !4169, atomGroup: 21, atomRank: 2)
!4274 = !DILocation(line: 1563, column: 5, scope: !4169)
!4275 = !DILocation(line: 1563, column: 18, scope: !4169, atomGroup: 21, atomRank: 1)
!4276 = !DILocation(line: 1564, column: 22, scope: !4169, atomGroup: 22, atomRank: 2)
!4277 = !DILocation(line: 1564, column: 5, scope: !4169)
!4278 = !DILocation(line: 1564, column: 18, scope: !4169, atomGroup: 22, atomRank: 1)
!4279 = !DILocation(line: 1565, column: 22, scope: !4169)
!4280 = !DILocation(line: 1565, column: 22, scope: !4169, atomGroup: 23, atomRank: 2)
!4281 = !DILocation(line: 1565, column: 5, scope: !4169)
!4282 = !DILocation(line: 1565, column: 18, scope: !4169, atomGroup: 23, atomRank: 1)
!4283 = !DILocation(line: 1566, column: 22, scope: !4169)
!4284 = !DILocation(line: 1566, column: 22, scope: !4169, atomGroup: 24, atomRank: 2)
!4285 = !DILocation(line: 1566, column: 5, scope: !4169)
!4286 = !DILocation(line: 1566, column: 18, scope: !4169, atomGroup: 24, atomRank: 1)
!4287 = !DILocation(line: 1567, column: 22, scope: !4169, atomGroup: 25, atomRank: 2)
!4288 = !DILocation(line: 1567, column: 5, scope: !4169)
!4289 = !DILocation(line: 1567, column: 18, scope: !4169, atomGroup: 25, atomRank: 1)
!4290 = !DILocation(line: 1568, column: 25, scope: !4169, atomGroup: 26, atomRank: 2)
!4291 = !DILocation(line: 1568, column: 5, scope: !4169)
!4292 = !DILocation(line: 1568, column: 18, scope: !4169, atomGroup: 26, atomRank: 1)
!4293 = !DILocation(line: 1569, column: 25, scope: !4169)
!4294 = !DILocation(line: 1569, column: 25, scope: !4169, atomGroup: 27, atomRank: 2)
!4295 = !DILocation(line: 1569, column: 5, scope: !4169)
!4296 = !DILocation(line: 1569, column: 18, scope: !4169, atomGroup: 27, atomRank: 1)
!4297 = !DILocation(line: 1570, column: 25, scope: !4169)
!4298 = !DILocation(line: 1570, column: 25, scope: !4169, atomGroup: 28, atomRank: 2)
!4299 = !DILocation(line: 1570, column: 5, scope: !4169)
!4300 = !DILocation(line: 1570, column: 18, scope: !4169, atomGroup: 28, atomRank: 1)
!4301 = !DILocation(line: 1571, column: 1, scope: !4169)
!4302 = !DILocation(line: 1571, column: 1, scope: !4169, atomGroup: 29, atomRank: 1)
!4303 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !26, file: !26, line: 47, type: !753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
