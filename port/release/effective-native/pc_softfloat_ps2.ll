; ModuleID = '/src/port/src/softfloat_ps2.c'
source_filename = "/src/port/src/softfloat_ps2.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [15 x i8] c"BT3_VU_NEAREST\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [16 x i8] c"BT3_FPU_NEAREST\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [15 x i8] c"BT3_VU_ADDHACK\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [18 x i8] c"BT3_FPU_NOADDHACK\00", align 1, !dbg !14
@mode.m.0 = internal unnamed_addr global i32 -1, align 16, !dbg !19
@mode.m.1 = internal unnamed_addr global i32 -1, align 4, !dbg !51
@mode.m.2 = internal unnamed_addr global i32 -1, align 8, !dbg !52
@mode.m.3 = internal unnamed_addr global i32 -1, align 4, !dbg !53

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @RefVu0_AddBits(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !62 {
    #dbg_value(i32 %0, !67, !DIExpression(), !69)
    #dbg_value(i32 %1, !68, !DIExpression(), !69)
    #dbg_value(i32 %0, !70, !DIExpression(), !74)
    #dbg_value(i32 %1, !73, !DIExpression(), !74)
    #dbg_value(i32 2, !46, !DIExpression(), !76)
  %3 = load i32, ptr @mode.m.2, align 8, !dbg !78
  %4 = icmp slt i32 %3, 0, !dbg !79
  br i1 %4, label %5, label %14, !dbg !80

5:                                                ; preds = %2
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str.2) #4, !dbg !81
    #dbg_value(ptr %6, !47, !DIExpression(), !82)
  %7 = icmp eq ptr %6, null, !dbg !83
  br i1 %7, label %12, label %8, !dbg !84

8:                                                ; preds = %5
  %9 = load i8, ptr %6, align 1, !dbg !85
  %10 = icmp eq i8 %9, 49, !dbg !86
  %11 = zext i1 %10 to i32, !dbg !87
  br label %12

12:                                               ; preds = %8, %5
  %13 = phi i32 [ 0, %5 ], [ %11, %8 ], !dbg !82
  store i32 %13, ptr @mode.m.2, align 8, !dbg !88
  br label %14, !dbg !89

14:                                               ; preds = %12, %2
  %15 = phi i32 [ %13, %12 ], [ %3, %2 ], !dbg !90
  %16 = icmp eq i32 %15, 0, !dbg !91
  br i1 %16, label %19, label %17, !dbg !92

17:                                               ; preds = %14
  %18 = tail call fastcc i32 @fpu_add(i32 noundef %0, i32 noundef %1) #5, !dbg !93
  br label %34, !dbg !94

19:                                               ; preds = %14
    #dbg_value(i32 0, !46, !DIExpression(), !95)
  %20 = load i32, ptr @mode.m.0, align 16, !dbg !97
  %21 = icmp slt i32 %20, 0, !dbg !98
  br i1 %21, label %22, label %31, !dbg !99

22:                                               ; preds = %19
  %23 = tail call ptr @getenv(ptr noundef nonnull @.str) #4, !dbg !100
    #dbg_value(ptr %23, !47, !DIExpression(), !101)
  %24 = icmp eq ptr %23, null, !dbg !102
  br i1 %24, label %29, label %25, !dbg !103

25:                                               ; preds = %22
  %26 = load i8, ptr %23, align 1, !dbg !104
  %27 = icmp eq i8 %26, 49, !dbg !105
  %28 = zext i1 %27 to i32, !dbg !106
  br label %29

29:                                               ; preds = %25, %22
  %30 = phi i32 [ 0, %22 ], [ %28, %25 ], !dbg !101
  store i32 %30, ptr @mode.m.0, align 16, !dbg !107
  br label %31, !dbg !108

31:                                               ; preds = %29, %19
  %32 = phi i32 [ %30, %29 ], [ %20, %19 ], !dbg !109
  %33 = tail call fastcc i32 @add_core(i32 noundef %0, i32 noundef %1, i32 noundef %32) #5, !dbg !110
  br label %34, !dbg !94

34:                                               ; preds = %17, %31
  %35 = phi i32 [ %18, %17 ], [ %33, %31 ], !dbg !111
  ret i32 %35, !dbg !112
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @RefVu0_MulBits(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !113 {
    #dbg_value(i32 %0, !115, !DIExpression(), !117)
    #dbg_value(i32 %1, !116, !DIExpression(), !117)
    #dbg_value(i32 %0, !118, !DIExpression(), !122)
    #dbg_value(i32 %1, !121, !DIExpression(), !122)
    #dbg_value(i32 0, !46, !DIExpression(), !124)
  %3 = load i32, ptr @mode.m.0, align 16, !dbg !126
  %4 = icmp slt i32 %3, 0, !dbg !127
  br i1 %4, label %5, label %14, !dbg !128

5:                                                ; preds = %2
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str) #4, !dbg !129
    #dbg_value(ptr %6, !47, !DIExpression(), !130)
  %7 = icmp eq ptr %6, null, !dbg !131
  br i1 %7, label %12, label %8, !dbg !132

8:                                                ; preds = %5
  %9 = load i8, ptr %6, align 1, !dbg !133
  %10 = icmp eq i8 %9, 49, !dbg !134
  %11 = zext i1 %10 to i32, !dbg !135
  br label %12

12:                                               ; preds = %8, %5
  %13 = phi i32 [ 0, %5 ], [ %11, %8 ], !dbg !130
  store i32 %13, ptr @mode.m.0, align 16, !dbg !136
  br label %14, !dbg !137

14:                                               ; preds = %12, %2
  %15 = phi i32 [ %13, %12 ], [ %3, %2 ], !dbg !138
    #dbg_value(i32 %0, !139, !DIExpression(), !146)
    #dbg_value(i32 %1, !144, !DIExpression(), !146)
    #dbg_value(i32 %15, !145, !DIExpression(), !146)
  %16 = icmp eq i32 %15, 0, !dbg !148
  br i1 %16, label %76, label %17, !dbg !149

17:                                               ; preds = %14
    #dbg_value(i32 %0, !150, !DIExpression(), !158)
    #dbg_value(i32 %1, !153, !DIExpression(), !158)
    #dbg_value(i32 %15, !154, !DIExpression(), !158)
  %18 = xor i32 %1, %0, !dbg !160
  %19 = and i32 %18, -2147483648, !dbg !161
    #dbg_value(i32 %19, !155, !DIExpression(), !158)
    #dbg_value(i32 %0, !162, !DIExpression(), !167)
  %20 = and i32 %0, 2139095040, !dbg !169
  %21 = icmp eq i32 %20, 2139095040, !dbg !169
  %22 = select i1 %21, i32 2139095039, i32 %0, !dbg !170
    #dbg_value(i32 %22, !150, !DIExpression(), !158)
    #dbg_value(i32 %1, !162, !DIExpression(), !171)
  %23 = and i32 %1, 2139095040, !dbg !173
  %24 = icmp eq i32 %23, 2139095040, !dbg !173
  %25 = select i1 %24, i32 2139095039, i32 %1, !dbg !174
    #dbg_value(i32 %25, !153, !DIExpression(), !158)
  %26 = lshr i32 %22, 23, !dbg !175
  %27 = and i32 %26, 255, !dbg !177
  %28 = icmp eq i32 %27, 0, !dbg !178
  br i1 %28, label %78, label %29, !dbg !179

29:                                               ; preds = %17
  %30 = lshr i32 %25, 23, !dbg !180
  %31 = and i32 %30, 255, !dbg !181
  %32 = icmp eq i32 %31, 0, !dbg !182
  br i1 %32, label %78, label %33, !dbg !183

33:                                               ; preds = %29
  %34 = and i32 %22, 8388607, !dbg !184
  %35 = or disjoint i32 %34, 8388608, !dbg !185
  %36 = zext nneg i32 %35 to i64, !dbg !186
  %37 = and i32 %25, 8388607, !dbg !187
  %38 = or disjoint i32 %37, 8388608, !dbg !188
  %39 = zext nneg i32 %38 to i64, !dbg !189
  %40 = mul nuw nsw i64 %39, %36, !dbg !190
    #dbg_value(i64 %40, !156, !DIExpression(), !158)
  %41 = add nuw nsw i32 %31, %27, !dbg !191
    #dbg_value(i32 %41, !157, !DIExpression(DW_OP_constu, 127, DW_OP_minus, DW_OP_stack_value), !158)
  %42 = icmp samesign ult i64 %40, 140737488355328, !dbg !192
  %43 = select i1 %42, i64 9, i64 8, !dbg !194
  %44 = shl nuw nsw i64 %40, %43, !dbg !194
  %45 = select i1 %42, i32 -127, i32 -126, !dbg !194
  %46 = add nsw i32 %41, %45, !dbg !194
    #dbg_value(i32 %46, !157, !DIExpression(), !158)
    #dbg_value(i64 %44, !156, !DIExpression(), !158)
    #dbg_value(i32 %19, !195, !DIExpression(), !206)
    #dbg_value(i32 %46, !200, !DIExpression(), !206)
    #dbg_value(i64 %44, !201, !DIExpression(), !206)
    #dbg_value(i32 0, !202, !DIExpression(), !206)
    #dbg_value(i32 %15, !203, !DIExpression(), !206)
  %47 = lshr i64 %44, 32, !dbg !208
  %48 = trunc nuw nsw i64 %47 to i32, !dbg !209
    #dbg_value(i32 %48, !204, !DIExpression(), !206)
  %49 = trunc i64 %44 to i32, !dbg !210
    #dbg_value(i32 %49, !205, !DIExpression(), !206)
  %50 = icmp sgt i32 %49, -1, !dbg !211
  br i1 %50, label %63, label %51, !dbg !213

51:                                               ; preds = %33
  %52 = and i32 %49, 2147483392, !dbg !214
  %53 = icmp eq i32 %52, 0, !dbg !215
  %54 = and i32 %48, 1
  %55 = icmp eq i32 %54, 0
  %56 = select i1 %53, i1 %55, i1 false, !dbg !215
  br i1 %56, label %63, label %57, !dbg !215

57:                                               ; preds = %51
  %58 = add nuw nsw i32 %48, 1, !dbg !216
    #dbg_value(i32 %58, !204, !DIExpression(), !206)
  %59 = icmp eq i32 %58, 16777216, !dbg !218
  %60 = select i1 %59, i32 8388608, i32 %58, !dbg !220
  %61 = zext i1 %59 to i32, !dbg !220
  %62 = add nsw i32 %46, %61, !dbg !220
  br label %63, !dbg !220

63:                                               ; preds = %57, %51, %33
  %64 = phi i32 [ %48, %33 ], [ %60, %57 ], [ %48, %51 ], !dbg !206
  %65 = phi i32 [ %46, %33 ], [ %62, %57 ], [ %46, %51 ]
    #dbg_value(i32 %65, !200, !DIExpression(), !206)
    #dbg_value(i32 %64, !204, !DIExpression(), !206)
    #dbg_value(i32 %19, !221, !DIExpression(), !228)
    #dbg_value(i32 %65, !226, !DIExpression(), !228)
    #dbg_value(i32 %64, !227, !DIExpression(), !228)
  %66 = icmp sgt i32 %65, 254, !dbg !230
  br i1 %66, label %67, label %69, !dbg !232

67:                                               ; preds = %63
  %68 = or disjoint i32 %19, 2139095039, !dbg !233
  br label %78, !dbg !235

69:                                               ; preds = %63
  %70 = icmp slt i32 %65, 1, !dbg !236
  br i1 %70, label %78, label %71, !dbg !238

71:                                               ; preds = %69
  %72 = shl nuw nsw i32 %65, 23, !dbg !239
  %73 = and i32 %64, 8388607, !dbg !240
  %74 = or disjoint i32 %72, %73, !dbg !241
  %75 = or disjoint i32 %74, %19, !dbg !241
  br label %78, !dbg !242

76:                                               ; preds = %14
  %77 = tail call i32 @Port_FastMul(i32 noundef %0, i32 noundef %1) #4, !dbg !243
  br label %78, !dbg !244

78:                                               ; preds = %17, %29, %67, %69, %71, %76
  %79 = phi i32 [ %77, %76 ], [ %19, %17 ], [ %19, %29 ], [ %68, %67 ], [ %75, %71 ], [ %19, %69 ], !dbg !245
  ret i32 %79, !dbg !246
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @RefVu0_DivBits(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !247 {
    #dbg_value(i32 %0, !249, !DIExpression(), !251)
    #dbg_value(i32 %1, !250, !DIExpression(), !251)
    #dbg_value(i32 0, !46, !DIExpression(), !252)
  %3 = load i32, ptr @mode.m.0, align 16, !dbg !254
  %4 = icmp slt i32 %3, 0, !dbg !255
  br i1 %4, label %5, label %14, !dbg !256

5:                                                ; preds = %2
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str) #4, !dbg !257
    #dbg_value(ptr %6, !47, !DIExpression(), !258)
  %7 = icmp eq ptr %6, null, !dbg !259
  br i1 %7, label %12, label %8, !dbg !260

8:                                                ; preds = %5
  %9 = load i8, ptr %6, align 1, !dbg !261
  %10 = icmp eq i8 %9, 49, !dbg !262
  %11 = zext i1 %10 to i32, !dbg !263
  br label %12

12:                                               ; preds = %8, %5
  %13 = phi i32 [ 0, %5 ], [ %11, %8 ], !dbg !258
  store i32 %13, ptr @mode.m.0, align 16, !dbg !264
  br label %14, !dbg !265

14:                                               ; preds = %2, %12
  %15 = phi i32 [ %13, %12 ], [ %3, %2 ], !dbg !266
  %16 = tail call fastcc i32 @divide(i32 noundef %0, i32 noundef %1, i32 noundef %15) #5, !dbg !267
  ret i32 %16, !dbg !268
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define internal fastcc i32 @divide(i32 noundef %0, i32 noundef %1, i32 noundef %2) unnamed_addr #1 !dbg !269 {
    #dbg_value(i32 %0, !271, !DIExpression(), !280)
    #dbg_value(i32 %1, !272, !DIExpression(), !280)
    #dbg_value(i32 %2, !273, !DIExpression(), !280)
  %4 = xor i32 %1, %0, !dbg !281
  %5 = and i32 %4, -2147483648, !dbg !282
    #dbg_value(i32 %5, !274, !DIExpression(), !280)
    #dbg_value(i32 %0, !162, !DIExpression(), !283)
  %6 = and i32 %0, 2139095040, !dbg !285
  %7 = icmp eq i32 %6, 2139095040, !dbg !285
  %8 = select i1 %7, i32 2139095039, i32 %0, !dbg !286
    #dbg_value(i32 %8, !271, !DIExpression(), !280)
    #dbg_value(i32 %1, !162, !DIExpression(), !287)
  %9 = and i32 %1, 2139095040, !dbg !289
  %10 = icmp eq i32 %9, 2139095040, !dbg !289
  %11 = select i1 %10, i32 2139095039, i32 %1, !dbg !290
    #dbg_value(i32 %11, !272, !DIExpression(), !280)
  %12 = lshr i32 %11, 23, !dbg !291
  %13 = and i32 %12, 255, !dbg !293
  %14 = icmp eq i32 %13, 0, !dbg !294
  br i1 %14, label %15, label %17, !dbg !295

15:                                               ; preds = %3
  %16 = or disjoint i32 %5, 2139095039, !dbg !296
  br label %76, !dbg !298

17:                                               ; preds = %3
  %18 = lshr i32 %8, 23, !dbg !299
  %19 = and i32 %18, 255, !dbg !301
  %20 = icmp eq i32 %19, 0, !dbg !302
  br i1 %20, label %76, label %21, !dbg !303

21:                                               ; preds = %17
  %22 = and i32 %8, 8388607, !dbg !304
  %23 = or disjoint i32 %22, 8388608, !dbg !305
  %24 = zext nneg i32 %23 to i64, !dbg !306
  %25 = shl nuw nsw i64 %24, 26, !dbg !307
    #dbg_value(i64 %25, !275, !DIExpression(), !280)
  %26 = and i32 %11, 8388607, !dbg !308
  %27 = or disjoint i32 %26, 8388608, !dbg !309
  %28 = zext nneg i32 %27 to i64, !dbg !310
  %29 = udiv i64 %25, %28, !dbg !311
    #dbg_value(i64 %29, !276, !DIExpression(), !280)
  %30 = urem i64 %25, %28, !dbg !312
    #dbg_value(i64 %30, !277, !DIExpression(), !280)
  %31 = sub nsw i32 %19, %13, !dbg !313
    #dbg_value(i32 %31, !279, !DIExpression(DW_OP_plus_uconst, 127, DW_OP_stack_value), !280)
  %32 = icmp samesign ugt i64 %29, 67108863, !dbg !314
  br i1 %32, label %33, label %38, !dbg !316

33:                                               ; preds = %21
  %34 = add nsw i32 %31, 127, !dbg !317
    #dbg_value(i32 %34, !279, !DIExpression(), !280)
  %35 = and i64 %29, 1, !dbg !318
  %36 = or i64 %30, %35, !dbg !320
    #dbg_value(i64 %36, !277, !DIExpression(), !280)
  %37 = lshr i64 %29, 1, !dbg !321
    #dbg_value(i64 %37, !276, !DIExpression(), !280)
  br label %40, !dbg !322

38:                                               ; preds = %21
  %39 = add nsw i32 %31, 126, !dbg !323
    #dbg_value(i32 %39, !279, !DIExpression(), !280)
  br label %40

40:                                               ; preds = %38, %33
  %41 = phi i64 [ %37, %33 ], [ %29, %38 ], !dbg !280
  %42 = phi i64 [ %36, %33 ], [ %30, %38 ], !dbg !280
  %43 = phi i32 [ %34, %33 ], [ %39, %38 ], !dbg !280
    #dbg_value(i32 %43, !279, !DIExpression(), !280)
    #dbg_value(i64 %42, !277, !DIExpression(), !280)
    #dbg_value(i64 %41, !276, !DIExpression(), !280)
    #dbg_value(!DIArgList(i64 %42, i64 %41), !277, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 1, DW_OP_and, DW_OP_or, DW_OP_stack_value), !280)
    #dbg_value(i64 %41, !276, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_stack_value), !280)
  %44 = lshr i64 %41, 2, !dbg !325
  %45 = trunc nuw nsw i64 %44 to i32, !dbg !326
    #dbg_value(i32 %45, !278, !DIExpression(), !280)
  %46 = icmp eq i32 %2, 0, !dbg !327
  %47 = and i64 %41, 2
  %48 = icmp eq i64 %47, 0
  %49 = or i1 %46, %48, !dbg !329
  br i1 %49, label %63, label %50, !dbg !329

50:                                               ; preds = %40
  %51 = and i64 %41, 1, !dbg !330
    #dbg_value(!DIArgList(i64 %42, i64 %51), !277, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !280)
  %52 = or i64 %42, %51, !dbg !331
    #dbg_value(i64 %52, !277, !DIExpression(), !280)
  %53 = icmp eq i64 %52, 0, !dbg !332
  %54 = and i32 %45, 1
  %55 = icmp eq i32 %54, 0
  %56 = select i1 %53, i1 %55, i1 false, !dbg !333
  br i1 %56, label %63, label %57, !dbg !333

57:                                               ; preds = %50
  %58 = add nuw nsw i32 %45, 1, !dbg !334
    #dbg_value(i32 %58, !278, !DIExpression(), !280)
  %59 = icmp eq i32 %58, 16777216, !dbg !336
  %60 = select i1 %59, i32 8388608, i32 %58, !dbg !338
  %61 = zext i1 %59 to i32, !dbg !338
  %62 = add nsw i32 %43, %61, !dbg !338
  br label %63, !dbg !338

63:                                               ; preds = %57, %50, %40
  %64 = phi i32 [ %45, %40 ], [ %60, %57 ], [ %45, %50 ], !dbg !280
  %65 = phi i32 [ %43, %40 ], [ %62, %57 ], [ %43, %50 ], !dbg !280
    #dbg_value(i32 %65, !279, !DIExpression(), !280)
    #dbg_value(i32 %64, !278, !DIExpression(), !280)
    #dbg_value(i32 %5, !221, !DIExpression(), !339)
    #dbg_value(i32 %65, !226, !DIExpression(), !339)
    #dbg_value(i32 %64, !227, !DIExpression(), !339)
  %66 = icmp sgt i32 %65, 254, !dbg !341
  br i1 %66, label %67, label %69, !dbg !342

67:                                               ; preds = %63
  %68 = or disjoint i32 %5, 2139095039, !dbg !343
  br label %76, !dbg !344

69:                                               ; preds = %63
  %70 = icmp slt i32 %65, 1, !dbg !345
  br i1 %70, label %76, label %71, !dbg !346

71:                                               ; preds = %69
  %72 = shl nuw nsw i32 %65, 23, !dbg !347
  %73 = and i32 %64, 8388607, !dbg !348
  %74 = or disjoint i32 %72, %73, !dbg !349
  %75 = or disjoint i32 %74, %5, !dbg !349
  br label %76, !dbg !350

76:                                               ; preds = %71, %69, %67, %17, %15
  %77 = phi i32 [ %16, %15 ], [ %5, %17 ], [ %68, %67 ], [ %75, %71 ], [ %5, %69 ], !dbg !280
  ret i32 %77, !dbg !351
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @__divsf3(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !352 {
    #dbg_value(i32 %0, !354, !DIExpression(), !356)
    #dbg_value(i32 %1, !355, !DIExpression(), !356)
  %3 = tail call fastcc i32 @divide(i32 noundef %0, i32 noundef %1, i32 noundef 1) #5, !dbg !357
  ret i32 %3, !dbg !358
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__addsf3(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !359 {
    #dbg_value(i32 %0, !361, !DIExpression(), !363)
    #dbg_value(i32 %1, !362, !DIExpression(), !363)
  %3 = tail call fastcc i32 @fpu_add(i32 noundef %0, i32 noundef %1) #5, !dbg !364
  ret i32 %3, !dbg !365
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc i32 @fpu_add(i32 noundef %0, i32 noundef %1) unnamed_addr #2 !dbg !366 {
    #dbg_value(i32 %0, !368, !DIExpression(), !371)
    #dbg_value(i32 %1, !369, !DIExpression(), !371)
  %3 = lshr i32 %0, 23, !dbg !372
  %4 = and i32 %3, 255, !dbg !373
  %5 = lshr i32 %1, 23, !dbg !374
  %6 = and i32 %5, 255, !dbg !375
  %7 = sub nsw i32 %4, %6, !dbg !376
    #dbg_value(i32 %7, !370, !DIExpression(), !371)
    #dbg_value(i32 3, !46, !DIExpression(), !377)
  %8 = load i32, ptr @mode.m.3, align 4, !dbg !380
  %9 = icmp slt i32 %8, 0, !dbg !381
  br i1 %9, label %10, label %19, !dbg !382

10:                                               ; preds = %2
  %11 = tail call ptr @getenv(ptr noundef nonnull @.str.3) #4, !dbg !383
    #dbg_value(ptr %11, !47, !DIExpression(), !384)
  %12 = icmp eq ptr %11, null, !dbg !385
  br i1 %12, label %17, label %13, !dbg !386

13:                                               ; preds = %10
  %14 = load i8, ptr %11, align 1, !dbg !387
  %15 = icmp eq i8 %14, 49, !dbg !388
  %16 = zext i1 %15 to i32, !dbg !389
  br label %17

17:                                               ; preds = %13, %10
  %18 = phi i32 [ 0, %10 ], [ %16, %13 ], !dbg !384
  store i32 %18, ptr @mode.m.3, align 4, !dbg !390
  br label %19, !dbg !391

19:                                               ; preds = %2, %17
  %20 = phi i32 [ %18, %17 ], [ %8, %2 ], !dbg !392
  %21 = icmp eq i32 %20, 0, !dbg !393
  br i1 %21, label %37, label %22, !dbg !394

22:                                               ; preds = %19
    #dbg_value(i32 1, !46, !DIExpression(), !395)
  %23 = load i32, ptr @mode.m.1, align 4, !dbg !398
  %24 = icmp slt i32 %23, 0, !dbg !399
  br i1 %24, label %25, label %34, !dbg !400

25:                                               ; preds = %22
  %26 = tail call ptr @getenv(ptr noundef nonnull @.str.1) #4, !dbg !401
    #dbg_value(ptr %26, !47, !DIExpression(), !402)
  %27 = icmp eq ptr %26, null, !dbg !403
  br i1 %27, label %32, label %28, !dbg !404

28:                                               ; preds = %25
  %29 = load i8, ptr %26, align 1, !dbg !405
  %30 = icmp eq i8 %29, 49, !dbg !406
  %31 = zext i1 %30 to i32, !dbg !407
  br label %32

32:                                               ; preds = %28, %25
  %33 = phi i32 [ 0, %25 ], [ %31, %28 ], !dbg !402
  store i32 %33, ptr @mode.m.1, align 4, !dbg !408
  br label %34, !dbg !409

34:                                               ; preds = %22, %32
  %35 = phi i32 [ %33, %32 ], [ %23, %22 ], !dbg !410
  %36 = tail call fastcc i32 @add_core(i32 noundef %0, i32 noundef %1, i32 noundef %35) #5, !dbg !411
  br label %74, !dbg !412

37:                                               ; preds = %19
  %38 = icmp sgt i32 %7, 24, !dbg !413
  br i1 %38, label %39, label %41, !dbg !415

39:                                               ; preds = %37
  %40 = and i32 %1, -2147483648, !dbg !416
    #dbg_value(i32 %40, !369, !DIExpression(), !371)
  br label %57, !dbg !418

41:                                               ; preds = %37
  %42 = icmp sgt i32 %7, 0, !dbg !419
  br i1 %42, label %43, label %47, !dbg !421

43:                                               ; preds = %41
  %44 = add nsw i32 %7, -1, !dbg !422
  %45 = shl nsw i32 -1, %44, !dbg !424
  %46 = and i32 %45, %1, !dbg !425
    #dbg_value(i32 %46, !369, !DIExpression(), !371)
  br label %57, !dbg !426

47:                                               ; preds = %41
  %48 = icmp slt i32 %7, -24, !dbg !427
  br i1 %48, label %49, label %51, !dbg !429

49:                                               ; preds = %47
  %50 = and i32 %0, -2147483648, !dbg !430
    #dbg_value(i32 %50, !368, !DIExpression(), !371)
  br label %57, !dbg !432

51:                                               ; preds = %47
  %52 = icmp slt i32 %7, 0, !dbg !433
  br i1 %52, label %53, label %57, !dbg !435

53:                                               ; preds = %51
  %54 = xor i32 %7, -1, !dbg !436
  %55 = shl nsw i32 -1, %54, !dbg !438
  %56 = and i32 %55, %0, !dbg !439
    #dbg_value(i32 %56, !368, !DIExpression(), !371)
  br label %57, !dbg !440

57:                                               ; preds = %43, %51, %53, %49, %39
  %58 = phi i32 [ %0, %39 ], [ %0, %43 ], [ %50, %49 ], [ %56, %53 ], [ %0, %51 ]
  %59 = phi i32 [ %40, %39 ], [ %46, %43 ], [ %1, %49 ], [ %1, %53 ], [ %1, %51 ]
    #dbg_value(i32 %59, !369, !DIExpression(), !371)
    #dbg_value(i32 %58, !368, !DIExpression(), !371)
    #dbg_value(i32 1, !46, !DIExpression(), !441)
  %60 = load i32, ptr @mode.m.1, align 4, !dbg !443
  %61 = icmp slt i32 %60, 0, !dbg !444
  br i1 %61, label %62, label %71, !dbg !445

62:                                               ; preds = %57
  %63 = tail call ptr @getenv(ptr noundef nonnull @.str.1) #4, !dbg !446
    #dbg_value(ptr %63, !47, !DIExpression(), !447)
  %64 = icmp eq ptr %63, null, !dbg !448
  br i1 %64, label %69, label %65, !dbg !449

65:                                               ; preds = %62
  %66 = load i8, ptr %63, align 1, !dbg !450
  %67 = icmp eq i8 %66, 49, !dbg !451
  %68 = zext i1 %67 to i32, !dbg !452
  br label %69

69:                                               ; preds = %65, %62
  %70 = phi i32 [ 0, %62 ], [ %68, %65 ], !dbg !447
  store i32 %70, ptr @mode.m.1, align 4, !dbg !453
  br label %71, !dbg !454

71:                                               ; preds = %57, %69
  %72 = phi i32 [ %70, %69 ], [ %60, %57 ], !dbg !455
  %73 = tail call fastcc i32 @add_core(i32 noundef %58, i32 noundef %59, i32 noundef %72) #5, !dbg !456
  br label %74, !dbg !457

74:                                               ; preds = %71, %34
  %75 = phi i32 [ %36, %34 ], [ %73, %71 ], !dbg !371
  ret i32 %75, !dbg !458
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__subsf3(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !459 {
    #dbg_value(i32 %0, !461, !DIExpression(), !463)
    #dbg_value(i32 %1, !462, !DIExpression(), !463)
  %3 = xor i32 %1, -2147483648, !dbg !464
  %4 = tail call fastcc i32 @fpu_add(i32 noundef %0, i32 noundef %3) #5, !dbg !465
  ret i32 %4, !dbg !466
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__mulsf3(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !467 {
    #dbg_value(i32 %0, !469, !DIExpression(), !471)
    #dbg_value(i32 %1, !470, !DIExpression(), !471)
    #dbg_value(i32 1, !46, !DIExpression(), !472)
  %3 = load i32, ptr @mode.m.1, align 4, !dbg !474
  %4 = icmp slt i32 %3, 0, !dbg !475
  br i1 %4, label %5, label %14, !dbg !476

5:                                                ; preds = %2
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str.1) #4, !dbg !477
    #dbg_value(ptr %6, !47, !DIExpression(), !478)
  %7 = icmp eq ptr %6, null, !dbg !479
  br i1 %7, label %12, label %8, !dbg !480

8:                                                ; preds = %5
  %9 = load i8, ptr %6, align 1, !dbg !481
  %10 = icmp eq i8 %9, 49, !dbg !482
  %11 = zext i1 %10 to i32, !dbg !483
  br label %12

12:                                               ; preds = %8, %5
  %13 = phi i32 [ 0, %5 ], [ %11, %8 ], !dbg !478
  store i32 %13, ptr @mode.m.1, align 4, !dbg !484
  br label %14, !dbg !485

14:                                               ; preds = %2, %12
  %15 = phi i32 [ %13, %12 ], [ %3, %2 ], !dbg !486
    #dbg_value(i32 %0, !139, !DIExpression(), !487)
    #dbg_value(i32 %1, !144, !DIExpression(), !487)
    #dbg_value(i32 %15, !145, !DIExpression(), !487)
  %16 = icmp eq i32 %15, 0, !dbg !489
  br i1 %16, label %76, label %17, !dbg !490

17:                                               ; preds = %14
    #dbg_value(i32 %0, !150, !DIExpression(), !491)
    #dbg_value(i32 %1, !153, !DIExpression(), !491)
    #dbg_value(i32 %15, !154, !DIExpression(), !491)
  %18 = xor i32 %1, %0, !dbg !493
  %19 = and i32 %18, -2147483648, !dbg !494
    #dbg_value(i32 %19, !155, !DIExpression(), !491)
    #dbg_value(i32 %0, !162, !DIExpression(), !495)
  %20 = and i32 %0, 2139095040, !dbg !497
  %21 = icmp eq i32 %20, 2139095040, !dbg !497
  %22 = select i1 %21, i32 2139095039, i32 %0, !dbg !498
    #dbg_value(i32 %22, !150, !DIExpression(), !491)
    #dbg_value(i32 %1, !162, !DIExpression(), !499)
  %23 = and i32 %1, 2139095040, !dbg !501
  %24 = icmp eq i32 %23, 2139095040, !dbg !501
  %25 = select i1 %24, i32 2139095039, i32 %1, !dbg !502
    #dbg_value(i32 %25, !153, !DIExpression(), !491)
  %26 = lshr i32 %22, 23, !dbg !503
  %27 = and i32 %26, 255, !dbg !504
  %28 = icmp eq i32 %27, 0, !dbg !505
  br i1 %28, label %78, label %29, !dbg !506

29:                                               ; preds = %17
  %30 = lshr i32 %25, 23, !dbg !507
  %31 = and i32 %30, 255, !dbg !508
  %32 = icmp eq i32 %31, 0, !dbg !509
  br i1 %32, label %78, label %33, !dbg !510

33:                                               ; preds = %29
  %34 = and i32 %22, 8388607, !dbg !511
  %35 = or disjoint i32 %34, 8388608, !dbg !512
  %36 = zext nneg i32 %35 to i64, !dbg !513
  %37 = and i32 %25, 8388607, !dbg !514
  %38 = or disjoint i32 %37, 8388608, !dbg !515
  %39 = zext nneg i32 %38 to i64, !dbg !516
  %40 = mul nuw nsw i64 %39, %36, !dbg !517
    #dbg_value(i64 %40, !156, !DIExpression(), !491)
  %41 = add nuw nsw i32 %31, %27, !dbg !518
    #dbg_value(i32 %41, !157, !DIExpression(DW_OP_constu, 127, DW_OP_minus, DW_OP_stack_value), !491)
  %42 = icmp samesign ult i64 %40, 140737488355328, !dbg !519
  %43 = select i1 %42, i64 9, i64 8, !dbg !520
  %44 = shl nuw nsw i64 %40, %43, !dbg !520
  %45 = select i1 %42, i32 -127, i32 -126, !dbg !520
  %46 = add nsw i32 %41, %45, !dbg !520
    #dbg_value(i32 %46, !157, !DIExpression(), !491)
    #dbg_value(i64 %44, !156, !DIExpression(), !491)
    #dbg_value(i32 %19, !195, !DIExpression(), !521)
    #dbg_value(i32 %46, !200, !DIExpression(), !521)
    #dbg_value(i64 %44, !201, !DIExpression(), !521)
    #dbg_value(i32 0, !202, !DIExpression(), !521)
    #dbg_value(i32 %15, !203, !DIExpression(), !521)
  %47 = lshr i64 %44, 32, !dbg !523
  %48 = trunc nuw nsw i64 %47 to i32, !dbg !524
    #dbg_value(i32 %48, !204, !DIExpression(), !521)
  %49 = trunc i64 %44 to i32, !dbg !525
    #dbg_value(i32 %49, !205, !DIExpression(), !521)
  %50 = icmp sgt i32 %49, -1, !dbg !526
  br i1 %50, label %63, label %51, !dbg !527

51:                                               ; preds = %33
  %52 = and i32 %49, 2147483392, !dbg !528
  %53 = icmp eq i32 %52, 0, !dbg !529
  %54 = and i32 %48, 1
  %55 = icmp eq i32 %54, 0
  %56 = select i1 %53, i1 %55, i1 false, !dbg !529
  br i1 %56, label %63, label %57, !dbg !529

57:                                               ; preds = %51
  %58 = add nuw nsw i32 %48, 1, !dbg !530
    #dbg_value(i32 %58, !204, !DIExpression(), !521)
  %59 = icmp eq i32 %58, 16777216, !dbg !531
  %60 = select i1 %59, i32 8388608, i32 %58, !dbg !532
  %61 = zext i1 %59 to i32, !dbg !532
  %62 = add nsw i32 %46, %61, !dbg !532
  br label %63, !dbg !532

63:                                               ; preds = %57, %51, %33
  %64 = phi i32 [ %48, %33 ], [ %60, %57 ], [ %48, %51 ], !dbg !521
  %65 = phi i32 [ %46, %33 ], [ %62, %57 ], [ %46, %51 ]
    #dbg_value(i32 %65, !200, !DIExpression(), !521)
    #dbg_value(i32 %64, !204, !DIExpression(), !521)
    #dbg_value(i32 %19, !221, !DIExpression(), !533)
    #dbg_value(i32 %65, !226, !DIExpression(), !533)
    #dbg_value(i32 %64, !227, !DIExpression(), !533)
  %66 = icmp sgt i32 %65, 254, !dbg !535
  br i1 %66, label %67, label %69, !dbg !536

67:                                               ; preds = %63
  %68 = or disjoint i32 %19, 2139095039, !dbg !537
  br label %78, !dbg !538

69:                                               ; preds = %63
  %70 = icmp slt i32 %65, 1, !dbg !539
  br i1 %70, label %78, label %71, !dbg !540

71:                                               ; preds = %69
  %72 = shl nuw nsw i32 %65, 23, !dbg !541
  %73 = and i32 %64, 8388607, !dbg !542
  %74 = or disjoint i32 %72, %73, !dbg !543
  %75 = or disjoint i32 %74, %19, !dbg !543
  br label %78, !dbg !544

76:                                               ; preds = %14
  %77 = tail call i32 @Port_FastMul(i32 noundef %0, i32 noundef %1) #4, !dbg !545
  br label %78, !dbg !546

78:                                               ; preds = %17, %29, %67, %69, %71, %76
  %79 = phi i32 [ %77, %76 ], [ %19, %17 ], [ %19, %29 ], [ %68, %67 ], [ %75, %71 ], [ %19, %69 ], !dbg !547
  ret i32 %79, !dbg !548
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @__negsf2(i32 noundef %0) local_unnamed_addr #1 !dbg !549 {
    #dbg_value(i32 %0, !551, !DIExpression(), !552)
  %2 = xor i32 %0, -2147483648, !dbg !553
  ret i32 %2, !dbg !554
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @__eqsf2(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !555 {
    #dbg_value(i32 %0, !559, !DIExpression(), !561)
    #dbg_value(i32 %1, !560, !DIExpression(), !561)
    #dbg_value(i32 %0, !562, !DIExpression(), !566)
    #dbg_value(i32 %1, !565, !DIExpression(), !566)
  %3 = tail call i32 @RefVu0_LtBits(i32 noundef %0, i32 noundef %1) #4, !dbg !568
  %4 = icmp eq i32 %3, 0, !dbg !569
  br i1 %4, label %5, label %9, !dbg !570

5:                                                ; preds = %2
  %6 = tail call i32 @RefVu0_LtBits(i32 noundef %1, i32 noundef %0) #4, !dbg !571
  %7 = icmp ne i32 %6, 0, !dbg !571
  %8 = zext i1 %7 to i32, !dbg !571
  br label %9, !dbg !568

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %8, %5 ], [ -1, %2 ], !dbg !572
  ret i32 %10, !dbg !573
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @__nesf2(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !574 {
    #dbg_value(i32 %0, !576, !DIExpression(), !578)
    #dbg_value(i32 %1, !577, !DIExpression(), !578)
    #dbg_value(i32 %0, !562, !DIExpression(), !579)
    #dbg_value(i32 %1, !565, !DIExpression(), !579)
  %3 = tail call i32 @RefVu0_LtBits(i32 noundef %0, i32 noundef %1) #4, !dbg !581
  %4 = icmp eq i32 %3, 0, !dbg !582
  br i1 %4, label %5, label %9, !dbg !583

5:                                                ; preds = %2
  %6 = tail call i32 @RefVu0_LtBits(i32 noundef %1, i32 noundef %0) #4, !dbg !584
  %7 = icmp ne i32 %6, 0, !dbg !584
  %8 = zext i1 %7 to i32, !dbg !584
  br label %9, !dbg !581

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %8, %5 ], [ -1, %2 ], !dbg !585
  ret i32 %10, !dbg !586
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @__ltsf2(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !587 {
    #dbg_value(i32 %0, !589, !DIExpression(), !591)
    #dbg_value(i32 %1, !590, !DIExpression(), !591)
    #dbg_value(i32 %0, !562, !DIExpression(), !592)
    #dbg_value(i32 %1, !565, !DIExpression(), !592)
  %3 = tail call i32 @RefVu0_LtBits(i32 noundef %0, i32 noundef %1) #4, !dbg !594
  %4 = icmp eq i32 %3, 0, !dbg !595
  br i1 %4, label %5, label %9, !dbg !596

5:                                                ; preds = %2
  %6 = tail call i32 @RefVu0_LtBits(i32 noundef %1, i32 noundef %0) #4, !dbg !597
  %7 = icmp ne i32 %6, 0, !dbg !597
  %8 = zext i1 %7 to i32, !dbg !597
  br label %9, !dbg !594

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %8, %5 ], [ -1, %2 ], !dbg !598
  ret i32 %10, !dbg !599
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @__lesf2(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !600 {
    #dbg_value(i32 %0, !602, !DIExpression(), !604)
    #dbg_value(i32 %1, !603, !DIExpression(), !604)
    #dbg_value(i32 %0, !562, !DIExpression(), !605)
    #dbg_value(i32 %1, !565, !DIExpression(), !605)
  %3 = tail call i32 @RefVu0_LtBits(i32 noundef %0, i32 noundef %1) #4, !dbg !607
  %4 = icmp eq i32 %3, 0, !dbg !608
  br i1 %4, label %5, label %9, !dbg !609

5:                                                ; preds = %2
  %6 = tail call i32 @RefVu0_LtBits(i32 noundef %1, i32 noundef %0) #4, !dbg !610
  %7 = icmp ne i32 %6, 0, !dbg !610
  %8 = zext i1 %7 to i32, !dbg !610
  br label %9, !dbg !607

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %8, %5 ], [ -1, %2 ], !dbg !611
  ret i32 %10, !dbg !612
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @__gtsf2(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !613 {
    #dbg_value(i32 %0, !615, !DIExpression(), !617)
    #dbg_value(i32 %1, !616, !DIExpression(), !617)
    #dbg_value(i32 %0, !562, !DIExpression(), !618)
    #dbg_value(i32 %1, !565, !DIExpression(), !618)
  %3 = tail call i32 @RefVu0_LtBits(i32 noundef %0, i32 noundef %1) #4, !dbg !620
  %4 = icmp eq i32 %3, 0, !dbg !621
  br i1 %4, label %5, label %9, !dbg !622

5:                                                ; preds = %2
  %6 = tail call i32 @RefVu0_LtBits(i32 noundef %1, i32 noundef %0) #4, !dbg !623
  %7 = icmp ne i32 %6, 0, !dbg !623
  %8 = zext i1 %7 to i32, !dbg !623
  br label %9, !dbg !620

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %8, %5 ], [ -1, %2 ], !dbg !624
  ret i32 %10, !dbg !625
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @__gesf2(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !626 {
    #dbg_value(i32 %0, !628, !DIExpression(), !630)
    #dbg_value(i32 %1, !629, !DIExpression(), !630)
    #dbg_value(i32 %0, !562, !DIExpression(), !631)
    #dbg_value(i32 %1, !565, !DIExpression(), !631)
  %3 = tail call i32 @RefVu0_LtBits(i32 noundef %0, i32 noundef %1) #4, !dbg !633
  %4 = icmp eq i32 %3, 0, !dbg !634
  br i1 %4, label %5, label %9, !dbg !635

5:                                                ; preds = %2
  %6 = tail call i32 @RefVu0_LtBits(i32 noundef %1, i32 noundef %0) #4, !dbg !636
  %7 = icmp ne i32 %6, 0, !dbg !636
  %8 = zext i1 %7 to i32, !dbg !636
  br label %9, !dbg !633

9:                                                ; preds = %2, %5
  %10 = phi i32 [ %8, %5 ], [ -1, %2 ], !dbg !637
  ret i32 %10, !dbg !638
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @__unordsf2(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !639 {
    #dbg_value(i32 %0, !641, !DIExpression(), !643)
    #dbg_value(i32 %1, !642, !DIExpression(), !643)
  ret i32 0, !dbg !644
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 -2147483520, -2147483647) i32 @__fixsfsi(i32 noundef %0) local_unnamed_addr #1 !dbg !645 {
    #dbg_value(i32 %0, !649, !DIExpression(), !653)
  %2 = lshr i32 %0, 23, !dbg !654
  %3 = and i32 %2, 255, !dbg !655
    #dbg_value(i32 %3, !650, !DIExpression(DW_OP_constu, 127, DW_OP_minus, DW_OP_stack_value), !653)
  %4 = and i32 %0, 8388607, !dbg !656
  %5 = or disjoint i32 %4, 8388608, !dbg !657
    #dbg_value(i32 %5, !651, !DIExpression(), !653)
  %6 = icmp samesign ult i32 %3, 127, !dbg !658
  br i1 %6, label %22, label %7, !dbg !660

7:                                                ; preds = %1
  %8 = icmp samesign ugt i32 %3, 157, !dbg !661
  br i1 %8, label %9, label %12, !dbg !663

9:                                                ; preds = %7
  %10 = icmp sgt i32 %0, -1, !dbg !664
  %11 = select i1 %10, i32 2147483647, i32 -2147483648, !dbg !666
  br label %22, !dbg !667

12:                                               ; preds = %7
  %13 = icmp samesign ugt i32 %3, 149, !dbg !668
  %14 = add nsw i32 %3, -150, !dbg !669
  %15 = shl nuw nsw i32 %5, %14, !dbg !669
  %16 = sub nuw nsw i32 150, %3, !dbg !669
  %17 = lshr i32 %5, %16, !dbg !669
  %18 = select i1 %13, i32 %15, i32 %17, !dbg !669
    #dbg_value(i32 %18, !652, !DIExpression(), !653)
  %19 = sub nsw i32 0, %18, !dbg !670
  %20 = icmp slt i32 %0, 0, !dbg !670
  %21 = select i1 %20, i32 %19, i32 %18, !dbg !670
  br label %22, !dbg !671

22:                                               ; preds = %1, %12, %9
  %23 = phi i32 [ %21, %12 ], [ %11, %9 ], [ 0, %1 ], !dbg !653
  ret i32 %23, !dbg !672
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 2147483647, 2147483521) i32 @__fixunssfsi(i32 noundef %0) local_unnamed_addr #0 !dbg !673 {
    #dbg_value(i32 %0, !675, !DIExpression(), !676)
  %2 = tail call i32 @RefVu0_LtBits(i32 noundef %0, i32 noundef 1325400064) #4, !dbg !677
  %3 = icmp eq i32 %2, 0, !dbg !679
  br i1 %3, label %4, label %29, !dbg !680

4:                                                ; preds = %1
  %5 = tail call i32 @RefVu0_SubBits(i32 noundef %0, i32 noundef 1325400064) #4, !dbg !681
    #dbg_value(i32 %5, !649, !DIExpression(), !683)
  %6 = lshr i32 %5, 23, !dbg !685
  %7 = and i32 %6, 255, !dbg !686
    #dbg_value(i32 %7, !650, !DIExpression(DW_OP_constu, 127, DW_OP_minus, DW_OP_stack_value), !683)
  %8 = and i32 %5, 8388607, !dbg !687
  %9 = or disjoint i32 %8, 8388608, !dbg !688
    #dbg_value(i32 %9, !651, !DIExpression(), !683)
  %10 = icmp samesign ult i32 %7, 127, !dbg !689
  br i1 %10, label %26, label %11, !dbg !690

11:                                               ; preds = %4
  %12 = icmp samesign ugt i32 %7, 157, !dbg !691
  br i1 %12, label %13, label %16, !dbg !692

13:                                               ; preds = %11
  %14 = icmp sgt i32 %5, -1, !dbg !693
  %15 = select i1 %14, i32 2147483647, i32 -2147483648, !dbg !694
  br label %26, !dbg !695

16:                                               ; preds = %11
  %17 = icmp samesign ugt i32 %7, 149, !dbg !696
  %18 = add nsw i32 %7, -150, !dbg !697
  %19 = shl nuw nsw i32 %9, %18, !dbg !697
  %20 = sub nuw nsw i32 150, %7, !dbg !697
  %21 = lshr i32 %9, %20, !dbg !697
  %22 = select i1 %17, i32 %19, i32 %21, !dbg !697
    #dbg_value(i32 %22, !652, !DIExpression(), !683)
  %23 = sub nsw i32 0, %22, !dbg !698
  %24 = icmp slt i32 %5, 0, !dbg !698
  %25 = select i1 %24, i32 %23, i32 %22, !dbg !698
  br label %26, !dbg !699

26:                                               ; preds = %4, %13, %16
  %27 = phi i32 [ %25, %16 ], [ %15, %13 ], [ 0, %4 ], !dbg !683
  %28 = or i32 %27, -2147483648, !dbg !700
  br label %50, !dbg !701

29:                                               ; preds = %1
    #dbg_value(i32 %0, !649, !DIExpression(), !702)
  %30 = lshr i32 %0, 23, !dbg !704
  %31 = and i32 %30, 255, !dbg !705
    #dbg_value(i32 %31, !650, !DIExpression(DW_OP_constu, 127, DW_OP_minus, DW_OP_stack_value), !702)
  %32 = and i32 %0, 8388607, !dbg !706
  %33 = or disjoint i32 %32, 8388608, !dbg !707
    #dbg_value(i32 %33, !651, !DIExpression(), !702)
  %34 = icmp samesign ult i32 %31, 127, !dbg !708
  br i1 %34, label %50, label %35, !dbg !709

35:                                               ; preds = %29
  %36 = icmp samesign ugt i32 %31, 157, !dbg !710
  br i1 %36, label %37, label %40, !dbg !711

37:                                               ; preds = %35
  %38 = icmp sgt i32 %0, -1, !dbg !712
  %39 = select i1 %38, i32 2147483647, i32 -2147483648, !dbg !713
  br label %50, !dbg !714

40:                                               ; preds = %35
  %41 = icmp samesign ugt i32 %31, 149, !dbg !715
  %42 = add nsw i32 %31, -150, !dbg !716
  %43 = shl nuw nsw i32 %33, %42, !dbg !716
  %44 = sub nuw nsw i32 150, %31, !dbg !716
  %45 = lshr i32 %33, %44, !dbg !716
  %46 = select i1 %41, i32 %43, i32 %45, !dbg !716
    #dbg_value(i32 %46, !652, !DIExpression(), !702)
  %47 = sub nsw i32 0, %46, !dbg !717
  %48 = icmp slt i32 %0, 0, !dbg !717
  %49 = select i1 %48, i32 %47, i32 %46, !dbg !717
  br label %50, !dbg !718

50:                                               ; preds = %40, %37, %29, %26
  %51 = phi i32 [ %28, %26 ], [ %49, %40 ], [ %39, %37 ], [ 0, %29 ], !dbg !676
  ret i32 %51, !dbg !719
}

; Function Attrs: noimplicitfloat
declare !dbg !720 dso_local i32 @RefVu0_LtBits(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !722 dso_local i32 @RefVu0_SubBits(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__floatsisf(i32 noundef %0) local_unnamed_addr #0 !dbg !723 {
    #dbg_value(i32 %0, !727, !DIExpression(), !728)
  %2 = tail call i32 @RefVu0_ItofBits(i32 noundef %0, i32 noundef 0) #4, !dbg !729
  ret i32 %2, !dbg !730
}

; Function Attrs: noimplicitfloat
declare !dbg !731 dso_local i32 @RefVu0_ItofBits(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__floatunsisf(i32 noundef %0) local_unnamed_addr #0 !dbg !734 {
    #dbg_value(i32 %0, !736, !DIExpression(), !738)
  %2 = tail call i32 @RefVu0_ItofBits(i32 noundef %0, i32 noundef 0) #4, !dbg !739
    #dbg_value(i32 %2, !737, !DIExpression(), !738)
  %3 = icmp sgt i32 %0, -1, !dbg !740
  br i1 %3, label %36, label %4, !dbg !741

4:                                                ; preds = %1
    #dbg_value(i32 %2, !67, !DIExpression(), !742)
    #dbg_value(i32 1333788672, !68, !DIExpression(), !742)
    #dbg_value(i32 %2, !70, !DIExpression(), !744)
    #dbg_value(i32 1333788672, !73, !DIExpression(), !744)
    #dbg_value(i32 2, !46, !DIExpression(), !746)
  %5 = load i32, ptr @mode.m.2, align 8, !dbg !748
  %6 = icmp slt i32 %5, 0, !dbg !749
  br i1 %6, label %7, label %16, !dbg !750

7:                                                ; preds = %4
  %8 = tail call ptr @getenv(ptr noundef nonnull @.str.2) #4, !dbg !751
    #dbg_value(ptr %8, !47, !DIExpression(), !752)
  %9 = icmp eq ptr %8, null, !dbg !753
  br i1 %9, label %14, label %10, !dbg !754

10:                                               ; preds = %7
  %11 = load i8, ptr %8, align 1, !dbg !755
  %12 = icmp eq i8 %11, 49, !dbg !756
  %13 = zext i1 %12 to i32, !dbg !757
  br label %14

14:                                               ; preds = %10, %7
  %15 = phi i32 [ 0, %7 ], [ %13, %10 ], !dbg !752
  store i32 %15, ptr @mode.m.2, align 8, !dbg !758
  br label %16, !dbg !759

16:                                               ; preds = %14, %4
  %17 = phi i32 [ %15, %14 ], [ %5, %4 ], !dbg !760
  %18 = icmp eq i32 %17, 0, !dbg !761
  br i1 %18, label %21, label %19, !dbg !762

19:                                               ; preds = %16
  %20 = tail call fastcc i32 @fpu_add(i32 noundef %2, i32 noundef 1333788672) #5, !dbg !763
  br label %36, !dbg !764

21:                                               ; preds = %16
    #dbg_value(i32 0, !46, !DIExpression(), !765)
  %22 = load i32, ptr @mode.m.0, align 16, !dbg !767
  %23 = icmp slt i32 %22, 0, !dbg !768
  br i1 %23, label %24, label %33, !dbg !769

24:                                               ; preds = %21
  %25 = tail call ptr @getenv(ptr noundef nonnull @.str) #4, !dbg !770
    #dbg_value(ptr %25, !47, !DIExpression(), !771)
  %26 = icmp eq ptr %25, null, !dbg !772
  br i1 %26, label %31, label %27, !dbg !773

27:                                               ; preds = %24
  %28 = load i8, ptr %25, align 1, !dbg !774
  %29 = icmp eq i8 %28, 49, !dbg !775
  %30 = zext i1 %29 to i32, !dbg !776
  br label %31

31:                                               ; preds = %27, %24
  %32 = phi i32 [ 0, %24 ], [ %30, %27 ], !dbg !771
  store i32 %32, ptr @mode.m.0, align 16, !dbg !777
  br label %33, !dbg !778

33:                                               ; preds = %31, %21
  %34 = phi i32 [ %32, %31 ], [ %22, %21 ], !dbg !779
  %35 = tail call fastcc i32 @add_core(i32 noundef %2, i32 noundef 1333788672, i32 noundef %34) #5, !dbg !780
  br label %36, !dbg !764

36:                                               ; preds = %33, %19, %1
  %37 = phi i32 [ %2, %1 ], [ %20, %19 ], [ %35, %33 ], !dbg !781
  ret i32 %37, !dbg !782
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc i32 @add_core(i32 noundef %0, i32 noundef %1, i32 noundef %2) unnamed_addr #2 !dbg !783 {
    #dbg_value(i32 %0, !785, !DIExpression(), !788)
    #dbg_value(i32 %1, !786, !DIExpression(), !788)
    #dbg_value(i32 %2, !787, !DIExpression(), !788)
  %4 = icmp eq i32 %2, 0, !dbg !789
  br i1 %4, label %117, label %5, !dbg !790

5:                                                ; preds = %3
    #dbg_value(i32 %0, !791, !DIExpression(), !808)
    #dbg_value(i32 %1, !794, !DIExpression(), !808)
    #dbg_value(i32 %2, !795, !DIExpression(), !808)
    #dbg_value(i32 0, !801, !DIExpression(), !808)
    #dbg_value(i32 %0, !162, !DIExpression(), !810)
  %6 = and i32 %0, 2139095040, !dbg !812
  %7 = icmp eq i32 %6, 2139095040, !dbg !812
  %8 = and i32 %0, -2147483648, !dbg !813
  %9 = or disjoint i32 %8, 2139095039, !dbg !813
  %10 = select i1 %7, i32 %9, i32 %0, !dbg !813
    #dbg_value(i32 %10, !791, !DIExpression(), !808)
    #dbg_value(i32 %1, !162, !DIExpression(), !814)
  %11 = and i32 %1, 2139095040, !dbg !816
  %12 = icmp eq i32 %11, 2139095040, !dbg !816
  %13 = and i32 %1, -2147483648, !dbg !817
  %14 = or disjoint i32 %13, 2139095039, !dbg !817
  %15 = select i1 %12, i32 %14, i32 %1, !dbg !817
    #dbg_value(i32 %15, !794, !DIExpression(), !808)
  %16 = and i32 %10, 2139095040, !dbg !818
  %17 = icmp eq i32 %16, 0, !dbg !818
  %18 = and i32 %15, 2139095040
  %19 = icmp eq i32 %18, 0
  %20 = select i1 %17, i1 %19, i1 false, !dbg !820
  br i1 %20, label %21, label %23, !dbg !820

21:                                               ; preds = %5
  %22 = and i32 %1, %8, !dbg !821
  br label %119, !dbg !823

23:                                               ; preds = %5
  %24 = or i1 %17, %19, !dbg !824
  %25 = select i1 %19, i32 %10, i32 %15, !dbg !824
  br i1 %24, label %119, label %26, !dbg !824

26:                                               ; preds = %23
  %27 = and i32 %10, 2147483647, !dbg !826
  %28 = and i32 %15, 2147483647, !dbg !827
  %29 = icmp samesign ult i32 %27, %28, !dbg !828
  %30 = select i1 %29, i32 %10, i32 %15, !dbg !829
  %31 = select i1 %29, i32 %15, i32 %10, !dbg !829
    #dbg_value(i32 %31, !791, !DIExpression(), !808)
    #dbg_value(i32 %30, !794, !DIExpression(), !808)
  %32 = and i32 %31, -2147483648, !dbg !830
    #dbg_value(i32 %32, !798, !DIExpression(), !808)
  %33 = lshr i32 %31, 23, !dbg !831
  %34 = and i32 %33, 255, !dbg !832
    #dbg_value(i32 %34, !799, !DIExpression(), !808)
  %35 = lshr i32 %30, 23, !dbg !833
  %36 = and i32 %35, 255, !dbg !834
  %37 = sub nsw i32 %34, %36, !dbg !835
    #dbg_value(i32 %37, !800, !DIExpression(), !808)
  %38 = and i32 %31, 8388607, !dbg !836
  %39 = or disjoint i32 %38, 8388608, !dbg !837
  %40 = zext nneg i32 %39 to i64, !dbg !838
  %41 = shl nuw nsw i64 %40, 32, !dbg !839
    #dbg_value(i64 %41, !796, !DIExpression(), !808)
  %42 = and i32 %30, 8388607, !dbg !840
  %43 = or disjoint i32 %42, 8388608, !dbg !841
  %44 = zext nneg i32 %43 to i64, !dbg !842
  %45 = shl nuw nsw i64 %44, 32, !dbg !843
    #dbg_value(i64 %45, !797, !DIExpression(), !808)
  %46 = xor i32 %15, %10, !dbg !844
  %47 = icmp sgt i32 %46, -1, !dbg !845
  %48 = icmp sgt i32 %37, 32, !dbg !846
  %49 = zext i1 %48 to i32, !dbg !846
  br i1 %47, label %69, label %50, !dbg !847

50:                                               ; preds = %26
  %51 = sext i1 %48 to i64, !dbg !848
    #dbg_value(i1 %48, !805, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value), !849)
    #dbg_value(i32 %49, !801, !DIExpression(), !808)
  %52 = icmp sgt i32 %37, 63, !dbg !850
  %53 = zext nneg i32 %37 to i64, !dbg !851
  %54 = lshr i64 %45, %53, !dbg !851
  %55 = select i1 %52, i64 0, i64 %54, !dbg !851
    #dbg_value(i64 %55, !797, !DIExpression(), !808)
  %56 = add nsw i64 %41, %51, !dbg !852
  %57 = sub nsw i64 %56, %55, !dbg !853
    #dbg_value(i64 %57, !796, !DIExpression(), !808)
  %58 = icmp eq i64 %57, 0, !dbg !854
  br i1 %58, label %119, label %59, !dbg !856

59:                                               ; preds = %50
    #dbg_value(i32 %34, !799, !DIExpression(), !808)
    #dbg_value(i64 %57, !796, !DIExpression(), !808)
  %60 = and i64 %57, 36028797018963968, !dbg !857
  %61 = icmp eq i64 %60, 0, !dbg !858
  br i1 %61, label %62, label %83, !dbg !859

62:                                               ; preds = %59, %62
  %63 = phi i32 [ %66, %62 ], [ %34, %59 ]
  %64 = phi i64 [ %65, %62 ], [ %57, %59 ]
    #dbg_value(i32 %63, !799, !DIExpression(), !808)
    #dbg_value(i64 %64, !796, !DIExpression(), !808)
  %65 = shl i64 %64, 1, !dbg !860
    #dbg_value(i64 %65, !796, !DIExpression(), !808)
  %66 = add nsw i32 %63, -1, !dbg !862
    #dbg_value(i32 %66, !799, !DIExpression(), !808)
  %67 = and i64 %64, 18014398509481984, !dbg !858
  %68 = icmp eq i64 %67, 0, !dbg !858
  br i1 %68, label %62, label %83, !dbg !863, !llvm.loop !864

69:                                               ; preds = %26
    #dbg_value(i32 %49, !801, !DIExpression(), !808)
  %70 = icmp sgt i32 %37, 63, !dbg !867
  %71 = zext nneg i32 %37 to i64, !dbg !869
  %72 = lshr i64 %45, %71, !dbg !869
  %73 = select i1 %70, i64 0, i64 %72, !dbg !869
  %74 = add nuw nsw i64 %73, %41, !dbg !870
    #dbg_value(!DIArgList(i64 %41, i64 %73), !796, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !808)
  %75 = and i64 %74, 72057594037927936, !dbg !871
  %76 = icmp eq i64 %75, 0, !dbg !873
  br i1 %76, label %83, label %77, !dbg !874

77:                                               ; preds = %69
  %78 = trunc i64 %73 to i32, !dbg !875
  %79 = and i32 %78, 1, !dbg !875
  %80 = or i32 %79, %49, !dbg !877
    #dbg_value(i32 %80, !801, !DIExpression(), !808)
  %81 = lshr i64 %74, 1, !dbg !878
    #dbg_value(i64 %81, !796, !DIExpression(), !808)
  %82 = add nuw nsw i32 %34, 1, !dbg !879
    #dbg_value(i32 %82, !799, !DIExpression(), !808)
  br label %83, !dbg !880

83:                                               ; preds = %62, %77, %69, %59
  %84 = phi i64 [ %74, %69 ], [ %81, %77 ], [ %57, %59 ], [ %65, %62 ], !dbg !846
  %85 = phi i32 [ %34, %69 ], [ %82, %77 ], [ %34, %59 ], [ %66, %62 ], !dbg !808
  %86 = phi i32 [ %49, %69 ], [ %80, %77 ], [ %49, %59 ], [ %49, %62 ], !dbg !846
    #dbg_value(i32 %86, !801, !DIExpression(), !808)
    #dbg_value(i32 %85, !799, !DIExpression(), !808)
    #dbg_value(i64 %84, !796, !DIExpression(), !808)
    #dbg_value(i32 %32, !195, !DIExpression(), !881)
    #dbg_value(i32 %85, !200, !DIExpression(), !881)
    #dbg_value(i64 %84, !201, !DIExpression(), !881)
    #dbg_value(i32 %86, !202, !DIExpression(), !881)
    #dbg_value(i32 %2, !203, !DIExpression(), !881)
  %87 = lshr i64 %84, 32, !dbg !883
  %88 = trunc nuw i64 %87 to i32, !dbg !884
    #dbg_value(i32 %88, !204, !DIExpression(), !881)
  %89 = trunc i64 %84 to i32, !dbg !885
    #dbg_value(i32 %89, !205, !DIExpression(), !881)
  %90 = icmp sgt i32 %89, -1, !dbg !886
  br i1 %90, label %104, label %91, !dbg !887

91:                                               ; preds = %83
  %92 = and i32 %89, 2147483647, !dbg !888
  %93 = or i32 %92, %86, !dbg !889
  %94 = icmp eq i32 %93, 0, !dbg !889
  %95 = and i32 %88, 1
  %96 = icmp eq i32 %95, 0
  %97 = select i1 %94, i1 %96, i1 false, !dbg !889
  br i1 %97, label %104, label %98, !dbg !889

98:                                               ; preds = %91
  %99 = add i32 %88, 1, !dbg !890
    #dbg_value(i32 %99, !204, !DIExpression(), !881)
  %100 = icmp eq i32 %99, 16777216, !dbg !891
  %101 = select i1 %100, i32 8388608, i32 %99, !dbg !892
  %102 = zext i1 %100 to i32, !dbg !892
  %103 = add nsw i32 %85, %102, !dbg !892
  br label %104, !dbg !892

104:                                              ; preds = %98, %91, %83
  %105 = phi i32 [ %88, %83 ], [ %101, %98 ], [ %88, %91 ], !dbg !881
  %106 = phi i32 [ %85, %83 ], [ %103, %98 ], [ %85, %91 ]
    #dbg_value(i32 %106, !200, !DIExpression(), !881)
    #dbg_value(i32 %105, !204, !DIExpression(), !881)
    #dbg_value(i32 %32, !221, !DIExpression(), !893)
    #dbg_value(i32 %106, !226, !DIExpression(), !893)
    #dbg_value(i32 %105, !227, !DIExpression(), !893)
  %107 = icmp sgt i32 %106, 254, !dbg !895
  br i1 %107, label %108, label %110, !dbg !896

108:                                              ; preds = %104
  %109 = or disjoint i32 %32, 2139095039, !dbg !897
  br label %119, !dbg !898

110:                                              ; preds = %104
  %111 = icmp slt i32 %106, 1, !dbg !899
  br i1 %111, label %119, label %112, !dbg !900

112:                                              ; preds = %110
  %113 = shl nuw nsw i32 %106, 23, !dbg !901
  %114 = and i32 %105, 8388607, !dbg !902
  %115 = or disjoint i32 %113, %114, !dbg !903
  %116 = or disjoint i32 %115, %32, !dbg !903
  br label %119, !dbg !904

117:                                              ; preds = %3
  %118 = tail call i32 @Port_FastAdd(i32 noundef %0, i32 noundef %1) #4, !dbg !905
  br label %119, !dbg !906

119:                                              ; preds = %112, %110, %108, %50, %23, %21, %117
  %120 = phi i32 [ %118, %117 ], [ %22, %21 ], [ %32, %110 ], [ %25, %23 ], [ 0, %50 ], [ %109, %108 ], [ %116, %112 ], !dbg !907
  ret i32 %120, !dbg !908
}

; Function Attrs: noimplicitfloat
declare !dbg !909 dso_local i32 @Port_FastAdd(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !910 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !915 dso_local i32 @Port_FastMul(i32 noundef, i32 noundef) local_unnamed_addr #3

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!25}
!llvm.module.flags = !{!54, !55, !56, !57, !58, !59, !60}
!llvm.ident = !{!61}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 147, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/src/softfloat_ps2_inl.h", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 15)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 147, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 16)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 147, type: !3, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 147, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 18)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression(DW_OP_LLVM_fragment, 0, 32))
!20 = distinct !DIGlobalVariable(name: "m", scope: !21, file: !2, line: 148, type: !50, isLocal: true, isDefinition: true)
!21 = distinct !DISubprogram(name: "mode", scope: !2, file: !2, line: 146, type: !22, scopeLine: 146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !45, keyInstructions: true)
!22 = !DISubroutineType(types: !23)
!23 = !{!24, !24}
!24 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!25 = distinct !DICompileUnit(language: DW_LANG_C99, file: !26, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !27, globals: !35, splitDebugInlining: false, nameTableKind: None)
!26 = !DIFile(filename: "/src/port/src/softfloat_ps2.c", directory: "/src")
!27 = !{!28, !30, !32, !24, !34}
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !29, line: 39, baseType: !24)
!29 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !29, line: 40, baseType: !31)
!31 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !29, line: 42, baseType: !33)
!33 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!35 = !{!0, !7, !12, !14, !36, !44}
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "name", scope: !21, file: !2, line: 147, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 256, elements: !42)
!39 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !40)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!41 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!42 = !{!43}
!43 = !DISubrange(count: 4)
!44 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!45 = !{!46, !47}
!46 = !DILocalVariable(name: "which", arg: 1, scope: !21, file: !2, line: 146, type: !24)
!47 = !DILocalVariable(name: "e", scope: !48, file: !2, line: 151, type: !40)
!48 = distinct !DILexicalBlock(scope: !49, file: !2, line: 150, column: 23)
!49 = distinct !DILexicalBlock(scope: !21, file: !2, line: 150, column: 9)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 128, elements: !42)
!51 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression(DW_OP_LLVM_fragment, 32, 32))
!52 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression(DW_OP_LLVM_fragment, 64, 32))
!53 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression(DW_OP_LLVM_fragment, 96, 32))
!54 = !{i32 7, !"Dwarf Version", i32 4}
!55 = !{i32 2, !"Debug Info Version", i32 3}
!56 = !{i32 1, !"wchar_size", i32 2}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"uwtable", i32 2}
!59 = !{i32 1, !"MaxTLSAlign", i32 65536}
!60 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!61 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!62 = distinct !DISubprogram(name: "RefVu0_AddBits", scope: !63, file: !63, line: 40, type: !64, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !66, keyInstructions: true)
!63 = !DIFile(filename: "port/src/softfloat_ps2.c", directory: "/src")
!64 = !DISubroutineType(types: !65)
!65 = !{!30, !30, !30}
!66 = !{!67, !68}
!67 = !DILocalVariable(name: "a", arg: 1, scope: !62, file: !63, line: 40, type: !30)
!68 = !DILocalVariable(name: "b", arg: 2, scope: !62, file: !63, line: 40, type: !30)
!69 = !DILocation(line: 0, scope: !62)
!70 = !DILocalVariable(name: "a", arg: 1, scope: !71, file: !2, line: 181, type: !30)
!71 = distinct !DISubprogram(name: "Sf_AddBits", scope: !2, file: !2, line: 181, type: !64, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !72, keyInstructions: true)
!72 = !{!70, !73}
!73 = !DILocalVariable(name: "b", arg: 2, scope: !71, file: !2, line: 181, type: !30)
!74 = !DILocation(line: 0, scope: !71, inlinedAt: !75)
!75 = distinct !DILocation(line: 40, column: 58, scope: !62)
!76 = !DILocation(line: 0, scope: !21, inlinedAt: !77)
!77 = distinct !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !75)
!78 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !77)
!79 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !77, atomGroup: 1, atomRank: 2)
!80 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !77, atomGroup: 1, atomRank: 1)
!81 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !77, atomGroup: 2, atomRank: 2)
!82 = !DILocation(line: 0, scope: !48, inlinedAt: !77)
!83 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !77, atomGroup: 4, atomRank: 2)
!84 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !77, atomGroup: 4, atomRank: 1)
!85 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !77)
!86 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !77)
!87 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !77, atomGroup: 3, atomRank: 2)
!88 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !77, atomGroup: 3, atomRank: 1)
!89 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !77)
!90 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !77, atomGroup: 5, atomRank: 2)
!91 = !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !75, atomGroup: 2, atomRank: 2)
!92 = !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !75, atomGroup: 2, atomRank: 1)
!93 = !DILocation(line: 181, column: 78, scope: !71, inlinedAt: !75)
!94 = !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !75)
!95 = !DILocation(line: 0, scope: !21, inlinedAt: !96)
!96 = distinct !DILocation(line: 181, column: 109, scope: !71, inlinedAt: !75)
!97 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !96)
!98 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !96, atomGroup: 1, atomRank: 2)
!99 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !96, atomGroup: 1, atomRank: 1)
!100 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !96, atomGroup: 2, atomRank: 2)
!101 = !DILocation(line: 0, scope: !48, inlinedAt: !96)
!102 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !96, atomGroup: 4, atomRank: 2)
!103 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !96, atomGroup: 4, atomRank: 1)
!104 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !96)
!105 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !96)
!106 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !96, atomGroup: 3, atomRank: 2)
!107 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !96, atomGroup: 3, atomRank: 1)
!108 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !96)
!109 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !96, atomGroup: 5, atomRank: 2)
!110 = !DILocation(line: 181, column: 94, scope: !71, inlinedAt: !75)
!111 = !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !75, atomGroup: 1, atomRank: 2)
!112 = !DILocation(line: 40, column: 51, scope: !62, atomGroup: 1, atomRank: 1)
!113 = distinct !DISubprogram(name: "RefVu0_MulBits", scope: !63, file: !63, line: 41, type: !64, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !114, keyInstructions: true)
!114 = !{!115, !116}
!115 = !DILocalVariable(name: "a", arg: 1, scope: !113, file: !63, line: 41, type: !30)
!116 = !DILocalVariable(name: "b", arg: 2, scope: !113, file: !63, line: 41, type: !30)
!117 = !DILocation(line: 0, scope: !113)
!118 = !DILocalVariable(name: "a", arg: 1, scope: !119, file: !2, line: 182, type: !30)
!119 = distinct !DISubprogram(name: "Sf_MulBits", scope: !2, file: !2, line: 182, type: !64, scopeLine: 182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !120, keyInstructions: true)
!120 = !{!118, !121}
!121 = !DILocalVariable(name: "b", arg: 2, scope: !119, file: !2, line: 182, type: !30)
!122 = !DILocation(line: 0, scope: !119, inlinedAt: !123)
!123 = distinct !DILocation(line: 41, column: 58, scope: !113)
!124 = !DILocation(line: 0, scope: !21, inlinedAt: !125)
!125 = distinct !DILocation(line: 182, column: 83, scope: !119, inlinedAt: !123)
!126 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !125)
!127 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !125, atomGroup: 1, atomRank: 2)
!128 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !125, atomGroup: 1, atomRank: 1)
!129 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !125, atomGroup: 2, atomRank: 2)
!130 = !DILocation(line: 0, scope: !48, inlinedAt: !125)
!131 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !125, atomGroup: 4, atomRank: 2)
!132 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !125, atomGroup: 4, atomRank: 1)
!133 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !125)
!134 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !125)
!135 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !125, atomGroup: 3, atomRank: 2)
!136 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !125, atomGroup: 3, atomRank: 1)
!137 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !125)
!138 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !125, atomGroup: 5, atomRank: 2)
!139 = !DILocalVariable(name: "a", arg: 1, scope: !140, file: !2, line: 58, type: !30)
!140 = distinct !DISubprogram(name: "mul_core", scope: !2, file: !2, line: 58, type: !141, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !143, keyInstructions: true)
!141 = !DISubroutineType(types: !142)
!142 = !{!30, !30, !30, !24}
!143 = !{!139, !144, !145}
!144 = !DILocalVariable(name: "b", arg: 2, scope: !140, file: !2, line: 58, type: !30)
!145 = !DILocalVariable(name: "nearest", arg: 3, scope: !140, file: !2, line: 58, type: !24)
!146 = !DILocation(line: 0, scope: !140, inlinedAt: !147)
!147 = distinct !DILocation(line: 182, column: 68, scope: !119, inlinedAt: !123)
!148 = !DILocation(line: 59, column: 12, scope: !140, inlinedAt: !147, atomGroup: 2, atomRank: 2)
!149 = !DILocation(line: 59, column: 12, scope: !140, inlinedAt: !147, atomGroup: 2, atomRank: 1)
!150 = !DILocalVariable(name: "a", arg: 1, scope: !151, file: !2, line: 118, type: !30)
!151 = distinct !DISubprogram(name: "mul_core_long", scope: !2, file: !2, line: 118, type: !141, scopeLine: 118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !152, keyInstructions: true)
!152 = !{!150, !153, !154, !155, !156, !157}
!153 = !DILocalVariable(name: "b", arg: 2, scope: !151, file: !2, line: 118, type: !30)
!154 = !DILocalVariable(name: "nearest", arg: 3, scope: !151, file: !2, line: 118, type: !24)
!155 = !DILocalVariable(name: "sign", scope: !151, file: !2, line: 119, type: !30)
!156 = !DILocalVariable(name: "m", scope: !151, file: !2, line: 120, type: !32)
!157 = !DILocalVariable(name: "e", scope: !151, file: !2, line: 121, type: !28)
!158 = !DILocation(line: 0, scope: !151, inlinedAt: !159)
!159 = distinct !DILocation(line: 59, column: 22, scope: !140, inlinedAt: !147)
!160 = !DILocation(line: 119, column: 24, scope: !151, inlinedAt: !159)
!161 = !DILocation(line: 119, column: 29, scope: !151, inlinedAt: !159, atomGroup: 1, atomRank: 2)
!162 = !DILocalVariable(name: "a", arg: 1, scope: !163, file: !2, line: 17, type: !30)
!163 = distinct !DISubprogram(name: "in", scope: !2, file: !2, line: 17, type: !164, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !166, keyInstructions: true)
!164 = !DISubroutineType(types: !165)
!165 = !{!30, !30}
!166 = !{!162}
!167 = !DILocation(line: 0, scope: !163, inlinedAt: !168)
!168 = distinct !DILocation(line: 123, column: 9, scope: !151, inlinedAt: !159)
!169 = !DILocation(line: 18, column: 33, scope: !163, inlinedAt: !168, atomGroup: 2, atomRank: 2)
!170 = !DILocation(line: 18, column: 12, scope: !163, inlinedAt: !168, atomGroup: 2, atomRank: 1)
!171 = !DILocation(line: 0, scope: !163, inlinedAt: !172)
!172 = distinct !DILocation(line: 124, column: 9, scope: !151, inlinedAt: !159)
!173 = !DILocation(line: 18, column: 33, scope: !163, inlinedAt: !172, atomGroup: 2, atomRank: 2)
!174 = !DILocation(line: 18, column: 12, scope: !163, inlinedAt: !172, atomGroup: 2, atomRank: 1)
!175 = !DILocation(line: 125, column: 15, scope: !176, inlinedAt: !159)
!176 = distinct !DILexicalBlock(scope: !151, file: !2, line: 125, column: 9)
!177 = !DILocation(line: 125, column: 22, scope: !176, inlinedAt: !159)
!178 = !DILocation(line: 125, column: 30, scope: !176, inlinedAt: !159, atomGroup: 4, atomRank: 2)
!179 = !DILocation(line: 125, column: 35, scope: !176, inlinedAt: !159, atomGroup: 4, atomRank: 1)
!180 = !DILocation(line: 125, column: 44, scope: !176, inlinedAt: !159)
!181 = !DILocation(line: 125, column: 51, scope: !176, inlinedAt: !159)
!182 = !DILocation(line: 125, column: 59, scope: !176, inlinedAt: !159, atomGroup: 5, atomRank: 2)
!183 = !DILocation(line: 125, column: 35, scope: !176, inlinedAt: !159, atomGroup: 5, atomRank: 1)
!184 = !DILocation(line: 128, column: 25, scope: !151, inlinedAt: !159)
!185 = !DILocation(line: 128, column: 37, scope: !151, inlinedAt: !159)
!186 = !DILocation(line: 128, column: 9, scope: !151, inlinedAt: !159)
!187 = !DILocation(line: 128, column: 57, scope: !151, inlinedAt: !159)
!188 = !DILocation(line: 128, column: 69, scope: !151, inlinedAt: !159)
!189 = !DILocation(line: 128, column: 51, scope: !151, inlinedAt: !159)
!190 = !DILocation(line: 128, column: 49, scope: !151, inlinedAt: !159, atomGroup: 7, atomRank: 2)
!191 = !DILocation(line: 129, column: 39, scope: !151, inlinedAt: !159)
!192 = !DILocation(line: 130, column: 11, scope: !193, inlinedAt: !159, atomGroup: 9, atomRank: 2)
!193 = distinct !DILexicalBlock(scope: !151, file: !2, line: 130, column: 9)
!194 = !DILocation(line: 130, column: 11, scope: !193, inlinedAt: !159, atomGroup: 9, atomRank: 1)
!195 = !DILocalVariable(name: "sign", arg: 1, scope: !196, file: !2, line: 33, type: !30)
!196 = distinct !DISubprogram(name: "round_pack", scope: !2, file: !2, line: 33, type: !197, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !199, keyInstructions: true)
!197 = !DISubroutineType(types: !198)
!198 = !{!30, !30, !28, !32, !24, !24}
!199 = !{!195, !200, !201, !202, !203, !204, !205}
!200 = !DILocalVariable(name: "e", arg: 2, scope: !196, file: !2, line: 33, type: !28)
!201 = !DILocalVariable(name: "m", arg: 3, scope: !196, file: !2, line: 33, type: !32)
!202 = !DILocalVariable(name: "sticky", arg: 4, scope: !196, file: !2, line: 33, type: !24)
!203 = !DILocalVariable(name: "nearest", arg: 5, scope: !196, file: !2, line: 33, type: !24)
!204 = !DILocalVariable(name: "hi", scope: !196, file: !2, line: 34, type: !30)
!205 = !DILocalVariable(name: "lo", scope: !196, file: !2, line: 35, type: !30)
!206 = !DILocation(line: 0, scope: !196, inlinedAt: !207)
!207 = distinct !DILocation(line: 136, column: 12, scope: !151, inlinedAt: !159)
!208 = !DILocation(line: 34, column: 32, scope: !196, inlinedAt: !207, atomGroup: 1, atomRank: 3)
!209 = !DILocation(line: 34, column: 19, scope: !196, inlinedAt: !207, atomGroup: 1, atomRank: 2)
!210 = !DILocation(line: 35, column: 19, scope: !196, inlinedAt: !207, atomGroup: 2, atomRank: 2)
!211 = !DILocation(line: 37, column: 24, scope: !212, inlinedAt: !207, atomGroup: 4, atomRank: 2)
!212 = distinct !DILexicalBlock(scope: !196, file: !2, line: 37, column: 9)
!213 = !DILocation(line: 37, column: 39, scope: !212, inlinedAt: !207, atomGroup: 4, atomRank: 1)
!214 = !DILocation(line: 37, column: 47, scope: !212, inlinedAt: !207)
!215 = !DILocation(line: 37, column: 62, scope: !212, inlinedAt: !207, atomGroup: 5, atomRank: 1)
!216 = !DILocation(line: 38, column: 11, scope: !217, inlinedAt: !207, atomGroup: 8, atomRank: 2)
!217 = distinct !DILexicalBlock(scope: !212, file: !2, line: 37, column: 86)
!218 = !DILocation(line: 39, column: 16, scope: !219, inlinedAt: !207, atomGroup: 9, atomRank: 2)
!219 = distinct !DILexicalBlock(scope: !217, file: !2, line: 39, column: 13)
!220 = !DILocation(line: 39, column: 16, scope: !219, inlinedAt: !207, atomGroup: 9, atomRank: 1)
!221 = !DILocalVariable(name: "sign", arg: 1, scope: !222, file: !2, line: 22, type: !30)
!222 = distinct !DISubprogram(name: "pack", scope: !2, file: !2, line: 22, type: !223, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !225, keyInstructions: true)
!223 = !DISubroutineType(types: !224)
!224 = !{!30, !30, !28, !30}
!225 = !{!221, !226, !227}
!226 = !DILocalVariable(name: "e", arg: 2, scope: !222, file: !2, line: 22, type: !28)
!227 = !DILocalVariable(name: "m", arg: 3, scope: !222, file: !2, line: 22, type: !30)
!228 = !DILocation(line: 0, scope: !222, inlinedAt: !229)
!229 = distinct !DILocation(line: 44, column: 12, scope: !196, inlinedAt: !207)
!230 = !DILocation(line: 23, column: 11, scope: !231, inlinedAt: !229, atomGroup: 1, atomRank: 2)
!231 = distinct !DILexicalBlock(scope: !222, file: !2, line: 23, column: 9)
!232 = !DILocation(line: 23, column: 11, scope: !231, inlinedAt: !229, atomGroup: 1, atomRank: 1)
!233 = !DILocation(line: 24, column: 21, scope: !234, inlinedAt: !229, atomGroup: 2, atomRank: 2)
!234 = distinct !DILexicalBlock(scope: !231, file: !2, line: 23, column: 19)
!235 = !DILocation(line: 24, column: 9, scope: !234, inlinedAt: !229, atomGroup: 2, atomRank: 1)
!236 = !DILocation(line: 26, column: 11, scope: !237, inlinedAt: !229, atomGroup: 3, atomRank: 2)
!237 = distinct !DILexicalBlock(scope: !222, file: !2, line: 26, column: 9)
!238 = !DILocation(line: 26, column: 11, scope: !237, inlinedAt: !229, atomGroup: 3, atomRank: 1)
!239 = !DILocation(line: 29, column: 32, scope: !222, inlinedAt: !229)
!240 = !DILocation(line: 29, column: 44, scope: !222, inlinedAt: !229)
!241 = !DILocation(line: 29, column: 39, scope: !222, inlinedAt: !229, atomGroup: 5, atomRank: 2)
!242 = !DILocation(line: 29, column: 5, scope: !222, inlinedAt: !229, atomGroup: 5, atomRank: 1)
!243 = !DILocation(line: 59, column: 53, scope: !140, inlinedAt: !147)
!244 = !DILocation(line: 59, column: 12, scope: !140, inlinedAt: !147)
!245 = !DILocation(line: 59, column: 12, scope: !140, inlinedAt: !147, atomGroup: 1, atomRank: 2)
!246 = !DILocation(line: 41, column: 51, scope: !113, atomGroup: 1, atomRank: 1)
!247 = distinct !DISubprogram(name: "RefVu0_DivBits", scope: !63, file: !63, line: 81, type: !64, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !248, keyInstructions: true)
!248 = !{!249, !250}
!249 = !DILocalVariable(name: "a", arg: 1, scope: !247, file: !63, line: 81, type: !30)
!250 = !DILocalVariable(name: "b", arg: 2, scope: !247, file: !63, line: 81, type: !30)
!251 = !DILocation(line: 0, scope: !247)
!252 = !DILocation(line: 0, scope: !21, inlinedAt: !253)
!253 = distinct !DILocation(line: 81, column: 71, scope: !247)
!254 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !253)
!255 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !253, atomGroup: 1, atomRank: 2)
!256 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !253, atomGroup: 1, atomRank: 1)
!257 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !253, atomGroup: 2, atomRank: 2)
!258 = !DILocation(line: 0, scope: !48, inlinedAt: !253)
!259 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !253, atomGroup: 4, atomRank: 2)
!260 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !253, atomGroup: 4, atomRank: 1)
!261 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !253)
!262 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !253)
!263 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !253, atomGroup: 3, atomRank: 2)
!264 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !253, atomGroup: 3, atomRank: 1)
!265 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !253)
!266 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !253, atomGroup: 5, atomRank: 2)
!267 = !DILocation(line: 81, column: 58, scope: !247, atomGroup: 1, atomRank: 2)
!268 = !DILocation(line: 81, column: 51, scope: !247, atomGroup: 1, atomRank: 1)
!269 = distinct !DISubprogram(name: "divide", scope: !63, file: !63, line: 44, type: !141, scopeLine: 44, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !270, keyInstructions: true)
!270 = !{!271, !272, !273, !274, !275, !276, !277, !278, !279}
!271 = !DILocalVariable(name: "a", arg: 1, scope: !269, file: !63, line: 44, type: !30)
!272 = !DILocalVariable(name: "b", arg: 2, scope: !269, file: !63, line: 44, type: !30)
!273 = !DILocalVariable(name: "nearest", arg: 3, scope: !269, file: !63, line: 44, type: !24)
!274 = !DILocalVariable(name: "sign", scope: !269, file: !63, line: 45, type: !30)
!275 = !DILocalVariable(name: "n", scope: !269, file: !63, line: 46, type: !32)
!276 = !DILocalVariable(name: "q", scope: !269, file: !63, line: 46, type: !32)
!277 = !DILocalVariable(name: "rem", scope: !269, file: !63, line: 46, type: !32)
!278 = !DILocalVariable(name: "m", scope: !269, file: !63, line: 47, type: !30)
!279 = !DILocalVariable(name: "e", scope: !269, file: !63, line: 48, type: !28)
!280 = !DILocation(line: 0, scope: !269)
!281 = !DILocation(line: 45, column: 24, scope: !269)
!282 = !DILocation(line: 45, column: 29, scope: !269, atomGroup: 1, atomRank: 2)
!283 = !DILocation(line: 0, scope: !163, inlinedAt: !284)
!284 = distinct !DILocation(line: 50, column: 9, scope: !269)
!285 = !DILocation(line: 18, column: 33, scope: !163, inlinedAt: !284, atomGroup: 2, atomRank: 2)
!286 = !DILocation(line: 18, column: 12, scope: !163, inlinedAt: !284, atomGroup: 2, atomRank: 1)
!287 = !DILocation(line: 0, scope: !163, inlinedAt: !288)
!288 = distinct !DILocation(line: 51, column: 9, scope: !269)
!289 = !DILocation(line: 18, column: 33, scope: !163, inlinedAt: !288, atomGroup: 2, atomRank: 2)
!290 = !DILocation(line: 18, column: 12, scope: !163, inlinedAt: !288, atomGroup: 2, atomRank: 1)
!291 = !DILocation(line: 52, column: 15, scope: !292)
!292 = distinct !DILexicalBlock(scope: !269, file: !63, line: 52, column: 9)
!293 = !DILocation(line: 52, column: 22, scope: !292)
!294 = !DILocation(line: 52, column: 30, scope: !292, atomGroup: 4, atomRank: 2)
!295 = !DILocation(line: 52, column: 30, scope: !292, atomGroup: 4, atomRank: 1)
!296 = !DILocation(line: 53, column: 21, scope: !297, atomGroup: 5, atomRank: 2)
!297 = distinct !DILexicalBlock(scope: !292, file: !63, line: 52, column: 36)
!298 = !DILocation(line: 53, column: 9, scope: !297, atomGroup: 5, atomRank: 1)
!299 = !DILocation(line: 55, column: 15, scope: !300)
!300 = distinct !DILexicalBlock(scope: !269, file: !63, line: 55, column: 9)
!301 = !DILocation(line: 55, column: 22, scope: !300)
!302 = !DILocation(line: 55, column: 30, scope: !300, atomGroup: 6, atomRank: 2)
!303 = !DILocation(line: 55, column: 30, scope: !300, atomGroup: 6, atomRank: 1)
!304 = !DILocation(line: 58, column: 25, scope: !269)
!305 = !DILocation(line: 58, column: 37, scope: !269)
!306 = !DILocation(line: 58, column: 9, scope: !269)
!307 = !DILocation(line: 58, column: 49, scope: !269, atomGroup: 8, atomRank: 2)
!308 = !DILocation(line: 59, column: 19, scope: !269)
!309 = !DILocation(line: 59, column: 31, scope: !269)
!310 = !DILocation(line: 59, column: 13, scope: !269)
!311 = !DILocation(line: 59, column: 11, scope: !269, atomGroup: 9, atomRank: 2)
!312 = !DILocation(line: 60, column: 13, scope: !269, atomGroup: 10, atomRank: 2)
!313 = !DILocation(line: 61, column: 39, scope: !269)
!314 = !DILocation(line: 62, column: 11, scope: !315, atomGroup: 12, atomRank: 2)
!315 = distinct !DILexicalBlock(scope: !269, file: !63, line: 62, column: 9)
!316 = !DILocation(line: 62, column: 11, scope: !315, atomGroup: 12, atomRank: 1)
!317 = !DILocation(line: 61, column: 71, scope: !269, atomGroup: 11, atomRank: 2)
!318 = !DILocation(line: 63, column: 18, scope: !319)
!319 = distinct !DILexicalBlock(scope: !315, file: !63, line: 62, column: 35)
!320 = !DILocation(line: 63, column: 13, scope: !319, atomGroup: 13, atomRank: 2)
!321 = !DILocation(line: 64, column: 11, scope: !319, atomGroup: 14, atomRank: 2)
!322 = !DILocation(line: 65, column: 5, scope: !319)
!323 = !DILocation(line: 66, column: 10, scope: !324, atomGroup: 15, atomRank: 2)
!324 = distinct !DILexicalBlock(scope: !315, file: !63, line: 65, column: 12)
!325 = !DILocation(line: 70, column: 22, scope: !269, atomGroup: 18, atomRank: 3)
!326 = !DILocation(line: 70, column: 9, scope: !269, atomGroup: 18, atomRank: 2)
!327 = !DILocation(line: 71, column: 9, scope: !328, atomGroup: 19, atomRank: 2)
!328 = distinct !DILexicalBlock(scope: !269, file: !63, line: 71, column: 9)
!329 = !DILocation(line: 71, column: 17, scope: !328, atomGroup: 19, atomRank: 1)
!330 = !DILocation(line: 68, column: 14, scope: !269)
!331 = !DILocation(line: 68, column: 9, scope: !269, atomGroup: 16, atomRank: 2)
!332 = !DILocation(line: 71, column: 36, scope: !328, atomGroup: 21, atomRank: 2)
!333 = !DILocation(line: 71, column: 41, scope: !328, atomGroup: 21, atomRank: 1)
!334 = !DILocation(line: 72, column: 10, scope: !335, atomGroup: 23, atomRank: 2)
!335 = distinct !DILexicalBlock(scope: !328, file: !63, line: 71, column: 54)
!336 = !DILocation(line: 73, column: 15, scope: !337, atomGroup: 24, atomRank: 2)
!337 = distinct !DILexicalBlock(scope: !335, file: !63, line: 73, column: 13)
!338 = !DILocation(line: 73, column: 15, scope: !337, atomGroup: 24, atomRank: 1)
!339 = !DILocation(line: 0, scope: !222, inlinedAt: !340)
!340 = distinct !DILocation(line: 78, column: 12, scope: !269)
!341 = !DILocation(line: 23, column: 11, scope: !231, inlinedAt: !340, atomGroup: 1, atomRank: 2)
!342 = !DILocation(line: 23, column: 11, scope: !231, inlinedAt: !340, atomGroup: 1, atomRank: 1)
!343 = !DILocation(line: 24, column: 21, scope: !234, inlinedAt: !340, atomGroup: 2, atomRank: 2)
!344 = !DILocation(line: 24, column: 9, scope: !234, inlinedAt: !340, atomGroup: 2, atomRank: 1)
!345 = !DILocation(line: 26, column: 11, scope: !237, inlinedAt: !340, atomGroup: 3, atomRank: 2)
!346 = !DILocation(line: 26, column: 11, scope: !237, inlinedAt: !340, atomGroup: 3, atomRank: 1)
!347 = !DILocation(line: 29, column: 32, scope: !222, inlinedAt: !340)
!348 = !DILocation(line: 29, column: 44, scope: !222, inlinedAt: !340)
!349 = !DILocation(line: 29, column: 39, scope: !222, inlinedAt: !340, atomGroup: 5, atomRank: 2)
!350 = !DILocation(line: 29, column: 5, scope: !222, inlinedAt: !340, atomGroup: 5, atomRank: 1)
!351 = !DILocation(line: 79, column: 1, scope: !269, atomGroup: 28, atomRank: 1)
!352 = distinct !DISubprogram(name: "__divsf3", scope: !63, file: !63, line: 82, type: !64, scopeLine: 82, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !353, keyInstructions: true)
!353 = !{!354, !355}
!354 = !DILocalVariable(name: "a", arg: 1, scope: !352, file: !63, line: 82, type: !30)
!355 = !DILocalVariable(name: "b", arg: 2, scope: !352, file: !63, line: 82, type: !30)
!356 = !DILocation(line: 0, scope: !352)
!357 = !DILocation(line: 82, column: 52, scope: !352, atomGroup: 1, atomRank: 2)
!358 = !DILocation(line: 82, column: 45, scope: !352, atomGroup: 1, atomRank: 1)
!359 = distinct !DISubprogram(name: "__addsf3", scope: !63, file: !63, line: 91, type: !64, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !360, keyInstructions: true)
!360 = !{!361, !362}
!361 = !DILocalVariable(name: "a", arg: 1, scope: !359, file: !63, line: 91, type: !30)
!362 = !DILocalVariable(name: "b", arg: 2, scope: !359, file: !63, line: 91, type: !30)
!363 = !DILocation(line: 0, scope: !359)
!364 = !DILocation(line: 91, column: 52, scope: !359, atomGroup: 1, atomRank: 2)
!365 = !DILocation(line: 91, column: 45, scope: !359, atomGroup: 1, atomRank: 1)
!366 = distinct !DISubprogram(name: "fpu_add", scope: !2, file: !2, line: 162, type: !64, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !367, keyInstructions: true)
!367 = !{!368, !369, !370}
!368 = !DILocalVariable(name: "a", arg: 1, scope: !366, file: !2, line: 162, type: !30)
!369 = !DILocalVariable(name: "b", arg: 2, scope: !366, file: !2, line: 162, type: !30)
!370 = !DILocalVariable(name: "d", scope: !366, file: !2, line: 163, type: !28)
!371 = !DILocation(line: 0, scope: !366)
!372 = !DILocation(line: 163, column: 32, scope: !366)
!373 = !DILocation(line: 163, column: 39, scope: !366)
!374 = !DILocation(line: 163, column: 64, scope: !366)
!375 = !DILocation(line: 163, column: 71, scope: !366)
!376 = !DILocation(line: 163, column: 47, scope: !366, atomGroup: 1, atomRank: 2)
!377 = !DILocation(line: 0, scope: !21, inlinedAt: !378)
!378 = distinct !DILocation(line: 165, column: 9, scope: !379)
!379 = distinct !DILexicalBlock(scope: !366, file: !2, line: 165, column: 9)
!380 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !378)
!381 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !378, atomGroup: 1, atomRank: 2)
!382 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !378, atomGroup: 1, atomRank: 1)
!383 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !378, atomGroup: 2, atomRank: 2)
!384 = !DILocation(line: 0, scope: !48, inlinedAt: !378)
!385 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !378, atomGroup: 4, atomRank: 2)
!386 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !378, atomGroup: 4, atomRank: 1)
!387 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !378)
!388 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !378)
!389 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !378, atomGroup: 3, atomRank: 2)
!390 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !378, atomGroup: 3, atomRank: 1)
!391 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !378)
!392 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !378, atomGroup: 5, atomRank: 2)
!393 = !DILocation(line: 165, column: 9, scope: !379, atomGroup: 2, atomRank: 2)
!394 = !DILocation(line: 165, column: 9, scope: !379, atomGroup: 2, atomRank: 1)
!395 = !DILocation(line: 0, scope: !21, inlinedAt: !396)
!396 = distinct !DILocation(line: 166, column: 31, scope: !397)
!397 = distinct !DILexicalBlock(scope: !379, file: !2, line: 165, column: 18)
!398 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !396)
!399 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !396, atomGroup: 1, atomRank: 2)
!400 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !396, atomGroup: 1, atomRank: 1)
!401 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !396, atomGroup: 2, atomRank: 2)
!402 = !DILocation(line: 0, scope: !48, inlinedAt: !396)
!403 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !396, atomGroup: 4, atomRank: 2)
!404 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !396, atomGroup: 4, atomRank: 1)
!405 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !396)
!406 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !396)
!407 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !396, atomGroup: 3, atomRank: 2)
!408 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !396, atomGroup: 3, atomRank: 1)
!409 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !396)
!410 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !396, atomGroup: 5, atomRank: 2)
!411 = !DILocation(line: 166, column: 16, scope: !397, atomGroup: 3, atomRank: 2)
!412 = !DILocation(line: 166, column: 9, scope: !397, atomGroup: 3, atomRank: 1)
!413 = !DILocation(line: 168, column: 11, scope: !414, atomGroup: 4, atomRank: 2)
!414 = distinct !DILexicalBlock(scope: !366, file: !2, line: 168, column: 9)
!415 = !DILocation(line: 168, column: 11, scope: !414, atomGroup: 4, atomRank: 1)
!416 = !DILocation(line: 169, column: 11, scope: !417, atomGroup: 5, atomRank: 2)
!417 = distinct !DILexicalBlock(scope: !414, file: !2, line: 168, column: 18)
!418 = !DILocation(line: 170, column: 5, scope: !417)
!419 = !DILocation(line: 170, column: 18, scope: !420, atomGroup: 6, atomRank: 2)
!420 = distinct !DILexicalBlock(scope: !414, file: !2, line: 170, column: 16)
!421 = !DILocation(line: 170, column: 18, scope: !420, atomGroup: 6, atomRank: 1)
!422 = !DILocation(line: 171, column: 32, scope: !423)
!423 = distinct !DILexicalBlock(scope: !420, file: !2, line: 170, column: 23)
!424 = !DILocation(line: 171, column: 26, scope: !423)
!425 = !DILocation(line: 171, column: 11, scope: !423, atomGroup: 7, atomRank: 2)
!426 = !DILocation(line: 172, column: 5, scope: !423)
!427 = !DILocation(line: 172, column: 18, scope: !428, atomGroup: 8, atomRank: 2)
!428 = distinct !DILexicalBlock(scope: !420, file: !2, line: 172, column: 16)
!429 = !DILocation(line: 172, column: 18, scope: !428, atomGroup: 8, atomRank: 1)
!430 = !DILocation(line: 173, column: 11, scope: !431, atomGroup: 9, atomRank: 2)
!431 = distinct !DILexicalBlock(scope: !428, file: !2, line: 172, column: 26)
!432 = !DILocation(line: 174, column: 5, scope: !431)
!433 = !DILocation(line: 174, column: 18, scope: !434, atomGroup: 10, atomRank: 2)
!434 = distinct !DILexicalBlock(scope: !428, file: !2, line: 174, column: 16)
!435 = !DILocation(line: 174, column: 18, scope: !434, atomGroup: 10, atomRank: 1)
!436 = !DILocation(line: 175, column: 33, scope: !437)
!437 = distinct !DILexicalBlock(scope: !434, file: !2, line: 174, column: 23)
!438 = !DILocation(line: 175, column: 26, scope: !437)
!439 = !DILocation(line: 175, column: 11, scope: !437, atomGroup: 11, atomRank: 2)
!440 = !DILocation(line: 176, column: 5, scope: !437)
!441 = !DILocation(line: 0, scope: !21, inlinedAt: !442)
!442 = distinct !DILocation(line: 177, column: 27, scope: !366)
!443 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !442)
!444 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !442, atomGroup: 1, atomRank: 2)
!445 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !442, atomGroup: 1, atomRank: 1)
!446 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !442, atomGroup: 2, atomRank: 2)
!447 = !DILocation(line: 0, scope: !48, inlinedAt: !442)
!448 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !442, atomGroup: 4, atomRank: 2)
!449 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !442, atomGroup: 4, atomRank: 1)
!450 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !442)
!451 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !442)
!452 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !442, atomGroup: 3, atomRank: 2)
!453 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !442, atomGroup: 3, atomRank: 1)
!454 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !442)
!455 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !442, atomGroup: 5, atomRank: 2)
!456 = !DILocation(line: 177, column: 12, scope: !366, atomGroup: 12, atomRank: 2)
!457 = !DILocation(line: 177, column: 5, scope: !366, atomGroup: 12, atomRank: 1)
!458 = !DILocation(line: 178, column: 1, scope: !366, atomGroup: 13, atomRank: 1)
!459 = distinct !DISubprogram(name: "__subsf3", scope: !63, file: !63, line: 92, type: !64, scopeLine: 92, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !460, keyInstructions: true)
!460 = !{!461, !462}
!461 = !DILocalVariable(name: "a", arg: 1, scope: !459, file: !63, line: 92, type: !30)
!462 = !DILocalVariable(name: "b", arg: 2, scope: !459, file: !63, line: 92, type: !30)
!463 = !DILocation(line: 0, scope: !459)
!464 = !DILocation(line: 92, column: 65, scope: !459)
!465 = !DILocation(line: 92, column: 52, scope: !459, atomGroup: 1, atomRank: 2)
!466 = !DILocation(line: 92, column: 45, scope: !459, atomGroup: 1, atomRank: 1)
!467 = distinct !DISubprogram(name: "__mulsf3", scope: !63, file: !63, line: 93, type: !64, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !468, keyInstructions: true)
!468 = !{!469, !470}
!469 = !DILocalVariable(name: "a", arg: 1, scope: !467, file: !63, line: 93, type: !30)
!470 = !DILocalVariable(name: "b", arg: 2, scope: !467, file: !63, line: 93, type: !30)
!471 = !DILocation(line: 0, scope: !467)
!472 = !DILocation(line: 0, scope: !21, inlinedAt: !473)
!473 = distinct !DILocation(line: 93, column: 67, scope: !467)
!474 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !473)
!475 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !473, atomGroup: 1, atomRank: 2)
!476 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !473, atomGroup: 1, atomRank: 1)
!477 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !473, atomGroup: 2, atomRank: 2)
!478 = !DILocation(line: 0, scope: !48, inlinedAt: !473)
!479 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !473, atomGroup: 4, atomRank: 2)
!480 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !473, atomGroup: 4, atomRank: 1)
!481 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !473)
!482 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !473)
!483 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !473, atomGroup: 3, atomRank: 2)
!484 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !473, atomGroup: 3, atomRank: 1)
!485 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !473)
!486 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !473, atomGroup: 5, atomRank: 2)
!487 = !DILocation(line: 0, scope: !140, inlinedAt: !488)
!488 = distinct !DILocation(line: 93, column: 52, scope: !467)
!489 = !DILocation(line: 59, column: 12, scope: !140, inlinedAt: !488, atomGroup: 2, atomRank: 2)
!490 = !DILocation(line: 59, column: 12, scope: !140, inlinedAt: !488, atomGroup: 2, atomRank: 1)
!491 = !DILocation(line: 0, scope: !151, inlinedAt: !492)
!492 = distinct !DILocation(line: 59, column: 22, scope: !140, inlinedAt: !488)
!493 = !DILocation(line: 119, column: 24, scope: !151, inlinedAt: !492)
!494 = !DILocation(line: 119, column: 29, scope: !151, inlinedAt: !492, atomGroup: 1, atomRank: 2)
!495 = !DILocation(line: 0, scope: !163, inlinedAt: !496)
!496 = distinct !DILocation(line: 123, column: 9, scope: !151, inlinedAt: !492)
!497 = !DILocation(line: 18, column: 33, scope: !163, inlinedAt: !496, atomGroup: 2, atomRank: 2)
!498 = !DILocation(line: 18, column: 12, scope: !163, inlinedAt: !496, atomGroup: 2, atomRank: 1)
!499 = !DILocation(line: 0, scope: !163, inlinedAt: !500)
!500 = distinct !DILocation(line: 124, column: 9, scope: !151, inlinedAt: !492)
!501 = !DILocation(line: 18, column: 33, scope: !163, inlinedAt: !500, atomGroup: 2, atomRank: 2)
!502 = !DILocation(line: 18, column: 12, scope: !163, inlinedAt: !500, atomGroup: 2, atomRank: 1)
!503 = !DILocation(line: 125, column: 15, scope: !176, inlinedAt: !492)
!504 = !DILocation(line: 125, column: 22, scope: !176, inlinedAt: !492)
!505 = !DILocation(line: 125, column: 30, scope: !176, inlinedAt: !492, atomGroup: 4, atomRank: 2)
!506 = !DILocation(line: 125, column: 35, scope: !176, inlinedAt: !492, atomGroup: 4, atomRank: 1)
!507 = !DILocation(line: 125, column: 44, scope: !176, inlinedAt: !492)
!508 = !DILocation(line: 125, column: 51, scope: !176, inlinedAt: !492)
!509 = !DILocation(line: 125, column: 59, scope: !176, inlinedAt: !492, atomGroup: 5, atomRank: 2)
!510 = !DILocation(line: 125, column: 35, scope: !176, inlinedAt: !492, atomGroup: 5, atomRank: 1)
!511 = !DILocation(line: 128, column: 25, scope: !151, inlinedAt: !492)
!512 = !DILocation(line: 128, column: 37, scope: !151, inlinedAt: !492)
!513 = !DILocation(line: 128, column: 9, scope: !151, inlinedAt: !492)
!514 = !DILocation(line: 128, column: 57, scope: !151, inlinedAt: !492)
!515 = !DILocation(line: 128, column: 69, scope: !151, inlinedAt: !492)
!516 = !DILocation(line: 128, column: 51, scope: !151, inlinedAt: !492)
!517 = !DILocation(line: 128, column: 49, scope: !151, inlinedAt: !492, atomGroup: 7, atomRank: 2)
!518 = !DILocation(line: 129, column: 39, scope: !151, inlinedAt: !492)
!519 = !DILocation(line: 130, column: 11, scope: !193, inlinedAt: !492, atomGroup: 9, atomRank: 2)
!520 = !DILocation(line: 130, column: 11, scope: !193, inlinedAt: !492, atomGroup: 9, atomRank: 1)
!521 = !DILocation(line: 0, scope: !196, inlinedAt: !522)
!522 = distinct !DILocation(line: 136, column: 12, scope: !151, inlinedAt: !492)
!523 = !DILocation(line: 34, column: 32, scope: !196, inlinedAt: !522, atomGroup: 1, atomRank: 3)
!524 = !DILocation(line: 34, column: 19, scope: !196, inlinedAt: !522, atomGroup: 1, atomRank: 2)
!525 = !DILocation(line: 35, column: 19, scope: !196, inlinedAt: !522, atomGroup: 2, atomRank: 2)
!526 = !DILocation(line: 37, column: 24, scope: !212, inlinedAt: !522, atomGroup: 4, atomRank: 2)
!527 = !DILocation(line: 37, column: 39, scope: !212, inlinedAt: !522, atomGroup: 4, atomRank: 1)
!528 = !DILocation(line: 37, column: 47, scope: !212, inlinedAt: !522)
!529 = !DILocation(line: 37, column: 62, scope: !212, inlinedAt: !522, atomGroup: 5, atomRank: 1)
!530 = !DILocation(line: 38, column: 11, scope: !217, inlinedAt: !522, atomGroup: 8, atomRank: 2)
!531 = !DILocation(line: 39, column: 16, scope: !219, inlinedAt: !522, atomGroup: 9, atomRank: 2)
!532 = !DILocation(line: 39, column: 16, scope: !219, inlinedAt: !522, atomGroup: 9, atomRank: 1)
!533 = !DILocation(line: 0, scope: !222, inlinedAt: !534)
!534 = distinct !DILocation(line: 44, column: 12, scope: !196, inlinedAt: !522)
!535 = !DILocation(line: 23, column: 11, scope: !231, inlinedAt: !534, atomGroup: 1, atomRank: 2)
!536 = !DILocation(line: 23, column: 11, scope: !231, inlinedAt: !534, atomGroup: 1, atomRank: 1)
!537 = !DILocation(line: 24, column: 21, scope: !234, inlinedAt: !534, atomGroup: 2, atomRank: 2)
!538 = !DILocation(line: 24, column: 9, scope: !234, inlinedAt: !534, atomGroup: 2, atomRank: 1)
!539 = !DILocation(line: 26, column: 11, scope: !237, inlinedAt: !534, atomGroup: 3, atomRank: 2)
!540 = !DILocation(line: 26, column: 11, scope: !237, inlinedAt: !534, atomGroup: 3, atomRank: 1)
!541 = !DILocation(line: 29, column: 32, scope: !222, inlinedAt: !534)
!542 = !DILocation(line: 29, column: 44, scope: !222, inlinedAt: !534)
!543 = !DILocation(line: 29, column: 39, scope: !222, inlinedAt: !534, atomGroup: 5, atomRank: 2)
!544 = !DILocation(line: 29, column: 5, scope: !222, inlinedAt: !534, atomGroup: 5, atomRank: 1)
!545 = !DILocation(line: 59, column: 53, scope: !140, inlinedAt: !488)
!546 = !DILocation(line: 59, column: 12, scope: !140, inlinedAt: !488)
!547 = !DILocation(line: 59, column: 12, scope: !140, inlinedAt: !488, atomGroup: 1, atomRank: 2)
!548 = !DILocation(line: 93, column: 45, scope: !467, atomGroup: 1, atomRank: 1)
!549 = distinct !DISubprogram(name: "__negsf2", scope: !63, file: !63, line: 99, type: !164, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !550, keyInstructions: true)
!550 = !{!551}
!551 = !DILocalVariable(name: "a", arg: 1, scope: !549, file: !63, line: 99, type: !30)
!552 = !DILocation(line: 0, scope: !549)
!553 = !DILocation(line: 99, column: 42, scope: !549, atomGroup: 1, atomRank: 2)
!554 = !DILocation(line: 99, column: 33, scope: !549, atomGroup: 1, atomRank: 1)
!555 = distinct !DISubprogram(name: "__eqsf2", scope: !63, file: !63, line: 105, type: !556, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !558, keyInstructions: true)
!556 = !DISubroutineType(types: !557)
!557 = !{!24, !30, !30}
!558 = !{!559, !560}
!559 = !DILocalVariable(name: "a", arg: 1, scope: !555, file: !63, line: 105, type: !30)
!560 = !DILocalVariable(name: "b", arg: 2, scope: !555, file: !63, line: 105, type: !30)
!561 = !DILocation(line: 0, scope: !555)
!562 = !DILocalVariable(name: "a", arg: 1, scope: !563, file: !63, line: 102, type: !30)
!563 = distinct !DISubprogram(name: "cmp", scope: !63, file: !63, line: 102, type: !556, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !564, keyInstructions: true)
!564 = !{!562, !565}
!565 = !DILocalVariable(name: "b", arg: 2, scope: !563, file: !63, line: 102, type: !30)
!566 = !DILocation(line: 0, scope: !563, inlinedAt: !567)
!567 = distinct !DILocation(line: 105, column: 46, scope: !555)
!568 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !567)
!569 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !567, atomGroup: 2, atomRank: 2)
!570 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !567, atomGroup: 2, atomRank: 1)
!571 = !DILocation(line: 103, column: 39, scope: !563, inlinedAt: !567)
!572 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !567, atomGroup: 1, atomRank: 2)
!573 = !DILocation(line: 105, column: 39, scope: !555, atomGroup: 1, atomRank: 1)
!574 = distinct !DISubprogram(name: "__nesf2", scope: !63, file: !63, line: 106, type: !556, scopeLine: 106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !575, keyInstructions: true)
!575 = !{!576, !577}
!576 = !DILocalVariable(name: "a", arg: 1, scope: !574, file: !63, line: 106, type: !30)
!577 = !DILocalVariable(name: "b", arg: 2, scope: !574, file: !63, line: 106, type: !30)
!578 = !DILocation(line: 0, scope: !574)
!579 = !DILocation(line: 0, scope: !563, inlinedAt: !580)
!580 = distinct !DILocation(line: 106, column: 46, scope: !574)
!581 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !580)
!582 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !580, atomGroup: 2, atomRank: 2)
!583 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !580, atomGroup: 2, atomRank: 1)
!584 = !DILocation(line: 103, column: 39, scope: !563, inlinedAt: !580)
!585 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !580, atomGroup: 1, atomRank: 2)
!586 = !DILocation(line: 106, column: 39, scope: !574, atomGroup: 1, atomRank: 1)
!587 = distinct !DISubprogram(name: "__ltsf2", scope: !63, file: !63, line: 107, type: !556, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !588, keyInstructions: true)
!588 = !{!589, !590}
!589 = !DILocalVariable(name: "a", arg: 1, scope: !587, file: !63, line: 107, type: !30)
!590 = !DILocalVariable(name: "b", arg: 2, scope: !587, file: !63, line: 107, type: !30)
!591 = !DILocation(line: 0, scope: !587)
!592 = !DILocation(line: 0, scope: !563, inlinedAt: !593)
!593 = distinct !DILocation(line: 107, column: 46, scope: !587)
!594 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !593)
!595 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !593, atomGroup: 2, atomRank: 2)
!596 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !593, atomGroup: 2, atomRank: 1)
!597 = !DILocation(line: 103, column: 39, scope: !563, inlinedAt: !593)
!598 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !593, atomGroup: 1, atomRank: 2)
!599 = !DILocation(line: 107, column: 39, scope: !587, atomGroup: 1, atomRank: 1)
!600 = distinct !DISubprogram(name: "__lesf2", scope: !63, file: !63, line: 108, type: !556, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !601, keyInstructions: true)
!601 = !{!602, !603}
!602 = !DILocalVariable(name: "a", arg: 1, scope: !600, file: !63, line: 108, type: !30)
!603 = !DILocalVariable(name: "b", arg: 2, scope: !600, file: !63, line: 108, type: !30)
!604 = !DILocation(line: 0, scope: !600)
!605 = !DILocation(line: 0, scope: !563, inlinedAt: !606)
!606 = distinct !DILocation(line: 108, column: 46, scope: !600)
!607 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !606)
!608 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !606, atomGroup: 2, atomRank: 2)
!609 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !606, atomGroup: 2, atomRank: 1)
!610 = !DILocation(line: 103, column: 39, scope: !563, inlinedAt: !606)
!611 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !606, atomGroup: 1, atomRank: 2)
!612 = !DILocation(line: 108, column: 39, scope: !600, atomGroup: 1, atomRank: 1)
!613 = distinct !DISubprogram(name: "__gtsf2", scope: !63, file: !63, line: 109, type: !556, scopeLine: 109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !614, keyInstructions: true)
!614 = !{!615, !616}
!615 = !DILocalVariable(name: "a", arg: 1, scope: !613, file: !63, line: 109, type: !30)
!616 = !DILocalVariable(name: "b", arg: 2, scope: !613, file: !63, line: 109, type: !30)
!617 = !DILocation(line: 0, scope: !613)
!618 = !DILocation(line: 0, scope: !563, inlinedAt: !619)
!619 = distinct !DILocation(line: 109, column: 46, scope: !613)
!620 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !619)
!621 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !619, atomGroup: 2, atomRank: 2)
!622 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !619, atomGroup: 2, atomRank: 1)
!623 = !DILocation(line: 103, column: 39, scope: !563, inlinedAt: !619)
!624 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !619, atomGroup: 1, atomRank: 2)
!625 = !DILocation(line: 109, column: 39, scope: !613, atomGroup: 1, atomRank: 1)
!626 = distinct !DISubprogram(name: "__gesf2", scope: !63, file: !63, line: 110, type: !556, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !627, keyInstructions: true)
!627 = !{!628, !629}
!628 = !DILocalVariable(name: "a", arg: 1, scope: !626, file: !63, line: 110, type: !30)
!629 = !DILocalVariable(name: "b", arg: 2, scope: !626, file: !63, line: 110, type: !30)
!630 = !DILocation(line: 0, scope: !626)
!631 = !DILocation(line: 0, scope: !563, inlinedAt: !632)
!632 = distinct !DILocation(line: 110, column: 46, scope: !626)
!633 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !632)
!634 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !632, atomGroup: 2, atomRank: 2)
!635 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !632, atomGroup: 2, atomRank: 1)
!636 = !DILocation(line: 103, column: 39, scope: !563, inlinedAt: !632)
!637 = !DILocation(line: 103, column: 12, scope: !563, inlinedAt: !632, atomGroup: 1, atomRank: 2)
!638 = !DILocation(line: 110, column: 39, scope: !626, atomGroup: 1, atomRank: 1)
!639 = distinct !DISubprogram(name: "__unordsf2", scope: !63, file: !63, line: 111, type: !556, scopeLine: 111, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !640, keyInstructions: true)
!640 = !{!641, !642}
!641 = !DILocalVariable(name: "a", arg: 1, scope: !639, file: !63, line: 111, type: !30)
!642 = !DILocalVariable(name: "b", arg: 2, scope: !639, file: !63, line: 111, type: !30)
!643 = !DILocation(line: 0, scope: !639)
!644 = !DILocation(line: 111, column: 60, scope: !639, atomGroup: 1, atomRank: 1)
!645 = distinct !DISubprogram(name: "__fixsfsi", scope: !63, file: !63, line: 114, type: !646, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !648, keyInstructions: true)
!646 = !DISubroutineType(types: !647)
!647 = !{!28, !30}
!648 = !{!649, !650, !651, !652}
!649 = !DILocalVariable(name: "a", arg: 1, scope: !645, file: !63, line: 114, type: !30)
!650 = !DILocalVariable(name: "e", scope: !645, file: !63, line: 115, type: !28)
!651 = !DILocalVariable(name: "m", scope: !645, file: !63, line: 116, type: !30)
!652 = !DILocalVariable(name: "v", scope: !645, file: !63, line: 117, type: !30)
!653 = !DILocation(line: 0, scope: !645)
!654 = !DILocation(line: 115, column: 30, scope: !645)
!655 = !DILocation(line: 115, column: 37, scope: !645)
!656 = !DILocation(line: 116, column: 21, scope: !645)
!657 = !DILocation(line: 116, column: 33, scope: !645, atomGroup: 2, atomRank: 2)
!658 = !DILocation(line: 119, column: 11, scope: !659, atomGroup: 3, atomRank: 2)
!659 = distinct !DILexicalBlock(scope: !645, file: !63, line: 119, column: 9)
!660 = !DILocation(line: 119, column: 11, scope: !659, atomGroup: 3, atomRank: 1)
!661 = !DILocation(line: 122, column: 11, scope: !662, atomGroup: 5, atomRank: 2)
!662 = distinct !DILexicalBlock(scope: !645, file: !63, line: 122, column: 9)
!663 = !DILocation(line: 122, column: 11, scope: !662, atomGroup: 5, atomRank: 1)
!664 = !DILocation(line: 123, column: 16, scope: !665)
!665 = distinct !DILexicalBlock(scope: !662, file: !63, line: 122, column: 18)
!666 = !DILocation(line: 123, column: 16, scope: !665, atomGroup: 6, atomRank: 2)
!667 = !DILocation(line: 123, column: 9, scope: !665, atomGroup: 6, atomRank: 1)
!668 = !DILocation(line: 125, column: 11, scope: !645, atomGroup: 8, atomRank: 2)
!669 = !DILocation(line: 125, column: 9, scope: !645, atomGroup: 8, atomRank: 1)
!670 = !DILocation(line: 126, column: 12, scope: !645, atomGroup: 10, atomRank: 1)
!671 = !DILocation(line: 126, column: 5, scope: !645, atomGroup: 9, atomRank: 1)
!672 = !DILocation(line: 127, column: 1, scope: !645, atomGroup: 11, atomRank: 1)
!673 = distinct !DISubprogram(name: "__fixunssfsi", scope: !63, file: !63, line: 130, type: !164, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !674, keyInstructions: true)
!674 = !{!675}
!675 = !DILocalVariable(name: "a", arg: 1, scope: !673, file: !63, line: 130, type: !30)
!676 = !DILocation(line: 0, scope: !673)
!677 = !DILocation(line: 131, column: 10, scope: !678)
!678 = distinct !DILexicalBlock(scope: !673, file: !63, line: 131, column: 9)
!679 = !DILocation(line: 131, column: 10, scope: !678, atomGroup: 1, atomRank: 2)
!680 = !DILocation(line: 131, column: 9, scope: !678, atomGroup: 1, atomRank: 1)
!681 = !DILocation(line: 132, column: 36, scope: !682)
!682 = distinct !DILexicalBlock(scope: !678, file: !63, line: 131, column: 41)
!683 = !DILocation(line: 0, scope: !645, inlinedAt: !684)
!684 = distinct !DILocation(line: 132, column: 26, scope: !682)
!685 = !DILocation(line: 115, column: 30, scope: !645, inlinedAt: !684)
!686 = !DILocation(line: 115, column: 37, scope: !645, inlinedAt: !684)
!687 = !DILocation(line: 116, column: 21, scope: !645, inlinedAt: !684)
!688 = !DILocation(line: 116, column: 33, scope: !645, inlinedAt: !684, atomGroup: 2, atomRank: 2)
!689 = !DILocation(line: 119, column: 11, scope: !659, inlinedAt: !684, atomGroup: 3, atomRank: 2)
!690 = !DILocation(line: 119, column: 11, scope: !659, inlinedAt: !684, atomGroup: 3, atomRank: 1)
!691 = !DILocation(line: 122, column: 11, scope: !662, inlinedAt: !684, atomGroup: 5, atomRank: 2)
!692 = !DILocation(line: 122, column: 11, scope: !662, inlinedAt: !684, atomGroup: 5, atomRank: 1)
!693 = !DILocation(line: 123, column: 16, scope: !665, inlinedAt: !684)
!694 = !DILocation(line: 123, column: 16, scope: !665, inlinedAt: !684, atomGroup: 6, atomRank: 2)
!695 = !DILocation(line: 123, column: 9, scope: !665, inlinedAt: !684, atomGroup: 6, atomRank: 1)
!696 = !DILocation(line: 125, column: 11, scope: !645, inlinedAt: !684, atomGroup: 8, atomRank: 2)
!697 = !DILocation(line: 125, column: 9, scope: !645, inlinedAt: !684, atomGroup: 8, atomRank: 1)
!698 = !DILocation(line: 126, column: 12, scope: !645, inlinedAt: !684, atomGroup: 10, atomRank: 1)
!699 = !DILocation(line: 126, column: 5, scope: !645, inlinedAt: !684, atomGroup: 9, atomRank: 1)
!700 = !DILocation(line: 132, column: 68, scope: !682, atomGroup: 2, atomRank: 2)
!701 = !DILocation(line: 132, column: 9, scope: !682, atomGroup: 2, atomRank: 1)
!702 = !DILocation(line: 0, scope: !645, inlinedAt: !703)
!703 = distinct !DILocation(line: 134, column: 22, scope: !673)
!704 = !DILocation(line: 115, column: 30, scope: !645, inlinedAt: !703)
!705 = !DILocation(line: 115, column: 37, scope: !645, inlinedAt: !703)
!706 = !DILocation(line: 116, column: 21, scope: !645, inlinedAt: !703)
!707 = !DILocation(line: 116, column: 33, scope: !645, inlinedAt: !703, atomGroup: 2, atomRank: 2)
!708 = !DILocation(line: 119, column: 11, scope: !659, inlinedAt: !703, atomGroup: 3, atomRank: 2)
!709 = !DILocation(line: 119, column: 11, scope: !659, inlinedAt: !703, atomGroup: 3, atomRank: 1)
!710 = !DILocation(line: 122, column: 11, scope: !662, inlinedAt: !703, atomGroup: 5, atomRank: 2)
!711 = !DILocation(line: 122, column: 11, scope: !662, inlinedAt: !703, atomGroup: 5, atomRank: 1)
!712 = !DILocation(line: 123, column: 16, scope: !665, inlinedAt: !703)
!713 = !DILocation(line: 123, column: 16, scope: !665, inlinedAt: !703, atomGroup: 6, atomRank: 2)
!714 = !DILocation(line: 123, column: 9, scope: !665, inlinedAt: !703, atomGroup: 6, atomRank: 1)
!715 = !DILocation(line: 125, column: 11, scope: !645, inlinedAt: !703, atomGroup: 8, atomRank: 2)
!716 = !DILocation(line: 125, column: 9, scope: !645, inlinedAt: !703, atomGroup: 8, atomRank: 1)
!717 = !DILocation(line: 126, column: 12, scope: !645, inlinedAt: !703, atomGroup: 10, atomRank: 1)
!718 = !DILocation(line: 126, column: 5, scope: !645, inlinedAt: !703, atomGroup: 9, atomRank: 1)
!719 = !DILocation(line: 135, column: 1, scope: !673, atomGroup: 4, atomRank: 1)
!720 = !DISubprogram(name: "RefVu0_LtBits", scope: !721, file: !721, line: 48, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!721 = !DIFile(filename: "include/port/vu0_a.h", directory: "/src")
!722 = !DISubprogram(name: "RefVu0_SubBits", scope: !721, file: !721, line: 43, type: !64, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!723 = distinct !DISubprogram(name: "__floatsisf", scope: !63, file: !63, line: 138, type: !724, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !726, keyInstructions: true)
!724 = !DISubroutineType(types: !725)
!725 = !{!30, !28}
!726 = !{!727}
!727 = !DILocalVariable(name: "v", arg: 1, scope: !723, file: !63, line: 138, type: !28)
!728 = !DILocation(line: 0, scope: !723)
!729 = !DILocation(line: 138, column: 42, scope: !723, atomGroup: 1, atomRank: 2)
!730 = !DILocation(line: 138, column: 35, scope: !723, atomGroup: 1, atomRank: 1)
!731 = !DISubprogram(name: "RefVu0_ItofBits", scope: !721, file: !721, line: 47, type: !732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!732 = !DISubroutineType(types: !733)
!733 = !{!30, !28, !24}
!734 = distinct !DISubprogram(name: "__floatunsisf", scope: !63, file: !63, line: 141, type: !164, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !735, keyInstructions: true)
!735 = !{!736, !737}
!736 = !DILocalVariable(name: "v", arg: 1, scope: !734, file: !63, line: 141, type: !30)
!737 = !DILocalVariable(name: "f", scope: !734, file: !63, line: 142, type: !30)
!738 = !DILocation(line: 0, scope: !734)
!739 = !DILocation(line: 142, column: 18, scope: !734, atomGroup: 1, atomRank: 2)
!740 = !DILocation(line: 144, column: 15, scope: !734, atomGroup: 3, atomRank: 2)
!741 = !DILocation(line: 144, column: 12, scope: !734, atomGroup: 3, atomRank: 1)
!742 = !DILocation(line: 0, scope: !62, inlinedAt: !743)
!743 = distinct !DILocation(line: 144, column: 32, scope: !734)
!744 = !DILocation(line: 0, scope: !71, inlinedAt: !745)
!745 = distinct !DILocation(line: 40, column: 58, scope: !62, inlinedAt: !743)
!746 = !DILocation(line: 0, scope: !21, inlinedAt: !747)
!747 = distinct !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !745)
!748 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !747)
!749 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !747, atomGroup: 1, atomRank: 2)
!750 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !747, atomGroup: 1, atomRank: 1)
!751 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !747, atomGroup: 2, atomRank: 2)
!752 = !DILocation(line: 0, scope: !48, inlinedAt: !747)
!753 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !747, atomGroup: 4, atomRank: 2)
!754 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !747, atomGroup: 4, atomRank: 1)
!755 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !747)
!756 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !747)
!757 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !747, atomGroup: 3, atomRank: 2)
!758 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !747, atomGroup: 3, atomRank: 1)
!759 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !747)
!760 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !747, atomGroup: 5, atomRank: 2)
!761 = !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !745, atomGroup: 2, atomRank: 2)
!762 = !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !745, atomGroup: 2, atomRank: 1)
!763 = !DILocation(line: 181, column: 78, scope: !71, inlinedAt: !745)
!764 = !DILocation(line: 181, column: 68, scope: !71, inlinedAt: !745)
!765 = !DILocation(line: 0, scope: !21, inlinedAt: !766)
!766 = distinct !DILocation(line: 181, column: 109, scope: !71, inlinedAt: !745)
!767 = !DILocation(line: 150, column: 9, scope: !49, inlinedAt: !766)
!768 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !766, atomGroup: 1, atomRank: 2)
!769 = !DILocation(line: 150, column: 18, scope: !49, inlinedAt: !766, atomGroup: 1, atomRank: 1)
!770 = !DILocation(line: 151, column: 25, scope: !48, inlinedAt: !766, atomGroup: 2, atomRank: 2)
!771 = !DILocation(line: 0, scope: !48, inlinedAt: !766)
!772 = !DILocation(line: 152, column: 22, scope: !48, inlinedAt: !766, atomGroup: 4, atomRank: 2)
!773 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !766, atomGroup: 4, atomRank: 1)
!774 = !DILocation(line: 152, column: 40, scope: !48, inlinedAt: !766)
!775 = !DILocation(line: 152, column: 45, scope: !48, inlinedAt: !766)
!776 = !DILocation(line: 152, column: 37, scope: !48, inlinedAt: !766, atomGroup: 3, atomRank: 2)
!777 = !DILocation(line: 152, column: 18, scope: !48, inlinedAt: !766, atomGroup: 3, atomRank: 1)
!778 = !DILocation(line: 153, column: 5, scope: !48, inlinedAt: !766)
!779 = !DILocation(line: 154, column: 12, scope: !21, inlinedAt: !766, atomGroup: 5, atomRank: 2)
!780 = !DILocation(line: 181, column: 94, scope: !71, inlinedAt: !745)
!781 = !DILocation(line: 144, column: 12, scope: !734, atomGroup: 4, atomRank: 2)
!782 = !DILocation(line: 144, column: 5, scope: !734, atomGroup: 4, atomRank: 1)
!783 = distinct !DISubprogram(name: "add_core", scope: !2, file: !2, line: 55, type: !141, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !784, keyInstructions: true)
!784 = !{!785, !786, !787}
!785 = !DILocalVariable(name: "a", arg: 1, scope: !783, file: !2, line: 55, type: !30)
!786 = !DILocalVariable(name: "b", arg: 2, scope: !783, file: !2, line: 55, type: !30)
!787 = !DILocalVariable(name: "nearest", arg: 3, scope: !783, file: !2, line: 55, type: !24)
!788 = !DILocation(line: 0, scope: !783)
!789 = !DILocation(line: 56, column: 12, scope: !783, atomGroup: 2, atomRank: 2)
!790 = !DILocation(line: 56, column: 12, scope: !783, atomGroup: 2, atomRank: 1)
!791 = !DILocalVariable(name: "a", arg: 1, scope: !792, file: !2, line: 64, type: !30)
!792 = distinct !DISubprogram(name: "add_core_long", scope: !2, file: !2, line: 64, type: !141, scopeLine: 64, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !25, retainedNodes: !793, keyInstructions: true)
!793 = !{!791, !794, !795, !796, !797, !798, !799, !800, !801, !802, !805}
!794 = !DILocalVariable(name: "b", arg: 2, scope: !792, file: !2, line: 64, type: !30)
!795 = !DILocalVariable(name: "nearest", arg: 3, scope: !792, file: !2, line: 64, type: !24)
!796 = !DILocalVariable(name: "ma", scope: !792, file: !2, line: 65, type: !32)
!797 = !DILocalVariable(name: "mb", scope: !792, file: !2, line: 65, type: !32)
!798 = !DILocalVariable(name: "sign", scope: !792, file: !2, line: 66, type: !30)
!799 = !DILocalVariable(name: "e", scope: !792, file: !2, line: 67, type: !28)
!800 = !DILocalVariable(name: "d", scope: !792, file: !2, line: 67, type: !28)
!801 = !DILocalVariable(name: "sticky", scope: !792, file: !2, line: 68, type: !24)
!802 = !DILocalVariable(name: "t", scope: !803, file: !2, line: 82, type: !30)
!803 = distinct !DILexicalBlock(scope: !804, file: !2, line: 81, column: 46)
!804 = distinct !DILexicalBlock(scope: !792, file: !2, line: 81, column: 9)
!805 = !DILocalVariable(name: "lost", scope: !806, file: !2, line: 93, type: !32)
!806 = distinct !DILexicalBlock(scope: !807, file: !2, line: 91, column: 32)
!807 = distinct !DILexicalBlock(scope: !792, file: !2, line: 91, column: 9)
!808 = !DILocation(line: 0, scope: !792, inlinedAt: !809)
!809 = distinct !DILocation(line: 56, column: 22, scope: !783)
!810 = !DILocation(line: 0, scope: !163, inlinedAt: !811)
!811 = distinct !DILocation(line: 70, column: 9, scope: !792, inlinedAt: !809)
!812 = !DILocation(line: 18, column: 33, scope: !163, inlinedAt: !811, atomGroup: 2, atomRank: 2)
!813 = !DILocation(line: 18, column: 12, scope: !163, inlinedAt: !811, atomGroup: 2, atomRank: 1)
!814 = !DILocation(line: 0, scope: !163, inlinedAt: !815)
!815 = distinct !DILocation(line: 71, column: 9, scope: !792, inlinedAt: !809)
!816 = !DILocation(line: 18, column: 33, scope: !163, inlinedAt: !815, atomGroup: 2, atomRank: 2)
!817 = !DILocation(line: 18, column: 12, scope: !163, inlinedAt: !815, atomGroup: 2, atomRank: 1)
!818 = !DILocation(line: 72, column: 30, scope: !819, inlinedAt: !809, atomGroup: 4, atomRank: 2)
!819 = distinct !DILexicalBlock(scope: !792, file: !2, line: 72, column: 9)
!820 = !DILocation(line: 72, column: 35, scope: !819, inlinedAt: !809, atomGroup: 4, atomRank: 1)
!821 = !DILocation(line: 73, column: 22, scope: !822, inlinedAt: !809, atomGroup: 6, atomRank: 2)
!822 = distinct !DILexicalBlock(scope: !819, file: !2, line: 72, column: 65)
!823 = !DILocation(line: 73, column: 9, scope: !822, inlinedAt: !809, atomGroup: 6, atomRank: 1)
!824 = !DILocation(line: 75, column: 30, scope: !825, inlinedAt: !809, atomGroup: 7, atomRank: 1)
!825 = distinct !DILexicalBlock(scope: !792, file: !2, line: 75, column: 9)
!826 = !DILocation(line: 81, column: 12, scope: !804, inlinedAt: !809)
!827 = !DILocation(line: 81, column: 31, scope: !804, inlinedAt: !809)
!828 = !DILocation(line: 81, column: 26, scope: !804, inlinedAt: !809, atomGroup: 11, atomRank: 2)
!829 = !DILocation(line: 81, column: 26, scope: !804, inlinedAt: !809, atomGroup: 11, atomRank: 1)
!830 = !DILocation(line: 86, column: 14, scope: !792, inlinedAt: !809, atomGroup: 15, atomRank: 2)
!831 = !DILocation(line: 87, column: 24, scope: !792, inlinedAt: !809)
!832 = !DILocation(line: 87, column: 31, scope: !792, inlinedAt: !809, atomGroup: 16, atomRank: 2)
!833 = !DILocation(line: 88, column: 28, scope: !792, inlinedAt: !809)
!834 = !DILocation(line: 88, column: 35, scope: !792, inlinedAt: !809)
!835 = !DILocation(line: 88, column: 11, scope: !792, inlinedAt: !809, atomGroup: 17, atomRank: 2)
!836 = !DILocation(line: 89, column: 26, scope: !792, inlinedAt: !809)
!837 = !DILocation(line: 89, column: 38, scope: !792, inlinedAt: !809)
!838 = !DILocation(line: 89, column: 10, scope: !792, inlinedAt: !809)
!839 = !DILocation(line: 89, column: 50, scope: !792, inlinedAt: !809, atomGroup: 18, atomRank: 2)
!840 = !DILocation(line: 90, column: 26, scope: !792, inlinedAt: !809)
!841 = !DILocation(line: 90, column: 38, scope: !792, inlinedAt: !809)
!842 = !DILocation(line: 90, column: 10, scope: !792, inlinedAt: !809)
!843 = !DILocation(line: 90, column: 50, scope: !792, inlinedAt: !809, atomGroup: 19, atomRank: 2)
!844 = !DILocation(line: 91, column: 12, scope: !807, inlinedAt: !809)
!845 = !DILocation(line: 91, column: 17, scope: !807, inlinedAt: !809, atomGroup: 20, atomRank: 2)
!846 = !DILocation(line: 0, scope: !807, inlinedAt: !809)
!847 = !DILocation(line: 91, column: 17, scope: !807, inlinedAt: !809, atomGroup: 20, atomRank: 1)
!848 = !DILocation(line: 93, column: 25, scope: !806, inlinedAt: !809, atomGroup: 21, atomRank: 2)
!849 = !DILocation(line: 0, scope: !806, inlinedAt: !809)
!850 = !DILocation(line: 96, column: 16, scope: !806, inlinedAt: !809, atomGroup: 24, atomRank: 2)
!851 = !DILocation(line: 96, column: 14, scope: !806, inlinedAt: !809, atomGroup: 24, atomRank: 1)
!852 = !DILocation(line: 97, column: 18, scope: !806, inlinedAt: !809)
!853 = !DILocation(line: 97, column: 12, scope: !806, inlinedAt: !809, atomGroup: 25, atomRank: 2)
!854 = !DILocation(line: 98, column: 16, scope: !855, inlinedAt: !809, atomGroup: 26, atomRank: 2)
!855 = distinct !DILexicalBlock(scope: !806, file: !2, line: 98, column: 13)
!856 = !DILocation(line: 98, column: 16, scope: !855, inlinedAt: !809, atomGroup: 26, atomRank: 1)
!857 = !DILocation(line: 101, column: 21, scope: !806, inlinedAt: !809)
!858 = !DILocation(line: 101, column: 16, scope: !806, inlinedAt: !809)
!859 = !DILocation(line: 101, column: 9, scope: !806, inlinedAt: !809, atomGroup: 41, atomRank: 1)
!860 = !DILocation(line: 102, column: 16, scope: !861, inlinedAt: !809, atomGroup: 30, atomRank: 2)
!861 = distinct !DILexicalBlock(scope: !806, file: !2, line: 101, column: 45)
!862 = !DILocation(line: 103, column: 14, scope: !861, inlinedAt: !809, atomGroup: 31, atomRank: 2)
!863 = !DILocation(line: 101, column: 9, scope: !806, inlinedAt: !809, atomGroup: 29, atomRank: 1)
!864 = distinct !{!864, !865, !866}
!865 = !DILocation(line: 101, column: 9, scope: !806, inlinedAt: !809)
!866 = !DILocation(line: 104, column: 9, scope: !806, inlinedAt: !809)
!867 = !DILocation(line: 107, column: 17, scope: !868, inlinedAt: !809, atomGroup: 34, atomRank: 2)
!868 = distinct !DILexicalBlock(scope: !807, file: !2, line: 105, column: 12)
!869 = !DILocation(line: 107, column: 15, scope: !868, inlinedAt: !809, atomGroup: 34, atomRank: 1)
!870 = !DILocation(line: 107, column: 12, scope: !868, inlinedAt: !809, atomGroup: 33, atomRank: 2)
!871 = !DILocation(line: 108, column: 16, scope: !872, inlinedAt: !809)
!872 = distinct !DILexicalBlock(scope: !868, file: !2, line: 108, column: 13)
!873 = !DILocation(line: 108, column: 16, scope: !872, inlinedAt: !809, atomGroup: 35, atomRank: 2)
!874 = !DILocation(line: 108, column: 16, scope: !872, inlinedAt: !809, atomGroup: 35, atomRank: 1)
!875 = !DILocation(line: 109, column: 23, scope: !876, inlinedAt: !809)
!876 = distinct !DILexicalBlock(scope: !872, file: !2, line: 108, column: 39)
!877 = !DILocation(line: 109, column: 20, scope: !876, inlinedAt: !809, atomGroup: 36, atomRank: 2)
!878 = !DILocation(line: 110, column: 16, scope: !876, inlinedAt: !809, atomGroup: 37, atomRank: 2)
!879 = !DILocation(line: 111, column: 14, scope: !876, inlinedAt: !809, atomGroup: 38, atomRank: 2)
!880 = !DILocation(line: 112, column: 9, scope: !876, inlinedAt: !809)
!881 = !DILocation(line: 0, scope: !196, inlinedAt: !882)
!882 = distinct !DILocation(line: 114, column: 12, scope: !792, inlinedAt: !809)
!883 = !DILocation(line: 34, column: 32, scope: !196, inlinedAt: !882, atomGroup: 1, atomRank: 3)
!884 = !DILocation(line: 34, column: 19, scope: !196, inlinedAt: !882, atomGroup: 1, atomRank: 2)
!885 = !DILocation(line: 35, column: 19, scope: !196, inlinedAt: !882, atomGroup: 2, atomRank: 2)
!886 = !DILocation(line: 37, column: 24, scope: !212, inlinedAt: !882, atomGroup: 4, atomRank: 2)
!887 = !DILocation(line: 37, column: 39, scope: !212, inlinedAt: !882, atomGroup: 4, atomRank: 1)
!888 = !DILocation(line: 37, column: 47, scope: !212, inlinedAt: !882)
!889 = !DILocation(line: 37, column: 62, scope: !212, inlinedAt: !882, atomGroup: 5, atomRank: 1)
!890 = !DILocation(line: 38, column: 11, scope: !217, inlinedAt: !882, atomGroup: 8, atomRank: 2)
!891 = !DILocation(line: 39, column: 16, scope: !219, inlinedAt: !882, atomGroup: 9, atomRank: 2)
!892 = !DILocation(line: 39, column: 16, scope: !219, inlinedAt: !882, atomGroup: 9, atomRank: 1)
!893 = !DILocation(line: 0, scope: !222, inlinedAt: !894)
!894 = distinct !DILocation(line: 44, column: 12, scope: !196, inlinedAt: !882)
!895 = !DILocation(line: 23, column: 11, scope: !231, inlinedAt: !894, atomGroup: 1, atomRank: 2)
!896 = !DILocation(line: 23, column: 11, scope: !231, inlinedAt: !894, atomGroup: 1, atomRank: 1)
!897 = !DILocation(line: 24, column: 21, scope: !234, inlinedAt: !894, atomGroup: 2, atomRank: 2)
!898 = !DILocation(line: 24, column: 9, scope: !234, inlinedAt: !894, atomGroup: 2, atomRank: 1)
!899 = !DILocation(line: 26, column: 11, scope: !237, inlinedAt: !894, atomGroup: 3, atomRank: 2)
!900 = !DILocation(line: 26, column: 11, scope: !237, inlinedAt: !894, atomGroup: 3, atomRank: 1)
!901 = !DILocation(line: 29, column: 32, scope: !222, inlinedAt: !894)
!902 = !DILocation(line: 29, column: 44, scope: !222, inlinedAt: !894)
!903 = !DILocation(line: 29, column: 39, scope: !222, inlinedAt: !894, atomGroup: 5, atomRank: 2)
!904 = !DILocation(line: 29, column: 5, scope: !222, inlinedAt: !894, atomGroup: 5, atomRank: 1)
!905 = !DILocation(line: 56, column: 53, scope: !783)
!906 = !DILocation(line: 56, column: 12, scope: !783)
!907 = !DILocation(line: 56, column: 12, scope: !783, atomGroup: 1, atomRank: 2)
!908 = !DILocation(line: 56, column: 5, scope: !783, atomGroup: 1, atomRank: 1)
!909 = !DISubprogram(name: "Port_FastAdd", scope: !2, file: !2, line: 51, type: !64, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!910 = !DISubprogram(name: "getenv", scope: !911, file: !911, line: 441, type: !912, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!911 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!912 = !DISubroutineType(types: !913)
!913 = !{!914, !40}
!914 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!915 = !DISubprogram(name: "Port_FastMul", scope: !2, file: !2, line: 52, type: !64, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
