; ModuleID = '/src/src/battle/hud_0_c.c'
source_filename = "/src/src/battle/hud_0_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlMenuTex = type { [32 x i8], i32, i32, [8 x i8], i64, [8 x i8] }

@gProgress = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlText_DrawControls(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !16 {
    #dbg_value(ptr %0, !25, !DIExpression(), !39)
    #dbg_value(i32 %1, !26, !DIExpression(), !39)
    #dbg_value(i32 %2, !27, !DIExpression(), !39)
    #dbg_value(i32 %3, !28, !DIExpression(), !39)
    #dbg_value(i32 %4, !29, !DIExpression(), !39)
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !40
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2036, !dbg !41
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !42
    #dbg_value(i32 %8, !30, !DIExpression(), !39)
  %9 = tail call i32 @BtlMenu_GetDefaultPadType() #5, !dbg !43
    #dbg_value(i32 %9, !31, !DIExpression(), !39)
  tail call void @Font_PushStyle() #5, !dbg !44
  tail call void @Font_SetShadowMode(i32 noundef 2) #5, !dbg !45
  tail call void @Font_SetSpacing(i32 noundef 1, i32 noundef 4) #5, !dbg !46
  %10 = sub nsw i32 %2, %1, !dbg !47
  %11 = sdiv i32 %10, 2, !dbg !48
  %12 = add nsw i32 %11, %1, !dbg !49
  %13 = add nsw i32 %3, 14, !dbg !50
  tail call void @BtlMenu_DrawPart(ptr noundef %0, i32 noundef %12, i32 noundef %13, i32 noundef 256, i32 noundef 32, i32 noundef 0, i32 noundef 4, i32 noundef 1) #5, !dbg !51
  tail call void @Font_SetScale(float noundef 1.000000e+00) #5, !dbg !52
  tail call void @Font_SetColorRGBA(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #5, !dbg !53
  tail call void @Font_SetShadowColorRGBA(i32 noundef 0, i32 noundef 16, i32 noundef 16, i32 noundef 64) #5, !dbg !54
  %14 = tail call ptr @BtlMenu_GetControlsText(i32 noundef %9, i32 noundef %8) #5, !dbg !55
    #dbg_value(ptr %14, !32, !DIExpression(), !56)
  %15 = add nsw i32 %3, 42, !dbg !57
    #dbg_value(i32 %15, !37, !DIExpression(), !56)
  %16 = add nsw i32 %1, 16, !dbg !58
    #dbg_value(i32 %16, !38, !DIExpression(), !56)
  tail call void @Font_PrintAt(i32 noundef %16, i32 noundef %15, ptr noundef %14) #5, !dbg !59
  tail call void @Font_PopStyle() #5, !dbg !60
  ret void, !dbg !61
}

; Function Attrs: noimplicitfloat
declare !dbg !62 dso_local i32 @BtlMenu_GetDefaultPadType() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !66 dso_local void @Font_PushStyle() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !69 dso_local void @Font_SetShadowMode(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !72 dso_local void @Font_SetSpacing(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !75 dso_local void @BtlMenu_DrawPart(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !78 dso_local void @Font_SetScale(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !83 dso_local void @Font_SetColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !86 dso_local void @Font_SetShadowColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !87 dso_local ptr @BtlMenu_GetControlsText(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !90 dso_local void @Font_PrintAt(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !93 dso_local void @Font_PopStyle() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @BtlText_IsOnScreen(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !94 {
    #dbg_value(i32 %0, !98, !DIExpression(), !103)
    #dbg_value(i32 %1, !99, !DIExpression(), !103)
    #dbg_value(i32 %2, !100, !DIExpression(), !103)
    #dbg_value(i32 %3, !101, !DIExpression(), !103)
    #dbg_value(i32 0, !102, !DIExpression(), !103)
  %5 = icmp sgt i32 %0, 0, !dbg !104
  %6 = icmp slt i32 %2, 4096
  %7 = and i1 %5, %6, !dbg !106
  %8 = icmp sgt i32 %1, 0
  %9 = and i1 %8, %7, !dbg !106
  %10 = icmp slt i32 %3, 4096
  %11 = and i1 %10, %9, !dbg !106
  %12 = zext i1 %11 to i32, !dbg !106
    #dbg_value(i32 %12, !102, !DIExpression(), !103)
  ret i32 %12, !dbg !107
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlText_PutSprite(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !108 {
    #dbg_value(ptr %0, !114, !DIExpression(), !125)
    #dbg_value(i32 %1, !115, !DIExpression(), !125)
    #dbg_value(i32 %2, !116, !DIExpression(), !125)
    #dbg_value(i32 %3, !117, !DIExpression(), !125)
    #dbg_value(i32 %4, !118, !DIExpression(), !125)
    #dbg_value(i32 %5, !119, !DIExpression(), !125)
    #dbg_value(i32 %6, !120, !DIExpression(), !125)
    #dbg_value(i32 %7, !121, !DIExpression(), !125)
    #dbg_value(i32 %8, !122, !DIExpression(), !125)
    #dbg_value(i32 %9, !123, !DIExpression(), !125)
    #dbg_value(i32 %10, !124, !DIExpression(), !125)
    #dbg_value(i32 %1, !115, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !125)
    #dbg_value(i32 %3, !117, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !125)
    #dbg_value(i32 %2, !116, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !125)
    #dbg_value(i32 %4, !118, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !125)
    #dbg_value(i32 %1, !98, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !126)
    #dbg_value(i32 %2, !99, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !126)
    #dbg_value(i32 %3, !100, !DIExpression(DW_OP_plus_uconst, 1792, DW_OP_stack_value), !126)
    #dbg_value(i32 %4, !101, !DIExpression(DW_OP_plus_uconst, 1824, DW_OP_stack_value), !126)
    #dbg_value(i32 0, !102, !DIExpression(), !126)
  %12 = icmp slt i32 %1, -1791, !dbg !129
  %13 = icmp sgt i32 %3, 2303
  %14 = or i1 %12, %13
  %15 = icmp slt i32 %2, -1823
  %16 = or i1 %15, %14
  %17 = icmp sgt i32 %4, 2271
  %18 = or i1 %17, %16, !dbg !130
    #dbg_value(i1 %18, !102, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !126)
  br i1 %18, label %89, label %19, !dbg !131

19:                                               ; preds = %11
  %20 = add nsw i32 %4, 1824, !dbg !132
    #dbg_value(i32 %20, !118, !DIExpression(), !125)
    #dbg_value(i32 %20, !101, !DIExpression(), !126)
  %21 = add nsw i32 %2, 1824, !dbg !133
    #dbg_value(i32 %21, !116, !DIExpression(), !125)
    #dbg_value(i32 %21, !99, !DIExpression(), !126)
  %22 = add nsw i32 %3, 1792, !dbg !134
    #dbg_value(i32 %22, !117, !DIExpression(), !125)
    #dbg_value(i32 %22, !100, !DIExpression(), !126)
  %23 = add nsw i32 %1, 1792, !dbg !135
    #dbg_value(i32 %23, !115, !DIExpression(), !125)
    #dbg_value(i32 %23, !98, !DIExpression(), !126)
  %24 = load ptr addrspace(271), ptr %0, align 4, !dbg !136
  store i64 -8935141660703031295, ptr addrspace(271) %24, align 8, !dbg !138
  %25 = load ptr addrspace(271), ptr %0, align 4, !dbg !139
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !140
  store i64 1397954288, ptr addrspace(271) %26, align 8, !dbg !141
    #dbg_value(i32 %21, !116, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !125)
    #dbg_value(i32 %21, !116, !DIExpression(), !125)
  %27 = load ptr addrspace(271), ptr %0, align 4, !dbg !142
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !143
  store ptr addrspace(271) %28, ptr %0, align 4, !dbg !144
  store i64 342, ptr addrspace(271) %28, align 8, !dbg !145
  %29 = load ptr addrspace(271), ptr %0, align 4, !dbg !146
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !147
  store i64 0, ptr addrspace(271) %30, align 8, !dbg !148
  %31 = load ptr addrspace(271), ptr %0, align 4, !dbg !149
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 16, !dbg !150
  store ptr addrspace(271) %32, ptr %0, align 4, !dbg !151
    #dbg_value(i32 %10, !152, !DIExpression(), !179)
  %33 = tail call ptr @BtlMenu_GetWork() #5, !dbg !181
  %34 = load ptr addrspace(271), ptr %33, align 4, !dbg !182
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 16, !dbg !183
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !183
  %37 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %36, i32 %10, !dbg !184
    #dbg_value(ptr addrspace(271) %37, !157, !DIExpression(), !179)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 36, !dbg !185
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !186
    #dbg_value(i32 %39, !176, !DIExpression(), !179)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 32, !dbg !187
  %41 = load i32, ptr addrspace(271) %40, align 8, !dbg !188
    #dbg_value(i32 %41, !177, !DIExpression(), !179)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 48, !dbg !189
  %43 = load i64, ptr addrspace(271) %42, align 8, !dbg !190
    #dbg_value(i64 %43, !178, !DIExpression(), !179)
  %44 = add nsw i32 %39, 10752, !dbg !191
  %45 = zext i32 %44 to i64, !dbg !192
  %46 = shl i64 %45, 37, !dbg !193
    #dbg_value(i64 poison, !178, !DIExpression(), !179)
  %47 = add nsw i32 %41, 10816, !dbg !194
  %48 = sext i32 %47 to i64, !dbg !195
    #dbg_value(i64 poison, !178, !DIExpression(), !179)
  %49 = or i64 %43, %46, !dbg !196
  %50 = or i64 %49, %48, !dbg !196
  %51 = or i64 %50, 17179869184, !dbg !196
    #dbg_value(i64 %51, !178, !DIExpression(), !179)
  %52 = load ptr addrspace(271), ptr %0, align 4, !dbg !197
  store i64 %51, ptr addrspace(271) %52, align 8, !dbg !198
  %53 = zext i32 %9 to i64, !dbg !199
  %54 = or disjoint i64 %53, 4575657221408423936, !dbg !200
  %55 = load ptr addrspace(271), ptr %0, align 4, !dbg !201
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8, !dbg !202
  store i64 %54, ptr addrspace(271) %56, align 8, !dbg !203
  %57 = load ptr addrspace(271), ptr %0, align 4, !dbg !204
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !205
  store ptr addrspace(271) %58, ptr %0, align 4, !dbg !206
  %59 = sext i32 %5 to i64, !dbg !207
  %60 = shl nsw i64 %59, 4, !dbg !208
  %61 = sext i32 %6 to i64, !dbg !209
  %62 = shl nsw i64 %61, 20, !dbg !210
  %63 = or i64 %62, %60, !dbg !211
  store i64 %63, ptr addrspace(271) %58, align 8, !dbg !212
  %64 = zext nneg i32 %23 to i64, !dbg !213
  %65 = shl nuw nsw i64 %64, 4, !dbg !214
  %66 = zext nneg i32 %21 to i64, !dbg !215
  %67 = shl nuw nsw i64 %66, 20, !dbg !216
  %68 = or i64 %65, %67, !dbg !217
  %69 = or i64 %68, -68719476736, !dbg !217
  %70 = load ptr addrspace(271), ptr %0, align 4, !dbg !218
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8, !dbg !219
  store i64 %69, ptr addrspace(271) %71, align 8, !dbg !220
  %72 = load ptr addrspace(271), ptr %0, align 4, !dbg !221
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 16, !dbg !222
  store ptr addrspace(271) %73, ptr %0, align 4, !dbg !223
  %74 = sext i32 %7 to i64, !dbg !224
  %75 = shl nsw i64 %74, 4, !dbg !225
  %76 = sext i32 %8 to i64, !dbg !226
  %77 = shl nsw i64 %76, 20, !dbg !227
  %78 = or i64 %77, %75, !dbg !228
  store i64 %78, ptr addrspace(271) %73, align 8, !dbg !229
  %79 = sext i32 %22 to i64, !dbg !230
  %80 = shl nsw i64 %79, 4, !dbg !231
  %81 = sext i32 %20 to i64, !dbg !232
  %82 = shl nsw i64 %81, 20, !dbg !233
  %83 = or i64 %80, %82, !dbg !234
  %84 = or i64 %83, -68719476736, !dbg !234
  %85 = load ptr addrspace(271), ptr %0, align 4, !dbg !235
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 8, !dbg !236
  store i64 %84, ptr addrspace(271) %86, align 8, !dbg !237
  %87 = load ptr addrspace(271), ptr %0, align 4, !dbg !238
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 16, !dbg !239
  store ptr addrspace(271) %88, ptr %0, align 4, !dbg !240
  br label %89, !dbg !241

89:                                               ; preds = %19, %11
  ret void, !dbg !242
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i64 17179869184, 0) i64 @BtlText_GetTex0(i32 noundef %0) local_unnamed_addr #0 !dbg !153 {
    #dbg_value(i32 %0, !152, !DIExpression(), !243)
  %2 = tail call ptr @BtlMenu_GetWork() #5, !dbg !244
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !245
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !246
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !246
  %6 = getelementptr inbounds %struct.BtlMenuTex, ptr addrspace(271) %5, i32 %0, !dbg !247
    #dbg_value(ptr addrspace(271) %6, !157, !DIExpression(), !243)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !248
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !249
    #dbg_value(i32 %8, !176, !DIExpression(), !243)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !250
  %10 = load i32, ptr addrspace(271) %9, align 8, !dbg !251
    #dbg_value(i32 %10, !177, !DIExpression(), !243)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !252
  %12 = load i64, ptr addrspace(271) %11, align 8, !dbg !253
    #dbg_value(i64 %12, !178, !DIExpression(), !243)
  %13 = add nsw i32 %8, 10752, !dbg !254
  %14 = zext i32 %13 to i64, !dbg !255
  %15 = shl i64 %14, 37, !dbg !256
    #dbg_value(i64 poison, !178, !DIExpression(), !243)
  %16 = add nsw i32 %10, 10816, !dbg !257
  %17 = sext i32 %16 to i64, !dbg !258
    #dbg_value(i64 poison, !178, !DIExpression(), !243)
  %18 = or i64 %12, %15, !dbg !259
  %19 = or i64 %18, %17, !dbg !260
  %20 = or i64 %19, 17179869184, !dbg !260
    #dbg_value(i64 %20, !178, !DIExpression(), !243)
  ret i64 %20, !dbg !261
}

; Function Attrs: noimplicitfloat
declare !dbg !262 dso_local ptr @BtlMenu_GetWork() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlText_PutScissor(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #3 !dbg !352 {
    #dbg_value(ptr %0, !354, !DIExpression(), !359)
    #dbg_value(i32 %1, !355, !DIExpression(), !359)
    #dbg_value(i32 %2, !356, !DIExpression(), !359)
    #dbg_value(i32 %3, !357, !DIExpression(), !359)
    #dbg_value(i32 %4, !358, !DIExpression(), !359)
  %6 = load ptr addrspace(271), ptr %0, align 4, !dbg !360
  store i64 1152921504606879745, ptr addrspace(271) %6, align 8, !dbg !361
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !362
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !363
  store i64 14, ptr addrspace(271) %8, align 8, !dbg !364
  %9 = load ptr addrspace(271), ptr %0, align 4, !dbg !365
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !366
  store ptr addrspace(271) %10, ptr %0, align 4, !dbg !367
  %11 = sext i32 %1 to i64, !dbg !368
  %12 = sext i32 %3 to i64, !dbg !369
  %13 = shl nsw i64 %12, 16, !dbg !370
  %14 = sext i32 %2 to i64, !dbg !371
  %15 = shl nsw i64 %14, 32, !dbg !372
  %16 = zext i32 %4 to i64, !dbg !373
  %17 = shl i64 %16, 48, !dbg !374
  %18 = or i64 %15, %11, !dbg !375
  %19 = or i64 %18, %13, !dbg !376
  %20 = or i64 %19, %17, !dbg !377
  store i64 %20, ptr addrspace(271) %10, align 8, !dbg !378
  %21 = load ptr addrspace(271), ptr %0, align 4, !dbg !379
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !380
  store i64 64, ptr addrspace(271) %22, align 8, !dbg !381
  %23 = load ptr addrspace(271), ptr %0, align 4, !dbg !382
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !383
  store ptr addrspace(271) %24, ptr %0, align 4, !dbg !384
  ret void, !dbg !385
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @BtlText_IsNewline(i16 noundef %0) local_unnamed_addr #2 !dbg !386 {
    #dbg_value(i16 %0, !390, !DIExpression(), !392)
    #dbg_value(i32 0, !391, !DIExpression(), !392)
  %2 = icmp eq i16 %0, 10, !dbg !393
  %3 = icmp eq i16 %0, 13
  %4 = or i1 %2, %3, !dbg !395
  %5 = zext i1 %4 to i32, !dbg !395
    #dbg_value(i32 %5, !391, !DIExpression(), !392)
  ret i32 %5, !dbg !396
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local ptr @BtlText_NextLine(ptr noundef readonly captures(ret: address, provenance) %0) local_unnamed_addr #4 !dbg !397 {
    #dbg_value(ptr %0, !401, !DIExpression(), !402)
  br label %2, !dbg !403

2:                                                ; preds = %7, %1
  %3 = phi ptr [ %0, %1 ], [ %8, %7 ]
    #dbg_value(ptr %3, !401, !DIExpression(), !402)
  %4 = load i16, ptr %3, align 2, !dbg !404
  switch i16 %4, label %7 [
    i16 0, label %9
    i16 13, label %5
    i16 10, label %5
  ], !dbg !405

5:                                                ; preds = %2, %2
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 2, !dbg !406
    #dbg_value(ptr %6, !401, !DIExpression(), !402)
  br label %9, !dbg !410

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 2, !dbg !411
    #dbg_value(ptr %8, !401, !DIExpression(), !402)
  br label %2, !dbg !403, !llvm.loop !412

9:                                                ; preds = %2, %5
  %10 = phi ptr [ %6, %5 ], [ %3, %2 ]
    #dbg_value(ptr %10, !401, !DIExpression(), !402)
  ret ptr %10, !dbg !414
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!8, !9, !10, !11, !12, !13, !14}
!llvm.ident = !{!15}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/hud_0_c.c", directory: "/src")
!2 = !{!3, !6}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !4, line: 19, baseType: !7)
!7 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!15 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!16 = distinct !DISubprogram(name: "BtlText_DrawControls", scope: !17, file: !17, line: 33, type: !18, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !24, keyInstructions: true)
!17 = !DIFile(filename: "src/battle/hud_0_c.c", directory: "/src")
!18 = !DISubroutineType(types: !19)
!19 = !{null, !20, !22, !22, !22, !22}
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !23)
!23 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!24 = !{!25, !26, !27, !28, !29, !30, !31, !32, !37, !38}
!25 = !DILocalVariable(name: "pkt", arg: 1, scope: !16, file: !17, line: 33, type: !20)
!26 = !DILocalVariable(name: "x0", arg: 2, scope: !16, file: !17, line: 33, type: !22)
!27 = !DILocalVariable(name: "x1", arg: 3, scope: !16, file: !17, line: 33, type: !22)
!28 = !DILocalVariable(name: "y0", arg: 4, scope: !16, file: !17, line: 33, type: !22)
!29 = !DILocalVariable(name: "y1", arg: 5, scope: !16, file: !17, line: 33, type: !22)
!30 = !DILocalVariable(name: "config", scope: !16, file: !17, line: 34, type: !22)
!31 = !DILocalVariable(name: "padType", scope: !16, file: !17, line: 35, type: !22)
!32 = !DILocalVariable(name: "__r2l1", scope: !33, file: !17, line: 44, type: !34)
!33 = distinct !DILexicalBlock(scope: !16, file: !17, line: 44, column: 6)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !36)
!36 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!37 = !DILocalVariable(name: "__r2l2", scope: !33, file: !17, line: 44, type: !23)
!38 = !DILocalVariable(name: "__r2l3", scope: !33, file: !17, line: 44, type: !23)
!39 = !DILocation(line: 0, scope: !16)
!40 = !DILocation(line: 34, column: 18, scope: !16)
!41 = !DILocation(line: 34, column: 29, scope: !16)
!42 = !DILocation(line: 34, column: 29, scope: !16, atomGroup: 1, atomRank: 2)
!43 = !DILocation(line: 35, column: 19, scope: !16, atomGroup: 2, atomRank: 2)
!44 = !DILocation(line: 37, column: 5, scope: !16)
!45 = !DILocation(line: 38, column: 5, scope: !16)
!46 = !DILocation(line: 39, column: 5, scope: !16)
!47 = !DILocation(line: 40, column: 36, scope: !16)
!48 = !DILocation(line: 40, column: 42, scope: !16)
!49 = !DILocation(line: 40, column: 30, scope: !16)
!50 = !DILocation(line: 40, column: 50, scope: !16)
!51 = !DILocation(line: 40, column: 5, scope: !16)
!52 = !DILocation(line: 41, column: 5, scope: !16)
!53 = !DILocation(line: 42, column: 5, scope: !16)
!54 = !DILocation(line: 43, column: 5, scope: !16)
!55 = !DILocation(line: 44, column: 30, scope: !33, atomGroup: 3, atomRank: 2)
!56 = !DILocation(line: 0, scope: !33)
!57 = !DILocation(line: 44, column: 98, scope: !33, atomGroup: 4, atomRank: 2)
!58 = !DILocation(line: 44, column: 132, scope: !33, atomGroup: 5, atomRank: 2)
!59 = !DILocation(line: 44, column: 141, scope: !33)
!60 = !DILocation(line: 45, column: 5, scope: !16)
!61 = !DILocation(line: 46, column: 1, scope: !16, atomGroup: 6, atomRank: 1)
!62 = !DISubprogram(name: "BtlMenu_GetDefaultPadType", scope: !63, file: !63, line: 151, type: !64, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!63 = !DIFile(filename: "include/battle/hud_0.h", directory: "/src")
!64 = !DISubroutineType(types: !65)
!65 = !{!22}
!66 = !DISubprogram(name: "Font_PushStyle", scope: !17, file: !17, line: 22, type: !67, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!67 = !DISubroutineType(types: !68)
!68 = !{null}
!69 = !DISubprogram(name: "Font_SetShadowMode", scope: !17, file: !17, line: 26, type: !70, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!70 = !DISubroutineType(types: !71)
!71 = !{null, !22}
!72 = !DISubprogram(name: "Font_SetSpacing", scope: !17, file: !17, line: 25, type: !73, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !22, !22}
!75 = !DISubprogram(name: "BtlMenu_DrawPart", scope: !63, file: !63, line: 162, type: !76, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!76 = !DISubroutineType(types: !77)
!77 = !{null, !20, !22, !22, !22, !22, !22, !22, !22}
!78 = !DISubprogram(name: "Font_SetScale", scope: !17, file: !17, line: 24, type: !79, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!79 = !DISubroutineType(types: !80)
!80 = !{null, !81}
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !82)
!82 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!83 = !DISubprogram(name: "Font_SetColorRGBA", scope: !17, file: !17, line: 27, type: !84, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!84 = !DISubroutineType(types: !85)
!85 = !{null, !22, !22, !22, !22}
!86 = !DISubprogram(name: "Font_SetShadowColorRGBA", scope: !17, file: !17, line: 28, type: !84, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!87 = !DISubprogram(name: "BtlMenu_GetControlsText", scope: !63, file: !63, line: 156, type: !88, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!88 = !DISubroutineType(types: !89)
!89 = !{!34, !22, !22}
!90 = !DISubprogram(name: "Font_PrintAt", scope: !17, file: !17, line: 29, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!91 = !DISubroutineType(types: !92)
!92 = !{null, !22, !22, !34}
!93 = !DISubprogram(name: "Font_PopStyle", scope: !17, file: !17, line: 23, type: !67, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!94 = distinct !DISubprogram(name: "BtlText_IsOnScreen", scope: !17, file: !17, line: 49, type: !95, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !97, keyInstructions: true)
!95 = !DISubroutineType(types: !96)
!96 = !{!22, !22, !22, !22, !22}
!97 = !{!98, !99, !100, !101, !102}
!98 = !DILocalVariable(name: "x0", arg: 1, scope: !94, file: !17, line: 49, type: !22)
!99 = !DILocalVariable(name: "y0", arg: 2, scope: !94, file: !17, line: 49, type: !22)
!100 = !DILocalVariable(name: "x1", arg: 3, scope: !94, file: !17, line: 49, type: !22)
!101 = !DILocalVariable(name: "y1", arg: 4, scope: !94, file: !17, line: 49, type: !22)
!102 = !DILocalVariable(name: "result", scope: !94, file: !17, line: 50, type: !22)
!103 = !DILocation(line: 0, scope: !94)
!104 = !DILocation(line: 52, column: 12, scope: !105, atomGroup: 2, atomRank: 2)
!105 = distinct !DILexicalBlock(scope: !94, file: !17, line: 52, column: 9)
!106 = !DILocation(line: 52, column: 16, scope: !105, atomGroup: 2, atomRank: 1)
!107 = !DILocation(line: 55, column: 5, scope: !94, atomGroup: 8, atomRank: 1)
!108 = distinct !DISubprogram(name: "BtlText_PutSprite", scope: !17, file: !17, line: 80, type: !109, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !113, keyInstructions: true)
!109 = !DISubroutineType(types: !110)
!110 = !{null, !20, !22, !22, !22, !22, !22, !22, !22, !22, !111, !22}
!111 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !112)
!112 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!113 = !{!114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124}
!114 = !DILocalVariable(name: "pkt", arg: 1, scope: !108, file: !17, line: 80, type: !20)
!115 = !DILocalVariable(name: "x0", arg: 2, scope: !108, file: !17, line: 80, type: !22)
!116 = !DILocalVariable(name: "y0", arg: 3, scope: !108, file: !17, line: 80, type: !22)
!117 = !DILocalVariable(name: "x1", arg: 4, scope: !108, file: !17, line: 80, type: !22)
!118 = !DILocalVariable(name: "y1", arg: 5, scope: !108, file: !17, line: 80, type: !22)
!119 = !DILocalVariable(name: "u0", arg: 6, scope: !108, file: !17, line: 80, type: !22)
!120 = !DILocalVariable(name: "v0", arg: 7, scope: !108, file: !17, line: 80, type: !22)
!121 = !DILocalVariable(name: "u1", arg: 8, scope: !108, file: !17, line: 80, type: !22)
!122 = !DILocalVariable(name: "v1", arg: 9, scope: !108, file: !17, line: 80, type: !22)
!123 = !DILocalVariable(name: "color", arg: 10, scope: !108, file: !17, line: 80, type: !111)
!124 = !DILocalVariable(name: "part", arg: 11, scope: !108, file: !17, line: 81, type: !22)
!125 = !DILocation(line: 0, scope: !108)
!126 = !DILocation(line: 0, scope: !94, inlinedAt: !127)
!127 = distinct !DILocation(line: 86, column: 9, scope: !128)
!128 = distinct !DILexicalBlock(scope: !108, file: !17, line: 86, column: 9)
!129 = !DILocation(line: 52, column: 12, scope: !105, inlinedAt: !127, atomGroup: 2, atomRank: 2)
!130 = !DILocation(line: 86, column: 9, scope: !128, atomGroup: 5, atomRank: 2)
!131 = !DILocation(line: 86, column: 9, scope: !128, atomGroup: 5, atomRank: 1)
!132 = !DILocation(line: 85, column: 8, scope: !108, atomGroup: 4, atomRank: 2)
!133 = !DILocation(line: 84, column: 8, scope: !108, atomGroup: 3, atomRank: 2)
!134 = !DILocation(line: 83, column: 8, scope: !108, atomGroup: 2, atomRank: 2)
!135 = !DILocation(line: 82, column: 8, scope: !108, atomGroup: 1, atomRank: 2)
!136 = !DILocation(line: 87, column: 10, scope: !137)
!137 = distinct !DILexicalBlock(scope: !128, file: !17, line: 86, column: 45)
!138 = !DILocation(line: 87, column: 19, scope: !137, atomGroup: 6, atomRank: 1)
!139 = !DILocation(line: 88, column: 10, scope: !137)
!140 = !DILocation(line: 88, column: 9, scope: !137)
!141 = !DILocation(line: 88, column: 19, scope: !137, atomGroup: 7, atomRank: 1)
!142 = !DILocation(line: 91, column: 14, scope: !137)
!143 = !DILocation(line: 91, column: 14, scope: !137, atomGroup: 10, atomRank: 2)
!144 = !DILocation(line: 91, column: 14, scope: !137, atomGroup: 10, atomRank: 1)
!145 = !DILocation(line: 92, column: 19, scope: !137, atomGroup: 11, atomRank: 1)
!146 = !DILocation(line: 93, column: 10, scope: !137)
!147 = !DILocation(line: 93, column: 9, scope: !137)
!148 = !DILocation(line: 93, column: 19, scope: !137, atomGroup: 12, atomRank: 1)
!149 = !DILocation(line: 94, column: 14, scope: !137)
!150 = !DILocation(line: 94, column: 14, scope: !137, atomGroup: 13, atomRank: 2)
!151 = !DILocation(line: 94, column: 14, scope: !137, atomGroup: 13, atomRank: 1)
!152 = !DILocalVariable(name: "part", arg: 1, scope: !153, file: !17, line: 108, type: !22)
!153 = distinct !DISubprogram(name: "BtlText_GetTex0", scope: !17, file: !17, line: 108, type: !154, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !156, keyInstructions: true)
!154 = !DISubroutineType(types: !155)
!155 = !{!3, !22}
!156 = !{!152, !157, !176, !177, !178}
!157 = !DILocalVariable(name: "t", scope: !153, file: !17, line: 109, type: !158)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuTex", file: !63, line: 99, baseType: !160)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuTex", file: !63, line: 92, size: 512, elements: !161)
!161 = !{!162, !168, !169, !170, !174, !175}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !160, file: !63, line: 93, baseType: !163, size: 256)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !164, size: 256, elements: !166)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !165)
!165 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!166 = !{!167}
!167 = !DISubrange(count: 32)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !160, file: !63, line: 94, baseType: !22, size: 32, offset: 256)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !160, file: !63, line: 95, baseType: !22, size: 32, offset: 288)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !160, file: !63, line: 96, baseType: !171, size: 64, offset: 320)
!171 = !DICompositeType(tag: DW_TAG_array_type, baseType: !164, size: 64, elements: !172)
!172 = !{!173}
!173 = !DISubrange(count: 8)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !160, file: !63, line: 97, baseType: !3, size: 64, offset: 384)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !160, file: !63, line: 98, baseType: !171, size: 64, offset: 448)
!176 = !DILocalVariable(name: "cbp", scope: !153, file: !17, line: 110, type: !22)
!177 = !DILocalVariable(name: "tbp", scope: !153, file: !17, line: 111, type: !22)
!178 = !DILocalVariable(name: "tex0", scope: !153, file: !17, line: 112, type: !3)
!179 = !DILocation(line: 0, scope: !153, inlinedAt: !180)
!180 = distinct !DILocation(line: 95, column: 21, scope: !137)
!181 = !DILocation(line: 109, column: 38, scope: !153, inlinedAt: !180)
!182 = !DILocation(line: 109, column: 57, scope: !153, inlinedAt: !180)
!183 = !DILocation(line: 109, column: 62, scope: !153, inlinedAt: !180)
!184 = !DILocation(line: 109, column: 38, scope: !153, inlinedAt: !180, atomGroup: 1, atomRank: 2)
!185 = !DILocation(line: 110, column: 18, scope: !153, inlinedAt: !180)
!186 = !DILocation(line: 110, column: 18, scope: !153, inlinedAt: !180, atomGroup: 2, atomRank: 2)
!187 = !DILocation(line: 111, column: 18, scope: !153, inlinedAt: !180)
!188 = !DILocation(line: 111, column: 18, scope: !153, inlinedAt: !180, atomGroup: 3, atomRank: 2)
!189 = !DILocation(line: 112, column: 19, scope: !153, inlinedAt: !180)
!190 = !DILocation(line: 112, column: 19, scope: !153, inlinedAt: !180, atomGroup: 4, atomRank: 2)
!191 = !DILocation(line: 114, column: 23, scope: !153, inlinedAt: !180)
!192 = !DILocation(line: 114, column: 13, scope: !153, inlinedAt: !180)
!193 = !DILocation(line: 114, column: 33, scope: !153, inlinedAt: !180)
!194 = !DILocation(line: 115, column: 17, scope: !153, inlinedAt: !180)
!195 = !DILocation(line: 115, column: 13, scope: !153, inlinedAt: !180)
!196 = !DILocation(line: 116, column: 10, scope: !153, inlinedAt: !180, atomGroup: 7, atomRank: 2)
!197 = !DILocation(line: 95, column: 10, scope: !137)
!198 = !DILocation(line: 95, column: 19, scope: !137, atomGroup: 14, atomRank: 1)
!199 = !DILocation(line: 96, column: 21, scope: !137)
!200 = !DILocation(line: 96, column: 32, scope: !137, atomGroup: 15, atomRank: 2)
!201 = !DILocation(line: 96, column: 10, scope: !137)
!202 = !DILocation(line: 96, column: 9, scope: !137)
!203 = !DILocation(line: 96, column: 19, scope: !137, atomGroup: 15, atomRank: 1)
!204 = !DILocation(line: 97, column: 14, scope: !137)
!205 = !DILocation(line: 97, column: 14, scope: !137, atomGroup: 16, atomRank: 2)
!206 = !DILocation(line: 97, column: 14, scope: !137, atomGroup: 16, atomRank: 1)
!207 = !DILocation(line: 98, column: 22, scope: !137)
!208 = !DILocation(line: 98, column: 30, scope: !137)
!209 = !DILocation(line: 98, column: 39, scope: !137)
!210 = !DILocation(line: 98, column: 47, scope: !137)
!211 = !DILocation(line: 98, column: 36, scope: !137, atomGroup: 17, atomRank: 2)
!212 = !DILocation(line: 98, column: 19, scope: !137, atomGroup: 17, atomRank: 1)
!213 = !DILocation(line: 99, column: 22, scope: !137)
!214 = !DILocation(line: 99, column: 30, scope: !137)
!215 = !DILocation(line: 99, column: 39, scope: !137)
!216 = !DILocation(line: 99, column: 47, scope: !137)
!217 = !DILocation(line: 99, column: 54, scope: !137, atomGroup: 18, atomRank: 2)
!218 = !DILocation(line: 99, column: 10, scope: !137)
!219 = !DILocation(line: 99, column: 9, scope: !137)
!220 = !DILocation(line: 99, column: 19, scope: !137, atomGroup: 18, atomRank: 1)
!221 = !DILocation(line: 100, column: 14, scope: !137)
!222 = !DILocation(line: 100, column: 14, scope: !137, atomGroup: 19, atomRank: 2)
!223 = !DILocation(line: 100, column: 14, scope: !137, atomGroup: 19, atomRank: 1)
!224 = !DILocation(line: 101, column: 22, scope: !137)
!225 = !DILocation(line: 101, column: 30, scope: !137)
!226 = !DILocation(line: 101, column: 39, scope: !137)
!227 = !DILocation(line: 101, column: 47, scope: !137)
!228 = !DILocation(line: 101, column: 36, scope: !137, atomGroup: 20, atomRank: 2)
!229 = !DILocation(line: 101, column: 19, scope: !137, atomGroup: 20, atomRank: 1)
!230 = !DILocation(line: 102, column: 22, scope: !137)
!231 = !DILocation(line: 102, column: 30, scope: !137)
!232 = !DILocation(line: 102, column: 39, scope: !137)
!233 = !DILocation(line: 102, column: 47, scope: !137)
!234 = !DILocation(line: 102, column: 54, scope: !137, atomGroup: 21, atomRank: 2)
!235 = !DILocation(line: 102, column: 10, scope: !137)
!236 = !DILocation(line: 102, column: 9, scope: !137)
!237 = !DILocation(line: 102, column: 19, scope: !137, atomGroup: 21, atomRank: 1)
!238 = !DILocation(line: 103, column: 14, scope: !137)
!239 = !DILocation(line: 103, column: 14, scope: !137, atomGroup: 22, atomRank: 2)
!240 = !DILocation(line: 103, column: 14, scope: !137, atomGroup: 22, atomRank: 1)
!241 = !DILocation(line: 104, column: 5, scope: !137)
!242 = !DILocation(line: 105, column: 1, scope: !108, atomGroup: 23, atomRank: 1)
!243 = !DILocation(line: 0, scope: !153)
!244 = !DILocation(line: 109, column: 38, scope: !153)
!245 = !DILocation(line: 109, column: 57, scope: !153)
!246 = !DILocation(line: 109, column: 62, scope: !153)
!247 = !DILocation(line: 109, column: 38, scope: !153, atomGroup: 1, atomRank: 2)
!248 = !DILocation(line: 110, column: 18, scope: !153)
!249 = !DILocation(line: 110, column: 18, scope: !153, atomGroup: 2, atomRank: 2)
!250 = !DILocation(line: 111, column: 18, scope: !153)
!251 = !DILocation(line: 111, column: 18, scope: !153, atomGroup: 3, atomRank: 2)
!252 = !DILocation(line: 112, column: 19, scope: !153)
!253 = !DILocation(line: 112, column: 19, scope: !153, atomGroup: 4, atomRank: 2)
!254 = !DILocation(line: 114, column: 23, scope: !153)
!255 = !DILocation(line: 114, column: 13, scope: !153)
!256 = !DILocation(line: 114, column: 33, scope: !153)
!257 = !DILocation(line: 115, column: 17, scope: !153)
!258 = !DILocation(line: 115, column: 13, scope: !153)
!259 = !DILocation(line: 115, column: 10, scope: !153, atomGroup: 6, atomRank: 2)
!260 = !DILocation(line: 116, column: 10, scope: !153, atomGroup: 7, atomRank: 2)
!261 = !DILocation(line: 117, column: 5, scope: !153, atomGroup: 9, atomRank: 1)
!262 = !DISubprogram(name: "BtlMenu_GetWork", scope: !63, file: !63, line: 174, type: !263, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!263 = !DISubroutineType(types: !264)
!264 = !{!265}
!265 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !266, size: 64)
!266 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuWork", file: !63, line: 127, baseType: !267)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuWork", file: !63, line: 117, size: 2304, elements: !268)
!268 = !{!269, !279, !280, !281, !282, !283, !336, !338, !339}
!269 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !267, file: !63, line: 118, baseType: !270, size: 32)
!270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !271, size: 32)
!271 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuTexFile", file: !63, line: 105, baseType: !272)
!272 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuTexFile", file: !63, line: 102, size: 160, elements: !273)
!273 = !{!274, !278}
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !272, file: !63, line: 103, baseType: !275, size: 128)
!275 = !DICompositeType(tag: DW_TAG_array_type, baseType: !164, size: 128, elements: !276)
!276 = !{!277}
!277 = !DISubrange(count: 16)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !272, file: !63, line: 104, baseType: !158, size: 32, offset: 128)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "skillList", scope: !267, file: !63, line: 119, baseType: !22, size: 32, offset: 32)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !267, file: !63, line: 120, baseType: !22, size: 32, offset: 64)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !267, file: !63, line: 121, baseType: !22, size: 32, offset: 96)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "padType", scope: !267, file: !63, line: 122, baseType: !22, size: 32, offset: 128)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !267, file: !63, line: 123, baseType: !284, size: 32, offset: 160)
!284 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !285, size: 32)
!285 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenu", file: !63, line: 21, baseType: !286)
!286 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenu", file: !63, line: 74, size: 416, elements: !287)
!287 = !{!288, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335}
!288 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !286, file: !63, line: 75, baseType: !289, size: 32)
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 32)
!290 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuItem", file: !63, line: 72, baseType: !291)
!291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuItem", file: !63, line: 59, size: 384, elements: !292)
!292 = !{!293, !299, !300, !301, !315, !316, !317, !318, !319, !320, !321, !322}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !291, file: !63, line: 60, baseType: !294, size: 32)
!294 = !DICompositeType(tag: DW_TAG_array_type, baseType: !295, size: 32, elements: !297)
!295 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !296)
!296 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!297 = !{!298}
!298 = !DISubrange(count: 2)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !291, file: !63, line: 61, baseType: !22, size: 32, offset: 32)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "sub", scope: !291, file: !63, line: 62, baseType: !284, size: 32, offset: 64)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !291, file: !63, line: 63, baseType: !302, size: 32, offset: 96)
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuFunc", file: !63, line: 32, baseType: !303)
!303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !304, size: 32)
!304 = !DISubroutineType(types: !305)
!305 = !{!22, !306}
!306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !307, size: 64)
!307 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuEvent", file: !63, line: 30, baseType: !308)
!308 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuEvent", file: !63, line: 24, size: 160, elements: !309)
!309 = !{!310, !311, !312, !313, !314}
!310 = !DIDerivedType(tag: DW_TAG_member, name: "menu", scope: !308, file: !63, line: 25, baseType: !284, size: 32)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !308, file: !63, line: 26, baseType: !22, size: 32, offset: 32)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !308, file: !63, line: 27, baseType: !22, size: 32, offset: 64)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !308, file: !63, line: 28, baseType: !22, size: 32, offset: 96)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "selected", scope: !308, file: !63, line: 29, baseType: !22, size: 32, offset: 128)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !291, file: !63, line: 64, baseType: !22, size: 32, offset: 128)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !291, file: !63, line: 65, baseType: !22, size: 32, offset: 160)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !291, file: !63, line: 66, baseType: !22, size: 32, offset: 192)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "disabled", scope: !291, file: !63, line: 67, baseType: !22, size: 32, offset: 224)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !291, file: !63, line: 68, baseType: !22, size: 32, offset: 256)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "called", scope: !291, file: !63, line: 69, baseType: !22, size: 32, offset: 288)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "selected", scope: !291, file: !63, line: 70, baseType: !22, size: 32, offset: 320)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "picked", scope: !291, file: !63, line: 71, baseType: !22, size: 32, offset: 352)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !286, file: !63, line: 76, baseType: !22, size: 32, offset: 32)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !286, file: !63, line: 77, baseType: !81, size: 32, offset: 64)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "padX", scope: !286, file: !63, line: 78, baseType: !295, size: 16, offset: 96)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "padY", scope: !286, file: !63, line: 79, baseType: !295, size: 16, offset: 112)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !286, file: !63, line: 80, baseType: !22, size: 32, offset: 128)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !286, file: !63, line: 81, baseType: !22, size: 32, offset: 160)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !286, file: !63, line: 82, baseType: !22, size: 32, offset: 192)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !286, file: !63, line: 83, baseType: !22, size: 32, offset: 224)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !286, file: !63, line: 84, baseType: !81, size: 32, offset: 256)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !286, file: !63, line: 85, baseType: !81, size: 32, offset: 288)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "dw", scope: !286, file: !63, line: 86, baseType: !81, size: 32, offset: 320)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "dh", scope: !286, file: !63, line: 87, baseType: !81, size: 32, offset: 352)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !286, file: !63, line: 88, baseType: !22, size: 32, offset: 384)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !267, file: !63, line: 124, baseType: !337, size: 32, offset: 192)
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "text2", scope: !267, file: !63, line: 125, baseType: !337, size: 32, offset: 224)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !267, file: !63, line: 126, baseType: !340, size: 2048, offset: 256)
!340 = !DICompositeType(tag: DW_TAG_array_type, baseType: !341, size: 2048, elements: !297)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuList", file: !63, line: 114, baseType: !342)
!342 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuList", file: !63, line: 108, size: 1024, elements: !343)
!343 = !{!344, !345, !349, !350, !351}
!344 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !342, file: !63, line: 109, baseType: !22, size: 32)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !342, file: !63, line: 110, baseType: !346, size: 320, offset: 32)
!346 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 320, elements: !347)
!347 = !{!348}
!348 = !DISubrange(count: 10)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !342, file: !63, line: 111, baseType: !22, size: 32, offset: 352)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !342, file: !63, line: 112, baseType: !346, size: 320, offset: 384)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !342, file: !63, line: 113, baseType: !346, size: 320, offset: 704)
!352 = distinct !DISubprogram(name: "BtlText_PutScissor", scope: !17, file: !17, line: 121, type: !18, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !353, keyInstructions: true)
!353 = !{!354, !355, !356, !357, !358}
!354 = !DILocalVariable(name: "pkt", arg: 1, scope: !352, file: !17, line: 121, type: !20)
!355 = !DILocalVariable(name: "x0", arg: 2, scope: !352, file: !17, line: 121, type: !22)
!356 = !DILocalVariable(name: "y0", arg: 3, scope: !352, file: !17, line: 121, type: !22)
!357 = !DILocalVariable(name: "x1", arg: 4, scope: !352, file: !17, line: 121, type: !22)
!358 = !DILocalVariable(name: "y1", arg: 5, scope: !352, file: !17, line: 121, type: !22)
!359 = !DILocation(line: 0, scope: !352)
!360 = !DILocation(line: 122, column: 6, scope: !352)
!361 = !DILocation(line: 122, column: 15, scope: !352, atomGroup: 1, atomRank: 1)
!362 = !DILocation(line: 123, column: 6, scope: !352)
!363 = !DILocation(line: 123, column: 5, scope: !352)
!364 = !DILocation(line: 123, column: 15, scope: !352, atomGroup: 2, atomRank: 1)
!365 = !DILocation(line: 124, column: 10, scope: !352)
!366 = !DILocation(line: 124, column: 10, scope: !352, atomGroup: 3, atomRank: 2)
!367 = !DILocation(line: 124, column: 10, scope: !352, atomGroup: 3, atomRank: 1)
!368 = !DILocation(line: 125, column: 19, scope: !352)
!369 = !DILocation(line: 125, column: 30, scope: !352)
!370 = !DILocation(line: 125, column: 38, scope: !352)
!371 = !DILocation(line: 125, column: 49, scope: !352)
!372 = !DILocation(line: 125, column: 57, scope: !352)
!373 = !DILocation(line: 125, column: 68, scope: !352)
!374 = !DILocation(line: 125, column: 76, scope: !352)
!375 = !DILocation(line: 125, column: 27, scope: !352)
!376 = !DILocation(line: 125, column: 46, scope: !352)
!377 = !DILocation(line: 125, column: 65, scope: !352, atomGroup: 4, atomRank: 2)
!378 = !DILocation(line: 125, column: 15, scope: !352, atomGroup: 4, atomRank: 1)
!379 = !DILocation(line: 126, column: 6, scope: !352)
!380 = !DILocation(line: 126, column: 5, scope: !352)
!381 = !DILocation(line: 126, column: 15, scope: !352, atomGroup: 5, atomRank: 1)
!382 = !DILocation(line: 127, column: 10, scope: !352)
!383 = !DILocation(line: 127, column: 10, scope: !352, atomGroup: 6, atomRank: 2)
!384 = !DILocation(line: 127, column: 10, scope: !352, atomGroup: 6, atomRank: 1)
!385 = !DILocation(line: 128, column: 1, scope: !352, atomGroup: 7, atomRank: 1)
!386 = distinct !DISubprogram(name: "BtlText_IsNewline", scope: !17, file: !17, line: 131, type: !387, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !389, keyInstructions: true)
!387 = !DISubroutineType(types: !388)
!388 = !{!22, !35}
!389 = !{!390, !391}
!390 = !DILocalVariable(name: "c", arg: 1, scope: !386, file: !17, line: 131, type: !35)
!391 = !DILocalVariable(name: "result", scope: !386, file: !17, line: 132, type: !22)
!392 = !DILocation(line: 0, scope: !386)
!393 = !DILocation(line: 134, column: 11, scope: !394, atomGroup: 2, atomRank: 2)
!394 = distinct !DILexicalBlock(scope: !386, file: !17, line: 134, column: 9)
!395 = !DILocation(line: 134, column: 17, scope: !394, atomGroup: 2, atomRank: 1)
!396 = !DILocation(line: 137, column: 5, scope: !386, atomGroup: 6, atomRank: 1)
!397 = distinct !DISubprogram(name: "BtlText_NextLine", scope: !17, file: !17, line: 141, type: !398, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !400, keyInstructions: true)
!398 = !DISubroutineType(types: !399)
!399 = !{!34, !34}
!400 = !{!401}
!401 = !DILocalVariable(name: "p", arg: 1, scope: !397, file: !17, line: 141, type: !34)
!402 = !DILocation(line: 0, scope: !397)
!403 = !DILocation(line: 142, column: 5, scope: !397)
!404 = !DILocation(line: 142, column: 12, scope: !397)
!405 = !DILocation(line: 142, column: 5, scope: !397, atomGroup: 2, atomRank: 1)
!406 = !DILocation(line: 144, column: 14, scope: !407, atomGroup: 4, atomRank: 2)
!407 = distinct !DILexicalBlock(scope: !408, file: !17, line: 143, column: 36)
!408 = distinct !DILexicalBlock(scope: !409, file: !17, line: 143, column: 13)
!409 = distinct !DILexicalBlock(scope: !397, file: !17, line: 142, column: 21)
!410 = !DILocation(line: 145, column: 13, scope: !407, atomGroup: 5, atomRank: 1)
!411 = !DILocation(line: 147, column: 10, scope: !409, atomGroup: 6, atomRank: 2)
!412 = distinct !{!412, !403, !413}
!413 = !DILocation(line: 148, column: 5, scope: !397)
!414 = !DILocation(line: 149, column: 5, scope: !397, atomGroup: 7, atomRank: 1)
