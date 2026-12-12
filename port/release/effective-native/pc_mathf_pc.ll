; ModuleID = '/src/port/src/mathf_pc.c'
source_filename = "/src/port/src/mathf_pc.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gPortVu0R = dso_local local_unnamed_addr global i32 1065353216, align 4, !dbg !0
@gMathfSinCoef = external local_unnamed_addr global [4 x float], align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_WrapAngle(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !18 {
  %3 = alloca i32, align 4, !DIAssignID !28
    #dbg_assign(i1 poison, !29, !DIExpression(), !28, ptr %3, !DIExpression(), !35)
  %4 = alloca float, align 4, !DIAssignID !37
  %5 = alloca float, align 4, !DIAssignID !38
    #dbg_assign(i1 poison, !39, !DIExpression(), !38, ptr %5, !DIExpression(), !45)
  %6 = alloca i32, align 4, !DIAssignID !47
  %7 = alloca float, align 4, !DIAssignID !48
    #dbg_assign(i1 poison, !39, !DIExpression(), !48, ptr %7, !DIExpression(), !49)
  %8 = alloca i32, align 4, !DIAssignID !51
    #dbg_value(float %0, !23, !DIExpression(), !52)
    #dbg_value(float %1, !24, !DIExpression(), !52)
  call void @llvm.lifetime.start.p0(ptr nonnull %7)
    #dbg_assign(i1 poison, !44, !DIExpression(), !51, ptr %8, !DIExpression(), !49)
  store float %0, ptr %7, align 4, !DIAssignID !53
    #dbg_assign(float %0, !39, !DIExpression(), !53, ptr %7, !DIExpression(), !49)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #3, !dbg !54
  %9 = call ptr @memcpy(ptr noundef nonnull %8, ptr noundef nonnull %7, i64 noundef 4) #4, !dbg !55
  %10 = load i32, ptr %8, align 4, !dbg !56
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #3, !dbg !57
  call void @llvm.lifetime.end.p0(ptr nonnull %7), !dbg !58
    #dbg_value(i32 %10, !25, !DIExpression(), !52)
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
    #dbg_assign(i1 poison, !44, !DIExpression(), !47, ptr %6, !DIExpression(), !45)
  store float %1, ptr %5, align 4, !DIAssignID !59
    #dbg_assign(float %1, !39, !DIExpression(), !59, ptr %5, !DIExpression(), !45)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #3, !dbg !60
  %11 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef nonnull %5, i64 noundef 4) #4, !dbg !61
  %12 = load i32, ptr %6, align 4, !dbg !62
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #3, !dbg !63
  call void @llvm.lifetime.end.p0(ptr nonnull %5), !dbg !64
    #dbg_value(i32 %12, !26, !DIExpression(), !52)
  %13 = call i32 @RefVu0_AddBits(i32 noundef %12, i32 noundef %12) #4, !dbg !65
    #dbg_value(i32 %13, !27, !DIExpression(), !52)
  %14 = lshr i32 %10, 23, !dbg !66
  %15 = and i32 %14, 255, !dbg !68
  %16 = lshr i32 %13, 23, !dbg !69
  %17 = and i32 %16, 255, !dbg !70
  %18 = add nuw nsw i32 %17, 24, !dbg !71
  %19 = icmp samesign ult i32 %15, %18, !dbg !72
  br i1 %19, label %20, label %41, !dbg !73

20:                                               ; preds = %2
    #dbg_value(i32 %10, !25, !DIExpression(), !52)
  %21 = call i32 @RefVu0_LtBits(i32 noundef %10, i32 noundef %13) #4, !dbg !74
  %22 = icmp eq i32 %21, 0, !dbg !75
  br i1 %22, label %23, label %27, !dbg !76

23:                                               ; preds = %27, %20
  %24 = phi i32 [ %10, %20 ], [ %29, %27 ], !dbg !52
    #dbg_value(i32 %24, !25, !DIExpression(), !52)
  %25 = call i32 @RefVu0_LtBits(i32 noundef %12, i32 noundef %24) #4, !dbg !77
  %26 = icmp eq i32 %25, 0, !dbg !78
  br i1 %26, label %37, label %32, !dbg !79

27:                                               ; preds = %20, %27
  %28 = phi i32 [ %29, %27 ], [ %10, %20 ]
    #dbg_value(i32 %28, !25, !DIExpression(), !52)
  %29 = call i32 @RefVu0_AddBits(i32 noundef %28, i32 noundef %13) #4, !dbg !80
    #dbg_value(i32 %29, !25, !DIExpression(), !52)
  %30 = call i32 @RefVu0_LtBits(i32 noundef %29, i32 noundef %13) #4, !dbg !74
  %31 = icmp eq i32 %30, 0, !dbg !82
  br i1 %31, label %23, label %27, !dbg !83, !llvm.loop !84

32:                                               ; preds = %23, %32
  %33 = phi i32 [ %34, %32 ], [ %24, %23 ]
    #dbg_value(i32 %33, !25, !DIExpression(), !52)
  %34 = call i32 @RefVu0_SubBits(i32 noundef %33, i32 noundef %13) #4, !dbg !87
    #dbg_value(i32 %34, !25, !DIExpression(), !52)
  %35 = call i32 @RefVu0_LtBits(i32 noundef %12, i32 noundef %34) #4, !dbg !77
  %36 = icmp eq i32 %35, 0, !dbg !89
  br i1 %36, label %37, label %32, !dbg !90, !llvm.loop !91

37:                                               ; preds = %32, %23
  %38 = phi i32 [ %24, %23 ], [ %34, %32 ], !dbg !52
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
    #dbg_assign(i1 poison, !34, !DIExpression(), !37, ptr %4, !DIExpression(), !35)
  store i32 %38, ptr %3, align 4, !DIAssignID !94
    #dbg_assign(i32 %38, !29, !DIExpression(), !94, ptr %3, !DIExpression(), !35)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #3, !dbg !95
  %39 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %3, i64 noundef 4) #4, !dbg !96
  %40 = load float, ptr %4, align 4, !dbg !97
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #3, !dbg !98
  call void @llvm.lifetime.end.p0(ptr nonnull %3), !dbg !99
  br label %41, !dbg !100

41:                                               ; preds = %2, %37
  %42 = phi float [ %40, %37 ], [ 0.000000e+00, %2 ], !dbg !52
  ret float %42, !dbg !101
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !102 dso_local i32 @RefVu0_AddBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !106 dso_local i32 @RefVu0_LtBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !110 dso_local i32 @RefVu0_SubBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_SinFast(float noundef %0) local_unnamed_addr #0 !dbg !111 {
  %2 = alloca i32, align 4, !DIAssignID !124
    #dbg_assign(i1 poison, !29, !DIExpression(), !124, ptr %2, !DIExpression(), !125)
  %3 = alloca float, align 4, !DIAssignID !127
  %4 = alloca float, align 4, !DIAssignID !128
    #dbg_assign(i1 poison, !39, !DIExpression(), !128, ptr %4, !DIExpression(), !129)
  %5 = alloca i32, align 4, !DIAssignID !134
  %6 = alloca float, align 4, !DIAssignID !135
    #dbg_assign(i1 poison, !39, !DIExpression(), !135, ptr %6, !DIExpression(), !136)
  %7 = alloca i32, align 4, !DIAssignID !138
    #dbg_value(float %0, !115, !DIExpression(), !139)
  %8 = tail call float @Mathf_WrapAngle(float noundef %0, float noundef 0x400921FB40000000) #5, !dbg !140
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
    #dbg_assign(i1 poison, !44, !DIExpression(), !138, ptr %7, !DIExpression(), !136)
  store float %8, ptr %6, align 4, !DIAssignID !141
    #dbg_assign(float %8, !39, !DIExpression(), !141, ptr %6, !DIExpression(), !136)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #3, !dbg !142
  %9 = call ptr @memcpy(ptr noundef nonnull %7, ptr noundef nonnull %6, i64 noundef 4) #4, !dbg !143
  %10 = load i32, ptr %7, align 4, !dbg !144
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #3, !dbg !145
  call void @llvm.lifetime.end.p0(ptr nonnull %6), !dbg !146
    #dbg_value(i32 %10, !116, !DIExpression(), !139)
  %11 = call i32 @RefVu0_MulBits(i32 noundef %10, i32 noundef %10) #4, !dbg !147
    #dbg_value(i32 %11, !117, !DIExpression(), !139)
    #dbg_value(i32 %10, !118, !DIExpression(), !139)
    #dbg_value(i32 0, !123, !DIExpression(), !139)
    #dbg_value(i64 0, !123, !DIExpression(), !139)
  %12 = load float, ptr @gMathfSinCoef, align 16, !dbg !148
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
    #dbg_assign(i1 poison, !44, !DIExpression(), !134, ptr %5, !DIExpression(), !129)
  store float %12, ptr %4, align 4, !DIAssignID !149
    #dbg_assign(float %12, !39, !DIExpression(), !149, ptr %4, !DIExpression(), !129)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !150
  %13 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %4, i64 noundef 4) #4, !dbg !151
  %14 = load i32, ptr %5, align 4, !dbg !152
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !153
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !dbg !154
  %15 = call i32 @RefVu0_MulBits(i32 noundef %14, i32 noundef %10) #4, !dbg !155
    #dbg_value(i32 %15, !119, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !139)
  %16 = call i32 @RefVu0_MulBits(i32 noundef %15, i32 noundef %11) #4, !dbg !156
    #dbg_value(i32 %16, !119, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !139)
    #dbg_value(i64 1, !123, !DIExpression(), !139)
  %17 = load float, ptr getelementptr inbounds nuw (i8, ptr @gMathfSinCoef, i64 4), align 4, !dbg !148
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
    #dbg_assign(i1 poison, !44, !DIExpression(), !134, ptr %5, !DIExpression(), !129)
  store float %17, ptr %4, align 4, !DIAssignID !149
    #dbg_assign(float %17, !39, !DIExpression(), !149, ptr %4, !DIExpression(), !129)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !150
  %18 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %4, i64 noundef 4) #4, !dbg !151
  %19 = load i32, ptr %5, align 4, !dbg !157
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !153
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !dbg !158
  %20 = call i32 @RefVu0_MulBits(i32 noundef %19, i32 noundef %10) #4, !dbg !159
    #dbg_value(i32 %20, !119, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !139)
  %21 = call i32 @RefVu0_MulBits(i32 noundef %20, i32 noundef %11) #4, !dbg !160
    #dbg_value(i32 %21, !119, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !139)
    #dbg_value(i64 2, !123, !DIExpression(), !139)
  %22 = load float, ptr getelementptr inbounds nuw (i8, ptr @gMathfSinCoef, i64 8), align 8, !dbg !148
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
    #dbg_assign(i1 poison, !44, !DIExpression(), !134, ptr %5, !DIExpression(), !129)
  store float %22, ptr %4, align 4, !DIAssignID !149
    #dbg_assign(float %22, !39, !DIExpression(), !149, ptr %4, !DIExpression(), !129)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !150
  %23 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %4, i64 noundef 4) #4, !dbg !151
  %24 = load i32, ptr %5, align 4, !dbg !161
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !153
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !dbg !162
  %25 = call i32 @RefVu0_MulBits(i32 noundef %24, i32 noundef %10) #4, !dbg !163
    #dbg_value(i32 %25, !119, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !139)
  %26 = call i32 @RefVu0_MulBits(i32 noundef %25, i32 noundef %11) #4, !dbg !164
    #dbg_value(i32 %26, !119, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !139)
    #dbg_value(i64 3, !123, !DIExpression(), !139)
  %27 = load float, ptr getelementptr inbounds nuw (i8, ptr @gMathfSinCoef, i64 12), align 4, !dbg !148
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
    #dbg_assign(i1 poison, !44, !DIExpression(), !134, ptr %5, !DIExpression(), !129)
  store float %27, ptr %4, align 4, !DIAssignID !149
    #dbg_assign(float %27, !39, !DIExpression(), !149, ptr %4, !DIExpression(), !129)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !150
  %28 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %4, i64 noundef 4) #4, !dbg !151
  %29 = load i32, ptr %5, align 4, !dbg !165
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !153
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !dbg !166
  %30 = call i32 @RefVu0_MulBits(i32 noundef %29, i32 noundef %10) #4, !dbg !167
    #dbg_value(i32 %30, !119, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !139)
  %31 = call i32 @RefVu0_MulBits(i32 noundef %30, i32 noundef %11) #4, !dbg !168
    #dbg_value(i32 %31, !119, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !139)
    #dbg_value(i64 4, !123, !DIExpression(), !139)
    #dbg_value(i64 0, !123, !DIExpression(), !139)
  %32 = call i32 @RefVu0_MulBits(i32 noundef %16, i32 noundef %11) #4, !dbg !169
    #dbg_value(i32 %32, !119, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !139)
    #dbg_value(i64 1, !123, !DIExpression(), !139)
  %33 = call i32 @RefVu0_MulBits(i32 noundef %21, i32 noundef %11) #4, !dbg !173
    #dbg_value(i32 %33, !119, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !139)
    #dbg_value(i64 2, !123, !DIExpression(), !139)
  %34 = call i32 @RefVu0_MulBits(i32 noundef %26, i32 noundef %11) #4, !dbg !174
    #dbg_value(i32 %34, !119, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !139)
    #dbg_value(i64 3, !123, !DIExpression(), !139)
  %35 = call i32 @RefVu0_AddBits(i32 noundef %10, i32 noundef %31) #4, !dbg !175
    #dbg_value(i32 %35, !118, !DIExpression(), !139)
    #dbg_value(i32 0, !123, !DIExpression(), !139)
    #dbg_value(i64 0, !123, !DIExpression(), !139)
  %36 = call i32 @RefVu0_MulBits(i32 noundef %32, i32 noundef %11) #4, !dbg !176
    #dbg_value(i32 %36, !119, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !139)
    #dbg_value(i64 1, !123, !DIExpression(), !139)
  %37 = call i32 @RefVu0_MulBits(i32 noundef %33, i32 noundef %11) #4, !dbg !180
    #dbg_value(i32 %37, !119, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !139)
    #dbg_value(i64 2, !123, !DIExpression(), !139)
  %38 = call i32 @RefVu0_AddBits(i32 noundef %35, i32 noundef %34) #4, !dbg !181
    #dbg_value(i32 %38, !118, !DIExpression(), !139)
  %39 = call i32 @RefVu0_MulBits(i32 noundef %36, i32 noundef %11) #4, !dbg !182
    #dbg_value(i32 %39, !119, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !139)
  %40 = call i32 @RefVu0_AddBits(i32 noundef %38, i32 noundef %37) #4, !dbg !183
    #dbg_value(i32 %40, !118, !DIExpression(), !139)
  %41 = call i32 @RefVu0_AddBits(i32 noundef %40, i32 noundef %39) #4, !dbg !184
    #dbg_value(i32 %41, !118, !DIExpression(), !139)
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
    #dbg_assign(i1 poison, !34, !DIExpression(), !127, ptr %3, !DIExpression(), !125)
  store i32 %41, ptr %2, align 4, !DIAssignID !185
    #dbg_assign(i32 %41, !29, !DIExpression(), !185, ptr %2, !DIExpression(), !125)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !186
  %42 = call ptr @memcpy(ptr noundef nonnull %3, ptr noundef nonnull %2, i64 noundef 4) #4, !dbg !187
  %43 = load float, ptr %3, align 4, !dbg !188
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !189
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !dbg !190
  ret float %43, !dbg !191
}

; Function Attrs: noimplicitfloat
declare !dbg !192 dso_local i32 @RefVu0_MulBits(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Mathf_Sqrt(float noundef %0) local_unnamed_addr #0 !dbg !193 {
  %2 = alloca i32, align 4, !DIAssignID !196
    #dbg_assign(i1 poison, !29, !DIExpression(), !196, ptr %2, !DIExpression(), !197)
  %3 = alloca float, align 4, !DIAssignID !199
  %4 = alloca float, align 4, !DIAssignID !200
    #dbg_assign(i1 poison, !39, !DIExpression(), !200, ptr %4, !DIExpression(), !201)
  %5 = alloca i32, align 4, !DIAssignID !203
    #dbg_value(float %0, !195, !DIExpression(), !204)
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
    #dbg_assign(i1 poison, !44, !DIExpression(), !203, ptr %5, !DIExpression(), !201)
  store float %0, ptr %4, align 4, !DIAssignID !205
    #dbg_assign(float %0, !39, !DIExpression(), !205, ptr %4, !DIExpression(), !201)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !206
  %6 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %4, i64 noundef 4) #4, !dbg !207
  %7 = load i32, ptr %5, align 4, !dbg !208
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !209
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !dbg !210
  %8 = call i32 @RefVu0_SqrtBits(i32 noundef %7) #4, !dbg !211
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
    #dbg_assign(i1 poison, !34, !DIExpression(), !199, ptr %3, !DIExpression(), !197)
  store i32 %8, ptr %2, align 4, !DIAssignID !212
    #dbg_assign(i32 %8, !29, !DIExpression(), !212, ptr %2, !DIExpression(), !197)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !213
  %9 = call ptr @memcpy(ptr noundef nonnull %3, ptr noundef nonnull %2, i64 noundef 4) #4, !dbg !214
  %10 = load float, ptr %3, align 4, !dbg !215
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !216
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !dbg !217
  ret float %10, !dbg !218
}

; Function Attrs: noimplicitfloat
declare !dbg !219 dso_local i32 @RefVu0_SqrtBits(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Rand_SeedFloat(float noundef %0) local_unnamed_addr #0 !dbg !222 {
  %2 = alloca float, align 4, !DIAssignID !228
    #dbg_assign(i1 poison, !39, !DIExpression(), !228, ptr %2, !DIExpression(), !229)
  %3 = alloca i32, align 4, !DIAssignID !231
  %4 = alloca i32, align 4, !DIAssignID !232
    #dbg_assign(i1 poison, !29, !DIExpression(), !232, ptr %4, !DIExpression(), !233)
  %5 = alloca float, align 4, !DIAssignID !235
  %6 = alloca float, align 4, !DIAssignID !236
    #dbg_assign(i1 poison, !39, !DIExpression(), !236, ptr %6, !DIExpression(), !237)
  %7 = alloca i32, align 4, !DIAssignID !239
  %8 = alloca float, align 4, !DIAssignID !240
    #dbg_assign(i1 poison, !39, !DIExpression(), !240, ptr %8, !DIExpression(), !241)
  %9 = alloca i32, align 4, !DIAssignID !243
    #dbg_value(float %0, !226, !DIExpression(), !244)
  call void @llvm.lifetime.start.p0(ptr nonnull %8)
    #dbg_assign(i1 poison, !44, !DIExpression(), !243, ptr %9, !DIExpression(), !241)
  store float %0, ptr %8, align 4, !DIAssignID !245
    #dbg_assign(float %0, !39, !DIExpression(), !245, ptr %8, !DIExpression(), !241)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #3, !dbg !246
  %10 = call ptr @memcpy(ptr noundef nonnull %9, ptr noundef nonnull %8, i64 noundef 4) #4, !dbg !247
  %11 = load i32, ptr %9, align 4, !dbg !248
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #3, !dbg !249
  call void @llvm.lifetime.end.p0(ptr nonnull %8), !dbg !250
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
    #dbg_assign(i1 poison, !44, !DIExpression(), !239, ptr %7, !DIExpression(), !237)
  store float 1.000000e+07, ptr %6, align 4, !DIAssignID !251
    #dbg_assign(float 1.000000e+07, !39, !DIExpression(), !251, ptr %6, !DIExpression(), !237)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #3, !dbg !252
  %12 = call ptr @memcpy(ptr noundef nonnull %7, ptr noundef nonnull %6, i64 noundef 4) #4, !dbg !253
  %13 = load i32, ptr %7, align 4, !dbg !254
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #3, !dbg !255
  call void @llvm.lifetime.end.p0(ptr nonnull %6), !dbg !256
  %14 = call i32 @RefVu0_MulBits(i32 noundef %11, i32 noundef %13) #4, !dbg !257
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
    #dbg_assign(i1 poison, !34, !DIExpression(), !235, ptr %5, !DIExpression(), !233)
  store i32 %14, ptr %4, align 4, !DIAssignID !258
    #dbg_assign(i32 %14, !29, !DIExpression(), !258, ptr %4, !DIExpression(), !233)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !259
  %15 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %4, i64 noundef 4) #4, !dbg !260
  %16 = load float, ptr %5, align 4, !dbg !261
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !262
  call void @llvm.lifetime.end.p0(ptr nonnull %4), !dbg !263
    #dbg_value(float %16, !227, !DIExpression(), !244)
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
    #dbg_assign(i1 poison, !44, !DIExpression(), !231, ptr %3, !DIExpression(), !229)
  store float %0, ptr %2, align 4, !DIAssignID !264
    #dbg_assign(float %0, !39, !DIExpression(), !264, ptr %2, !DIExpression(), !229)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !265
  %17 = call ptr @memcpy(ptr noundef nonnull %3, ptr noundef nonnull %2, i64 noundef 4) #4, !dbg !266
  %18 = load i32, ptr %3, align 4, !dbg !267
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !268
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !dbg !269
  %19 = and i32 %18, 8388607, !dbg !270
  %20 = or disjoint i32 %19, 1065353216, !dbg !271
  store i32 %20, ptr @gPortVu0R, align 4, !dbg !272
  %21 = fcmp ult float %16, 0x41F0000000000000, !dbg !273
  %22 = fcmp ole float %16, 0.000000e+00, !dbg !274
  %23 = select i1 %22, float 0.000000e+00, float %16, !dbg !274
  %24 = fptoui float %23 to i32, !dbg !274
  %25 = select i1 %21, i32 %24, i32 -1, !dbg !274
  call void @Port_Srand(i32 noundef %25) #4, !dbg !275
  ret void, !dbg !276
}

; Function Attrs: noimplicitfloat
declare !dbg !277 dso_local void @Port_Srand(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Rand_Float01() local_unnamed_addr #0 !dbg !280 {
  %1 = alloca i32, align 4, !DIAssignID !286
    #dbg_assign(i1 poison, !29, !DIExpression(), !286, ptr %1, !DIExpression(), !287)
  %2 = alloca float, align 4, !DIAssignID !289
    #dbg_value(i32 0, !284, !DIExpression(), !290)
    #dbg_value(i32 0, !285, !DIExpression(), !290)
  %3 = load i32, ptr @gPortVu0R, align 4
    #dbg_value(i32 0, !285, !DIExpression(), !290)
    #dbg_value(i32 0, !284, !DIExpression(), !290)
    #dbg_value(i32 0, !285, !DIExpression(), !290)
  %4 = lshr i32 %3, 4, !dbg !291
  %5 = lshr i32 %3, 22, !dbg !301
  %6 = xor i32 %4, %5, !dbg !302
  %7 = and i32 %6, 1, !dbg !303
    #dbg_value(i32 %6, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !304)
  %8 = shl i32 %3, 1, !dbg !305
  %9 = and i32 %8, 262142, !dbg !306
  %10 = or disjoint i32 %9, %7, !dbg !307
    #dbg_value(!DIArgList(i32 %8, i32 %6), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 8388606, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 1, !285, !DIExpression(), !290)
  %11 = lshr i32 %8, 4, !dbg !291
  %12 = lshr i32 %8, 22, !dbg !301
  %13 = xor i32 %11, %12, !dbg !302
    #dbg_value(i32 %13, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !304)
    #dbg_value(!DIArgList(i32 %8, i32 %13, i32 %6), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 2097150, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 2, !285, !DIExpression(), !290)
  %14 = lshr i32 %8, 3, !dbg !291
  %15 = lshr i32 %8, 21, !dbg !301
  %16 = xor i32 %14, %15, !dbg !302
  %17 = and i32 %16, 1, !dbg !308
    #dbg_value(i32 %16, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !304)
  %18 = shl nuw nsw i32 %13, 1, !dbg !305
  %19 = and i32 %18, 2, !dbg !305
  %20 = or disjoint i32 %19, %17, !dbg !309
    #dbg_value(!DIArgList(i32 %8, i32 %16, i32 %18, i32 %6), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 1048574, DW_OP_and, DW_OP_LLVM_arg, 3, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_constu, 2, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 3, !285, !DIExpression(), !290)
  %21 = lshr i32 %8, 2, !dbg !291
  %22 = lshr i32 %8, 20, !dbg !301
  %23 = xor i32 %21, %22, !dbg !302
    #dbg_value(i32 %23, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !304)
    #dbg_value(!DIArgList(i32 %8, i32 %23, i32 %18, i32 %6, i32 %16), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 524286, DW_OP_and, DW_OP_LLVM_arg, 3, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 3, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 4, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 4, !285, !DIExpression(), !290)
  %24 = lshr i32 %8, 19, !dbg !301
  %25 = xor i32 %3, %24, !dbg !302
  %26 = and i32 %25, 1, !dbg !310
    #dbg_value(i32 %25, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !304)
  %27 = shl nuw nsw i32 %23, 1, !dbg !305
  %28 = and i32 %27, 2, !dbg !305
  %29 = or disjoint i32 %28, %26, !dbg !311
    #dbg_value(!DIArgList(i32 %8, i32 %25, i32 %19, i32 %7, i32 %27, i32 %16), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 262142, DW_OP_and, DW_OP_LLVM_arg, 3, DW_OP_or, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 5, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_LLVM_arg, 4, DW_OP_constu, 2, DW_OP_and, DW_OP_or, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 5, !285, !DIExpression(), !290)
  %30 = lshr i32 %8, 18, !dbg !301
  %31 = xor i32 %6, %30, !dbg !302
  %32 = and i32 %31, 1, !dbg !312
    #dbg_value(i32 %31, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !304)
  %33 = shl nuw nsw i32 %10, 5, !dbg !305
  %34 = shl nuw nsw i32 %20, 3, !dbg !305
  %35 = shl nuw nsw i32 %29, 1, !dbg !305
  %36 = or disjoint i32 %34, %35, !dbg !306
  %37 = or disjoint i32 %36, %33, !dbg !306
  %38 = or disjoint i32 %37, %32, !dbg !313
    #dbg_value(!DIArgList(i32 %33, i32 %31, i32 %34, i32 %35), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_or, DW_OP_constu, 8388606, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 6, !285, !DIExpression(), !290)
  %39 = xor i32 %8, %37, !dbg !302
  %40 = lshr i32 %39, 22, !dbg !302
  %41 = xor i32 %40, %11, !dbg !302
  %42 = and i32 %41, 1, !dbg !314
    #dbg_value(i32 %41, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !304)
  %43 = shl nuw nsw i32 %38, 1, !dbg !305
  %44 = and i32 %43, 131070, !dbg !306
  %45 = or disjoint i32 %44, %42, !dbg !315
    #dbg_value(!DIArgList(i32 %43, i32 %41), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 8388606, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 1065353216, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 7, !285, !DIExpression(), !290)
    #dbg_value(i32 0, !285, !DIExpression(), !290)
    #dbg_value(i32 0, !285, !DIExpression(), !290)
  %46 = lshr i32 %8, 16, !dbg !316
  %47 = xor i32 %16, %46, !dbg !321
    #dbg_value(i32 %47, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !322)
    #dbg_value(!DIArgList(i32 %44, i32 %47, i32 %42), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 8388606, DW_OP_and, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 1, !285, !DIExpression(), !290)
  %48 = lshr i32 %8, 15, !dbg !316
  %49 = xor i32 %23, %48, !dbg !321
    #dbg_value(i32 %49, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !322)
    #dbg_value(!DIArgList(i32 %44, i32 %49, i32 %47, i32 %42), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 3, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 2097150, DW_OP_and, DW_OP_LLVM_arg, 2, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 2, !285, !DIExpression(), !290)
  %50 = lshr i32 %8, 14, !dbg !316
  %51 = xor i32 %25, %50, !dbg !321
  %52 = and i32 %51, 1, !dbg !323
    #dbg_value(i32 %52, !296, !DIExpression(), !322)
  %53 = shl nuw nsw i32 %49, 1, !dbg !324
  %54 = and i32 %53, 2, !dbg !324
  %55 = or disjoint i32 %54, %52, !dbg !325
    #dbg_value(!DIArgList(i32 %44, i32 %52, i32 %53, i32 %47, i32 %42), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 4, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 1048574, DW_OP_and, DW_OP_LLVM_arg, 3, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 2, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_constu, 2, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 3, !285, !DIExpression(), !290)
  %56 = lshr i32 %8, 13, !dbg !316
  %57 = xor i32 %31, %56, !dbg !321
    #dbg_value(i32 %57, !296, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !322)
    #dbg_value(!DIArgList(i32 %44, i32 %57, i32 %53, i32 %47, i32 %52, i32 %42), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 5, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_constu, 524286, DW_OP_and, DW_OP_LLVM_arg, 3, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 3, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_constu, 2, DW_OP_and, DW_OP_LLVM_arg, 4, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 4, !285, !DIExpression(), !290)
  %58 = lshr i32 %8, 12, !dbg !316
  %59 = xor i32 %41, %58, !dbg !321
  %60 = and i32 %59, 1, !dbg !326
    #dbg_value(i32 %60, !296, !DIExpression(), !322)
  %61 = shl nuw nsw i32 %57, 1, !dbg !324
  %62 = and i32 %61, 2, !dbg !324
  %63 = or disjoint i32 %62, %60, !dbg !327
    #dbg_value(!DIArgList(i32 %44, i32 %60, i32 %55, i32 %47, i32 %62, i32 %42), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 5, DW_OP_or, DW_OP_constu, 1, DW_OP_shl, DW_OP_LLVM_arg, 3, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_constu, 2, DW_OP_shl, DW_OP_LLVM_arg, 4, DW_OP_or, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 5, !285, !DIExpression(), !290)
  %64 = lshr i32 %8, 11, !dbg !316
  %65 = xor i32 %47, %64, !dbg !321
  %66 = and i32 %65, 1, !dbg !328
    #dbg_value(i32 %66, !296, !DIExpression(), !322)
  %67 = shl nuw nsw i32 %45, 6, !dbg !324
  %68 = shl i32 %47, 5, !dbg !324
  %69 = and i32 %68, 32, !dbg !324
  %70 = or disjoint i32 %67, %69, !dbg !324
  %71 = shl nuw nsw i32 %55, 3, !dbg !324
  %72 = shl nuw nsw i32 %63, 1, !dbg !324
  %73 = or disjoint i32 %71, %72, !dbg !324
  %74 = or disjoint i32 %73, %66, !dbg !329
  %75 = or disjoint i32 %74, %70, !dbg !329
    #dbg_value(!DIArgList(i32 %67, i32 %66, i32 %73, i32 %69), !284, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 3, DW_OP_or, DW_OP_LLVM_arg, 2, DW_OP_constu, 8388606, DW_OP_and, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !290)
    #dbg_value(i32 6, !285, !DIExpression(), !290)
  %76 = lshr i32 %44, 16, !dbg !316
  %77 = and i32 %49, 1, !dbg !330
  %78 = xor i32 %77, %76, !dbg !330
    #dbg_value(i32 %78, !296, !DIExpression(), !322)
  %79 = shl nuw nsw i32 %75, 1, !dbg !324
  %80 = and i32 %79, 8388606, !dbg !331
  %81 = or disjoint i32 %80, %78, !dbg !332
  %82 = or disjoint i32 %81, 1065353216, !dbg !332
    #dbg_value(i32 %82, !284, !DIExpression(), !290)
    #dbg_value(i32 7, !285, !DIExpression(), !290)
  store i32 %82, ptr @gPortVu0R, align 4, !dbg !322
  %83 = tail call i32 @RefVu0_SubBits(i32 noundef %82, i32 noundef 1065353216) #4, !dbg !333
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
    #dbg_assign(i1 poison, !34, !DIExpression(), !289, ptr %2, !DIExpression(), !287)
  store i32 %83, ptr %1, align 4, !DIAssignID !334
    #dbg_assign(i32 %83, !29, !DIExpression(), !334, ptr %1, !DIExpression(), !287)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !335
  %84 = call ptr @memcpy(ptr noundef nonnull %2, ptr noundef nonnull %1, i64 noundef 4) #4, !dbg !336
  %85 = load float, ptr %2, align 4, !dbg !337
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !338
  call void @llvm.lifetime.end.p0(ptr nonnull %1), !dbg !339
  ret float %85, !dbg !340
}

; Function Attrs: noimplicitfloat
declare !dbg !341 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPortVu0R", scope: !2, file: !7, line: 17, type: !8, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/mathf_pc.c", directory: "/src")
!4 = !{!5}
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !{!0}
!7 = !DIFile(filename: "port/src/mathf_pc.c", directory: "/src")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 40, baseType: !5)
!9 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 2}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"uwtable", i32 2}
!15 = !{i32 1, !"MaxTLSAlign", i32 65536}
!16 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!17 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!18 = distinct !DISubprogram(name: "Mathf_WrapAngle", scope: !7, file: !7, line: 33, type: !19, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !22, keyInstructions: true)
!19 = !DISubroutineType(types: !20)
!20 = !{!21, !21, !21}
!21 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!22 = !{!23, !24, !25, !26, !27}
!23 = !DILocalVariable(name: "angle", arg: 1, scope: !18, file: !7, line: 33, type: !21)
!24 = !DILocalVariable(name: "half", arg: 2, scope: !18, file: !7, line: 33, type: !21)
!25 = !DILocalVariable(name: "a", scope: !18, file: !7, line: 34, type: !8)
!26 = !DILocalVariable(name: "h", scope: !18, file: !7, line: 34, type: !8)
!27 = !DILocalVariable(name: "range", scope: !18, file: !7, line: 35, type: !8)
!28 = distinct !DIAssignID()
!29 = !DILocalVariable(name: "u", arg: 1, scope: !30, file: !7, line: 25, type: !8)
!30 = distinct !DISubprogram(name: "from", scope: !7, file: !7, line: 25, type: !31, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !33, keyInstructions: true)
!31 = !DISubroutineType(types: !32)
!32 = !{!21, !8}
!33 = !{!29, !34}
!34 = !DILocalVariable(name: "f", scope: !30, file: !7, line: 26, type: !21)
!35 = !DILocation(line: 0, scope: !30, inlinedAt: !36)
!36 = distinct !DILocation(line: 49, column: 12, scope: !18)
!37 = distinct !DIAssignID()
!38 = distinct !DIAssignID()
!39 = !DILocalVariable(name: "f", arg: 1, scope: !40, file: !7, line: 19, type: !21)
!40 = distinct !DISubprogram(name: "bits", scope: !7, file: !7, line: 19, type: !41, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !43, keyInstructions: true)
!41 = !DISubroutineType(types: !42)
!42 = !{!8, !21}
!43 = !{!39, !44}
!44 = !DILocalVariable(name: "u", scope: !40, file: !7, line: 20, type: !8)
!45 = !DILocation(line: 0, scope: !40, inlinedAt: !46)
!46 = distinct !DILocation(line: 34, column: 35, scope: !18)
!47 = distinct !DIAssignID()
!48 = distinct !DIAssignID()
!49 = !DILocation(line: 0, scope: !40, inlinedAt: !50)
!50 = distinct !DILocation(line: 34, column: 18, scope: !18)
!51 = distinct !DIAssignID()
!52 = !DILocation(line: 0, scope: !18)
!53 = distinct !DIAssignID()
!54 = !DILocation(line: 20, column: 5, scope: !40, inlinedAt: !50)
!55 = !DILocation(line: 21, column: 5, scope: !40, inlinedAt: !50)
!56 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !50, atomGroup: 2, atomRank: 2)
!57 = !DILocation(line: 23, column: 1, scope: !40, inlinedAt: !50)
!58 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !50, atomGroup: 2, atomRank: 1)
!59 = distinct !DIAssignID()
!60 = !DILocation(line: 20, column: 5, scope: !40, inlinedAt: !46)
!61 = !DILocation(line: 21, column: 5, scope: !40, inlinedAt: !46)
!62 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !46, atomGroup: 2, atomRank: 2)
!63 = !DILocation(line: 23, column: 1, scope: !40, inlinedAt: !46)
!64 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !46, atomGroup: 2, atomRank: 1)
!65 = !DILocation(line: 35, column: 22, scope: !18, atomGroup: 3, atomRank: 2)
!66 = !DILocation(line: 40, column: 13, scope: !67)
!67 = distinct !DILexicalBlock(scope: !18, file: !7, line: 40, column: 9)
!68 = !DILocation(line: 40, column: 20, scope: !67)
!69 = !DILocation(line: 40, column: 39, scope: !67)
!70 = !DILocation(line: 40, column: 46, scope: !67)
!71 = !DILocation(line: 40, column: 54, scope: !67)
!72 = !DILocation(line: 40, column: 28, scope: !67, atomGroup: 4, atomRank: 2)
!73 = !DILocation(line: 40, column: 28, scope: !67, atomGroup: 4, atomRank: 1)
!74 = !DILocation(line: 43, column: 12, scope: !18)
!75 = !DILocation(line: 43, column: 5, scope: !18, atomGroup: 30, atomRank: 1)
!76 = !DILocation(line: 43, column: 5, scope: !18, atomGroup: 31, atomRank: 1)
!77 = !DILocation(line: 46, column: 12, scope: !18)
!78 = !DILocation(line: 46, column: 5, scope: !18, atomGroup: 32, atomRank: 1)
!79 = !DILocation(line: 46, column: 5, scope: !18, atomGroup: 33, atomRank: 1)
!80 = !DILocation(line: 44, column: 13, scope: !81, atomGroup: 8, atomRank: 2)
!81 = distinct !DILexicalBlock(scope: !18, file: !7, line: 43, column: 37)
!82 = !DILocation(line: 43, column: 5, scope: !18, atomGroup: 6, atomRank: 1)
!83 = !DILocation(line: 43, column: 5, scope: !18, atomGroup: 7, atomRank: 1)
!84 = distinct !{!84, !85, !86}
!85 = !DILocation(line: 43, column: 5, scope: !18)
!86 = !DILocation(line: 45, column: 5, scope: !18)
!87 = !DILocation(line: 47, column: 13, scope: !88, atomGroup: 11, atomRank: 2)
!88 = distinct !DILexicalBlock(scope: !18, file: !7, line: 46, column: 33)
!89 = !DILocation(line: 46, column: 5, scope: !18, atomGroup: 9, atomRank: 1)
!90 = !DILocation(line: 46, column: 5, scope: !18, atomGroup: 10, atomRank: 1)
!91 = distinct !{!91, !92, !93}
!92 = !DILocation(line: 46, column: 5, scope: !18)
!93 = !DILocation(line: 48, column: 5, scope: !18)
!94 = distinct !DIAssignID()
!95 = !DILocation(line: 26, column: 5, scope: !30, inlinedAt: !36)
!96 = !DILocation(line: 27, column: 5, scope: !30, inlinedAt: !36)
!97 = !DILocation(line: 28, column: 12, scope: !30, inlinedAt: !36, atomGroup: 2, atomRank: 2)
!98 = !DILocation(line: 29, column: 1, scope: !30, inlinedAt: !36)
!99 = !DILocation(line: 28, column: 5, scope: !30, inlinedAt: !36, atomGroup: 2, atomRank: 1)
!100 = !DILocation(line: 49, column: 5, scope: !18, atomGroup: 12, atomRank: 1)
!101 = !DILocation(line: 50, column: 1, scope: !18, atomGroup: 13, atomRank: 1)
!102 = !DISubprogram(name: "RefVu0_AddBits", scope: !103, file: !103, line: 42, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!103 = !DIFile(filename: "include/port/vu0_a.h", directory: "/src")
!104 = !DISubroutineType(types: !105)
!105 = !{!8, !8, !8}
!106 = !DISubprogram(name: "RefVu0_LtBits", scope: !103, file: !103, line: 48, type: !107, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!107 = !DISubroutineType(types: !108)
!108 = !{!109, !8, !8}
!109 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!110 = !DISubprogram(name: "RefVu0_SubBits", scope: !103, file: !103, line: 43, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!111 = distinct !DISubprogram(name: "Mathf_SinFast", scope: !7, file: !7, line: 53, type: !112, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !114, keyInstructions: true)
!112 = !DISubroutineType(types: !113)
!113 = !{!21, !21}
!114 = !{!115, !116, !117, !118, !119, !123}
!115 = !DILocalVariable(name: "angle", arg: 1, scope: !111, file: !7, line: 53, type: !21)
!116 = !DILocalVariable(name: "x", scope: !111, file: !7, line: 54, type: !8)
!117 = !DILocalVariable(name: "x2", scope: !111, file: !7, line: 55, type: !8)
!118 = !DILocalVariable(name: "r", scope: !111, file: !7, line: 56, type: !8)
!119 = !DILocalVariable(name: "t", scope: !111, file: !7, line: 57, type: !120)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 4)
!123 = !DILocalVariable(name: "i", scope: !111, file: !7, line: 58, type: !109)
!124 = distinct !DIAssignID()
!125 = !DILocation(line: 0, scope: !30, inlinedAt: !126)
!126 = distinct !DILocation(line: 75, column: 12, scope: !111)
!127 = distinct !DIAssignID()
!128 = distinct !DIAssignID()
!129 = !DILocation(line: 0, scope: !40, inlinedAt: !130)
!130 = distinct !DILocation(line: 61, column: 31, scope: !131)
!131 = distinct !DILexicalBlock(scope: !132, file: !7, line: 60, column: 29)
!132 = distinct !DILexicalBlock(scope: !133, file: !7, line: 60, column: 5)
!133 = distinct !DILexicalBlock(scope: !111, file: !7, line: 60, column: 5)
!134 = distinct !DIAssignID()
!135 = distinct !DIAssignID()
!136 = !DILocation(line: 0, scope: !40, inlinedAt: !137)
!137 = distinct !DILocation(line: 54, column: 18, scope: !111)
!138 = distinct !DIAssignID()
!139 = !DILocation(line: 0, scope: !111)
!140 = !DILocation(line: 54, column: 23, scope: !111)
!141 = distinct !DIAssignID()
!142 = !DILocation(line: 20, column: 5, scope: !40, inlinedAt: !137)
!143 = !DILocation(line: 21, column: 5, scope: !40, inlinedAt: !137)
!144 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !137, atomGroup: 2, atomRank: 2)
!145 = !DILocation(line: 23, column: 1, scope: !40, inlinedAt: !137)
!146 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !137, atomGroup: 2, atomRank: 1)
!147 = !DILocation(line: 55, column: 19, scope: !111, atomGroup: 2, atomRank: 2)
!148 = !DILocation(line: 61, column: 36, scope: !131)
!149 = distinct !DIAssignID()
!150 = !DILocation(line: 20, column: 5, scope: !40, inlinedAt: !130)
!151 = !DILocation(line: 21, column: 5, scope: !40, inlinedAt: !130)
!152 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !130, atomGroup: 2, atomRank: 2)
!153 = !DILocation(line: 23, column: 1, scope: !40, inlinedAt: !130)
!154 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !130, atomGroup: 2, atomRank: 1)
!155 = !DILocation(line: 61, column: 16, scope: !131, atomGroup: 7, atomRank: 2)
!156 = !DILocation(line: 62, column: 16, scope: !131, atomGroup: 8, atomRank: 2)
!157 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !130, atomGroup: 40, atomRank: 2)
!158 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !130, atomGroup: 40, atomRank: 1)
!159 = !DILocation(line: 61, column: 16, scope: !131, atomGroup: 41, atomRank: 2)
!160 = !DILocation(line: 62, column: 16, scope: !131, atomGroup: 42, atomRank: 2)
!161 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !130, atomGroup: 46, atomRank: 2)
!162 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !130, atomGroup: 46, atomRank: 1)
!163 = !DILocation(line: 61, column: 16, scope: !131, atomGroup: 47, atomRank: 2)
!164 = !DILocation(line: 62, column: 16, scope: !131, atomGroup: 48, atomRank: 2)
!165 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !130, atomGroup: 52, atomRank: 2)
!166 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !130, atomGroup: 52, atomRank: 1)
!167 = !DILocation(line: 61, column: 16, scope: !131, atomGroup: 53, atomRank: 2)
!168 = !DILocation(line: 62, column: 16, scope: !131, atomGroup: 54, atomRank: 2)
!169 = !DILocation(line: 65, column: 16, scope: !170, atomGroup: 14, atomRank: 2)
!170 = distinct !DILexicalBlock(scope: !171, file: !7, line: 64, column: 29)
!171 = distinct !DILexicalBlock(scope: !172, file: !7, line: 64, column: 5)
!172 = distinct !DILexicalBlock(scope: !111, file: !7, line: 64, column: 5)
!173 = !DILocation(line: 65, column: 16, scope: !170, atomGroup: 58, atomRank: 2)
!174 = !DILocation(line: 65, column: 16, scope: !170, atomGroup: 62, atomRank: 2)
!175 = !DILocation(line: 67, column: 9, scope: !111, atomGroup: 17, atomRank: 2)
!176 = !DILocation(line: 69, column: 16, scope: !177, atomGroup: 21, atomRank: 2)
!177 = distinct !DILexicalBlock(scope: !178, file: !7, line: 68, column: 29)
!178 = distinct !DILexicalBlock(scope: !179, file: !7, line: 68, column: 5)
!179 = distinct !DILexicalBlock(scope: !111, file: !7, line: 68, column: 5)
!180 = !DILocation(line: 69, column: 16, scope: !177, atomGroup: 66, atomRank: 2)
!181 = !DILocation(line: 71, column: 9, scope: !111, atomGroup: 24, atomRank: 2)
!182 = !DILocation(line: 72, column: 12, scope: !111, atomGroup: 25, atomRank: 2)
!183 = !DILocation(line: 73, column: 9, scope: !111, atomGroup: 26, atomRank: 2)
!184 = !DILocation(line: 74, column: 9, scope: !111, atomGroup: 27, atomRank: 2)
!185 = distinct !DIAssignID()
!186 = !DILocation(line: 26, column: 5, scope: !30, inlinedAt: !126)
!187 = !DILocation(line: 27, column: 5, scope: !30, inlinedAt: !126)
!188 = !DILocation(line: 28, column: 12, scope: !30, inlinedAt: !126, atomGroup: 2, atomRank: 2)
!189 = !DILocation(line: 29, column: 1, scope: !30, inlinedAt: !126)
!190 = !DILocation(line: 28, column: 5, scope: !30, inlinedAt: !126, atomGroup: 2, atomRank: 1)
!191 = !DILocation(line: 75, column: 5, scope: !111, atomGroup: 29, atomRank: 1)
!192 = !DISubprogram(name: "RefVu0_MulBits", scope: !103, file: !103, line: 44, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!193 = distinct !DISubprogram(name: "Mathf_Sqrt", scope: !7, file: !7, line: 79, type: !112, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !194, keyInstructions: true)
!194 = !{!195}
!195 = !DILocalVariable(name: "x", arg: 1, scope: !193, file: !7, line: 79, type: !21)
!196 = distinct !DIAssignID()
!197 = !DILocation(line: 0, scope: !30, inlinedAt: !198)
!198 = distinct !DILocation(line: 80, column: 12, scope: !193)
!199 = distinct !DIAssignID()
!200 = distinct !DIAssignID()
!201 = !DILocation(line: 0, scope: !40, inlinedAt: !202)
!202 = distinct !DILocation(line: 80, column: 33, scope: !193)
!203 = distinct !DIAssignID()
!204 = !DILocation(line: 0, scope: !193)
!205 = distinct !DIAssignID()
!206 = !DILocation(line: 20, column: 5, scope: !40, inlinedAt: !202)
!207 = !DILocation(line: 21, column: 5, scope: !40, inlinedAt: !202)
!208 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !202, atomGroup: 2, atomRank: 2)
!209 = !DILocation(line: 23, column: 1, scope: !40, inlinedAt: !202)
!210 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !202, atomGroup: 2, atomRank: 1)
!211 = !DILocation(line: 80, column: 17, scope: !193)
!212 = distinct !DIAssignID()
!213 = !DILocation(line: 26, column: 5, scope: !30, inlinedAt: !198)
!214 = !DILocation(line: 27, column: 5, scope: !30, inlinedAt: !198)
!215 = !DILocation(line: 28, column: 12, scope: !30, inlinedAt: !198, atomGroup: 2, atomRank: 2)
!216 = !DILocation(line: 29, column: 1, scope: !30, inlinedAt: !198)
!217 = !DILocation(line: 28, column: 5, scope: !30, inlinedAt: !198, atomGroup: 2, atomRank: 1)
!218 = !DILocation(line: 80, column: 5, scope: !193, atomGroup: 1, atomRank: 1)
!219 = !DISubprogram(name: "RefVu0_SqrtBits", scope: !103, file: !103, line: 46, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!220 = !DISubroutineType(types: !221)
!221 = !{!8, !8}
!222 = distinct !DISubprogram(name: "Rand_SeedFloat", scope: !7, file: !7, line: 84, type: !223, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !225, keyInstructions: true)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !21}
!225 = !{!226, !227}
!226 = !DILocalVariable(name: "seed", arg: 1, scope: !222, file: !7, line: 84, type: !21)
!227 = !DILocalVariable(name: "scaled", scope: !222, file: !7, line: 85, type: !21)
!228 = distinct !DIAssignID()
!229 = !DILocation(line: 0, scope: !40, inlinedAt: !230)
!230 = distinct !DILocation(line: 87, column: 32, scope: !222)
!231 = distinct !DIAssignID()
!232 = distinct !DIAssignID()
!233 = !DILocation(line: 0, scope: !30, inlinedAt: !234)
!234 = distinct !DILocation(line: 85, column: 20, scope: !222)
!235 = distinct !DIAssignID()
!236 = distinct !DIAssignID()
!237 = !DILocation(line: 0, scope: !40, inlinedAt: !238)
!238 = distinct !DILocation(line: 85, column: 52, scope: !222)
!239 = distinct !DIAssignID()
!240 = distinct !DIAssignID()
!241 = !DILocation(line: 0, scope: !40, inlinedAt: !242)
!242 = distinct !DILocation(line: 85, column: 40, scope: !222)
!243 = distinct !DIAssignID()
!244 = !DILocation(line: 0, scope: !222)
!245 = distinct !DIAssignID()
!246 = !DILocation(line: 20, column: 5, scope: !40, inlinedAt: !242)
!247 = !DILocation(line: 21, column: 5, scope: !40, inlinedAt: !242)
!248 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !242, atomGroup: 2, atomRank: 2)
!249 = !DILocation(line: 23, column: 1, scope: !40, inlinedAt: !242)
!250 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !242, atomGroup: 2, atomRank: 1)
!251 = distinct !DIAssignID()
!252 = !DILocation(line: 20, column: 5, scope: !40, inlinedAt: !238)
!253 = !DILocation(line: 21, column: 5, scope: !40, inlinedAt: !238)
!254 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !238, atomGroup: 2, atomRank: 2)
!255 = !DILocation(line: 23, column: 1, scope: !40, inlinedAt: !238)
!256 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !238, atomGroup: 2, atomRank: 1)
!257 = !DILocation(line: 85, column: 25, scope: !222)
!258 = distinct !DIAssignID()
!259 = !DILocation(line: 26, column: 5, scope: !30, inlinedAt: !234)
!260 = !DILocation(line: 27, column: 5, scope: !30, inlinedAt: !234)
!261 = !DILocation(line: 28, column: 12, scope: !30, inlinedAt: !234, atomGroup: 2, atomRank: 2)
!262 = !DILocation(line: 29, column: 1, scope: !30, inlinedAt: !234)
!263 = !DILocation(line: 28, column: 5, scope: !30, inlinedAt: !234, atomGroup: 2, atomRank: 1)
!264 = distinct !DIAssignID()
!265 = !DILocation(line: 20, column: 5, scope: !40, inlinedAt: !230)
!266 = !DILocation(line: 21, column: 5, scope: !40, inlinedAt: !230)
!267 = !DILocation(line: 22, column: 12, scope: !40, inlinedAt: !230, atomGroup: 2, atomRank: 2)
!268 = !DILocation(line: 23, column: 1, scope: !40, inlinedAt: !230)
!269 = !DILocation(line: 22, column: 5, scope: !40, inlinedAt: !230, atomGroup: 2, atomRank: 1)
!270 = !DILocation(line: 87, column: 43, scope: !222)
!271 = !DILocation(line: 87, column: 29, scope: !222, atomGroup: 2, atomRank: 2)
!272 = !DILocation(line: 87, column: 15, scope: !222, atomGroup: 2, atomRank: 1)
!273 = !DILocation(line: 89, column: 23, scope: !222, atomGroup: 3, atomRank: 2)
!274 = !DILocation(line: 89, column: 16, scope: !222, atomGroup: 3, atomRank: 1)
!275 = !DILocation(line: 89, column: 5, scope: !222)
!276 = !DILocation(line: 90, column: 1, scope: !222, atomGroup: 5, atomRank: 1)
!277 = !DISubprogram(name: "Port_Srand", scope: !7, file: !7, line: 14, type: !278, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!278 = !DISubroutineType(types: !279)
!279 = !{null, !5}
!280 = distinct !DISubprogram(name: "Rand_Float01", scope: !7, file: !7, line: 100, type: !281, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !283, keyInstructions: true)
!281 = !DISubroutineType(types: !282)
!282 = !{!21}
!283 = !{!284, !285}
!284 = !DILocalVariable(name: "f", scope: !280, file: !7, line: 101, type: !8)
!285 = !DILocalVariable(name: "i", scope: !280, file: !7, line: 102, type: !109)
!286 = distinct !DIAssignID()
!287 = !DILocation(line: 0, scope: !30, inlinedAt: !288)
!288 = distinct !DILocation(line: 111, column: 12, scope: !280)
!289 = distinct !DIAssignID()
!290 = !DILocation(line: 0, scope: !280)
!291 = !DILocation(line: 93, column: 30, scope: !292, inlinedAt: !297)
!292 = distinct !DISubprogram(name: "rnext", scope: !7, file: !7, line: 92, type: !293, scopeLine: 92, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !295, keyInstructions: true)
!293 = !DISubroutineType(types: !294)
!294 = !{!8}
!295 = !{!296}
!296 = !DILocalVariable(name: "b", scope: !292, file: !7, line: 93, type: !8)
!297 = distinct !DILocation(line: 105, column: 13, scope: !298)
!298 = distinct !DILexicalBlock(scope: !299, file: !7, line: 104, column: 29)
!299 = distinct !DILexicalBlock(scope: !300, file: !7, line: 104, column: 5)
!300 = distinct !DILexicalBlock(scope: !280, file: !7, line: 104, column: 5)
!301 = !DILocation(line: 93, column: 49, scope: !292, inlinedAt: !297)
!302 = !DILocation(line: 93, column: 36, scope: !292, inlinedAt: !297)
!303 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !297, atomGroup: 1, atomRank: 2)
!304 = !DILocation(line: 0, scope: !292, inlinedAt: !297)
!305 = !DILocation(line: 95, column: 44, scope: !292, inlinedAt: !297)
!306 = !DILocation(line: 95, column: 55, scope: !292, inlinedAt: !297)
!307 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !297, atomGroup: 2, atomRank: 2)
!308 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !297, atomGroup: 79, atomRank: 2)
!309 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !297, atomGroup: 80, atomRank: 2)
!310 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !297, atomGroup: 89, atomRank: 2)
!311 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !297, atomGroup: 90, atomRank: 2)
!312 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !297, atomGroup: 94, atomRank: 2)
!313 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !297, atomGroup: 95, atomRank: 2)
!314 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !297, atomGroup: 99, atomRank: 2)
!315 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !297, atomGroup: 100, atomRank: 2)
!316 = !DILocation(line: 93, column: 49, scope: !292, inlinedAt: !317)
!317 = distinct !DILocation(line: 109, column: 13, scope: !318)
!318 = distinct !DILexicalBlock(scope: !319, file: !7, line: 108, column: 29)
!319 = distinct !DILexicalBlock(scope: !320, file: !7, line: 108, column: 5)
!320 = distinct !DILexicalBlock(scope: !280, file: !7, line: 108, column: 5)
!321 = !DILocation(line: 93, column: 36, scope: !292, inlinedAt: !317)
!322 = !DILocation(line: 0, scope: !292, inlinedAt: !317)
!323 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !317, atomGroup: 109, atomRank: 2)
!324 = !DILocation(line: 95, column: 44, scope: !292, inlinedAt: !317)
!325 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !317, atomGroup: 110, atomRank: 2)
!326 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !317, atomGroup: 119, atomRank: 2)
!327 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !317, atomGroup: 120, atomRank: 2)
!328 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !317, atomGroup: 124, atomRank: 2)
!329 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !317, atomGroup: 125, atomRank: 2)
!330 = !DILocation(line: 93, column: 57, scope: !292, inlinedAt: !317, atomGroup: 129, atomRank: 2)
!331 = !DILocation(line: 95, column: 55, scope: !292, inlinedAt: !317)
!332 = !DILocation(line: 95, column: 29, scope: !292, inlinedAt: !317, atomGroup: 130, atomRank: 2)
!333 = !DILocation(line: 111, column: 17, scope: !280)
!334 = distinct !DIAssignID()
!335 = !DILocation(line: 26, column: 5, scope: !30, inlinedAt: !288)
!336 = !DILocation(line: 27, column: 5, scope: !30, inlinedAt: !288)
!337 = !DILocation(line: 28, column: 12, scope: !30, inlinedAt: !288, atomGroup: 2, atomRank: 2)
!338 = !DILocation(line: 29, column: 1, scope: !30, inlinedAt: !288)
!339 = !DILocation(line: 28, column: 5, scope: !30, inlinedAt: !288, atomGroup: 2, atomRank: 1)
!340 = !DILocation(line: 111, column: 5, scope: !280, atomGroup: 16, atomRank: 1)
!341 = !DISubprogram(name: "memcpy", scope: !342, file: !342, line: 50, type: !343, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!342 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!343 = !DISubroutineType(types: !344)
!344 = !{!345, !346, !347, !350}
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!346 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !345)
!347 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !348)
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 64)
!349 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!350 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !351, line: 40, baseType: !352)
!351 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!352 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
