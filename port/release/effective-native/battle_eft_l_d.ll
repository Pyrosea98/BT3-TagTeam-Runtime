; ModuleID = '/src/src/battle/eft_l_d.c'
source_filename = "/src/src/battle/eft_l_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftSpdLineNode = type { i32, i32 }
%struct.EftVec = type { float, float, float, float }
%struct.Vec4 = type { float, float, float, float }

@EftSpdLine_SpawnBodyTrails.sNodes = internal unnamed_addr constant [11 x %struct.EftSpdLineNode] [%struct.EftSpdLineNode { i32 10, i32 8 }, %struct.EftSpdLineNode { i32 8, i32 -1 }, %struct.EftSpdLineNode { i32 14, i32 12 }, %struct.EftSpdLineNode { i32 12, i32 -1 }, %struct.EftSpdLineNode { i32 19, i32 20 }, %struct.EftSpdLineNode { i32 20, i32 21 }, %struct.EftSpdLineNode { i32 33, i32 34 }, %struct.EftSpdLineNode { i32 34, i32 35 }, %struct.EftSpdLineNode { i32 16, i32 17 }, %struct.EftSpdLineNode { i32 17, i32 48 }, %struct.EftSpdLineNode { i32 48, i32 -1 }], align 16, !dbg !0
@gEftSpdLine = external local_unnamed_addr global i32, align 4
@__const.EftSpdLine_SpawnPartStreaks.up = private unnamed_addr constant %struct.EftVec { float 0.000000e+00, float -1.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 16

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftSpdLine_SpawnBodyTrails(i32 noundef %0) local_unnamed_addr #0 !dbg !2 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !145
    #dbg_assign(i1 poison, !83, !DIExpression(), !145, ptr %2, !DIExpression(), !146)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !147
    #dbg_assign(i1 poison, !84, !DIExpression(), !147, ptr %3, !DIExpression(), !146)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !148
    #dbg_assign(i1 poison, !85, !DIExpression(), !148, ptr %4, !DIExpression(), !146)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !149
    #dbg_assign(i1 poison, !86, !DIExpression(), !149, ptr %5, !DIExpression(), !146)
  %6 = alloca %struct.EftVec, align 16, !DIAssignID !150
    #dbg_assign(i1 poison, !87, !DIExpression(), !150, ptr %6, !DIExpression(), !146)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !151
    #dbg_assign(i1 poison, !88, !DIExpression(), !151, ptr %7, !DIExpression(), !146)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !152
    #dbg_assign(i1 poison, !89, !DIExpression(), !152, ptr %8, !DIExpression(), !146)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !153
    #dbg_assign(i1 poison, !90, !DIExpression(), !153, ptr %9, !DIExpression(), !146)
  %10 = alloca %struct.Vec4, align 4
  %11 = alloca %struct.Vec4, align 4
  %12 = alloca %struct.Vec4, align 4
  %13 = alloca %struct.Vec4, align 4
    #dbg_value(i32 %0, !81, !DIExpression(), !146)
    #dbg_value(float 0.000000e+00, !82, !DIExpression(), !146)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !154
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !155
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !156
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !157
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !158
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftSpdLine_SpawnPartStreaks.up, i64 16, i1 false), !dbg !159, !DIAssignID !160
    #dbg_assign(i1 poison, !87, !DIExpression(), !160, ptr %6, !DIExpression(), !146)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !161
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !162
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #4, !dbg !163
  %14 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !164
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !166
  br i1 %15, label %99, label %16, !dbg !167

16:                                               ; preds = %1
  call void @BtlCharApi_GetDir(i32 noundef %0, ptr noundef nonnull %5) #5, !dbg !168
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %5, float noundef -1.000000e+00) #5, !dbg !169
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #5, !dbg !170
  call void @Vec3_Cross(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %6) #5, !dbg !171
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %8) #5, !dbg !172
  call void @Vec3_Cross(ptr noundef nonnull %7, ptr noundef nonnull %4, ptr noundef nonnull %8) #5, !dbg !173
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #5, !dbg !174
    #dbg_value(i32 0, !91, !DIExpression(), !146)
    #dbg_value(float 0.000000e+00, !82, !DIExpression(), !146)
  %17 = addrspacecast ptr %2 to ptr addrspace(271)
  %18 = addrspacecast ptr %4 to ptr addrspace(271)
  br label %19, !dbg !175

19:                                               ; preds = %16, %96
  %20 = phi i64 [ 0, %16 ], [ %97, %96 ]
  %21 = phi float [ 0.000000e+00, %16 ], [ %35, %96 ]
    #dbg_value(float %21, !82, !DIExpression(), !146)
    #dbg_value(i64 %20, !91, !DIExpression(), !146)
  %22 = getelementptr inbounds nuw %struct.EftSpdLineNode, ptr @EftSpdLine_SpawnBodyTrails.sNodes, i64 %20, !dbg !176
  %23 = load i32, ptr %22, align 8, !dbg !177
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %23, ptr noundef nonnull %3) #5, !dbg !178
  %24 = shl nuw nsw i64 1, %20, !dbg !179
  %25 = and i64 %24, 1013, !dbg !179
  %26 = icmp eq i64 %25, 0, !dbg !179
  br i1 %26, label %34, label %27, !dbg !181

27:                                               ; preds = %19
  %28 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !182
  %29 = load i32, ptr %28, align 4, !dbg !182
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %29, ptr noundef nonnull %9) #5, !dbg !183
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef nonnull %9, ptr noundef nonnull %3) #5, !dbg !185
  %30 = call float @Vec3_Length(ptr noundef nonnull %9) #5, !dbg !186
    #dbg_value(float %30, !97, !DIExpression(), !146)
  %31 = fcmp ogt float %30, 6.000000e+00, !dbg !187
  br i1 %31, label %32, label %34, !dbg !189

32:                                               ; preds = %27
  %33 = fdiv float %30, 6.000000e+00, !dbg !190
    #dbg_value(float %33, !82, !DIExpression(), !146)
  br label %34, !dbg !192

34:                                               ; preds = %27, %32, %19
  %35 = phi float [ %33, %32 ], [ %21, %27 ], [ %21, %19 ], !dbg !146
    #dbg_value(float %35, !82, !DIExpression(), !146)
  %36 = call i32 @Port_Rand() #5, !dbg !193
  %37 = sitofp i32 %36 to float, !dbg !194
  %38 = fdiv float %37, 0x41DFFFFFE0000000, !dbg !195
  %39 = fmul float %38, 0x401921FB40000000, !dbg !196
    #dbg_value(float %39, !95, !DIExpression(), !146)
  %40 = call i32 @Port_Rand() #5, !dbg !197
  %41 = sitofp i32 %40 to float, !dbg !198
  %42 = fdiv float %41, 0x41DFFFFFE0000000, !dbg !199
  %43 = fadd float %42, 0.000000e+00, !dbg !200
    #dbg_value(float %43, !96, !DIExpression(), !146)
  %44 = call float @Mathf_Cos(float noundef %39) #5, !dbg !201
  %45 = fmul float %44, %43, !dbg !202
  %46 = call float @BtlCharApi_GetHeight(i32 noundef %0) #5, !dbg !203
  %47 = fmul float %46, 0x3FA9999980000000, !dbg !204
  %48 = fmul float %47, %45, !dbg !205
    #dbg_value(float %48, !98, !DIExpression(), !206)
    #dbg_value(ptr %8, !102, !DIExpression(), !206)
    #dbg_value(ptr %5, !103, !DIExpression(), !206)
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %8, float noundef %48) #5, !dbg !207
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %5) #5, !dbg !208
  %49 = call float @Mathf_Sin(float noundef %39) #5, !dbg !209
  %50 = fmul float %43, %49, !dbg !210
  %51 = call float @BtlCharApi_GetHeight(i32 noundef %0) #5, !dbg !211
  %52 = fmul float %51, 0x3FA9999980000000, !dbg !212
  %53 = fmul float %50, %52, !dbg !213
    #dbg_value(float %53, !104, !DIExpression(), !214)
    #dbg_value(ptr %7, !106, !DIExpression(), !214)
    #dbg_value(ptr %5, !107, !DIExpression(), !214)
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %7, float noundef %53) #5, !dbg !215
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %5) #5, !dbg !216
  %54 = call i32 @Port_Rand() #5, !dbg !217
  %55 = sitofp i32 %54 to float, !dbg !218
  %56 = fdiv float %55, 0x41DFFFFFE0000000, !dbg !219
  %57 = fmul float %56, 5.000000e+00, !dbg !220
  %58 = fadd float %57, 1.500000e+00, !dbg !221
  %59 = call float @BtlCharApi_GetHeight(i32 noundef %0) #5, !dbg !222
  %60 = fmul float %59, 0x3FA9999980000000, !dbg !223
  %61 = fmul float %60, %58, !dbg !224
    #dbg_value(float %61, !108, !DIExpression(), !225)
    #dbg_value(ptr %4, !110, !DIExpression(), !225)
    #dbg_value(ptr %5, !111, !DIExpression(), !225)
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %4, float noundef %61) #5, !dbg !226
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %5) #5, !dbg !227
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #4, !dbg !228
  %p32fix.1 = addrspacecast ptr addrspace(271) %17 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %10, ptr noundef align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !228
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #4, !dbg !228
  %p32fix.2 = addrspacecast ptr addrspace(271) %18 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %11, ptr noundef align 4 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !228
  call void @EftSpdLine_AddTrail(i32 noundef %0, ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11) #5, !dbg !228
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #4, !dbg !228
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #4, !dbg !228
  %62 = fcmp ogt float %35, 0.000000e+00, !dbg !229
  br i1 %62, label %63, label %96, !dbg !230

63:                                               ; preds = %34
  %64 = fptosi float %35 to i32
    #dbg_value(i32 0, !94, !DIExpression(), !146)
  %65 = icmp sgt i32 %64, 0, !dbg !231
  br i1 %65, label %66, label %96, !dbg !232

66:                                               ; preds = %63, %66
  %67 = phi i32 [ %94, %66 ], [ 0, %63 ]
    #dbg_value(i32 %67, !94, !DIExpression(), !146)
  %68 = call i32 @Port_Rand() #5, !dbg !233
  %69 = sitofp i32 %68 to float, !dbg !234
  %70 = fdiv float %69, 0x41DFFFFFE0000000, !dbg !235
  %71 = fmul float %70, 0x401921FB40000000, !dbg !236
    #dbg_value(float %71, !95, !DIExpression(), !146)
  %72 = call i32 @Port_Rand() #5, !dbg !237
  %73 = sitofp i32 %72 to float, !dbg !238
  %74 = fdiv float %73, 0x41DFFFFFE0000000, !dbg !239
  %75 = fadd float %74, 0.000000e+00, !dbg !240
    #dbg_value(float %75, !96, !DIExpression(), !146)
  %76 = call float @Mathf_Cos(float noundef %71) #5, !dbg !241
  %77 = fmul float %76, %75, !dbg !242
  %78 = call float @BtlCharApi_GetHeight(i32 noundef %0) #5, !dbg !243
  %79 = fmul float %78, 0x3FA9999980000000, !dbg !244
  %80 = fmul float %79, %77, !dbg !245
    #dbg_value(float %80, !112, !DIExpression(), !246)
    #dbg_value(ptr %8, !118, !DIExpression(), !246)
    #dbg_value(ptr %5, !119, !DIExpression(), !246)
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %8, float noundef %80) #5, !dbg !247
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %5) #5, !dbg !248
  %81 = call float @Mathf_Sin(float noundef %71) #5, !dbg !249
  %82 = fmul float %75, %81, !dbg !250
  %83 = call float @BtlCharApi_GetHeight(i32 noundef %0) #5, !dbg !251
  %84 = fmul float %83, 0x3FA9999980000000, !dbg !252
  %85 = fmul float %82, %84, !dbg !253
    #dbg_value(float %85, !120, !DIExpression(), !254)
    #dbg_value(ptr %7, !122, !DIExpression(), !254)
    #dbg_value(ptr %5, !123, !DIExpression(), !254)
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %7, float noundef %85) #5, !dbg !255
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %5) #5, !dbg !256
  %86 = call i32 @Port_Rand() #5, !dbg !257
  %87 = sitofp i32 %86 to float, !dbg !258
  %88 = fdiv float %87, 0x41DFFFFFE0000000, !dbg !259
  %89 = fmul float %88, 5.000000e+00, !dbg !260
  %90 = fadd float %89, 1.500000e+00, !dbg !261
  %91 = call float @BtlCharApi_GetHeight(i32 noundef %0) #5, !dbg !262
  %92 = fmul float %91, 0x3FA9999980000000, !dbg !263
  %93 = fmul float %92, %90, !dbg !264
    #dbg_value(float %93, !124, !DIExpression(), !265)
    #dbg_value(ptr %4, !126, !DIExpression(), !265)
    #dbg_value(ptr %5, !127, !DIExpression(), !265)
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %4, float noundef %93) #5, !dbg !266
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %5) #5, !dbg !267
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #4, !dbg !268
  %p32fix.3 = addrspacecast ptr addrspace(271) %17 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %12, ptr noundef align 4 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !268
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #4, !dbg !268
  %p32fix.4 = addrspacecast ptr addrspace(271) %18 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %13, ptr noundef align 4 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !268
  call void @EftSpdLine_AddTrail(i32 noundef %0, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13) #5, !dbg !268
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #4, !dbg !268
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #4, !dbg !268
  %94 = add nuw nsw i32 %67, 1, !dbg !269
    #dbg_value(i32 %94, !94, !DIExpression(), !146)
  %95 = icmp eq i32 %94, %64, !dbg !270
  br i1 %95, label %96, label %66, !dbg !271, !llvm.loop !272

96:                                               ; preds = %66, %63, %34
  %97 = add nuw nsw i64 %20, 1, !dbg !275
    #dbg_value(float %35, !82, !DIExpression(), !146)
    #dbg_value(i64 %97, !91, !DIExpression(), !146)
  %98 = icmp eq i64 %97, 11, !dbg !276
  br i1 %98, label %99, label %19, !dbg !277, !llvm.loop !278

99:                                               ; preds = %96, %1
  %100 = phi i32 [ 0, %1 ], [ 1, %96 ], !dbg !146
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !281
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !281
  ret i32 %100, !dbg !282
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: noimplicitfloat
declare !dbg !283 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !286 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !289 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !292 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !295 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !298 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !299 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !302 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !305 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !308 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !311 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !312 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !313 dso_local void @EftSpdLine_AddTrail(i32 noundef, ptr dead_on_return noundef, ptr dead_on_return noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftSpdLine_SpawnPartStreaks(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !37 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !316
    #dbg_assign(i1 poison, !45, !DIExpression(), !316, ptr %4, !DIExpression(), !317)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !318
    #dbg_assign(i1 poison, !46, !DIExpression(), !318, ptr %5, !DIExpression(), !317)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !319
    #dbg_assign(i1 poison, !47, !DIExpression(), !319, ptr %6, !DIExpression(), !317)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !320
    #dbg_assign(i1 poison, !48, !DIExpression(), !320, ptr %7, !DIExpression(), !317)
  %8 = alloca %struct.EftVec, align 16, !DIAssignID !321
    #dbg_assign(i1 poison, !49, !DIExpression(), !321, ptr %8, !DIExpression(), !317)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !322
    #dbg_assign(i1 poison, !50, !DIExpression(), !322, ptr %9, !DIExpression(), !317)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !323
    #dbg_assign(i1 poison, !51, !DIExpression(), !323, ptr %10, !DIExpression(), !317)
    #dbg_assign(i1 poison, !76, !DIExpression(), !324, ptr poison, !DIExpression(), !325)
    #dbg_assign(i1 poison, !77, !DIExpression(), !326, ptr poison, !DIExpression(), !325)
    #dbg_assign(i1 poison, !78, !DIExpression(), !327, ptr poison, !DIExpression(), !325)
  %11 = alloca %struct.Vec4, align 4
  %12 = alloca %struct.Vec4, align 4
  %13 = alloca %struct.Vec4, align 4
    #dbg_value(i32 %0, !42, !DIExpression(), !317)
    #dbg_value(ptr %1, !43, !DIExpression(), !317)
    #dbg_value(i32 %2, !44, !DIExpression(), !317)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !328
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !329
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !330
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !331
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !332
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %8, ptr noundef nonnull align 16 dereferenceable(16) @__const.EftSpdLine_SpawnPartStreaks.up, i64 16, i1 false), !dbg !333, !DIAssignID !334
    #dbg_assign(i1 poison, !49, !DIExpression(), !334, ptr %8, !DIExpression(), !317)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #4, !dbg !335
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #4, !dbg !336
  %14 = load ptr addrspace(271), ptr @gEftSpdLine, align 4, !dbg !337
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !339
  br i1 %15, label %72, label %16, !dbg !340

16:                                               ; preds = %3
  %17 = tail call float @BtlCharApi_GetPartUnk5C(i32 noundef %0, i32 noundef %2) #5, !dbg !341
  %18 = fmul float %17, 0x3FD9999980000000, !dbg !342
    #dbg_value(float %18, !52, !DIExpression(), !317)
  %19 = fcmp olt float %18, 0x3FE9999980000000, !dbg !343
  br i1 %19, label %20, label %24, !dbg !345

20:                                               ; preds = %16
  %21 = tail call float @BtlCharApi_GetHeight(i32 noundef %0) #5, !dbg !346
  %22 = fmul float %21, 0x3FA9999980000000, !dbg !348
  %23 = fmul float %22, 0x3FE9999980000000, !dbg !349
    #dbg_value(float %23, !52, !DIExpression(), !317)
  br label %24, !dbg !350

24:                                               ; preds = %20, %16
  %25 = phi float [ %23, %20 ], [ %18, %16 ], !dbg !317
    #dbg_value(float %25, !52, !DIExpression(), !317)
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef %1, float noundef -1.000000e+00) #5, !dbg !351
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #5, !dbg !352
  call void @Vec3_Cross(ptr noundef nonnull %10, ptr noundef nonnull %6, ptr noundef nonnull %8) #5, !dbg !353
  call void @Vec3_Normalize(ptr noundef nonnull %10, ptr noundef nonnull %10) #5, !dbg !354
  call void @Vec3_Cross(ptr noundef nonnull %9, ptr noundef nonnull %6, ptr noundef nonnull %10) #5, !dbg !355
  call void @Vec3_Normalize(ptr noundef nonnull %9, ptr noundef nonnull %9) #5, !dbg !356
    #dbg_value(i32 0, !57, !DIExpression(), !317)
  %26 = addrspacecast ptr %6 to ptr addrspace(271)
  %27 = addrspacecast ptr %5 to ptr addrspace(271)
  %28 = addrspacecast ptr %4 to ptr addrspace(271)
  br label %29, !dbg !357

29:                                               ; preds = %24, %29
  %30 = phi i32 [ 0, %24 ], [ %70, %29 ]
    #dbg_value(i32 %30, !57, !DIExpression(), !317)
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %2, ptr noundef nonnull %4) #5, !dbg !358
  %31 = call i32 @Port_Rand() #5, !dbg !359
  %32 = sitofp i32 %31 to float, !dbg !360
  %33 = fdiv float %32, 0x41DFFFFFE0000000, !dbg !361
  %34 = fmul float %33, 0x401921FB40000000, !dbg !362
    #dbg_value(float %34, !53, !DIExpression(), !317)
  %35 = call i32 @Port_Rand() #5, !dbg !363
  %36 = sitofp i32 %35 to float, !dbg !364
  %37 = fdiv float %36, 0x41DFFFFFE0000000, !dbg !365
  %38 = fmul float %37, 0x3FFCCCCCC0000000, !dbg !366
  %39 = fadd float %38, 0x3FB9999980000000, !dbg !367
    #dbg_value(float %39, !54, !DIExpression(), !317)
  %40 = call i32 @Port_Rand() #5, !dbg !368
  %41 = sitofp i32 %40 to float, !dbg !369
  %42 = fdiv float %41, 0x41DFFFFFE0000000, !dbg !370
  %43 = fmul float %42, 2.000000e+00, !dbg !371
  %44 = fadd float %43, 1.500000e+00, !dbg !372
    #dbg_value(float %44, !55, !DIExpression(), !317)
  %45 = fmul float %25, %39, !dbg !373
    #dbg_value(float %45, !54, !DIExpression(), !317)
  %46 = fmul float %25, %44, !dbg !374
    #dbg_value(float %46, !55, !DIExpression(), !317)
  %47 = call float @Mathf_Cos(float noundef %34) #5, !dbg !375
  %48 = fmul float %47, %45, !dbg !376
    #dbg_value(float %48, !58, !DIExpression(), !377)
    #dbg_value(ptr %10, !62, !DIExpression(), !377)
    #dbg_value(ptr %7, !63, !DIExpression(), !377)
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %10, float noundef %48) #5, !dbg !378
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %7) #5, !dbg !379
  %49 = call float @Mathf_Sin(float noundef %34) #5, !dbg !380
  %50 = fmul float %49, %45, !dbg !381
    #dbg_value(float %50, !64, !DIExpression(), !382)
    #dbg_value(ptr %9, !66, !DIExpression(), !382)
    #dbg_value(ptr %7, !67, !DIExpression(), !382)
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %9, float noundef %50) #5, !dbg !383
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %7) #5, !dbg !384
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %46) #5, !dbg !385
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %7) #5, !dbg !386
  %51 = call i32 @Port_Rand() #5, !dbg !387
  %52 = sitofp i32 %51 to float, !dbg !388
  %53 = fdiv float %52, 0x41DFFFFFE0000000, !dbg !389
  %54 = fmul float %53, 3.000000e+00, !dbg !390
  %55 = fadd float %54, 3.000000e+00, !dbg !391
  %56 = fmul float %25, %55, !dbg !392
    #dbg_value(float %56, !68, !DIExpression(), !393)
    #dbg_value(ptr %6, !70, !DIExpression(), !393)
    #dbg_value(ptr %7, !71, !DIExpression(), !393)
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %56) #5, !dbg !394
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %7) #5, !dbg !395
  %57 = call i32 @Port_Rand() #5, !dbg !396
  %58 = sitofp i32 %57 to float, !dbg !397
  %59 = fdiv float %58, 0x41DFFFFFE0000000, !dbg !398
  %60 = fmul float %59, 2.000000e+00, !dbg !399
  %61 = fadd float %60, 1.000000e+00, !dbg !400
  %62 = call float @BtlCharApi_GetHeight(i32 noundef %0) #5, !dbg !401
  %63 = fmul float %62, 0x3FA9999980000000, !dbg !402
  %64 = fmul float %63, %61, !dbg !403
    #dbg_value(float %64, !56, !DIExpression(), !317)
    #dbg_value(float 0x3FC9999980000000, !72, !DIExpression(), !325)
  %65 = call i32 @Port_Rand() #5, !dbg !404
  %66 = sitofp i32 %65 to float, !dbg !405
  %67 = fdiv float %66, 0x41DFFFFFE0000000, !dbg !406
  %68 = fmul float %67, 0x3FB70A3D60000000, !dbg !407
  %69 = fadd float %68, 0x3FAEB851E0000000, !dbg !408
    #dbg_value(float %69, !74, !DIExpression(), !325)
    #dbg_value(float %64, !75, !DIExpression(), !325)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #4, !dbg !409
  %p32fix.5 = addrspacecast ptr addrspace(271) %26 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %13, ptr noundef align 4 dereferenceable(16) %p32fix.5, i64 16, i1 false), !dbg !410, !DIAssignID !411
    #dbg_assign(i1 poison, !76, !DIExpression(), !411, ptr poison, !DIExpression(), !325)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #4, !dbg !409
  %p32fix.6 = addrspacecast ptr addrspace(271) %27 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %12, ptr noundef align 4 dereferenceable(16) %p32fix.6, i64 16, i1 false), !dbg !412, !DIAssignID !413
    #dbg_assign(i1 poison, !77, !DIExpression(), !413, ptr poison, !DIExpression(), !325)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #4, !dbg !409
  %p32fix.7 = addrspacecast ptr addrspace(271) %28 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %11, ptr noundef align 4 dereferenceable(16) %p32fix.7, i64 16, i1 false), !dbg !414, !DIAssignID !415
    #dbg_assign(i1 poison, !78, !DIExpression(), !415, ptr poison, !DIExpression(), !325)
    #dbg_value(i32 %0, !79, !DIExpression(), !325)
  call void @EftSpdLine_AddStreak(i32 noundef %0, ptr dead_on_return noundef nonnull %11, ptr dead_on_return noundef nonnull %12, ptr dead_on_return noundef nonnull %13, float noundef %64, float noundef %69, float noundef 0x3FC9999980000000) #5, !dbg !409
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #4, !dbg !409
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #4, !dbg !409
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #4, !dbg !409
  %70 = add nuw nsw i32 %30, 1, !dbg !416
    #dbg_value(i32 %70, !57, !DIExpression(), !317)
  %71 = icmp eq i32 %70, 15, !dbg !417
  br i1 %71, label %72, label %29, !dbg !418, !llvm.loop !419

72:                                               ; preds = %29, %3
  %73 = phi i32 [ 0, %3 ], [ 1, %29 ], !dbg !317
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #4, !dbg !422
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #4, !dbg !422
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !422
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !422
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !422
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !422
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !422
  ret i32 %73, !dbg !423
}

; Function Attrs: noimplicitfloat
declare !dbg !424 dso_local float @BtlCharApi_GetPartUnk5C(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !427 dso_local void @EftSpdLine_AddStreak(i32 noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, ptr dead_on_return noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!137, !138, !139, !140, !141, !142, !143}
!llvm.ident = !{!144}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sNodes", scope: !2, file: !3, line: 62, type: !128, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "EftSpdLine_SpawnBodyTrails", scope: !3, file: !3, line: 56, type: !4, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !80, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/eft_l_d.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !6}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = distinct !DICompileUnit(language: DW_LANG_C89, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !23, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/src/src/battle/eft_l_d.c", directory: "/src")
!11 = !{!12, !22, !6}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !14, line: 13, baseType: !15)
!14 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !14, line: 8, size: 128, elements: !16)
!16 = !{!17, !19, !20, !21}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !15, file: !14, line: 9, baseType: !18, size: 32)
!18 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !15, file: !14, line: 10, baseType: !18, size: 32, offset: 32)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !15, file: !14, line: 11, baseType: !18, size: 32, offset: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !15, file: !14, line: 12, baseType: !18, size: 32, offset: 96)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !18)
!23 = !{!0, !24, !35}
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "sUp", scope: !2, file: !3, line: 66, type: !26, isLocal: true, isDefinition: true)
!26 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !27)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftVec", file: !28, line: 28, baseType: !29)
!28 = !DIFile(filename: "include/battle/eft_l.h", directory: "/src")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftVec", file: !28, line: 26, size: 128, align: 128, elements: !30)
!30 = !{!31, !32, !33, !34}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !29, file: !28, line: 27, baseType: !22, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !29, file: !28, line: 27, baseType: !22, size: 32, offset: 32)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !29, file: !28, line: 27, baseType: !22, size: 32, offset: 64)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !29, file: !28, line: 27, baseType: !22, size: 32, offset: 96)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "sUp", scope: !37, file: !3, line: 129, type: !26, isLocal: true, isDefinition: true)
!37 = distinct !DISubprogram(name: "EftSpdLine_SpawnPartStreaks", scope: !3, file: !3, line: 124, type: !38, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !41, keyInstructions: true)
!38 = !DISubroutineType(types: !39)
!39 = !{!6, !6, !40, !6}
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!41 = !{!42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !62, !63, !64, !66, !67, !68, !70, !71, !72, !74, !75, !76, !77, !78, !79}
!42 = !DILocalVariable(name: "objId", arg: 1, scope: !37, file: !3, line: 124, type: !6)
!43 = !DILocalVariable(name: "dir", arg: 2, scope: !37, file: !3, line: 124, type: !40)
!44 = !DILocalVariable(name: "part", arg: 3, scope: !37, file: !3, line: 124, type: !6)
!45 = !DILocalVariable(name: "pos", scope: !37, file: !3, line: 125, type: !13)
!46 = !DILocalVariable(name: "end", scope: !37, file: !3, line: 126, type: !13)
!47 = !DILocalVariable(name: "back", scope: !37, file: !3, line: 127, type: !13)
!48 = !DILocalVariable(name: "tmp", scope: !37, file: !3, line: 128, type: !13)
!49 = !DILocalVariable(name: "up", scope: !37, file: !3, line: 130, type: !27)
!50 = !DILocalVariable(name: "up2", scope: !37, file: !3, line: 131, type: !13)
!51 = !DILocalVariable(name: "side", scope: !37, file: !3, line: 132, type: !13)
!52 = !DILocalVariable(name: "size", scope: !37, file: !3, line: 133, type: !22)
!53 = !DILocalVariable(name: "angle", scope: !37, file: !3, line: 134, type: !22)
!54 = !DILocalVariable(name: "radius", scope: !37, file: !3, line: 135, type: !22)
!55 = !DILocalVariable(name: "lead", scope: !37, file: !3, line: 136, type: !22)
!56 = !DILocalVariable(name: "width", scope: !37, file: !3, line: 137, type: !22)
!57 = !DILocalVariable(name: "i", scope: !37, file: !3, line: 138, type: !6)
!58 = !DILocalVariable(name: "__r2l19", scope: !59, file: !3, line: 160, type: !22)
!59 = distinct !DILexicalBlock(scope: !60, file: !3, line: 160, column: 10)
!60 = distinct !DILexicalBlock(scope: !61, file: !3, line: 153, column: 30)
!61 = distinct !DILexicalBlock(scope: !37, file: !3, line: 153, column: 5)
!62 = !DILocalVariable(name: "__r2l20", scope: !59, file: !3, line: 160, type: !40)
!63 = !DILocalVariable(name: "__r2l21", scope: !59, file: !3, line: 160, type: !40)
!64 = !DILocalVariable(name: "__r2l22", scope: !65, file: !3, line: 162, type: !22)
!65 = distinct !DILexicalBlock(scope: !60, file: !3, line: 162, column: 10)
!66 = !DILocalVariable(name: "__r2l23", scope: !65, file: !3, line: 162, type: !40)
!67 = !DILocalVariable(name: "__r2l24", scope: !65, file: !3, line: 162, type: !40)
!68 = !DILocalVariable(name: "__r2l25", scope: !69, file: !3, line: 166, type: !18)
!69 = distinct !DILexicalBlock(scope: !60, file: !3, line: 166, column: 10)
!70 = !DILocalVariable(name: "__r2l26", scope: !69, file: !3, line: 166, type: !40)
!71 = !DILocalVariable(name: "__r2l27", scope: !69, file: !3, line: 166, type: !40)
!72 = !DILocalVariable(name: "__r2l28", scope: !73, file: !3, line: 169, type: !18)
!73 = distinct !DILexicalBlock(scope: !60, file: !3, line: 169, column: 10)
!74 = !DILocalVariable(name: "__r2l29", scope: !73, file: !3, line: 169, type: !18)
!75 = !DILocalVariable(name: "__r2l30", scope: !73, file: !3, line: 169, type: !22)
!76 = !DILocalVariable(name: "__r2l31", scope: !73, file: !3, line: 169, type: !13)
!77 = !DILocalVariable(name: "__r2l32", scope: !73, file: !3, line: 169, type: !13)
!78 = !DILocalVariable(name: "__r2l33", scope: !73, file: !3, line: 169, type: !13)
!79 = !DILocalVariable(name: "__r2l34", scope: !73, file: !3, line: 169, type: !6)
!80 = !{!81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !94, !95, !96, !97, !98, !102, !103, !104, !106, !107, !108, !110, !111, !112, !118, !119, !120, !122, !123, !124, !126, !127}
!81 = !DILocalVariable(name: "objId", arg: 1, scope: !2, file: !3, line: 56, type: !6)
!82 = !DILocalVariable(name: "extra", scope: !2, file: !3, line: 57, type: !22)
!83 = !DILocalVariable(name: "pos", scope: !2, file: !3, line: 58, type: !13)
!84 = !DILocalVariable(name: "p0", scope: !2, file: !3, line: 59, type: !13)
!85 = !DILocalVariable(name: "back", scope: !2, file: !3, line: 60, type: !13)
!86 = !DILocalVariable(name: "dir", scope: !2, file: !3, line: 61, type: !13)
!87 = !DILocalVariable(name: "up", scope: !2, file: !3, line: 67, type: !27)
!88 = !DILocalVariable(name: "up2", scope: !2, file: !3, line: 68, type: !13)
!89 = !DILocalVariable(name: "side", scope: !2, file: !3, line: 69, type: !13)
!90 = !DILocalVariable(name: "p1", scope: !2, file: !3, line: 70, type: !13)
!91 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 71, type: !92)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !93)
!93 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!94 = !DILocalVariable(name: "j", scope: !2, file: !3, line: 72, type: !6)
!95 = !DILocalVariable(name: "angle", scope: !2, file: !3, line: 73, type: !22)
!96 = !DILocalVariable(name: "radius", scope: !2, file: !3, line: 74, type: !22)
!97 = !DILocalVariable(name: "len", scope: !2, file: !3, line: 75, type: !22)
!98 = !DILocalVariable(name: "__r2l1", scope: !99, file: !3, line: 99, type: !18)
!99 = distinct !DILexicalBlock(scope: !100, file: !3, line: 99, column: 10)
!100 = distinct !DILexicalBlock(scope: !101, file: !3, line: 87, column: 30)
!101 = distinct !DILexicalBlock(scope: !2, file: !3, line: 87, column: 5)
!102 = !DILocalVariable(name: "__r2l2", scope: !99, file: !3, line: 99, type: !40)
!103 = !DILocalVariable(name: "__r2l3", scope: !99, file: !3, line: 99, type: !40)
!104 = !DILocalVariable(name: "__r2l4", scope: !105, file: !3, line: 101, type: !18)
!105 = distinct !DILexicalBlock(scope: !100, file: !3, line: 101, column: 10)
!106 = !DILocalVariable(name: "__r2l5", scope: !105, file: !3, line: 101, type: !40)
!107 = !DILocalVariable(name: "__r2l6", scope: !105, file: !3, line: 101, type: !40)
!108 = !DILocalVariable(name: "__r2l7", scope: !109, file: !3, line: 103, type: !18)
!109 = distinct !DILexicalBlock(scope: !100, file: !3, line: 103, column: 10)
!110 = !DILocalVariable(name: "__r2l8", scope: !109, file: !3, line: 103, type: !40)
!111 = !DILocalVariable(name: "__r2l9", scope: !109, file: !3, line: 103, type: !40)
!112 = !DILocalVariable(name: "__r2l10", scope: !113, file: !3, line: 110, type: !18)
!113 = distinct !DILexicalBlock(scope: !114, file: !3, line: 110, column: 18)
!114 = distinct !DILexicalBlock(scope: !115, file: !3, line: 107, column: 46)
!115 = distinct !DILexicalBlock(scope: !116, file: !3, line: 107, column: 13)
!116 = distinct !DILexicalBlock(scope: !117, file: !3, line: 106, column: 29)
!117 = distinct !DILexicalBlock(scope: !100, file: !3, line: 106, column: 13)
!118 = !DILocalVariable(name: "__r2l11", scope: !113, file: !3, line: 110, type: !40)
!119 = !DILocalVariable(name: "__r2l12", scope: !113, file: !3, line: 110, type: !40)
!120 = !DILocalVariable(name: "__r2l13", scope: !121, file: !3, line: 112, type: !18)
!121 = distinct !DILexicalBlock(scope: !114, file: !3, line: 112, column: 18)
!122 = !DILocalVariable(name: "__r2l14", scope: !121, file: !3, line: 112, type: !40)
!123 = !DILocalVariable(name: "__r2l15", scope: !121, file: !3, line: 112, type: !40)
!124 = !DILocalVariable(name: "__r2l16", scope: !125, file: !3, line: 114, type: !18)
!125 = distinct !DILexicalBlock(scope: !114, file: !3, line: 114, column: 18)
!126 = !DILocalVariable(name: "__r2l17", scope: !125, file: !3, line: 114, type: !40)
!127 = !DILocalVariable(name: "__r2l18", scope: !125, file: !3, line: 114, type: !40)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 704, elements: !135)
!129 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !130)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftSpdLineNode", file: !3, line: 49, baseType: !131)
!131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftSpdLineNode", file: !3, line: 46, size: 64, elements: !132)
!132 = !{!133, !134}
!133 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !131, file: !3, line: 47, baseType: !6, size: 32)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "node2", scope: !131, file: !3, line: 48, baseType: !6, size: 32, offset: 32)
!135 = !{!136}
!136 = !DISubrange(count: 11)
!137 = !{i32 7, !"Dwarf Version", i32 4}
!138 = !{i32 2, !"Debug Info Version", i32 3}
!139 = !{i32 1, !"wchar_size", i32 2}
!140 = !{i32 8, !"PIC Level", i32 2}
!141 = !{i32 7, !"uwtable", i32 2}
!142 = !{i32 1, !"MaxTLSAlign", i32 65536}
!143 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!144 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!145 = distinct !DIAssignID()
!146 = !DILocation(line: 0, scope: !2)
!147 = distinct !DIAssignID()
!148 = distinct !DIAssignID()
!149 = distinct !DIAssignID()
!150 = distinct !DIAssignID()
!151 = distinct !DIAssignID()
!152 = distinct !DIAssignID()
!153 = distinct !DIAssignID()
!154 = !DILocation(line: 58, column: 5, scope: !2)
!155 = !DILocation(line: 59, column: 5, scope: !2)
!156 = !DILocation(line: 60, column: 5, scope: !2)
!157 = !DILocation(line: 61, column: 5, scope: !2)
!158 = !DILocation(line: 67, column: 5, scope: !2)
!159 = !DILocation(line: 67, column: 12, scope: !2, atomGroup: 2, atomRank: 1)
!160 = distinct !DIAssignID()
!161 = !DILocation(line: 68, column: 5, scope: !2)
!162 = !DILocation(line: 69, column: 5, scope: !2)
!163 = !DILocation(line: 70, column: 5, scope: !2)
!164 = !DILocation(line: 77, column: 9, scope: !165)
!165 = distinct !DILexicalBlock(scope: !2, file: !3, line: 77, column: 9)
!166 = !DILocation(line: 77, column: 21, scope: !165, atomGroup: 3, atomRank: 2)
!167 = !DILocation(line: 77, column: 21, scope: !165, atomGroup: 3, atomRank: 1)
!168 = !DILocation(line: 80, column: 5, scope: !2)
!169 = !DILocation(line: 81, column: 5, scope: !2)
!170 = !DILocation(line: 82, column: 5, scope: !2)
!171 = !DILocation(line: 83, column: 5, scope: !2)
!172 = !DILocation(line: 84, column: 5, scope: !2)
!173 = !DILocation(line: 85, column: 5, scope: !2)
!174 = !DILocation(line: 86, column: 5, scope: !2)
!175 = !DILocation(line: 87, column: 5, scope: !2, atomGroup: 47, atomRank: 1)
!176 = !DILocation(line: 88, column: 38, scope: !100)
!177 = !DILocation(line: 88, column: 48, scope: !100)
!178 = !DILocation(line: 88, column: 9, scope: !100)
!179 = !DILocation(line: 89, column: 29, scope: !180, atomGroup: 8, atomRank: 2)
!180 = distinct !DILexicalBlock(scope: !100, file: !3, line: 89, column: 13)
!181 = !DILocation(line: 89, column: 29, scope: !180, atomGroup: 8, atomRank: 1)
!182 = !DILocation(line: 89, column: 23, scope: !180)
!183 = !DILocation(line: 90, column: 13, scope: !184)
!184 = distinct !DILexicalBlock(scope: !180, file: !3, line: 89, column: 35)
!185 = !DILocation(line: 91, column: 13, scope: !184)
!186 = !DILocation(line: 92, column: 19, scope: !184, atomGroup: 9, atomRank: 2)
!187 = !DILocation(line: 93, column: 21, scope: !188, atomGroup: 10, atomRank: 2)
!188 = distinct !DILexicalBlock(scope: !184, file: !3, line: 93, column: 17)
!189 = !DILocation(line: 93, column: 21, scope: !188, atomGroup: 10, atomRank: 1)
!190 = !DILocation(line: 94, column: 29, scope: !191, atomGroup: 11, atomRank: 2)
!191 = distinct !DILexicalBlock(scope: !188, file: !3, line: 93, column: 38)
!192 = !DILocation(line: 95, column: 13, scope: !191)
!193 = !DILocation(line: 97, column: 23, scope: !100)
!194 = !DILocation(line: 97, column: 18, scope: !100)
!195 = !DILocation(line: 97, column: 35, scope: !100)
!196 = !DILocation(line: 97, column: 50, scope: !100, atomGroup: 12, atomRank: 2)
!197 = !DILocation(line: 98, column: 24, scope: !100)
!198 = !DILocation(line: 98, column: 19, scope: !100)
!199 = !DILocation(line: 98, column: 36, scope: !100)
!200 = !DILocation(line: 98, column: 51, scope: !100, atomGroup: 13, atomRank: 2)
!201 = !DILocation(line: 99, column: 34, scope: !99)
!202 = !DILocation(line: 99, column: 51, scope: !99)
!203 = !DILocation(line: 99, column: 63, scope: !99)
!204 = !DILocation(line: 99, column: 91, scope: !99)
!205 = !DILocation(line: 99, column: 60, scope: !99, atomGroup: 14, atomRank: 2)
!206 = !DILocation(line: 0, scope: !99)
!207 = !DILocation(line: 99, column: 169, scope: !99)
!208 = !DILocation(line: 100, column: 9, scope: !100)
!209 = !DILocation(line: 101, column: 34, scope: !105)
!210 = !DILocation(line: 101, column: 51, scope: !105)
!211 = !DILocation(line: 101, column: 63, scope: !105)
!212 = !DILocation(line: 101, column: 91, scope: !105)
!213 = !DILocation(line: 101, column: 60, scope: !105, atomGroup: 17, atomRank: 2)
!214 = !DILocation(line: 0, scope: !105)
!215 = !DILocation(line: 101, column: 168, scope: !105)
!216 = !DILocation(line: 102, column: 9, scope: !100)
!217 = !DILocation(line: 103, column: 41, scope: !109)
!218 = !DILocation(line: 103, column: 36, scope: !109)
!219 = !DILocation(line: 103, column: 53, scope: !109)
!220 = !DILocation(line: 103, column: 68, scope: !109)
!221 = !DILocation(line: 103, column: 84, scope: !109)
!222 = !DILocation(line: 103, column: 104, scope: !109)
!223 = !DILocation(line: 103, column: 132, scope: !109)
!224 = !DILocation(line: 103, column: 101, scope: !109, atomGroup: 20, atomRank: 2)
!225 = !DILocation(line: 0, scope: !109)
!226 = !DILocation(line: 103, column: 210, scope: !109)
!227 = !DILocation(line: 104, column: 9, scope: !100)
!228 = !DILocation(line: 105, column: 9, scope: !100)
!229 = !DILocation(line: 106, column: 19, scope: !117, atomGroup: 23, atomRank: 2)
!230 = !DILocation(line: 106, column: 19, scope: !117, atomGroup: 23, atomRank: 1)
!231 = !DILocation(line: 107, column: 27, scope: !115, atomGroup: 44, atomRank: 1)
!232 = !DILocation(line: 107, column: 13, scope: !116, atomGroup: 45, atomRank: 1)
!233 = !DILocation(line: 108, column: 31, scope: !114)
!234 = !DILocation(line: 108, column: 26, scope: !114)
!235 = !DILocation(line: 108, column: 43, scope: !114)
!236 = !DILocation(line: 108, column: 58, scope: !114, atomGroup: 27, atomRank: 2)
!237 = !DILocation(line: 109, column: 32, scope: !114)
!238 = !DILocation(line: 109, column: 27, scope: !114)
!239 = !DILocation(line: 109, column: 44, scope: !114)
!240 = !DILocation(line: 109, column: 59, scope: !114, atomGroup: 28, atomRank: 2)
!241 = !DILocation(line: 110, column: 43, scope: !113)
!242 = !DILocation(line: 110, column: 60, scope: !113)
!243 = !DILocation(line: 110, column: 72, scope: !113)
!244 = !DILocation(line: 110, column: 100, scope: !113)
!245 = !DILocation(line: 110, column: 69, scope: !113, atomGroup: 29, atomRank: 2)
!246 = !DILocation(line: 0, scope: !113)
!247 = !DILocation(line: 110, column: 180, scope: !113)
!248 = !DILocation(line: 111, column: 17, scope: !114)
!249 = !DILocation(line: 112, column: 43, scope: !121)
!250 = !DILocation(line: 112, column: 60, scope: !121)
!251 = !DILocation(line: 112, column: 72, scope: !121)
!252 = !DILocation(line: 112, column: 100, scope: !121)
!253 = !DILocation(line: 112, column: 69, scope: !121, atomGroup: 32, atomRank: 2)
!254 = !DILocation(line: 0, scope: !121)
!255 = !DILocation(line: 112, column: 179, scope: !121)
!256 = !DILocation(line: 113, column: 17, scope: !114)
!257 = !DILocation(line: 114, column: 50, scope: !125)
!258 = !DILocation(line: 114, column: 45, scope: !125)
!259 = !DILocation(line: 114, column: 62, scope: !125)
!260 = !DILocation(line: 114, column: 77, scope: !125)
!261 = !DILocation(line: 114, column: 93, scope: !125)
!262 = !DILocation(line: 114, column: 113, scope: !125)
!263 = !DILocation(line: 114, column: 141, scope: !125)
!264 = !DILocation(line: 114, column: 110, scope: !125, atomGroup: 35, atomRank: 2)
!265 = !DILocation(line: 0, scope: !125)
!266 = !DILocation(line: 114, column: 221, scope: !125)
!267 = !DILocation(line: 115, column: 17, scope: !114)
!268 = !DILocation(line: 116, column: 17, scope: !114)
!269 = !DILocation(line: 107, column: 42, scope: !115, atomGroup: 38, atomRank: 2)
!270 = !DILocation(line: 107, column: 27, scope: !115, atomGroup: 25, atomRank: 1)
!271 = !DILocation(line: 107, column: 13, scope: !116, atomGroup: 26, atomRank: 1)
!272 = distinct !{!272, !273, !274}
!273 = !DILocation(line: 107, column: 13, scope: !116)
!274 = !DILocation(line: 117, column: 13, scope: !116)
!275 = !DILocation(line: 87, column: 26, scope: !101, atomGroup: 40, atomRank: 2)
!276 = !DILocation(line: 87, column: 19, scope: !101, atomGroup: 6, atomRank: 1)
!277 = !DILocation(line: 87, column: 5, scope: !2, atomGroup: 7, atomRank: 1)
!278 = distinct !{!278, !279, !280}
!279 = !DILocation(line: 87, column: 5, scope: !2)
!280 = !DILocation(line: 119, column: 5, scope: !2)
!281 = !DILocation(line: 121, column: 1, scope: !2)
!282 = !DILocation(line: 121, column: 1, scope: !2, atomGroup: 43, atomRank: 1)
!283 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !3, file: !3, line: 25, type: !284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!284 = !DISubroutineType(types: !285)
!285 = !{null, !6, !40}
!286 = !DISubprogram(name: "Vec4_Scale", scope: !3, file: !3, line: 17, type: !287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!287 = !DISubroutineType(types: !288)
!288 = !{null, !40, !40, !22}
!289 = !DISubprogram(name: "Vec3_Normalize", scope: !3, file: !3, line: 18, type: !290, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!290 = !DISubroutineType(types: !291)
!291 = !{null, !40, !40}
!292 = !DISubprogram(name: "Vec3_Cross", scope: !3, file: !3, line: 19, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!293 = !DISubroutineType(types: !294)
!294 = !{null, !40, !40, !40}
!295 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !3, file: !3, line: 26, type: !296, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!296 = !DISubroutineType(types: !297)
!297 = !{null, !6, !6, !40}
!298 = !DISubprogram(name: "Vec4_Sub", scope: !3, file: !3, line: 16, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!299 = !DISubprogram(name: "Vec3_Length", scope: !3, file: !3, line: 20, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!300 = !DISubroutineType(types: !301)
!301 = !{!22, !40}
!302 = !DISubprogram(name: "Port_Rand", scope: !3, file: !3, line: 13, type: !303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!303 = !DISubroutineType(types: !304)
!304 = !{!6}
!305 = !DISubprogram(name: "Mathf_Cos", scope: !3, file: !3, line: 21, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!306 = !DISubroutineType(types: !307)
!307 = !{!22, !22}
!308 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !3, file: !3, line: 24, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!309 = !DISubroutineType(types: !310)
!310 = !{!22, !6}
!311 = !DISubprogram(name: "Vec4_Add", scope: !3, file: !3, line: 15, type: !293, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!312 = !DISubprogram(name: "Mathf_Sin", scope: !3, file: !3, line: 22, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!313 = !DISubprogram(name: "EftSpdLine_AddTrail", scope: !3, file: !3, line: 30, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!314 = !DISubroutineType(types: !315)
!315 = !{null, !6, !13, !13}
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 0, scope: !37)
!318 = distinct !DIAssignID()
!319 = distinct !DIAssignID()
!320 = distinct !DIAssignID()
!321 = distinct !DIAssignID()
!322 = distinct !DIAssignID()
!323 = distinct !DIAssignID()
!324 = distinct !DIAssignID()
!325 = !DILocation(line: 0, scope: !73)
!326 = distinct !DIAssignID()
!327 = distinct !DIAssignID()
!328 = !DILocation(line: 125, column: 5, scope: !37)
!329 = !DILocation(line: 126, column: 5, scope: !37)
!330 = !DILocation(line: 127, column: 5, scope: !37)
!331 = !DILocation(line: 128, column: 5, scope: !37)
!332 = !DILocation(line: 130, column: 5, scope: !37)
!333 = !DILocation(line: 130, column: 12, scope: !37, atomGroup: 1, atomRank: 1)
!334 = distinct !DIAssignID()
!335 = !DILocation(line: 131, column: 5, scope: !37)
!336 = !DILocation(line: 132, column: 5, scope: !37)
!337 = !DILocation(line: 140, column: 9, scope: !338)
!338 = distinct !DILexicalBlock(scope: !37, file: !3, line: 140, column: 9)
!339 = !DILocation(line: 140, column: 21, scope: !338, atomGroup: 2, atomRank: 2)
!340 = !DILocation(line: 140, column: 21, scope: !338, atomGroup: 2, atomRank: 1)
!341 = !DILocation(line: 143, column: 12, scope: !37)
!342 = !DILocation(line: 143, column: 49, scope: !37, atomGroup: 4, atomRank: 2)
!343 = !DILocation(line: 144, column: 14, scope: !344, atomGroup: 5, atomRank: 2)
!344 = distinct !DILexicalBlock(scope: !37, file: !3, line: 144, column: 9)
!345 = !DILocation(line: 144, column: 14, scope: !344, atomGroup: 5, atomRank: 1)
!346 = !DILocation(line: 145, column: 16, scope: !347)
!347 = distinct !DILexicalBlock(scope: !344, file: !3, line: 144, column: 31)
!348 = !DILocation(line: 145, column: 44, scope: !347)
!349 = !DILocation(line: 145, column: 60, scope: !347, atomGroup: 6, atomRank: 2)
!350 = !DILocation(line: 146, column: 5, scope: !347)
!351 = !DILocation(line: 147, column: 5, scope: !37)
!352 = !DILocation(line: 148, column: 5, scope: !37)
!353 = !DILocation(line: 149, column: 5, scope: !37)
!354 = !DILocation(line: 150, column: 5, scope: !37)
!355 = !DILocation(line: 151, column: 5, scope: !37)
!356 = !DILocation(line: 152, column: 5, scope: !37)
!357 = !DILocation(line: 153, column: 5, scope: !37, atomGroup: 49, atomRank: 1)
!358 = !DILocation(line: 154, column: 9, scope: !60)
!359 = !DILocation(line: 155, column: 23, scope: !60)
!360 = !DILocation(line: 155, column: 18, scope: !60)
!361 = !DILocation(line: 155, column: 35, scope: !60)
!362 = !DILocation(line: 155, column: 50, scope: !60, atomGroup: 10, atomRank: 2)
!363 = !DILocation(line: 156, column: 24, scope: !60)
!364 = !DILocation(line: 156, column: 19, scope: !60)
!365 = !DILocation(line: 156, column: 36, scope: !60)
!366 = !DILocation(line: 156, column: 51, scope: !60)
!367 = !DILocation(line: 156, column: 67, scope: !60, atomGroup: 11, atomRank: 2)
!368 = !DILocation(line: 157, column: 22, scope: !60)
!369 = !DILocation(line: 157, column: 17, scope: !60)
!370 = !DILocation(line: 157, column: 34, scope: !60)
!371 = !DILocation(line: 157, column: 49, scope: !60)
!372 = !DILocation(line: 157, column: 65, scope: !60, atomGroup: 12, atomRank: 2)
!373 = !DILocation(line: 158, column: 16, scope: !60, atomGroup: 13, atomRank: 2)
!374 = !DILocation(line: 159, column: 14, scope: !60, atomGroup: 14, atomRank: 2)
!375 = !DILocation(line: 160, column: 35, scope: !59)
!376 = !DILocation(line: 160, column: 52, scope: !59, atomGroup: 15, atomRank: 2)
!377 = !DILocation(line: 0, scope: !59)
!378 = !DILocation(line: 160, column: 124, scope: !59)
!379 = !DILocation(line: 161, column: 9, scope: !60)
!380 = !DILocation(line: 162, column: 35, scope: !65)
!381 = !DILocation(line: 162, column: 52, scope: !65, atomGroup: 18, atomRank: 2)
!382 = !DILocation(line: 0, scope: !65)
!383 = !DILocation(line: 162, column: 123, scope: !65)
!384 = !DILocation(line: 163, column: 9, scope: !60)
!385 = !DILocation(line: 164, column: 9, scope: !60)
!386 = !DILocation(line: 165, column: 9, scope: !60)
!387 = !DILocation(line: 166, column: 42, scope: !69)
!388 = !DILocation(line: 166, column: 37, scope: !69)
!389 = !DILocation(line: 166, column: 54, scope: !69)
!390 = !DILocation(line: 166, column: 69, scope: !69)
!391 = !DILocation(line: 166, column: 85, scope: !69)
!392 = !DILocation(line: 166, column: 102, scope: !69, atomGroup: 21, atomRank: 2)
!393 = !DILocation(line: 0, scope: !69)
!394 = !DILocation(line: 166, column: 172, scope: !69)
!395 = !DILocation(line: 167, column: 9, scope: !60)
!396 = !DILocation(line: 168, column: 24, scope: !60)
!397 = !DILocation(line: 168, column: 19, scope: !60)
!398 = !DILocation(line: 168, column: 36, scope: !60)
!399 = !DILocation(line: 168, column: 51, scope: !60)
!400 = !DILocation(line: 168, column: 67, scope: !60)
!401 = !DILocation(line: 168, column: 87, scope: !60)
!402 = !DILocation(line: 168, column: 115, scope: !60)
!403 = !DILocation(line: 168, column: 84, scope: !60, atomGroup: 24, atomRank: 2)
!404 = !DILocation(line: 169, column: 80, scope: !73)
!405 = !DILocation(line: 169, column: 75, scope: !73)
!406 = !DILocation(line: 169, column: 92, scope: !73)
!407 = !DILocation(line: 169, column: 107, scope: !73)
!408 = !DILocation(line: 169, column: 123, scope: !73, atomGroup: 26, atomRank: 2)
!409 = !DILocation(line: 169, column: 375, scope: !73)
!410 = !DILocation(line: 169, column: 195, scope: !73, atomGroup: 28, atomRank: 1)
!411 = distinct !DIAssignID()
!412 = !DILocation(line: 169, column: 253, scope: !73, atomGroup: 29, atomRank: 1)
!413 = distinct !DIAssignID()
!414 = !DILocation(line: 169, column: 310, scope: !73, atomGroup: 30, atomRank: 1)
!415 = distinct !DIAssignID()
!416 = !DILocation(line: 153, column: 26, scope: !61, atomGroup: 32, atomRank: 2)
!417 = !DILocation(line: 153, column: 19, scope: !61, atomGroup: 8, atomRank: 1)
!418 = !DILocation(line: 153, column: 5, scope: !37, atomGroup: 9, atomRank: 1)
!419 = distinct !{!419, !420, !421}
!420 = !DILocation(line: 153, column: 5, scope: !37)
!421 = !DILocation(line: 170, column: 5, scope: !37)
!422 = !DILocation(line: 172, column: 1, scope: !37)
!423 = !DILocation(line: 172, column: 1, scope: !37, atomGroup: 35, atomRank: 1)
!424 = !DISubprogram(name: "BtlCharApi_GetPartUnk5C", scope: !3, file: !3, line: 27, type: !425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!425 = !DISubroutineType(types: !426)
!426 = !{!22, !6, !6}
!427 = !DISubprogram(name: "EftSpdLine_AddStreak", scope: !3, file: !3, line: 36, type: !428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!428 = !DISubroutineType(types: !429)
!429 = !{null, !6, !13, !13, !13, !22, !22, !22}
