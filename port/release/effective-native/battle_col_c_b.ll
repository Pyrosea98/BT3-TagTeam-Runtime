; ModuleID = '/src/src/battle/col_c_b.c'
source_filename = "/src/src/battle/col_c_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.FontTagDef = type { i32, i16, i32, i32 }
%struct.FontIconDef = type { i8, i8, i8, i8, i16, [6 x i8] }
%struct.FontTex = type { i32, i32, [24 x i8], i32, i32, [8 x i8], i64, i32, i32 }

@gFontIconRes = external global i32, align 4
@gFontIconFrame = external local_unnamed_addr global i32, align 4
@gFontIconTables = external local_unnamed_addr global [4 x i32], align 16
@gFontIconUploaded = external local_unnamed_addr global i32, align 4
@gFontTags = external global [4 x %struct.FontTagDef], align 16
@D_002C6428 = external local_unnamed_addr global [0 x i16], align 2
@gCommonRes = external local_unnamed_addr global i32, align 4
@gFontIconPadType = external global i32, align 4
@D_002C6838 = external global [0 x %struct.FontIconDef], align 2
@gFontIconTick = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @FontIcon_Stub23C310() local_unnamed_addr #0 !dbg !113 {
  ret i32 1, !dbg !117
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @FontIcon_Stub23C318() local_unnamed_addr #0 !dbg !118 {
  ret void, !dbg !121
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @FontIcon_Stub23C320() local_unnamed_addr #0 !dbg !122 {
  ret void, !dbg !123
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FontIcon_Upload(i32 noundef %0) local_unnamed_addr #1 !dbg !124 {
    #dbg_value(i32 %0, !128, !DIExpression(), !129)
  %2 = load ptr addrspace(271), ptr @gFontIconRes, align 4, !dbg !130
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !130
  %4 = add nsw i32 %0, 64, !dbg !131
  tail call void @TexFile_UploadAll(ptr noundef %3, i32 noundef %4, i32 noundef %0) #16, !dbg !132
  ret void, !dbg !133
}

; Function Attrs: noimplicitfloat
declare !dbg !134 dso_local void @TexFile_UploadAll(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @FontIcon_IsOnScreen(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !138 {
    #dbg_value(i32 %0, !142, !DIExpression(), !147)
    #dbg_value(i32 %1, !143, !DIExpression(), !147)
    #dbg_value(i32 %2, !144, !DIExpression(), !147)
    #dbg_value(i32 %3, !145, !DIExpression(), !147)
    #dbg_value(i32 0, !146, !DIExpression(), !147)
  %5 = icmp sgt i32 %0, 0, !dbg !148
  %6 = icmp slt i32 %2, 4096
  %7 = and i1 %5, %6, !dbg !150
  %8 = icmp sgt i32 %1, 0
  %9 = and i1 %8, %7, !dbg !150
  %10 = icmp slt i32 %3, 4096
  %11 = and i1 %10, %9, !dbg !150
  %12 = zext i1 %11 to i32, !dbg !150
    #dbg_value(i32 %12, !146, !DIExpression(), !147)
  ret i32 %12, !dbg !151
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FontIcon_PutSprite(ptr noundef captures(none) %0, ptr readnone captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, float noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #4 !dbg !152 {
    #dbg_value(ptr %0, !171, !DIExpression(), !196)
    #dbg_value(ptr poison, !172, !DIExpression(), !196)
    #dbg_value(ptr %2, !173, !DIExpression(), !196)
    #dbg_value(i32 %3, !174, !DIExpression(), !196)
    #dbg_value(i32 %4, !175, !DIExpression(), !196)
    #dbg_value(i32 %5, !176, !DIExpression(), !196)
    #dbg_value(float %6, !177, !DIExpression(), !196)
    #dbg_value(i32 %7, !178, !DIExpression(), !196)
    #dbg_value(i32 %8, !179, !DIExpression(), !196)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i8 poison), !180, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !196)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !197
  %11 = load i8, ptr %10, align 1, !dbg !198
    #dbg_value(i8 %11, !181, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !196)
    #dbg_value(i64 poison, !182, !DIExpression(), !196)
  %12 = uitofp i8 %11 to float, !dbg !199
  %13 = fmul float %6, %12, !dbg !200
  %14 = fptosi float %13 to i32, !dbg !201
    #dbg_value(i32 %14, !186, !DIExpression(), !196)
    #dbg_value(i32 poison, !187, !DIExpression(), !196)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !184, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_plus_uconst, 64, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !185, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i64 poison, i32 poison, i32 poison), !182, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_plus, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 37, DW_OP_shl, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i32 poison, i64 poison, i32 poison, i32 poison, i32 poison), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 4, DW_OP_plus, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 37, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_plus, DW_OP_plus_uconst, 64, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(i32 %4, !188, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !196)
    #dbg_value(i32 %5, !189, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !196)
  %15 = add nsw i32 %4, %14, !dbg !202
    #dbg_value(i32 %15, !190, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !196)
  %16 = add nsw i32 %5, %14, !dbg !203
    #dbg_value(i32 %16, !191, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !196)
    #dbg_value(i32 %4, !142, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !204)
    #dbg_value(i32 %5, !143, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !204)
    #dbg_value(i32 %15, !144, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !204)
    #dbg_value(i32 %16, !145, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !204)
    #dbg_value(i32 0, !146, !DIExpression(), !204)
  %17 = icmp slt i32 %4, -1791, !dbg !207
  %18 = icmp sgt i32 %15, 2303
  %19 = or i1 %17, %18
  %20 = icmp slt i32 %5, -1823
  %21 = or i1 %20, %19
  %22 = icmp sgt i32 %16, 2271
  %23 = or i1 %22, %21, !dbg !208
    #dbg_value(i1 %23, !146, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !204)
  br i1 %23, label %104, label %24, !dbg !209

24:                                               ; preds = %9
  %25 = add nsw i32 %16, 1824, !dbg !210
    #dbg_value(i32 %25, !191, !DIExpression(), !196)
    #dbg_value(i32 %25, !145, !DIExpression(), !204)
  %26 = add nsw i32 %5, 1824, !dbg !211
    #dbg_value(i32 %26, !189, !DIExpression(), !196)
    #dbg_value(i32 %26, !143, !DIExpression(), !204)
  %27 = add nsw i32 %15, 1792, !dbg !212
    #dbg_value(i32 %27, !190, !DIExpression(), !196)
    #dbg_value(i32 %27, !144, !DIExpression(), !204)
  %28 = add nsw i32 %4, 1792, !dbg !213
    #dbg_value(i32 %28, !188, !DIExpression(), !196)
    #dbg_value(i32 %28, !142, !DIExpression(), !204)
  %29 = load ptr addrspace(271), ptr @gFontIconRes, align 4, !dbg !214
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !215
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !215
  %32 = load i8, ptr %2, align 2, !dbg !216
    #dbg_value(!DIArgList(ptr addrspace(271) %31, i8 %32), !180, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !196)
  %33 = zext i8 %32 to i32, !dbg !217
    #dbg_value(!DIArgList(ptr addrspace(271) %31, i32 %33), !180, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 64, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !196)
  %34 = getelementptr inbounds nuw %struct.FontTex, ptr addrspace(271) %31, i32 %33, !dbg !217
    #dbg_value(ptr addrspace(271) %34, !180, !DIExpression(), !196)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 36, !dbg !218
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !218
    #dbg_value(!DIArgList(i32 %36, i32 %8), !185, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !196)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 32, !dbg !219
  %38 = load i32, ptr addrspace(271) %37, align 8, !dbg !219
    #dbg_value(!DIArgList(i32 %38, i32 %8), !184, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_plus_uconst, 64, DW_OP_stack_value), !196)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 48, !dbg !220
  %40 = load i64, ptr addrspace(271) %39, align 8, !dbg !221
    #dbg_value(!DIArgList(i32 %36, i64 %40, i32 %38, i32 %8, i32 %8), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 4, DW_OP_plus, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 37, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_plus, DW_OP_plus_uconst, 64, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i64 %40, i32 %36, i32 %8), !182, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_plus, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 37, DW_OP_shl, DW_OP_or, DW_OP_stack_value), !196)
  %41 = add nsw i32 %36, %8, !dbg !222
    #dbg_value(!DIArgList(i32 %41, i64 %40, i32 %38, i32 %8), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 37, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_plus, DW_OP_plus_uconst, 64, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i64 %40, i32 %41), !182, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 37, DW_OP_shl, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(i32 %41, !185, !DIExpression(), !196)
  %42 = zext i32 %41 to i64, !dbg !223
    #dbg_value(!DIArgList(i64 %42, i64 %40, i32 %38, i32 %8), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 37, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_plus, DW_OP_plus_uconst, 64, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i64 %40, i64 %42), !182, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 37, DW_OP_shl, DW_OP_or, DW_OP_stack_value), !196)
  %43 = shl i64 %42, 37, !dbg !224
    #dbg_value(!DIArgList(i64 %43, i64 %40, i32 %38, i32 %8), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_plus, DW_OP_plus_uconst, 64, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i64 %40, i64 %43), !182, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(i32 poison, !184, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i64 poison, i64 poison, i32 poison), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_plus_uconst, 64, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
  %44 = add i32 %8, 64, !dbg !225
  %45 = add i32 %44, %38, !dbg !226
    #dbg_value(i32 %45, !184, !DIExpression(), !196)
    #dbg_value(!DIArgList(i64 %43, i64 %40, i32 %45), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
  %46 = sext i32 %45 to i64, !dbg !227
    #dbg_value(!DIArgList(i64 %43, i64 %40, i64 %46), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(!DIArgList(i64 poison, i64 poison), !183, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
    #dbg_value(i64 poison, !183, !DIExpression(DW_OP_constu, 17179869184, DW_OP_or, DW_OP_stack_value), !196)
  %47 = or i64 %43, %46, !dbg !228
  %48 = or i64 %47, %40, !dbg !228
  %49 = or i64 %48, 17179869184, !dbg !228
    #dbg_value(i64 %49, !183, !DIExpression(), !196)
  %50 = trunc i64 %40 to i32, !dbg !229
  %51 = lshr i32 %50, 26, !dbg !229
  %52 = and i32 %51, 15, !dbg !229
  %53 = shl nuw nsw i32 1, %52, !dbg !229
  %54 = zext i8 %11 to i32, !dbg !230
    #dbg_value(i32 %54, !181, !DIExpression(), !196)
  %55 = trunc nuw i32 %53 to i16, !dbg !231
  %56 = zext i8 %11 to i16, !dbg !231
  %57 = udiv i16 %55, %56, !dbg !231
  %58 = zext i16 %57 to i32, !dbg !231
    #dbg_value(i32 %58, !187, !DIExpression(), !196)
  %59 = srem i32 %3, %58, !dbg !232
  %60 = mul nsw i32 %59, %54, !dbg !234
    #dbg_value(i32 %60, !192, !DIExpression(), !196)
  %61 = sdiv i32 %3, %58, !dbg !235
  %62 = mul nsw i32 %61, %54, !dbg !236
    #dbg_value(i32 %62, !193, !DIExpression(), !196)
  %63 = add nsw i32 %59, 1, !dbg !237
  %64 = mul nsw i32 %63, %54, !dbg !238
    #dbg_value(i32 %64, !194, !DIExpression(), !196)
  %65 = add nsw i32 %61, 1, !dbg !239
  %66 = mul nsw i32 %65, %54, !dbg !240
    #dbg_value(i32 %66, !195, !DIExpression(), !196)
  %67 = load ptr addrspace(271), ptr %0, align 4, !dbg !241
  store i64 %49, ptr addrspace(271) %67, align 8, !dbg !242
  %68 = zext i32 %7 to i64, !dbg !243
  %69 = or disjoint i64 %68, 4575657221408423936, !dbg !244
  %70 = load ptr addrspace(271), ptr %0, align 4, !dbg !245
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8, !dbg !246
  store i64 %69, ptr addrspace(271) %71, align 8, !dbg !247
  %72 = load ptr addrspace(271), ptr %0, align 4, !dbg !248
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 16, !dbg !249
  store ptr addrspace(271) %73, ptr %0, align 4, !dbg !250
  %74 = sext i32 %60 to i64, !dbg !251
  %75 = shl nsw i64 %74, 4, !dbg !252
  %76 = sext i32 %62 to i64, !dbg !253
  %77 = shl nsw i64 %76, 20, !dbg !254
  %78 = or i64 %77, %75, !dbg !255
  store i64 %78, ptr addrspace(271) %73, align 8, !dbg !256
  %79 = zext nneg i32 %28 to i64, !dbg !257
  %80 = shl nuw nsw i64 %79, 4, !dbg !258
  %81 = zext nneg i32 %26 to i64, !dbg !259
  %82 = shl nuw nsw i64 %81, 20, !dbg !260
  %83 = or i64 %80, %82, !dbg !261
  %84 = or i64 %83, -68719476736, !dbg !261
  %85 = load ptr addrspace(271), ptr %0, align 4, !dbg !262
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 8, !dbg !263
  store i64 %84, ptr addrspace(271) %86, align 8, !dbg !264
  %87 = load ptr addrspace(271), ptr %0, align 4, !dbg !265
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 16, !dbg !266
  store ptr addrspace(271) %88, ptr %0, align 4, !dbg !267
  %89 = sext i32 %64 to i64, !dbg !268
  %90 = shl nsw i64 %89, 4, !dbg !269
  %91 = sext i32 %66 to i64, !dbg !270
  %92 = shl nsw i64 %91, 20, !dbg !271
  %93 = or i64 %92, %90, !dbg !272
  store i64 %93, ptr addrspace(271) %88, align 8, !dbg !273
  %94 = sext i32 %27 to i64, !dbg !274
  %95 = shl nsw i64 %94, 4, !dbg !275
  %96 = sext i32 %25 to i64, !dbg !276
  %97 = shl nsw i64 %96, 20, !dbg !277
  %98 = or i64 %97, %95, !dbg !278
  %99 = or i64 %98, -68719476736, !dbg !278
  %100 = load ptr addrspace(271), ptr %0, align 4, !dbg !279
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 8, !dbg !280
  store i64 %99, ptr addrspace(271) %101, align 8, !dbg !281
  %102 = load ptr addrspace(271), ptr %0, align 4, !dbg !282
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !283
  store ptr addrspace(271) %103, ptr %0, align 4, !dbg !284
  br label %104, !dbg !285

104:                                              ; preds = %24, %9
  ret void, !dbg !286
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @FontIcon_GetAnimLength(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !287 {
    #dbg_value(ptr %0, !308, !DIExpression(), !311)
    #dbg_value(i32 0, !309, !DIExpression(), !311)
    #dbg_value(i32 0, !310, !DIExpression(), !311)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load ptr addrspace(271), ptr %2, align 4
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4
  %5 = load i16, ptr addrspace(271) %4, align 2
  %6 = zext i16 %5 to i32
  %7 = icmp eq i16 %5, 0, !dbg !312
  br i1 %7, label %77, label %8, !dbg !314

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 6
  %10 = and i32 %6, 7, !dbg !315
  %11 = icmp ult i16 %5, 8, !dbg !315
  br i1 %11, label %62, label %12, !dbg !315

12:                                               ; preds = %8
  %13 = and i32 %6, 65528, !dbg !314
  br label %14, !dbg !314

14:                                               ; preds = %14, %12
  %15 = phi i32 [ 0, %12 ], [ %57, %14 ]
  %16 = phi i32 [ 0, %12 ], [ %56, %14 ]
  %17 = phi i32 [ 0, %12 ], [ %58, %14 ]
    #dbg_value(i32 %15, !310, !DIExpression(), !311)
    #dbg_value(i32 %16, !309, !DIExpression(), !311)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %15, !dbg !316
  %19 = load i8, ptr addrspace(271) %18, align 1, !dbg !316
  %20 = sext i8 %19 to i32, !dbg !316
  %21 = add nsw i32 %16, %20, !dbg !318
    #dbg_value(i32 %21, !309, !DIExpression(), !311)
    #dbg_value(i32 %15, !310, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !311)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %15, !dbg !316
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1, !dbg !316
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !316
  %25 = sext i8 %24 to i32, !dbg !316
  %26 = add nsw i32 %21, %25, !dbg !319
    #dbg_value(i32 %26, !309, !DIExpression(), !311)
    #dbg_value(i32 %15, !310, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !311)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %15, !dbg !316
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 2, !dbg !316
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !316
  %30 = sext i8 %29 to i32, !dbg !316
  %31 = add nsw i32 %26, %30, !dbg !320
    #dbg_value(i32 %31, !309, !DIExpression(), !311)
    #dbg_value(i32 %15, !310, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !311)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %15, !dbg !316
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 3, !dbg !316
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !316
  %35 = sext i8 %34 to i32, !dbg !316
  %36 = add nsw i32 %31, %35, !dbg !321
    #dbg_value(i32 %36, !309, !DIExpression(), !311)
    #dbg_value(i32 %15, !310, !DIExpression(DW_OP_constu, 4, DW_OP_or, DW_OP_stack_value), !311)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %15, !dbg !316
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !316
  %39 = load i8, ptr addrspace(271) %38, align 1, !dbg !316
  %40 = sext i8 %39 to i32, !dbg !316
  %41 = add nsw i32 %36, %40, !dbg !322
    #dbg_value(i32 %41, !309, !DIExpression(), !311)
    #dbg_value(i32 %15, !310, !DIExpression(DW_OP_constu, 5, DW_OP_or, DW_OP_stack_value), !311)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %15, !dbg !316
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 5, !dbg !316
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !316
  %45 = sext i8 %44 to i32, !dbg !316
  %46 = add nsw i32 %41, %45, !dbg !323
    #dbg_value(i32 %46, !309, !DIExpression(), !311)
    #dbg_value(i32 %15, !310, !DIExpression(DW_OP_constu, 6, DW_OP_or, DW_OP_stack_value), !311)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %15, !dbg !316
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 6, !dbg !316
  %49 = load i8, ptr addrspace(271) %48, align 1, !dbg !316
  %50 = sext i8 %49 to i32, !dbg !316
  %51 = add nsw i32 %46, %50, !dbg !324
    #dbg_value(i32 %51, !309, !DIExpression(), !311)
    #dbg_value(i32 %15, !310, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !311)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %15, !dbg !316
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 7, !dbg !316
  %54 = load i8, ptr addrspace(271) %53, align 1, !dbg !316
  %55 = sext i8 %54 to i32, !dbg !316
  %56 = add nsw i32 %51, %55, !dbg !325
    #dbg_value(i32 %56, !309, !DIExpression(), !311)
  %57 = add nuw nsw i32 %15, 8, !dbg !326
    #dbg_value(i32 %57, !310, !DIExpression(), !311)
  %58 = add i32 %17, 8, !dbg !327
  %59 = icmp eq i32 %58, %13, !dbg !327
  br i1 %59, label %60, label %14, !dbg !327, !llvm.loop !328

60:                                               ; preds = %14
  %61 = icmp eq i32 %10, 0, !dbg !315
  br i1 %61, label %77, label %62, !dbg !315

62:                                               ; preds = %60, %8
  %63 = phi i32 [ 0, %8 ], [ %57, %60 ]
  %64 = phi i32 [ 0, %8 ], [ %56, %60 ]
  %65 = icmp ne i32 %10, 0, !dbg !330
  tail call void @llvm.assume(i1 %65), !dbg !330
  br label %66, !dbg !330

66:                                               ; preds = %66, %62
  %67 = phi i32 [ %63, %62 ], [ %74, %66 ]
  %68 = phi i32 [ %64, %62 ], [ %73, %66 ]
  %69 = phi i32 [ 0, %62 ], [ %75, %66 ]
    #dbg_value(i32 %67, !310, !DIExpression(), !311)
    #dbg_value(i32 %68, !309, !DIExpression(), !311)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 %67, !dbg !316
  %71 = load i8, ptr addrspace(271) %70, align 1, !dbg !316
  %72 = sext i8 %71 to i32, !dbg !316
  %73 = add nsw i32 %68, %72, !dbg !331
    #dbg_value(i32 %73, !309, !DIExpression(), !311)
  %74 = add nuw nsw i32 %67, 1, !dbg !332
    #dbg_value(i32 %74, !310, !DIExpression(), !311)
  %75 = add i32 %69, 1, !dbg !333
  %76 = icmp eq i32 %75, %10, !dbg !333
  br i1 %76, label %77, label %66, !dbg !333, !llvm.loop !334

77:                                               ; preds = %60, %66, %1
  %78 = phi i32 [ 0, %1 ], [ %56, %60 ], [ %73, %66 ], !dbg !311
  ret i32 %78, !dbg !336
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @FontIcon_GetTotalLength(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !337 {
    #dbg_value(i32 %1, !343, !DIExpression(), !347)
    #dbg_value(ptr %0, !342, !DIExpression(), !347)
    #dbg_value(i32 0, !344, !DIExpression(), !347)
  %3 = load i16, ptr %0, align 2, !dbg !348
  %4 = icmp eq i16 %3, 0, !dbg !351
  br i1 %4, label %139, label %5, !dbg !352

5:                                                ; preds = %2
  %6 = sext i32 %1 to i64, !dbg !353
  %7 = getelementptr inbounds ptr addrspace(271), ptr @gFontIconTables, i64 %6, !dbg !353
  %8 = load ptr addrspace(271), ptr %7, align 4
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4
  %10 = icmp eq ptr addrspace(271) %9, null
  br label %11, !dbg !352

11:                                               ; preds = %5, %129
  %12 = phi ptr [ %0, %5 ], [ %136, %129 ]
  %13 = phi i32 [ 0, %5 ], [ %131, %129 ]
    #dbg_value(ptr %12, !342, !DIExpression(), !347)
    #dbg_value(i32 %13, !344, !DIExpression(), !347)
    #dbg_value(ptr %12, !358, !DIExpression(), !364)
    #dbg_value(i32 %1, !359, !DIExpression(), !364)
    #dbg_value(ptr addrspace(271) %8, !360, !DIExpression(), !364)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !364)
  br i1 %10, label %139, label %14, !dbg !365

14:                                               ; preds = %11, %45
  %15 = phi ptr addrspace(271) [ %48, %45 ], [ %9, %11 ]
  %16 = phi ptr addrspace(271) [ %47, %45 ], [ %8, %11 ]
  %17 = phi ptr addrspace(271) [ %46, %45 ], [ null, %11 ]
    #dbg_value(ptr addrspace(271) %16, !360, !DIExpression(), !364)
    #dbg_value(ptr addrspace(271) %17, !361, !DIExpression(), !364)
    #dbg_value(ptr addrspace(271) %15, !362, !DIExpression(), !364)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !366
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !366
    #dbg_value(ptr %12, !369, !DIExpression(), !378)
    #dbg_value(ptr poison, !374, !DIExpression(), !378)
    #dbg_value(i32 %19, !375, !DIExpression(), !378)
    #dbg_value(i32 1, !376, !DIExpression(), !378)
    #dbg_value(i32 0, !377, !DIExpression(), !378)
  %20 = icmp sgt i32 %19, 0, !dbg !380
  br i1 %20, label %21, label %37, !dbg !382

21:                                               ; preds = %14
  %22 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !383
    #dbg_value(ptr %22, !374, !DIExpression(), !378)
  br label %23, !dbg !384

23:                                               ; preds = %32, %21
  %24 = phi i32 [ %35, %32 ], [ 0, %21 ]
  %25 = phi ptr [ %34, %32 ], [ %12, %21 ]
  %26 = phi ptr [ %33, %32 ], [ %22, %21 ]
    #dbg_value(i32 %24, !377, !DIExpression(), !378)
    #dbg_value(ptr %25, !369, !DIExpression(), !378)
    #dbg_value(ptr %26, !374, !DIExpression(), !378)
  %27 = load i16, ptr %25, align 2, !dbg !385
  %28 = icmp eq i16 %27, 0, !dbg !388
  br i1 %28, label %45, label %29, !dbg !389

29:                                               ; preds = %23
    #dbg_value(ptr %25, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !378)
    #dbg_value(ptr %26, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !378)
  %30 = load i16, ptr %26, align 2, !dbg !390
  %31 = icmp eq i16 %27, %30, !dbg !391
  br i1 %31, label %32, label %45, !dbg !392

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 2, !dbg !393
    #dbg_value(ptr %33, !374, !DIExpression(), !378)
  %34 = getelementptr inbounds nuw i8, ptr %25, i64 2, !dbg !394
    #dbg_value(ptr %34, !369, !DIExpression(), !378)
  %35 = add nuw nsw i32 %24, 1, !dbg !395
    #dbg_value(i32 %35, !377, !DIExpression(), !378)
  %36 = icmp eq i32 %35, %19, !dbg !396
  br i1 %36, label %37, label %23, !dbg !397, !llvm.loop !398

37:                                               ; preds = %32, %14
    #dbg_value(i32 1, !376, !DIExpression(), !378)
  %38 = icmp eq ptr addrspace(271) %17, null, !dbg !400
  br i1 %38, label %44, label %39, !dbg !403

39:                                               ; preds = %37
  %40 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !404
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !405
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !405
  %43 = icmp slt i32 %42, %19, !dbg !406
  br i1 %43, label %44, label %45, !dbg !407

44:                                               ; preds = %39, %37
    #dbg_value(ptr addrspace(271) %16, !361, !DIExpression(), !364)
  br label %45, !dbg !408

45:                                               ; preds = %29, %23, %44, %39
  %46 = phi ptr addrspace(271) [ %16, %44 ], [ %17, %39 ], [ %17, %23 ], [ %17, %29 ], !dbg !364
    #dbg_value(ptr addrspace(271) %46, !361, !DIExpression(), !364)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !410
    #dbg_value(ptr addrspace(271) %47, !360, !DIExpression(), !364)
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !411
  %49 = icmp eq ptr addrspace(271) %48, null, !dbg !412
  br i1 %49, label %50, label %14, !dbg !413, !llvm.loop !414

50:                                               ; preds = %45
    #dbg_value(ptr addrspace(271) %46, !345, !DIExpression(), !347)
  %51 = icmp eq ptr addrspace(271) %46, null, !dbg !417
  br i1 %51, label %139, label %52, !dbg !419

52:                                               ; preds = %50
  %53 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !420
    #dbg_value(ptr %53, !308, !DIExpression(), !421)
    #dbg_value(i32 0, !309, !DIExpression(), !421)
    #dbg_value(i32 0, !310, !DIExpression(), !421)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 4
  %55 = load ptr addrspace(271), ptr %54, align 4
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4
  %57 = load i16, ptr addrspace(271) %56, align 2
  %58 = zext i16 %57 to i32
  %59 = icmp eq i16 %57, 0, !dbg !423
  br i1 %59, label %129, label %60, !dbg !424

60:                                               ; preds = %52
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 6
  %62 = and i32 %58, 7, !dbg !425
  %63 = icmp ult i16 %57, 8, !dbg !425
  br i1 %63, label %114, label %64, !dbg !425

64:                                               ; preds = %60
  %65 = and i32 %58, 65528, !dbg !424
  br label %66, !dbg !424

66:                                               ; preds = %66, %64
  %67 = phi i32 [ 0, %64 ], [ %109, %66 ]
  %68 = phi i32 [ 0, %64 ], [ %108, %66 ]
  %69 = phi i32 [ 0, %64 ], [ %110, %66 ]
    #dbg_value(i32 %67, !310, !DIExpression(), !421)
    #dbg_value(i32 %68, !309, !DIExpression(), !421)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %67, !dbg !426
  %71 = load i8, ptr addrspace(271) %70, align 1, !dbg !426
  %72 = sext i8 %71 to i32, !dbg !426
  %73 = add nsw i32 %68, %72, !dbg !427
    #dbg_value(i32 %73, !309, !DIExpression(), !421)
    #dbg_value(i32 %67, !310, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !421)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %67, !dbg !426
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1, !dbg !426
  %76 = load i8, ptr addrspace(271) %75, align 1, !dbg !426
  %77 = sext i8 %76 to i32, !dbg !426
  %78 = add nsw i32 %73, %77, !dbg !428
    #dbg_value(i32 %78, !309, !DIExpression(), !421)
    #dbg_value(i32 %67, !310, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !421)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %67, !dbg !426
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 2, !dbg !426
  %81 = load i8, ptr addrspace(271) %80, align 1, !dbg !426
  %82 = sext i8 %81 to i32, !dbg !426
  %83 = add nsw i32 %78, %82, !dbg !429
    #dbg_value(i32 %83, !309, !DIExpression(), !421)
    #dbg_value(i32 %67, !310, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !421)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %67, !dbg !426
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 3, !dbg !426
  %86 = load i8, ptr addrspace(271) %85, align 1, !dbg !426
  %87 = sext i8 %86 to i32, !dbg !426
  %88 = add nsw i32 %83, %87, !dbg !430
    #dbg_value(i32 %88, !309, !DIExpression(), !421)
    #dbg_value(i32 %67, !310, !DIExpression(DW_OP_constu, 4, DW_OP_or, DW_OP_stack_value), !421)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %67, !dbg !426
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !426
  %91 = load i8, ptr addrspace(271) %90, align 1, !dbg !426
  %92 = sext i8 %91 to i32, !dbg !426
  %93 = add nsw i32 %88, %92, !dbg !431
    #dbg_value(i32 %93, !309, !DIExpression(), !421)
    #dbg_value(i32 %67, !310, !DIExpression(DW_OP_constu, 5, DW_OP_or, DW_OP_stack_value), !421)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %67, !dbg !426
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 5, !dbg !426
  %96 = load i8, ptr addrspace(271) %95, align 1, !dbg !426
  %97 = sext i8 %96 to i32, !dbg !426
  %98 = add nsw i32 %93, %97, !dbg !432
    #dbg_value(i32 %98, !309, !DIExpression(), !421)
    #dbg_value(i32 %67, !310, !DIExpression(DW_OP_constu, 6, DW_OP_or, DW_OP_stack_value), !421)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %67, !dbg !426
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 6, !dbg !426
  %101 = load i8, ptr addrspace(271) %100, align 1, !dbg !426
  %102 = sext i8 %101 to i32, !dbg !426
  %103 = add nsw i32 %98, %102, !dbg !433
    #dbg_value(i32 %103, !309, !DIExpression(), !421)
    #dbg_value(i32 %67, !310, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !421)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %67, !dbg !426
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 7, !dbg !426
  %106 = load i8, ptr addrspace(271) %105, align 1, !dbg !426
  %107 = sext i8 %106 to i32, !dbg !426
  %108 = add nsw i32 %103, %107, !dbg !434
    #dbg_value(i32 %108, !309, !DIExpression(), !421)
  %109 = add nuw nsw i32 %67, 8, !dbg !435
    #dbg_value(i32 %109, !310, !DIExpression(), !421)
  %110 = add i32 %69, 8, !dbg !436
  %111 = icmp eq i32 %110, %65, !dbg !436
  br i1 %111, label %112, label %66, !dbg !436, !llvm.loop !437

112:                                              ; preds = %66
  %113 = icmp eq i32 %62, 0, !dbg !425
  br i1 %113, label %129, label %114, !dbg !425

114:                                              ; preds = %112, %60
  %115 = phi i32 [ 0, %60 ], [ %109, %112 ]
  %116 = phi i32 [ 0, %60 ], [ %108, %112 ]
  %117 = icmp ne i32 %62, 0, !dbg !439
  tail call void @llvm.assume(i1 %117), !dbg !439
  br label %118, !dbg !439

118:                                              ; preds = %118, %114
  %119 = phi i32 [ %115, %114 ], [ %126, %118 ]
  %120 = phi i32 [ %116, %114 ], [ %125, %118 ]
  %121 = phi i32 [ 0, %114 ], [ %127, %118 ]
    #dbg_value(i32 %119, !310, !DIExpression(), !421)
    #dbg_value(i32 %120, !309, !DIExpression(), !421)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 %119, !dbg !426
  %123 = load i8, ptr addrspace(271) %122, align 1, !dbg !426
  %124 = sext i8 %123 to i32, !dbg !426
  %125 = add nsw i32 %120, %124, !dbg !440
    #dbg_value(i32 %125, !309, !DIExpression(), !421)
  %126 = add nuw nsw i32 %119, 1, !dbg !441
    #dbg_value(i32 %126, !310, !DIExpression(), !421)
  %127 = add i32 %121, 1, !dbg !442
  %128 = icmp eq i32 %127, %62, !dbg !442
  br i1 %128, label %129, label %118, !dbg !442, !llvm.loop !443

129:                                              ; preds = %112, %118, %52
  %130 = phi i32 [ 0, %52 ], [ %108, %112 ], [ %125, %118 ], !dbg !421
  %131 = add nsw i32 %130, %13, !dbg !444
    #dbg_value(i32 %131, !344, !DIExpression(), !347)
  %132 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !445
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 8, !dbg !446
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !446
  %135 = sext i32 %134 to i64, !dbg !447
  %136 = getelementptr inbounds i16, ptr %12, i64 %135, !dbg !448
    #dbg_value(ptr %136, !342, !DIExpression(), !347)
  %137 = load i16, ptr %136, align 2, !dbg !348
  %138 = icmp eq i16 %137, 0, !dbg !449
  br i1 %138, label %139, label %11, !dbg !450, !llvm.loop !451

139:                                              ; preds = %129, %50, %11, %2
  %140 = phi i32 [ 0, %2 ], [ 0, %11 ], [ %13, %50 ], [ %131, %129 ], !dbg !347
  ret i32 %140, !dbg !454
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @FontIcon_Find(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !354 {
    #dbg_value(ptr %0, !358, !DIExpression(), !455)
    #dbg_value(i32 %1, !359, !DIExpression(), !455)
  %3 = sext i32 %1 to i64, !dbg !456
  %4 = getelementptr inbounds ptr addrspace(271), ptr @gFontIconTables, i64 %3, !dbg !456
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !457
    #dbg_value(ptr addrspace(271) %5, !360, !DIExpression(), !455)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !455)
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !458
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !459
  br i1 %7, label %44, label %8, !dbg !460

8:                                                ; preds = %2, %39
  %9 = phi ptr addrspace(271) [ %42, %39 ], [ %6, %2 ]
  %10 = phi ptr addrspace(271) [ %41, %39 ], [ %5, %2 ]
  %11 = phi ptr addrspace(271) [ %40, %39 ], [ null, %2 ]
    #dbg_value(ptr addrspace(271) %10, !360, !DIExpression(), !455)
    #dbg_value(ptr addrspace(271) %11, !361, !DIExpression(), !455)
    #dbg_value(ptr addrspace(271) %9, !362, !DIExpression(), !455)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !461
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !461
    #dbg_value(ptr %0, !369, !DIExpression(), !462)
    #dbg_value(ptr poison, !374, !DIExpression(), !462)
    #dbg_value(i32 %13, !375, !DIExpression(), !462)
    #dbg_value(i32 1, !376, !DIExpression(), !462)
    #dbg_value(i32 0, !377, !DIExpression(), !462)
  %14 = icmp sgt i32 %13, 0, !dbg !464
  br i1 %14, label %15, label %31, !dbg !465

15:                                               ; preds = %8
  %16 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !466
    #dbg_value(ptr %16, !374, !DIExpression(), !462)
  br label %17, !dbg !467

17:                                               ; preds = %15, %26
  %18 = phi i32 [ %29, %26 ], [ 0, %15 ]
  %19 = phi ptr [ %28, %26 ], [ %0, %15 ]
  %20 = phi ptr [ %27, %26 ], [ %16, %15 ]
    #dbg_value(i32 %18, !377, !DIExpression(), !462)
    #dbg_value(ptr %19, !369, !DIExpression(), !462)
    #dbg_value(ptr %20, !374, !DIExpression(), !462)
  %21 = load i16, ptr %19, align 2, !dbg !468
  %22 = icmp eq i16 %21, 0, !dbg !469
  br i1 %22, label %39, label %23, !dbg !470

23:                                               ; preds = %17
    #dbg_value(ptr %19, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !462)
    #dbg_value(ptr %20, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !462)
  %24 = load i16, ptr %20, align 2, !dbg !471
  %25 = icmp eq i16 %21, %24, !dbg !472
  br i1 %25, label %26, label %39, !dbg !473

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr %20, i64 2, !dbg !474
    #dbg_value(ptr %27, !374, !DIExpression(), !462)
  %28 = getelementptr inbounds nuw i8, ptr %19, i64 2, !dbg !475
    #dbg_value(ptr %28, !369, !DIExpression(), !462)
  %29 = add nuw nsw i32 %18, 1, !dbg !476
    #dbg_value(i32 %29, !377, !DIExpression(), !462)
  %30 = icmp eq i32 %29, %13, !dbg !477
  br i1 %30, label %31, label %17, !dbg !478, !llvm.loop !479

31:                                               ; preds = %26, %8
    #dbg_value(i32 1, !376, !DIExpression(), !462)
  %32 = icmp eq ptr addrspace(271) %11, null, !dbg !481
  br i1 %32, label %38, label %33, !dbg !482

33:                                               ; preds = %31
  %34 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !483
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !484
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !484
  %37 = icmp slt i32 %36, %13, !dbg !485
  br i1 %37, label %38, label %39, !dbg !486

38:                                               ; preds = %33, %31
    #dbg_value(ptr addrspace(271) %10, !361, !DIExpression(), !455)
  br label %39, !dbg !487

39:                                               ; preds = %17, %23, %33, %38
  %40 = phi ptr addrspace(271) [ %10, %38 ], [ %11, %33 ], [ %11, %23 ], [ %11, %17 ], !dbg !455
    #dbg_value(ptr addrspace(271) %40, !361, !DIExpression(), !455)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !488
    #dbg_value(ptr addrspace(271) %41, !360, !DIExpression(), !455)
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !458
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !489
  br i1 %43, label %44, label %8, !dbg !490, !llvm.loop !491

44:                                               ; preds = %39, %2
  %45 = phi ptr addrspace(271) [ null, %2 ], [ %40, %39 ], !dbg !455
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !494
  ret ptr %46, !dbg !495
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @FontIcon_GetMaxSize(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !496 {
    #dbg_value(i32 %1, !499, !DIExpression(), !502)
    #dbg_value(ptr %0, !498, !DIExpression(), !502)
    #dbg_value(i32 0, !500, !DIExpression(), !502)
  %3 = load i16, ptr %0, align 2, !dbg !503
  %4 = icmp eq i16 %3, 0, !dbg !504
  br i1 %4, label %66, label %5, !dbg !505

5:                                                ; preds = %2
  %6 = sext i32 %1 to i64, !dbg !506
  %7 = getelementptr inbounds ptr addrspace(271), ptr @gFontIconTables, i64 %6, !dbg !506
  %8 = load ptr addrspace(271), ptr %7, align 4
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4
  %10 = icmp eq ptr addrspace(271) %9, null
  br label %11, !dbg !505

11:                                               ; preds = %5, %52
  %12 = phi ptr [ %0, %5 ], [ %63, %52 ]
  %13 = phi i32 [ 0, %5 ], [ %58, %52 ]
    #dbg_value(ptr %12, !498, !DIExpression(), !502)
    #dbg_value(i32 %13, !500, !DIExpression(), !502)
    #dbg_value(ptr %12, !358, !DIExpression(), !509)
    #dbg_value(i32 %1, !359, !DIExpression(), !509)
    #dbg_value(ptr addrspace(271) %8, !360, !DIExpression(), !509)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !509)
  br i1 %10, label %66, label %14, !dbg !510

14:                                               ; preds = %11, %45
  %15 = phi ptr addrspace(271) [ %48, %45 ], [ %9, %11 ]
  %16 = phi ptr addrspace(271) [ %47, %45 ], [ %8, %11 ]
  %17 = phi ptr addrspace(271) [ %46, %45 ], [ null, %11 ]
    #dbg_value(ptr addrspace(271) %16, !360, !DIExpression(), !509)
    #dbg_value(ptr addrspace(271) %17, !361, !DIExpression(), !509)
    #dbg_value(ptr addrspace(271) %15, !362, !DIExpression(), !509)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !511
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !511
    #dbg_value(ptr %12, !369, !DIExpression(), !512)
    #dbg_value(ptr poison, !374, !DIExpression(), !512)
    #dbg_value(i32 %19, !375, !DIExpression(), !512)
    #dbg_value(i32 1, !376, !DIExpression(), !512)
    #dbg_value(i32 0, !377, !DIExpression(), !512)
  %20 = icmp sgt i32 %19, 0, !dbg !514
  br i1 %20, label %21, label %37, !dbg !515

21:                                               ; preds = %14
  %22 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !516
    #dbg_value(ptr %22, !374, !DIExpression(), !512)
  br label %23, !dbg !517

23:                                               ; preds = %32, %21
  %24 = phi i32 [ %35, %32 ], [ 0, %21 ]
  %25 = phi ptr [ %34, %32 ], [ %12, %21 ]
  %26 = phi ptr [ %33, %32 ], [ %22, %21 ]
    #dbg_value(i32 %24, !377, !DIExpression(), !512)
    #dbg_value(ptr %25, !369, !DIExpression(), !512)
    #dbg_value(ptr %26, !374, !DIExpression(), !512)
  %27 = load i16, ptr %25, align 2, !dbg !518
  %28 = icmp eq i16 %27, 0, !dbg !519
  br i1 %28, label %45, label %29, !dbg !520

29:                                               ; preds = %23
    #dbg_value(ptr %25, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !512)
    #dbg_value(ptr %26, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !512)
  %30 = load i16, ptr %26, align 2, !dbg !521
  %31 = icmp eq i16 %27, %30, !dbg !522
  br i1 %31, label %32, label %45, !dbg !523

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr %26, i64 2, !dbg !524
    #dbg_value(ptr %33, !374, !DIExpression(), !512)
  %34 = getelementptr inbounds nuw i8, ptr %25, i64 2, !dbg !525
    #dbg_value(ptr %34, !369, !DIExpression(), !512)
  %35 = add nuw nsw i32 %24, 1, !dbg !526
    #dbg_value(i32 %35, !377, !DIExpression(), !512)
  %36 = icmp eq i32 %35, %19, !dbg !527
  br i1 %36, label %37, label %23, !dbg !528, !llvm.loop !529

37:                                               ; preds = %32, %14
    #dbg_value(i32 1, !376, !DIExpression(), !512)
  %38 = icmp eq ptr addrspace(271) %17, null, !dbg !531
  br i1 %38, label %44, label %39, !dbg !532

39:                                               ; preds = %37
  %40 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !533
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !534
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !534
  %43 = icmp slt i32 %42, %19, !dbg !535
  br i1 %43, label %44, label %45, !dbg !536

44:                                               ; preds = %39, %37
    #dbg_value(ptr addrspace(271) %16, !361, !DIExpression(), !509)
  br label %45, !dbg !537

45:                                               ; preds = %29, %23, %44, %39
  %46 = phi ptr addrspace(271) [ %16, %44 ], [ %17, %39 ], [ %17, %23 ], [ %17, %29 ], !dbg !509
    #dbg_value(ptr addrspace(271) %46, !361, !DIExpression(), !509)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !538
    #dbg_value(ptr addrspace(271) %47, !360, !DIExpression(), !509)
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !539
  %49 = icmp eq ptr addrspace(271) %48, null, !dbg !540
  br i1 %49, label %50, label %14, !dbg !541, !llvm.loop !542

50:                                               ; preds = %45
    #dbg_value(ptr addrspace(271) %46, !501, !DIExpression(), !502)
  %51 = icmp eq ptr addrspace(271) %46, null, !dbg !545
  br i1 %51, label %66, label %52, !dbg !547

52:                                               ; preds = %50
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !548
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !548
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1, !dbg !551
  %56 = load i8, ptr addrspace(271) %55, align 1, !dbg !551
  %57 = zext i8 %56 to i32, !dbg !552
  %58 = tail call i32 @llvm.umax.i32(i32 %13, i32 %57), !dbg !553
    #dbg_value(i32 %58, !500, !DIExpression(), !502)
  %59 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !554
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 8, !dbg !555
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !555
  %62 = sext i32 %61 to i64, !dbg !556
  %63 = getelementptr inbounds i16, ptr %12, i64 %62, !dbg !557
    #dbg_value(ptr %63, !498, !DIExpression(), !502)
  %64 = load i16, ptr %63, align 2, !dbg !503
  %65 = icmp eq i16 %64, 0, !dbg !558
  br i1 %65, label %66, label %11, !dbg !559, !llvm.loop !560

66:                                               ; preds = %52, %50, %11, %2
  %67 = phi i32 [ 0, %2 ], [ 0, %11 ], [ %13, %50 ], [ %58, %52 ], !dbg !502
  ret i32 %67, !dbg !563
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483648, 65535) i32 @FontIcon_GetFrame(ptr noundef readnone captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #5 !dbg !564 {
    #dbg_value(ptr %0, !568, !DIExpression(), !577)
    #dbg_value(ptr %1, !569, !DIExpression(), !577)
    #dbg_value(i32 %2, !570, !DIExpression(), !577)
    #dbg_value(i32 %3, !571, !DIExpression(), !577)
    #dbg_value(i32 0, !572, !DIExpression(), !577)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !578
  %6 = load i16, ptr %5, align 2, !dbg !578
  %7 = zext i16 %6 to i32, !dbg !580
  %8 = icmp ugt i16 %6, 1, !dbg !581
  br i1 %8, label %9, label %31, !dbg !582

9:                                                ; preds = %4
  %10 = load i32, ptr @gFontIconFrame, align 4, !dbg !583
  %11 = srem i32 %10, %2, !dbg !585
  %12 = sub nsw i32 %11, %3, !dbg !586
    #dbg_value(i32 %12, !573, !DIExpression(), !577)
  %13 = icmp sgt i32 %12, 0, !dbg !587
  br i1 %13, label %14, label %31, !dbg !589

14:                                               ; preds = %9
    #dbg_value(i32 0, !574, !DIExpression(), !577)
    #dbg_value(i32 %7, !576, !DIExpression(), !577)
  %15 = add nsw i32 %7, -1, !dbg !590
    #dbg_value(i32 %15, !572, !DIExpression(), !577)
    #dbg_value(i32 0, !575, !DIExpression(), !577)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 6, !dbg !592
  %17 = zext i16 %6 to i64, !dbg !596
  br label %18, !dbg !597

18:                                               ; preds = %14, %26
  %19 = phi i64 [ 0, %14 ], [ %27, %26 ]
  %20 = phi i32 [ 0, %14 ], [ %24, %26 ]
    #dbg_value(i64 %19, !575, !DIExpression(), !577)
    #dbg_value(i32 %20, !574, !DIExpression(), !577)
  %21 = getelementptr inbounds nuw i8, ptr %16, i64 %19, !dbg !598
  %22 = load i8, ptr %21, align 1, !dbg !598
  %23 = sext i8 %22 to i32, !dbg !598
  %24 = add nsw i32 %20, %23, !dbg !599
  %25 = icmp slt i32 %12, %24, !dbg !600
  br i1 %25, label %29, label %26, !dbg !601

26:                                               ; preds = %18
    #dbg_value(i32 %24, !574, !DIExpression(), !577)
  %27 = add nuw nsw i64 %19, 1, !dbg !602
    #dbg_value(i64 %27, !575, !DIExpression(), !577)
  %28 = icmp eq i64 %27, %17, !dbg !596
  br i1 %28, label %31, label %18, !dbg !603, !llvm.loop !604

29:                                               ; preds = %18
  %30 = trunc nuw nsw i64 %19 to i32
  br label %31, !dbg !607

31:                                               ; preds = %26, %29, %9, %4
  %32 = phi i32 [ 0, %4 ], [ 0, %9 ], [ %30, %29 ], [ %15, %26 ], !dbg !577
    #dbg_value(i32 %32, !572, !DIExpression(), !577)
  ret i32 %32, !dbg !607
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @FontTag_Match(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #6 !dbg !370 {
    #dbg_value(ptr %0, !369, !DIExpression(), !608)
    #dbg_value(ptr %1, !374, !DIExpression(), !608)
    #dbg_value(i32 %2, !375, !DIExpression(), !608)
    #dbg_value(i32 1, !376, !DIExpression(), !608)
    #dbg_value(i32 0, !377, !DIExpression(), !608)
  %4 = icmp sgt i32 %2, 0, !dbg !609
  br i1 %4, label %5, label %19, !dbg !610

5:                                                ; preds = %3, %14
  %6 = phi i32 [ %17, %14 ], [ 0, %3 ]
  %7 = phi ptr [ %16, %14 ], [ %0, %3 ]
  %8 = phi ptr [ %15, %14 ], [ %1, %3 ]
    #dbg_value(i32 %6, !377, !DIExpression(), !608)
    #dbg_value(ptr %7, !369, !DIExpression(), !608)
    #dbg_value(ptr %8, !374, !DIExpression(), !608)
  %9 = load i16, ptr %7, align 2, !dbg !611
  %10 = icmp eq i16 %9, 0, !dbg !612
  br i1 %10, label %19, label %11, !dbg !613

11:                                               ; preds = %5
    #dbg_value(ptr %7, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !608)
    #dbg_value(ptr %8, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !608)
  %12 = load i16, ptr %8, align 2, !dbg !614
  %13 = icmp eq i16 %9, %12, !dbg !615
  br i1 %13, label %14, label %19, !dbg !616

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw i8, ptr %8, i64 2, !dbg !617
    #dbg_value(ptr %15, !374, !DIExpression(), !608)
  %16 = getelementptr inbounds nuw i8, ptr %7, i64 2, !dbg !618
    #dbg_value(ptr %16, !369, !DIExpression(), !608)
  %17 = add nuw nsw i32 %6, 1, !dbg !619
    #dbg_value(i32 %17, !377, !DIExpression(), !608)
  %18 = icmp eq i32 %17, %2, !dbg !620
  br i1 %18, label %19, label %5, !dbg !621, !llvm.loop !622

19:                                               ; preds = %14, %11, %5, %3
  %20 = phi i32 [ 1, %3 ], [ 0, %11 ], [ 0, %5 ], [ 1, %14 ], !dbg !608
    #dbg_value(i32 %20, !376, !DIExpression(), !608)
  ret i32 %20, !dbg !625
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @FontTag_CopyArg(ptr noundef captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i16 noundef %3) local_unnamed_addr #7 !dbg !626 {
    #dbg_value(ptr %0, !630, !DIExpression(), !636)
    #dbg_value(ptr %1, !631, !DIExpression(), !636)
    #dbg_value(i32 %2, !632, !DIExpression(), !636)
    #dbg_value(i16 %3, !633, !DIExpression(), !636)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !637
    #dbg_value(ptr addrspace(271) %5, !634, !DIExpression(), !636)
    #dbg_value(i32 0, !635, !DIExpression(), !636)
  %6 = icmp sgt i32 %2, 0, !dbg !638
  br i1 %6, label %7, label %18, !dbg !640

7:                                                ; preds = %4, %13
  %8 = phi i32 [ %16, %13 ], [ 0, %4 ]
  %9 = phi ptr addrspace(271) [ %14, %13 ], [ %5, %4 ]
  %10 = phi ptr [ %15, %13 ], [ %1, %4 ]
    #dbg_value(i32 %8, !635, !DIExpression(), !636)
    #dbg_value(ptr addrspace(271) %9, !634, !DIExpression(), !636)
    #dbg_value(ptr %10, !631, !DIExpression(), !636)
  %11 = load i16, ptr addrspace(271) %9, align 2, !dbg !641
  %12 = icmp eq i16 %11, %3, !dbg !644
  br i1 %12, label %18, label %13, !dbg !645

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 2, !dbg !646
    #dbg_value(ptr addrspace(271) %14, !634, !DIExpression(), !636)
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 2, !dbg !647
    #dbg_value(ptr %15, !631, !DIExpression(), !636)
  store i16 %11, ptr %10, align 2, !dbg !648
  %16 = add nuw nsw i32 %8, 1, !dbg !649
    #dbg_value(i32 %16, !635, !DIExpression(), !636)
  %17 = icmp eq i32 %16, %2, !dbg !650
  br i1 %17, label %18, label %7, !dbg !651, !llvm.loop !652

18:                                               ; preds = %13, %7, %4
  %19 = phi ptr [ %1, %4 ], [ %10, %7 ], [ %15, %13 ]
  %20 = phi ptr addrspace(271) [ %5, %4 ], [ %9, %7 ], [ %14, %13 ], !dbg !636
  %21 = phi i32 [ 0, %4 ], [ %8, %7 ], [ %2, %13 ], !dbg !655
  store i16 0, ptr %19, align 2, !dbg !656
  store ptr addrspace(271) %20, ptr %0, align 4, !dbg !657
  %22 = icmp eq i32 %21, %2, !dbg !658
  %23 = zext i1 %22 to i32, !dbg !659
  ret i32 %23, !dbg !660
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @FontTag_ToAscii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2) local_unnamed_addr #8 !dbg !661 {
    #dbg_value(ptr %0, !667, !DIExpression(), !671)
    #dbg_value(ptr %1, !668, !DIExpression(), !671)
    #dbg_value(i32 %2, !669, !DIExpression(), !671)
    #dbg_value(i32 0, !670, !DIExpression(), !671)
  %4 = icmp sgt i32 %2, 0, !dbg !672
  br i1 %4, label %5, label %17, !dbg !674

5:                                                ; preds = %3, %11
  %6 = phi i32 [ %15, %11 ], [ 0, %3 ]
  %7 = phi ptr [ %14, %11 ], [ %0, %3 ]
  %8 = phi ptr [ %13, %11 ], [ %1, %3 ]
    #dbg_value(i32 %6, !670, !DIExpression(), !671)
    #dbg_value(ptr %7, !667, !DIExpression(), !671)
    #dbg_value(ptr %8, !668, !DIExpression(), !671)
  %9 = load i16, ptr %7, align 2, !dbg !675
  %10 = icmp eq i16 %9, 0, !dbg !678
  br i1 %10, label %17, label %11, !dbg !679

11:                                               ; preds = %5
  %12 = trunc i16 %9 to i8, !dbg !679
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 1, !dbg !680
    #dbg_value(ptr %13, !668, !DIExpression(), !671)
  store i8 %12, ptr %8, align 1, !dbg !681
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 2, !dbg !682
    #dbg_value(ptr %14, !667, !DIExpression(), !671)
  %15 = add nuw nsw i32 %6, 1, !dbg !683
    #dbg_value(i32 %15, !670, !DIExpression(), !671)
  %16 = icmp eq i32 %15, %2, !dbg !684
  br i1 %16, label %17, label %5, !dbg !685, !llvm.loop !686

17:                                               ; preds = %11, %5, %3
  ret void, !dbg !689
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @FontIcon_Begin(i32 noundef %0) #1 !dbg !690 {
    #dbg_value(i32 %0, !692, !DIExpression(), !693)
  %2 = load i32, ptr @gFontIconUploaded, align 4, !dbg !694
  %3 = icmp eq i32 %2, 0, !dbg !696
  br i1 %3, label %4, label %8, !dbg !697

4:                                                ; preds = %1
    #dbg_value(i32 %0, !128, !DIExpression(), !698)
  %5 = load ptr addrspace(271), ptr @gFontIconRes, align 4, !dbg !701
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !701
  %7 = add nsw i32 %0, 64, !dbg !702
  tail call void @TexFile_UploadAll(ptr noundef %6, i32 noundef %7, i32 noundef %0) #16, !dbg !703
  store i32 1, ptr @gFontIconUploaded, align 4, !dbg !704
  br label %8, !dbg !705

8:                                                ; preds = %4, %1
  ret i32 0, !dbg !706
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FontTag_Handle(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, i32 noundef %6, i32 noundef %7) #1 !dbg !707 {
  %9 = alloca [16 x i8], align 16, !DIAssignID !727
    #dbg_assign(i1 poison, !719, !DIExpression(), !727, ptr %9, !DIExpression(), !728)
    #dbg_value(ptr %0, !711, !DIExpression(), !728)
    #dbg_value(ptr %1, !712, !DIExpression(), !728)
    #dbg_value(ptr %2, !713, !DIExpression(), !728)
    #dbg_value(ptr %3, !714, !DIExpression(), !728)
    #dbg_value(ptr %4, !715, !DIExpression(), !728)
    #dbg_value(ptr %5, !716, !DIExpression(), !728)
    #dbg_value(i32 %6, !717, !DIExpression(), !728)
    #dbg_value(i32 %7, !718, !DIExpression(), !728)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #17, !dbg !729
  %10 = load ptr addrspace(271), ptr %5, align 4, !dbg !730
    #dbg_value(ptr addrspace(271) %10, !721, !DIExpression(), !728)
  store i32 0, ptr @gFontIconUploaded, align 4, !dbg !731
  %11 = load i16, ptr addrspace(271) %10, align 2, !dbg !732
  %12 = icmp eq i16 %11, 60, !dbg !734
  br i1 %12, label %13, label %171, !dbg !735

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2
  %15 = addrspacecast ptr addrspace(271) %14 to ptr
    #dbg_value(i32 0, !725, !DIExpression(), !728)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), !722, !DIExpression(), !728)
  %16 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 4), align 4, !dbg !736
  %17 = zext i16 %16 to i32, !dbg !741
    #dbg_value(ptr %15, !369, !DIExpression(), !742)
    #dbg_value(ptr poison, !374, !DIExpression(), !742)
    #dbg_value(i32 %17, !375, !DIExpression(), !742)
    #dbg_value(i32 1, !376, !DIExpression(), !742)
    #dbg_value(i32 0, !377, !DIExpression(), !742)
  %18 = icmp eq i16 %16, 0, !dbg !744
  br i1 %18, label %36, label %19, !dbg !745

19:                                               ; preds = %13
  %20 = load ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), align 4, !dbg !746
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !747
    #dbg_value(ptr %21, !374, !DIExpression(), !742)
  br label %22, !dbg !748

22:                                               ; preds = %19, %31
  %23 = phi i32 [ %34, %31 ], [ 0, %19 ]
  %24 = phi ptr [ %33, %31 ], [ %15, %19 ]
  %25 = phi ptr [ %32, %31 ], [ %21, %19 ]
    #dbg_value(i32 %23, !377, !DIExpression(), !742)
    #dbg_value(ptr %24, !369, !DIExpression(), !742)
    #dbg_value(ptr %25, !374, !DIExpression(), !742)
  %26 = load i16, ptr %24, align 2, !dbg !749
  %27 = icmp eq i16 %26, 0, !dbg !750
  br i1 %27, label %108, label %28, !dbg !751

28:                                               ; preds = %22
    #dbg_value(ptr %24, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !742)
    #dbg_value(ptr %25, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !742)
  %29 = load i16, ptr %25, align 2, !dbg !752
  %30 = icmp eq i16 %26, %29, !dbg !753
  br i1 %30, label %31, label %108, !dbg !754

31:                                               ; preds = %28
  %32 = getelementptr inbounds nuw i8, ptr %25, i64 2, !dbg !755
    #dbg_value(ptr %32, !374, !DIExpression(), !742)
  %33 = getelementptr inbounds nuw i8, ptr %24, i64 2, !dbg !756
    #dbg_value(ptr %33, !369, !DIExpression(), !742)
  %34 = add nuw nsw i32 %23, 1, !dbg !757
    #dbg_value(i32 %34, !377, !DIExpression(), !742)
  %35 = icmp eq i32 %34, %17, !dbg !758
  br i1 %35, label %36, label %22, !dbg !759, !llvm.loop !760

36:                                               ; preds = %31, %124, %145, %166, %13, %108, %129, %150
  %37 = phi ptr addrspace(271) [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 48), %150 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 16), %124 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 32), %145 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 48), %166 ], [ addrspacecast (ptr @gFontTags to ptr addrspace(271)), %13 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 16), %108 ], [ getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 32), %129 ], [ addrspacecast (ptr @gFontTags to ptr addrspace(271)), %31 ]
  %38 = phi i32 [ 0, %150 ], [ %110, %124 ], [ %131, %145 ], [ %152, %166 ], [ 0, %13 ], [ 0, %108 ], [ 0, %129 ], [ %17, %31 ]
  %39 = phi i1 [ true, %150 ], [ false, %124 ], [ false, %145 ], [ false, %166 ], [ true, %13 ], [ true, %108 ], [ true, %129 ], [ false, %31 ]
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4
    #dbg_value(i32 1, !376, !DIExpression(), !742)
  %41 = getelementptr inbounds nuw i16, ptr addrspace(271) %10, i32 %38, !dbg !762
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 2, !dbg !762
  %43 = load i16, ptr addrspace(271) %42, align 2, !dbg !763
    #dbg_value(i16 %43, !726, !DIExpression(), !728)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !764
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !764
  %46 = icmp eq i32 %45, 1, !dbg !766
  br i1 %46, label %47, label %64, !dbg !767

47:                                               ; preds = %36
  %48 = icmp eq i16 %43, 61, !dbg !768
  br i1 %48, label %81, label %49, !dbg !771

49:                                               ; preds = %47
    #dbg_value(ptr poison, !667, !DIExpression(), !772)
    #dbg_value(ptr %9, !668, !DIExpression(), !772)
    #dbg_value(i32 %38, !669, !DIExpression(), !772)
    #dbg_value(i32 0, !670, !DIExpression(), !772)
  br i1 %39, label %171, label %50, !dbg !775

50:                                               ; preds = %49
  %51 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !776
    #dbg_value(ptr %51, !667, !DIExpression(), !772)
  br label %52, !dbg !777

52:                                               ; preds = %50, %58
  %53 = phi i32 [ %62, %58 ], [ 0, %50 ]
  %54 = phi ptr [ %61, %58 ], [ %51, %50 ]
  %55 = phi ptr [ %60, %58 ], [ %9, %50 ]
    #dbg_value(i32 %53, !670, !DIExpression(), !772)
    #dbg_value(ptr %54, !667, !DIExpression(), !772)
    #dbg_value(ptr %55, !668, !DIExpression(), !772)
  %56 = load i16, ptr %54, align 2, !dbg !778
  %57 = icmp eq i16 %56, 0, !dbg !779
  br i1 %57, label %171, label %58, !dbg !780

58:                                               ; preds = %52
  %59 = trunc i16 %56 to i8, !dbg !780
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 1, !dbg !781
    #dbg_value(ptr %60, !668, !DIExpression(), !772)
  store i8 %59, ptr %55, align 1, !dbg !782
  %61 = getelementptr inbounds nuw i8, ptr %54, i64 2, !dbg !783
    #dbg_value(ptr %61, !667, !DIExpression(), !772)
  %62 = add nuw nsw i32 %53, 1, !dbg !784
    #dbg_value(i32 %62, !670, !DIExpression(), !772)
  %63 = icmp eq i32 %62, %38, !dbg !785
  br i1 %63, label %171, label %52, !dbg !786, !llvm.loop !787

64:                                               ; preds = %36
  %65 = icmp eq i16 %43, 62, !dbg !789
  br i1 %65, label %81, label %66, !dbg !791

66:                                               ; preds = %64
    #dbg_value(ptr poison, !667, !DIExpression(), !792)
    #dbg_value(ptr %9, !668, !DIExpression(), !792)
    #dbg_value(i32 %38, !669, !DIExpression(), !792)
    #dbg_value(i32 0, !670, !DIExpression(), !792)
  br i1 %39, label %171, label %67, !dbg !795

67:                                               ; preds = %66
  %68 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !796
    #dbg_value(ptr %68, !667, !DIExpression(), !792)
  br label %69, !dbg !797

69:                                               ; preds = %67, %75
  %70 = phi i32 [ %79, %75 ], [ 0, %67 ]
  %71 = phi ptr [ %78, %75 ], [ %68, %67 ]
  %72 = phi ptr [ %77, %75 ], [ %9, %67 ]
    #dbg_value(i32 %70, !670, !DIExpression(), !792)
    #dbg_value(ptr %71, !667, !DIExpression(), !792)
    #dbg_value(ptr %72, !668, !DIExpression(), !792)
  %73 = load i16, ptr %71, align 2, !dbg !798
  %74 = icmp eq i16 %73, 0, !dbg !799
  br i1 %74, label %171, label %75, !dbg !800

75:                                               ; preds = %69
  %76 = trunc i16 %73 to i8, !dbg !800
  %77 = getelementptr inbounds nuw i8, ptr %72, i64 1, !dbg !801
    #dbg_value(ptr %77, !668, !DIExpression(), !792)
  store i8 %76, ptr %72, align 1, !dbg !802
  %78 = getelementptr inbounds nuw i8, ptr %71, i64 2, !dbg !803
    #dbg_value(ptr %78, !667, !DIExpression(), !792)
  %79 = add nuw nsw i32 %70, 1, !dbg !804
    #dbg_value(i32 %79, !670, !DIExpression(), !792)
  %80 = icmp eq i32 %79, %38, !dbg !805
  br i1 %80, label %171, label %69, !dbg !806, !llvm.loop !807

81:                                               ; preds = %64, %47
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 8, !dbg !809
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !809
  %84 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !810
  %p32fix.1 = addrspacecast ptr addrspace(271) %83 to ptr
  tail call void %p32fix.1(ptr noundef %84, ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef nonnull %5, i32 noundef %6, i32 noundef %7) #16, !dbg !811
  %85 = load ptr addrspace(271), ptr %5, align 4, !dbg !812
  %86 = load i16, ptr addrspace(271) %85, align 2, !dbg !813
    #dbg_value(i16 %86, !726, !DIExpression(), !728)
  %87 = icmp eq i16 %86, 62, !dbg !814
  br i1 %87, label %106, label %88, !dbg !816

88:                                               ; preds = %81
  %89 = load i16, ptr addrspace(271) %40, align 4, !dbg !817
  %90 = zext i16 %89 to i32, !dbg !819
    #dbg_value(ptr poison, !667, !DIExpression(), !820)
    #dbg_value(ptr %9, !668, !DIExpression(), !820)
    #dbg_value(i32 %90, !669, !DIExpression(), !820)
    #dbg_value(i32 0, !670, !DIExpression(), !820)
  %91 = icmp eq i16 %89, 0, !dbg !822
  br i1 %91, label %171, label %92, !dbg !823

92:                                               ; preds = %88
  %93 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !824
    #dbg_value(ptr %93, !667, !DIExpression(), !820)
  br label %94, !dbg !825

94:                                               ; preds = %92, %100
  %95 = phi i32 [ %104, %100 ], [ 0, %92 ]
  %96 = phi ptr [ %103, %100 ], [ %93, %92 ]
  %97 = phi ptr [ %102, %100 ], [ %9, %92 ]
    #dbg_value(i32 %95, !670, !DIExpression(), !820)
    #dbg_value(ptr %96, !667, !DIExpression(), !820)
    #dbg_value(ptr %97, !668, !DIExpression(), !820)
  %98 = load i16, ptr %96, align 2, !dbg !826
  %99 = icmp eq i16 %98, 0, !dbg !827
  br i1 %99, label %171, label %100, !dbg !828

100:                                              ; preds = %94
  %101 = trunc i16 %98 to i8, !dbg !828
  %102 = getelementptr inbounds nuw i8, ptr %97, i64 1, !dbg !829
    #dbg_value(ptr %102, !668, !DIExpression(), !820)
  store i8 %101, ptr %97, align 1, !dbg !830
  %103 = getelementptr inbounds nuw i8, ptr %96, i64 2, !dbg !831
    #dbg_value(ptr %103, !667, !DIExpression(), !820)
  %104 = add nuw nsw i32 %95, 1, !dbg !832
    #dbg_value(i32 %104, !670, !DIExpression(), !820)
  %105 = icmp eq i32 %104, %90, !dbg !833
  br i1 %105, label %171, label %94, !dbg !834, !llvm.loop !835

106:                                              ; preds = %81
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 2, !dbg !837
  store ptr addrspace(271) %107, ptr %5, align 4, !dbg !838
  tail call void @FontTag_Handle(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef nonnull %5, i32 noundef %6, i32 noundef %7) #18, !dbg !839
  br label %171, !dbg !840

108:                                              ; preds = %28, %22
    #dbg_value(i32 0, !376, !DIExpression(), !742)
    #dbg_value(i32 1, !725, !DIExpression(), !728)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 16), !722, !DIExpression(), !728)
  %109 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 20), align 4, !dbg !736
  %110 = zext i16 %109 to i32, !dbg !741
    #dbg_value(ptr %15, !369, !DIExpression(), !742)
    #dbg_value(ptr poison, !374, !DIExpression(), !742)
    #dbg_value(i32 %110, !375, !DIExpression(), !742)
    #dbg_value(i32 1, !376, !DIExpression(), !742)
    #dbg_value(i32 0, !377, !DIExpression(), !742)
  %111 = icmp eq i16 %109, 0, !dbg !841
  br i1 %111, label %36, label %112, !dbg !842

112:                                              ; preds = %108
  %113 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 16), align 4, !dbg !746
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !747
    #dbg_value(ptr %114, !374, !DIExpression(), !742)
  br label %115, !dbg !748

115:                                              ; preds = %124, %112
  %116 = phi i32 [ %127, %124 ], [ 0, %112 ]
  %117 = phi ptr [ %126, %124 ], [ %15, %112 ]
  %118 = phi ptr [ %125, %124 ], [ %114, %112 ]
    #dbg_value(i32 %116, !377, !DIExpression(), !742)
    #dbg_value(ptr %117, !369, !DIExpression(), !742)
    #dbg_value(ptr %118, !374, !DIExpression(), !742)
  %119 = load i16, ptr %117, align 2, !dbg !749
  %120 = icmp eq i16 %119, 0, !dbg !843
  br i1 %120, label %129, label %121, !dbg !844

121:                                              ; preds = %115
    #dbg_value(ptr %117, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !742)
    #dbg_value(ptr %118, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !742)
  %122 = load i16, ptr %118, align 2, !dbg !752
  %123 = icmp eq i16 %119, %122, !dbg !845
  br i1 %123, label %124, label %129, !dbg !846

124:                                              ; preds = %121
  %125 = getelementptr inbounds nuw i8, ptr %118, i64 2, !dbg !847
    #dbg_value(ptr %125, !374, !DIExpression(), !742)
  %126 = getelementptr inbounds nuw i8, ptr %117, i64 2, !dbg !848
    #dbg_value(ptr %126, !369, !DIExpression(), !742)
  %127 = add nuw nsw i32 %116, 1, !dbg !849
    #dbg_value(i32 %127, !377, !DIExpression(), !742)
  %128 = icmp eq i32 %127, %110, !dbg !850
  br i1 %128, label %36, label %115, !dbg !851, !llvm.loop !760

129:                                              ; preds = %121, %115
    #dbg_value(i32 0, !376, !DIExpression(), !742)
    #dbg_value(i32 2, !725, !DIExpression(), !728)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 32), !722, !DIExpression(), !728)
  %130 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 36), align 4, !dbg !736
  %131 = zext i16 %130 to i32, !dbg !741
    #dbg_value(ptr %15, !369, !DIExpression(), !742)
    #dbg_value(ptr poison, !374, !DIExpression(), !742)
    #dbg_value(i32 %131, !375, !DIExpression(), !742)
    #dbg_value(i32 1, !376, !DIExpression(), !742)
    #dbg_value(i32 0, !377, !DIExpression(), !742)
  %132 = icmp eq i16 %130, 0, !dbg !852
  br i1 %132, label %36, label %133, !dbg !853

133:                                              ; preds = %129
  %134 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 32), align 4, !dbg !746
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !747
    #dbg_value(ptr %135, !374, !DIExpression(), !742)
  br label %136, !dbg !748

136:                                              ; preds = %145, %133
  %137 = phi i32 [ %148, %145 ], [ 0, %133 ]
  %138 = phi ptr [ %147, %145 ], [ %15, %133 ]
  %139 = phi ptr [ %146, %145 ], [ %135, %133 ]
    #dbg_value(i32 %137, !377, !DIExpression(), !742)
    #dbg_value(ptr %138, !369, !DIExpression(), !742)
    #dbg_value(ptr %139, !374, !DIExpression(), !742)
  %140 = load i16, ptr %138, align 2, !dbg !749
  %141 = icmp eq i16 %140, 0, !dbg !854
  br i1 %141, label %150, label %142, !dbg !855

142:                                              ; preds = %136
    #dbg_value(ptr %138, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !742)
    #dbg_value(ptr %139, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !742)
  %143 = load i16, ptr %139, align 2, !dbg !752
  %144 = icmp eq i16 %140, %143, !dbg !856
  br i1 %144, label %145, label %150, !dbg !857

145:                                              ; preds = %142
  %146 = getelementptr inbounds nuw i8, ptr %139, i64 2, !dbg !858
    #dbg_value(ptr %146, !374, !DIExpression(), !742)
  %147 = getelementptr inbounds nuw i8, ptr %138, i64 2, !dbg !859
    #dbg_value(ptr %147, !369, !DIExpression(), !742)
  %148 = add nuw nsw i32 %137, 1, !dbg !860
    #dbg_value(i32 %148, !377, !DIExpression(), !742)
  %149 = icmp eq i32 %148, %131, !dbg !861
  br i1 %149, label %36, label %136, !dbg !862, !llvm.loop !760

150:                                              ; preds = %142, %136
    #dbg_value(i32 0, !376, !DIExpression(), !742)
    #dbg_value(i32 3, !725, !DIExpression(), !728)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 48), !722, !DIExpression(), !728)
  %151 = load i16, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 52), align 4, !dbg !736
  %152 = zext i16 %151 to i32, !dbg !741
    #dbg_value(ptr %15, !369, !DIExpression(), !742)
    #dbg_value(ptr poison, !374, !DIExpression(), !742)
    #dbg_value(i32 %152, !375, !DIExpression(), !742)
    #dbg_value(i32 1, !376, !DIExpression(), !742)
    #dbg_value(i32 0, !377, !DIExpression(), !742)
  %153 = icmp eq i16 %151, 0, !dbg !863
  br i1 %153, label %36, label %154, !dbg !864

154:                                              ; preds = %150
  %155 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gFontTags to ptr addrspace(271)), i32 48), align 4, !dbg !746
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !747
    #dbg_value(ptr %156, !374, !DIExpression(), !742)
  br label %157, !dbg !748

157:                                              ; preds = %166, %154
  %158 = phi i32 [ %169, %166 ], [ 0, %154 ]
  %159 = phi ptr [ %168, %166 ], [ %15, %154 ]
  %160 = phi ptr [ %167, %166 ], [ %156, %154 ]
    #dbg_value(i32 %158, !377, !DIExpression(), !742)
    #dbg_value(ptr %159, !369, !DIExpression(), !742)
    #dbg_value(ptr %160, !374, !DIExpression(), !742)
  %161 = load i16, ptr %159, align 2, !dbg !749
  %162 = icmp eq i16 %161, 0, !dbg !865
  br i1 %162, label %171, label %163, !dbg !866

163:                                              ; preds = %157
    #dbg_value(ptr %159, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !742)
    #dbg_value(ptr %160, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !742)
  %164 = load i16, ptr %160, align 2, !dbg !752
  %165 = icmp eq i16 %161, %164, !dbg !867
  br i1 %165, label %166, label %171, !dbg !868

166:                                              ; preds = %163
  %167 = getelementptr inbounds nuw i8, ptr %160, i64 2, !dbg !869
    #dbg_value(ptr %167, !374, !DIExpression(), !742)
  %168 = getelementptr inbounds nuw i8, ptr %159, i64 2, !dbg !870
    #dbg_value(ptr %168, !369, !DIExpression(), !742)
  %169 = add nuw nsw i32 %158, 1, !dbg !871
    #dbg_value(i32 %169, !377, !DIExpression(), !742)
  %170 = icmp eq i32 %169, %152, !dbg !872
  br i1 %170, label %36, label %157, !dbg !873, !llvm.loop !760

171:                                              ; preds = %157, %163, %75, %69, %58, %52, %100, %94, %88, %66, %49, %106, %8
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #17, !dbg !874
  ret void, !dbg !875
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FontTag_Pad(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readnone captures(none) %3, ptr noundef captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef captures(none) %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #9 !dbg !876 {
  %10 = alloca [32 x i16], align 16, !DIAssignID !913
    #dbg_assign(i1 poison, !890, !DIExpression(), !913, ptr %10, !DIExpression(), !914)
    #dbg_value(ptr %0, !881, !DIExpression(), !914)
    #dbg_value(ptr %1, !882, !DIExpression(), !914)
    #dbg_value(ptr %2, !883, !DIExpression(), !914)
    #dbg_value(ptr %3, !884, !DIExpression(), !914)
    #dbg_value(ptr %4, !885, !DIExpression(), !914)
    #dbg_value(ptr %5, !886, !DIExpression(), !914)
    #dbg_value(ptr %6, !887, !DIExpression(), !914)
    #dbg_value(i32 %7, !888, !DIExpression(), !914)
    #dbg_value(i32 %8, !889, !DIExpression(), !914)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #17, !dbg !915
  %11 = load ptr addrspace(271), ptr %6, align 4, !dbg !916
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !917
  %13 = load i16, ptr %12, align 4, !dbg !917
  %14 = zext i16 %13 to i32, !dbg !918
  %15 = getelementptr inbounds nuw i16, ptr addrspace(271) %11, i32 %14, !dbg !919
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !920
    #dbg_value(ptr addrspace(271) %16, !894, !DIExpression(), !914)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !921
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !922
    #dbg_value(ptr addrspace(271) %18, !895, !DIExpression(), !914)
    #dbg_value(ptr poison, !630, !DIExpression(), !923)
    #dbg_value(ptr %10, !631, !DIExpression(), !923)
    #dbg_value(i32 31, !632, !DIExpression(), !923)
    #dbg_value(i16 62, !633, !DIExpression(), !923)
    #dbg_value(ptr addrspace(271) %16, !634, !DIExpression(), !923)
    #dbg_value(i32 0, !635, !DIExpression(), !923)
  br label %19, !dbg !925

19:                                               ; preds = %42, %9
  %20 = phi i32 [ 0, %9 ], [ %45, %42 ]
  %21 = phi ptr addrspace(271) [ %16, %9 ], [ %43, %42 ]
  %22 = phi ptr [ %10, %9 ], [ %44, %42 ]
    #dbg_value(i32 %20, !635, !DIExpression(), !923)
    #dbg_value(ptr addrspace(271) %21, !634, !DIExpression(), !923)
    #dbg_value(ptr %22, !631, !DIExpression(), !923)
  %23 = load i16, ptr addrspace(271) %21, align 2, !dbg !926
  %24 = icmp eq i16 %23, 62, !dbg !927
  br i1 %24, label %50, label %25, !dbg !928

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2, !dbg !929
    #dbg_value(ptr addrspace(271) %26, !634, !DIExpression(), !923)
  %27 = getelementptr inbounds nuw i8, ptr %22, i64 2, !dbg !930
    #dbg_value(ptr %27, !631, !DIExpression(), !923)
  store i16 %23, ptr %22, align 2, !dbg !931
    #dbg_value(i32 %20, !635, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !923)
  %28 = load i16, ptr addrspace(271) %26, align 2, !dbg !926
  %29 = icmp eq i16 %28, 62, !dbg !932
  br i1 %29, label %48, label %30, !dbg !933

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !934
    #dbg_value(ptr addrspace(271) %31, !634, !DIExpression(), !923)
  %32 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !935
    #dbg_value(ptr %32, !631, !DIExpression(), !923)
  store i16 %28, ptr %27, align 2, !dbg !936
    #dbg_value(i32 %20, !635, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !923)
  %33 = load i16, ptr addrspace(271) %31, align 2, !dbg !926
  %34 = icmp eq i16 %33, 62, !dbg !937
  br i1 %34, label %46, label %35, !dbg !938

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 6, !dbg !939
    #dbg_value(ptr addrspace(271) %36, !634, !DIExpression(), !923)
  %37 = getelementptr inbounds nuw i8, ptr %22, i64 6, !dbg !940
    #dbg_value(ptr %37, !631, !DIExpression(), !923)
  store i16 %33, ptr %32, align 2, !dbg !941
    #dbg_value(i32 %20, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !923)
  %38 = icmp eq i32 %20, 28, !dbg !942
  br i1 %38, label %50, label %39, !dbg !943, !llvm.loop !944

39:                                               ; preds = %35
    #dbg_value(i32 %20, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !923)
    #dbg_value(ptr addrspace(271) %36, !634, !DIExpression(), !923)
    #dbg_value(ptr %37, !631, !DIExpression(), !923)
  %40 = load i16, ptr addrspace(271) %36, align 2, !dbg !926
  %41 = icmp eq i16 %40, 62, !dbg !947
  br i1 %41, label %50, label %42, !dbg !948

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !949
    #dbg_value(ptr addrspace(271) %43, !634, !DIExpression(), !923)
  %44 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !950
    #dbg_value(ptr %44, !631, !DIExpression(), !923)
  store i16 %40, ptr %37, align 2, !dbg !951
  %45 = add nuw nsw i32 %20, 4, !dbg !952
    #dbg_value(i32 %45, !635, !DIExpression(), !923)
  br label %19, !dbg !953

46:                                               ; preds = %30
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4
  br label %50, !dbg !954

48:                                               ; preds = %25
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2
  br label %50, !dbg !954

50:                                               ; preds = %19, %35, %39, %48, %46
  %51 = phi ptr [ %37, %35 ], [ %27, %48 ], [ %32, %46 ], [ %37, %39 ], [ %22, %19 ]
  %52 = phi ptr addrspace(271) [ %36, %35 ], [ %49, %48 ], [ %47, %46 ], [ %36, %39 ], [ %21, %19 ], !dbg !923
  store i16 0, ptr %51, align 2, !dbg !954
    #dbg_value(ptr addrspace(271) %52, !894, !DIExpression(), !914)
  %53 = load i32, ptr addrspace(271) %18, align 4, !dbg !955
    #dbg_value(i32 %53, !897, !DIExpression(), !914)
    #dbg_value(i32 %53, !343, !DIExpression(), !956)
    #dbg_value(ptr %10, !342, !DIExpression(), !956)
    #dbg_value(i32 0, !344, !DIExpression(), !956)
  %54 = load i16, ptr %10, align 16, !dbg !958
  %55 = icmp eq i16 %54, 0, !dbg !959
  br i1 %55, label %373, label %56, !dbg !960

56:                                               ; preds = %50
  %57 = sext i32 %53 to i64, !dbg !961
  %58 = getelementptr inbounds ptr addrspace(271), ptr @gFontIconTables, i64 %57, !dbg !961
  %59 = load ptr addrspace(271), ptr %58, align 4
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4
  %61 = icmp eq ptr addrspace(271) %60, null
  br i1 %61, label %166, label %62, !dbg !963

62:                                               ; preds = %56, %102
  %63 = phi ptr [ %107, %102 ], [ %10, %56 ]
    #dbg_value(ptr %63, !342, !DIExpression(), !956)
    #dbg_value(i32 poison, !344, !DIExpression(), !956)
    #dbg_value(ptr %63, !358, !DIExpression(), !964)
    #dbg_value(i32 %53, !359, !DIExpression(), !964)
    #dbg_value(ptr addrspace(271) %59, !360, !DIExpression(), !964)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !964)
  br label %64, !dbg !965

64:                                               ; preds = %62, %95
  %65 = phi ptr addrspace(271) [ %98, %95 ], [ %60, %62 ]
  %66 = phi ptr addrspace(271) [ %97, %95 ], [ %59, %62 ]
  %67 = phi ptr addrspace(271) [ %96, %95 ], [ null, %62 ]
    #dbg_value(ptr addrspace(271) %66, !360, !DIExpression(), !964)
    #dbg_value(ptr addrspace(271) %67, !361, !DIExpression(), !964)
    #dbg_value(ptr addrspace(271) %65, !362, !DIExpression(), !964)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 8, !dbg !966
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !966
    #dbg_value(ptr %63, !369, !DIExpression(), !967)
    #dbg_value(ptr poison, !374, !DIExpression(), !967)
    #dbg_value(i32 %69, !375, !DIExpression(), !967)
    #dbg_value(i32 1, !376, !DIExpression(), !967)
    #dbg_value(i32 0, !377, !DIExpression(), !967)
  %70 = icmp sgt i32 %69, 0, !dbg !969
  br i1 %70, label %71, label %87, !dbg !970

71:                                               ; preds = %64
  %72 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !971
    #dbg_value(ptr %72, !374, !DIExpression(), !967)
  br label %73, !dbg !972

73:                                               ; preds = %82, %71
  %74 = phi i32 [ %85, %82 ], [ 0, %71 ]
  %75 = phi ptr [ %84, %82 ], [ %63, %71 ]
  %76 = phi ptr [ %83, %82 ], [ %72, %71 ]
    #dbg_value(i32 %74, !377, !DIExpression(), !967)
    #dbg_value(ptr %75, !369, !DIExpression(), !967)
    #dbg_value(ptr %76, !374, !DIExpression(), !967)
  %77 = load i16, ptr %75, align 2, !dbg !973
  %78 = icmp eq i16 %77, 0, !dbg !974
  br i1 %78, label %95, label %79, !dbg !975

79:                                               ; preds = %73
    #dbg_value(ptr %75, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !967)
    #dbg_value(ptr %76, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !967)
  %80 = load i16, ptr %76, align 2, !dbg !976
  %81 = icmp eq i16 %77, %80, !dbg !977
  br i1 %81, label %82, label %95, !dbg !978

82:                                               ; preds = %79
  %83 = getelementptr inbounds nuw i8, ptr %76, i64 2, !dbg !979
    #dbg_value(ptr %83, !374, !DIExpression(), !967)
  %84 = getelementptr inbounds nuw i8, ptr %75, i64 2, !dbg !980
    #dbg_value(ptr %84, !369, !DIExpression(), !967)
  %85 = add nuw nsw i32 %74, 1, !dbg !981
    #dbg_value(i32 %85, !377, !DIExpression(), !967)
  %86 = icmp eq i32 %85, %69, !dbg !982
  br i1 %86, label %87, label %73, !dbg !983, !llvm.loop !984

87:                                               ; preds = %82, %64
    #dbg_value(i32 1, !376, !DIExpression(), !967)
  %88 = icmp eq ptr addrspace(271) %67, null, !dbg !986
  br i1 %88, label %94, label %89, !dbg !987

89:                                               ; preds = %87
  %90 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !988
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 8, !dbg !989
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !989
  %93 = icmp slt i32 %92, %69, !dbg !990
  br i1 %93, label %94, label %95, !dbg !991

94:                                               ; preds = %89, %87
    #dbg_value(ptr addrspace(271) %66, !361, !DIExpression(), !964)
  br label %95, !dbg !992

95:                                               ; preds = %79, %73, %94, %89
  %96 = phi ptr addrspace(271) [ %66, %94 ], [ %67, %89 ], [ %67, %73 ], [ %67, %79 ], !dbg !964
    #dbg_value(ptr addrspace(271) %96, !361, !DIExpression(), !964)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 12, !dbg !993
    #dbg_value(ptr addrspace(271) %97, !360, !DIExpression(), !964)
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !994
  %99 = icmp eq ptr addrspace(271) %98, null, !dbg !995
  br i1 %99, label %100, label %64, !dbg !996, !llvm.loop !997

100:                                              ; preds = %95
    #dbg_value(ptr addrspace(271) %96, !345, !DIExpression(), !956)
  %101 = icmp eq ptr addrspace(271) %96, null, !dbg !999
  br i1 %101, label %110, label %102, !dbg !1000

102:                                              ; preds = %100
    #dbg_value(ptr poison, !308, !DIExpression(), !1001)
    #dbg_value(i32 0, !309, !DIExpression(), !1001)
    #dbg_value(i32 0, !310, !DIExpression(), !1001)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !344, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !956)
  %103 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !1003
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 8, !dbg !1004
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1004
  %106 = sext i32 %105 to i64, !dbg !1005
  %107 = getelementptr inbounds i16, ptr %63, i64 %106, !dbg !1006
    #dbg_value(ptr %107, !342, !DIExpression(), !956)
  %108 = load i16, ptr %107, align 2, !dbg !958
  %109 = icmp eq i16 %108, 0, !dbg !1007
  br i1 %109, label %110, label %62, !dbg !1008, !llvm.loop !1009

110:                                              ; preds = %100, %102
  br label %111, !dbg !1012

111:                                              ; preds = %110, %152
  %112 = phi ptr [ %163, %152 ], [ %10, %110 ]
  %113 = phi i32 [ %158, %152 ], [ 0, %110 ]
    #dbg_value(ptr %112, !498, !DIExpression(), !1014)
    #dbg_value(i32 %113, !500, !DIExpression(), !1014)
    #dbg_value(ptr %112, !358, !DIExpression(), !1015)
    #dbg_value(i32 %53, !359, !DIExpression(), !1015)
    #dbg_value(ptr addrspace(271) %59, !360, !DIExpression(), !1015)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !1015)
  br label %114, !dbg !1017

114:                                              ; preds = %111, %145
  %115 = phi ptr addrspace(271) [ %148, %145 ], [ %60, %111 ]
  %116 = phi ptr addrspace(271) [ %147, %145 ], [ %59, %111 ]
  %117 = phi ptr addrspace(271) [ %146, %145 ], [ null, %111 ]
    #dbg_value(ptr addrspace(271) %116, !360, !DIExpression(), !1015)
    #dbg_value(ptr addrspace(271) %117, !361, !DIExpression(), !1015)
    #dbg_value(ptr addrspace(271) %115, !362, !DIExpression(), !1015)
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 8, !dbg !1018
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1018
    #dbg_value(ptr %112, !369, !DIExpression(), !1019)
    #dbg_value(ptr poison, !374, !DIExpression(), !1019)
    #dbg_value(i32 %119, !375, !DIExpression(), !1019)
    #dbg_value(i32 1, !376, !DIExpression(), !1019)
    #dbg_value(i32 0, !377, !DIExpression(), !1019)
  %120 = icmp sgt i32 %119, 0, !dbg !1021
  br i1 %120, label %121, label %137, !dbg !1022

121:                                              ; preds = %114
  %122 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !1023
    #dbg_value(ptr %122, !374, !DIExpression(), !1019)
  br label %123, !dbg !1024

123:                                              ; preds = %132, %121
  %124 = phi i32 [ %135, %132 ], [ 0, %121 ]
  %125 = phi ptr [ %134, %132 ], [ %112, %121 ]
  %126 = phi ptr [ %133, %132 ], [ %122, %121 ]
    #dbg_value(i32 %124, !377, !DIExpression(), !1019)
    #dbg_value(ptr %125, !369, !DIExpression(), !1019)
    #dbg_value(ptr %126, !374, !DIExpression(), !1019)
  %127 = load i16, ptr %125, align 2, !dbg !1025
  %128 = icmp eq i16 %127, 0, !dbg !1026
  br i1 %128, label %145, label %129, !dbg !1027

129:                                              ; preds = %123
    #dbg_value(ptr %125, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1019)
    #dbg_value(ptr %126, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1019)
  %130 = load i16, ptr %126, align 2, !dbg !1028
  %131 = icmp eq i16 %127, %130, !dbg !1029
  br i1 %131, label %132, label %145, !dbg !1030

132:                                              ; preds = %129
  %133 = getelementptr inbounds nuw i8, ptr %126, i64 2, !dbg !1031
    #dbg_value(ptr %133, !374, !DIExpression(), !1019)
  %134 = getelementptr inbounds nuw i8, ptr %125, i64 2, !dbg !1032
    #dbg_value(ptr %134, !369, !DIExpression(), !1019)
  %135 = add nuw nsw i32 %124, 1, !dbg !1033
    #dbg_value(i32 %135, !377, !DIExpression(), !1019)
  %136 = icmp eq i32 %135, %119, !dbg !1034
  br i1 %136, label %137, label %123, !dbg !1035, !llvm.loop !1036

137:                                              ; preds = %132, %114
    #dbg_value(i32 1, !376, !DIExpression(), !1019)
  %138 = icmp eq ptr addrspace(271) %117, null, !dbg !1038
  br i1 %138, label %144, label %139, !dbg !1039

139:                                              ; preds = %137
  %140 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !1040
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 8, !dbg !1041
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !1041
  %143 = icmp slt i32 %142, %119, !dbg !1042
  br i1 %143, label %144, label %145, !dbg !1043

144:                                              ; preds = %139, %137
    #dbg_value(ptr addrspace(271) %116, !361, !DIExpression(), !1015)
  br label %145, !dbg !1044

145:                                              ; preds = %129, %123, %144, %139
  %146 = phi ptr addrspace(271) [ %116, %144 ], [ %117, %139 ], [ %117, %123 ], [ %117, %129 ], !dbg !1015
    #dbg_value(ptr addrspace(271) %146, !361, !DIExpression(), !1015)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 12, !dbg !1045
    #dbg_value(ptr addrspace(271) %147, !360, !DIExpression(), !1015)
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !1046
  %149 = icmp eq ptr addrspace(271) %148, null, !dbg !1047
  br i1 %149, label %150, label %114, !dbg !1048, !llvm.loop !1049

150:                                              ; preds = %145
    #dbg_value(ptr addrspace(271) %146, !501, !DIExpression(), !1014)
  %151 = icmp eq ptr addrspace(271) %146, null, !dbg !1051
  br i1 %151, label %166, label %152, !dbg !1052

152:                                              ; preds = %150
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 4, !dbg !1053
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !1053
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1, !dbg !1054
  %156 = load i8, ptr addrspace(271) %155, align 1, !dbg !1054
  %157 = zext i8 %156 to i32, !dbg !1055
  %158 = tail call i32 @llvm.umax.i32(i32 %113, i32 %157), !dbg !1056
    #dbg_value(i32 %158, !500, !DIExpression(), !1014)
  %159 = load ptr addrspace(271), ptr addrspace(271) %146, align 4, !dbg !1057
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 8, !dbg !1058
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !1058
  %162 = sext i32 %161 to i64, !dbg !1059
  %163 = getelementptr inbounds i16, ptr %112, i64 %162, !dbg !1060
    #dbg_value(ptr %163, !498, !DIExpression(), !1014)
  %164 = load i16, ptr %163, align 2, !dbg !1061
  %165 = icmp eq i16 %164, 0, !dbg !1062
  br i1 %165, label %166, label %111, !dbg !1063, !llvm.loop !1064

166:                                              ; preds = %150, %152, %56
  %167 = phi i32 [ 0, %56 ], [ %113, %150 ], [ %158, %152 ]
  %168 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1066
    #dbg_value(ptr addrspace(271) %168, !899, !DIExpression(), !914)
  %169 = sext i32 %53 to i64
  %170 = getelementptr inbounds ptr addrspace(271), ptr @gFontIconTables, i64 %169
  %171 = add nsw i32 %167, -128
  %172 = sdiv i32 %171, 2
  %173 = add nsw i32 %172, -6
  %174 = add nsw i32 %167, -64
  %175 = sdiv i32 %174, 2
  %176 = add nsw i32 %167, -32
  %177 = sdiv i32 %176, 2
  %178 = add nsw i32 %177, -6
  %179 = icmp eq i32 %8, 0
  %180 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %181 = getelementptr inbounds nuw i8, ptr %2, i64 24
  br label %182, !dbg !1067

182:                                              ; preds = %166, %355
  %183 = phi ptr addrspace(271) [ %168, %166 ], [ %370, %355 ]
    #dbg_value(ptr addrspace(271) %183, !899, !DIExpression(), !914)
  %184 = addrspacecast ptr addrspace(271) %183 to ptr, !dbg !1068
    #dbg_value(ptr %184, !358, !DIExpression(), !1069)
    #dbg_value(i32 %53, !359, !DIExpression(), !1069)
  %185 = load ptr addrspace(271), ptr %170, align 4, !dbg !1071
    #dbg_value(ptr addrspace(271) %185, !360, !DIExpression(), !1069)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !1069)
  %186 = load ptr addrspace(271), ptr addrspace(271) %185, align 4, !dbg !1072
  %187 = icmp eq ptr addrspace(271) %186, null, !dbg !1073
  br i1 %187, label %373, label %188, !dbg !1074

188:                                              ; preds = %182, %219
  %189 = phi ptr addrspace(271) [ %222, %219 ], [ %186, %182 ]
  %190 = phi ptr addrspace(271) [ %221, %219 ], [ %185, %182 ]
  %191 = phi ptr addrspace(271) [ %220, %219 ], [ null, %182 ]
    #dbg_value(ptr addrspace(271) %190, !360, !DIExpression(), !1069)
    #dbg_value(ptr addrspace(271) %191, !361, !DIExpression(), !1069)
    #dbg_value(ptr addrspace(271) %189, !362, !DIExpression(), !1069)
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 8, !dbg !1075
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !1075
    #dbg_value(ptr %184, !369, !DIExpression(), !1076)
    #dbg_value(ptr poison, !374, !DIExpression(), !1076)
    #dbg_value(i32 %193, !375, !DIExpression(), !1076)
    #dbg_value(i32 1, !376, !DIExpression(), !1076)
    #dbg_value(i32 0, !377, !DIExpression(), !1076)
  %194 = icmp sgt i32 %193, 0, !dbg !1078
  br i1 %194, label %195, label %211, !dbg !1079

195:                                              ; preds = %188
  %196 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !1080
    #dbg_value(ptr %196, !374, !DIExpression(), !1076)
  br label %197, !dbg !1081

197:                                              ; preds = %206, %195
  %198 = phi i32 [ %209, %206 ], [ 0, %195 ]
  %199 = phi ptr [ %208, %206 ], [ %184, %195 ]
  %200 = phi ptr [ %207, %206 ], [ %196, %195 ]
    #dbg_value(i32 %198, !377, !DIExpression(), !1076)
    #dbg_value(ptr %199, !369, !DIExpression(), !1076)
    #dbg_value(ptr %200, !374, !DIExpression(), !1076)
  %201 = load i16, ptr %199, align 2, !dbg !1082
  %202 = icmp eq i16 %201, 0, !dbg !1083
  br i1 %202, label %219, label %203, !dbg !1084

203:                                              ; preds = %197
    #dbg_value(ptr %199, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1076)
    #dbg_value(ptr %200, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1076)
  %204 = load i16, ptr %200, align 2, !dbg !1085
  %205 = icmp eq i16 %201, %204, !dbg !1086
  br i1 %205, label %206, label %219, !dbg !1087

206:                                              ; preds = %203
  %207 = getelementptr inbounds nuw i8, ptr %200, i64 2, !dbg !1088
    #dbg_value(ptr %207, !374, !DIExpression(), !1076)
  %208 = getelementptr inbounds nuw i8, ptr %199, i64 2, !dbg !1089
    #dbg_value(ptr %208, !369, !DIExpression(), !1076)
  %209 = add nuw nsw i32 %198, 1, !dbg !1090
    #dbg_value(i32 %209, !377, !DIExpression(), !1076)
  %210 = icmp eq i32 %209, %193, !dbg !1091
  br i1 %210, label %211, label %197, !dbg !1092, !llvm.loop !1093

211:                                              ; preds = %206, %188
    #dbg_value(i32 1, !376, !DIExpression(), !1076)
  %212 = icmp eq ptr addrspace(271) %191, null, !dbg !1095
  br i1 %212, label %218, label %213, !dbg !1096

213:                                              ; preds = %211
  %214 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !1097
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 8, !dbg !1098
  %216 = load i32, ptr addrspace(271) %215, align 4, !dbg !1098
  %217 = icmp slt i32 %216, %193, !dbg !1099
  br i1 %217, label %218, label %219, !dbg !1100

218:                                              ; preds = %213, %211
    #dbg_value(ptr addrspace(271) %190, !361, !DIExpression(), !1069)
  br label %219, !dbg !1101

219:                                              ; preds = %203, %197, %218, %213
  %220 = phi ptr addrspace(271) [ %190, %218 ], [ %191, %213 ], [ %191, %197 ], [ %191, %203 ], !dbg !1069
    #dbg_value(ptr addrspace(271) %220, !361, !DIExpression(), !1069)
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 12, !dbg !1102
    #dbg_value(ptr addrspace(271) %221, !360, !DIExpression(), !1069)
  %222 = load ptr addrspace(271), ptr addrspace(271) %221, align 4, !dbg !1072
  %223 = icmp eq ptr addrspace(271) %222, null, !dbg !1103
  br i1 %223, label %224, label %188, !dbg !1104, !llvm.loop !1105

224:                                              ; preds = %219
    #dbg_value(ptr addrspace(271) %220, !900, !DIExpression(), !914)
  %225 = icmp eq ptr addrspace(271) %220, null, !dbg !1108
  br i1 %225, label %373, label %226, !dbg !1109

226:                                              ; preds = %224
  %227 = addrspacecast ptr addrspace(271) %220 to ptr, !dbg !1110
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 4, !dbg !1111
  %229 = load ptr addrspace(271), ptr addrspace(271) %228, align 4, !dbg !1112
    #dbg_value(ptr addrspace(271) %229, !901, !DIExpression(), !914)
  %230 = load ptr addrspace(271), ptr addrspace(271) %220, align 4, !dbg !1113
    #dbg_value(ptr addrspace(271) %230, !902, !DIExpression(), !914)
    #dbg_value(ptr %227, !308, !DIExpression(), !1114)
    #dbg_value(i32 0, !309, !DIExpression(), !1114)
    #dbg_value(i32 0, !310, !DIExpression(), !1114)
  %231 = getelementptr inbounds nuw i8, ptr %227, i64 4
  %232 = load ptr addrspace(271), ptr %231, align 4
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 4
  %234 = load i16, ptr addrspace(271) %233, align 2
  %235 = zext i16 %234 to i32
  %236 = icmp eq i16 %234, 0, !dbg !1116
  br i1 %236, label %306, label %237, !dbg !1117

237:                                              ; preds = %226
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 6
  %239 = and i32 %235, 7, !dbg !1118
  %240 = icmp ult i16 %234, 8, !dbg !1118
  br i1 %240, label %291, label %241, !dbg !1118

241:                                              ; preds = %237
  %242 = and i32 %235, 65528, !dbg !1117
  br label %243, !dbg !1117

243:                                              ; preds = %243, %241
  %244 = phi i32 [ 0, %241 ], [ %286, %243 ]
  %245 = phi i32 [ 0, %241 ], [ %285, %243 ]
  %246 = phi i32 [ 0, %241 ], [ %287, %243 ]
    #dbg_value(i32 %244, !310, !DIExpression(), !1114)
    #dbg_value(i32 %245, !309, !DIExpression(), !1114)
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %244, !dbg !1119
  %248 = load i8, ptr addrspace(271) %247, align 1, !dbg !1119
  %249 = sext i8 %248 to i32, !dbg !1119
  %250 = add nsw i32 %245, %249, !dbg !1120
    #dbg_value(i32 %250, !309, !DIExpression(), !1114)
    #dbg_value(i32 %244, !310, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1114)
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %244, !dbg !1119
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 1, !dbg !1119
  %253 = load i8, ptr addrspace(271) %252, align 1, !dbg !1119
  %254 = sext i8 %253 to i32, !dbg !1119
  %255 = add nsw i32 %250, %254, !dbg !1121
    #dbg_value(i32 %255, !309, !DIExpression(), !1114)
    #dbg_value(i32 %244, !310, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1114)
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %244, !dbg !1119
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 2, !dbg !1119
  %258 = load i8, ptr addrspace(271) %257, align 1, !dbg !1119
  %259 = sext i8 %258 to i32, !dbg !1119
  %260 = add nsw i32 %255, %259, !dbg !1122
    #dbg_value(i32 %260, !309, !DIExpression(), !1114)
    #dbg_value(i32 %244, !310, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1114)
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %244, !dbg !1119
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 3, !dbg !1119
  %263 = load i8, ptr addrspace(271) %262, align 1, !dbg !1119
  %264 = sext i8 %263 to i32, !dbg !1119
  %265 = add nsw i32 %260, %264, !dbg !1123
    #dbg_value(i32 %265, !309, !DIExpression(), !1114)
    #dbg_value(i32 %244, !310, !DIExpression(DW_OP_constu, 4, DW_OP_or, DW_OP_stack_value), !1114)
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %244, !dbg !1119
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 4, !dbg !1119
  %268 = load i8, ptr addrspace(271) %267, align 1, !dbg !1119
  %269 = sext i8 %268 to i32, !dbg !1119
  %270 = add nsw i32 %265, %269, !dbg !1124
    #dbg_value(i32 %270, !309, !DIExpression(), !1114)
    #dbg_value(i32 %244, !310, !DIExpression(DW_OP_constu, 5, DW_OP_or, DW_OP_stack_value), !1114)
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %244, !dbg !1119
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 5, !dbg !1119
  %273 = load i8, ptr addrspace(271) %272, align 1, !dbg !1119
  %274 = sext i8 %273 to i32, !dbg !1119
  %275 = add nsw i32 %270, %274, !dbg !1125
    #dbg_value(i32 %275, !309, !DIExpression(), !1114)
    #dbg_value(i32 %244, !310, !DIExpression(DW_OP_constu, 6, DW_OP_or, DW_OP_stack_value), !1114)
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %244, !dbg !1119
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 6, !dbg !1119
  %278 = load i8, ptr addrspace(271) %277, align 1, !dbg !1119
  %279 = sext i8 %278 to i32, !dbg !1119
  %280 = add nsw i32 %275, %279, !dbg !1126
    #dbg_value(i32 %280, !309, !DIExpression(), !1114)
    #dbg_value(i32 %244, !310, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !1114)
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %244, !dbg !1119
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %281, i32 7, !dbg !1119
  %283 = load i8, ptr addrspace(271) %282, align 1, !dbg !1119
  %284 = sext i8 %283 to i32, !dbg !1119
  %285 = add nsw i32 %280, %284, !dbg !1127
    #dbg_value(i32 %285, !309, !DIExpression(), !1114)
  %286 = add nuw nsw i32 %244, 8, !dbg !1128
    #dbg_value(i32 %286, !310, !DIExpression(), !1114)
  %287 = add i32 %246, 8, !dbg !1129
  %288 = icmp eq i32 %287, %242, !dbg !1129
  br i1 %288, label %289, label %243, !dbg !1129, !llvm.loop !1130

289:                                              ; preds = %243
  %290 = icmp eq i32 %239, 0, !dbg !1118
  br i1 %290, label %306, label %291, !dbg !1118

291:                                              ; preds = %289, %237
  %292 = phi i32 [ 0, %237 ], [ %286, %289 ]
  %293 = phi i32 [ 0, %237 ], [ %285, %289 ]
  %294 = icmp ne i32 %239, 0, !dbg !1132
  tail call void @llvm.assume(i1 %294), !dbg !1132
  br label %295, !dbg !1132

295:                                              ; preds = %295, %291
  %296 = phi i32 [ %292, %291 ], [ %303, %295 ]
  %297 = phi i32 [ %293, %291 ], [ %302, %295 ]
  %298 = phi i32 [ 0, %291 ], [ %304, %295 ]
    #dbg_value(i32 %296, !310, !DIExpression(), !1114)
    #dbg_value(i32 %297, !309, !DIExpression(), !1114)
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 %296, !dbg !1119
  %300 = load i8, ptr addrspace(271) %299, align 1, !dbg !1119
  %301 = sext i8 %300 to i32, !dbg !1119
  %302 = add nsw i32 %297, %301, !dbg !1133
    #dbg_value(i32 %302, !309, !DIExpression(), !1114)
  %303 = add nuw nsw i32 %296, 1, !dbg !1134
    #dbg_value(i32 %303, !310, !DIExpression(), !1114)
  %304 = add i32 %298, 1, !dbg !1135
  %305 = icmp eq i32 %304, %239, !dbg !1135
  br i1 %305, label %306, label %295, !dbg !1135, !llvm.loop !1136

306:                                              ; preds = %289, %295, %226
  %307 = phi i32 [ 0, %226 ], [ %285, %289 ], [ %302, %295 ], !dbg !1114
    #dbg_value(i32 %307, !905, !DIExpression(), !1137)
    #dbg_value(ptr addrspace(271) %229, !911, !DIExpression(), !1137)
    #dbg_value(ptr addrspace(271) %220, !912, !DIExpression(), !1137)
  %308 = addrspacecast ptr addrspace(271) %229 to ptr, !dbg !1138
    #dbg_value(ptr poison, !568, !DIExpression(), !1139)
    #dbg_value(ptr %308, !569, !DIExpression(), !1139)
    #dbg_value(i32 %307, !570, !DIExpression(), !1139)
    #dbg_value(i32 0, !571, !DIExpression(), !1139)
    #dbg_value(i32 0, !572, !DIExpression(), !1139)
  %309 = getelementptr inbounds nuw i8, ptr %308, i64 4, !dbg !1141
  %310 = load i16, ptr %309, align 2, !dbg !1141
  %311 = zext i16 %310 to i32, !dbg !1142
  %312 = icmp ugt i16 %310, 1, !dbg !1143
  br i1 %312, label %313, label %334, !dbg !1144

313:                                              ; preds = %306
  %314 = load i32, ptr @gFontIconFrame, align 4, !dbg !1145
  %315 = srem i32 %314, %307, !dbg !1146
    #dbg_value(i32 %315, !573, !DIExpression(), !1139)
  %316 = icmp sgt i32 %315, 0, !dbg !1147
  br i1 %316, label %317, label %334, !dbg !1148

317:                                              ; preds = %313
    #dbg_value(i32 0, !574, !DIExpression(), !1139)
    #dbg_value(i32 %311, !576, !DIExpression(), !1139)
  %318 = add nsw i32 %311, -1, !dbg !1149
    #dbg_value(i32 %318, !572, !DIExpression(), !1139)
    #dbg_value(i32 0, !575, !DIExpression(), !1139)
  %319 = getelementptr inbounds nuw i8, ptr %308, i64 6, !dbg !1150
  %320 = zext i16 %310 to i64, !dbg !1151
  br label %321, !dbg !1152

321:                                              ; preds = %329, %317
  %322 = phi i64 [ 0, %317 ], [ %330, %329 ]
  %323 = phi i32 [ 0, %317 ], [ %327, %329 ]
    #dbg_value(i64 %322, !575, !DIExpression(), !1139)
    #dbg_value(i32 %323, !574, !DIExpression(), !1139)
  %324 = getelementptr inbounds nuw i8, ptr %319, i64 %322, !dbg !1153
  %325 = load i8, ptr %324, align 1, !dbg !1153
  %326 = sext i8 %325 to i32, !dbg !1153
  %327 = add nsw i32 %323, %326, !dbg !1154
  %328 = icmp slt i32 %315, %327, !dbg !1155
  br i1 %328, label %332, label %329, !dbg !1156

329:                                              ; preds = %321
    #dbg_value(i32 %327, !574, !DIExpression(), !1139)
  %330 = add nuw nsw i64 %322, 1, !dbg !1157
    #dbg_value(i64 %330, !575, !DIExpression(), !1139)
  %331 = icmp eq i64 %330, %320, !dbg !1151
  br i1 %331, label %334, label %321, !dbg !1158, !llvm.loop !1159

332:                                              ; preds = %321
  %333 = trunc nuw nsw i64 %322 to i32
  br label %334, !dbg !1162

334:                                              ; preds = %329, %306, %313, %332
  %335 = phi i32 [ 0, %306 ], [ 0, %313 ], [ %333, %332 ], [ %318, %329 ], !dbg !1139
    #dbg_value(i32 %335, !572, !DIExpression(), !1139)
    #dbg_value(i32 %335, !903, !DIExpression(), !914)
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 1, !dbg !1163
  %337 = load i8, ptr addrspace(271) %336, align 1, !dbg !1164
  switch i8 %337, label %340 [
    i8 32, label %345
    i8 64, label %338
    i8 -128, label %339
  ], !dbg !1165

338:                                              ; preds = %334
    #dbg_value(i32 %175, !904, !DIExpression(), !914)
  br label %345, !dbg !1166

339:                                              ; preds = %334
    #dbg_value(i32 %173, !904, !DIExpression(), !914)
  br label %345, !dbg !1168

340:                                              ; preds = %334
  %341 = zext i8 %337 to i32, !dbg !1169
  %342 = sub nsw i32 %167, %341, !dbg !1170
  %343 = sdiv i32 %342, 2, !dbg !1171
  %344 = add nsw i32 %343, -6, !dbg !1172
    #dbg_value(i32 %344, !904, !DIExpression(), !914)
  br label %345, !dbg !1173

345:                                              ; preds = %334, %340, %339, %338
  %346 = phi i32 [ %344, %340 ], [ %173, %339 ], [ %175, %338 ], [ %178, %334 ], !dbg !1174
    #dbg_value(i32 %346, !904, !DIExpression(), !914)
  %347 = load i32, ptr %4, align 4, !dbg !1175
  br i1 %179, label %355, label %348, !dbg !1176

348:                                              ; preds = %345
  %349 = load i32, ptr %5, align 4, !dbg !1178
  %350 = add nsw i32 %349, %346, !dbg !1180
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 8, !dbg !1181
  %352 = load float, ptr addrspace(271) %351, align 4, !dbg !1181
  %353 = load i32, ptr %180, align 4, !dbg !1182
  tail call void @FontIcon_PutSprite(ptr noundef %1, ptr poison, ptr noundef nonnull %308, i32 noundef %335, i32 noundef %347, i32 noundef %350, float noundef %352, i32 noundef %353, i32 noundef %7) #18, !dbg !1183
  %354 = load i32, ptr %4, align 4, !dbg !1175
  br label %355, !dbg !1184

355:                                              ; preds = %348, %345
  %356 = phi i32 [ %354, %348 ], [ %347, %345 ], !dbg !1175
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 2, !dbg !1185
  %358 = load i8, ptr addrspace(271) %357, align 2, !dbg !1185
  %359 = uitofp i8 %358 to float, !dbg !1186
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 8, !dbg !1187
  %361 = load float, ptr addrspace(271) %360, align 4, !dbg !1187
  %362 = fmul float %361, %359, !dbg !1188
  %363 = fptosi float %362 to i32, !dbg !1189
  %364 = load i16, ptr %181, align 4, !dbg !1190
  %365 = zext i16 %364 to i32, !dbg !1191
  %366 = add nsw i32 %363, %365, !dbg !1192
  %367 = add nsw i32 %366, %356, !dbg !1193
  store i32 %367, ptr %4, align 4, !dbg !1194
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 8, !dbg !1195
  %369 = load i32, ptr addrspace(271) %368, align 4, !dbg !1195
  %370 = getelementptr inbounds i16, ptr addrspace(271) %183, i32 %369, !dbg !1196
    #dbg_value(ptr addrspace(271) %370, !899, !DIExpression(), !914)
  %371 = load i16, ptr addrspace(271) %370, align 2, !dbg !1197
  %372 = icmp eq i16 %371, 0, !dbg !1198
  br i1 %372, label %373, label %182, !dbg !1199, !llvm.loop !1200

373:                                              ; preds = %355, %224, %182, %50
  store ptr addrspace(271) %52, ptr %6, align 4, !dbg !1203
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #17, !dbg !1204
  ret void, !dbg !1205
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FontTag_PadSequence(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readnone captures(none) %3, ptr noundef captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef captures(none) %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #9 !dbg !1206 {
  %10 = alloca [4 x [32 x i16]], align 16, !DIAssignID !1232
    #dbg_assign(i1 poison, !1217, !DIExpression(), !1232, ptr %10, !DIExpression(), !1233)
    #dbg_value(ptr %0, !1208, !DIExpression(), !1233)
    #dbg_value(ptr %1, !1209, !DIExpression(), !1233)
    #dbg_value(ptr %2, !1210, !DIExpression(), !1233)
    #dbg_value(ptr %3, !1211, !DIExpression(), !1233)
    #dbg_value(ptr %4, !1212, !DIExpression(), !1233)
    #dbg_value(ptr %5, !1213, !DIExpression(), !1233)
    #dbg_value(ptr %6, !1214, !DIExpression(), !1233)
    #dbg_value(i32 %7, !1215, !DIExpression(), !1233)
    #dbg_value(i32 %8, !1216, !DIExpression(), !1233)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #17, !dbg !1234
  %11 = load ptr addrspace(271), ptr %6, align 4, !dbg !1235
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1236
  %13 = load i16, ptr %12, align 4, !dbg !1236
  %14 = zext i16 %13 to i32, !dbg !1237
  %15 = getelementptr inbounds nuw i16, ptr addrspace(271) %11, i32 %14, !dbg !1238
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !1239
    #dbg_value(ptr addrspace(271) %16, !1220, !DIExpression(), !1233)
    #dbg_value(i32 0, !1224, !DIExpression(), !1233)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !1240
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !1241
    #dbg_value(ptr addrspace(271) %18, !1221, !DIExpression(), !1233)
    #dbg_value(ptr poison, !630, !DIExpression(), !1242)
    #dbg_value(ptr %10, !631, !DIExpression(), !1242)
    #dbg_value(i32 31, !632, !DIExpression(), !1242)
    #dbg_value(i16 44, !633, !DIExpression(), !1242)
    #dbg_value(ptr addrspace(271) %16, !634, !DIExpression(), !1242)
    #dbg_value(i32 0, !635, !DIExpression(), !1242)
  br label %19, !dbg !1244

19:                                               ; preds = %42, %9
  %20 = phi i32 [ 0, %9 ], [ %45, %42 ]
  %21 = phi ptr addrspace(271) [ %16, %9 ], [ %43, %42 ]
  %22 = phi ptr [ %10, %9 ], [ %44, %42 ]
    #dbg_value(i32 %20, !635, !DIExpression(), !1242)
    #dbg_value(ptr addrspace(271) %21, !634, !DIExpression(), !1242)
    #dbg_value(ptr %22, !631, !DIExpression(), !1242)
  %23 = load i16, ptr addrspace(271) %21, align 2, !dbg !1245
  %24 = icmp eq i16 %23, 44, !dbg !1246
  br i1 %24, label %50, label %25, !dbg !1247

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2, !dbg !1248
    #dbg_value(ptr addrspace(271) %26, !634, !DIExpression(), !1242)
  %27 = getelementptr inbounds nuw i8, ptr %22, i64 2, !dbg !1249
    #dbg_value(ptr %27, !631, !DIExpression(), !1242)
  store i16 %23, ptr %22, align 2, !dbg !1250
    #dbg_value(i32 %20, !635, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1242)
  %28 = load i16, ptr addrspace(271) %26, align 2, !dbg !1245
  %29 = icmp eq i16 %28, 44, !dbg !1251
  br i1 %29, label %48, label %30, !dbg !1252

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !1253
    #dbg_value(ptr addrspace(271) %31, !634, !DIExpression(), !1242)
  %32 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !1254
    #dbg_value(ptr %32, !631, !DIExpression(), !1242)
  store i16 %28, ptr %27, align 2, !dbg !1255
    #dbg_value(i32 %20, !635, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1242)
  %33 = load i16, ptr addrspace(271) %31, align 2, !dbg !1245
  %34 = icmp eq i16 %33, 44, !dbg !1256
  br i1 %34, label %46, label %35, !dbg !1257

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 6, !dbg !1258
    #dbg_value(ptr addrspace(271) %36, !634, !DIExpression(), !1242)
  %37 = getelementptr inbounds nuw i8, ptr %22, i64 6, !dbg !1259
    #dbg_value(ptr %37, !631, !DIExpression(), !1242)
  store i16 %33, ptr %32, align 2, !dbg !1260
    #dbg_value(i32 %20, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1242)
  %38 = icmp eq i32 %20, 28, !dbg !1261
  br i1 %38, label %50, label %39, !dbg !1262, !llvm.loop !1263

39:                                               ; preds = %35
    #dbg_value(i32 %20, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1242)
    #dbg_value(ptr addrspace(271) %36, !634, !DIExpression(), !1242)
    #dbg_value(ptr %37, !631, !DIExpression(), !1242)
  %40 = load i16, ptr addrspace(271) %36, align 2, !dbg !1245
  %41 = icmp eq i16 %40, 44, !dbg !1266
  br i1 %41, label %50, label %42, !dbg !1267

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !1268
    #dbg_value(ptr addrspace(271) %43, !634, !DIExpression(), !1242)
  %44 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !1269
    #dbg_value(ptr %44, !631, !DIExpression(), !1242)
  store i16 %40, ptr %37, align 2, !dbg !1270
  %45 = add nuw nsw i32 %20, 4, !dbg !1271
    #dbg_value(i32 %45, !635, !DIExpression(), !1242)
  br label %19, !dbg !1272

46:                                               ; preds = %30
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4
  br label %50, !dbg !1273

48:                                               ; preds = %25
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2
  br label %50, !dbg !1273

50:                                               ; preds = %19, %35, %39, %48, %46
  %51 = phi ptr [ %37, %35 ], [ %27, %48 ], [ %32, %46 ], [ %37, %39 ], [ %22, %19 ]
  %52 = phi ptr addrspace(271) [ %36, %35 ], [ %49, %48 ], [ %47, %46 ], [ %36, %39 ], [ %21, %19 ], !dbg !1242
  store i16 0, ptr %51, align 2, !dbg !1273
    #dbg_value(ptr addrspace(271) %52, !1220, !DIExpression(), !1233)
    #dbg_value(ptr addrspace(271) %52, !1220, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1233)
  %53 = getelementptr inbounds nuw i8, ptr %10, i64 64, !dbg !1274
    #dbg_value(ptr poison, !630, !DIExpression(), !1275)
    #dbg_value(ptr %53, !631, !DIExpression(), !1275)
    #dbg_value(i32 31, !632, !DIExpression(), !1275)
    #dbg_value(i16 44, !633, !DIExpression(), !1275)
    #dbg_value(ptr addrspace(271) %52, !634, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1275)
    #dbg_value(i32 0, !635, !DIExpression(), !1275)
  br label %54, !dbg !1277

54:                                               ; preds = %78, %50
  %55 = phi i32 [ 0, %50 ], [ %80, %78 ]
  %56 = phi ptr addrspace(271) [ %52, %50 ], [ %72, %78 ]
  %57 = phi ptr [ %53, %50 ], [ %79, %78 ]
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 2, !dbg !1233
    #dbg_value(i32 %55, !635, !DIExpression(), !1275)
    #dbg_value(ptr addrspace(271) %58, !634, !DIExpression(), !1275)
    #dbg_value(ptr %57, !631, !DIExpression(), !1275)
  %59 = load i16, ptr addrspace(271) %58, align 2, !dbg !1278
  %60 = icmp eq i16 %59, 44, !dbg !1279
  br i1 %60, label %85, label %61, !dbg !1280

61:                                               ; preds = %54
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !1281
    #dbg_value(ptr addrspace(271) %62, !634, !DIExpression(), !1275)
  %63 = getelementptr inbounds nuw i8, ptr %57, i64 2, !dbg !1282
    #dbg_value(ptr %63, !631, !DIExpression(), !1275)
  store i16 %59, ptr %57, align 2, !dbg !1283
    #dbg_value(i32 %55, !635, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1275)
  %64 = load i16, ptr addrspace(271) %62, align 2, !dbg !1278
  %65 = icmp eq i16 %64, 44, !dbg !1284
  br i1 %65, label %83, label %66, !dbg !1285

66:                                               ; preds = %61
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 6, !dbg !1286
    #dbg_value(ptr addrspace(271) %67, !634, !DIExpression(), !1275)
  %68 = getelementptr inbounds nuw i8, ptr %57, i64 4, !dbg !1287
    #dbg_value(ptr %68, !631, !DIExpression(), !1275)
  store i16 %64, ptr %63, align 2, !dbg !1288
    #dbg_value(i32 %55, !635, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1275)
  %69 = load i16, ptr addrspace(271) %67, align 2, !dbg !1278
  %70 = icmp eq i16 %69, 44, !dbg !1289
  br i1 %70, label %81, label %71, !dbg !1290

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 8, !dbg !1291
    #dbg_value(ptr addrspace(271) %72, !634, !DIExpression(), !1275)
  %73 = getelementptr inbounds nuw i8, ptr %57, i64 6, !dbg !1292
    #dbg_value(ptr %73, !631, !DIExpression(), !1275)
  store i16 %69, ptr %68, align 2, !dbg !1293
    #dbg_value(i32 %55, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1275)
  %74 = icmp eq i32 %55, 28, !dbg !1294
  br i1 %74, label %87, label %75, !dbg !1295, !llvm.loop !1296

75:                                               ; preds = %71
    #dbg_value(i32 %55, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1275)
    #dbg_value(ptr addrspace(271) %72, !634, !DIExpression(), !1275)
    #dbg_value(ptr %73, !631, !DIExpression(), !1275)
  %76 = load i16, ptr addrspace(271) %72, align 2, !dbg !1278
  %77 = icmp eq i16 %76, 44, !dbg !1299
  br i1 %77, label %87, label %78, !dbg !1300

78:                                               ; preds = %75
    #dbg_value(ptr addrspace(271) %72, !634, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1275)
  %79 = getelementptr inbounds nuw i8, ptr %57, i64 8, !dbg !1301
    #dbg_value(ptr %79, !631, !DIExpression(), !1275)
  store i16 %76, ptr %73, align 2, !dbg !1302
  %80 = add nuw nsw i32 %55, 4, !dbg !1303
    #dbg_value(i32 %80, !635, !DIExpression(), !1275)
  br label %54, !dbg !1304

81:                                               ; preds = %66
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 6
  br label %87, !dbg !1305

83:                                               ; preds = %61
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4
  br label %87, !dbg !1305

85:                                               ; preds = %54
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 2
  br label %87, !dbg !1305

87:                                               ; preds = %71, %75, %85, %83, %81
  %88 = phi ptr [ %57, %85 ], [ %63, %83 ], [ %68, %81 ], [ %73, %75 ], [ %73, %71 ]
  %89 = phi ptr addrspace(271) [ %86, %85 ], [ %84, %83 ], [ %82, %81 ], [ %72, %75 ], [ %72, %71 ], !dbg !1275
  store i16 0, ptr %88, align 2, !dbg !1305
    #dbg_value(ptr addrspace(271) %89, !1220, !DIExpression(), !1233)
    #dbg_value(ptr addrspace(271) %89, !1220, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1233)
  %90 = getelementptr inbounds nuw i8, ptr %10, i64 128, !dbg !1306
    #dbg_value(ptr poison, !630, !DIExpression(), !1307)
    #dbg_value(ptr %90, !631, !DIExpression(), !1307)
    #dbg_value(i32 31, !632, !DIExpression(), !1307)
    #dbg_value(i16 44, !633, !DIExpression(), !1307)
    #dbg_value(ptr addrspace(271) %89, !634, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1307)
    #dbg_value(i32 0, !635, !DIExpression(), !1307)
  br label %91, !dbg !1309

91:                                               ; preds = %115, %87
  %92 = phi i32 [ 0, %87 ], [ %117, %115 ]
  %93 = phi ptr addrspace(271) [ %89, %87 ], [ %109, %115 ]
  %94 = phi ptr [ %90, %87 ], [ %116, %115 ]
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 2, !dbg !1233
    #dbg_value(i32 %92, !635, !DIExpression(), !1307)
    #dbg_value(ptr addrspace(271) %95, !634, !DIExpression(), !1307)
    #dbg_value(ptr %94, !631, !DIExpression(), !1307)
  %96 = load i16, ptr addrspace(271) %95, align 2, !dbg !1310
  %97 = icmp eq i16 %96, 44, !dbg !1311
  br i1 %97, label %122, label %98, !dbg !1312

98:                                               ; preds = %91
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !1313
    #dbg_value(ptr addrspace(271) %99, !634, !DIExpression(), !1307)
  %100 = getelementptr inbounds nuw i8, ptr %94, i64 2, !dbg !1314
    #dbg_value(ptr %100, !631, !DIExpression(), !1307)
  store i16 %96, ptr %94, align 2, !dbg !1315
    #dbg_value(i32 %92, !635, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1307)
  %101 = load i16, ptr addrspace(271) %99, align 2, !dbg !1310
  %102 = icmp eq i16 %101, 44, !dbg !1316
  br i1 %102, label %120, label %103, !dbg !1317

103:                                              ; preds = %98
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 6, !dbg !1318
    #dbg_value(ptr addrspace(271) %104, !634, !DIExpression(), !1307)
  %105 = getelementptr inbounds nuw i8, ptr %94, i64 4, !dbg !1319
    #dbg_value(ptr %105, !631, !DIExpression(), !1307)
  store i16 %101, ptr %100, align 2, !dbg !1320
    #dbg_value(i32 %92, !635, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1307)
  %106 = load i16, ptr addrspace(271) %104, align 2, !dbg !1310
  %107 = icmp eq i16 %106, 44, !dbg !1321
  br i1 %107, label %118, label %108, !dbg !1322

108:                                              ; preds = %103
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 8, !dbg !1323
    #dbg_value(ptr addrspace(271) %109, !634, !DIExpression(), !1307)
  %110 = getelementptr inbounds nuw i8, ptr %94, i64 6, !dbg !1324
    #dbg_value(ptr %110, !631, !DIExpression(), !1307)
  store i16 %106, ptr %105, align 2, !dbg !1325
    #dbg_value(i32 %92, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1307)
  %111 = icmp eq i32 %92, 28, !dbg !1326
  br i1 %111, label %124, label %112, !dbg !1327, !llvm.loop !1328

112:                                              ; preds = %108
    #dbg_value(i32 %92, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1307)
    #dbg_value(ptr addrspace(271) %109, !634, !DIExpression(), !1307)
    #dbg_value(ptr %110, !631, !DIExpression(), !1307)
  %113 = load i16, ptr addrspace(271) %109, align 2, !dbg !1310
  %114 = icmp eq i16 %113, 44, !dbg !1331
  br i1 %114, label %124, label %115, !dbg !1332

115:                                              ; preds = %112
    #dbg_value(ptr addrspace(271) %109, !634, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1307)
  %116 = getelementptr inbounds nuw i8, ptr %94, i64 8, !dbg !1333
    #dbg_value(ptr %116, !631, !DIExpression(), !1307)
  store i16 %113, ptr %110, align 2, !dbg !1334
  %117 = add nuw nsw i32 %92, 4, !dbg !1335
    #dbg_value(i32 %117, !635, !DIExpression(), !1307)
  br label %91, !dbg !1336

118:                                              ; preds = %103
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 6
  br label %124, !dbg !1337

120:                                              ; preds = %98
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4
  br label %124, !dbg !1337

122:                                              ; preds = %91
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 2
  br label %124, !dbg !1337

124:                                              ; preds = %108, %112, %122, %120, %118
  %125 = phi ptr [ %94, %122 ], [ %100, %120 ], [ %105, %118 ], [ %110, %112 ], [ %110, %108 ]
  %126 = phi ptr addrspace(271) [ %123, %122 ], [ %121, %120 ], [ %119, %118 ], [ %109, %112 ], [ %109, %108 ], !dbg !1307
  store i16 0, ptr %125, align 2, !dbg !1337
    #dbg_value(ptr addrspace(271) %126, !1220, !DIExpression(), !1233)
    #dbg_value(ptr addrspace(271) %126, !1220, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1233)
  %127 = getelementptr inbounds nuw i8, ptr %10, i64 192, !dbg !1338
    #dbg_value(ptr poison, !630, !DIExpression(), !1339)
    #dbg_value(ptr %127, !631, !DIExpression(), !1339)
    #dbg_value(i32 31, !632, !DIExpression(), !1339)
    #dbg_value(i16 62, !633, !DIExpression(), !1339)
    #dbg_value(ptr addrspace(271) %126, !634, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1339)
    #dbg_value(i32 0, !635, !DIExpression(), !1339)
  br label %128, !dbg !1341

128:                                              ; preds = %152, %124
  %129 = phi i32 [ 0, %124 ], [ %154, %152 ]
  %130 = phi ptr addrspace(271) [ %126, %124 ], [ %146, %152 ]
  %131 = phi ptr [ %127, %124 ], [ %153, %152 ]
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 2, !dbg !1233
    #dbg_value(i32 %129, !635, !DIExpression(), !1339)
    #dbg_value(ptr addrspace(271) %132, !634, !DIExpression(), !1339)
    #dbg_value(ptr %131, !631, !DIExpression(), !1339)
  %133 = load i16, ptr addrspace(271) %132, align 2, !dbg !1342
  %134 = icmp eq i16 %133, 62, !dbg !1343
  br i1 %134, label %159, label %135, !dbg !1344

135:                                              ; preds = %128
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 4, !dbg !1345
    #dbg_value(ptr addrspace(271) %136, !634, !DIExpression(), !1339)
  %137 = getelementptr inbounds nuw i8, ptr %131, i64 2, !dbg !1346
    #dbg_value(ptr %137, !631, !DIExpression(), !1339)
  store i16 %133, ptr %131, align 2, !dbg !1347
    #dbg_value(i32 %129, !635, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1339)
  %138 = load i16, ptr addrspace(271) %136, align 2, !dbg !1342
  %139 = icmp eq i16 %138, 62, !dbg !1348
  br i1 %139, label %157, label %140, !dbg !1349

140:                                              ; preds = %135
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 6, !dbg !1350
    #dbg_value(ptr addrspace(271) %141, !634, !DIExpression(), !1339)
  %142 = getelementptr inbounds nuw i8, ptr %131, i64 4, !dbg !1351
    #dbg_value(ptr %142, !631, !DIExpression(), !1339)
  store i16 %138, ptr %137, align 2, !dbg !1352
    #dbg_value(i32 %129, !635, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1339)
  %143 = load i16, ptr addrspace(271) %141, align 2, !dbg !1342
  %144 = icmp eq i16 %143, 62, !dbg !1353
  br i1 %144, label %155, label %145, !dbg !1354

145:                                              ; preds = %140
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 8, !dbg !1355
    #dbg_value(ptr addrspace(271) %146, !634, !DIExpression(), !1339)
  %147 = getelementptr inbounds nuw i8, ptr %131, i64 6, !dbg !1356
    #dbg_value(ptr %147, !631, !DIExpression(), !1339)
  store i16 %143, ptr %142, align 2, !dbg !1357
    #dbg_value(i32 %129, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1339)
  %148 = icmp eq i32 %129, 28, !dbg !1358
  br i1 %148, label %161, label %149, !dbg !1359, !llvm.loop !1360

149:                                              ; preds = %145
    #dbg_value(i32 %129, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1339)
    #dbg_value(ptr addrspace(271) %146, !634, !DIExpression(), !1339)
    #dbg_value(ptr %147, !631, !DIExpression(), !1339)
  %150 = load i16, ptr addrspace(271) %146, align 2, !dbg !1342
  %151 = icmp eq i16 %150, 62, !dbg !1363
  br i1 %151, label %161, label %152, !dbg !1364

152:                                              ; preds = %149
    #dbg_value(ptr addrspace(271) %146, !634, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1339)
  %153 = getelementptr inbounds nuw i8, ptr %131, i64 8, !dbg !1365
    #dbg_value(ptr %153, !631, !DIExpression(), !1339)
  store i16 %150, ptr %147, align 2, !dbg !1366
  %154 = add nuw nsw i32 %129, 4, !dbg !1367
    #dbg_value(i32 %154, !635, !DIExpression(), !1339)
  br label %128, !dbg !1368

155:                                              ; preds = %140
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 6
  br label %161, !dbg !1369

157:                                              ; preds = %135
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 4
  br label %161, !dbg !1369

159:                                              ; preds = %128
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 2
  br label %161, !dbg !1369

161:                                              ; preds = %145, %149, %159, %157, %155
  %162 = phi ptr [ %131, %159 ], [ %137, %157 ], [ %142, %155 ], [ %147, %149 ], [ %147, %145 ]
  %163 = phi ptr addrspace(271) [ %160, %159 ], [ %158, %157 ], [ %156, %155 ], [ %146, %149 ], [ %146, %145 ], !dbg !1339
  store i16 0, ptr %162, align 2, !dbg !1369
    #dbg_value(ptr addrspace(271) %163, !1220, !DIExpression(), !1233)
  %164 = load i32, ptr addrspace(271) %18, align 4, !dbg !1370
    #dbg_value(i32 %164, !1222, !DIExpression(), !1233)
  %165 = sext i32 %164 to i64, !dbg !1371
  %166 = getelementptr inbounds [32 x i16], ptr %10, i64 %165, !dbg !1371
    #dbg_value(i32 %164, !343, !DIExpression(), !1372)
    #dbg_value(ptr %166, !342, !DIExpression(), !1372)
    #dbg_value(i32 0, !344, !DIExpression(), !1372)
  %167 = load i16, ptr %166, align 16, !dbg !1374
  %168 = icmp eq i16 %167, 0, !dbg !1375
  br i1 %168, label %569, label %169, !dbg !1376

169:                                              ; preds = %161
  %170 = getelementptr inbounds ptr addrspace(271), ptr @gFontIconTables, i64 %165, !dbg !1377
  %171 = load ptr addrspace(271), ptr %170, align 4
  %172 = load ptr addrspace(271), ptr addrspace(271) %171, align 4
  %173 = icmp eq ptr addrspace(271) %172, null
  br i1 %173, label %359, label %174, !dbg !1379

174:                                              ; preds = %169, %292
  %175 = phi ptr [ %299, %292 ], [ %166, %169 ]
  %176 = phi i32 [ %294, %292 ], [ 0, %169 ]
    #dbg_value(ptr %175, !342, !DIExpression(), !1372)
    #dbg_value(i32 %176, !344, !DIExpression(), !1372)
    #dbg_value(ptr %175, !358, !DIExpression(), !1380)
    #dbg_value(i32 %164, !359, !DIExpression(), !1380)
    #dbg_value(ptr addrspace(271) %171, !360, !DIExpression(), !1380)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !1380)
  br label %177, !dbg !1381

177:                                              ; preds = %174, %208
  %178 = phi ptr addrspace(271) [ %211, %208 ], [ %172, %174 ]
  %179 = phi ptr addrspace(271) [ %210, %208 ], [ %171, %174 ]
  %180 = phi ptr addrspace(271) [ %209, %208 ], [ null, %174 ]
    #dbg_value(ptr addrspace(271) %179, !360, !DIExpression(), !1380)
    #dbg_value(ptr addrspace(271) %180, !361, !DIExpression(), !1380)
    #dbg_value(ptr addrspace(271) %178, !362, !DIExpression(), !1380)
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 8, !dbg !1382
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !1382
    #dbg_value(ptr %175, !369, !DIExpression(), !1383)
    #dbg_value(ptr poison, !374, !DIExpression(), !1383)
    #dbg_value(i32 %182, !375, !DIExpression(), !1383)
    #dbg_value(i32 1, !376, !DIExpression(), !1383)
    #dbg_value(i32 0, !377, !DIExpression(), !1383)
  %183 = icmp sgt i32 %182, 0, !dbg !1385
  br i1 %183, label %184, label %200, !dbg !1386

184:                                              ; preds = %177
  %185 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !1387
    #dbg_value(ptr %185, !374, !DIExpression(), !1383)
  br label %186, !dbg !1388

186:                                              ; preds = %195, %184
  %187 = phi i32 [ %198, %195 ], [ 0, %184 ]
  %188 = phi ptr [ %197, %195 ], [ %175, %184 ]
  %189 = phi ptr [ %196, %195 ], [ %185, %184 ]
    #dbg_value(i32 %187, !377, !DIExpression(), !1383)
    #dbg_value(ptr %188, !369, !DIExpression(), !1383)
    #dbg_value(ptr %189, !374, !DIExpression(), !1383)
  %190 = load i16, ptr %188, align 2, !dbg !1389
  %191 = icmp eq i16 %190, 0, !dbg !1390
  br i1 %191, label %208, label %192, !dbg !1391

192:                                              ; preds = %186
    #dbg_value(ptr %188, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1383)
    #dbg_value(ptr %189, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1383)
  %193 = load i16, ptr %189, align 2, !dbg !1392
  %194 = icmp eq i16 %190, %193, !dbg !1393
  br i1 %194, label %195, label %208, !dbg !1394

195:                                              ; preds = %192
  %196 = getelementptr inbounds nuw i8, ptr %189, i64 2, !dbg !1395
    #dbg_value(ptr %196, !374, !DIExpression(), !1383)
  %197 = getelementptr inbounds nuw i8, ptr %188, i64 2, !dbg !1396
    #dbg_value(ptr %197, !369, !DIExpression(), !1383)
  %198 = add nuw nsw i32 %187, 1, !dbg !1397
    #dbg_value(i32 %198, !377, !DIExpression(), !1383)
  %199 = icmp eq i32 %198, %182, !dbg !1398
  br i1 %199, label %200, label %186, !dbg !1399, !llvm.loop !1400

200:                                              ; preds = %195, %177
    #dbg_value(i32 1, !376, !DIExpression(), !1383)
  %201 = icmp eq ptr addrspace(271) %180, null, !dbg !1402
  br i1 %201, label %207, label %202, !dbg !1403

202:                                              ; preds = %200
  %203 = load ptr addrspace(271), ptr addrspace(271) %180, align 4, !dbg !1404
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 8, !dbg !1405
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !1405
  %206 = icmp slt i32 %205, %182, !dbg !1406
  br i1 %206, label %207, label %208, !dbg !1407

207:                                              ; preds = %202, %200
    #dbg_value(ptr addrspace(271) %179, !361, !DIExpression(), !1380)
  br label %208, !dbg !1408

208:                                              ; preds = %192, %186, %207, %202
  %209 = phi ptr addrspace(271) [ %179, %207 ], [ %180, %202 ], [ %180, %186 ], [ %180, %192 ], !dbg !1380
    #dbg_value(ptr addrspace(271) %209, !361, !DIExpression(), !1380)
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 12, !dbg !1409
    #dbg_value(ptr addrspace(271) %210, !360, !DIExpression(), !1380)
  %211 = load ptr addrspace(271), ptr addrspace(271) %210, align 4, !dbg !1410
  %212 = icmp eq ptr addrspace(271) %211, null, !dbg !1411
  br i1 %212, label %213, label %177, !dbg !1412, !llvm.loop !1413

213:                                              ; preds = %208
    #dbg_value(ptr addrspace(271) %209, !345, !DIExpression(), !1372)
  %214 = icmp eq ptr addrspace(271) %209, null, !dbg !1415
  br i1 %214, label %302, label %215, !dbg !1416

215:                                              ; preds = %213
  %216 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !1417
    #dbg_value(ptr %216, !308, !DIExpression(), !1418)
    #dbg_value(i32 0, !309, !DIExpression(), !1418)
    #dbg_value(i32 0, !310, !DIExpression(), !1418)
  %217 = getelementptr inbounds nuw i8, ptr %216, i64 4
  %218 = load ptr addrspace(271), ptr %217, align 4
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 4
  %220 = load i16, ptr addrspace(271) %219, align 2
  %221 = zext i16 %220 to i32
  %222 = icmp eq i16 %220, 0, !dbg !1420
  br i1 %222, label %292, label %223, !dbg !1421

223:                                              ; preds = %215
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 6
  %225 = and i32 %221, 7, !dbg !1422
  %226 = icmp ult i16 %220, 8, !dbg !1422
  br i1 %226, label %277, label %227, !dbg !1422

227:                                              ; preds = %223
  %228 = and i32 %221, 65528, !dbg !1421
  br label %229, !dbg !1421

229:                                              ; preds = %229, %227
  %230 = phi i32 [ 0, %227 ], [ %272, %229 ]
  %231 = phi i32 [ 0, %227 ], [ %271, %229 ]
  %232 = phi i32 [ 0, %227 ], [ %273, %229 ]
    #dbg_value(i32 %230, !310, !DIExpression(), !1418)
    #dbg_value(i32 %231, !309, !DIExpression(), !1418)
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %230, !dbg !1423
  %234 = load i8, ptr addrspace(271) %233, align 1, !dbg !1423
  %235 = sext i8 %234 to i32, !dbg !1423
  %236 = add nsw i32 %231, %235, !dbg !1424
    #dbg_value(i32 %236, !309, !DIExpression(), !1418)
    #dbg_value(i32 %230, !310, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1418)
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %230, !dbg !1423
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 1, !dbg !1423
  %239 = load i8, ptr addrspace(271) %238, align 1, !dbg !1423
  %240 = sext i8 %239 to i32, !dbg !1423
  %241 = add nsw i32 %236, %240, !dbg !1425
    #dbg_value(i32 %241, !309, !DIExpression(), !1418)
    #dbg_value(i32 %230, !310, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1418)
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %230, !dbg !1423
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 2, !dbg !1423
  %244 = load i8, ptr addrspace(271) %243, align 1, !dbg !1423
  %245 = sext i8 %244 to i32, !dbg !1423
  %246 = add nsw i32 %241, %245, !dbg !1426
    #dbg_value(i32 %246, !309, !DIExpression(), !1418)
    #dbg_value(i32 %230, !310, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1418)
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %230, !dbg !1423
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 3, !dbg !1423
  %249 = load i8, ptr addrspace(271) %248, align 1, !dbg !1423
  %250 = sext i8 %249 to i32, !dbg !1423
  %251 = add nsw i32 %246, %250, !dbg !1427
    #dbg_value(i32 %251, !309, !DIExpression(), !1418)
    #dbg_value(i32 %230, !310, !DIExpression(DW_OP_constu, 4, DW_OP_or, DW_OP_stack_value), !1418)
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %230, !dbg !1423
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 4, !dbg !1423
  %254 = load i8, ptr addrspace(271) %253, align 1, !dbg !1423
  %255 = sext i8 %254 to i32, !dbg !1423
  %256 = add nsw i32 %251, %255, !dbg !1428
    #dbg_value(i32 %256, !309, !DIExpression(), !1418)
    #dbg_value(i32 %230, !310, !DIExpression(DW_OP_constu, 5, DW_OP_or, DW_OP_stack_value), !1418)
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %230, !dbg !1423
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 5, !dbg !1423
  %259 = load i8, ptr addrspace(271) %258, align 1, !dbg !1423
  %260 = sext i8 %259 to i32, !dbg !1423
  %261 = add nsw i32 %256, %260, !dbg !1429
    #dbg_value(i32 %261, !309, !DIExpression(), !1418)
    #dbg_value(i32 %230, !310, !DIExpression(DW_OP_constu, 6, DW_OP_or, DW_OP_stack_value), !1418)
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %230, !dbg !1423
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 6, !dbg !1423
  %264 = load i8, ptr addrspace(271) %263, align 1, !dbg !1423
  %265 = sext i8 %264 to i32, !dbg !1423
  %266 = add nsw i32 %261, %265, !dbg !1430
    #dbg_value(i32 %266, !309, !DIExpression(), !1418)
    #dbg_value(i32 %230, !310, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !1418)
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %230, !dbg !1423
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 7, !dbg !1423
  %269 = load i8, ptr addrspace(271) %268, align 1, !dbg !1423
  %270 = sext i8 %269 to i32, !dbg !1423
  %271 = add nsw i32 %266, %270, !dbg !1431
    #dbg_value(i32 %271, !309, !DIExpression(), !1418)
  %272 = add nuw nsw i32 %230, 8, !dbg !1432
    #dbg_value(i32 %272, !310, !DIExpression(), !1418)
  %273 = add i32 %232, 8, !dbg !1433
  %274 = icmp eq i32 %273, %228, !dbg !1433
  br i1 %274, label %275, label %229, !dbg !1433, !llvm.loop !1434

275:                                              ; preds = %229
  %276 = icmp eq i32 %225, 0, !dbg !1422
  br i1 %276, label %292, label %277, !dbg !1422

277:                                              ; preds = %275, %223
  %278 = phi i32 [ 0, %223 ], [ %272, %275 ]
  %279 = phi i32 [ 0, %223 ], [ %271, %275 ]
  %280 = icmp ne i32 %225, 0, !dbg !1436
  tail call void @llvm.assume(i1 %280), !dbg !1436
  br label %281, !dbg !1436

281:                                              ; preds = %281, %277
  %282 = phi i32 [ %278, %277 ], [ %289, %281 ]
  %283 = phi i32 [ %279, %277 ], [ %288, %281 ]
  %284 = phi i32 [ 0, %277 ], [ %290, %281 ]
    #dbg_value(i32 %282, !310, !DIExpression(), !1418)
    #dbg_value(i32 %283, !309, !DIExpression(), !1418)
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 %282, !dbg !1423
  %286 = load i8, ptr addrspace(271) %285, align 1, !dbg !1423
  %287 = sext i8 %286 to i32, !dbg !1423
  %288 = add nsw i32 %283, %287, !dbg !1437
    #dbg_value(i32 %288, !309, !DIExpression(), !1418)
  %289 = add nuw nsw i32 %282, 1, !dbg !1438
    #dbg_value(i32 %289, !310, !DIExpression(), !1418)
  %290 = add i32 %284, 1, !dbg !1439
  %291 = icmp eq i32 %290, %225, !dbg !1439
  br i1 %291, label %292, label %281, !dbg !1439, !llvm.loop !1440

292:                                              ; preds = %275, %281, %215
  %293 = phi i32 [ 0, %215 ], [ %271, %275 ], [ %288, %281 ], !dbg !1418
  %294 = add nsw i32 %293, %176, !dbg !1441
    #dbg_value(i32 %294, !344, !DIExpression(), !1372)
  %295 = load ptr addrspace(271), ptr addrspace(271) %209, align 4, !dbg !1442
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 8, !dbg !1443
  %297 = load i32, ptr addrspace(271) %296, align 4, !dbg !1443
  %298 = sext i32 %297 to i64, !dbg !1444
  %299 = getelementptr inbounds i16, ptr %175, i64 %298, !dbg !1445
    #dbg_value(ptr %299, !342, !DIExpression(), !1372)
  %300 = load i16, ptr %299, align 2, !dbg !1374
  %301 = icmp eq i16 %300, 0, !dbg !1446
  br i1 %301, label %302, label %174, !dbg !1447, !llvm.loop !1448

302:                                              ; preds = %213, %292
  %303 = phi i32 [ %294, %292 ], [ %176, %213 ]
  br label %304, !dbg !1451

304:                                              ; preds = %302, %345
  %305 = phi ptr [ %356, %345 ], [ %166, %302 ]
  %306 = phi i32 [ %351, %345 ], [ 0, %302 ]
    #dbg_value(ptr %305, !498, !DIExpression(), !1454)
    #dbg_value(i32 %306, !500, !DIExpression(), !1454)
    #dbg_value(ptr %305, !358, !DIExpression(), !1455)
    #dbg_value(i32 %164, !359, !DIExpression(), !1455)
    #dbg_value(ptr addrspace(271) %171, !360, !DIExpression(), !1455)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !1455)
  br label %307, !dbg !1456

307:                                              ; preds = %304, %338
  %308 = phi ptr addrspace(271) [ %341, %338 ], [ %172, %304 ]
  %309 = phi ptr addrspace(271) [ %340, %338 ], [ %171, %304 ]
  %310 = phi ptr addrspace(271) [ %339, %338 ], [ null, %304 ]
    #dbg_value(ptr addrspace(271) %309, !360, !DIExpression(), !1455)
    #dbg_value(ptr addrspace(271) %310, !361, !DIExpression(), !1455)
    #dbg_value(ptr addrspace(271) %308, !362, !DIExpression(), !1455)
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 8, !dbg !1457
  %312 = load i32, ptr addrspace(271) %311, align 4, !dbg !1457
    #dbg_value(ptr %305, !369, !DIExpression(), !1458)
    #dbg_value(ptr poison, !374, !DIExpression(), !1458)
    #dbg_value(i32 %312, !375, !DIExpression(), !1458)
    #dbg_value(i32 1, !376, !DIExpression(), !1458)
    #dbg_value(i32 0, !377, !DIExpression(), !1458)
  %313 = icmp sgt i32 %312, 0, !dbg !1460
  br i1 %313, label %314, label %330, !dbg !1461

314:                                              ; preds = %307
  %315 = addrspacecast ptr addrspace(271) %308 to ptr, !dbg !1462
    #dbg_value(ptr %315, !374, !DIExpression(), !1458)
  br label %316, !dbg !1463

316:                                              ; preds = %325, %314
  %317 = phi i32 [ %328, %325 ], [ 0, %314 ]
  %318 = phi ptr [ %327, %325 ], [ %305, %314 ]
  %319 = phi ptr [ %326, %325 ], [ %315, %314 ]
    #dbg_value(i32 %317, !377, !DIExpression(), !1458)
    #dbg_value(ptr %318, !369, !DIExpression(), !1458)
    #dbg_value(ptr %319, !374, !DIExpression(), !1458)
  %320 = load i16, ptr %318, align 2, !dbg !1464
  %321 = icmp eq i16 %320, 0, !dbg !1465
  br i1 %321, label %338, label %322, !dbg !1466

322:                                              ; preds = %316
    #dbg_value(ptr %318, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1458)
    #dbg_value(ptr %319, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1458)
  %323 = load i16, ptr %319, align 2, !dbg !1467
  %324 = icmp eq i16 %320, %323, !dbg !1468
  br i1 %324, label %325, label %338, !dbg !1469

325:                                              ; preds = %322
  %326 = getelementptr inbounds nuw i8, ptr %319, i64 2, !dbg !1470
    #dbg_value(ptr %326, !374, !DIExpression(), !1458)
  %327 = getelementptr inbounds nuw i8, ptr %318, i64 2, !dbg !1471
    #dbg_value(ptr %327, !369, !DIExpression(), !1458)
  %328 = add nuw nsw i32 %317, 1, !dbg !1472
    #dbg_value(i32 %328, !377, !DIExpression(), !1458)
  %329 = icmp eq i32 %328, %312, !dbg !1473
  br i1 %329, label %330, label %316, !dbg !1474, !llvm.loop !1475

330:                                              ; preds = %325, %307
    #dbg_value(i32 1, !376, !DIExpression(), !1458)
  %331 = icmp eq ptr addrspace(271) %310, null, !dbg !1477
  br i1 %331, label %337, label %332, !dbg !1478

332:                                              ; preds = %330
  %333 = load ptr addrspace(271), ptr addrspace(271) %310, align 4, !dbg !1479
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 8, !dbg !1480
  %335 = load i32, ptr addrspace(271) %334, align 4, !dbg !1480
  %336 = icmp slt i32 %335, %312, !dbg !1481
  br i1 %336, label %337, label %338, !dbg !1482

337:                                              ; preds = %332, %330
    #dbg_value(ptr addrspace(271) %309, !361, !DIExpression(), !1455)
  br label %338, !dbg !1483

338:                                              ; preds = %322, %316, %337, %332
  %339 = phi ptr addrspace(271) [ %309, %337 ], [ %310, %332 ], [ %310, %316 ], [ %310, %322 ], !dbg !1455
    #dbg_value(ptr addrspace(271) %339, !361, !DIExpression(), !1455)
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 12, !dbg !1484
    #dbg_value(ptr addrspace(271) %340, !360, !DIExpression(), !1455)
  %341 = load ptr addrspace(271), ptr addrspace(271) %340, align 4, !dbg !1485
  %342 = icmp eq ptr addrspace(271) %341, null, !dbg !1486
  br i1 %342, label %343, label %307, !dbg !1487, !llvm.loop !1488

343:                                              ; preds = %338
    #dbg_value(ptr addrspace(271) %339, !501, !DIExpression(), !1454)
  %344 = icmp eq ptr addrspace(271) %339, null, !dbg !1490
  br i1 %344, label %359, label %345, !dbg !1491

345:                                              ; preds = %343
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 4, !dbg !1492
  %347 = load ptr addrspace(271), ptr addrspace(271) %346, align 4, !dbg !1492
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 1, !dbg !1493
  %349 = load i8, ptr addrspace(271) %348, align 1, !dbg !1493
  %350 = zext i8 %349 to i32, !dbg !1494
  %351 = tail call i32 @llvm.umax.i32(i32 %306, i32 %350), !dbg !1495
    #dbg_value(i32 %351, !500, !DIExpression(), !1454)
  %352 = load ptr addrspace(271), ptr addrspace(271) %339, align 4, !dbg !1496
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 8, !dbg !1497
  %354 = load i32, ptr addrspace(271) %353, align 4, !dbg !1497
  %355 = sext i32 %354 to i64, !dbg !1498
  %356 = getelementptr inbounds i16, ptr %305, i64 %355, !dbg !1499
    #dbg_value(ptr %356, !498, !DIExpression(), !1454)
  %357 = load i16, ptr %356, align 2, !dbg !1500
  %358 = icmp eq i16 %357, 0, !dbg !1501
  br i1 %358, label %359, label %304, !dbg !1502, !llvm.loop !1503

359:                                              ; preds = %343, %345, %169
  %360 = phi i32 [ 0, %169 ], [ %351, %345 ], [ %306, %343 ]
  %361 = phi i32 [ 0, %169 ], [ %303, %345 ], [ %303, %343 ]
  %362 = addrspacecast ptr %166 to ptr addrspace(271), !dbg !1506
    #dbg_value(ptr addrspace(271) %362, !1226, !DIExpression(), !1233)
  %363 = getelementptr inbounds ptr addrspace(271), ptr @gFontIconTables, i64 %165
  %364 = add nsw i32 %360, -128
  %365 = sdiv i32 %364, 2
  %366 = add nsw i32 %365, -6
  %367 = add nsw i32 %360, -64
  %368 = sdiv i32 %367, 2
  %369 = add nsw i32 %360, -32
  %370 = sdiv i32 %369, 2
  %371 = add nsw i32 %370, -6
  %372 = icmp eq i32 %8, 0
  %373 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %374 = getelementptr inbounds nuw i8, ptr %2, i64 24
  br label %375, !dbg !1507

375:                                              ; preds = %359, %551
  %376 = phi i32 [ 0, %359 ], [ %531, %551 ]
  %377 = phi ptr addrspace(271) [ %362, %359 ], [ %566, %551 ]
    #dbg_value(i32 %376, !1224, !DIExpression(), !1233)
    #dbg_value(ptr addrspace(271) %377, !1226, !DIExpression(), !1233)
  %378 = addrspacecast ptr addrspace(271) %377 to ptr, !dbg !1508
    #dbg_value(ptr %378, !358, !DIExpression(), !1511)
    #dbg_value(i32 %164, !359, !DIExpression(), !1511)
  %379 = load ptr addrspace(271), ptr %363, align 4, !dbg !1513
    #dbg_value(ptr addrspace(271) %379, !360, !DIExpression(), !1511)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !1511)
  %380 = load ptr addrspace(271), ptr addrspace(271) %379, align 4, !dbg !1514
  %381 = icmp eq ptr addrspace(271) %380, null, !dbg !1515
  br i1 %381, label %569, label %382, !dbg !1516

382:                                              ; preds = %375, %413
  %383 = phi ptr addrspace(271) [ %416, %413 ], [ %380, %375 ]
  %384 = phi ptr addrspace(271) [ %415, %413 ], [ %379, %375 ]
  %385 = phi ptr addrspace(271) [ %414, %413 ], [ null, %375 ]
    #dbg_value(ptr addrspace(271) %384, !360, !DIExpression(), !1511)
    #dbg_value(ptr addrspace(271) %385, !361, !DIExpression(), !1511)
    #dbg_value(ptr addrspace(271) %383, !362, !DIExpression(), !1511)
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 8, !dbg !1517
  %387 = load i32, ptr addrspace(271) %386, align 4, !dbg !1517
    #dbg_value(ptr %378, !369, !DIExpression(), !1518)
    #dbg_value(ptr poison, !374, !DIExpression(), !1518)
    #dbg_value(i32 %387, !375, !DIExpression(), !1518)
    #dbg_value(i32 1, !376, !DIExpression(), !1518)
    #dbg_value(i32 0, !377, !DIExpression(), !1518)
  %388 = icmp sgt i32 %387, 0, !dbg !1520
  br i1 %388, label %389, label %405, !dbg !1521

389:                                              ; preds = %382
  %390 = addrspacecast ptr addrspace(271) %383 to ptr, !dbg !1522
    #dbg_value(ptr %390, !374, !DIExpression(), !1518)
  br label %391, !dbg !1523

391:                                              ; preds = %400, %389
  %392 = phi i32 [ %403, %400 ], [ 0, %389 ]
  %393 = phi ptr [ %402, %400 ], [ %378, %389 ]
  %394 = phi ptr [ %401, %400 ], [ %390, %389 ]
    #dbg_value(i32 %392, !377, !DIExpression(), !1518)
    #dbg_value(ptr %393, !369, !DIExpression(), !1518)
    #dbg_value(ptr %394, !374, !DIExpression(), !1518)
  %395 = load i16, ptr %393, align 2, !dbg !1524
  %396 = icmp eq i16 %395, 0, !dbg !1525
  br i1 %396, label %413, label %397, !dbg !1526

397:                                              ; preds = %391
    #dbg_value(ptr %393, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1518)
    #dbg_value(ptr %394, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1518)
  %398 = load i16, ptr %394, align 2, !dbg !1527
  %399 = icmp eq i16 %395, %398, !dbg !1528
  br i1 %399, label %400, label %413, !dbg !1529

400:                                              ; preds = %397
  %401 = getelementptr inbounds nuw i8, ptr %394, i64 2, !dbg !1530
    #dbg_value(ptr %401, !374, !DIExpression(), !1518)
  %402 = getelementptr inbounds nuw i8, ptr %393, i64 2, !dbg !1531
    #dbg_value(ptr %402, !369, !DIExpression(), !1518)
  %403 = add nuw nsw i32 %392, 1, !dbg !1532
    #dbg_value(i32 %403, !377, !DIExpression(), !1518)
  %404 = icmp eq i32 %403, %387, !dbg !1533
  br i1 %404, label %405, label %391, !dbg !1534, !llvm.loop !1535

405:                                              ; preds = %400, %382
    #dbg_value(i32 1, !376, !DIExpression(), !1518)
  %406 = icmp eq ptr addrspace(271) %385, null, !dbg !1537
  br i1 %406, label %412, label %407, !dbg !1538

407:                                              ; preds = %405
  %408 = load ptr addrspace(271), ptr addrspace(271) %385, align 4, !dbg !1539
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 8, !dbg !1540
  %410 = load i32, ptr addrspace(271) %409, align 4, !dbg !1540
  %411 = icmp slt i32 %410, %387, !dbg !1541
  br i1 %411, label %412, label %413, !dbg !1542

412:                                              ; preds = %407, %405
    #dbg_value(ptr addrspace(271) %384, !361, !DIExpression(), !1511)
  br label %413, !dbg !1543

413:                                              ; preds = %397, %391, %412, %407
  %414 = phi ptr addrspace(271) [ %384, %412 ], [ %385, %407 ], [ %385, %391 ], [ %385, %397 ], !dbg !1511
    #dbg_value(ptr addrspace(271) %414, !361, !DIExpression(), !1511)
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %384, i32 12, !dbg !1544
    #dbg_value(ptr addrspace(271) %415, !360, !DIExpression(), !1511)
  %416 = load ptr addrspace(271), ptr addrspace(271) %415, align 4, !dbg !1514
  %417 = icmp eq ptr addrspace(271) %416, null, !dbg !1545
  br i1 %417, label %418, label %382, !dbg !1546, !llvm.loop !1547

418:                                              ; preds = %413
  %419 = addrspacecast ptr addrspace(271) %414 to ptr, !dbg !1550
    #dbg_value(ptr addrspace(271) %414, !1227, !DIExpression(), !1233)
  %420 = icmp eq ptr addrspace(271) %414, null, !dbg !1551
  br i1 %420, label %569, label %421, !dbg !1553

421:                                              ; preds = %418
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 4, !dbg !1554
  %423 = load ptr addrspace(271), ptr addrspace(271) %422, align 4, !dbg !1556
    #dbg_value(ptr addrspace(271) %423, !1228, !DIExpression(), !1233)
  %424 = load ptr addrspace(271), ptr addrspace(271) %414, align 4, !dbg !1557
    #dbg_value(ptr addrspace(271) %424, !1229, !DIExpression(), !1233)
  %425 = addrspacecast ptr addrspace(271) %423 to ptr, !dbg !1558
    #dbg_value(ptr %419, !568, !DIExpression(), !1559)
    #dbg_value(ptr %425, !569, !DIExpression(), !1559)
    #dbg_value(i32 %361, !570, !DIExpression(), !1559)
    #dbg_value(i32 %376, !571, !DIExpression(), !1559)
    #dbg_value(i32 0, !572, !DIExpression(), !1559)
  %426 = getelementptr inbounds nuw i8, ptr %425, i64 4, !dbg !1561
  %427 = load i16, ptr %426, align 2, !dbg !1561
  %428 = zext i16 %427 to i32, !dbg !1562
  %429 = icmp ugt i16 %427, 1, !dbg !1563
  br i1 %429, label %430, label %452, !dbg !1564

430:                                              ; preds = %421
  %431 = load i32, ptr @gFontIconFrame, align 4, !dbg !1565
  %432 = srem i32 %431, %361, !dbg !1566
  %433 = sub nsw i32 %432, %376, !dbg !1567
    #dbg_value(i32 %433, !573, !DIExpression(), !1559)
  %434 = icmp sgt i32 %433, 0, !dbg !1568
  br i1 %434, label %435, label %452, !dbg !1569

435:                                              ; preds = %430
    #dbg_value(i32 0, !574, !DIExpression(), !1559)
    #dbg_value(i32 %428, !576, !DIExpression(), !1559)
  %436 = add nsw i32 %428, -1, !dbg !1570
    #dbg_value(i32 %436, !572, !DIExpression(), !1559)
    #dbg_value(i32 0, !575, !DIExpression(), !1559)
  %437 = getelementptr inbounds nuw i8, ptr %425, i64 6, !dbg !1571
  %438 = zext i16 %427 to i64, !dbg !1572
  br label %439, !dbg !1573

439:                                              ; preds = %447, %435
  %440 = phi i64 [ 0, %435 ], [ %448, %447 ]
  %441 = phi i32 [ 0, %435 ], [ %445, %447 ]
    #dbg_value(i64 %440, !575, !DIExpression(), !1559)
    #dbg_value(i32 %441, !574, !DIExpression(), !1559)
  %442 = getelementptr inbounds nuw i8, ptr %437, i64 %440, !dbg !1574
  %443 = load i8, ptr %442, align 1, !dbg !1574
  %444 = sext i8 %443 to i32, !dbg !1574
  %445 = add nsw i32 %441, %444, !dbg !1575
  %446 = icmp slt i32 %433, %445, !dbg !1576
  br i1 %446, label %450, label %447, !dbg !1577

447:                                              ; preds = %439
    #dbg_value(i32 %445, !574, !DIExpression(), !1559)
  %448 = add nuw nsw i64 %440, 1, !dbg !1578
    #dbg_value(i64 %448, !575, !DIExpression(), !1559)
  %449 = icmp eq i64 %448, %438, !dbg !1572
  br i1 %449, label %452, label %439, !dbg !1579, !llvm.loop !1580

450:                                              ; preds = %439
  %451 = trunc nuw nsw i64 %440 to i32
  br label %452, !dbg !1583

452:                                              ; preds = %447, %421, %430, %450
  %453 = phi i32 [ 0, %421 ], [ 0, %430 ], [ %451, %450 ], [ %436, %447 ], !dbg !1559
    #dbg_value(i32 %453, !572, !DIExpression(), !1559)
    #dbg_value(i32 %453, !1230, !DIExpression(), !1233)
    #dbg_value(ptr %419, !308, !DIExpression(), !1584)
    #dbg_value(i32 0, !309, !DIExpression(), !1584)
    #dbg_value(i32 0, !310, !DIExpression(), !1584)
  %454 = getelementptr inbounds nuw i8, ptr %419, i64 4
  %455 = load ptr addrspace(271), ptr %454, align 4
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %455, i32 4
  %457 = load i16, ptr addrspace(271) %456, align 2
  %458 = zext i16 %457 to i32
  %459 = icmp eq i16 %457, 0, !dbg !1586
  br i1 %459, label %529, label %460, !dbg !1587

460:                                              ; preds = %452
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %455, i32 6
  %462 = and i32 %458, 7, !dbg !1588
  %463 = icmp ult i16 %457, 8, !dbg !1588
  br i1 %463, label %514, label %464, !dbg !1588

464:                                              ; preds = %460
  %465 = and i32 %458, 65528, !dbg !1587
  br label %466, !dbg !1587

466:                                              ; preds = %466, %464
  %467 = phi i32 [ 0, %464 ], [ %509, %466 ]
  %468 = phi i32 [ 0, %464 ], [ %508, %466 ]
  %469 = phi i32 [ 0, %464 ], [ %510, %466 ]
    #dbg_value(i32 %467, !310, !DIExpression(), !1584)
    #dbg_value(i32 %468, !309, !DIExpression(), !1584)
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %467, !dbg !1589
  %471 = load i8, ptr addrspace(271) %470, align 1, !dbg !1589
  %472 = sext i8 %471 to i32, !dbg !1589
  %473 = add nsw i32 %468, %472, !dbg !1590
    #dbg_value(i32 %473, !309, !DIExpression(), !1584)
    #dbg_value(i32 %467, !310, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1584)
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %467, !dbg !1589
  %475 = getelementptr inbounds nuw i8, ptr addrspace(271) %474, i32 1, !dbg !1589
  %476 = load i8, ptr addrspace(271) %475, align 1, !dbg !1589
  %477 = sext i8 %476 to i32, !dbg !1589
  %478 = add nsw i32 %473, %477, !dbg !1591
    #dbg_value(i32 %478, !309, !DIExpression(), !1584)
    #dbg_value(i32 %467, !310, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1584)
  %479 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %467, !dbg !1589
  %480 = getelementptr inbounds nuw i8, ptr addrspace(271) %479, i32 2, !dbg !1589
  %481 = load i8, ptr addrspace(271) %480, align 1, !dbg !1589
  %482 = sext i8 %481 to i32, !dbg !1589
  %483 = add nsw i32 %478, %482, !dbg !1592
    #dbg_value(i32 %483, !309, !DIExpression(), !1584)
    #dbg_value(i32 %467, !310, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1584)
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %467, !dbg !1589
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %484, i32 3, !dbg !1589
  %486 = load i8, ptr addrspace(271) %485, align 1, !dbg !1589
  %487 = sext i8 %486 to i32, !dbg !1589
  %488 = add nsw i32 %483, %487, !dbg !1593
    #dbg_value(i32 %488, !309, !DIExpression(), !1584)
    #dbg_value(i32 %467, !310, !DIExpression(DW_OP_constu, 4, DW_OP_or, DW_OP_stack_value), !1584)
  %489 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %467, !dbg !1589
  %490 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 4, !dbg !1589
  %491 = load i8, ptr addrspace(271) %490, align 1, !dbg !1589
  %492 = sext i8 %491 to i32, !dbg !1589
  %493 = add nsw i32 %488, %492, !dbg !1594
    #dbg_value(i32 %493, !309, !DIExpression(), !1584)
    #dbg_value(i32 %467, !310, !DIExpression(DW_OP_constu, 5, DW_OP_or, DW_OP_stack_value), !1584)
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %467, !dbg !1589
  %495 = getelementptr inbounds nuw i8, ptr addrspace(271) %494, i32 5, !dbg !1589
  %496 = load i8, ptr addrspace(271) %495, align 1, !dbg !1589
  %497 = sext i8 %496 to i32, !dbg !1589
  %498 = add nsw i32 %493, %497, !dbg !1595
    #dbg_value(i32 %498, !309, !DIExpression(), !1584)
    #dbg_value(i32 %467, !310, !DIExpression(DW_OP_constu, 6, DW_OP_or, DW_OP_stack_value), !1584)
  %499 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %467, !dbg !1589
  %500 = getelementptr inbounds nuw i8, ptr addrspace(271) %499, i32 6, !dbg !1589
  %501 = load i8, ptr addrspace(271) %500, align 1, !dbg !1589
  %502 = sext i8 %501 to i32, !dbg !1589
  %503 = add nsw i32 %498, %502, !dbg !1596
    #dbg_value(i32 %503, !309, !DIExpression(), !1584)
    #dbg_value(i32 %467, !310, !DIExpression(DW_OP_constu, 7, DW_OP_or, DW_OP_stack_value), !1584)
  %504 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %467, !dbg !1589
  %505 = getelementptr inbounds nuw i8, ptr addrspace(271) %504, i32 7, !dbg !1589
  %506 = load i8, ptr addrspace(271) %505, align 1, !dbg !1589
  %507 = sext i8 %506 to i32, !dbg !1589
  %508 = add nsw i32 %503, %507, !dbg !1597
    #dbg_value(i32 %508, !309, !DIExpression(), !1584)
  %509 = add nuw nsw i32 %467, 8, !dbg !1598
    #dbg_value(i32 %509, !310, !DIExpression(), !1584)
  %510 = add i32 %469, 8, !dbg !1599
  %511 = icmp eq i32 %510, %465, !dbg !1599
  br i1 %511, label %512, label %466, !dbg !1599, !llvm.loop !1600

512:                                              ; preds = %466
  %513 = icmp eq i32 %462, 0, !dbg !1588
  br i1 %513, label %529, label %514, !dbg !1588

514:                                              ; preds = %512, %460
  %515 = phi i32 [ 0, %460 ], [ %509, %512 ]
  %516 = phi i32 [ 0, %460 ], [ %508, %512 ]
  %517 = icmp ne i32 %462, 0, !dbg !1602
  tail call void @llvm.assume(i1 %517), !dbg !1602
  br label %518, !dbg !1602

518:                                              ; preds = %518, %514
  %519 = phi i32 [ %515, %514 ], [ %526, %518 ]
  %520 = phi i32 [ %516, %514 ], [ %525, %518 ]
  %521 = phi i32 [ 0, %514 ], [ %527, %518 ]
    #dbg_value(i32 %519, !310, !DIExpression(), !1584)
    #dbg_value(i32 %520, !309, !DIExpression(), !1584)
  %522 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 %519, !dbg !1589
  %523 = load i8, ptr addrspace(271) %522, align 1, !dbg !1589
  %524 = sext i8 %523 to i32, !dbg !1589
  %525 = add nsw i32 %520, %524, !dbg !1603
    #dbg_value(i32 %525, !309, !DIExpression(), !1584)
  %526 = add nuw nsw i32 %519, 1, !dbg !1604
    #dbg_value(i32 %526, !310, !DIExpression(), !1584)
  %527 = add i32 %521, 1, !dbg !1605
  %528 = icmp eq i32 %527, %462, !dbg !1605
  br i1 %528, label %529, label %518, !dbg !1605, !llvm.loop !1606

529:                                              ; preds = %512, %518, %452
  %530 = phi i32 [ 0, %452 ], [ %508, %512 ], [ %525, %518 ], !dbg !1584
  %531 = add nsw i32 %530, %376, !dbg !1607
    #dbg_value(i32 %531, !1224, !DIExpression(), !1233)
  %532 = getelementptr inbounds nuw i8, ptr addrspace(271) %423, i32 1, !dbg !1608
  %533 = load i8, ptr addrspace(271) %532, align 1, !dbg !1609
  switch i8 %533, label %536 [
    i8 32, label %541
    i8 64, label %534
    i8 -128, label %535
  ], !dbg !1610

534:                                              ; preds = %529
    #dbg_value(i32 %368, !1231, !DIExpression(), !1233)
  br label %541, !dbg !1611

535:                                              ; preds = %529
    #dbg_value(i32 %366, !1231, !DIExpression(), !1233)
  br label %541, !dbg !1613

536:                                              ; preds = %529
  %537 = zext i8 %533 to i32, !dbg !1614
  %538 = sub nsw i32 %360, %537, !dbg !1615
  %539 = sdiv i32 %538, 2, !dbg !1616
  %540 = add nsw i32 %539, -6, !dbg !1617
    #dbg_value(i32 %540, !1231, !DIExpression(), !1233)
  br label %541, !dbg !1618

541:                                              ; preds = %529, %536, %535, %534
  %542 = phi i32 [ %540, %536 ], [ %366, %535 ], [ %368, %534 ], [ %371, %529 ], !dbg !1619
    #dbg_value(i32 %542, !1231, !DIExpression(), !1233)
  %543 = load i32, ptr %4, align 4, !dbg !1620
  br i1 %372, label %551, label %544, !dbg !1621

544:                                              ; preds = %541
  %545 = load i32, ptr %5, align 4, !dbg !1623
  %546 = add nsw i32 %545, %542, !dbg !1625
  %547 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 8, !dbg !1626
  %548 = load float, ptr addrspace(271) %547, align 4, !dbg !1626
  %549 = load i32, ptr %373, align 4, !dbg !1627
  tail call void @FontIcon_PutSprite(ptr noundef %1, ptr poison, ptr noundef nonnull %425, i32 noundef %453, i32 noundef %543, i32 noundef %546, float noundef %548, i32 noundef %549, i32 noundef %7) #18, !dbg !1628
  %550 = load i32, ptr %4, align 4, !dbg !1620
  br label %551, !dbg !1629

551:                                              ; preds = %544, %541
  %552 = phi i32 [ %550, %544 ], [ %543, %541 ], !dbg !1620
  %553 = getelementptr inbounds nuw i8, ptr addrspace(271) %423, i32 2, !dbg !1630
  %554 = load i8, ptr addrspace(271) %553, align 2, !dbg !1630
  %555 = uitofp i8 %554 to float, !dbg !1631
  %556 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 8, !dbg !1632
  %557 = load float, ptr addrspace(271) %556, align 4, !dbg !1632
  %558 = fmul float %557, %555, !dbg !1633
  %559 = fptosi float %558 to i32, !dbg !1634
  %560 = load i16, ptr %374, align 4, !dbg !1635
  %561 = zext i16 %560 to i32, !dbg !1636
  %562 = add nsw i32 %559, %561, !dbg !1637
  %563 = add nsw i32 %562, %552, !dbg !1638
  store i32 %563, ptr %4, align 4, !dbg !1639
  %564 = getelementptr inbounds nuw i8, ptr addrspace(271) %424, i32 8, !dbg !1640
  %565 = load i32, ptr addrspace(271) %564, align 4, !dbg !1640
  %566 = getelementptr inbounds i16, ptr addrspace(271) %377, i32 %565, !dbg !1641
    #dbg_value(i32 %531, !1224, !DIExpression(), !1233)
    #dbg_value(ptr addrspace(271) %566, !1226, !DIExpression(), !1233)
  %567 = load i16, ptr addrspace(271) %566, align 2, !dbg !1642
  %568 = icmp eq i16 %567, 0, !dbg !1643
  br i1 %568, label %569, label %375, !dbg !1644, !llvm.loop !1645

569:                                              ; preds = %551, %418, %375, %161
  store ptr addrspace(271) %163, ptr %6, align 4, !dbg !1648
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #17, !dbg !1649
  ret void, !dbg !1650
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FontTag_Color(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readnone captures(none) %4, ptr noundef readnone captures(none) %5, ptr noundef captures(none) %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #10 !dbg !1651 {
    #dbg_value(ptr %0, !1653, !DIExpression(), !1668)
    #dbg_value(ptr %1, !1654, !DIExpression(), !1668)
    #dbg_value(ptr %2, !1655, !DIExpression(), !1668)
    #dbg_value(ptr %3, !1656, !DIExpression(), !1668)
    #dbg_value(ptr %4, !1657, !DIExpression(), !1668)
    #dbg_value(ptr %5, !1658, !DIExpression(), !1668)
    #dbg_value(ptr %6, !1659, !DIExpression(), !1668)
    #dbg_value(i32 %7, !1660, !DIExpression(), !1668)
    #dbg_value(i32 %8, !1661, !DIExpression(), !1668)
  %10 = load ptr addrspace(271), ptr %6, align 4, !dbg !1669
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1670
  %12 = load i16, ptr %11, align 4, !dbg !1670
  %13 = zext i16 %12 to i32, !dbg !1671
  %14 = getelementptr inbounds nuw i16, ptr addrspace(271) %10, i32 %13, !dbg !1672
    #dbg_value(ptr addrspace(271) %14, !1662, !DIExpression(), !1668)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !1673
    #dbg_value(ptr addrspace(271) %15, !1663, !DIExpression(), !1668)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1674
    #dbg_value(i32 3, !375, !DIExpression(), !1676)
    #dbg_value(i32 1, !376, !DIExpression(), !1676)
    #dbg_value(i32 0, !377, !DIExpression(), !1676)
    #dbg_value(ptr %16, !369, !DIExpression(), !1676)
    #dbg_value(ptr @D_002C6428, !374, !DIExpression(), !1676)
  %17 = load i16, ptr %16, align 2, !dbg !1678
  %18 = icmp eq i16 %17, 0, !dbg !1679
  br i1 %18, label %196, label %19, !dbg !1680

19:                                               ; preds = %9
    #dbg_value(ptr %16, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1676)
    #dbg_value(ptr @D_002C6428, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1676)
  %20 = load i16, ptr @D_002C6428, align 2, !dbg !1681
  %21 = icmp eq i16 %17, %20, !dbg !1682
  br i1 %21, label %22, label %40, !dbg !1683

22:                                               ; preds = %19
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @D_002C6428, i64 2), !374, !DIExpression(), !1676)
  %23 = getelementptr inbounds nuw i8, ptr %16, i64 2, !dbg !1684
    #dbg_value(ptr %23, !369, !DIExpression(), !1676)
    #dbg_value(i32 1, !377, !DIExpression(), !1676)
  %24 = load i16, ptr %23, align 2, !dbg !1678
  %25 = icmp eq i16 %24, 0, !dbg !1685
  br i1 %25, label %40, label %26, !dbg !1686

26:                                               ; preds = %22
    #dbg_value(ptr %23, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1676)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @D_002C6428, i64 2), !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1676)
  %27 = load i16, ptr getelementptr inbounds nuw (i8, ptr @D_002C6428, i64 2), align 2, !dbg !1681
  %28 = icmp eq i16 %24, %27, !dbg !1687
  br i1 %28, label %29, label %40, !dbg !1688

29:                                               ; preds = %26
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @D_002C6428, i64 4), !374, !DIExpression(), !1676)
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !1689
    #dbg_value(ptr %30, !369, !DIExpression(), !1676)
    #dbg_value(i32 2, !377, !DIExpression(), !1676)
  %31 = load i16, ptr %30, align 2, !dbg !1678
  %32 = icmp eq i16 %31, 0, !dbg !1690
  br i1 %32, label %40, label %33, !dbg !1691

33:                                               ; preds = %29
    #dbg_value(ptr %30, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1676)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @D_002C6428, i64 4), !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1676)
  %34 = load i16, ptr getelementptr inbounds nuw (i8, ptr @D_002C6428, i64 4), align 2, !dbg !1681
  %35 = icmp eq i16 %31, %34, !dbg !1692
  br i1 %35, label %36, label %40, !dbg !1693

36:                                               ; preds = %33
    #dbg_value(ptr poison, !374, !DIExpression(), !1676)
    #dbg_value(ptr %30, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1676)
    #dbg_value(i32 3, !377, !DIExpression(), !1676)
    #dbg_value(i32 1, !376, !DIExpression(), !1676)
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !1694
  %38 = load i32, ptr %37, align 4, !dbg !1696
    #dbg_value(i32 %38, !1664, !DIExpression(), !1668)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 10, !dbg !1697
    #dbg_value(ptr addrspace(271) %39, !1663, !DIExpression(), !1668)
  br label %189, !dbg !1698

40:                                               ; preds = %33, %29, %26, %22, %19
    #dbg_value(i32 0, !376, !DIExpression(), !1676)
    #dbg_value(ptr addrspace(271) %15, !1663, !DIExpression(), !1668)
    #dbg_value(i32 7, !1666, !DIExpression(), !1668)
    #dbg_value(i32 0, !1665, !DIExpression(), !1668)
  %41 = shl nuw nsw i32 %13, 1, !dbg !1699
  %42 = getelementptr i8, ptr addrspace(271) %10, i32 %41, !dbg !1699
  %43 = getelementptr i8, ptr addrspace(271) %42, i32 20, !dbg !1699
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 6, !dbg !1701
    #dbg_value(ptr addrspace(271) %44, !1663, !DIExpression(), !1668)
    #dbg_value(i16 %17, !1667, !DIExpression(), !1668)
  %45 = zext i16 %17 to i32, !dbg !1704
  %46 = add nuw nsw i32 %45, 65488, !dbg !1706
  %47 = and i32 %46, 65534, !dbg !1707
  %48 = icmp samesign ult i32 %47, 10, !dbg !1708
  br i1 %48, label %49, label %51, !dbg !1709

49:                                               ; preds = %40
  %50 = shl i32 %45, 28, !dbg !1710
    #dbg_value(!DIArgList(i32 0, i32 %50), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %58, !dbg !1712

51:                                               ; preds = %40
  %52 = add nuw nsw i32 %45, 65471, !dbg !1713
  %53 = and i32 %52, 65534, !dbg !1715
  %54 = icmp samesign ult i32 %53, 6, !dbg !1716
  br i1 %54, label %55, label %196, !dbg !1717

55:                                               ; preds = %51
  %56 = shl i32 %45, 28, !dbg !1718
  %57 = add i32 %56, -1879048192, !dbg !1718
    #dbg_value(!DIArgList(i32 0, i32 %57), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %58

58:                                               ; preds = %49, %55
  %59 = phi i32 [ %50, %49 ], [ %57, %55 ]
    #dbg_value(i32 %59, !1665, !DIExpression(), !1668)
    #dbg_value(ptr addrspace(271) %44, !1663, !DIExpression(), !1668)
    #dbg_value(i32 6, !1666, !DIExpression(), !1668)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !1720
    #dbg_value(ptr addrspace(271) %60, !1663, !DIExpression(), !1668)
  %61 = load i16, ptr addrspace(271) %44, align 2, !dbg !1721
    #dbg_value(i16 %61, !1667, !DIExpression(), !1668)
  %62 = zext i16 %61 to i32, !dbg !1704
  %63 = add nsw i32 %62, -48, !dbg !1706
  %64 = and i32 %63, 65534, !dbg !1707
  %65 = icmp samesign ult i32 %64, 10, !dbg !1722
  br i1 %65, label %73, label %66, !dbg !1723

66:                                               ; preds = %58
  %67 = add nuw nsw i32 %62, 65471, !dbg !1713
  %68 = and i32 %67, 65534, !dbg !1715
  %69 = icmp samesign ult i32 %68, 6, !dbg !1724
  br i1 %69, label %70, label %196, !dbg !1725

70:                                               ; preds = %66
  %71 = shl i32 %62, 24, !dbg !1718
  %72 = add i32 %71, -922746880, !dbg !1718
    #dbg_value(!DIArgList(i32 %59, i32 %72), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %75

73:                                               ; preds = %58
  %74 = shl i32 %63, 24, !dbg !1710
    #dbg_value(!DIArgList(i32 %59, i32 %74), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %75, !dbg !1712

75:                                               ; preds = %73, %70
  %76 = phi i32 [ %74, %73 ], [ %72, %70 ]
  %77 = or i32 %76, %59, !dbg !1726
    #dbg_value(i32 %77, !1665, !DIExpression(), !1668)
    #dbg_value(ptr addrspace(271) %60, !1663, !DIExpression(), !1668)
    #dbg_value(i32 5, !1666, !DIExpression(), !1668)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 10, !dbg !1727
    #dbg_value(ptr addrspace(271) %78, !1663, !DIExpression(), !1668)
  %79 = load i16, ptr addrspace(271) %60, align 2, !dbg !1728
    #dbg_value(i16 %79, !1667, !DIExpression(), !1668)
  %80 = zext i16 %79 to i32, !dbg !1704
  %81 = add nsw i32 %80, -48, !dbg !1706
  %82 = and i32 %81, 65534, !dbg !1707
  %83 = icmp samesign ult i32 %82, 10, !dbg !1729
  br i1 %83, label %91, label %84, !dbg !1730

84:                                               ; preds = %75
  %85 = add nuw nsw i32 %80, 65471, !dbg !1713
  %86 = and i32 %85, 65534, !dbg !1715
  %87 = icmp samesign ult i32 %86, 6, !dbg !1731
  br i1 %87, label %88, label %196, !dbg !1732

88:                                               ; preds = %84
  %89 = shl i32 %80, 20, !dbg !1718
  %90 = add i32 %89, -57671680, !dbg !1718
    #dbg_value(!DIArgList(i32 %77, i32 %90), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %93

91:                                               ; preds = %75
  %92 = shl i32 %81, 20, !dbg !1710
    #dbg_value(!DIArgList(i32 %77, i32 %92), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %93, !dbg !1712

93:                                               ; preds = %91, %88
  %94 = phi i32 [ %92, %91 ], [ %90, %88 ]
  %95 = or i32 %94, %77, !dbg !1726
    #dbg_value(i32 %95, !1665, !DIExpression(), !1668)
    #dbg_value(ptr addrspace(271) %78, !1663, !DIExpression(), !1668)
    #dbg_value(i32 4, !1666, !DIExpression(), !1668)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !1733
    #dbg_value(ptr addrspace(271) %96, !1663, !DIExpression(), !1668)
  %97 = load i16, ptr addrspace(271) %78, align 2, !dbg !1734
    #dbg_value(i16 %97, !1667, !DIExpression(), !1668)
  %98 = zext i16 %97 to i32, !dbg !1704
  %99 = add nsw i32 %98, -48, !dbg !1706
  %100 = and i32 %99, 65534, !dbg !1707
  %101 = icmp samesign ult i32 %100, 10, !dbg !1735
  br i1 %101, label %109, label %102, !dbg !1736

102:                                              ; preds = %93
  %103 = add nuw nsw i32 %98, 65471, !dbg !1713
  %104 = and i32 %103, 65534, !dbg !1715
  %105 = icmp samesign ult i32 %104, 6, !dbg !1737
  br i1 %105, label %106, label %196, !dbg !1738

106:                                              ; preds = %102
  %107 = shl nuw i32 %98, 16, !dbg !1718
  %108 = add i32 %107, -3604480, !dbg !1718
    #dbg_value(!DIArgList(i32 %95, i32 %108), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %111

109:                                              ; preds = %93
  %110 = shl i32 %99, 16, !dbg !1710
    #dbg_value(!DIArgList(i32 %95, i32 %110), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %111, !dbg !1712

111:                                              ; preds = %109, %106
  %112 = phi i32 [ %110, %109 ], [ %108, %106 ]
  %113 = or i32 %112, %95, !dbg !1726
    #dbg_value(i32 %113, !1665, !DIExpression(), !1668)
    #dbg_value(ptr addrspace(271) %96, !1663, !DIExpression(), !1668)
    #dbg_value(i32 3, !1666, !DIExpression(), !1668)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 14, !dbg !1739
    #dbg_value(ptr addrspace(271) %114, !1663, !DIExpression(), !1668)
  %115 = load i16, ptr addrspace(271) %96, align 2, !dbg !1740
    #dbg_value(i16 %115, !1667, !DIExpression(), !1668)
  %116 = zext i16 %115 to i32, !dbg !1704
  %117 = add nsw i32 %116, -48, !dbg !1706
  %118 = and i32 %117, 65534, !dbg !1707
  %119 = icmp samesign ult i32 %118, 10, !dbg !1741
  br i1 %119, label %127, label %120, !dbg !1742

120:                                              ; preds = %111
  %121 = add nuw nsw i32 %116, 65471, !dbg !1713
  %122 = and i32 %121, 65534, !dbg !1715
  %123 = icmp samesign ult i32 %122, 6, !dbg !1743
  br i1 %123, label %124, label %196, !dbg !1744

124:                                              ; preds = %120
  %125 = shl nuw nsw i32 %116, 12, !dbg !1718
  %126 = add nsw i32 %125, -225280, !dbg !1718
    #dbg_value(!DIArgList(i32 %113, i32 %126), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %129

127:                                              ; preds = %111
  %128 = shl nsw i32 %117, 12, !dbg !1710
    #dbg_value(!DIArgList(i32 %113, i32 %128), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %129, !dbg !1712

129:                                              ; preds = %127, %124
  %130 = phi i32 [ %128, %127 ], [ %126, %124 ]
  %131 = or i32 %130, %113, !dbg !1726
    #dbg_value(i32 %131, !1665, !DIExpression(), !1668)
    #dbg_value(ptr addrspace(271) %114, !1663, !DIExpression(), !1668)
    #dbg_value(i32 2, !1666, !DIExpression(), !1668)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1745
    #dbg_value(ptr addrspace(271) %132, !1663, !DIExpression(), !1668)
  %133 = load i16, ptr addrspace(271) %114, align 2, !dbg !1746
    #dbg_value(i16 %133, !1667, !DIExpression(), !1668)
  %134 = zext i16 %133 to i32, !dbg !1704
  %135 = add nsw i32 %134, -48, !dbg !1706
  %136 = and i32 %135, 65534, !dbg !1707
  %137 = icmp samesign ult i32 %136, 10, !dbg !1747
  br i1 %137, label %145, label %138, !dbg !1748

138:                                              ; preds = %129
  %139 = add nuw nsw i32 %134, 65471, !dbg !1713
  %140 = and i32 %139, 65534, !dbg !1715
  %141 = icmp samesign ult i32 %140, 6, !dbg !1749
  br i1 %141, label %142, label %196, !dbg !1750

142:                                              ; preds = %138
  %143 = shl nuw nsw i32 %134, 8, !dbg !1718
  %144 = add nsw i32 %143, -14080, !dbg !1718
    #dbg_value(!DIArgList(i32 %131, i32 %144), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %147

145:                                              ; preds = %129
  %146 = shl nsw i32 %135, 8, !dbg !1710
    #dbg_value(!DIArgList(i32 %131, i32 %146), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %147, !dbg !1712

147:                                              ; preds = %145, %142
  %148 = phi i32 [ %146, %145 ], [ %144, %142 ]
  %149 = or i32 %148, %131, !dbg !1726
    #dbg_value(i32 %149, !1665, !DIExpression(), !1668)
    #dbg_value(ptr addrspace(271) %132, !1663, !DIExpression(), !1668)
    #dbg_value(i32 1, !1666, !DIExpression(), !1668)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 18, !dbg !1751
    #dbg_value(ptr addrspace(271) %150, !1663, !DIExpression(), !1668)
  %151 = load i16, ptr addrspace(271) %132, align 2, !dbg !1752
    #dbg_value(i16 %151, !1667, !DIExpression(), !1668)
  %152 = zext i16 %151 to i32, !dbg !1704
  %153 = add nsw i32 %152, -48, !dbg !1706
  %154 = and i32 %153, 65534, !dbg !1707
  %155 = icmp samesign ult i32 %154, 10, !dbg !1753
  br i1 %155, label %163, label %156, !dbg !1754

156:                                              ; preds = %147
  %157 = add nuw nsw i32 %152, 65471, !dbg !1713
  %158 = and i32 %157, 65534, !dbg !1715
  %159 = icmp samesign ult i32 %158, 6, !dbg !1755
  br i1 %159, label %160, label %196, !dbg !1756

160:                                              ; preds = %156
  %161 = shl nuw nsw i32 %152, 4, !dbg !1718
  %162 = add nsw i32 %161, -880, !dbg !1718
    #dbg_value(!DIArgList(i32 %149, i32 %162), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %165

163:                                              ; preds = %147
  %164 = shl nsw i32 %153, 4, !dbg !1710
    #dbg_value(!DIArgList(i32 %149, i32 %164), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %165, !dbg !1712

165:                                              ; preds = %163, %160
  %166 = phi i32 [ %164, %163 ], [ %162, %160 ]
  %167 = or i32 %166, %149, !dbg !1726
    #dbg_value(i32 %167, !1665, !DIExpression(), !1668)
    #dbg_value(i32 0, !1666, !DIExpression(), !1668)
    #dbg_value(ptr addrspace(271) %150, !1663, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1668)
  %168 = load i16, ptr addrspace(271) %150, align 2, !dbg !1757
    #dbg_value(i16 %168, !1667, !DIExpression(), !1668)
  %169 = zext i16 %168 to i32, !dbg !1704
  %170 = add nsw i32 %169, -48, !dbg !1706
  %171 = and i32 %170, 65534, !dbg !1707
  %172 = icmp samesign ult i32 %171, 10, !dbg !1758
  br i1 %172, label %179, label %173, !dbg !1759

173:                                              ; preds = %165
  %174 = add nuw nsw i32 %169, 65471, !dbg !1713
  %175 = and i32 %174, 65534, !dbg !1715
  %176 = icmp samesign ult i32 %175, 6, !dbg !1760
  br i1 %176, label %177, label %196, !dbg !1761

177:                                              ; preds = %173
  %178 = add nsw i32 %169, -55, !dbg !1762
    #dbg_value(!DIArgList(i32 %167, i32 %178), !1665, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1668)
  br label %179

179:                                              ; preds = %165, %177
  %180 = phi i32 [ %178, %177 ], [ %170, %165 ]
  %181 = or i32 %180, %167, !dbg !1726
    #dbg_value(i32 %181, !1665, !DIExpression(), !1668)
    #dbg_value(ptr addrspace(271) %150, !1663, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1668)
    #dbg_value(i32 -1, !1666, !DIExpression(), !1668)
  %182 = lshr i32 %181, 16, !dbg !1763
  %183 = and i32 %182, 255, !dbg !1764
  %184 = shl i32 %181, 16, !dbg !1765
  %185 = and i32 %184, 16711680, !dbg !1765
  %186 = and i32 %181, -16711936, !dbg !1766
  %187 = or disjoint i32 %185, %186, !dbg !1767
  %188 = or disjoint i32 %187, %183, !dbg !1768
    #dbg_value(i32 %188, !1664, !DIExpression(), !1668)
  br label %189

189:                                              ; preds = %179, %36
  %190 = phi i32 [ %38, %36 ], [ %188, %179 ], !dbg !1769
  %191 = phi ptr addrspace(271) [ %39, %36 ], [ %43, %179 ], !dbg !1668
    #dbg_value(ptr addrspace(271) %191, !1663, !DIExpression(), !1668)
    #dbg_value(i32 %190, !1664, !DIExpression(), !1668)
  %192 = icmp eq i32 %8, 0, !dbg !1770
  br i1 %192, label %195, label %193, !dbg !1772

193:                                              ; preds = %189
  %194 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !1773
  store i32 %190, ptr %194, align 4, !dbg !1775
  br label %195, !dbg !1776

195:                                              ; preds = %193, %189
  store ptr addrspace(271) %191, ptr %6, align 4, !dbg !1777
  br label %196, !dbg !1778

196:                                              ; preds = %9, %51, %66, %84, %102, %120, %138, %156, %173, %195
  ret void, !dbg !1779
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FontTag_Ub0(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, ptr noundef readnone captures(none) %3, ptr noundef %4, ptr noundef %5, ptr noundef captures(none) %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #1 !dbg !1780 {
    #dbg_value(ptr %0, !1782, !DIExpression(), !1792)
    #dbg_value(ptr %1, !1783, !DIExpression(), !1792)
    #dbg_value(ptr %2, !1784, !DIExpression(), !1792)
    #dbg_value(ptr %3, !1785, !DIExpression(), !1792)
    #dbg_value(ptr %4, !1786, !DIExpression(), !1792)
    #dbg_value(ptr %5, !1787, !DIExpression(), !1792)
    #dbg_value(ptr %6, !1788, !DIExpression(), !1792)
    #dbg_value(i32 %7, !1789, !DIExpression(), !1792)
    #dbg_value(i32 %8, !1790, !DIExpression(), !1792)
  %10 = load ptr addrspace(271), ptr %6, align 4, !dbg !1793
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1794
  %12 = load i16, ptr %11, align 4, !dbg !1794
    #dbg_value(!DIArgList(ptr addrspace(271) %10, i16 %12), !1791, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 2, DW_OP_mul, DW_OP_plus, DW_OP_plus_uconst, 2, DW_OP_stack_value), !1792)
  %13 = icmp eq i32 %8, 0, !dbg !1795
  br i1 %13, label %16, label %14, !dbg !1797

14:                                               ; preds = %9
  %15 = tail call i32 @Font_DrawCharNow(ptr noundef %1, ptr noundef %2, ptr noundef %4, ptr noundef %5, i16 noundef -240) #16, !dbg !1798
  br label %16, !dbg !1800

16:                                               ; preds = %14, %9
  %17 = zext i16 %12 to i32, !dbg !1801
    #dbg_value(!DIArgList(ptr addrspace(271) %10, i32 %17), !1791, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 2, DW_OP_mul, DW_OP_plus, DW_OP_plus_uconst, 2, DW_OP_stack_value), !1792)
  %18 = getelementptr inbounds nuw i16, ptr addrspace(271) %10, i32 %17, !dbg !1802
    #dbg_value(ptr addrspace(271) %18, !1791, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1792)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2, !dbg !1803
    #dbg_value(ptr addrspace(271) %19, !1791, !DIExpression(), !1792)
  store ptr addrspace(271) %19, ptr %6, align 4, !dbg !1804
  ret void, !dbg !1805
}

; Function Attrs: noimplicitfloat
declare !dbg !1806 dso_local i32 @Font_DrawCharNow(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i16 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FontIcon_Init() local_unnamed_addr #1 !dbg !1809 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !1813
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 4, !dbg !1814
    #dbg_value(ptr addrspace(271) %2, !1811, !DIExpression(), !1815)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !1816
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1816
  %5 = lshr i32 %4, 2, !dbg !1817
  %6 = getelementptr inbounds nuw i32, ptr addrspace(271) %2, i32 %5, !dbg !1818
  store ptr addrspace(271) %6, ptr @gFontIconRes, align 4, !dbg !1819
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1820
  tail call void @Res_RelocateOffsets(ptr noundef nonnull @gFontIconRes, ptr noundef %7, ptr noundef %7) #16, !dbg !1821
  tail call void @Font_SetBeginCallback(ptr addrspace(271) noundef addrspacecast (ptr @FontIcon_Begin to ptr addrspace(271))) #16, !dbg !1822
  tail call void @Font_SetTagCallback(ptr addrspace(271) noundef addrspacecast (ptr @FontTag_Handle to ptr addrspace(271)), ptr noundef nonnull @gFontIconPadType) #16, !dbg !1823
  ret void, !dbg !1824
}

; Function Attrs: noimplicitfloat
declare !dbg !1825 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1829 dso_local void @Font_SetBeginCallback(ptr addrspace(271) noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1832 dso_local void @Font_SetTagCallback(ptr addrspace(271) noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FontIcon_SetPadType(i32 noundef %0) local_unnamed_addr #11 !dbg !1835 {
    #dbg_value(i32 %0, !1837, !DIExpression(), !1838)
  store i32 %0, ptr @gFontIconPadType, align 4, !dbg !1839
  ret void, !dbg !1840
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @FontIcon_GetRes() local_unnamed_addr #12 !dbg !1841 {
  %1 = load ptr addrspace(271), ptr @gFontIconRes, align 4, !dbg !1844
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1845
  ret ptr %2, !dbg !1846
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @FontIcon_GetDefs() local_unnamed_addr #0 !dbg !1847 {
  ret ptr @D_002C6838, !dbg !1850
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FontIcon_ResetAnim() local_unnamed_addr #11 !dbg !1851 {
  store i32 0, ptr @gFontIconFrame, align 4, !dbg !1852
  ret void, !dbg !1853
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FontIcon_Tick(i32 noundef %0) local_unnamed_addr #13 !dbg !1854 {
    #dbg_value(i32 %0, !1856, !DIExpression(), !1857)
  %2 = icmp eq i32 %0, 1, !dbg !1858
  br i1 %2, label %3, label %10, !dbg !1860

3:                                                ; preds = %1
  %4 = load i32, ptr @gFontIconTick, align 4, !dbg !1861
  %5 = and i32 %4, 1, !dbg !1864
  %6 = icmp eq i32 %5, 0, !dbg !1865
  br i1 %6, label %7, label %12, !dbg !1866

7:                                                ; preds = %3
  %8 = load i32, ptr @gFontIconFrame, align 4, !dbg !1867
  %9 = add nsw i32 %8, 1, !dbg !1869
  store i32 %9, ptr @gFontIconFrame, align 4, !dbg !1870
  br label %12, !dbg !1871

10:                                               ; preds = %1
  %11 = load i32, ptr @gFontIconFrame, align 4, !dbg !1872
  br label %12

12:                                               ; preds = %3, %7, %10
  %13 = phi i32 [ %11, %10 ], [ %4, %7 ], [ %4, %3 ]
  %14 = phi ptr [ @gFontIconFrame, %10 ], [ @gFontIconTick, %7 ], [ @gFontIconTick, %3 ]
  %15 = add nsw i32 %13, 1, !dbg !1874
  store i32 %15, ptr %14, align 4, !dbg !1874
  ret void, !dbg !1875
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 256) i32 @FontIcon_GetPadTagSize(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 !dbg !1876 {
  %2 = alloca [32 x i16], align 16, !DIAssignID !1883
    #dbg_assign(i1 poison, !1881, !DIExpression(), !1883, ptr %2, !DIExpression(), !1884)
    #dbg_value(ptr %0, !1880, !DIExpression(), !1884)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #17, !dbg !1885
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 10, !dbg !1886
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1887
    #dbg_value(ptr addrspace(271) %4, !1882, !DIExpression(), !1884)
    #dbg_value(ptr poison, !630, !DIExpression(), !1888)
    #dbg_value(ptr %2, !631, !DIExpression(), !1888)
    #dbg_value(i32 31, !632, !DIExpression(), !1888)
    #dbg_value(i16 62, !633, !DIExpression(), !1888)
    #dbg_value(ptr addrspace(271) %4, !634, !DIExpression(), !1888)
    #dbg_value(i32 0, !635, !DIExpression(), !1888)
  br label %5, !dbg !1890

5:                                                ; preds = %28, %1
  %6 = phi i32 [ 0, %1 ], [ %31, %28 ]
  %7 = phi ptr addrspace(271) [ %4, %1 ], [ %29, %28 ]
  %8 = phi ptr [ %2, %1 ], [ %30, %28 ]
    #dbg_value(i32 %6, !635, !DIExpression(), !1888)
    #dbg_value(ptr addrspace(271) %7, !634, !DIExpression(), !1888)
    #dbg_value(ptr %8, !631, !DIExpression(), !1888)
  %9 = load i16, ptr addrspace(271) %7, align 2, !dbg !1891
  %10 = icmp eq i16 %9, 62, !dbg !1892
  br i1 %10, label %32, label %11, !dbg !1893

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2, !dbg !1894
    #dbg_value(ptr addrspace(271) %12, !634, !DIExpression(), !1888)
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 2, !dbg !1895
    #dbg_value(ptr %13, !631, !DIExpression(), !1888)
  store i16 %9, ptr %8, align 2, !dbg !1896
    #dbg_value(i32 %6, !635, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1888)
  %14 = load i16, ptr addrspace(271) %12, align 2, !dbg !1891
  %15 = icmp eq i16 %14, 62, !dbg !1897
  br i1 %15, label %32, label %16, !dbg !1898

16:                                               ; preds = %11
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1899
    #dbg_value(ptr addrspace(271) %17, !634, !DIExpression(), !1888)
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1900
    #dbg_value(ptr %18, !631, !DIExpression(), !1888)
  store i16 %14, ptr %13, align 2, !dbg !1901
    #dbg_value(i32 %6, !635, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1888)
  %19 = load i16, ptr addrspace(271) %17, align 2, !dbg !1891
  %20 = icmp eq i16 %19, 62, !dbg !1902
  br i1 %20, label %32, label %21, !dbg !1903

21:                                               ; preds = %16
    #dbg_value(ptr addrspace(271) %7, !634, !DIExpression(DW_OP_plus_uconst, 6, DW_OP_stack_value), !1888)
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 6, !dbg !1904
    #dbg_value(ptr %22, !631, !DIExpression(), !1888)
  store i16 %19, ptr %18, align 2, !dbg !1905
    #dbg_value(i32 %6, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1888)
  %23 = icmp eq i32 %6, 28, !dbg !1906
  br i1 %23, label %32, label %24, !dbg !1907, !llvm.loop !1908

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 6, !dbg !1911
    #dbg_value(ptr addrspace(271) %25, !634, !DIExpression(), !1888)
    #dbg_value(i32 %6, !635, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1888)
    #dbg_value(ptr addrspace(271) %25, !634, !DIExpression(), !1888)
    #dbg_value(ptr %22, !631, !DIExpression(), !1888)
  %26 = load i16, ptr addrspace(271) %25, align 2, !dbg !1891
  %27 = icmp eq i16 %26, 62, !dbg !1912
  br i1 %27, label %32, label %28, !dbg !1913

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !1914
    #dbg_value(ptr addrspace(271) %29, !634, !DIExpression(), !1888)
  %30 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1915
    #dbg_value(ptr %30, !631, !DIExpression(), !1888)
  store i16 %26, ptr %22, align 2, !dbg !1916
  %31 = add nuw nsw i32 %6, 4, !dbg !1917
    #dbg_value(i32 %31, !635, !DIExpression(), !1888)
  br label %5, !dbg !1918

32:                                               ; preds = %24, %21, %16, %11, %5
  %33 = phi ptr [ %22, %21 ], [ %8, %5 ], [ %13, %11 ], [ %22, %24 ], [ %18, %16 ]
  store i16 0, ptr %33, align 2, !dbg !1919
    #dbg_value(ptr addrspace(271) poison, !1882, !DIExpression(), !1884)
    #dbg_value(i32 poison, !499, !DIExpression(), !1920)
    #dbg_value(ptr %2, !498, !DIExpression(), !1920)
    #dbg_value(i32 0, !500, !DIExpression(), !1920)
  %34 = load i16, ptr %2, align 16, !dbg !1922
  %35 = icmp eq i16 %34, 0, !dbg !1923
  br i1 %35, label %98, label %36, !dbg !1924

36:                                               ; preds = %32
  %37 = load i32, ptr @gFontIconPadType, align 4, !dbg !1925
    #dbg_value(i32 %37, !499, !DIExpression(), !1920)
  %38 = sext i32 %37 to i64, !dbg !1926
  %39 = getelementptr inbounds ptr addrspace(271), ptr @gFontIconTables, i64 %38, !dbg !1926
  %40 = load ptr addrspace(271), ptr %39, align 4
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4
  %42 = icmp eq ptr addrspace(271) %41, null
  br i1 %42, label %98, label %43, !dbg !1928

43:                                               ; preds = %36, %84
  %44 = phi ptr [ %95, %84 ], [ %2, %36 ]
  %45 = phi i32 [ %90, %84 ], [ 0, %36 ]
    #dbg_value(ptr %44, !498, !DIExpression(), !1920)
    #dbg_value(i32 %45, !500, !DIExpression(), !1920)
    #dbg_value(ptr %44, !358, !DIExpression(), !1929)
    #dbg_value(i32 poison, !359, !DIExpression(), !1929)
    #dbg_value(ptr addrspace(271) %40, !360, !DIExpression(), !1929)
    #dbg_value(ptr addrspace(271) null, !361, !DIExpression(), !1929)
  br label %46, !dbg !1930

46:                                               ; preds = %43, %77
  %47 = phi ptr addrspace(271) [ %80, %77 ], [ %41, %43 ]
  %48 = phi ptr addrspace(271) [ %79, %77 ], [ %40, %43 ]
  %49 = phi ptr addrspace(271) [ %78, %77 ], [ null, %43 ]
    #dbg_value(ptr addrspace(271) %48, !360, !DIExpression(), !1929)
    #dbg_value(ptr addrspace(271) %49, !361, !DIExpression(), !1929)
    #dbg_value(ptr addrspace(271) %47, !362, !DIExpression(), !1929)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 8, !dbg !1931
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1931
    #dbg_value(ptr %44, !369, !DIExpression(), !1932)
    #dbg_value(ptr poison, !374, !DIExpression(), !1932)
    #dbg_value(i32 %51, !375, !DIExpression(), !1932)
    #dbg_value(i32 1, !376, !DIExpression(), !1932)
    #dbg_value(i32 0, !377, !DIExpression(), !1932)
  %52 = icmp sgt i32 %51, 0, !dbg !1934
  br i1 %52, label %53, label %69, !dbg !1935

53:                                               ; preds = %46
  %54 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1936
    #dbg_value(ptr %54, !374, !DIExpression(), !1932)
  br label %55, !dbg !1937

55:                                               ; preds = %64, %53
  %56 = phi i32 [ %67, %64 ], [ 0, %53 ]
  %57 = phi ptr [ %66, %64 ], [ %44, %53 ]
  %58 = phi ptr [ %65, %64 ], [ %54, %53 ]
    #dbg_value(i32 %56, !377, !DIExpression(), !1932)
    #dbg_value(ptr %57, !369, !DIExpression(), !1932)
    #dbg_value(ptr %58, !374, !DIExpression(), !1932)
  %59 = load i16, ptr %57, align 2, !dbg !1938
  %60 = icmp eq i16 %59, 0, !dbg !1939
  br i1 %60, label %77, label %61, !dbg !1940

61:                                               ; preds = %55
    #dbg_value(ptr %57, !369, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1932)
    #dbg_value(ptr %58, !374, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1932)
  %62 = load i16, ptr %58, align 2, !dbg !1941
  %63 = icmp eq i16 %59, %62, !dbg !1942
  br i1 %63, label %64, label %77, !dbg !1943

64:                                               ; preds = %61
  %65 = getelementptr inbounds nuw i8, ptr %58, i64 2, !dbg !1944
    #dbg_value(ptr %65, !374, !DIExpression(), !1932)
  %66 = getelementptr inbounds nuw i8, ptr %57, i64 2, !dbg !1945
    #dbg_value(ptr %66, !369, !DIExpression(), !1932)
  %67 = add nuw nsw i32 %56, 1, !dbg !1946
    #dbg_value(i32 %67, !377, !DIExpression(), !1932)
  %68 = icmp eq i32 %67, %51, !dbg !1947
  br i1 %68, label %69, label %55, !dbg !1948, !llvm.loop !1949

69:                                               ; preds = %64, %46
    #dbg_value(i32 1, !376, !DIExpression(), !1932)
  %70 = icmp eq ptr addrspace(271) %49, null, !dbg !1951
  br i1 %70, label %76, label %71, !dbg !1952

71:                                               ; preds = %69
  %72 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !1953
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8, !dbg !1954
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1954
  %75 = icmp slt i32 %74, %51, !dbg !1955
  br i1 %75, label %76, label %77, !dbg !1956

76:                                               ; preds = %71, %69
    #dbg_value(ptr addrspace(271) %48, !361, !DIExpression(), !1929)
  br label %77, !dbg !1957

77:                                               ; preds = %61, %55, %76, %71
  %78 = phi ptr addrspace(271) [ %48, %76 ], [ %49, %71 ], [ %49, %55 ], [ %49, %61 ], !dbg !1929
    #dbg_value(ptr addrspace(271) %78, !361, !DIExpression(), !1929)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 12, !dbg !1958
    #dbg_value(ptr addrspace(271) %79, !360, !DIExpression(), !1929)
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !1959
  %81 = icmp eq ptr addrspace(271) %80, null, !dbg !1960
  br i1 %81, label %82, label %46, !dbg !1961, !llvm.loop !1962

82:                                               ; preds = %77
    #dbg_value(ptr addrspace(271) %78, !501, !DIExpression(), !1920)
  %83 = icmp eq ptr addrspace(271) %78, null, !dbg !1964
  br i1 %83, label %98, label %84, !dbg !1965

84:                                               ; preds = %82
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 4, !dbg !1966
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !1966
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 1, !dbg !1967
  %88 = load i8, ptr addrspace(271) %87, align 1, !dbg !1967
  %89 = zext i8 %88 to i32, !dbg !1968
  %90 = tail call i32 @llvm.umax.i32(i32 %45, i32 %89), !dbg !1969
    #dbg_value(i32 %90, !500, !DIExpression(), !1920)
  %91 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !1970
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 8, !dbg !1971
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1971
  %94 = sext i32 %93 to i64, !dbg !1972
  %95 = getelementptr inbounds i16, ptr %44, i64 %94, !dbg !1973
    #dbg_value(ptr %95, !498, !DIExpression(), !1920)
  %96 = load i16, ptr %95, align 2, !dbg !1922
  %97 = icmp eq i16 %96, 0, !dbg !1974
  br i1 %97, label %98, label %43, !dbg !1975, !llvm.loop !1976

98:                                               ; preds = %84, %82, %36, %32
  %99 = phi i32 [ 0, %32 ], [ 0, %36 ], [ %90, %84 ], [ %45, %82 ], !dbg !1920
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #17, !dbg !1979
  ret i32 %99, !dbg !1980
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @FontIcon_Stub23D1E0() local_unnamed_addr #0 !dbg !1981 {
  ret void, !dbg !1982
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #14

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #15

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #13 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #14 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #16 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #17 = { nounwind }
attributes #18 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!105, !106, !107, !108, !109, !110, !111}
!llvm.ident = !{!112}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/col_c_b.c", directory: "/src")
!2 = !{!3, !6, !8, !10, !13, !22, !77}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !7)
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !9)
!9 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !12)
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DISubroutineType(types: !15)
!15 = !{null, !16, !28, !30, !30, !72, !72, !73, !3, !3}
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontTagDef", file: !18, line: 190, size: 128, elements: !19)
!18 = !DIFile(filename: "include/battle/col_c.h", directory: "/src")
!19 = !{!20, !24, !25, !27}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !17, file: !18, line: 191, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !23)
!23 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !17, file: !18, line: 192, baseType: !22, size: 16, offset: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !17, file: !18, line: 193, baseType: !26, size: 32, offset: 64)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontTagHandler", file: !18, line: 186, baseType: !13)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "hasArg", scope: !17, file: !18, line: 194, baseType: !3, size: 32, offset: 96)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontCmd", file: !18, line: 143, baseType: !32)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontCmd", file: !18, line: 115, size: 672, elements: !33)
!33 = !{!34, !35, !36, !39, !40, !41, !42, !43, !44, !45, !46, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !66, !74, !75}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !32, file: !18, line: 116, baseType: !3, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !32, file: !18, line: 117, baseType: !3, size: 32, offset: 32)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !32, file: !18, line: 118, baseType: !37, size: 16, offset: 64)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !38)
!38 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !32, file: !18, line: 119, baseType: !37, size: 16, offset: 80)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "homeX", scope: !32, file: !18, line: 120, baseType: !37, size: 16, offset: 96)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "digits", scope: !32, file: !18, line: 121, baseType: !37, size: 16, offset: 112)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !32, file: !18, line: 122, baseType: !6, size: 32, offset: 128)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !32, file: !18, line: 123, baseType: !6, size: 32, offset: 160)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "spacingX", scope: !32, file: !18, line: 124, baseType: !22, size: 16, offset: 192)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "spacingY", scope: !32, file: !18, line: 125, baseType: !22, size: 16, offset: 208)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !32, file: !18, line: 126, baseType: !47, size: 32, offset: 224)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !48)
!48 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !32, file: !18, line: 127, baseType: !47, size: 32, offset: 256)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "shadowMode", scope: !32, file: !18, line: 128, baseType: !47, size: 32, offset: 288)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "shadowColor", scope: !32, file: !18, line: 129, baseType: !47, size: 32, offset: 320)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "shadowDx", scope: !32, file: !18, line: 130, baseType: !22, size: 16, offset: 352)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "shadowDy", scope: !32, file: !18, line: 131, baseType: !22, size: 16, offset: 368)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "clipX0", scope: !32, file: !18, line: 132, baseType: !22, size: 16, offset: 384)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "clipY0", scope: !32, file: !18, line: 133, baseType: !22, size: 16, offset: 400)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "clipX1", scope: !32, file: !18, line: 134, baseType: !22, size: 16, offset: 416)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "clipY1", scope: !32, file: !18, line: 135, baseType: !22, size: 16, offset: 432)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "userFlags", scope: !32, file: !18, line: 136, baseType: !3, size: 32, offset: 448)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !32, file: !18, line: 137, baseType: !47, size: 32, offset: 480)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !32, file: !18, line: 138, baseType: !3, size: 32, offset: 512)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "begin", scope: !32, file: !18, line: 139, baseType: !62, size: 32, offset: 544)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontBeginFn", file: !18, line: 84, baseType: !63)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 32)
!64 = !DISubroutineType(types: !65)
!65 = !{!3, !3}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "tag", scope: !32, file: !18, line: 140, baseType: !67, size: 32, offset: 576)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontTagFn", file: !18, line: 86, baseType: !68)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 32)
!69 = !DISubroutineType(types: !70)
!70 = !{null, !28, !71, !71, !72, !72, !73, !3, !3}
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "vramBase", scope: !32, file: !18, line: 141, baseType: !3, size: 32, offset: 608)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "tagArg", scope: !32, file: !18, line: 142, baseType: !76, size: 32, offset: 640)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontIconRes", file: !18, line: 183, baseType: !79)
!79 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontIconRes", file: !18, line: 180, size: 160, elements: !80)
!80 = !{!81, !85}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !79, file: !18, line: 181, baseType: !82, size: 128)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 16)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !79, file: !18, line: 182, baseType: !86, size: 32, offset: 128)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontTex", file: !18, line: 51, baseType: !88)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontTex", file: !18, line: 41, size: 512, elements: !89)
!89 = !{!90, !91, !92, !96, !97, !98, !102, !103, !104}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "pixels", scope: !88, file: !18, line: 42, baseType: !3, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !88, file: !18, line: 43, baseType: !3, size: 32, offset: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !88, file: !18, line: 44, baseType: !93, size: 192, offset: 64)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 192, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 24)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "tbp", scope: !88, file: !18, line: 45, baseType: !3, size: 32, offset: 256)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "cbp", scope: !88, file: !18, line: 46, baseType: !3, size: 32, offset: 288)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !88, file: !18, line: 47, baseType: !99, size: 64, offset: 320)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 8)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !88, file: !18, line: 48, baseType: !8, size: 64, offset: 384)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "pixelsPtr", scope: !88, file: !18, line: 49, baseType: !3, size: 32, offset: 448)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "clutPtr", scope: !88, file: !18, line: 50, baseType: !3, size: 32, offset: 480)
!105 = !{i32 7, !"Dwarf Version", i32 4}
!106 = !{i32 2, !"Debug Info Version", i32 3}
!107 = !{i32 1, !"wchar_size", i32 2}
!108 = !{i32 8, !"PIC Level", i32 2}
!109 = !{i32 7, !"uwtable", i32 2}
!110 = !{i32 1, !"MaxTLSAlign", i32 65536}
!111 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!112 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!113 = distinct !DISubprogram(name: "FontIcon_Stub23C310", scope: !114, file: !114, line: 37, type: !115, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!114 = !DIFile(filename: "src/battle/col_c_b.c", directory: "/src")
!115 = !DISubroutineType(types: !116)
!116 = !{!3}
!117 = !DILocation(line: 38, column: 5, scope: !113, atomGroup: 1, atomRank: 1)
!118 = distinct !DISubprogram(name: "FontIcon_Stub23C318", scope: !114, file: !114, line: 42, type: !119, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!119 = !DISubroutineType(types: !120)
!120 = !{null}
!121 = !DILocation(line: 43, column: 1, scope: !118, atomGroup: 1, atomRank: 1)
!122 = distinct !DISubprogram(name: "FontIcon_Stub23C320", scope: !114, file: !114, line: 46, type: !119, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!123 = !DILocation(line: 47, column: 1, scope: !122, atomGroup: 1, atomRank: 1)
!124 = distinct !DISubprogram(name: "FontIcon_Upload", scope: !114, file: !114, line: 50, type: !125, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !127, keyInstructions: true)
!125 = !DISubroutineType(types: !126)
!126 = !{null, !3}
!127 = !{!128}
!128 = !DILocalVariable(name: "vramBase", arg: 1, scope: !124, file: !114, line: 50, type: !3)
!129 = !DILocation(line: 0, scope: !124)
!130 = !DILocation(line: 51, column: 23, scope: !124)
!131 = !DILocation(line: 51, column: 46, scope: !124)
!132 = !DILocation(line: 51, column: 5, scope: !124)
!133 = !DILocation(line: 52, column: 1, scope: !124, atomGroup: 1, atomRank: 1)
!134 = !DISubprogram(name: "TexFile_UploadAll", scope: !114, file: !114, line: 18, type: !135, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!135 = !DISubroutineType(types: !136)
!136 = !{null, !137, !3, !3}
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 64)
!138 = distinct !DISubprogram(name: "FontIcon_IsOnScreen", scope: !114, file: !114, line: 55, type: !139, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !141, keyInstructions: true)
!139 = !DISubroutineType(types: !140)
!140 = !{!3, !3, !3, !3, !3}
!141 = !{!142, !143, !144, !145, !146}
!142 = !DILocalVariable(name: "x0", arg: 1, scope: !138, file: !114, line: 55, type: !3)
!143 = !DILocalVariable(name: "y0", arg: 2, scope: !138, file: !114, line: 55, type: !3)
!144 = !DILocalVariable(name: "x1", arg: 3, scope: !138, file: !114, line: 55, type: !3)
!145 = !DILocalVariable(name: "y1", arg: 4, scope: !138, file: !114, line: 55, type: !3)
!146 = !DILocalVariable(name: "result", scope: !138, file: !114, line: 56, type: !3)
!147 = !DILocation(line: 0, scope: !138)
!148 = !DILocation(line: 58, column: 12, scope: !149, atomGroup: 2, atomRank: 2)
!149 = distinct !DILexicalBlock(scope: !138, file: !114, line: 58, column: 9)
!150 = !DILocation(line: 58, column: 16, scope: !149, atomGroup: 2, atomRank: 1)
!151 = !DILocation(line: 61, column: 5, scope: !138, atomGroup: 8, atomRank: 1)
!152 = distinct !DISubprogram(name: "FontIcon_PutSprite", scope: !114, file: !114, line: 76, type: !153, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !170, keyInstructions: true)
!153 = !DISubroutineType(types: !154)
!154 = !{null, !28, !30, !155, !3, !3, !3, !6, !47, !3}
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64)
!156 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontIconDef", file: !18, line: 170, baseType: !157)
!157 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontIconDef", file: !18, line: 163, size: 96, elements: !158)
!158 = !{!159, !160, !161, !162, !163, !164}
!159 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !157, file: !18, line: 164, baseType: !11, size: 8)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !157, file: !18, line: 165, baseType: !11, size: 8, offset: 8)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "advance", scope: !157, file: !18, line: 166, baseType: !11, size: 8, offset: 16)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk03", scope: !157, file: !18, line: 167, baseType: !11, size: 8, offset: 24)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "frameCount", scope: !157, file: !18, line: 168, baseType: !22, size: 16, offset: 32)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "frameTime", scope: !157, file: !18, line: 169, baseType: !165, size: 48, offset: 48)
!165 = !DICompositeType(tag: DW_TAG_array_type, baseType: !166, size: 48, elements: !168)
!166 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !167)
!167 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!168 = !{!169}
!169 = !DISubrange(count: 6)
!170 = !{!171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195}
!171 = !DILocalVariable(name: "pkt", arg: 1, scope: !152, file: !114, line: 76, type: !28)
!172 = !DILocalVariable(name: "cmd", arg: 2, scope: !152, file: !114, line: 76, type: !30)
!173 = !DILocalVariable(name: "icon", arg: 3, scope: !152, file: !114, line: 76, type: !155)
!174 = !DILocalVariable(name: "frame", arg: 4, scope: !152, file: !114, line: 76, type: !3)
!175 = !DILocalVariable(name: "x", arg: 5, scope: !152, file: !114, line: 76, type: !3)
!176 = !DILocalVariable(name: "y", arg: 6, scope: !152, file: !114, line: 76, type: !3)
!177 = !DILocalVariable(name: "scale", arg: 7, scope: !152, file: !114, line: 76, type: !6)
!178 = !DILocalVariable(name: "color", arg: 8, scope: !152, file: !114, line: 77, type: !47)
!179 = !DILocalVariable(name: "vramBase", arg: 9, scope: !152, file: !114, line: 77, type: !3)
!180 = !DILocalVariable(name: "tex", scope: !152, file: !114, line: 78, type: !86)
!181 = !DILocalVariable(name: "size", scope: !152, file: !114, line: 79, type: !3)
!182 = !DILocalVariable(name: "tex0", scope: !152, file: !114, line: 80, type: !8)
!183 = !DILocalVariable(name: "reg", scope: !152, file: !114, line: 81, type: !8)
!184 = !DILocalVariable(name: "tbp", scope: !152, file: !114, line: 82, type: !3)
!185 = !DILocalVariable(name: "cbp", scope: !152, file: !114, line: 83, type: !3)
!186 = !DILocalVariable(name: "drawn", scope: !152, file: !114, line: 84, type: !3)
!187 = !DILocalVariable(name: "perRow", scope: !152, file: !114, line: 85, type: !3)
!188 = !DILocalVariable(name: "x0", scope: !152, file: !114, line: 86, type: !3)
!189 = !DILocalVariable(name: "y0", scope: !152, file: !114, line: 87, type: !3)
!190 = !DILocalVariable(name: "x1", scope: !152, file: !114, line: 88, type: !3)
!191 = !DILocalVariable(name: "y1", scope: !152, file: !114, line: 89, type: !3)
!192 = !DILocalVariable(name: "tu0", scope: !152, file: !114, line: 90, type: !3)
!193 = !DILocalVariable(name: "tv0", scope: !152, file: !114, line: 91, type: !3)
!194 = !DILocalVariable(name: "tu1", scope: !152, file: !114, line: 92, type: !3)
!195 = !DILocalVariable(name: "tv1", scope: !152, file: !114, line: 93, type: !3)
!196 = !DILocation(line: 0, scope: !152)
!197 = !DILocation(line: 96, column: 18, scope: !152)
!198 = !DILocation(line: 96, column: 18, scope: !152, atomGroup: 2, atomRank: 3)
!199 = !DILocation(line: 98, column: 19, scope: !152)
!200 = !DILocation(line: 98, column: 29, scope: !152, atomGroup: 4, atomRank: 3)
!201 = !DILocation(line: 98, column: 13, scope: !152, atomGroup: 4, atomRank: 2)
!202 = !DILocation(line: 106, column: 12, scope: !152)
!203 = !DILocation(line: 107, column: 12, scope: !152)
!204 = !DILocation(line: 0, scope: !138, inlinedAt: !205)
!205 = distinct !DILocation(line: 108, column: 9, scope: !206)
!206 = distinct !DILexicalBlock(scope: !152, file: !114, line: 108, column: 9)
!207 = !DILocation(line: 58, column: 12, scope: !149, inlinedAt: !205, atomGroup: 2, atomRank: 2)
!208 = !DILocation(line: 108, column: 9, scope: !206, atomGroup: 14, atomRank: 2)
!209 = !DILocation(line: 108, column: 9, scope: !206, atomGroup: 14, atomRank: 1)
!210 = !DILocation(line: 107, column: 20, scope: !152, atomGroup: 13, atomRank: 2)
!211 = !DILocation(line: 105, column: 12, scope: !152, atomGroup: 11, atomRank: 2)
!212 = !DILocation(line: 106, column: 20, scope: !152, atomGroup: 12, atomRank: 2)
!213 = !DILocation(line: 104, column: 12, scope: !152, atomGroup: 10, atomRank: 2)
!214 = !DILocation(line: 95, column: 12, scope: !152)
!215 = !DILocation(line: 95, column: 26, scope: !152)
!216 = !DILocation(line: 95, column: 36, scope: !152)
!217 = !DILocation(line: 95, column: 12, scope: !152, atomGroup: 1, atomRank: 2)
!218 = !DILocation(line: 101, column: 16, scope: !152)
!219 = !DILocation(line: 100, column: 16, scope: !152)
!220 = !DILocation(line: 97, column: 17, scope: !152)
!221 = !DILocation(line: 97, column: 17, scope: !152, atomGroup: 3, atomRank: 2)
!222 = !DILocation(line: 101, column: 20, scope: !152, atomGroup: 7, atomRank: 2)
!223 = !DILocation(line: 102, column: 13, scope: !152)
!224 = !DILocation(line: 102, column: 22, scope: !152)
!225 = !DILocation(line: 100, column: 20, scope: !152)
!226 = !DILocation(line: 100, column: 31, scope: !152, atomGroup: 6, atomRank: 2)
!227 = !DILocation(line: 103, column: 18, scope: !152)
!228 = !DILocation(line: 103, column: 22, scope: !152, atomGroup: 9, atomRank: 2)
!229 = !DILocation(line: 99, column: 17, scope: !152)
!230 = !DILocation(line: 96, column: 12, scope: !152, atomGroup: 2, atomRank: 2)
!231 = !DILocation(line: 99, column: 42, scope: !152, atomGroup: 5, atomRank: 2)
!232 = !DILocation(line: 109, column: 29, scope: !233)
!233 = distinct !DILexicalBlock(scope: !206, file: !114, line: 108, column: 46)
!234 = !DILocation(line: 109, column: 20, scope: !233, atomGroup: 15, atomRank: 2)
!235 = !DILocation(line: 110, column: 29, scope: !233)
!236 = !DILocation(line: 110, column: 20, scope: !233, atomGroup: 16, atomRank: 2)
!237 = !DILocation(line: 111, column: 31, scope: !233)
!238 = !DILocation(line: 111, column: 36, scope: !233, atomGroup: 17, atomRank: 2)
!239 = !DILocation(line: 112, column: 31, scope: !233)
!240 = !DILocation(line: 112, column: 36, scope: !233, atomGroup: 18, atomRank: 2)
!241 = !DILocation(line: 113, column: 10, scope: !233)
!242 = !DILocation(line: 113, column: 19, scope: !233, atomGroup: 19, atomRank: 1)
!243 = !DILocation(line: 114, column: 21, scope: !233)
!244 = !DILocation(line: 114, column: 32, scope: !233, atomGroup: 20, atomRank: 2)
!245 = !DILocation(line: 114, column: 10, scope: !233)
!246 = !DILocation(line: 114, column: 9, scope: !233)
!247 = !DILocation(line: 114, column: 19, scope: !233, atomGroup: 20, atomRank: 1)
!248 = !DILocation(line: 115, column: 14, scope: !233)
!249 = !DILocation(line: 115, column: 14, scope: !233, atomGroup: 21, atomRank: 2)
!250 = !DILocation(line: 115, column: 14, scope: !233, atomGroup: 21, atomRank: 1)
!251 = !DILocation(line: 116, column: 22, scope: !233)
!252 = !DILocation(line: 116, column: 31, scope: !233)
!253 = !DILocation(line: 116, column: 40, scope: !233)
!254 = !DILocation(line: 116, column: 49, scope: !233)
!255 = !DILocation(line: 116, column: 37, scope: !233, atomGroup: 22, atomRank: 2)
!256 = !DILocation(line: 116, column: 19, scope: !233, atomGroup: 22, atomRank: 1)
!257 = !DILocation(line: 117, column: 22, scope: !233)
!258 = !DILocation(line: 117, column: 30, scope: !233)
!259 = !DILocation(line: 117, column: 39, scope: !233)
!260 = !DILocation(line: 117, column: 47, scope: !233)
!261 = !DILocation(line: 117, column: 54, scope: !233, atomGroup: 23, atomRank: 2)
!262 = !DILocation(line: 117, column: 10, scope: !233)
!263 = !DILocation(line: 117, column: 9, scope: !233)
!264 = !DILocation(line: 117, column: 19, scope: !233, atomGroup: 23, atomRank: 1)
!265 = !DILocation(line: 118, column: 14, scope: !233)
!266 = !DILocation(line: 118, column: 14, scope: !233, atomGroup: 24, atomRank: 2)
!267 = !DILocation(line: 118, column: 14, scope: !233, atomGroup: 24, atomRank: 1)
!268 = !DILocation(line: 119, column: 22, scope: !233)
!269 = !DILocation(line: 119, column: 31, scope: !233)
!270 = !DILocation(line: 119, column: 40, scope: !233)
!271 = !DILocation(line: 119, column: 49, scope: !233)
!272 = !DILocation(line: 119, column: 37, scope: !233, atomGroup: 25, atomRank: 2)
!273 = !DILocation(line: 119, column: 19, scope: !233, atomGroup: 25, atomRank: 1)
!274 = !DILocation(line: 120, column: 22, scope: !233)
!275 = !DILocation(line: 120, column: 30, scope: !233)
!276 = !DILocation(line: 120, column: 39, scope: !233)
!277 = !DILocation(line: 120, column: 47, scope: !233)
!278 = !DILocation(line: 120, column: 54, scope: !233, atomGroup: 26, atomRank: 2)
!279 = !DILocation(line: 120, column: 10, scope: !233)
!280 = !DILocation(line: 120, column: 9, scope: !233)
!281 = !DILocation(line: 120, column: 19, scope: !233, atomGroup: 26, atomRank: 1)
!282 = !DILocation(line: 121, column: 14, scope: !233)
!283 = !DILocation(line: 121, column: 14, scope: !233, atomGroup: 27, atomRank: 2)
!284 = !DILocation(line: 121, column: 14, scope: !233, atomGroup: 27, atomRank: 1)
!285 = !DILocation(line: 122, column: 5, scope: !233)
!286 = !DILocation(line: 123, column: 1, scope: !152, atomGroup: 28, atomRank: 1)
!287 = distinct !DISubprogram(name: "FontIcon_GetAnimLength", scope: !114, file: !114, line: 126, type: !288, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !307, keyInstructions: true)
!288 = !DISubroutineType(types: !289)
!289 = !{!3, !290}
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 64)
!291 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontIconEntry", file: !18, line: 177, baseType: !292)
!292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontIconEntry", file: !18, line: 173, size: 96, elements: !293)
!293 = !{!294, !304, !306}
!294 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !292, file: !18, line: 174, baseType: !295, size: 32)
!295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !296, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontIconName", file: !18, line: 160, baseType: !297)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FontIconName", file: !18, line: 157, size: 96, elements: !298)
!298 = !{!299, !303}
!299 = !DIDerivedType(tag: DW_TAG_member, name: "chars", scope: !297, file: !18, line: 158, baseType: !300, size: 64)
!300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 64, elements: !301)
!301 = !{!302}
!302 = !DISubrange(count: 4)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !297, file: !18, line: 159, baseType: !3, size: 32, offset: 64)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "icon", scope: !292, file: !18, line: 175, baseType: !305, size: 32, offset: 32)
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 32)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !292, file: !18, line: 176, baseType: !6, size: 32, offset: 64)
!307 = !{!308, !309, !310}
!308 = !DILocalVariable(name: "entry", arg: 1, scope: !287, file: !114, line: 126, type: !290)
!309 = !DILocalVariable(name: "total", scope: !287, file: !114, line: 127, type: !3)
!310 = !DILocalVariable(name: "i", scope: !287, file: !114, line: 128, type: !3)
!311 = !DILocation(line: 0, scope: !287)
!312 = !DILocation(line: 130, column: 19, scope: !313, atomGroup: 35, atomRank: 1)
!313 = distinct !DILexicalBlock(scope: !287, file: !114, line: 130, column: 5)
!314 = !DILocation(line: 130, column: 5, scope: !287, atomGroup: 36, atomRank: 1)
!315 = !DILocation(line: 130, column: 5, scope: !287)
!316 = !DILocation(line: 131, column: 18, scope: !317)
!317 = distinct !DILexicalBlock(scope: !313, file: !114, line: 130, column: 51)
!318 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 5, atomRank: 2)
!319 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 179, atomRank: 2)
!320 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 183, atomRank: 2)
!321 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 187, atomRank: 2)
!322 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 191, atomRank: 2)
!323 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 195, atomRank: 2)
!324 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 199, atomRank: 2)
!325 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 203, atomRank: 2)
!326 = !DILocation(line: 130, column: 47, scope: !313, atomGroup: 204, atomRank: 2)
!327 = !DILocation(line: 130, column: 5, scope: !287, atomGroup: 206, atomRank: 1)
!328 = distinct !{!328, !315, !329}
!329 = !DILocation(line: 132, column: 5, scope: !287)
!330 = !DILocation(line: 130, column: 5, scope: !287, atomGroup: 4, atomRank: 1)
!331 = !DILocation(line: 131, column: 15, scope: !317, atomGroup: 175, atomRank: 2)
!332 = !DILocation(line: 130, column: 47, scope: !313, atomGroup: 176, atomRank: 2)
!333 = !DILocation(line: 130, column: 5, scope: !287, atomGroup: 178, atomRank: 1)
!334 = distinct !{!334, !335}
!335 = !{!"llvm.loop.unroll.disable"}
!336 = !DILocation(line: 133, column: 5, scope: !287, atomGroup: 9, atomRank: 1)
!337 = distinct !DISubprogram(name: "FontIcon_GetTotalLength", scope: !114, file: !114, line: 137, type: !338, scopeLine: 137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !341, keyInstructions: true)
!338 = !DISubroutineType(types: !339)
!339 = !{!3, !340, !3}
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!341 = !{!342, !343, !344, !345}
!342 = !DILocalVariable(name: "str", arg: 1, scope: !337, file: !114, line: 137, type: !340)
!343 = !DILocalVariable(name: "padType", arg: 2, scope: !337, file: !114, line: 137, type: !3)
!344 = !DILocalVariable(name: "total", scope: !337, file: !114, line: 138, type: !3)
!345 = !DILocalVariable(name: "entry", scope: !337, file: !114, line: 139, type: !346)
!346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 32)
!347 = !DILocation(line: 0, scope: !337)
!348 = !DILocation(line: 142, column: 13, scope: !349)
!349 = distinct !DILexicalBlock(scope: !350, file: !114, line: 142, column: 13)
!350 = distinct !DILexicalBlock(scope: !337, file: !114, line: 141, column: 8)
!351 = !DILocation(line: 142, column: 18, scope: !349, atomGroup: 44, atomRank: 2)
!352 = !DILocation(line: 142, column: 18, scope: !349, atomGroup: 44, atomRank: 1)
!353 = !DILocation(line: 202, column: 44, scope: !354, inlinedAt: !363)
!354 = distinct !DISubprogram(name: "FontIcon_Find", scope: !114, file: !114, line: 201, type: !355, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !357, keyInstructions: true)
!355 = !DISubroutineType(types: !356)
!356 = !{!290, !340, !3}
!357 = !{!358, !359, !360, !361, !362}
!358 = !DILocalVariable(name: "str", arg: 1, scope: !354, file: !114, line: 201, type: !340)
!359 = !DILocalVariable(name: "padType", arg: 2, scope: !354, file: !114, line: 201, type: !3)
!360 = !DILocalVariable(name: "entry", scope: !354, file: !114, line: 202, type: !346)
!361 = !DILocalVariable(name: "best", scope: !354, file: !114, line: 203, type: !346)
!362 = !DILocalVariable(name: "name", scope: !354, file: !114, line: 204, type: !295)
!363 = distinct !DILocation(line: 145, column: 17, scope: !350)
!364 = !DILocation(line: 0, scope: !354, inlinedAt: !363)
!365 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !363, atomGroup: 41, atomRank: 1)
!366 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !363)
!367 = distinct !DILexicalBlock(scope: !368, file: !114, line: 208, column: 13)
!368 = distinct !DILexicalBlock(scope: !354, file: !114, line: 206, column: 30)
!369 = !DILocalVariable(name: "str", arg: 1, scope: !370, file: !114, line: 219, type: !340)
!370 = distinct !DISubprogram(name: "FontTag_Match", scope: !114, file: !114, line: 219, type: !371, scopeLine: 219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !373, keyInstructions: true)
!371 = !DISubroutineType(types: !372)
!372 = !{!3, !340, !340, !3}
!373 = !{!369, !374, !375, !376, !377}
!374 = !DILocalVariable(name: "name", arg: 2, scope: !370, file: !114, line: 219, type: !340)
!375 = !DILocalVariable(name: "len", arg: 3, scope: !370, file: !114, line: 219, type: !3)
!376 = !DILocalVariable(name: "result", scope: !370, file: !114, line: 220, type: !3)
!377 = !DILocalVariable(name: "i", scope: !370, file: !114, line: 221, type: !3)
!378 = !DILocation(line: 0, scope: !370, inlinedAt: !379)
!379 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !363)
!380 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !379, atomGroup: 37, atomRank: 1)
!381 = distinct !DILexicalBlock(scope: !370, file: !114, line: 223, column: 5)
!382 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !379, atomGroup: 38, atomRank: 1)
!383 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !363)
!384 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !379)
!385 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !379)
!386 = distinct !DILexicalBlock(scope: !387, file: !114, line: 224, column: 13)
!387 = distinct !DILexicalBlock(scope: !381, file: !114, line: 223, column: 31)
!388 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !379, atomGroup: 5, atomRank: 2)
!389 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !379, atomGroup: 5, atomRank: 1)
!390 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !379)
!391 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !379, atomGroup: 8, atomRank: 2)
!392 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !379, atomGroup: 8, atomRank: 1)
!393 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !379, atomGroup: 7, atomRank: 2)
!394 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !379, atomGroup: 6, atomRank: 2)
!395 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !379, atomGroup: 11, atomRank: 2)
!396 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !379, atomGroup: 3, atomRank: 1)
!397 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !379, atomGroup: 4, atomRank: 1)
!398 = distinct !{!398, !384, !399}
!399 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !379)
!400 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !363, atomGroup: 7, atomRank: 2)
!401 = distinct !DILexicalBlock(scope: !402, file: !114, line: 209, column: 17)
!402 = distinct !DILexicalBlock(scope: !367, file: !114, line: 208, column: 57)
!403 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !363, atomGroup: 7, atomRank: 1)
!404 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !363)
!405 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !363)
!406 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !363, atomGroup: 8, atomRank: 2)
!407 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !363, atomGroup: 8, atomRank: 1)
!408 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !363)
!409 = distinct !DILexicalBlock(scope: !401, file: !114, line: 209, column: 59)
!410 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !363, atomGroup: 10, atomRank: 2)
!411 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !363)
!412 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !363, atomGroup: 3, atomRank: 1)
!413 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !363, atomGroup: 4, atomRank: 1)
!414 = distinct !{!414, !415, !416}
!415 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !363)
!416 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !363)
!417 = !DILocation(line: 146, column: 19, scope: !418, atomGroup: 5, atomRank: 2)
!418 = distinct !DILexicalBlock(scope: !350, file: !114, line: 146, column: 13)
!419 = !DILocation(line: 146, column: 19, scope: !418, atomGroup: 5, atomRank: 1)
!420 = !DILocation(line: 215, column: 12, scope: !354, inlinedAt: !363, atomGroup: 12, atomRank: 2)
!421 = !DILocation(line: 0, scope: !287, inlinedAt: !422)
!422 = distinct !DILocation(line: 149, column: 18, scope: !350)
!423 = !DILocation(line: 130, column: 19, scope: !313, inlinedAt: !422, atomGroup: 35, atomRank: 1)
!424 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !422, atomGroup: 36, atomRank: 1)
!425 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !422)
!426 = !DILocation(line: 131, column: 18, scope: !317, inlinedAt: !422)
!427 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 5, atomRank: 2)
!428 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 211, atomRank: 2)
!429 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 215, atomRank: 2)
!430 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 219, atomRank: 2)
!431 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 223, atomRank: 2)
!432 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 227, atomRank: 2)
!433 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 231, atomRank: 2)
!434 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 235, atomRank: 2)
!435 = !DILocation(line: 130, column: 47, scope: !313, inlinedAt: !422, atomGroup: 236, atomRank: 2)
!436 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !422, atomGroup: 238, atomRank: 1)
!437 = distinct !{!437, !425, !438}
!438 = !DILocation(line: 132, column: 5, scope: !287, inlinedAt: !422)
!439 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !422, atomGroup: 4, atomRank: 1)
!440 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !422, atomGroup: 207, atomRank: 2)
!441 = !DILocation(line: 130, column: 47, scope: !313, inlinedAt: !422, atomGroup: 208, atomRank: 2)
!442 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !422, atomGroup: 210, atomRank: 1)
!443 = distinct !{!443, !335}
!444 = !DILocation(line: 149, column: 15, scope: !350, atomGroup: 7, atomRank: 2)
!445 = !DILocation(line: 150, column: 23, scope: !350)
!446 = !DILocation(line: 150, column: 29, scope: !350)
!447 = !DILocation(line: 150, column: 13, scope: !350)
!448 = !DILocation(line: 150, column: 13, scope: !350, atomGroup: 8, atomRank: 2)
!449 = !DILocation(line: 142, column: 18, scope: !349, atomGroup: 2, atomRank: 2)
!450 = !DILocation(line: 142, column: 18, scope: !349, atomGroup: 2, atomRank: 1)
!451 = distinct !{!451, !452, !453}
!452 = !DILocation(line: 141, column: 5, scope: !337)
!453 = !DILocation(line: 151, column: 15, scope: !337)
!454 = !DILocation(line: 152, column: 5, scope: !337, atomGroup: 11, atomRank: 1)
!455 = !DILocation(line: 0, scope: !354)
!456 = !DILocation(line: 202, column: 44, scope: !354)
!457 = !DILocation(line: 202, column: 44, scope: !354, atomGroup: 1, atomRank: 2)
!458 = !DILocation(line: 206, column: 19, scope: !354)
!459 = !DILocation(line: 206, column: 24, scope: !354, atomGroup: 40, atomRank: 1)
!460 = !DILocation(line: 206, column: 5, scope: !354, atomGroup: 41, atomRank: 1)
!461 = !DILocation(line: 208, column: 51, scope: !367)
!462 = !DILocation(line: 0, scope: !370, inlinedAt: !463)
!463 = distinct !DILocation(line: 208, column: 13, scope: !367)
!464 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !463, atomGroup: 37, atomRank: 1)
!465 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !463, atomGroup: 38, atomRank: 1)
!466 = !DILocation(line: 208, column: 32, scope: !367)
!467 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !463)
!468 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !463)
!469 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !463, atomGroup: 5, atomRank: 2)
!470 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !463, atomGroup: 5, atomRank: 1)
!471 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !463)
!472 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !463, atomGroup: 8, atomRank: 2)
!473 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !463, atomGroup: 8, atomRank: 1)
!474 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !463, atomGroup: 7, atomRank: 2)
!475 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !463, atomGroup: 6, atomRank: 2)
!476 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !463, atomGroup: 11, atomRank: 2)
!477 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !463, atomGroup: 3, atomRank: 1)
!478 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !463, atomGroup: 4, atomRank: 1)
!479 = distinct !{!479, !467, !480}
!480 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !463)
!481 = !DILocation(line: 209, column: 22, scope: !401, atomGroup: 7, atomRank: 2)
!482 = !DILocation(line: 209, column: 27, scope: !401, atomGroup: 7, atomRank: 1)
!483 = !DILocation(line: 209, column: 36, scope: !401)
!484 = !DILocation(line: 209, column: 42, scope: !401)
!485 = !DILocation(line: 209, column: 46, scope: !401, atomGroup: 8, atomRank: 2)
!486 = !DILocation(line: 209, column: 27, scope: !401, atomGroup: 8, atomRank: 1)
!487 = !DILocation(line: 211, column: 13, scope: !409)
!488 = !DILocation(line: 213, column: 14, scope: !368, atomGroup: 10, atomRank: 2)
!489 = !DILocation(line: 206, column: 24, scope: !354, atomGroup: 3, atomRank: 1)
!490 = !DILocation(line: 206, column: 5, scope: !354, atomGroup: 4, atomRank: 1)
!491 = distinct !{!491, !492, !493}
!492 = !DILocation(line: 206, column: 5, scope: !354)
!493 = !DILocation(line: 214, column: 5, scope: !354)
!494 = !DILocation(line: 215, column: 12, scope: !354, atomGroup: 12, atomRank: 2)
!495 = !DILocation(line: 215, column: 5, scope: !354, atomGroup: 12, atomRank: 1)
!496 = distinct !DISubprogram(name: "FontIcon_GetMaxSize", scope: !114, file: !114, line: 156, type: !338, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !497, keyInstructions: true)
!497 = !{!498, !499, !500, !501}
!498 = !DILocalVariable(name: "str", arg: 1, scope: !496, file: !114, line: 156, type: !340)
!499 = !DILocalVariable(name: "padType", arg: 2, scope: !496, file: !114, line: 156, type: !3)
!500 = !DILocalVariable(name: "max", scope: !496, file: !114, line: 157, type: !3)
!501 = !DILocalVariable(name: "entry", scope: !496, file: !114, line: 158, type: !346)
!502 = !DILocation(line: 0, scope: !496)
!503 = !DILocation(line: 160, column: 12, scope: !496)
!504 = !DILocation(line: 160, column: 17, scope: !496, atomGroup: 47, atomRank: 1)
!505 = !DILocation(line: 160, column: 5, scope: !496, atomGroup: 48, atomRank: 1)
!506 = !DILocation(line: 202, column: 44, scope: !354, inlinedAt: !507)
!507 = distinct !DILocation(line: 161, column: 17, scope: !508)
!508 = distinct !DILexicalBlock(scope: !496, file: !114, line: 160, column: 23)
!509 = !DILocation(line: 0, scope: !354, inlinedAt: !507)
!510 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !507, atomGroup: 41, atomRank: 1)
!511 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !507)
!512 = !DILocation(line: 0, scope: !370, inlinedAt: !513)
!513 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !507)
!514 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !513, atomGroup: 37, atomRank: 1)
!515 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !513, atomGroup: 38, atomRank: 1)
!516 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !507)
!517 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !513)
!518 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !513)
!519 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !513, atomGroup: 5, atomRank: 2)
!520 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !513, atomGroup: 5, atomRank: 1)
!521 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !513)
!522 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !513, atomGroup: 8, atomRank: 2)
!523 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !513, atomGroup: 8, atomRank: 1)
!524 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !513, atomGroup: 7, atomRank: 2)
!525 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !513, atomGroup: 6, atomRank: 2)
!526 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !513, atomGroup: 11, atomRank: 2)
!527 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !513, atomGroup: 3, atomRank: 1)
!528 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !513, atomGroup: 4, atomRank: 1)
!529 = distinct !{!529, !517, !530}
!530 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !513)
!531 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !507, atomGroup: 7, atomRank: 2)
!532 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !507, atomGroup: 7, atomRank: 1)
!533 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !507)
!534 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !507)
!535 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !507, atomGroup: 8, atomRank: 2)
!536 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !507, atomGroup: 8, atomRank: 1)
!537 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !507)
!538 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !507, atomGroup: 10, atomRank: 2)
!539 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !507)
!540 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !507, atomGroup: 3, atomRank: 1)
!541 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !507, atomGroup: 4, atomRank: 1)
!542 = distinct !{!542, !543, !544}
!543 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !507)
!544 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !507)
!545 = !DILocation(line: 162, column: 19, scope: !546, atomGroup: 5, atomRank: 2)
!546 = distinct !DILexicalBlock(scope: !508, file: !114, line: 162, column: 13)
!547 = !DILocation(line: 162, column: 19, scope: !546, atomGroup: 5, atomRank: 1)
!548 = !DILocation(line: 163, column: 30, scope: !549)
!549 = distinct !DILexicalBlock(scope: !550, file: !114, line: 163, column: 17)
!550 = distinct !DILexicalBlock(scope: !546, file: !114, line: 162, column: 25)
!551 = !DILocation(line: 163, column: 36, scope: !549)
!552 = !DILocation(line: 163, column: 23, scope: !549)
!553 = !DILocation(line: 163, column: 21, scope: !549, atomGroup: 6, atomRank: 1)
!554 = !DILocation(line: 166, column: 27, scope: !550)
!555 = !DILocation(line: 166, column: 33, scope: !550)
!556 = !DILocation(line: 166, column: 17, scope: !550)
!557 = !DILocation(line: 166, column: 17, scope: !550, atomGroup: 8, atomRank: 2)
!558 = !DILocation(line: 160, column: 17, scope: !496, atomGroup: 2, atomRank: 1)
!559 = !DILocation(line: 160, column: 5, scope: !496, atomGroup: 3, atomRank: 1)
!560 = distinct !{!560, !561, !562}
!561 = !DILocation(line: 160, column: 5, scope: !496)
!562 = !DILocation(line: 170, column: 5, scope: !496)
!563 = !DILocation(line: 171, column: 5, scope: !496, atomGroup: 11, atomRank: 1)
!564 = distinct !DISubprogram(name: "FontIcon_GetFrame", scope: !114, file: !114, line: 175, type: !565, scopeLine: 175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !567, keyInstructions: true)
!565 = !DISubroutineType(types: !566)
!566 = !{!3, !290, !155, !3, !3}
!567 = !{!568, !569, !570, !571, !572, !573, !574, !575, !576}
!568 = !DILocalVariable(name: "entry", arg: 1, scope: !564, file: !114, line: 175, type: !290)
!569 = !DILocalVariable(name: "icon", arg: 2, scope: !564, file: !114, line: 175, type: !155)
!570 = !DILocalVariable(name: "length", arg: 3, scope: !564, file: !114, line: 175, type: !3)
!571 = !DILocalVariable(name: "start", arg: 4, scope: !564, file: !114, line: 175, type: !3)
!572 = !DILocalVariable(name: "frame", scope: !564, file: !114, line: 176, type: !3)
!573 = !DILocalVariable(name: "t", scope: !564, file: !114, line: 177, type: !3)
!574 = !DILocalVariable(name: "sum", scope: !564, file: !114, line: 178, type: !3)
!575 = !DILocalVariable(name: "i", scope: !564, file: !114, line: 179, type: !3)
!576 = !DILocalVariable(name: "n", scope: !564, file: !114, line: 180, type: !3)
!577 = !DILocation(line: 0, scope: !564)
!578 = !DILocation(line: 182, column: 15, scope: !579)
!579 = distinct !DILexicalBlock(scope: !564, file: !114, line: 182, column: 9)
!580 = !DILocation(line: 182, column: 9, scope: !579)
!581 = !DILocation(line: 182, column: 26, scope: !579, atomGroup: 2, atomRank: 2)
!582 = !DILocation(line: 182, column: 26, scope: !579, atomGroup: 2, atomRank: 1)
!583 = !DILocation(line: 183, column: 13, scope: !584)
!584 = distinct !DILexicalBlock(scope: !579, file: !114, line: 182, column: 32)
!585 = !DILocation(line: 183, column: 28, scope: !584)
!586 = !DILocation(line: 183, column: 37, scope: !584, atomGroup: 3, atomRank: 2)
!587 = !DILocation(line: 184, column: 15, scope: !588, atomGroup: 4, atomRank: 2)
!588 = distinct !DILexicalBlock(scope: !584, file: !114, line: 184, column: 13)
!589 = !DILocation(line: 184, column: 15, scope: !588, atomGroup: 4, atomRank: 1)
!590 = !DILocation(line: 187, column: 23, scope: !591, atomGroup: 7, atomRank: 2)
!591 = distinct !DILexicalBlock(scope: !588, file: !114, line: 184, column: 20)
!592 = !DILocation(line: 189, column: 37, scope: !593)
!593 = distinct !DILexicalBlock(scope: !594, file: !114, line: 189, column: 21)
!594 = distinct !DILexicalBlock(scope: !595, file: !114, line: 188, column: 37)
!595 = distinct !DILexicalBlock(scope: !591, file: !114, line: 188, column: 13)
!596 = !DILocation(line: 188, column: 27, scope: !595, atomGroup: 9, atomRank: 1)
!597 = !DILocation(line: 188, column: 13, scope: !591, atomGroup: 50, atomRank: 1)
!598 = !DILocation(line: 189, column: 31, scope: !593)
!599 = !DILocation(line: 189, column: 29, scope: !593)
!600 = !DILocation(line: 189, column: 23, scope: !593, atomGroup: 11, atomRank: 2)
!601 = !DILocation(line: 189, column: 23, scope: !593, atomGroup: 11, atomRank: 1)
!602 = !DILocation(line: 188, column: 33, scope: !595, atomGroup: 15, atomRank: 2)
!603 = !DILocation(line: 188, column: 13, scope: !591, atomGroup: 10, atomRank: 1)
!604 = distinct !{!604, !605, !606}
!605 = !DILocation(line: 188, column: 13, scope: !591)
!606 = !DILocation(line: 194, column: 13, scope: !591)
!607 = !DILocation(line: 197, column: 5, scope: !564, atomGroup: 18, atomRank: 1)
!608 = !DILocation(line: 0, scope: !370)
!609 = !DILocation(line: 223, column: 19, scope: !381, atomGroup: 37, atomRank: 1)
!610 = !DILocation(line: 223, column: 5, scope: !370, atomGroup: 38, atomRank: 1)
!611 = !DILocation(line: 224, column: 13, scope: !386)
!612 = !DILocation(line: 224, column: 18, scope: !386, atomGroup: 5, atomRank: 2)
!613 = !DILocation(line: 224, column: 23, scope: !386, atomGroup: 5, atomRank: 1)
!614 = !DILocation(line: 224, column: 36, scope: !386)
!615 = !DILocation(line: 224, column: 33, scope: !386, atomGroup: 8, atomRank: 2)
!616 = !DILocation(line: 224, column: 23, scope: !386, atomGroup: 8, atomRank: 1)
!617 = !DILocation(line: 224, column: 41, scope: !386, atomGroup: 7, atomRank: 2)
!618 = !DILocation(line: 224, column: 30, scope: !386, atomGroup: 6, atomRank: 2)
!619 = !DILocation(line: 223, column: 27, scope: !381, atomGroup: 11, atomRank: 2)
!620 = !DILocation(line: 223, column: 19, scope: !381, atomGroup: 3, atomRank: 1)
!621 = !DILocation(line: 223, column: 5, scope: !370, atomGroup: 4, atomRank: 1)
!622 = distinct !{!622, !623, !624}
!623 = !DILocation(line: 223, column: 5, scope: !370)
!624 = !DILocation(line: 228, column: 5, scope: !370)
!625 = !DILocation(line: 229, column: 5, scope: !370, atomGroup: 14, atomRank: 1)
!626 = distinct !DISubprogram(name: "FontTag_CopyArg", scope: !114, file: !114, line: 233, type: !627, scopeLine: 233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !629, keyInstructions: true)
!627 = !DISubroutineType(types: !628)
!628 = !{!3, !73, !340, !3, !22}
!629 = !{!630, !631, !632, !633, !634, !635}
!630 = !DILocalVariable(name: "src", arg: 1, scope: !626, file: !114, line: 233, type: !73)
!631 = !DILocalVariable(name: "dst", arg: 2, scope: !626, file: !114, line: 233, type: !340)
!632 = !DILocalVariable(name: "max", arg: 3, scope: !626, file: !114, line: 233, type: !3)
!633 = !DILocalVariable(name: "stop", arg: 4, scope: !626, file: !114, line: 233, type: !22)
!634 = !DILocalVariable(name: "p", scope: !626, file: !114, line: 234, type: !21)
!635 = !DILocalVariable(name: "i", scope: !626, file: !114, line: 235, type: !3)
!636 = !DILocation(line: 0, scope: !626)
!637 = !DILocation(line: 234, column: 30, scope: !626, atomGroup: 1, atomRank: 2)
!638 = !DILocation(line: 237, column: 19, scope: !639, atomGroup: 51, atomRank: 1)
!639 = distinct !DILexicalBlock(scope: !626, file: !114, line: 237, column: 5)
!640 = !DILocation(line: 237, column: 5, scope: !626, atomGroup: 52, atomRank: 1)
!641 = !DILocation(line: 238, column: 13, scope: !642)
!642 = distinct !DILexicalBlock(scope: !643, file: !114, line: 238, column: 13)
!643 = distinct !DILexicalBlock(scope: !639, file: !114, line: 237, column: 31)
!644 = !DILocation(line: 238, column: 16, scope: !642, atomGroup: 5, atomRank: 2)
!645 = !DILocation(line: 238, column: 16, scope: !642, atomGroup: 5, atomRank: 1)
!646 = !DILocation(line: 241, column: 20, scope: !643, atomGroup: 8, atomRank: 2)
!647 = !DILocation(line: 241, column: 13, scope: !643, atomGroup: 9, atomRank: 2)
!648 = !DILocation(line: 241, column: 16, scope: !643, atomGroup: 7, atomRank: 1)
!649 = !DILocation(line: 237, column: 27, scope: !639, atomGroup: 10, atomRank: 2)
!650 = !DILocation(line: 237, column: 19, scope: !639, atomGroup: 3, atomRank: 1)
!651 = !DILocation(line: 237, column: 5, scope: !626, atomGroup: 4, atomRank: 1)
!652 = distinct !{!652, !653, !654}
!653 = !DILocation(line: 237, column: 5, scope: !626)
!654 = !DILocation(line: 242, column: 5, scope: !626)
!655 = !DILocation(line: 237, scope: !626, atomGroup: 2, atomRank: 1)
!656 = !DILocation(line: 243, column: 10, scope: !626, atomGroup: 12, atomRank: 1)
!657 = !DILocation(line: 244, column: 10, scope: !626, atomGroup: 13, atomRank: 1)
!658 = !DILocation(line: 245, column: 14, scope: !626, atomGroup: 15, atomRank: 3)
!659 = !DILocation(line: 245, column: 14, scope: !626, atomGroup: 15, atomRank: 2)
!660 = !DILocation(line: 245, column: 5, scope: !626, atomGroup: 15, atomRank: 1)
!661 = distinct !DISubprogram(name: "FontTag_ToAscii", scope: !114, file: !114, line: 249, type: !662, scopeLine: 249, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !666, keyInstructions: true)
!662 = !DISubroutineType(types: !663)
!663 = !{null, !340, !664, !3}
!664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !665, size: 64)
!665 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!666 = !{!667, !668, !669, !670}
!667 = !DILocalVariable(name: "src", arg: 1, scope: !661, file: !114, line: 249, type: !340)
!668 = !DILocalVariable(name: "dst", arg: 2, scope: !661, file: !114, line: 249, type: !664)
!669 = !DILocalVariable(name: "max", arg: 3, scope: !661, file: !114, line: 249, type: !3)
!670 = !DILocalVariable(name: "i", scope: !661, file: !114, line: 250, type: !3)
!671 = !DILocation(line: 0, scope: !661)
!672 = !DILocation(line: 252, column: 19, scope: !673, atomGroup: 53, atomRank: 1)
!673 = distinct !DILexicalBlock(scope: !661, file: !114, line: 252, column: 5)
!674 = !DILocation(line: 252, column: 5, scope: !661, atomGroup: 54, atomRank: 1)
!675 = !DILocation(line: 253, column: 13, scope: !676)
!676 = distinct !DILexicalBlock(scope: !677, file: !114, line: 253, column: 13)
!677 = distinct !DILexicalBlock(scope: !673, file: !114, line: 252, column: 31)
!678 = !DILocation(line: 253, column: 18, scope: !676, atomGroup: 4, atomRank: 2)
!679 = !DILocation(line: 253, column: 18, scope: !676, atomGroup: 4, atomRank: 1)
!680 = !DILocation(line: 256, column: 13, scope: !677, atomGroup: 7, atomRank: 2)
!681 = !DILocation(line: 256, column: 16, scope: !677, atomGroup: 6, atomRank: 1)
!682 = !DILocation(line: 257, column: 12, scope: !677, atomGroup: 8, atomRank: 2)
!683 = !DILocation(line: 252, column: 27, scope: !673, atomGroup: 9, atomRank: 2)
!684 = !DILocation(line: 252, column: 19, scope: !673, atomGroup: 2, atomRank: 1)
!685 = !DILocation(line: 252, column: 5, scope: !661, atomGroup: 3, atomRank: 1)
!686 = distinct !{!686, !687, !688}
!687 = !DILocation(line: 252, column: 5, scope: !661)
!688 = !DILocation(line: 258, column: 5, scope: !661)
!689 = !DILocation(line: 259, column: 1, scope: !661, atomGroup: 11, atomRank: 1)
!690 = distinct !DISubprogram(name: "FontIcon_Begin", scope: !114, file: !114, line: 262, type: !64, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !691, keyInstructions: true)
!691 = !{!692}
!692 = !DILocalVariable(name: "vramBase", arg: 1, scope: !690, file: !114, line: 262, type: !3)
!693 = !DILocation(line: 0, scope: !690)
!694 = !DILocation(line: 263, column: 10, scope: !695)
!695 = distinct !DILexicalBlock(scope: !690, file: !114, line: 263, column: 9)
!696 = !DILocation(line: 263, column: 10, scope: !695, atomGroup: 1, atomRank: 2)
!697 = !DILocation(line: 263, column: 9, scope: !695, atomGroup: 1, atomRank: 1)
!698 = !DILocation(line: 0, scope: !124, inlinedAt: !699)
!699 = distinct !DILocation(line: 264, column: 9, scope: !700)
!700 = distinct !DILexicalBlock(scope: !695, file: !114, line: 263, column: 29)
!701 = !DILocation(line: 51, column: 23, scope: !124, inlinedAt: !699)
!702 = !DILocation(line: 51, column: 46, scope: !124, inlinedAt: !699)
!703 = !DILocation(line: 51, column: 5, scope: !124, inlinedAt: !699)
!704 = !DILocation(line: 265, column: 27, scope: !700, atomGroup: 2, atomRank: 1)
!705 = !DILocation(line: 266, column: 5, scope: !700)
!706 = !DILocation(line: 267, column: 5, scope: !690, atomGroup: 3, atomRank: 1)
!707 = distinct !DISubprogram(name: "FontTag_Handle", scope: !114, file: !114, line: 271, type: !708, scopeLine: 272, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !710, keyInstructions: true)
!708 = !DISubroutineType(types: !709)
!709 = !{null, !28, !30, !30, !72, !72, !73, !3, !3}
!710 = !{!711, !712, !713, !714, !715, !716, !717, !718, !719, !721, !722, !725, !726}
!711 = !DILocalVariable(name: "pkt", arg: 1, scope: !707, file: !114, line: 271, type: !28)
!712 = !DILocalVariable(name: "cmd", arg: 2, scope: !707, file: !114, line: 271, type: !30)
!713 = !DILocalVariable(name: "saved", arg: 3, scope: !707, file: !114, line: 271, type: !30)
!714 = !DILocalVariable(name: "x", arg: 4, scope: !707, file: !114, line: 271, type: !72)
!715 = !DILocalVariable(name: "y", arg: 5, scope: !707, file: !114, line: 271, type: !72)
!716 = !DILocalVariable(name: "str", arg: 6, scope: !707, file: !114, line: 271, type: !73)
!717 = !DILocalVariable(name: "vramBase", arg: 7, scope: !707, file: !114, line: 271, type: !3)
!718 = !DILocalVariable(name: "draw", arg: 8, scope: !707, file: !114, line: 272, type: !3)
!719 = !DILocalVariable(name: "name", scope: !707, file: !114, line: 273, type: !720)
!720 = !DICompositeType(tag: DW_TAG_array_type, baseType: !665, size: 128, elements: !83)
!721 = !DILocalVariable(name: "p", scope: !707, file: !114, line: 274, type: !21)
!722 = !DILocalVariable(name: "def", scope: !707, file: !114, line: 275, type: !723)
!723 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !724, size: 32)
!724 = !DIDerivedType(tag: DW_TAG_typedef, name: "FontTagDef", file: !18, line: 195, baseType: !17)
!725 = !DILocalVariable(name: "i", scope: !707, file: !114, line: 276, type: !47)
!726 = !DILocalVariable(name: "ch", scope: !707, file: !114, line: 277, type: !22)
!727 = distinct !DIAssignID()
!728 = !DILocation(line: 0, scope: !707)
!729 = !DILocation(line: 273, column: 5, scope: !707)
!730 = !DILocation(line: 274, column: 30, scope: !707, atomGroup: 1, atomRank: 2)
!731 = !DILocation(line: 279, column: 23, scope: !707, atomGroup: 2, atomRank: 1)
!732 = !DILocation(line: 280, column: 9, scope: !733)
!733 = distinct !DILexicalBlock(scope: !707, file: !114, line: 280, column: 9)
!734 = !DILocation(line: 280, column: 12, scope: !733, atomGroup: 3, atomRank: 2)
!735 = !DILocation(line: 280, column: 12, scope: !733, atomGroup: 3, atomRank: 1)
!736 = !DILocation(line: 283, column: 55, scope: !737)
!737 = distinct !DILexicalBlock(scope: !738, file: !114, line: 283, column: 17)
!738 = distinct !DILexicalBlock(scope: !739, file: !114, line: 282, column: 40)
!739 = distinct !DILexicalBlock(scope: !740, file: !114, line: 282, column: 9)
!740 = distinct !DILexicalBlock(scope: !733, file: !114, line: 280, column: 20)
!741 = !DILocation(line: 283, column: 50, scope: !737)
!742 = !DILocation(line: 0, scope: !370, inlinedAt: !743)
!743 = distinct !DILocation(line: 283, column: 18, scope: !737)
!744 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !743, atomGroup: 37, atomRank: 1)
!745 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743, atomGroup: 38, atomRank: 1)
!746 = !DILocation(line: 283, column: 44, scope: !737)
!747 = !DILocation(line: 283, column: 39, scope: !737)
!748 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743)
!749 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !743)
!750 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !743, atomGroup: 5, atomRank: 2)
!751 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !743, atomGroup: 5, atomRank: 1)
!752 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !743)
!753 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !743, atomGroup: 8, atomRank: 2)
!754 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !743, atomGroup: 8, atomRank: 1)
!755 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !743, atomGroup: 7, atomRank: 2)
!756 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !743, atomGroup: 6, atomRank: 2)
!757 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !743, atomGroup: 11, atomRank: 2)
!758 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !743, atomGroup: 3, atomRank: 1)
!759 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743, atomGroup: 4, atomRank: 1)
!760 = distinct !{!760, !748, !761}
!761 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !743)
!762 = !DILocation(line: 286, column: 18, scope: !738)
!763 = !DILocation(line: 286, column: 18, scope: !738, atomGroup: 10, atomRank: 2)
!764 = !DILocation(line: 287, column: 22, scope: !765)
!765 = distinct !DILexicalBlock(scope: !738, file: !114, line: 287, column: 17)
!766 = !DILocation(line: 287, column: 29, scope: !765, atomGroup: 11, atomRank: 2)
!767 = !DILocation(line: 287, column: 29, scope: !765, atomGroup: 11, atomRank: 1)
!768 = !DILocation(line: 288, column: 24, scope: !769, atomGroup: 12, atomRank: 2)
!769 = distinct !DILexicalBlock(scope: !770, file: !114, line: 288, column: 21)
!770 = distinct !DILexicalBlock(scope: !765, file: !114, line: 287, column: 35)
!771 = !DILocation(line: 288, column: 24, scope: !769, atomGroup: 12, atomRank: 1)
!772 = !DILocation(line: 0, scope: !661, inlinedAt: !773)
!773 = distinct !DILocation(line: 289, column: 21, scope: !774)
!774 = distinct !DILexicalBlock(scope: !769, file: !114, line: 288, column: 32)
!775 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !773, atomGroup: 54, atomRank: 1)
!776 = !DILocation(line: 289, column: 37, scope: !774)
!777 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !773)
!778 = !DILocation(line: 253, column: 13, scope: !676, inlinedAt: !773)
!779 = !DILocation(line: 253, column: 18, scope: !676, inlinedAt: !773, atomGroup: 4, atomRank: 2)
!780 = !DILocation(line: 253, column: 18, scope: !676, inlinedAt: !773, atomGroup: 4, atomRank: 1)
!781 = !DILocation(line: 256, column: 13, scope: !677, inlinedAt: !773, atomGroup: 7, atomRank: 2)
!782 = !DILocation(line: 256, column: 16, scope: !677, inlinedAt: !773, atomGroup: 6, atomRank: 1)
!783 = !DILocation(line: 257, column: 12, scope: !677, inlinedAt: !773, atomGroup: 8, atomRank: 2)
!784 = !DILocation(line: 252, column: 27, scope: !673, inlinedAt: !773, atomGroup: 9, atomRank: 2)
!785 = !DILocation(line: 252, column: 19, scope: !673, inlinedAt: !773, atomGroup: 2, atomRank: 1)
!786 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !773, atomGroup: 3, atomRank: 1)
!787 = distinct !{!787, !777, !788}
!788 = !DILocation(line: 258, column: 5, scope: !661, inlinedAt: !773)
!789 = !DILocation(line: 292, column: 27, scope: !790, atomGroup: 14, atomRank: 2)
!790 = distinct !DILexicalBlock(scope: !765, file: !114, line: 292, column: 24)
!791 = !DILocation(line: 292, column: 27, scope: !790, atomGroup: 14, atomRank: 1)
!792 = !DILocation(line: 0, scope: !661, inlinedAt: !793)
!793 = distinct !DILocation(line: 293, column: 17, scope: !794)
!794 = distinct !DILexicalBlock(scope: !790, file: !114, line: 292, column: 35)
!795 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !793, atomGroup: 54, atomRank: 1)
!796 = !DILocation(line: 293, column: 33, scope: !794)
!797 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !793)
!798 = !DILocation(line: 253, column: 13, scope: !676, inlinedAt: !793)
!799 = !DILocation(line: 253, column: 18, scope: !676, inlinedAt: !793, atomGroup: 4, atomRank: 2)
!800 = !DILocation(line: 253, column: 18, scope: !676, inlinedAt: !793, atomGroup: 4, atomRank: 1)
!801 = !DILocation(line: 256, column: 13, scope: !677, inlinedAt: !793, atomGroup: 7, atomRank: 2)
!802 = !DILocation(line: 256, column: 16, scope: !677, inlinedAt: !793, atomGroup: 6, atomRank: 1)
!803 = !DILocation(line: 257, column: 12, scope: !677, inlinedAt: !793, atomGroup: 8, atomRank: 2)
!804 = !DILocation(line: 252, column: 27, scope: !673, inlinedAt: !793, atomGroup: 9, atomRank: 2)
!805 = !DILocation(line: 252, column: 19, scope: !673, inlinedAt: !793, atomGroup: 2, atomRank: 1)
!806 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !793, atomGroup: 3, atomRank: 1)
!807 = distinct !{!807, !797, !808}
!808 = !DILocation(line: 258, column: 5, scope: !661, inlinedAt: !793)
!809 = !DILocation(line: 296, column: 51, scope: !738)
!810 = !DILocation(line: 296, column: 61, scope: !738)
!811 = !DILocation(line: 296, column: 13, scope: !738)
!812 = !DILocation(line: 297, column: 19, scope: !738)
!813 = !DILocation(line: 297, column: 18, scope: !738, atomGroup: 16, atomRank: 2)
!814 = !DILocation(line: 298, column: 24, scope: !815, atomGroup: 17, atomRank: 2)
!815 = distinct !DILexicalBlock(scope: !738, file: !114, line: 298, column: 21)
!816 = !DILocation(line: 298, column: 24, scope: !815, atomGroup: 17, atomRank: 1)
!817 = !DILocation(line: 299, column: 47, scope: !818)
!818 = distinct !DILexicalBlock(scope: !815, file: !114, line: 298, column: 32)
!819 = !DILocation(line: 299, column: 42, scope: !818)
!820 = !DILocation(line: 0, scope: !661, inlinedAt: !821)
!821 = distinct !DILocation(line: 299, column: 17, scope: !818)
!822 = !DILocation(line: 252, column: 19, scope: !673, inlinedAt: !821, atomGroup: 53, atomRank: 1)
!823 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !821, atomGroup: 54, atomRank: 1)
!824 = !DILocation(line: 299, column: 33, scope: !818)
!825 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !821)
!826 = !DILocation(line: 253, column: 13, scope: !676, inlinedAt: !821)
!827 = !DILocation(line: 253, column: 18, scope: !676, inlinedAt: !821, atomGroup: 4, atomRank: 2)
!828 = !DILocation(line: 253, column: 18, scope: !676, inlinedAt: !821, atomGroup: 4, atomRank: 1)
!829 = !DILocation(line: 256, column: 13, scope: !677, inlinedAt: !821, atomGroup: 7, atomRank: 2)
!830 = !DILocation(line: 256, column: 16, scope: !677, inlinedAt: !821, atomGroup: 6, atomRank: 1)
!831 = !DILocation(line: 257, column: 12, scope: !677, inlinedAt: !821, atomGroup: 8, atomRank: 2)
!832 = !DILocation(line: 252, column: 27, scope: !673, inlinedAt: !821, atomGroup: 9, atomRank: 2)
!833 = !DILocation(line: 252, column: 19, scope: !673, inlinedAt: !821, atomGroup: 2, atomRank: 1)
!834 = !DILocation(line: 252, column: 5, scope: !661, inlinedAt: !821, atomGroup: 3, atomRank: 1)
!835 = distinct !{!835, !825, !836}
!836 = !DILocation(line: 258, column: 5, scope: !661, inlinedAt: !821)
!837 = !DILocation(line: 302, column: 18, scope: !738, atomGroup: 19, atomRank: 2)
!838 = !DILocation(line: 302, column: 18, scope: !738, atomGroup: 19, atomRank: 1)
!839 = !DILocation(line: 303, column: 13, scope: !738)
!840 = !DILocation(line: 304, column: 13, scope: !738, atomGroup: 20, atomRank: 1)
!841 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !743, atomGroup: 58, atomRank: 1)
!842 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743, atomGroup: 59, atomRank: 1)
!843 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !743, atomGroup: 60, atomRank: 2)
!844 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !743, atomGroup: 60, atomRank: 1)
!845 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !743, atomGroup: 61, atomRank: 2)
!846 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !743, atomGroup: 61, atomRank: 1)
!847 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !743, atomGroup: 62, atomRank: 2)
!848 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !743, atomGroup: 63, atomRank: 2)
!849 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !743, atomGroup: 64, atomRank: 2)
!850 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !743, atomGroup: 65, atomRank: 1)
!851 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743, atomGroup: 66, atomRank: 1)
!852 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !743, atomGroup: 71, atomRank: 1)
!853 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743, atomGroup: 72, atomRank: 1)
!854 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !743, atomGroup: 73, atomRank: 2)
!855 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !743, atomGroup: 73, atomRank: 1)
!856 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !743, atomGroup: 74, atomRank: 2)
!857 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !743, atomGroup: 74, atomRank: 1)
!858 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !743, atomGroup: 75, atomRank: 2)
!859 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !743, atomGroup: 76, atomRank: 2)
!860 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !743, atomGroup: 77, atomRank: 2)
!861 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !743, atomGroup: 78, atomRank: 1)
!862 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743, atomGroup: 79, atomRank: 1)
!863 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !743, atomGroup: 84, atomRank: 1)
!864 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743, atomGroup: 85, atomRank: 1)
!865 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !743, atomGroup: 86, atomRank: 2)
!866 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !743, atomGroup: 86, atomRank: 1)
!867 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !743, atomGroup: 87, atomRank: 2)
!868 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !743, atomGroup: 87, atomRank: 1)
!869 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !743, atomGroup: 88, atomRank: 2)
!870 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !743, atomGroup: 89, atomRank: 2)
!871 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !743, atomGroup: 90, atomRank: 2)
!872 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !743, atomGroup: 91, atomRank: 1)
!873 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !743, atomGroup: 92, atomRank: 1)
!874 = !DILocation(line: 307, column: 1, scope: !707)
!875 = !DILocation(line: 307, column: 1, scope: !707, atomGroup: 23, atomRank: 1)
!876 = distinct !DISubprogram(name: "FontTag_Pad", scope: !114, file: !114, line: 310, type: !877, scopeLine: 311, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !880, keyInstructions: true)
!877 = !DISubroutineType(types: !878)
!878 = !{null, !879, !28, !30, !30, !72, !72, !73, !3, !3}
!879 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !724, size: 64)
!880 = !{!881, !882, !883, !884, !885, !886, !887, !888, !889, !890, !894, !895, !897, !898, !899, !900, !901, !902, !903, !904, !905, !911, !912}
!881 = !DILocalVariable(name: "def", arg: 1, scope: !876, file: !114, line: 310, type: !879)
!882 = !DILocalVariable(name: "pkt", arg: 2, scope: !876, file: !114, line: 310, type: !28)
!883 = !DILocalVariable(name: "cmd", arg: 3, scope: !876, file: !114, line: 310, type: !30)
!884 = !DILocalVariable(name: "saved", arg: 4, scope: !876, file: !114, line: 310, type: !30)
!885 = !DILocalVariable(name: "x", arg: 5, scope: !876, file: !114, line: 310, type: !72)
!886 = !DILocalVariable(name: "y", arg: 6, scope: !876, file: !114, line: 310, type: !72)
!887 = !DILocalVariable(name: "str", arg: 7, scope: !876, file: !114, line: 310, type: !73)
!888 = !DILocalVariable(name: "vramBase", arg: 8, scope: !876, file: !114, line: 311, type: !3)
!889 = !DILocalVariable(name: "draw", arg: 9, scope: !876, file: !114, line: 311, type: !3)
!890 = !DILocalVariable(name: "arg", scope: !876, file: !114, line: 312, type: !891)
!891 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 512, elements: !892)
!892 = !{!893}
!893 = !DISubrange(count: 32)
!894 = !DILocalVariable(name: "p", scope: !876, file: !114, line: 313, type: !21)
!895 = !DILocalVariable(name: "padTypePtr", scope: !876, file: !114, line: 314, type: !896)
!896 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!897 = !DILocalVariable(name: "padType", scope: !876, file: !114, line: 315, type: !3)
!898 = !DILocalVariable(name: "max", scope: !876, file: !114, line: 316, type: !3)
!899 = !DILocalVariable(name: "s", scope: !876, file: !114, line: 317, type: !21)
!900 = !DILocalVariable(name: "entry", scope: !876, file: !114, line: 318, type: !346)
!901 = !DILocalVariable(name: "icon", scope: !876, file: !114, line: 319, type: !305)
!902 = !DILocalVariable(name: "name", scope: !876, file: !114, line: 320, type: !295)
!903 = !DILocalVariable(name: "frame", scope: !876, file: !114, line: 321, type: !3)
!904 = !DILocalVariable(name: "dy", scope: !876, file: !114, line: 322, type: !3)
!905 = !DILocalVariable(name: "__r2l1", scope: !906, file: !114, line: 335, type: !3)
!906 = distinct !DILexicalBlock(scope: !907, file: !114, line: 335, column: 22)
!907 = distinct !DILexicalBlock(scope: !908, file: !114, line: 332, column: 25)
!908 = distinct !DILexicalBlock(scope: !909, file: !114, line: 332, column: 13)
!909 = distinct !DILexicalBlock(scope: !910, file: !114, line: 330, column: 44)
!910 = distinct !DILexicalBlock(scope: !876, file: !114, line: 330, column: 5)
!911 = !DILocalVariable(name: "__r2l2", scope: !906, file: !114, line: 335, type: !305)
!912 = !DILocalVariable(name: "__r2l3", scope: !906, file: !114, line: 335, type: !346)
!913 = distinct !DIAssignID()
!914 = !DILocation(line: 0, scope: !876)
!915 = !DILocation(line: 312, column: 5, scope: !876)
!916 = !DILocation(line: 324, column: 9, scope: !876)
!917 = !DILocation(line: 324, column: 21, scope: !876)
!918 = !DILocation(line: 324, column: 16, scope: !876)
!919 = !DILocation(line: 324, column: 14, scope: !876)
!920 = !DILocation(line: 324, column: 25, scope: !876, atomGroup: 1, atomRank: 2)
!921 = !DILocation(line: 325, column: 23, scope: !876)
!922 = !DILocation(line: 325, column: 23, scope: !876, atomGroup: 2, atomRank: 2)
!923 = !DILocation(line: 0, scope: !626, inlinedAt: !924)
!924 = distinct !DILocation(line: 326, column: 5, scope: !876)
!925 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !924, atomGroup: 52, atomRank: 1)
!926 = !DILocation(line: 238, column: 13, scope: !642, inlinedAt: !924)
!927 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !924, atomGroup: 5, atomRank: 2)
!928 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !924, atomGroup: 5, atomRank: 1)
!929 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !924, atomGroup: 8, atomRank: 2)
!930 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !924, atomGroup: 9, atomRank: 2)
!931 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !924, atomGroup: 7, atomRank: 1)
!932 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !924, atomGroup: 239, atomRank: 2)
!933 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !924, atomGroup: 239, atomRank: 1)
!934 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !924, atomGroup: 240, atomRank: 2)
!935 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !924, atomGroup: 241, atomRank: 2)
!936 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !924, atomGroup: 242, atomRank: 1)
!937 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !924, atomGroup: 246, atomRank: 2)
!938 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !924, atomGroup: 246, atomRank: 1)
!939 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !924, atomGroup: 247, atomRank: 2)
!940 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !924, atomGroup: 248, atomRank: 2)
!941 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !924, atomGroup: 249, atomRank: 1)
!942 = !DILocation(line: 237, column: 19, scope: !639, inlinedAt: !924, atomGroup: 251, atomRank: 1)
!943 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !924, atomGroup: 252, atomRank: 1)
!944 = distinct !{!944, !945, !946}
!945 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !924)
!946 = !DILocation(line: 242, column: 5, scope: !626, inlinedAt: !924)
!947 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !924, atomGroup: 253, atomRank: 2)
!948 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !924, atomGroup: 253, atomRank: 1)
!949 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !924, atomGroup: 254, atomRank: 2)
!950 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !924, atomGroup: 255, atomRank: 2)
!951 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !924, atomGroup: 256, atomRank: 1)
!952 = !DILocation(line: 237, column: 27, scope: !639, inlinedAt: !924, atomGroup: 257, atomRank: 2)
!953 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !924, atomGroup: 259, atomRank: 1)
!954 = !DILocation(line: 243, column: 10, scope: !626, inlinedAt: !924, atomGroup: 12, atomRank: 1)
!955 = !DILocation(line: 327, column: 15, scope: !876, atomGroup: 3, atomRank: 2)
!956 = !DILocation(line: 0, scope: !337, inlinedAt: !957)
!957 = distinct !DILocation(line: 328, column: 5, scope: !876)
!958 = !DILocation(line: 142, column: 13, scope: !349, inlinedAt: !957)
!959 = !DILocation(line: 142, column: 18, scope: !349, inlinedAt: !957, atomGroup: 44, atomRank: 2)
!960 = !DILocation(line: 142, column: 18, scope: !349, inlinedAt: !957, atomGroup: 44, atomRank: 1)
!961 = !DILocation(line: 202, column: 44, scope: !354, inlinedAt: !962)
!962 = distinct !DILocation(line: 145, column: 17, scope: !350, inlinedAt: !957)
!963 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !962, atomGroup: 41, atomRank: 1)
!964 = !DILocation(line: 0, scope: !354, inlinedAt: !962)
!965 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !962)
!966 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !962)
!967 = !DILocation(line: 0, scope: !370, inlinedAt: !968)
!968 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !962)
!969 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !968, atomGroup: 37, atomRank: 1)
!970 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !968, atomGroup: 38, atomRank: 1)
!971 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !962)
!972 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !968)
!973 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !968)
!974 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !968, atomGroup: 5, atomRank: 2)
!975 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !968, atomGroup: 5, atomRank: 1)
!976 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !968)
!977 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !968, atomGroup: 8, atomRank: 2)
!978 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !968, atomGroup: 8, atomRank: 1)
!979 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !968, atomGroup: 7, atomRank: 2)
!980 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !968, atomGroup: 6, atomRank: 2)
!981 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !968, atomGroup: 11, atomRank: 2)
!982 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !968, atomGroup: 3, atomRank: 1)
!983 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !968, atomGroup: 4, atomRank: 1)
!984 = distinct !{!984, !972, !985}
!985 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !968)
!986 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !962, atomGroup: 7, atomRank: 2)
!987 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !962, atomGroup: 7, atomRank: 1)
!988 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !962)
!989 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !962)
!990 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !962, atomGroup: 8, atomRank: 2)
!991 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !962, atomGroup: 8, atomRank: 1)
!992 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !962)
!993 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !962, atomGroup: 10, atomRank: 2)
!994 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !962)
!995 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !962, atomGroup: 3, atomRank: 1)
!996 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !962, atomGroup: 4, atomRank: 1)
!997 = distinct !{!997, !965, !998}
!998 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !962)
!999 = !DILocation(line: 146, column: 19, scope: !418, inlinedAt: !957, atomGroup: 5, atomRank: 2)
!1000 = !DILocation(line: 146, column: 19, scope: !418, inlinedAt: !957, atomGroup: 5, atomRank: 1)
!1001 = !DILocation(line: 0, scope: !287, inlinedAt: !1002)
!1002 = distinct !DILocation(line: 149, column: 18, scope: !350, inlinedAt: !957)
!1003 = !DILocation(line: 150, column: 23, scope: !350, inlinedAt: !957)
!1004 = !DILocation(line: 150, column: 29, scope: !350, inlinedAt: !957)
!1005 = !DILocation(line: 150, column: 13, scope: !350, inlinedAt: !957)
!1006 = !DILocation(line: 150, column: 13, scope: !350, inlinedAt: !957, atomGroup: 8, atomRank: 2)
!1007 = !DILocation(line: 142, column: 18, scope: !349, inlinedAt: !957, atomGroup: 2, atomRank: 2)
!1008 = !DILocation(line: 142, column: 18, scope: !349, inlinedAt: !957, atomGroup: 2, atomRank: 1)
!1009 = distinct !{!1009, !1010, !1011}
!1010 = !DILocation(line: 141, column: 5, scope: !337, inlinedAt: !957)
!1011 = !DILocation(line: 151, column: 15, scope: !337, inlinedAt: !957)
!1012 = !DILocation(line: 160, column: 5, scope: !496, inlinedAt: !1013)
!1013 = distinct !DILocation(line: 329, column: 11, scope: !876)
!1014 = !DILocation(line: 0, scope: !496, inlinedAt: !1013)
!1015 = !DILocation(line: 0, scope: !354, inlinedAt: !1016)
!1016 = distinct !DILocation(line: 161, column: 17, scope: !508, inlinedAt: !1013)
!1017 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1016)
!1018 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !1016)
!1019 = !DILocation(line: 0, scope: !370, inlinedAt: !1020)
!1020 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !1016)
!1021 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1020, atomGroup: 37, atomRank: 1)
!1022 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1020, atomGroup: 38, atomRank: 1)
!1023 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !1016)
!1024 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1020)
!1025 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !1020)
!1026 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1020, atomGroup: 5, atomRank: 2)
!1027 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1020, atomGroup: 5, atomRank: 1)
!1028 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !1020)
!1029 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1020, atomGroup: 8, atomRank: 2)
!1030 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1020, atomGroup: 8, atomRank: 1)
!1031 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !1020, atomGroup: 7, atomRank: 2)
!1032 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !1020, atomGroup: 6, atomRank: 2)
!1033 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !1020, atomGroup: 11, atomRank: 2)
!1034 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1020, atomGroup: 3, atomRank: 1)
!1035 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1020, atomGroup: 4, atomRank: 1)
!1036 = distinct !{!1036, !1024, !1037}
!1037 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !1020)
!1038 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !1016, atomGroup: 7, atomRank: 2)
!1039 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1016, atomGroup: 7, atomRank: 1)
!1040 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !1016)
!1041 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !1016)
!1042 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !1016, atomGroup: 8, atomRank: 2)
!1043 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1016, atomGroup: 8, atomRank: 1)
!1044 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !1016)
!1045 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !1016, atomGroup: 10, atomRank: 2)
!1046 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !1016)
!1047 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !1016, atomGroup: 3, atomRank: 1)
!1048 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1016, atomGroup: 4, atomRank: 1)
!1049 = distinct !{!1049, !1017, !1050}
!1050 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !1016)
!1051 = !DILocation(line: 162, column: 19, scope: !546, inlinedAt: !1013, atomGroup: 5, atomRank: 2)
!1052 = !DILocation(line: 162, column: 19, scope: !546, inlinedAt: !1013, atomGroup: 5, atomRank: 1)
!1053 = !DILocation(line: 163, column: 30, scope: !549, inlinedAt: !1013)
!1054 = !DILocation(line: 163, column: 36, scope: !549, inlinedAt: !1013)
!1055 = !DILocation(line: 163, column: 23, scope: !549, inlinedAt: !1013)
!1056 = !DILocation(line: 163, column: 21, scope: !549, inlinedAt: !1013, atomGroup: 6, atomRank: 1)
!1057 = !DILocation(line: 166, column: 27, scope: !550, inlinedAt: !1013)
!1058 = !DILocation(line: 166, column: 33, scope: !550, inlinedAt: !1013)
!1059 = !DILocation(line: 166, column: 17, scope: !550, inlinedAt: !1013)
!1060 = !DILocation(line: 166, column: 17, scope: !550, inlinedAt: !1013, atomGroup: 8, atomRank: 2)
!1061 = !DILocation(line: 160, column: 12, scope: !496, inlinedAt: !1013)
!1062 = !DILocation(line: 160, column: 17, scope: !496, inlinedAt: !1013, atomGroup: 2, atomRank: 1)
!1063 = !DILocation(line: 160, column: 5, scope: !496, inlinedAt: !1013, atomGroup: 3, atomRank: 1)
!1064 = distinct !{!1064, !1012, !1065}
!1065 = !DILocation(line: 170, column: 5, scope: !496, inlinedAt: !1013)
!1066 = !DILocation(line: 330, column: 14, scope: !876, atomGroup: 5, atomRank: 2)
!1067 = !DILocation(line: 330, column: 5, scope: !876, atomGroup: 100, atomRank: 1)
!1068 = !DILocation(line: 331, column: 31, scope: !909)
!1069 = !DILocation(line: 0, scope: !354, inlinedAt: !1070)
!1070 = distinct !DILocation(line: 331, column: 17, scope: !909)
!1071 = !DILocation(line: 202, column: 44, scope: !354, inlinedAt: !1070, atomGroup: 1, atomRank: 2)
!1072 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !1070)
!1073 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !1070, atomGroup: 40, atomRank: 1)
!1074 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1070, atomGroup: 41, atomRank: 1)
!1075 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !1070)
!1076 = !DILocation(line: 0, scope: !370, inlinedAt: !1077)
!1077 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !1070)
!1078 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1077, atomGroup: 37, atomRank: 1)
!1079 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1077, atomGroup: 38, atomRank: 1)
!1080 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !1070)
!1081 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1077)
!1082 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !1077)
!1083 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1077, atomGroup: 5, atomRank: 2)
!1084 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1077, atomGroup: 5, atomRank: 1)
!1085 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !1077)
!1086 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1077, atomGroup: 8, atomRank: 2)
!1087 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1077, atomGroup: 8, atomRank: 1)
!1088 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !1077, atomGroup: 7, atomRank: 2)
!1089 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !1077, atomGroup: 6, atomRank: 2)
!1090 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !1077, atomGroup: 11, atomRank: 2)
!1091 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1077, atomGroup: 3, atomRank: 1)
!1092 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1077, atomGroup: 4, atomRank: 1)
!1093 = distinct !{!1093, !1081, !1094}
!1094 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !1077)
!1095 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !1070, atomGroup: 7, atomRank: 2)
!1096 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1070, atomGroup: 7, atomRank: 1)
!1097 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !1070)
!1098 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !1070)
!1099 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !1070, atomGroup: 8, atomRank: 2)
!1100 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1070, atomGroup: 8, atomRank: 1)
!1101 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !1070)
!1102 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !1070, atomGroup: 10, atomRank: 2)
!1103 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !1070, atomGroup: 3, atomRank: 1)
!1104 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1070, atomGroup: 4, atomRank: 1)
!1105 = distinct !{!1105, !1106, !1107}
!1106 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1070)
!1107 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !1070)
!1108 = !DILocation(line: 332, column: 19, scope: !908, atomGroup: 9, atomRank: 2)
!1109 = !DILocation(line: 332, column: 19, scope: !908, atomGroup: 9, atomRank: 1)
!1110 = !DILocation(line: 215, column: 12, scope: !354, inlinedAt: !1070, atomGroup: 12, atomRank: 2)
!1111 = !DILocation(line: 333, column: 27, scope: !907)
!1112 = !DILocation(line: 333, column: 27, scope: !907, atomGroup: 10, atomRank: 2)
!1113 = !DILocation(line: 334, column: 27, scope: !907, atomGroup: 11, atomRank: 2)
!1114 = !DILocation(line: 0, scope: !287, inlinedAt: !1115)
!1115 = distinct !DILocation(line: 335, column: 46, scope: !906)
!1116 = !DILocation(line: 130, column: 19, scope: !313, inlinedAt: !1115, atomGroup: 35, atomRank: 1)
!1117 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1115, atomGroup: 36, atomRank: 1)
!1118 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1115)
!1119 = !DILocation(line: 131, column: 18, scope: !317, inlinedAt: !1115)
!1120 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 5, atomRank: 2)
!1121 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 264, atomRank: 2)
!1122 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 268, atomRank: 2)
!1123 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 272, atomRank: 2)
!1124 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 276, atomRank: 2)
!1125 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 280, atomRank: 2)
!1126 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 284, atomRank: 2)
!1127 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 288, atomRank: 2)
!1128 = !DILocation(line: 130, column: 47, scope: !313, inlinedAt: !1115, atomGroup: 289, atomRank: 2)
!1129 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1115, atomGroup: 291, atomRank: 1)
!1130 = distinct !{!1130, !1118, !1131}
!1131 = !DILocation(line: 132, column: 5, scope: !287, inlinedAt: !1115)
!1132 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1115, atomGroup: 4, atomRank: 1)
!1133 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1115, atomGroup: 260, atomRank: 2)
!1134 = !DILocation(line: 130, column: 47, scope: !313, inlinedAt: !1115, atomGroup: 261, atomRank: 2)
!1135 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1115, atomGroup: 263, atomRank: 1)
!1136 = distinct !{!1136, !335}
!1137 = !DILocation(line: 0, scope: !906)
!1138 = !DILocation(line: 335, column: 163, scope: !906)
!1139 = !DILocation(line: 0, scope: !564, inlinedAt: !1140)
!1140 = distinct !DILocation(line: 335, column: 137, scope: !906)
!1141 = !DILocation(line: 182, column: 15, scope: !579, inlinedAt: !1140)
!1142 = !DILocation(line: 182, column: 9, scope: !579, inlinedAt: !1140)
!1143 = !DILocation(line: 182, column: 26, scope: !579, inlinedAt: !1140, atomGroup: 2, atomRank: 2)
!1144 = !DILocation(line: 182, column: 26, scope: !579, inlinedAt: !1140, atomGroup: 2, atomRank: 1)
!1145 = !DILocation(line: 183, column: 13, scope: !584, inlinedAt: !1140)
!1146 = !DILocation(line: 183, column: 28, scope: !584, inlinedAt: !1140)
!1147 = !DILocation(line: 184, column: 15, scope: !588, inlinedAt: !1140, atomGroup: 4, atomRank: 2)
!1148 = !DILocation(line: 184, column: 15, scope: !588, inlinedAt: !1140, atomGroup: 4, atomRank: 1)
!1149 = !DILocation(line: 187, column: 23, scope: !591, inlinedAt: !1140, atomGroup: 7, atomRank: 2)
!1150 = !DILocation(line: 189, column: 37, scope: !593, inlinedAt: !1140)
!1151 = !DILocation(line: 188, column: 27, scope: !595, inlinedAt: !1140, atomGroup: 9, atomRank: 1)
!1152 = !DILocation(line: 188, column: 13, scope: !591, inlinedAt: !1140, atomGroup: 50, atomRank: 1)
!1153 = !DILocation(line: 189, column: 31, scope: !593, inlinedAt: !1140)
!1154 = !DILocation(line: 189, column: 29, scope: !593, inlinedAt: !1140)
!1155 = !DILocation(line: 189, column: 23, scope: !593, inlinedAt: !1140, atomGroup: 11, atomRank: 2)
!1156 = !DILocation(line: 189, column: 23, scope: !593, inlinedAt: !1140, atomGroup: 11, atomRank: 1)
!1157 = !DILocation(line: 188, column: 33, scope: !595, inlinedAt: !1140, atomGroup: 15, atomRank: 2)
!1158 = !DILocation(line: 188, column: 13, scope: !591, inlinedAt: !1140, atomGroup: 10, atomRank: 1)
!1159 = distinct !{!1159, !1160, !1161}
!1160 = !DILocation(line: 188, column: 13, scope: !591, inlinedAt: !1140)
!1161 = !DILocation(line: 194, column: 13, scope: !591, inlinedAt: !1140)
!1162 = !DILocation(line: 197, column: 5, scope: !564, inlinedAt: !1140, atomGroup: 18, atomRank: 1)
!1163 = !DILocation(line: 336, column: 27, scope: !907)
!1164 = !DILocation(line: 336, column: 27, scope: !907, atomGroup: 16, atomRank: 3)
!1165 = !DILocation(line: 336, column: 13, scope: !907, atomGroup: 16, atomRank: 1)
!1166 = !DILocation(line: 342, column: 17, scope: !1167, atomGroup: 20, atomRank: 1)
!1167 = distinct !DILexicalBlock(scope: !907, file: !114, line: 336, column: 33)
!1168 = !DILocation(line: 345, column: 17, scope: !1167, atomGroup: 22, atomRank: 1)
!1169 = !DILocation(line: 336, column: 21, scope: !907, atomGroup: 16, atomRank: 2)
!1170 = !DILocation(line: 347, column: 27, scope: !1167)
!1171 = !DILocation(line: 347, column: 41, scope: !1167)
!1172 = !DILocation(line: 347, column: 45, scope: !1167, atomGroup: 23, atomRank: 2)
!1173 = !DILocation(line: 348, column: 17, scope: !1167, atomGroup: 24, atomRank: 1)
!1174 = !DILocation(line: 0, scope: !1167)
!1175 = !DILocation(line: 353, column: 16, scope: !907)
!1176 = !DILocation(line: 350, column: 17, scope: !1177, atomGroup: 25, atomRank: 1)
!1177 = distinct !DILexicalBlock(scope: !907, file: !114, line: 350, column: 17)
!1178 = !DILocation(line: 351, column: 63, scope: !1179)
!1179 = distinct !DILexicalBlock(scope: !1177, file: !114, line: 350, column: 23)
!1180 = !DILocation(line: 351, column: 66, scope: !1179)
!1181 = !DILocation(line: 351, column: 79, scope: !1179)
!1182 = !DILocation(line: 351, column: 91, scope: !1179)
!1183 = !DILocation(line: 351, column: 17, scope: !1179)
!1184 = !DILocation(line: 352, column: 13, scope: !1179)
!1185 = !DILocation(line: 353, column: 36, scope: !907)
!1186 = !DILocation(line: 353, column: 25, scope: !907)
!1187 = !DILocation(line: 353, column: 53, scope: !907)
!1188 = !DILocation(line: 353, column: 44, scope: !907)
!1189 = !DILocation(line: 353, column: 19, scope: !907)
!1190 = !DILocation(line: 353, column: 67, scope: !907)
!1191 = !DILocation(line: 353, column: 62, scope: !907)
!1192 = !DILocation(line: 353, column: 60, scope: !907)
!1193 = !DILocation(line: 353, column: 16, scope: !907, atomGroup: 26, atomRank: 2)
!1194 = !DILocation(line: 353, column: 16, scope: !907, atomGroup: 26, atomRank: 1)
!1195 = !DILocation(line: 330, column: 39, scope: !910)
!1196 = !DILocation(line: 330, column: 30, scope: !910, atomGroup: 28, atomRank: 2)
!1197 = !DILocation(line: 330, column: 19, scope: !910)
!1198 = !DILocation(line: 330, column: 22, scope: !910, atomGroup: 6, atomRank: 1)
!1199 = !DILocation(line: 330, column: 5, scope: !876, atomGroup: 7, atomRank: 1)
!1200 = distinct !{!1200, !1201, !1202}
!1201 = !DILocation(line: 330, column: 5, scope: !876)
!1202 = !DILocation(line: 357, column: 5, scope: !876)
!1203 = !DILocation(line: 358, column: 10, scope: !876, atomGroup: 30, atomRank: 1)
!1204 = !DILocation(line: 359, column: 1, scope: !876)
!1205 = !DILocation(line: 359, column: 1, scope: !876, atomGroup: 31, atomRank: 1)
!1206 = distinct !DISubprogram(name: "FontTag_PadSequence", scope: !114, file: !114, line: 362, type: !877, scopeLine: 363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1207, keyInstructions: true)
!1207 = !{!1208, !1209, !1210, !1211, !1212, !1213, !1214, !1215, !1216, !1217, !1220, !1221, !1222, !1223, !1224, !1225, !1226, !1227, !1228, !1229, !1230, !1231}
!1208 = !DILocalVariable(name: "def", arg: 1, scope: !1206, file: !114, line: 362, type: !879)
!1209 = !DILocalVariable(name: "pkt", arg: 2, scope: !1206, file: !114, line: 362, type: !28)
!1210 = !DILocalVariable(name: "cmd", arg: 3, scope: !1206, file: !114, line: 362, type: !30)
!1211 = !DILocalVariable(name: "saved", arg: 4, scope: !1206, file: !114, line: 362, type: !30)
!1212 = !DILocalVariable(name: "x", arg: 5, scope: !1206, file: !114, line: 362, type: !72)
!1213 = !DILocalVariable(name: "y", arg: 6, scope: !1206, file: !114, line: 362, type: !72)
!1214 = !DILocalVariable(name: "str", arg: 7, scope: !1206, file: !114, line: 363, type: !73)
!1215 = !DILocalVariable(name: "vramBase", arg: 8, scope: !1206, file: !114, line: 363, type: !3)
!1216 = !DILocalVariable(name: "draw", arg: 9, scope: !1206, file: !114, line: 363, type: !3)
!1217 = !DILocalVariable(name: "arg", scope: !1206, file: !114, line: 364, type: !1218)
!1218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 2048, elements: !1219)
!1219 = !{!302, !893}
!1220 = !DILocalVariable(name: "p", scope: !1206, file: !114, line: 365, type: !21)
!1221 = !DILocalVariable(name: "padTypePtr", scope: !1206, file: !114, line: 366, type: !896)
!1222 = !DILocalVariable(name: "padType", scope: !1206, file: !114, line: 367, type: !3)
!1223 = !DILocalVariable(name: "total", scope: !1206, file: !114, line: 368, type: !3)
!1224 = !DILocalVariable(name: "start", scope: !1206, file: !114, line: 369, type: !3)
!1225 = !DILocalVariable(name: "max", scope: !1206, file: !114, line: 370, type: !3)
!1226 = !DILocalVariable(name: "s", scope: !1206, file: !114, line: 371, type: !21)
!1227 = !DILocalVariable(name: "entry", scope: !1206, file: !114, line: 372, type: !346)
!1228 = !DILocalVariable(name: "icon", scope: !1206, file: !114, line: 373, type: !305)
!1229 = !DILocalVariable(name: "name", scope: !1206, file: !114, line: 374, type: !295)
!1230 = !DILocalVariable(name: "frame", scope: !1206, file: !114, line: 375, type: !3)
!1231 = !DILocalVariable(name: "dy", scope: !1206, file: !114, line: 376, type: !3)
!1232 = distinct !DIAssignID()
!1233 = !DILocation(line: 0, scope: !1206)
!1234 = !DILocation(line: 364, column: 5, scope: !1206)
!1235 = !DILocation(line: 378, column: 9, scope: !1206)
!1236 = !DILocation(line: 378, column: 21, scope: !1206)
!1237 = !DILocation(line: 378, column: 16, scope: !1206)
!1238 = !DILocation(line: 378, column: 14, scope: !1206)
!1239 = !DILocation(line: 378, column: 25, scope: !1206, atomGroup: 1, atomRank: 2)
!1240 = !DILocation(line: 380, column: 23, scope: !1206)
!1241 = !DILocation(line: 380, column: 23, scope: !1206, atomGroup: 3, atomRank: 2)
!1242 = !DILocation(line: 0, scope: !626, inlinedAt: !1243)
!1243 = distinct !DILocation(line: 381, column: 5, scope: !1206)
!1244 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1243, atomGroup: 52, atomRank: 1)
!1245 = !DILocation(line: 238, column: 13, scope: !642, inlinedAt: !1243)
!1246 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1243, atomGroup: 5, atomRank: 2)
!1247 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1243, atomGroup: 5, atomRank: 1)
!1248 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1243, atomGroup: 8, atomRank: 2)
!1249 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1243, atomGroup: 9, atomRank: 2)
!1250 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1243, atomGroup: 7, atomRank: 1)
!1251 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1243, atomGroup: 292, atomRank: 2)
!1252 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1243, atomGroup: 292, atomRank: 1)
!1253 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1243, atomGroup: 293, atomRank: 2)
!1254 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1243, atomGroup: 294, atomRank: 2)
!1255 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1243, atomGroup: 295, atomRank: 1)
!1256 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1243, atomGroup: 299, atomRank: 2)
!1257 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1243, atomGroup: 299, atomRank: 1)
!1258 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1243, atomGroup: 300, atomRank: 2)
!1259 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1243, atomGroup: 301, atomRank: 2)
!1260 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1243, atomGroup: 302, atomRank: 1)
!1261 = !DILocation(line: 237, column: 19, scope: !639, inlinedAt: !1243, atomGroup: 304, atomRank: 1)
!1262 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1243, atomGroup: 305, atomRank: 1)
!1263 = distinct !{!1263, !1264, !1265}
!1264 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1243)
!1265 = !DILocation(line: 242, column: 5, scope: !626, inlinedAt: !1243)
!1266 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1243, atomGroup: 306, atomRank: 2)
!1267 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1243, atomGroup: 306, atomRank: 1)
!1268 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1243, atomGroup: 307, atomRank: 2)
!1269 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1243, atomGroup: 308, atomRank: 2)
!1270 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1243, atomGroup: 309, atomRank: 1)
!1271 = !DILocation(line: 237, column: 27, scope: !639, inlinedAt: !1243, atomGroup: 310, atomRank: 2)
!1272 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1243, atomGroup: 312, atomRank: 1)
!1273 = !DILocation(line: 243, column: 10, scope: !626, inlinedAt: !1243, atomGroup: 12, atomRank: 1)
!1274 = !DILocation(line: 383, column: 25, scope: !1206)
!1275 = !DILocation(line: 0, scope: !626, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 383, column: 5, scope: !1206)
!1277 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1276, atomGroup: 52, atomRank: 1)
!1278 = !DILocation(line: 238, column: 13, scope: !642, inlinedAt: !1276)
!1279 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1276, atomGroup: 5, atomRank: 2)
!1280 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1276, atomGroup: 5, atomRank: 1)
!1281 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1276, atomGroup: 8, atomRank: 2)
!1282 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1276, atomGroup: 9, atomRank: 2)
!1283 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1276, atomGroup: 7, atomRank: 1)
!1284 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1276, atomGroup: 313, atomRank: 2)
!1285 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1276, atomGroup: 313, atomRank: 1)
!1286 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1276, atomGroup: 314, atomRank: 2)
!1287 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1276, atomGroup: 315, atomRank: 2)
!1288 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1276, atomGroup: 316, atomRank: 1)
!1289 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1276, atomGroup: 320, atomRank: 2)
!1290 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1276, atomGroup: 320, atomRank: 1)
!1291 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1276, atomGroup: 321, atomRank: 2)
!1292 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1276, atomGroup: 322, atomRank: 2)
!1293 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1276, atomGroup: 323, atomRank: 1)
!1294 = !DILocation(line: 237, column: 19, scope: !639, inlinedAt: !1276, atomGroup: 325, atomRank: 1)
!1295 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1276, atomGroup: 326, atomRank: 1)
!1296 = distinct !{!1296, !1297, !1298}
!1297 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1276)
!1298 = !DILocation(line: 242, column: 5, scope: !626, inlinedAt: !1276)
!1299 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1276, atomGroup: 327, atomRank: 2)
!1300 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1276, atomGroup: 327, atomRank: 1)
!1301 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1276, atomGroup: 329, atomRank: 2)
!1302 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1276, atomGroup: 330, atomRank: 1)
!1303 = !DILocation(line: 237, column: 27, scope: !639, inlinedAt: !1276, atomGroup: 331, atomRank: 2)
!1304 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1276, atomGroup: 333, atomRank: 1)
!1305 = !DILocation(line: 243, column: 10, scope: !626, inlinedAt: !1276, atomGroup: 12, atomRank: 1)
!1306 = !DILocation(line: 385, column: 25, scope: !1206)
!1307 = !DILocation(line: 0, scope: !626, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 385, column: 5, scope: !1206)
!1309 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1308, atomGroup: 52, atomRank: 1)
!1310 = !DILocation(line: 238, column: 13, scope: !642, inlinedAt: !1308)
!1311 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1308, atomGroup: 5, atomRank: 2)
!1312 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1308, atomGroup: 5, atomRank: 1)
!1313 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1308, atomGroup: 8, atomRank: 2)
!1314 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1308, atomGroup: 9, atomRank: 2)
!1315 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1308, atomGroup: 7, atomRank: 1)
!1316 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1308, atomGroup: 334, atomRank: 2)
!1317 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1308, atomGroup: 334, atomRank: 1)
!1318 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1308, atomGroup: 335, atomRank: 2)
!1319 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1308, atomGroup: 336, atomRank: 2)
!1320 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1308, atomGroup: 337, atomRank: 1)
!1321 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1308, atomGroup: 341, atomRank: 2)
!1322 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1308, atomGroup: 341, atomRank: 1)
!1323 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1308, atomGroup: 342, atomRank: 2)
!1324 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1308, atomGroup: 343, atomRank: 2)
!1325 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1308, atomGroup: 344, atomRank: 1)
!1326 = !DILocation(line: 237, column: 19, scope: !639, inlinedAt: !1308, atomGroup: 346, atomRank: 1)
!1327 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1308, atomGroup: 347, atomRank: 1)
!1328 = distinct !{!1328, !1329, !1330}
!1329 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1308)
!1330 = !DILocation(line: 242, column: 5, scope: !626, inlinedAt: !1308)
!1331 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1308, atomGroup: 348, atomRank: 2)
!1332 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1308, atomGroup: 348, atomRank: 1)
!1333 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1308, atomGroup: 350, atomRank: 2)
!1334 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1308, atomGroup: 351, atomRank: 1)
!1335 = !DILocation(line: 237, column: 27, scope: !639, inlinedAt: !1308, atomGroup: 352, atomRank: 2)
!1336 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1308, atomGroup: 354, atomRank: 1)
!1337 = !DILocation(line: 243, column: 10, scope: !626, inlinedAt: !1308, atomGroup: 12, atomRank: 1)
!1338 = !DILocation(line: 387, column: 25, scope: !1206)
!1339 = !DILocation(line: 0, scope: !626, inlinedAt: !1340)
!1340 = distinct !DILocation(line: 387, column: 5, scope: !1206)
!1341 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1340, atomGroup: 52, atomRank: 1)
!1342 = !DILocation(line: 238, column: 13, scope: !642, inlinedAt: !1340)
!1343 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1340, atomGroup: 5, atomRank: 2)
!1344 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1340, atomGroup: 5, atomRank: 1)
!1345 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1340, atomGroup: 8, atomRank: 2)
!1346 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1340, atomGroup: 9, atomRank: 2)
!1347 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1340, atomGroup: 7, atomRank: 1)
!1348 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1340, atomGroup: 355, atomRank: 2)
!1349 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1340, atomGroup: 355, atomRank: 1)
!1350 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1340, atomGroup: 356, atomRank: 2)
!1351 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1340, atomGroup: 357, atomRank: 2)
!1352 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1340, atomGroup: 358, atomRank: 1)
!1353 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1340, atomGroup: 362, atomRank: 2)
!1354 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1340, atomGroup: 362, atomRank: 1)
!1355 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1340, atomGroup: 363, atomRank: 2)
!1356 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1340, atomGroup: 364, atomRank: 2)
!1357 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1340, atomGroup: 365, atomRank: 1)
!1358 = !DILocation(line: 237, column: 19, scope: !639, inlinedAt: !1340, atomGroup: 367, atomRank: 1)
!1359 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1340, atomGroup: 368, atomRank: 1)
!1360 = distinct !{!1360, !1361, !1362}
!1361 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1340)
!1362 = !DILocation(line: 242, column: 5, scope: !626, inlinedAt: !1340)
!1363 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1340, atomGroup: 369, atomRank: 2)
!1364 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1340, atomGroup: 369, atomRank: 1)
!1365 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1340, atomGroup: 371, atomRank: 2)
!1366 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1340, atomGroup: 372, atomRank: 1)
!1367 = !DILocation(line: 237, column: 27, scope: !639, inlinedAt: !1340, atomGroup: 373, atomRank: 2)
!1368 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1340, atomGroup: 375, atomRank: 1)
!1369 = !DILocation(line: 243, column: 10, scope: !626, inlinedAt: !1340, atomGroup: 12, atomRank: 1)
!1370 = !DILocation(line: 388, column: 15, scope: !1206, atomGroup: 7, atomRank: 2)
!1371 = !DILocation(line: 389, column: 37, scope: !1206)
!1372 = !DILocation(line: 0, scope: !337, inlinedAt: !1373)
!1373 = distinct !DILocation(line: 389, column: 13, scope: !1206)
!1374 = !DILocation(line: 142, column: 13, scope: !349, inlinedAt: !1373)
!1375 = !DILocation(line: 142, column: 18, scope: !349, inlinedAt: !1373, atomGroup: 44, atomRank: 2)
!1376 = !DILocation(line: 142, column: 18, scope: !349, inlinedAt: !1373, atomGroup: 44, atomRank: 1)
!1377 = !DILocation(line: 202, column: 44, scope: !354, inlinedAt: !1378)
!1378 = distinct !DILocation(line: 145, column: 17, scope: !350, inlinedAt: !1373)
!1379 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1378, atomGroup: 41, atomRank: 1)
!1380 = !DILocation(line: 0, scope: !354, inlinedAt: !1378)
!1381 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1378)
!1382 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !1378)
!1383 = !DILocation(line: 0, scope: !370, inlinedAt: !1384)
!1384 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !1378)
!1385 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1384, atomGroup: 37, atomRank: 1)
!1386 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1384, atomGroup: 38, atomRank: 1)
!1387 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !1378)
!1388 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1384)
!1389 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !1384)
!1390 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1384, atomGroup: 5, atomRank: 2)
!1391 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1384, atomGroup: 5, atomRank: 1)
!1392 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !1384)
!1393 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1384, atomGroup: 8, atomRank: 2)
!1394 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1384, atomGroup: 8, atomRank: 1)
!1395 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !1384, atomGroup: 7, atomRank: 2)
!1396 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !1384, atomGroup: 6, atomRank: 2)
!1397 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !1384, atomGroup: 11, atomRank: 2)
!1398 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1384, atomGroup: 3, atomRank: 1)
!1399 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1384, atomGroup: 4, atomRank: 1)
!1400 = distinct !{!1400, !1388, !1401}
!1401 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !1384)
!1402 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !1378, atomGroup: 7, atomRank: 2)
!1403 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1378, atomGroup: 7, atomRank: 1)
!1404 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !1378)
!1405 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !1378)
!1406 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !1378, atomGroup: 8, atomRank: 2)
!1407 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1378, atomGroup: 8, atomRank: 1)
!1408 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !1378)
!1409 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !1378, atomGroup: 10, atomRank: 2)
!1410 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !1378)
!1411 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !1378, atomGroup: 3, atomRank: 1)
!1412 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1378, atomGroup: 4, atomRank: 1)
!1413 = distinct !{!1413, !1381, !1414}
!1414 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !1378)
!1415 = !DILocation(line: 146, column: 19, scope: !418, inlinedAt: !1373, atomGroup: 5, atomRank: 2)
!1416 = !DILocation(line: 146, column: 19, scope: !418, inlinedAt: !1373, atomGroup: 5, atomRank: 1)
!1417 = !DILocation(line: 215, column: 12, scope: !354, inlinedAt: !1378, atomGroup: 12, atomRank: 2)
!1418 = !DILocation(line: 0, scope: !287, inlinedAt: !1419)
!1419 = distinct !DILocation(line: 149, column: 18, scope: !350, inlinedAt: !1373)
!1420 = !DILocation(line: 130, column: 19, scope: !313, inlinedAt: !1419, atomGroup: 35, atomRank: 1)
!1421 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1419, atomGroup: 36, atomRank: 1)
!1422 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1419)
!1423 = !DILocation(line: 131, column: 18, scope: !317, inlinedAt: !1419)
!1424 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 5, atomRank: 2)
!1425 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 380, atomRank: 2)
!1426 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 384, atomRank: 2)
!1427 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 388, atomRank: 2)
!1428 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 392, atomRank: 2)
!1429 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 396, atomRank: 2)
!1430 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 400, atomRank: 2)
!1431 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 404, atomRank: 2)
!1432 = !DILocation(line: 130, column: 47, scope: !313, inlinedAt: !1419, atomGroup: 405, atomRank: 2)
!1433 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1419, atomGroup: 407, atomRank: 1)
!1434 = distinct !{!1434, !1422, !1435}
!1435 = !DILocation(line: 132, column: 5, scope: !287, inlinedAt: !1419)
!1436 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1419, atomGroup: 4, atomRank: 1)
!1437 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1419, atomGroup: 376, atomRank: 2)
!1438 = !DILocation(line: 130, column: 47, scope: !313, inlinedAt: !1419, atomGroup: 377, atomRank: 2)
!1439 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1419, atomGroup: 379, atomRank: 1)
!1440 = distinct !{!1440, !335}
!1441 = !DILocation(line: 149, column: 15, scope: !350, inlinedAt: !1373, atomGroup: 7, atomRank: 2)
!1442 = !DILocation(line: 150, column: 23, scope: !350, inlinedAt: !1373)
!1443 = !DILocation(line: 150, column: 29, scope: !350, inlinedAt: !1373)
!1444 = !DILocation(line: 150, column: 13, scope: !350, inlinedAt: !1373)
!1445 = !DILocation(line: 150, column: 13, scope: !350, inlinedAt: !1373, atomGroup: 8, atomRank: 2)
!1446 = !DILocation(line: 142, column: 18, scope: !349, inlinedAt: !1373, atomGroup: 2, atomRank: 2)
!1447 = !DILocation(line: 142, column: 18, scope: !349, inlinedAt: !1373, atomGroup: 2, atomRank: 1)
!1448 = distinct !{!1448, !1449, !1450}
!1449 = !DILocation(line: 141, column: 5, scope: !337, inlinedAt: !1373)
!1450 = !DILocation(line: 151, column: 15, scope: !337, inlinedAt: !1373)
!1451 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1452, atomGroup: 41, atomRank: 1)
!1452 = distinct !DILocation(line: 161, column: 17, scope: !508, inlinedAt: !1453)
!1453 = distinct !DILocation(line: 390, column: 11, scope: !1206)
!1454 = !DILocation(line: 0, scope: !496, inlinedAt: !1453)
!1455 = !DILocation(line: 0, scope: !354, inlinedAt: !1452)
!1456 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1452)
!1457 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !1452)
!1458 = !DILocation(line: 0, scope: !370, inlinedAt: !1459)
!1459 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !1452)
!1460 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1459, atomGroup: 37, atomRank: 1)
!1461 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1459, atomGroup: 38, atomRank: 1)
!1462 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !1452)
!1463 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1459)
!1464 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !1459)
!1465 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1459, atomGroup: 5, atomRank: 2)
!1466 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1459, atomGroup: 5, atomRank: 1)
!1467 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !1459)
!1468 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1459, atomGroup: 8, atomRank: 2)
!1469 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1459, atomGroup: 8, atomRank: 1)
!1470 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !1459, atomGroup: 7, atomRank: 2)
!1471 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !1459, atomGroup: 6, atomRank: 2)
!1472 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !1459, atomGroup: 11, atomRank: 2)
!1473 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1459, atomGroup: 3, atomRank: 1)
!1474 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1459, atomGroup: 4, atomRank: 1)
!1475 = distinct !{!1475, !1463, !1476}
!1476 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !1459)
!1477 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !1452, atomGroup: 7, atomRank: 2)
!1478 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1452, atomGroup: 7, atomRank: 1)
!1479 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !1452)
!1480 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !1452)
!1481 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !1452, atomGroup: 8, atomRank: 2)
!1482 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1452, atomGroup: 8, atomRank: 1)
!1483 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !1452)
!1484 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !1452, atomGroup: 10, atomRank: 2)
!1485 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !1452)
!1486 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !1452, atomGroup: 3, atomRank: 1)
!1487 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1452, atomGroup: 4, atomRank: 1)
!1488 = distinct !{!1488, !1456, !1489}
!1489 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !1452)
!1490 = !DILocation(line: 162, column: 19, scope: !546, inlinedAt: !1453, atomGroup: 5, atomRank: 2)
!1491 = !DILocation(line: 162, column: 19, scope: !546, inlinedAt: !1453, atomGroup: 5, atomRank: 1)
!1492 = !DILocation(line: 163, column: 30, scope: !549, inlinedAt: !1453)
!1493 = !DILocation(line: 163, column: 36, scope: !549, inlinedAt: !1453)
!1494 = !DILocation(line: 163, column: 23, scope: !549, inlinedAt: !1453)
!1495 = !DILocation(line: 163, column: 21, scope: !549, inlinedAt: !1453, atomGroup: 6, atomRank: 1)
!1496 = !DILocation(line: 166, column: 27, scope: !550, inlinedAt: !1453)
!1497 = !DILocation(line: 166, column: 33, scope: !550, inlinedAt: !1453)
!1498 = !DILocation(line: 166, column: 17, scope: !550, inlinedAt: !1453)
!1499 = !DILocation(line: 166, column: 17, scope: !550, inlinedAt: !1453, atomGroup: 8, atomRank: 2)
!1500 = !DILocation(line: 160, column: 12, scope: !496, inlinedAt: !1453)
!1501 = !DILocation(line: 160, column: 17, scope: !496, inlinedAt: !1453, atomGroup: 2, atomRank: 1)
!1502 = !DILocation(line: 160, column: 5, scope: !496, inlinedAt: !1453, atomGroup: 3, atomRank: 1)
!1503 = distinct !{!1503, !1504, !1505}
!1504 = !DILocation(line: 160, column: 5, scope: !496, inlinedAt: !1453)
!1505 = !DILocation(line: 170, column: 5, scope: !496, inlinedAt: !1453)
!1506 = !DILocation(line: 391, column: 14, scope: !1206, atomGroup: 10, atomRank: 2)
!1507 = !DILocation(line: 391, column: 5, scope: !1206, atomGroup: 104, atomRank: 1)
!1508 = !DILocation(line: 392, column: 31, scope: !1509)
!1509 = distinct !DILexicalBlock(scope: !1510, file: !114, line: 391, column: 53)
!1510 = distinct !DILexicalBlock(scope: !1206, file: !114, line: 391, column: 5)
!1511 = !DILocation(line: 0, scope: !354, inlinedAt: !1512)
!1512 = distinct !DILocation(line: 392, column: 17, scope: !1509)
!1513 = !DILocation(line: 202, column: 44, scope: !354, inlinedAt: !1512, atomGroup: 1, atomRank: 2)
!1514 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !1512)
!1515 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !1512, atomGroup: 40, atomRank: 1)
!1516 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1512, atomGroup: 41, atomRank: 1)
!1517 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !1512)
!1518 = !DILocation(line: 0, scope: !370, inlinedAt: !1519)
!1519 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !1512)
!1520 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1519, atomGroup: 37, atomRank: 1)
!1521 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1519, atomGroup: 38, atomRank: 1)
!1522 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !1512)
!1523 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1519)
!1524 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !1519)
!1525 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1519, atomGroup: 5, atomRank: 2)
!1526 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1519, atomGroup: 5, atomRank: 1)
!1527 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !1519)
!1528 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1519, atomGroup: 8, atomRank: 2)
!1529 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1519, atomGroup: 8, atomRank: 1)
!1530 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !1519, atomGroup: 7, atomRank: 2)
!1531 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !1519, atomGroup: 6, atomRank: 2)
!1532 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !1519, atomGroup: 11, atomRank: 2)
!1533 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1519, atomGroup: 3, atomRank: 1)
!1534 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1519, atomGroup: 4, atomRank: 1)
!1535 = distinct !{!1535, !1523, !1536}
!1536 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !1519)
!1537 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !1512, atomGroup: 7, atomRank: 2)
!1538 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1512, atomGroup: 7, atomRank: 1)
!1539 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !1512)
!1540 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !1512)
!1541 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !1512, atomGroup: 8, atomRank: 2)
!1542 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1512, atomGroup: 8, atomRank: 1)
!1543 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !1512)
!1544 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !1512, atomGroup: 10, atomRank: 2)
!1545 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !1512, atomGroup: 3, atomRank: 1)
!1546 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1512, atomGroup: 4, atomRank: 1)
!1547 = distinct !{!1547, !1548, !1549}
!1548 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1512)
!1549 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !1512)
!1550 = !DILocation(line: 215, column: 12, scope: !354, inlinedAt: !1512, atomGroup: 12, atomRank: 2)
!1551 = !DILocation(line: 393, column: 19, scope: !1552, atomGroup: 14, atomRank: 2)
!1552 = distinct !DILexicalBlock(scope: !1509, file: !114, line: 393, column: 13)
!1553 = !DILocation(line: 393, column: 19, scope: !1552, atomGroup: 14, atomRank: 1)
!1554 = !DILocation(line: 394, column: 27, scope: !1555)
!1555 = distinct !DILexicalBlock(scope: !1552, file: !114, line: 393, column: 25)
!1556 = !DILocation(line: 394, column: 27, scope: !1555, atomGroup: 15, atomRank: 2)
!1557 = !DILocation(line: 395, column: 27, scope: !1555, atomGroup: 16, atomRank: 2)
!1558 = !DILocation(line: 396, column: 46, scope: !1555)
!1559 = !DILocation(line: 0, scope: !564, inlinedAt: !1560)
!1560 = distinct !DILocation(line: 396, column: 21, scope: !1555)
!1561 = !DILocation(line: 182, column: 15, scope: !579, inlinedAt: !1560)
!1562 = !DILocation(line: 182, column: 9, scope: !579, inlinedAt: !1560)
!1563 = !DILocation(line: 182, column: 26, scope: !579, inlinedAt: !1560, atomGroup: 2, atomRank: 2)
!1564 = !DILocation(line: 182, column: 26, scope: !579, inlinedAt: !1560, atomGroup: 2, atomRank: 1)
!1565 = !DILocation(line: 183, column: 13, scope: !584, inlinedAt: !1560)
!1566 = !DILocation(line: 183, column: 28, scope: !584, inlinedAt: !1560)
!1567 = !DILocation(line: 183, column: 37, scope: !584, inlinedAt: !1560, atomGroup: 3, atomRank: 2)
!1568 = !DILocation(line: 184, column: 15, scope: !588, inlinedAt: !1560, atomGroup: 4, atomRank: 2)
!1569 = !DILocation(line: 184, column: 15, scope: !588, inlinedAt: !1560, atomGroup: 4, atomRank: 1)
!1570 = !DILocation(line: 187, column: 23, scope: !591, inlinedAt: !1560, atomGroup: 7, atomRank: 2)
!1571 = !DILocation(line: 189, column: 37, scope: !593, inlinedAt: !1560)
!1572 = !DILocation(line: 188, column: 27, scope: !595, inlinedAt: !1560, atomGroup: 9, atomRank: 1)
!1573 = !DILocation(line: 188, column: 13, scope: !591, inlinedAt: !1560, atomGroup: 50, atomRank: 1)
!1574 = !DILocation(line: 189, column: 31, scope: !593, inlinedAt: !1560)
!1575 = !DILocation(line: 189, column: 29, scope: !593, inlinedAt: !1560)
!1576 = !DILocation(line: 189, column: 23, scope: !593, inlinedAt: !1560, atomGroup: 11, atomRank: 2)
!1577 = !DILocation(line: 189, column: 23, scope: !593, inlinedAt: !1560, atomGroup: 11, atomRank: 1)
!1578 = !DILocation(line: 188, column: 33, scope: !595, inlinedAt: !1560, atomGroup: 15, atomRank: 2)
!1579 = !DILocation(line: 188, column: 13, scope: !591, inlinedAt: !1560, atomGroup: 10, atomRank: 1)
!1580 = distinct !{!1580, !1581, !1582}
!1581 = !DILocation(line: 188, column: 13, scope: !591, inlinedAt: !1560)
!1582 = !DILocation(line: 194, column: 13, scope: !591, inlinedAt: !1560)
!1583 = !DILocation(line: 197, column: 5, scope: !564, inlinedAt: !1560, atomGroup: 18, atomRank: 1)
!1584 = !DILocation(line: 0, scope: !287, inlinedAt: !1585)
!1585 = distinct !DILocation(line: 397, column: 22, scope: !1555)
!1586 = !DILocation(line: 130, column: 19, scope: !313, inlinedAt: !1585, atomGroup: 35, atomRank: 1)
!1587 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1585, atomGroup: 36, atomRank: 1)
!1588 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1585)
!1589 = !DILocation(line: 131, column: 18, scope: !317, inlinedAt: !1585)
!1590 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 5, atomRank: 2)
!1591 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 412, atomRank: 2)
!1592 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 416, atomRank: 2)
!1593 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 420, atomRank: 2)
!1594 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 424, atomRank: 2)
!1595 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 428, atomRank: 2)
!1596 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 432, atomRank: 2)
!1597 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 436, atomRank: 2)
!1598 = !DILocation(line: 130, column: 47, scope: !313, inlinedAt: !1585, atomGroup: 437, atomRank: 2)
!1599 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1585, atomGroup: 439, atomRank: 1)
!1600 = distinct !{!1600, !1588, !1601}
!1601 = !DILocation(line: 132, column: 5, scope: !287, inlinedAt: !1585)
!1602 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1585, atomGroup: 4, atomRank: 1)
!1603 = !DILocation(line: 131, column: 15, scope: !317, inlinedAt: !1585, atomGroup: 408, atomRank: 2)
!1604 = !DILocation(line: 130, column: 47, scope: !313, inlinedAt: !1585, atomGroup: 409, atomRank: 2)
!1605 = !DILocation(line: 130, column: 5, scope: !287, inlinedAt: !1585, atomGroup: 411, atomRank: 1)
!1606 = distinct !{!1606, !335}
!1607 = !DILocation(line: 397, column: 19, scope: !1555, atomGroup: 18, atomRank: 2)
!1608 = !DILocation(line: 398, column: 27, scope: !1555)
!1609 = !DILocation(line: 398, column: 27, scope: !1555, atomGroup: 19, atomRank: 3)
!1610 = !DILocation(line: 398, column: 13, scope: !1555, atomGroup: 19, atomRank: 1)
!1611 = !DILocation(line: 404, column: 17, scope: !1612, atomGroup: 23, atomRank: 1)
!1612 = distinct !DILexicalBlock(scope: !1555, file: !114, line: 398, column: 33)
!1613 = !DILocation(line: 407, column: 17, scope: !1612, atomGroup: 25, atomRank: 1)
!1614 = !DILocation(line: 398, column: 21, scope: !1555, atomGroup: 19, atomRank: 2)
!1615 = !DILocation(line: 409, column: 27, scope: !1612)
!1616 = !DILocation(line: 409, column: 41, scope: !1612)
!1617 = !DILocation(line: 409, column: 45, scope: !1612, atomGroup: 26, atomRank: 2)
!1618 = !DILocation(line: 410, column: 17, scope: !1612, atomGroup: 27, atomRank: 1)
!1619 = !DILocation(line: 0, scope: !1612)
!1620 = !DILocation(line: 415, column: 16, scope: !1555)
!1621 = !DILocation(line: 412, column: 17, scope: !1622, atomGroup: 28, atomRank: 1)
!1622 = distinct !DILexicalBlock(scope: !1555, file: !114, line: 412, column: 17)
!1623 = !DILocation(line: 413, column: 63, scope: !1624)
!1624 = distinct !DILexicalBlock(scope: !1622, file: !114, line: 412, column: 23)
!1625 = !DILocation(line: 413, column: 66, scope: !1624)
!1626 = !DILocation(line: 413, column: 79, scope: !1624)
!1627 = !DILocation(line: 413, column: 91, scope: !1624)
!1628 = !DILocation(line: 413, column: 17, scope: !1624)
!1629 = !DILocation(line: 414, column: 13, scope: !1624)
!1630 = !DILocation(line: 415, column: 36, scope: !1555)
!1631 = !DILocation(line: 415, column: 25, scope: !1555)
!1632 = !DILocation(line: 415, column: 53, scope: !1555)
!1633 = !DILocation(line: 415, column: 44, scope: !1555)
!1634 = !DILocation(line: 415, column: 19, scope: !1555)
!1635 = !DILocation(line: 415, column: 67, scope: !1555)
!1636 = !DILocation(line: 415, column: 62, scope: !1555)
!1637 = !DILocation(line: 415, column: 60, scope: !1555)
!1638 = !DILocation(line: 415, column: 16, scope: !1555, atomGroup: 29, atomRank: 2)
!1639 = !DILocation(line: 415, column: 16, scope: !1555, atomGroup: 29, atomRank: 1)
!1640 = !DILocation(line: 391, column: 48, scope: !1510)
!1641 = !DILocation(line: 391, column: 39, scope: !1510, atomGroup: 31, atomRank: 2)
!1642 = !DILocation(line: 391, column: 28, scope: !1510)
!1643 = !DILocation(line: 391, column: 31, scope: !1510, atomGroup: 11, atomRank: 1)
!1644 = !DILocation(line: 391, column: 5, scope: !1206, atomGroup: 12, atomRank: 1)
!1645 = distinct !{!1645, !1646, !1647}
!1646 = !DILocation(line: 391, column: 5, scope: !1206)
!1647 = !DILocation(line: 419, column: 5, scope: !1206)
!1648 = !DILocation(line: 420, column: 10, scope: !1206, atomGroup: 33, atomRank: 1)
!1649 = !DILocation(line: 421, column: 1, scope: !1206)
!1650 = !DILocation(line: 421, column: 1, scope: !1206, atomGroup: 34, atomRank: 1)
!1651 = distinct !DISubprogram(name: "FontTag_Color", scope: !114, file: !114, line: 424, type: !877, scopeLine: 425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1652, keyInstructions: true)
!1652 = !{!1653, !1654, !1655, !1656, !1657, !1658, !1659, !1660, !1661, !1662, !1663, !1664, !1665, !1666, !1667}
!1653 = !DILocalVariable(name: "def", arg: 1, scope: !1651, file: !114, line: 424, type: !879)
!1654 = !DILocalVariable(name: "pkt", arg: 2, scope: !1651, file: !114, line: 424, type: !28)
!1655 = !DILocalVariable(name: "cmd", arg: 3, scope: !1651, file: !114, line: 424, type: !30)
!1656 = !DILocalVariable(name: "saved", arg: 4, scope: !1651, file: !114, line: 424, type: !30)
!1657 = !DILocalVariable(name: "x", arg: 5, scope: !1651, file: !114, line: 424, type: !72)
!1658 = !DILocalVariable(name: "y", arg: 6, scope: !1651, file: !114, line: 424, type: !72)
!1659 = !DILocalVariable(name: "str", arg: 7, scope: !1651, file: !114, line: 424, type: !73)
!1660 = !DILocalVariable(name: "vramBase", arg: 8, scope: !1651, file: !114, line: 425, type: !3)
!1661 = !DILocalVariable(name: "draw", arg: 9, scope: !1651, file: !114, line: 425, type: !3)
!1662 = !DILocalVariable(name: "p", scope: !1651, file: !114, line: 426, type: !21)
!1663 = !DILocalVariable(name: "s", scope: !1651, file: !114, line: 427, type: !21)
!1664 = !DILocalVariable(name: "color", scope: !1651, file: !114, line: 428, type: !47)
!1665 = !DILocalVariable(name: "hex", scope: !1651, file: !114, line: 429, type: !47)
!1666 = !DILocalVariable(name: "i", scope: !1651, file: !114, line: 430, type: !3)
!1667 = !DILocalVariable(name: "ch", scope: !1651, file: !114, line: 431, type: !22)
!1668 = !DILocation(line: 0, scope: !1651)
!1669 = !DILocation(line: 426, column: 30, scope: !1651)
!1670 = !DILocation(line: 426, column: 42, scope: !1651)
!1671 = !DILocation(line: 426, column: 37, scope: !1651)
!1672 = !DILocation(line: 426, column: 35, scope: !1651, atomGroup: 1, atomRank: 2)
!1673 = !DILocation(line: 427, column: 32, scope: !1651, atomGroup: 2, atomRank: 2)
!1674 = !DILocation(line: 433, column: 23, scope: !1675)
!1675 = distinct !DILexicalBlock(scope: !1651, file: !114, line: 433, column: 9)
!1676 = !DILocation(line: 0, scope: !370, inlinedAt: !1677)
!1677 = distinct !DILocation(line: 433, column: 9, scope: !1675)
!1678 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !1677)
!1679 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1677, atomGroup: 5, atomRank: 2)
!1680 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1677, atomGroup: 5, atomRank: 1)
!1681 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !1677)
!1682 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1677, atomGroup: 8, atomRank: 2)
!1683 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1677, atomGroup: 8, atomRank: 1)
!1684 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !1677, atomGroup: 6, atomRank: 2)
!1685 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1677, atomGroup: 108, atomRank: 2)
!1686 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1677, atomGroup: 108, atomRank: 1)
!1687 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1677, atomGroup: 109, atomRank: 2)
!1688 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1677, atomGroup: 109, atomRank: 1)
!1689 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !1677, atomGroup: 111, atomRank: 2)
!1690 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1677, atomGroup: 115, atomRank: 2)
!1691 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1677, atomGroup: 115, atomRank: 1)
!1692 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1677, atomGroup: 116, atomRank: 2)
!1693 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1677, atomGroup: 116, atomRank: 1)
!1694 = !DILocation(line: 434, column: 24, scope: !1695)
!1695 = distinct !DILexicalBlock(scope: !1675, file: !114, line: 433, column: 42)
!1696 = !DILocation(line: 434, column: 24, scope: !1695, atomGroup: 4, atomRank: 2)
!1697 = !DILocation(line: 435, column: 15, scope: !1695, atomGroup: 5, atomRank: 2)
!1698 = !DILocation(line: 436, column: 5, scope: !1695)
!1699 = !DILocation(line: 438, column: 9, scope: !1700, atomGroup: 107, atomRank: 1)
!1700 = distinct !DILexicalBlock(scope: !1675, file: !114, line: 436, column: 12)
!1701 = !DILocation(line: 439, column: 20, scope: !1702, atomGroup: 11, atomRank: 2)
!1702 = distinct !DILexicalBlock(scope: !1703, file: !114, line: 438, column: 34)
!1703 = distinct !DILexicalBlock(scope: !1700, file: !114, line: 438, column: 9)
!1704 = !DILocation(line: 440, column: 23, scope: !1705)
!1705 = distinct !DILexicalBlock(scope: !1702, file: !114, line: 440, column: 17)
!1706 = !DILocation(line: 440, column: 26, scope: !1705)
!1707 = !DILocation(line: 440, column: 17, scope: !1705)
!1708 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 12, atomRank: 2)
!1709 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 12, atomRank: 1)
!1710 = !DILocation(line: 441, column: 35, scope: !1711)
!1711 = distinct !DILexicalBlock(scope: !1705, file: !114, line: 440, column: 39)
!1712 = !DILocation(line: 442, column: 13, scope: !1711)
!1713 = !DILocation(line: 442, column: 33, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1705, file: !114, line: 442, column: 24)
!1715 = !DILocation(line: 442, column: 24, scope: !1714)
!1716 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 14, atomRank: 2)
!1717 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 14, atomRank: 1)
!1718 = !DILocation(line: 443, column: 40, scope: !1719)
!1719 = distinct !DILexicalBlock(scope: !1714, file: !114, line: 442, column: 45)
!1720 = !DILocation(line: 439, column: 20, scope: !1702, atomGroup: 122, atomRank: 2)
!1721 = !DILocation(line: 439, column: 18, scope: !1702, atomGroup: 123, atomRank: 2)
!1722 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 124, atomRank: 2)
!1723 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 124, atomRank: 1)
!1724 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 125, atomRank: 2)
!1725 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 125, atomRank: 1)
!1726 = !DILocation(line: 0, scope: !1705)
!1727 = !DILocation(line: 439, column: 20, scope: !1702, atomGroup: 129, atomRank: 2)
!1728 = !DILocation(line: 439, column: 18, scope: !1702, atomGroup: 130, atomRank: 2)
!1729 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 131, atomRank: 2)
!1730 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 131, atomRank: 1)
!1731 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 132, atomRank: 2)
!1732 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 132, atomRank: 1)
!1733 = !DILocation(line: 439, column: 20, scope: !1702, atomGroup: 136, atomRank: 2)
!1734 = !DILocation(line: 439, column: 18, scope: !1702, atomGroup: 137, atomRank: 2)
!1735 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 138, atomRank: 2)
!1736 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 138, atomRank: 1)
!1737 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 139, atomRank: 2)
!1738 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 139, atomRank: 1)
!1739 = !DILocation(line: 439, column: 20, scope: !1702, atomGroup: 143, atomRank: 2)
!1740 = !DILocation(line: 439, column: 18, scope: !1702, atomGroup: 144, atomRank: 2)
!1741 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 145, atomRank: 2)
!1742 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 145, atomRank: 1)
!1743 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 146, atomRank: 2)
!1744 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 146, atomRank: 1)
!1745 = !DILocation(line: 439, column: 20, scope: !1702, atomGroup: 150, atomRank: 2)
!1746 = !DILocation(line: 439, column: 18, scope: !1702, atomGroup: 151, atomRank: 2)
!1747 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 152, atomRank: 2)
!1748 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 152, atomRank: 1)
!1749 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 153, atomRank: 2)
!1750 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 153, atomRank: 1)
!1751 = !DILocation(line: 439, column: 20, scope: !1702, atomGroup: 157, atomRank: 2)
!1752 = !DILocation(line: 439, column: 18, scope: !1702, atomGroup: 158, atomRank: 2)
!1753 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 159, atomRank: 2)
!1754 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 159, atomRank: 1)
!1755 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 160, atomRank: 2)
!1756 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 160, atomRank: 1)
!1757 = !DILocation(line: 439, column: 18, scope: !1702, atomGroup: 165, atomRank: 2)
!1758 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 166, atomRank: 2)
!1759 = !DILocation(line: 440, column: 33, scope: !1705, atomGroup: 166, atomRank: 1)
!1760 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 167, atomRank: 2)
!1761 = !DILocation(line: 442, column: 40, scope: !1714, atomGroup: 167, atomRank: 1)
!1762 = !DILocation(line: 443, column: 34, scope: !1719)
!1763 = !DILocation(line: 448, column: 24, scope: !1700)
!1764 = !DILocation(line: 448, column: 31, scope: !1700)
!1765 = !DILocation(line: 448, column: 55, scope: !1700)
!1766 = !DILocation(line: 448, column: 86, scope: !1700)
!1767 = !DILocation(line: 448, column: 39, scope: !1700)
!1768 = !DILocation(line: 448, column: 63, scope: !1700, atomGroup: 19, atomRank: 2)
!1769 = !DILocation(line: 0, scope: !1675)
!1770 = !DILocation(line: 450, column: 9, scope: !1771, atomGroup: 20, atomRank: 2)
!1771 = distinct !DILexicalBlock(scope: !1651, file: !114, line: 450, column: 9)
!1772 = !DILocation(line: 450, column: 9, scope: !1771, atomGroup: 20, atomRank: 1)
!1773 = !DILocation(line: 451, column: 14, scope: !1774)
!1774 = distinct !DILexicalBlock(scope: !1771, file: !114, line: 450, column: 15)
!1775 = !DILocation(line: 451, column: 20, scope: !1774, atomGroup: 21, atomRank: 1)
!1776 = !DILocation(line: 452, column: 5, scope: !1774)
!1777 = !DILocation(line: 453, column: 10, scope: !1651, atomGroup: 22, atomRank: 1)
!1778 = !DILocation(line: 454, column: 1, scope: !1651)
!1779 = !DILocation(line: 454, column: 1, scope: !1651, atomGroup: 23, atomRank: 1)
!1780 = distinct !DISubprogram(name: "FontTag_Ub0", scope: !114, file: !114, line: 457, type: !877, scopeLine: 458, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1781, keyInstructions: true)
!1781 = !{!1782, !1783, !1784, !1785, !1786, !1787, !1788, !1789, !1790, !1791}
!1782 = !DILocalVariable(name: "def", arg: 1, scope: !1780, file: !114, line: 457, type: !879)
!1783 = !DILocalVariable(name: "pkt", arg: 2, scope: !1780, file: !114, line: 457, type: !28)
!1784 = !DILocalVariable(name: "cmd", arg: 3, scope: !1780, file: !114, line: 457, type: !30)
!1785 = !DILocalVariable(name: "saved", arg: 4, scope: !1780, file: !114, line: 457, type: !30)
!1786 = !DILocalVariable(name: "x", arg: 5, scope: !1780, file: !114, line: 457, type: !72)
!1787 = !DILocalVariable(name: "y", arg: 6, scope: !1780, file: !114, line: 457, type: !72)
!1788 = !DILocalVariable(name: "str", arg: 7, scope: !1780, file: !114, line: 457, type: !73)
!1789 = !DILocalVariable(name: "vramBase", arg: 8, scope: !1780, file: !114, line: 458, type: !3)
!1790 = !DILocalVariable(name: "draw", arg: 9, scope: !1780, file: !114, line: 458, type: !3)
!1791 = !DILocalVariable(name: "p", scope: !1780, file: !114, line: 459, type: !21)
!1792 = !DILocation(line: 0, scope: !1780)
!1793 = !DILocation(line: 459, column: 30, scope: !1780)
!1794 = !DILocation(line: 459, column: 42, scope: !1780)
!1795 = !DILocation(line: 461, column: 9, scope: !1796, atomGroup: 2, atomRank: 2)
!1796 = distinct !DILexicalBlock(scope: !1780, file: !114, line: 461, column: 9)
!1797 = !DILocation(line: 461, column: 9, scope: !1796, atomGroup: 2, atomRank: 1)
!1798 = !DILocation(line: 462, column: 9, scope: !1799)
!1799 = distinct !DILexicalBlock(scope: !1796, file: !114, line: 461, column: 15)
!1800 = !DILocation(line: 463, column: 5, scope: !1799)
!1801 = !DILocation(line: 459, column: 37, scope: !1780)
!1802 = !DILocation(line: 459, column: 35, scope: !1780)
!1803 = !DILocation(line: 459, column: 46, scope: !1780, atomGroup: 1, atomRank: 2)
!1804 = !DILocation(line: 464, column: 10, scope: !1780, atomGroup: 3, atomRank: 1)
!1805 = !DILocation(line: 465, column: 1, scope: !1780, atomGroup: 4, atomRank: 1)
!1806 = !DISubprogram(name: "Font_DrawCharNow", scope: !18, file: !18, line: 146, type: !1807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1807 = !DISubroutineType(types: !1808)
!1808 = !{!3, !28, !30, !72, !72, !22}
!1809 = distinct !DISubprogram(name: "FontIcon_Init", scope: !114, file: !114, line: 468, type: !119, scopeLine: 468, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1810, keyInstructions: true)
!1810 = !{!1811}
!1811 = !DILocalVariable(name: "boot", scope: !1809, file: !114, line: 469, type: !1812)
!1812 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!1813 = !DILocation(line: 469, column: 33, scope: !1809)
!1814 = !DILocation(line: 469, column: 45, scope: !1809, atomGroup: 1, atomRank: 2)
!1815 = !DILocation(line: 0, scope: !1809)
!1816 = !DILocation(line: 471, column: 60, scope: !1809)
!1817 = !DILocation(line: 471, column: 68, scope: !1809)
!1818 = !DILocation(line: 471, column: 57, scope: !1809, atomGroup: 2, atomRank: 2)
!1819 = !DILocation(line: 471, column: 18, scope: !1809, atomGroup: 2, atomRank: 1)
!1820 = !DILocation(line: 472, column: 40, scope: !1809)
!1821 = !DILocation(line: 472, column: 5, scope: !1809)
!1822 = !DILocation(line: 473, column: 5, scope: !1809)
!1823 = !DILocation(line: 474, column: 5, scope: !1809)
!1824 = !DILocation(line: 475, column: 1, scope: !1809, atomGroup: 3, atomRank: 1)
!1825 = !DISubprogram(name: "Res_RelocateOffsets", scope: !114, file: !114, line: 17, type: !1826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1826 = !DISubroutineType(types: !1827)
!1827 = !{null, !1828, !1828, !1828}
!1828 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1829 = !DISubprogram(name: "Font_SetBeginCallback", scope: !18, file: !18, line: 147, type: !1830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1830 = !DISubroutineType(types: !1831)
!1831 = !{null, !62}
!1832 = !DISubprogram(name: "Font_SetTagCallback", scope: !18, file: !18, line: 148, type: !1833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1833 = !DISubroutineType(types: !1834)
!1834 = !{null, !67, !1828}
!1835 = distinct !DISubprogram(name: "FontIcon_SetPadType", scope: !114, file: !114, line: 478, type: !125, scopeLine: 478, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1836, keyInstructions: true)
!1836 = !{!1837}
!1837 = !DILocalVariable(name: "padType", arg: 1, scope: !1835, file: !114, line: 478, type: !3)
!1838 = !DILocation(line: 0, scope: !1835)
!1839 = !DILocation(line: 479, column: 22, scope: !1835, atomGroup: 1, atomRank: 1)
!1840 = !DILocation(line: 480, column: 1, scope: !1835, atomGroup: 2, atomRank: 1)
!1841 = distinct !DISubprogram(name: "FontIcon_GetRes", scope: !114, file: !114, line: 483, type: !1842, scopeLine: 483, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1842 = !DISubroutineType(types: !1843)
!1843 = !{!137}
!1844 = !DILocation(line: 484, column: 12, scope: !1841, atomGroup: 1, atomRank: 3)
!1845 = !DILocation(line: 484, column: 12, scope: !1841, atomGroup: 1, atomRank: 2)
!1846 = !DILocation(line: 484, column: 5, scope: !1841, atomGroup: 1, atomRank: 1)
!1847 = distinct !DISubprogram(name: "FontIcon_GetDefs", scope: !114, file: !114, line: 488, type: !1848, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1848 = !DISubroutineType(types: !1849)
!1849 = !{!155}
!1850 = !DILocation(line: 489, column: 5, scope: !1847, atomGroup: 1, atomRank: 1)
!1851 = distinct !DISubprogram(name: "FontIcon_ResetAnim", scope: !114, file: !114, line: 493, type: !119, scopeLine: 493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1852 = !DILocation(line: 494, column: 20, scope: !1851, atomGroup: 1, atomRank: 1)
!1853 = !DILocation(line: 495, column: 1, scope: !1851, atomGroup: 2, atomRank: 1)
!1854 = distinct !DISubprogram(name: "FontIcon_Tick", scope: !114, file: !114, line: 498, type: !125, scopeLine: 498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1855, keyInstructions: true)
!1855 = !{!1856}
!1856 = !DILocalVariable(name: "vsyncs", arg: 1, scope: !1854, file: !114, line: 498, type: !3)
!1857 = !DILocation(line: 0, scope: !1854)
!1858 = !DILocation(line: 499, column: 16, scope: !1859, atomGroup: 1, atomRank: 2)
!1859 = distinct !DILexicalBlock(scope: !1854, file: !114, line: 499, column: 9)
!1860 = !DILocation(line: 499, column: 16, scope: !1859, atomGroup: 1, atomRank: 1)
!1861 = !DILocation(line: 500, column: 15, scope: !1862)
!1862 = distinct !DILexicalBlock(scope: !1863, file: !114, line: 500, column: 13)
!1863 = distinct !DILexicalBlock(scope: !1859, file: !114, line: 499, column: 22)
!1864 = !DILocation(line: 500, column: 29, scope: !1862)
!1865 = !DILocation(line: 500, column: 29, scope: !1862, atomGroup: 2, atomRank: 2)
!1866 = !DILocation(line: 500, column: 13, scope: !1862, atomGroup: 2, atomRank: 1)
!1867 = !DILocation(line: 501, column: 27, scope: !1868)
!1868 = distinct !DILexicalBlock(scope: !1862, file: !114, line: 500, column: 35)
!1869 = !DILocation(line: 501, column: 27, scope: !1868, atomGroup: 3, atomRank: 2)
!1870 = !DILocation(line: 501, column: 27, scope: !1868, atomGroup: 3, atomRank: 1)
!1871 = !DILocation(line: 502, column: 9, scope: !1868)
!1872 = !DILocation(line: 505, column: 23, scope: !1873)
!1873 = distinct !DILexicalBlock(scope: !1859, file: !114, line: 504, column: 12)
!1874 = !DILocation(line: 0, scope: !1859)
!1875 = !DILocation(line: 507, column: 1, scope: !1854, atomGroup: 6, atomRank: 1)
!1876 = distinct !DISubprogram(name: "FontIcon_GetPadTagSize", scope: !114, file: !114, line: 510, type: !1877, scopeLine: 510, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1879, keyInstructions: true)
!1877 = !DISubroutineType(types: !1878)
!1878 = !{!3, !340}
!1879 = !{!1880, !1881, !1882}
!1880 = !DILocalVariable(name: "str", arg: 1, scope: !1876, file: !114, line: 510, type: !340)
!1881 = !DILocalVariable(name: "arg", scope: !1876, file: !114, line: 511, type: !891)
!1882 = !DILocalVariable(name: "p", scope: !1876, file: !114, line: 512, type: !21)
!1883 = distinct !DIAssignID()
!1884 = !DILocation(line: 0, scope: !1876)
!1885 = !DILocation(line: 511, column: 5, scope: !1876)
!1886 = !DILocation(line: 514, column: 13, scope: !1876, atomGroup: 1, atomRank: 3)
!1887 = !DILocation(line: 514, column: 9, scope: !1876, atomGroup: 1, atomRank: 2)
!1888 = !DILocation(line: 0, scope: !626, inlinedAt: !1889)
!1889 = distinct !DILocation(line: 515, column: 5, scope: !1876)
!1890 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1889, atomGroup: 52, atomRank: 1)
!1891 = !DILocation(line: 238, column: 13, scope: !642, inlinedAt: !1889)
!1892 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1889, atomGroup: 5, atomRank: 2)
!1893 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1889, atomGroup: 5, atomRank: 1)
!1894 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1889, atomGroup: 8, atomRank: 2)
!1895 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1889, atomGroup: 9, atomRank: 2)
!1896 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1889, atomGroup: 7, atomRank: 1)
!1897 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1889, atomGroup: 440, atomRank: 2)
!1898 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1889, atomGroup: 440, atomRank: 1)
!1899 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1889, atomGroup: 441, atomRank: 2)
!1900 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1889, atomGroup: 442, atomRank: 2)
!1901 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1889, atomGroup: 443, atomRank: 1)
!1902 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1889, atomGroup: 447, atomRank: 2)
!1903 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1889, atomGroup: 447, atomRank: 1)
!1904 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1889, atomGroup: 449, atomRank: 2)
!1905 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1889, atomGroup: 450, atomRank: 1)
!1906 = !DILocation(line: 237, column: 19, scope: !639, inlinedAt: !1889, atomGroup: 452, atomRank: 1)
!1907 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1889, atomGroup: 453, atomRank: 1)
!1908 = distinct !{!1908, !1909, !1910}
!1909 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1889)
!1910 = !DILocation(line: 242, column: 5, scope: !626, inlinedAt: !1889)
!1911 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1889, atomGroup: 448, atomRank: 2)
!1912 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1889, atomGroup: 454, atomRank: 2)
!1913 = !DILocation(line: 238, column: 16, scope: !642, inlinedAt: !1889, atomGroup: 454, atomRank: 1)
!1914 = !DILocation(line: 241, column: 20, scope: !643, inlinedAt: !1889, atomGroup: 455, atomRank: 2)
!1915 = !DILocation(line: 241, column: 13, scope: !643, inlinedAt: !1889, atomGroup: 456, atomRank: 2)
!1916 = !DILocation(line: 241, column: 16, scope: !643, inlinedAt: !1889, atomGroup: 457, atomRank: 1)
!1917 = !DILocation(line: 237, column: 27, scope: !639, inlinedAt: !1889, atomGroup: 458, atomRank: 2)
!1918 = !DILocation(line: 237, column: 5, scope: !626, inlinedAt: !1889, atomGroup: 460, atomRank: 1)
!1919 = !DILocation(line: 243, column: 10, scope: !626, inlinedAt: !1889, atomGroup: 12, atomRank: 1)
!1920 = !DILocation(line: 0, scope: !496, inlinedAt: !1921)
!1921 = distinct !DILocation(line: 516, column: 12, scope: !1876)
!1922 = !DILocation(line: 160, column: 12, scope: !496, inlinedAt: !1921)
!1923 = !DILocation(line: 160, column: 17, scope: !496, inlinedAt: !1921, atomGroup: 47, atomRank: 1)
!1924 = !DILocation(line: 160, column: 5, scope: !496, inlinedAt: !1921, atomGroup: 48, atomRank: 1)
!1925 = !DILocation(line: 516, column: 37, scope: !1876)
!1926 = !DILocation(line: 202, column: 44, scope: !354, inlinedAt: !1927)
!1927 = distinct !DILocation(line: 161, column: 17, scope: !508, inlinedAt: !1921)
!1928 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1927, atomGroup: 41, atomRank: 1)
!1929 = !DILocation(line: 0, scope: !354, inlinedAt: !1927)
!1930 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1927)
!1931 = !DILocation(line: 208, column: 51, scope: !367, inlinedAt: !1927)
!1932 = !DILocation(line: 0, scope: !370, inlinedAt: !1933)
!1933 = distinct !DILocation(line: 208, column: 13, scope: !367, inlinedAt: !1927)
!1934 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1933, atomGroup: 37, atomRank: 1)
!1935 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1933, atomGroup: 38, atomRank: 1)
!1936 = !DILocation(line: 208, column: 32, scope: !367, inlinedAt: !1927)
!1937 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1933)
!1938 = !DILocation(line: 224, column: 13, scope: !386, inlinedAt: !1933)
!1939 = !DILocation(line: 224, column: 18, scope: !386, inlinedAt: !1933, atomGroup: 5, atomRank: 2)
!1940 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1933, atomGroup: 5, atomRank: 1)
!1941 = !DILocation(line: 224, column: 36, scope: !386, inlinedAt: !1933)
!1942 = !DILocation(line: 224, column: 33, scope: !386, inlinedAt: !1933, atomGroup: 8, atomRank: 2)
!1943 = !DILocation(line: 224, column: 23, scope: !386, inlinedAt: !1933, atomGroup: 8, atomRank: 1)
!1944 = !DILocation(line: 224, column: 41, scope: !386, inlinedAt: !1933, atomGroup: 7, atomRank: 2)
!1945 = !DILocation(line: 224, column: 30, scope: !386, inlinedAt: !1933, atomGroup: 6, atomRank: 2)
!1946 = !DILocation(line: 223, column: 27, scope: !381, inlinedAt: !1933, atomGroup: 11, atomRank: 2)
!1947 = !DILocation(line: 223, column: 19, scope: !381, inlinedAt: !1933, atomGroup: 3, atomRank: 1)
!1948 = !DILocation(line: 223, column: 5, scope: !370, inlinedAt: !1933, atomGroup: 4, atomRank: 1)
!1949 = distinct !{!1949, !1937, !1950}
!1950 = !DILocation(line: 228, column: 5, scope: !370, inlinedAt: !1933)
!1951 = !DILocation(line: 209, column: 22, scope: !401, inlinedAt: !1927, atomGroup: 7, atomRank: 2)
!1952 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1927, atomGroup: 7, atomRank: 1)
!1953 = !DILocation(line: 209, column: 36, scope: !401, inlinedAt: !1927)
!1954 = !DILocation(line: 209, column: 42, scope: !401, inlinedAt: !1927)
!1955 = !DILocation(line: 209, column: 46, scope: !401, inlinedAt: !1927, atomGroup: 8, atomRank: 2)
!1956 = !DILocation(line: 209, column: 27, scope: !401, inlinedAt: !1927, atomGroup: 8, atomRank: 1)
!1957 = !DILocation(line: 211, column: 13, scope: !409, inlinedAt: !1927)
!1958 = !DILocation(line: 213, column: 14, scope: !368, inlinedAt: !1927, atomGroup: 10, atomRank: 2)
!1959 = !DILocation(line: 206, column: 19, scope: !354, inlinedAt: !1927)
!1960 = !DILocation(line: 206, column: 24, scope: !354, inlinedAt: !1927, atomGroup: 3, atomRank: 1)
!1961 = !DILocation(line: 206, column: 5, scope: !354, inlinedAt: !1927, atomGroup: 4, atomRank: 1)
!1962 = distinct !{!1962, !1930, !1963}
!1963 = !DILocation(line: 214, column: 5, scope: !354, inlinedAt: !1927)
!1964 = !DILocation(line: 162, column: 19, scope: !546, inlinedAt: !1921, atomGroup: 5, atomRank: 2)
!1965 = !DILocation(line: 162, column: 19, scope: !546, inlinedAt: !1921, atomGroup: 5, atomRank: 1)
!1966 = !DILocation(line: 163, column: 30, scope: !549, inlinedAt: !1921)
!1967 = !DILocation(line: 163, column: 36, scope: !549, inlinedAt: !1921)
!1968 = !DILocation(line: 163, column: 23, scope: !549, inlinedAt: !1921)
!1969 = !DILocation(line: 163, column: 21, scope: !549, inlinedAt: !1921, atomGroup: 6, atomRank: 1)
!1970 = !DILocation(line: 166, column: 27, scope: !550, inlinedAt: !1921)
!1971 = !DILocation(line: 166, column: 33, scope: !550, inlinedAt: !1921)
!1972 = !DILocation(line: 166, column: 17, scope: !550, inlinedAt: !1921)
!1973 = !DILocation(line: 166, column: 17, scope: !550, inlinedAt: !1921, atomGroup: 8, atomRank: 2)
!1974 = !DILocation(line: 160, column: 17, scope: !496, inlinedAt: !1921, atomGroup: 2, atomRank: 1)
!1975 = !DILocation(line: 160, column: 5, scope: !496, inlinedAt: !1921, atomGroup: 3, atomRank: 1)
!1976 = distinct !{!1976, !1977, !1978}
!1977 = !DILocation(line: 160, column: 5, scope: !496, inlinedAt: !1921)
!1978 = !DILocation(line: 170, column: 5, scope: !496, inlinedAt: !1921)
!1979 = !DILocation(line: 517, column: 1, scope: !1876)
!1980 = !DILocation(line: 516, column: 5, scope: !1876, atomGroup: 3, atomRank: 1)
!1981 = distinct !DISubprogram(name: "FontIcon_Stub23D1E0", scope: !114, file: !114, line: 520, type: !119, scopeLine: 520, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1982 = !DILocation(line: 521, column: 1, scope: !1981, atomGroup: 1, atomRank: 1)
