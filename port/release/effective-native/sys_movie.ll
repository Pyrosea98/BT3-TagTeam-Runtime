; ModuleID = '/src/src/sys/movie.c'
source_filename = "/src/src/sys/movie.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.AdxPlayer = type { i32, i32, i32, i32, i32 }
%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }

@gMovie = external local_unnamed_addr global i32, align 4
@gAdxPlayerTbl = external local_unnamed_addr global [6 x %struct.AdxPlayer], align 16
@.str = private unnamed_addr constant [12 x i8] c"zs3usop.pss\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [12 x i8] c"zs3usop.adx\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [12 x i8] c"zs3used.pss\00", align 1, !dbg !9
@.str.3 = private unnamed_addr constant [12 x i8] c"zs3used.adx\00", align 1, !dbg !11
@gMovieRunCount = external local_unnamed_addr global i32, align 4
@gMovieEsBuf = external local_unnamed_addr global i32, align 4
@gMovieEsSize = external local_unnamed_addr global i32, align 4
@gMovieEsWrite = external local_unnamed_addr global i32, align 4
@gMovieEsDmaEnd = external local_unnamed_addr global i32, align 4
@gMovieEsDmaStart = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @MovieTag_BuildImage(ptr noundef writeonly captures(none) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !72 {
    #dbg_value(ptr %0, !80, !DIExpression(), !86)
    #dbg_value(ptr %1, !81, !DIExpression(), !86)
    #dbg_value(i32 %2, !82, !DIExpression(), !86)
    #dbg_value(i32 %3, !83, !DIExpression(), !86)
    #dbg_value(i32 %4, !84, !DIExpression(), !86)
    #dbg_value(i32 %5, !85, !DIExpression(), !86)
  tail call void @MovieTag_BuildBlocks(ptr noundef %0, ptr noundef %1, i32 noundef 1024, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #6, !dbg !87
  ret void, !dbg !88
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @MovieTag_BuildBlocks(ptr noundef writeonly captures(none) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #0 !dbg !89 {
    #dbg_value(ptr %0, !93, !DIExpression(), !125)
    #dbg_value(ptr %1, !94, !DIExpression(), !125)
    #dbg_value(i32 %2, !95, !DIExpression(), !125)
    #dbg_value(i32 %3, !96, !DIExpression(), !125)
    #dbg_value(i32 %4, !97, !DIExpression(), !125)
    #dbg_value(i32 %5, !98, !DIExpression(), !125)
    #dbg_value(i32 %6, !99, !DIExpression(), !125)
  %8 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !126
    #dbg_value(ptr addrspace(271) %8, !100, !DIExpression(), !125)
  %9 = ashr i32 %5, 4, !dbg !127
    #dbg_value(i32 %9, !120, !DIExpression(), !125)
    #dbg_value(i32 %6, !121, !DIExpression(DW_OP_constu, 4, DW_OP_shra, DW_OP_stack_value), !125)
    #dbg_value(ptr %0, !128, !DIExpression(), !140)
    #dbg_value(i32 0, !134, !DIExpression(), !140)
    #dbg_value(i32 0, !135, !DIExpression(), !140)
    #dbg_value(i32 0, !136, !DIExpression(), !140)
    #dbg_value(i32 1, !137, !DIExpression(), !140)
    #dbg_value(i32 0, !138, !DIExpression(), !140)
    #dbg_value(i32 3, !139, !DIExpression(), !140)
  store i64 268435459, ptr %0, align 8, !dbg !142
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !143
    #dbg_value(ptr addrspace(271) %10, !100, !DIExpression(), !125)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !144
    #dbg_value(ptr %11, !145, !DIExpression(), !157)
    #dbg_value(i64 14, !150, !DIExpression(), !157)
    #dbg_value(i32 1, !151, !DIExpression(), !157)
    #dbg_value(i32 0, !152, !DIExpression(), !157)
    #dbg_value(i32 0, !153, !DIExpression(), !157)
    #dbg_value(i32 0, !154, !DIExpression(), !157)
    #dbg_value(i32 0, !155, !DIExpression(), !157)
    #dbg_value(i32 2, !156, !DIExpression(), !157)
  store i32 2, ptr %11, align 8, !dbg !159
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !160
  store i32 268435456, ptr %12, align 4, !dbg !161
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !162
  store i64 14, ptr %13, align 8, !dbg !157
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !163
    #dbg_value(ptr addrspace(271) %14, !100, !DIExpression(), !125)
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !164
    #dbg_value(ptr %15, !165, !DIExpression(), !173)
    #dbg_value(i32 0, !170, !DIExpression(), !173)
    #dbg_value(i32 8, !171, !DIExpression(), !173)
    #dbg_value(i32 0, !172, !DIExpression(), !173)
    #dbg_value(ptr %15, !175, !DIExpression(), !182)
    #dbg_value(i32 80, !180, !DIExpression(), !182)
    #dbg_value(i64 2251799813685248, !181, !DIExpression(), !182)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !184
  store i32 80, ptr %16, align 8, !dbg !185
  store i64 2251799813685248, ptr %15, align 8, !dbg !182
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !186
  store i32 0, ptr %17, align 4, !dbg !187
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48, !dbg !188
    #dbg_value(ptr addrspace(271) %18, !100, !DIExpression(), !125)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !189
    #dbg_value(ptr %19, !190, !DIExpression(), !197)
    #dbg_value(i32 16, !195, !DIExpression(), !197)
    #dbg_value(i32 16, !196, !DIExpression(), !197)
    #dbg_value(ptr %19, !175, !DIExpression(), !199)
    #dbg_value(i32 82, !180, !DIExpression(), !199)
    #dbg_value(i64 68719476752, !181, !DIExpression(), !199)
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !201
  store i32 82, ptr %20, align 8, !dbg !202
  store i64 68719476752, ptr %19, align 8, !dbg !199
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 12, !dbg !203
  store i32 0, ptr %21, align 4, !dbg !204
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !205
    #dbg_value(ptr addrspace(271) %22, !100, !DIExpression(), !125)
    #dbg_value(i32 0, !122, !DIExpression(), !125)
  %23 = icmp sgt i32 %9, 0, !dbg !206
  br i1 %23, label %24, label %89, !dbg !208

24:                                               ; preds = %7
  %25 = ashr i32 %6, 4, !dbg !209
    #dbg_value(i32 %25, !121, !DIExpression(), !125)
  %26 = icmp sgt i32 %25, 0
  %27 = add nsw i32 %25, -1
  %28 = add nsw i32 %9, -1
  %29 = sext i32 %2 to i64
  %30 = zext i32 %27 to i64, !dbg !208
  %31 = zext nneg i32 %28 to i64, !dbg !208
  %32 = zext i32 %3 to i64, !dbg !208
  %33 = zext nneg i32 %9 to i64, !dbg !210
  %34 = shl nuw i64 %32, 32
  %35 = zext nneg i32 %25 to i64
  br label %36, !dbg !208

36:                                               ; preds = %24, %84
  %37 = phi i64 [ 0, %24 ], [ %87, %84 ]
  %38 = phi ptr [ %1, %24 ], [ %86, %84 ]
  %39 = phi ptr addrspace(271) [ %22, %24 ], [ %85, %84 ]
    #dbg_value(i64 %37, !122, !DIExpression(), !125)
    #dbg_value(ptr %38, !94, !DIExpression(), !125)
    #dbg_value(i32 0, !123, !DIExpression(), !125)
    #dbg_value(ptr addrspace(271) %39, !100, !DIExpression(), !125)
  br i1 %26, label %40, label %84, !dbg !211

40:                                               ; preds = %36
  %41 = icmp eq i64 %37, %31
  %42 = shl i64 %37, 36
  %43 = add i64 %42, %34
  br label %44, !dbg !211

44:                                               ; preds = %40, %44
  %45 = phi i64 [ 0, %40 ], [ %82, %44 ]
  %46 = phi ptr [ %38, %40 ], [ %81, %44 ]
  %47 = phi ptr addrspace(271) [ %39, %40 ], [ %80, %44 ]
    #dbg_value(ptr %46, !94, !DIExpression(), !125)
    #dbg_value(i64 %45, !123, !DIExpression(), !125)
    #dbg_value(ptr addrspace(271) %47, !100, !DIExpression(), !125)
  %48 = icmp eq i64 %45, %30, !dbg !213
  %49 = select i1 %48, i1 %41, i1 false, !dbg !216
    #dbg_value(i1 %49, !124, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !125)
  %50 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !217
    #dbg_value(ptr %50, !128, !DIExpression(), !218)
    #dbg_value(i32 0, !134, !DIExpression(), !218)
    #dbg_value(i32 0, !135, !DIExpression(), !218)
    #dbg_value(i32 0, !136, !DIExpression(), !218)
    #dbg_value(i32 1, !137, !DIExpression(), !218)
    #dbg_value(i32 0, !138, !DIExpression(), !218)
    #dbg_value(i32 4, !139, !DIExpression(), !218)
  store i64 268435460, ptr %50, align 8, !dbg !220
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 16, !dbg !221
    #dbg_value(ptr addrspace(271) %51, !100, !DIExpression(), !125)
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !222
    #dbg_value(ptr %52, !145, !DIExpression(), !223)
    #dbg_value(i64 14, !150, !DIExpression(), !223)
    #dbg_value(i32 1, !151, !DIExpression(), !223)
    #dbg_value(i32 0, !152, !DIExpression(), !223)
    #dbg_value(i32 0, !153, !DIExpression(), !223)
    #dbg_value(i32 0, !154, !DIExpression(), !223)
    #dbg_value(i32 0, !155, !DIExpression(), !223)
    #dbg_value(i32 2, !156, !DIExpression(), !223)
  store i32 2, ptr %52, align 8, !dbg !225
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 4, !dbg !226
  store i32 268435456, ptr %53, align 4, !dbg !227
  %54 = getelementptr inbounds nuw i8, ptr %52, i64 8, !dbg !228
  store i64 14, ptr %54, align 8, !dbg !223
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 32, !dbg !229
    #dbg_value(ptr addrspace(271) %55, !100, !DIExpression(), !125)
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !230
    #dbg_value(ptr %56, !231, !DIExpression(), !237)
    #dbg_value(i32 0, !234, !DIExpression(), !237)
    #dbg_value(!DIArgList(i64 %37, i32 %3), !235, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !237)
    #dbg_value(!DIArgList(i64 %45, i32 %4), !236, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !237)
  %57 = trunc i64 %45 to i32, !dbg !239
  %58 = shl i32 %57, 4, !dbg !239
  %59 = add i32 %58, %4, !dbg !239
  %60 = zext i32 %59 to i64, !dbg !239
  %61 = shl i64 %60, 48, !dbg !240
  %62 = or i64 %61, %43, !dbg !241
    #dbg_value(ptr %56, !175, !DIExpression(), !242)
    #dbg_value(i32 81, !180, !DIExpression(), !242)
    #dbg_value(i64 %62, !181, !DIExpression(), !242)
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 8, !dbg !244
  store i32 81, ptr %63, align 8, !dbg !245
  store i64 %62, ptr %56, align 8, !dbg !242
  %64 = getelementptr inbounds nuw i8, ptr %56, i64 12, !dbg !246
  store i32 0, ptr %64, align 4, !dbg !247
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 48, !dbg !248
    #dbg_value(ptr addrspace(271) %65, !100, !DIExpression(), !125)
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !249
    #dbg_value(ptr %66, !250, !DIExpression(), !256)
    #dbg_value(i32 0, !255, !DIExpression(), !256)
    #dbg_value(ptr %66, !175, !DIExpression(), !258)
    #dbg_value(i32 83, !180, !DIExpression(), !258)
    #dbg_value(i64 0, !181, !DIExpression(), !258)
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 8, !dbg !260
  store i32 83, ptr %67, align 8, !dbg !261
  store i64 0, ptr %66, align 8, !dbg !258
  %68 = getelementptr inbounds nuw i8, ptr %66, i64 12, !dbg !262
  store i32 0, ptr %68, align 4, !dbg !263
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 64, !dbg !264
    #dbg_value(ptr addrspace(271) %69, !100, !DIExpression(), !125)
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !265
    #dbg_value(ptr %70, !145, !DIExpression(), !266)
    #dbg_value(i64 0, !150, !DIExpression(), !266)
    #dbg_value(i32 0, !151, !DIExpression(), !266)
    #dbg_value(i32 2, !152, !DIExpression(), !266)
    #dbg_value(i32 0, !153, !DIExpression(), !266)
    #dbg_value(i32 0, !154, !DIExpression(), !266)
    #dbg_value(i1 %49, !155, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !266)
    #dbg_value(i32 64, !156, !DIExpression(), !266)
  %71 = select i1 %49, i32 32832, i32 64, !dbg !268
  store i32 %71, ptr %70, align 8, !dbg !269
  %72 = getelementptr inbounds nuw i8, ptr %70, i64 4, !dbg !270
  store i32 134217728, ptr %72, align 4, !dbg !271
  %73 = getelementptr inbounds nuw i8, ptr %70, i64 8, !dbg !272
  store i64 0, ptr %73, align 8, !dbg !266
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 80, !dbg !273
    #dbg_value(ptr addrspace(271) %74, !100, !DIExpression(), !125)
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !274
  %76 = ptrtoint ptr %46 to i64, !dbg !275
    #dbg_value(ptr %75, !128, !DIExpression(), !276)
    #dbg_value(i32 0, !134, !DIExpression(), !276)
    #dbg_value(i64 %76, !135, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !276)
    #dbg_value(i32 0, !136, !DIExpression(), !276)
    #dbg_value(i32 3, !137, !DIExpression(), !276)
    #dbg_value(i32 0, !138, !DIExpression(), !276)
    #dbg_value(i32 64, !139, !DIExpression(), !276)
  %77 = shl i64 %76, 32, !dbg !278
  %78 = and i64 %77, -68719476736, !dbg !279
  %79 = or disjoint i64 %78, 805306432, !dbg !280
  store i64 %79, ptr %75, align 8, !dbg !281
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 96, !dbg !282
    #dbg_value(ptr addrspace(271) %80, !100, !DIExpression(), !125)
  %81 = getelementptr inbounds i8, ptr %46, i64 %29, !dbg !283
    #dbg_value(ptr %81, !94, !DIExpression(), !125)
  %82 = add nuw nsw i64 %45, 1, !dbg !284
    #dbg_value(i64 %82, !123, !DIExpression(), !125)
  %83 = icmp eq i64 %82, %35, !dbg !285
  br i1 %83, label %84, label %44, !dbg !286, !llvm.loop !287

84:                                               ; preds = %44, %36
  %85 = phi ptr addrspace(271) [ %39, %36 ], [ %80, %44 ], !dbg !125
  %86 = phi ptr [ %38, %36 ], [ %81, %44 ]
  %87 = add nuw nsw i64 %37, 1, !dbg !290
    #dbg_value(ptr %86, !94, !DIExpression(), !125)
    #dbg_value(i64 %87, !122, !DIExpression(), !125)
    #dbg_value(ptr addrspace(271) %85, !100, !DIExpression(), !125)
  %88 = icmp eq i64 %87, %33, !dbg !210
  br i1 %88, label %89, label %36, !dbg !291, !llvm.loop !292

89:                                               ; preds = %84, %7
  %90 = phi ptr addrspace(271) [ %22, %7 ], [ %85, %84 ], !dbg !295
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !296
    #dbg_value(ptr %91, !128, !DIExpression(), !297)
    #dbg_value(i32 0, !134, !DIExpression(), !297)
    #dbg_value(i32 0, !135, !DIExpression(), !297)
    #dbg_value(i32 0, !136, !DIExpression(), !297)
    #dbg_value(i32 7, !137, !DIExpression(), !297)
    #dbg_value(i32 0, !138, !DIExpression(), !297)
    #dbg_value(i32 0, !139, !DIExpression(), !297)
  store i64 1879048192, ptr %91, align 8, !dbg !299
    #dbg_value(ptr addrspace(271) %90, !100, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !125)
  ret void, !dbg !300
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @MovieTag_BuildFill(ptr noundef writeonly captures(none) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !301 {
    #dbg_value(ptr %0, !303, !DIExpression(), !309)
    #dbg_value(ptr %1, !304, !DIExpression(), !309)
    #dbg_value(i32 %2, !305, !DIExpression(), !309)
    #dbg_value(i32 %3, !306, !DIExpression(), !309)
    #dbg_value(i32 %4, !307, !DIExpression(), !309)
    #dbg_value(i32 %5, !308, !DIExpression(), !309)
  tail call void @MovieTag_BuildBlocks(ptr noundef %0, ptr noundef %1, i32 noundef 0, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #6, !dbg !310
  ret void, !dbg !311
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @MovieTag_SetDmaTag(ptr noundef writeonly captures(none) initializes((0, 8)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #1 !dbg !129 {
    #dbg_value(ptr %0, !128, !DIExpression(), !312)
    #dbg_value(i32 %1, !134, !DIExpression(), !312)
    #dbg_value(i32 %2, !135, !DIExpression(), !312)
    #dbg_value(i32 %3, !136, !DIExpression(), !312)
    #dbg_value(i32 %4, !137, !DIExpression(), !312)
    #dbg_value(i32 %5, !138, !DIExpression(), !312)
    #dbg_value(i32 %6, !139, !DIExpression(), !312)
  %8 = zext i32 %1 to i64, !dbg !313
  %9 = shl i64 %8, 63, !dbg !314
  %10 = and i32 %2, -16, !dbg !315
  %11 = sext i32 %10 to i64, !dbg !316
  %12 = shl nsw i64 %11, 32, !dbg !317
  %13 = or i64 %12, %9, !dbg !318
  %14 = zext i32 %3 to i64, !dbg !319
  %15 = shl nuw nsw i64 %14, 31, !dbg !320
  %16 = or i64 %13, %15, !dbg !321
  %17 = zext i32 %4 to i64, !dbg !322
  %18 = shl nuw nsw i64 %17, 28, !dbg !323
  %19 = or i64 %16, %18, !dbg !324
  %20 = zext i32 %5 to i64, !dbg !325
  %21 = shl nuw nsw i64 %20, 26, !dbg !326
  %22 = or i64 %19, %21, !dbg !327
  %23 = zext i32 %6 to i64, !dbg !328
  %24 = or i64 %22, %23, !dbg !329
  store i64 %24, ptr %0, align 8, !dbg !330
  ret void, !dbg !331
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @MovieTag_SetGifTag(ptr noundef writeonly captures(none) initializes((0, 16)) %0, i64 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #1 !dbg !146 {
    #dbg_value(ptr %0, !145, !DIExpression(), !332)
    #dbg_value(i64 %1, !150, !DIExpression(), !332)
    #dbg_value(i32 %2, !151, !DIExpression(), !332)
    #dbg_value(i32 %3, !152, !DIExpression(), !332)
    #dbg_value(i32 %4, !153, !DIExpression(), !332)
    #dbg_value(i32 %5, !154, !DIExpression(), !332)
    #dbg_value(i32 %6, !155, !DIExpression(), !332)
    #dbg_value(i32 %7, !156, !DIExpression(), !332)
  %9 = shl i32 %6, 15, !dbg !333
  %10 = or i32 %9, %7, !dbg !334
  store i32 %10, ptr %0, align 4, !dbg !335
  %11 = shl i32 %5, 14, !dbg !336
  %12 = shl i32 %4, 15, !dbg !337
  %13 = shl i32 %3, 26, !dbg !338
  %14 = shl i32 %2, 28, !dbg !339
  %15 = or i32 %13, %14, !dbg !340
  %16 = or i32 %15, %12, !dbg !341
  %17 = or i32 %16, %11, !dbg !342
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !343
  store i32 %17, ptr %18, align 4, !dbg !344
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !345
  store i64 %1, ptr %19, align 4, !dbg !332
  ret void, !dbg !346
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @MovieTag_SetBitBltBuf(ptr noundef writeonly captures(none) initializes((0, 16)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !166 {
    #dbg_value(ptr %0, !165, !DIExpression(), !347)
    #dbg_value(i32 %1, !170, !DIExpression(), !347)
    #dbg_value(i32 %2, !171, !DIExpression(), !347)
    #dbg_value(i32 %3, !172, !DIExpression(), !347)
  %5 = zext i32 %3 to i64, !dbg !348
  %6 = shl i64 %5, 56, !dbg !349
  %7 = zext i32 %2 to i64, !dbg !350
  %8 = shl i64 %7, 48, !dbg !351
  %9 = sext i32 %1 to i64, !dbg !352
  %10 = shl nsw i64 %9, 32, !dbg !353
  %11 = or i64 %8, %10, !dbg !354
  %12 = or i64 %11, %6, !dbg !355
    #dbg_value(ptr %0, !175, !DIExpression(), !356)
    #dbg_value(i32 80, !180, !DIExpression(), !356)
    #dbg_value(i64 %12, !181, !DIExpression(), !356)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !358
  store i32 80, ptr %13, align 4, !dbg !359
  store i64 %12, ptr %0, align 4, !dbg !356
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !360
  store i32 0, ptr %14, align 4, !dbg !361
  ret void, !dbg !362
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @MovieTag_SetTrxReg(ptr noundef writeonly captures(none) initializes((0, 16)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !191 {
    #dbg_value(ptr %0, !190, !DIExpression(), !363)
    #dbg_value(i32 %1, !195, !DIExpression(), !363)
    #dbg_value(i32 %2, !196, !DIExpression(), !363)
  %4 = sext i32 %2 to i64, !dbg !364
  %5 = shl nsw i64 %4, 32, !dbg !365
  %6 = zext i32 %1 to i64, !dbg !366
  %7 = or disjoint i64 %5, %6, !dbg !367
    #dbg_value(ptr %0, !175, !DIExpression(), !368)
    #dbg_value(i32 82, !180, !DIExpression(), !368)
    #dbg_value(i64 %7, !181, !DIExpression(), !368)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !370
  store i32 82, ptr %8, align 4, !dbg !371
  store i64 %7, ptr %0, align 4, !dbg !368
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !372
  store i32 0, ptr %9, align 4, !dbg !373
  ret void, !dbg !374
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @MovieTag_SetTrxPos(ptr noundef writeonly captures(none) initializes((0, 16)) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !232 {
    #dbg_value(ptr %0, !231, !DIExpression(), !375)
    #dbg_value(i32 %1, !234, !DIExpression(), !375)
    #dbg_value(i32 %2, !235, !DIExpression(), !375)
    #dbg_value(i32 %3, !236, !DIExpression(), !375)
  %5 = zext i32 %1 to i64, !dbg !376
  %6 = shl i64 %5, 59, !dbg !377
  %7 = zext i32 %3 to i64, !dbg !378
  %8 = shl i64 %7, 48, !dbg !379
  %9 = sext i32 %2 to i64, !dbg !380
  %10 = shl nsw i64 %9, 32, !dbg !381
  %11 = or i64 %10, %6, !dbg !382
  %12 = or i64 %11, %8, !dbg !383
    #dbg_value(ptr %0, !175, !DIExpression(), !384)
    #dbg_value(i32 81, !180, !DIExpression(), !384)
    #dbg_value(i64 %12, !181, !DIExpression(), !384)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !386
  store i32 81, ptr %13, align 4, !dbg !387
  store i64 %12, ptr %0, align 4, !dbg !384
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !388
  store i32 0, ptr %14, align 4, !dbg !389
  ret void, !dbg !390
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @MovieTag_SetTrxDir(ptr noundef writeonly captures(none) initializes((0, 16)) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !251 {
    #dbg_value(ptr %0, !250, !DIExpression(), !391)
    #dbg_value(i32 %1, !255, !DIExpression(), !391)
  %3 = zext i32 %1 to i64, !dbg !392
    #dbg_value(ptr %0, !175, !DIExpression(), !393)
    #dbg_value(i32 83, !180, !DIExpression(), !393)
    #dbg_value(i64 %3, !181, !DIExpression(), !393)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !395
  store i32 83, ptr %4, align 4, !dbg !396
  store i64 %3, ptr %0, align 4, !dbg !393
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !397
  store i32 0, ptr %5, align 4, !dbg !398
  ret void, !dbg !399
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @MovieTag_SetReg(ptr noundef writeonly captures(none) initializes((0, 16)) %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #1 !dbg !176 {
    #dbg_value(ptr %0, !175, !DIExpression(), !400)
    #dbg_value(i32 %1, !180, !DIExpression(), !400)
    #dbg_value(i64 %2, !181, !DIExpression(), !400)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !401
  store i32 %1, ptr %4, align 4, !dbg !402
  store i64 %2, ptr %0, align 4, !dbg !400
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !403
  store i32 0, ptr %5, align 4, !dbg !404
  ret void, !dbg !405
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MovieTag_Send(ptr noundef %0) local_unnamed_addr #2 !dbg !406 {
    #dbg_value(ptr %0, !410, !DIExpression(), !411)
  %2 = ptrtoint ptr %0 to i64, !dbg !412
  %3 = trunc i64 %2 to i32, !dbg !412
  store volatile i32 %3, ptr addrspace(271) inttoptr (i32 268476464 to ptr addrspace(271)), align 16, !dbg !413
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268476448 to ptr addrspace(271)), align 32, !dbg !414
  %4 = tail call ptr @Port_DmaChcr(i32 noundef 2) #7, !dbg !415
  store volatile i32 261, ptr %4, align 4, !dbg !416
  ret void, !dbg !417
}

; Function Attrs: noimplicitfloat
declare !dbg !418 dso_local ptr @Port_DmaChcr(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Movie_Init() local_unnamed_addr #2 !dbg !422 {
  %1 = tail call i32 @sceMpegInit() #7, !dbg !425
  ret void, !dbg !426
}

; Function Attrs: noimplicitfloat
declare !dbg !427 dso_local i32 @sceMpegInit() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Movie_Term() local_unnamed_addr #2 !dbg !430 {
  tail call void @Movie_Close() #6, !dbg !431
  ret void, !dbg !432
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Movie_Close() local_unnamed_addr #2 !dbg !433 {
  %1 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !477
    #dbg_value(ptr addrspace(271) %1, !435, !DIExpression(), !478)
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !479
  br i1 %2, label %37, label %3, !dbg !481

3:                                                ; preds = %0
  tail call void @Adx_Stop(i32 noundef 0) #7, !dbg !482
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !484
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !485
  %6 = tail call i32 @sceMpegReset(ptr noundef %5) #7, !dbg !486
  %7 = tail call i32 @sceMpegDelete(ptr noundef %5) #7, !dbg !487
  %8 = load ptr addrspace(271), ptr addrspace(271) %1, align 8, !dbg !488
  tail call void @ADXF_Close(ptr addrspace(271) noundef %8) #7, !dbg !489
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 208, !dbg !490
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 8, !dbg !490
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !491
  tail call void @Heap_Free(ptr noundef %11) #7, !dbg !492
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 216, !dbg !493
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 8, !dbg !494
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !494
  tail call void @Heap_Free(ptr noundef %14) #7, !dbg !495
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 220, !dbg !496
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !496
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !496
  tail call void @Heap_Free(ptr noundef %17) #7, !dbg !497
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 228, !dbg !498
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !498
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !499
  tail call void @Heap_Free(ptr noundef %20) #7, !dbg !500
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !501
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !501
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !502
  tail call void @Heap_Free(ptr noundef %23) #7, !dbg !503
    #dbg_value(i32 0, !476, !DIExpression(), !478)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 88, !dbg !504
    #dbg_value(ptr addrspace(271) %24, !474, !DIExpression(), !478)
    #dbg_value(i32 0, !476, !DIExpression(), !478)
    #dbg_value(i32 0, !476, !DIExpression(), !478)
    #dbg_value(ptr addrspace(271) %24, !474, !DIExpression(), !478)
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 8, !dbg !505
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !508
  tail call void @Heap_Free(ptr noundef %26) #7, !dbg !509
    #dbg_value(i32 1, !476, !DIExpression(), !478)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 116, !dbg !510
    #dbg_value(ptr addrspace(271) %27, !474, !DIExpression(), !478)
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !505
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !508
  tail call void @Heap_Free(ptr noundef %29) #7, !dbg !509
    #dbg_value(i32 2, !476, !DIExpression(), !478)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 144, !dbg !511
    #dbg_value(ptr addrspace(271) %30, !474, !DIExpression(), !478)
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 8, !dbg !505
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !508
  tail call void @Heap_Free(ptr noundef %32) #7, !dbg !509
    #dbg_value(i32 3, !476, !DIExpression(), !478)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 172, !dbg !512
    #dbg_value(ptr addrspace(271) %33, !474, !DIExpression(), !478)
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !505
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !508
  tail call void @Heap_Free(ptr noundef %35) #7, !dbg !509
    #dbg_value(i32 4, !476, !DIExpression(), !478)
    #dbg_value(ptr addrspace(271) %33, !474, !DIExpression(DW_OP_plus_uconst, 28, DW_OP_stack_value), !478)
  %36 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !513
  tail call void @Heap_Free(ptr noundef %36) #7, !dbg !514
  store ptr addrspace(271) null, ptr @gMovie, align 4, !dbg !515
  br label %37, !dbg !516

37:                                               ; preds = %3, %0
  ret void, !dbg !517
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Movie_Open(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !518 {
    #dbg_value(ptr %0, !523, !DIExpression(), !529)
    #dbg_value(ptr %1, !524, !DIExpression(), !529)
  br label %3, !dbg !530

3:                                                ; preds = %3, %2
  %4 = tail call ptr addrspace(271) @ADXF_Open(ptr noundef %0, ptr noundef null) #7, !dbg !531
    #dbg_value(ptr addrspace(271) %4, !525, !DIExpression(), !529)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !533
  br i1 %5, label %3, label %6, !dbg !534, !llvm.loop !535

6:                                                ; preds = %3
  tail call void @Adx_PlayFilePaused(i32 noundef 0, ptr noundef %1, i32 noundef 64, i32 noundef 0) #7, !dbg !537
  %7 = tail call ptr @Heap_Alloc(i32 noundef 248, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !538
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !539
  store ptr addrspace(271) %8, ptr @gMovie, align 4, !dbg !540
  %9 = tail call ptr @memset(ptr noundef %7, i32 noundef 0, i32 noundef 248) #7, !dbg !541
  %10 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !542
    #dbg_value(ptr addrspace(271) %10, !526, !DIExpression(), !529)
  store ptr addrspace(271) %4, ptr addrspace(271) %10, align 8, !dbg !543
  %11 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gAdxPlayerTbl, i64 16), align 16, !dbg !544
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !545
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 4, !dbg !546
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 212, !dbg !547
  store i32 917504, ptr addrspace(271) %13, align 4, !dbg !548
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 224, !dbg !549
  store i32 86272, ptr addrspace(271) %14, align 8, !dbg !550
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 232, !dbg !551
  store i32 1042432, ptr addrspace(271) %15, align 8, !dbg !552
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 240, !dbg !553
  store i32 196608, ptr addrspace(271) %16, align 8, !dbg !554
  %17 = tail call ptr @Heap_Alloc(i32 noundef 917504, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !555
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !556
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 208, !dbg !557
  store ptr addrspace(271) %18, ptr addrspace(271) %19, align 8, !dbg !558
  %20 = load i32, ptr addrspace(271) %14, align 8, !dbg !559
  %21 = tail call ptr @Heap_Alloc(i32 noundef %20, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !560
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !561
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 216, !dbg !562
  store ptr addrspace(271) %22, ptr addrspace(271) %23, align 8, !dbg !563
  %24 = load i32, ptr addrspace(271) %14, align 8, !dbg !564
  %25 = tail call ptr @Heap_Alloc(i32 noundef %24, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !565
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !566
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 220, !dbg !567
  store ptr addrspace(271) %26, ptr addrspace(271) %27, align 4, !dbg !568
  %28 = load i32, ptr addrspace(271) %15, align 8, !dbg !569
  %29 = tail call ptr @Heap_Alloc(i32 noundef %28, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !570
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !571
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 228, !dbg !572
  store ptr addrspace(271) %30, ptr addrspace(271) %31, align 4, !dbg !573
  %32 = load i32, ptr addrspace(271) %16, align 8, !dbg !574
  %33 = tail call ptr @Heap_Alloc(i32 noundef %32, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !575
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !576
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 236, !dbg !577
  store ptr addrspace(271) %34, ptr addrspace(271) %35, align 4, !dbg !578
    #dbg_value(i32 0, !528, !DIExpression(), !529)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 88, !dbg !579
    #dbg_value(ptr addrspace(271) %36, !527, !DIExpression(), !529)
    #dbg_value(i32 0, !528, !DIExpression(), !529)
    #dbg_value(i32 0, !528, !DIExpression(), !529)
    #dbg_value(ptr addrspace(271) %36, !527, !DIExpression(), !529)
  %37 = tail call ptr @Heap_Alloc(i32 noundef 524288, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !580
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !583
  store ptr addrspace(271) %38, ptr addrspace(271) %36, align 8, !dbg !584
    #dbg_value(i32 1, !528, !DIExpression(), !529)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 116, !dbg !585
    #dbg_value(ptr addrspace(271) %39, !527, !DIExpression(), !529)
  %40 = tail call ptr @Heap_Alloc(i32 noundef 524288, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !586
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !587
  store ptr addrspace(271) %41, ptr addrspace(271) %39, align 4, !dbg !588
    #dbg_value(i32 2, !528, !DIExpression(), !529)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 144, !dbg !589
    #dbg_value(ptr addrspace(271) %42, !527, !DIExpression(), !529)
  %43 = tail call ptr @Heap_Alloc(i32 noundef 524288, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !590
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !591
  store ptr addrspace(271) %44, ptr addrspace(271) %42, align 8, !dbg !592
    #dbg_value(i32 3, !528, !DIExpression(), !529)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 172, !dbg !593
    #dbg_value(ptr addrspace(271) %45, !527, !DIExpression(), !529)
  %46 = tail call ptr @Heap_Alloc(i32 noundef 524288, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !594
  %47 = addrspacecast ptr %46 to ptr addrspace(271), !dbg !595
  store ptr addrspace(271) %47, ptr addrspace(271) %45, align 4, !dbg !596
    #dbg_value(i32 4, !528, !DIExpression(), !529)
    #dbg_value(ptr addrspace(271) %45, !527, !DIExpression(DW_OP_plus_uconst, 28, DW_OP_stack_value), !529)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !597
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !598
  %50 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !599
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !600
  %52 = load i32, ptr addrspace(271) %15, align 8, !dbg !601
  %53 = tail call i32 @sceMpegCreate(ptr noundef %49, ptr noundef %51, i32 noundef %52) #7, !dbg !602
  %54 = tail call ptr @sceMpegAddStrCallback(ptr noundef %49, i32 noundef 0, i32 noundef 0, ptr addrspace(271) noundef addrspacecast (ptr @Movie_CbVideoData to ptr addrspace(271)), ptr noundef null) #7, !dbg !603
  %55 = tail call ptr @sceMpegAddCallback(ptr noundef %49, i32 noundef 1, ptr addrspace(271) noundef addrspacecast (ptr @Movie_CbNoData to ptr addrspace(271)), ptr noundef null) #7, !dbg !604
  %56 = tail call ptr @sceMpegAddCallback(ptr noundef %49, i32 noundef 4, ptr addrspace(271) noundef addrspacecast (ptr @Movie_CbBackground to ptr addrspace(271)), ptr noundef null) #7, !dbg !605
  %57 = tail call ptr @sceMpegAddCallback(ptr noundef %49, i32 noundef 0, ptr addrspace(271) noundef addrspacecast (ptr @Movie_CbError to ptr addrspace(271)), ptr noundef null) #7, !dbg !606
  %58 = load ptr addrspace(271), ptr addrspace(271) %23, align 8, !dbg !607
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !607
  %60 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !608
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !609
    #dbg_value(ptr %59, !80, !DIExpression(), !610)
    #dbg_value(ptr %61, !81, !DIExpression(), !610)
    #dbg_value(i32 0, !82, !DIExpression(), !610)
    #dbg_value(i32 0, !83, !DIExpression(), !610)
    #dbg_value(i32 512, !84, !DIExpression(), !610)
    #dbg_value(i32 448, !85, !DIExpression(), !610)
    #dbg_value(ptr %59, !93, !DIExpression(), !612)
    #dbg_value(ptr %61, !94, !DIExpression(), !612)
    #dbg_value(i32 1024, !95, !DIExpression(), !612)
    #dbg_value(i32 0, !96, !DIExpression(), !612)
    #dbg_value(i32 0, !97, !DIExpression(), !612)
    #dbg_value(i32 512, !98, !DIExpression(), !612)
    #dbg_value(i32 448, !99, !DIExpression(), !612)
    #dbg_value(ptr addrspace(271) %58, !100, !DIExpression(), !612)
    #dbg_value(i32 32, !120, !DIExpression(), !612)
    #dbg_value(i32 448, !121, !DIExpression(DW_OP_constu, 4, DW_OP_shra, DW_OP_stack_value), !612)
    #dbg_value(ptr %59, !128, !DIExpression(), !614)
    #dbg_value(i32 0, !134, !DIExpression(), !614)
    #dbg_value(i32 0, !135, !DIExpression(), !614)
    #dbg_value(i32 0, !136, !DIExpression(), !614)
    #dbg_value(i32 1, !137, !DIExpression(), !614)
    #dbg_value(i32 0, !138, !DIExpression(), !614)
    #dbg_value(i32 3, !139, !DIExpression(), !614)
  store i64 268435459, ptr %59, align 8, !dbg !616
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 16, !dbg !617
    #dbg_value(ptr addrspace(271) %62, !100, !DIExpression(), !612)
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !618
    #dbg_value(ptr %63, !145, !DIExpression(), !619)
    #dbg_value(i64 14, !150, !DIExpression(), !619)
    #dbg_value(i32 1, !151, !DIExpression(), !619)
    #dbg_value(i32 0, !152, !DIExpression(), !619)
    #dbg_value(i32 0, !153, !DIExpression(), !619)
    #dbg_value(i32 0, !154, !DIExpression(), !619)
    #dbg_value(i32 0, !155, !DIExpression(), !619)
    #dbg_value(i32 2, !156, !DIExpression(), !619)
  store i32 2, ptr %63, align 8, !dbg !621
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 4, !dbg !622
  store i32 268435456, ptr %64, align 4, !dbg !623
  %65 = getelementptr inbounds nuw i8, ptr %63, i64 8, !dbg !624
  store i64 14, ptr %65, align 8, !dbg !619
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 32, !dbg !625
    #dbg_value(ptr addrspace(271) %66, !100, !DIExpression(), !612)
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !626
    #dbg_value(ptr %67, !165, !DIExpression(), !627)
    #dbg_value(i32 0, !170, !DIExpression(), !627)
    #dbg_value(i32 8, !171, !DIExpression(), !627)
    #dbg_value(i32 0, !172, !DIExpression(), !627)
    #dbg_value(ptr %67, !175, !DIExpression(), !629)
    #dbg_value(i32 80, !180, !DIExpression(), !629)
    #dbg_value(i64 2251799813685248, !181, !DIExpression(), !629)
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 8, !dbg !631
  store i32 80, ptr %68, align 8, !dbg !632
  store i64 2251799813685248, ptr %67, align 8, !dbg !629
  %69 = getelementptr inbounds nuw i8, ptr %67, i64 12, !dbg !633
  store i32 0, ptr %69, align 4, !dbg !634
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 48, !dbg !635
    #dbg_value(ptr addrspace(271) %70, !100, !DIExpression(), !612)
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !636
    #dbg_value(ptr %71, !190, !DIExpression(), !637)
    #dbg_value(i32 16, !195, !DIExpression(), !637)
    #dbg_value(i32 16, !196, !DIExpression(), !637)
    #dbg_value(ptr %71, !175, !DIExpression(), !639)
    #dbg_value(i32 82, !180, !DIExpression(), !639)
    #dbg_value(i64 68719476752, !181, !DIExpression(), !639)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 8, !dbg !641
  store i32 82, ptr %72, align 8, !dbg !642
  store i64 68719476752, ptr %71, align 8, !dbg !639
  %73 = getelementptr inbounds nuw i8, ptr %71, i64 12, !dbg !643
  store i32 0, ptr %73, align 4, !dbg !644
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 64, !dbg !645
    #dbg_value(ptr addrspace(271) %74, !100, !DIExpression(), !612)
    #dbg_value(i32 0, !122, !DIExpression(), !612)
    #dbg_value(i32 28, !121, !DIExpression(), !612)
  br label %75, !dbg !646

75:                                               ; preds = %114, %6
  %76 = phi i64 [ 0, %6 ], [ %142, %114 ]
  %77 = phi ptr [ %61, %6 ], [ %141, %114 ]
  %78 = phi ptr addrspace(271) [ %74, %6 ], [ %140, %114 ]
    #dbg_value(i64 %76, !122, !DIExpression(), !612)
    #dbg_value(ptr %77, !94, !DIExpression(), !612)
    #dbg_value(i32 0, !123, !DIExpression(), !612)
    #dbg_value(ptr addrspace(271) %78, !100, !DIExpression(), !612)
  %79 = icmp eq i64 %76, 31
  %80 = shl i64 %76, 36
  br label %81, !dbg !647

81:                                               ; preds = %81, %75
  %82 = phi i64 [ 0, %75 ], [ %112, %81 ]
  %83 = phi ptr [ %77, %75 ], [ %111, %81 ]
  %84 = phi ptr addrspace(271) [ %78, %75 ], [ %110, %81 ]
    #dbg_value(ptr %83, !94, !DIExpression(), !612)
    #dbg_value(i64 %82, !123, !DIExpression(), !612)
    #dbg_value(ptr addrspace(271) %84, !100, !DIExpression(), !612)
    #dbg_value(i1 false, !124, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !612)
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !648
    #dbg_value(ptr %85, !128, !DIExpression(), !649)
    #dbg_value(i32 0, !134, !DIExpression(), !649)
    #dbg_value(i32 0, !135, !DIExpression(), !649)
    #dbg_value(i32 0, !136, !DIExpression(), !649)
    #dbg_value(i32 1, !137, !DIExpression(), !649)
    #dbg_value(i32 0, !138, !DIExpression(), !649)
    #dbg_value(i32 4, !139, !DIExpression(), !649)
  store i64 268435460, ptr %85, align 8, !dbg !651
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 16, !dbg !652
    #dbg_value(ptr addrspace(271) %86, !100, !DIExpression(), !612)
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !653
    #dbg_value(ptr %87, !145, !DIExpression(), !654)
    #dbg_value(i64 14, !150, !DIExpression(), !654)
    #dbg_value(i32 1, !151, !DIExpression(), !654)
    #dbg_value(i32 0, !152, !DIExpression(), !654)
    #dbg_value(i32 0, !153, !DIExpression(), !654)
    #dbg_value(i32 0, !154, !DIExpression(), !654)
    #dbg_value(i32 0, !155, !DIExpression(), !654)
    #dbg_value(i32 2, !156, !DIExpression(), !654)
  store i32 2, ptr %87, align 8, !dbg !656
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 4, !dbg !657
  store i32 268435456, ptr %88, align 4, !dbg !658
  %89 = getelementptr inbounds nuw i8, ptr %87, i64 8, !dbg !659
  store i64 14, ptr %89, align 8, !dbg !654
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 32, !dbg !660
    #dbg_value(ptr addrspace(271) %90, !100, !DIExpression(), !612)
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !661
    #dbg_value(ptr %91, !231, !DIExpression(), !662)
    #dbg_value(i32 0, !234, !DIExpression(), !662)
    #dbg_value(!DIArgList(i64 %76, i32 0), !235, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !662)
    #dbg_value(!DIArgList(i64 %82, i32 0), !236, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !662)
  %92 = shl i64 %82, 52, !dbg !664
  %93 = or i64 %92, %80, !dbg !665
    #dbg_value(ptr %91, !175, !DIExpression(), !666)
    #dbg_value(i32 81, !180, !DIExpression(), !666)
    #dbg_value(i64 %93, !181, !DIExpression(), !666)
  %94 = getelementptr inbounds nuw i8, ptr %91, i64 8, !dbg !668
  store i32 81, ptr %94, align 8, !dbg !669
  store i64 %93, ptr %91, align 8, !dbg !666
  %95 = getelementptr inbounds nuw i8, ptr %91, i64 12, !dbg !670
  store i32 0, ptr %95, align 4, !dbg !671
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 48, !dbg !672
    #dbg_value(ptr addrspace(271) %96, !100, !DIExpression(), !612)
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !673
    #dbg_value(ptr %97, !250, !DIExpression(), !674)
    #dbg_value(i32 0, !255, !DIExpression(), !674)
    #dbg_value(ptr %97, !175, !DIExpression(), !676)
    #dbg_value(i32 83, !180, !DIExpression(), !676)
    #dbg_value(i64 0, !181, !DIExpression(), !676)
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 8, !dbg !678
  store i32 83, ptr %98, align 8, !dbg !679
  store i64 0, ptr %97, align 8, !dbg !676
  %99 = getelementptr inbounds nuw i8, ptr %97, i64 12, !dbg !680
  store i32 0, ptr %99, align 4, !dbg !681
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 64, !dbg !682
    #dbg_value(ptr addrspace(271) %100, !100, !DIExpression(), !612)
  %101 = addrspacecast ptr addrspace(271) %100 to ptr, !dbg !683
    #dbg_value(ptr %101, !145, !DIExpression(), !684)
    #dbg_value(i64 0, !150, !DIExpression(), !684)
    #dbg_value(i32 0, !151, !DIExpression(), !684)
    #dbg_value(i32 2, !152, !DIExpression(), !684)
    #dbg_value(i32 0, !153, !DIExpression(), !684)
    #dbg_value(i32 0, !154, !DIExpression(), !684)
    #dbg_value(i1 false, !155, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !684)
    #dbg_value(i32 64, !156, !DIExpression(), !684)
  store i32 64, ptr %101, align 8, !dbg !686
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 4, !dbg !687
  store i32 134217728, ptr %102, align 4, !dbg !688
  %103 = getelementptr inbounds nuw i8, ptr %101, i64 8, !dbg !689
  store i64 0, ptr %103, align 8, !dbg !684
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 80, !dbg !690
    #dbg_value(ptr addrspace(271) %104, !100, !DIExpression(), !612)
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !691
  %106 = ptrtoint ptr %83 to i64, !dbg !692
    #dbg_value(ptr %105, !128, !DIExpression(), !693)
    #dbg_value(i32 0, !134, !DIExpression(), !693)
    #dbg_value(i64 %106, !135, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !693)
    #dbg_value(i32 0, !136, !DIExpression(), !693)
    #dbg_value(i32 3, !137, !DIExpression(), !693)
    #dbg_value(i32 0, !138, !DIExpression(), !693)
    #dbg_value(i32 64, !139, !DIExpression(), !693)
  %107 = shl i64 %106, 32, !dbg !695
  %108 = and i64 %107, -68719476736, !dbg !696
  %109 = or disjoint i64 %108, 805306432, !dbg !697
  store i64 %109, ptr %105, align 8, !dbg !698
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 96, !dbg !699
    #dbg_value(ptr addrspace(271) %110, !100, !DIExpression(), !612)
  %111 = getelementptr inbounds nuw i8, ptr %83, i64 1024, !dbg !700
    #dbg_value(ptr %111, !94, !DIExpression(), !612)
  %112 = add nuw nsw i64 %82, 1, !dbg !701
    #dbg_value(i64 %112, !123, !DIExpression(), !612)
  %113 = icmp eq i64 %112, 27, !dbg !702
  br i1 %113, label %114, label %81, !dbg !703, !llvm.loop !704

114:                                              ; preds = %81
    #dbg_value(ptr %111, !94, !DIExpression(), !612)
    #dbg_value(i64 27, !123, !DIExpression(), !612)
    #dbg_value(ptr addrspace(271) %110, !100, !DIExpression(), !612)
    #dbg_value(i1 %79, !124, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !612)
  %115 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !648
    #dbg_value(ptr %115, !128, !DIExpression(), !649)
    #dbg_value(i32 0, !134, !DIExpression(), !649)
    #dbg_value(i32 0, !135, !DIExpression(), !649)
    #dbg_value(i32 0, !136, !DIExpression(), !649)
    #dbg_value(i32 1, !137, !DIExpression(), !649)
    #dbg_value(i32 0, !138, !DIExpression(), !649)
    #dbg_value(i32 4, !139, !DIExpression(), !649)
  store i64 268435460, ptr %115, align 8, !dbg !708
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 112, !dbg !709
    #dbg_value(ptr addrspace(271) %116, !100, !DIExpression(), !612)
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !653
    #dbg_value(ptr %117, !145, !DIExpression(), !654)
    #dbg_value(i64 14, !150, !DIExpression(), !654)
    #dbg_value(i32 1, !151, !DIExpression(), !654)
    #dbg_value(i32 0, !152, !DIExpression(), !654)
    #dbg_value(i32 0, !153, !DIExpression(), !654)
    #dbg_value(i32 0, !154, !DIExpression(), !654)
    #dbg_value(i32 0, !155, !DIExpression(), !654)
    #dbg_value(i32 2, !156, !DIExpression(), !654)
  store i32 2, ptr %117, align 4, !dbg !710
  %118 = getelementptr inbounds nuw i8, ptr %117, i64 4, !dbg !657
  store i32 268435456, ptr %118, align 4, !dbg !711
  %119 = getelementptr inbounds nuw i8, ptr %117, i64 8, !dbg !659
  store i64 14, ptr %119, align 4, !dbg !654
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 128, !dbg !712
    #dbg_value(ptr addrspace(271) %120, !100, !DIExpression(), !612)
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !661
    #dbg_value(ptr %121, !231, !DIExpression(), !662)
    #dbg_value(i32 0, !234, !DIExpression(), !662)
    #dbg_value(!DIArgList(i64 %76, i32 0), !235, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !662)
    #dbg_value(!DIArgList(i64 27, i32 0), !236, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !662)
  %122 = or i64 %80, 121597189939003392, !dbg !665
    #dbg_value(ptr %121, !175, !DIExpression(), !666)
    #dbg_value(i32 81, !180, !DIExpression(), !666)
    #dbg_value(i64 %122, !181, !DIExpression(), !666)
  %123 = getelementptr inbounds nuw i8, ptr %121, i64 8, !dbg !668
  store i32 81, ptr %123, align 4, !dbg !713
  store i64 %122, ptr %121, align 4, !dbg !666
  %124 = getelementptr inbounds nuw i8, ptr %121, i64 12, !dbg !670
  store i32 0, ptr %124, align 4, !dbg !714
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 144, !dbg !715
    #dbg_value(ptr addrspace(271) %125, !100, !DIExpression(), !612)
  %126 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !673
    #dbg_value(ptr %126, !250, !DIExpression(), !674)
    #dbg_value(i32 0, !255, !DIExpression(), !674)
    #dbg_value(ptr %126, !175, !DIExpression(), !676)
    #dbg_value(i32 83, !180, !DIExpression(), !676)
    #dbg_value(i64 0, !181, !DIExpression(), !676)
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 8, !dbg !678
  store i32 83, ptr %127, align 4, !dbg !716
  store i64 0, ptr %126, align 4, !dbg !676
  %128 = getelementptr inbounds nuw i8, ptr %126, i64 12, !dbg !680
  store i32 0, ptr %128, align 4, !dbg !717
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 160, !dbg !718
    #dbg_value(ptr addrspace(271) %129, !100, !DIExpression(), !612)
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !683
    #dbg_value(ptr %130, !145, !DIExpression(), !684)
    #dbg_value(i64 0, !150, !DIExpression(), !684)
    #dbg_value(i32 0, !151, !DIExpression(), !684)
    #dbg_value(i32 2, !152, !DIExpression(), !684)
    #dbg_value(i32 0, !153, !DIExpression(), !684)
    #dbg_value(i32 0, !154, !DIExpression(), !684)
    #dbg_value(i1 %79, !155, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !684)
    #dbg_value(i32 64, !156, !DIExpression(), !684)
  %131 = select i1 %79, i32 32832, i32 64, !dbg !719
  store i32 %131, ptr %130, align 4, !dbg !720
  %132 = getelementptr inbounds nuw i8, ptr %130, i64 4, !dbg !687
  store i32 134217728, ptr %132, align 4, !dbg !721
  %133 = getelementptr inbounds nuw i8, ptr %130, i64 8, !dbg !689
  store i64 0, ptr %133, align 4, !dbg !684
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 176, !dbg !722
    #dbg_value(ptr addrspace(271) %134, !100, !DIExpression(), !612)
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !691
  %136 = ptrtoint ptr %111 to i64, !dbg !692
    #dbg_value(ptr %135, !128, !DIExpression(), !693)
    #dbg_value(i32 0, !134, !DIExpression(), !693)
    #dbg_value(i64 %136, !135, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !693)
    #dbg_value(i32 0, !136, !DIExpression(), !693)
    #dbg_value(i32 3, !137, !DIExpression(), !693)
    #dbg_value(i32 0, !138, !DIExpression(), !693)
    #dbg_value(i32 64, !139, !DIExpression(), !693)
  %137 = shl i64 %136, 32, !dbg !695
  %138 = and i64 %137, -68719476736, !dbg !696
  %139 = or disjoint i64 %138, 805306432, !dbg !723
  store i64 %139, ptr %135, align 8, !dbg !724
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 192, !dbg !725
    #dbg_value(ptr addrspace(271) %140, !100, !DIExpression(), !612)
  %141 = getelementptr inbounds nuw i8, ptr %83, i64 2048, !dbg !726
    #dbg_value(ptr %141, !94, !DIExpression(), !612)
    #dbg_value(i64 28, !123, !DIExpression(), !612)
  %142 = add nuw nsw i64 %76, 1, !dbg !727
    #dbg_value(ptr %141, !94, !DIExpression(), !612)
    #dbg_value(i64 %142, !122, !DIExpression(), !612)
    #dbg_value(ptr addrspace(271) %140, !100, !DIExpression(), !612)
  %143 = icmp eq i64 %142, 32, !dbg !728
  br i1 %143, label %144, label %75, !dbg !729, !llvm.loop !730

144:                                              ; preds = %114
  %145 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !733
    #dbg_value(ptr %145, !128, !DIExpression(), !734)
    #dbg_value(i32 0, !134, !DIExpression(), !734)
    #dbg_value(i32 0, !135, !DIExpression(), !734)
    #dbg_value(i32 0, !136, !DIExpression(), !734)
    #dbg_value(i32 7, !137, !DIExpression(), !734)
    #dbg_value(i32 0, !138, !DIExpression(), !734)
    #dbg_value(i32 0, !139, !DIExpression(), !734)
  store i64 1879048192, ptr %145, align 8, !dbg !736
    #dbg_value(ptr addrspace(271) %140, !100, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !612)
  %146 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !737
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !737
  %148 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !738
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !739
    #dbg_value(ptr %147, !80, !DIExpression(), !740)
    #dbg_value(ptr %149, !81, !DIExpression(), !740)
    #dbg_value(i32 0, !82, !DIExpression(), !740)
    #dbg_value(i32 448, !83, !DIExpression(), !740)
    #dbg_value(i32 512, !84, !DIExpression(), !740)
    #dbg_value(i32 448, !85, !DIExpression(), !740)
    #dbg_value(ptr %147, !93, !DIExpression(), !742)
    #dbg_value(ptr %149, !94, !DIExpression(), !742)
    #dbg_value(i32 1024, !95, !DIExpression(), !742)
    #dbg_value(i32 0, !96, !DIExpression(), !742)
    #dbg_value(i32 448, !97, !DIExpression(), !742)
    #dbg_value(i32 512, !98, !DIExpression(), !742)
    #dbg_value(i32 448, !99, !DIExpression(), !742)
    #dbg_value(ptr addrspace(271) %146, !100, !DIExpression(), !742)
    #dbg_value(i32 32, !120, !DIExpression(), !742)
    #dbg_value(i32 448, !121, !DIExpression(DW_OP_constu, 4, DW_OP_shra, DW_OP_stack_value), !742)
    #dbg_value(ptr %147, !128, !DIExpression(), !744)
    #dbg_value(i32 0, !134, !DIExpression(), !744)
    #dbg_value(i32 0, !135, !DIExpression(), !744)
    #dbg_value(i32 0, !136, !DIExpression(), !744)
    #dbg_value(i32 1, !137, !DIExpression(), !744)
    #dbg_value(i32 0, !138, !DIExpression(), !744)
    #dbg_value(i32 3, !139, !DIExpression(), !744)
  store i64 268435459, ptr %147, align 8, !dbg !746
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !747
    #dbg_value(ptr addrspace(271) %150, !100, !DIExpression(), !742)
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !748
    #dbg_value(ptr %151, !145, !DIExpression(), !749)
    #dbg_value(i64 14, !150, !DIExpression(), !749)
    #dbg_value(i32 1, !151, !DIExpression(), !749)
    #dbg_value(i32 0, !152, !DIExpression(), !749)
    #dbg_value(i32 0, !153, !DIExpression(), !749)
    #dbg_value(i32 0, !154, !DIExpression(), !749)
    #dbg_value(i32 0, !155, !DIExpression(), !749)
    #dbg_value(i32 2, !156, !DIExpression(), !749)
  store i32 2, ptr %151, align 8, !dbg !751
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 4, !dbg !752
  store i32 268435456, ptr %152, align 4, !dbg !753
  %153 = getelementptr inbounds nuw i8, ptr %151, i64 8, !dbg !754
  store i64 14, ptr %153, align 8, !dbg !749
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 32, !dbg !755
    #dbg_value(ptr addrspace(271) %154, !100, !DIExpression(), !742)
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !756
    #dbg_value(ptr %155, !165, !DIExpression(), !757)
    #dbg_value(i32 0, !170, !DIExpression(), !757)
    #dbg_value(i32 8, !171, !DIExpression(), !757)
    #dbg_value(i32 0, !172, !DIExpression(), !757)
    #dbg_value(ptr %155, !175, !DIExpression(), !759)
    #dbg_value(i32 80, !180, !DIExpression(), !759)
    #dbg_value(i64 2251799813685248, !181, !DIExpression(), !759)
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 8, !dbg !761
  store i32 80, ptr %156, align 8, !dbg !762
  store i64 2251799813685248, ptr %155, align 8, !dbg !759
  %157 = getelementptr inbounds nuw i8, ptr %155, i64 12, !dbg !763
  store i32 0, ptr %157, align 4, !dbg !764
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 48, !dbg !765
    #dbg_value(ptr addrspace(271) %158, !100, !DIExpression(), !742)
  %159 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !766
    #dbg_value(ptr %159, !190, !DIExpression(), !767)
    #dbg_value(i32 16, !195, !DIExpression(), !767)
    #dbg_value(i32 16, !196, !DIExpression(), !767)
    #dbg_value(ptr %159, !175, !DIExpression(), !769)
    #dbg_value(i32 82, !180, !DIExpression(), !769)
    #dbg_value(i64 68719476752, !181, !DIExpression(), !769)
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 8, !dbg !771
  store i32 82, ptr %160, align 8, !dbg !772
  store i64 68719476752, ptr %159, align 8, !dbg !769
  %161 = getelementptr inbounds nuw i8, ptr %159, i64 12, !dbg !773
  store i32 0, ptr %161, align 4, !dbg !774
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 64, !dbg !775
    #dbg_value(ptr addrspace(271) %162, !100, !DIExpression(), !742)
    #dbg_value(i32 0, !122, !DIExpression(), !742)
    #dbg_value(i32 28, !121, !DIExpression(), !742)
  br label %163, !dbg !776

163:                                              ; preds = %203, %144
  %164 = phi i64 [ 0, %144 ], [ %231, %203 ]
  %165 = phi ptr [ %149, %144 ], [ %230, %203 ]
  %166 = phi ptr addrspace(271) [ %162, %144 ], [ %229, %203 ]
    #dbg_value(i64 %164, !122, !DIExpression(), !742)
    #dbg_value(ptr %165, !94, !DIExpression(), !742)
    #dbg_value(i32 0, !123, !DIExpression(), !742)
    #dbg_value(ptr addrspace(271) %166, !100, !DIExpression(), !742)
  %167 = icmp eq i64 %164, 31
  %168 = shl i64 %164, 36
  br label %169, !dbg !777

169:                                              ; preds = %169, %163
  %170 = phi i64 [ 0, %163 ], [ %201, %169 ]
  %171 = phi ptr [ %165, %163 ], [ %200, %169 ]
  %172 = phi ptr addrspace(271) [ %166, %163 ], [ %199, %169 ]
    #dbg_value(ptr %171, !94, !DIExpression(), !742)
    #dbg_value(i64 %170, !123, !DIExpression(), !742)
    #dbg_value(ptr addrspace(271) %172, !100, !DIExpression(), !742)
    #dbg_value(i1 false, !124, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !742)
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !778
    #dbg_value(ptr %173, !128, !DIExpression(), !779)
    #dbg_value(i32 0, !134, !DIExpression(), !779)
    #dbg_value(i32 0, !135, !DIExpression(), !779)
    #dbg_value(i32 0, !136, !DIExpression(), !779)
    #dbg_value(i32 1, !137, !DIExpression(), !779)
    #dbg_value(i32 0, !138, !DIExpression(), !779)
    #dbg_value(i32 4, !139, !DIExpression(), !779)
  store i64 268435460, ptr %173, align 8, !dbg !781
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 16, !dbg !782
    #dbg_value(ptr addrspace(271) %174, !100, !DIExpression(), !742)
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !783
    #dbg_value(ptr %175, !145, !DIExpression(), !784)
    #dbg_value(i64 14, !150, !DIExpression(), !784)
    #dbg_value(i32 1, !151, !DIExpression(), !784)
    #dbg_value(i32 0, !152, !DIExpression(), !784)
    #dbg_value(i32 0, !153, !DIExpression(), !784)
    #dbg_value(i32 0, !154, !DIExpression(), !784)
    #dbg_value(i32 0, !155, !DIExpression(), !784)
    #dbg_value(i32 2, !156, !DIExpression(), !784)
  store i32 2, ptr %175, align 8, !dbg !786
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 4, !dbg !787
  store i32 268435456, ptr %176, align 4, !dbg !788
  %177 = getelementptr inbounds nuw i8, ptr %175, i64 8, !dbg !789
  store i64 14, ptr %177, align 8, !dbg !784
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 32, !dbg !790
    #dbg_value(ptr addrspace(271) %178, !100, !DIExpression(), !742)
  %179 = addrspacecast ptr addrspace(271) %178 to ptr, !dbg !791
    #dbg_value(ptr %179, !231, !DIExpression(), !792)
    #dbg_value(i32 0, !234, !DIExpression(), !792)
    #dbg_value(!DIArgList(i64 %164, i32 0), !235, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !792)
    #dbg_value(!DIArgList(i64 %170, i32 448), !236, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !792)
  %180 = shl i64 %170, 52, !dbg !794
  %181 = add nuw nsw i64 %180, 126100789566373888, !dbg !795
  %182 = or i64 %181, %168, !dbg !796
    #dbg_value(ptr %179, !175, !DIExpression(), !797)
    #dbg_value(i32 81, !180, !DIExpression(), !797)
    #dbg_value(i64 %182, !181, !DIExpression(), !797)
  %183 = getelementptr inbounds nuw i8, ptr %179, i64 8, !dbg !799
  store i32 81, ptr %183, align 8, !dbg !800
  store i64 %182, ptr %179, align 8, !dbg !797
  %184 = getelementptr inbounds nuw i8, ptr %179, i64 12, !dbg !801
  store i32 0, ptr %184, align 4, !dbg !802
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 48, !dbg !803
    #dbg_value(ptr addrspace(271) %185, !100, !DIExpression(), !742)
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !804
    #dbg_value(ptr %186, !250, !DIExpression(), !805)
    #dbg_value(i32 0, !255, !DIExpression(), !805)
    #dbg_value(ptr %186, !175, !DIExpression(), !807)
    #dbg_value(i32 83, !180, !DIExpression(), !807)
    #dbg_value(i64 0, !181, !DIExpression(), !807)
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 8, !dbg !809
  store i32 83, ptr %187, align 8, !dbg !810
  store i64 0, ptr %186, align 8, !dbg !807
  %188 = getelementptr inbounds nuw i8, ptr %186, i64 12, !dbg !811
  store i32 0, ptr %188, align 4, !dbg !812
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 64, !dbg !813
    #dbg_value(ptr addrspace(271) %189, !100, !DIExpression(), !742)
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !814
    #dbg_value(ptr %190, !145, !DIExpression(), !815)
    #dbg_value(i64 0, !150, !DIExpression(), !815)
    #dbg_value(i32 0, !151, !DIExpression(), !815)
    #dbg_value(i32 2, !152, !DIExpression(), !815)
    #dbg_value(i32 0, !153, !DIExpression(), !815)
    #dbg_value(i32 0, !154, !DIExpression(), !815)
    #dbg_value(i1 false, !155, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !815)
    #dbg_value(i32 64, !156, !DIExpression(), !815)
  store i32 64, ptr %190, align 8, !dbg !817
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 4, !dbg !818
  store i32 134217728, ptr %191, align 4, !dbg !819
  %192 = getelementptr inbounds nuw i8, ptr %190, i64 8, !dbg !820
  store i64 0, ptr %192, align 8, !dbg !815
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 80, !dbg !821
    #dbg_value(ptr addrspace(271) %193, !100, !DIExpression(), !742)
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !822
  %195 = ptrtoint ptr %171 to i64, !dbg !823
    #dbg_value(ptr %194, !128, !DIExpression(), !824)
    #dbg_value(i32 0, !134, !DIExpression(), !824)
    #dbg_value(i64 %195, !135, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !824)
    #dbg_value(i32 0, !136, !DIExpression(), !824)
    #dbg_value(i32 3, !137, !DIExpression(), !824)
    #dbg_value(i32 0, !138, !DIExpression(), !824)
    #dbg_value(i32 64, !139, !DIExpression(), !824)
  %196 = shl i64 %195, 32, !dbg !826
  %197 = and i64 %196, -68719476736, !dbg !827
  %198 = or disjoint i64 %197, 805306432, !dbg !828
  store i64 %198, ptr %194, align 8, !dbg !829
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 96, !dbg !830
    #dbg_value(ptr addrspace(271) %199, !100, !DIExpression(), !742)
  %200 = getelementptr inbounds nuw i8, ptr %171, i64 1024, !dbg !831
    #dbg_value(ptr %200, !94, !DIExpression(), !742)
  %201 = add nuw nsw i64 %170, 1, !dbg !832
    #dbg_value(i64 %201, !123, !DIExpression(), !742)
  %202 = icmp eq i64 %201, 27, !dbg !833
  br i1 %202, label %203, label %169, !dbg !834, !llvm.loop !835

203:                                              ; preds = %169
    #dbg_value(ptr %200, !94, !DIExpression(), !742)
    #dbg_value(i64 27, !123, !DIExpression(), !742)
    #dbg_value(ptr addrspace(271) %199, !100, !DIExpression(), !742)
    #dbg_value(i1 %167, !124, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !742)
  %204 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !778
    #dbg_value(ptr %204, !128, !DIExpression(), !779)
    #dbg_value(i32 0, !134, !DIExpression(), !779)
    #dbg_value(i32 0, !135, !DIExpression(), !779)
    #dbg_value(i32 0, !136, !DIExpression(), !779)
    #dbg_value(i32 1, !137, !DIExpression(), !779)
    #dbg_value(i32 0, !138, !DIExpression(), !779)
    #dbg_value(i32 4, !139, !DIExpression(), !779)
  store i64 268435460, ptr %204, align 8, !dbg !838
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 112, !dbg !839
    #dbg_value(ptr addrspace(271) %205, !100, !DIExpression(), !742)
  %206 = addrspacecast ptr addrspace(271) %205 to ptr, !dbg !783
    #dbg_value(ptr %206, !145, !DIExpression(), !784)
    #dbg_value(i64 14, !150, !DIExpression(), !784)
    #dbg_value(i32 1, !151, !DIExpression(), !784)
    #dbg_value(i32 0, !152, !DIExpression(), !784)
    #dbg_value(i32 0, !153, !DIExpression(), !784)
    #dbg_value(i32 0, !154, !DIExpression(), !784)
    #dbg_value(i32 0, !155, !DIExpression(), !784)
    #dbg_value(i32 2, !156, !DIExpression(), !784)
  store i32 2, ptr %206, align 4, !dbg !840
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 4, !dbg !787
  store i32 268435456, ptr %207, align 4, !dbg !841
  %208 = getelementptr inbounds nuw i8, ptr %206, i64 8, !dbg !789
  store i64 14, ptr %208, align 4, !dbg !784
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 128, !dbg !842
    #dbg_value(ptr addrspace(271) %209, !100, !DIExpression(), !742)
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !791
    #dbg_value(ptr %210, !231, !DIExpression(), !792)
    #dbg_value(i32 0, !234, !DIExpression(), !792)
    #dbg_value(!DIArgList(i64 %164, i32 0), !235, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !792)
    #dbg_value(!DIArgList(i64 27, i32 448), !236, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_constu, 4, DW_OP_shl, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_plus, DW_OP_stack_value), !792)
  %211 = or i64 %168, 247697979505377280, !dbg !796
    #dbg_value(ptr %210, !175, !DIExpression(), !797)
    #dbg_value(i32 81, !180, !DIExpression(), !797)
    #dbg_value(i64 %211, !181, !DIExpression(), !797)
  %212 = getelementptr inbounds nuw i8, ptr %210, i64 8, !dbg !799
  store i32 81, ptr %212, align 4, !dbg !843
  store i64 %211, ptr %210, align 4, !dbg !797
  %213 = getelementptr inbounds nuw i8, ptr %210, i64 12, !dbg !801
  store i32 0, ptr %213, align 4, !dbg !844
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 144, !dbg !845
    #dbg_value(ptr addrspace(271) %214, !100, !DIExpression(), !742)
  %215 = addrspacecast ptr addrspace(271) %214 to ptr, !dbg !804
    #dbg_value(ptr %215, !250, !DIExpression(), !805)
    #dbg_value(i32 0, !255, !DIExpression(), !805)
    #dbg_value(ptr %215, !175, !DIExpression(), !807)
    #dbg_value(i32 83, !180, !DIExpression(), !807)
    #dbg_value(i64 0, !181, !DIExpression(), !807)
  %216 = getelementptr inbounds nuw i8, ptr %215, i64 8, !dbg !809
  store i32 83, ptr %216, align 4, !dbg !846
  store i64 0, ptr %215, align 4, !dbg !807
  %217 = getelementptr inbounds nuw i8, ptr %215, i64 12, !dbg !811
  store i32 0, ptr %217, align 4, !dbg !847
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 160, !dbg !848
    #dbg_value(ptr addrspace(271) %218, !100, !DIExpression(), !742)
  %219 = addrspacecast ptr addrspace(271) %218 to ptr, !dbg !814
    #dbg_value(ptr %219, !145, !DIExpression(), !815)
    #dbg_value(i64 0, !150, !DIExpression(), !815)
    #dbg_value(i32 0, !151, !DIExpression(), !815)
    #dbg_value(i32 2, !152, !DIExpression(), !815)
    #dbg_value(i32 0, !153, !DIExpression(), !815)
    #dbg_value(i32 0, !154, !DIExpression(), !815)
    #dbg_value(i1 %167, !155, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !815)
    #dbg_value(i32 64, !156, !DIExpression(), !815)
  %220 = select i1 %167, i32 32832, i32 64, !dbg !849
  store i32 %220, ptr %219, align 4, !dbg !850
  %221 = getelementptr inbounds nuw i8, ptr %219, i64 4, !dbg !818
  store i32 134217728, ptr %221, align 4, !dbg !851
  %222 = getelementptr inbounds nuw i8, ptr %219, i64 8, !dbg !820
  store i64 0, ptr %222, align 4, !dbg !815
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 176, !dbg !852
    #dbg_value(ptr addrspace(271) %223, !100, !DIExpression(), !742)
  %224 = addrspacecast ptr addrspace(271) %223 to ptr, !dbg !822
  %225 = ptrtoint ptr %200 to i64, !dbg !823
    #dbg_value(ptr %224, !128, !DIExpression(), !824)
    #dbg_value(i32 0, !134, !DIExpression(), !824)
    #dbg_value(i64 %225, !135, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !824)
    #dbg_value(i32 0, !136, !DIExpression(), !824)
    #dbg_value(i32 3, !137, !DIExpression(), !824)
    #dbg_value(i32 0, !138, !DIExpression(), !824)
    #dbg_value(i32 64, !139, !DIExpression(), !824)
  %226 = shl i64 %225, 32, !dbg !826
  %227 = and i64 %226, -68719476736, !dbg !827
  %228 = or disjoint i64 %227, 805306432, !dbg !853
  store i64 %228, ptr %224, align 8, !dbg !854
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 192, !dbg !855
    #dbg_value(ptr addrspace(271) %229, !100, !DIExpression(), !742)
  %230 = getelementptr inbounds nuw i8, ptr %171, i64 2048, !dbg !856
    #dbg_value(ptr %230, !94, !DIExpression(), !742)
    #dbg_value(i64 28, !123, !DIExpression(), !742)
  %231 = add nuw nsw i64 %164, 1, !dbg !857
    #dbg_value(ptr %230, !94, !DIExpression(), !742)
    #dbg_value(i64 %231, !122, !DIExpression(), !742)
    #dbg_value(ptr addrspace(271) %229, !100, !DIExpression(), !742)
  %232 = icmp eq i64 %231, 32, !dbg !858
  br i1 %232, label %233, label %163, !dbg !859, !llvm.loop !860

233:                                              ; preds = %203
  %234 = addrspacecast ptr addrspace(271) %229 to ptr, !dbg !863
    #dbg_value(ptr %234, !128, !DIExpression(), !864)
    #dbg_value(i32 0, !134, !DIExpression(), !864)
    #dbg_value(i32 0, !135, !DIExpression(), !864)
    #dbg_value(i32 0, !136, !DIExpression(), !864)
    #dbg_value(i32 7, !137, !DIExpression(), !864)
    #dbg_value(i32 0, !138, !DIExpression(), !864)
    #dbg_value(i32 0, !139, !DIExpression(), !864)
  store i64 1879048192, ptr %234, align 8, !dbg !866
    #dbg_value(ptr addrspace(271) %229, !100, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !742)
  ret void, !dbg !867
}

; Function Attrs: noimplicitfloat
declare !dbg !868 dso_local ptr addrspace(271) @ADXF_Open(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !871 dso_local void @Adx_PlayFilePaused(i32 noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !874 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !878 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !881 dso_local i32 @sceMpegCreate(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !884 dso_local ptr @sceMpegAddStrCallback(ptr noundef, i32 noundef, i32 noundef, ptr addrspace(271) noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Movie_CbVideoData(ptr readnone captures(none) %0, ptr noundef readonly captures(none) %1, ptr readnone captures(none) %2) #2 !dbg !887 {
    #dbg_value(ptr poison, !901, !DIExpression(), !907)
    #dbg_value(ptr %1, !902, !DIExpression(), !907)
    #dbg_value(ptr poison, !903, !DIExpression(), !907)
  %4 = load ptr addrspace(271), ptr @gMovieEsDmaStart, align 4, !dbg !908
  %5 = load ptr addrspace(271), ptr @gMovieEsWrite, align 4, !dbg !909
  %6 = ptrtoint ptr addrspace(271) %4 to i32, !dbg !910
  %7 = ptrtoint ptr addrspace(271) %5 to i32, !dbg !910
  %8 = sub i32 %6, %7, !dbg !911
    #dbg_value(i32 %8, !904, !DIExpression(), !907)
  %9 = icmp slt i32 %8, 0, !dbg !912
  %10 = load i32, ptr @gMovieEsSize, align 4, !dbg !914
  %11 = select i1 %9, i32 %10, i32 0, !dbg !914
  %12 = add nsw i32 %11, %8, !dbg !914
    #dbg_value(i32 %12, !904, !DIExpression(), !907)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !915
  %14 = load i32, ptr %13, align 4, !dbg !916
    #dbg_value(i32 %14, !906, !DIExpression(), !907)
  %15 = icmp eq i32 %12, 0, !dbg !917
  %16 = load ptr addrspace(271), ptr @gMovieEsDmaEnd, align 4, !dbg !919
  %17 = icmp eq ptr addrspace(271) %4, %16, !dbg !919
  %18 = select i1 %17, i32 %10, i32 0, !dbg !919
  %19 = select i1 %15, i32 %18, i32 %12, !dbg !919
    #dbg_value(i32 %19, !904, !DIExpression(), !907)
  %20 = icmp ult i32 %19, %14, !dbg !920
  br i1 %20, label %52, label %21, !dbg !922

21:                                               ; preds = %3
  %22 = load ptr addrspace(271), ptr @gMovieEsBuf, align 4, !dbg !923
  %23 = ptrtoint ptr addrspace(271) %22 to i32, !dbg !924
  %24 = add i32 %14, %7, !dbg !925
  %25 = add i32 %10, %23, !dbg !925
  %26 = sub i32 %24, %25, !dbg !925
    #dbg_value(i32 %26, !905, !DIExpression(), !907)
  %27 = icmp sgt i32 %26, 0, !dbg !926
  %28 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !928
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !928
  %30 = load ptr addrspace(271), ptr %29, align 8, !dbg !928
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !928
  br i1 %27, label %32, label %45, !dbg !929

32:                                               ; preds = %21
  %33 = sub i32 %14, %26, !dbg !930
  %34 = tail call ptr @memcpy(ptr noundef %28, ptr noundef %31, i32 noundef %33) #7, !dbg !932
  %35 = load ptr addrspace(271), ptr @gMovieEsBuf, align 4, !dbg !933
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !934
  %37 = load ptr addrspace(271), ptr %29, align 8, !dbg !935
  %38 = load i32, ptr %13, align 4, !dbg !936
  %39 = sub i32 %38, %26, !dbg !937
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 %39, !dbg !938
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !939
  %42 = tail call ptr @memcpy(ptr noundef %36, ptr noundef %41, i32 noundef %26) #7, !dbg !940
  %43 = load ptr addrspace(271), ptr @gMovieEsBuf, align 4, !dbg !941
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 %26, !dbg !942
  br label %50, !dbg !943

45:                                               ; preds = %21
  %46 = tail call ptr @memcpy(ptr noundef %28, ptr noundef %31, i32 noundef %14) #7, !dbg !944
  %47 = load ptr addrspace(271), ptr @gMovieEsWrite, align 4, !dbg !946
  %48 = load i32, ptr %13, align 4, !dbg !947
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 %48, !dbg !948
  br label %50

50:                                               ; preds = %45, %32
  %51 = phi ptr addrspace(271) [ %49, %45 ], [ %44, %32 ], !dbg !928
  store ptr addrspace(271) %51, ptr @gMovieEsWrite, align 4, !dbg !928
  br label %52, !dbg !949

52:                                               ; preds = %3, %50
  %53 = phi i32 [ 1, %50 ], [ 0, %3 ], !dbg !907
  ret i32 %53, !dbg !950
}

; Function Attrs: noimplicitfloat
declare !dbg !951 dso_local ptr @sceMpegAddCallback(ptr noundef, i32 noundef, ptr addrspace(271) noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Movie_CbNoData(ptr readnone captures(none) %0, ptr readnone captures(none) %1, ptr readnone captures(none) %2) #2 !dbg !954 {
    #dbg_value(ptr poison, !956, !DIExpression(), !964)
    #dbg_value(ptr poison, !957, !DIExpression(), !964)
    #dbg_value(ptr poison, !958, !DIExpression(), !964)
  %4 = load ptr addrspace(271), ptr @gMovieEsDmaEnd, align 4, !dbg !965
  store ptr addrspace(271) %4, ptr @gMovieEsDmaStart, align 4, !dbg !966
  %5 = load ptr addrspace(271), ptr @gMovieEsWrite, align 4, !dbg !967
  %6 = ptrtoint ptr addrspace(271) %5 to i32, !dbg !968
  %7 = ptrtoint ptr addrspace(271) %4 to i32, !dbg !968
  %8 = sub i32 %6, %7, !dbg !969
    #dbg_value(i32 %8, !959, !DIExpression(), !964)
  %9 = icmp slt i32 %8, 0, !dbg !970
  %10 = load i32, ptr @gMovieEsSize, align 4, !dbg !972
  %11 = select i1 %9, i32 %10, i32 0, !dbg !972
  %12 = add nsw i32 %11, %8, !dbg !972
    #dbg_value(i32 %12, !959, !DIExpression(), !964)
  %13 = icmp slt i32 %12, 4096, !dbg !973
  br i1 %13, label %14, label %67, !dbg !974

14:                                               ; preds = %3, %56
  %15 = phi i32 [ %65, %56 ], [ %12, %3 ]
    #dbg_value(i32 %15, !959, !DIExpression(), !964)
  %16 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !975
  %17 = icmp eq ptr %16, null, !dbg !978
  br i1 %17, label %18, label %20, !dbg !979

18:                                               ; preds = %14
  %19 = tail call i32 @Movie_ReadAhead(ptr nonnull poison) #6, !dbg !980
  br label %20, !dbg !982

20:                                               ; preds = %18, %14
  %21 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !983
    #dbg_value(ptr addrspace(271) %21, !990, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !994)
    #dbg_value(i32 0, !989, !DIExpression(), !994)
  %22 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !995
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !997
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !998
  br i1 %24, label %53, label %25, !dbg !1000

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !1001
    #dbg_value(ptr addrspace(271) %26, !990, !DIExpression(), !994)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr
  br label %28, !dbg !1000

28:                                               ; preds = %42, %25
  %29 = phi ptr addrspace(271) [ %23, %25 ], [ %45, %42 ]
  %30 = phi i32 [ 0, %25 ], [ %40, %42 ]
    #dbg_value(i32 %30, !989, !DIExpression(), !994)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !1002
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1002
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20, !dbg !1003
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1003
  %35 = sub nsw i32 %32, %34, !dbg !1004
    #dbg_value(i32 %35, !987, !DIExpression(), !994)
  %36 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !1005
  %37 = getelementptr inbounds i8, ptr addrspace(271) %36, i32 %34, !dbg !1006
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1007
  %39 = tail call i32 @sceMpegDemuxPss(ptr noundef %27, ptr noundef %38, i32 noundef %35) #7, !dbg !1008
    #dbg_value(i32 %39, !988, !DIExpression(), !994)
  %40 = add nsw i32 %39, %30, !dbg !1009
    #dbg_value(i32 %40, !989, !DIExpression(), !994)
  %41 = icmp slt i32 %39, %35, !dbg !1010
  br i1 %41, label %47, label %42, !dbg !1012

42:                                               ; preds = %28
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !1013
  store i32 0, ptr addrspace(271) %43, align 4, !dbg !1015
    #dbg_value(i32 %40, !989, !DIExpression(), !994)
  %44 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !1016
  %45 = addrspacecast ptr %44 to ptr addrspace(271), !dbg !1017
    #dbg_value(ptr addrspace(271) %45, !986, !DIExpression(), !994)
  %46 = icmp eq ptr addrspace(271) %45, null, !dbg !1018
  br i1 %46, label %51, label %28, !dbg !1019, !llvm.loop !1020

47:                                               ; preds = %28
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1023
  %50 = add nsw i32 %49, %39, !dbg !1024
  store i32 %50, ptr addrspace(271) %48, align 4, !dbg !1025
  br label %51, !dbg !1026

51:                                               ; preds = %42, %47
    #dbg_value(i32 %40, !989, !DIExpression(), !994)
  %52 = icmp eq i32 %40, 0, !dbg !1027
  br i1 %52, label %53, label %56, !dbg !1028

53:                                               ; preds = %20, %51
  %54 = add nsw i32 %15, 15, !dbg !1029
    #dbg_value(i32 %54, !959, !DIExpression(), !964)
  %55 = load i32, ptr @gMovieEsSize, align 4, !dbg !1031
  br label %67, !dbg !1032

56:                                               ; preds = %51
  %57 = load ptr addrspace(271), ptr @gMovieEsWrite, align 4, !dbg !1033
  %58 = load ptr addrspace(271), ptr @gMovieEsDmaEnd, align 4, !dbg !1034
  %59 = ptrtoint ptr addrspace(271) %57 to i32, !dbg !1035
  %60 = ptrtoint ptr addrspace(271) %58 to i32, !dbg !1035
  %61 = sub i32 %59, %60, !dbg !1036
    #dbg_value(i32 %61, !959, !DIExpression(), !964)
  %62 = icmp slt i32 %61, 0, !dbg !1037
  %63 = load i32, ptr @gMovieEsSize, align 4, !dbg !1039
  %64 = select i1 %62, i32 %63, i32 0, !dbg !1039
  %65 = add nsw i32 %64, %61, !dbg !1039
    #dbg_value(i32 %65, !959, !DIExpression(), !964)
  %66 = icmp slt i32 %65, 4096, !dbg !1040
  br i1 %66, label %14, label %67, !dbg !1041, !llvm.loop !1042

67:                                               ; preds = %56, %3, %53
  %68 = phi i32 [ %55, %53 ], [ %10, %3 ], [ %63, %56 ], !dbg !1031
  %69 = phi i32 [ %54, %53 ], [ %12, %3 ], [ %65, %56 ], !dbg !964
    #dbg_value(i32 %69, !959, !DIExpression(), !964)
  %70 = and i32 %69, -16, !dbg !1045
    #dbg_value(i32 %70, !960, !DIExpression(), !964)
  %71 = tail call i32 @llvm.smin.i32(i32 %70, i32 4096), !dbg !1046
    #dbg_value(i32 %71, !960, !DIExpression(), !964)
  %72 = load ptr addrspace(271), ptr @gMovieEsDmaStart, align 4, !dbg !1048
    #dbg_value(ptr addrspace(271) %72, !961, !DIExpression(), !964)
  %73 = getelementptr inbounds i8, ptr addrspace(271) %72, i32 %71, !dbg !1049
    #dbg_value(ptr addrspace(271) %73, !962, !DIExpression(), !964)
  %74 = load ptr addrspace(271), ptr @gMovieEsBuf, align 4, !dbg !1050
  %75 = getelementptr inbounds i8, ptr addrspace(271) %74, i32 %68, !dbg !1051
    #dbg_value(ptr addrspace(271) %75, !963, !DIExpression(), !964)
  %76 = icmp ult ptr addrspace(271) %75, %73, !dbg !1052
  %77 = ptrtoint ptr addrspace(271) %75 to i32, !dbg !1054
  %78 = ptrtoint ptr addrspace(271) %72 to i32, !dbg !1054
  %79 = sub i32 %77, %78, !dbg !1054
  %80 = getelementptr inbounds i8, ptr addrspace(271) %72, i32 %79, !dbg !1054
  %81 = select i1 %76, i32 %79, i32 %71, !dbg !1054
  %82 = select i1 %76, ptr addrspace(271) %80, ptr addrspace(271) %73, !dbg !1054
    #dbg_value(ptr addrspace(271) %82, !962, !DIExpression(), !964)
    #dbg_value(i32 %81, !960, !DIExpression(), !964)
  %83 = sdiv i32 %81, 16, !dbg !1055
  store volatile i32 %83, ptr addrspace(271) inttoptr (i32 268481568 to ptr addrspace(271)), align 32, !dbg !1056
  store volatile i32 %78, ptr addrspace(271) inttoptr (i32 268481552 to ptr addrspace(271)), align 16, !dbg !1057
  %84 = tail call ptr @Port_DmaChcr(i32 noundef 4) #7, !dbg !1058
  store volatile i32 257, ptr %84, align 4, !dbg !1059
  store ptr addrspace(271) %82, ptr @gMovieEsDmaEnd, align 4, !dbg !1060
  %85 = icmp ult ptr addrspace(271) %82, %75, !dbg !1061
  br i1 %85, label %90, label %86, !dbg !1063

86:                                               ; preds = %67
  %87 = load i32, ptr @gMovieEsSize, align 4, !dbg !1064
  %88 = sub i32 0, %87, !dbg !1066
  %89 = getelementptr inbounds i8, ptr addrspace(271) %82, i32 %88, !dbg !1067
  store ptr addrspace(271) %89, ptr @gMovieEsDmaEnd, align 4, !dbg !1068
  br label %90, !dbg !1069

90:                                               ; preds = %86, %67
  ret i32 1, !dbg !1070
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Movie_CbBackground(ptr readnone captures(none) %0, ptr readnone captures(none) %1, ptr readnone captures(none) %2) #2 !dbg !1071 {
    #dbg_value(ptr poison, !1073, !DIExpression(), !1077)
    #dbg_value(ptr poison, !1074, !DIExpression(), !1077)
    #dbg_value(ptr poison, !1075, !DIExpression(), !1077)
  %4 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1078
    #dbg_value(ptr addrspace(271) %4, !1076, !DIExpression(), !1077)
    #dbg_value(ptr addrspace(271) %4, !990, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1079)
    #dbg_value(i32 0, !989, !DIExpression(), !1079)
  %5 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !1081
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1082
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1083
  br i1 %7, label %32, label %8, !dbg !1084

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !1085
    #dbg_value(ptr addrspace(271) %9, !990, !DIExpression(), !1079)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  br label %11, !dbg !1084

11:                                               ; preds = %23, %8
  %12 = phi ptr addrspace(271) [ %6, %8 ], [ %26, %23 ]
    #dbg_value(i32 poison, !989, !DIExpression(), !1079)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !1086
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1086
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !1087
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1087
  %17 = sub nsw i32 %14, %16, !dbg !1088
    #dbg_value(i32 %17, !987, !DIExpression(), !1079)
  %18 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1089
  %19 = getelementptr inbounds i8, ptr addrspace(271) %18, i32 %16, !dbg !1090
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1091
  %21 = tail call i32 @sceMpegDemuxPss(ptr noundef %10, ptr noundef %20, i32 noundef %17) #7, !dbg !1092
    #dbg_value(i32 %21, !988, !DIExpression(), !1079)
    #dbg_value(!DIArgList(i32 %21, i32 poison), !989, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1079)
  %22 = icmp slt i32 %21, %17, !dbg !1093
  br i1 %22, label %28, label %23, !dbg !1094

23:                                               ; preds = %11
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !1095
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !1096
    #dbg_value(!DIArgList(i32 %21, i32 poison), !989, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1079)
  %25 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !1097
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !1098
    #dbg_value(ptr addrspace(271) %26, !986, !DIExpression(), !1079)
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !1099
  br i1 %27, label %32, label %11, !dbg !1100, !llvm.loop !1101

28:                                               ; preds = %11
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1104
  %31 = add nsw i32 %30, %21, !dbg !1105
  store i32 %31, ptr addrspace(271) %29, align 4, !dbg !1106
  br label %32, !dbg !1107

32:                                               ; preds = %23, %3, %28
    #dbg_value(i32 poison, !989, !DIExpression(), !1079)
  %33 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !1108
  %34 = tail call i32 @ADXF_GetStat(ptr addrspace(271) noundef %33) #7, !dbg !1110
  %35 = icmp eq i32 %34, 2, !dbg !1111
  br i1 %35, label %43, label %36, !dbg !1112

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1113
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !1113
  %39 = tail call i32 @func_00277A70(ptr addrspace(271) noundef %38) #7, !dbg !1114
  %40 = icmp eq i32 %39, 0, !dbg !1115
  br i1 %40, label %41, label %43, !dbg !1116

41:                                               ; preds = %36
  %42 = tail call i32 @Movie_ReadAhead(ptr nonnull poison) #6, !dbg !1117
  br label %43, !dbg !1119

43:                                               ; preds = %41, %36, %32
  ret i32 1, !dbg !1120
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Movie_CbError(ptr readnone captures(none) %0, ptr readnone captures(none) %1, ptr readnone captures(none) %2) #4 !dbg !1121 {
    #dbg_value(ptr poison, !1123, !DIExpression(), !1126)
    #dbg_value(ptr poison, !1124, !DIExpression(), !1126)
    #dbg_value(ptr poison, !1125, !DIExpression(), !1126)
  ret i32 1, !dbg !1127
}

; Function Attrs: noimplicitfloat
declare !dbg !1128 dso_local void @Adx_Stop(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1131 dso_local i32 @sceMpegReset(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1134 dso_local i32 @sceMpegDelete(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1135 dso_local void @ADXF_Close(ptr addrspace(271) noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1138 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Movie_PlayOpening() local_unnamed_addr #2 !dbg !1141 {
  tail call void @Movie_Open(ptr noundef nonnull @.str, ptr noundef nonnull @.str.1) #6, !dbg !1142
  tail call void @Movie_Run() #6, !dbg !1143
  tail call void @Movie_Close() #6, !dbg !1144
  ret void, !dbg !1145
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Movie_Run() local_unnamed_addr #2 !dbg !1146 {
    #dbg_value(i32 0, !1150, !DIExpression(), !1152)
    #dbg_value(i32 0, !1151, !DIExpression(), !1152)
  %1 = load i32, ptr @gMovieRunCount, align 4, !dbg !1153
  %2 = add nsw i32 %1, 1, !dbg !1154
  store i32 %2, ptr @gMovieRunCount, align 4, !dbg !1155
  %3 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1156
    #dbg_value(ptr addrspace(271) %3, !1148, !DIExpression(), !1152)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1157
    #dbg_value(ptr addrspace(271) %4, !1149, !DIExpression(), !1152)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 236, !dbg !1158
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1159
  store ptr addrspace(271) %6, ptr @gMovieEsBuf, align 4, !dbg !1160
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !1161
  %8 = load i32, ptr addrspace(271) %7, align 8, !dbg !1162
  store i32 %8, ptr @gMovieEsSize, align 4, !dbg !1163
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !1164
  store ptr addrspace(271) %9, ptr @gMovieEsWrite, align 4, !dbg !1165
  store ptr addrspace(271) %9, ptr @gMovieEsDmaEnd, align 4, !dbg !1166
  store ptr addrspace(271) %6, ptr @gMovieEsDmaStart, align 4, !dbg !1167
  tail call void @Timer_Init(i32 noundef 0) #7, !dbg !1168
  %10 = tail call i32 @Movie_FillBufs() #6, !dbg !1169
  %11 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1170
    #dbg_value(ptr addrspace(271) %11, !990, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1172)
    #dbg_value(i32 0, !989, !DIExpression(), !1172)
  %12 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !1173
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1174
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1175
  br i1 %14, label %39, label %15, !dbg !1176

15:                                               ; preds = %0
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1177
    #dbg_value(ptr addrspace(271) %16, !990, !DIExpression(), !1172)
  %17 = addrspacecast ptr addrspace(271) %16 to ptr
  br label %18, !dbg !1176

18:                                               ; preds = %30, %15
  %19 = phi ptr addrspace(271) [ %13, %15 ], [ %33, %30 ]
    #dbg_value(i32 poison, !989, !DIExpression(), !1172)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !1178
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1178
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 20, !dbg !1179
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1179
  %24 = sub nsw i32 %21, %23, !dbg !1180
    #dbg_value(i32 %24, !987, !DIExpression(), !1172)
  %25 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1181
  %26 = getelementptr inbounds i8, ptr addrspace(271) %25, i32 %23, !dbg !1182
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1183
  %28 = tail call i32 @sceMpegDemuxPss(ptr noundef %17, ptr noundef %27, i32 noundef %24) #7, !dbg !1184
    #dbg_value(i32 %28, !988, !DIExpression(), !1172)
    #dbg_value(!DIArgList(i32 %28, i32 poison), !989, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1172)
  %29 = icmp slt i32 %28, %24, !dbg !1185
  br i1 %29, label %35, label %30, !dbg !1186

30:                                               ; preds = %18
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !1187
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !1188
    #dbg_value(!DIArgList(i32 %28, i32 poison), !989, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !1172)
  %32 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !1189
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !1190
    #dbg_value(ptr addrspace(271) %33, !986, !DIExpression(), !1172)
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !1191
  br i1 %34, label %39, label %18, !dbg !1192, !llvm.loop !1193

35:                                               ; preds = %18
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 20
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1196
  %38 = add nsw i32 %37, %28, !dbg !1197
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !1198
  br label %39, !dbg !1199

39:                                               ; preds = %30, %0, %35
    #dbg_value(i32 poison, !989, !DIExpression(), !1172)
  %40 = tail call i32 @Movie_FillBufs() #6, !dbg !1200
  %41 = tail call i32 @sceGsSyncV(i32 noundef 0) #7, !dbg !1201
  tail call void @Timer_Start(i32 noundef 0) #7, !dbg !1202
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1203
  store i32 1, ptr addrspace(271) %42, align 8, !dbg !1204
  tail call void @Adx_Resume(i32 noundef 0) #7, !dbg !1205
  %43 = addrspacecast ptr addrspace(271) %4 to ptr
    #dbg_value(i32 0, !1151, !DIExpression(), !1152)
    #dbg_value(i32 0, !1150, !DIExpression(), !1152)
  %44 = tail call i32 @sceMpegIsEnd(ptr noundef %43) #7, !dbg !1206
  %45 = icmp eq i32 %44, 0, !dbg !1207
  br i1 %45, label %46, label %124, !dbg !1208

46:                                               ; preds = %39
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4
  br label %49, !dbg !1208

49:                                               ; preds = %46, %121
  %50 = phi i32 [ 0, %46 ], [ %67, %121 ]
  %51 = phi i32 [ 0, %46 ], [ %66, %121 ]
    #dbg_value(i32 %50, !1151, !DIExpression(), !1152)
    #dbg_value(i32 %51, !1150, !DIExpression(), !1152)
  tail call void @Timer_Reset(i32 noundef 0) #7, !dbg !1209
  tail call void @Gfx_BeginFrame() #7, !dbg !1211
  tail call void @Pad_Update() #7, !dbg !1212
  %52 = icmp eq i32 %50, 0, !dbg !1213
  br i1 %52, label %60, label %53, !dbg !1215

53:                                               ; preds = %49
  %54 = tail call i32 @Fade_IsDone(i32 noundef 0) #7, !dbg !1216
  %55 = icmp eq i32 %54, 0, !dbg !1219
  br i1 %55, label %65, label %56, !dbg !1220

56:                                               ; preds = %53
  %57 = icmp sgt i32 %51, 2, !dbg !1221
  br i1 %57, label %124, label %58, !dbg !1224

58:                                               ; preds = %56
  %59 = add nsw i32 %51, 1, !dbg !1225
    #dbg_value(i32 %59, !1150, !DIExpression(), !1152)
  br label %65, !dbg !1226

60:                                               ; preds = %49
  %61 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1227
  %62 = and i32 %61, 4096, !dbg !1229
  %63 = icmp eq i32 %62, 0, !dbg !1230
  br i1 %63, label %65, label %64, !dbg !1231

64:                                               ; preds = %60
  tail call void @Fade_Start(i32 noundef 0, i32 noundef 0, float noundef 5.000000e-01) #7, !dbg !1232
    #dbg_value(i32 1, !1151, !DIExpression(), !1152)
  br label %65, !dbg !1234

65:                                               ; preds = %60, %64, %53, %58
  %66 = phi i32 [ %59, %58 ], [ %51, %53 ], [ %51, %64 ], [ %51, %60 ], !dbg !1152
  %67 = phi i32 [ 1, %58 ], [ 1, %53 ], [ 1, %64 ], [ 0, %60 ], !dbg !1152
    #dbg_value(i32 %67, !1151, !DIExpression(), !1152)
    #dbg_value(i32 %66, !1150, !DIExpression(), !1152)
  %68 = load ptr addrspace(271), ptr addrspace(271) %47, align 8, !dbg !1235
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1236
  %70 = tail call i32 @sceMpegGetPicture(ptr noundef %43, ptr noundef %69, i32 noundef 896) #7, !dbg !1237
  %71 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #7, !dbg !1238
  %72 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 560), align 8, !dbg !1239
  %73 = icmp eq i32 %72, 0, !dbg !1240
  %74 = select i1 %73, i32 220, i32 216, !dbg !1241
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %74, !dbg !1241
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !1242
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1243
    #dbg_value(ptr %77, !410, !DIExpression(), !1244)
  %78 = ptrtoint ptr %77 to i64, !dbg !1246
  %79 = trunc i64 %78 to i32, !dbg !1246
  store volatile i32 %79, ptr addrspace(271) inttoptr (i32 268476464 to ptr addrspace(271)), align 16, !dbg !1247
  store volatile i32 0, ptr addrspace(271) inttoptr (i32 268476448 to ptr addrspace(271)), align 32, !dbg !1248
  %80 = tail call ptr @Port_DmaChcr(i32 noundef 2) #7, !dbg !1249
  store volatile i32 261, ptr %80, align 4, !dbg !1250
  %81 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #7, !dbg !1251
  tail call void @Dma_Flush() #7, !dbg !1252
  br label %82, !dbg !1253

82:                                               ; preds = %117, %65
  %83 = tail call float @Timer_GetFrames(i32 noundef 0) #7, !dbg !1254
  %84 = fcmp olt float %83, 0x3FFCCCCCC0000000, !dbg !1257
  br i1 %84, label %85, label %121, !dbg !1258

85:                                               ; preds = %82
  %86 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !1259
  %87 = tail call i32 @ADXF_GetStat(ptr addrspace(271) noundef %86) #7, !dbg !1261
  %88 = icmp eq i32 %87, 2, !dbg !1262
  br i1 %88, label %95, label %89, !dbg !1263

89:                                               ; preds = %85
  %90 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !1264
  %91 = tail call i32 @func_00277A70(ptr addrspace(271) noundef %90) #7, !dbg !1265
  %92 = icmp eq i32 %91, 0, !dbg !1266
  br i1 %92, label %93, label %95, !dbg !1267

93:                                               ; preds = %89
  %94 = tail call i32 @Movie_ReadAhead(ptr nonnull poison) #6, !dbg !1268
  br label %95, !dbg !1270

95:                                               ; preds = %85, %89, %93
    #dbg_value(i32 0, !1271, !DIExpression(), !1282)
  %96 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1284
    #dbg_value(ptr addrspace(271) %96, !1277, !DIExpression(), !1282)
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1282)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 88, !dbg !1285
    #dbg_value(ptr addrspace(271) %97, !1279, !DIExpression(), !1282)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 92, !dbg !1286
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1286
  %100 = icmp eq i32 %99, 0, !dbg !1286
    #dbg_value(i32 0, !1280, !DIExpression(), !1282)
  br i1 %100, label %117, label %101, !dbg !1288

101:                                              ; preds = %95
    #dbg_value(i32 1, !1280, !DIExpression(), !1282)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 116, !dbg !1293
    #dbg_value(ptr addrspace(271) %102, !1279, !DIExpression(), !1282)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 120, !dbg !1294
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !1294
  %105 = icmp eq i32 %104, 0, !dbg !1295
  br i1 %105, label %117, label %106, !dbg !1296

106:                                              ; preds = %101
    #dbg_value(i32 2, !1280, !DIExpression(), !1282)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 144, !dbg !1297
    #dbg_value(ptr addrspace(271) %107, !1279, !DIExpression(), !1282)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 148, !dbg !1294
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1294
  %110 = icmp eq i32 %109, 0, !dbg !1298
  br i1 %110, label %117, label %111, !dbg !1299

111:                                              ; preds = %106
    #dbg_value(i32 3, !1280, !DIExpression(), !1282)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 172, !dbg !1300
    #dbg_value(ptr addrspace(271) %112, !1279, !DIExpression(), !1282)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 176, !dbg !1294
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !1294
  %115 = icmp eq i32 %114, 0, !dbg !1301
  %116 = select i1 %115, ptr addrspace(271) %112, ptr addrspace(271) null, !dbg !1302
  br label %117, !dbg !1302

117:                                              ; preds = %95, %101, %106, %111
  %118 = phi ptr addrspace(271) [ %116, %111 ], [ %97, %95 ], [ %102, %101 ], [ %107, %106 ], !dbg !1282
    #dbg_value(ptr addrspace(271) %118, !1278, !DIExpression(), !1282)
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !1303
  %120 = icmp eq ptr %119, null, !dbg !1304
  br i1 %120, label %121, label %82, !dbg !1305, !llvm.loop !1306

121:                                              ; preds = %82, %117
  tail call void @Gfx_EndFrame(i32 noundef 2) #7, !dbg !1308
    #dbg_value(i32 %67, !1151, !DIExpression(), !1152)
    #dbg_value(i32 %66, !1150, !DIExpression(), !1152)
  %122 = tail call i32 @sceMpegIsEnd(ptr noundef %43) #7, !dbg !1206
  %123 = icmp eq i32 %122, 0, !dbg !1207
  br i1 %123, label %49, label %124, !dbg !1309, !llvm.loop !1310

124:                                              ; preds = %121, %56, %39
  tail call void @Adx_Stop(i32 noundef 0) #7, !dbg !1313
  tail call void @Fade_Start(i32 noundef 0, i32 noundef 0, float noundef 0.000000e+00) #7, !dbg !1314
  tail call void @Gfx_BeginFrame() #7, !dbg !1315
  tail call void @Dma_Flush() #7, !dbg !1316
  tail call void @Gfx_EndFrame(i32 noundef 1) #7, !dbg !1317
  tail call void @Gfx_BeginFrame() #7, !dbg !1318
  tail call void @Dma_Flush() #7, !dbg !1319
  tail call void @Gfx_EndFrame(i32 noundef 1) #7, !dbg !1320
  tail call void @Fade_Reset(i32 noundef 0) #7, !dbg !1321
  ret void, !dbg !1322
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Movie_PlayEnding() local_unnamed_addr #2 !dbg !1323 {
  tail call void @Movie_Open(ptr noundef nonnull @.str.2, ptr noundef nonnull @.str.3) #6, !dbg !1324
  tail call void @Movie_Run() #6, !dbg !1325
  tail call void @Movie_Close() #6, !dbg !1326
  ret void, !dbg !1327
}

; Function Attrs: noimplicitfloat
declare !dbg !1328 dso_local void @Timer_Init(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Movie_FillBufs() local_unnamed_addr #2 !dbg !1329 {
    #dbg_value(i32 0, !1331, !DIExpression(), !1333)
  br label %1, !dbg !1334

1:                                                ; preds = %46, %0
  %2 = phi i32 [ 0, %0 ], [ %48, %46 ], !dbg !1333
    #dbg_value(i32 %2, !1331, !DIExpression(), !1333)
    #dbg_value(i32 0, !1271, !DIExpression(), !1335)
  %3 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1337
    #dbg_value(ptr addrspace(271) %3, !1277, !DIExpression(), !1335)
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1335)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !1338
    #dbg_value(ptr addrspace(271) %4, !1279, !DIExpression(), !1335)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 92, !dbg !1339
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1339
  %7 = icmp eq i32 %6, 0, !dbg !1339
    #dbg_value(i32 0, !1280, !DIExpression(), !1335)
  br i1 %7, label %23, label %8, !dbg !1340

8:                                                ; preds = %1
    #dbg_value(i32 1, !1280, !DIExpression(), !1335)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 116, !dbg !1341
    #dbg_value(ptr addrspace(271) %9, !1279, !DIExpression(), !1335)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !1342
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1342
  %12 = icmp eq i32 %11, 0, !dbg !1343
  br i1 %12, label %23, label %13, !dbg !1344

13:                                               ; preds = %8
    #dbg_value(i32 2, !1280, !DIExpression(), !1335)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !1345
    #dbg_value(ptr addrspace(271) %14, !1279, !DIExpression(), !1335)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !1342
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1342
  %17 = icmp eq i32 %16, 0, !dbg !1346
  br i1 %17, label %23, label %18, !dbg !1347

18:                                               ; preds = %13
    #dbg_value(i32 3, !1280, !DIExpression(), !1335)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172, !dbg !1348
    #dbg_value(ptr addrspace(271) %19, !1279, !DIExpression(), !1335)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !1342
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1342
  %22 = icmp eq i32 %21, 0, !dbg !1349
  br i1 %22, label %23, label %49, !dbg !1350

23:                                               ; preds = %18, %1, %8, %13
  %24 = phi ptr addrspace(271) [ %4, %1 ], [ %14, %13 ], [ %9, %8 ], [ %19, %18 ]
    #dbg_value(ptr addrspace(271) %24, !1278, !DIExpression(), !1335)
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1351
    #dbg_value(ptr addrspace(271) %24, !1332, !DIExpression(), !1333)
    #dbg_value(ptr %25, !1352, !DIExpression(), !1361)
    #dbg_value(ptr poison, !1357, !DIExpression(), !1361)
    #dbg_value(ptr addrspace(271) %3, !1358, !DIExpression(), !1361)
  %26 = icmp eq ptr %25, null, !dbg !1364
  br i1 %26, label %46, label %27, !dbg !1366

27:                                               ; preds = %23
  tail call void @Movie_WaitRead(i32 noundef -1) #6, !dbg !1367
  %28 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !1368
  %29 = tail call i32 @ADXF_Tell(ptr addrspace(271) noundef %28) #7, !dbg !1369
    #dbg_value(i32 %29, !1359, !DIExpression(), !1361)
  %30 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !1370
  %31 = load ptr addrspace(271), ptr %25, align 4, !dbg !1371
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1372
  %33 = tail call i32 @ADXF_ReadNw(ptr addrspace(271) noundef %30, i32 noundef 256, ptr noundef %32) #7, !dbg !1373
    #dbg_value(i32 %33, !1360, !DIExpression(), !1361)
  %34 = icmp eq i32 %33, 0, !dbg !1374
  br i1 %34, label %46, label %35, !dbg !1376

35:                                               ; preds = %27
  tail call void @ADXM_ExecMain() #7, !dbg !1377
  %36 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !1378
  store i32 1, ptr %36, align 4, !dbg !1380
  %37 = getelementptr inbounds nuw i8, ptr %25, i64 8, !dbg !1381
  store i32 %29, ptr %37, align 4, !dbg !1382
  %38 = getelementptr inbounds nuw i8, ptr %25, i64 20, !dbg !1383
  store i32 0, ptr %38, align 4, !dbg !1384
  %39 = getelementptr inbounds nuw i8, ptr %25, i64 12, !dbg !1385
  store i32 %33, ptr %39, align 4, !dbg !1386
  %40 = shl i32 %33, 11, !dbg !1387
  %41 = getelementptr inbounds nuw i8, ptr %25, i64 16, !dbg !1388
  store i32 %40, ptr %41, align 4, !dbg !1389
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !1390
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1391
  %44 = getelementptr inbounds nuw i8, ptr %25, i64 24, !dbg !1392
  store i32 %43, ptr %44, align 4, !dbg !1393
  %45 = add nsw i32 %43, 1, !dbg !1394
  store i32 %45, ptr addrspace(271) %42, align 4, !dbg !1395
  br label %46, !dbg !1396

46:                                               ; preds = %23, %27, %35
  %47 = phi i32 [ %40, %35 ], [ 0, %23 ], [ 0, %27 ], !dbg !1361
  %48 = add nsw i32 %47, %2, !dbg !1397
    #dbg_value(i32 %48, !1331, !DIExpression(), !1333)
  br label %1, !dbg !1334, !llvm.loop !1398

49:                                               ; preds = %18
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1335)
    #dbg_value(ptr addrspace(271) null, !1332, !DIExpression(), !1333)
  ret i32 %2, !dbg !1400
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Movie_Demux() local_unnamed_addr #2 !dbg !984 {
  %1 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1401
    #dbg_value(ptr addrspace(271) %1, !990, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !1402)
    #dbg_value(i32 0, !989, !DIExpression(), !1402)
  %2 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !1403
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1404
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1405
  br i1 %4, label %31, label %5, !dbg !1406

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !1407
    #dbg_value(ptr addrspace(271) %6, !990, !DIExpression(), !1402)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr
  br label %8, !dbg !1406

8:                                                ; preds = %5, %22
  %9 = phi ptr addrspace(271) [ %3, %5 ], [ %25, %22 ]
  %10 = phi i32 [ 0, %5 ], [ %20, %22 ]
    #dbg_value(i32 %10, !989, !DIExpression(), !1402)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !1408
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1408
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !1409
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1409
  %15 = sub nsw i32 %12, %14, !dbg !1410
    #dbg_value(i32 %15, !987, !DIExpression(), !1402)
  %16 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1411
  %17 = getelementptr inbounds i8, ptr addrspace(271) %16, i32 %14, !dbg !1412
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1413
  %19 = tail call i32 @sceMpegDemuxPss(ptr noundef %7, ptr noundef %18, i32 noundef %15) #7, !dbg !1414
    #dbg_value(i32 %19, !988, !DIExpression(), !1402)
  %20 = add nsw i32 %19, %10, !dbg !1415
    #dbg_value(i32 %20, !989, !DIExpression(), !1402)
  %21 = icmp slt i32 %19, %15, !dbg !1416
  br i1 %21, label %27, label %22, !dbg !1417

22:                                               ; preds = %8
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1418
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !1419
    #dbg_value(i32 %20, !989, !DIExpression(), !1402)
  %24 = tail call ptr @Movie_FindBuf(i32 noundef 1) #6, !dbg !1420
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !1421
    #dbg_value(ptr addrspace(271) %25, !986, !DIExpression(), !1402)
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !1422
  br i1 %26, label %31, label %8, !dbg !1423, !llvm.loop !1424

27:                                               ; preds = %8
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1427
  %30 = add nsw i32 %29, %19, !dbg !1428
  store i32 %30, ptr addrspace(271) %28, align 4, !dbg !1429
  br label %31, !dbg !1430

31:                                               ; preds = %22, %0, %27
  %32 = phi i32 [ %20, %27 ], [ 0, %0 ], [ %20, %22 ], !dbg !1402
    #dbg_value(i32 %32, !989, !DIExpression(), !1402)
  ret i32 %32, !dbg !1431
}

; Function Attrs: noimplicitfloat
declare !dbg !1432 dso_local i32 @sceGsSyncV(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1436 dso_local void @Timer_Start(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1437 dso_local void @Adx_Resume(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1438 dso_local i32 @sceMpegIsEnd(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1439 dso_local void @Timer_Reset(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1440 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1441 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1442 dso_local i32 @Fade_IsDone(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1444 dso_local void @Fade_Start(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1449 dso_local i32 @sceMpegGetPicture(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1450 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1455 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1456 dso_local float @Timer_GetFrames(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1459 dso_local i32 @ADXF_GetStat(ptr addrspace(271) noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1462 dso_local i32 @func_00277A70(ptr addrspace(271) noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, -2047) i32 @Movie_ReadAhead(ptr readnone captures(none) %0) local_unnamed_addr #2 !dbg !1465 {
    #dbg_value(ptr poison, !1469, !DIExpression(), !1472)
    #dbg_value(i32 0, !1271, !DIExpression(), !1473)
  %2 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1475
    #dbg_value(ptr addrspace(271) %2, !1277, !DIExpression(), !1473)
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1473)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !1476
    #dbg_value(ptr addrspace(271) %3, !1279, !DIExpression(), !1473)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 92, !dbg !1477
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1477
  %6 = icmp eq i32 %5, 0, !dbg !1477
    #dbg_value(i32 0, !1280, !DIExpression(), !1473)
  br i1 %6, label %22, label %7, !dbg !1478

7:                                                ; preds = %1
    #dbg_value(i32 1, !1280, !DIExpression(), !1473)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 116, !dbg !1479
    #dbg_value(ptr addrspace(271) %8, !1279, !DIExpression(), !1473)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !1480
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1480
  %11 = icmp eq i32 %10, 0, !dbg !1481
  br i1 %11, label %22, label %12, !dbg !1482

12:                                               ; preds = %7
    #dbg_value(i32 2, !1280, !DIExpression(), !1473)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !1483
    #dbg_value(ptr addrspace(271) %13, !1279, !DIExpression(), !1473)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 148, !dbg !1480
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1480
  %16 = icmp eq i32 %15, 0, !dbg !1484
  br i1 %16, label %22, label %17, !dbg !1485

17:                                               ; preds = %12
    #dbg_value(i32 3, !1280, !DIExpression(), !1473)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 172, !dbg !1486
    #dbg_value(ptr addrspace(271) %18, !1279, !DIExpression(), !1473)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !1480
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1480
  %21 = icmp eq i32 %20, 0, !dbg !1487
  br i1 %21, label %22, label %45, !dbg !1488

22:                                               ; preds = %17, %1, %7, %12
  %23 = phi ptr addrspace(271) [ %3, %1 ], [ %13, %12 ], [ %8, %7 ], [ %18, %17 ]
    #dbg_value(ptr addrspace(271) %23, !1278, !DIExpression(), !1473)
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1489
    #dbg_value(ptr addrspace(271) %23, !1470, !DIExpression(), !1472)
    #dbg_value(i32 0, !1471, !DIExpression(), !1472)
    #dbg_value(ptr %24, !1352, !DIExpression(), !1490)
    #dbg_value(ptr poison, !1357, !DIExpression(), !1490)
    #dbg_value(ptr addrspace(271) %2, !1358, !DIExpression(), !1490)
  %25 = icmp eq ptr %24, null, !dbg !1494
  br i1 %25, label %45, label %26, !dbg !1495

26:                                               ; preds = %22
  tail call void @Movie_WaitRead(i32 noundef -1) #6, !dbg !1496
  %27 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1497
  %28 = tail call i32 @ADXF_Tell(ptr addrspace(271) noundef %27) #7, !dbg !1498
    #dbg_value(i32 %28, !1359, !DIExpression(), !1490)
  %29 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1499
  %30 = load ptr addrspace(271), ptr %24, align 4, !dbg !1500
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1501
  %32 = tail call i32 @ADXF_ReadNw(ptr addrspace(271) noundef %29, i32 noundef 256, ptr noundef %31) #7, !dbg !1502
    #dbg_value(i32 %32, !1360, !DIExpression(), !1490)
  %33 = icmp eq i32 %32, 0, !dbg !1503
  br i1 %33, label %45, label %34, !dbg !1504

34:                                               ; preds = %26
  tail call void @ADXM_ExecMain() #7, !dbg !1505
  %35 = getelementptr inbounds nuw i8, ptr %24, i64 4, !dbg !1506
  store i32 1, ptr %35, align 4, !dbg !1507
  %36 = getelementptr inbounds nuw i8, ptr %24, i64 8, !dbg !1508
  store i32 %28, ptr %36, align 4, !dbg !1509
  %37 = getelementptr inbounds nuw i8, ptr %24, i64 20, !dbg !1510
  store i32 0, ptr %37, align 4, !dbg !1511
  %38 = getelementptr inbounds nuw i8, ptr %24, i64 12, !dbg !1512
  store i32 %32, ptr %38, align 4, !dbg !1513
  %39 = shl i32 %32, 11, !dbg !1514
  %40 = getelementptr inbounds nuw i8, ptr %24, i64 16, !dbg !1515
  store i32 %39, ptr %40, align 4, !dbg !1516
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 204, !dbg !1517
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1518
  %43 = getelementptr inbounds nuw i8, ptr %24, i64 24, !dbg !1519
  store i32 %42, ptr %43, align 4, !dbg !1520
  %44 = add nsw i32 %42, 1, !dbg !1521
  store i32 %44, ptr addrspace(271) %41, align 4, !dbg !1522
  br label %45, !dbg !1523

45:                                               ; preds = %17, %34, %26, %22
  %46 = phi i32 [ 0, %26 ], [ %39, %34 ], [ 0, %22 ], [ 0, %17 ], !dbg !1472
    #dbg_value(i32 %46, !1471, !DIExpression(), !1472)
  ret i32 %46, !dbg !1524
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Movie_FindBuf(i32 noundef %0) local_unnamed_addr #2 !dbg !1272 {
    #dbg_value(i32 %0, !1271, !DIExpression(), !1525)
  %2 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1526
    #dbg_value(ptr addrspace(271) %2, !1277, !DIExpression(), !1525)
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1525)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 88, !dbg !1527
    #dbg_value(ptr addrspace(271) %3, !1279, !DIExpression(), !1525)
  %4 = icmp eq i32 %0, 0, !dbg !1528
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 92, !dbg !1529
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1529
  %7 = icmp eq i32 %6, 0, !dbg !1529
  br i1 %4, label %13, label %8, !dbg !1530

8:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1525)
    #dbg_value(i32 0, !1280, !DIExpression(), !1525)
    #dbg_value(ptr addrspace(271) %3, !1279, !DIExpression(), !1525)
    #dbg_value(i32 1, !1280, !DIExpression(), !1525)
    #dbg_value(i32 1, !1280, !DIExpression(), !1525)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 116, !dbg !1531
    #dbg_value(ptr addrspace(271) %9, !1279, !DIExpression(), !1525)
    #dbg_value(ptr addrspace(271) %9, !1279, !DIExpression(), !1525)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !1534
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1534
  %12 = icmp eq i32 %11, 0, !dbg !1537
  br i1 %7, label %15, label %14, !dbg !1538

13:                                               ; preds = %1
    #dbg_value(i32 0, !1280, !DIExpression(), !1525)
    #dbg_value(ptr addrspace(271) %3, !1279, !DIExpression(), !1525)
  br i1 %7, label %86, label %70, !dbg !1539

14:                                               ; preds = %8
    #dbg_value(ptr addrspace(271) %3, !1278, !DIExpression(), !1525)
  br i1 %12, label %23, label %16, !dbg !1540

15:                                               ; preds = %8
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1525)
  br i1 %12, label %28, label %23, !dbg !1541

16:                                               ; preds = %14
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 140, !dbg !1542
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1542
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !1545
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1545
  %21 = icmp slt i32 %18, %20, !dbg !1546
  %22 = select i1 %21, ptr addrspace(271) %9, ptr addrspace(271) %3, !dbg !1547
  br label %23, !dbg !1547

23:                                               ; preds = %16, %15, %14
  %24 = phi ptr addrspace(271) [ %9, %15 ], [ %22, %16 ], [ %3, %14 ], !dbg !1525
    #dbg_value(ptr addrspace(271) %24, !1278, !DIExpression(), !1525)
    #dbg_value(i32 2, !1280, !DIExpression(), !1525)
    #dbg_value(ptr addrspace(271) %2, !1279, !DIExpression(DW_OP_plus_uconst, 144, DW_OP_stack_value), !1525)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 148, !dbg !1534
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1534
  %27 = icmp eq i32 %26, 0, !dbg !1548
  br i1 %27, label %41, label %33, !dbg !1549

28:                                               ; preds = %15
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1525)
    #dbg_value(i32 2, !1280, !DIExpression(), !1525)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !1550
    #dbg_value(ptr addrspace(271) %29, !1279, !DIExpression(), !1525)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 148, !dbg !1534
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1534
  %32 = icmp eq i32 %31, 0, !dbg !1551
  br i1 %32, label %46, label %41, !dbg !1552

33:                                               ; preds = %23
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !1553
    #dbg_value(ptr addrspace(271) %34, !1279, !DIExpression(), !1525)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 168, !dbg !1542
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1542
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 24, !dbg !1545
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1545
  %39 = icmp slt i32 %36, %38, !dbg !1554
  %40 = select i1 %39, ptr addrspace(271) %34, ptr addrspace(271) %24, !dbg !1555
  br label %41, !dbg !1555

41:                                               ; preds = %33, %28, %23
  %42 = phi ptr addrspace(271) [ %29, %28 ], [ %40, %33 ], [ %24, %23 ], !dbg !1525
    #dbg_value(ptr addrspace(271) %42, !1278, !DIExpression(), !1525)
    #dbg_value(i32 3, !1280, !DIExpression(), !1525)
    #dbg_value(ptr addrspace(271) %2, !1279, !DIExpression(DW_OP_plus_uconst, 172, DW_OP_stack_value), !1525)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !1534
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1534
  %45 = icmp eq i32 %44, 0, !dbg !1556
  br i1 %45, label %59, label %51, !dbg !1557

46:                                               ; preds = %28
    #dbg_value(ptr addrspace(271) null, !1278, !DIExpression(), !1525)
    #dbg_value(i32 3, !1280, !DIExpression(), !1525)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 172, !dbg !1558
    #dbg_value(ptr addrspace(271) %47, !1279, !DIExpression(), !1525)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !1534
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1534
  %50 = icmp eq i32 %49, 0, !dbg !1559
  br i1 %50, label %86, label %59, !dbg !1560

51:                                               ; preds = %41
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 172, !dbg !1561
    #dbg_value(ptr addrspace(271) %52, !1279, !DIExpression(), !1525)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 196, !dbg !1542
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1542
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !1545
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1545
  %57 = icmp slt i32 %54, %56, !dbg !1562
  %58 = select i1 %57, ptr addrspace(271) %52, ptr addrspace(271) %42, !dbg !1563
  br label %59, !dbg !1563

59:                                               ; preds = %51, %46, %41
  %60 = phi ptr addrspace(271) [ %58, %51 ], [ %47, %46 ], [ %42, %41 ]
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 8, !dbg !1564
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1564
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 12, !dbg !1567
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1567
  %65 = add nsw i32 %64, %62, !dbg !1568
    #dbg_value(i32 %65, !1281, !DIExpression(), !1525)
  %66 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1569
  %67 = tail call i32 @ADXF_Tell(ptr addrspace(271) noundef %66) #7, !dbg !1571
  %68 = icmp slt i32 %67, %65, !dbg !1572
  br i1 %68, label %69, label %86, !dbg !1573

69:                                               ; preds = %59
  tail call void @Movie_WaitRead(i32 noundef %65) #6, !dbg !1574
  br label %86, !dbg !1576

70:                                               ; preds = %13
    #dbg_value(i32 1, !1280, !DIExpression(), !1525)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 116, !dbg !1577
    #dbg_value(ptr addrspace(271) %71, !1279, !DIExpression(), !1525)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 120, !dbg !1578
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1578
  %74 = icmp eq i32 %73, 0, !dbg !1579
  br i1 %74, label %86, label %75, !dbg !1580

75:                                               ; preds = %70
    #dbg_value(i32 2, !1280, !DIExpression(), !1525)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !1581
    #dbg_value(ptr addrspace(271) %76, !1279, !DIExpression(), !1525)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 148, !dbg !1578
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !1578
  %79 = icmp eq i32 %78, 0, !dbg !1582
  br i1 %79, label %86, label %80, !dbg !1583

80:                                               ; preds = %75
    #dbg_value(i32 3, !1280, !DIExpression(), !1525)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 172, !dbg !1584
    #dbg_value(ptr addrspace(271) %81, !1279, !DIExpression(), !1525)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 176, !dbg !1578
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !1578
  %84 = icmp eq i32 %83, 0, !dbg !1585
  %85 = select i1 %84, ptr addrspace(271) %81, ptr addrspace(271) null, !dbg !1586
  br label %86, !dbg !1586

86:                                               ; preds = %80, %46, %13, %70, %75, %69, %59
  %87 = phi ptr addrspace(271) [ %60, %69 ], [ %60, %59 ], [ %85, %80 ], [ %76, %75 ], [ null, %46 ], [ %3, %13 ], [ %71, %70 ], !dbg !1525
    #dbg_value(ptr addrspace(271) %87, !1278, !DIExpression(), !1525)
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !1587
  ret ptr %88, !dbg !1588
}

; Function Attrs: noimplicitfloat
declare !dbg !1589 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1590 dso_local void @Fade_Reset(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1591 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1596 dso_local i32 @ADXF_Tell(ptr addrspace(271) noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Movie_WaitRead(i32 noundef %0) local_unnamed_addr #2 !dbg !1597 {
    #dbg_value(i32 %0, !1599, !DIExpression(), !1601)
  %2 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1602
    #dbg_value(ptr addrspace(271) %2, !1600, !DIExpression(), !1601)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4
  %5 = icmp slt i32 %0, 0
  br label %6, !dbg !1603

6:                                                ; preds = %27, %1
  %7 = load i32, ptr addrspace(271) %3, align 8, !dbg !1604
  %8 = icmp eq i32 %7, 0, !dbg !1607
  br i1 %8, label %19, label %9, !dbg !1608

9:                                                ; preds = %6
  %10 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1609
  %11 = tail call i32 @ADXT_GetStat(ptr addrspace(271) noundef %10) #7, !dbg !1611
  %12 = add i32 %11, -3, !dbg !1612
  %13 = icmp ult i32 %12, 2, !dbg !1612
  br i1 %13, label %14, label %19, !dbg !1612

14:                                               ; preds = %9
  %15 = tail call float @Timer_GetFrames(i32 noundef 0) #7, !dbg !1613
  %16 = fcmp ogt float %15, 4.000000e+00, !dbg !1616
  br i1 %16, label %17, label %19, !dbg !1617

17:                                               ; preds = %14
  %18 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1618
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %18, i32 noundef 1) #7, !dbg !1620
  br label %19, !dbg !1621

19:                                               ; preds = %9, %6, %14, %17
  %20 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1622
  br i1 %5, label %21, label %24, !dbg !1623

21:                                               ; preds = %19
  %22 = tail call i32 @ADXF_GetStat(ptr addrspace(271) noundef %20) #7, !dbg !1624
  %23 = icmp eq i32 %22, 2, !dbg !1625
  br i1 %23, label %27, label %28, !dbg !1626

24:                                               ; preds = %19
  %25 = tail call i32 @ADXF_Tell(ptr addrspace(271) noundef %20) #7, !dbg !1627
  %26 = icmp slt i32 %25, %0, !dbg !1628
  br i1 %26, label %27, label %28, !dbg !1629

27:                                               ; preds = %24, %21
  br label %6, !dbg !1604

28:                                               ; preds = %21, %24
  %29 = load i32, ptr addrspace(271) %3, align 8, !dbg !1630
  %30 = icmp eq i32 %29, 0, !dbg !1632
  br i1 %30, label %33, label %31, !dbg !1633

31:                                               ; preds = %28
  %32 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1634
  tail call void @ADXT_Pause(ptr addrspace(271) noundef %32, i32 noundef 0) #7, !dbg !1636
  br label %33, !dbg !1637

33:                                               ; preds = %31, %28
  ret void, !dbg !1638
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, -2047) i32 @Movie_ReadBuf(ptr noundef captures(address_is_null) %0, ptr noundef readnone captures(none) %1) local_unnamed_addr #2 !dbg !1353 {
    #dbg_value(ptr %0, !1352, !DIExpression(), !1639)
    #dbg_value(ptr %1, !1357, !DIExpression(), !1639)
  %3 = load ptr addrspace(271), ptr @gMovie, align 4, !dbg !1640
    #dbg_value(ptr addrspace(271) %3, !1358, !DIExpression(), !1639)
  %4 = icmp eq ptr %0, null, !dbg !1641
  br i1 %4, label %24, label %5, !dbg !1642

5:                                                ; preds = %2
  tail call void @Movie_WaitRead(i32 noundef -1) #6, !dbg !1643
  %6 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !1644
  %7 = tail call i32 @ADXF_Tell(ptr addrspace(271) noundef %6) #7, !dbg !1645
    #dbg_value(i32 %7, !1359, !DIExpression(), !1639)
  %8 = load ptr addrspace(271), ptr addrspace(271) %3, align 8, !dbg !1646
  %9 = load ptr addrspace(271), ptr %0, align 4, !dbg !1647
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1648
  %11 = tail call i32 @ADXF_ReadNw(ptr addrspace(271) noundef %8, i32 noundef 256, ptr noundef %10) #7, !dbg !1649
    #dbg_value(i32 %11, !1360, !DIExpression(), !1639)
  %12 = icmp eq i32 %11, 0, !dbg !1650
  br i1 %12, label %24, label %13, !dbg !1651

13:                                               ; preds = %5
  tail call void @ADXM_ExecMain() #7, !dbg !1652
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1653
  store i32 1, ptr %14, align 4, !dbg !1654
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1655
  store i32 %7, ptr %15, align 4, !dbg !1656
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1657
  store i32 0, ptr %16, align 4, !dbg !1658
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1659
  store i32 %11, ptr %17, align 4, !dbg !1660
  %18 = shl i32 %11, 11, !dbg !1661
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1662
  store i32 %18, ptr %19, align 4, !dbg !1663
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 204, !dbg !1664
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1665
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1666
  store i32 %21, ptr %22, align 4, !dbg !1667
  %23 = add nsw i32 %21, 1, !dbg !1668
  store i32 %23, ptr addrspace(271) %20, align 4, !dbg !1669
  br label %24, !dbg !1670

24:                                               ; preds = %5, %2, %13
  %25 = phi i32 [ %18, %13 ], [ 0, %2 ], [ 0, %5 ], !dbg !1639
  ret i32 %25, !dbg !1671
}

; Function Attrs: noimplicitfloat
declare !dbg !1672 dso_local i32 @ADXF_ReadNw(ptr addrspace(271) noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1675 dso_local void @ADXM_ExecMain() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1676 dso_local i32 @ADXT_GetStat(ptr addrspace(271) noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1677 dso_local void @ADXT_Pause(ptr addrspace(271) noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1680 dso_local i32 @sceMpegDemuxPss(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #5

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!13}
!llvm.module.flags = !{!64, !65, !66, !67, !68, !69, !70}
!llvm.ident = !{!71}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 251, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/sys/movie.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 12)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 251, type: !3, isLocal: true, isDefinition: true)
!9 = !DIGlobalVariableExpression(var: !10, expr: !DIExpression())
!10 = distinct !DIGlobalVariable(scope: null, file: !2, line: 258, type: !3, isLocal: true, isDefinition: true)
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(scope: null, file: !2, line: 258, type: !3, isLocal: true, isDefinition: true)
!13 = distinct !DICompileUnit(language: DW_LANG_C89, file: !14, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !15, retainedTypes: !26, globals: !58, splitDebugInlining: false, nameTableKind: None)
!14 = !DIFile(filename: "/src/src/sys/movie.c", directory: "/src")
!15 = !{!16}
!16 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !17, line: 8, baseType: !18, size: 32, elements: !19)
!17 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!18 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!19 = !{!20, !21, !22, !23, !24, !25}
!20 = !DIEnumerator(name: "ADX_CH_BGM", value: 0)
!21 = !DIEnumerator(name: "ADX_CH_MAP", value: 1)
!22 = !DIEnumerator(name: "ADX_CH_SE0", value: 2)
!23 = !DIEnumerator(name: "ADX_CH_SE1", value: 3)
!24 = !DIEnumerator(name: "ADX_CH_VOICE0", value: 4)
!25 = !DIEnumerator(name: "ADX_CH_VOICE1", value: 5)
!26 = !{!27, !28, !30, !32, !34}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !29, line: 18, baseType: !18)
!29 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !29, line: 20, baseType: !31)
!31 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !28)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "sceMpegCallback", file: !35, line: 79, baseType: !36)
!35 = !DIFile(filename: "include/sys/movie.h", directory: "/src")
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!37 = !DISubroutineType(types: !38)
!38 = !{!39, !41, !57, !57}
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !29, line: 17, baseType: !40)
!40 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "sceMpeg", file: !35, line: 67, baseType: !43)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sceMpeg", file: !35, line: 56, size: 576, elements: !44)
!44 = !{!45, !46, !47, !48, !51, !52, !53, !54, !55, !56}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !43, file: !35, line: 57, baseType: !39, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !43, file: !35, line: 58, baseType: !39, size: 32, offset: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "frameCount", scope: !43, file: !35, line: 59, baseType: !39, size: 32, offset: 64)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "pts", scope: !43, file: !35, line: 60, baseType: !49, size: 64, offset: 128)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !29, line: 19, baseType: !50)
!50 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "dts", scope: !43, file: !35, line: 61, baseType: !49, size: 64, offset: 192)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !43, file: !35, line: 62, baseType: !30, size: 64, offset: 256)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "pts2nd", scope: !43, file: !35, line: 63, baseType: !49, size: 64, offset: 320)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "dts2nd", scope: !43, file: !35, line: 64, baseType: !49, size: 64, offset: 384)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "flags2nd", scope: !43, file: !35, line: 65, baseType: !30, size: 64, offset: 448)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "sys", scope: !43, file: !35, line: 66, baseType: !27, size: 32, offset: 512)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!58 = !{!0, !7, !9, !11, !59}
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !2, line: 409, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 11)
!64 = !{i32 7, !"Dwarf Version", i32 4}
!65 = !{i32 2, !"Debug Info Version", i32 3}
!66 = !{i32 1, !"wchar_size", i32 2}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"uwtable", i32 2}
!69 = !{i32 1, !"MaxTLSAlign", i32 65536}
!70 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!71 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!72 = distinct !DISubprogram(name: "MovieTag_BuildImage", scope: !2, file: !2, line: 73, type: !73, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !79, keyInstructions: true)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !75, !76, !39, !39, !39, !39}
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 64)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !29, line: 14, baseType: !78)
!78 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!79 = !{!80, !81, !82, !83, !84, !85}
!80 = !DILocalVariable(name: "tags", arg: 1, scope: !72, file: !2, line: 73, type: !75)
!81 = !DILocalVariable(name: "image", arg: 2, scope: !72, file: !2, line: 73, type: !76)
!82 = !DILocalVariable(name: "x", arg: 3, scope: !72, file: !2, line: 73, type: !39)
!83 = !DILocalVariable(name: "y", arg: 4, scope: !72, file: !2, line: 73, type: !39)
!84 = !DILocalVariable(name: "w", arg: 5, scope: !72, file: !2, line: 73, type: !39)
!85 = !DILocalVariable(name: "h", arg: 6, scope: !72, file: !2, line: 73, type: !39)
!86 = !DILocation(line: 0, scope: !72)
!87 = !DILocation(line: 74, column: 5, scope: !72)
!88 = !DILocation(line: 75, column: 1, scope: !72, atomGroup: 1, atomRank: 1)
!89 = distinct !DISubprogram(name: "MovieTag_BuildBlocks", scope: !2, file: !2, line: 83, type: !90, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !92, keyInstructions: true)
!90 = !DISubroutineType(types: !91)
!91 = !{null, !75, !76, !39, !39, !39, !39, !39}
!92 = !{!93, !94, !95, !96, !97, !98, !99, !100, !120, !121, !122, !123, !124}
!93 = !DILocalVariable(name: "tags", arg: 1, scope: !89, file: !2, line: 83, type: !75)
!94 = !DILocalVariable(name: "image", arg: 2, scope: !89, file: !2, line: 83, type: !76)
!95 = !DILocalVariable(name: "step", arg: 3, scope: !89, file: !2, line: 83, type: !39)
!96 = !DILocalVariable(name: "x", arg: 4, scope: !89, file: !2, line: 83, type: !39)
!97 = !DILocalVariable(name: "y", arg: 5, scope: !89, file: !2, line: 83, type: !39)
!98 = !DILocalVariable(name: "w", arg: 6, scope: !89, file: !2, line: 83, type: !39)
!99 = !DILocalVariable(name: "h", arg: 7, scope: !89, file: !2, line: 83, type: !39)
!100 = !DILocalVariable(name: "p", scope: !89, file: !2, line: 84, type: !101)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 32)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "GsQword", file: !103, line: 109, baseType: !104)
!103 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!104 = distinct !DICompositeType(tag: DW_TAG_union_type, name: "GsQword", file: !103, line: 105, size: 128, elements: !105)
!105 = !{!106, !112, !116}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !104, file: !103, line: 106, baseType: !107, size: 128, align: 128)
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "u128", file: !103, line: 9, baseType: !108)
!108 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !103, line: 9, size: 128, align: 128, elements: !109)
!109 = !{!110, !111}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "lo", scope: !108, file: !103, line: 9, baseType: !30, size: 64)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "hi", scope: !108, file: !103, line: 9, baseType: !30, size: 64, offset: 64)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "d", scope: !104, file: !103, line: 107, baseType: !113, size: 128)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 128, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 2)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !104, file: !103, line: 108, baseType: !117, size: 128)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 128, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 4)
!120 = !DILocalVariable(name: "cols", scope: !89, file: !2, line: 85, type: !39)
!121 = !DILocalVariable(name: "rows", scope: !89, file: !2, line: 86, type: !39)
!122 = !DILocalVariable(name: "i", scope: !89, file: !2, line: 87, type: !39)
!123 = !DILocalVariable(name: "j", scope: !89, file: !2, line: 88, type: !39)
!124 = !DILocalVariable(name: "eop", scope: !89, file: !2, line: 89, type: !39)
!125 = !DILocation(line: 0, scope: !89)
!126 = !DILocation(line: 84, column: 35, scope: !89, atomGroup: 1, atomRank: 2)
!127 = !DILocation(line: 85, column: 18, scope: !89, atomGroup: 2, atomRank: 2)
!128 = !DILocalVariable(name: "p", arg: 1, scope: !129, file: !2, line: 126, type: !132)
!129 = distinct !DISubprogram(name: "MovieTag_SetDmaTag", scope: !2, file: !2, line: 126, type: !130, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !133, keyInstructions: true)
!130 = !DISubroutineType(types: !131)
!131 = !{null, !132, !39, !39, !39, !39, !39, !39}
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!133 = !{!128, !134, !135, !136, !137, !138, !139}
!134 = !DILocalVariable(name: "spr", arg: 2, scope: !129, file: !2, line: 126, type: !39)
!135 = !DILocalVariable(name: "addr", arg: 3, scope: !129, file: !2, line: 126, type: !39)
!136 = !DILocalVariable(name: "irq", arg: 4, scope: !129, file: !2, line: 126, type: !39)
!137 = !DILocalVariable(name: "id", arg: 5, scope: !129, file: !2, line: 126, type: !39)
!138 = !DILocalVariable(name: "pce", arg: 6, scope: !129, file: !2, line: 126, type: !39)
!139 = !DILocalVariable(name: "qwc", arg: 7, scope: !129, file: !2, line: 126, type: !39)
!140 = !DILocation(line: 0, scope: !129, inlinedAt: !141)
!141 = distinct !DILocation(line: 91, column: 5, scope: !89)
!142 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !141, atomGroup: 1, atomRank: 1)
!143 = !DILocation(line: 92, column: 6, scope: !89, atomGroup: 4, atomRank: 2)
!144 = !DILocation(line: 93, column: 24, scope: !89)
!145 = !DILocalVariable(name: "p", arg: 1, scope: !146, file: !2, line: 132, type: !75)
!146 = distinct !DISubprogram(name: "MovieTag_SetGifTag", scope: !2, file: !2, line: 132, type: !147, scopeLine: 132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !149, keyInstructions: true)
!147 = !DISubroutineType(types: !148)
!148 = !{null, !75, !30, !39, !39, !39, !39, !39, !39}
!149 = !{!145, !150, !151, !152, !153, !154, !155, !156}
!150 = !DILocalVariable(name: "regs", arg: 2, scope: !146, file: !2, line: 132, type: !30)
!151 = !DILocalVariable(name: "nreg", arg: 3, scope: !146, file: !2, line: 132, type: !39)
!152 = !DILocalVariable(name: "flg", arg: 4, scope: !146, file: !2, line: 132, type: !39)
!153 = !DILocalVariable(name: "prim", arg: 5, scope: !146, file: !2, line: 132, type: !39)
!154 = !DILocalVariable(name: "pre", arg: 6, scope: !146, file: !2, line: 132, type: !39)
!155 = !DILocalVariable(name: "eop", arg: 7, scope: !146, file: !2, line: 132, type: !39)
!156 = !DILocalVariable(name: "nloop", arg: 8, scope: !146, file: !2, line: 132, type: !39)
!157 = !DILocation(line: 0, scope: !146, inlinedAt: !158)
!158 = distinct !DILocation(line: 93, column: 5, scope: !89)
!159 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !158, atomGroup: 1, atomRank: 1)
!160 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !158)
!161 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !158, atomGroup: 2, atomRank: 1)
!162 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !158)
!163 = !DILocation(line: 94, column: 6, scope: !89, atomGroup: 5, atomRank: 2)
!164 = !DILocation(line: 95, column: 27, scope: !89)
!165 = !DILocalVariable(name: "p", arg: 1, scope: !166, file: !2, line: 148, type: !75)
!166 = distinct !DISubprogram(name: "MovieTag_SetBitBltBuf", scope: !2, file: !2, line: 148, type: !167, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !169, keyInstructions: true)
!167 = !DISubroutineType(types: !168)
!168 = !{null, !75, !39, !39, !39}
!169 = !{!165, !170, !171, !172}
!170 = !DILocalVariable(name: "dbp", arg: 2, scope: !166, file: !2, line: 148, type: !39)
!171 = !DILocalVariable(name: "dbw", arg: 3, scope: !166, file: !2, line: 148, type: !39)
!172 = !DILocalVariable(name: "dpsm", arg: 4, scope: !166, file: !2, line: 148, type: !39)
!173 = !DILocation(line: 0, scope: !166, inlinedAt: !174)
!174 = distinct !DILocation(line: 95, column: 5, scope: !89)
!175 = !DILocalVariable(name: "p", arg: 1, scope: !176, file: !2, line: 140, type: !75)
!176 = distinct !DISubprogram(name: "MovieTag_SetReg", scope: !2, file: !2, line: 140, type: !177, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !179, keyInstructions: true)
!177 = !DISubroutineType(types: !178)
!178 = !{null, !75, !39, !30}
!179 = !{!175, !180, !181}
!180 = !DILocalVariable(name: "reg", arg: 2, scope: !176, file: !2, line: 140, type: !39)
!181 = !DILocalVariable(name: "value", arg: 3, scope: !176, file: !2, line: 140, type: !30)
!182 = !DILocation(line: 0, scope: !176, inlinedAt: !183)
!183 = distinct !DILocation(line: 149, column: 5, scope: !166, inlinedAt: !174)
!184 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !183)
!185 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !183, atomGroup: 1, atomRank: 1)
!186 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !183)
!187 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !183, atomGroup: 4, atomRank: 1)
!188 = !DILocation(line: 96, column: 6, scope: !89, atomGroup: 6, atomRank: 2)
!189 = !DILocation(line: 97, column: 24, scope: !89)
!190 = !DILocalVariable(name: "p", arg: 1, scope: !191, file: !2, line: 158, type: !75)
!191 = distinct !DISubprogram(name: "MovieTag_SetTrxReg", scope: !2, file: !2, line: 158, type: !192, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !194, keyInstructions: true)
!192 = !DISubroutineType(types: !193)
!193 = !{null, !75, !39, !39}
!194 = !{!190, !195, !196}
!195 = !DILocalVariable(name: "w", arg: 2, scope: !191, file: !2, line: 158, type: !39)
!196 = !DILocalVariable(name: "h", arg: 3, scope: !191, file: !2, line: 158, type: !39)
!197 = !DILocation(line: 0, scope: !191, inlinedAt: !198)
!198 = distinct !DILocation(line: 97, column: 5, scope: !89)
!199 = !DILocation(line: 0, scope: !176, inlinedAt: !200)
!200 = distinct !DILocation(line: 159, column: 5, scope: !191, inlinedAt: !198)
!201 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !200)
!202 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !200, atomGroup: 1, atomRank: 1)
!203 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !200)
!204 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !200, atomGroup: 4, atomRank: 1)
!205 = !DILocation(line: 98, column: 6, scope: !89, atomGroup: 7, atomRank: 2)
!206 = !DILocation(line: 99, column: 19, scope: !207, atomGroup: 33, atomRank: 1)
!207 = distinct !DILexicalBlock(scope: !89, file: !2, line: 99, column: 5)
!208 = !DILocation(line: 99, column: 5, scope: !89, atomGroup: 34, atomRank: 1)
!209 = !DILocation(line: 86, column: 18, scope: !89, atomGroup: 3, atomRank: 2)
!210 = !DILocation(line: 99, column: 19, scope: !207, atomGroup: 9, atomRank: 1)
!211 = !DILocation(line: 100, column: 9, scope: !212, atomGroup: 32, atomRank: 1)
!212 = distinct !DILexicalBlock(scope: !207, file: !2, line: 99, column: 32)
!213 = !DILocation(line: 101, column: 22, scope: !214, atomGroup: 15, atomRank: 2)
!214 = distinct !DILexicalBlock(scope: !215, file: !2, line: 100, column: 36)
!215 = distinct !DILexicalBlock(scope: !212, file: !2, line: 100, column: 9)
!216 = !DILocation(line: 101, column: 35, scope: !214, atomGroup: 15, atomRank: 1)
!217 = !DILocation(line: 102, column: 32, scope: !214)
!218 = !DILocation(line: 0, scope: !129, inlinedAt: !219)
!219 = distinct !DILocation(line: 102, column: 13, scope: !214)
!220 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !219, atomGroup: 1, atomRank: 1)
!221 = !DILocation(line: 103, column: 14, scope: !214, atomGroup: 16, atomRank: 2)
!222 = !DILocation(line: 104, column: 32, scope: !214)
!223 = !DILocation(line: 0, scope: !146, inlinedAt: !224)
!224 = distinct !DILocation(line: 104, column: 13, scope: !214)
!225 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !224, atomGroup: 1, atomRank: 1)
!226 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !224)
!227 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !224, atomGroup: 2, atomRank: 1)
!228 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !224)
!229 = !DILocation(line: 105, column: 14, scope: !214, atomGroup: 17, atomRank: 2)
!230 = !DILocation(line: 106, column: 32, scope: !214)
!231 = !DILocalVariable(name: "p", arg: 1, scope: !232, file: !2, line: 153, type: !75)
!232 = distinct !DISubprogram(name: "MovieTag_SetTrxPos", scope: !2, file: !2, line: 153, type: !167, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !233, keyInstructions: true)
!233 = !{!231, !234, !235, !236}
!234 = !DILocalVariable(name: "dir", arg: 2, scope: !232, file: !2, line: 153, type: !39)
!235 = !DILocalVariable(name: "x", arg: 3, scope: !232, file: !2, line: 153, type: !39)
!236 = !DILocalVariable(name: "y", arg: 4, scope: !232, file: !2, line: 153, type: !39)
!237 = !DILocation(line: 0, scope: !232, inlinedAt: !238)
!238 = distinct !DILocation(line: 106, column: 13, scope: !214)
!239 = !DILocation(line: 154, column: 50, scope: !232, inlinedAt: !238)
!240 = !DILocation(line: 154, column: 57, scope: !232, inlinedAt: !238)
!241 = !DILocation(line: 154, column: 64, scope: !232, inlinedAt: !238)
!242 = !DILocation(line: 0, scope: !176, inlinedAt: !243)
!243 = distinct !DILocation(line: 154, column: 5, scope: !232, inlinedAt: !238)
!244 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !243)
!245 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !243, atomGroup: 1, atomRank: 1)
!246 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !243)
!247 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !243, atomGroup: 4, atomRank: 1)
!248 = !DILocation(line: 107, column: 14, scope: !214, atomGroup: 18, atomRank: 2)
!249 = !DILocation(line: 108, column: 32, scope: !214)
!250 = !DILocalVariable(name: "p", arg: 1, scope: !251, file: !2, line: 163, type: !75)
!251 = distinct !DISubprogram(name: "MovieTag_SetTrxDir", scope: !2, file: !2, line: 163, type: !252, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !254, keyInstructions: true)
!252 = !DISubroutineType(types: !253)
!253 = !{null, !75, !39}
!254 = !{!250, !255}
!255 = !DILocalVariable(name: "dir", arg: 2, scope: !251, file: !2, line: 163, type: !39)
!256 = !DILocation(line: 0, scope: !251, inlinedAt: !257)
!257 = distinct !DILocation(line: 108, column: 13, scope: !214)
!258 = !DILocation(line: 0, scope: !176, inlinedAt: !259)
!259 = distinct !DILocation(line: 164, column: 5, scope: !251, inlinedAt: !257)
!260 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !259)
!261 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !259, atomGroup: 1, atomRank: 1)
!262 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !259)
!263 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !259, atomGroup: 4, atomRank: 1)
!264 = !DILocation(line: 109, column: 14, scope: !214, atomGroup: 19, atomRank: 2)
!265 = !DILocation(line: 110, column: 32, scope: !214)
!266 = !DILocation(line: 0, scope: !146, inlinedAt: !267)
!267 = distinct !DILocation(line: 110, column: 13, scope: !214)
!268 = !DILocation(line: 133, column: 24, scope: !146, inlinedAt: !267, atomGroup: 1, atomRank: 2)
!269 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !267, atomGroup: 1, atomRank: 1)
!270 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !267)
!271 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !267, atomGroup: 2, atomRank: 1)
!272 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !267)
!273 = !DILocation(line: 111, column: 14, scope: !214, atomGroup: 20, atomRank: 2)
!274 = !DILocation(line: 113, column: 32, scope: !214)
!275 = !DILocation(line: 113, column: 45, scope: !214)
!276 = !DILocation(line: 0, scope: !129, inlinedAt: !277)
!277 = distinct !DILocation(line: 113, column: 13, scope: !214)
!278 = !DILocation(line: 127, column: 30, scope: !129, inlinedAt: !277)
!279 = !DILocation(line: 127, column: 49, scope: !129, inlinedAt: !277)
!280 = !DILocation(line: 128, column: 32, scope: !129, inlinedAt: !277, atomGroup: 1, atomRank: 2)
!281 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !277, atomGroup: 1, atomRank: 1)
!282 = !DILocation(line: 117, column: 14, scope: !214, atomGroup: 21, atomRank: 2)
!283 = !DILocation(line: 118, column: 19, scope: !214, atomGroup: 22, atomRank: 2)
!284 = !DILocation(line: 100, column: 32, scope: !215, atomGroup: 23, atomRank: 2)
!285 = !DILocation(line: 100, column: 23, scope: !215, atomGroup: 12, atomRank: 1)
!286 = !DILocation(line: 100, column: 9, scope: !212, atomGroup: 13, atomRank: 1)
!287 = distinct !{!287, !288, !289}
!288 = !DILocation(line: 100, column: 9, scope: !212)
!289 = !DILocation(line: 119, column: 9, scope: !212)
!290 = !DILocation(line: 99, column: 28, scope: !207, atomGroup: 25, atomRank: 2)
!291 = !DILocation(line: 99, column: 5, scope: !89, atomGroup: 10, atomRank: 1)
!292 = distinct !{!292, !293, !294}
!293 = !DILocation(line: 99, column: 5, scope: !89)
!294 = !DILocation(line: 120, column: 5, scope: !89)
!295 = !DILocation(line: 98, column: 6, scope: !89, atomGroup: 7, atomRank: 1)
!296 = !DILocation(line: 121, column: 24, scope: !89)
!297 = !DILocation(line: 0, scope: !129, inlinedAt: !298)
!298 = distinct !DILocation(line: 121, column: 5, scope: !89)
!299 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !298, atomGroup: 1, atomRank: 1)
!300 = !DILocation(line: 123, column: 1, scope: !89, atomGroup: 28, atomRank: 1)
!301 = distinct !DISubprogram(name: "MovieTag_BuildFill", scope: !2, file: !2, line: 78, type: !73, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !302, keyInstructions: true)
!302 = !{!303, !304, !305, !306, !307, !308}
!303 = !DILocalVariable(name: "tags", arg: 1, scope: !301, file: !2, line: 78, type: !75)
!304 = !DILocalVariable(name: "image", arg: 2, scope: !301, file: !2, line: 78, type: !76)
!305 = !DILocalVariable(name: "x", arg: 3, scope: !301, file: !2, line: 78, type: !39)
!306 = !DILocalVariable(name: "y", arg: 4, scope: !301, file: !2, line: 78, type: !39)
!307 = !DILocalVariable(name: "w", arg: 5, scope: !301, file: !2, line: 78, type: !39)
!308 = !DILocalVariable(name: "h", arg: 6, scope: !301, file: !2, line: 78, type: !39)
!309 = !DILocation(line: 0, scope: !301)
!310 = !DILocation(line: 79, column: 5, scope: !301)
!311 = !DILocation(line: 80, column: 1, scope: !301, atomGroup: 1, atomRank: 1)
!312 = !DILocation(line: 0, scope: !129)
!313 = !DILocation(line: 127, column: 11, scope: !129)
!314 = !DILocation(line: 127, column: 20, scope: !129)
!315 = !DILocation(line: 127, column: 41, scope: !129)
!316 = !DILocation(line: 127, column: 30, scope: !129)
!317 = !DILocation(line: 127, column: 49, scope: !129)
!318 = !DILocation(line: 127, column: 27, scope: !129)
!319 = !DILocation(line: 127, column: 59, scope: !129)
!320 = !DILocation(line: 127, column: 73, scope: !129)
!321 = !DILocation(line: 127, column: 56, scope: !129)
!322 = !DILocation(line: 127, column: 83, scope: !129)
!323 = !DILocation(line: 127, column: 96, scope: !129)
!324 = !DILocation(line: 127, column: 80, scope: !129)
!325 = !DILocation(line: 128, column: 11, scope: !129)
!326 = !DILocation(line: 128, column: 25, scope: !129)
!327 = !DILocation(line: 127, column: 103, scope: !129)
!328 = !DILocation(line: 128, column: 34, scope: !129)
!329 = !DILocation(line: 128, column: 32, scope: !129, atomGroup: 1, atomRank: 2)
!330 = !DILocation(line: 127, column: 8, scope: !129, atomGroup: 1, atomRank: 1)
!331 = !DILocation(line: 129, column: 1, scope: !129, atomGroup: 2, atomRank: 1)
!332 = !DILocation(line: 0, scope: !146)
!333 = !DILocation(line: 133, column: 17, scope: !146)
!334 = !DILocation(line: 133, column: 24, scope: !146, atomGroup: 1, atomRank: 2)
!335 = !DILocation(line: 133, column: 10, scope: !146, atomGroup: 1, atomRank: 1)
!336 = !DILocation(line: 134, column: 17, scope: !146)
!337 = !DILocation(line: 134, column: 32, scope: !146)
!338 = !DILocation(line: 134, column: 46, scope: !146)
!339 = !DILocation(line: 134, column: 61, scope: !146)
!340 = !DILocation(line: 134, column: 24, scope: !146)
!341 = !DILocation(line: 134, column: 39, scope: !146)
!342 = !DILocation(line: 134, column: 53, scope: !146, atomGroup: 2, atomRank: 2)
!343 = !DILocation(line: 134, column: 5, scope: !146)
!344 = !DILocation(line: 134, column: 10, scope: !146, atomGroup: 2, atomRank: 1)
!345 = !DILocation(line: 135, column: 5, scope: !146)
!346 = !DILocation(line: 137, column: 1, scope: !146, atomGroup: 5, atomRank: 1)
!347 = !DILocation(line: 0, scope: !166)
!348 = !DILocation(line: 149, column: 31, scope: !166)
!349 = !DILocation(line: 149, column: 41, scope: !166)
!350 = !DILocation(line: 149, column: 51, scope: !166)
!351 = !DILocation(line: 149, column: 60, scope: !166)
!352 = !DILocation(line: 149, column: 70, scope: !166)
!353 = !DILocation(line: 149, column: 79, scope: !166)
!354 = !DILocation(line: 149, column: 48, scope: !166)
!355 = !DILocation(line: 149, column: 67, scope: !166)
!356 = !DILocation(line: 0, scope: !176, inlinedAt: !357)
!357 = distinct !DILocation(line: 149, column: 5, scope: !166)
!358 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !357)
!359 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !357, atomGroup: 1, atomRank: 1)
!360 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !357)
!361 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !357, atomGroup: 4, atomRank: 1)
!362 = !DILocation(line: 150, column: 1, scope: !166, atomGroup: 1, atomRank: 1)
!363 = !DILocation(line: 0, scope: !191)
!364 = !DILocation(line: 159, column: 31, scope: !191)
!365 = !DILocation(line: 159, column: 38, scope: !191)
!366 = !DILocation(line: 159, column: 47, scope: !191)
!367 = !DILocation(line: 159, column: 45, scope: !191)
!368 = !DILocation(line: 0, scope: !176, inlinedAt: !369)
!369 = distinct !DILocation(line: 159, column: 5, scope: !191)
!370 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !369)
!371 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !369, atomGroup: 1, atomRank: 1)
!372 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !369)
!373 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !369, atomGroup: 4, atomRank: 1)
!374 = !DILocation(line: 160, column: 1, scope: !191, atomGroup: 1, atomRank: 1)
!375 = !DILocation(line: 0, scope: !232)
!376 = !DILocation(line: 154, column: 31, scope: !232)
!377 = !DILocation(line: 154, column: 40, scope: !232)
!378 = !DILocation(line: 154, column: 50, scope: !232)
!379 = !DILocation(line: 154, column: 57, scope: !232)
!380 = !DILocation(line: 154, column: 67, scope: !232)
!381 = !DILocation(line: 154, column: 74, scope: !232)
!382 = !DILocation(line: 154, column: 47, scope: !232)
!383 = !DILocation(line: 154, column: 64, scope: !232)
!384 = !DILocation(line: 0, scope: !176, inlinedAt: !385)
!385 = distinct !DILocation(line: 154, column: 5, scope: !232)
!386 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !385)
!387 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !385, atomGroup: 1, atomRank: 1)
!388 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !385)
!389 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !385, atomGroup: 4, atomRank: 1)
!390 = !DILocation(line: 155, column: 1, scope: !232, atomGroup: 1, atomRank: 1)
!391 = !DILocation(line: 0, scope: !251)
!392 = !DILocation(line: 164, column: 30, scope: !251)
!393 = !DILocation(line: 0, scope: !176, inlinedAt: !394)
!394 = distinct !DILocation(line: 164, column: 5, scope: !251)
!395 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !394)
!396 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !394, atomGroup: 1, atomRank: 1)
!397 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !394)
!398 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !394, atomGroup: 4, atomRank: 1)
!399 = !DILocation(line: 165, column: 1, scope: !251, atomGroup: 1, atomRank: 1)
!400 = !DILocation(line: 0, scope: !176)
!401 = !DILocation(line: 141, column: 5, scope: !176)
!402 = !DILocation(line: 141, column: 10, scope: !176, atomGroup: 1, atomRank: 1)
!403 = !DILocation(line: 144, column: 5, scope: !176)
!404 = !DILocation(line: 144, column: 10, scope: !176, atomGroup: 4, atomRank: 1)
!405 = !DILocation(line: 145, column: 1, scope: !176, atomGroup: 5, atomRank: 1)
!406 = distinct !DISubprogram(name: "MovieTag_Send", scope: !2, file: !2, line: 168, type: !407, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !409, keyInstructions: true)
!407 = !DISubroutineType(types: !408)
!408 = !{null, !75}
!409 = !{!410}
!410 = !DILocalVariable(name: "tags", arg: 1, scope: !406, file: !2, line: 168, type: !75)
!411 = !DILocation(line: 0, scope: !406)
!412 = !DILocation(line: 170, column: 53, scope: !406, atomGroup: 1, atomRank: 2)
!413 = !DILocation(line: 170, column: 51, scope: !406, atomGroup: 1, atomRank: 1)
!414 = !DILocation(line: 174, column: 51, scope: !406, atomGroup: 2, atomRank: 1)
!415 = !DILocation(line: 175, column: 6, scope: !406)
!416 = !DILocation(line: 175, column: 22, scope: !406, atomGroup: 3, atomRank: 1)
!417 = !DILocation(line: 176, column: 1, scope: !406, atomGroup: 4, atomRank: 1)
!418 = !DISubprogram(name: "Port_DmaChcr", scope: !2, file: !2, line: 58, type: !419, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!419 = !DISubroutineType(types: !420)
!420 = !{!421, !39}
!421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!422 = distinct !DISubprogram(name: "Movie_Init", scope: !2, file: !2, line: 179, type: !423, scopeLine: 179, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, keyInstructions: true)
!423 = !DISubroutineType(types: !424)
!424 = !{null}
!425 = !DILocation(line: 180, column: 5, scope: !422)
!426 = !DILocation(line: 181, column: 1, scope: !422, atomGroup: 1, atomRank: 1)
!427 = !DISubprogram(name: "sceMpegInit", scope: !2, file: !2, line: 15, type: !428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!428 = !DISubroutineType(types: !429)
!429 = !{!39}
!430 = distinct !DISubprogram(name: "Movie_Term", scope: !2, file: !2, line: 184, type: !423, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, keyInstructions: true)
!431 = !DILocation(line: 185, column: 5, scope: !430)
!432 = !DILocation(line: 186, column: 1, scope: !430, atomGroup: 1, atomRank: 1)
!433 = distinct !DISubprogram(name: "Movie_Close", scope: !2, file: !2, line: 226, type: !423, scopeLine: 226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !434, keyInstructions: true)
!434 = !{!435, !474, !476}
!435 = !DILocalVariable(name: "m", scope: !433, file: !2, line: 227, type: !436)
!436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !437, size: 32)
!437 = !DIDerivedType(tag: DW_TAG_typedef, name: "Movie", file: !35, line: 118, baseType: !438)
!438 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Movie", file: !35, line: 100, size: 1984, elements: !439)
!439 = !{!440, !443, !445, !446, !447, !448, !461, !462, !463, !464, !465, !468, !469, !470, !471, !472, !473}
!440 = !DIDerivedType(tag: DW_TAG_member, name: "adxf", scope: !438, file: !35, line: 101, baseType: !441, size: 32)
!441 = !DIDerivedType(tag: DW_TAG_typedef, name: "ADXF", file: !442, line: 23, baseType: !27)
!442 = !DIFile(filename: "include/sys/file.h", directory: "/src")
!443 = !DIDerivedType(tag: DW_TAG_member, name: "adxt", scope: !438, file: !35, line: 102, baseType: !444, size: 32, offset: 32)
!444 = !DIDerivedType(tag: DW_TAG_typedef, name: "ADXT_HN", file: !442, line: 24, baseType: !27)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "audioOn", scope: !438, file: !35, line: 103, baseType: !39, size: 32, offset: 64)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !438, file: !35, line: 104, baseType: !39, size: 32, offset: 96)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "mpeg", scope: !438, file: !35, line: 105, baseType: !42, size: 576, offset: 128)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !438, file: !35, line: 106, baseType: !449, size: 896, offset: 704)
!449 = !DICompositeType(tag: DW_TAG_array_type, baseType: !450, size: 896, elements: !118)
!450 = !DIDerivedType(tag: DW_TAG_typedef, name: "MovieBuf", file: !35, line: 97, baseType: !451)
!451 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MovieBuf", file: !35, line: 89, size: 224, elements: !452)
!452 = !{!453, !455, !456, !457, !458, !459, !460}
!453 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !451, file: !35, line: 90, baseType: !454, size: 32)
!454 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !451, file: !35, line: 91, baseType: !39, size: 32, offset: 32)
!456 = !DIDerivedType(tag: DW_TAG_member, name: "startSct", scope: !451, file: !35, line: 92, baseType: !39, size: 32, offset: 64)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "sectors", scope: !451, file: !35, line: 93, baseType: !39, size: 32, offset: 96)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "bytes", scope: !451, file: !35, line: 94, baseType: !39, size: 32, offset: 128)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !451, file: !35, line: 95, baseType: !39, size: 32, offset: 160)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !451, file: !35, line: 96, baseType: !39, size: 32, offset: 192)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "unkC8", scope: !438, file: !35, line: 107, baseType: !39, size: 32, offset: 1600)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !438, file: !35, line: 108, baseType: !39, size: 32, offset: 1632)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "rgb", scope: !438, file: !35, line: 109, baseType: !454, size: 32, offset: 1664)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "rgbSize", scope: !438, file: !35, line: 110, baseType: !39, size: 32, offset: 1696)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "tags", scope: !438, file: !35, line: 111, baseType: !466, size: 64, offset: 1728)
!466 = !DICompositeType(tag: DW_TAG_array_type, baseType: !467, size: 64, elements: !114)
!467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "tagSize", scope: !438, file: !35, line: 112, baseType: !39, size: 32, offset: 1792)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !438, file: !35, line: 113, baseType: !454, size: 32, offset: 1824)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "workSize", scope: !438, file: !35, line: 114, baseType: !39, size: 32, offset: 1856)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "es", scope: !438, file: !35, line: 115, baseType: !454, size: 32, offset: 1888)
!472 = !DIDerivedType(tag: DW_TAG_member, name: "esSize", scope: !438, file: !35, line: 116, baseType: !39, size: 32, offset: 1920)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "unkF4", scope: !438, file: !35, line: 117, baseType: !39, size: 32, offset: 1952)
!474 = !DILocalVariable(name: "buf", scope: !433, file: !2, line: 228, type: !475)
!475 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !450, size: 32)
!476 = !DILocalVariable(name: "i", scope: !433, file: !2, line: 229, type: !39)
!477 = !DILocation(line: 227, column: 32, scope: !433, atomGroup: 1, atomRank: 2)
!478 = !DILocation(line: 0, scope: !433)
!479 = !DILocation(line: 231, column: 11, scope: !480, atomGroup: 2, atomRank: 2)
!480 = distinct !DILexicalBlock(scope: !433, file: !2, line: 231, column: 9)
!481 = !DILocation(line: 231, column: 11, scope: !480, atomGroup: 2, atomRank: 1)
!482 = !DILocation(line: 232, column: 9, scope: !483)
!483 = distinct !DILexicalBlock(scope: !480, file: !2, line: 231, column: 17)
!484 = !DILocation(line: 233, column: 26, scope: !483)
!485 = !DILocation(line: 233, column: 22, scope: !483)
!486 = !DILocation(line: 233, column: 9, scope: !483)
!487 = !DILocation(line: 234, column: 9, scope: !483)
!488 = !DILocation(line: 235, column: 23, scope: !483)
!489 = !DILocation(line: 235, column: 9, scope: !483)
!490 = !DILocation(line: 236, column: 22, scope: !483)
!491 = !DILocation(line: 236, column: 19, scope: !483)
!492 = !DILocation(line: 236, column: 9, scope: !483)
!493 = !DILocation(line: 237, column: 22, scope: !483)
!494 = !DILocation(line: 237, column: 19, scope: !483)
!495 = !DILocation(line: 237, column: 9, scope: !483)
!496 = !DILocation(line: 238, column: 19, scope: !483)
!497 = !DILocation(line: 238, column: 9, scope: !483)
!498 = !DILocation(line: 239, column: 22, scope: !483)
!499 = !DILocation(line: 239, column: 19, scope: !483)
!500 = !DILocation(line: 239, column: 9, scope: !483)
!501 = !DILocation(line: 240, column: 22, scope: !483)
!502 = !DILocation(line: 240, column: 19, scope: !483)
!503 = !DILocation(line: 240, column: 9, scope: !483)
!504 = !DILocation(line: 241, column: 30, scope: !483)
!505 = !DILocation(line: 242, column: 28, scope: !506)
!506 = distinct !DILexicalBlock(scope: !507, file: !2, line: 241, column: 54)
!507 = distinct !DILexicalBlock(scope: !483, file: !2, line: 241, column: 9)
!508 = !DILocation(line: 242, column: 23, scope: !506)
!509 = !DILocation(line: 242, column: 13, scope: !506)
!510 = !DILocation(line: 241, column: 50, scope: !507, atomGroup: 8, atomRank: 2)
!511 = !DILocation(line: 241, column: 50, scope: !507, atomGroup: 38, atomRank: 2)
!512 = !DILocation(line: 241, column: 50, scope: !507, atomGroup: 42, atomRank: 2)
!513 = !DILocation(line: 244, column: 19, scope: !483)
!514 = !DILocation(line: 244, column: 9, scope: !483)
!515 = !DILocation(line: 245, column: 16, scope: !483, atomGroup: 10, atomRank: 1)
!516 = !DILocation(line: 246, column: 5, scope: !483)
!517 = !DILocation(line: 247, column: 1, scope: !433, atomGroup: 11, atomRank: 1)
!518 = distinct !DISubprogram(name: "Movie_Open", scope: !2, file: !2, line: 189, type: !519, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !522, keyInstructions: true)
!519 = !DISubroutineType(types: !520)
!520 = !{null, !521, !521}
!521 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!522 = !{!523, !524, !525, !526, !527, !528}
!523 = !DILocalVariable(name: "pss", arg: 1, scope: !518, file: !2, line: 189, type: !521)
!524 = !DILocalVariable(name: "adx", arg: 2, scope: !518, file: !2, line: 189, type: !521)
!525 = !DILocalVariable(name: "adxf", scope: !518, file: !2, line: 190, type: !441)
!526 = !DILocalVariable(name: "m", scope: !518, file: !2, line: 191, type: !436)
!527 = !DILocalVariable(name: "buf", scope: !518, file: !2, line: 192, type: !475)
!528 = !DILocalVariable(name: "i", scope: !518, file: !2, line: 193, type: !39)
!529 = !DILocation(line: 0, scope: !518)
!530 = !DILocation(line: 195, column: 5, scope: !518)
!531 = !DILocation(line: 196, column: 16, scope: !532, atomGroup: 1, atomRank: 2)
!532 = distinct !DILexicalBlock(scope: !518, file: !2, line: 195, column: 8)
!533 = !DILocation(line: 197, column: 19, scope: !518, atomGroup: 2, atomRank: 1)
!534 = !DILocation(line: 197, column: 5, scope: !532, atomGroup: 3, atomRank: 1)
!535 = distinct !{!535, !530, !536}
!536 = !DILocation(line: 197, column: 23, scope: !518)
!537 = !DILocation(line: 198, column: 5, scope: !518)
!538 = !DILocation(line: 199, column: 14, scope: !518, atomGroup: 4, atomRank: 3)
!539 = !DILocation(line: 199, column: 14, scope: !518, atomGroup: 4, atomRank: 2)
!540 = !DILocation(line: 199, column: 12, scope: !518, atomGroup: 4, atomRank: 1)
!541 = !DILocation(line: 200, column: 5, scope: !518)
!542 = !DILocation(line: 201, column: 9, scope: !518, atomGroup: 5, atomRank: 2)
!543 = !DILocation(line: 202, column: 13, scope: !518, atomGroup: 6, atomRank: 1)
!544 = !DILocation(line: 203, column: 41, scope: !518, atomGroup: 7, atomRank: 2)
!545 = !DILocation(line: 203, column: 8, scope: !518)
!546 = !DILocation(line: 203, column: 13, scope: !518, atomGroup: 7, atomRank: 1)
!547 = !DILocation(line: 204, column: 8, scope: !518)
!548 = !DILocation(line: 204, column: 16, scope: !518, atomGroup: 8, atomRank: 1)
!549 = !DILocation(line: 205, column: 8, scope: !518)
!550 = !DILocation(line: 205, column: 16, scope: !518, atomGroup: 9, atomRank: 1)
!551 = !DILocation(line: 206, column: 8, scope: !518)
!552 = !DILocation(line: 206, column: 17, scope: !518, atomGroup: 10, atomRank: 1)
!553 = !DILocation(line: 207, column: 8, scope: !518)
!554 = !DILocation(line: 207, column: 15, scope: !518, atomGroup: 11, atomRank: 1)
!555 = !DILocation(line: 208, column: 14, scope: !518, atomGroup: 12, atomRank: 3)
!556 = !DILocation(line: 208, column: 14, scope: !518, atomGroup: 12, atomRank: 2)
!557 = !DILocation(line: 208, column: 8, scope: !518)
!558 = !DILocation(line: 208, column: 12, scope: !518, atomGroup: 12, atomRank: 1)
!559 = !DILocation(line: 209, column: 32, scope: !518)
!560 = !DILocation(line: 209, column: 18, scope: !518, atomGroup: 13, atomRank: 3)
!561 = !DILocation(line: 209, column: 18, scope: !518, atomGroup: 13, atomRank: 2)
!562 = !DILocation(line: 209, column: 8, scope: !518)
!563 = !DILocation(line: 209, column: 16, scope: !518, atomGroup: 13, atomRank: 1)
!564 = !DILocation(line: 210, column: 32, scope: !518)
!565 = !DILocation(line: 210, column: 18, scope: !518, atomGroup: 14, atomRank: 3)
!566 = !DILocation(line: 210, column: 18, scope: !518, atomGroup: 14, atomRank: 2)
!567 = !DILocation(line: 210, column: 5, scope: !518)
!568 = !DILocation(line: 210, column: 16, scope: !518, atomGroup: 14, atomRank: 1)
!569 = !DILocation(line: 211, column: 29, scope: !518)
!570 = !DILocation(line: 211, column: 15, scope: !518, atomGroup: 15, atomRank: 3)
!571 = !DILocation(line: 211, column: 15, scope: !518, atomGroup: 15, atomRank: 2)
!572 = !DILocation(line: 211, column: 8, scope: !518)
!573 = !DILocation(line: 211, column: 13, scope: !518, atomGroup: 15, atomRank: 1)
!574 = !DILocation(line: 212, column: 27, scope: !518)
!575 = !DILocation(line: 212, column: 13, scope: !518, atomGroup: 16, atomRank: 3)
!576 = !DILocation(line: 212, column: 13, scope: !518, atomGroup: 16, atomRank: 2)
!577 = !DILocation(line: 212, column: 8, scope: !518)
!578 = !DILocation(line: 212, column: 11, scope: !518, atomGroup: 16, atomRank: 1)
!579 = !DILocation(line: 213, column: 26, scope: !518)
!580 = !DILocation(line: 214, column: 21, scope: !581, atomGroup: 21, atomRank: 3)
!581 = distinct !DILexicalBlock(scope: !582, file: !2, line: 213, column: 50)
!582 = distinct !DILexicalBlock(scope: !518, file: !2, line: 213, column: 5)
!583 = !DILocation(line: 214, column: 21, scope: !581, atomGroup: 21, atomRank: 2)
!584 = !DILocation(line: 214, column: 19, scope: !581, atomGroup: 21, atomRank: 1)
!585 = !DILocation(line: 213, column: 46, scope: !582, atomGroup: 23, atomRank: 2)
!586 = !DILocation(line: 214, column: 21, scope: !581, atomGroup: 110, atomRank: 3)
!587 = !DILocation(line: 214, column: 21, scope: !581, atomGroup: 110, atomRank: 2)
!588 = !DILocation(line: 214, column: 19, scope: !581, atomGroup: 110, atomRank: 1)
!589 = !DILocation(line: 213, column: 46, scope: !582, atomGroup: 112, atomRank: 2)
!590 = !DILocation(line: 214, column: 21, scope: !581, atomGroup: 115, atomRank: 3)
!591 = !DILocation(line: 214, column: 21, scope: !581, atomGroup: 115, atomRank: 2)
!592 = !DILocation(line: 214, column: 19, scope: !581, atomGroup: 115, atomRank: 1)
!593 = !DILocation(line: 213, column: 46, scope: !582, atomGroup: 117, atomRank: 2)
!594 = !DILocation(line: 214, column: 21, scope: !581, atomGroup: 120, atomRank: 3)
!595 = !DILocation(line: 214, column: 21, scope: !581, atomGroup: 120, atomRank: 2)
!596 = !DILocation(line: 214, column: 19, scope: !581, atomGroup: 120, atomRank: 1)
!597 = !DILocation(line: 216, column: 23, scope: !518)
!598 = !DILocation(line: 216, column: 19, scope: !518)
!599 = !DILocation(line: 216, column: 32, scope: !518)
!600 = !DILocation(line: 216, column: 29, scope: !518)
!601 = !DILocation(line: 216, column: 41, scope: !518)
!602 = !DILocation(line: 216, column: 5, scope: !518)
!603 = !DILocation(line: 217, column: 5, scope: !518)
!604 = !DILocation(line: 218, column: 5, scope: !518)
!605 = !DILocation(line: 219, column: 5, scope: !518)
!606 = !DILocation(line: 220, column: 5, scope: !518)
!607 = !DILocation(line: 221, column: 25, scope: !518)
!608 = !DILocation(line: 221, column: 40, scope: !518)
!609 = !DILocation(line: 221, column: 37, scope: !518)
!610 = !DILocation(line: 0, scope: !72, inlinedAt: !611)
!611 = distinct !DILocation(line: 221, column: 5, scope: !518)
!612 = !DILocation(line: 0, scope: !89, inlinedAt: !613)
!613 = distinct !DILocation(line: 74, column: 5, scope: !72, inlinedAt: !611)
!614 = !DILocation(line: 0, scope: !129, inlinedAt: !615)
!615 = distinct !DILocation(line: 91, column: 5, scope: !89, inlinedAt: !613)
!616 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !615, atomGroup: 1, atomRank: 1)
!617 = !DILocation(line: 92, column: 6, scope: !89, inlinedAt: !613, atomGroup: 4, atomRank: 2)
!618 = !DILocation(line: 93, column: 24, scope: !89, inlinedAt: !613)
!619 = !DILocation(line: 0, scope: !146, inlinedAt: !620)
!620 = distinct !DILocation(line: 93, column: 5, scope: !89, inlinedAt: !613)
!621 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !620, atomGroup: 1, atomRank: 1)
!622 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !620)
!623 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !620, atomGroup: 2, atomRank: 1)
!624 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !620)
!625 = !DILocation(line: 94, column: 6, scope: !89, inlinedAt: !613, atomGroup: 5, atomRank: 2)
!626 = !DILocation(line: 95, column: 27, scope: !89, inlinedAt: !613)
!627 = !DILocation(line: 0, scope: !166, inlinedAt: !628)
!628 = distinct !DILocation(line: 95, column: 5, scope: !89, inlinedAt: !613)
!629 = !DILocation(line: 0, scope: !176, inlinedAt: !630)
!630 = distinct !DILocation(line: 149, column: 5, scope: !166, inlinedAt: !628)
!631 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !630)
!632 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !630, atomGroup: 1, atomRank: 1)
!633 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !630)
!634 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !630, atomGroup: 4, atomRank: 1)
!635 = !DILocation(line: 96, column: 6, scope: !89, inlinedAt: !613, atomGroup: 6, atomRank: 2)
!636 = !DILocation(line: 97, column: 24, scope: !89, inlinedAt: !613)
!637 = !DILocation(line: 0, scope: !191, inlinedAt: !638)
!638 = distinct !DILocation(line: 97, column: 5, scope: !89, inlinedAt: !613)
!639 = !DILocation(line: 0, scope: !176, inlinedAt: !640)
!640 = distinct !DILocation(line: 159, column: 5, scope: !191, inlinedAt: !638)
!641 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !640)
!642 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !640, atomGroup: 1, atomRank: 1)
!643 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !640)
!644 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !640, atomGroup: 4, atomRank: 1)
!645 = !DILocation(line: 98, column: 6, scope: !89, inlinedAt: !613, atomGroup: 7, atomRank: 2)
!646 = !DILocation(line: 99, column: 5, scope: !89, inlinedAt: !613, atomGroup: 34, atomRank: 1)
!647 = !DILocation(line: 100, column: 9, scope: !212, inlinedAt: !613, atomGroup: 32, atomRank: 1)
!648 = !DILocation(line: 102, column: 32, scope: !214, inlinedAt: !613)
!649 = !DILocation(line: 0, scope: !129, inlinedAt: !650)
!650 = distinct !DILocation(line: 102, column: 13, scope: !214, inlinedAt: !613)
!651 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !650, atomGroup: 1, atomRank: 1)
!652 = !DILocation(line: 103, column: 14, scope: !214, inlinedAt: !613, atomGroup: 16, atomRank: 2)
!653 = !DILocation(line: 104, column: 32, scope: !214, inlinedAt: !613)
!654 = !DILocation(line: 0, scope: !146, inlinedAt: !655)
!655 = distinct !DILocation(line: 104, column: 13, scope: !214, inlinedAt: !613)
!656 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !655, atomGroup: 1, atomRank: 1)
!657 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !655)
!658 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !655, atomGroup: 2, atomRank: 1)
!659 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !655)
!660 = !DILocation(line: 105, column: 14, scope: !214, inlinedAt: !613, atomGroup: 17, atomRank: 2)
!661 = !DILocation(line: 106, column: 32, scope: !214, inlinedAt: !613)
!662 = !DILocation(line: 0, scope: !232, inlinedAt: !663)
!663 = distinct !DILocation(line: 106, column: 13, scope: !214, inlinedAt: !613)
!664 = !DILocation(line: 154, column: 50, scope: !232, inlinedAt: !663)
!665 = !DILocation(line: 154, column: 64, scope: !232, inlinedAt: !663)
!666 = !DILocation(line: 0, scope: !176, inlinedAt: !667)
!667 = distinct !DILocation(line: 154, column: 5, scope: !232, inlinedAt: !663)
!668 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !667)
!669 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !667, atomGroup: 1, atomRank: 1)
!670 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !667)
!671 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !667, atomGroup: 4, atomRank: 1)
!672 = !DILocation(line: 107, column: 14, scope: !214, inlinedAt: !613, atomGroup: 18, atomRank: 2)
!673 = !DILocation(line: 108, column: 32, scope: !214, inlinedAt: !613)
!674 = !DILocation(line: 0, scope: !251, inlinedAt: !675)
!675 = distinct !DILocation(line: 108, column: 13, scope: !214, inlinedAt: !613)
!676 = !DILocation(line: 0, scope: !176, inlinedAt: !677)
!677 = distinct !DILocation(line: 164, column: 5, scope: !251, inlinedAt: !675)
!678 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !677)
!679 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !677, atomGroup: 1, atomRank: 1)
!680 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !677)
!681 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !677, atomGroup: 4, atomRank: 1)
!682 = !DILocation(line: 109, column: 14, scope: !214, inlinedAt: !613, atomGroup: 19, atomRank: 2)
!683 = !DILocation(line: 110, column: 32, scope: !214, inlinedAt: !613)
!684 = !DILocation(line: 0, scope: !146, inlinedAt: !685)
!685 = distinct !DILocation(line: 110, column: 13, scope: !214, inlinedAt: !613)
!686 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !685, atomGroup: 1, atomRank: 1)
!687 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !685)
!688 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !685, atomGroup: 2, atomRank: 1)
!689 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !685)
!690 = !DILocation(line: 111, column: 14, scope: !214, inlinedAt: !613, atomGroup: 20, atomRank: 2)
!691 = !DILocation(line: 113, column: 32, scope: !214, inlinedAt: !613)
!692 = !DILocation(line: 113, column: 45, scope: !214, inlinedAt: !613)
!693 = !DILocation(line: 0, scope: !129, inlinedAt: !694)
!694 = distinct !DILocation(line: 113, column: 13, scope: !214, inlinedAt: !613)
!695 = !DILocation(line: 127, column: 30, scope: !129, inlinedAt: !694)
!696 = !DILocation(line: 127, column: 49, scope: !129, inlinedAt: !694)
!697 = !DILocation(line: 128, column: 32, scope: !129, inlinedAt: !694, atomGroup: 1, atomRank: 2)
!698 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !694, atomGroup: 1, atomRank: 1)
!699 = !DILocation(line: 117, column: 14, scope: !214, inlinedAt: !613, atomGroup: 21, atomRank: 2)
!700 = !DILocation(line: 118, column: 19, scope: !214, inlinedAt: !613, atomGroup: 22, atomRank: 2)
!701 = !DILocation(line: 100, column: 32, scope: !215, inlinedAt: !613, atomGroup: 23, atomRank: 2)
!702 = !DILocation(line: 100, column: 23, scope: !215, inlinedAt: !613, atomGroup: 12, atomRank: 1)
!703 = !DILocation(line: 100, column: 9, scope: !212, inlinedAt: !613, atomGroup: 13, atomRank: 1)
!704 = distinct !{!704, !705, !706, !707}
!705 = !DILocation(line: 100, column: 9, scope: !212, inlinedAt: !613)
!706 = !DILocation(line: 119, column: 9, scope: !212, inlinedAt: !613)
!707 = !{!"llvm.loop.peeled.count", i32 1}
!708 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !650, atomGroup: 126, atomRank: 1)
!709 = !DILocation(line: 103, column: 14, scope: !214, inlinedAt: !613, atomGroup: 127, atomRank: 2)
!710 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !655, atomGroup: 128, atomRank: 1)
!711 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !655, atomGroup: 129, atomRank: 1)
!712 = !DILocation(line: 105, column: 14, scope: !214, inlinedAt: !613, atomGroup: 130, atomRank: 2)
!713 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !667, atomGroup: 131, atomRank: 1)
!714 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !667, atomGroup: 132, atomRank: 1)
!715 = !DILocation(line: 107, column: 14, scope: !214, inlinedAt: !613, atomGroup: 133, atomRank: 2)
!716 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !677, atomGroup: 134, atomRank: 1)
!717 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !677, atomGroup: 135, atomRank: 1)
!718 = !DILocation(line: 109, column: 14, scope: !214, inlinedAt: !613, atomGroup: 136, atomRank: 2)
!719 = !DILocation(line: 133, column: 24, scope: !146, inlinedAt: !685, atomGroup: 137, atomRank: 2)
!720 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !685, atomGroup: 137, atomRank: 1)
!721 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !685, atomGroup: 138, atomRank: 1)
!722 = !DILocation(line: 111, column: 14, scope: !214, inlinedAt: !613, atomGroup: 139, atomRank: 2)
!723 = !DILocation(line: 128, column: 32, scope: !129, inlinedAt: !694, atomGroup: 140, atomRank: 2)
!724 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !694, atomGroup: 140, atomRank: 1)
!725 = !DILocation(line: 117, column: 14, scope: !214, inlinedAt: !613, atomGroup: 141, atomRank: 2)
!726 = !DILocation(line: 118, column: 19, scope: !214, inlinedAt: !613, atomGroup: 142, atomRank: 2)
!727 = !DILocation(line: 99, column: 28, scope: !207, inlinedAt: !613, atomGroup: 25, atomRank: 2)
!728 = !DILocation(line: 99, column: 19, scope: !207, inlinedAt: !613, atomGroup: 9, atomRank: 1)
!729 = !DILocation(line: 99, column: 5, scope: !89, inlinedAt: !613, atomGroup: 10, atomRank: 1)
!730 = distinct !{!730, !731, !732}
!731 = !DILocation(line: 99, column: 5, scope: !89, inlinedAt: !613)
!732 = !DILocation(line: 120, column: 5, scope: !89, inlinedAt: !613)
!733 = !DILocation(line: 121, column: 24, scope: !89, inlinedAt: !613)
!734 = !DILocation(line: 0, scope: !129, inlinedAt: !735)
!735 = distinct !DILocation(line: 121, column: 5, scope: !89, inlinedAt: !613)
!736 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !735, atomGroup: 1, atomRank: 1)
!737 = !DILocation(line: 222, column: 25, scope: !518)
!738 = !DILocation(line: 222, column: 40, scope: !518)
!739 = !DILocation(line: 222, column: 37, scope: !518)
!740 = !DILocation(line: 0, scope: !72, inlinedAt: !741)
!741 = distinct !DILocation(line: 222, column: 5, scope: !518)
!742 = !DILocation(line: 0, scope: !89, inlinedAt: !743)
!743 = distinct !DILocation(line: 74, column: 5, scope: !72, inlinedAt: !741)
!744 = !DILocation(line: 0, scope: !129, inlinedAt: !745)
!745 = distinct !DILocation(line: 91, column: 5, scope: !89, inlinedAt: !743)
!746 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !745, atomGroup: 1, atomRank: 1)
!747 = !DILocation(line: 92, column: 6, scope: !89, inlinedAt: !743, atomGroup: 4, atomRank: 2)
!748 = !DILocation(line: 93, column: 24, scope: !89, inlinedAt: !743)
!749 = !DILocation(line: 0, scope: !146, inlinedAt: !750)
!750 = distinct !DILocation(line: 93, column: 5, scope: !89, inlinedAt: !743)
!751 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !750, atomGroup: 1, atomRank: 1)
!752 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !750)
!753 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !750, atomGroup: 2, atomRank: 1)
!754 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !750)
!755 = !DILocation(line: 94, column: 6, scope: !89, inlinedAt: !743, atomGroup: 5, atomRank: 2)
!756 = !DILocation(line: 95, column: 27, scope: !89, inlinedAt: !743)
!757 = !DILocation(line: 0, scope: !166, inlinedAt: !758)
!758 = distinct !DILocation(line: 95, column: 5, scope: !89, inlinedAt: !743)
!759 = !DILocation(line: 0, scope: !176, inlinedAt: !760)
!760 = distinct !DILocation(line: 149, column: 5, scope: !166, inlinedAt: !758)
!761 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !760)
!762 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !760, atomGroup: 1, atomRank: 1)
!763 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !760)
!764 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !760, atomGroup: 4, atomRank: 1)
!765 = !DILocation(line: 96, column: 6, scope: !89, inlinedAt: !743, atomGroup: 6, atomRank: 2)
!766 = !DILocation(line: 97, column: 24, scope: !89, inlinedAt: !743)
!767 = !DILocation(line: 0, scope: !191, inlinedAt: !768)
!768 = distinct !DILocation(line: 97, column: 5, scope: !89, inlinedAt: !743)
!769 = !DILocation(line: 0, scope: !176, inlinedAt: !770)
!770 = distinct !DILocation(line: 159, column: 5, scope: !191, inlinedAt: !768)
!771 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !770)
!772 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !770, atomGroup: 1, atomRank: 1)
!773 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !770)
!774 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !770, atomGroup: 4, atomRank: 1)
!775 = !DILocation(line: 98, column: 6, scope: !89, inlinedAt: !743, atomGroup: 7, atomRank: 2)
!776 = !DILocation(line: 99, column: 5, scope: !89, inlinedAt: !743, atomGroup: 34, atomRank: 1)
!777 = !DILocation(line: 100, column: 9, scope: !212, inlinedAt: !743, atomGroup: 32, atomRank: 1)
!778 = !DILocation(line: 102, column: 32, scope: !214, inlinedAt: !743)
!779 = !DILocation(line: 0, scope: !129, inlinedAt: !780)
!780 = distinct !DILocation(line: 102, column: 13, scope: !214, inlinedAt: !743)
!781 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !780, atomGroup: 1, atomRank: 1)
!782 = !DILocation(line: 103, column: 14, scope: !214, inlinedAt: !743, atomGroup: 16, atomRank: 2)
!783 = !DILocation(line: 104, column: 32, scope: !214, inlinedAt: !743)
!784 = !DILocation(line: 0, scope: !146, inlinedAt: !785)
!785 = distinct !DILocation(line: 104, column: 13, scope: !214, inlinedAt: !743)
!786 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !785, atomGroup: 1, atomRank: 1)
!787 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !785)
!788 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !785, atomGroup: 2, atomRank: 1)
!789 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !785)
!790 = !DILocation(line: 105, column: 14, scope: !214, inlinedAt: !743, atomGroup: 17, atomRank: 2)
!791 = !DILocation(line: 106, column: 32, scope: !214, inlinedAt: !743)
!792 = !DILocation(line: 0, scope: !232, inlinedAt: !793)
!793 = distinct !DILocation(line: 106, column: 13, scope: !214, inlinedAt: !743)
!794 = !DILocation(line: 154, column: 50, scope: !232, inlinedAt: !793)
!795 = !DILocation(line: 154, column: 57, scope: !232, inlinedAt: !793)
!796 = !DILocation(line: 154, column: 64, scope: !232, inlinedAt: !793)
!797 = !DILocation(line: 0, scope: !176, inlinedAt: !798)
!798 = distinct !DILocation(line: 154, column: 5, scope: !232, inlinedAt: !793)
!799 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !798)
!800 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !798, atomGroup: 1, atomRank: 1)
!801 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !798)
!802 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !798, atomGroup: 4, atomRank: 1)
!803 = !DILocation(line: 107, column: 14, scope: !214, inlinedAt: !743, atomGroup: 18, atomRank: 2)
!804 = !DILocation(line: 108, column: 32, scope: !214, inlinedAt: !743)
!805 = !DILocation(line: 0, scope: !251, inlinedAt: !806)
!806 = distinct !DILocation(line: 108, column: 13, scope: !214, inlinedAt: !743)
!807 = !DILocation(line: 0, scope: !176, inlinedAt: !808)
!808 = distinct !DILocation(line: 164, column: 5, scope: !251, inlinedAt: !806)
!809 = !DILocation(line: 141, column: 5, scope: !176, inlinedAt: !808)
!810 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !808, atomGroup: 1, atomRank: 1)
!811 = !DILocation(line: 144, column: 5, scope: !176, inlinedAt: !808)
!812 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !808, atomGroup: 4, atomRank: 1)
!813 = !DILocation(line: 109, column: 14, scope: !214, inlinedAt: !743, atomGroup: 19, atomRank: 2)
!814 = !DILocation(line: 110, column: 32, scope: !214, inlinedAt: !743)
!815 = !DILocation(line: 0, scope: !146, inlinedAt: !816)
!816 = distinct !DILocation(line: 110, column: 13, scope: !214, inlinedAt: !743)
!817 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !816, atomGroup: 1, atomRank: 1)
!818 = !DILocation(line: 134, column: 5, scope: !146, inlinedAt: !816)
!819 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !816, atomGroup: 2, atomRank: 1)
!820 = !DILocation(line: 135, column: 5, scope: !146, inlinedAt: !816)
!821 = !DILocation(line: 111, column: 14, scope: !214, inlinedAt: !743, atomGroup: 20, atomRank: 2)
!822 = !DILocation(line: 113, column: 32, scope: !214, inlinedAt: !743)
!823 = !DILocation(line: 113, column: 45, scope: !214, inlinedAt: !743)
!824 = !DILocation(line: 0, scope: !129, inlinedAt: !825)
!825 = distinct !DILocation(line: 113, column: 13, scope: !214, inlinedAt: !743)
!826 = !DILocation(line: 127, column: 30, scope: !129, inlinedAt: !825)
!827 = !DILocation(line: 127, column: 49, scope: !129, inlinedAt: !825)
!828 = !DILocation(line: 128, column: 32, scope: !129, inlinedAt: !825, atomGroup: 1, atomRank: 2)
!829 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !825, atomGroup: 1, atomRank: 1)
!830 = !DILocation(line: 117, column: 14, scope: !214, inlinedAt: !743, atomGroup: 21, atomRank: 2)
!831 = !DILocation(line: 118, column: 19, scope: !214, inlinedAt: !743, atomGroup: 22, atomRank: 2)
!832 = !DILocation(line: 100, column: 32, scope: !215, inlinedAt: !743, atomGroup: 23, atomRank: 2)
!833 = !DILocation(line: 100, column: 23, scope: !215, inlinedAt: !743, atomGroup: 12, atomRank: 1)
!834 = !DILocation(line: 100, column: 9, scope: !212, inlinedAt: !743, atomGroup: 13, atomRank: 1)
!835 = distinct !{!835, !836, !837, !707}
!836 = !DILocation(line: 100, column: 9, scope: !212, inlinedAt: !743)
!837 = !DILocation(line: 119, column: 9, scope: !212, inlinedAt: !743)
!838 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !780, atomGroup: 147, atomRank: 1)
!839 = !DILocation(line: 103, column: 14, scope: !214, inlinedAt: !743, atomGroup: 148, atomRank: 2)
!840 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !785, atomGroup: 149, atomRank: 1)
!841 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !785, atomGroup: 150, atomRank: 1)
!842 = !DILocation(line: 105, column: 14, scope: !214, inlinedAt: !743, atomGroup: 151, atomRank: 2)
!843 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !798, atomGroup: 152, atomRank: 1)
!844 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !798, atomGroup: 153, atomRank: 1)
!845 = !DILocation(line: 107, column: 14, scope: !214, inlinedAt: !743, atomGroup: 154, atomRank: 2)
!846 = !DILocation(line: 141, column: 10, scope: !176, inlinedAt: !808, atomGroup: 155, atomRank: 1)
!847 = !DILocation(line: 144, column: 10, scope: !176, inlinedAt: !808, atomGroup: 156, atomRank: 1)
!848 = !DILocation(line: 109, column: 14, scope: !214, inlinedAt: !743, atomGroup: 157, atomRank: 2)
!849 = !DILocation(line: 133, column: 24, scope: !146, inlinedAt: !816, atomGroup: 158, atomRank: 2)
!850 = !DILocation(line: 133, column: 10, scope: !146, inlinedAt: !816, atomGroup: 158, atomRank: 1)
!851 = !DILocation(line: 134, column: 10, scope: !146, inlinedAt: !816, atomGroup: 159, atomRank: 1)
!852 = !DILocation(line: 111, column: 14, scope: !214, inlinedAt: !743, atomGroup: 160, atomRank: 2)
!853 = !DILocation(line: 128, column: 32, scope: !129, inlinedAt: !825, atomGroup: 161, atomRank: 2)
!854 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !825, atomGroup: 161, atomRank: 1)
!855 = !DILocation(line: 117, column: 14, scope: !214, inlinedAt: !743, atomGroup: 162, atomRank: 2)
!856 = !DILocation(line: 118, column: 19, scope: !214, inlinedAt: !743, atomGroup: 163, atomRank: 2)
!857 = !DILocation(line: 99, column: 28, scope: !207, inlinedAt: !743, atomGroup: 25, atomRank: 2)
!858 = !DILocation(line: 99, column: 19, scope: !207, inlinedAt: !743, atomGroup: 9, atomRank: 1)
!859 = !DILocation(line: 99, column: 5, scope: !89, inlinedAt: !743, atomGroup: 10, atomRank: 1)
!860 = distinct !{!860, !861, !862}
!861 = !DILocation(line: 99, column: 5, scope: !89, inlinedAt: !743)
!862 = !DILocation(line: 120, column: 5, scope: !89, inlinedAt: !743)
!863 = !DILocation(line: 121, column: 24, scope: !89, inlinedAt: !743)
!864 = !DILocation(line: 0, scope: !129, inlinedAt: !865)
!865 = distinct !DILocation(line: 121, column: 5, scope: !89, inlinedAt: !743)
!866 = !DILocation(line: 127, column: 8, scope: !129, inlinedAt: !865, atomGroup: 1, atomRank: 1)
!867 = !DILocation(line: 223, column: 1, scope: !518, atomGroup: 25, atomRank: 1)
!868 = !DISubprogram(name: "ADXF_Open", scope: !2, file: !2, line: 26, type: !869, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!869 = !DISubroutineType(types: !870)
!870 = !{!441, !521, !57}
!871 = !DISubprogram(name: "Adx_PlayFilePaused", scope: !17, file: !17, line: 56, type: !872, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!872 = !DISubroutineType(types: !873)
!873 = !{null, !39, !521, !39, !39}
!874 = !DISubprogram(name: "Heap_Alloc", scope: !875, file: !875, line: 23, type: !876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!875 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!876 = !DISubroutineType(types: !877)
!877 = !{!57, !39, !28, !39, !39}
!878 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 11, type: !879, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!879 = !DISubroutineType(types: !880)
!880 = !{!57, !57, !39, !28}
!881 = !DISubprogram(name: "sceMpegCreate", scope: !2, file: !2, line: 16, type: !882, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!882 = !DISubroutineType(types: !883)
!883 = !{!39, !41, !76, !39}
!884 = !DISubprogram(name: "sceMpegAddStrCallback", scope: !2, file: !2, line: 22, type: !885, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!885 = !DISubroutineType(types: !886)
!886 = !{!57, !41, !39, !39, !34, !57}
!887 = distinct !DISubprogram(name: "Movie_CbVideoData", scope: !2, file: !2, line: 328, type: !888, scopeLine: 328, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !900, keyInstructions: true)
!888 = !DISubroutineType(types: !889)
!889 = !{!39, !41, !890, !57}
!890 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !891, size: 64)
!891 = !DIDerivedType(tag: DW_TAG_typedef, name: "sceMpegCbDataStr", file: !35, line: 77, baseType: !892)
!892 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "sceMpegCbDataStr", file: !35, line: 70, size: 256, elements: !893)
!893 = !{!894, !895, !896, !897, !898, !899}
!894 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !892, file: !35, line: 71, baseType: !39, size: 32)
!895 = !DIDerivedType(tag: DW_TAG_member, name: "header", scope: !892, file: !35, line: 72, baseType: !454, size: 32, offset: 32)
!896 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !892, file: !35, line: 73, baseType: !454, size: 32, offset: 64)
!897 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !892, file: !35, line: 74, baseType: !28, size: 32, offset: 96)
!898 = !DIDerivedType(tag: DW_TAG_member, name: "pts", scope: !892, file: !35, line: 75, baseType: !49, size: 64, offset: 128)
!899 = !DIDerivedType(tag: DW_TAG_member, name: "dts", scope: !892, file: !35, line: 76, baseType: !49, size: 64, offset: 192)
!900 = !{!901, !902, !903, !904, !905, !906}
!901 = !DILocalVariable(name: "mp", arg: 1, scope: !887, file: !2, line: 328, type: !41)
!902 = !DILocalVariable(name: "str", arg: 2, scope: !887, file: !2, line: 328, type: !890)
!903 = !DILocalVariable(name: "data", arg: 3, scope: !887, file: !2, line: 328, type: !57)
!904 = !DILocalVariable(name: "space", scope: !887, file: !2, line: 329, type: !39)
!905 = !DILocalVariable(name: "over", scope: !887, file: !2, line: 330, type: !39)
!906 = !DILocalVariable(name: "len", scope: !887, file: !2, line: 331, type: !28)
!907 = !DILocation(line: 0, scope: !887)
!908 = !DILocation(line: 333, column: 13, scope: !887)
!909 = !DILocation(line: 333, column: 32, scope: !887)
!910 = !DILocation(line: 333, column: 30, scope: !887)
!911 = !DILocation(line: 333, column: 30, scope: !887, atomGroup: 1, atomRank: 3)
!912 = !DILocation(line: 334, column: 15, scope: !913, atomGroup: 2, atomRank: 2)
!913 = distinct !DILexicalBlock(scope: !887, file: !2, line: 334, column: 9)
!914 = !DILocation(line: 334, column: 15, scope: !913, atomGroup: 2, atomRank: 1)
!915 = !DILocation(line: 337, column: 16, scope: !887)
!916 = !DILocation(line: 337, column: 16, scope: !887, atomGroup: 4, atomRank: 2)
!917 = !DILocation(line: 338, column: 15, scope: !918, atomGroup: 5, atomRank: 2)
!918 = distinct !DILexicalBlock(scope: !887, file: !2, line: 338, column: 9)
!919 = !DILocation(line: 338, column: 20, scope: !918, atomGroup: 5, atomRank: 1)
!920 = !DILocation(line: 341, column: 20, scope: !921, atomGroup: 8, atomRank: 2)
!921 = distinct !DILexicalBlock(scope: !887, file: !2, line: 341, column: 9)
!922 = !DILocation(line: 341, column: 20, scope: !921, atomGroup: 8, atomRank: 1)
!923 = !DILocation(line: 344, column: 29, scope: !887)
!924 = !DILocation(line: 344, column: 27, scope: !887)
!925 = !DILocation(line: 344, column: 48, scope: !887, atomGroup: 10, atomRank: 3)
!926 = !DILocation(line: 345, column: 14, scope: !927, atomGroup: 11, atomRank: 2)
!927 = distinct !DILexicalBlock(scope: !887, file: !2, line: 345, column: 9)
!928 = !DILocation(line: 0, scope: !927)
!929 = !DILocation(line: 345, column: 14, scope: !927, atomGroup: 11, atomRank: 1)
!930 = !DILocation(line: 346, column: 74, scope: !931)
!931 = distinct !DILexicalBlock(scope: !927, file: !2, line: 345, column: 19)
!932 = !DILocation(line: 346, column: 9, scope: !931)
!933 = !DILocation(line: 347, column: 42, scope: !931)
!934 = !DILocation(line: 347, column: 16, scope: !931)
!935 = !DILocation(line: 347, column: 62, scope: !931)
!936 = !DILocation(line: 347, column: 75, scope: !931)
!937 = !DILocation(line: 347, column: 79, scope: !931)
!938 = !DILocation(line: 347, column: 67, scope: !931)
!939 = !DILocation(line: 347, column: 57, scope: !931)
!940 = !DILocation(line: 347, column: 9, scope: !931)
!941 = !DILocation(line: 348, column: 25, scope: !931)
!942 = !DILocation(line: 348, column: 37, scope: !931, atomGroup: 12, atomRank: 2)
!943 = !DILocation(line: 349, column: 5, scope: !931)
!944 = !DILocation(line: 350, column: 9, scope: !945)
!945 = distinct !DILexicalBlock(scope: !927, file: !2, line: 349, column: 12)
!946 = !DILocation(line: 351, column: 25, scope: !945)
!947 = !DILocation(line: 351, column: 46, scope: !945)
!948 = !DILocation(line: 351, column: 39, scope: !945, atomGroup: 13, atomRank: 2)
!949 = !DILocation(line: 353, column: 5, scope: !887, atomGroup: 14, atomRank: 1)
!950 = !DILocation(line: 354, column: 1, scope: !887, atomGroup: 15, atomRank: 1)
!951 = !DISubprogram(name: "sceMpegAddCallback", scope: !2, file: !2, line: 21, type: !952, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!952 = !DISubroutineType(types: !953)
!953 = !{!57, !41, !39, !34, !57}
!954 = distinct !DISubprogram(name: "Movie_CbNoData", scope: !2, file: !2, line: 357, type: !37, scopeLine: 357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !955, keyInstructions: true)
!955 = !{!956, !957, !958, !959, !960, !961, !962, !963}
!956 = !DILocalVariable(name: "mp", arg: 1, scope: !954, file: !2, line: 357, type: !41)
!957 = !DILocalVariable(name: "cbData", arg: 2, scope: !954, file: !2, line: 357, type: !57)
!958 = !DILocalVariable(name: "data", arg: 3, scope: !954, file: !2, line: 357, type: !57)
!959 = !DILocalVariable(name: "avail", scope: !954, file: !2, line: 358, type: !39)
!960 = !DILocalVariable(name: "size", scope: !954, file: !2, line: 359, type: !39)
!961 = !DILocalVariable(name: "start", scope: !954, file: !2, line: 360, type: !454)
!962 = !DILocalVariable(name: "end", scope: !954, file: !2, line: 361, type: !454)
!963 = !DILocalVariable(name: "limit", scope: !954, file: !2, line: 362, type: !454)
!964 = !DILocation(line: 0, scope: !954)
!965 = !DILocation(line: 364, column: 24, scope: !954, atomGroup: 1, atomRank: 2)
!966 = !DILocation(line: 364, column: 22, scope: !954, atomGroup: 1, atomRank: 1)
!967 = !DILocation(line: 365, column: 13, scope: !954)
!968 = !DILocation(line: 365, column: 27, scope: !954)
!969 = !DILocation(line: 365, column: 27, scope: !954, atomGroup: 2, atomRank: 3)
!970 = !DILocation(line: 366, column: 15, scope: !971, atomGroup: 3, atomRank: 2)
!971 = distinct !DILexicalBlock(scope: !954, file: !2, line: 366, column: 9)
!972 = !DILocation(line: 366, column: 15, scope: !971, atomGroup: 3, atomRank: 1)
!973 = !DILocation(line: 369, column: 18, scope: !954, atomGroup: 106, atomRank: 1)
!974 = !DILocation(line: 369, column: 5, scope: !954, atomGroup: 107, atomRank: 1)
!975 = !DILocation(line: 370, column: 13, scope: !976)
!976 = distinct !DILexicalBlock(scope: !977, file: !2, line: 370, column: 13)
!977 = distinct !DILexicalBlock(scope: !954, file: !2, line: 369, column: 28)
!978 = !DILocation(line: 370, column: 30, scope: !976, atomGroup: 7, atomRank: 2)
!979 = !DILocation(line: 370, column: 30, scope: !976, atomGroup: 7, atomRank: 1)
!980 = !DILocation(line: 371, column: 13, scope: !981)
!981 = distinct !DILexicalBlock(scope: !976, file: !2, line: 370, column: 36)
!982 = !DILocation(line: 372, column: 9, scope: !981)
!983 = !DILocation(line: 534, column: 11, scope: !984, inlinedAt: !992)
!984 = distinct !DISubprogram(name: "Movie_Demux", scope: !2, file: !2, line: 527, type: !428, scopeLine: 527, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !985, keyInstructions: true)
!985 = !{!986, !987, !988, !989, !990}
!986 = !DILocalVariable(name: "buf", scope: !984, file: !2, line: 528, type: !475)
!987 = !DILocalVariable(name: "len", scope: !984, file: !2, line: 529, type: !39)
!988 = !DILocalVariable(name: "n", scope: !984, file: !2, line: 530, type: !39)
!989 = !DILocalVariable(name: "total", scope: !984, file: !2, line: 531, type: !39)
!990 = !DILocalVariable(name: "mp", scope: !984, file: !2, line: 532, type: !991)
!991 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 32)
!992 = distinct !DILocation(line: 373, column: 13, scope: !993)
!993 = distinct !DILexicalBlock(scope: !977, file: !2, line: 373, column: 13)
!994 = !DILocation(line: 0, scope: !984, inlinedAt: !992)
!995 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !992, atomGroup: 101, atomRank: 3)
!996 = distinct !DILexicalBlock(scope: !984, file: !2, line: 536, column: 8)
!997 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !992, atomGroup: 101, atomRank: 2)
!998 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !992, atomGroup: 102, atomRank: 2)
!999 = distinct !DILexicalBlock(scope: !996, file: !2, line: 538, column: 13)
!1000 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !992, atomGroup: 102, atomRank: 1)
!1001 = !DILocation(line: 534, column: 19, scope: !984, inlinedAt: !992, atomGroup: 1, atomRank: 2)
!1002 = !DILocation(line: 541, column: 20, scope: !996, inlinedAt: !992)
!1003 = !DILocation(line: 541, column: 33, scope: !996, inlinedAt: !992)
!1004 = !DILocation(line: 541, column: 26, scope: !996, inlinedAt: !992, atomGroup: 6, atomRank: 2)
!1005 = !DILocation(line: 542, column: 38, scope: !996, inlinedAt: !992)
!1006 = !DILocation(line: 542, column: 43, scope: !996, inlinedAt: !992)
!1007 = !DILocation(line: 542, column: 33, scope: !996, inlinedAt: !992)
!1008 = !DILocation(line: 542, column: 13, scope: !996, inlinedAt: !992, atomGroup: 7, atomRank: 2)
!1009 = !DILocation(line: 543, column: 15, scope: !996, inlinedAt: !992, atomGroup: 8, atomRank: 2)
!1010 = !DILocation(line: 544, column: 15, scope: !1011, inlinedAt: !992, atomGroup: 9, atomRank: 2)
!1011 = distinct !DILexicalBlock(scope: !996, file: !2, line: 544, column: 13)
!1012 = !DILocation(line: 544, column: 15, scope: !1011, inlinedAt: !992, atomGroup: 9, atomRank: 1)
!1013 = !DILocation(line: 545, column: 18, scope: !1014, inlinedAt: !992)
!1014 = distinct !DILexicalBlock(scope: !1011, file: !2, line: 544, column: 23)
!1015 = !DILocation(line: 545, column: 23, scope: !1014, inlinedAt: !992, atomGroup: 10, atomRank: 1)
!1016 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !992, atomGroup: 3, atomRank: 3)
!1017 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !992, atomGroup: 3, atomRank: 2)
!1018 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !992, atomGroup: 4, atomRank: 2)
!1019 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !992, atomGroup: 4, atomRank: 1)
!1020 = distinct !{!1020, !1021, !1022}
!1021 = !DILocation(line: 536, column: 5, scope: !984, inlinedAt: !992)
!1022 = !DILocation(line: 550, column: 15, scope: !984, inlinedAt: !992)
!1023 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !992)
!1024 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !992, atomGroup: 12, atomRank: 2)
!1025 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !992, atomGroup: 12, atomRank: 1)
!1026 = !DILocation(line: 549, column: 9, scope: !996, inlinedAt: !992, atomGroup: 13, atomRank: 1)
!1027 = !DILocation(line: 373, column: 27, scope: !993, atomGroup: 8, atomRank: 2)
!1028 = !DILocation(line: 373, column: 27, scope: !993, atomGroup: 8, atomRank: 1)
!1029 = !DILocation(line: 374, column: 19, scope: !1030, atomGroup: 9, atomRank: 2)
!1030 = distinct !DILexicalBlock(scope: !993, file: !2, line: 373, column: 33)
!1031 = !DILocation(line: 388, column: 27, scope: !954)
!1032 = !DILocation(line: 375, column: 13, scope: !1030, atomGroup: 10, atomRank: 1)
!1033 = !DILocation(line: 377, column: 17, scope: !977)
!1034 = !DILocation(line: 377, column: 33, scope: !977)
!1035 = !DILocation(line: 377, column: 31, scope: !977)
!1036 = !DILocation(line: 377, column: 31, scope: !977, atomGroup: 11, atomRank: 3)
!1037 = !DILocation(line: 378, column: 19, scope: !1038, atomGroup: 12, atomRank: 2)
!1038 = distinct !DILexicalBlock(scope: !977, file: !2, line: 378, column: 13)
!1039 = !DILocation(line: 378, column: 19, scope: !1038, atomGroup: 12, atomRank: 1)
!1040 = !DILocation(line: 369, column: 18, scope: !954, atomGroup: 5, atomRank: 1)
!1041 = !DILocation(line: 369, column: 5, scope: !954, atomGroup: 6, atomRank: 1)
!1042 = distinct !{!1042, !1043, !1044}
!1043 = !DILocation(line: 369, column: 5, scope: !954)
!1044 = !DILocation(line: 381, column: 5, scope: !954)
!1045 = !DILocation(line: 382, column: 18, scope: !954, atomGroup: 14, atomRank: 2)
!1046 = !DILocation(line: 383, column: 14, scope: !1047, atomGroup: 15, atomRank: 1)
!1047 = distinct !DILexicalBlock(scope: !954, file: !2, line: 383, column: 9)
!1048 = !DILocation(line: 386, column: 13, scope: !954, atomGroup: 17, atomRank: 2)
!1049 = !DILocation(line: 387, column: 17, scope: !954, atomGroup: 18, atomRank: 2)
!1050 = !DILocation(line: 388, column: 13, scope: !954)
!1051 = !DILocation(line: 388, column: 25, scope: !954, atomGroup: 19, atomRank: 2)
!1052 = !DILocation(line: 389, column: 15, scope: !1053, atomGroup: 20, atomRank: 2)
!1053 = distinct !DILexicalBlock(scope: !954, file: !2, line: 389, column: 9)
!1054 = !DILocation(line: 389, column: 15, scope: !1053, atomGroup: 20, atomRank: 1)
!1055 = !DILocation(line: 393, column: 58, scope: !954, atomGroup: 23, atomRank: 2)
!1056 = !DILocation(line: 393, column: 51, scope: !954, atomGroup: 23, atomRank: 1)
!1057 = !DILocation(line: 394, column: 51, scope: !954, atomGroup: 24, atomRank: 1)
!1058 = !DILocation(line: 395, column: 6, scope: !954)
!1059 = !DILocation(line: 395, column: 22, scope: !954, atomGroup: 25, atomRank: 1)
!1060 = !DILocation(line: 396, column: 20, scope: !954, atomGroup: 26, atomRank: 1)
!1061 = !DILocation(line: 397, column: 26, scope: !1062, atomGroup: 27, atomRank: 2)
!1062 = distinct !DILexicalBlock(scope: !954, file: !2, line: 397, column: 9)
!1063 = !DILocation(line: 397, column: 9, scope: !1062, atomGroup: 27, atomRank: 1)
!1064 = !DILocation(line: 398, column: 27, scope: !1065)
!1065 = distinct !DILexicalBlock(scope: !1062, file: !2, line: 397, column: 36)
!1066 = !DILocation(line: 398, column: 24, scope: !1065)
!1067 = !DILocation(line: 398, column: 24, scope: !1065, atomGroup: 28, atomRank: 2)
!1068 = !DILocation(line: 398, column: 24, scope: !1065, atomGroup: 28, atomRank: 1)
!1069 = !DILocation(line: 399, column: 5, scope: !1065)
!1070 = !DILocation(line: 400, column: 5, scope: !954, atomGroup: 30, atomRank: 1)
!1071 = distinct !DISubprogram(name: "Movie_CbBackground", scope: !2, file: !2, line: 404, type: !37, scopeLine: 404, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !1072, keyInstructions: true)
!1072 = !{!1073, !1074, !1075, !1076}
!1073 = !DILocalVariable(name: "mp", arg: 1, scope: !1071, file: !2, line: 404, type: !41)
!1074 = !DILocalVariable(name: "cbData", arg: 2, scope: !1071, file: !2, line: 404, type: !57)
!1075 = !DILocalVariable(name: "data", arg: 3, scope: !1071, file: !2, line: 404, type: !57)
!1076 = !DILocalVariable(name: "m", scope: !1071, file: !2, line: 405, type: !436)
!1077 = !DILocation(line: 0, scope: !1071)
!1078 = !DILocation(line: 405, column: 32, scope: !1071, atomGroup: 1, atomRank: 2)
!1079 = !DILocation(line: 0, scope: !984, inlinedAt: !1080)
!1080 = distinct !DILocation(line: 407, column: 5, scope: !1071)
!1081 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !1080, atomGroup: 101, atomRank: 3)
!1082 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !1080, atomGroup: 101, atomRank: 2)
!1083 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !1080, atomGroup: 102, atomRank: 2)
!1084 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !1080, atomGroup: 102, atomRank: 1)
!1085 = !DILocation(line: 534, column: 19, scope: !984, inlinedAt: !1080, atomGroup: 1, atomRank: 2)
!1086 = !DILocation(line: 541, column: 20, scope: !996, inlinedAt: !1080)
!1087 = !DILocation(line: 541, column: 33, scope: !996, inlinedAt: !1080)
!1088 = !DILocation(line: 541, column: 26, scope: !996, inlinedAt: !1080, atomGroup: 6, atomRank: 2)
!1089 = !DILocation(line: 542, column: 38, scope: !996, inlinedAt: !1080)
!1090 = !DILocation(line: 542, column: 43, scope: !996, inlinedAt: !1080)
!1091 = !DILocation(line: 542, column: 33, scope: !996, inlinedAt: !1080)
!1092 = !DILocation(line: 542, column: 13, scope: !996, inlinedAt: !1080, atomGroup: 7, atomRank: 2)
!1093 = !DILocation(line: 544, column: 15, scope: !1011, inlinedAt: !1080, atomGroup: 9, atomRank: 2)
!1094 = !DILocation(line: 544, column: 15, scope: !1011, inlinedAt: !1080, atomGroup: 9, atomRank: 1)
!1095 = !DILocation(line: 545, column: 18, scope: !1014, inlinedAt: !1080)
!1096 = !DILocation(line: 545, column: 23, scope: !1014, inlinedAt: !1080, atomGroup: 10, atomRank: 1)
!1097 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !1080, atomGroup: 3, atomRank: 3)
!1098 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !1080, atomGroup: 3, atomRank: 2)
!1099 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !1080, atomGroup: 4, atomRank: 2)
!1100 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !1080, atomGroup: 4, atomRank: 1)
!1101 = distinct !{!1101, !1102, !1103}
!1102 = !DILocation(line: 536, column: 5, scope: !984, inlinedAt: !1080)
!1103 = !DILocation(line: 550, column: 15, scope: !984, inlinedAt: !1080)
!1104 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !1080)
!1105 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !1080, atomGroup: 12, atomRank: 2)
!1106 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !1080, atomGroup: 12, atomRank: 1)
!1107 = !DILocation(line: 549, column: 9, scope: !996, inlinedAt: !1080, atomGroup: 13, atomRank: 1)
!1108 = !DILocation(line: 408, column: 25, scope: !1109)
!1109 = distinct !DILexicalBlock(scope: !1071, file: !2, line: 408, column: 9)
!1110 = !DILocation(line: 408, column: 9, scope: !1109)
!1111 = !DILocation(line: 408, column: 31, scope: !1109, atomGroup: 2, atomRank: 2)
!1112 = !DILocation(line: 408, column: 36, scope: !1109, atomGroup: 2, atomRank: 1)
!1113 = !DILocation(line: 408, column: 56, scope: !1109)
!1114 = !DILocation(line: 408, column: 39, scope: !1109)
!1115 = !DILocation(line: 408, column: 62, scope: !1109, atomGroup: 3, atomRank: 2)
!1116 = !DILocation(line: 408, column: 36, scope: !1109, atomGroup: 3, atomRank: 1)
!1117 = !DILocation(line: 409, column: 9, scope: !1118)
!1118 = distinct !DILexicalBlock(scope: !1109, file: !2, line: 408, column: 68)
!1119 = !DILocation(line: 410, column: 5, scope: !1118)
!1120 = !DILocation(line: 411, column: 5, scope: !1071, atomGroup: 5, atomRank: 1)
!1121 = distinct !DISubprogram(name: "Movie_CbError", scope: !2, file: !2, line: 415, type: !37, scopeLine: 415, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !1122, keyInstructions: true)
!1122 = !{!1123, !1124, !1125}
!1123 = !DILocalVariable(name: "mp", arg: 1, scope: !1121, file: !2, line: 415, type: !41)
!1124 = !DILocalVariable(name: "cbData", arg: 2, scope: !1121, file: !2, line: 415, type: !57)
!1125 = !DILocalVariable(name: "data", arg: 3, scope: !1121, file: !2, line: 415, type: !57)
!1126 = !DILocation(line: 0, scope: !1121)
!1127 = !DILocation(line: 416, column: 5, scope: !1121, atomGroup: 1, atomRank: 1)
!1128 = !DISubprogram(name: "Adx_Stop", scope: !17, file: !17, line: 54, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1129 = !DISubroutineType(types: !1130)
!1130 = !{null, !39}
!1131 = !DISubprogram(name: "sceMpegReset", scope: !2, file: !2, line: 19, type: !1132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1132 = !DISubroutineType(types: !1133)
!1133 = !{!39, !41}
!1134 = !DISubprogram(name: "sceMpegDelete", scope: !2, file: !2, line: 17, type: !1132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1135 = !DISubprogram(name: "ADXF_Close", scope: !2, file: !2, line: 27, type: !1136, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1136 = !DISubroutineType(types: !1137)
!1137 = !{null, !441}
!1138 = !DISubprogram(name: "Heap_Free", scope: !875, file: !875, line: 24, type: !1139, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1139 = !DISubroutineType(types: !1140)
!1140 = !{null, !57}
!1141 = distinct !DISubprogram(name: "Movie_PlayOpening", scope: !2, file: !2, line: 250, type: !423, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, keyInstructions: true)
!1142 = !DILocation(line: 251, column: 5, scope: !1141)
!1143 = !DILocation(line: 252, column: 5, scope: !1141)
!1144 = !DILocation(line: 253, column: 5, scope: !1141)
!1145 = !DILocation(line: 254, column: 1, scope: !1141, atomGroup: 1, atomRank: 1)
!1146 = distinct !DISubprogram(name: "Movie_Run", scope: !2, file: !2, line: 264, type: !423, scopeLine: 264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !1147, keyInstructions: true)
!1147 = !{!1148, !1149, !1150, !1151}
!1148 = !DILocalVariable(name: "m", scope: !1146, file: !2, line: 265, type: !436)
!1149 = !DILocalVariable(name: "mp", scope: !1146, file: !2, line: 266, type: !991)
!1150 = !DILocalVariable(name: "wait", scope: !1146, file: !2, line: 267, type: !39)
!1151 = !DILocalVariable(name: "skip", scope: !1146, file: !2, line: 268, type: !39)
!1152 = !DILocation(line: 0, scope: !1146)
!1153 = !DILocation(line: 270, column: 19, scope: !1146)
!1154 = !DILocation(line: 270, column: 19, scope: !1146, atomGroup: 3, atomRank: 2)
!1155 = !DILocation(line: 270, column: 19, scope: !1146, atomGroup: 3, atomRank: 1)
!1156 = !DILocation(line: 271, column: 9, scope: !1146, atomGroup: 4, atomRank: 2)
!1157 = !DILocation(line: 272, column: 14, scope: !1146, atomGroup: 5, atomRank: 2)
!1158 = !DILocation(line: 273, column: 22, scope: !1146)
!1159 = !DILocation(line: 273, column: 22, scope: !1146, atomGroup: 6, atomRank: 2)
!1160 = !DILocation(line: 273, column: 17, scope: !1146, atomGroup: 6, atomRank: 1)
!1161 = !DILocation(line: 274, column: 23, scope: !1146)
!1162 = !DILocation(line: 274, column: 23, scope: !1146, atomGroup: 7, atomRank: 2)
!1163 = !DILocation(line: 274, column: 18, scope: !1146, atomGroup: 7, atomRank: 1)
!1164 = !DILocation(line: 275, column: 33, scope: !1146, atomGroup: 8, atomRank: 2)
!1165 = !DILocation(line: 275, column: 19, scope: !1146, atomGroup: 8, atomRank: 1)
!1166 = !DILocation(line: 276, column: 20, scope: !1146, atomGroup: 9, atomRank: 1)
!1167 = !DILocation(line: 277, column: 22, scope: !1146, atomGroup: 10, atomRank: 1)
!1168 = !DILocation(line: 278, column: 5, scope: !1146)
!1169 = !DILocation(line: 279, column: 5, scope: !1146)
!1170 = !DILocation(line: 534, column: 11, scope: !984, inlinedAt: !1171)
!1171 = distinct !DILocation(line: 280, column: 5, scope: !1146)
!1172 = !DILocation(line: 0, scope: !984, inlinedAt: !1171)
!1173 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !1171, atomGroup: 101, atomRank: 3)
!1174 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !1171, atomGroup: 101, atomRank: 2)
!1175 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !1171, atomGroup: 102, atomRank: 2)
!1176 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !1171, atomGroup: 102, atomRank: 1)
!1177 = !DILocation(line: 534, column: 19, scope: !984, inlinedAt: !1171, atomGroup: 1, atomRank: 2)
!1178 = !DILocation(line: 541, column: 20, scope: !996, inlinedAt: !1171)
!1179 = !DILocation(line: 541, column: 33, scope: !996, inlinedAt: !1171)
!1180 = !DILocation(line: 541, column: 26, scope: !996, inlinedAt: !1171, atomGroup: 6, atomRank: 2)
!1181 = !DILocation(line: 542, column: 38, scope: !996, inlinedAt: !1171)
!1182 = !DILocation(line: 542, column: 43, scope: !996, inlinedAt: !1171)
!1183 = !DILocation(line: 542, column: 33, scope: !996, inlinedAt: !1171)
!1184 = !DILocation(line: 542, column: 13, scope: !996, inlinedAt: !1171, atomGroup: 7, atomRank: 2)
!1185 = !DILocation(line: 544, column: 15, scope: !1011, inlinedAt: !1171, atomGroup: 9, atomRank: 2)
!1186 = !DILocation(line: 544, column: 15, scope: !1011, inlinedAt: !1171, atomGroup: 9, atomRank: 1)
!1187 = !DILocation(line: 545, column: 18, scope: !1014, inlinedAt: !1171)
!1188 = !DILocation(line: 545, column: 23, scope: !1014, inlinedAt: !1171, atomGroup: 10, atomRank: 1)
!1189 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !1171, atomGroup: 3, atomRank: 3)
!1190 = !DILocation(line: 537, column: 15, scope: !996, inlinedAt: !1171, atomGroup: 3, atomRank: 2)
!1191 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !1171, atomGroup: 4, atomRank: 2)
!1192 = !DILocation(line: 538, column: 17, scope: !999, inlinedAt: !1171, atomGroup: 4, atomRank: 1)
!1193 = distinct !{!1193, !1194, !1195}
!1194 = !DILocation(line: 536, column: 5, scope: !984, inlinedAt: !1171)
!1195 = !DILocation(line: 550, column: 15, scope: !984, inlinedAt: !1171)
!1196 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !1171)
!1197 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !1171, atomGroup: 12, atomRank: 2)
!1198 = !DILocation(line: 548, column: 18, scope: !996, inlinedAt: !1171, atomGroup: 12, atomRank: 1)
!1199 = !DILocation(line: 549, column: 9, scope: !996, inlinedAt: !1171, atomGroup: 13, atomRank: 1)
!1200 = !DILocation(line: 281, column: 5, scope: !1146)
!1201 = !DILocation(line: 282, column: 5, scope: !1146)
!1202 = !DILocation(line: 283, column: 5, scope: !1146)
!1203 = !DILocation(line: 284, column: 8, scope: !1146)
!1204 = !DILocation(line: 284, column: 16, scope: !1146, atomGroup: 11, atomRank: 1)
!1205 = !DILocation(line: 285, column: 5, scope: !1146)
!1206 = !DILocation(line: 286, column: 13, scope: !1146)
!1207 = !DILocation(line: 286, column: 12, scope: !1146)
!1208 = !DILocation(line: 286, column: 5, scope: !1146, atomGroup: 169, atomRank: 1)
!1209 = !DILocation(line: 287, column: 9, scope: !1210)
!1210 = distinct !DILexicalBlock(scope: !1146, file: !2, line: 286, column: 31)
!1211 = !DILocation(line: 288, column: 9, scope: !1210)
!1212 = !DILocation(line: 289, column: 9, scope: !1210)
!1213 = !DILocation(line: 290, column: 13, scope: !1214, atomGroup: 14, atomRank: 2)
!1214 = distinct !DILexicalBlock(scope: !1210, file: !2, line: 290, column: 13)
!1215 = !DILocation(line: 290, column: 13, scope: !1214, atomGroup: 14, atomRank: 1)
!1216 = !DILocation(line: 291, column: 17, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1218, file: !2, line: 291, column: 17)
!1218 = distinct !DILexicalBlock(scope: !1214, file: !2, line: 290, column: 19)
!1219 = !DILocation(line: 291, column: 17, scope: !1217, atomGroup: 15, atomRank: 2)
!1220 = !DILocation(line: 291, column: 17, scope: !1217, atomGroup: 15, atomRank: 1)
!1221 = !DILocation(line: 292, column: 26, scope: !1222, atomGroup: 16, atomRank: 2)
!1222 = distinct !DILexicalBlock(scope: !1223, file: !2, line: 292, column: 21)
!1223 = distinct !DILexicalBlock(scope: !1217, file: !2, line: 291, column: 33)
!1224 = !DILocation(line: 292, column: 26, scope: !1222, atomGroup: 16, atomRank: 1)
!1225 = !DILocation(line: 295, column: 21, scope: !1223, atomGroup: 18, atomRank: 2)
!1226 = !DILocation(line: 296, column: 13, scope: !1223)
!1227 = !DILocation(line: 297, column: 28, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1214, file: !2, line: 297, column: 20)
!1229 = !DILocation(line: 297, column: 40, scope: !1228)
!1230 = !DILocation(line: 297, column: 40, scope: !1228, atomGroup: 19, atomRank: 2)
!1231 = !DILocation(line: 297, column: 40, scope: !1228, atomGroup: 19, atomRank: 1)
!1232 = !DILocation(line: 298, column: 13, scope: !1233)
!1233 = distinct !DILexicalBlock(scope: !1228, file: !2, line: 297, column: 50)
!1234 = !DILocation(line: 300, column: 9, scope: !1233)
!1235 = !DILocation(line: 301, column: 34, scope: !1210)
!1236 = !DILocation(line: 301, column: 31, scope: !1210)
!1237 = !DILocation(line: 301, column: 9, scope: !1210)
!1238 = !DILocation(line: 302, column: 9, scope: !1210)
!1239 = !DILocation(line: 303, column: 28, scope: !1210)
!1240 = !DILocation(line: 303, column: 23, scope: !1210, atomGroup: 21, atomRank: 2)
!1241 = !DILocation(line: 303, column: 23, scope: !1210, atomGroup: 21, atomRank: 1)
!1242 = !DILocation(line: 303, scope: !1210)
!1243 = !DILocation(line: 303, column: 23, scope: !1210)
!1244 = !DILocation(line: 0, scope: !406, inlinedAt: !1245)
!1245 = distinct !DILocation(line: 303, column: 9, scope: !1210)
!1246 = !DILocation(line: 170, column: 53, scope: !406, inlinedAt: !1245, atomGroup: 1, atomRank: 2)
!1247 = !DILocation(line: 170, column: 51, scope: !406, inlinedAt: !1245, atomGroup: 1, atomRank: 1)
!1248 = !DILocation(line: 174, column: 51, scope: !406, inlinedAt: !1245, atomGroup: 2, atomRank: 1)
!1249 = !DILocation(line: 175, column: 6, scope: !406, inlinedAt: !1245)
!1250 = !DILocation(line: 175, column: 22, scope: !406, inlinedAt: !1245, atomGroup: 3, atomRank: 1)
!1251 = !DILocation(line: 304, column: 9, scope: !1210)
!1252 = !DILocation(line: 305, column: 9, scope: !1210)
!1253 = !DILocation(line: 306, column: 9, scope: !1210)
!1254 = !DILocation(line: 307, column: 19, scope: !1255)
!1255 = distinct !DILexicalBlock(scope: !1256, file: !2, line: 307, column: 17)
!1256 = distinct !DILexicalBlock(scope: !1210, file: !2, line: 306, column: 12)
!1257 = !DILocation(line: 307, column: 38, scope: !1255, atomGroup: 22, atomRank: 2)
!1258 = !DILocation(line: 307, column: 17, scope: !1255, atomGroup: 22, atomRank: 1)
!1259 = !DILocation(line: 310, column: 33, scope: !1260)
!1260 = distinct !DILexicalBlock(scope: !1256, file: !2, line: 310, column: 17)
!1261 = !DILocation(line: 310, column: 17, scope: !1260)
!1262 = !DILocation(line: 310, column: 39, scope: !1260, atomGroup: 24, atomRank: 2)
!1263 = !DILocation(line: 310, column: 44, scope: !1260, atomGroup: 24, atomRank: 1)
!1264 = !DILocation(line: 310, column: 64, scope: !1260)
!1265 = !DILocation(line: 310, column: 47, scope: !1260)
!1266 = !DILocation(line: 310, column: 70, scope: !1260, atomGroup: 25, atomRank: 2)
!1267 = !DILocation(line: 310, column: 44, scope: !1260, atomGroup: 25, atomRank: 1)
!1268 = !DILocation(line: 311, column: 17, scope: !1269)
!1269 = distinct !DILexicalBlock(scope: !1260, file: !2, line: 310, column: 76)
!1270 = !DILocation(line: 312, column: 13, scope: !1269)
!1271 = !DILocalVariable(name: "full", arg: 1, scope: !1272, file: !2, line: 420, type: !39)
!1272 = distinct !DISubprogram(name: "Movie_FindBuf", scope: !2, file: !2, line: 420, type: !1273, scopeLine: 420, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !1276, keyInstructions: true)
!1273 = !DISubroutineType(types: !1274)
!1274 = !{!1275, !39}
!1275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !450, size: 64)
!1276 = !{!1271, !1277, !1278, !1279, !1280, !1281}
!1277 = !DILocalVariable(name: "m", scope: !1272, file: !2, line: 421, type: !436)
!1278 = !DILocalVariable(name: "best", scope: !1272, file: !2, line: 422, type: !475)
!1279 = !DILocalVariable(name: "buf", scope: !1272, file: !2, line: 423, type: !475)
!1280 = !DILocalVariable(name: "i", scope: !1272, file: !2, line: 424, type: !39)
!1281 = !DILocalVariable(name: "end", scope: !1272, file: !2, line: 425, type: !39)
!1282 = !DILocation(line: 0, scope: !1272, inlinedAt: !1283)
!1283 = distinct !DILocation(line: 313, column: 18, scope: !1210)
!1284 = !DILocation(line: 421, column: 32, scope: !1272, inlinedAt: !1283, atomGroup: 1, atomRank: 2)
!1285 = !DILocation(line: 423, column: 40, scope: !1272, inlinedAt: !1283)
!1286 = !DILocation(line: 0, scope: !1287, inlinedAt: !1283)
!1287 = distinct !DILexicalBlock(scope: !1272, file: !2, line: 427, column: 9)
!1288 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1283, atomGroup: 21, atomRank: 1)
!1289 = distinct !DILexicalBlock(scope: !1290, file: !2, line: 443, column: 17)
!1290 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 442, column: 40)
!1291 = distinct !DILexicalBlock(scope: !1292, file: !2, line: 442, column: 9)
!1292 = distinct !DILexicalBlock(scope: !1287, file: !2, line: 441, column: 12)
!1293 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1283, atomGroup: 25, atomRank: 2)
!1294 = !DILocation(line: 443, column: 23, scope: !1289, inlinedAt: !1283)
!1295 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1283, atomGroup: 75, atomRank: 2)
!1296 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1283, atomGroup: 75, atomRank: 1)
!1297 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1283, atomGroup: 77, atomRank: 2)
!1298 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1283, atomGroup: 80, atomRank: 2)
!1299 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1283, atomGroup: 80, atomRank: 1)
!1300 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1283, atomGroup: 82, atomRank: 2)
!1301 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1283, atomGroup: 85, atomRank: 2)
!1302 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1283, atomGroup: 85, atomRank: 1)
!1303 = !DILocation(line: 449, column: 12, scope: !1272, inlinedAt: !1283, atomGroup: 28, atomRank: 2)
!1304 = !DILocation(line: 313, column: 35, scope: !1210, atomGroup: 26, atomRank: 1)
!1305 = !DILocation(line: 313, column: 9, scope: !1256, atomGroup: 27, atomRank: 1)
!1306 = distinct !{!1306, !1253, !1307}
!1307 = !DILocation(line: 313, column: 39, scope: !1210)
!1308 = !DILocation(line: 314, column: 9, scope: !1210)
!1309 = !DILocation(line: 286, column: 5, scope: !1146, atomGroup: 13, atomRank: 1)
!1310 = distinct !{!1310, !1311, !1312}
!1311 = !DILocation(line: 286, column: 5, scope: !1146)
!1312 = !DILocation(line: 315, column: 5, scope: !1146)
!1313 = !DILocation(line: 316, column: 5, scope: !1146)
!1314 = !DILocation(line: 317, column: 5, scope: !1146)
!1315 = !DILocation(line: 318, column: 5, scope: !1146)
!1316 = !DILocation(line: 319, column: 5, scope: !1146)
!1317 = !DILocation(line: 320, column: 5, scope: !1146)
!1318 = !DILocation(line: 321, column: 5, scope: !1146)
!1319 = !DILocation(line: 322, column: 5, scope: !1146)
!1320 = !DILocation(line: 323, column: 5, scope: !1146)
!1321 = !DILocation(line: 324, column: 5, scope: !1146)
!1322 = !DILocation(line: 325, column: 1, scope: !1146, atomGroup: 28, atomRank: 1)
!1323 = distinct !DISubprogram(name: "Movie_PlayEnding", scope: !2, file: !2, line: 257, type: !423, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, keyInstructions: true)
!1324 = !DILocation(line: 258, column: 5, scope: !1323)
!1325 = !DILocation(line: 259, column: 5, scope: !1323)
!1326 = !DILocation(line: 260, column: 5, scope: !1323)
!1327 = !DILocation(line: 261, column: 1, scope: !1323, atomGroup: 1, atomRank: 1)
!1328 = !DISubprogram(name: "Timer_Init", scope: !2, file: !2, line: 37, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1329 = distinct !DISubprogram(name: "Movie_FillBufs", scope: !2, file: !2, line: 516, type: !428, scopeLine: 516, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !1330, keyInstructions: true)
!1330 = !{!1331, !1332}
!1331 = !DILocalVariable(name: "total", scope: !1329, file: !2, line: 517, type: !39)
!1332 = !DILocalVariable(name: "buf", scope: !1329, file: !2, line: 518, type: !475)
!1333 = !DILocation(line: 0, scope: !1329)
!1334 = !DILocation(line: 520, column: 5, scope: !1329)
!1335 = !DILocation(line: 0, scope: !1272, inlinedAt: !1336)
!1336 = distinct !DILocation(line: 520, column: 19, scope: !1329)
!1337 = !DILocation(line: 421, column: 32, scope: !1272, inlinedAt: !1336, atomGroup: 1, atomRank: 2)
!1338 = !DILocation(line: 423, column: 40, scope: !1272, inlinedAt: !1336)
!1339 = !DILocation(line: 0, scope: !1287, inlinedAt: !1336)
!1340 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1336, atomGroup: 21, atomRank: 1)
!1341 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1336, atomGroup: 25, atomRank: 2)
!1342 = !DILocation(line: 443, column: 23, scope: !1289, inlinedAt: !1336)
!1343 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1336, atomGroup: 75, atomRank: 2)
!1344 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1336, atomGroup: 75, atomRank: 1)
!1345 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1336, atomGroup: 77, atomRank: 2)
!1346 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1336, atomGroup: 80, atomRank: 2)
!1347 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1336, atomGroup: 80, atomRank: 1)
!1348 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1336, atomGroup: 82, atomRank: 2)
!1349 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1336, atomGroup: 85, atomRank: 2)
!1350 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1336, atomGroup: 85, atomRank: 1)
!1351 = !DILocation(line: 449, column: 12, scope: !1272, inlinedAt: !1336, atomGroup: 167, atomRank: 2)
!1352 = !DILocalVariable(name: "buf", arg: 1, scope: !1353, file: !2, line: 456, type: !1275)
!1353 = distinct !DISubprogram(name: "Movie_ReadBuf", scope: !2, file: !2, line: 456, type: !1354, scopeLine: 456, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !1356, keyInstructions: true)
!1354 = !DISubroutineType(types: !1355)
!1355 = !{!39, !1275, !521}
!1356 = !{!1352, !1357, !1358, !1359, !1360}
!1357 = !DILocalVariable(name: "tag", arg: 2, scope: !1353, file: !2, line: 456, type: !521)
!1358 = !DILocalVariable(name: "m", scope: !1353, file: !2, line: 457, type: !436)
!1359 = !DILocalVariable(name: "pos", scope: !1353, file: !2, line: 458, type: !39)
!1360 = !DILocalVariable(name: "n", scope: !1353, file: !2, line: 459, type: !39)
!1361 = !DILocation(line: 0, scope: !1353, inlinedAt: !1362)
!1362 = distinct !DILocation(line: 521, column: 18, scope: !1363)
!1363 = distinct !DILexicalBlock(scope: !1329, file: !2, line: 520, column: 43)
!1364 = !DILocation(line: 461, column: 13, scope: !1365, inlinedAt: !1362, atomGroup: 2, atomRank: 2)
!1365 = distinct !DILexicalBlock(scope: !1353, file: !2, line: 461, column: 9)
!1366 = !DILocation(line: 461, column: 13, scope: !1365, inlinedAt: !1362, atomGroup: 2, atomRank: 1)
!1367 = !DILocation(line: 464, column: 5, scope: !1353, inlinedAt: !1362)
!1368 = !DILocation(line: 465, column: 24, scope: !1353, inlinedAt: !1362)
!1369 = !DILocation(line: 465, column: 11, scope: !1353, inlinedAt: !1362, atomGroup: 4, atomRank: 2)
!1370 = !DILocation(line: 466, column: 24, scope: !1353, inlinedAt: !1362)
!1371 = !DILocation(line: 466, column: 42, scope: !1353, inlinedAt: !1362)
!1372 = !DILocation(line: 466, column: 37, scope: !1353, inlinedAt: !1362)
!1373 = !DILocation(line: 466, column: 9, scope: !1353, inlinedAt: !1362, atomGroup: 5, atomRank: 2)
!1374 = !DILocation(line: 467, column: 11, scope: !1375, inlinedAt: !1362, atomGroup: 6, atomRank: 2)
!1375 = distinct !DILexicalBlock(scope: !1353, file: !2, line: 467, column: 9)
!1376 = !DILocation(line: 467, column: 11, scope: !1375, inlinedAt: !1362, atomGroup: 6, atomRank: 1)
!1377 = !DILocation(line: 470, column: 5, scope: !1353, inlinedAt: !1362)
!1378 = !DILocation(line: 472, column: 14, scope: !1379, inlinedAt: !1362)
!1379 = distinct !DILexicalBlock(scope: !1353, file: !2, line: 471, column: 8)
!1380 = !DILocation(line: 472, column: 19, scope: !1379, inlinedAt: !1362, atomGroup: 8, atomRank: 1)
!1381 = !DILocation(line: 473, column: 14, scope: !1379, inlinedAt: !1362)
!1382 = !DILocation(line: 473, column: 23, scope: !1379, inlinedAt: !1362, atomGroup: 9, atomRank: 1)
!1383 = !DILocation(line: 474, column: 14, scope: !1379, inlinedAt: !1362)
!1384 = !DILocation(line: 474, column: 18, scope: !1379, inlinedAt: !1362, atomGroup: 10, atomRank: 1)
!1385 = !DILocation(line: 475, column: 14, scope: !1379, inlinedAt: !1362)
!1386 = !DILocation(line: 475, column: 22, scope: !1379, inlinedAt: !1362, atomGroup: 11, atomRank: 1)
!1387 = !DILocation(line: 476, column: 24, scope: !1379, inlinedAt: !1362, atomGroup: 12, atomRank: 2)
!1388 = !DILocation(line: 476, column: 14, scope: !1379, inlinedAt: !1362)
!1389 = !DILocation(line: 476, column: 20, scope: !1379, inlinedAt: !1362, atomGroup: 12, atomRank: 1)
!1390 = !DILocation(line: 477, column: 23, scope: !1379, inlinedAt: !1362)
!1391 = !DILocation(line: 477, column: 23, scope: !1379, inlinedAt: !1362, atomGroup: 13, atomRank: 2)
!1392 = !DILocation(line: 477, column: 14, scope: !1379, inlinedAt: !1362)
!1393 = !DILocation(line: 477, column: 18, scope: !1379, inlinedAt: !1362, atomGroup: 13, atomRank: 1)
!1394 = !DILocation(line: 479, column: 11, scope: !1353, inlinedAt: !1362, atomGroup: 14, atomRank: 2)
!1395 = !DILocation(line: 479, column: 11, scope: !1353, inlinedAt: !1362, atomGroup: 14, atomRank: 1)
!1396 = !DILocation(line: 480, column: 5, scope: !1353, inlinedAt: !1362, atomGroup: 15, atomRank: 1)
!1397 = !DILocation(line: 521, column: 15, scope: !1363, atomGroup: 5, atomRank: 2)
!1398 = distinct !{!1398, !1334, !1399}
!1399 = !DILocation(line: 522, column: 5, scope: !1329)
!1400 = !DILocation(line: 523, column: 5, scope: !1329, atomGroup: 7, atomRank: 1)
!1401 = !DILocation(line: 534, column: 11, scope: !984)
!1402 = !DILocation(line: 0, scope: !984)
!1403 = !DILocation(line: 537, column: 15, scope: !996, atomGroup: 101, atomRank: 3)
!1404 = !DILocation(line: 537, column: 15, scope: !996, atomGroup: 101, atomRank: 2)
!1405 = !DILocation(line: 538, column: 17, scope: !999, atomGroup: 102, atomRank: 2)
!1406 = !DILocation(line: 538, column: 17, scope: !999, atomGroup: 102, atomRank: 1)
!1407 = !DILocation(line: 534, column: 19, scope: !984, atomGroup: 1, atomRank: 2)
!1408 = !DILocation(line: 541, column: 20, scope: !996)
!1409 = !DILocation(line: 541, column: 33, scope: !996)
!1410 = !DILocation(line: 541, column: 26, scope: !996, atomGroup: 6, atomRank: 2)
!1411 = !DILocation(line: 542, column: 38, scope: !996)
!1412 = !DILocation(line: 542, column: 43, scope: !996)
!1413 = !DILocation(line: 542, column: 33, scope: !996)
!1414 = !DILocation(line: 542, column: 13, scope: !996, atomGroup: 7, atomRank: 2)
!1415 = !DILocation(line: 543, column: 15, scope: !996, atomGroup: 8, atomRank: 2)
!1416 = !DILocation(line: 544, column: 15, scope: !1011, atomGroup: 9, atomRank: 2)
!1417 = !DILocation(line: 544, column: 15, scope: !1011, atomGroup: 9, atomRank: 1)
!1418 = !DILocation(line: 545, column: 18, scope: !1014)
!1419 = !DILocation(line: 545, column: 23, scope: !1014, atomGroup: 10, atomRank: 1)
!1420 = !DILocation(line: 537, column: 15, scope: !996, atomGroup: 3, atomRank: 3)
!1421 = !DILocation(line: 537, column: 15, scope: !996, atomGroup: 3, atomRank: 2)
!1422 = !DILocation(line: 538, column: 17, scope: !999, atomGroup: 4, atomRank: 2)
!1423 = !DILocation(line: 538, column: 17, scope: !999, atomGroup: 4, atomRank: 1)
!1424 = distinct !{!1424, !1425, !1426}
!1425 = !DILocation(line: 536, column: 5, scope: !984)
!1426 = !DILocation(line: 550, column: 15, scope: !984)
!1427 = !DILocation(line: 548, column: 18, scope: !996)
!1428 = !DILocation(line: 548, column: 18, scope: !996, atomGroup: 12, atomRank: 2)
!1429 = !DILocation(line: 548, column: 18, scope: !996, atomGroup: 12, atomRank: 1)
!1430 = !DILocation(line: 549, column: 9, scope: !996, atomGroup: 13, atomRank: 1)
!1431 = !DILocation(line: 551, column: 5, scope: !984, atomGroup: 16, atomRank: 1)
!1432 = !DISubprogram(name: "sceGsSyncV", scope: !1433, file: !1433, line: 109, type: !1434, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1433 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!1434 = !DISubroutineType(types: !1435)
!1435 = !{!39, !39}
!1436 = !DISubprogram(name: "Timer_Start", scope: !2, file: !2, line: 38, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1437 = !DISubprogram(name: "Adx_Resume", scope: !17, file: !17, line: 57, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1438 = !DISubprogram(name: "sceMpegIsEnd", scope: !2, file: !2, line: 20, type: !1132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1439 = !DISubprogram(name: "Timer_Reset", scope: !2, file: !2, line: 39, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1440 = !DISubprogram(name: "Gfx_BeginFrame", scope: !1433, file: !1433, line: 117, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1441 = !DISubprogram(name: "Pad_Update", scope: !2, file: !2, line: 42, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1442 = !DISubprogram(name: "Fade_IsDone", scope: !1443, file: !1443, line: 86, type: !1434, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1443 = !DIFile(filename: "include/sys/fade.h", directory: "/src")
!1444 = !DISubprogram(name: "Fade_Start", scope: !1443, file: !1443, line: 87, type: !1445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1445 = !DISubroutineType(types: !1446)
!1446 = !{null, !39, !39, !1447}
!1447 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !29, line: 21, baseType: !1448)
!1448 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!1449 = !DISubprogram(name: "sceMpegGetPicture", scope: !2, file: !2, line: 18, type: !882, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1450 = !DISubprogram(name: "sceGsSyncPath", scope: !1433, file: !1433, line: 110, type: !1451, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1451 = !DISubroutineType(types: !1452)
!1452 = !{!39, !39, !1453}
!1453 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !29, line: 16, baseType: !1454)
!1454 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1455 = !DISubprogram(name: "Dma_Flush", scope: !103, file: !103, line: 123, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1456 = !DISubprogram(name: "Timer_GetFrames", scope: !2, file: !2, line: 40, type: !1457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1457 = !DISubroutineType(types: !1458)
!1458 = !{!1447, !39}
!1459 = !DISubprogram(name: "ADXF_GetStat", scope: !2, file: !2, line: 29, type: !1460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1460 = !DISubroutineType(types: !1461)
!1461 = !{!39, !441}
!1462 = !DISubprogram(name: "func_00277A70", scope: !2, file: !2, line: 33, type: !1463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1463 = !DISubroutineType(types: !1464)
!1464 = !{!39, !444}
!1465 = distinct !DISubprogram(name: "Movie_ReadAhead", scope: !2, file: !2, line: 505, type: !1466, scopeLine: 505, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !1468, keyInstructions: true)
!1466 = !DISubroutineType(types: !1467)
!1467 = !{!39, !521}
!1468 = !{!1469, !1470, !1471}
!1469 = !DILocalVariable(name: "tag", arg: 1, scope: !1465, file: !2, line: 505, type: !521)
!1470 = !DILocalVariable(name: "buf", scope: !1465, file: !2, line: 506, type: !475)
!1471 = !DILocalVariable(name: "ret", scope: !1465, file: !2, line: 507, type: !39)
!1472 = !DILocation(line: 0, scope: !1465)
!1473 = !DILocation(line: 0, scope: !1272, inlinedAt: !1474)
!1474 = distinct !DILocation(line: 506, column: 37, scope: !1465)
!1475 = !DILocation(line: 421, column: 32, scope: !1272, inlinedAt: !1474, atomGroup: 1, atomRank: 2)
!1476 = !DILocation(line: 423, column: 40, scope: !1272, inlinedAt: !1474)
!1477 = !DILocation(line: 0, scope: !1287, inlinedAt: !1474)
!1478 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1474, atomGroup: 21, atomRank: 1)
!1479 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1474, atomGroup: 25, atomRank: 2)
!1480 = !DILocation(line: 443, column: 23, scope: !1289, inlinedAt: !1474)
!1481 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1474, atomGroup: 75, atomRank: 2)
!1482 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1474, atomGroup: 75, atomRank: 1)
!1483 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1474, atomGroup: 77, atomRank: 2)
!1484 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1474, atomGroup: 80, atomRank: 2)
!1485 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1474, atomGroup: 80, atomRank: 1)
!1486 = !DILocation(line: 442, column: 36, scope: !1291, inlinedAt: !1474, atomGroup: 82, atomRank: 2)
!1487 = !DILocation(line: 443, column: 18, scope: !1289, inlinedAt: !1474, atomGroup: 85, atomRank: 2)
!1488 = !DILocation(line: 443, column: 17, scope: !1289, inlinedAt: !1474, atomGroup: 85, atomRank: 1)
!1489 = !DILocation(line: 449, column: 12, scope: !1272, inlinedAt: !1474, atomGroup: 103, atomRank: 2)
!1490 = !DILocation(line: 0, scope: !1353, inlinedAt: !1491)
!1491 = distinct !DILocation(line: 510, column: 15, scope: !1492)
!1492 = distinct !DILexicalBlock(scope: !1493, file: !2, line: 509, column: 19)
!1493 = distinct !DILexicalBlock(scope: !1465, file: !2, line: 509, column: 9)
!1494 = !DILocation(line: 461, column: 13, scope: !1365, inlinedAt: !1491, atomGroup: 2, atomRank: 2)
!1495 = !DILocation(line: 461, column: 13, scope: !1365, inlinedAt: !1491, atomGroup: 2, atomRank: 1)
!1496 = !DILocation(line: 464, column: 5, scope: !1353, inlinedAt: !1491)
!1497 = !DILocation(line: 465, column: 24, scope: !1353, inlinedAt: !1491)
!1498 = !DILocation(line: 465, column: 11, scope: !1353, inlinedAt: !1491, atomGroup: 4, atomRank: 2)
!1499 = !DILocation(line: 466, column: 24, scope: !1353, inlinedAt: !1491)
!1500 = !DILocation(line: 466, column: 42, scope: !1353, inlinedAt: !1491)
!1501 = !DILocation(line: 466, column: 37, scope: !1353, inlinedAt: !1491)
!1502 = !DILocation(line: 466, column: 9, scope: !1353, inlinedAt: !1491, atomGroup: 5, atomRank: 2)
!1503 = !DILocation(line: 467, column: 11, scope: !1375, inlinedAt: !1491, atomGroup: 6, atomRank: 2)
!1504 = !DILocation(line: 467, column: 11, scope: !1375, inlinedAt: !1491, atomGroup: 6, atomRank: 1)
!1505 = !DILocation(line: 470, column: 5, scope: !1353, inlinedAt: !1491)
!1506 = !DILocation(line: 472, column: 14, scope: !1379, inlinedAt: !1491)
!1507 = !DILocation(line: 472, column: 19, scope: !1379, inlinedAt: !1491, atomGroup: 8, atomRank: 1)
!1508 = !DILocation(line: 473, column: 14, scope: !1379, inlinedAt: !1491)
!1509 = !DILocation(line: 473, column: 23, scope: !1379, inlinedAt: !1491, atomGroup: 9, atomRank: 1)
!1510 = !DILocation(line: 474, column: 14, scope: !1379, inlinedAt: !1491)
!1511 = !DILocation(line: 474, column: 18, scope: !1379, inlinedAt: !1491, atomGroup: 10, atomRank: 1)
!1512 = !DILocation(line: 475, column: 14, scope: !1379, inlinedAt: !1491)
!1513 = !DILocation(line: 475, column: 22, scope: !1379, inlinedAt: !1491, atomGroup: 11, atomRank: 1)
!1514 = !DILocation(line: 476, column: 24, scope: !1379, inlinedAt: !1491, atomGroup: 12, atomRank: 2)
!1515 = !DILocation(line: 476, column: 14, scope: !1379, inlinedAt: !1491)
!1516 = !DILocation(line: 476, column: 20, scope: !1379, inlinedAt: !1491, atomGroup: 12, atomRank: 1)
!1517 = !DILocation(line: 477, column: 23, scope: !1379, inlinedAt: !1491)
!1518 = !DILocation(line: 477, column: 23, scope: !1379, inlinedAt: !1491, atomGroup: 13, atomRank: 2)
!1519 = !DILocation(line: 477, column: 14, scope: !1379, inlinedAt: !1491)
!1520 = !DILocation(line: 477, column: 18, scope: !1379, inlinedAt: !1491, atomGroup: 13, atomRank: 1)
!1521 = !DILocation(line: 479, column: 11, scope: !1353, inlinedAt: !1491, atomGroup: 14, atomRank: 2)
!1522 = !DILocation(line: 479, column: 11, scope: !1353, inlinedAt: !1491, atomGroup: 14, atomRank: 1)
!1523 = !DILocation(line: 480, column: 5, scope: !1353, inlinedAt: !1491, atomGroup: 15, atomRank: 1)
!1524 = !DILocation(line: 512, column: 5, scope: !1465, atomGroup: 6, atomRank: 1)
!1525 = !DILocation(line: 0, scope: !1272)
!1526 = !DILocation(line: 421, column: 32, scope: !1272, atomGroup: 1, atomRank: 2)
!1527 = !DILocation(line: 423, column: 40, scope: !1272)
!1528 = !DILocation(line: 427, column: 9, scope: !1287, atomGroup: 4, atomRank: 2)
!1529 = !DILocation(line: 0, scope: !1287)
!1530 = !DILocation(line: 427, column: 9, scope: !1287, atomGroup: 4, atomRank: 1)
!1531 = !DILocation(line: 428, column: 36, scope: !1532, atomGroup: 13, atomRank: 2)
!1532 = distinct !DILexicalBlock(scope: !1533, file: !2, line: 428, column: 9)
!1533 = distinct !DILexicalBlock(scope: !1287, file: !2, line: 427, column: 15)
!1534 = !DILocation(line: 429, column: 22, scope: !1535)
!1535 = distinct !DILexicalBlock(scope: !1536, file: !2, line: 429, column: 17)
!1536 = distinct !DILexicalBlock(scope: !1532, file: !2, line: 428, column: 40)
!1537 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 54, atomRank: 2)
!1538 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 8, atomRank: 1)
!1539 = !DILocation(line: 443, column: 17, scope: !1289, atomGroup: 21, atomRank: 1)
!1540 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 54, atomRank: 1)
!1541 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 91, atomRank: 1)
!1542 = !DILocation(line: 430, column: 39, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1544, file: !2, line: 430, column: 21)
!1544 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 429, column: 28)
!1545 = !DILocation(line: 430, column: 51, scope: !1543)
!1546 = !DILocation(line: 430, column: 43, scope: !1543, atomGroup: 56, atomRank: 2)
!1547 = !DILocation(line: 430, column: 31, scope: !1543, atomGroup: 56, atomRank: 1)
!1548 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 61, atomRank: 2)
!1549 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 61, atomRank: 1)
!1550 = !DILocation(line: 428, column: 36, scope: !1532, atomGroup: 93, atomRank: 2)
!1551 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 94, atomRank: 2)
!1552 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 94, atomRank: 1)
!1553 = !DILocation(line: 428, column: 36, scope: !1532, atomGroup: 58, atomRank: 2)
!1554 = !DILocation(line: 430, column: 43, scope: !1543, atomGroup: 63, atomRank: 2)
!1555 = !DILocation(line: 430, column: 31, scope: !1543, atomGroup: 63, atomRank: 1)
!1556 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 68, atomRank: 2)
!1557 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 68, atomRank: 1)
!1558 = !DILocation(line: 428, column: 36, scope: !1532, atomGroup: 96, atomRank: 2)
!1559 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 97, atomRank: 2)
!1560 = !DILocation(line: 429, column: 17, scope: !1535, atomGroup: 97, atomRank: 1)
!1561 = !DILocation(line: 428, column: 36, scope: !1532, atomGroup: 65, atomRank: 2)
!1562 = !DILocation(line: 430, column: 43, scope: !1543, atomGroup: 70, atomRank: 2)
!1563 = !DILocation(line: 430, column: 31, scope: !1543, atomGroup: 70, atomRank: 1)
!1564 = !DILocation(line: 436, column: 25, scope: !1565)
!1565 = distinct !DILexicalBlock(scope: !1566, file: !2, line: 435, column: 24)
!1566 = distinct !DILexicalBlock(scope: !1533, file: !2, line: 435, column: 13)
!1567 = !DILocation(line: 436, column: 42, scope: !1565)
!1568 = !DILocation(line: 436, column: 34, scope: !1565, atomGroup: 16, atomRank: 2)
!1569 = !DILocation(line: 437, column: 30, scope: !1570)
!1570 = distinct !DILexicalBlock(scope: !1565, file: !2, line: 437, column: 17)
!1571 = !DILocation(line: 437, column: 17, scope: !1570)
!1572 = !DILocation(line: 437, column: 36, scope: !1570, atomGroup: 17, atomRank: 2)
!1573 = !DILocation(line: 437, column: 36, scope: !1570, atomGroup: 17, atomRank: 1)
!1574 = !DILocation(line: 438, column: 17, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1570, file: !2, line: 437, column: 43)
!1576 = !DILocation(line: 439, column: 13, scope: !1575)
!1577 = !DILocation(line: 442, column: 36, scope: !1291, atomGroup: 25, atomRank: 2)
!1578 = !DILocation(line: 443, column: 23, scope: !1289)
!1579 = !DILocation(line: 443, column: 18, scope: !1289, atomGroup: 75, atomRank: 2)
!1580 = !DILocation(line: 443, column: 17, scope: !1289, atomGroup: 75, atomRank: 1)
!1581 = !DILocation(line: 442, column: 36, scope: !1291, atomGroup: 77, atomRank: 2)
!1582 = !DILocation(line: 443, column: 18, scope: !1289, atomGroup: 80, atomRank: 2)
!1583 = !DILocation(line: 443, column: 17, scope: !1289, atomGroup: 80, atomRank: 1)
!1584 = !DILocation(line: 442, column: 36, scope: !1291, atomGroup: 82, atomRank: 2)
!1585 = !DILocation(line: 443, column: 18, scope: !1289, atomGroup: 85, atomRank: 2)
!1586 = !DILocation(line: 443, column: 17, scope: !1289, atomGroup: 85, atomRank: 1)
!1587 = !DILocation(line: 449, column: 12, scope: !1272, atomGroup: 28, atomRank: 2)
!1588 = !DILocation(line: 449, column: 5, scope: !1272, atomGroup: 28, atomRank: 1)
!1589 = !DISubprogram(name: "Gfx_EndFrame", scope: !1433, file: !1433, line: 118, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1590 = !DISubprogram(name: "Fade_Reset", scope: !1443, file: !1443, line: 81, type: !1129, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1591 = !DISubprogram(name: "memcpy", scope: !2, file: !2, line: 12, type: !1592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1592 = !DISubroutineType(types: !1593)
!1593 = !{!57, !57, !1594, !28}
!1594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1595, size: 64)
!1595 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1596 = !DISubprogram(name: "ADXF_Tell", scope: !2, file: !2, line: 30, type: !1460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1597 = distinct !DISubprogram(name: "Movie_WaitRead", scope: !2, file: !2, line: 484, type: !1129, scopeLine: 484, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !13, retainedNodes: !1598, keyInstructions: true)
!1598 = !{!1599, !1600}
!1599 = !DILocalVariable(name: "sector", arg: 1, scope: !1597, file: !2, line: 484, type: !39)
!1600 = !DILocalVariable(name: "m", scope: !1597, file: !2, line: 485, type: !436)
!1601 = !DILocation(line: 0, scope: !1597)
!1602 = !DILocation(line: 485, column: 32, scope: !1597, atomGroup: 1, atomRank: 2)
!1603 = !DILocation(line: 487, column: 5, scope: !1597)
!1604 = !DILocation(line: 488, column: 16, scope: !1605)
!1605 = distinct !DILexicalBlock(scope: !1606, file: !2, line: 488, column: 13)
!1606 = distinct !DILexicalBlock(scope: !1597, file: !2, line: 487, column: 8)
!1607 = !DILocation(line: 488, column: 13, scope: !1605, atomGroup: 2, atomRank: 2)
!1608 = !DILocation(line: 488, column: 13, scope: !1605, atomGroup: 2, atomRank: 1)
!1609 = !DILocation(line: 489, column: 37, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1605, file: !2, line: 488, column: 25)
!1611 = !DILocation(line: 489, column: 21, scope: !1610, atomGroup: 3, atomRank: 2)
!1612 = !DILocation(line: 489, column: 13, scope: !1610, atomGroup: 3, atomRank: 1)
!1613 = !DILocation(line: 492, column: 21, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1615, file: !2, line: 492, column: 21)
!1615 = distinct !DILexicalBlock(scope: !1610, file: !2, line: 489, column: 44)
!1616 = !DILocation(line: 492, column: 40, scope: !1614, atomGroup: 4, atomRank: 2)
!1617 = !DILocation(line: 492, column: 40, scope: !1614, atomGroup: 4, atomRank: 1)
!1618 = !DILocation(line: 493, column: 35, scope: !1619)
!1619 = distinct !DILexicalBlock(scope: !1614, file: !2, line: 492, column: 57)
!1620 = !DILocation(line: 493, column: 21, scope: !1619)
!1621 = !DILocation(line: 494, column: 17, scope: !1619)
!1622 = !DILocation(line: 498, scope: !1597)
!1623 = !DILocation(line: 498, column: 14, scope: !1597, atomGroup: 6, atomRank: 1)
!1624 = !DILocation(line: 498, column: 27, scope: !1597)
!1625 = !DILocation(line: 498, column: 49, scope: !1597)
!1626 = !DILocation(line: 498, column: 5, scope: !1606, atomGroup: 49, atomRank: 1)
!1627 = !DILocation(line: 498, column: 56, scope: !1597)
!1628 = !DILocation(line: 498, column: 75, scope: !1597)
!1629 = !DILocation(line: 498, column: 5, scope: !1606, atomGroup: 8, atomRank: 1)
!1630 = !DILocation(line: 499, column: 12, scope: !1631)
!1631 = distinct !DILexicalBlock(scope: !1597, file: !2, line: 499, column: 9)
!1632 = !DILocation(line: 499, column: 9, scope: !1631, atomGroup: 9, atomRank: 2)
!1633 = !DILocation(line: 499, column: 9, scope: !1631, atomGroup: 9, atomRank: 1)
!1634 = !DILocation(line: 500, column: 23, scope: !1635)
!1635 = distinct !DILexicalBlock(scope: !1631, file: !2, line: 499, column: 21)
!1636 = !DILocation(line: 500, column: 9, scope: !1635)
!1637 = !DILocation(line: 501, column: 5, scope: !1635)
!1638 = !DILocation(line: 502, column: 1, scope: !1597, atomGroup: 10, atomRank: 1)
!1639 = !DILocation(line: 0, scope: !1353)
!1640 = !DILocation(line: 457, column: 32, scope: !1353, atomGroup: 1, atomRank: 2)
!1641 = !DILocation(line: 461, column: 13, scope: !1365, atomGroup: 2, atomRank: 2)
!1642 = !DILocation(line: 461, column: 13, scope: !1365, atomGroup: 2, atomRank: 1)
!1643 = !DILocation(line: 464, column: 5, scope: !1353)
!1644 = !DILocation(line: 465, column: 24, scope: !1353)
!1645 = !DILocation(line: 465, column: 11, scope: !1353, atomGroup: 4, atomRank: 2)
!1646 = !DILocation(line: 466, column: 24, scope: !1353)
!1647 = !DILocation(line: 466, column: 42, scope: !1353)
!1648 = !DILocation(line: 466, column: 37, scope: !1353)
!1649 = !DILocation(line: 466, column: 9, scope: !1353, atomGroup: 5, atomRank: 2)
!1650 = !DILocation(line: 467, column: 11, scope: !1375, atomGroup: 6, atomRank: 2)
!1651 = !DILocation(line: 467, column: 11, scope: !1375, atomGroup: 6, atomRank: 1)
!1652 = !DILocation(line: 470, column: 5, scope: !1353)
!1653 = !DILocation(line: 472, column: 14, scope: !1379)
!1654 = !DILocation(line: 472, column: 19, scope: !1379, atomGroup: 8, atomRank: 1)
!1655 = !DILocation(line: 473, column: 14, scope: !1379)
!1656 = !DILocation(line: 473, column: 23, scope: !1379, atomGroup: 9, atomRank: 1)
!1657 = !DILocation(line: 474, column: 14, scope: !1379)
!1658 = !DILocation(line: 474, column: 18, scope: !1379, atomGroup: 10, atomRank: 1)
!1659 = !DILocation(line: 475, column: 14, scope: !1379)
!1660 = !DILocation(line: 475, column: 22, scope: !1379, atomGroup: 11, atomRank: 1)
!1661 = !DILocation(line: 476, column: 24, scope: !1379, atomGroup: 12, atomRank: 2)
!1662 = !DILocation(line: 476, column: 14, scope: !1379)
!1663 = !DILocation(line: 476, column: 20, scope: !1379, atomGroup: 12, atomRank: 1)
!1664 = !DILocation(line: 477, column: 23, scope: !1379)
!1665 = !DILocation(line: 477, column: 23, scope: !1379, atomGroup: 13, atomRank: 2)
!1666 = !DILocation(line: 477, column: 14, scope: !1379)
!1667 = !DILocation(line: 477, column: 18, scope: !1379, atomGroup: 13, atomRank: 1)
!1668 = !DILocation(line: 479, column: 11, scope: !1353, atomGroup: 14, atomRank: 2)
!1669 = !DILocation(line: 479, column: 11, scope: !1353, atomGroup: 14, atomRank: 1)
!1670 = !DILocation(line: 480, column: 5, scope: !1353, atomGroup: 15, atomRank: 1)
!1671 = !DILocation(line: 481, column: 1, scope: !1353, atomGroup: 16, atomRank: 1)
!1672 = !DISubprogram(name: "ADXF_ReadNw", scope: !2, file: !2, line: 28, type: !1673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1673 = !DISubroutineType(types: !1674)
!1674 = !{!39, !441, !39, !57}
!1675 = !DISubprogram(name: "ADXM_ExecMain", scope: !2, file: !2, line: 34, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1676 = !DISubprogram(name: "ADXT_GetStat", scope: !2, file: !2, line: 31, type: !1463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1677 = !DISubprogram(name: "ADXT_Pause", scope: !2, file: !2, line: 32, type: !1678, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1678 = !DISubroutineType(types: !1679)
!1679 = !{null, !444, !39}
!1680 = !DISubprogram(name: "sceMpegDemuxPss", scope: !2, file: !2, line: 23, type: !882, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
