; ModuleID = '/src/port/build/gen/src/src/sys/pad_watch.c'
source_filename = "/src/port/build/gen/src/src/sys/pad_watch.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }

@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gPadWatch = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @PadWatch_IsConnected(i32 noundef %0) local_unnamed_addr #0 !dbg !22 {
    #dbg_value(i32 %0, !29, !DIExpression(), !30)
  %2 = sext i32 %0 to i64, !dbg !31
  %3 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %2, !dbg !31
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 384, !dbg !32
  %5 = load i32, ptr %4, align 16, !dbg !32
  %6 = icmp ne i32 %5, 255, !dbg !33
  %7 = zext i1 %6 to i32, !dbg !34
  ret i32 %7, !dbg !35
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @PadWatch_SetEnabled(i32 noundef %0) local_unnamed_addr #1 !dbg !36 {
    #dbg_value(i32 %0, !40, !DIExpression(), !41)
  %2 = icmp eq i32 %0, 0, !dbg !42
  %3 = zext i1 %2 to i32, !dbg !43
  %4 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !44
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 32, !dbg !45
  store i32 %3, ptr addrspace(271) %5, align 4, !dbg !46
  ret void, !dbg !47
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @PadWatch_GetMissing(ptr noundef writeonly captures(address_is_null) %0) local_unnamed_addr #2 !dbg !48 {
    #dbg_value(ptr %0, !53, !DIExpression(), !54)
  %2 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !55
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !57
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !55
  %5 = icmp eq i32 %4, 0, !dbg !58
  br i1 %5, label %6, label %14, !dbg !59

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 28, !dbg !60
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !60
  %9 = icmp eq i32 %8, 0, !dbg !61
  br i1 %9, label %62, label %10, !dbg !62

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !63
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !63
  %13 = icmp slt i32 %12, 0, !dbg !64
  br i1 %13, label %62, label %18, !dbg !65

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !63
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !63
  %17 = icmp slt i32 %16, 0, !dbg !66
  br i1 %17, label %62, label %18, !dbg !67

18:                                               ; preds = %10, %14
  %19 = tail call ptr @Battle_GetWork() #4, !dbg !68
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 6648, !dbg !72
  %21 = load i32, ptr %20, align 4, !dbg !72
  %22 = icmp eq i32 %21, 0, !dbg !73
  br i1 %22, label %29, label %23, !dbg !74

23:                                               ; preds = %18
  %24 = tail call i32 @BtlGame_IsReplay() #4, !dbg !75
  %25 = icmp eq i32 %24, 0, !dbg !76
  br i1 %25, label %26, label %53, !dbg !77

26:                                               ; preds = %23
  %27 = tail call i32 @Battle_IsSplitScreen() #4, !dbg !78
  %28 = icmp eq i32 %27, 0, !dbg !79
  br i1 %28, label %53, label %39, !dbg !80

29:                                               ; preds = %18
  %30 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !81
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24, !dbg !82
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !82
  %33 = add nsw i32 %32, -39, !dbg !83
  %34 = icmp ult i32 %33, 2, !dbg !84
  br i1 %34, label %35, label %53, !dbg !85

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1568, !dbg !86
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !86
  %38 = icmp eq i32 %37, 1, !dbg !87
  br i1 %38, label %39, label %53, !dbg !88

39:                                               ; preds = %35, %26
  %40 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !89
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !89
  %42 = and i32 %41, 1, !dbg !92
  %43 = icmp eq i32 %42, 0, !dbg !93
  br i1 %43, label %44, label %46, !dbg !94

44:                                               ; preds = %39
  %45 = icmp eq ptr %0, null, !dbg !95
  br i1 %45, label %62, label %60, !dbg !95

46:                                               ; preds = %39
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !98
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !98
  %49 = and i32 %48, 1, !dbg !98
  %50 = icmp eq i32 %49, 0, !dbg !98
  %51 = icmp ne ptr %0, null
  %52 = and i1 %51, %50, !dbg !99
  br i1 %52, label %60, label %62, !dbg !99

53:                                               ; preds = %35, %29, %26, %23
  %54 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !101
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !101
  %56 = and i32 %55, 1, !dbg !104
  %57 = icmp eq i32 %56, 0, !dbg !105
  %58 = icmp ne ptr %0, null
  %59 = and i1 %58, %57, !dbg !106
  br i1 %59, label %60, label %62, !dbg !106

60:                                               ; preds = %44, %53, %46
  %61 = phi i32 [ 1, %46 ], [ 0, %44 ], [ 0, %53 ]
  store i32 %61, ptr %0, align 4, !dbg !107
  br label %62, !dbg !108

62:                                               ; preds = %44, %60, %14, %53, %46, %6, %10
  %63 = phi i32 [ 0, %6 ], [ 0, %10 ], [ 1, %46 ], [ 1, %60 ], [ 0, %14 ], [ 1, %44 ], [ 1, %53 ], !dbg !54
  ret i32 %63, !dbg !108
}

; Function Attrs: noimplicitfloat
declare !dbg !109 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !121 dso_local i32 @BtlGame_IsReplay() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !124 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @PadWatch_IsPortMissing(i32 noundef %0) local_unnamed_addr #2 !dbg !125 {
    #dbg_value(i32 %0, !127, !DIExpression(), !128)
  %2 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !129
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !131
  %4 = getelementptr inbounds i32, ptr addrspace(271) %3, i32 %0, !dbg !129
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !129
  %6 = icmp eq i32 %5, 0, !dbg !132
  br i1 %6, label %45, label %7, !dbg !133

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 36, !dbg !134
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !134
  %10 = icmp slt i32 %9, 0, !dbg !135
  br i1 %10, label %45, label %11, !dbg !136

11:                                               ; preds = %7
  %12 = tail call ptr @Battle_GetWork() #4, !dbg !137
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 6648, !dbg !139
  %14 = load i32, ptr %13, align 4, !dbg !139
  %15 = icmp eq i32 %14, 0, !dbg !140
  br i1 %15, label %22, label %16, !dbg !141

16:                                               ; preds = %11
  %17 = tail call i32 @BtlGame_IsReplay() #4, !dbg !142
  %18 = icmp eq i32 %17, 0, !dbg !143
  br i1 %18, label %19, label %38, !dbg !144

19:                                               ; preds = %16
  %20 = tail call i32 @Battle_IsSplitScreen() #4, !dbg !145
  %21 = icmp eq i32 %20, 0, !dbg !146
  br i1 %21, label %38, label %32, !dbg !147

22:                                               ; preds = %11
  %23 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !148
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 24, !dbg !149
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !149
  %26 = add nsw i32 %25, -39, !dbg !150
  %27 = icmp ult i32 %26, 2, !dbg !151
  br i1 %27, label %28, label %38, !dbg !152

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1568, !dbg !153
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !153
  %31 = icmp eq i32 %30, 1, !dbg !154
  br i1 %31, label %32, label %38, !dbg !155

32:                                               ; preds = %28, %19
  %33 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !156
  %34 = getelementptr inbounds i32, ptr addrspace(271) %33, i32 %0, !dbg !156
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !156
  %36 = and i32 %35, 1, !dbg !159
  %37 = icmp eq i32 %36, 0, !dbg !160
  br i1 %37, label %45, label %44, !dbg !161

38:                                               ; preds = %28, %22, %19, %16
  %39 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !162
  %40 = getelementptr inbounds i32, ptr addrspace(271) %39, i32 %0, !dbg !162
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !162
  %42 = and i32 %41, 1, !dbg !165
  %43 = icmp eq i32 %42, 0, !dbg !166
  br i1 %43, label %45, label %44, !dbg !167

44:                                               ; preds = %38, %32
  br label %45, !dbg !168

45:                                               ; preds = %38, %32, %1, %7, %44
  %46 = phi i32 [ 1, %32 ], [ 0, %44 ], [ 0, %1 ], [ 0, %7 ], [ 1, %38 ], !dbg !128
  ret i32 %46, !dbg !169
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PadWatch_Update() local_unnamed_addr #2 !dbg !170 {
  %1 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !179
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !180
  store i32 -1, ptr addrspace(271) %2, align 4, !dbg !181
    #dbg_value(i32 0, !178, !DIExpression(), !182)
    #dbg_value(i64 0, !178, !DIExpression(), !182)
    #dbg_value(i64 0, !29, !DIExpression(), !183)
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 384), align 16, !dbg !187
  %4 = icmp ne i32 %3, 255, !dbg !188
  %5 = zext i1 %4 to i32, !dbg !189
    #dbg_value(i32 %5, !174, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !182)
  %6 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !190
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !192
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !190
  %9 = icmp eq i32 %8, %5, !dbg !193
  br i1 %9, label %10, label %21, !dbg !194

10:                                               ; preds = %0
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !195
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !198
  %13 = icmp sgt i32 %12, 5, !dbg !199
  br i1 %13, label %14, label %19, !dbg !200

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !201
  store i32 1, ptr addrspace(271) %15, align 4, !dbg !203
  %16 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !204
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !205
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !206
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !207
  br label %27, !dbg !208

19:                                               ; preds = %10
  %20 = add nsw i32 %12, 1, !dbg !209
  store i32 %20, ptr addrspace(271) %11, align 4, !dbg !211
  br label %27

21:                                               ; preds = %0
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !212
  store i32 1, ptr addrspace(271) %22, align 4, !dbg !214
  %23 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !215
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !216
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !217
  %25 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !218
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !219
  store i32 %5, ptr addrspace(271) %26, align 4, !dbg !220
  br label %27

27:                                               ; preds = %14, %19, %21
  %28 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !221
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !222
    #dbg_value(i32 %29, !174, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !182)
    #dbg_value(i64 1, !178, !DIExpression(), !182)
    #dbg_value(i64 1, !29, !DIExpression(), !183)
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 832), align 16, !dbg !187
  %31 = icmp ne i32 %30, 255, !dbg !223
  %32 = zext i1 %31 to i32, !dbg !224
    #dbg_value(i32 %32, !174, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !182)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 12, !dbg !190
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !190
  %35 = icmp eq i32 %34, %32, !dbg !225
  br i1 %35, label %42, label %36, !dbg !226

36:                                               ; preds = %27
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 28, !dbg !227
  store i32 1, ptr addrspace(271) %37, align 4, !dbg !228
  %38 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !215
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 20, !dbg !215
  store i32 0, ptr addrspace(271) %39, align 4, !dbg !229
  %40 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !218
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 12, !dbg !218
  store i32 %32, ptr addrspace(271) %41, align 4, !dbg !230
  br label %54

42:                                               ; preds = %27
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 20, !dbg !198
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !198
  %45 = icmp sgt i32 %44, 5, !dbg !231
  br i1 %45, label %48, label %46, !dbg !232

46:                                               ; preds = %42
  %47 = add nsw i32 %44, 1, !dbg !233
  store i32 %47, ptr addrspace(271) %43, align 4, !dbg !234
  br label %54

48:                                               ; preds = %42
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 28, !dbg !235
  store i32 1, ptr addrspace(271) %49, align 4, !dbg !236
  %50 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !204
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 12, !dbg !204
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !237
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !238
  store i32 %52, ptr addrspace(271) %53, align 4, !dbg !239
  br label %54, !dbg !208

54:                                               ; preds = %48, %46, %36
  %55 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !221
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !221
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !240
    #dbg_value(i32 %57, !174, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !182)
    #dbg_value(i64 2, !178, !DIExpression(), !182)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 32, !dbg !241
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !241
  %60 = icmp eq i32 %59, 0, !dbg !243
  br i1 %60, label %61, label %110, !dbg !244

61:                                               ; preds = %54
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 24, !dbg !245
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !246
  %64 = icmp eq i32 %63, 0, !dbg !247
  br i1 %64, label %65, label %69, !dbg !248

65:                                               ; preds = %61
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 28, !dbg !249
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !249
  %68 = icmp eq i32 %67, 0, !dbg !250
  br i1 %68, label %110, label %69, !dbg !251

69:                                               ; preds = %65, %61
  %70 = tail call ptr @Battle_GetWork() #4, !dbg !252
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 6648, !dbg !255
  %72 = load i32, ptr %71, align 4, !dbg !255
  %73 = icmp eq i32 %72, 0, !dbg !256
  br i1 %73, label %80, label %74, !dbg !257

74:                                               ; preds = %69
  %75 = tail call i32 @BtlGame_IsReplay() #4, !dbg !258
  %76 = icmp eq i32 %75, 0, !dbg !259
  br i1 %76, label %77, label %104, !dbg !260

77:                                               ; preds = %74
  %78 = tail call i32 @Battle_IsSplitScreen() #4, !dbg !261
  %79 = icmp eq i32 %78, 0, !dbg !262
  br i1 %79, label %104, label %90, !dbg !263

80:                                               ; preds = %69
  %81 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !264
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 24, !dbg !265
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !265
  %84 = add nsw i32 %83, -39, !dbg !266
  %85 = icmp ult i32 %84, 2, !dbg !267
  br i1 %85, label %86, label %104, !dbg !268

86:                                               ; preds = %80
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 1568, !dbg !269
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !269
  %89 = icmp eq i32 %88, 1, !dbg !270
  br i1 %89, label %90, label %104, !dbg !271

90:                                               ; preds = %86, %77
  %91 = and i32 %29, 1, !dbg !272
  %92 = icmp eq i32 %91, 0, !dbg !275
  %93 = and i32 %57, 1, !dbg !276
  %94 = icmp eq i32 %93, 0, !dbg !276
  br i1 %92, label %95, label %100, !dbg !277

95:                                               ; preds = %90
  %96 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !278
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 36, !dbg !278
  br i1 %94, label %98, label %99, !dbg !281

98:                                               ; preds = %95
  store i32 2, ptr addrspace(271) %97, align 4, !dbg !282
  br label %110, !dbg !284

99:                                               ; preds = %95
  store i32 0, ptr addrspace(271) %97, align 4, !dbg !285
  br label %110

100:                                              ; preds = %90
  br i1 %94, label %101, label %110, !dbg !287

101:                                              ; preds = %100
  %102 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !289
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 36, !dbg !291
  store i32 1, ptr addrspace(271) %103, align 4, !dbg !292
  br label %110, !dbg !293

104:                                              ; preds = %86, %80, %77, %74
  %105 = and i32 %29, 1, !dbg !294
  %106 = icmp eq i32 %105, 0, !dbg !297
  br i1 %106, label %107, label %110, !dbg !298

107:                                              ; preds = %104
  %108 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !299
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 36, !dbg !301
  store i32 0, ptr addrspace(271) %109, align 4, !dbg !302
  br label %110, !dbg !303

110:                                              ; preds = %100, %101, %98, %99, %107, %104, %65, %54
  ret void, !dbg !304
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PadWatch_DrawMessage() local_unnamed_addr #2 !dbg !305 {
  %1 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !319
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !320
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !321
    #dbg_value(i32 %3, !307, !DIExpression(), !322)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 32, !dbg !323
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !323
  %6 = icmp eq i32 %5, 0, !dbg !324
  br i1 %6, label %7, label %54, !dbg !325

7:                                                ; preds = %0
  %8 = tail call ptr @Battle_GetWork() #4, !dbg !326
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 6648, !dbg !327
  %10 = load i32, ptr %9, align 4, !dbg !327
  %11 = icmp eq i32 %10, 0, !dbg !328
  br i1 %11, label %15, label %12, !dbg !329

12:                                               ; preds = %7
  %13 = tail call i32 @Battle_GetMode() #4, !dbg !330
  %14 = icmp eq i32 %13, 7, !dbg !331
  br i1 %14, label %54, label %15, !dbg !332

15:                                               ; preds = %12, %7
  %16 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !333
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 24, !dbg !334
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !333
  %19 = icmp eq i32 %18, 0, !dbg !335
  br i1 %19, label %20, label %26, !dbg !336

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 28, !dbg !337
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !337
  %23 = icmp ne i32 %22, 0, !dbg !338
  %24 = icmp sgt i32 %3, -1
  %25 = select i1 %23, i1 %24, i1 false, !dbg !339
  br i1 %25, label %28, label %54, !dbg !339

26:                                               ; preds = %15
  %27 = icmp sgt i32 %3, -1, !dbg !340
  br i1 %27, label %28, label %54, !dbg !341

28:                                               ; preds = %20, %26
  %29 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !342
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !343
    #dbg_value(ptr addrspace(271) %30, !308, !DIExpression(), !344)
  %31 = tail call i32 @Font_GetCmdCount() #4, !dbg !345
    #dbg_value(i32 %31, !312, !DIExpression(), !344)
  %32 = getelementptr i32, ptr addrspace(271) %30, i32 %3, !dbg !346
  %33 = getelementptr i8, ptr addrspace(271) %32, i32 36, !dbg !346
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !346
  %35 = and i32 %34, -4, !dbg !347
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 %35, !dbg !348
    #dbg_value(ptr addrspace(271) %36, !313, !DIExpression(), !344)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !349
  %38 = tail call i32 @Font_GetHeight(ptr noundef %37) #4, !dbg !350
    #dbg_value(i32 %38, !314, !DIExpression(), !344)
    #dbg_value(ptr addrspace(271) undef, !315, !DIExpression(), !344)
  tail call void @Gfx_AddDefaultEnv() #4, !dbg !351
  %39 = tail call ptr @Dma_BeginDirect() #4, !dbg !352
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !353
    #dbg_value(ptr addrspace(271) %40, !317, !DIExpression(), !344)
  store i64 1152921504606879745, ptr addrspace(271) %40, align 8, !dbg !354
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !355
  store i64 14, ptr addrspace(271) %41, align 8, !dbg !356
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16, !dbg !357
    #dbg_value(ptr addrspace(271) %42, !317, !DIExpression(), !344)
  store i64 68, ptr addrspace(271) %42, align 8, !dbg !358
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 24, !dbg !359
  store i64 66, ptr addrspace(271) %43, align 8, !dbg !360
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 32, !dbg !361
    #dbg_value(ptr addrspace(271) %44, !317, !DIExpression(), !344)
  store i64 4899916394579132417, ptr addrspace(271) %44, align 8, !dbg !362
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 40, !dbg !363
  store i64 21776, ptr addrspace(271) %45, align 8, !dbg !364
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 48, !dbg !365
    #dbg_value(ptr addrspace(271) %46, !317, !DIExpression(), !344)
  store i64 70, ptr addrspace(271) %46, align 8, !dbg !366
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 56, !dbg !367
  store i64 4575657223019036672, ptr addrspace(271) %47, align 8, !dbg !368
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 64, !dbg !369
    #dbg_value(ptr addrspace(271) %48, !317, !DIExpression(), !344)
  store i64 72057591638814464, ptr addrspace(271) %48, align 8, !dbg !370
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 72, !dbg !371
  store i64 72057592142139648, ptr addrspace(271) %49, align 8, !dbg !372
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 80, !dbg !373
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !374
  tail call void @Dma_EndDirect(ptr noundef %51) #4, !dbg !375
  tail call void @Font_PushStyle() #4, !dbg !376
  tail call void @Font_SetAlign(i32 noundef 1) #4, !dbg !377
  tail call void @Font_SetShadowMode(i32 noundef 1) #4, !dbg !378
  tail call void @Font_SetClip(i32 noundef 0, i32 noundef 0, i32 noundef 512, i32 noundef 448) #4, !dbg !379
  tail call void @Font_SetColorRGBA(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #4, !dbg !380
  tail call void @Font_SetShadowColorRGBA(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 128) #4, !dbg !381
  %52 = sdiv i32 %38, -2, !dbg !382
  %53 = add nsw i32 %52, 224, !dbg !383
  tail call void @Font_PrintAt(i32 noundef 256, i32 noundef %53, ptr noundef %37) #4, !dbg !384
  tail call void @Font_PopStyle() #4, !dbg !385
  tail call void @Font_Flush(i32 noundef %31) #4, !dbg !386
  br label %54, !dbg !387

54:                                               ; preds = %28, %26, %20, %12, %0
  ret void, !dbg !388
}

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local i32 @Battle_GetMode() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !390 dso_local i32 @Font_GetCmdCount() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local i32 @Font_GetHeight(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !396 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !401 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !404 dso_local void @Font_PushStyle() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !405 dso_local void @Font_SetAlign(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !406 dso_local void @Font_SetShadowMode(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !407 dso_local void @Font_SetClip(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !410 dso_local void @Font_SetColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !411 dso_local void @Font_SetShadowColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !412 dso_local void @Font_PrintAt(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !415 dso_local void @Font_PopStyle() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local void @Font_Flush(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PadWatch_Init() local_unnamed_addr #2 !dbg !417 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 40, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !420
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !421
  store ptr addrspace(271) %2, ptr @gPadWatch, align 4, !dbg !422
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 40) #4, !dbg !423
    #dbg_value(i32 0, !419, !DIExpression(), !424)
    #dbg_value(i32 0, !419, !DIExpression(), !424)
  %4 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !425
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !428
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !429
  %7 = or i32 %6, 1, !dbg !430
  store i32 %7, ptr addrspace(271) %5, align 4, !dbg !431
  %8 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !432
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !433
  %10 = or i32 %9, 1, !dbg !434
  store i32 %10, ptr addrspace(271) %8, align 4, !dbg !435
    #dbg_value(i32 1, !419, !DIExpression(), !424)
  %11 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !425
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !425
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !429
  %14 = or i32 %13, 1, !dbg !436
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !437
  %15 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !432
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !432
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !433
  %18 = or i32 %17, 1, !dbg !438
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !439
    #dbg_value(i32 2, !419, !DIExpression(), !424)
  ret void, !dbg !440
}

; Function Attrs: noimplicitfloat
declare !dbg !441 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !446 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PadWatch_Draw() local_unnamed_addr #2 !dbg !449 {
  tail call void @PadWatch_DrawMessage() #5, !dbg !450
  ret void, !dbg !451
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PadWatch_Term() local_unnamed_addr #2 !dbg !452 {
  %1 = load ptr addrspace(271), ptr @gPadWatch, align 4, !dbg !453
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !453
  tail call void @Heap_Free(ptr noundef %2) #4, !dbg !454
  store ptr addrspace(271) null, ptr @gPadWatch, align 4, !dbg !455
  ret void, !dbg !456
}

; Function Attrs: noimplicitfloat
declare !dbg !457 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!14, !15, !16, !17, !18, !19, !20}
!llvm.ident = !{!21}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/port/build/gen/src/src/sys/pad_watch.c", directory: "/src")
!2 = !{!3, !6, !9, !12}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !8)
!8 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !13)
!13 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 2}
!17 = !{i32 8, !"PIC Level", i32 2}
!18 = !{i32 7, !"uwtable", i32 2}
!19 = !{i32 1, !"MaxTLSAlign", i32 65536}
!20 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!21 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!22 = distinct !DISubprogram(name: "PadWatch_IsConnected", scope: !23, file: !23, line: 47, type: !24, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !28, keyInstructions: true)
!23 = !DIFile(filename: "port/build/gen/src/src/sys/pad_watch.c", directory: "/src")
!24 = !DISubroutineType(types: !25)
!25 = !{!26, !26}
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !27)
!27 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!28 = !{!29}
!29 = !DILocalVariable(name: "port", arg: 1, scope: !22, file: !23, line: 47, type: !26)
!30 = !DILocation(line: 0, scope: !22)
!31 = !DILocation(line: 48, column: 12, scope: !22)
!32 = !DILocation(line: 48, column: 23, scope: !22)
!33 = !DILocation(line: 48, column: 30, scope: !22, atomGroup: 1, atomRank: 3)
!34 = !DILocation(line: 48, column: 30, scope: !22, atomGroup: 1, atomRank: 2)
!35 = !DILocation(line: 48, column: 5, scope: !22, atomGroup: 1, atomRank: 1)
!36 = distinct !DISubprogram(name: "PadWatch_SetEnabled", scope: !23, file: !23, line: 52, type: !37, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !39, keyInstructions: true)
!37 = !DISubroutineType(types: !38)
!38 = !{null, !26}
!39 = !{!40}
!40 = !DILocalVariable(name: "enable", arg: 1, scope: !36, file: !23, line: 52, type: !26)
!41 = !DILocation(line: 0, scope: !36)
!42 = !DILocation(line: 53, column: 34, scope: !36, atomGroup: 1, atomRank: 3)
!43 = !DILocation(line: 53, column: 34, scope: !36, atomGroup: 1, atomRank: 2)
!44 = !DILocation(line: 53, column: 5, scope: !36)
!45 = !DILocation(line: 53, column: 16, scope: !36)
!46 = !DILocation(line: 53, column: 25, scope: !36, atomGroup: 1, atomRank: 1)
!47 = !DILocation(line: 54, column: 1, scope: !36, atomGroup: 2, atomRank: 1)
!48 = distinct !DISubprogram(name: "PadWatch_GetMissing", scope: !23, file: !23, line: 75, type: !49, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !52, keyInstructions: true)
!49 = !DISubroutineType(types: !50)
!50 = !{!26, !51}
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!52 = !{!53}
!53 = !DILocalVariable(name: "port", arg: 1, scope: !48, file: !23, line: 75, type: !51)
!54 = !DILocation(line: 0, scope: !48)
!55 = !DILocation(line: 76, column: 10, scope: !56)
!56 = distinct !DILexicalBlock(scope: !48, file: !23, line: 76, column: 9)
!57 = !DILocation(line: 76, column: 21, scope: !56)
!58 = !DILocation(line: 76, column: 30, scope: !56, atomGroup: 1, atomRank: 2)
!59 = !DILocation(line: 76, column: 35, scope: !56, atomGroup: 1, atomRank: 1)
!60 = !DILocation(line: 76, column: 38, scope: !56)
!61 = !DILocation(line: 76, column: 58, scope: !56, atomGroup: 2, atomRank: 2)
!62 = !DILocation(line: 76, column: 64, scope: !56, atomGroup: 2, atomRank: 1)
!63 = !DILocation(line: 76, column: 78, scope: !56)
!64 = !DILocation(line: 76, column: 86, scope: !56, atomGroup: 3, atomRank: 2)
!65 = !DILocation(line: 76, column: 64, scope: !56, atomGroup: 3, atomRank: 1)
!66 = !DILocation(line: 76, column: 86, scope: !56, atomGroup: 34, atomRank: 2)
!67 = !DILocation(line: 76, column: 64, scope: !56, atomGroup: 34, atomRank: 1)
!68 = !DILocation(line: 80, column: 13, scope: !69)
!69 = distinct !DILexicalBlock(scope: !70, file: !23, line: 80, column: 13)
!70 = distinct !DILexicalBlock(scope: !71, file: !23, line: 79, column: 63)
!71 = distinct !DILexicalBlock(scope: !48, file: !23, line: 79, column: 9)
!72 = !DILocation(line: 80, column: 31, scope: !69)
!73 = !DILocation(line: 80, column: 39, scope: !69, atomGroup: 7, atomRank: 2)
!74 = !DILocation(line: 80, column: 13, scope: !69, atomGroup: 7, atomRank: 1)
!75 = !DILocation(line: 81, column: 20, scope: !69)
!76 = !DILocation(line: 81, column: 39, scope: !69, atomGroup: 8, atomRank: 2)
!77 = !DILocation(line: 81, column: 44, scope: !69, atomGroup: 8, atomRank: 1)
!78 = !DILocation(line: 81, column: 47, scope: !69)
!79 = !DILocation(line: 81, column: 70, scope: !69, atomGroup: 9, atomRank: 2)
!80 = !DILocation(line: 80, column: 13, scope: !69, atomGroup: 9, atomRank: 1)
!81 = !DILocation(line: 82, column: 26, scope: !69)
!82 = !DILocation(line: 82, column: 37, scope: !69)
!83 = !DILocation(line: 82, column: 42, scope: !69)
!84 = !DILocation(line: 82, column: 50, scope: !69, atomGroup: 10, atomRank: 2)
!85 = !DILocation(line: 82, column: 54, scope: !69, atomGroup: 10, atomRank: 1)
!86 = !DILocation(line: 82, column: 68, scope: !69)
!87 = !DILocation(line: 82, column: 75, scope: !69, atomGroup: 11, atomRank: 2)
!88 = !DILocation(line: 80, column: 13, scope: !69, atomGroup: 11, atomRank: 1)
!89 = !DILocation(line: 83, column: 19, scope: !90)
!90 = distinct !DILexicalBlock(scope: !91, file: !23, line: 83, column: 17)
!91 = distinct !DILexicalBlock(scope: !69, file: !23, line: 82, column: 82)
!92 = !DILocation(line: 83, column: 39, scope: !90)
!93 = !DILocation(line: 83, column: 39, scope: !90, atomGroup: 12, atomRank: 2)
!94 = !DILocation(line: 83, column: 17, scope: !90, atomGroup: 12, atomRank: 1)
!95 = !DILocation(line: 0, scope: !96)
!96 = distinct !DILexicalBlock(scope: !97, file: !23, line: 84, column: 21)
!97 = distinct !DILexicalBlock(scope: !90, file: !23, line: 83, column: 45)
!98 = !DILocation(line: 0, scope: !90)
!99 = !DILocation(line: 93, column: 24, scope: !100, atomGroup: 18, atomRank: 1)
!100 = distinct !DILexicalBlock(scope: !90, file: !23, line: 93, column: 24)
!101 = !DILocation(line: 99, column: 19, scope: !102)
!102 = distinct !DILexicalBlock(scope: !103, file: !23, line: 99, column: 17)
!103 = distinct !DILexicalBlock(scope: !69, file: !23, line: 98, column: 16)
!104 = !DILocation(line: 99, column: 39, scope: !102)
!105 = !DILocation(line: 99, column: 39, scope: !102, atomGroup: 21, atomRank: 2)
!106 = !DILocation(line: 99, column: 17, scope: !102, atomGroup: 21, atomRank: 1)
!107 = !DILocation(line: 0, scope: !69)
!108 = !DILocation(line: 107, column: 1, scope: !48, atomGroup: 25, atomRank: 1)
!109 = !DISubprogram(name: "Battle_GetWork", scope: !23, file: !23, line: 29, type: !110, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!110 = !DISubroutineType(types: !111)
!111 = !{!112}
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "PadWatchBattleWork", file: !23, line: 13, baseType: !114)
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PadWatchBattleWork", file: !23, line: 10, size: 53216, elements: !115)
!115 = !{!116, !120}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !114, file: !23, line: 11, baseType: !117, size: 53184)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 53184, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 6648)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !114, file: !23, line: 12, baseType: !26, size: 32, offset: 53184)
!121 = !DISubprogram(name: "BtlGame_IsReplay", scope: !23, file: !23, line: 32, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!122 = !DISubroutineType(types: !123)
!123 = !{!26}
!124 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !23, file: !23, line: 30, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!125 = distinct !DISubprogram(name: "PadWatch_IsPortMissing", scope: !23, file: !23, line: 112, type: !24, scopeLine: 112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !126, keyInstructions: true)
!126 = !{!127}
!127 = !DILocalVariable(name: "port", arg: 1, scope: !125, file: !23, line: 112, type: !26)
!128 = !DILocation(line: 0, scope: !125)
!129 = !DILocation(line: 113, column: 9, scope: !130)
!130 = distinct !DILexicalBlock(scope: !125, file: !23, line: 113, column: 9)
!131 = !DILocation(line: 113, column: 20, scope: !130)
!132 = !DILocation(line: 113, column: 32, scope: !130, atomGroup: 1, atomRank: 2)
!133 = !DILocation(line: 113, column: 37, scope: !130, atomGroup: 1, atomRank: 1)
!134 = !DILocation(line: 113, column: 51, scope: !130)
!135 = !DILocation(line: 113, column: 59, scope: !130, atomGroup: 2, atomRank: 2)
!136 = !DILocation(line: 113, column: 37, scope: !130, atomGroup: 2, atomRank: 1)
!137 = !DILocation(line: 116, column: 9, scope: !138)
!138 = distinct !DILexicalBlock(scope: !125, file: !23, line: 116, column: 9)
!139 = !DILocation(line: 116, column: 27, scope: !138)
!140 = !DILocation(line: 116, column: 35, scope: !138, atomGroup: 4, atomRank: 2)
!141 = !DILocation(line: 116, column: 9, scope: !138, atomGroup: 4, atomRank: 1)
!142 = !DILocation(line: 117, column: 16, scope: !138)
!143 = !DILocation(line: 117, column: 35, scope: !138, atomGroup: 5, atomRank: 2)
!144 = !DILocation(line: 117, column: 40, scope: !138, atomGroup: 5, atomRank: 1)
!145 = !DILocation(line: 117, column: 43, scope: !138)
!146 = !DILocation(line: 117, column: 66, scope: !138, atomGroup: 6, atomRank: 2)
!147 = !DILocation(line: 116, column: 9, scope: !138, atomGroup: 6, atomRank: 1)
!148 = !DILocation(line: 118, column: 22, scope: !138)
!149 = !DILocation(line: 118, column: 33, scope: !138)
!150 = !DILocation(line: 118, column: 38, scope: !138)
!151 = !DILocation(line: 118, column: 46, scope: !138, atomGroup: 7, atomRank: 2)
!152 = !DILocation(line: 118, column: 50, scope: !138, atomGroup: 7, atomRank: 1)
!153 = !DILocation(line: 118, column: 64, scope: !138)
!154 = !DILocation(line: 118, column: 71, scope: !138, atomGroup: 8, atomRank: 2)
!155 = !DILocation(line: 116, column: 9, scope: !138, atomGroup: 8, atomRank: 1)
!156 = !DILocation(line: 119, column: 15, scope: !157)
!157 = distinct !DILexicalBlock(scope: !158, file: !23, line: 119, column: 13)
!158 = distinct !DILexicalBlock(scope: !138, file: !23, line: 118, column: 78)
!159 = !DILocation(line: 119, column: 38, scope: !157)
!160 = !DILocation(line: 119, column: 38, scope: !157, atomGroup: 9, atomRank: 2)
!161 = !DILocation(line: 119, column: 13, scope: !157, atomGroup: 9, atomRank: 1)
!162 = !DILocation(line: 123, column: 15, scope: !163)
!163 = distinct !DILexicalBlock(scope: !164, file: !23, line: 123, column: 13)
!164 = distinct !DILexicalBlock(scope: !138, file: !23, line: 122, column: 12)
!165 = !DILocation(line: 123, column: 38, scope: !163)
!166 = !DILocation(line: 123, column: 38, scope: !163, atomGroup: 11, atomRank: 2)
!167 = !DILocation(line: 123, column: 13, scope: !163, atomGroup: 11, atomRank: 1)
!168 = !DILocation(line: 127, column: 5, scope: !125, atomGroup: 13, atomRank: 1)
!169 = !DILocation(line: 128, column: 1, scope: !125, atomGroup: 14, atomRank: 1)
!170 = distinct !DISubprogram(name: "PadWatch_Update", scope: !23, file: !23, line: 131, type: !171, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !173, keyInstructions: true)
!171 = !DISubroutineType(types: !172)
!172 = !{null}
!173 = !{!174, !178}
!174 = !DILocalVariable(name: "now", scope: !170, file: !23, line: 132, type: !175)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 64, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 2)
!178 = !DILocalVariable(name: "i", scope: !170, file: !23, line: 133, type: !26)
!179 = !DILocation(line: 135, column: 5, scope: !170)
!180 = !DILocation(line: 135, column: 16, scope: !170)
!181 = !DILocation(line: 135, column: 24, scope: !170, atomGroup: 1, atomRank: 1)
!182 = !DILocation(line: 0, scope: !170)
!183 = !DILocation(line: 0, scope: !22, inlinedAt: !184)
!184 = distinct !DILocation(line: 137, column: 18, scope: !185)
!185 = distinct !DILexicalBlock(scope: !186, file: !23, line: 136, column: 29)
!186 = distinct !DILexicalBlock(scope: !170, file: !23, line: 136, column: 5)
!187 = !DILocation(line: 48, column: 23, scope: !22, inlinedAt: !184)
!188 = !DILocation(line: 48, column: 30, scope: !22, inlinedAt: !184, atomGroup: 1, atomRank: 3)
!189 = !DILocation(line: 48, column: 30, scope: !22, inlinedAt: !184, atomGroup: 1, atomRank: 2)
!190 = !DILocation(line: 138, column: 13, scope: !191)
!191 = distinct !DILexicalBlock(scope: !185, file: !23, line: 138, column: 13)
!192 = !DILocation(line: 138, column: 24, scope: !191)
!193 = !DILocation(line: 138, column: 31, scope: !191, atomGroup: 6, atomRank: 2)
!194 = !DILocation(line: 138, column: 31, scope: !191, atomGroup: 6, atomRank: 1)
!195 = !DILocation(line: 139, column: 28, scope: !196)
!196 = distinct !DILexicalBlock(scope: !197, file: !23, line: 139, column: 17)
!197 = distinct !DILexicalBlock(scope: !191, file: !23, line: 138, column: 42)
!198 = !DILocation(line: 139, column: 17, scope: !196)
!199 = !DILocation(line: 139, column: 37, scope: !196, atomGroup: 7, atomRank: 2)
!200 = !DILocation(line: 139, column: 37, scope: !196, atomGroup: 7, atomRank: 1)
!201 = !DILocation(line: 140, column: 28, scope: !202)
!202 = distinct !DILexicalBlock(scope: !196, file: !23, line: 139, column: 43)
!203 = !DILocation(line: 140, column: 37, scope: !202, atomGroup: 8, atomRank: 1)
!204 = !DILocation(line: 141, column: 39, scope: !202)
!205 = !DILocation(line: 141, column: 50, scope: !202)
!206 = !DILocation(line: 141, column: 39, scope: !202, atomGroup: 9, atomRank: 2)
!207 = !DILocation(line: 141, column: 37, scope: !202, atomGroup: 9, atomRank: 1)
!208 = !DILocation(line: 142, column: 13, scope: !202)
!209 = !DILocation(line: 143, column: 36, scope: !210, atomGroup: 10, atomRank: 2)
!210 = distinct !DILexicalBlock(scope: !196, file: !23, line: 142, column: 20)
!211 = !DILocation(line: 143, column: 36, scope: !210, atomGroup: 10, atomRank: 1)
!212 = !DILocation(line: 146, column: 24, scope: !213)
!213 = distinct !DILexicalBlock(scope: !191, file: !23, line: 145, column: 16)
!214 = !DILocation(line: 146, column: 33, scope: !213, atomGroup: 11, atomRank: 1)
!215 = !DILocation(line: 147, column: 13, scope: !213)
!216 = !DILocation(line: 147, column: 24, scope: !213)
!217 = !DILocation(line: 147, column: 33, scope: !213, atomGroup: 12, atomRank: 1)
!218 = !DILocation(line: 148, column: 13, scope: !213)
!219 = !DILocation(line: 148, column: 24, scope: !213)
!220 = !DILocation(line: 148, column: 31, scope: !213, atomGroup: 13, atomRank: 1)
!221 = !DILocation(line: 150, column: 18, scope: !185)
!222 = !DILocation(line: 150, column: 18, scope: !185, atomGroup: 14, atomRank: 2)
!223 = !DILocation(line: 48, column: 30, scope: !22, inlinedAt: !184, atomGroup: 37, atomRank: 3)
!224 = !DILocation(line: 48, column: 30, scope: !22, inlinedAt: !184, atomGroup: 37, atomRank: 2)
!225 = !DILocation(line: 138, column: 31, scope: !191, atomGroup: 39, atomRank: 2)
!226 = !DILocation(line: 138, column: 31, scope: !191, atomGroup: 39, atomRank: 1)
!227 = !DILocation(line: 146, column: 13, scope: !213)
!228 = !DILocation(line: 146, column: 33, scope: !213, atomGroup: 40, atomRank: 1)
!229 = !DILocation(line: 147, column: 33, scope: !213, atomGroup: 41, atomRank: 1)
!230 = !DILocation(line: 148, column: 31, scope: !213, atomGroup: 42, atomRank: 1)
!231 = !DILocation(line: 139, column: 37, scope: !196, atomGroup: 43, atomRank: 2)
!232 = !DILocation(line: 139, column: 37, scope: !196, atomGroup: 43, atomRank: 1)
!233 = !DILocation(line: 143, column: 36, scope: !210, atomGroup: 44, atomRank: 2)
!234 = !DILocation(line: 143, column: 36, scope: !210, atomGroup: 44, atomRank: 1)
!235 = !DILocation(line: 140, column: 17, scope: !202)
!236 = !DILocation(line: 140, column: 37, scope: !202, atomGroup: 45, atomRank: 1)
!237 = !DILocation(line: 141, column: 39, scope: !202, atomGroup: 46, atomRank: 2)
!238 = !DILocation(line: 141, column: 17, scope: !202)
!239 = !DILocation(line: 141, column: 37, scope: !202, atomGroup: 46, atomRank: 1)
!240 = !DILocation(line: 150, column: 18, scope: !185, atomGroup: 47, atomRank: 2)
!241 = !DILocation(line: 152, column: 20, scope: !242)
!242 = distinct !DILexicalBlock(scope: !170, file: !23, line: 152, column: 9)
!243 = !DILocation(line: 152, column: 29, scope: !242, atomGroup: 17, atomRank: 2)
!244 = !DILocation(line: 152, column: 34, scope: !242, atomGroup: 17, atomRank: 1)
!245 = !DILocation(line: 152, column: 49, scope: !242)
!246 = !DILocation(line: 152, column: 38, scope: !242)
!247 = !DILocation(line: 152, column: 58, scope: !242, atomGroup: 18, atomRank: 2)
!248 = !DILocation(line: 152, column: 63, scope: !242, atomGroup: 18, atomRank: 1)
!249 = !DILocation(line: 152, column: 66, scope: !242)
!250 = !DILocation(line: 152, column: 86, scope: !242, atomGroup: 19, atomRank: 2)
!251 = !DILocation(line: 152, column: 34, scope: !242, atomGroup: 19, atomRank: 1)
!252 = !DILocation(line: 153, column: 13, scope: !253)
!253 = distinct !DILexicalBlock(scope: !254, file: !23, line: 153, column: 13)
!254 = distinct !DILexicalBlock(scope: !242, file: !23, line: 152, column: 93)
!255 = !DILocation(line: 153, column: 31, scope: !253)
!256 = !DILocation(line: 153, column: 39, scope: !253, atomGroup: 20, atomRank: 2)
!257 = !DILocation(line: 153, column: 13, scope: !253, atomGroup: 20, atomRank: 1)
!258 = !DILocation(line: 154, column: 20, scope: !253)
!259 = !DILocation(line: 154, column: 39, scope: !253, atomGroup: 21, atomRank: 2)
!260 = !DILocation(line: 154, column: 44, scope: !253, atomGroup: 21, atomRank: 1)
!261 = !DILocation(line: 154, column: 47, scope: !253)
!262 = !DILocation(line: 154, column: 70, scope: !253, atomGroup: 22, atomRank: 2)
!263 = !DILocation(line: 153, column: 13, scope: !253, atomGroup: 22, atomRank: 1)
!264 = !DILocation(line: 155, column: 26, scope: !253)
!265 = !DILocation(line: 155, column: 37, scope: !253)
!266 = !DILocation(line: 155, column: 42, scope: !253)
!267 = !DILocation(line: 155, column: 50, scope: !253, atomGroup: 23, atomRank: 2)
!268 = !DILocation(line: 155, column: 54, scope: !253, atomGroup: 23, atomRank: 1)
!269 = !DILocation(line: 155, column: 68, scope: !253)
!270 = !DILocation(line: 155, column: 75, scope: !253, atomGroup: 24, atomRank: 2)
!271 = !DILocation(line: 153, column: 13, scope: !253, atomGroup: 24, atomRank: 1)
!272 = !DILocation(line: 156, column: 26, scope: !273)
!273 = distinct !DILexicalBlock(scope: !274, file: !23, line: 156, column: 17)
!274 = distinct !DILexicalBlock(scope: !253, file: !23, line: 155, column: 82)
!275 = !DILocation(line: 156, column: 26, scope: !273, atomGroup: 25, atomRank: 2)
!276 = !DILocation(line: 0, scope: !273)
!277 = !DILocation(line: 156, column: 17, scope: !273, atomGroup: 25, atomRank: 1)
!278 = !DILocation(line: 0, scope: !279)
!279 = distinct !DILexicalBlock(scope: !280, file: !23, line: 157, column: 21)
!280 = distinct !DILexicalBlock(scope: !273, file: !23, line: 156, column: 32)
!281 = !DILocation(line: 157, column: 21, scope: !279, atomGroup: 26, atomRank: 1)
!282 = !DILocation(line: 158, column: 40, scope: !283, atomGroup: 27, atomRank: 1)
!283 = distinct !DILexicalBlock(scope: !279, file: !23, line: 157, column: 36)
!284 = !DILocation(line: 159, column: 17, scope: !283)
!285 = !DILocation(line: 160, column: 40, scope: !286, atomGroup: 28, atomRank: 1)
!286 = distinct !DILexicalBlock(scope: !279, file: !23, line: 159, column: 24)
!287 = !DILocation(line: 162, column: 24, scope: !288, atomGroup: 29, atomRank: 1)
!288 = distinct !DILexicalBlock(scope: !273, file: !23, line: 162, column: 24)
!289 = !DILocation(line: 163, column: 17, scope: !290)
!290 = distinct !DILexicalBlock(scope: !288, file: !23, line: 162, column: 39)
!291 = !DILocation(line: 163, column: 28, scope: !290)
!292 = !DILocation(line: 163, column: 36, scope: !290, atomGroup: 30, atomRank: 1)
!293 = !DILocation(line: 164, column: 13, scope: !290)
!294 = !DILocation(line: 166, column: 26, scope: !295)
!295 = distinct !DILexicalBlock(scope: !296, file: !23, line: 166, column: 17)
!296 = distinct !DILexicalBlock(scope: !253, file: !23, line: 165, column: 16)
!297 = !DILocation(line: 166, column: 26, scope: !295, atomGroup: 31, atomRank: 2)
!298 = !DILocation(line: 166, column: 17, scope: !295, atomGroup: 31, atomRank: 1)
!299 = !DILocation(line: 167, column: 17, scope: !300)
!300 = distinct !DILexicalBlock(scope: !295, file: !23, line: 166, column: 32)
!301 = !DILocation(line: 167, column: 28, scope: !300)
!302 = !DILocation(line: 167, column: 36, scope: !300, atomGroup: 32, atomRank: 1)
!303 = !DILocation(line: 168, column: 13, scope: !300)
!304 = !DILocation(line: 171, column: 1, scope: !170, atomGroup: 33, atomRank: 1)
!305 = distinct !DISubprogram(name: "PadWatch_DrawMessage", scope: !23, file: !23, line: 174, type: !171, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !306, keyInstructions: true)
!306 = !{!307, !308, !312, !313, !314, !315, !317}
!307 = !DILocalVariable(name: "message", scope: !305, file: !23, line: 175, type: !26)
!308 = !DILocalVariable(name: "boot", scope: !309, file: !23, line: 179, type: !311)
!309 = distinct !DILexicalBlock(scope: !310, file: !23, line: 178, column: 81)
!310 = distinct !DILexicalBlock(scope: !305, file: !23, line: 177, column: 9)
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 32)
!312 = !DILocalVariable(name: "font", scope: !309, file: !23, line: 180, type: !26)
!313 = !DILocalVariable(name: "text", scope: !309, file: !23, line: 181, type: !6)
!314 = !DILocalVariable(name: "height", scope: !309, file: !23, line: 182, type: !26)
!315 = !DILocalVariable(name: "fontPtr", scope: !309, file: !23, line: 183, type: !316)
!316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!317 = !DILocalVariable(name: "p", scope: !309, file: !23, line: 184, type: !318)
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!319 = !DILocation(line: 175, column: 19, scope: !305)
!320 = !DILocation(line: 175, column: 30, scope: !305)
!321 = !DILocation(line: 175, column: 30, scope: !305, atomGroup: 1, atomRank: 2)
!322 = !DILocation(line: 0, scope: !305)
!323 = !DILocation(line: 177, column: 20, scope: !310)
!324 = !DILocation(line: 177, column: 29, scope: !310, atomGroup: 2, atomRank: 2)
!325 = !DILocation(line: 177, column: 34, scope: !310, atomGroup: 2, atomRank: 1)
!326 = !DILocation(line: 177, column: 38, scope: !310)
!327 = !DILocation(line: 177, column: 56, scope: !310)
!328 = !DILocation(line: 177, column: 64, scope: !310, atomGroup: 3, atomRank: 2)
!329 = !DILocation(line: 177, column: 69, scope: !310, atomGroup: 3, atomRank: 1)
!330 = !DILocation(line: 177, column: 72, scope: !310)
!331 = !DILocation(line: 177, column: 89, scope: !310, atomGroup: 4, atomRank: 2)
!332 = !DILocation(line: 177, column: 95, scope: !310, atomGroup: 4, atomRank: 1)
!333 = !DILocation(line: 178, column: 10, scope: !310)
!334 = !DILocation(line: 178, column: 21, scope: !310)
!335 = !DILocation(line: 178, column: 30, scope: !310, atomGroup: 5, atomRank: 2)
!336 = !DILocation(line: 178, column: 35, scope: !310, atomGroup: 5, atomRank: 1)
!337 = !DILocation(line: 178, column: 38, scope: !310)
!338 = !DILocation(line: 178, column: 58, scope: !310, atomGroup: 6, atomRank: 2)
!339 = !DILocation(line: 178, column: 64, scope: !310, atomGroup: 6, atomRank: 1)
!340 = !DILocation(line: 178, column: 75, scope: !310, atomGroup: 7, atomRank: 2)
!341 = !DILocation(line: 178, column: 64, scope: !310, atomGroup: 7, atomRank: 1)
!342 = !DILocation(line: 179, column: 37, scope: !309)
!343 = !DILocation(line: 179, column: 49, scope: !309, atomGroup: 8, atomRank: 2)
!344 = !DILocation(line: 0, scope: !309)
!345 = !DILocation(line: 180, column: 20, scope: !309, atomGroup: 9, atomRank: 2)
!346 = !DILocation(line: 181, column: 92, scope: !309)
!347 = !DILocation(line: 181, column: 116, scope: !309)
!348 = !DILocation(line: 181, column: 88, scope: !309, atomGroup: 10, atomRank: 2)
!349 = !DILocation(line: 182, column: 37, scope: !309)
!350 = !DILocation(line: 182, column: 22, scope: !309, atomGroup: 11, atomRank: 2)
!351 = !DILocation(line: 186, column: 9, scope: !309)
!352 = !DILocation(line: 187, column: 13, scope: !309, atomGroup: 13, atomRank: 3)
!353 = !DILocation(line: 187, column: 13, scope: !309, atomGroup: 13, atomRank: 2)
!354 = !DILocation(line: 188, column: 14, scope: !309, atomGroup: 14, atomRank: 1)
!355 = !DILocation(line: 189, column: 9, scope: !309)
!356 = !DILocation(line: 189, column: 14, scope: !309, atomGroup: 15, atomRank: 1)
!357 = !DILocation(line: 190, column: 11, scope: !309, atomGroup: 16, atomRank: 2)
!358 = !DILocation(line: 191, column: 14, scope: !309, atomGroup: 17, atomRank: 1)
!359 = !DILocation(line: 192, column: 9, scope: !309)
!360 = !DILocation(line: 192, column: 14, scope: !309, atomGroup: 18, atomRank: 1)
!361 = !DILocation(line: 193, column: 11, scope: !309, atomGroup: 19, atomRank: 2)
!362 = !DILocation(line: 194, column: 14, scope: !309, atomGroup: 20, atomRank: 1)
!363 = !DILocation(line: 195, column: 9, scope: !309)
!364 = !DILocation(line: 195, column: 14, scope: !309, atomGroup: 21, atomRank: 1)
!365 = !DILocation(line: 196, column: 11, scope: !309, atomGroup: 22, atomRank: 2)
!366 = !DILocation(line: 197, column: 14, scope: !309, atomGroup: 23, atomRank: 1)
!367 = !DILocation(line: 198, column: 9, scope: !309)
!368 = !DILocation(line: 198, column: 14, scope: !309, atomGroup: 24, atomRank: 1)
!369 = !DILocation(line: 199, column: 11, scope: !309, atomGroup: 25, atomRank: 2)
!370 = !DILocation(line: 200, column: 14, scope: !309, atomGroup: 26, atomRank: 1)
!371 = !DILocation(line: 201, column: 9, scope: !309)
!372 = !DILocation(line: 201, column: 14, scope: !309, atomGroup: 27, atomRank: 1)
!373 = !DILocation(line: 202, column: 25, scope: !309)
!374 = !DILocation(line: 202, column: 23, scope: !309)
!375 = !DILocation(line: 202, column: 9, scope: !309)
!376 = !DILocation(line: 203, column: 9, scope: !309)
!377 = !DILocation(line: 204, column: 9, scope: !309)
!378 = !DILocation(line: 205, column: 9, scope: !309)
!379 = !DILocation(line: 206, column: 9, scope: !309)
!380 = !DILocation(line: 207, column: 9, scope: !309)
!381 = !DILocation(line: 208, column: 9, scope: !309)
!382 = !DILocation(line: 209, column: 43, scope: !309)
!383 = !DILocation(line: 209, column: 34, scope: !309)
!384 = !DILocation(line: 209, column: 9, scope: !309)
!385 = !DILocation(line: 210, column: 9, scope: !309)
!386 = !DILocation(line: 211, column: 9, scope: !309)
!387 = !DILocation(line: 212, column: 5, scope: !309)
!388 = !DILocation(line: 213, column: 1, scope: !305, atomGroup: 28, atomRank: 1)
!389 = !DISubprogram(name: "Battle_GetMode", scope: !23, file: !23, line: 31, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = !DISubprogram(name: "Font_GetCmdCount", scope: !23, file: !23, line: 34, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!391 = !DISubprogram(name: "Font_GetHeight", scope: !23, file: !23, line: 36, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DISubroutineType(types: !393)
!393 = !{!26, !394}
!394 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!395 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !23, file: !23, line: 33, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubprogram(name: "Dma_BeginDirect", scope: !397, file: !397, line: 125, type: !398, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!397 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!398 = !DISubroutineType(types: !399)
!399 = !{!400}
!400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!401 = !DISubprogram(name: "Dma_EndDirect", scope: !397, file: !397, line: 126, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!402 = !DISubroutineType(types: !403)
!403 = !{null, !400}
!404 = !DISubprogram(name: "Font_PushStyle", scope: !23, file: !23, line: 38, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!405 = !DISubprogram(name: "Font_SetAlign", scope: !23, file: !23, line: 41, type: !37, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!406 = !DISubprogram(name: "Font_SetShadowMode", scope: !23, file: !23, line: 42, type: !37, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!407 = !DISubprogram(name: "Font_SetClip", scope: !23, file: !23, line: 40, type: !408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!408 = !DISubroutineType(types: !409)
!409 = !{null, !26, !26, !26, !26}
!410 = !DISubprogram(name: "Font_SetColorRGBA", scope: !23, file: !23, line: 43, type: !408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!411 = !DISubprogram(name: "Font_SetShadowColorRGBA", scope: !23, file: !23, line: 44, type: !408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!412 = !DISubprogram(name: "Font_PrintAt", scope: !23, file: !23, line: 37, type: !413, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!413 = !DISubroutineType(types: !414)
!414 = !{null, !26, !26, !394}
!415 = !DISubprogram(name: "Font_PopStyle", scope: !23, file: !23, line: 39, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!416 = !DISubprogram(name: "Font_Flush", scope: !23, file: !23, line: 35, type: !37, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = distinct !DISubprogram(name: "PadWatch_Init", scope: !23, file: !23, line: 216, type: !171, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !418, keyInstructions: true)
!418 = !{!419}
!419 = !DILocalVariable(name: "i", scope: !417, file: !23, line: 217, type: !26)
!420 = !DILocation(line: 219, column: 17, scope: !417, atomGroup: 1, atomRank: 3)
!421 = !DILocation(line: 219, column: 17, scope: !417, atomGroup: 1, atomRank: 2)
!422 = !DILocation(line: 219, column: 15, scope: !417, atomGroup: 1, atomRank: 1)
!423 = !DILocation(line: 220, column: 5, scope: !417)
!424 = !DILocation(line: 0, scope: !417)
!425 = !DILocation(line: 222, column: 9, scope: !426)
!426 = distinct !DILexicalBlock(scope: !427, file: !23, line: 221, column: 29)
!427 = distinct !DILexicalBlock(scope: !417, file: !23, line: 221, column: 5)
!428 = !DILocation(line: 222, column: 20, scope: !426)
!429 = !DILocation(line: 222, column: 27, scope: !426)
!430 = !DILocation(line: 222, column: 27, scope: !426, atomGroup: 5, atomRank: 2)
!431 = !DILocation(line: 222, column: 27, scope: !426, atomGroup: 5, atomRank: 1)
!432 = !DILocation(line: 223, column: 9, scope: !426)
!433 = !DILocation(line: 223, column: 29, scope: !426)
!434 = !DILocation(line: 223, column: 29, scope: !426, atomGroup: 6, atomRank: 2)
!435 = !DILocation(line: 223, column: 29, scope: !426, atomGroup: 6, atomRank: 1)
!436 = !DILocation(line: 222, column: 27, scope: !426, atomGroup: 53, atomRank: 2)
!437 = !DILocation(line: 222, column: 27, scope: !426, atomGroup: 53, atomRank: 1)
!438 = !DILocation(line: 223, column: 29, scope: !426, atomGroup: 54, atomRank: 2)
!439 = !DILocation(line: 223, column: 29, scope: !426, atomGroup: 54, atomRank: 1)
!440 = !DILocation(line: 225, column: 1, scope: !417, atomGroup: 9, atomRank: 1)
!441 = !DISubprogram(name: "Heap_Alloc", scope: !442, file: !442, line: 23, type: !443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!442 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!443 = !DISubroutineType(types: !444)
!444 = !{!445, !26, !3, !26, !26}
!445 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!446 = !DISubprogram(name: "memset", scope: !23, file: !23, line: 7, type: !447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!447 = !DISubroutineType(types: !448)
!448 = !{!445, !445, !26, !3}
!449 = distinct !DISubprogram(name: "PadWatch_Draw", scope: !23, file: !23, line: 228, type: !171, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!450 = !DILocation(line: 229, column: 5, scope: !449)
!451 = !DILocation(line: 230, column: 1, scope: !449, atomGroup: 1, atomRank: 1)
!452 = distinct !DISubprogram(name: "PadWatch_Term", scope: !23, file: !23, line: 233, type: !171, scopeLine: 233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!453 = !DILocation(line: 234, column: 15, scope: !452)
!454 = !DILocation(line: 234, column: 5, scope: !452)
!455 = !DILocation(line: 235, column: 15, scope: !452, atomGroup: 1, atomRank: 1)
!456 = !DILocation(line: 236, column: 1, scope: !452, atomGroup: 2, atomRank: 1)
!457 = !DISubprogram(name: "Heap_Free", scope: !442, file: !442, line: 24, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!458 = !DISubroutineType(types: !459)
!459 = !{null, !445}
