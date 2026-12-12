; ModuleID = '/tmp/bt3-pc-scratch-v1/cinco-reportes/port/abi/cache_large_pc.c'
source_filename = "/tmp/bt3-pc-scratch-v1/cinco-reportes/port/abi/cache_large_pc.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.PcPrepared = type { [9 x i32], [10 x float], i32, i32 }
%struct.TccCache = type { %struct.TdState, [16384 x %struct.TccEntry], i32, i32, i32, i32, i32 }
%struct.TdState = type { i32, i32, i32, i32, [64 x %struct.TdScar] }
%struct.TdScar = type { float, float, float, float, float, float, float, float, float, i32, i32, i32 }
%struct.TccEntry = type { [36 x float], [4 x float], ptr, ptr, i32, i32, i32, i32, i32 }
%struct.PmEntry = type { [15 x i32], [3 x i32], i32, i32 }
%struct.TccBuild = type { ptr, i32, i32, i32 }
%struct.TdNext = type { ptr, ptr, ptr, ptr, i32, ptr }

@pcPrepared = internal global [65536 x %struct.PcPrepared] zeroinitializer, align 16, !dbg !0
@pcPreparedStamp = internal unnamed_addr global i32 0, align 4, !dbg !38
@pcCollisionCache = internal global %struct.TccCache zeroinitializer, align 8, !dbg !42
@pcProfileMemo = internal global [2 x [65536 x %struct.PmEntry]] zeroinitializer, align 16, !dbg !77
@pmStamp = internal unnamed_addr global [2 x i32] zeroinitializer, align 4, !dbg !96

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainPreparedGet(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !123 {
  %3 = alloca [9 x i32], align 16, !DIAssignID !135
    #dbg_assign(i1 poison, !132, !DIExpression(), !135, ptr %3, !DIExpression(), !136)
    #dbg_value(ptr %0, !130, !DIExpression(), !136)
    #dbg_value(ptr %1, !131, !DIExpression(), !136)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !137
    #dbg_value(ptr %0, !138, !DIExpression(), !150)
    #dbg_value(ptr %3, !146, !DIExpression(), !150)
    #dbg_value(i32 -2128831035, !147, !DIExpression(), !150)
    #dbg_value(i64 0, !148, !DIExpression(), !150)
  %4 = call ptr @memcpy(ptr noundef nonnull %3, ptr noundef %0, i64 noundef 12) #8, !dbg !152
    #dbg_value(i64 1, !148, !DIExpression(), !150)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !155
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !156
  %7 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %6, i64 noundef 12) #8, !dbg !152
    #dbg_value(i64 2, !148, !DIExpression(), !150)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !155
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !156
  %10 = call ptr @memcpy(ptr noundef nonnull %8, ptr noundef nonnull %9, i64 noundef 12) #8, !dbg !152
    #dbg_value(i64 3, !148, !DIExpression(), !150)
    #dbg_value(i64 0, !149, !DIExpression(), !150)
  %11 = load i32, ptr %3, align 16, !dbg !157
  %12 = xor i32 %11, -2128831035, !dbg !160
  %13 = mul i32 %12, 16777619, !dbg !161
    #dbg_value(i32 %13, !147, !DIExpression(), !150)
    #dbg_value(i64 1, !149, !DIExpression(), !150)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !157
  %15 = load i32, ptr %14, align 4, !dbg !157
  %16 = xor i32 %13, %15, !dbg !160
  %17 = mul i32 %16, 16777619, !dbg !162
    #dbg_value(i32 %17, !147, !DIExpression(), !150)
    #dbg_value(i64 2, !149, !DIExpression(), !150)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !157
  %19 = load i32, ptr %18, align 8, !dbg !157
  %20 = xor i32 %17, %19, !dbg !160
  %21 = mul i32 %20, 16777619, !dbg !163
    #dbg_value(i32 %21, !147, !DIExpression(), !150)
    #dbg_value(i64 3, !149, !DIExpression(), !150)
  %22 = load i32, ptr %5, align 4, !dbg !157
  %23 = xor i32 %21, %22, !dbg !160
  %24 = mul i32 %23, 16777619, !dbg !164
    #dbg_value(i32 %24, !147, !DIExpression(), !150)
    #dbg_value(i64 4, !149, !DIExpression(), !150)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !157
  %26 = load i32, ptr %25, align 16, !dbg !157
  %27 = xor i32 %24, %26, !dbg !160
  %28 = mul i32 %27, 16777619, !dbg !165
    #dbg_value(i32 %28, !147, !DIExpression(), !150)
    #dbg_value(i64 5, !149, !DIExpression(), !150)
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !157
  %30 = load i32, ptr %29, align 4, !dbg !157
  %31 = xor i32 %28, %30, !dbg !160
  %32 = mul i32 %31, 16777619, !dbg !166
    #dbg_value(i32 %32, !147, !DIExpression(), !150)
    #dbg_value(i64 6, !149, !DIExpression(), !150)
  %33 = load i32, ptr %8, align 8, !dbg !157
  %34 = xor i32 %32, %33, !dbg !160
  %35 = mul i32 %34, 16777619, !dbg !167
    #dbg_value(i32 %35, !147, !DIExpression(), !150)
    #dbg_value(i64 7, !149, !DIExpression(), !150)
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !157
  %37 = load i32, ptr %36, align 4, !dbg !157
  %38 = xor i32 %35, %37, !dbg !160
  %39 = mul i32 %38, 16777619, !dbg !168
    #dbg_value(i32 %39, !147, !DIExpression(), !150)
    #dbg_value(i64 8, !149, !DIExpression(), !150)
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !157
  %41 = load i32, ptr %40, align 16, !dbg !157
  %42 = xor i32 %39, %41, !dbg !160
  %43 = mul i32 %42, 16777619, !dbg !169
    #dbg_value(i32 %43, !147, !DIExpression(), !150)
    #dbg_value(i64 9, !149, !DIExpression(), !150)
  %44 = lshr i32 %43, 16, !dbg !170
  %45 = xor i32 %44, %43, !dbg !171
    #dbg_value(i32 %45, !133, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_constu, 65532, DW_OP_and, DW_OP_stack_value), !136)
    #dbg_value(i32 %45, !134, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_constu, 65532, DW_OP_and, DW_OP_stack_value), !136)
  %46 = shl i32 %45, 2, !dbg !172
  %47 = and i32 %46, 65532, !dbg !172
  %48 = zext nneg i32 %47 to i64, !dbg !172
    #dbg_value(i64 %48, !134, !DIExpression(), !136)
  %49 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %48, !dbg !174
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 80, !dbg !177
  %51 = load i32, ptr %50, align 16, !dbg !177
  %52 = icmp eq i32 %51, 0, !dbg !178
  br i1 %52, label %65, label %53, !dbg !179

53:                                               ; preds = %2
  %54 = call i32 @memcmp(ptr noundef nonnull %49, ptr noundef nonnull %3, i64 noundef 36) #8, !dbg !180
  %55 = icmp eq i32 %54, 0, !dbg !181
  br i1 %55, label %56, label %65, !dbg !182

56:                                               ; preds = %88, %79, %70, %53
  %57 = phi ptr [ %49, %53 ], [ %71, %70 ], [ %80, %79 ], [ %89, %88 ], !dbg !174
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 80
  %59 = load i32, ptr @pcPreparedStamp, align 4, !dbg !183
  %60 = add i32 %59, 1, !dbg !185
  store i32 %60, ptr @pcPreparedStamp, align 4, !dbg !186
  %61 = getelementptr inbounds nuw i8, ptr %57, i64 76, !dbg !187
  store i32 %60, ptr %61, align 4, !dbg !188
  %62 = getelementptr inbounds nuw i8, ptr %57, i64 36, !dbg !189
  %63 = call ptr @memcpy(ptr noundef %1, ptr noundef nonnull %62, i64 noundef 40) #8, !dbg !190
  %64 = load i32, ptr %58, align 4, !dbg !191
  br label %92, !dbg !192

65:                                               ; preds = %2, %53
    #dbg_value(i64 %48, !134, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !136)
  %66 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %48, !dbg !174
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 164, !dbg !177
  %68 = load i32, ptr %67, align 4, !dbg !177
  %69 = icmp eq i32 %68, 0, !dbg !193
  br i1 %69, label %74, label %70, !dbg !194

70:                                               ; preds = %65
  %71 = getelementptr inbounds nuw i8, ptr %66, i64 84, !dbg !174
  %72 = call i32 @memcmp(ptr noundef nonnull %71, ptr noundef nonnull %3, i64 noundef 36) #8, !dbg !180
  %73 = icmp eq i32 %72, 0, !dbg !195
  br i1 %73, label %56, label %74, !dbg !196

74:                                               ; preds = %70, %65
    #dbg_value(i64 %48, !134, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !136)
  %75 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %48, !dbg !174
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 248, !dbg !177
  %77 = load i32, ptr %76, align 8, !dbg !177
  %78 = icmp eq i32 %77, 0, !dbg !197
  br i1 %78, label %83, label %79, !dbg !198

79:                                               ; preds = %74
  %80 = getelementptr inbounds nuw i8, ptr %75, i64 168, !dbg !174
  %81 = call i32 @memcmp(ptr noundef nonnull %80, ptr noundef nonnull %3, i64 noundef 36) #8, !dbg !180
  %82 = icmp eq i32 %81, 0, !dbg !199
  br i1 %82, label %56, label %83, !dbg !200

83:                                               ; preds = %79, %74
    #dbg_value(i64 %48, !134, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !136)
  %84 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %48, !dbg !174
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 332, !dbg !177
  %86 = load i32, ptr %85, align 4, !dbg !177
  %87 = icmp eq i32 %86, 0, !dbg !201
  br i1 %87, label %92, label %88, !dbg !202

88:                                               ; preds = %83
  %89 = getelementptr inbounds nuw i8, ptr %84, i64 252, !dbg !174
  %90 = call i32 @memcmp(ptr noundef nonnull %89, ptr noundef nonnull %3, i64 noundef 36) #8, !dbg !180
  %91 = icmp eq i32 %90, 0, !dbg !203
  br i1 %91, label %56, label %92, !dbg !204

92:                                               ; preds = %83, %88, %56
  %93 = phi i32 [ %64, %56 ], [ 0, %88 ], [ 0, %83 ], !dbg !136
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !205
  ret i32 %93, !dbg !206
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

declare !dbg !207 dso_local i32 @memcmp(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #2

declare !dbg !214 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nounwind uwtable
define dso_local void @Port_TerrainPreparedPut(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !219 {
  %4 = alloca [9 x i32], align 16, !DIAssignID !231
    #dbg_assign(i1 poison, !226, !DIExpression(), !231, ptr %4, !DIExpression(), !232)
    #dbg_value(ptr %0, !223, !DIExpression(), !232)
    #dbg_value(ptr %1, !224, !DIExpression(), !232)
    #dbg_value(i32 %2, !225, !DIExpression(), !232)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !233
    #dbg_value(ptr %0, !138, !DIExpression(), !234)
    #dbg_value(ptr %4, !146, !DIExpression(), !234)
    #dbg_value(i32 -2128831035, !147, !DIExpression(), !234)
    #dbg_value(i64 0, !148, !DIExpression(), !234)
  %5 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef %0, i64 noundef 12) #8, !dbg !236
    #dbg_value(i64 1, !148, !DIExpression(), !234)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !237
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !238
  %8 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef nonnull %7, i64 noundef 12) #8, !dbg !236
    #dbg_value(i64 2, !148, !DIExpression(), !234)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !237
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !238
  %11 = call ptr @memcpy(ptr noundef nonnull %9, ptr noundef nonnull %10, i64 noundef 12) #8, !dbg !236
    #dbg_value(i64 3, !148, !DIExpression(), !234)
    #dbg_value(i64 0, !149, !DIExpression(), !234)
  %12 = load i32, ptr %4, align 16, !dbg !239
  %13 = xor i32 %12, -2128831035, !dbg !240
  %14 = mul i32 %13, 16777619, !dbg !241
    #dbg_value(i32 %14, !147, !DIExpression(), !234)
    #dbg_value(i64 1, !149, !DIExpression(), !234)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !239
  %16 = load i32, ptr %15, align 4, !dbg !239
  %17 = xor i32 %14, %16, !dbg !240
  %18 = mul i32 %17, 16777619, !dbg !242
    #dbg_value(i32 %18, !147, !DIExpression(), !234)
    #dbg_value(i64 2, !149, !DIExpression(), !234)
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !239
  %20 = load i32, ptr %19, align 8, !dbg !239
  %21 = xor i32 %18, %20, !dbg !240
  %22 = mul i32 %21, 16777619, !dbg !243
    #dbg_value(i32 %22, !147, !DIExpression(), !234)
    #dbg_value(i64 3, !149, !DIExpression(), !234)
  %23 = load i32, ptr %6, align 4, !dbg !239
  %24 = xor i32 %22, %23, !dbg !240
  %25 = mul i32 %24, 16777619, !dbg !244
    #dbg_value(i32 %25, !147, !DIExpression(), !234)
    #dbg_value(i64 4, !149, !DIExpression(), !234)
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !239
  %27 = load i32, ptr %26, align 16, !dbg !239
  %28 = xor i32 %25, %27, !dbg !240
  %29 = mul i32 %28, 16777619, !dbg !245
    #dbg_value(i32 %29, !147, !DIExpression(), !234)
    #dbg_value(i64 5, !149, !DIExpression(), !234)
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !239
  %31 = load i32, ptr %30, align 4, !dbg !239
  %32 = xor i32 %29, %31, !dbg !240
  %33 = mul i32 %32, 16777619, !dbg !246
    #dbg_value(i32 %33, !147, !DIExpression(), !234)
    #dbg_value(i64 6, !149, !DIExpression(), !234)
  %34 = load i32, ptr %9, align 8, !dbg !239
  %35 = xor i32 %33, %34, !dbg !240
  %36 = mul i32 %35, 16777619, !dbg !247
    #dbg_value(i32 %36, !147, !DIExpression(), !234)
    #dbg_value(i64 7, !149, !DIExpression(), !234)
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !239
  %38 = load i32, ptr %37, align 4, !dbg !239
  %39 = xor i32 %36, %38, !dbg !240
  %40 = mul i32 %39, 16777619, !dbg !248
    #dbg_value(i32 %40, !147, !DIExpression(), !234)
    #dbg_value(i64 8, !149, !DIExpression(), !234)
  %41 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !239
  %42 = load i32, ptr %41, align 16, !dbg !239
  %43 = xor i32 %40, %42, !dbg !240
  %44 = mul i32 %43, 16777619, !dbg !249
    #dbg_value(i32 %44, !147, !DIExpression(), !234)
    #dbg_value(i64 9, !149, !DIExpression(), !234)
  %45 = lshr i32 %44, 16, !dbg !250
  %46 = xor i32 %45, %44, !dbg !251
  %47 = shl i32 %46, 2, !dbg !252
  %48 = and i32 %47, 65532, !dbg !252
    #dbg_value(i32 %48, !227, !DIExpression(), !232)
    #dbg_value(i32 -1, !230, !DIExpression(), !232)
    #dbg_value(i32 %48, !229, !DIExpression(), !232)
    #dbg_value(i32 %48, !228, !DIExpression(), !232)
  %49 = shl i32 %46, 2, !dbg !253
  %50 = and i32 %49, 65532, !dbg !253
  %51 = zext nneg i32 %50 to i64, !dbg !253
    #dbg_value(i64 %51, !228, !DIExpression(), !232)
  %52 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %51, !dbg !255
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 80, !dbg !259
  %54 = load i32, ptr %53, align 16, !dbg !259
  %55 = icmp eq i32 %54, 0, !dbg !260
  br i1 %55, label %67, label %56, !dbg !261

56:                                               ; preds = %3
  %57 = call i32 @memcmp(ptr noundef nonnull %52, ptr noundef nonnull %4, i64 noundef 36) #8, !dbg !262
  %58 = icmp eq i32 %57, 0, !dbg !263
  br i1 %58, label %135, label %59, !dbg !264

59:                                               ; preds = %56
  %60 = load i32, ptr %53, align 16, !dbg !265
  %61 = icmp eq i32 %60, 0, !dbg !267
  br i1 %61, label %67, label %62, !dbg !268

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr %52, i64 76, !dbg !269
  %64 = load i32, ptr %63, align 4, !dbg !269
  %65 = icmp eq i32 %64, -1, !dbg !271
  %66 = select i1 %65, i32 %48, i32 %50, !dbg !272
  br label %67, !dbg !272

67:                                               ; preds = %3, %62, %59
  %68 = phi i32 [ %50, %59 ], [ %66, %62 ], [ %50, %3 ], !dbg !232
  %69 = phi i32 [ 0, %59 ], [ %64, %62 ], [ 0, %3 ], !dbg !232
    #dbg_value(i32 %69, !230, !DIExpression(), !232)
    #dbg_value(i32 %68, !229, !DIExpression(), !232)
  %70 = or disjoint i64 %51, 1, !dbg !273
    #dbg_value(i64 %70, !228, !DIExpression(), !232)
  %71 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %70, !dbg !255
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 80, !dbg !259
  %73 = load i32, ptr %72, align 4, !dbg !259
  %74 = icmp eq i32 %73, 0, !dbg !274
  %75 = trunc nuw nsw i64 %70 to i32, !dbg !275
  br i1 %74, label %90, label %76, !dbg !275

76:                                               ; preds = %67
  %77 = call i32 @memcmp(ptr noundef nonnull %71, ptr noundef nonnull %4, i64 noundef 36) #8, !dbg !262
  %78 = icmp eq i32 %77, 0, !dbg !276
  br i1 %78, label %135, label %79, !dbg !277

79:                                               ; preds = %76
  %80 = load i32, ptr %72, align 4, !dbg !265
  %81 = icmp eq i32 %80, 0, !dbg !278
  br i1 %81, label %90, label %82, !dbg !279

82:                                               ; preds = %79
  %83 = icmp eq i32 %69, 0, !dbg !280
  br i1 %83, label %90, label %84, !dbg !281

84:                                               ; preds = %82
  %85 = getelementptr inbounds nuw i8, ptr %71, i64 76, !dbg !269
  %86 = load i32, ptr %85, align 16, !dbg !269
  %87 = icmp ult i32 %86, %69, !dbg !282
  %88 = select i1 %87, i32 %75, i32 %68, !dbg !283
  %89 = call i32 @llvm.umin.i32(i32 %86, i32 %69), !dbg !283
  br label %90, !dbg !283

90:                                               ; preds = %84, %82, %79, %67
  %91 = phi i32 [ %75, %79 ], [ %88, %84 ], [ %68, %82 ], [ %75, %67 ], !dbg !232
  %92 = phi i32 [ 0, %79 ], [ %89, %84 ], [ 0, %82 ], [ 0, %67 ], !dbg !232
    #dbg_value(i32 %92, !230, !DIExpression(), !232)
    #dbg_value(i32 %91, !229, !DIExpression(), !232)
  %93 = or disjoint i64 %51, 2, !dbg !284
    #dbg_value(i64 %93, !228, !DIExpression(), !232)
  %94 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %93, !dbg !255
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 80, !dbg !259
  %96 = load i32, ptr %95, align 8, !dbg !259
  %97 = icmp eq i32 %96, 0, !dbg !285
  %98 = trunc nuw nsw i64 %93 to i32, !dbg !286
  br i1 %97, label %113, label %99, !dbg !286

99:                                               ; preds = %90
  %100 = call i32 @memcmp(ptr noundef nonnull %94, ptr noundef nonnull %4, i64 noundef 36) #8, !dbg !262
  %101 = icmp eq i32 %100, 0, !dbg !287
  br i1 %101, label %135, label %102, !dbg !288

102:                                              ; preds = %99
  %103 = load i32, ptr %95, align 8, !dbg !265
  %104 = icmp eq i32 %103, 0, !dbg !289
  br i1 %104, label %113, label %105, !dbg !290

105:                                              ; preds = %102
  %106 = icmp eq i32 %92, 0, !dbg !291
  br i1 %106, label %113, label %107, !dbg !292

107:                                              ; preds = %105
  %108 = getelementptr inbounds nuw i8, ptr %94, i64 76, !dbg !269
  %109 = load i32, ptr %108, align 4, !dbg !269
  %110 = icmp ult i32 %109, %92, !dbg !293
  %111 = select i1 %110, i32 %98, i32 %91, !dbg !294
  %112 = call i32 @llvm.umin.i32(i32 %109, i32 %92), !dbg !294
  br label %113, !dbg !294

113:                                              ; preds = %107, %105, %102, %90
  %114 = phi i32 [ %98, %102 ], [ %111, %107 ], [ %91, %105 ], [ %98, %90 ], !dbg !232
  %115 = phi i32 [ 0, %102 ], [ %112, %107 ], [ 0, %105 ], [ 0, %90 ], !dbg !232
    #dbg_value(i32 %115, !230, !DIExpression(), !232)
    #dbg_value(i32 %114, !229, !DIExpression(), !232)
  %116 = or disjoint i64 %51, 3, !dbg !295
    #dbg_value(i64 %116, !228, !DIExpression(), !232)
  %117 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %116, !dbg !255
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 80, !dbg !259
  %119 = load i32, ptr %118, align 4, !dbg !259
  %120 = icmp eq i32 %119, 0, !dbg !296
  %121 = trunc nuw nsw i64 %116 to i32, !dbg !297
  br i1 %120, label %135, label %122, !dbg !297

122:                                              ; preds = %113
  %123 = call i32 @memcmp(ptr noundef nonnull %117, ptr noundef nonnull %4, i64 noundef 36) #8, !dbg !262
  %124 = icmp eq i32 %123, 0, !dbg !298
  br i1 %124, label %135, label %125, !dbg !299

125:                                              ; preds = %122
  %126 = load i32, ptr %118, align 4, !dbg !265
  %127 = icmp eq i32 %126, 0, !dbg !300
  br i1 %127, label %135, label %128, !dbg !301

128:                                              ; preds = %125
  %129 = icmp eq i32 %115, 0, !dbg !302
  br i1 %129, label %135, label %130, !dbg !303

130:                                              ; preds = %128
  %131 = getelementptr inbounds nuw i8, ptr %117, i64 76, !dbg !269
  %132 = load i32, ptr %131, align 8, !dbg !269
  %133 = icmp ult i32 %132, %115, !dbg !304
  %134 = select i1 %133, i32 %121, i32 %114, !dbg !305
  br label %135, !dbg !305

135:                                              ; preds = %113, %125, %128, %130, %122, %99, %76, %56
  %136 = phi i32 [ %98, %99 ], [ %50, %56 ], [ %75, %76 ], [ %121, %122 ], [ %121, %125 ], [ %134, %130 ], [ %114, %128 ], [ %121, %113 ], !dbg !232
    #dbg_value(i32 %136, !229, !DIExpression(), !232)
  %137 = zext nneg i32 %136 to i64, !dbg !306
  %138 = getelementptr inbounds nuw %struct.PcPrepared, ptr @pcPrepared, i64 %137, !dbg !306
  %139 = call ptr @memcpy(ptr noundef nonnull %138, ptr noundef nonnull %4, i64 noundef 36) #8, !dbg !307
  %140 = getelementptr inbounds nuw i8, ptr %138, i64 36, !dbg !308
  %141 = call ptr @memcpy(ptr noundef nonnull %140, ptr noundef %1, i64 noundef 40) #8, !dbg !309
  %142 = getelementptr inbounds nuw i8, ptr %138, i64 80, !dbg !310
  store i32 %2, ptr %142, align 4, !dbg !311
  %143 = load i32, ptr @pcPreparedStamp, align 4, !dbg !312
  %144 = add i32 %143, 1, !dbg !313
  store i32 %144, ptr @pcPreparedStamp, align 4, !dbg !314
  %145 = getelementptr inbounds nuw i8, ptr %138, i64 76, !dbg !315
  store i32 %144, ptr %145, align 4, !dbg !316
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !317
  ret void, !dbg !318
}

; Function Attrs: nounwind uwtable
define dso_local void @Port_TerrainReset() local_unnamed_addr #0 !dbg !319 {
  %1 = tail call ptr @memset(ptr noundef nonnull @pcPrepared, i32 noundef 0, i64 noundef 5505024) #8, !dbg !322
  store i32 0, ptr @pcPreparedStamp, align 4, !dbg !325
    #dbg_value(ptr @pcCollisionCache, !326, !DIExpression(), !333)
    #dbg_value(i32 0, !332, !DIExpression(), !333)
  br label %2, !dbg !335

2:                                                ; preds = %2, %0
  %3 = phi i64 [ 0, %0 ], [ %9, %2 ]
    #dbg_value(i64 %3, !332, !DIExpression(), !333)
  %4 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %3, !dbg !337
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 160, !dbg !340
  %6 = load ptr, ptr %5, align 8, !dbg !340
  tail call void @free(ptr noundef %6) #8, !dbg !341
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 168, !dbg !342
  %8 = load ptr, ptr %7, align 8, !dbg !342
  tail call void @free(ptr noundef %8) #8, !dbg !343
  %9 = add nuw nsw i64 %3, 1, !dbg !344
    #dbg_value(i64 %9, !332, !DIExpression(), !333)
  %10 = icmp eq i64 %9, 16384, !dbg !345
  br i1 %10, label %11, label %2, !dbg !346, !llvm.loop !347

11:                                               ; preds = %2
  %12 = tail call ptr @memset(ptr noundef nonnull @pcCollisionCache, i32 noundef 0, i64 noundef 3279912) #8, !dbg !350
  tail call void @Port_TerrainResetLegacy() #8, !dbg !351
  ret void, !dbg !352
}

declare !dbg !353 dso_local void @Port_TerrainResetLegacy() local_unnamed_addr #2

; Function Attrs: nounwind uwtable
define dso_local void @Port_TerrainConfigure(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !354 {
    #dbg_value(i32 %0, !358, !DIExpression(), !360)
    #dbg_value(i32 %1, !359, !DIExpression(), !360)
  %3 = icmp eq i32 %1, 0, !dbg !361
  br i1 %3, label %10, label %4, !dbg !363

4:                                                ; preds = %2
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279904), align 8, !dbg !364
  %6 = icmp eq i32 %5, 0, !dbg !365
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 12), align 4
  %8 = icmp eq i32 %7, %0
  %9 = select i1 %6, i1 true, i1 %8, !dbg !366
  br i1 %9, label %23, label %10, !dbg !366

10:                                               ; preds = %4, %2
  %11 = tail call ptr @memset(ptr noundef nonnull @pcPrepared, i32 noundef 0, i64 noundef 5505024) #8, !dbg !367
  store i32 0, ptr @pcPreparedStamp, align 4, !dbg !370
    #dbg_value(ptr @pcCollisionCache, !326, !DIExpression(), !371)
    #dbg_value(i32 0, !332, !DIExpression(), !371)
  br label %12, !dbg !373

12:                                               ; preds = %12, %10
  %13 = phi i64 [ 0, %10 ], [ %19, %12 ]
    #dbg_value(i64 %13, !332, !DIExpression(), !371)
  %14 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %13, !dbg !374
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 160, !dbg !375
  %16 = load ptr, ptr %15, align 8, !dbg !375
  tail call void @free(ptr noundef %16) #8, !dbg !376
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 168, !dbg !377
  %18 = load ptr, ptr %17, align 8, !dbg !377
  tail call void @free(ptr noundef %18) #8, !dbg !378
  %19 = add nuw nsw i64 %13, 1, !dbg !379
    #dbg_value(i64 %19, !332, !DIExpression(), !371)
  %20 = icmp eq i64 %19, 16384, !dbg !380
  br i1 %20, label %21, label %12, !dbg !381, !llvm.loop !382

21:                                               ; preds = %12
  %22 = tail call ptr @memset(ptr noundef nonnull @pcCollisionCache, i32 noundef 0, i64 noundef 3279912) #8, !dbg !385
  br label %23, !dbg !386

23:                                               ; preds = %21, %4
  tail call void @Port_TerrainConfigureLegacy(i32 noundef %0, i32 noundef %1) #8, !dbg !387
  ret void, !dbg !388
}

declare !dbg !389 dso_local void @Port_TerrainConfigureLegacy(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainRemeshBox(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) local_unnamed_addr #0 !dbg !390 {
  %6 = alloca [4 x float], align 16, !DIAssignID !404
    #dbg_assign(i1 poison, !405, !DIExpression(), !404, ptr %6, !DIExpression(), !449)
  %7 = alloca %struct.TccBuild, align 8, !DIAssignID !451
    #dbg_value(ptr %0, !397, !DIExpression(), !452)
    #dbg_value(ptr %1, !398, !DIExpression(), !452)
    #dbg_value(ptr %2, !399, !DIExpression(), !452)
    #dbg_value(ptr %3, !400, !DIExpression(), !452)
    #dbg_value(ptr %4, !401, !DIExpression(), !452)
    #dbg_assign(i1 poison, !422, !DIExpression(), !451, ptr %7, !DIExpression(), !449)
    #dbg_value(ptr @pcCollisionCache, !411, !DIExpression(), !449)
    #dbg_value(ptr %0, !412, !DIExpression(), !449)
    #dbg_value(ptr %1, !413, !DIExpression(), !449)
    #dbg_value(ptr %2, !414, !DIExpression(), !449)
    #dbg_value(ptr %3, !415, !DIExpression(), !449)
    #dbg_value(ptr %4, !416, !DIExpression(), !449)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !453
    #dbg_value(i32 -1, !418, !DIExpression(), !449)
    #dbg_value(i32 -1, !419, !DIExpression(), !449)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !454
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %7, i8 0, i64 24, i1 false), !dbg !455, !DIAssignID !456
    #dbg_assign(i8 0, !422, !DIExpression(), !456, ptr %7, !DIExpression(), !449)
    #dbg_value(ptr null, !430, !DIExpression(), !449)
    #dbg_value(i32 0, !431, !DIExpression(), !449)
  %8 = icmp eq ptr %0, null, !dbg !457
  br i1 %8, label %662, label %9, !dbg !459

9:                                                ; preds = %5
  %10 = load i32, ptr %0, align 4, !dbg !460
  %11 = icmp eq i32 %10, 0, !dbg !461
  br i1 %11, label %662, label %12, !dbg !462

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !463
  %14 = load i32, ptr %13, align 4, !dbg !463
  %15 = icmp eq i32 %14, 0, !dbg !464
  br i1 %15, label %662, label %16, !dbg !465

16:                                               ; preds = %12
  %17 = icmp eq ptr %2, null, !dbg !466
  br i1 %17, label %18, label %20, !dbg !468

18:                                               ; preds = %16
    #dbg_value(ptr %0, !469, !DIExpression(), !477)
    #dbg_value(ptr %1, !474, !DIExpression(), !477)
    #dbg_value(ptr %3, !475, !DIExpression(), !477)
    #dbg_value(ptr %4, !476, !DIExpression(), !477)
  %19 = tail call fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef nonnull %0, ptr noundef readonly %1, ptr noundef null, ptr noundef %3, ptr noundef %4) #9, !dbg !479
  br label %662, !dbg !480

20:                                               ; preds = %16
    #dbg_value(ptr poison, !481, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !489)
    #dbg_value(ptr poison, !481, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !489)
    #dbg_value(ptr %0, !498, !DIExpression(), !514)
    #dbg_value(ptr %1, !499, !DIExpression(), !514)
  %21 = load float, ptr %1, align 4, !dbg !515
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !516
  %23 = load float, ptr %22, align 4, !dbg !516
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !517
  %25 = load float, ptr %24, align 4, !dbg !517
    #dbg_value(float %23, !518, !DIExpression(), !524)
    #dbg_value(float %25, !523, !DIExpression(), !524)
  %26 = fcmp olt float %23, %25, !dbg !526
  %27 = select i1 %26, float %23, float %25, !dbg !527
    #dbg_value(float %21, !518, !DIExpression(), !528)
    #dbg_value(float %27, !523, !DIExpression(), !528)
  %28 = fcmp olt float %21, %27, !dbg !530
  %29 = select i1 %28, float %21, float %27, !dbg !531
    #dbg_value(float %29, !502, !DIExpression(), !514)
    #dbg_value(float %23, !532, !DIExpression(), !536)
    #dbg_value(float %25, !535, !DIExpression(), !536)
  %30 = fcmp ogt float %23, %25, !dbg !538
  %31 = select i1 %30, float %23, float %25, !dbg !539
    #dbg_value(float %21, !532, !DIExpression(), !540)
    #dbg_value(float %31, !535, !DIExpression(), !540)
  %32 = fcmp ogt float %21, %31, !dbg !542
  %33 = select i1 %32, float %21, float %31, !dbg !543
    #dbg_value(float %33, !503, !DIExpression(), !514)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !544
  %35 = load float, ptr %34, align 4, !dbg !544
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !545
  %37 = load float, ptr %36, align 4, !dbg !545
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !546
  %39 = load float, ptr %38, align 4, !dbg !546
    #dbg_value(float %37, !518, !DIExpression(), !547)
    #dbg_value(float %39, !523, !DIExpression(), !547)
  %40 = fcmp olt float %37, %39, !dbg !549
  %41 = select i1 %40, float %37, float %39, !dbg !550
    #dbg_value(float %35, !518, !DIExpression(), !551)
    #dbg_value(float %41, !523, !DIExpression(), !551)
  %42 = fcmp olt float %35, %41, !dbg !553
  %43 = select i1 %42, float %35, float %41, !dbg !554
    #dbg_value(float %43, !504, !DIExpression(), !514)
    #dbg_value(float %37, !532, !DIExpression(), !555)
    #dbg_value(float %39, !535, !DIExpression(), !555)
  %44 = fcmp ogt float %37, %39, !dbg !557
  %45 = select i1 %44, float %37, float %39, !dbg !558
    #dbg_value(float %35, !532, !DIExpression(), !559)
    #dbg_value(float %45, !535, !DIExpression(), !559)
  %46 = fcmp ogt float %35, %45, !dbg !561
  %47 = select i1 %46, float %35, float %45, !dbg !562
    #dbg_value(float %47, !505, !DIExpression(), !514)
    #dbg_value(i32 0, !500, !DIExpression(), !514)
  %48 = icmp sgt i32 %14, 0, !dbg !563
  br i1 %48, label %49, label %662, !dbg !564

49:                                               ; preds = %20
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 100
  %54 = fsub float %33, %29
  %55 = fsub float %47, %43
  %56 = fcmp ogt float %54, %55
  %57 = select i1 %56, float %54, float %55
  br label %58, !dbg !564

58:                                               ; preds = %124, %49
  %59 = phi i32 [ %14, %49 ], [ %125, %124 ]
  %60 = phi i64 [ 0, %49 ], [ %126, %124 ]
    #dbg_value(i64 %60, !500, !DIExpression(), !514)
  %61 = getelementptr inbounds nuw %struct.TdScar, ptr %50, i64 %60, !dbg !565
    #dbg_value(ptr %61, !506, !DIExpression(), !566)
    #dbg_value(ptr %61, !488, !DIExpression(), !489)
    #dbg_value(ptr undef, !481, !DIExpression(), !489)
  %62 = load float, ptr %61, align 4, !dbg !567
  %63 = getelementptr inbounds nuw i8, ptr %61, i64 12, !dbg !568
  %64 = load float, ptr %63, align 4, !dbg !568
    #dbg_value(float %62, !518, !DIExpression(), !569)
    #dbg_value(float %64, !523, !DIExpression(), !569)
  %65 = fcmp olt float %62, %64, !dbg !571
  %66 = select i1 %65, float %62, float %64, !dbg !572
  %67 = getelementptr inbounds nuw i8, ptr %61, i64 20, !dbg !573
  %68 = load float, ptr %67, align 4, !dbg !573
  %69 = fsub float %66, %68, !dbg !574
    #dbg_value(float %69, !501, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !514)
  %70 = getelementptr inbounds nuw i8, ptr %61, i64 8, !dbg !575
  %71 = load float, ptr %70, align 4, !dbg !575
  %72 = getelementptr inbounds nuw i8, ptr %61, i64 16, !dbg !576
  %73 = load float, ptr %72, align 4, !dbg !576
    #dbg_value(float %71, !518, !DIExpression(), !577)
    #dbg_value(float %73, !523, !DIExpression(), !577)
  %74 = fcmp olt float %71, %73, !dbg !579
  %75 = select i1 %74, float %71, float %73, !dbg !580
  %76 = fsub float %75, %68, !dbg !581
    #dbg_value(float %76, !501, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !514)
    #dbg_value(float %62, !532, !DIExpression(), !582)
    #dbg_value(float %64, !535, !DIExpression(), !582)
  %77 = fcmp ogt float %62, %64, !dbg !584
  %78 = select i1 %77, float %62, float %64, !dbg !585
  %79 = fadd float %68, %78, !dbg !586
    #dbg_value(float %79, !501, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !514)
    #dbg_value(float %71, !532, !DIExpression(), !587)
    #dbg_value(float %73, !535, !DIExpression(), !587)
  %80 = fcmp ogt float %71, %73, !dbg !589
  %81 = select i1 %80, float %71, float %73, !dbg !590
  %82 = fadd float %68, %81, !dbg !591
    #dbg_value(float %82, !501, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !514)
  %83 = fcmp olt float %29, %79, !dbg !592
  %84 = fcmp ogt float %33, %69
  %85 = select i1 %83, i1 %84, i1 false, !dbg !593
  %86 = fcmp olt float %43, %82
  %87 = select i1 %85, i1 %86, i1 false, !dbg !593
  %88 = fcmp ogt float %47, %76
  %89 = select i1 %87, i1 %88, i1 false, !dbg !593
  br i1 %89, label %90, label %124, !dbg !593

90:                                               ; preds = %58
  %91 = load float, ptr %51, align 4, !dbg !594
  %92 = load float, ptr %52, align 4, !dbg !595
  %93 = load float, ptr %53, align 4, !dbg !596
    #dbg_value(float %92, !518, !DIExpression(), !597)
    #dbg_value(float %93, !523, !DIExpression(), !597)
  %94 = fcmp olt float %92, %93, !dbg !599
  %95 = select i1 %94, float %92, float %93, !dbg !600
    #dbg_value(float %91, !518, !DIExpression(), !601)
    #dbg_value(float %95, !523, !DIExpression(), !601)
  %96 = fcmp olt float %91, %95, !dbg !603
  %97 = select i1 %96, float %91, float %95, !dbg !604
    #dbg_value(float %97, !507, !DIExpression(), !605)
    #dbg_value(float %92, !532, !DIExpression(), !606)
    #dbg_value(float %93, !535, !DIExpression(), !606)
  %98 = fcmp ogt float %92, %93, !dbg !608
  %99 = select i1 %98, float %92, float %93, !dbg !609
    #dbg_value(float %91, !532, !DIExpression(), !610)
    #dbg_value(float %99, !535, !DIExpression(), !610)
  %100 = fcmp ogt float %91, %99, !dbg !612
  %101 = select i1 %100, float %91, float %99, !dbg !613
    #dbg_value(float %101, !510, !DIExpression(), !605)
  %102 = getelementptr inbounds nuw i8, ptr %61, i64 28, !dbg !614
  %103 = load float, ptr %102, align 4, !dbg !614
  %104 = tail call float @fabsf(float noundef %103) #8, !dbg !615
  %105 = getelementptr inbounds nuw i8, ptr %61, i64 32, !dbg !616
  %106 = load float, ptr %105, align 4, !dbg !616
  %107 = tail call float @fabsf(float noundef %106) #8, !dbg !617
  %108 = fadd float %104, %107, !dbg !618
  %109 = load float, ptr %67, align 4, !dbg !619
    #dbg_value(float %54, !532, !DIExpression(), !620)
    #dbg_value(float %55, !535, !DIExpression(), !620)
  %110 = fadd float %57, %109, !dbg !622
  %111 = fmul float %108, %110, !dbg !623
  %112 = fmul float %109, 0x3FF3333320000000, !dbg !624
  %113 = fadd float %112, %111, !dbg !625
  %114 = fadd float %113, 8.000000e+00, !dbg !626
    #dbg_value(float %114, !511, !DIExpression(), !605)
  %115 = getelementptr inbounds nuw i8, ptr %61, i64 4, !dbg !627
  %116 = load float, ptr %115, align 4, !dbg !627
  %117 = fsub float %116, %114, !dbg !629
  %118 = fcmp ult float %101, %117, !dbg !630
  %119 = fadd float %116, %114
  %120 = fcmp ugt float %97, %119
  %121 = select i1 %118, i1 true, i1 %120, !dbg !631
  br i1 %121, label %122, label %129, !dbg !631

122:                                              ; preds = %90
  %123 = load i32, ptr %13, align 4, !dbg !632
  br label %124, !dbg !631

124:                                              ; preds = %122, %58
  %125 = phi i32 [ %123, %122 ], [ %59, %58 ], !dbg !632
  %126 = add nuw nsw i64 %60, 1, !dbg !633
    #dbg_value(i64 %126, !500, !DIExpression(), !514)
  %127 = sext i32 %125 to i64, !dbg !634
  %128 = icmp slt i64 %126, %127, !dbg !634
  br i1 %128, label %58, label %662, !dbg !635, !llvm.loop !636

129:                                              ; preds = %90
  %130 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279904), align 8, !dbg !639
  %131 = icmp eq i32 %130, 0, !dbg !641
  br i1 %131, label %135, label %132, !dbg !642

132:                                              ; preds = %129
  %133 = tail call i32 @memcmp(ptr noundef nonnull @pcCollisionCache, ptr noundef nonnull %0, i64 noundef 3088) #8, !dbg !643
  %134 = icmp eq i32 %133, 0, !dbg !644
  br i1 %134, label %147, label %135, !dbg !645

135:                                              ; preds = %132, %129
  br label %136, !dbg !646

136:                                              ; preds = %135, %136
  %137 = phi i64 [ %143, %136 ], [ 0, %135 ]
    #dbg_value(i64 %137, !332, !DIExpression(), !649)
  %138 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %137, !dbg !650
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 160, !dbg !651
  %140 = load ptr, ptr %139, align 8, !dbg !651
  tail call void @free(ptr noundef %140) #8, !dbg !652
  %141 = getelementptr inbounds nuw i8, ptr %138, i64 168, !dbg !653
  %142 = load ptr, ptr %141, align 8, !dbg !653
  tail call void @free(ptr noundef %142) #8, !dbg !654
  %143 = add nuw nsw i64 %137, 1, !dbg !655
    #dbg_value(i64 %143, !332, !DIExpression(), !649)
  %144 = icmp eq i64 %143, 16384, !dbg !656
  br i1 %144, label %145, label %136, !dbg !657, !llvm.loop !658

145:                                              ; preds = %136
  %146 = tail call ptr @memset(ptr noundef nonnull @pcCollisionCache, i32 noundef 0, i64 noundef 3279912) #8, !dbg !660
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(3088) @pcCollisionCache, ptr noundef nonnull align 4 dereferenceable(3088) %0, i64 3088, i1 false), !dbg !661
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279904), align 8, !dbg !662
  br label %147, !dbg !663

147:                                              ; preds = %145, %132
  %148 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i64 noundef 16) #8, !dbg !664
    #dbg_value(ptr %1, !665, !DIExpression(), !677)
    #dbg_value(ptr %6, !670, !DIExpression(), !677)
    #dbg_value(ptr %1, !671, !DIExpression(), !677)
    #dbg_value(i32 -2128831035, !675, !DIExpression(), !677)
    #dbg_value(i32 0, !676, !DIExpression(), !677)
  br label %149, !dbg !679

149:                                              ; preds = %149, %147
  %150 = phi i64 [ 0, %147 ], [ %187, %149 ]
  %151 = phi i32 [ -2128831035, %147 ], [ %186, %149 ]
    #dbg_value(i64 %150, !676, !DIExpression(), !677)
    #dbg_value(i32 %151, !675, !DIExpression(), !677)
  %152 = getelementptr inbounds nuw i8, ptr %1, i64 %150, !dbg !681
  %153 = load i8, ptr %152, align 1, !dbg !681
  %154 = zext i8 %153 to i32, !dbg !681
  %155 = xor i32 %151, %154, !dbg !683
  %156 = mul i32 %155, 16777619, !dbg !684
    #dbg_value(i32 %156, !675, !DIExpression(), !677)
    #dbg_value(i64 %150, !676, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !677)
  %157 = getelementptr inbounds nuw i8, ptr %1, i64 %150, !dbg !681
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 1, !dbg !681
  %159 = load i8, ptr %158, align 1, !dbg !681
  %160 = zext i8 %159 to i32, !dbg !681
  %161 = xor i32 %156, %160, !dbg !683
  %162 = mul i32 %161, 16777619, !dbg !685
    #dbg_value(i32 %162, !675, !DIExpression(), !677)
    #dbg_value(i64 %150, !676, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !677)
  %163 = getelementptr inbounds nuw i8, ptr %1, i64 %150, !dbg !681
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 2, !dbg !681
  %165 = load i8, ptr %164, align 1, !dbg !681
  %166 = zext i8 %165 to i32, !dbg !681
  %167 = xor i32 %162, %166, !dbg !683
  %168 = mul i32 %167, 16777619, !dbg !686
    #dbg_value(i32 %168, !675, !DIExpression(), !677)
    #dbg_value(i64 %150, !676, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !677)
  %169 = getelementptr inbounds nuw i8, ptr %1, i64 %150, !dbg !681
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 3, !dbg !681
  %171 = load i8, ptr %170, align 1, !dbg !681
  %172 = zext i8 %171 to i32, !dbg !681
  %173 = xor i32 %168, %172, !dbg !683
  %174 = mul i32 %173, 16777619, !dbg !687
    #dbg_value(i32 %174, !675, !DIExpression(), !677)
    #dbg_value(i64 %150, !676, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !677)
  %175 = getelementptr inbounds nuw i8, ptr %1, i64 %150, !dbg !681
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 4, !dbg !681
  %177 = load i8, ptr %176, align 1, !dbg !681
  %178 = zext i8 %177 to i32, !dbg !681
  %179 = xor i32 %174, %178, !dbg !683
  %180 = mul i32 %179, 16777619, !dbg !688
    #dbg_value(i32 %180, !675, !DIExpression(), !677)
    #dbg_value(i64 %150, !676, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !677)
  %181 = getelementptr inbounds nuw i8, ptr %1, i64 %150, !dbg !681
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 5, !dbg !681
  %183 = load i8, ptr %182, align 1, !dbg !681
  %184 = zext i8 %183 to i32, !dbg !681
  %185 = xor i32 %180, %184, !dbg !683
  %186 = mul i32 %185, 16777619, !dbg !689
    #dbg_value(i32 %186, !675, !DIExpression(), !677)
  %187 = add nuw nsw i64 %150, 6, !dbg !690
    #dbg_value(i64 %187, !676, !DIExpression(), !677)
  %188 = icmp eq i64 %187, 144, !dbg !691
  br i1 %188, label %189, label %149, !dbg !692, !llvm.loop !693

189:                                              ; preds = %149
    #dbg_value(i64 0, !676, !DIExpression(), !677)
    #dbg_value(i32 %186, !675, !DIExpression(), !677)
  %190 = load i8, ptr %6, align 16, !dbg !696
  %191 = zext i8 %190 to i32, !dbg !696
  %192 = xor i32 %186, %191, !dbg !699
  %193 = mul i32 %192, 16777619, !dbg !700
    #dbg_value(i32 %193, !675, !DIExpression(), !677)
    #dbg_value(i64 1, !676, !DIExpression(), !677)
  %194 = getelementptr inbounds nuw i8, ptr %6, i64 1, !dbg !696
  %195 = load i8, ptr %194, align 1, !dbg !696
  %196 = zext i8 %195 to i32, !dbg !696
  %197 = xor i32 %193, %196, !dbg !699
  %198 = mul i32 %197, 16777619, !dbg !701
    #dbg_value(i32 %198, !675, !DIExpression(), !677)
    #dbg_value(i64 2, !676, !DIExpression(), !677)
  %199 = getelementptr inbounds nuw i8, ptr %6, i64 2, !dbg !696
  %200 = load i8, ptr %199, align 2, !dbg !696
  %201 = zext i8 %200 to i32, !dbg !696
  %202 = xor i32 %198, %201, !dbg !699
  %203 = mul i32 %202, 16777619, !dbg !702
    #dbg_value(i32 %203, !675, !DIExpression(), !677)
    #dbg_value(i64 3, !676, !DIExpression(), !677)
  %204 = getelementptr inbounds nuw i8, ptr %6, i64 3, !dbg !696
  %205 = load i8, ptr %204, align 1, !dbg !696
  %206 = zext i8 %205 to i32, !dbg !696
  %207 = xor i32 %203, %206, !dbg !699
  %208 = mul i32 %207, 16777619, !dbg !703
    #dbg_value(i32 %208, !675, !DIExpression(), !677)
    #dbg_value(i64 4, !676, !DIExpression(), !677)
  %209 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !696
  %210 = load i8, ptr %209, align 4, !dbg !696
  %211 = zext i8 %210 to i32, !dbg !696
  %212 = xor i32 %208, %211, !dbg !699
  %213 = mul i32 %212, 16777619, !dbg !704
    #dbg_value(i32 %213, !675, !DIExpression(), !677)
    #dbg_value(i64 5, !676, !DIExpression(), !677)
  %214 = getelementptr inbounds nuw i8, ptr %6, i64 5, !dbg !696
  %215 = load i8, ptr %214, align 1, !dbg !696
  %216 = zext i8 %215 to i32, !dbg !696
  %217 = xor i32 %213, %216, !dbg !699
  %218 = mul i32 %217, 16777619, !dbg !705
    #dbg_value(i32 %218, !675, !DIExpression(), !677)
    #dbg_value(i64 6, !676, !DIExpression(), !677)
  %219 = getelementptr inbounds nuw i8, ptr %6, i64 6, !dbg !696
  %220 = load i8, ptr %219, align 2, !dbg !696
  %221 = zext i8 %220 to i32, !dbg !696
  %222 = xor i32 %218, %221, !dbg !699
  %223 = mul i32 %222, 16777619, !dbg !706
    #dbg_value(i32 %223, !675, !DIExpression(), !677)
    #dbg_value(i64 7, !676, !DIExpression(), !677)
  %224 = getelementptr inbounds nuw i8, ptr %6, i64 7, !dbg !696
  %225 = load i8, ptr %224, align 1, !dbg !696
  %226 = zext i8 %225 to i32, !dbg !696
  %227 = xor i32 %223, %226, !dbg !699
  %228 = mul i32 %227, 16777619, !dbg !707
    #dbg_value(i32 %228, !675, !DIExpression(), !677)
    #dbg_value(i64 8, !676, !DIExpression(), !677)
  %229 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !696
  %230 = load i8, ptr %229, align 8, !dbg !696
  %231 = zext i8 %230 to i32, !dbg !696
  %232 = xor i32 %228, %231, !dbg !699
  %233 = mul i32 %232, 16777619, !dbg !708
    #dbg_value(i32 %233, !675, !DIExpression(), !677)
    #dbg_value(i64 9, !676, !DIExpression(), !677)
  %234 = getelementptr inbounds nuw i8, ptr %6, i64 9, !dbg !696
  %235 = load i8, ptr %234, align 1, !dbg !696
  %236 = zext i8 %235 to i32, !dbg !696
  %237 = xor i32 %233, %236, !dbg !699
  %238 = mul i32 %237, 16777619, !dbg !709
    #dbg_value(i32 %238, !675, !DIExpression(), !677)
    #dbg_value(i64 10, !676, !DIExpression(), !677)
  %239 = getelementptr inbounds nuw i8, ptr %6, i64 10, !dbg !696
  %240 = load i8, ptr %239, align 2, !dbg !696
  %241 = zext i8 %240 to i32, !dbg !696
  %242 = xor i32 %238, %241, !dbg !699
  %243 = mul i32 %242, 16777619, !dbg !710
    #dbg_value(i32 %243, !675, !DIExpression(), !677)
    #dbg_value(i64 11, !676, !DIExpression(), !677)
  %244 = getelementptr inbounds nuw i8, ptr %6, i64 11, !dbg !696
  %245 = load i8, ptr %244, align 1, !dbg !696
  %246 = zext i8 %245 to i32, !dbg !696
  %247 = xor i32 %243, %246, !dbg !699
  %248 = mul i32 %247, 16777619, !dbg !711
    #dbg_value(i32 %248, !675, !DIExpression(), !677)
    #dbg_value(i64 12, !676, !DIExpression(), !677)
  %249 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !696
  %250 = load i8, ptr %249, align 4, !dbg !696
  %251 = zext i8 %250 to i32, !dbg !696
  %252 = xor i32 %248, %251, !dbg !699
  %253 = mul i32 %252, 16777619, !dbg !712
    #dbg_value(i32 %253, !675, !DIExpression(), !677)
    #dbg_value(i64 13, !676, !DIExpression(), !677)
  %254 = getelementptr inbounds nuw i8, ptr %6, i64 13, !dbg !696
  %255 = load i8, ptr %254, align 1, !dbg !696
  %256 = zext i8 %255 to i32, !dbg !696
  %257 = xor i32 %253, %256, !dbg !699
  %258 = mul i32 %257, 16777619, !dbg !713
    #dbg_value(i32 %258, !675, !DIExpression(), !677)
    #dbg_value(i64 14, !676, !DIExpression(), !677)
  %259 = getelementptr inbounds nuw i8, ptr %6, i64 14, !dbg !696
  %260 = load i8, ptr %259, align 2, !dbg !696
  %261 = zext i8 %260 to i32, !dbg !696
  %262 = xor i32 %258, %261, !dbg !699
  %263 = mul i32 %262, 16777619, !dbg !714
    #dbg_value(i32 %263, !675, !DIExpression(), !677)
    #dbg_value(i64 15, !676, !DIExpression(), !677)
  %264 = getelementptr inbounds nuw i8, ptr %6, i64 15, !dbg !696
  %265 = load i8, ptr %264, align 1, !dbg !696
  %266 = zext i8 %265 to i32, !dbg !696
  %267 = xor i32 %263, %266, !dbg !699
  %268 = mul i32 %267, 16777619, !dbg !715
    #dbg_value(i32 %268, !675, !DIExpression(), !677)
    #dbg_value(i64 16, !676, !DIExpression(), !677)
  %269 = lshr i32 %268, 16, !dbg !716
  %270 = xor i32 %269, %268, !dbg !717
    #dbg_value(i32 %270, !432, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_constu, 16380, DW_OP_and, DW_OP_stack_value), !449)
    #dbg_value(i32 %270, !417, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_constu, 16380, DW_OP_and, DW_OP_stack_value), !449)
    #dbg_value(i32 -1, !418, !DIExpression(), !449)
    #dbg_value(i32 -1, !419, !DIExpression(), !449)
  %271 = shl i32 %270, 2, !dbg !718
  %272 = and i32 %271, 16380, !dbg !718
  %273 = zext nneg i32 %272 to i64, !dbg !718
    #dbg_value(i64 %273, !417, !DIExpression(), !449)
  %274 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %273, !dbg !720
    #dbg_value(ptr %274, !420, !DIExpression(), !449)
  %275 = getelementptr inbounds nuw i8, ptr %274, i64 188, !dbg !723
  %276 = load i32, ptr %275, align 4, !dbg !723
  %277 = icmp eq i32 %276, 0, !dbg !725
  br i1 %277, label %293, label %278, !dbg !726

278:                                              ; preds = %189
  %279 = call i32 @memcmp(ptr noundef nonnull %274, ptr noundef nonnull %1, i64 noundef 144) #8, !dbg !727
  %280 = icmp eq i32 %279, 0, !dbg !728
  br i1 %280, label %281, label %285, !dbg !729

281:                                              ; preds = %278
  %282 = getelementptr inbounds nuw i8, ptr %274, i64 144, !dbg !730
  %283 = call i32 @memcmp(ptr noundef nonnull %282, ptr noundef nonnull %6, i64 noundef 16) #8, !dbg !731
  %284 = icmp eq i32 %283, 0, !dbg !732
  br i1 %284, label %492, label %285, !dbg !733

285:                                              ; preds = %281, %278
  %286 = load i32, ptr %275, align 4, !dbg !734
  %287 = icmp eq i32 %286, 0, !dbg !736
  br i1 %287, label %293, label %288, !dbg !737

288:                                              ; preds = %285
  %289 = getelementptr inbounds nuw i8, ptr %274, i64 184, !dbg !738
  %290 = load i32, ptr %289, align 8, !dbg !738
  %291 = icmp eq i32 %290, -1, !dbg !740
  %292 = select i1 %291, i32 -1, i32 %272, !dbg !741
  br label %293, !dbg !741

293:                                              ; preds = %288, %285, %189
  %294 = phi i32 [ 0, %285 ], [ %290, %288 ], [ 0, %189 ], !dbg !449
  %295 = phi i32 [ %272, %285 ], [ %292, %288 ], [ %272, %189 ], !dbg !449
    #dbg_value(i32 %295, !418, !DIExpression(), !449)
    #dbg_value(i32 %294, !419, !DIExpression(), !449)
  %296 = or disjoint i64 %273, 1, !dbg !742
    #dbg_value(i64 %296, !417, !DIExpression(), !449)
  %297 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %296, !dbg !743
    #dbg_value(ptr %297, !420, !DIExpression(), !449)
  %298 = getelementptr inbounds nuw i8, ptr %297, i64 188, !dbg !723
  %299 = load i32, ptr %298, align 4, !dbg !723
  %300 = icmp eq i32 %299, 0, !dbg !744
  %301 = trunc nuw nsw i64 %296 to i32, !dbg !745
  br i1 %300, label %320, label %302, !dbg !745

302:                                              ; preds = %293
  %303 = call i32 @memcmp(ptr noundef nonnull %297, ptr noundef nonnull %1, i64 noundef 144) #8, !dbg !727
  %304 = icmp eq i32 %303, 0, !dbg !746
  br i1 %304, label %305, label %309, !dbg !747

305:                                              ; preds = %302
  %306 = getelementptr inbounds nuw i8, ptr %297, i64 144, !dbg !730
  %307 = call i32 @memcmp(ptr noundef nonnull %306, ptr noundef nonnull %6, i64 noundef 16) #8, !dbg !731
  %308 = icmp eq i32 %307, 0, !dbg !748
  br i1 %308, label %492, label %309, !dbg !749

309:                                              ; preds = %305, %302
  %310 = load i32, ptr %298, align 4, !dbg !734
  %311 = icmp eq i32 %310, 0, !dbg !750
  br i1 %311, label %320, label %312, !dbg !751

312:                                              ; preds = %309
  %313 = icmp eq i32 %294, 0, !dbg !752
  br i1 %313, label %320, label %314, !dbg !753

314:                                              ; preds = %312
  %315 = getelementptr inbounds nuw i8, ptr %297, i64 184, !dbg !738
  %316 = load i32, ptr %315, align 8, !dbg !738
  %317 = icmp ult i32 %316, %294, !dbg !754
  %318 = call i32 @llvm.umin.i32(i32 %316, i32 %294), !dbg !755
  %319 = select i1 %317, i32 %301, i32 %295, !dbg !755
  br label %320, !dbg !755

320:                                              ; preds = %314, %312, %309, %293
  %321 = phi i32 [ 0, %309 ], [ %318, %314 ], [ 0, %312 ], [ 0, %293 ], !dbg !449
  %322 = phi i32 [ %301, %309 ], [ %319, %314 ], [ %295, %312 ], [ %301, %293 ], !dbg !449
    #dbg_value(i32 %322, !418, !DIExpression(), !449)
    #dbg_value(i32 %321, !419, !DIExpression(), !449)
  %323 = or disjoint i64 %273, 2, !dbg !756
    #dbg_value(i64 %323, !417, !DIExpression(), !449)
  %324 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %323, !dbg !757
    #dbg_value(ptr %324, !420, !DIExpression(), !449)
  %325 = getelementptr inbounds nuw i8, ptr %324, i64 188, !dbg !723
  %326 = load i32, ptr %325, align 4, !dbg !723
  %327 = icmp eq i32 %326, 0, !dbg !758
  %328 = trunc nuw nsw i64 %323 to i32, !dbg !759
  br i1 %327, label %347, label %329, !dbg !759

329:                                              ; preds = %320
  %330 = call i32 @memcmp(ptr noundef nonnull %324, ptr noundef nonnull %1, i64 noundef 144) #8, !dbg !727
  %331 = icmp eq i32 %330, 0, !dbg !760
  br i1 %331, label %332, label %336, !dbg !761

332:                                              ; preds = %329
  %333 = getelementptr inbounds nuw i8, ptr %324, i64 144, !dbg !730
  %334 = call i32 @memcmp(ptr noundef nonnull %333, ptr noundef nonnull %6, i64 noundef 16) #8, !dbg !731
  %335 = icmp eq i32 %334, 0, !dbg !762
  br i1 %335, label %492, label %336, !dbg !763

336:                                              ; preds = %332, %329
  %337 = load i32, ptr %325, align 4, !dbg !734
  %338 = icmp eq i32 %337, 0, !dbg !764
  br i1 %338, label %347, label %339, !dbg !765

339:                                              ; preds = %336
  %340 = icmp eq i32 %321, 0, !dbg !766
  br i1 %340, label %347, label %341, !dbg !767

341:                                              ; preds = %339
  %342 = getelementptr inbounds nuw i8, ptr %324, i64 184, !dbg !738
  %343 = load i32, ptr %342, align 8, !dbg !738
  %344 = icmp ult i32 %343, %321, !dbg !768
  %345 = call i32 @llvm.umin.i32(i32 %343, i32 %321), !dbg !769
  %346 = select i1 %344, i32 %328, i32 %322, !dbg !769
  br label %347, !dbg !769

347:                                              ; preds = %341, %339, %336, %320
  %348 = phi i32 [ 0, %336 ], [ %345, %341 ], [ 0, %339 ], [ 0, %320 ], !dbg !449
  %349 = phi i32 [ %328, %336 ], [ %346, %341 ], [ %322, %339 ], [ %328, %320 ], !dbg !449
    #dbg_value(i32 %349, !418, !DIExpression(), !449)
    #dbg_value(i32 %348, !419, !DIExpression(), !449)
  %350 = or disjoint i64 %273, 3, !dbg !770
    #dbg_value(i64 %350, !417, !DIExpression(), !449)
  %351 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %350, !dbg !771
    #dbg_value(ptr %351, !420, !DIExpression(), !449)
  %352 = getelementptr inbounds nuw i8, ptr %351, i64 188, !dbg !723
  %353 = load i32, ptr %352, align 4, !dbg !723
  %354 = icmp eq i32 %353, 0, !dbg !772
  %355 = trunc nuw nsw i64 %350 to i32, !dbg !773
  br i1 %354, label %373, label %356, !dbg !773

356:                                              ; preds = %347
  %357 = call i32 @memcmp(ptr noundef nonnull %351, ptr noundef nonnull %1, i64 noundef 144) #8, !dbg !727
  %358 = icmp eq i32 %357, 0, !dbg !774
  br i1 %358, label %359, label %363, !dbg !775

359:                                              ; preds = %356
  %360 = getelementptr inbounds nuw i8, ptr %351, i64 144, !dbg !730
  %361 = call i32 @memcmp(ptr noundef nonnull %360, ptr noundef nonnull %6, i64 noundef 16) #8, !dbg !731
  %362 = icmp eq i32 %361, 0, !dbg !776
  br i1 %362, label %492, label %363, !dbg !777

363:                                              ; preds = %359, %356
  %364 = load i32, ptr %352, align 4, !dbg !734
  %365 = icmp eq i32 %364, 0, !dbg !778
  br i1 %365, label %373, label %366, !dbg !779

366:                                              ; preds = %363
  %367 = icmp eq i32 %348, 0, !dbg !780
  br i1 %367, label %373, label %368, !dbg !781

368:                                              ; preds = %366
  %369 = getelementptr inbounds nuw i8, ptr %351, i64 184, !dbg !738
  %370 = load i32, ptr %369, align 8, !dbg !738
  %371 = icmp ult i32 %370, %348, !dbg !782
  %372 = select i1 %371, i32 %355, i32 %349, !dbg !783
  br label %373, !dbg !783

373:                                              ; preds = %368, %366, %363, %347
  %374 = phi i32 [ %355, %363 ], [ %372, %368 ], [ %349, %366 ], [ %355, %347 ], !dbg !449
    #dbg_value(i32 %374, !418, !DIExpression(), !449)
    #dbg_value(i32 poison, !419, !DIExpression(), !449)
    #dbg_value(i64 %273, !417, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !449)
  %375 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279896), align 8, !dbg !784
  %376 = add i32 %375, 1, !dbg !785
  store i32 %376, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279896), align 8, !dbg !786
    #dbg_value(ptr %0, !469, !DIExpression(), !787)
    #dbg_value(ptr %1, !474, !DIExpression(), !787)
    #dbg_value(ptr @tcc_collect, !475, !DIExpression(), !787)
    #dbg_value(ptr %7, !476, !DIExpression(), !787)
  %377 = call fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef nonnull %0, ptr noundef nonnull readonly %1, ptr noundef null, ptr noundef nonnull @tcc_collect, ptr noundef nonnull %7) #9, !dbg !789
    #dbg_value(i32 %377, !417, !DIExpression(), !449)
  %378 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !790
  %379 = load i32, ptr %378, align 8, !dbg !790
  %380 = icmp eq i32 %379, 0, !dbg !792
  br i1 %380, label %384, label %381, !dbg !793

381:                                              ; preds = %373
  %382 = load ptr, ptr %7, align 8, !dbg !794
  call void @free(ptr noundef %382) #8, !dbg !796
    #dbg_value(ptr %0, !797, !DIExpression(), !806)
    #dbg_value(ptr %1, !802, !DIExpression(), !806)
    #dbg_value(ptr %2, !803, !DIExpression(), !806)
    #dbg_value(ptr %3, !804, !DIExpression(), !806)
    #dbg_value(ptr %4, !805, !DIExpression(), !806)
  %383 = call fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef nonnull %0, ptr noundef nonnull readonly %1, ptr noundef nonnull %2, ptr noundef %3, ptr noundef %4) #9, !dbg !808
  br label %662, !dbg !809

384:                                              ; preds = %373
  %385 = icmp eq i32 %377, 0, !dbg !810
  %386 = load ptr, ptr %7, align 8, !dbg !449
  br i1 %385, label %387, label %388, !dbg !812

387:                                              ; preds = %384
  call void @free(ptr noundef %386) #8, !dbg !813
  br label %662, !dbg !815

388:                                              ; preds = %384
  %389 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !816
  %390 = load i32, ptr %389, align 8, !dbg !816
  %391 = call fastcc ptr @tcc_make_bounds(ptr noundef %386, i32 noundef %390) #9, !dbg !817
    #dbg_value(ptr %391, !430, !DIExpression(), !449)
  %392 = icmp eq ptr %391, null, !dbg !818
  br i1 %392, label %399, label %393, !dbg !820

393:                                              ; preds = %388
  %394 = load i32, ptr %389, align 8, !dbg !821
  %395 = add i32 %394, 15, !dbg !822
  %396 = shl i32 %394, 4, !dbg !823
  %397 = add i32 %395, %396, !dbg !823
  %398 = and i32 %397, -16, !dbg !823
    #dbg_value(i32 %398, !431, !DIExpression(), !449)
  br label %399, !dbg !824

399:                                              ; preds = %393, %388
  %400 = phi i32 [ %398, %393 ], [ 0, %388 ], !dbg !449
    #dbg_value(i32 %400, !431, !DIExpression(), !449)
  %401 = sext i32 %374 to i64, !dbg !825
  %402 = getelementptr inbounds %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %401, !dbg !826
    #dbg_value(ptr %402, !420, !DIExpression(), !449)
  %403 = getelementptr inbounds nuw i8, ptr %402, i64 180, !dbg !827
  %404 = load i32, ptr %403, align 4, !dbg !827
  %405 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279888), align 8, !dbg !828
  %406 = sub i32 %405, %404, !dbg !829
  store i32 %406, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279888), align 8, !dbg !830
  %407 = getelementptr inbounds nuw i8, ptr %402, i64 160, !dbg !831
  %408 = load ptr, ptr %407, align 8, !dbg !831
  call void @free(ptr noundef %408) #8, !dbg !832
  %409 = getelementptr inbounds nuw i8, ptr %402, i64 168, !dbg !833
  %410 = load ptr, ptr %409, align 8, !dbg !833
  call void @free(ptr noundef %410) #8, !dbg !834
  %411 = call ptr @memset(ptr noundef nonnull %402, i32 noundef 0, i64 noundef 200) #8, !dbg !835
  %412 = getelementptr inbounds nuw i8, ptr %7, i64 12
  %413 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279888), align 8, !dbg !836
  %414 = load i32, ptr %412, align 4, !dbg !837
  %415 = mul i32 %414, 144, !dbg !838
  %416 = add i32 %413, %400, !dbg !839
  %417 = add i32 %416, %415, !dbg !840
  %418 = icmp ugt i32 %417, 134217728, !dbg !841
  br i1 %418, label %419, label %475, !dbg !842

419:                                              ; preds = %399, %458
  %420 = phi i32 [ %469, %458 ], [ %413, %399 ]
    #dbg_value(i32 0, !436, !DIExpression(), !843)
    #dbg_value(i32 -1, !435, !DIExpression(), !843)
    #dbg_value(i32 -1, !433, !DIExpression(), !843)
  br label %421, !dbg !844

421:                                              ; preds = %451, %419
  %422 = phi i64 [ 0, %419 ], [ %454, %451 ]
  %423 = phi i32 [ -1, %419 ], [ %453, %451 ]
  %424 = phi i32 [ -1, %419 ], [ %452, %451 ]
    #dbg_value(i64 %422, !436, !DIExpression(), !843)
    #dbg_value(i32 %423, !435, !DIExpression(), !843)
    #dbg_value(i32 %424, !433, !DIExpression(), !843)
  %425 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %422, !dbg !846
  %426 = getelementptr inbounds nuw i8, ptr %425, i64 188, !dbg !849
  %427 = load i32, ptr %426, align 4, !dbg !849
  %428 = icmp eq i32 %427, 0, !dbg !850
  br i1 %428, label %436, label %429, !dbg !851

429:                                              ; preds = %421
  %430 = getelementptr inbounds nuw i8, ptr %425, i64 184, !dbg !852
  %431 = load i32, ptr %430, align 8, !dbg !852
  %432 = icmp ult i32 %431, %424, !dbg !853
  %433 = call i32 @llvm.umin.i32(i32 %431, i32 %424), !dbg !854
  %434 = trunc nuw nsw i64 %422 to i32, !dbg !854
  %435 = select i1 %432, i32 %434, i32 %423, !dbg !854
  br label %436, !dbg !854

436:                                              ; preds = %429, %421
  %437 = phi i32 [ %424, %421 ], [ %433, %429 ], !dbg !855
  %438 = phi i32 [ %423, %421 ], [ %435, %429 ], !dbg !856
    #dbg_value(i32 %438, !435, !DIExpression(), !843)
    #dbg_value(i32 %437, !433, !DIExpression(), !843)
  %439 = or disjoint i64 %422, 1, !dbg !857
    #dbg_value(i64 %439, !436, !DIExpression(), !843)
  %440 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %439, !dbg !846
  %441 = getelementptr inbounds nuw i8, ptr %440, i64 188, !dbg !849
  %442 = load i32, ptr %441, align 4, !dbg !849
  %443 = icmp eq i32 %442, 0, !dbg !858
  br i1 %443, label %451, label %444, !dbg !859

444:                                              ; preds = %436
  %445 = getelementptr inbounds nuw i8, ptr %440, i64 184, !dbg !852
  %446 = load i32, ptr %445, align 8, !dbg !852
  %447 = icmp ult i32 %446, %437, !dbg !860
  %448 = call i32 @llvm.umin.i32(i32 %446, i32 %437), !dbg !861
  %449 = trunc nuw nsw i64 %439 to i32, !dbg !861
  %450 = select i1 %447, i32 %449, i32 %438, !dbg !861
  br label %451, !dbg !861

451:                                              ; preds = %444, %436
  %452 = phi i32 [ %437, %436 ], [ %448, %444 ], !dbg !862
  %453 = phi i32 [ %438, %436 ], [ %450, %444 ], !dbg !863
    #dbg_value(i32 %453, !435, !DIExpression(), !843)
    #dbg_value(i32 %452, !433, !DIExpression(), !843)
  %454 = add nuw nsw i64 %422, 2, !dbg !864
    #dbg_value(i64 %454, !436, !DIExpression(), !843)
  %455 = icmp eq i64 %454, 16384, !dbg !865
  br i1 %455, label %456, label %421, !dbg !866, !llvm.loop !867

456:                                              ; preds = %451
  %457 = icmp slt i32 %453, 0, !dbg !870
  br i1 %457, label %475, label %458, !dbg !872

458:                                              ; preds = %456
  %459 = zext nneg i32 %453 to i64, !dbg !873
  %460 = getelementptr inbounds nuw %struct.TccEntry, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3088), i64 %459, !dbg !874
    #dbg_value(ptr %460, !437, !DIExpression(), !843)
  %461 = getelementptr inbounds nuw i8, ptr %460, i64 180, !dbg !875
  %462 = load i32, ptr %461, align 4, !dbg !875
  %463 = sub i32 %420, %462, !dbg !876
  store i32 %463, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279888), align 8, !dbg !877
  %464 = getelementptr inbounds nuw i8, ptr %460, i64 160, !dbg !878
  %465 = load ptr, ptr %464, align 8, !dbg !878
  call void @free(ptr noundef %465) #8, !dbg !879
  %466 = getelementptr inbounds nuw i8, ptr %460, i64 168, !dbg !880
  %467 = load ptr, ptr %466, align 8, !dbg !880
  call void @free(ptr noundef %467) #8, !dbg !881
  %468 = call ptr @memset(ptr noundef nonnull %460, i32 noundef 0, i64 noundef 200) #8, !dbg !882
  %469 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279888), align 8, !dbg !836
  %470 = load i32, ptr %412, align 4, !dbg !837
  %471 = mul i32 %470, 144, !dbg !838
  %472 = add i32 %469, %400, !dbg !839
  %473 = add i32 %472, %471, !dbg !840
  %474 = icmp ugt i32 %473, 134217728, !dbg !883
  br i1 %474, label %419, label %475, !dbg !884

475:                                              ; preds = %458, %456, %399
  %476 = call ptr @memcpy(ptr noundef nonnull %402, ptr noundef nonnull %1, i64 noundef 144) #8, !dbg !885
  %477 = getelementptr inbounds nuw i8, ptr %402, i64 144, !dbg !886
  %478 = call ptr @memcpy(ptr noundef nonnull %477, ptr noundef nonnull %6, i64 noundef 16) #8, !dbg !887
  %479 = load ptr, ptr %7, align 8, !dbg !888
  store ptr %479, ptr %407, align 8, !dbg !889
  %480 = load i32, ptr %389, align 8, !dbg !890
  %481 = getelementptr inbounds nuw i8, ptr %402, i64 176, !dbg !891
  store i32 %480, ptr %481, align 8, !dbg !892
  store ptr %391, ptr %409, align 8, !dbg !893
  %482 = load i32, ptr %412, align 4, !dbg !894
  %483 = mul i32 %482, 144, !dbg !895
  %484 = add i32 %483, %400, !dbg !896
  store i32 %484, ptr %403, align 4, !dbg !897
  %485 = getelementptr inbounds nuw i8, ptr %402, i64 192, !dbg !898
  store i32 1, ptr %485, align 8, !dbg !899
  %486 = getelementptr inbounds nuw i8, ptr %402, i64 188, !dbg !900
  store i32 1, ptr %486, align 4, !dbg !901
  %487 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279892), align 4, !dbg !902
  %488 = add i32 %487, 1, !dbg !903
  store i32 %488, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279892), align 4, !dbg !904
  %489 = getelementptr inbounds nuw i8, ptr %402, i64 184, !dbg !905
  store i32 %488, ptr %489, align 8, !dbg !906
  %490 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279888), align 8, !dbg !907
  %491 = add i32 %490, %484, !dbg !908
  store i32 %491, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279888), align 8, !dbg !909
    #dbg_value(ptr %402, !420, !DIExpression(), !449)
    #dbg_label(!438, !910)
  br label %507, !dbg !911

492:                                              ; preds = %359, %332, %305, %281
  %493 = phi ptr [ %274, %281 ], [ %297, %305 ], [ %324, %332 ], [ %351, %359 ], !dbg !720
  %494 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279900), align 4, !dbg !912
  %495 = add i32 %494, 1, !dbg !914
  store i32 %495, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279900), align 4, !dbg !915
  %496 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279892), align 4, !dbg !916
  %497 = add i32 %496, 1, !dbg !917
  store i32 %497, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279892), align 4, !dbg !918
  %498 = getelementptr inbounds nuw i8, ptr %493, i64 184, !dbg !919
  store i32 %497, ptr %498, align 8, !dbg !920
  %499 = getelementptr inbounds nuw i8, ptr %493, i64 192
  %500 = load i32, ptr %499, align 8, !dbg !921
  %501 = icmp eq i32 %500, 0, !dbg !922
    #dbg_value(ptr %493, !420, !DIExpression(), !449)
    #dbg_label(!438, !910)
  br i1 %501, label %659, label %502, !dbg !911

502:                                              ; preds = %492
  %503 = getelementptr inbounds nuw i8, ptr %493, i64 168
  %504 = load ptr, ptr %503, align 8, !dbg !923
  %505 = getelementptr inbounds nuw i8, ptr %493, i64 176
  %506 = load i32, ptr %505, align 8, !dbg !924
  br label %507, !dbg !911

507:                                              ; preds = %502, %475
  %508 = phi i32 [ %480, %475 ], [ %506, %502 ], !dbg !924
  %509 = phi ptr [ %391, %475 ], [ %504, %502 ], !dbg !923
  %510 = phi ptr [ %485, %475 ], [ %499, %502 ]
  %511 = phi ptr [ %402, %475 ], [ %493, %502 ]
  %512 = getelementptr inbounds nuw i8, ptr %511, i64 168, !dbg !923
  %513 = icmp eq ptr %509, null, !dbg !925
  %514 = getelementptr inbounds nuw i8, ptr %511, i64 176
  br i1 %513, label %522, label %515, !dbg !926

515:                                              ; preds = %507
    #dbg_value(i32 0, !439, !DIExpression(), !927)
  %516 = icmp eq i32 %508, 0, !dbg !928
  br i1 %516, label %659, label %517, !dbg !931

517:                                              ; preds = %515
  %518 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %519 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %520 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %521 = getelementptr inbounds nuw i8, ptr %511, i64 160
  br label %529, !dbg !931

522:                                              ; preds = %507
    #dbg_value(i32 0, !417, !DIExpression(), !449)
  %523 = icmp sgt i32 %508, 0, !dbg !932
  br i1 %523, label %524, label %659, !dbg !933

524:                                              ; preds = %522
  %525 = getelementptr inbounds nuw i8, ptr %511, i64 160
  %526 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %527 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %528 = getelementptr inbounds nuw i8, ptr %2, i64 4
  br label %608, !dbg !933

529:                                              ; preds = %604, %517
  %530 = phi i32 [ %508, %517 ], [ %605, %604 ]
  %531 = phi i32 [ 0, %517 ], [ %606, %604 ]
  %532 = zext i32 %531 to i64, !dbg !934
    #dbg_value(i32 %531, !439, !DIExpression(), !927)
  %533 = load ptr, ptr %512, align 8, !dbg !934
  %534 = lshr exact i32 %531, 4, !dbg !937
  %535 = add i32 %534, %530, !dbg !938
  %536 = shl i32 %535, 2, !dbg !939
  %537 = zext i32 %536 to i64, !dbg !940
  %538 = getelementptr inbounds nuw float, ptr %533, i64 %537, !dbg !940
    #dbg_value(ptr %538, !941, !DIExpression(), !947)
    #dbg_value(ptr %2, !946, !DIExpression(), !947)
  %539 = load float, ptr %538, align 4, !dbg !949
  %540 = load float, ptr %518, align 4, !dbg !950
  %541 = fcmp ugt float %539, %540, !dbg !951
  br i1 %541, label %604, label %542, !dbg !952

542:                                              ; preds = %529
  %543 = getelementptr inbounds nuw i8, ptr %538, i64 8, !dbg !953
  %544 = load float, ptr %543, align 4, !dbg !953
  %545 = load float, ptr %2, align 4, !dbg !954
  %546 = fcmp ult float %544, %545, !dbg !955
  br i1 %546, label %604, label %547, !dbg !956

547:                                              ; preds = %542
  %548 = getelementptr inbounds nuw i8, ptr %538, i64 4, !dbg !957
  %549 = load float, ptr %548, align 4, !dbg !957
  %550 = load float, ptr %519, align 4, !dbg !958
  %551 = fcmp ugt float %549, %550, !dbg !959
  br i1 %551, label %604, label %552, !dbg !960

552:                                              ; preds = %547
  %553 = getelementptr inbounds nuw i8, ptr %538, i64 12, !dbg !961
  %554 = load float, ptr %553, align 4, !dbg !961
  %555 = load float, ptr %520, align 4, !dbg !962
  %556 = fcmp ult float %554, %555, !dbg !963
  br i1 %556, label %604, label %557, !dbg !964

557:                                              ; preds = %552
    #dbg_value(i32 %531, !444, !DIExpression(), !927)
  %558 = icmp ult i32 %531, %530, !dbg !965
  %559 = icmp ne i32 %531, -16, !dbg !968
  %560 = and i1 %559, %558, !dbg !968
  br i1 %560, label %561, label %604, !dbg !969

561:                                              ; preds = %557
  %562 = add i32 %531, 16
  %563 = zext i32 %562 to i64, !dbg !970
  br label %564, !dbg !970

564:                                              ; preds = %596, %561
  %565 = phi i32 [ %530, %561 ], [ %597, %596 ]
  %566 = phi i32 [ %530, %561 ], [ %598, %596 ]
  %567 = phi i64 [ %532, %561 ], [ %599, %596 ]
    #dbg_value(i64 %567, !444, !DIExpression(), !927)
  %568 = load ptr, ptr %512, align 8, !dbg !971
  %569 = shl nuw nsw i64 %567, 2, !dbg !973
  %570 = and i64 %569, 4294967292, !dbg !974
  %571 = getelementptr inbounds nuw float, ptr %568, i64 %570, !dbg !974
    #dbg_value(ptr %571, !941, !DIExpression(), !975)
    #dbg_value(ptr %2, !946, !DIExpression(), !975)
  %572 = load float, ptr %571, align 4, !dbg !977
  %573 = load float, ptr %518, align 4, !dbg !978
  %574 = fcmp ugt float %572, %573, !dbg !979
  br i1 %574, label %596, label %575, !dbg !980

575:                                              ; preds = %564
  %576 = getelementptr inbounds nuw i8, ptr %571, i64 8, !dbg !981
  %577 = load float, ptr %576, align 4, !dbg !981
  %578 = load float, ptr %2, align 4, !dbg !982
  %579 = fcmp ult float %577, %578, !dbg !983
  br i1 %579, label %596, label %580, !dbg !984

580:                                              ; preds = %575
  %581 = getelementptr inbounds nuw i8, ptr %571, i64 4, !dbg !985
  %582 = load float, ptr %581, align 4, !dbg !985
  %583 = load float, ptr %519, align 4, !dbg !986
  %584 = fcmp ugt float %582, %583, !dbg !987
  br i1 %584, label %596, label %585, !dbg !988

585:                                              ; preds = %580
  %586 = getelementptr inbounds nuw i8, ptr %571, i64 12, !dbg !989
  %587 = load float, ptr %586, align 4, !dbg !989
  %588 = load float, ptr %520, align 4, !dbg !990
  %589 = fcmp ult float %587, %588, !dbg !991
  br i1 %589, label %596, label %590, !dbg !992

590:                                              ; preds = %585
  %591 = load ptr, ptr %521, align 8, !dbg !993
  %592 = mul nuw nsw i64 %567, 36, !dbg !994
  %593 = and i64 %592, 4294967292, !dbg !995
  %594 = getelementptr inbounds nuw float, ptr %591, i64 %593, !dbg !995
  call void %3(ptr noundef %594, ptr noundef %4) #8, !dbg !996
  %595 = load i32, ptr %514, align 8, !dbg !997
  br label %596, !dbg !996

596:                                              ; preds = %590, %585, %580, %575, %564
  %597 = phi i32 [ %565, %564 ], [ %565, %575 ], [ %565, %580 ], [ %565, %585 ], [ %595, %590 ]
  %598 = phi i32 [ %566, %564 ], [ %566, %575 ], [ %566, %580 ], [ %566, %585 ], [ %595, %590 ], !dbg !997
  %599 = add nuw nsw i64 %567, 1, !dbg !998
    #dbg_value(i64 %599, !444, !DIExpression(), !927)
  %600 = zext i32 %598 to i64, !dbg !999
  %601 = icmp samesign ult i64 %599, %600, !dbg !999
  %602 = icmp samesign ult i64 %599, %563, !dbg !1000
  %603 = and i1 %602, %601, !dbg !1000
  br i1 %603, label %564, label %604, !dbg !1001, !llvm.loop !1002

604:                                              ; preds = %596, %557, %552, %547, %542, %529
  %605 = phi i32 [ %530, %552 ], [ %530, %557 ], [ %530, %529 ], [ %530, %542 ], [ %530, %547 ], [ %597, %596 ], !dbg !1004
  %606 = add i32 %531, 16, !dbg !1005
    #dbg_value(i32 %606, !439, !DIExpression(), !927)
  %607 = icmp ult i32 %606, %605, !dbg !1006
  br i1 %607, label %529, label %659, !dbg !1007, !llvm.loop !1008

608:                                              ; preds = %654, %524
  %609 = phi i32 [ %508, %524 ], [ %655, %654 ]
  %610 = phi i64 [ 0, %524 ], [ %656, %654 ]
    #dbg_value(i64 %610, !417, !DIExpression(), !449)
  %611 = load ptr, ptr %525, align 8, !dbg !1011
  %612 = mul nuw nsw i64 %610, 144, !dbg !1012
  %613 = getelementptr inbounds nuw i8, ptr %611, i64 %612, !dbg !1012
    #dbg_value(ptr %613, !445, !DIExpression(), !1013)
    #dbg_value(ptr %613, !1014, !DIExpression(), !1018)
    #dbg_value(ptr %2, !1017, !DIExpression(), !1018)
  %614 = load float, ptr %613, align 4, !dbg !1021
  %615 = getelementptr inbounds nuw i8, ptr %613, i64 48, !dbg !1022
  %616 = load float, ptr %615, align 4, !dbg !1022
  %617 = getelementptr inbounds nuw i8, ptr %613, i64 96, !dbg !1023
  %618 = load float, ptr %617, align 4, !dbg !1023
    #dbg_value(float %616, !518, !DIExpression(), !1024)
    #dbg_value(float %618, !523, !DIExpression(), !1024)
  %619 = fcmp olt float %616, %618, !dbg !1026
  %620 = select i1 %619, float %616, float %618, !dbg !1027
    #dbg_value(float %614, !518, !DIExpression(), !1028)
    #dbg_value(float %620, !523, !DIExpression(), !1028)
  %621 = fcmp olt float %614, %620, !dbg !1030
  %622 = select i1 %621, float %614, float %620, !dbg !1031
  %623 = load float, ptr %526, align 4, !dbg !1032
  %624 = fcmp ugt float %622, %623, !dbg !1033
  br i1 %624, label %654, label %625, !dbg !1034

625:                                              ; preds = %608
    #dbg_value(float %616, !532, !DIExpression(), !1035)
    #dbg_value(float %618, !535, !DIExpression(), !1035)
  %626 = fcmp ogt float %616, %618, !dbg !1037
  %627 = select i1 %626, float %616, float %618, !dbg !1038
    #dbg_value(float %614, !532, !DIExpression(), !1039)
    #dbg_value(float %627, !535, !DIExpression(), !1039)
  %628 = fcmp ogt float %614, %627, !dbg !1041
  %629 = select i1 %628, float %614, float %627, !dbg !1042
  %630 = load float, ptr %2, align 4, !dbg !1043
  %631 = fcmp ult float %629, %630, !dbg !1044
  br i1 %631, label %654, label %632, !dbg !1045

632:                                              ; preds = %625
  %633 = getelementptr inbounds nuw i8, ptr %613, i64 8, !dbg !1046
  %634 = load float, ptr %633, align 4, !dbg !1046
  %635 = getelementptr inbounds nuw i8, ptr %613, i64 56, !dbg !1047
  %636 = load float, ptr %635, align 4, !dbg !1047
  %637 = getelementptr inbounds nuw i8, ptr %613, i64 104, !dbg !1048
  %638 = load float, ptr %637, align 4, !dbg !1048
    #dbg_value(float %636, !518, !DIExpression(), !1049)
    #dbg_value(float %638, !523, !DIExpression(), !1049)
  %639 = fcmp olt float %636, %638, !dbg !1051
  %640 = select i1 %639, float %636, float %638, !dbg !1052
    #dbg_value(float %634, !518, !DIExpression(), !1053)
    #dbg_value(float %640, !523, !DIExpression(), !1053)
  %641 = fcmp olt float %634, %640, !dbg !1055
  %642 = select i1 %641, float %634, float %640, !dbg !1056
  %643 = load float, ptr %527, align 4, !dbg !1057
  %644 = fcmp ugt float %642, %643, !dbg !1058
  br i1 %644, label %654, label %645, !dbg !1059

645:                                              ; preds = %632
    #dbg_value(float %636, !532, !DIExpression(), !1060)
    #dbg_value(float %638, !535, !DIExpression(), !1060)
  %646 = fcmp ogt float %636, %638, !dbg !1062
  %647 = select i1 %646, float %636, float %638, !dbg !1063
    #dbg_value(float %634, !532, !DIExpression(), !1064)
    #dbg_value(float %647, !535, !DIExpression(), !1064)
  %648 = fcmp ogt float %634, %647, !dbg !1066
  %649 = select i1 %648, float %634, float %647, !dbg !1067
  %650 = load float, ptr %528, align 4, !dbg !1068
  %651 = fcmp ult float %649, %650, !dbg !1069
  br i1 %651, label %654, label %652, !dbg !1070

652:                                              ; preds = %645
  call void %3(ptr noundef nonnull %613, ptr noundef %4) #8, !dbg !1071
  %653 = load i32, ptr %514, align 8, !dbg !1072
  br label %654, !dbg !1071

654:                                              ; preds = %652, %645, %632, %625, %608
  %655 = phi i32 [ %609, %608 ], [ %609, %625 ], [ %609, %632 ], [ %653, %652 ], [ %609, %645 ], !dbg !1072
  %656 = add nuw nsw i64 %610, 1, !dbg !1073
    #dbg_value(i64 %656, !417, !DIExpression(), !449)
  %657 = sext i32 %655 to i64, !dbg !1074
  %658 = icmp slt i64 %656, %657, !dbg !1074
  br i1 %658, label %608, label %659, !dbg !1075, !llvm.loop !1076

659:                                              ; preds = %604, %654, %522, %515, %492
  %660 = phi ptr [ %510, %654 ], [ %499, %492 ], [ %510, %515 ], [ %510, %522 ], [ %510, %604 ]
  %661 = load i32, ptr %660, align 8, !dbg !1079
  br label %662, !dbg !1080

662:                                              ; preds = %124, %5, %9, %12, %18, %20, %381, %387, %659
  %663 = phi i32 [ 0, %387 ], [ 0, %5 ], [ %19, %18 ], [ 0, %12 ], [ 0, %9 ], [ %661, %659 ], [ %383, %381 ], [ 0, %20 ], [ 0, %124 ], !dbg !449
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !1081
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !1081
    #dbg_value(i32 %663, !402, !DIExpression(), !1082)
  ret i32 %663, !dbg !1083
}

; Function Attrs: nounwind uwtable
define dso_local i32 @Port_TerrainProfInfo(i32 noundef %0) local_unnamed_addr #0 !dbg !1084 {
    #dbg_value(i32 %0, !1088, !DIExpression(), !1089)
  switch i32 %0, label %8 [
    i32 0, label %2
    i32 1, label %4
    i32 5, label %6
  ], !dbg !1090

2:                                                ; preds = %1
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279896), align 8, !dbg !1092
  br label %10, !dbg !1093

4:                                                ; preds = %1
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279900), align 4, !dbg !1094
  br label %10, !dbg !1096

6:                                                ; preds = %1
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @pcCollisionCache, i64 3279888), align 8, !dbg !1097
  br label %10, !dbg !1099

8:                                                ; preds = %1
  %9 = tail call i32 @Port_TerrainProfInfoLegacy(i32 noundef %0) #8, !dbg !1100
  br label %10, !dbg !1101

10:                                               ; preds = %8, %6, %4, %2
  %11 = phi i32 [ %3, %2 ], [ %5, %4 ], [ %7, %6 ], [ %9, %8 ], !dbg !1089
  ret i32 %11, !dbg !1102
}

declare !dbg !1103 dso_local i32 @Port_TerrainProfInfoLegacy(i32 noundef) local_unnamed_addr #2

; Function Attrs: nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TerrainRayReject(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !1104 {
  %4 = alloca [3 x double], align 16, !DIAssignID !1146
    #dbg_assign(i1 poison, !1114, !DIExpression(), !1146, ptr %4, !DIExpression(), !1147)
  %5 = alloca [3 x double], align 16, !DIAssignID !1148
    #dbg_assign(i1 poison, !1116, !DIExpression(), !1148, ptr %5, !DIExpression(), !1147)
  %6 = alloca [3 x double], align 16, !DIAssignID !1149
    #dbg_assign(i1 poison, !1118, !DIExpression(), !1149, ptr %6, !DIExpression(), !1147)
    #dbg_value(ptr %0, !1108, !DIExpression(), !1147)
    #dbg_value(ptr %1, !1109, !DIExpression(), !1147)
    #dbg_value(ptr %2, !1110, !DIExpression(), !1147)
    #dbg_value(ptr %0, !1111, !DIExpression(), !1147)
    #dbg_value(ptr %1, !1112, !DIExpression(), !1147)
    #dbg_value(ptr %2, !1113, !DIExpression(), !1147)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !1150
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !1150
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !1150
    #dbg_value(double 1.000000e+00, !1119, !DIExpression(), !1147)
    #dbg_value(double 0.000000e+00, !1120, !DIExpression(), !1147)
    #dbg_value(double 0.000000e+00, !1121, !DIExpression(), !1147)
    #dbg_value(double 0.000000e+00, !1122, !DIExpression(), !1147)
    #dbg_value(double 0.000000e+00, !1123, !DIExpression(), !1147)
    #dbg_value(double 0.000000e+00, !1126, !DIExpression(), !1147)
    #dbg_value(double 1.000000e+00, !1127, !DIExpression(), !1147)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1151
  %8 = load float, ptr %7, align 4, !dbg !1151
  %9 = fcmp une float %8, 1.000000e+00, !dbg !1153
  br i1 %9, label %295, label %10, !dbg !1154

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !1155
  %12 = load float, ptr %11, align 4, !dbg !1155
  %13 = fcmp une float %12, 1.000000e+00, !dbg !1156
  br i1 %13, label %295, label %14, !dbg !1157

14:                                               ; preds = %10, %126
  %15 = phi i64 [ %147, %126 ], [ 0, %10 ]
  %16 = phi double [ %96, %126 ], [ 1.000000e+00, %10 ]
  %17 = phi double [ %142, %126 ], [ 0.000000e+00, %10 ]
  %18 = phi double [ %144, %126 ], [ 0.000000e+00, %10 ]
  %19 = phi double [ %146, %126 ], [ 0.000000e+00, %10 ]
    #dbg_value(double %16, !1119, !DIExpression(), !1147)
    #dbg_value(double %17, !1120, !DIExpression(), !1147)
    #dbg_value(double %18, !1121, !DIExpression(), !1147)
    #dbg_value(double %19, !1122, !DIExpression(), !1147)
    #dbg_value(i64 %15, !1128, !DIExpression(), !1147)
  %20 = getelementptr inbounds nuw float, ptr %1, i64 %15, !dbg !1158
  %21 = load float, ptr %20, align 4, !dbg !1159
  %22 = fpext float %21 to double, !dbg !1160
    #dbg_value(double %22, !1130, !DIExpression(), !1161)
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 16, !dbg !1162
  %24 = load float, ptr %23, align 4, !dbg !1163
  %25 = fpext float %24 to double, !dbg !1164
    #dbg_value(double %25, !1134, !DIExpression(), !1161)
  %26 = tail call i32 @__fpclassify(double noundef %22) #8, !dbg !1165
  %27 = and i32 %26, 256, !dbg !1167
  %28 = icmp eq i32 %27, 0, !dbg !1168
  br i1 %28, label %29, label %295, !dbg !1169

29:                                               ; preds = %14
  %30 = tail call i32 @__fpclassify(double noundef %25) #8, !dbg !1170
  %31 = and i32 %30, 256, !dbg !1171
  %32 = icmp eq i32 %31, 0, !dbg !1172
  br i1 %32, label %33, label %295, !dbg !1173

33:                                               ; preds = %29
  %34 = tail call double @fabs(double noundef %22) #8, !dbg !1174
  %35 = fcmp ogt double %34, 1.000000e+06, !dbg !1175
  br i1 %35, label %295, label %36, !dbg !1176

36:                                               ; preds = %33
  %37 = tail call double @fabs(double noundef %25) #8, !dbg !1177
  %38 = fcmp ogt double %37, 1.000000e+06, !dbg !1178
  br i1 %38, label %295, label %39, !dbg !1179

39:                                               ; preds = %36
  %40 = tail call double @fabs(double noundef %22) #8, !dbg !1180
  %41 = fcmp ogt double %40, %16, !dbg !1182
  br i1 %41, label %42, label %44, !dbg !1183

42:                                               ; preds = %39
  %43 = tail call double @fabs(double noundef %22) #8, !dbg !1184
    #dbg_value(double %43, !1119, !DIExpression(), !1147)
  br label %44, !dbg !1185

44:                                               ; preds = %42, %39
  %45 = phi double [ %43, %42 ], [ %16, %39 ], !dbg !1147
    #dbg_value(double %45, !1119, !DIExpression(), !1147)
  %46 = tail call double @fabs(double noundef %25) #8, !dbg !1186
  %47 = fcmp ogt double %46, %45, !dbg !1188
  br i1 %47, label %48, label %50, !dbg !1189

48:                                               ; preds = %44
  %49 = tail call double @fabs(double noundef %25) #8, !dbg !1190
    #dbg_value(double %49, !1119, !DIExpression(), !1147)
  br label %50, !dbg !1191

50:                                               ; preds = %48, %44
  %51 = phi double [ %49, %48 ], [ %45, %44 ], !dbg !1192
    #dbg_value(double %51, !1119, !DIExpression(), !1147)
  %52 = getelementptr inbounds nuw float, ptr %2, i64 %15, !dbg !1193
  %53 = load float, ptr %52, align 4, !dbg !1193
  %54 = tail call i32 @__fpclassifyf(float noundef %53) #8, !dbg !1195
  %55 = and i32 %54, 256, !dbg !1196
  %56 = icmp eq i32 %55, 0, !dbg !1197
  br i1 %56, label %57, label %295, !dbg !1198

57:                                               ; preds = %50
  %58 = getelementptr inbounds nuw i8, ptr %52, i64 12, !dbg !1199
  %59 = load float, ptr %58, align 4, !dbg !1199
  %60 = tail call i32 @__fpclassifyf(float noundef %59) #8, !dbg !1200
  %61 = and i32 %60, 256, !dbg !1201
  %62 = icmp eq i32 %61, 0, !dbg !1202
  br i1 %62, label %63, label %295, !dbg !1203

63:                                               ; preds = %57
  %64 = load float, ptr %52, align 4, !dbg !1204
  %65 = load float, ptr %58, align 4, !dbg !1205
  %66 = fcmp ogt float %64, %65, !dbg !1206
  br i1 %66, label %295, label %67, !dbg !1207

67:                                               ; preds = %63
  %68 = fpext float %64 to double, !dbg !1208
  %69 = tail call double @fabs(double noundef %68) #8, !dbg !1209
  %70 = fcmp ogt double %69, 1.000000e+06, !dbg !1210
  br i1 %70, label %295, label %71, !dbg !1211

71:                                               ; preds = %67
  %72 = load float, ptr %58, align 4, !dbg !1212
  %73 = fpext float %72 to double, !dbg !1212
  %74 = tail call double @fabs(double noundef %73) #8, !dbg !1213
  %75 = fcmp ogt double %74, 1.000000e+06, !dbg !1214
  br i1 %75, label %295, label %76, !dbg !1215

76:                                               ; preds = %71
  %77 = load float, ptr %52, align 4, !dbg !1216
  %78 = fpext float %77 to double, !dbg !1216
  %79 = tail call double @fabs(double noundef %78) #8, !dbg !1218
  %80 = fcmp ogt double %79, %51, !dbg !1219
  br i1 %80, label %81, label %85, !dbg !1220

81:                                               ; preds = %76
  %82 = load float, ptr %52, align 4, !dbg !1221
  %83 = fpext float %82 to double, !dbg !1221
  %84 = tail call double @fabs(double noundef %83) #8, !dbg !1222
    #dbg_value(double %84, !1119, !DIExpression(), !1147)
  br label %85, !dbg !1223

85:                                               ; preds = %81, %76
  %86 = phi double [ %84, %81 ], [ %51, %76 ], !dbg !1161
    #dbg_value(double %86, !1119, !DIExpression(), !1147)
  %87 = load float, ptr %58, align 4, !dbg !1224
  %88 = fpext float %87 to double, !dbg !1224
  %89 = tail call double @fabs(double noundef %88) #8, !dbg !1226
  %90 = fcmp ogt double %89, %86, !dbg !1227
  br i1 %90, label %91, label %95, !dbg !1228

91:                                               ; preds = %85
  %92 = load float, ptr %58, align 4, !dbg !1229
  %93 = fpext float %92 to double, !dbg !1229
  %94 = tail call double @fabs(double noundef %93) #8, !dbg !1230
    #dbg_value(double %94, !1119, !DIExpression(), !1147)
  br label %95, !dbg !1231

95:                                               ; preds = %91, %85
  %96 = phi double [ %94, %91 ], [ %86, %85 ], !dbg !1232
    #dbg_value(double %96, !1119, !DIExpression(), !1147)
    #dbg_value(i64 0, !1129, !DIExpression(), !1147)
  %97 = getelementptr inbounds nuw float, ptr %0, i64 %15, !dbg !1233
  %98 = load float, ptr %97, align 4, !dbg !1233
  %99 = tail call i32 @__fpclassifyf(float noundef %98) #8, !dbg !1237
  %100 = and i32 %99, 256, !dbg !1238
  %101 = icmp eq i32 %100, 0, !dbg !1239
  br i1 %101, label %149, label %295, !dbg !1240

102:                                              ; preds = %149
    #dbg_value(i64 1, !1129, !DIExpression(), !1147)
  %103 = getelementptr inbounds nuw float, ptr %0, i64 %15, !dbg !1233
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 48, !dbg !1233
  %105 = load float, ptr %104, align 4, !dbg !1233
  %106 = tail call i32 @__fpclassifyf(float noundef %105) #8, !dbg !1237
  %107 = and i32 %106, 256, !dbg !1238
  %108 = icmp eq i32 %107, 0, !dbg !1241
  br i1 %108, label %109, label %295, !dbg !1242

109:                                              ; preds = %102
  %110 = load float, ptr %104, align 4, !dbg !1243
  %111 = fpext float %110 to double, !dbg !1243
  %112 = tail call double @fabs(double noundef %111) #8, !dbg !1244
  %113 = fcmp ogt double %112, 1.000000e+06, !dbg !1245
    #dbg_value(i64 1, !1129, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1147)
  br i1 %113, label %295, label %114, !dbg !1246

114:                                              ; preds = %109
    #dbg_value(i64 2, !1129, !DIExpression(), !1147)
  %115 = getelementptr inbounds nuw float, ptr %0, i64 %15, !dbg !1233
  %116 = getelementptr inbounds nuw i8, ptr %115, i64 96, !dbg !1233
  %117 = load float, ptr %116, align 4, !dbg !1233
  %118 = tail call i32 @__fpclassifyf(float noundef %117) #8, !dbg !1237
  %119 = and i32 %118, 256, !dbg !1238
  %120 = icmp eq i32 %119, 0, !dbg !1247
  br i1 %120, label %121, label %295, !dbg !1248

121:                                              ; preds = %114
  %122 = load float, ptr %116, align 4, !dbg !1243
  %123 = fpext float %122 to double, !dbg !1243
  %124 = tail call double @fabs(double noundef %123) #8, !dbg !1244
  %125 = fcmp ogt double %124, 1.000000e+06, !dbg !1249
    #dbg_value(i64 2, !1129, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1147)
  br i1 %125, label %295, label %126, !dbg !1250

126:                                              ; preds = %121
    #dbg_value(i32 poison, !1129, !DIExpression(), !1147)
  %127 = getelementptr inbounds nuw i8, ptr %97, i64 48, !dbg !1251
  %128 = load float, ptr %127, align 4, !dbg !1251
  %129 = fpext float %128 to double, !dbg !1252
  %130 = load float, ptr %97, align 4, !dbg !1253
  %131 = fpext float %130 to double, !dbg !1253
  %132 = fsub double %129, %131, !dbg !1254
  %133 = getelementptr inbounds nuw double, ptr %4, i64 %15, !dbg !1255
  store double %132, ptr %133, align 8, !dbg !1256
  %134 = getelementptr inbounds nuw i8, ptr %97, i64 96, !dbg !1257
  %135 = load float, ptr %134, align 4, !dbg !1257
  %136 = fpext float %135 to double, !dbg !1258
  %137 = fsub double %136, %131, !dbg !1259
  %138 = getelementptr inbounds nuw double, ptr %5, i64 %15, !dbg !1260
  store double %137, ptr %138, align 8, !dbg !1261
  %139 = fsub double %25, %22, !dbg !1262
  %140 = getelementptr inbounds nuw double, ptr %6, i64 %15, !dbg !1263
  store double %139, ptr %140, align 8, !dbg !1264
  %141 = fmul double %132, %132, !dbg !1265
  %142 = fadd double %17, %141, !dbg !1266
    #dbg_value(double %142, !1120, !DIExpression(), !1147)
  %143 = fmul double %137, %137, !dbg !1267
  %144 = fadd double %18, %143, !dbg !1268
    #dbg_value(double %144, !1121, !DIExpression(), !1147)
  %145 = fmul double %139, %139, !dbg !1269
  %146 = fadd double %19, %145, !dbg !1270
    #dbg_value(double %96, !1119, !DIExpression(), !1147)
    #dbg_value(double %146, !1122, !DIExpression(), !1147)
  %147 = add nuw nsw i64 %15, 1, !dbg !1271
    #dbg_value(i64 %147, !1128, !DIExpression(), !1147)
  %148 = icmp eq i64 %147, 3, !dbg !1272
  br i1 %148, label %154, label %14, !dbg !1273, !llvm.loop !1274

149:                                              ; preds = %95
  %150 = load float, ptr %97, align 4, !dbg !1243
  %151 = fpext float %150 to double, !dbg !1243
  %152 = tail call double @fabs(double noundef %151) #8, !dbg !1244
  %153 = fcmp ogt double %152, 1.000000e+06, !dbg !1277
    #dbg_value(i64 0, !1129, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1147)
  br i1 %153, label %295, label %102, !dbg !1278

154:                                              ; preds = %126
  %155 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1279
  %156 = load double, ptr %155, align 8, !dbg !1279
  %157 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !1280
  %158 = load double, ptr %157, align 16, !dbg !1280
  %159 = fmul double %156, %158, !dbg !1281
  %160 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1282
  %161 = load double, ptr %160, align 16, !dbg !1282
  %162 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1283
  %163 = load double, ptr %162, align 8, !dbg !1283
  %164 = fmul double %161, %163, !dbg !1284
  %165 = fsub double %159, %164, !dbg !1285
    #dbg_value(double %165, !1117, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1147)
  %166 = load double, ptr %5, align 16, !dbg !1286
  %167 = fmul double %161, %166, !dbg !1287
  %168 = load double, ptr %4, align 16, !dbg !1288
  %169 = fmul double %158, %168, !dbg !1289
  %170 = fsub double %167, %169, !dbg !1290
    #dbg_value(double %170, !1117, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1147)
  %171 = fmul double %163, %168, !dbg !1291
  %172 = fmul double %156, %166, !dbg !1292
  %173 = fsub double %171, %172, !dbg !1293
    #dbg_value(double %173, !1117, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !1147)
    #dbg_value(double 0.000000e+00, !1123, !DIExpression(), !1147)
    #dbg_value(i64 0, !1128, !DIExpression(), !1147)
  %174 = load double, ptr %6, align 16, !dbg !1294
  %175 = fmul double %174, %165, !dbg !1297
  %176 = fadd double %175, 0.000000e+00, !dbg !1298
    #dbg_value(double %176, !1123, !DIExpression(), !1147)
    #dbg_value(i64 1, !1128, !DIExpression(), !1147)
  %177 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1294
  %178 = load double, ptr %177, align 8, !dbg !1294
  %179 = fmul double %178, %170, !dbg !1297
  %180 = fadd double %176, %179, !dbg !1299
    #dbg_value(double %180, !1123, !DIExpression(), !1147)
    #dbg_value(i64 2, !1128, !DIExpression(), !1147)
  %181 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !1294
  %182 = load double, ptr %181, align 16, !dbg !1294
  %183 = fmul double %182, %173, !dbg !1297
  %184 = fadd double %180, %183, !dbg !1300
    #dbg_value(double %184, !1123, !DIExpression(), !1147)
    #dbg_value(i64 3, !1128, !DIExpression(), !1147)
  %185 = fmul double %144, %142, !dbg !1301
  %186 = fmul double %146, %185, !dbg !1302
    #dbg_value(double %186, !1124, !DIExpression(), !1147)
  %187 = tail call i32 @__fpclassify(double noundef %186) #8, !dbg !1303
  %188 = and i32 %187, 256, !dbg !1305
  %189 = icmp eq i32 %188, 0, !dbg !1306
  br i1 %189, label %190, label %295, !dbg !1307

190:                                              ; preds = %154
  %191 = tail call i32 @__fpclassify(double noundef %184) #8, !dbg !1308
  %192 = and i32 %191, 256, !dbg !1309
  %193 = icmp ne i32 %192, 0, !dbg !1310
  %194 = fcmp ole double %186, 0x3379B604AAACA626
  %195 = or i1 %194, %193, !dbg !1311
  br i1 %195, label %295, label %196, !dbg !1311

196:                                              ; preds = %190
  %197 = fmul double %184, %184, !dbg !1312
  %198 = fmul double %186, 0x3F647AE147AE147A, !dbg !1313
  %199 = fcmp olt double %197, %198, !dbg !1314
  br i1 %199, label %295, label %200, !dbg !1315

200:                                              ; preds = %196
  %201 = fmul double %96, 0x3F747AE147AE147A, !dbg !1316
  %202 = fadd double %201, 0x3F50624DD2F1A9FB, !dbg !1317
    #dbg_value(double %202, !1125, !DIExpression(), !1147)
    #dbg_value(i64 0, !1128, !DIExpression(), !1147)
    #dbg_value(double 1.000000e+00, !1127, !DIExpression(), !1147)
    #dbg_value(double 0.000000e+00, !1126, !DIExpression(), !1147)
  %203 = load float, ptr %2, align 4, !dbg !1318
  %204 = fpext float %203 to double, !dbg !1319
  %205 = fsub double %204, %202, !dbg !1320
    #dbg_value(double %205, !1135, !DIExpression(), !1321)
  %206 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1322
  %207 = load float, ptr %206, align 4, !dbg !1322
  %208 = fpext float %207 to double, !dbg !1323
  %209 = fadd double %202, %208, !dbg !1324
    #dbg_value(double %209, !1139, !DIExpression(), !1321)
  %210 = load float, ptr %1, align 4, !dbg !1325
  %211 = fpext float %210 to double, !dbg !1326
    #dbg_value(double %211, !1140, !DIExpression(), !1321)
  %212 = fcmp oeq double %174, 0.000000e+00, !dbg !1327
  br i1 %212, label %213, label %217, !dbg !1329

213:                                              ; preds = %200
  %214 = fcmp ogt double %205, %211, !dbg !1330
  %215 = fcmp olt double %209, %211
  %216 = select i1 %214, i1 true, i1 %215, !dbg !1333
  br i1 %216, label %295, label %230, !dbg !1333

217:                                              ; preds = %200
  %218 = fsub double %205, %211, !dbg !1334
  %219 = fdiv double %218, %174, !dbg !1335
    #dbg_value(double %219, !1141, !DIExpression(), !1321)
  %220 = fsub double %209, %211, !dbg !1336
  %221 = fdiv double %220, %174, !dbg !1337
    #dbg_value(double %221, !1142, !DIExpression(), !1321)
  %222 = fcmp ogt double %219, %221, !dbg !1338
  %223 = select i1 %222, double %221, double %219, !dbg !1339
  %224 = select i1 %222, double %219, double %221, !dbg !1339
    #dbg_value(double %224, !1142, !DIExpression(), !1321)
    #dbg_value(double %223, !1141, !DIExpression(), !1321)
  %225 = fcmp ogt double %223, 0.000000e+00, !dbg !1340
  %226 = select i1 %225, double %223, double 0.000000e+00, !dbg !1342
    #dbg_value(double %226, !1126, !DIExpression(), !1147)
  %227 = fcmp olt double %224, 1.000000e+00, !dbg !1343
  %228 = select i1 %227, double %224, double 1.000000e+00, !dbg !1345
    #dbg_value(double %228, !1127, !DIExpression(), !1147)
  %229 = fcmp ogt double %226, %228, !dbg !1346
  br i1 %229, label %295, label %230, !dbg !1348

230:                                              ; preds = %213, %217
  %231 = phi double [ %226, %217 ], [ 0.000000e+00, %213 ], !dbg !1147
  %232 = phi double [ %228, %217 ], [ 1.000000e+00, %213 ], !dbg !1147
    #dbg_value(double %232, !1127, !DIExpression(), !1147)
    #dbg_value(double %231, !1126, !DIExpression(), !1147)
    #dbg_value(i64 1, !1128, !DIExpression(), !1147)
  %233 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1318
  %234 = load float, ptr %233, align 4, !dbg !1318
  %235 = fpext float %234 to double, !dbg !1319
  %236 = fsub double %235, %202, !dbg !1349
    #dbg_value(double %236, !1135, !DIExpression(), !1321)
  %237 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1322
  %238 = load float, ptr %237, align 4, !dbg !1322
  %239 = fpext float %238 to double, !dbg !1323
  %240 = fadd double %202, %239, !dbg !1350
    #dbg_value(double %240, !1139, !DIExpression(), !1321)
  %241 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1351
  %242 = load float, ptr %241, align 4, !dbg !1352
  %243 = fpext float %242 to double, !dbg !1353
    #dbg_value(double %243, !1140, !DIExpression(), !1321)
  %244 = fcmp oeq double %178, 0.000000e+00, !dbg !1354
  br i1 %244, label %258, label %245, !dbg !1355

245:                                              ; preds = %230
  %246 = fsub double %236, %243, !dbg !1334
  %247 = fdiv double %246, %178, !dbg !1356
    #dbg_value(double %247, !1141, !DIExpression(), !1321)
  %248 = fsub double %240, %243, !dbg !1336
  %249 = fdiv double %248, %178, !dbg !1357
    #dbg_value(double %249, !1142, !DIExpression(), !1321)
  %250 = fcmp ogt double %247, %249, !dbg !1358
  %251 = select i1 %250, double %249, double %247, !dbg !1359
  %252 = select i1 %250, double %247, double %249, !dbg !1359
    #dbg_value(double %252, !1142, !DIExpression(), !1321)
    #dbg_value(double %251, !1141, !DIExpression(), !1321)
  %253 = fcmp ogt double %251, %231, !dbg !1360
  %254 = select i1 %253, double %251, double %231, !dbg !1361
    #dbg_value(double %254, !1126, !DIExpression(), !1147)
  %255 = fcmp olt double %252, %232, !dbg !1362
  %256 = select i1 %255, double %252, double %232, !dbg !1363
    #dbg_value(double %256, !1127, !DIExpression(), !1147)
  %257 = fcmp ogt double %254, %256, !dbg !1364
  br i1 %257, label %295, label %262, !dbg !1365

258:                                              ; preds = %230
  %259 = fcmp ogt double %236, %243, !dbg !1366
  %260 = fcmp olt double %240, %243
  %261 = select i1 %259, i1 true, i1 %260, !dbg !1367
  br i1 %261, label %295, label %262, !dbg !1367

262:                                              ; preds = %258, %245
  %263 = phi double [ %254, %245 ], [ %231, %258 ], !dbg !1147
  %264 = phi double [ %256, %245 ], [ %232, %258 ], !dbg !1147
    #dbg_value(double %264, !1127, !DIExpression(), !1147)
    #dbg_value(double %263, !1126, !DIExpression(), !1147)
    #dbg_value(i64 2, !1128, !DIExpression(), !1147)
  %265 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1318
  %266 = load float, ptr %265, align 4, !dbg !1318
  %267 = fpext float %266 to double, !dbg !1319
  %268 = fsub double %267, %202, !dbg !1368
    #dbg_value(double %268, !1135, !DIExpression(), !1321)
  %269 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1322
  %270 = load float, ptr %269, align 4, !dbg !1322
  %271 = fpext float %270 to double, !dbg !1323
  %272 = fadd double %202, %271, !dbg !1369
    #dbg_value(double %272, !1139, !DIExpression(), !1321)
  %273 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1351
  %274 = load float, ptr %273, align 4, !dbg !1370
  %275 = fpext float %274 to double, !dbg !1371
    #dbg_value(double %275, !1140, !DIExpression(), !1321)
  %276 = fcmp oeq double %182, 0.000000e+00, !dbg !1372
  br i1 %276, label %290, label %277, !dbg !1373

277:                                              ; preds = %262
  %278 = fsub double %268, %275, !dbg !1334
  %279 = fdiv double %278, %182, !dbg !1374
    #dbg_value(double %279, !1141, !DIExpression(), !1321)
  %280 = fsub double %272, %275, !dbg !1336
  %281 = fdiv double %280, %182, !dbg !1375
    #dbg_value(double %281, !1142, !DIExpression(), !1321)
  %282 = fcmp ogt double %279, %281, !dbg !1376
  %283 = select i1 %282, double %281, double %279, !dbg !1377
  %284 = select i1 %282, double %279, double %281, !dbg !1377
    #dbg_value(double %284, !1142, !DIExpression(), !1321)
    #dbg_value(double %283, !1141, !DIExpression(), !1321)
  %285 = fcmp ogt double %283, %263, !dbg !1378
  %286 = select i1 %285, double %283, double %263, !dbg !1379
    #dbg_value(double %286, !1126, !DIExpression(), !1147)
  %287 = fcmp olt double %284, %264, !dbg !1380
  %288 = select i1 %287, double %284, double %264, !dbg !1381
    #dbg_value(double %288, !1127, !DIExpression(), !1147)
  %289 = fcmp ogt double %286, %288, !dbg !1382
  br i1 %289, label %295, label %294, !dbg !1383

290:                                              ; preds = %262
  %291 = fcmp ogt double %268, %275, !dbg !1384
  %292 = fcmp olt double %272, %275
  %293 = select i1 %291, i1 true, i1 %292, !dbg !1385
  br i1 %293, label %295, label %294, !dbg !1385

294:                                              ; preds = %290, %277
    #dbg_value(double poison, !1127, !DIExpression(), !1147)
    #dbg_value(double poison, !1126, !DIExpression(), !1147)
    #dbg_value(i64 3, !1128, !DIExpression(), !1147)
  br label %295, !dbg !1386

295:                                              ; preds = %14, %50, %36, %33, %29, %71, %67, %63, %57, %149, %95, %102, %109, %114, %121, %217, %213, %245, %258, %277, %290, %294, %154, %190, %196, %3, %10
  %296 = phi i32 [ 0, %154 ], [ 1, %290 ], [ 0, %3 ], [ 1, %277 ], [ 0, %10 ], [ 0, %196 ], [ 0, %190 ], [ 1, %213 ], [ 1, %217 ], [ 0, %294 ], [ 1, %245 ], [ 1, %258 ], [ 0, %121 ], [ 0, %114 ], [ 0, %109 ], [ 0, %102 ], [ 0, %95 ], [ 0, %149 ], [ 0, %57 ], [ 0, %63 ], [ 0, %67 ], [ 0, %71 ], [ 0, %29 ], [ 0, %33 ], [ 0, %36 ], [ 0, %50 ], [ 0, %14 ], !dbg !1147
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !1387
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !1387
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !1387
  ret i32 %296, !dbg !1388
}

declare !dbg !1389 dso_local i32 @__fpclassify(double noundef) local_unnamed_addr #2

declare !dbg !1393 dso_local double @fabs(double noundef) local_unnamed_addr #2

declare !dbg !1396 dso_local i32 @__fpclassifyf(float noundef) local_unnamed_addr #2

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @Port_TerrainNativeBoxAdmit(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #3 !dbg !1399 {
    #dbg_value(ptr %0, !1403, !DIExpression(), !1419)
    #dbg_value(ptr %1, !1404, !DIExpression(), !1419)
    #dbg_value(ptr %2, !1405, !DIExpression(), !1419)
    #dbg_value(ptr %0, !1406, !DIExpression(), !1419)
    #dbg_value(ptr %1, !1409, !DIExpression(), !1419)
    #dbg_value(ptr %2, !1410, !DIExpression(), !1419)
    #dbg_value(i32 1, !1418, !DIExpression(), !1419)
    #dbg_value(i32 0, !1413, !DIExpression(), !1419)
  %4 = icmp eq ptr %1, null
    #dbg_value(i32 1, !1418, !DIExpression(), !1419)
    #dbg_value(i32 0, !1413, !DIExpression(), !1419)
  br label %5, !dbg !1420

5:                                                ; preds = %3, %60
  %6 = phi i64 [ 0, %3 ], [ %62, %60 ]
  %7 = phi i32 [ 1, %3 ], [ %61, %60 ]
    #dbg_value(i32 %7, !1418, !DIExpression(), !1419)
    #dbg_value(i64 %6, !1413, !DIExpression(), !1419)
  %8 = getelementptr inbounds nuw i32, ptr %0, i64 %6, !dbg !1422
  %9 = load i32, ptr %8, align 4, !dbg !1425
    #dbg_value(i32 %9, !1412, !DIExpression(), !1419)
    #dbg_value(i32 %9, !1411, !DIExpression(), !1419)
    #dbg_value(i32 %9, !1426, !DIExpression(), !1431)
  %10 = and i32 %9, 2147483647, !dbg !1433
  %11 = sub nsw i32 0, %10, !dbg !1433
  %12 = icmp slt i32 %9, 0, !dbg !1433
  %13 = select i1 %12, i32 %11, i32 %9, !dbg !1433
    #dbg_value(i32 %13, !1416, !DIExpression(), !1419)
    #dbg_value(i32 %13, !1415, !DIExpression(), !1419)
    #dbg_value(i32 1, !1414, !DIExpression(), !1419)
    #dbg_value(i32 %9, !1411, !DIExpression(), !1419)
    #dbg_value(i32 %9, !1412, !DIExpression(), !1419)
    #dbg_value(i32 %9, !1411, !DIExpression(), !1419)
    #dbg_value(i32 %13, !1416, !DIExpression(), !1419)
    #dbg_value(i32 %13, !1415, !DIExpression(), !1419)
    #dbg_value(i64 1, !1414, !DIExpression(), !1419)
    #dbg_value(i32 %9, !1412, !DIExpression(), !1419)
  %14 = getelementptr inbounds nuw i32, ptr %0, i64 %6, !dbg !1434
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 48, !dbg !1434
  %16 = load i32, ptr %15, align 4, !dbg !1434
    #dbg_value(i32 %16, !1426, !DIExpression(), !1438)
  %17 = and i32 %16, 2147483647, !dbg !1440
  %18 = sub nsw i32 0, %17, !dbg !1440
  %19 = icmp slt i32 %16, 0, !dbg !1440
  %20 = select i1 %19, i32 %18, i32 %16, !dbg !1440
    #dbg_value(i32 %20, !1417, !DIExpression(), !1419)
  %21 = icmp slt i32 %20, %13, !dbg !1441
  %22 = tail call i32 @llvm.smin.i32(i32 %20, i32 %13), !dbg !1443
  %23 = select i1 %21, i32 %16, i32 %9, !dbg !1443
    #dbg_value(i32 %23, !1411, !DIExpression(), !1419)
    #dbg_value(i32 %22, !1415, !DIExpression(), !1419)
  %24 = icmp sgt i32 %20, %13, !dbg !1444
  %25 = select i1 %24, i32 %16, i32 %9, !dbg !1446
  %26 = tail call i32 @llvm.smax.i32(i32 %20, i32 %13), !dbg !1446
    #dbg_value(i32 %26, !1416, !DIExpression(), !1419)
    #dbg_value(i32 %25, !1412, !DIExpression(), !1419)
    #dbg_value(i64 2, !1414, !DIExpression(), !1419)
  %27 = getelementptr inbounds nuw i32, ptr %0, i64 %6, !dbg !1434
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 96, !dbg !1434
  %29 = load i32, ptr %28, align 4, !dbg !1434
    #dbg_value(i32 %29, !1426, !DIExpression(), !1438)
  %30 = and i32 %29, 2147483647, !dbg !1447
  %31 = sub nsw i32 0, %30, !dbg !1447
  %32 = icmp slt i32 %29, 0, !dbg !1447
  %33 = select i1 %32, i32 %31, i32 %29, !dbg !1447
    #dbg_value(i32 %33, !1417, !DIExpression(), !1419)
  %34 = icmp slt i32 %33, %22, !dbg !1448
  %35 = tail call i32 @llvm.smin.i32(i32 %33, i32 %22), !dbg !1449
  %36 = select i1 %34, i32 %29, i32 %23, !dbg !1449
    #dbg_value(i32 %36, !1411, !DIExpression(), !1419)
    #dbg_value(i32 %35, !1415, !DIExpression(), !1419)
  %37 = icmp sgt i32 %33, %26, !dbg !1450
  %38 = select i1 %37, i32 %29, i32 %25, !dbg !1451
    #dbg_value(i32 poison, !1416, !DIExpression(), !1419)
    #dbg_value(i32 %38, !1412, !DIExpression(), !1419)
    #dbg_value(i64 3, !1414, !DIExpression(), !1419)
  %39 = getelementptr inbounds nuw i32, ptr %2, i64 %6, !dbg !1452
  store i32 %36, ptr %39, align 4, !dbg !1453
  %40 = add nuw nsw i64 %6, 3, !dbg !1454
  %41 = getelementptr inbounds nuw i32, ptr %2, i64 %40, !dbg !1455
  store i32 %38, ptr %41, align 4, !dbg !1456
  br i1 %4, label %60, label %42, !dbg !1457

42:                                               ; preds = %5
  %43 = tail call i32 @llvm.smax.i32(i32 %33, i32 %26), !dbg !1451
    #dbg_value(i32 %43, !1416, !DIExpression(), !1419)
  %44 = getelementptr inbounds nuw i32, ptr %1, i64 %6, !dbg !1459
  %45 = load i32, ptr %44, align 4, !dbg !1459
    #dbg_value(i32 %45, !1426, !DIExpression(), !1460)
  %46 = and i32 %45, 2147483647, !dbg !1462
  %47 = sub nsw i32 0, %46, !dbg !1462
  %48 = icmp slt i32 %45, 0, !dbg !1462
  %49 = select i1 %48, i32 %47, i32 %45, !dbg !1462
  %50 = icmp sgt i32 %49, %43, !dbg !1463
  br i1 %50, label %59, label %51, !dbg !1464

51:                                               ; preds = %42
  %52 = getelementptr inbounds nuw i32, ptr %1, i64 %40, !dbg !1465
  %53 = load i32, ptr %52, align 4, !dbg !1465
    #dbg_value(i32 %53, !1426, !DIExpression(), !1466)
  %54 = and i32 %53, 2147483647, !dbg !1468
  %55 = sub nsw i32 0, %54, !dbg !1468
  %56 = icmp slt i32 %53, 0, !dbg !1468
  %57 = select i1 %56, i32 %55, i32 %53, !dbg !1468
  %58 = icmp slt i32 %57, %35, !dbg !1469
  br i1 %58, label %59, label %60, !dbg !1470

59:                                               ; preds = %51, %42
    #dbg_value(i32 0, !1418, !DIExpression(), !1419)
  br label %60, !dbg !1471

60:                                               ; preds = %5, %51, %59
  %61 = phi i32 [ 0, %59 ], [ %7, %51 ], [ %7, %5 ], !dbg !1419
    #dbg_value(i32 %61, !1418, !DIExpression(), !1419)
  %62 = add nuw nsw i64 %6, 1, !dbg !1472
    #dbg_value(i64 %62, !1413, !DIExpression(), !1419)
  %63 = icmp eq i64 %62, 3, !dbg !1473
  br i1 %63, label %64, label %5, !dbg !1474, !llvm.loop !1475

64:                                               ; preds = %60
  ret i32 %61, !dbg !1478
}

; Function Attrs: nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TerrainProfileGet(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1479 {
    #dbg_value(i32 %0, !1483, !DIExpression(), !1494)
    #dbg_value(ptr %1, !1484, !DIExpression(), !1494)
    #dbg_value(ptr %2, !1485, !DIExpression(), !1494)
    #dbg_value(ptr %1, !1486, !DIExpression(), !1494)
    #dbg_value(ptr %1, !1495, !DIExpression(), !1501)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1503
  %5 = load i32, ptr %4, align 4, !dbg !1503
  %6 = mul i32 %5, 73856093, !dbg !1504
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1505
  %8 = load i32, ptr %7, align 4, !dbg !1505
  %9 = mul i32 %8, 19349663, !dbg !1506
  %10 = xor i32 %9, %6, !dbg !1507
  %11 = load i32, ptr %1, align 4, !dbg !1508
  %12 = mul i32 %11, 83492791, !dbg !1509
  %13 = xor i32 %10, %12, !dbg !1510
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1511
  %15 = load i32, ptr %14, align 4, !dbg !1511
  %16 = xor i32 %13, %15, !dbg !1512
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1513
  %18 = load i32, ptr %17, align 4, !dbg !1513
  %19 = xor i32 %16, %18, !dbg !1514
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1515
  %21 = load i32, ptr %20, align 4, !dbg !1515
  %22 = xor i32 %19, %21, !dbg !1516
    #dbg_value(i32 %22, !1500, !DIExpression(), !1501)
  %23 = lshr i32 %22, 16, !dbg !1517
  %24 = xor i32 %23, %22, !dbg !1518
    #dbg_value(i32 %24, !1487, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_constu, 65532, DW_OP_and, DW_OP_stack_value), !1494)
    #dbg_value(i32 %24, !1488, !DIExpression(DW_OP_constu, 2, DW_OP_shl, DW_OP_constu, 65532, DW_OP_and, DW_OP_stack_value), !1494)
  %25 = sext i32 %0 to i64
  %26 = getelementptr inbounds [65536 x %struct.PmEntry], ptr @pcProfileMemo, i64 %25
  %27 = shl i32 %24, 2, !dbg !1519
  %28 = and i32 %27, 65532, !dbg !1519
  %29 = zext nneg i32 %28 to i64, !dbg !1519
    #dbg_value(i64 %29, !1488, !DIExpression(), !1494)
  %30 = getelementptr inbounds nuw %struct.PmEntry, ptr %26, i64 %29, !dbg !1520
    #dbg_value(ptr %30, !1489, !DIExpression(), !1521)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 76, !dbg !1522
  %32 = load i32, ptr %31, align 4, !dbg !1522
  %33 = icmp eq i32 %32, 0, !dbg !1524
  br i1 %33, label %45, label %34, !dbg !1525

34:                                               ; preds = %3
  %35 = tail call i32 @memcmp(ptr noundef nonnull %30, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1526
  %36 = icmp eq i32 %35, 0, !dbg !1527
  br i1 %36, label %37, label %45, !dbg !1528

37:                                               ; preds = %68, %59, %50, %34
  %38 = phi ptr [ %30, %34 ], [ %51, %50 ], [ %60, %59 ], [ %69, %68 ], !dbg !1520
  %39 = getelementptr inbounds i32, ptr @pmStamp, i64 %25, !dbg !1529
  %40 = load i32, ptr %39, align 4, !dbg !1531
  %41 = add i32 %40, 1, !dbg !1532
  store i32 %41, ptr %39, align 4, !dbg !1533
  %42 = getelementptr inbounds nuw i8, ptr %38, i64 72, !dbg !1534
  store i32 %41, ptr %42, align 4, !dbg !1535
  %43 = getelementptr inbounds nuw i8, ptr %38, i64 60, !dbg !1536
  %44 = tail call ptr @memcpy(ptr noundef %2, ptr noundef nonnull %43, i64 noundef 12) #8, !dbg !1537
  br label %72

45:                                               ; preds = %34, %3
    #dbg_value(i64 %29, !1488, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1494)
  %46 = getelementptr inbounds nuw %struct.PmEntry, ptr %26, i64 %29, !dbg !1538
    #dbg_value(ptr %46, !1489, !DIExpression(DW_OP_plus_uconst, 80, DW_OP_stack_value), !1521)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 156, !dbg !1522
  %48 = load i32, ptr %47, align 4, !dbg !1522
  %49 = icmp eq i32 %48, 0, !dbg !1539
  br i1 %49, label %54, label %50, !dbg !1540

50:                                               ; preds = %45
  %51 = getelementptr inbounds nuw i8, ptr %46, i64 80, !dbg !1538
    #dbg_value(ptr %51, !1489, !DIExpression(), !1521)
  %52 = tail call i32 @memcmp(ptr noundef nonnull %51, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1526
  %53 = icmp eq i32 %52, 0, !dbg !1541
  br i1 %53, label %37, label %54, !dbg !1542

54:                                               ; preds = %50, %45
    #dbg_value(i64 %29, !1488, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1494)
  %55 = getelementptr inbounds nuw %struct.PmEntry, ptr %26, i64 %29, !dbg !1543
    #dbg_value(ptr %55, !1489, !DIExpression(DW_OP_plus_uconst, 160, DW_OP_stack_value), !1521)
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 236, !dbg !1522
  %57 = load i32, ptr %56, align 4, !dbg !1522
  %58 = icmp eq i32 %57, 0, !dbg !1544
  br i1 %58, label %63, label %59, !dbg !1545

59:                                               ; preds = %54
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 160, !dbg !1543
    #dbg_value(ptr %60, !1489, !DIExpression(), !1521)
  %61 = tail call i32 @memcmp(ptr noundef nonnull %60, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1526
  %62 = icmp eq i32 %61, 0, !dbg !1546
  br i1 %62, label %37, label %63, !dbg !1547

63:                                               ; preds = %59, %54
    #dbg_value(i64 %29, !1488, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1494)
  %64 = getelementptr inbounds nuw %struct.PmEntry, ptr %26, i64 %29, !dbg !1548
    #dbg_value(ptr %64, !1489, !DIExpression(DW_OP_plus_uconst, 240, DW_OP_stack_value), !1521)
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 316, !dbg !1522
  %66 = load i32, ptr %65, align 4, !dbg !1522
  %67 = icmp eq i32 %66, 0, !dbg !1549
  br i1 %67, label %72, label %68, !dbg !1550

68:                                               ; preds = %63
  %69 = getelementptr inbounds nuw i8, ptr %64, i64 240, !dbg !1548
    #dbg_value(ptr %69, !1489, !DIExpression(), !1521)
  %70 = tail call i32 @memcmp(ptr noundef nonnull %69, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1526
  %71 = icmp eq i32 %70, 0, !dbg !1551
  br i1 %71, label %37, label %72, !dbg !1552

72:                                               ; preds = %63, %68, %37
  %73 = phi i32 [ 1, %37 ], [ 0, %68 ], [ 0, %63 ]
  ret i32 %73, !dbg !1553
}

; Function Attrs: nounwind uwtable
define dso_local void @Port_TerrainProfilePut(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1554 {
    #dbg_value(i32 %0, !1558, !DIExpression(), !1572)
    #dbg_value(ptr %1, !1559, !DIExpression(), !1572)
    #dbg_value(ptr %2, !1560, !DIExpression(), !1572)
    #dbg_value(ptr %1, !1561, !DIExpression(), !1572)
    #dbg_value(ptr %1, !1495, !DIExpression(), !1573)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1575
  %5 = load i32, ptr %4, align 4, !dbg !1575
  %6 = mul i32 %5, 73856093, !dbg !1576
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1577
  %8 = load i32, ptr %7, align 4, !dbg !1577
  %9 = mul i32 %8, 19349663, !dbg !1578
  %10 = xor i32 %9, %6, !dbg !1579
  %11 = load i32, ptr %1, align 4, !dbg !1580
  %12 = mul i32 %11, 83492791, !dbg !1581
  %13 = xor i32 %10, %12, !dbg !1582
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1583
  %15 = load i32, ptr %14, align 4, !dbg !1583
  %16 = xor i32 %13, %15, !dbg !1584
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1585
  %18 = load i32, ptr %17, align 4, !dbg !1585
  %19 = xor i32 %16, %18, !dbg !1586
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1587
  %21 = load i32, ptr %20, align 4, !dbg !1587
  %22 = xor i32 %19, %21, !dbg !1588
    #dbg_value(i32 %22, !1500, !DIExpression(), !1573)
  %23 = lshr i32 %22, 16, !dbg !1589
  %24 = xor i32 %23, %22, !dbg !1590
  %25 = shl i32 %24, 2, !dbg !1591
  %26 = and i32 %25, 65532, !dbg !1591
    #dbg_value(i32 %26, !1562, !DIExpression(), !1572)
    #dbg_value(i32 %26, !1563, !DIExpression(), !1572)
    #dbg_value(i32 %26, !1564, !DIExpression(), !1572)
    #dbg_value(i32 -1, !1565, !DIExpression(), !1572)
  %27 = sext i32 %0 to i64
  %28 = getelementptr inbounds [65536 x %struct.PmEntry], ptr @pcProfileMemo, i64 %27
  %29 = shl i32 %24, 2, !dbg !1592
  %30 = and i32 %29, 65532, !dbg !1592
  %31 = zext nneg i32 %30 to i64, !dbg !1592
    #dbg_value(i64 %31, !1563, !DIExpression(), !1572)
  %32 = getelementptr inbounds nuw %struct.PmEntry, ptr %28, i64 %31, !dbg !1593
    #dbg_value(ptr %32, !1566, !DIExpression(), !1594)
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 76, !dbg !1595
  %34 = load i32, ptr %33, align 4, !dbg !1595
  %35 = icmp eq i32 %34, 0, !dbg !1597
  br i1 %35, label %47, label %36, !dbg !1598

36:                                               ; preds = %3
  %37 = tail call i32 @memcmp(ptr noundef nonnull %32, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1599
  %38 = icmp eq i32 %37, 0, !dbg !1600
  br i1 %38, label %115, label %39, !dbg !1601

39:                                               ; preds = %36
  %40 = load i32, ptr %33, align 4, !dbg !1602
  %41 = icmp eq i32 %40, 0, !dbg !1604
  br i1 %41, label %47, label %42, !dbg !1605

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i8, ptr %32, i64 72, !dbg !1606
  %44 = load i32, ptr %43, align 8, !dbg !1606
  %45 = icmp eq i32 %44, -1, !dbg !1608
  %46 = select i1 %45, i32 %26, i32 %30, !dbg !1609
  br label %47, !dbg !1609

47:                                               ; preds = %3, %42, %39
  %48 = phi i32 [ 0, %39 ], [ 0, %3 ], [ %44, %42 ]
  %49 = phi i32 [ %30, %39 ], [ %30, %3 ], [ %46, %42 ]
    #dbg_value(i32 %49, !1564, !DIExpression(), !1572)
    #dbg_value(i32 %48, !1565, !DIExpression(), !1572)
  %50 = or disjoint i64 %31, 1, !dbg !1610
    #dbg_value(i64 %50, !1563, !DIExpression(), !1572)
  %51 = getelementptr inbounds nuw %struct.PmEntry, ptr %28, i64 %50, !dbg !1611
    #dbg_value(ptr %51, !1566, !DIExpression(), !1594)
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 76, !dbg !1595
  %53 = load i32, ptr %52, align 4, !dbg !1595
  %54 = icmp eq i32 %53, 0, !dbg !1612
  %55 = trunc nuw nsw i64 %50 to i32, !dbg !1613
  br i1 %54, label %70, label %56, !dbg !1613

56:                                               ; preds = %47
  %57 = tail call i32 @memcmp(ptr noundef nonnull %51, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1599
  %58 = icmp eq i32 %57, 0, !dbg !1614
  br i1 %58, label %115, label %59, !dbg !1615

59:                                               ; preds = %56
  %60 = load i32, ptr %52, align 4, !dbg !1602
  %61 = icmp eq i32 %60, 0, !dbg !1616
  br i1 %61, label %70, label %62, !dbg !1617

62:                                               ; preds = %59
  %63 = icmp eq i32 %48, 0, !dbg !1618
  br i1 %63, label %70, label %64, !dbg !1619

64:                                               ; preds = %62
  %65 = getelementptr inbounds nuw i8, ptr %51, i64 72, !dbg !1606
  %66 = load i32, ptr %65, align 8, !dbg !1606
  %67 = icmp ult i32 %66, %48, !dbg !1620
  %68 = tail call i32 @llvm.umin.i32(i32 %66, i32 %48), !dbg !1621
  %69 = select i1 %67, i32 %55, i32 %49, !dbg !1621
  br label %70, !dbg !1621

70:                                               ; preds = %64, %62, %59, %47
  %71 = phi i32 [ 0, %59 ], [ 0, %62 ], [ %68, %64 ], [ 0, %47 ]
  %72 = phi i32 [ %55, %59 ], [ %49, %62 ], [ %69, %64 ], [ %55, %47 ]
    #dbg_value(i32 %72, !1564, !DIExpression(), !1572)
    #dbg_value(i32 %71, !1565, !DIExpression(), !1572)
  %73 = or disjoint i64 %31, 2, !dbg !1622
    #dbg_value(i64 %73, !1563, !DIExpression(), !1572)
  %74 = getelementptr inbounds nuw %struct.PmEntry, ptr %28, i64 %73, !dbg !1623
    #dbg_value(ptr %74, !1566, !DIExpression(), !1594)
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 76, !dbg !1595
  %76 = load i32, ptr %75, align 4, !dbg !1595
  %77 = icmp eq i32 %76, 0, !dbg !1624
  %78 = trunc nuw nsw i64 %73 to i32, !dbg !1625
  br i1 %77, label %93, label %79, !dbg !1625

79:                                               ; preds = %70
  %80 = tail call i32 @memcmp(ptr noundef nonnull %74, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1599
  %81 = icmp eq i32 %80, 0, !dbg !1626
  br i1 %81, label %115, label %82, !dbg !1627

82:                                               ; preds = %79
  %83 = load i32, ptr %75, align 4, !dbg !1602
  %84 = icmp eq i32 %83, 0, !dbg !1628
  br i1 %84, label %93, label %85, !dbg !1629

85:                                               ; preds = %82
  %86 = icmp eq i32 %71, 0, !dbg !1630
  br i1 %86, label %93, label %87, !dbg !1631

87:                                               ; preds = %85
  %88 = getelementptr inbounds nuw i8, ptr %74, i64 72, !dbg !1606
  %89 = load i32, ptr %88, align 8, !dbg !1606
  %90 = icmp ult i32 %89, %71, !dbg !1632
  %91 = tail call i32 @llvm.umin.i32(i32 %89, i32 %71), !dbg !1633
  %92 = select i1 %90, i32 %78, i32 %72, !dbg !1633
  br label %93, !dbg !1633

93:                                               ; preds = %87, %85, %82, %70
  %94 = phi i32 [ 0, %82 ], [ 0, %85 ], [ %91, %87 ], [ 0, %70 ]
  %95 = phi i32 [ %78, %82 ], [ %72, %85 ], [ %92, %87 ], [ %78, %70 ]
    #dbg_value(i32 %95, !1564, !DIExpression(), !1572)
    #dbg_value(i32 %94, !1565, !DIExpression(), !1572)
  %96 = or disjoint i64 %31, 3, !dbg !1634
    #dbg_value(i64 %96, !1563, !DIExpression(), !1572)
  %97 = getelementptr inbounds nuw %struct.PmEntry, ptr %28, i64 %96, !dbg !1635
    #dbg_value(ptr %97, !1566, !DIExpression(), !1594)
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 76, !dbg !1595
  %99 = load i32, ptr %98, align 4, !dbg !1595
  %100 = icmp eq i32 %99, 0, !dbg !1636
  %101 = trunc nuw nsw i64 %96 to i32, !dbg !1637
  br i1 %100, label %115, label %102, !dbg !1637

102:                                              ; preds = %93
  %103 = tail call i32 @memcmp(ptr noundef nonnull %97, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1599
  %104 = icmp eq i32 %103, 0, !dbg !1638
  br i1 %104, label %115, label %105, !dbg !1639

105:                                              ; preds = %102
  %106 = load i32, ptr %98, align 4, !dbg !1602
  %107 = icmp eq i32 %106, 0, !dbg !1640
  br i1 %107, label %115, label %108, !dbg !1641

108:                                              ; preds = %105
  %109 = icmp eq i32 %94, 0, !dbg !1642
  br i1 %109, label %115, label %110, !dbg !1643

110:                                              ; preds = %108
  %111 = getelementptr inbounds nuw i8, ptr %97, i64 72, !dbg !1606
  %112 = load i32, ptr %111, align 8, !dbg !1606
  %113 = icmp ult i32 %112, %94, !dbg !1644
  %114 = select i1 %113, i32 %101, i32 %95, !dbg !1645
  br label %115, !dbg !1645

115:                                              ; preds = %93, %105, %108, %110, %102, %79, %56, %36
  %116 = phi i32 [ %78, %79 ], [ %30, %36 ], [ %55, %56 ], [ %101, %102 ], [ %101, %105 ], [ %95, %108 ], [ %114, %110 ], [ %101, %93 ], !dbg !1572
    #dbg_value(i32 %116, !1564, !DIExpression(), !1572)
  %117 = zext nneg i32 %116 to i64, !dbg !1646
  %118 = getelementptr inbounds nuw %struct.PmEntry, ptr %28, i64 %117, !dbg !1647
    #dbg_value(ptr %118, !1570, !DIExpression(), !1648)
  %119 = tail call ptr @memcpy(ptr noundef nonnull %118, ptr noundef nonnull %1, i64 noundef 60) #8, !dbg !1649
  %120 = getelementptr inbounds nuw i8, ptr %118, i64 60, !dbg !1650
  %121 = tail call ptr @memcpy(ptr noundef nonnull %120, ptr noundef %2, i64 noundef 12) #8, !dbg !1651
  %122 = getelementptr inbounds i32, ptr @pmStamp, i64 %27, !dbg !1652
  %123 = load i32, ptr %122, align 4, !dbg !1653
  %124 = add i32 %123, 1, !dbg !1654
  store i32 %124, ptr %122, align 4, !dbg !1655
  %125 = getelementptr inbounds nuw i8, ptr %118, i64 72, !dbg !1656
  store i32 %124, ptr %125, align 8, !dbg !1657
  %126 = getelementptr inbounds nuw i8, ptr %118, i64 76, !dbg !1658
  store i32 1, ptr %126, align 4, !dbg !1659
  ret void, !dbg !1660
}

declare !dbg !1661 dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

declare !dbg !1664 dso_local void @free(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: nounwind uwtable
define internal void @tcc_collect(ptr noundef %0, ptr noundef captures(none) %1) #0 !dbg !1668 {
    #dbg_value(ptr %0, !1670, !DIExpression(), !1678)
    #dbg_value(ptr %1, !1671, !DIExpression(), !1678)
    #dbg_value(ptr %1, !1672, !DIExpression(), !1678)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1679
  %4 = load i32, ptr %3, align 8, !dbg !1679
  %5 = icmp eq i32 %4, 0, !dbg !1681
  br i1 %5, label %6, label %37, !dbg !1682

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1683
  %8 = load i32, ptr %7, align 8, !dbg !1683
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1684
  %10 = load i32, ptr %9, align 4, !dbg !1684
  %11 = icmp eq i32 %8, %10, !dbg !1685
  br i1 %11, label %14, label %12, !dbg !1686

12:                                               ; preds = %6
  %13 = load ptr, ptr %1, align 8, !dbg !1687
  br label %29, !dbg !1686

14:                                               ; preds = %6
  %15 = icmp eq i32 %8, 0, !dbg !1688
  %16 = shl i32 %8, 1
  %17 = select i1 %15, i32 16, i32 %16, !dbg !1689
    #dbg_value(i32 %17, !1674, !DIExpression(), !1690)
  %18 = mul i32 %17, 144, !dbg !1691
  %19 = icmp ugt i32 %18, 16777216, !dbg !1693
  br i1 %19, label %20, label %21, !dbg !1694

20:                                               ; preds = %14
  store i32 1, ptr %3, align 8, !dbg !1695
  br label %37, !dbg !1697

21:                                               ; preds = %14
  %22 = load ptr, ptr %1, align 8, !dbg !1698
  %23 = zext nneg i32 %18 to i64, !dbg !1699
  %24 = tail call ptr @realloc(ptr noundef %22, i64 noundef %23) #8, !dbg !1700
    #dbg_value(ptr %24, !1677, !DIExpression(), !1690)
  %25 = icmp eq ptr %24, null, !dbg !1701
  br i1 %25, label %26, label %27, !dbg !1703

26:                                               ; preds = %21
  store i32 1, ptr %3, align 8, !dbg !1704
  br label %37, !dbg !1706

27:                                               ; preds = %21
  store ptr %24, ptr %1, align 8, !dbg !1707
  store i32 %17, ptr %9, align 4, !dbg !1708
  %28 = load i32, ptr %7, align 8, !dbg !1709
  br label %29

29:                                               ; preds = %12, %27
  %30 = phi i32 [ %8, %12 ], [ %28, %27 ], !dbg !1709
  %31 = phi ptr [ %13, %12 ], [ %24, %27 ], !dbg !1687
  %32 = add i32 %30, 1, !dbg !1710
  store i32 %32, ptr %7, align 8, !dbg !1711
  %33 = mul i32 %30, 36, !dbg !1712
  %34 = zext i32 %33 to i64, !dbg !1713
  %35 = getelementptr inbounds nuw float, ptr %31, i64 %34, !dbg !1713
  %36 = tail call ptr @memcpy(ptr noundef %35, ptr noundef %0, i64 noundef 144) #8, !dbg !1714
  br label %37, !dbg !1715

37:                                               ; preds = %20, %26, %2, %29
  ret void, !dbg !1716
}

; Function Attrs: nounwind uwtable
define internal fastcc ptr @tcc_make_bounds(ptr noundef readonly captures(none) %0, i32 noundef %1) unnamed_addr #0 !dbg !1717 {
    #dbg_value(ptr %0, !1721, !DIExpression(), !1740)
    #dbg_value(i32 %1, !1722, !DIExpression(), !1740)
  %3 = add i32 %1, 15, !dbg !1741
  %4 = lshr i32 %3, 4, !dbg !1742
    #dbg_value(i32 %4, !1725, !DIExpression(), !1740)
  %5 = add i32 %4, %1, !dbg !1743
  %6 = shl i32 %5, 4, !dbg !1744
  %7 = zext i32 %6 to i64, !dbg !1745
  %8 = tail call ptr @malloc(i64 noundef %7) #8, !dbg !1746
    #dbg_value(ptr %8, !1726, !DIExpression(), !1740)
  %9 = icmp eq ptr %8, null, !dbg !1747
  br i1 %9, label %154, label %10, !dbg !1749

10:                                               ; preds = %2
    #dbg_value(i32 0, !1723, !DIExpression(), !1740)
  %11 = icmp eq i32 %1, 0, !dbg !1750
  br i1 %11, label %154, label %12, !dbg !1751

12:                                               ; preds = %10
  %13 = zext i32 %1 to i64, !dbg !1752
  br label %18, !dbg !1753

14:                                               ; preds = %54
    #dbg_value(i32 0, !1723, !DIExpression(), !1740)
  %15 = icmp eq i32 %4, 0, !dbg !1754
  br i1 %15, label %154, label %16, !dbg !1755

16:                                               ; preds = %14
  %17 = zext nneg i32 %4 to i64, !dbg !1756
  br label %97, !dbg !1757

18:                                               ; preds = %12, %54
  %19 = phi i64 [ 0, %12 ], [ %88, %54 ]
    #dbg_value(i64 %19, !1723, !DIExpression(), !1740)
  %20 = mul i64 %19, 36, !dbg !1758
  %21 = and i64 %20, 4294967292, !dbg !1759
  %22 = getelementptr inbounds nuw float, ptr %0, i64 %21, !dbg !1760
    #dbg_value(ptr %22, !1727, !DIExpression(), !1761)
  %23 = shl i64 %19, 2, !dbg !1762
  %24 = and i64 %23, 4294967292, !dbg !1763
  %25 = getelementptr inbounds nuw float, ptr %8, i64 %24, !dbg !1764
    #dbg_value(ptr %25, !1731, !DIExpression(), !1761)
    #dbg_value(i64 0, !1724, !DIExpression(), !1740)
  %26 = load float, ptr %22, align 4, !dbg !1765
  %27 = tail call i32 @__fpclassifyf(float noundef %26) #8, !dbg !1769
  %28 = and i32 %27, 256, !dbg !1770
  %29 = icmp eq i32 %28, 0, !dbg !1771
  br i1 %29, label %90, label %96, !dbg !1772

30:                                               ; preds = %90
    #dbg_value(i64 1, !1724, !DIExpression(), !1740)
  %31 = getelementptr inbounds nuw i8, ptr %22, i64 48, !dbg !1765
  %32 = load float, ptr %31, align 4, !dbg !1765
  %33 = tail call i32 @__fpclassifyf(float noundef %32) #8, !dbg !1769
  %34 = and i32 %33, 256, !dbg !1770
  %35 = icmp eq i32 %34, 0, !dbg !1773
  br i1 %35, label %36, label %96, !dbg !1774

36:                                               ; preds = %30
  %37 = getelementptr inbounds nuw i8, ptr %22, i64 56, !dbg !1775
  %38 = load float, ptr %37, align 4, !dbg !1775
  %39 = tail call i32 @__fpclassifyf(float noundef %38) #8, !dbg !1776
  %40 = and i32 %39, 256, !dbg !1777
  %41 = icmp eq i32 %40, 0, !dbg !1778
    #dbg_value(i64 1, !1724, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1740)
  br i1 %41, label %42, label %96, !dbg !1779

42:                                               ; preds = %36
    #dbg_value(i64 2, !1724, !DIExpression(), !1740)
  %43 = getelementptr inbounds nuw i8, ptr %22, i64 96, !dbg !1765
  %44 = load float, ptr %43, align 4, !dbg !1765
  %45 = tail call i32 @__fpclassifyf(float noundef %44) #8, !dbg !1769
  %46 = and i32 %45, 256, !dbg !1770
  %47 = icmp eq i32 %46, 0, !dbg !1780
  br i1 %47, label %48, label %96, !dbg !1781

48:                                               ; preds = %42
  %49 = getelementptr inbounds nuw i8, ptr %22, i64 104, !dbg !1775
  %50 = load float, ptr %49, align 4, !dbg !1775
  %51 = tail call i32 @__fpclassifyf(float noundef %50) #8, !dbg !1776
  %52 = and i32 %51, 256, !dbg !1777
  %53 = icmp eq i32 %52, 0, !dbg !1782
    #dbg_value(i64 2, !1724, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1740)
  br i1 %53, label %54, label %96, !dbg !1783

54:                                               ; preds = %48
    #dbg_value(i32 poison, !1724, !DIExpression(), !1740)
  %55 = load float, ptr %22, align 4, !dbg !1784
  %56 = load float, ptr %31, align 4, !dbg !1785
  %57 = load float, ptr %43, align 4, !dbg !1786
    #dbg_value(float %56, !518, !DIExpression(), !1787)
    #dbg_value(float %57, !523, !DIExpression(), !1787)
  %58 = fcmp olt float %56, %57, !dbg !1789
  %59 = select i1 %58, float %56, float %57, !dbg !1790
    #dbg_value(float %55, !518, !DIExpression(), !1791)
    #dbg_value(float %59, !523, !DIExpression(), !1791)
  %60 = fcmp olt float %55, %59, !dbg !1793
  %61 = select i1 %60, float %55, float %59, !dbg !1794
  store float %61, ptr %25, align 4, !dbg !1795
  %62 = load float, ptr %91, align 4, !dbg !1796
  %63 = getelementptr inbounds nuw i8, ptr %22, i64 56, !dbg !1797
  %64 = load float, ptr %63, align 4, !dbg !1797
  %65 = getelementptr inbounds nuw i8, ptr %22, i64 104, !dbg !1798
  %66 = load float, ptr %65, align 4, !dbg !1798
    #dbg_value(float %64, !518, !DIExpression(), !1799)
    #dbg_value(float %66, !523, !DIExpression(), !1799)
  %67 = fcmp olt float %64, %66, !dbg !1801
  %68 = select i1 %67, float %64, float %66, !dbg !1802
    #dbg_value(float %62, !518, !DIExpression(), !1803)
    #dbg_value(float %68, !523, !DIExpression(), !1803)
  %69 = fcmp olt float %62, %68, !dbg !1805
  %70 = select i1 %69, float %62, float %68, !dbg !1806
  %71 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !1807
  store float %70, ptr %71, align 4, !dbg !1808
  %72 = load float, ptr %22, align 4, !dbg !1809
  %73 = load float, ptr %31, align 4, !dbg !1810
  %74 = load float, ptr %43, align 4, !dbg !1811
    #dbg_value(float %73, !532, !DIExpression(), !1812)
    #dbg_value(float %74, !535, !DIExpression(), !1812)
  %75 = fcmp ogt float %73, %74, !dbg !1814
  %76 = select i1 %75, float %73, float %74, !dbg !1815
    #dbg_value(float %72, !532, !DIExpression(), !1816)
    #dbg_value(float %76, !535, !DIExpression(), !1816)
  %77 = fcmp ogt float %72, %76, !dbg !1818
  %78 = select i1 %77, float %72, float %76, !dbg !1819
  %79 = getelementptr inbounds nuw i8, ptr %25, i64 8, !dbg !1820
  store float %78, ptr %79, align 4, !dbg !1821
  %80 = load float, ptr %91, align 4, !dbg !1822
  %81 = load float, ptr %63, align 4, !dbg !1823
  %82 = load float, ptr %65, align 4, !dbg !1824
    #dbg_value(float %81, !532, !DIExpression(), !1825)
    #dbg_value(float %82, !535, !DIExpression(), !1825)
  %83 = fcmp ogt float %81, %82, !dbg !1827
  %84 = select i1 %83, float %81, float %82, !dbg !1828
    #dbg_value(float %80, !532, !DIExpression(), !1829)
    #dbg_value(float %84, !535, !DIExpression(), !1829)
  %85 = fcmp ogt float %80, %84, !dbg !1831
  %86 = select i1 %85, float %80, float %84, !dbg !1832
  %87 = getelementptr inbounds nuw i8, ptr %25, i64 12, !dbg !1833
  store float %86, ptr %87, align 4, !dbg !1834
  %88 = add nuw nsw i64 %19, 1, !dbg !1835
    #dbg_value(i64 %88, !1723, !DIExpression(), !1740)
  %89 = icmp eq i64 %88, %13, !dbg !1752
  br i1 %89, label %14, label %18, !dbg !1836, !llvm.loop !1837

90:                                               ; preds = %18
  %91 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !1775
  %92 = load float, ptr %91, align 4, !dbg !1775
  %93 = tail call i32 @__fpclassifyf(float noundef %92) #8, !dbg !1776
  %94 = and i32 %93, 256, !dbg !1777
  %95 = icmp eq i32 %94, 0, !dbg !1839
    #dbg_value(i64 0, !1724, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1740)
  br i1 %95, label %30, label %96, !dbg !1840

96:                                               ; preds = %48, %42, %36, %30, %18, %90
  tail call void @free(ptr noundef nonnull %8) #8, !dbg !1841
  br label %154

97:                                               ; preds = %16, %150
  %98 = phi i64 [ 0, %16 ], [ %151, %150 ]
  %99 = phi i64 [ 1, %16 ], [ %152, %150 ]
    #dbg_value(i64 %98, !1723, !DIExpression(), !1740)
  %100 = trunc nuw nsw i64 %98 to i32, !dbg !1843
  %101 = add i32 %1, %100, !dbg !1843
  %102 = shl i32 %101, 2, !dbg !1844
  %103 = zext i32 %102 to i64, !dbg !1845
  %104 = getelementptr inbounds nuw float, ptr %8, i64 %103, !dbg !1846
    #dbg_value(ptr %104, !1732, !DIExpression(), !1847)
  %105 = shl i64 %98, 6, !dbg !1848
  %106 = and i64 %105, 4294967232, !dbg !1849
  %107 = getelementptr inbounds nuw float, ptr %8, i64 %106, !dbg !1849
  %108 = tail call ptr @memcpy(ptr noundef nonnull %104, ptr noundef nonnull %107, i64 noundef 16) #8, !dbg !1850
  %109 = shl i64 %98, 4, !dbg !1851
  %110 = or disjoint i64 %109, 1, !dbg !1852
    #dbg_value(i64 %110, !1724, !DIExpression(), !1740)
  %111 = trunc i64 %109 to i32, !dbg !1853
  %112 = add i32 %111, 16, !dbg !1853
  %113 = tail call i32 @llvm.umin.i32(i32 %1, i32 %112), !dbg !1853
  %114 = zext i32 %113 to i64, !dbg !1854
  %115 = icmp samesign ult i64 %110, %114, !dbg !1854
  br i1 %115, label %116, label %150, !dbg !1854

116:                                              ; preds = %97
  %117 = getelementptr inbounds nuw i8, ptr %104, i64 4
  %118 = getelementptr inbounds nuw i8, ptr %104, i64 8
  %119 = getelementptr inbounds nuw i8, ptr %104, i64 12
  %120 = load float, ptr %104, align 4
  %121 = load float, ptr %117, align 4
  %122 = load float, ptr %118, align 4
  %123 = load float, ptr %119, align 4
  br label %124, !dbg !1854

124:                                              ; preds = %116, %124
  %125 = phi i64 [ %99, %116 ], [ %148, %124 ], !dbg !1855
  %126 = phi float [ %123, %116 ], [ %147, %124 ], !dbg !1855
  %127 = phi float [ %122, %116 ], [ %143, %124 ], !dbg !1855
  %128 = phi float [ %121, %116 ], [ %139, %124 ], !dbg !1855
  %129 = phi float [ %120, %116 ], [ %135, %124 ], !dbg !1855
    #dbg_value(i64 %125, !1724, !DIExpression(), !1740)
  %130 = shl i64 %125, 2, !dbg !1855
  %131 = and i64 %130, 4294967292, !dbg !1856
  %132 = getelementptr inbounds nuw float, ptr %8, i64 %131, !dbg !1857
    #dbg_value(ptr %132, !1736, !DIExpression(), !1858)
  %133 = load float, ptr %132, align 4, !dbg !1859
    #dbg_value(float %129, !518, !DIExpression(), !1860)
    #dbg_value(float %133, !523, !DIExpression(), !1860)
  %134 = fcmp olt float %129, %133, !dbg !1862
  %135 = select i1 %134, float %129, float %133, !dbg !1863
  store float %135, ptr %104, align 4, !dbg !1864
  %136 = getelementptr inbounds nuw i8, ptr %132, i64 4, !dbg !1865
  %137 = load float, ptr %136, align 4, !dbg !1865
    #dbg_value(float %128, !518, !DIExpression(), !1866)
    #dbg_value(float %137, !523, !DIExpression(), !1866)
  %138 = fcmp olt float %128, %137, !dbg !1868
  %139 = select i1 %138, float %128, float %137, !dbg !1869
  store float %139, ptr %117, align 4, !dbg !1870
  %140 = getelementptr inbounds nuw i8, ptr %132, i64 8, !dbg !1871
  %141 = load float, ptr %140, align 4, !dbg !1871
    #dbg_value(float %127, !532, !DIExpression(), !1872)
    #dbg_value(float %141, !535, !DIExpression(), !1872)
  %142 = fcmp ogt float %127, %141, !dbg !1874
  %143 = select i1 %142, float %127, float %141, !dbg !1875
  store float %143, ptr %118, align 4, !dbg !1876
  %144 = getelementptr inbounds nuw i8, ptr %132, i64 12, !dbg !1877
  %145 = load float, ptr %144, align 4, !dbg !1877
    #dbg_value(float %126, !532, !DIExpression(), !1878)
    #dbg_value(float %145, !535, !DIExpression(), !1878)
  %146 = fcmp ogt float %126, %145, !dbg !1880
  %147 = select i1 %146, float %126, float %145, !dbg !1881
  store float %147, ptr %119, align 4, !dbg !1882
  %148 = add nuw nsw i64 %125, 1, !dbg !1883
    #dbg_value(i64 %148, !1724, !DIExpression(), !1740)
  %149 = icmp samesign ult i64 %148, %114, !dbg !1884
  br i1 %149, label %124, label %150, !dbg !1884, !llvm.loop !1885

150:                                              ; preds = %124, %97
  %151 = add nuw nsw i64 %98, 1, !dbg !1888
    #dbg_value(i64 %151, !1723, !DIExpression(), !1740)
  %152 = add nuw nsw i64 %99, 16, !dbg !1889
  %153 = icmp eq i64 %151, %17, !dbg !1756
  br i1 %153, label %154, label %97, !dbg !1889, !llvm.loop !1890

154:                                              ; preds = %150, %10, %14, %96, %2
  %155 = phi ptr [ null, %96 ], [ null, %2 ], [ %8, %14 ], [ %8, %10 ], [ %8, %150 ], !dbg !1740
  ret ptr %155, !dbg !1892
}

; Function Attrs: nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @td_remesh_top(ptr noundef nonnull %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) unnamed_addr #0 !dbg !1893 {
    #dbg_value(ptr poison, !481, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1943)
    #dbg_value(ptr poison, !481, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1943)
  %6 = alloca %struct.TdNext, align 8, !DIAssignID !1945
    #dbg_assign(i1 poison, !1930, !DIExpression(), !1945, ptr %6, !DIExpression(), !1946)
    #dbg_value(ptr %0, !1906, !DIExpression(), !1947)
    #dbg_value(ptr %1, !1907, !DIExpression(), !1947)
    #dbg_value(ptr %2, !1908, !DIExpression(), !1947)
    #dbg_value(ptr null, !1909, !DIExpression(), !1947)
    #dbg_value(ptr %3, !1910, !DIExpression(), !1947)
    #dbg_value(ptr %4, !1911, !DIExpression(), !1947)
  %7 = load i32, ptr %0, align 4, !dbg !1948
  %8 = icmp eq i32 %7, 0, !dbg !1950
  br i1 %8, label %140, label %9, !dbg !1951

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1952
  %11 = load i32, ptr %10, align 4, !dbg !1952
  %12 = icmp eq i32 %11, 0, !dbg !1953
  br i1 %12, label %140, label %13, !dbg !1954

13:                                               ; preds = %9
  %14 = load float, ptr %1, align 4, !dbg !1955
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1956
  %16 = load float, ptr %15, align 4, !dbg !1956
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !1957
  %18 = load float, ptr %17, align 4, !dbg !1957
    #dbg_value(float %16, !518, !DIExpression(), !1958)
    #dbg_value(float %18, !523, !DIExpression(), !1958)
  %19 = fcmp olt float %16, %18, !dbg !1960
  %20 = select i1 %19, float %16, float %18, !dbg !1961
    #dbg_value(float %14, !518, !DIExpression(), !1962)
    #dbg_value(float %20, !523, !DIExpression(), !1962)
  %21 = fcmp olt float %14, %20, !dbg !1964
  %22 = select i1 %21, float %14, float %20, !dbg !1965
    #dbg_value(float %22, !1914, !DIExpression(), !1947)
    #dbg_value(float %16, !532, !DIExpression(), !1966)
    #dbg_value(float %18, !535, !DIExpression(), !1966)
  %23 = fcmp ogt float %16, %18, !dbg !1968
  %24 = select i1 %23, float %16, float %18, !dbg !1969
    #dbg_value(float %14, !532, !DIExpression(), !1970)
    #dbg_value(float %24, !535, !DIExpression(), !1970)
  %25 = fcmp ogt float %14, %24, !dbg !1972
  %26 = select i1 %25, float %14, float %24, !dbg !1973
    #dbg_value(float %26, !1915, !DIExpression(), !1947)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1974
  %28 = load float, ptr %27, align 4, !dbg !1974
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1975
  %30 = load float, ptr %29, align 4, !dbg !1975
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !1976
  %32 = load float, ptr %31, align 4, !dbg !1976
    #dbg_value(float %30, !518, !DIExpression(), !1977)
    #dbg_value(float %32, !523, !DIExpression(), !1977)
  %33 = fcmp olt float %30, %32, !dbg !1979
  %34 = select i1 %33, float %30, float %32, !dbg !1980
    #dbg_value(float %28, !518, !DIExpression(), !1981)
    #dbg_value(float %34, !523, !DIExpression(), !1981)
  %35 = fcmp olt float %28, %34, !dbg !1983
  %36 = select i1 %35, float %28, float %34, !dbg !1984
    #dbg_value(float %36, !1916, !DIExpression(), !1947)
    #dbg_value(float %30, !532, !DIExpression(), !1985)
    #dbg_value(float %32, !535, !DIExpression(), !1985)
  %37 = fcmp ogt float %30, %32, !dbg !1987
  %38 = select i1 %37, float %30, float %32, !dbg !1988
    #dbg_value(float %28, !532, !DIExpression(), !1989)
    #dbg_value(float %38, !535, !DIExpression(), !1989)
  %39 = fcmp ogt float %28, %38, !dbg !1991
  %40 = select i1 %39, float %28, float %38, !dbg !1992
    #dbg_value(float %40, !1917, !DIExpression(), !1947)
    #dbg_value(i32 0, !1912, !DIExpression(), !1947)
  %41 = icmp sgt i32 %11, 0, !dbg !1993
  br i1 %41, label %42, label %140, !dbg !1994

42:                                               ; preds = %13
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 100
  %47 = fsub float %26, %22
  %48 = fsub float %40, %36
  %49 = fcmp ogt float %47, %48
  %50 = select i1 %49, float %47, float %48
  br label %51, !dbg !1994

51:                                               ; preds = %42, %135
  %52 = phi i32 [ %11, %42 ], [ %136, %135 ]
  %53 = phi i64 [ 0, %42 ], [ %137, %135 ]
    #dbg_value(i64 %53, !1912, !DIExpression(), !1947)
  %54 = getelementptr inbounds nuw %struct.TdScar, ptr %43, i64 %53, !dbg !1995
    #dbg_value(ptr %54, !1918, !DIExpression(), !1996)
    #dbg_value(ptr %54, !488, !DIExpression(), !1943)
    #dbg_value(ptr undef, !481, !DIExpression(), !1943)
  %55 = load float, ptr %54, align 4, !dbg !1997
  %56 = getelementptr inbounds nuw i8, ptr %54, i64 12, !dbg !1998
  %57 = load float, ptr %56, align 4, !dbg !1998
    #dbg_value(float %55, !518, !DIExpression(), !1999)
    #dbg_value(float %57, !523, !DIExpression(), !1999)
  %58 = fcmp olt float %55, %57, !dbg !2001
  %59 = select i1 %58, float %55, float %57, !dbg !2002
  %60 = getelementptr inbounds nuw i8, ptr %54, i64 20, !dbg !2003
  %61 = load float, ptr %60, align 4, !dbg !2003
  %62 = fsub float %59, %61, !dbg !2004
    #dbg_value(float %62, !1913, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1947)
  %63 = getelementptr inbounds nuw i8, ptr %54, i64 8, !dbg !2005
  %64 = load float, ptr %63, align 4, !dbg !2005
  %65 = getelementptr inbounds nuw i8, ptr %54, i64 16, !dbg !2006
  %66 = load float, ptr %65, align 4, !dbg !2006
    #dbg_value(float %64, !518, !DIExpression(), !2007)
    #dbg_value(float %66, !523, !DIExpression(), !2007)
  %67 = fcmp olt float %64, %66, !dbg !2009
  %68 = select i1 %67, float %64, float %66, !dbg !2010
  %69 = fsub float %68, %61, !dbg !2011
    #dbg_value(float %69, !1913, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1947)
    #dbg_value(float %55, !532, !DIExpression(), !2012)
    #dbg_value(float %57, !535, !DIExpression(), !2012)
  %70 = fcmp ogt float %55, %57, !dbg !2014
  %71 = select i1 %70, float %55, float %57, !dbg !2015
  %72 = fadd float %61, %71, !dbg !2016
    #dbg_value(float %72, !1913, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1947)
    #dbg_value(float %64, !532, !DIExpression(), !2017)
    #dbg_value(float %66, !535, !DIExpression(), !2017)
  %73 = fcmp ogt float %64, %66, !dbg !2019
  %74 = select i1 %73, float %64, float %66, !dbg !2020
  %75 = fadd float %61, %74, !dbg !2021
    #dbg_value(float %75, !1913, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1947)
  %76 = fcmp olt float %22, %72, !dbg !2022
  %77 = fcmp ogt float %26, %62
  %78 = select i1 %76, i1 %77, i1 false, !dbg !2023
  %79 = fcmp olt float %36, %75
  %80 = select i1 %78, i1 %79, i1 false, !dbg !2023
  %81 = fcmp ogt float %40, %69
  %82 = select i1 %80, i1 %81, i1 false, !dbg !2023
  br i1 %82, label %83, label %135, !dbg !2023

83:                                               ; preds = %51
  %84 = load float, ptr %44, align 4, !dbg !2024
  %85 = load float, ptr %45, align 4, !dbg !2025
  %86 = load float, ptr %46, align 4, !dbg !2026
    #dbg_value(float %85, !518, !DIExpression(), !2027)
    #dbg_value(float %86, !523, !DIExpression(), !2027)
  %87 = fcmp olt float %85, %86, !dbg !2029
  %88 = select i1 %87, float %85, float %86, !dbg !2030
    #dbg_value(float %84, !518, !DIExpression(), !2031)
    #dbg_value(float %88, !523, !DIExpression(), !2031)
  %89 = fcmp olt float %84, %88, !dbg !2033
  %90 = select i1 %89, float %84, float %88, !dbg !2034
    #dbg_value(float %90, !1922, !DIExpression(), !2035)
    #dbg_value(float %85, !532, !DIExpression(), !2036)
    #dbg_value(float %86, !535, !DIExpression(), !2036)
  %91 = fcmp ogt float %85, %86, !dbg !2038
  %92 = select i1 %91, float %85, float %86, !dbg !2039
    #dbg_value(float %84, !532, !DIExpression(), !2040)
    #dbg_value(float %92, !535, !DIExpression(), !2040)
  %93 = fcmp ogt float %84, %92, !dbg !2042
  %94 = select i1 %93, float %84, float %92, !dbg !2043
    #dbg_value(float %94, !1925, !DIExpression(), !2035)
  %95 = getelementptr inbounds nuw i8, ptr %54, i64 28, !dbg !2044
  %96 = load float, ptr %95, align 4, !dbg !2044
  %97 = tail call float @fabsf(float noundef %96) #8, !dbg !2045
  %98 = getelementptr inbounds nuw i8, ptr %54, i64 32, !dbg !2046
  %99 = load float, ptr %98, align 4, !dbg !2046
  %100 = tail call float @fabsf(float noundef %99) #8, !dbg !2047
  %101 = fadd float %97, %100, !dbg !2048
  %102 = load float, ptr %60, align 4, !dbg !2049
    #dbg_value(float %47, !532, !DIExpression(), !2050)
    #dbg_value(float %48, !535, !DIExpression(), !2050)
  %103 = fadd float %50, %102, !dbg !2052
  %104 = fmul float %101, %103, !dbg !2053
  %105 = fmul float %102, 0x3FF3333320000000, !dbg !2054
  %106 = fadd float %105, %104, !dbg !2055
  %107 = fadd float %106, 8.000000e+00, !dbg !2056
    #dbg_value(float %107, !1926, !DIExpression(), !2035)
  %108 = getelementptr inbounds nuw i8, ptr %54, i64 4, !dbg !2057
  %109 = load float, ptr %108, align 4, !dbg !2057
  %110 = fsub float %109, %107, !dbg !2058
  %111 = fcmp ult float %94, %110, !dbg !2059
  %112 = fadd float %109, %107
  %113 = fcmp ugt float %90, %112
  %114 = select i1 %111, i1 true, i1 %113, !dbg !2060
  br i1 %114, label %115, label %117, !dbg !2060

115:                                              ; preds = %83
  %116 = load i32, ptr %10, align 4, !dbg !2061
  br label %135, !dbg !2060

117:                                              ; preds = %83
  %118 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %119 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %120 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %121 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %122 = getelementptr inbounds nuw i8, ptr %6, i64 36
  %123 = getelementptr inbounds nuw i8, ptr %6, i64 40
  br label %124, !dbg !2062

124:                                              ; preds = %117, %129
  %125 = phi i64 [ 0, %117 ], [ %130, %129 ], !dbg !2063
    #dbg_value(i64 %125, !1927, !DIExpression(), !2064)
  %126 = load i32, ptr %10, align 4, !dbg !2065
  %127 = sext i32 %126 to i64, !dbg !2066
  %128 = icmp slt i64 %125, %127, !dbg !2066
  br i1 %128, label %129, label %140, !dbg !2062

129:                                              ; preds = %124
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !2067
  store ptr %0, ptr %6, align 8, !dbg !2068, !DIAssignID !2069
    #dbg_assign(ptr %0, !1930, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2069, ptr %6, !DIExpression(), !1946)
  store ptr %3, ptr %118, align 8, !dbg !2068, !DIAssignID !2070
    #dbg_assign(ptr %3, !1930, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !2070, ptr %118, !DIExpression(), !1946)
  store ptr %4, ptr %119, align 8, !dbg !2068, !DIAssignID !2071
    #dbg_assign(ptr %4, !1930, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !2071, ptr %119, !DIExpression(), !1946)
  store ptr %2, ptr %120, align 8, !dbg !2068, !DIAssignID !2072
    #dbg_assign(ptr %2, !1930, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !2072, ptr %120, !DIExpression(), !1946)
  %130 = add nuw nsw i64 %125, 1, !dbg !2073
  %131 = trunc nuw i64 %130 to i32, !dbg !2068
  store i32 %131, ptr %121, align 8, !dbg !2068, !DIAssignID !2074
    #dbg_assign(i64 %130, !1930, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2074, ptr %121, !DIExpression(), !1946)
  store i32 0, ptr %122, align 4, !dbg !2075, !DIAssignID !2076
    #dbg_assign(i32 0, !1930, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2076, ptr %122, !DIExpression(), !1946)
  store ptr null, ptr %123, align 8, !dbg !2068, !DIAssignID !2077
    #dbg_assign(ptr null, !1930, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !2077, ptr %123, !DIExpression(), !1946)
  %132 = getelementptr inbounds nuw %struct.TdScar, ptr %43, i64 %125, !dbg !2078
  %133 = call fastcc i32 @td_remesh_one(ptr noundef nonnull %132, ptr noundef nonnull %1, ptr noundef %2, ptr noundef null, ptr noundef %6) #9, !dbg !2080
  %134 = icmp eq i32 %133, 0, !dbg !2081
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !2082
  br i1 %134, label %124, label %140

135:                                              ; preds = %115, %51
  %136 = phi i32 [ %116, %115 ], [ %52, %51 ], !dbg !2061
  %137 = add nuw nsw i64 %53, 1, !dbg !2083
    #dbg_value(i64 %137, !1912, !DIExpression(), !1947)
  %138 = sext i32 %136 to i64, !dbg !2084
  %139 = icmp slt i64 %137, %138, !dbg !2084
  br i1 %139, label %51, label %140, !dbg !2085, !llvm.loop !2086

140:                                              ; preds = %135, %129, %124, %13, %5, %9
  %141 = phi i32 [ 1, %129 ], [ 0, %5 ], [ 0, %9 ], [ 0, %13 ], [ 0, %124 ], [ 0, %135 ], !dbg !1947
  ret i32 %141, !dbg !2089
}

declare !dbg !2090 dso_local float @fabsf(float noundef) local_unnamed_addr #2

; Function Attrs: nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @td_remesh_one(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, ptr noundef nonnull readonly captures(none) %4) unnamed_addr #0 !dbg !2093 {
  %6 = alloca [20 x [12 x float]], align 16, !DIAssignID !2215
    #dbg_assign(i1 poison, !2103, !DIExpression(), !2215, ptr %6, !DIExpression(), !2216)
  %7 = alloca [20 x [12 x float]], align 16, !DIAssignID !2217
    #dbg_assign(i1 poison, !2108, !DIExpression(), !2217, ptr %7, !DIExpression(), !2216)
  %8 = alloca [20 x [12 x float]], align 16, !DIAssignID !2218
    #dbg_assign(i1 poison, !2109, !DIExpression(), !2218, ptr %8, !DIExpression(), !2216)
    #dbg_value(ptr poison, !481, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2219)
    #dbg_value(ptr poison, !481, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2219)
  %9 = alloca [4 x float], align 16, !DIAssignID !2221
    #dbg_assign(i1 poison, !2123, !DIExpression(), !2221, ptr %9, !DIExpression(), !2216)
  %10 = alloca [20 x [12 x float]], align 16, !DIAssignID !2222
    #dbg_assign(i1 poison, !2179, !DIExpression(), !2222, ptr %10, !DIExpression(), !2223)
  %11 = alloca [2 x [3 x [17 x float]]], align 16, !DIAssignID !2224
    #dbg_assign(i1 poison, !2180, !DIExpression(), !2224, ptr %11, !DIExpression(), !2223)
  %12 = alloca [8 x float], align 16, !DIAssignID !2225
    #dbg_assign(i1 poison, !2195, !DIExpression(), !2225, ptr %12, !DIExpression(), !2226)
  %13 = alloca [11 x float], align 16, !DIAssignID !2227
    #dbg_assign(i1 poison, !2199, !DIExpression(), !2227, ptr %13, !DIExpression(), !2226)
    #dbg_value(ptr %0, !2097, !DIExpression(), !2216)
    #dbg_value(ptr %1, !2098, !DIExpression(), !2216)
    #dbg_value(ptr %2, !2099, !DIExpression(), !2216)
    #dbg_value(ptr %3, !2100, !DIExpression(), !2216)
    #dbg_value(ptr poison, !2101, !DIExpression(), !2216)
    #dbg_value(ptr %4, !2102, !DIExpression(), !2216)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !2228
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !2228
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #7, !dbg !2228
    #dbg_value(float 0.000000e+00, !2115, !DIExpression(), !2216)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2229
  %15 = load float, ptr %14, align 4, !dbg !2229
  %16 = load float, ptr %0, align 4, !dbg !2230
  %17 = fsub float %15, %16, !dbg !2231
    #dbg_value(float %17, !2116, !DIExpression(), !2216)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2232
  %19 = load float, ptr %18, align 4, !dbg !2232
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2233
  %21 = load float, ptr %20, align 4, !dbg !2233
  %22 = fsub float %19, %21, !dbg !2234
    #dbg_value(float %22, !2117, !DIExpression(), !2216)
  %23 = fmul float %17, %17, !dbg !2235
  %24 = fmul float %22, %22, !dbg !2236
  %25 = fadd float %23, %24, !dbg !2237
  %26 = tail call float @sqrtf(float noundef %25) #8, !dbg !2238
    #dbg_value(float %26, !2118, !DIExpression(), !2216)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #7, !dbg !2239
    #dbg_value(i32 3, !2133, !DIExpression(), !2216)
  %27 = load float, ptr %1, align 4, !dbg !2240
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2241
  %29 = load float, ptr %28, align 4, !dbg !2241
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !2242
  %31 = load float, ptr %30, align 4, !dbg !2242
    #dbg_value(float %29, !518, !DIExpression(), !2243)
    #dbg_value(float %31, !523, !DIExpression(), !2243)
  %32 = fcmp olt float %29, %31, !dbg !2245
  %33 = select i1 %32, float %29, float %31, !dbg !2246
    #dbg_value(float %27, !518, !DIExpression(), !2247)
    #dbg_value(float %33, !523, !DIExpression(), !2247)
  %34 = fcmp olt float %27, %33, !dbg !2249
  %35 = select i1 %34, float %27, float %33, !dbg !2250
    #dbg_value(float %35, !2111, !DIExpression(), !2216)
    #dbg_value(float %29, !532, !DIExpression(), !2251)
    #dbg_value(float %31, !535, !DIExpression(), !2251)
  %36 = fcmp ogt float %29, %31, !dbg !2253
  %37 = select i1 %36, float %29, float %31, !dbg !2254
    #dbg_value(float %27, !532, !DIExpression(), !2255)
    #dbg_value(float %37, !535, !DIExpression(), !2255)
  %38 = fcmp ogt float %27, %37, !dbg !2257
  %39 = select i1 %38, float %27, float %37, !dbg !2258
    #dbg_value(float %39, !2112, !DIExpression(), !2216)
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2259
  %41 = load float, ptr %40, align 4, !dbg !2259
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2260
  %43 = load float, ptr %42, align 4, !dbg !2260
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !2261
  %45 = load float, ptr %44, align 4, !dbg !2261
    #dbg_value(float %43, !518, !DIExpression(), !2262)
    #dbg_value(float %45, !523, !DIExpression(), !2262)
  %46 = fcmp olt float %43, %45, !dbg !2264
  %47 = select i1 %46, float %43, float %45, !dbg !2265
    #dbg_value(float %41, !518, !DIExpression(), !2266)
    #dbg_value(float %47, !523, !DIExpression(), !2266)
  %48 = fcmp olt float %41, %47, !dbg !2268
  %49 = select i1 %48, float %41, float %47, !dbg !2269
    #dbg_value(float %49, !2113, !DIExpression(), !2216)
    #dbg_value(float %43, !532, !DIExpression(), !2270)
    #dbg_value(float %45, !535, !DIExpression(), !2270)
  %50 = fcmp ogt float %43, %45, !dbg !2272
  %51 = select i1 %50, float %43, float %45, !dbg !2273
    #dbg_value(float %41, !532, !DIExpression(), !2274)
    #dbg_value(float %51, !535, !DIExpression(), !2274)
  %52 = fcmp ogt float %41, %51, !dbg !2276
  %53 = select i1 %52, float %41, float %51, !dbg !2277
    #dbg_value(float %53, !2114, !DIExpression(), !2216)
    #dbg_value(ptr %0, !488, !DIExpression(), !2219)
    #dbg_value(ptr undef, !481, !DIExpression(), !2219)
  %54 = load float, ptr %0, align 4, !dbg !2278
  %55 = load float, ptr %14, align 4, !dbg !2279
    #dbg_value(float %54, !518, !DIExpression(), !2280)
    #dbg_value(float %55, !523, !DIExpression(), !2280)
  %56 = fcmp olt float %54, %55, !dbg !2282
  %57 = select i1 %56, float %54, float %55, !dbg !2283
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2284
  %59 = load float, ptr %58, align 4, !dbg !2284
  %60 = fsub float %57, %59, !dbg !2285
    #dbg_value(float %60, !2110, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2216)
  %61 = load float, ptr %20, align 4, !dbg !2286
  %62 = load float, ptr %18, align 4, !dbg !2287
    #dbg_value(float %61, !518, !DIExpression(), !2288)
    #dbg_value(float %62, !523, !DIExpression(), !2288)
  %63 = fcmp olt float %61, %62, !dbg !2290
  %64 = select i1 %63, float %61, float %62, !dbg !2291
  %65 = fsub float %64, %59, !dbg !2292
    #dbg_value(float %65, !2110, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2216)
    #dbg_value(float %54, !532, !DIExpression(), !2293)
    #dbg_value(float %55, !535, !DIExpression(), !2293)
  %66 = fcmp ogt float %54, %55, !dbg !2295
  %67 = select i1 %66, float %54, float %55, !dbg !2296
  %68 = fadd float %59, %67, !dbg !2297
    #dbg_value(float %68, !2110, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2216)
    #dbg_value(float %61, !532, !DIExpression(), !2298)
    #dbg_value(float %62, !535, !DIExpression(), !2298)
  %69 = fcmp ogt float %61, %62, !dbg !2300
  %70 = select i1 %69, float %61, float %62, !dbg !2301
  %71 = fadd float %59, %70, !dbg !2302
    #dbg_value(float %71, !2110, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2216)
  %72 = fcmp ult float %35, %68, !dbg !2303
  %73 = fcmp ugt float %39, %60
  %74 = select i1 %72, i1 %73, i1 false, !dbg !2305
  %75 = fcmp ult float %49, %71
  %76 = select i1 %74, i1 %75, i1 false, !dbg !2305
  %77 = fcmp ugt float %53, %65
  %78 = select i1 %76, i1 %77, i1 false, !dbg !2305
  br i1 %78, label %79, label %789, !dbg !2305

79:                                               ; preds = %5
    #dbg_value(float 0.000000e+00, !2115, !DIExpression(), !2216)
    #dbg_value(i32 0, !2130, !DIExpression(), !2216)
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 28
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %83, !dbg !2306

83:                                               ; preds = %79, %155
  %84 = phi i64 [ 0, %79 ], [ %158, %155 ]
  %85 = phi float [ 0.000000e+00, %79 ], [ %157, %155 ]
    #dbg_value(float %85, !2115, !DIExpression(), !2216)
    #dbg_value(i64 %84, !2130, !DIExpression(), !2216)
  %86 = mul nuw nsw i64 %84, 48, !dbg !2307
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 %86, !dbg !2307
    #dbg_value(ptr %87, !2140, !DIExpression(), !2308)
  %88 = load float, ptr %87, align 4, !dbg !2309
    #dbg_value(float %88, !2311, !DIExpression(), !2314)
  %89 = tail call i32 @__fpclassifyf(float noundef %88) #8, !dbg !2316
  %90 = and i32 %89, 256, !dbg !2317
  %91 = icmp eq i32 %90, 0, !dbg !2318
  br i1 %91, label %92, label %789, !dbg !2319

92:                                               ; preds = %83
  %93 = tail call float @fabsf(float noundef %88) #8, !dbg !2320
  %94 = fcmp uge float %93, 1.000000e+06, !dbg !2321
  br i1 %94, label %789, label %95, !dbg !2322

95:                                               ; preds = %92
  %96 = getelementptr inbounds nuw i8, ptr %87, i64 4, !dbg !2323
  %97 = load float, ptr %96, align 4, !dbg !2323
    #dbg_value(float %97, !2311, !DIExpression(), !2324)
  %98 = tail call i32 @__fpclassifyf(float noundef %97) #8, !dbg !2326
  %99 = and i32 %98, 256, !dbg !2327
  %100 = icmp eq i32 %99, 0, !dbg !2328
  br i1 %100, label %101, label %789, !dbg !2329

101:                                              ; preds = %95
  %102 = tail call float @fabsf(float noundef %97) #8, !dbg !2330
  %103 = fcmp uge float %102, 1.000000e+06, !dbg !2331
  br i1 %103, label %789, label %104, !dbg !2332

104:                                              ; preds = %101
  %105 = getelementptr inbounds nuw i8, ptr %87, i64 8, !dbg !2333
  %106 = load float, ptr %105, align 4, !dbg !2333
    #dbg_value(float %106, !2311, !DIExpression(), !2334)
  %107 = tail call i32 @__fpclassifyf(float noundef %106) #8, !dbg !2336
  %108 = and i32 %107, 256, !dbg !2337
  %109 = icmp eq i32 %108, 0, !dbg !2338
  br i1 %109, label %110, label %789, !dbg !2339

110:                                              ; preds = %104
  %111 = tail call float @fabsf(float noundef %106) #8, !dbg !2340
  %112 = fcmp uge float %111, 1.000000e+06, !dbg !2341
  br i1 %112, label %789, label %113, !dbg !2342

113:                                              ; preds = %110
  %114 = load float, ptr %87, align 4, !dbg !2343
  %115 = load float, ptr %96, align 4, !dbg !2344
  %116 = load float, ptr %105, align 4, !dbg !2345
    #dbg_value(ptr %0, !2346, !DIExpression(), !2357)
    #dbg_value(float %114, !2351, !DIExpression(), !2357)
    #dbg_value(float %115, !2352, !DIExpression(), !2357)
    #dbg_value(float %116, !2353, !DIExpression(), !2357)
  %117 = load float, ptr %80, align 4, !dbg !2359
  %118 = load float, ptr %81, align 4, !dbg !2360
  %119 = load float, ptr %0, align 4, !dbg !2361
  %120 = fsub float %114, %119, !dbg !2362
  %121 = fmul float %118, %120, !dbg !2363
  %122 = fadd float %117, %121, !dbg !2364
  %123 = load float, ptr %82, align 4, !dbg !2365
  %124 = load float, ptr %20, align 4, !dbg !2366
  %125 = fsub float %116, %124, !dbg !2367
  %126 = fmul float %123, %125, !dbg !2368
  %127 = fadd float %122, %126, !dbg !2369
  %128 = fsub float %115, %127, !dbg !2370
    #dbg_value(float %128, !2354, !DIExpression(), !2357)
  %129 = load float, ptr %58, align 4, !dbg !2371
  %130 = fmul float %129, 0x3FD6666660000000, !dbg !2372
  %131 = fadd float %130, 3.000000e+00, !dbg !2373
    #dbg_value(float %131, !2355, !DIExpression(), !2357)
  %132 = fmul float %129, 0x3FE3333320000000, !dbg !2374
  %133 = fadd float %132, 3.000000e+00, !dbg !2375
    #dbg_value(float %133, !2356, !DIExpression(), !2357)
  %134 = fneg float %131, !dbg !2376
  %135 = fcmp olt float %128, %134, !dbg !2378
  br i1 %135, label %136, label %145, !dbg !2379

136:                                              ; preds = %113
  %137 = fneg float %128, !dbg !2380
  %138 = fsub float %137, %131, !dbg !2381
  %139 = fdiv float %138, %131, !dbg !2382
  %140 = fsub float 1.000000e+00, %139, !dbg !2383
    #dbg_value(float %140, !2384, !DIExpression(), !2391)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !2391)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !2391)
  %141 = fcmp olt float %140, 0.000000e+00, !dbg !2393
  %142 = fcmp ogt float %140, 1.000000e+00, !dbg !2394
  %143 = select i1 %142, float 1.000000e+00, float %140, !dbg !2394
  %144 = select i1 %141, float 0.000000e+00, float %143, !dbg !2394
  br label %155, !dbg !2395

145:                                              ; preds = %113
  %146 = fcmp ogt float %128, %133, !dbg !2396
  br i1 %146, label %147, label %155, !dbg !2398

147:                                              ; preds = %145
  %148 = fsub float %128, %133, !dbg !2399
  %149 = fdiv float %148, %133, !dbg !2400
  %150 = fsub float 1.000000e+00, %149, !dbg !2401
    #dbg_value(float %150, !2384, !DIExpression(), !2402)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !2402)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !2402)
  %151 = fcmp olt float %150, 0.000000e+00, !dbg !2404
  %152 = fcmp ogt float %150, 1.000000e+00, !dbg !2405
  %153 = select i1 %152, float 1.000000e+00, float %150, !dbg !2405
  %154 = select i1 %151, float 0.000000e+00, float %153, !dbg !2405
  br label %155, !dbg !2406

155:                                              ; preds = %136, %145, %147
  %156 = phi float [ %144, %136 ], [ %154, %147 ], [ 1.000000e+00, %145 ], !dbg !2357
  %157 = fadd float %85, %156, !dbg !2407
    #dbg_value(float %157, !2115, !DIExpression(), !2216)
  %158 = add nuw nsw i64 %84, 1, !dbg !2408
    #dbg_value(i64 %158, !2130, !DIExpression(), !2216)
  %159 = icmp eq i64 %158, 3, !dbg !2409
  br i1 %159, label %160, label %83, !dbg !2410, !llvm.loop !2411

160:                                              ; preds = %155
  %161 = fcmp ugt float %157, 0.000000e+00, !dbg !2414
  br i1 %161, label %207, label %162, !dbg !2415

162:                                              ; preds = %160
  %163 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2416
  %164 = load float, ptr %163, align 4, !dbg !2416
  %165 = load float, ptr %1, align 4, !dbg !2417
  %166 = fsub float %165, %119, !dbg !2418
  %167 = fmul float %118, %166, !dbg !2419
  %168 = fadd float %117, %167, !dbg !2420
  %169 = load float, ptr %40, align 4, !dbg !2421
  %170 = fsub float %169, %124, !dbg !2422
  %171 = fmul float %123, %170, !dbg !2423
  %172 = fadd float %168, %171, !dbg !2424
  %173 = fsub float %164, %172, !dbg !2425
    #dbg_value(float %173, !2144, !DIExpression(), !2426)
  %174 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !2427
  %175 = load float, ptr %174, align 4, !dbg !2427
  %176 = load float, ptr %28, align 4, !dbg !2428
  %177 = fsub float %176, %119, !dbg !2429
  %178 = fmul float %118, %177, !dbg !2430
  %179 = fadd float %117, %178, !dbg !2431
  %180 = load float, ptr %42, align 4, !dbg !2432
  %181 = fsub float %180, %124, !dbg !2433
  %182 = fmul float %123, %181, !dbg !2434
  %183 = fadd float %179, %182, !dbg !2435
  %184 = fsub float %175, %183, !dbg !2436
    #dbg_value(float %184, !2147, !DIExpression(), !2426)
  %185 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2437
  %186 = load float, ptr %185, align 4, !dbg !2437
  %187 = load float, ptr %30, align 4, !dbg !2438
  %188 = fsub float %187, %119, !dbg !2439
  %189 = fmul float %118, %188, !dbg !2440
  %190 = fadd float %117, %189, !dbg !2441
  %191 = load float, ptr %44, align 4, !dbg !2442
  %192 = fsub float %191, %124, !dbg !2443
  %193 = fmul float %123, %192, !dbg !2444
  %194 = fadd float %190, %193, !dbg !2445
  %195 = fsub float %186, %194, !dbg !2446
    #dbg_value(float %195, !2148, !DIExpression(), !2426)
  %196 = fcmp olt float %173, 0.000000e+00, !dbg !2447
  %197 = fcmp olt float %184, 0.000000e+00
  %198 = select i1 %196, i1 %197, i1 false, !dbg !2449
  %199 = fcmp olt float %195, 0.000000e+00
  %200 = select i1 %198, i1 %199, i1 false, !dbg !2449
  br i1 %200, label %789, label %201, !dbg !2449

201:                                              ; preds = %162
  %202 = fcmp ogt float %173, 0.000000e+00, !dbg !2450
  %203 = fcmp ogt float %184, 0.000000e+00
  %204 = select i1 %202, i1 %203, i1 false, !dbg !2451
  %205 = fcmp ogt float %195, 0.000000e+00
  %206 = select i1 %204, i1 %205, i1 false, !dbg !2451
  br i1 %206, label %789, label %207, !dbg !2451

207:                                              ; preds = %201, %160
  %208 = fcmp ogt float %26, 0x3F9EB851E0000000, !dbg !2452
  %209 = fdiv float %17, %26, !dbg !2454
  %210 = fdiv float %22, %26, !dbg !2454
  %211 = select i1 %208, float %26, float 0.000000e+00, !dbg !2454
  %212 = select i1 %208, float %210, float 0.000000e+00, !dbg !2454
  %213 = select i1 %208, float %209, float 1.000000e+00, !dbg !2454
    #dbg_value(float %213, !2116, !DIExpression(), !2216)
    #dbg_value(float %212, !2117, !DIExpression(), !2216)
    #dbg_value(float %211, !2118, !DIExpression(), !2216)
    #dbg_value(float %257, !2119, !DIExpression(), !2216)
    #dbg_value(float %213, !2120, !DIExpression(), !2216)
  %214 = fmul float %213, %119, !dbg !2455
  %215 = fmul float %212, %124, !dbg !2456
  %216 = fadd float %214, %215, !dbg !2457
    #dbg_value(float %216, !2121, !DIExpression(), !2216)
  %217 = fmul float %213, %124, !dbg !2458
  %218 = fmul float %212, %119, !dbg !2459
  %219 = fsub float %217, %218, !dbg !2459
    #dbg_value(float %219, !2122, !DIExpression(), !2216)
  %220 = fsub float %216, %129, !dbg !2460
  store float %220, ptr %9, align 16, !dbg !2461, !DIAssignID !2462
    #dbg_assign(float %220, !2123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2462, ptr %9, !DIExpression(), !2216)
  %221 = fadd float %211, %216, !dbg !2463
  %222 = fadd float %129, %221, !dbg !2464
  %223 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !2465
  store float %222, ptr %223, align 4, !dbg !2466, !DIAssignID !2467
    #dbg_assign(float %222, !2123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2467, ptr %223, !DIExpression(), !2216)
  %224 = fsub float %219, %129, !dbg !2468
  %225 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2469
  store float %224, ptr %225, align 8, !dbg !2470, !DIAssignID !2471
    #dbg_assign(float %224, !2123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2471, ptr %225, !DIExpression(), !2216)
  %226 = fadd float %129, %219, !dbg !2472
  %227 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !2473
  store float %226, ptr %227, align 4, !dbg !2474, !DIAssignID !2475
    #dbg_assign(float %226, !2123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2475, ptr %227, !DIExpression(), !2216)
    #dbg_value(ptr %6, !2476, !DIExpression(), !2486)
    #dbg_value(ptr %1, !2481, !DIExpression(), !2486)
    #dbg_value(ptr %6, !2483, !DIExpression(), !2486)
    #dbg_value(ptr %1, !2485, !DIExpression(), !2486)
    #dbg_value(i32 144, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  br label %228, !dbg !2488

228:                                              ; preds = %228, %207
  %229 = phi ptr [ %1, %207 ], [ %252, %228 ]
  %230 = phi i64 [ 0, %207 ], [ %254, %228 ]
  %231 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !2489
    #dbg_value(ptr %229, !2485, !DIExpression(), !2486)
    #dbg_value(ptr %231, !2483, !DIExpression(), !2486)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %232 = getelementptr inbounds nuw i8, ptr %229, i64 1, !dbg !2489
    #dbg_value(ptr %232, !2485, !DIExpression(), !2486)
  %233 = load i8, ptr %229, align 1, !dbg !2490
    #dbg_value(!DIArgList(ptr %6, i64 %230), !2483, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_or, DW_OP_plus, DW_OP_stack_value), !2486)
  store i8 %233, ptr %231, align 2, !dbg !2491
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %234 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !2492
  %235 = getelementptr inbounds nuw i8, ptr %234, i64 1, !dbg !2492
    #dbg_value(ptr %235, !2483, !DIExpression(), !2486)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %236 = getelementptr inbounds nuw i8, ptr %229, i64 2, !dbg !2492
    #dbg_value(ptr %236, !2485, !DIExpression(), !2486)
  %237 = load i8, ptr %232, align 1, !dbg !2493
    #dbg_value(!DIArgList(ptr %6, i64 %230), !2483, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 2, DW_OP_plus, DW_OP_stack_value), !2486)
  store i8 %237, ptr %235, align 1, !dbg !2494
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %238 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !2495
  %239 = getelementptr inbounds nuw i8, ptr %238, i64 2, !dbg !2495
    #dbg_value(ptr %239, !2483, !DIExpression(), !2486)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %240 = getelementptr inbounds nuw i8, ptr %229, i64 3, !dbg !2495
    #dbg_value(ptr %240, !2485, !DIExpression(), !2486)
  %241 = load i8, ptr %236, align 1, !dbg !2496
    #dbg_value(!DIArgList(ptr %6, i64 %230), !2483, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 3, DW_OP_plus, DW_OP_stack_value), !2486)
  store i8 %241, ptr %239, align 2, !dbg !2497
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %242 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !2498
  %243 = getelementptr inbounds nuw i8, ptr %242, i64 3, !dbg !2498
    #dbg_value(ptr %243, !2483, !DIExpression(), !2486)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %244 = getelementptr inbounds nuw i8, ptr %229, i64 4, !dbg !2498
    #dbg_value(ptr %244, !2485, !DIExpression(), !2486)
  %245 = load i8, ptr %240, align 1, !dbg !2499
    #dbg_value(!DIArgList(ptr %6, i64 %230), !2483, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 4, DW_OP_plus, DW_OP_stack_value), !2486)
  store i8 %245, ptr %243, align 1, !dbg !2500
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %246 = getelementptr inbounds nuw i8, ptr %6, i64 %230, !dbg !2501
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 4, !dbg !2501
    #dbg_value(ptr %247, !2483, !DIExpression(), !2486)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %248 = getelementptr inbounds nuw i8, ptr %229, i64 5, !dbg !2501
    #dbg_value(ptr %248, !2485, !DIExpression(), !2486)
  %249 = load i8, ptr %244, align 1, !dbg !2502
  %250 = add nuw nsw i64 %230, 5, !dbg !2503
    #dbg_value(!DIArgList(ptr %6, i64 %250), !2483, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2486)
  store i8 %249, ptr %247, align 2, !dbg !2504
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %251 = getelementptr inbounds nuw i8, ptr %6, i64 %250, !dbg !2505
    #dbg_value(ptr %251, !2483, !DIExpression(), !2486)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %252 = getelementptr inbounds nuw i8, ptr %229, i64 6, !dbg !2505
    #dbg_value(ptr %252, !2485, !DIExpression(), !2486)
  %253 = load i8, ptr %248, align 1, !dbg !2506
  %254 = add nuw nsw i64 %230, 6, !dbg !2507
    #dbg_value(!DIArgList(ptr %6, i64 %254), !2483, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !2486)
  store i8 %253, ptr %251, align 1, !dbg !2508
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2486)
  %255 = icmp eq i64 %250, 143, !dbg !2509
  br i1 %255, label %256, label %228, !dbg !2510, !llvm.loop !2511

256:                                              ; preds = %228
  %257 = fneg float %212, !dbg !2514
  br label %258, !dbg !2515

258:                                              ; preds = %256, %328
  %259 = phi i64 [ 0, %256 ], [ %329, %328 ]
  %260 = phi i32 [ 3, %256 ], [ %274, %328 ]
    #dbg_value(i64 %259, !2132, !DIExpression(), !2216)
    #dbg_value(i32 %260, !2133, !DIExpression(), !2216)
  %261 = icmp samesign ult i64 %259, 2, !dbg !2516
  %262 = select i1 %261, float %213, float %257, !dbg !2517
    #dbg_value(float %262, !2149, !DIExpression(), !2518)
  %263 = select i1 %261, float %212, float %213, !dbg !2519
    #dbg_value(float %263, !2153, !DIExpression(), !2518)
  %264 = and i64 %259, 1, !dbg !2520
  %265 = icmp eq i64 %264, 0, !dbg !2520
  %266 = select i1 %265, i32 -1, i32 1, !dbg !2521
  %267 = select i1 %265, i32 1, i32 -1, !dbg !2521
    #dbg_value(i32 %267, !2154, !DIExpression(), !2518)
  %268 = getelementptr inbounds nuw float, ptr %9, i64 %259, !dbg !2522
  %269 = load float, ptr %268, align 4, !dbg !2522
  %270 = call fastcc i32 @td_clip(ptr noundef %7, ptr noundef %6, i32 noundef %260, float noundef %262, float noundef %263, float noundef %269, i32 noundef %266) #9, !dbg !2523
    #dbg_value(i32 %270, !2155, !DIExpression(), !2518)
  %271 = icmp sgt i32 %270, 2, !dbg !2524
  br i1 %271, label %272, label %273, !dbg !2526

272:                                              ; preds = %258
  call fastcc void @td_fan(ptr noundef %7, i32 noundef %270, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef %2, ptr noundef %3, ptr noundef %4) #9, !dbg !2527
  br label %273, !dbg !2527

273:                                              ; preds = %272, %258
  %274 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %6, i32 noundef %260, float noundef %262, float noundef %263, float noundef %269, i32 noundef %267) #9, !dbg !2528
    #dbg_value(i32 %274, !2155, !DIExpression(), !2518)
    #dbg_value(ptr %6, !2476, !DIExpression(), !2529)
    #dbg_value(ptr %8, !2481, !DIExpression(), !2529)
    #dbg_value(ptr %6, !2483, !DIExpression(), !2529)
    #dbg_value(ptr %8, !2485, !DIExpression(), !2529)
    #dbg_value(i32 %274, !2482, !DIExpression(DW_OP_constu, 48, DW_OP_mul, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2529)
  %275 = icmp sgt i32 %274, 0, !dbg !2531
  br i1 %275, label %276, label %789, !dbg !2532

276:                                              ; preds = %273
  %277 = mul i32 %274, 48, !dbg !2533
    #dbg_value(i32 %277, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2529)
  %278 = icmp ne i32 %277, 0, !dbg !2534
  %279 = sext i1 %278 to i32, !dbg !2534
  %280 = add i32 %277, %279, !dbg !2534
  %281 = zext i32 %280 to i64, !dbg !2534
  %282 = getelementptr i8, ptr %8, i64 %281, !dbg !2534
  %283 = add nuw nsw i64 %281, 1, !dbg !2534
  %284 = and i64 %283, 7, !dbg !2534
  %285 = and i64 %281, 7, !dbg !2534
  %286 = icmp eq i64 %285, 7, !dbg !2534
  br i1 %286, label %296, label %287, !dbg !2534

287:                                              ; preds = %276, %287
  %288 = phi ptr [ %291, %287 ], [ %8, %276 ]
  %289 = phi ptr [ %293, %287 ], [ %6, %276 ]
  %290 = phi i64 [ %294, %287 ], [ 0, %276 ]
    #dbg_value(ptr %288, !2485, !DIExpression(), !2529)
    #dbg_value(ptr %289, !2483, !DIExpression(), !2529)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2529)
  %291 = getelementptr inbounds nuw i8, ptr %288, i64 1, !dbg !2535
    #dbg_value(ptr %291, !2485, !DIExpression(), !2529)
  %292 = load i8, ptr %288, align 1, !dbg !2536
  %293 = getelementptr inbounds nuw i8, ptr %289, i64 1, !dbg !2537
    #dbg_value(ptr %293, !2483, !DIExpression(), !2529)
  store i8 %292, ptr %289, align 1, !dbg !2538
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2529)
  %294 = add i64 %290, 1, !dbg !2539
  %295 = icmp eq i64 %294, %284, !dbg !2539
  br i1 %295, label %296, label %287, !dbg !2539, !llvm.loop !2540

296:                                              ; preds = %287, %276
  %297 = phi ptr [ %8, %276 ], [ %291, %287 ]
  %298 = phi ptr [ %6, %276 ], [ %293, %287 ]
  %299 = icmp ult i32 %280, 7, !dbg !2534
  br i1 %299, label %328, label %300, !dbg !2534

300:                                              ; preds = %296, %300
  %301 = phi ptr [ %324, %300 ], [ %297, %296 ]
  %302 = phi ptr [ %326, %300 ], [ %298, %296 ]
    #dbg_value(ptr %301, !2485, !DIExpression(), !2529)
    #dbg_value(ptr %302, !2483, !DIExpression(), !2529)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2529)
  %303 = getelementptr inbounds nuw i8, ptr %301, i64 1, !dbg !2542
    #dbg_value(ptr %303, !2485, !DIExpression(), !2529)
  %304 = load i8, ptr %301, align 1, !dbg !2543
  %305 = getelementptr inbounds nuw i8, ptr %302, i64 1, !dbg !2544
    #dbg_value(ptr %305, !2483, !DIExpression(), !2529)
  store i8 %304, ptr %302, align 1, !dbg !2545
  %306 = getelementptr inbounds nuw i8, ptr %301, i64 2, !dbg !2546
    #dbg_value(ptr %306, !2485, !DIExpression(), !2529)
  %307 = load i8, ptr %303, align 1, !dbg !2547
  %308 = getelementptr inbounds nuw i8, ptr %302, i64 2, !dbg !2548
    #dbg_value(ptr %308, !2483, !DIExpression(), !2529)
  store i8 %307, ptr %305, align 1, !dbg !2549
  %309 = getelementptr inbounds nuw i8, ptr %301, i64 3, !dbg !2550
    #dbg_value(ptr %309, !2485, !DIExpression(), !2529)
  %310 = load i8, ptr %306, align 1, !dbg !2551
  %311 = getelementptr inbounds nuw i8, ptr %302, i64 3, !dbg !2552
    #dbg_value(ptr %311, !2483, !DIExpression(), !2529)
  store i8 %310, ptr %308, align 1, !dbg !2553
  %312 = getelementptr inbounds nuw i8, ptr %301, i64 4, !dbg !2554
    #dbg_value(ptr %312, !2485, !DIExpression(), !2529)
  %313 = load i8, ptr %309, align 1, !dbg !2555
  %314 = getelementptr inbounds nuw i8, ptr %302, i64 4, !dbg !2556
    #dbg_value(ptr %314, !2483, !DIExpression(), !2529)
  store i8 %313, ptr %311, align 1, !dbg !2557
  %315 = getelementptr inbounds nuw i8, ptr %301, i64 5, !dbg !2558
    #dbg_value(ptr %315, !2485, !DIExpression(), !2529)
  %316 = load i8, ptr %312, align 1, !dbg !2559
  %317 = getelementptr inbounds nuw i8, ptr %302, i64 5, !dbg !2560
    #dbg_value(ptr %317, !2483, !DIExpression(), !2529)
  store i8 %316, ptr %314, align 1, !dbg !2561
  %318 = getelementptr inbounds nuw i8, ptr %301, i64 6, !dbg !2562
    #dbg_value(ptr %318, !2485, !DIExpression(), !2529)
  %319 = load i8, ptr %315, align 1, !dbg !2563
  %320 = getelementptr inbounds nuw i8, ptr %302, i64 6, !dbg !2564
    #dbg_value(ptr %320, !2483, !DIExpression(), !2529)
  store i8 %319, ptr %317, align 1, !dbg !2565
  %321 = getelementptr inbounds nuw i8, ptr %301, i64 7, !dbg !2566
    #dbg_value(ptr %321, !2485, !DIExpression(), !2529)
  %322 = load i8, ptr %318, align 1, !dbg !2567
  %323 = getelementptr inbounds nuw i8, ptr %302, i64 7, !dbg !2568
    #dbg_value(ptr %323, !2483, !DIExpression(), !2529)
  store i8 %322, ptr %320, align 1, !dbg !2569
  %324 = getelementptr inbounds nuw i8, ptr %301, i64 8, !dbg !2570
    #dbg_value(ptr %324, !2485, !DIExpression(), !2529)
  %325 = load i8, ptr %321, align 1, !dbg !2571
  %326 = getelementptr inbounds nuw i8, ptr %302, i64 8, !dbg !2572
    #dbg_value(ptr %326, !2483, !DIExpression(), !2529)
  store i8 %325, ptr %323, align 1, !dbg !2573
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2529)
  %327 = icmp eq ptr %321, %282, !dbg !2574
  br i1 %327, label %328, label %300, !dbg !2575, !llvm.loop !2576

328:                                              ; preds = %300, %296
    #dbg_value(i32 %274, !2133, !DIExpression(), !2216)
  %329 = add nuw nsw i64 %259, 1, !dbg !2578
    #dbg_value(i64 %329, !2132, !DIExpression(), !2216)
  %330 = icmp samesign ult i64 %259, 3, !dbg !2579
  %331 = icmp samesign ugt i32 %274, 2, !dbg !2580
  %332 = and i1 %331, %330, !dbg !2580
  br i1 %332, label %258, label %333, !dbg !2581, !llvm.loop !2582

333:                                              ; preds = %328
  %334 = icmp samesign ult i32 %274, 3, !dbg !2584
  br i1 %334, label %789, label %335, !dbg !2586

335:                                              ; preds = %333
  %336 = load float, ptr %58, align 4, !dbg !2587
  %337 = fdiv float %336, 4.500000e+00, !dbg !2588
  %338 = tail call float @ceilf(float noundef %337) #8, !dbg !2589
  %339 = fptosi float %338 to i32, !dbg !2590
    #dbg_value(i32 %339, !2135, !DIExpression(), !2216)
  %340 = tail call i32 @llvm.smax.i32(i32 %339, i32 8), !dbg !2591
    #dbg_value(i32 %340, !2135, !DIExpression(), !2216)
  %341 = tail call i32 @llvm.umin.i32(i32 %340, i32 16), !dbg !2593
    #dbg_value(i32 %341, !2135, !DIExpression(), !2216)
  %342 = load float, ptr %58, align 4, !dbg !2595
  %343 = fmul float %342, 2.000000e+00, !dbg !2596
  %344 = fadd float %211, %343, !dbg !2597
  %345 = uitofp nneg i32 %341 to float, !dbg !2598
  %346 = fdiv float %343, %345, !dbg !2599
  %347 = fdiv float %344, %346, !dbg !2600
  %348 = tail call float @ceilf(float noundef %347) #8, !dbg !2601
    #dbg_value(i32 %389, !2134, !DIExpression(), !2216)
  %349 = load float, ptr %58, align 4, !dbg !2602
    #dbg_value(float %393, !2124, !DIExpression(), !2216)
    #dbg_value(float %394, !2125, !DIExpression(), !2216)
  %350 = load float, ptr %6, align 16, !dbg !2603
  %351 = fmul float %213, %350, !dbg !2604
  %352 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2605
  %353 = load float, ptr %352, align 8, !dbg !2605
  %354 = fmul float %212, %353, !dbg !2606
  %355 = fadd float %351, %354, !dbg !2607
    #dbg_value(float %355, !2127, !DIExpression(), !2216)
    #dbg_value(float %355, !2126, !DIExpression(), !2216)
  %356 = fmul float %213, %353, !dbg !2608
  %357 = fmul float %212, %350, !dbg !2609
  %358 = fsub float %356, %357, !dbg !2609
    #dbg_value(float %358, !2129, !DIExpression(), !2216)
    #dbg_value(float %358, !2128, !DIExpression(), !2216)
    #dbg_value(i32 1, !2130, !DIExpression(), !2216)
  %359 = zext nneg i32 %274 to i64, !dbg !2610
  br label %360, !dbg !2611

360:                                              ; preds = %335, %360
  %361 = phi i64 [ 1, %335 ], [ %384, %360 ]
  %362 = phi float [ %355, %335 ], [ %377, %360 ]
  %363 = phi float [ %355, %335 ], [ %379, %360 ]
  %364 = phi float [ %358, %335 ], [ %381, %360 ]
  %365 = phi float [ %358, %335 ], [ %383, %360 ]
    #dbg_value(float %362, !2126, !DIExpression(), !2216)
    #dbg_value(float %363, !2127, !DIExpression(), !2216)
    #dbg_value(float %364, !2128, !DIExpression(), !2216)
    #dbg_value(float %365, !2129, !DIExpression(), !2216)
    #dbg_value(i64 %361, !2130, !DIExpression(), !2216)
  %366 = getelementptr inbounds nuw [12 x float], ptr %6, i64 %361, !dbg !2612
  %367 = load float, ptr %366, align 16, !dbg !2612
  %368 = fmul float %213, %367, !dbg !2613
  %369 = getelementptr inbounds nuw i8, ptr %366, i64 8, !dbg !2614
  %370 = load float, ptr %369, align 8, !dbg !2614
  %371 = fmul float %212, %370, !dbg !2615
  %372 = fadd float %368, %371, !dbg !2616
    #dbg_value(float %372, !2156, !DIExpression(), !2617)
  %373 = fmul float %213, %370, !dbg !2618
  %374 = fmul float %212, %367, !dbg !2619
  %375 = fsub float %373, %374, !dbg !2619
    #dbg_value(float %375, !2160, !DIExpression(), !2617)
    #dbg_value(float %362, !518, !DIExpression(), !2620)
    #dbg_value(float %372, !523, !DIExpression(), !2620)
  %376 = fcmp olt float %362, %372, !dbg !2622
  %377 = select i1 %376, float %362, float %372, !dbg !2623
    #dbg_value(float %377, !2126, !DIExpression(), !2216)
    #dbg_value(float %363, !532, !DIExpression(), !2624)
    #dbg_value(float %372, !535, !DIExpression(), !2624)
  %378 = fcmp ogt float %363, %372, !dbg !2626
  %379 = select i1 %378, float %363, float %372, !dbg !2627
    #dbg_value(float %379, !2127, !DIExpression(), !2216)
    #dbg_value(float %364, !518, !DIExpression(), !2628)
    #dbg_value(float %375, !523, !DIExpression(), !2628)
  %380 = fcmp olt float %364, %375, !dbg !2630
  %381 = select i1 %380, float %364, float %375, !dbg !2631
    #dbg_value(float %381, !2128, !DIExpression(), !2216)
    #dbg_value(float %365, !532, !DIExpression(), !2632)
    #dbg_value(float %375, !535, !DIExpression(), !2632)
  %382 = fcmp ogt float %365, %375, !dbg !2634
  %383 = select i1 %382, float %365, float %375, !dbg !2635
    #dbg_value(float %383, !2129, !DIExpression(), !2216)
  %384 = add nuw nsw i64 %361, 1, !dbg !2636
    #dbg_value(i64 %384, !2130, !DIExpression(), !2216)
  %385 = icmp eq i64 %384, %359, !dbg !2610
  br i1 %385, label %386, label %360, !dbg !2637, !llvm.loop !2638

386:                                              ; preds = %360
  %387 = fptosi float %348 to i32, !dbg !2641
  %388 = tail call i32 @llvm.smax.i32(i32 %341, i32 %387), !dbg !2642
  %389 = tail call i32 @llvm.umin.i32(i32 %388, i32 48), !dbg !2644
  %390 = fmul float %349, 2.000000e+00, !dbg !2646
  %391 = fadd float %211, %390, !dbg !2647
  %392 = uitofp nneg i32 %389 to float, !dbg !2648
  %393 = fdiv float %391, %392, !dbg !2649
  %394 = fdiv float %390, %345, !dbg !2650
  %395 = fsub float %377, %220, !dbg !2651
  %396 = fdiv float %395, %393, !dbg !2652
  %397 = tail call float @floorf(float noundef %396) #8, !dbg !2653
  %398 = fptosi float %397 to i32, !dbg !2654
    #dbg_value(i32 %398, !2136, !DIExpression(), !2216)
  %399 = fsub float %379, %220, !dbg !2655
  %400 = fdiv float %399, %393, !dbg !2656
  %401 = tail call float @floorf(float noundef %400) #8, !dbg !2657
  %402 = fptosi float %401 to i32, !dbg !2658
    #dbg_value(i32 %402, !2137, !DIExpression(), !2216)
  %403 = fsub float %381, %224, !dbg !2659
  %404 = fdiv float %403, %394, !dbg !2660
  %405 = tail call float @floorf(float noundef %404) #8, !dbg !2661
  %406 = fptosi float %405 to i32, !dbg !2662
    #dbg_value(i32 %406, !2138, !DIExpression(), !2216)
  %407 = fsub float %383, %224, !dbg !2663
  %408 = fdiv float %407, %394, !dbg !2664
  %409 = tail call float @floorf(float noundef %408) #8, !dbg !2665
  %410 = fptosi float %409 to i32, !dbg !2666
    #dbg_value(i32 %410, !2139, !DIExpression(), !2216)
  %411 = tail call i32 @llvm.smax.i32(i32 %398, i32 0), !dbg !2667
    #dbg_value(i32 %411, !2136, !DIExpression(), !2216)
  %412 = tail call i32 @llvm.smax.i32(i32 %406, i32 0), !dbg !2669
    #dbg_value(i32 %412, !2138, !DIExpression(), !2216)
  %413 = add nsw i32 %389, -1, !dbg !2671
  %414 = tail call i32 @llvm.smin.i32(i32 %402, i32 %413), !dbg !2673
    #dbg_value(i32 %414, !2137, !DIExpression(), !2216)
  %415 = add nsw i32 %341, -1, !dbg !2674
  %416 = tail call i32 @llvm.smin.i32(i32 %410, i32 %415), !dbg !2676
    #dbg_value(i32 %416, !2139, !DIExpression(), !2216)
  %417 = icmp eq ptr %2, null, !dbg !2677
  br i1 %417, label %513, label %418, !dbg !2678

418:                                              ; preds = %386
    #dbg_value(i32 0, !2167, !DIExpression(), !2679)
    #dbg_value(float 0xC6293E5920000000, !2166, !DIExpression(), !2679)
    #dbg_value(float 0x46293E5920000000, !2165, !DIExpression(), !2679)
    #dbg_value(float 0xC6293E5920000000, !2164, !DIExpression(), !2679)
    #dbg_value(float 0x46293E5920000000, !2161, !DIExpression(), !2679)
  %419 = load float, ptr %2, align 4, !dbg !2680
    #dbg_value(float %419, !2168, !DIExpression(), !2681)
  %420 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2682
  %421 = load float, ptr %420, align 4, !dbg !2683
    #dbg_value(float %421, !2172, !DIExpression(), !2681)
  %422 = fmul float %213, %419, !dbg !2684
  %423 = fmul float %212, %421, !dbg !2685
  %424 = fadd float %422, %423, !dbg !2686
    #dbg_value(float %424, !2173, !DIExpression(), !2681)
  %425 = fmul float %213, %421, !dbg !2687
  %426 = fmul float %212, %419, !dbg !2688
  %427 = fsub float %425, %426, !dbg !2688
    #dbg_value(float %427, !2174, !DIExpression(), !2681)
    #dbg_value(float 0x46293E5920000000, !518, !DIExpression(), !2689)
    #dbg_value(float %424, !523, !DIExpression(), !2689)
  %428 = fcmp ogt float %424, 0x46293E5920000000, !dbg !2691
  %429 = select i1 %428, float 0x46293E5920000000, float %424, !dbg !2692
    #dbg_value(float %429, !2161, !DIExpression(), !2679)
    #dbg_value(float 0xC6293E5920000000, !532, !DIExpression(), !2693)
    #dbg_value(float %424, !535, !DIExpression(), !2693)
  %430 = fcmp olt float %424, 0xC6293E5920000000, !dbg !2695
  %431 = select i1 %430, float 0xC6293E5920000000, float %424, !dbg !2696
    #dbg_value(float %431, !2164, !DIExpression(), !2679)
    #dbg_value(float 0x46293E5920000000, !518, !DIExpression(), !2697)
    #dbg_value(float %427, !523, !DIExpression(), !2697)
  %432 = fcmp ogt float %427, 0x46293E5920000000, !dbg !2699
  %433 = select i1 %432, float 0x46293E5920000000, float %427, !dbg !2700
    #dbg_value(float %433, !2165, !DIExpression(), !2679)
    #dbg_value(float 0xC6293E5920000000, !532, !DIExpression(), !2701)
    #dbg_value(float %427, !535, !DIExpression(), !2701)
  %434 = fcmp olt float %427, 0xC6293E5920000000, !dbg !2703
  %435 = select i1 %434, float 0xC6293E5920000000, float %427, !dbg !2704
    #dbg_value(float %435, !2166, !DIExpression(), !2679)
    #dbg_value(i32 1, !2167, !DIExpression(), !2679)
  %436 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2705
  %437 = load float, ptr %436, align 4, !dbg !2706
    #dbg_value(float %437, !2168, !DIExpression(), !2681)
  %438 = fmul float %213, %437, !dbg !2684
  %439 = fadd float %438, %423, !dbg !2707
    #dbg_value(float %439, !2173, !DIExpression(), !2681)
  %440 = fmul float %212, %437, !dbg !2708
  %441 = fsub float %425, %440, !dbg !2708
    #dbg_value(float %441, !2174, !DIExpression(), !2681)
    #dbg_value(float %429, !518, !DIExpression(), !2689)
    #dbg_value(float %439, !523, !DIExpression(), !2689)
  %442 = fcmp olt float %429, %439, !dbg !2709
  %443 = select i1 %442, float %429, float %439, !dbg !2710
    #dbg_value(float %443, !2161, !DIExpression(), !2679)
    #dbg_value(float %431, !532, !DIExpression(), !2693)
    #dbg_value(float %439, !535, !DIExpression(), !2693)
  %444 = fcmp ogt float %431, %439, !dbg !2711
  %445 = select i1 %444, float %431, float %439, !dbg !2712
    #dbg_value(float %445, !2164, !DIExpression(), !2679)
    #dbg_value(float %433, !518, !DIExpression(), !2697)
    #dbg_value(float %441, !523, !DIExpression(), !2697)
  %446 = fcmp olt float %433, %441, !dbg !2713
  %447 = select i1 %446, float %433, float %441, !dbg !2714
    #dbg_value(float %447, !2165, !DIExpression(), !2679)
    #dbg_value(float %435, !532, !DIExpression(), !2701)
    #dbg_value(float %441, !535, !DIExpression(), !2701)
  %448 = fcmp ogt float %435, %441, !dbg !2715
  %449 = select i1 %448, float %435, float %441, !dbg !2716
    #dbg_value(float %449, !2166, !DIExpression(), !2679)
    #dbg_value(i32 2, !2167, !DIExpression(), !2679)
    #dbg_value(float %419, !2168, !DIExpression(), !2681)
  %450 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2682
  %451 = load float, ptr %450, align 4, !dbg !2717
    #dbg_value(float %451, !2172, !DIExpression(), !2681)
  %452 = fmul float %212, %451, !dbg !2685
  %453 = fadd float %422, %452, !dbg !2718
    #dbg_value(float %453, !2173, !DIExpression(), !2681)
  %454 = fmul float %213, %451, !dbg !2687
  %455 = fsub float %454, %426, !dbg !2719
    #dbg_value(float %455, !2174, !DIExpression(), !2681)
    #dbg_value(float %443, !518, !DIExpression(), !2689)
    #dbg_value(float %453, !523, !DIExpression(), !2689)
  %456 = fcmp olt float %443, %453, !dbg !2720
  %457 = select i1 %456, float %443, float %453, !dbg !2721
    #dbg_value(float %457, !2161, !DIExpression(), !2679)
    #dbg_value(float %445, !532, !DIExpression(), !2693)
    #dbg_value(float %453, !535, !DIExpression(), !2693)
  %458 = fcmp ogt float %445, %453, !dbg !2722
  %459 = select i1 %458, float %445, float %453, !dbg !2723
    #dbg_value(float %459, !2164, !DIExpression(), !2679)
    #dbg_value(float %447, !518, !DIExpression(), !2697)
    #dbg_value(float %455, !523, !DIExpression(), !2697)
  %460 = fcmp olt float %447, %455, !dbg !2724
  %461 = select i1 %460, float %447, float %455, !dbg !2725
    #dbg_value(float %461, !2165, !DIExpression(), !2679)
    #dbg_value(float %449, !532, !DIExpression(), !2701)
    #dbg_value(float %455, !535, !DIExpression(), !2701)
  %462 = fcmp ogt float %449, %455, !dbg !2726
  %463 = select i1 %462, float %449, float %455, !dbg !2727
    #dbg_value(float %463, !2166, !DIExpression(), !2679)
    #dbg_value(i32 3, !2167, !DIExpression(), !2679)
    #dbg_value(float %437, !2168, !DIExpression(), !2681)
  %464 = fadd float %438, %452, !dbg !2728
    #dbg_value(float %464, !2173, !DIExpression(), !2681)
  %465 = fsub float %454, %440, !dbg !2729
    #dbg_value(float %465, !2174, !DIExpression(), !2681)
    #dbg_value(float %457, !518, !DIExpression(), !2689)
    #dbg_value(float %464, !523, !DIExpression(), !2689)
  %466 = fcmp olt float %457, %464, !dbg !2730
  %467 = select i1 %466, float %457, float %464, !dbg !2731
    #dbg_value(float %467, !2161, !DIExpression(), !2679)
    #dbg_value(float %459, !532, !DIExpression(), !2693)
    #dbg_value(float %464, !535, !DIExpression(), !2693)
  %468 = fcmp ogt float %459, %464, !dbg !2732
  %469 = select i1 %468, float %459, float %464, !dbg !2733
    #dbg_value(float %469, !2164, !DIExpression(), !2679)
    #dbg_value(float %461, !518, !DIExpression(), !2697)
    #dbg_value(float %465, !523, !DIExpression(), !2697)
  %470 = fcmp olt float %461, %465, !dbg !2734
  %471 = select i1 %470, float %461, float %465, !dbg !2735
    #dbg_value(float %471, !2165, !DIExpression(), !2679)
    #dbg_value(float %463, !532, !DIExpression(), !2701)
    #dbg_value(float %465, !535, !DIExpression(), !2701)
  %472 = fcmp ogt float %463, %465, !dbg !2736
  %473 = select i1 %472, float %463, float %465, !dbg !2737
    #dbg_value(float %473, !2166, !DIExpression(), !2679)
    #dbg_value(i32 4, !2167, !DIExpression(), !2679)
  %474 = fsub float %220, %393, !dbg !2738
  %475 = fcmp olt float %469, %474, !dbg !2740
  %476 = fadd float %222, %393
  %477 = fcmp ogt float %467, %476
  %478 = select i1 %475, i1 true, i1 %477, !dbg !2741
  %479 = fsub float %224, %394
  %480 = fcmp olt float %473, %479
  %481 = select i1 %478, i1 true, i1 %480, !dbg !2741
  %482 = fadd float %226, %394
  %483 = fcmp ogt float %471, %482
  %484 = select i1 %481, i1 true, i1 %483, !dbg !2741
  br i1 %484, label %789, label %485, !dbg !2741

485:                                              ; preds = %418
  %486 = fsub float %467, %220, !dbg !2742
  %487 = fdiv float %486, %393, !dbg !2743
  %488 = tail call float @floorf(float noundef %487) #8, !dbg !2744
  %489 = fptosi float %488 to i32, !dbg !2745
  %490 = add nsw i32 %489, -1, !dbg !2746
    #dbg_value(i32 %490, !2167, !DIExpression(), !2679)
  %491 = tail call i32 @llvm.smax.i32(i32 %490, i32 %411), !dbg !2747
    #dbg_value(i32 %491, !2136, !DIExpression(), !2216)
  %492 = fsub float %469, %220, !dbg !2749
  %493 = fdiv float %492, %393, !dbg !2750
  %494 = tail call float @floorf(float noundef %493) #8, !dbg !2751
  %495 = fptosi float %494 to i32, !dbg !2752
  %496 = add nsw i32 %495, 1, !dbg !2753
    #dbg_value(i32 %496, !2167, !DIExpression(), !2679)
  %497 = tail call i32 @llvm.smin.i32(i32 %496, i32 %414), !dbg !2754
    #dbg_value(i32 %497, !2137, !DIExpression(), !2216)
  %498 = fsub float %471, %224, !dbg !2756
  %499 = fdiv float %498, %394, !dbg !2757
  %500 = tail call float @floorf(float noundef %499) #8, !dbg !2758
  %501 = fptosi float %500 to i32, !dbg !2759
  %502 = add nsw i32 %501, -1, !dbg !2760
    #dbg_value(i32 %502, !2167, !DIExpression(), !2679)
  %503 = tail call i32 @llvm.smax.i32(i32 %502, i32 %412), !dbg !2761
    #dbg_value(i32 %503, !2138, !DIExpression(), !2216)
  %504 = fsub float %473, %224, !dbg !2763
  %505 = fdiv float %504, %394, !dbg !2764
  %506 = tail call float @floorf(float noundef %505) #8, !dbg !2765
  %507 = fptosi float %506 to i32, !dbg !2766
  %508 = add nsw i32 %507, 1, !dbg !2767
    #dbg_value(i32 %508, !2167, !DIExpression(), !2679)
  %509 = tail call i32 @llvm.smin.i32(i32 %508, i32 %416), !dbg !2768
    #dbg_value(i32 %509, !2139, !DIExpression(), !2216)
  %510 = icmp sgt i32 %491, %497, !dbg !2770
  %511 = icmp sgt i32 %503, %509
  %512 = select i1 %510, i1 true, i1 %511, !dbg !2772
  br i1 %512, label %789, label %513

513:                                              ; preds = %485, %386
  %514 = phi i32 [ %509, %485 ], [ %416, %386 ], !dbg !2773
  %515 = phi i32 [ %503, %485 ], [ %412, %386 ], !dbg !2774
  %516 = phi i32 [ %497, %485 ], [ %414, %386 ], !dbg !2775
  %517 = phi i32 [ %491, %485 ], [ %411, %386 ], !dbg !2776
    #dbg_value(i32 %517, !2136, !DIExpression(), !2216)
    #dbg_value(i32 %516, !2137, !DIExpression(), !2216)
    #dbg_value(i32 %515, !2138, !DIExpression(), !2216)
    #dbg_value(i32 %514, !2139, !DIExpression(), !2216)
    #dbg_value(i32 %517, !2130, !DIExpression(), !2216)
  %518 = icmp sgt i32 %517, %516, !dbg !2777
  br i1 %518, label %789, label %519, !dbg !2778

519:                                              ; preds = %513
  %520 = add nsw i32 %514, 1
  %521 = icmp sgt i32 %515, %520
  %522 = getelementptr inbounds nuw i8, ptr %11, i64 68
  %523 = getelementptr inbounds nuw i8, ptr %11, i64 136
  %524 = getelementptr inbounds nuw i8, ptr %11, i64 204
  %525 = getelementptr inbounds nuw i8, ptr %11, i64 272
  %526 = getelementptr inbounds nuw i8, ptr %11, i64 340
  %527 = icmp sgt i32 %515, %514
  %528 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %529 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %530 = getelementptr inbounds nuw i8, ptr %12, i64 12
  %531 = getelementptr inbounds nuw i8, ptr %12, i64 16
  %532 = getelementptr inbounds nuw i8, ptr %12, i64 20
  %533 = getelementptr inbounds nuw i8, ptr %12, i64 24
  %534 = getelementptr inbounds nuw i8, ptr %12, i64 28
  %535 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %536 = zext nneg i32 %515 to i64, !dbg !2778
  %537 = zext nneg i32 %341 to i64, !dbg !2778
  %538 = call i32 @llvm.smax.i32(i32 %515, i32 %520), !dbg !2778
  %539 = add nuw i32 %538, 1, !dbg !2778
  %540 = zext nneg i32 %415 to i64, !dbg !2778
  %541 = call i32 @llvm.smax.i32(i32 %515, i32 %514), !dbg !2778
  %542 = add nuw i32 %541, 1, !dbg !2778
  %543 = zext i32 %539 to i64
  %544 = zext i32 %542 to i64
  %545 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %546 = getelementptr inbounds nuw i8, ptr %13, i64 12
  %547 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %548 = getelementptr inbounds nuw i8, ptr %13, i64 20
  %549 = getelementptr inbounds nuw i8, ptr %11, i64 272
  %550 = getelementptr inbounds nuw i8, ptr %13, i64 24
  %551 = getelementptr inbounds nuw i8, ptr %13, i64 28
  %552 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %553 = getelementptr inbounds nuw i8, ptr %11, i64 340
  %554 = getelementptr inbounds nuw i8, ptr %13, i64 36
  %555 = getelementptr inbounds nuw i8, ptr %13, i64 40
  %556 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %557 = getelementptr inbounds nuw i8, ptr %13, i64 12
  %558 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %559 = getelementptr inbounds nuw i8, ptr %13, i64 20
  %560 = getelementptr inbounds nuw i8, ptr %13, i64 24
  %561 = getelementptr inbounds nuw i8, ptr %13, i64 28
  %562 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %563 = getelementptr inbounds nuw i8, ptr %13, i64 36
  %564 = getelementptr inbounds nuw i8, ptr %13, i64 40
  %565 = getelementptr inbounds nuw i8, ptr %11, i64 272
  %566 = getelementptr inbounds nuw i8, ptr %11, i64 340
  br label %567, !dbg !2778

567:                                              ; preds = %519, %787
  %568 = phi i32 [ %517, %519 ], [ %573, %787 ]
    #dbg_value(i32 %568, !2130, !DIExpression(), !2216)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #7, !dbg !2779
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #7, !dbg !2779
  %569 = sitofp i32 %568 to float, !dbg !2780
  %570 = fmul float %393, %569, !dbg !2781
  %571 = fadd float %220, %570, !dbg !2782
    #dbg_value(float %571, !2184, !DIExpression(), !2223)
  %572 = icmp eq i32 %568, %413, !dbg !2783
  %573 = add nuw i32 %568, 1, !dbg !2784
  %574 = sitofp i32 %573 to float, !dbg !2784
  %575 = fmul float %393, %574, !dbg !2784
  %576 = fadd float %220, %575, !dbg !2784
  %577 = select i1 %572, float %222, float %576, !dbg !2784
    #dbg_value(float %577, !2185, !DIExpression(), !2223)
  %578 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %6, i32 noundef %274, float noundef %213, float noundef %212, float noundef %571, i32 noundef 1) #9, !dbg !2785
    #dbg_value(i32 %578, !2175, !DIExpression(), !2223)
  %579 = call fastcc i32 @td_clip(ptr noundef %10, ptr noundef %8, i32 noundef %578, float noundef %213, float noundef %212, float noundef %577, i32 noundef -1) #9, !dbg !2786
    #dbg_value(i32 %579, !2175, !DIExpression(), !2223)
  %580 = icmp slt i32 %579, 3, !dbg !2787
  br i1 %580, label %787, label %581, !dbg !2789

581:                                              ; preds = %567
    #dbg_value(i32 %515, !2131, !DIExpression(), !2216)
  br i1 %521, label %587, label %582, !dbg !2790

582:                                              ; preds = %581
  %583 = fmul float %213, %571
  %584 = fmul float %212, %571
  %585 = fmul float %213, %577
  %586 = fmul float %212, %577
  br label %594, !dbg !2790

587:                                              ; preds = %594, %581
    #dbg_value(i32 %515, !2131, !DIExpression(), !2216)
  br i1 %527, label %787, label %588, !dbg !2791

588:                                              ; preds = %587
  %589 = fsub float %577, %571
  %590 = fdiv float 1.000000e+00, %589
  %591 = fmul float %213, %590
  %592 = fmul float %212, %590
  %593 = fmul float %571, %590
  br label %618, !dbg !2791

594:                                              ; preds = %582, %594
  %595 = phi i64 [ %536, %582 ], [ %616, %594 ]
    #dbg_value(i64 %595, !2131, !DIExpression(), !2216)
  %596 = icmp eq i64 %595, %537, !dbg !2792
  %597 = trunc nuw nsw i64 %595 to i32, !dbg !2793
  %598 = sitofp i32 %597 to float, !dbg !2793
  %599 = fmul float %394, %598, !dbg !2793
  %600 = fadd float %224, %599, !dbg !2793
  %601 = select i1 %596, float %226, float %600, !dbg !2793
    #dbg_value(float %601, !2186, !DIExpression(), !2794)
  %602 = fmul float %601, %257, !dbg !2795
  %603 = fadd float %583, %602, !dbg !2796
  %604 = fmul float %213, %601, !dbg !2797
  %605 = fadd float %584, %604, !dbg !2798
  %606 = getelementptr inbounds nuw float, ptr %522, i64 %595, !dbg !2799
  %607 = getelementptr inbounds nuw float, ptr %523, i64 %595, !dbg !2800
  %608 = call fastcc float @td_profile(ptr noundef nonnull %0, float noundef %603, float noundef %605, ptr noundef %606, ptr noundef %607) #9, !dbg !2801
  %609 = getelementptr inbounds nuw float, ptr %11, i64 %595, !dbg !2802
  store float %608, ptr %609, align 4, !dbg !2803
  %610 = fadd float %585, %602, !dbg !2804
  %611 = fadd float %586, %604, !dbg !2805
  %612 = getelementptr inbounds nuw float, ptr %525, i64 %595, !dbg !2806
  %613 = getelementptr inbounds nuw float, ptr %526, i64 %595, !dbg !2807
  %614 = call fastcc float @td_profile(ptr noundef nonnull %0, float noundef %610, float noundef %611, ptr noundef %612, ptr noundef %613) #9, !dbg !2808
  %615 = getelementptr inbounds nuw float, ptr %524, i64 %595, !dbg !2809
  store float %614, ptr %615, align 4, !dbg !2810
  %616 = add nuw nsw i64 %595, 1, !dbg !2811
    #dbg_value(i64 %616, !2131, !DIExpression(), !2216)
  %617 = icmp eq i64 %616, %543, !dbg !2812
  br i1 %617, label %587, label %594, !dbg !2813, !llvm.loop !2814

618:                                              ; preds = %588, %785
  %619 = phi i64 [ %536, %588 ], [ %625, %785 ]
    #dbg_value(i64 %619, !2131, !DIExpression(), !2216)
  %620 = trunc nuw nsw i64 %619 to i32, !dbg !2817
  %621 = sitofp i32 %620 to float, !dbg !2817
  %622 = fmul float %394, %621, !dbg !2818
  %623 = fadd float %224, %622, !dbg !2819
    #dbg_value(float %623, !2190, !DIExpression(), !2226)
  %624 = icmp eq i64 %619, %540, !dbg !2820
  %625 = add nuw nsw i64 %619, 1, !dbg !2821
  %626 = trunc nsw i64 %625 to i32, !dbg !2821
  %627 = sitofp i32 %626 to float, !dbg !2821
  %628 = fmul float %394, %627, !dbg !2821
  %629 = fadd float %224, %628, !dbg !2821
  %630 = select i1 %624, float %226, float %629, !dbg !2821
    #dbg_value(float %630, !2194, !DIExpression(), !2226)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #7, !dbg !2822
  store float %213, ptr %12, align 16, !dbg !2823, !DIAssignID !2824
    #dbg_assign(float %213, !2195, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2824, ptr %12, !DIExpression(), !2226)
  store float %212, ptr %528, align 4, !dbg !2823, !DIAssignID !2825
    #dbg_assign(float %212, !2195, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2825, ptr %528, !DIExpression(), !2226)
  store float %257, ptr %529, align 8, !dbg !2823, !DIAssignID !2826
    #dbg_assign(float %257, !2195, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2826, ptr %529, !DIExpression(), !2226)
  store float %213, ptr %530, align 4, !dbg !2823, !DIAssignID !2827
    #dbg_assign(float %213, !2195, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2827, ptr %530, !DIExpression(), !2226)
  store float %571, ptr %531, align 16, !dbg !2823, !DIAssignID !2828
    #dbg_assign(float %571, !2195, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2828, ptr %531, !DIExpression(), !2226)
  store float %623, ptr %532, align 4, !dbg !2823, !DIAssignID !2829
    #dbg_assign(float %623, !2195, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2829, ptr %532, !DIExpression(), !2226)
  store float %590, ptr %533, align 8, !dbg !2823, !DIAssignID !2830
    #dbg_assign(float %590, !2195, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2830, ptr %533, !DIExpression(), !2226)
  %631 = fsub float %630, %623, !dbg !2831
  %632 = fdiv float 1.000000e+00, %631, !dbg !2832
  store float %632, ptr %534, align 4, !dbg !2823, !DIAssignID !2833
    #dbg_assign(float %632, !2195, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2833, ptr %534, !DIExpression(), !2226)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #7, !dbg !2822
  %633 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %10, i32 noundef %579, float noundef %257, float noundef %213, float noundef %623, i32 noundef 1) #9, !dbg !2834
    #dbg_value(i32 %633, !2203, !DIExpression(), !2226)
  %634 = call fastcc i32 @td_clip(ptr noundef %7, ptr noundef %8, i32 noundef %633, float noundef %257, float noundef %213, float noundef %630, i32 noundef -1) #9, !dbg !2835
    #dbg_value(i32 %634, !2203, !DIExpression(), !2226)
  %635 = icmp slt i32 %634, 3, !dbg !2836
  br i1 %635, label %785, label %636, !dbg !2838

636:                                              ; preds = %618
  %637 = getelementptr float, ptr %11, i64 %619, !dbg !2839
  %638 = load float, ptr %637, align 4, !dbg !2839
  %639 = fcmp oeq float %638, 0.000000e+00, !dbg !2841
  br i1 %639, label %640, label %669, !dbg !2842

640:                                              ; preds = %636
  %641 = getelementptr inbounds nuw float, ptr %524, i64 %619, !dbg !2843
  %642 = load float, ptr %641, align 4, !dbg !2843
  %643 = fcmp oeq float %642, 0.000000e+00, !dbg !2844
  br i1 %643, label %644, label %669, !dbg !2845

644:                                              ; preds = %640
  %645 = getelementptr inbounds nuw float, ptr %11, i64 %625, !dbg !2846
  %646 = load float, ptr %645, align 4, !dbg !2846
  %647 = fcmp oeq float %646, 0.000000e+00, !dbg !2847
  br i1 %647, label %648, label %669, !dbg !2848

648:                                              ; preds = %644
  %649 = getelementptr inbounds nuw float, ptr %524, i64 %625, !dbg !2849
  %650 = load float, ptr %649, align 4, !dbg !2849
  %651 = fcmp oeq float %650, 0.000000e+00, !dbg !2850
  br i1 %651, label %652, label %669, !dbg !2851

652:                                              ; preds = %648
  %653 = getelementptr inbounds nuw float, ptr %522, i64 %619, !dbg !2852
  %654 = load float, ptr %653, align 4, !dbg !2852
  %655 = fcmp oeq float %654, 1.000000e+00, !dbg !2853
  br i1 %655, label %656, label %669, !dbg !2854

656:                                              ; preds = %652
  %657 = getelementptr inbounds nuw float, ptr %525, i64 %619, !dbg !2855
  %658 = load float, ptr %657, align 4, !dbg !2855
  %659 = fcmp oeq float %658, 1.000000e+00, !dbg !2856
  br i1 %659, label %660, label %669, !dbg !2857

660:                                              ; preds = %656
  %661 = getelementptr inbounds nuw float, ptr %522, i64 %625, !dbg !2858
  %662 = load float, ptr %661, align 4, !dbg !2858
  %663 = fcmp oeq float %662, 1.000000e+00, !dbg !2859
  br i1 %663, label %664, label %669, !dbg !2860

664:                                              ; preds = %660
  %665 = getelementptr inbounds nuw float, ptr %525, i64 %625, !dbg !2861
  %666 = load float, ptr %665, align 4, !dbg !2861
  %667 = fcmp oeq float %666, 1.000000e+00, !dbg !2862
  br i1 %667, label %668, label %669, !dbg !2863

668:                                              ; preds = %664
  call fastcc void @td_fan(ptr noundef %7, i32 noundef %634, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef null, ptr noundef %2, ptr noundef %3, ptr noundef %4) #9, !dbg !2864
  br label %785, !dbg !2866

669:                                              ; preds = %664, %660, %656, %652, %648, %644, %640, %636
  %670 = getelementptr float, ptr %524, i64 %625, !dbg !2867
  %671 = load float, ptr %670, align 4, !dbg !2867
  %672 = fsub float %638, %671, !dbg !2868
  %673 = tail call float @fabsf(float noundef %672) #8, !dbg !2869
  %674 = getelementptr float, ptr %524, i64 %619, !dbg !2870
  %675 = load float, ptr %674, align 4, !dbg !2870
  %676 = getelementptr float, ptr %11, i64 %625, !dbg !2871
  %677 = load float, ptr %676, align 4, !dbg !2871
  %678 = fsub float %675, %677, !dbg !2872
  %679 = tail call float @fabsf(float noundef %678) #8, !dbg !2873
  %680 = fcmp ugt float %673, %679, !dbg !2874
  %681 = fmul float %212, %632, !dbg !2875
  %682 = fmul float %213, %632, !dbg !2875
  %683 = fmul float %623, %632, !dbg !2875
  br i1 %680, label %734, label %684, !dbg !2876

684:                                              ; preds = %669
  %685 = fadd float %591, %681, !dbg !2877
    #dbg_value(float %685, !2206, !DIExpression(), !2878)
  %686 = fsub float %592, %682, !dbg !2879
    #dbg_value(float %686, !2209, !DIExpression(), !2878)
  %687 = fsub float %593, %683, !dbg !2880
    #dbg_value(float %687, !2210, !DIExpression(), !2878)
  %688 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %7, i32 noundef %634, float noundef %685, float noundef %686, float noundef %687, i32 noundef 1) #9, !dbg !2881
    #dbg_value(i32 %688, !2204, !DIExpression(), !2226)
  store float 0.000000e+00, ptr %13, align 16, !dbg !2882, !DIAssignID !2883
    #dbg_assign(float 0.000000e+00, !2199, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2883, ptr %13, !DIExpression(), !2226)
  store float 0.000000e+00, ptr %535, align 4, !dbg !2884, !DIAssignID !2885
    #dbg_assign(float 0.000000e+00, !2199, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2885, ptr %535, !DIExpression(), !2226)
    #dbg_value(i64 0, !2205, !DIExpression(), !2226)
  store float %638, ptr %545, align 8, !dbg !2886
  %689 = fsub float %675, %638, !dbg !2890
  store float %689, ptr %546, align 4, !dbg !2891
  %690 = fsub float %671, %675, !dbg !2892
  store float %690, ptr %547, align 16, !dbg !2893
    #dbg_value(i64 1, !2205, !DIExpression(), !2226)
  %691 = getelementptr i8, ptr %637, i64 68, !dbg !2894
  %692 = load float, ptr %691, align 4, !dbg !2895
  store float %692, ptr %548, align 4, !dbg !2896
  %693 = getelementptr inbounds nuw float, ptr %549, i64 %619, !dbg !2897
  %694 = load float, ptr %693, align 4, !dbg !2897
  %695 = fsub float %694, %692, !dbg !2898
  store float %695, ptr %550, align 8, !dbg !2899
  %696 = getelementptr inbounds nuw float, ptr %549, i64 %625, !dbg !2900
  %697 = load float, ptr %696, align 4, !dbg !2900
  %698 = fsub float %697, %694, !dbg !2901
  store float %698, ptr %551, align 4, !dbg !2902
    #dbg_value(i64 2, !2205, !DIExpression(), !2226)
  %699 = getelementptr i8, ptr %637, i64 136, !dbg !2894
  %700 = load float, ptr %699, align 4, !dbg !2903
  store float %700, ptr %552, align 16, !dbg !2904
  %701 = getelementptr inbounds nuw float, ptr %553, i64 %619, !dbg !2897
  %702 = load float, ptr %701, align 4, !dbg !2897
  %703 = fsub float %702, %700, !dbg !2905
  store float %703, ptr %554, align 4, !dbg !2906
  %704 = getelementptr inbounds nuw float, ptr %553, i64 %625, !dbg !2900
  %705 = load float, ptr %704, align 4, !dbg !2900
  %706 = fsub float %705, %702, !dbg !2907
  store float %706, ptr %555, align 8, !dbg !2908
    #dbg_value(i64 3, !2205, !DIExpression(), !2226)
  %707 = icmp sgt i32 %688, 2, !dbg !2909
  br i1 %707, label %708, label %709, !dbg !2911

708:                                              ; preds = %684
  call fastcc void @td_half(ptr noundef %8, i32 noundef %688, ptr noundef nonnull %0, ptr noundef %12, ptr noundef %13, ptr noundef %2, ptr noundef %3, ptr noundef %4) #9, !dbg !2912
  br label %709, !dbg !2912

709:                                              ; preds = %708, %684
  %710 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %7, i32 noundef %634, float noundef %685, float noundef %686, float noundef %687, i32 noundef -1) #9, !dbg !2913
    #dbg_value(i32 %710, !2204, !DIExpression(), !2226)
    #dbg_value(i64 0, !2205, !DIExpression(), !2226)
  %711 = load float, ptr %670, align 4, !dbg !2914
  %712 = load float, ptr %676, align 4, !dbg !2918
  %713 = fsub float %711, %712, !dbg !2919
  store float %713, ptr %546, align 4, !dbg !2920
  %714 = load float, ptr %637, align 4, !dbg !2921
  %715 = fsub float %712, %714, !dbg !2922
  store float %715, ptr %547, align 16, !dbg !2923
    #dbg_value(i64 1, !2205, !DIExpression(), !2226)
  %716 = getelementptr i8, ptr %670, i64 68, !dbg !2914
  %717 = load float, ptr %716, align 4, !dbg !2914
  %718 = getelementptr inbounds nuw float, ptr %522, i64 %625, !dbg !2918
  %719 = load float, ptr %718, align 4, !dbg !2918
  %720 = fsub float %717, %719, !dbg !2924
  store float %720, ptr %550, align 8, !dbg !2925
  %721 = getelementptr inbounds nuw float, ptr %522, i64 %619, !dbg !2921
  %722 = load float, ptr %721, align 4, !dbg !2921
  %723 = fsub float %719, %722, !dbg !2926
  store float %723, ptr %551, align 4, !dbg !2927
    #dbg_value(i64 2, !2205, !DIExpression(), !2226)
  %724 = getelementptr i8, ptr %670, i64 136, !dbg !2914
  %725 = load float, ptr %724, align 4, !dbg !2914
  %726 = getelementptr inbounds nuw float, ptr %523, i64 %625, !dbg !2918
  %727 = load float, ptr %726, align 4, !dbg !2918
  %728 = fsub float %725, %727, !dbg !2928
  store float %728, ptr %554, align 4, !dbg !2929
  %729 = getelementptr inbounds nuw float, ptr %523, i64 %619, !dbg !2921
  %730 = load float, ptr %729, align 4, !dbg !2921
  %731 = fsub float %727, %730, !dbg !2930
  store float %731, ptr %555, align 8, !dbg !2931
    #dbg_value(i64 3, !2205, !DIExpression(), !2226)
  %732 = icmp sgt i32 %710, 2, !dbg !2932
  br i1 %732, label %733, label %785, !dbg !2934

733:                                              ; preds = %709
  call fastcc void @td_half(ptr noundef %8, i32 noundef %710, ptr noundef nonnull %0, ptr noundef %12, ptr noundef %13, ptr noundef %2, ptr noundef %3, ptr noundef %4) #9, !dbg !2935
  br label %785, !dbg !2935

734:                                              ; preds = %669
  %735 = fsub float %591, %681, !dbg !2936
    #dbg_value(float %735, !2211, !DIExpression(), !2937)
  %736 = fadd float %592, %682, !dbg !2938
    #dbg_value(float %736, !2213, !DIExpression(), !2937)
  %737 = fadd float %593, %683, !dbg !2939
  %738 = fadd float %737, 1.000000e+00, !dbg !2940
    #dbg_value(float %738, !2214, !DIExpression(), !2937)
  %739 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %7, i32 noundef %634, float noundef %735, float noundef %736, float noundef %738, i32 noundef -1) #9, !dbg !2941
    #dbg_value(i32 %739, !2204, !DIExpression(), !2226)
  store float 0.000000e+00, ptr %13, align 16, !dbg !2942, !DIAssignID !2943
    #dbg_assign(float 0.000000e+00, !2199, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2943, ptr %13, !DIExpression(), !2226)
  store float 0.000000e+00, ptr %535, align 4, !dbg !2944, !DIAssignID !2945
    #dbg_assign(float 0.000000e+00, !2199, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2945, ptr %535, !DIExpression(), !2226)
    #dbg_value(i64 0, !2205, !DIExpression(), !2226)
  store float %638, ptr %556, align 8, !dbg !2946
  %740 = fsub float %675, %638, !dbg !2950
  store float %740, ptr %557, align 4, !dbg !2951
  %741 = fsub float %677, %638, !dbg !2952
  store float %741, ptr %558, align 16, !dbg !2953
    #dbg_value(i64 1, !2205, !DIExpression(), !2226)
  %742 = getelementptr inbounds nuw float, ptr %522, i64 %619, !dbg !2954
  %743 = load float, ptr %742, align 4, !dbg !2955
  store float %743, ptr %559, align 4, !dbg !2956
  %744 = getelementptr i8, ptr %674, i64 68, !dbg !2957
  %745 = load float, ptr %744, align 4, !dbg !2957
  %746 = fsub float %745, %743, !dbg !2958
  store float %746, ptr %560, align 8, !dbg !2959
  %747 = getelementptr inbounds nuw float, ptr %522, i64 %625, !dbg !2960
  %748 = load float, ptr %747, align 4, !dbg !2960
  %749 = fsub float %748, %743, !dbg !2961
  store float %749, ptr %561, align 4, !dbg !2962
    #dbg_value(i64 2, !2205, !DIExpression(), !2226)
  %750 = getelementptr inbounds nuw float, ptr %523, i64 %619, !dbg !2954
  %751 = load float, ptr %750, align 4, !dbg !2963
  store float %751, ptr %562, align 16, !dbg !2964
  %752 = getelementptr i8, ptr %674, i64 136, !dbg !2957
  %753 = load float, ptr %752, align 4, !dbg !2957
  %754 = fsub float %753, %751, !dbg !2965
  store float %754, ptr %563, align 4, !dbg !2966
  %755 = getelementptr inbounds nuw float, ptr %523, i64 %625, !dbg !2960
  %756 = load float, ptr %755, align 4, !dbg !2960
  %757 = fsub float %756, %751, !dbg !2967
  store float %757, ptr %564, align 8, !dbg !2968
    #dbg_value(i64 3, !2205, !DIExpression(), !2226)
  %758 = icmp sgt i32 %739, 2, !dbg !2969
  br i1 %758, label %759, label %760, !dbg !2971

759:                                              ; preds = %734
  call fastcc void @td_half(ptr noundef %8, i32 noundef %739, ptr noundef nonnull %0, ptr noundef %12, ptr noundef %13, ptr noundef %2, ptr noundef %3, ptr noundef %4) #9, !dbg !2972
  br label %760, !dbg !2972

760:                                              ; preds = %759, %734
  %761 = call fastcc i32 @td_clip(ptr noundef %8, ptr noundef %7, i32 noundef %634, float noundef %735, float noundef %736, float noundef %738, i32 noundef 1) #9, !dbg !2973
    #dbg_value(i32 %761, !2204, !DIExpression(), !2226)
  store float 1.000000e+00, ptr %13, align 16, !dbg !2974, !DIAssignID !2975
    #dbg_assign(float 1.000000e+00, !2199, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2975, ptr %13, !DIExpression(), !2226)
  store float 1.000000e+00, ptr %535, align 4, !dbg !2976, !DIAssignID !2977
    #dbg_assign(float 1.000000e+00, !2199, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2977, ptr %535, !DIExpression(), !2226)
    #dbg_value(i64 0, !2205, !DIExpression(), !2226)
  %762 = load float, ptr %670, align 4, !dbg !2978
  store float %762, ptr %556, align 8, !dbg !2982
  %763 = load float, ptr %676, align 4, !dbg !2983
  %764 = fsub float %762, %763, !dbg !2984
  store float %764, ptr %557, align 4, !dbg !2985
  %765 = load float, ptr %674, align 4, !dbg !2986
  %766 = fsub float %762, %765, !dbg !2987
  store float %766, ptr %558, align 16, !dbg !2988
    #dbg_value(i64 1, !2205, !DIExpression(), !2226)
  %767 = getelementptr inbounds nuw float, ptr %565, i64 %625, !dbg !2989
  %768 = load float, ptr %767, align 4, !dbg !2990
  store float %768, ptr %559, align 4, !dbg !2991
  %769 = getelementptr i8, ptr %676, i64 68, !dbg !2983
  %770 = load float, ptr %769, align 4, !dbg !2983
  %771 = fsub float %768, %770, !dbg !2992
  store float %771, ptr %560, align 8, !dbg !2993
  %772 = getelementptr inbounds nuw float, ptr %565, i64 %619, !dbg !2986
  %773 = load float, ptr %772, align 4, !dbg !2986
  %774 = fsub float %768, %773, !dbg !2994
  store float %774, ptr %561, align 4, !dbg !2995
    #dbg_value(i64 2, !2205, !DIExpression(), !2226)
  %775 = getelementptr inbounds nuw float, ptr %566, i64 %625, !dbg !2989
  %776 = load float, ptr %775, align 4, !dbg !2996
  store float %776, ptr %562, align 16, !dbg !2997
  %777 = getelementptr i8, ptr %676, i64 136, !dbg !2983
  %778 = load float, ptr %777, align 4, !dbg !2983
  %779 = fsub float %776, %778, !dbg !2998
  store float %779, ptr %563, align 4, !dbg !2999
  %780 = getelementptr inbounds nuw float, ptr %566, i64 %619, !dbg !2986
  %781 = load float, ptr %780, align 4, !dbg !2986
  %782 = fsub float %776, %781, !dbg !3000
  store float %782, ptr %564, align 8, !dbg !3001
    #dbg_value(i64 3, !2205, !DIExpression(), !2226)
  %783 = icmp sgt i32 %761, 2, !dbg !3002
  br i1 %783, label %784, label %785, !dbg !3004

784:                                              ; preds = %760
  call fastcc void @td_half(ptr noundef %8, i32 noundef %761, ptr noundef nonnull %0, ptr noundef %12, ptr noundef %13, ptr noundef %2, ptr noundef %3, ptr noundef %4) #9, !dbg !3005
  br label %785, !dbg !3005

785:                                              ; preds = %733, %709, %784, %760, %618, %668
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #7, !dbg !3006
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #7, !dbg !3006
    #dbg_value(i64 %625, !2131, !DIExpression(), !2216)
  %786 = icmp eq i64 %625, %544, !dbg !3007
  br i1 %786, label %787, label %618, !dbg !3008, !llvm.loop !3009

787:                                              ; preds = %785, %587, %567
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #7, !dbg !3012
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #7, !dbg !3012
    #dbg_value(i32 %573, !2130, !DIExpression(), !2216)
  %788 = icmp eq i32 %568, %516, !dbg !3013
  br i1 %788, label %789, label %567, !dbg !3014, !llvm.loop !3015

789:                                              ; preds = %104, %95, %83, %110, %101, %92, %273, %787, %513, %418, %333, %201, %162, %5, %485
  %790 = phi i32 [ 0, %5 ], [ 1, %418 ], [ 0, %201 ], [ 1, %333 ], [ 1, %485 ], [ 0, %162 ], [ 1, %513 ], [ 1, %787 ], [ 1, %273 ], [ 0, %92 ], [ 0, %101 ], [ 0, %110 ], [ 0, %83 ], [ 0, %95 ], [ 0, %104 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #7, !dbg !3018
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #7, !dbg !3018
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !3018
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !3018
  ret i32 %790, !dbg !3019
}

declare !dbg !3020 dso_local float @sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc i32 @td_clip(ptr noundef nonnull writeonly captures(none) %0, ptr noundef nonnull readonly captures(none) %1, i32 noundef %2, float noundef %3, float noundef %4, float noundef %5, i32 noundef range(i32 -1, 2) %6) unnamed_addr #3 !dbg !3021 {
    #dbg_value(ptr %0, !3028, !DIExpression(), !3046)
    #dbg_value(ptr %1, !3029, !DIExpression(), !3046)
    #dbg_value(i32 %2, !3030, !DIExpression(), !3046)
    #dbg_value(float %3, !3031, !DIExpression(), !3046)
    #dbg_value(float %4, !3032, !DIExpression(), !3046)
    #dbg_value(float %5, !3033, !DIExpression(), !3046)
    #dbg_value(i32 %6, !3034, !DIExpression(), !3046)
    #dbg_value(i32 0, !3036, !DIExpression(), !3046)
    #dbg_value(i32 0, !3035, !DIExpression(), !3046)
  %8 = icmp sgt i32 %2, 0, !dbg !3047
  br i1 %8, label %9, label %297, !dbg !3048

9:                                                ; preds = %7
  %10 = sitofp i32 %6 to float
  %11 = zext nneg i32 %2 to i64, !dbg !3048
  br label %12, !dbg !3048

12:                                               ; preds = %9, %294
  %13 = phi i64 [ 0, %9 ], [ %16, %294 ]
  %14 = phi i32 [ 0, %9 ], [ %295, %294 ]
    #dbg_value(i64 %13, !3035, !DIExpression(), !3046)
    #dbg_value(i32 %14, !3036, !DIExpression(), !3046)
  %15 = getelementptr inbounds nuw [12 x float], ptr %1, i64 %13, !dbg !3049
    #dbg_value(ptr %15, !3037, !DIExpression(), !3050)
  %16 = add nuw nsw i64 %13, 1, !dbg !3051
  %17 = icmp eq i64 %16, %11, !dbg !3052
  %18 = and i64 %16, 4294967295, !dbg !3053
  %19 = select i1 %17, i64 0, i64 %18, !dbg !3052
  %20 = getelementptr inbounds nuw [12 x float], ptr %1, i64 %19, !dbg !3053
    #dbg_value(ptr %20, !3041, !DIExpression(), !3050)
  %21 = load float, ptr %15, align 4, !dbg !3054
  %22 = fmul float %3, %21, !dbg !3055
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !3056
  %24 = load float, ptr %23, align 4, !dbg !3056
  %25 = fmul float %4, %24, !dbg !3057
  %26 = fadd float %22, %25, !dbg !3058
  %27 = fsub float %26, %5, !dbg !3059
  %28 = fmul float %27, %10, !dbg !3060
    #dbg_value(float %28, !3042, !DIExpression(), !3050)
  %29 = load float, ptr %20, align 4, !dbg !3061
  %30 = fmul float %3, %29, !dbg !3062
  %31 = getelementptr inbounds nuw i8, ptr %20, i64 8, !dbg !3063
  %32 = load float, ptr %31, align 4, !dbg !3063
  %33 = fmul float %4, %32, !dbg !3064
  %34 = fadd float %30, %33, !dbg !3065
  %35 = fsub float %34, %5, !dbg !3066
  %36 = fmul float %35, %10, !dbg !3067
    #dbg_value(float %36, !3043, !DIExpression(), !3050)
  %37 = fcmp oge float %28, 0xBEE4F8B580000000, !dbg !3068
    #dbg_value(i1 %37, !3044, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3050)
  %38 = fcmp oge float %36, 0xBEE4F8B580000000, !dbg !3069
    #dbg_value(i1 %38, !3045, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3050)
  %39 = icmp slt i32 %14, 20
  %40 = select i1 %37, i1 %39, i1 false, !dbg !3070
  br i1 %40, label %41, label %188, !dbg !3070

41:                                               ; preds = %12
  %42 = bitcast float %21 to i32, !dbg !3070
  %43 = trunc i32 %42 to i8, !dbg !3070
    #dbg_value(i32 %187, !3036, !DIExpression(), !3046)
  %44 = sext i32 %14 to i64, !dbg !3072
  %45 = getelementptr inbounds [12 x float], ptr %0, i64 %44, !dbg !3072
    #dbg_value(ptr %45, !2476, !DIExpression(), !3073)
    #dbg_value(ptr %15, !2481, !DIExpression(), !3073)
    #dbg_value(ptr %15, !2485, !DIExpression(), !3073)
    #dbg_value(ptr %45, !2483, !DIExpression(), !3073)
    #dbg_value(i32 47, !2482, !DIExpression(), !3073)
  %46 = getelementptr inbounds nuw i8, ptr %15, i64 1, !dbg !3075
    #dbg_value(ptr %46, !2485, !DIExpression(), !3073)
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 1, !dbg !3076
    #dbg_value(ptr %47, !2483, !DIExpression(), !3073)
  store i8 %43, ptr %45, align 1, !dbg !3077
    #dbg_value(i32 46, !2482, !DIExpression(), !3073)
  %48 = getelementptr inbounds nuw i8, ptr %15, i64 2, !dbg !3078
    #dbg_value(ptr %48, !2485, !DIExpression(), !3073)
  %49 = load i8, ptr %46, align 1, !dbg !3079
  %50 = getelementptr inbounds nuw i8, ptr %45, i64 2, !dbg !3080
    #dbg_value(ptr %50, !2483, !DIExpression(), !3073)
  store i8 %49, ptr %47, align 1, !dbg !3081
    #dbg_value(i32 45, !2482, !DIExpression(), !3073)
  %51 = getelementptr inbounds nuw i8, ptr %15, i64 3, !dbg !3082
    #dbg_value(ptr %51, !2485, !DIExpression(), !3073)
  %52 = load i8, ptr %48, align 1, !dbg !3083
  %53 = getelementptr inbounds nuw i8, ptr %45, i64 3, !dbg !3084
    #dbg_value(ptr %53, !2483, !DIExpression(), !3073)
  store i8 %52, ptr %50, align 1, !dbg !3085
    #dbg_value(i32 44, !2482, !DIExpression(), !3073)
  %54 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !3086
    #dbg_value(ptr %54, !2485, !DIExpression(), !3073)
  %55 = load i8, ptr %51, align 1, !dbg !3087
  %56 = getelementptr inbounds nuw i8, ptr %45, i64 4, !dbg !3088
    #dbg_value(ptr %56, !2483, !DIExpression(), !3073)
  store i8 %55, ptr %53, align 1, !dbg !3089
    #dbg_value(i32 43, !2482, !DIExpression(), !3073)
  %57 = getelementptr inbounds nuw i8, ptr %15, i64 5, !dbg !3090
    #dbg_value(ptr %57, !2485, !DIExpression(), !3073)
  %58 = load i8, ptr %54, align 1, !dbg !3091
  %59 = getelementptr inbounds nuw i8, ptr %45, i64 5, !dbg !3092
    #dbg_value(ptr %59, !2483, !DIExpression(), !3073)
  store i8 %58, ptr %56, align 1, !dbg !3093
    #dbg_value(i32 42, !2482, !DIExpression(), !3073)
  %60 = getelementptr inbounds nuw i8, ptr %15, i64 6, !dbg !3094
    #dbg_value(ptr %60, !2485, !DIExpression(), !3073)
  %61 = load i8, ptr %57, align 1, !dbg !3095
  %62 = getelementptr inbounds nuw i8, ptr %45, i64 6, !dbg !3096
    #dbg_value(ptr %62, !2483, !DIExpression(), !3073)
  store i8 %61, ptr %59, align 1, !dbg !3097
    #dbg_value(i32 41, !2482, !DIExpression(), !3073)
  %63 = getelementptr inbounds nuw i8, ptr %15, i64 7, !dbg !3098
    #dbg_value(ptr %63, !2485, !DIExpression(), !3073)
  %64 = load i8, ptr %60, align 1, !dbg !3099
  %65 = getelementptr inbounds nuw i8, ptr %45, i64 7, !dbg !3100
    #dbg_value(ptr %65, !2483, !DIExpression(), !3073)
  store i8 %64, ptr %62, align 1, !dbg !3101
    #dbg_value(i32 40, !2482, !DIExpression(), !3073)
  %66 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !3102
    #dbg_value(ptr %66, !2485, !DIExpression(), !3073)
  %67 = load i8, ptr %63, align 1, !dbg !3103
  %68 = getelementptr inbounds nuw i8, ptr %45, i64 8, !dbg !3104
    #dbg_value(ptr %68, !2483, !DIExpression(), !3073)
  store i8 %67, ptr %65, align 1, !dbg !3105
    #dbg_value(i32 39, !2482, !DIExpression(), !3073)
  %69 = getelementptr inbounds nuw i8, ptr %15, i64 9, !dbg !3106
    #dbg_value(ptr %69, !2485, !DIExpression(), !3073)
  %70 = load i8, ptr %66, align 1, !dbg !3107
  %71 = getelementptr inbounds nuw i8, ptr %45, i64 9, !dbg !3108
    #dbg_value(ptr %71, !2483, !DIExpression(), !3073)
  store i8 %70, ptr %68, align 1, !dbg !3109
    #dbg_value(i32 38, !2482, !DIExpression(), !3073)
  %72 = getelementptr inbounds nuw i8, ptr %15, i64 10, !dbg !3110
    #dbg_value(ptr %72, !2485, !DIExpression(), !3073)
  %73 = load i8, ptr %69, align 1, !dbg !3111
  %74 = getelementptr inbounds nuw i8, ptr %45, i64 10, !dbg !3112
    #dbg_value(ptr %74, !2483, !DIExpression(), !3073)
  store i8 %73, ptr %71, align 1, !dbg !3113
    #dbg_value(i32 37, !2482, !DIExpression(), !3073)
  %75 = getelementptr inbounds nuw i8, ptr %15, i64 11, !dbg !3114
    #dbg_value(ptr %75, !2485, !DIExpression(), !3073)
  %76 = load i8, ptr %72, align 1, !dbg !3115
  %77 = getelementptr inbounds nuw i8, ptr %45, i64 11, !dbg !3116
    #dbg_value(ptr %77, !2483, !DIExpression(), !3073)
  store i8 %76, ptr %74, align 1, !dbg !3117
    #dbg_value(i32 36, !2482, !DIExpression(), !3073)
  %78 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !3118
    #dbg_value(ptr %78, !2485, !DIExpression(), !3073)
  %79 = load i8, ptr %75, align 1, !dbg !3119
  %80 = getelementptr inbounds nuw i8, ptr %45, i64 12, !dbg !3120
    #dbg_value(ptr %80, !2483, !DIExpression(), !3073)
  store i8 %79, ptr %77, align 1, !dbg !3121
    #dbg_value(i32 35, !2482, !DIExpression(), !3073)
  %81 = getelementptr inbounds nuw i8, ptr %15, i64 13, !dbg !3122
    #dbg_value(ptr %81, !2485, !DIExpression(), !3073)
  %82 = load i8, ptr %78, align 1, !dbg !3123
  %83 = getelementptr inbounds nuw i8, ptr %45, i64 13, !dbg !3124
    #dbg_value(ptr %83, !2483, !DIExpression(), !3073)
  store i8 %82, ptr %80, align 1, !dbg !3125
    #dbg_value(i32 34, !2482, !DIExpression(), !3073)
  %84 = getelementptr inbounds nuw i8, ptr %15, i64 14, !dbg !3126
    #dbg_value(ptr %84, !2485, !DIExpression(), !3073)
  %85 = load i8, ptr %81, align 1, !dbg !3127
  %86 = getelementptr inbounds nuw i8, ptr %45, i64 14, !dbg !3128
    #dbg_value(ptr %86, !2483, !DIExpression(), !3073)
  store i8 %85, ptr %83, align 1, !dbg !3129
    #dbg_value(i32 33, !2482, !DIExpression(), !3073)
  %87 = getelementptr inbounds nuw i8, ptr %15, i64 15, !dbg !3130
    #dbg_value(ptr %87, !2485, !DIExpression(), !3073)
  %88 = load i8, ptr %84, align 1, !dbg !3131
  %89 = getelementptr inbounds nuw i8, ptr %45, i64 15, !dbg !3132
    #dbg_value(ptr %89, !2483, !DIExpression(), !3073)
  store i8 %88, ptr %86, align 1, !dbg !3133
    #dbg_value(i32 32, !2482, !DIExpression(), !3073)
  %90 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !3134
    #dbg_value(ptr %90, !2485, !DIExpression(), !3073)
  %91 = load i8, ptr %87, align 1, !dbg !3135
  %92 = getelementptr inbounds nuw i8, ptr %45, i64 16, !dbg !3136
    #dbg_value(ptr %92, !2483, !DIExpression(), !3073)
  store i8 %91, ptr %89, align 1, !dbg !3137
    #dbg_value(i32 31, !2482, !DIExpression(), !3073)
  %93 = getelementptr inbounds nuw i8, ptr %15, i64 17, !dbg !3138
    #dbg_value(ptr %93, !2485, !DIExpression(), !3073)
  %94 = load i8, ptr %90, align 1, !dbg !3139
  %95 = getelementptr inbounds nuw i8, ptr %45, i64 17, !dbg !3140
    #dbg_value(ptr %95, !2483, !DIExpression(), !3073)
  store i8 %94, ptr %92, align 1, !dbg !3141
    #dbg_value(i32 30, !2482, !DIExpression(), !3073)
  %96 = getelementptr inbounds nuw i8, ptr %15, i64 18, !dbg !3142
    #dbg_value(ptr %96, !2485, !DIExpression(), !3073)
  %97 = load i8, ptr %93, align 1, !dbg !3143
  %98 = getelementptr inbounds nuw i8, ptr %45, i64 18, !dbg !3144
    #dbg_value(ptr %98, !2483, !DIExpression(), !3073)
  store i8 %97, ptr %95, align 1, !dbg !3145
    #dbg_value(i32 29, !2482, !DIExpression(), !3073)
  %99 = getelementptr inbounds nuw i8, ptr %15, i64 19, !dbg !3146
    #dbg_value(ptr %99, !2485, !DIExpression(), !3073)
  %100 = load i8, ptr %96, align 1, !dbg !3147
  %101 = getelementptr inbounds nuw i8, ptr %45, i64 19, !dbg !3148
    #dbg_value(ptr %101, !2483, !DIExpression(), !3073)
  store i8 %100, ptr %98, align 1, !dbg !3149
    #dbg_value(i32 28, !2482, !DIExpression(), !3073)
  %102 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !3150
    #dbg_value(ptr %102, !2485, !DIExpression(), !3073)
  %103 = load i8, ptr %99, align 1, !dbg !3151
  %104 = getelementptr inbounds nuw i8, ptr %45, i64 20, !dbg !3152
    #dbg_value(ptr %104, !2483, !DIExpression(), !3073)
  store i8 %103, ptr %101, align 1, !dbg !3153
    #dbg_value(i32 27, !2482, !DIExpression(), !3073)
  %105 = getelementptr inbounds nuw i8, ptr %15, i64 21, !dbg !3154
    #dbg_value(ptr %105, !2485, !DIExpression(), !3073)
  %106 = load i8, ptr %102, align 1, !dbg !3155
  %107 = getelementptr inbounds nuw i8, ptr %45, i64 21, !dbg !3156
    #dbg_value(ptr %107, !2483, !DIExpression(), !3073)
  store i8 %106, ptr %104, align 1, !dbg !3157
    #dbg_value(i32 26, !2482, !DIExpression(), !3073)
  %108 = getelementptr inbounds nuw i8, ptr %15, i64 22, !dbg !3158
    #dbg_value(ptr %108, !2485, !DIExpression(), !3073)
  %109 = load i8, ptr %105, align 1, !dbg !3159
  %110 = getelementptr inbounds nuw i8, ptr %45, i64 22, !dbg !3160
    #dbg_value(ptr %110, !2483, !DIExpression(), !3073)
  store i8 %109, ptr %107, align 1, !dbg !3161
    #dbg_value(i32 25, !2482, !DIExpression(), !3073)
  %111 = getelementptr inbounds nuw i8, ptr %15, i64 23, !dbg !3162
    #dbg_value(ptr %111, !2485, !DIExpression(), !3073)
  %112 = load i8, ptr %108, align 1, !dbg !3163
  %113 = getelementptr inbounds nuw i8, ptr %45, i64 23, !dbg !3164
    #dbg_value(ptr %113, !2483, !DIExpression(), !3073)
  store i8 %112, ptr %110, align 1, !dbg !3165
    #dbg_value(i32 24, !2482, !DIExpression(), !3073)
  %114 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !3166
    #dbg_value(ptr %114, !2485, !DIExpression(), !3073)
  %115 = load i8, ptr %111, align 1, !dbg !3167
  %116 = getelementptr inbounds nuw i8, ptr %45, i64 24, !dbg !3168
    #dbg_value(ptr %116, !2483, !DIExpression(), !3073)
  store i8 %115, ptr %113, align 1, !dbg !3169
    #dbg_value(i32 23, !2482, !DIExpression(), !3073)
  %117 = getelementptr inbounds nuw i8, ptr %15, i64 25, !dbg !3170
    #dbg_value(ptr %117, !2485, !DIExpression(), !3073)
  %118 = load i8, ptr %114, align 1, !dbg !3171
  %119 = getelementptr inbounds nuw i8, ptr %45, i64 25, !dbg !3172
    #dbg_value(ptr %119, !2483, !DIExpression(), !3073)
  store i8 %118, ptr %116, align 1, !dbg !3173
    #dbg_value(i32 22, !2482, !DIExpression(), !3073)
  %120 = getelementptr inbounds nuw i8, ptr %15, i64 26, !dbg !3174
    #dbg_value(ptr %120, !2485, !DIExpression(), !3073)
  %121 = load i8, ptr %117, align 1, !dbg !3175
  %122 = getelementptr inbounds nuw i8, ptr %45, i64 26, !dbg !3176
    #dbg_value(ptr %122, !2483, !DIExpression(), !3073)
  store i8 %121, ptr %119, align 1, !dbg !3177
    #dbg_value(i32 21, !2482, !DIExpression(), !3073)
  %123 = getelementptr inbounds nuw i8, ptr %15, i64 27, !dbg !3178
    #dbg_value(ptr %123, !2485, !DIExpression(), !3073)
  %124 = load i8, ptr %120, align 1, !dbg !3179
  %125 = getelementptr inbounds nuw i8, ptr %45, i64 27, !dbg !3180
    #dbg_value(ptr %125, !2483, !DIExpression(), !3073)
  store i8 %124, ptr %122, align 1, !dbg !3181
    #dbg_value(i32 20, !2482, !DIExpression(), !3073)
  %126 = getelementptr inbounds nuw i8, ptr %15, i64 28, !dbg !3182
    #dbg_value(ptr %126, !2485, !DIExpression(), !3073)
  %127 = load i8, ptr %123, align 1, !dbg !3183
  %128 = getelementptr inbounds nuw i8, ptr %45, i64 28, !dbg !3184
    #dbg_value(ptr %128, !2483, !DIExpression(), !3073)
  store i8 %127, ptr %125, align 1, !dbg !3185
    #dbg_value(i32 19, !2482, !DIExpression(), !3073)
  %129 = getelementptr inbounds nuw i8, ptr %15, i64 29, !dbg !3186
    #dbg_value(ptr %129, !2485, !DIExpression(), !3073)
  %130 = load i8, ptr %126, align 1, !dbg !3187
  %131 = getelementptr inbounds nuw i8, ptr %45, i64 29, !dbg !3188
    #dbg_value(ptr %131, !2483, !DIExpression(), !3073)
  store i8 %130, ptr %128, align 1, !dbg !3189
    #dbg_value(i32 18, !2482, !DIExpression(), !3073)
  %132 = getelementptr inbounds nuw i8, ptr %15, i64 30, !dbg !3190
    #dbg_value(ptr %132, !2485, !DIExpression(), !3073)
  %133 = load i8, ptr %129, align 1, !dbg !3191
  %134 = getelementptr inbounds nuw i8, ptr %45, i64 30, !dbg !3192
    #dbg_value(ptr %134, !2483, !DIExpression(), !3073)
  store i8 %133, ptr %131, align 1, !dbg !3193
    #dbg_value(i32 17, !2482, !DIExpression(), !3073)
  %135 = getelementptr inbounds nuw i8, ptr %15, i64 31, !dbg !3194
    #dbg_value(ptr %135, !2485, !DIExpression(), !3073)
  %136 = load i8, ptr %132, align 1, !dbg !3195
  %137 = getelementptr inbounds nuw i8, ptr %45, i64 31, !dbg !3196
    #dbg_value(ptr %137, !2483, !DIExpression(), !3073)
  store i8 %136, ptr %134, align 1, !dbg !3197
    #dbg_value(i32 16, !2482, !DIExpression(), !3073)
  %138 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !3198
    #dbg_value(ptr %138, !2485, !DIExpression(), !3073)
  %139 = load i8, ptr %135, align 1, !dbg !3199
  %140 = getelementptr inbounds nuw i8, ptr %45, i64 32, !dbg !3200
    #dbg_value(ptr %140, !2483, !DIExpression(), !3073)
  store i8 %139, ptr %137, align 1, !dbg !3201
    #dbg_value(i32 15, !2482, !DIExpression(), !3073)
  %141 = getelementptr inbounds nuw i8, ptr %15, i64 33, !dbg !3202
    #dbg_value(ptr %141, !2485, !DIExpression(), !3073)
  %142 = load i8, ptr %138, align 1, !dbg !3203
  %143 = getelementptr inbounds nuw i8, ptr %45, i64 33, !dbg !3204
    #dbg_value(ptr %143, !2483, !DIExpression(), !3073)
  store i8 %142, ptr %140, align 1, !dbg !3205
    #dbg_value(i32 14, !2482, !DIExpression(), !3073)
  %144 = getelementptr inbounds nuw i8, ptr %15, i64 34, !dbg !3206
    #dbg_value(ptr %144, !2485, !DIExpression(), !3073)
  %145 = load i8, ptr %141, align 1, !dbg !3207
  %146 = getelementptr inbounds nuw i8, ptr %45, i64 34, !dbg !3208
    #dbg_value(ptr %146, !2483, !DIExpression(), !3073)
  store i8 %145, ptr %143, align 1, !dbg !3209
    #dbg_value(i32 13, !2482, !DIExpression(), !3073)
  %147 = getelementptr inbounds nuw i8, ptr %15, i64 35, !dbg !3210
    #dbg_value(ptr %147, !2485, !DIExpression(), !3073)
  %148 = load i8, ptr %144, align 1, !dbg !3211
  %149 = getelementptr inbounds nuw i8, ptr %45, i64 35, !dbg !3212
    #dbg_value(ptr %149, !2483, !DIExpression(), !3073)
  store i8 %148, ptr %146, align 1, !dbg !3213
    #dbg_value(i32 12, !2482, !DIExpression(), !3073)
  %150 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !3214
    #dbg_value(ptr %150, !2485, !DIExpression(), !3073)
  %151 = load i8, ptr %147, align 1, !dbg !3215
  %152 = getelementptr inbounds nuw i8, ptr %45, i64 36, !dbg !3216
    #dbg_value(ptr %152, !2483, !DIExpression(), !3073)
  store i8 %151, ptr %149, align 1, !dbg !3217
    #dbg_value(i32 11, !2482, !DIExpression(), !3073)
  %153 = getelementptr inbounds nuw i8, ptr %15, i64 37, !dbg !3218
    #dbg_value(ptr %153, !2485, !DIExpression(), !3073)
  %154 = load i8, ptr %150, align 1, !dbg !3219
  %155 = getelementptr inbounds nuw i8, ptr %45, i64 37, !dbg !3220
    #dbg_value(ptr %155, !2483, !DIExpression(), !3073)
  store i8 %154, ptr %152, align 1, !dbg !3221
    #dbg_value(i32 10, !2482, !DIExpression(), !3073)
  %156 = getelementptr inbounds nuw i8, ptr %15, i64 38, !dbg !3222
    #dbg_value(ptr %156, !2485, !DIExpression(), !3073)
  %157 = load i8, ptr %153, align 1, !dbg !3223
  %158 = getelementptr inbounds nuw i8, ptr %45, i64 38, !dbg !3224
    #dbg_value(ptr %158, !2483, !DIExpression(), !3073)
  store i8 %157, ptr %155, align 1, !dbg !3225
    #dbg_value(i32 9, !2482, !DIExpression(), !3073)
  %159 = getelementptr inbounds nuw i8, ptr %15, i64 39, !dbg !3226
    #dbg_value(ptr %159, !2485, !DIExpression(), !3073)
  %160 = load i8, ptr %156, align 1, !dbg !3227
  %161 = getelementptr inbounds nuw i8, ptr %45, i64 39, !dbg !3228
    #dbg_value(ptr %161, !2483, !DIExpression(), !3073)
  store i8 %160, ptr %158, align 1, !dbg !3229
    #dbg_value(i32 8, !2482, !DIExpression(), !3073)
  %162 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !3230
    #dbg_value(ptr %162, !2485, !DIExpression(), !3073)
  %163 = load i8, ptr %159, align 1, !dbg !3231
  %164 = getelementptr inbounds nuw i8, ptr %45, i64 40, !dbg !3232
    #dbg_value(ptr %164, !2483, !DIExpression(), !3073)
  store i8 %163, ptr %161, align 1, !dbg !3233
    #dbg_value(i32 7, !2482, !DIExpression(), !3073)
  %165 = getelementptr inbounds nuw i8, ptr %15, i64 41, !dbg !3234
    #dbg_value(ptr %165, !2485, !DIExpression(), !3073)
  %166 = load i8, ptr %162, align 1, !dbg !3235
  %167 = getelementptr inbounds nuw i8, ptr %45, i64 41, !dbg !3236
    #dbg_value(ptr %167, !2483, !DIExpression(), !3073)
  store i8 %166, ptr %164, align 1, !dbg !3237
    #dbg_value(i32 6, !2482, !DIExpression(), !3073)
  %168 = getelementptr inbounds nuw i8, ptr %15, i64 42, !dbg !3238
    #dbg_value(ptr %168, !2485, !DIExpression(), !3073)
  %169 = load i8, ptr %165, align 1, !dbg !3239
  %170 = getelementptr inbounds nuw i8, ptr %45, i64 42, !dbg !3240
    #dbg_value(ptr %170, !2483, !DIExpression(), !3073)
  store i8 %169, ptr %167, align 1, !dbg !3241
    #dbg_value(i32 5, !2482, !DIExpression(), !3073)
  %171 = getelementptr inbounds nuw i8, ptr %15, i64 43, !dbg !3242
    #dbg_value(ptr %171, !2485, !DIExpression(), !3073)
  %172 = load i8, ptr %168, align 1, !dbg !3243
  %173 = getelementptr inbounds nuw i8, ptr %45, i64 43, !dbg !3244
    #dbg_value(ptr %173, !2483, !DIExpression(), !3073)
  store i8 %172, ptr %170, align 1, !dbg !3245
    #dbg_value(i32 4, !2482, !DIExpression(), !3073)
  %174 = getelementptr inbounds nuw i8, ptr %15, i64 44, !dbg !3246
    #dbg_value(ptr %174, !2485, !DIExpression(), !3073)
  %175 = load i8, ptr %171, align 1, !dbg !3247
  %176 = getelementptr inbounds nuw i8, ptr %45, i64 44, !dbg !3248
    #dbg_value(ptr %176, !2483, !DIExpression(), !3073)
  store i8 %175, ptr %173, align 1, !dbg !3249
    #dbg_value(i32 3, !2482, !DIExpression(), !3073)
  %177 = getelementptr inbounds nuw i8, ptr %15, i64 45, !dbg !3250
    #dbg_value(ptr %177, !2485, !DIExpression(), !3073)
  %178 = load i8, ptr %174, align 1, !dbg !3251
  %179 = getelementptr inbounds nuw i8, ptr %45, i64 45, !dbg !3252
    #dbg_value(ptr %179, !2483, !DIExpression(), !3073)
  store i8 %178, ptr %176, align 1, !dbg !3253
    #dbg_value(i32 2, !2482, !DIExpression(), !3073)
  %180 = getelementptr inbounds nuw i8, ptr %15, i64 46, !dbg !3254
    #dbg_value(ptr %180, !2485, !DIExpression(), !3073)
  %181 = load i8, ptr %177, align 1, !dbg !3255
  %182 = getelementptr inbounds nuw i8, ptr %45, i64 46, !dbg !3256
    #dbg_value(ptr %182, !2483, !DIExpression(), !3073)
  store i8 %181, ptr %179, align 1, !dbg !3257
    #dbg_value(i32 1, !2482, !DIExpression(), !3073)
  %183 = getelementptr inbounds nuw i8, ptr %15, i64 47, !dbg !3258
    #dbg_value(ptr %183, !2485, !DIExpression(), !3073)
  %184 = load i8, ptr %180, align 1, !dbg !3259
  %185 = getelementptr inbounds nuw i8, ptr %45, i64 47, !dbg !3260
    #dbg_value(ptr %185, !2483, !DIExpression(), !3073)
  store i8 %184, ptr %182, align 1, !dbg !3261
    #dbg_value(i32 0, !2482, !DIExpression(), !3073)
    #dbg_value(ptr %183, !2485, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3073)
  %186 = load i8, ptr %183, align 1, !dbg !3262
    #dbg_value(ptr %185, !2483, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3073)
  store i8 %186, ptr %185, align 1, !dbg !3263
    #dbg_value(i32 0, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3073)
  %187 = add nsw i32 %14, 1, !dbg !3264
  br label %188, !dbg !3265

188:                                              ; preds = %41, %12
  %189 = phi i32 [ %14, %12 ], [ %187, %41 ], !dbg !3046
    #dbg_value(i32 %189, !3036, !DIExpression(), !3046)
  %190 = xor i1 %37, %38, !dbg !3265
  %191 = icmp slt i32 %189, 20
  %192 = select i1 %190, i1 %191, i1 false, !dbg !3267
  br i1 %192, label %193, label %294, !dbg !3267

193:                                              ; preds = %188
  %194 = add nsw i32 %189, 1, !dbg !3268
    #dbg_value(i32 %194, !3036, !DIExpression(), !3046)
  %195 = sext i32 %189 to i64, !dbg !3269
  %196 = getelementptr inbounds [12 x float], ptr %0, i64 %195, !dbg !3269
  %197 = fsub float %28, %36, !dbg !3270
  %198 = fdiv float %28, %197, !dbg !3271
    #dbg_value(float %198, !2384, !DIExpression(), !3272)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !3272)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !3272)
  %199 = fcmp olt float %198, 0.000000e+00, !dbg !3274
  %200 = fcmp ogt float %198, 1.000000e+00, !dbg !3275
  %201 = select i1 %200, float 1.000000e+00, float %198, !dbg !3275
  %202 = select i1 %199, float 0.000000e+00, float %201, !dbg !3275
    #dbg_value(ptr %196, !3276, !DIExpression(), !3285)
    #dbg_value(ptr %15, !3281, !DIExpression(), !3285)
    #dbg_value(ptr %20, !3282, !DIExpression(), !3285)
    #dbg_value(float %202, !3283, !DIExpression(), !3285)
    #dbg_value(i64 0, !3284, !DIExpression(), !3285)
  %203 = load float, ptr %15, align 4, !dbg !3287
  %204 = load float, ptr %20, align 4, !dbg !3290
  %205 = fsub float %204, %203, !dbg !3291
  %206 = fmul float %202, %205, !dbg !3292
  %207 = fadd float %203, %206, !dbg !3293
  store float %207, ptr %196, align 4, !dbg !3294
    #dbg_value(i64 1, !3284, !DIExpression(), !3285)
  %208 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !3287
  %209 = load float, ptr %208, align 4, !dbg !3287
  %210 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !3290
  %211 = load float, ptr %210, align 4, !dbg !3290
  %212 = fsub float %211, %209, !dbg !3291
  %213 = fmul float %202, %212, !dbg !3292
  %214 = fadd float %209, %213, !dbg !3295
  %215 = getelementptr inbounds nuw i8, ptr %196, i64 4, !dbg !3296
  store float %214, ptr %215, align 4, !dbg !3297
    #dbg_value(i64 2, !3284, !DIExpression(), !3285)
  %216 = load float, ptr %23, align 4, !dbg !3287
  %217 = load float, ptr %31, align 4, !dbg !3290
  %218 = fsub float %217, %216, !dbg !3291
  %219 = fmul float %202, %218, !dbg !3292
  %220 = fadd float %216, %219, !dbg !3298
  %221 = getelementptr inbounds nuw i8, ptr %196, i64 8, !dbg !3296
  store float %220, ptr %221, align 4, !dbg !3299
    #dbg_value(i64 3, !3284, !DIExpression(), !3285)
  %222 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !3287
  %223 = load float, ptr %222, align 4, !dbg !3287
  %224 = getelementptr inbounds nuw i8, ptr %20, i64 12, !dbg !3290
  %225 = load float, ptr %224, align 4, !dbg !3290
  %226 = fsub float %225, %223, !dbg !3291
  %227 = fmul float %202, %226, !dbg !3292
  %228 = fadd float %223, %227, !dbg !3300
  %229 = getelementptr inbounds nuw i8, ptr %196, i64 12, !dbg !3296
  store float %228, ptr %229, align 4, !dbg !3301
    #dbg_value(i64 4, !3284, !DIExpression(), !3285)
  %230 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !3287
  %231 = load float, ptr %230, align 4, !dbg !3287
  %232 = getelementptr inbounds nuw i8, ptr %20, i64 16, !dbg !3290
  %233 = load float, ptr %232, align 4, !dbg !3290
  %234 = fsub float %233, %231, !dbg !3291
  %235 = fmul float %202, %234, !dbg !3292
  %236 = fadd float %231, %235, !dbg !3302
  %237 = getelementptr inbounds nuw i8, ptr %196, i64 16, !dbg !3296
  store float %236, ptr %237, align 4, !dbg !3303
    #dbg_value(i64 5, !3284, !DIExpression(), !3285)
  %238 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !3287
  %239 = load float, ptr %238, align 4, !dbg !3287
  %240 = getelementptr inbounds nuw i8, ptr %20, i64 20, !dbg !3290
  %241 = load float, ptr %240, align 4, !dbg !3290
  %242 = fsub float %241, %239, !dbg !3291
  %243 = fmul float %202, %242, !dbg !3292
  %244 = fadd float %239, %243, !dbg !3304
  %245 = getelementptr inbounds nuw i8, ptr %196, i64 20, !dbg !3296
  store float %244, ptr %245, align 4, !dbg !3305
    #dbg_value(i64 6, !3284, !DIExpression(), !3285)
  %246 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !3287
  %247 = load float, ptr %246, align 4, !dbg !3287
  %248 = getelementptr inbounds nuw i8, ptr %20, i64 24, !dbg !3290
  %249 = load float, ptr %248, align 4, !dbg !3290
  %250 = fsub float %249, %247, !dbg !3291
  %251 = fmul float %202, %250, !dbg !3292
  %252 = fadd float %247, %251, !dbg !3306
  %253 = getelementptr inbounds nuw i8, ptr %196, i64 24, !dbg !3296
  store float %252, ptr %253, align 4, !dbg !3307
    #dbg_value(i64 7, !3284, !DIExpression(), !3285)
  %254 = getelementptr inbounds nuw i8, ptr %15, i64 28, !dbg !3287
  %255 = load float, ptr %254, align 4, !dbg !3287
  %256 = getelementptr inbounds nuw i8, ptr %20, i64 28, !dbg !3290
  %257 = load float, ptr %256, align 4, !dbg !3290
  %258 = fsub float %257, %255, !dbg !3291
  %259 = fmul float %202, %258, !dbg !3292
  %260 = fadd float %255, %259, !dbg !3308
  %261 = getelementptr inbounds nuw i8, ptr %196, i64 28, !dbg !3296
  store float %260, ptr %261, align 4, !dbg !3309
    #dbg_value(i64 8, !3284, !DIExpression(), !3285)
  %262 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !3287
  %263 = load float, ptr %262, align 4, !dbg !3287
  %264 = getelementptr inbounds nuw i8, ptr %20, i64 32, !dbg !3290
  %265 = load float, ptr %264, align 4, !dbg !3290
  %266 = fsub float %265, %263, !dbg !3291
  %267 = fmul float %202, %266, !dbg !3292
  %268 = fadd float %263, %267, !dbg !3310
  %269 = getelementptr inbounds nuw i8, ptr %196, i64 32, !dbg !3296
  store float %268, ptr %269, align 4, !dbg !3311
    #dbg_value(i64 9, !3284, !DIExpression(), !3285)
  %270 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !3287
  %271 = load float, ptr %270, align 4, !dbg !3287
  %272 = getelementptr inbounds nuw i8, ptr %20, i64 36, !dbg !3290
  %273 = load float, ptr %272, align 4, !dbg !3290
  %274 = fsub float %273, %271, !dbg !3291
  %275 = fmul float %202, %274, !dbg !3292
  %276 = fadd float %271, %275, !dbg !3312
  %277 = getelementptr inbounds nuw i8, ptr %196, i64 36, !dbg !3296
  store float %276, ptr %277, align 4, !dbg !3313
    #dbg_value(i64 10, !3284, !DIExpression(), !3285)
  %278 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !3287
  %279 = load float, ptr %278, align 4, !dbg !3287
  %280 = getelementptr inbounds nuw i8, ptr %20, i64 40, !dbg !3290
  %281 = load float, ptr %280, align 4, !dbg !3290
  %282 = fsub float %281, %279, !dbg !3291
  %283 = fmul float %202, %282, !dbg !3292
  %284 = fadd float %279, %283, !dbg !3314
  %285 = getelementptr inbounds nuw i8, ptr %196, i64 40, !dbg !3296
  store float %284, ptr %285, align 4, !dbg !3315
    #dbg_value(i64 11, !3284, !DIExpression(), !3285)
  %286 = getelementptr inbounds nuw i8, ptr %15, i64 44, !dbg !3287
  %287 = load float, ptr %286, align 4, !dbg !3287
  %288 = getelementptr inbounds nuw i8, ptr %20, i64 44, !dbg !3290
  %289 = load float, ptr %288, align 4, !dbg !3290
  %290 = fsub float %289, %287, !dbg !3291
  %291 = fmul float %202, %290, !dbg !3292
  %292 = fadd float %287, %291, !dbg !3316
  %293 = getelementptr inbounds nuw i8, ptr %196, i64 44, !dbg !3296
  store float %292, ptr %293, align 4, !dbg !3317
    #dbg_value(i64 12, !3284, !DIExpression(), !3285)
  br label %294, !dbg !3318

294:                                              ; preds = %193, %188
  %295 = phi i32 [ %194, %193 ], [ %189, %188 ], !dbg !3050
    #dbg_value(i64 %16, !3035, !DIExpression(), !3046)
    #dbg_value(i32 %295, !3036, !DIExpression(), !3046)
  %296 = icmp eq i64 %16, %11, !dbg !3319
  br i1 %296, label %297, label %12, !dbg !3320, !llvm.loop !3321

297:                                              ; preds = %294, %7
  %298 = phi i32 [ 0, %7 ], [ %295, %294 ], !dbg !3046
  ret i32 %298, !dbg !3324
}

; Function Attrs: nounwind uwtable
define internal fastcc void @td_fan(ptr noundef nonnull captures(none) %0, i32 noundef range(i32 3, -2147483648) %1, ptr noundef readonly captures(address_is_null) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(address_is_null) %6, ptr noundef readonly captures(address_is_null) %7, ptr noundef nonnull readonly captures(none) %8) unnamed_addr #0 !dbg !3325 {
  %10 = alloca %struct.TdNext, align 8, !DIAssignID !3359
  %11 = alloca [36 x float], align 16, !DIAssignID !3360
    #dbg_assign(i1 poison, !3339, !DIExpression(), !3360, ptr %11, !DIExpression(), !3361)
  %12 = alloca [3 x i32], align 4, !DIAssignID !3362
    #dbg_assign(i1 poison, !3351, !DIExpression(), !3362, ptr %12, !DIExpression(), !3363)
    #dbg_value(ptr %0, !3329, !DIExpression(), !3361)
    #dbg_value(i32 %1, !3330, !DIExpression(), !3361)
    #dbg_value(ptr %2, !3331, !DIExpression(), !3361)
    #dbg_value(ptr %3, !3332, !DIExpression(), !3361)
    #dbg_value(ptr %4, !3333, !DIExpression(), !3361)
    #dbg_value(ptr %5, !3334, !DIExpression(), !3361)
    #dbg_value(ptr %6, !3335, !DIExpression(), !3361)
    #dbg_value(ptr %7, !3336, !DIExpression(), !3361)
    #dbg_value(ptr poison, !3337, !DIExpression(), !3361)
    #dbg_value(ptr %8, !3338, !DIExpression(), !3361)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #7, !dbg !3364
    #dbg_value(ptr %0, !3365, !DIExpression(), !3377)
    #dbg_value(i32 %1, !3370, !DIExpression(), !3377)
    #dbg_value(ptr %6, !3371, !DIExpression(), !3377)
    #dbg_value(float poison, !3373, !DIExpression(), !3377)
    #dbg_value(float poison, !3374, !DIExpression(), !3377)
    #dbg_value(float poison, !3375, !DIExpression(), !3377)
    #dbg_value(float poison, !3376, !DIExpression(), !3377)
  %13 = icmp eq ptr %6, null, !dbg !3380
  br i1 %13, label %54, label %14, !dbg !3382

14:                                               ; preds = %9
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3383
  %16 = load float, ptr %15, align 4, !dbg !3384
    #dbg_value(float %16, !3375, !DIExpression(), !3377)
    #dbg_value(float %16, !3376, !DIExpression(), !3377)
  %17 = load float, ptr %0, align 4, !dbg !3385
    #dbg_value(float %17, !3373, !DIExpression(), !3377)
    #dbg_value(float %17, !3374, !DIExpression(), !3377)
    #dbg_value(i32 1, !3372, !DIExpression(), !3377)
  %18 = zext nneg i32 %1 to i64, !dbg !3386
  br label %19, !dbg !3389

19:                                               ; preds = %19, %14
  %20 = phi i64 [ 1, %14 ], [ %37, %19 ]
  %21 = phi float [ %16, %14 ], [ %36, %19 ]
  %22 = phi float [ %16, %14 ], [ %34, %19 ]
  %23 = phi float [ %17, %14 ], [ %30, %19 ]
  %24 = phi float [ %17, %14 ], [ %28, %19 ]
    #dbg_value(float %21, !3376, !DIExpression(), !3377)
    #dbg_value(float %22, !3375, !DIExpression(), !3377)
    #dbg_value(float %23, !3374, !DIExpression(), !3377)
    #dbg_value(float %24, !3373, !DIExpression(), !3377)
    #dbg_value(i64 %20, !3372, !DIExpression(), !3377)
  %25 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %20, !dbg !3390
  %26 = load float, ptr %25, align 4, !dbg !3390
    #dbg_value(float %24, !518, !DIExpression(), !3392)
    #dbg_value(float %26, !523, !DIExpression(), !3392)
  %27 = fcmp olt float %24, %26, !dbg !3394
  %28 = select i1 %27, float %24, float %26, !dbg !3395
    #dbg_value(float %28, !3373, !DIExpression(), !3377)
    #dbg_value(float %23, !532, !DIExpression(), !3396)
    #dbg_value(float %26, !535, !DIExpression(), !3396)
  %29 = fcmp ogt float %23, %26, !dbg !3398
  %30 = select i1 %29, float %23, float %26, !dbg !3399
    #dbg_value(float %30, !3374, !DIExpression(), !3377)
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 8, !dbg !3400
  %32 = load float, ptr %31, align 4, !dbg !3400
    #dbg_value(float %22, !518, !DIExpression(), !3401)
    #dbg_value(float %32, !523, !DIExpression(), !3401)
  %33 = fcmp olt float %22, %32, !dbg !3403
  %34 = select i1 %33, float %22, float %32, !dbg !3404
    #dbg_value(float %34, !3375, !DIExpression(), !3377)
    #dbg_value(float %21, !532, !DIExpression(), !3405)
    #dbg_value(float %32, !535, !DIExpression(), !3405)
  %35 = fcmp ogt float %21, %32, !dbg !3407
  %36 = select i1 %35, float %21, float %32, !dbg !3408
    #dbg_value(float %36, !3376, !DIExpression(), !3377)
  %37 = add nuw nsw i64 %20, 1, !dbg !3409
    #dbg_value(i64 %37, !3372, !DIExpression(), !3377)
  %38 = icmp eq i64 %37, %18, !dbg !3386
  br i1 %38, label %39, label %19, !dbg !3410, !llvm.loop !3411

39:                                               ; preds = %19
  %40 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !3414
  %41 = load float, ptr %40, align 4, !dbg !3414
  %42 = fcmp ugt float %28, %41, !dbg !3415
  br i1 %42, label %418, label %43, !dbg !3416

43:                                               ; preds = %39
  %44 = load float, ptr %6, align 4, !dbg !3417
  %45 = fcmp ult float %30, %44, !dbg !3418
  br i1 %45, label %418, label %46, !dbg !3419

46:                                               ; preds = %43
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !3420
  %48 = load float, ptr %47, align 4, !dbg !3420
  %49 = fcmp ugt float %34, %48, !dbg !3421
  br i1 %49, label %418, label %50, !dbg !3422

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3423
  %52 = load float, ptr %51, align 4, !dbg !3423
  %53 = fcmp ult float %36, %52, !dbg !3424
  br i1 %53, label %418, label %54, !dbg !3425

54:                                               ; preds = %9, %50
  %55 = icmp eq ptr %2, null, !dbg !3426
  br i1 %55, label %173, label %56, !dbg !3427

56:                                               ; preds = %54
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %59 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %62 = icmp eq ptr %7, null
    #dbg_value(i32 0, !3340, !DIExpression(), !3361)
  %63 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %64 = getelementptr inbounds nuw i8, ptr %7, i64 20
  %65 = getelementptr inbounds nuw i8, ptr %7, i64 24
  %66 = zext nneg i32 %1 to i64, !dbg !3428
  br label %67, !dbg !3429

67:                                               ; preds = %136, %56
  %68 = phi i64 [ 0, %56 ], [ %137, %136 ]
    #dbg_value(i64 %68, !3340, !DIExpression(), !3361)
  %69 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %68, !dbg !3430
  %70 = load float, ptr %69, align 4, !dbg !3430
  %71 = getelementptr inbounds nuw i8, ptr %69, i64 4, !dbg !3431
  %72 = load float, ptr %71, align 4, !dbg !3431
  %73 = getelementptr inbounds nuw i8, ptr %69, i64 8, !dbg !3432
  %74 = load float, ptr %73, align 4, !dbg !3432
    #dbg_value(ptr %2, !2346, !DIExpression(), !3433)
    #dbg_value(float %70, !2351, !DIExpression(), !3433)
    #dbg_value(float %72, !2352, !DIExpression(), !3433)
    #dbg_value(float %74, !2353, !DIExpression(), !3433)
  %75 = load float, ptr %57, align 4, !dbg !3435
  %76 = load float, ptr %58, align 4, !dbg !3436
  %77 = load float, ptr %2, align 4, !dbg !3437
  %78 = fsub float %70, %77, !dbg !3438
  %79 = fmul float %76, %78, !dbg !3439
  %80 = fadd float %75, %79, !dbg !3440
  %81 = load float, ptr %59, align 4, !dbg !3441
  %82 = load float, ptr %60, align 4, !dbg !3442
  %83 = fsub float %74, %82, !dbg !3443
  %84 = fmul float %81, %83, !dbg !3444
  %85 = fadd float %80, %84, !dbg !3445
  %86 = fsub float %72, %85, !dbg !3446
    #dbg_value(float %86, !2354, !DIExpression(), !3433)
  %87 = load float, ptr %61, align 4, !dbg !3447
  %88 = fmul float %87, 0x3FD6666660000000, !dbg !3448
  %89 = fadd float %88, 3.000000e+00, !dbg !3449
    #dbg_value(float %89, !2355, !DIExpression(), !3433)
  %90 = fmul float %87, 0x3FE3333320000000, !dbg !3450
  %91 = fadd float %90, 3.000000e+00, !dbg !3451
    #dbg_value(float %91, !2356, !DIExpression(), !3433)
  %92 = fneg float %89, !dbg !3452
  %93 = fcmp olt float %86, %92, !dbg !3453
  br i1 %93, label %94, label %103, !dbg !3454

94:                                               ; preds = %67
  %95 = fneg float %86, !dbg !3455
  %96 = fsub float %95, %89, !dbg !3456
  %97 = fdiv float %96, %89, !dbg !3457
  %98 = fsub float 1.000000e+00, %97, !dbg !3458
    #dbg_value(float %98, !2384, !DIExpression(), !3459)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !3459)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !3459)
  %99 = fcmp olt float %98, 0.000000e+00, !dbg !3461
  %100 = fcmp ogt float %98, 1.000000e+00, !dbg !3462
  %101 = select i1 %100, float 1.000000e+00, float %98, !dbg !3462
  %102 = select i1 %99, float 0.000000e+00, float %101, !dbg !3462
  br label %113, !dbg !3463

103:                                              ; preds = %67
  %104 = fcmp ogt float %86, %91, !dbg !3464
  br i1 %104, label %105, label %113, !dbg !3465

105:                                              ; preds = %103
  %106 = fsub float %86, %91, !dbg !3466
  %107 = fdiv float %106, %91, !dbg !3467
  %108 = fsub float 1.000000e+00, %107, !dbg !3468
    #dbg_value(float %108, !2384, !DIExpression(), !3469)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !3469)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !3469)
  %109 = fcmp olt float %108, 0.000000e+00, !dbg !3471
  %110 = fcmp ogt float %108, 1.000000e+00, !dbg !3472
  %111 = select i1 %110, float 1.000000e+00, float %108, !dbg !3472
  %112 = select i1 %109, float 0.000000e+00, float %111, !dbg !3472
  br label %113, !dbg !3473

113:                                              ; preds = %94, %103, %105
  %114 = phi float [ %102, %94 ], [ %112, %105 ], [ 1.000000e+00, %103 ], !dbg !3433
    #dbg_value(float %114, !3342, !DIExpression(), !3474)
  %115 = getelementptr inbounds nuw float, ptr %4, i64 %68, !dbg !3475
  %116 = load float, ptr %115, align 4, !dbg !3475
  %117 = fsub float 1.000000e+00, %116, !dbg !3476
  %118 = fmul float %114, %117, !dbg !3477
  %119 = fsub float 1.000000e+00, %118, !dbg !3478
    #dbg_value(float %119, !3347, !DIExpression(), !3474)
  %120 = getelementptr inbounds nuw float, ptr %3, i64 %68, !dbg !3479
  %121 = load float, ptr %120, align 4, !dbg !3479
  %122 = fmul float %114, %121, !dbg !3480
  %123 = fadd float %72, %122, !dbg !3481
  store float %123, ptr %71, align 4, !dbg !3482
  br i1 %62, label %124, label %138, !dbg !3483

124:                                              ; preds = %113
  %125 = getelementptr inbounds nuw i8, ptr %69, i64 16, !dbg !3484
  %126 = load float, ptr %125, align 4, !dbg !3486
  %127 = fmul float %119, %126, !dbg !3487
  store float %127, ptr %125, align 4, !dbg !3488
  %128 = getelementptr inbounds nuw i8, ptr %69, i64 20, !dbg !3489
  %129 = load float, ptr %128, align 4, !dbg !3490
  %130 = fmul float %119, %129, !dbg !3491
  store float %130, ptr %128, align 4, !dbg !3492
  %131 = getelementptr inbounds nuw i8, ptr %69, i64 24, !dbg !3493
  %132 = load float, ptr %131, align 4, !dbg !3494
  %133 = fmul float %119, %132, !dbg !3495
  store float %133, ptr %131, align 4, !dbg !3496
  %134 = add nuw nsw i64 %68, 1, !dbg !3497
    #dbg_value(i64 %134, !3340, !DIExpression(), !3361)
  %135 = icmp eq i64 %134, %66, !dbg !3428
  br i1 %135, label %173, label %136, !dbg !3498

136:                                              ; preds = %124, %138
  %137 = phi i64 [ %134, %124 ], [ %159, %138 ]
  br label %67, !dbg !3430

138:                                              ; preds = %113
  %139 = fmul float %119, 0x3FD851EB80000000, !dbg !3499
  %140 = fadd float %139, 0x3FE3D70A20000000, !dbg !3500
    #dbg_value(float %140, !3348, !DIExpression(), !3501)
  %141 = load float, ptr %63, align 8, !dbg !3502
  %142 = fmul float %140, %141, !dbg !3503
  %143 = getelementptr inbounds nuw i8, ptr %69, i64 16, !dbg !3504
  store float %142, ptr %143, align 4, !dbg !3505
  %144 = load float, ptr %64, align 4, !dbg !3506
  %145 = fmul float %140, %144, !dbg !3507
  %146 = getelementptr inbounds nuw i8, ptr %69, i64 20, !dbg !3508
  store float %145, ptr %146, align 4, !dbg !3509
  %147 = load float, ptr %65, align 8, !dbg !3510
  %148 = fmul float %140, %147, !dbg !3511
  %149 = getelementptr inbounds nuw i8, ptr %69, i64 24, !dbg !3512
  store float %148, ptr %149, align 4, !dbg !3513
  %150 = getelementptr inbounds nuw float, ptr %5, i64 %68, !dbg !3514
  %151 = load float, ptr %150, align 4, !dbg !3514
  %152 = fmul float %151, 1.280000e+02, !dbg !3515
  %153 = fmul float %114, %152, !dbg !3516
  %154 = getelementptr inbounds nuw i8, ptr %69, i64 28, !dbg !3517
  store float %153, ptr %154, align 4, !dbg !3518
  %155 = getelementptr inbounds nuw i8, ptr %69, i64 32, !dbg !3519
  %156 = getelementptr inbounds nuw i8, ptr %69, i64 36, !dbg !3520
    #dbg_value(ptr %2, !3521, !DIExpression(), !3530)
    #dbg_value(float %70, !3526, !DIExpression(), !3530)
    #dbg_value(float %74, !3527, !DIExpression(), !3530)
    #dbg_value(ptr %155, !3528, !DIExpression(), !3530)
    #dbg_value(ptr %156, !3529, !DIExpression(), !3530)
  %157 = fdiv float %70, 4.000000e+01, !dbg !3532
  store float %157, ptr %155, align 4, !dbg !3533
  %158 = fdiv float %74, 4.000000e+01, !dbg !3534
  store float %158, ptr %156, align 4, !dbg !3535
  %159 = add nuw nsw i64 %68, 1, !dbg !3536
    #dbg_value(i64 %159, !3340, !DIExpression(), !3361)
  %160 = icmp eq i64 %159, %66, !dbg !3537
  br i1 %160, label %161, label %136, !dbg !3538

161:                                              ; preds = %138, %167
  %162 = phi i64 [ %168, %167 ], [ 0, %138 ]
    #dbg_value(i64 %162, !3340, !DIExpression(), !3361)
  %163 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %162, !dbg !3539
  %164 = getelementptr inbounds nuw i8, ptr %163, i64 28, !dbg !3539
  %165 = load float, ptr %164, align 4, !dbg !3539
  %166 = fcmp ogt float %165, 5.000000e-01, !dbg !3545
  br i1 %166, label %170, label %167, !dbg !3546

167:                                              ; preds = %161
  %168 = add nuw nsw i64 %162, 1, !dbg !3547
    #dbg_value(i64 %168, !3340, !DIExpression(), !3361)
  %169 = icmp eq i64 %168, %66, !dbg !3548
  br i1 %169, label %418, label %161, !dbg !3549, !llvm.loop !3550

170:                                              ; preds = %161
  %171 = trunc nuw nsw i64 %162 to i32
  %172 = icmp eq i32 %1, %171, !dbg !3553
  br i1 %172, label %418, label %173, !dbg !3555

173:                                              ; preds = %124, %54, %170
  %174 = phi i1 [ false, %54 ], [ true, %170 ], [ false, %124 ]
    #dbg_value(i32 1, !3340, !DIExpression(), !3361)
  %175 = getelementptr inbounds nuw i8, ptr %12, i64 4
  %176 = getelementptr inbounds nuw i8, ptr %12, i64 8
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %178 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %179 = getelementptr inbounds nuw i8, ptr %8, i64 32
  %180 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %181 = getelementptr inbounds nuw i8, ptr %8, i64 40
  %182 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %183 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %184 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %185 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %186 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %187 = getelementptr inbounds nuw i8, ptr %10, i64 32
  %188 = getelementptr inbounds nuw i8, ptr %10, i64 36
  %189 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %190 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %191 = add nsw i32 %1, -1, !dbg !3556
  %192 = zext nneg i32 %191 to i64, !dbg !3557
  br label %193, !dbg !3556

193:                                              ; preds = %173, %414
  %194 = phi i64 [ 1, %173 ], [ %416, %414 ]
  %195 = phi i64 [ 2, %173 ], [ %415, %414 ]
    #dbg_value(i64 %194, !3340, !DIExpression(), !3361)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #7, !dbg !3558
  store i32 0, ptr %12, align 4, !dbg !3559, !DIAssignID !3560
    #dbg_assign(i32 0, !3351, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3560, ptr %12, !DIExpression(), !3363)
  %196 = trunc nuw nsw i64 %194 to i32, !dbg !3559
  store i32 %196, ptr %175, align 4, !dbg !3559, !DIAssignID !3561
    #dbg_assign(i64 %194, !3351, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3561, ptr %175, !DIExpression(), !3363)
  %197 = trunc nuw nsw i64 %195 to i32, !dbg !3559
  store i32 %197, ptr %176, align 4, !dbg !3559, !DIAssignID !3562
    #dbg_assign(i64 %195, !3351, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3562, ptr %176, !DIExpression(), !3363)
  %198 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %194, !dbg !3563
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 4, !dbg !3563
  %200 = load float, ptr %199, align 4, !dbg !3563
  %201 = load float, ptr %177, align 4, !dbg !3564
  %202 = fsub float %200, %201, !dbg !3565
  %203 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %195, !dbg !3566
  %204 = getelementptr inbounds nuw i8, ptr %203, i64 8, !dbg !3566
  %205 = load float, ptr %204, align 4, !dbg !3566
  %206 = load float, ptr %178, align 4, !dbg !3567
  %207 = fsub float %205, %206, !dbg !3568
  %208 = fmul float %202, %207, !dbg !3569
  %209 = getelementptr inbounds nuw i8, ptr %198, i64 8, !dbg !3570
  %210 = load float, ptr %209, align 4, !dbg !3570
  %211 = fsub float %210, %206, !dbg !3571
  %212 = getelementptr inbounds nuw i8, ptr %203, i64 4, !dbg !3572
  %213 = load float, ptr %212, align 4, !dbg !3572
  %214 = fsub float %213, %201, !dbg !3573
  %215 = fmul float %211, %214, !dbg !3574
  %216 = fsub float %208, %215, !dbg !3575
    #dbg_value(float %216, !3356, !DIExpression(), !3363)
  %217 = load float, ptr %203, align 4, !dbg !3576
  %218 = load float, ptr %0, align 4, !dbg !3577
  %219 = fsub float %217, %218, !dbg !3578
  %220 = fmul float %211, %219, !dbg !3579
  %221 = load float, ptr %198, align 4, !dbg !3580
  %222 = fsub float %221, %218, !dbg !3581
  %223 = fmul float %207, %222, !dbg !3582
  %224 = fsub float %220, %223, !dbg !3583
    #dbg_value(float %224, !3357, !DIExpression(), !3363)
  %225 = fmul float %214, %222, !dbg !3584
  %226 = fmul float %202, %219, !dbg !3585
  %227 = fsub float %225, %226, !dbg !3586
    #dbg_value(float %227, !3358, !DIExpression(), !3363)
  %228 = fmul float %216, %216, !dbg !3587
  %229 = fmul float %224, %224, !dbg !3589
  %230 = fadd float %228, %229, !dbg !3590
  %231 = fmul float %227, %227, !dbg !3591
  %232 = fadd float %231, %230, !dbg !3592
  %233 = fcmp olt float %232, 0x3D71979980000000, !dbg !3593
  br i1 %233, label %414, label %234, !dbg !3594

234:                                              ; preds = %193, %234
  %235 = phi i64 [ %384, %234 ], [ 0, %193 ]
    #dbg_value(i64 %235, !3341, !DIExpression(), !3361)
  %236 = mul nuw nsw i64 %235, 48, !dbg !3595
  %237 = getelementptr inbounds nuw i8, ptr %11, i64 %236, !dbg !3595
  %238 = getelementptr inbounds nuw i32, ptr %12, i64 %235, !dbg !3598
  %239 = load i32, ptr %238, align 4, !dbg !3598
  %240 = sext i32 %239 to i64, !dbg !3599
  %241 = getelementptr inbounds [12 x float], ptr %0, i64 %240, !dbg !3599
    #dbg_value(ptr %237, !2476, !DIExpression(), !3600)
    #dbg_value(ptr %241, !2481, !DIExpression(), !3600)
    #dbg_value(ptr %241, !2485, !DIExpression(), !3600)
    #dbg_value(ptr %237, !2483, !DIExpression(), !3600)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3600)
  %242 = getelementptr inbounds nuw i8, ptr %241, i64 1, !dbg !3602
    #dbg_value(ptr %242, !2485, !DIExpression(), !3600)
  %243 = load i8, ptr %241, align 1, !dbg !3603
  %244 = getelementptr inbounds nuw i8, ptr %237, i64 1, !dbg !3604
    #dbg_value(ptr %244, !2483, !DIExpression(), !3600)
  store i8 %243, ptr %237, align 16, !dbg !3605
  %245 = getelementptr inbounds nuw i8, ptr %241, i64 2, !dbg !3606
    #dbg_value(ptr %245, !2485, !DIExpression(), !3600)
  %246 = load i8, ptr %242, align 1, !dbg !3607
  %247 = getelementptr inbounds nuw i8, ptr %237, i64 2, !dbg !3608
    #dbg_value(ptr %247, !2483, !DIExpression(), !3600)
  store i8 %246, ptr %244, align 1, !dbg !3609
  %248 = getelementptr inbounds nuw i8, ptr %241, i64 3, !dbg !3610
    #dbg_value(ptr %248, !2485, !DIExpression(), !3600)
  %249 = load i8, ptr %245, align 1, !dbg !3611
  %250 = getelementptr inbounds nuw i8, ptr %237, i64 3, !dbg !3612
    #dbg_value(ptr %250, !2483, !DIExpression(), !3600)
  store i8 %249, ptr %247, align 2, !dbg !3613
  %251 = getelementptr inbounds nuw i8, ptr %241, i64 4, !dbg !3614
    #dbg_value(ptr %251, !2485, !DIExpression(), !3600)
  %252 = load i8, ptr %248, align 1, !dbg !3615
  %253 = getelementptr inbounds nuw i8, ptr %237, i64 4, !dbg !3616
    #dbg_value(ptr %253, !2483, !DIExpression(), !3600)
  store i8 %252, ptr %250, align 1, !dbg !3617
  %254 = getelementptr inbounds nuw i8, ptr %241, i64 5, !dbg !3618
    #dbg_value(ptr %254, !2485, !DIExpression(), !3600)
  %255 = load i8, ptr %251, align 1, !dbg !3619
  %256 = getelementptr inbounds nuw i8, ptr %237, i64 5, !dbg !3620
    #dbg_value(ptr %256, !2483, !DIExpression(), !3600)
  store i8 %255, ptr %253, align 4, !dbg !3621
  %257 = getelementptr inbounds nuw i8, ptr %241, i64 6, !dbg !3622
    #dbg_value(ptr %257, !2485, !DIExpression(), !3600)
  %258 = load i8, ptr %254, align 1, !dbg !3623
  %259 = getelementptr inbounds nuw i8, ptr %237, i64 6, !dbg !3624
    #dbg_value(ptr %259, !2483, !DIExpression(), !3600)
  store i8 %258, ptr %256, align 1, !dbg !3625
  %260 = getelementptr inbounds nuw i8, ptr %241, i64 7, !dbg !3626
    #dbg_value(ptr %260, !2485, !DIExpression(), !3600)
  %261 = load i8, ptr %257, align 1, !dbg !3627
  %262 = getelementptr inbounds nuw i8, ptr %237, i64 7, !dbg !3628
    #dbg_value(ptr %262, !2483, !DIExpression(), !3600)
  store i8 %261, ptr %259, align 2, !dbg !3629
  %263 = getelementptr inbounds nuw i8, ptr %241, i64 8, !dbg !3630
    #dbg_value(ptr %263, !2485, !DIExpression(), !3600)
  %264 = load i8, ptr %260, align 1, !dbg !3631
  %265 = getelementptr inbounds nuw i8, ptr %237, i64 8, !dbg !3632
    #dbg_value(ptr %265, !2483, !DIExpression(), !3600)
  store i8 %264, ptr %262, align 1, !dbg !3633
  %266 = getelementptr inbounds nuw i8, ptr %241, i64 9, !dbg !3634
    #dbg_value(ptr %266, !2485, !DIExpression(), !3600)
  %267 = load i8, ptr %263, align 1, !dbg !3635
  %268 = getelementptr inbounds nuw i8, ptr %237, i64 9, !dbg !3636
    #dbg_value(ptr %268, !2483, !DIExpression(), !3600)
  store i8 %267, ptr %265, align 8, !dbg !3637
  %269 = getelementptr inbounds nuw i8, ptr %241, i64 10, !dbg !3638
    #dbg_value(ptr %269, !2485, !DIExpression(), !3600)
  %270 = load i8, ptr %266, align 1, !dbg !3639
  %271 = getelementptr inbounds nuw i8, ptr %237, i64 10, !dbg !3640
    #dbg_value(ptr %271, !2483, !DIExpression(), !3600)
  store i8 %270, ptr %268, align 1, !dbg !3641
  %272 = getelementptr inbounds nuw i8, ptr %241, i64 11, !dbg !3642
    #dbg_value(ptr %272, !2485, !DIExpression(), !3600)
  %273 = load i8, ptr %269, align 1, !dbg !3643
  %274 = getelementptr inbounds nuw i8, ptr %237, i64 11, !dbg !3644
    #dbg_value(ptr %274, !2483, !DIExpression(), !3600)
  store i8 %273, ptr %271, align 2, !dbg !3645
  %275 = getelementptr inbounds nuw i8, ptr %241, i64 12, !dbg !3646
    #dbg_value(ptr %275, !2485, !DIExpression(), !3600)
  %276 = load i8, ptr %272, align 1, !dbg !3647
  %277 = getelementptr inbounds nuw i8, ptr %237, i64 12, !dbg !3648
    #dbg_value(ptr %277, !2483, !DIExpression(), !3600)
  store i8 %276, ptr %274, align 1, !dbg !3649
  %278 = getelementptr inbounds nuw i8, ptr %241, i64 13, !dbg !3650
    #dbg_value(ptr %278, !2485, !DIExpression(), !3600)
  %279 = load i8, ptr %275, align 1, !dbg !3651
  %280 = getelementptr inbounds nuw i8, ptr %237, i64 13, !dbg !3652
    #dbg_value(ptr %280, !2483, !DIExpression(), !3600)
  store i8 %279, ptr %277, align 4, !dbg !3653
  %281 = getelementptr inbounds nuw i8, ptr %241, i64 14, !dbg !3654
    #dbg_value(ptr %281, !2485, !DIExpression(), !3600)
  %282 = load i8, ptr %278, align 1, !dbg !3655
  %283 = getelementptr inbounds nuw i8, ptr %237, i64 14, !dbg !3656
    #dbg_value(ptr %283, !2483, !DIExpression(), !3600)
  store i8 %282, ptr %280, align 1, !dbg !3657
  %284 = getelementptr inbounds nuw i8, ptr %241, i64 15, !dbg !3658
    #dbg_value(ptr %284, !2485, !DIExpression(), !3600)
  %285 = load i8, ptr %281, align 1, !dbg !3659
  %286 = getelementptr inbounds nuw i8, ptr %237, i64 15, !dbg !3660
    #dbg_value(ptr %286, !2483, !DIExpression(), !3600)
  store i8 %285, ptr %283, align 2, !dbg !3661
  %287 = getelementptr inbounds nuw i8, ptr %241, i64 16, !dbg !3662
    #dbg_value(ptr %287, !2485, !DIExpression(), !3600)
  %288 = load i8, ptr %284, align 1, !dbg !3663
  %289 = getelementptr inbounds nuw i8, ptr %237, i64 16, !dbg !3664
    #dbg_value(ptr %289, !2483, !DIExpression(), !3600)
  store i8 %288, ptr %286, align 1, !dbg !3665
  %290 = getelementptr inbounds nuw i8, ptr %241, i64 17, !dbg !3666
    #dbg_value(ptr %290, !2485, !DIExpression(), !3600)
  %291 = load i8, ptr %287, align 1, !dbg !3667
  %292 = getelementptr inbounds nuw i8, ptr %237, i64 17, !dbg !3668
    #dbg_value(ptr %292, !2483, !DIExpression(), !3600)
  store i8 %291, ptr %289, align 16, !dbg !3669
  %293 = getelementptr inbounds nuw i8, ptr %241, i64 18, !dbg !3670
    #dbg_value(ptr %293, !2485, !DIExpression(), !3600)
  %294 = load i8, ptr %290, align 1, !dbg !3671
  %295 = getelementptr inbounds nuw i8, ptr %237, i64 18, !dbg !3672
    #dbg_value(ptr %295, !2483, !DIExpression(), !3600)
  store i8 %294, ptr %292, align 1, !dbg !3673
  %296 = getelementptr inbounds nuw i8, ptr %241, i64 19, !dbg !3674
    #dbg_value(ptr %296, !2485, !DIExpression(), !3600)
  %297 = load i8, ptr %293, align 1, !dbg !3675
  %298 = getelementptr inbounds nuw i8, ptr %237, i64 19, !dbg !3676
    #dbg_value(ptr %298, !2483, !DIExpression(), !3600)
  store i8 %297, ptr %295, align 2, !dbg !3677
  %299 = getelementptr inbounds nuw i8, ptr %241, i64 20, !dbg !3678
    #dbg_value(ptr %299, !2485, !DIExpression(), !3600)
  %300 = load i8, ptr %296, align 1, !dbg !3679
  %301 = getelementptr inbounds nuw i8, ptr %237, i64 20, !dbg !3680
    #dbg_value(ptr %301, !2483, !DIExpression(), !3600)
  store i8 %300, ptr %298, align 1, !dbg !3681
  %302 = getelementptr inbounds nuw i8, ptr %241, i64 21, !dbg !3682
    #dbg_value(ptr %302, !2485, !DIExpression(), !3600)
  %303 = load i8, ptr %299, align 1, !dbg !3683
  %304 = getelementptr inbounds nuw i8, ptr %237, i64 21, !dbg !3684
    #dbg_value(ptr %304, !2483, !DIExpression(), !3600)
  store i8 %303, ptr %301, align 4, !dbg !3685
  %305 = getelementptr inbounds nuw i8, ptr %241, i64 22, !dbg !3686
    #dbg_value(ptr %305, !2485, !DIExpression(), !3600)
  %306 = load i8, ptr %302, align 1, !dbg !3687
  %307 = getelementptr inbounds nuw i8, ptr %237, i64 22, !dbg !3688
    #dbg_value(ptr %307, !2483, !DIExpression(), !3600)
  store i8 %306, ptr %304, align 1, !dbg !3689
  %308 = getelementptr inbounds nuw i8, ptr %241, i64 23, !dbg !3690
    #dbg_value(ptr %308, !2485, !DIExpression(), !3600)
  %309 = load i8, ptr %305, align 1, !dbg !3691
  %310 = getelementptr inbounds nuw i8, ptr %237, i64 23, !dbg !3692
    #dbg_value(ptr %310, !2483, !DIExpression(), !3600)
  store i8 %309, ptr %307, align 2, !dbg !3693
  %311 = getelementptr inbounds nuw i8, ptr %241, i64 24, !dbg !3694
    #dbg_value(ptr %311, !2485, !DIExpression(), !3600)
  %312 = load i8, ptr %308, align 1, !dbg !3695
  %313 = getelementptr inbounds nuw i8, ptr %237, i64 24, !dbg !3696
    #dbg_value(ptr %313, !2483, !DIExpression(), !3600)
  store i8 %312, ptr %310, align 1, !dbg !3697
  %314 = getelementptr inbounds nuw i8, ptr %241, i64 25, !dbg !3698
    #dbg_value(ptr %314, !2485, !DIExpression(), !3600)
  %315 = load i8, ptr %311, align 1, !dbg !3699
  %316 = getelementptr inbounds nuw i8, ptr %237, i64 25, !dbg !3700
    #dbg_value(ptr %316, !2483, !DIExpression(), !3600)
  store i8 %315, ptr %313, align 8, !dbg !3701
  %317 = getelementptr inbounds nuw i8, ptr %241, i64 26, !dbg !3702
    #dbg_value(ptr %317, !2485, !DIExpression(), !3600)
  %318 = load i8, ptr %314, align 1, !dbg !3703
  %319 = getelementptr inbounds nuw i8, ptr %237, i64 26, !dbg !3704
    #dbg_value(ptr %319, !2483, !DIExpression(), !3600)
  store i8 %318, ptr %316, align 1, !dbg !3705
  %320 = getelementptr inbounds nuw i8, ptr %241, i64 27, !dbg !3706
    #dbg_value(ptr %320, !2485, !DIExpression(), !3600)
  %321 = load i8, ptr %317, align 1, !dbg !3707
  %322 = getelementptr inbounds nuw i8, ptr %237, i64 27, !dbg !3708
    #dbg_value(ptr %322, !2483, !DIExpression(), !3600)
  store i8 %321, ptr %319, align 2, !dbg !3709
  %323 = getelementptr inbounds nuw i8, ptr %241, i64 28, !dbg !3710
    #dbg_value(ptr %323, !2485, !DIExpression(), !3600)
  %324 = load i8, ptr %320, align 1, !dbg !3711
  %325 = getelementptr inbounds nuw i8, ptr %237, i64 28, !dbg !3712
    #dbg_value(ptr %325, !2483, !DIExpression(), !3600)
  store i8 %324, ptr %322, align 1, !dbg !3713
  %326 = getelementptr inbounds nuw i8, ptr %241, i64 29, !dbg !3714
    #dbg_value(ptr %326, !2485, !DIExpression(), !3600)
  %327 = load i8, ptr %323, align 1, !dbg !3715
  %328 = getelementptr inbounds nuw i8, ptr %237, i64 29, !dbg !3716
    #dbg_value(ptr %328, !2483, !DIExpression(), !3600)
  store i8 %327, ptr %325, align 4, !dbg !3717
  %329 = getelementptr inbounds nuw i8, ptr %241, i64 30, !dbg !3718
    #dbg_value(ptr %329, !2485, !DIExpression(), !3600)
  %330 = load i8, ptr %326, align 1, !dbg !3719
  %331 = getelementptr inbounds nuw i8, ptr %237, i64 30, !dbg !3720
    #dbg_value(ptr %331, !2483, !DIExpression(), !3600)
  store i8 %330, ptr %328, align 1, !dbg !3721
  %332 = getelementptr inbounds nuw i8, ptr %241, i64 31, !dbg !3722
    #dbg_value(ptr %332, !2485, !DIExpression(), !3600)
  %333 = load i8, ptr %329, align 1, !dbg !3723
  %334 = getelementptr inbounds nuw i8, ptr %237, i64 31, !dbg !3724
    #dbg_value(ptr %334, !2483, !DIExpression(), !3600)
  store i8 %333, ptr %331, align 2, !dbg !3725
  %335 = getelementptr inbounds nuw i8, ptr %241, i64 32, !dbg !3726
    #dbg_value(ptr %335, !2485, !DIExpression(), !3600)
  %336 = load i8, ptr %332, align 1, !dbg !3727
  %337 = getelementptr inbounds nuw i8, ptr %237, i64 32, !dbg !3728
    #dbg_value(ptr %337, !2483, !DIExpression(), !3600)
  store i8 %336, ptr %334, align 1, !dbg !3729
  %338 = getelementptr inbounds nuw i8, ptr %241, i64 33, !dbg !3730
    #dbg_value(ptr %338, !2485, !DIExpression(), !3600)
  %339 = load i8, ptr %335, align 1, !dbg !3731
  %340 = getelementptr inbounds nuw i8, ptr %237, i64 33, !dbg !3732
    #dbg_value(ptr %340, !2483, !DIExpression(), !3600)
  store i8 %339, ptr %337, align 16, !dbg !3733
  %341 = getelementptr inbounds nuw i8, ptr %241, i64 34, !dbg !3734
    #dbg_value(ptr %341, !2485, !DIExpression(), !3600)
  %342 = load i8, ptr %338, align 1, !dbg !3735
  %343 = getelementptr inbounds nuw i8, ptr %237, i64 34, !dbg !3736
    #dbg_value(ptr %343, !2483, !DIExpression(), !3600)
  store i8 %342, ptr %340, align 1, !dbg !3737
  %344 = getelementptr inbounds nuw i8, ptr %241, i64 35, !dbg !3738
    #dbg_value(ptr %344, !2485, !DIExpression(), !3600)
  %345 = load i8, ptr %341, align 1, !dbg !3739
  %346 = getelementptr inbounds nuw i8, ptr %237, i64 35, !dbg !3740
    #dbg_value(ptr %346, !2483, !DIExpression(), !3600)
  store i8 %345, ptr %343, align 2, !dbg !3741
  %347 = getelementptr inbounds nuw i8, ptr %241, i64 36, !dbg !3742
    #dbg_value(ptr %347, !2485, !DIExpression(), !3600)
  %348 = load i8, ptr %344, align 1, !dbg !3743
  %349 = getelementptr inbounds nuw i8, ptr %237, i64 36, !dbg !3744
    #dbg_value(ptr %349, !2483, !DIExpression(), !3600)
  store i8 %348, ptr %346, align 1, !dbg !3745
  %350 = getelementptr inbounds nuw i8, ptr %241, i64 37, !dbg !3746
    #dbg_value(ptr %350, !2485, !DIExpression(), !3600)
  %351 = load i8, ptr %347, align 1, !dbg !3747
  %352 = getelementptr inbounds nuw i8, ptr %237, i64 37, !dbg !3748
    #dbg_value(ptr %352, !2483, !DIExpression(), !3600)
  store i8 %351, ptr %349, align 4, !dbg !3749
  %353 = getelementptr inbounds nuw i8, ptr %241, i64 38, !dbg !3750
    #dbg_value(ptr %353, !2485, !DIExpression(), !3600)
  %354 = load i8, ptr %350, align 1, !dbg !3751
  %355 = getelementptr inbounds nuw i8, ptr %237, i64 38, !dbg !3752
    #dbg_value(ptr %355, !2483, !DIExpression(), !3600)
  store i8 %354, ptr %352, align 1, !dbg !3753
  %356 = getelementptr inbounds nuw i8, ptr %241, i64 39, !dbg !3754
    #dbg_value(ptr %356, !2485, !DIExpression(), !3600)
  %357 = load i8, ptr %353, align 1, !dbg !3755
  %358 = getelementptr inbounds nuw i8, ptr %237, i64 39, !dbg !3756
    #dbg_value(ptr %358, !2483, !DIExpression(), !3600)
  store i8 %357, ptr %355, align 2, !dbg !3757
  %359 = getelementptr inbounds nuw i8, ptr %241, i64 40, !dbg !3758
    #dbg_value(ptr %359, !2485, !DIExpression(), !3600)
  %360 = load i8, ptr %356, align 1, !dbg !3759
  %361 = getelementptr inbounds nuw i8, ptr %237, i64 40, !dbg !3760
    #dbg_value(ptr %361, !2483, !DIExpression(), !3600)
  store i8 %360, ptr %358, align 1, !dbg !3761
  %362 = getelementptr inbounds nuw i8, ptr %241, i64 41, !dbg !3762
    #dbg_value(ptr %362, !2485, !DIExpression(), !3600)
  %363 = load i8, ptr %359, align 1, !dbg !3763
  %364 = getelementptr inbounds nuw i8, ptr %237, i64 41, !dbg !3764
    #dbg_value(ptr %364, !2483, !DIExpression(), !3600)
  store i8 %363, ptr %361, align 8, !dbg !3765
  %365 = getelementptr inbounds nuw i8, ptr %241, i64 42, !dbg !3766
    #dbg_value(ptr %365, !2485, !DIExpression(), !3600)
  %366 = load i8, ptr %362, align 1, !dbg !3767
  %367 = getelementptr inbounds nuw i8, ptr %237, i64 42, !dbg !3768
    #dbg_value(ptr %367, !2483, !DIExpression(), !3600)
  store i8 %366, ptr %364, align 1, !dbg !3769
  %368 = getelementptr inbounds nuw i8, ptr %241, i64 43, !dbg !3770
    #dbg_value(ptr %368, !2485, !DIExpression(), !3600)
  %369 = load i8, ptr %365, align 1, !dbg !3771
  %370 = getelementptr inbounds nuw i8, ptr %237, i64 43, !dbg !3772
    #dbg_value(ptr %370, !2483, !DIExpression(), !3600)
  store i8 %369, ptr %367, align 2, !dbg !3773
  %371 = getelementptr inbounds nuw i8, ptr %241, i64 44, !dbg !3774
    #dbg_value(ptr %371, !2485, !DIExpression(), !3600)
  %372 = load i8, ptr %368, align 1, !dbg !3775
  %373 = getelementptr inbounds nuw i8, ptr %237, i64 44, !dbg !3776
    #dbg_value(ptr %373, !2483, !DIExpression(), !3600)
  store i8 %372, ptr %370, align 1, !dbg !3777
  %374 = getelementptr inbounds nuw i8, ptr %241, i64 45, !dbg !3778
    #dbg_value(ptr %374, !2485, !DIExpression(), !3600)
  %375 = load i8, ptr %371, align 1, !dbg !3779
  %376 = getelementptr inbounds nuw i8, ptr %237, i64 45, !dbg !3780
    #dbg_value(ptr %376, !2483, !DIExpression(), !3600)
  store i8 %375, ptr %373, align 4, !dbg !3781
  %377 = getelementptr inbounds nuw i8, ptr %241, i64 46, !dbg !3782
    #dbg_value(ptr %377, !2485, !DIExpression(), !3600)
  %378 = load i8, ptr %374, align 1, !dbg !3783
  %379 = getelementptr inbounds nuw i8, ptr %237, i64 46, !dbg !3784
    #dbg_value(ptr %379, !2483, !DIExpression(), !3600)
  store i8 %378, ptr %376, align 1, !dbg !3785
  %380 = getelementptr inbounds nuw i8, ptr %241, i64 47, !dbg !3786
    #dbg_value(ptr %380, !2485, !DIExpression(), !3600)
  %381 = load i8, ptr %377, align 1, !dbg !3787
  %382 = getelementptr inbounds nuw i8, ptr %237, i64 47, !dbg !3788
    #dbg_value(ptr %382, !2483, !DIExpression(), !3600)
  store i8 %381, ptr %379, align 2, !dbg !3789
    #dbg_value(ptr %380, !2485, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3600)
  %383 = load i8, ptr %380, align 1, !dbg !3790
    #dbg_value(ptr %382, !2483, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3600)
  store i8 %383, ptr %382, align 1, !dbg !3791
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3600)
  %384 = add nuw nsw i64 %235, 1, !dbg !3792
    #dbg_value(i64 %384, !3341, !DIExpression(), !3361)
  %385 = icmp eq i64 %384, 3, !dbg !3793
  br i1 %385, label %386, label %234, !dbg !3794, !llvm.loop !3795

386:                                              ; preds = %234
  br i1 %174, label %387, label %390, !dbg !3798

387:                                              ; preds = %386
  %388 = load ptr, ptr %7, align 8, !dbg !3800
  %389 = load ptr, ptr %190, align 8, !dbg !3801
  call void %388(ptr noundef nonnull %11, ptr noundef %389) #8, !dbg !3800
  br label %414, !dbg !3800

390:                                              ; preds = %386
    #dbg_value(ptr %11, !3802, !DIExpression(), !3808)
    #dbg_value(ptr %8, !3805, !DIExpression(), !3808)
    #dbg_value(ptr %8, !3806, !DIExpression(), !3808)
  %391 = load ptr, ptr %8, align 8, !dbg !3810
  %392 = load i32, ptr %179, align 8, !dbg !3811
  %393 = load ptr, ptr %180, align 8, !dbg !3812
  %394 = load ptr, ptr %181, align 8, !dbg !3813
  %395 = load ptr, ptr %182, align 8, !dbg !3814
  %396 = load ptr, ptr %183, align 8, !dbg !3815
    #dbg_assign(i1 poison, !3816, !DIExpression(), !3359, ptr %10, !DIExpression(), !3832)
    #dbg_value(ptr %391, !3824, !DIExpression(), !3834)
    #dbg_value(ptr %11, !3825, !DIExpression(), !3834)
    #dbg_value(i32 %392, !3826, !DIExpression(), !3834)
    #dbg_value(ptr %393, !3827, !DIExpression(), !3834)
    #dbg_value(ptr %394, !3828, !DIExpression(), !3834)
    #dbg_value(ptr %395, !3829, !DIExpression(), !3834)
    #dbg_value(ptr %396, !3830, !DIExpression(), !3834)
    #dbg_value(i32 %392, !3831, !DIExpression(), !3834)
  %397 = getelementptr inbounds nuw i8, ptr %391, i64 4
  %398 = getelementptr inbounds nuw i8, ptr %391, i64 16
  %399 = sext i32 %392 to i64, !dbg !3835
  br label %400, !dbg !3835

400:                                              ; preds = %405, %390
  %401 = phi i64 [ %406, %405 ], [ %399, %390 ], !dbg !3836
    #dbg_value(i64 %401, !3831, !DIExpression(), !3834)
  %402 = load i32, ptr %397, align 4, !dbg !3837
  %403 = sext i32 %402 to i64, !dbg !3838
  %404 = icmp slt i64 %401, %403, !dbg !3838
  br i1 %404, label %405, label %411, !dbg !3839

405:                                              ; preds = %400
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #7, !dbg !3840
  store ptr %391, ptr %10, align 8, !dbg !3841, !DIAssignID !3842
    #dbg_assign(ptr %391, !3816, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !3842, ptr %10, !DIExpression(), !3832)
  store ptr %395, ptr %184, align 8, !dbg !3841, !DIAssignID !3843
    #dbg_assign(ptr %395, !3816, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !3843, ptr %184, !DIExpression(), !3832)
  store ptr %396, ptr %185, align 8, !dbg !3841, !DIAssignID !3844
    #dbg_assign(ptr %396, !3816, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !3844, ptr %185, !DIExpression(), !3832)
  store ptr %393, ptr %186, align 8, !dbg !3841, !DIAssignID !3845
    #dbg_assign(ptr %393, !3816, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !3845, ptr %186, !DIExpression(), !3832)
  %406 = add nsw i64 %401, 1, !dbg !3846
  %407 = trunc nsw i64 %406 to i32, !dbg !3841
  store i32 %407, ptr %187, align 8, !dbg !3841, !DIAssignID !3847
    #dbg_assign(i64 %406, !3816, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3847, ptr %187, !DIExpression(), !3832)
  store i32 0, ptr %188, align 4, !dbg !3848, !DIAssignID !3849
    #dbg_assign(i32 0, !3816, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3849, ptr %188, !DIExpression(), !3832)
  store ptr %394, ptr %189, align 8, !dbg !3841, !DIAssignID !3850
    #dbg_assign(ptr %394, !3816, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !3850, ptr %189, !DIExpression(), !3832)
  %408 = getelementptr inbounds %struct.TdScar, ptr %398, i64 %401, !dbg !3851
  %409 = call fastcc i32 @td_remesh_one(ptr noundef nonnull %408, ptr noundef nonnull %11, ptr noundef %393, ptr noundef %394, ptr noundef %10) #9, !dbg !3853
  %410 = icmp eq i32 %409, 0, !dbg !3854
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #7, !dbg !3855
  br i1 %410, label %400, label %414

411:                                              ; preds = %400
  %412 = icmp eq ptr %394, null, !dbg !3856
  br i1 %412, label %413, label %414, !dbg !3858

413:                                              ; preds = %411
  call void %395(ptr noundef nonnull %11, ptr noundef %396) #8, !dbg !3859
  br label %414, !dbg !3859

414:                                              ; preds = %405, %413, %411, %387, %193
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #7, !dbg !3860
    #dbg_value(i64 %195, !3340, !DIExpression(), !3361)
  %415 = add nuw nsw i64 %195, 1, !dbg !3861
  %416 = add nuw nsw i64 %194, 1, !dbg !3862
  %417 = icmp eq i64 %416, %192, !dbg !3557
  br i1 %417, label %418, label %193, !dbg !3862, !llvm.loop !3863

418:                                              ; preds = %167, %414, %39, %43, %46, %170, %50
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #7, !dbg !3866
  ret void, !dbg !3867
}

declare !dbg !3868 dso_local float @ceilf(float noundef) local_unnamed_addr #2

declare !dbg !3869 dso_local float @floorf(float noundef) local_unnamed_addr #2

; Function Attrs: nounwind uwtable
define internal fastcc float @td_profile(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, ptr noundef nonnull writeonly captures(none) initializes((0, 4)) %3, ptr noundef nonnull writeonly captures(none) initializes((0, 4)) %4) unnamed_addr #0 !dbg !3870 {
  %6 = alloca [15 x i32], align 16, !DIAssignID !3883
    #dbg_assign(i1 poison, !3879, !DIExpression(), !3883, ptr %6, !DIExpression(), !3884)
  %7 = alloca [3 x float], align 4, !DIAssignID !3885
    #dbg_assign(i1 poison, !3880, !DIExpression(), !3885, ptr %7, !DIExpression(), !3884)
    #dbg_value(ptr %0, !3874, !DIExpression(), !3884)
    #dbg_value(float %1, !3875, !DIExpression(), !3884)
    #dbg_value(float %2, !3876, !DIExpression(), !3884)
    #dbg_value(ptr %3, !3877, !DIExpression(), !3884)
    #dbg_value(ptr %4, !3878, !DIExpression(), !3884)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !3886
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !3887
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %7, i8 0, i64 12, i1 false), !dbg !3888, !DIAssignID !3889
    #dbg_assign(i8 0, !3880, !DIExpression(), !3889, ptr %7, !DIExpression(), !3884)
    #dbg_assign(i8 0, !3881, !DIExpression(), !3890, ptr poison, !DIExpression(), !3884)
    #dbg_value(ptr %6, !2476, !DIExpression(), !3891)
    #dbg_value(ptr %0, !2481, !DIExpression(), !3891)
    #dbg_value(ptr %6, !2483, !DIExpression(), !3891)
    #dbg_value(ptr %0, !2485, !DIExpression(), !3891)
    #dbg_value(i32 48, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3891)
    #dbg_value(ptr %0, !2485, !DIExpression(), !3891)
    #dbg_value(ptr %6, !2483, !DIExpression(), !3891)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3891)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !3893
    #dbg_value(ptr %8, !2485, !DIExpression(), !3891)
  %9 = load i8, ptr %0, align 1, !dbg !3894
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 1, !dbg !3895
    #dbg_value(ptr %10, !2483, !DIExpression(), !3891)
  store i8 %9, ptr %6, align 16, !dbg !3896
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !3897
    #dbg_value(ptr %11, !2485, !DIExpression(), !3891)
  %12 = load i8, ptr %8, align 1, !dbg !3898
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 2, !dbg !3899
    #dbg_value(ptr %13, !2483, !DIExpression(), !3891)
  store i8 %12, ptr %10, align 1, !dbg !3900
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3, !dbg !3901
    #dbg_value(ptr %14, !2485, !DIExpression(), !3891)
  %15 = load i8, ptr %11, align 1, !dbg !3902
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 3, !dbg !3903
    #dbg_value(ptr %16, !2483, !DIExpression(), !3891)
  store i8 %15, ptr %13, align 2, !dbg !3904
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3905
    #dbg_value(ptr %17, !2485, !DIExpression(), !3891)
  %18 = load i8, ptr %14, align 1, !dbg !3906
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3907
    #dbg_value(ptr %19, !2483, !DIExpression(), !3891)
  store i8 %18, ptr %16, align 1, !dbg !3908
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 5, !dbg !3909
    #dbg_value(ptr %20, !2485, !DIExpression(), !3891)
  %21 = load i8, ptr %17, align 1, !dbg !3910
  %22 = getelementptr inbounds nuw i8, ptr %6, i64 5, !dbg !3911
    #dbg_value(ptr %22, !2483, !DIExpression(), !3891)
  store i8 %21, ptr %19, align 4, !dbg !3912
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 6, !dbg !3913
    #dbg_value(ptr %23, !2485, !DIExpression(), !3891)
  %24 = load i8, ptr %20, align 1, !dbg !3914
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 6, !dbg !3915
    #dbg_value(ptr %25, !2483, !DIExpression(), !3891)
  store i8 %24, ptr %22, align 1, !dbg !3916
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 7, !dbg !3917
    #dbg_value(ptr %26, !2485, !DIExpression(), !3891)
  %27 = load i8, ptr %23, align 1, !dbg !3918
  %28 = getelementptr inbounds nuw i8, ptr %6, i64 7, !dbg !3919
    #dbg_value(ptr %28, !2483, !DIExpression(), !3891)
  store i8 %27, ptr %25, align 2, !dbg !3920
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3921
    #dbg_value(ptr %29, !2485, !DIExpression(), !3891)
  %30 = load i8, ptr %26, align 1, !dbg !3922
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !3923
    #dbg_value(ptr %31, !2483, !DIExpression(), !3891)
  store i8 %30, ptr %28, align 1, !dbg !3924
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 9, !dbg !3925
    #dbg_value(ptr %32, !2485, !DIExpression(), !3891)
  %33 = load i8, ptr %29, align 1, !dbg !3926
  %34 = getelementptr inbounds nuw i8, ptr %6, i64 9, !dbg !3927
    #dbg_value(ptr %34, !2483, !DIExpression(), !3891)
  store i8 %33, ptr %31, align 8, !dbg !3928
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !3929
    #dbg_value(ptr %35, !2485, !DIExpression(), !3891)
  %36 = load i8, ptr %32, align 1, !dbg !3930
  %37 = getelementptr inbounds nuw i8, ptr %6, i64 10, !dbg !3931
    #dbg_value(ptr %37, !2483, !DIExpression(), !3891)
  store i8 %36, ptr %34, align 1, !dbg !3932
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 11, !dbg !3933
    #dbg_value(ptr %38, !2485, !DIExpression(), !3891)
  %39 = load i8, ptr %35, align 1, !dbg !3934
  %40 = getelementptr inbounds nuw i8, ptr %6, i64 11, !dbg !3935
    #dbg_value(ptr %40, !2483, !DIExpression(), !3891)
  store i8 %39, ptr %37, align 2, !dbg !3936
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3937
    #dbg_value(ptr %41, !2485, !DIExpression(), !3891)
  %42 = load i8, ptr %38, align 1, !dbg !3938
  %43 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !3939
    #dbg_value(ptr %43, !2483, !DIExpression(), !3891)
  store i8 %42, ptr %40, align 1, !dbg !3940
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 13, !dbg !3941
    #dbg_value(ptr %44, !2485, !DIExpression(), !3891)
  %45 = load i8, ptr %41, align 1, !dbg !3942
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 13, !dbg !3943
    #dbg_value(ptr %46, !2483, !DIExpression(), !3891)
  store i8 %45, ptr %43, align 4, !dbg !3944
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 14, !dbg !3945
    #dbg_value(ptr %47, !2485, !DIExpression(), !3891)
  %48 = load i8, ptr %44, align 1, !dbg !3946
  %49 = getelementptr inbounds nuw i8, ptr %6, i64 14, !dbg !3947
    #dbg_value(ptr %49, !2483, !DIExpression(), !3891)
  store i8 %48, ptr %46, align 1, !dbg !3948
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 15, !dbg !3949
    #dbg_value(ptr %50, !2485, !DIExpression(), !3891)
  %51 = load i8, ptr %47, align 1, !dbg !3950
  %52 = getelementptr inbounds nuw i8, ptr %6, i64 15, !dbg !3951
    #dbg_value(ptr %52, !2483, !DIExpression(), !3891)
  store i8 %51, ptr %49, align 2, !dbg !3952
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3953
    #dbg_value(ptr %53, !2485, !DIExpression(), !3891)
  %54 = load i8, ptr %50, align 1, !dbg !3954
  %55 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !3955
    #dbg_value(ptr %55, !2483, !DIExpression(), !3891)
  store i8 %54, ptr %52, align 1, !dbg !3956
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 17, !dbg !3957
    #dbg_value(ptr %56, !2485, !DIExpression(), !3891)
  %57 = load i8, ptr %53, align 1, !dbg !3958
  %58 = getelementptr inbounds nuw i8, ptr %6, i64 17, !dbg !3959
    #dbg_value(ptr %58, !2483, !DIExpression(), !3891)
  store i8 %57, ptr %55, align 16, !dbg !3960
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !3961
    #dbg_value(ptr %59, !2485, !DIExpression(), !3891)
  %60 = load i8, ptr %56, align 1, !dbg !3962
  %61 = getelementptr inbounds nuw i8, ptr %6, i64 18, !dbg !3963
    #dbg_value(ptr %61, !2483, !DIExpression(), !3891)
  store i8 %60, ptr %58, align 1, !dbg !3964
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 19, !dbg !3965
    #dbg_value(ptr %62, !2485, !DIExpression(), !3891)
  %63 = load i8, ptr %59, align 1, !dbg !3966
  %64 = getelementptr inbounds nuw i8, ptr %6, i64 19, !dbg !3967
    #dbg_value(ptr %64, !2483, !DIExpression(), !3891)
  store i8 %63, ptr %61, align 2, !dbg !3968
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3969
    #dbg_value(ptr %65, !2485, !DIExpression(), !3891)
  %66 = load i8, ptr %62, align 1, !dbg !3970
  %67 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !3971
    #dbg_value(ptr %67, !2483, !DIExpression(), !3891)
  store i8 %66, ptr %64, align 1, !dbg !3972
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 21, !dbg !3973
    #dbg_value(ptr %68, !2485, !DIExpression(), !3891)
  %69 = load i8, ptr %65, align 1, !dbg !3974
  %70 = getelementptr inbounds nuw i8, ptr %6, i64 21, !dbg !3975
    #dbg_value(ptr %70, !2483, !DIExpression(), !3891)
  store i8 %69, ptr %67, align 4, !dbg !3976
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !3977
    #dbg_value(ptr %71, !2485, !DIExpression(), !3891)
  %72 = load i8, ptr %68, align 1, !dbg !3978
  %73 = getelementptr inbounds nuw i8, ptr %6, i64 22, !dbg !3979
    #dbg_value(ptr %73, !2483, !DIExpression(), !3891)
  store i8 %72, ptr %70, align 1, !dbg !3980
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 23, !dbg !3981
    #dbg_value(ptr %74, !2485, !DIExpression(), !3891)
  %75 = load i8, ptr %71, align 1, !dbg !3982
  %76 = getelementptr inbounds nuw i8, ptr %6, i64 23, !dbg !3983
    #dbg_value(ptr %76, !2483, !DIExpression(), !3891)
  store i8 %75, ptr %73, align 2, !dbg !3984
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3985
    #dbg_value(ptr %77, !2485, !DIExpression(), !3891)
  %78 = load i8, ptr %74, align 1, !dbg !3986
  %79 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !3987
    #dbg_value(ptr %79, !2483, !DIExpression(), !3891)
  store i8 %78, ptr %76, align 1, !dbg !3988
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 25, !dbg !3989
    #dbg_value(ptr %80, !2485, !DIExpression(), !3891)
  %81 = load i8, ptr %77, align 1, !dbg !3990
  %82 = getelementptr inbounds nuw i8, ptr %6, i64 25, !dbg !3991
    #dbg_value(ptr %82, !2483, !DIExpression(), !3891)
  store i8 %81, ptr %79, align 8, !dbg !3992
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 26, !dbg !3993
    #dbg_value(ptr %83, !2485, !DIExpression(), !3891)
  %84 = load i8, ptr %80, align 1, !dbg !3994
  %85 = getelementptr inbounds nuw i8, ptr %6, i64 26, !dbg !3995
    #dbg_value(ptr %85, !2483, !DIExpression(), !3891)
  store i8 %84, ptr %82, align 1, !dbg !3996
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 27, !dbg !3997
    #dbg_value(ptr %86, !2485, !DIExpression(), !3891)
  %87 = load i8, ptr %83, align 1, !dbg !3998
  %88 = getelementptr inbounds nuw i8, ptr %6, i64 27, !dbg !3999
    #dbg_value(ptr %88, !2483, !DIExpression(), !3891)
  store i8 %87, ptr %85, align 2, !dbg !4000
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !4001
    #dbg_value(ptr %89, !2485, !DIExpression(), !3891)
  %90 = load i8, ptr %86, align 1, !dbg !4002
  %91 = getelementptr inbounds nuw i8, ptr %6, i64 28, !dbg !4003
    #dbg_value(ptr %91, !2483, !DIExpression(), !3891)
  store i8 %90, ptr %88, align 1, !dbg !4004
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 29, !dbg !4005
    #dbg_value(ptr %92, !2485, !DIExpression(), !3891)
  %93 = load i8, ptr %89, align 1, !dbg !4006
  %94 = getelementptr inbounds nuw i8, ptr %6, i64 29, !dbg !4007
    #dbg_value(ptr %94, !2483, !DIExpression(), !3891)
  store i8 %93, ptr %91, align 4, !dbg !4008
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 30, !dbg !4009
    #dbg_value(ptr %95, !2485, !DIExpression(), !3891)
  %96 = load i8, ptr %92, align 1, !dbg !4010
  %97 = getelementptr inbounds nuw i8, ptr %6, i64 30, !dbg !4011
    #dbg_value(ptr %97, !2483, !DIExpression(), !3891)
  store i8 %96, ptr %94, align 1, !dbg !4012
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 31, !dbg !4013
    #dbg_value(ptr %98, !2485, !DIExpression(), !3891)
  %99 = load i8, ptr %95, align 1, !dbg !4014
  %100 = getelementptr inbounds nuw i8, ptr %6, i64 31, !dbg !4015
    #dbg_value(ptr %100, !2483, !DIExpression(), !3891)
  store i8 %99, ptr %97, align 2, !dbg !4016
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4017
    #dbg_value(ptr %101, !2485, !DIExpression(), !3891)
  %102 = load i8, ptr %98, align 1, !dbg !4018
  %103 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !4019
    #dbg_value(ptr %103, !2483, !DIExpression(), !3891)
  store i8 %102, ptr %100, align 1, !dbg !4020
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 33, !dbg !4021
    #dbg_value(ptr %104, !2485, !DIExpression(), !3891)
  %105 = load i8, ptr %101, align 1, !dbg !4022
  %106 = getelementptr inbounds nuw i8, ptr %6, i64 33, !dbg !4023
    #dbg_value(ptr %106, !2483, !DIExpression(), !3891)
  store i8 %105, ptr %103, align 16, !dbg !4024
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 34, !dbg !4025
    #dbg_value(ptr %107, !2485, !DIExpression(), !3891)
  %108 = load i8, ptr %104, align 1, !dbg !4026
  %109 = getelementptr inbounds nuw i8, ptr %6, i64 34, !dbg !4027
    #dbg_value(ptr %109, !2483, !DIExpression(), !3891)
  store i8 %108, ptr %106, align 1, !dbg !4028
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 35, !dbg !4029
    #dbg_value(ptr %110, !2485, !DIExpression(), !3891)
  %111 = load i8, ptr %107, align 1, !dbg !4030
  %112 = getelementptr inbounds nuw i8, ptr %6, i64 35, !dbg !4031
    #dbg_value(ptr %112, !2483, !DIExpression(), !3891)
  store i8 %111, ptr %109, align 2, !dbg !4032
  %113 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4033
    #dbg_value(ptr %113, !2485, !DIExpression(), !3891)
  %114 = load i8, ptr %110, align 1, !dbg !4034
  %115 = getelementptr inbounds nuw i8, ptr %6, i64 36, !dbg !4035
    #dbg_value(ptr %115, !2483, !DIExpression(), !3891)
  store i8 %114, ptr %112, align 1, !dbg !4036
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 37, !dbg !4037
    #dbg_value(ptr %116, !2485, !DIExpression(), !3891)
  %117 = load i8, ptr %113, align 1, !dbg !4038
  %118 = getelementptr inbounds nuw i8, ptr %6, i64 37, !dbg !4039
    #dbg_value(ptr %118, !2483, !DIExpression(), !3891)
  store i8 %117, ptr %115, align 4, !dbg !4040
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 38, !dbg !4041
    #dbg_value(ptr %119, !2485, !DIExpression(), !3891)
  %120 = load i8, ptr %116, align 1, !dbg !4042
  %121 = getelementptr inbounds nuw i8, ptr %6, i64 38, !dbg !4043
    #dbg_value(ptr %121, !2483, !DIExpression(), !3891)
  store i8 %120, ptr %118, align 1, !dbg !4044
  %122 = getelementptr inbounds nuw i8, ptr %0, i64 39, !dbg !4045
    #dbg_value(ptr %122, !2485, !DIExpression(), !3891)
  %123 = load i8, ptr %119, align 1, !dbg !4046
  %124 = getelementptr inbounds nuw i8, ptr %6, i64 39, !dbg !4047
    #dbg_value(ptr %124, !2483, !DIExpression(), !3891)
  store i8 %123, ptr %121, align 2, !dbg !4048
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4049
    #dbg_value(ptr %125, !2485, !DIExpression(), !3891)
  %126 = load i8, ptr %122, align 1, !dbg !4050
  %127 = getelementptr inbounds nuw i8, ptr %6, i64 40, !dbg !4051
    #dbg_value(ptr %127, !2483, !DIExpression(), !3891)
  store i8 %126, ptr %124, align 1, !dbg !4052
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 41, !dbg !4053
    #dbg_value(ptr %128, !2485, !DIExpression(), !3891)
  %129 = load i8, ptr %125, align 1, !dbg !4054
  %130 = getelementptr inbounds nuw i8, ptr %6, i64 41, !dbg !4055
    #dbg_value(ptr %130, !2483, !DIExpression(), !3891)
  store i8 %129, ptr %127, align 8, !dbg !4056
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 42, !dbg !4057
    #dbg_value(ptr %131, !2485, !DIExpression(), !3891)
  %132 = load i8, ptr %128, align 1, !dbg !4058
  %133 = getelementptr inbounds nuw i8, ptr %6, i64 42, !dbg !4059
    #dbg_value(ptr %133, !2483, !DIExpression(), !3891)
  store i8 %132, ptr %130, align 1, !dbg !4060
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 43, !dbg !4061
    #dbg_value(ptr %134, !2485, !DIExpression(), !3891)
  %135 = load i8, ptr %131, align 1, !dbg !4062
  %136 = getelementptr inbounds nuw i8, ptr %6, i64 43, !dbg !4063
    #dbg_value(ptr %136, !2483, !DIExpression(), !3891)
  store i8 %135, ptr %133, align 2, !dbg !4064
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !4065
    #dbg_value(ptr %137, !2485, !DIExpression(), !3891)
  %138 = load i8, ptr %134, align 1, !dbg !4066
  %139 = getelementptr inbounds nuw i8, ptr %6, i64 44, !dbg !4067
    #dbg_value(ptr %139, !2483, !DIExpression(), !3891)
  store i8 %138, ptr %136, align 1, !dbg !4068
  %140 = getelementptr inbounds nuw i8, ptr %0, i64 45, !dbg !4069
    #dbg_value(ptr %140, !2485, !DIExpression(), !3891)
  %141 = load i8, ptr %137, align 1, !dbg !4070
  %142 = getelementptr inbounds nuw i8, ptr %6, i64 45, !dbg !4071
    #dbg_value(ptr %142, !2483, !DIExpression(), !3891)
  store i8 %141, ptr %139, align 4, !dbg !4072
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 46, !dbg !4073
    #dbg_value(ptr %143, !2485, !DIExpression(), !3891)
  %144 = load i8, ptr %140, align 1, !dbg !4074
  %145 = getelementptr inbounds nuw i8, ptr %6, i64 46, !dbg !4075
    #dbg_value(ptr %145, !2483, !DIExpression(), !3891)
  store i8 %144, ptr %142, align 1, !dbg !4076
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 47, !dbg !4077
    #dbg_value(ptr %146, !2485, !DIExpression(), !3891)
  %147 = load i8, ptr %143, align 1, !dbg !4078
  %148 = getelementptr inbounds nuw i8, ptr %6, i64 47, !dbg !4079
    #dbg_value(ptr %148, !2483, !DIExpression(), !3891)
  store i8 %147, ptr %145, align 2, !dbg !4080
    #dbg_value(ptr %146, !2485, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3891)
  %149 = load i8, ptr %146, align 1, !dbg !4081
    #dbg_value(ptr %148, !2483, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3891)
  store i8 %149, ptr %148, align 1, !dbg !4082
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3891)
  %150 = getelementptr inbounds nuw i8, ptr %6, i64 48, !dbg !4083
    #dbg_value(ptr %150, !2476, !DIExpression(), !4084)
    #dbg_value(ptr poison, !2481, !DIExpression(), !4084)
    #dbg_value(ptr %150, !2483, !DIExpression(), !4084)
    #dbg_value(ptr poison, !2485, !DIExpression(), !4084)
    #dbg_value(i32 4, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4084)
    #dbg_value(ptr %150, !2483, !DIExpression(), !4084)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4084)
    #dbg_value(ptr undef, !2485, !DIExpression(), !4084)
  %151 = bitcast float %1 to i32, !dbg !4086
  %152 = trunc i32 %151 to i8, !dbg !4086
  %153 = getelementptr inbounds nuw i8, ptr %6, i64 49, !dbg !4087
    #dbg_value(ptr %153, !2483, !DIExpression(), !4084)
  store i8 %152, ptr %150, align 16, !dbg !4088
  %154 = lshr i32 %151, 8, !dbg !4089
  %155 = trunc i32 %154 to i8, !dbg !4089
  %156 = getelementptr inbounds nuw i8, ptr %6, i64 50, !dbg !4090
    #dbg_value(ptr %156, !2483, !DIExpression(), !4084)
  store i8 %155, ptr %153, align 1, !dbg !4091
  %157 = lshr i32 %151, 16, !dbg !4092
  %158 = trunc i32 %157 to i8, !dbg !4092
  %159 = getelementptr inbounds nuw i8, ptr %6, i64 51, !dbg !4093
    #dbg_value(ptr %159, !2483, !DIExpression(), !4084)
  store i8 %158, ptr %156, align 2, !dbg !4094
    #dbg_value(ptr undef, !2485, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4084)
  %160 = lshr i32 %151, 24, !dbg !4095
  %161 = trunc nuw i32 %160 to i8, !dbg !4095
    #dbg_value(ptr %159, !2483, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4084)
  store i8 %161, ptr %159, align 1, !dbg !4096
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4084)
  %162 = getelementptr inbounds nuw i8, ptr %6, i64 52, !dbg !4097
    #dbg_value(ptr %162, !2476, !DIExpression(), !4098)
    #dbg_value(ptr poison, !2481, !DIExpression(), !4098)
    #dbg_value(ptr %162, !2483, !DIExpression(), !4098)
    #dbg_value(ptr poison, !2485, !DIExpression(), !4098)
    #dbg_value(i32 4, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4098)
    #dbg_value(ptr %162, !2483, !DIExpression(), !4098)
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4098)
    #dbg_value(ptr undef, !2485, !DIExpression(), !4098)
  %163 = bitcast float %2 to i32, !dbg !4100
  %164 = trunc i32 %163 to i8, !dbg !4100
  %165 = getelementptr inbounds nuw i8, ptr %6, i64 53, !dbg !4101
    #dbg_value(ptr %165, !2483, !DIExpression(), !4098)
  store i8 %164, ptr %162, align 4, !dbg !4102
  %166 = lshr i32 %163, 8, !dbg !4103
  %167 = trunc i32 %166 to i8, !dbg !4103
  %168 = getelementptr inbounds nuw i8, ptr %6, i64 54, !dbg !4104
    #dbg_value(ptr %168, !2483, !DIExpression(), !4098)
  store i8 %167, ptr %165, align 1, !dbg !4105
  %169 = lshr i32 %163, 16, !dbg !4106
  %170 = trunc i32 %169 to i8, !dbg !4106
  %171 = getelementptr inbounds nuw i8, ptr %6, i64 55, !dbg !4107
    #dbg_value(ptr %171, !2483, !DIExpression(), !4098)
  store i8 %170, ptr %168, align 2, !dbg !4108
    #dbg_value(ptr undef, !2485, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4098)
  %172 = lshr i32 %163, 24, !dbg !4109
  %173 = trunc nuw i32 %172 to i8, !dbg !4109
    #dbg_value(ptr %171, !2483, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4098)
  store i8 %173, ptr %171, align 1, !dbg !4110
    #dbg_value(i32 poison, !2482, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !4098)
  %174 = getelementptr inbounds nuw i8, ptr %6, i64 56, !dbg !4111
  store i32 3, ptr %174, align 8, !dbg !4112, !DIAssignID !4113
    #dbg_assign(i32 3, !3879, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !4113, ptr %174, !DIExpression(), !3884)
  %175 = call i32 @Port_TerrainProfileGet(i32 noundef 0, ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !4114
    #dbg_value(i32 %175, !3882, !DIExpression(), !3884)
  %176 = icmp eq i32 %175, 0, !dbg !4115
  br i1 %176, label %177, label %309, !dbg !4117

177:                                              ; preds = %5
  %178 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !4118
  %179 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !4120
    #dbg_value(ptr %0, !4121, !DIExpression(), !4139)
    #dbg_value(float %1, !4124, !DIExpression(), !4139)
    #dbg_value(float %2, !4125, !DIExpression(), !4139)
    #dbg_value(ptr %178, !4126, !DIExpression(), !4139)
    #dbg_value(ptr %179, !4127, !DIExpression(), !4139)
    #dbg_value(ptr %0, !4141, !DIExpression(), !4152)
    #dbg_value(float %1, !4146, !DIExpression(), !4152)
    #dbg_value(float %2, !4147, !DIExpression(), !4152)
  %180 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4154
  %181 = load float, ptr %180, align 4, !dbg !4154
  %182 = load float, ptr %0, align 4, !dbg !4155
  %183 = fsub float %181, %182, !dbg !4156
    #dbg_value(float %183, !4148, !DIExpression(), !4152)
  %184 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4157
  %185 = load float, ptr %184, align 4, !dbg !4157
  %186 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4158
  %187 = load float, ptr %186, align 4, !dbg !4158
  %188 = fsub float %185, %187, !dbg !4159
    #dbg_value(float %188, !4149, !DIExpression(), !4152)
  %189 = fmul float %183, %183, !dbg !4160
  %190 = fmul float %188, %188, !dbg !4161
  %191 = fadd float %189, %190, !dbg !4162
    #dbg_value(float %191, !4150, !DIExpression(), !4152)
  %192 = fcmp ogt float %191, 0x3F50624DC0000000, !dbg !4163
  br i1 %192, label %193, label %204, !dbg !4164

193:                                              ; preds = %177
  %194 = fsub float %1, %182, !dbg !4165
  %195 = fmul float %194, %183, !dbg !4166
  %196 = fsub float %2, %187, !dbg !4167
  %197 = fmul float %196, %188, !dbg !4168
  %198 = fadd float %195, %197, !dbg !4169
  %199 = fdiv float %198, %191, !dbg !4170
    #dbg_value(float %199, !2384, !DIExpression(), !4171)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !4171)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !4171)
  %200 = fcmp olt float %199, 0.000000e+00, !dbg !4173
  %201 = fcmp ogt float %199, 1.000000e+00, !dbg !4174
  %202 = select i1 %201, float 1.000000e+00, float %199, !dbg !4174
  %203 = select i1 %200, float 0.000000e+00, float %202, !dbg !4174
  br label %204, !dbg !4175

204:                                              ; preds = %193, %177
  %205 = phi float [ %203, %193 ], [ 0.000000e+00, %177 ], !dbg !4176
    #dbg_value(float %205, !4151, !DIExpression(), !4152)
  %206 = fmul float %183, %205, !dbg !4177
  %207 = fadd float %182, %206, !dbg !4178
  %208 = fsub float %1, %207, !dbg !4179
    #dbg_value(float %208, !4146, !DIExpression(), !4152)
  %209 = fmul float %188, %205, !dbg !4180
  %210 = fadd float %187, %209, !dbg !4181
  %211 = fsub float %2, %210, !dbg !4182
    #dbg_value(float %211, !4147, !DIExpression(), !4152)
  %212 = fmul float %208, %208, !dbg !4183
  %213 = fmul float %211, %211, !dbg !4184
  %214 = fadd float %212, %213, !dbg !4185
  %215 = call float @sqrtf(float noundef %214) #8, !dbg !4186
  %216 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4187
  %217 = load float, ptr %216, align 4, !dbg !4187
  %218 = fdiv float %215, %217, !dbg !4188
    #dbg_value(float %218, !4128, !DIExpression(), !4139)
    #dbg_value(float poison, !4129, !DIExpression(), !4139)
  %219 = load float, ptr %0, align 4, !dbg !4189
  %220 = load float, ptr %186, align 4, !dbg !4190
    #dbg_value(float poison, !4130, !DIExpression(), !4139)
    #dbg_value(float 0.000000e+00, !4134, !DIExpression(), !4139)
  store float 1.000000e+00, ptr %178, align 4, !dbg !4191, !DIAssignID !4193
    #dbg_assign(float 1.000000e+00, !3880, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4193, ptr %178, !DIExpression(), !3884)
  store float 0.000000e+00, ptr %179, align 4, !dbg !4194, !DIAssignID !4196
    #dbg_assign(float 0.000000e+00, !3880, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4196, ptr %179, !DIExpression(), !3884)
  %221 = fcmp ult float %218, 1.000000e+00, !dbg !4197
  br i1 %221, label %222, label %307, !dbg !4199

222:                                              ; preds = %204
  %223 = fmul float %219, 0x3FD7AE1460000000, !dbg !4200
  %224 = fmul float %220, 0x3FE3851EA0000000, !dbg !4201
  %225 = fadd float %223, %224, !dbg !4202
    #dbg_value(float %225, !4130, !DIExpression(), !4139)
  %226 = fdiv float 0x4015333320000000, %217, !dbg !4203
    #dbg_value(float %226, !4129, !DIExpression(), !4139)
  %227 = fmul float %1, %226, !dbg !4204
  %228 = fadd float %227, %225, !dbg !4205
  %229 = call float @sinf(float noundef %228) #8, !dbg !4206
  %230 = fmul float %229, 5.000000e-01, !dbg !4207
  %231 = fmul float %2, %226, !dbg !4208
  %232 = fmul float %231, 0x3FF4F5C280000000, !dbg !4209
  %233 = fmul float %225, 0x3FFB333320000000, !dbg !4210
  %234 = fadd float %232, %233, !dbg !4211
  %235 = call float @sinf(float noundef %234) #8, !dbg !4212
  %236 = fmul float %235, 5.000000e-01, !dbg !4213
  %237 = fadd float %230, %236, !dbg !4214
    #dbg_value(float %237, !4131, !DIExpression(), !4139)
  %238 = fmul float %237, 0x3FB9999980000000, !dbg !4215
  %239 = fadd float %238, 0x3FF1EB8500000000, !dbg !4216
  %240 = fmul float %218, %239, !dbg !4217
    #dbg_value(float %240, !4128, !DIExpression(), !4139)
  %241 = fcmp ult float %240, 1.000000e+00, !dbg !4218
  br i1 %241, label %242, label %307, !dbg !4220

242:                                              ; preds = %222
  %243 = fsub float 1.000000e+00, %240, !dbg !4221
  %244 = fdiv float %243, 0x3FB9999980000000, !dbg !4223
    #dbg_value(float %244, !2384, !DIExpression(), !4224)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !4224)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !4224)
  %245 = fcmp olt float %244, 0.000000e+00, !dbg !4226
  %246 = fcmp ogt float %244, 1.000000e+00, !dbg !4227
  %247 = select i1 %246, float 1.000000e+00, float %244, !dbg !4227
  %248 = select i1 %245, float 0.000000e+00, float %247, !dbg !4227
  store float %248, ptr %179, align 4, !dbg !4228, !DIAssignID !4229
    #dbg_assign(float %248, !3880, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4229, ptr %179, !DIExpression(), !3884)
  %249 = fcmp ogt float %240, 0x3FE3333320000000, !dbg !4230
  br i1 %249, label %250, label %256, !dbg !4232

250:                                              ; preds = %242
  %251 = fadd float %240, 0xBFE3333320000000, !dbg !4233
  %252 = fmul float %251, 0x400921FB40000000, !dbg !4234
  %253 = fdiv float %252, 0x3FD9999980000000, !dbg !4235
  %254 = call float @sinf(float noundef %253) #8, !dbg !4236
  %255 = fmul float %254, 0x3FC9999980000000, !dbg !4237
    #dbg_value(float %255, !4134, !DIExpression(), !4139)
  br label %256, !dbg !4238

256:                                              ; preds = %250, %242
  %257 = phi float [ %255, %250 ], [ 0.000000e+00, %242 ], !dbg !4139
    #dbg_value(float %257, !4134, !DIExpression(), !4139)
  %258 = fcmp ult float %240, 0x3FE9999980000000, !dbg !4239
  br i1 %258, label %275, label %259, !dbg !4241

259:                                              ; preds = %256
  %260 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !4242
  %261 = load i32, ptr %260, align 4, !dbg !4242
  %262 = icmp eq i32 %261, 6, !dbg !4244
  %263 = icmp eq i32 %261, 12, !dbg !4245
  %264 = or i1 %262, %263, !dbg !4245
    #dbg_value(float poison, !4133, !DIExpression(), !4139)
  %265 = select i1 %264, float 0xBFB47AE140000000, float 0xBFC1EB8500000000, !dbg !4246
  %266 = fadd float %240, 0xBFE9999980000000, !dbg !4247
  %267 = fmul float %266, 0x400921FB40000000, !dbg !4248
  %268 = fdiv float %267, 0x3FC9999980000000, !dbg !4249
  %269 = call float @sinf(float noundef %268) #8, !dbg !4250
  %270 = fmul float %269, %265, !dbg !4251
    #dbg_value(float %270, !4132, !DIExpression(), !4139)
  %271 = fsub float 1.000000e+00, %257, !dbg !4252
  store float %271, ptr %178, align 4, !dbg !4254, !DIAssignID !4255
    #dbg_assign(float %271, !3880, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4255, ptr %178, !DIExpression(), !3884)
  %272 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4256
  %273 = load float, ptr %272, align 4, !dbg !4256
  %274 = fmul float %273, %270, !dbg !4257
  br label %307, !dbg !4258

275:                                              ; preds = %256
  %276 = fdiv float %240, 0x3FE9999980000000, !dbg !4259
    #dbg_value(float %276, !4128, !DIExpression(), !4139)
  %277 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4260
  %278 = load i32, ptr %277, align 4, !dbg !4260
  %279 = icmp eq i32 %278, 0, !dbg !4261
  br i1 %279, label %292, label %280, !dbg !4262

280:                                              ; preds = %275
  %281 = fadd float %276, 0xBFD3333320000000, !dbg !4263
  %282 = fdiv float %281, 0x3FE6666660000000, !dbg !4264
    #dbg_value(float %282, !2384, !DIExpression(), !4265)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !4265)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !4265)
  %283 = fcmp olt float %282, 0.000000e+00, !dbg !4267
  %284 = fcmp ogt float %282, 1.000000e+00, !dbg !4268
  %285 = select i1 %284, float 1.000000e+00, float %282, !dbg !4268
  %286 = select i1 %283, float 0.000000e+00, float %285, !dbg !4268
    #dbg_value(float %286, !4136, !DIExpression(), !4269)
  %287 = fmul float %286, %286, !dbg !4270
  %288 = fmul float %286, 2.000000e+00, !dbg !4271
  %289 = fsub float 3.000000e+00, %288, !dbg !4272
  %290 = fmul float %287, %289, !dbg !4273
  %291 = fsub float 1.000000e+00, %290, !dbg !4274
    #dbg_value(float %291, !4135, !DIExpression(), !4139)
  br label %299, !dbg !4275

292:                                              ; preds = %275
  %293 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !4276
  %294 = load i32, ptr %293, align 4, !dbg !4276
  %295 = fmul float %276, %276, !dbg !4278
  %296 = fsub float 1.000000e+00, %295, !dbg !4278
  switch i32 %294, label %299 [
    i32 6, label %297
    i32 12, label %297
  ], !dbg !4279

297:                                              ; preds = %292, %292
  %298 = call float @powf(float noundef %296, float noundef 0x3FE3333320000000) #8, !dbg !4280
    #dbg_value(float %298, !4135, !DIExpression(), !4139)
  br label %299, !dbg !4281

299:                                              ; preds = %297, %292, %280
  %300 = phi float [ %291, %280 ], [ %298, %297 ], [ %296, %292 ], !dbg !4282
    #dbg_value(float %300, !4135, !DIExpression(), !4139)
  %301 = fsub float 1.000000e+00, %257, !dbg !4283
  %302 = fmul float %300, 0x3FE1999980000000, !dbg !4285
  %303 = fsub float %301, %302, !dbg !4286
  store float %303, ptr %178, align 4, !dbg !4287, !DIAssignID !4288
    #dbg_assign(float %303, !3880, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4288, ptr %178, !DIExpression(), !3884)
  %304 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4289
  %305 = load float, ptr %304, align 4, !dbg !4289
  %306 = fmul float %300, %305, !dbg !4290
  br label %307, !dbg !4291

307:                                              ; preds = %204, %222, %259, %299
  %308 = phi float [ %306, %299 ], [ 0.000000e+00, %204 ], [ %274, %259 ], [ 0.000000e+00, %222 ], !dbg !4139
  store float %308, ptr %7, align 4, !dbg !4292, !DIAssignID !4293
    #dbg_assign(float %308, !3880, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4293, ptr %7, !DIExpression(), !3884)
  call void @Port_TerrainProfilePut(i32 noundef 0, ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !4294
  br label %309, !dbg !4295

309:                                              ; preds = %5, %307
  %310 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !4296
  %311 = load float, ptr %310, align 4, !dbg !4298
  store float %311, ptr %3, align 4, !dbg !4299
  %312 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !4300
  %313 = load float, ptr %312, align 4, !dbg !4302
  store float %313, ptr %4, align 4, !dbg !4303
  %314 = load float, ptr %7, align 4, !dbg !4304
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !4305
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !4305
  ret float %314, !dbg !4306
}

; Function Attrs: nounwind uwtable
define internal fastcc void @td_half(ptr noundef nonnull captures(none) %0, i32 noundef range(i32 3, -2147483648) %1, ptr noundef %2, ptr noundef nonnull readonly captures(none) %3, ptr noundef nonnull readonly captures(none) %4, ptr noundef %5, ptr noundef %6, ptr noundef nonnull readonly captures(none) %7) unnamed_addr #0 !dbg !4307 {
  %9 = alloca [20 x float], align 16, !DIAssignID !4331
    #dbg_assign(i1 poison, !4320, !DIExpression(), !4331, ptr %9, !DIExpression(), !4332)
  %10 = alloca [20 x float], align 16, !DIAssignID !4333
    #dbg_assign(i1 poison, !4323, !DIExpression(), !4333, ptr %10, !DIExpression(), !4332)
  %11 = alloca [20 x float], align 16, !DIAssignID !4334
    #dbg_assign(i1 poison, !4324, !DIExpression(), !4334, ptr %11, !DIExpression(), !4332)
    #dbg_value(ptr %0, !4311, !DIExpression(), !4332)
    #dbg_value(i32 %1, !4312, !DIExpression(), !4332)
    #dbg_value(ptr %2, !4313, !DIExpression(), !4332)
    #dbg_value(ptr %3, !4314, !DIExpression(), !4332)
    #dbg_value(ptr %4, !4315, !DIExpression(), !4332)
    #dbg_value(ptr %5, !4316, !DIExpression(), !4332)
    #dbg_value(ptr %6, !4317, !DIExpression(), !4332)
    #dbg_value(ptr poison, !4318, !DIExpression(), !4332)
    #dbg_value(ptr %7, !4319, !DIExpression(), !4332)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #7, !dbg !4335
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #7, !dbg !4335
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #7, !dbg !4335
    #dbg_value(i32 0, !4325, !DIExpression(), !4332)
  %12 = load float, ptr %3, align 4
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %14 = load float, ptr %13, align 4
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %16 = load float, ptr %15, align 4
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %18 = load float, ptr %17, align 4
  %19 = load float, ptr %4, align 4
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %21 = load float, ptr %20, align 4
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %23 = load float, ptr %22, align 4
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %25 = load float, ptr %24, align 4
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %27 = load float, ptr %26, align 4
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %29 = load float, ptr %28, align 4
  %30 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %31 = load float, ptr %30, align 4
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %33 = load float, ptr %32, align 4
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %35 = load float, ptr %34, align 4
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 20
  %37 = load float, ptr %36, align 4
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %39 = load float, ptr %38, align 4
  %40 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %41 = load float, ptr %40, align 4
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %43 = load float, ptr %42, align 4
  %44 = getelementptr inbounds nuw i8, ptr %4, i64 36
  %45 = load float, ptr %44, align 4
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %47 = load float, ptr %46, align 4
    #dbg_value(i32 0, !4325, !DIExpression(), !4332)
  %48 = zext nneg i32 %1 to i64, !dbg !4336
  br label %49, !dbg !4337

49:                                               ; preds = %8, %49
  %50 = phi i64 [ 0, %8 ], [ %90, %49 ]
    #dbg_value(i64 %50, !4325, !DIExpression(), !4332)
  %51 = getelementptr inbounds nuw [12 x float], ptr %0, i64 %50, !dbg !4338
  %52 = load float, ptr %51, align 4, !dbg !4338
  %53 = fmul float %52, %12, !dbg !4339
  %54 = getelementptr inbounds nuw i8, ptr %51, i64 8, !dbg !4340
  %55 = load float, ptr %54, align 4, !dbg !4340
  %56 = fmul float %55, %14, !dbg !4341
  %57 = fadd float %53, %56, !dbg !4342
  %58 = fsub float %57, %16, !dbg !4343
  %59 = fmul float %18, %58, !dbg !4344
    #dbg_value(float %59, !2384, !DIExpression(), !4345)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !4345)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !4345)
  %60 = fcmp olt float %59, 0.000000e+00, !dbg !4347
  %61 = fcmp ogt float %59, 1.000000e+00, !dbg !4348
  %62 = select i1 %61, float 1.000000e+00, float %59, !dbg !4348
  %63 = select i1 %60, float 0.000000e+00, float %62, !dbg !4348
  %64 = fsub float %63, %19, !dbg !4349
    #dbg_value(float %64, !4326, !DIExpression(), !4350)
  %65 = fmul float %52, %21, !dbg !4351
  %66 = fmul float %55, %23, !dbg !4352
  %67 = fadd float %65, %66, !dbg !4353
  %68 = fsub float %67, %25, !dbg !4354
  %69 = fmul float %27, %68, !dbg !4355
    #dbg_value(float %69, !2384, !DIExpression(), !4356)
    #dbg_value(float 0.000000e+00, !2389, !DIExpression(), !4356)
    #dbg_value(float 1.000000e+00, !2390, !DIExpression(), !4356)
  %70 = fcmp olt float %69, 0.000000e+00, !dbg !4358
  %71 = fcmp ogt float %69, 1.000000e+00, !dbg !4359
  %72 = select i1 %71, float 1.000000e+00, float %69, !dbg !4359
  %73 = select i1 %70, float 0.000000e+00, float %72, !dbg !4359
  %74 = fsub float %73, %29, !dbg !4360
    #dbg_value(float %74, !4330, !DIExpression(), !4350)
  %75 = fmul float %64, %33, !dbg !4361
  %76 = fadd float %31, %75, !dbg !4362
  %77 = fmul float %35, %74, !dbg !4363
  %78 = fadd float %76, %77, !dbg !4364
  %79 = getelementptr inbounds nuw float, ptr %9, i64 %50, !dbg !4365
  store float %78, ptr %79, align 4, !dbg !4366
  %80 = fmul float %64, %39, !dbg !4367
  %81 = fadd float %37, %80, !dbg !4368
  %82 = fmul float %74, %41, !dbg !4369
  %83 = fadd float %81, %82, !dbg !4370
  %84 = getelementptr inbounds nuw float, ptr %10, i64 %50, !dbg !4371
  store float %83, ptr %84, align 4, !dbg !4372
  %85 = fmul float %64, %45, !dbg !4373
  %86 = fadd float %43, %85, !dbg !4374
  %87 = fmul float %74, %47, !dbg !4375
  %88 = fadd float %86, %87, !dbg !4376
  %89 = getelementptr inbounds nuw float, ptr %11, i64 %50, !dbg !4377
  store float %88, ptr %89, align 4, !dbg !4378
  %90 = add nuw nsw i64 %50, 1, !dbg !4379
    #dbg_value(i64 %90, !4325, !DIExpression(), !4332)
  %91 = icmp eq i64 %90, %48, !dbg !4336
  br i1 %91, label %92, label %49, !dbg !4380, !llvm.loop !4381

92:                                               ; preds = %49
  call fastcc void @td_fan(ptr noundef %0, i32 noundef %1, ptr noundef %2, ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef nonnull %11, ptr noundef %5, ptr noundef %6, ptr noundef %7) #9, !dbg !4384
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #7, !dbg !4385
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #7, !dbg !4385
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #7, !dbg !4385
  ret void, !dbg !4386
}

declare !dbg !4387 dso_local float @sinf(float noundef) local_unnamed_addr #2

declare !dbg !4388 dso_local float @powf(float noundef, float noundef) local_unnamed_addr #2

declare !dbg !4389 dso_local ptr @realloc(ptr noundef, i64 noundef) local_unnamed_addr #2

declare !dbg !4392 dso_local ptr @malloc(i64 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #6

attributes #0 = { nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin nounwind "no-builtins" }
attributes #9 = { nobuiltin "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!115, !116, !117, !118, !119, !120, !121}
!llvm.ident = !{!122}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "pcPrepared", scope: !2, file: !40, line: 15, type: !100, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !37, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-pc-scratch-v1/cinco-reportes/port/abi/cache_large_pc.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5, !12, !36}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdState", file: !8, line: 27, baseType: !9)
!8 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 27, size: 24704, elements: !10)
!10 = !{!11, !13, !14, !15, !16}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !9, file: !8, line: 27, baseType: !12, size: 32)
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !9, file: !8, line: 27, baseType: !12, size: 32, offset: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "serial", scope: !9, file: !8, line: 27, baseType: !12, size: 32, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !9, file: !8, line: 27, baseType: !12, size: 32, offset: 96)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "scars", scope: !9, file: !8, line: 27, baseType: !17, size: 24576, offset: 128)
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 24576, elements: !34)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdScar", file: !8, line: 26, baseType: !19)
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 26, size: 384, elements: !20)
!20 = !{!21, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !19, file: !8, line: 26, baseType: !22, size: 32)
!22 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !19, file: !8, line: 26, baseType: !22, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !19, file: !8, line: 26, baseType: !22, size: 32, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !19, file: !8, line: 26, baseType: !22, size: 32, offset: 96)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !19, file: !8, line: 26, baseType: !22, size: 32, offset: 128)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !19, file: !8, line: 26, baseType: !22, size: 32, offset: 160)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !19, file: !8, line: 26, baseType: !22, size: 32, offset: 192)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !19, file: !8, line: 26, baseType: !22, size: 32, offset: 224)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !19, file: !8, line: 26, baseType: !22, size: 32, offset: 256)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !19, file: !8, line: 26, baseType: !12, size: 32, offset: 288)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !19, file: !8, line: 26, baseType: !12, size: 32, offset: 320)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !19, file: !8, line: 26, baseType: !12, size: 32, offset: 352)
!34 = !{!35}
!35 = !DISubrange(count: 64)
!36 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!37 = !{!0, !38, !42, !77, !96}
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "pcPreparedStamp", scope: !2, file: !40, line: 15, type: !41, isLocal: true, isDefinition: true)
!40 = !DIFile(filename: "port/abi/cache_large_pc.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!41 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "pcCollisionCache", scope: !2, file: !40, line: 53, type: !44, isLocal: true, isDefinition: true)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "TccCache", file: !45, line: 20, baseType: !46)
!45 = !DIFile(filename: "port/abi/cache_collision_pc.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !45, line: 20, size: 26239296, elements: !47)
!47 = !{!48, !49, !72, !73, !74, !75, !76}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !46, file: !45, line: 20, baseType: !7, size: 24704)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !46, file: !45, line: 20, baseType: !50, size: 26214400, offset: 24704)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 26214400, elements: !70)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "TccEntry", file: !45, line: 19, baseType: !52)
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !45, line: 19, size: 1600, elements: !53)
!53 = !{!54, !58, !62, !64, !65, !66, !67, !68, !69}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "input", scope: !52, file: !45, line: 19, baseType: !55, size: 1152)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 1152, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 36)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !52, file: !45, line: 19, baseType: !59, size: 128, offset: 1152)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 4)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !52, file: !45, line: 19, baseType: !63, size: 64, offset: 1280)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "bounds", scope: !52, file: !45, line: 19, baseType: !63, size: 64, offset: 1344)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !52, file: !45, line: 19, baseType: !41, size: 32, offset: 1408)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !52, file: !45, line: 19, baseType: !41, size: 32, offset: 1440)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !52, file: !45, line: 19, baseType: !41, size: 32, offset: 1472)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !52, file: !45, line: 19, baseType: !12, size: 32, offset: 1504)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "changed", scope: !52, file: !45, line: 19, baseType: !12, size: 32, offset: 1536)
!70 = !{!71}
!71 = !DISubrange(count: 16384)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !46, file: !45, line: 20, baseType: !41, size: 32, offset: 26239104)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !46, file: !45, line: 20, baseType: !41, size: 32, offset: 26239136)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "builds", scope: !46, file: !45, line: 20, baseType: !41, size: 32, offset: 26239168)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !46, file: !45, line: 20, baseType: !41, size: 32, offset: 26239200)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "valid", scope: !46, file: !45, line: 20, baseType: !12, size: 32, offset: 26239232)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "pcProfileMemo", scope: !2, file: !40, line: 181, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !80, size: 83886080, elements: !93)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "PmEntry", file: !40, line: 180, baseType: !81)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !40, line: 180, size: 640, elements: !82)
!82 = !{!83, !87, !91, !92}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !81, file: !40, line: 180, baseType: !84, size: 480)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 480, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 15)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !81, file: !40, line: 180, baseType: !88, size: 96, offset: 480)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 96, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 3)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !81, file: !40, line: 180, baseType: !41, size: 32, offset: 576)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "valid", scope: !81, file: !40, line: 180, baseType: !41, size: 32, offset: 608)
!93 = !{!94, !95}
!94 = !DISubrange(count: 2)
!95 = !DISubrange(count: 65536)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(name: "pmStamp", scope: !2, file: !40, line: 182, type: !98, isLocal: true, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 64, elements: !99)
!99 = !{!94}
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !101, size: 44040192, elements: !114)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "PcPrepared", file: !40, line: 14, baseType: !102)
!102 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !40, line: 14, size: 672, elements: !103)
!103 = !{!104, !108, !112, !113}
!104 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !102, file: !40, line: 14, baseType: !105, size: 288)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !41, size: 288, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 9)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !102, file: !40, line: 14, baseType: !109, size: 320, offset: 288)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 320, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 10)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !102, file: !40, line: 14, baseType: !41, size: 32, offset: 608)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !102, file: !40, line: 14, baseType: !41, size: 32, offset: 640)
!114 = !{!95}
!115 = !{i32 7, !"Dwarf Version", i32 4}
!116 = !{i32 2, !"Debug Info Version", i32 3}
!117 = !{i32 1, !"wchar_size", i32 2}
!118 = !{i32 8, !"PIC Level", i32 2}
!119 = !{i32 7, !"uwtable", i32 2}
!120 = !{i32 1, !"MaxTLSAlign", i32 65536}
!121 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!122 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!123 = distinct !DISubprogram(name: "Port_TerrainPreparedGet", scope: !40, file: !40, line: 29, type: !124, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !129, keyInstructions: true)
!124 = !DISubroutineType(types: !125)
!125 = !{!12, !126, !128}
!126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 64)
!127 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!129 = !{!130, !131, !132, !133, !134}
!130 = !DILocalVariable(name: "vertices", arg: 1, scope: !123, file: !40, line: 29, type: !126)
!131 = !DILocalVariable(name: "out", arg: 2, scope: !123, file: !40, line: 29, type: !128)
!132 = !DILocalVariable(name: "key", scope: !123, file: !40, line: 30, type: !105)
!133 = !DILocalVariable(name: "bucket", scope: !123, file: !40, line: 30, type: !41)
!134 = !DILocalVariable(name: "i", scope: !123, file: !40, line: 30, type: !41)
!135 = distinct !DIAssignID()
!136 = !DILocation(line: 0, scope: !123)
!137 = !DILocation(line: 30, column: 2, scope: !123)
!138 = !DILocalVariable(name: "v", arg: 1, scope: !139, file: !40, line: 28, type: !142)
!139 = distinct !DISubprogram(name: "pc_prep_key", scope: !40, file: !40, line: 28, type: !140, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !145, keyInstructions: true)
!140 = !DISubroutineType(types: !141)
!141 = !{!41, !142, !144}
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !143, size: 64)
!143 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!145 = !{!138, !146, !147, !148, !149}
!146 = !DILocalVariable(name: "k", arg: 2, scope: !139, file: !40, line: 28, type: !144)
!147 = !DILocalVariable(name: "h", scope: !139, file: !40, line: 28, type: !41)
!148 = !DILocalVariable(name: "i", scope: !139, file: !40, line: 28, type: !41)
!149 = !DILocalVariable(name: "j", scope: !139, file: !40, line: 28, type: !41)
!150 = !DILocation(line: 0, scope: !139, inlinedAt: !151)
!151 = distinct !DILocation(line: 30, column: 25, scope: !123)
!152 = !DILocation(line: 28, column: 98, scope: !153, inlinedAt: !151)
!153 = distinct !DILexicalBlock(scope: !154, file: !40, line: 28, column: 82)
!154 = distinct !DILexicalBlock(scope: !139, file: !40, line: 28, column: 82)
!155 = !DILocation(line: 28, column: 106, scope: !153, inlinedAt: !151)
!156 = !DILocation(line: 28, column: 112, scope: !153, inlinedAt: !151)
!157 = !DILocation(line: 28, column: 143, scope: !158, inlinedAt: !151)
!158 = distinct !DILexicalBlock(scope: !159, file: !40, line: 28, column: 122)
!159 = distinct !DILexicalBlock(scope: !139, file: !40, line: 28, column: 122)
!160 = !DILocation(line: 28, column: 142, scope: !158, inlinedAt: !151)
!161 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 10, atomRank: 2)
!162 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 251, atomRank: 2)
!163 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 255, atomRank: 2)
!164 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 259, atomRank: 2)
!165 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 263, atomRank: 2)
!166 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 267, atomRank: 2)
!167 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 271, atomRank: 2)
!168 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 275, atomRank: 2)
!169 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !151, atomGroup: 279, atomRank: 2)
!170 = !DILocation(line: 28, column: 172, scope: !139, inlinedAt: !151)
!171 = !DILocation(line: 28, column: 169, scope: !139, inlinedAt: !151)
!172 = !DILocation(line: 34, column: 2, scope: !173, atomGroup: 284, atomRank: 1)
!173 = distinct !DILexicalBlock(scope: !123, file: !40, line: 34, column: 2)
!174 = !DILocation(line: 34, column: 33, scope: !175)
!175 = distinct !DILexicalBlock(scope: !176, file: !40, line: 34, column: 33)
!176 = distinct !DILexicalBlock(scope: !173, file: !40, line: 34, column: 2)
!177 = !DILocation(line: 34, column: 47, scope: !175)
!178 = !DILocation(line: 34, column: 33, scope: !175, atomGroup: 5, atomRank: 2)
!179 = !DILocation(line: 34, column: 52, scope: !175, atomGroup: 5, atomRank: 1)
!180 = !DILocation(line: 34, column: 55, scope: !175)
!181 = !DILocation(line: 34, column: 55, scope: !175, atomGroup: 6, atomRank: 2)
!182 = !DILocation(line: 34, column: 52, scope: !175, atomGroup: 6, atomRank: 1)
!183 = !DILocation(line: 35, column: 23, scope: !184)
!184 = distinct !DILexicalBlock(scope: !175, file: !40, line: 34, column: 88)
!185 = !DILocation(line: 35, column: 23, scope: !184, atomGroup: 7, atomRank: 2)
!186 = !DILocation(line: 35, column: 23, scope: !184, atomGroup: 8, atomRank: 1)
!187 = !DILocation(line: 35, column: 17, scope: !184)
!188 = !DILocation(line: 35, column: 22, scope: !184, atomGroup: 7, atomRank: 1)
!189 = !DILocation(line: 35, column: 66, scope: !184)
!190 = !DILocation(line: 35, column: 41, scope: !184)
!191 = !DILocation(line: 39, column: 24, scope: !184, atomGroup: 9, atomRank: 2)
!192 = !DILocation(line: 39, column: 3, scope: !184, atomGroup: 9, atomRank: 1)
!193 = !DILocation(line: 34, column: 33, scope: !175, atomGroup: 285, atomRank: 2)
!194 = !DILocation(line: 34, column: 52, scope: !175, atomGroup: 285, atomRank: 1)
!195 = !DILocation(line: 34, column: 55, scope: !175, atomGroup: 286, atomRank: 2)
!196 = !DILocation(line: 34, column: 52, scope: !175, atomGroup: 286, atomRank: 1)
!197 = !DILocation(line: 34, column: 33, scope: !175, atomGroup: 290, atomRank: 2)
!198 = !DILocation(line: 34, column: 52, scope: !175, atomGroup: 290, atomRank: 1)
!199 = !DILocation(line: 34, column: 55, scope: !175, atomGroup: 291, atomRank: 2)
!200 = !DILocation(line: 34, column: 52, scope: !175, atomGroup: 291, atomRank: 1)
!201 = !DILocation(line: 34, column: 33, scope: !175, atomGroup: 295, atomRank: 2)
!202 = !DILocation(line: 34, column: 52, scope: !175, atomGroup: 295, atomRank: 1)
!203 = !DILocation(line: 34, column: 55, scope: !175, atomGroup: 296, atomRank: 2)
!204 = !DILocation(line: 34, column: 52, scope: !175, atomGroup: 296, atomRank: 1)
!205 = !DILocation(line: 42, column: 1, scope: !123)
!206 = !DILocation(line: 42, column: 1, scope: !123, atomGroup: 13, atomRank: 1)
!207 = !DISubprogram(name: "memcmp", scope: !208, file: !208, line: 49, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!208 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!209 = !DISubroutineType(types: !210)
!210 = !{!12, !126, !126, !211}
!211 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !212, line: 40, baseType: !213)
!212 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!213 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!214 = !DISubprogram(name: "memcpy", scope: !208, file: !208, line: 50, type: !215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!215 = !DISubroutineType(types: !216)
!216 = !{!128, !217, !218, !211}
!217 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !128)
!218 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !126)
!219 = distinct !DISubprogram(name: "Port_TerrainPreparedPut", scope: !40, file: !40, line: 43, type: !220, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !222, keyInstructions: true)
!220 = !DISubroutineType(types: !221)
!221 = !{null, !126, !126, !12}
!222 = !{!223, !224, !225, !226, !227, !228, !229, !230}
!223 = !DILocalVariable(name: "vertices", arg: 1, scope: !219, file: !40, line: 43, type: !126)
!224 = !DILocalVariable(name: "data", arg: 2, scope: !219, file: !40, line: 43, type: !126)
!225 = !DILocalVariable(name: "state", arg: 3, scope: !219, file: !40, line: 43, type: !12)
!226 = !DILocalVariable(name: "key", scope: !219, file: !40, line: 44, type: !105)
!227 = !DILocalVariable(name: "bucket", scope: !219, file: !40, line: 44, type: !41)
!228 = !DILocalVariable(name: "i", scope: !219, file: !40, line: 44, type: !41)
!229 = !DILocalVariable(name: "slot", scope: !219, file: !40, line: 44, type: !41)
!230 = !DILocalVariable(name: "oldest", scope: !219, file: !40, line: 44, type: !41)
!231 = distinct !DIAssignID()
!232 = !DILocation(line: 0, scope: !219)
!233 = !DILocation(line: 44, column: 2, scope: !219)
!234 = !DILocation(line: 0, scope: !139, inlinedAt: !235)
!235 = distinct !DILocation(line: 44, column: 25, scope: !219)
!236 = !DILocation(line: 28, column: 98, scope: !153, inlinedAt: !235)
!237 = !DILocation(line: 28, column: 106, scope: !153, inlinedAt: !235)
!238 = !DILocation(line: 28, column: 112, scope: !153, inlinedAt: !235)
!239 = !DILocation(line: 28, column: 143, scope: !158, inlinedAt: !235)
!240 = !DILocation(line: 28, column: 142, scope: !158, inlinedAt: !235)
!241 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 10, atomRank: 2)
!242 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 251, atomRank: 2)
!243 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 255, atomRank: 2)
!244 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 259, atomRank: 2)
!245 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 263, atomRank: 2)
!246 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 267, atomRank: 2)
!247 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 271, atomRank: 2)
!248 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 275, atomRank: 2)
!249 = !DILocation(line: 28, column: 148, scope: !158, inlinedAt: !235, atomGroup: 279, atomRank: 2)
!250 = !DILocation(line: 28, column: 172, scope: !139, inlinedAt: !235)
!251 = !DILocation(line: 28, column: 169, scope: !139, inlinedAt: !235)
!252 = !DILocation(line: 28, column: 192, scope: !139, inlinedAt: !235, atomGroup: 14, atomRank: 2)
!253 = !DILocation(line: 45, column: 2, scope: !254, atomGroup: 302, atomRank: 1)
!254 = distinct !DILexicalBlock(scope: !219, file: !40, line: 45, column: 2)
!255 = !DILocation(line: 46, column: 6, scope: !256)
!256 = distinct !DILexicalBlock(scope: !257, file: !40, line: 46, column: 6)
!257 = distinct !DILexicalBlock(scope: !258, file: !40, line: 45, column: 30)
!258 = distinct !DILexicalBlock(scope: !254, file: !40, line: 45, column: 2)
!259 = !DILocation(line: 46, column: 20, scope: !256)
!260 = !DILocation(line: 46, column: 6, scope: !256, atomGroup: 7, atomRank: 2)
!261 = !DILocation(line: 46, column: 25, scope: !256, atomGroup: 7, atomRank: 1)
!262 = !DILocation(line: 46, column: 28, scope: !256)
!263 = !DILocation(line: 46, column: 28, scope: !256, atomGroup: 8, atomRank: 2)
!264 = !DILocation(line: 46, column: 25, scope: !256, atomGroup: 8, atomRank: 1)
!265 = !DILocation(line: 47, column: 21, scope: !266)
!266 = distinct !DILexicalBlock(scope: !257, file: !40, line: 47, column: 6)
!267 = !DILocation(line: 47, column: 7, scope: !266, atomGroup: 11, atomRank: 2)
!268 = !DILocation(line: 47, column: 6, scope: !266, atomGroup: 11, atomRank: 1)
!269 = !DILocation(line: 47, column: 75, scope: !270)
!270 = distinct !DILexicalBlock(scope: !266, file: !40, line: 47, column: 53)
!271 = !DILocation(line: 47, column: 80, scope: !270, atomGroup: 15, atomRank: 2)
!272 = !DILocation(line: 47, column: 59, scope: !270, atomGroup: 15, atomRank: 1)
!273 = !DILocation(line: 45, column: 27, scope: !258, atomGroup: 18, atomRank: 2)
!274 = !DILocation(line: 46, column: 6, scope: !256, atomGroup: 303, atomRank: 2)
!275 = !DILocation(line: 46, column: 25, scope: !256, atomGroup: 303, atomRank: 1)
!276 = !DILocation(line: 46, column: 28, scope: !256, atomGroup: 304, atomRank: 2)
!277 = !DILocation(line: 46, column: 25, scope: !256, atomGroup: 304, atomRank: 1)
!278 = !DILocation(line: 47, column: 7, scope: !266, atomGroup: 305, atomRank: 2)
!279 = !DILocation(line: 47, column: 6, scope: !266, atomGroup: 305, atomRank: 1)
!280 = !DILocation(line: 47, column: 53, scope: !270, atomGroup: 306, atomRank: 2)
!281 = !DILocation(line: 47, column: 59, scope: !270, atomGroup: 306, atomRank: 1)
!282 = !DILocation(line: 47, column: 80, scope: !270, atomGroup: 307, atomRank: 2)
!283 = !DILocation(line: 47, column: 59, scope: !270, atomGroup: 307, atomRank: 1)
!284 = !DILocation(line: 45, column: 27, scope: !258, atomGroup: 308, atomRank: 2)
!285 = !DILocation(line: 46, column: 6, scope: !256, atomGroup: 311, atomRank: 2)
!286 = !DILocation(line: 46, column: 25, scope: !256, atomGroup: 311, atomRank: 1)
!287 = !DILocation(line: 46, column: 28, scope: !256, atomGroup: 312, atomRank: 2)
!288 = !DILocation(line: 46, column: 25, scope: !256, atomGroup: 312, atomRank: 1)
!289 = !DILocation(line: 47, column: 7, scope: !266, atomGroup: 313, atomRank: 2)
!290 = !DILocation(line: 47, column: 6, scope: !266, atomGroup: 313, atomRank: 1)
!291 = !DILocation(line: 47, column: 53, scope: !270, atomGroup: 314, atomRank: 2)
!292 = !DILocation(line: 47, column: 59, scope: !270, atomGroup: 314, atomRank: 1)
!293 = !DILocation(line: 47, column: 80, scope: !270, atomGroup: 315, atomRank: 2)
!294 = !DILocation(line: 47, column: 59, scope: !270, atomGroup: 315, atomRank: 1)
!295 = !DILocation(line: 45, column: 27, scope: !258, atomGroup: 316, atomRank: 2)
!296 = !DILocation(line: 46, column: 6, scope: !256, atomGroup: 319, atomRank: 2)
!297 = !DILocation(line: 46, column: 25, scope: !256, atomGroup: 319, atomRank: 1)
!298 = !DILocation(line: 46, column: 28, scope: !256, atomGroup: 320, atomRank: 2)
!299 = !DILocation(line: 46, column: 25, scope: !256, atomGroup: 320, atomRank: 1)
!300 = !DILocation(line: 47, column: 7, scope: !266, atomGroup: 321, atomRank: 2)
!301 = !DILocation(line: 47, column: 6, scope: !266, atomGroup: 321, atomRank: 1)
!302 = !DILocation(line: 47, column: 53, scope: !270, atomGroup: 322, atomRank: 2)
!303 = !DILocation(line: 47, column: 59, scope: !270, atomGroup: 322, atomRank: 1)
!304 = !DILocation(line: 47, column: 80, scope: !270, atomGroup: 323, atomRank: 2)
!305 = !DILocation(line: 47, column: 59, scope: !270, atomGroup: 323, atomRank: 1)
!306 = !DILocation(line: 49, column: 9, scope: !219)
!307 = !DILocation(line: 49, column: 2, scope: !219)
!308 = !DILocation(line: 49, column: 62, scope: !219)
!309 = !DILocation(line: 49, column: 38, scope: !219)
!310 = !DILocation(line: 49, column: 93, scope: !219)
!311 = !DILocation(line: 49, column: 98, scope: !219, atomGroup: 20, atomRank: 1)
!312 = !DILocation(line: 49, column: 128, scope: !219)
!313 = !DILocation(line: 49, column: 128, scope: !219, atomGroup: 21, atomRank: 2)
!314 = !DILocation(line: 49, column: 128, scope: !219, atomGroup: 22, atomRank: 1)
!315 = !DILocation(line: 49, column: 122, scope: !219)
!316 = !DILocation(line: 49, column: 127, scope: !219, atomGroup: 21, atomRank: 1)
!317 = !DILocation(line: 50, column: 1, scope: !219)
!318 = !DILocation(line: 50, column: 1, scope: !219, atomGroup: 23, atomRank: 1)
!319 = distinct !DISubprogram(name: "Port_TerrainReset", scope: !40, file: !40, line: 75, type: !320, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!320 = !DISubroutineType(types: !321)
!321 = !{null}
!322 = !DILocation(line: 51, column: 37, scope: !323, inlinedAt: !324)
!323 = distinct !DISubprogram(name: "pc_prepared_clear", scope: !40, file: !40, line: 51, type: !320, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!324 = distinct !DILocation(line: 75, column: 30, scope: !319)
!325 = !DILocation(line: 51, column: 92, scope: !323, inlinedAt: !324, atomGroup: 1, atomRank: 1)
!326 = !DILocalVariable(name: "c", arg: 1, scope: !327, file: !45, line: 22, type: !330)
!327 = distinct !DISubprogram(name: "TCC_Clear", scope: !45, file: !45, line: 22, type: !328, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !331, keyInstructions: true)
!328 = !DISubroutineType(types: !329)
!329 = !{null, !330}
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!331 = !{!326, !332}
!332 = !DILocalVariable(name: "i", scope: !327, file: !45, line: 22, type: !12)
!333 = !DILocation(line: 0, scope: !327, inlinedAt: !334)
!334 = distinct !DILocation(line: 75, column: 50, scope: !319)
!335 = !DILocation(line: 22, column: 41, scope: !336, inlinedAt: !334, atomGroup: 328, atomRank: 1)
!336 = distinct !DILexicalBlock(scope: !327, file: !45, line: 22, column: 41)
!337 = !DILocation(line: 22, column: 67, scope: !338, inlinedAt: !334)
!338 = distinct !DILexicalBlock(scope: !339, file: !45, line: 22, column: 61)
!339 = distinct !DILexicalBlock(scope: !336, file: !45, line: 22, column: 41)
!340 = !DILocation(line: 22, column: 75, scope: !338, inlinedAt: !334)
!341 = !DILocation(line: 22, column: 62, scope: !338, inlinedAt: !334)
!342 = !DILocation(line: 22, column: 91, scope: !338, inlinedAt: !334)
!343 = !DILocation(line: 22, column: 78, scope: !338, inlinedAt: !334)
!344 = !DILocation(line: 22, column: 58, scope: !339, inlinedAt: !334, atomGroup: 4, atomRank: 2)
!345 = !DILocation(line: 22, column: 50, scope: !339, inlinedAt: !334, atomGroup: 2, atomRank: 1)
!346 = !DILocation(line: 22, column: 41, scope: !336, inlinedAt: !334, atomGroup: 3, atomRank: 1)
!347 = distinct !{!347, !348, !349}
!348 = !DILocation(line: 22, column: 41, scope: !336, inlinedAt: !334)
!349 = !DILocation(line: 22, column: 99, scope: !336, inlinedAt: !334)
!350 = !DILocation(line: 22, column: 100, scope: !327, inlinedAt: !334)
!351 = !DILocation(line: 75, column: 79, scope: !319)
!352 = !DILocation(line: 75, column: 105, scope: !319, atomGroup: 1, atomRank: 1)
!353 = !DISubprogram(name: "Port_TerrainResetLegacy", scope: !40, file: !40, line: 54, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!354 = distinct !DISubprogram(name: "Port_TerrainConfigure", scope: !40, file: !40, line: 76, type: !355, scopeLine: 76, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !357, keyInstructions: true)
!355 = !DISubroutineType(types: !356)
!356 = !{null, !12, !12}
!357 = !{!358, !359}
!358 = !DILocalVariable(name: "stage", arg: 1, scope: !354, file: !40, line: 76, type: !12)
!359 = !DILocalVariable(name: "enabled", arg: 2, scope: !354, file: !40, line: 76, type: !12)
!360 = !DILocation(line: 0, scope: !354)
!361 = !DILocation(line: 77, column: 6, scope: !362, atomGroup: 1, atomRank: 2)
!362 = distinct !DILexicalBlock(scope: !354, file: !40, line: 77, column: 5)
!363 = !DILocation(line: 77, column: 13, scope: !362, atomGroup: 1, atomRank: 1)
!364 = !DILocation(line: 77, column: 33, scope: !362)
!365 = !DILocation(line: 77, column: 16, scope: !362, atomGroup: 2, atomRank: 2)
!366 = !DILocation(line: 77, column: 38, scope: !362, atomGroup: 2, atomRank: 1)
!367 = !DILocation(line: 51, column: 37, scope: !323, inlinedAt: !368)
!368 = distinct !DILocation(line: 77, column: 78, scope: !369)
!369 = distinct !DILexicalBlock(scope: !362, file: !40, line: 77, column: 77)
!370 = !DILocation(line: 51, column: 92, scope: !323, inlinedAt: !368, atomGroup: 1, atomRank: 1)
!371 = !DILocation(line: 0, scope: !327, inlinedAt: !372)
!372 = distinct !DILocation(line: 77, column: 98, scope: !369)
!373 = !DILocation(line: 22, column: 41, scope: !336, inlinedAt: !372, atomGroup: 328, atomRank: 1)
!374 = !DILocation(line: 22, column: 67, scope: !338, inlinedAt: !372)
!375 = !DILocation(line: 22, column: 75, scope: !338, inlinedAt: !372)
!376 = !DILocation(line: 22, column: 62, scope: !338, inlinedAt: !372)
!377 = !DILocation(line: 22, column: 91, scope: !338, inlinedAt: !372)
!378 = !DILocation(line: 22, column: 78, scope: !338, inlinedAt: !372)
!379 = !DILocation(line: 22, column: 58, scope: !339, inlinedAt: !372, atomGroup: 4, atomRank: 2)
!380 = !DILocation(line: 22, column: 50, scope: !339, inlinedAt: !372, atomGroup: 2, atomRank: 1)
!381 = !DILocation(line: 22, column: 41, scope: !336, inlinedAt: !372, atomGroup: 3, atomRank: 1)
!382 = distinct !{!382, !383, !384}
!383 = !DILocation(line: 22, column: 41, scope: !336, inlinedAt: !372)
!384 = !DILocation(line: 22, column: 99, scope: !336, inlinedAt: !372)
!385 = !DILocation(line: 22, column: 100, scope: !327, inlinedAt: !372)
!386 = !DILocation(line: 77, column: 127, scope: !369)
!387 = !DILocation(line: 78, column: 2, scope: !354)
!388 = !DILocation(line: 79, column: 1, scope: !354, atomGroup: 4, atomRank: 1)
!389 = !DISubprogram(name: "Port_TerrainConfigureLegacy", scope: !40, file: !40, line: 54, type: !355, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = distinct !DISubprogram(name: "Port_TerrainRemeshBox", scope: !40, file: !40, line: 80, type: !391, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !396, keyInstructions: true)
!391 = !DISubroutineType(types: !392)
!392 = !{!12, !128, !126, !126, !393, !128}
!393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !394, size: 64)
!394 = !DISubroutineType(types: !395)
!395 = !{null, !142, !128}
!396 = !{!397, !398, !399, !400, !401, !402}
!397 = !DILocalVariable(name: "state", arg: 1, scope: !390, file: !40, line: 80, type: !128)
!398 = !DILocalVariable(name: "triangle", arg: 2, scope: !390, file: !40, line: 80, type: !126)
!399 = !DILocalVariable(name: "box", arg: 3, scope: !390, file: !40, line: 80, type: !126)
!400 = !DILocalVariable(name: "callback", arg: 4, scope: !390, file: !40, line: 80, type: !393)
!401 = !DILocalVariable(name: "user", arg: 5, scope: !390, file: !40, line: 80, type: !128)
!402 = !DILocalVariable(name: "result", scope: !403, file: !40, line: 96, type: !12)
!403 = distinct !DILexicalBlock(scope: !390, file: !40, line: 96, column: 2)
!404 = distinct !DIAssignID()
!405 = !DILocalVariable(name: "tile", scope: !406, file: !45, line: 64, type: !59)
!406 = distinct !DISubprogram(name: "TCC_Remesh", scope: !45, file: !45, line: 63, type: !407, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !410, keyInstructions: true)
!407 = !DISubroutineType(types: !408)
!408 = !{!12, !330, !5, !142, !142, !409, !128}
!409 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdEmit", file: !8, line: 29, baseType: !393)
!410 = !{!411, !412, !413, !414, !415, !416, !405, !417, !418, !419, !420, !422, !430, !431, !432, !433, !435, !436, !437, !438, !439, !444, !445}
!411 = !DILocalVariable(name: "c", arg: 1, scope: !406, file: !45, line: 63, type: !330)
!412 = !DILocalVariable(name: "t", arg: 2, scope: !406, file: !45, line: 63, type: !5)
!413 = !DILocalVariable(name: "v", arg: 3, scope: !406, file: !45, line: 63, type: !142)
!414 = !DILocalVariable(name: "b", arg: 4, scope: !406, file: !45, line: 63, type: !142)
!415 = !DILocalVariable(name: "cb", arg: 5, scope: !406, file: !45, line: 63, type: !409)
!416 = !DILocalVariable(name: "u", arg: 6, scope: !406, file: !45, line: 63, type: !128)
!417 = !DILocalVariable(name: "i", scope: !406, file: !45, line: 64, type: !12)
!418 = !DILocalVariable(name: "slot", scope: !406, file: !45, line: 64, type: !12)
!419 = !DILocalVariable(name: "oldest", scope: !406, file: !45, line: 64, type: !41)
!420 = !DILocalVariable(name: "e", scope: !406, file: !45, line: 64, type: !421)
!421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!422 = !DILocalVariable(name: "build", scope: !406, file: !45, line: 64, type: !423)
!423 = !DIDerivedType(tag: DW_TAG_typedef, name: "TccBuild", file: !45, line: 21, baseType: !424)
!424 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !45, line: 21, size: 192, elements: !425)
!425 = !{!426, !427, !428, !429}
!426 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !424, file: !45, line: 21, baseType: !63, size: 64)
!427 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !424, file: !45, line: 21, baseType: !41, size: 32, offset: 64)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !424, file: !45, line: 21, baseType: !41, size: 32, offset: 96)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "failed", scope: !424, file: !45, line: 21, baseType: !12, size: 32, offset: 128)
!430 = !DILocalVariable(name: "cachedBounds", scope: !406, file: !45, line: 64, type: !63)
!431 = !DILocalVariable(name: "boundsBytes", scope: !406, file: !45, line: 64, type: !41)
!432 = !DILocalVariable(name: "bucket", scope: !406, file: !45, line: 70, type: !41)
!433 = !DILocalVariable(name: "stamp", scope: !434, file: !45, line: 79, type: !41)
!434 = distinct !DILexicalBlock(scope: !406, file: !45, line: 79, column: 63)
!435 = !DILocalVariable(name: "victim", scope: !434, file: !45, line: 79, type: !12)
!436 = !DILocalVariable(name: "j", scope: !434, file: !45, line: 79, type: !12)
!437 = !DILocalVariable(name: "p", scope: !434, file: !45, line: 79, type: !421)
!438 = !DILabel(scope: !406, name: "emit", file: !45, line: 81, column: 1)
!439 = !DILocalVariable(name: "start", scope: !440, file: !45, line: 83, type: !41)
!440 = distinct !DILexicalBlock(scope: !441, file: !45, line: 83, column: 16)
!441 = distinct !DILexicalBlock(scope: !442, file: !45, line: 83, column: 6)
!442 = distinct !DILexicalBlock(scope: !443, file: !45, line: 82, column: 16)
!443 = distinct !DILexicalBlock(scope: !406, file: !45, line: 82, column: 5)
!444 = !DILocalVariable(name: "j", scope: !440, file: !45, line: 83, type: !41)
!445 = !DILocalVariable(name: "p", scope: !446, file: !45, line: 88, type: !142)
!446 = distinct !DILexicalBlock(scope: !447, file: !45, line: 88, column: 33)
!447 = distinct !DILexicalBlock(scope: !448, file: !45, line: 88, column: 9)
!448 = distinct !DILexicalBlock(scope: !441, file: !45, line: 88, column: 9)
!449 = !DILocation(line: 0, scope: !406, inlinedAt: !450)
!450 = distinct !DILocation(line: 96, column: 14, scope: !403)
!451 = distinct !DIAssignID()
!452 = !DILocation(line: 0, scope: !390)
!453 = !DILocation(line: 64, column: 2, scope: !406, inlinedAt: !450)
!454 = !DILocation(line: 64, column: 61, scope: !406, inlinedAt: !450)
!455 = !DILocation(line: 64, column: 70, scope: !406, inlinedAt: !450, atomGroup: 3, atomRank: 1)
!456 = distinct !DIAssignID()
!457 = !DILocation(line: 65, column: 6, scope: !458, inlinedAt: !450, atomGroup: 6, atomRank: 2)
!458 = distinct !DILexicalBlock(scope: !406, file: !45, line: 65, column: 5)
!459 = !DILocation(line: 65, column: 7, scope: !458, inlinedAt: !450, atomGroup: 6, atomRank: 1)
!460 = !DILocation(line: 65, column: 13, scope: !458, inlinedAt: !450)
!461 = !DILocation(line: 65, column: 10, scope: !458, inlinedAt: !450, atomGroup: 7, atomRank: 2)
!462 = !DILocation(line: 65, column: 20, scope: !458, inlinedAt: !450, atomGroup: 7, atomRank: 1)
!463 = !DILocation(line: 65, column: 26, scope: !458, inlinedAt: !450)
!464 = !DILocation(line: 65, column: 23, scope: !458, inlinedAt: !450, atomGroup: 8, atomRank: 2)
!465 = !DILocation(line: 65, column: 20, scope: !458, inlinedAt: !450, atomGroup: 8, atomRank: 1)
!466 = !DILocation(line: 66, column: 6, scope: !467, inlinedAt: !450, atomGroup: 10, atomRank: 2)
!467 = distinct !DILexicalBlock(scope: !406, file: !45, line: 66, column: 5)
!468 = !DILocation(line: 66, column: 5, scope: !467, inlinedAt: !450, atomGroup: 10, atomRank: 1)
!469 = !DILocalVariable(name: "t", arg: 1, scope: !470, file: !8, line: 300, type: !5)
!470 = distinct !DISubprogram(name: "TD_Remesh", scope: !8, file: !8, line: 300, type: !471, scopeLine: 300, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !473, keyInstructions: true)
!471 = !DISubroutineType(types: !472)
!472 = !{!12, !5, !142, !409, !128}
!473 = !{!469, !474, !475, !476}
!474 = !DILocalVariable(name: "v", arg: 2, scope: !470, file: !8, line: 300, type: !142)
!475 = !DILocalVariable(name: "cb", arg: 3, scope: !470, file: !8, line: 300, type: !409)
!476 = !DILocalVariable(name: "user", arg: 4, scope: !470, file: !8, line: 300, type: !128)
!477 = !DILocation(line: 0, scope: !470, inlinedAt: !478)
!478 = distinct !DILocation(line: 66, column: 15, scope: !467, inlinedAt: !450)
!479 = !DILocation(line: 300, column: 80, scope: !470, inlinedAt: !478, atomGroup: 1, atomRank: 2)
!480 = !DILocation(line: 66, column: 8, scope: !467, inlinedAt: !450, atomGroup: 11, atomRank: 1)
!481 = !DILocalVariable(name: "b", arg: 2, scope: !482, file: !8, line: 43, type: !63)
!482 = distinct !DISubprogram(name: "td_bounds", scope: !8, file: !8, line: 43, type: !483, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !487, keyInstructions: true)
!483 = !DISubroutineType(types: !484)
!484 = !{null, !485, !63}
!485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !486, size: 64)
!486 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!487 = !{!488, !481}
!488 = !DILocalVariable(name: "s", arg: 1, scope: !482, file: !8, line: 43, type: !485)
!489 = !DILocation(line: 0, scope: !482, inlinedAt: !490)
!490 = distinct !DILocation(line: 39, column: 31, scope: !491, inlinedAt: !512)
!491 = distinct !DILexicalBlock(scope: !492, file: !45, line: 38, column: 25)
!492 = distinct !DILexicalBlock(scope: !493, file: !45, line: 38, column: 2)
!493 = distinct !DILexicalBlock(scope: !494, file: !45, line: 38, column: 2)
!494 = distinct !DISubprogram(name: "tcc_can_change", scope: !45, file: !45, line: 35, type: !495, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !497, keyInstructions: true)
!495 = !DISubroutineType(types: !496)
!496 = !{!12, !5, !142}
!497 = !{!498, !499, !500, !501, !502, !503, !504, !505, !506, !507, !510, !511}
!498 = !DILocalVariable(name: "t", arg: 1, scope: !494, file: !45, line: 35, type: !5)
!499 = !DILocalVariable(name: "v", arg: 2, scope: !494, file: !45, line: 35, type: !142)
!500 = !DILocalVariable(name: "i", scope: !494, file: !45, line: 36, type: !12)
!501 = !DILocalVariable(name: "b", scope: !494, file: !45, line: 36, type: !59)
!502 = !DILocalVariable(name: "x0", scope: !494, file: !45, line: 36, type: !22)
!503 = !DILocalVariable(name: "x1", scope: !494, file: !45, line: 36, type: !22)
!504 = !DILocalVariable(name: "z0", scope: !494, file: !45, line: 36, type: !22)
!505 = !DILocalVariable(name: "z1", scope: !494, file: !45, line: 36, type: !22)
!506 = !DILocalVariable(name: "s", scope: !491, file: !45, line: 39, type: !485)
!507 = !DILocalVariable(name: "lo", scope: !508, file: !45, line: 41, type: !22)
!508 = distinct !DILexicalBlock(scope: !509, file: !45, line: 40, column: 41)
!509 = distinct !DILexicalBlock(scope: !491, file: !45, line: 40, column: 6)
!510 = !DILocalVariable(name: "hi", scope: !508, file: !45, line: 41, type: !22)
!511 = !DILocalVariable(name: "slack", scope: !508, file: !45, line: 41, type: !22)
!512 = distinct !DILocation(line: 67, column: 6, scope: !513, inlinedAt: !450)
!513 = distinct !DILexicalBlock(scope: !406, file: !45, line: 67, column: 5)
!514 = !DILocation(line: 0, scope: !494, inlinedAt: !512)
!515 = !DILocation(line: 37, column: 12, scope: !494, inlinedAt: !512)
!516 = !DILocation(line: 37, column: 24, scope: !494, inlinedAt: !512)
!517 = !DILocation(line: 37, column: 30, scope: !494, inlinedAt: !512)
!518 = !DILocalVariable(name: "a", arg: 1, scope: !519, file: !8, line: 34, type: !22)
!519 = distinct !DISubprogram(name: "td_min", scope: !8, file: !8, line: 34, type: !520, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !522, keyInstructions: true)
!520 = !DISubroutineType(types: !521)
!521 = !{!22, !22, !22}
!522 = !{!518, !523}
!523 = !DILocalVariable(name: "b", arg: 2, scope: !519, file: !8, line: 34, type: !22)
!524 = !DILocation(line: 0, scope: !519, inlinedAt: !525)
!525 = distinct !DILocation(line: 37, column: 17, scope: !494, inlinedAt: !512)
!526 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !525, atomGroup: 2, atomRank: 2)
!527 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !525, atomGroup: 2, atomRank: 1)
!528 = !DILocation(line: 0, scope: !519, inlinedAt: !529)
!529 = distinct !DILocation(line: 37, column: 5, scope: !494, inlinedAt: !512)
!530 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !529, atomGroup: 2, atomRank: 2)
!531 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !529, atomGroup: 2, atomRank: 1)
!532 = !DILocalVariable(name: "a", arg: 1, scope: !533, file: !8, line: 35, type: !22)
!533 = distinct !DISubprogram(name: "td_max", scope: !8, file: !8, line: 35, type: !520, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !534, keyInstructions: true)
!534 = !{!532, !535}
!535 = !DILocalVariable(name: "b", arg: 2, scope: !533, file: !8, line: 35, type: !22)
!536 = !DILocation(line: 0, scope: !533, inlinedAt: !537)
!537 = distinct !DILocation(line: 37, column: 53, scope: !494, inlinedAt: !512)
!538 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !537, atomGroup: 2, atomRank: 2)
!539 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !537, atomGroup: 2, atomRank: 1)
!540 = !DILocation(line: 0, scope: !533, inlinedAt: !541)
!541 = distinct !DILocation(line: 37, column: 41, scope: !494, inlinedAt: !512)
!542 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !541, atomGroup: 2, atomRank: 2)
!543 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !541, atomGroup: 2, atomRank: 1)
!544 = !DILocation(line: 37, column: 84, scope: !494, inlinedAt: !512)
!545 = !DILocation(line: 37, column: 96, scope: !494, inlinedAt: !512)
!546 = !DILocation(line: 37, column: 102, scope: !494, inlinedAt: !512)
!547 = !DILocation(line: 0, scope: !519, inlinedAt: !548)
!548 = distinct !DILocation(line: 37, column: 89, scope: !494, inlinedAt: !512)
!549 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !548, atomGroup: 2, atomRank: 2)
!550 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !548, atomGroup: 2, atomRank: 1)
!551 = !DILocation(line: 0, scope: !519, inlinedAt: !552)
!552 = distinct !DILocation(line: 37, column: 77, scope: !494, inlinedAt: !512)
!553 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !552, atomGroup: 2, atomRank: 2)
!554 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !552, atomGroup: 2, atomRank: 1)
!555 = !DILocation(line: 0, scope: !533, inlinedAt: !556)
!556 = distinct !DILocation(line: 37, column: 125, scope: !494, inlinedAt: !512)
!557 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !556, atomGroup: 2, atomRank: 2)
!558 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !556, atomGroup: 2, atomRank: 1)
!559 = !DILocation(line: 0, scope: !533, inlinedAt: !560)
!560 = distinct !DILocation(line: 37, column: 113, scope: !494, inlinedAt: !512)
!561 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !560, atomGroup: 2, atomRank: 2)
!562 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !560, atomGroup: 2, atomRank: 1)
!563 = !DILocation(line: 38, column: 11, scope: !492, inlinedAt: !512, atomGroup: 1341, atomRank: 1)
!564 = !DILocation(line: 38, column: 2, scope: !493, inlinedAt: !512, atomGroup: 1342, atomRank: 1)
!565 = !DILocation(line: 39, column: 19, scope: !491, inlinedAt: !512, atomGroup: 8, atomRank: 2)
!566 = !DILocation(line: 0, scope: !491, inlinedAt: !512)
!567 = !DILocation(line: 44, column: 17, scope: !482, inlinedAt: !490)
!568 = !DILocation(line: 44, column: 23, scope: !482, inlinedAt: !490)
!569 = !DILocation(line: 0, scope: !519, inlinedAt: !570)
!570 = distinct !DILocation(line: 44, column: 7, scope: !482, inlinedAt: !490)
!571 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !570, atomGroup: 2, atomRank: 2)
!572 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !570, atomGroup: 2, atomRank: 1)
!573 = !DILocation(line: 44, column: 30, scope: !482, inlinedAt: !490)
!574 = !DILocation(line: 44, column: 26, scope: !482, inlinedAt: !490, atomGroup: 1, atomRank: 2)
!575 = !DILocation(line: 44, column: 47, scope: !482, inlinedAt: !490)
!576 = !DILocation(line: 44, column: 53, scope: !482, inlinedAt: !490)
!577 = !DILocation(line: 0, scope: !519, inlinedAt: !578)
!578 = distinct !DILocation(line: 44, column: 37, scope: !482, inlinedAt: !490)
!579 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !578, atomGroup: 2, atomRank: 2)
!580 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !578, atomGroup: 2, atomRank: 1)
!581 = !DILocation(line: 44, column: 56, scope: !482, inlinedAt: !490, atomGroup: 2, atomRank: 2)
!582 = !DILocation(line: 0, scope: !533, inlinedAt: !583)
!583 = distinct !DILocation(line: 44, column: 67, scope: !482, inlinedAt: !490)
!584 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !583, atomGroup: 2, atomRank: 2)
!585 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !583, atomGroup: 2, atomRank: 1)
!586 = !DILocation(line: 44, column: 86, scope: !482, inlinedAt: !490, atomGroup: 3, atomRank: 2)
!587 = !DILocation(line: 0, scope: !533, inlinedAt: !588)
!588 = distinct !DILocation(line: 44, column: 97, scope: !482, inlinedAt: !490)
!589 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !588, atomGroup: 2, atomRank: 2)
!590 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !588, atomGroup: 2, atomRank: 1)
!591 = !DILocation(line: 44, column: 116, scope: !482, inlinedAt: !490, atomGroup: 4, atomRank: 2)
!592 = !DILocation(line: 40, column: 8, scope: !509, inlinedAt: !512, atomGroup: 9, atomRank: 2)
!593 = !DILocation(line: 40, column: 13, scope: !509, inlinedAt: !512, atomGroup: 9, atomRank: 1)
!594 = !DILocation(line: 41, column: 20, scope: !508, inlinedAt: !512)
!595 = !DILocation(line: 41, column: 32, scope: !508, inlinedAt: !512)
!596 = !DILocation(line: 41, column: 38, scope: !508, inlinedAt: !512)
!597 = !DILocation(line: 0, scope: !519, inlinedAt: !598)
!598 = distinct !DILocation(line: 41, column: 25, scope: !508, inlinedAt: !512)
!599 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !598, atomGroup: 2, atomRank: 2)
!600 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !598, atomGroup: 2, atomRank: 1)
!601 = !DILocation(line: 0, scope: !519, inlinedAt: !602)
!602 = distinct !DILocation(line: 41, column: 13, scope: !508, inlinedAt: !512)
!603 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !602, atomGroup: 2, atomRank: 2)
!604 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !602, atomGroup: 2, atomRank: 1)
!605 = !DILocation(line: 0, scope: !508, inlinedAt: !512)
!606 = !DILocation(line: 0, scope: !533, inlinedAt: !607)
!607 = distinct !DILocation(line: 41, column: 61, scope: !508, inlinedAt: !512)
!608 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !607, atomGroup: 2, atomRank: 2)
!609 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !607, atomGroup: 2, atomRank: 1)
!610 = !DILocation(line: 0, scope: !533, inlinedAt: !611)
!611 = distinct !DILocation(line: 41, column: 49, scope: !508, inlinedAt: !512)
!612 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !611, atomGroup: 2, atomRank: 2)
!613 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !611, atomGroup: 2, atomRank: 1)
!614 = !DILocation(line: 41, column: 98, scope: !508, inlinedAt: !512)
!615 = !DILocation(line: 41, column: 89, scope: !508, inlinedAt: !512)
!616 = !DILocation(line: 41, column: 111, scope: !508, inlinedAt: !512)
!617 = !DILocation(line: 41, column: 102, scope: !508, inlinedAt: !512)
!618 = !DILocation(line: 41, column: 101, scope: !508, inlinedAt: !512)
!619 = !DILocation(line: 41, column: 120, scope: !508, inlinedAt: !512)
!620 = !DILocation(line: 0, scope: !533, inlinedAt: !621)
!621 = distinct !DILocation(line: 41, column: 122, scope: !508, inlinedAt: !512)
!622 = !DILocation(line: 41, column: 121, scope: !508, inlinedAt: !512)
!623 = !DILocation(line: 41, column: 115, scope: !508, inlinedAt: !512)
!624 = !DILocation(line: 41, column: 156, scope: !508, inlinedAt: !512)
!625 = !DILocation(line: 41, column: 142, scope: !508, inlinedAt: !512)
!626 = !DILocation(line: 41, column: 161, scope: !508, inlinedAt: !512, atomGroup: 15, atomRank: 2)
!627 = !DILocation(line: 42, column: 14, scope: !628, inlinedAt: !512)
!628 = distinct !DILexicalBlock(scope: !508, file: !45, line: 42, column: 7)
!629 = !DILocation(line: 42, column: 16, scope: !628, inlinedAt: !512)
!630 = !DILocation(line: 42, column: 9, scope: !628, inlinedAt: !512, atomGroup: 16, atomRank: 2)
!631 = !DILocation(line: 42, column: 22, scope: !628, inlinedAt: !512, atomGroup: 16, atomRank: 1)
!632 = !DILocation(line: 38, column: 15, scope: !492, inlinedAt: !512)
!633 = !DILocation(line: 38, column: 22, scope: !492, inlinedAt: !512, atomGroup: 19, atomRank: 2)
!634 = !DILocation(line: 38, column: 11, scope: !492, inlinedAt: !512, atomGroup: 6, atomRank: 1)
!635 = !DILocation(line: 38, column: 2, scope: !493, inlinedAt: !512, atomGroup: 7, atomRank: 1)
!636 = distinct !{!636, !637, !638}
!637 = !DILocation(line: 38, column: 2, scope: !493, inlinedAt: !512)
!638 = !DILocation(line: 44, column: 2, scope: !493, inlinedAt: !512)
!639 = !DILocation(line: 68, column: 9, scope: !640, inlinedAt: !450)
!640 = distinct !DILexicalBlock(scope: !406, file: !45, line: 68, column: 5)
!641 = !DILocation(line: 68, column: 6, scope: !640, inlinedAt: !450, atomGroup: 14, atomRank: 2)
!642 = !DILocation(line: 68, column: 14, scope: !640, inlinedAt: !450, atomGroup: 14, atomRank: 1)
!643 = !DILocation(line: 68, column: 16, scope: !640, inlinedAt: !450)
!644 = !DILocation(line: 68, column: 16, scope: !640, inlinedAt: !450, atomGroup: 15, atomRank: 2)
!645 = !DILocation(line: 68, column: 14, scope: !640, inlinedAt: !450, atomGroup: 15, atomRank: 1)
!646 = !DILocation(line: 22, column: 41, scope: !336, inlinedAt: !647)
!647 = distinct !DILocation(line: 68, column: 48, scope: !648, inlinedAt: !450)
!648 = distinct !DILexicalBlock(scope: !640, file: !45, line: 68, column: 47)
!649 = !DILocation(line: 0, scope: !327, inlinedAt: !647)
!650 = !DILocation(line: 22, column: 67, scope: !338, inlinedAt: !647)
!651 = !DILocation(line: 22, column: 75, scope: !338, inlinedAt: !647)
!652 = !DILocation(line: 22, column: 62, scope: !338, inlinedAt: !647)
!653 = !DILocation(line: 22, column: 91, scope: !338, inlinedAt: !647)
!654 = !DILocation(line: 22, column: 78, scope: !338, inlinedAt: !647)
!655 = !DILocation(line: 22, column: 58, scope: !339, inlinedAt: !647, atomGroup: 4, atomRank: 2)
!656 = !DILocation(line: 22, column: 50, scope: !339, inlinedAt: !647, atomGroup: 2, atomRank: 1)
!657 = !DILocation(line: 22, column: 41, scope: !336, inlinedAt: !647, atomGroup: 3, atomRank: 1)
!658 = distinct !{!658, !646, !659}
!659 = !DILocation(line: 22, column: 99, scope: !336, inlinedAt: !647)
!660 = !DILocation(line: 22, column: 100, scope: !327, inlinedAt: !647)
!661 = !DILocation(line: 68, column: 70, scope: !648, inlinedAt: !450, atomGroup: 16, atomRank: 1)
!662 = !DILocation(line: 68, column: 81, scope: !648, inlinedAt: !450, atomGroup: 17, atomRank: 1)
!663 = !DILocation(line: 68, column: 84, scope: !648, inlinedAt: !450)
!664 = !DILocation(line: 69, column: 2, scope: !406, inlinedAt: !450)
!665 = !DILocalVariable(name: "tri", arg: 1, scope: !666, file: !45, line: 27, type: !126)
!666 = distinct !DISubprogram(name: "tcc_key", scope: !45, file: !45, line: 27, type: !667, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !669, keyInstructions: true)
!667 = !DISubroutineType(types: !668)
!668 = !{!41, !126, !126}
!669 = !{!665, !670, !671, !675, !676}
!670 = !DILocalVariable(name: "box", arg: 2, scope: !666, file: !45, line: 27, type: !126)
!671 = !DILocalVariable(name: "p", scope: !666, file: !45, line: 28, type: !672)
!672 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !673, size: 64)
!673 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !674)
!674 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!675 = !DILocalVariable(name: "h", scope: !666, file: !45, line: 28, type: !41)
!676 = !DILocalVariable(name: "i", scope: !666, file: !45, line: 28, type: !12)
!677 = !DILocation(line: 0, scope: !666, inlinedAt: !678)
!678 = distinct !DILocation(line: 70, column: 18, scope: !406, inlinedAt: !450)
!679 = !DILocation(line: 29, column: 2, scope: !680, inlinedAt: !678, atomGroup: 1344, atomRank: 1)
!680 = distinct !DILexicalBlock(scope: !666, file: !45, line: 29, column: 2)
!681 = !DILocation(line: 29, column: 25, scope: !682, inlinedAt: !678)
!682 = distinct !DILexicalBlock(scope: !680, file: !45, line: 29, column: 2)
!683 = !DILocation(line: 29, column: 24, scope: !682, inlinedAt: !678)
!684 = !DILocation(line: 29, column: 30, scope: !682, inlinedAt: !678, atomGroup: 6, atomRank: 2)
!685 = !DILocation(line: 29, column: 30, scope: !682, inlinedAt: !678, atomGroup: 1536, atomRank: 2)
!686 = !DILocation(line: 29, column: 30, scope: !682, inlinedAt: !678, atomGroup: 1540, atomRank: 2)
!687 = !DILocation(line: 29, column: 30, scope: !682, inlinedAt: !678, atomGroup: 1544, atomRank: 2)
!688 = !DILocation(line: 29, column: 30, scope: !682, inlinedAt: !678, atomGroup: 1548, atomRank: 2)
!689 = !DILocation(line: 29, column: 30, scope: !682, inlinedAt: !678, atomGroup: 1552, atomRank: 2)
!690 = !DILocation(line: 29, column: 17, scope: !682, inlinedAt: !678, atomGroup: 1553, atomRank: 2)
!691 = !DILocation(line: 29, column: 11, scope: !682, inlinedAt: !678, atomGroup: 1554, atomRank: 1)
!692 = !DILocation(line: 29, column: 2, scope: !680, inlinedAt: !678, atomGroup: 1555, atomRank: 1)
!693 = distinct !{!693, !694, !695}
!694 = !DILocation(line: 29, column: 2, scope: !680, inlinedAt: !678)
!695 = !DILocation(line: 29, column: 31, scope: !680, inlinedAt: !678)
!696 = !DILocation(line: 30, column: 24, scope: !697, inlinedAt: !678)
!697 = distinct !DILexicalBlock(scope: !698, file: !45, line: 30, column: 2)
!698 = distinct !DILexicalBlock(scope: !666, file: !45, line: 30, column: 2)
!699 = !DILocation(line: 30, column: 23, scope: !697, inlinedAt: !678)
!700 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 13, atomRank: 2)
!701 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1347, atomRank: 2)
!702 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1351, atomRank: 2)
!703 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1355, atomRank: 2)
!704 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1359, atomRank: 2)
!705 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1363, atomRank: 2)
!706 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1367, atomRank: 2)
!707 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1371, atomRank: 2)
!708 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1375, atomRank: 2)
!709 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1379, atomRank: 2)
!710 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1383, atomRank: 2)
!711 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1387, atomRank: 2)
!712 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1391, atomRank: 2)
!713 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1395, atomRank: 2)
!714 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1399, atomRank: 2)
!715 = !DILocation(line: 30, column: 29, scope: !697, inlinedAt: !678, atomGroup: 1403, atomRank: 2)
!716 = !DILocation(line: 31, column: 14, scope: !666, inlinedAt: !678)
!717 = !DILocation(line: 31, column: 11, scope: !666, inlinedAt: !678)
!718 = !DILocation(line: 71, column: 2, scope: !719, inlinedAt: !450, atomGroup: 1431, atomRank: 1)
!719 = distinct !DILexicalBlock(scope: !406, file: !45, line: 71, column: 2)
!720 = !DILocation(line: 72, column: 8, scope: !721, inlinedAt: !450, atomGroup: 22, atomRank: 2)
!721 = distinct !DILexicalBlock(scope: !722, file: !45, line: 71, column: 40)
!722 = distinct !DILexicalBlock(scope: !719, file: !45, line: 71, column: 2)
!723 = !DILocation(line: 72, column: 17, scope: !724, inlinedAt: !450)
!724 = distinct !DILexicalBlock(scope: !721, file: !45, line: 72, column: 14)
!725 = !DILocation(line: 72, column: 14, scope: !724, inlinedAt: !450, atomGroup: 23, atomRank: 2)
!726 = !DILocation(line: 72, column: 21, scope: !724, inlinedAt: !450, atomGroup: 23, atomRank: 1)
!727 = !DILocation(line: 72, column: 24, scope: !724, inlinedAt: !450)
!728 = !DILocation(line: 72, column: 24, scope: !724, inlinedAt: !450, atomGroup: 24, atomRank: 2)
!729 = !DILocation(line: 72, column: 46, scope: !724, inlinedAt: !450, atomGroup: 24, atomRank: 1)
!730 = !DILocation(line: 72, column: 59, scope: !724, inlinedAt: !450)
!731 = !DILocation(line: 72, column: 49, scope: !724, inlinedAt: !450)
!732 = !DILocation(line: 72, column: 49, scope: !724, inlinedAt: !450, atomGroup: 25, atomRank: 2)
!733 = !DILocation(line: 72, column: 46, scope: !724, inlinedAt: !450, atomGroup: 25, atomRank: 1)
!734 = !DILocation(line: 73, column: 9, scope: !735, inlinedAt: !450)
!735 = distinct !DILexicalBlock(scope: !721, file: !45, line: 73, column: 5)
!736 = !DILocation(line: 73, column: 6, scope: !735, inlinedAt: !450, atomGroup: 30, atomRank: 2)
!737 = !DILocation(line: 73, column: 5, scope: !735, inlinedAt: !450, atomGroup: 30, atomRank: 1)
!738 = !DILocation(line: 73, column: 51, scope: !739, inlinedAt: !450)
!739 = distinct !DILexicalBlock(scope: !735, file: !45, line: 73, column: 40)
!740 = !DILocation(line: 73, column: 56, scope: !739, inlinedAt: !450, atomGroup: 34, atomRank: 2)
!741 = !DILocation(line: 73, column: 46, scope: !739, inlinedAt: !450, atomGroup: 34, atomRank: 1)
!742 = !DILocation(line: 71, column: 37, scope: !722, inlinedAt: !450, atomGroup: 37, atomRank: 2)
!743 = !DILocation(line: 72, column: 8, scope: !721, inlinedAt: !450, atomGroup: 1442, atomRank: 2)
!744 = !DILocation(line: 72, column: 14, scope: !724, inlinedAt: !450, atomGroup: 1443, atomRank: 2)
!745 = !DILocation(line: 72, column: 21, scope: !724, inlinedAt: !450, atomGroup: 1443, atomRank: 1)
!746 = !DILocation(line: 72, column: 24, scope: !724, inlinedAt: !450, atomGroup: 1444, atomRank: 2)
!747 = !DILocation(line: 72, column: 46, scope: !724, inlinedAt: !450, atomGroup: 1444, atomRank: 1)
!748 = !DILocation(line: 72, column: 49, scope: !724, inlinedAt: !450, atomGroup: 1445, atomRank: 2)
!749 = !DILocation(line: 72, column: 46, scope: !724, inlinedAt: !450, atomGroup: 1445, atomRank: 1)
!750 = !DILocation(line: 73, column: 6, scope: !735, inlinedAt: !450, atomGroup: 1446, atomRank: 2)
!751 = !DILocation(line: 73, column: 5, scope: !735, inlinedAt: !450, atomGroup: 1446, atomRank: 1)
!752 = !DILocation(line: 73, column: 40, scope: !739, inlinedAt: !450, atomGroup: 1447, atomRank: 2)
!753 = !DILocation(line: 73, column: 46, scope: !739, inlinedAt: !450, atomGroup: 1447, atomRank: 1)
!754 = !DILocation(line: 73, column: 56, scope: !739, inlinedAt: !450, atomGroup: 1448, atomRank: 2)
!755 = !DILocation(line: 73, column: 46, scope: !739, inlinedAt: !450, atomGroup: 1448, atomRank: 1)
!756 = !DILocation(line: 71, column: 37, scope: !722, inlinedAt: !450, atomGroup: 1449, atomRank: 2)
!757 = !DILocation(line: 72, column: 8, scope: !721, inlinedAt: !450, atomGroup: 1452, atomRank: 2)
!758 = !DILocation(line: 72, column: 14, scope: !724, inlinedAt: !450, atomGroup: 1453, atomRank: 2)
!759 = !DILocation(line: 72, column: 21, scope: !724, inlinedAt: !450, atomGroup: 1453, atomRank: 1)
!760 = !DILocation(line: 72, column: 24, scope: !724, inlinedAt: !450, atomGroup: 1454, atomRank: 2)
!761 = !DILocation(line: 72, column: 46, scope: !724, inlinedAt: !450, atomGroup: 1454, atomRank: 1)
!762 = !DILocation(line: 72, column: 49, scope: !724, inlinedAt: !450, atomGroup: 1455, atomRank: 2)
!763 = !DILocation(line: 72, column: 46, scope: !724, inlinedAt: !450, atomGroup: 1455, atomRank: 1)
!764 = !DILocation(line: 73, column: 6, scope: !735, inlinedAt: !450, atomGroup: 1456, atomRank: 2)
!765 = !DILocation(line: 73, column: 5, scope: !735, inlinedAt: !450, atomGroup: 1456, atomRank: 1)
!766 = !DILocation(line: 73, column: 40, scope: !739, inlinedAt: !450, atomGroup: 1457, atomRank: 2)
!767 = !DILocation(line: 73, column: 46, scope: !739, inlinedAt: !450, atomGroup: 1457, atomRank: 1)
!768 = !DILocation(line: 73, column: 56, scope: !739, inlinedAt: !450, atomGroup: 1458, atomRank: 2)
!769 = !DILocation(line: 73, column: 46, scope: !739, inlinedAt: !450, atomGroup: 1458, atomRank: 1)
!770 = !DILocation(line: 71, column: 37, scope: !722, inlinedAt: !450, atomGroup: 1459, atomRank: 2)
!771 = !DILocation(line: 72, column: 8, scope: !721, inlinedAt: !450, atomGroup: 1462, atomRank: 2)
!772 = !DILocation(line: 72, column: 14, scope: !724, inlinedAt: !450, atomGroup: 1463, atomRank: 2)
!773 = !DILocation(line: 72, column: 21, scope: !724, inlinedAt: !450, atomGroup: 1463, atomRank: 1)
!774 = !DILocation(line: 72, column: 24, scope: !724, inlinedAt: !450, atomGroup: 1464, atomRank: 2)
!775 = !DILocation(line: 72, column: 46, scope: !724, inlinedAt: !450, atomGroup: 1464, atomRank: 1)
!776 = !DILocation(line: 72, column: 49, scope: !724, inlinedAt: !450, atomGroup: 1465, atomRank: 2)
!777 = !DILocation(line: 72, column: 46, scope: !724, inlinedAt: !450, atomGroup: 1465, atomRank: 1)
!778 = !DILocation(line: 73, column: 6, scope: !735, inlinedAt: !450, atomGroup: 1466, atomRank: 2)
!779 = !DILocation(line: 73, column: 5, scope: !735, inlinedAt: !450, atomGroup: 1466, atomRank: 1)
!780 = !DILocation(line: 73, column: 40, scope: !739, inlinedAt: !450, atomGroup: 1467, atomRank: 2)
!781 = !DILocation(line: 73, column: 46, scope: !739, inlinedAt: !450, atomGroup: 1467, atomRank: 1)
!782 = !DILocation(line: 73, column: 56, scope: !739, inlinedAt: !450, atomGroup: 1468, atomRank: 2)
!783 = !DILocation(line: 73, column: 46, scope: !739, inlinedAt: !450, atomGroup: 1468, atomRank: 1)
!784 = !DILocation(line: 74, column: 11, scope: !406, inlinedAt: !450)
!785 = !DILocation(line: 74, column: 11, scope: !406, inlinedAt: !450, atomGroup: 39, atomRank: 2)
!786 = !DILocation(line: 74, column: 11, scope: !406, inlinedAt: !450, atomGroup: 39, atomRank: 1)
!787 = !DILocation(line: 0, scope: !470, inlinedAt: !788)
!788 = distinct !DILocation(line: 74, column: 16, scope: !406, inlinedAt: !450)
!789 = !DILocation(line: 300, column: 80, scope: !470, inlinedAt: !788, atomGroup: 1, atomRank: 2)
!790 = !DILocation(line: 75, column: 11, scope: !791, inlinedAt: !450)
!791 = distinct !DILexicalBlock(scope: !406, file: !45, line: 75, column: 5)
!792 = !DILocation(line: 75, column: 5, scope: !791, inlinedAt: !450, atomGroup: 41, atomRank: 2)
!793 = !DILocation(line: 75, column: 5, scope: !791, inlinedAt: !450, atomGroup: 41, atomRank: 1)
!794 = !DILocation(line: 75, column: 30, scope: !795, inlinedAt: !450)
!795 = distinct !DILexicalBlock(scope: !791, file: !45, line: 75, column: 18)
!796 = !DILocation(line: 75, column: 19, scope: !795, inlinedAt: !450)
!797 = !DILocalVariable(name: "t", arg: 1, scope: !798, file: !8, line: 299, type: !5)
!798 = distinct !DISubprogram(name: "TD_RemeshBox", scope: !8, file: !8, line: 299, type: !799, scopeLine: 299, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !801, keyInstructions: true)
!799 = !DISubroutineType(types: !800)
!800 = !{!12, !5, !142, !142, !409, !128}
!801 = !{!797, !802, !803, !804, !805}
!802 = !DILocalVariable(name: "v", arg: 2, scope: !798, file: !8, line: 299, type: !142)
!803 = !DILocalVariable(name: "box", arg: 3, scope: !798, file: !8, line: 299, type: !142)
!804 = !DILocalVariable(name: "cb", arg: 4, scope: !798, file: !8, line: 299, type: !409)
!805 = !DILocalVariable(name: "user", arg: 5, scope: !798, file: !8, line: 299, type: !128)
!806 = !DILocation(line: 0, scope: !798, inlinedAt: !807)
!807 = distinct !DILocation(line: 75, column: 40, scope: !795, inlinedAt: !450)
!808 = !DILocation(line: 299, column: 99, scope: !798, inlinedAt: !807, atomGroup: 1, atomRank: 2)
!809 = !DILocation(line: 75, column: 33, scope: !795, inlinedAt: !450, atomGroup: 42, atomRank: 1)
!810 = !DILocation(line: 76, column: 6, scope: !811, inlinedAt: !450, atomGroup: 43, atomRank: 2)
!811 = distinct !DILexicalBlock(scope: !406, file: !45, line: 76, column: 5)
!812 = !DILocation(line: 76, column: 5, scope: !811, inlinedAt: !450, atomGroup: 43, atomRank: 1)
!813 = !DILocation(line: 76, column: 9, scope: !814, inlinedAt: !450)
!814 = distinct !DILexicalBlock(scope: !811, file: !45, line: 76, column: 8)
!815 = !DILocation(line: 76, column: 23, scope: !814, inlinedAt: !450, atomGroup: 44, atomRank: 1)
!816 = !DILocation(line: 77, column: 45, scope: !406, inlinedAt: !450)
!817 = !DILocation(line: 77, column: 15, scope: !406, inlinedAt: !450, atomGroup: 45, atomRank: 2)
!818 = !DILocation(line: 77, column: 51, scope: !819, inlinedAt: !450, atomGroup: 46, atomRank: 2)
!819 = distinct !DILexicalBlock(scope: !406, file: !45, line: 77, column: 51)
!820 = !DILocation(line: 77, column: 51, scope: !819, inlinedAt: !450, atomGroup: 46, atomRank: 1)
!821 = !DILocation(line: 77, column: 83, scope: !819, inlinedAt: !450)
!822 = !DILocation(line: 77, column: 93, scope: !819, inlinedAt: !450)
!823 = !DILocation(line: 77, column: 103, scope: !819, inlinedAt: !450, atomGroup: 47, atomRank: 2)
!824 = !DILocation(line: 77, column: 64, scope: !819, inlinedAt: !450)
!825 = !DILocation(line: 78, column: 8, scope: !406, inlinedAt: !450)
!826 = !DILocation(line: 78, column: 8, scope: !406, inlinedAt: !450, atomGroup: 48, atomRank: 2)
!827 = !DILocation(line: 78, column: 27, scope: !406, inlinedAt: !450)
!828 = !DILocation(line: 78, column: 22, scope: !406, inlinedAt: !450)
!829 = !DILocation(line: 78, column: 22, scope: !406, inlinedAt: !450, atomGroup: 49, atomRank: 2)
!830 = !DILocation(line: 78, column: 22, scope: !406, inlinedAt: !450, atomGroup: 49, atomRank: 1)
!831 = !DILocation(line: 78, column: 41, scope: !406, inlinedAt: !450)
!832 = !DILocation(line: 78, column: 33, scope: !406, inlinedAt: !450)
!833 = !DILocation(line: 78, column: 52, scope: !406, inlinedAt: !450)
!834 = !DILocation(line: 78, column: 44, scope: !406, inlinedAt: !450)
!835 = !DILocation(line: 78, column: 60, scope: !406, inlinedAt: !450)
!836 = !DILocation(line: 79, column: 11, scope: !406, inlinedAt: !450)
!837 = !DILocation(line: 79, column: 23, scope: !406, inlinedAt: !450)
!838 = !DILocation(line: 79, column: 26, scope: !406, inlinedAt: !450)
!839 = !DILocation(line: 79, column: 16, scope: !406, inlinedAt: !450)
!840 = !DILocation(line: 79, column: 31, scope: !406, inlinedAt: !450)
!841 = !DILocation(line: 79, column: 43, scope: !406, inlinedAt: !450, atomGroup: 1434, atomRank: 1)
!842 = !DILocation(line: 79, column: 2, scope: !406, inlinedAt: !450, atomGroup: 1435, atomRank: 1)
!843 = !DILocation(line: 0, scope: !434, inlinedAt: !450)
!844 = !DILocation(line: 79, column: 99, scope: !845, inlinedAt: !450, atomGroup: 1433, atomRank: 1)
!845 = distinct !DILexicalBlock(scope: !434, file: !45, line: 79, column: 99)
!846 = !DILocation(line: 79, column: 122, scope: !847, inlinedAt: !450)
!847 = distinct !DILexicalBlock(scope: !848, file: !45, line: 79, column: 122)
!848 = distinct !DILexicalBlock(scope: !845, file: !45, line: 79, column: 99)
!849 = !DILocation(line: 79, column: 130, scope: !847, inlinedAt: !450)
!850 = !DILocation(line: 79, column: 122, scope: !847, inlinedAt: !450, atomGroup: 57, atomRank: 2)
!851 = !DILocation(line: 79, column: 134, scope: !847, inlinedAt: !450, atomGroup: 57, atomRank: 1)
!852 = !DILocation(line: 79, column: 144, scope: !847, inlinedAt: !450)
!853 = !DILocation(line: 79, column: 149, scope: !847, inlinedAt: !450, atomGroup: 58, atomRank: 2)
!854 = !DILocation(line: 79, column: 134, scope: !847, inlinedAt: !450, atomGroup: 58, atomRank: 1)
!855 = !DILocation(line: 79, scope: !434, inlinedAt: !450, atomGroup: 52, atomRank: 1)
!856 = !DILocation(line: 79, scope: !434, inlinedAt: !450, atomGroup: 53, atomRank: 1)
!857 = !DILocation(line: 79, column: 116, scope: !848, inlinedAt: !450, atomGroup: 61, atomRank: 2)
!858 = !DILocation(line: 79, column: 122, scope: !847, inlinedAt: !450, atomGroup: 1556, atomRank: 2)
!859 = !DILocation(line: 79, column: 134, scope: !847, inlinedAt: !450, atomGroup: 1556, atomRank: 1)
!860 = !DILocation(line: 79, column: 149, scope: !847, inlinedAt: !450, atomGroup: 1557, atomRank: 2)
!861 = !DILocation(line: 79, column: 134, scope: !847, inlinedAt: !450, atomGroup: 1557, atomRank: 1)
!862 = !DILocation(line: 79, scope: !434, inlinedAt: !450, atomGroup: 1558, atomRank: 1)
!863 = !DILocation(line: 79, scope: !434, inlinedAt: !450, atomGroup: 1559, atomRank: 1)
!864 = !DILocation(line: 79, column: 116, scope: !848, inlinedAt: !450, atomGroup: 1560, atomRank: 2)
!865 = !DILocation(line: 79, column: 108, scope: !848, inlinedAt: !450, atomGroup: 1561, atomRank: 1)
!866 = !DILocation(line: 79, column: 99, scope: !845, inlinedAt: !450, atomGroup: 1562, atomRank: 1)
!867 = distinct !{!867, !868, !869}
!868 = !DILocation(line: 79, column: 99, scope: !845, inlinedAt: !450)
!869 = !DILocation(line: 79, column: 186, scope: !845, inlinedAt: !450)
!870 = !DILocation(line: 79, column: 196, scope: !871, inlinedAt: !450, atomGroup: 63, atomRank: 2)
!871 = distinct !DILexicalBlock(scope: !434, file: !45, line: 79, column: 190)
!872 = !DILocation(line: 79, column: 196, scope: !871, inlinedAt: !450, atomGroup: 63, atomRank: 1)
!873 = !DILocation(line: 79, column: 220, scope: !434, inlinedAt: !450)
!874 = !DILocation(line: 79, column: 220, scope: !434, inlinedAt: !450, atomGroup: 65, atomRank: 2)
!875 = !DILocation(line: 79, column: 241, scope: !434, inlinedAt: !450)
!876 = !DILocation(line: 79, column: 236, scope: !434, inlinedAt: !450, atomGroup: 66, atomRank: 2)
!877 = !DILocation(line: 79, column: 236, scope: !434, inlinedAt: !450, atomGroup: 66, atomRank: 1)
!878 = !DILocation(line: 79, column: 255, scope: !434, inlinedAt: !450)
!879 = !DILocation(line: 79, column: 247, scope: !434, inlinedAt: !450)
!880 = !DILocation(line: 79, column: 266, scope: !434, inlinedAt: !450)
!881 = !DILocation(line: 79, column: 258, scope: !434, inlinedAt: !450)
!882 = !DILocation(line: 79, column: 274, scope: !434, inlinedAt: !450)
!883 = !DILocation(line: 79, column: 43, scope: !406, inlinedAt: !450, atomGroup: 50, atomRank: 1)
!884 = !DILocation(line: 79, column: 2, scope: !406, inlinedAt: !450, atomGroup: 51, atomRank: 1)
!885 = !DILocation(line: 80, column: 2, scope: !406, inlinedAt: !450)
!886 = !DILocation(line: 80, column: 35, scope: !406, inlinedAt: !450)
!887 = !DILocation(line: 80, column: 25, scope: !406, inlinedAt: !450)
!888 = !DILocation(line: 80, column: 59, scope: !406, inlinedAt: !450, atomGroup: 67, atomRank: 2)
!889 = !DILocation(line: 80, column: 52, scope: !406, inlinedAt: !450, atomGroup: 67, atomRank: 1)
!890 = !DILocation(line: 80, column: 72, scope: !406, inlinedAt: !450, atomGroup: 68, atomRank: 2)
!891 = !DILocation(line: 80, column: 64, scope: !406, inlinedAt: !450)
!892 = !DILocation(line: 80, column: 65, scope: !406, inlinedAt: !450, atomGroup: 68, atomRank: 1)
!893 = !DILocation(line: 80, column: 83, scope: !406, inlinedAt: !450, atomGroup: 69, atomRank: 1)
!894 = !DILocation(line: 80, column: 112, scope: !406, inlinedAt: !450)
!895 = !DILocation(line: 80, column: 115, scope: !406, inlinedAt: !450)
!896 = !DILocation(line: 80, column: 120, scope: !406, inlinedAt: !450, atomGroup: 70, atomRank: 2)
!897 = !DILocation(line: 80, column: 105, scope: !406, inlinedAt: !450, atomGroup: 70, atomRank: 1)
!898 = !DILocation(line: 80, column: 136, scope: !406, inlinedAt: !450)
!899 = !DILocation(line: 80, column: 143, scope: !406, inlinedAt: !450, atomGroup: 71, atomRank: 1)
!900 = !DILocation(line: 80, column: 149, scope: !406, inlinedAt: !450)
!901 = !DILocation(line: 80, column: 153, scope: !406, inlinedAt: !450, atomGroup: 72, atomRank: 1)
!902 = !DILocation(line: 80, column: 165, scope: !406, inlinedAt: !450)
!903 = !DILocation(line: 80, column: 165, scope: !406, inlinedAt: !450, atomGroup: 73, atomRank: 2)
!904 = !DILocation(line: 80, column: 165, scope: !406, inlinedAt: !450, atomGroup: 74, atomRank: 1)
!905 = !DILocation(line: 80, column: 159, scope: !406, inlinedAt: !450)
!906 = !DILocation(line: 80, column: 164, scope: !406, inlinedAt: !450, atomGroup: 73, atomRank: 1)
!907 = !DILocation(line: 80, column: 184, scope: !406, inlinedAt: !450)
!908 = !DILocation(line: 80, column: 184, scope: !406, inlinedAt: !450, atomGroup: 75, atomRank: 2)
!909 = !DILocation(line: 80, column: 184, scope: !406, inlinedAt: !450, atomGroup: 75, atomRank: 1)
!910 = !DILocation(line: 81, column: 1, scope: !406, inlinedAt: !450)
!911 = !DILocation(line: 82, column: 5, scope: !443, inlinedAt: !450, atomGroup: 76, atomRank: 1)
!912 = !DILocation(line: 72, column: 80, scope: !913, inlinedAt: !450)
!913 = distinct !DILexicalBlock(scope: !724, file: !45, line: 72, column: 72)
!914 = !DILocation(line: 72, column: 80, scope: !913, inlinedAt: !450, atomGroup: 26, atomRank: 2)
!915 = !DILocation(line: 72, column: 80, scope: !913, inlinedAt: !450, atomGroup: 26, atomRank: 1)
!916 = !DILocation(line: 72, column: 92, scope: !913, inlinedAt: !450)
!917 = !DILocation(line: 72, column: 92, scope: !913, inlinedAt: !450, atomGroup: 27, atomRank: 2)
!918 = !DILocation(line: 72, column: 92, scope: !913, inlinedAt: !450, atomGroup: 28, atomRank: 1)
!919 = !DILocation(line: 72, column: 86, scope: !913, inlinedAt: !450)
!920 = !DILocation(line: 72, column: 91, scope: !913, inlinedAt: !450, atomGroup: 27, atomRank: 1)
!921 = !DILocation(line: 82, column: 8, scope: !443, inlinedAt: !450)
!922 = !DILocation(line: 82, column: 5, scope: !443, inlinedAt: !450, atomGroup: 76, atomRank: 2)
!923 = !DILocation(line: 83, column: 9, scope: !441, inlinedAt: !450)
!924 = !DILocation(line: 0, scope: !441, inlinedAt: !450)
!925 = !DILocation(line: 83, column: 6, scope: !441, inlinedAt: !450, atomGroup: 77, atomRank: 2)
!926 = !DILocation(line: 83, column: 6, scope: !441, inlinedAt: !450, atomGroup: 77, atomRank: 1)
!927 = !DILocation(line: 0, scope: !440, inlinedAt: !450)
!928 = !DILocation(line: 84, column: 21, scope: !929, inlinedAt: !450, atomGroup: 1438, atomRank: 1)
!929 = distinct !DILexicalBlock(scope: !930, file: !45, line: 84, column: 4)
!930 = distinct !DILexicalBlock(scope: !440, file: !45, line: 84, column: 4)
!931 = !DILocation(line: 84, column: 4, scope: !930, inlinedAt: !450, atomGroup: 1439, atomRank: 1)
!932 = !DILocation(line: 88, column: 18, scope: !447, inlinedAt: !450, atomGroup: 1440, atomRank: 1)
!933 = !DILocation(line: 88, column: 9, scope: !448, inlinedAt: !450, atomGroup: 1441, atomRank: 1)
!934 = !DILocation(line: 85, column: 27, scope: !935, inlinedAt: !450)
!935 = distinct !DILexicalBlock(scope: !936, file: !45, line: 85, column: 8)
!936 = distinct !DILexicalBlock(scope: !929, file: !45, line: 84, column: 37)
!937 = !DILocation(line: 85, column: 45, scope: !935, inlinedAt: !450)
!938 = !DILocation(line: 85, column: 39, scope: !935, inlinedAt: !450)
!939 = !DILocation(line: 85, column: 49, scope: !935, inlinedAt: !450)
!940 = !DILocation(line: 85, column: 33, scope: !935, inlinedAt: !450)
!941 = !DILocalVariable(name: "a", arg: 1, scope: !942, file: !45, line: 62, type: !142)
!942 = distinct !DISubprogram(name: "tcc_bounds_hit", scope: !45, file: !45, line: 62, type: !943, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !945, keyInstructions: true)
!943 = !DISubroutineType(types: !944)
!944 = !{!12, !142, !142}
!945 = !{!941, !946}
!946 = !DILocalVariable(name: "b", arg: 2, scope: !942, file: !45, line: 62, type: !142)
!947 = !DILocation(line: 0, scope: !942, inlinedAt: !948)
!948 = distinct !DILocation(line: 85, column: 9, scope: !935, inlinedAt: !450)
!949 = !DILocation(line: 62, column: 63, scope: !942, inlinedAt: !948)
!950 = !DILocation(line: 62, column: 69, scope: !942, inlinedAt: !948)
!951 = !DILocation(line: 62, column: 67, scope: !942, inlinedAt: !948, atomGroup: 2, atomRank: 2)
!952 = !DILocation(line: 62, column: 73, scope: !942, inlinedAt: !948, atomGroup: 2, atomRank: 1)
!953 = !DILocation(line: 62, column: 75, scope: !942, inlinedAt: !948)
!954 = !DILocation(line: 62, column: 81, scope: !942, inlinedAt: !948)
!955 = !DILocation(line: 62, column: 79, scope: !942, inlinedAt: !948, atomGroup: 3, atomRank: 2)
!956 = !DILocation(line: 62, column: 85, scope: !942, inlinedAt: !948, atomGroup: 3, atomRank: 1)
!957 = !DILocation(line: 62, column: 87, scope: !942, inlinedAt: !948)
!958 = !DILocation(line: 62, column: 93, scope: !942, inlinedAt: !948)
!959 = !DILocation(line: 62, column: 91, scope: !942, inlinedAt: !948, atomGroup: 4, atomRank: 2)
!960 = !DILocation(line: 62, column: 97, scope: !942, inlinedAt: !948, atomGroup: 4, atomRank: 1)
!961 = !DILocation(line: 62, column: 99, scope: !942, inlinedAt: !948)
!962 = !DILocation(line: 62, column: 105, scope: !942, inlinedAt: !948)
!963 = !DILocation(line: 62, column: 103, scope: !942, inlinedAt: !948)
!964 = !DILocation(line: 85, column: 8, scope: !935, inlinedAt: !450, atomGroup: 81, atomRank: 1)
!965 = !DILocation(line: 86, column: 18, scope: !966, inlinedAt: !450, atomGroup: 1436, atomRank: 2)
!966 = distinct !DILexicalBlock(scope: !967, file: !45, line: 86, column: 5)
!967 = distinct !DILexicalBlock(scope: !936, file: !45, line: 86, column: 5)
!968 = !DILocation(line: 86, column: 23, scope: !966, inlinedAt: !450, atomGroup: 1436, atomRank: 1)
!969 = !DILocation(line: 86, column: 5, scope: !967, inlinedAt: !450, atomGroup: 1437, atomRank: 1)
!970 = !DILocation(line: 86, column: 5, scope: !967, inlinedAt: !450)
!971 = !DILocation(line: 86, column: 61, scope: !972, inlinedAt: !450)
!972 = distinct !DILexicalBlock(scope: !966, file: !45, line: 86, column: 43)
!973 = !DILocation(line: 86, column: 69, scope: !972, inlinedAt: !450)
!974 = !DILocation(line: 86, column: 67, scope: !972, inlinedAt: !450)
!975 = !DILocation(line: 0, scope: !942, inlinedAt: !976)
!976 = distinct !DILocation(line: 86, column: 43, scope: !972, inlinedAt: !450)
!977 = !DILocation(line: 62, column: 63, scope: !942, inlinedAt: !976)
!978 = !DILocation(line: 62, column: 69, scope: !942, inlinedAt: !976)
!979 = !DILocation(line: 62, column: 67, scope: !942, inlinedAt: !976, atomGroup: 2, atomRank: 2)
!980 = !DILocation(line: 62, column: 73, scope: !942, inlinedAt: !976, atomGroup: 2, atomRank: 1)
!981 = !DILocation(line: 62, column: 75, scope: !942, inlinedAt: !976)
!982 = !DILocation(line: 62, column: 81, scope: !942, inlinedAt: !976)
!983 = !DILocation(line: 62, column: 79, scope: !942, inlinedAt: !976, atomGroup: 3, atomRank: 2)
!984 = !DILocation(line: 62, column: 85, scope: !942, inlinedAt: !976, atomGroup: 3, atomRank: 1)
!985 = !DILocation(line: 62, column: 87, scope: !942, inlinedAt: !976)
!986 = !DILocation(line: 62, column: 93, scope: !942, inlinedAt: !976)
!987 = !DILocation(line: 62, column: 91, scope: !942, inlinedAt: !976, atomGroup: 4, atomRank: 2)
!988 = !DILocation(line: 62, column: 97, scope: !942, inlinedAt: !976, atomGroup: 4, atomRank: 1)
!989 = !DILocation(line: 62, column: 99, scope: !942, inlinedAt: !976)
!990 = !DILocation(line: 62, column: 105, scope: !942, inlinedAt: !976)
!991 = !DILocation(line: 62, column: 103, scope: !942, inlinedAt: !976)
!992 = !DILocation(line: 86, column: 43, scope: !972, inlinedAt: !450, atomGroup: 86, atomRank: 1)
!993 = !DILocation(line: 86, column: 81, scope: !972, inlinedAt: !450)
!994 = !DILocation(line: 86, column: 84, scope: !972, inlinedAt: !450)
!995 = !DILocation(line: 86, column: 82, scope: !972, inlinedAt: !450)
!996 = !DILocation(line: 86, column: 75, scope: !972, inlinedAt: !450)
!997 = !DILocation(line: 86, column: 22, scope: !966, inlinedAt: !450)
!998 = !DILocation(line: 86, column: 37, scope: !966, inlinedAt: !450, atomGroup: 87, atomRank: 2)
!999 = !DILocation(line: 86, column: 18, scope: !966, inlinedAt: !450, atomGroup: 84, atomRank: 2)
!1000 = !DILocation(line: 86, column: 23, scope: !966, inlinedAt: !450, atomGroup: 84, atomRank: 1)
!1001 = !DILocation(line: 86, column: 5, scope: !967, inlinedAt: !450, atomGroup: 85, atomRank: 1)
!1002 = distinct !{!1002, !970, !1003}
!1003 = !DILocation(line: 86, column: 89, scope: !967, inlinedAt: !450)
!1004 = !DILocation(line: 84, column: 25, scope: !929, inlinedAt: !450)
!1005 = !DILocation(line: 84, column: 32, scope: !929, inlinedAt: !450, atomGroup: 89, atomRank: 2)
!1006 = !DILocation(line: 84, column: 21, scope: !929, inlinedAt: !450, atomGroup: 79, atomRank: 1)
!1007 = !DILocation(line: 84, column: 4, scope: !930, inlinedAt: !450, atomGroup: 80, atomRank: 1)
!1008 = distinct !{!1008, !1009, !1010}
!1009 = !DILocation(line: 84, column: 4, scope: !930, inlinedAt: !450)
!1010 = !DILocation(line: 87, column: 4, scope: !930, inlinedAt: !450)
!1011 = !DILocation(line: 88, column: 51, scope: !446, inlinedAt: !450)
!1012 = !DILocation(line: 88, column: 52, scope: !446, inlinedAt: !450, atomGroup: 94, atomRank: 2)
!1013 = !DILocation(line: 0, scope: !446, inlinedAt: !450)
!1014 = !DILocalVariable(name: "v", arg: 1, scope: !1015, file: !45, line: 24, type: !142)
!1015 = distinct !DISubprogram(name: "tcc_box_hit", scope: !45, file: !45, line: 24, type: !943, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1016, keyInstructions: true)
!1016 = !{!1014, !1017}
!1017 = !DILocalVariable(name: "b", arg: 2, scope: !1015, file: !45, line: 24, type: !142)
!1018 = !DILocation(line: 0, scope: !1015, inlinedAt: !1019)
!1019 = distinct !DILocation(line: 88, column: 61, scope: !1020, inlinedAt: !450)
!1020 = distinct !DILexicalBlock(scope: !446, file: !45, line: 88, column: 61)
!1021 = !DILocation(line: 24, column: 67, scope: !1015, inlinedAt: !1019)
!1022 = !DILocation(line: 24, column: 79, scope: !1015, inlinedAt: !1019)
!1023 = !DILocation(line: 24, column: 85, scope: !1015, inlinedAt: !1019)
!1024 = !DILocation(line: 0, scope: !519, inlinedAt: !1025)
!1025 = distinct !DILocation(line: 24, column: 72, scope: !1015, inlinedAt: !1019)
!1026 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1025, atomGroup: 2, atomRank: 2)
!1027 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1025, atomGroup: 2, atomRank: 1)
!1028 = !DILocation(line: 0, scope: !519, inlinedAt: !1029)
!1029 = distinct !DILocation(line: 24, column: 60, scope: !1015, inlinedAt: !1019)
!1030 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1029, atomGroup: 2, atomRank: 2)
!1031 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1029, atomGroup: 2, atomRank: 1)
!1032 = !DILocation(line: 24, column: 94, scope: !1015, inlinedAt: !1019)
!1033 = !DILocation(line: 24, column: 92, scope: !1015, inlinedAt: !1019, atomGroup: 2, atomRank: 2)
!1034 = !DILocation(line: 24, column: 98, scope: !1015, inlinedAt: !1019, atomGroup: 2, atomRank: 1)
!1035 = !DILocation(line: 0, scope: !533, inlinedAt: !1036)
!1036 = distinct !DILocation(line: 24, column: 112, scope: !1015, inlinedAt: !1019)
!1037 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1036, atomGroup: 2, atomRank: 2)
!1038 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1036, atomGroup: 2, atomRank: 1)
!1039 = !DILocation(line: 0, scope: !533, inlinedAt: !1040)
!1040 = distinct !DILocation(line: 24, column: 100, scope: !1015, inlinedAt: !1019)
!1041 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1040, atomGroup: 2, atomRank: 2)
!1042 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1040, atomGroup: 2, atomRank: 1)
!1043 = !DILocation(line: 24, column: 134, scope: !1015, inlinedAt: !1019)
!1044 = !DILocation(line: 24, column: 132, scope: !1015, inlinedAt: !1019, atomGroup: 3, atomRank: 2)
!1045 = !DILocation(line: 24, column: 138, scope: !1015, inlinedAt: !1019, atomGroup: 3, atomRank: 1)
!1046 = !DILocation(line: 24, column: 147, scope: !1015, inlinedAt: !1019)
!1047 = !DILocation(line: 24, column: 159, scope: !1015, inlinedAt: !1019)
!1048 = !DILocation(line: 24, column: 165, scope: !1015, inlinedAt: !1019)
!1049 = !DILocation(line: 0, scope: !519, inlinedAt: !1050)
!1050 = distinct !DILocation(line: 24, column: 152, scope: !1015, inlinedAt: !1019)
!1051 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1050, atomGroup: 2, atomRank: 2)
!1052 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1050, atomGroup: 2, atomRank: 1)
!1053 = !DILocation(line: 0, scope: !519, inlinedAt: !1054)
!1054 = distinct !DILocation(line: 24, column: 140, scope: !1015, inlinedAt: !1019)
!1055 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1054, atomGroup: 2, atomRank: 2)
!1056 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1054, atomGroup: 2, atomRank: 1)
!1057 = !DILocation(line: 24, column: 174, scope: !1015, inlinedAt: !1019)
!1058 = !DILocation(line: 24, column: 172, scope: !1015, inlinedAt: !1019, atomGroup: 4, atomRank: 2)
!1059 = !DILocation(line: 24, column: 178, scope: !1015, inlinedAt: !1019, atomGroup: 4, atomRank: 1)
!1060 = !DILocation(line: 0, scope: !533, inlinedAt: !1061)
!1061 = distinct !DILocation(line: 24, column: 192, scope: !1015, inlinedAt: !1019)
!1062 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1061, atomGroup: 2, atomRank: 2)
!1063 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1061, atomGroup: 2, atomRank: 1)
!1064 = !DILocation(line: 0, scope: !533, inlinedAt: !1065)
!1065 = distinct !DILocation(line: 24, column: 180, scope: !1015, inlinedAt: !1019)
!1066 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1065, atomGroup: 2, atomRank: 2)
!1067 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1065, atomGroup: 2, atomRank: 1)
!1068 = !DILocation(line: 24, column: 214, scope: !1015, inlinedAt: !1019)
!1069 = !DILocation(line: 24, column: 212, scope: !1015, inlinedAt: !1019)
!1070 = !DILocation(line: 88, column: 61, scope: !1020, inlinedAt: !450, atomGroup: 95, atomRank: 1)
!1071 = !DILocation(line: 88, column: 78, scope: !1020, inlinedAt: !450)
!1072 = !DILocation(line: 88, column: 27, scope: !447, inlinedAt: !450)
!1073 = !DILocation(line: 88, column: 30, scope: !447, inlinedAt: !450, atomGroup: 96, atomRank: 2)
!1074 = !DILocation(line: 88, column: 18, scope: !447, inlinedAt: !450, atomGroup: 92, atomRank: 1)
!1075 = !DILocation(line: 88, column: 9, scope: !448, inlinedAt: !450, atomGroup: 93, atomRank: 1)
!1076 = distinct !{!1076, !1077, !1078}
!1077 = !DILocation(line: 88, column: 9, scope: !448, inlinedAt: !450)
!1078 = !DILocation(line: 88, column: 86, scope: !448, inlinedAt: !450)
!1079 = !DILocation(line: 89, column: 13, scope: !406, inlinedAt: !450, atomGroup: 98, atomRank: 2)
!1080 = !DILocation(line: 89, column: 3, scope: !406, inlinedAt: !450, atomGroup: 98, atomRank: 1)
!1081 = !DILocation(line: 90, column: 1, scope: !406, inlinedAt: !450)
!1082 = !DILocation(line: 0, scope: !403)
!1083 = !DILocation(line: 100, column: 3, scope: !403, atomGroup: 3, atomRank: 1)
!1084 = distinct !DISubprogram(name: "Port_TerrainProfInfo", scope: !40, file: !40, line: 102, type: !1085, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1087, keyInstructions: true)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{!12, !12}
!1087 = !{!1088}
!1088 = !DILocalVariable(name: "which", arg: 1, scope: !1084, file: !40, line: 102, type: !12)
!1089 = !DILocation(line: 0, scope: !1084)
!1090 = !DILocation(line: 103, column: 10, scope: !1091, atomGroup: 1, atomRank: 1)
!1091 = distinct !DILexicalBlock(scope: !1084, file: !40, line: 103, column: 5)
!1092 = !DILocation(line: 103, column: 43, scope: !1091, atomGroup: 2, atomRank: 2)
!1093 = !DILocation(line: 103, column: 14, scope: !1091, atomGroup: 2, atomRank: 1)
!1094 = !DILocation(line: 104, column: 43, scope: !1095, atomGroup: 4, atomRank: 2)
!1095 = distinct !DILexicalBlock(scope: !1084, file: !40, line: 104, column: 5)
!1096 = !DILocation(line: 104, column: 14, scope: !1095, atomGroup: 4, atomRank: 1)
!1097 = !DILocation(line: 105, column: 43, scope: !1098, atomGroup: 6, atomRank: 2)
!1098 = distinct !DILexicalBlock(scope: !1084, file: !40, line: 105, column: 5)
!1099 = !DILocation(line: 105, column: 14, scope: !1098, atomGroup: 6, atomRank: 1)
!1100 = !DILocation(line: 106, column: 9, scope: !1084, atomGroup: 7, atomRank: 2)
!1101 = !DILocation(line: 106, column: 2, scope: !1084, atomGroup: 7, atomRank: 1)
!1102 = !DILocation(line: 107, column: 1, scope: !1084, atomGroup: 8, atomRank: 1)
!1103 = !DISubprogram(name: "Port_TerrainProfInfoLegacy", scope: !40, file: !40, line: 55, type: !1085, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1104 = distinct !DISubprogram(name: "Port_TerrainRayReject", scope: !40, file: !40, line: 126, type: !1105, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1107, keyInstructions: true)
!1105 = !DISubroutineType(types: !1106)
!1106 = !{!12, !126, !126, !126}
!1107 = !{!1108, !1109, !1110, !1111, !1112, !1113, !1114, !1116, !1117, !1118, !1119, !1120, !1121, !1122, !1123, !1124, !1125, !1126, !1127, !1128, !1129, !1130, !1134, !1135, !1139, !1140, !1141, !1142, !1143}
!1108 = !DILocalVariable(name: "vertices", arg: 1, scope: !1104, file: !40, line: 126, type: !126)
!1109 = !DILocalVariable(name: "segment", arg: 2, scope: !1104, file: !40, line: 126, type: !126)
!1110 = !DILocalVariable(name: "bounds", arg: 3, scope: !1104, file: !40, line: 126, type: !126)
!1111 = !DILocalVariable(name: "v", scope: !1104, file: !40, line: 127, type: !142)
!1112 = !DILocalVariable(name: "s", scope: !1104, file: !40, line: 127, type: !142)
!1113 = !DILocalVariable(name: "b", scope: !1104, file: !40, line: 127, type: !142)
!1114 = !DILocalVariable(name: "e1", scope: !1104, file: !40, line: 127, type: !1115)
!1115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 192, elements: !89)
!1116 = !DILocalVariable(name: "e2", scope: !1104, file: !40, line: 127, type: !1115)
!1117 = !DILocalVariable(name: "n", scope: !1104, file: !40, line: 127, type: !1115)
!1118 = !DILocalVariable(name: "d", scope: !1104, file: !40, line: 127, type: !1115)
!1119 = !DILocalVariable(name: "scale", scope: !1104, file: !40, line: 127, type: !36)
!1120 = !DILocalVariable(name: "e12", scope: !1104, file: !40, line: 127, type: !36)
!1121 = !DILocalVariable(name: "e22", scope: !1104, file: !40, line: 127, type: !36)
!1122 = !DILocalVariable(name: "d2", scope: !1104, file: !40, line: 127, type: !36)
!1123 = !DILocalVariable(name: "det", scope: !1104, file: !40, line: 127, type: !36)
!1124 = !DILocalVariable(name: "denom", scope: !1104, file: !40, line: 127, type: !36)
!1125 = !DILocalVariable(name: "pad", scope: !1104, file: !40, line: 127, type: !36)
!1126 = !DILocalVariable(name: "loT", scope: !1104, file: !40, line: 127, type: !36)
!1127 = !DILocalVariable(name: "hiT", scope: !1104, file: !40, line: 127, type: !36)
!1128 = !DILocalVariable(name: "i", scope: !1104, file: !40, line: 127, type: !12)
!1129 = !DILocalVariable(name: "j", scope: !1104, file: !40, line: 127, type: !12)
!1130 = !DILocalVariable(name: "aa", scope: !1131, file: !40, line: 133, type: !36)
!1131 = distinct !DILexicalBlock(scope: !1132, file: !40, line: 132, column: 18)
!1132 = distinct !DILexicalBlock(scope: !1133, file: !40, line: 132, column: 2)
!1133 = distinct !DILexicalBlock(scope: !1104, file: !40, line: 132, column: 2)
!1134 = !DILocalVariable(name: "bb", scope: !1131, file: !40, line: 133, type: !36)
!1135 = !DILocalVariable(name: "lo", scope: !1136, file: !40, line: 146, type: !36)
!1136 = distinct !DILexicalBlock(scope: !1137, file: !40, line: 145, column: 18)
!1137 = distinct !DILexicalBlock(scope: !1138, file: !40, line: 145, column: 2)
!1138 = distinct !DILexicalBlock(scope: !1104, file: !40, line: 145, column: 2)
!1139 = !DILocalVariable(name: "hi", scope: !1136, file: !40, line: 146, type: !36)
!1140 = !DILocalVariable(name: "aa", scope: !1136, file: !40, line: 146, type: !36)
!1141 = !DILocalVariable(name: "ta", scope: !1136, file: !40, line: 146, type: !36)
!1142 = !DILocalVariable(name: "tb", scope: !1136, file: !40, line: 146, type: !36)
!1143 = !DILocalVariable(name: "tmp", scope: !1144, file: !40, line: 148, type: !36)
!1144 = distinct !DILexicalBlock(scope: !1145, file: !40, line: 148, column: 44)
!1145 = distinct !DILexicalBlock(scope: !1136, file: !40, line: 148, column: 38)
!1146 = distinct !DIAssignID()
!1147 = !DILocation(line: 0, scope: !1104)
!1148 = distinct !DIAssignID()
!1149 = distinct !DIAssignID()
!1150 = !DILocation(line: 127, column: 46, scope: !1104)
!1151 = !DILocation(line: 131, column: 5, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !1104, file: !40, line: 131, column: 5)
!1153 = !DILocation(line: 131, column: 9, scope: !1152, atomGroup: 11, atomRank: 2)
!1154 = !DILocation(line: 131, column: 24, scope: !1152, atomGroup: 11, atomRank: 1)
!1155 = !DILocation(line: 131, column: 26, scope: !1152)
!1156 = !DILocation(line: 131, column: 30, scope: !1152, atomGroup: 12, atomRank: 2)
!1157 = !DILocation(line: 131, column: 24, scope: !1152, atomGroup: 12, atomRank: 1)
!1158 = !DILocation(line: 133, column: 13, scope: !1131)
!1159 = !DILocation(line: 133, column: 13, scope: !1131, atomGroup: 17, atomRank: 3)
!1160 = !DILocation(line: 133, column: 13, scope: !1131, atomGroup: 17, atomRank: 2)
!1161 = !DILocation(line: 0, scope: !1131)
!1162 = !DILocation(line: 133, column: 21, scope: !1131)
!1163 = !DILocation(line: 133, column: 21, scope: !1131, atomGroup: 18, atomRank: 3)
!1164 = !DILocation(line: 133, column: 21, scope: !1131, atomGroup: 18, atomRank: 2)
!1165 = !DILocation(line: 134, column: 89, scope: !1166)
!1166 = distinct !DILexicalBlock(scope: !1131, file: !40, line: 134, column: 6)
!1167 = !DILocation(line: 134, column: 333, scope: !1166)
!1168 = !DILocation(line: 134, column: 343, scope: !1166, atomGroup: 19, atomRank: 2)
!1169 = !DILocation(line: 134, column: 348, scope: !1166, atomGroup: 19, atomRank: 1)
!1170 = !DILocation(line: 134, column: 433, scope: !1166)
!1171 = !DILocation(line: 134, column: 677, scope: !1166)
!1172 = !DILocation(line: 134, column: 687, scope: !1166, atomGroup: 20, atomRank: 2)
!1173 = !DILocation(line: 134, column: 692, scope: !1166, atomGroup: 20, atomRank: 1)
!1174 = !DILocation(line: 134, column: 694, scope: !1166)
!1175 = !DILocation(line: 134, column: 702, scope: !1166, atomGroup: 21, atomRank: 2)
!1176 = !DILocation(line: 134, column: 723, scope: !1166, atomGroup: 21, atomRank: 1)
!1177 = !DILocation(line: 134, column: 725, scope: !1166)
!1178 = !DILocation(line: 134, column: 733, scope: !1166, atomGroup: 22, atomRank: 2)
!1179 = !DILocation(line: 134, column: 723, scope: !1166, atomGroup: 22, atomRank: 1)
!1180 = !DILocation(line: 135, column: 6, scope: !1181)
!1181 = distinct !DILexicalBlock(scope: !1131, file: !40, line: 135, column: 6)
!1182 = !DILocation(line: 135, column: 14, scope: !1181, atomGroup: 24, atomRank: 2)
!1183 = !DILocation(line: 135, column: 14, scope: !1181, atomGroup: 24, atomRank: 1)
!1184 = !DILocation(line: 135, column: 27, scope: !1181, atomGroup: 25, atomRank: 2)
!1185 = !DILocation(line: 135, column: 21, scope: !1181)
!1186 = !DILocation(line: 135, column: 39, scope: !1187)
!1187 = distinct !DILexicalBlock(scope: !1131, file: !40, line: 135, column: 39)
!1188 = !DILocation(line: 135, column: 47, scope: !1187, atomGroup: 26, atomRank: 2)
!1189 = !DILocation(line: 135, column: 47, scope: !1187, atomGroup: 26, atomRank: 1)
!1190 = !DILocation(line: 135, column: 60, scope: !1187, atomGroup: 27, atomRank: 2)
!1191 = !DILocation(line: 135, column: 54, scope: !1187)
!1192 = !DILocation(line: 135, scope: !1131, atomGroup: 25, atomRank: 1)
!1193 = !DILocation(line: 136, column: 206, scope: !1194)
!1194 = distinct !DILexicalBlock(scope: !1131, file: !40, line: 136, column: 6)
!1195 = !DILocation(line: 136, column: 192, scope: !1194)
!1196 = !DILocation(line: 136, column: 345, scope: !1194)
!1197 = !DILocation(line: 136, column: 355, scope: !1194, atomGroup: 28, atomRank: 2)
!1198 = !DILocation(line: 136, column: 360, scope: !1194, atomGroup: 28, atomRank: 1)
!1199 = !DILocation(line: 136, column: 568, scope: !1194)
!1200 = !DILocation(line: 136, column: 554, scope: !1194)
!1201 = !DILocation(line: 136, column: 713, scope: !1194)
!1202 = !DILocation(line: 136, column: 723, scope: !1194, atomGroup: 29, atomRank: 2)
!1203 = !DILocation(line: 136, column: 728, scope: !1194, atomGroup: 29, atomRank: 1)
!1204 = !DILocation(line: 136, column: 730, scope: !1194)
!1205 = !DILocation(line: 136, column: 735, scope: !1194)
!1206 = !DILocation(line: 136, column: 734, scope: !1194, atomGroup: 30, atomRank: 2)
!1207 = !DILocation(line: 136, column: 741, scope: !1194, atomGroup: 30, atomRank: 1)
!1208 = !DILocation(line: 136, column: 748, scope: !1194)
!1209 = !DILocation(line: 136, column: 743, scope: !1194)
!1210 = !DILocation(line: 136, column: 753, scope: !1194, atomGroup: 31, atomRank: 2)
!1211 = !DILocation(line: 136, column: 774, scope: !1194, atomGroup: 31, atomRank: 1)
!1212 = !DILocation(line: 136, column: 781, scope: !1194)
!1213 = !DILocation(line: 136, column: 776, scope: !1194)
!1214 = !DILocation(line: 136, column: 788, scope: !1194, atomGroup: 32, atomRank: 2)
!1215 = !DILocation(line: 136, column: 774, scope: !1194, atomGroup: 32, atomRank: 1)
!1216 = !DILocation(line: 137, column: 11, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1131, file: !40, line: 137, column: 6)
!1218 = !DILocation(line: 137, column: 6, scope: !1217)
!1219 = !DILocation(line: 137, column: 16, scope: !1217, atomGroup: 34, atomRank: 2)
!1220 = !DILocation(line: 137, column: 16, scope: !1217, atomGroup: 34, atomRank: 1)
!1221 = !DILocation(line: 137, column: 34, scope: !1217)
!1222 = !DILocation(line: 137, column: 29, scope: !1217, atomGroup: 35, atomRank: 2)
!1223 = !DILocation(line: 137, column: 23, scope: !1217)
!1224 = !DILocation(line: 137, column: 48, scope: !1225)
!1225 = distinct !DILexicalBlock(scope: !1131, file: !40, line: 137, column: 43)
!1226 = !DILocation(line: 137, column: 43, scope: !1225)
!1227 = !DILocation(line: 137, column: 55, scope: !1225, atomGroup: 36, atomRank: 2)
!1228 = !DILocation(line: 137, column: 55, scope: !1225, atomGroup: 36, atomRank: 1)
!1229 = !DILocation(line: 137, column: 73, scope: !1225)
!1230 = !DILocation(line: 137, column: 68, scope: !1225, atomGroup: 37, atomRank: 2)
!1231 = !DILocation(line: 137, column: 62, scope: !1225)
!1232 = !DILocation(line: 137, scope: !1131, atomGroup: 35, atomRank: 1)
!1233 = !DILocation(line: 138, column: 237, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !1235, file: !40, line: 138, column: 22)
!1235 = distinct !DILexicalBlock(scope: !1236, file: !40, line: 138, column: 3)
!1236 = distinct !DILexicalBlock(scope: !1131, file: !40, line: 138, column: 3)
!1237 = !DILocation(line: 138, column: 223, scope: !1234)
!1238 = !DILocation(line: 138, column: 391, scope: !1234)
!1239 = !DILocation(line: 138, column: 401, scope: !1234, atomGroup: 41, atomRank: 2)
!1240 = !DILocation(line: 138, column: 406, scope: !1234, atomGroup: 41, atomRank: 1)
!1241 = !DILocation(line: 138, column: 401, scope: !1234, atomGroup: 1480, atomRank: 2)
!1242 = !DILocation(line: 138, column: 406, scope: !1234, atomGroup: 1480, atomRank: 1)
!1243 = !DILocation(line: 138, column: 413, scope: !1234)
!1244 = !DILocation(line: 138, column: 408, scope: !1234)
!1245 = !DILocation(line: 138, column: 423, scope: !1234, atomGroup: 1481, atomRank: 2)
!1246 = !DILocation(line: 138, column: 406, scope: !1234, atomGroup: 1481, atomRank: 1)
!1247 = !DILocation(line: 138, column: 401, scope: !1234, atomGroup: 1485, atomRank: 2)
!1248 = !DILocation(line: 138, column: 406, scope: !1234, atomGroup: 1485, atomRank: 1)
!1249 = !DILocation(line: 138, column: 423, scope: !1234, atomGroup: 1486, atomRank: 2)
!1250 = !DILocation(line: 138, column: 406, scope: !1234, atomGroup: 1486, atomRank: 1)
!1251 = !DILocation(line: 139, column: 17, scope: !1131)
!1252 = !DILocation(line: 139, column: 9, scope: !1131)
!1253 = !DILocation(line: 139, column: 25, scope: !1131)
!1254 = !DILocation(line: 139, column: 24, scope: !1131, atomGroup: 46, atomRank: 2)
!1255 = !DILocation(line: 139, column: 3, scope: !1131)
!1256 = !DILocation(line: 139, column: 8, scope: !1131, atomGroup: 46, atomRank: 1)
!1257 = !DILocation(line: 139, column: 44, scope: !1131)
!1258 = !DILocation(line: 139, column: 36, scope: !1131)
!1259 = !DILocation(line: 139, column: 51, scope: !1131, atomGroup: 47, atomRank: 2)
!1260 = !DILocation(line: 139, column: 30, scope: !1131)
!1261 = !DILocation(line: 139, column: 35, scope: !1131, atomGroup: 47, atomRank: 1)
!1262 = !DILocation(line: 139, column: 64, scope: !1131, atomGroup: 48, atomRank: 2)
!1263 = !DILocation(line: 139, column: 57, scope: !1131)
!1264 = !DILocation(line: 139, column: 61, scope: !1131, atomGroup: 48, atomRank: 1)
!1265 = !DILocation(line: 139, column: 78, scope: !1131)
!1266 = !DILocation(line: 139, column: 71, scope: !1131, atomGroup: 49, atomRank: 2)
!1267 = !DILocation(line: 139, column: 95, scope: !1131)
!1268 = !DILocation(line: 139, column: 88, scope: !1131, atomGroup: 50, atomRank: 2)
!1269 = !DILocation(line: 139, column: 110, scope: !1131)
!1270 = !DILocation(line: 139, column: 104, scope: !1131, atomGroup: 51, atomRank: 2)
!1271 = !DILocation(line: 132, column: 15, scope: !1132, atomGroup: 52, atomRank: 2)
!1272 = !DILocation(line: 132, column: 11, scope: !1132, atomGroup: 15, atomRank: 1)
!1273 = !DILocation(line: 132, column: 2, scope: !1133, atomGroup: 16, atomRank: 1)
!1274 = distinct !{!1274, !1275, !1276}
!1275 = !DILocation(line: 132, column: 2, scope: !1133)
!1276 = !DILocation(line: 140, column: 2, scope: !1133)
!1277 = !DILocation(line: 138, column: 423, scope: !1234, atomGroup: 42, atomRank: 2)
!1278 = !DILocation(line: 138, column: 406, scope: !1234, atomGroup: 42, atomRank: 1)
!1279 = !DILocation(line: 141, column: 7, scope: !1104)
!1280 = !DILocation(line: 141, column: 13, scope: !1104)
!1281 = !DILocation(line: 141, column: 12, scope: !1104)
!1282 = !DILocation(line: 141, column: 19, scope: !1104)
!1283 = !DILocation(line: 141, column: 25, scope: !1104)
!1284 = !DILocation(line: 141, column: 24, scope: !1104)
!1285 = !DILocation(line: 141, column: 18, scope: !1104, atomGroup: 54, atomRank: 2)
!1286 = !DILocation(line: 141, column: 42, scope: !1104)
!1287 = !DILocation(line: 141, column: 41, scope: !1104)
!1288 = !DILocation(line: 141, column: 48, scope: !1104)
!1289 = !DILocation(line: 141, column: 53, scope: !1104)
!1290 = !DILocation(line: 141, column: 47, scope: !1104, atomGroup: 55, atomRank: 2)
!1291 = !DILocation(line: 141, column: 70, scope: !1104)
!1292 = !DILocation(line: 141, column: 82, scope: !1104)
!1293 = !DILocation(line: 141, column: 76, scope: !1104, atomGroup: 56, atomRank: 2)
!1294 = !DILocation(line: 142, column: 23, scope: !1295)
!1295 = distinct !DILexicalBlock(scope: !1296, file: !40, line: 142, column: 2)
!1296 = distinct !DILexicalBlock(scope: !1104, file: !40, line: 142, column: 2)
!1297 = !DILocation(line: 142, column: 27, scope: !1295)
!1298 = !DILocation(line: 142, column: 21, scope: !1295, atomGroup: 60, atomRank: 2)
!1299 = !DILocation(line: 142, column: 21, scope: !1295, atomGroup: 1490, atomRank: 2)
!1300 = !DILocation(line: 142, column: 21, scope: !1295, atomGroup: 1494, atomRank: 2)
!1301 = !DILocation(line: 142, column: 42, scope: !1104)
!1302 = !DILocation(line: 142, column: 46, scope: !1104, atomGroup: 63, atomRank: 2)
!1303 = !DILocation(line: 143, column: 91, scope: !1304)
!1304 = distinct !DILexicalBlock(scope: !1104, file: !40, line: 143, column: 5)
!1305 = !DILocation(line: 143, column: 350, scope: !1304)
!1306 = !DILocation(line: 143, column: 360, scope: !1304, atomGroup: 64, atomRank: 2)
!1307 = !DILocation(line: 143, column: 365, scope: !1304, atomGroup: 64, atomRank: 1)
!1308 = !DILocation(line: 143, column: 451, scope: !1304)
!1309 = !DILocation(line: 143, column: 700, scope: !1304)
!1310 = !DILocation(line: 143, column: 710, scope: !1304, atomGroup: 65, atomRank: 2)
!1311 = !DILocation(line: 143, column: 715, scope: !1304, atomGroup: 65, atomRank: 1)
!1312 = !DILocation(line: 143, column: 750, scope: !1304)
!1313 = !DILocation(line: 143, column: 760, scope: !1304)
!1314 = !DILocation(line: 143, column: 754, scope: !1304, atomGroup: 67, atomRank: 2)
!1315 = !DILocation(line: 143, column: 745, scope: !1304, atomGroup: 67, atomRank: 1)
!1316 = !DILocation(line: 144, column: 11, scope: !1104)
!1317 = !DILocation(line: 144, column: 32, scope: !1104, atomGroup: 69, atomRank: 2)
!1318 = !DILocation(line: 146, column: 21, scope: !1136)
!1319 = !DILocation(line: 146, column: 13, scope: !1136)
!1320 = !DILocation(line: 146, column: 25, scope: !1136, atomGroup: 73, atomRank: 2)
!1321 = !DILocation(line: 0, scope: !1136)
!1322 = !DILocation(line: 146, column: 41, scope: !1136)
!1323 = !DILocation(line: 146, column: 33, scope: !1136)
!1324 = !DILocation(line: 146, column: 47, scope: !1136, atomGroup: 74, atomRank: 2)
!1325 = !DILocation(line: 146, column: 55, scope: !1136, atomGroup: 75, atomRank: 3)
!1326 = !DILocation(line: 146, column: 55, scope: !1136, atomGroup: 75, atomRank: 2)
!1327 = !DILocation(line: 147, column: 10, scope: !1328, atomGroup: 76, atomRank: 2)
!1328 = distinct !DILexicalBlock(scope: !1136, file: !40, line: 147, column: 6)
!1329 = !DILocation(line: 147, column: 10, scope: !1328, atomGroup: 76, atomRank: 1)
!1330 = !DILocation(line: 147, column: 20, scope: !1331, atomGroup: 77, atomRank: 2)
!1331 = distinct !DILexicalBlock(scope: !1332, file: !40, line: 147, column: 18)
!1332 = distinct !DILexicalBlock(scope: !1328, file: !40, line: 147, column: 14)
!1333 = !DILocation(line: 147, column: 23, scope: !1331, atomGroup: 77, atomRank: 1)
!1334 = !DILocation(line: 148, column: 9, scope: !1136)
!1335 = !DILocation(line: 148, column: 13, scope: !1136, atomGroup: 81, atomRank: 2)
!1336 = !DILocation(line: 148, column: 25, scope: !1136)
!1337 = !DILocation(line: 148, column: 29, scope: !1136, atomGroup: 82, atomRank: 2)
!1338 = !DILocation(line: 148, column: 40, scope: !1145, atomGroup: 83, atomRank: 2)
!1339 = !DILocation(line: 148, column: 40, scope: !1145, atomGroup: 83, atomRank: 1)
!1340 = !DILocation(line: 149, column: 8, scope: !1341, atomGroup: 87, atomRank: 2)
!1341 = distinct !DILexicalBlock(scope: !1136, file: !40, line: 149, column: 6)
!1342 = !DILocation(line: 149, column: 8, scope: !1341, atomGroup: 87, atomRank: 1)
!1343 = !DILocation(line: 149, column: 25, scope: !1344, atomGroup: 89, atomRank: 2)
!1344 = distinct !DILexicalBlock(scope: !1136, file: !40, line: 149, column: 23)
!1345 = !DILocation(line: 149, column: 25, scope: !1344, atomGroup: 89, atomRank: 1)
!1346 = !DILocation(line: 150, column: 9, scope: !1347, atomGroup: 91, atomRank: 2)
!1347 = distinct !DILexicalBlock(scope: !1136, file: !40, line: 150, column: 6)
!1348 = !DILocation(line: 150, column: 9, scope: !1347, atomGroup: 91, atomRank: 1)
!1349 = !DILocation(line: 146, column: 25, scope: !1136, atomGroup: 1498, atomRank: 2)
!1350 = !DILocation(line: 146, column: 47, scope: !1136, atomGroup: 1499, atomRank: 2)
!1351 = !DILocation(line: 146, column: 55, scope: !1136)
!1352 = !DILocation(line: 146, column: 55, scope: !1136, atomGroup: 1500, atomRank: 3)
!1353 = !DILocation(line: 146, column: 55, scope: !1136, atomGroup: 1500, atomRank: 2)
!1354 = !DILocation(line: 147, column: 10, scope: !1328, atomGroup: 1501, atomRank: 2)
!1355 = !DILocation(line: 147, column: 10, scope: !1328, atomGroup: 1501, atomRank: 1)
!1356 = !DILocation(line: 148, column: 13, scope: !1136, atomGroup: 1502, atomRank: 2)
!1357 = !DILocation(line: 148, column: 29, scope: !1136, atomGroup: 1503, atomRank: 2)
!1358 = !DILocation(line: 148, column: 40, scope: !1145, atomGroup: 1504, atomRank: 2)
!1359 = !DILocation(line: 148, column: 40, scope: !1145, atomGroup: 1504, atomRank: 1)
!1360 = !DILocation(line: 149, column: 8, scope: !1341, atomGroup: 1505, atomRank: 2)
!1361 = !DILocation(line: 149, column: 8, scope: !1341, atomGroup: 1505, atomRank: 1)
!1362 = !DILocation(line: 149, column: 25, scope: !1344, atomGroup: 1506, atomRank: 2)
!1363 = !DILocation(line: 149, column: 25, scope: !1344, atomGroup: 1506, atomRank: 1)
!1364 = !DILocation(line: 150, column: 9, scope: !1347, atomGroup: 1507, atomRank: 2)
!1365 = !DILocation(line: 150, column: 9, scope: !1347, atomGroup: 1507, atomRank: 1)
!1366 = !DILocation(line: 147, column: 20, scope: !1331, atomGroup: 1508, atomRank: 2)
!1367 = !DILocation(line: 147, column: 23, scope: !1331, atomGroup: 1508, atomRank: 1)
!1368 = !DILocation(line: 146, column: 25, scope: !1136, atomGroup: 1512, atomRank: 2)
!1369 = !DILocation(line: 146, column: 47, scope: !1136, atomGroup: 1513, atomRank: 2)
!1370 = !DILocation(line: 146, column: 55, scope: !1136, atomGroup: 1514, atomRank: 3)
!1371 = !DILocation(line: 146, column: 55, scope: !1136, atomGroup: 1514, atomRank: 2)
!1372 = !DILocation(line: 147, column: 10, scope: !1328, atomGroup: 1515, atomRank: 2)
!1373 = !DILocation(line: 147, column: 10, scope: !1328, atomGroup: 1515, atomRank: 1)
!1374 = !DILocation(line: 148, column: 13, scope: !1136, atomGroup: 1516, atomRank: 2)
!1375 = !DILocation(line: 148, column: 29, scope: !1136, atomGroup: 1517, atomRank: 2)
!1376 = !DILocation(line: 148, column: 40, scope: !1145, atomGroup: 1518, atomRank: 2)
!1377 = !DILocation(line: 148, column: 40, scope: !1145, atomGroup: 1518, atomRank: 1)
!1378 = !DILocation(line: 149, column: 8, scope: !1341, atomGroup: 1519, atomRank: 2)
!1379 = !DILocation(line: 149, column: 8, scope: !1341, atomGroup: 1519, atomRank: 1)
!1380 = !DILocation(line: 149, column: 25, scope: !1344, atomGroup: 1520, atomRank: 2)
!1381 = !DILocation(line: 149, column: 25, scope: !1344, atomGroup: 1520, atomRank: 1)
!1382 = !DILocation(line: 150, column: 9, scope: !1347, atomGroup: 1521, atomRank: 2)
!1383 = !DILocation(line: 150, column: 9, scope: !1347, atomGroup: 1521, atomRank: 1)
!1384 = !DILocation(line: 147, column: 20, scope: !1331, atomGroup: 1522, atomRank: 2)
!1385 = !DILocation(line: 147, column: 23, scope: !1331, atomGroup: 1522, atomRank: 1)
!1386 = !DILocation(line: 145, column: 2, scope: !1138, atomGroup: 1525, atomRank: 1)
!1387 = !DILocation(line: 153, column: 1, scope: !1104)
!1388 = !DILocation(line: 153, column: 1, scope: !1104, atomGroup: 96, atomRank: 1)
!1389 = !DISubprogram(name: "__fpclassify", scope: !1390, file: !1390, line: 399, type: !1391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1390 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!1391 = !DISubroutineType(types: !1392)
!1392 = !{!12, !36}
!1393 = !DISubprogram(name: "fabs", scope: !1390, file: !1390, line: 194, type: !1394, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1394 = !DISubroutineType(types: !1395)
!1395 = !{!36, !36}
!1396 = !DISubprogram(name: "__fpclassifyf", scope: !1390, file: !1390, line: 398, type: !1397, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1397 = !DISubroutineType(types: !1398)
!1398 = !{!12, !22}
!1399 = distinct !DISubprogram(name: "Port_TerrainNativeBoxAdmit", scope: !40, file: !40, line: 158, type: !1400, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1402, keyInstructions: true)
!1400 = !DISubroutineType(types: !1401)
!1401 = !{!12, !126, !126, !128}
!1402 = !{!1403, !1404, !1405, !1406, !1409, !1410, !1411, !1412, !1413, !1414, !1415, !1416, !1417, !1418}
!1403 = !DILocalVariable(name: "vertices", arg: 1, scope: !1399, file: !40, line: 158, type: !126)
!1404 = !DILocalVariable(name: "query", arg: 2, scope: !1399, file: !40, line: 158, type: !126)
!1405 = !DILocalVariable(name: "output", arg: 3, scope: !1399, file: !40, line: 158, type: !128)
!1406 = !DILocalVariable(name: "v", scope: !1399, file: !40, line: 159, type: !1407)
!1407 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1408, size: 64)
!1408 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !41)
!1409 = !DILocalVariable(name: "b", scope: !1399, file: !40, line: 159, type: !1407)
!1410 = !DILocalVariable(name: "out", scope: !1399, file: !40, line: 159, type: !144)
!1411 = !DILocalVariable(name: "lob", scope: !1399, file: !40, line: 159, type: !41)
!1412 = !DILocalVariable(name: "hib", scope: !1399, file: !40, line: 159, type: !41)
!1413 = !DILocalVariable(name: "j", scope: !1399, file: !40, line: 159, type: !12)
!1414 = !DILocalVariable(name: "k", scope: !1399, file: !40, line: 159, type: !12)
!1415 = !DILocalVariable(name: "lo", scope: !1399, file: !40, line: 159, type: !12)
!1416 = !DILocalVariable(name: "hi", scope: !1399, file: !40, line: 159, type: !12)
!1417 = !DILocalVariable(name: "x", scope: !1399, file: !40, line: 159, type: !12)
!1418 = !DILocalVariable(name: "keep", scope: !1399, file: !40, line: 159, type: !12)
!1419 = !DILocation(line: 0, scope: !1399)
!1420 = !DILocation(line: 160, column: 2, scope: !1421, atomGroup: 1529, atomRank: 1)
!1421 = distinct !DILexicalBlock(scope: !1399, file: !40, line: 160, column: 2)
!1422 = !DILocation(line: 161, column: 11, scope: !1423)
!1423 = distinct !DILexicalBlock(scope: !1424, file: !40, line: 160, column: 18)
!1424 = distinct !DILexicalBlock(scope: !1421, file: !40, line: 160, column: 2)
!1425 = !DILocation(line: 161, column: 11, scope: !1423, atomGroup: 8, atomRank: 2)
!1426 = !DILocalVariable(name: "x", arg: 1, scope: !1427, file: !40, line: 157, type: !41)
!1427 = distinct !DISubprogram(name: "pc_box_order", scope: !40, file: !40, line: 157, type: !1428, scopeLine: 157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1430, keyInstructions: true)
!1428 = !DISubroutineType(types: !1429)
!1429 = !{!12, !41}
!1430 = !{!1426}
!1431 = !DILocation(line: 0, scope: !1427, inlinedAt: !1432)
!1432 = distinct !DILocation(line: 161, column: 22, scope: !1423)
!1433 = !DILocation(line: 157, column: 44, scope: !1427, inlinedAt: !1432, atomGroup: 2, atomRank: 1)
!1434 = !DILocation(line: 162, column: 35, scope: !1435)
!1435 = distinct !DILexicalBlock(scope: !1436, file: !40, line: 162, column: 19)
!1436 = distinct !DILexicalBlock(scope: !1437, file: !40, line: 162, column: 3)
!1437 = distinct !DILexicalBlock(scope: !1423, file: !40, line: 162, column: 3)
!1438 = !DILocation(line: 0, scope: !1427, inlinedAt: !1439)
!1439 = distinct !DILocation(line: 162, column: 22, scope: !1435)
!1440 = !DILocation(line: 157, column: 44, scope: !1427, inlinedAt: !1439, atomGroup: 2, atomRank: 1)
!1441 = !DILocation(line: 162, column: 50, scope: !1442, atomGroup: 16, atomRank: 2)
!1442 = distinct !DILexicalBlock(scope: !1435, file: !40, line: 162, column: 49)
!1443 = !DILocation(line: 162, column: 50, scope: !1442, atomGroup: 16, atomRank: 1)
!1444 = !DILocation(line: 162, column: 79, scope: !1445, atomGroup: 19, atomRank: 2)
!1445 = distinct !DILexicalBlock(scope: !1435, file: !40, line: 162, column: 78)
!1446 = !DILocation(line: 162, column: 79, scope: !1445, atomGroup: 19, atomRank: 1)
!1447 = !DILocation(line: 157, column: 44, scope: !1427, inlinedAt: !1439, atomGroup: 1530, atomRank: 1)
!1448 = !DILocation(line: 162, column: 50, scope: !1442, atomGroup: 1531, atomRank: 2)
!1449 = !DILocation(line: 162, column: 50, scope: !1442, atomGroup: 1531, atomRank: 1)
!1450 = !DILocation(line: 162, column: 79, scope: !1445, atomGroup: 1532, atomRank: 2)
!1451 = !DILocation(line: 162, column: 79, scope: !1445, atomGroup: 1532, atomRank: 1)
!1452 = !DILocation(line: 163, column: 3, scope: !1423)
!1453 = !DILocation(line: 163, column: 9, scope: !1423, atomGroup: 24, atomRank: 1)
!1454 = !DILocation(line: 163, column: 19, scope: !1423)
!1455 = !DILocation(line: 163, column: 14, scope: !1423)
!1456 = !DILocation(line: 163, column: 22, scope: !1423, atomGroup: 25, atomRank: 1)
!1457 = !DILocation(line: 164, column: 7, scope: !1458, atomGroup: 26, atomRank: 1)
!1458 = distinct !DILexicalBlock(scope: !1423, file: !40, line: 164, column: 6)
!1459 = !DILocation(line: 164, column: 23, scope: !1458)
!1460 = !DILocation(line: 0, scope: !1427, inlinedAt: !1461)
!1461 = distinct !DILocation(line: 164, column: 10, scope: !1458)
!1462 = !DILocation(line: 157, column: 44, scope: !1427, inlinedAt: !1461, atomGroup: 2, atomRank: 1)
!1463 = !DILocation(line: 164, column: 28, scope: !1458, atomGroup: 27, atomRank: 2)
!1464 = !DILocation(line: 164, column: 31, scope: !1458, atomGroup: 27, atomRank: 1)
!1465 = !DILocation(line: 164, column: 46, scope: !1458)
!1466 = !DILocation(line: 0, scope: !1427, inlinedAt: !1467)
!1467 = distinct !DILocation(line: 164, column: 33, scope: !1458)
!1468 = !DILocation(line: 157, column: 44, scope: !1427, inlinedAt: !1467, atomGroup: 2, atomRank: 1)
!1469 = !DILocation(line: 164, column: 53, scope: !1458, atomGroup: 28, atomRank: 2)
!1470 = !DILocation(line: 164, column: 7, scope: !1458, atomGroup: 28, atomRank: 1)
!1471 = !DILocation(line: 164, column: 58, scope: !1458)
!1472 = !DILocation(line: 160, column: 15, scope: !1424, atomGroup: 30, atomRank: 2)
!1473 = !DILocation(line: 160, column: 11, scope: !1424, atomGroup: 6, atomRank: 1)
!1474 = !DILocation(line: 160, column: 2, scope: !1421, atomGroup: 7, atomRank: 1)
!1475 = distinct !{!1475, !1476, !1477}
!1476 = !DILocation(line: 160, column: 2, scope: !1421)
!1477 = !DILocation(line: 165, column: 2, scope: !1421)
!1478 = !DILocation(line: 166, column: 2, scope: !1399, atomGroup: 33, atomRank: 1)
!1479 = distinct !DISubprogram(name: "Port_TerrainProfileGet", scope: !40, file: !40, line: 191, type: !1480, scopeLine: 191, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1482, keyInstructions: true)
!1480 = !DISubroutineType(types: !1481)
!1481 = !{!12, !12, !126, !128}
!1482 = !{!1483, !1484, !1485, !1486, !1487, !1488, !1489}
!1483 = !DILocalVariable(name: "lane", arg: 1, scope: !1479, file: !40, line: 191, type: !12)
!1484 = !DILocalVariable(name: "key", arg: 2, scope: !1479, file: !40, line: 191, type: !126)
!1485 = !DILocalVariable(name: "result", arg: 3, scope: !1479, file: !40, line: 191, type: !128)
!1486 = !DILocalVariable(name: "k", scope: !1479, file: !40, line: 192, type: !1407)
!1487 = !DILocalVariable(name: "bucket", scope: !1479, file: !40, line: 192, type: !41)
!1488 = !DILocalVariable(name: "i", scope: !1479, file: !40, line: 192, type: !41)
!1489 = !DILocalVariable(name: "e", scope: !1490, file: !40, line: 196, type: !1493)
!1490 = distinct !DILexicalBlock(scope: !1491, file: !40, line: 196, column: 30)
!1491 = distinct !DILexicalBlock(scope: !1492, file: !40, line: 196, column: 2)
!1492 = distinct !DILexicalBlock(scope: !1479, file: !40, line: 196, column: 2)
!1493 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!1494 = !DILocation(line: 0, scope: !1479)
!1495 = !DILocalVariable(name: "k", arg: 1, scope: !1496, file: !40, line: 190, type: !1407)
!1496 = distinct !DISubprogram(name: "pm_bucket", scope: !40, file: !40, line: 190, type: !1497, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1499, keyInstructions: true)
!1497 = !DISubroutineType(types: !1498)
!1498 = !{!41, !1407}
!1499 = !{!1495, !1500}
!1500 = !DILocalVariable(name: "h", scope: !1496, file: !40, line: 190, type: !41)
!1501 = !DILocation(line: 0, scope: !1496, inlinedAt: !1502)
!1502 = distinct !DILocation(line: 192, column: 39, scope: !1479)
!1503 = !DILocation(line: 190, column: 56, scope: !1496, inlinedAt: !1502)
!1504 = !DILocation(line: 190, column: 61, scope: !1496, inlinedAt: !1502)
!1505 = !DILocation(line: 190, column: 72, scope: !1496, inlinedAt: !1502)
!1506 = !DILocation(line: 190, column: 77, scope: !1496, inlinedAt: !1502)
!1507 = !DILocation(line: 190, column: 71, scope: !1496, inlinedAt: !1502)
!1508 = !DILocation(line: 190, column: 88, scope: !1496, inlinedAt: !1502)
!1509 = !DILocation(line: 190, column: 92, scope: !1496, inlinedAt: !1502)
!1510 = !DILocation(line: 190, column: 87, scope: !1496, inlinedAt: !1502)
!1511 = !DILocation(line: 190, column: 103, scope: !1496, inlinedAt: !1502)
!1512 = !DILocation(line: 190, column: 102, scope: !1496, inlinedAt: !1502)
!1513 = !DILocation(line: 190, column: 108, scope: !1496, inlinedAt: !1502)
!1514 = !DILocation(line: 190, column: 107, scope: !1496, inlinedAt: !1502)
!1515 = !DILocation(line: 190, column: 113, scope: !1496, inlinedAt: !1502)
!1516 = !DILocation(line: 190, column: 112, scope: !1496, inlinedAt: !1502, atomGroup: 1, atomRank: 2)
!1517 = !DILocation(line: 190, column: 132, scope: !1496, inlinedAt: !1502)
!1518 = !DILocation(line: 190, column: 129, scope: !1496, inlinedAt: !1502)
!1519 = !DILocation(line: 196, column: 2, scope: !1492, atomGroup: 664, atomRank: 1)
!1520 = !DILocation(line: 196, column: 60, scope: !1490, atomGroup: 6, atomRank: 2)
!1521 = !DILocation(line: 0, scope: !1490)
!1522 = !DILocation(line: 197, column: 9, scope: !1523)
!1523 = distinct !DILexicalBlock(scope: !1490, file: !40, line: 197, column: 6)
!1524 = !DILocation(line: 197, column: 6, scope: !1523, atomGroup: 7, atomRank: 2)
!1525 = !DILocation(line: 197, column: 14, scope: !1523, atomGroup: 7, atomRank: 1)
!1526 = !DILocation(line: 197, column: 17, scope: !1523)
!1527 = !DILocation(line: 197, column: 17, scope: !1523, atomGroup: 8, atomRank: 2)
!1528 = !DILocation(line: 197, column: 14, scope: !1523, atomGroup: 8, atomRank: 1)
!1529 = !DILocation(line: 197, column: 49, scope: !1530)
!1530 = distinct !DILexicalBlock(scope: !1523, file: !40, line: 197, column: 37)
!1531 = !DILocation(line: 197, column: 47, scope: !1530)
!1532 = !DILocation(line: 197, column: 47, scope: !1530, atomGroup: 9, atomRank: 2)
!1533 = !DILocation(line: 197, column: 47, scope: !1530, atomGroup: 10, atomRank: 1)
!1534 = !DILocation(line: 197, column: 41, scope: !1530)
!1535 = !DILocation(line: 197, column: 46, scope: !1530, atomGroup: 9, atomRank: 1)
!1536 = !DILocation(line: 197, column: 80, scope: !1530)
!1537 = !DILocation(line: 197, column: 63, scope: !1530)
!1538 = !DILocation(line: 196, column: 60, scope: !1490, atomGroup: 665, atomRank: 2)
!1539 = !DILocation(line: 197, column: 6, scope: !1523, atomGroup: 666, atomRank: 2)
!1540 = !DILocation(line: 197, column: 14, scope: !1523, atomGroup: 666, atomRank: 1)
!1541 = !DILocation(line: 197, column: 17, scope: !1523, atomGroup: 667, atomRank: 2)
!1542 = !DILocation(line: 197, column: 14, scope: !1523, atomGroup: 667, atomRank: 1)
!1543 = !DILocation(line: 196, column: 60, scope: !1490, atomGroup: 671, atomRank: 2)
!1544 = !DILocation(line: 197, column: 6, scope: !1523, atomGroup: 672, atomRank: 2)
!1545 = !DILocation(line: 197, column: 14, scope: !1523, atomGroup: 672, atomRank: 1)
!1546 = !DILocation(line: 197, column: 17, scope: !1523, atomGroup: 673, atomRank: 2)
!1547 = !DILocation(line: 197, column: 14, scope: !1523, atomGroup: 673, atomRank: 1)
!1548 = !DILocation(line: 196, column: 60, scope: !1490, atomGroup: 677, atomRank: 2)
!1549 = !DILocation(line: 197, column: 6, scope: !1523, atomGroup: 678, atomRank: 2)
!1550 = !DILocation(line: 197, column: 14, scope: !1523, atomGroup: 678, atomRank: 1)
!1551 = !DILocation(line: 197, column: 17, scope: !1523, atomGroup: 679, atomRank: 2)
!1552 = !DILocation(line: 197, column: 14, scope: !1523, atomGroup: 679, atomRank: 1)
!1553 = !DILocation(line: 206, column: 1, scope: !1479, atomGroup: 15, atomRank: 1)
!1554 = distinct !DISubprogram(name: "Port_TerrainProfilePut", scope: !40, file: !40, line: 207, type: !1555, scopeLine: 207, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1557, keyInstructions: true)
!1555 = !DISubroutineType(types: !1556)
!1556 = !{null, !12, !126, !126}
!1557 = !{!1558, !1559, !1560, !1561, !1562, !1563, !1564, !1565, !1566, !1570}
!1558 = !DILocalVariable(name: "lane", arg: 1, scope: !1554, file: !40, line: 207, type: !12)
!1559 = !DILocalVariable(name: "key", arg: 2, scope: !1554, file: !40, line: 207, type: !126)
!1560 = !DILocalVariable(name: "result", arg: 3, scope: !1554, file: !40, line: 207, type: !126)
!1561 = !DILocalVariable(name: "k", scope: !1554, file: !40, line: 208, type: !1407)
!1562 = !DILocalVariable(name: "bucket", scope: !1554, file: !40, line: 208, type: !41)
!1563 = !DILocalVariable(name: "i", scope: !1554, file: !40, line: 208, type: !41)
!1564 = !DILocalVariable(name: "slot", scope: !1554, file: !40, line: 208, type: !41)
!1565 = !DILocalVariable(name: "oldest", scope: !1554, file: !40, line: 208, type: !41)
!1566 = !DILocalVariable(name: "e", scope: !1567, file: !40, line: 210, type: !1493)
!1567 = distinct !DILexicalBlock(scope: !1568, file: !40, line: 209, column: 30)
!1568 = distinct !DILexicalBlock(scope: !1569, file: !40, line: 209, column: 2)
!1569 = distinct !DILexicalBlock(scope: !1554, file: !40, line: 209, column: 2)
!1570 = !DILocalVariable(name: "e", scope: !1571, file: !40, line: 214, type: !1493)
!1571 = distinct !DILexicalBlock(scope: !1554, file: !40, line: 214, column: 2)
!1572 = !DILocation(line: 0, scope: !1554)
!1573 = !DILocation(line: 0, scope: !1496, inlinedAt: !1574)
!1574 = distinct !DILocation(line: 208, column: 39, scope: !1554)
!1575 = !DILocation(line: 190, column: 56, scope: !1496, inlinedAt: !1574)
!1576 = !DILocation(line: 190, column: 61, scope: !1496, inlinedAt: !1574)
!1577 = !DILocation(line: 190, column: 72, scope: !1496, inlinedAt: !1574)
!1578 = !DILocation(line: 190, column: 77, scope: !1496, inlinedAt: !1574)
!1579 = !DILocation(line: 190, column: 71, scope: !1496, inlinedAt: !1574)
!1580 = !DILocation(line: 190, column: 88, scope: !1496, inlinedAt: !1574)
!1581 = !DILocation(line: 190, column: 92, scope: !1496, inlinedAt: !1574)
!1582 = !DILocation(line: 190, column: 87, scope: !1496, inlinedAt: !1574)
!1583 = !DILocation(line: 190, column: 103, scope: !1496, inlinedAt: !1574)
!1584 = !DILocation(line: 190, column: 102, scope: !1496, inlinedAt: !1574)
!1585 = !DILocation(line: 190, column: 108, scope: !1496, inlinedAt: !1574)
!1586 = !DILocation(line: 190, column: 107, scope: !1496, inlinedAt: !1574)
!1587 = !DILocation(line: 190, column: 113, scope: !1496, inlinedAt: !1574)
!1588 = !DILocation(line: 190, column: 112, scope: !1496, inlinedAt: !1574, atomGroup: 1, atomRank: 2)
!1589 = !DILocation(line: 190, column: 132, scope: !1496, inlinedAt: !1574)
!1590 = !DILocation(line: 190, column: 129, scope: !1496, inlinedAt: !1574)
!1591 = !DILocation(line: 190, column: 151, scope: !1496, inlinedAt: !1574, atomGroup: 3, atomRank: 2)
!1592 = !DILocation(line: 209, column: 2, scope: !1569, atomGroup: 685, atomRank: 1)
!1593 = !DILocation(line: 210, column: 32, scope: !1567, atomGroup: 8, atomRank: 2)
!1594 = !DILocation(line: 0, scope: !1567)
!1595 = !DILocation(line: 211, column: 9, scope: !1596)
!1596 = distinct !DILexicalBlock(scope: !1567, file: !40, line: 211, column: 6)
!1597 = !DILocation(line: 211, column: 6, scope: !1596, atomGroup: 9, atomRank: 2)
!1598 = !DILocation(line: 211, column: 14, scope: !1596, atomGroup: 9, atomRank: 1)
!1599 = !DILocation(line: 211, column: 17, scope: !1596)
!1600 = !DILocation(line: 211, column: 17, scope: !1596, atomGroup: 10, atomRank: 2)
!1601 = !DILocation(line: 211, column: 14, scope: !1596, atomGroup: 10, atomRank: 1)
!1602 = !DILocation(line: 212, column: 10, scope: !1603)
!1603 = distinct !DILexicalBlock(scope: !1567, file: !40, line: 212, column: 6)
!1604 = !DILocation(line: 212, column: 7, scope: !1603, atomGroup: 13, atomRank: 2)
!1605 = !DILocation(line: 212, column: 6, scope: !1603, atomGroup: 13, atomRank: 1)
!1606 = !DILocation(line: 212, column: 53, scope: !1607)
!1607 = distinct !DILexicalBlock(scope: !1603, file: !40, line: 212, column: 42)
!1608 = !DILocation(line: 212, column: 58, scope: !1607, atomGroup: 17, atomRank: 2)
!1609 = !DILocation(line: 212, column: 48, scope: !1607, atomGroup: 17, atomRank: 1)
!1610 = !DILocation(line: 209, column: 27, scope: !1568, atomGroup: 20, atomRank: 2)
!1611 = !DILocation(line: 210, column: 32, scope: !1567, atomGroup: 686, atomRank: 2)
!1612 = !DILocation(line: 211, column: 6, scope: !1596, atomGroup: 687, atomRank: 2)
!1613 = !DILocation(line: 211, column: 14, scope: !1596, atomGroup: 687, atomRank: 1)
!1614 = !DILocation(line: 211, column: 17, scope: !1596, atomGroup: 688, atomRank: 2)
!1615 = !DILocation(line: 211, column: 14, scope: !1596, atomGroup: 688, atomRank: 1)
!1616 = !DILocation(line: 212, column: 7, scope: !1603, atomGroup: 689, atomRank: 2)
!1617 = !DILocation(line: 212, column: 6, scope: !1603, atomGroup: 689, atomRank: 1)
!1618 = !DILocation(line: 212, column: 42, scope: !1607, atomGroup: 690, atomRank: 2)
!1619 = !DILocation(line: 212, column: 48, scope: !1607, atomGroup: 690, atomRank: 1)
!1620 = !DILocation(line: 212, column: 58, scope: !1607, atomGroup: 691, atomRank: 2)
!1621 = !DILocation(line: 212, column: 48, scope: !1607, atomGroup: 691, atomRank: 1)
!1622 = !DILocation(line: 209, column: 27, scope: !1568, atomGroup: 692, atomRank: 2)
!1623 = !DILocation(line: 210, column: 32, scope: !1567, atomGroup: 695, atomRank: 2)
!1624 = !DILocation(line: 211, column: 6, scope: !1596, atomGroup: 696, atomRank: 2)
!1625 = !DILocation(line: 211, column: 14, scope: !1596, atomGroup: 696, atomRank: 1)
!1626 = !DILocation(line: 211, column: 17, scope: !1596, atomGroup: 697, atomRank: 2)
!1627 = !DILocation(line: 211, column: 14, scope: !1596, atomGroup: 697, atomRank: 1)
!1628 = !DILocation(line: 212, column: 7, scope: !1603, atomGroup: 698, atomRank: 2)
!1629 = !DILocation(line: 212, column: 6, scope: !1603, atomGroup: 698, atomRank: 1)
!1630 = !DILocation(line: 212, column: 42, scope: !1607, atomGroup: 699, atomRank: 2)
!1631 = !DILocation(line: 212, column: 48, scope: !1607, atomGroup: 699, atomRank: 1)
!1632 = !DILocation(line: 212, column: 58, scope: !1607, atomGroup: 700, atomRank: 2)
!1633 = !DILocation(line: 212, column: 48, scope: !1607, atomGroup: 700, atomRank: 1)
!1634 = !DILocation(line: 209, column: 27, scope: !1568, atomGroup: 701, atomRank: 2)
!1635 = !DILocation(line: 210, column: 32, scope: !1567, atomGroup: 704, atomRank: 2)
!1636 = !DILocation(line: 211, column: 6, scope: !1596, atomGroup: 705, atomRank: 2)
!1637 = !DILocation(line: 211, column: 14, scope: !1596, atomGroup: 705, atomRank: 1)
!1638 = !DILocation(line: 211, column: 17, scope: !1596, atomGroup: 706, atomRank: 2)
!1639 = !DILocation(line: 211, column: 14, scope: !1596, atomGroup: 706, atomRank: 1)
!1640 = !DILocation(line: 212, column: 7, scope: !1603, atomGroup: 707, atomRank: 2)
!1641 = !DILocation(line: 212, column: 6, scope: !1603, atomGroup: 707, atomRank: 1)
!1642 = !DILocation(line: 212, column: 42, scope: !1607, atomGroup: 708, atomRank: 2)
!1643 = !DILocation(line: 212, column: 48, scope: !1607, atomGroup: 708, atomRank: 1)
!1644 = !DILocation(line: 212, column: 58, scope: !1607, atomGroup: 709, atomRank: 2)
!1645 = !DILocation(line: 212, column: 48, scope: !1607, atomGroup: 709, atomRank: 1)
!1646 = !DILocation(line: 214, column: 32, scope: !1571)
!1647 = !DILocation(line: 214, column: 32, scope: !1571, atomGroup: 22, atomRank: 2)
!1648 = !DILocation(line: 0, scope: !1571)
!1649 = !DILocation(line: 214, column: 38, scope: !1571)
!1650 = !DILocation(line: 214, column: 68, scope: !1571)
!1651 = !DILocation(line: 214, column: 58, scope: !1571)
!1652 = !DILocation(line: 214, column: 94, scope: !1571)
!1653 = !DILocation(line: 214, column: 92, scope: !1571)
!1654 = !DILocation(line: 214, column: 92, scope: !1571, atomGroup: 23, atomRank: 2)
!1655 = !DILocation(line: 214, column: 92, scope: !1571, atomGroup: 24, atomRank: 1)
!1656 = !DILocation(line: 214, column: 86, scope: !1571)
!1657 = !DILocation(line: 214, column: 91, scope: !1571, atomGroup: 23, atomRank: 1)
!1658 = !DILocation(line: 214, column: 111, scope: !1571)
!1659 = !DILocation(line: 214, column: 116, scope: !1571, atomGroup: 25, atomRank: 1)
!1660 = !DILocation(line: 215, column: 1, scope: !1554, atomGroup: 26, atomRank: 1)
!1661 = !DISubprogram(name: "memset", scope: !208, file: !208, line: 53, type: !1662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1662 = !DISubroutineType(types: !1663)
!1663 = !{!128, !128, !12, !211}
!1664 = !DISubprogram(name: "free", scope: !1665, file: !1665, line: 530, type: !1666, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1665 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!1666 = !DISubroutineType(types: !1667)
!1667 = !{null, !128}
!1668 = distinct !DISubprogram(name: "tcc_collect", scope: !45, file: !45, line: 23, type: !394, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1669, keyInstructions: true)
!1669 = !{!1670, !1671, !1672, !1674, !1677}
!1670 = !DILocalVariable(name: "v", arg: 1, scope: !1668, file: !45, line: 23, type: !142)
!1671 = !DILocalVariable(name: "user", arg: 2, scope: !1668, file: !45, line: 23, type: !128)
!1672 = !DILocalVariable(name: "b", scope: !1668, file: !45, line: 23, type: !1673)
!1673 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !423, size: 64)
!1674 = !DILocalVariable(name: "cap", scope: !1675, file: !45, line: 23, type: !41)
!1675 = distinct !DILexicalBlock(scope: !1676, file: !45, line: 23, column: 102)
!1676 = distinct !DILexicalBlock(scope: !1668, file: !45, line: 23, column: 89)
!1677 = !DILocalVariable(name: "p", scope: !1675, file: !45, line: 23, type: !128)
!1678 = !DILocation(line: 0, scope: !1668)
!1679 = !DILocation(line: 23, column: 72, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1668, file: !45, line: 23, column: 69)
!1681 = !DILocation(line: 23, column: 69, scope: !1680, atomGroup: 2, atomRank: 2)
!1682 = !DILocation(line: 23, column: 69, scope: !1680, atomGroup: 2, atomRank: 1)
!1683 = !DILocation(line: 23, column: 92, scope: !1676)
!1684 = !DILocation(line: 23, column: 98, scope: !1676)
!1685 = !DILocation(line: 23, column: 93, scope: !1676, atomGroup: 4, atomRank: 2)
!1686 = !DILocation(line: 23, column: 93, scope: !1676, atomGroup: 4, atomRank: 1)
!1687 = !DILocation(line: 23, column: 274, scope: !1668)
!1688 = !DILocation(line: 23, column: 116, scope: !1675, atomGroup: 6, atomRank: 2)
!1689 = !DILocation(line: 23, column: 116, scope: !1675, atomGroup: 6, atomRank: 1)
!1690 = !DILocation(line: 0, scope: !1675)
!1691 = !DILocation(line: 23, column: 148, scope: !1692)
!1692 = distinct !DILexicalBlock(scope: !1675, file: !45, line: 23, column: 145)
!1693 = !DILocation(line: 23, column: 153, scope: !1692, atomGroup: 7, atomRank: 2)
!1694 = !DILocation(line: 23, column: 153, scope: !1692, atomGroup: 7, atomRank: 1)
!1695 = !DILocation(line: 23, column: 182, scope: !1696, atomGroup: 8, atomRank: 1)
!1696 = distinct !DILexicalBlock(scope: !1692, file: !45, line: 23, column: 172)
!1697 = !DILocation(line: 23, column: 185, scope: !1696, atomGroup: 9, atomRank: 1)
!1698 = !DILocation(line: 23, column: 206, scope: !1675)
!1699 = !DILocation(line: 23, column: 208, scope: !1675)
!1700 = !DILocation(line: 23, column: 195, scope: !1675, atomGroup: 10, atomRank: 2)
!1701 = !DILocation(line: 23, column: 222, scope: !1702, atomGroup: 11, atomRank: 2)
!1702 = distinct !DILexicalBlock(scope: !1675, file: !45, line: 23, column: 221)
!1703 = !DILocation(line: 23, column: 221, scope: !1702, atomGroup: 11, atomRank: 1)
!1704 = !DILocation(line: 23, column: 234, scope: !1705, atomGroup: 12, atomRank: 1)
!1705 = distinct !DILexicalBlock(scope: !1702, file: !45, line: 23, column: 224)
!1706 = !DILocation(line: 23, column: 237, scope: !1705, atomGroup: 13, atomRank: 1)
!1707 = !DILocation(line: 23, column: 249, scope: !1675, atomGroup: 14, atomRank: 1)
!1708 = !DILocation(line: 23, column: 258, scope: !1675, atomGroup: 15, atomRank: 1)
!1709 = !DILocation(line: 23, column: 280, scope: !1668)
!1710 = !DILocation(line: 23, column: 280, scope: !1668, atomGroup: 16, atomRank: 2)
!1711 = !DILocation(line: 23, column: 280, scope: !1668, atomGroup: 16, atomRank: 1)
!1712 = !DILocation(line: 23, column: 282, scope: !1668)
!1713 = !DILocation(line: 23, column: 275, scope: !1668)
!1714 = !DILocation(line: 23, column: 264, scope: !1668)
!1715 = !DILocation(line: 23, column: 293, scope: !1668)
!1716 = !DILocation(line: 23, column: 293, scope: !1668, atomGroup: 17, atomRank: 1)
!1717 = distinct !DISubprogram(name: "tcc_make_bounds", scope: !45, file: !45, line: 49, type: !1718, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1720, keyInstructions: true)
!1718 = !DISubroutineType(types: !1719)
!1719 = !{!63, !142, !41}
!1720 = !{!1721, !1722, !1723, !1724, !1725, !1726, !1727, !1731, !1732, !1736}
!1721 = !DILocalVariable(name: "v", arg: 1, scope: !1717, file: !45, line: 49, type: !142)
!1722 = !DILocalVariable(name: "n", arg: 2, scope: !1717, file: !45, line: 49, type: !41)
!1723 = !DILocalVariable(name: "i", scope: !1717, file: !45, line: 50, type: !41)
!1724 = !DILocalVariable(name: "k", scope: !1717, file: !45, line: 50, type: !41)
!1725 = !DILocalVariable(name: "groups", scope: !1717, file: !45, line: 50, type: !41)
!1726 = !DILocalVariable(name: "a", scope: !1717, file: !45, line: 50, type: !63)
!1727 = !DILocalVariable(name: "p", scope: !1728, file: !45, line: 51, type: !142)
!1728 = distinct !DILexicalBlock(scope: !1729, file: !45, line: 51, column: 18)
!1729 = distinct !DILexicalBlock(scope: !1730, file: !45, line: 51, column: 2)
!1730 = distinct !DILexicalBlock(scope: !1717, file: !45, line: 51, column: 2)
!1731 = !DILocalVariable(name: "b", scope: !1728, file: !45, line: 51, type: !63)
!1732 = !DILocalVariable(name: "b", scope: !1733, file: !45, line: 57, type: !63)
!1733 = distinct !DILexicalBlock(scope: !1734, file: !45, line: 56, column: 23)
!1734 = distinct !DILexicalBlock(scope: !1735, file: !45, line: 56, column: 2)
!1735 = distinct !DILexicalBlock(scope: !1717, file: !45, line: 56, column: 2)
!1736 = !DILocalVariable(name: "q", scope: !1737, file: !45, line: 58, type: !63)
!1737 = distinct !DILexicalBlock(scope: !1738, file: !45, line: 58, column: 36)
!1738 = distinct !DILexicalBlock(scope: !1739, file: !45, line: 58, column: 3)
!1739 = distinct !DILexicalBlock(scope: !1733, file: !45, line: 58, column: 3)
!1740 = !DILocation(line: 0, scope: !1717)
!1741 = !DILocation(line: 50, column: 24, scope: !1717)
!1742 = !DILocation(line: 50, column: 29, scope: !1717, atomGroup: 1, atomRank: 2)
!1743 = !DILocation(line: 50, column: 52, scope: !1717)
!1744 = !DILocation(line: 50, column: 60, scope: !1717)
!1745 = !DILocation(line: 50, column: 50, scope: !1717)
!1746 = !DILocation(line: 50, column: 43, scope: !1717, atomGroup: 2, atomRank: 2)
!1747 = !DILocation(line: 50, column: 70, scope: !1748, atomGroup: 3, atomRank: 2)
!1748 = distinct !DILexicalBlock(scope: !1717, file: !45, line: 50, column: 69)
!1749 = !DILocation(line: 50, column: 69, scope: !1748, atomGroup: 3, atomRank: 1)
!1750 = !DILocation(line: 51, column: 11, scope: !1729, atomGroup: 1409, atomRank: 1)
!1751 = !DILocation(line: 51, column: 2, scope: !1730, atomGroup: 1410, atomRank: 1)
!1752 = !DILocation(line: 51, column: 11, scope: !1729, atomGroup: 6, atomRank: 1)
!1753 = !DILocation(line: 51, column: 2, scope: !1730)
!1754 = !DILocation(line: 56, column: 11, scope: !1734, atomGroup: 1412, atomRank: 1)
!1755 = !DILocation(line: 56, column: 2, scope: !1735, atomGroup: 1413, atomRank: 1)
!1756 = !DILocation(line: 56, column: 11, scope: !1734, atomGroup: 25, atomRank: 1)
!1757 = !DILocation(line: 56, column: 2, scope: !1735)
!1758 = !DILocation(line: 51, column: 36, scope: !1728)
!1759 = !DILocation(line: 51, column: 34, scope: !1728)
!1760 = !DILocation(line: 51, column: 34, scope: !1728, atomGroup: 8, atomRank: 2)
!1761 = !DILocation(line: 0, scope: !1728)
!1762 = !DILocation(line: 51, column: 51, scope: !1728)
!1763 = !DILocation(line: 51, column: 49, scope: !1728)
!1764 = !DILocation(line: 51, column: 49, scope: !1728, atomGroup: 9, atomRank: 2)
!1765 = !DILocation(line: 52, column: 231, scope: !1766)
!1766 = distinct !DILexicalBlock(scope: !1767, file: !45, line: 52, column: 22)
!1767 = distinct !DILexicalBlock(scope: !1768, file: !45, line: 52, column: 3)
!1768 = distinct !DILexicalBlock(scope: !1728, file: !45, line: 52, column: 3)
!1769 = !DILocation(line: 52, column: 217, scope: !1766)
!1770 = !DILocation(line: 52, column: 379, scope: !1766)
!1771 = !DILocation(line: 52, column: 389, scope: !1766, atomGroup: 13, atomRank: 2)
!1772 = !DILocation(line: 52, column: 394, scope: !1766, atomGroup: 13, atomRank: 1)
!1773 = !DILocation(line: 52, column: 389, scope: !1766, atomGroup: 1414, atomRank: 2)
!1774 = !DILocation(line: 52, column: 394, scope: !1766, atomGroup: 1414, atomRank: 1)
!1775 = !DILocation(line: 52, column: 611, scope: !1766)
!1776 = !DILocation(line: 52, column: 597, scope: !1766)
!1777 = !DILocation(line: 52, column: 765, scope: !1766)
!1778 = !DILocation(line: 52, column: 775, scope: !1766, atomGroup: 1415, atomRank: 2)
!1779 = !DILocation(line: 52, column: 394, scope: !1766, atomGroup: 1415, atomRank: 1)
!1780 = !DILocation(line: 52, column: 389, scope: !1766, atomGroup: 1419, atomRank: 2)
!1781 = !DILocation(line: 52, column: 394, scope: !1766, atomGroup: 1419, atomRank: 1)
!1782 = !DILocation(line: 52, column: 775, scope: !1766, atomGroup: 1420, atomRank: 2)
!1783 = !DILocation(line: 52, column: 394, scope: !1766, atomGroup: 1420, atomRank: 1)
!1784 = !DILocation(line: 53, column: 15, scope: !1728)
!1785 = !DILocation(line: 53, column: 27, scope: !1728)
!1786 = !DILocation(line: 53, column: 33, scope: !1728)
!1787 = !DILocation(line: 0, scope: !519, inlinedAt: !1788)
!1788 = distinct !DILocation(line: 53, column: 20, scope: !1728)
!1789 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1788, atomGroup: 2, atomRank: 2)
!1790 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1788, atomGroup: 2, atomRank: 1)
!1791 = !DILocation(line: 0, scope: !519, inlinedAt: !1792)
!1792 = distinct !DILocation(line: 53, column: 8, scope: !1728)
!1793 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1792, atomGroup: 2, atomRank: 2)
!1794 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1792, atomGroup: 2, atomRank: 1)
!1795 = !DILocation(line: 53, column: 7, scope: !1728, atomGroup: 18, atomRank: 1)
!1796 = !DILocation(line: 53, column: 53, scope: !1728)
!1797 = !DILocation(line: 53, column: 65, scope: !1728)
!1798 = !DILocation(line: 53, column: 71, scope: !1728)
!1799 = !DILocation(line: 0, scope: !519, inlinedAt: !1800)
!1800 = distinct !DILocation(line: 53, column: 58, scope: !1728)
!1801 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1800, atomGroup: 2, atomRank: 2)
!1802 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1800, atomGroup: 2, atomRank: 1)
!1803 = !DILocation(line: 0, scope: !519, inlinedAt: !1804)
!1804 = distinct !DILocation(line: 53, column: 46, scope: !1728)
!1805 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1804, atomGroup: 2, atomRank: 2)
!1806 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1804, atomGroup: 2, atomRank: 1)
!1807 = !DILocation(line: 53, column: 41, scope: !1728)
!1808 = !DILocation(line: 53, column: 45, scope: !1728, atomGroup: 19, atomRank: 1)
!1809 = !DILocation(line: 54, column: 15, scope: !1728)
!1810 = !DILocation(line: 54, column: 27, scope: !1728)
!1811 = !DILocation(line: 54, column: 33, scope: !1728)
!1812 = !DILocation(line: 0, scope: !533, inlinedAt: !1813)
!1813 = distinct !DILocation(line: 54, column: 20, scope: !1728)
!1814 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1813, atomGroup: 2, atomRank: 2)
!1815 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1813, atomGroup: 2, atomRank: 1)
!1816 = !DILocation(line: 0, scope: !533, inlinedAt: !1817)
!1817 = distinct !DILocation(line: 54, column: 8, scope: !1728)
!1818 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1817, atomGroup: 2, atomRank: 2)
!1819 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1817, atomGroup: 2, atomRank: 1)
!1820 = !DILocation(line: 54, column: 3, scope: !1728)
!1821 = !DILocation(line: 54, column: 7, scope: !1728, atomGroup: 20, atomRank: 1)
!1822 = !DILocation(line: 54, column: 53, scope: !1728)
!1823 = !DILocation(line: 54, column: 65, scope: !1728)
!1824 = !DILocation(line: 54, column: 71, scope: !1728)
!1825 = !DILocation(line: 0, scope: !533, inlinedAt: !1826)
!1826 = distinct !DILocation(line: 54, column: 58, scope: !1728)
!1827 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1826, atomGroup: 2, atomRank: 2)
!1828 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1826, atomGroup: 2, atomRank: 1)
!1829 = !DILocation(line: 0, scope: !533, inlinedAt: !1830)
!1830 = distinct !DILocation(line: 54, column: 46, scope: !1728)
!1831 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1830, atomGroup: 2, atomRank: 2)
!1832 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1830, atomGroup: 2, atomRank: 1)
!1833 = !DILocation(line: 54, column: 41, scope: !1728)
!1834 = !DILocation(line: 54, column: 45, scope: !1728, atomGroup: 21, atomRank: 1)
!1835 = !DILocation(line: 51, column: 15, scope: !1729, atomGroup: 22, atomRank: 2)
!1836 = !DILocation(line: 51, column: 2, scope: !1730, atomGroup: 7, atomRank: 1)
!1837 = distinct !{!1837, !1753, !1838}
!1838 = !DILocation(line: 55, column: 2, scope: !1730)
!1839 = !DILocation(line: 52, column: 775, scope: !1766, atomGroup: 14, atomRank: 2)
!1840 = !DILocation(line: 52, column: 394, scope: !1766, atomGroup: 14, atomRank: 1)
!1841 = !DILocation(line: 52, column: 782, scope: !1842)
!1842 = distinct !DILexicalBlock(scope: !1766, file: !45, line: 52, column: 781)
!1843 = !DILocation(line: 57, column: 15, scope: !1733)
!1844 = !DILocation(line: 57, column: 18, scope: !1733)
!1845 = !DILocation(line: 57, column: 12, scope: !1733)
!1846 = !DILocation(line: 57, column: 12, scope: !1733, atomGroup: 27, atomRank: 2)
!1847 = !DILocation(line: 0, scope: !1733)
!1848 = !DILocation(line: 57, column: 33, scope: !1733)
!1849 = !DILocation(line: 57, column: 31, scope: !1733)
!1850 = !DILocation(line: 57, column: 21, scope: !1733)
!1851 = !DILocation(line: 58, column: 10, scope: !1739)
!1852 = !DILocation(line: 58, column: 13, scope: !1739, atomGroup: 28, atomRank: 2)
!1853 = !DILocation(line: 58, column: 7, scope: !1739)
!1854 = !DILocation(line: 58, column: 19, scope: !1738, atomGroup: 1411, atomRank: 1)
!1855 = !DILocation(line: 58, column: 48, scope: !1737)
!1856 = !DILocation(line: 58, column: 46, scope: !1737)
!1857 = !DILocation(line: 58, column: 46, scope: !1737, atomGroup: 31, atomRank: 2)
!1858 = !DILocation(line: 0, scope: !1737)
!1859 = !DILocation(line: 58, column: 68, scope: !1737)
!1860 = !DILocation(line: 0, scope: !519, inlinedAt: !1861)
!1861 = distinct !DILocation(line: 58, column: 56, scope: !1737)
!1862 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1861, atomGroup: 2, atomRank: 2)
!1863 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1861, atomGroup: 2, atomRank: 1)
!1864 = !DILocation(line: 58, column: 55, scope: !1737, atomGroup: 32, atomRank: 1)
!1865 = !DILocation(line: 58, column: 91, scope: !1737)
!1866 = !DILocation(line: 0, scope: !519, inlinedAt: !1867)
!1867 = distinct !DILocation(line: 58, column: 79, scope: !1737)
!1868 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1867, atomGroup: 2, atomRank: 2)
!1869 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1867, atomGroup: 2, atomRank: 1)
!1870 = !DILocation(line: 58, column: 78, scope: !1737, atomGroup: 33, atomRank: 1)
!1871 = !DILocation(line: 58, column: 114, scope: !1737)
!1872 = !DILocation(line: 0, scope: !533, inlinedAt: !1873)
!1873 = distinct !DILocation(line: 58, column: 102, scope: !1737)
!1874 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1873, atomGroup: 2, atomRank: 2)
!1875 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1873, atomGroup: 2, atomRank: 1)
!1876 = !DILocation(line: 58, column: 101, scope: !1737, atomGroup: 34, atomRank: 1)
!1877 = !DILocation(line: 58, column: 137, scope: !1737)
!1878 = !DILocation(line: 0, scope: !533, inlinedAt: !1879)
!1879 = distinct !DILocation(line: 58, column: 125, scope: !1737)
!1880 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1879, atomGroup: 2, atomRank: 2)
!1881 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1879, atomGroup: 2, atomRank: 1)
!1882 = !DILocation(line: 58, column: 124, scope: !1737, atomGroup: 35, atomRank: 1)
!1883 = !DILocation(line: 58, column: 33, scope: !1738, atomGroup: 36, atomRank: 2)
!1884 = !DILocation(line: 58, column: 19, scope: !1738, atomGroup: 29, atomRank: 1)
!1885 = distinct !{!1885, !1886, !1887}
!1886 = !DILocation(line: 58, column: 3, scope: !1739)
!1887 = !DILocation(line: 58, column: 143, scope: !1739)
!1888 = !DILocation(line: 56, column: 20, scope: !1734, atomGroup: 38, atomRank: 2)
!1889 = !DILocation(line: 56, column: 2, scope: !1735, atomGroup: 26, atomRank: 1)
!1890 = distinct !{!1890, !1757, !1891}
!1891 = !DILocation(line: 59, column: 2, scope: !1735)
!1892 = !DILocation(line: 61, column: 1, scope: !1717, atomGroup: 41, atomRank: 1)
!1893 = distinct !DISubprogram(name: "td_remesh_top", scope: !8, file: !8, line: 279, type: !1894, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1905, keyInstructions: true)
!1894 = !DISubroutineType(cc: DW_CC_nocall, types: !1895)
!1895 = !{!12, !5, !142, !142, !1896, !409, !128}
!1896 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1897, size: 64)
!1897 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1898)
!1898 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdSoil", file: !8, line: 31, baseType: !1899)
!1899 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 31, size: 256, elements: !1900)
!1900 = !{!1901, !1902, !1903}
!1901 = !DIDerivedType(tag: DW_TAG_member, name: "cb", scope: !1899, file: !8, line: 31, baseType: !409, size: 64)
!1902 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !1899, file: !8, line: 31, baseType: !128, size: 64, offset: 64)
!1903 = !DIDerivedType(tag: DW_TAG_member, name: "rgb", scope: !1899, file: !8, line: 31, baseType: !1904, size: 96, offset: 128)
!1904 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !89)
!1905 = !{!1906, !1907, !1908, !1909, !1910, !1911, !1912, !1913, !1914, !1915, !1916, !1917, !1918, !1922, !1925, !1926, !1927, !1930}
!1906 = !DILocalVariable(name: "t", arg: 1, scope: !1893, file: !8, line: 279, type: !5)
!1907 = !DILocalVariable(name: "v", arg: 2, scope: !1893, file: !8, line: 279, type: !142)
!1908 = !DILocalVariable(name: "box", arg: 3, scope: !1893, file: !8, line: 279, type: !142)
!1909 = !DILocalVariable(name: "soil", arg: 4, scope: !1893, file: !8, line: 279, type: !1896)
!1910 = !DILocalVariable(name: "cb", arg: 5, scope: !1893, file: !8, line: 279, type: !409)
!1911 = !DILocalVariable(name: "user", arg: 6, scope: !1893, file: !8, line: 279, type: !128)
!1912 = !DILocalVariable(name: "i", scope: !1893, file: !8, line: 280, type: !12)
!1913 = !DILocalVariable(name: "b", scope: !1893, file: !8, line: 280, type: !59)
!1914 = !DILocalVariable(name: "x0", scope: !1893, file: !8, line: 280, type: !22)
!1915 = !DILocalVariable(name: "x1", scope: !1893, file: !8, line: 280, type: !22)
!1916 = !DILocalVariable(name: "z0", scope: !1893, file: !8, line: 280, type: !22)
!1917 = !DILocalVariable(name: "z1", scope: !1893, file: !8, line: 280, type: !22)
!1918 = !DILocalVariable(name: "s", scope: !1919, file: !8, line: 284, type: !485)
!1919 = distinct !DILexicalBlock(scope: !1920, file: !8, line: 283, column: 25)
!1920 = distinct !DILexicalBlock(scope: !1921, file: !8, line: 283, column: 2)
!1921 = distinct !DILexicalBlock(scope: !1893, file: !8, line: 283, column: 2)
!1922 = !DILocalVariable(name: "lo", scope: !1923, file: !8, line: 286, type: !22)
!1923 = distinct !DILexicalBlock(scope: !1924, file: !8, line: 285, column: 41)
!1924 = distinct !DILexicalBlock(scope: !1919, file: !8, line: 285, column: 6)
!1925 = !DILocalVariable(name: "hi", scope: !1923, file: !8, line: 286, type: !22)
!1926 = !DILocalVariable(name: "slack", scope: !1923, file: !8, line: 286, type: !22)
!1927 = !DILocalVariable(name: "j", scope: !1928, file: !8, line: 289, type: !12)
!1928 = distinct !DILexicalBlock(scope: !1929, file: !8, line: 287, column: 40)
!1929 = distinct !DILexicalBlock(scope: !1923, file: !8, line: 287, column: 7)
!1930 = !DILocalVariable(name: "next", scope: !1931, file: !8, line: 289, type: !1934)
!1931 = distinct !DILexicalBlock(scope: !1932, file: !8, line: 289, column: 34)
!1932 = distinct !DILexicalBlock(scope: !1933, file: !8, line: 289, column: 11)
!1933 = distinct !DILexicalBlock(scope: !1928, file: !8, line: 289, column: 11)
!1934 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdNext", file: !8, line: 271, baseType: !1935)
!1935 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !8, line: 271, size: 384, elements: !1936)
!1936 = !{!1937, !1938, !1939, !1940, !1941, !1942}
!1937 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !1935, file: !8, line: 271, baseType: !5, size: 64)
!1938 = !DIDerivedType(tag: DW_TAG_member, name: "cb", scope: !1935, file: !8, line: 271, baseType: !409, size: 64, offset: 64)
!1939 = !DIDerivedType(tag: DW_TAG_member, name: "user", scope: !1935, file: !8, line: 271, baseType: !128, size: 64, offset: 128)
!1940 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !1935, file: !8, line: 271, baseType: !142, size: 64, offset: 192)
!1941 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !1935, file: !8, line: 271, baseType: !12, size: 32, offset: 256)
!1942 = !DIDerivedType(tag: DW_TAG_member, name: "soil", scope: !1935, file: !8, line: 271, baseType: !1896, size: 64, offset: 320)
!1943 = !DILocation(line: 0, scope: !482, inlinedAt: !1944)
!1944 = distinct !DILocation(line: 284, column: 31, scope: !1919)
!1945 = distinct !DIAssignID()
!1946 = !DILocation(line: 0, scope: !1931)
!1947 = !DILocation(line: 0, scope: !1893)
!1948 = !DILocation(line: 281, column: 13, scope: !1949)
!1949 = distinct !DILexicalBlock(scope: !1893, file: !8, line: 281, column: 5)
!1950 = !DILocation(line: 281, column: 10, scope: !1949, atomGroup: 2, atomRank: 2)
!1951 = !DILocation(line: 281, column: 20, scope: !1949, atomGroup: 2, atomRank: 1)
!1952 = !DILocation(line: 281, column: 26, scope: !1949)
!1953 = !DILocation(line: 281, column: 23, scope: !1949, atomGroup: 3, atomRank: 2)
!1954 = !DILocation(line: 281, column: 20, scope: !1949, atomGroup: 3, atomRank: 1)
!1955 = !DILocation(line: 282, column: 12, scope: !1893)
!1956 = !DILocation(line: 282, column: 24, scope: !1893)
!1957 = !DILocation(line: 282, column: 30, scope: !1893)
!1958 = !DILocation(line: 0, scope: !519, inlinedAt: !1959)
!1959 = distinct !DILocation(line: 282, column: 17, scope: !1893)
!1960 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1959, atomGroup: 2, atomRank: 2)
!1961 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1959, atomGroup: 2, atomRank: 1)
!1962 = !DILocation(line: 0, scope: !519, inlinedAt: !1963)
!1963 = distinct !DILocation(line: 282, column: 5, scope: !1893)
!1964 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1963, atomGroup: 2, atomRank: 2)
!1965 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1963, atomGroup: 2, atomRank: 1)
!1966 = !DILocation(line: 0, scope: !533, inlinedAt: !1967)
!1967 = distinct !DILocation(line: 282, column: 53, scope: !1893)
!1968 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1967, atomGroup: 2, atomRank: 2)
!1969 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1967, atomGroup: 2, atomRank: 1)
!1970 = !DILocation(line: 0, scope: !533, inlinedAt: !1971)
!1971 = distinct !DILocation(line: 282, column: 41, scope: !1893)
!1972 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1971, atomGroup: 2, atomRank: 2)
!1973 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1971, atomGroup: 2, atomRank: 1)
!1974 = !DILocation(line: 282, column: 84, scope: !1893)
!1975 = !DILocation(line: 282, column: 96, scope: !1893)
!1976 = !DILocation(line: 282, column: 102, scope: !1893)
!1977 = !DILocation(line: 0, scope: !519, inlinedAt: !1978)
!1978 = distinct !DILocation(line: 282, column: 89, scope: !1893)
!1979 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1978, atomGroup: 2, atomRank: 2)
!1980 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1978, atomGroup: 2, atomRank: 1)
!1981 = !DILocation(line: 0, scope: !519, inlinedAt: !1982)
!1982 = distinct !DILocation(line: 282, column: 77, scope: !1893)
!1983 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !1982, atomGroup: 2, atomRank: 2)
!1984 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !1982, atomGroup: 2, atomRank: 1)
!1985 = !DILocation(line: 0, scope: !533, inlinedAt: !1986)
!1986 = distinct !DILocation(line: 282, column: 125, scope: !1893)
!1987 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1986, atomGroup: 2, atomRank: 2)
!1988 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1986, atomGroup: 2, atomRank: 1)
!1989 = !DILocation(line: 0, scope: !533, inlinedAt: !1990)
!1990 = distinct !DILocation(line: 282, column: 113, scope: !1893)
!1991 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !1990, atomGroup: 2, atomRank: 2)
!1992 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !1990, atomGroup: 2, atomRank: 1)
!1993 = !DILocation(line: 283, column: 11, scope: !1920, atomGroup: 1339, atomRank: 1)
!1994 = !DILocation(line: 283, column: 2, scope: !1921, atomGroup: 1340, atomRank: 1)
!1995 = !DILocation(line: 284, column: 19, scope: !1919, atomGroup: 12, atomRank: 2)
!1996 = !DILocation(line: 0, scope: !1919)
!1997 = !DILocation(line: 44, column: 17, scope: !482, inlinedAt: !1944)
!1998 = !DILocation(line: 44, column: 23, scope: !482, inlinedAt: !1944)
!1999 = !DILocation(line: 0, scope: !519, inlinedAt: !2000)
!2000 = distinct !DILocation(line: 44, column: 7, scope: !482, inlinedAt: !1944)
!2001 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2000, atomGroup: 2, atomRank: 2)
!2002 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2000, atomGroup: 2, atomRank: 1)
!2003 = !DILocation(line: 44, column: 30, scope: !482, inlinedAt: !1944)
!2004 = !DILocation(line: 44, column: 26, scope: !482, inlinedAt: !1944, atomGroup: 1, atomRank: 2)
!2005 = !DILocation(line: 44, column: 47, scope: !482, inlinedAt: !1944)
!2006 = !DILocation(line: 44, column: 53, scope: !482, inlinedAt: !1944)
!2007 = !DILocation(line: 0, scope: !519, inlinedAt: !2008)
!2008 = distinct !DILocation(line: 44, column: 37, scope: !482, inlinedAt: !1944)
!2009 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2008, atomGroup: 2, atomRank: 2)
!2010 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2008, atomGroup: 2, atomRank: 1)
!2011 = !DILocation(line: 44, column: 56, scope: !482, inlinedAt: !1944, atomGroup: 2, atomRank: 2)
!2012 = !DILocation(line: 0, scope: !533, inlinedAt: !2013)
!2013 = distinct !DILocation(line: 44, column: 67, scope: !482, inlinedAt: !1944)
!2014 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2013, atomGroup: 2, atomRank: 2)
!2015 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2013, atomGroup: 2, atomRank: 1)
!2016 = !DILocation(line: 44, column: 86, scope: !482, inlinedAt: !1944, atomGroup: 3, atomRank: 2)
!2017 = !DILocation(line: 0, scope: !533, inlinedAt: !2018)
!2018 = distinct !DILocation(line: 44, column: 97, scope: !482, inlinedAt: !1944)
!2019 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2018, atomGroup: 2, atomRank: 2)
!2020 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2018, atomGroup: 2, atomRank: 1)
!2021 = !DILocation(line: 44, column: 116, scope: !482, inlinedAt: !1944, atomGroup: 4, atomRank: 2)
!2022 = !DILocation(line: 285, column: 8, scope: !1924, atomGroup: 13, atomRank: 2)
!2023 = !DILocation(line: 285, column: 13, scope: !1924, atomGroup: 13, atomRank: 1)
!2024 = !DILocation(line: 286, column: 20, scope: !1923)
!2025 = !DILocation(line: 286, column: 32, scope: !1923)
!2026 = !DILocation(line: 286, column: 38, scope: !1923)
!2027 = !DILocation(line: 0, scope: !519, inlinedAt: !2028)
!2028 = distinct !DILocation(line: 286, column: 25, scope: !1923)
!2029 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2028, atomGroup: 2, atomRank: 2)
!2030 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2028, atomGroup: 2, atomRank: 1)
!2031 = !DILocation(line: 0, scope: !519, inlinedAt: !2032)
!2032 = distinct !DILocation(line: 286, column: 13, scope: !1923)
!2033 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2032, atomGroup: 2, atomRank: 2)
!2034 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2032, atomGroup: 2, atomRank: 1)
!2035 = !DILocation(line: 0, scope: !1923)
!2036 = !DILocation(line: 0, scope: !533, inlinedAt: !2037)
!2037 = distinct !DILocation(line: 286, column: 61, scope: !1923)
!2038 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2037, atomGroup: 2, atomRank: 2)
!2039 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2037, atomGroup: 2, atomRank: 1)
!2040 = !DILocation(line: 0, scope: !533, inlinedAt: !2041)
!2041 = distinct !DILocation(line: 286, column: 49, scope: !1923)
!2042 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2041, atomGroup: 2, atomRank: 2)
!2043 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2041, atomGroup: 2, atomRank: 1)
!2044 = !DILocation(line: 286, column: 98, scope: !1923)
!2045 = !DILocation(line: 286, column: 89, scope: !1923)
!2046 = !DILocation(line: 286, column: 111, scope: !1923)
!2047 = !DILocation(line: 286, column: 102, scope: !1923)
!2048 = !DILocation(line: 286, column: 101, scope: !1923)
!2049 = !DILocation(line: 286, column: 120, scope: !1923)
!2050 = !DILocation(line: 0, scope: !533, inlinedAt: !2051)
!2051 = distinct !DILocation(line: 286, column: 122, scope: !1923)
!2052 = !DILocation(line: 286, column: 121, scope: !1923)
!2053 = !DILocation(line: 286, column: 115, scope: !1923)
!2054 = !DILocation(line: 286, column: 156, scope: !1923)
!2055 = !DILocation(line: 286, column: 142, scope: !1923)
!2056 = !DILocation(line: 286, column: 161, scope: !1923, atomGroup: 19, atomRank: 2)
!2057 = !DILocation(line: 287, column: 14, scope: !1929)
!2058 = !DILocation(line: 287, column: 16, scope: !1929)
!2059 = !DILocation(line: 287, column: 9, scope: !1929, atomGroup: 20, atomRank: 2)
!2060 = !DILocation(line: 287, column: 22, scope: !1929, atomGroup: 20, atomRank: 1)
!2061 = !DILocation(line: 283, column: 15, scope: !1920)
!2062 = !DILocation(line: 289, column: 11, scope: !1933, atomGroup: 24, atomRank: 1)
!2063 = !DILocation(line: 289, scope: !1933, atomGroup: 22, atomRank: 1)
!2064 = !DILocation(line: 0, scope: !1928)
!2065 = !DILocation(line: 289, column: 24, scope: !1932)
!2066 = !DILocation(line: 289, column: 20, scope: !1932, atomGroup: 23, atomRank: 1)
!2067 = !DILocation(line: 289, column: 35, scope: !1931)
!2068 = !DILocation(line: 289, column: 47, scope: !1931, atomGroup: 25, atomRank: 1)
!2069 = distinct !DIAssignID()
!2070 = distinct !DIAssignID()
!2071 = distinct !DIAssignID()
!2072 = distinct !DIAssignID()
!2073 = !DILocation(line: 289, column: 63, scope: !1931, atomGroup: 25, atomRank: 2)
!2074 = distinct !DIAssignID()
!2075 = !DILocation(line: 289, column: 47, scope: !1931)
!2076 = distinct !DIAssignID()
!2077 = distinct !DIAssignID()
!2078 = !DILocation(line: 289, column: 90, scope: !2079)
!2079 = distinct !DILexicalBlock(scope: !1931, file: !8, line: 289, column: 75)
!2080 = !DILocation(line: 289, column: 75, scope: !2079)
!2081 = !DILocation(line: 289, column: 75, scope: !2079, atomGroup: 26, atomRank: 2)
!2082 = !DILocation(line: 289, column: 142, scope: !1932)
!2083 = !DILocation(line: 283, column: 22, scope: !1920, atomGroup: 31, atomRank: 2)
!2084 = !DILocation(line: 283, column: 11, scope: !1920, atomGroup: 10, atomRank: 1)
!2085 = !DILocation(line: 283, column: 2, scope: !1921, atomGroup: 11, atomRank: 1)
!2086 = distinct !{!2086, !2087, !2088}
!2087 = !DILocation(line: 283, column: 2, scope: !1921)
!2088 = !DILocation(line: 293, column: 2, scope: !1921)
!2089 = !DILocation(line: 295, column: 1, scope: !1893, atomGroup: 34, atomRank: 1)
!2090 = !DISubprogram(name: "fabsf", scope: !1390, file: !1390, line: 192, type: !2091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2091 = !DISubroutineType(types: !2092)
!2092 = !{!22, !22}
!2093 = distinct !DISubprogram(name: "td_remesh_one", scope: !8, file: !8, line: 194, type: !2094, scopeLine: 194, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2096, keyInstructions: true)
!2094 = !DISubroutineType(cc: DW_CC_nocall, types: !2095)
!2095 = !{!12, !485, !142, !142, !1896, !409, !128}
!2096 = !{!2097, !2098, !2099, !2100, !2101, !2102, !2103, !2108, !2109, !2110, !2111, !2112, !2113, !2114, !2115, !2116, !2117, !2118, !2119, !2120, !2121, !2122, !2123, !2124, !2125, !2126, !2127, !2128, !2129, !2130, !2131, !2132, !2133, !2134, !2135, !2136, !2137, !2138, !2139, !2140, !2144, !2147, !2148, !2149, !2153, !2154, !2155, !2156, !2160, !2161, !2164, !2165, !2166, !2167, !2168, !2172, !2173, !2174, !2175, !2179, !2180, !2184, !2185, !2186, !2190, !2194, !2195, !2199, !2203, !2204, !2205, !2206, !2209, !2210, !2211, !2213, !2214}
!2097 = !DILocalVariable(name: "s", arg: 1, scope: !2093, file: !8, line: 194, type: !485)
!2098 = !DILocalVariable(name: "tri", arg: 2, scope: !2093, file: !8, line: 194, type: !142)
!2099 = !DILocalVariable(name: "box", arg: 3, scope: !2093, file: !8, line: 194, type: !142)
!2100 = !DILocalVariable(name: "soil", arg: 4, scope: !2093, file: !8, line: 194, type: !1896)
!2101 = !DILocalVariable(name: "cb", arg: 5, scope: !2093, file: !8, line: 194, type: !409)
!2102 = !DILocalVariable(name: "user", arg: 6, scope: !2093, file: !8, line: 194, type: !128)
!2103 = !DILocalVariable(name: "rem", scope: !2093, file: !8, line: 195, type: !2104)
!2104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 7680, elements: !2105)
!2105 = !{!2106, !2107}
!2106 = !DISubrange(count: 20)
!2107 = !DISubrange(count: 12)
!2108 = !DILocalVariable(name: "p", scope: !2093, file: !8, line: 195, type: !2104)
!2109 = !DILocalVariable(name: "q", scope: !2093, file: !8, line: 195, type: !2104)
!2110 = !DILocalVariable(name: "bb", scope: !2093, file: !8, line: 195, type: !59)
!2111 = !DILocalVariable(name: "x0", scope: !2093, file: !8, line: 195, type: !22)
!2112 = !DILocalVariable(name: "x1", scope: !2093, file: !8, line: 195, type: !22)
!2113 = !DILocalVariable(name: "z0", scope: !2093, file: !8, line: 195, type: !22)
!2114 = !DILocalVariable(name: "z1", scope: !2093, file: !8, line: 195, type: !22)
!2115 = !DILocalVariable(name: "wsum", scope: !2093, file: !8, line: 195, type: !22)
!2116 = !DILocalVariable(name: "ux", scope: !2093, file: !8, line: 196, type: !22)
!2117 = !DILocalVariable(name: "uz", scope: !2093, file: !8, line: 196, type: !22)
!2118 = !DILocalVariable(name: "len", scope: !2093, file: !8, line: 196, type: !22)
!2119 = !DILocalVariable(name: "vx", scope: !2093, file: !8, line: 196, type: !22)
!2120 = !DILocalVariable(name: "vz", scope: !2093, file: !8, line: 196, type: !22)
!2121 = !DILocalVariable(name: "a0", scope: !2093, file: !8, line: 196, type: !22)
!2122 = !DILocalVariable(name: "c0", scope: !2093, file: !8, line: 196, type: !22)
!2123 = !DILocalVariable(name: "cuts", scope: !2093, file: !8, line: 196, type: !59)
!2124 = !DILocalVariable(name: "step_s", scope: !2093, file: !8, line: 196, type: !22)
!2125 = !DILocalVariable(name: "step_t", scope: !2093, file: !8, line: 196, type: !22)
!2126 = !DILocalVariable(name: "smin", scope: !2093, file: !8, line: 196, type: !22)
!2127 = !DILocalVariable(name: "smax", scope: !2093, file: !8, line: 196, type: !22)
!2128 = !DILocalVariable(name: "tmin", scope: !2093, file: !8, line: 196, type: !22)
!2129 = !DILocalVariable(name: "tmax", scope: !2093, file: !8, line: 196, type: !22)
!2130 = !DILocalVariable(name: "i", scope: !2093, file: !8, line: 197, type: !12)
!2131 = !DILocalVariable(name: "j", scope: !2093, file: !8, line: 197, type: !12)
!2132 = !DILocalVariable(name: "k", scope: !2093, file: !8, line: 197, type: !12)
!2133 = !DILocalVariable(name: "n", scope: !2093, file: !8, line: 197, type: !12)
!2134 = !DILocalVariable(name: "ns", scope: !2093, file: !8, line: 197, type: !12)
!2135 = !DILocalVariable(name: "nt", scope: !2093, file: !8, line: 197, type: !12)
!2136 = !DILocalVariable(name: "i0", scope: !2093, file: !8, line: 197, type: !12)
!2137 = !DILocalVariable(name: "i1", scope: !2093, file: !8, line: 197, type: !12)
!2138 = !DILocalVariable(name: "j0", scope: !2093, file: !8, line: 197, type: !12)
!2139 = !DILocalVariable(name: "j1", scope: !2093, file: !8, line: 197, type: !12)
!2140 = !DILocalVariable(name: "v", scope: !2141, file: !8, line: 200, type: !142)
!2141 = distinct !DILexicalBlock(scope: !2142, file: !8, line: 200, column: 18)
!2142 = distinct !DILexicalBlock(scope: !2143, file: !8, line: 200, column: 2)
!2143 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 200, column: 2)
!2144 = !DILocalVariable(name: "d0", scope: !2145, file: !8, line: 202, type: !22)
!2145 = distinct !DILexicalBlock(scope: !2146, file: !8, line: 201, column: 13)
!2146 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 201, column: 5)
!2147 = !DILocalVariable(name: "d1", scope: !2145, file: !8, line: 202, type: !22)
!2148 = !DILocalVariable(name: "d2", scope: !2145, file: !8, line: 202, type: !22)
!2149 = !DILocalVariable(name: "lx", scope: !2150, file: !8, line: 210, type: !22)
!2150 = distinct !DILexicalBlock(scope: !2151, file: !8, line: 209, column: 24)
!2151 = distinct !DILexicalBlock(scope: !2152, file: !8, line: 209, column: 2)
!2152 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 209, column: 2)
!2153 = !DILocalVariable(name: "lz", scope: !2150, file: !8, line: 210, type: !22)
!2154 = !DILocalVariable(name: "keep", scope: !2150, file: !8, line: 210, type: !12)
!2155 = !DILocalVariable(name: "m", scope: !2150, file: !8, line: 210, type: !12)
!2156 = !DILocalVariable(name: "a", scope: !2157, file: !8, line: 219, type: !22)
!2157 = distinct !DILexicalBlock(scope: !2158, file: !8, line: 219, column: 18)
!2158 = distinct !DILexicalBlock(scope: !2159, file: !8, line: 219, column: 2)
!2159 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 219, column: 2)
!2160 = !DILocalVariable(name: "c", scope: !2157, file: !8, line: 219, type: !22)
!2161 = !DILocalVariable(name: "bs0", scope: !2162, file: !8, line: 226, type: !22)
!2162 = distinct !DILexicalBlock(scope: !2163, file: !8, line: 225, column: 9)
!2163 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 225, column: 5)
!2164 = !DILocalVariable(name: "bs1", scope: !2162, file: !8, line: 226, type: !22)
!2165 = !DILocalVariable(name: "bt0", scope: !2162, file: !8, line: 226, type: !22)
!2166 = !DILocalVariable(name: "bt1", scope: !2162, file: !8, line: 226, type: !22)
!2167 = !DILocalVariable(name: "e", scope: !2162, file: !8, line: 226, type: !12)
!2168 = !DILocalVariable(name: "x", scope: !2169, file: !8, line: 227, type: !22)
!2169 = distinct !DILexicalBlock(scope: !2170, file: !8, line: 227, column: 19)
!2170 = distinct !DILexicalBlock(scope: !2171, file: !8, line: 227, column: 3)
!2171 = distinct !DILexicalBlock(scope: !2162, file: !8, line: 227, column: 3)
!2172 = !DILocalVariable(name: "z", scope: !2169, file: !8, line: 227, type: !22)
!2173 = !DILocalVariable(name: "a", scope: !2169, file: !8, line: 227, type: !22)
!2174 = !DILocalVariable(name: "c", scope: !2169, file: !8, line: 227, type: !22)
!2175 = !DILocalVariable(name: "mi", scope: !2176, file: !8, line: 234, type: !12)
!2176 = distinct !DILexicalBlock(scope: !2177, file: !8, line: 233, column: 21)
!2177 = distinct !DILexicalBlock(scope: !2178, file: !8, line: 233, column: 2)
!2178 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 233, column: 2)
!2179 = !DILocalVariable(name: "row", scope: !2176, file: !8, line: 234, type: !2104)
!2180 = !DILocalVariable(name: "g", scope: !2176, file: !8, line: 234, type: !2181)
!2181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 3264, elements: !2182)
!2182 = !{!94, !90, !2183}
!2183 = !DISubrange(count: 17)
!2184 = !DILocalVariable(name: "s0", scope: !2176, file: !8, line: 235, type: !22)
!2185 = !DILocalVariable(name: "s1", scope: !2176, file: !8, line: 235, type: !22)
!2186 = !DILocalVariable(name: "tt", scope: !2187, file: !8, line: 239, type: !22)
!2187 = distinct !DILexicalBlock(scope: !2188, file: !8, line: 238, column: 24)
!2188 = distinct !DILexicalBlock(scope: !2189, file: !8, line: 238, column: 3)
!2189 = distinct !DILexicalBlock(scope: !2176, file: !8, line: 238, column: 3)
!2190 = !DILocalVariable(name: "t0", scope: !2191, file: !8, line: 243, type: !22)
!2191 = distinct !DILexicalBlock(scope: !2192, file: !8, line: 242, column: 22)
!2192 = distinct !DILexicalBlock(scope: !2193, file: !8, line: 242, column: 3)
!2193 = distinct !DILexicalBlock(scope: !2176, file: !8, line: 242, column: 3)
!2194 = !DILocalVariable(name: "t1", scope: !2191, file: !8, line: 243, type: !22)
!2195 = !DILocalVariable(name: "f", scope: !2191, file: !8, line: 243, type: !2196)
!2196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 256, elements: !2197)
!2197 = !{!2198}
!2198 = !DISubrange(count: 8)
!2199 = !DILocalVariable(name: "c", scope: !2191, file: !8, line: 243, type: !2200)
!2200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 352, elements: !2201)
!2201 = !{!2202}
!2202 = !DISubrange(count: 11)
!2203 = !DILocalVariable(name: "m", scope: !2191, file: !8, line: 244, type: !12)
!2204 = !DILocalVariable(name: "k2", scope: !2191, file: !8, line: 244, type: !12)
!2205 = !DILocalVariable(name: "e", scope: !2191, file: !8, line: 244, type: !12)
!2206 = !DILocalVariable(name: "nx", scope: !2207, file: !8, line: 249, type: !22)
!2207 = distinct !DILexicalBlock(scope: !2208, file: !8, line: 248, column: 70)
!2208 = distinct !DILexicalBlock(scope: !2191, file: !8, line: 248, column: 7)
!2209 = !DILocalVariable(name: "nz", scope: !2207, file: !8, line: 249, type: !22)
!2210 = !DILocalVariable(name: "cut", scope: !2207, file: !8, line: 249, type: !22)
!2211 = !DILocalVariable(name: "nx", scope: !2212, file: !8, line: 257, type: !22)
!2212 = distinct !DILexicalBlock(scope: !2208, file: !8, line: 256, column: 9)
!2213 = !DILocalVariable(name: "nz", scope: !2212, file: !8, line: 257, type: !22)
!2214 = !DILocalVariable(name: "cut", scope: !2212, file: !8, line: 257, type: !22)
!2215 = distinct !DIAssignID()
!2216 = !DILocation(line: 0, scope: !2093)
!2217 = distinct !DIAssignID()
!2218 = distinct !DIAssignID()
!2219 = !DILocation(line: 0, scope: !482, inlinedAt: !2220)
!2220 = distinct !DILocation(line: 199, column: 2, scope: !2093)
!2221 = distinct !DIAssignID()
!2222 = distinct !DIAssignID()
!2223 = !DILocation(line: 0, scope: !2176)
!2224 = distinct !DIAssignID()
!2225 = distinct !DIAssignID()
!2226 = !DILocation(line: 0, scope: !2191)
!2227 = distinct !DIAssignID()
!2228 = !DILocation(line: 195, column: 2, scope: !2093)
!2229 = !DILocation(line: 196, column: 14, scope: !2093)
!2230 = !DILocation(line: 196, column: 20, scope: !2093)
!2231 = !DILocation(line: 196, column: 16, scope: !2093, atomGroup: 2, atomRank: 2)
!2232 = !DILocation(line: 196, column: 29, scope: !2093)
!2233 = !DILocation(line: 196, column: 35, scope: !2093)
!2234 = !DILocation(line: 196, column: 31, scope: !2093, atomGroup: 3, atomRank: 2)
!2235 = !DILocation(line: 196, column: 50, scope: !2093)
!2236 = !DILocation(line: 196, column: 56, scope: !2093)
!2237 = !DILocation(line: 196, column: 53, scope: !2093)
!2238 = !DILocation(line: 196, column: 42, scope: !2093, atomGroup: 4, atomRank: 2)
!2239 = !DILocation(line: 196, column: 2, scope: !2093)
!2240 = !DILocation(line: 198, column: 12, scope: !2093)
!2241 = !DILocation(line: 198, column: 26, scope: !2093)
!2242 = !DILocation(line: 198, column: 34, scope: !2093)
!2243 = !DILocation(line: 0, scope: !519, inlinedAt: !2244)
!2244 = distinct !DILocation(line: 198, column: 19, scope: !2093)
!2245 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2244, atomGroup: 2, atomRank: 2)
!2246 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2244, atomGroup: 2, atomRank: 1)
!2247 = !DILocation(line: 0, scope: !519, inlinedAt: !2248)
!2248 = distinct !DILocation(line: 198, column: 5, scope: !2093)
!2249 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2248, atomGroup: 2, atomRank: 2)
!2250 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2248, atomGroup: 2, atomRank: 1)
!2251 = !DILocation(line: 0, scope: !533, inlinedAt: !2252)
!2252 = distinct !DILocation(line: 198, column: 61, scope: !2093)
!2253 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2252, atomGroup: 2, atomRank: 2)
!2254 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2252, atomGroup: 2, atomRank: 1)
!2255 = !DILocation(line: 0, scope: !533, inlinedAt: !2256)
!2256 = distinct !DILocation(line: 198, column: 47, scope: !2093)
!2257 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2256, atomGroup: 2, atomRank: 2)
!2258 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2256, atomGroup: 2, atomRank: 1)
!2259 = !DILocation(line: 198, column: 96, scope: !2093)
!2260 = !DILocation(line: 198, column: 110, scope: !2093)
!2261 = !DILocation(line: 198, column: 118, scope: !2093)
!2262 = !DILocation(line: 0, scope: !519, inlinedAt: !2263)
!2263 = distinct !DILocation(line: 198, column: 103, scope: !2093)
!2264 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2263, atomGroup: 2, atomRank: 2)
!2265 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2263, atomGroup: 2, atomRank: 1)
!2266 = !DILocation(line: 0, scope: !519, inlinedAt: !2267)
!2267 = distinct !DILocation(line: 198, column: 89, scope: !2093)
!2268 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2267, atomGroup: 2, atomRank: 2)
!2269 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2267, atomGroup: 2, atomRank: 1)
!2270 = !DILocation(line: 0, scope: !533, inlinedAt: !2271)
!2271 = distinct !DILocation(line: 198, column: 145, scope: !2093)
!2272 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2271, atomGroup: 2, atomRank: 2)
!2273 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2271, atomGroup: 2, atomRank: 1)
!2274 = !DILocation(line: 0, scope: !533, inlinedAt: !2275)
!2275 = distinct !DILocation(line: 198, column: 131, scope: !2093)
!2276 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2275, atomGroup: 2, atomRank: 2)
!2277 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2275, atomGroup: 2, atomRank: 1)
!2278 = !DILocation(line: 44, column: 17, scope: !482, inlinedAt: !2220)
!2279 = !DILocation(line: 44, column: 23, scope: !482, inlinedAt: !2220)
!2280 = !DILocation(line: 0, scope: !519, inlinedAt: !2281)
!2281 = distinct !DILocation(line: 44, column: 7, scope: !482, inlinedAt: !2220)
!2282 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2281, atomGroup: 2, atomRank: 2)
!2283 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2281, atomGroup: 2, atomRank: 1)
!2284 = !DILocation(line: 44, column: 30, scope: !482, inlinedAt: !2220)
!2285 = !DILocation(line: 44, column: 26, scope: !482, inlinedAt: !2220, atomGroup: 1, atomRank: 2)
!2286 = !DILocation(line: 44, column: 47, scope: !482, inlinedAt: !2220)
!2287 = !DILocation(line: 44, column: 53, scope: !482, inlinedAt: !2220)
!2288 = !DILocation(line: 0, scope: !519, inlinedAt: !2289)
!2289 = distinct !DILocation(line: 44, column: 37, scope: !482, inlinedAt: !2220)
!2290 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2289, atomGroup: 2, atomRank: 2)
!2291 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2289, atomGroup: 2, atomRank: 1)
!2292 = !DILocation(line: 44, column: 56, scope: !482, inlinedAt: !2220, atomGroup: 2, atomRank: 2)
!2293 = !DILocation(line: 0, scope: !533, inlinedAt: !2294)
!2294 = distinct !DILocation(line: 44, column: 67, scope: !482, inlinedAt: !2220)
!2295 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2294, atomGroup: 2, atomRank: 2)
!2296 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2294, atomGroup: 2, atomRank: 1)
!2297 = !DILocation(line: 44, column: 86, scope: !482, inlinedAt: !2220, atomGroup: 3, atomRank: 2)
!2298 = !DILocation(line: 0, scope: !533, inlinedAt: !2299)
!2299 = distinct !DILocation(line: 44, column: 97, scope: !482, inlinedAt: !2220)
!2300 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2299, atomGroup: 2, atomRank: 2)
!2301 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2299, atomGroup: 2, atomRank: 1)
!2302 = !DILocation(line: 44, column: 116, scope: !482, inlinedAt: !2220, atomGroup: 4, atomRank: 2)
!2303 = !DILocation(line: 199, column: 23, scope: !2304, atomGroup: 10, atomRank: 2)
!2304 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 199, column: 21)
!2305 = !DILocation(line: 199, column: 30, scope: !2304, atomGroup: 10, atomRank: 1)
!2306 = !DILocation(line: 200, column: 2, scope: !2143, atomGroup: 982, atomRank: 1)
!2307 = !DILocation(line: 200, column: 36, scope: !2141, atomGroup: 18, atomRank: 2)
!2308 = !DILocation(line: 0, scope: !2141)
!2309 = !DILocation(line: 200, column: 56, scope: !2310)
!2310 = distinct !DILexicalBlock(scope: !2141, file: !8, line: 200, column: 45)
!2311 = !DILocalVariable(name: "v", arg: 1, scope: !2312, file: !8, line: 37, type: !22)
!2312 = distinct !DISubprogram(name: "td_finite", scope: !8, file: !8, line: 37, type: !1397, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2313, keyInstructions: true)
!2313 = !{!2311}
!2314 = !DILocation(line: 0, scope: !2312, inlinedAt: !2315)
!2315 = distinct !DILocation(line: 200, column: 46, scope: !2310)
!2316 = !DILocation(line: 37, column: 214, scope: !2312, inlinedAt: !2315)
!2317 = !DILocation(line: 37, column: 358, scope: !2312, inlinedAt: !2315)
!2318 = !DILocation(line: 37, column: 368, scope: !2312, inlinedAt: !2315, atomGroup: 2, atomRank: 2)
!2319 = !DILocation(line: 37, column: 373, scope: !2312, inlinedAt: !2315, atomGroup: 2, atomRank: 1)
!2320 = !DILocation(line: 37, column: 375, scope: !2312, inlinedAt: !2315)
!2321 = !DILocation(line: 37, column: 383, scope: !2312, inlinedAt: !2315)
!2322 = !DILocation(line: 200, column: 61, scope: !2310, atomGroup: 19, atomRank: 1)
!2323 = !DILocation(line: 200, column: 74, scope: !2310)
!2324 = !DILocation(line: 0, scope: !2312, inlinedAt: !2325)
!2325 = distinct !DILocation(line: 200, column: 64, scope: !2310)
!2326 = !DILocation(line: 37, column: 214, scope: !2312, inlinedAt: !2325)
!2327 = !DILocation(line: 37, column: 358, scope: !2312, inlinedAt: !2325)
!2328 = !DILocation(line: 37, column: 368, scope: !2312, inlinedAt: !2325, atomGroup: 2, atomRank: 2)
!2329 = !DILocation(line: 37, column: 373, scope: !2312, inlinedAt: !2325, atomGroup: 2, atomRank: 1)
!2330 = !DILocation(line: 37, column: 375, scope: !2312, inlinedAt: !2325)
!2331 = !DILocation(line: 37, column: 383, scope: !2312, inlinedAt: !2325)
!2332 = !DILocation(line: 200, column: 79, scope: !2310, atomGroup: 20, atomRank: 1)
!2333 = !DILocation(line: 200, column: 92, scope: !2310)
!2334 = !DILocation(line: 0, scope: !2312, inlinedAt: !2335)
!2335 = distinct !DILocation(line: 200, column: 82, scope: !2310)
!2336 = !DILocation(line: 37, column: 214, scope: !2312, inlinedAt: !2335)
!2337 = !DILocation(line: 37, column: 358, scope: !2312, inlinedAt: !2335)
!2338 = !DILocation(line: 37, column: 368, scope: !2312, inlinedAt: !2335, atomGroup: 2, atomRank: 2)
!2339 = !DILocation(line: 37, column: 373, scope: !2312, inlinedAt: !2335, atomGroup: 2, atomRank: 1)
!2340 = !DILocation(line: 37, column: 375, scope: !2312, inlinedAt: !2335)
!2341 = !DILocation(line: 37, column: 383, scope: !2312, inlinedAt: !2335)
!2342 = !DILocation(line: 200, column: 79, scope: !2310, atomGroup: 21, atomRank: 1)
!2343 = !DILocation(line: 200, column: 125, scope: !2141)
!2344 = !DILocation(line: 200, column: 130, scope: !2141)
!2345 = !DILocation(line: 200, column: 135, scope: !2141)
!2346 = !DILocalVariable(name: "s", arg: 1, scope: !2347, file: !8, line: 130, type: !485)
!2347 = distinct !DISubprogram(name: "td_weight", scope: !8, file: !8, line: 130, type: !2348, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2350, keyInstructions: true)
!2348 = !DISubroutineType(types: !2349)
!2349 = !{!22, !485, !22, !22, !22}
!2350 = !{!2346, !2351, !2352, !2353, !2354, !2355, !2356}
!2351 = !DILocalVariable(name: "x", arg: 2, scope: !2347, file: !8, line: 130, type: !22)
!2352 = !DILocalVariable(name: "y", arg: 3, scope: !2347, file: !8, line: 130, type: !22)
!2353 = !DILocalVariable(name: "z", arg: 4, scope: !2347, file: !8, line: 130, type: !22)
!2354 = !DILocalVariable(name: "dy", scope: !2347, file: !8, line: 131, type: !22)
!2355 = !DILocalVariable(name: "up", scope: !2347, file: !8, line: 131, type: !22)
!2356 = !DILocalVariable(name: "down", scope: !2347, file: !8, line: 131, type: !22)
!2357 = !DILocation(line: 0, scope: !2347, inlinedAt: !2358)
!2358 = distinct !DILocation(line: 200, column: 113, scope: !2141)
!2359 = !DILocation(line: 131, column: 17, scope: !2347, inlinedAt: !2358)
!2360 = !DILocation(line: 131, column: 23, scope: !2347, inlinedAt: !2358)
!2361 = !DILocation(line: 131, column: 32, scope: !2347, inlinedAt: !2358)
!2362 = !DILocation(line: 131, column: 28, scope: !2347, inlinedAt: !2358)
!2363 = !DILocation(line: 131, column: 25, scope: !2347, inlinedAt: !2358)
!2364 = !DILocation(line: 131, column: 19, scope: !2347, inlinedAt: !2358)
!2365 = !DILocation(line: 131, column: 39, scope: !2347, inlinedAt: !2358)
!2366 = !DILocation(line: 131, column: 48, scope: !2347, inlinedAt: !2358)
!2367 = !DILocation(line: 131, column: 44, scope: !2347, inlinedAt: !2358)
!2368 = !DILocation(line: 131, column: 41, scope: !2347, inlinedAt: !2358)
!2369 = !DILocation(line: 131, column: 35, scope: !2347, inlinedAt: !2358)
!2370 = !DILocation(line: 131, column: 12, scope: !2347, inlinedAt: !2358, atomGroup: 1, atomRank: 2)
!2371 = !DILocation(line: 131, column: 73, scope: !2347, inlinedAt: !2358)
!2372 = !DILocation(line: 131, column: 69, scope: !2347, inlinedAt: !2358)
!2373 = !DILocation(line: 131, column: 74, scope: !2347, inlinedAt: !2358, atomGroup: 2, atomRank: 2)
!2374 = !DILocation(line: 131, column: 95, scope: !2347, inlinedAt: !2358)
!2375 = !DILocation(line: 131, column: 100, scope: !2347, inlinedAt: !2358, atomGroup: 3, atomRank: 2)
!2376 = !DILocation(line: 132, column: 8, scope: !2377, inlinedAt: !2358)
!2377 = distinct !DILexicalBlock(scope: !2347, file: !8, line: 132, column: 5)
!2378 = !DILocation(line: 132, column: 7, scope: !2377, inlinedAt: !2358, atomGroup: 4, atomRank: 2)
!2379 = !DILocation(line: 132, column: 7, scope: !2377, inlinedAt: !2358, atomGroup: 4, atomRank: 1)
!2380 = !DILocation(line: 132, column: 31, scope: !2377, inlinedAt: !2358)
!2381 = !DILocation(line: 132, column: 34, scope: !2377, inlinedAt: !2358)
!2382 = !DILocation(line: 132, column: 38, scope: !2377, inlinedAt: !2358)
!2383 = !DILocation(line: 132, column: 29, scope: !2377, inlinedAt: !2358)
!2384 = !DILocalVariable(name: "a", arg: 1, scope: !2385, file: !8, line: 36, type: !22)
!2385 = distinct !DISubprogram(name: "td_clamp", scope: !8, file: !8, line: 36, type: !2386, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2388, keyInstructions: true)
!2386 = !DISubroutineType(types: !2387)
!2387 = !{!22, !22, !22, !22}
!2388 = !{!2384, !2389, !2390}
!2389 = !DILocalVariable(name: "l", arg: 2, scope: !2385, file: !8, line: 36, type: !22)
!2390 = !DILocalVariable(name: "h", arg: 3, scope: !2385, file: !8, line: 36, type: !22)
!2391 = !DILocation(line: 0, scope: !2385, inlinedAt: !2392)
!2392 = distinct !DILocation(line: 132, column: 19, scope: !2377, inlinedAt: !2358)
!2393 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !2392, atomGroup: 2, atomRank: 2)
!2394 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !2392, atomGroup: 2, atomRank: 1)
!2395 = !DILocation(line: 132, column: 12, scope: !2377, inlinedAt: !2358, atomGroup: 5, atomRank: 1)
!2396 = !DILocation(line: 133, column: 7, scope: !2397, inlinedAt: !2358, atomGroup: 6, atomRank: 2)
!2397 = distinct !DILexicalBlock(scope: !2347, file: !8, line: 133, column: 5)
!2398 = !DILocation(line: 133, column: 7, scope: !2397, inlinedAt: !2358, atomGroup: 6, atomRank: 1)
!2399 = !DILocation(line: 133, column: 34, scope: !2397, inlinedAt: !2358)
!2400 = !DILocation(line: 133, column: 40, scope: !2397, inlinedAt: !2358)
!2401 = !DILocation(line: 133, column: 30, scope: !2397, inlinedAt: !2358)
!2402 = !DILocation(line: 0, scope: !2385, inlinedAt: !2403)
!2403 = distinct !DILocation(line: 133, column: 20, scope: !2397, inlinedAt: !2358)
!2404 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !2403, atomGroup: 2, atomRank: 2)
!2405 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !2403, atomGroup: 2, atomRank: 1)
!2406 = !DILocation(line: 133, column: 13, scope: !2397, inlinedAt: !2358, atomGroup: 7, atomRank: 1)
!2407 = !DILocation(line: 200, column: 111, scope: !2141, atomGroup: 23, atomRank: 2)
!2408 = !DILocation(line: 200, column: 15, scope: !2142, atomGroup: 24, atomRank: 2)
!2409 = !DILocation(line: 200, column: 11, scope: !2142, atomGroup: 16, atomRank: 1)
!2410 = !DILocation(line: 200, column: 2, scope: !2143, atomGroup: 17, atomRank: 1)
!2411 = distinct !{!2411, !2412, !2413}
!2412 = !DILocation(line: 200, column: 2, scope: !2143)
!2413 = !DILocation(line: 200, column: 141, scope: !2143)
!2414 = !DILocation(line: 201, column: 9, scope: !2146, atomGroup: 26, atomRank: 2)
!2415 = !DILocation(line: 201, column: 9, scope: !2146, atomGroup: 26, atomRank: 1)
!2416 = !DILocation(line: 202, column: 12, scope: !2145)
!2417 = !DILocation(line: 202, column: 33, scope: !2145)
!2418 = !DILocation(line: 202, column: 39, scope: !2145)
!2419 = !DILocation(line: 202, column: 31, scope: !2145)
!2420 = !DILocation(line: 202, column: 25, scope: !2145)
!2421 = !DILocation(line: 202, column: 54, scope: !2145)
!2422 = !DILocation(line: 202, column: 60, scope: !2145)
!2423 = !DILocation(line: 202, column: 52, scope: !2145)
!2424 = !DILocation(line: 202, column: 46, scope: !2145)
!2425 = !DILocation(line: 202, column: 18, scope: !2145, atomGroup: 27, atomRank: 2)
!2426 = !DILocation(line: 0, scope: !2145)
!2427 = !DILocation(line: 202, column: 72, scope: !2145)
!2428 = !DILocation(line: 202, column: 94, scope: !2145)
!2429 = !DILocation(line: 202, column: 101, scope: !2145)
!2430 = !DILocation(line: 202, column: 92, scope: !2145)
!2431 = !DILocation(line: 202, column: 86, scope: !2145)
!2432 = !DILocation(line: 202, column: 116, scope: !2145)
!2433 = !DILocation(line: 202, column: 123, scope: !2145)
!2434 = !DILocation(line: 202, column: 114, scope: !2145)
!2435 = !DILocation(line: 202, column: 108, scope: !2145)
!2436 = !DILocation(line: 202, column: 79, scope: !2145, atomGroup: 28, atomRank: 2)
!2437 = !DILocation(line: 202, column: 135, scope: !2145)
!2438 = !DILocation(line: 202, column: 157, scope: !2145)
!2439 = !DILocation(line: 202, column: 164, scope: !2145)
!2440 = !DILocation(line: 202, column: 155, scope: !2145)
!2441 = !DILocation(line: 202, column: 149, scope: !2145)
!2442 = !DILocation(line: 202, column: 179, scope: !2145)
!2443 = !DILocation(line: 202, column: 186, scope: !2145)
!2444 = !DILocation(line: 202, column: 177, scope: !2145)
!2445 = !DILocation(line: 202, column: 171, scope: !2145)
!2446 = !DILocation(line: 202, column: 142, scope: !2145, atomGroup: 29, atomRank: 2)
!2447 = !DILocation(line: 203, column: 9, scope: !2448, atomGroup: 30, atomRank: 2)
!2448 = distinct !DILexicalBlock(scope: !2145, file: !8, line: 203, column: 6)
!2449 = !DILocation(line: 203, column: 11, scope: !2448, atomGroup: 30, atomRank: 1)
!2450 = !DILocation(line: 203, column: 29, scope: !2448, atomGroup: 33, atomRank: 2)
!2451 = !DILocation(line: 203, column: 31, scope: !2448, atomGroup: 33, atomRank: 1)
!2452 = !DILocation(line: 205, column: 8, scope: !2453, atomGroup: 37, atomRank: 2)
!2453 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 205, column: 5)
!2454 = !DILocation(line: 205, column: 8, scope: !2453, atomGroup: 37, atomRank: 1)
!2455 = !DILocation(line: 206, column: 23, scope: !2093)
!2456 = !DILocation(line: 206, column: 32, scope: !2093)
!2457 = !DILocation(line: 206, column: 26, scope: !2093, atomGroup: 45, atomRank: 2)
!2458 = !DILocation(line: 206, column: 53, scope: !2093)
!2459 = !DILocation(line: 206, column: 47, scope: !2093, atomGroup: 46, atomRank: 2)
!2460 = !DILocation(line: 207, column: 12, scope: !2093, atomGroup: 47, atomRank: 2)
!2461 = !DILocation(line: 207, column: 9, scope: !2093, atomGroup: 47, atomRank: 1)
!2462 = distinct !DIAssignID()
!2463 = !DILocation(line: 207, column: 28, scope: !2093)
!2464 = !DILocation(line: 207, column: 32, scope: !2093, atomGroup: 48, atomRank: 2)
!2465 = !DILocation(line: 207, column: 18, scope: !2093)
!2466 = !DILocation(line: 207, column: 25, scope: !2093, atomGroup: 48, atomRank: 1)
!2467 = distinct !DIAssignID()
!2468 = !DILocation(line: 207, column: 48, scope: !2093, atomGroup: 49, atomRank: 2)
!2469 = !DILocation(line: 207, column: 38, scope: !2093)
!2470 = !DILocation(line: 207, column: 45, scope: !2093, atomGroup: 49, atomRank: 1)
!2471 = distinct !DIAssignID()
!2472 = !DILocation(line: 207, column: 64, scope: !2093, atomGroup: 50, atomRank: 2)
!2473 = !DILocation(line: 207, column: 54, scope: !2093)
!2474 = !DILocation(line: 207, column: 61, scope: !2093, atomGroup: 50, atomRank: 1)
!2475 = distinct !DIAssignID()
!2476 = !DILocalVariable(name: "d", arg: 1, scope: !2477, file: !8, line: 33, type: !128)
!2477 = distinct !DISubprogram(name: "td_copy", scope: !8, file: !8, line: 33, type: !2478, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2480, keyInstructions: true)
!2478 = !DISubroutineType(types: !2479)
!2479 = !{null, !128, !126, !12}
!2480 = !{!2476, !2481, !2482, !2483, !2485}
!2481 = !DILocalVariable(name: "s", arg: 2, scope: !2477, file: !8, line: 33, type: !126)
!2482 = !DILocalVariable(name: "n", arg: 3, scope: !2477, file: !8, line: 33, type: !12)
!2483 = !DILocalVariable(name: "a", scope: !2477, file: !8, line: 33, type: !2484)
!2484 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !674, size: 64)
!2485 = !DILocalVariable(name: "b", scope: !2477, file: !8, line: 33, type: !672)
!2486 = !DILocation(line: 0, scope: !2477, inlinedAt: !2487)
!2487 = distinct !DILocation(line: 208, column: 2, scope: !2093)
!2488 = !DILocation(line: 33, column: 90, scope: !2477, inlinedAt: !2487, atomGroup: 330, atomRank: 1)
!2489 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2487, atomGroup: 7, atomRank: 2)
!2490 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2487, atomGroup: 6, atomRank: 2)
!2491 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2487, atomGroup: 6, atomRank: 1)
!2492 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2487, atomGroup: 1563, atomRank: 2)
!2493 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2487, atomGroup: 1564, atomRank: 2)
!2494 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2487, atomGroup: 1564, atomRank: 1)
!2495 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2487, atomGroup: 1568, atomRank: 2)
!2496 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2487, atomGroup: 1569, atomRank: 2)
!2497 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2487, atomGroup: 1569, atomRank: 1)
!2498 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2487, atomGroup: 1573, atomRank: 2)
!2499 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2487, atomGroup: 1574, atomRank: 2)
!2500 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2487, atomGroup: 1574, atomRank: 1)
!2501 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2487, atomGroup: 1578, atomRank: 2)
!2502 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2487, atomGroup: 1579, atomRank: 2)
!2503 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2487, atomGroup: 1580, atomRank: 2)
!2504 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2487, atomGroup: 1579, atomRank: 1)
!2505 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2487, atomGroup: 1583, atomRank: 2)
!2506 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2487, atomGroup: 1584, atomRank: 2)
!2507 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2487, atomGroup: 1585, atomRank: 2)
!2508 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2487, atomGroup: 1584, atomRank: 1)
!2509 = !DILocation(line: 33, column: 99, scope: !2477, inlinedAt: !2487, atomGroup: 1586, atomRank: 1)
!2510 = !DILocation(line: 33, column: 90, scope: !2477, inlinedAt: !2487, atomGroup: 1587, atomRank: 1)
!2511 = distinct !{!2511, !2512, !2513}
!2512 = !DILocation(line: 33, column: 90, scope: !2477, inlinedAt: !2487)
!2513 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2487)
!2514 = !DILocation(line: 206, column: 5, scope: !2093, atomGroup: 43, atomRank: 2)
!2515 = !DILocation(line: 209, column: 2, scope: !2152)
!2516 = !DILocation(line: 210, column: 13, scope: !2150, atomGroup: 55, atomRank: 2)
!2517 = !DILocation(line: 210, column: 12, scope: !2150, atomGroup: 55, atomRank: 1)
!2518 = !DILocation(line: 0, scope: !2150)
!2519 = !DILocation(line: 210, column: 25, scope: !2150, atomGroup: 57, atomRank: 1)
!2520 = !DILocation(line: 210, column: 44, scope: !2150)
!2521 = !DILocation(line: 210, column: 44, scope: !2150, atomGroup: 58, atomRank: 2)
!2522 = !DILocation(line: 210, column: 79, scope: !2150)
!2523 = !DILocation(line: 210, column: 57, scope: !2150, atomGroup: 59, atomRank: 2)
!2524 = !DILocation(line: 211, column: 7, scope: !2525, atomGroup: 60, atomRank: 2)
!2525 = distinct !DILexicalBlock(scope: !2150, file: !8, line: 211, column: 6)
!2526 = !DILocation(line: 211, column: 7, scope: !2525, atomGroup: 60, atomRank: 1)
!2527 = !DILocation(line: 211, column: 11, scope: !2525)
!2528 = !DILocation(line: 212, column: 5, scope: !2150, atomGroup: 61, atomRank: 2)
!2529 = !DILocation(line: 0, scope: !2477, inlinedAt: !2530)
!2530 = distinct !DILocation(line: 212, column: 41, scope: !2150)
!2531 = !DILocation(line: 33, column: 99, scope: !2477, inlinedAt: !2530, atomGroup: 329, atomRank: 1)
!2532 = !DILocation(line: 33, column: 90, scope: !2477, inlinedAt: !2530, atomGroup: 330, atomRank: 1)
!2533 = !DILocation(line: 212, column: 59, scope: !2150)
!2534 = !DILocation(line: 33, column: 90, scope: !2477, inlinedAt: !2530)
!2535 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 1588, atomRank: 2)
!2536 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 1589, atomRank: 2)
!2537 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 1590, atomRank: 2)
!2538 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 1589, atomRank: 1)
!2539 = !DILocation(line: 33, column: 90, scope: !2477, inlinedAt: !2530, atomGroup: 1592, atomRank: 1)
!2540 = distinct !{!2540, !2541}
!2541 = !{!"llvm.loop.unroll.disable"}
!2542 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 7, atomRank: 2)
!2543 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 6, atomRank: 2)
!2544 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 8, atomRank: 2)
!2545 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 6, atomRank: 1)
!2546 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 1593, atomRank: 2)
!2547 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 1594, atomRank: 2)
!2548 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 1595, atomRank: 2)
!2549 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 1594, atomRank: 1)
!2550 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 1598, atomRank: 2)
!2551 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 1599, atomRank: 2)
!2552 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 1600, atomRank: 2)
!2553 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 1599, atomRank: 1)
!2554 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 1603, atomRank: 2)
!2555 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 1604, atomRank: 2)
!2556 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 1605, atomRank: 2)
!2557 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 1604, atomRank: 1)
!2558 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 1608, atomRank: 2)
!2559 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 1609, atomRank: 2)
!2560 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 1610, atomRank: 2)
!2561 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 1609, atomRank: 1)
!2562 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 1613, atomRank: 2)
!2563 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 1614, atomRank: 2)
!2564 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 1615, atomRank: 2)
!2565 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 1614, atomRank: 1)
!2566 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 1618, atomRank: 2)
!2567 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 1619, atomRank: 2)
!2568 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 1620, atomRank: 2)
!2569 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 1619, atomRank: 1)
!2570 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530, atomGroup: 1623, atomRank: 2)
!2571 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !2530, atomGroup: 1624, atomRank: 2)
!2572 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !2530, atomGroup: 1625, atomRank: 2)
!2573 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !2530, atomGroup: 1624, atomRank: 1)
!2574 = !DILocation(line: 33, column: 99, scope: !2477, inlinedAt: !2530, atomGroup: 1626, atomRank: 1)
!2575 = !DILocation(line: 33, column: 90, scope: !2477, inlinedAt: !2530, atomGroup: 1627, atomRank: 1)
!2576 = distinct !{!2576, !2534, !2577}
!2577 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !2530)
!2578 = !DILocation(line: 209, column: 21, scope: !2151, atomGroup: 63, atomRank: 2)
!2579 = !DILocation(line: 209, column: 11, scope: !2151, atomGroup: 52, atomRank: 2)
!2580 = !DILocation(line: 209, column: 13, scope: !2151, atomGroup: 52, atomRank: 1)
!2581 = !DILocation(line: 209, column: 2, scope: !2152, atomGroup: 53, atomRank: 1)
!2582 = distinct !{!2582, !2515, !2583}
!2583 = !DILocation(line: 213, column: 2, scope: !2152)
!2584 = !DILocation(line: 214, column: 6, scope: !2585, atomGroup: 65, atomRank: 2)
!2585 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 214, column: 5)
!2586 = !DILocation(line: 214, column: 6, scope: !2585, atomGroup: 65, atomRank: 1)
!2587 = !DILocation(line: 215, column: 19, scope: !2093)
!2588 = !DILocation(line: 215, column: 20, scope: !2093)
!2589 = !DILocation(line: 215, column: 10, scope: !2093, atomGroup: 67, atomRank: 3)
!2590 = !DILocation(line: 215, column: 5, scope: !2093, atomGroup: 67, atomRank: 2)
!2591 = !DILocation(line: 215, column: 41, scope: !2592, atomGroup: 68, atomRank: 1)
!2592 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 215, column: 39)
!2593 = !DILocation(line: 215, column: 54, scope: !2594, atomGroup: 70, atomRank: 1)
!2594 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 215, column: 52)
!2595 = !DILocation(line: 216, column: 26, scope: !2093)
!2596 = !DILocation(line: 216, column: 22, scope: !2093)
!2597 = !DILocation(line: 216, column: 20, scope: !2093)
!2598 = !DILocation(line: 216, column: 37, scope: !2093)
!2599 = !DILocation(line: 216, column: 36, scope: !2093)
!2600 = !DILocation(line: 216, column: 28, scope: !2093)
!2601 = !DILocation(line: 216, column: 10, scope: !2093, atomGroup: 72, atomRank: 3)
!2602 = !DILocation(line: 217, column: 19, scope: !2093)
!2603 = !DILocation(line: 218, column: 12, scope: !2093)
!2604 = !DILocation(line: 218, column: 21, scope: !2093)
!2605 = !DILocation(line: 218, column: 25, scope: !2093)
!2606 = !DILocation(line: 218, column: 34, scope: !2093)
!2607 = !DILocation(line: 218, column: 24, scope: !2093, atomGroup: 79, atomRank: 2)
!2608 = !DILocation(line: 218, column: 70, scope: !2093)
!2609 = !DILocation(line: 218, column: 60, scope: !2093, atomGroup: 81, atomRank: 2)
!2610 = !DILocation(line: 219, column: 11, scope: !2158, atomGroup: 84, atomRank: 1)
!2611 = !DILocation(line: 219, column: 2, scope: !2159, atomGroup: 986, atomRank: 1)
!2612 = !DILocation(line: 219, column: 27, scope: !2157)
!2613 = !DILocation(line: 219, column: 36, scope: !2157)
!2614 = !DILocation(line: 219, column: 40, scope: !2157)
!2615 = !DILocation(line: 219, column: 49, scope: !2157)
!2616 = !DILocation(line: 219, column: 39, scope: !2157, atomGroup: 86, atomRank: 2)
!2617 = !DILocation(line: 0, scope: !2157)
!2618 = !DILocation(line: 219, column: 77, scope: !2157)
!2619 = !DILocation(line: 219, column: 67, scope: !2157, atomGroup: 87, atomRank: 2)
!2620 = !DILocation(line: 0, scope: !519, inlinedAt: !2621)
!2621 = distinct !DILocation(line: 219, column: 86, scope: !2157)
!2622 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2621, atomGroup: 2, atomRank: 2)
!2623 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2621, atomGroup: 2, atomRank: 1)
!2624 = !DILocation(line: 0, scope: !533, inlinedAt: !2625)
!2625 = distinct !DILocation(line: 219, column: 106, scope: !2157)
!2626 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2625, atomGroup: 2, atomRank: 2)
!2627 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2625, atomGroup: 2, atomRank: 1)
!2628 = !DILocation(line: 0, scope: !519, inlinedAt: !2629)
!2629 = distinct !DILocation(line: 219, column: 126, scope: !2157)
!2630 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2629, atomGroup: 2, atomRank: 2)
!2631 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2629, atomGroup: 2, atomRank: 1)
!2632 = !DILocation(line: 0, scope: !533, inlinedAt: !2633)
!2633 = distinct !DILocation(line: 219, column: 146, scope: !2157)
!2634 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2633, atomGroup: 2, atomRank: 2)
!2635 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2633, atomGroup: 2, atomRank: 1)
!2636 = !DILocation(line: 219, column: 15, scope: !2158, atomGroup: 92, atomRank: 2)
!2637 = !DILocation(line: 219, column: 2, scope: !2159, atomGroup: 85, atomRank: 1)
!2638 = distinct !{!2638, !2639, !2640}
!2639 = !DILocation(line: 219, column: 2, scope: !2159)
!2640 = !DILocation(line: 219, column: 161, scope: !2159)
!2641 = !DILocation(line: 216, column: 5, scope: !2093, atomGroup: 72, atomRank: 2)
!2642 = !DILocation(line: 216, column: 47, scope: !2643, atomGroup: 73, atomRank: 1)
!2643 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 216, column: 45)
!2644 = !DILocation(line: 216, column: 62, scope: !2645, atomGroup: 75, atomRank: 1)
!2645 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 216, column: 60)
!2646 = !DILocation(line: 217, column: 15, scope: !2093)
!2647 = !DILocation(line: 217, column: 13, scope: !2093)
!2648 = !DILocation(line: 217, column: 22, scope: !2093)
!2649 = !DILocation(line: 217, column: 21, scope: !2093, atomGroup: 77, atomRank: 2)
!2650 = !DILocation(line: 217, column: 38, scope: !2093, atomGroup: 78, atomRank: 2)
!2651 = !DILocation(line: 220, column: 22, scope: !2093)
!2652 = !DILocation(line: 220, column: 31, scope: !2093)
!2653 = !DILocation(line: 220, column: 10, scope: !2093, atomGroup: 94, atomRank: 3)
!2654 = !DILocation(line: 220, column: 5, scope: !2093, atomGroup: 94, atomRank: 2)
!2655 = !DILocation(line: 220, column: 60, scope: !2093)
!2656 = !DILocation(line: 220, column: 69, scope: !2093)
!2657 = !DILocation(line: 220, column: 48, scope: !2093, atomGroup: 95, atomRank: 3)
!2658 = !DILocation(line: 220, column: 43, scope: !2093, atomGroup: 95, atomRank: 2)
!2659 = !DILocation(line: 220, column: 98, scope: !2093)
!2660 = !DILocation(line: 220, column: 107, scope: !2093)
!2661 = !DILocation(line: 220, column: 86, scope: !2093, atomGroup: 96, atomRank: 3)
!2662 = !DILocation(line: 220, column: 81, scope: !2093, atomGroup: 96, atomRank: 2)
!2663 = !DILocation(line: 220, column: 136, scope: !2093)
!2664 = !DILocation(line: 220, column: 145, scope: !2093)
!2665 = !DILocation(line: 220, column: 124, scope: !2093, atomGroup: 97, atomRank: 3)
!2666 = !DILocation(line: 220, column: 119, scope: !2093, atomGroup: 97, atomRank: 2)
!2667 = !DILocation(line: 221, column: 7, scope: !2668, atomGroup: 98, atomRank: 1)
!2668 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 221, column: 5)
!2669 = !DILocation(line: 222, column: 7, scope: !2670, atomGroup: 100, atomRank: 1)
!2670 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 222, column: 5)
!2671 = !DILocation(line: 223, column: 10, scope: !2672)
!2672 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 223, column: 5)
!2673 = !DILocation(line: 223, column: 7, scope: !2672, atomGroup: 102, atomRank: 1)
!2674 = !DILocation(line: 224, column: 10, scope: !2675)
!2675 = distinct !DILexicalBlock(scope: !2093, file: !8, line: 224, column: 5)
!2676 = !DILocation(line: 224, column: 7, scope: !2675, atomGroup: 104, atomRank: 1)
!2677 = !DILocation(line: 225, column: 5, scope: !2163, atomGroup: 106, atomRank: 2)
!2678 = !DILocation(line: 225, column: 5, scope: !2163, atomGroup: 106, atomRank: 1)
!2679 = !DILocation(line: 0, scope: !2162)
!2680 = !DILocation(line: 227, column: 28, scope: !2169, atomGroup: 114, atomRank: 2)
!2681 = !DILocation(line: 0, scope: !2169)
!2682 = !DILocation(line: 227, column: 45, scope: !2169)
!2683 = !DILocation(line: 227, column: 45, scope: !2169, atomGroup: 115, atomRank: 2)
!2684 = !DILocation(line: 227, column: 63, scope: !2169)
!2685 = !DILocation(line: 227, column: 68, scope: !2169)
!2686 = !DILocation(line: 227, column: 66, scope: !2169, atomGroup: 116, atomRank: 2)
!2687 = !DILocation(line: 227, column: 80, scope: !2169)
!2688 = !DILocation(line: 227, column: 78, scope: !2169, atomGroup: 117, atomRank: 2)
!2689 = !DILocation(line: 0, scope: !519, inlinedAt: !2690)
!2690 = distinct !DILocation(line: 227, column: 88, scope: !2169)
!2691 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2690, atomGroup: 2, atomRank: 2)
!2692 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2690, atomGroup: 2, atomRank: 1)
!2693 = !DILocation(line: 0, scope: !533, inlinedAt: !2694)
!2694 = distinct !DILocation(line: 227, column: 106, scope: !2169)
!2695 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2694, atomGroup: 2, atomRank: 2)
!2696 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2694, atomGroup: 2, atomRank: 1)
!2697 = !DILocation(line: 0, scope: !519, inlinedAt: !2698)
!2698 = distinct !DILocation(line: 227, column: 124, scope: !2169)
!2699 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2698, atomGroup: 2, atomRank: 2)
!2700 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2698, atomGroup: 2, atomRank: 1)
!2701 = !DILocation(line: 0, scope: !533, inlinedAt: !2702)
!2702 = distinct !DILocation(line: 227, column: 142, scope: !2169)
!2703 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2702, atomGroup: 2, atomRank: 2)
!2704 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2702, atomGroup: 2, atomRank: 1)
!2705 = !DILocation(line: 227, column: 28, scope: !2169)
!2706 = !DILocation(line: 227, column: 28, scope: !2169, atomGroup: 1003, atomRank: 2)
!2707 = !DILocation(line: 227, column: 66, scope: !2169, atomGroup: 1005, atomRank: 2)
!2708 = !DILocation(line: 227, column: 78, scope: !2169, atomGroup: 1006, atomRank: 2)
!2709 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2690, atomGroup: 1007, atomRank: 2)
!2710 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2690, atomGroup: 1007, atomRank: 1)
!2711 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2694, atomGroup: 1008, atomRank: 2)
!2712 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2694, atomGroup: 1008, atomRank: 1)
!2713 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2698, atomGroup: 1009, atomRank: 2)
!2714 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2698, atomGroup: 1009, atomRank: 1)
!2715 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2702, atomGroup: 1010, atomRank: 2)
!2716 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2702, atomGroup: 1010, atomRank: 1)
!2717 = !DILocation(line: 227, column: 45, scope: !2169, atomGroup: 1015, atomRank: 2)
!2718 = !DILocation(line: 227, column: 66, scope: !2169, atomGroup: 1016, atomRank: 2)
!2719 = !DILocation(line: 227, column: 78, scope: !2169, atomGroup: 1017, atomRank: 2)
!2720 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2690, atomGroup: 1018, atomRank: 2)
!2721 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2690, atomGroup: 1018, atomRank: 1)
!2722 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2694, atomGroup: 1019, atomRank: 2)
!2723 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2694, atomGroup: 1019, atomRank: 1)
!2724 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2698, atomGroup: 1020, atomRank: 2)
!2725 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2698, atomGroup: 1020, atomRank: 1)
!2726 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2702, atomGroup: 1021, atomRank: 2)
!2727 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2702, atomGroup: 1021, atomRank: 1)
!2728 = !DILocation(line: 227, column: 66, scope: !2169, atomGroup: 1027, atomRank: 2)
!2729 = !DILocation(line: 227, column: 78, scope: !2169, atomGroup: 1028, atomRank: 2)
!2730 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2690, atomGroup: 1029, atomRank: 2)
!2731 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2690, atomGroup: 1029, atomRank: 1)
!2732 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2694, atomGroup: 1030, atomRank: 2)
!2733 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2694, atomGroup: 1030, atomRank: 1)
!2734 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !2698, atomGroup: 1031, atomRank: 2)
!2735 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !2698, atomGroup: 1031, atomRank: 1)
!2736 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !2702, atomGroup: 1032, atomRank: 2)
!2737 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !2702, atomGroup: 1032, atomRank: 1)
!2738 = !DILocation(line: 228, column: 17, scope: !2739)
!2739 = distinct !DILexicalBlock(scope: !2162, file: !8, line: 228, column: 6)
!2740 = !DILocation(line: 228, column: 9, scope: !2739, atomGroup: 124, atomRank: 2)
!2741 = !DILocation(line: 228, column: 24, scope: !2739, atomGroup: 124, atomRank: 1)
!2742 = !DILocation(line: 229, column: 21, scope: !2162)
!2743 = !DILocation(line: 229, column: 30, scope: !2162)
!2744 = !DILocation(line: 229, column: 10, scope: !2162)
!2745 = !DILocation(line: 229, column: 5, scope: !2162)
!2746 = !DILocation(line: 229, column: 38, scope: !2162, atomGroup: 129, atomRank: 2)
!2747 = !DILocation(line: 229, column: 45, scope: !2748, atomGroup: 130, atomRank: 1)
!2748 = distinct !DILexicalBlock(scope: !2162, file: !8, line: 229, column: 44)
!2749 = !DILocation(line: 229, column: 72, scope: !2162)
!2750 = !DILocation(line: 229, column: 81, scope: !2162)
!2751 = !DILocation(line: 229, column: 61, scope: !2162)
!2752 = !DILocation(line: 229, column: 56, scope: !2162)
!2753 = !DILocation(line: 229, column: 89, scope: !2162, atomGroup: 132, atomRank: 2)
!2754 = !DILocation(line: 229, column: 96, scope: !2755, atomGroup: 133, atomRank: 1)
!2755 = distinct !DILexicalBlock(scope: !2162, file: !8, line: 229, column: 95)
!2756 = !DILocation(line: 230, column: 21, scope: !2162)
!2757 = !DILocation(line: 230, column: 30, scope: !2162)
!2758 = !DILocation(line: 230, column: 10, scope: !2162)
!2759 = !DILocation(line: 230, column: 5, scope: !2162)
!2760 = !DILocation(line: 230, column: 38, scope: !2162, atomGroup: 135, atomRank: 2)
!2761 = !DILocation(line: 230, column: 45, scope: !2762, atomGroup: 136, atomRank: 1)
!2762 = distinct !DILexicalBlock(scope: !2162, file: !8, line: 230, column: 44)
!2763 = !DILocation(line: 230, column: 72, scope: !2162)
!2764 = !DILocation(line: 230, column: 81, scope: !2162)
!2765 = !DILocation(line: 230, column: 61, scope: !2162)
!2766 = !DILocation(line: 230, column: 56, scope: !2162)
!2767 = !DILocation(line: 230, column: 89, scope: !2162, atomGroup: 138, atomRank: 2)
!2768 = !DILocation(line: 230, column: 96, scope: !2769, atomGroup: 139, atomRank: 1)
!2769 = distinct !DILexicalBlock(scope: !2162, file: !8, line: 230, column: 95)
!2770 = !DILocation(line: 231, column: 8, scope: !2771, atomGroup: 141, atomRank: 2)
!2771 = distinct !DILexicalBlock(scope: !2162, file: !8, line: 231, column: 6)
!2772 = !DILocation(line: 231, column: 11, scope: !2771, atomGroup: 141, atomRank: 1)
!2773 = !DILocation(line: 224, column: 15, scope: !2675, atomGroup: 105, atomRank: 1)
!2774 = !DILocation(line: 222, scope: !2670, atomGroup: 100, atomRank: 1)
!2775 = !DILocation(line: 223, column: 15, scope: !2672, atomGroup: 103, atomRank: 1)
!2776 = !DILocation(line: 221, scope: !2668, atomGroup: 98, atomRank: 1)
!2777 = !DILocation(line: 233, column: 12, scope: !2177, atomGroup: 1001, atomRank: 1)
!2778 = !DILocation(line: 233, column: 2, scope: !2178, atomGroup: 1002, atomRank: 1)
!2779 = !DILocation(line: 234, column: 10, scope: !2176)
!2780 = !DILocation(line: 235, column: 27, scope: !2176)
!2781 = !DILocation(line: 235, column: 26, scope: !2176)
!2782 = !DILocation(line: 235, column: 19, scope: !2176, atomGroup: 147, atomRank: 2)
!2783 = !DILocation(line: 235, column: 33, scope: !2176, atomGroup: 149, atomRank: 2)
!2784 = !DILocation(line: 235, column: 32, scope: !2176, atomGroup: 149, atomRank: 1)
!2785 = !DILocation(line: 236, column: 6, scope: !2176, atomGroup: 150, atomRank: 2)
!2786 = !DILocation(line: 236, column: 37, scope: !2176, atomGroup: 151, atomRank: 2)
!2787 = !DILocation(line: 237, column: 8, scope: !2788, atomGroup: 152, atomRank: 2)
!2788 = distinct !DILexicalBlock(scope: !2176, file: !8, line: 237, column: 6)
!2789 = !DILocation(line: 237, column: 8, scope: !2788, atomGroup: 152, atomRank: 1)
!2790 = !DILocation(line: 238, column: 3, scope: !2189, atomGroup: 990, atomRank: 1)
!2791 = !DILocation(line: 242, column: 3, scope: !2193, atomGroup: 1000, atomRank: 1)
!2792 = !DILocation(line: 239, column: 14, scope: !2187, atomGroup: 158, atomRank: 2)
!2793 = !DILocation(line: 239, column: 13, scope: !2187, atomGroup: 158, atomRank: 1)
!2794 = !DILocation(line: 0, scope: !2187)
!2795 = !DILocation(line: 240, column: 36, scope: !2187)
!2796 = !DILocation(line: 240, column: 33, scope: !2187)
!2797 = !DILocation(line: 240, column: 48, scope: !2187)
!2798 = !DILocation(line: 240, column: 45, scope: !2187)
!2799 = !DILocation(line: 240, column: 53, scope: !2187)
!2800 = !DILocation(line: 240, column: 65, scope: !2187)
!2801 = !DILocation(line: 240, column: 15, scope: !2187, atomGroup: 159, atomRank: 2)
!2802 = !DILocation(line: 240, column: 4, scope: !2187)
!2803 = !DILocation(line: 240, column: 14, scope: !2187, atomGroup: 159, atomRank: 1)
!2804 = !DILocation(line: 240, column: 106, scope: !2187)
!2805 = !DILocation(line: 240, column: 118, scope: !2187)
!2806 = !DILocation(line: 240, column: 126, scope: !2187)
!2807 = !DILocation(line: 240, column: 138, scope: !2187)
!2808 = !DILocation(line: 240, column: 88, scope: !2187, atomGroup: 160, atomRank: 2)
!2809 = !DILocation(line: 240, column: 77, scope: !2187)
!2810 = !DILocation(line: 240, column: 87, scope: !2187, atomGroup: 160, atomRank: 1)
!2811 = !DILocation(line: 238, column: 21, scope: !2188, atomGroup: 161, atomRank: 2)
!2812 = !DILocation(line: 238, column: 13, scope: !2188, atomGroup: 155, atomRank: 1)
!2813 = !DILocation(line: 238, column: 3, scope: !2189, atomGroup: 156, atomRank: 1)
!2814 = distinct !{!2814, !2815, !2816}
!2815 = !DILocation(line: 238, column: 3, scope: !2189)
!2816 = !DILocation(line: 241, column: 3, scope: !2189)
!2817 = !DILocation(line: 243, column: 28, scope: !2191)
!2818 = !DILocation(line: 243, column: 27, scope: !2191)
!2819 = !DILocation(line: 243, column: 20, scope: !2191, atomGroup: 166, atomRank: 2)
!2820 = !DILocation(line: 243, column: 34, scope: !2191, atomGroup: 168, atomRank: 2)
!2821 = !DILocation(line: 243, column: 33, scope: !2191, atomGroup: 168, atomRank: 1)
!2822 = !DILocation(line: 243, column: 4, scope: !2191)
!2823 = !DILocation(line: 243, column: 75, scope: !2191, atomGroup: 169, atomRank: 1)
!2824 = distinct !DIAssignID()
!2825 = distinct !DIAssignID()
!2826 = distinct !DIAssignID()
!2827 = distinct !DIAssignID()
!2828 = distinct !DIAssignID()
!2829 = distinct !DIAssignID()
!2830 = distinct !DIAssignID()
!2831 = !DILocation(line: 243, column: 109, scope: !2191)
!2832 = !DILocation(line: 243, column: 105, scope: !2191, atomGroup: 169, atomRank: 2)
!2833 = distinct !DIAssignID()
!2834 = !DILocation(line: 244, column: 10, scope: !2191, atomGroup: 170, atomRank: 2)
!2835 = !DILocation(line: 244, column: 46, scope: !2191, atomGroup: 171, atomRank: 2)
!2836 = !DILocation(line: 245, column: 8, scope: !2837, atomGroup: 172, atomRank: 2)
!2837 = distinct !DILexicalBlock(scope: !2191, file: !8, line: 245, column: 7)
!2838 = !DILocation(line: 245, column: 8, scope: !2837, atomGroup: 172, atomRank: 1)
!2839 = !DILocation(line: 246, column: 7, scope: !2840)
!2840 = distinct !DILexicalBlock(scope: !2191, file: !8, line: 246, column: 7)
!2841 = !DILocation(line: 246, column: 17, scope: !2840, atomGroup: 174, atomRank: 2)
!2842 = !DILocation(line: 246, column: 20, scope: !2840, atomGroup: 174, atomRank: 1)
!2843 = !DILocation(line: 246, column: 22, scope: !2840)
!2844 = !DILocation(line: 246, column: 32, scope: !2840, atomGroup: 175, atomRank: 2)
!2845 = !DILocation(line: 246, column: 35, scope: !2840, atomGroup: 175, atomRank: 1)
!2846 = !DILocation(line: 246, column: 37, scope: !2840)
!2847 = !DILocation(line: 246, column: 49, scope: !2840, atomGroup: 176, atomRank: 2)
!2848 = !DILocation(line: 246, column: 52, scope: !2840, atomGroup: 176, atomRank: 1)
!2849 = !DILocation(line: 246, column: 54, scope: !2840)
!2850 = !DILocation(line: 246, column: 66, scope: !2840, atomGroup: 177, atomRank: 2)
!2851 = !DILocation(line: 246, column: 69, scope: !2840, atomGroup: 177, atomRank: 1)
!2852 = !DILocation(line: 246, column: 71, scope: !2840)
!2853 = !DILocation(line: 246, column: 81, scope: !2840, atomGroup: 178, atomRank: 2)
!2854 = !DILocation(line: 246, column: 84, scope: !2840, atomGroup: 178, atomRank: 1)
!2855 = !DILocation(line: 246, column: 86, scope: !2840)
!2856 = !DILocation(line: 246, column: 96, scope: !2840, atomGroup: 179, atomRank: 2)
!2857 = !DILocation(line: 246, column: 99, scope: !2840, atomGroup: 179, atomRank: 1)
!2858 = !DILocation(line: 246, column: 101, scope: !2840)
!2859 = !DILocation(line: 246, column: 113, scope: !2840, atomGroup: 180, atomRank: 2)
!2860 = !DILocation(line: 246, column: 116, scope: !2840, atomGroup: 180, atomRank: 1)
!2861 = !DILocation(line: 246, column: 118, scope: !2840)
!2862 = !DILocation(line: 246, column: 130, scope: !2840, atomGroup: 181, atomRank: 2)
!2863 = !DILocation(line: 246, column: 116, scope: !2840, atomGroup: 181, atomRank: 1)
!2864 = !DILocation(line: 246, column: 135, scope: !2865)
!2865 = distinct !DILexicalBlock(scope: !2840, file: !8, line: 246, column: 134)
!2866 = !DILocation(line: 246, column: 172, scope: !2865, atomGroup: 182, atomRank: 1)
!2867 = !DILocation(line: 248, column: 24, scope: !2208)
!2868 = !DILocation(line: 248, column: 23, scope: !2208)
!2869 = !DILocation(line: 248, column: 7, scope: !2208)
!2870 = !DILocation(line: 248, column: 45, scope: !2208)
!2871 = !DILocation(line: 248, column: 56, scope: !2208)
!2872 = !DILocation(line: 248, column: 55, scope: !2208)
!2873 = !DILocation(line: 248, column: 39, scope: !2208)
!2874 = !DILocation(line: 248, column: 37, scope: !2208, atomGroup: 183, atomRank: 2)
!2875 = !DILocation(line: 0, scope: !2208)
!2876 = !DILocation(line: 248, column: 37, scope: !2208, atomGroup: 183, atomRank: 1)
!2877 = !DILocation(line: 249, column: 21, scope: !2207, atomGroup: 184, atomRank: 2)
!2878 = !DILocation(line: 0, scope: !2207)
!2879 = !DILocation(line: 249, column: 40, scope: !2207, atomGroup: 185, atomRank: 2)
!2880 = !DILocation(line: 249, column: 60, scope: !2207, atomGroup: 186, atomRank: 2)
!2881 = !DILocation(line: 250, column: 8, scope: !2207, atomGroup: 187, atomRank: 2)
!2882 = !DILocation(line: 251, column: 9, scope: !2207, atomGroup: 188, atomRank: 1)
!2883 = distinct !DIAssignID()
!2884 = !DILocation(line: 251, column: 16, scope: !2207, atomGroup: 189, atomRank: 1)
!2885 = distinct !DIAssignID()
!2886 = !DILocation(line: 251, column: 44, scope: !2887, atomGroup: 193, atomRank: 1)
!2887 = distinct !DILexicalBlock(scope: !2888, file: !8, line: 251, column: 35)
!2888 = distinct !DILexicalBlock(scope: !2889, file: !8, line: 251, column: 19)
!2889 = distinct !DILexicalBlock(scope: !2207, file: !8, line: 251, column: 19)
!2890 = !DILocation(line: 251, column: 75, scope: !2887, atomGroup: 194, atomRank: 2)
!2891 = !DILocation(line: 251, column: 64, scope: !2887, atomGroup: 194, atomRank: 1)
!2892 = !DILocation(line: 251, column: 108, scope: !2887, atomGroup: 195, atomRank: 2)
!2893 = !DILocation(line: 251, column: 95, scope: !2887, atomGroup: 195, atomRank: 1)
!2894 = !DILocation(line: 251, column: 45, scope: !2887)
!2895 = !DILocation(line: 251, column: 45, scope: !2887, atomGroup: 1036, atomRank: 2)
!2896 = !DILocation(line: 251, column: 44, scope: !2887, atomGroup: 1036, atomRank: 1)
!2897 = !DILocation(line: 251, column: 65, scope: !2887)
!2898 = !DILocation(line: 251, column: 75, scope: !2887, atomGroup: 1037, atomRank: 2)
!2899 = !DILocation(line: 251, column: 64, scope: !2887, atomGroup: 1037, atomRank: 1)
!2900 = !DILocation(line: 251, column: 96, scope: !2887)
!2901 = !DILocation(line: 251, column: 108, scope: !2887, atomGroup: 1038, atomRank: 2)
!2902 = !DILocation(line: 251, column: 95, scope: !2887, atomGroup: 1038, atomRank: 1)
!2903 = !DILocation(line: 251, column: 45, scope: !2887, atomGroup: 1042, atomRank: 2)
!2904 = !DILocation(line: 251, column: 44, scope: !2887, atomGroup: 1042, atomRank: 1)
!2905 = !DILocation(line: 251, column: 75, scope: !2887, atomGroup: 1043, atomRank: 2)
!2906 = !DILocation(line: 251, column: 64, scope: !2887, atomGroup: 1043, atomRank: 1)
!2907 = !DILocation(line: 251, column: 108, scope: !2887, atomGroup: 1044, atomRank: 2)
!2908 = !DILocation(line: 251, column: 95, scope: !2887, atomGroup: 1044, atomRank: 1)
!2909 = !DILocation(line: 252, column: 10, scope: !2910, atomGroup: 198, atomRank: 2)
!2910 = distinct !DILexicalBlock(scope: !2207, file: !8, line: 252, column: 8)
!2911 = !DILocation(line: 252, column: 10, scope: !2910, atomGroup: 198, atomRank: 1)
!2912 = !DILocation(line: 252, column: 14, scope: !2910)
!2913 = !DILocation(line: 253, column: 8, scope: !2207, atomGroup: 199, atomRank: 2)
!2914 = !DILocation(line: 254, column: 31, scope: !2915)
!2915 = distinct !DILexicalBlock(scope: !2916, file: !8, line: 254, column: 21)
!2916 = distinct !DILexicalBlock(scope: !2917, file: !8, line: 254, column: 5)
!2917 = distinct !DILexicalBlock(scope: !2207, file: !8, line: 254, column: 5)
!2918 = !DILocation(line: 254, column: 44, scope: !2915)
!2919 = !DILocation(line: 254, column: 43, scope: !2915, atomGroup: 203, atomRank: 2)
!2920 = !DILocation(line: 254, column: 30, scope: !2915, atomGroup: 203, atomRank: 1)
!2921 = !DILocation(line: 254, column: 79, scope: !2915)
!2922 = !DILocation(line: 254, column: 78, scope: !2915, atomGroup: 204, atomRank: 2)
!2923 = !DILocation(line: 254, column: 65, scope: !2915, atomGroup: 204, atomRank: 1)
!2924 = !DILocation(line: 254, column: 43, scope: !2915, atomGroup: 1048, atomRank: 2)
!2925 = !DILocation(line: 254, column: 30, scope: !2915, atomGroup: 1048, atomRank: 1)
!2926 = !DILocation(line: 254, column: 78, scope: !2915, atomGroup: 1049, atomRank: 2)
!2927 = !DILocation(line: 254, column: 65, scope: !2915, atomGroup: 1049, atomRank: 1)
!2928 = !DILocation(line: 254, column: 43, scope: !2915, atomGroup: 1053, atomRank: 2)
!2929 = !DILocation(line: 254, column: 30, scope: !2915, atomGroup: 1053, atomRank: 1)
!2930 = !DILocation(line: 254, column: 78, scope: !2915, atomGroup: 1054, atomRank: 2)
!2931 = !DILocation(line: 254, column: 65, scope: !2915, atomGroup: 1054, atomRank: 1)
!2932 = !DILocation(line: 255, column: 10, scope: !2933, atomGroup: 207, atomRank: 2)
!2933 = distinct !DILexicalBlock(scope: !2207, file: !8, line: 255, column: 8)
!2934 = !DILocation(line: 255, column: 10, scope: !2933, atomGroup: 207, atomRank: 1)
!2935 = !DILocation(line: 255, column: 14, scope: !2933)
!2936 = !DILocation(line: 257, column: 21, scope: !2212, atomGroup: 208, atomRank: 2)
!2937 = !DILocation(line: 0, scope: !2212)
!2938 = !DILocation(line: 257, column: 40, scope: !2212, atomGroup: 209, atomRank: 2)
!2939 = !DILocation(line: 257, column: 60, scope: !2212)
!2940 = !DILocation(line: 257, column: 68, scope: !2212, atomGroup: 210, atomRank: 2)
!2941 = !DILocation(line: 258, column: 8, scope: !2212, atomGroup: 211, atomRank: 2)
!2942 = !DILocation(line: 259, column: 9, scope: !2212, atomGroup: 212, atomRank: 1)
!2943 = distinct !DIAssignID()
!2944 = !DILocation(line: 259, column: 16, scope: !2212, atomGroup: 213, atomRank: 1)
!2945 = distinct !DIAssignID()
!2946 = !DILocation(line: 259, column: 44, scope: !2947, atomGroup: 217, atomRank: 1)
!2947 = distinct !DILexicalBlock(scope: !2948, file: !8, line: 259, column: 35)
!2948 = distinct !DILexicalBlock(scope: !2949, file: !8, line: 259, column: 19)
!2949 = distinct !DILexicalBlock(scope: !2212, file: !8, line: 259, column: 19)
!2950 = !DILocation(line: 259, column: 75, scope: !2947, atomGroup: 218, atomRank: 2)
!2951 = !DILocation(line: 259, column: 64, scope: !2947, atomGroup: 218, atomRank: 1)
!2952 = !DILocation(line: 259, column: 108, scope: !2947, atomGroup: 219, atomRank: 2)
!2953 = !DILocation(line: 259, column: 95, scope: !2947, atomGroup: 219, atomRank: 1)
!2954 = !DILocation(line: 259, column: 45, scope: !2947)
!2955 = !DILocation(line: 259, column: 45, scope: !2947, atomGroup: 1058, atomRank: 2)
!2956 = !DILocation(line: 259, column: 44, scope: !2947, atomGroup: 1058, atomRank: 1)
!2957 = !DILocation(line: 259, column: 65, scope: !2947)
!2958 = !DILocation(line: 259, column: 75, scope: !2947, atomGroup: 1059, atomRank: 2)
!2959 = !DILocation(line: 259, column: 64, scope: !2947, atomGroup: 1059, atomRank: 1)
!2960 = !DILocation(line: 259, column: 96, scope: !2947)
!2961 = !DILocation(line: 259, column: 108, scope: !2947, atomGroup: 1060, atomRank: 2)
!2962 = !DILocation(line: 259, column: 95, scope: !2947, atomGroup: 1060, atomRank: 1)
!2963 = !DILocation(line: 259, column: 45, scope: !2947, atomGroup: 1064, atomRank: 2)
!2964 = !DILocation(line: 259, column: 44, scope: !2947, atomGroup: 1064, atomRank: 1)
!2965 = !DILocation(line: 259, column: 75, scope: !2947, atomGroup: 1065, atomRank: 2)
!2966 = !DILocation(line: 259, column: 64, scope: !2947, atomGroup: 1065, atomRank: 1)
!2967 = !DILocation(line: 259, column: 108, scope: !2947, atomGroup: 1066, atomRank: 2)
!2968 = !DILocation(line: 259, column: 95, scope: !2947, atomGroup: 1066, atomRank: 1)
!2969 = !DILocation(line: 260, column: 10, scope: !2970, atomGroup: 222, atomRank: 2)
!2970 = distinct !DILexicalBlock(scope: !2212, file: !8, line: 260, column: 8)
!2971 = !DILocation(line: 260, column: 10, scope: !2970, atomGroup: 222, atomRank: 1)
!2972 = !DILocation(line: 260, column: 14, scope: !2970)
!2973 = !DILocation(line: 261, column: 8, scope: !2212, atomGroup: 223, atomRank: 2)
!2974 = !DILocation(line: 262, column: 9, scope: !2212, atomGroup: 224, atomRank: 1)
!2975 = distinct !DIAssignID()
!2976 = !DILocation(line: 262, column: 16, scope: !2212, atomGroup: 225, atomRank: 1)
!2977 = distinct !DIAssignID()
!2978 = !DILocation(line: 262, column: 45, scope: !2979, atomGroup: 229, atomRank: 2)
!2979 = distinct !DILexicalBlock(scope: !2980, file: !8, line: 262, column: 35)
!2980 = distinct !DILexicalBlock(scope: !2981, file: !8, line: 262, column: 19)
!2981 = distinct !DILexicalBlock(scope: !2212, file: !8, line: 262, column: 19)
!2982 = !DILocation(line: 262, column: 44, scope: !2979, atomGroup: 229, atomRank: 1)
!2983 = !DILocation(line: 262, column: 80, scope: !2979)
!2984 = !DILocation(line: 262, column: 79, scope: !2979, atomGroup: 230, atomRank: 2)
!2985 = !DILocation(line: 262, column: 66, scope: !2979, atomGroup: 230, atomRank: 1)
!2986 = !DILocation(line: 262, column: 115, scope: !2979)
!2987 = !DILocation(line: 262, column: 114, scope: !2979, atomGroup: 231, atomRank: 2)
!2988 = !DILocation(line: 262, column: 101, scope: !2979, atomGroup: 231, atomRank: 1)
!2989 = !DILocation(line: 262, column: 45, scope: !2979)
!2990 = !DILocation(line: 262, column: 45, scope: !2979, atomGroup: 1070, atomRank: 2)
!2991 = !DILocation(line: 262, column: 44, scope: !2979, atomGroup: 1070, atomRank: 1)
!2992 = !DILocation(line: 262, column: 79, scope: !2979, atomGroup: 1071, atomRank: 2)
!2993 = !DILocation(line: 262, column: 66, scope: !2979, atomGroup: 1071, atomRank: 1)
!2994 = !DILocation(line: 262, column: 114, scope: !2979, atomGroup: 1072, atomRank: 2)
!2995 = !DILocation(line: 262, column: 101, scope: !2979, atomGroup: 1072, atomRank: 1)
!2996 = !DILocation(line: 262, column: 45, scope: !2979, atomGroup: 1076, atomRank: 2)
!2997 = !DILocation(line: 262, column: 44, scope: !2979, atomGroup: 1076, atomRank: 1)
!2998 = !DILocation(line: 262, column: 79, scope: !2979, atomGroup: 1077, atomRank: 2)
!2999 = !DILocation(line: 262, column: 66, scope: !2979, atomGroup: 1077, atomRank: 1)
!3000 = !DILocation(line: 262, column: 114, scope: !2979, atomGroup: 1078, atomRank: 2)
!3001 = !DILocation(line: 262, column: 101, scope: !2979, atomGroup: 1078, atomRank: 1)
!3002 = !DILocation(line: 263, column: 10, scope: !3003, atomGroup: 234, atomRank: 2)
!3003 = distinct !DILexicalBlock(scope: !2212, file: !8, line: 263, column: 8)
!3004 = !DILocation(line: 263, column: 10, scope: !3003, atomGroup: 234, atomRank: 1)
!3005 = !DILocation(line: 263, column: 14, scope: !3003)
!3006 = !DILocation(line: 265, column: 3, scope: !2192)
!3007 = !DILocation(line: 242, column: 13, scope: !2192, atomGroup: 164, atomRank: 1)
!3008 = !DILocation(line: 242, column: 3, scope: !2193, atomGroup: 165, atomRank: 1)
!3009 = distinct !{!3009, !3010, !3011}
!3010 = !DILocation(line: 242, column: 3, scope: !2193)
!3011 = !DILocation(line: 265, column: 3, scope: !2193)
!3012 = !DILocation(line: 266, column: 2, scope: !2177)
!3013 = !DILocation(line: 233, column: 12, scope: !2177, atomGroup: 145, atomRank: 1)
!3014 = !DILocation(line: 233, column: 2, scope: !2178, atomGroup: 146, atomRank: 1)
!3015 = distinct !{!3015, !3016, !3017}
!3016 = !DILocation(line: 233, column: 2, scope: !2178)
!3017 = !DILocation(line: 266, column: 2, scope: !2178)
!3018 = !DILocation(line: 268, column: 1, scope: !2093)
!3019 = !DILocation(line: 268, column: 1, scope: !2093, atomGroup: 240, atomRank: 1)
!3020 = !DISubprogram(name: "sqrtf", scope: !1390, file: !1390, line: 891, type: !2091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3021 = distinct !DISubprogram(name: "td_clip", scope: !8, file: !8, line: 138, type: !3022, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3027, keyInstructions: true)
!3022 = !DISubroutineType(types: !3023)
!3023 = !{!12, !3024, !3024, !12, !22, !22, !22, !12}
!3024 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3025, size: 64)
!3025 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 384, elements: !3026)
!3026 = !{!2107}
!3027 = !{!3028, !3029, !3030, !3031, !3032, !3033, !3034, !3035, !3036, !3037, !3041, !3042, !3043, !3044, !3045}
!3028 = !DILocalVariable(name: "out", arg: 1, scope: !3021, file: !8, line: 138, type: !3024)
!3029 = !DILocalVariable(name: "in", arg: 2, scope: !3021, file: !8, line: 138, type: !3024)
!3030 = !DILocalVariable(name: "n", arg: 3, scope: !3021, file: !8, line: 138, type: !12)
!3031 = !DILocalVariable(name: "ux", arg: 4, scope: !3021, file: !8, line: 138, type: !22)
!3032 = !DILocalVariable(name: "uz", arg: 5, scope: !3021, file: !8, line: 138, type: !22)
!3033 = !DILocalVariable(name: "cut", arg: 6, scope: !3021, file: !8, line: 138, type: !22)
!3034 = !DILocalVariable(name: "keep", arg: 7, scope: !3021, file: !8, line: 138, type: !12)
!3035 = !DILocalVariable(name: "i", scope: !3021, file: !8, line: 139, type: !12)
!3036 = !DILocalVariable(name: "m", scope: !3021, file: !8, line: 139, type: !12)
!3037 = !DILocalVariable(name: "a", scope: !3038, file: !8, line: 141, type: !63)
!3038 = distinct !DILexicalBlock(scope: !3039, file: !8, line: 140, column: 18)
!3039 = distinct !DILexicalBlock(scope: !3040, file: !8, line: 140, column: 2)
!3040 = distinct !DILexicalBlock(scope: !3021, file: !8, line: 140, column: 2)
!3041 = !DILocalVariable(name: "b", scope: !3038, file: !8, line: 141, type: !63)
!3042 = !DILocalVariable(name: "da", scope: !3038, file: !8, line: 141, type: !22)
!3043 = !DILocalVariable(name: "db", scope: !3038, file: !8, line: 141, type: !22)
!3044 = !DILocalVariable(name: "ia", scope: !3038, file: !8, line: 141, type: !12)
!3045 = !DILocalVariable(name: "ib", scope: !3038, file: !8, line: 141, type: !12)
!3046 = !DILocation(line: 0, scope: !3021)
!3047 = !DILocation(line: 140, column: 11, scope: !3039, atomGroup: 377, atomRank: 1)
!3048 = !DILocation(line: 140, column: 2, scope: !3040, atomGroup: 378, atomRank: 1)
!3049 = !DILocation(line: 141, column: 11, scope: !3038)
!3050 = !DILocation(line: 0, scope: !3038)
!3051 = !DILocation(line: 141, column: 25, scope: !3038)
!3052 = !DILocation(line: 141, column: 28, scope: !3038)
!3053 = !DILocation(line: 141, column: 20, scope: !3038)
!3054 = !DILocation(line: 141, column: 36, scope: !3038)
!3055 = !DILocation(line: 141, column: 40, scope: !3038)
!3056 = !DILocation(line: 141, column: 44, scope: !3038)
!3057 = !DILocation(line: 141, column: 48, scope: !3038)
!3058 = !DILocation(line: 141, column: 43, scope: !3038)
!3059 = !DILocation(line: 141, column: 51, scope: !3038)
!3060 = !DILocation(line: 141, column: 56, scope: !3038, atomGroup: 7, atomRank: 2)
!3061 = !DILocation(line: 141, column: 66, scope: !3038)
!3062 = !DILocation(line: 141, column: 70, scope: !3038)
!3063 = !DILocation(line: 141, column: 74, scope: !3038)
!3064 = !DILocation(line: 141, column: 78, scope: !3038)
!3065 = !DILocation(line: 141, column: 73, scope: !3038)
!3066 = !DILocation(line: 141, column: 81, scope: !3038)
!3067 = !DILocation(line: 141, column: 86, scope: !3038, atomGroup: 8, atomRank: 2)
!3068 = !DILocation(line: 141, column: 101, scope: !3038, atomGroup: 9, atomRank: 3)
!3069 = !DILocation(line: 141, column: 125, scope: !3038, atomGroup: 10, atomRank: 3)
!3070 = !DILocation(line: 142, column: 8, scope: !3071, atomGroup: 11, atomRank: 1)
!3071 = distinct !DILexicalBlock(scope: !3038, file: !8, line: 142, column: 6)
!3072 = !DILocation(line: 142, column: 23, scope: !3071)
!3073 = !DILocation(line: 0, scope: !2477, inlinedAt: !3074)
!3074 = distinct !DILocation(line: 142, column: 15, scope: !3071)
!3075 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 7, atomRank: 2)
!3076 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 8, atomRank: 2)
!3077 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 6, atomRank: 1)
!3078 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 380, atomRank: 2)
!3079 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 381, atomRank: 2)
!3080 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 382, atomRank: 2)
!3081 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 381, atomRank: 1)
!3082 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 386, atomRank: 2)
!3083 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 387, atomRank: 2)
!3084 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 388, atomRank: 2)
!3085 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 387, atomRank: 1)
!3086 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 392, atomRank: 2)
!3087 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 393, atomRank: 2)
!3088 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 394, atomRank: 2)
!3089 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 393, atomRank: 1)
!3090 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 398, atomRank: 2)
!3091 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 399, atomRank: 2)
!3092 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 400, atomRank: 2)
!3093 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 399, atomRank: 1)
!3094 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 404, atomRank: 2)
!3095 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 405, atomRank: 2)
!3096 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 406, atomRank: 2)
!3097 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 405, atomRank: 1)
!3098 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 410, atomRank: 2)
!3099 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 411, atomRank: 2)
!3100 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 412, atomRank: 2)
!3101 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 411, atomRank: 1)
!3102 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 416, atomRank: 2)
!3103 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 417, atomRank: 2)
!3104 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 418, atomRank: 2)
!3105 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 417, atomRank: 1)
!3106 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 422, atomRank: 2)
!3107 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 423, atomRank: 2)
!3108 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 424, atomRank: 2)
!3109 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 423, atomRank: 1)
!3110 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 428, atomRank: 2)
!3111 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 429, atomRank: 2)
!3112 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 430, atomRank: 2)
!3113 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 429, atomRank: 1)
!3114 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 434, atomRank: 2)
!3115 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 435, atomRank: 2)
!3116 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 436, atomRank: 2)
!3117 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 435, atomRank: 1)
!3118 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 440, atomRank: 2)
!3119 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 441, atomRank: 2)
!3120 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 442, atomRank: 2)
!3121 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 441, atomRank: 1)
!3122 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 446, atomRank: 2)
!3123 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 447, atomRank: 2)
!3124 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 448, atomRank: 2)
!3125 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 447, atomRank: 1)
!3126 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 452, atomRank: 2)
!3127 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 453, atomRank: 2)
!3128 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 454, atomRank: 2)
!3129 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 453, atomRank: 1)
!3130 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 458, atomRank: 2)
!3131 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 459, atomRank: 2)
!3132 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 460, atomRank: 2)
!3133 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 459, atomRank: 1)
!3134 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 464, atomRank: 2)
!3135 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 465, atomRank: 2)
!3136 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 466, atomRank: 2)
!3137 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 465, atomRank: 1)
!3138 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 470, atomRank: 2)
!3139 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 471, atomRank: 2)
!3140 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 472, atomRank: 2)
!3141 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 471, atomRank: 1)
!3142 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 476, atomRank: 2)
!3143 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 477, atomRank: 2)
!3144 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 478, atomRank: 2)
!3145 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 477, atomRank: 1)
!3146 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 482, atomRank: 2)
!3147 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 483, atomRank: 2)
!3148 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 484, atomRank: 2)
!3149 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 483, atomRank: 1)
!3150 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 488, atomRank: 2)
!3151 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 489, atomRank: 2)
!3152 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 490, atomRank: 2)
!3153 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 489, atomRank: 1)
!3154 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 494, atomRank: 2)
!3155 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 495, atomRank: 2)
!3156 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 496, atomRank: 2)
!3157 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 495, atomRank: 1)
!3158 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 500, atomRank: 2)
!3159 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 501, atomRank: 2)
!3160 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 502, atomRank: 2)
!3161 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 501, atomRank: 1)
!3162 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 506, atomRank: 2)
!3163 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 507, atomRank: 2)
!3164 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 508, atomRank: 2)
!3165 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 507, atomRank: 1)
!3166 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 512, atomRank: 2)
!3167 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 513, atomRank: 2)
!3168 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 514, atomRank: 2)
!3169 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 513, atomRank: 1)
!3170 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 518, atomRank: 2)
!3171 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 519, atomRank: 2)
!3172 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 520, atomRank: 2)
!3173 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 519, atomRank: 1)
!3174 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 524, atomRank: 2)
!3175 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 525, atomRank: 2)
!3176 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 526, atomRank: 2)
!3177 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 525, atomRank: 1)
!3178 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 530, atomRank: 2)
!3179 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 531, atomRank: 2)
!3180 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 532, atomRank: 2)
!3181 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 531, atomRank: 1)
!3182 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 536, atomRank: 2)
!3183 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 537, atomRank: 2)
!3184 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 538, atomRank: 2)
!3185 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 537, atomRank: 1)
!3186 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 542, atomRank: 2)
!3187 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 543, atomRank: 2)
!3188 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 544, atomRank: 2)
!3189 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 543, atomRank: 1)
!3190 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 548, atomRank: 2)
!3191 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 549, atomRank: 2)
!3192 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 550, atomRank: 2)
!3193 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 549, atomRank: 1)
!3194 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 554, atomRank: 2)
!3195 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 555, atomRank: 2)
!3196 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 556, atomRank: 2)
!3197 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 555, atomRank: 1)
!3198 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 560, atomRank: 2)
!3199 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 561, atomRank: 2)
!3200 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 562, atomRank: 2)
!3201 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 561, atomRank: 1)
!3202 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 566, atomRank: 2)
!3203 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 567, atomRank: 2)
!3204 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 568, atomRank: 2)
!3205 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 567, atomRank: 1)
!3206 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 572, atomRank: 2)
!3207 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 573, atomRank: 2)
!3208 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 574, atomRank: 2)
!3209 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 573, atomRank: 1)
!3210 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 578, atomRank: 2)
!3211 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 579, atomRank: 2)
!3212 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 580, atomRank: 2)
!3213 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 579, atomRank: 1)
!3214 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 584, atomRank: 2)
!3215 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 585, atomRank: 2)
!3216 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 586, atomRank: 2)
!3217 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 585, atomRank: 1)
!3218 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 590, atomRank: 2)
!3219 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 591, atomRank: 2)
!3220 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 592, atomRank: 2)
!3221 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 591, atomRank: 1)
!3222 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 596, atomRank: 2)
!3223 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 597, atomRank: 2)
!3224 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 598, atomRank: 2)
!3225 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 597, atomRank: 1)
!3226 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 602, atomRank: 2)
!3227 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 603, atomRank: 2)
!3228 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 604, atomRank: 2)
!3229 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 603, atomRank: 1)
!3230 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 608, atomRank: 2)
!3231 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 609, atomRank: 2)
!3232 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 610, atomRank: 2)
!3233 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 609, atomRank: 1)
!3234 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 614, atomRank: 2)
!3235 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 615, atomRank: 2)
!3236 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 616, atomRank: 2)
!3237 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 615, atomRank: 1)
!3238 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 620, atomRank: 2)
!3239 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 621, atomRank: 2)
!3240 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 622, atomRank: 2)
!3241 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 621, atomRank: 1)
!3242 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 626, atomRank: 2)
!3243 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 627, atomRank: 2)
!3244 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 628, atomRank: 2)
!3245 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 627, atomRank: 1)
!3246 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 632, atomRank: 2)
!3247 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 633, atomRank: 2)
!3248 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 634, atomRank: 2)
!3249 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 633, atomRank: 1)
!3250 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 638, atomRank: 2)
!3251 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 639, atomRank: 2)
!3252 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 640, atomRank: 2)
!3253 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 639, atomRank: 1)
!3254 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 644, atomRank: 2)
!3255 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 645, atomRank: 2)
!3256 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 646, atomRank: 2)
!3257 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 645, atomRank: 1)
!3258 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3074, atomGroup: 650, atomRank: 2)
!3259 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 651, atomRank: 2)
!3260 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3074, atomGroup: 652, atomRank: 2)
!3261 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 651, atomRank: 1)
!3262 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3074, atomGroup: 657, atomRank: 2)
!3263 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3074, atomGroup: 657, atomRank: 1)
!3264 = !DILocation(line: 142, column: 28, scope: !3071, atomGroup: 13, atomRank: 2)
!3265 = !DILocation(line: 143, column: 8, scope: !3266, atomGroup: 14, atomRank: 2)
!3266 = distinct !DILexicalBlock(scope: !3038, file: !8, line: 143, column: 6)
!3267 = !DILocation(line: 143, column: 12, scope: !3266, atomGroup: 14, atomRank: 1)
!3268 = !DILocation(line: 143, column: 32, scope: !3266, atomGroup: 16, atomRank: 2)
!3269 = !DILocation(line: 143, column: 27, scope: !3266)
!3270 = !DILocation(line: 143, column: 55, scope: !3266)
!3271 = !DILocation(line: 143, column: 51, scope: !3266)
!3272 = !DILocation(line: 0, scope: !2385, inlinedAt: !3273)
!3273 = distinct !DILocation(line: 143, column: 40, scope: !3266)
!3274 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !3273, atomGroup: 2, atomRank: 2)
!3275 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !3273, atomGroup: 2, atomRank: 1)
!3276 = !DILocalVariable(name: "d", arg: 1, scope: !3277, file: !8, line: 136, type: !63)
!3277 = distinct !DISubprogram(name: "td_lerp", scope: !8, file: !8, line: 136, type: !3278, scopeLine: 136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3280, keyInstructions: true)
!3278 = !DISubroutineType(types: !3279)
!3279 = !{null, !63, !142, !142, !22}
!3280 = !{!3276, !3281, !3282, !3283, !3284}
!3281 = !DILocalVariable(name: "a", arg: 2, scope: !3277, file: !8, line: 136, type: !142)
!3282 = !DILocalVariable(name: "b", arg: 3, scope: !3277, file: !8, line: 136, type: !142)
!3283 = !DILocalVariable(name: "t", arg: 4, scope: !3277, file: !8, line: 136, type: !22)
!3284 = !DILocalVariable(name: "i", scope: !3277, file: !8, line: 136, type: !12)
!3285 = !DILocation(line: 0, scope: !3277, inlinedAt: !3286)
!3286 = distinct !DILocation(line: 143, column: 19, scope: !3266)
!3287 = !DILocation(line: 136, column: 94, scope: !3288, inlinedAt: !3286)
!3288 = distinct !DILexicalBlock(scope: !3289, file: !8, line: 136, column: 72)
!3289 = distinct !DILexicalBlock(scope: !3277, file: !8, line: 136, column: 72)
!3290 = !DILocation(line: 136, column: 100, scope: !3288, inlinedAt: !3286)
!3291 = !DILocation(line: 136, column: 104, scope: !3288, inlinedAt: !3286)
!3292 = !DILocation(line: 136, column: 110, scope: !3288, inlinedAt: !3286)
!3293 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 4, atomRank: 2)
!3294 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 4, atomRank: 1)
!3295 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 333, atomRank: 2)
!3296 = !DILocation(line: 136, column: 89, scope: !3288, inlinedAt: !3286)
!3297 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 333, atomRank: 1)
!3298 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 337, atomRank: 2)
!3299 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 337, atomRank: 1)
!3300 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 341, atomRank: 2)
!3301 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 341, atomRank: 1)
!3302 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 345, atomRank: 2)
!3303 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 345, atomRank: 1)
!3304 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 349, atomRank: 2)
!3305 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 349, atomRank: 1)
!3306 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 353, atomRank: 2)
!3307 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 353, atomRank: 1)
!3308 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 357, atomRank: 2)
!3309 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 357, atomRank: 1)
!3310 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 361, atomRank: 2)
!3311 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 361, atomRank: 1)
!3312 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 365, atomRank: 2)
!3313 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 365, atomRank: 1)
!3314 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 369, atomRank: 2)
!3315 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 369, atomRank: 1)
!3316 = !DILocation(line: 136, column: 98, scope: !3288, inlinedAt: !3286, atomGroup: 373, atomRank: 2)
!3317 = !DILocation(line: 136, column: 93, scope: !3288, inlinedAt: !3286, atomGroup: 373, atomRank: 1)
!3318 = !DILocation(line: 143, column: 19, scope: !3266)
!3319 = !DILocation(line: 140, column: 11, scope: !3039, atomGroup: 3, atomRank: 1)
!3320 = !DILocation(line: 140, column: 2, scope: !3040, atomGroup: 4, atomRank: 1)
!3321 = distinct !{!3321, !3322, !3323}
!3322 = !DILocation(line: 140, column: 2, scope: !3040)
!3323 = !DILocation(line: 144, column: 2, scope: !3040)
!3324 = !DILocation(line: 145, column: 2, scope: !3021, atomGroup: 20, atomRank: 1)
!3325 = distinct !DISubprogram(name: "td_fan", scope: !8, file: !8, line: 162, type: !3326, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3328, keyInstructions: true)
!3326 = !DISubroutineType(cc: DW_CC_nocall, types: !3327)
!3327 = !{null, !3024, !12, !485, !142, !142, !142, !142, !1896, !409, !128}
!3328 = !{!3329, !3330, !3331, !3332, !3333, !3334, !3335, !3336, !3337, !3338, !3339, !3340, !3341, !3342, !3347, !3348, !3351, !3356, !3357, !3358}
!3329 = !DILocalVariable(name: "p", arg: 1, scope: !3325, file: !8, line: 162, type: !3024)
!3330 = !DILocalVariable(name: "n", arg: 2, scope: !3325, file: !8, line: 162, type: !12)
!3331 = !DILocalVariable(name: "s", arg: 3, scope: !3325, file: !8, line: 162, type: !485)
!3332 = !DILocalVariable(name: "h", arg: 4, scope: !3325, file: !8, line: 162, type: !142)
!3333 = !DILocalVariable(name: "shade", arg: 5, scope: !3325, file: !8, line: 162, type: !142)
!3334 = !DILocalVariable(name: "cover", arg: 6, scope: !3325, file: !8, line: 162, type: !142)
!3335 = !DILocalVariable(name: "box", arg: 7, scope: !3325, file: !8, line: 162, type: !142)
!3336 = !DILocalVariable(name: "soil", arg: 8, scope: !3325, file: !8, line: 162, type: !1896)
!3337 = !DILocalVariable(name: "cb", arg: 9, scope: !3325, file: !8, line: 162, type: !409)
!3338 = !DILocalVariable(name: "user", arg: 10, scope: !3325, file: !8, line: 162, type: !128)
!3339 = !DILocalVariable(name: "tri", scope: !3325, file: !8, line: 163, type: !55)
!3340 = !DILocalVariable(name: "i", scope: !3325, file: !8, line: 163, type: !12)
!3341 = !DILocalVariable(name: "j", scope: !3325, file: !8, line: 163, type: !12)
!3342 = !DILocalVariable(name: "w", scope: !3343, file: !8, line: 166, type: !22)
!3343 = distinct !DILexicalBlock(scope: !3344, file: !8, line: 165, column: 23)
!3344 = distinct !DILexicalBlock(scope: !3345, file: !8, line: 165, column: 7)
!3345 = distinct !DILexicalBlock(scope: !3346, file: !8, line: 165, column: 7)
!3346 = distinct !DILexicalBlock(scope: !3325, file: !8, line: 165, column: 5)
!3347 = !DILocalVariable(name: "k", scope: !3343, file: !8, line: 166, type: !22)
!3348 = !DILocalVariable(name: "l", scope: !3349, file: !8, line: 168, type: !22)
!3349 = distinct !DILexicalBlock(scope: !3350, file: !8, line: 168, column: 11)
!3350 = distinct !DILexicalBlock(scope: !3343, file: !8, line: 168, column: 6)
!3351 = !DILocalVariable(name: "ids", scope: !3352, file: !8, line: 173, type: !3355)
!3352 = distinct !DILexicalBlock(scope: !3353, file: !8, line: 172, column: 20)
!3353 = distinct !DILexicalBlock(scope: !3354, file: !8, line: 172, column: 2)
!3354 = distinct !DILexicalBlock(scope: !3325, file: !8, line: 172, column: 2)
!3355 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 96, elements: !89)
!3356 = !DILocalVariable(name: "cx", scope: !3352, file: !8, line: 174, type: !22)
!3357 = !DILocalVariable(name: "cy", scope: !3352, file: !8, line: 174, type: !22)
!3358 = !DILocalVariable(name: "cz", scope: !3352, file: !8, line: 175, type: !22)
!3359 = distinct !DIAssignID()
!3360 = distinct !DIAssignID()
!3361 = !DILocation(line: 0, scope: !3325)
!3362 = distinct !DIAssignID()
!3363 = !DILocation(line: 0, scope: !3352)
!3364 = !DILocation(line: 163, column: 2, scope: !3325)
!3365 = !DILocalVariable(name: "p", arg: 1, scope: !3366, file: !8, line: 147, type: !3024)
!3366 = distinct !DISubprogram(name: "td_poly_in_box", scope: !8, file: !8, line: 147, type: !3367, scopeLine: 147, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3369, keyInstructions: true)
!3367 = !DISubroutineType(types: !3368)
!3368 = !{!12, !3024, !12, !142}
!3369 = !{!3365, !3370, !3371, !3372, !3373, !3374, !3375, !3376}
!3370 = !DILocalVariable(name: "n", arg: 2, scope: !3366, file: !8, line: 147, type: !12)
!3371 = !DILocalVariable(name: "box", arg: 3, scope: !3366, file: !8, line: 147, type: !142)
!3372 = !DILocalVariable(name: "i", scope: !3366, file: !8, line: 148, type: !12)
!3373 = !DILocalVariable(name: "x0", scope: !3366, file: !8, line: 148, type: !22)
!3374 = !DILocalVariable(name: "x1", scope: !3366, file: !8, line: 148, type: !22)
!3375 = !DILocalVariable(name: "z0", scope: !3366, file: !8, line: 148, type: !22)
!3376 = !DILocalVariable(name: "z1", scope: !3366, file: !8, line: 148, type: !22)
!3377 = !DILocation(line: 0, scope: !3366, inlinedAt: !3378)
!3378 = distinct !DILocation(line: 164, column: 11, scope: !3379)
!3379 = distinct !DILexicalBlock(scope: !3325, file: !8, line: 164, column: 5)
!3380 = !DILocation(line: 149, column: 6, scope: !3381, inlinedAt: !3378, atomGroup: 5, atomRank: 2)
!3381 = distinct !DILexicalBlock(scope: !3366, file: !8, line: 149, column: 5)
!3382 = !DILocation(line: 149, column: 5, scope: !3381, inlinedAt: !3378, atomGroup: 5, atomRank: 1)
!3383 = !DILocation(line: 148, column: 34, scope: !3366, inlinedAt: !3378)
!3384 = !DILocation(line: 148, column: 34, scope: !3366, inlinedAt: !3378, atomGroup: 3, atomRank: 2)
!3385 = !DILocation(line: 148, column: 17, scope: !3366, inlinedAt: !3378, atomGroup: 1, atomRank: 2)
!3386 = !DILocation(line: 150, column: 11, scope: !3387, inlinedAt: !3378, atomGroup: 8, atomRank: 1)
!3387 = distinct !DILexicalBlock(scope: !3388, file: !8, line: 150, column: 2)
!3388 = distinct !DILexicalBlock(scope: !3366, file: !8, line: 150, column: 2)
!3389 = !DILocation(line: 150, column: 2, scope: !3388, inlinedAt: !3378, atomGroup: 662, atomRank: 1)
!3390 = !DILocation(line: 150, column: 32, scope: !3391, inlinedAt: !3378)
!3391 = distinct !DILexicalBlock(scope: !3387, file: !8, line: 150, column: 18)
!3392 = !DILocation(line: 0, scope: !519, inlinedAt: !3393)
!3393 = distinct !DILocation(line: 150, column: 22, scope: !3391, inlinedAt: !3378)
!3394 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !3393, atomGroup: 2, atomRank: 2)
!3395 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !3393, atomGroup: 2, atomRank: 1)
!3396 = !DILocation(line: 0, scope: !533, inlinedAt: !3397)
!3397 = distinct !DILocation(line: 150, column: 44, scope: !3391, inlinedAt: !3378)
!3398 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !3397, atomGroup: 2, atomRank: 2)
!3399 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !3397, atomGroup: 2, atomRank: 1)
!3400 = !DILocation(line: 150, column: 76, scope: !3391, inlinedAt: !3378)
!3401 = !DILocation(line: 0, scope: !519, inlinedAt: !3402)
!3402 = distinct !DILocation(line: 150, column: 66, scope: !3391, inlinedAt: !3378)
!3403 = !DILocation(line: 34, column: 46, scope: !519, inlinedAt: !3402, atomGroup: 2, atomRank: 2)
!3404 = !DILocation(line: 34, column: 45, scope: !519, inlinedAt: !3402, atomGroup: 2, atomRank: 1)
!3405 = !DILocation(line: 0, scope: !533, inlinedAt: !3406)
!3406 = distinct !DILocation(line: 150, column: 88, scope: !3391, inlinedAt: !3378)
!3407 = !DILocation(line: 35, column: 46, scope: !533, inlinedAt: !3406, atomGroup: 2, atomRank: 2)
!3408 = !DILocation(line: 35, column: 45, scope: !533, inlinedAt: !3406, atomGroup: 2, atomRank: 1)
!3409 = !DILocation(line: 150, column: 15, scope: !3387, inlinedAt: !3378, atomGroup: 14, atomRank: 2)
!3410 = !DILocation(line: 150, column: 2, scope: !3388, inlinedAt: !3378, atomGroup: 9, atomRank: 1)
!3411 = distinct !{!3411, !3412, !3413}
!3412 = !DILocation(line: 150, column: 2, scope: !3388, inlinedAt: !3378)
!3413 = !DILocation(line: 150, column: 107, scope: !3388, inlinedAt: !3378)
!3414 = !DILocation(line: 151, column: 13, scope: !3366, inlinedAt: !3378)
!3415 = !DILocation(line: 151, column: 11, scope: !3366, inlinedAt: !3378, atomGroup: 17, atomRank: 2)
!3416 = !DILocation(line: 151, column: 19, scope: !3366, inlinedAt: !3378, atomGroup: 17, atomRank: 1)
!3417 = !DILocation(line: 151, column: 25, scope: !3366, inlinedAt: !3378)
!3418 = !DILocation(line: 151, column: 23, scope: !3366, inlinedAt: !3378, atomGroup: 18, atomRank: 2)
!3419 = !DILocation(line: 151, column: 31, scope: !3366, inlinedAt: !3378, atomGroup: 18, atomRank: 1)
!3420 = !DILocation(line: 151, column: 37, scope: !3366, inlinedAt: !3378)
!3421 = !DILocation(line: 151, column: 35, scope: !3366, inlinedAt: !3378, atomGroup: 19, atomRank: 2)
!3422 = !DILocation(line: 151, column: 43, scope: !3366, inlinedAt: !3378, atomGroup: 19, atomRank: 1)
!3423 = !DILocation(line: 151, column: 49, scope: !3366, inlinedAt: !3378)
!3424 = !DILocation(line: 151, column: 47, scope: !3366, inlinedAt: !3378)
!3425 = !DILocation(line: 164, column: 8, scope: !3379, atomGroup: 2, atomRank: 1)
!3426 = !DILocation(line: 165, column: 5, scope: !3346, atomGroup: 4, atomRank: 2)
!3427 = !DILocation(line: 165, column: 5, scope: !3346, atomGroup: 4, atomRank: 1)
!3428 = !DILocation(line: 165, column: 16, scope: !3344, atomGroup: 6, atomRank: 1)
!3429 = !DILocation(line: 165, column: 7, scope: !3345, atomGroup: 1089, atomRank: 1)
!3430 = !DILocation(line: 166, column: 23, scope: !3343)
!3431 = !DILocation(line: 166, column: 31, scope: !3343)
!3432 = !DILocation(line: 166, column: 39, scope: !3343)
!3433 = !DILocation(line: 0, scope: !2347, inlinedAt: !3434)
!3434 = distinct !DILocation(line: 166, column: 11, scope: !3343)
!3435 = !DILocation(line: 131, column: 17, scope: !2347, inlinedAt: !3434)
!3436 = !DILocation(line: 131, column: 23, scope: !2347, inlinedAt: !3434)
!3437 = !DILocation(line: 131, column: 32, scope: !2347, inlinedAt: !3434)
!3438 = !DILocation(line: 131, column: 28, scope: !2347, inlinedAt: !3434)
!3439 = !DILocation(line: 131, column: 25, scope: !2347, inlinedAt: !3434)
!3440 = !DILocation(line: 131, column: 19, scope: !2347, inlinedAt: !3434)
!3441 = !DILocation(line: 131, column: 39, scope: !2347, inlinedAt: !3434)
!3442 = !DILocation(line: 131, column: 48, scope: !2347, inlinedAt: !3434)
!3443 = !DILocation(line: 131, column: 44, scope: !2347, inlinedAt: !3434)
!3444 = !DILocation(line: 131, column: 41, scope: !2347, inlinedAt: !3434)
!3445 = !DILocation(line: 131, column: 35, scope: !2347, inlinedAt: !3434)
!3446 = !DILocation(line: 131, column: 12, scope: !2347, inlinedAt: !3434, atomGroup: 1, atomRank: 2)
!3447 = !DILocation(line: 131, column: 73, scope: !2347, inlinedAt: !3434)
!3448 = !DILocation(line: 131, column: 69, scope: !2347, inlinedAt: !3434)
!3449 = !DILocation(line: 131, column: 74, scope: !2347, inlinedAt: !3434, atomGroup: 2, atomRank: 2)
!3450 = !DILocation(line: 131, column: 95, scope: !2347, inlinedAt: !3434)
!3451 = !DILocation(line: 131, column: 100, scope: !2347, inlinedAt: !3434, atomGroup: 3, atomRank: 2)
!3452 = !DILocation(line: 132, column: 8, scope: !2377, inlinedAt: !3434)
!3453 = !DILocation(line: 132, column: 7, scope: !2377, inlinedAt: !3434, atomGroup: 4, atomRank: 2)
!3454 = !DILocation(line: 132, column: 7, scope: !2377, inlinedAt: !3434, atomGroup: 4, atomRank: 1)
!3455 = !DILocation(line: 132, column: 31, scope: !2377, inlinedAt: !3434)
!3456 = !DILocation(line: 132, column: 34, scope: !2377, inlinedAt: !3434)
!3457 = !DILocation(line: 132, column: 38, scope: !2377, inlinedAt: !3434)
!3458 = !DILocation(line: 132, column: 29, scope: !2377, inlinedAt: !3434)
!3459 = !DILocation(line: 0, scope: !2385, inlinedAt: !3460)
!3460 = distinct !DILocation(line: 132, column: 19, scope: !2377, inlinedAt: !3434)
!3461 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !3460, atomGroup: 2, atomRank: 2)
!3462 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !3460, atomGroup: 2, atomRank: 1)
!3463 = !DILocation(line: 132, column: 12, scope: !2377, inlinedAt: !3434, atomGroup: 5, atomRank: 1)
!3464 = !DILocation(line: 133, column: 7, scope: !2397, inlinedAt: !3434, atomGroup: 6, atomRank: 2)
!3465 = !DILocation(line: 133, column: 7, scope: !2397, inlinedAt: !3434, atomGroup: 6, atomRank: 1)
!3466 = !DILocation(line: 133, column: 34, scope: !2397, inlinedAt: !3434)
!3467 = !DILocation(line: 133, column: 40, scope: !2397, inlinedAt: !3434)
!3468 = !DILocation(line: 133, column: 30, scope: !2397, inlinedAt: !3434)
!3469 = !DILocation(line: 0, scope: !2385, inlinedAt: !3470)
!3470 = distinct !DILocation(line: 133, column: 20, scope: !2397, inlinedAt: !3434)
!3471 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !3470, atomGroup: 2, atomRank: 2)
!3472 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !3470, atomGroup: 2, atomRank: 1)
!3473 = !DILocation(line: 133, column: 13, scope: !2397, inlinedAt: !3434, atomGroup: 7, atomRank: 1)
!3474 = !DILocation(line: 0, scope: !3343)
!3475 = !DILocation(line: 166, column: 55, scope: !3343)
!3476 = !DILocation(line: 166, column: 54, scope: !3343)
!3477 = !DILocation(line: 166, column: 64, scope: !3343)
!3478 = !DILocation(line: 166, column: 51, scope: !3343, atomGroup: 9, atomRank: 2)
!3479 = !DILocation(line: 167, column: 12, scope: !3343)
!3480 = !DILocation(line: 167, column: 16, scope: !3343)
!3481 = !DILocation(line: 167, column: 10, scope: !3343, atomGroup: 10, atomRank: 2)
!3482 = !DILocation(line: 167, column: 10, scope: !3343, atomGroup: 10, atomRank: 1)
!3483 = !DILocation(line: 168, column: 6, scope: !3350, atomGroup: 11, atomRank: 1)
!3484 = !DILocation(line: 169, column: 8, scope: !3485)
!3485 = distinct !DILexicalBlock(scope: !3350, file: !8, line: 169, column: 7)
!3486 = !DILocation(line: 169, column: 15, scope: !3485)
!3487 = !DILocation(line: 169, column: 15, scope: !3485, atomGroup: 17, atomRank: 2)
!3488 = !DILocation(line: 169, column: 15, scope: !3485, atomGroup: 17, atomRank: 1)
!3489 = !DILocation(line: 169, column: 19, scope: !3485)
!3490 = !DILocation(line: 169, column: 26, scope: !3485)
!3491 = !DILocation(line: 169, column: 26, scope: !3485, atomGroup: 18, atomRank: 2)
!3492 = !DILocation(line: 169, column: 26, scope: !3485, atomGroup: 18, atomRank: 1)
!3493 = !DILocation(line: 169, column: 30, scope: !3485)
!3494 = !DILocation(line: 169, column: 37, scope: !3485)
!3495 = !DILocation(line: 169, column: 37, scope: !3485, atomGroup: 19, atomRank: 2)
!3496 = !DILocation(line: 169, column: 37, scope: !3485, atomGroup: 19, atomRank: 1)
!3497 = !DILocation(line: 165, column: 20, scope: !3344, atomGroup: 20, atomRank: 2)
!3498 = !DILocation(line: 165, column: 7, scope: !3345, atomGroup: 7, atomRank: 1)
!3499 = !DILocation(line: 168, column: 47, scope: !3349)
!3500 = !DILocation(line: 168, column: 33, scope: !3349, atomGroup: 12, atomRank: 2)
!3501 = !DILocation(line: 0, scope: !3349)
!3502 = !DILocation(line: 168, column: 58, scope: !3349)
!3503 = !DILocation(line: 168, column: 70, scope: !3349, atomGroup: 13, atomRank: 2)
!3504 = !DILocation(line: 168, column: 50, scope: !3349)
!3505 = !DILocation(line: 168, column: 57, scope: !3349, atomGroup: 13, atomRank: 1)
!3506 = !DILocation(line: 168, column: 81, scope: !3349)
!3507 = !DILocation(line: 168, column: 93, scope: !3349, atomGroup: 14, atomRank: 2)
!3508 = !DILocation(line: 168, column: 73, scope: !3349)
!3509 = !DILocation(line: 168, column: 80, scope: !3349, atomGroup: 14, atomRank: 1)
!3510 = !DILocation(line: 168, column: 104, scope: !3349)
!3511 = !DILocation(line: 168, column: 116, scope: !3349, atomGroup: 15, atomRank: 2)
!3512 = !DILocation(line: 168, column: 96, scope: !3349)
!3513 = !DILocation(line: 168, column: 103, scope: !3349, atomGroup: 15, atomRank: 1)
!3514 = !DILocation(line: 168, column: 131, scope: !3349)
!3515 = !DILocation(line: 168, column: 130, scope: !3349)
!3516 = !DILocation(line: 168, column: 139, scope: !3349, atomGroup: 16, atomRank: 2)
!3517 = !DILocation(line: 168, column: 119, scope: !3349)
!3518 = !DILocation(line: 168, column: 126, scope: !3349, atomGroup: 16, atomRank: 1)
!3519 = !DILocation(line: 168, column: 172, scope: !3349)
!3520 = !DILocation(line: 168, column: 181, scope: !3349)
!3521 = !DILocalVariable(name: "s", arg: 1, scope: !3522, file: !8, line: 155, type: !485)
!3522 = distinct !DISubprogram(name: "td_soil_uv", scope: !8, file: !8, line: 155, type: !3523, scopeLine: 155, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3525, keyInstructions: true)
!3523 = !DISubroutineType(types: !3524)
!3524 = !{null, !485, !22, !22, !63, !63}
!3525 = !{!3521, !3526, !3527, !3528, !3529}
!3526 = !DILocalVariable(name: "x", arg: 2, scope: !3522, file: !8, line: 155, type: !22)
!3527 = !DILocalVariable(name: "z", arg: 3, scope: !3522, file: !8, line: 155, type: !22)
!3528 = !DILocalVariable(name: "u", arg: 4, scope: !3522, file: !8, line: 155, type: !63)
!3529 = !DILocalVariable(name: "v", arg: 5, scope: !3522, file: !8, line: 155, type: !63)
!3530 = !DILocation(line: 0, scope: !3522, inlinedAt: !3531)
!3531 = distinct !DILocation(line: 168, column: 142, scope: !3349)
!3532 = !DILocation(line: 158, column: 14, scope: !3522, inlinedAt: !3531, atomGroup: 1, atomRank: 2)
!3533 = !DILocation(line: 158, column: 12, scope: !3522, inlinedAt: !3531, atomGroup: 1, atomRank: 1)
!3534 = !DILocation(line: 158, column: 33, scope: !3522, inlinedAt: !3531, atomGroup: 2, atomRank: 2)
!3535 = !DILocation(line: 158, column: 31, scope: !3522, inlinedAt: !3531, atomGroup: 2, atomRank: 1)
!3536 = !DILocation(line: 165, column: 20, scope: !3344, atomGroup: 1331, atomRank: 2)
!3537 = !DILocation(line: 165, column: 16, scope: !3344, atomGroup: 1332, atomRank: 1)
!3538 = !DILocation(line: 165, column: 7, scope: !3345, atomGroup: 1333, atomRank: 1)
!3539 = !DILocation(line: 171, column: 33, scope: !3540)
!3540 = distinct !DILexicalBlock(scope: !3541, file: !8, line: 171, column: 33)
!3541 = distinct !DILexicalBlock(scope: !3542, file: !8, line: 171, column: 14)
!3542 = distinct !DILexicalBlock(scope: !3543, file: !8, line: 171, column: 14)
!3543 = distinct !DILexicalBlock(scope: !3544, file: !8, line: 171, column: 13)
!3544 = distinct !DILexicalBlock(scope: !3325, file: !8, line: 171, column: 5)
!3545 = !DILocation(line: 171, column: 40, scope: !3540, atomGroup: 27, atomRank: 2)
!3546 = !DILocation(line: 171, column: 40, scope: !3540, atomGroup: 27, atomRank: 1)
!3547 = !DILocation(line: 171, column: 27, scope: !3541, atomGroup: 29, atomRank: 2)
!3548 = !DILocation(line: 171, column: 23, scope: !3541, atomGroup: 25, atomRank: 1)
!3549 = !DILocation(line: 171, column: 14, scope: !3542, atomGroup: 26, atomRank: 1)
!3550 = distinct !{!3550, !3551, !3552}
!3551 = !DILocation(line: 171, column: 14, scope: !3542)
!3552 = !DILocation(line: 171, column: 55, scope: !3542)
!3553 = !DILocation(line: 171, column: 65, scope: !3554, atomGroup: 31, atomRank: 2)
!3554 = distinct !DILexicalBlock(scope: !3543, file: !8, line: 171, column: 64)
!3555 = !DILocation(line: 171, column: 65, scope: !3554, atomGroup: 31, atomRank: 1)
!3556 = !DILocation(line: 172, column: 2, scope: !3354, atomGroup: 1095, atomRank: 1)
!3557 = !DILocation(line: 172, column: 13, scope: !3353, atomGroup: 34, atomRank: 1)
!3558 = !DILocation(line: 173, column: 3, scope: !3352)
!3559 = !DILocation(line: 173, column: 14, scope: !3352, atomGroup: 36, atomRank: 1)
!3560 = distinct !DIAssignID()
!3561 = distinct !DIAssignID()
!3562 = distinct !DIAssignID()
!3563 = !DILocation(line: 174, column: 13, scope: !3352)
!3564 = !DILocation(line: 174, column: 21, scope: !3352)
!3565 = !DILocation(line: 174, column: 20, scope: !3352)
!3566 = !DILocation(line: 174, column: 31, scope: !3352)
!3567 = !DILocation(line: 174, column: 41, scope: !3352)
!3568 = !DILocation(line: 174, column: 40, scope: !3352)
!3569 = !DILocation(line: 174, column: 29, scope: !3352)
!3570 = !DILocation(line: 174, column: 51, scope: !3352)
!3571 = !DILocation(line: 174, column: 58, scope: !3352)
!3572 = !DILocation(line: 174, column: 69, scope: !3352)
!3573 = !DILocation(line: 174, column: 78, scope: !3352)
!3574 = !DILocation(line: 174, column: 67, scope: !3352)
!3575 = !DILocation(line: 174, column: 49, scope: !3352, atomGroup: 37, atomRank: 2)
!3576 = !DILocation(line: 174, column: 110, scope: !3352)
!3577 = !DILocation(line: 174, column: 120, scope: !3352)
!3578 = !DILocation(line: 174, column: 119, scope: !3352)
!3579 = !DILocation(line: 174, column: 108, scope: !3352)
!3580 = !DILocation(line: 174, column: 130, scope: !3352)
!3581 = !DILocation(line: 174, column: 137, scope: !3352)
!3582 = !DILocation(line: 174, column: 146, scope: !3352)
!3583 = !DILocation(line: 174, column: 128, scope: !3352, atomGroup: 38, atomRank: 2)
!3584 = !DILocation(line: 175, column: 29, scope: !3352)
!3585 = !DILocation(line: 175, column: 67, scope: !3352)
!3586 = !DILocation(line: 175, column: 49, scope: !3352, atomGroup: 39, atomRank: 2)
!3587 = !DILocation(line: 176, column: 8, scope: !3588)
!3588 = distinct !DILexicalBlock(scope: !3352, file: !8, line: 176, column: 6)
!3589 = !DILocation(line: 176, column: 14, scope: !3588)
!3590 = !DILocation(line: 176, column: 11, scope: !3588)
!3591 = !DILocation(line: 176, column: 20, scope: !3588)
!3592 = !DILocation(line: 176, column: 17, scope: !3588)
!3593 = !DILocation(line: 176, column: 23, scope: !3588, atomGroup: 40, atomRank: 2)
!3594 = !DILocation(line: 176, column: 23, scope: !3588, atomGroup: 40, atomRank: 1)
!3595 = !DILocation(line: 177, column: 30, scope: !3596)
!3596 = distinct !DILexicalBlock(scope: !3597, file: !8, line: 177, column: 3)
!3597 = distinct !DILexicalBlock(scope: !3352, file: !8, line: 177, column: 3)
!3598 = !DILocation(line: 177, column: 38, scope: !3596)
!3599 = !DILocation(line: 177, column: 36, scope: !3596)
!3600 = !DILocation(line: 0, scope: !2477, inlinedAt: !3601)
!3601 = distinct !DILocation(line: 177, column: 19, scope: !3596)
!3602 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 7, atomRank: 2)
!3603 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 6, atomRank: 2)
!3604 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 8, atomRank: 2)
!3605 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 6, atomRank: 1)
!3606 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1096, atomRank: 2)
!3607 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1097, atomRank: 2)
!3608 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1098, atomRank: 2)
!3609 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1097, atomRank: 1)
!3610 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1101, atomRank: 2)
!3611 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1102, atomRank: 2)
!3612 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1103, atomRank: 2)
!3613 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1102, atomRank: 1)
!3614 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1106, atomRank: 2)
!3615 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1107, atomRank: 2)
!3616 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1108, atomRank: 2)
!3617 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1107, atomRank: 1)
!3618 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1111, atomRank: 2)
!3619 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1112, atomRank: 2)
!3620 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1113, atomRank: 2)
!3621 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1112, atomRank: 1)
!3622 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1116, atomRank: 2)
!3623 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1117, atomRank: 2)
!3624 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1118, atomRank: 2)
!3625 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1117, atomRank: 1)
!3626 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1121, atomRank: 2)
!3627 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1122, atomRank: 2)
!3628 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1123, atomRank: 2)
!3629 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1122, atomRank: 1)
!3630 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1126, atomRank: 2)
!3631 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1127, atomRank: 2)
!3632 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1128, atomRank: 2)
!3633 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1127, atomRank: 1)
!3634 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1131, atomRank: 2)
!3635 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1132, atomRank: 2)
!3636 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1133, atomRank: 2)
!3637 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1132, atomRank: 1)
!3638 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1136, atomRank: 2)
!3639 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1137, atomRank: 2)
!3640 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1138, atomRank: 2)
!3641 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1137, atomRank: 1)
!3642 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1141, atomRank: 2)
!3643 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1142, atomRank: 2)
!3644 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1143, atomRank: 2)
!3645 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1142, atomRank: 1)
!3646 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1146, atomRank: 2)
!3647 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1147, atomRank: 2)
!3648 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1148, atomRank: 2)
!3649 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1147, atomRank: 1)
!3650 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1151, atomRank: 2)
!3651 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1152, atomRank: 2)
!3652 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1153, atomRank: 2)
!3653 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1152, atomRank: 1)
!3654 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1156, atomRank: 2)
!3655 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1157, atomRank: 2)
!3656 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1158, atomRank: 2)
!3657 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1157, atomRank: 1)
!3658 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1161, atomRank: 2)
!3659 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1162, atomRank: 2)
!3660 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1163, atomRank: 2)
!3661 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1162, atomRank: 1)
!3662 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1166, atomRank: 2)
!3663 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1167, atomRank: 2)
!3664 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1168, atomRank: 2)
!3665 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1167, atomRank: 1)
!3666 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1171, atomRank: 2)
!3667 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1172, atomRank: 2)
!3668 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1173, atomRank: 2)
!3669 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1172, atomRank: 1)
!3670 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1176, atomRank: 2)
!3671 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1177, atomRank: 2)
!3672 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1178, atomRank: 2)
!3673 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1177, atomRank: 1)
!3674 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1181, atomRank: 2)
!3675 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1182, atomRank: 2)
!3676 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1183, atomRank: 2)
!3677 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1182, atomRank: 1)
!3678 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1186, atomRank: 2)
!3679 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1187, atomRank: 2)
!3680 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1188, atomRank: 2)
!3681 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1187, atomRank: 1)
!3682 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1191, atomRank: 2)
!3683 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1192, atomRank: 2)
!3684 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1193, atomRank: 2)
!3685 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1192, atomRank: 1)
!3686 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1196, atomRank: 2)
!3687 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1197, atomRank: 2)
!3688 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1198, atomRank: 2)
!3689 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1197, atomRank: 1)
!3690 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1201, atomRank: 2)
!3691 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1202, atomRank: 2)
!3692 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1203, atomRank: 2)
!3693 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1202, atomRank: 1)
!3694 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1206, atomRank: 2)
!3695 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1207, atomRank: 2)
!3696 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1208, atomRank: 2)
!3697 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1207, atomRank: 1)
!3698 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1211, atomRank: 2)
!3699 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1212, atomRank: 2)
!3700 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1213, atomRank: 2)
!3701 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1212, atomRank: 1)
!3702 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1216, atomRank: 2)
!3703 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1217, atomRank: 2)
!3704 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1218, atomRank: 2)
!3705 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1217, atomRank: 1)
!3706 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1221, atomRank: 2)
!3707 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1222, atomRank: 2)
!3708 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1223, atomRank: 2)
!3709 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1222, atomRank: 1)
!3710 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1226, atomRank: 2)
!3711 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1227, atomRank: 2)
!3712 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1228, atomRank: 2)
!3713 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1227, atomRank: 1)
!3714 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1231, atomRank: 2)
!3715 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1232, atomRank: 2)
!3716 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1233, atomRank: 2)
!3717 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1232, atomRank: 1)
!3718 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1236, atomRank: 2)
!3719 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1237, atomRank: 2)
!3720 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1238, atomRank: 2)
!3721 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1237, atomRank: 1)
!3722 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1241, atomRank: 2)
!3723 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1242, atomRank: 2)
!3724 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1243, atomRank: 2)
!3725 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1242, atomRank: 1)
!3726 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1246, atomRank: 2)
!3727 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1247, atomRank: 2)
!3728 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1248, atomRank: 2)
!3729 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1247, atomRank: 1)
!3730 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1251, atomRank: 2)
!3731 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1252, atomRank: 2)
!3732 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1253, atomRank: 2)
!3733 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1252, atomRank: 1)
!3734 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1256, atomRank: 2)
!3735 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1257, atomRank: 2)
!3736 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1258, atomRank: 2)
!3737 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1257, atomRank: 1)
!3738 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1261, atomRank: 2)
!3739 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1262, atomRank: 2)
!3740 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1263, atomRank: 2)
!3741 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1262, atomRank: 1)
!3742 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1266, atomRank: 2)
!3743 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1267, atomRank: 2)
!3744 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1268, atomRank: 2)
!3745 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1267, atomRank: 1)
!3746 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1271, atomRank: 2)
!3747 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1272, atomRank: 2)
!3748 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1273, atomRank: 2)
!3749 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1272, atomRank: 1)
!3750 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1276, atomRank: 2)
!3751 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1277, atomRank: 2)
!3752 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1278, atomRank: 2)
!3753 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1277, atomRank: 1)
!3754 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1281, atomRank: 2)
!3755 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1282, atomRank: 2)
!3756 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1283, atomRank: 2)
!3757 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1282, atomRank: 1)
!3758 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1286, atomRank: 2)
!3759 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1287, atomRank: 2)
!3760 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1288, atomRank: 2)
!3761 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1287, atomRank: 1)
!3762 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1291, atomRank: 2)
!3763 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1292, atomRank: 2)
!3764 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1293, atomRank: 2)
!3765 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1292, atomRank: 1)
!3766 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1296, atomRank: 2)
!3767 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1297, atomRank: 2)
!3768 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1298, atomRank: 2)
!3769 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1297, atomRank: 1)
!3770 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1301, atomRank: 2)
!3771 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1302, atomRank: 2)
!3772 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1303, atomRank: 2)
!3773 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1302, atomRank: 1)
!3774 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1306, atomRank: 2)
!3775 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1307, atomRank: 2)
!3776 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1308, atomRank: 2)
!3777 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1307, atomRank: 1)
!3778 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1311, atomRank: 2)
!3779 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1312, atomRank: 2)
!3780 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1313, atomRank: 2)
!3781 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1312, atomRank: 1)
!3782 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1316, atomRank: 2)
!3783 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1317, atomRank: 2)
!3784 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1318, atomRank: 2)
!3785 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1317, atomRank: 1)
!3786 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3601, atomGroup: 1321, atomRank: 2)
!3787 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1322, atomRank: 2)
!3788 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3601, atomGroup: 1323, atomRank: 2)
!3789 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1322, atomRank: 1)
!3790 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3601, atomGroup: 1327, atomRank: 2)
!3791 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3601, atomGroup: 1327, atomRank: 1)
!3792 = !DILocation(line: 177, column: 16, scope: !3596, atomGroup: 45, atomRank: 2)
!3793 = !DILocation(line: 177, column: 12, scope: !3596, atomGroup: 43, atomRank: 1)
!3794 = !DILocation(line: 177, column: 3, scope: !3597, atomGroup: 44, atomRank: 1)
!3795 = distinct !{!3795, !3796, !3797}
!3796 = !DILocation(line: 177, column: 3, scope: !3597)
!3797 = !DILocation(line: 177, column: 50, scope: !3597)
!3798 = !DILocation(line: 178, column: 7, scope: !3799, atomGroup: 47, atomRank: 1)
!3799 = distinct !DILexicalBlock(scope: !3352, file: !8, line: 178, column: 6)
!3800 = !DILocation(line: 178, column: 14, scope: !3799)
!3801 = !DILocation(line: 178, column: 33, scope: !3799)
!3802 = !DILocalVariable(name: "v", arg: 1, scope: !3803, file: !8, line: 278, type: !142)
!3803 = distinct !DISubprogram(name: "td_next_emit", scope: !8, file: !8, line: 278, type: !394, scopeLine: 278, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3804, keyInstructions: true)
!3804 = !{!3802, !3805, !3806}
!3805 = !DILocalVariable(name: "u", arg: 2, scope: !3803, file: !8, line: 278, type: !128)
!3806 = !DILocalVariable(name: "n", scope: !3803, file: !8, line: 278, type: !3807)
!3807 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1934, size: 64)
!3808 = !DILocation(line: 0, scope: !3803, inlinedAt: !3809)
!3809 = distinct !DILocation(line: 178, column: 44, scope: !3799)
!3810 = !DILocation(line: 278, column: 77, scope: !3803, inlinedAt: !3809)
!3811 = !DILocation(line: 278, column: 84, scope: !3803, inlinedAt: !3809)
!3812 = !DILocation(line: 278, column: 93, scope: !3803, inlinedAt: !3809)
!3813 = !DILocation(line: 278, column: 100, scope: !3803, inlinedAt: !3809)
!3814 = !DILocation(line: 278, column: 108, scope: !3803, inlinedAt: !3809)
!3815 = !DILocation(line: 278, column: 114, scope: !3803, inlinedAt: !3809)
!3816 = !DILocalVariable(name: "next", scope: !3817, file: !8, line: 275, type: !1934)
!3817 = distinct !DILexicalBlock(scope: !3818, file: !8, line: 275, column: 29)
!3818 = distinct !DILexicalBlock(scope: !3819, file: !8, line: 275, column: 2)
!3819 = distinct !DILexicalBlock(scope: !3820, file: !8, line: 275, column: 2)
!3820 = distinct !DISubprogram(name: "td_remesh_from", scope: !8, file: !8, line: 273, type: !3821, scopeLine: 273, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3823, keyInstructions: true)
!3821 = !DISubroutineType(types: !3822)
!3822 = !{null, !5, !142, !12, !142, !1896, !409, !128}
!3823 = !{!3824, !3825, !3826, !3827, !3828, !3829, !3830, !3831, !3816}
!3824 = !DILocalVariable(name: "t", arg: 1, scope: !3820, file: !8, line: 273, type: !5)
!3825 = !DILocalVariable(name: "v", arg: 2, scope: !3820, file: !8, line: 273, type: !142)
!3826 = !DILocalVariable(name: "start", arg: 3, scope: !3820, file: !8, line: 273, type: !12)
!3827 = !DILocalVariable(name: "box", arg: 4, scope: !3820, file: !8, line: 273, type: !142)
!3828 = !DILocalVariable(name: "soil", arg: 5, scope: !3820, file: !8, line: 273, type: !1896)
!3829 = !DILocalVariable(name: "cb", arg: 6, scope: !3820, file: !8, line: 273, type: !409)
!3830 = !DILocalVariable(name: "user", arg: 7, scope: !3820, file: !8, line: 273, type: !128)
!3831 = !DILocalVariable(name: "i", scope: !3820, file: !8, line: 274, type: !12)
!3832 = !DILocation(line: 0, scope: !3817, inlinedAt: !3833)
!3833 = distinct !DILocation(line: 278, column: 59, scope: !3803, inlinedAt: !3809)
!3834 = !DILocation(line: 0, scope: !3820, inlinedAt: !3833)
!3835 = !DILocation(line: 275, column: 6, scope: !3819, inlinedAt: !3833)
!3836 = !DILocation(line: 275, scope: !3819, inlinedAt: !3833, atomGroup: 1, atomRank: 1)
!3837 = !DILocation(line: 275, column: 19, scope: !3818, inlinedAt: !3833)
!3838 = !DILocation(line: 275, column: 15, scope: !3818, inlinedAt: !3833, atomGroup: 2, atomRank: 1)
!3839 = !DILocation(line: 275, column: 2, scope: !3819, inlinedAt: !3833, atomGroup: 3, atomRank: 1)
!3840 = !DILocation(line: 275, column: 30, scope: !3817, inlinedAt: !3833)
!3841 = !DILocation(line: 275, column: 42, scope: !3817, inlinedAt: !3833, atomGroup: 4, atomRank: 1)
!3842 = distinct !DIAssignID()
!3843 = distinct !DIAssignID()
!3844 = distinct !DIAssignID()
!3845 = distinct !DIAssignID()
!3846 = !DILocation(line: 275, column: 58, scope: !3817, inlinedAt: !3833, atomGroup: 4, atomRank: 2)
!3847 = distinct !DIAssignID()
!3848 = !DILocation(line: 275, column: 42, scope: !3817, inlinedAt: !3833)
!3849 = distinct !DIAssignID()
!3850 = distinct !DIAssignID()
!3851 = !DILocation(line: 275, column: 85, scope: !3852, inlinedAt: !3833)
!3852 = distinct !DILexicalBlock(scope: !3817, file: !8, line: 275, column: 70)
!3853 = !DILocation(line: 275, column: 70, scope: !3852, inlinedAt: !3833)
!3854 = !DILocation(line: 275, column: 70, scope: !3852, inlinedAt: !3833, atomGroup: 5, atomRank: 2)
!3855 = !DILocation(line: 275, column: 135, scope: !3818, inlinedAt: !3833)
!3856 = !DILocation(line: 276, column: 6, scope: !3857, inlinedAt: !3833, atomGroup: 9, atomRank: 2)
!3857 = distinct !DILexicalBlock(scope: !3820, file: !8, line: 276, column: 5)
!3858 = !DILocation(line: 276, column: 5, scope: !3857, inlinedAt: !3833, atomGroup: 9, atomRank: 1)
!3859 = !DILocation(line: 276, column: 11, scope: !3857, inlinedAt: !3833)
!3860 = !DILocation(line: 179, column: 2, scope: !3353)
!3861 = !DILocation(line: 172, column: 11, scope: !3353)
!3862 = !DILocation(line: 172, column: 2, scope: !3354, atomGroup: 35, atomRank: 1)
!3863 = distinct !{!3863, !3864, !3865}
!3864 = !DILocation(line: 172, column: 2, scope: !3354)
!3865 = !DILocation(line: 179, column: 2, scope: !3354)
!3866 = !DILocation(line: 180, column: 1, scope: !3325)
!3867 = !DILocation(line: 180, column: 1, scope: !3325, atomGroup: 51, atomRank: 1)
!3868 = !DISubprogram(name: "ceilf", scope: !1390, file: !1390, line: 917, type: !2091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3869 = !DISubprogram(name: "floorf", scope: !1390, file: !1390, line: 921, type: !2091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3870 = distinct !DISubprogram(name: "td_profile", scope: !8, file: !8, line: 105, type: !3871, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3873, keyInstructions: true)
!3871 = !DISubroutineType(types: !3872)
!3872 = !{!22, !485, !22, !22, !63, !63}
!3873 = !{!3874, !3875, !3876, !3877, !3878, !3879, !3880, !3881, !3882}
!3874 = !DILocalVariable(name: "s", arg: 1, scope: !3870, file: !8, line: 105, type: !485)
!3875 = !DILocalVariable(name: "x", arg: 2, scope: !3870, file: !8, line: 105, type: !22)
!3876 = !DILocalVariable(name: "z", arg: 3, scope: !3870, file: !8, line: 105, type: !22)
!3877 = !DILocalVariable(name: "shade", arg: 4, scope: !3870, file: !8, line: 105, type: !63)
!3878 = !DILocalVariable(name: "cover", arg: 5, scope: !3870, file: !8, line: 105, type: !63)
!3879 = !DILocalVariable(name: "key", scope: !3870, file: !8, line: 106, type: !84)
!3880 = !DILocalVariable(name: "result", scope: !3870, file: !8, line: 106, type: !1904)
!3881 = !DILocalVariable(name: "expected", scope: !3870, file: !8, line: 106, type: !1904)
!3882 = !DILocalVariable(name: "hit", scope: !3870, file: !8, line: 106, type: !12)
!3883 = distinct !DIAssignID()
!3884 = !DILocation(line: 0, scope: !3870)
!3885 = distinct !DIAssignID()
!3886 = !DILocation(line: 106, column: 2, scope: !3870)
!3887 = !DILocation(line: 106, column: 19, scope: !3870)
!3888 = !DILocation(line: 106, column: 25, scope: !3870, atomGroup: 1, atomRank: 1)
!3889 = distinct !DIAssignID()
!3890 = distinct !DIAssignID()
!3891 = !DILocation(line: 0, scope: !2477, inlinedAt: !3892)
!3892 = distinct !DILocation(line: 109, column: 2, scope: !3870)
!3893 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 7, atomRank: 2)
!3894 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 6, atomRank: 2)
!3895 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 8, atomRank: 2)
!3896 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 6, atomRank: 1)
!3897 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 713, atomRank: 2)
!3898 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 714, atomRank: 2)
!3899 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 715, atomRank: 2)
!3900 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 714, atomRank: 1)
!3901 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 718, atomRank: 2)
!3902 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 719, atomRank: 2)
!3903 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 720, atomRank: 2)
!3904 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 719, atomRank: 1)
!3905 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 723, atomRank: 2)
!3906 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 724, atomRank: 2)
!3907 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 725, atomRank: 2)
!3908 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 724, atomRank: 1)
!3909 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 728, atomRank: 2)
!3910 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 729, atomRank: 2)
!3911 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 730, atomRank: 2)
!3912 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 729, atomRank: 1)
!3913 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 733, atomRank: 2)
!3914 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 734, atomRank: 2)
!3915 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 735, atomRank: 2)
!3916 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 734, atomRank: 1)
!3917 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 738, atomRank: 2)
!3918 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 739, atomRank: 2)
!3919 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 740, atomRank: 2)
!3920 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 739, atomRank: 1)
!3921 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 743, atomRank: 2)
!3922 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 744, atomRank: 2)
!3923 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 745, atomRank: 2)
!3924 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 744, atomRank: 1)
!3925 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 748, atomRank: 2)
!3926 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 749, atomRank: 2)
!3927 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 750, atomRank: 2)
!3928 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 749, atomRank: 1)
!3929 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 753, atomRank: 2)
!3930 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 754, atomRank: 2)
!3931 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 755, atomRank: 2)
!3932 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 754, atomRank: 1)
!3933 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 758, atomRank: 2)
!3934 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 759, atomRank: 2)
!3935 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 760, atomRank: 2)
!3936 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 759, atomRank: 1)
!3937 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 763, atomRank: 2)
!3938 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 764, atomRank: 2)
!3939 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 765, atomRank: 2)
!3940 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 764, atomRank: 1)
!3941 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 768, atomRank: 2)
!3942 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 769, atomRank: 2)
!3943 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 770, atomRank: 2)
!3944 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 769, atomRank: 1)
!3945 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 773, atomRank: 2)
!3946 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 774, atomRank: 2)
!3947 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 775, atomRank: 2)
!3948 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 774, atomRank: 1)
!3949 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 778, atomRank: 2)
!3950 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 779, atomRank: 2)
!3951 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 780, atomRank: 2)
!3952 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 779, atomRank: 1)
!3953 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 783, atomRank: 2)
!3954 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 784, atomRank: 2)
!3955 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 785, atomRank: 2)
!3956 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 784, atomRank: 1)
!3957 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 788, atomRank: 2)
!3958 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 789, atomRank: 2)
!3959 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 790, atomRank: 2)
!3960 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 789, atomRank: 1)
!3961 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 793, atomRank: 2)
!3962 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 794, atomRank: 2)
!3963 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 795, atomRank: 2)
!3964 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 794, atomRank: 1)
!3965 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 798, atomRank: 2)
!3966 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 799, atomRank: 2)
!3967 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 800, atomRank: 2)
!3968 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 799, atomRank: 1)
!3969 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 803, atomRank: 2)
!3970 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 804, atomRank: 2)
!3971 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 805, atomRank: 2)
!3972 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 804, atomRank: 1)
!3973 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 808, atomRank: 2)
!3974 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 809, atomRank: 2)
!3975 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 810, atomRank: 2)
!3976 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 809, atomRank: 1)
!3977 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 813, atomRank: 2)
!3978 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 814, atomRank: 2)
!3979 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 815, atomRank: 2)
!3980 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 814, atomRank: 1)
!3981 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 818, atomRank: 2)
!3982 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 819, atomRank: 2)
!3983 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 820, atomRank: 2)
!3984 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 819, atomRank: 1)
!3985 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 823, atomRank: 2)
!3986 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 824, atomRank: 2)
!3987 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 825, atomRank: 2)
!3988 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 824, atomRank: 1)
!3989 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 828, atomRank: 2)
!3990 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 829, atomRank: 2)
!3991 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 830, atomRank: 2)
!3992 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 829, atomRank: 1)
!3993 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 833, atomRank: 2)
!3994 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 834, atomRank: 2)
!3995 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 835, atomRank: 2)
!3996 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 834, atomRank: 1)
!3997 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 838, atomRank: 2)
!3998 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 839, atomRank: 2)
!3999 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 840, atomRank: 2)
!4000 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 839, atomRank: 1)
!4001 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 843, atomRank: 2)
!4002 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 844, atomRank: 2)
!4003 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 845, atomRank: 2)
!4004 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 844, atomRank: 1)
!4005 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 848, atomRank: 2)
!4006 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 849, atomRank: 2)
!4007 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 850, atomRank: 2)
!4008 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 849, atomRank: 1)
!4009 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 853, atomRank: 2)
!4010 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 854, atomRank: 2)
!4011 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 855, atomRank: 2)
!4012 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 854, atomRank: 1)
!4013 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 858, atomRank: 2)
!4014 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 859, atomRank: 2)
!4015 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 860, atomRank: 2)
!4016 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 859, atomRank: 1)
!4017 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 863, atomRank: 2)
!4018 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 864, atomRank: 2)
!4019 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 865, atomRank: 2)
!4020 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 864, atomRank: 1)
!4021 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 868, atomRank: 2)
!4022 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 869, atomRank: 2)
!4023 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 870, atomRank: 2)
!4024 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 869, atomRank: 1)
!4025 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 873, atomRank: 2)
!4026 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 874, atomRank: 2)
!4027 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 875, atomRank: 2)
!4028 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 874, atomRank: 1)
!4029 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 878, atomRank: 2)
!4030 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 879, atomRank: 2)
!4031 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 880, atomRank: 2)
!4032 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 879, atomRank: 1)
!4033 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 883, atomRank: 2)
!4034 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 884, atomRank: 2)
!4035 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 885, atomRank: 2)
!4036 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 884, atomRank: 1)
!4037 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 888, atomRank: 2)
!4038 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 889, atomRank: 2)
!4039 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 890, atomRank: 2)
!4040 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 889, atomRank: 1)
!4041 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 893, atomRank: 2)
!4042 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 894, atomRank: 2)
!4043 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 895, atomRank: 2)
!4044 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 894, atomRank: 1)
!4045 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 898, atomRank: 2)
!4046 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 899, atomRank: 2)
!4047 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 900, atomRank: 2)
!4048 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 899, atomRank: 1)
!4049 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 903, atomRank: 2)
!4050 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 904, atomRank: 2)
!4051 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 905, atomRank: 2)
!4052 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 904, atomRank: 1)
!4053 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 908, atomRank: 2)
!4054 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 909, atomRank: 2)
!4055 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 910, atomRank: 2)
!4056 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 909, atomRank: 1)
!4057 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 913, atomRank: 2)
!4058 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 914, atomRank: 2)
!4059 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 915, atomRank: 2)
!4060 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 914, atomRank: 1)
!4061 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 918, atomRank: 2)
!4062 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 919, atomRank: 2)
!4063 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 920, atomRank: 2)
!4064 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 919, atomRank: 1)
!4065 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 923, atomRank: 2)
!4066 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 924, atomRank: 2)
!4067 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 925, atomRank: 2)
!4068 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 924, atomRank: 1)
!4069 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 928, atomRank: 2)
!4070 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 929, atomRank: 2)
!4071 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 930, atomRank: 2)
!4072 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 929, atomRank: 1)
!4073 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 933, atomRank: 2)
!4074 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 934, atomRank: 2)
!4075 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 935, atomRank: 2)
!4076 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 934, atomRank: 1)
!4077 = !DILocation(line: 33, column: 109, scope: !2477, inlinedAt: !3892, atomGroup: 938, atomRank: 2)
!4078 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 939, atomRank: 2)
!4079 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !3892, atomGroup: 940, atomRank: 2)
!4080 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 939, atomRank: 1)
!4081 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !3892, atomGroup: 944, atomRank: 2)
!4082 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !3892, atomGroup: 944, atomRank: 1)
!4083 = !DILocation(line: 109, column: 31, scope: !3870)
!4084 = !DILocation(line: 0, scope: !2477, inlinedAt: !4085)
!4085 = distinct !DILocation(line: 109, column: 20, scope: !3870)
!4086 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !4085, atomGroup: 6, atomRank: 2)
!4087 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !4085, atomGroup: 8, atomRank: 2)
!4088 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !4085, atomGroup: 6, atomRank: 1)
!4089 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !4085, atomGroup: 949, atomRank: 2)
!4090 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !4085, atomGroup: 950, atomRank: 2)
!4091 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !4085, atomGroup: 949, atomRank: 1)
!4092 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !4085, atomGroup: 954, atomRank: 2)
!4093 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !4085, atomGroup: 955, atomRank: 2)
!4094 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !4085, atomGroup: 954, atomRank: 1)
!4095 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !4085, atomGroup: 959, atomRank: 2)
!4096 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !4085, atomGroup: 959, atomRank: 1)
!4097 = !DILocation(line: 109, column: 52, scope: !3870)
!4098 = !DILocation(line: 0, scope: !2477, inlinedAt: !4099)
!4099 = distinct !DILocation(line: 109, column: 41, scope: !3870)
!4100 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !4099, atomGroup: 6, atomRank: 2)
!4101 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !4099, atomGroup: 8, atomRank: 2)
!4102 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !4099, atomGroup: 6, atomRank: 1)
!4103 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !4099, atomGroup: 964, atomRank: 2)
!4104 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !4099, atomGroup: 965, atomRank: 2)
!4105 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !4099, atomGroup: 964, atomRank: 1)
!4106 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !4099, atomGroup: 969, atomRank: 2)
!4107 = !DILocation(line: 33, column: 104, scope: !2477, inlinedAt: !4099, atomGroup: 970, atomRank: 2)
!4108 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !4099, atomGroup: 969, atomRank: 1)
!4109 = !DILocation(line: 33, column: 107, scope: !2477, inlinedAt: !4099, atomGroup: 974, atomRank: 2)
!4110 = !DILocation(line: 33, column: 106, scope: !2477, inlinedAt: !4099, atomGroup: 974, atomRank: 1)
!4111 = !DILocation(line: 109, column: 62, scope: !3870)
!4112 = !DILocation(line: 109, column: 69, scope: !3870, atomGroup: 3, atomRank: 1)
!4113 = distinct !DIAssignID()
!4114 = !DILocation(line: 110, column: 6, scope: !3870, atomGroup: 4, atomRank: 2)
!4115 = !DILocation(line: 111, column: 6, scope: !4116, atomGroup: 5, atomRank: 2)
!4116 = distinct !DILexicalBlock(scope: !3870, file: !8, line: 111, column: 5)
!4117 = !DILocation(line: 111, column: 5, scope: !4116, atomGroup: 5, atomRank: 1)
!4118 = !DILocation(line: 112, column: 39, scope: !4119, atomGroup: 7, atomRank: 1)
!4119 = distinct !DILexicalBlock(scope: !4116, file: !8, line: 111, column: 10)
!4120 = !DILocation(line: 112, column: 56, scope: !4119, atomGroup: 8, atomRank: 1)
!4121 = !DILocalVariable(name: "s", arg: 1, scope: !4122, file: !8, line: 81, type: !485)
!4122 = distinct !DISubprogram(name: "td_profile_uncached", scope: !8, file: !8, line: 81, type: !3871, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4123, keyInstructions: true)
!4123 = !{!4121, !4124, !4125, !4126, !4127, !4128, !4129, !4130, !4131, !4132, !4133, !4134, !4135, !4136}
!4124 = !DILocalVariable(name: "x", arg: 2, scope: !4122, file: !8, line: 81, type: !22)
!4125 = !DILocalVariable(name: "z", arg: 3, scope: !4122, file: !8, line: 81, type: !22)
!4126 = !DILocalVariable(name: "shade", arg: 4, scope: !4122, file: !8, line: 81, type: !63)
!4127 = !DILocalVariable(name: "cover", arg: 5, scope: !4122, file: !8, line: 81, type: !63)
!4128 = !DILocalVariable(name: "q", scope: !4122, file: !8, line: 82, type: !22)
!4129 = !DILocalVariable(name: "k", scope: !4122, file: !8, line: 82, type: !22)
!4130 = !DILocalVariable(name: "ph", scope: !4122, file: !8, line: 82, type: !22)
!4131 = !DILocalVariable(name: "n", scope: !4122, file: !8, line: 82, type: !22)
!4132 = !DILocalVariable(name: "f", scope: !4122, file: !8, line: 82, type: !22)
!4133 = !DILocalVariable(name: "lip", scope: !4122, file: !8, line: 82, type: !22)
!4134 = !DILocalVariable(name: "scorch", scope: !4122, file: !8, line: 82, type: !22)
!4135 = !DILocalVariable(name: "p", scope: !4122, file: !8, line: 82, type: !22)
!4136 = !DILocalVariable(name: "u", scope: !4137, file: !8, line: 97, type: !22)
!4137 = distinct !DILexicalBlock(scope: !4138, file: !8, line: 97, column: 13)
!4138 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 97, column: 5)
!4139 = !DILocation(line: 0, scope: !4122, inlinedAt: !4140)
!4140 = distinct !DILocation(line: 112, column: 13, scope: !4119)
!4141 = !DILocalVariable(name: "s", arg: 1, scope: !4142, file: !8, line: 39, type: !485)
!4142 = distinct !DISubprogram(name: "td_dist2", scope: !8, file: !8, line: 39, type: !4143, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4145, keyInstructions: true)
!4143 = !DISubroutineType(types: !4144)
!4144 = !{!22, !485, !22, !22}
!4145 = !{!4141, !4146, !4147, !4148, !4149, !4150, !4151}
!4146 = !DILocalVariable(name: "x", arg: 2, scope: !4142, file: !8, line: 39, type: !22)
!4147 = !DILocalVariable(name: "z", arg: 3, scope: !4142, file: !8, line: 39, type: !22)
!4148 = !DILocalVariable(name: "dx", scope: !4142, file: !8, line: 40, type: !22)
!4149 = !DILocalVariable(name: "dz", scope: !4142, file: !8, line: 40, type: !22)
!4150 = !DILocalVariable(name: "l", scope: !4142, file: !8, line: 40, type: !22)
!4151 = !DILocalVariable(name: "t", scope: !4142, file: !8, line: 40, type: !22)
!4152 = !DILocation(line: 0, scope: !4142, inlinedAt: !4153)
!4153 = distinct !DILocation(line: 82, column: 16, scope: !4122, inlinedAt: !4140)
!4154 = !DILocation(line: 40, column: 14, scope: !4142, inlinedAt: !4153)
!4155 = !DILocation(line: 40, column: 20, scope: !4142, inlinedAt: !4153)
!4156 = !DILocation(line: 40, column: 16, scope: !4142, inlinedAt: !4153, atomGroup: 1, atomRank: 2)
!4157 = !DILocation(line: 40, column: 29, scope: !4142, inlinedAt: !4153)
!4158 = !DILocation(line: 40, column: 35, scope: !4142, inlinedAt: !4153)
!4159 = !DILocation(line: 40, column: 31, scope: !4142, inlinedAt: !4153, atomGroup: 2, atomRank: 2)
!4160 = !DILocation(line: 40, column: 42, scope: !4142, inlinedAt: !4153)
!4161 = !DILocation(line: 40, column: 48, scope: !4142, inlinedAt: !4153)
!4162 = !DILocation(line: 40, column: 45, scope: !4142, inlinedAt: !4153, atomGroup: 3, atomRank: 2)
!4163 = !DILocation(line: 40, column: 55, scope: !4142, inlinedAt: !4153, atomGroup: 5, atomRank: 2)
!4164 = !DILocation(line: 40, column: 54, scope: !4142, inlinedAt: !4153, atomGroup: 5, atomRank: 1)
!4165 = !DILocation(line: 40, column: 82, scope: !4142, inlinedAt: !4153)
!4166 = !DILocation(line: 40, column: 89, scope: !4142, inlinedAt: !4153)
!4167 = !DILocation(line: 40, column: 95, scope: !4142, inlinedAt: !4153)
!4168 = !DILocation(line: 40, column: 102, scope: !4142, inlinedAt: !4153)
!4169 = !DILocation(line: 40, column: 92, scope: !4142, inlinedAt: !4153)
!4170 = !DILocation(line: 40, column: 106, scope: !4142, inlinedAt: !4153)
!4171 = !DILocation(line: 0, scope: !2385, inlinedAt: !4172)
!4172 = distinct !DILocation(line: 40, column: 70, scope: !4142, inlinedAt: !4153)
!4173 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !4172, atomGroup: 2, atomRank: 2)
!4174 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !4172, atomGroup: 2, atomRank: 1)
!4175 = !DILocation(line: 40, column: 54, scope: !4142, inlinedAt: !4153)
!4176 = !DILocation(line: 40, column: 54, scope: !4142, inlinedAt: !4153, atomGroup: 4, atomRank: 2)
!4177 = !DILocation(line: 41, column: 12, scope: !4142, inlinedAt: !4153)
!4178 = !DILocation(line: 41, column: 10, scope: !4142, inlinedAt: !4153)
!4179 = !DILocation(line: 41, column: 3, scope: !4142, inlinedAt: !4153, atomGroup: 6, atomRank: 2)
!4180 = !DILocation(line: 41, column: 26, scope: !4142, inlinedAt: !4153)
!4181 = !DILocation(line: 41, column: 24, scope: !4142, inlinedAt: !4153)
!4182 = !DILocation(line: 41, column: 17, scope: !4142, inlinedAt: !4153, atomGroup: 7, atomRank: 2)
!4183 = !DILocation(line: 41, column: 38, scope: !4142, inlinedAt: !4153)
!4184 = !DILocation(line: 41, column: 42, scope: !4142, inlinedAt: !4153)
!4185 = !DILocation(line: 41, column: 40, scope: !4142, inlinedAt: !4153, atomGroup: 9, atomRank: 2)
!4186 = !DILocation(line: 82, column: 10, scope: !4122, inlinedAt: !4140)
!4187 = !DILocation(line: 82, column: 36, scope: !4122, inlinedAt: !4140)
!4188 = !DILocation(line: 82, column: 32, scope: !4122, inlinedAt: !4140, atomGroup: 1, atomRank: 2)
!4189 = !DILocation(line: 82, column: 65, scope: !4122, inlinedAt: !4140)
!4190 = !DILocation(line: 82, column: 85, scope: !4122, inlinedAt: !4140)
!4191 = !DILocation(line: 83, column: 17, scope: !4192, inlinedAt: !4140, atomGroup: 6, atomRank: 1)
!4192 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 83, column: 5)
!4193 = distinct !DIAssignID()
!4194 = !DILocation(line: 84, column: 17, scope: !4195, inlinedAt: !4140, atomGroup: 8, atomRank: 1)
!4195 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 84, column: 5)
!4196 = distinct !DIAssignID()
!4197 = !DILocation(line: 85, column: 6, scope: !4198, inlinedAt: !4140, atomGroup: 9, atomRank: 2)
!4198 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 85, column: 5)
!4199 = !DILocation(line: 85, column: 6, scope: !4198, inlinedAt: !4140, atomGroup: 9, atomRank: 1)
!4200 = !DILocation(line: 82, column: 67, scope: !4122, inlinedAt: !4140)
!4201 = !DILocation(line: 82, column: 87, scope: !4122, inlinedAt: !4140)
!4202 = !DILocation(line: 82, column: 81, scope: !4122, inlinedAt: !4140, atomGroup: 3, atomRank: 2)
!4203 = !DILocation(line: 82, column: 53, scope: !4122, inlinedAt: !4140, atomGroup: 2, atomRank: 2)
!4204 = !DILocation(line: 86, column: 24, scope: !4122, inlinedAt: !4140)
!4205 = !DILocation(line: 86, column: 26, scope: !4122, inlinedAt: !4140)
!4206 = !DILocation(line: 86, column: 18, scope: !4122, inlinedAt: !4140)
!4207 = !DILocation(line: 86, column: 17, scope: !4122, inlinedAt: !4140)
!4208 = !DILocation(line: 86, column: 51, scope: !4122, inlinedAt: !4140)
!4209 = !DILocation(line: 86, column: 53, scope: !4122, inlinedAt: !4140)
!4210 = !DILocation(line: 86, column: 81, scope: !4122, inlinedAt: !4140)
!4211 = !DILocation(line: 86, column: 67, scope: !4122, inlinedAt: !4140)
!4212 = !DILocation(line: 86, column: 45, scope: !4122, inlinedAt: !4140)
!4213 = !DILocation(line: 86, column: 44, scope: !4122, inlinedAt: !4140)
!4214 = !DILocation(line: 86, column: 30, scope: !4122, inlinedAt: !4140, atomGroup: 11, atomRank: 2)
!4215 = !DILocation(line: 87, column: 32, scope: !4122, inlinedAt: !4140)
!4216 = !DILocation(line: 87, column: 18, scope: !4122, inlinedAt: !4140)
!4217 = !DILocation(line: 87, column: 3, scope: !4122, inlinedAt: !4140, atomGroup: 12, atomRank: 2)
!4218 = !DILocation(line: 88, column: 6, scope: !4219, inlinedAt: !4140, atomGroup: 13, atomRank: 2)
!4219 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 88, column: 5)
!4220 = !DILocation(line: 88, column: 6, scope: !4219, inlinedAt: !4140, atomGroup: 13, atomRank: 1)
!4221 = !DILocation(line: 89, column: 29, scope: !4222, inlinedAt: !4140)
!4222 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 89, column: 5)
!4223 = !DILocation(line: 89, column: 32, scope: !4222, inlinedAt: !4140)
!4224 = !DILocation(line: 0, scope: !2385, inlinedAt: !4225)
!4225 = distinct !DILocation(line: 89, column: 18, scope: !4222, inlinedAt: !4140)
!4226 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !4225, atomGroup: 2, atomRank: 2)
!4227 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !4225, atomGroup: 2, atomRank: 1)
!4228 = !DILocation(line: 89, column: 17, scope: !4222, inlinedAt: !4140, atomGroup: 16, atomRank: 1)
!4229 = distinct !DIAssignID()
!4230 = !DILocation(line: 90, column: 6, scope: !4231, inlinedAt: !4140, atomGroup: 17, atomRank: 2)
!4231 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 90, column: 5)
!4232 = !DILocation(line: 90, column: 6, scope: !4231, inlinedAt: !4140, atomGroup: 17, atomRank: 1)
!4233 = !DILocation(line: 90, column: 63, scope: !4231, inlinedAt: !4140)
!4234 = !DILocation(line: 90, column: 60, scope: !4231, inlinedAt: !4140)
!4235 = !DILocation(line: 90, column: 78, scope: !4231, inlinedAt: !4140)
!4236 = !DILocation(line: 90, column: 42, scope: !4231, inlinedAt: !4140)
!4237 = !DILocation(line: 90, column: 41, scope: !4231, inlinedAt: !4140, atomGroup: 18, atomRank: 2)
!4238 = !DILocation(line: 90, column: 21, scope: !4231, inlinedAt: !4140)
!4239 = !DILocation(line: 91, column: 6, scope: !4240, inlinedAt: !4140, atomGroup: 19, atomRank: 2)
!4240 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 91, column: 5)
!4241 = !DILocation(line: 91, column: 6, scope: !4240, inlinedAt: !4140, atomGroup: 19, atomRank: 1)
!4242 = !DILocation(line: 92, column: 11, scope: !4243, inlinedAt: !4140)
!4243 = distinct !DILexicalBlock(scope: !4240, file: !8, line: 91, column: 22)
!4244 = !DILocation(line: 92, column: 13, scope: !4243, inlinedAt: !4140, atomGroup: 21, atomRank: 2)
!4245 = !DILocation(line: 92, column: 16, scope: !4243, inlinedAt: !4140, atomGroup: 21, atomRank: 1)
!4246 = !DILocation(line: 92, column: 59, scope: !4243, inlinedAt: !4140)
!4247 = !DILocation(line: 92, column: 85, scope: !4243, inlinedAt: !4140)
!4248 = !DILocation(line: 92, column: 82, scope: !4243, inlinedAt: !4140)
!4249 = !DILocation(line: 92, column: 100, scope: !4243, inlinedAt: !4140)
!4250 = !DILocation(line: 92, column: 64, scope: !4243, inlinedAt: !4140)
!4251 = !DILocation(line: 92, column: 63, scope: !4243, inlinedAt: !4140, atomGroup: 22, atomRank: 2)
!4252 = !DILocation(line: 93, column: 20, scope: !4253, inlinedAt: !4140, atomGroup: 24, atomRank: 2)
!4253 = distinct !DILexicalBlock(scope: !4243, file: !8, line: 93, column: 6)
!4254 = !DILocation(line: 93, column: 18, scope: !4253, inlinedAt: !4140, atomGroup: 24, atomRank: 1)
!4255 = distinct !DIAssignID()
!4256 = !DILocation(line: 94, column: 13, scope: !4243, inlinedAt: !4140)
!4257 = !DILocation(line: 94, column: 18, scope: !4243, inlinedAt: !4140, atomGroup: 25, atomRank: 2)
!4258 = !DILocation(line: 94, column: 3, scope: !4243, inlinedAt: !4140, atomGroup: 25, atomRank: 1)
!4259 = !DILocation(line: 96, column: 3, scope: !4122, inlinedAt: !4140, atomGroup: 26, atomRank: 2)
!4260 = !DILocation(line: 97, column: 8, scope: !4138, inlinedAt: !4140)
!4261 = !DILocation(line: 97, column: 5, scope: !4138, inlinedAt: !4140, atomGroup: 27, atomRank: 2)
!4262 = !DILocation(line: 97, column: 5, scope: !4138, inlinedAt: !4140, atomGroup: 27, atomRank: 1)
!4263 = !DILocation(line: 97, column: 33, scope: !4137, inlinedAt: !4140)
!4264 = !DILocation(line: 97, column: 48, scope: !4137, inlinedAt: !4140)
!4265 = !DILocation(line: 0, scope: !2385, inlinedAt: !4266)
!4266 = distinct !DILocation(line: 97, column: 22, scope: !4137, inlinedAt: !4140)
!4267 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !4266, atomGroup: 2, atomRank: 2)
!4268 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !4266, atomGroup: 2, atomRank: 1)
!4269 = !DILocation(line: 0, scope: !4137, inlinedAt: !4140)
!4270 = !DILocation(line: 97, column: 73, scope: !4137, inlinedAt: !4140)
!4271 = !DILocation(line: 97, column: 80, scope: !4137, inlinedAt: !4140)
!4272 = !DILocation(line: 97, column: 78, scope: !4137, inlinedAt: !4140)
!4273 = !DILocation(line: 97, column: 75, scope: !4137, inlinedAt: !4140)
!4274 = !DILocation(line: 97, column: 71, scope: !4137, inlinedAt: !4140, atomGroup: 29, atomRank: 2)
!4275 = !DILocation(line: 97, column: 84, scope: !4137, inlinedAt: !4140)
!4276 = !DILocation(line: 98, column: 13, scope: !4277, inlinedAt: !4140)
!4277 = distinct !DILexicalBlock(scope: !4138, file: !8, line: 98, column: 10)
!4278 = !DILocation(line: 0, scope: !4277, inlinedAt: !4140)
!4279 = !DILocation(line: 98, column: 18, scope: !4277, inlinedAt: !4140, atomGroup: 30, atomRank: 1)
!4280 = !DILocation(line: 98, column: 32, scope: !4277, inlinedAt: !4140, atomGroup: 32, atomRank: 2)
!4281 = !DILocation(line: 98, column: 30, scope: !4277, inlinedAt: !4140)
!4282 = !DILocation(line: 0, scope: !4138, inlinedAt: !4140)
!4283 = !DILocation(line: 100, column: 19, scope: !4284, inlinedAt: !4140)
!4284 = distinct !DILexicalBlock(scope: !4122, file: !8, line: 100, column: 5)
!4285 = !DILocation(line: 100, column: 40, scope: !4284, inlinedAt: !4140)
!4286 = !DILocation(line: 100, column: 26, scope: !4284, inlinedAt: !4140, atomGroup: 35, atomRank: 2)
!4287 = !DILocation(line: 100, column: 17, scope: !4284, inlinedAt: !4140, atomGroup: 35, atomRank: 1)
!4288 = distinct !DIAssignID()
!4289 = !DILocation(line: 101, column: 12, scope: !4122, inlinedAt: !4140)
!4290 = !DILocation(line: 101, column: 17, scope: !4122, inlinedAt: !4140, atomGroup: 36, atomRank: 2)
!4291 = !DILocation(line: 101, column: 2, scope: !4122, inlinedAt: !4140, atomGroup: 36, atomRank: 1)
!4292 = !DILocation(line: 112, column: 12, scope: !4119, atomGroup: 6, atomRank: 1)
!4293 = distinct !DIAssignID()
!4294 = !DILocation(line: 113, column: 3, scope: !4119)
!4295 = !DILocation(line: 114, column: 2, scope: !4119)
!4296 = !DILocation(line: 122, column: 18, scope: !4297)
!4297 = distinct !DILexicalBlock(scope: !3870, file: !8, line: 122, column: 5)
!4298 = !DILocation(line: 122, column: 18, scope: !4297, atomGroup: 10, atomRank: 2)
!4299 = !DILocation(line: 122, column: 17, scope: !4297, atomGroup: 10, atomRank: 1)
!4300 = !DILocation(line: 122, column: 44, scope: !4301)
!4301 = distinct !DILexicalBlock(scope: !3870, file: !8, line: 122, column: 31)
!4302 = !DILocation(line: 122, column: 44, scope: !4301, atomGroup: 12, atomRank: 2)
!4303 = !DILocation(line: 122, column: 43, scope: !4301, atomGroup: 12, atomRank: 1)
!4304 = !DILocation(line: 122, column: 61, scope: !3870, atomGroup: 14, atomRank: 2)
!4305 = !DILocation(line: 123, column: 1, scope: !3870)
!4306 = !DILocation(line: 122, column: 54, scope: !3870, atomGroup: 14, atomRank: 1)
!4307 = distinct !DISubprogram(name: "td_half", scope: !8, file: !8, line: 184, type: !4308, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4310, keyInstructions: true)
!4308 = !DISubroutineType(cc: DW_CC_nocall, types: !4309)
!4309 = !{null, !3024, !12, !485, !142, !142, !142, !1896, !409, !128}
!4310 = !{!4311, !4312, !4313, !4314, !4315, !4316, !4317, !4318, !4319, !4320, !4323, !4324, !4325, !4326, !4330}
!4311 = !DILocalVariable(name: "p", arg: 1, scope: !4307, file: !8, line: 184, type: !3024)
!4312 = !DILocalVariable(name: "n", arg: 2, scope: !4307, file: !8, line: 184, type: !12)
!4313 = !DILocalVariable(name: "s", arg: 3, scope: !4307, file: !8, line: 184, type: !485)
!4314 = !DILocalVariable(name: "f", arg: 4, scope: !4307, file: !8, line: 184, type: !142)
!4315 = !DILocalVariable(name: "c", arg: 5, scope: !4307, file: !8, line: 184, type: !142)
!4316 = !DILocalVariable(name: "box", arg: 6, scope: !4307, file: !8, line: 184, type: !142)
!4317 = !DILocalVariable(name: "soil", arg: 7, scope: !4307, file: !8, line: 184, type: !1896)
!4318 = !DILocalVariable(name: "cb", arg: 8, scope: !4307, file: !8, line: 184, type: !409)
!4319 = !DILocalVariable(name: "user", arg: 9, scope: !4307, file: !8, line: 184, type: !128)
!4320 = !DILocalVariable(name: "h", scope: !4307, file: !8, line: 185, type: !4321)
!4321 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 640, elements: !4322)
!4322 = !{!2106}
!4323 = !DILocalVariable(name: "sh", scope: !4307, file: !8, line: 185, type: !4321)
!4324 = !DILocalVariable(name: "cv", scope: !4307, file: !8, line: 185, type: !4321)
!4325 = !DILocalVariable(name: "i", scope: !4307, file: !8, line: 185, type: !12)
!4326 = !DILocalVariable(name: "a", scope: !4327, file: !8, line: 188, type: !22)
!4327 = distinct !DILexicalBlock(scope: !4328, file: !8, line: 187, column: 18)
!4328 = distinct !DILexicalBlock(scope: !4329, file: !8, line: 187, column: 2)
!4329 = distinct !DILexicalBlock(scope: !4307, file: !8, line: 187, column: 2)
!4330 = !DILocalVariable(name: "b", scope: !4327, file: !8, line: 188, type: !22)
!4331 = distinct !DIAssignID()
!4332 = !DILocation(line: 0, scope: !4307)
!4333 = distinct !DIAssignID()
!4334 = distinct !DIAssignID()
!4335 = !DILocation(line: 185, column: 2, scope: !4307)
!4336 = !DILocation(line: 187, column: 11, scope: !4328, atomGroup: 2, atomRank: 1)
!4337 = !DILocation(line: 187, column: 2, scope: !4329, atomGroup: 1337, atomRank: 1)
!4338 = !DILocation(line: 188, column: 21, scope: !4327)
!4339 = !DILocation(line: 188, column: 28, scope: !4327)
!4340 = !DILocation(line: 188, column: 34, scope: !4327)
!4341 = !DILocation(line: 188, column: 41, scope: !4327)
!4342 = !DILocation(line: 188, column: 33, scope: !4327)
!4343 = !DILocation(line: 188, column: 46, scope: !4327)
!4344 = !DILocation(line: 188, column: 52, scope: !4327)
!4345 = !DILocation(line: 0, scope: !2385, inlinedAt: !4346)
!4346 = distinct !DILocation(line: 188, column: 11, scope: !4327)
!4347 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !4346, atomGroup: 2, atomRank: 2)
!4348 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !4346, atomGroup: 2, atomRank: 1)
!4349 = !DILocation(line: 188, column: 62, scope: !4327, atomGroup: 4, atomRank: 2)
!4350 = !DILocation(line: 0, scope: !4327)
!4351 = !DILocation(line: 188, column: 87, scope: !4327)
!4352 = !DILocation(line: 188, column: 100, scope: !4327)
!4353 = !DILocation(line: 188, column: 92, scope: !4327)
!4354 = !DILocation(line: 188, column: 105, scope: !4327)
!4355 = !DILocation(line: 188, column: 111, scope: !4327)
!4356 = !DILocation(line: 0, scope: !2385, inlinedAt: !4357)
!4357 = distinct !DILocation(line: 188, column: 70, scope: !4327)
!4358 = !DILocation(line: 36, column: 56, scope: !2385, inlinedAt: !4357, atomGroup: 2, atomRank: 2)
!4359 = !DILocation(line: 36, column: 55, scope: !2385, inlinedAt: !4357, atomGroup: 2, atomRank: 1)
!4360 = !DILocation(line: 188, column: 121, scope: !4327, atomGroup: 5, atomRank: 2)
!4361 = !DILocation(line: 189, column: 14, scope: !4327)
!4362 = !DILocation(line: 189, column: 12, scope: !4327)
!4363 = !DILocation(line: 189, column: 21, scope: !4327)
!4364 = !DILocation(line: 189, column: 19, scope: !4327, atomGroup: 6, atomRank: 2)
!4365 = !DILocation(line: 189, column: 3, scope: !4327)
!4366 = !DILocation(line: 189, column: 7, scope: !4327, atomGroup: 6, atomRank: 1)
!4367 = !DILocation(line: 189, column: 39, scope: !4327)
!4368 = !DILocation(line: 189, column: 37, scope: !4327)
!4369 = !DILocation(line: 189, column: 46, scope: !4327)
!4370 = !DILocation(line: 189, column: 44, scope: !4327, atomGroup: 7, atomRank: 2)
!4371 = !DILocation(line: 189, column: 27, scope: !4327)
!4372 = !DILocation(line: 189, column: 32, scope: !4327, atomGroup: 7, atomRank: 1)
!4373 = !DILocation(line: 189, column: 64, scope: !4327)
!4374 = !DILocation(line: 189, column: 62, scope: !4327)
!4375 = !DILocation(line: 189, column: 71, scope: !4327)
!4376 = !DILocation(line: 189, column: 69, scope: !4327, atomGroup: 8, atomRank: 2)
!4377 = !DILocation(line: 189, column: 52, scope: !4327)
!4378 = !DILocation(line: 189, column: 57, scope: !4327, atomGroup: 8, atomRank: 1)
!4379 = !DILocation(line: 187, column: 15, scope: !4328, atomGroup: 9, atomRank: 2)
!4380 = !DILocation(line: 187, column: 2, scope: !4329, atomGroup: 3, atomRank: 1)
!4381 = distinct !{!4381, !4382, !4383}
!4382 = !DILocation(line: 187, column: 2, scope: !4329)
!4383 = !DILocation(line: 190, column: 2, scope: !4329)
!4384 = !DILocation(line: 191, column: 2, scope: !4307)
!4385 = !DILocation(line: 192, column: 1, scope: !4307)
!4386 = !DILocation(line: 192, column: 1, scope: !4307, atomGroup: 11, atomRank: 1)
!4387 = !DISubprogram(name: "sinf", scope: !1390, file: !1390, line: 654, type: !2091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4388 = !DISubprogram(name: "powf", scope: !1390, file: !1390, line: 884, type: !520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4389 = !DISubprogram(name: "realloc", scope: !1665, file: !1665, line: 532, type: !4390, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4390 = !DISubroutineType(types: !4391)
!4391 = !{!128, !128, !211}
!4392 = !DISubprogram(name: "malloc", scope: !1665, file: !1665, line: 531, type: !4393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4393 = !DISubroutineType(types: !4394)
!4394 = !{!128, !211}
