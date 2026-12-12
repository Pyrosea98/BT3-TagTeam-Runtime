; ModuleID = '/src/src/battle/btl_char_flag.c'
source_filename = "/src/src/battle/btl_char_flag.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@gPortTarget = external local_unnamed_addr global [0 x i32], align 4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_PromoteFlags(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !10 {
    #dbg_value(ptr %0, !110, !DIExpression(), !119)
    #dbg_value(i8 %1, !111, !DIExpression(), !119)
    #dbg_value(i32 0, !112, !DIExpression(), !119)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4389
    #dbg_value(i32 0, !112, !DIExpression(), !119)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4309
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4229
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4349
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4269
  br label %8, !dbg !120

8:                                                ; preds = %2, %35
  %9 = phi i64 [ 0, %2 ], [ %36, %35 ]
    #dbg_value(i64 %9, !112, !DIExpression(), !119)
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 %9, !dbg !121
  %11 = load i8, ptr %10, align 1, !dbg !121
  %12 = icmp eq i8 %11, %1, !dbg !122
  br i1 %12, label %13, label %35, !dbg !123

13:                                               ; preds = %8
  %14 = trunc i64 %9 to i8, !dbg !124
  %15 = lshr i64 %9, 3, !dbg !124
    #dbg_value(i64 %9, !113, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 3, DW_OP_shr, DW_OP_stack_value), !125)
  %16 = and i8 %14, 7, !dbg !126
  %17 = shl nuw i8 1, %16, !dbg !127
    #dbg_value(!DIArgList(i32 1, i64 %9), !118, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !125)
  %18 = and i64 %15, 536870911, !dbg !128
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 %18, !dbg !128
  %20 = load i8, ptr %19, align 1, !dbg !129
  %21 = xor i8 %17, -1, !dbg !130
  %22 = and i8 %20, %21, !dbg !130
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 %18, !dbg !131
  %24 = load i8, ptr %23, align 1, !dbg !131
  %25 = and i8 %24, %17, !dbg !132
  %26 = or i8 %25, %22, !dbg !132
  store i8 %26, ptr %19, align 1, !dbg !133
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 %18, !dbg !134
  %28 = load i8, ptr %27, align 1, !dbg !135
  %29 = and i8 %28, %21, !dbg !136
  %30 = getelementptr inbounds nuw i8, ptr %7, i64 %18, !dbg !137
  %31 = load i8, ptr %30, align 1, !dbg !137
  %32 = and i8 %31, %17, !dbg !138
  %33 = or i8 %32, %29, !dbg !138
  store i8 %33, ptr %27, align 1, !dbg !139
  %34 = and i8 %31, %21, !dbg !140
  store i8 %34, ptr %30, align 1, !dbg !141
  br label %35, !dbg !142

35:                                               ; preds = %8, %13
  %36 = add nuw nsw i64 %9, 1, !dbg !143
    #dbg_value(i64 %36, !112, !DIExpression(), !119)
  %37 = icmp eq i64 %36, 317, !dbg !144
  br i1 %37, label %38, label %8, !dbg !145, !llvm.loop !146

38:                                               ; preds = %35
  ret void, !dbg !149
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_SetStage(ptr noundef captures(none) %0, i8 noundef %1) local_unnamed_addr #0 !dbg !150 {
    #dbg_value(ptr %0, !152, !DIExpression(), !154)
    #dbg_value(i8 %1, !153, !DIExpression(), !154)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !155
  %4 = load i8, ptr %3, align 4, !dbg !155
  %5 = icmp ult i8 %1, %4, !dbg !157
  br i1 %5, label %6, label %42, !dbg !158

6:                                                ; preds = %2
    #dbg_value(ptr %0, !110, !DIExpression(), !159)
    #dbg_value(i8 1, !111, !DIExpression(), !159)
    #dbg_value(i32 0, !112, !DIExpression(), !159)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4389
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4309
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4229
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4349
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4269
  br label %12, !dbg !162

12:                                               ; preds = %39, %6
  %13 = phi i64 [ 0, %6 ], [ %40, %39 ]
    #dbg_value(i64 %13, !112, !DIExpression(), !159)
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 %13, !dbg !163
  %15 = load i8, ptr %14, align 1, !dbg !163
  %16 = icmp eq i8 %15, 1, !dbg !164
  br i1 %16, label %17, label %39, !dbg !165

17:                                               ; preds = %12
  %18 = trunc i64 %13 to i8, !dbg !166
  %19 = lshr i64 %13, 3, !dbg !166
    #dbg_value(i64 %13, !113, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 3, DW_OP_shr, DW_OP_stack_value), !167)
  %20 = and i8 %18, 7, !dbg !168
  %21 = shl nuw i8 1, %20, !dbg !169
    #dbg_value(!DIArgList(i32 1, i64 %13), !118, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !167)
  %22 = and i64 %19, 536870911, !dbg !170
  %23 = getelementptr inbounds nuw i8, ptr %8, i64 %22, !dbg !170
  %24 = load i8, ptr %23, align 1, !dbg !171
  %25 = xor i8 %21, -1, !dbg !172
  %26 = and i8 %24, %25, !dbg !172
  %27 = getelementptr inbounds nuw i8, ptr %9, i64 %22, !dbg !173
  %28 = load i8, ptr %27, align 1, !dbg !173
  %29 = and i8 %28, %21, !dbg !174
  %30 = or i8 %29, %26, !dbg !174
  store i8 %30, ptr %23, align 1, !dbg !175
  %31 = getelementptr inbounds nuw i8, ptr %10, i64 %22, !dbg !176
  %32 = load i8, ptr %31, align 1, !dbg !177
  %33 = and i8 %32, %25, !dbg !178
  %34 = getelementptr inbounds nuw i8, ptr %11, i64 %22, !dbg !179
  %35 = load i8, ptr %34, align 1, !dbg !179
  %36 = and i8 %35, %21, !dbg !180
  %37 = or i8 %36, %33, !dbg !180
  store i8 %37, ptr %31, align 1, !dbg !181
  %38 = and i8 %35, %25, !dbg !182
  store i8 %38, ptr %34, align 1, !dbg !183
  br label %39, !dbg !184

39:                                               ; preds = %17, %12
  %40 = add nuw nsw i64 %13, 1, !dbg !185
    #dbg_value(i64 %40, !112, !DIExpression(), !159)
  %41 = icmp eq i64 %40, 317, !dbg !186
  br i1 %41, label %42, label %12, !dbg !187, !llvm.loop !188

42:                                               ; preds = %39, %2
    #dbg_value(ptr %0, !110, !DIExpression(), !191)
    #dbg_value(i8 %1, !111, !DIExpression(), !191)
    #dbg_value(i32 0, !112, !DIExpression(), !191)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4389
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 4309
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 4229
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 4349
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 4269
  br label %48, !dbg !193

48:                                               ; preds = %75, %42
  %49 = phi i64 [ 0, %42 ], [ %76, %75 ]
    #dbg_value(i64 %49, !112, !DIExpression(), !191)
  %50 = getelementptr inbounds nuw i8, ptr %43, i64 %49, !dbg !194
  %51 = load i8, ptr %50, align 1, !dbg !194
  %52 = icmp eq i8 %51, %1, !dbg !195
  br i1 %52, label %53, label %75, !dbg !196

53:                                               ; preds = %48
  %54 = trunc i64 %49 to i8, !dbg !197
  %55 = lshr i64 %49, 3, !dbg !197
    #dbg_value(i64 %49, !113, !DIExpression(DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 3, DW_OP_shr, DW_OP_stack_value), !198)
  %56 = and i8 %54, 7, !dbg !199
  %57 = shl nuw i8 1, %56, !dbg !200
    #dbg_value(!DIArgList(i32 1, i64 %49), !118, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 7, DW_OP_and, DW_OP_shl, DW_OP_stack_value), !198)
  %58 = and i64 %55, 536870911, !dbg !201
  %59 = getelementptr inbounds nuw i8, ptr %44, i64 %58, !dbg !201
  %60 = load i8, ptr %59, align 1, !dbg !202
  %61 = xor i8 %57, -1, !dbg !203
  %62 = and i8 %60, %61, !dbg !203
  %63 = getelementptr inbounds nuw i8, ptr %45, i64 %58, !dbg !204
  %64 = load i8, ptr %63, align 1, !dbg !204
  %65 = and i8 %64, %57, !dbg !205
  %66 = or i8 %65, %62, !dbg !205
  store i8 %66, ptr %59, align 1, !dbg !206
  %67 = getelementptr inbounds nuw i8, ptr %46, i64 %58, !dbg !207
  %68 = load i8, ptr %67, align 1, !dbg !208
  %69 = and i8 %68, %61, !dbg !209
  %70 = getelementptr inbounds nuw i8, ptr %47, i64 %58, !dbg !210
  %71 = load i8, ptr %70, align 1, !dbg !210
  %72 = and i8 %71, %57, !dbg !211
  %73 = or i8 %72, %69, !dbg !211
  store i8 %73, ptr %67, align 1, !dbg !212
  %74 = and i8 %71, %61, !dbg !213
  store i8 %74, ptr %70, align 1, !dbg !214
  br label %75, !dbg !215

75:                                               ; preds = %53, %48
  %76 = add nuw nsw i64 %49, 1, !dbg !216
    #dbg_value(i64 %76, !112, !DIExpression(), !191)
  %77 = icmp eq i64 %76, 317, !dbg !217
  br i1 %77, label %78, label %48, !dbg !218, !llvm.loop !219

78:                                               ; preds = %75
  store i8 %1, ptr %3, align 4, !dbg !222
  ret void, !dbg !223
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 256) i32 @BtlChar_GetStage(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !224 {
    #dbg_value(ptr %0, !230, !DIExpression(), !231)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !232
  %3 = load i8, ptr %2, align 4, !dbg !233
  %4 = zext i8 %3 to i32, !dbg !234
  ret i32 %4, !dbg !235
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_SetHeldFlag(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !236 {
    #dbg_value(ptr %0, !240, !DIExpression(), !244)
    #dbg_value(i32 %1, !241, !DIExpression(), !244)
  %3 = lshr i32 %1, 3, !dbg !245
    #dbg_value(i32 %3, !242, !DIExpression(), !244)
  %4 = and i32 %1, 7, !dbg !246
  %5 = shl nuw nsw i32 1, %4, !dbg !247
    #dbg_value(i32 %5, !243, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !244)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !248
  %7 = load i8, ptr %6, align 4, !dbg !248
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4389, !dbg !250
  %9 = zext i32 %1 to i64, !dbg !251
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 %9, !dbg !251
  %11 = load i8, ptr %10, align 1, !dbg !251
  %12 = icmp ult i8 %7, %11, !dbg !252
  %13 = zext nneg i32 %3 to i64
  %14 = trunc nuw i32 %5 to i8, !dbg !244
  br i1 %12, label %19, label %15, !dbg !253

15:                                               ; preds = %2
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4229
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 %13
  %18 = load i8, ptr %17, align 1, !dbg !254
  br label %30, !dbg !253

19:                                               ; preds = %2
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !255
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 %13, !dbg !257
  %22 = load i8, ptr %21, align 1, !dbg !258
  %23 = xor i8 %14, -1, !dbg !259
  %24 = and i8 %22, %23, !dbg !259
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !260
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %13, !dbg !261
  %27 = load i8, ptr %26, align 1, !dbg !261
  %28 = and i8 %27, %14, !dbg !262
  %29 = or disjoint i8 %28, %24, !dbg !262
  store i8 %29, ptr %21, align 1, !dbg !263
  br label %30, !dbg !264

30:                                               ; preds = %15, %19
  %31 = phi i8 [ %18, %15 ], [ %27, %19 ], !dbg !254
    #dbg_value(i32 %5, !243, !DIExpression(), !244)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !265
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 %13, !dbg !266
  %34 = or i8 %31, %14, !dbg !267
  store i8 %34, ptr %33, align 1, !dbg !268
  store i8 %7, ptr %10, align 1, !dbg !269
  ret void, !dbg !270
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_ClearFlag(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !271 {
    #dbg_value(ptr %0, !273, !DIExpression(), !277)
    #dbg_value(i32 %1, !274, !DIExpression(), !277)
  %3 = lshr i32 %1, 3, !dbg !278
    #dbg_value(i32 %3, !275, !DIExpression(), !277)
  %4 = and i32 %1, 7, !dbg !279
  %5 = shl nuw nsw i32 1, %4, !dbg !280
    #dbg_value(i32 %5, !276, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !277)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !281
  %7 = load i8, ptr %6, align 4, !dbg !281
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4389, !dbg !283
  %9 = zext i32 %1 to i64, !dbg !284
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 %9, !dbg !284
  %11 = load i8, ptr %10, align 1, !dbg !284
  %12 = icmp ult i8 %7, %11, !dbg !285
  %13 = zext nneg i32 %3 to i64
  %14 = trunc nuw i32 %5 to i8, !dbg !277
  %15 = xor i8 %14, -1, !dbg !277
  br i1 %12, label %20, label %16, !dbg !286

16:                                               ; preds = %2
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4229
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %13
  %19 = load i8, ptr %18, align 1, !dbg !287
  br label %30, !dbg !286

20:                                               ; preds = %2
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !288
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 %13, !dbg !290
  %23 = load i8, ptr %22, align 1, !dbg !291
  %24 = and i8 %23, %15, !dbg !292
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !293
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %13, !dbg !294
  %27 = load i8, ptr %26, align 1, !dbg !294
  %28 = and i8 %27, %14, !dbg !295
  %29 = or disjoint i8 %28, %24, !dbg !295
  store i8 %29, ptr %22, align 1, !dbg !296
  br label %30, !dbg !297

30:                                               ; preds = %16, %20
  %31 = phi i8 [ %19, %16 ], [ %27, %20 ], !dbg !287
    #dbg_value(i32 %5, !276, !DIExpression(), !277)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !298
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 %13, !dbg !299
  %34 = and i8 %31, %15, !dbg !300
  store i8 %34, ptr %33, align 1, !dbg !301
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 4269, !dbg !302
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 %13, !dbg !303
  %37 = load i8, ptr %36, align 1, !dbg !304
  %38 = and i8 %37, %15, !dbg !305
  store i8 %38, ptr %36, align 1, !dbg !306
  store i8 %7, ptr %10, align 1, !dbg !307
  ret void, !dbg !308
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_ClearFlagRange(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !309 {
    #dbg_value(ptr %0, !313, !DIExpression(), !320)
    #dbg_value(i32 %1, !314, !DIExpression(), !320)
    #dbg_value(i32 %2, !315, !DIExpression(), !320)
  %4 = tail call i32 @llvm.umax.i32(i32 %2, i32 %1), !dbg !321
  %5 = tail call i32 @llvm.umin.i32(i32 %2, i32 %1), !dbg !321
    #dbg_value(i32 %5, !314, !DIExpression(), !320)
    #dbg_value(i32 %4, !315, !DIExpression(), !320)
    #dbg_value(i32 %5, !316, !DIExpression(), !320)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4228
  %7 = load i8, ptr %6, align 4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4389
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4229
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4269
    #dbg_value(i32 %5, !316, !DIExpression(), !320)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4309
  br label %12, !dbg !322

12:                                               ; preds = %3, %35
  %13 = phi i32 [ %5, %3 ], [ %42, %35 ]
    #dbg_value(i32 %13, !316, !DIExpression(), !320)
    #dbg_value(ptr %0, !273, !DIExpression(), !323)
    #dbg_value(i32 %13, !274, !DIExpression(), !323)
  %14 = lshr i32 %13, 3, !dbg !327
    #dbg_value(i32 %14, !275, !DIExpression(), !323)
  %15 = and i32 %13, 7, !dbg !328
  %16 = shl nuw nsw i32 1, %15, !dbg !329
    #dbg_value(i32 %16, !276, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !323)
  %17 = zext i32 %13 to i64, !dbg !330
  %18 = getelementptr inbounds nuw i8, ptr %8, i64 %17, !dbg !330
  %19 = load i8, ptr %18, align 1, !dbg !330
  %20 = icmp ult i8 %7, %19, !dbg !331
  %21 = zext nneg i32 %14 to i64
  %22 = trunc nuw i32 %16 to i8, !dbg !323
  %23 = xor i8 %22, -1, !dbg !323
  br i1 %20, label %27, label %24, !dbg !332

24:                                               ; preds = %12
  %25 = getelementptr inbounds nuw i8, ptr %9, i64 %21
  %26 = load i8, ptr %25, align 1, !dbg !333
  br label %35, !dbg !332

27:                                               ; preds = %12
  %28 = getelementptr inbounds nuw i8, ptr %11, i64 %21, !dbg !334
  %29 = load i8, ptr %28, align 1, !dbg !335
  %30 = and i8 %29, %23, !dbg !336
  %31 = getelementptr inbounds nuw i8, ptr %9, i64 %21, !dbg !337
  %32 = load i8, ptr %31, align 1, !dbg !337
  %33 = and i8 %32, %22, !dbg !338
  %34 = or disjoint i8 %33, %30, !dbg !338
  store i8 %34, ptr %28, align 1, !dbg !339
  br label %35, !dbg !340

35:                                               ; preds = %24, %27
  %36 = phi i8 [ %26, %24 ], [ %32, %27 ], !dbg !333
    #dbg_value(i32 %16, !276, !DIExpression(), !323)
  %37 = getelementptr inbounds nuw i8, ptr %9, i64 %21, !dbg !341
  %38 = and i8 %36, %23, !dbg !342
  store i8 %38, ptr %37, align 1, !dbg !343
  %39 = getelementptr inbounds nuw i8, ptr %10, i64 %21, !dbg !344
  %40 = load i8, ptr %39, align 1, !dbg !345
  %41 = and i8 %40, %23, !dbg !346
  store i8 %41, ptr %39, align 1, !dbg !347
  store i8 %7, ptr %18, align 1, !dbg !348
  %42 = add i32 %13, 1, !dbg !349
    #dbg_value(i32 %42, !316, !DIExpression(), !320)
  %43 = icmp ugt i32 %42, %4, !dbg !350
  br i1 %43, label %44, label %12, !dbg !351, !llvm.loop !352

44:                                               ; preds = %35
  ret void, !dbg !355
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_ToggleHeldFlag(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !356 {
    #dbg_value(ptr %0, !358, !DIExpression(), !362)
    #dbg_value(i32 %1, !359, !DIExpression(), !362)
  %3 = lshr i32 %1, 3, !dbg !363
    #dbg_value(i32 %3, !360, !DIExpression(), !362)
  %4 = and i32 %1, 7, !dbg !364
  %5 = shl nuw nsw i32 1, %4, !dbg !365
    #dbg_value(i32 %5, !361, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !362)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !366
  %7 = load i8, ptr %6, align 4, !dbg !366
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4389, !dbg !368
  %9 = zext i32 %1 to i64, !dbg !369
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 %9, !dbg !369
  %11 = load i8, ptr %10, align 1, !dbg !369
  %12 = icmp ult i8 %7, %11, !dbg !370
  %13 = zext nneg i32 %3 to i64
  %14 = trunc nuw i32 %5 to i8, !dbg !362
  br i1 %12, label %19, label %15, !dbg !371

15:                                               ; preds = %2
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4229
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 %13
  %18 = load i8, ptr %17, align 1, !dbg !372
  br label %30, !dbg !371

19:                                               ; preds = %2
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !373
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 %13, !dbg !375
  %22 = load i8, ptr %21, align 1, !dbg !376
  %23 = xor i8 %14, -1, !dbg !377
  %24 = and i8 %22, %23, !dbg !377
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !378
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %13, !dbg !379
  %27 = load i8, ptr %26, align 1, !dbg !379
  %28 = and i8 %27, %14, !dbg !380
  %29 = or disjoint i8 %28, %24, !dbg !380
  store i8 %29, ptr %21, align 1, !dbg !381
  br label %30, !dbg !382

30:                                               ; preds = %15, %19
  %31 = phi i8 [ %18, %15 ], [ %27, %19 ], !dbg !372
    #dbg_value(i32 %5, !361, !DIExpression(), !362)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !383
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 %13, !dbg !384
  %34 = xor i8 %31, %14, !dbg !385
  store i8 %34, ptr %33, align 1, !dbg !386
  store i8 %7, ptr %10, align 1, !dbg !387
  ret void, !dbg !388
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_SetFlag(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !389 {
    #dbg_value(ptr %0, !391, !DIExpression(), !395)
    #dbg_value(i32 %1, !392, !DIExpression(), !395)
  %3 = lshr i32 %1, 3, !dbg !396
    #dbg_value(i32 %3, !393, !DIExpression(), !395)
  %4 = and i32 %1, 7, !dbg !397
  %5 = shl nuw nsw i32 1, %4, !dbg !398
    #dbg_value(i32 %5, !394, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !395)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !399
  %7 = load i8, ptr %6, align 4, !dbg !399
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4389, !dbg !401
  %9 = zext i32 %1 to i64, !dbg !402
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 %9, !dbg !402
  %11 = load i8, ptr %10, align 1, !dbg !402
  %12 = icmp ult i8 %7, %11, !dbg !403
  %13 = zext nneg i32 %3 to i64
  %14 = trunc nuw i32 %5 to i8, !dbg !395
  br i1 %12, label %19, label %15, !dbg !404

15:                                               ; preds = %2
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4269
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 %13
  %18 = load i8, ptr %17, align 1, !dbg !405
  br label %31, !dbg !404

19:                                               ; preds = %2
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4349, !dbg !406
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 %13, !dbg !408
  %22 = load i8, ptr %21, align 1, !dbg !409
  %23 = xor i8 %14, -1, !dbg !410
  %24 = and i8 %22, %23, !dbg !410
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4269, !dbg !411
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 %13, !dbg !412
  %27 = load i8, ptr %26, align 1, !dbg !412
  %28 = and i8 %27, %14, !dbg !413
  %29 = or disjoint i8 %28, %24, !dbg !413
  store i8 %29, ptr %21, align 1, !dbg !414
  %30 = and i8 %27, %23, !dbg !415
  store i8 %30, ptr %26, align 1, !dbg !416
  br label %31, !dbg !417

31:                                               ; preds = %15, %19
  %32 = phi i8 [ %18, %15 ], [ %30, %19 ], !dbg !405
    #dbg_value(i32 %5, !394, !DIExpression(), !395)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4269, !dbg !418
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 %13, !dbg !419
  %35 = or i8 %32, %14, !dbg !420
  store i8 %35, ptr %34, align 1, !dbg !421
  store i8 %7, ptr %10, align 1, !dbg !422
  ret void, !dbg !423
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_TestFlag(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !424 {
    #dbg_value(ptr %0, !428, !DIExpression(), !433)
    #dbg_value(i32 %1, !429, !DIExpression(), !433)
  %3 = lshr i32 %1, 3, !dbg !434
    #dbg_value(i32 %3, !430, !DIExpression(), !433)
  %4 = and i32 %1, 7, !dbg !435
    #dbg_value(!DIArgList(i32 1, i32 %4), !431, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !433)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !436
  %6 = zext nneg i32 %3 to i64, !dbg !437
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 %6, !dbg !437
  %8 = load i8, ptr %7, align 1, !dbg !437
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4269, !dbg !438
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 %6, !dbg !439
  %11 = load i8, ptr %10, align 1, !dbg !439
  %12 = or i8 %11, %8, !dbg !440
    #dbg_value(i8 %12, !432, !DIExpression(), !433)
  %13 = zext i8 %12 to i32, !dbg !441
  %14 = lshr i32 %13, %4, !dbg !442
  %15 = and i32 %14, 1, !dbg !442
  ret i32 %15, !dbg !443
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_TestPrevFlag(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !444 {
    #dbg_value(ptr %0, !446, !DIExpression(), !451)
    #dbg_value(i32 %1, !447, !DIExpression(), !451)
  %3 = lshr i32 %1, 3, !dbg !452
    #dbg_value(i32 %3, !448, !DIExpression(), !451)
  %4 = and i32 %1, 7, !dbg !453
    #dbg_value(!DIArgList(i32 1, i32 %4), !449, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !451)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !454
  %6 = zext nneg i32 %3 to i64, !dbg !455
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 %6, !dbg !455
  %8 = load i8, ptr %7, align 1, !dbg !455
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4349, !dbg !456
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 %6, !dbg !457
  %11 = load i8, ptr %10, align 1, !dbg !457
  %12 = or i8 %11, %8, !dbg !458
    #dbg_value(i8 %12, !450, !DIExpression(), !451)
  %13 = zext i8 %12 to i32, !dbg !459
  %14 = lshr i32 %13, %4, !dbg !460
  %15 = and i32 %14, 1, !dbg !460
  ret i32 %15, !dbg !461
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_IsFlagRaised(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !462 {
    #dbg_value(ptr %0, !464, !DIExpression(), !468)
    #dbg_value(i32 %1, !465, !DIExpression(), !468)
  %3 = lshr i32 %1, 3, !dbg !469
    #dbg_value(i32 %3, !466, !DIExpression(), !468)
  %4 = and i32 %1, 7, !dbg !470
    #dbg_value(!DIArgList(i32 1, i32 %4), !467, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !468)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !471
  %6 = zext nneg i32 %3 to i64, !dbg !472
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 %6, !dbg !472
  %8 = load i8, ptr %7, align 1, !dbg !472
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4269, !dbg !473
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 %6, !dbg !474
  %11 = load i8, ptr %10, align 1, !dbg !474
  %12 = or i8 %11, %8, !dbg !475
  %13 = zext i8 %12 to i32, !dbg !475
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !476
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 %6, !dbg !477
  %16 = load i8, ptr %15, align 1, !dbg !477
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4349, !dbg !478
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %6, !dbg !479
  %19 = load i8, ptr %18, align 1, !dbg !479
  %20 = or i8 %19, %16, !dbg !480
  %21 = zext i8 %20 to i32, !dbg !480
  %22 = xor i32 %21, -1, !dbg !481
  %23 = and i32 %22, %13, !dbg !482
  %24 = lshr i32 %23, %4, !dbg !483
  %25 = and i32 %24, 1, !dbg !483
  ret i32 %25, !dbg !484
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_IsFlagDropped(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !485 {
    #dbg_value(ptr %0, !487, !DIExpression(), !493)
    #dbg_value(i32 %1, !488, !DIExpression(), !493)
  %3 = lshr i32 %1, 3, !dbg !494
    #dbg_value(i32 %3, !489, !DIExpression(), !493)
  %4 = and i32 %1, 7, !dbg !495
    #dbg_value(!DIArgList(i32 1, i32 %4), !490, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !493)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !496
  %6 = zext nneg i32 %3 to i64, !dbg !497
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 %6, !dbg !497
  %8 = load i8, ptr %7, align 1, !dbg !497
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4269, !dbg !498
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 %6, !dbg !499
  %11 = load i8, ptr %10, align 1, !dbg !499
  %12 = or i8 %11, %8, !dbg !500
    #dbg_value(i8 %12, !491, !DIExpression(), !493)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !501
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 %6, !dbg !502
  %15 = load i8, ptr %14, align 1, !dbg !502
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4349, !dbg !503
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 %6, !dbg !504
  %18 = load i8, ptr %17, align 1, !dbg !504
  %19 = or i8 %18, %15, !dbg !505
    #dbg_value(i8 %19, !492, !DIExpression(), !493)
  %20 = zext i8 %19 to i32, !dbg !506
  %21 = zext i8 %12 to i32, !dbg !507
  %22 = xor i32 %21, -1, !dbg !508
  %23 = and i32 %20, %22, !dbg !509
  %24 = lshr i32 %23, %4, !dbg !510
  %25 = and i32 %24, 1, !dbg !510
  ret i32 %25, !dbg !511
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateLockOn(ptr noundef %0) local_unnamed_addr #4 !dbg !512 {
    #dbg_value(ptr %0, !516, !DIExpression(), !519)
    #dbg_value(ptr %0, !428, !DIExpression(), !520)
    #dbg_value(i32 147, !429, !DIExpression(), !520)
    #dbg_value(i32 18, !430, !DIExpression(), !520)
    #dbg_value(!DIArgList(i32 1, i32 3), !431, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !520)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4229, !dbg !523
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4247, !dbg !524
  %4 = load i8, ptr %3, align 1, !dbg !524
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4269, !dbg !525
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4287, !dbg !526
  %7 = load i8, ptr %6, align 1, !dbg !526
  %8 = or i8 %7, %4, !dbg !527
    #dbg_value(i8 %8, !432, !DIExpression(), !520)
  %9 = and i8 %8, 8, !dbg !528
  %10 = icmp eq i8 %9, 0, !dbg !528
  br i1 %10, label %31, label %11, !dbg !529

11:                                               ; preds = %1
    #dbg_value(ptr %0, !273, !DIExpression(), !530)
    #dbg_value(i32 5, !274, !DIExpression(), !530)
    #dbg_value(i32 0, !275, !DIExpression(), !530)
    #dbg_value(i32 32, !276, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !530)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !533
  %13 = load i8, ptr %12, align 4, !dbg !533
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4394, !dbg !534
  %15 = load i8, ptr %14, align 2, !dbg !534
  %16 = icmp ult i8 %13, %15, !dbg !535
  br i1 %16, label %19, label %17, !dbg !536

17:                                               ; preds = %11
  %18 = load i8, ptr %2, align 1, !dbg !537
  br label %26, !dbg !536

19:                                               ; preds = %11
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !538
  %21 = load i8, ptr %20, align 1, !dbg !539
  %22 = and i8 %21, -33, !dbg !540
  %23 = load i8, ptr %2, align 1, !dbg !541
  %24 = and i8 %23, 32, !dbg !542
  %25 = or disjoint i8 %24, %22, !dbg !542
  store i8 %25, ptr %20, align 1, !dbg !543
  br label %26, !dbg !544

26:                                               ; preds = %17, %19
  %27 = phi i8 [ %18, %17 ], [ %23, %19 ], !dbg !537
    #dbg_value(i32 32, !276, !DIExpression(), !530)
  %28 = and i8 %27, -33, !dbg !545
  store i8 %28, ptr %2, align 1, !dbg !546
  %29 = load i8, ptr %5, align 1, !dbg !547
  %30 = and i8 %29, -33, !dbg !548
  store i8 %30, ptr %5, align 1, !dbg !549
  store i8 %13, ptr %14, align 1, !dbg !550
  br label %31, !dbg !551

31:                                               ; preds = %26, %1
    #dbg_value(ptr %0, !428, !DIExpression(), !552)
    #dbg_value(i32 178, !429, !DIExpression(), !552)
    #dbg_value(i32 22, !430, !DIExpression(), !552)
    #dbg_value(!DIArgList(i32 1, i32 2), !431, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !552)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4251, !dbg !555
  %33 = load i8, ptr %32, align 1, !dbg !555
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4291, !dbg !556
  %35 = load i8, ptr %34, align 1, !dbg !556
  %36 = or i8 %35, %33, !dbg !557
    #dbg_value(i8 %36, !432, !DIExpression(), !552)
  %37 = and i8 %36, 4, !dbg !558
  %38 = icmp ne i8 %37, 0, !dbg !558
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 4228
  %40 = load i8, ptr %39, align 4, !dbg !559
  br i1 %38, label %41, label %59, !dbg !560

41:                                               ; preds = %31
    #dbg_value(ptr %0, !273, !DIExpression(), !561)
    #dbg_value(i32 5, !274, !DIExpression(), !561)
    #dbg_value(i32 0, !275, !DIExpression(), !561)
    #dbg_value(i32 32, !276, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !561)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 4394, !dbg !564
  %43 = load i8, ptr %42, align 1, !dbg !564
  %44 = icmp ult i8 %40, %43, !dbg !565
  br i1 %44, label %47, label %45, !dbg !566

45:                                               ; preds = %41
  %46 = load i8, ptr %2, align 1, !dbg !567
  br label %54, !dbg !566

47:                                               ; preds = %41
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !568
  %49 = load i8, ptr %48, align 1, !dbg !569
  %50 = and i8 %49, -33, !dbg !570
  %51 = load i8, ptr %2, align 1, !dbg !571
  %52 = and i8 %51, 32, !dbg !572
  %53 = or disjoint i8 %52, %50, !dbg !572
  store i8 %53, ptr %48, align 1, !dbg !573
  br label %54, !dbg !574

54:                                               ; preds = %45, %47
  %55 = phi i8 [ %46, %45 ], [ %51, %47 ], !dbg !567
    #dbg_value(i32 32, !276, !DIExpression(), !561)
  %56 = and i8 %55, -33, !dbg !575
  store i8 %56, ptr %2, align 1, !dbg !576
  %57 = load i8, ptr %5, align 1, !dbg !577
  %58 = and i8 %57, -33, !dbg !578
  store i8 %58, ptr %5, align 1, !dbg !579
  store i8 %40, ptr %42, align 1, !dbg !580
  br label %59, !dbg !581

59:                                               ; preds = %31, %54
    #dbg_value(ptr %0, !273, !DIExpression(), !582)
    #dbg_value(i32 19, !274, !DIExpression(), !582)
    #dbg_value(i32 2, !275, !DIExpression(), !582)
    #dbg_value(i32 8, !276, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !582)
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !584
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 4408, !dbg !585
  %62 = load i8, ptr %61, align 1, !dbg !585
  %63 = icmp ult i8 %40, %62, !dbg !586
  br i1 %63, label %67, label %64, !dbg !587

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 4231
  %66 = load i8, ptr %65, align 1, !dbg !588
  br label %75, !dbg !587

67:                                               ; preds = %59
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 4311, !dbg !589
  %69 = load i8, ptr %68, align 1, !dbg !590
  %70 = and i8 %69, -9, !dbg !591
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 4231, !dbg !592
  %72 = load i8, ptr %71, align 1, !dbg !592
  %73 = and i8 %72, 8, !dbg !593
  %74 = or disjoint i8 %73, %70, !dbg !593
  store i8 %74, ptr %68, align 1, !dbg !594
  br label %75, !dbg !595

75:                                               ; preds = %64, %67
  %76 = phi i8 [ %66, %64 ], [ %72, %67 ], !dbg !588
    #dbg_value(i32 8, !276, !DIExpression(), !582)
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 4231, !dbg !596
  %78 = and i8 %76, -9, !dbg !597
  store i8 %78, ptr %77, align 1, !dbg !598
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 4271, !dbg !599
  %80 = load i8, ptr %79, align 1, !dbg !600
  %81 = and i8 %80, -9, !dbg !601
  store i8 %81, ptr %79, align 1, !dbg !602
  store i8 %40, ptr %61, align 1, !dbg !603
    #dbg_value(ptr %0, !428, !DIExpression(), !604)
    #dbg_value(i32 27, !429, !DIExpression(), !604)
    #dbg_value(i32 3, !430, !DIExpression(), !604)
    #dbg_value(!DIArgList(i32 1, i32 3), !431, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !604)
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 4232, !dbg !607
  %83 = load i8, ptr %82, align 1, !dbg !607
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 4272, !dbg !608
  %85 = load i8, ptr %84, align 1, !dbg !608
    #dbg_value(i8 poison, !432, !DIExpression(), !604)
  %86 = or i8 %83, %85, !dbg !609
  %87 = or i8 %86, %8, !dbg !609
  %88 = and i8 %87, 8, !dbg !609
  %89 = icmp eq i8 %88, 0, !dbg !609
  br i1 %89, label %90, label %130, !dbg !609

90:                                               ; preds = %75
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !610
  %92 = load i32, ptr %91, align 8, !dbg !610
  %93 = icmp sgt i32 %92, 2, !dbg !611
  %94 = or i1 %93, %38, !dbg !612
  br i1 %94, label %130, label %95, !dbg !612

95:                                               ; preds = %90
  %96 = tail call float @BtlChar_GetSpacing(ptr noundef nonnull %0, i32 noundef 0) #7, !dbg !613
    #dbg_value(float %96, !517, !DIExpression(), !519)
  %97 = tail call float @BtlOpp_GetDistance(ptr noundef nonnull %0) #7, !dbg !615
  %98 = fcmp olt float %97, %96, !dbg !617
  br i1 %98, label %99, label %130, !dbg !618

99:                                               ; preds = %95
    #dbg_value(ptr %0, !240, !DIExpression(), !619)
    #dbg_value(i32 19, !241, !DIExpression(), !619)
    #dbg_value(i32 2, !242, !DIExpression(), !619)
    #dbg_value(i32 8, !243, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !619)
  %100 = load i8, ptr %60, align 4, !dbg !622
  %101 = load i8, ptr %61, align 4, !dbg !623
  %102 = icmp ult i8 %100, %101, !dbg !624
  br i1 %102, label %105, label %103, !dbg !625

103:                                              ; preds = %99
  %104 = load i8, ptr %77, align 1, !dbg !626
  br label %112, !dbg !625

105:                                              ; preds = %99
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 4311, !dbg !627
  %107 = load i8, ptr %106, align 1, !dbg !628
  %108 = and i8 %107, -9, !dbg !629
  %109 = load i8, ptr %77, align 1, !dbg !630
  %110 = and i8 %109, 8, !dbg !631
  %111 = or disjoint i8 %110, %108, !dbg !631
  store i8 %111, ptr %106, align 1, !dbg !632
  br label %112, !dbg !633

112:                                              ; preds = %103, %105
  %113 = phi i8 [ %104, %103 ], [ %109, %105 ], !dbg !626
    #dbg_value(i32 8, !243, !DIExpression(), !619)
  %114 = or i8 %113, 8, !dbg !634
  store i8 %114, ptr %77, align 1, !dbg !635
  store i8 %100, ptr %61, align 1, !dbg !636
    #dbg_value(ptr %0, !240, !DIExpression(), !637)
    #dbg_value(i32 5, !241, !DIExpression(), !637)
    #dbg_value(i32 0, !242, !DIExpression(), !637)
    #dbg_value(i32 32, !243, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !637)
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 4394, !dbg !639
  %116 = load i8, ptr %115, align 1, !dbg !639
  %117 = icmp ult i8 %100, %116, !dbg !640
  br i1 %117, label %120, label %118, !dbg !641

118:                                              ; preds = %112
  %119 = load i8, ptr %2, align 1, !dbg !642
  br label %127, !dbg !641

120:                                              ; preds = %112
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 4309, !dbg !643
  %122 = load i8, ptr %121, align 1, !dbg !644
  %123 = and i8 %122, -33, !dbg !645
  %124 = load i8, ptr %2, align 1, !dbg !646
  %125 = and i8 %124, 32, !dbg !647
  %126 = or disjoint i8 %125, %123, !dbg !647
  store i8 %126, ptr %121, align 1, !dbg !648
  br label %127, !dbg !649

127:                                              ; preds = %118, %120
  %128 = phi i8 [ %119, %118 ], [ %124, %120 ], !dbg !642
    #dbg_value(i32 32, !243, !DIExpression(), !637)
  %129 = or i8 %128, 32, !dbg !650
  store i8 %129, ptr %2, align 1, !dbg !651
  store i8 %100, ptr %115, align 1, !dbg !652
  br label %130, !dbg !653

130:                                              ; preds = %90, %75, %95, %127
  ret void, !dbg !654
}

; Function Attrs: noimplicitfloat
declare !dbg !655 dso_local float @BtlChar_GetSpacing(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !658 dso_local float @BtlOpp_GetDistance(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_UpdateSightFlag() local_unnamed_addr #4 !dbg !661 {
  %1 = alloca [32 x i8], align 16, !DIAssignID !685
    #dbg_assign(i1 poison, !665, !DIExpression(), !685, ptr %1, !DIExpression(), !686)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !687
    #dbg_assign(i1 poison, !669, !DIExpression(), !687, ptr %2, !DIExpression(), !686)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !688
    #dbg_assign(i1 poison, !670, !DIExpression(), !688, ptr %3, !DIExpression(), !686)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !689
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !690
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !691
  %4 = tail call ptr @BtlChar_Get(i32 noundef 0) #7, !dbg !692
    #dbg_value(ptr addrspace(271) poison, !671, !DIExpression(), !686)
  %5 = tail call ptr @BtlChar_Get(i32 noundef 1) #7, !dbg !693
    #dbg_value(ptr addrspace(271) poison, !673, !DIExpression(), !686)
  %6 = tail call i32 @BtlChar_GetCount() #7, !dbg !694
  %7 = icmp sgt i32 %6, 2, !dbg !695
  br i1 %7, label %8, label %69, !dbg !696

8:                                                ; preds = %0
    #dbg_value(i32 0, !674, !DIExpression(), !697)
  %9 = tail call i32 @BtlChar_GetCount() #7, !dbg !698
  %10 = icmp sgt i32 %9, 0, !dbg !699
  br i1 %10, label %11, label %155, !dbg !700

11:                                               ; preds = %8, %64
  %12 = phi i64 [ %65, %64 ], [ 0, %8 ]
    #dbg_value(i64 %12, !674, !DIExpression(), !697)
  %13 = trunc nuw nsw i64 %12 to i32, !dbg !701
  %14 = call ptr @BtlChar_Get(i32 noundef %13) #7, !dbg !701
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !702
    #dbg_value(ptr addrspace(271) %15, !678, !DIExpression(), !703)
    #dbg_value(ptr %14, !273, !DIExpression(), !704)
    #dbg_value(i32 186, !274, !DIExpression(), !704)
    #dbg_value(i32 23, !275, !DIExpression(), !704)
    #dbg_value(i32 4, !276, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !704)
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 4228, !dbg !706
  %17 = load i8, ptr %16, align 4, !dbg !706
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 4575, !dbg !707
  %19 = load i8, ptr %18, align 1, !dbg !707
  %20 = icmp ult i8 %17, %19, !dbg !708
  br i1 %20, label %24, label %21, !dbg !709

21:                                               ; preds = %11
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 4252
  %23 = load i8, ptr %22, align 1, !dbg !710
  br label %32, !dbg !709

24:                                               ; preds = %11
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 4332, !dbg !711
  %26 = load i8, ptr %25, align 1, !dbg !712
  %27 = and i8 %26, -5, !dbg !713
  %28 = getelementptr inbounds nuw i8, ptr %14, i64 4252, !dbg !714
  %29 = load i8, ptr %28, align 1, !dbg !714
  %30 = and i8 %29, 4, !dbg !715
  %31 = or disjoint i8 %30, %27, !dbg !715
  store i8 %31, ptr %25, align 1, !dbg !716
  br label %32, !dbg !717

32:                                               ; preds = %21, %24
  %33 = phi i8 [ %23, %21 ], [ %29, %24 ], !dbg !710
    #dbg_value(i32 4, !276, !DIExpression(), !704)
  %34 = getelementptr inbounds nuw i8, ptr %14, i64 4252, !dbg !718
  %35 = and i8 %33, -5, !dbg !719
  store i8 %35, ptr %34, align 1, !dbg !720
  %36 = getelementptr inbounds nuw i8, ptr %14, i64 4292, !dbg !721
  %37 = load i8, ptr %36, align 1, !dbg !722
  %38 = and i8 %37, -5, !dbg !723
  store i8 %38, ptr %36, align 1, !dbg !724
  store i8 %17, ptr %18, align 1, !dbg !725
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !726
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !726
  call void @BtlCharApi_GetNodePos(i32 noundef %40, i32 noundef 47, ptr noundef nonnull %2) #7, !dbg !727
    #dbg_value(ptr %3, !681, !DIExpression(), !728)
  %41 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %12, !dbg !729
  %42 = load i32, ptr %41, align 4, !dbg !729
  %43 = call ptr @BtlChar_Get(i32 noundef %42) #7, !dbg !730
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 12, !dbg !731
  %45 = load i32, ptr %44, align 4, !dbg !732
    #dbg_value(i32 %45, !684, !DIExpression(), !728)
  call void @BtlCharApi_GetNodePos(i32 noundef %45, i32 noundef 47, ptr noundef nonnull %3) #7, !dbg !733
  call void @ColSeg_Set(ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !734
  %46 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %1) #7, !dbg !735
  %47 = icmp eq i32 %46, 0, !dbg !737
  br i1 %47, label %64, label %48, !dbg !738

48:                                               ; preds = %32
    #dbg_value(ptr %14, !240, !DIExpression(), !739)
    #dbg_value(i32 186, !241, !DIExpression(), !739)
    #dbg_value(i32 23, !242, !DIExpression(), !739)
    #dbg_value(i32 4, !243, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !739)
  %49 = load i8, ptr %16, align 4, !dbg !742
  %50 = load i8, ptr %18, align 1, !dbg !743
  %51 = icmp ult i8 %49, %50, !dbg !744
  br i1 %51, label %54, label %52, !dbg !745

52:                                               ; preds = %48
  %53 = load i8, ptr %34, align 1, !dbg !746
  br label %61, !dbg !745

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr %14, i64 4332, !dbg !747
  %56 = load i8, ptr %55, align 1, !dbg !748
  %57 = and i8 %56, -5, !dbg !749
  %58 = load i8, ptr %34, align 1, !dbg !750
  %59 = and i8 %58, 4, !dbg !751
  %60 = or disjoint i8 %59, %57, !dbg !751
  store i8 %60, ptr %55, align 1, !dbg !752
  br label %61, !dbg !753

61:                                               ; preds = %52, %54
  %62 = phi i8 [ %53, %52 ], [ %58, %54 ], !dbg !746
    #dbg_value(i32 4, !243, !DIExpression(), !739)
  %63 = or i8 %62, 4, !dbg !754
  store i8 %63, ptr %34, align 1, !dbg !755
  store i8 %49, ptr %18, align 1, !dbg !756
  br label %64, !dbg !757

64:                                               ; preds = %61, %32
  %65 = add nuw nsw i64 %12, 1, !dbg !758
    #dbg_value(i64 %65, !674, !DIExpression(), !697)
  %66 = call i32 @BtlChar_GetCount() #7, !dbg !698
  %67 = sext i32 %66 to i64, !dbg !759
  %68 = icmp slt i64 %65, %67, !dbg !759
  br i1 %68, label %11, label %155, !dbg !760, !llvm.loop !761

69:                                               ; preds = %0
  %70 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !764
    #dbg_value(ptr addrspace(271) %70, !673, !DIExpression(), !686)
  %71 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !765
    #dbg_value(ptr addrspace(271) %71, !671, !DIExpression(), !686)
    #dbg_value(ptr %4, !273, !DIExpression(), !766)
    #dbg_value(i32 186, !274, !DIExpression(), !766)
    #dbg_value(i32 23, !275, !DIExpression(), !766)
    #dbg_value(i32 4, !276, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !766)
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 4228, !dbg !768
  %73 = load i8, ptr %72, align 4, !dbg !768
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 4575, !dbg !769
  %75 = load i8, ptr %74, align 1, !dbg !769
  %76 = icmp ult i8 %73, %75, !dbg !770
  br i1 %76, label %80, label %77, !dbg !771

77:                                               ; preds = %69
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 4252
  %79 = load i8, ptr %78, align 1, !dbg !772
  br label %88, !dbg !771

80:                                               ; preds = %69
  %81 = getelementptr inbounds nuw i8, ptr %4, i64 4332, !dbg !773
  %82 = load i8, ptr %81, align 1, !dbg !774
  %83 = and i8 %82, -5, !dbg !775
  %84 = getelementptr inbounds nuw i8, ptr %4, i64 4252, !dbg !776
  %85 = load i8, ptr %84, align 1, !dbg !776
  %86 = and i8 %85, 4, !dbg !777
  %87 = or disjoint i8 %86, %83, !dbg !777
  store i8 %87, ptr %81, align 1, !dbg !778
  br label %88, !dbg !779

88:                                               ; preds = %77, %80
  %89 = phi i8 [ %79, %77 ], [ %85, %80 ], !dbg !772
    #dbg_value(i32 4, !276, !DIExpression(), !766)
  %90 = getelementptr inbounds nuw i8, ptr %4, i64 4252, !dbg !780
  %91 = and i8 %89, -5, !dbg !781
  store i8 %91, ptr %90, align 1, !dbg !782
  %92 = getelementptr inbounds nuw i8, ptr %4, i64 4292, !dbg !783
  %93 = load i8, ptr %92, align 1, !dbg !784
  %94 = and i8 %93, -5, !dbg !785
  store i8 %94, ptr %92, align 1, !dbg !786
  store i8 %73, ptr %74, align 1, !dbg !787
    #dbg_value(ptr %5, !273, !DIExpression(), !788)
    #dbg_value(i32 186, !274, !DIExpression(), !788)
    #dbg_value(i32 23, !275, !DIExpression(), !788)
    #dbg_value(i32 4, !276, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !788)
  %95 = getelementptr inbounds nuw i8, ptr %5, i64 4228, !dbg !790
  %96 = load i8, ptr %95, align 4, !dbg !790
  %97 = getelementptr inbounds nuw i8, ptr %5, i64 4575, !dbg !791
  %98 = load i8, ptr %97, align 1, !dbg !791
  %99 = icmp ult i8 %96, %98, !dbg !792
  br i1 %99, label %103, label %100, !dbg !793

100:                                              ; preds = %88
  %101 = getelementptr inbounds nuw i8, ptr %5, i64 4252
  %102 = load i8, ptr %101, align 1, !dbg !794
  br label %111, !dbg !793

103:                                              ; preds = %88
  %104 = getelementptr inbounds nuw i8, ptr %5, i64 4332, !dbg !795
  %105 = load i8, ptr %104, align 1, !dbg !796
  %106 = and i8 %105, -5, !dbg !797
  %107 = getelementptr inbounds nuw i8, ptr %5, i64 4252, !dbg !798
  %108 = load i8, ptr %107, align 1, !dbg !798
  %109 = and i8 %108, 4, !dbg !799
  %110 = or disjoint i8 %109, %106, !dbg !799
  store i8 %110, ptr %104, align 1, !dbg !800
  br label %111, !dbg !801

111:                                              ; preds = %100, %103
  %112 = phi i8 [ %102, %100 ], [ %108, %103 ], !dbg !794
    #dbg_value(i32 4, !276, !DIExpression(), !788)
  %113 = getelementptr inbounds nuw i8, ptr %5, i64 4252, !dbg !802
  %114 = and i8 %112, -5, !dbg !803
  store i8 %114, ptr %113, align 1, !dbg !804
  %115 = getelementptr inbounds nuw i8, ptr %5, i64 4292, !dbg !805
  %116 = load i8, ptr %115, align 1, !dbg !806
  %117 = and i8 %116, -5, !dbg !807
  store i8 %117, ptr %115, align 1, !dbg !808
  store i8 %96, ptr %97, align 1, !dbg !809
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 12, !dbg !810
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !810
  call void @BtlCharApi_GetNodePos(i32 noundef %119, i32 noundef 47, ptr noundef nonnull %2) #7, !dbg !811
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 12, !dbg !812
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !812
  call void @BtlCharApi_GetNodePos(i32 noundef %121, i32 noundef 47, ptr noundef nonnull %3) #7, !dbg !813
  call void @ColSeg_Set(ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !814
  %122 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %1) #7, !dbg !815
  %123 = icmp eq i32 %122, 0, !dbg !817
  br i1 %123, label %155, label %124, !dbg !818

124:                                              ; preds = %111
    #dbg_value(ptr %4, !240, !DIExpression(), !819)
    #dbg_value(i32 186, !241, !DIExpression(), !819)
    #dbg_value(i32 23, !242, !DIExpression(), !819)
    #dbg_value(i32 4, !243, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !819)
  %125 = load i8, ptr %72, align 4, !dbg !822
  %126 = load i8, ptr %74, align 1, !dbg !823
  %127 = icmp ult i8 %125, %126, !dbg !824
  br i1 %127, label %130, label %128, !dbg !825

128:                                              ; preds = %124
  %129 = load i8, ptr %90, align 1, !dbg !826
  br label %137, !dbg !825

130:                                              ; preds = %124
  %131 = getelementptr inbounds nuw i8, ptr %4, i64 4332, !dbg !827
  %132 = load i8, ptr %131, align 1, !dbg !828
  %133 = and i8 %132, -5, !dbg !829
  %134 = load i8, ptr %90, align 1, !dbg !830
  %135 = and i8 %134, 4, !dbg !831
  %136 = or disjoint i8 %135, %133, !dbg !831
  store i8 %136, ptr %131, align 1, !dbg !832
  br label %137, !dbg !833

137:                                              ; preds = %128, %130
  %138 = phi i8 [ %129, %128 ], [ %134, %130 ], !dbg !826
    #dbg_value(i32 4, !243, !DIExpression(), !819)
  %139 = or i8 %138, 4, !dbg !834
  store i8 %139, ptr %90, align 1, !dbg !835
  store i8 %125, ptr %74, align 1, !dbg !836
    #dbg_value(ptr %5, !240, !DIExpression(), !837)
    #dbg_value(i32 186, !241, !DIExpression(), !837)
    #dbg_value(i32 23, !242, !DIExpression(), !837)
    #dbg_value(i32 4, !243, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !837)
  %140 = load i8, ptr %95, align 4, !dbg !839
  %141 = load i8, ptr %97, align 1, !dbg !840
  %142 = icmp ult i8 %140, %141, !dbg !841
  br i1 %142, label %145, label %143, !dbg !842

143:                                              ; preds = %137
  %144 = load i8, ptr %113, align 1, !dbg !843
  br label %152, !dbg !842

145:                                              ; preds = %137
  %146 = getelementptr inbounds nuw i8, ptr %5, i64 4332, !dbg !844
  %147 = load i8, ptr %146, align 1, !dbg !845
  %148 = and i8 %147, -5, !dbg !846
  %149 = load i8, ptr %113, align 1, !dbg !847
  %150 = and i8 %149, 4, !dbg !848
  %151 = or disjoint i8 %150, %148, !dbg !848
  store i8 %151, ptr %146, align 1, !dbg !849
  br label %152, !dbg !850

152:                                              ; preds = %143, %145
  %153 = phi i8 [ %144, %143 ], [ %149, %145 ], !dbg !843
    #dbg_value(i32 4, !243, !DIExpression(), !837)
  %154 = or i8 %153, 4, !dbg !851
  store i8 %154, ptr %113, align 1, !dbg !852
  store i8 %140, ptr %97, align 1, !dbg !853
  br label %155, !dbg !854

155:                                              ; preds = %64, %8, %111, %152
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !855
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !855
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !855
  ret void, !dbg !856
}

; Function Attrs: noimplicitfloat
declare !dbg !857 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !860 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !863 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !866 dso_local void @ColSeg_Set(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !870 dso_local i32 @StgCol_TraceSegment(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_SetOnceBit(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !873 {
    #dbg_value(ptr %0, !877, !DIExpression(), !879)
    #dbg_value(i32 %1, !878, !DIExpression(), !879)
  %3 = and i32 %1, 7, !dbg !880
  %4 = shl nuw nsw i32 1, %3, !dbg !881
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 5440, !dbg !882
  %6 = ashr i32 %1, 3, !dbg !883
  %7 = sext i32 %6 to i64, !dbg !884
  %8 = getelementptr inbounds i8, ptr %5, i64 %7, !dbg !884
  %9 = load i8, ptr %8, align 1, !dbg !885
  %10 = trunc nuw i32 %4 to i8, !dbg !886
  %11 = or i8 %9, %10, !dbg !886
  store i8 %11, ptr %8, align 1, !dbg !887
  ret void, !dbg !888
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_TestOnceBit(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !889 {
    #dbg_value(ptr %0, !893, !DIExpression(), !896)
    #dbg_value(i32 %1, !894, !DIExpression(), !896)
  %3 = and i32 %1, 7, !dbg !897
    #dbg_value(!DIArgList(i32 1, i32 %3), !895, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !896)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5440, !dbg !898
  %5 = ashr i32 %1, 3, !dbg !899
  %6 = sext i32 %5 to i64, !dbg !900
  %7 = getelementptr inbounds i8, ptr %4, i64 %6, !dbg !900
  %8 = load i8, ptr %7, align 1, !dbg !900
  %9 = zext i8 %8 to i32, !dbg !900
  %10 = lshr i32 %9, %3, !dbg !901
  %11 = and i32 %10, 1, !dbg !901
  ret i32 %11, !dbg !902
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_SetFrameBits(ptr noundef captures(none) %0, i64 noundef %1) local_unnamed_addr #3 !dbg !903 {
    #dbg_value(ptr %0, !907, !DIExpression(), !909)
    #dbg_value(i64 %1, !908, !DIExpression(), !909)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 5432, !dbg !910
  %4 = load i64, ptr %3, align 8, !dbg !911
  %5 = or i64 %4, %1, !dbg !912
  store i64 %5, ptr %3, align 8, !dbg !913
  ret void, !dbg !914
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_RaiseFirstClash(ptr noundef captures(none) %0) local_unnamed_addr #4 !dbg !915 {
    #dbg_value(ptr %0, !917, !DIExpression(), !930)
    #dbg_value(i32 0, !918, !DIExpression(), !931)
  %2 = tail call i32 @BtlChar_GetCount() #7, !dbg !932
  %3 = icmp sgt i32 %2, 0, !dbg !933
  br i1 %3, label %8, label %15, !dbg !934

4:                                                ; preds = %8
  %5 = add nuw nsw i32 %9, 1, !dbg !935
    #dbg_value(i32 %5, !918, !DIExpression(), !931)
  %6 = tail call i32 @BtlChar_GetCount() #7, !dbg !932
  %7 = icmp slt i32 %5, %6, !dbg !936
  br i1 %7, label %8, label %15, !dbg !937, !llvm.loop !938

8:                                                ; preds = %1, %4
  %9 = phi i32 [ %5, %4 ], [ 0, %1 ]
    #dbg_value(i32 %9, !918, !DIExpression(), !931)
  %10 = tail call ptr @BtlChar_Get(i32 noundef %9) #7, !dbg !941
    #dbg_value(ptr %10, !920, !DIExpression(), !942)
    #dbg_value(ptr %10, !893, !DIExpression(), !943)
    #dbg_value(i32 0, !894, !DIExpression(), !943)
    #dbg_value(!DIArgList(i32 1, i32 0), !895, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !943)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 5440, !dbg !945
  %12 = load i8, ptr %11, align 1, !dbg !946
  %13 = and i8 %12, 1, !dbg !947
  %14 = icmp eq i8 %13, 0, !dbg !948
    #dbg_value(i32 %9, !918, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !931)
  br i1 %14, label %4, label %53, !dbg !949

15:                                               ; preds = %4, %1
  %16 = tail call ptr @BtlChar_Get(i32 noundef 0) #7, !dbg !950
    #dbg_value(ptr %16, !925, !DIExpression(), !951)
    #dbg_value(ptr %16, !893, !DIExpression(), !952)
    #dbg_value(i32 0, !894, !DIExpression(), !952)
    #dbg_value(!DIArgList(i32 1, i32 0), !895, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !952)
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 5440, !dbg !954
  %18 = load i8, ptr %17, align 1, !dbg !955
  %19 = and i8 %18, 1, !dbg !956
  %20 = icmp eq i8 %19, 0, !dbg !957
  br i1 %20, label %21, label %53, !dbg !958

21:                                               ; preds = %15
  %22 = tail call ptr @BtlChar_Get(i32 noundef 1) #7, !dbg !959
    #dbg_value(ptr %22, !928, !DIExpression(), !960)
    #dbg_value(ptr %22, !893, !DIExpression(), !961)
    #dbg_value(i32 0, !894, !DIExpression(), !961)
    #dbg_value(!DIArgList(i32 1, i32 0), !895, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !961)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 5440, !dbg !963
  %24 = load i8, ptr %23, align 1, !dbg !964
  %25 = and i8 %24, 1, !dbg !965
  %26 = icmp eq i8 %25, 0, !dbg !966
  br i1 %26, label %27, label %53, !dbg !967

27:                                               ; preds = %21
    #dbg_value(ptr %0, !877, !DIExpression(), !968)
    #dbg_value(i32 0, !878, !DIExpression(), !968)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 5440, !dbg !971
  %29 = load i8, ptr %28, align 1, !dbg !972
  %30 = or i8 %29, 1, !dbg !973
  store i8 %30, ptr %28, align 1, !dbg !974
    #dbg_value(ptr %0, !391, !DIExpression(), !975)
    #dbg_value(i32 227, !392, !DIExpression(), !975)
    #dbg_value(i32 28, !393, !DIExpression(), !975)
    #dbg_value(i32 8, !394, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !975)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4228, !dbg !977
  %32 = load i8, ptr %31, align 4, !dbg !977
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4616, !dbg !978
  %34 = load i8, ptr %33, align 4, !dbg !978
  %35 = icmp ult i8 %32, %34, !dbg !979
  br i1 %35, label %39, label %36, !dbg !980

36:                                               ; preds = %27
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 4297
  %38 = load i8, ptr %37, align 1, !dbg !981
  br label %48, !dbg !980

39:                                               ; preds = %27
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 4377, !dbg !982
  %41 = load i8, ptr %40, align 1, !dbg !983
  %42 = and i8 %41, -9, !dbg !984
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4297, !dbg !985
  %44 = load i8, ptr %43, align 1, !dbg !985
  %45 = and i8 %44, 8, !dbg !986
  %46 = or disjoint i8 %45, %42, !dbg !986
  store i8 %46, ptr %40, align 1, !dbg !987
  %47 = and i8 %44, -9, !dbg !988
  br label %48, !dbg !989

48:                                               ; preds = %36, %39
  %49 = phi i8 [ %38, %36 ], [ %47, %39 ], !dbg !981
    #dbg_value(i32 8, !394, !DIExpression(), !975)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 4297, !dbg !990
  %51 = or i8 %49, 8, !dbg !991
  store i8 %51, ptr %50, align 1, !dbg !992
  store i8 %32, ptr %33, align 1, !dbg !993
  %52 = load i32, ptr %0, align 8, !dbg !994
  tail call void @BtlEvent_Raise(i32 noundef %52, i32 noundef 60) #7, !dbg !995
  br label %53, !dbg !996

53:                                               ; preds = %8, %48, %21, %15
  ret void, !dbg !997
}

; Function Attrs: noimplicitfloat
declare !dbg !998 dso_local void @BtlEvent_Raise(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #6

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_char_flag.c", directory: "/src")
!2 = !{i32 7, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 2}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{i32 1, !"MaxTLSAlign", i32 65536}
!8 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!9 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!10 = distinct !DISubprogram(name: "BtlChar_PromoteFlags", scope: !11, file: !11, line: 16, type: !12, scopeLine: 16, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !109, keyInstructions: true)
!11 = !DIFile(filename: "src/battle/btl_char_flag.c", directory: "/src")
!12 = !DISubroutineType(types: !13)
!13 = !{null, !14, !28}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagChr", file: !16, line: 160, baseType: !17)
!16 = !DIFile(filename: "include/battle/btl_char_flag.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagChr", file: !16, line: 129, size: 45056, elements: !18)
!18 = !{!19, !23, !24, !25, !26, !32, !33, !37, !38, !39, !43, !44, !48, !49, !50, !54, !55, !59, !60, !64, !65, !69, !70, !71, !72, !76, !80, !91, !95, !105}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !17, file: !16, line: 130, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !21, line: 17, baseType: !22)
!21 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!22 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !17, file: !16, line: 131, baseType: !20, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !17, file: !16, line: 132, baseType: !20, size: 32, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !17, file: !16, line: 133, baseType: !20, size: 32, offset: 96)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !17, file: !16, line: 134, baseType: !27, size: 18944, offset: 128)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 18944, elements: !30)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !21, line: 14, baseType: !29)
!29 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!30 = !{!31}
!31 = !DISubrange(count: 2368)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "prevAction", scope: !17, file: !16, line: 135, baseType: !20, size: 32, offset: 19072)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "unk954", scope: !17, file: !16, line: 136, baseType: !34, size: 128, offset: 19104)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 128, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 16)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk964", scope: !17, file: !16, line: 137, baseType: !20, size: 32, offset: 19232)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !17, file: !16, line: 138, baseType: !20, size: 32, offset: 19264)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unk96C", scope: !17, file: !16, line: 139, baseType: !40, size: 8416, offset: 19296)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 8416, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 1052)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "unkD88", scope: !17, file: !16, line: 140, baseType: !20, size: 32, offset: 27712)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8C", scope: !17, file: !16, line: 141, baseType: !45, size: 1536, offset: 27744)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 1536, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 192)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountA", scope: !17, file: !16, line: 142, baseType: !20, size: 32, offset: 29280)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountB", scope: !17, file: !16, line: 143, baseType: !20, size: 32, offset: 29312)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unkE54", scope: !17, file: !16, line: 144, baseType: !51, size: 32, offset: 29344)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 32, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 4)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unkE58", scope: !17, file: !16, line: 145, baseType: !20, size: 32, offset: 29376)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unkE5C", scope: !17, file: !16, line: 146, baseType: !56, size: 2720, offset: 29408)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 2720, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 340)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !17, file: !16, line: 147, baseType: !20, size: 32, offset: 32128)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !17, file: !16, line: 148, baseType: !61, size: 1664, offset: 32160)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 1664, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 208)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !17, file: !16, line: 149, baseType: !28, size: 8, offset: 33824)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !17, file: !16, line: 150, baseType: !66, size: 320, offset: 33832)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 320, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 40)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !17, file: !16, line: 151, baseType: !66, size: 320, offset: 34152)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "prevHeld", scope: !17, file: !16, line: 152, baseType: !66, size: 320, offset: 34472)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "prevPulse", scope: !17, file: !16, line: 153, baseType: !66, size: 320, offset: 34792)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !17, file: !16, line: 154, baseType: !73, size: 2536, offset: 35112)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 2536, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 317)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk1262", scope: !17, file: !16, line: 155, baseType: !77, size: 5808, offset: 37648)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 5808, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 726)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !17, file: !16, line: 156, baseType: !81, size: 128, offset: 43456)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagBits", file: !16, line: 113, baseType: !82)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagBits", file: !16, line: 110, size: 128, elements: !83)
!83 = !{!84, !87}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !82, file: !16, line: 111, baseType: !85, size: 64)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !21, line: 20, baseType: !86)
!86 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "once", scope: !82, file: !16, line: 112, baseType: !88, size: 64, offset: 64)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 64, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 8)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk1548", scope: !17, file: !16, line: 157, baseType: !92, size: 704, offset: 43584)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 704, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 88)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unk15A0", scope: !17, file: !16, line: 158, baseType: !96, size: 128, offset: 44288)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !97, line: 13, baseType: !98)
!97 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!98 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !97, line: 8, size: 128, elements: !99)
!99 = !{!100, !102, !103, !104}
!100 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !98, file: !97, line: 9, baseType: !101, size: 32)
!101 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !98, file: !97, line: 10, baseType: !101, size: 32, offset: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !98, file: !97, line: 11, baseType: !101, size: 32, offset: 64)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !98, file: !97, line: 12, baseType: !101, size: 32, offset: 96)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unk15B0", scope: !17, file: !16, line: 159, baseType: !106, size: 640, offset: 44416)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 640, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 80)
!109 = !{!110, !111, !112, !113, !118}
!110 = !DILocalVariable(name: "chr", arg: 1, scope: !10, file: !11, line: 16, type: !14)
!111 = !DILocalVariable(name: "stage", arg: 2, scope: !10, file: !11, line: 16, type: !28)
!112 = !DILocalVariable(name: "n", scope: !10, file: !11, line: 17, type: !20)
!113 = !DILocalVariable(name: "i", scope: !114, file: !11, line: 21, type: !20)
!114 = distinct !DILexicalBlock(scope: !115, file: !11, line: 20, column: 37)
!115 = distinct !DILexicalBlock(scope: !116, file: !11, line: 20, column: 13)
!116 = distinct !DILexicalBlock(scope: !117, file: !11, line: 19, column: 33)
!117 = distinct !DILexicalBlock(scope: !10, file: !11, line: 19, column: 5)
!118 = !DILocalVariable(name: "m", scope: !114, file: !11, line: 22, type: !28)
!119 = !DILocation(line: 0, scope: !10)
!120 = !DILocation(line: 19, column: 5, scope: !10, atomGroup: 17, atomRank: 1)
!121 = !DILocation(line: 20, column: 13, scope: !115)
!122 = !DILocation(line: 20, column: 27, scope: !115, atomGroup: 4, atomRank: 2)
!123 = !DILocation(line: 20, column: 27, scope: !115, atomGroup: 4, atomRank: 1)
!124 = !DILocation(line: 21, column: 23, scope: !114, atomGroup: 5, atomRank: 2)
!125 = !DILocation(line: 0, scope: !114)
!126 = !DILocation(line: 22, column: 28, scope: !114)
!127 = !DILocation(line: 22, column: 22, scope: !114, atomGroup: 6, atomRank: 3)
!128 = !DILocation(line: 24, column: 13, scope: !114)
!129 = !DILocation(line: 24, column: 30, scope: !114)
!130 = !DILocation(line: 24, column: 30, scope: !114, atomGroup: 7, atomRank: 2)
!131 = !DILocation(line: 25, column: 33, scope: !114)
!132 = !DILocation(line: 25, column: 30, scope: !114, atomGroup: 8, atomRank: 2)
!133 = !DILocation(line: 25, column: 30, scope: !114, atomGroup: 8, atomRank: 1)
!134 = !DILocation(line: 26, column: 13, scope: !114)
!135 = !DILocation(line: 26, column: 31, scope: !114)
!136 = !DILocation(line: 26, column: 31, scope: !114, atomGroup: 9, atomRank: 2)
!137 = !DILocation(line: 27, column: 34, scope: !114)
!138 = !DILocation(line: 27, column: 31, scope: !114, atomGroup: 10, atomRank: 2)
!139 = !DILocation(line: 27, column: 31, scope: !114, atomGroup: 10, atomRank: 1)
!140 = !DILocation(line: 28, column: 27, scope: !114, atomGroup: 11, atomRank: 2)
!141 = !DILocation(line: 28, column: 27, scope: !114, atomGroup: 11, atomRank: 1)
!142 = !DILocation(line: 29, column: 9, scope: !114)
!143 = !DILocation(line: 19, column: 29, scope: !117, atomGroup: 12, atomRank: 2)
!144 = !DILocation(line: 19, column: 19, scope: !117, atomGroup: 2, atomRank: 1)
!145 = !DILocation(line: 19, column: 5, scope: !10, atomGroup: 3, atomRank: 1)
!146 = distinct !{!146, !147, !148}
!147 = !DILocation(line: 19, column: 5, scope: !10)
!148 = !DILocation(line: 30, column: 5, scope: !10)
!149 = !DILocation(line: 31, column: 1, scope: !10, atomGroup: 14, atomRank: 1)
!150 = distinct !DISubprogram(name: "BtlChar_SetStage", scope: !11, file: !11, line: 34, type: !12, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !151, keyInstructions: true)
!151 = !{!152, !153}
!152 = !DILocalVariable(name: "chr", arg: 1, scope: !150, file: !11, line: 34, type: !14)
!153 = !DILocalVariable(name: "stage", arg: 2, scope: !150, file: !11, line: 34, type: !28)
!154 = !DILocation(line: 0, scope: !150)
!155 = !DILocation(line: 35, column: 22, scope: !156)
!156 = distinct !DILexicalBlock(scope: !150, file: !11, line: 35, column: 9)
!157 = !DILocation(line: 35, column: 15, scope: !156, atomGroup: 1, atomRank: 2)
!158 = !DILocation(line: 35, column: 15, scope: !156, atomGroup: 1, atomRank: 1)
!159 = !DILocation(line: 0, scope: !10, inlinedAt: !160)
!160 = distinct !DILocation(line: 36, column: 9, scope: !161)
!161 = distinct !DILexicalBlock(scope: !156, file: !11, line: 35, column: 29)
!162 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !160, atomGroup: 17, atomRank: 1)
!163 = !DILocation(line: 20, column: 13, scope: !115, inlinedAt: !160)
!164 = !DILocation(line: 20, column: 27, scope: !115, inlinedAt: !160, atomGroup: 4, atomRank: 2)
!165 = !DILocation(line: 20, column: 27, scope: !115, inlinedAt: !160, atomGroup: 4, atomRank: 1)
!166 = !DILocation(line: 21, column: 23, scope: !114, inlinedAt: !160, atomGroup: 5, atomRank: 2)
!167 = !DILocation(line: 0, scope: !114, inlinedAt: !160)
!168 = !DILocation(line: 22, column: 28, scope: !114, inlinedAt: !160)
!169 = !DILocation(line: 22, column: 22, scope: !114, inlinedAt: !160, atomGroup: 6, atomRank: 3)
!170 = !DILocation(line: 24, column: 13, scope: !114, inlinedAt: !160)
!171 = !DILocation(line: 24, column: 30, scope: !114, inlinedAt: !160)
!172 = !DILocation(line: 24, column: 30, scope: !114, inlinedAt: !160, atomGroup: 7, atomRank: 2)
!173 = !DILocation(line: 25, column: 33, scope: !114, inlinedAt: !160)
!174 = !DILocation(line: 25, column: 30, scope: !114, inlinedAt: !160, atomGroup: 8, atomRank: 2)
!175 = !DILocation(line: 25, column: 30, scope: !114, inlinedAt: !160, atomGroup: 8, atomRank: 1)
!176 = !DILocation(line: 26, column: 13, scope: !114, inlinedAt: !160)
!177 = !DILocation(line: 26, column: 31, scope: !114, inlinedAt: !160)
!178 = !DILocation(line: 26, column: 31, scope: !114, inlinedAt: !160, atomGroup: 9, atomRank: 2)
!179 = !DILocation(line: 27, column: 34, scope: !114, inlinedAt: !160)
!180 = !DILocation(line: 27, column: 31, scope: !114, inlinedAt: !160, atomGroup: 10, atomRank: 2)
!181 = !DILocation(line: 27, column: 31, scope: !114, inlinedAt: !160, atomGroup: 10, atomRank: 1)
!182 = !DILocation(line: 28, column: 27, scope: !114, inlinedAt: !160, atomGroup: 11, atomRank: 2)
!183 = !DILocation(line: 28, column: 27, scope: !114, inlinedAt: !160, atomGroup: 11, atomRank: 1)
!184 = !DILocation(line: 29, column: 9, scope: !114, inlinedAt: !160)
!185 = !DILocation(line: 19, column: 29, scope: !117, inlinedAt: !160, atomGroup: 12, atomRank: 2)
!186 = !DILocation(line: 19, column: 19, scope: !117, inlinedAt: !160, atomGroup: 2, atomRank: 1)
!187 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !160, atomGroup: 3, atomRank: 1)
!188 = distinct !{!188, !189, !190}
!189 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !160)
!190 = !DILocation(line: 30, column: 5, scope: !10, inlinedAt: !160)
!191 = !DILocation(line: 0, scope: !10, inlinedAt: !192)
!192 = distinct !DILocation(line: 38, column: 5, scope: !150)
!193 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !192, atomGroup: 17, atomRank: 1)
!194 = !DILocation(line: 20, column: 13, scope: !115, inlinedAt: !192)
!195 = !DILocation(line: 20, column: 27, scope: !115, inlinedAt: !192, atomGroup: 4, atomRank: 2)
!196 = !DILocation(line: 20, column: 27, scope: !115, inlinedAt: !192, atomGroup: 4, atomRank: 1)
!197 = !DILocation(line: 21, column: 23, scope: !114, inlinedAt: !192, atomGroup: 5, atomRank: 2)
!198 = !DILocation(line: 0, scope: !114, inlinedAt: !192)
!199 = !DILocation(line: 22, column: 28, scope: !114, inlinedAt: !192)
!200 = !DILocation(line: 22, column: 22, scope: !114, inlinedAt: !192, atomGroup: 6, atomRank: 3)
!201 = !DILocation(line: 24, column: 13, scope: !114, inlinedAt: !192)
!202 = !DILocation(line: 24, column: 30, scope: !114, inlinedAt: !192)
!203 = !DILocation(line: 24, column: 30, scope: !114, inlinedAt: !192, atomGroup: 7, atomRank: 2)
!204 = !DILocation(line: 25, column: 33, scope: !114, inlinedAt: !192)
!205 = !DILocation(line: 25, column: 30, scope: !114, inlinedAt: !192, atomGroup: 8, atomRank: 2)
!206 = !DILocation(line: 25, column: 30, scope: !114, inlinedAt: !192, atomGroup: 8, atomRank: 1)
!207 = !DILocation(line: 26, column: 13, scope: !114, inlinedAt: !192)
!208 = !DILocation(line: 26, column: 31, scope: !114, inlinedAt: !192)
!209 = !DILocation(line: 26, column: 31, scope: !114, inlinedAt: !192, atomGroup: 9, atomRank: 2)
!210 = !DILocation(line: 27, column: 34, scope: !114, inlinedAt: !192)
!211 = !DILocation(line: 27, column: 31, scope: !114, inlinedAt: !192, atomGroup: 10, atomRank: 2)
!212 = !DILocation(line: 27, column: 31, scope: !114, inlinedAt: !192, atomGroup: 10, atomRank: 1)
!213 = !DILocation(line: 28, column: 27, scope: !114, inlinedAt: !192, atomGroup: 11, atomRank: 2)
!214 = !DILocation(line: 28, column: 27, scope: !114, inlinedAt: !192, atomGroup: 11, atomRank: 1)
!215 = !DILocation(line: 29, column: 9, scope: !114, inlinedAt: !192)
!216 = !DILocation(line: 19, column: 29, scope: !117, inlinedAt: !192, atomGroup: 12, atomRank: 2)
!217 = !DILocation(line: 19, column: 19, scope: !117, inlinedAt: !192, atomGroup: 2, atomRank: 1)
!218 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !192, atomGroup: 3, atomRank: 1)
!219 = distinct !{!219, !220, !221}
!220 = !DILocation(line: 19, column: 5, scope: !10, inlinedAt: !192)
!221 = !DILocation(line: 30, column: 5, scope: !10, inlinedAt: !192)
!222 = !DILocation(line: 39, column: 16, scope: !150, atomGroup: 2, atomRank: 1)
!223 = !DILocation(line: 40, column: 1, scope: !150, atomGroup: 3, atomRank: 1)
!224 = distinct !DISubprogram(name: "BtlChar_GetStage", scope: !11, file: !11, line: 43, type: !225, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !229, keyInstructions: true)
!225 = !DISubroutineType(types: !226)
!226 = !{!227, !14}
!227 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !21, line: 18, baseType: !228)
!228 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!229 = !{!230}
!230 = !DILocalVariable(name: "chr", arg: 1, scope: !224, file: !11, line: 43, type: !14)
!231 = !DILocation(line: 0, scope: !224)
!232 = !DILocation(line: 44, column: 17, scope: !224)
!233 = !DILocation(line: 44, column: 17, scope: !224, atomGroup: 1, atomRank: 3)
!234 = !DILocation(line: 44, column: 12, scope: !224, atomGroup: 1, atomRank: 2)
!235 = !DILocation(line: 44, column: 5, scope: !224, atomGroup: 1, atomRank: 1)
!236 = distinct !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !11, file: !11, line: 48, type: !237, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !239, keyInstructions: true)
!237 = !DISubroutineType(types: !238)
!238 = !{null, !14, !227}
!239 = !{!240, !241, !242, !243}
!240 = !DILocalVariable(name: "chr", arg: 1, scope: !236, file: !11, line: 48, type: !14)
!241 = !DILocalVariable(name: "n", arg: 2, scope: !236, file: !11, line: 48, type: !227)
!242 = !DILocalVariable(name: "i", scope: !236, file: !11, line: 49, type: !227)
!243 = !DILocalVariable(name: "m", scope: !236, file: !11, line: 50, type: !28)
!244 = !DILocation(line: 0, scope: !236)
!245 = !DILocation(line: 49, column: 15, scope: !236, atomGroup: 1, atomRank: 2)
!246 = !DILocation(line: 50, column: 20, scope: !236)
!247 = !DILocation(line: 50, column: 14, scope: !236, atomGroup: 2, atomRank: 3)
!248 = !DILocation(line: 52, column: 14, scope: !249)
!249 = distinct !DILexicalBlock(scope: !236, file: !11, line: 52, column: 9)
!250 = !DILocation(line: 52, column: 27, scope: !249)
!251 = !DILocation(line: 52, column: 22, scope: !249)
!252 = !DILocation(line: 52, column: 20, scope: !249, atomGroup: 3, atomRank: 2)
!253 = !DILocation(line: 52, column: 20, scope: !249, atomGroup: 3, atomRank: 1)
!254 = !DILocation(line: 56, column: 18, scope: !236)
!255 = !DILocation(line: 53, column: 14, scope: !256)
!256 = distinct !DILexicalBlock(scope: !249, file: !11, line: 52, column: 37)
!257 = !DILocation(line: 53, column: 9, scope: !256)
!258 = !DILocation(line: 53, column: 26, scope: !256)
!259 = !DILocation(line: 53, column: 26, scope: !256, atomGroup: 4, atomRank: 2)
!260 = !DILocation(line: 54, column: 34, scope: !256)
!261 = !DILocation(line: 54, column: 29, scope: !256)
!262 = !DILocation(line: 54, column: 26, scope: !256, atomGroup: 5, atomRank: 2)
!263 = !DILocation(line: 54, column: 26, scope: !256, atomGroup: 5, atomRank: 1)
!264 = !DILocation(line: 55, column: 5, scope: !256)
!265 = !DILocation(line: 56, column: 10, scope: !236)
!266 = !DILocation(line: 56, column: 5, scope: !236)
!267 = !DILocation(line: 56, column: 18, scope: !236, atomGroup: 6, atomRank: 2)
!268 = !DILocation(line: 56, column: 18, scope: !236, atomGroup: 6, atomRank: 1)
!269 = !DILocation(line: 57, column: 19, scope: !236, atomGroup: 7, atomRank: 1)
!270 = !DILocation(line: 58, column: 1, scope: !236, atomGroup: 8, atomRank: 1)
!271 = distinct !DISubprogram(name: "BtlChar_ClearFlag", scope: !11, file: !11, line: 61, type: !237, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !272, keyInstructions: true)
!272 = !{!273, !274, !275, !276}
!273 = !DILocalVariable(name: "chr", arg: 1, scope: !271, file: !11, line: 61, type: !14)
!274 = !DILocalVariable(name: "n", arg: 2, scope: !271, file: !11, line: 61, type: !227)
!275 = !DILocalVariable(name: "i", scope: !271, file: !11, line: 62, type: !227)
!276 = !DILocalVariable(name: "m", scope: !271, file: !11, line: 63, type: !28)
!277 = !DILocation(line: 0, scope: !271)
!278 = !DILocation(line: 62, column: 15, scope: !271, atomGroup: 1, atomRank: 2)
!279 = !DILocation(line: 63, column: 20, scope: !271)
!280 = !DILocation(line: 63, column: 14, scope: !271, atomGroup: 2, atomRank: 3)
!281 = !DILocation(line: 65, column: 14, scope: !282)
!282 = distinct !DILexicalBlock(scope: !271, file: !11, line: 65, column: 9)
!283 = !DILocation(line: 65, column: 27, scope: !282)
!284 = !DILocation(line: 65, column: 22, scope: !282)
!285 = !DILocation(line: 65, column: 20, scope: !282, atomGroup: 3, atomRank: 2)
!286 = !DILocation(line: 65, column: 20, scope: !282, atomGroup: 3, atomRank: 1)
!287 = !DILocation(line: 69, column: 18, scope: !271)
!288 = !DILocation(line: 66, column: 14, scope: !289)
!289 = distinct !DILexicalBlock(scope: !282, file: !11, line: 65, column: 37)
!290 = !DILocation(line: 66, column: 9, scope: !289)
!291 = !DILocation(line: 66, column: 26, scope: !289)
!292 = !DILocation(line: 66, column: 26, scope: !289, atomGroup: 4, atomRank: 2)
!293 = !DILocation(line: 67, column: 34, scope: !289)
!294 = !DILocation(line: 67, column: 29, scope: !289)
!295 = !DILocation(line: 67, column: 26, scope: !289, atomGroup: 5, atomRank: 2)
!296 = !DILocation(line: 67, column: 26, scope: !289, atomGroup: 5, atomRank: 1)
!297 = !DILocation(line: 68, column: 5, scope: !289)
!298 = !DILocation(line: 69, column: 10, scope: !271)
!299 = !DILocation(line: 69, column: 5, scope: !271)
!300 = !DILocation(line: 69, column: 18, scope: !271, atomGroup: 6, atomRank: 2)
!301 = !DILocation(line: 69, column: 18, scope: !271, atomGroup: 6, atomRank: 1)
!302 = !DILocation(line: 70, column: 10, scope: !271)
!303 = !DILocation(line: 70, column: 5, scope: !271)
!304 = !DILocation(line: 70, column: 19, scope: !271)
!305 = !DILocation(line: 70, column: 19, scope: !271, atomGroup: 7, atomRank: 2)
!306 = !DILocation(line: 70, column: 19, scope: !271, atomGroup: 7, atomRank: 1)
!307 = !DILocation(line: 71, column: 19, scope: !271, atomGroup: 8, atomRank: 1)
!308 = !DILocation(line: 72, column: 1, scope: !271, atomGroup: 9, atomRank: 1)
!309 = distinct !DISubprogram(name: "BtlChar_ClearFlagRange", scope: !11, file: !11, line: 75, type: !310, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !312, keyInstructions: true)
!310 = !DISubroutineType(types: !311)
!311 = !{null, !14, !227, !227}
!312 = !{!313, !314, !315, !316, !317}
!313 = !DILocalVariable(name: "chr", arg: 1, scope: !309, file: !11, line: 75, type: !14)
!314 = !DILocalVariable(name: "a", arg: 2, scope: !309, file: !11, line: 75, type: !227)
!315 = !DILocalVariable(name: "b", arg: 3, scope: !309, file: !11, line: 75, type: !227)
!316 = !DILocalVariable(name: "n", scope: !309, file: !11, line: 76, type: !227)
!317 = !DILocalVariable(name: "t", scope: !318, file: !11, line: 79, type: !227)
!318 = distinct !DILexicalBlock(scope: !319, file: !11, line: 78, column: 16)
!319 = distinct !DILexicalBlock(scope: !309, file: !11, line: 78, column: 9)
!320 = !DILocation(line: 0, scope: !309)
!321 = !DILocation(line: 78, column: 11, scope: !319, atomGroup: 1, atomRank: 1)
!322 = !DILocation(line: 83, column: 5, scope: !309, atomGroup: 19, atomRank: 1)
!323 = !DILocation(line: 0, scope: !271, inlinedAt: !324)
!324 = distinct !DILocation(line: 84, column: 9, scope: !325)
!325 = distinct !DILexicalBlock(scope: !326, file: !11, line: 83, column: 30)
!326 = distinct !DILexicalBlock(scope: !309, file: !11, line: 83, column: 5)
!327 = !DILocation(line: 62, column: 15, scope: !271, inlinedAt: !324, atomGroup: 1, atomRank: 2)
!328 = !DILocation(line: 63, column: 20, scope: !271, inlinedAt: !324)
!329 = !DILocation(line: 63, column: 14, scope: !271, inlinedAt: !324, atomGroup: 2, atomRank: 3)
!330 = !DILocation(line: 65, column: 22, scope: !282, inlinedAt: !324)
!331 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !324, atomGroup: 3, atomRank: 2)
!332 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !324, atomGroup: 3, atomRank: 1)
!333 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !324)
!334 = !DILocation(line: 66, column: 9, scope: !289, inlinedAt: !324)
!335 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !324)
!336 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !324, atomGroup: 4, atomRank: 2)
!337 = !DILocation(line: 67, column: 29, scope: !289, inlinedAt: !324)
!338 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !324, atomGroup: 5, atomRank: 2)
!339 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !324, atomGroup: 5, atomRank: 1)
!340 = !DILocation(line: 68, column: 5, scope: !289, inlinedAt: !324)
!341 = !DILocation(line: 69, column: 5, scope: !271, inlinedAt: !324)
!342 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !324, atomGroup: 6, atomRank: 2)
!343 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !324, atomGroup: 6, atomRank: 1)
!344 = !DILocation(line: 70, column: 5, scope: !271, inlinedAt: !324)
!345 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !324)
!346 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !324, atomGroup: 7, atomRank: 2)
!347 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !324, atomGroup: 7, atomRank: 1)
!348 = !DILocation(line: 71, column: 19, scope: !271, inlinedAt: !324, atomGroup: 8, atomRank: 1)
!349 = !DILocation(line: 83, column: 26, scope: !326, atomGroup: 8, atomRank: 2)
!350 = !DILocation(line: 83, column: 19, scope: !326, atomGroup: 6, atomRank: 1)
!351 = !DILocation(line: 83, column: 5, scope: !309, atomGroup: 7, atomRank: 1)
!352 = distinct !{!352, !353, !354}
!353 = !DILocation(line: 83, column: 5, scope: !309)
!354 = !DILocation(line: 85, column: 5, scope: !309)
!355 = !DILocation(line: 86, column: 1, scope: !309, atomGroup: 10, atomRank: 1)
!356 = distinct !DISubprogram(name: "BtlChar_ToggleHeldFlag", scope: !11, file: !11, line: 89, type: !237, scopeLine: 89, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !357, keyInstructions: true)
!357 = !{!358, !359, !360, !361}
!358 = !DILocalVariable(name: "chr", arg: 1, scope: !356, file: !11, line: 89, type: !14)
!359 = !DILocalVariable(name: "n", arg: 2, scope: !356, file: !11, line: 89, type: !227)
!360 = !DILocalVariable(name: "i", scope: !356, file: !11, line: 90, type: !227)
!361 = !DILocalVariable(name: "m", scope: !356, file: !11, line: 91, type: !28)
!362 = !DILocation(line: 0, scope: !356)
!363 = !DILocation(line: 90, column: 15, scope: !356, atomGroup: 1, atomRank: 2)
!364 = !DILocation(line: 91, column: 20, scope: !356)
!365 = !DILocation(line: 91, column: 14, scope: !356, atomGroup: 2, atomRank: 3)
!366 = !DILocation(line: 93, column: 14, scope: !367)
!367 = distinct !DILexicalBlock(scope: !356, file: !11, line: 93, column: 9)
!368 = !DILocation(line: 93, column: 27, scope: !367)
!369 = !DILocation(line: 93, column: 22, scope: !367)
!370 = !DILocation(line: 93, column: 20, scope: !367, atomGroup: 3, atomRank: 2)
!371 = !DILocation(line: 93, column: 20, scope: !367, atomGroup: 3, atomRank: 1)
!372 = !DILocation(line: 97, column: 18, scope: !356)
!373 = !DILocation(line: 94, column: 14, scope: !374)
!374 = distinct !DILexicalBlock(scope: !367, file: !11, line: 93, column: 37)
!375 = !DILocation(line: 94, column: 9, scope: !374)
!376 = !DILocation(line: 94, column: 26, scope: !374)
!377 = !DILocation(line: 94, column: 26, scope: !374, atomGroup: 4, atomRank: 2)
!378 = !DILocation(line: 95, column: 34, scope: !374)
!379 = !DILocation(line: 95, column: 29, scope: !374)
!380 = !DILocation(line: 95, column: 26, scope: !374, atomGroup: 5, atomRank: 2)
!381 = !DILocation(line: 95, column: 26, scope: !374, atomGroup: 5, atomRank: 1)
!382 = !DILocation(line: 96, column: 5, scope: !374)
!383 = !DILocation(line: 97, column: 10, scope: !356)
!384 = !DILocation(line: 97, column: 5, scope: !356)
!385 = !DILocation(line: 97, column: 18, scope: !356, atomGroup: 6, atomRank: 2)
!386 = !DILocation(line: 97, column: 18, scope: !356, atomGroup: 6, atomRank: 1)
!387 = !DILocation(line: 98, column: 19, scope: !356, atomGroup: 7, atomRank: 1)
!388 = !DILocation(line: 99, column: 1, scope: !356, atomGroup: 8, atomRank: 1)
!389 = distinct !DISubprogram(name: "BtlChar_SetFlag", scope: !11, file: !11, line: 102, type: !237, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !390, keyInstructions: true)
!390 = !{!391, !392, !393, !394}
!391 = !DILocalVariable(name: "chr", arg: 1, scope: !389, file: !11, line: 102, type: !14)
!392 = !DILocalVariable(name: "n", arg: 2, scope: !389, file: !11, line: 102, type: !227)
!393 = !DILocalVariable(name: "i", scope: !389, file: !11, line: 103, type: !227)
!394 = !DILocalVariable(name: "m", scope: !389, file: !11, line: 104, type: !28)
!395 = !DILocation(line: 0, scope: !389)
!396 = !DILocation(line: 103, column: 15, scope: !389, atomGroup: 1, atomRank: 2)
!397 = !DILocation(line: 104, column: 20, scope: !389)
!398 = !DILocation(line: 104, column: 14, scope: !389, atomGroup: 2, atomRank: 3)
!399 = !DILocation(line: 106, column: 14, scope: !400)
!400 = distinct !DILexicalBlock(scope: !389, file: !11, line: 106, column: 9)
!401 = !DILocation(line: 106, column: 27, scope: !400)
!402 = !DILocation(line: 106, column: 22, scope: !400)
!403 = !DILocation(line: 106, column: 20, scope: !400, atomGroup: 3, atomRank: 2)
!404 = !DILocation(line: 106, column: 20, scope: !400, atomGroup: 3, atomRank: 1)
!405 = !DILocation(line: 111, column: 19, scope: !389)
!406 = !DILocation(line: 107, column: 14, scope: !407)
!407 = distinct !DILexicalBlock(scope: !400, file: !11, line: 106, column: 37)
!408 = !DILocation(line: 107, column: 9, scope: !407)
!409 = !DILocation(line: 107, column: 27, scope: !407)
!410 = !DILocation(line: 107, column: 27, scope: !407, atomGroup: 4, atomRank: 2)
!411 = !DILocation(line: 108, column: 35, scope: !407)
!412 = !DILocation(line: 108, column: 30, scope: !407)
!413 = !DILocation(line: 108, column: 27, scope: !407, atomGroup: 5, atomRank: 2)
!414 = !DILocation(line: 108, column: 27, scope: !407, atomGroup: 5, atomRank: 1)
!415 = !DILocation(line: 109, column: 23, scope: !407, atomGroup: 6, atomRank: 2)
!416 = !DILocation(line: 109, column: 23, scope: !407, atomGroup: 6, atomRank: 1)
!417 = !DILocation(line: 110, column: 5, scope: !407)
!418 = !DILocation(line: 111, column: 10, scope: !389)
!419 = !DILocation(line: 111, column: 5, scope: !389)
!420 = !DILocation(line: 111, column: 19, scope: !389, atomGroup: 7, atomRank: 2)
!421 = !DILocation(line: 111, column: 19, scope: !389, atomGroup: 7, atomRank: 1)
!422 = !DILocation(line: 112, column: 19, scope: !389, atomGroup: 8, atomRank: 1)
!423 = !DILocation(line: 113, column: 1, scope: !389, atomGroup: 9, atomRank: 1)
!424 = distinct !DISubprogram(name: "BtlChar_TestFlag", scope: !11, file: !11, line: 116, type: !425, scopeLine: 116, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !427, keyInstructions: true)
!425 = !DISubroutineType(types: !426)
!426 = !{!20, !14, !227}
!427 = !{!428, !429, !430, !431, !432}
!428 = !DILocalVariable(name: "chr", arg: 1, scope: !424, file: !11, line: 116, type: !14)
!429 = !DILocalVariable(name: "n", arg: 2, scope: !424, file: !11, line: 116, type: !227)
!430 = !DILocalVariable(name: "i", scope: !424, file: !11, line: 117, type: !227)
!431 = !DILocalVariable(name: "m", scope: !424, file: !11, line: 118, type: !28)
!432 = !DILocalVariable(name: "cur", scope: !424, file: !11, line: 119, type: !28)
!433 = !DILocation(line: 0, scope: !424)
!434 = !DILocation(line: 117, column: 15, scope: !424, atomGroup: 1, atomRank: 2)
!435 = !DILocation(line: 118, column: 20, scope: !424)
!436 = !DILocation(line: 119, column: 19, scope: !424)
!437 = !DILocation(line: 119, column: 14, scope: !424)
!438 = !DILocation(line: 119, column: 34, scope: !424)
!439 = !DILocation(line: 119, column: 29, scope: !424)
!440 = !DILocation(line: 119, column: 27, scope: !424, atomGroup: 3, atomRank: 3)
!441 = !DILocation(line: 121, column: 13, scope: !424)
!442 = !DILocation(line: 121, column: 22, scope: !424, atomGroup: 5, atomRank: 2)
!443 = !DILocation(line: 121, column: 5, scope: !424, atomGroup: 5, atomRank: 1)
!444 = distinct !DISubprogram(name: "BtlChar_TestPrevFlag", scope: !11, file: !11, line: 125, type: !425, scopeLine: 125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !445, keyInstructions: true)
!445 = !{!446, !447, !448, !449, !450}
!446 = !DILocalVariable(name: "chr", arg: 1, scope: !444, file: !11, line: 125, type: !14)
!447 = !DILocalVariable(name: "n", arg: 2, scope: !444, file: !11, line: 125, type: !227)
!448 = !DILocalVariable(name: "i", scope: !444, file: !11, line: 126, type: !227)
!449 = !DILocalVariable(name: "m", scope: !444, file: !11, line: 127, type: !28)
!450 = !DILocalVariable(name: "prev", scope: !444, file: !11, line: 128, type: !28)
!451 = !DILocation(line: 0, scope: !444)
!452 = !DILocation(line: 126, column: 15, scope: !444, atomGroup: 1, atomRank: 2)
!453 = !DILocation(line: 127, column: 20, scope: !444)
!454 = !DILocation(line: 128, column: 20, scope: !444)
!455 = !DILocation(line: 128, column: 15, scope: !444)
!456 = !DILocation(line: 128, column: 39, scope: !444)
!457 = !DILocation(line: 128, column: 34, scope: !444)
!458 = !DILocation(line: 128, column: 32, scope: !444, atomGroup: 3, atomRank: 3)
!459 = !DILocation(line: 130, column: 13, scope: !444)
!460 = !DILocation(line: 130, column: 23, scope: !444, atomGroup: 5, atomRank: 2)
!461 = !DILocation(line: 130, column: 5, scope: !444, atomGroup: 5, atomRank: 1)
!462 = distinct !DISubprogram(name: "BtlChar_IsFlagRaised", scope: !11, file: !11, line: 134, type: !425, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !463, keyInstructions: true)
!463 = !{!464, !465, !466, !467}
!464 = !DILocalVariable(name: "chr", arg: 1, scope: !462, file: !11, line: 134, type: !14)
!465 = !DILocalVariable(name: "n", arg: 2, scope: !462, file: !11, line: 134, type: !227)
!466 = !DILocalVariable(name: "i", scope: !462, file: !11, line: 135, type: !227)
!467 = !DILocalVariable(name: "m", scope: !462, file: !11, line: 136, type: !28)
!468 = !DILocation(line: 0, scope: !462)
!469 = !DILocation(line: 135, column: 15, scope: !462, atomGroup: 1, atomRank: 2)
!470 = !DILocation(line: 136, column: 20, scope: !462)
!471 = !DILocation(line: 138, column: 19, scope: !462)
!472 = !DILocation(line: 138, column: 14, scope: !462)
!473 = !DILocation(line: 138, column: 34, scope: !462)
!474 = !DILocation(line: 138, column: 29, scope: !462)
!475 = !DILocation(line: 138, column: 27, scope: !462)
!476 = !DILocation(line: 138, column: 53, scope: !462)
!477 = !DILocation(line: 138, column: 48, scope: !462)
!478 = !DILocation(line: 138, column: 72, scope: !462)
!479 = !DILocation(line: 138, column: 67, scope: !462)
!480 = !DILocation(line: 138, column: 65, scope: !462)
!481 = !DILocation(line: 138, column: 46, scope: !462)
!482 = !DILocation(line: 138, column: 44, scope: !462)
!483 = !DILocation(line: 138, column: 91, scope: !462, atomGroup: 4, atomRank: 2)
!484 = !DILocation(line: 138, column: 5, scope: !462, atomGroup: 4, atomRank: 1)
!485 = distinct !DISubprogram(name: "BtlChar_IsFlagDropped", scope: !11, file: !11, line: 142, type: !425, scopeLine: 142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !486, keyInstructions: true)
!486 = !{!487, !488, !489, !490, !491, !492}
!487 = !DILocalVariable(name: "chr", arg: 1, scope: !485, file: !11, line: 142, type: !14)
!488 = !DILocalVariable(name: "n", arg: 2, scope: !485, file: !11, line: 142, type: !227)
!489 = !DILocalVariable(name: "i", scope: !485, file: !11, line: 143, type: !227)
!490 = !DILocalVariable(name: "m", scope: !485, file: !11, line: 144, type: !28)
!491 = !DILocalVariable(name: "cur", scope: !485, file: !11, line: 146, type: !28)
!492 = !DILocalVariable(name: "prev", scope: !485, file: !11, line: 147, type: !28)
!493 = !DILocation(line: 0, scope: !485)
!494 = !DILocation(line: 143, column: 15, scope: !485, atomGroup: 1, atomRank: 2)
!495 = !DILocation(line: 144, column: 20, scope: !485)
!496 = !DILocation(line: 146, column: 19, scope: !485)
!497 = !DILocation(line: 146, column: 14, scope: !485)
!498 = !DILocation(line: 146, column: 34, scope: !485)
!499 = !DILocation(line: 146, column: 29, scope: !485)
!500 = !DILocation(line: 146, column: 27, scope: !485, atomGroup: 3, atomRank: 3)
!501 = !DILocation(line: 147, column: 20, scope: !485)
!502 = !DILocation(line: 147, column: 15, scope: !485)
!503 = !DILocation(line: 147, column: 39, scope: !485)
!504 = !DILocation(line: 147, column: 34, scope: !485)
!505 = !DILocation(line: 147, column: 32, scope: !485, atomGroup: 4, atomRank: 3)
!506 = !DILocation(line: 149, column: 13, scope: !485)
!507 = !DILocation(line: 149, column: 21, scope: !485)
!508 = !DILocation(line: 149, column: 20, scope: !485)
!509 = !DILocation(line: 149, column: 18, scope: !485)
!510 = !DILocation(line: 149, column: 30, scope: !485, atomGroup: 6, atomRank: 2)
!511 = !DILocation(line: 149, column: 5, scope: !485, atomGroup: 6, atomRank: 1)
!512 = distinct !DISubprogram(name: "BtlChar_UpdateLockOn", scope: !11, file: !11, line: 153, type: !513, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !515, keyInstructions: true)
!513 = !DISubroutineType(types: !514)
!514 = !{null, !14}
!515 = !{!516, !517}
!516 = !DILocalVariable(name: "chr", arg: 1, scope: !512, file: !11, line: 153, type: !14)
!517 = !DILocalVariable(name: "range", scope: !512, file: !11, line: 154, type: !518)
!518 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !21, line: 21, baseType: !101)
!519 = !DILocation(line: 0, scope: !512)
!520 = !DILocation(line: 0, scope: !424, inlinedAt: !521)
!521 = distinct !DILocation(line: 156, column: 9, scope: !522)
!522 = distinct !DILexicalBlock(scope: !512, file: !11, line: 156, column: 9)
!523 = !DILocation(line: 119, column: 19, scope: !424, inlinedAt: !521)
!524 = !DILocation(line: 119, column: 14, scope: !424, inlinedAt: !521)
!525 = !DILocation(line: 119, column: 34, scope: !424, inlinedAt: !521)
!526 = !DILocation(line: 119, column: 29, scope: !424, inlinedAt: !521)
!527 = !DILocation(line: 119, column: 27, scope: !424, inlinedAt: !521, atomGroup: 3, atomRank: 3)
!528 = !DILocation(line: 156, column: 9, scope: !522, atomGroup: 1, atomRank: 2)
!529 = !DILocation(line: 156, column: 9, scope: !522, atomGroup: 1, atomRank: 1)
!530 = !DILocation(line: 0, scope: !271, inlinedAt: !531)
!531 = distinct !DILocation(line: 157, column: 9, scope: !532)
!532 = distinct !DILexicalBlock(scope: !522, file: !11, line: 156, column: 38)
!533 = !DILocation(line: 65, column: 14, scope: !282, inlinedAt: !531)
!534 = !DILocation(line: 65, column: 22, scope: !282, inlinedAt: !531)
!535 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !531, atomGroup: 3, atomRank: 2)
!536 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !531, atomGroup: 3, atomRank: 1)
!537 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !531)
!538 = !DILocation(line: 66, column: 14, scope: !289, inlinedAt: !531)
!539 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !531)
!540 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !531, atomGroup: 4, atomRank: 2)
!541 = !DILocation(line: 67, column: 29, scope: !289, inlinedAt: !531)
!542 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !531, atomGroup: 5, atomRank: 2)
!543 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !531, atomGroup: 5, atomRank: 1)
!544 = !DILocation(line: 68, column: 5, scope: !289, inlinedAt: !531)
!545 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !531, atomGroup: 6, atomRank: 2)
!546 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !531, atomGroup: 6, atomRank: 1)
!547 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !531)
!548 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !531, atomGroup: 7, atomRank: 2)
!549 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !531, atomGroup: 7, atomRank: 1)
!550 = !DILocation(line: 71, column: 19, scope: !271, inlinedAt: !531, atomGroup: 8, atomRank: 1)
!551 = !DILocation(line: 158, column: 5, scope: !532)
!552 = !DILocation(line: 0, scope: !424, inlinedAt: !553)
!553 = distinct !DILocation(line: 159, column: 9, scope: !554)
!554 = distinct !DILexicalBlock(scope: !512, file: !11, line: 159, column: 9)
!555 = !DILocation(line: 119, column: 14, scope: !424, inlinedAt: !553)
!556 = !DILocation(line: 119, column: 29, scope: !424, inlinedAt: !553)
!557 = !DILocation(line: 119, column: 27, scope: !424, inlinedAt: !553, atomGroup: 3, atomRank: 3)
!558 = !DILocation(line: 159, column: 9, scope: !554, atomGroup: 2, atomRank: 2)
!559 = !DILocation(line: 65, column: 14, scope: !282, inlinedAt: !519)
!560 = !DILocation(line: 159, column: 9, scope: !554, atomGroup: 2, atomRank: 1)
!561 = !DILocation(line: 0, scope: !271, inlinedAt: !562)
!562 = distinct !DILocation(line: 160, column: 9, scope: !563)
!563 = distinct !DILexicalBlock(scope: !554, file: !11, line: 159, column: 38)
!564 = !DILocation(line: 65, column: 22, scope: !282, inlinedAt: !562)
!565 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !562, atomGroup: 3, atomRank: 2)
!566 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !562, atomGroup: 3, atomRank: 1)
!567 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !562)
!568 = !DILocation(line: 66, column: 14, scope: !289, inlinedAt: !562)
!569 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !562)
!570 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !562, atomGroup: 4, atomRank: 2)
!571 = !DILocation(line: 67, column: 29, scope: !289, inlinedAt: !562)
!572 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !562, atomGroup: 5, atomRank: 2)
!573 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !562, atomGroup: 5, atomRank: 1)
!574 = !DILocation(line: 68, column: 5, scope: !289, inlinedAt: !562)
!575 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !562, atomGroup: 6, atomRank: 2)
!576 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !562, atomGroup: 6, atomRank: 1)
!577 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !562)
!578 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !562, atomGroup: 7, atomRank: 2)
!579 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !562, atomGroup: 7, atomRank: 1)
!580 = !DILocation(line: 71, column: 19, scope: !271, inlinedAt: !562, atomGroup: 8, atomRank: 1)
!581 = !DILocation(line: 161, column: 5, scope: !563)
!582 = !DILocation(line: 0, scope: !271, inlinedAt: !583)
!583 = distinct !DILocation(line: 162, column: 5, scope: !512)
!584 = !DILocation(line: 65, column: 14, scope: !282, inlinedAt: !583)
!585 = !DILocation(line: 65, column: 22, scope: !282, inlinedAt: !583)
!586 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !583, atomGroup: 3, atomRank: 2)
!587 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !583, atomGroup: 3, atomRank: 1)
!588 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !583)
!589 = !DILocation(line: 66, column: 9, scope: !289, inlinedAt: !583)
!590 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !583)
!591 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !583, atomGroup: 4, atomRank: 2)
!592 = !DILocation(line: 67, column: 29, scope: !289, inlinedAt: !583)
!593 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !583, atomGroup: 5, atomRank: 2)
!594 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !583, atomGroup: 5, atomRank: 1)
!595 = !DILocation(line: 68, column: 5, scope: !289, inlinedAt: !583)
!596 = !DILocation(line: 69, column: 5, scope: !271, inlinedAt: !583)
!597 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !583, atomGroup: 6, atomRank: 2)
!598 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !583, atomGroup: 6, atomRank: 1)
!599 = !DILocation(line: 70, column: 5, scope: !271, inlinedAt: !583)
!600 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !583)
!601 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !583, atomGroup: 7, atomRank: 2)
!602 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !583, atomGroup: 7, atomRank: 1)
!603 = !DILocation(line: 71, column: 19, scope: !271, inlinedAt: !583, atomGroup: 8, atomRank: 1)
!604 = !DILocation(line: 0, scope: !424, inlinedAt: !605)
!605 = distinct !DILocation(line: 163, column: 10, scope: !606)
!606 = distinct !DILexicalBlock(scope: !512, file: !11, line: 163, column: 9)
!607 = !DILocation(line: 119, column: 14, scope: !424, inlinedAt: !605)
!608 = !DILocation(line: 119, column: 29, scope: !424, inlinedAt: !605)
!609 = !DILocation(line: 163, column: 38, scope: !606, atomGroup: 3, atomRank: 1)
!610 = !DILocation(line: 163, column: 78, scope: !606)
!611 = !DILocation(line: 163, column: 85, scope: !606, atomGroup: 5, atomRank: 2)
!612 = !DILocation(line: 163, column: 89, scope: !606, atomGroup: 5, atomRank: 1)
!613 = !DILocation(line: 165, column: 17, scope: !614, atomGroup: 7, atomRank: 2)
!614 = distinct !DILexicalBlock(scope: !606, file: !11, line: 164, column: 39)
!615 = !DILocation(line: 166, column: 13, scope: !616)
!616 = distinct !DILexicalBlock(scope: !614, file: !11, line: 166, column: 13)
!617 = !DILocation(line: 166, column: 37, scope: !616, atomGroup: 8, atomRank: 2)
!618 = !DILocation(line: 166, column: 37, scope: !616, atomGroup: 8, atomRank: 1)
!619 = !DILocation(line: 0, scope: !236, inlinedAt: !620)
!620 = distinct !DILocation(line: 167, column: 13, scope: !621)
!621 = distinct !DILexicalBlock(scope: !616, file: !11, line: 166, column: 46)
!622 = !DILocation(line: 52, column: 14, scope: !249, inlinedAt: !620)
!623 = !DILocation(line: 52, column: 22, scope: !249, inlinedAt: !620)
!624 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !620, atomGroup: 3, atomRank: 2)
!625 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !620, atomGroup: 3, atomRank: 1)
!626 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !620)
!627 = !DILocation(line: 53, column: 9, scope: !256, inlinedAt: !620)
!628 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !620)
!629 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !620, atomGroup: 4, atomRank: 2)
!630 = !DILocation(line: 54, column: 29, scope: !256, inlinedAt: !620)
!631 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !620, atomGroup: 5, atomRank: 2)
!632 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !620, atomGroup: 5, atomRank: 1)
!633 = !DILocation(line: 55, column: 5, scope: !256, inlinedAt: !620)
!634 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !620, atomGroup: 6, atomRank: 2)
!635 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !620, atomGroup: 6, atomRank: 1)
!636 = !DILocation(line: 57, column: 19, scope: !236, inlinedAt: !620, atomGroup: 7, atomRank: 1)
!637 = !DILocation(line: 0, scope: !236, inlinedAt: !638)
!638 = distinct !DILocation(line: 168, column: 13, scope: !621)
!639 = !DILocation(line: 52, column: 22, scope: !249, inlinedAt: !638)
!640 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !638, atomGroup: 3, atomRank: 2)
!641 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !638, atomGroup: 3, atomRank: 1)
!642 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !638)
!643 = !DILocation(line: 53, column: 14, scope: !256, inlinedAt: !638)
!644 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !638)
!645 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !638, atomGroup: 4, atomRank: 2)
!646 = !DILocation(line: 54, column: 29, scope: !256, inlinedAt: !638)
!647 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !638, atomGroup: 5, atomRank: 2)
!648 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !638, atomGroup: 5, atomRank: 1)
!649 = !DILocation(line: 55, column: 5, scope: !256, inlinedAt: !638)
!650 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !638, atomGroup: 6, atomRank: 2)
!651 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !638, atomGroup: 6, atomRank: 1)
!652 = !DILocation(line: 57, column: 19, scope: !236, inlinedAt: !638, atomGroup: 7, atomRank: 1)
!653 = !DILocation(line: 169, column: 9, scope: !621)
!654 = !DILocation(line: 171, column: 1, scope: !512, atomGroup: 9, atomRank: 1)
!655 = !DISubprogram(name: "BtlChar_GetSpacing", scope: !11, file: !11, line: 10, type: !656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!656 = !DISubroutineType(types: !657)
!657 = !{!518, !14, !20}
!658 = !DISubprogram(name: "BtlOpp_GetDistance", scope: !16, file: !16, line: 250, type: !659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!659 = !DISubroutineType(types: !660)
!660 = !{!518, !14}
!661 = distinct !DISubprogram(name: "BtlChars_UpdateSightFlag", scope: !11, file: !11, line: 174, type: !662, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !664, keyInstructions: true)
!662 = !DISubroutineType(types: !663)
!663 = !{null}
!664 = !{!665, !669, !670, !671, !673, !674, !678, !681, !684}
!665 = !DILocalVariable(name: "seg", scope: !661, file: !11, line: 175, type: !666)
!666 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 256, elements: !667)
!667 = !{!668}
!668 = !DISubrange(count: 32)
!669 = !DILocalVariable(name: "a", scope: !661, file: !11, line: 176, type: !96)
!670 = !DILocalVariable(name: "b", scope: !661, file: !11, line: 177, type: !96)
!671 = !DILocalVariable(name: "chr0", scope: !661, file: !11, line: 178, type: !672)
!672 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!673 = !DILocalVariable(name: "chr1", scope: !661, file: !11, line: 179, type: !672)
!674 = !DILocalVariable(name: "k", scope: !675, file: !11, line: 192, type: !20)
!675 = distinct !DILexicalBlock(scope: !676, file: !11, line: 190, column: 38)
!676 = distinct !DILexicalBlock(scope: !677, file: !11, line: 190, column: 13)
!677 = distinct !DILexicalBlock(scope: !661, file: !11, line: 182, column: 5)
!678 = !DILocalVariable(name: "c", scope: !679, file: !11, line: 194, type: !672)
!679 = distinct !DILexicalBlock(scope: !680, file: !11, line: 193, column: 54)
!680 = distinct !DILexicalBlock(scope: !675, file: !11, line: 193, column: 13)
!681 = !DILocalVariable(name: "__r2l1", scope: !682, file: !11, line: 197, type: !683)
!682 = distinct !DILexicalBlock(scope: !679, file: !11, line: 197, column: 18)
!683 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!684 = !DILocalVariable(name: "__r2l2", scope: !682, file: !11, line: 197, type: !20)
!685 = distinct !DIAssignID()
!686 = !DILocation(line: 0, scope: !661)
!687 = distinct !DIAssignID()
!688 = distinct !DIAssignID()
!689 = !DILocation(line: 175, column: 5, scope: !661)
!690 = !DILocation(line: 176, column: 5, scope: !661)
!691 = !DILocation(line: 177, column: 5, scope: !661)
!692 = !DILocation(line: 178, column: 40, scope: !661, atomGroup: 1, atomRank: 3)
!693 = !DILocation(line: 179, column: 40, scope: !661, atomGroup: 2, atomRank: 3)
!694 = !DILocation(line: 190, column: 13, scope: !676)
!695 = !DILocation(line: 190, column: 32, scope: !676, atomGroup: 3, atomRank: 2)
!696 = !DILocation(line: 190, column: 32, scope: !676, atomGroup: 3, atomRank: 1)
!697 = !DILocation(line: 0, scope: !675)
!698 = !DILocation(line: 193, column: 29, scope: !680)
!699 = !DILocation(line: 193, column: 27, scope: !680, atomGroup: 20, atomRank: 1)
!700 = !DILocation(line: 193, column: 13, scope: !675, atomGroup: 21, atomRank: 1)
!701 = !DILocation(line: 194, column: 49, scope: !679, atomGroup: 7, atomRank: 3)
!702 = !DILocation(line: 194, column: 49, scope: !679, atomGroup: 7, atomRank: 2)
!703 = !DILocation(line: 0, scope: !679)
!704 = !DILocation(line: 0, scope: !271, inlinedAt: !705)
!705 = distinct !DILocation(line: 195, column: 17, scope: !679)
!706 = !DILocation(line: 65, column: 14, scope: !282, inlinedAt: !705)
!707 = !DILocation(line: 65, column: 22, scope: !282, inlinedAt: !705)
!708 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !705, atomGroup: 3, atomRank: 2)
!709 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !705, atomGroup: 3, atomRank: 1)
!710 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !705)
!711 = !DILocation(line: 66, column: 9, scope: !289, inlinedAt: !705)
!712 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !705)
!713 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !705, atomGroup: 4, atomRank: 2)
!714 = !DILocation(line: 67, column: 29, scope: !289, inlinedAt: !705)
!715 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !705, atomGroup: 5, atomRank: 2)
!716 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !705, atomGroup: 5, atomRank: 1)
!717 = !DILocation(line: 68, column: 5, scope: !289, inlinedAt: !705)
!718 = !DILocation(line: 69, column: 5, scope: !271, inlinedAt: !705)
!719 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !705, atomGroup: 6, atomRank: 2)
!720 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !705, atomGroup: 6, atomRank: 1)
!721 = !DILocation(line: 70, column: 5, scope: !271, inlinedAt: !705)
!722 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !705)
!723 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !705, atomGroup: 7, atomRank: 2)
!724 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !705, atomGroup: 7, atomRank: 1)
!725 = !DILocation(line: 71, column: 19, scope: !271, inlinedAt: !705, atomGroup: 8, atomRank: 1)
!726 = !DILocation(line: 196, column: 42, scope: !679)
!727 = !DILocation(line: 196, column: 17, scope: !679)
!728 = !DILocation(line: 0, scope: !682)
!729 = !DILocation(line: 197, column: 81, scope: !682)
!730 = !DILocation(line: 197, column: 69, scope: !682)
!731 = !DILocation(line: 197, column: 98, scope: !682)
!732 = !DILocation(line: 197, column: 98, scope: !682, atomGroup: 9, atomRank: 2)
!733 = !DILocation(line: 197, column: 106, scope: !682)
!734 = !DILocation(line: 198, column: 17, scope: !679)
!735 = !DILocation(line: 199, column: 21, scope: !736)
!736 = distinct !DILexicalBlock(scope: !679, file: !11, line: 199, column: 21)
!737 = !DILocation(line: 199, column: 21, scope: !736, atomGroup: 10, atomRank: 2)
!738 = !DILocation(line: 199, column: 21, scope: !736, atomGroup: 10, atomRank: 1)
!739 = !DILocation(line: 0, scope: !236, inlinedAt: !740)
!740 = distinct !DILocation(line: 200, column: 21, scope: !741)
!741 = distinct !DILexicalBlock(scope: !736, file: !11, line: 199, column: 47)
!742 = !DILocation(line: 52, column: 14, scope: !249, inlinedAt: !740)
!743 = !DILocation(line: 52, column: 22, scope: !249, inlinedAt: !740)
!744 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !740, atomGroup: 3, atomRank: 2)
!745 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !740, atomGroup: 3, atomRank: 1)
!746 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !740)
!747 = !DILocation(line: 53, column: 9, scope: !256, inlinedAt: !740)
!748 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !740)
!749 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !740, atomGroup: 4, atomRank: 2)
!750 = !DILocation(line: 54, column: 29, scope: !256, inlinedAt: !740)
!751 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !740, atomGroup: 5, atomRank: 2)
!752 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !740, atomGroup: 5, atomRank: 1)
!753 = !DILocation(line: 55, column: 5, scope: !256, inlinedAt: !740)
!754 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !740, atomGroup: 6, atomRank: 2)
!755 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !740, atomGroup: 6, atomRank: 1)
!756 = !DILocation(line: 57, column: 19, scope: !236, inlinedAt: !740, atomGroup: 7, atomRank: 1)
!757 = !DILocation(line: 201, column: 17, scope: !741)
!758 = !DILocation(line: 193, column: 50, scope: !680, atomGroup: 11, atomRank: 2)
!759 = !DILocation(line: 193, column: 27, scope: !680, atomGroup: 5, atomRank: 1)
!760 = !DILocation(line: 193, column: 13, scope: !675, atomGroup: 6, atomRank: 1)
!761 = distinct !{!761, !762, !763}
!762 = !DILocation(line: 193, column: 13, scope: !675)
!763 = !DILocation(line: 202, column: 13, scope: !675)
!764 = !DILocation(line: 179, column: 40, scope: !661, atomGroup: 2, atomRank: 2)
!765 = !DILocation(line: 178, column: 40, scope: !661, atomGroup: 1, atomRank: 2)
!766 = !DILocation(line: 0, scope: !271, inlinedAt: !767)
!767 = distinct !DILocation(line: 207, column: 5, scope: !661)
!768 = !DILocation(line: 65, column: 14, scope: !282, inlinedAt: !767)
!769 = !DILocation(line: 65, column: 22, scope: !282, inlinedAt: !767)
!770 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !767, atomGroup: 3, atomRank: 2)
!771 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !767, atomGroup: 3, atomRank: 1)
!772 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !767)
!773 = !DILocation(line: 66, column: 9, scope: !289, inlinedAt: !767)
!774 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !767)
!775 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !767, atomGroup: 4, atomRank: 2)
!776 = !DILocation(line: 67, column: 29, scope: !289, inlinedAt: !767)
!777 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !767, atomGroup: 5, atomRank: 2)
!778 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !767, atomGroup: 5, atomRank: 1)
!779 = !DILocation(line: 68, column: 5, scope: !289, inlinedAt: !767)
!780 = !DILocation(line: 69, column: 5, scope: !271, inlinedAt: !767)
!781 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !767, atomGroup: 6, atomRank: 2)
!782 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !767, atomGroup: 6, atomRank: 1)
!783 = !DILocation(line: 70, column: 5, scope: !271, inlinedAt: !767)
!784 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !767)
!785 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !767, atomGroup: 7, atomRank: 2)
!786 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !767, atomGroup: 7, atomRank: 1)
!787 = !DILocation(line: 71, column: 19, scope: !271, inlinedAt: !767, atomGroup: 8, atomRank: 1)
!788 = !DILocation(line: 0, scope: !271, inlinedAt: !789)
!789 = distinct !DILocation(line: 208, column: 5, scope: !661)
!790 = !DILocation(line: 65, column: 14, scope: !282, inlinedAt: !789)
!791 = !DILocation(line: 65, column: 22, scope: !282, inlinedAt: !789)
!792 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !789, atomGroup: 3, atomRank: 2)
!793 = !DILocation(line: 65, column: 20, scope: !282, inlinedAt: !789, atomGroup: 3, atomRank: 1)
!794 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !789)
!795 = !DILocation(line: 66, column: 9, scope: !289, inlinedAt: !789)
!796 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !789)
!797 = !DILocation(line: 66, column: 26, scope: !289, inlinedAt: !789, atomGroup: 4, atomRank: 2)
!798 = !DILocation(line: 67, column: 29, scope: !289, inlinedAt: !789)
!799 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !789, atomGroup: 5, atomRank: 2)
!800 = !DILocation(line: 67, column: 26, scope: !289, inlinedAt: !789, atomGroup: 5, atomRank: 1)
!801 = !DILocation(line: 68, column: 5, scope: !289, inlinedAt: !789)
!802 = !DILocation(line: 69, column: 5, scope: !271, inlinedAt: !789)
!803 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !789, atomGroup: 6, atomRank: 2)
!804 = !DILocation(line: 69, column: 18, scope: !271, inlinedAt: !789, atomGroup: 6, atomRank: 1)
!805 = !DILocation(line: 70, column: 5, scope: !271, inlinedAt: !789)
!806 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !789)
!807 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !789, atomGroup: 7, atomRank: 2)
!808 = !DILocation(line: 70, column: 19, scope: !271, inlinedAt: !789, atomGroup: 7, atomRank: 1)
!809 = !DILocation(line: 71, column: 19, scope: !271, inlinedAt: !789, atomGroup: 8, atomRank: 1)
!810 = !DILocation(line: 209, column: 33, scope: !661)
!811 = !DILocation(line: 209, column: 5, scope: !661)
!812 = !DILocation(line: 210, column: 33, scope: !661)
!813 = !DILocation(line: 210, column: 5, scope: !661)
!814 = !DILocation(line: 211, column: 5, scope: !661)
!815 = !DILocation(line: 212, column: 9, scope: !816)
!816 = distinct !DILexicalBlock(scope: !661, file: !11, line: 212, column: 9)
!817 = !DILocation(line: 212, column: 9, scope: !816, atomGroup: 14, atomRank: 2)
!818 = !DILocation(line: 212, column: 9, scope: !816, atomGroup: 14, atomRank: 1)
!819 = !DILocation(line: 0, scope: !236, inlinedAt: !820)
!820 = distinct !DILocation(line: 213, column: 9, scope: !821)
!821 = distinct !DILexicalBlock(scope: !816, file: !11, line: 212, column: 35)
!822 = !DILocation(line: 52, column: 14, scope: !249, inlinedAt: !820)
!823 = !DILocation(line: 52, column: 22, scope: !249, inlinedAt: !820)
!824 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !820, atomGroup: 3, atomRank: 2)
!825 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !820, atomGroup: 3, atomRank: 1)
!826 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !820)
!827 = !DILocation(line: 53, column: 9, scope: !256, inlinedAt: !820)
!828 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !820)
!829 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !820, atomGroup: 4, atomRank: 2)
!830 = !DILocation(line: 54, column: 29, scope: !256, inlinedAt: !820)
!831 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !820, atomGroup: 5, atomRank: 2)
!832 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !820, atomGroup: 5, atomRank: 1)
!833 = !DILocation(line: 55, column: 5, scope: !256, inlinedAt: !820)
!834 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !820, atomGroup: 6, atomRank: 2)
!835 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !820, atomGroup: 6, atomRank: 1)
!836 = !DILocation(line: 57, column: 19, scope: !236, inlinedAt: !820, atomGroup: 7, atomRank: 1)
!837 = !DILocation(line: 0, scope: !236, inlinedAt: !838)
!838 = distinct !DILocation(line: 214, column: 9, scope: !821)
!839 = !DILocation(line: 52, column: 14, scope: !249, inlinedAt: !838)
!840 = !DILocation(line: 52, column: 22, scope: !249, inlinedAt: !838)
!841 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !838, atomGroup: 3, atomRank: 2)
!842 = !DILocation(line: 52, column: 20, scope: !249, inlinedAt: !838, atomGroup: 3, atomRank: 1)
!843 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !838)
!844 = !DILocation(line: 53, column: 9, scope: !256, inlinedAt: !838)
!845 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !838)
!846 = !DILocation(line: 53, column: 26, scope: !256, inlinedAt: !838, atomGroup: 4, atomRank: 2)
!847 = !DILocation(line: 54, column: 29, scope: !256, inlinedAt: !838)
!848 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !838, atomGroup: 5, atomRank: 2)
!849 = !DILocation(line: 54, column: 26, scope: !256, inlinedAt: !838, atomGroup: 5, atomRank: 1)
!850 = !DILocation(line: 55, column: 5, scope: !256, inlinedAt: !838)
!851 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !838, atomGroup: 6, atomRank: 2)
!852 = !DILocation(line: 56, column: 18, scope: !236, inlinedAt: !838, atomGroup: 6, atomRank: 1)
!853 = !DILocation(line: 57, column: 19, scope: !236, inlinedAt: !838, atomGroup: 7, atomRank: 1)
!854 = !DILocation(line: 215, column: 5, scope: !821)
!855 = !DILocation(line: 216, column: 1, scope: !661)
!856 = !DILocation(line: 216, column: 1, scope: !661, atomGroup: 15, atomRank: 1)
!857 = !DISubprogram(name: "BtlChar_Get", scope: !11, file: !11, line: 9, type: !858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!858 = !DISubroutineType(types: !859)
!859 = !{!14, !20}
!860 = !DISubprogram(name: "BtlChar_GetCount", scope: !11, file: !11, line: 188, type: !861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!861 = !DISubroutineType(types: !862)
!862 = !{!20}
!863 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !11, file: !11, line: 11, type: !864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!864 = !DISubroutineType(types: !865)
!865 = !{null, !20, !20, !683}
!866 = !DISubprogram(name: "ColSeg_Set", scope: !11, file: !11, line: 12, type: !867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!867 = !DISubroutineType(types: !868)
!868 = !{null, !869, !683, !683}
!869 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!870 = !DISubprogram(name: "StgCol_TraceSegment", scope: !11, file: !11, line: 13, type: !871, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!871 = !DISubroutineType(types: !872)
!872 = !{!20, !869}
!873 = distinct !DISubprogram(name: "BtlChar_SetOnceBit", scope: !11, file: !11, line: 219, type: !874, scopeLine: 219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !876, keyInstructions: true)
!874 = !DISubroutineType(types: !875)
!875 = !{null, !14, !20}
!876 = !{!877, !878}
!877 = !DILocalVariable(name: "chr", arg: 1, scope: !873, file: !11, line: 219, type: !14)
!878 = !DILocalVariable(name: "n", arg: 2, scope: !873, file: !11, line: 219, type: !20)
!879 = !DILocation(line: 0, scope: !873)
!880 = !DILocation(line: 220, column: 39, scope: !873)
!881 = !DILocation(line: 220, column: 33, scope: !873)
!882 = !DILocation(line: 220, column: 15, scope: !873)
!883 = !DILocation(line: 220, column: 22, scope: !873)
!884 = !DILocation(line: 220, column: 5, scope: !873)
!885 = !DILocation(line: 220, column: 28, scope: !873)
!886 = !DILocation(line: 220, column: 28, scope: !873, atomGroup: 1, atomRank: 2)
!887 = !DILocation(line: 220, column: 28, scope: !873, atomGroup: 1, atomRank: 1)
!888 = !DILocation(line: 221, column: 1, scope: !873, atomGroup: 2, atomRank: 1)
!889 = distinct !DISubprogram(name: "BtlChar_TestOnceBit", scope: !11, file: !11, line: 224, type: !890, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !892, keyInstructions: true)
!890 = !DISubroutineType(types: !891)
!891 = !{!20, !14, !20}
!892 = !{!893, !894, !895}
!893 = !DILocalVariable(name: "chr", arg: 1, scope: !889, file: !11, line: 224, type: !14)
!894 = !DILocalVariable(name: "n", arg: 2, scope: !889, file: !11, line: 224, type: !20)
!895 = !DILocalVariable(name: "m", scope: !889, file: !11, line: 225, type: !28)
!896 = !DILocation(line: 0, scope: !889)
!897 = !DILocation(line: 225, column: 20, scope: !889)
!898 = !DILocation(line: 227, column: 23, scope: !889)
!899 = !DILocation(line: 227, column: 30, scope: !889)
!900 = !DILocation(line: 227, column: 13, scope: !889)
!901 = !DILocation(line: 227, column: 41, scope: !889, atomGroup: 3, atomRank: 2)
!902 = !DILocation(line: 227, column: 5, scope: !889, atomGroup: 3, atomRank: 1)
!903 = distinct !DISubprogram(name: "BtlChar_SetFrameBits", scope: !11, file: !11, line: 231, type: !904, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !906, keyInstructions: true)
!904 = !DISubroutineType(types: !905)
!905 = !{null, !14, !85}
!906 = !{!907, !908}
!907 = !DILocalVariable(name: "chr", arg: 1, scope: !903, file: !11, line: 231, type: !14)
!908 = !DILocalVariable(name: "bits", arg: 2, scope: !903, file: !11, line: 231, type: !85)
!909 = !DILocation(line: 0, scope: !903)
!910 = !DILocation(line: 232, column: 10, scope: !903)
!911 = !DILocation(line: 232, column: 21, scope: !903)
!912 = !DILocation(line: 232, column: 21, scope: !903, atomGroup: 1, atomRank: 2)
!913 = !DILocation(line: 232, column: 21, scope: !903, atomGroup: 1, atomRank: 1)
!914 = !DILocation(line: 233, column: 1, scope: !903, atomGroup: 2, atomRank: 1)
!915 = distinct !DISubprogram(name: "BtlChar_RaiseFirstClash", scope: !11, file: !11, line: 236, type: !513, scopeLine: 236, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !916, keyInstructions: true)
!916 = !{!917, !918, !920, !925, !928}
!917 = !DILocalVariable(name: "chr", arg: 1, scope: !915, file: !11, line: 236, type: !14)
!918 = !DILocalVariable(name: "i", scope: !919, file: !11, line: 242, type: !20)
!919 = distinct !DILexicalBlock(scope: !915, file: !11, line: 238, column: 5)
!920 = !DILocalVariable(name: "__r2l3", scope: !921, file: !11, line: 245, type: !14)
!921 = distinct !DILexicalBlock(scope: !922, file: !11, line: 245, column: 18)
!922 = distinct !DILexicalBlock(scope: !923, file: !11, line: 245, column: 17)
!923 = distinct !DILexicalBlock(scope: !924, file: !11, line: 244, column: 50)
!924 = distinct !DILexicalBlock(scope: !919, file: !11, line: 244, column: 9)
!925 = !DILocalVariable(name: "__r2l4", scope: !926, file: !11, line: 251, type: !14)
!926 = distinct !DILexicalBlock(scope: !927, file: !11, line: 251, column: 11)
!927 = distinct !DILexicalBlock(scope: !915, file: !11, line: 251, column: 9)
!928 = !DILocalVariable(name: "__r2l5", scope: !929, file: !11, line: 251, type: !14)
!929 = distinct !DILexicalBlock(scope: !927, file: !11, line: 251, column: 92)
!930 = !DILocation(line: 0, scope: !915)
!931 = !DILocation(line: 0, scope: !919)
!932 = !DILocation(line: 244, column: 25, scope: !924)
!933 = !DILocation(line: 244, column: 23, scope: !924, atomGroup: 22, atomRank: 1)
!934 = !DILocation(line: 244, column: 9, scope: !919, atomGroup: 23, atomRank: 1)
!935 = !DILocation(line: 244, column: 46, scope: !924, atomGroup: 7, atomRank: 2)
!936 = !DILocation(line: 244, column: 23, scope: !924, atomGroup: 2, atomRank: 1)
!937 = !DILocation(line: 244, column: 9, scope: !919, atomGroup: 3, atomRank: 1)
!938 = distinct !{!938, !939, !940}
!939 = !DILocation(line: 244, column: 9, scope: !919)
!940 = !DILocation(line: 248, column: 9, scope: !919)
!941 = !DILocation(line: 245, column: 42, scope: !921, atomGroup: 4, atomRank: 2)
!942 = !DILocation(line: 0, scope: !921)
!943 = !DILocation(line: 0, scope: !889, inlinedAt: !944)
!944 = distinct !DILocation(line: 245, column: 59, scope: !921)
!945 = !DILocation(line: 227, column: 23, scope: !889, inlinedAt: !944)
!946 = !DILocation(line: 227, column: 13, scope: !889, inlinedAt: !944)
!947 = !DILocation(line: 227, column: 41, scope: !889, inlinedAt: !944, atomGroup: 3, atomRank: 2)
!948 = !DILocation(line: 245, column: 17, scope: !922, atomGroup: 5, atomRank: 2)
!949 = !DILocation(line: 245, column: 17, scope: !922, atomGroup: 5, atomRank: 1)
!950 = !DILocation(line: 251, column: 35, scope: !926, atomGroup: 9, atomRank: 2)
!951 = !DILocation(line: 0, scope: !926)
!952 = !DILocation(line: 0, scope: !889, inlinedAt: !953)
!953 = distinct !DILocation(line: 251, column: 52, scope: !926)
!954 = !DILocation(line: 227, column: 23, scope: !889, inlinedAt: !953)
!955 = !DILocation(line: 227, column: 13, scope: !889, inlinedAt: !953)
!956 = !DILocation(line: 227, column: 41, scope: !889, inlinedAt: !953, atomGroup: 3, atomRank: 2)
!957 = !DILocation(line: 251, column: 10, scope: !927, atomGroup: 10, atomRank: 2)
!958 = !DILocation(line: 251, column: 87, scope: !927, atomGroup: 10, atomRank: 1)
!959 = !DILocation(line: 251, column: 116, scope: !929, atomGroup: 11, atomRank: 2)
!960 = !DILocation(line: 0, scope: !929)
!961 = !DILocation(line: 0, scope: !889, inlinedAt: !962)
!962 = distinct !DILocation(line: 251, column: 133, scope: !929)
!963 = !DILocation(line: 227, column: 23, scope: !889, inlinedAt: !962)
!964 = !DILocation(line: 227, column: 13, scope: !889, inlinedAt: !962)
!965 = !DILocation(line: 227, column: 41, scope: !889, inlinedAt: !962, atomGroup: 3, atomRank: 2)
!966 = !DILocation(line: 251, column: 91, scope: !927, atomGroup: 12, atomRank: 2)
!967 = !DILocation(line: 251, column: 87, scope: !927, atomGroup: 12, atomRank: 1)
!968 = !DILocation(line: 0, scope: !873, inlinedAt: !969)
!969 = distinct !DILocation(line: 252, column: 9, scope: !970)
!970 = distinct !DILexicalBlock(scope: !927, file: !11, line: 251, column: 169)
!971 = !DILocation(line: 220, column: 15, scope: !873, inlinedAt: !969)
!972 = !DILocation(line: 220, column: 28, scope: !873, inlinedAt: !969)
!973 = !DILocation(line: 220, column: 28, scope: !873, inlinedAt: !969, atomGroup: 1, atomRank: 2)
!974 = !DILocation(line: 220, column: 28, scope: !873, inlinedAt: !969, atomGroup: 1, atomRank: 1)
!975 = !DILocation(line: 0, scope: !389, inlinedAt: !976)
!976 = distinct !DILocation(line: 253, column: 9, scope: !970)
!977 = !DILocation(line: 106, column: 14, scope: !400, inlinedAt: !976)
!978 = !DILocation(line: 106, column: 22, scope: !400, inlinedAt: !976)
!979 = !DILocation(line: 106, column: 20, scope: !400, inlinedAt: !976, atomGroup: 3, atomRank: 2)
!980 = !DILocation(line: 106, column: 20, scope: !400, inlinedAt: !976, atomGroup: 3, atomRank: 1)
!981 = !DILocation(line: 111, column: 19, scope: !389, inlinedAt: !976)
!982 = !DILocation(line: 107, column: 9, scope: !407, inlinedAt: !976)
!983 = !DILocation(line: 107, column: 27, scope: !407, inlinedAt: !976)
!984 = !DILocation(line: 107, column: 27, scope: !407, inlinedAt: !976, atomGroup: 4, atomRank: 2)
!985 = !DILocation(line: 108, column: 30, scope: !407, inlinedAt: !976)
!986 = !DILocation(line: 108, column: 27, scope: !407, inlinedAt: !976, atomGroup: 5, atomRank: 2)
!987 = !DILocation(line: 108, column: 27, scope: !407, inlinedAt: !976, atomGroup: 5, atomRank: 1)
!988 = !DILocation(line: 109, column: 23, scope: !407, inlinedAt: !976, atomGroup: 6, atomRank: 2)
!989 = !DILocation(line: 110, column: 5, scope: !407, inlinedAt: !976)
!990 = !DILocation(line: 111, column: 5, scope: !389, inlinedAt: !976)
!991 = !DILocation(line: 111, column: 19, scope: !389, inlinedAt: !976, atomGroup: 7, atomRank: 2)
!992 = !DILocation(line: 111, column: 19, scope: !389, inlinedAt: !976, atomGroup: 7, atomRank: 1)
!993 = !DILocation(line: 112, column: 19, scope: !389, inlinedAt: !976, atomGroup: 8, atomRank: 1)
!994 = !DILocation(line: 254, column: 29, scope: !970)
!995 = !DILocation(line: 254, column: 9, scope: !970)
!996 = !DILocation(line: 255, column: 5, scope: !970)
!997 = !DILocation(line: 256, column: 1, scope: !915, atomGroup: 13, atomRank: 1)
!998 = !DISubprogram(name: "BtlEvent_Raise", scope: !999, file: !999, line: 112, type: !1000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!999 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/src")
!1000 = !DISubroutineType(types: !1001)
!1001 = !{null, !20, !20}
