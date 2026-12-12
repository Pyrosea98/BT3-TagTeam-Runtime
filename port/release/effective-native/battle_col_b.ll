; ModuleID = '/src/src/battle/col_b.c'
source_filename = "/src/src/battle/col_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.CpVec = type { float, float, float, float }
%struct.CpVecA = type { [4 x float] }
%struct.CpSeg = type { %struct.CpVec, %struct.CpVec }

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @ColLine2_Intersect(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(address_is_null) %4) local_unnamed_addr #0 !dbg !29 {
    #dbg_value(ptr %0, !37, !DIExpression(), !45)
    #dbg_value(ptr %1, !38, !DIExpression(), !45)
    #dbg_value(ptr %2, !39, !DIExpression(), !45)
    #dbg_value(ptr %3, !40, !DIExpression(), !45)
    #dbg_value(ptr %4, !41, !DIExpression(), !45)
  %6 = load float, ptr %1, align 4, !dbg !46
  %7 = load float, ptr %0, align 4, !dbg !47
  %8 = fsub float %6, %7, !dbg !48
    #dbg_value(float %8, !42, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !45)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !49
  %10 = load float, ptr %9, align 4, !dbg !49
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !50
  %12 = load float, ptr %11, align 4, !dbg !50
  %13 = fsub float %10, %12, !dbg !51
    #dbg_value(float %13, !42, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !45)
  %14 = load float, ptr %2, align 4, !dbg !52
  %15 = load float, ptr %3, align 4, !dbg !53
  %16 = fsub float %14, %15, !dbg !54
    #dbg_value(float %16, !43, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !45)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !55
  %18 = load float, ptr %17, align 4, !dbg !55
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !56
  %20 = load float, ptr %19, align 4, !dbg !56
  %21 = fsub float %18, %20, !dbg !57
    #dbg_value(float %21, !43, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !45)
  %22 = fmul float %8, %21, !dbg !58
  %23 = fmul float %13, %16, !dbg !59
  %24 = fsub float %22, %23, !dbg !60
    #dbg_value(float %24, !44, !DIExpression(), !45)
  %25 = fcmp oeq float %24, 0.000000e+00, !dbg !61
  br i1 %25, label %35, label %26, !dbg !63

26:                                               ; preds = %5
  %27 = icmp eq ptr %4, null, !dbg !64
  br i1 %27, label %35, label %28, !dbg !66

28:                                               ; preds = %26
  %29 = fsub float %12, %18, !dbg !67
  %30 = fmul float %16, %29, !dbg !69
  %31 = fsub float %7, %14, !dbg !70
  %32 = fmul float %31, %21, !dbg !71
  %33 = fsub float %30, %32, !dbg !72
  %34 = fdiv float %33, %24, !dbg !73
  store float %34, ptr %4, align 4, !dbg !74
  br label %35, !dbg !75

35:                                               ; preds = %26, %28, %5
  %36 = phi i32 [ 0, %5 ], [ 1, %28 ], [ 1, %26 ], !dbg !45
  ret i32 %36, !dbg !76
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSweep_TestTri(ptr noundef %0, ptr noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #2 !dbg !77 {
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !177
    #dbg_assign(i1 poison, !178, !DIExpression(), !177, ptr %5, !DIExpression(), !189)
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !191
    #dbg_assign(i1 poison, !187, !DIExpression(), !191, ptr %6, !DIExpression(), !189)
  %7 = alloca %struct.CpVec, align 16, !DIAssignID !192
  %8 = alloca %struct.CpVec, align 16, !DIAssignID !193
    #dbg_assign(i1 poison, !122, !DIExpression(), !193, ptr %8, !DIExpression(), !194)
  %9 = alloca %struct.CpVec, align 16, !DIAssignID !195
    #dbg_assign(i1 poison, !123, !DIExpression(), !195, ptr %9, !DIExpression(), !194)
  %10 = alloca %struct.CpVec, align 16, !DIAssignID !196
    #dbg_assign(i1 poison, !124, !DIExpression(), !196, ptr %10, !DIExpression(), !194)
  %11 = alloca %struct.CpVec, align 16, !DIAssignID !197
    #dbg_assign(i1 poison, !125, !DIExpression(), !197, ptr %11, !DIExpression(), !194)
  %12 = alloca %struct.CpVec, align 16, !DIAssignID !198
    #dbg_assign(i1 poison, !126, !DIExpression(), !198, ptr %12, !DIExpression(), !194)
  %13 = alloca %struct.CpVec, align 16, !DIAssignID !199
    #dbg_assign(i1 poison, !127, !DIExpression(), !199, ptr %13, !DIExpression(), !194)
  %14 = alloca %struct.CpVecA, align 16, !DIAssignID !200
    #dbg_assign(i1 poison, !128, !DIExpression(), !200, ptr %14, !DIExpression(), !194)
  %15 = alloca %struct.CpVecA, align 16, !DIAssignID !201
    #dbg_assign(i1 poison, !136, !DIExpression(), !201, ptr %15, !DIExpression(), !194)
  %16 = alloca %struct.CpVec, align 16, !DIAssignID !202
    #dbg_assign(i1 poison, !137, !DIExpression(), !202, ptr %16, !DIExpression(), !194)
  %17 = alloca %struct.CpVec, align 16, !DIAssignID !203
    #dbg_assign(i1 poison, !138, !DIExpression(), !203, ptr %17, !DIExpression(), !194)
  %18 = alloca %struct.CpVec, align 16, !DIAssignID !204
    #dbg_assign(i1 poison, !139, !DIExpression(), !204, ptr %18, !DIExpression(), !194)
  %19 = alloca %struct.CpVec, align 16, !DIAssignID !205
    #dbg_assign(i1 poison, !140, !DIExpression(), !205, ptr %19, !DIExpression(), !194)
  %20 = alloca %struct.CpVec, align 16, !DIAssignID !206
    #dbg_assign(i1 poison, !141, !DIExpression(), !206, ptr %20, !DIExpression(), !194)
  %21 = alloca %struct.CpVecA, align 16, !DIAssignID !207
    #dbg_assign(i1 poison, !142, !DIExpression(), !207, ptr %21, !DIExpression(), !194)
  %22 = alloca %struct.CpVecA, align 16, !DIAssignID !208
    #dbg_assign(i1 poison, !143, !DIExpression(), !208, ptr %22, !DIExpression(), !194)
  %23 = alloca %struct.CpVecA, align 16, !DIAssignID !209
    #dbg_assign(i1 poison, !144, !DIExpression(), !209, ptr %23, !DIExpression(), !194)
  %24 = alloca %struct.CpVecA, align 16, !DIAssignID !210
    #dbg_assign(i1 poison, !145, !DIExpression(), !210, ptr %24, !DIExpression(), !194)
  %25 = alloca %struct.CpVecA, align 16, !DIAssignID !211
    #dbg_assign(i1 poison, !146, !DIExpression(), !211, ptr %25, !DIExpression(), !194)
  %26 = alloca %struct.CpVecA, align 16, !DIAssignID !212
    #dbg_assign(i1 poison, !147, !DIExpression(), !212, ptr %26, !DIExpression(), !194)
  %27 = alloca %struct.CpVec, align 16, !DIAssignID !213
    #dbg_assign(i1 poison, !148, !DIExpression(), !213, ptr %27, !DIExpression(), !194)
  %28 = alloca %struct.CpVec, align 16, !DIAssignID !214
    #dbg_assign(i1 poison, !149, !DIExpression(), !214, ptr %28, !DIExpression(), !194)
  %29 = alloca %struct.CpVec, align 16, !DIAssignID !215
    #dbg_assign(i1 poison, !150, !DIExpression(), !215, ptr %29, !DIExpression(), !194)
  %30 = alloca i32, align 4, !DIAssignID !216
    #dbg_assign(i1 poison, !151, !DIExpression(), !216, ptr %30, !DIExpression(), !194)
  %31 = alloca float, align 4, !DIAssignID !217
    #dbg_assign(i1 poison, !152, !DIExpression(), !217, ptr %31, !DIExpression(), !194)
  %32 = alloca float, align 4, !DIAssignID !218
    #dbg_assign(i1 poison, !153, !DIExpression(), !218, ptr %32, !DIExpression(), !194)
  %33 = alloca float, align 4, !DIAssignID !219
    #dbg_assign(i1 poison, !154, !DIExpression(), !219, ptr %33, !DIExpression(), !194)
    #dbg_value(ptr %0, !118, !DIExpression(), !194)
    #dbg_value(ptr %1, !119, !DIExpression(), !194)
    #dbg_value(ptr %2, !120, !DIExpression(), !194)
    #dbg_value(ptr %3, !121, !DIExpression(), !194)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !220
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !221
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !222
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #6, !dbg !223
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #6, !dbg !224
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #6, !dbg !225
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #6, !dbg !226
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #6, !dbg !227
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #6, !dbg !228
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #6, !dbg !229
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #6, !dbg !230
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #6, !dbg !231
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #6, !dbg !232
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #6, !dbg !233
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #6, !dbg !234
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #6, !dbg !235
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #6, !dbg !236
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #6, !dbg !237
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #6, !dbg !238
  call void @llvm.lifetime.start.p0(ptr nonnull %27) #6, !dbg !239
  call void @llvm.lifetime.start.p0(ptr nonnull %28) #6, !dbg !240
  call void @llvm.lifetime.start.p0(ptr nonnull %29) #6, !dbg !241
  call void @llvm.lifetime.start.p0(ptr nonnull %30) #6, !dbg !242
  call void @llvm.lifetime.start.p0(ptr nonnull %31) #6, !dbg !243
  call void @llvm.lifetime.start.p0(ptr nonnull %32) #6, !dbg !244
  call void @llvm.lifetime.start.p0(ptr nonnull %33) #6, !dbg !245
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !246
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %34) #7, !dbg !247
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !248
  %36 = call float @Vec3_Dot(ptr noundef nonnull %9, ptr noundef nonnull %35) #7, !dbg !250
  %37 = fcmp ogt float %36, 0xBF50624DC0000000, !dbg !251
  %38 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !252
  %39 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !252
  %40 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !252
  %41 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !252
  %42 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !252
  %43 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !252
  %44 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !252
  %45 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !252
  br i1 %37, label %281, label %46, !dbg !252

46:                                               ; preds = %4
    #dbg_value(float 0x47EFFFFFC0000000, !156, !DIExpression(), !194)
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef nonnull %35) #7, !dbg !253
  %47 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !254
  %48 = load float, ptr %47, align 4, !dbg !254
  %49 = fneg float %48, !dbg !255
  store float %49, ptr %47, align 4, !dbg !256, !DIAssignID !257
    #dbg_assign(float %49, !124, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !257, ptr %47, !DIExpression(), !194)
    #dbg_value(i32 -1, !155, !DIExpression(), !194)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !258
  %51 = call float @Vec3_Dot(ptr noundef nonnull %10, ptr noundef nonnull %50) #7, !dbg !259
  %52 = load float, ptr %47, align 4, !dbg !260
  %53 = fadd float %51, %52, !dbg !261
    #dbg_value(float %53, !157, !DIExpression(), !194)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !262
  %55 = load float, ptr %54, align 16, !dbg !262
  %56 = fneg float %55, !dbg !264
  %57 = fcmp olt float %53, %56, !dbg !265
  br i1 %57, label %281, label %58, !dbg !266

58:                                               ; preds = %46
  %59 = fcmp ogt float %53, %55, !dbg !267
  br i1 %59, label %60, label %91, !dbg !268

60:                                               ; preds = %58
    #dbg_value(float poison, !157, !DIExpression(), !194)
  %61 = call float @Vec3_Dot(ptr noundef nonnull %35, ptr noundef nonnull %9) #7, !dbg !269
    #dbg_value(float %61, !159, !DIExpression(), !270)
  %62 = fcmp une float %61, 0.000000e+00, !dbg !271
  br i1 %62, label %63, label %91, !dbg !273

63:                                               ; preds = %60
  %64 = fsub float %53, %55, !dbg !274
    #dbg_value(float %64, !157, !DIExpression(), !194)
  %65 = fneg float %64, !dbg !275
  %66 = fdiv float %65, %61, !dbg !277
    #dbg_value(float %66, !157, !DIExpression(), !194)
  %67 = load float, ptr %50, align 16, !dbg !278
  %68 = load float, ptr %9, align 16, !dbg !279
  %69 = fmul float %66, %68, !dbg !280
  %70 = fadd float %67, %69, !dbg !281
  store float %70, ptr %11, align 16, !dbg !282, !DIAssignID !283
    #dbg_assign(float %70, !125, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !283, ptr %11, !DIExpression(), !194)
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !284
  %72 = load float, ptr %71, align 4, !dbg !284
  %73 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !285
  %74 = load float, ptr %73, align 4, !dbg !285
  %75 = fmul float %66, %74, !dbg !286
  %76 = fadd float %72, %75, !dbg !287
  %77 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !288
  store float %76, ptr %77, align 4, !dbg !289, !DIAssignID !290
    #dbg_assign(float %76, !125, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !290, ptr %77, !DIExpression(), !194)
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !291
  %79 = load float, ptr %78, align 8, !dbg !291
  %80 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !292
  %81 = load float, ptr %80, align 8, !dbg !292
  %82 = fmul float %66, %81, !dbg !293
  %83 = fadd float %79, %82, !dbg !294
  %84 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !295
  store float %83, ptr %84, align 8, !dbg !296, !DIAssignID !297
    #dbg_assign(float %83, !125, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !297, ptr %84, !DIExpression(), !194)
  %85 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !298
  store float 1.000000e+00, ptr %85, align 4, !dbg !299, !DIAssignID !300
    #dbg_assign(float 1.000000e+00, !125, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !300, ptr %85, !DIExpression(), !194)
  %86 = call i32 @ColTri_ContainsPoint(ptr noundef nonnull %1, ptr noundef nonnull %11) #8, !dbg !301
  %87 = icmp ne i32 %86, 0, !dbg !303
  %88 = fcmp olt float %66, 0x47EFFFFFC0000000
  %89 = and i1 %88, %87, !dbg !304
  br i1 %89, label %90, label %91, !dbg !304

90:                                               ; preds = %63
  call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef nonnull %35) #7, !dbg !305
    #dbg_value(float %66, !156, !DIExpression(), !194)
    #dbg_value(i32 0, !155, !DIExpression(), !194)
  br label %91, !dbg !307

91:                                               ; preds = %60, %90, %63, %58
  %92 = phi float [ 0x47EFFFFFC0000000, %58 ], [ %66, %90 ], [ 0x47EFFFFFC0000000, %60 ], [ 0x47EFFFFFC0000000, %63 ], !dbg !194
  %93 = phi i32 [ -1, %58 ], [ 0, %90 ], [ -1, %60 ], [ -1, %63 ], !dbg !194
    #dbg_value(i32 %93, !155, !DIExpression(), !194)
    #dbg_value(float %92, !156, !DIExpression(), !194)
    #dbg_value(i32 0, !158, !DIExpression(), !194)
  %94 = getelementptr inbounds nuw i8, ptr %11, i64 4
  %95 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %96 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %97 = getelementptr inbounds nuw i8, ptr %13, i64 8
  br label %122, !dbg !308

98:                                               ; preds = %150
    #dbg_value(i32 %152, !155, !DIExpression(), !194)
    #dbg_value(float %151, !156, !DIExpression(), !194)
    #dbg_value(i32 0, !158, !DIExpression(), !194)
  %99 = getelementptr inbounds nuw i8, ptr %16, i64 12
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 52
  %101 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %102 = getelementptr inbounds nuw i8, ptr %18, i64 4
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %104 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %105 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %106 = getelementptr inbounds nuw i8, ptr %18, i64 12
  %107 = getelementptr inbounds nuw i8, ptr %20, i64 4
  %108 = getelementptr inbounds nuw i8, ptr %20, i64 8
  %109 = getelementptr inbounds nuw i8, ptr %23, i64 4
  %110 = getelementptr inbounds nuw i8, ptr %24, i64 4
  %111 = getelementptr inbounds nuw i8, ptr %25, i64 4
  %112 = getelementptr inbounds nuw i8, ptr %26, i64 4
  %113 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %114 = getelementptr inbounds nuw i8, ptr %27, i64 4
  %115 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %116 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %117 = icmp eq i32 %152, -1, !dbg !309
  br label %118, !dbg !311

118:                                              ; preds = %260, %98
  %119 = phi i64 [ %158, %260 ], [ 0, %98 ]
  %120 = phi i1 [ false, %260 ], [ %117, %98 ]
  %121 = phi float [ %239, %260 ], [ %151, %98 ]
  br label %155, !dbg !312

122:                                              ; preds = %91, %150
  %123 = phi i64 [ 0, %91 ], [ %153, %150 ]
  %124 = phi i32 [ %93, %91 ], [ %152, %150 ]
  %125 = phi float [ %92, %91 ], [ %151, %150 ]
    #dbg_value(i32 %124, !155, !DIExpression(), !194)
    #dbg_value(float %125, !156, !DIExpression(), !194)
    #dbg_value(i64 %123, !158, !DIExpression(), !194)
  store float 0x47EFFFFFC0000000, ptr %31, align 4, !dbg !313, !DIAssignID !314
    #dbg_assign(float 0x47EFFFFFC0000000, !152, !DIExpression(), !314, ptr %31, !DIExpression(), !194)
  store float 0x47EFFFFFC0000000, ptr %32, align 4, !dbg !315, !DIAssignID !316
    #dbg_assign(float 0x47EFFFFFC0000000, !153, !DIExpression(), !316, ptr %32, !DIExpression(), !194)
  %126 = getelementptr inbounds nuw %struct.CpVec, ptr %1, i64 %123, !dbg !317
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef %126) #7, !dbg !318
  call void @Vec4_Sub(ptr noundef nonnull %12, ptr noundef nonnull %11, ptr noundef nonnull %9) #7, !dbg !319
  call void @Vec4_Sub(ptr noundef nonnull %13, ptr noundef nonnull %12, ptr noundef nonnull %11) #7, !dbg !320
  %127 = call i32 @ColSphere_TestLine(ptr noundef nonnull %50, ptr noundef nonnull %11, ptr noundef nonnull %12, ptr noundef nonnull %30, ptr noundef nonnull %31, ptr noundef nonnull %32) #8, !dbg !321
  %128 = icmp eq i32 %127, 0, !dbg !322
  br i1 %128, label %150, label %129, !dbg !323

129:                                              ; preds = %122
  %130 = load float, ptr %31, align 4, !dbg !324
    #dbg_value(float %130, !162, !DIExpression(), !325)
  %131 = load float, ptr %32, align 4, !dbg !326
  %132 = fcmp olt float %131, %130, !dbg !328
  %133 = select i1 %132, float %131, float %130, !dbg !329
    #dbg_value(float %133, !162, !DIExpression(), !325)
  %134 = fcmp uge float %133, 0.000000e+00, !dbg !330
  %135 = fcmp olt float %133, %125
  %136 = select i1 %134, i1 %135, i1 false, !dbg !332
  br i1 %136, label %137, label %150, !dbg !332

137:                                              ; preds = %129
    #dbg_value(float %133, !156, !DIExpression(), !194)
  %138 = load float, ptr %11, align 16, !dbg !333
  %139 = load float, ptr %13, align 16, !dbg !336
  %140 = fmul float %133, %139, !dbg !337
  %141 = fadd float %138, %140, !dbg !338
  store float %141, ptr %14, align 16, !dbg !339, !DIAssignID !340
    #dbg_assign(float %141, !128, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !340, ptr %14, !DIExpression(), !194)
  %142 = load float, ptr %94, align 4, !dbg !341
  %143 = load float, ptr %95, align 4, !dbg !342
  %144 = fmul float %133, %143, !dbg !343
  %145 = fadd float %142, %144, !dbg !344
  store float %145, ptr %44, align 4, !dbg !345, !DIAssignID !346
    #dbg_assign(float %145, !128, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !346, ptr %44, !DIExpression(), !194)
  %146 = load float, ptr %96, align 8, !dbg !347
  %147 = load float, ptr %97, align 8, !dbg !348
  %148 = fmul float %133, %147, !dbg !349
  %149 = fadd float %146, %148, !dbg !350
  store float %149, ptr %45, align 8, !dbg !351, !DIAssignID !352
    #dbg_assign(float %149, !128, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !352, ptr %45, !DIExpression(), !194)
    #dbg_value(i32 1, !155, !DIExpression(), !194)
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %50, ptr noundef nonnull %14) #7, !dbg !353
  br label %150, !dbg !354

150:                                              ; preds = %129, %137, %122
  %151 = phi float [ %125, %122 ], [ %125, %129 ], [ %133, %137 ], !dbg !355
  %152 = phi i32 [ %124, %122 ], [ %124, %129 ], [ 1, %137 ], !dbg !356
    #dbg_value(i32 %152, !155, !DIExpression(), !194)
    #dbg_value(float %151, !156, !DIExpression(), !194)
  %153 = add nuw nsw i64 %123, 1, !dbg !357
    #dbg_value(i64 %153, !158, !DIExpression(), !194)
  %154 = icmp eq i64 %153, 3, !dbg !358
  br i1 %154, label %98, label %122, !dbg !359, !llvm.loop !360

155:                                              ; preds = %118, %258
  %156 = phi i64 [ %158, %258 ], [ %119, %118 ]
    #dbg_value(i32 poison, !155, !DIExpression(), !194)
    #dbg_value(float %121, !156, !DIExpression(), !194)
    #dbg_value(i64 %156, !158, !DIExpression(), !194)
  %157 = getelementptr inbounds nuw %struct.CpVec, ptr %1, i64 %156, !dbg !363
  call void @Vec4_Copy(ptr noundef nonnull %14, ptr noundef %157) #7, !dbg !364
  %158 = add nuw nsw i64 %156, 1, !dbg !365
    #dbg_value(i64 %158, !176, !DIExpression(), !366)
  %159 = icmp eq i64 %158, 3, !dbg !367
    #dbg_value(i32 poison, !176, !DIExpression(), !366)
  %160 = and i64 %158, 4294967295, !dbg !369
  %161 = select i1 %159, i64 0, i64 %160, !dbg !370
  %162 = getelementptr inbounds nuw %struct.CpVec, ptr %1, i64 %161, !dbg !369
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %162) #7, !dbg !371
    #dbg_value(i32 0, !174, !DIExpression(), !366)
    #dbg_value(i32 1, !175, !DIExpression(), !366)
  call void @Vec4_Sub(ptr noundef nonnull %17, ptr noundef nonnull %15, ptr noundef nonnull %9) #7, !dbg !372
    #dbg_assign(i1 poison, !188, !DIExpression(), !192, ptr %7, !DIExpression(), !189)
    #dbg_value(ptr %16, !183, !DIExpression(), !189)
    #dbg_value(ptr %14, !184, !DIExpression(), !189)
    #dbg_value(ptr %15, !185, !DIExpression(), !189)
    #dbg_value(ptr %17, !186, !DIExpression(), !189)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !373
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !374
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !375
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %14, ptr noundef nonnull %15) #7, !dbg !376
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %17, ptr noundef nonnull %15) #7, !dbg !377
  call void @Vec3_Cross(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef nonnull %5) #7, !dbg !378
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #7, !dbg !379
  call void @Vec4_Copy(ptr noundef nonnull %16, ptr noundef nonnull %7) #7, !dbg !380
  %163 = call float @Vec3_Dot(ptr noundef nonnull %14, ptr noundef nonnull %16) #7, !dbg !381
  %164 = fneg float %163, !dbg !382
  store float %164, ptr %99, align 4, !dbg !383, !DIAssignID !384
    #dbg_assign(float %164, !137, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !384, ptr %99, !DIExpression(), !194)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !385
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !385
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !385
  %165 = call float @Vec3_Dot(ptr noundef nonnull %16, ptr noundef nonnull %50) #7, !dbg !386
  %166 = load float, ptr %99, align 4, !dbg !387
  %167 = fadd float %165, %166, !dbg !388
    #dbg_value(float %167, !170, !DIExpression(), !366)
  %168 = load float, ptr %54, align 16, !dbg !389
  %169 = fcmp ogt float %167, %168, !dbg !391
  %170 = fneg float %168
  %171 = fcmp olt float %167, %170
  %172 = or i1 %169, %171, !dbg !392
  br i1 %172, label %258, label %173, !dbg !392

173:                                              ; preds = %155
  %174 = fmul float %168, %168, !dbg !393
  %175 = fmul float %167, %167, !dbg !394
  %176 = fsub float %174, %175, !dbg !395
  %177 = call float @Port_sqrtf(float noundef %176) #7, !dbg !396
    #dbg_value(float %177, !167, !DIExpression(), !366)
    #dbg_value(ptr %18, !397, !DIExpression(), !405)
    #dbg_value(ptr %16, !402, !DIExpression(), !405)
    #dbg_value(ptr %50, !403, !DIExpression(), !405)
  %178 = call float @Vec3_Dot(ptr noundef nonnull %16, ptr noundef nonnull %50) #7, !dbg !407
  %179 = load float, ptr %99, align 4, !dbg !408
  %180 = fadd float %178, %179, !dbg !409
    #dbg_value(float %180, !404, !DIExpression(), !405)
  %181 = load float, ptr %50, align 16, !dbg !410
  %182 = load float, ptr %16, align 16, !dbg !411
  %183 = fmul float %180, %182, !dbg !412
  %184 = fsub float %181, %183, !dbg !413
  store float %184, ptr %18, align 16, !dbg !414, !DIAssignID !415
    #dbg_assign(float %184, !139, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !415, ptr %18, !DIExpression(), !194)
  %185 = load float, ptr %100, align 4, !dbg !416
  %186 = load float, ptr %101, align 4, !dbg !417
  %187 = fmul float %180, %186, !dbg !418
  %188 = fsub float %185, %187, !dbg !419
  store float %188, ptr %102, align 4, !dbg !420, !DIAssignID !421
    #dbg_assign(float %188, !139, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !421, ptr %102, !DIExpression(), !194)
  %189 = load float, ptr %103, align 8, !dbg !422
  %190 = load float, ptr %104, align 8, !dbg !423
  %191 = fmul float %180, %190, !dbg !424
  %192 = fsub float %189, %191, !dbg !425
  store float %192, ptr %105, align 8, !dbg !426, !DIAssignID !427
    #dbg_assign(float %192, !139, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !427, ptr %105, !DIExpression(), !194)
  store float 1.000000e+00, ptr %106, align 4, !dbg !428, !DIAssignID !429
    #dbg_assign(float 1.000000e+00, !139, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !429, ptr %106, !DIExpression(), !194)
    #dbg_value(ptr %18, !430, !DIExpression(), !438)
    #dbg_value(ptr %14, !435, !DIExpression(), !438)
    #dbg_value(ptr %15, !436, !DIExpression(), !438)
    #dbg_value(ptr %19, !437, !DIExpression(), !438)
  %193 = call float @ColLine_DistSqPoint(ptr noundef nonnull %18, ptr noundef nonnull %14, ptr noundef nonnull %15, ptr noundef nonnull %19) #8, !dbg !440
  %194 = call float @Port_sqrtf(float noundef %193) #7, !dbg !441
  call void @Vec4_Sub(ptr noundef nonnull %20, ptr noundef nonnull %19, ptr noundef nonnull %18) #7, !dbg !442
  call void @Vec3_Normalize(ptr noundef nonnull %20, ptr noundef nonnull %20) #7, !dbg !443
  %195 = load float, ptr %20, align 16, !dbg !444
  %196 = fmul float %177, %195, !dbg !445
  %197 = load float, ptr %18, align 16, !dbg !446
  %198 = fadd float %196, %197, !dbg !447
  store float %198, ptr %21, align 16, !dbg !448, !DIAssignID !449
    #dbg_assign(float %198, !142, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !449, ptr %21, !DIExpression(), !194)
  %199 = load float, ptr %107, align 4, !dbg !450
  %200 = fmul float %177, %199, !dbg !451
  %201 = load float, ptr %102, align 4, !dbg !452
  %202 = fadd float %200, %201, !dbg !453
  store float %202, ptr %40, align 4, !dbg !454, !DIAssignID !455
    #dbg_assign(float %202, !142, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !455, ptr %40, !DIExpression(), !194)
  %203 = load float, ptr %108, align 8, !dbg !456
  %204 = fmul float %177, %203, !dbg !457
  %205 = load float, ptr %105, align 8, !dbg !458
  %206 = fadd float %204, %205, !dbg !459
  store float %206, ptr %41, align 8, !dbg !460, !DIAssignID !461
    #dbg_assign(float %206, !142, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !461, ptr %41, !DIExpression(), !194)
  %207 = load float, ptr %16, align 16, !dbg !462
  %208 = call float @llvm.fabs.f32(float %207), !dbg !463
    #dbg_value(float %208, !171, !DIExpression(), !366)
  %209 = load float, ptr %101, align 4, !dbg !464
  %210 = call float @llvm.fabs.f32(float %209), !dbg !465
    #dbg_value(float %210, !172, !DIExpression(), !366)
  %211 = load float, ptr %104, align 8, !dbg !466
  %212 = call float @llvm.fabs.f32(float %211), !dbg !467
    #dbg_value(float %212, !173, !DIExpression(), !366)
  %213 = fcmp ogt float %208, %210, !dbg !468
  %214 = fcmp ogt float %208, %212
  %215 = select i1 %213, i1 %214, i1 false, !dbg !470
  br i1 %215, label %219, label %216, !dbg !470

216:                                              ; preds = %173
  %217 = fcmp ogt float %210, %212, !dbg !471
  br i1 %217, label %218, label %219, !dbg !473

218:                                              ; preds = %216
    #dbg_value(i32 0, !174, !DIExpression(), !366)
    #dbg_value(i32 2, !175, !DIExpression(), !366)
  br label %219, !dbg !474

219:                                              ; preds = %173, %216, %218
  %220 = phi ptr [ %22, %216 ], [ %22, %218 ], [ %38, %173 ], !dbg !366
  %221 = phi ptr [ %21, %216 ], [ %21, %218 ], [ %40, %173 ], !dbg !366
  %222 = phi ptr [ %15, %216 ], [ %15, %218 ], [ %42, %173 ], !dbg !366
  %223 = phi ptr [ %14, %216 ], [ %14, %218 ], [ %44, %173 ], !dbg !366
  %224 = phi ptr [ %38, %216 ], [ %39, %218 ], [ %39, %173 ], !dbg !366
  %225 = phi ptr [ %40, %216 ], [ %41, %218 ], [ %41, %173 ], !dbg !366
  %226 = phi ptr [ %42, %216 ], [ %43, %218 ], [ %43, %173 ], !dbg !366
  %227 = phi ptr [ %44, %216 ], [ %45, %218 ], [ %45, %173 ], !dbg !366
    #dbg_value(i64 poison, !175, !DIExpression(), !366)
    #dbg_value(i64 poison, !174, !DIExpression(), !366)
  call void @Vec4_Add(ptr noundef nonnull %22, ptr noundef nonnull %21, ptr noundef nonnull %9) #7, !dbg !476
  %228 = load float, ptr %221, align 4, !dbg !477
  store float %228, ptr %23, align 16, !dbg !478, !DIAssignID !479
    #dbg_assign(float %228, !144, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !479, ptr %23, !DIExpression(), !194)
  %229 = load float, ptr %225, align 4, !dbg !480
  store float %229, ptr %109, align 4, !dbg !481, !DIAssignID !482
    #dbg_assign(float %229, !144, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !482, ptr %109, !DIExpression(), !194)
  %230 = load float, ptr %220, align 4, !dbg !483
  store float %230, ptr %24, align 16, !dbg !484, !DIAssignID !485
    #dbg_assign(float %230, !145, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !485, ptr %24, !DIExpression(), !194)
  %231 = load float, ptr %224, align 4, !dbg !486
  store float %231, ptr %110, align 4, !dbg !487, !DIAssignID !488
    #dbg_assign(float %231, !145, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !488, ptr %110, !DIExpression(), !194)
  %232 = load float, ptr %223, align 4, !dbg !489
  store float %232, ptr %25, align 16, !dbg !490, !DIAssignID !491
    #dbg_assign(float %232, !146, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !491, ptr %25, !DIExpression(), !194)
  %233 = load float, ptr %227, align 4, !dbg !492
  store float %233, ptr %111, align 4, !dbg !493, !DIAssignID !494
    #dbg_assign(float %233, !146, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !494, ptr %111, !DIExpression(), !194)
  %234 = load float, ptr %222, align 4, !dbg !495
  store float %234, ptr %26, align 16, !dbg !496, !DIAssignID !497
    #dbg_assign(float %234, !147, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !497, ptr %26, !DIExpression(), !194)
  %235 = load float, ptr %226, align 4, !dbg !498
  store float %235, ptr %112, align 4, !dbg !499, !DIAssignID !500
    #dbg_assign(float %235, !147, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !500, ptr %112, !DIExpression(), !194)
  %236 = call i32 @ColLine2_Intersect(ptr noundef nonnull %23, ptr noundef nonnull %24, ptr noundef nonnull %25, ptr noundef nonnull %26, ptr noundef nonnull %33) #8, !dbg !501
  %237 = icmp eq i32 %236, 0, !dbg !503
  br i1 %237, label %258, label %238, !dbg !504

238:                                              ; preds = %219
  %239 = load float, ptr %33, align 4, !dbg !505
  %240 = fcmp olt float %239, 0.000000e+00, !dbg !508
  br i1 %240, label %258, label %241, !dbg !509

241:                                              ; preds = %238
  %242 = load float, ptr %21, align 16, !dbg !510
  %243 = load float, ptr %9, align 16, !dbg !511
  %244 = fmul float %239, %243, !dbg !512
  %245 = fadd float %242, %244, !dbg !513
  store float %245, ptr %27, align 16, !dbg !514, !DIAssignID !515
    #dbg_assign(float %245, !148, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !515, ptr %27, !DIExpression(), !194)
  %246 = load float, ptr %40, align 4, !dbg !516
  %247 = load float, ptr %113, align 4, !dbg !517
  %248 = fmul float %239, %247, !dbg !518
  %249 = fadd float %246, %248, !dbg !519
  store float %249, ptr %114, align 4, !dbg !520, !DIAssignID !521
    #dbg_assign(float %249, !148, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !521, ptr %114, !DIExpression(), !194)
  %250 = load float, ptr %41, align 8, !dbg !522
  %251 = load float, ptr %115, align 8, !dbg !523
  %252 = fmul float %239, %251, !dbg !524
  %253 = fadd float %250, %252, !dbg !525
  store float %253, ptr %116, align 8, !dbg !526, !DIAssignID !527
    #dbg_assign(float %253, !148, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !527, ptr %116, !DIExpression(), !194)
  call void @Vec4_Sub(ptr noundef nonnull %28, ptr noundef nonnull %14, ptr noundef nonnull %27) #7, !dbg !528
  call void @Vec4_Sub(ptr noundef nonnull %29, ptr noundef nonnull %15, ptr noundef nonnull %27) #7, !dbg !529
  %254 = call float @Vec3_Dot(ptr noundef nonnull %28, ptr noundef nonnull %29) #7, !dbg !530
  %255 = fcmp ogt float %254, 0.000000e+00, !dbg !532
  %256 = fcmp ogt float %239, %121
  %257 = select i1 %255, i1 true, i1 %256, !dbg !533
  br i1 %257, label %258, label %260, !dbg !533

258:                                              ; preds = %219, %241, %238, %155
    #dbg_value(i32 poison, !155, !DIExpression(), !194)
    #dbg_value(float %121, !156, !DIExpression(), !194)
    #dbg_value(i64 %158, !158, !DIExpression(), !194)
  %259 = icmp eq i64 %158, 3, !dbg !534
  br i1 %259, label %262, label %155, !dbg !535, !llvm.loop !536

260:                                              ; preds = %241
    #dbg_value(float %239, !156, !DIExpression(), !194)
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %50, ptr noundef nonnull %21) #7, !dbg !538
    #dbg_value(i32 2, !155, !DIExpression(), !194)
    #dbg_value(i64 %158, !158, !DIExpression(), !194)
  %261 = icmp eq i64 %158, 3, !dbg !539
  br i1 %261, label %263, label %118, !dbg !540, !llvm.loop !536

262:                                              ; preds = %258
  br i1 %120, label %281, label %263, !dbg !541

263:                                              ; preds = %260, %262
  %264 = phi float [ %121, %262 ], [ %239, %260 ]
  %265 = load float, ptr %0, align 16, !dbg !542
  %266 = load float, ptr %9, align 16, !dbg !544
  %267 = fmul float %264, %266, !dbg !545
  %268 = fadd float %265, %267, !dbg !546
  store float %268, ptr %2, align 16, !dbg !547
  %269 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !548
  %270 = load float, ptr %269, align 4, !dbg !548
  %271 = load float, ptr %113, align 4, !dbg !549
  %272 = fmul float %264, %271, !dbg !550
  %273 = fadd float %270, %272, !dbg !551
  %274 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !552
  store float %273, ptr %274, align 4, !dbg !553
  %275 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !554
  %276 = load float, ptr %275, align 8, !dbg !554
  %277 = load float, ptr %115, align 8, !dbg !555
  %278 = fmul float %264, %277, !dbg !556
  %279 = fadd float %276, %278, !dbg !557
  %280 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !558
  store float %279, ptr %280, align 8, !dbg !559
  store float %264, ptr %3, align 4, !dbg !560
  br label %281, !dbg !561

281:                                              ; preds = %262, %263, %46, %4
  %282 = phi i32 [ 0, %46 ], [ 0, %4 ], [ 1, %263 ], [ 0, %262 ], !dbg !194
  call void @llvm.lifetime.end.p0(ptr nonnull %33) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %32) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %31) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %30) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %29) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %28) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %27) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !562
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !562
  ret i32 %282, !dbg !563
}

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !567 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColTri_ContainsPoint(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !570 {
  %3 = alloca %struct.CpVec, align 16, !DIAssignID !589
    #dbg_assign(i1 poison, !576, !DIExpression(), !589, ptr %3, !DIExpression(), !590)
  %4 = alloca %struct.CpVec, align 16, !DIAssignID !591
    #dbg_assign(i1 poison, !577, !DIExpression(), !591, ptr %4, !DIExpression(), !590)
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !592
    #dbg_assign(i1 poison, !578, !DIExpression(), !592, ptr %5, !DIExpression(), !590)
    #dbg_value(ptr %0, !574, !DIExpression(), !590)
    #dbg_value(ptr %1, !575, !DIExpression(), !590)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !593
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !594
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !595
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !596
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %6, ptr noundef %0) #7, !dbg !597
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !598
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %7, ptr noundef %0) #7, !dbg !599
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef %0) #7, !dbg !600
  %8 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %3) #7, !dbg !601
    #dbg_value(float %8, !579, !DIExpression(), !590)
  %9 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %4) #7, !dbg !602
    #dbg_value(float %9, !580, !DIExpression(), !590)
  %10 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %4) #7, !dbg !603
    #dbg_value(float %10, !581, !DIExpression(), !590)
  %11 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %3) #7, !dbg !604
    #dbg_value(float %11, !582, !DIExpression(), !590)
  %12 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %4) #7, !dbg !605
    #dbg_value(float %12, !583, !DIExpression(), !590)
  %13 = fmul float %9, %9, !dbg !606
  %14 = fmul float %8, %10, !dbg !607
  %15 = fsub float %13, %14, !dbg !608
    #dbg_value(float %15, !584, !DIExpression(), !590)
  %16 = fcmp oeq float %15, 0.000000e+00, !dbg !609
    #dbg_value(float poison, !584, !DIExpression(), !590)
  %17 = fdiv float 1.000000e+00, %15, !dbg !611
  %18 = select i1 %16, float 0x408F400020000000, float %17, !dbg !612
    #dbg_value(float %18, !585, !DIExpression(), !590)
  %19 = fmul float %9, %12, !dbg !613
  %20 = fmul float %10, %11, !dbg !614
  %21 = fsub float %19, %20, !dbg !615
  %22 = fmul float %21, %18, !dbg !616
    #dbg_value(float %22, !586, !DIExpression(), !590)
  %23 = fcmp olt float %22, 0.000000e+00, !dbg !617
  %24 = fcmp ogt float %22, 1.000000e+00
  %25 = or i1 %23, %24, !dbg !619
  br i1 %25, label %36, label %26, !dbg !619

26:                                               ; preds = %2
  %27 = fmul float %9, %11, !dbg !620
  %28 = fmul float %8, %12, !dbg !621
  %29 = fsub float %27, %28, !dbg !622
  %30 = fmul float %29, %18, !dbg !623
    #dbg_value(float %30, !587, !DIExpression(), !590)
  %31 = fcmp olt float %30, 0.000000e+00, !dbg !624
  br i1 %31, label %36, label %32, !dbg !626

32:                                               ; preds = %26
    #dbg_value(i32 1, !588, !DIExpression(), !590)
  %33 = fadd float %22, %30, !dbg !627
  %34 = fcmp ule float %33, 1.000000e+00, !dbg !629
  %35 = zext i1 %34 to i32, !dbg !630
    #dbg_value(i32 %35, !588, !DIExpression(), !590)
  br label %36, !dbg !631

36:                                               ; preds = %26, %2, %32
  %37 = phi i32 [ %35, %32 ], [ 0, %2 ], [ 0, %26 ], !dbg !590
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !632
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !632
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !632
  ret i32 %37, !dbg !633
}

; Function Attrs: noimplicitfloat
declare !dbg !634 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_TestLine(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(address_is_null) %3, ptr noundef writeonly captures(address_is_null) %4, ptr noundef writeonly captures(address_is_null) %5) local_unnamed_addr #2 !dbg !635 {
    #dbg_value(ptr %0, !641, !DIExpression(), !651)
    #dbg_value(ptr %1, !642, !DIExpression(), !651)
    #dbg_value(ptr %2, !643, !DIExpression(), !651)
    #dbg_value(ptr %3, !644, !DIExpression(), !651)
    #dbg_value(ptr %4, !645, !DIExpression(), !651)
    #dbg_value(ptr %5, !646, !DIExpression(), !651)
  %7 = load float, ptr %2, align 16, !dbg !652
  %8 = load float, ptr %1, align 16, !dbg !653
  %9 = fsub float %7, %8, !dbg !654
  %10 = fmul float %9, %9, !dbg !655
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !656
  %12 = load float, ptr %11, align 4, !dbg !656
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !657
  %14 = load float, ptr %13, align 4, !dbg !657
  %15 = fsub float %12, %14, !dbg !658
  %16 = fmul float %15, %15, !dbg !659
  %17 = fadd float %10, %16, !dbg !660
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !661
  %19 = load float, ptr %18, align 8, !dbg !661
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !662
  %21 = load float, ptr %20, align 8, !dbg !662
  %22 = fsub float %19, %21, !dbg !663
  %23 = fmul float %22, %22, !dbg !664
  %24 = fadd float %17, %23, !dbg !665
    #dbg_value(float %24, !647, !DIExpression(), !651)
  %25 = load float, ptr %0, align 16, !dbg !666
  %26 = fsub float %8, %25, !dbg !667
  %27 = fmul float %9, %26, !dbg !668
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !669
  %29 = load float, ptr %28, align 4, !dbg !669
  %30 = fsub float %14, %29, !dbg !670
  %31 = fmul float %15, %30, !dbg !671
  %32 = fadd float %27, %31, !dbg !672
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !673
  %34 = load float, ptr %33, align 8, !dbg !673
  %35 = fsub float %21, %34, !dbg !674
  %36 = fmul float %22, %35, !dbg !675
  %37 = fadd float %32, %36, !dbg !676
  %38 = fmul float %37, 2.000000e+00, !dbg !677
    #dbg_value(float %38, !648, !DIExpression(), !651)
  %39 = fmul float %25, %25, !dbg !678
  %40 = fmul float %29, %29, !dbg !679
  %41 = fadd float %39, %40, !dbg !680
  %42 = fmul float %34, %34, !dbg !681
  %43 = fadd float %41, %42, !dbg !682
  %44 = fmul float %8, %8, !dbg !683
  %45 = fadd float %44, %43, !dbg !684
  %46 = fmul float %14, %14, !dbg !685
  %47 = fadd float %46, %45, !dbg !686
  %48 = fmul float %21, %21, !dbg !687
  %49 = fadd float %48, %47, !dbg !688
  %50 = fmul float %8, %25, !dbg !689
  %51 = fmul float %14, %29, !dbg !690
  %52 = fadd float %50, %51, !dbg !691
  %53 = fmul float %21, %34, !dbg !692
  %54 = fadd float %52, %53, !dbg !693
  %55 = fmul float %54, 2.000000e+00, !dbg !694
  %56 = fsub float %49, %55, !dbg !695
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !696
  %58 = load float, ptr %57, align 16, !dbg !696
  %59 = fmul float %58, %58, !dbg !697
  %60 = fsub float %56, %59, !dbg !698
    #dbg_value(float %60, !649, !DIExpression(), !651)
  %61 = fmul float %38, %38, !dbg !699
  %62 = fmul float %24, 4.000000e+00, !dbg !700
  %63 = fmul float %62, %60, !dbg !701
  %64 = fsub float %61, %63, !dbg !702
    #dbg_value(float %64, !650, !DIExpression(), !651)
  %65 = fcmp olt float %64, 0.000000e+00, !dbg !703
  br i1 %65, label %103, label %66, !dbg !705

66:                                               ; preds = %6
  %67 = fcmp oeq float %24, 0.000000e+00, !dbg !706
  %68 = select i1 %67, float 0x3F1A36E2E0000000, float %24, !dbg !708
    #dbg_value(float %68, !647, !DIExpression(), !651)
  %69 = fcmp oeq float %64, 0.000000e+00, !dbg !709
  %70 = icmp eq ptr %3, null, !dbg !651
  br i1 %69, label %71, label %77, !dbg !711

71:                                               ; preds = %66
  br i1 %70, label %73, label %72, !dbg !712

72:                                               ; preds = %71
  store i32 1, ptr %3, align 4, !dbg !715
  br label %73, !dbg !717

73:                                               ; preds = %72, %71
  %74 = icmp eq ptr %4, null, !dbg !718
  br i1 %74, label %103, label %75, !dbg !720

75:                                               ; preds = %73
  %76 = fneg float %38, !dbg !721
  br label %98, !dbg !723

77:                                               ; preds = %66
  br i1 %70, label %79, label %78, !dbg !724

78:                                               ; preds = %77
  store i32 2, ptr %3, align 4, !dbg !726
  br label %79, !dbg !728

79:                                               ; preds = %78, %77
  %80 = icmp eq ptr %4, null, !dbg !729
  br i1 %80, label %89, label %81, !dbg !731

81:                                               ; preds = %79
  %82 = fmul float %68, 4.000000e+00, !dbg !732
  %83 = fmul float %82, %60, !dbg !734
  %84 = fsub float %61, %83, !dbg !735
  %85 = tail call float @Port_sqrtf(float noundef %84) #7, !dbg !736
  %86 = fsub float %85, %38, !dbg !737
  %87 = fmul float %68, 2.000000e+00, !dbg !738
  %88 = fdiv float %86, %87, !dbg !739
  store float %88, ptr %4, align 4, !dbg !740
  br label %89, !dbg !741

89:                                               ; preds = %81, %79
  %90 = icmp eq ptr %5, null, !dbg !742
  br i1 %90, label %103, label %91, !dbg !744

91:                                               ; preds = %89
  %92 = fneg float %38, !dbg !745
  %93 = fmul float %68, 4.000000e+00, !dbg !747
  %94 = fmul float %93, %60, !dbg !748
  %95 = fsub float %61, %94, !dbg !749
  %96 = tail call float @Port_sqrtf(float noundef %95) #7, !dbg !750
  %97 = fsub float %92, %96, !dbg !751
  br label %98, !dbg !752

98:                                               ; preds = %75, %91
  %99 = phi float [ %97, %91 ], [ %76, %75 ]
  %100 = phi ptr [ %5, %91 ], [ %4, %75 ]
  %101 = fmul float %68, 2.000000e+00, !dbg !651
  %102 = fdiv float %99, %101, !dbg !651
  store float %102, ptr %100, align 4, !dbg !651
  br label %103, !dbg !753

103:                                              ; preds = %98, %89, %73, %6
  %104 = phi i32 [ 1, %73 ], [ 0, %6 ], [ 1, %89 ], [ 1, %98 ], !dbg !651
  ret i32 %104, !dbg !753
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColPlane_FromPoints(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !179 {
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !754
    #dbg_assign(i1 poison, !178, !DIExpression(), !754, ptr %5, !DIExpression(), !755)
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !756
    #dbg_assign(i1 poison, !187, !DIExpression(), !756, ptr %6, !DIExpression(), !755)
  %7 = alloca %struct.CpVec, align 16, !DIAssignID !757
    #dbg_assign(i1 poison, !188, !DIExpression(), !757, ptr %7, !DIExpression(), !755)
    #dbg_value(ptr %0, !183, !DIExpression(), !755)
    #dbg_value(ptr %1, !184, !DIExpression(), !755)
    #dbg_value(ptr %2, !185, !DIExpression(), !755)
    #dbg_value(ptr %3, !186, !DIExpression(), !755)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !758
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !759
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !760
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef %2) #7, !dbg !761
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %3, ptr noundef %2) #7, !dbg !762
  call void @Vec3_Cross(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef nonnull %5) #7, !dbg !763
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #7, !dbg !764
  call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %7) #7, !dbg !765
  %8 = call float @Vec3_Dot(ptr noundef %1, ptr noundef %0) #7, !dbg !766
  %9 = fneg float %8, !dbg !767
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !768
  store float %9, ptr %10, align 4, !dbg !769
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !770
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !770
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !770
  ret void, !dbg !771
}

; Function Attrs: noimplicitfloat
declare !dbg !772 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColPlane_ProjectPoint(ptr noundef writeonly captures(none) initializes((0, 16)) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !398 {
    #dbg_value(ptr %0, !397, !DIExpression(), !775)
    #dbg_value(ptr %1, !402, !DIExpression(), !775)
    #dbg_value(ptr %2, !403, !DIExpression(), !775)
  %4 = tail call float @Vec3_Dot(ptr noundef %1, ptr noundef %2) #7, !dbg !776
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !777
  %6 = load float, ptr %5, align 4, !dbg !777
  %7 = fadd float %4, %6, !dbg !778
    #dbg_value(float %7, !404, !DIExpression(), !775)
  %8 = load float, ptr %2, align 16, !dbg !779
  %9 = load float, ptr %1, align 16, !dbg !780
  %10 = fmul float %7, %9, !dbg !781
  %11 = fsub float %8, %10, !dbg !782
  store float %11, ptr %0, align 16, !dbg !783
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !784
  %13 = load float, ptr %12, align 4, !dbg !784
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !785
  %15 = load float, ptr %14, align 4, !dbg !785
  %16 = fmul float %7, %15, !dbg !786
  %17 = fsub float %13, %16, !dbg !787
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !788
  store float %17, ptr %18, align 4, !dbg !789
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !790
  %20 = load float, ptr %19, align 8, !dbg !790
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !791
  %22 = load float, ptr %21, align 8, !dbg !791
  %23 = fmul float %7, %22, !dbg !792
  %24 = fsub float %20, %23, !dbg !793
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !794
  store float %24, ptr %25, align 8, !dbg !795
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !796
  store float 1.000000e+00, ptr %26, align 4, !dbg !797
  ret void, !dbg !798
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ColLine_DistPoint(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !431 {
    #dbg_value(ptr %0, !430, !DIExpression(), !799)
    #dbg_value(ptr %1, !435, !DIExpression(), !799)
    #dbg_value(ptr %2, !436, !DIExpression(), !799)
    #dbg_value(ptr %3, !437, !DIExpression(), !799)
  %5 = tail call float @ColLine_DistSqPoint(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #8, !dbg !800
  %6 = tail call float @Port_sqrtf(float noundef %5) #7, !dbg !801
  ret float %6, !dbg !802
}

; Function Attrs: noimplicitfloat
declare !dbg !803 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #4

; Function Attrs: noimplicitfloat
declare !dbg !804 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSeg_TestTri(ptr noundef %0, ptr noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #2 !dbg !805 {
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !826
    #dbg_assign(i1 poison, !814, !DIExpression(), !826, ptr %5, !DIExpression(), !827)
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !828
    #dbg_assign(i1 poison, !815, !DIExpression(), !828, ptr %6, !DIExpression(), !827)
  %7 = alloca %struct.CpVec, align 16, !DIAssignID !829
    #dbg_assign(i1 poison, !816, !DIExpression(), !829, ptr %7, !DIExpression(), !827)
  %8 = alloca %struct.CpVec, align 16, !DIAssignID !830
    #dbg_assign(i1 poison, !817, !DIExpression(), !830, ptr %8, !DIExpression(), !827)
  %9 = alloca %struct.CpVec, align 16, !DIAssignID !831
    #dbg_assign(i1 poison, !818, !DIExpression(), !831, ptr %9, !DIExpression(), !827)
  %10 = alloca %struct.CpVec, align 16, !DIAssignID !832
    #dbg_assign(i1 poison, !819, !DIExpression(), !832, ptr %10, !DIExpression(), !827)
    #dbg_value(ptr %0, !810, !DIExpression(), !827)
    #dbg_value(ptr %1, !811, !DIExpression(), !827)
    #dbg_value(ptr %2, !812, !DIExpression(), !827)
    #dbg_value(ptr %3, !813, !DIExpression(), !827)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !833
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !834
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !835
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !836
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !837
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !838
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !839
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %11, ptr noundef %1) #7, !dbg !840
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !841
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %12, ptr noundef %1) #7, !dbg !842
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !843
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef %0, ptr noundef nonnull %13) #7, !dbg !844
  call void @Vec3_Cross(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !845
  %14 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %7) #7, !dbg !846
    #dbg_value(float %14, !820, !DIExpression(), !827)
  %15 = fcmp ugt float %14, 0.000000e+00, !dbg !847
  br i1 %15, label %16, label %74, !dbg !849

16:                                               ; preds = %4
  call void @Vec4_Sub(ptr noundef nonnull %10, ptr noundef nonnull %0, ptr noundef nonnull %1) #7, !dbg !850
  %17 = call float @Vec3_Dot(ptr noundef nonnull %10, ptr noundef nonnull %7) #7, !dbg !851
  store float %17, ptr %3, align 4, !dbg !852
  %18 = fcmp olt float %17, 0.000000e+00, !dbg !853
  %19 = fcmp ogt float %17, %14
  %20 = or i1 %18, %19, !dbg !855
  br i1 %20, label %74, label %21, !dbg !855

21:                                               ; preds = %16
  call void @Vec3_Cross(ptr noundef nonnull %9, ptr noundef nonnull %8, ptr noundef nonnull %10) #7, !dbg !856
  %22 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %9) #7, !dbg !857
    #dbg_value(float %22, !821, !DIExpression(), !827)
  %23 = fcmp olt float %22, 0.000000e+00, !dbg !858
  %24 = fcmp ogt float %22, %14
  %25 = or i1 %23, %24, !dbg !860
  br i1 %25, label %74, label %26, !dbg !860

26:                                               ; preds = %21
  %27 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %9) #7, !dbg !861
    #dbg_value(float poison, !822, !DIExpression(), !827)
  %28 = fcmp ogt float %27, 0.000000e+00, !dbg !862
  %29 = fsub float %22, %27
  %30 = fcmp ogt float %29, %14
  %31 = or i1 %28, %30, !dbg !864
  br i1 %31, label %74, label %32, !dbg !864

32:                                               ; preds = %26
  %33 = fneg float %27, !dbg !865
    #dbg_value(float %33, !822, !DIExpression(), !827)
    #dbg_value(i32 1, !825, !DIExpression(), !827)
  %34 = fdiv float 1.000000e+00, %14, !dbg !866
    #dbg_value(float %34, !823, !DIExpression(), !827)
  %35 = fmul float %34, %22, !dbg !867
    #dbg_value(float %35, !821, !DIExpression(), !827)
  %36 = fmul float %34, %33, !dbg !868
    #dbg_value(float %36, !822, !DIExpression(), !827)
  %37 = load float, ptr %3, align 4, !dbg !869
  %38 = fmul float %34, %37, !dbg !870
  store float %38, ptr %3, align 4, !dbg !871
  %39 = fsub float 1.000000e+00, %35, !dbg !872
  %40 = fsub float %39, %36, !dbg !873
    #dbg_value(float %40, !824, !DIExpression(), !827)
  %41 = load float, ptr %1, align 16, !dbg !874
  %42 = fmul float %40, %41, !dbg !875
  %43 = load float, ptr %11, align 16, !dbg !876
  %44 = fmul float %35, %43, !dbg !877
  %45 = fadd float %42, %44, !dbg !878
  %46 = load float, ptr %12, align 16, !dbg !879
  %47 = fmul float %36, %46, !dbg !880
  %48 = fadd float %45, %47, !dbg !881
  store float %48, ptr %2, align 16, !dbg !882
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !883
  %50 = load float, ptr %49, align 4, !dbg !883
  %51 = fmul float %40, %50, !dbg !884
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !885
  %53 = load float, ptr %52, align 4, !dbg !885
  %54 = fmul float %35, %53, !dbg !886
  %55 = fadd float %51, %54, !dbg !887
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !888
  %57 = load float, ptr %56, align 4, !dbg !888
  %58 = fmul float %36, %57, !dbg !889
  %59 = fadd float %55, %58, !dbg !890
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !891
  store float %59, ptr %60, align 4, !dbg !892
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !893
  %62 = load float, ptr %61, align 8, !dbg !893
  %63 = fmul float %40, %62, !dbg !894
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !895
  %65 = load float, ptr %64, align 8, !dbg !895
  %66 = fmul float %35, %65, !dbg !896
  %67 = fadd float %63, %66, !dbg !897
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !898
  %69 = load float, ptr %68, align 8, !dbg !898
  %70 = fmul float %36, %69, !dbg !899
  %71 = fadd float %67, %70, !dbg !900
  %72 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !901
  store float %71, ptr %72, align 8, !dbg !902
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !903
  store float 1.000000e+00, ptr %73, align 4, !dbg !904
  br label %74, !dbg !905

74:                                               ; preds = %26, %21, %16, %4, %32
  %75 = phi i32 [ 1, %32 ], [ 0, %4 ], [ 0, %16 ], [ 0, %26 ], [ 0, %21 ], !dbg !827
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !906
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !906
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !906
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !906
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !906
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !906
  ret i32 %75, !dbg !907
}

; Function Attrs: noimplicitfloat
declare !dbg !908 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_ContactObb(ptr noundef %0, ptr noundef %1, ptr noundef captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #2 !dbg !909 {
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !960
    #dbg_assign(i1 poison, !933, !DIExpression(), !960, ptr %6, !DIExpression(), !961)
  %7 = alloca %struct.CpVec, align 16, !DIAssignID !962
    #dbg_assign(i1 poison, !934, !DIExpression(), !962, ptr %7, !DIExpression(), !961)
  %8 = alloca %struct.CpVec, align 16, !DIAssignID !963
    #dbg_assign(i1 poison, !935, !DIExpression(), !963, ptr %8, !DIExpression(), !961)
    #dbg_value(ptr %0, !928, !DIExpression(), !961)
    #dbg_value(ptr %1, !929, !DIExpression(), !961)
    #dbg_value(ptr %2, !930, !DIExpression(), !961)
    #dbg_value(ptr %3, !931, !DIExpression(), !961)
    #dbg_value(ptr %4, !932, !DIExpression(), !961)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !964
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !965
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !966
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %0, ptr noundef %1) #7, !dbg !967
  %9 = load float, ptr %6, align 16, !dbg !968
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !969
  %11 = load float, ptr %10, align 16, !dbg !970
  %12 = fmul float %9, %11, !dbg !971
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !972
  %14 = load float, ptr %13, align 4, !dbg !972
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !973
  %16 = load float, ptr %15, align 4, !dbg !973
  %17 = fmul float %14, %16, !dbg !974
  %18 = fadd float %12, %17, !dbg !975
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !976
  %20 = load float, ptr %19, align 8, !dbg !976
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !977
  %22 = load float, ptr %21, align 8, !dbg !977
  %23 = fmul float %20, %22, !dbg !978
  %24 = fadd float %18, %23, !dbg !979
  store float %24, ptr %8, align 16, !dbg !980, !DIAssignID !981
    #dbg_assign(float %24, !935, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !981, ptr %8, !DIExpression(), !961)
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !982
  %26 = load float, ptr %25, align 16, !dbg !983
  %27 = fmul float %9, %26, !dbg !984
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !985
  %29 = load float, ptr %28, align 4, !dbg !985
  %30 = fmul float %14, %29, !dbg !986
  %31 = fadd float %27, %30, !dbg !987
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !988
  %33 = load float, ptr %32, align 8, !dbg !988
  %34 = fmul float %20, %33, !dbg !989
  %35 = fadd float %31, %34, !dbg !990
  %36 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !991
  store float %35, ptr %36, align 4, !dbg !992, !DIAssignID !993
    #dbg_assign(float %35, !935, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !993, ptr %36, !DIExpression(), !961)
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !994
  %38 = load float, ptr %37, align 16, !dbg !995
  %39 = fmul float %9, %38, !dbg !996
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !997
  %41 = load float, ptr %40, align 4, !dbg !997
  %42 = fmul float %14, %41, !dbg !998
  %43 = fadd float %39, %42, !dbg !999
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !1000
  %45 = load float, ptr %44, align 8, !dbg !1000
  %46 = fmul float %20, %45, !dbg !1001
  %47 = fadd float %43, %46, !dbg !1002
  %48 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1003
  store float %47, ptr %48, align 8, !dbg !1004, !DIAssignID !1005
    #dbg_assign(float %47, !935, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1005, ptr %48, !DIExpression(), !961)
    #dbg_value(float 1.000000e+00, !939, !DIExpression(), !961)
    #dbg_value(float 1.000000e+00, !938, !DIExpression(), !961)
    #dbg_value(float 1.000000e+00, !937, !DIExpression(), !961)
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %8) #7, !dbg !1006
  %49 = load float, ptr %7, align 16, !dbg !1007
  %50 = fcmp olt float %49, 0.000000e+00, !dbg !1009
  %51 = fneg float %49, !dbg !1010
  %52 = select i1 %50, float %51, float %49, !dbg !1010
  %53 = select i1 %50, float -1.000000e+00, float 1.000000e+00, !dbg !1010
    #dbg_value(float %53, !937, !DIExpression(), !961)
  %54 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1011
  %55 = load float, ptr %54, align 4, !dbg !1011
  %56 = fcmp olt float %55, 0.000000e+00, !dbg !1013
  %57 = fneg float %55, !dbg !1014
  %58 = select i1 %56, float %57, float %55, !dbg !1014
  %59 = select i1 %56, float -1.000000e+00, float 1.000000e+00, !dbg !1014
    #dbg_value(float %59, !938, !DIExpression(), !961)
  %60 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1015
  %61 = load float, ptr %60, align 8, !dbg !1015
  %62 = fcmp olt float %61, 0.000000e+00, !dbg !1017
  %63 = fneg float %61, !dbg !1018
  %64 = select i1 %62, float %63, float %61, !dbg !1018
  %65 = select i1 %62, float -1.000000e+00, float 1.000000e+00, !dbg !1018
    #dbg_value(float %65, !939, !DIExpression(), !961)
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1019
  %67 = load float, ptr %66, align 16, !dbg !1020
  %68 = fsub float %52, %67, !dbg !1021
  store float %68, ptr %7, align 16, !dbg !1022, !DIAssignID !1023
    #dbg_assign(float %68, !934, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1023, ptr %7, !DIExpression(), !961)
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1024
  %70 = load float, ptr %69, align 4, !dbg !1024
  %71 = fsub float %58, %70, !dbg !1025
  store float %71, ptr %54, align 4, !dbg !1026, !DIAssignID !1027
    #dbg_assign(float %71, !934, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1027, ptr %54, !DIExpression(), !961)
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1028
  %73 = load float, ptr %72, align 8, !dbg !1028
  %74 = fsub float %64, %73, !dbg !1029
  store float %74, ptr %60, align 8, !dbg !1030, !DIAssignID !1031
    #dbg_assign(float %74, !934, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1031, ptr %60, !DIExpression(), !961)
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1032
  %76 = load float, ptr %75, align 16, !dbg !1032
  %77 = fcmp ogt float %68, %76, !dbg !1034
  br i1 %77, label %329, label %78, !dbg !1035

78:                                               ; preds = %5
  %79 = fcmp ogt float %71, %76, !dbg !1036
  %80 = fcmp ogt float %74, %76
  %81 = select i1 %79, i1 true, i1 %80, !dbg !1037
  br i1 %81, label %329, label %82, !dbg !1037

82:                                               ; preds = %78
  %83 = fcmp olt float %68, 0.000000e+00, !dbg !1038
  %84 = fcmp olt float %71, 0.000000e+00, !dbg !1039
  br i1 %83, label %85, label %158, !dbg !1040

85:                                               ; preds = %82
  br i1 %84, label %86, label %99, !dbg !1041

86:                                               ; preds = %85
  %87 = load float, ptr %37, align 16, !dbg !1042
  %88 = fmul float %65, %87, !dbg !1044
  store float %88, ptr %2, align 16, !dbg !1045
  %89 = load float, ptr %37, align 16, !dbg !1046
  %90 = fmul float %65, %89, !dbg !1047
  %91 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1048
  store float %90, ptr %91, align 4, !dbg !1049
  %92 = load float, ptr %37, align 16, !dbg !1050
  %93 = fmul float %65, %92, !dbg !1051
  %94 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1052
  store float %93, ptr %94, align 8, !dbg !1053
  %95 = load float, ptr %0, align 16, !dbg !1054
  %96 = load float, ptr %75, align 16, !dbg !1055
  %97 = fmul float %88, %96, !dbg !1056
  %98 = fsub float %95, %97, !dbg !1057
  store float %98, ptr %3, align 16, !dbg !1058
  br label %309, !dbg !1059

99:                                               ; preds = %85
  %100 = fcmp olt float %74, 0.000000e+00, !dbg !1060
  br i1 %100, label %101, label %114, !dbg !1061

101:                                              ; preds = %99
  %102 = load float, ptr %25, align 16, !dbg !1062
  %103 = fmul float %65, %102, !dbg !1064
  store float %103, ptr %2, align 16, !dbg !1065
  %104 = load float, ptr %25, align 16, !dbg !1066
  %105 = fmul float %65, %104, !dbg !1067
  %106 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1068
  store float %105, ptr %106, align 4, !dbg !1069
  %107 = load float, ptr %25, align 16, !dbg !1070
  %108 = fmul float %65, %107, !dbg !1071
  %109 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1072
  store float %108, ptr %109, align 8, !dbg !1073
  %110 = load float, ptr %0, align 16, !dbg !1074
  %111 = load float, ptr %75, align 16, !dbg !1075
  %112 = fmul float %103, %111, !dbg !1076
  %113 = fsub float %110, %112, !dbg !1077
  store float %113, ptr %3, align 16, !dbg !1078
  br label %309, !dbg !1079

114:                                              ; preds = %99
  %115 = fmul float %71, %71, !dbg !1080
  %116 = fmul float %74, %74, !dbg !1081
  %117 = fadd float %115, %116, !dbg !1082
    #dbg_value(float %117, !940, !DIExpression(), !1083)
  %118 = fmul float %76, %76, !dbg !1084
  %119 = fcmp ugt float %117, %118, !dbg !1086
  br i1 %119, label %329, label %120, !dbg !1087

120:                                              ; preds = %114
  %121 = call float @Port_sqrtf(float noundef %117) #7, !dbg !1088
    #dbg_value(float %121, !946, !DIExpression(), !1083)
    #dbg_value(float 0.000000e+00, !936, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !961)
  %122 = load float, ptr %54, align 4, !dbg !1090
  %123 = fmul float %59, %122, !dbg !1091
  %124 = fdiv float %123, %121, !dbg !1092
    #dbg_value(float %124, !936, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !961)
  %125 = load float, ptr %60, align 8, !dbg !1093
  %126 = fmul float %65, %125, !dbg !1094
  %127 = fdiv float %126, %121, !dbg !1095
    #dbg_value(float %127, !936, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !961)
  %128 = load float, ptr %10, align 16, !dbg !1096
  %129 = fmul float %128, 0.000000e+00, !dbg !1097
  %130 = load float, ptr %25, align 16, !dbg !1098
  %131 = fmul float %124, %130, !dbg !1099
  %132 = fadd float %129, %131, !dbg !1100
  %133 = load float, ptr %37, align 16, !dbg !1101
  %134 = fmul float %127, %133, !dbg !1102
  %135 = fadd float %132, %134, !dbg !1103
  store float %135, ptr %2, align 16, !dbg !1104
  %136 = load float, ptr %15, align 4, !dbg !1105
  %137 = fmul float %136, 0.000000e+00, !dbg !1106
  %138 = load float, ptr %28, align 4, !dbg !1107
  %139 = fmul float %124, %138, !dbg !1108
  %140 = fadd float %137, %139, !dbg !1109
  %141 = load float, ptr %40, align 4, !dbg !1110
  %142 = fmul float %127, %141, !dbg !1111
  %143 = fadd float %140, %142, !dbg !1112
  %144 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1113
  store float %143, ptr %144, align 4, !dbg !1114
  %145 = load float, ptr %21, align 8, !dbg !1115
  %146 = fmul float %145, 0.000000e+00, !dbg !1116
  %147 = load float, ptr %32, align 8, !dbg !1117
  %148 = fmul float %124, %147, !dbg !1118
  %149 = fadd float %146, %148, !dbg !1119
  %150 = load float, ptr %44, align 8, !dbg !1120
  %151 = fmul float %127, %150, !dbg !1121
  %152 = fadd float %149, %151, !dbg !1122
  %153 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1123
  store float %152, ptr %153, align 8, !dbg !1124
  %154 = load float, ptr %0, align 16, !dbg !1125
  %155 = load float, ptr %75, align 16, !dbg !1126
  %156 = fmul float %135, %155, !dbg !1127
  %157 = fsub float %154, %156, !dbg !1128
  store float %157, ptr %3, align 16, !dbg !1129
  br label %309

158:                                              ; preds = %82
  %159 = fcmp olt float %74, 0.000000e+00, !dbg !1130
  br i1 %84, label %160, label %218, !dbg !1131

160:                                              ; preds = %158
  br i1 %159, label %161, label %174, !dbg !1132

161:                                              ; preds = %160
  %162 = load float, ptr %10, align 16, !dbg !1133
  %163 = fmul float %53, %162, !dbg !1135
  store float %163, ptr %2, align 16, !dbg !1136
  %164 = load float, ptr %15, align 4, !dbg !1137
  %165 = fmul float %53, %164, !dbg !1138
  %166 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1139
  store float %165, ptr %166, align 4, !dbg !1140
  %167 = load float, ptr %21, align 8, !dbg !1141
  %168 = fmul float %53, %167, !dbg !1142
  %169 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1143
  store float %168, ptr %169, align 8, !dbg !1144
  %170 = load float, ptr %0, align 16, !dbg !1145
  %171 = load float, ptr %75, align 16, !dbg !1146
  %172 = fmul float %163, %171, !dbg !1147
  %173 = fsub float %170, %172, !dbg !1148
  store float %173, ptr %3, align 16, !dbg !1149
  br label %309, !dbg !1150

174:                                              ; preds = %160
  %175 = fmul float %68, %68, !dbg !1151
  %176 = fmul float %74, %74, !dbg !1152
  %177 = fadd float %175, %176, !dbg !1153
    #dbg_value(float %177, !947, !DIExpression(), !1154)
  %178 = fmul float %76, %76, !dbg !1155
  %179 = fcmp ugt float %177, %178, !dbg !1157
  br i1 %179, label %329, label %180, !dbg !1158

180:                                              ; preds = %174
  %181 = call float @Port_sqrtf(float noundef %177) #7, !dbg !1159
    #dbg_value(float %181, !952, !DIExpression(), !1154)
    #dbg_value(float 0.000000e+00, !936, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !961)
  %182 = load float, ptr %7, align 16, !dbg !1161
  %183 = fmul float %53, %182, !dbg !1162
  %184 = fdiv float %183, %181, !dbg !1163
    #dbg_value(float %184, !936, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !961)
  %185 = load float, ptr %60, align 8, !dbg !1164
  %186 = fmul float %65, %185, !dbg !1165
  %187 = fdiv float %186, %181, !dbg !1166
    #dbg_value(float %187, !936, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !961)
  %188 = load float, ptr %10, align 16, !dbg !1167
  %189 = fmul float %184, %188, !dbg !1168
  %190 = load float, ptr %25, align 16, !dbg !1169
  %191 = fmul float %190, 0.000000e+00, !dbg !1170
  %192 = fadd float %189, %191, !dbg !1171
  %193 = load float, ptr %37, align 16, !dbg !1172
  %194 = fmul float %187, %193, !dbg !1173
  %195 = fadd float %192, %194, !dbg !1174
  store float %195, ptr %2, align 16, !dbg !1175
  %196 = load float, ptr %15, align 4, !dbg !1176
  %197 = fmul float %184, %196, !dbg !1177
  %198 = load float, ptr %28, align 4, !dbg !1178
  %199 = fmul float %198, 0.000000e+00, !dbg !1179
  %200 = fadd float %197, %199, !dbg !1180
  %201 = load float, ptr %40, align 4, !dbg !1181
  %202 = fmul float %187, %201, !dbg !1182
  %203 = fadd float %200, %202, !dbg !1183
  %204 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1184
  store float %203, ptr %204, align 4, !dbg !1185
  %205 = load float, ptr %21, align 8, !dbg !1186
  %206 = fmul float %184, %205, !dbg !1187
  %207 = load float, ptr %32, align 8, !dbg !1188
  %208 = fmul float %207, 0.000000e+00, !dbg !1189
  %209 = fadd float %206, %208, !dbg !1190
  %210 = load float, ptr %44, align 8, !dbg !1191
  %211 = fmul float %187, %210, !dbg !1192
  %212 = fadd float %209, %211, !dbg !1193
  %213 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1194
  store float %212, ptr %213, align 8, !dbg !1195
  %214 = load float, ptr %0, align 16, !dbg !1196
  %215 = load float, ptr %75, align 16, !dbg !1197
  %216 = fmul float %195, %215, !dbg !1198
  %217 = fsub float %214, %216, !dbg !1199
  store float %217, ptr %3, align 16, !dbg !1200
  br label %309

218:                                              ; preds = %158
  %219 = fmul float %68, %68, !dbg !1201
  %220 = fmul float %71, %71, !dbg !1201
  %221 = fadd float %219, %220, !dbg !1201
  br i1 %159, label %222, label %263, !dbg !1202

222:                                              ; preds = %218
    #dbg_value(float %221, !953, !DIExpression(), !1203)
  %223 = fmul float %76, %76, !dbg !1204
  %224 = fcmp ugt float %221, %223, !dbg !1206
  br i1 %224, label %329, label %225, !dbg !1207

225:                                              ; preds = %222
  %226 = call float @Port_sqrtf(float noundef %221) #7, !dbg !1208
    #dbg_value(float %226, !956, !DIExpression(), !1203)
    #dbg_value(float 0.000000e+00, !936, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !961)
  %227 = load float, ptr %7, align 16, !dbg !1210
  %228 = fmul float %53, %227, !dbg !1211
  %229 = fdiv float %228, %226, !dbg !1212
    #dbg_value(float %229, !936, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !961)
  %230 = load float, ptr %54, align 4, !dbg !1213
  %231 = fmul float %59, %230, !dbg !1214
  %232 = fdiv float %231, %226, !dbg !1215
    #dbg_value(float %232, !936, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !961)
  %233 = load float, ptr %10, align 16, !dbg !1216
  %234 = fmul float %229, %233, !dbg !1217
  %235 = load float, ptr %25, align 16, !dbg !1218
  %236 = fmul float %232, %235, !dbg !1219
  %237 = fadd float %234, %236, !dbg !1220
  %238 = load float, ptr %37, align 16, !dbg !1221
  %239 = fmul float %238, 0.000000e+00, !dbg !1222
  %240 = fadd float %237, %239, !dbg !1223
  store float %240, ptr %2, align 16, !dbg !1224
  %241 = load float, ptr %15, align 4, !dbg !1225
  %242 = fmul float %229, %241, !dbg !1226
  %243 = load float, ptr %28, align 4, !dbg !1227
  %244 = fmul float %232, %243, !dbg !1228
  %245 = fadd float %242, %244, !dbg !1229
  %246 = load float, ptr %40, align 4, !dbg !1230
  %247 = fmul float %246, 0.000000e+00, !dbg !1231
  %248 = fadd float %245, %247, !dbg !1232
  %249 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1233
  store float %248, ptr %249, align 4, !dbg !1234
  %250 = load float, ptr %21, align 8, !dbg !1235
  %251 = fmul float %229, %250, !dbg !1236
  %252 = load float, ptr %32, align 8, !dbg !1237
  %253 = fmul float %232, %252, !dbg !1238
  %254 = fadd float %251, %253, !dbg !1239
  %255 = load float, ptr %44, align 8, !dbg !1240
  %256 = fmul float %255, 0.000000e+00, !dbg !1241
  %257 = fadd float %254, %256, !dbg !1242
  %258 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1243
  store float %257, ptr %258, align 8, !dbg !1244
  %259 = load float, ptr %0, align 16, !dbg !1245
  %260 = load float, ptr %75, align 16, !dbg !1246
  %261 = fmul float %240, %260, !dbg !1247
  %262 = fsub float %259, %261, !dbg !1248
  store float %262, ptr %3, align 16, !dbg !1249
  br label %309

263:                                              ; preds = %218
  %264 = fmul float %74, %74, !dbg !1250
  %265 = fadd float %221, %264, !dbg !1251
    #dbg_value(float %265, !957, !DIExpression(), !1252)
  %266 = fmul float %76, %76, !dbg !1253
  %267 = fcmp ugt float %265, %266, !dbg !1255
  br i1 %267, label %329, label %268, !dbg !1256

268:                                              ; preds = %263
  %269 = call float @Port_sqrtf(float noundef %265) #7, !dbg !1257
    #dbg_value(float %269, !959, !DIExpression(), !1252)
  %270 = load float, ptr %7, align 16, !dbg !1259
  %271 = fmul float %53, %270, !dbg !1260
  %272 = fdiv float %271, %269, !dbg !1261
    #dbg_value(float %272, !936, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !961)
  %273 = load float, ptr %54, align 4, !dbg !1262
  %274 = fmul float %59, %273, !dbg !1263
  %275 = fdiv float %274, %269, !dbg !1264
    #dbg_value(float %275, !936, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !961)
  %276 = load float, ptr %60, align 8, !dbg !1265
  %277 = fmul float %65, %276, !dbg !1266
  %278 = fdiv float %277, %269, !dbg !1267
    #dbg_value(float %278, !936, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !961)
  %279 = load float, ptr %10, align 16, !dbg !1268
  %280 = fmul float %272, %279, !dbg !1269
  %281 = load float, ptr %25, align 16, !dbg !1270
  %282 = fmul float %275, %281, !dbg !1271
  %283 = fadd float %280, %282, !dbg !1272
  %284 = load float, ptr %37, align 16, !dbg !1273
  %285 = fmul float %278, %284, !dbg !1274
  %286 = fadd float %283, %285, !dbg !1275
  store float %286, ptr %2, align 16, !dbg !1276
  %287 = load float, ptr %15, align 4, !dbg !1277
  %288 = fmul float %272, %287, !dbg !1278
  %289 = load float, ptr %28, align 4, !dbg !1279
  %290 = fmul float %275, %289, !dbg !1280
  %291 = fadd float %288, %290, !dbg !1281
  %292 = load float, ptr %40, align 4, !dbg !1282
  %293 = fmul float %278, %292, !dbg !1283
  %294 = fadd float %291, %293, !dbg !1284
  %295 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1285
  store float %294, ptr %295, align 4, !dbg !1286
  %296 = load float, ptr %21, align 8, !dbg !1287
  %297 = fmul float %272, %296, !dbg !1288
  %298 = load float, ptr %32, align 8, !dbg !1289
  %299 = fmul float %275, %298, !dbg !1290
  %300 = fadd float %297, %299, !dbg !1291
  %301 = load float, ptr %44, align 8, !dbg !1292
  %302 = fmul float %278, %301, !dbg !1293
  %303 = fadd float %300, %302, !dbg !1294
  %304 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1295
  store float %303, ptr %304, align 8, !dbg !1296
  %305 = load float, ptr %0, align 16, !dbg !1297
  %306 = load float, ptr %75, align 16, !dbg !1298
  %307 = fmul float %286, %306, !dbg !1299
  %308 = fsub float %305, %307, !dbg !1300
  store float %308, ptr %3, align 16, !dbg !1301
  br label %309

309:                                              ; preds = %86, %101, %161, %120, %180, %225, %268
  %310 = phi ptr [ %91, %86 ], [ %106, %101 ], [ %166, %161 ], [ %144, %120 ], [ %204, %180 ], [ %249, %225 ], [ %295, %268 ]
  %311 = phi ptr [ %94, %86 ], [ %109, %101 ], [ %169, %161 ], [ %153, %120 ], [ %213, %180 ], [ %258, %225 ], [ %304, %268 ]
  %312 = phi float [ %74, %86 ], [ %71, %101 ], [ %68, %161 ], [ %121, %120 ], [ %181, %180 ], [ %226, %225 ], [ %269, %268 ]
  %313 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1039
  %314 = load float, ptr %313, align 4, !dbg !1039
  %315 = load float, ptr %310, align 4, !dbg !1039
  %316 = load float, ptr %75, align 16, !dbg !1039
  %317 = fmul float %315, %316, !dbg !1039
  %318 = fsub float %314, %317, !dbg !1039
  %319 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1039
  store float %318, ptr %319, align 4, !dbg !1039
  %320 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1039
  %321 = load float, ptr %320, align 8, !dbg !1039
  %322 = load float, ptr %311, align 8, !dbg !1039
  %323 = load float, ptr %75, align 16, !dbg !1039
  %324 = fmul float %322, %323, !dbg !1039
  %325 = fsub float %321, %324, !dbg !1039
  %326 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1039
  store float %325, ptr %326, align 8, !dbg !1039
  %327 = load float, ptr %75, align 16, !dbg !1039
  %328 = fsub float %327, %312, !dbg !1039
  store float %328, ptr %4, align 4, !dbg !1039
  br label %329, !dbg !1302

329:                                              ; preds = %309, %114, %174, %222, %263, %5, %78
  %330 = phi i32 [ 0, %174 ], [ 0, %114 ], [ 0, %78 ], [ 0, %5 ], [ 0, %263 ], [ 0, %222 ], [ 1, %309 ], !dbg !961
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1302
  ret i32 %330, !dbg !1303
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_TestObb(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !1304 {
  %3 = alloca %struct.CpVec, align 16, !DIAssignID !1313
    #dbg_assign(i1 poison, !1310, !DIExpression(), !1313, ptr %3, !DIExpression(), !1314)
  %4 = alloca %struct.CpVec, align 16, !DIAssignID !1315
    #dbg_assign(i1 poison, !1311, !DIExpression(), !1315, ptr %4, !DIExpression(), !1314)
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !1316
    #dbg_assign(i1 poison, !1312, !DIExpression(), !1316, ptr %5, !DIExpression(), !1314)
    #dbg_value(ptr %0, !1308, !DIExpression(), !1314)
    #dbg_value(ptr %1, !1309, !DIExpression(), !1314)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1317
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1318
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1319
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %0, ptr noundef %1) #7, !dbg !1320
  %6 = load float, ptr %3, align 16, !dbg !1321
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1322
  %8 = load float, ptr %7, align 16, !dbg !1323
  %9 = fmul float %6, %8, !dbg !1324
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1325
  %11 = load float, ptr %10, align 4, !dbg !1325
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !1326
  %13 = load float, ptr %12, align 4, !dbg !1326
  %14 = fmul float %11, %13, !dbg !1327
  %15 = fadd float %9, %14, !dbg !1328
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1329
  %17 = load float, ptr %16, align 8, !dbg !1329
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !1330
  %19 = load float, ptr %18, align 8, !dbg !1330
  %20 = fmul float %17, %19, !dbg !1331
  %21 = fadd float %15, %20, !dbg !1332
  store float %21, ptr %5, align 16, !dbg !1333, !DIAssignID !1334
    #dbg_assign(float %21, !1312, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1334, ptr %5, !DIExpression(), !1314)
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !1335
  %23 = load float, ptr %22, align 16, !dbg !1336
  %24 = fmul float %6, %23, !dbg !1337
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !1338
  %26 = load float, ptr %25, align 4, !dbg !1338
  %27 = fmul float %11, %26, !dbg !1339
  %28 = fadd float %24, %27, !dbg !1340
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !1341
  %30 = load float, ptr %29, align 8, !dbg !1341
  %31 = fmul float %17, %30, !dbg !1342
  %32 = fadd float %28, %31, !dbg !1343
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1344
  store float %32, ptr %33, align 4, !dbg !1345, !DIAssignID !1346
    #dbg_assign(float %32, !1312, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1346, ptr %33, !DIExpression(), !1314)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !1347
  %35 = load float, ptr %34, align 16, !dbg !1348
  %36 = fmul float %6, %35, !dbg !1349
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !1350
  %38 = load float, ptr %37, align 4, !dbg !1350
  %39 = fmul float %11, %38, !dbg !1351
  %40 = fadd float %36, %39, !dbg !1352
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !1353
  %42 = load float, ptr %41, align 8, !dbg !1353
  %43 = fmul float %17, %42, !dbg !1354
  %44 = fadd float %40, %43, !dbg !1355
  %45 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1356
  store float %44, ptr %45, align 8, !dbg !1357, !DIAssignID !1358
    #dbg_assign(float %44, !1312, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1358, ptr %45, !DIExpression(), !1314)
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #7, !dbg !1359
  %46 = load float, ptr %4, align 16, !dbg !1360
  %47 = fcmp olt float %46, 0.000000e+00, !dbg !1362
  %48 = fneg float %46, !dbg !1363
  %49 = select i1 %47, float %48, float %46, !dbg !1363
  %50 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1364
  %51 = load float, ptr %50, align 4, !dbg !1364
  %52 = fcmp olt float %51, 0.000000e+00, !dbg !1366
  %53 = fneg float %51, !dbg !1367
  %54 = select i1 %52, float %53, float %51, !dbg !1367
  %55 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1368
  %56 = load float, ptr %55, align 8, !dbg !1368
  %57 = fcmp olt float %56, 0.000000e+00, !dbg !1370
  %58 = fneg float %56, !dbg !1371
  %59 = select i1 %57, float %58, float %56, !dbg !1371
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1372
  %61 = load float, ptr %60, align 16, !dbg !1373
  %62 = fsub float %49, %61, !dbg !1374
    #dbg_assign(float %62, !1311, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1375, ptr %4, !DIExpression(), !1314)
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1376
  %64 = load float, ptr %63, align 4, !dbg !1376
  %65 = fsub float %54, %64, !dbg !1377
    #dbg_assign(float %65, !1311, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1378, ptr %50, !DIExpression(), !1314)
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1379
  %67 = load float, ptr %66, align 8, !dbg !1379
  %68 = fsub float %59, %67, !dbg !1380
    #dbg_assign(float %68, !1311, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1381, ptr %55, !DIExpression(), !1314)
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1382
  %70 = load float, ptr %69, align 16, !dbg !1382
  %71 = fcmp ogt float %62, %70, !dbg !1384
  br i1 %71, label %109, label %72, !dbg !1385

72:                                               ; preds = %2
  %73 = fcmp ogt float %65, %70, !dbg !1386
  %74 = fcmp ogt float %68, %70
  %75 = select i1 %73, i1 true, i1 %74, !dbg !1387
  br i1 %75, label %109, label %76, !dbg !1387

76:                                               ; preds = %72
  %77 = fcmp olt float %62, 0.000000e+00, !dbg !1388
  %78 = fcmp olt float %65, 0.000000e+00, !dbg !1314
  %79 = fcmp olt float %68, 0.000000e+00
  br i1 %77, label %80, label %88, !dbg !1390

80:                                               ; preds = %76
  %81 = select i1 %78, i1 true, i1 %79, !dbg !1391
  br i1 %81, label %109, label %82, !dbg !1391

82:                                               ; preds = %80
  %83 = fmul float %65, %65, !dbg !1394
  %84 = fmul float %68, %68, !dbg !1395
  %85 = fadd float %83, %84, !dbg !1396
  %86 = fmul float %70, %70, !dbg !1397
  %87 = fcmp ole float %85, %86, !dbg !1398
  br label %109, !dbg !1399

88:                                               ; preds = %76
  br i1 %78, label %89, label %96, !dbg !1400

89:                                               ; preds = %88
  br i1 %79, label %109, label %90, !dbg !1402

90:                                               ; preds = %89
  %91 = fmul float %62, %62, !dbg !1405
  %92 = fmul float %68, %68, !dbg !1406
  %93 = fadd float %91, %92, !dbg !1407
  %94 = fmul float %70, %70, !dbg !1408
  %95 = fcmp ole float %93, %94, !dbg !1409
  br label %109, !dbg !1410

96:                                               ; preds = %88
  %97 = fmul float %62, %62, !dbg !1411
  %98 = fmul float %65, %65, !dbg !1411
  %99 = fadd float %97, %98, !dbg !1411
  br i1 %79, label %100, label %103, !dbg !1413

100:                                              ; preds = %96
  %101 = fmul float %70, %70, !dbg !1414
  %102 = fcmp ugt float %99, %101, !dbg !1417
  br i1 %102, label %108, label %109, !dbg !1418

103:                                              ; preds = %96
  %104 = fmul float %68, %68, !dbg !1419
  %105 = fadd float %99, %104, !dbg !1421
  %106 = fmul float %70, %70, !dbg !1422
  %107 = fcmp ugt float %105, %106, !dbg !1423
  br i1 %107, label %108, label %109, !dbg !1424

108:                                              ; preds = %103, %100
  br label %109, !dbg !1425

109:                                              ; preds = %103, %100, %89, %80, %2, %72, %108, %90, %82
  %110 = phi i1 [ true, %100 ], [ false, %2 ], [ true, %80 ], [ %87, %82 ], [ true, %103 ], [ %95, %90 ], [ true, %89 ], [ false, %108 ], [ false, %72 ]
  %111 = zext i1 %110 to i32, !dbg !1314
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1426
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1426
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1426
  ret i32 %111, !dbg !1427
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_TestRay(ptr noundef %0, ptr noundef %1, ptr noundef captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #2 !dbg !1428 {
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !1446
    #dbg_assign(i1 poison, !1442, !DIExpression(), !1446, ptr %5, !DIExpression(), !1447)
    #dbg_value(ptr %0, !1438, !DIExpression(), !1447)
    #dbg_value(ptr %1, !1439, !DIExpression(), !1447)
    #dbg_value(ptr %2, !1440, !DIExpression(), !1447)
    #dbg_value(ptr %3, !1441, !DIExpression(), !1447)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1448
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef %0) #7, !dbg !1449
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1450
  %7 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !1451
    #dbg_value(float %7, !1443, !DIExpression(), !1447)
  %8 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #7, !dbg !1452
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1453
  %10 = load float, ptr %9, align 16, !dbg !1453
  %11 = fmul float %10, %10, !dbg !1454
  %12 = fsub float %8, %11, !dbg !1455
    #dbg_value(float %12, !1444, !DIExpression(), !1447)
  %13 = fcmp ogt float %12, 0.000000e+00, !dbg !1456
  %14 = fcmp ogt float %7, 0.000000e+00
  %15 = select i1 %13, i1 %14, i1 false, !dbg !1458
  br i1 %15, label %47, label %16, !dbg !1458

16:                                               ; preds = %4
  %17 = fmul float %7, %7, !dbg !1459
  %18 = fsub float %17, %12, !dbg !1460
    #dbg_value(float %18, !1445, !DIExpression(), !1447)
  %19 = fcmp olt float %18, 0.000000e+00, !dbg !1461
  br i1 %19, label %47, label %20, !dbg !1463

20:                                               ; preds = %16
  %21 = fneg float %7, !dbg !1464
  %22 = call float @Port_sqrtf(float noundef %18) #7, !dbg !1465
  %23 = fsub float %21, %22, !dbg !1466
  %24 = fcmp olt float %23, 0.000000e+00, !dbg !1467
  %25 = select i1 %24, float 0.000000e+00, float %23, !dbg !1469
  store float %25, ptr %2, align 4, !dbg !1447
  %26 = load float, ptr %1, align 16, !dbg !1470
  %27 = load float, ptr %6, align 16, !dbg !1471
  %28 = fmul float %25, %27, !dbg !1472
  %29 = fadd float %26, %28, !dbg !1473
  store float %29, ptr %3, align 16, !dbg !1474
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1475
  %31 = load float, ptr %30, align 4, !dbg !1475
  %32 = load float, ptr %2, align 4, !dbg !1476
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1477
  %34 = load float, ptr %33, align 4, !dbg !1477
  %35 = fmul float %32, %34, !dbg !1478
  %36 = fadd float %31, %35, !dbg !1479
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1480
  store float %36, ptr %37, align 4, !dbg !1481
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1482
  %39 = load float, ptr %38, align 8, !dbg !1482
  %40 = load float, ptr %2, align 4, !dbg !1483
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1484
  %42 = load float, ptr %41, align 8, !dbg !1484
  %43 = fmul float %40, %42, !dbg !1485
  %44 = fadd float %39, %43, !dbg !1486
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1487
  store float %44, ptr %45, align 8, !dbg !1488
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1489
  store float 1.000000e+00, ptr %46, align 4, !dbg !1490
  br label %47, !dbg !1491

47:                                               ; preds = %16, %4, %20
  %48 = phi i32 [ 1, %20 ], [ 0, %4 ], [ 0, %16 ], !dbg !1447
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1492
  ret i32 %48, !dbg !1493
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_TestSphere(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !1494 {
  %3 = alloca %struct.CpVec, align 16, !DIAssignID !1502
    #dbg_assign(i1 poison, !1500, !DIExpression(), !1502, ptr %3, !DIExpression(), !1503)
    #dbg_value(ptr %0, !1498, !DIExpression(), !1503)
    #dbg_value(ptr %1, !1499, !DIExpression(), !1503)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1504
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1505
  %5 = load float, ptr %4, align 16, !dbg !1505
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1506
  %7 = load float, ptr %6, align 16, !dbg !1506
  %8 = fadd float %5, %7, !dbg !1507
    #dbg_value(float %8, !1501, !DIExpression(), !1503)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %0, ptr noundef %1) #7, !dbg !1508
  %9 = call float @Vec3_LengthSq(ptr noundef nonnull %3) #7, !dbg !1509
  %10 = fmul float %8, %8, !dbg !1511
  %11 = fcmp ole float %9, %10, !dbg !1512
  %12 = zext i1 %11 to i32, !dbg !1503
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1513
  ret i32 %12, !dbg !1514
}

; Function Attrs: noimplicitfloat
declare !dbg !1515 dso_local float @Vec3_LengthSq(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_ContactSphere(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef writeonly captures(none) %3, ptr noundef captures(none) %4) local_unnamed_addr #2 !dbg !1518 {
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !1530
    #dbg_assign(i1 poison, !1527, !DIExpression(), !1530, ptr %6, !DIExpression(), !1531)
    #dbg_value(ptr %0, !1522, !DIExpression(), !1531)
    #dbg_value(ptr %1, !1523, !DIExpression(), !1531)
    #dbg_value(ptr %2, !1524, !DIExpression(), !1531)
    #dbg_value(ptr %3, !1525, !DIExpression(), !1531)
    #dbg_value(ptr %4, !1526, !DIExpression(), !1531)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !1532
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1533
  %8 = load float, ptr %7, align 16, !dbg !1533
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1534
  %10 = load float, ptr %9, align 16, !dbg !1534
  %11 = fadd float %8, %10, !dbg !1535
    #dbg_value(float %11, !1528, !DIExpression(), !1531)
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %0, ptr noundef %1) #7, !dbg !1536
  %12 = call float @Vec3_LengthSq(ptr noundef nonnull %6) #7, !dbg !1537
    #dbg_value(float %12, !1529, !DIExpression(), !1531)
  %13 = fmul float %11, %11, !dbg !1538
  %14 = fcmp ugt float %12, %13, !dbg !1540
  br i1 %14, label %55, label %15, !dbg !1541

15:                                               ; preds = %5
  %16 = call float @Port_sqrtf(float noundef %12) #7, !dbg !1542
    #dbg_value(float %16, !1529, !DIExpression(), !1531)
  %17 = fsub float %11, %16, !dbg !1543
  store float %17, ptr %4, align 4, !dbg !1544
  %18 = load float, ptr %6, align 16, !dbg !1545
  %19 = fdiv float %18, %16, !dbg !1546
  store float %19, ptr %2, align 16, !dbg !1547
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1548
  %21 = load float, ptr %20, align 4, !dbg !1548
  %22 = fdiv float %21, %16, !dbg !1549
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1550
  store float %22, ptr %23, align 4, !dbg !1551
  %24 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1552
  %25 = load float, ptr %24, align 8, !dbg !1552
  %26 = fdiv float %25, %16, !dbg !1553
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1554
  store float %26, ptr %27, align 8, !dbg !1555
  %28 = load float, ptr %0, align 16, !dbg !1556
  %29 = load float, ptr %9, align 16, !dbg !1557
  %30 = load float, ptr %4, align 4, !dbg !1558
  %31 = fmul float %30, 5.000000e-01, !dbg !1559
  %32 = fsub float %29, %31, !dbg !1560
  %33 = fmul float %19, %32, !dbg !1561
  %34 = fadd float %28, %33, !dbg !1562
  store float %34, ptr %3, align 16, !dbg !1563
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1564
  %36 = load float, ptr %35, align 4, !dbg !1564
  %37 = load float, ptr %23, align 4, !dbg !1565
  %38 = load float, ptr %9, align 16, !dbg !1566
  %39 = load float, ptr %4, align 4, !dbg !1567
  %40 = fmul float %39, 5.000000e-01, !dbg !1568
  %41 = fsub float %38, %40, !dbg !1569
  %42 = fmul float %37, %41, !dbg !1570
  %43 = fadd float %36, %42, !dbg !1571
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1572
  store float %43, ptr %44, align 4, !dbg !1573
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1574
  %46 = load float, ptr %45, align 8, !dbg !1574
  %47 = load float, ptr %27, align 8, !dbg !1575
  %48 = load float, ptr %9, align 16, !dbg !1576
  %49 = load float, ptr %4, align 4, !dbg !1577
  %50 = fmul float %49, 5.000000e-01, !dbg !1578
  %51 = fsub float %48, %50, !dbg !1579
  %52 = fmul float %47, %51, !dbg !1580
  %53 = fadd float %46, %52, !dbg !1581
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1582
  store float %53, ptr %54, align 8, !dbg !1583
  call void @Vec3_Normalize(ptr noundef nonnull %2, ptr noundef nonnull %2) #7, !dbg !1584
  br label %55, !dbg !1585

55:                                               ; preds = %5, %15
  %56 = phi i32 [ 1, %15 ], [ 0, %5 ], !dbg !1531
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1586
  ret i32 %56, !dbg !1587
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_SweepSphere(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #2 !dbg !1588 {
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !1602
    #dbg_assign(i1 poison, !1595, !DIExpression(), !1602, ptr %6, !DIExpression(), !1603)
  %7 = alloca %struct.CpVec, align 16, !DIAssignID !1604
    #dbg_assign(i1 poison, !1596, !DIExpression(), !1604, ptr %7, !DIExpression(), !1603)
    #dbg_value(ptr %0, !1590, !DIExpression(), !1603)
    #dbg_value(ptr %1, !1591, !DIExpression(), !1603)
    #dbg_value(ptr %2, !1592, !DIExpression(), !1603)
    #dbg_value(ptr %3, !1593, !DIExpression(), !1603)
    #dbg_value(ptr %4, !1594, !DIExpression(), !1603)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !1605
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !1606
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %1, ptr noundef %0) #7, !dbg !1607
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef %3, ptr noundef %2) #7, !dbg !1608
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1609
  %9 = load float, ptr %8, align 16, !dbg !1609
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1610
  %11 = load float, ptr %10, align 16, !dbg !1610
  %12 = fadd float %9, %11, !dbg !1611
    #dbg_value(float %12, !1597, !DIExpression(), !1603)
  %13 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %6) #7, !dbg !1612
  %14 = fmul float %12, %12, !dbg !1613
  %15 = fsub float %13, %14, !dbg !1614
    #dbg_value(float %15, !1600, !DIExpression(), !1603)
  %16 = fcmp olt float %15, 0.000000e+00, !dbg !1615
  br i1 %16, label %33, label %17, !dbg !1617

17:                                               ; preds = %5
  %18 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %7) #7, !dbg !1618
    #dbg_value(float %18, !1598, !DIExpression(), !1603)
  %19 = fcmp olt float %18, 0x3879000000000000, !dbg !1619
  br i1 %19, label %35, label %20, !dbg !1621

20:                                               ; preds = %17
  %21 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %6) #7, !dbg !1622
    #dbg_value(float %21, !1599, !DIExpression(), !1603)
  %22 = fcmp ult float %21, 0.000000e+00, !dbg !1623
  br i1 %22, label %23, label %35, !dbg !1625

23:                                               ; preds = %20
  %24 = fmul float %21, %21, !dbg !1626
  %25 = fmul float %15, %18, !dbg !1627
  %26 = fsub float %24, %25, !dbg !1628
    #dbg_value(float %26, !1601, !DIExpression(), !1603)
  %27 = fcmp olt float %26, 0.000000e+00, !dbg !1629
  br i1 %27, label %35, label %28, !dbg !1631

28:                                               ; preds = %23
  %29 = fneg float %21, !dbg !1632
  %30 = call float @Port_sqrtf(float noundef %26) #7, !dbg !1633
  %31 = fsub float %29, %30, !dbg !1634
  %32 = fdiv float %31, %18, !dbg !1635
  br label %33, !dbg !1636

33:                                               ; preds = %5, %28
  %34 = phi float [ %32, %28 ], [ 0.000000e+00, %5 ]
  store float %34, ptr %4, align 4, !dbg !1603
  br label %35, !dbg !1637

35:                                               ; preds = %33, %23, %20, %17
  %36 = phi i32 [ 0, %20 ], [ 0, %23 ], [ 0, %17 ], [ 1, %33 ], !dbg !1603
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !1637
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1637
  ret i32 %36, !dbg !1638
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_SeparateSphere(ptr noundef %0, ptr noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef %4) local_unnamed_addr #2 !dbg !1639 {
    #dbg_value(ptr %0, !1643, !DIExpression(), !1654)
    #dbg_value(ptr %1, !1644, !DIExpression(), !1654)
    #dbg_value(ptr %2, !1645, !DIExpression(), !1654)
    #dbg_value(ptr %3, !1646, !DIExpression(), !1654)
    #dbg_value(ptr %4, !1647, !DIExpression(), !1654)
  tail call void @Vec4_Sub(ptr noundef %4, ptr noundef %1, ptr noundef %0) #7, !dbg !1655
  %6 = tail call float @Vec3_Dot(ptr noundef %4, ptr noundef %4) #7, !dbg !1656
  %7 = tail call float @Port_sqrtf(float noundef %6) #7, !dbg !1657
    #dbg_value(float %7, !1648, !DIExpression(), !1654)
    #dbg_value(float %7, !1650, !DIExpression(), !1654)
  %8 = fcmp une float %7, 0.000000e+00, !dbg !1658
  br i1 %8, label %9, label %19, !dbg !1659

9:                                                ; preds = %5
  %10 = fdiv float 1.000000e+00, %7, !dbg !1660
    #dbg_value(float %10, !1651, !DIExpression(), !1661)
  %11 = load float, ptr %4, align 16, !dbg !1662
  %12 = fmul float %10, %11, !dbg !1663
  store float %12, ptr %4, align 16, !dbg !1664
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1665
  %14 = load float, ptr %13, align 4, !dbg !1666
  %15 = fmul float %10, %14, !dbg !1667
  store float %15, ptr %13, align 4, !dbg !1668
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1669
  %17 = load float, ptr %16, align 8, !dbg !1670
  %18 = fmul float %10, %17, !dbg !1671
  store float %18, ptr %16, align 8, !dbg !1672
  br label %22, !dbg !1673

19:                                               ; preds = %5
  store float 1.000000e+00, ptr %4, align 16, !dbg !1674
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1676
  store float 0.000000e+00, ptr %20, align 4, !dbg !1677
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1678
  store float 0.000000e+00, ptr %21, align 8, !dbg !1679
  br label %22

22:                                               ; preds = %19, %9
  %23 = phi float [ 1.000000e+00, %19 ], [ %12, %9 ]
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1680
  store float 1.000000e+00, ptr %24, align 4, !dbg !1680
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1681
  %26 = load float, ptr %25, align 16, !dbg !1681
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1682
  %28 = load float, ptr %27, align 16, !dbg !1682
  %29 = fadd float %26, %28, !dbg !1683
    #dbg_value(float %29, !1649, !DIExpression(), !1654)
  %30 = fcmp ogt float %7, %29, !dbg !1684
  br i1 %30, label %31, label %35, !dbg !1686

31:                                               ; preds = %22
  %32 = fsub float %7, %29, !dbg !1687
  %33 = tail call float @llvm.fabs.f32(float %32), !dbg !1690
  %34 = fcmp ogt float %33, 0x3F50624DC0000000, !dbg !1691
  br i1 %34, label %72, label %35, !dbg !1692

35:                                               ; preds = %31, %22
  %36 = fsub float %29, %7, !dbg !1693
  %37 = fmul float %36, 5.000000e-01, !dbg !1694
  %38 = fadd float %37, 0x3F50624DC0000000, !dbg !1695
    #dbg_value(float %38, !1650, !DIExpression(), !1654)
  %39 = load float, ptr %0, align 16, !dbg !1696
  %40 = fmul float %38, %23, !dbg !1697
  %41 = fsub float %39, %40, !dbg !1698
  store float %41, ptr %2, align 16, !dbg !1699
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1700
  %43 = load float, ptr %42, align 4, !dbg !1700
  %44 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1701
  %45 = load float, ptr %44, align 4, !dbg !1701
  %46 = fmul float %38, %45, !dbg !1702
  %47 = fsub float %43, %46, !dbg !1703
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1704
  store float %47, ptr %48, align 4, !dbg !1705
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1706
  %50 = load float, ptr %49, align 8, !dbg !1706
  %51 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1707
  %52 = load float, ptr %51, align 8, !dbg !1707
  %53 = fmul float %38, %52, !dbg !1708
  %54 = fsub float %50, %53, !dbg !1709
  %55 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1710
  store float %54, ptr %55, align 8, !dbg !1711
  %56 = load float, ptr %1, align 16, !dbg !1712
  %57 = load float, ptr %4, align 16, !dbg !1713
  %58 = fmul float %38, %57, !dbg !1714
  %59 = fadd float %56, %58, !dbg !1715
  store float %59, ptr %3, align 16, !dbg !1716
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1717
  %61 = load float, ptr %60, align 4, !dbg !1717
  %62 = load float, ptr %44, align 4, !dbg !1718
  %63 = fmul float %38, %62, !dbg !1719
  %64 = fadd float %61, %63, !dbg !1720
  %65 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1721
  store float %64, ptr %65, align 4, !dbg !1722
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1723
  %67 = load float, ptr %66, align 8, !dbg !1723
  %68 = load float, ptr %51, align 8, !dbg !1724
  %69 = fmul float %38, %68, !dbg !1725
  %70 = fadd float %67, %69, !dbg !1726
  %71 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1727
  store float %70, ptr %71, align 8, !dbg !1728
  br label %72, !dbg !1729

72:                                               ; preds = %31, %35
  %73 = phi i32 [ 1, %35 ], [ 0, %31 ], !dbg !1654
  ret i32 %73, !dbg !1730
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ColTri_DistSqPoint(ptr noundef %0, ptr noundef %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef writeonly captures(address_is_null) %3) local_unnamed_addr #2 !dbg !1731 {
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !1763
    #dbg_assign(i1 poison, !1739, !DIExpression(), !1763, ptr %5, !DIExpression(), !1764)
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !1765
    #dbg_assign(i1 poison, !1740, !DIExpression(), !1765, ptr %6, !DIExpression(), !1764)
  %7 = alloca %struct.CpVec, align 16, !DIAssignID !1766
    #dbg_assign(i1 poison, !1741, !DIExpression(), !1766, ptr %7, !DIExpression(), !1764)
    #dbg_value(ptr %0, !1735, !DIExpression(), !1764)
    #dbg_value(ptr %1, !1736, !DIExpression(), !1764)
    #dbg_value(ptr %2, !1737, !DIExpression(), !1764)
    #dbg_value(ptr %3, !1738, !DIExpression(), !1764)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1767
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !1768
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !1769
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1770
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %8, ptr noundef %1) #7, !dbg !1771
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1772
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %9, ptr noundef %1) #7, !dbg !1773
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef %1, ptr noundef %0) #7, !dbg !1774
  %10 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #7, !dbg !1775
    #dbg_value(float %10, !1742, !DIExpression(), !1764)
  %11 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !1776
    #dbg_value(float %11, !1743, !DIExpression(), !1764)
  %12 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %6) #7, !dbg !1777
    #dbg_value(float %12, !1744, !DIExpression(), !1764)
  %13 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %5) #7, !dbg !1778
    #dbg_value(float %13, !1745, !DIExpression(), !1764)
  %14 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %6) #7, !dbg !1779
    #dbg_value(float %14, !1746, !DIExpression(), !1764)
  %15 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %7) #7, !dbg !1780
    #dbg_value(float %15, !1747, !DIExpression(), !1764)
  %16 = fmul float %10, %12, !dbg !1781
  %17 = fmul float %11, %11, !dbg !1782
  %18 = fsub float %16, %17, !dbg !1783
  %19 = call float @llvm.fabs.f32(float %18), !dbg !1784
    #dbg_value(float %19, !1748, !DIExpression(), !1764)
  %20 = fmul float %11, %14, !dbg !1785
  %21 = fmul float %12, %13, !dbg !1786
  %22 = fsub float %20, %21, !dbg !1787
    #dbg_value(float %22, !1749, !DIExpression(), !1764)
  %23 = fmul float %11, %13, !dbg !1788
  %24 = fmul float %10, %14, !dbg !1789
  %25 = fsub float %23, %24, !dbg !1790
    #dbg_value(float %25, !1750, !DIExpression(), !1764)
  %26 = fcmp olt float %19, 0x3E112E0BE0000000, !dbg !1791
  br i1 %26, label %242, label %27, !dbg !1793

27:                                               ; preds = %4
  %28 = fadd float %22, %25, !dbg !1794
  %29 = fcmp ugt float %28, %19, !dbg !1795
  %30 = fcmp olt float %22, 0.000000e+00, !dbg !1796
  br i1 %29, label %105, label %31, !dbg !1797

31:                                               ; preds = %27
  %32 = fcmp olt float %25, 0.000000e+00, !dbg !1798
  br i1 %30, label %33, label %73, !dbg !1799

33:                                               ; preds = %31
  br i1 %32, label %34, label %60, !dbg !1800

34:                                               ; preds = %33
  %35 = fcmp olt float %13, 0.000000e+00, !dbg !1803
  br i1 %35, label %36, label %47, !dbg !1806

36:                                               ; preds = %34
    #dbg_value(float 0.000000e+00, !1750, !DIExpression(), !1764)
  %37 = fneg float %13, !dbg !1807
  %38 = fcmp ugt float %10, %37, !dbg !1810
  br i1 %38, label %43, label %39, !dbg !1811

39:                                               ; preds = %36
    #dbg_value(float 1.000000e+00, !1749, !DIExpression(), !1764)
  %40 = fmul float %13, 2.000000e+00, !dbg !1812
  %41 = fadd float %10, %40, !dbg !1814
  %42 = fadd float %41, %15, !dbg !1815
    #dbg_value(float %42, !1751, !DIExpression(), !1764)
  br label %231, !dbg !1816

43:                                               ; preds = %36
  %44 = fdiv float %37, %10, !dbg !1817
    #dbg_value(float %44, !1749, !DIExpression(), !1764)
  %45 = fmul float %13, %44, !dbg !1819
  %46 = fadd float %45, %15, !dbg !1820
    #dbg_value(float %46, !1751, !DIExpression(), !1764)
  br label %231

47:                                               ; preds = %34
    #dbg_value(float 0.000000e+00, !1749, !DIExpression(), !1764)
  %48 = fcmp ult float %14, 0.000000e+00, !dbg !1821
  br i1 %48, label %49, label %231, !dbg !1824

49:                                               ; preds = %47
  %50 = fneg float %14, !dbg !1825
  %51 = fcmp ugt float %12, %50, !dbg !1827
  br i1 %51, label %56, label %52, !dbg !1828

52:                                               ; preds = %49
    #dbg_value(float 1.000000e+00, !1750, !DIExpression(), !1764)
  %53 = fmul float %14, 2.000000e+00, !dbg !1829
  %54 = fadd float %12, %53, !dbg !1831
  %55 = fadd float %15, %54, !dbg !1832
    #dbg_value(float %55, !1751, !DIExpression(), !1764)
  br label %231, !dbg !1833

56:                                               ; preds = %49
  %57 = fdiv float %50, %12, !dbg !1834
    #dbg_value(float %57, !1750, !DIExpression(), !1764)
  %58 = fmul float %14, %57, !dbg !1836
  %59 = fadd float %15, %58, !dbg !1837
    #dbg_value(float %59, !1751, !DIExpression(), !1764)
  br label %231

60:                                               ; preds = %33
    #dbg_value(float 0.000000e+00, !1749, !DIExpression(), !1764)
  %61 = fcmp ult float %14, 0.000000e+00, !dbg !1838
  br i1 %61, label %62, label %231, !dbg !1841

62:                                               ; preds = %60
  %63 = fneg float %14, !dbg !1842
  %64 = fcmp ugt float %12, %63, !dbg !1844
  br i1 %64, label %69, label %65, !dbg !1845

65:                                               ; preds = %62
    #dbg_value(float 1.000000e+00, !1750, !DIExpression(), !1764)
  %66 = fmul float %14, 2.000000e+00, !dbg !1846
  %67 = fadd float %12, %66, !dbg !1848
  %68 = fadd float %15, %67, !dbg !1849
    #dbg_value(float %68, !1751, !DIExpression(), !1764)
  br label %231, !dbg !1850

69:                                               ; preds = %62
  %70 = fdiv float %63, %12, !dbg !1851
    #dbg_value(float %70, !1750, !DIExpression(), !1764)
  %71 = fmul float %14, %70, !dbg !1853
  %72 = fadd float %15, %71, !dbg !1854
    #dbg_value(float %72, !1751, !DIExpression(), !1764)
  br label %231

73:                                               ; preds = %31
  br i1 %32, label %74, label %87, !dbg !1855

74:                                               ; preds = %73
    #dbg_value(float 0.000000e+00, !1750, !DIExpression(), !1764)
  %75 = fcmp ult float %13, 0.000000e+00, !dbg !1856
  br i1 %75, label %76, label %231, !dbg !1859

76:                                               ; preds = %74
  %77 = fneg float %13, !dbg !1860
  %78 = fcmp ugt float %10, %77, !dbg !1862
  br i1 %78, label %83, label %79, !dbg !1863

79:                                               ; preds = %76
    #dbg_value(float 1.000000e+00, !1749, !DIExpression(), !1764)
  %80 = fmul float %13, 2.000000e+00, !dbg !1864
  %81 = fadd float %10, %80, !dbg !1866
  %82 = fadd float %81, %15, !dbg !1867
    #dbg_value(float %82, !1751, !DIExpression(), !1764)
  br label %231, !dbg !1868

83:                                               ; preds = %76
  %84 = fdiv float %77, %10, !dbg !1869
    #dbg_value(float %84, !1749, !DIExpression(), !1764)
  %85 = fmul float %13, %84, !dbg !1871
  %86 = fadd float %85, %15, !dbg !1872
    #dbg_value(float %86, !1751, !DIExpression(), !1764)
  br label %231

87:                                               ; preds = %73
  %88 = fdiv float 1.000000e+00, %19, !dbg !1873
    #dbg_value(float %88, !1752, !DIExpression(), !1874)
  %89 = fmul float %22, %88, !dbg !1875
    #dbg_value(float %89, !1749, !DIExpression(), !1764)
  %90 = fmul float %25, %88, !dbg !1876
    #dbg_value(float %90, !1750, !DIExpression(), !1764)
  %91 = fmul float %10, %89, !dbg !1877
  %92 = fmul float %11, %90, !dbg !1878
  %93 = fadd float %91, %92, !dbg !1879
  %94 = fmul float %13, 2.000000e+00, !dbg !1880
  %95 = fadd float %94, %93, !dbg !1881
  %96 = fmul float %89, %95, !dbg !1882
  %97 = fmul float %11, %89, !dbg !1883
  %98 = fmul float %12, %90, !dbg !1884
  %99 = fadd float %97, %98, !dbg !1885
  %100 = fmul float %14, 2.000000e+00, !dbg !1886
  %101 = fadd float %100, %99, !dbg !1887
  %102 = fmul float %90, %101, !dbg !1888
  %103 = fadd float %96, %102, !dbg !1889
  %104 = fadd float %15, %103, !dbg !1890
    #dbg_value(float %104, !1751, !DIExpression(), !1764)
  br label %231

105:                                              ; preds = %27
  br i1 %30, label %106, label %150, !dbg !1891

106:                                              ; preds = %105
  %107 = fadd float %11, %13, !dbg !1893
    #dbg_value(float %107, !1758, !DIExpression(), !1895)
  %108 = fadd float %12, %14, !dbg !1896
    #dbg_value(float %108, !1760, !DIExpression(), !1895)
  %109 = fcmp ogt float %108, %107, !dbg !1897
  br i1 %109, label %110, label %137, !dbg !1899

110:                                              ; preds = %106
  %111 = fsub float %108, %107, !dbg !1900
    #dbg_value(float %111, !1761, !DIExpression(), !1895)
  %112 = fmul float %11, 2.000000e+00, !dbg !1902
  %113 = fsub float %10, %112, !dbg !1903
  %114 = fadd float %12, %113, !dbg !1904
    #dbg_value(float %114, !1762, !DIExpression(), !1895)
  %115 = fcmp ult float %111, %114, !dbg !1905
  br i1 %115, label %120, label %116, !dbg !1907

116:                                              ; preds = %110
    #dbg_value(float 1.000000e+00, !1749, !DIExpression(), !1764)
    #dbg_value(float 0.000000e+00, !1750, !DIExpression(), !1764)
  %117 = fmul float %13, 2.000000e+00, !dbg !1908
  %118 = fadd float %10, %117, !dbg !1910
  %119 = fadd float %118, %15, !dbg !1911
    #dbg_value(float %119, !1751, !DIExpression(), !1764)
  br label %231, !dbg !1912

120:                                              ; preds = %110
  %121 = fdiv float %111, %114, !dbg !1913
    #dbg_value(float %121, !1749, !DIExpression(), !1764)
  %122 = fsub float 1.000000e+00, %121, !dbg !1915
    #dbg_value(float %122, !1750, !DIExpression(), !1764)
  %123 = fmul float %10, %121, !dbg !1916
  %124 = fmul float %11, %122, !dbg !1917
  %125 = fadd float %123, %124, !dbg !1918
  %126 = fmul float %13, 2.000000e+00, !dbg !1919
  %127 = fadd float %126, %125, !dbg !1920
  %128 = fmul float %121, %127, !dbg !1921
  %129 = fmul float %11, %121, !dbg !1922
  %130 = fmul float %12, %122, !dbg !1923
  %131 = fadd float %129, %130, !dbg !1924
  %132 = fmul float %14, 2.000000e+00, !dbg !1925
  %133 = fadd float %132, %131, !dbg !1926
  %134 = fmul float %122, %133, !dbg !1927
  %135 = fadd float %128, %134, !dbg !1928
  %136 = fadd float %15, %135, !dbg !1929
    #dbg_value(float %136, !1751, !DIExpression(), !1764)
  br label %231

137:                                              ; preds = %106
    #dbg_value(float 0.000000e+00, !1749, !DIExpression(), !1764)
  %138 = fcmp ugt float %108, 0.000000e+00, !dbg !1930
  br i1 %138, label %143, label %139, !dbg !1933

139:                                              ; preds = %137
    #dbg_value(float 1.000000e+00, !1750, !DIExpression(), !1764)
  %140 = fmul float %14, 2.000000e+00, !dbg !1934
  %141 = fadd float %12, %140, !dbg !1936
  %142 = fadd float %15, %141, !dbg !1937
    #dbg_value(float %142, !1751, !DIExpression(), !1764)
  br label %231, !dbg !1938

143:                                              ; preds = %137
  %144 = fcmp ult float %14, 0.000000e+00, !dbg !1939
  br i1 %144, label %145, label %231, !dbg !1941

145:                                              ; preds = %143
  %146 = fneg float %14, !dbg !1942
  %147 = fdiv float %146, %12, !dbg !1944
    #dbg_value(float %147, !1750, !DIExpression(), !1764)
  %148 = fmul float %14, %147, !dbg !1945
  %149 = fadd float %15, %148, !dbg !1946
    #dbg_value(float %149, !1751, !DIExpression(), !1764)
  br label %231

150:                                              ; preds = %105
  %151 = fcmp olt float %25, 0.000000e+00, !dbg !1947
  br i1 %151, label %152, label %196, !dbg !1949

152:                                              ; preds = %150
  %153 = fadd float %11, %14, !dbg !1950
    #dbg_value(float %153, !1758, !DIExpression(), !1895)
  %154 = fadd float %10, %13, !dbg !1952
    #dbg_value(float %154, !1760, !DIExpression(), !1895)
  %155 = fcmp ogt float %154, %153, !dbg !1953
  br i1 %155, label %156, label %183, !dbg !1955

156:                                              ; preds = %152
  %157 = fsub float %154, %153, !dbg !1956
    #dbg_value(float %157, !1761, !DIExpression(), !1895)
  %158 = fmul float %11, 2.000000e+00, !dbg !1958
  %159 = fsub float %10, %158, !dbg !1959
  %160 = fadd float %12, %159, !dbg !1960
    #dbg_value(float %160, !1762, !DIExpression(), !1895)
  %161 = fcmp ult float %157, %160, !dbg !1961
  br i1 %161, label %166, label %162, !dbg !1963

162:                                              ; preds = %156
    #dbg_value(float 1.000000e+00, !1750, !DIExpression(), !1764)
    #dbg_value(float 0.000000e+00, !1749, !DIExpression(), !1764)
  %163 = fmul float %14, 2.000000e+00, !dbg !1964
  %164 = fadd float %12, %163, !dbg !1966
  %165 = fadd float %15, %164, !dbg !1967
    #dbg_value(float %165, !1751, !DIExpression(), !1764)
  br label %231, !dbg !1968

166:                                              ; preds = %156
  %167 = fdiv float %157, %160, !dbg !1969
    #dbg_value(float %167, !1750, !DIExpression(), !1764)
  %168 = fsub float 1.000000e+00, %167, !dbg !1971
    #dbg_value(float %168, !1749, !DIExpression(), !1764)
  %169 = fmul float %10, %168, !dbg !1972
  %170 = fmul float %11, %167, !dbg !1973
  %171 = fadd float %170, %169, !dbg !1974
  %172 = fmul float %13, 2.000000e+00, !dbg !1975
  %173 = fadd float %172, %171, !dbg !1976
  %174 = fmul float %168, %173, !dbg !1977
  %175 = fmul float %11, %168, !dbg !1978
  %176 = fmul float %12, %167, !dbg !1979
  %177 = fadd float %176, %175, !dbg !1980
  %178 = fmul float %14, 2.000000e+00, !dbg !1981
  %179 = fadd float %178, %177, !dbg !1982
  %180 = fmul float %167, %179, !dbg !1983
  %181 = fadd float %174, %180, !dbg !1984
  %182 = fadd float %15, %181, !dbg !1985
    #dbg_value(float %182, !1751, !DIExpression(), !1764)
  br label %231

183:                                              ; preds = %152
    #dbg_value(float 0.000000e+00, !1750, !DIExpression(), !1764)
  %184 = fcmp ugt float %154, 0.000000e+00, !dbg !1986
  br i1 %184, label %189, label %185, !dbg !1989

185:                                              ; preds = %183
    #dbg_value(float 1.000000e+00, !1749, !DIExpression(), !1764)
  %186 = fmul float %13, 2.000000e+00, !dbg !1990
  %187 = fadd float %10, %186, !dbg !1992
  %188 = fadd float %187, %15, !dbg !1993
    #dbg_value(float %188, !1751, !DIExpression(), !1764)
  br label %231, !dbg !1994

189:                                              ; preds = %183
  %190 = fcmp ult float %13, 0.000000e+00, !dbg !1995
  br i1 %190, label %191, label %231, !dbg !1997

191:                                              ; preds = %189
  %192 = fneg float %13, !dbg !1998
  %193 = fdiv float %192, %10, !dbg !2000
    #dbg_value(float %193, !1749, !DIExpression(), !1764)
  %194 = fmul float %13, %193, !dbg !2001
  %195 = fadd float %194, %15, !dbg !2002
    #dbg_value(float %195, !1751, !DIExpression(), !1764)
  br label %231

196:                                              ; preds = %150
  %197 = fadd float %12, %14, !dbg !2003
  %198 = fsub float %197, %11, !dbg !2005
  %199 = fsub float %198, %13, !dbg !2006
    #dbg_value(float %199, !1761, !DIExpression(), !1895)
  %200 = fcmp ugt float %199, 0.000000e+00, !dbg !2007
  br i1 %200, label %205, label %201, !dbg !2009

201:                                              ; preds = %196
    #dbg_value(float 0.000000e+00, !1749, !DIExpression(), !1764)
    #dbg_value(float 1.000000e+00, !1750, !DIExpression(), !1764)
  %202 = fmul float %14, 2.000000e+00, !dbg !2010
  %203 = fadd float %12, %202, !dbg !2012
  %204 = fadd float %15, %203, !dbg !2013
    #dbg_value(float %204, !1751, !DIExpression(), !1764)
  br label %231, !dbg !2014

205:                                              ; preds = %196
  %206 = fmul float %11, 2.000000e+00, !dbg !2015
  %207 = fsub float %10, %206, !dbg !2017
  %208 = fadd float %12, %207, !dbg !2018
    #dbg_value(float %208, !1762, !DIExpression(), !1895)
  %209 = fcmp ult float %199, %208, !dbg !2019
  br i1 %209, label %214, label %210, !dbg !2021

210:                                              ; preds = %205
    #dbg_value(float 1.000000e+00, !1749, !DIExpression(), !1764)
    #dbg_value(float 0.000000e+00, !1750, !DIExpression(), !1764)
  %211 = fmul float %13, 2.000000e+00, !dbg !2022
  %212 = fadd float %10, %211, !dbg !2024
  %213 = fadd float %212, %15, !dbg !2025
    #dbg_value(float %213, !1751, !DIExpression(), !1764)
  br label %231, !dbg !2026

214:                                              ; preds = %205
  %215 = fdiv float %199, %208, !dbg !2027
    #dbg_value(float %215, !1749, !DIExpression(), !1764)
  %216 = fsub float 1.000000e+00, %215, !dbg !2029
    #dbg_value(float %216, !1750, !DIExpression(), !1764)
  %217 = fmul float %10, %215, !dbg !2030
  %218 = fmul float %11, %216, !dbg !2031
  %219 = fadd float %217, %218, !dbg !2032
  %220 = fmul float %13, 2.000000e+00, !dbg !2033
  %221 = fadd float %220, %219, !dbg !2034
  %222 = fmul float %215, %221, !dbg !2035
  %223 = fmul float %11, %215, !dbg !2036
  %224 = fmul float %12, %216, !dbg !2037
  %225 = fadd float %223, %224, !dbg !2038
  %226 = fmul float %14, 2.000000e+00, !dbg !2039
  %227 = fadd float %226, %225, !dbg !2040
  %228 = fmul float %216, %227, !dbg !2041
  %229 = fadd float %222, %228, !dbg !2042
  %230 = fadd float %15, %229, !dbg !2043
    #dbg_value(float %230, !1751, !DIExpression(), !1764)
  br label %231

231:                                              ; preds = %139, %145, %116, %120, %201, %214, %210, %166, %162, %191, %185, %143, %189, %74, %60, %47, %69, %65, %43, %39, %52, %56, %83, %79, %87
  %232 = phi float [ 1.000000e+00, %39 ], [ %44, %43 ], [ 0.000000e+00, %74 ], [ 0.000000e+00, %52 ], [ 0.000000e+00, %56 ], [ 0.000000e+00, %47 ], [ 0.000000e+00, %65 ], [ 0.000000e+00, %69 ], [ 0.000000e+00, %60 ], [ 1.000000e+00, %79 ], [ %84, %83 ], [ %89, %87 ], [ 1.000000e+00, %116 ], [ %121, %120 ], [ 0.000000e+00, %139 ], [ %215, %214 ], [ 0.000000e+00, %145 ], [ 0.000000e+00, %162 ], [ %168, %166 ], [ 1.000000e+00, %185 ], [ 0.000000e+00, %143 ], [ %193, %191 ], [ 0.000000e+00, %201 ], [ 1.000000e+00, %210 ], [ 0.000000e+00, %189 ], !dbg !1796
  %233 = phi float [ 0.000000e+00, %39 ], [ 0.000000e+00, %43 ], [ 0.000000e+00, %74 ], [ 1.000000e+00, %52 ], [ %57, %56 ], [ 0.000000e+00, %47 ], [ 1.000000e+00, %65 ], [ %70, %69 ], [ 0.000000e+00, %60 ], [ 0.000000e+00, %79 ], [ 0.000000e+00, %83 ], [ %90, %87 ], [ 0.000000e+00, %116 ], [ %122, %120 ], [ 1.000000e+00, %139 ], [ %216, %214 ], [ %147, %145 ], [ 1.000000e+00, %162 ], [ %167, %166 ], [ 0.000000e+00, %185 ], [ 0.000000e+00, %143 ], [ 0.000000e+00, %191 ], [ 1.000000e+00, %201 ], [ 0.000000e+00, %210 ], [ 0.000000e+00, %189 ], !dbg !1796
  %234 = phi float [ %42, %39 ], [ %46, %43 ], [ %15, %74 ], [ %55, %52 ], [ %59, %56 ], [ %15, %47 ], [ %68, %65 ], [ %72, %69 ], [ %15, %60 ], [ %82, %79 ], [ %86, %83 ], [ %104, %87 ], [ %119, %116 ], [ %136, %120 ], [ %142, %139 ], [ %230, %214 ], [ %149, %145 ], [ %165, %162 ], [ %182, %166 ], [ %188, %185 ], [ %15, %143 ], [ %195, %191 ], [ %204, %201 ], [ %213, %210 ], [ %15, %189 ], !dbg !1796
    #dbg_value(float %234, !1751, !DIExpression(), !1764)
    #dbg_value(float %233, !1750, !DIExpression(), !1764)
    #dbg_value(float %232, !1749, !DIExpression(), !1764)
  %235 = icmp eq ptr %2, null, !dbg !2044
  br i1 %235, label %237, label %236, !dbg !2046

236:                                              ; preds = %231
  store float %232, ptr %2, align 4, !dbg !2047
  br label %237, !dbg !2049

237:                                              ; preds = %236, %231
  %238 = icmp eq ptr %3, null, !dbg !2050
  br i1 %238, label %240, label %239, !dbg !2052

239:                                              ; preds = %237
  store float %233, ptr %3, align 4, !dbg !2053
  br label %240, !dbg !2055

240:                                              ; preds = %239, %237
  %241 = call float @llvm.fabs.f32(float %234), !dbg !2056
  br label %242, !dbg !2057

242:                                              ; preds = %4, %240
  %243 = phi float [ %241, %240 ], [ 1.000000e+08, %4 ], !dbg !1764
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !2058
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2058
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2058
  ret float %243, !dbg !2059
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColTri_GetPoint(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #2 !dbg !2060 {
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !2070
    #dbg_assign(i1 poison, !2068, !DIExpression(), !2070, ptr %5, !DIExpression(), !2071)
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !2072
    #dbg_assign(i1 poison, !2069, !DIExpression(), !2072, ptr %6, !DIExpression(), !2071)
    #dbg_value(ptr %0, !2064, !DIExpression(), !2071)
    #dbg_value(ptr %1, !2065, !DIExpression(), !2071)
    #dbg_value(float %2, !2066, !DIExpression(), !2071)
    #dbg_value(float %3, !2067, !DIExpression(), !2071)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2073
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2074
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2075
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %7, ptr noundef %1) #7, !dbg !2076
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %2) #7, !dbg !2077
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef %1) #7, !dbg !2078
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2079
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %8, ptr noundef %1) #7, !dbg !2080
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %6, float noundef %3) #7, !dbg !2081
  call void @Vec4_Add(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !2082
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2083
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2083
  ret void, !dbg !2084
}

; Function Attrs: noimplicitfloat
declare !dbg !2085 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSphere_TestTri(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !2088 {
  %4 = alloca %struct.CpVec, align 16, !DIAssignID !2096
    #dbg_assign(i1 poison, !2068, !DIExpression(), !2096, ptr %4, !DIExpression(), !2097)
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !2099
  %6 = alloca [2 x float], align 4, !DIAssignID !2100
    #dbg_assign(i1 poison, !2095, !DIExpression(), !2100, ptr %6, !DIExpression(), !2101)
    #dbg_value(ptr %0, !2092, !DIExpression(), !2101)
    #dbg_value(ptr %1, !2093, !DIExpression(), !2101)
    #dbg_value(ptr %2, !2094, !DIExpression(), !2101)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2102
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2103
  %8 = call float @ColTri_DistSqPoint(ptr noundef %1, ptr noundef %2, ptr noundef nonnull %6, ptr noundef nonnull %7) #8, !dbg !2105
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !2106
  %10 = load float, ptr %9, align 4, !dbg !2106
  %11 = fcmp ogt float %8, %10, !dbg !2107
  br i1 %11, label %17, label %12, !dbg !2108

12:                                               ; preds = %3
  %13 = load float, ptr %6, align 4, !dbg !2109
  %14 = load float, ptr %7, align 4, !dbg !2110
    #dbg_assign(i1 poison, !2069, !DIExpression(), !2099, ptr %5, !DIExpression(), !2097)
    #dbg_value(ptr %0, !2064, !DIExpression(), !2097)
    #dbg_value(ptr %2, !2065, !DIExpression(), !2097)
    #dbg_value(float %13, !2066, !DIExpression(), !2097)
    #dbg_value(float %14, !2067, !DIExpression(), !2097)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !2111
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2112
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2113
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %15, ptr noundef %2) #7, !dbg !2114
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %13) #7, !dbg !2115
  call void @Vec4_Add(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef %2) #7, !dbg !2116
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2117
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %16, ptr noundef %2) #7, !dbg !2118
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %14) #7, !dbg !2119
  call void @Vec4_Add(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull %5) #7, !dbg !2120
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2121
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !2121
  br label %17, !dbg !2122

17:                                               ; preds = %3, %12
  %18 = phi i32 [ 1, %12 ], [ 0, %3 ], !dbg !2101
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2123
  ret i32 %18, !dbg !2124
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColBounds_OfCapsule(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2125 {
  %3 = alloca %struct.CpVecA, align 16, !DIAssignID !2140
    #dbg_assign(i1 poison, !2138, !DIExpression(), !2140, ptr %3, !DIExpression(), !2141)
    #dbg_value(ptr %0, !2136, !DIExpression(), !2141)
    #dbg_value(ptr %1, !2137, !DIExpression(), !2141)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2142
  tail call void @StgAabb_SetEmpty(ptr noundef %0) #7, !dbg !2143
    #dbg_value(i32 0, !2139, !DIExpression(), !2141)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16
    #dbg_value(i64 0, !2139, !DIExpression(), !2141)
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2144
  %6 = load float, ptr %4, align 16, !dbg !2147
  %7 = load float, ptr %3, align 16, !dbg !2148
  %8 = fadd float %6, %7, !dbg !2149
  store float %8, ptr %3, align 16, !dbg !2150
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2151
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2152
  %9 = load float, ptr %4, align 16, !dbg !2153
  %10 = load float, ptr %3, align 16, !dbg !2154
  %11 = fsub float %10, %9, !dbg !2155
  store float %11, ptr %3, align 16, !dbg !2156
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2157
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %5) #7, !dbg !2158
  %12 = load float, ptr %4, align 16, !dbg !2159
  %13 = load float, ptr %3, align 16, !dbg !2160
  %14 = fadd float %12, %13, !dbg !2161
  store float %14, ptr %3, align 16, !dbg !2162
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2163
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %5) #7, !dbg !2164
  %15 = load float, ptr %4, align 16, !dbg !2165
  %16 = load float, ptr %3, align 16, !dbg !2166
  %17 = fsub float %16, %15, !dbg !2167
  store float %17, ptr %3, align 16, !dbg !2168
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2169
    #dbg_value(i64 1, !2139, !DIExpression(), !2141)
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2144
  %18 = load float, ptr %4, align 16, !dbg !2147
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2170
  %20 = load float, ptr %19, align 4, !dbg !2148
  %21 = fadd float %18, %20, !dbg !2171
  store float %21, ptr %19, align 4, !dbg !2172
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2151
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2152
  %22 = load float, ptr %4, align 16, !dbg !2153
  %23 = load float, ptr %19, align 4, !dbg !2154
  %24 = fsub float %23, %22, !dbg !2173
  store float %24, ptr %19, align 4, !dbg !2174
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2157
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %5) #7, !dbg !2158
  %25 = load float, ptr %4, align 16, !dbg !2159
  %26 = load float, ptr %19, align 4, !dbg !2160
  %27 = fadd float %25, %26, !dbg !2175
  store float %27, ptr %19, align 4, !dbg !2176
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2163
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %5) #7, !dbg !2164
  %28 = load float, ptr %4, align 16, !dbg !2165
  %29 = load float, ptr %19, align 4, !dbg !2166
  %30 = fsub float %29, %28, !dbg !2177
  store float %30, ptr %19, align 4, !dbg !2178
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2169
    #dbg_value(i64 2, !2139, !DIExpression(), !2141)
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2144
  %31 = load float, ptr %4, align 16, !dbg !2147
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2170
  %33 = load float, ptr %32, align 8, !dbg !2148
  %34 = fadd float %31, %33, !dbg !2179
  store float %34, ptr %32, align 8, !dbg !2180
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2151
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2152
  %35 = load float, ptr %4, align 16, !dbg !2153
  %36 = load float, ptr %32, align 8, !dbg !2154
  %37 = fsub float %36, %35, !dbg !2181
  store float %37, ptr %32, align 8, !dbg !2182
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2157
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %5) #7, !dbg !2158
  %38 = load float, ptr %4, align 16, !dbg !2159
  %39 = load float, ptr %32, align 8, !dbg !2160
  %40 = fadd float %38, %39, !dbg !2183
  store float %40, ptr %32, align 8, !dbg !2184
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2163
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %5) #7, !dbg !2164
  %41 = load float, ptr %4, align 16, !dbg !2165
  %42 = load float, ptr %32, align 8, !dbg !2166
  %43 = fsub float %42, %41, !dbg !2185
  store float %43, ptr %32, align 8, !dbg !2186
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2169
    #dbg_value(i64 3, !2139, !DIExpression(), !2141)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2187
  ret void, !dbg !2188
}

; Function Attrs: noimplicitfloat
declare !dbg !2189 dso_local void @StgAabb_SetEmpty(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2192 dso_local void @ColBox_AddPoint(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColBounds_OfSphere(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2195 {
  %3 = alloca %struct.CpVec, align 16, !DIAssignID !2202
    #dbg_assign(i1 poison, !2201, !DIExpression(), !2202, ptr %3, !DIExpression(), !2203)
    #dbg_value(ptr %0, !2199, !DIExpression(), !2203)
    #dbg_value(ptr %1, !2200, !DIExpression(), !2203)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2204
  tail call void @StgAabb_SetEmpty(ptr noundef %0) #7, !dbg !2205
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2206
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2207
  %5 = load float, ptr %4, align 16, !dbg !2207
  %6 = load float, ptr %3, align 16, !dbg !2208
  %7 = fadd float %5, %6, !dbg !2209
  store float %7, ptr %3, align 16, !dbg !2210, !DIAssignID !2211
    #dbg_assign(float %7, !2201, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2211, ptr %3, !DIExpression(), !2203)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2212
  %9 = load float, ptr %8, align 4, !dbg !2213
  %10 = fadd float %5, %9, !dbg !2214
  store float %10, ptr %8, align 4, !dbg !2215, !DIAssignID !2216
    #dbg_assign(float %10, !2201, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2216, ptr %8, !DIExpression(), !2203)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2217
  %12 = load float, ptr %11, align 8, !dbg !2218
  %13 = fadd float %5, %12, !dbg !2219
  store float %13, ptr %11, align 8, !dbg !2220, !DIAssignID !2221
    #dbg_assign(float %13, !2201, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2221, ptr %11, !DIExpression(), !2203)
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2222
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2223
  %14 = load float, ptr %4, align 16, !dbg !2224
  %15 = load float, ptr %3, align 16, !dbg !2225
  %16 = fsub float %15, %14, !dbg !2226
  store float %16, ptr %3, align 16, !dbg !2227, !DIAssignID !2228
    #dbg_assign(float %16, !2201, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2228, ptr %3, !DIExpression(), !2203)
  %17 = load float, ptr %8, align 4, !dbg !2229
  %18 = fsub float %17, %14, !dbg !2230
  store float %18, ptr %8, align 4, !dbg !2231, !DIAssignID !2232
    #dbg_assign(float %18, !2201, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2232, ptr %8, !DIExpression(), !2203)
  %19 = load float, ptr %11, align 8, !dbg !2233
  %20 = fsub float %19, %14, !dbg !2234
  store float %20, ptr %11, align 8, !dbg !2235, !DIAssignID !2236
    #dbg_assign(float %20, !2201, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2236, ptr %11, !DIExpression(), !2203)
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2237
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2238
  ret void, !dbg !2239
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColRay_FromSeg(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2240 {
    #dbg_value(ptr %0, !2244, !DIExpression(), !2246)
    #dbg_value(ptr %1, !2245, !DIExpression(), !2246)
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %1) #7, !dbg !2247
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2248
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2249
  tail call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %1) #7, !dbg !2250
  tail call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #7, !dbg !2251
  ret void, !dbg !2252
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColBounds_AddSphere(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2253 {
  %3 = alloca %struct.CpVec, align 16, !DIAssignID !2258
    #dbg_assign(i1 poison, !2257, !DIExpression(), !2258, ptr %3, !DIExpression(), !2259)
    #dbg_value(ptr %0, !2255, !DIExpression(), !2259)
    #dbg_value(ptr %1, !2256, !DIExpression(), !2259)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2260
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2261
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2262
  %5 = load float, ptr %4, align 16, !dbg !2262
  %6 = load float, ptr %3, align 16, !dbg !2263
  %7 = fadd float %5, %6, !dbg !2264
  store float %7, ptr %3, align 16, !dbg !2265, !DIAssignID !2266
    #dbg_assign(float %7, !2257, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2266, ptr %3, !DIExpression(), !2259)
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2267
  %9 = load float, ptr %8, align 4, !dbg !2268
  %10 = fadd float %5, %9, !dbg !2269
  store float %10, ptr %8, align 4, !dbg !2270, !DIAssignID !2271
    #dbg_assign(float %10, !2257, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2271, ptr %8, !DIExpression(), !2259)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2272
  %12 = load float, ptr %11, align 8, !dbg !2273
  %13 = fadd float %5, %12, !dbg !2274
  store float %13, ptr %11, align 8, !dbg !2275, !DIAssignID !2276
    #dbg_assign(float %13, !2257, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2276, ptr %11, !DIExpression(), !2259)
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2277
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %1) #7, !dbg !2278
  %14 = load float, ptr %4, align 16, !dbg !2279
  %15 = load float, ptr %3, align 16, !dbg !2280
  %16 = fsub float %15, %14, !dbg !2281
  store float %16, ptr %3, align 16, !dbg !2282, !DIAssignID !2283
    #dbg_assign(float %16, !2257, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2283, ptr %3, !DIExpression(), !2259)
  %17 = load float, ptr %8, align 4, !dbg !2284
  %18 = fsub float %17, %14, !dbg !2285
  store float %18, ptr %8, align 4, !dbg !2286, !DIAssignID !2287
    #dbg_assign(float %18, !2257, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2287, ptr %8, !DIExpression(), !2259)
  %19 = load float, ptr %11, align 8, !dbg !2288
  %20 = fsub float %19, %14, !dbg !2289
  store float %20, ptr %11, align 8, !dbg !2290, !DIAssignID !2291
    #dbg_assign(float %20, !2257, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2291, ptr %11, !DIExpression(), !2259)
  call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2292
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2293
  ret void, !dbg !2294
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColBounds_OfObb(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2295 {
    #dbg_value(ptr %0, !2299, !DIExpression(), !2302)
    #dbg_value(ptr %1, !2300, !DIExpression(), !2302)
  tail call void @StgAabb_SetEmpty(ptr noundef %0) #7, !dbg !2303
    #dbg_value(i32 0, !2301, !DIExpression(), !2302)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 272
    #dbg_value(i32 0, !2301, !DIExpression(), !2302)
    #dbg_value(i64 0, !2301, !DIExpression(), !2302)
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2304
    #dbg_value(i64 1, !2301, !DIExpression(), !2302)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 288, !dbg !2307
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %4) #7, !dbg !2304
    #dbg_value(i64 2, !2301, !DIExpression(), !2302)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 304, !dbg !2307
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %5) #7, !dbg !2304
    #dbg_value(i64 3, !2301, !DIExpression(), !2302)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 320, !dbg !2307
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %6) #7, !dbg !2304
    #dbg_value(i64 4, !2301, !DIExpression(), !2302)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 336, !dbg !2307
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %7) #7, !dbg !2304
    #dbg_value(i64 5, !2301, !DIExpression(), !2302)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 352, !dbg !2307
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %8) #7, !dbg !2304
    #dbg_value(i64 6, !2301, !DIExpression(), !2302)
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 368, !dbg !2307
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %9) #7, !dbg !2304
    #dbg_value(i64 7, !2301, !DIExpression(), !2302)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 384, !dbg !2307
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %10) #7, !dbg !2304
    #dbg_value(i64 8, !2301, !DIExpression(), !2302)
  ret void, !dbg !2308
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColBounds_OfSeg(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2309 {
    #dbg_value(ptr %0, !2313, !DIExpression(), !2315)
    #dbg_value(ptr %1, !2314, !DIExpression(), !2315)
  tail call void @StgAabb_SetEmpty(ptr noundef %0) #7, !dbg !2316
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef %1) #7, !dbg !2317
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2318
  tail call void @ColBox_AddPoint(ptr noundef %0, ptr noundef nonnull %3) #7, !dbg !2319
  ret void, !dbg !2320
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColCapsule_GetLongSeg(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2321 {
  %3 = alloca %struct.CpVec, align 16, !DIAssignID !2328
    #dbg_assign(i1 poison, !2327, !DIExpression(), !2328, ptr %3, !DIExpression(), !2329)
    #dbg_value(ptr %0, !2325, !DIExpression(), !2329)
    #dbg_value(ptr %1, !2326, !DIExpression(), !2329)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2330
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2331
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %1) #7, !dbg !2332
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #7, !dbg !2333
  call void @Vec4_Copy(ptr noundef %0, ptr noundef %1) #7, !dbg !2334
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2335
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %4) #7, !dbg !2336
  %6 = load float, ptr %3, align 16, !dbg !2337
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2338
  %8 = load float, ptr %7, align 16, !dbg !2338
  %9 = fmul float %6, %8, !dbg !2339
  %10 = load float, ptr %5, align 16, !dbg !2340
  %11 = fadd float %10, %9, !dbg !2341
  store float %11, ptr %5, align 16, !dbg !2342
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2343
  %13 = load float, ptr %12, align 4, !dbg !2343
  %14 = load float, ptr %7, align 16, !dbg !2344
  %15 = fmul float %13, %14, !dbg !2345
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2346
  %17 = load float, ptr %16, align 4, !dbg !2347
  %18 = fadd float %17, %15, !dbg !2348
  store float %18, ptr %16, align 4, !dbg !2349
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2350
  %20 = load float, ptr %19, align 8, !dbg !2350
  %21 = load float, ptr %7, align 16, !dbg !2351
  %22 = fmul float %20, %21, !dbg !2352
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2353
  %24 = load float, ptr %23, align 8, !dbg !2354
  %25 = fadd float %24, %22, !dbg !2355
  store float %25, ptr %23, align 8, !dbg !2356
  %26 = load float, ptr %7, align 16, !dbg !2357
  %27 = fmul float %6, %26, !dbg !2358
  %28 = load float, ptr %0, align 16, !dbg !2359
  %29 = fsub float %28, %27, !dbg !2360
  store float %29, ptr %0, align 16, !dbg !2361
  %30 = load float, ptr %7, align 16, !dbg !2362
  %31 = fmul float %13, %30, !dbg !2363
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2364
  %33 = load float, ptr %32, align 4, !dbg !2365
  %34 = fsub float %33, %31, !dbg !2366
  store float %34, ptr %32, align 4, !dbg !2367
  %35 = load float, ptr %7, align 16, !dbg !2368
  %36 = fmul float %20, %35, !dbg !2369
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2370
  %38 = load float, ptr %37, align 8, !dbg !2371
  %39 = fsub float %38, %36, !dbg !2372
  store float %39, ptr %37, align 8, !dbg !2373
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2374
  ret void, !dbg !2375
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColCapsule_GetLongSegDir(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !2376 {
    #dbg_value(ptr %0, !2380, !DIExpression(), !2383)
    #dbg_value(ptr %1, !2381, !DIExpression(), !2383)
    #dbg_value(ptr %2, !2382, !DIExpression(), !2383)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2384
  tail call void @Vec4_Sub(ptr noundef %1, ptr noundef nonnull %4, ptr noundef %2) #7, !dbg !2385
  tail call void @Vec3_Normalize(ptr noundef %1, ptr noundef %1) #7, !dbg !2386
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %2) #7, !dbg !2387
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2388
  tail call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %4) #7, !dbg !2389
  %6 = load float, ptr %1, align 16, !dbg !2390
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2391
  %8 = load float, ptr %7, align 16, !dbg !2391
  %9 = fmul float %6, %8, !dbg !2392
  %10 = load float, ptr %5, align 16, !dbg !2393
  %11 = fadd float %10, %9, !dbg !2394
  store float %11, ptr %5, align 16, !dbg !2395
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2396
  %13 = load float, ptr %12, align 4, !dbg !2396
  %14 = load float, ptr %7, align 16, !dbg !2397
  %15 = fmul float %13, %14, !dbg !2398
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2399
  %17 = load float, ptr %16, align 4, !dbg !2400
  %18 = fadd float %17, %15, !dbg !2401
  store float %18, ptr %16, align 4, !dbg !2402
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2403
  %20 = load float, ptr %19, align 8, !dbg !2403
  %21 = load float, ptr %7, align 16, !dbg !2404
  %22 = fmul float %20, %21, !dbg !2405
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2406
  %24 = load float, ptr %23, align 8, !dbg !2407
  %25 = fadd float %24, %22, !dbg !2408
  store float %25, ptr %23, align 8, !dbg !2409
  %26 = load float, ptr %1, align 16, !dbg !2410
  %27 = load float, ptr %7, align 16, !dbg !2411
  %28 = fmul float %26, %27, !dbg !2412
  %29 = load float, ptr %0, align 16, !dbg !2413
  %30 = fsub float %29, %28, !dbg !2414
  store float %30, ptr %0, align 16, !dbg !2415
  %31 = load float, ptr %12, align 4, !dbg !2416
  %32 = load float, ptr %7, align 16, !dbg !2417
  %33 = fmul float %31, %32, !dbg !2418
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2419
  %35 = load float, ptr %34, align 4, !dbg !2420
  %36 = fsub float %35, %33, !dbg !2421
  store float %36, ptr %34, align 4, !dbg !2422
  %37 = load float, ptr %19, align 8, !dbg !2423
  %38 = load float, ptr %7, align 16, !dbg !2424
  %39 = fmul float %37, %38, !dbg !2425
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2426
  %41 = load float, ptr %40, align 8, !dbg !2427
  %42 = fsub float %41, %39, !dbg !2428
  store float %42, ptr %40, align 8, !dbg !2429
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2430
  store float 1.000000e+00, ptr %43, align 4, !dbg !2431
  ret void, !dbg !2432
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColCapsule_GetBoundSphere(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2433 {
    #dbg_value(ptr %0, !2437, !DIExpression(), !2440)
    #dbg_value(ptr %1, !2438, !DIExpression(), !2440)
    #dbg_value(ptr %0, !2441, !DIExpression(), !2447)
    #dbg_value(ptr %1, !2446, !DIExpression(), !2447)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2449
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %1, ptr noundef nonnull %3) #7, !dbg !2450
  tail call void @Vec3_Scale(ptr noundef %0, ptr noundef %0, float noundef 5.000000e-01) #7, !dbg !2451
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2452
  store float 1.000000e+00, ptr %4, align 4, !dbg !2453
  %5 = tail call float @Vec3_Dist(ptr noundef %1, ptr noundef nonnull %3) #7, !dbg !2454
  %6 = fmul float %5, 5.000000e-01, !dbg !2455
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2456
  %8 = load float, ptr %7, align 16, !dbg !2456
  %9 = fadd float %6, %8, !dbg !2457
    #dbg_value(float %9, !2439, !DIExpression(), !2440)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2458
  store float %9, ptr %10, align 16, !dbg !2459
  %11 = fmul float %9, %9, !dbg !2460
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2461
  store float %11, ptr %12, align 4, !dbg !2462
  ret void, !dbg !2463
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColSeg_GetMidpoint3(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2442 {
    #dbg_value(ptr %0, !2441, !DIExpression(), !2464)
    #dbg_value(ptr %1, !2446, !DIExpression(), !2464)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2465
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %1, ptr noundef nonnull %3) #7, !dbg !2466
  tail call void @Vec3_Scale(ptr noundef %0, ptr noundef %0, float noundef 5.000000e-01) #7, !dbg !2467
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2468
  store float 1.000000e+00, ptr %4, align 4, !dbg !2469
  ret void, !dbg !2470
}

; Function Attrs: noimplicitfloat
declare !dbg !2471 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSeg_ClosestToSeg(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !2472 {
  %5 = alloca %struct.CpSeg, align 16, !DIAssignID !2482
    #dbg_assign(i1 poison, !2480, !DIExpression(), !2482, ptr %5, !DIExpression(), !2483)
  %6 = alloca %struct.CpSeg, align 16, !DIAssignID !2484
    #dbg_assign(i1 poison, !2481, !DIExpression(), !2484, ptr %6, !DIExpression(), !2483)
    #dbg_value(ptr %0, !2476, !DIExpression(), !2483)
    #dbg_value(ptr %1, !2477, !DIExpression(), !2483)
    #dbg_value(ptr %2, !2478, !DIExpression(), !2483)
    #dbg_value(ptr %3, !2479, !DIExpression(), !2483)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2485
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2486
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %0) #7, !dbg !2487
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2488
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2489
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %8) #7, !dbg !2490
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %1) #7, !dbg !2491
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !2492
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2493
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %10) #7, !dbg !2494
  %11 = call i32 @ColSeg_Nearest(ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef %2, ptr noundef %3) #8, !dbg !2495
  %12 = icmp eq i32 %11, 0, !dbg !2497
  br i1 %12, label %16, label %13, !dbg !2498

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2499
  store float 1.000000e+00, ptr %14, align 4, !dbg !2501
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !2502
  store float 1.000000e+00, ptr %15, align 4, !dbg !2503
  br label %16, !dbg !2504

16:                                               ; preds = %4, %13
  %17 = phi i32 [ 1, %13 ], [ 0, %4 ], !dbg !2483
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2505
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2505
  ret i32 %17, !dbg !2506
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColSeg_Nearest(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !2507 {
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !2534
    #dbg_assign(i1 poison, !2513, !DIExpression(), !2534, ptr %5, !DIExpression(), !2535)
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !2536
    #dbg_assign(i1 poison, !2514, !DIExpression(), !2536, ptr %6, !DIExpression(), !2535)
  %7 = alloca %struct.CpVec, align 16, !DIAssignID !2537
    #dbg_assign(i1 poison, !2515, !DIExpression(), !2537, ptr %7, !DIExpression(), !2535)
  %8 = alloca float, align 4, !DIAssignID !2538
    #dbg_assign(i1 poison, !2518, !DIExpression(), !2538, ptr %8, !DIExpression(), !2535)
    #dbg_value(ptr %0, !2509, !DIExpression(), !2535)
    #dbg_value(ptr %1, !2510, !DIExpression(), !2535)
    #dbg_value(ptr %2, !2511, !DIExpression(), !2535)
    #dbg_value(ptr %3, !2512, !DIExpression(), !2535)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2539
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2540
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !2541
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !2542
    #dbg_assign(float 0.000000e+00, !2518, !DIExpression(), !2543, ptr %8, !DIExpression(), !2535)
    #dbg_value(float 0x3EB0C6F7A0000000, !2519, !DIExpression(), !2535)
    #dbg_value(float 0x3D71979980000000, !2520, !DIExpression(), !2535)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2544
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %9, ptr noundef %0) #7, !dbg !2545
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2546
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %10, ptr noundef %1) #7, !dbg !2547
  %11 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #7, !dbg !2548
    #dbg_value(float %11, !2521, !DIExpression(), !2535)
  %12 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %6) #7, !dbg !2549
    #dbg_value(float %12, !2522, !DIExpression(), !2535)
  %13 = fcmp olt float %11, 0x3D71979980000000, !dbg !2550
  br i1 %13, label %14, label %15, !dbg !2551

14:                                               ; preds = %4
  call void @Vec4_Copy(ptr noundef %2, ptr noundef nonnull %0) #7, !dbg !2552
  call void @ColSeg_NearestOnLine(ptr noundef nonnull %1, ptr noundef nonnull %6, ptr noundef nonnull %0, i32 noundef 0, float noundef 0x3EB0C6F7A0000000, ptr noundef %3, ptr noundef nonnull %8) #8, !dbg !2554
  br label %98, !dbg !2555

15:                                               ; preds = %4
  %16 = fcmp olt float %12, 0x3D71979980000000, !dbg !2556
  br i1 %16, label %17, label %18, !dbg !2557

17:                                               ; preds = %15
  call void @Vec4_Copy(ptr noundef %3, ptr noundef nonnull %1) #7, !dbg !2558
  call void @ColSeg_NearestOnLine(ptr noundef nonnull %0, ptr noundef nonnull %5, ptr noundef nonnull %1, i32 noundef 0, float noundef 0x3EB0C6F7A0000000, ptr noundef %2, ptr noundef nonnull %8) #8, !dbg !2560
  br label %98, !dbg !2561

18:                                               ; preds = %15
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %1, ptr noundef nonnull %0) #7, !dbg !2562
  %19 = load float, ptr %5, align 16, !dbg !2563
  %20 = load float, ptr %6, align 16, !dbg !2564
  %21 = fneg float %20, !dbg !2565
  %22 = fmul float %19, %21, !dbg !2565
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2566
  %24 = load float, ptr %23, align 4, !dbg !2566
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2567
  %26 = load float, ptr %25, align 4, !dbg !2567
  %27 = fmul float %24, %26, !dbg !2568
  %28 = fsub float %22, %27, !dbg !2569
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2570
  %30 = load float, ptr %29, align 8, !dbg !2570
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2571
  %32 = load float, ptr %31, align 8, !dbg !2571
  %33 = fmul float %30, %32, !dbg !2572
  %34 = fsub float %28, %33, !dbg !2573
    #dbg_value(float %34, !2523, !DIExpression(), !2574)
  %35 = fmul float %11, %12, !dbg !2575
  %36 = fmul float %34, %34, !dbg !2576
  %37 = fsub float %35, %36, !dbg !2577
    #dbg_value(float %37, !2527, !DIExpression(), !2574)
  %38 = call float @llvm.fabs.f32(float %37), !dbg !2578
  %39 = fcmp olt float %38, 0x3EB0C6F7A0000000, !dbg !2579
  br i1 %39, label %40, label %41, !dbg !2580

40:                                               ; preds = %18
  call void @ColSeg_NearestParallel(ptr noundef nonnull %0, ptr noundef nonnull %5, ptr noundef nonnull %1, ptr noundef nonnull %6, i32 noundef 0, float noundef 0x3EB0C6F7A0000000, ptr noundef %2, ptr noundef %3) #8, !dbg !2581
  br label %98, !dbg !2583

41:                                               ; preds = %18
  %42 = load float, ptr %7, align 16, !dbg !2584
  %43 = fmul float %19, %42, !dbg !2585
  %44 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2586
  %45 = load float, ptr %44, align 4, !dbg !2586
  %46 = fmul float %24, %45, !dbg !2587
  %47 = fadd float %43, %46, !dbg !2588
  %48 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2589
  %49 = load float, ptr %48, align 8, !dbg !2589
  %50 = fmul float %30, %49, !dbg !2590
  %51 = fadd float %47, %50, !dbg !2591
    #dbg_value(float %51, !2528, !DIExpression(), !2592)
  %52 = fmul float %42, %21, !dbg !2593
  %53 = fmul float %26, %45, !dbg !2594
  %54 = fsub float %52, %53, !dbg !2595
  %55 = fmul float %32, %49, !dbg !2596
  %56 = fsub float %54, %55, !dbg !2597
    #dbg_value(float %56, !2531, !DIExpression(), !2592)
  %57 = fmul float %11, %56, !dbg !2598
  %58 = fmul float %34, %51, !dbg !2599
  %59 = fsub float %57, %58, !dbg !2600
  %60 = fdiv float %59, %37, !dbg !2601
    #dbg_value(float %60, !2532, !DIExpression(), !2592)
  %61 = fmul float %34, %60, !dbg !2602
  %62 = fsub float %51, %61, !dbg !2603
  %63 = fdiv float %62, %11, !dbg !2604
    #dbg_value(float %63, !2533, !DIExpression(), !2592)
  %64 = load float, ptr %0, align 16, !dbg !2605
  %65 = fmul float %19, %63, !dbg !2606
  %66 = fadd float %64, %65, !dbg !2607
  store float %66, ptr %2, align 16, !dbg !2608
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2609
  %68 = load float, ptr %67, align 4, !dbg !2609
  %69 = fmul float %24, %63, !dbg !2610
  %70 = fadd float %68, %69, !dbg !2611
  %71 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2612
  store float %70, ptr %71, align 4, !dbg !2613
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2614
  %73 = load float, ptr %72, align 8, !dbg !2614
  %74 = fmul float %30, %63, !dbg !2615
  %75 = fadd float %73, %74, !dbg !2616
  %76 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2617
  store float %75, ptr %76, align 8, !dbg !2618
  %77 = load float, ptr %1, align 16, !dbg !2619
  %78 = fmul float %20, %60, !dbg !2620
  %79 = fadd float %78, %77, !dbg !2621
  store float %79, ptr %3, align 16, !dbg !2622
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2623
  %81 = load float, ptr %80, align 4, !dbg !2623
  %82 = fmul float %26, %60, !dbg !2624
  %83 = fadd float %82, %81, !dbg !2625
  %84 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2626
  store float %83, ptr %84, align 4, !dbg !2627
  %85 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2628
  %86 = load float, ptr %85, align 8, !dbg !2628
  %87 = fmul float %32, %60, !dbg !2629
  %88 = fadd float %87, %86, !dbg !2630
  %89 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2631
  store float %88, ptr %89, align 8, !dbg !2632
  %90 = fcmp olt float %63, 0.000000e+00, !dbg !2633
  %91 = fcmp ogt float %63, 1.000000e+00
  %92 = or i1 %90, %91, !dbg !2635
  %93 = fcmp olt float %60, 0.000000e+00
  %94 = fcmp ogt float %60, 1.000000e+00
  %95 = or i1 %93, %94, !dbg !2635
  %96 = select i1 %92, i1 true, i1 %95, !dbg !2635
  br i1 %96, label %97, label %98, !dbg !2635

97:                                               ; preds = %41
  call void @ColSeg_AdjustNearest(ptr noundef nonnull %0, ptr noundef nonnull %5, ptr noundef nonnull %1, ptr noundef nonnull %6, float noundef 0x3EB0C6F7A0000000, float noundef %63, float noundef %60, ptr noundef nonnull %2, ptr noundef nonnull %3) #8, !dbg !2636
  br label %98, !dbg !2638

98:                                               ; preds = %40, %41, %97, %17, %14
  %99 = load float, ptr %2, align 16, !dbg !2639
  %100 = load float, ptr %3, align 16, !dbg !2640
    #dbg_value(float poison, !2516, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2535)
  %101 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2641
  %102 = load float, ptr %101, align 4, !dbg !2641
  %103 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2642
  %104 = load float, ptr %103, align 4, !dbg !2642
    #dbg_value(float poison, !2516, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2535)
  %105 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2643
  %106 = load float, ptr %105, align 8, !dbg !2643
  %107 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2644
  %108 = load float, ptr %107, align 8, !dbg !2644
    #dbg_value(float poison, !2516, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2535)
  %109 = fsub float %100, %99, !dbg !2645
    #dbg_value(float %109, !2517, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2535)
  %110 = fsub float %104, %102, !dbg !2646
    #dbg_value(float %110, !2517, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2535)
  %111 = fsub float %108, %106, !dbg !2647
    #dbg_value(float %111, !2517, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2535)
  %112 = call float @llvm.fabs.f32(float %109), !dbg !2648
  %113 = call float @llvm.fabs.f32(float %110), !dbg !2649
  %114 = fadd float %112, %113, !dbg !2650
  %115 = call float @llvm.fabs.f32(float %111), !dbg !2651
  %116 = fadd float %114, %115, !dbg !2652
  %117 = fcmp olt float %116, 0x3EB0C6F7A0000000, !dbg !2653
  %118 = zext i1 %117 to i32, !dbg !2654
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !2655
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !2655
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2655
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2655
  ret i32 %118, !dbg !2656
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ColLine_DistSqPoint(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !2657 {
  %5 = alloca %struct.CpVec, align 16, !DIAssignID !2671
    #dbg_assign(i1 poison, !2663, !DIExpression(), !2671, ptr %5, !DIExpression(), !2672)
  %6 = alloca %struct.CpVec, align 16, !DIAssignID !2673
    #dbg_assign(i1 poison, !2664, !DIExpression(), !2673, ptr %6, !DIExpression(), !2672)
  %7 = alloca %struct.CpVec, align 16, !DIAssignID !2674
    #dbg_assign(i1 poison, !2665, !DIExpression(), !2674, ptr %7, !DIExpression(), !2672)
    #dbg_value(ptr %0, !2659, !DIExpression(), !2672)
    #dbg_value(ptr %1, !2660, !DIExpression(), !2672)
    #dbg_value(ptr %2, !2661, !DIExpression(), !2672)
    #dbg_value(ptr %3, !2662, !DIExpression(), !2672)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2675
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2676
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !2677
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %0, ptr noundef %1) #7, !dbg !2678
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %2, ptr noundef %1) #7, !dbg !2679
  %8 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %6) #7, !dbg !2680
    #dbg_value(float %8, !2666, !DIExpression(), !2672)
  %9 = fcmp oeq float %8, 0.000000e+00, !dbg !2681
  %10 = select i1 %9, float 0x3F1A36E2E0000000, float %8, !dbg !2683
    #dbg_value(float %10, !2666, !DIExpression(), !2672)
  %11 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %6) #7, !dbg !2684
  %12 = fdiv float %11, %10, !dbg !2685
    #dbg_value(float %12, !2667, !DIExpression(), !2686)
    #dbg_value(ptr %6, !2669, !DIExpression(), !2686)
    #dbg_value(ptr %7, !2670, !DIExpression(), !2686)
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %12) #7, !dbg !2687
  call void @Vec4_Add(ptr noundef %3, ptr noundef %1, ptr noundef nonnull %7) #7, !dbg !2688
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %7) #7, !dbg !2689
  %13 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #7, !dbg !2690
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !2691
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2691
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2691
  ret float %13, !dbg !2692
}

; Function Attrs: noimplicitfloat
declare !dbg !2693 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColSeg_NearestOnLine(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, float noundef %4, ptr noundef %5, ptr noundef writeonly captures(none) %6) local_unnamed_addr #2 !dbg !2694 {
  %8 = alloca %struct.CpVec, align 16, !DIAssignID !2707
    #dbg_assign(i1 poison, !2705, !DIExpression(), !2707, ptr %8, !DIExpression(), !2708)
    #dbg_value(ptr %0, !2698, !DIExpression(), !2708)
    #dbg_value(ptr %1, !2699, !DIExpression(), !2708)
    #dbg_value(ptr %2, !2700, !DIExpression(), !2708)
    #dbg_value(i32 %3, !2701, !DIExpression(), !2708)
    #dbg_value(float %4, !2702, !DIExpression(), !2708)
    #dbg_value(ptr %5, !2703, !DIExpression(), !2708)
    #dbg_value(ptr %6, !2704, !DIExpression(), !2708)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !2709
  %9 = tail call float @Vec3_Dot(ptr noundef %1, ptr noundef %1) #7, !dbg !2710
    #dbg_value(float %9, !2706, !DIExpression(), !2708)
  %10 = fcmp olt float %9, %4, !dbg !2711
  br i1 %10, label %11, label %12, !dbg !2713

11:                                               ; preds = %7
  tail call void @Vec4_Copy(ptr noundef %5, ptr noundef %0) #7, !dbg !2714
  br label %21, !dbg !2716

12:                                               ; preds = %7
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef %2, ptr noundef %0) #7, !dbg !2717
  %13 = call float @Vec3_Dot(ptr noundef %1, ptr noundef nonnull %8) #7, !dbg !2718
  %14 = fdiv float %13, %9, !dbg !2719
  %15 = icmp eq i32 %3, 0, !dbg !2720
  %16 = fcmp olt float %14, 0.000000e+00, !dbg !2722
  %17 = fcmp olt float %14, 1.000000e+00, !dbg !2722
  %18 = select i1 %17, float %14, float 1.000000e+00, !dbg !2722
  %19 = select i1 %16, float 0.000000e+00, float %18, !dbg !2722
  %20 = select i1 %15, float %19, float %14, !dbg !2722
  store float %20, ptr %6, align 4, !dbg !2708
  call void @Vec4_Scale(ptr noundef %5, ptr noundef %1, float noundef %20) #7, !dbg !2723
  call void @Vec4_Add(ptr noundef %5, ptr noundef %5, ptr noundef %0) #7, !dbg !2724
  br label %21, !dbg !2725

21:                                               ; preds = %12, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !2725
  ret void, !dbg !2726
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColSeg_NearestParallel(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, i32 noundef %4, float noundef %5, ptr noundef %6, ptr noundef %7) local_unnamed_addr #2 !dbg !2727 {
  %9 = alloca [2 x float], align 4, !DIAssignID !2742
    #dbg_assign(i1 poison, !2739, !DIExpression(), !2742, ptr %9, !DIExpression(), !2743)
  %10 = alloca %struct.CpVec, align 16, !DIAssignID !2744
    #dbg_assign(i1 poison, !2740, !DIExpression(), !2744, ptr %10, !DIExpression(), !2743)
  %11 = alloca float, align 4, !DIAssignID !2745
    #dbg_assign(i1 poison, !2741, !DIExpression(), !2745, ptr %11, !DIExpression(), !2743)
    #dbg_value(ptr %0, !2731, !DIExpression(), !2743)
    #dbg_value(ptr %1, !2732, !DIExpression(), !2743)
    #dbg_value(ptr %2, !2733, !DIExpression(), !2743)
    #dbg_value(ptr %3, !2734, !DIExpression(), !2743)
    #dbg_value(i32 %4, !2735, !DIExpression(), !2743)
    #dbg_value(float %5, !2736, !DIExpression(), !2743)
    #dbg_value(ptr %6, !2737, !DIExpression(), !2743)
    #dbg_value(ptr %7, !2738, !DIExpression(), !2743)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !2746
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !2747
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #6, !dbg !2748
  call void @ColSeg_NearestOnLine(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef 1, float noundef %5, ptr noundef %6, ptr noundef nonnull %9) #8, !dbg !2749
  %12 = icmp eq i32 %4, 1, !dbg !2750
  br i1 %12, label %13, label %14, !dbg !2752

13:                                               ; preds = %8
  tail call void @Vec4_Copy(ptr noundef %7, ptr noundef %2) #7, !dbg !2753
  br label %64, !dbg !2755

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2756
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !2758
  call void @ColSeg_NearestOnLine(ptr noundef %0, ptr noundef %1, ptr noundef nonnull %15, i32 noundef 1, float noundef %5, ptr noundef nonnull %10, ptr noundef nonnull %16) #8, !dbg !2759
  %17 = load float, ptr %9, align 4, !dbg !2760
  %18 = fcmp olt float %17, 0.000000e+00, !dbg !2762
  %19 = load float, ptr %16, align 4
  %20 = fcmp olt float %19, 0.000000e+00
  %21 = select i1 %18, i1 %20, i1 false, !dbg !2763
  br i1 %21, label %22, label %26, !dbg !2763

22:                                               ; preds = %14
  call void @Vec4_Copy(ptr noundef %6, ptr noundef %0) #7, !dbg !2764
  %23 = fcmp olt float %17, %19, !dbg !2766
  br i1 %23, label %24, label %25, !dbg !2768

24:                                               ; preds = %22
  call void @Vec4_Copy(ptr noundef %7, ptr noundef nonnull %15) #7, !dbg !2769
  br label %64, !dbg !2771

25:                                               ; preds = %22
  call void @Vec4_Copy(ptr noundef %7, ptr noundef nonnull %2) #7, !dbg !2772
  br label %64

26:                                               ; preds = %14
  %27 = fcmp ogt float %17, 1.000000e+00, !dbg !2774
  %28 = fcmp ogt float %19, 1.000000e+00
  %29 = select i1 %27, i1 %28, i1 false, !dbg !2776
  br i1 %29, label %30, label %35, !dbg !2776

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2777
  call void @Vec4_Copy(ptr noundef %6, ptr noundef nonnull %31) #7, !dbg !2779
  %32 = fcmp olt float %17, %19, !dbg !2780
  br i1 %32, label %33, label %34, !dbg !2782

33:                                               ; preds = %30
  call void @Vec4_Copy(ptr noundef %7, ptr noundef nonnull %2) #7, !dbg !2783
  br label %64, !dbg !2785

34:                                               ; preds = %30
  call void @Vec4_Copy(ptr noundef %7, ptr noundef nonnull %15) #7, !dbg !2786
  br label %64

35:                                               ; preds = %26
  %36 = fcmp olt float %17, 1.000000e+00, !dbg !2788
  %37 = select i1 %36, float %17, float 1.000000e+00, !dbg !2790
  %38 = fcmp olt float %37, 0.000000e+00, !dbg !2791
  %39 = select i1 %38, float 0.000000e+00, float %37, !dbg !2792
  %40 = fcmp olt float %19, 1.000000e+00, !dbg !2793
  %41 = select i1 %40, float %19, float 1.000000e+00, !dbg !2794
  %42 = fcmp olt float %41, 0.000000e+00, !dbg !2795
  %43 = select i1 %42, float 0.000000e+00, float %41, !dbg !2796
  %44 = fadd float %39, %43, !dbg !2797
  %45 = fmul float %44, 5.000000e-01, !dbg !2798
    #dbg_assign(float %45, !2741, !DIExpression(), !2799, ptr %11, !DIExpression(), !2743)
  %46 = load float, ptr %0, align 16, !dbg !2800
  %47 = load float, ptr %1, align 16, !dbg !2801
  %48 = fmul float %45, %47, !dbg !2802
  %49 = fadd float %46, %48, !dbg !2803
  store float %49, ptr %6, align 16, !dbg !2804
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2805
  %51 = load float, ptr %50, align 4, !dbg !2805
  %52 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2806
  %53 = load float, ptr %52, align 4, !dbg !2806
  %54 = fmul float %45, %53, !dbg !2807
  %55 = fadd float %51, %54, !dbg !2808
  %56 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2809
  store float %55, ptr %56, align 4, !dbg !2810
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2811
  %58 = load float, ptr %57, align 8, !dbg !2811
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2812
  %60 = load float, ptr %59, align 8, !dbg !2812
  %61 = fmul float %45, %60, !dbg !2813
  %62 = fadd float %58, %61, !dbg !2814
  %63 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2815
  store float %62, ptr %63, align 8, !dbg !2816
  call void @ColSeg_NearestOnLine(ptr noundef nonnull %2, ptr noundef %3, ptr noundef nonnull %6, i32 noundef 1, float noundef %5, ptr noundef %7, ptr noundef nonnull %11) #8, !dbg !2817
  br label %64

64:                                               ; preds = %25, %24, %33, %34, %35, %13
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #6, !dbg !2818
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !2818
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !2818
  ret void, !dbg !2819
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColSeg_AdjustNearest(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, float noundef %4, float noundef %5, float noundef %6, ptr noundef %7, ptr noundef %8) local_unnamed_addr #2 !dbg !2820 {
  %10 = alloca float, align 4, !DIAssignID !2833
    #dbg_assign(i1 poison, !2829, !DIExpression(), !2833, ptr %10, !DIExpression(), !2834)
  %11 = alloca float, align 4, !DIAssignID !2835
    #dbg_assign(i1 poison, !2830, !DIExpression(), !2835, ptr %11, !DIExpression(), !2834)
    #dbg_value(ptr %0, !2824, !DIExpression(), !2834)
    #dbg_value(ptr %1, !2825, !DIExpression(), !2834)
    #dbg_value(ptr %2, !2826, !DIExpression(), !2834)
    #dbg_value(ptr %3, !2827, !DIExpression(), !2834)
    #dbg_value(float %4, !2828, !DIExpression(), !2834)
    #dbg_assign(float %5, !2829, !DIExpression(), !2836, ptr %10, !DIExpression(), !2834)
  store float %6, ptr %11, align 4, !DIAssignID !2837
    #dbg_assign(float %6, !2830, !DIExpression(), !2837, ptr %11, !DIExpression(), !2834)
    #dbg_value(ptr %7, !2831, !DIExpression(), !2834)
    #dbg_value(ptr %8, !2832, !DIExpression(), !2834)
  %12 = fcmp olt float %5, 0.000000e+00, !dbg !2838
  %13 = fcmp ogt float %5, 1.000000e+00
  %14 = or i1 %12, %13, !dbg !2840
  %15 = fcmp olt float %6, 0.000000e+00, !dbg !2841
  %16 = fcmp ogt float %6, 1.000000e+00
  %17 = or i1 %15, %16, !dbg !2841
  br i1 %14, label %18, label %70, !dbg !2840

18:                                               ; preds = %9
  %19 = fcmp olt float %5, 1.000000e+00, !dbg !2841
  %20 = select i1 %19, float %5, float 1.000000e+00, !dbg !2841
  %21 = fcmp olt float %20, 0.000000e+00, !dbg !2841
  %22 = select i1 %21, float 0.000000e+00, float %20, !dbg !2841
  %23 = load float, ptr %0, align 16, !dbg !2841
  %24 = load float, ptr %1, align 16, !dbg !2841
  %25 = fmul float %22, %24, !dbg !2841
  %26 = fadd float %23, %25, !dbg !2841
  store float %26, ptr %7, align 16, !dbg !2841
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2841
  %28 = load float, ptr %27, align 4, !dbg !2841
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2841
  %30 = load float, ptr %29, align 4, !dbg !2841
  %31 = fmul float %22, %30, !dbg !2841
  %32 = fadd float %28, %31, !dbg !2841
  %33 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2841
  store float %32, ptr %33, align 4, !dbg !2841
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2841
  %35 = load float, ptr %34, align 8, !dbg !2841
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2841
  %37 = load float, ptr %36, align 8, !dbg !2841
  %38 = fmul float %22, %37, !dbg !2841
  %39 = fadd float %35, %38, !dbg !2841
  %40 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2841
  store float %39, ptr %40, align 8, !dbg !2841
  br i1 %17, label %41, label %69, !dbg !2842

41:                                               ; preds = %18
    #dbg_assign(float %22, !2829, !DIExpression(), !2843, ptr %10, !DIExpression(), !2834)
  call void @ColSeg_NearestOnLine(ptr noundef %2, ptr noundef %3, ptr noundef nonnull %7, i32 noundef 1, float noundef %4, ptr noundef %8, ptr noundef nonnull %11) #8, !dbg !2844
  %42 = load float, ptr %11, align 4, !dbg !2846
  %43 = fcmp olt float %42, 0.000000e+00, !dbg !2848
  %44 = fcmp ogt float %42, 1.000000e+00
  %45 = or i1 %43, %44, !dbg !2849
  br i1 %45, label %46, label %94, !dbg !2849

46:                                               ; preds = %41
  %47 = fcmp olt float %42, 1.000000e+00, !dbg !2850
  %48 = select i1 %47, float %42, float 1.000000e+00, !dbg !2852
  %49 = fcmp olt float %48, 0.000000e+00, !dbg !2853
  %50 = select i1 %49, float 0.000000e+00, float %48, !dbg !2854
    #dbg_assign(float %50, !2830, !DIExpression(), !2855, ptr %11, !DIExpression(), !2834)
  %51 = load float, ptr %2, align 16, !dbg !2856
  %52 = load float, ptr %3, align 16, !dbg !2857
  %53 = fmul float %50, %52, !dbg !2858
  %54 = fadd float %51, %53, !dbg !2859
  store float %54, ptr %8, align 16, !dbg !2860
  %55 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2861
  %56 = load float, ptr %55, align 4, !dbg !2861
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2862
  %58 = load float, ptr %57, align 4, !dbg !2862
  %59 = fmul float %50, %58, !dbg !2863
  %60 = fadd float %56, %59, !dbg !2864
  %61 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !2865
  store float %60, ptr %61, align 4, !dbg !2866
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2867
  %63 = load float, ptr %62, align 8, !dbg !2867
  %64 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2868
  %65 = load float, ptr %64, align 8, !dbg !2868
  %66 = fmul float %50, %65, !dbg !2869
  %67 = fadd float %63, %66, !dbg !2870
  %68 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2871
  store float %67, ptr %68, align 8, !dbg !2872
  call void @ColSeg_NearestOnLine(ptr noundef nonnull %0, ptr noundef nonnull %1, ptr noundef nonnull %8, i32 noundef 0, float noundef %4, ptr noundef nonnull %7, ptr noundef nonnull %10) #8, !dbg !2873
  call void @ColSeg_NearestOnLine(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %7, i32 noundef 0, float noundef %4, ptr noundef nonnull %8, ptr noundef nonnull %11) #8, !dbg !2874
  br label %94, !dbg !2875

69:                                               ; preds = %18
    #dbg_assign(float %22, !2829, !DIExpression(), !2876, ptr %10, !DIExpression(), !2834)
  call void @ColSeg_NearestOnLine(ptr noundef %2, ptr noundef %3, ptr noundef nonnull %7, i32 noundef 0, float noundef %4, ptr noundef %8, ptr noundef nonnull %11) #8, !dbg !2877
  br label %94, !dbg !2880

70:                                               ; preds = %9
  br i1 %17, label %71, label %94, !dbg !2881

71:                                               ; preds = %70
  %72 = fcmp olt float %6, 1.000000e+00, !dbg !2883
  %73 = select i1 %72, float %6, float 1.000000e+00, !dbg !2885
  %74 = fcmp olt float %73, 0.000000e+00, !dbg !2886
  %75 = select i1 %74, float 0.000000e+00, float %73, !dbg !2887
    #dbg_assign(float %75, !2830, !DIExpression(), !2888, ptr %11, !DIExpression(), !2834)
  %76 = load float, ptr %2, align 16, !dbg !2889
  %77 = load float, ptr %3, align 16, !dbg !2890
  %78 = fmul float %75, %77, !dbg !2891
  %79 = fadd float %76, %78, !dbg !2892
  store float %79, ptr %8, align 16, !dbg !2893
  %80 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2894
  %81 = load float, ptr %80, align 4, !dbg !2894
  %82 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2895
  %83 = load float, ptr %82, align 4, !dbg !2895
  %84 = fmul float %75, %83, !dbg !2896
  %85 = fadd float %81, %84, !dbg !2897
  %86 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !2898
  store float %85, ptr %86, align 4, !dbg !2899
  %87 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2900
  %88 = load float, ptr %87, align 8, !dbg !2900
  %89 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2901
  %90 = load float, ptr %89, align 8, !dbg !2901
  %91 = fmul float %75, %90, !dbg !2902
  %92 = fadd float %88, %91, !dbg !2903
  %93 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2904
  store float %92, ptr %93, align 8, !dbg !2905
  call void @ColSeg_NearestOnLine(ptr noundef %0, ptr noundef %1, ptr noundef nonnull %8, i32 noundef 0, float noundef %4, ptr noundef %7, ptr noundef nonnull %10) #8, !dbg !2906
  br label %94, !dbg !2907

94:                                               ; preds = %69, %70, %71, %46, %41
  ret void, !dbg !2908
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColCapsule_Set(ptr noundef %0, ptr noundef %1, ptr noundef %2, float noundef %3) local_unnamed_addr #2 !dbg !2909 {
    #dbg_value(ptr %0, !2913, !DIExpression(), !2917)
    #dbg_value(ptr %1, !2914, !DIExpression(), !2917)
    #dbg_value(ptr %2, !2915, !DIExpression(), !2917)
    #dbg_value(float %3, !2916, !DIExpression(), !2917)
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %1) #7, !dbg !2918
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2919
  tail call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %2) #7, !dbg !2920
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2921
  store float %3, ptr %6, align 16, !dbg !2922
  ret void, !dbg !2923
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColSweep_FromCapsule(ptr noundef initializes((0, 48)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !2924 {
    #dbg_value(ptr %0, !2928, !DIExpression(), !2931)
    #dbg_value(ptr %1, !2929, !DIExpression(), !2931)
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %0, ptr noundef nonnull align 16 dereferenceable(48) %1, i64 48, i1 false), !dbg !2932
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2933
  tail call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %0) #7, !dbg !2934
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2935
  %5 = load float, ptr %4, align 16, !dbg !2936
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2937
  store float %5, ptr %6, align 16, !dbg !2938
  %7 = fmul float %5, %5, !dbg !2939
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2940
  store float %7, ptr %8, align 4, !dbg !2941
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !2942
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2943
  tail call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef nonnull %10, ptr noundef nonnull %0) #7, !dbg !2944
  %11 = tail call float @Vec3_Dot(ptr noundef nonnull %9, ptr noundef nonnull %9) #7, !dbg !2945
  %12 = tail call float @Port_sqrtf(float noundef %11) #7, !dbg !2946
    #dbg_value(float %12, !2930, !DIExpression(), !2931)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !2947
  store float %12, ptr %13, align 16, !dbg !2948
  %14 = fcmp ogt float %12, 0.000000e+00, !dbg !2949
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !2951
  br i1 %14, label %16, label %18, !dbg !2952

16:                                               ; preds = %2
  %17 = fdiv float 1.000000e+00, %12, !dbg !2953
  tail call void @Vec4_Scale(ptr noundef nonnull %15, ptr noundef nonnull %9, float noundef %17) #7, !dbg !2955
  br label %22, !dbg !2956

18:                                               ; preds = %2
  store float 0.000000e+00, ptr %15, align 16, !dbg !2957
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !2959
  store float 0.000000e+00, ptr %19, align 4, !dbg !2960
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !2961
  store float 0.000000e+00, ptr %20, align 8, !dbg !2962
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !2963
  store float 1.000000e+00, ptr %21, align 4, !dbg !2964
  br label %22

22:                                               ; preds = %18, %16
  ret void, !dbg !2965
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @ColPlane_DistPoint(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !2966 {
    #dbg_value(ptr %0, !2968, !DIExpression(), !2970)
    #dbg_value(ptr %1, !2969, !DIExpression(), !2970)
  %3 = tail call float @Vec3_Dot(ptr noundef %0, ptr noundef %1) #7, !dbg !2971
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2972
  %5 = load float, ptr %4, align 4, !dbg !2972
  %6 = fsub float %3, %5, !dbg !2973
  ret float %6, !dbg !2974
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColSeg_Set2(ptr noundef writeonly captures(none) initializes((0, 32)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !2975 {
    #dbg_value(ptr %0, !2979, !DIExpression(), !2982)
    #dbg_value(ptr %1, !2980, !DIExpression(), !2982)
    #dbg_value(ptr %2, !2981, !DIExpression(), !2982)
  %4 = load float, ptr %1, align 16, !dbg !2983
  store float %4, ptr %0, align 16, !dbg !2984
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2985
  %6 = load float, ptr %5, align 4, !dbg !2986
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2987
  store float %6, ptr %7, align 4, !dbg !2988
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2989
  %9 = load float, ptr %8, align 8, !dbg !2990
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2991
  store float %9, ptr %10, align 8, !dbg !2992
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2993
  store float 1.000000e+00, ptr %11, align 4, !dbg !2994
  %12 = load float, ptr %2, align 16, !dbg !2995
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2996
  store float %12, ptr %13, align 16, !dbg !2997
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2998
  %15 = load float, ptr %14, align 4, !dbg !2999
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3000
  store float %15, ptr %16, align 4, !dbg !3001
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3002
  %18 = load float, ptr %17, align 8, !dbg !3003
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3004
  store float %18, ptr %19, align 8, !dbg !3005
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3006
  store float 1.000000e+00, ptr %20, align 4, !dbg !3007
  ret void, !dbg !3008
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColSeg_Set(ptr noundef writeonly captures(none) initializes((0, 32)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !3009 {
    #dbg_value(ptr %0, !3011, !DIExpression(), !3014)
    #dbg_value(ptr %1, !3012, !DIExpression(), !3014)
    #dbg_value(ptr %2, !3013, !DIExpression(), !3014)
  %4 = load float, ptr %1, align 16, !dbg !3015
  store float %4, ptr %0, align 16, !dbg !3016
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3017
  %6 = load float, ptr %5, align 4, !dbg !3018
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3019
  store float %6, ptr %7, align 4, !dbg !3020
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3021
  %9 = load float, ptr %8, align 8, !dbg !3022
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3023
  store float %9, ptr %10, align 8, !dbg !3024
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3025
  store float 1.000000e+00, ptr %11, align 4, !dbg !3026
  %12 = load float, ptr %2, align 16, !dbg !3027
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3028
  store float %12, ptr %13, align 16, !dbg !3029
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3030
  %15 = load float, ptr %14, align 4, !dbg !3031
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3032
  store float %15, ptr %16, align 4, !dbg !3033
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3034
  %18 = load float, ptr %17, align 8, !dbg !3035
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3036
  store float %18, ptr %19, align 8, !dbg !3037
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3038
  store float 1.000000e+00, ptr %20, align 4, !dbg !3039
  ret void, !dbg !3040
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColSeg_GetMidpoint(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !3041 {
    #dbg_value(ptr %0, !3045, !DIExpression(), !3047)
    #dbg_value(ptr %1, !3046, !DIExpression(), !3047)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %0) #7, !dbg !3048
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3049
  tail call void @Vec4_Add(ptr noundef %1, ptr noundef %1, ptr noundef nonnull %3) #7, !dbg !3050
  tail call void @Vec4_Scale(ptr noundef %1, ptr noundef %1, float noundef 5.000000e-01) #7, !dbg !3051
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3052
  store float 1.000000e+00, ptr %4, align 4, !dbg !3053
  ret void, !dbg !3054
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColSphere_Set(ptr noundef writeonly captures(none) initializes((0, 24)) %0, ptr noundef readonly captures(none) %1, float noundef %2) local_unnamed_addr #0 !dbg !3055 {
    #dbg_value(ptr %0, !3059, !DIExpression(), !3062)
    #dbg_value(ptr %1, !3060, !DIExpression(), !3062)
    #dbg_value(float %2, !3061, !DIExpression(), !3062)
  %4 = load float, ptr %1, align 16, !dbg !3063
  store float %4, ptr %0, align 16, !dbg !3064
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3065
  %6 = load float, ptr %5, align 4, !dbg !3066
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3067
  store float %6, ptr %7, align 4, !dbg !3068
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3069
  %9 = load float, ptr %8, align 8, !dbg !3070
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3071
  store float %9, ptr %10, align 8, !dbg !3072
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3073
  store float 1.000000e+00, ptr %11, align 4, !dbg !3074
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3075
  store float %2, ptr %12, align 16, !dbg !3076
  %13 = fmul float %2, %2, !dbg !3077
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3078
  store float %13, ptr %14, align 4, !dbg !3079
  ret void, !dbg !3080
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColTri_Set(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) local_unnamed_addr #2 !dbg !3081 {
    #dbg_value(ptr %0, !3085, !DIExpression(), !3090)
    #dbg_value(ptr %1, !3086, !DIExpression(), !3090)
    #dbg_value(ptr %2, !3087, !DIExpression(), !3090)
    #dbg_value(ptr %3, !3088, !DIExpression(), !3090)
    #dbg_value(ptr %4, !3089, !DIExpression(), !3090)
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %1) #7, !dbg !3091
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3092
  tail call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %2) #7, !dbg !3093
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3094
  tail call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef %3) #7, !dbg !3095
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3096
  tail call void @Vec4_Copy(ptr noundef nonnull %8, ptr noundef %4) #7, !dbg !3097
  ret void, !dbg !3098
}

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!21, !22, !23, !24, !25, !26, !27}
!llvm.ident = !{!28}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/col_b.c", directory: "/src")
!2 = !{!3, !15}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpVec", file: !5, line: 34, baseType: !6)
!5 = !DIFile(filename: "include/battle/col_b.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpVec", file: !5, line: 29, size: 128, align: 128, elements: !7)
!7 = !{!8, !12, !13, !14}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !6, file: !5, line: 30, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !6, file: !5, line: 31, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !6, file: !5, line: 32, baseType: !9, size: 32, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !6, file: !5, line: 33, baseType: !9, size: 32, offset: 96)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpSeg", file: !5, line: 59, baseType: !17)
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpSeg", file: !5, line: 56, size: 256, elements: !18)
!18 = !{!19, !20}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !17, file: !5, line: 57, baseType: !4, size: 128, align: 128)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !17, file: !5, line: 58, baseType: !4, size: 128, align: 128, offset: 128)
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 2}
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"uwtable", i32 2}
!26 = !{i32 1, !"MaxTLSAlign", i32 65536}
!27 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!28 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!29 = distinct !DISubprogram(name: "ColLine2_Intersect", scope: !30, file: !30, line: 74, type: !31, scopeLine: 74, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !36, keyInstructions: true)
!30 = !DIFile(filename: "src/battle/col_b.c", directory: "/src")
!31 = !DISubroutineType(types: !32)
!32 = !{!33, !35, !35, !35, !35, !35}
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !34)
!34 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!36 = !{!37, !38, !39, !40, !41, !42, !43, !44}
!37 = !DILocalVariable(name: "p", arg: 1, scope: !29, file: !30, line: 74, type: !35)
!38 = !DILocalVariable(name: "q", arg: 2, scope: !29, file: !30, line: 74, type: !35)
!39 = !DILocalVariable(name: "r", arg: 3, scope: !29, file: !30, line: 74, type: !35)
!40 = !DILocalVariable(name: "s", arg: 4, scope: !29, file: !30, line: 74, type: !35)
!41 = !DILocalVariable(name: "t", arg: 5, scope: !29, file: !30, line: 74, type: !35)
!42 = !DILocalVariable(name: "d1", scope: !29, file: !30, line: 75, type: !4)
!43 = !DILocalVariable(name: "d2", scope: !29, file: !30, line: 76, type: !4)
!44 = !DILocalVariable(name: "det", scope: !29, file: !30, line: 77, type: !9)
!45 = !DILocation(line: 0, scope: !29)
!46 = !DILocation(line: 79, column: 12, scope: !29)
!47 = !DILocation(line: 79, column: 19, scope: !29)
!48 = !DILocation(line: 79, column: 17, scope: !29, atomGroup: 1, atomRank: 2)
!49 = !DILocation(line: 80, column: 12, scope: !29)
!50 = !DILocation(line: 80, column: 19, scope: !29)
!51 = !DILocation(line: 80, column: 17, scope: !29, atomGroup: 2, atomRank: 2)
!52 = !DILocation(line: 81, column: 12, scope: !29)
!53 = !DILocation(line: 81, column: 19, scope: !29)
!54 = !DILocation(line: 81, column: 17, scope: !29, atomGroup: 3, atomRank: 2)
!55 = !DILocation(line: 82, column: 12, scope: !29)
!56 = !DILocation(line: 82, column: 19, scope: !29)
!57 = !DILocation(line: 82, column: 17, scope: !29, atomGroup: 4, atomRank: 2)
!58 = !DILocation(line: 83, column: 16, scope: !29)
!59 = !DILocation(line: 83, column: 30, scope: !29)
!60 = !DILocation(line: 83, column: 23, scope: !29, atomGroup: 5, atomRank: 2)
!61 = !DILocation(line: 84, column: 13, scope: !62, atomGroup: 6, atomRank: 2)
!62 = distinct !DILexicalBlock(scope: !29, file: !30, line: 84, column: 9)
!63 = !DILocation(line: 84, column: 13, scope: !62, atomGroup: 6, atomRank: 1)
!64 = !DILocation(line: 87, column: 11, scope: !65, atomGroup: 8, atomRank: 2)
!65 = distinct !DILexicalBlock(scope: !29, file: !30, line: 87, column: 9)
!66 = !DILocation(line: 87, column: 11, scope: !65, atomGroup: 8, atomRank: 1)
!67 = !DILocation(line: 88, column: 28, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !30, line: 87, column: 17)
!69 = !DILocation(line: 88, column: 20, scope: !68)
!70 = !DILocation(line: 88, column: 51, scope: !68)
!71 = !DILocation(line: 88, column: 43, scope: !68)
!72 = !DILocation(line: 88, column: 36, scope: !68)
!73 = !DILocation(line: 88, column: 60, scope: !68, atomGroup: 9, atomRank: 2)
!74 = !DILocation(line: 88, column: 12, scope: !68, atomGroup: 9, atomRank: 1)
!75 = !DILocation(line: 89, column: 5, scope: !68)
!76 = !DILocation(line: 91, column: 1, scope: !29, atomGroup: 11, atomRank: 1)
!77 = distinct !DISubprogram(name: "ColSweep_TestTri", scope: !30, file: !30, line: 107, type: !78, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !117, keyInstructions: true)
!78 = !DISubroutineType(types: !79)
!79 = !{!33, !80, !109, !116, !35}
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpSweep", file: !5, line: 90, baseType: !82)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpSweep", file: !5, line: 84, size: 1024, elements: !83)
!83 = !{!84, !95, !106, !107, !108}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !82, file: !5, line: 85, baseType: !85, size: 384)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpCapsule", file: !5, line: 73, baseType: !86)
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpCapsule", file: !5, line: 68, size: 384, elements: !87)
!87 = !{!88, !89, !90, !91}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !86, file: !5, line: 69, baseType: !4, size: 128, align: 128)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !86, file: !5, line: 70, baseType: !4, size: 128, align: 128, offset: 128)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !86, file: !5, line: 71, baseType: !9, size: 32, offset: 256)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !86, file: !5, line: 72, baseType: !92, size: 96, offset: 288)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 3)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "sphere", scope: !82, file: !5, line: 86, baseType: !96, size: 256, offset: 384)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpSphere", file: !5, line: 53, baseType: !97)
!97 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpSphere", file: !5, line: 48, size: 256, elements: !98)
!98 = !{!99, !100, !101, !102}
!99 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !97, file: !5, line: 49, baseType: !4, size: 128, align: 128)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !97, file: !5, line: 50, baseType: !9, size: 32, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSq", scope: !97, file: !5, line: 51, baseType: !9, size: 32, offset: 160)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !97, file: !5, line: 52, baseType: !103, size: 64, offset: 192)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 64, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 2)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "delta", scope: !82, file: !5, line: 87, baseType: !4, size: 128, align: 128, offset: 640)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !82, file: !5, line: 88, baseType: !4, size: 128, align: 128, offset: 768)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !82, file: !5, line: 89, baseType: !9, size: 32, offset: 896)
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 64)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpTri", file: !5, line: 81, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpTri", file: !5, line: 78, size: 512, elements: !112)
!112 = !{!113, !115}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !111, file: !5, line: 79, baseType: !114, size: 384, align: 128)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 384, align: 128, elements: !93)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !111, file: !5, line: 80, baseType: !4, size: 128, align: 128, offset: 384)
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!117 = !{!118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !162, !167, !170, !171, !172, !173, !174, !175, !176}
!118 = !DILocalVariable(name: "sw", arg: 1, scope: !77, file: !30, line: 107, type: !80)
!119 = !DILocalVariable(name: "tri", arg: 2, scope: !77, file: !30, line: 107, type: !109)
!120 = !DILocalVariable(name: "pos", arg: 3, scope: !77, file: !30, line: 107, type: !116)
!121 = !DILocalVariable(name: "dist", arg: 4, scope: !77, file: !30, line: 107, type: !35)
!122 = !DILocalVariable(name: "off", scope: !77, file: !30, line: 108, type: !4)
!123 = !DILocalVariable(name: "dir", scope: !77, file: !30, line: 109, type: !4)
!124 = !DILocalVariable(name: "plane", scope: !77, file: !30, line: 110, type: !4)
!125 = !DILocalVariable(name: "p", scope: !77, file: !30, line: 111, type: !4)
!126 = !DILocalVariable(name: "q", scope: !77, file: !30, line: 112, type: !4)
!127 = !DILocalVariable(name: "e", scope: !77, file: !30, line: 113, type: !4)
!128 = !DILocalVariable(name: "a", scope: !77, file: !30, line: 114, type: !129)
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpVecA", file: !5, line: 39, baseType: !130)
!130 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpVecA", file: !5, line: 37, size: 128, align: 128, elements: !131)
!131 = !{!132}
!132 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !130, file: !5, line: 38, baseType: !133, size: 128)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 4)
!136 = !DILocalVariable(name: "b", scope: !77, file: !30, line: 115, type: !129)
!137 = !DILocalVariable(name: "pl", scope: !77, file: !30, line: 116, type: !4)
!138 = !DILocalVariable(name: "c", scope: !77, file: !30, line: 117, type: !4)
!139 = !DILocalVariable(name: "proj", scope: !77, file: !30, line: 118, type: !4)
!140 = !DILocalVariable(name: "near", scope: !77, file: !30, line: 119, type: !4)
!141 = !DILocalVariable(name: "n2", scope: !77, file: !30, line: 120, type: !4)
!142 = !DILocalVariable(name: "hit", scope: !77, file: !30, line: 121, type: !129)
!143 = !DILocalVariable(name: "hit2", scope: !77, file: !30, line: 122, type: !129)
!144 = !DILocalVariable(name: "p0", scope: !77, file: !30, line: 123, type: !129)
!145 = !DILocalVariable(name: "p1", scope: !77, file: !30, line: 124, type: !129)
!146 = !DILocalVariable(name: "p2", scope: !77, file: !30, line: 125, type: !129)
!147 = !DILocalVariable(name: "p3", scope: !77, file: !30, line: 126, type: !129)
!148 = !DILocalVariable(name: "at", scope: !77, file: !30, line: 127, type: !4)
!149 = !DILocalVariable(name: "va", scope: !77, file: !30, line: 128, type: !4)
!150 = !DILocalVariable(name: "vb", scope: !77, file: !30, line: 129, type: !4)
!151 = !DILocalVariable(name: "cnt", scope: !77, file: !30, line: 130, type: !33)
!152 = !DILocalVariable(name: "t0", scope: !77, file: !30, line: 131, type: !9)
!153 = !DILocalVariable(name: "t1", scope: !77, file: !30, line: 132, type: !9)
!154 = !DILocalVariable(name: "t", scope: !77, file: !30, line: 133, type: !9)
!155 = !DILocalVariable(name: "kind", scope: !77, file: !30, line: 134, type: !33)
!156 = !DILocalVariable(name: "best", scope: !77, file: !30, line: 135, type: !9)
!157 = !DILocalVariable(name: "h", scope: !77, file: !30, line: 136, type: !9)
!158 = !DILocalVariable(name: "i", scope: !77, file: !30, line: 137, type: !33)
!159 = !DILocalVariable(name: "dn", scope: !160, file: !30, line: 152, type: !9)
!160 = distinct !DILexicalBlock(scope: !161, file: !30, line: 151, column: 32)
!161 = distinct !DILexicalBlock(scope: !77, file: !30, line: 151, column: 9)
!162 = !DILocalVariable(name: "m", scope: !163, file: !30, line: 176, type: !9)
!163 = distinct !DILexicalBlock(scope: !164, file: !30, line: 175, column: 70)
!164 = distinct !DILexicalBlock(scope: !165, file: !30, line: 175, column: 13)
!165 = distinct !DILexicalBlock(scope: !166, file: !30, line: 169, column: 29)
!166 = distinct !DILexicalBlock(scope: !77, file: !30, line: 169, column: 5)
!167 = !DILocalVariable(name: "rad", scope: !168, file: !30, line: 195, type: !9)
!168 = distinct !DILexicalBlock(scope: !169, file: !30, line: 194, column: 29)
!169 = distinct !DILexicalBlock(scope: !77, file: !30, line: 194, column: 5)
!170 = !DILocalVariable(name: "d", scope: !168, file: !30, line: 196, type: !9)
!171 = !DILocalVariable(name: "ax", scope: !168, file: !30, line: 197, type: !9)
!172 = !DILocalVariable(name: "ay", scope: !168, file: !30, line: 198, type: !9)
!173 = !DILocalVariable(name: "az", scope: !168, file: !30, line: 199, type: !9)
!174 = !DILocalVariable(name: "i0", scope: !168, file: !30, line: 200, type: !33)
!175 = !DILocalVariable(name: "i1", scope: !168, file: !30, line: 201, type: !33)
!176 = !DILocalVariable(name: "j", scope: !168, file: !30, line: 203, type: !33)
!177 = distinct !DIAssignID()
!178 = !DILocalVariable(name: "e0", scope: !179, file: !30, line: 1264, type: !4)
!179 = distinct !DISubprogram(name: "ColPlane_FromPoints", scope: !30, file: !30, line: 1263, type: !180, scopeLine: 1263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !182, keyInstructions: true)
!180 = !DISubroutineType(types: !181)
!181 = !{null, !116, !116, !116, !116}
!182 = !{!183, !184, !185, !186, !178, !187, !188}
!183 = !DILocalVariable(name: "plane", arg: 1, scope: !179, file: !30, line: 1263, type: !116)
!184 = !DILocalVariable(name: "a", arg: 2, scope: !179, file: !30, line: 1263, type: !116)
!185 = !DILocalVariable(name: "b", arg: 3, scope: !179, file: !30, line: 1263, type: !116)
!186 = !DILocalVariable(name: "c", arg: 4, scope: !179, file: !30, line: 1263, type: !116)
!187 = !DILocalVariable(name: "e1", scope: !179, file: !30, line: 1265, type: !4)
!188 = !DILocalVariable(name: "n", scope: !179, file: !30, line: 1266, type: !4)
!189 = !DILocation(line: 0, scope: !179, inlinedAt: !190)
!190 = distinct !DILocation(line: 214, column: 9, scope: !168)
!191 = distinct !DIAssignID()
!192 = distinct !DIAssignID()
!193 = distinct !DIAssignID()
!194 = !DILocation(line: 0, scope: !77)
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
!208 = distinct !DIAssignID()
!209 = distinct !DIAssignID()
!210 = distinct !DIAssignID()
!211 = distinct !DIAssignID()
!212 = distinct !DIAssignID()
!213 = distinct !DIAssignID()
!214 = distinct !DIAssignID()
!215 = distinct !DIAssignID()
!216 = distinct !DIAssignID()
!217 = distinct !DIAssignID()
!218 = distinct !DIAssignID()
!219 = distinct !DIAssignID()
!220 = !DILocation(line: 108, column: 5, scope: !77)
!221 = !DILocation(line: 109, column: 5, scope: !77)
!222 = !DILocation(line: 110, column: 5, scope: !77)
!223 = !DILocation(line: 111, column: 5, scope: !77)
!224 = !DILocation(line: 112, column: 5, scope: !77)
!225 = !DILocation(line: 113, column: 5, scope: !77)
!226 = !DILocation(line: 114, column: 5, scope: !77)
!227 = !DILocation(line: 115, column: 5, scope: !77)
!228 = !DILocation(line: 116, column: 5, scope: !77)
!229 = !DILocation(line: 117, column: 5, scope: !77)
!230 = !DILocation(line: 118, column: 5, scope: !77)
!231 = !DILocation(line: 119, column: 5, scope: !77)
!232 = !DILocation(line: 120, column: 5, scope: !77)
!233 = !DILocation(line: 121, column: 5, scope: !77)
!234 = !DILocation(line: 122, column: 5, scope: !77)
!235 = !DILocation(line: 123, column: 5, scope: !77)
!236 = !DILocation(line: 124, column: 5, scope: !77)
!237 = !DILocation(line: 125, column: 5, scope: !77)
!238 = !DILocation(line: 126, column: 5, scope: !77)
!239 = !DILocation(line: 127, column: 5, scope: !77)
!240 = !DILocation(line: 128, column: 5, scope: !77)
!241 = !DILocation(line: 129, column: 5, scope: !77)
!242 = !DILocation(line: 130, column: 5, scope: !77)
!243 = !DILocation(line: 131, column: 5, scope: !77)
!244 = !DILocation(line: 132, column: 5, scope: !77)
!245 = !DILocation(line: 133, column: 5, scope: !77)
!246 = !DILocation(line: 139, column: 26, scope: !77)
!247 = !DILocation(line: 139, column: 5, scope: !77)
!248 = !DILocation(line: 140, column: 30, scope: !249)
!249 = distinct !DILexicalBlock(scope: !77, file: !30, line: 140, column: 9)
!250 = !DILocation(line: 140, column: 9, scope: !249)
!251 = !DILocation(line: 140, column: 35, scope: !249, atomGroup: 1, atomRank: 2)
!252 = !DILocation(line: 140, column: 35, scope: !249, atomGroup: 1, atomRank: 1)
!253 = !DILocation(line: 144, column: 5, scope: !77)
!254 = !DILocation(line: 145, column: 22, scope: !77)
!255 = !DILocation(line: 145, column: 15, scope: !77, atomGroup: 4, atomRank: 2)
!256 = !DILocation(line: 145, column: 13, scope: !77, atomGroup: 4, atomRank: 1)
!257 = distinct !DIAssignID()
!258 = !DILocation(line: 147, column: 31, scope: !77)
!259 = !DILocation(line: 147, column: 9, scope: !77)
!260 = !DILocation(line: 147, column: 51, scope: !77)
!261 = !DILocation(line: 147, column: 43, scope: !77, atomGroup: 6, atomRank: 2)
!262 = !DILocation(line: 148, column: 25, scope: !263)
!263 = distinct !DILexicalBlock(scope: !77, file: !30, line: 148, column: 9)
!264 = !DILocation(line: 148, column: 13, scope: !263)
!265 = !DILocation(line: 148, column: 11, scope: !263, atomGroup: 7, atomRank: 2)
!266 = !DILocation(line: 148, column: 11, scope: !263, atomGroup: 7, atomRank: 1)
!267 = !DILocation(line: 151, column: 11, scope: !161, atomGroup: 9, atomRank: 2)
!268 = !DILocation(line: 151, column: 11, scope: !161, atomGroup: 9, atomRank: 1)
!269 = !DILocation(line: 155, column: 14, scope: !160, atomGroup: 11, atomRank: 2)
!270 = !DILocation(line: 0, scope: !160)
!271 = !DILocation(line: 156, column: 16, scope: !272, atomGroup: 12, atomRank: 2)
!272 = distinct !DILexicalBlock(scope: !160, file: !30, line: 156, column: 13)
!273 = !DILocation(line: 156, column: 16, scope: !272, atomGroup: 12, atomRank: 1)
!274 = !DILocation(line: 154, column: 11, scope: !160, atomGroup: 10, atomRank: 2)
!275 = !DILocation(line: 157, column: 17, scope: !276)
!276 = distinct !DILexicalBlock(scope: !272, file: !30, line: 156, column: 27)
!277 = !DILocation(line: 157, column: 20, scope: !276, atomGroup: 13, atomRank: 2)
!278 = !DILocation(line: 158, column: 34, scope: !276)
!279 = !DILocation(line: 158, column: 42, scope: !276)
!280 = !DILocation(line: 158, column: 44, scope: !276)
!281 = !DILocation(line: 158, column: 36, scope: !276, atomGroup: 14, atomRank: 2)
!282 = !DILocation(line: 158, column: 17, scope: !276, atomGroup: 14, atomRank: 1)
!283 = distinct !DIAssignID()
!284 = !DILocation(line: 159, column: 34, scope: !276)
!285 = !DILocation(line: 159, column: 42, scope: !276)
!286 = !DILocation(line: 159, column: 44, scope: !276)
!287 = !DILocation(line: 159, column: 36, scope: !276, atomGroup: 15, atomRank: 2)
!288 = !DILocation(line: 159, column: 15, scope: !276)
!289 = !DILocation(line: 159, column: 17, scope: !276, atomGroup: 15, atomRank: 1)
!290 = distinct !DIAssignID()
!291 = !DILocation(line: 160, column: 34, scope: !276)
!292 = !DILocation(line: 160, column: 42, scope: !276)
!293 = !DILocation(line: 160, column: 44, scope: !276)
!294 = !DILocation(line: 160, column: 36, scope: !276, atomGroup: 16, atomRank: 2)
!295 = !DILocation(line: 160, column: 15, scope: !276)
!296 = !DILocation(line: 160, column: 17, scope: !276, atomGroup: 16, atomRank: 1)
!297 = distinct !DIAssignID()
!298 = !DILocation(line: 161, column: 15, scope: !276)
!299 = !DILocation(line: 161, column: 17, scope: !276, atomGroup: 17, atomRank: 1)
!300 = distinct !DIAssignID()
!301 = !DILocation(line: 162, column: 17, scope: !302)
!302 = distinct !DILexicalBlock(scope: !276, file: !30, line: 162, column: 17)
!303 = !DILocation(line: 162, column: 17, scope: !302, atomGroup: 18, atomRank: 2)
!304 = !DILocation(line: 162, column: 47, scope: !302, atomGroup: 18, atomRank: 1)
!305 = !DILocation(line: 163, column: 17, scope: !306)
!306 = distinct !DILexicalBlock(scope: !302, file: !30, line: 162, column: 60)
!307 = !DILocation(line: 166, column: 13, scope: !306)
!308 = !DILocation(line: 169, column: 5, scope: !77, atomGroup: 118, atomRank: 1)
!309 = !DILocation(line: 269, column: 14, scope: !310, atomGroup: 90, atomRank: 2)
!310 = distinct !DILexicalBlock(scope: !77, file: !30, line: 269, column: 9)
!311 = !DILocation(line: 194, column: 5, scope: !77, atomGroup: 120, atomRank: 1)
!312 = !DILocation(line: 194, column: 5, scope: !77)
!313 = !DILocation(line: 170, column: 12, scope: !165, atomGroup: 25, atomRank: 1)
!314 = distinct !DIAssignID()
!315 = !DILocation(line: 171, column: 12, scope: !165, atomGroup: 26, atomRank: 1)
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 172, column: 24, scope: !165)
!318 = !DILocation(line: 172, column: 9, scope: !165)
!319 = !DILocation(line: 173, column: 9, scope: !165)
!320 = !DILocation(line: 174, column: 9, scope: !165)
!321 = !DILocation(line: 175, column: 13, scope: !164)
!322 = !DILocation(line: 175, column: 13, scope: !164, atomGroup: 27, atomRank: 2)
!323 = !DILocation(line: 175, column: 13, scope: !164, atomGroup: 27, atomRank: 1)
!324 = !DILocation(line: 176, column: 21, scope: !163, atomGroup: 28, atomRank: 2)
!325 = !DILocation(line: 0, scope: !163)
!326 = !DILocation(line: 178, column: 17, scope: !327)
!327 = distinct !DILexicalBlock(scope: !163, file: !30, line: 178, column: 17)
!328 = !DILocation(line: 178, column: 20, scope: !327, atomGroup: 29, atomRank: 2)
!329 = !DILocation(line: 178, column: 20, scope: !327, atomGroup: 29, atomRank: 1)
!330 = !DILocation(line: 181, column: 19, scope: !331, atomGroup: 31, atomRank: 2)
!331 = distinct !DILexicalBlock(scope: !163, file: !30, line: 181, column: 17)
!332 = !DILocation(line: 181, column: 19, scope: !331, atomGroup: 31, atomRank: 1)
!333 = !DILocation(line: 186, column: 28, scope: !334)
!334 = distinct !DILexicalBlock(scope: !335, file: !30, line: 184, column: 27)
!335 = distinct !DILexicalBlock(scope: !163, file: !30, line: 184, column: 17)
!336 = !DILocation(line: 186, column: 34, scope: !334)
!337 = !DILocation(line: 186, column: 36, scope: !334)
!338 = !DILocation(line: 186, column: 30, scope: !334, atomGroup: 35, atomRank: 2)
!339 = !DILocation(line: 186, column: 24, scope: !334, atomGroup: 35, atomRank: 1)
!340 = distinct !DIAssignID()
!341 = !DILocation(line: 187, column: 28, scope: !334)
!342 = !DILocation(line: 187, column: 34, scope: !334)
!343 = !DILocation(line: 187, column: 36, scope: !334)
!344 = !DILocation(line: 187, column: 30, scope: !334, atomGroup: 36, atomRank: 2)
!345 = !DILocation(line: 187, column: 24, scope: !334, atomGroup: 36, atomRank: 1)
!346 = distinct !DIAssignID()
!347 = !DILocation(line: 188, column: 28, scope: !334)
!348 = !DILocation(line: 188, column: 34, scope: !334)
!349 = !DILocation(line: 188, column: 36, scope: !334)
!350 = !DILocation(line: 188, column: 30, scope: !334, atomGroup: 37, atomRank: 2)
!351 = !DILocation(line: 188, column: 24, scope: !334, atomGroup: 37, atomRank: 1)
!352 = distinct !DIAssignID()
!353 = !DILocation(line: 190, column: 17, scope: !334)
!354 = !DILocation(line: 191, column: 13, scope: !334)
!355 = !DILocation(line: 164, column: 22, scope: !306, atomGroup: 20, atomRank: 1)
!356 = !DILocation(line: 165, column: 22, scope: !306, atomGroup: 21, atomRank: 1)
!357 = !DILocation(line: 169, column: 25, scope: !166, atomGroup: 39, atomRank: 2)
!358 = !DILocation(line: 169, column: 19, scope: !166, atomGroup: 23, atomRank: 1)
!359 = !DILocation(line: 169, column: 5, scope: !77, atomGroup: 24, atomRank: 1)
!360 = distinct !{!360, !361, !362}
!361 = !DILocation(line: 169, column: 5, scope: !77)
!362 = !DILocation(line: 193, column: 5, scope: !77)
!363 = !DILocation(line: 205, column: 49, scope: !168)
!364 = !DILocation(line: 205, column: 9, scope: !168)
!365 = !DILocation(line: 206, column: 15, scope: !168, atomGroup: 44, atomRank: 2)
!366 = !DILocation(line: 0, scope: !168)
!367 = !DILocation(line: 207, column: 15, scope: !368, atomGroup: 45, atomRank: 2)
!368 = distinct !DILexicalBlock(scope: !168, file: !30, line: 207, column: 13)
!369 = !DILocation(line: 210, column: 49, scope: !168)
!370 = !DILocation(line: 207, column: 15, scope: !368, atomGroup: 45, atomRank: 1)
!371 = !DILocation(line: 210, column: 9, scope: !168)
!372 = !DILocation(line: 213, column: 9, scope: !168)
!373 = !DILocation(line: 1264, column: 5, scope: !179, inlinedAt: !190)
!374 = !DILocation(line: 1265, column: 5, scope: !179, inlinedAt: !190)
!375 = !DILocation(line: 1266, column: 5, scope: !179, inlinedAt: !190)
!376 = !DILocation(line: 1268, column: 5, scope: !179, inlinedAt: !190)
!377 = !DILocation(line: 1269, column: 5, scope: !179, inlinedAt: !190)
!378 = !DILocation(line: 1270, column: 5, scope: !179, inlinedAt: !190)
!379 = !DILocation(line: 1271, column: 5, scope: !179, inlinedAt: !190)
!380 = !DILocation(line: 1272, column: 5, scope: !179, inlinedAt: !190)
!381 = !DILocation(line: 1273, column: 17, scope: !179, inlinedAt: !190)
!382 = !DILocation(line: 1273, column: 16, scope: !179, inlinedAt: !190, atomGroup: 1, atomRank: 2)
!383 = !DILocation(line: 1273, column: 14, scope: !179, inlinedAt: !190, atomGroup: 1, atomRank: 1)
!384 = distinct !DIAssignID()
!385 = !DILocation(line: 1274, column: 1, scope: !179, inlinedAt: !190)
!386 = !DILocation(line: 215, column: 13, scope: !168)
!387 = !DILocation(line: 215, column: 49, scope: !168)
!388 = !DILocation(line: 215, column: 44, scope: !168, atomGroup: 49, atomRank: 2)
!389 = !DILocation(line: 216, column: 28, scope: !390)
!390 = distinct !DILexicalBlock(scope: !168, file: !30, line: 216, column: 13)
!391 = !DILocation(line: 216, column: 15, scope: !390, atomGroup: 50, atomRank: 2)
!392 = !DILocation(line: 216, column: 15, scope: !390, atomGroup: 50, atomRank: 1)
!393 = !DILocation(line: 222, column: 44, scope: !168)
!394 = !DILocation(line: 222, column: 68, scope: !168)
!395 = !DILocation(line: 222, column: 64, scope: !168)
!396 = !DILocation(line: 222, column: 15, scope: !168, atomGroup: 54, atomRank: 2)
!397 = !DILocalVariable(name: "out", arg: 1, scope: !398, file: !30, line: 1277, type: !116)
!398 = distinct !DISubprogram(name: "ColPlane_ProjectPoint", scope: !30, file: !30, line: 1277, type: !399, scopeLine: 1277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !401, keyInstructions: true)
!399 = !DISubroutineType(types: !400)
!400 = !{null, !116, !116, !116}
!401 = !{!397, !402, !403, !404}
!402 = !DILocalVariable(name: "plane", arg: 2, scope: !398, file: !30, line: 1277, type: !116)
!403 = !DILocalVariable(name: "pt", arg: 3, scope: !398, file: !30, line: 1277, type: !116)
!404 = !DILocalVariable(name: "d", scope: !398, file: !30, line: 1278, type: !9)
!405 = !DILocation(line: 0, scope: !398, inlinedAt: !406)
!406 = distinct !DILocation(line: 223, column: 9, scope: !168)
!407 = !DILocation(line: 1278, column: 13, scope: !398, inlinedAt: !406)
!408 = !DILocation(line: 1278, column: 42, scope: !398, inlinedAt: !406)
!409 = !DILocation(line: 1278, column: 33, scope: !398, inlinedAt: !406, atomGroup: 1, atomRank: 2)
!410 = !DILocation(line: 1280, column: 18, scope: !398, inlinedAt: !406)
!411 = !DILocation(line: 1280, column: 29, scope: !398, inlinedAt: !406)
!412 = !DILocation(line: 1280, column: 31, scope: !398, inlinedAt: !406)
!413 = !DILocation(line: 1280, column: 20, scope: !398, inlinedAt: !406, atomGroup: 2, atomRank: 2)
!414 = !DILocation(line: 1280, column: 12, scope: !398, inlinedAt: !406, atomGroup: 2, atomRank: 1)
!415 = distinct !DIAssignID()
!416 = !DILocation(line: 1281, column: 18, scope: !398, inlinedAt: !406)
!417 = !DILocation(line: 1281, column: 29, scope: !398, inlinedAt: !406)
!418 = !DILocation(line: 1281, column: 31, scope: !398, inlinedAt: !406)
!419 = !DILocation(line: 1281, column: 20, scope: !398, inlinedAt: !406, atomGroup: 3, atomRank: 2)
!420 = !DILocation(line: 1281, column: 12, scope: !398, inlinedAt: !406, atomGroup: 3, atomRank: 1)
!421 = distinct !DIAssignID()
!422 = !DILocation(line: 1282, column: 18, scope: !398, inlinedAt: !406)
!423 = !DILocation(line: 1282, column: 29, scope: !398, inlinedAt: !406)
!424 = !DILocation(line: 1282, column: 31, scope: !398, inlinedAt: !406)
!425 = !DILocation(line: 1282, column: 20, scope: !398, inlinedAt: !406, atomGroup: 4, atomRank: 2)
!426 = !DILocation(line: 1282, column: 12, scope: !398, inlinedAt: !406, atomGroup: 4, atomRank: 1)
!427 = distinct !DIAssignID()
!428 = !DILocation(line: 1283, column: 12, scope: !398, inlinedAt: !406, atomGroup: 5, atomRank: 1)
!429 = distinct !DIAssignID()
!430 = !DILocalVariable(name: "pt", arg: 1, scope: !431, file: !30, line: 1075, type: !116)
!431 = distinct !DISubprogram(name: "ColLine_DistPoint", scope: !30, file: !30, line: 1075, type: !432, scopeLine: 1075, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !434, keyInstructions: true)
!432 = !DISubroutineType(types: !433)
!433 = !{!9, !116, !116, !116, !116}
!434 = !{!430, !435, !436, !437}
!435 = !DILocalVariable(name: "a", arg: 2, scope: !431, file: !30, line: 1075, type: !116)
!436 = !DILocalVariable(name: "b", arg: 3, scope: !431, file: !30, line: 1075, type: !116)
!437 = !DILocalVariable(name: "out", arg: 4, scope: !431, file: !30, line: 1075, type: !116)
!438 = !DILocation(line: 0, scope: !431, inlinedAt: !439)
!439 = distinct !DILocation(line: 224, column: 9, scope: !168)
!440 = !DILocation(line: 1076, column: 23, scope: !431, inlinedAt: !439)
!441 = !DILocation(line: 1076, column: 12, scope: !431, inlinedAt: !439, atomGroup: 1, atomRank: 2)
!442 = !DILocation(line: 225, column: 9, scope: !168)
!443 = !DILocation(line: 226, column: 9, scope: !168)
!444 = !DILocation(line: 227, column: 23, scope: !168)
!445 = !DILocation(line: 227, column: 25, scope: !168)
!446 = !DILocation(line: 227, column: 38, scope: !168)
!447 = !DILocation(line: 227, column: 31, scope: !168, atomGroup: 55, atomRank: 2)
!448 = !DILocation(line: 227, column: 18, scope: !168, atomGroup: 55, atomRank: 1)
!449 = distinct !DIAssignID()
!450 = !DILocation(line: 228, column: 23, scope: !168)
!451 = !DILocation(line: 228, column: 25, scope: !168)
!452 = !DILocation(line: 228, column: 38, scope: !168)
!453 = !DILocation(line: 228, column: 31, scope: !168, atomGroup: 56, atomRank: 2)
!454 = !DILocation(line: 228, column: 18, scope: !168, atomGroup: 56, atomRank: 1)
!455 = distinct !DIAssignID()
!456 = !DILocation(line: 229, column: 23, scope: !168)
!457 = !DILocation(line: 229, column: 25, scope: !168)
!458 = !DILocation(line: 229, column: 38, scope: !168)
!459 = !DILocation(line: 229, column: 31, scope: !168, atomGroup: 57, atomRank: 2)
!460 = !DILocation(line: 229, column: 18, scope: !168, atomGroup: 57, atomRank: 1)
!461 = distinct !DIAssignID()
!462 = !DILocation(line: 230, column: 33, scope: !168)
!463 = !DILocation(line: 230, column: 14, scope: !168, atomGroup: 58, atomRank: 2)
!464 = !DILocation(line: 231, column: 33, scope: !168)
!465 = !DILocation(line: 231, column: 14, scope: !168, atomGroup: 59, atomRank: 2)
!466 = !DILocation(line: 232, column: 33, scope: !168)
!467 = !DILocation(line: 232, column: 14, scope: !168, atomGroup: 60, atomRank: 2)
!468 = !DILocation(line: 233, column: 16, scope: !469, atomGroup: 61, atomRank: 2)
!469 = distinct !DILexicalBlock(scope: !168, file: !30, line: 233, column: 13)
!470 = !DILocation(line: 233, column: 21, scope: !469, atomGroup: 61, atomRank: 1)
!471 = !DILocation(line: 236, column: 23, scope: !472, atomGroup: 65, atomRank: 2)
!472 = distinct !DILexicalBlock(scope: !469, file: !30, line: 236, column: 20)
!473 = !DILocation(line: 236, column: 23, scope: !472, atomGroup: 65, atomRank: 1)
!474 = !DILocation(line: 239, column: 9, scope: !475)
!475 = distinct !DILexicalBlock(scope: !472, file: !30, line: 236, column: 29)
!476 = !DILocation(line: 240, column: 9, scope: !168)
!477 = !DILocation(line: 241, column: 19, scope: !168, atomGroup: 68, atomRank: 2)
!478 = !DILocation(line: 241, column: 17, scope: !168, atomGroup: 68, atomRank: 1)
!479 = distinct !DIAssignID()
!480 = !DILocation(line: 242, column: 19, scope: !168, atomGroup: 69, atomRank: 2)
!481 = !DILocation(line: 242, column: 17, scope: !168, atomGroup: 69, atomRank: 1)
!482 = distinct !DIAssignID()
!483 = !DILocation(line: 243, column: 19, scope: !168, atomGroup: 70, atomRank: 2)
!484 = !DILocation(line: 243, column: 17, scope: !168, atomGroup: 70, atomRank: 1)
!485 = distinct !DIAssignID()
!486 = !DILocation(line: 244, column: 19, scope: !168, atomGroup: 71, atomRank: 2)
!487 = !DILocation(line: 244, column: 17, scope: !168, atomGroup: 71, atomRank: 1)
!488 = distinct !DIAssignID()
!489 = !DILocation(line: 245, column: 19, scope: !168, atomGroup: 72, atomRank: 2)
!490 = !DILocation(line: 245, column: 17, scope: !168, atomGroup: 72, atomRank: 1)
!491 = distinct !DIAssignID()
!492 = !DILocation(line: 246, column: 19, scope: !168, atomGroup: 73, atomRank: 2)
!493 = !DILocation(line: 246, column: 17, scope: !168, atomGroup: 73, atomRank: 1)
!494 = distinct !DIAssignID()
!495 = !DILocation(line: 247, column: 19, scope: !168, atomGroup: 74, atomRank: 2)
!496 = !DILocation(line: 247, column: 17, scope: !168, atomGroup: 74, atomRank: 1)
!497 = distinct !DIAssignID()
!498 = !DILocation(line: 248, column: 19, scope: !168, atomGroup: 75, atomRank: 2)
!499 = !DILocation(line: 248, column: 17, scope: !168, atomGroup: 75, atomRank: 1)
!500 = distinct !DIAssignID()
!501 = !DILocation(line: 249, column: 13, scope: !502)
!502 = distinct !DILexicalBlock(scope: !168, file: !30, line: 249, column: 13)
!503 = !DILocation(line: 249, column: 13, scope: !502, atomGroup: 76, atomRank: 2)
!504 = !DILocation(line: 249, column: 13, scope: !502, atomGroup: 76, atomRank: 1)
!505 = !DILocation(line: 250, column: 17, scope: !506)
!506 = distinct !DILexicalBlock(scope: !507, file: !30, line: 250, column: 17)
!507 = distinct !DILexicalBlock(scope: !502, file: !30, line: 249, column: 61)
!508 = !DILocation(line: 250, column: 19, scope: !506, atomGroup: 77, atomRank: 2)
!509 = !DILocation(line: 250, column: 19, scope: !506, atomGroup: 77, atomRank: 1)
!510 = !DILocation(line: 253, column: 20, scope: !507)
!511 = !DILocation(line: 253, column: 35, scope: !507)
!512 = !DILocation(line: 253, column: 37, scope: !507)
!513 = !DILocation(line: 253, column: 29, scope: !507, atomGroup: 79, atomRank: 2)
!514 = !DILocation(line: 253, column: 18, scope: !507, atomGroup: 79, atomRank: 1)
!515 = distinct !DIAssignID()
!516 = !DILocation(line: 254, column: 20, scope: !507)
!517 = !DILocation(line: 254, column: 35, scope: !507)
!518 = !DILocation(line: 254, column: 37, scope: !507)
!519 = !DILocation(line: 254, column: 29, scope: !507, atomGroup: 80, atomRank: 2)
!520 = !DILocation(line: 254, column: 18, scope: !507, atomGroup: 80, atomRank: 1)
!521 = distinct !DIAssignID()
!522 = !DILocation(line: 255, column: 20, scope: !507)
!523 = !DILocation(line: 255, column: 35, scope: !507)
!524 = !DILocation(line: 255, column: 37, scope: !507)
!525 = !DILocation(line: 255, column: 29, scope: !507, atomGroup: 81, atomRank: 2)
!526 = !DILocation(line: 255, column: 18, scope: !507, atomGroup: 81, atomRank: 1)
!527 = distinct !DIAssignID()
!528 = !DILocation(line: 256, column: 13, scope: !507)
!529 = !DILocation(line: 257, column: 13, scope: !507)
!530 = !DILocation(line: 258, column: 17, scope: !531)
!531 = distinct !DILexicalBlock(scope: !507, file: !30, line: 258, column: 17)
!532 = !DILocation(line: 258, column: 36, scope: !531, atomGroup: 82, atomRank: 2)
!533 = !DILocation(line: 258, column: 36, scope: !531, atomGroup: 82, atomRank: 1)
!534 = !DILocation(line: 194, column: 19, scope: !169, atomGroup: 42, atomRank: 1)
!535 = !DILocation(line: 194, column: 5, scope: !77, atomGroup: 43, atomRank: 1)
!536 = distinct !{!536, !312, !537}
!537 = !DILocation(line: 268, column: 5, scope: !77)
!538 = !DILocation(line: 265, column: 13, scope: !507)
!539 = !DILocation(line: 194, column: 19, scope: !169, atomGroup: 121, atomRank: 1)
!540 = !DILocation(line: 194, column: 5, scope: !77, atomGroup: 122, atomRank: 1)
!541 = !DILocation(line: 269, column: 14, scope: !310, atomGroup: 90, atomRank: 1)
!542 = !DILocation(line: 270, column: 28, scope: !543)
!543 = distinct !DILexicalBlock(scope: !310, file: !30, line: 269, column: 21)
!544 = !DILocation(line: 270, column: 43, scope: !543)
!545 = !DILocation(line: 270, column: 37, scope: !543)
!546 = !DILocation(line: 270, column: 30, scope: !543, atomGroup: 91, atomRank: 2)
!547 = !DILocation(line: 270, column: 16, scope: !543, atomGroup: 91, atomRank: 1)
!548 = !DILocation(line: 271, column: 28, scope: !543)
!549 = !DILocation(line: 271, column: 43, scope: !543)
!550 = !DILocation(line: 271, column: 37, scope: !543)
!551 = !DILocation(line: 271, column: 30, scope: !543, atomGroup: 92, atomRank: 2)
!552 = !DILocation(line: 271, column: 14, scope: !543)
!553 = !DILocation(line: 271, column: 16, scope: !543, atomGroup: 92, atomRank: 1)
!554 = !DILocation(line: 272, column: 28, scope: !543)
!555 = !DILocation(line: 272, column: 43, scope: !543)
!556 = !DILocation(line: 272, column: 37, scope: !543)
!557 = !DILocation(line: 272, column: 30, scope: !543, atomGroup: 93, atomRank: 2)
!558 = !DILocation(line: 272, column: 14, scope: !543)
!559 = !DILocation(line: 272, column: 16, scope: !543, atomGroup: 93, atomRank: 1)
!560 = !DILocation(line: 273, column: 15, scope: !543, atomGroup: 94, atomRank: 1)
!561 = !DILocation(line: 274, column: 5, scope: !543)
!562 = !DILocation(line: 276, column: 1, scope: !77)
!563 = !DILocation(line: 276, column: 1, scope: !77, atomGroup: 96, atomRank: 1)
!564 = !DISubprogram(name: "Vec4_Copy", scope: !30, file: !30, line: 49, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !116, !116}
!567 = !DISubprogram(name: "Vec3_Dot", scope: !30, file: !30, line: 54, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!568 = !DISubroutineType(types: !569)
!569 = !{!9, !116, !116}
!570 = distinct !DISubprogram(name: "ColTri_ContainsPoint", scope: !30, file: !30, line: 1342, type: !571, scopeLine: 1342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !573, keyInstructions: true)
!571 = !DISubroutineType(types: !572)
!572 = !{!33, !109, !116}
!573 = !{!574, !575, !576, !577, !578, !579, !580, !581, !582, !583, !584, !585, !586, !587, !588}
!574 = !DILocalVariable(name: "tri", arg: 1, scope: !570, file: !30, line: 1342, type: !109)
!575 = !DILocalVariable(name: "pt", arg: 2, scope: !570, file: !30, line: 1342, type: !116)
!576 = !DILocalVariable(name: "e0", scope: !570, file: !30, line: 1343, type: !4)
!577 = !DILocalVariable(name: "e1", scope: !570, file: !30, line: 1344, type: !4)
!578 = !DILocalVariable(name: "d", scope: !570, file: !30, line: 1345, type: !4)
!579 = !DILocalVariable(name: "a", scope: !570, file: !30, line: 1346, type: !9)
!580 = !DILocalVariable(name: "b", scope: !570, file: !30, line: 1347, type: !9)
!581 = !DILocalVariable(name: "c", scope: !570, file: !30, line: 1348, type: !9)
!582 = !DILocalVariable(name: "d0", scope: !570, file: !30, line: 1349, type: !9)
!583 = !DILocalVariable(name: "d1", scope: !570, file: !30, line: 1350, type: !9)
!584 = !DILocalVariable(name: "det", scope: !570, file: !30, line: 1351, type: !9)
!585 = !DILocalVariable(name: "inv", scope: !570, file: !30, line: 1352, type: !9)
!586 = !DILocalVariable(name: "u", scope: !570, file: !30, line: 1353, type: !9)
!587 = !DILocalVariable(name: "v", scope: !570, file: !30, line: 1354, type: !9)
!588 = !DILocalVariable(name: "ret", scope: !570, file: !30, line: 1355, type: !33)
!589 = distinct !DIAssignID()
!590 = !DILocation(line: 0, scope: !570)
!591 = distinct !DIAssignID()
!592 = distinct !DIAssignID()
!593 = !DILocation(line: 1343, column: 5, scope: !570)
!594 = !DILocation(line: 1344, column: 5, scope: !570)
!595 = !DILocation(line: 1345, column: 5, scope: !570)
!596 = !DILocation(line: 1357, column: 20, scope: !570)
!597 = !DILocation(line: 1357, column: 5, scope: !570)
!598 = !DILocation(line: 1358, column: 20, scope: !570)
!599 = !DILocation(line: 1358, column: 5, scope: !570)
!600 = !DILocation(line: 1359, column: 5, scope: !570)
!601 = !DILocation(line: 1360, column: 9, scope: !570, atomGroup: 1, atomRank: 2)
!602 = !DILocation(line: 1361, column: 9, scope: !570, atomGroup: 2, atomRank: 2)
!603 = !DILocation(line: 1362, column: 9, scope: !570, atomGroup: 3, atomRank: 2)
!604 = !DILocation(line: 1363, column: 10, scope: !570, atomGroup: 4, atomRank: 2)
!605 = !DILocation(line: 1364, column: 10, scope: !570, atomGroup: 5, atomRank: 2)
!606 = !DILocation(line: 1365, column: 13, scope: !570)
!607 = !DILocation(line: 1365, column: 21, scope: !570)
!608 = !DILocation(line: 1365, column: 17, scope: !570, atomGroup: 6, atomRank: 2)
!609 = !DILocation(line: 1366, column: 13, scope: !610, atomGroup: 7, atomRank: 2)
!610 = distinct !DILexicalBlock(scope: !570, file: !30, line: 1366, column: 9)
!611 = !DILocation(line: 1369, column: 25, scope: !570, atomGroup: 9, atomRank: 2)
!612 = !DILocation(line: 1366, column: 13, scope: !610, atomGroup: 7, atomRank: 1)
!613 = !DILocation(line: 1370, column: 12, scope: !570)
!614 = !DILocation(line: 1370, column: 21, scope: !570)
!615 = !DILocation(line: 1370, column: 17, scope: !570)
!616 = !DILocation(line: 1370, column: 27, scope: !570, atomGroup: 10, atomRank: 2)
!617 = !DILocation(line: 1371, column: 11, scope: !618, atomGroup: 11, atomRank: 2)
!618 = distinct !DILexicalBlock(scope: !570, file: !30, line: 1371, column: 9)
!619 = !DILocation(line: 1371, column: 20, scope: !618, atomGroup: 11, atomRank: 1)
!620 = !DILocation(line: 1374, column: 12, scope: !570)
!621 = !DILocation(line: 1374, column: 21, scope: !570)
!622 = !DILocation(line: 1374, column: 17, scope: !570)
!623 = !DILocation(line: 1374, column: 27, scope: !570, atomGroup: 14, atomRank: 2)
!624 = !DILocation(line: 1375, column: 11, scope: !625, atomGroup: 15, atomRank: 2)
!625 = distinct !DILexicalBlock(scope: !570, file: !30, line: 1375, column: 9)
!626 = !DILocation(line: 1375, column: 11, scope: !625, atomGroup: 15, atomRank: 1)
!627 = !DILocation(line: 1379, column: 11, scope: !628)
!628 = distinct !DILexicalBlock(scope: !570, file: !30, line: 1379, column: 9)
!629 = !DILocation(line: 1379, column: 15, scope: !628, atomGroup: 18, atomRank: 2)
!630 = !DILocation(line: 1379, column: 15, scope: !628, atomGroup: 18, atomRank: 1)
!631 = !DILocation(line: 1382, column: 5, scope: !570, atomGroup: 20, atomRank: 1)
!632 = !DILocation(line: 1383, column: 1, scope: !570)
!633 = !DILocation(line: 1383, column: 1, scope: !570, atomGroup: 21, atomRank: 1)
!634 = !DISubprogram(name: "Vec4_Sub", scope: !30, file: !30, line: 51, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!635 = distinct !DISubprogram(name: "ColSphere_TestLine", scope: !30, file: !30, line: 558, type: !636, scopeLine: 558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !640, keyInstructions: true)
!636 = !DISubroutineType(types: !637)
!637 = !{!33, !638, !116, !116, !639, !35, !35}
!638 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!639 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!640 = !{!641, !642, !643, !644, !645, !646, !647, !648, !649, !650}
!641 = !DILocalVariable(name: "sph", arg: 1, scope: !635, file: !30, line: 558, type: !638)
!642 = !DILocalVariable(name: "a", arg: 2, scope: !635, file: !30, line: 558, type: !116)
!643 = !DILocalVariable(name: "b", arg: 3, scope: !635, file: !30, line: 558, type: !116)
!644 = !DILocalVariable(name: "count", arg: 4, scope: !635, file: !30, line: 558, type: !639)
!645 = !DILocalVariable(name: "t0", arg: 5, scope: !635, file: !30, line: 558, type: !35)
!646 = !DILocalVariable(name: "t1", arg: 6, scope: !635, file: !30, line: 558, type: !35)
!647 = !DILocalVariable(name: "qa", scope: !635, file: !30, line: 559, type: !9)
!648 = !DILocalVariable(name: "qb", scope: !635, file: !30, line: 560, type: !9)
!649 = !DILocalVariable(name: "qc", scope: !635, file: !30, line: 561, type: !9)
!650 = !DILocalVariable(name: "disc", scope: !635, file: !30, line: 562, type: !9)
!651 = !DILocation(line: 0, scope: !635)
!652 = !DILocation(line: 564, column: 14, scope: !635)
!653 = !DILocation(line: 564, column: 21, scope: !635)
!654 = !DILocation(line: 564, column: 16, scope: !635)
!655 = !DILocation(line: 564, column: 24, scope: !635)
!656 = !DILocation(line: 564, column: 46, scope: !635)
!657 = !DILocation(line: 564, column: 53, scope: !635)
!658 = !DILocation(line: 564, column: 48, scope: !635)
!659 = !DILocation(line: 564, column: 56, scope: !635)
!660 = !DILocation(line: 564, column: 40, scope: !635)
!661 = !DILocation(line: 564, column: 78, scope: !635)
!662 = !DILocation(line: 564, column: 85, scope: !635)
!663 = !DILocation(line: 564, column: 80, scope: !635)
!664 = !DILocation(line: 564, column: 88, scope: !635)
!665 = !DILocation(line: 564, column: 72, scope: !635, atomGroup: 1, atomRank: 2)
!666 = !DILocation(line: 565, column: 60, scope: !635)
!667 = !DILocation(line: 565, column: 49, scope: !635)
!668 = !DILocation(line: 565, column: 41, scope: !635)
!669 = !DILocation(line: 565, column: 98, scope: !635)
!670 = !DILocation(line: 565, column: 87, scope: !635)
!671 = !DILocation(line: 565, column: 79, scope: !635)
!672 = !DILocation(line: 565, column: 63, scope: !635)
!673 = !DILocation(line: 566, column: 51, scope: !635)
!674 = !DILocation(line: 566, column: 40, scope: !635)
!675 = !DILocation(line: 566, column: 32, scope: !635)
!676 = !DILocation(line: 565, column: 101, scope: !635)
!677 = !DILocation(line: 565, column: 24, scope: !635, atomGroup: 2, atomRank: 2)
!678 = !DILocation(line: 567, column: 21, scope: !635)
!679 = !DILocation(line: 567, column: 47, scope: !635)
!680 = !DILocation(line: 567, column: 34, scope: !635)
!681 = !DILocation(line: 567, column: 73, scope: !635)
!682 = !DILocation(line: 567, column: 60, scope: !635)
!683 = !DILocation(line: 567, column: 93, scope: !635)
!684 = !DILocation(line: 567, column: 86, scope: !635)
!685 = !DILocation(line: 567, column: 107, scope: !635)
!686 = !DILocation(line: 567, column: 100, scope: !635)
!687 = !DILocation(line: 568, column: 15, scope: !635)
!688 = !DILocation(line: 567, column: 114, scope: !635)
!689 = !DILocation(line: 568, column: 52, scope: !635)
!690 = !DILocation(line: 568, column: 72, scope: !635)
!691 = !DILocation(line: 568, column: 59, scope: !635)
!692 = !DILocation(line: 568, column: 92, scope: !635)
!693 = !DILocation(line: 568, column: 79, scope: !635)
!694 = !DILocation(line: 568, column: 38, scope: !635)
!695 = !DILocation(line: 568, column: 22, scope: !635)
!696 = !DILocation(line: 569, column: 15, scope: !635)
!697 = !DILocation(line: 569, column: 22, scope: !635)
!698 = !DILocation(line: 568, column: 100, scope: !635, atomGroup: 3, atomRank: 2)
!699 = !DILocation(line: 570, column: 15, scope: !635)
!700 = !DILocation(line: 570, column: 36, scope: !635)
!701 = !DILocation(line: 570, column: 41, scope: !635)
!702 = !DILocation(line: 570, column: 20, scope: !635, atomGroup: 4, atomRank: 2)
!703 = !DILocation(line: 571, column: 14, scope: !704, atomGroup: 5, atomRank: 2)
!704 = distinct !DILexicalBlock(scope: !635, file: !30, line: 571, column: 9)
!705 = !DILocation(line: 571, column: 14, scope: !704, atomGroup: 5, atomRank: 1)
!706 = !DILocation(line: 574, column: 12, scope: !707, atomGroup: 7, atomRank: 2)
!707 = distinct !DILexicalBlock(scope: !635, file: !30, line: 574, column: 9)
!708 = !DILocation(line: 574, column: 12, scope: !707, atomGroup: 7, atomRank: 1)
!709 = !DILocation(line: 577, column: 14, scope: !710, atomGroup: 9, atomRank: 2)
!710 = distinct !DILexicalBlock(scope: !635, file: !30, line: 577, column: 9)
!711 = !DILocation(line: 577, column: 14, scope: !710, atomGroup: 9, atomRank: 1)
!712 = !DILocation(line: 578, column: 19, scope: !713, atomGroup: 10, atomRank: 1)
!713 = distinct !DILexicalBlock(scope: !714, file: !30, line: 578, column: 13)
!714 = distinct !DILexicalBlock(scope: !710, file: !30, line: 577, column: 25)
!715 = !DILocation(line: 579, column: 20, scope: !716, atomGroup: 11, atomRank: 1)
!716 = distinct !DILexicalBlock(scope: !713, file: !30, line: 578, column: 25)
!717 = !DILocation(line: 580, column: 9, scope: !716)
!718 = !DILocation(line: 581, column: 16, scope: !719, atomGroup: 12, atomRank: 2)
!719 = distinct !DILexicalBlock(scope: !714, file: !30, line: 581, column: 13)
!720 = !DILocation(line: 581, column: 16, scope: !719, atomGroup: 12, atomRank: 1)
!721 = !DILocation(line: 582, column: 19, scope: !722)
!722 = distinct !DILexicalBlock(scope: !719, file: !30, line: 581, column: 22)
!723 = !DILocation(line: 583, column: 9, scope: !722)
!724 = !DILocation(line: 586, column: 15, scope: !725, atomGroup: 15, atomRank: 1)
!725 = distinct !DILexicalBlock(scope: !635, file: !30, line: 586, column: 9)
!726 = !DILocation(line: 587, column: 16, scope: !727, atomGroup: 16, atomRank: 1)
!727 = distinct !DILexicalBlock(scope: !725, file: !30, line: 586, column: 21)
!728 = !DILocation(line: 588, column: 5, scope: !727)
!729 = !DILocation(line: 589, column: 12, scope: !730, atomGroup: 17, atomRank: 2)
!730 = distinct !DILexicalBlock(scope: !635, file: !30, line: 589, column: 9)
!731 = !DILocation(line: 589, column: 12, scope: !730, atomGroup: 17, atomRank: 1)
!732 = !DILocation(line: 590, column: 57, scope: !733)
!733 = distinct !DILexicalBlock(scope: !730, file: !30, line: 589, column: 18)
!734 = !DILocation(line: 590, column: 62, scope: !733)
!735 = !DILocation(line: 590, column: 41, scope: !733)
!736 = !DILocation(line: 590, column: 22, scope: !733)
!737 = !DILocation(line: 590, column: 20, scope: !733)
!738 = !DILocation(line: 590, column: 86, scope: !733)
!739 = !DILocation(line: 590, column: 69, scope: !733, atomGroup: 18, atomRank: 2)
!740 = !DILocation(line: 590, column: 13, scope: !733, atomGroup: 18, atomRank: 1)
!741 = !DILocation(line: 591, column: 5, scope: !733)
!742 = !DILocation(line: 592, column: 12, scope: !743, atomGroup: 19, atomRank: 2)
!743 = distinct !DILexicalBlock(scope: !635, file: !30, line: 592, column: 9)
!744 = !DILocation(line: 592, column: 12, scope: !743, atomGroup: 19, atomRank: 1)
!745 = !DILocation(line: 593, column: 16, scope: !746)
!746 = distinct !DILexicalBlock(scope: !743, file: !30, line: 592, column: 18)
!747 = !DILocation(line: 593, column: 57, scope: !746)
!748 = !DILocation(line: 593, column: 62, scope: !746)
!749 = !DILocation(line: 593, column: 41, scope: !746)
!750 = !DILocation(line: 593, column: 22, scope: !746)
!751 = !DILocation(line: 593, column: 20, scope: !746)
!752 = !DILocation(line: 594, column: 5, scope: !746)
!753 = !DILocation(line: 596, column: 1, scope: !635, atomGroup: 22, atomRank: 1)
!754 = distinct !DIAssignID()
!755 = !DILocation(line: 0, scope: !179)
!756 = distinct !DIAssignID()
!757 = distinct !DIAssignID()
!758 = !DILocation(line: 1264, column: 5, scope: !179)
!759 = !DILocation(line: 1265, column: 5, scope: !179)
!760 = !DILocation(line: 1266, column: 5, scope: !179)
!761 = !DILocation(line: 1268, column: 5, scope: !179)
!762 = !DILocation(line: 1269, column: 5, scope: !179)
!763 = !DILocation(line: 1270, column: 5, scope: !179)
!764 = !DILocation(line: 1271, column: 5, scope: !179)
!765 = !DILocation(line: 1272, column: 5, scope: !179)
!766 = !DILocation(line: 1273, column: 17, scope: !179)
!767 = !DILocation(line: 1273, column: 16, scope: !179, atomGroup: 1, atomRank: 2)
!768 = !DILocation(line: 1273, column: 12, scope: !179)
!769 = !DILocation(line: 1273, column: 14, scope: !179, atomGroup: 1, atomRank: 1)
!770 = !DILocation(line: 1274, column: 1, scope: !179)
!771 = !DILocation(line: 1274, column: 1, scope: !179, atomGroup: 2, atomRank: 1)
!772 = !DISubprogram(name: "Port_sqrtf", scope: !30, file: !30, line: 37, type: !773, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!773 = !DISubroutineType(types: !774)
!774 = !{!11, !9}
!775 = !DILocation(line: 0, scope: !398)
!776 = !DILocation(line: 1278, column: 13, scope: !398)
!777 = !DILocation(line: 1278, column: 42, scope: !398)
!778 = !DILocation(line: 1278, column: 33, scope: !398, atomGroup: 1, atomRank: 2)
!779 = !DILocation(line: 1280, column: 18, scope: !398)
!780 = !DILocation(line: 1280, column: 29, scope: !398)
!781 = !DILocation(line: 1280, column: 31, scope: !398)
!782 = !DILocation(line: 1280, column: 20, scope: !398, atomGroup: 2, atomRank: 2)
!783 = !DILocation(line: 1280, column: 12, scope: !398, atomGroup: 2, atomRank: 1)
!784 = !DILocation(line: 1281, column: 18, scope: !398)
!785 = !DILocation(line: 1281, column: 29, scope: !398)
!786 = !DILocation(line: 1281, column: 31, scope: !398)
!787 = !DILocation(line: 1281, column: 20, scope: !398, atomGroup: 3, atomRank: 2)
!788 = !DILocation(line: 1281, column: 10, scope: !398)
!789 = !DILocation(line: 1281, column: 12, scope: !398, atomGroup: 3, atomRank: 1)
!790 = !DILocation(line: 1282, column: 18, scope: !398)
!791 = !DILocation(line: 1282, column: 29, scope: !398)
!792 = !DILocation(line: 1282, column: 31, scope: !398)
!793 = !DILocation(line: 1282, column: 20, scope: !398, atomGroup: 4, atomRank: 2)
!794 = !DILocation(line: 1282, column: 10, scope: !398)
!795 = !DILocation(line: 1282, column: 12, scope: !398, atomGroup: 4, atomRank: 1)
!796 = !DILocation(line: 1283, column: 10, scope: !398)
!797 = !DILocation(line: 1283, column: 12, scope: !398, atomGroup: 5, atomRank: 1)
!798 = !DILocation(line: 1284, column: 1, scope: !398, atomGroup: 6, atomRank: 1)
!799 = !DILocation(line: 0, scope: !431)
!800 = !DILocation(line: 1076, column: 23, scope: !431)
!801 = !DILocation(line: 1076, column: 12, scope: !431, atomGroup: 1, atomRank: 2)
!802 = !DILocation(line: 1076, column: 5, scope: !431, atomGroup: 1, atomRank: 1)
!803 = !DISubprogram(name: "Vec3_Normalize", scope: !30, file: !30, line: 56, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!804 = !DISubprogram(name: "Vec4_Add", scope: !30, file: !30, line: 50, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!805 = distinct !DISubprogram(name: "ColSeg_TestTri", scope: !30, file: !30, line: 282, type: !806, scopeLine: 282, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !809, keyInstructions: true)
!806 = !DISubroutineType(types: !807)
!807 = !{!33, !808, !109, !116, !35}
!808 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!809 = !{!810, !811, !812, !813, !814, !815, !816, !817, !818, !819, !820, !821, !822, !823, !824, !825}
!810 = !DILocalVariable(name: "seg", arg: 1, scope: !805, file: !30, line: 282, type: !808)
!811 = !DILocalVariable(name: "tri", arg: 2, scope: !805, file: !30, line: 282, type: !109)
!812 = !DILocalVariable(name: "pos", arg: 3, scope: !805, file: !30, line: 282, type: !116)
!813 = !DILocalVariable(name: "dist", arg: 4, scope: !805, file: !30, line: 282, type: !35)
!814 = !DILocalVariable(name: "e1", scope: !805, file: !30, line: 283, type: !4)
!815 = !DILocalVariable(name: "e2", scope: !805, file: !30, line: 284, type: !4)
!816 = !DILocalVariable(name: "n", scope: !805, file: !30, line: 285, type: !4)
!817 = !DILocalVariable(name: "d", scope: !805, file: !30, line: 286, type: !4)
!818 = !DILocalVariable(name: "c", scope: !805, file: !30, line: 287, type: !4)
!819 = !DILocalVariable(name: "w", scope: !805, file: !30, line: 288, type: !4)
!820 = !DILocalVariable(name: "det", scope: !805, file: !30, line: 289, type: !9)
!821 = !DILocalVariable(name: "u", scope: !805, file: !30, line: 290, type: !9)
!822 = !DILocalVariable(name: "v", scope: !805, file: !30, line: 291, type: !9)
!823 = !DILocalVariable(name: "inv", scope: !805, file: !30, line: 292, type: !9)
!824 = !DILocalVariable(name: "k", scope: !805, file: !30, line: 293, type: !9)
!825 = !DILocalVariable(name: "ret", scope: !805, file: !30, line: 294, type: !33)
!826 = distinct !DIAssignID()
!827 = !DILocation(line: 0, scope: !805)
!828 = distinct !DIAssignID()
!829 = distinct !DIAssignID()
!830 = distinct !DIAssignID()
!831 = distinct !DIAssignID()
!832 = distinct !DIAssignID()
!833 = !DILocation(line: 283, column: 5, scope: !805)
!834 = !DILocation(line: 284, column: 5, scope: !805)
!835 = !DILocation(line: 285, column: 5, scope: !805)
!836 = !DILocation(line: 286, column: 5, scope: !805)
!837 = !DILocation(line: 287, column: 5, scope: !805)
!838 = !DILocation(line: 288, column: 5, scope: !805)
!839 = !DILocation(line: 296, column: 20, scope: !805)
!840 = !DILocation(line: 296, column: 5, scope: !805)
!841 = !DILocation(line: 297, column: 20, scope: !805)
!842 = !DILocation(line: 297, column: 5, scope: !805)
!843 = !DILocation(line: 298, column: 33, scope: !805)
!844 = !DILocation(line: 298, column: 5, scope: !805)
!845 = !DILocation(line: 299, column: 5, scope: !805)
!846 = !DILocation(line: 300, column: 11, scope: !805, atomGroup: 1, atomRank: 2)
!847 = !DILocation(line: 301, column: 13, scope: !848, atomGroup: 2, atomRank: 2)
!848 = distinct !DILexicalBlock(scope: !805, file: !30, line: 301, column: 9)
!849 = !DILocation(line: 301, column: 13, scope: !848, atomGroup: 2, atomRank: 1)
!850 = !DILocation(line: 304, column: 5, scope: !805)
!851 = !DILocation(line: 305, column: 13, scope: !805, atomGroup: 4, atomRank: 2)
!852 = !DILocation(line: 305, column: 11, scope: !805, atomGroup: 4, atomRank: 1)
!853 = !DILocation(line: 306, column: 15, scope: !854, atomGroup: 5, atomRank: 2)
!854 = distinct !DILexicalBlock(scope: !805, file: !30, line: 306, column: 9)
!855 = !DILocation(line: 306, column: 15, scope: !854, atomGroup: 5, atomRank: 1)
!856 = !DILocation(line: 312, column: 5, scope: !805)
!857 = !DILocation(line: 313, column: 9, scope: !805, atomGroup: 9, atomRank: 2)
!858 = !DILocation(line: 314, column: 11, scope: !859, atomGroup: 10, atomRank: 2)
!859 = distinct !DILexicalBlock(scope: !805, file: !30, line: 314, column: 9)
!860 = !DILocation(line: 314, column: 20, scope: !859, atomGroup: 10, atomRank: 1)
!861 = !DILocation(line: 317, column: 10, scope: !805)
!862 = !DILocation(line: 318, column: 11, scope: !863, atomGroup: 14, atomRank: 2)
!863 = distinct !DILexicalBlock(scope: !805, file: !30, line: 318, column: 9)
!864 = !DILocation(line: 318, column: 20, scope: !863, atomGroup: 14, atomRank: 1)
!865 = !DILocation(line: 317, column: 9, scope: !805, atomGroup: 13, atomRank: 2)
!866 = !DILocation(line: 322, column: 25, scope: !805, atomGroup: 18, atomRank: 2)
!867 = !DILocation(line: 323, column: 7, scope: !805, atomGroup: 19, atomRank: 2)
!868 = !DILocation(line: 324, column: 7, scope: !805, atomGroup: 20, atomRank: 2)
!869 = !DILocation(line: 325, column: 11, scope: !805)
!870 = !DILocation(line: 325, column: 11, scope: !805, atomGroup: 21, atomRank: 2)
!871 = !DILocation(line: 325, column: 11, scope: !805, atomGroup: 21, atomRank: 1)
!872 = !DILocation(line: 326, column: 23, scope: !805)
!873 = !DILocation(line: 326, column: 27, scope: !805, atomGroup: 22, atomRank: 2)
!874 = !DILocation(line: 327, column: 24, scope: !805)
!875 = !DILocation(line: 327, column: 26, scope: !805)
!876 = !DILocation(line: 327, column: 42, scope: !805)
!877 = !DILocation(line: 327, column: 44, scope: !805)
!878 = !DILocation(line: 327, column: 30, scope: !805)
!879 = !DILocation(line: 327, column: 60, scope: !805)
!880 = !DILocation(line: 327, column: 62, scope: !805)
!881 = !DILocation(line: 327, column: 48, scope: !805, atomGroup: 23, atomRank: 2)
!882 = !DILocation(line: 327, column: 12, scope: !805, atomGroup: 23, atomRank: 1)
!883 = !DILocation(line: 328, column: 24, scope: !805)
!884 = !DILocation(line: 328, column: 26, scope: !805)
!885 = !DILocation(line: 328, column: 42, scope: !805)
!886 = !DILocation(line: 328, column: 44, scope: !805)
!887 = !DILocation(line: 328, column: 30, scope: !805)
!888 = !DILocation(line: 328, column: 60, scope: !805)
!889 = !DILocation(line: 328, column: 62, scope: !805)
!890 = !DILocation(line: 328, column: 48, scope: !805, atomGroup: 24, atomRank: 2)
!891 = !DILocation(line: 328, column: 10, scope: !805)
!892 = !DILocation(line: 328, column: 12, scope: !805, atomGroup: 24, atomRank: 1)
!893 = !DILocation(line: 329, column: 24, scope: !805)
!894 = !DILocation(line: 329, column: 26, scope: !805)
!895 = !DILocation(line: 329, column: 42, scope: !805)
!896 = !DILocation(line: 329, column: 44, scope: !805)
!897 = !DILocation(line: 329, column: 30, scope: !805)
!898 = !DILocation(line: 329, column: 60, scope: !805)
!899 = !DILocation(line: 329, column: 62, scope: !805)
!900 = !DILocation(line: 329, column: 48, scope: !805, atomGroup: 25, atomRank: 2)
!901 = !DILocation(line: 329, column: 10, scope: !805)
!902 = !DILocation(line: 329, column: 12, scope: !805, atomGroup: 25, atomRank: 1)
!903 = !DILocation(line: 330, column: 10, scope: !805)
!904 = !DILocation(line: 330, column: 12, scope: !805, atomGroup: 26, atomRank: 1)
!905 = !DILocation(line: 331, column: 5, scope: !805, atomGroup: 27, atomRank: 1)
!906 = !DILocation(line: 332, column: 1, scope: !805)
!907 = !DILocation(line: 332, column: 1, scope: !805, atomGroup: 28, atomRank: 1)
!908 = !DISubprogram(name: "Vec3_Cross", scope: !30, file: !30, line: 55, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!909 = distinct !DISubprogram(name: "ColSphere_ContactObb", scope: !30, file: !30, line: 336, type: !910, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !927, keyInstructions: true)
!910 = !DISubroutineType(types: !911)
!911 = !{!33, !638, !912, !116, !116, !35}
!912 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !913, size: 64)
!913 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpObb", file: !5, line: 100, baseType: !914)
!914 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpObb", file: !5, line: 93, size: 3200, elements: !915)
!915 = !{!916, !917, !918, !919, !922, !926}
!916 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !914, file: !5, line: 94, baseType: !4, size: 128, align: 128)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "half", scope: !914, file: !5, line: 95, baseType: !4, size: 128, align: 128, offset: 128)
!918 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !914, file: !5, line: 96, baseType: !114, size: 384, align: 128, offset: 256)
!919 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !914, file: !5, line: 97, baseType: !920, size: 512, offset: 640)
!920 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !921)
!921 = !{!135, !135}
!922 = !DIDerivedType(tag: DW_TAG_member, name: "local", scope: !914, file: !5, line: 98, baseType: !923, size: 1024, align: 128, offset: 1152)
!923 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 1024, align: 128, elements: !924)
!924 = !{!925}
!925 = !DISubrange(count: 8)
!926 = !DIDerivedType(tag: DW_TAG_member, name: "world", scope: !914, file: !5, line: 99, baseType: !923, size: 1024, align: 128, offset: 2176)
!927 = !{!928, !929, !930, !931, !932, !933, !934, !935, !936, !937, !938, !939, !940, !946, !947, !952, !953, !956, !957, !959}
!928 = !DILocalVariable(name: "sph", arg: 1, scope: !909, file: !30, line: 336, type: !638)
!929 = !DILocalVariable(name: "obb", arg: 2, scope: !909, file: !30, line: 336, type: !912)
!930 = !DILocalVariable(name: "nrm", arg: 3, scope: !909, file: !30, line: 336, type: !116)
!931 = !DILocalVariable(name: "pos", arg: 4, scope: !909, file: !30, line: 336, type: !116)
!932 = !DILocalVariable(name: "depth", arg: 5, scope: !909, file: !30, line: 336, type: !35)
!933 = !DILocalVariable(name: "d", scope: !909, file: !30, line: 337, type: !4)
!934 = !DILocalVariable(name: "p", scope: !909, file: !30, line: 338, type: !4)
!935 = !DILocalVariable(name: "loc", scope: !909, file: !30, line: 339, type: !4)
!936 = !DILocalVariable(name: "l", scope: !909, file: !30, line: 340, type: !4)
!937 = !DILocalVariable(name: "sx", scope: !909, file: !30, line: 341, type: !9)
!938 = !DILocalVariable(name: "sy", scope: !909, file: !30, line: 342, type: !9)
!939 = !DILocalVariable(name: "sz", scope: !909, file: !30, line: 343, type: !9)
!940 = !DILocalVariable(name: "dd", scope: !941, file: !30, line: 391, type: !9)
!941 = distinct !DILexicalBlock(scope: !942, file: !30, line: 390, column: 16)
!942 = distinct !DILexicalBlock(scope: !943, file: !30, line: 381, column: 20)
!943 = distinct !DILexicalBlock(scope: !944, file: !30, line: 372, column: 13)
!944 = distinct !DILexicalBlock(scope: !945, file: !30, line: 371, column: 23)
!945 = distinct !DILexicalBlock(scope: !909, file: !30, line: 371, column: 9)
!946 = !DILocalVariable(name: "dist", scope: !941, file: !30, line: 392, type: !9)
!947 = !DILocalVariable(name: "dd", scope: !948, file: !30, line: 420, type: !9)
!948 = distinct !DILexicalBlock(scope: !949, file: !30, line: 419, column: 16)
!949 = distinct !DILexicalBlock(scope: !950, file: !30, line: 410, column: 13)
!950 = distinct !DILexicalBlock(scope: !951, file: !30, line: 409, column: 30)
!951 = distinct !DILexicalBlock(scope: !945, file: !30, line: 409, column: 16)
!952 = !DILocalVariable(name: "dist", scope: !948, file: !30, line: 421, type: !9)
!953 = !DILocalVariable(name: "dd", scope: !954, file: !30, line: 439, type: !9)
!954 = distinct !DILexicalBlock(scope: !955, file: !30, line: 438, column: 30)
!955 = distinct !DILexicalBlock(scope: !951, file: !30, line: 438, column: 16)
!956 = !DILocalVariable(name: "dist", scope: !954, file: !30, line: 440, type: !9)
!957 = !DILocalVariable(name: "dd", scope: !958, file: !30, line: 457, type: !9)
!958 = distinct !DILexicalBlock(scope: !955, file: !30, line: 456, column: 12)
!959 = !DILocalVariable(name: "dist", scope: !958, file: !30, line: 458, type: !9)
!960 = distinct !DIAssignID()
!961 = !DILocation(line: 0, scope: !909)
!962 = distinct !DIAssignID()
!963 = distinct !DIAssignID()
!964 = !DILocation(line: 337, column: 5, scope: !909)
!965 = !DILocation(line: 338, column: 5, scope: !909)
!966 = !DILocation(line: 339, column: 5, scope: !909)
!967 = !DILocation(line: 345, column: 5, scope: !909)
!968 = !DILocation(line: 346, column: 15, scope: !909)
!969 = !DILocation(line: 346, column: 24, scope: !909)
!970 = !DILocation(line: 346, column: 32, scope: !909)
!971 = !DILocation(line: 346, column: 17, scope: !909)
!972 = !DILocation(line: 346, column: 38, scope: !909)
!973 = !DILocation(line: 346, column: 55, scope: !909)
!974 = !DILocation(line: 346, column: 40, scope: !909)
!975 = !DILocation(line: 346, column: 34, scope: !909)
!976 = !DILocation(line: 346, column: 61, scope: !909)
!977 = !DILocation(line: 346, column: 78, scope: !909)
!978 = !DILocation(line: 346, column: 63, scope: !909)
!979 = !DILocation(line: 346, column: 57, scope: !909, atomGroup: 1, atomRank: 2)
!980 = !DILocation(line: 346, column: 11, scope: !909, atomGroup: 1, atomRank: 1)
!981 = distinct !DIAssignID()
!982 = !DILocation(line: 347, column: 19, scope: !909)
!983 = !DILocation(line: 347, column: 32, scope: !909)
!984 = !DILocation(line: 347, column: 17, scope: !909)
!985 = !DILocation(line: 347, column: 55, scope: !909)
!986 = !DILocation(line: 347, column: 40, scope: !909)
!987 = !DILocation(line: 347, column: 34, scope: !909)
!988 = !DILocation(line: 347, column: 78, scope: !909)
!989 = !DILocation(line: 347, column: 63, scope: !909)
!990 = !DILocation(line: 347, column: 57, scope: !909, atomGroup: 2, atomRank: 2)
!991 = !DILocation(line: 347, column: 9, scope: !909)
!992 = !DILocation(line: 347, column: 11, scope: !909, atomGroup: 2, atomRank: 1)
!993 = distinct !DIAssignID()
!994 = !DILocation(line: 348, column: 19, scope: !909)
!995 = !DILocation(line: 348, column: 32, scope: !909)
!996 = !DILocation(line: 348, column: 17, scope: !909)
!997 = !DILocation(line: 348, column: 55, scope: !909)
!998 = !DILocation(line: 348, column: 40, scope: !909)
!999 = !DILocation(line: 348, column: 34, scope: !909)
!1000 = !DILocation(line: 348, column: 78, scope: !909)
!1001 = !DILocation(line: 348, column: 63, scope: !909)
!1002 = !DILocation(line: 348, column: 57, scope: !909, atomGroup: 3, atomRank: 2)
!1003 = !DILocation(line: 348, column: 9, scope: !909)
!1004 = !DILocation(line: 348, column: 11, scope: !909, atomGroup: 3, atomRank: 1)
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 352, column: 5, scope: !909)
!1007 = !DILocation(line: 353, column: 11, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !909, file: !30, line: 353, column: 9)
!1009 = !DILocation(line: 353, column: 13, scope: !1008, atomGroup: 7, atomRank: 2)
!1010 = !DILocation(line: 353, column: 13, scope: !1008, atomGroup: 7, atomRank: 1)
!1011 = !DILocation(line: 357, column: 11, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !909, file: !30, line: 357, column: 9)
!1013 = !DILocation(line: 357, column: 13, scope: !1012, atomGroup: 10, atomRank: 2)
!1014 = !DILocation(line: 357, column: 13, scope: !1012, atomGroup: 10, atomRank: 1)
!1015 = !DILocation(line: 361, column: 11, scope: !1016)
!1016 = distinct !DILexicalBlock(scope: !909, file: !30, line: 361, column: 9)
!1017 = !DILocation(line: 361, column: 13, scope: !1016, atomGroup: 13, atomRank: 2)
!1018 = !DILocation(line: 361, column: 13, scope: !1016, atomGroup: 13, atomRank: 1)
!1019 = !DILocation(line: 365, column: 17, scope: !909)
!1020 = !DILocation(line: 365, column: 22, scope: !909)
!1021 = !DILocation(line: 365, column: 9, scope: !909, atomGroup: 16, atomRank: 2)
!1022 = !DILocation(line: 365, column: 9, scope: !909, atomGroup: 16, atomRank: 1)
!1023 = distinct !DIAssignID()
!1024 = !DILocation(line: 366, column: 22, scope: !909)
!1025 = !DILocation(line: 366, column: 9, scope: !909, atomGroup: 17, atomRank: 2)
!1026 = !DILocation(line: 366, column: 9, scope: !909, atomGroup: 17, atomRank: 1)
!1027 = distinct !DIAssignID()
!1028 = !DILocation(line: 367, column: 22, scope: !909)
!1029 = !DILocation(line: 367, column: 9, scope: !909, atomGroup: 18, atomRank: 2)
!1030 = !DILocation(line: 367, column: 9, scope: !909, atomGroup: 18, atomRank: 1)
!1031 = distinct !DIAssignID()
!1032 = !DILocation(line: 368, column: 20, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !909, file: !30, line: 368, column: 9)
!1034 = !DILocation(line: 368, column: 13, scope: !1033, atomGroup: 19, atomRank: 2)
!1035 = !DILocation(line: 368, column: 27, scope: !1033, atomGroup: 19, atomRank: 1)
!1036 = !DILocation(line: 368, column: 34, scope: !1033, atomGroup: 20, atomRank: 2)
!1037 = !DILocation(line: 368, column: 48, scope: !1033, atomGroup: 20, atomRank: 1)
!1038 = !DILocation(line: 371, column: 13, scope: !945, atomGroup: 23, atomRank: 2)
!1039 = !DILocation(line: 0, scope: !945)
!1040 = !DILocation(line: 371, column: 13, scope: !945, atomGroup: 23, atomRank: 1)
!1041 = !DILocation(line: 372, column: 17, scope: !943, atomGroup: 24, atomRank: 1)
!1042 = !DILocation(line: 373, column: 35, scope: !1043)
!1043 = distinct !DILexicalBlock(scope: !943, file: !30, line: 372, column: 27)
!1044 = !DILocation(line: 373, column: 37, scope: !1043, atomGroup: 25, atomRank: 2)
!1045 = !DILocation(line: 373, column: 20, scope: !1043, atomGroup: 25, atomRank: 1)
!1046 = !DILocation(line: 374, column: 35, scope: !1043)
!1047 = !DILocation(line: 374, column: 37, scope: !1043, atomGroup: 26, atomRank: 2)
!1048 = !DILocation(line: 374, column: 18, scope: !1043)
!1049 = !DILocation(line: 374, column: 20, scope: !1043, atomGroup: 26, atomRank: 1)
!1050 = !DILocation(line: 375, column: 35, scope: !1043)
!1051 = !DILocation(line: 375, column: 37, scope: !1043, atomGroup: 27, atomRank: 2)
!1052 = !DILocation(line: 375, column: 18, scope: !1043)
!1053 = !DILocation(line: 375, column: 20, scope: !1043, atomGroup: 27, atomRank: 1)
!1054 = !DILocation(line: 376, column: 31, scope: !1043)
!1055 = !DILocation(line: 376, column: 49, scope: !1043)
!1056 = !DILocation(line: 376, column: 42, scope: !1043)
!1057 = !DILocation(line: 376, column: 33, scope: !1043, atomGroup: 28, atomRank: 2)
!1058 = !DILocation(line: 376, column: 20, scope: !1043, atomGroup: 28, atomRank: 1)
!1059 = !DILocation(line: 380, column: 13, scope: !1043, atomGroup: 32, atomRank: 1)
!1060 = !DILocation(line: 381, column: 24, scope: !942, atomGroup: 33, atomRank: 2)
!1061 = !DILocation(line: 381, column: 24, scope: !942, atomGroup: 33, atomRank: 1)
!1062 = !DILocation(line: 382, column: 35, scope: !1063)
!1063 = distinct !DILexicalBlock(scope: !942, file: !30, line: 381, column: 34)
!1064 = !DILocation(line: 382, column: 37, scope: !1063, atomGroup: 34, atomRank: 2)
!1065 = !DILocation(line: 382, column: 20, scope: !1063, atomGroup: 34, atomRank: 1)
!1066 = !DILocation(line: 383, column: 35, scope: !1063)
!1067 = !DILocation(line: 383, column: 37, scope: !1063, atomGroup: 35, atomRank: 2)
!1068 = !DILocation(line: 383, column: 18, scope: !1063)
!1069 = !DILocation(line: 383, column: 20, scope: !1063, atomGroup: 35, atomRank: 1)
!1070 = !DILocation(line: 384, column: 35, scope: !1063)
!1071 = !DILocation(line: 384, column: 37, scope: !1063, atomGroup: 36, atomRank: 2)
!1072 = !DILocation(line: 384, column: 18, scope: !1063)
!1073 = !DILocation(line: 384, column: 20, scope: !1063, atomGroup: 36, atomRank: 1)
!1074 = !DILocation(line: 385, column: 31, scope: !1063)
!1075 = !DILocation(line: 385, column: 49, scope: !1063)
!1076 = !DILocation(line: 385, column: 42, scope: !1063)
!1077 = !DILocation(line: 385, column: 33, scope: !1063, atomGroup: 37, atomRank: 2)
!1078 = !DILocation(line: 385, column: 20, scope: !1063, atomGroup: 37, atomRank: 1)
!1079 = !DILocation(line: 389, column: 13, scope: !1063, atomGroup: 41, atomRank: 1)
!1080 = !DILocation(line: 391, column: 26, scope: !941)
!1081 = !DILocation(line: 391, column: 38, scope: !941)
!1082 = !DILocation(line: 391, column: 32, scope: !941, atomGroup: 42, atomRank: 2)
!1083 = !DILocation(line: 0, scope: !941)
!1084 = !DILocation(line: 394, column: 35, scope: !1085)
!1085 = distinct !DILexicalBlock(scope: !941, file: !30, line: 394, column: 17)
!1086 = !DILocation(line: 394, column: 20, scope: !1085, atomGroup: 43, atomRank: 2)
!1087 = !DILocation(line: 394, column: 20, scope: !1085, atomGroup: 43, atomRank: 1)
!1088 = !DILocation(line: 395, column: 24, scope: !1089, atomGroup: 44, atomRank: 2)
!1089 = distinct !DILexicalBlock(scope: !1085, file: !30, line: 394, column: 50)
!1090 = !DILocation(line: 397, column: 30, scope: !1089)
!1091 = !DILocation(line: 397, column: 26, scope: !1089)
!1092 = !DILocation(line: 397, column: 32, scope: !1089, atomGroup: 46, atomRank: 2)
!1093 = !DILocation(line: 398, column: 30, scope: !1089)
!1094 = !DILocation(line: 398, column: 26, scope: !1089)
!1095 = !DILocation(line: 398, column: 32, scope: !1089, atomGroup: 47, atomRank: 2)
!1096 = !DILocation(line: 399, column: 39, scope: !1089)
!1097 = !DILocation(line: 399, column: 41, scope: !1089)
!1098 = !DILocation(line: 399, column: 68, scope: !1089)
!1099 = !DILocation(line: 399, column: 53, scope: !1089)
!1100 = !DILocation(line: 399, column: 47, scope: !1089)
!1101 = !DILocation(line: 399, column: 91, scope: !1089)
!1102 = !DILocation(line: 399, column: 76, scope: !1089)
!1103 = !DILocation(line: 399, column: 70, scope: !1089, atomGroup: 48, atomRank: 2)
!1104 = !DILocation(line: 399, column: 24, scope: !1089, atomGroup: 48, atomRank: 1)
!1105 = !DILocation(line: 400, column: 39, scope: !1089)
!1106 = !DILocation(line: 400, column: 41, scope: !1089)
!1107 = !DILocation(line: 400, column: 68, scope: !1089)
!1108 = !DILocation(line: 400, column: 53, scope: !1089)
!1109 = !DILocation(line: 400, column: 47, scope: !1089)
!1110 = !DILocation(line: 400, column: 91, scope: !1089)
!1111 = !DILocation(line: 400, column: 76, scope: !1089)
!1112 = !DILocation(line: 400, column: 70, scope: !1089, atomGroup: 49, atomRank: 2)
!1113 = !DILocation(line: 400, column: 22, scope: !1089)
!1114 = !DILocation(line: 400, column: 24, scope: !1089, atomGroup: 49, atomRank: 1)
!1115 = !DILocation(line: 401, column: 39, scope: !1089)
!1116 = !DILocation(line: 401, column: 41, scope: !1089)
!1117 = !DILocation(line: 401, column: 68, scope: !1089)
!1118 = !DILocation(line: 401, column: 53, scope: !1089)
!1119 = !DILocation(line: 401, column: 47, scope: !1089)
!1120 = !DILocation(line: 401, column: 91, scope: !1089)
!1121 = !DILocation(line: 401, column: 76, scope: !1089)
!1122 = !DILocation(line: 401, column: 70, scope: !1089, atomGroup: 50, atomRank: 2)
!1123 = !DILocation(line: 401, column: 22, scope: !1089)
!1124 = !DILocation(line: 401, column: 24, scope: !1089, atomGroup: 50, atomRank: 1)
!1125 = !DILocation(line: 402, column: 35, scope: !1089)
!1126 = !DILocation(line: 402, column: 53, scope: !1089)
!1127 = !DILocation(line: 402, column: 46, scope: !1089)
!1128 = !DILocation(line: 402, column: 37, scope: !1089, atomGroup: 51, atomRank: 2)
!1129 = !DILocation(line: 402, column: 24, scope: !1089, atomGroup: 51, atomRank: 1)
!1130 = !DILocation(line: 0, scope: !951)
!1131 = !DILocation(line: 409, column: 20, scope: !951, atomGroup: 56, atomRank: 1)
!1132 = !DILocation(line: 410, column: 17, scope: !949, atomGroup: 57, atomRank: 1)
!1133 = !DILocation(line: 411, column: 35, scope: !1134)
!1134 = distinct !DILexicalBlock(scope: !949, file: !30, line: 410, column: 27)
!1135 = !DILocation(line: 411, column: 37, scope: !1134, atomGroup: 58, atomRank: 2)
!1136 = !DILocation(line: 411, column: 20, scope: !1134, atomGroup: 58, atomRank: 1)
!1137 = !DILocation(line: 412, column: 35, scope: !1134)
!1138 = !DILocation(line: 412, column: 37, scope: !1134, atomGroup: 59, atomRank: 2)
!1139 = !DILocation(line: 412, column: 18, scope: !1134)
!1140 = !DILocation(line: 412, column: 20, scope: !1134, atomGroup: 59, atomRank: 1)
!1141 = !DILocation(line: 413, column: 35, scope: !1134)
!1142 = !DILocation(line: 413, column: 37, scope: !1134, atomGroup: 60, atomRank: 2)
!1143 = !DILocation(line: 413, column: 18, scope: !1134)
!1144 = !DILocation(line: 413, column: 20, scope: !1134, atomGroup: 60, atomRank: 1)
!1145 = !DILocation(line: 414, column: 31, scope: !1134)
!1146 = !DILocation(line: 414, column: 49, scope: !1134)
!1147 = !DILocation(line: 414, column: 42, scope: !1134)
!1148 = !DILocation(line: 414, column: 33, scope: !1134, atomGroup: 61, atomRank: 2)
!1149 = !DILocation(line: 414, column: 20, scope: !1134, atomGroup: 61, atomRank: 1)
!1150 = !DILocation(line: 418, column: 13, scope: !1134, atomGroup: 65, atomRank: 1)
!1151 = !DILocation(line: 420, column: 26, scope: !948)
!1152 = !DILocation(line: 420, column: 38, scope: !948)
!1153 = !DILocation(line: 420, column: 32, scope: !948, atomGroup: 66, atomRank: 2)
!1154 = !DILocation(line: 0, scope: !948)
!1155 = !DILocation(line: 423, column: 35, scope: !1156)
!1156 = distinct !DILexicalBlock(scope: !948, file: !30, line: 423, column: 17)
!1157 = !DILocation(line: 423, column: 20, scope: !1156, atomGroup: 67, atomRank: 2)
!1158 = !DILocation(line: 423, column: 20, scope: !1156, atomGroup: 67, atomRank: 1)
!1159 = !DILocation(line: 424, column: 24, scope: !1160, atomGroup: 68, atomRank: 2)
!1160 = distinct !DILexicalBlock(scope: !1156, file: !30, line: 423, column: 50)
!1161 = !DILocation(line: 426, column: 30, scope: !1160)
!1162 = !DILocation(line: 426, column: 26, scope: !1160)
!1163 = !DILocation(line: 426, column: 32, scope: !1160, atomGroup: 70, atomRank: 2)
!1164 = !DILocation(line: 427, column: 30, scope: !1160)
!1165 = !DILocation(line: 427, column: 26, scope: !1160)
!1166 = !DILocation(line: 427, column: 32, scope: !1160, atomGroup: 71, atomRank: 2)
!1167 = !DILocation(line: 428, column: 45, scope: !1160)
!1168 = !DILocation(line: 428, column: 30, scope: !1160)
!1169 = !DILocation(line: 428, column: 62, scope: !1160)
!1170 = !DILocation(line: 428, column: 64, scope: !1160)
!1171 = !DILocation(line: 428, column: 47, scope: !1160)
!1172 = !DILocation(line: 428, column: 91, scope: !1160)
!1173 = !DILocation(line: 428, column: 76, scope: !1160)
!1174 = !DILocation(line: 428, column: 70, scope: !1160, atomGroup: 72, atomRank: 2)
!1175 = !DILocation(line: 428, column: 24, scope: !1160, atomGroup: 72, atomRank: 1)
!1176 = !DILocation(line: 429, column: 45, scope: !1160)
!1177 = !DILocation(line: 429, column: 30, scope: !1160)
!1178 = !DILocation(line: 429, column: 62, scope: !1160)
!1179 = !DILocation(line: 429, column: 64, scope: !1160)
!1180 = !DILocation(line: 429, column: 47, scope: !1160)
!1181 = !DILocation(line: 429, column: 91, scope: !1160)
!1182 = !DILocation(line: 429, column: 76, scope: !1160)
!1183 = !DILocation(line: 429, column: 70, scope: !1160, atomGroup: 73, atomRank: 2)
!1184 = !DILocation(line: 429, column: 22, scope: !1160)
!1185 = !DILocation(line: 429, column: 24, scope: !1160, atomGroup: 73, atomRank: 1)
!1186 = !DILocation(line: 430, column: 45, scope: !1160)
!1187 = !DILocation(line: 430, column: 30, scope: !1160)
!1188 = !DILocation(line: 430, column: 62, scope: !1160)
!1189 = !DILocation(line: 430, column: 64, scope: !1160)
!1190 = !DILocation(line: 430, column: 47, scope: !1160)
!1191 = !DILocation(line: 430, column: 91, scope: !1160)
!1192 = !DILocation(line: 430, column: 76, scope: !1160)
!1193 = !DILocation(line: 430, column: 70, scope: !1160, atomGroup: 74, atomRank: 2)
!1194 = !DILocation(line: 430, column: 22, scope: !1160)
!1195 = !DILocation(line: 430, column: 24, scope: !1160, atomGroup: 74, atomRank: 1)
!1196 = !DILocation(line: 431, column: 35, scope: !1160)
!1197 = !DILocation(line: 431, column: 53, scope: !1160)
!1198 = !DILocation(line: 431, column: 46, scope: !1160)
!1199 = !DILocation(line: 431, column: 37, scope: !1160, atomGroup: 75, atomRank: 2)
!1200 = !DILocation(line: 431, column: 24, scope: !1160, atomGroup: 75, atomRank: 1)
!1201 = !DILocation(line: 0, scope: !955)
!1202 = !DILocation(line: 438, column: 20, scope: !955, atomGroup: 80, atomRank: 1)
!1203 = !DILocation(line: 0, scope: !954)
!1204 = !DILocation(line: 442, column: 31, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !954, file: !30, line: 442, column: 13)
!1206 = !DILocation(line: 442, column: 16, scope: !1205, atomGroup: 82, atomRank: 2)
!1207 = !DILocation(line: 442, column: 16, scope: !1205, atomGroup: 82, atomRank: 1)
!1208 = !DILocation(line: 443, column: 20, scope: !1209, atomGroup: 83, atomRank: 2)
!1209 = distinct !DILexicalBlock(scope: !1205, file: !30, line: 442, column: 46)
!1210 = !DILocation(line: 445, column: 26, scope: !1209)
!1211 = !DILocation(line: 445, column: 22, scope: !1209)
!1212 = !DILocation(line: 445, column: 28, scope: !1209, atomGroup: 85, atomRank: 2)
!1213 = !DILocation(line: 446, column: 26, scope: !1209)
!1214 = !DILocation(line: 446, column: 22, scope: !1209)
!1215 = !DILocation(line: 446, column: 28, scope: !1209, atomGroup: 86, atomRank: 2)
!1216 = !DILocation(line: 447, column: 41, scope: !1209)
!1217 = !DILocation(line: 447, column: 26, scope: !1209)
!1218 = !DILocation(line: 447, column: 64, scope: !1209)
!1219 = !DILocation(line: 447, column: 49, scope: !1209)
!1220 = !DILocation(line: 447, column: 43, scope: !1209)
!1221 = !DILocation(line: 447, column: 81, scope: !1209)
!1222 = !DILocation(line: 447, column: 83, scope: !1209)
!1223 = !DILocation(line: 447, column: 66, scope: !1209, atomGroup: 87, atomRank: 2)
!1224 = !DILocation(line: 447, column: 20, scope: !1209, atomGroup: 87, atomRank: 1)
!1225 = !DILocation(line: 448, column: 41, scope: !1209)
!1226 = !DILocation(line: 448, column: 26, scope: !1209)
!1227 = !DILocation(line: 448, column: 64, scope: !1209)
!1228 = !DILocation(line: 448, column: 49, scope: !1209)
!1229 = !DILocation(line: 448, column: 43, scope: !1209)
!1230 = !DILocation(line: 448, column: 81, scope: !1209)
!1231 = !DILocation(line: 448, column: 83, scope: !1209)
!1232 = !DILocation(line: 448, column: 66, scope: !1209, atomGroup: 88, atomRank: 2)
!1233 = !DILocation(line: 448, column: 18, scope: !1209)
!1234 = !DILocation(line: 448, column: 20, scope: !1209, atomGroup: 88, atomRank: 1)
!1235 = !DILocation(line: 449, column: 41, scope: !1209)
!1236 = !DILocation(line: 449, column: 26, scope: !1209)
!1237 = !DILocation(line: 449, column: 64, scope: !1209)
!1238 = !DILocation(line: 449, column: 49, scope: !1209)
!1239 = !DILocation(line: 449, column: 43, scope: !1209)
!1240 = !DILocation(line: 449, column: 81, scope: !1209)
!1241 = !DILocation(line: 449, column: 83, scope: !1209)
!1242 = !DILocation(line: 449, column: 66, scope: !1209, atomGroup: 89, atomRank: 2)
!1243 = !DILocation(line: 449, column: 18, scope: !1209)
!1244 = !DILocation(line: 449, column: 20, scope: !1209, atomGroup: 89, atomRank: 1)
!1245 = !DILocation(line: 450, column: 31, scope: !1209)
!1246 = !DILocation(line: 450, column: 49, scope: !1209)
!1247 = !DILocation(line: 450, column: 42, scope: !1209)
!1248 = !DILocation(line: 450, column: 33, scope: !1209, atomGroup: 90, atomRank: 2)
!1249 = !DILocation(line: 450, column: 20, scope: !1209, atomGroup: 90, atomRank: 1)
!1250 = !DILocation(line: 457, column: 46, scope: !958)
!1251 = !DILocation(line: 457, column: 40, scope: !958, atomGroup: 95, atomRank: 2)
!1252 = !DILocation(line: 0, scope: !958)
!1253 = !DILocation(line: 460, column: 31, scope: !1254)
!1254 = distinct !DILexicalBlock(scope: !958, file: !30, line: 460, column: 13)
!1255 = !DILocation(line: 460, column: 16, scope: !1254, atomGroup: 96, atomRank: 2)
!1256 = !DILocation(line: 460, column: 16, scope: !1254, atomGroup: 96, atomRank: 1)
!1257 = !DILocation(line: 461, column: 20, scope: !1258, atomGroup: 97, atomRank: 2)
!1258 = distinct !DILexicalBlock(scope: !1254, file: !30, line: 460, column: 46)
!1259 = !DILocation(line: 462, column: 26, scope: !1258)
!1260 = !DILocation(line: 462, column: 22, scope: !1258)
!1261 = !DILocation(line: 462, column: 28, scope: !1258, atomGroup: 98, atomRank: 2)
!1262 = !DILocation(line: 463, column: 26, scope: !1258)
!1263 = !DILocation(line: 463, column: 22, scope: !1258)
!1264 = !DILocation(line: 463, column: 28, scope: !1258, atomGroup: 99, atomRank: 2)
!1265 = !DILocation(line: 464, column: 26, scope: !1258)
!1266 = !DILocation(line: 464, column: 22, scope: !1258)
!1267 = !DILocation(line: 464, column: 28, scope: !1258, atomGroup: 100, atomRank: 2)
!1268 = !DILocation(line: 465, column: 41, scope: !1258)
!1269 = !DILocation(line: 465, column: 26, scope: !1258)
!1270 = !DILocation(line: 465, column: 64, scope: !1258)
!1271 = !DILocation(line: 465, column: 49, scope: !1258)
!1272 = !DILocation(line: 465, column: 43, scope: !1258)
!1273 = !DILocation(line: 465, column: 87, scope: !1258)
!1274 = !DILocation(line: 465, column: 72, scope: !1258)
!1275 = !DILocation(line: 465, column: 66, scope: !1258, atomGroup: 101, atomRank: 2)
!1276 = !DILocation(line: 465, column: 20, scope: !1258, atomGroup: 101, atomRank: 1)
!1277 = !DILocation(line: 466, column: 41, scope: !1258)
!1278 = !DILocation(line: 466, column: 26, scope: !1258)
!1279 = !DILocation(line: 466, column: 64, scope: !1258)
!1280 = !DILocation(line: 466, column: 49, scope: !1258)
!1281 = !DILocation(line: 466, column: 43, scope: !1258)
!1282 = !DILocation(line: 466, column: 87, scope: !1258)
!1283 = !DILocation(line: 466, column: 72, scope: !1258)
!1284 = !DILocation(line: 466, column: 66, scope: !1258, atomGroup: 102, atomRank: 2)
!1285 = !DILocation(line: 466, column: 18, scope: !1258)
!1286 = !DILocation(line: 466, column: 20, scope: !1258, atomGroup: 102, atomRank: 1)
!1287 = !DILocation(line: 467, column: 41, scope: !1258)
!1288 = !DILocation(line: 467, column: 26, scope: !1258)
!1289 = !DILocation(line: 467, column: 64, scope: !1258)
!1290 = !DILocation(line: 467, column: 49, scope: !1258)
!1291 = !DILocation(line: 467, column: 43, scope: !1258)
!1292 = !DILocation(line: 467, column: 87, scope: !1258)
!1293 = !DILocation(line: 467, column: 72, scope: !1258)
!1294 = !DILocation(line: 467, column: 66, scope: !1258, atomGroup: 103, atomRank: 2)
!1295 = !DILocation(line: 467, column: 18, scope: !1258)
!1296 = !DILocation(line: 467, column: 20, scope: !1258, atomGroup: 103, atomRank: 1)
!1297 = !DILocation(line: 468, column: 31, scope: !1258)
!1298 = !DILocation(line: 468, column: 49, scope: !1258)
!1299 = !DILocation(line: 468, column: 42, scope: !1258)
!1300 = !DILocation(line: 468, column: 33, scope: !1258, atomGroup: 104, atomRank: 2)
!1301 = !DILocation(line: 468, column: 20, scope: !1258, atomGroup: 104, atomRank: 1)
!1302 = !DILocation(line: 476, column: 1, scope: !909)
!1303 = !DILocation(line: 476, column: 1, scope: !909, atomGroup: 110, atomRank: 1)
!1304 = distinct !DISubprogram(name: "ColSphere_TestObb", scope: !30, file: !30, line: 479, type: !1305, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1307, keyInstructions: true)
!1305 = !DISubroutineType(types: !1306)
!1306 = !{!33, !638, !912}
!1307 = !{!1308, !1309, !1310, !1311, !1312}
!1308 = !DILocalVariable(name: "sph", arg: 1, scope: !1304, file: !30, line: 479, type: !638)
!1309 = !DILocalVariable(name: "obb", arg: 2, scope: !1304, file: !30, line: 479, type: !912)
!1310 = !DILocalVariable(name: "d", scope: !1304, file: !30, line: 480, type: !4)
!1311 = !DILocalVariable(name: "p", scope: !1304, file: !30, line: 481, type: !4)
!1312 = !DILocalVariable(name: "loc", scope: !1304, file: !30, line: 482, type: !4)
!1313 = distinct !DIAssignID()
!1314 = !DILocation(line: 0, scope: !1304)
!1315 = distinct !DIAssignID()
!1316 = distinct !DIAssignID()
!1317 = !DILocation(line: 480, column: 5, scope: !1304)
!1318 = !DILocation(line: 481, column: 5, scope: !1304)
!1319 = !DILocation(line: 482, column: 5, scope: !1304)
!1320 = !DILocation(line: 484, column: 5, scope: !1304)
!1321 = !DILocation(line: 485, column: 15, scope: !1304)
!1322 = !DILocation(line: 485, column: 24, scope: !1304)
!1323 = !DILocation(line: 485, column: 32, scope: !1304)
!1324 = !DILocation(line: 485, column: 17, scope: !1304)
!1325 = !DILocation(line: 485, column: 38, scope: !1304)
!1326 = !DILocation(line: 485, column: 55, scope: !1304)
!1327 = !DILocation(line: 485, column: 40, scope: !1304)
!1328 = !DILocation(line: 485, column: 34, scope: !1304)
!1329 = !DILocation(line: 485, column: 61, scope: !1304)
!1330 = !DILocation(line: 485, column: 78, scope: !1304)
!1331 = !DILocation(line: 485, column: 63, scope: !1304)
!1332 = !DILocation(line: 485, column: 57, scope: !1304, atomGroup: 1, atomRank: 2)
!1333 = !DILocation(line: 485, column: 11, scope: !1304, atomGroup: 1, atomRank: 1)
!1334 = distinct !DIAssignID()
!1335 = !DILocation(line: 486, column: 19, scope: !1304)
!1336 = !DILocation(line: 486, column: 32, scope: !1304)
!1337 = !DILocation(line: 486, column: 17, scope: !1304)
!1338 = !DILocation(line: 486, column: 55, scope: !1304)
!1339 = !DILocation(line: 486, column: 40, scope: !1304)
!1340 = !DILocation(line: 486, column: 34, scope: !1304)
!1341 = !DILocation(line: 486, column: 78, scope: !1304)
!1342 = !DILocation(line: 486, column: 63, scope: !1304)
!1343 = !DILocation(line: 486, column: 57, scope: !1304, atomGroup: 2, atomRank: 2)
!1344 = !DILocation(line: 486, column: 9, scope: !1304)
!1345 = !DILocation(line: 486, column: 11, scope: !1304, atomGroup: 2, atomRank: 1)
!1346 = distinct !DIAssignID()
!1347 = !DILocation(line: 487, column: 19, scope: !1304)
!1348 = !DILocation(line: 487, column: 32, scope: !1304)
!1349 = !DILocation(line: 487, column: 17, scope: !1304)
!1350 = !DILocation(line: 487, column: 55, scope: !1304)
!1351 = !DILocation(line: 487, column: 40, scope: !1304)
!1352 = !DILocation(line: 487, column: 34, scope: !1304)
!1353 = !DILocation(line: 487, column: 78, scope: !1304)
!1354 = !DILocation(line: 487, column: 63, scope: !1304)
!1355 = !DILocation(line: 487, column: 57, scope: !1304, atomGroup: 3, atomRank: 2)
!1356 = !DILocation(line: 487, column: 9, scope: !1304)
!1357 = !DILocation(line: 487, column: 11, scope: !1304, atomGroup: 3, atomRank: 1)
!1358 = distinct !DIAssignID()
!1359 = !DILocation(line: 488, column: 5, scope: !1304)
!1360 = !DILocation(line: 489, column: 11, scope: !1361)
!1361 = distinct !DILexicalBlock(scope: !1304, file: !30, line: 489, column: 9)
!1362 = !DILocation(line: 489, column: 13, scope: !1361, atomGroup: 4, atomRank: 2)
!1363 = !DILocation(line: 489, column: 13, scope: !1361, atomGroup: 4, atomRank: 1)
!1364 = !DILocation(line: 492, column: 11, scope: !1365)
!1365 = distinct !DILexicalBlock(scope: !1304, file: !30, line: 492, column: 9)
!1366 = !DILocation(line: 492, column: 13, scope: !1365, atomGroup: 6, atomRank: 2)
!1367 = !DILocation(line: 492, column: 13, scope: !1365, atomGroup: 6, atomRank: 1)
!1368 = !DILocation(line: 495, column: 11, scope: !1369)
!1369 = distinct !DILexicalBlock(scope: !1304, file: !30, line: 495, column: 9)
!1370 = !DILocation(line: 495, column: 13, scope: !1369, atomGroup: 8, atomRank: 2)
!1371 = !DILocation(line: 495, column: 13, scope: !1369, atomGroup: 8, atomRank: 1)
!1372 = !DILocation(line: 498, column: 17, scope: !1304)
!1373 = !DILocation(line: 498, column: 22, scope: !1304)
!1374 = !DILocation(line: 498, column: 9, scope: !1304, atomGroup: 10, atomRank: 2)
!1375 = distinct !DIAssignID()
!1376 = !DILocation(line: 499, column: 22, scope: !1304)
!1377 = !DILocation(line: 499, column: 9, scope: !1304, atomGroup: 11, atomRank: 2)
!1378 = distinct !DIAssignID()
!1379 = !DILocation(line: 500, column: 22, scope: !1304)
!1380 = !DILocation(line: 500, column: 9, scope: !1304, atomGroup: 12, atomRank: 2)
!1381 = distinct !DIAssignID()
!1382 = !DILocation(line: 501, column: 20, scope: !1383)
!1383 = distinct !DILexicalBlock(scope: !1304, file: !30, line: 501, column: 9)
!1384 = !DILocation(line: 501, column: 13, scope: !1383, atomGroup: 13, atomRank: 2)
!1385 = !DILocation(line: 501, column: 27, scope: !1383, atomGroup: 13, atomRank: 1)
!1386 = !DILocation(line: 501, column: 34, scope: !1383, atomGroup: 14, atomRank: 2)
!1387 = !DILocation(line: 501, column: 48, scope: !1383, atomGroup: 14, atomRank: 1)
!1388 = !DILocation(line: 504, column: 13, scope: !1389, atomGroup: 17, atomRank: 2)
!1389 = distinct !DILexicalBlock(scope: !1304, file: !30, line: 504, column: 9)
!1390 = !DILocation(line: 504, column: 13, scope: !1389, atomGroup: 17, atomRank: 1)
!1391 = !DILocation(line: 505, column: 17, scope: !1392, atomGroup: 18, atomRank: 1)
!1392 = distinct !DILexicalBlock(scope: !1393, file: !30, line: 505, column: 13)
!1393 = distinct !DILexicalBlock(scope: !1389, file: !30, line: 504, column: 23)
!1394 = !DILocation(line: 511, column: 20, scope: !1393)
!1395 = !DILocation(line: 511, column: 32, scope: !1393)
!1396 = !DILocation(line: 511, column: 26, scope: !1393)
!1397 = !DILocation(line: 511, column: 53, scope: !1393)
!1398 = !DILocation(line: 511, column: 38, scope: !1393, atomGroup: 22, atomRank: 3)
!1399 = !DILocation(line: 511, column: 9, scope: !1393, atomGroup: 22, atomRank: 1)
!1400 = !DILocation(line: 513, column: 13, scope: !1401, atomGroup: 23, atomRank: 1)
!1401 = distinct !DILexicalBlock(scope: !1304, file: !30, line: 513, column: 9)
!1402 = !DILocation(line: 514, column: 17, scope: !1403, atomGroup: 24, atomRank: 1)
!1403 = distinct !DILexicalBlock(scope: !1404, file: !30, line: 514, column: 13)
!1404 = distinct !DILexicalBlock(scope: !1401, file: !30, line: 513, column: 23)
!1405 = !DILocation(line: 517, column: 20, scope: !1404)
!1406 = !DILocation(line: 517, column: 32, scope: !1404)
!1407 = !DILocation(line: 517, column: 26, scope: !1404)
!1408 = !DILocation(line: 517, column: 53, scope: !1404)
!1409 = !DILocation(line: 517, column: 38, scope: !1404, atomGroup: 26, atomRank: 3)
!1410 = !DILocation(line: 517, column: 9, scope: !1404, atomGroup: 26, atomRank: 1)
!1411 = !DILocation(line: 0, scope: !1412)
!1412 = distinct !DILexicalBlock(scope: !1304, file: !30, line: 519, column: 9)
!1413 = !DILocation(line: 519, column: 13, scope: !1412, atomGroup: 27, atomRank: 1)
!1414 = !DILocation(line: 520, column: 50, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1416, file: !30, line: 520, column: 13)
!1416 = distinct !DILexicalBlock(scope: !1412, file: !30, line: 519, column: 23)
!1417 = !DILocation(line: 520, column: 35, scope: !1415, atomGroup: 28, atomRank: 2)
!1418 = !DILocation(line: 520, column: 35, scope: !1415, atomGroup: 28, atomRank: 1)
!1419 = !DILocation(line: 523, column: 44, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1412, file: !30, line: 523, column: 16)
!1421 = !DILocation(line: 523, column: 38, scope: !1420)
!1422 = !DILocation(line: 523, column: 65, scope: !1420)
!1423 = !DILocation(line: 523, column: 50, scope: !1420, atomGroup: 30, atomRank: 2)
!1424 = !DILocation(line: 523, column: 50, scope: !1420, atomGroup: 30, atomRank: 1)
!1425 = !DILocation(line: 526, column: 5, scope: !1304, atomGroup: 32, atomRank: 1)
!1426 = !DILocation(line: 527, column: 1, scope: !1304)
!1427 = !DILocation(line: 527, column: 1, scope: !1304, atomGroup: 33, atomRank: 1)
!1428 = distinct !DISubprogram(name: "ColSphere_TestRay", scope: !30, file: !30, line: 530, type: !1429, scopeLine: 530, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1437, keyInstructions: true)
!1429 = !DISubroutineType(types: !1430)
!1430 = !{!33, !638, !1431, !35, !116}
!1431 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1432, size: 64)
!1432 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpRay", file: !5, line: 65, baseType: !1433)
!1433 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpRay", file: !5, line: 62, size: 256, elements: !1434)
!1434 = !{!1435, !1436}
!1435 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !1433, file: !5, line: 63, baseType: !4, size: 128, align: 128)
!1436 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !1433, file: !5, line: 64, baseType: !4, size: 128, align: 128, offset: 128)
!1437 = !{!1438, !1439, !1440, !1441, !1442, !1443, !1444, !1445}
!1438 = !DILocalVariable(name: "sph", arg: 1, scope: !1428, file: !30, line: 530, type: !638)
!1439 = !DILocalVariable(name: "ray", arg: 2, scope: !1428, file: !30, line: 530, type: !1431)
!1440 = !DILocalVariable(name: "t", arg: 3, scope: !1428, file: !30, line: 530, type: !35)
!1441 = !DILocalVariable(name: "pos", arg: 4, scope: !1428, file: !30, line: 530, type: !116)
!1442 = !DILocalVariable(name: "d", scope: !1428, file: !30, line: 531, type: !4)
!1443 = !DILocalVariable(name: "b", scope: !1428, file: !30, line: 532, type: !9)
!1444 = !DILocalVariable(name: "c", scope: !1428, file: !30, line: 533, type: !9)
!1445 = !DILocalVariable(name: "disc", scope: !1428, file: !30, line: 534, type: !9)
!1446 = distinct !DIAssignID()
!1447 = !DILocation(line: 0, scope: !1428)
!1448 = !DILocation(line: 531, column: 5, scope: !1428)
!1449 = !DILocation(line: 536, column: 5, scope: !1428)
!1450 = !DILocation(line: 537, column: 28, scope: !1428)
!1451 = !DILocation(line: 537, column: 9, scope: !1428, atomGroup: 1, atomRank: 2)
!1452 = !DILocation(line: 538, column: 9, scope: !1428)
!1453 = !DILocation(line: 538, column: 33, scope: !1428)
!1454 = !DILocation(line: 538, column: 40, scope: !1428)
!1455 = !DILocation(line: 538, column: 26, scope: !1428, atomGroup: 2, atomRank: 2)
!1456 = !DILocation(line: 539, column: 11, scope: !1457, atomGroup: 3, atomRank: 2)
!1457 = distinct !DILexicalBlock(scope: !1428, file: !30, line: 539, column: 9)
!1458 = !DILocation(line: 539, column: 20, scope: !1457, atomGroup: 3, atomRank: 1)
!1459 = !DILocation(line: 542, column: 14, scope: !1428)
!1460 = !DILocation(line: 542, column: 18, scope: !1428, atomGroup: 6, atomRank: 2)
!1461 = !DILocation(line: 543, column: 14, scope: !1462, atomGroup: 7, atomRank: 2)
!1462 = distinct !DILexicalBlock(scope: !1428, file: !30, line: 543, column: 9)
!1463 = !DILocation(line: 543, column: 14, scope: !1462, atomGroup: 7, atomRank: 1)
!1464 = !DILocation(line: 546, column: 10, scope: !1428)
!1465 = !DILocation(line: 546, column: 15, scope: !1428)
!1466 = !DILocation(line: 546, column: 13, scope: !1428, atomGroup: 9, atomRank: 2)
!1467 = !DILocation(line: 547, column: 12, scope: !1468, atomGroup: 10, atomRank: 2)
!1468 = distinct !DILexicalBlock(scope: !1428, file: !30, line: 547, column: 9)
!1469 = !DILocation(line: 547, column: 12, scope: !1468, atomGroup: 10, atomRank: 1)
!1470 = !DILocation(line: 550, column: 26, scope: !1428)
!1471 = !DILocation(line: 550, column: 44, scope: !1428)
!1472 = !DILocation(line: 550, column: 33, scope: !1428)
!1473 = !DILocation(line: 550, column: 28, scope: !1428, atomGroup: 12, atomRank: 2)
!1474 = !DILocation(line: 550, column: 12, scope: !1428, atomGroup: 12, atomRank: 1)
!1475 = !DILocation(line: 551, column: 26, scope: !1428)
!1476 = !DILocation(line: 551, column: 30, scope: !1428)
!1477 = !DILocation(line: 551, column: 44, scope: !1428)
!1478 = !DILocation(line: 551, column: 33, scope: !1428)
!1479 = !DILocation(line: 551, column: 28, scope: !1428, atomGroup: 13, atomRank: 2)
!1480 = !DILocation(line: 551, column: 10, scope: !1428)
!1481 = !DILocation(line: 551, column: 12, scope: !1428, atomGroup: 13, atomRank: 1)
!1482 = !DILocation(line: 552, column: 26, scope: !1428)
!1483 = !DILocation(line: 552, column: 30, scope: !1428)
!1484 = !DILocation(line: 552, column: 44, scope: !1428)
!1485 = !DILocation(line: 552, column: 33, scope: !1428)
!1486 = !DILocation(line: 552, column: 28, scope: !1428, atomGroup: 14, atomRank: 2)
!1487 = !DILocation(line: 552, column: 10, scope: !1428)
!1488 = !DILocation(line: 552, column: 12, scope: !1428, atomGroup: 14, atomRank: 1)
!1489 = !DILocation(line: 553, column: 10, scope: !1428)
!1490 = !DILocation(line: 553, column: 12, scope: !1428, atomGroup: 15, atomRank: 1)
!1491 = !DILocation(line: 554, column: 5, scope: !1428, atomGroup: 16, atomRank: 1)
!1492 = !DILocation(line: 555, column: 1, scope: !1428)
!1493 = !DILocation(line: 555, column: 1, scope: !1428, atomGroup: 17, atomRank: 1)
!1494 = distinct !DISubprogram(name: "ColSphere_TestSphere", scope: !30, file: !30, line: 599, type: !1495, scopeLine: 599, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1497, keyInstructions: true)
!1495 = !DISubroutineType(types: !1496)
!1496 = !{!33, !638, !638}
!1497 = !{!1498, !1499, !1500, !1501}
!1498 = !DILocalVariable(name: "a", arg: 1, scope: !1494, file: !30, line: 599, type: !638)
!1499 = !DILocalVariable(name: "b", arg: 2, scope: !1494, file: !30, line: 599, type: !638)
!1500 = !DILocalVariable(name: "d", scope: !1494, file: !30, line: 600, type: !4)
!1501 = !DILocalVariable(name: "r", scope: !1494, file: !30, line: 601, type: !9)
!1502 = distinct !DIAssignID()
!1503 = !DILocation(line: 0, scope: !1494)
!1504 = !DILocation(line: 600, column: 5, scope: !1494)
!1505 = !DILocation(line: 601, column: 16, scope: !1494)
!1506 = !DILocation(line: 601, column: 28, scope: !1494)
!1507 = !DILocation(line: 601, column: 23, scope: !1494, atomGroup: 1, atomRank: 2)
!1508 = !DILocation(line: 603, column: 5, scope: !1494)
!1509 = !DILocation(line: 604, column: 9, scope: !1510)
!1510 = distinct !DILexicalBlock(scope: !1494, file: !30, line: 604, column: 9)
!1511 = !DILocation(line: 604, column: 32, scope: !1510)
!1512 = !DILocation(line: 604, column: 27, scope: !1510, atomGroup: 2, atomRank: 2)
!1513 = !DILocation(line: 608, column: 1, scope: !1494)
!1514 = !DILocation(line: 608, column: 1, scope: !1494, atomGroup: 5, atomRank: 1)
!1515 = !DISubprogram(name: "Vec3_LengthSq", scope: !30, file: !30, line: 57, type: !1516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1516 = !DISubroutineType(types: !1517)
!1517 = !{!9, !116}
!1518 = distinct !DISubprogram(name: "ColSphere_ContactSphere", scope: !30, file: !30, line: 611, type: !1519, scopeLine: 611, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1521, keyInstructions: true)
!1519 = !DISubroutineType(types: !1520)
!1520 = !{!33, !638, !638, !116, !116, !35}
!1521 = !{!1522, !1523, !1524, !1525, !1526, !1527, !1528, !1529}
!1522 = !DILocalVariable(name: "a", arg: 1, scope: !1518, file: !30, line: 611, type: !638)
!1523 = !DILocalVariable(name: "b", arg: 2, scope: !1518, file: !30, line: 611, type: !638)
!1524 = !DILocalVariable(name: "nrm", arg: 3, scope: !1518, file: !30, line: 611, type: !116)
!1525 = !DILocalVariable(name: "pos", arg: 4, scope: !1518, file: !30, line: 611, type: !116)
!1526 = !DILocalVariable(name: "depth", arg: 5, scope: !1518, file: !30, line: 611, type: !35)
!1527 = !DILocalVariable(name: "d", scope: !1518, file: !30, line: 612, type: !4)
!1528 = !DILocalVariable(name: "r", scope: !1518, file: !30, line: 613, type: !9)
!1529 = !DILocalVariable(name: "dist", scope: !1518, file: !30, line: 614, type: !9)
!1530 = distinct !DIAssignID()
!1531 = !DILocation(line: 0, scope: !1518)
!1532 = !DILocation(line: 612, column: 5, scope: !1518)
!1533 = !DILocation(line: 613, column: 16, scope: !1518)
!1534 = !DILocation(line: 613, column: 28, scope: !1518)
!1535 = !DILocation(line: 613, column: 23, scope: !1518, atomGroup: 1, atomRank: 2)
!1536 = !DILocation(line: 616, column: 5, scope: !1518)
!1537 = !DILocation(line: 617, column: 12, scope: !1518, atomGroup: 2, atomRank: 2)
!1538 = !DILocation(line: 618, column: 21, scope: !1539)
!1539 = distinct !DILexicalBlock(scope: !1518, file: !30, line: 618, column: 9)
!1540 = !DILocation(line: 618, column: 16, scope: !1539, atomGroup: 3, atomRank: 2)
!1541 = !DILocation(line: 618, column: 9, scope: !1539, atomGroup: 3, atomRank: 1)
!1542 = !DILocation(line: 621, column: 12, scope: !1518, atomGroup: 5, atomRank: 2)
!1543 = !DILocation(line: 622, column: 16, scope: !1518, atomGroup: 6, atomRank: 2)
!1544 = !DILocation(line: 622, column: 12, scope: !1518, atomGroup: 6, atomRank: 1)
!1545 = !DILocation(line: 623, column: 16, scope: !1518)
!1546 = !DILocation(line: 623, column: 18, scope: !1518, atomGroup: 7, atomRank: 2)
!1547 = !DILocation(line: 623, column: 12, scope: !1518, atomGroup: 7, atomRank: 1)
!1548 = !DILocation(line: 624, column: 16, scope: !1518)
!1549 = !DILocation(line: 624, column: 18, scope: !1518, atomGroup: 8, atomRank: 2)
!1550 = !DILocation(line: 624, column: 10, scope: !1518)
!1551 = !DILocation(line: 624, column: 12, scope: !1518, atomGroup: 8, atomRank: 1)
!1552 = !DILocation(line: 625, column: 16, scope: !1518)
!1553 = !DILocation(line: 625, column: 18, scope: !1518, atomGroup: 9, atomRank: 2)
!1554 = !DILocation(line: 625, column: 10, scope: !1518)
!1555 = !DILocation(line: 625, column: 12, scope: !1518, atomGroup: 9, atomRank: 1)
!1556 = !DILocation(line: 626, column: 21, scope: !1518)
!1557 = !DILocation(line: 626, column: 38, scope: !1518)
!1558 = !DILocation(line: 626, column: 47, scope: !1518)
!1559 = !DILocation(line: 626, column: 54, scope: !1518)
!1560 = !DILocation(line: 626, column: 45, scope: !1518)
!1561 = !DILocation(line: 626, column: 32, scope: !1518)
!1562 = !DILocation(line: 626, column: 23, scope: !1518, atomGroup: 10, atomRank: 2)
!1563 = !DILocation(line: 626, column: 12, scope: !1518, atomGroup: 10, atomRank: 1)
!1564 = !DILocation(line: 627, column: 21, scope: !1518)
!1565 = !DILocation(line: 627, column: 30, scope: !1518)
!1566 = !DILocation(line: 627, column: 38, scope: !1518)
!1567 = !DILocation(line: 627, column: 47, scope: !1518)
!1568 = !DILocation(line: 627, column: 54, scope: !1518)
!1569 = !DILocation(line: 627, column: 45, scope: !1518)
!1570 = !DILocation(line: 627, column: 32, scope: !1518)
!1571 = !DILocation(line: 627, column: 23, scope: !1518, atomGroup: 11, atomRank: 2)
!1572 = !DILocation(line: 627, column: 10, scope: !1518)
!1573 = !DILocation(line: 627, column: 12, scope: !1518, atomGroup: 11, atomRank: 1)
!1574 = !DILocation(line: 628, column: 21, scope: !1518)
!1575 = !DILocation(line: 628, column: 30, scope: !1518)
!1576 = !DILocation(line: 628, column: 38, scope: !1518)
!1577 = !DILocation(line: 628, column: 47, scope: !1518)
!1578 = !DILocation(line: 628, column: 54, scope: !1518)
!1579 = !DILocation(line: 628, column: 45, scope: !1518)
!1580 = !DILocation(line: 628, column: 32, scope: !1518)
!1581 = !DILocation(line: 628, column: 23, scope: !1518, atomGroup: 12, atomRank: 2)
!1582 = !DILocation(line: 628, column: 10, scope: !1518)
!1583 = !DILocation(line: 628, column: 12, scope: !1518, atomGroup: 12, atomRank: 1)
!1584 = !DILocation(line: 629, column: 5, scope: !1518)
!1585 = !DILocation(line: 630, column: 5, scope: !1518, atomGroup: 13, atomRank: 1)
!1586 = !DILocation(line: 631, column: 1, scope: !1518)
!1587 = !DILocation(line: 631, column: 1, scope: !1518, atomGroup: 14, atomRank: 1)
!1588 = distinct !DISubprogram(name: "ColSphere_SweepSphere", scope: !30, file: !30, line: 637, type: !1519, scopeLine: 637, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1589, keyInstructions: true)
!1589 = !{!1590, !1591, !1592, !1593, !1594, !1595, !1596, !1597, !1598, !1599, !1600, !1601}
!1590 = !DILocalVariable(name: "a", arg: 1, scope: !1588, file: !30, line: 637, type: !638)
!1591 = !DILocalVariable(name: "b", arg: 2, scope: !1588, file: !30, line: 637, type: !638)
!1592 = !DILocalVariable(name: "moveA", arg: 3, scope: !1588, file: !30, line: 637, type: !116)
!1593 = !DILocalVariable(name: "moveB", arg: 4, scope: !1588, file: !30, line: 637, type: !116)
!1594 = !DILocalVariable(name: "t", arg: 5, scope: !1588, file: !30, line: 637, type: !35)
!1595 = !DILocalVariable(name: "d", scope: !1588, file: !30, line: 638, type: !4)
!1596 = !DILocalVariable(name: "v", scope: !1588, file: !30, line: 639, type: !4)
!1597 = !DILocalVariable(name: "r", scope: !1588, file: !30, line: 640, type: !9)
!1598 = !DILocalVariable(name: "qa", scope: !1588, file: !30, line: 641, type: !9)
!1599 = !DILocalVariable(name: "qb", scope: !1588, file: !30, line: 642, type: !9)
!1600 = !DILocalVariable(name: "qc", scope: !1588, file: !30, line: 643, type: !9)
!1601 = !DILocalVariable(name: "disc", scope: !1588, file: !30, line: 644, type: !9)
!1602 = distinct !DIAssignID()
!1603 = !DILocation(line: 0, scope: !1588)
!1604 = distinct !DIAssignID()
!1605 = !DILocation(line: 638, column: 5, scope: !1588)
!1606 = !DILocation(line: 639, column: 5, scope: !1588)
!1607 = !DILocation(line: 646, column: 5, scope: !1588)
!1608 = !DILocation(line: 647, column: 5, scope: !1588)
!1609 = !DILocation(line: 648, column: 12, scope: !1588)
!1610 = !DILocation(line: 648, column: 24, scope: !1588)
!1611 = !DILocation(line: 648, column: 19, scope: !1588, atomGroup: 1, atomRank: 2)
!1612 = !DILocation(line: 649, column: 10, scope: !1588)
!1613 = !DILocation(line: 649, column: 31, scope: !1588)
!1614 = !DILocation(line: 649, column: 27, scope: !1588, atomGroup: 2, atomRank: 2)
!1615 = !DILocation(line: 650, column: 12, scope: !1616, atomGroup: 3, atomRank: 2)
!1616 = distinct !DILexicalBlock(scope: !1588, file: !30, line: 650, column: 9)
!1617 = !DILocation(line: 650, column: 12, scope: !1616, atomGroup: 3, atomRank: 1)
!1618 = !DILocation(line: 654, column: 10, scope: !1588, atomGroup: 6, atomRank: 2)
!1619 = !DILocation(line: 655, column: 12, scope: !1620, atomGroup: 7, atomRank: 2)
!1620 = distinct !DILexicalBlock(scope: !1588, file: !30, line: 655, column: 9)
!1621 = !DILocation(line: 655, column: 12, scope: !1620, atomGroup: 7, atomRank: 1)
!1622 = !DILocation(line: 658, column: 10, scope: !1588, atomGroup: 9, atomRank: 2)
!1623 = !DILocation(line: 659, column: 12, scope: !1624, atomGroup: 10, atomRank: 2)
!1624 = distinct !DILexicalBlock(scope: !1588, file: !30, line: 659, column: 9)
!1625 = !DILocation(line: 659, column: 12, scope: !1624, atomGroup: 10, atomRank: 1)
!1626 = !DILocation(line: 662, column: 15, scope: !1588)
!1627 = !DILocation(line: 662, column: 25, scope: !1588)
!1628 = !DILocation(line: 662, column: 20, scope: !1588, atomGroup: 12, atomRank: 2)
!1629 = !DILocation(line: 663, column: 14, scope: !1630, atomGroup: 13, atomRank: 2)
!1630 = distinct !DILexicalBlock(scope: !1588, file: !30, line: 663, column: 9)
!1631 = !DILocation(line: 663, column: 14, scope: !1630, atomGroup: 13, atomRank: 1)
!1632 = !DILocation(line: 666, column: 11, scope: !1588)
!1633 = !DILocation(line: 666, column: 17, scope: !1588)
!1634 = !DILocation(line: 666, column: 15, scope: !1588)
!1635 = !DILocation(line: 666, column: 35, scope: !1588, atomGroup: 15, atomRank: 2)
!1636 = !DILocation(line: 667, column: 5, scope: !1588, atomGroup: 16, atomRank: 1)
!1637 = !DILocation(line: 668, column: 1, scope: !1588)
!1638 = !DILocation(line: 668, column: 1, scope: !1588, atomGroup: 17, atomRank: 1)
!1639 = distinct !DISubprogram(name: "ColSphere_SeparateSphere", scope: !30, file: !30, line: 672, type: !1640, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1642, keyInstructions: true)
!1640 = !DISubroutineType(types: !1641)
!1641 = !{!33, !638, !638, !116, !116, !116}
!1642 = !{!1643, !1644, !1645, !1646, !1647, !1648, !1649, !1650, !1651}
!1643 = !DILocalVariable(name: "a", arg: 1, scope: !1639, file: !30, line: 672, type: !638)
!1644 = !DILocalVariable(name: "b", arg: 2, scope: !1639, file: !30, line: 672, type: !638)
!1645 = !DILocalVariable(name: "posA", arg: 3, scope: !1639, file: !30, line: 672, type: !116)
!1646 = !DILocalVariable(name: "posB", arg: 4, scope: !1639, file: !30, line: 672, type: !116)
!1647 = !DILocalVariable(name: "nrm", arg: 5, scope: !1639, file: !30, line: 672, type: !116)
!1648 = !DILocalVariable(name: "dist", scope: !1639, file: !30, line: 673, type: !9)
!1649 = !DILocalVariable(name: "r", scope: !1639, file: !30, line: 674, type: !9)
!1650 = !DILocalVariable(name: "push", scope: !1639, file: !30, line: 675, type: !9)
!1651 = !DILocalVariable(name: "inv", scope: !1652, file: !30, line: 681, type: !9)
!1652 = distinct !DILexicalBlock(scope: !1653, file: !30, line: 680, column: 25)
!1653 = distinct !DILexicalBlock(scope: !1639, file: !30, line: 680, column: 9)
!1654 = !DILocation(line: 0, scope: !1639)
!1655 = !DILocation(line: 677, column: 5, scope: !1639)
!1656 = !DILocation(line: 678, column: 23, scope: !1639)
!1657 = !DILocation(line: 678, column: 12, scope: !1639, atomGroup: 1, atomRank: 2)
!1658 = !DILocation(line: 680, column: 14, scope: !1653, atomGroup: 3, atomRank: 2)
!1659 = !DILocation(line: 680, column: 14, scope: !1653, atomGroup: 3, atomRank: 1)
!1660 = !DILocation(line: 681, column: 33, scope: !1652, atomGroup: 4, atomRank: 2)
!1661 = !DILocation(line: 0, scope: !1652)
!1662 = !DILocation(line: 683, column: 16, scope: !1652)
!1663 = !DILocation(line: 683, column: 16, scope: !1652, atomGroup: 5, atomRank: 2)
!1664 = !DILocation(line: 683, column: 16, scope: !1652, atomGroup: 5, atomRank: 1)
!1665 = !DILocation(line: 684, column: 14, scope: !1652)
!1666 = !DILocation(line: 684, column: 16, scope: !1652)
!1667 = !DILocation(line: 684, column: 16, scope: !1652, atomGroup: 6, atomRank: 2)
!1668 = !DILocation(line: 684, column: 16, scope: !1652, atomGroup: 6, atomRank: 1)
!1669 = !DILocation(line: 685, column: 14, scope: !1652)
!1670 = !DILocation(line: 685, column: 16, scope: !1652)
!1671 = !DILocation(line: 685, column: 16, scope: !1652, atomGroup: 7, atomRank: 2)
!1672 = !DILocation(line: 685, column: 16, scope: !1652, atomGroup: 7, atomRank: 1)
!1673 = !DILocation(line: 687, column: 5, scope: !1652)
!1674 = !DILocation(line: 688, column: 16, scope: !1675, atomGroup: 9, atomRank: 1)
!1675 = distinct !DILexicalBlock(scope: !1653, file: !30, line: 687, column: 12)
!1676 = !DILocation(line: 689, column: 14, scope: !1675)
!1677 = !DILocation(line: 689, column: 16, scope: !1675, atomGroup: 10, atomRank: 1)
!1678 = !DILocation(line: 690, column: 14, scope: !1675)
!1679 = !DILocation(line: 690, column: 16, scope: !1675, atomGroup: 11, atomRank: 1)
!1680 = !DILocation(line: 0, scope: !1653)
!1681 = !DILocation(line: 693, column: 12, scope: !1639)
!1682 = !DILocation(line: 693, column: 24, scope: !1639)
!1683 = !DILocation(line: 693, column: 19, scope: !1639, atomGroup: 13, atomRank: 2)
!1684 = !DILocation(line: 694, column: 14, scope: !1685, atomGroup: 14, atomRank: 2)
!1685 = distinct !DILexicalBlock(scope: !1639, file: !30, line: 694, column: 9)
!1686 = !DILocation(line: 694, column: 14, scope: !1685, atomGroup: 14, atomRank: 1)
!1687 = !DILocation(line: 695, column: 34, scope: !1688)
!1688 = distinct !DILexicalBlock(scope: !1689, file: !30, line: 695, column: 13)
!1689 = distinct !DILexicalBlock(scope: !1685, file: !30, line: 694, column: 19)
!1690 = !DILocation(line: 695, column: 13, scope: !1688)
!1691 = !DILocation(line: 695, column: 39, scope: !1688, atomGroup: 15, atomRank: 2)
!1692 = !DILocation(line: 695, column: 39, scope: !1688, atomGroup: 15, atomRank: 1)
!1693 = !DILocation(line: 699, column: 15, scope: !1639)
!1694 = !DILocation(line: 699, column: 23, scope: !1639)
!1695 = !DILocation(line: 699, column: 39, scope: !1639, atomGroup: 17, atomRank: 2)
!1696 = !DILocation(line: 700, column: 22, scope: !1639)
!1697 = !DILocation(line: 700, column: 33, scope: !1639)
!1698 = !DILocation(line: 700, column: 24, scope: !1639, atomGroup: 18, atomRank: 2)
!1699 = !DILocation(line: 700, column: 13, scope: !1639, atomGroup: 18, atomRank: 1)
!1700 = !DILocation(line: 701, column: 22, scope: !1639)
!1701 = !DILocation(line: 701, column: 31, scope: !1639)
!1702 = !DILocation(line: 701, column: 33, scope: !1639)
!1703 = !DILocation(line: 701, column: 24, scope: !1639, atomGroup: 19, atomRank: 2)
!1704 = !DILocation(line: 701, column: 11, scope: !1639)
!1705 = !DILocation(line: 701, column: 13, scope: !1639, atomGroup: 19, atomRank: 1)
!1706 = !DILocation(line: 702, column: 22, scope: !1639)
!1707 = !DILocation(line: 702, column: 31, scope: !1639)
!1708 = !DILocation(line: 702, column: 33, scope: !1639)
!1709 = !DILocation(line: 702, column: 24, scope: !1639, atomGroup: 20, atomRank: 2)
!1710 = !DILocation(line: 702, column: 11, scope: !1639)
!1711 = !DILocation(line: 702, column: 13, scope: !1639, atomGroup: 20, atomRank: 1)
!1712 = !DILocation(line: 703, column: 22, scope: !1639)
!1713 = !DILocation(line: 703, column: 31, scope: !1639)
!1714 = !DILocation(line: 703, column: 33, scope: !1639)
!1715 = !DILocation(line: 703, column: 24, scope: !1639, atomGroup: 21, atomRank: 2)
!1716 = !DILocation(line: 703, column: 13, scope: !1639, atomGroup: 21, atomRank: 1)
!1717 = !DILocation(line: 704, column: 22, scope: !1639)
!1718 = !DILocation(line: 704, column: 31, scope: !1639)
!1719 = !DILocation(line: 704, column: 33, scope: !1639)
!1720 = !DILocation(line: 704, column: 24, scope: !1639, atomGroup: 22, atomRank: 2)
!1721 = !DILocation(line: 704, column: 11, scope: !1639)
!1722 = !DILocation(line: 704, column: 13, scope: !1639, atomGroup: 22, atomRank: 1)
!1723 = !DILocation(line: 705, column: 22, scope: !1639)
!1724 = !DILocation(line: 705, column: 31, scope: !1639)
!1725 = !DILocation(line: 705, column: 33, scope: !1639)
!1726 = !DILocation(line: 705, column: 24, scope: !1639, atomGroup: 23, atomRank: 2)
!1727 = !DILocation(line: 705, column: 11, scope: !1639)
!1728 = !DILocation(line: 705, column: 13, scope: !1639, atomGroup: 23, atomRank: 1)
!1729 = !DILocation(line: 706, column: 5, scope: !1639, atomGroup: 24, atomRank: 1)
!1730 = !DILocation(line: 707, column: 1, scope: !1639, atomGroup: 25, atomRank: 1)
!1731 = distinct !DISubprogram(name: "ColTri_DistSqPoint", scope: !30, file: !30, line: 711, type: !1732, scopeLine: 711, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1734, keyInstructions: true)
!1732 = !DISubroutineType(types: !1733)
!1733 = !{!9, !116, !109, !35, !35}
!1734 = !{!1735, !1736, !1737, !1738, !1739, !1740, !1741, !1742, !1743, !1744, !1745, !1746, !1747, !1748, !1749, !1750, !1751, !1752, !1758, !1760, !1761, !1762}
!1735 = !DILocalVariable(name: "pt", arg: 1, scope: !1731, file: !30, line: 711, type: !116)
!1736 = !DILocalVariable(name: "tri", arg: 2, scope: !1731, file: !30, line: 711, type: !109)
!1737 = !DILocalVariable(name: "s", arg: 3, scope: !1731, file: !30, line: 711, type: !35)
!1738 = !DILocalVariable(name: "t", arg: 4, scope: !1731, file: !30, line: 711, type: !35)
!1739 = !DILocalVariable(name: "e0", scope: !1731, file: !30, line: 712, type: !4)
!1740 = !DILocalVariable(name: "e1", scope: !1731, file: !30, line: 713, type: !4)
!1741 = !DILocalVariable(name: "diff", scope: !1731, file: !30, line: 714, type: !4)
!1742 = !DILocalVariable(name: "fA00", scope: !1731, file: !30, line: 715, type: !9)
!1743 = !DILocalVariable(name: "fA01", scope: !1731, file: !30, line: 716, type: !9)
!1744 = !DILocalVariable(name: "fA11", scope: !1731, file: !30, line: 717, type: !9)
!1745 = !DILocalVariable(name: "fB0", scope: !1731, file: !30, line: 718, type: !9)
!1746 = !DILocalVariable(name: "fB1", scope: !1731, file: !30, line: 719, type: !9)
!1747 = !DILocalVariable(name: "fC", scope: !1731, file: !30, line: 720, type: !9)
!1748 = !DILocalVariable(name: "fDet", scope: !1731, file: !30, line: 721, type: !9)
!1749 = !DILocalVariable(name: "fS", scope: !1731, file: !30, line: 722, type: !9)
!1750 = !DILocalVariable(name: "fT", scope: !1731, file: !30, line: 723, type: !9)
!1751 = !DILocalVariable(name: "fSqrDist", scope: !1731, file: !30, line: 724, type: !9)
!1752 = !DILocalVariable(name: "fInvDet", scope: !1753, file: !30, line: 792, type: !9)
!1753 = distinct !DILexicalBlock(scope: !1754, file: !30, line: 791, column: 16)
!1754 = distinct !DILexicalBlock(scope: !1755, file: !30, line: 779, column: 20)
!1755 = distinct !DILexicalBlock(scope: !1756, file: !30, line: 742, column: 13)
!1756 = distinct !DILexicalBlock(scope: !1757, file: !30, line: 741, column: 26)
!1757 = distinct !DILexicalBlock(scope: !1731, file: !30, line: 741, column: 9)
!1758 = !DILocalVariable(name: "fTmp0", scope: !1759, file: !30, line: 799, type: !9)
!1759 = distinct !DILexicalBlock(scope: !1757, file: !30, line: 798, column: 12)
!1760 = !DILocalVariable(name: "fTmp1", scope: !1759, file: !30, line: 800, type: !9)
!1761 = !DILocalVariable(name: "fNumer", scope: !1759, file: !30, line: 801, type: !9)
!1762 = !DILocalVariable(name: "fDenom", scope: !1759, file: !30, line: 802, type: !9)
!1763 = distinct !DIAssignID()
!1764 = !DILocation(line: 0, scope: !1731)
!1765 = distinct !DIAssignID()
!1766 = distinct !DIAssignID()
!1767 = !DILocation(line: 712, column: 5, scope: !1731)
!1768 = !DILocation(line: 713, column: 5, scope: !1731)
!1769 = !DILocation(line: 714, column: 5, scope: !1731)
!1770 = !DILocation(line: 726, column: 20, scope: !1731)
!1771 = !DILocation(line: 726, column: 5, scope: !1731)
!1772 = !DILocation(line: 727, column: 20, scope: !1731)
!1773 = !DILocation(line: 727, column: 5, scope: !1731)
!1774 = !DILocation(line: 728, column: 5, scope: !1731)
!1775 = !DILocation(line: 729, column: 12, scope: !1731, atomGroup: 1, atomRank: 2)
!1776 = !DILocation(line: 730, column: 12, scope: !1731, atomGroup: 2, atomRank: 2)
!1777 = !DILocation(line: 731, column: 12, scope: !1731, atomGroup: 3, atomRank: 2)
!1778 = !DILocation(line: 732, column: 11, scope: !1731, atomGroup: 4, atomRank: 2)
!1779 = !DILocation(line: 733, column: 11, scope: !1731, atomGroup: 5, atomRank: 2)
!1780 = !DILocation(line: 734, column: 10, scope: !1731, atomGroup: 6, atomRank: 2)
!1781 = !DILocation(line: 735, column: 33, scope: !1731)
!1782 = !DILocation(line: 735, column: 47, scope: !1731)
!1783 = !DILocation(line: 735, column: 40, scope: !1731)
!1784 = !DILocation(line: 735, column: 12, scope: !1731, atomGroup: 7, atomRank: 2)
!1785 = !DILocation(line: 736, column: 15, scope: !1731)
!1786 = !DILocation(line: 736, column: 28, scope: !1731)
!1787 = !DILocation(line: 736, column: 21, scope: !1731, atomGroup: 8, atomRank: 2)
!1788 = !DILocation(line: 737, column: 15, scope: !1731)
!1789 = !DILocation(line: 737, column: 28, scope: !1731)
!1790 = !DILocation(line: 737, column: 21, scope: !1731, atomGroup: 9, atomRank: 2)
!1791 = !DILocation(line: 738, column: 31, scope: !1792, atomGroup: 10, atomRank: 2)
!1792 = distinct !DILexicalBlock(scope: !1731, file: !30, line: 738, column: 9)
!1793 = !DILocation(line: 738, column: 31, scope: !1792, atomGroup: 10, atomRank: 1)
!1794 = !DILocation(line: 741, column: 12, scope: !1757)
!1795 = !DILocation(line: 741, column: 17, scope: !1757, atomGroup: 12, atomRank: 2)
!1796 = !DILocation(line: 0, scope: !1757)
!1797 = !DILocation(line: 741, column: 17, scope: !1757, atomGroup: 12, atomRank: 1)
!1798 = !DILocation(line: 0, scope: !1755)
!1799 = !DILocation(line: 742, column: 16, scope: !1755, atomGroup: 13, atomRank: 1)
!1800 = !DILocation(line: 743, column: 20, scope: !1801, atomGroup: 14, atomRank: 1)
!1801 = distinct !DILexicalBlock(scope: !1802, file: !30, line: 743, column: 17)
!1802 = distinct !DILexicalBlock(scope: !1755, file: !30, line: 742, column: 26)
!1803 = !DILocation(line: 744, column: 25, scope: !1804, atomGroup: 15, atomRank: 2)
!1804 = distinct !DILexicalBlock(scope: !1805, file: !30, line: 744, column: 21)
!1805 = distinct !DILexicalBlock(scope: !1801, file: !30, line: 743, column: 30)
!1806 = !DILocation(line: 744, column: 25, scope: !1804, atomGroup: 15, atomRank: 1)
!1807 = !DILocation(line: 746, column: 25, scope: !1808)
!1808 = distinct !DILexicalBlock(scope: !1809, file: !30, line: 746, column: 25)
!1809 = distinct !DILexicalBlock(scope: !1804, file: !30, line: 744, column: 35)
!1810 = !DILocation(line: 746, column: 30, scope: !1808, atomGroup: 17, atomRank: 2)
!1811 = !DILocation(line: 746, column: 30, scope: !1808, atomGroup: 17, atomRank: 1)
!1812 = !DILocation(line: 748, column: 57, scope: !1813)
!1813 = distinct !DILexicalBlock(scope: !1808, file: !30, line: 746, column: 39)
!1814 = !DILocation(line: 748, column: 41, scope: !1813)
!1815 = !DILocation(line: 748, column: 63, scope: !1813, atomGroup: 19, atomRank: 2)
!1816 = !DILocation(line: 749, column: 21, scope: !1813)
!1817 = !DILocation(line: 750, column: 35, scope: !1818, atomGroup: 20, atomRank: 2)
!1818 = distinct !DILexicalBlock(scope: !1808, file: !30, line: 749, column: 28)
!1819 = !DILocation(line: 751, column: 40, scope: !1818)
!1820 = !DILocation(line: 751, column: 45, scope: !1818, atomGroup: 21, atomRank: 2)
!1821 = !DILocation(line: 755, column: 29, scope: !1822, atomGroup: 23, atomRank: 2)
!1822 = distinct !DILexicalBlock(scope: !1823, file: !30, line: 755, column: 25)
!1823 = distinct !DILexicalBlock(scope: !1804, file: !30, line: 753, column: 24)
!1824 = !DILocation(line: 755, column: 29, scope: !1822, atomGroup: 23, atomRank: 1)
!1825 = !DILocation(line: 758, column: 32, scope: !1826)
!1826 = distinct !DILexicalBlock(scope: !1822, file: !30, line: 758, column: 32)
!1827 = !DILocation(line: 758, column: 37, scope: !1826, atomGroup: 26, atomRank: 2)
!1828 = !DILocation(line: 758, column: 37, scope: !1826, atomGroup: 26, atomRank: 1)
!1829 = !DILocation(line: 760, column: 57, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1826, file: !30, line: 758, column: 46)
!1831 = !DILocation(line: 760, column: 41, scope: !1830)
!1832 = !DILocation(line: 760, column: 63, scope: !1830, atomGroup: 28, atomRank: 2)
!1833 = !DILocation(line: 761, column: 21, scope: !1830)
!1834 = !DILocation(line: 762, column: 35, scope: !1835, atomGroup: 29, atomRank: 2)
!1835 = distinct !DILexicalBlock(scope: !1826, file: !30, line: 761, column: 28)
!1836 = !DILocation(line: 763, column: 40, scope: !1835)
!1837 = !DILocation(line: 763, column: 45, scope: !1835, atomGroup: 30, atomRank: 2)
!1838 = !DILocation(line: 768, column: 25, scope: !1839, atomGroup: 32, atomRank: 2)
!1839 = distinct !DILexicalBlock(scope: !1840, file: !30, line: 768, column: 21)
!1840 = distinct !DILexicalBlock(scope: !1801, file: !30, line: 766, column: 20)
!1841 = !DILocation(line: 768, column: 25, scope: !1839, atomGroup: 32, atomRank: 1)
!1842 = !DILocation(line: 771, column: 28, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1839, file: !30, line: 771, column: 28)
!1844 = !DILocation(line: 771, column: 33, scope: !1843, atomGroup: 35, atomRank: 2)
!1845 = !DILocation(line: 771, column: 33, scope: !1843, atomGroup: 35, atomRank: 1)
!1846 = !DILocation(line: 773, column: 53, scope: !1847)
!1847 = distinct !DILexicalBlock(scope: !1843, file: !30, line: 771, column: 42)
!1848 = !DILocation(line: 773, column: 37, scope: !1847)
!1849 = !DILocation(line: 773, column: 59, scope: !1847, atomGroup: 37, atomRank: 2)
!1850 = !DILocation(line: 774, column: 17, scope: !1847)
!1851 = !DILocation(line: 775, column: 31, scope: !1852, atomGroup: 38, atomRank: 2)
!1852 = distinct !DILexicalBlock(scope: !1843, file: !30, line: 774, column: 24)
!1853 = !DILocation(line: 776, column: 36, scope: !1852)
!1854 = !DILocation(line: 776, column: 41, scope: !1852, atomGroup: 39, atomRank: 2)
!1855 = !DILocation(line: 779, column: 23, scope: !1754, atomGroup: 40, atomRank: 1)
!1856 = !DILocation(line: 781, column: 21, scope: !1857, atomGroup: 42, atomRank: 2)
!1857 = distinct !DILexicalBlock(scope: !1858, file: !30, line: 781, column: 17)
!1858 = distinct !DILexicalBlock(scope: !1754, file: !30, line: 779, column: 33)
!1859 = !DILocation(line: 781, column: 21, scope: !1857, atomGroup: 42, atomRank: 1)
!1860 = !DILocation(line: 784, column: 24, scope: !1861)
!1861 = distinct !DILexicalBlock(scope: !1857, file: !30, line: 784, column: 24)
!1862 = !DILocation(line: 784, column: 29, scope: !1861, atomGroup: 45, atomRank: 2)
!1863 = !DILocation(line: 784, column: 29, scope: !1861, atomGroup: 45, atomRank: 1)
!1864 = !DILocation(line: 786, column: 49, scope: !1865)
!1865 = distinct !DILexicalBlock(scope: !1861, file: !30, line: 784, column: 38)
!1866 = !DILocation(line: 786, column: 33, scope: !1865)
!1867 = !DILocation(line: 786, column: 55, scope: !1865, atomGroup: 47, atomRank: 2)
!1868 = !DILocation(line: 787, column: 13, scope: !1865)
!1869 = !DILocation(line: 788, column: 27, scope: !1870, atomGroup: 48, atomRank: 2)
!1870 = distinct !DILexicalBlock(scope: !1861, file: !30, line: 787, column: 20)
!1871 = !DILocation(line: 789, column: 32, scope: !1870)
!1872 = !DILocation(line: 789, column: 37, scope: !1870, atomGroup: 49, atomRank: 2)
!1873 = !DILocation(line: 792, column: 41, scope: !1753, atomGroup: 50, atomRank: 2)
!1874 = !DILocation(line: 0, scope: !1753)
!1875 = !DILocation(line: 794, column: 16, scope: !1753, atomGroup: 51, atomRank: 2)
!1876 = !DILocation(line: 795, column: 16, scope: !1753, atomGroup: 52, atomRank: 2)
!1877 = !DILocation(line: 796, column: 35, scope: !1753)
!1878 = !DILocation(line: 796, column: 47, scope: !1753)
!1879 = !DILocation(line: 796, column: 40, scope: !1753)
!1880 = !DILocation(line: 796, column: 68, scope: !1753)
!1881 = !DILocation(line: 796, column: 52, scope: !1753)
!1882 = !DILocation(line: 796, column: 27, scope: !1753)
!1883 = !DILocation(line: 796, column: 88, scope: !1753)
!1884 = !DILocation(line: 796, column: 100, scope: !1753)
!1885 = !DILocation(line: 796, column: 93, scope: !1753)
!1886 = !DILocation(line: 796, column: 121, scope: !1753)
!1887 = !DILocation(line: 796, column: 105, scope: !1753)
!1888 = !DILocation(line: 796, column: 80, scope: !1753)
!1889 = !DILocation(line: 796, column: 75, scope: !1753)
!1890 = !DILocation(line: 796, column: 128, scope: !1753, atomGroup: 53, atomRank: 2)
!1891 = !DILocation(line: 804, column: 16, scope: !1892, atomGroup: 54, atomRank: 1)
!1892 = distinct !DILexicalBlock(scope: !1759, file: !30, line: 804, column: 13)
!1893 = !DILocation(line: 805, column: 26, scope: !1894, atomGroup: 55, atomRank: 2)
!1894 = distinct !DILexicalBlock(scope: !1892, file: !30, line: 804, column: 26)
!1895 = !DILocation(line: 0, scope: !1759)
!1896 = !DILocation(line: 806, column: 26, scope: !1894, atomGroup: 56, atomRank: 2)
!1897 = !DILocation(line: 807, column: 23, scope: !1898, atomGroup: 57, atomRank: 2)
!1898 = distinct !DILexicalBlock(scope: !1894, file: !30, line: 807, column: 17)
!1899 = !DILocation(line: 807, column: 23, scope: !1898, atomGroup: 57, atomRank: 1)
!1900 = !DILocation(line: 808, column: 32, scope: !1901, atomGroup: 58, atomRank: 2)
!1901 = distinct !DILexicalBlock(scope: !1898, file: !30, line: 807, column: 32)
!1902 = !DILocation(line: 809, column: 47, scope: !1901)
!1903 = !DILocation(line: 809, column: 31, scope: !1901)
!1904 = !DILocation(line: 809, column: 54, scope: !1901, atomGroup: 59, atomRank: 2)
!1905 = !DILocation(line: 810, column: 28, scope: !1906, atomGroup: 60, atomRank: 2)
!1906 = distinct !DILexicalBlock(scope: !1901, file: !30, line: 810, column: 21)
!1907 = !DILocation(line: 810, column: 28, scope: !1906, atomGroup: 60, atomRank: 1)
!1908 = !DILocation(line: 813, column: 53, scope: !1909)
!1909 = distinct !DILexicalBlock(scope: !1906, file: !30, line: 810, column: 39)
!1910 = !DILocation(line: 813, column: 37, scope: !1909)
!1911 = !DILocation(line: 813, column: 59, scope: !1909, atomGroup: 63, atomRank: 2)
!1912 = !DILocation(line: 814, column: 17, scope: !1909)
!1913 = !DILocation(line: 815, column: 33, scope: !1914, atomGroup: 64, atomRank: 2)
!1914 = distinct !DILexicalBlock(scope: !1906, file: !30, line: 814, column: 24)
!1915 = !DILocation(line: 816, column: 40, scope: !1914, atomGroup: 65, atomRank: 2)
!1916 = !DILocation(line: 818, column: 36, scope: !1914)
!1917 = !DILocation(line: 818, column: 48, scope: !1914)
!1918 = !DILocation(line: 818, column: 41, scope: !1914)
!1919 = !DILocation(line: 818, column: 69, scope: !1914)
!1920 = !DILocation(line: 818, column: 53, scope: !1914)
!1921 = !DILocation(line: 818, column: 28, scope: !1914)
!1922 = !DILocation(line: 818, column: 89, scope: !1914)
!1923 = !DILocation(line: 818, column: 101, scope: !1914)
!1924 = !DILocation(line: 818, column: 94, scope: !1914)
!1925 = !DILocation(line: 818, column: 122, scope: !1914)
!1926 = !DILocation(line: 818, column: 106, scope: !1914)
!1927 = !DILocation(line: 818, column: 81, scope: !1914)
!1928 = !DILocation(line: 818, column: 76, scope: !1914)
!1929 = !DILocation(line: 818, column: 129, scope: !1914, atomGroup: 66, atomRank: 2)
!1930 = !DILocation(line: 822, column: 27, scope: !1931, atomGroup: 68, atomRank: 2)
!1931 = distinct !DILexicalBlock(scope: !1932, file: !30, line: 822, column: 21)
!1932 = distinct !DILexicalBlock(scope: !1898, file: !30, line: 820, column: 20)
!1933 = !DILocation(line: 822, column: 27, scope: !1931, atomGroup: 68, atomRank: 1)
!1934 = !DILocation(line: 824, column: 53, scope: !1935)
!1935 = distinct !DILexicalBlock(scope: !1931, file: !30, line: 822, column: 38)
!1936 = !DILocation(line: 824, column: 37, scope: !1935)
!1937 = !DILocation(line: 824, column: 59, scope: !1935, atomGroup: 70, atomRank: 2)
!1938 = !DILocation(line: 825, column: 17, scope: !1935)
!1939 = !DILocation(line: 825, column: 32, scope: !1940, atomGroup: 71, atomRank: 2)
!1940 = distinct !DILexicalBlock(scope: !1931, file: !30, line: 825, column: 28)
!1941 = !DILocation(line: 825, column: 32, scope: !1940, atomGroup: 71, atomRank: 1)
!1942 = !DILocation(line: 829, column: 26, scope: !1943)
!1943 = distinct !DILexicalBlock(scope: !1940, file: !30, line: 828, column: 24)
!1944 = !DILocation(line: 829, column: 31, scope: !1943, atomGroup: 74, atomRank: 2)
!1945 = !DILocation(line: 830, column: 36, scope: !1943)
!1946 = !DILocation(line: 830, column: 41, scope: !1943, atomGroup: 75, atomRank: 2)
!1947 = !DILocation(line: 833, column: 23, scope: !1948, atomGroup: 76, atomRank: 2)
!1948 = distinct !DILexicalBlock(scope: !1892, file: !30, line: 833, column: 20)
!1949 = !DILocation(line: 833, column: 23, scope: !1948, atomGroup: 76, atomRank: 1)
!1950 = !DILocation(line: 834, column: 26, scope: !1951, atomGroup: 77, atomRank: 2)
!1951 = distinct !DILexicalBlock(scope: !1948, file: !30, line: 833, column: 33)
!1952 = !DILocation(line: 835, column: 26, scope: !1951, atomGroup: 78, atomRank: 2)
!1953 = !DILocation(line: 836, column: 23, scope: !1954, atomGroup: 79, atomRank: 2)
!1954 = distinct !DILexicalBlock(scope: !1951, file: !30, line: 836, column: 17)
!1955 = !DILocation(line: 836, column: 23, scope: !1954, atomGroup: 79, atomRank: 1)
!1956 = !DILocation(line: 837, column: 32, scope: !1957, atomGroup: 80, atomRank: 2)
!1957 = distinct !DILexicalBlock(scope: !1954, file: !30, line: 836, column: 32)
!1958 = !DILocation(line: 838, column: 47, scope: !1957)
!1959 = !DILocation(line: 838, column: 31, scope: !1957)
!1960 = !DILocation(line: 838, column: 54, scope: !1957, atomGroup: 81, atomRank: 2)
!1961 = !DILocation(line: 839, column: 28, scope: !1962, atomGroup: 82, atomRank: 2)
!1962 = distinct !DILexicalBlock(scope: !1957, file: !30, line: 839, column: 21)
!1963 = !DILocation(line: 839, column: 28, scope: !1962, atomGroup: 82, atomRank: 1)
!1964 = !DILocation(line: 842, column: 53, scope: !1965)
!1965 = distinct !DILexicalBlock(scope: !1962, file: !30, line: 839, column: 39)
!1966 = !DILocation(line: 842, column: 37, scope: !1965)
!1967 = !DILocation(line: 842, column: 59, scope: !1965, atomGroup: 85, atomRank: 2)
!1968 = !DILocation(line: 843, column: 17, scope: !1965)
!1969 = !DILocation(line: 844, column: 33, scope: !1970, atomGroup: 86, atomRank: 2)
!1970 = distinct !DILexicalBlock(scope: !1962, file: !30, line: 843, column: 24)
!1971 = !DILocation(line: 845, column: 40, scope: !1970, atomGroup: 87, atomRank: 2)
!1972 = !DILocation(line: 847, column: 36, scope: !1970)
!1973 = !DILocation(line: 847, column: 48, scope: !1970)
!1974 = !DILocation(line: 847, column: 41, scope: !1970)
!1975 = !DILocation(line: 847, column: 69, scope: !1970)
!1976 = !DILocation(line: 847, column: 53, scope: !1970)
!1977 = !DILocation(line: 847, column: 28, scope: !1970)
!1978 = !DILocation(line: 847, column: 89, scope: !1970)
!1979 = !DILocation(line: 847, column: 101, scope: !1970)
!1980 = !DILocation(line: 847, column: 94, scope: !1970)
!1981 = !DILocation(line: 847, column: 122, scope: !1970)
!1982 = !DILocation(line: 847, column: 106, scope: !1970)
!1983 = !DILocation(line: 847, column: 81, scope: !1970)
!1984 = !DILocation(line: 847, column: 76, scope: !1970)
!1985 = !DILocation(line: 847, column: 129, scope: !1970, atomGroup: 88, atomRank: 2)
!1986 = !DILocation(line: 851, column: 27, scope: !1987, atomGroup: 90, atomRank: 2)
!1987 = distinct !DILexicalBlock(scope: !1988, file: !30, line: 851, column: 21)
!1988 = distinct !DILexicalBlock(scope: !1954, file: !30, line: 849, column: 20)
!1989 = !DILocation(line: 851, column: 27, scope: !1987, atomGroup: 90, atomRank: 1)
!1990 = !DILocation(line: 853, column: 53, scope: !1991)
!1991 = distinct !DILexicalBlock(scope: !1987, file: !30, line: 851, column: 38)
!1992 = !DILocation(line: 853, column: 37, scope: !1991)
!1993 = !DILocation(line: 853, column: 59, scope: !1991, atomGroup: 92, atomRank: 2)
!1994 = !DILocation(line: 854, column: 17, scope: !1991)
!1995 = !DILocation(line: 854, column: 32, scope: !1996, atomGroup: 93, atomRank: 2)
!1996 = distinct !DILexicalBlock(scope: !1987, file: !30, line: 854, column: 28)
!1997 = !DILocation(line: 854, column: 32, scope: !1996, atomGroup: 93, atomRank: 1)
!1998 = !DILocation(line: 858, column: 26, scope: !1999)
!1999 = distinct !DILexicalBlock(scope: !1996, file: !30, line: 857, column: 24)
!2000 = !DILocation(line: 858, column: 31, scope: !1999, atomGroup: 96, atomRank: 2)
!2001 = !DILocation(line: 859, column: 36, scope: !1999)
!2002 = !DILocation(line: 859, column: 41, scope: !1999, atomGroup: 97, atomRank: 2)
!2003 = !DILocation(line: 863, column: 27, scope: !2004)
!2004 = distinct !DILexicalBlock(scope: !1948, file: !30, line: 862, column: 16)
!2005 = !DILocation(line: 863, column: 33, scope: !2004)
!2006 = !DILocation(line: 863, column: 40, scope: !2004, atomGroup: 98, atomRank: 2)
!2007 = !DILocation(line: 864, column: 24, scope: !2008, atomGroup: 99, atomRank: 2)
!2008 = distinct !DILexicalBlock(scope: !2004, file: !30, line: 864, column: 17)
!2009 = !DILocation(line: 864, column: 24, scope: !2008, atomGroup: 99, atomRank: 1)
!2010 = !DILocation(line: 867, column: 49, scope: !2011)
!2011 = distinct !DILexicalBlock(scope: !2008, file: !30, line: 864, column: 35)
!2012 = !DILocation(line: 867, column: 33, scope: !2011)
!2013 = !DILocation(line: 867, column: 55, scope: !2011, atomGroup: 102, atomRank: 2)
!2014 = !DILocation(line: 868, column: 13, scope: !2011)
!2015 = !DILocation(line: 869, column: 47, scope: !2016)
!2016 = distinct !DILexicalBlock(scope: !2008, file: !30, line: 868, column: 20)
!2017 = !DILocation(line: 869, column: 31, scope: !2016)
!2018 = !DILocation(line: 869, column: 54, scope: !2016, atomGroup: 103, atomRank: 2)
!2019 = !DILocation(line: 870, column: 28, scope: !2020, atomGroup: 104, atomRank: 2)
!2020 = distinct !DILexicalBlock(scope: !2016, file: !30, line: 870, column: 21)
!2021 = !DILocation(line: 870, column: 28, scope: !2020, atomGroup: 104, atomRank: 1)
!2022 = !DILocation(line: 873, column: 53, scope: !2023)
!2023 = distinct !DILexicalBlock(scope: !2020, file: !30, line: 870, column: 39)
!2024 = !DILocation(line: 873, column: 37, scope: !2023)
!2025 = !DILocation(line: 873, column: 59, scope: !2023, atomGroup: 107, atomRank: 2)
!2026 = !DILocation(line: 874, column: 17, scope: !2023)
!2027 = !DILocation(line: 875, column: 33, scope: !2028, atomGroup: 108, atomRank: 2)
!2028 = distinct !DILexicalBlock(scope: !2020, file: !30, line: 874, column: 24)
!2029 = !DILocation(line: 876, column: 40, scope: !2028, atomGroup: 109, atomRank: 2)
!2030 = !DILocation(line: 878, column: 36, scope: !2028)
!2031 = !DILocation(line: 878, column: 48, scope: !2028)
!2032 = !DILocation(line: 878, column: 41, scope: !2028)
!2033 = !DILocation(line: 878, column: 69, scope: !2028)
!2034 = !DILocation(line: 878, column: 53, scope: !2028)
!2035 = !DILocation(line: 878, column: 28, scope: !2028)
!2036 = !DILocation(line: 878, column: 89, scope: !2028)
!2037 = !DILocation(line: 878, column: 101, scope: !2028)
!2038 = !DILocation(line: 878, column: 94, scope: !2028)
!2039 = !DILocation(line: 878, column: 122, scope: !2028)
!2040 = !DILocation(line: 878, column: 106, scope: !2028)
!2041 = !DILocation(line: 878, column: 81, scope: !2028)
!2042 = !DILocation(line: 878, column: 76, scope: !2028)
!2043 = !DILocation(line: 878, column: 129, scope: !2028, atomGroup: 110, atomRank: 2)
!2044 = !DILocation(line: 883, column: 11, scope: !2045, atomGroup: 111, atomRank: 2)
!2045 = distinct !DILexicalBlock(scope: !1731, file: !30, line: 883, column: 9)
!2046 = !DILocation(line: 883, column: 11, scope: !2045, atomGroup: 111, atomRank: 1)
!2047 = !DILocation(line: 884, column: 12, scope: !2048, atomGroup: 112, atomRank: 1)
!2048 = distinct !DILexicalBlock(scope: !2045, file: !30, line: 883, column: 17)
!2049 = !DILocation(line: 885, column: 5, scope: !2048)
!2050 = !DILocation(line: 886, column: 11, scope: !2051, atomGroup: 113, atomRank: 2)
!2051 = distinct !DILexicalBlock(scope: !1731, file: !30, line: 886, column: 9)
!2052 = !DILocation(line: 886, column: 11, scope: !2051, atomGroup: 113, atomRank: 1)
!2053 = !DILocation(line: 887, column: 12, scope: !2054, atomGroup: 114, atomRank: 1)
!2054 = distinct !DILexicalBlock(scope: !2051, file: !30, line: 886, column: 17)
!2055 = !DILocation(line: 888, column: 5, scope: !2054)
!2056 = !DILocation(line: 889, column: 12, scope: !1731, atomGroup: 115, atomRank: 2)
!2057 = !DILocation(line: 889, column: 5, scope: !1731, atomGroup: 115, atomRank: 1)
!2058 = !DILocation(line: 890, column: 1, scope: !1731)
!2059 = !DILocation(line: 890, column: 1, scope: !1731, atomGroup: 116, atomRank: 1)
!2060 = distinct !DISubprogram(name: "ColTri_GetPoint", scope: !30, file: !30, line: 893, type: !2061, scopeLine: 893, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2063, keyInstructions: true)
!2061 = !DISubroutineType(types: !2062)
!2062 = !{null, !116, !109, !9, !9}
!2063 = !{!2064, !2065, !2066, !2067, !2068, !2069}
!2064 = !DILocalVariable(name: "out", arg: 1, scope: !2060, file: !30, line: 893, type: !116)
!2065 = !DILocalVariable(name: "tri", arg: 2, scope: !2060, file: !30, line: 893, type: !109)
!2066 = !DILocalVariable(name: "s", arg: 3, scope: !2060, file: !30, line: 893, type: !9)
!2067 = !DILocalVariable(name: "t", arg: 4, scope: !2060, file: !30, line: 893, type: !9)
!2068 = !DILocalVariable(name: "e0", scope: !2060, file: !30, line: 894, type: !4)
!2069 = !DILocalVariable(name: "e1", scope: !2060, file: !30, line: 895, type: !4)
!2070 = distinct !DIAssignID()
!2071 = !DILocation(line: 0, scope: !2060)
!2072 = distinct !DIAssignID()
!2073 = !DILocation(line: 894, column: 5, scope: !2060)
!2074 = !DILocation(line: 895, column: 5, scope: !2060)
!2075 = !DILocation(line: 897, column: 20, scope: !2060)
!2076 = !DILocation(line: 897, column: 5, scope: !2060)
!2077 = !DILocation(line: 898, column: 5, scope: !2060)
!2078 = !DILocation(line: 899, column: 5, scope: !2060)
!2079 = !DILocation(line: 900, column: 20, scope: !2060)
!2080 = !DILocation(line: 900, column: 5, scope: !2060)
!2081 = !DILocation(line: 901, column: 5, scope: !2060)
!2082 = !DILocation(line: 902, column: 5, scope: !2060)
!2083 = !DILocation(line: 903, column: 1, scope: !2060)
!2084 = !DILocation(line: 903, column: 1, scope: !2060, atomGroup: 1, atomRank: 1)
!2085 = !DISubprogram(name: "Vec4_Scale", scope: !30, file: !30, line: 52, type: !2086, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2086 = !DISubroutineType(types: !2087)
!2087 = !{null, !116, !116, !9}
!2088 = distinct !DISubprogram(name: "ColSphere_TestTri", scope: !30, file: !30, line: 907, type: !2089, scopeLine: 907, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2091, keyInstructions: true)
!2089 = !DISubroutineType(types: !2090)
!2090 = !{!33, !116, !638, !109}
!2091 = !{!2092, !2093, !2094, !2095}
!2092 = !DILocalVariable(name: "pos", arg: 1, scope: !2088, file: !30, line: 907, type: !116)
!2093 = !DILocalVariable(name: "sph", arg: 2, scope: !2088, file: !30, line: 907, type: !638)
!2094 = !DILocalVariable(name: "tri", arg: 3, scope: !2088, file: !30, line: 907, type: !109)
!2095 = !DILocalVariable(name: "st", scope: !2088, file: !30, line: 908, type: !103)
!2096 = distinct !DIAssignID()
!2097 = !DILocation(line: 0, scope: !2060, inlinedAt: !2098)
!2098 = distinct !DILocation(line: 913, column: 5, scope: !2088)
!2099 = distinct !DIAssignID()
!2100 = distinct !DIAssignID()
!2101 = !DILocation(line: 0, scope: !2088)
!2102 = !DILocation(line: 908, column: 5, scope: !2088)
!2103 = !DILocation(line: 910, column: 53, scope: !2104)
!2104 = distinct !DILexicalBlock(scope: !2088, file: !30, line: 910, column: 9)
!2105 = !DILocation(line: 910, column: 9, scope: !2104)
!2106 = !DILocation(line: 910, column: 67, scope: !2104)
!2107 = !DILocation(line: 910, column: 60, scope: !2104, atomGroup: 1, atomRank: 2)
!2108 = !DILocation(line: 910, column: 60, scope: !2104, atomGroup: 1, atomRank: 1)
!2109 = !DILocation(line: 913, column: 31, scope: !2088)
!2110 = !DILocation(line: 913, column: 38, scope: !2088)
!2111 = !DILocation(line: 894, column: 5, scope: !2060, inlinedAt: !2098)
!2112 = !DILocation(line: 895, column: 5, scope: !2060, inlinedAt: !2098)
!2113 = !DILocation(line: 897, column: 20, scope: !2060, inlinedAt: !2098)
!2114 = !DILocation(line: 897, column: 5, scope: !2060, inlinedAt: !2098)
!2115 = !DILocation(line: 898, column: 5, scope: !2060, inlinedAt: !2098)
!2116 = !DILocation(line: 899, column: 5, scope: !2060, inlinedAt: !2098)
!2117 = !DILocation(line: 900, column: 20, scope: !2060, inlinedAt: !2098)
!2118 = !DILocation(line: 900, column: 5, scope: !2060, inlinedAt: !2098)
!2119 = !DILocation(line: 901, column: 5, scope: !2060, inlinedAt: !2098)
!2120 = !DILocation(line: 902, column: 5, scope: !2060, inlinedAt: !2098)
!2121 = !DILocation(line: 903, column: 1, scope: !2060, inlinedAt: !2098)
!2122 = !DILocation(line: 914, column: 5, scope: !2088, atomGroup: 3, atomRank: 1)
!2123 = !DILocation(line: 915, column: 1, scope: !2088)
!2124 = !DILocation(line: 915, column: 1, scope: !2088, atomGroup: 4, atomRank: 1)
!2125 = distinct !DISubprogram(name: "ColBounds_OfCapsule", scope: !30, file: !30, line: 918, type: !2126, scopeLine: 918, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2135, keyInstructions: true)
!2126 = !DISubroutineType(types: !2127)
!2127 = !{null, !2128, !2134}
!2128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2129, size: 64)
!2129 = !DIDerivedType(tag: DW_TAG_typedef, name: "CpBox", file: !5, line: 45, baseType: !2130)
!2130 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CpBox", file: !5, line: 42, size: 192, elements: !2131)
!2131 = !{!2132, !2133}
!2132 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !2130, file: !5, line: 43, baseType: !92, size: 96)
!2133 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !2130, file: !5, line: 44, baseType: !92, size: 96, offset: 96)
!2134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!2135 = !{!2136, !2137, !2138, !2139}
!2136 = !DILocalVariable(name: "box", arg: 1, scope: !2125, file: !30, line: 918, type: !2128)
!2137 = !DILocalVariable(name: "cap", arg: 2, scope: !2125, file: !30, line: 918, type: !2134)
!2138 = !DILocalVariable(name: "p", scope: !2125, file: !30, line: 919, type: !129)
!2139 = !DILocalVariable(name: "i", scope: !2125, file: !30, line: 920, type: !33)
!2140 = distinct !DIAssignID()
!2141 = !DILocation(line: 0, scope: !2125)
!2142 = !DILocation(line: 919, column: 5, scope: !2125)
!2143 = !DILocation(line: 922, column: 5, scope: !2125)
!2144 = !DILocation(line: 924, column: 9, scope: !2145)
!2145 = distinct !DILexicalBlock(scope: !2146, file: !30, line: 923, column: 29)
!2146 = distinct !DILexicalBlock(scope: !2125, file: !30, line: 923, column: 5)
!2147 = !DILocation(line: 925, column: 24, scope: !2145)
!2148 = !DILocation(line: 925, column: 16, scope: !2145)
!2149 = !DILocation(line: 925, column: 16, scope: !2145, atomGroup: 4, atomRank: 2)
!2150 = !DILocation(line: 925, column: 16, scope: !2145, atomGroup: 4, atomRank: 1)
!2151 = !DILocation(line: 926, column: 9, scope: !2145)
!2152 = !DILocation(line: 927, column: 9, scope: !2145)
!2153 = !DILocation(line: 928, column: 24, scope: !2145)
!2154 = !DILocation(line: 928, column: 16, scope: !2145)
!2155 = !DILocation(line: 928, column: 16, scope: !2145, atomGroup: 5, atomRank: 2)
!2156 = !DILocation(line: 928, column: 16, scope: !2145, atomGroup: 5, atomRank: 1)
!2157 = !DILocation(line: 929, column: 9, scope: !2145)
!2158 = !DILocation(line: 930, column: 9, scope: !2145)
!2159 = !DILocation(line: 931, column: 24, scope: !2145)
!2160 = !DILocation(line: 931, column: 16, scope: !2145)
!2161 = !DILocation(line: 931, column: 16, scope: !2145, atomGroup: 6, atomRank: 2)
!2162 = !DILocation(line: 931, column: 16, scope: !2145, atomGroup: 6, atomRank: 1)
!2163 = !DILocation(line: 932, column: 9, scope: !2145)
!2164 = !DILocation(line: 933, column: 9, scope: !2145)
!2165 = !DILocation(line: 934, column: 24, scope: !2145)
!2166 = !DILocation(line: 934, column: 16, scope: !2145)
!2167 = !DILocation(line: 934, column: 16, scope: !2145, atomGroup: 7, atomRank: 2)
!2168 = !DILocation(line: 934, column: 16, scope: !2145, atomGroup: 7, atomRank: 1)
!2169 = !DILocation(line: 935, column: 9, scope: !2145)
!2170 = !DILocation(line: 925, column: 9, scope: !2145)
!2171 = !DILocation(line: 925, column: 16, scope: !2145, atomGroup: 126, atomRank: 2)
!2172 = !DILocation(line: 925, column: 16, scope: !2145, atomGroup: 126, atomRank: 1)
!2173 = !DILocation(line: 928, column: 16, scope: !2145, atomGroup: 127, atomRank: 2)
!2174 = !DILocation(line: 928, column: 16, scope: !2145, atomGroup: 127, atomRank: 1)
!2175 = !DILocation(line: 931, column: 16, scope: !2145, atomGroup: 128, atomRank: 2)
!2176 = !DILocation(line: 931, column: 16, scope: !2145, atomGroup: 128, atomRank: 1)
!2177 = !DILocation(line: 934, column: 16, scope: !2145, atomGroup: 129, atomRank: 2)
!2178 = !DILocation(line: 934, column: 16, scope: !2145, atomGroup: 129, atomRank: 1)
!2179 = !DILocation(line: 925, column: 16, scope: !2145, atomGroup: 133, atomRank: 2)
!2180 = !DILocation(line: 925, column: 16, scope: !2145, atomGroup: 133, atomRank: 1)
!2181 = !DILocation(line: 928, column: 16, scope: !2145, atomGroup: 134, atomRank: 2)
!2182 = !DILocation(line: 928, column: 16, scope: !2145, atomGroup: 134, atomRank: 1)
!2183 = !DILocation(line: 931, column: 16, scope: !2145, atomGroup: 135, atomRank: 2)
!2184 = !DILocation(line: 931, column: 16, scope: !2145, atomGroup: 135, atomRank: 1)
!2185 = !DILocation(line: 934, column: 16, scope: !2145, atomGroup: 136, atomRank: 2)
!2186 = !DILocation(line: 934, column: 16, scope: !2145, atomGroup: 136, atomRank: 1)
!2187 = !DILocation(line: 937, column: 1, scope: !2125)
!2188 = !DILocation(line: 937, column: 1, scope: !2125, atomGroup: 10, atomRank: 1)
!2189 = !DISubprogram(name: "StgAabb_SetEmpty", scope: !30, file: !30, line: 61, type: !2190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2190 = !DISubroutineType(types: !2191)
!2191 = !{null, !2128}
!2192 = !DISubprogram(name: "ColBox_AddPoint", scope: !30, file: !30, line: 62, type: !2193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2193 = !DISubroutineType(types: !2194)
!2194 = !{null, !2128, !116}
!2195 = distinct !DISubprogram(name: "ColBounds_OfSphere", scope: !30, file: !30, line: 940, type: !2196, scopeLine: 940, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2198, keyInstructions: true)
!2196 = !DISubroutineType(types: !2197)
!2197 = !{null, !2128, !638}
!2198 = !{!2199, !2200, !2201}
!2199 = !DILocalVariable(name: "box", arg: 1, scope: !2195, file: !30, line: 940, type: !2128)
!2200 = !DILocalVariable(name: "sph", arg: 2, scope: !2195, file: !30, line: 940, type: !638)
!2201 = !DILocalVariable(name: "p", scope: !2195, file: !30, line: 941, type: !4)
!2202 = distinct !DIAssignID()
!2203 = !DILocation(line: 0, scope: !2195)
!2204 = !DILocation(line: 941, column: 5, scope: !2195)
!2205 = !DILocation(line: 943, column: 5, scope: !2195)
!2206 = !DILocation(line: 944, column: 5, scope: !2195)
!2207 = !DILocation(line: 945, column: 17, scope: !2195)
!2208 = !DILocation(line: 945, column: 9, scope: !2195)
!2209 = !DILocation(line: 945, column: 9, scope: !2195, atomGroup: 1, atomRank: 2)
!2210 = !DILocation(line: 945, column: 9, scope: !2195, atomGroup: 1, atomRank: 1)
!2211 = distinct !DIAssignID()
!2212 = !DILocation(line: 946, column: 7, scope: !2195)
!2213 = !DILocation(line: 946, column: 9, scope: !2195)
!2214 = !DILocation(line: 946, column: 9, scope: !2195, atomGroup: 2, atomRank: 2)
!2215 = !DILocation(line: 946, column: 9, scope: !2195, atomGroup: 2, atomRank: 1)
!2216 = distinct !DIAssignID()
!2217 = !DILocation(line: 947, column: 7, scope: !2195)
!2218 = !DILocation(line: 947, column: 9, scope: !2195)
!2219 = !DILocation(line: 947, column: 9, scope: !2195, atomGroup: 3, atomRank: 2)
!2220 = !DILocation(line: 947, column: 9, scope: !2195, atomGroup: 3, atomRank: 1)
!2221 = distinct !DIAssignID()
!2222 = !DILocation(line: 948, column: 5, scope: !2195)
!2223 = !DILocation(line: 949, column: 5, scope: !2195)
!2224 = !DILocation(line: 950, column: 17, scope: !2195)
!2225 = !DILocation(line: 950, column: 9, scope: !2195)
!2226 = !DILocation(line: 950, column: 9, scope: !2195, atomGroup: 4, atomRank: 2)
!2227 = !DILocation(line: 950, column: 9, scope: !2195, atomGroup: 4, atomRank: 1)
!2228 = distinct !DIAssignID()
!2229 = !DILocation(line: 951, column: 9, scope: !2195)
!2230 = !DILocation(line: 951, column: 9, scope: !2195, atomGroup: 5, atomRank: 2)
!2231 = !DILocation(line: 951, column: 9, scope: !2195, atomGroup: 5, atomRank: 1)
!2232 = distinct !DIAssignID()
!2233 = !DILocation(line: 952, column: 9, scope: !2195)
!2234 = !DILocation(line: 952, column: 9, scope: !2195, atomGroup: 6, atomRank: 2)
!2235 = !DILocation(line: 952, column: 9, scope: !2195, atomGroup: 6, atomRank: 1)
!2236 = distinct !DIAssignID()
!2237 = !DILocation(line: 953, column: 5, scope: !2195)
!2238 = !DILocation(line: 954, column: 1, scope: !2195)
!2239 = !DILocation(line: 954, column: 1, scope: !2195, atomGroup: 7, atomRank: 1)
!2240 = distinct !DISubprogram(name: "ColRay_FromSeg", scope: !30, file: !30, line: 957, type: !2241, scopeLine: 957, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2243, keyInstructions: true)
!2241 = !DISubroutineType(types: !2242)
!2242 = !{null, !1431, !808}
!2243 = !{!2244, !2245}
!2244 = !DILocalVariable(name: "ray", arg: 1, scope: !2240, file: !30, line: 957, type: !1431)
!2245 = !DILocalVariable(name: "seg", arg: 2, scope: !2240, file: !30, line: 957, type: !808)
!2246 = !DILocation(line: 0, scope: !2240)
!2247 = !DILocation(line: 958, column: 5, scope: !2240)
!2248 = !DILocation(line: 959, column: 20, scope: !2240)
!2249 = !DILocation(line: 959, column: 31, scope: !2240)
!2250 = !DILocation(line: 959, column: 5, scope: !2240)
!2251 = !DILocation(line: 960, column: 5, scope: !2240)
!2252 = !DILocation(line: 961, column: 1, scope: !2240, atomGroup: 1, atomRank: 1)
!2253 = distinct !DISubprogram(name: "ColBounds_AddSphere", scope: !30, file: !30, line: 964, type: !2196, scopeLine: 964, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2254, keyInstructions: true)
!2254 = !{!2255, !2256, !2257}
!2255 = !DILocalVariable(name: "box", arg: 1, scope: !2253, file: !30, line: 964, type: !2128)
!2256 = !DILocalVariable(name: "sph", arg: 2, scope: !2253, file: !30, line: 964, type: !638)
!2257 = !DILocalVariable(name: "p", scope: !2253, file: !30, line: 965, type: !4)
!2258 = distinct !DIAssignID()
!2259 = !DILocation(line: 0, scope: !2253)
!2260 = !DILocation(line: 965, column: 5, scope: !2253)
!2261 = !DILocation(line: 967, column: 5, scope: !2253)
!2262 = !DILocation(line: 968, column: 17, scope: !2253)
!2263 = !DILocation(line: 968, column: 9, scope: !2253)
!2264 = !DILocation(line: 968, column: 9, scope: !2253, atomGroup: 1, atomRank: 2)
!2265 = !DILocation(line: 968, column: 9, scope: !2253, atomGroup: 1, atomRank: 1)
!2266 = distinct !DIAssignID()
!2267 = !DILocation(line: 969, column: 7, scope: !2253)
!2268 = !DILocation(line: 969, column: 9, scope: !2253)
!2269 = !DILocation(line: 969, column: 9, scope: !2253, atomGroup: 2, atomRank: 2)
!2270 = !DILocation(line: 969, column: 9, scope: !2253, atomGroup: 2, atomRank: 1)
!2271 = distinct !DIAssignID()
!2272 = !DILocation(line: 970, column: 7, scope: !2253)
!2273 = !DILocation(line: 970, column: 9, scope: !2253)
!2274 = !DILocation(line: 970, column: 9, scope: !2253, atomGroup: 3, atomRank: 2)
!2275 = !DILocation(line: 970, column: 9, scope: !2253, atomGroup: 3, atomRank: 1)
!2276 = distinct !DIAssignID()
!2277 = !DILocation(line: 971, column: 5, scope: !2253)
!2278 = !DILocation(line: 972, column: 5, scope: !2253)
!2279 = !DILocation(line: 973, column: 17, scope: !2253)
!2280 = !DILocation(line: 973, column: 9, scope: !2253)
!2281 = !DILocation(line: 973, column: 9, scope: !2253, atomGroup: 4, atomRank: 2)
!2282 = !DILocation(line: 973, column: 9, scope: !2253, atomGroup: 4, atomRank: 1)
!2283 = distinct !DIAssignID()
!2284 = !DILocation(line: 974, column: 9, scope: !2253)
!2285 = !DILocation(line: 974, column: 9, scope: !2253, atomGroup: 5, atomRank: 2)
!2286 = !DILocation(line: 974, column: 9, scope: !2253, atomGroup: 5, atomRank: 1)
!2287 = distinct !DIAssignID()
!2288 = !DILocation(line: 975, column: 9, scope: !2253)
!2289 = !DILocation(line: 975, column: 9, scope: !2253, atomGroup: 6, atomRank: 2)
!2290 = !DILocation(line: 975, column: 9, scope: !2253, atomGroup: 6, atomRank: 1)
!2291 = distinct !DIAssignID()
!2292 = !DILocation(line: 976, column: 5, scope: !2253)
!2293 = !DILocation(line: 977, column: 1, scope: !2253)
!2294 = !DILocation(line: 977, column: 1, scope: !2253, atomGroup: 7, atomRank: 1)
!2295 = distinct !DISubprogram(name: "ColBounds_OfObb", scope: !30, file: !30, line: 980, type: !2296, scopeLine: 980, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2298, keyInstructions: true)
!2296 = !DISubroutineType(types: !2297)
!2297 = !{null, !2128, !912}
!2298 = !{!2299, !2300, !2301}
!2299 = !DILocalVariable(name: "box", arg: 1, scope: !2295, file: !30, line: 980, type: !2128)
!2300 = !DILocalVariable(name: "obb", arg: 2, scope: !2295, file: !30, line: 980, type: !912)
!2301 = !DILocalVariable(name: "i", scope: !2295, file: !30, line: 981, type: !33)
!2302 = !DILocation(line: 0, scope: !2295)
!2303 = !DILocation(line: 983, column: 5, scope: !2295)
!2304 = !DILocation(line: 985, column: 9, scope: !2305)
!2305 = distinct !DILexicalBlock(scope: !2306, file: !30, line: 984, column: 29)
!2306 = distinct !DILexicalBlock(scope: !2295, file: !30, line: 984, column: 5)
!2307 = !DILocation(line: 985, column: 31, scope: !2305)
!2308 = !DILocation(line: 987, column: 1, scope: !2295, atomGroup: 6, atomRank: 1)
!2309 = distinct !DISubprogram(name: "ColBounds_OfSeg", scope: !30, file: !30, line: 990, type: !2310, scopeLine: 990, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2312, keyInstructions: true)
!2310 = !DISubroutineType(types: !2311)
!2311 = !{null, !2128, !808}
!2312 = !{!2313, !2314}
!2313 = !DILocalVariable(name: "box", arg: 1, scope: !2309, file: !30, line: 990, type: !2128)
!2314 = !DILocalVariable(name: "seg", arg: 2, scope: !2309, file: !30, line: 990, type: !808)
!2315 = !DILocation(line: 0, scope: !2309)
!2316 = !DILocation(line: 991, column: 5, scope: !2309)
!2317 = !DILocation(line: 992, column: 5, scope: !2309)
!2318 = !DILocation(line: 993, column: 32, scope: !2309)
!2319 = !DILocation(line: 993, column: 5, scope: !2309)
!2320 = !DILocation(line: 994, column: 1, scope: !2309, atomGroup: 1, atomRank: 1)
!2321 = distinct !DISubprogram(name: "ColCapsule_GetLongSeg", scope: !30, file: !30, line: 997, type: !2322, scopeLine: 997, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2324, keyInstructions: true)
!2322 = !DISubroutineType(types: !2323)
!2323 = !{null, !808, !2134}
!2324 = !{!2325, !2326, !2327}
!2325 = !DILocalVariable(name: "out", arg: 1, scope: !2321, file: !30, line: 997, type: !808)
!2326 = !DILocalVariable(name: "cap", arg: 2, scope: !2321, file: !30, line: 997, type: !2134)
!2327 = !DILocalVariable(name: "dir", scope: !2321, file: !30, line: 998, type: !4)
!2328 = distinct !DIAssignID()
!2329 = !DILocation(line: 0, scope: !2321)
!2330 = !DILocation(line: 998, column: 5, scope: !2321)
!2331 = !DILocation(line: 1000, column: 26, scope: !2321)
!2332 = !DILocation(line: 1000, column: 5, scope: !2321)
!2333 = !DILocation(line: 1001, column: 5, scope: !2321)
!2334 = !DILocation(line: 1002, column: 5, scope: !2321)
!2335 = !DILocation(line: 1003, column: 21, scope: !2321)
!2336 = !DILocation(line: 1003, column: 5, scope: !2321)
!2337 = !DILocation(line: 1004, column: 21, scope: !2321)
!2338 = !DILocation(line: 1004, column: 30, scope: !2321)
!2339 = !DILocation(line: 1004, column: 23, scope: !2321)
!2340 = !DILocation(line: 1004, column: 14, scope: !2321)
!2341 = !DILocation(line: 1004, column: 14, scope: !2321, atomGroup: 1, atomRank: 2)
!2342 = !DILocation(line: 1004, column: 14, scope: !2321, atomGroup: 1, atomRank: 1)
!2343 = !DILocation(line: 1005, column: 21, scope: !2321)
!2344 = !DILocation(line: 1005, column: 30, scope: !2321)
!2345 = !DILocation(line: 1005, column: 23, scope: !2321)
!2346 = !DILocation(line: 1005, column: 12, scope: !2321)
!2347 = !DILocation(line: 1005, column: 14, scope: !2321)
!2348 = !DILocation(line: 1005, column: 14, scope: !2321, atomGroup: 2, atomRank: 2)
!2349 = !DILocation(line: 1005, column: 14, scope: !2321, atomGroup: 2, atomRank: 1)
!2350 = !DILocation(line: 1006, column: 21, scope: !2321)
!2351 = !DILocation(line: 1006, column: 30, scope: !2321)
!2352 = !DILocation(line: 1006, column: 23, scope: !2321)
!2353 = !DILocation(line: 1006, column: 12, scope: !2321)
!2354 = !DILocation(line: 1006, column: 14, scope: !2321)
!2355 = !DILocation(line: 1006, column: 14, scope: !2321, atomGroup: 3, atomRank: 2)
!2356 = !DILocation(line: 1006, column: 14, scope: !2321, atomGroup: 3, atomRank: 1)
!2357 = !DILocation(line: 1007, column: 30, scope: !2321)
!2358 = !DILocation(line: 1007, column: 23, scope: !2321)
!2359 = !DILocation(line: 1007, column: 14, scope: !2321)
!2360 = !DILocation(line: 1007, column: 14, scope: !2321, atomGroup: 4, atomRank: 2)
!2361 = !DILocation(line: 1007, column: 14, scope: !2321, atomGroup: 4, atomRank: 1)
!2362 = !DILocation(line: 1008, column: 30, scope: !2321)
!2363 = !DILocation(line: 1008, column: 23, scope: !2321)
!2364 = !DILocation(line: 1008, column: 12, scope: !2321)
!2365 = !DILocation(line: 1008, column: 14, scope: !2321)
!2366 = !DILocation(line: 1008, column: 14, scope: !2321, atomGroup: 5, atomRank: 2)
!2367 = !DILocation(line: 1008, column: 14, scope: !2321, atomGroup: 5, atomRank: 1)
!2368 = !DILocation(line: 1009, column: 30, scope: !2321)
!2369 = !DILocation(line: 1009, column: 23, scope: !2321)
!2370 = !DILocation(line: 1009, column: 12, scope: !2321)
!2371 = !DILocation(line: 1009, column: 14, scope: !2321)
!2372 = !DILocation(line: 1009, column: 14, scope: !2321, atomGroup: 6, atomRank: 2)
!2373 = !DILocation(line: 1009, column: 14, scope: !2321, atomGroup: 6, atomRank: 1)
!2374 = !DILocation(line: 1010, column: 1, scope: !2321)
!2375 = !DILocation(line: 1010, column: 1, scope: !2321, atomGroup: 7, atomRank: 1)
!2376 = distinct !DISubprogram(name: "ColCapsule_GetLongSegDir", scope: !30, file: !30, line: 1013, type: !2377, scopeLine: 1013, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2379, keyInstructions: true)
!2377 = !DISubroutineType(types: !2378)
!2378 = !{null, !808, !116, !2134}
!2379 = !{!2380, !2381, !2382}
!2380 = !DILocalVariable(name: "out", arg: 1, scope: !2376, file: !30, line: 1013, type: !808)
!2381 = !DILocalVariable(name: "dir", arg: 2, scope: !2376, file: !30, line: 1013, type: !116)
!2382 = !DILocalVariable(name: "cap", arg: 3, scope: !2376, file: !30, line: 1013, type: !2134)
!2383 = !DILocation(line: 0, scope: !2376)
!2384 = !DILocation(line: 1014, column: 25, scope: !2376)
!2385 = !DILocation(line: 1014, column: 5, scope: !2376)
!2386 = !DILocation(line: 1015, column: 5, scope: !2376)
!2387 = !DILocation(line: 1016, column: 5, scope: !2376)
!2388 = !DILocation(line: 1017, column: 21, scope: !2376)
!2389 = !DILocation(line: 1017, column: 5, scope: !2376)
!2390 = !DILocation(line: 1018, column: 22, scope: !2376)
!2391 = !DILocation(line: 1018, column: 31, scope: !2376)
!2392 = !DILocation(line: 1018, column: 24, scope: !2376)
!2393 = !DILocation(line: 1018, column: 14, scope: !2376)
!2394 = !DILocation(line: 1018, column: 14, scope: !2376, atomGroup: 1, atomRank: 2)
!2395 = !DILocation(line: 1018, column: 14, scope: !2376, atomGroup: 1, atomRank: 1)
!2396 = !DILocation(line: 1019, column: 22, scope: !2376)
!2397 = !DILocation(line: 1019, column: 31, scope: !2376)
!2398 = !DILocation(line: 1019, column: 24, scope: !2376)
!2399 = !DILocation(line: 1019, column: 12, scope: !2376)
!2400 = !DILocation(line: 1019, column: 14, scope: !2376)
!2401 = !DILocation(line: 1019, column: 14, scope: !2376, atomGroup: 2, atomRank: 2)
!2402 = !DILocation(line: 1019, column: 14, scope: !2376, atomGroup: 2, atomRank: 1)
!2403 = !DILocation(line: 1020, column: 22, scope: !2376)
!2404 = !DILocation(line: 1020, column: 31, scope: !2376)
!2405 = !DILocation(line: 1020, column: 24, scope: !2376)
!2406 = !DILocation(line: 1020, column: 12, scope: !2376)
!2407 = !DILocation(line: 1020, column: 14, scope: !2376)
!2408 = !DILocation(line: 1020, column: 14, scope: !2376, atomGroup: 3, atomRank: 2)
!2409 = !DILocation(line: 1020, column: 14, scope: !2376, atomGroup: 3, atomRank: 1)
!2410 = !DILocation(line: 1021, column: 22, scope: !2376)
!2411 = !DILocation(line: 1021, column: 31, scope: !2376)
!2412 = !DILocation(line: 1021, column: 24, scope: !2376)
!2413 = !DILocation(line: 1021, column: 14, scope: !2376)
!2414 = !DILocation(line: 1021, column: 14, scope: !2376, atomGroup: 4, atomRank: 2)
!2415 = !DILocation(line: 1021, column: 14, scope: !2376, atomGroup: 4, atomRank: 1)
!2416 = !DILocation(line: 1022, column: 22, scope: !2376)
!2417 = !DILocation(line: 1022, column: 31, scope: !2376)
!2418 = !DILocation(line: 1022, column: 24, scope: !2376)
!2419 = !DILocation(line: 1022, column: 12, scope: !2376)
!2420 = !DILocation(line: 1022, column: 14, scope: !2376)
!2421 = !DILocation(line: 1022, column: 14, scope: !2376, atomGroup: 5, atomRank: 2)
!2422 = !DILocation(line: 1022, column: 14, scope: !2376, atomGroup: 5, atomRank: 1)
!2423 = !DILocation(line: 1023, column: 22, scope: !2376)
!2424 = !DILocation(line: 1023, column: 31, scope: !2376)
!2425 = !DILocation(line: 1023, column: 24, scope: !2376)
!2426 = !DILocation(line: 1023, column: 12, scope: !2376)
!2427 = !DILocation(line: 1023, column: 14, scope: !2376)
!2428 = !DILocation(line: 1023, column: 14, scope: !2376, atomGroup: 6, atomRank: 2)
!2429 = !DILocation(line: 1023, column: 14, scope: !2376, atomGroup: 6, atomRank: 1)
!2430 = !DILocation(line: 1024, column: 10, scope: !2376)
!2431 = !DILocation(line: 1024, column: 12, scope: !2376, atomGroup: 7, atomRank: 1)
!2432 = !DILocation(line: 1025, column: 1, scope: !2376, atomGroup: 8, atomRank: 1)
!2433 = distinct !DISubprogram(name: "ColCapsule_GetBoundSphere", scope: !30, file: !30, line: 1028, type: !2434, scopeLine: 1028, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2436, keyInstructions: true)
!2434 = !DISubroutineType(types: !2435)
!2435 = !{null, !638, !2134}
!2436 = !{!2437, !2438, !2439}
!2437 = !DILocalVariable(name: "out", arg: 1, scope: !2433, file: !30, line: 1028, type: !638)
!2438 = !DILocalVariable(name: "cap", arg: 2, scope: !2433, file: !30, line: 1028, type: !2134)
!2439 = !DILocalVariable(name: "r", scope: !2433, file: !30, line: 1029, type: !9)
!2440 = !DILocation(line: 0, scope: !2433)
!2441 = !DILocalVariable(name: "out", arg: 1, scope: !2442, file: !30, line: 1235, type: !116)
!2442 = distinct !DISubprogram(name: "ColSeg_GetMidpoint3", scope: !30, file: !30, line: 1235, type: !2443, scopeLine: 1235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2445, keyInstructions: true)
!2443 = !DISubroutineType(types: !2444)
!2444 = !{null, !116, !808}
!2445 = !{!2441, !2446}
!2446 = !DILocalVariable(name: "seg", arg: 2, scope: !2442, file: !30, line: 1235, type: !808)
!2447 = !DILocation(line: 0, scope: !2442, inlinedAt: !2448)
!2448 = distinct !DILocation(line: 1031, column: 5, scope: !2433)
!2449 = !DILocation(line: 1236, column: 34, scope: !2442, inlinedAt: !2448)
!2450 = !DILocation(line: 1236, column: 5, scope: !2442, inlinedAt: !2448)
!2451 = !DILocation(line: 1237, column: 5, scope: !2442, inlinedAt: !2448)
!2452 = !DILocation(line: 1238, column: 10, scope: !2442, inlinedAt: !2448)
!2453 = !DILocation(line: 1238, column: 12, scope: !2442, inlinedAt: !2448, atomGroup: 1, atomRank: 1)
!2454 = !DILocation(line: 1032, column: 9, scope: !2433)
!2455 = !DILocation(line: 1032, column: 37, scope: !2433)
!2456 = !DILocation(line: 1032, column: 60, scope: !2433)
!2457 = !DILocation(line: 1032, column: 53, scope: !2433, atomGroup: 1, atomRank: 2)
!2458 = !DILocation(line: 1033, column: 10, scope: !2433)
!2459 = !DILocation(line: 1033, column: 17, scope: !2433, atomGroup: 2, atomRank: 1)
!2460 = !DILocation(line: 1034, column: 23, scope: !2433, atomGroup: 3, atomRank: 2)
!2461 = !DILocation(line: 1034, column: 10, scope: !2433)
!2462 = !DILocation(line: 1034, column: 19, scope: !2433, atomGroup: 3, atomRank: 1)
!2463 = !DILocation(line: 1035, column: 1, scope: !2433, atomGroup: 4, atomRank: 1)
!2464 = !DILocation(line: 0, scope: !2442)
!2465 = !DILocation(line: 1236, column: 34, scope: !2442)
!2466 = !DILocation(line: 1236, column: 5, scope: !2442)
!2467 = !DILocation(line: 1237, column: 5, scope: !2442)
!2468 = !DILocation(line: 1238, column: 10, scope: !2442)
!2469 = !DILocation(line: 1238, column: 12, scope: !2442, atomGroup: 1, atomRank: 1)
!2470 = !DILocation(line: 1239, column: 1, scope: !2442, atomGroup: 2, atomRank: 1)
!2471 = !DISubprogram(name: "Vec3_Dist", scope: !30, file: !30, line: 58, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2472 = distinct !DISubprogram(name: "ColSeg_ClosestToSeg", scope: !30, file: !30, line: 1039, type: !2473, scopeLine: 1039, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2475, keyInstructions: true)
!2473 = !DISubroutineType(types: !2474)
!2474 = !{!33, !808, !808, !116, !116}
!2475 = !{!2476, !2477, !2478, !2479, !2480, !2481}
!2476 = !DILocalVariable(name: "a", arg: 1, scope: !2472, file: !30, line: 1039, type: !808)
!2477 = !DILocalVariable(name: "b", arg: 2, scope: !2472, file: !30, line: 1039, type: !808)
!2478 = !DILocalVariable(name: "onA", arg: 3, scope: !2472, file: !30, line: 1039, type: !116)
!2479 = !DILocalVariable(name: "onB", arg: 4, scope: !2472, file: !30, line: 1039, type: !116)
!2480 = !DILocalVariable(name: "sa", scope: !2472, file: !30, line: 1040, type: !16)
!2481 = !DILocalVariable(name: "sb", scope: !2472, file: !30, line: 1041, type: !16)
!2482 = distinct !DIAssignID()
!2483 = !DILocation(line: 0, scope: !2472)
!2484 = distinct !DIAssignID()
!2485 = !DILocation(line: 1040, column: 5, scope: !2472)
!2486 = !DILocation(line: 1041, column: 5, scope: !2472)
!2487 = !DILocation(line: 1043, column: 5, scope: !2472)
!2488 = !DILocation(line: 1044, column: 19, scope: !2472)
!2489 = !DILocation(line: 1044, column: 26, scope: !2472)
!2490 = !DILocation(line: 1044, column: 5, scope: !2472)
!2491 = !DILocation(line: 1045, column: 5, scope: !2472)
!2492 = !DILocation(line: 1046, column: 19, scope: !2472)
!2493 = !DILocation(line: 1046, column: 26, scope: !2472)
!2494 = !DILocation(line: 1046, column: 5, scope: !2472)
!2495 = !DILocation(line: 1047, column: 9, scope: !2496)
!2496 = distinct !DILexicalBlock(scope: !2472, file: !30, line: 1047, column: 9)
!2497 = !DILocation(line: 1047, column: 9, scope: !2496, atomGroup: 1, atomRank: 2)
!2498 = !DILocation(line: 1047, column: 9, scope: !2496, atomGroup: 1, atomRank: 1)
!2499 = !DILocation(line: 1048, column: 14, scope: !2500)
!2500 = distinct !DILexicalBlock(scope: !2496, file: !30, line: 1047, column: 45)
!2501 = !DILocation(line: 1048, column: 16, scope: !2500, atomGroup: 2, atomRank: 1)
!2502 = !DILocation(line: 1049, column: 14, scope: !2500)
!2503 = !DILocation(line: 1049, column: 16, scope: !2500, atomGroup: 3, atomRank: 1)
!2504 = !DILocation(line: 1050, column: 9, scope: !2500, atomGroup: 4, atomRank: 1)
!2505 = !DILocation(line: 1053, column: 1, scope: !2472)
!2506 = !DILocation(line: 1053, column: 1, scope: !2472, atomGroup: 6, atomRank: 1)
!2507 = distinct !DISubprogram(name: "ColSeg_Nearest", scope: !30, file: !30, line: 1170, type: !2473, scopeLine: 1170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2508, keyInstructions: true)
!2508 = !{!2509, !2510, !2511, !2512, !2513, !2514, !2515, !2516, !2517, !2518, !2519, !2520, !2521, !2522, !2523, !2527, !2528, !2531, !2532, !2533}
!2509 = !DILocalVariable(name: "a", arg: 1, scope: !2507, file: !30, line: 1170, type: !808)
!2510 = !DILocalVariable(name: "b", arg: 2, scope: !2507, file: !30, line: 1170, type: !808)
!2511 = !DILocalVariable(name: "onA", arg: 3, scope: !2507, file: !30, line: 1170, type: !116)
!2512 = !DILocalVariable(name: "onB", arg: 4, scope: !2507, file: !30, line: 1170, type: !116)
!2513 = !DILocalVariable(name: "la", scope: !2507, file: !30, line: 1171, type: !4)
!2514 = !DILocalVariable(name: "lb", scope: !2507, file: !30, line: 1172, type: !4)
!2515 = !DILocalVariable(name: "ab", scope: !2507, file: !30, line: 1173, type: !4)
!2516 = !DILocalVariable(name: "mid", scope: !2507, file: !30, line: 1174, type: !4)
!2517 = !DILocalVariable(name: "vec", scope: !2507, file: !30, line: 1175, type: !4)
!2518 = !DILocalVariable(name: "temp", scope: !2507, file: !30, line: 1176, type: !9)
!2519 = !DILocalVariable(name: "eps", scope: !2507, file: !30, line: 1177, type: !9)
!2520 = !DILocalVariable(name: "epsSq", scope: !2507, file: !30, line: 1178, type: !9)
!2521 = !DILocalVariable(name: "l11", scope: !2507, file: !30, line: 1179, type: !9)
!2522 = !DILocalVariable(name: "l22", scope: !2507, file: !30, line: 1180, type: !9)
!2523 = !DILocalVariable(name: "l12", scope: !2524, file: !30, line: 1193, type: !9)
!2524 = distinct !DILexicalBlock(scope: !2525, file: !30, line: 1192, column: 12)
!2525 = distinct !DILexicalBlock(scope: !2526, file: !30, line: 1189, column: 16)
!2526 = distinct !DILexicalBlock(scope: !2507, file: !30, line: 1186, column: 9)
!2527 = !DILocalVariable(name: "detL", scope: !2524, file: !30, line: 1194, type: !9)
!2528 = !DILocalVariable(name: "ra", scope: !2529, file: !30, line: 1202, type: !9)
!2529 = distinct !DILexicalBlock(scope: !2530, file: !30, line: 1201, column: 16)
!2530 = distinct !DILexicalBlock(scope: !2524, file: !30, line: 1199, column: 13)
!2531 = !DILocalVariable(name: "rb", scope: !2529, file: !30, line: 1203, type: !9)
!2532 = !DILocalVariable(name: "t", scope: !2529, file: !30, line: 1204, type: !9)
!2533 = !DILocalVariable(name: "s", scope: !2529, file: !30, line: 1205, type: !9)
!2534 = distinct !DIAssignID()
!2535 = !DILocation(line: 0, scope: !2507)
!2536 = distinct !DIAssignID()
!2537 = distinct !DIAssignID()
!2538 = distinct !DIAssignID()
!2539 = !DILocation(line: 1171, column: 5, scope: !2507)
!2540 = !DILocation(line: 1172, column: 5, scope: !2507)
!2541 = !DILocation(line: 1173, column: 5, scope: !2507)
!2542 = !DILocation(line: 1176, column: 5, scope: !2507)
!2543 = distinct !DIAssignID()
!2544 = !DILocation(line: 1182, column: 23, scope: !2507)
!2545 = !DILocation(line: 1182, column: 5, scope: !2507)
!2546 = !DILocation(line: 1183, column: 23, scope: !2507)
!2547 = !DILocation(line: 1183, column: 5, scope: !2507)
!2548 = !DILocation(line: 1184, column: 11, scope: !2507, atomGroup: 4, atomRank: 2)
!2549 = !DILocation(line: 1185, column: 11, scope: !2507, atomGroup: 5, atomRank: 2)
!2550 = !DILocation(line: 1186, column: 13, scope: !2526, atomGroup: 6, atomRank: 2)
!2551 = !DILocation(line: 1186, column: 13, scope: !2526, atomGroup: 6, atomRank: 1)
!2552 = !DILocation(line: 1187, column: 9, scope: !2553)
!2553 = distinct !DILexicalBlock(scope: !2526, file: !30, line: 1186, column: 22)
!2554 = !DILocation(line: 1188, column: 9, scope: !2553)
!2555 = !DILocation(line: 1189, column: 5, scope: !2553)
!2556 = !DILocation(line: 1189, column: 20, scope: !2525, atomGroup: 7, atomRank: 2)
!2557 = !DILocation(line: 1189, column: 20, scope: !2525, atomGroup: 7, atomRank: 1)
!2558 = !DILocation(line: 1190, column: 9, scope: !2559)
!2559 = distinct !DILexicalBlock(scope: !2525, file: !30, line: 1189, column: 29)
!2560 = !DILocation(line: 1191, column: 9, scope: !2559)
!2561 = !DILocation(line: 1192, column: 5, scope: !2559)
!2562 = !DILocation(line: 1196, column: 9, scope: !2524)
!2563 = !DILocation(line: 1197, column: 20, scope: !2524)
!2564 = !DILocation(line: 1197, column: 27, scope: !2524)
!2565 = !DILocation(line: 1197, column: 15, scope: !2524)
!2566 = !DILocation(line: 1197, column: 36, scope: !2524)
!2567 = !DILocation(line: 1197, column: 43, scope: !2524)
!2568 = !DILocation(line: 1197, column: 38, scope: !2524)
!2569 = !DILocation(line: 1197, column: 30, scope: !2524)
!2570 = !DILocation(line: 1197, column: 52, scope: !2524)
!2571 = !DILocation(line: 1197, column: 59, scope: !2524)
!2572 = !DILocation(line: 1197, column: 54, scope: !2524)
!2573 = !DILocation(line: 1197, column: 46, scope: !2524, atomGroup: 8, atomRank: 2)
!2574 = !DILocation(line: 0, scope: !2524)
!2575 = !DILocation(line: 1198, column: 20, scope: !2524)
!2576 = !DILocation(line: 1198, column: 32, scope: !2524)
!2577 = !DILocation(line: 1198, column: 26, scope: !2524, atomGroup: 9, atomRank: 2)
!2578 = !DILocation(line: 1199, column: 13, scope: !2530)
!2579 = !DILocation(line: 1199, column: 35, scope: !2530, atomGroup: 10, atomRank: 2)
!2580 = !DILocation(line: 1199, column: 35, scope: !2530, atomGroup: 10, atomRank: 1)
!2581 = !DILocation(line: 1200, column: 13, scope: !2582)
!2582 = distinct !DILexicalBlock(scope: !2530, file: !30, line: 1199, column: 42)
!2583 = !DILocation(line: 1201, column: 9, scope: !2582)
!2584 = !DILocation(line: 1202, column: 32, scope: !2529)
!2585 = !DILocation(line: 1202, column: 27, scope: !2529)
!2586 = !DILocation(line: 1202, column: 46, scope: !2529)
!2587 = !DILocation(line: 1202, column: 41, scope: !2529)
!2588 = !DILocation(line: 1202, column: 34, scope: !2529)
!2589 = !DILocation(line: 1202, column: 60, scope: !2529)
!2590 = !DILocation(line: 1202, column: 55, scope: !2529)
!2591 = !DILocation(line: 1202, column: 48, scope: !2529, atomGroup: 11, atomRank: 2)
!2592 = !DILocation(line: 0, scope: !2529)
!2593 = !DILocation(line: 1203, column: 28, scope: !2529)
!2594 = !DILocation(line: 1203, column: 42, scope: !2529)
!2595 = !DILocation(line: 1203, column: 35, scope: !2529)
!2596 = !DILocation(line: 1203, column: 56, scope: !2529)
!2597 = !DILocation(line: 1203, column: 49, scope: !2529, atomGroup: 12, atomRank: 2)
!2598 = !DILocation(line: 1204, column: 26, scope: !2529)
!2599 = !DILocation(line: 1204, column: 36, scope: !2529)
!2600 = !DILocation(line: 1204, column: 31, scope: !2529)
!2601 = !DILocation(line: 1204, column: 43, scope: !2529, atomGroup: 13, atomRank: 2)
!2602 = !DILocation(line: 1205, column: 31, scope: !2529)
!2603 = !DILocation(line: 1205, column: 25, scope: !2529)
!2604 = !DILocation(line: 1205, column: 36, scope: !2529, atomGroup: 14, atomRank: 2)
!2605 = !DILocation(line: 1207, column: 27, scope: !2529)
!2606 = !DILocation(line: 1207, column: 33, scope: !2529)
!2607 = !DILocation(line: 1207, column: 29, scope: !2529, atomGroup: 15, atomRank: 2)
!2608 = !DILocation(line: 1207, column: 20, scope: !2529, atomGroup: 15, atomRank: 1)
!2609 = !DILocation(line: 1208, column: 27, scope: !2529)
!2610 = !DILocation(line: 1208, column: 33, scope: !2529)
!2611 = !DILocation(line: 1208, column: 29, scope: !2529, atomGroup: 16, atomRank: 2)
!2612 = !DILocation(line: 1208, column: 18, scope: !2529)
!2613 = !DILocation(line: 1208, column: 20, scope: !2529, atomGroup: 16, atomRank: 1)
!2614 = !DILocation(line: 1209, column: 27, scope: !2529)
!2615 = !DILocation(line: 1209, column: 33, scope: !2529)
!2616 = !DILocation(line: 1209, column: 29, scope: !2529, atomGroup: 17, atomRank: 2)
!2617 = !DILocation(line: 1209, column: 18, scope: !2529)
!2618 = !DILocation(line: 1209, column: 20, scope: !2529, atomGroup: 17, atomRank: 1)
!2619 = !DILocation(line: 1210, column: 27, scope: !2529)
!2620 = !DILocation(line: 1210, column: 33, scope: !2529)
!2621 = !DILocation(line: 1210, column: 29, scope: !2529, atomGroup: 18, atomRank: 2)
!2622 = !DILocation(line: 1210, column: 20, scope: !2529, atomGroup: 18, atomRank: 1)
!2623 = !DILocation(line: 1211, column: 27, scope: !2529)
!2624 = !DILocation(line: 1211, column: 33, scope: !2529)
!2625 = !DILocation(line: 1211, column: 29, scope: !2529, atomGroup: 19, atomRank: 2)
!2626 = !DILocation(line: 1211, column: 18, scope: !2529)
!2627 = !DILocation(line: 1211, column: 20, scope: !2529, atomGroup: 19, atomRank: 1)
!2628 = !DILocation(line: 1212, column: 27, scope: !2529)
!2629 = !DILocation(line: 1212, column: 33, scope: !2529)
!2630 = !DILocation(line: 1212, column: 29, scope: !2529, atomGroup: 20, atomRank: 2)
!2631 = !DILocation(line: 1212, column: 18, scope: !2529)
!2632 = !DILocation(line: 1212, column: 20, scope: !2529, atomGroup: 20, atomRank: 1)
!2633 = !DILocation(line: 1213, column: 22, scope: !2634, atomGroup: 21, atomRank: 2)
!2634 = distinct !DILexicalBlock(scope: !2529, file: !30, line: 1213, column: 17)
!2635 = !DILocation(line: 1213, column: 31, scope: !2634, atomGroup: 21, atomRank: 1)
!2636 = !DILocation(line: 1214, column: 17, scope: !2637)
!2637 = distinct !DILexicalBlock(scope: !2634, file: !30, line: 1213, column: 97)
!2638 = !DILocation(line: 1215, column: 13, scope: !2637)
!2639 = !DILocation(line: 1218, column: 35, scope: !2507)
!2640 = !DILocation(line: 1218, column: 44, scope: !2507)
!2641 = !DILocation(line: 1219, column: 35, scope: !2507)
!2642 = !DILocation(line: 1219, column: 44, scope: !2507)
!2643 = !DILocation(line: 1220, column: 35, scope: !2507)
!2644 = !DILocation(line: 1220, column: 44, scope: !2507)
!2645 = !DILocation(line: 1221, column: 20, scope: !2507, atomGroup: 28, atomRank: 2)
!2646 = !DILocation(line: 1222, column: 20, scope: !2507, atomGroup: 29, atomRank: 2)
!2647 = !DILocation(line: 1223, column: 20, scope: !2507, atomGroup: 30, atomRank: 2)
!2648 = !DILocation(line: 1224, column: 13, scope: !2507)
!2649 = !DILocation(line: 1224, column: 38, scope: !2507)
!2650 = !DILocation(line: 1224, column: 36, scope: !2507)
!2651 = !DILocation(line: 1224, column: 63, scope: !2507)
!2652 = !DILocation(line: 1224, column: 61, scope: !2507)
!2653 = !DILocation(line: 1224, column: 87, scope: !2507)
!2654 = !DILocation(line: 1224, column: 12, scope: !2507, atomGroup: 32, atomRank: 2)
!2655 = !DILocation(line: 1225, column: 1, scope: !2507)
!2656 = !DILocation(line: 1224, column: 5, scope: !2507, atomGroup: 32, atomRank: 1)
!2657 = distinct !DISubprogram(name: "ColLine_DistSqPoint", scope: !30, file: !30, line: 1056, type: !432, scopeLine: 1056, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2658, keyInstructions: true)
!2658 = !{!2659, !2660, !2661, !2662, !2663, !2664, !2665, !2666, !2667, !2669, !2670}
!2659 = !DILocalVariable(name: "pt", arg: 1, scope: !2657, file: !30, line: 1056, type: !116)
!2660 = !DILocalVariable(name: "a", arg: 2, scope: !2657, file: !30, line: 1056, type: !116)
!2661 = !DILocalVariable(name: "b", arg: 3, scope: !2657, file: !30, line: 1056, type: !116)
!2662 = !DILocalVariable(name: "out", arg: 4, scope: !2657, file: !30, line: 1056, type: !116)
!2663 = !DILocalVariable(name: "d", scope: !2657, file: !30, line: 1057, type: !4)
!2664 = !DILocalVariable(name: "l", scope: !2657, file: !30, line: 1058, type: !4)
!2665 = !DILocalVariable(name: "proj", scope: !2657, file: !30, line: 1059, type: !4)
!2666 = !DILocalVariable(name: "len", scope: !2657, file: !30, line: 1060, type: !9)
!2667 = !DILocalVariable(name: "__r2l1", scope: !2668, file: !30, line: 1068, type: !9)
!2668 = distinct !DILexicalBlock(scope: !2657, file: !30, line: 1068, column: 6)
!2669 = !DILocalVariable(name: "__r2l2", scope: !2668, file: !30, line: 1068, type: !116)
!2670 = !DILocalVariable(name: "__r2l3", scope: !2668, file: !30, line: 1068, type: !116)
!2671 = distinct !DIAssignID()
!2672 = !DILocation(line: 0, scope: !2657)
!2673 = distinct !DIAssignID()
!2674 = distinct !DIAssignID()
!2675 = !DILocation(line: 1057, column: 5, scope: !2657)
!2676 = !DILocation(line: 1058, column: 5, scope: !2657)
!2677 = !DILocation(line: 1059, column: 5, scope: !2657)
!2678 = !DILocation(line: 1062, column: 5, scope: !2657)
!2679 = !DILocation(line: 1063, column: 5, scope: !2657)
!2680 = !DILocation(line: 1064, column: 11, scope: !2657, atomGroup: 1, atomRank: 2)
!2681 = !DILocation(line: 1065, column: 13, scope: !2682, atomGroup: 2, atomRank: 2)
!2682 = distinct !DILexicalBlock(scope: !2657, file: !30, line: 1065, column: 9)
!2683 = !DILocation(line: 1065, column: 13, scope: !2682, atomGroup: 2, atomRank: 1)
!2684 = !DILocation(line: 1068, column: 30, scope: !2668)
!2685 = !DILocation(line: 1068, column: 47, scope: !2668, atomGroup: 4, atomRank: 2)
!2686 = !DILocation(line: 0, scope: !2668)
!2687 = !DILocation(line: 1068, column: 112, scope: !2668)
!2688 = !DILocation(line: 1069, column: 5, scope: !2657)
!2689 = !DILocation(line: 1070, column: 5, scope: !2657)
!2690 = !DILocation(line: 1071, column: 12, scope: !2657, atomGroup: 8, atomRank: 2)
!2691 = !DILocation(line: 1072, column: 1, scope: !2657)
!2692 = !DILocation(line: 1071, column: 5, scope: !2657, atomGroup: 8, atomRank: 1)
!2693 = !DISubprogram(name: "Vec3_Scale", scope: !30, file: !30, line: 53, type: !2086, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2694 = distinct !DISubprogram(name: "ColSeg_NearestOnLine", scope: !30, file: !30, line: 1081, type: !2695, scopeLine: 1081, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2697, keyInstructions: true)
!2695 = !DISubroutineType(types: !2696)
!2696 = !{null, !116, !116, !116, !33, !9, !116, !35}
!2697 = !{!2698, !2699, !2700, !2701, !2702, !2703, !2704, !2705, !2706}
!2698 = !DILocalVariable(name: "a", arg: 1, scope: !2694, file: !30, line: 1081, type: !116)
!2699 = !DILocalVariable(name: "l", arg: 2, scope: !2694, file: !30, line: 1081, type: !116)
!2700 = !DILocalVariable(name: "b", arg: 3, scope: !2694, file: !30, line: 1081, type: !116)
!2701 = !DILocalVariable(name: "infinite", arg: 4, scope: !2694, file: !30, line: 1081, type: !33)
!2702 = !DILocalVariable(name: "epsSq", arg: 5, scope: !2694, file: !30, line: 1081, type: !9)
!2703 = !DILocalVariable(name: "out", arg: 6, scope: !2694, file: !30, line: 1081, type: !116)
!2704 = !DILocalVariable(name: "param", arg: 7, scope: !2694, file: !30, line: 1081, type: !35)
!2705 = !DILocalVariable(name: "ab", scope: !2694, file: !30, line: 1082, type: !4)
!2706 = !DILocalVariable(name: "d", scope: !2694, file: !30, line: 1083, type: !9)
!2707 = distinct !DIAssignID()
!2708 = !DILocation(line: 0, scope: !2694)
!2709 = !DILocation(line: 1082, column: 5, scope: !2694)
!2710 = !DILocation(line: 1083, column: 13, scope: !2694, atomGroup: 1, atomRank: 2)
!2711 = !DILocation(line: 1085, column: 11, scope: !2712, atomGroup: 2, atomRank: 2)
!2712 = distinct !DILexicalBlock(scope: !2694, file: !30, line: 1085, column: 9)
!2713 = !DILocation(line: 1085, column: 11, scope: !2712, atomGroup: 2, atomRank: 1)
!2714 = !DILocation(line: 1086, column: 9, scope: !2715)
!2715 = distinct !DILexicalBlock(scope: !2712, file: !30, line: 1085, column: 20)
!2716 = !DILocation(line: 1087, column: 9, scope: !2715, atomGroup: 3, atomRank: 1)
!2717 = !DILocation(line: 1089, column: 5, scope: !2694)
!2718 = !DILocation(line: 1090, column: 14, scope: !2694)
!2719 = !DILocation(line: 1090, column: 31, scope: !2694, atomGroup: 4, atomRank: 2)
!2720 = !DILocation(line: 1091, column: 10, scope: !2721, atomGroup: 5, atomRank: 2)
!2721 = distinct !DILexicalBlock(scope: !2694, file: !30, line: 1091, column: 9)
!2722 = !DILocation(line: 1091, column: 9, scope: !2721, atomGroup: 5, atomRank: 1)
!2723 = !DILocation(line: 1094, column: 5, scope: !2694)
!2724 = !DILocation(line: 1095, column: 5, scope: !2694)
!2725 = !DILocation(line: 1096, column: 1, scope: !2694)
!2726 = !DILocation(line: 1096, column: 1, scope: !2694, atomGroup: 10, atomRank: 1)
!2727 = distinct !DISubprogram(name: "ColSeg_NearestParallel", scope: !30, file: !30, line: 1099, type: !2728, scopeLine: 1100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2730, keyInstructions: true)
!2728 = !DISubroutineType(types: !2729)
!2729 = !{null, !808, !116, !808, !116, !33, !9, !116, !116}
!2730 = !{!2731, !2732, !2733, !2734, !2735, !2736, !2737, !2738, !2739, !2740, !2741}
!2731 = !DILocalVariable(name: "a", arg: 1, scope: !2727, file: !30, line: 1099, type: !808)
!2732 = !DILocalVariable(name: "la", arg: 2, scope: !2727, file: !30, line: 1099, type: !116)
!2733 = !DILocalVariable(name: "b", arg: 3, scope: !2727, file: !30, line: 1099, type: !808)
!2734 = !DILocalVariable(name: "lb", arg: 4, scope: !2727, file: !30, line: 1099, type: !116)
!2735 = !DILocalVariable(name: "infinite", arg: 5, scope: !2727, file: !30, line: 1099, type: !33)
!2736 = !DILocalVariable(name: "epsSq", arg: 6, scope: !2727, file: !30, line: 1099, type: !9)
!2737 = !DILocalVariable(name: "onA", arg: 7, scope: !2727, file: !30, line: 1099, type: !116)
!2738 = !DILocalVariable(name: "onB", arg: 8, scope: !2727, file: !30, line: 1100, type: !116)
!2739 = !DILocalVariable(name: "s", scope: !2727, file: !30, line: 1101, type: !103)
!2740 = !DILocalVariable(name: "tp", scope: !2727, file: !30, line: 1102, type: !4)
!2741 = !DILocalVariable(name: "temp", scope: !2727, file: !30, line: 1103, type: !9)
!2742 = distinct !DIAssignID()
!2743 = !DILocation(line: 0, scope: !2727)
!2744 = distinct !DIAssignID()
!2745 = distinct !DIAssignID()
!2746 = !DILocation(line: 1101, column: 5, scope: !2727)
!2747 = !DILocation(line: 1102, column: 5, scope: !2727)
!2748 = !DILocation(line: 1103, column: 5, scope: !2727)
!2749 = !DILocation(line: 1105, column: 5, scope: !2727)
!2750 = !DILocation(line: 1106, column: 18, scope: !2751, atomGroup: 1, atomRank: 2)
!2751 = distinct !DILexicalBlock(scope: !2727, file: !30, line: 1106, column: 9)
!2752 = !DILocation(line: 1106, column: 18, scope: !2751, atomGroup: 1, atomRank: 1)
!2753 = !DILocation(line: 1107, column: 9, scope: !2754)
!2754 = distinct !DILexicalBlock(scope: !2751, file: !30, line: 1106, column: 24)
!2755 = !DILocation(line: 1108, column: 5, scope: !2754)
!2756 = !DILocation(line: 1109, column: 45, scope: !2757)
!2757 = distinct !DILexicalBlock(scope: !2751, file: !30, line: 1108, column: 12)
!2758 = !DILocation(line: 1109, column: 64, scope: !2757)
!2759 = !DILocation(line: 1109, column: 9, scope: !2757)
!2760 = !DILocation(line: 1110, column: 13, scope: !2761)
!2761 = distinct !DILexicalBlock(scope: !2757, file: !30, line: 1110, column: 13)
!2762 = !DILocation(line: 1110, column: 18, scope: !2761, atomGroup: 2, atomRank: 2)
!2763 = !DILocation(line: 1110, column: 27, scope: !2761, atomGroup: 2, atomRank: 1)
!2764 = !DILocation(line: 1111, column: 13, scope: !2765)
!2765 = distinct !DILexicalBlock(scope: !2761, file: !30, line: 1110, column: 45)
!2766 = !DILocation(line: 1112, column: 22, scope: !2767, atomGroup: 4, atomRank: 2)
!2767 = distinct !DILexicalBlock(scope: !2765, file: !30, line: 1112, column: 17)
!2768 = !DILocation(line: 1112, column: 22, scope: !2767, atomGroup: 4, atomRank: 1)
!2769 = !DILocation(line: 1113, column: 17, scope: !2770)
!2770 = distinct !DILexicalBlock(scope: !2767, file: !30, line: 1112, column: 30)
!2771 = !DILocation(line: 1114, column: 13, scope: !2770)
!2772 = !DILocation(line: 1115, column: 17, scope: !2773)
!2773 = distinct !DILexicalBlock(scope: !2767, file: !30, line: 1114, column: 20)
!2774 = !DILocation(line: 1117, column: 25, scope: !2775, atomGroup: 5, atomRank: 2)
!2775 = distinct !DILexicalBlock(scope: !2761, file: !30, line: 1117, column: 20)
!2776 = !DILocation(line: 1117, column: 41, scope: !2775, atomGroup: 5, atomRank: 1)
!2777 = !DILocation(line: 1118, column: 32, scope: !2778)
!2778 = distinct !DILexicalBlock(scope: !2775, file: !30, line: 1117, column: 66)
!2779 = !DILocation(line: 1118, column: 13, scope: !2778)
!2780 = !DILocation(line: 1119, column: 22, scope: !2781, atomGroup: 7, atomRank: 2)
!2781 = distinct !DILexicalBlock(scope: !2778, file: !30, line: 1119, column: 17)
!2782 = !DILocation(line: 1119, column: 22, scope: !2781, atomGroup: 7, atomRank: 1)
!2783 = !DILocation(line: 1120, column: 17, scope: !2784)
!2784 = distinct !DILexicalBlock(scope: !2781, file: !30, line: 1119, column: 30)
!2785 = !DILocation(line: 1121, column: 13, scope: !2784)
!2786 = !DILocation(line: 1122, column: 17, scope: !2787)
!2787 = distinct !DILexicalBlock(scope: !2781, file: !30, line: 1121, column: 20)
!2788 = !DILocation(line: 1125, column: 63, scope: !2789, atomGroup: 9, atomRank: 2)
!2789 = distinct !DILexicalBlock(scope: !2775, file: !30, line: 1124, column: 16)
!2790 = !DILocation(line: 1125, column: 49, scope: !2789, atomGroup: 9, atomRank: 1)
!2791 = !DILocation(line: 1125, column: 45, scope: !2789, atomGroup: 10, atomRank: 2)
!2792 = !DILocation(line: 1125, column: 38, scope: !2789, atomGroup: 10, atomRank: 1)
!2793 = !DILocation(line: 1125, column: 191, scope: !2789, atomGroup: 12, atomRank: 2)
!2794 = !DILocation(line: 1125, column: 177, scope: !2789, atomGroup: 12, atomRank: 1)
!2795 = !DILocation(line: 1125, column: 173, scope: !2789, atomGroup: 13, atomRank: 2)
!2796 = !DILocation(line: 1125, column: 166, scope: !2789, atomGroup: 13, atomRank: 1)
!2797 = !DILocation(line: 1125, column: 163, scope: !2789)
!2798 = !DILocation(line: 1125, column: 34, scope: !2789, atomGroup: 8, atomRank: 2)
!2799 = distinct !DIAssignID()
!2800 = !DILocation(line: 1126, column: 27, scope: !2789)
!2801 = !DILocation(line: 1126, column: 42, scope: !2789)
!2802 = !DILocation(line: 1126, column: 36, scope: !2789)
!2803 = !DILocation(line: 1126, column: 29, scope: !2789, atomGroup: 15, atomRank: 2)
!2804 = !DILocation(line: 1126, column: 20, scope: !2789, atomGroup: 15, atomRank: 1)
!2805 = !DILocation(line: 1127, column: 27, scope: !2789)
!2806 = !DILocation(line: 1127, column: 42, scope: !2789)
!2807 = !DILocation(line: 1127, column: 36, scope: !2789)
!2808 = !DILocation(line: 1127, column: 29, scope: !2789, atomGroup: 16, atomRank: 2)
!2809 = !DILocation(line: 1127, column: 18, scope: !2789)
!2810 = !DILocation(line: 1127, column: 20, scope: !2789, atomGroup: 16, atomRank: 1)
!2811 = !DILocation(line: 1128, column: 27, scope: !2789)
!2812 = !DILocation(line: 1128, column: 42, scope: !2789)
!2813 = !DILocation(line: 1128, column: 36, scope: !2789)
!2814 = !DILocation(line: 1128, column: 29, scope: !2789, atomGroup: 17, atomRank: 2)
!2815 = !DILocation(line: 1128, column: 18, scope: !2789)
!2816 = !DILocation(line: 1128, column: 20, scope: !2789, atomGroup: 17, atomRank: 1)
!2817 = !DILocation(line: 1129, column: 13, scope: !2789)
!2818 = !DILocation(line: 1132, column: 1, scope: !2727)
!2819 = !DILocation(line: 1132, column: 1, scope: !2727, atomGroup: 18, atomRank: 1)
!2820 = distinct !DISubprogram(name: "ColSeg_AdjustNearest", scope: !30, file: !30, line: 1135, type: !2821, scopeLine: 1136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2823, keyInstructions: true)
!2821 = !DISubroutineType(types: !2822)
!2822 = !{null, !116, !116, !116, !116, !9, !9, !9, !116, !116}
!2823 = !{!2824, !2825, !2826, !2827, !2828, !2829, !2830, !2831, !2832}
!2824 = !DILocalVariable(name: "a", arg: 1, scope: !2820, file: !30, line: 1135, type: !116)
!2825 = !DILocalVariable(name: "la", arg: 2, scope: !2820, file: !30, line: 1135, type: !116)
!2826 = !DILocalVariable(name: "b", arg: 3, scope: !2820, file: !30, line: 1135, type: !116)
!2827 = !DILocalVariable(name: "lb", arg: 4, scope: !2820, file: !30, line: 1135, type: !116)
!2828 = !DILocalVariable(name: "epsSq", arg: 5, scope: !2820, file: !30, line: 1135, type: !9)
!2829 = !DILocalVariable(name: "s", arg: 6, scope: !2820, file: !30, line: 1135, type: !9)
!2830 = !DILocalVariable(name: "t", arg: 7, scope: !2820, file: !30, line: 1135, type: !9)
!2831 = !DILocalVariable(name: "onA", arg: 8, scope: !2820, file: !30, line: 1135, type: !116)
!2832 = !DILocalVariable(name: "onB", arg: 9, scope: !2820, file: !30, line: 1136, type: !116)
!2833 = distinct !DIAssignID()
!2834 = !DILocation(line: 0, scope: !2820)
!2835 = distinct !DIAssignID()
!2836 = distinct !DIAssignID()
!2837 = distinct !DIAssignID()
!2838 = !DILocation(line: 1137, column: 14, scope: !2839, atomGroup: 1, atomRank: 2)
!2839 = distinct !DILexicalBlock(scope: !2820, file: !30, line: 1137, column: 9)
!2840 = !DILocation(line: 1137, column: 23, scope: !2839, atomGroup: 1, atomRank: 1)
!2841 = !DILocation(line: 0, scope: !2839)
!2842 = !DILocation(line: 1137, column: 64, scope: !2839, atomGroup: 3, atomRank: 1)
!2843 = distinct !DIAssignID()
!2844 = !DILocation(line: 1142, column: 9, scope: !2845)
!2845 = distinct !DILexicalBlock(scope: !2839, file: !30, line: 1137, column: 89)
!2846 = !DILocation(line: 1143, column: 15, scope: !2847)
!2847 = distinct !DILexicalBlock(scope: !2845, file: !30, line: 1143, column: 13)
!2848 = !DILocation(line: 1143, column: 18, scope: !2847, atomGroup: 12, atomRank: 2)
!2849 = !DILocation(line: 1143, column: 27, scope: !2847, atomGroup: 12, atomRank: 1)
!2850 = !DILocation(line: 1144, column: 43, scope: !2851, atomGroup: 15, atomRank: 2)
!2851 = distinct !DILexicalBlock(scope: !2847, file: !30, line: 1143, column: 52)
!2852 = !DILocation(line: 1144, column: 29, scope: !2851, atomGroup: 15, atomRank: 1)
!2853 = !DILocation(line: 1144, column: 25, scope: !2851, atomGroup: 16, atomRank: 2)
!2854 = !DILocation(line: 1144, column: 18, scope: !2851, atomGroup: 16, atomRank: 1)
!2855 = distinct !DIAssignID()
!2856 = !DILocation(line: 1145, column: 25, scope: !2851)
!2857 = !DILocation(line: 1145, column: 37, scope: !2851)
!2858 = !DILocation(line: 1145, column: 31, scope: !2851)
!2859 = !DILocation(line: 1145, column: 27, scope: !2851, atomGroup: 18, atomRank: 2)
!2860 = !DILocation(line: 1145, column: 20, scope: !2851, atomGroup: 18, atomRank: 1)
!2861 = !DILocation(line: 1146, column: 25, scope: !2851)
!2862 = !DILocation(line: 1146, column: 37, scope: !2851)
!2863 = !DILocation(line: 1146, column: 31, scope: !2851)
!2864 = !DILocation(line: 1146, column: 27, scope: !2851, atomGroup: 19, atomRank: 2)
!2865 = !DILocation(line: 1146, column: 18, scope: !2851)
!2866 = !DILocation(line: 1146, column: 20, scope: !2851, atomGroup: 19, atomRank: 1)
!2867 = !DILocation(line: 1147, column: 25, scope: !2851)
!2868 = !DILocation(line: 1147, column: 37, scope: !2851)
!2869 = !DILocation(line: 1147, column: 31, scope: !2851)
!2870 = !DILocation(line: 1147, column: 27, scope: !2851, atomGroup: 20, atomRank: 2)
!2871 = !DILocation(line: 1147, column: 18, scope: !2851)
!2872 = !DILocation(line: 1147, column: 20, scope: !2851, atomGroup: 20, atomRank: 1)
!2873 = !DILocation(line: 1148, column: 13, scope: !2851)
!2874 = !DILocation(line: 1149, column: 13, scope: !2851)
!2875 = !DILocation(line: 1150, column: 9, scope: !2851)
!2876 = distinct !DIAssignID()
!2877 = !DILocation(line: 1156, column: 9, scope: !2878)
!2878 = distinct !DILexicalBlock(scope: !2879, file: !30, line: 1151, column: 55)
!2879 = distinct !DILexicalBlock(scope: !2839, file: !30, line: 1151, column: 16)
!2880 = !DILocation(line: 1157, column: 5, scope: !2878)
!2881 = !DILocation(line: 1157, column: 30, scope: !2882, atomGroup: 30, atomRank: 1)
!2882 = distinct !DILexicalBlock(scope: !2879, file: !30, line: 1157, column: 16)
!2883 = !DILocation(line: 1158, column: 39, scope: !2884, atomGroup: 33, atomRank: 2)
!2884 = distinct !DILexicalBlock(scope: !2882, file: !30, line: 1157, column: 55)
!2885 = !DILocation(line: 1158, column: 25, scope: !2884, atomGroup: 33, atomRank: 1)
!2886 = !DILocation(line: 1158, column: 21, scope: !2884, atomGroup: 34, atomRank: 2)
!2887 = !DILocation(line: 1158, column: 14, scope: !2884, atomGroup: 34, atomRank: 1)
!2888 = distinct !DIAssignID()
!2889 = !DILocation(line: 1159, column: 21, scope: !2884)
!2890 = !DILocation(line: 1159, column: 33, scope: !2884)
!2891 = !DILocation(line: 1159, column: 27, scope: !2884)
!2892 = !DILocation(line: 1159, column: 23, scope: !2884, atomGroup: 36, atomRank: 2)
!2893 = !DILocation(line: 1159, column: 16, scope: !2884, atomGroup: 36, atomRank: 1)
!2894 = !DILocation(line: 1160, column: 21, scope: !2884)
!2895 = !DILocation(line: 1160, column: 33, scope: !2884)
!2896 = !DILocation(line: 1160, column: 27, scope: !2884)
!2897 = !DILocation(line: 1160, column: 23, scope: !2884, atomGroup: 37, atomRank: 2)
!2898 = !DILocation(line: 1160, column: 14, scope: !2884)
!2899 = !DILocation(line: 1160, column: 16, scope: !2884, atomGroup: 37, atomRank: 1)
!2900 = !DILocation(line: 1161, column: 21, scope: !2884)
!2901 = !DILocation(line: 1161, column: 33, scope: !2884)
!2902 = !DILocation(line: 1161, column: 27, scope: !2884)
!2903 = !DILocation(line: 1161, column: 23, scope: !2884, atomGroup: 38, atomRank: 2)
!2904 = !DILocation(line: 1161, column: 14, scope: !2884)
!2905 = !DILocation(line: 1161, column: 16, scope: !2884, atomGroup: 38, atomRank: 1)
!2906 = !DILocation(line: 1162, column: 9, scope: !2884)
!2907 = !DILocation(line: 1163, column: 5, scope: !2884)
!2908 = !DILocation(line: 1164, column: 1, scope: !2820, atomGroup: 39, atomRank: 1)
!2909 = distinct !DISubprogram(name: "ColCapsule_Set", scope: !30, file: !30, line: 1228, type: !2910, scopeLine: 1228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2912, keyInstructions: true)
!2910 = !DISubroutineType(types: !2911)
!2911 = !{null, !2134, !116, !116, !9}
!2912 = !{!2913, !2914, !2915, !2916}
!2913 = !DILocalVariable(name: "cap", arg: 1, scope: !2909, file: !30, line: 1228, type: !2134)
!2914 = !DILocalVariable(name: "a", arg: 2, scope: !2909, file: !30, line: 1228, type: !116)
!2915 = !DILocalVariable(name: "b", arg: 3, scope: !2909, file: !30, line: 1228, type: !116)
!2916 = !DILocalVariable(name: "radius", arg: 4, scope: !2909, file: !30, line: 1228, type: !9)
!2917 = !DILocation(line: 0, scope: !2909)
!2918 = !DILocation(line: 1229, column: 5, scope: !2909)
!2919 = !DILocation(line: 1230, column: 21, scope: !2909)
!2920 = !DILocation(line: 1230, column: 5, scope: !2909)
!2921 = !DILocation(line: 1231, column: 10, scope: !2909)
!2922 = !DILocation(line: 1231, column: 17, scope: !2909, atomGroup: 1, atomRank: 1)
!2923 = !DILocation(line: 1232, column: 1, scope: !2909, atomGroup: 2, atomRank: 1)
!2924 = distinct !DISubprogram(name: "ColSweep_FromCapsule", scope: !30, file: !30, line: 1242, type: !2925, scopeLine: 1242, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2927, keyInstructions: true)
!2925 = !DISubroutineType(types: !2926)
!2926 = !{null, !80, !2134}
!2927 = !{!2928, !2929, !2930}
!2928 = !DILocalVariable(name: "sw", arg: 1, scope: !2924, file: !30, line: 1242, type: !80)
!2929 = !DILocalVariable(name: "cap", arg: 2, scope: !2924, file: !30, line: 1242, type: !2134)
!2930 = !DILocalVariable(name: "len", scope: !2924, file: !30, line: 1243, type: !9)
!2931 = !DILocation(line: 0, scope: !2924)
!2932 = !DILocation(line: 1245, column: 15, scope: !2924, atomGroup: 1, atomRank: 1)
!2933 = !DILocation(line: 1246, column: 20, scope: !2924)
!2934 = !DILocation(line: 1246, column: 5, scope: !2924)
!2935 = !DILocation(line: 1247, column: 33, scope: !2924)
!2936 = !DILocation(line: 1247, column: 33, scope: !2924, atomGroup: 2, atomRank: 2)
!2937 = !DILocation(line: 1247, column: 16, scope: !2924)
!2938 = !DILocation(line: 1247, column: 23, scope: !2924, atomGroup: 2, atomRank: 1)
!2939 = !DILocation(line: 1248, column: 42, scope: !2924, atomGroup: 3, atomRank: 2)
!2940 = !DILocation(line: 1248, column: 16, scope: !2924)
!2941 = !DILocation(line: 1248, column: 25, scope: !2924, atomGroup: 3, atomRank: 1)
!2942 = !DILocation(line: 1249, column: 19, scope: !2924)
!2943 = !DILocation(line: 1249, column: 35, scope: !2924)
!2944 = !DILocation(line: 1249, column: 5, scope: !2924)
!2945 = !DILocation(line: 1250, column: 22, scope: !2924)
!2946 = !DILocation(line: 1250, column: 11, scope: !2924, atomGroup: 4, atomRank: 2)
!2947 = !DILocation(line: 1251, column: 9, scope: !2924)
!2948 = !DILocation(line: 1251, column: 16, scope: !2924, atomGroup: 5, atomRank: 1)
!2949 = !DILocation(line: 1252, column: 13, scope: !2950, atomGroup: 6, atomRank: 2)
!2950 = distinct !DILexicalBlock(scope: !2924, file: !30, line: 1252, column: 9)
!2951 = !DILocation(line: 0, scope: !2950)
!2952 = !DILocation(line: 1252, column: 13, scope: !2950, atomGroup: 6, atomRank: 1)
!2953 = !DILocation(line: 1253, column: 56, scope: !2954)
!2954 = distinct !DILexicalBlock(scope: !2950, file: !30, line: 1252, column: 23)
!2955 = !DILocation(line: 1253, column: 9, scope: !2954)
!2956 = !DILocation(line: 1254, column: 5, scope: !2954)
!2957 = !DILocation(line: 1255, column: 19, scope: !2958, atomGroup: 7, atomRank: 1)
!2958 = distinct !DILexicalBlock(scope: !2950, file: !30, line: 1254, column: 12)
!2959 = !DILocation(line: 1256, column: 17, scope: !2958)
!2960 = !DILocation(line: 1256, column: 19, scope: !2958, atomGroup: 8, atomRank: 1)
!2961 = !DILocation(line: 1257, column: 17, scope: !2958)
!2962 = !DILocation(line: 1257, column: 19, scope: !2958, atomGroup: 9, atomRank: 1)
!2963 = !DILocation(line: 1258, column: 17, scope: !2958)
!2964 = !DILocation(line: 1258, column: 19, scope: !2958, atomGroup: 10, atomRank: 1)
!2965 = !DILocation(line: 1260, column: 1, scope: !2924, atomGroup: 11, atomRank: 1)
!2966 = distinct !DISubprogram(name: "ColPlane_DistPoint", scope: !30, file: !30, line: 1287, type: !568, scopeLine: 1287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2967, keyInstructions: true)
!2967 = !{!2968, !2969}
!2968 = !DILocalVariable(name: "plane", arg: 1, scope: !2966, file: !30, line: 1287, type: !116)
!2969 = !DILocalVariable(name: "pt", arg: 2, scope: !2966, file: !30, line: 1287, type: !116)
!2970 = !DILocation(line: 0, scope: !2966)
!2971 = !DILocation(line: 1288, column: 12, scope: !2966)
!2972 = !DILocation(line: 1288, column: 41, scope: !2966)
!2973 = !DILocation(line: 1288, column: 32, scope: !2966, atomGroup: 1, atomRank: 2)
!2974 = !DILocation(line: 1288, column: 5, scope: !2966, atomGroup: 1, atomRank: 1)
!2975 = distinct !DISubprogram(name: "ColSeg_Set2", scope: !30, file: !30, line: 1292, type: !2976, scopeLine: 1292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2978, keyInstructions: true)
!2976 = !DISubroutineType(types: !2977)
!2977 = !{null, !808, !116, !116}
!2978 = !{!2979, !2980, !2981}
!2979 = !DILocalVariable(name: "seg", arg: 1, scope: !2975, file: !30, line: 1292, type: !808)
!2980 = !DILocalVariable(name: "a", arg: 2, scope: !2975, file: !30, line: 1292, type: !116)
!2981 = !DILocalVariable(name: "b", arg: 3, scope: !2975, file: !30, line: 1292, type: !116)
!2982 = !DILocation(line: 0, scope: !2975)
!2983 = !DILocation(line: 1293, column: 19, scope: !2975, atomGroup: 1, atomRank: 2)
!2984 = !DILocation(line: 1293, column: 14, scope: !2975, atomGroup: 1, atomRank: 1)
!2985 = !DILocation(line: 1294, column: 19, scope: !2975)
!2986 = !DILocation(line: 1294, column: 19, scope: !2975, atomGroup: 2, atomRank: 2)
!2987 = !DILocation(line: 1294, column: 12, scope: !2975)
!2988 = !DILocation(line: 1294, column: 14, scope: !2975, atomGroup: 2, atomRank: 1)
!2989 = !DILocation(line: 1295, column: 19, scope: !2975)
!2990 = !DILocation(line: 1295, column: 19, scope: !2975, atomGroup: 3, atomRank: 2)
!2991 = !DILocation(line: 1295, column: 12, scope: !2975)
!2992 = !DILocation(line: 1295, column: 14, scope: !2975, atomGroup: 3, atomRank: 1)
!2993 = !DILocation(line: 1296, column: 12, scope: !2975)
!2994 = !DILocation(line: 1296, column: 14, scope: !2975, atomGroup: 4, atomRank: 1)
!2995 = !DILocation(line: 1297, column: 19, scope: !2975, atomGroup: 5, atomRank: 2)
!2996 = !DILocation(line: 1297, column: 10, scope: !2975)
!2997 = !DILocation(line: 1297, column: 14, scope: !2975, atomGroup: 5, atomRank: 1)
!2998 = !DILocation(line: 1298, column: 19, scope: !2975)
!2999 = !DILocation(line: 1298, column: 19, scope: !2975, atomGroup: 6, atomRank: 2)
!3000 = !DILocation(line: 1298, column: 12, scope: !2975)
!3001 = !DILocation(line: 1298, column: 14, scope: !2975, atomGroup: 6, atomRank: 1)
!3002 = !DILocation(line: 1299, column: 19, scope: !2975)
!3003 = !DILocation(line: 1299, column: 19, scope: !2975, atomGroup: 7, atomRank: 2)
!3004 = !DILocation(line: 1299, column: 12, scope: !2975)
!3005 = !DILocation(line: 1299, column: 14, scope: !2975, atomGroup: 7, atomRank: 1)
!3006 = !DILocation(line: 1300, column: 12, scope: !2975)
!3007 = !DILocation(line: 1300, column: 14, scope: !2975, atomGroup: 8, atomRank: 1)
!3008 = !DILocation(line: 1301, column: 1, scope: !2975, atomGroup: 9, atomRank: 1)
!3009 = distinct !DISubprogram(name: "ColSeg_Set", scope: !30, file: !30, line: 1304, type: !2976, scopeLine: 1304, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3010, keyInstructions: true)
!3010 = !{!3011, !3012, !3013}
!3011 = !DILocalVariable(name: "seg", arg: 1, scope: !3009, file: !30, line: 1304, type: !808)
!3012 = !DILocalVariable(name: "a", arg: 2, scope: !3009, file: !30, line: 1304, type: !116)
!3013 = !DILocalVariable(name: "b", arg: 3, scope: !3009, file: !30, line: 1304, type: !116)
!3014 = !DILocation(line: 0, scope: !3009)
!3015 = !DILocation(line: 1305, column: 19, scope: !3009, atomGroup: 1, atomRank: 2)
!3016 = !DILocation(line: 1305, column: 14, scope: !3009, atomGroup: 1, atomRank: 1)
!3017 = !DILocation(line: 1306, column: 19, scope: !3009)
!3018 = !DILocation(line: 1306, column: 19, scope: !3009, atomGroup: 2, atomRank: 2)
!3019 = !DILocation(line: 1306, column: 12, scope: !3009)
!3020 = !DILocation(line: 1306, column: 14, scope: !3009, atomGroup: 2, atomRank: 1)
!3021 = !DILocation(line: 1307, column: 19, scope: !3009)
!3022 = !DILocation(line: 1307, column: 19, scope: !3009, atomGroup: 3, atomRank: 2)
!3023 = !DILocation(line: 1307, column: 12, scope: !3009)
!3024 = !DILocation(line: 1307, column: 14, scope: !3009, atomGroup: 3, atomRank: 1)
!3025 = !DILocation(line: 1308, column: 12, scope: !3009)
!3026 = !DILocation(line: 1308, column: 14, scope: !3009, atomGroup: 4, atomRank: 1)
!3027 = !DILocation(line: 1309, column: 19, scope: !3009, atomGroup: 5, atomRank: 2)
!3028 = !DILocation(line: 1309, column: 10, scope: !3009)
!3029 = !DILocation(line: 1309, column: 14, scope: !3009, atomGroup: 5, atomRank: 1)
!3030 = !DILocation(line: 1310, column: 19, scope: !3009)
!3031 = !DILocation(line: 1310, column: 19, scope: !3009, atomGroup: 6, atomRank: 2)
!3032 = !DILocation(line: 1310, column: 12, scope: !3009)
!3033 = !DILocation(line: 1310, column: 14, scope: !3009, atomGroup: 6, atomRank: 1)
!3034 = !DILocation(line: 1311, column: 19, scope: !3009)
!3035 = !DILocation(line: 1311, column: 19, scope: !3009, atomGroup: 7, atomRank: 2)
!3036 = !DILocation(line: 1311, column: 12, scope: !3009)
!3037 = !DILocation(line: 1311, column: 14, scope: !3009, atomGroup: 7, atomRank: 1)
!3038 = !DILocation(line: 1312, column: 12, scope: !3009)
!3039 = !DILocation(line: 1312, column: 14, scope: !3009, atomGroup: 8, atomRank: 1)
!3040 = !DILocation(line: 1313, column: 1, scope: !3009, atomGroup: 9, atomRank: 1)
!3041 = distinct !DISubprogram(name: "ColSeg_GetMidpoint", scope: !30, file: !30, line: 1316, type: !3042, scopeLine: 1316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3044, keyInstructions: true)
!3042 = !DISubroutineType(types: !3043)
!3043 = !{null, !808, !116}
!3044 = !{!3045, !3046}
!3045 = !DILocalVariable(name: "seg", arg: 1, scope: !3041, file: !30, line: 1316, type: !808)
!3046 = !DILocalVariable(name: "out", arg: 2, scope: !3041, file: !30, line: 1316, type: !116)
!3047 = !DILocation(line: 0, scope: !3041)
!3048 = !DILocation(line: 1317, column: 5, scope: !3041)
!3049 = !DILocation(line: 1318, column: 30, scope: !3041)
!3050 = !DILocation(line: 1318, column: 5, scope: !3041)
!3051 = !DILocation(line: 1319, column: 5, scope: !3041)
!3052 = !DILocation(line: 1320, column: 10, scope: !3041)
!3053 = !DILocation(line: 1320, column: 12, scope: !3041, atomGroup: 1, atomRank: 1)
!3054 = !DILocation(line: 1321, column: 1, scope: !3041, atomGroup: 2, atomRank: 1)
!3055 = distinct !DISubprogram(name: "ColSphere_Set", scope: !30, file: !30, line: 1324, type: !3056, scopeLine: 1324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3058, keyInstructions: true)
!3056 = !DISubroutineType(types: !3057)
!3057 = !{null, !638, !116, !9}
!3058 = !{!3059, !3060, !3061}
!3059 = !DILocalVariable(name: "sph", arg: 1, scope: !3055, file: !30, line: 1324, type: !638)
!3060 = !DILocalVariable(name: "pos", arg: 2, scope: !3055, file: !30, line: 1324, type: !116)
!3061 = !DILocalVariable(name: "radius", arg: 3, scope: !3055, file: !30, line: 1324, type: !9)
!3062 = !DILocation(line: 0, scope: !3055)
!3063 = !DILocation(line: 1325, column: 23, scope: !3055, atomGroup: 1, atomRank: 2)
!3064 = !DILocation(line: 1325, column: 16, scope: !3055, atomGroup: 1, atomRank: 1)
!3065 = !DILocation(line: 1326, column: 23, scope: !3055)
!3066 = !DILocation(line: 1326, column: 23, scope: !3055, atomGroup: 2, atomRank: 2)
!3067 = !DILocation(line: 1326, column: 14, scope: !3055)
!3068 = !DILocation(line: 1326, column: 16, scope: !3055, atomGroup: 2, atomRank: 1)
!3069 = !DILocation(line: 1327, column: 23, scope: !3055)
!3070 = !DILocation(line: 1327, column: 23, scope: !3055, atomGroup: 3, atomRank: 2)
!3071 = !DILocation(line: 1327, column: 14, scope: !3055)
!3072 = !DILocation(line: 1327, column: 16, scope: !3055, atomGroup: 3, atomRank: 1)
!3073 = !DILocation(line: 1328, column: 14, scope: !3055)
!3074 = !DILocation(line: 1328, column: 16, scope: !3055, atomGroup: 4, atomRank: 1)
!3075 = !DILocation(line: 1329, column: 10, scope: !3055)
!3076 = !DILocation(line: 1329, column: 17, scope: !3055, atomGroup: 5, atomRank: 1)
!3077 = !DILocation(line: 1330, column: 28, scope: !3055, atomGroup: 6, atomRank: 2)
!3078 = !DILocation(line: 1330, column: 10, scope: !3055)
!3079 = !DILocation(line: 1330, column: 19, scope: !3055, atomGroup: 6, atomRank: 1)
!3080 = !DILocation(line: 1331, column: 1, scope: !3055, atomGroup: 7, atomRank: 1)
!3081 = distinct !DISubprogram(name: "ColTri_Set", scope: !30, file: !30, line: 1334, type: !3082, scopeLine: 1334, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3084, keyInstructions: true)
!3082 = !DISubroutineType(types: !3083)
!3083 = !{null, !109, !116, !116, !116, !116}
!3084 = !{!3085, !3086, !3087, !3088, !3089}
!3085 = !DILocalVariable(name: "tri", arg: 1, scope: !3081, file: !30, line: 1334, type: !109)
!3086 = !DILocalVariable(name: "a", arg: 2, scope: !3081, file: !30, line: 1334, type: !116)
!3087 = !DILocalVariable(name: "b", arg: 3, scope: !3081, file: !30, line: 1334, type: !116)
!3088 = !DILocalVariable(name: "c", arg: 4, scope: !3081, file: !30, line: 1334, type: !116)
!3089 = !DILocalVariable(name: "nrm", arg: 5, scope: !3081, file: !30, line: 1334, type: !116)
!3090 = !DILocation(line: 0, scope: !3081)
!3091 = !DILocation(line: 1335, column: 5, scope: !3081)
!3092 = !DILocation(line: 1336, column: 16, scope: !3081)
!3093 = !DILocation(line: 1336, column: 5, scope: !3081)
!3094 = !DILocation(line: 1337, column: 16, scope: !3081)
!3095 = !DILocation(line: 1337, column: 5, scope: !3081)
!3096 = !DILocation(line: 1338, column: 21, scope: !3081)
!3097 = !DILocation(line: 1338, column: 5, scope: !3081)
!3098 = !DILocation(line: 1339, column: 1, scope: !3081, atomGroup: 1, atomRank: 1)
