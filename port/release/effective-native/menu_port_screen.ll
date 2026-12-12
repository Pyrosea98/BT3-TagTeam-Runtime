; ModuleID = '/src/src/menu/port_screen.c'
source_filename = "/src/src/menu/port_screen.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }

@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@sPsPh = internal unnamed_addr global float 4.480000e+02, align 4, !dbg !0
@sPsPw = internal unnamed_addr global float 5.120000e+02, align 4, !dbg !68
@sPsPx = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !48
@sPsPy = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !50
@sPsShift = internal unnamed_addr global float 0.000000e+00, align 4, !dbg !54
@sTboSize = internal unnamed_addr constant [20 x [3 x i16]] [[3 x i16] [i16 1280, i16 720, i16 0], [3 x i16] [i16 722, i16 728, i16 0], [3 x i16] [i16 727, i16 710, i16 0], [3 x i16] [i16 630, i16 709, i16 0], [3 x i16] [i16 511, i16 655, i16 0], [3 x i16] [i16 636, i16 698, i16 0], [3 x i16] [i16 693, i16 637, i16 0], [3 x i16] [i16 684, i16 711, i16 0], [3 x i16] [i16 1280, i16 107, i16 54], [3 x i16] [i16 1273, i16 100, i16 50], [3 x i16] [i16 1273, i16 204, i16 73], [3 x i16] [i16 465, i16 224, i16 49], [3 x i16] [i16 306, i16 81, i16 40], [3 x i16] [i16 306, i16 75, i16 38], [3 x i16] [i16 256, i16 256, i16 0], [3 x i16] [i16 256, i16 256, i16 0], [3 x i16] [i16 256, i16 256, i16 0], [3 x i16] [i16 422, i16 256, i16 0], [3 x i16] [i16 256, i16 256, i16 0], [3 x i16] [i16 289, i16 120, i16 0]], align 16, !dbg !70
@sPsAlign = internal unnamed_addr global i32 0, align 4, !dbg !52
@sPsPromptCount = internal unnamed_addr global i32 0, align 4, !dbg !66
@sPsPromptKind = internal unnamed_addr global [6 x i32] zeroinitializer, align 16, !dbg !56
@sPsPromptLabel = internal unnamed_addr global [6 x i32] zeroinitializer, align 16, !dbg !61
@gPortScreen = common dso_local local_unnamed_addr global i32 0, align 4, !dbg !45
@gMenuArc5 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@switch.table.Ps_PromptsDraw = private unnamed_addr constant [7 x i64] [i64 15, i64 16, i64 17, i64 18, i64 14, i64 14, i64 19], align 8
@switch.table.Ps_PromptsDraw.1 = private unnamed_addr constant [7 x i32] [i32 15, i32 16, i32 17, i32 18, i32 14, i32 14, i32 19], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Ps_Rgba(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !88 {
    #dbg_value(i32 %0, !92, !DIExpression(), !96)
    #dbg_value(i32 %1, !93, !DIExpression(), !96)
    #dbg_value(i32 %2, !94, !DIExpression(), !96)
    #dbg_value(i32 %3, !95, !DIExpression(), !96)
  %5 = shl i32 %1, 8, !dbg !97
  %6 = or i32 %5, %0, !dbg !98
  %7 = shl i32 %2, 16, !dbg !99
  %8 = or i32 %6, %7, !dbg !100
  %9 = shl i32 %3, 24, !dbg !101
  %10 = or i32 %8, %9, !dbg !102
  ret i32 %10, !dbg !103
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_ScreenQuad(float noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #1 !dbg !104 {
    #dbg_value(float %0, !108, !DIExpression(), !122)
    #dbg_value(float %1, !109, !DIExpression(), !122)
    #dbg_value(float %2, !110, !DIExpression(), !122)
    #dbg_value(float %3, !111, !DIExpression(), !122)
    #dbg_value(float %4, !112, !DIExpression(), !122)
    #dbg_value(float %5, !113, !DIExpression(), !122)
    #dbg_value(float %6, !114, !DIExpression(), !122)
    #dbg_value(float %7, !115, !DIExpression(), !122)
    #dbg_value(i32 %8, !116, !DIExpression(), !122)
    #dbg_value(i32 %9, !117, !DIExpression(), !122)
    #dbg_value(i32 %10, !118, !DIExpression(), !122)
    #dbg_value(i32 %11, !119, !DIExpression(), !122)
  %13 = tail call ptr @Dma_BeginDirect() #9, !dbg !123
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !124
    #dbg_value(ptr addrspace(271) %14, !120, !DIExpression(), !122)
  store i64 1152921504606879748, ptr addrspace(271) %14, align 8, !dbg !125
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !126
  store i64 14, ptr addrspace(271) %15, align 8, !dbg !127
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !128
    #dbg_value(ptr addrspace(271) %16, !120, !DIExpression(), !122)
  store i64 125819314623152128, ptr addrspace(271) %16, align 8, !dbg !129
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 24, !dbg !130
  store i64 64, ptr addrspace(271) %17, align 8, !dbg !131
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 32, !dbg !132
    #dbg_value(ptr addrspace(271) %18, !120, !DIExpression(), !122)
  store i64 68, ptr addrspace(271) %18, align 8, !dbg !133
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 40, !dbg !134
  store i64 66, ptr addrspace(271) %19, align 8, !dbg !135
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !136
    #dbg_value(ptr addrspace(271) %20, !120, !DIExpression(), !122)
  store i64 196608, ptr addrspace(271) %20, align 8, !dbg !137
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !138
  store i64 71, ptr addrspace(271) %21, align 8, !dbg !139
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !140
    #dbg_value(ptr addrspace(271) %22, !120, !DIExpression(), !122)
  store i64 76, ptr addrspace(271) %22, align 8, !dbg !141
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 72, !dbg !142
  store i64 0, ptr addrspace(271) %23, align 8, !dbg !143
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !144
    #dbg_value(ptr addrspace(271) %24, !120, !DIExpression(), !122)
  store i64 2594073385365438468, ptr addrspace(271) %24, align 8, !dbg !145
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 88, !dbg !146
  store i64 81, ptr addrspace(271) %25, align 8, !dbg !147
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 96, !dbg !148
    #dbg_value(ptr addrspace(271) %26, !120, !DIExpression(), !122)
  %27 = zext i32 %8 to i64, !dbg !149
  %28 = or disjoint i64 %27, 4575657221408423936, !dbg !150
  store i64 %28, ptr addrspace(271) %26, align 8, !dbg !151
  %29 = fmul float %0, 1.600000e+01, !dbg !152
  %30 = fptosi float %29 to i32, !dbg !153
  %31 = add nsw i32 %30, 28672, !dbg !154
  %32 = sext i32 %31 to i64, !dbg !155
  %33 = fmul float %1, 1.600000e+01, !dbg !156
  %34 = fptosi float %33 to i32, !dbg !157
  %35 = add nsw i32 %34, 29184, !dbg !158
  %36 = sext i32 %35 to i64, !dbg !159
  %37 = shl nsw i64 %36, 16, !dbg !160
  %38 = or i64 %37, %32, !dbg !161
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 104, !dbg !162
  store i64 %38, ptr addrspace(271) %39, align 8, !dbg !163
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 112, !dbg !164
    #dbg_value(ptr addrspace(271) %40, !120, !DIExpression(), !122)
  %41 = zext i32 %9 to i64, !dbg !165
  %42 = or disjoint i64 %41, 4575657221408423936, !dbg !166
  store i64 %42, ptr addrspace(271) %40, align 8, !dbg !167
  %43 = fmul float %2, 1.600000e+01, !dbg !168
  %44 = fptosi float %43 to i32, !dbg !169
  %45 = add nsw i32 %44, 28672, !dbg !170
  %46 = sext i32 %45 to i64, !dbg !171
  %47 = fmul float %3, 1.600000e+01, !dbg !172
  %48 = fptosi float %47 to i32, !dbg !173
  %49 = add nsw i32 %48, 29184, !dbg !174
  %50 = sext i32 %49 to i64, !dbg !175
  %51 = shl nsw i64 %50, 16, !dbg !176
  %52 = or i64 %51, %46, !dbg !177
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 120, !dbg !178
  store i64 %52, ptr addrspace(271) %53, align 8, !dbg !179
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 128, !dbg !180
    #dbg_value(ptr addrspace(271) %54, !120, !DIExpression(), !122)
  %55 = zext i32 %10 to i64, !dbg !181
  %56 = or disjoint i64 %55, 4575657221408423936, !dbg !182
  store i64 %56, ptr addrspace(271) %54, align 8, !dbg !183
  %57 = fmul float %4, 1.600000e+01, !dbg !184
  %58 = fptosi float %57 to i32, !dbg !185
  %59 = add nsw i32 %58, 28672, !dbg !186
  %60 = sext i32 %59 to i64, !dbg !187
  %61 = fmul float %5, 1.600000e+01, !dbg !188
  %62 = fptosi float %61 to i32, !dbg !189
  %63 = add nsw i32 %62, 29184, !dbg !190
  %64 = sext i32 %63 to i64, !dbg !191
  %65 = shl nsw i64 %64, 16, !dbg !192
  %66 = or i64 %65, %60, !dbg !193
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 136, !dbg !194
  store i64 %66, ptr addrspace(271) %67, align 8, !dbg !195
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 144, !dbg !196
    #dbg_value(ptr addrspace(271) %68, !120, !DIExpression(), !122)
  %69 = zext i32 %11 to i64, !dbg !197
  %70 = or disjoint i64 %69, 4575657221408423936, !dbg !198
  store i64 %70, ptr addrspace(271) %68, align 8, !dbg !199
  %71 = fmul float %6, 1.600000e+01, !dbg !200
  %72 = fptosi float %71 to i32, !dbg !201
  %73 = add nsw i32 %72, 28672, !dbg !202
  %74 = sext i32 %73 to i64, !dbg !203
  %75 = fmul float %7, 1.600000e+01, !dbg !204
  %76 = fptosi float %75 to i32, !dbg !205
  %77 = add nsw i32 %76, 29184, !dbg !206
  %78 = sext i32 %77 to i64, !dbg !207
  %79 = shl nsw i64 %78, 16, !dbg !208
  %80 = or i64 %79, %74, !dbg !209
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 152, !dbg !210
  store i64 %80, ptr addrspace(271) %81, align 8, !dbg !211
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 160, !dbg !212
    #dbg_value(ptr addrspace(271) %82, !120, !DIExpression(), !122)
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !213
  tail call void @Dma_EndDirect(ptr noundef %83) #9, !dbg !214
  ret void, !dbg !215
}

; Function Attrs: noimplicitfloat
declare !dbg !216 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !220 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @Ps_Copy(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #3 !dbg !223 {
    #dbg_value(ptr %0, !230, !DIExpression(), !234)
    #dbg_value(ptr %1, !231, !DIExpression(), !234)
    #dbg_value(i32 %2, !232, !DIExpression(), !234)
    #dbg_value(i32 0, !233, !DIExpression(), !234)
  %4 = add i32 %2, -1
    #dbg_value(i32 0, !233, !DIExpression(), !234)
  %5 = icmp sgt i32 %2, 1, !dbg !235
  br i1 %5, label %6, label %22, !dbg !237

6:                                                ; preds = %3
  %7 = zext nneg i32 %4 to i64, !dbg !238
  br label %8, !dbg !239

8:                                                ; preds = %6, %13
  %9 = phi i64 [ 0, %6 ], [ %15, %13 ]
    #dbg_value(i64 %9, !233, !DIExpression(), !234)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 %9, !dbg !240
  %11 = load i8, ptr %10, align 1, !dbg !240
  %12 = icmp eq i8 %11, 0, !dbg !241
  br i1 %12, label %17, label %13, !dbg !242

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 %9, !dbg !243
  store i8 %11, ptr %14, align 1, !dbg !245
  %15 = add nuw nsw i64 %9, 1, !dbg !246
    #dbg_value(i64 %15, !233, !DIExpression(), !234)
  %16 = icmp eq i64 %15, %7, !dbg !238
  br i1 %16, label %19, label %8, !dbg !247, !llvm.loop !248

17:                                               ; preds = %8
  %18 = trunc nuw nsw i64 %9 to i32
  br label %19, !dbg !250

19:                                               ; preds = %13, %17
  %20 = phi i32 [ %18, %17 ], [ %4, %13 ]
  %21 = zext nneg i32 %20 to i64, !dbg !250
  br label %22, !dbg !250

22:                                               ; preds = %19, %3
  %23 = phi i64 [ 0, %3 ], [ %21, %19 ], !dbg !251
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 %23, !dbg !250
  store i8 0, ptr %24, align 1, !dbg !252
  ret void, !dbg !253
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @Ps_Cat(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #3 !dbg !254 {
    #dbg_value(ptr %0, !256, !DIExpression(), !260)
    #dbg_value(ptr %1, !257, !DIExpression(), !260)
    #dbg_value(i32 %2, !258, !DIExpression(), !260)
    #dbg_value(i32 0, !259, !DIExpression(), !260)
  %4 = add i32 %2, -1
  %5 = icmp sgt i32 %2, 1, !dbg !261
  br i1 %5, label %6, label %18, !dbg !262

6:                                                ; preds = %3
  %7 = zext nneg i32 %4 to i64, !dbg !263
  br label %8, !dbg !264

8:                                                ; preds = %6, %13
  %9 = phi i64 [ 0, %6 ], [ %14, %13 ]
    #dbg_value(i64 %9, !259, !DIExpression(), !260)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 %9, !dbg !265
  %11 = load i8, ptr %10, align 1, !dbg !265
  %12 = icmp eq i8 %11, 0, !dbg !266
  br i1 %12, label %16, label %13, !dbg !267

13:                                               ; preds = %8
  %14 = add nuw nsw i64 %9, 1, !dbg !268
    #dbg_value(i64 %14, !259, !DIExpression(), !260)
  %15 = icmp eq i64 %14, %7, !dbg !263
  br i1 %15, label %18, label %8, !dbg !270, !llvm.loop !271

16:                                               ; preds = %8
  %17 = trunc nuw nsw i64 %9 to i32
  br label %18, !dbg !273

18:                                               ; preds = %13, %16, %3
  %19 = phi i32 [ 0, %3 ], [ %17, %16 ], [ %4, %13 ], !dbg !260
  %20 = zext nneg i32 %19 to i64, !dbg !273
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 %20, !dbg !273
  %22 = sub nsw i32 %2, %19, !dbg !274
    #dbg_value(ptr %21, !230, !DIExpression(), !275)
    #dbg_value(ptr %1, !231, !DIExpression(), !275)
    #dbg_value(i32 %22, !232, !DIExpression(), !275)
    #dbg_value(i32 0, !233, !DIExpression(), !275)
  %23 = icmp sgt i32 %22, 1, !dbg !277
  br i1 %23, label %24, label %38, !dbg !278

24:                                               ; preds = %18
  %25 = add nsw i32 %22, -1
  %26 = zext nneg i32 %25 to i64, !dbg !279
  br label %27, !dbg !280

27:                                               ; preds = %32, %24
  %28 = phi i64 [ 0, %24 ], [ %34, %32 ]
    #dbg_value(i64 %28, !233, !DIExpression(), !275)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 %28, !dbg !281
  %30 = load i8, ptr %29, align 1, !dbg !281
  %31 = icmp eq i8 %30, 0, !dbg !282
  br i1 %31, label %36, label %32, !dbg !283

32:                                               ; preds = %27
  %33 = getelementptr inbounds nuw i8, ptr %21, i64 %28, !dbg !284
  store i8 %30, ptr %33, align 1, !dbg !285
  %34 = add nuw nsw i64 %28, 1, !dbg !286
    #dbg_value(i64 %34, !233, !DIExpression(), !275)
  %35 = icmp eq i64 %34, %26, !dbg !279
  br i1 %35, label %38, label %27, !dbg !287, !llvm.loop !288

36:                                               ; preds = %27
  %37 = and i64 %28, 4294967295, !dbg !290
  br label %38, !dbg !290

38:                                               ; preds = %32, %36, %18
  %39 = phi i64 [ 0, %18 ], [ %37, %36 ], [ %26, %32 ], !dbg !291
  %40 = getelementptr inbounds nuw i8, ptr %21, i64 %39, !dbg !290
  store i8 0, ptr %40, align 1, !dbg !292
  ret void, !dbg !293
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define dso_local i32 @Ps_Len(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !294 {
    #dbg_value(ptr %0, !298, !DIExpression(), !300)
    #dbg_value(i32 0, !299, !DIExpression(), !300)
  br label %2, !dbg !301

2:                                                ; preds = %2, %1
  %3 = phi i64 [ %7, %2 ], [ 0, %1 ], !dbg !300
    #dbg_value(i64 %3, !299, !DIExpression(), !300)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 %3, !dbg !302
  %5 = load i8, ptr %4, align 1, !dbg !302
  %6 = icmp eq i8 %5, 0, !dbg !303
  %7 = add nuw nsw i64 %3, 1, !dbg !304
    #dbg_value(i64 %7, !299, !DIExpression(), !300)
  br i1 %6, label %8, label %2, !dbg !306, !llvm.loop !307

8:                                                ; preds = %2
  %9 = trunc nuw nsw i64 %3 to i32, !dbg !309
  ret i32 %9, !dbg !309
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Ps_Move(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !310 {
    #dbg_value(ptr %0, !315, !DIExpression(), !380)
    #dbg_value(i32 %1, !316, !DIExpression(), !380)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), !317, !DIExpression(), !380)
  %3 = load i32, ptr %0, align 4, !dbg !381
    #dbg_value(i32 %3, !379, !DIExpression(), !380)
  %4 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 400), align 16, !dbg !382
  %5 = and i32 %4, 8388612, !dbg !384
  %6 = icmp eq i32 %5, 0, !dbg !385
  br i1 %6, label %9, label %7, !dbg !386

7:                                                ; preds = %2
  %8 = add nsw i32 %3, 1, !dbg !387
  br label %15, !dbg !389

9:                                                ; preds = %2
  %10 = and i32 %4, 16777224, !dbg !390
  %11 = icmp eq i32 %10, 0, !dbg !392
  br i1 %11, label %24, label %12, !dbg !393

12:                                               ; preds = %9
  %13 = add i32 %1, -1, !dbg !394
  %14 = add i32 %13, %3, !dbg !396
  br label %15, !dbg !397

15:                                               ; preds = %12, %7
  %16 = phi i32 [ %14, %12 ], [ %8, %7 ]
  %17 = srem i32 %16, %1, !dbg !398
  store i32 %17, ptr %0, align 4, !dbg !398
  %18 = icmp eq i32 %17, %3, !dbg !399
  br i1 %18, label %24, label %19, !dbg !401

19:                                               ; preds = %15
  %20 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #9, !dbg !402
  %21 = load i32, ptr %0, align 4, !dbg !404
  %22 = icmp ne i32 %21, %3, !dbg !405
  %23 = zext i1 %22 to i32, !dbg !406
  br label %24, !dbg !407

24:                                               ; preds = %9, %19, %15
  %25 = phi i32 [ %23, %19 ], [ 0, %15 ], [ 0, %9 ], !dbg !404
  ret i32 %25, !dbg !408
}

; Function Attrs: noimplicitfloat
declare !dbg !409 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -1, 2) i32 @Ps_Side() local_unnamed_addr #5 !dbg !413 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), !417, !DIExpression(), !418)
  %1 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 400), align 16, !dbg !419
  %2 = and i32 %1, 4194306, !dbg !421
  %3 = icmp eq i32 %2, 0, !dbg !422
  %4 = and i32 %1, 2097153, !dbg !423
  %5 = icmp ne i32 %4, 0, !dbg !423
  %6 = sext i1 %5 to i32, !dbg !423
  %7 = select i1 %3, i32 %6, i32 1, !dbg !423
  ret i32 %7, !dbg !424
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Ps_Wrap(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !425 {
    #dbg_value(i32 %0, !429, !DIExpression(), !432)
    #dbg_value(i32 %1, !430, !DIExpression(), !432)
    #dbg_value(i32 %2, !431, !DIExpression(), !432)
  %4 = icmp slt i32 %0, %1, !dbg !433
  %5 = icmp sgt i32 %0, %2, !dbg !434
  %6 = select i1 %5, i32 %1, i32 %0, !dbg !434
  %7 = select i1 %4, i32 %2, i32 %6, !dbg !434
  ret i32 %7, !dbg !435
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_PageSet() local_unnamed_addr #1 !dbg !436 {
  %1 = tail call i32 @Port_PageAspectMilli() #9, !dbg !442
  %2 = sitofp i32 %1 to float, !dbg !443
  %3 = fdiv float %2, 1.000000e+03, !dbg !444
    #dbg_value(float %3, !440, !DIExpression(), !445)
    #dbg_value(float 0x3FF5555540000000, !441, !DIExpression(), !445)
  %4 = fcmp ult float %3, 0x3FF5555540000000, !dbg !446
  br i1 %4, label %7, label %5, !dbg !448

5:                                                ; preds = %0
  %6 = fdiv float 0x4085555540000000, %3, !dbg !449
  br label %10, !dbg !451

7:                                                ; preds = %0
  %8 = fmul float %3, 4.480000e+02, !dbg !452
  %9 = fdiv float %8, 0x3FF5555540000000, !dbg !454
  br label %10

10:                                               ; preds = %7, %5
  %11 = phi float [ 5.120000e+02, %7 ], [ %6, %5 ], !dbg !455
  %12 = phi float [ %9, %7 ], [ 4.480000e+02, %5 ], !dbg !455
  store float %11, ptr @sPsPw, align 4, !dbg !455
  store float %12, ptr @sPsPh, align 4, !dbg !455
  %13 = fsub float 5.120000e+02, %11, !dbg !456
  %14 = fmul float %13, 5.000000e-01, !dbg !457
  store float %14, ptr @sPsPx, align 4, !dbg !458
  %15 = fsub float 4.480000e+02, %12, !dbg !459
  %16 = fmul float %15, 5.000000e-01, !dbg !460
  store float %16, ptr @sPsPy, align 4, !dbg !461
  ret void, !dbg !462
}

; Function Attrs: noimplicitfloat
declare !dbg !463 dso_local i32 @Port_PageAspectMilli() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ps_SetShift(float noundef %0) local_unnamed_addr #6 !dbg !466 {
    #dbg_value(float %0, !470, !DIExpression(), !471)
  store float %0, ptr @sPsShift, align 4, !dbg !472
  ret void, !dbg !473
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @Ps_X(float noundef %0) local_unnamed_addr #5 !dbg !474 {
    #dbg_value(float %0, !478, !DIExpression(), !479)
  %2 = load float, ptr @sPsPx, align 4, !dbg !480
  %3 = load float, ptr @sPsShift, align 4, !dbg !481
  %4 = fadd float %0, %3, !dbg !482
  %5 = load float, ptr @sPsPw, align 4, !dbg !483
  %6 = fmul float %4, %5, !dbg !484
  %7 = fmul float %6, 0x3F60000000000000, !dbg !485
  %8 = fadd float %2, %7, !dbg !486
  ret float %8, !dbg !487
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @Ps_Left() local_unnamed_addr #5 !dbg !488 {
  %1 = load float, ptr @sPsPx, align 4, !dbg !491
  %2 = fmul float %1, -5.120000e+02, !dbg !492
  %3 = load float, ptr @sPsPw, align 4, !dbg !493
  %4 = fdiv float %2, %3, !dbg !494
  ret float %4, !dbg !495
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @Ps_Y(float noundef %0) local_unnamed_addr #5 !dbg !496 {
    #dbg_value(float %0, !498, !DIExpression(), !499)
  %2 = load float, ptr @sPsPy, align 4, !dbg !500
  %3 = load float, ptr @sPsPh, align 4, !dbg !501
  %4 = fmul float %0, %3, !dbg !502
  %5 = fdiv float %4, 4.480000e+02, !dbg !503
  %6 = fadd float %2, %5, !dbg !504
  ret float %6, !dbg !505
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 16384) i32 @Ps_Uv(float noundef %0) local_unnamed_addr #0 !dbg !506 {
    #dbg_value(float %0, !510, !DIExpression(), !512)
  %2 = fmul float %0, 1.024000e+03, !dbg !513
  %3 = fmul float %2, 1.600000e+01, !dbg !514
  %4 = fptosi float %3 to i32, !dbg !515
    #dbg_value(i32 %4, !511, !DIExpression(), !512)
  %5 = tail call i32 @llvm.smax.i32(i32 %4, i32 0), !dbg !516
  %6 = tail call i32 @llvm.umin.i32(i32 %5, i32 16383), !dbg !516
  ret i32 %6, !dbg !517
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_SpriteScreen(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #1 !dbg !518 {
    #dbg_value(i32 %0, !522, !DIExpression(), !534)
    #dbg_value(float %1, !523, !DIExpression(), !534)
    #dbg_value(float %2, !524, !DIExpression(), !534)
    #dbg_value(float %3, !525, !DIExpression(), !534)
    #dbg_value(float %4, !526, !DIExpression(), !534)
    #dbg_value(float %5, !527, !DIExpression(), !534)
    #dbg_value(float %6, !528, !DIExpression(), !534)
    #dbg_value(float %7, !529, !DIExpression(), !534)
    #dbg_value(float %8, !530, !DIExpression(), !534)
    #dbg_value(i32 %9, !531, !DIExpression(), !534)
    #dbg_value(i32 %10, !532, !DIExpression(), !534)
  %12 = icmp sgt i32 %10, 0, !dbg !535
  %13 = fcmp ugt float %3, %1
  %14 = and i1 %13, %12, !dbg !537
  %15 = fcmp ugt float %4, %2
  %16 = and i1 %15, %14, !dbg !537
  br i1 %16, label %17, label %96, !dbg !537

17:                                               ; preds = %11
  %18 = tail call i32 @llvm.umin.i32(i32 %10, i32 128), !dbg !538
    #dbg_value(i32 %18, !532, !DIExpression(), !534)
  %19 = tail call ptr @Dma_BeginDirect() #9, !dbg !540
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !541
    #dbg_value(ptr addrspace(271) %20, !533, !DIExpression(), !534)
  store i64 1152921504606879748, ptr addrspace(271) %20, align 8, !dbg !542
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !543
  store i64 14, ptr addrspace(271) %21, align 8, !dbg !544
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !545
    #dbg_value(ptr addrspace(271) %22, !533, !DIExpression(), !534)
  store i64 68, ptr addrspace(271) %22, align 8, !dbg !546
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 24, !dbg !547
  store i64 66, ptr addrspace(271) %23, align 8, !dbg !548
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 32, !dbg !549
    #dbg_value(ptr addrspace(271) %24, !533, !DIExpression(), !534)
  store i64 96, ptr addrspace(271) %24, align 8, !dbg !550
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 40, !dbg !551
  store i64 20, ptr addrspace(271) %25, align 8, !dbg !552
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 48, !dbg !553
    #dbg_value(ptr addrspace(271) %26, !533, !DIExpression(), !534)
  store i64 196608, ptr addrspace(271) %26, align 8, !dbg !554
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 56, !dbg !555
  store i64 71, ptr addrspace(271) %27, align 8, !dbg !556
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 64, !dbg !557
    #dbg_value(ptr addrspace(271) %28, !533, !DIExpression(), !534)
  store i64 5, ptr addrspace(271) %28, align 8, !dbg !558
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 72, !dbg !559
  store i64 8, ptr addrspace(271) %29, align 8, !dbg !560
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 80, !dbg !561
    #dbg_value(ptr addrspace(271) %30, !533, !DIExpression(), !534)
  store i64 -8935141660703031295, ptr addrspace(271) %30, align 8, !dbg !562
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 88, !dbg !563
  store i64 1397950177, ptr addrspace(271) %31, align 8, !dbg !564
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 96, !dbg !565
    #dbg_value(ptr addrspace(271) %32, !533, !DIExpression(), !534)
  %33 = and i32 %9, 16777215, !dbg !566
  %34 = shl nuw i32 %18, 24, !dbg !567
  %35 = or disjoint i32 %34, %33, !dbg !568
  %36 = zext i32 %35 to i64, !dbg !568
  store i64 %36, ptr addrspace(271) %32, align 8, !dbg !569
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 104, !dbg !570
  store i64 0, ptr addrspace(271) %37, align 8, !dbg !571
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 112, !dbg !572
    #dbg_value(ptr addrspace(271) %38, !533, !DIExpression(), !534)
  %39 = and i32 %0, 16383, !dbg !573
  %40 = zext nneg i32 %39 to i64, !dbg !574
  %41 = shl nuw nsw i64 %40, 37, !dbg !575
  %42 = or disjoint i64 %41, 28593635329, !dbg !576
  store i64 %42, ptr addrspace(271) %38, align 8, !dbg !577
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 120, !dbg !578
  store i64 342, ptr addrspace(271) %43, align 8, !dbg !579
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 128, !dbg !580
    #dbg_value(ptr addrspace(271) %44, !533, !DIExpression(), !534)
    #dbg_value(float %5, !510, !DIExpression(), !581)
  %45 = fmul float %5, 1.024000e+03, !dbg !583
  %46 = fmul float %45, 1.600000e+01, !dbg !584
  %47 = fptosi float %46 to i32, !dbg !585
    #dbg_value(i32 %47, !511, !DIExpression(), !581)
  %48 = tail call i32 @llvm.smax.i32(i32 %47, i32 0), !dbg !586
  %49 = tail call range(i32 0, 16384) i32 @llvm.umin.i32(i32 %48, i32 16383), !dbg !586
    #dbg_value(float %6, !510, !DIExpression(), !587)
  %50 = fmul float %6, 1.024000e+03, !dbg !589
  %51 = fmul float %50, 1.600000e+01, !dbg !590
  %52 = fptosi float %51 to i32, !dbg !591
    #dbg_value(i32 %52, !511, !DIExpression(), !587)
  %53 = tail call i32 @llvm.smax.i32(i32 %52, i32 0), !dbg !592
  %54 = tail call range(i32 0, 16384) i32 @llvm.umin.i32(i32 %53, i32 16383), !dbg !592
  %55 = shl nuw nsw i32 %54, 16, !dbg !593
  %56 = or disjoint i32 %55, %49, !dbg !594
  %57 = zext nneg i32 %56 to i64, !dbg !594
  store i64 %57, ptr addrspace(271) %44, align 8, !dbg !595
  %58 = fmul float %1, 1.600000e+01, !dbg !596
  %59 = fptosi float %58 to i32, !dbg !597
  %60 = add nsw i32 %59, 28672, !dbg !598
  %61 = sext i32 %60 to i64, !dbg !599
  %62 = fmul float %2, 1.600000e+01, !dbg !600
  %63 = fptosi float %62 to i32, !dbg !601
  %64 = add nsw i32 %63, 29184, !dbg !602
  %65 = sext i32 %64 to i64, !dbg !603
  %66 = shl nsw i64 %65, 16, !dbg !604
  %67 = or i64 %66, %61, !dbg !605
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 136, !dbg !606
  store i64 %67, ptr addrspace(271) %68, align 8, !dbg !607
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 144, !dbg !608
    #dbg_value(ptr addrspace(271) %69, !533, !DIExpression(), !534)
    #dbg_value(float %7, !510, !DIExpression(), !609)
  %70 = fmul float %7, 1.024000e+03, !dbg !611
  %71 = fmul float %70, 1.600000e+01, !dbg !612
  %72 = fptosi float %71 to i32, !dbg !613
    #dbg_value(i32 %72, !511, !DIExpression(), !609)
  %73 = tail call i32 @llvm.smax.i32(i32 %72, i32 0), !dbg !614
  %74 = tail call range(i32 0, 16384) i32 @llvm.umin.i32(i32 %73, i32 16383), !dbg !614
    #dbg_value(float %8, !510, !DIExpression(), !615)
  %75 = fmul float %8, 1.024000e+03, !dbg !617
  %76 = fmul float %75, 1.600000e+01, !dbg !618
  %77 = fptosi float %76 to i32, !dbg !619
    #dbg_value(i32 %77, !511, !DIExpression(), !615)
  %78 = tail call i32 @llvm.smax.i32(i32 %77, i32 0), !dbg !620
  %79 = tail call range(i32 0, 16384) i32 @llvm.umin.i32(i32 %78, i32 16383), !dbg !620
  %80 = shl nuw nsw i32 %79, 16, !dbg !621
  %81 = or disjoint i32 %80, %74, !dbg !622
  %82 = zext nneg i32 %81 to i64, !dbg !622
  store i64 %82, ptr addrspace(271) %69, align 8, !dbg !623
  %83 = fmul float %3, 1.600000e+01, !dbg !624
  %84 = fptosi float %83 to i32, !dbg !625
  %85 = add nsw i32 %84, 28672, !dbg !626
  %86 = sext i32 %85 to i64, !dbg !627
  %87 = fmul float %4, 1.600000e+01, !dbg !628
  %88 = fptosi float %87 to i32, !dbg !629
  %89 = add nsw i32 %88, 29184, !dbg !630
  %90 = sext i32 %89 to i64, !dbg !631
  %91 = shl nsw i64 %90, 16, !dbg !632
  %92 = or i64 %91, %86, !dbg !633
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 152, !dbg !634
  store i64 %92, ptr addrspace(271) %93, align 8, !dbg !635
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 160, !dbg !636
    #dbg_value(ptr addrspace(271) %94, !533, !DIExpression(), !534)
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !637
  tail call void @Dma_EndDirect(ptr noundef %95) #9, !dbg !638
  br label %96, !dbg !639

96:                                               ; preds = %11, %17
  ret void, !dbg !640
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Sprite(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #1 !dbg !641 {
    #dbg_value(i32 %0, !643, !DIExpression(), !666)
    #dbg_value(float %1, !644, !DIExpression(), !666)
    #dbg_value(float %2, !645, !DIExpression(), !666)
    #dbg_value(float %3, !646, !DIExpression(), !666)
    #dbg_value(float %4, !647, !DIExpression(), !666)
    #dbg_value(float %5, !648, !DIExpression(), !666)
    #dbg_value(float %6, !649, !DIExpression(), !666)
    #dbg_value(float %7, !650, !DIExpression(), !666)
    #dbg_value(float %8, !651, !DIExpression(), !666)
    #dbg_value(i32 %9, !652, !DIExpression(), !666)
    #dbg_value(i32 %10, !653, !DIExpression(), !666)
    #dbg_value(i32 %10, !654, !DIExpression(), !667)
    #dbg_value(i32 %9, !656, !DIExpression(), !667)
    #dbg_value(float %8, !657, !DIExpression(), !667)
    #dbg_value(float %7, !658, !DIExpression(), !667)
    #dbg_value(float %6, !659, !DIExpression(), !667)
    #dbg_value(float %5, !660, !DIExpression(), !667)
    #dbg_value(float %4, !498, !DIExpression(), !668)
  %12 = load float, ptr @sPsPy, align 4, !dbg !670
  %13 = load float, ptr @sPsPh, align 4, !dbg !671
  %14 = fmul float %4, %13, !dbg !672
  %15 = fdiv float %14, 4.480000e+02, !dbg !673
  %16 = fadd float %12, %15, !dbg !674
    #dbg_value(float %16, !661, !DIExpression(), !667)
    #dbg_value(float %3, !478, !DIExpression(), !675)
  %17 = load float, ptr @sPsPx, align 4, !dbg !677
  %18 = load float, ptr @sPsShift, align 4, !dbg !678
  %19 = fadd float %3, %18, !dbg !679
  %20 = load float, ptr @sPsPw, align 4, !dbg !680
  %21 = fmul float %19, %20, !dbg !681
  %22 = fmul float %21, 0x3F60000000000000, !dbg !682
  %23 = fadd float %17, %22, !dbg !683
    #dbg_value(float %23, !662, !DIExpression(), !667)
    #dbg_value(float %2, !498, !DIExpression(), !684)
  %24 = fmul float %2, %13, !dbg !686
  %25 = fdiv float %24, 4.480000e+02, !dbg !687
  %26 = fadd float %12, %25, !dbg !688
    #dbg_value(float %26, !663, !DIExpression(), !667)
    #dbg_value(float %1, !478, !DIExpression(), !689)
  %27 = fadd float %1, %18, !dbg !691
  %28 = fmul float %27, %20, !dbg !692
  %29 = fmul float %28, 0x3F60000000000000, !dbg !693
  %30 = fadd float %17, %29, !dbg !694
    #dbg_value(float %30, !664, !DIExpression(), !667)
    #dbg_value(i32 %0, !665, !DIExpression(), !667)
  tail call void @Ps_SpriteScreen(i32 noundef %0, float noundef %30, float noundef %26, float noundef %23, float noundef %16, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9, i32 noundef %10) #10, !dbg !695
  ret void, !dbg !696
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local float @Ps_PicW(i32 noundef %0) local_unnamed_addr #0 !dbg !697 {
    #dbg_value(i32 %0, !701, !DIExpression(), !702)
  %2 = sext i32 %0 to i64, !dbg !703
  %3 = getelementptr inbounds [3 x i16], ptr @sTboSize, i64 %2, !dbg !703
  %4 = load i16, ptr %3, align 2, !dbg !704
  %5 = uitofp i16 %4 to float, !dbg !705
  ret float %5, !dbg !706
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local float @Ps_PicH(i32 noundef %0) local_unnamed_addr #0 !dbg !707 {
    #dbg_value(i32 %0, !709, !DIExpression(), !710)
  %2 = sext i32 %0 to i64, !dbg !711
  %3 = getelementptr inbounds [3 x i16], ptr @sTboSize, i64 %2, !dbg !711
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2, !dbg !711
  %5 = load i16, ptr %4, align 2, !dbg !712
  %6 = uitofp i16 %5 to float, !dbg !713
  ret float %6, !dbg !714
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Stand(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !715 {
    #dbg_value(i32 %0, !719, !DIExpression(), !725)
    #dbg_value(float %1, !720, !DIExpression(), !725)
    #dbg_value(float %2, !721, !DIExpression(), !725)
    #dbg_value(float %3, !722, !DIExpression(), !725)
    #dbg_value(i32 %4, !723, !DIExpression(), !725)
    #dbg_value(i32 %0, !701, !DIExpression(), !726)
  %6 = sext i32 %0 to i64, !dbg !728
  %7 = getelementptr inbounds [3 x i16], ptr @sTboSize, i64 %6, !dbg !728
  %8 = load i16, ptr %7, align 2, !dbg !729
  %9 = uitofp i16 %8 to float, !dbg !730
  %10 = fmul float %3, %9, !dbg !731
    #dbg_value(i32 %0, !709, !DIExpression(), !732)
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 2, !dbg !734
  %12 = load i16, ptr %11, align 2, !dbg !735
  %13 = uitofp i16 %12 to float, !dbg !736
  %14 = fdiv float %10, %13, !dbg !737
  %15 = fmul float %14, 0x3FEB6C8B40000000, !dbg !738
    #dbg_value(float %15, !724, !DIExpression(), !725)
  %16 = fmul float %15, 5.000000e-01, !dbg !739
  %17 = fsub float %1, %16, !dbg !740
  %18 = fsub float %2, %3, !dbg !741
  %19 = fadd float %1, %16, !dbg !742
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %17, float noundef %18, float noundef %19, float noundef %2, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef %4) #10, !dbg !743
  ret void, !dbg !744
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Icon(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !745 {
    #dbg_value(i32 %0, !747, !DIExpression(), !752)
    #dbg_value(float %1, !748, !DIExpression(), !752)
    #dbg_value(float %2, !749, !DIExpression(), !752)
    #dbg_value(float %3, !750, !DIExpression(), !752)
    #dbg_value(i32 %4, !751, !DIExpression(), !752)
  %6 = fmul float %3, 5.000000e-01, !dbg !753
  %7 = fadd float %2, %6, !dbg !754
    #dbg_value(i32 %0, !719, !DIExpression(), !755)
    #dbg_value(float %1, !720, !DIExpression(), !755)
    #dbg_value(float %7, !721, !DIExpression(), !755)
    #dbg_value(float %3, !722, !DIExpression(), !755)
    #dbg_value(i32 %4, !723, !DIExpression(), !755)
    #dbg_value(i32 %0, !701, !DIExpression(), !757)
  %8 = sext i32 %0 to i64, !dbg !759
  %9 = getelementptr inbounds [3 x i16], ptr @sTboSize, i64 %8, !dbg !759
  %10 = load i16, ptr %9, align 2, !dbg !760
  %11 = uitofp i16 %10 to float, !dbg !761
  %12 = fmul float %3, %11, !dbg !762
    #dbg_value(i32 %0, !709, !DIExpression(), !763)
  %13 = getelementptr inbounds nuw i8, ptr %9, i64 2, !dbg !765
  %14 = load i16, ptr %13, align 2, !dbg !766
  %15 = uitofp i16 %14 to float, !dbg !767
  %16 = fdiv float %12, %15, !dbg !768
  %17 = fmul float %16, 0x3FEB6C8B40000000, !dbg !769
    #dbg_value(float %17, !724, !DIExpression(), !755)
  %18 = fmul float %17, 5.000000e-01, !dbg !770
  %19 = fsub float %1, %18, !dbg !771
  %20 = fsub float %7, %3, !dbg !772
  %21 = fadd float %1, %18, !dbg !773
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %19, float noundef %20, float noundef %21, float noundef %7, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef %4) #10, !dbg !774
  ret void, !dbg !775
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Pill(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !776 {
    #dbg_value(i32 %0, !780, !DIExpression(), !791)
    #dbg_value(float %1, !781, !DIExpression(), !791)
    #dbg_value(float %2, !782, !DIExpression(), !791)
    #dbg_value(float %3, !783, !DIExpression(), !791)
    #dbg_value(float %4, !784, !DIExpression(), !791)
    #dbg_value(i32 %5, !785, !DIExpression(), !791)
    #dbg_value(i32 %0, !701, !DIExpression(), !792)
  %7 = sext i32 %0 to i64, !dbg !794
  %8 = getelementptr inbounds [3 x i16], ptr @sTboSize, i64 %7, !dbg !794
  %9 = load i16, ptr %8, align 2, !dbg !795
  %10 = uitofp i16 %9 to float, !dbg !796
    #dbg_value(float %10, !786, !DIExpression(), !791)
    #dbg_value(i32 %0, !709, !DIExpression(), !797)
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 2, !dbg !799
  %12 = load i16, ptr %11, align 2, !dbg !800
  %13 = uitofp i16 %12 to float, !dbg !801
    #dbg_value(float %13, !787, !DIExpression(), !791)
  %14 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !802
  %15 = load i16, ptr %14, align 2, !dbg !803
  %16 = uitofp i16 %15 to float, !dbg !804
    #dbg_value(float %16, !788, !DIExpression(), !791)
  %17 = fsub float %4, %2, !dbg !805
  %18 = fmul float %17, %16, !dbg !806
  %19 = fdiv float %18, %13, !dbg !807
  %20 = fmul float %19, 0x3FEB6C8B40000000, !dbg !808
    #dbg_value(float %20, !789, !DIExpression(), !791)
    #dbg_value(float poison, !790, !DIExpression(), !791)
  %21 = fmul float %20, 2.000000e+00, !dbg !809
  %22 = fsub float %3, %1, !dbg !811
  %23 = fcmp ogt float %21, %22, !dbg !812
  %24 = fmul float %22, 5.000000e-01, !dbg !813
  %25 = select i1 %23, float %24, float %20, !dbg !813
  %26 = fdiv float %16, %10, !dbg !814
    #dbg_value(float %26, !790, !DIExpression(), !791)
    #dbg_value(float %25, !789, !DIExpression(), !791)
  %27 = fadd float %1, %25, !dbg !815
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %1, float noundef %2, float noundef %27, float noundef %4, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %26, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef %5) #10, !dbg !816
  %28 = fsub float %3, %25, !dbg !817
  %29 = fsub float 1.000000e+00, %26, !dbg !818
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %27, float noundef %2, float noundef %28, float noundef %4, float noundef %26, float noundef 0.000000e+00, float noundef %29, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef %5) #10, !dbg !819
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %28, float noundef %2, float noundef %3, float noundef %4, float noundef %29, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef %5) #10, !dbg !820
  ret void, !dbg !821
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Panel(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !822 {
    #dbg_value(i32 %0, !824, !DIExpression(), !842)
    #dbg_value(float %1, !825, !DIExpression(), !842)
    #dbg_value(float %2, !826, !DIExpression(), !842)
    #dbg_value(float %3, !827, !DIExpression(), !842)
    #dbg_value(float %4, !828, !DIExpression(), !842)
    #dbg_value(i32 %5, !829, !DIExpression(), !842)
    #dbg_value(i32 %0, !701, !DIExpression(), !843)
    #dbg_value(float poison, !830, !DIExpression(), !842)
    #dbg_value(i32 %0, !709, !DIExpression(), !845)
    #dbg_value(float poison, !831, !DIExpression(), !842)
    #dbg_value(float poison, !832, !DIExpression(), !842)
    #dbg_value(float poison, !833, !DIExpression(), !842)
    #dbg_value(float poison, !833, !DIExpression(), !842)
    #dbg_value(float poison, !834, !DIExpression(), !842)
    #dbg_value(float 0.000000e+00, !835, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !842)
    #dbg_value(float poison, !835, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !842)
    #dbg_value(float poison, !835, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !842)
    #dbg_value(float 1.000000e+00, !835, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !842)
    #dbg_assign(float 0.000000e+00, !837, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !847, ptr undef, !DIExpression(), !842)
    #dbg_value(float poison, !837, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !842)
    #dbg_value(float poison, !837, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !842)
    #dbg_value(float 1.000000e+00, !837, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !842)
    #dbg_value(float %1, !838, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !842)
    #dbg_value(float poison, !838, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !842)
    #dbg_value(float poison, !838, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !842)
    #dbg_value(float %3, !838, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !842)
    #dbg_assign(float %2, !839, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !848, ptr undef, !DIExpression(), !842)
    #dbg_value(float poison, !839, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !842)
    #dbg_value(float poison, !839, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !842)
    #dbg_value(float %4, !839, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !842)
    #dbg_value(i32 0, !841, !DIExpression(), !842)
  %7 = sext i32 %0 to i64, !dbg !849
  %8 = getelementptr inbounds [3 x i16], ptr @sTboSize, i64 %7, !dbg !849
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !850
  %10 = load i16, ptr %9, align 2, !dbg !851
  %11 = uitofp i16 %10 to float, !dbg !852
    #dbg_value(float %11, !832, !DIExpression(), !842)
  %12 = fmul float %11, 0x3FCC28F5C0000000, !dbg !853
    #dbg_value(float %12, !833, !DIExpression(), !842)
  %13 = fsub float %4, %2, !dbg !854
  %14 = fmul float %13, 0x3FD5C28F40000000, !dbg !856
  %15 = fcmp ogt float %12, %14, !dbg !857
  %16 = select i1 %15, float %14, float %12, !dbg !858
    #dbg_value(float %16, !833, !DIExpression(), !842)
  %17 = fsub float %4, %16, !dbg !859
    #dbg_value(float %17, !839, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !842)
  %18 = fadd float %2, %16, !dbg !860
    #dbg_value(float %18, !839, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !842)
  %19 = fmul float %16, 0x3FEB6C8B40000000, !dbg !861
    #dbg_value(float %19, !834, !DIExpression(), !842)
  %20 = fsub float %3, %19, !dbg !862
    #dbg_value(float %20, !838, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !842)
  %21 = fadd float %1, %19, !dbg !863
    #dbg_value(float %21, !838, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !842)
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 2, !dbg !864
  %23 = load i16, ptr %22, align 2, !dbg !865
  %24 = uitofp i16 %23 to float, !dbg !866
    #dbg_value(float %24, !831, !DIExpression(), !842)
  %25 = fdiv float %11, %24, !dbg !867
    #dbg_value(float %25, !837, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !842)
  %26 = fsub float 1.000000e+00, %25, !dbg !868
    #dbg_value(float %26, !837, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !842)
  %27 = load i16, ptr %8, align 2, !dbg !869
  %28 = uitofp i16 %27 to float, !dbg !870
    #dbg_value(float %28, !830, !DIExpression(), !842)
  %29 = fdiv float %11, %28, !dbg !871
    #dbg_value(float %29, !835, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !842)
  %30 = fsub float 1.000000e+00, %29, !dbg !872
    #dbg_value(float %30, !835, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !842)
    #dbg_value(i64 0, !841, !DIExpression(), !842)
    #dbg_value(i64 0, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %1, float noundef %2, float noundef %21, float noundef %18, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %29, float noundef %25, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 1, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %21, float noundef %2, float noundef %20, float noundef %18, float noundef %29, float noundef 0.000000e+00, float noundef %30, float noundef %25, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 2, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %20, float noundef %2, float noundef %3, float noundef %18, float noundef %30, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef %25, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 1, !841, !DIExpression(), !842)
    #dbg_value(i64 0, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %1, float noundef %18, float noundef %21, float noundef %17, float noundef 0.000000e+00, float noundef %25, float noundef %29, float noundef %26, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 1, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %21, float noundef %18, float noundef %20, float noundef %17, float noundef %29, float noundef %25, float noundef %30, float noundef %26, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 2, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %20, float noundef %18, float noundef %3, float noundef %17, float noundef %30, float noundef %25, float noundef 1.000000e+00, float noundef %26, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 2, !841, !DIExpression(), !842)
    #dbg_value(i64 0, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %1, float noundef %17, float noundef %21, float noundef %4, float noundef 0.000000e+00, float noundef %26, float noundef %29, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 1, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %21, float noundef %17, float noundef %20, float noundef %4, float noundef %29, float noundef %26, float noundef %30, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 2, !840, !DIExpression(), !842)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %20, float noundef %17, float noundef %3, float noundef %4, float noundef %30, float noundef %26, float noundef 1.000000e+00, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef %5) #10, !dbg !873
    #dbg_value(i64 3, !840, !DIExpression(), !842)
    #dbg_value(i64 3, !841, !DIExpression(), !842)
  ret void, !dbg !878
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Quad(float noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #1 !dbg !879 {
    #dbg_value(float %0, !881, !DIExpression(), !906)
    #dbg_value(float %1, !882, !DIExpression(), !906)
    #dbg_value(float %2, !883, !DIExpression(), !906)
    #dbg_value(float %3, !884, !DIExpression(), !906)
    #dbg_value(float %4, !885, !DIExpression(), !906)
    #dbg_value(float %5, !886, !DIExpression(), !906)
    #dbg_value(float %6, !887, !DIExpression(), !906)
    #dbg_value(float %7, !888, !DIExpression(), !906)
    #dbg_value(i32 %8, !889, !DIExpression(), !906)
    #dbg_value(i32 %9, !890, !DIExpression(), !906)
    #dbg_value(i32 %10, !891, !DIExpression(), !906)
    #dbg_value(i32 %11, !892, !DIExpression(), !906)
    #dbg_value(i32 %11, !893, !DIExpression(), !907)
    #dbg_value(i32 %10, !895, !DIExpression(), !907)
    #dbg_value(i32 %9, !896, !DIExpression(), !907)
    #dbg_value(i32 %8, !897, !DIExpression(), !907)
    #dbg_value(float %7, !498, !DIExpression(), !908)
  %13 = load float, ptr @sPsPy, align 4, !dbg !910
  %14 = load float, ptr @sPsPh, align 4, !dbg !911
  %15 = fmul float %7, %14, !dbg !912
  %16 = fdiv float %15, 4.480000e+02, !dbg !913
  %17 = fadd float %13, %16, !dbg !914
    #dbg_value(float %17, !898, !DIExpression(), !907)
    #dbg_value(float %6, !478, !DIExpression(), !915)
  %18 = load float, ptr @sPsPx, align 4, !dbg !917
  %19 = load float, ptr @sPsShift, align 4, !dbg !918
  %20 = fadd float %6, %19, !dbg !919
  %21 = load float, ptr @sPsPw, align 4, !dbg !920
  %22 = fmul float %20, %21, !dbg !921
  %23 = fmul float %22, 0x3F60000000000000, !dbg !922
  %24 = fadd float %18, %23, !dbg !923
    #dbg_value(float %24, !899, !DIExpression(), !907)
    #dbg_value(float %5, !498, !DIExpression(), !924)
  %25 = fmul float %5, %14, !dbg !926
  %26 = fdiv float %25, 4.480000e+02, !dbg !927
  %27 = fadd float %13, %26, !dbg !928
    #dbg_value(float %27, !900, !DIExpression(), !907)
    #dbg_value(float %4, !478, !DIExpression(), !929)
  %28 = fadd float %4, %19, !dbg !931
  %29 = fmul float %28, %21, !dbg !932
  %30 = fmul float %29, 0x3F60000000000000, !dbg !933
  %31 = fadd float %18, %30, !dbg !934
    #dbg_value(float %31, !901, !DIExpression(), !907)
    #dbg_value(float %3, !498, !DIExpression(), !935)
  %32 = fmul float %3, %14, !dbg !937
  %33 = fdiv float %32, 4.480000e+02, !dbg !938
  %34 = fadd float %13, %33, !dbg !939
    #dbg_value(float %34, !902, !DIExpression(), !907)
    #dbg_value(float %2, !478, !DIExpression(), !940)
  %35 = fadd float %2, %19, !dbg !942
  %36 = fmul float %35, %21, !dbg !943
  %37 = fmul float %36, 0x3F60000000000000, !dbg !944
  %38 = fadd float %18, %37, !dbg !945
    #dbg_value(float %38, !903, !DIExpression(), !907)
    #dbg_value(float %1, !498, !DIExpression(), !946)
  %39 = fmul float %1, %14, !dbg !948
  %40 = fdiv float %39, 4.480000e+02, !dbg !949
  %41 = fadd float %13, %40, !dbg !950
    #dbg_value(float %41, !904, !DIExpression(), !907)
    #dbg_value(float %0, !478, !DIExpression(), !951)
  %42 = fadd float %0, %19, !dbg !953
  %43 = fmul float %42, %21, !dbg !954
  %44 = fmul float %43, 0x3F60000000000000, !dbg !955
  %45 = fadd float %18, %44, !dbg !956
    #dbg_value(float %45, !905, !DIExpression(), !907)
  tail call void @Ps_ScreenQuad(float noundef %45, float noundef %41, float noundef %38, float noundef %34, float noundef %31, float noundef %27, float noundef %24, float noundef %17, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) #10, !dbg !957
  ret void, !dbg !958
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Rect(float noundef %0, float noundef %1, float noundef %2, float noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !959 {
    #dbg_value(float %0, !963, !DIExpression(), !969)
    #dbg_value(float %1, !964, !DIExpression(), !969)
    #dbg_value(float %2, !965, !DIExpression(), !969)
    #dbg_value(float %3, !966, !DIExpression(), !969)
    #dbg_value(i32 %4, !967, !DIExpression(), !969)
    #dbg_value(i32 %5, !968, !DIExpression(), !969)
  tail call void @Ps_Quad(float noundef %0, float noundef %1, float noundef %2, float noundef %1, float noundef %0, float noundef %3, float noundef %2, float noundef %3, i32 noundef %4, i32 noundef %4, i32 noundef %5, i32 noundef %5) #10, !dbg !970
  ret void, !dbg !971
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ps_Align(i32 noundef %0) local_unnamed_addr #6 !dbg !972 {
    #dbg_value(i32 %0, !976, !DIExpression(), !977)
  store i32 %0, ptr @sPsAlign, align 4, !dbg !978
  ret void, !dbg !979
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Ps_TextWidth(ptr noundef %0, float noundef %1) local_unnamed_addr #1 !dbg !980 {
    #dbg_value(ptr %0, !984, !DIExpression(), !986)
    #dbg_value(float %1, !985, !DIExpression(), !986)
  %3 = tail call i32 @PortTbo_TextMeasure(ptr noundef %0, i32 noundef 0) #9, !dbg !987
  %4 = sitofp i32 %3 to float, !dbg !988
  %5 = fdiv float %4, 1.000000e+03, !dbg !989
  %6 = fmul float %5, 2.750000e+01, !dbg !990
  %7 = fmul float %1, %6, !dbg !991
  %8 = fmul float %7, 0x3FDF5C28E0000000, !dbg !992
  %9 = fmul float %8, 0x3FEB6C8B40000000, !dbg !993
  ret float %9, !dbg !994
}

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local i32 @PortTbo_TextMeasure(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @Ps_TextTop(float noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !998 {
    #dbg_value(float %0, !1002, !DIExpression(), !1005)
    #dbg_value(float %1, !1003, !DIExpression(), !1005)
  %3 = fmul float %1, 2.750000e+01, !dbg !1006
    #dbg_value(float %3, !1004, !DIExpression(), !1005)
  %4 = fmul float %3, 0x3FDFEF9D80000000, !dbg !1007
  %5 = fsub float %0, %4, !dbg !1008
  ret float %5, !dbg !1009
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 8355712) i32 @Ps_Tint(i32 noundef %0) local_unnamed_addr #0 !dbg !1010 {
    #dbg_value(i32 %0, !1014, !DIExpression(), !1015)
  %2 = lshr i32 %0, 1, !dbg !1016
  %3 = and i32 %2, 8355711, !dbg !1017
  ret i32 %3, !dbg !1018
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @Ps_Mix(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !1019 {
    #dbg_value(i32 %0, !1023, !DIExpression(), !1032)
    #dbg_value(i32 %1, !1024, !DIExpression(), !1032)
    #dbg_value(float %2, !1025, !DIExpression(), !1032)
    #dbg_value(i32 0, !1027, !DIExpression(), !1032)
    #dbg_value(i32 0, !1026, !DIExpression(), !1032)
    #dbg_value(i32 0, !1026, !DIExpression(), !1032)
    #dbg_value(i32 0, !1027, !DIExpression(), !1032)
  %4 = and i32 %0, 255, !dbg !1033
  %5 = uitofp nneg i32 %4 to float, !dbg !1034
    #dbg_value(float %5, !1028, !DIExpression(), !1035)
  %6 = and i32 %1, 255, !dbg !1036
    #dbg_value(float poison, !1031, !DIExpression(), !1035)
  %7 = sub nsw i32 %6, %4, !dbg !1037
  %8 = sitofp i32 %7 to float, !dbg !1037
  %9 = fmul float %2, %8, !dbg !1038
  %10 = fadd float %9, %5, !dbg !1039
  %11 = fptoui float %10 to i32, !dbg !1040
    #dbg_value(i32 %11, !1027, !DIExpression(), !1032)
    #dbg_value(i32 8, !1026, !DIExpression(), !1032)
  %12 = lshr i32 %0, 8, !dbg !1041
  %13 = and i32 %12, 255, !dbg !1042
  %14 = uitofp nneg i32 %13 to float, !dbg !1043
    #dbg_value(float %14, !1028, !DIExpression(), !1035)
  %15 = lshr i32 %1, 8, !dbg !1044
  %16 = and i32 %15, 255, !dbg !1045
  %17 = sub nsw i32 %16, %13, !dbg !1037
  %18 = sitofp i32 %17 to float, !dbg !1037
  %19 = fmul float %2, %18, !dbg !1038
  %20 = fadd float %19, %14, !dbg !1039
  %21 = fptoui float %20 to i32, !dbg !1040
  %22 = shl i32 %21, 8, !dbg !1046
  %23 = or i32 %22, %11, !dbg !1047
    #dbg_value(i32 %23, !1027, !DIExpression(), !1032)
    #dbg_value(i32 16, !1026, !DIExpression(), !1032)
  %24 = lshr i32 %0, 16, !dbg !1041
  %25 = and i32 %24, 255, !dbg !1048
  %26 = uitofp nneg i32 %25 to float, !dbg !1049
    #dbg_value(float %26, !1028, !DIExpression(), !1035)
  %27 = lshr i32 %1, 16, !dbg !1044
  %28 = and i32 %27, 255, !dbg !1050
  %29 = sub nsw i32 %28, %25, !dbg !1037
  %30 = sitofp i32 %29 to float, !dbg !1037
  %31 = fmul float %2, %30, !dbg !1038
  %32 = fadd float %31, %26, !dbg !1039
  %33 = fptoui float %32 to i32, !dbg !1040
  %34 = shl i32 %33, 16, !dbg !1046
  %35 = or i32 %34, %23, !dbg !1051
    #dbg_value(i32 %35, !1027, !DIExpression(), !1032)
    #dbg_value(i32 24, !1026, !DIExpression(), !1032)
  ret i32 %35, !dbg !1052
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Line(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9) local_unnamed_addr #1 !dbg !1053 {
    #dbg_value(i32 %0, !1057, !DIExpression(), !1104)
    #dbg_value(float %1, !1058, !DIExpression(), !1104)
    #dbg_value(float %2, !1059, !DIExpression(), !1104)
    #dbg_value(float %3, !1060, !DIExpression(), !1104)
    #dbg_value(float %4, !1061, !DIExpression(), !1104)
    #dbg_value(i32 %5, !1062, !DIExpression(), !1104)
    #dbg_value(i32 %6, !1063, !DIExpression(), !1104)
    #dbg_value(i32 %7, !1064, !DIExpression(), !1104)
    #dbg_value(i32 %8, !1065, !DIExpression(), !1104)
    #dbg_value(i32 %9, !1066, !DIExpression(), !1104)
  %11 = fdiv float %3, 1.000000e+03, !dbg !1105
    #dbg_value(float %11, !1067, !DIExpression(), !1104)
  %12 = fmul float %11, %4, !dbg !1106
  %13 = fmul float %12, 0x3FEB6C8B40000000, !dbg !1107
    #dbg_value(float %13, !1068, !DIExpression(), !1104)
  %14 = tail call i32 @PortTbo_TextInfo(i32 noundef %0, i32 noundef 4) #9, !dbg !1108
  %15 = sitofp i32 %14 to float, !dbg !1109
  %16 = fmul float %13, %15, !dbg !1110
  %17 = fsub float %1, %16, !dbg !1111
    #dbg_value(float %17, !1069, !DIExpression(), !1104)
  %18 = tail call i32 @PortTbo_TextInfo(i32 noundef %0, i32 noundef 1) #9, !dbg !1112
  %19 = sitofp i32 %18 to float, !dbg !1113
  %20 = fmul float %13, %19, !dbg !1114
  %21 = fadd float %17, %20, !dbg !1115
    #dbg_value(float %21, !1070, !DIExpression(), !1104)
  %22 = tail call i32 @PortTbo_TextInfo(i32 noundef %0, i32 noundef 3) #9, !dbg !1116
  %23 = sitofp i32 %22 to float, !dbg !1117
  %24 = fmul float %11, %23, !dbg !1118
  %25 = fsub float %2, %24, !dbg !1119
    #dbg_value(float %25, !1071, !DIExpression(), !1104)
  %26 = tail call i32 @PortTbo_TextInfo(i32 noundef %0, i32 noundef 2) #9, !dbg !1120
  %27 = sitofp i32 %26 to float, !dbg !1121
  %28 = fmul float %11, %27, !dbg !1122
    #dbg_value(float %28, !1072, !DIExpression(), !1104)
  %29 = icmp eq i32 %8, 0, !dbg !1123
  br i1 %29, label %34, label %30, !dbg !1124

30:                                               ; preds = %10
    #dbg_value(i32 0, !1073, !DIExpression(), !1104)
  %31 = icmp sgt i32 %8, 0, !dbg !1125
  br i1 %31, label %32, label %57, !dbg !1126

32:                                               ; preds = %30
  %33 = uitofp nneg i32 %8 to float
  br label %38, !dbg !1126

34:                                               ; preds = %10
    #dbg_value(i32 %9, !1074, !DIExpression(), !1127)
    #dbg_value(i32 %7, !1014, !DIExpression(), !1128)
  %35 = lshr i32 %7, 1, !dbg !1130
  %36 = and i32 %35, 8355711, !dbg !1131
    #dbg_value(i32 %36, !1078, !DIExpression(), !1127)
    #dbg_value(float 1.000000e+00, !1079, !DIExpression(), !1127)
    #dbg_value(float 1.000000e+00, !1080, !DIExpression(), !1127)
    #dbg_value(float 5.000000e-01, !1081, !DIExpression(), !1127)
    #dbg_value(float 0.000000e+00, !1082, !DIExpression(), !1127)
  %37 = fadd float %25, %28, !dbg !1132
    #dbg_value(float %37, !1083, !DIExpression(), !1127)
    #dbg_value(float %21, !1084, !DIExpression(), !1127)
    #dbg_value(float %25, !1085, !DIExpression(), !1127)
    #dbg_value(float %17, !1086, !DIExpression(), !1127)
    #dbg_value(i32 %0, !1087, !DIExpression(), !1127)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %17, float noundef %25, float noundef %21, float noundef %37, float noundef 0.000000e+00, float noundef 5.000000e-01, float noundef 1.000000e+00, float noundef 1.000000e+00, i32 noundef %36, i32 noundef %9) #10, !dbg !1133
  br label %57, !dbg !1134

38:                                               ; preds = %32, %38
  %39 = phi i32 [ 0, %32 ], [ %42, %38 ]
    #dbg_value(i32 %39, !1073, !DIExpression(), !1104)
  %40 = uitofp nneg i32 %39 to float, !dbg !1135
  %41 = fdiv float %40, %33, !dbg !1136
    #dbg_value(float %41, !1088, !DIExpression(), !1137)
  %42 = add nuw nsw i32 %39, 1, !dbg !1138
  %43 = uitofp nneg i32 %42 to float, !dbg !1139
  %44 = fdiv float %43, %33, !dbg !1140
    #dbg_value(float %44, !1091, !DIExpression(), !1137)
    #dbg_value(i32 %9, !1092, !DIExpression(), !1141)
  %45 = fadd float %40, 5.000000e-01, !dbg !1142
  %46 = fdiv float %45, %33, !dbg !1143
  %47 = tail call i32 @Ps_Mix(i32 noundef %5, i32 noundef %6, float noundef %46) #10, !dbg !1144
    #dbg_value(i32 %47, !1014, !DIExpression(), !1145)
  %48 = lshr i32 %47, 1, !dbg !1147
  %49 = and i32 %48, 8355711, !dbg !1148
    #dbg_value(i32 %49, !1094, !DIExpression(), !1141)
  %50 = fmul float %44, 5.000000e-01, !dbg !1149
    #dbg_value(float %50, !1095, !DIExpression(), !1141)
    #dbg_value(float 1.000000e+00, !1096, !DIExpression(), !1141)
  %51 = fmul float %41, 5.000000e-01, !dbg !1150
    #dbg_value(float %51, !1097, !DIExpression(), !1141)
    #dbg_value(float 0.000000e+00, !1098, !DIExpression(), !1141)
  %52 = fmul float %28, %44, !dbg !1151
  %53 = fadd float %25, %52, !dbg !1152
    #dbg_value(float %53, !1099, !DIExpression(), !1141)
    #dbg_value(float %21, !1100, !DIExpression(), !1141)
  %54 = fmul float %28, %41, !dbg !1153
  %55 = fadd float %25, %54, !dbg !1154
    #dbg_value(float %55, !1101, !DIExpression(), !1141)
    #dbg_value(float %17, !1102, !DIExpression(), !1141)
    #dbg_value(i32 %0, !1103, !DIExpression(), !1141)
  tail call void @Ps_Sprite(i32 noundef %0, float noundef %17, float noundef %55, float noundef %21, float noundef %53, float noundef 0.000000e+00, float noundef %51, float noundef 1.000000e+00, float noundef %50, i32 noundef %49, i32 noundef %9) #10, !dbg !1155
    #dbg_value(i32 %42, !1073, !DIExpression(), !1104)
  %56 = icmp eq i32 %42, %8, !dbg !1156
  br i1 %56, label %57, label %38, !dbg !1157, !llvm.loop !1158

57:                                               ; preds = %38, %30, %34
  ret void, !dbg !1161
}

; Function Attrs: noimplicitfloat
declare !dbg !1162 dso_local i32 @PortTbo_TextInfo(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_TextEx(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #1 !dbg !1165 {
    #dbg_value(float %0, !1169, !DIExpression(), !1183)
    #dbg_value(float %1, !1170, !DIExpression(), !1183)
    #dbg_value(ptr %2, !1171, !DIExpression(), !1183)
    #dbg_value(float %3, !1172, !DIExpression(), !1183)
    #dbg_value(float %4, !1173, !DIExpression(), !1183)
    #dbg_value(i32 %5, !1174, !DIExpression(), !1183)
    #dbg_value(i32 %6, !1175, !DIExpression(), !1183)
    #dbg_value(i32 %7, !1176, !DIExpression(), !1183)
  %9 = fmul float %3, 2.750000e+01, !dbg !1184
    #dbg_value(float %9, !1177, !DIExpression(), !1183)
  %10 = fmul float %9, 0x3FDF5C28E0000000, !dbg !1185
    #dbg_value(float %10, !1178, !DIExpression(), !1183)
    #dbg_value(float 1.000000e+00, !1179, !DIExpression(), !1183)
  %11 = lshr i32 %5, 24, !dbg !1186
    #dbg_value(i32 %11, !1181, !DIExpression(), !1183)
  %12 = load i8, ptr %2, align 1, !dbg !1187
  %13 = icmp eq i8 %12, 0, !dbg !1189
  br i1 %13, label %44, label %14, !dbg !1190

14:                                               ; preds = %8
  %15 = tail call i32 @PortTbo_TextId(ptr noundef nonnull %2, i32 noundef 0) #9, !dbg !1191
    #dbg_value(i32 %15, !1182, !DIExpression(), !1183)
  %16 = icmp slt i32 %15, 0, !dbg !1192
  br i1 %16, label %44, label %17, !dbg !1193

17:                                               ; preds = %14
  %18 = tail call i32 @PortTbo_TextInfo(i32 noundef %15, i32 noundef 0) #9, !dbg !1194
  %19 = sitofp i32 %18 to float, !dbg !1195
  %20 = fdiv float %19, 1.000000e+03, !dbg !1196
  %21 = fmul float %10, %20, !dbg !1197
  %22 = fmul float %21, 0x3FEB6C8B40000000, !dbg !1198
    #dbg_value(float %22, !1180, !DIExpression(), !1183)
  %23 = fcmp ogt float %4, 0.000000e+00, !dbg !1199
  %24 = fcmp ogt float %22, %4
  %25 = select i1 %23, i1 %24, i1 false, !dbg !1201
  br i1 %25, label %26, label %31, !dbg !1201

26:                                               ; preds = %17
  %27 = fdiv float %4, %22, !dbg !1202
    #dbg_value(float %27, !1179, !DIExpression(), !1183)
  %28 = fcmp olt float %27, 0x3FE3333320000000, !dbg !1204
  %29 = select i1 %28, float 0x3FE3333320000000, float %27, !dbg !1206
    #dbg_value(float %29, !1179, !DIExpression(), !1183)
  %30 = fmul float %22, %29, !dbg !1207
    #dbg_value(float %30, !1180, !DIExpression(), !1183)
  br label %31, !dbg !1208

31:                                               ; preds = %26, %17
  %32 = phi float [ %30, %26 ], [ %22, %17 ], !dbg !1183
  %33 = phi float [ %29, %26 ], [ 1.000000e+00, %17 ], !dbg !1183
    #dbg_value(float %33, !1179, !DIExpression(), !1183)
    #dbg_value(float %32, !1180, !DIExpression(), !1183)
  %34 = load i32, ptr @sPsAlign, align 4, !dbg !1209
  switch i32 %34, label %40 [
    i32 1, label %35
    i32 2, label %38
  ], !dbg !1211

35:                                               ; preds = %31
  %36 = fmul float %32, 5.000000e-01, !dbg !1212
  %37 = fsub float %0, %36, !dbg !1214
    #dbg_value(float %37, !1169, !DIExpression(), !1183)
  br label %40, !dbg !1215

38:                                               ; preds = %31
  %39 = fsub float %0, %32, !dbg !1216
    #dbg_value(float %39, !1169, !DIExpression(), !1183)
  br label %40, !dbg !1219

40:                                               ; preds = %31, %38, %35
  %41 = phi float [ %37, %35 ], [ %39, %38 ], [ %0, %31 ]
    #dbg_value(float %41, !1169, !DIExpression(), !1183)
  %42 = fmul float %9, 0x3FE7CED900000000, !dbg !1220
  %43 = fadd float %1, %42, !dbg !1221
  tail call void @Ps_Line(i32 noundef %15, float noundef %41, float noundef %43, float noundef %10, float noundef %33, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef 0, i32 noundef %11) #10, !dbg !1222
  tail call void @Ps_Line(i32 noundef %15, float noundef %41, float noundef %43, float noundef %10, float noundef %33, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef 3, i32 noundef %11) #10, !dbg !1223
  br label %44, !dbg !1224

44:                                               ; preds = %8, %14, %40
  ret void, !dbg !1225
}

; Function Attrs: noimplicitfloat
declare !dbg !1226 dso_local i32 @PortTbo_TextId(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Heading(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !1227 {
    #dbg_value(float %0, !1231, !DIExpression(), !1258)
    #dbg_value(float %1, !1232, !DIExpression(), !1258)
    #dbg_value(ptr %2, !1233, !DIExpression(), !1258)
    #dbg_value(float %3, !1234, !DIExpression(), !1258)
    #dbg_value(float %4, !1235, !DIExpression(), !1258)
    #dbg_value(i32 %5, !1236, !DIExpression(), !1258)
  %7 = fmul float %3, 2.750000e+01, !dbg !1259
    #dbg_value(float %7, !1237, !DIExpression(), !1258)
  %8 = fmul float %7, 0x3FDF5C28E0000000, !dbg !1260
    #dbg_value(float %8, !1238, !DIExpression(), !1258)
  %9 = fdiv float %8, 1.000000e+03, !dbg !1261
    #dbg_value(float %9, !1239, !DIExpression(), !1258)
    #dbg_value(float 1.000000e+00, !1241, !DIExpression(), !1258)
  %10 = load i8, ptr %2, align 1, !dbg !1262
  %11 = icmp eq i8 %10, 0, !dbg !1264
  br i1 %11, label %60, label %12, !dbg !1265

12:                                               ; preds = %6
  %13 = tail call i32 @PortTbo_TextId(ptr noundef nonnull %2, i32 noundef 2) #9, !dbg !1266
    #dbg_value(i32 %13, !1245, !DIExpression(), !1258)
  %14 = icmp slt i32 %13, 0, !dbg !1267
  br i1 %14, label %60, label %15, !dbg !1268

15:                                               ; preds = %12
  %16 = tail call i32 @PortTbo_TextInfo(i32 noundef %13, i32 noundef 0) #9, !dbg !1269
  %17 = sitofp i32 %16 to float, !dbg !1270
  %18 = fdiv float %17, 1.000000e+03, !dbg !1271
  %19 = fmul float %8, %18, !dbg !1272
  %20 = fmul float %19, 0x3FEB6C8B40000000, !dbg !1273
    #dbg_value(float %20, !1242, !DIExpression(), !1258)
  %21 = fcmp ogt float %4, 0.000000e+00, !dbg !1274
  %22 = fcmp ogt float %20, %4
  %23 = select i1 %21, i1 %22, i1 false, !dbg !1276
  br i1 %23, label %24, label %29, !dbg !1276

24:                                               ; preds = %15
  %25 = fdiv float %4, %20, !dbg !1277
    #dbg_value(float %25, !1241, !DIExpression(), !1258)
  %26 = fcmp olt float %25, 0x3FE3333320000000, !dbg !1279
  %27 = select i1 %26, float 0x3FE3333320000000, float %25, !dbg !1281
    #dbg_value(float %27, !1241, !DIExpression(), !1258)
  %28 = fmul float %20, %27, !dbg !1282
    #dbg_value(float %28, !1242, !DIExpression(), !1258)
  br label %29, !dbg !1283

29:                                               ; preds = %24, %15
  %30 = phi float [ %28, %24 ], [ %20, %15 ], !dbg !1258
  %31 = phi float [ %27, %24 ], [ 1.000000e+00, %15 ], !dbg !1258
    #dbg_value(float %31, !1241, !DIExpression(), !1258)
    #dbg_value(float %30, !1242, !DIExpression(), !1258)
  %32 = load i32, ptr @sPsAlign, align 4, !dbg !1284
  switch i32 %32, label %38 [
    i32 1, label %33
    i32 2, label %36
  ], !dbg !1286

33:                                               ; preds = %29
  %34 = fmul float %30, 5.000000e-01, !dbg !1287
  %35 = fsub float %0, %34, !dbg !1289
    #dbg_value(float %35, !1231, !DIExpression(), !1258)
  br label %38, !dbg !1290

36:                                               ; preds = %29
  %37 = fsub float %0, %30, !dbg !1291
    #dbg_value(float %37, !1231, !DIExpression(), !1258)
  br label %38, !dbg !1294

38:                                               ; preds = %29, %36, %33
  %39 = phi float [ %35, %33 ], [ %37, %36 ], [ %0, %29 ]
    #dbg_value(float %39, !1231, !DIExpression(), !1258)
  %40 = fmul float %9, %31, !dbg !1295
  %41 = fmul float %40, 0x3FEB6C8B40000000, !dbg !1296
    #dbg_value(float %41, !1240, !DIExpression(), !1258)
  %42 = tail call i32 @PortTbo_TextInfo(i32 noundef %13, i32 noundef 4) #9, !dbg !1297
  %43 = sitofp i32 %42 to float, !dbg !1298
  %44 = fmul float %41, %43, !dbg !1299
  %45 = fsub float %39, %44, !dbg !1300
    #dbg_value(float %45, !1243, !DIExpression(), !1258)
  %46 = fmul float %7, 0x3FE7CED900000000, !dbg !1301
  %47 = fadd float %1, %46, !dbg !1302
  %48 = tail call i32 @PortTbo_TextInfo(i32 noundef %13, i32 noundef 3) #9, !dbg !1303
  %49 = sitofp i32 %48 to float, !dbg !1304
  %50 = fmul float %9, %49, !dbg !1305
  %51 = fsub float %47, %50, !dbg !1306
    #dbg_value(float %51, !1244, !DIExpression(), !1258)
    #dbg_value(i32 %5, !1246, !DIExpression(), !1307)
    #dbg_value(i32 8355711, !1248, !DIExpression(), !1307)
    #dbg_value(float 1.000000e+00, !1249, !DIExpression(), !1307)
    #dbg_value(float 1.000000e+00, !1250, !DIExpression(), !1307)
    #dbg_value(float 0.000000e+00, !1251, !DIExpression(), !1307)
    #dbg_value(float 0.000000e+00, !1252, !DIExpression(), !1307)
  %52 = tail call i32 @PortTbo_TextInfo(i32 noundef %13, i32 noundef 2) #9, !dbg !1308
  %53 = sitofp i32 %52 to float, !dbg !1309
  %54 = fmul float %9, %53, !dbg !1310
  %55 = fadd float %51, %54, !dbg !1311
    #dbg_value(float %55, !1253, !DIExpression(), !1307)
  %56 = tail call i32 @PortTbo_TextInfo(i32 noundef %13, i32 noundef 1) #9, !dbg !1312
  %57 = sitofp i32 %56 to float, !dbg !1313
  %58 = fmul float %41, %57, !dbg !1314
  %59 = fadd float %45, %58, !dbg !1315
    #dbg_value(float %59, !1254, !DIExpression(), !1307)
    #dbg_value(float %51, !1255, !DIExpression(), !1307)
    #dbg_value(float %45, !1256, !DIExpression(), !1307)
    #dbg_value(i32 %13, !1257, !DIExpression(), !1307)
  tail call void @Ps_Sprite(i32 noundef %13, float noundef %45, float noundef %51, float noundef %59, float noundef %55, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, i32 noundef 8355711, i32 noundef %5) #10, !dbg !1316
  br label %60, !dbg !1317

60:                                               ; preds = %6, %12, %38
  ret void, !dbg !1318
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Ps_MsgWidth(ptr noundef %0, float noundef %1) local_unnamed_addr #1 !dbg !1319 {
    #dbg_value(ptr %0, !1321, !DIExpression(), !1323)
    #dbg_value(float %1, !1322, !DIExpression(), !1323)
  %3 = tail call i32 @PortTbo_TextMeasure(ptr noundef %0, i32 noundef 1) #9, !dbg !1324
  %4 = sitofp i32 %3 to float, !dbg !1325
  %5 = fdiv float %4, 1.000000e+03, !dbg !1326
  %6 = fmul float %5, 1.150000e+01, !dbg !1327
  %7 = fmul float %1, %6, !dbg !1328
  %8 = fmul float %7, 0x3FEB6C8B40000000, !dbg !1329
  ret float %8, !dbg !1330
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Msg(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !1331 {
    #dbg_value(float %0, !1335, !DIExpression(), !1358)
    #dbg_value(float %1, !1336, !DIExpression(), !1358)
    #dbg_value(ptr %2, !1337, !DIExpression(), !1358)
    #dbg_value(float %3, !1338, !DIExpression(), !1358)
    #dbg_value(i32 %4, !1339, !DIExpression(), !1358)
  %6 = load i8, ptr %2, align 1, !dbg !1359
  %7 = icmp eq i8 %6, 0, !dbg !1361
  br i1 %7, label %15, label %8, !dbg !1362

8:                                                ; preds = %5
  %9 = tail call i32 @PortTbo_TextId(ptr noundef nonnull %2, i32 noundef 1) #9, !dbg !1363
    #dbg_value(i32 %9, !1340, !DIExpression(), !1358)
  %10 = icmp slt i32 %9, 0, !dbg !1364
  br i1 %10, label %15, label %11, !dbg !1365

11:                                               ; preds = %8
    #dbg_value(i32 %4, !1341, !DIExpression(), !1366)
    #dbg_value(i32 -14150640, !1343, !DIExpression(), !1366)
    #dbg_value(float 1.000000e+00, !1344, !DIExpression(), !1366)
  %12 = fmul float %3, 1.150000e+01, !dbg !1367
    #dbg_value(float %12, !1345, !DIExpression(), !1366)
  %13 = fmul float %3, 1.825000e+01, !dbg !1368
  %14 = fadd float %1, %13, !dbg !1369
    #dbg_value(float %14, !1346, !DIExpression(), !1366)
    #dbg_value(float %0, !1347, !DIExpression(), !1366)
    #dbg_value(i32 %9, !1348, !DIExpression(), !1366)
  tail call void @Ps_Line(i32 noundef %9, float noundef %0, float noundef %14, float noundef %12, float noundef 1.000000e+00, i32 noundef 0, i32 noundef 0, i32 noundef -14150640, i32 noundef 0, i32 noundef %4) #10, !dbg !1370
    #dbg_value(i32 %4, !1349, !DIExpression(), !1371)
    #dbg_value(i32 -1, !1351, !DIExpression(), !1371)
    #dbg_value(i32 -1, !1352, !DIExpression(), !1371)
    #dbg_value(float 1.000000e+00, !1353, !DIExpression(), !1371)
    #dbg_value(float %12, !1354, !DIExpression(), !1371)
    #dbg_value(float %14, !1355, !DIExpression(), !1371)
    #dbg_value(float %0, !1356, !DIExpression(), !1371)
    #dbg_value(i32 %9, !1357, !DIExpression(), !1371)
  tail call void @Ps_Line(i32 noundef %9, float noundef %0, float noundef %14, float noundef %12, float noundef 1.000000e+00, i32 noundef -1, i32 noundef -1, i32 noundef 0, i32 noundef 1, i32 noundef %4) #10, !dbg !1372
  br label %15, !dbg !1373

15:                                               ; preds = %5, %8, %11
  ret void, !dbg !1374
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 14, 20) i32 @Ps_ButtonPic(i32 noundef %0) local_unnamed_addr #0 !dbg !1375 {
    #dbg_value(i32 %0, !1379, !DIExpression(), !1380)
  %2 = add i32 %0, -1, !dbg !1381
  %3 = icmp ult i32 %2, 7, !dbg !1381
  br i1 %3, label %4, label %8, !dbg !1381

4:                                                ; preds = %1
  %5 = zext nneg i32 %2 to i64, !dbg !1381
  %6 = getelementptr inbounds nuw i32, ptr @switch.table.Ps_PromptsDraw.1, i64 %5, !dbg !1381
  %7 = load i32, ptr %6, align 4, !dbg !1381
  br label %8, !dbg !1381

8:                                                ; preds = %1, %4
  %9 = phi i32 [ %7, %4 ], [ 14, %1 ], !dbg !1380
  ret i32 %9, !dbg !1382
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local float @Ps_ButtonW(i32 noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !1383 {
    #dbg_value(i32 %0, !1387, !DIExpression(), !1390)
    #dbg_value(float %1, !1388, !DIExpression(), !1390)
    #dbg_value(i32 %0, !1379, !DIExpression(), !1391)
  %3 = add i32 %0, -1, !dbg !1393
  %4 = icmp ult i32 %3, 7, !dbg !1393
  br i1 %4, label %5, label %9, !dbg !1393

5:                                                ; preds = %2
  %6 = zext nneg i32 %3 to i64, !dbg !1393
  %7 = getelementptr inbounds nuw i64, ptr @switch.table.Ps_PromptsDraw, i64 %6, !dbg !1393
  %8 = load i64, ptr %7, align 8, !dbg !1393
  br label %9, !dbg !1393

9:                                                ; preds = %2, %5
  %10 = phi i64 [ %8, %5 ], [ 14, %2 ], !dbg !1391
    #dbg_value(i64 %10, !1389, !DIExpression(), !1390)
    #dbg_value(i64 %10, !701, !DIExpression(), !1394)
  %11 = getelementptr inbounds nuw [3 x i16], ptr @sTboSize, i64 %10, !dbg !1396
  %12 = load i16, ptr %11, align 2, !dbg !1397
  %13 = uitofp i16 %12 to float, !dbg !1398
  %14 = fmul float %1, %13, !dbg !1399
    #dbg_value(i64 %10, !709, !DIExpression(), !1400)
  %15 = getelementptr inbounds nuw i8, ptr %11, i64 2, !dbg !1402
  %16 = load i16, ptr %15, align 2, !dbg !1403
  %17 = uitofp i16 %16 to float, !dbg !1404
  %18 = fdiv float %14, %17, !dbg !1405
  %19 = fmul float %18, 0x3FEB6C8B40000000, !dbg !1406
  ret float %19, !dbg !1407
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Button(i32 noundef %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #1 !dbg !1408 {
    #dbg_value(i32 %0, !1412, !DIExpression(), !1421)
    #dbg_value(float %1, !1413, !DIExpression(), !1421)
    #dbg_value(float %2, !1414, !DIExpression(), !1421)
    #dbg_value(float %3, !1415, !DIExpression(), !1421)
    #dbg_value(float %3, !1416, !DIExpression(), !1422)
    #dbg_value(float %2, !1418, !DIExpression(), !1422)
    #dbg_value(float %1, !1419, !DIExpression(), !1422)
    #dbg_value(i32 %0, !1379, !DIExpression(), !1423)
  %5 = add i32 %0, -1, !dbg !1425
  %6 = icmp ult i32 %5, 7, !dbg !1425
  br i1 %6, label %7, label %11, !dbg !1425

7:                                                ; preds = %4
  %8 = zext nneg i32 %5 to i64, !dbg !1425
  %9 = getelementptr inbounds nuw i32, ptr @switch.table.Ps_PromptsDraw.1, i64 %8, !dbg !1425
  %10 = load i32, ptr %9, align 4, !dbg !1425
  br label %11, !dbg !1425

11:                                               ; preds = %4, %7
  %12 = phi i32 [ %10, %7 ], [ 14, %4 ], !dbg !1423
    #dbg_value(i32 %12, !1420, !DIExpression(), !1422)
  tail call void @Ps_Icon(i32 noundef %12, float noundef %1, float noundef %2, float noundef %3, i32 noundef 128) #10, !dbg !1426
  ret void, !dbg !1427
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ps_PromptsClear() local_unnamed_addr #6 !dbg !1428 {
  store i32 0, ptr @sPsPromptCount, align 4, !dbg !1429
  ret void, !dbg !1430
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Ps_Prompt(i32 noundef %0, ptr noundef %1) local_unnamed_addr #7 !dbg !1431 {
    #dbg_value(i32 %0, !1435, !DIExpression(), !1437)
    #dbg_value(ptr %1, !1436, !DIExpression(), !1437)
  %3 = load i32, ptr @sPsPromptCount, align 4, !dbg !1438
  %4 = icmp slt i32 %3, 6, !dbg !1440
  br i1 %4, label %5, label %11, !dbg !1441

5:                                                ; preds = %2
  %6 = sext i32 %3 to i64, !dbg !1442
  %7 = getelementptr inbounds i32, ptr @sPsPromptKind, i64 %6, !dbg !1442
  store i32 %0, ptr %7, align 4, !dbg !1444
  %8 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1445
  %9 = add nsw i32 %3, 1, !dbg !1446
  store i32 %9, ptr @sPsPromptCount, align 4, !dbg !1447
  %10 = getelementptr inbounds ptr addrspace(271), ptr @sPsPromptLabel, i64 %6, !dbg !1448
  store ptr addrspace(271) %8, ptr %10, align 4, !dbg !1449
  br label %11, !dbg !1450

11:                                               ; preds = %5, %2
  ret void, !dbg !1451
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Ps_PromptX(i32 noundef %0) local_unnamed_addr #1 !dbg !1452 {
    #dbg_value(i32 %0, !1454, !DIExpression(), !1457)
    #dbg_value(float 4.700000e+02, !1455, !DIExpression(), !1457)
  %2 = load i32, ptr @sPsPromptCount, align 4, !dbg !1458
    #dbg_value(i32 %2, !1456, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1457)
  %3 = icmp sgt i32 %2, %0, !dbg !1459
  br i1 %3, label %4, label %42, !dbg !1461

4:                                                ; preds = %1
  %5 = sext i32 %2 to i64, !dbg !1462
  %6 = sext i32 %0 to i64, !dbg !1462
  br label %7, !dbg !1462

7:                                                ; preds = %4, %27
  %8 = phi i64 [ %5, %4 ], [ %10, %27 ]
  %9 = phi float [ 4.700000e+02, %4 ], [ %40, %27 ]
    #dbg_value(i64 %8, !1456, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1457)
    #dbg_value(float %9, !1455, !DIExpression(), !1457)
  %10 = add nsw i64 %8, -1, !dbg !1463
    #dbg_value(i64 %10, !1456, !DIExpression(), !1457)
  %11 = getelementptr inbounds ptr addrspace(271), ptr @sPsPromptLabel, i64 %10, !dbg !1464
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !1464
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1464
    #dbg_value(ptr %13, !1321, !DIExpression(), !1466)
    #dbg_value(float 1.000000e+00, !1322, !DIExpression(), !1466)
  %14 = tail call i32 @PortTbo_TextMeasure(ptr noundef %13, i32 noundef 1) #9, !dbg !1468
  %15 = sitofp i32 %14 to float, !dbg !1469
  %16 = fdiv float %15, 1.000000e+03, !dbg !1470
  %17 = fmul float %16, 1.150000e+01, !dbg !1471
  %18 = fmul float %17, 0x3FEB6C8B40000000, !dbg !1472
  %19 = getelementptr inbounds i32, ptr @sPsPromptKind, i64 %10, !dbg !1473
  %20 = load i32, ptr %19, align 4, !dbg !1473
    #dbg_value(i32 %20, !1387, !DIExpression(), !1474)
    #dbg_value(float 1.900000e+01, !1388, !DIExpression(), !1474)
    #dbg_value(i32 %20, !1379, !DIExpression(), !1476)
  %21 = add i32 %20, -1, !dbg !1478
  %22 = icmp ult i32 %21, 7, !dbg !1478
  br i1 %22, label %23, label %27, !dbg !1478

23:                                               ; preds = %7
  %24 = zext nneg i32 %21 to i64, !dbg !1478
  %25 = getelementptr inbounds nuw i64, ptr @switch.table.Ps_PromptsDraw, i64 %24, !dbg !1478
  %26 = load i64, ptr %25, align 8, !dbg !1478
  br label %27, !dbg !1478

27:                                               ; preds = %7, %23
  %28 = phi i64 [ %26, %23 ], [ 14, %7 ], !dbg !1476
    #dbg_value(i64 %28, !1389, !DIExpression(), !1474)
    #dbg_value(i64 %28, !701, !DIExpression(), !1479)
  %29 = getelementptr inbounds nuw [3 x i16], ptr @sTboSize, i64 %28, !dbg !1481
  %30 = load i16, ptr %29, align 2, !dbg !1482
  %31 = uitofp i16 %30 to float, !dbg !1483
  %32 = fmul float %31, 1.900000e+01, !dbg !1484
    #dbg_value(i64 %28, !709, !DIExpression(), !1485)
  %33 = getelementptr inbounds nuw i8, ptr %29, i64 2, !dbg !1487
  %34 = load i16, ptr %33, align 2, !dbg !1488
  %35 = uitofp i16 %34 to float, !dbg !1489
  %36 = fdiv float %32, %35, !dbg !1490
  %37 = fmul float %36, 0x3FEB6C8B40000000, !dbg !1491
  %38 = fadd float %18, %37, !dbg !1492
  %39 = fadd float %38, 1.600000e+01, !dbg !1493
  %40 = fsub float %9, %39, !dbg !1494
    #dbg_value(i64 %10, !1456, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1457)
    #dbg_value(float %40, !1455, !DIExpression(), !1457)
  %41 = icmp sgt i64 %10, %6, !dbg !1495
  br i1 %41, label %7, label %42, !dbg !1496, !llvm.loop !1497

42:                                               ; preds = %27, %1
  %43 = phi float [ 4.700000e+02, %1 ], [ %40, %27 ], !dbg !1457
  ret float %43, !dbg !1499
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_PromptsDraw() local_unnamed_addr #1 !dbg !1500 {
    #dbg_value(i32 0, !1502, !DIExpression(), !1507)
  %1 = load i32, ptr @sPsPromptCount, align 4, !dbg !1508
  %2 = icmp sgt i32 %1, 0, !dbg !1509
  br i1 %2, label %3, label %66, !dbg !1510

3:                                                ; preds = %0, %61
  %4 = phi i64 [ %62, %61 ], [ 0, %0 ]
    #dbg_value(i64 %4, !1502, !DIExpression(), !1507)
  %5 = getelementptr inbounds nuw i32, ptr @sPsPromptKind, i64 %4, !dbg !1511
  %6 = load i32, ptr %5, align 4, !dbg !1511
    #dbg_value(i32 %6, !1387, !DIExpression(), !1512)
    #dbg_value(float 1.900000e+01, !1388, !DIExpression(), !1512)
    #dbg_value(i32 %6, !1379, !DIExpression(), !1514)
  %7 = add i32 %6, -1, !dbg !1516
  %8 = icmp ult i32 %7, 7, !dbg !1516
  br i1 %8, label %9, label %13, !dbg !1516

9:                                                ; preds = %3
  %10 = zext nneg i32 %7 to i64, !dbg !1516
  %11 = getelementptr inbounds nuw i64, ptr @switch.table.Ps_PromptsDraw, i64 %10, !dbg !1516
  %12 = load i64, ptr %11, align 8, !dbg !1516
  br label %13, !dbg !1516

13:                                               ; preds = %3, %9
  %14 = phi i64 [ %12, %9 ], [ 14, %3 ], !dbg !1514
    #dbg_value(i64 %14, !1389, !DIExpression(), !1512)
    #dbg_value(i64 %14, !701, !DIExpression(), !1517)
  %15 = getelementptr inbounds nuw [3 x i16], ptr @sTboSize, i64 %14, !dbg !1519
  %16 = load i16, ptr %15, align 2, !dbg !1520
  %17 = uitofp i16 %16 to float, !dbg !1521
  %18 = fmul float %17, 1.900000e+01, !dbg !1522
    #dbg_value(i64 %14, !709, !DIExpression(), !1523)
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 2, !dbg !1525
  %20 = load i16, ptr %19, align 2, !dbg !1526
  %21 = uitofp i16 %20 to float, !dbg !1527
  %22 = fdiv float %18, %21, !dbg !1528
  %23 = fmul float %22, 0x3FEB6C8B40000000, !dbg !1529
    #dbg_value(float %23, !1503, !DIExpression(), !1530)
  %24 = trunc nuw nsw i64 %4 to i32, !dbg !1531
  %25 = tail call float @Ps_PromptX(i32 noundef %24) #10, !dbg !1531
    #dbg_value(float %25, !1506, !DIExpression(), !1530)
  %26 = load i32, ptr %5, align 4, !dbg !1532
  %27 = fmul float %23, 5.000000e-01, !dbg !1533
  %28 = fadd float %25, %27, !dbg !1534
    #dbg_value(i32 %26, !1412, !DIExpression(), !1535)
    #dbg_value(float %28, !1413, !DIExpression(), !1535)
    #dbg_value(float 4.250000e+02, !1414, !DIExpression(), !1535)
    #dbg_value(float 1.900000e+01, !1415, !DIExpression(), !1535)
    #dbg_value(float 1.900000e+01, !1416, !DIExpression(), !1537)
    #dbg_value(float 4.250000e+02, !1418, !DIExpression(), !1537)
    #dbg_value(float %28, !1419, !DIExpression(), !1537)
    #dbg_value(i32 %26, !1379, !DIExpression(), !1538)
  %29 = add i32 %26, -1, !dbg !1540
  %30 = icmp ult i32 %29, 7, !dbg !1540
  br i1 %30, label %31, label %35, !dbg !1540

31:                                               ; preds = %13
  %32 = zext nneg i32 %29 to i64, !dbg !1540
  %33 = getelementptr inbounds nuw i32, ptr @switch.table.Ps_PromptsDraw.1, i64 %32, !dbg !1540
  %34 = load i32, ptr %33, align 4, !dbg !1540
  br label %35, !dbg !1540

35:                                               ; preds = %13, %31
  %36 = phi i32 [ %34, %31 ], [ 14, %13 ], !dbg !1538
    #dbg_value(i32 %36, !1420, !DIExpression(), !1537)
    #dbg_value(i32 %36, !747, !DIExpression(), !1541)
    #dbg_value(float %28, !748, !DIExpression(), !1541)
    #dbg_value(float 4.250000e+02, !749, !DIExpression(), !1541)
    #dbg_value(float 1.900000e+01, !750, !DIExpression(), !1541)
    #dbg_value(i32 128, !751, !DIExpression(), !1541)
    #dbg_value(i32 %36, !719, !DIExpression(), !1543)
    #dbg_value(float %28, !720, !DIExpression(), !1543)
    #dbg_value(float 4.345000e+02, !721, !DIExpression(), !1543)
    #dbg_value(float 1.900000e+01, !722, !DIExpression(), !1543)
    #dbg_value(i32 128, !723, !DIExpression(), !1543)
    #dbg_value(i32 %36, !701, !DIExpression(), !1545)
  %37 = zext nneg i32 %36 to i64, !dbg !1547
  %38 = getelementptr inbounds nuw [3 x i16], ptr @sTboSize, i64 %37, !dbg !1547
  %39 = load i16, ptr %38, align 2, !dbg !1548
  %40 = uitofp i16 %39 to float, !dbg !1549
  %41 = fmul float %40, 1.900000e+01, !dbg !1550
    #dbg_value(i32 %36, !709, !DIExpression(), !1551)
  %42 = getelementptr inbounds nuw i8, ptr %38, i64 2, !dbg !1553
  %43 = load i16, ptr %42, align 2, !dbg !1554
  %44 = uitofp i16 %43 to float, !dbg !1555
  %45 = fdiv float %41, %44, !dbg !1556
  %46 = fmul float %45, 0x3FEB6C8B40000000, !dbg !1557
    #dbg_value(float %46, !724, !DIExpression(), !1543)
  %47 = fmul float %46, 5.000000e-01, !dbg !1558
  %48 = fsub float %28, %47, !dbg !1559
  %49 = fadd float %28, %47, !dbg !1560
  tail call void @Ps_Sprite(i32 noundef %36, float noundef %48, float noundef 4.155000e+02, float noundef %49, float noundef 4.345000e+02, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00, float noundef 1.000000e+00, i32 noundef 8421504, i32 noundef 128) #10, !dbg !1561
  %50 = fadd float %25, %23, !dbg !1562
  %51 = fadd float %50, 5.000000e+00, !dbg !1563
  %52 = getelementptr inbounds nuw ptr addrspace(271), ptr @sPsPromptLabel, i64 %4, !dbg !1564
  %53 = load ptr addrspace(271), ptr %52, align 4, !dbg !1564
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1564
    #dbg_value(float %51, !1335, !DIExpression(), !1565)
    #dbg_value(float 4.125000e+02, !1336, !DIExpression(), !1565)
    #dbg_value(ptr %54, !1337, !DIExpression(), !1565)
    #dbg_value(float 1.000000e+00, !1338, !DIExpression(), !1565)
    #dbg_value(i32 128, !1339, !DIExpression(), !1565)
  %55 = load i8, ptr %54, align 1, !dbg !1567
  %56 = icmp eq i8 %55, 0, !dbg !1568
  br i1 %56, label %61, label %57, !dbg !1569

57:                                               ; preds = %35
  %58 = tail call i32 @PortTbo_TextId(ptr noundef nonnull %54, i32 noundef 1) #9, !dbg !1570
    #dbg_value(i32 %58, !1340, !DIExpression(), !1565)
  %59 = icmp slt i32 %58, 0, !dbg !1571
  br i1 %59, label %61, label %60, !dbg !1572

60:                                               ; preds = %57
    #dbg_value(i32 128, !1341, !DIExpression(), !1573)
    #dbg_value(i32 -14150640, !1343, !DIExpression(), !1573)
    #dbg_value(float 1.000000e+00, !1344, !DIExpression(), !1573)
    #dbg_value(float 1.150000e+01, !1345, !DIExpression(), !1573)
    #dbg_value(float 4.307500e+02, !1346, !DIExpression(), !1573)
    #dbg_value(float %51, !1347, !DIExpression(), !1573)
    #dbg_value(i32 %58, !1348, !DIExpression(), !1573)
  tail call void @Ps_Line(i32 noundef %58, float noundef %51, float noundef 4.307500e+02, float noundef 1.150000e+01, float noundef 1.000000e+00, i32 noundef 0, i32 noundef 0, i32 noundef -14150640, i32 noundef 0, i32 noundef 128) #10, !dbg !1574
    #dbg_value(i32 128, !1349, !DIExpression(), !1575)
    #dbg_value(i32 -1, !1351, !DIExpression(), !1575)
    #dbg_value(i32 -1, !1352, !DIExpression(), !1575)
    #dbg_value(float 1.000000e+00, !1353, !DIExpression(), !1575)
    #dbg_value(float 1.150000e+01, !1354, !DIExpression(), !1575)
    #dbg_value(float 4.307500e+02, !1355, !DIExpression(), !1575)
    #dbg_value(float %51, !1356, !DIExpression(), !1575)
    #dbg_value(i32 %58, !1357, !DIExpression(), !1575)
  tail call void @Ps_Line(i32 noundef %58, float noundef %51, float noundef 4.307500e+02, float noundef 1.150000e+01, float noundef 1.000000e+00, i32 noundef -1, i32 noundef -1, i32 noundef 0, i32 noundef 1, i32 noundef 128) #10, !dbg !1576
  br label %61, !dbg !1577

61:                                               ; preds = %35, %57, %60
  %62 = add nuw nsw i64 %4, 1, !dbg !1578
    #dbg_value(i64 %62, !1502, !DIExpression(), !1507)
  %63 = load i32, ptr @sPsPromptCount, align 4, !dbg !1508
  %64 = sext i32 %63 to i64, !dbg !1579
  %65 = icmp slt i64 %62, %64, !dbg !1579
  br i1 %65, label %3, label %66, !dbg !1580, !llvm.loop !1581

66:                                               ; preds = %61, %0
  ret void, !dbg !1584
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Text(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !1585 {
    #dbg_value(float %0, !1587, !DIExpression(), !1648)
    #dbg_value(float %1, !1588, !DIExpression(), !1648)
    #dbg_value(ptr %2, !1589, !DIExpression(), !1648)
    #dbg_value(float %3, !1590, !DIExpression(), !1648)
    #dbg_value(float %4, !1591, !DIExpression(), !1648)
    #dbg_value(i32 %5, !1592, !DIExpression(), !1648)
  switch i32 %5, label %12 [
    i32 1, label %7
    i32 2, label %8
    i32 3, label %9
    i32 4, label %10
    i32 5, label %11
  ], !dbg !1649

7:                                                ; preds = %6
    #dbg_value(i32 -2146950052, !1593, !DIExpression(), !1650)
    #dbg_value(i32 -2144299777, !1596, !DIExpression(), !1650)
    #dbg_value(i32 -2135364353, !1597, !DIExpression(), !1650)
    #dbg_value(float %4, !1598, !DIExpression(), !1650)
    #dbg_value(float %3, !1599, !DIExpression(), !1650)
    #dbg_value(ptr %2, !1600, !DIExpression(), !1650)
    #dbg_value(float %1, !1601, !DIExpression(), !1650)
    #dbg_value(float %0, !1602, !DIExpression(), !1650)
  tail call void @Ps_TextEx(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef -2135364353, i32 noundef -2144299777, i32 noundef -2146950052) #10, !dbg !1651
  br label %13, !dbg !1652

8:                                                ; preds = %6
    #dbg_value(i32 -2140924864, !1603, !DIExpression(), !1653)
    #dbg_value(i32 -2130716444, !1605, !DIExpression(), !1653)
    #dbg_value(i32 -2130706433, !1606, !DIExpression(), !1653)
    #dbg_value(float %4, !1607, !DIExpression(), !1653)
    #dbg_value(float %3, !1608, !DIExpression(), !1653)
    #dbg_value(ptr %2, !1609, !DIExpression(), !1653)
    #dbg_value(float %1, !1610, !DIExpression(), !1653)
    #dbg_value(float %0, !1611, !DIExpression(), !1653)
  tail call void @Ps_TextEx(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef -2130706433, i32 noundef -2130716444, i32 noundef -2140924864) #10, !dbg !1654
  br label %13, !dbg !1655

9:                                                ; preds = %6
    #dbg_value(i32 -2142230520, !1612, !DIExpression(), !1656)
    #dbg_value(i32 -2130714512, !1614, !DIExpression(), !1656)
    #dbg_value(i32 -2130707248, !1615, !DIExpression(), !1656)
    #dbg_value(float %4, !1616, !DIExpression(), !1656)
    #dbg_value(float %3, !1617, !DIExpression(), !1656)
    #dbg_value(ptr %2, !1618, !DIExpression(), !1656)
    #dbg_value(float %1, !1619, !DIExpression(), !1656)
    #dbg_value(float %0, !1620, !DIExpression(), !1656)
  tail call void @Ps_TextEx(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef -2130707248, i32 noundef -2130714512, i32 noundef -2142230520) #10, !dbg !1657
  br label %13, !dbg !1658

10:                                               ; preds = %6
    #dbg_value(i32 -2143014864, !1621, !DIExpression(), !1659)
    #dbg_value(i32 -2136172392, !1623, !DIExpression(), !1659)
    #dbg_value(i32 -2133538616, !1624, !DIExpression(), !1659)
    #dbg_value(float %4, !1625, !DIExpression(), !1659)
    #dbg_value(float %3, !1626, !DIExpression(), !1659)
    #dbg_value(ptr %2, !1627, !DIExpression(), !1659)
    #dbg_value(float %1, !1628, !DIExpression(), !1659)
    #dbg_value(float %0, !1629, !DIExpression(), !1659)
  tail call void @Ps_TextEx(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef -2133538616, i32 noundef -2136172392, i32 noundef -2143014864) #10, !dbg !1660
  br label %13, !dbg !1661

11:                                               ; preds = %6
    #dbg_value(i32 -2146418680, !1630, !DIExpression(), !1662)
    #dbg_value(i32 -2142181280, !1632, !DIExpression(), !1662)
    #dbg_value(i32 -2134835240, !1633, !DIExpression(), !1662)
    #dbg_value(float %4, !1634, !DIExpression(), !1662)
    #dbg_value(float %3, !1635, !DIExpression(), !1662)
    #dbg_value(ptr %2, !1636, !DIExpression(), !1662)
    #dbg_value(float %1, !1637, !DIExpression(), !1662)
    #dbg_value(float %0, !1638, !DIExpression(), !1662)
  tail call void @Ps_TextEx(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef -2134835240, i32 noundef -2142181280, i32 noundef -2146418680) #10, !dbg !1663
  br label %13, !dbg !1664

12:                                               ; preds = %6
    #dbg_value(i32 -2140924864, !1639, !DIExpression(), !1665)
    #dbg_value(i32 -2130716444, !1641, !DIExpression(), !1665)
    #dbg_value(i32 -2130706433, !1642, !DIExpression(), !1665)
    #dbg_value(float %4, !1643, !DIExpression(), !1665)
    #dbg_value(float %3, !1644, !DIExpression(), !1665)
    #dbg_value(ptr %2, !1645, !DIExpression(), !1665)
    #dbg_value(float %1, !1646, !DIExpression(), !1665)
    #dbg_value(float %0, !1647, !DIExpression(), !1665)
  tail call void @Ps_TextEx(float noundef %0, float noundef %1, ptr noundef %2, float noundef %3, float noundef %4, i32 noundef -2130706433, i32 noundef -2130716444, i32 noundef -2140924864) #10, !dbg !1666
  br label %13, !dbg !1667

13:                                               ; preds = %12, %11, %10, %9, %8, %7
  ret void, !dbg !1668
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ps_Disc(float noundef %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !1669 {
    #dbg_value(float %0, !1673, !DIExpression(), !1697)
    #dbg_value(float %1, !1674, !DIExpression(), !1697)
    #dbg_value(float %2, !1675, !DIExpression(), !1697)
    #dbg_value(i32 %3, !1676, !DIExpression(), !1697)
    #dbg_value(i32 %4, !1677, !DIExpression(), !1697)
  %6 = fmul float %2, 0x3FEB6C8B40000000, !dbg !1698
    #dbg_value(float %6, !1679, !DIExpression(), !1697)
    #dbg_value(i32 0, !1678, !DIExpression(), !1697)
  br label %7, !dbg !1699

7:                                                ; preds = %5, %7
  %8 = phi i32 [ 0, %5 ], [ %12, %7 ]
    #dbg_value(i32 %8, !1678, !DIExpression(), !1697)
  %9 = uitofp nneg i32 %8 to float, !dbg !1700
  %10 = fmul float %9, 0x401921FB40000000, !dbg !1701
  %11 = fmul float %10, 3.125000e-02, !dbg !1702
    #dbg_value(float %11, !1680, !DIExpression(), !1703)
  %12 = add nuw nsw i32 %8, 1, !dbg !1704
  %13 = uitofp nneg i32 %12 to float, !dbg !1705
  %14 = fmul float %13, 0x401921FB40000000, !dbg !1706
  %15 = fmul float %14, 3.125000e-02, !dbg !1707
    #dbg_value(float %15, !1683, !DIExpression(), !1703)
    #dbg_value(i32 %4, !1684, !DIExpression(), !1708)
    #dbg_value(i32 %4, !1686, !DIExpression(), !1708)
    #dbg_value(i32 %3, !1687, !DIExpression(), !1708)
    #dbg_value(i32 %3, !1688, !DIExpression(), !1708)
  %16 = tail call float @Port_sinf(float noundef %15) #9, !dbg !1709
  %17 = fmul float %2, %16, !dbg !1710
  %18 = fadd float %1, %17, !dbg !1711
    #dbg_value(float %18, !1689, !DIExpression(), !1708)
  %19 = tail call float @Port_cosf(float noundef %15) #9, !dbg !1712
  %20 = fmul float %6, %19, !dbg !1713
  %21 = fadd float %0, %20, !dbg !1714
    #dbg_value(float %21, !1690, !DIExpression(), !1708)
  %22 = tail call float @Port_sinf(float noundef %11) #9, !dbg !1715
  %23 = fmul float %2, %22, !dbg !1716
  %24 = fadd float %1, %23, !dbg !1717
    #dbg_value(float %24, !1691, !DIExpression(), !1708)
  %25 = tail call float @Port_cosf(float noundef %11) #9, !dbg !1718
  %26 = fmul float %6, %25, !dbg !1719
  %27 = fadd float %0, %26, !dbg !1720
    #dbg_value(float %27, !1692, !DIExpression(), !1708)
    #dbg_value(float %1, !1693, !DIExpression(), !1708)
    #dbg_value(float %0, !1694, !DIExpression(), !1708)
    #dbg_value(float %1, !1695, !DIExpression(), !1708)
    #dbg_value(float %0, !1696, !DIExpression(), !1708)
  tail call void @Ps_Quad(float noundef %0, float noundef %1, float noundef %0, float noundef %1, float noundef %27, float noundef %24, float noundef %21, float noundef %18, i32 noundef %3, i32 noundef %3, i32 noundef %4, i32 noundef %4) #10, !dbg !1721
    #dbg_value(i32 %12, !1678, !DIExpression(), !1697)
  %28 = icmp eq i32 %12, 32, !dbg !1722
  br i1 %28, label %29, label %7, !dbg !1723, !llvm.loop !1724

29:                                               ; preds = %7
  ret void, !dbg !1727
}

; Function Attrs: noimplicitfloat
declare !dbg !1728 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1731 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @PortScreen_Main() local_unnamed_addr #1 !dbg !1732 {
  %1 = load i32, ptr @gPortScreen, align 4, !dbg !1736
    #dbg_value(i32 %1, !1734, !DIExpression(), !1737)
    #dbg_value(i32 0, !1735, !DIExpression(), !1737)
  store i32 0, ptr @gPortScreen, align 4, !dbg !1738
  %2 = load ptr addrspace(271), ptr @gMenuArc5, align 4, !dbg !1739
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1741
  br i1 %3, label %4, label %10, !dbg !1742

4:                                                ; preds = %0
  %5 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1743
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1745
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1745
  %8 = tail call ptr @File_LoadSync(i32 noundef %7, ptr noundef null, i32 noundef 0) #9, !dbg !1746
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1747
  store ptr addrspace(271) %9, ptr @gMenuArc5, align 4, !dbg !1748
  br label %10, !dbg !1749

10:                                               ; preds = %4, %0
  %11 = icmp eq i32 %1, 1, !dbg !1750
  br i1 %11, label %12, label %16, !dbg !1750

12:                                               ; preds = %10
  tail call void @Bgm_Play(i32 noundef 68376) #9, !dbg !1751
  %13 = tail call i32 @PortTbo_Run() #9, !dbg !1753
    #dbg_value(i32 %13, !1735, !DIExpression(), !1737)
  tail call void @Adx_StopAll() #9, !dbg !1754
  %14 = icmp eq i32 %13, 0, !dbg !1755
  %15 = select i1 %14, i32 4, i32 45, !dbg !1756
  br label %16, !dbg !1757

16:                                               ; preds = %10, %12
  %17 = phi i32 [ %15, %12 ], [ 4, %10 ]
  %18 = phi i32 [ %13, %12 ], [ 0, %10 ], !dbg !1737
  %19 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1758
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 24, !dbg !1758
  store i32 %17, ptr addrspace(271) %20, align 4, !dbg !1758
    #dbg_value(i32 %18, !1735, !DIExpression(), !1737)
  ret i32 %18, !dbg !1759
}

; Function Attrs: noimplicitfloat
declare !dbg !1760 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1764 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1765 dso_local i32 @PortTbo_Run() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1766 dso_local void @Adx_StopAll() local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #8

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!80, !81, !82, !83, !84, !85, !86}
!llvm.ident = !{!87}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sPsPh", scope: !2, file: !47, line: 142, type: !42, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !35, globals: !44, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/port_screen.c", directory: "/src")
!4 = !{!5, !30}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 31, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "include/menu/tbo_art.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29}
!9 = !DIEnumerator(name: "TBO_BG", value: 0)
!10 = !DIEnumerator(name: "TBO_CREST", value: 1)
!11 = !DIEnumerator(name: "TBO_HOSTS_MIC_WAVE", value: 2)
!12 = !DIEnumerator(name: "TBO_HOSTS_BINOCULARS", value: 3)
!13 = !DIEnumerator(name: "TBO_HOSTS_ARMS_CROSSED", value: 4)
!14 = !DIEnumerator(name: "TBO_HOSTS_PUZZLED", value: 5)
!15 = !DIEnumerator(name: "TBO_HOSTS_CHEER", value: 6)
!16 = !DIEnumerator(name: "TBO_HOSTS_THUMBS_UP", value: 7)
!17 = !DIEnumerator(name: "TBO_KIT_SEL", value: 8)
!18 = !DIEnumerator(name: "TBO_KIT_BAR", value: 9)
!19 = !DIEnumerator(name: "TBO_KIT_DIALOG", value: 10)
!20 = !DIEnumerator(name: "TBO_KIT_WINDOW", value: 11)
!21 = !DIEnumerator(name: "TBO_KIT_GOLD", value: 12)
!22 = !DIEnumerator(name: "TBO_KIT_STEEL", value: 13)
!23 = !DIEnumerator(name: "TBO_BTN_CROSS", value: 14)
!24 = !DIEnumerator(name: "TBO_BTN_SQUARE", value: 15)
!25 = !DIEnumerator(name: "TBO_BTN_TRIANGLE", value: 16)
!26 = !DIEnumerator(name: "TBO_BTN_LEFTRIGHT", value: 17)
!27 = !DIEnumerator(name: "TBO_BTN_CIRCLE", value: 18)
!28 = !DIEnumerator(name: "TBO_BTN_START", value: 19)
!29 = !DIEnumerator(name: "TBO_ART_COUNT", value: 20)
!30 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !31, line: 10, baseType: !7, size: 32, elements: !32)
!31 = !DIFile(filename: "include/menu/port_screen.h", directory: "/src")
!32 = !{!33, !34}
!33 = !DIEnumerator(name: "PORT_SCREEN_NONE", value: 0)
!34 = !DIEnumerator(name: "PORT_SCREEN_TBO", value: 1)
!35 = !{!36, !38, !40, !42}
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !37, line: 18, baseType: !7)
!37 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !37, line: 20, baseType: !39)
!39 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !37, line: 17, baseType: !41)
!41 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !37, line: 21, baseType: !43)
!43 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!44 = !{!45, !48, !50, !52, !54, !56, !61, !66, !0, !68, !70}
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "gPortScreen", scope: !2, file: !47, line: 17, type: !40, isLocal: false, isDefinition: true)
!47 = !DIFile(filename: "src/menu/port_screen.c", directory: "/src")
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(name: "sPsPx", scope: !2, file: !47, line: 142, type: !42, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "sPsPy", scope: !2, file: !47, line: 142, type: !42, isLocal: true, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "sPsAlign", scope: !2, file: !47, line: 143, type: !40, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "sPsShift", scope: !2, file: !47, line: 161, type: !42, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "sPsPromptKind", scope: !2, file: !47, line: 507, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 192, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 6)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "sPsPromptLabel", scope: !2, file: !47, line: 508, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 192, elements: !59)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 32)
!65 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "sPsPromptCount", scope: !2, file: !47, line: 509, type: !40, isLocal: true, isDefinition: true)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "sPsPw", scope: !2, file: !47, line: 142, type: !42, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(name: "sTboSize", scope: !2, file: !72, line: 6, type: !73, isLocal: true, isDefinition: true)
!72 = !DIFile(filename: "include/menu/tbo_sizes.h", directory: "/src")
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 960, elements: !77)
!74 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !75)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !37, line: 16, baseType: !76)
!76 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!77 = !{!78, !79}
!78 = !DISubrange(count: 20)
!79 = !DISubrange(count: 3)
!80 = !{i32 7, !"Dwarf Version", i32 4}
!81 = !{i32 2, !"Debug Info Version", i32 3}
!82 = !{i32 1, !"wchar_size", i32 2}
!83 = !{i32 8, !"PIC Level", i32 2}
!84 = !{i32 7, !"uwtable", i32 2}
!85 = !{i32 1, !"MaxTLSAlign", i32 65536}
!86 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!87 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!88 = distinct !DISubprogram(name: "Ps_Rgba", scope: !47, file: !47, line: 33, type: !89, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !91, keyInstructions: true)
!89 = !DISubroutineType(types: !90)
!90 = !{!36, !40, !40, !40, !40}
!91 = !{!92, !93, !94, !95}
!92 = !DILocalVariable(name: "r", arg: 1, scope: !88, file: !47, line: 33, type: !40)
!93 = !DILocalVariable(name: "g", arg: 2, scope: !88, file: !47, line: 33, type: !40)
!94 = !DILocalVariable(name: "b", arg: 3, scope: !88, file: !47, line: 33, type: !40)
!95 = !DILocalVariable(name: "a", arg: 4, scope: !88, file: !47, line: 33, type: !40)
!96 = !DILocation(line: 0, scope: !88)
!97 = !DILocation(line: 34, column: 29, scope: !88)
!98 = !DILocation(line: 34, column: 19, scope: !88)
!99 = !DILocation(line: 34, column: 45, scope: !88)
!100 = !DILocation(line: 34, column: 35, scope: !88)
!101 = !DILocation(line: 34, column: 62, scope: !88)
!102 = !DILocation(line: 34, column: 52, scope: !88, atomGroup: 1, atomRank: 2)
!103 = !DILocation(line: 34, column: 5, scope: !88, atomGroup: 1, atomRank: 1)
!104 = distinct !DISubprogram(name: "Ps_ScreenQuad", scope: !47, file: !47, line: 39, type: !105, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !107, keyInstructions: true)
!105 = !DISubroutineType(types: !106)
!106 = !{null, !42, !42, !42, !42, !42, !42, !42, !42, !36, !36, !36, !36}
!107 = !{!108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120}
!108 = !DILocalVariable(name: "x0", arg: 1, scope: !104, file: !47, line: 39, type: !42)
!109 = !DILocalVariable(name: "y0", arg: 2, scope: !104, file: !47, line: 39, type: !42)
!110 = !DILocalVariable(name: "x1", arg: 3, scope: !104, file: !47, line: 39, type: !42)
!111 = !DILocalVariable(name: "y1", arg: 4, scope: !104, file: !47, line: 39, type: !42)
!112 = !DILocalVariable(name: "x2", arg: 5, scope: !104, file: !47, line: 39, type: !42)
!113 = !DILocalVariable(name: "y2", arg: 6, scope: !104, file: !47, line: 39, type: !42)
!114 = !DILocalVariable(name: "x3", arg: 7, scope: !104, file: !47, line: 39, type: !42)
!115 = !DILocalVariable(name: "y3", arg: 8, scope: !104, file: !47, line: 39, type: !42)
!116 = !DILocalVariable(name: "c0", arg: 9, scope: !104, file: !47, line: 39, type: !36)
!117 = !DILocalVariable(name: "c1", arg: 10, scope: !104, file: !47, line: 39, type: !36)
!118 = !DILocalVariable(name: "c2", arg: 11, scope: !104, file: !47, line: 39, type: !36)
!119 = !DILocalVariable(name: "c3", arg: 12, scope: !104, file: !47, line: 39, type: !36)
!120 = !DILocalVariable(name: "p", scope: !104, file: !47, line: 40, type: !121)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!122 = !DILocation(line: 0, scope: !104)
!123 = !DILocation(line: 40, column: 30, scope: !104, atomGroup: 1, atomRank: 3)
!124 = !DILocation(line: 40, column: 30, scope: !104, atomGroup: 1, atomRank: 2)
!125 = !DILocation(line: 42, column: 10, scope: !104, atomGroup: 2, atomRank: 1)
!126 = !DILocation(line: 43, column: 5, scope: !104)
!127 = !DILocation(line: 43, column: 10, scope: !104, atomGroup: 3, atomRank: 1)
!128 = !DILocation(line: 44, column: 7, scope: !104, atomGroup: 4, atomRank: 2)
!129 = !DILocation(line: 45, column: 10, scope: !104, atomGroup: 5, atomRank: 1)
!130 = !DILocation(line: 46, column: 5, scope: !104)
!131 = !DILocation(line: 46, column: 10, scope: !104, atomGroup: 6, atomRank: 1)
!132 = !DILocation(line: 47, column: 7, scope: !104, atomGroup: 7, atomRank: 2)
!133 = !DILocation(line: 48, column: 10, scope: !104, atomGroup: 8, atomRank: 1)
!134 = !DILocation(line: 49, column: 5, scope: !104)
!135 = !DILocation(line: 49, column: 10, scope: !104, atomGroup: 9, atomRank: 1)
!136 = !DILocation(line: 50, column: 7, scope: !104, atomGroup: 10, atomRank: 2)
!137 = !DILocation(line: 51, column: 10, scope: !104, atomGroup: 11, atomRank: 1)
!138 = !DILocation(line: 52, column: 5, scope: !104)
!139 = !DILocation(line: 52, column: 10, scope: !104, atomGroup: 12, atomRank: 1)
!140 = !DILocation(line: 53, column: 7, scope: !104, atomGroup: 13, atomRank: 2)
!141 = !DILocation(line: 54, column: 10, scope: !104, atomGroup: 14, atomRank: 1)
!142 = !DILocation(line: 55, column: 5, scope: !104)
!143 = !DILocation(line: 55, column: 10, scope: !104, atomGroup: 15, atomRank: 1)
!144 = !DILocation(line: 56, column: 7, scope: !104, atomGroup: 16, atomRank: 2)
!145 = !DILocation(line: 57, column: 10, scope: !104, atomGroup: 17, atomRank: 1)
!146 = !DILocation(line: 58, column: 5, scope: !104)
!147 = !DILocation(line: 58, column: 10, scope: !104, atomGroup: 18, atomRank: 1)
!148 = !DILocation(line: 59, column: 7, scope: !104, atomGroup: 19, atomRank: 2)
!149 = !DILocation(line: 60, column: 12, scope: !104)
!150 = !DILocation(line: 60, column: 20, scope: !104, atomGroup: 20, atomRank: 2)
!151 = !DILocation(line: 60, column: 10, scope: !104, atomGroup: 20, atomRank: 1)
!152 = !DILocation(line: 61, column: 27, scope: !104)
!153 = !DILocation(line: 61, column: 18, scope: !104)
!154 = !DILocation(line: 61, column: 44, scope: !104)
!155 = !DILocation(line: 61, column: 12, scope: !104)
!156 = !DILocation(line: 61, column: 72, scope: !104)
!157 = !DILocation(line: 61, column: 63, scope: !104)
!158 = !DILocation(line: 61, column: 89, scope: !104)
!159 = !DILocation(line: 61, column: 57, scope: !104)
!160 = !DILocation(line: 61, column: 99, scope: !104)
!161 = !DILocation(line: 61, column: 54, scope: !104, atomGroup: 21, atomRank: 2)
!162 = !DILocation(line: 61, column: 5, scope: !104)
!163 = !DILocation(line: 61, column: 10, scope: !104, atomGroup: 21, atomRank: 1)
!164 = !DILocation(line: 62, column: 7, scope: !104, atomGroup: 22, atomRank: 2)
!165 = !DILocation(line: 63, column: 12, scope: !104)
!166 = !DILocation(line: 63, column: 20, scope: !104, atomGroup: 23, atomRank: 2)
!167 = !DILocation(line: 63, column: 10, scope: !104, atomGroup: 23, atomRank: 1)
!168 = !DILocation(line: 64, column: 27, scope: !104)
!169 = !DILocation(line: 64, column: 18, scope: !104)
!170 = !DILocation(line: 64, column: 44, scope: !104)
!171 = !DILocation(line: 64, column: 12, scope: !104)
!172 = !DILocation(line: 64, column: 72, scope: !104)
!173 = !DILocation(line: 64, column: 63, scope: !104)
!174 = !DILocation(line: 64, column: 89, scope: !104)
!175 = !DILocation(line: 64, column: 57, scope: !104)
!176 = !DILocation(line: 64, column: 99, scope: !104)
!177 = !DILocation(line: 64, column: 54, scope: !104, atomGroup: 24, atomRank: 2)
!178 = !DILocation(line: 64, column: 5, scope: !104)
!179 = !DILocation(line: 64, column: 10, scope: !104, atomGroup: 24, atomRank: 1)
!180 = !DILocation(line: 65, column: 7, scope: !104, atomGroup: 25, atomRank: 2)
!181 = !DILocation(line: 66, column: 12, scope: !104)
!182 = !DILocation(line: 66, column: 20, scope: !104, atomGroup: 26, atomRank: 2)
!183 = !DILocation(line: 66, column: 10, scope: !104, atomGroup: 26, atomRank: 1)
!184 = !DILocation(line: 67, column: 27, scope: !104)
!185 = !DILocation(line: 67, column: 18, scope: !104)
!186 = !DILocation(line: 67, column: 44, scope: !104)
!187 = !DILocation(line: 67, column: 12, scope: !104)
!188 = !DILocation(line: 67, column: 72, scope: !104)
!189 = !DILocation(line: 67, column: 63, scope: !104)
!190 = !DILocation(line: 67, column: 89, scope: !104)
!191 = !DILocation(line: 67, column: 57, scope: !104)
!192 = !DILocation(line: 67, column: 99, scope: !104)
!193 = !DILocation(line: 67, column: 54, scope: !104, atomGroup: 27, atomRank: 2)
!194 = !DILocation(line: 67, column: 5, scope: !104)
!195 = !DILocation(line: 67, column: 10, scope: !104, atomGroup: 27, atomRank: 1)
!196 = !DILocation(line: 68, column: 7, scope: !104, atomGroup: 28, atomRank: 2)
!197 = !DILocation(line: 69, column: 12, scope: !104)
!198 = !DILocation(line: 69, column: 20, scope: !104, atomGroup: 29, atomRank: 2)
!199 = !DILocation(line: 69, column: 10, scope: !104, atomGroup: 29, atomRank: 1)
!200 = !DILocation(line: 70, column: 27, scope: !104)
!201 = !DILocation(line: 70, column: 18, scope: !104)
!202 = !DILocation(line: 70, column: 44, scope: !104)
!203 = !DILocation(line: 70, column: 12, scope: !104)
!204 = !DILocation(line: 70, column: 72, scope: !104)
!205 = !DILocation(line: 70, column: 63, scope: !104)
!206 = !DILocation(line: 70, column: 89, scope: !104)
!207 = !DILocation(line: 70, column: 57, scope: !104)
!208 = !DILocation(line: 70, column: 99, scope: !104)
!209 = !DILocation(line: 70, column: 54, scope: !104, atomGroup: 30, atomRank: 2)
!210 = !DILocation(line: 70, column: 5, scope: !104)
!211 = !DILocation(line: 70, column: 10, scope: !104, atomGroup: 30, atomRank: 1)
!212 = !DILocation(line: 71, column: 7, scope: !104, atomGroup: 31, atomRank: 2)
!213 = !DILocation(line: 72, column: 19, scope: !104)
!214 = !DILocation(line: 72, column: 5, scope: !104)
!215 = !DILocation(line: 73, column: 1, scope: !104, atomGroup: 32, atomRank: 1)
!216 = !DISubprogram(name: "Dma_BeginDirect", scope: !47, file: !47, line: 29, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!217 = !DISubroutineType(types: !218)
!218 = !{!219}
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!220 = !DISubprogram(name: "Dma_EndDirect", scope: !47, file: !47, line: 30, type: !221, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!221 = !DISubroutineType(types: !222)
!222 = !{null, !219}
!223 = distinct !DISubprogram(name: "Ps_Copy", scope: !47, file: !47, line: 75, type: !224, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !229, keyInstructions: true)
!224 = !DISubroutineType(types: !225)
!225 = !{null, !226, !227, !40}
!226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!227 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !228, size: 64)
!228 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !65)
!229 = !{!230, !231, !232, !233}
!230 = !DILocalVariable(name: "dst", arg: 1, scope: !223, file: !47, line: 75, type: !226)
!231 = !DILocalVariable(name: "src", arg: 2, scope: !223, file: !47, line: 75, type: !227)
!232 = !DILocalVariable(name: "max", arg: 3, scope: !223, file: !47, line: 75, type: !40)
!233 = !DILocalVariable(name: "i", scope: !223, file: !47, line: 76, type: !40)
!234 = !DILocation(line: 0, scope: !223)
!235 = !DILocation(line: 78, column: 19, scope: !236, atomGroup: 57, atomRank: 2)
!236 = distinct !DILexicalBlock(scope: !223, file: !47, line: 78, column: 5)
!237 = !DILocation(line: 78, column: 29, scope: !236, atomGroup: 57, atomRank: 1)
!238 = !DILocation(line: 78, column: 19, scope: !236, atomGroup: 2, atomRank: 2)
!239 = !DILocation(line: 78, column: 5, scope: !223)
!240 = !DILocation(line: 78, column: 32, scope: !236)
!241 = !DILocation(line: 78, column: 39, scope: !236)
!242 = !DILocation(line: 78, column: 5, scope: !223, atomGroup: 3, atomRank: 1)
!243 = !DILocation(line: 79, column: 9, scope: !244)
!244 = distinct !DILexicalBlock(scope: !236, file: !47, line: 78, column: 50)
!245 = !DILocation(line: 79, column: 16, scope: !244, atomGroup: 4, atomRank: 1)
!246 = !DILocation(line: 78, column: 46, scope: !236, atomGroup: 5, atomRank: 2)
!247 = !DILocation(line: 78, column: 29, scope: !236, atomGroup: 2, atomRank: 1)
!248 = distinct !{!248, !239, !249}
!249 = !DILocation(line: 80, column: 5, scope: !223)
!250 = !DILocation(line: 81, column: 5, scope: !223)
!251 = !DILocation(line: 78, scope: !223, atomGroup: 1, atomRank: 1)
!252 = !DILocation(line: 81, column: 12, scope: !223, atomGroup: 7, atomRank: 1)
!253 = !DILocation(line: 82, column: 1, scope: !223, atomGroup: 8, atomRank: 1)
!254 = distinct !DISubprogram(name: "Ps_Cat", scope: !47, file: !47, line: 86, type: !224, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !255, keyInstructions: true)
!255 = !{!256, !257, !258, !259}
!256 = !DILocalVariable(name: "dst", arg: 1, scope: !254, file: !47, line: 86, type: !226)
!257 = !DILocalVariable(name: "src", arg: 2, scope: !254, file: !47, line: 86, type: !227)
!258 = !DILocalVariable(name: "max", arg: 3, scope: !254, file: !47, line: 86, type: !40)
!259 = !DILocalVariable(name: "n", scope: !254, file: !47, line: 87, type: !40)
!260 = !DILocation(line: 0, scope: !254)
!261 = !DILocation(line: 89, column: 14, scope: !254, atomGroup: 58, atomRank: 2)
!262 = !DILocation(line: 89, column: 24, scope: !254, atomGroup: 58, atomRank: 1)
!263 = !DILocation(line: 89, column: 14, scope: !254, atomGroup: 2, atomRank: 2)
!264 = !DILocation(line: 89, column: 5, scope: !254)
!265 = !DILocation(line: 89, column: 27, scope: !254)
!266 = !DILocation(line: 89, column: 34, scope: !254)
!267 = !DILocation(line: 89, column: 5, scope: !254, atomGroup: 3, atomRank: 1)
!268 = !DILocation(line: 90, column: 10, scope: !269, atomGroup: 4, atomRank: 2)
!269 = distinct !DILexicalBlock(scope: !254, file: !47, line: 89, column: 40)
!270 = !DILocation(line: 89, column: 24, scope: !254, atomGroup: 2, atomRank: 1)
!271 = distinct !{!271, !264, !272}
!272 = !DILocation(line: 91, column: 5, scope: !254)
!273 = !DILocation(line: 92, column: 17, scope: !254)
!274 = !DILocation(line: 92, column: 31, scope: !254)
!275 = !DILocation(line: 0, scope: !223, inlinedAt: !276)
!276 = distinct !DILocation(line: 92, column: 5, scope: !254)
!277 = !DILocation(line: 78, column: 19, scope: !236, inlinedAt: !276, atomGroup: 57, atomRank: 2)
!278 = !DILocation(line: 78, column: 29, scope: !236, inlinedAt: !276, atomGroup: 57, atomRank: 1)
!279 = !DILocation(line: 78, column: 19, scope: !236, inlinedAt: !276, atomGroup: 2, atomRank: 2)
!280 = !DILocation(line: 78, column: 5, scope: !223, inlinedAt: !276)
!281 = !DILocation(line: 78, column: 32, scope: !236, inlinedAt: !276)
!282 = !DILocation(line: 78, column: 39, scope: !236, inlinedAt: !276)
!283 = !DILocation(line: 78, column: 5, scope: !223, inlinedAt: !276, atomGroup: 3, atomRank: 1)
!284 = !DILocation(line: 79, column: 9, scope: !244, inlinedAt: !276)
!285 = !DILocation(line: 79, column: 16, scope: !244, inlinedAt: !276, atomGroup: 4, atomRank: 1)
!286 = !DILocation(line: 78, column: 46, scope: !236, inlinedAt: !276, atomGroup: 5, atomRank: 2)
!287 = !DILocation(line: 78, column: 29, scope: !236, inlinedAt: !276, atomGroup: 2, atomRank: 1)
!288 = distinct !{!288, !280, !289}
!289 = !DILocation(line: 80, column: 5, scope: !223, inlinedAt: !276)
!290 = !DILocation(line: 81, column: 5, scope: !223, inlinedAt: !276)
!291 = !DILocation(line: 78, scope: !223, inlinedAt: !276, atomGroup: 1, atomRank: 1)
!292 = !DILocation(line: 81, column: 12, scope: !223, inlinedAt: !276, atomGroup: 7, atomRank: 1)
!293 = !DILocation(line: 93, column: 1, scope: !254, atomGroup: 5, atomRank: 1)
!294 = distinct !DISubprogram(name: "Ps_Len", scope: !47, file: !47, line: 95, type: !295, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !297, keyInstructions: true)
!295 = !DISubroutineType(types: !296)
!296 = !{!40, !227}
!297 = !{!298, !299}
!298 = !DILocalVariable(name: "s", arg: 1, scope: !294, file: !47, line: 95, type: !227)
!299 = !DILocalVariable(name: "n", scope: !294, file: !47, line: 96, type: !40)
!300 = !DILocation(line: 0, scope: !294)
!301 = !DILocation(line: 98, column: 5, scope: !294)
!302 = !DILocation(line: 98, column: 12, scope: !294)
!303 = !DILocation(line: 98, column: 17, scope: !294, atomGroup: 2, atomRank: 1)
!304 = !DILocation(line: 99, column: 10, scope: !305, atomGroup: 4, atomRank: 2)
!305 = distinct !DILexicalBlock(scope: !294, file: !47, line: 98, column: 23)
!306 = !DILocation(line: 98, column: 5, scope: !294, atomGroup: 3, atomRank: 1)
!307 = distinct !{!307, !301, !308}
!308 = !DILocation(line: 100, column: 5, scope: !294)
!309 = !DILocation(line: 101, column: 5, scope: !294, atomGroup: 6, atomRank: 1)
!310 = distinct !DISubprogram(name: "Ps_Move", scope: !47, file: !47, line: 104, type: !311, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !314, keyInstructions: true)
!311 = !DISubroutineType(types: !312)
!312 = !{!40, !313, !40}
!313 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!314 = !{!315, !316, !317, !379}
!315 = !DILocalVariable(name: "cur", arg: 1, scope: !310, file: !47, line: 104, type: !313)
!316 = !DILocalVariable(name: "count", arg: 2, scope: !310, file: !47, line: 104, type: !40)
!317 = !DILocalVariable(name: "pad", scope: !310, file: !47, line: 105, type: !318)
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !319, size: 32)
!319 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !320, line: 129, baseType: !321)
!320 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !320, line: 93, size: 3584, align: 128, elements: !322)
!322 = !{!323, !329, !330, !331, !332, !336, !337, !341, !342, !343, !347, !349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !364, !365, !366, !367, !368, !369, !370, !371, !372, !373, !374, !375}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !321, file: !320, line: 94, baseType: !324, size: 2048)
!324 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 2048, elements: !327)
!325 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !37, line: 14, baseType: !326)
!326 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!327 = !{!328}
!328 = !DISubrange(count: 256)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !321, file: !320, line: 95, baseType: !40, size: 32, offset: 2048)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !321, file: !320, line: 96, baseType: !40, size: 32, offset: 2080)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !321, file: !320, line: 97, baseType: !40, size: 32, offset: 2112)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !321, file: !320, line: 98, baseType: !333, size: 32, offset: 2144)
!333 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 32, elements: !334)
!334 = !{!335}
!335 = !DISubrange(count: 4)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !321, file: !320, line: 99, baseType: !40, size: 32, offset: 2176)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !321, file: !320, line: 100, baseType: !338, size: 144, offset: 2208)
!338 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 144, elements: !339)
!339 = !{!340}
!340 = !DISubrange(count: 18)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !321, file: !320, line: 101, baseType: !40, size: 32, offset: 2368)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !321, file: !320, line: 102, baseType: !75, size: 16, offset: 2400)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !321, file: !320, line: 103, baseType: !344, size: 16, offset: 2416)
!344 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 16, elements: !345)
!345 = !{!346}
!346 = !DISubrange(count: 2)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !321, file: !320, line: 104, baseType: !348, size: 64, offset: 2432)
!348 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 64, elements: !345)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !321, file: !320, line: 105, baseType: !348, size: 64, offset: 2496)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !321, file: !320, line: 106, baseType: !40, size: 32, offset: 2560)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !321, file: !320, line: 107, baseType: !40, size: 32, offset: 2592)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !321, file: !320, line: 108, baseType: !36, size: 32, offset: 2624)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !321, file: !320, line: 109, baseType: !36, size: 32, offset: 2656)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !321, file: !320, line: 110, baseType: !36, size: 32, offset: 2688)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !321, file: !320, line: 111, baseType: !36, size: 32, offset: 2720)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !321, file: !320, line: 112, baseType: !40, size: 32, offset: 2752)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !321, file: !320, line: 113, baseType: !36, size: 32, offset: 2784)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !321, file: !320, line: 114, baseType: !42, size: 32, offset: 2816)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !321, file: !320, line: 115, baseType: !40, size: 32, offset: 2848)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !321, file: !320, line: 116, baseType: !361, size: 192, offset: 2880)
!361 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 192, elements: !362)
!362 = !{!363}
!363 = !DISubrange(count: 24)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !321, file: !320, line: 117, baseType: !40, size: 32, offset: 3072)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !321, file: !320, line: 118, baseType: !40, size: 32, offset: 3104)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !321, file: !320, line: 119, baseType: !36, size: 32, offset: 3136)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !321, file: !320, line: 120, baseType: !36, size: 32, offset: 3168)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !321, file: !320, line: 121, baseType: !36, size: 32, offset: 3200)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !321, file: !320, line: 122, baseType: !40, size: 32, offset: 3232)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !321, file: !320, line: 123, baseType: !36, size: 32, offset: 3264)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !321, file: !320, line: 124, baseType: !40, size: 32, offset: 3296)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !321, file: !320, line: 125, baseType: !40, size: 32, offset: 3328)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !321, file: !320, line: 126, baseType: !348, size: 64, offset: 3360)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !321, file: !320, line: 127, baseType: !348, size: 64, offset: 3424)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !321, file: !320, line: 128, baseType: !376, size: 96, offset: 3488)
!376 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 96, elements: !377)
!377 = !{!378}
!378 = !DISubrange(count: 12)
!379 = !DILocalVariable(name: "was", scope: !310, file: !47, line: 106, type: !40)
!380 = !DILocation(line: 0, scope: !310)
!381 = !DILocation(line: 106, column: 15, scope: !310, atomGroup: 2, atomRank: 2)
!382 = !DILocation(line: 108, column: 14, scope: !383)
!383 = distinct !DILexicalBlock(scope: !310, file: !47, line: 108, column: 9)
!384 = !DILocation(line: 108, column: 25, scope: !383)
!385 = !DILocation(line: 108, column: 25, scope: !383, atomGroup: 3, atomRank: 2)
!386 = !DILocation(line: 108, column: 25, scope: !383, atomGroup: 3, atomRank: 1)
!387 = !DILocation(line: 109, column: 22, scope: !388)
!388 = distinct !DILexicalBlock(scope: !383, file: !47, line: 108, column: 54)
!389 = !DILocation(line: 110, column: 5, scope: !388)
!390 = !DILocation(line: 110, column: 32, scope: !391)
!391 = distinct !DILexicalBlock(scope: !383, file: !47, line: 110, column: 16)
!392 = !DILocation(line: 110, column: 32, scope: !391, atomGroup: 5, atomRank: 2)
!393 = !DILocation(line: 110, column: 32, scope: !391, atomGroup: 5, atomRank: 1)
!394 = !DILocation(line: 111, column: 22, scope: !395)
!395 = distinct !DILexicalBlock(scope: !391, file: !47, line: 110, column: 61)
!396 = !DILocation(line: 111, column: 30, scope: !395)
!397 = !DILocation(line: 112, column: 5, scope: !395)
!398 = !DILocation(line: 0, scope: !383)
!399 = !DILocation(line: 113, column: 14, scope: !400, atomGroup: 7, atomRank: 2)
!400 = distinct !DILexicalBlock(scope: !310, file: !47, line: 113, column: 9)
!401 = !DILocation(line: 113, column: 14, scope: !400, atomGroup: 7, atomRank: 1)
!402 = !DILocation(line: 114, column: 9, scope: !403)
!403 = distinct !DILexicalBlock(scope: !400, file: !47, line: 113, column: 22)
!404 = !DILocation(line: 116, column: 12, scope: !310)
!405 = !DILocation(line: 116, column: 17, scope: !310, atomGroup: 9, atomRank: 3)
!406 = !DILocation(line: 116, column: 17, scope: !310, atomGroup: 9, atomRank: 2)
!407 = !DILocation(line: 115, column: 5, scope: !403)
!408 = !DILocation(line: 116, column: 5, scope: !310, atomGroup: 9, atomRank: 1)
!409 = !DISubprogram(name: "Snd_PlaySe", scope: !410, file: !410, line: 130, type: !411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!410 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!411 = !DISubroutineType(types: !412)
!412 = !{!40, !36, !40}
!413 = distinct !DISubprogram(name: "Ps_Side", scope: !47, file: !47, line: 119, type: !414, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !416, keyInstructions: true)
!414 = !DISubroutineType(types: !415)
!415 = !{!40}
!416 = !{!417}
!417 = !DILocalVariable(name: "pad", scope: !413, file: !47, line: 120, type: !318)
!418 = !DILocation(line: 0, scope: !413)
!419 = !DILocation(line: 122, column: 14, scope: !420)
!420 = distinct !DILexicalBlock(scope: !413, file: !47, line: 122, column: 9)
!421 = !DILocation(line: 122, column: 25, scope: !420)
!422 = !DILocation(line: 122, column: 25, scope: !420, atomGroup: 2, atomRank: 2)
!423 = !DILocation(line: 122, column: 25, scope: !420, atomGroup: 2, atomRank: 1)
!424 = !DILocation(line: 129, column: 1, scope: !413, atomGroup: 7, atomRank: 1)
!425 = distinct !DISubprogram(name: "Ps_Wrap", scope: !47, file: !47, line: 131, type: !426, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !428, keyInstructions: true)
!426 = !DISubroutineType(types: !427)
!427 = !{!40, !40, !40, !40}
!428 = !{!429, !430, !431}
!429 = !DILocalVariable(name: "v", arg: 1, scope: !425, file: !47, line: 131, type: !40)
!430 = !DILocalVariable(name: "lo", arg: 2, scope: !425, file: !47, line: 131, type: !40)
!431 = !DILocalVariable(name: "hi", arg: 3, scope: !425, file: !47, line: 131, type: !40)
!432 = !DILocation(line: 0, scope: !425)
!433 = !DILocation(line: 132, column: 14, scope: !425, atomGroup: 2, atomRank: 2)
!434 = !DILocation(line: 132, column: 12, scope: !425, atomGroup: 2, atomRank: 1)
!435 = !DILocation(line: 132, column: 5, scope: !425, atomGroup: 1, atomRank: 1)
!436 = distinct !DISubprogram(name: "Ps_PageSet", scope: !47, file: !47, line: 145, type: !437, scopeLine: 145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !439, keyInstructions: true)
!437 = !DISubroutineType(types: !438)
!438 = !{null}
!439 = !{!440, !441}
!440 = !DILocalVariable(name: "aspect", scope: !436, file: !47, line: 146, type: !42)
!441 = !DILocalVariable(name: "page", scope: !436, file: !47, line: 147, type: !42)
!442 = !DILocation(line: 146, column: 23, scope: !436)
!443 = !DILocation(line: 146, column: 18, scope: !436)
!444 = !DILocation(line: 146, column: 46, scope: !436, atomGroup: 1, atomRank: 2)
!445 = !DILocation(line: 0, scope: !436)
!446 = !DILocation(line: 149, column: 16, scope: !447, atomGroup: 3, atomRank: 2)
!447 = distinct !DILexicalBlock(scope: !436, file: !47, line: 149, column: 9)
!448 = !DILocation(line: 149, column: 16, scope: !447, atomGroup: 3, atomRank: 1)
!449 = !DILocation(line: 151, column: 38, scope: !450, atomGroup: 5, atomRank: 2)
!450 = distinct !DILexicalBlock(scope: !447, file: !47, line: 149, column: 25)
!451 = !DILocation(line: 152, column: 5, scope: !450)
!452 = !DILocation(line: 154, column: 31, scope: !453)
!453 = distinct !DILexicalBlock(scope: !447, file: !47, line: 152, column: 12)
!454 = !DILocation(line: 154, column: 40, scope: !453, atomGroup: 7, atomRank: 2)
!455 = !DILocation(line: 0, scope: !447)
!456 = !DILocation(line: 156, column: 28, scope: !436)
!457 = !DILocation(line: 156, column: 37, scope: !436, atomGroup: 8, atomRank: 2)
!458 = !DILocation(line: 156, column: 11, scope: !436, atomGroup: 8, atomRank: 1)
!459 = !DILocation(line: 157, column: 28, scope: !436)
!460 = !DILocation(line: 157, column: 37, scope: !436, atomGroup: 9, atomRank: 2)
!461 = !DILocation(line: 157, column: 11, scope: !436, atomGroup: 9, atomRank: 1)
!462 = !DILocation(line: 158, column: 1, scope: !436, atomGroup: 10, atomRank: 1)
!463 = !DISubprogram(name: "Port_PageAspectMilli", scope: !47, file: !47, line: 140, type: !464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!464 = !DISubroutineType(types: !465)
!465 = !{!41}
!466 = distinct !DISubprogram(name: "Ps_SetShift", scope: !47, file: !47, line: 163, type: !467, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !469, keyInstructions: true)
!467 = !DISubroutineType(types: !468)
!468 = !{null, !42}
!469 = !{!470}
!470 = !DILocalVariable(name: "x", arg: 1, scope: !466, file: !47, line: 163, type: !42)
!471 = !DILocation(line: 0, scope: !466)
!472 = !DILocation(line: 164, column: 14, scope: !466, atomGroup: 1, atomRank: 1)
!473 = !DILocation(line: 165, column: 1, scope: !466, atomGroup: 2, atomRank: 1)
!474 = distinct !DISubprogram(name: "Ps_X", scope: !47, file: !47, line: 167, type: !475, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !477, keyInstructions: true)
!475 = !DISubroutineType(types: !476)
!476 = !{!42, !42}
!477 = !{!478}
!478 = !DILocalVariable(name: "x", arg: 1, scope: !474, file: !47, line: 167, type: !42)
!479 = !DILocation(line: 0, scope: !474)
!480 = !DILocation(line: 168, column: 12, scope: !474)
!481 = !DILocation(line: 168, column: 25, scope: !474)
!482 = !DILocation(line: 168, column: 23, scope: !474)
!483 = !DILocation(line: 168, column: 37, scope: !474)
!484 = !DILocation(line: 168, column: 35, scope: !474)
!485 = !DILocation(line: 168, column: 43, scope: !474)
!486 = !DILocation(line: 168, column: 18, scope: !474, atomGroup: 1, atomRank: 2)
!487 = !DILocation(line: 168, column: 5, scope: !474, atomGroup: 1, atomRank: 1)
!488 = distinct !DISubprogram(name: "Ps_Left", scope: !47, file: !47, line: 173, type: !489, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!489 = !DISubroutineType(types: !490)
!490 = !{!42}
!491 = !DILocation(line: 174, column: 13, scope: !488)
!492 = !DILocation(line: 174, column: 19, scope: !488)
!493 = !DILocation(line: 174, column: 37, scope: !488)
!494 = !DILocation(line: 174, column: 35, scope: !488, atomGroup: 1, atomRank: 2)
!495 = !DILocation(line: 174, column: 5, scope: !488, atomGroup: 1, atomRank: 1)
!496 = distinct !DISubprogram(name: "Ps_Y", scope: !47, file: !47, line: 177, type: !475, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !497, keyInstructions: true)
!497 = !{!498}
!498 = !DILocalVariable(name: "y", arg: 1, scope: !496, file: !47, line: 177, type: !42)
!499 = !DILocation(line: 0, scope: !496)
!500 = !DILocation(line: 178, column: 12, scope: !496)
!501 = !DILocation(line: 178, column: 24, scope: !496)
!502 = !DILocation(line: 178, column: 22, scope: !496)
!503 = !DILocation(line: 178, column: 30, scope: !496)
!504 = !DILocation(line: 178, column: 18, scope: !496, atomGroup: 1, atomRank: 2)
!505 = !DILocation(line: 178, column: 5, scope: !496, atomGroup: 1, atomRank: 1)
!506 = distinct !DISubprogram(name: "Ps_Uv", scope: !47, file: !47, line: 182, type: !507, scopeLine: 182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !509, keyInstructions: true)
!507 = !DISubroutineType(types: !508)
!508 = !{!36, !42}
!509 = !{!510, !511}
!510 = !DILocalVariable(name: "t", arg: 1, scope: !506, file: !47, line: 182, type: !42)
!511 = !DILocalVariable(name: "v", scope: !506, file: !47, line: 183, type: !40)
!512 = !DILocation(line: 0, scope: !506)
!513 = !DILocation(line: 183, column: 21, scope: !506)
!514 = !DILocation(line: 183, column: 37, scope: !506, atomGroup: 1, atomRank: 3)
!515 = !DILocation(line: 183, column: 13, scope: !506, atomGroup: 1, atomRank: 2)
!516 = !DILocation(line: 185, column: 12, scope: !506, atomGroup: 3, atomRank: 1)
!517 = !DILocation(line: 185, column: 5, scope: !506, atomGroup: 5, atomRank: 1)
!518 = distinct !DISubprogram(name: "Ps_SpriteScreen", scope: !47, file: !47, line: 189, type: !519, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !521, keyInstructions: true)
!519 = !DISubroutineType(types: !520)
!520 = !{null, !40, !42, !42, !42, !42, !42, !42, !42, !42, !36, !40}
!521 = !{!522, !523, !524, !525, !526, !527, !528, !529, !530, !531, !532, !533}
!522 = !DILocalVariable(name: "id", arg: 1, scope: !518, file: !47, line: 189, type: !40)
!523 = !DILocalVariable(name: "x0", arg: 2, scope: !518, file: !47, line: 189, type: !42)
!524 = !DILocalVariable(name: "y0", arg: 3, scope: !518, file: !47, line: 189, type: !42)
!525 = !DILocalVariable(name: "x1", arg: 4, scope: !518, file: !47, line: 189, type: !42)
!526 = !DILocalVariable(name: "y1", arg: 5, scope: !518, file: !47, line: 189, type: !42)
!527 = !DILocalVariable(name: "u0", arg: 6, scope: !518, file: !47, line: 189, type: !42)
!528 = !DILocalVariable(name: "v0", arg: 7, scope: !518, file: !47, line: 189, type: !42)
!529 = !DILocalVariable(name: "u1", arg: 8, scope: !518, file: !47, line: 189, type: !42)
!530 = !DILocalVariable(name: "v1", arg: 9, scope: !518, file: !47, line: 189, type: !42)
!531 = !DILocalVariable(name: "tint", arg: 10, scope: !518, file: !47, line: 189, type: !36)
!532 = !DILocalVariable(name: "alpha", arg: 11, scope: !518, file: !47, line: 189, type: !40)
!533 = !DILocalVariable(name: "p", scope: !518, file: !47, line: 190, type: !121)
!534 = !DILocation(line: 0, scope: !518)
!535 = !DILocation(line: 192, column: 15, scope: !536, atomGroup: 1, atomRank: 2)
!536 = distinct !DILexicalBlock(scope: !518, file: !47, line: 192, column: 9)
!537 = !DILocation(line: 192, column: 20, scope: !536, atomGroup: 1, atomRank: 1)
!538 = !DILocation(line: 195, column: 15, scope: !539, atomGroup: 5, atomRank: 1)
!539 = distinct !DILexicalBlock(scope: !518, file: !47, line: 195, column: 9)
!540 = !DILocation(line: 198, column: 9, scope: !518, atomGroup: 7, atomRank: 3)
!541 = !DILocation(line: 198, column: 9, scope: !518, atomGroup: 7, atomRank: 2)
!542 = !DILocation(line: 199, column: 10, scope: !518, atomGroup: 8, atomRank: 1)
!543 = !DILocation(line: 200, column: 5, scope: !518)
!544 = !DILocation(line: 200, column: 10, scope: !518, atomGroup: 9, atomRank: 1)
!545 = !DILocation(line: 201, column: 7, scope: !518, atomGroup: 10, atomRank: 2)
!546 = !DILocation(line: 202, column: 10, scope: !518, atomGroup: 11, atomRank: 1)
!547 = !DILocation(line: 203, column: 5, scope: !518)
!548 = !DILocation(line: 203, column: 10, scope: !518, atomGroup: 12, atomRank: 1)
!549 = !DILocation(line: 204, column: 7, scope: !518, atomGroup: 13, atomRank: 2)
!550 = !DILocation(line: 205, column: 10, scope: !518, atomGroup: 14, atomRank: 1)
!551 = !DILocation(line: 206, column: 5, scope: !518)
!552 = !DILocation(line: 206, column: 10, scope: !518, atomGroup: 15, atomRank: 1)
!553 = !DILocation(line: 207, column: 7, scope: !518, atomGroup: 16, atomRank: 2)
!554 = !DILocation(line: 208, column: 10, scope: !518, atomGroup: 17, atomRank: 1)
!555 = !DILocation(line: 209, column: 5, scope: !518)
!556 = !DILocation(line: 209, column: 10, scope: !518, atomGroup: 18, atomRank: 1)
!557 = !DILocation(line: 210, column: 7, scope: !518, atomGroup: 19, atomRank: 2)
!558 = !DILocation(line: 211, column: 10, scope: !518, atomGroup: 20, atomRank: 1)
!559 = !DILocation(line: 212, column: 5, scope: !518)
!560 = !DILocation(line: 212, column: 10, scope: !518, atomGroup: 21, atomRank: 1)
!561 = !DILocation(line: 213, column: 7, scope: !518, atomGroup: 22, atomRank: 2)
!562 = !DILocation(line: 214, column: 10, scope: !518, atomGroup: 23, atomRank: 1)
!563 = !DILocation(line: 215, column: 5, scope: !518)
!564 = !DILocation(line: 215, column: 10, scope: !518, atomGroup: 24, atomRank: 1)
!565 = !DILocation(line: 216, column: 7, scope: !518, atomGroup: 25, atomRank: 2)
!566 = !DILocation(line: 217, column: 23, scope: !518)
!567 = !DILocation(line: 217, column: 49, scope: !518)
!568 = !DILocation(line: 217, column: 35, scope: !518, atomGroup: 26, atomRank: 2)
!569 = !DILocation(line: 217, column: 10, scope: !518, atomGroup: 26, atomRank: 1)
!570 = !DILocation(line: 218, column: 5, scope: !518)
!571 = !DILocation(line: 218, column: 10, scope: !518, atomGroup: 27, atomRank: 1)
!572 = !DILocation(line: 219, column: 7, scope: !518, atomGroup: 28, atomRank: 2)
!573 = !DILocation(line: 222, column: 111, scope: !518)
!574 = !DILocation(line: 222, column: 102, scope: !518)
!575 = !DILocation(line: 222, column: 121, scope: !518)
!576 = !DILocation(line: 222, column: 99, scope: !518, atomGroup: 29, atomRank: 2)
!577 = !DILocation(line: 222, column: 10, scope: !518, atomGroup: 29, atomRank: 1)
!578 = !DILocation(line: 223, column: 5, scope: !518)
!579 = !DILocation(line: 223, column: 10, scope: !518, atomGroup: 30, atomRank: 1)
!580 = !DILocation(line: 224, column: 7, scope: !518, atomGroup: 31, atomRank: 2)
!581 = !DILocation(line: 0, scope: !506, inlinedAt: !582)
!582 = distinct !DILocation(line: 225, column: 17, scope: !518)
!583 = !DILocation(line: 183, column: 21, scope: !506, inlinedAt: !582)
!584 = !DILocation(line: 183, column: 37, scope: !506, inlinedAt: !582, atomGroup: 1, atomRank: 3)
!585 = !DILocation(line: 183, column: 13, scope: !506, inlinedAt: !582, atomGroup: 1, atomRank: 2)
!586 = !DILocation(line: 185, column: 12, scope: !506, inlinedAt: !582, atomGroup: 3, atomRank: 1)
!587 = !DILocation(line: 0, scope: !506, inlinedAt: !588)
!588 = distinct !DILocation(line: 225, column: 35, scope: !518)
!589 = !DILocation(line: 183, column: 21, scope: !506, inlinedAt: !588)
!590 = !DILocation(line: 183, column: 37, scope: !506, inlinedAt: !588, atomGroup: 1, atomRank: 3)
!591 = !DILocation(line: 183, column: 13, scope: !506, inlinedAt: !588, atomGroup: 1, atomRank: 2)
!592 = !DILocation(line: 185, column: 12, scope: !506, inlinedAt: !588, atomGroup: 3, atomRank: 1)
!593 = !DILocation(line: 225, column: 45, scope: !518)
!594 = !DILocation(line: 225, column: 27, scope: !518, atomGroup: 32, atomRank: 2)
!595 = !DILocation(line: 225, column: 10, scope: !518, atomGroup: 32, atomRank: 1)
!596 = !DILocation(line: 226, column: 27, scope: !518)
!597 = !DILocation(line: 226, column: 18, scope: !518)
!598 = !DILocation(line: 226, column: 44, scope: !518)
!599 = !DILocation(line: 226, column: 12, scope: !518)
!600 = !DILocation(line: 226, column: 72, scope: !518)
!601 = !DILocation(line: 226, column: 63, scope: !518)
!602 = !DILocation(line: 226, column: 89, scope: !518)
!603 = !DILocation(line: 226, column: 57, scope: !518)
!604 = !DILocation(line: 226, column: 99, scope: !518)
!605 = !DILocation(line: 226, column: 54, scope: !518, atomGroup: 33, atomRank: 2)
!606 = !DILocation(line: 226, column: 5, scope: !518)
!607 = !DILocation(line: 226, column: 10, scope: !518, atomGroup: 33, atomRank: 1)
!608 = !DILocation(line: 227, column: 7, scope: !518, atomGroup: 34, atomRank: 2)
!609 = !DILocation(line: 0, scope: !506, inlinedAt: !610)
!610 = distinct !DILocation(line: 228, column: 17, scope: !518)
!611 = !DILocation(line: 183, column: 21, scope: !506, inlinedAt: !610)
!612 = !DILocation(line: 183, column: 37, scope: !506, inlinedAt: !610, atomGroup: 1, atomRank: 3)
!613 = !DILocation(line: 183, column: 13, scope: !506, inlinedAt: !610, atomGroup: 1, atomRank: 2)
!614 = !DILocation(line: 185, column: 12, scope: !506, inlinedAt: !610, atomGroup: 3, atomRank: 1)
!615 = !DILocation(line: 0, scope: !506, inlinedAt: !616)
!616 = distinct !DILocation(line: 228, column: 35, scope: !518)
!617 = !DILocation(line: 183, column: 21, scope: !506, inlinedAt: !616)
!618 = !DILocation(line: 183, column: 37, scope: !506, inlinedAt: !616, atomGroup: 1, atomRank: 3)
!619 = !DILocation(line: 183, column: 13, scope: !506, inlinedAt: !616, atomGroup: 1, atomRank: 2)
!620 = !DILocation(line: 185, column: 12, scope: !506, inlinedAt: !616, atomGroup: 3, atomRank: 1)
!621 = !DILocation(line: 228, column: 45, scope: !518)
!622 = !DILocation(line: 228, column: 27, scope: !518, atomGroup: 35, atomRank: 2)
!623 = !DILocation(line: 228, column: 10, scope: !518, atomGroup: 35, atomRank: 1)
!624 = !DILocation(line: 229, column: 27, scope: !518)
!625 = !DILocation(line: 229, column: 18, scope: !518)
!626 = !DILocation(line: 229, column: 44, scope: !518)
!627 = !DILocation(line: 229, column: 12, scope: !518)
!628 = !DILocation(line: 229, column: 72, scope: !518)
!629 = !DILocation(line: 229, column: 63, scope: !518)
!630 = !DILocation(line: 229, column: 89, scope: !518)
!631 = !DILocation(line: 229, column: 57, scope: !518)
!632 = !DILocation(line: 229, column: 99, scope: !518)
!633 = !DILocation(line: 229, column: 54, scope: !518, atomGroup: 36, atomRank: 2)
!634 = !DILocation(line: 229, column: 5, scope: !518)
!635 = !DILocation(line: 229, column: 10, scope: !518, atomGroup: 36, atomRank: 1)
!636 = !DILocation(line: 230, column: 7, scope: !518, atomGroup: 37, atomRank: 2)
!637 = !DILocation(line: 231, column: 19, scope: !518)
!638 = !DILocation(line: 231, column: 5, scope: !518)
!639 = !DILocation(line: 232, column: 1, scope: !518)
!640 = !DILocation(line: 232, column: 1, scope: !518, atomGroup: 38, atomRank: 1)
!641 = distinct !DISubprogram(name: "Ps_Sprite", scope: !47, file: !47, line: 235, type: !519, scopeLine: 235, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !642, keyInstructions: true)
!642 = !{!643, !644, !645, !646, !647, !648, !649, !650, !651, !652, !653, !654, !656, !657, !658, !659, !660, !661, !662, !663, !664, !665}
!643 = !DILocalVariable(name: "id", arg: 1, scope: !641, file: !47, line: 235, type: !40)
!644 = !DILocalVariable(name: "x0", arg: 2, scope: !641, file: !47, line: 235, type: !42)
!645 = !DILocalVariable(name: "y0", arg: 3, scope: !641, file: !47, line: 235, type: !42)
!646 = !DILocalVariable(name: "x1", arg: 4, scope: !641, file: !47, line: 235, type: !42)
!647 = !DILocalVariable(name: "y1", arg: 5, scope: !641, file: !47, line: 235, type: !42)
!648 = !DILocalVariable(name: "u0", arg: 6, scope: !641, file: !47, line: 235, type: !42)
!649 = !DILocalVariable(name: "v0", arg: 7, scope: !641, file: !47, line: 235, type: !42)
!650 = !DILocalVariable(name: "u1", arg: 8, scope: !641, file: !47, line: 235, type: !42)
!651 = !DILocalVariable(name: "v1", arg: 9, scope: !641, file: !47, line: 235, type: !42)
!652 = !DILocalVariable(name: "tint", arg: 10, scope: !641, file: !47, line: 235, type: !36)
!653 = !DILocalVariable(name: "alpha", arg: 11, scope: !641, file: !47, line: 235, type: !40)
!654 = !DILocalVariable(name: "__r2l1", scope: !655, file: !47, line: 236, type: !40)
!655 = distinct !DILexicalBlock(scope: !641, file: !47, line: 236, column: 6)
!656 = !DILocalVariable(name: "__r2l2", scope: !655, file: !47, line: 236, type: !36)
!657 = !DILocalVariable(name: "__r2l3", scope: !655, file: !47, line: 236, type: !42)
!658 = !DILocalVariable(name: "__r2l4", scope: !655, file: !47, line: 236, type: !42)
!659 = !DILocalVariable(name: "__r2l5", scope: !655, file: !47, line: 236, type: !42)
!660 = !DILocalVariable(name: "__r2l6", scope: !655, file: !47, line: 236, type: !42)
!661 = !DILocalVariable(name: "__r2l7", scope: !655, file: !47, line: 236, type: !42)
!662 = !DILocalVariable(name: "__r2l8", scope: !655, file: !47, line: 236, type: !42)
!663 = !DILocalVariable(name: "__r2l9", scope: !655, file: !47, line: 236, type: !42)
!664 = !DILocalVariable(name: "__r2l10", scope: !655, file: !47, line: 236, type: !42)
!665 = !DILocalVariable(name: "__r2l11", scope: !655, file: !47, line: 236, type: !40)
!666 = !DILocation(line: 0, scope: !641)
!667 = !DILocation(line: 0, scope: !655)
!668 = !DILocation(line: 0, scope: !496, inlinedAt: !669)
!669 = distinct !DILocation(line: 236, column: 197, scope: !655)
!670 = !DILocation(line: 178, column: 12, scope: !496, inlinedAt: !669)
!671 = !DILocation(line: 178, column: 24, scope: !496, inlinedAt: !669)
!672 = !DILocation(line: 178, column: 22, scope: !496, inlinedAt: !669)
!673 = !DILocation(line: 178, column: 30, scope: !496, inlinedAt: !669)
!674 = !DILocation(line: 178, column: 18, scope: !496, inlinedAt: !669, atomGroup: 1, atomRank: 2)
!675 = !DILocation(line: 0, scope: !474, inlinedAt: !676)
!676 = distinct !DILocation(line: 236, column: 230, scope: !655)
!677 = !DILocation(line: 168, column: 12, scope: !474, inlinedAt: !676)
!678 = !DILocation(line: 168, column: 25, scope: !474, inlinedAt: !676)
!679 = !DILocation(line: 168, column: 23, scope: !474, inlinedAt: !676)
!680 = !DILocation(line: 168, column: 37, scope: !474, inlinedAt: !676)
!681 = !DILocation(line: 168, column: 35, scope: !474, inlinedAt: !676)
!682 = !DILocation(line: 168, column: 43, scope: !474, inlinedAt: !676)
!683 = !DILocation(line: 168, column: 18, scope: !474, inlinedAt: !676, atomGroup: 1, atomRank: 2)
!684 = !DILocation(line: 0, scope: !496, inlinedAt: !685)
!685 = distinct !DILocation(line: 236, column: 263, scope: !655)
!686 = !DILocation(line: 178, column: 22, scope: !496, inlinedAt: !685)
!687 = !DILocation(line: 178, column: 30, scope: !496, inlinedAt: !685)
!688 = !DILocation(line: 178, column: 18, scope: !496, inlinedAt: !685, atomGroup: 1, atomRank: 2)
!689 = !DILocation(line: 0, scope: !474, inlinedAt: !690)
!690 = distinct !DILocation(line: 236, column: 297, scope: !655)
!691 = !DILocation(line: 168, column: 23, scope: !474, inlinedAt: !690)
!692 = !DILocation(line: 168, column: 35, scope: !474, inlinedAt: !690)
!693 = !DILocation(line: 168, column: 43, scope: !474, inlinedAt: !690)
!694 = !DILocation(line: 168, column: 18, scope: !474, inlinedAt: !690, atomGroup: 1, atomRank: 2)
!695 = !DILocation(line: 236, column: 336, scope: !655)
!696 = !DILocation(line: 237, column: 1, scope: !641, atomGroup: 12, atomRank: 1)
!697 = distinct !DISubprogram(name: "Ps_PicW", scope: !47, file: !47, line: 240, type: !698, scopeLine: 240, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !700, keyInstructions: true)
!698 = !DISubroutineType(types: !699)
!699 = !{!42, !40}
!700 = !{!701}
!701 = !DILocalVariable(name: "id", arg: 1, scope: !697, file: !47, line: 240, type: !40)
!702 = !DILocation(line: 0, scope: !697)
!703 = !DILocation(line: 241, column: 17, scope: !697)
!704 = !DILocation(line: 241, column: 17, scope: !697, atomGroup: 1, atomRank: 3)
!705 = !DILocation(line: 241, column: 12, scope: !697, atomGroup: 1, atomRank: 2)
!706 = !DILocation(line: 241, column: 5, scope: !697, atomGroup: 1, atomRank: 1)
!707 = distinct !DISubprogram(name: "Ps_PicH", scope: !47, file: !47, line: 244, type: !698, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !708, keyInstructions: true)
!708 = !{!709}
!709 = !DILocalVariable(name: "id", arg: 1, scope: !707, file: !47, line: 244, type: !40)
!710 = !DILocation(line: 0, scope: !707)
!711 = !DILocation(line: 245, column: 17, scope: !707)
!712 = !DILocation(line: 245, column: 17, scope: !707, atomGroup: 1, atomRank: 3)
!713 = !DILocation(line: 245, column: 12, scope: !707, atomGroup: 1, atomRank: 2)
!714 = !DILocation(line: 245, column: 5, scope: !707, atomGroup: 1, atomRank: 1)
!715 = distinct !DISubprogram(name: "Ps_Stand", scope: !47, file: !47, line: 250, type: !716, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !718, keyInstructions: true)
!716 = !DISubroutineType(types: !717)
!717 = !{null, !40, !42, !42, !42, !40}
!718 = !{!719, !720, !721, !722, !723, !724}
!719 = !DILocalVariable(name: "id", arg: 1, scope: !715, file: !47, line: 250, type: !40)
!720 = !DILocalVariable(name: "cx", arg: 2, scope: !715, file: !47, line: 250, type: !42)
!721 = !DILocalVariable(name: "feet", arg: 3, scope: !715, file: !47, line: 250, type: !42)
!722 = !DILocalVariable(name: "height", arg: 4, scope: !715, file: !47, line: 250, type: !42)
!723 = !DILocalVariable(name: "alpha", arg: 5, scope: !715, file: !47, line: 250, type: !40)
!724 = !DILocalVariable(name: "w", scope: !715, file: !47, line: 251, type: !42)
!725 = !DILocation(line: 0, scope: !715)
!726 = !DILocation(line: 0, scope: !697, inlinedAt: !727)
!727 = distinct !DILocation(line: 251, column: 22, scope: !715)
!728 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !727)
!729 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !727, atomGroup: 1, atomRank: 3)
!730 = !DILocation(line: 241, column: 12, scope: !697, inlinedAt: !727, atomGroup: 1, atomRank: 2)
!731 = !DILocation(line: 251, column: 20, scope: !715)
!732 = !DILocation(line: 0, scope: !707, inlinedAt: !733)
!733 = distinct !DILocation(line: 251, column: 36, scope: !715)
!734 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !733)
!735 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !733, atomGroup: 1, atomRank: 3)
!736 = !DILocation(line: 245, column: 12, scope: !707, inlinedAt: !733, atomGroup: 1, atomRank: 2)
!737 = !DILocation(line: 251, column: 34, scope: !715)
!738 = !DILocation(line: 251, column: 48, scope: !715, atomGroup: 1, atomRank: 2)
!739 = !DILocation(line: 253, column: 26, scope: !715)
!740 = !DILocation(line: 253, column: 22, scope: !715)
!741 = !DILocation(line: 253, column: 48, scope: !715)
!742 = !DILocation(line: 253, column: 61, scope: !715)
!743 = !DILocation(line: 253, column: 5, scope: !715)
!744 = !DILocation(line: 254, column: 1, scope: !715, atomGroup: 2, atomRank: 1)
!745 = distinct !DISubprogram(name: "Ps_Icon", scope: !47, file: !47, line: 257, type: !716, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !746, keyInstructions: true)
!746 = !{!747, !748, !749, !750, !751}
!747 = !DILocalVariable(name: "id", arg: 1, scope: !745, file: !47, line: 257, type: !40)
!748 = !DILocalVariable(name: "cx", arg: 2, scope: !745, file: !47, line: 257, type: !42)
!749 = !DILocalVariable(name: "cy", arg: 3, scope: !745, file: !47, line: 257, type: !42)
!750 = !DILocalVariable(name: "height", arg: 4, scope: !745, file: !47, line: 257, type: !42)
!751 = !DILocalVariable(name: "alpha", arg: 5, scope: !745, file: !47, line: 257, type: !40)
!752 = !DILocation(line: 0, scope: !745)
!753 = !DILocation(line: 258, column: 34, scope: !745)
!754 = !DILocation(line: 258, column: 25, scope: !745)
!755 = !DILocation(line: 0, scope: !715, inlinedAt: !756)
!756 = distinct !DILocation(line: 258, column: 5, scope: !745)
!757 = !DILocation(line: 0, scope: !697, inlinedAt: !758)
!758 = distinct !DILocation(line: 251, column: 22, scope: !715, inlinedAt: !756)
!759 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !758)
!760 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !758, atomGroup: 1, atomRank: 3)
!761 = !DILocation(line: 241, column: 12, scope: !697, inlinedAt: !758, atomGroup: 1, atomRank: 2)
!762 = !DILocation(line: 251, column: 20, scope: !715, inlinedAt: !756)
!763 = !DILocation(line: 0, scope: !707, inlinedAt: !764)
!764 = distinct !DILocation(line: 251, column: 36, scope: !715, inlinedAt: !756)
!765 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !764)
!766 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !764, atomGroup: 1, atomRank: 3)
!767 = !DILocation(line: 245, column: 12, scope: !707, inlinedAt: !764, atomGroup: 1, atomRank: 2)
!768 = !DILocation(line: 251, column: 34, scope: !715, inlinedAt: !756)
!769 = !DILocation(line: 251, column: 48, scope: !715, inlinedAt: !756, atomGroup: 1, atomRank: 2)
!770 = !DILocation(line: 253, column: 26, scope: !715, inlinedAt: !756)
!771 = !DILocation(line: 253, column: 22, scope: !715, inlinedAt: !756)
!772 = !DILocation(line: 253, column: 48, scope: !715, inlinedAt: !756)
!773 = !DILocation(line: 253, column: 61, scope: !715, inlinedAt: !756)
!774 = !DILocation(line: 253, column: 5, scope: !715, inlinedAt: !756)
!775 = !DILocation(line: 259, column: 1, scope: !745, atomGroup: 1, atomRank: 1)
!776 = distinct !DISubprogram(name: "Ps_Pill", scope: !47, file: !47, line: 263, type: !777, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !779, keyInstructions: true)
!777 = !DISubroutineType(types: !778)
!778 = !{null, !40, !42, !42, !42, !42, !40}
!779 = !{!780, !781, !782, !783, !784, !785, !786, !787, !788, !789, !790}
!780 = !DILocalVariable(name: "id", arg: 1, scope: !776, file: !47, line: 263, type: !40)
!781 = !DILocalVariable(name: "x0", arg: 2, scope: !776, file: !47, line: 263, type: !42)
!782 = !DILocalVariable(name: "y0", arg: 3, scope: !776, file: !47, line: 263, type: !42)
!783 = !DILocalVariable(name: "x1", arg: 4, scope: !776, file: !47, line: 263, type: !42)
!784 = !DILocalVariable(name: "y1", arg: 5, scope: !776, file: !47, line: 263, type: !42)
!785 = !DILocalVariable(name: "alpha", arg: 6, scope: !776, file: !47, line: 263, type: !40)
!786 = !DILocalVariable(name: "w", scope: !776, file: !47, line: 264, type: !42)
!787 = !DILocalVariable(name: "h", scope: !776, file: !47, line: 265, type: !42)
!788 = !DILocalVariable(name: "c", scope: !776, file: !47, line: 266, type: !42)
!789 = !DILocalVariable(name: "cap", scope: !776, file: !47, line: 267, type: !42)
!790 = !DILocalVariable(name: "cu", scope: !776, file: !47, line: 268, type: !42)
!791 = !DILocation(line: 0, scope: !776)
!792 = !DILocation(line: 0, scope: !697, inlinedAt: !793)
!793 = distinct !DILocation(line: 264, column: 13, scope: !776)
!794 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !793)
!795 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !793, atomGroup: 1, atomRank: 3)
!796 = !DILocation(line: 241, column: 12, scope: !697, inlinedAt: !793, atomGroup: 1, atomRank: 2)
!797 = !DILocation(line: 0, scope: !707, inlinedAt: !798)
!798 = distinct !DILocation(line: 265, column: 13, scope: !776)
!799 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !798)
!800 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !798, atomGroup: 1, atomRank: 3)
!801 = !DILocation(line: 245, column: 12, scope: !707, inlinedAt: !798, atomGroup: 1, atomRank: 2)
!802 = !DILocation(line: 266, column: 18, scope: !776)
!803 = !DILocation(line: 266, column: 18, scope: !776, atomGroup: 3, atomRank: 3)
!804 = !DILocation(line: 266, column: 13, scope: !776, atomGroup: 3, atomRank: 2)
!805 = !DILocation(line: 267, column: 23, scope: !776)
!806 = !DILocation(line: 267, column: 17, scope: !776)
!807 = !DILocation(line: 267, column: 29, scope: !776)
!808 = !DILocation(line: 267, column: 33, scope: !776, atomGroup: 4, atomRank: 2)
!809 = !DILocation(line: 270, column: 13, scope: !810)
!810 = distinct !DILexicalBlock(scope: !776, file: !47, line: 270, column: 9)
!811 = !DILocation(line: 270, column: 34, scope: !810)
!812 = !DILocation(line: 270, column: 29, scope: !810, atomGroup: 6, atomRank: 2)
!813 = !DILocation(line: 270, column: 29, scope: !810, atomGroup: 6, atomRank: 1)
!814 = !DILocation(line: 268, column: 16, scope: !776, atomGroup: 5, atomRank: 2)
!815 = !DILocation(line: 273, column: 30, scope: !776)
!816 = !DILocation(line: 273, column: 5, scope: !776)
!817 = !DILocation(line: 274, column: 36, scope: !776)
!818 = !DILocation(line: 274, column: 73, scope: !776)
!819 = !DILocation(line: 274, column: 5, scope: !776)
!820 = !DILocation(line: 275, column: 5, scope: !776)
!821 = !DILocation(line: 276, column: 1, scope: !776, atomGroup: 8, atomRank: 1)
!822 = distinct !DISubprogram(name: "Ps_Panel", scope: !47, file: !47, line: 281, type: !777, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !823, keyInstructions: true)
!823 = !{!824, !825, !826, !827, !828, !829, !830, !831, !832, !833, !834, !835, !837, !838, !839, !840, !841}
!824 = !DILocalVariable(name: "id", arg: 1, scope: !822, file: !47, line: 281, type: !40)
!825 = !DILocalVariable(name: "x0", arg: 2, scope: !822, file: !47, line: 281, type: !42)
!826 = !DILocalVariable(name: "y0", arg: 3, scope: !822, file: !47, line: 281, type: !42)
!827 = !DILocalVariable(name: "x1", arg: 4, scope: !822, file: !47, line: 281, type: !42)
!828 = !DILocalVariable(name: "y1", arg: 5, scope: !822, file: !47, line: 281, type: !42)
!829 = !DILocalVariable(name: "alpha", arg: 6, scope: !822, file: !47, line: 281, type: !40)
!830 = !DILocalVariable(name: "w", scope: !822, file: !47, line: 282, type: !42)
!831 = !DILocalVariable(name: "h", scope: !822, file: !47, line: 283, type: !42)
!832 = !DILocalVariable(name: "c", scope: !822, file: !47, line: 284, type: !42)
!833 = !DILocalVariable(name: "cy", scope: !822, file: !47, line: 285, type: !42)
!834 = !DILocalVariable(name: "cx", scope: !822, file: !47, line: 286, type: !42)
!835 = !DILocalVariable(name: "us", scope: !822, file: !47, line: 287, type: !836)
!836 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 128, elements: !334)
!837 = !DILocalVariable(name: "vs", scope: !822, file: !47, line: 288, type: !836)
!838 = !DILocalVariable(name: "xs", scope: !822, file: !47, line: 289, type: !836)
!839 = !DILocalVariable(name: "ys", scope: !822, file: !47, line: 290, type: !836)
!840 = !DILocalVariable(name: "i", scope: !822, file: !47, line: 291, type: !40)
!841 = !DILocalVariable(name: "j", scope: !822, file: !47, line: 292, type: !40)
!842 = !DILocation(line: 0, scope: !822)
!843 = !DILocation(line: 0, scope: !697, inlinedAt: !844)
!844 = distinct !DILocation(line: 282, column: 13, scope: !822)
!845 = !DILocation(line: 0, scope: !707, inlinedAt: !846)
!846 = distinct !DILocation(line: 283, column: 13, scope: !822)
!847 = distinct !DIAssignID()
!848 = distinct !DIAssignID()
!849 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !844)
!850 = !DILocation(line: 284, column: 18, scope: !822)
!851 = !DILocation(line: 284, column: 18, scope: !822, atomGroup: 3, atomRank: 3)
!852 = !DILocation(line: 284, column: 13, scope: !822, atomGroup: 3, atomRank: 2)
!853 = !DILocation(line: 285, column: 16, scope: !822, atomGroup: 4, atomRank: 2)
!854 = !DILocation(line: 294, column: 18, scope: !855)
!855 = distinct !DILexicalBlock(scope: !822, file: !47, line: 294, column: 9)
!856 = !DILocation(line: 294, column: 24, scope: !855)
!857 = !DILocation(line: 294, column: 12, scope: !855, atomGroup: 5, atomRank: 2)
!858 = !DILocation(line: 294, column: 12, scope: !855, atomGroup: 5, atomRank: 1)
!859 = !DILocation(line: 312, column: 16, scope: !822, atomGroup: 22, atomRank: 2)
!860 = !DILocation(line: 311, column: 16, scope: !822, atomGroup: 21, atomRank: 2)
!861 = !DILocation(line: 297, column: 13, scope: !822, atomGroup: 7, atomRank: 2)
!862 = !DILocation(line: 308, column: 16, scope: !822, atomGroup: 18, atomRank: 2)
!863 = !DILocation(line: 307, column: 16, scope: !822, atomGroup: 17, atomRank: 2)
!864 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !846)
!865 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !846, atomGroup: 1, atomRank: 3)
!866 = !DILocation(line: 245, column: 12, scope: !707, inlinedAt: !846, atomGroup: 1, atomRank: 2)
!867 = !DILocation(line: 303, column: 15, scope: !822, atomGroup: 13, atomRank: 2)
!868 = !DILocation(line: 304, column: 27, scope: !822, atomGroup: 14, atomRank: 2)
!869 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !844, atomGroup: 1, atomRank: 3)
!870 = !DILocation(line: 241, column: 12, scope: !697, inlinedAt: !844, atomGroup: 1, atomRank: 2)
!871 = !DILocation(line: 299, column: 15, scope: !822, atomGroup: 9, atomRank: 2)
!872 = !DILocation(line: 300, column: 27, scope: !822, atomGroup: 10, atomRank: 2)
!873 = !DILocation(line: 316, column: 13, scope: !874)
!874 = distinct !DILexicalBlock(scope: !875, file: !47, line: 315, column: 33)
!875 = distinct !DILexicalBlock(scope: !876, file: !47, line: 315, column: 9)
!876 = distinct !DILexicalBlock(scope: !877, file: !47, line: 314, column: 29)
!877 = distinct !DILexicalBlock(scope: !822, file: !47, line: 314, column: 5)
!878 = !DILocation(line: 319, column: 1, scope: !822, atomGroup: 34, atomRank: 1)
!879 = distinct !DISubprogram(name: "Ps_Quad", scope: !47, file: !47, line: 322, type: !105, scopeLine: 322, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !880, keyInstructions: true)
!880 = !{!881, !882, !883, !884, !885, !886, !887, !888, !889, !890, !891, !892, !893, !895, !896, !897, !898, !899, !900, !901, !902, !903, !904, !905}
!881 = !DILocalVariable(name: "x0", arg: 1, scope: !879, file: !47, line: 322, type: !42)
!882 = !DILocalVariable(name: "y0", arg: 2, scope: !879, file: !47, line: 322, type: !42)
!883 = !DILocalVariable(name: "x1", arg: 3, scope: !879, file: !47, line: 322, type: !42)
!884 = !DILocalVariable(name: "y1", arg: 4, scope: !879, file: !47, line: 322, type: !42)
!885 = !DILocalVariable(name: "x2", arg: 5, scope: !879, file: !47, line: 322, type: !42)
!886 = !DILocalVariable(name: "y2", arg: 6, scope: !879, file: !47, line: 322, type: !42)
!887 = !DILocalVariable(name: "x3", arg: 7, scope: !879, file: !47, line: 322, type: !42)
!888 = !DILocalVariable(name: "y3", arg: 8, scope: !879, file: !47, line: 322, type: !42)
!889 = !DILocalVariable(name: "c0", arg: 9, scope: !879, file: !47, line: 322, type: !36)
!890 = !DILocalVariable(name: "c1", arg: 10, scope: !879, file: !47, line: 322, type: !36)
!891 = !DILocalVariable(name: "c2", arg: 11, scope: !879, file: !47, line: 322, type: !36)
!892 = !DILocalVariable(name: "c3", arg: 12, scope: !879, file: !47, line: 322, type: !36)
!893 = !DILocalVariable(name: "__r2l12", scope: !894, file: !47, line: 323, type: !36)
!894 = distinct !DILexicalBlock(scope: !879, file: !47, line: 323, column: 6)
!895 = !DILocalVariable(name: "__r2l13", scope: !894, file: !47, line: 323, type: !36)
!896 = !DILocalVariable(name: "__r2l14", scope: !894, file: !47, line: 323, type: !36)
!897 = !DILocalVariable(name: "__r2l15", scope: !894, file: !47, line: 323, type: !36)
!898 = !DILocalVariable(name: "__r2l16", scope: !894, file: !47, line: 323, type: !42)
!899 = !DILocalVariable(name: "__r2l17", scope: !894, file: !47, line: 323, type: !42)
!900 = !DILocalVariable(name: "__r2l18", scope: !894, file: !47, line: 323, type: !42)
!901 = !DILocalVariable(name: "__r2l19", scope: !894, file: !47, line: 323, type: !42)
!902 = !DILocalVariable(name: "__r2l20", scope: !894, file: !47, line: 323, type: !42)
!903 = !DILocalVariable(name: "__r2l21", scope: !894, file: !47, line: 323, type: !42)
!904 = !DILocalVariable(name: "__r2l22", scope: !894, file: !47, line: 323, type: !42)
!905 = !DILocalVariable(name: "__r2l23", scope: !894, file: !47, line: 323, type: !42)
!906 = !DILocation(line: 0, scope: !879)
!907 = !DILocation(line: 0, scope: !894)
!908 = !DILocation(line: 0, scope: !496, inlinedAt: !909)
!909 = distinct !DILocation(line: 323, column: 143, scope: !894)
!910 = !DILocation(line: 178, column: 12, scope: !496, inlinedAt: !909)
!911 = !DILocation(line: 178, column: 24, scope: !496, inlinedAt: !909)
!912 = !DILocation(line: 178, column: 22, scope: !496, inlinedAt: !909)
!913 = !DILocation(line: 178, column: 30, scope: !496, inlinedAt: !909)
!914 = !DILocation(line: 178, column: 18, scope: !496, inlinedAt: !909, atomGroup: 1, atomRank: 2)
!915 = !DILocation(line: 0, scope: !474, inlinedAt: !916)
!916 = distinct !DILocation(line: 323, column: 177, scope: !894)
!917 = !DILocation(line: 168, column: 12, scope: !474, inlinedAt: !916)
!918 = !DILocation(line: 168, column: 25, scope: !474, inlinedAt: !916)
!919 = !DILocation(line: 168, column: 23, scope: !474, inlinedAt: !916)
!920 = !DILocation(line: 168, column: 37, scope: !474, inlinedAt: !916)
!921 = !DILocation(line: 168, column: 35, scope: !474, inlinedAt: !916)
!922 = !DILocation(line: 168, column: 43, scope: !474, inlinedAt: !916)
!923 = !DILocation(line: 168, column: 18, scope: !474, inlinedAt: !916, atomGroup: 1, atomRank: 2)
!924 = !DILocation(line: 0, scope: !496, inlinedAt: !925)
!925 = distinct !DILocation(line: 323, column: 211, scope: !894)
!926 = !DILocation(line: 178, column: 22, scope: !496, inlinedAt: !925)
!927 = !DILocation(line: 178, column: 30, scope: !496, inlinedAt: !925)
!928 = !DILocation(line: 178, column: 18, scope: !496, inlinedAt: !925, atomGroup: 1, atomRank: 2)
!929 = !DILocation(line: 0, scope: !474, inlinedAt: !930)
!930 = distinct !DILocation(line: 323, column: 245, scope: !894)
!931 = !DILocation(line: 168, column: 23, scope: !474, inlinedAt: !930)
!932 = !DILocation(line: 168, column: 35, scope: !474, inlinedAt: !930)
!933 = !DILocation(line: 168, column: 43, scope: !474, inlinedAt: !930)
!934 = !DILocation(line: 168, column: 18, scope: !474, inlinedAt: !930, atomGroup: 1, atomRank: 2)
!935 = !DILocation(line: 0, scope: !496, inlinedAt: !936)
!936 = distinct !DILocation(line: 323, column: 279, scope: !894)
!937 = !DILocation(line: 178, column: 22, scope: !496, inlinedAt: !936)
!938 = !DILocation(line: 178, column: 30, scope: !496, inlinedAt: !936)
!939 = !DILocation(line: 178, column: 18, scope: !496, inlinedAt: !936, atomGroup: 1, atomRank: 2)
!940 = !DILocation(line: 0, scope: !474, inlinedAt: !941)
!941 = distinct !DILocation(line: 323, column: 313, scope: !894)
!942 = !DILocation(line: 168, column: 23, scope: !474, inlinedAt: !941)
!943 = !DILocation(line: 168, column: 35, scope: !474, inlinedAt: !941)
!944 = !DILocation(line: 168, column: 43, scope: !474, inlinedAt: !941)
!945 = !DILocation(line: 168, column: 18, scope: !474, inlinedAt: !941, atomGroup: 1, atomRank: 2)
!946 = !DILocation(line: 0, scope: !496, inlinedAt: !947)
!947 = distinct !DILocation(line: 323, column: 347, scope: !894)
!948 = !DILocation(line: 178, column: 22, scope: !496, inlinedAt: !947)
!949 = !DILocation(line: 178, column: 30, scope: !496, inlinedAt: !947)
!950 = !DILocation(line: 178, column: 18, scope: !496, inlinedAt: !947, atomGroup: 1, atomRank: 2)
!951 = !DILocation(line: 0, scope: !474, inlinedAt: !952)
!952 = distinct !DILocation(line: 323, column: 381, scope: !894)
!953 = !DILocation(line: 168, column: 23, scope: !474, inlinedAt: !952)
!954 = !DILocation(line: 168, column: 35, scope: !474, inlinedAt: !952)
!955 = !DILocation(line: 168, column: 43, scope: !474, inlinedAt: !952)
!956 = !DILocation(line: 168, column: 18, scope: !474, inlinedAt: !952, atomGroup: 1, atomRank: 2)
!957 = !DILocation(line: 323, column: 392, scope: !894)
!958 = !DILocation(line: 324, column: 1, scope: !879, atomGroup: 13, atomRank: 1)
!959 = distinct !DISubprogram(name: "Ps_Rect", scope: !47, file: !47, line: 326, type: !960, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !962, keyInstructions: true)
!960 = !DISubroutineType(types: !961)
!961 = !{null, !42, !42, !42, !42, !36, !36}
!962 = !{!963, !964, !965, !966, !967, !968}
!963 = !DILocalVariable(name: "x0", arg: 1, scope: !959, file: !47, line: 326, type: !42)
!964 = !DILocalVariable(name: "y0", arg: 2, scope: !959, file: !47, line: 326, type: !42)
!965 = !DILocalVariable(name: "x1", arg: 3, scope: !959, file: !47, line: 326, type: !42)
!966 = !DILocalVariable(name: "y1", arg: 4, scope: !959, file: !47, line: 326, type: !42)
!967 = !DILocalVariable(name: "top", arg: 5, scope: !959, file: !47, line: 326, type: !36)
!968 = !DILocalVariable(name: "bottom", arg: 6, scope: !959, file: !47, line: 326, type: !36)
!969 = !DILocation(line: 0, scope: !959)
!970 = !DILocation(line: 327, column: 5, scope: !959)
!971 = !DILocation(line: 328, column: 1, scope: !959, atomGroup: 1, atomRank: 1)
!972 = distinct !DISubprogram(name: "Ps_Align", scope: !47, file: !47, line: 337, type: !973, scopeLine: 337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !975, keyInstructions: true)
!973 = !DISubroutineType(types: !974)
!974 = !{null, !40}
!975 = !{!976}
!976 = !DILocalVariable(name: "align", arg: 1, scope: !972, file: !47, line: 337, type: !40)
!977 = !DILocation(line: 0, scope: !972)
!978 = !DILocation(line: 338, column: 14, scope: !972, atomGroup: 1, atomRank: 1)
!979 = !DILocation(line: 339, column: 1, scope: !972, atomGroup: 2, atomRank: 1)
!980 = distinct !DISubprogram(name: "Ps_TextWidth", scope: !47, file: !47, line: 342, type: !981, scopeLine: 342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !983, keyInstructions: true)
!981 = !DISubroutineType(types: !982)
!982 = !{!42, !226, !42}
!983 = !{!984, !985}
!984 = !DILocalVariable(name: "str", arg: 1, scope: !980, file: !47, line: 342, type: !226)
!985 = !DILocalVariable(name: "scale", arg: 2, scope: !980, file: !47, line: 342, type: !42)
!986 = !DILocation(line: 0, scope: !980)
!987 = !DILocation(line: 343, column: 17, scope: !980)
!988 = !DILocation(line: 343, column: 12, scope: !980)
!989 = !DILocation(line: 343, column: 45, scope: !980)
!990 = !DILocation(line: 343, column: 61, scope: !980)
!991 = !DILocation(line: 343, column: 77, scope: !980)
!992 = !DILocation(line: 343, column: 85, scope: !980)
!993 = !DILocation(line: 343, column: 101, scope: !980, atomGroup: 1, atomRank: 2)
!994 = !DILocation(line: 343, column: 5, scope: !980, atomGroup: 1, atomRank: 1)
!995 = !DISubprogram(name: "PortTbo_TextMeasure", scope: !47, file: !47, line: 335, type: !996, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = !DISubroutineType(types: !997)
!997 = !{!41, !227, !41}
!998 = distinct !DISubprogram(name: "Ps_TextTop", scope: !47, file: !47, line: 347, type: !999, scopeLine: 347, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1001, keyInstructions: true)
!999 = !DISubroutineType(types: !1000)
!1000 = !{!42, !42, !42}
!1001 = !{!1002, !1003, !1004}
!1002 = !DILocalVariable(name: "middle", arg: 1, scope: !998, file: !47, line: 347, type: !42)
!1003 = !DILocalVariable(name: "scale", arg: 2, scope: !998, file: !47, line: 347, type: !42)
!1004 = !DILocalVariable(name: "cell", scope: !998, file: !47, line: 348, type: !42)
!1005 = !DILocation(line: 0, scope: !998)
!1006 = !DILocation(line: 348, column: 30, scope: !998, atomGroup: 1, atomRank: 2)
!1007 = !DILocation(line: 350, column: 26, scope: !998)
!1008 = !DILocation(line: 350, column: 19, scope: !998, atomGroup: 3, atomRank: 2)
!1009 = !DILocation(line: 350, column: 5, scope: !998, atomGroup: 3, atomRank: 1)
!1010 = distinct !DISubprogram(name: "Ps_Tint", scope: !47, file: !47, line: 354, type: !1011, scopeLine: 354, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1013, keyInstructions: true)
!1011 = !DISubroutineType(types: !1012)
!1012 = !{!36, !36}
!1013 = !{!1014}
!1014 = !DILocalVariable(name: "c", arg: 1, scope: !1010, file: !47, line: 354, type: !36)
!1015 = !DILocation(line: 0, scope: !1010)
!1016 = !DILocation(line: 355, column: 24, scope: !1010)
!1017 = !DILocation(line: 355, column: 64, scope: !1010, atomGroup: 1, atomRank: 2)
!1018 = !DILocation(line: 355, column: 5, scope: !1010, atomGroup: 1, atomRank: 1)
!1019 = distinct !DISubprogram(name: "Ps_Mix", scope: !47, file: !47, line: 358, type: !1020, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1022, keyInstructions: true)
!1020 = !DISubroutineType(types: !1021)
!1021 = !{!36, !36, !36, !42}
!1022 = !{!1023, !1024, !1025, !1026, !1027, !1028, !1031}
!1023 = !DILocalVariable(name: "a", arg: 1, scope: !1019, file: !47, line: 358, type: !36)
!1024 = !DILocalVariable(name: "b", arg: 2, scope: !1019, file: !47, line: 358, type: !36)
!1025 = !DILocalVariable(name: "t", arg: 3, scope: !1019, file: !47, line: 358, type: !42)
!1026 = !DILocalVariable(name: "k", scope: !1019, file: !47, line: 359, type: !40)
!1027 = !DILocalVariable(name: "out", scope: !1019, file: !47, line: 360, type: !36)
!1028 = !DILocalVariable(name: "ca", scope: !1029, file: !47, line: 363, type: !42)
!1029 = distinct !DILexicalBlock(scope: !1030, file: !47, line: 362, column: 33)
!1030 = distinct !DILexicalBlock(scope: !1019, file: !47, line: 362, column: 5)
!1031 = !DILocalVariable(name: "cb", scope: !1029, file: !47, line: 364, type: !42)
!1032 = !DILocation(line: 0, scope: !1019)
!1033 = !DILocation(line: 363, column: 33, scope: !1029, atomGroup: 5, atomRank: 3)
!1034 = !DILocation(line: 363, column: 18, scope: !1029, atomGroup: 5, atomRank: 2)
!1035 = !DILocation(line: 0, scope: !1029)
!1036 = !DILocation(line: 364, column: 33, scope: !1029, atomGroup: 6, atomRank: 3)
!1037 = !DILocation(line: 366, column: 31, scope: !1029)
!1038 = !DILocation(line: 366, column: 37, scope: !1029)
!1039 = !DILocation(line: 366, column: 25, scope: !1029)
!1040 = !DILocation(line: 366, column: 16, scope: !1029)
!1041 = !DILocation(line: 363, column: 27, scope: !1029)
!1042 = !DILocation(line: 363, column: 33, scope: !1029, atomGroup: 70, atomRank: 3)
!1043 = !DILocation(line: 363, column: 18, scope: !1029, atomGroup: 70, atomRank: 2)
!1044 = !DILocation(line: 364, column: 27, scope: !1029)
!1045 = !DILocation(line: 364, column: 33, scope: !1029, atomGroup: 71, atomRank: 3)
!1046 = !DILocation(line: 366, column: 42, scope: !1029)
!1047 = !DILocation(line: 366, column: 13, scope: !1029, atomGroup: 72, atomRank: 2)
!1048 = !DILocation(line: 363, column: 33, scope: !1029, atomGroup: 76, atomRank: 3)
!1049 = !DILocation(line: 363, column: 18, scope: !1029, atomGroup: 76, atomRank: 2)
!1050 = !DILocation(line: 364, column: 33, scope: !1029, atomGroup: 77, atomRank: 3)
!1051 = !DILocation(line: 366, column: 13, scope: !1029, atomGroup: 78, atomRank: 2)
!1052 = !DILocation(line: 368, column: 5, scope: !1019, atomGroup: 11, atomRank: 1)
!1053 = distinct !DISubprogram(name: "Ps_Line", scope: !47, file: !47, line: 374, type: !1054, scopeLine: 374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1056, keyInstructions: true)
!1054 = !DISubroutineType(types: !1055)
!1055 = !{null, !40, !42, !42, !42, !42, !36, !36, !36, !40, !40}
!1056 = !{!1057, !1058, !1059, !1060, !1061, !1062, !1063, !1064, !1065, !1066, !1067, !1068, !1069, !1070, !1071, !1072, !1073, !1074, !1078, !1079, !1080, !1081, !1082, !1083, !1084, !1085, !1086, !1087, !1088, !1091, !1092, !1094, !1095, !1096, !1097, !1098, !1099, !1100, !1101, !1102, !1103}
!1057 = !DILocalVariable(name: "id", arg: 1, scope: !1053, file: !47, line: 374, type: !40)
!1058 = !DILocalVariable(name: "x", arg: 2, scope: !1053, file: !47, line: 374, type: !42)
!1059 = !DILocalVariable(name: "base", arg: 3, scope: !1053, file: !47, line: 374, type: !42)
!1060 = !DILocalVariable(name: "cap", arg: 4, scope: !1053, file: !47, line: 374, type: !42)
!1061 = !DILocalVariable(name: "fit", arg: 5, scope: !1053, file: !47, line: 374, type: !42)
!1062 = !DILocalVariable(name: "top", arg: 6, scope: !1053, file: !47, line: 374, type: !36)
!1063 = !DILocalVariable(name: "bottom", arg: 7, scope: !1053, file: !47, line: 374, type: !36)
!1064 = !DILocalVariable(name: "line", arg: 8, scope: !1053, file: !47, line: 374, type: !36)
!1065 = !DILocalVariable(name: "bands", arg: 9, scope: !1053, file: !47, line: 374, type: !40)
!1066 = !DILocalVariable(name: "alpha", arg: 10, scope: !1053, file: !47, line: 374, type: !40)
!1067 = !DILocalVariable(name: "ky", scope: !1053, file: !47, line: 375, type: !42)
!1068 = !DILocalVariable(name: "kx", scope: !1053, file: !47, line: 376, type: !42)
!1069 = !DILocalVariable(name: "x0", scope: !1053, file: !47, line: 377, type: !42)
!1070 = !DILocalVariable(name: "x1", scope: !1053, file: !47, line: 378, type: !42)
!1071 = !DILocalVariable(name: "y0", scope: !1053, file: !47, line: 379, type: !42)
!1072 = !DILocalVariable(name: "h", scope: !1053, file: !47, line: 380, type: !42)
!1073 = !DILocalVariable(name: "band", scope: !1053, file: !47, line: 381, type: !40)
!1074 = !DILocalVariable(name: "__r2l24", scope: !1075, file: !47, line: 384, type: !40)
!1075 = distinct !DILexicalBlock(scope: !1076, file: !47, line: 384, column: 10)
!1076 = distinct !DILexicalBlock(scope: !1077, file: !47, line: 383, column: 21)
!1077 = distinct !DILexicalBlock(scope: !1053, file: !47, line: 383, column: 9)
!1078 = !DILocalVariable(name: "__r2l25", scope: !1075, file: !47, line: 384, type: !36)
!1079 = !DILocalVariable(name: "__r2l26", scope: !1075, file: !47, line: 384, type: !43)
!1080 = !DILocalVariable(name: "__r2l27", scope: !1075, file: !47, line: 384, type: !43)
!1081 = !DILocalVariable(name: "__r2l28", scope: !1075, file: !47, line: 384, type: !43)
!1082 = !DILocalVariable(name: "__r2l29", scope: !1075, file: !47, line: 384, type: !43)
!1083 = !DILocalVariable(name: "__r2l30", scope: !1075, file: !47, line: 384, type: !42)
!1084 = !DILocalVariable(name: "__r2l31", scope: !1075, file: !47, line: 384, type: !42)
!1085 = !DILocalVariable(name: "__r2l32", scope: !1075, file: !47, line: 384, type: !42)
!1086 = !DILocalVariable(name: "__r2l33", scope: !1075, file: !47, line: 384, type: !42)
!1087 = !DILocalVariable(name: "__r2l34", scope: !1075, file: !47, line: 384, type: !40)
!1088 = !DILocalVariable(name: "t0", scope: !1089, file: !47, line: 388, type: !42)
!1089 = distinct !DILexicalBlock(scope: !1090, file: !47, line: 387, column: 42)
!1090 = distinct !DILexicalBlock(scope: !1053, file: !47, line: 387, column: 5)
!1091 = !DILocalVariable(name: "t1", scope: !1089, file: !47, line: 389, type: !42)
!1092 = !DILocalVariable(name: "__r2l35", scope: !1093, file: !47, line: 391, type: !40)
!1093 = distinct !DILexicalBlock(scope: !1089, file: !47, line: 391, column: 10)
!1094 = !DILocalVariable(name: "__r2l36", scope: !1093, file: !47, line: 391, type: !36)
!1095 = !DILocalVariable(name: "__r2l37", scope: !1093, file: !47, line: 391, type: !43)
!1096 = !DILocalVariable(name: "__r2l38", scope: !1093, file: !47, line: 391, type: !43)
!1097 = !DILocalVariable(name: "__r2l39", scope: !1093, file: !47, line: 391, type: !43)
!1098 = !DILocalVariable(name: "__r2l40", scope: !1093, file: !47, line: 391, type: !43)
!1099 = !DILocalVariable(name: "__r2l41", scope: !1093, file: !47, line: 391, type: !42)
!1100 = !DILocalVariable(name: "__r2l42", scope: !1093, file: !47, line: 391, type: !42)
!1101 = !DILocalVariable(name: "__r2l43", scope: !1093, file: !47, line: 391, type: !42)
!1102 = !DILocalVariable(name: "__r2l44", scope: !1093, file: !47, line: 391, type: !42)
!1103 = !DILocalVariable(name: "__r2l45", scope: !1093, file: !47, line: 391, type: !40)
!1104 = !DILocation(line: 0, scope: !1053)
!1105 = !DILocation(line: 375, column: 18, scope: !1053, atomGroup: 1, atomRank: 2)
!1106 = !DILocation(line: 376, column: 17, scope: !1053)
!1107 = !DILocation(line: 376, column: 23, scope: !1053, atomGroup: 2, atomRank: 2)
!1108 = !DILocation(line: 377, column: 23, scope: !1053)
!1109 = !DILocation(line: 377, column: 18, scope: !1053)
!1110 = !DILocation(line: 377, column: 47, scope: !1053)
!1111 = !DILocation(line: 377, column: 16, scope: !1053, atomGroup: 3, atomRank: 2)
!1112 = !DILocation(line: 378, column: 24, scope: !1053)
!1113 = !DILocation(line: 378, column: 19, scope: !1053)
!1114 = !DILocation(line: 378, column: 48, scope: !1053)
!1115 = !DILocation(line: 378, column: 17, scope: !1053, atomGroup: 4, atomRank: 2)
!1116 = !DILocation(line: 379, column: 26, scope: !1053)
!1117 = !DILocation(line: 379, column: 21, scope: !1053)
!1118 = !DILocation(line: 379, column: 50, scope: !1053)
!1119 = !DILocation(line: 379, column: 19, scope: !1053, atomGroup: 5, atomRank: 2)
!1120 = !DILocation(line: 380, column: 18, scope: !1053)
!1121 = !DILocation(line: 380, column: 13, scope: !1053)
!1122 = !DILocation(line: 380, column: 42, scope: !1053, atomGroup: 6, atomRank: 2)
!1123 = !DILocation(line: 383, column: 15, scope: !1077, atomGroup: 7, atomRank: 2)
!1124 = !DILocation(line: 383, column: 15, scope: !1077, atomGroup: 7, atomRank: 1)
!1125 = !DILocation(line: 387, column: 25, scope: !1090, atomGroup: 82, atomRank: 1)
!1126 = !DILocation(line: 387, column: 5, scope: !1053, atomGroup: 83, atomRank: 1)
!1127 = !DILocation(line: 0, scope: !1075)
!1128 = !DILocation(line: 0, scope: !1010, inlinedAt: !1129)
!1129 = distinct !DILocation(line: 384, column: 66, scope: !1075)
!1130 = !DILocation(line: 355, column: 24, scope: !1010, inlinedAt: !1129)
!1131 = !DILocation(line: 355, column: 64, scope: !1010, inlinedAt: !1129, atomGroup: 1, atomRank: 2)
!1132 = !DILocation(line: 384, column: 257, scope: !1075, atomGroup: 14, atomRank: 2)
!1133 = !DILocation(line: 384, column: 375, scope: !1075)
!1134 = !DILocation(line: 385, column: 9, scope: !1076, atomGroup: 19, atomRank: 1)
!1135 = !DILocation(line: 388, column: 18, scope: !1089)
!1136 = !DILocation(line: 388, column: 28, scope: !1089, atomGroup: 23, atomRank: 2)
!1137 = !DILocation(line: 0, scope: !1089)
!1138 = !DILocation(line: 389, column: 29, scope: !1089)
!1139 = !DILocation(line: 389, column: 18, scope: !1089)
!1140 = !DILocation(line: 389, column: 34, scope: !1089, atomGroup: 24, atomRank: 2)
!1141 = !DILocation(line: 0, scope: !1093)
!1142 = !DILocation(line: 391, column: 105, scope: !1093)
!1143 = !DILocation(line: 391, column: 122, scope: !1093)
!1144 = !DILocation(line: 391, column: 74, scope: !1093)
!1145 = !DILocation(line: 0, scope: !1010, inlinedAt: !1146)
!1146 = distinct !DILocation(line: 391, column: 66, scope: !1093)
!1147 = !DILocation(line: 355, column: 24, scope: !1010, inlinedAt: !1146)
!1148 = !DILocation(line: 355, column: 64, scope: !1010, inlinedAt: !1146, atomGroup: 1, atomRank: 2)
!1149 = !DILocation(line: 391, column: 165, scope: !1093, atomGroup: 27, atomRank: 2)
!1150 = !DILocation(line: 391, column: 248, scope: !1093, atomGroup: 29, atomRank: 2)
!1151 = !DILocation(line: 391, column: 328, scope: !1093)
!1152 = !DILocation(line: 391, column: 324, scope: !1093, atomGroup: 31, atomRank: 2)
!1153 = !DILocation(line: 391, column: 393, scope: !1093)
!1154 = !DILocation(line: 391, column: 389, scope: !1093, atomGroup: 33, atomRank: 2)
!1155 = !DILocation(line: 391, column: 456, scope: !1093)
!1156 = !DILocation(line: 387, column: 25, scope: !1090, atomGroup: 21, atomRank: 1)
!1157 = !DILocation(line: 387, column: 5, scope: !1053, atomGroup: 22, atomRank: 1)
!1158 = distinct !{!1158, !1159, !1160}
!1159 = !DILocation(line: 387, column: 5, scope: !1053)
!1160 = !DILocation(line: 392, column: 5, scope: !1053)
!1161 = !DILocation(line: 393, column: 1, scope: !1053, atomGroup: 38, atomRank: 1)
!1162 = !DISubprogram(name: "PortTbo_TextInfo", scope: !47, file: !47, line: 334, type: !1163, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1163 = !DISubroutineType(types: !1164)
!1164 = !{!41, !41, !41}
!1165 = distinct !DISubprogram(name: "Ps_TextEx", scope: !47, file: !47, line: 397, type: !1166, scopeLine: 397, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1168, keyInstructions: true)
!1166 = !DISubroutineType(types: !1167)
!1167 = !{null, !42, !42, !226, !42, !42, !36, !36, !36}
!1168 = !{!1169, !1170, !1171, !1172, !1173, !1174, !1175, !1176, !1177, !1178, !1179, !1180, !1181, !1182}
!1169 = !DILocalVariable(name: "x", arg: 1, scope: !1165, file: !47, line: 397, type: !42)
!1170 = !DILocalVariable(name: "y", arg: 2, scope: !1165, file: !47, line: 397, type: !42)
!1171 = !DILocalVariable(name: "str", arg: 3, scope: !1165, file: !47, line: 397, type: !226)
!1172 = !DILocalVariable(name: "scale", arg: 4, scope: !1165, file: !47, line: 397, type: !42)
!1173 = !DILocalVariable(name: "width", arg: 5, scope: !1165, file: !47, line: 397, type: !42)
!1174 = !DILocalVariable(name: "top", arg: 6, scope: !1165, file: !47, line: 397, type: !36)
!1175 = !DILocalVariable(name: "bottom", arg: 7, scope: !1165, file: !47, line: 397, type: !36)
!1176 = !DILocalVariable(name: "line", arg: 8, scope: !1165, file: !47, line: 397, type: !36)
!1177 = !DILocalVariable(name: "cell", scope: !1165, file: !47, line: 398, type: !42)
!1178 = !DILocalVariable(name: "cap", scope: !1165, file: !47, line: 399, type: !42)
!1179 = !DILocalVariable(name: "fit", scope: !1165, file: !47, line: 400, type: !42)
!1180 = !DILocalVariable(name: "w", scope: !1165, file: !47, line: 401, type: !42)
!1181 = !DILocalVariable(name: "alpha", scope: !1165, file: !47, line: 402, type: !40)
!1182 = !DILocalVariable(name: "id", scope: !1165, file: !47, line: 403, type: !40)
!1183 = !DILocation(line: 0, scope: !1165)
!1184 = !DILocation(line: 398, column: 30, scope: !1165, atomGroup: 1, atomRank: 2)
!1185 = !DILocation(line: 399, column: 20, scope: !1165, atomGroup: 2, atomRank: 2)
!1186 = !DILocation(line: 402, column: 28, scope: !1165)
!1187 = !DILocation(line: 405, column: 9, scope: !1188)
!1188 = distinct !DILexicalBlock(scope: !1165, file: !47, line: 405, column: 9)
!1189 = !DILocation(line: 405, column: 16, scope: !1188, atomGroup: 5, atomRank: 2)
!1190 = !DILocation(line: 405, column: 21, scope: !1188, atomGroup: 5, atomRank: 1)
!1191 = !DILocation(line: 405, column: 30, scope: !1188, atomGroup: 6, atomRank: 2)
!1192 = !DILocation(line: 405, column: 54, scope: !1188, atomGroup: 7, atomRank: 2)
!1193 = !DILocation(line: 405, column: 21, scope: !1188, atomGroup: 7, atomRank: 1)
!1194 = !DILocation(line: 408, column: 14, scope: !1165)
!1195 = !DILocation(line: 408, column: 9, scope: !1165)
!1196 = !DILocation(line: 408, column: 38, scope: !1165)
!1197 = !DILocation(line: 408, column: 54, scope: !1165)
!1198 = !DILocation(line: 408, column: 60, scope: !1165, atomGroup: 9, atomRank: 2)
!1199 = !DILocation(line: 409, column: 15, scope: !1200, atomGroup: 10, atomRank: 2)
!1200 = distinct !DILexicalBlock(scope: !1165, file: !47, line: 409, column: 9)
!1201 = !DILocation(line: 409, column: 24, scope: !1200, atomGroup: 10, atomRank: 1)
!1202 = !DILocation(line: 410, column: 21, scope: !1203, atomGroup: 12, atomRank: 2)
!1203 = distinct !DILexicalBlock(scope: !1200, file: !47, line: 409, column: 38)
!1204 = !DILocation(line: 411, column: 17, scope: !1205, atomGroup: 13, atomRank: 2)
!1205 = distinct !DILexicalBlock(scope: !1203, file: !47, line: 411, column: 13)
!1206 = !DILocation(line: 411, column: 17, scope: !1205, atomGroup: 13, atomRank: 1)
!1207 = !DILocation(line: 414, column: 11, scope: !1203, atomGroup: 15, atomRank: 2)
!1208 = !DILocation(line: 415, column: 5, scope: !1203)
!1209 = !DILocation(line: 416, column: 9, scope: !1210)
!1210 = distinct !DILexicalBlock(scope: !1165, file: !47, line: 416, column: 9)
!1211 = !DILocation(line: 416, column: 18, scope: !1210, atomGroup: 16, atomRank: 1)
!1212 = !DILocation(line: 417, column: 16, scope: !1213)
!1213 = distinct !DILexicalBlock(scope: !1210, file: !47, line: 416, column: 24)
!1214 = !DILocation(line: 417, column: 11, scope: !1213, atomGroup: 17, atomRank: 2)
!1215 = !DILocation(line: 418, column: 5, scope: !1213)
!1216 = !DILocation(line: 419, column: 11, scope: !1217, atomGroup: 19, atomRank: 2)
!1217 = distinct !DILexicalBlock(scope: !1218, file: !47, line: 418, column: 31)
!1218 = distinct !DILexicalBlock(scope: !1210, file: !47, line: 418, column: 16)
!1219 = !DILocation(line: 420, column: 5, scope: !1217)
!1220 = !DILocation(line: 421, column: 29, scope: !1165)
!1221 = !DILocation(line: 421, column: 22, scope: !1165)
!1222 = !DILocation(line: 421, column: 5, scope: !1165)
!1223 = !DILocation(line: 422, column: 5, scope: !1165)
!1224 = !DILocation(line: 423, column: 1, scope: !1165)
!1225 = !DILocation(line: 423, column: 1, scope: !1165, atomGroup: 20, atomRank: 1)
!1226 = !DISubprogram(name: "PortTbo_TextId", scope: !47, file: !47, line: 333, type: !996, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1227 = distinct !DISubprogram(name: "Ps_Heading", scope: !47, file: !47, line: 427, type: !1228, scopeLine: 427, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1230, keyInstructions: true)
!1228 = !DISubroutineType(types: !1229)
!1229 = !{null, !42, !42, !226, !42, !42, !40}
!1230 = !{!1231, !1232, !1233, !1234, !1235, !1236, !1237, !1238, !1239, !1240, !1241, !1242, !1243, !1244, !1245, !1246, !1248, !1249, !1250, !1251, !1252, !1253, !1254, !1255, !1256, !1257}
!1231 = !DILocalVariable(name: "x", arg: 1, scope: !1227, file: !47, line: 427, type: !42)
!1232 = !DILocalVariable(name: "y", arg: 2, scope: !1227, file: !47, line: 427, type: !42)
!1233 = !DILocalVariable(name: "str", arg: 3, scope: !1227, file: !47, line: 427, type: !226)
!1234 = !DILocalVariable(name: "scale", arg: 4, scope: !1227, file: !47, line: 427, type: !42)
!1235 = !DILocalVariable(name: "width", arg: 5, scope: !1227, file: !47, line: 427, type: !42)
!1236 = !DILocalVariable(name: "alpha", arg: 6, scope: !1227, file: !47, line: 427, type: !40)
!1237 = !DILocalVariable(name: "cell", scope: !1227, file: !47, line: 428, type: !42)
!1238 = !DILocalVariable(name: "cap", scope: !1227, file: !47, line: 429, type: !42)
!1239 = !DILocalVariable(name: "ky", scope: !1227, file: !47, line: 430, type: !42)
!1240 = !DILocalVariable(name: "kx", scope: !1227, file: !47, line: 431, type: !42)
!1241 = !DILocalVariable(name: "fit", scope: !1227, file: !47, line: 432, type: !42)
!1242 = !DILocalVariable(name: "w", scope: !1227, file: !47, line: 433, type: !42)
!1243 = !DILocalVariable(name: "x0", scope: !1227, file: !47, line: 434, type: !42)
!1244 = !DILocalVariable(name: "y0", scope: !1227, file: !47, line: 435, type: !42)
!1245 = !DILocalVariable(name: "id", scope: !1227, file: !47, line: 436, type: !40)
!1246 = !DILocalVariable(name: "__r2l46", scope: !1247, file: !47, line: 457, type: !40)
!1247 = distinct !DILexicalBlock(scope: !1227, file: !47, line: 457, column: 6)
!1248 = !DILocalVariable(name: "__r2l47", scope: !1247, file: !47, line: 457, type: !36)
!1249 = !DILocalVariable(name: "__r2l48", scope: !1247, file: !47, line: 457, type: !43)
!1250 = !DILocalVariable(name: "__r2l49", scope: !1247, file: !47, line: 457, type: !43)
!1251 = !DILocalVariable(name: "__r2l50", scope: !1247, file: !47, line: 457, type: !43)
!1252 = !DILocalVariable(name: "__r2l51", scope: !1247, file: !47, line: 457, type: !43)
!1253 = !DILocalVariable(name: "__r2l52", scope: !1247, file: !47, line: 457, type: !42)
!1254 = !DILocalVariable(name: "__r2l53", scope: !1247, file: !47, line: 457, type: !42)
!1255 = !DILocalVariable(name: "__r2l54", scope: !1247, file: !47, line: 457, type: !42)
!1256 = !DILocalVariable(name: "__r2l55", scope: !1247, file: !47, line: 457, type: !42)
!1257 = !DILocalVariable(name: "__r2l56", scope: !1247, file: !47, line: 457, type: !40)
!1258 = !DILocation(line: 0, scope: !1227)
!1259 = !DILocation(line: 428, column: 30, scope: !1227, atomGroup: 1, atomRank: 2)
!1260 = !DILocation(line: 429, column: 20, scope: !1227, atomGroup: 2, atomRank: 2)
!1261 = !DILocation(line: 430, column: 18, scope: !1227, atomGroup: 3, atomRank: 2)
!1262 = !DILocation(line: 438, column: 9, scope: !1263)
!1263 = distinct !DILexicalBlock(scope: !1227, file: !47, line: 438, column: 9)
!1264 = !DILocation(line: 438, column: 16, scope: !1263, atomGroup: 5, atomRank: 2)
!1265 = !DILocation(line: 438, column: 21, scope: !1263, atomGroup: 5, atomRank: 1)
!1266 = !DILocation(line: 438, column: 30, scope: !1263, atomGroup: 6, atomRank: 2)
!1267 = !DILocation(line: 438, column: 54, scope: !1263, atomGroup: 7, atomRank: 2)
!1268 = !DILocation(line: 438, column: 21, scope: !1263, atomGroup: 7, atomRank: 1)
!1269 = !DILocation(line: 441, column: 14, scope: !1227)
!1270 = !DILocation(line: 441, column: 9, scope: !1227)
!1271 = !DILocation(line: 441, column: 38, scope: !1227)
!1272 = !DILocation(line: 441, column: 54, scope: !1227)
!1273 = !DILocation(line: 441, column: 60, scope: !1227, atomGroup: 9, atomRank: 2)
!1274 = !DILocation(line: 442, column: 15, scope: !1275, atomGroup: 10, atomRank: 2)
!1275 = distinct !DILexicalBlock(scope: !1227, file: !47, line: 442, column: 9)
!1276 = !DILocation(line: 442, column: 24, scope: !1275, atomGroup: 10, atomRank: 1)
!1277 = !DILocation(line: 443, column: 21, scope: !1278, atomGroup: 12, atomRank: 2)
!1278 = distinct !DILexicalBlock(scope: !1275, file: !47, line: 442, column: 38)
!1279 = !DILocation(line: 444, column: 17, scope: !1280, atomGroup: 13, atomRank: 2)
!1280 = distinct !DILexicalBlock(scope: !1278, file: !47, line: 444, column: 13)
!1281 = !DILocation(line: 444, column: 17, scope: !1280, atomGroup: 13, atomRank: 1)
!1282 = !DILocation(line: 447, column: 11, scope: !1278, atomGroup: 15, atomRank: 2)
!1283 = !DILocation(line: 448, column: 5, scope: !1278)
!1284 = !DILocation(line: 449, column: 9, scope: !1285)
!1285 = distinct !DILexicalBlock(scope: !1227, file: !47, line: 449, column: 9)
!1286 = !DILocation(line: 449, column: 18, scope: !1285, atomGroup: 16, atomRank: 1)
!1287 = !DILocation(line: 450, column: 16, scope: !1288)
!1288 = distinct !DILexicalBlock(scope: !1285, file: !47, line: 449, column: 24)
!1289 = !DILocation(line: 450, column: 11, scope: !1288, atomGroup: 17, atomRank: 2)
!1290 = !DILocation(line: 451, column: 5, scope: !1288)
!1291 = !DILocation(line: 452, column: 11, scope: !1292, atomGroup: 19, atomRank: 2)
!1292 = distinct !DILexicalBlock(scope: !1293, file: !47, line: 451, column: 31)
!1293 = distinct !DILexicalBlock(scope: !1285, file: !47, line: 451, column: 16)
!1294 = !DILocation(line: 453, column: 5, scope: !1292)
!1295 = !DILocation(line: 454, column: 13, scope: !1227)
!1296 = !DILocation(line: 454, column: 19, scope: !1227, atomGroup: 20, atomRank: 2)
!1297 = !DILocation(line: 455, column: 19, scope: !1227)
!1298 = !DILocation(line: 455, column: 14, scope: !1227)
!1299 = !DILocation(line: 455, column: 43, scope: !1227)
!1300 = !DILocation(line: 455, column: 12, scope: !1227, atomGroup: 21, atomRank: 2)
!1301 = !DILocation(line: 456, column: 19, scope: !1227)
!1302 = !DILocation(line: 456, column: 12, scope: !1227)
!1303 = !DILocation(line: 456, column: 42, scope: !1227)
!1304 = !DILocation(line: 456, column: 37, scope: !1227)
!1305 = !DILocation(line: 456, column: 66, scope: !1227)
!1306 = !DILocation(line: 456, column: 35, scope: !1227, atomGroup: 22, atomRank: 2)
!1307 = !DILocation(line: 0, scope: !1247)
!1308 = !DILocation(line: 457, column: 257, scope: !1247)
!1309 = !DILocation(line: 457, column: 252, scope: !1247)
!1310 = !DILocation(line: 457, column: 281, scope: !1247)
!1311 = !DILocation(line: 457, column: 250, scope: !1247, atomGroup: 29, atomRank: 2)
!1312 = !DILocation(line: 457, column: 321, scope: !1247)
!1313 = !DILocation(line: 457, column: 316, scope: !1247)
!1314 = !DILocation(line: 457, column: 345, scope: !1247)
!1315 = !DILocation(line: 457, column: 314, scope: !1247, atomGroup: 30, atomRank: 2)
!1316 = !DILocation(line: 457, column: 436, scope: !1247)
!1317 = !DILocation(line: 458, column: 1, scope: !1227)
!1318 = !DILocation(line: 458, column: 1, scope: !1227, atomGroup: 34, atomRank: 1)
!1319 = distinct !DISubprogram(name: "Ps_MsgWidth", scope: !47, file: !47, line: 463, type: !981, scopeLine: 463, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1320, keyInstructions: true)
!1320 = !{!1321, !1322}
!1321 = !DILocalVariable(name: "str", arg: 1, scope: !1319, file: !47, line: 463, type: !226)
!1322 = !DILocalVariable(name: "scale", arg: 2, scope: !1319, file: !47, line: 463, type: !42)
!1323 = !DILocation(line: 0, scope: !1319)
!1324 = !DILocation(line: 464, column: 17, scope: !1319)
!1325 = !DILocation(line: 464, column: 12, scope: !1319)
!1326 = !DILocation(line: 464, column: 45, scope: !1319)
!1327 = !DILocation(line: 464, column: 61, scope: !1319)
!1328 = !DILocation(line: 464, column: 77, scope: !1319)
!1329 = !DILocation(line: 464, column: 85, scope: !1319, atomGroup: 1, atomRank: 2)
!1330 = !DILocation(line: 464, column: 5, scope: !1319, atomGroup: 1, atomRank: 1)
!1331 = distinct !DISubprogram(name: "Ps_Msg", scope: !47, file: !47, line: 467, type: !1332, scopeLine: 467, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1334, keyInstructions: true)
!1332 = !DISubroutineType(types: !1333)
!1333 = !{null, !42, !42, !226, !42, !40}
!1334 = !{!1335, !1336, !1337, !1338, !1339, !1340, !1341, !1343, !1344, !1345, !1346, !1347, !1348, !1349, !1351, !1352, !1353, !1354, !1355, !1356, !1357}
!1335 = !DILocalVariable(name: "x", arg: 1, scope: !1331, file: !47, line: 467, type: !42)
!1336 = !DILocalVariable(name: "y", arg: 2, scope: !1331, file: !47, line: 467, type: !42)
!1337 = !DILocalVariable(name: "str", arg: 3, scope: !1331, file: !47, line: 467, type: !226)
!1338 = !DILocalVariable(name: "scale", arg: 4, scope: !1331, file: !47, line: 467, type: !42)
!1339 = !DILocalVariable(name: "alpha", arg: 5, scope: !1331, file: !47, line: 467, type: !40)
!1340 = !DILocalVariable(name: "id", scope: !1331, file: !47, line: 468, type: !40)
!1341 = !DILocalVariable(name: "__r2l57", scope: !1342, file: !47, line: 473, type: !40)
!1342 = distinct !DILexicalBlock(scope: !1331, file: !47, line: 473, column: 6)
!1343 = !DILocalVariable(name: "__r2l58", scope: !1342, file: !47, line: 473, type: !36)
!1344 = !DILocalVariable(name: "__r2l59", scope: !1342, file: !47, line: 473, type: !43)
!1345 = !DILocalVariable(name: "__r2l60", scope: !1342, file: !47, line: 473, type: !43)
!1346 = !DILocalVariable(name: "__r2l61", scope: !1342, file: !47, line: 473, type: !43)
!1347 = !DILocalVariable(name: "__r2l62", scope: !1342, file: !47, line: 473, type: !42)
!1348 = !DILocalVariable(name: "__r2l63", scope: !1342, file: !47, line: 473, type: !40)
!1349 = !DILocalVariable(name: "__r2l64", scope: !1350, file: !47, line: 474, type: !40)
!1350 = distinct !DILexicalBlock(scope: !1331, file: !47, line: 474, column: 6)
!1351 = !DILocalVariable(name: "__r2l65", scope: !1350, file: !47, line: 474, type: !36)
!1352 = !DILocalVariable(name: "__r2l66", scope: !1350, file: !47, line: 474, type: !36)
!1353 = !DILocalVariable(name: "__r2l67", scope: !1350, file: !47, line: 474, type: !43)
!1354 = !DILocalVariable(name: "__r2l68", scope: !1350, file: !47, line: 474, type: !43)
!1355 = !DILocalVariable(name: "__r2l69", scope: !1350, file: !47, line: 474, type: !43)
!1356 = !DILocalVariable(name: "__r2l70", scope: !1350, file: !47, line: 474, type: !42)
!1357 = !DILocalVariable(name: "__r2l71", scope: !1350, file: !47, line: 474, type: !40)
!1358 = !DILocation(line: 0, scope: !1331)
!1359 = !DILocation(line: 470, column: 9, scope: !1360)
!1360 = distinct !DILexicalBlock(scope: !1331, file: !47, line: 470, column: 9)
!1361 = !DILocation(line: 470, column: 16, scope: !1360, atomGroup: 1, atomRank: 2)
!1362 = !DILocation(line: 470, column: 21, scope: !1360, atomGroup: 1, atomRank: 1)
!1363 = !DILocation(line: 470, column: 30, scope: !1360, atomGroup: 2, atomRank: 2)
!1364 = !DILocation(line: 470, column: 54, scope: !1360, atomGroup: 3, atomRank: 2)
!1365 = !DILocation(line: 470, column: 21, scope: !1360, atomGroup: 3, atomRank: 1)
!1366 = !DILocation(line: 0, scope: !1342)
!1367 = !DILocation(line: 473, column: 165, scope: !1342, atomGroup: 8, atomRank: 2)
!1368 = !DILocation(line: 473, column: 216, scope: !1342)
!1369 = !DILocation(line: 473, column: 200, scope: !1342, atomGroup: 9, atomRank: 2)
!1370 = !DILocation(line: 473, column: 281, scope: !1342)
!1371 = !DILocation(line: 0, scope: !1350)
!1372 = !DILocation(line: 474, column: 337, scope: !1350)
!1373 = !DILocation(line: 475, column: 1, scope: !1331)
!1374 = !DILocation(line: 475, column: 1, scope: !1331, atomGroup: 20, atomRank: 1)
!1375 = distinct !DISubprogram(name: "Ps_ButtonPic", scope: !47, file: !47, line: 479, type: !1376, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1378, keyInstructions: true)
!1376 = !DISubroutineType(types: !1377)
!1377 = !{!40, !40}
!1378 = !{!1379}
!1379 = !DILocalVariable(name: "kind", arg: 1, scope: !1375, file: !47, line: 479, type: !40)
!1380 = !DILocation(line: 0, scope: !1375)
!1381 = !DILocation(line: 480, column: 5, scope: !1375, atomGroup: 1, atomRank: 1)
!1382 = !DILocation(line: 493, column: 1, scope: !1375, atomGroup: 8, atomRank: 1)
!1383 = distinct !DISubprogram(name: "Ps_ButtonW", scope: !47, file: !47, line: 495, type: !1384, scopeLine: 495, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1386, keyInstructions: true)
!1384 = !DISubroutineType(types: !1385)
!1385 = !{!42, !40, !42}
!1386 = !{!1387, !1388, !1389}
!1387 = !DILocalVariable(name: "kind", arg: 1, scope: !1383, file: !47, line: 495, type: !40)
!1388 = !DILocalVariable(name: "size", arg: 2, scope: !1383, file: !47, line: 495, type: !42)
!1389 = !DILocalVariable(name: "id", scope: !1383, file: !47, line: 496, type: !40)
!1390 = !DILocation(line: 0, scope: !1383)
!1391 = !DILocation(line: 0, scope: !1375, inlinedAt: !1392)
!1392 = distinct !DILocation(line: 496, column: 14, scope: !1383)
!1393 = !DILocation(line: 480, column: 5, scope: !1375, inlinedAt: !1392, atomGroup: 1, atomRank: 1)
!1394 = !DILocation(line: 0, scope: !697, inlinedAt: !1395)
!1395 = distinct !DILocation(line: 498, column: 19, scope: !1383)
!1396 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !1395)
!1397 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !1395, atomGroup: 1, atomRank: 3)
!1398 = !DILocation(line: 241, column: 12, scope: !697, inlinedAt: !1395, atomGroup: 1, atomRank: 2)
!1399 = !DILocation(line: 498, column: 17, scope: !1383)
!1400 = !DILocation(line: 0, scope: !707, inlinedAt: !1401)
!1401 = distinct !DILocation(line: 498, column: 33, scope: !1383)
!1402 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !1401)
!1403 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !1401, atomGroup: 1, atomRank: 3)
!1404 = !DILocation(line: 245, column: 12, scope: !707, inlinedAt: !1401, atomGroup: 1, atomRank: 2)
!1405 = !DILocation(line: 498, column: 31, scope: !1383)
!1406 = !DILocation(line: 498, column: 45, scope: !1383, atomGroup: 3, atomRank: 2)
!1407 = !DILocation(line: 498, column: 5, scope: !1383, atomGroup: 3, atomRank: 1)
!1408 = distinct !DISubprogram(name: "Ps_Button", scope: !47, file: !47, line: 501, type: !1409, scopeLine: 501, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1411, keyInstructions: true)
!1409 = !DISubroutineType(types: !1410)
!1410 = !{null, !40, !42, !42, !42}
!1411 = !{!1412, !1413, !1414, !1415, !1416, !1418, !1419, !1420}
!1412 = !DILocalVariable(name: "kind", arg: 1, scope: !1408, file: !47, line: 501, type: !40)
!1413 = !DILocalVariable(name: "cx", arg: 2, scope: !1408, file: !47, line: 501, type: !42)
!1414 = !DILocalVariable(name: "cy", arg: 3, scope: !1408, file: !47, line: 501, type: !42)
!1415 = !DILocalVariable(name: "size", arg: 4, scope: !1408, file: !47, line: 501, type: !42)
!1416 = !DILocalVariable(name: "__r2l72", scope: !1417, file: !47, line: 502, type: !42)
!1417 = distinct !DILexicalBlock(scope: !1408, file: !47, line: 502, column: 6)
!1418 = !DILocalVariable(name: "__r2l73", scope: !1417, file: !47, line: 502, type: !42)
!1419 = !DILocalVariable(name: "__r2l74", scope: !1417, file: !47, line: 502, type: !42)
!1420 = !DILocalVariable(name: "__r2l75", scope: !1417, file: !47, line: 502, type: !40)
!1421 = !DILocation(line: 0, scope: !1408)
!1422 = !DILocation(line: 0, scope: !1417)
!1423 = !DILocation(line: 0, scope: !1375, inlinedAt: !1424)
!1424 = distinct !DILocation(line: 502, column: 117, scope: !1417)
!1425 = !DILocation(line: 480, column: 5, scope: !1375, inlinedAt: !1424, atomGroup: 1, atomRank: 1)
!1426 = !DILocation(line: 502, column: 138, scope: !1417)
!1427 = !DILocation(line: 503, column: 1, scope: !1408, atomGroup: 5, atomRank: 1)
!1428 = distinct !DISubprogram(name: "Ps_PromptsClear", scope: !47, file: !47, line: 511, type: !437, scopeLine: 511, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1429 = !DILocation(line: 512, column: 20, scope: !1428, atomGroup: 1, atomRank: 1)
!1430 = !DILocation(line: 513, column: 1, scope: !1428, atomGroup: 2, atomRank: 1)
!1431 = distinct !DISubprogram(name: "Ps_Prompt", scope: !47, file: !47, line: 515, type: !1432, scopeLine: 515, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1434, keyInstructions: true)
!1432 = !DISubroutineType(types: !1433)
!1433 = !{null, !40, !226}
!1434 = !{!1435, !1436}
!1435 = !DILocalVariable(name: "kind", arg: 1, scope: !1431, file: !47, line: 515, type: !40)
!1436 = !DILocalVariable(name: "label", arg: 2, scope: !1431, file: !47, line: 515, type: !226)
!1437 = !DILocation(line: 0, scope: !1431)
!1438 = !DILocation(line: 516, column: 9, scope: !1439)
!1439 = distinct !DILexicalBlock(scope: !1431, file: !47, line: 516, column: 9)
!1440 = !DILocation(line: 516, column: 24, scope: !1439, atomGroup: 1, atomRank: 2)
!1441 = !DILocation(line: 516, column: 24, scope: !1439, atomGroup: 1, atomRank: 1)
!1442 = !DILocation(line: 517, column: 9, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1439, file: !47, line: 516, column: 29)
!1444 = !DILocation(line: 517, column: 39, scope: !1443, atomGroup: 2, atomRank: 1)
!1445 = !DILocation(line: 518, column: 44, scope: !1443, atomGroup: 3, atomRank: 2)
!1446 = !DILocation(line: 518, column: 38, scope: !1443, atomGroup: 4, atomRank: 2)
!1447 = !DILocation(line: 518, column: 38, scope: !1443, atomGroup: 4, atomRank: 1)
!1448 = !DILocation(line: 518, column: 9, scope: !1443)
!1449 = !DILocation(line: 518, column: 42, scope: !1443, atomGroup: 3, atomRank: 1)
!1450 = !DILocation(line: 519, column: 5, scope: !1443)
!1451 = !DILocation(line: 520, column: 1, scope: !1431, atomGroup: 5, atomRank: 1)
!1452 = distinct !DISubprogram(name: "Ps_PromptX", scope: !47, file: !47, line: 522, type: !698, scopeLine: 522, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1453, keyInstructions: true)
!1453 = !{!1454, !1455, !1456}
!1454 = !DILocalVariable(name: "k", arg: 1, scope: !1452, file: !47, line: 522, type: !40)
!1455 = !DILocalVariable(name: "x", scope: !1452, file: !47, line: 523, type: !42)
!1456 = !DILocalVariable(name: "i", scope: !1452, file: !47, line: 524, type: !40)
!1457 = !DILocation(line: 0, scope: !1452)
!1458 = !DILocation(line: 526, column: 14, scope: !1452)
!1459 = !DILocation(line: 526, column: 36, scope: !1460, atomGroup: 84, atomRank: 1)
!1460 = distinct !DILexicalBlock(scope: !1452, file: !47, line: 526, column: 5)
!1461 = !DILocation(line: 526, column: 5, scope: !1452, atomGroup: 85, atomRank: 1)
!1462 = !DILocation(line: 526, column: 5, scope: !1452)
!1463 = !DILocation(line: 526, scope: !1452, atomGroup: 2, atomRank: 2)
!1464 = !DILocation(line: 527, column: 26, scope: !1465)
!1465 = distinct !DILexicalBlock(scope: !1460, file: !47, line: 526, column: 47)
!1466 = !DILocation(line: 0, scope: !1319, inlinedAt: !1467)
!1467 = distinct !DILocation(line: 527, column: 14, scope: !1465)
!1468 = !DILocation(line: 464, column: 17, scope: !1319, inlinedAt: !1467)
!1469 = !DILocation(line: 464, column: 12, scope: !1319, inlinedAt: !1467)
!1470 = !DILocation(line: 464, column: 45, scope: !1319, inlinedAt: !1467)
!1471 = !DILocation(line: 464, column: 61, scope: !1319, inlinedAt: !1467)
!1472 = !DILocation(line: 464, column: 85, scope: !1319, inlinedAt: !1467, atomGroup: 1, atomRank: 2)
!1473 = !DILocation(line: 527, column: 73, scope: !1465)
!1474 = !DILocation(line: 0, scope: !1383, inlinedAt: !1475)
!1475 = distinct !DILocation(line: 527, column: 62, scope: !1465)
!1476 = !DILocation(line: 0, scope: !1375, inlinedAt: !1477)
!1477 = distinct !DILocation(line: 496, column: 14, scope: !1383, inlinedAt: !1475)
!1478 = !DILocation(line: 480, column: 5, scope: !1375, inlinedAt: !1477, atomGroup: 1, atomRank: 1)
!1479 = !DILocation(line: 0, scope: !697, inlinedAt: !1480)
!1480 = distinct !DILocation(line: 498, column: 19, scope: !1383, inlinedAt: !1475)
!1481 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !1480)
!1482 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !1480, atomGroup: 1, atomRank: 3)
!1483 = !DILocation(line: 241, column: 12, scope: !697, inlinedAt: !1480, atomGroup: 1, atomRank: 2)
!1484 = !DILocation(line: 498, column: 17, scope: !1383, inlinedAt: !1475)
!1485 = !DILocation(line: 0, scope: !707, inlinedAt: !1486)
!1486 = distinct !DILocation(line: 498, column: 33, scope: !1383, inlinedAt: !1475)
!1487 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !1486)
!1488 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !1486, atomGroup: 1, atomRank: 3)
!1489 = !DILocation(line: 245, column: 12, scope: !707, inlinedAt: !1486, atomGroup: 1, atomRank: 2)
!1490 = !DILocation(line: 498, column: 31, scope: !1383, inlinedAt: !1475)
!1491 = !DILocation(line: 498, column: 45, scope: !1383, inlinedAt: !1475, atomGroup: 3, atomRank: 2)
!1492 = !DILocation(line: 527, column: 60, scope: !1465)
!1493 = !DILocation(line: 527, column: 106, scope: !1465)
!1494 = !DILocation(line: 527, column: 11, scope: !1465, atomGroup: 5, atomRank: 2)
!1495 = !DILocation(line: 526, column: 36, scope: !1460, atomGroup: 3, atomRank: 1)
!1496 = !DILocation(line: 526, column: 5, scope: !1452, atomGroup: 4, atomRank: 1)
!1497 = distinct !{!1497, !1462, !1498}
!1498 = !DILocation(line: 528, column: 5, scope: !1452)
!1499 = !DILocation(line: 529, column: 5, scope: !1452, atomGroup: 9, atomRank: 1)
!1500 = distinct !DISubprogram(name: "Ps_PromptsDraw", scope: !47, file: !47, line: 532, type: !437, scopeLine: 532, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1501, keyInstructions: true)
!1501 = !{!1502, !1503, !1506}
!1502 = !DILocalVariable(name: "k", scope: !1500, file: !47, line: 533, type: !40)
!1503 = !DILocalVariable(name: "bw", scope: !1504, file: !47, line: 536, type: !42)
!1504 = distinct !DILexicalBlock(scope: !1505, file: !47, line: 535, column: 42)
!1505 = distinct !DILexicalBlock(scope: !1500, file: !47, line: 535, column: 5)
!1506 = !DILocalVariable(name: "x", scope: !1504, file: !47, line: 537, type: !42)
!1507 = !DILocation(line: 0, scope: !1500)
!1508 = !DILocation(line: 535, column: 21, scope: !1505)
!1509 = !DILocation(line: 535, column: 19, scope: !1505, atomGroup: 86, atomRank: 1)
!1510 = !DILocation(line: 535, column: 5, scope: !1500, atomGroup: 87, atomRank: 1)
!1511 = !DILocation(line: 536, column: 29, scope: !1504)
!1512 = !DILocation(line: 0, scope: !1383, inlinedAt: !1513)
!1513 = distinct !DILocation(line: 536, column: 18, scope: !1504)
!1514 = !DILocation(line: 0, scope: !1375, inlinedAt: !1515)
!1515 = distinct !DILocation(line: 496, column: 14, scope: !1383, inlinedAt: !1513)
!1516 = !DILocation(line: 480, column: 5, scope: !1375, inlinedAt: !1515, atomGroup: 1, atomRank: 1)
!1517 = !DILocation(line: 0, scope: !697, inlinedAt: !1518)
!1518 = distinct !DILocation(line: 498, column: 19, scope: !1383, inlinedAt: !1513)
!1519 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !1518)
!1520 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !1518, atomGroup: 1, atomRank: 3)
!1521 = !DILocation(line: 241, column: 12, scope: !697, inlinedAt: !1518, atomGroup: 1, atomRank: 2)
!1522 = !DILocation(line: 498, column: 17, scope: !1383, inlinedAt: !1513)
!1523 = !DILocation(line: 0, scope: !707, inlinedAt: !1524)
!1524 = distinct !DILocation(line: 498, column: 33, scope: !1383, inlinedAt: !1513)
!1525 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !1524)
!1526 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !1524, atomGroup: 1, atomRank: 3)
!1527 = !DILocation(line: 245, column: 12, scope: !707, inlinedAt: !1524, atomGroup: 1, atomRank: 2)
!1528 = !DILocation(line: 498, column: 31, scope: !1383, inlinedAt: !1513)
!1529 = !DILocation(line: 498, column: 45, scope: !1383, inlinedAt: !1513, atomGroup: 3, atomRank: 2)
!1530 = !DILocation(line: 0, scope: !1504)
!1531 = !DILocation(line: 537, column: 17, scope: !1504, atomGroup: 5, atomRank: 2)
!1532 = !DILocation(line: 539, column: 19, scope: !1504)
!1533 = !DILocation(line: 539, column: 44, scope: !1504)
!1534 = !DILocation(line: 539, column: 39, scope: !1504)
!1535 = !DILocation(line: 0, scope: !1408, inlinedAt: !1536)
!1536 = distinct !DILocation(line: 539, column: 9, scope: !1504)
!1537 = !DILocation(line: 0, scope: !1417, inlinedAt: !1536)
!1538 = !DILocation(line: 0, scope: !1375, inlinedAt: !1539)
!1539 = distinct !DILocation(line: 502, column: 117, scope: !1417, inlinedAt: !1536)
!1540 = !DILocation(line: 480, column: 5, scope: !1375, inlinedAt: !1539, atomGroup: 1, atomRank: 1)
!1541 = !DILocation(line: 0, scope: !745, inlinedAt: !1542)
!1542 = distinct !DILocation(line: 502, column: 138, scope: !1417, inlinedAt: !1536)
!1543 = !DILocation(line: 0, scope: !715, inlinedAt: !1544)
!1544 = distinct !DILocation(line: 258, column: 5, scope: !745, inlinedAt: !1542)
!1545 = !DILocation(line: 0, scope: !697, inlinedAt: !1546)
!1546 = distinct !DILocation(line: 251, column: 22, scope: !715, inlinedAt: !1544)
!1547 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !1546)
!1548 = !DILocation(line: 241, column: 17, scope: !697, inlinedAt: !1546, atomGroup: 1, atomRank: 3)
!1549 = !DILocation(line: 241, column: 12, scope: !697, inlinedAt: !1546, atomGroup: 1, atomRank: 2)
!1550 = !DILocation(line: 251, column: 20, scope: !715, inlinedAt: !1544)
!1551 = !DILocation(line: 0, scope: !707, inlinedAt: !1552)
!1552 = distinct !DILocation(line: 251, column: 36, scope: !715, inlinedAt: !1544)
!1553 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !1552)
!1554 = !DILocation(line: 245, column: 17, scope: !707, inlinedAt: !1552, atomGroup: 1, atomRank: 3)
!1555 = !DILocation(line: 245, column: 12, scope: !707, inlinedAt: !1552, atomGroup: 1, atomRank: 2)
!1556 = !DILocation(line: 251, column: 34, scope: !715, inlinedAt: !1544)
!1557 = !DILocation(line: 251, column: 48, scope: !715, inlinedAt: !1544, atomGroup: 1, atomRank: 2)
!1558 = !DILocation(line: 253, column: 26, scope: !715, inlinedAt: !1544)
!1559 = !DILocation(line: 253, column: 22, scope: !715, inlinedAt: !1544)
!1560 = !DILocation(line: 253, column: 61, scope: !715, inlinedAt: !1544)
!1561 = !DILocation(line: 253, column: 5, scope: !715, inlinedAt: !1544)
!1562 = !DILocation(line: 540, column: 18, scope: !1504)
!1563 = !DILocation(line: 540, column: 23, scope: !1504)
!1564 = !DILocation(line: 540, column: 55, scope: !1504)
!1565 = !DILocation(line: 0, scope: !1331, inlinedAt: !1566)
!1566 = distinct !DILocation(line: 540, column: 9, scope: !1504)
!1567 = !DILocation(line: 470, column: 9, scope: !1360, inlinedAt: !1566)
!1568 = !DILocation(line: 470, column: 16, scope: !1360, inlinedAt: !1566, atomGroup: 1, atomRank: 2)
!1569 = !DILocation(line: 470, column: 21, scope: !1360, inlinedAt: !1566, atomGroup: 1, atomRank: 1)
!1570 = !DILocation(line: 470, column: 30, scope: !1360, inlinedAt: !1566, atomGroup: 2, atomRank: 2)
!1571 = !DILocation(line: 470, column: 54, scope: !1360, inlinedAt: !1566, atomGroup: 3, atomRank: 2)
!1572 = !DILocation(line: 470, column: 21, scope: !1360, inlinedAt: !1566, atomGroup: 3, atomRank: 1)
!1573 = !DILocation(line: 0, scope: !1342, inlinedAt: !1566)
!1574 = !DILocation(line: 473, column: 281, scope: !1342, inlinedAt: !1566)
!1575 = !DILocation(line: 0, scope: !1350, inlinedAt: !1566)
!1576 = !DILocation(line: 474, column: 337, scope: !1350, inlinedAt: !1566)
!1577 = !DILocation(line: 475, column: 1, scope: !1331, inlinedAt: !1566)
!1578 = !DILocation(line: 535, column: 38, scope: !1505, atomGroup: 6, atomRank: 2)
!1579 = !DILocation(line: 535, column: 19, scope: !1505, atomGroup: 2, atomRank: 1)
!1580 = !DILocation(line: 535, column: 5, scope: !1500, atomGroup: 3, atomRank: 1)
!1581 = distinct !{!1581, !1582, !1583}
!1582 = !DILocation(line: 535, column: 5, scope: !1500)
!1583 = !DILocation(line: 541, column: 5, scope: !1500)
!1584 = !DILocation(line: 542, column: 1, scope: !1500, atomGroup: 8, atomRank: 1)
!1585 = distinct !DISubprogram(name: "Ps_Text", scope: !47, file: !47, line: 544, type: !1228, scopeLine: 544, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1586, keyInstructions: true)
!1586 = !{!1587, !1588, !1589, !1590, !1591, !1592, !1593, !1596, !1597, !1598, !1599, !1600, !1601, !1602, !1603, !1605, !1606, !1607, !1608, !1609, !1610, !1611, !1612, !1614, !1615, !1616, !1617, !1618, !1619, !1620, !1621, !1623, !1624, !1625, !1626, !1627, !1628, !1629, !1630, !1632, !1633, !1634, !1635, !1636, !1637, !1638, !1639, !1641, !1642, !1643, !1644, !1645, !1646, !1647}
!1587 = !DILocalVariable(name: "x", arg: 1, scope: !1585, file: !47, line: 544, type: !42)
!1588 = !DILocalVariable(name: "y", arg: 2, scope: !1585, file: !47, line: 544, type: !42)
!1589 = !DILocalVariable(name: "s", arg: 3, scope: !1585, file: !47, line: 544, type: !226)
!1590 = !DILocalVariable(name: "scale", arg: 4, scope: !1585, file: !47, line: 544, type: !42)
!1591 = !DILocalVariable(name: "width", arg: 5, scope: !1585, file: !47, line: 544, type: !42)
!1592 = !DILocalVariable(name: "style", arg: 6, scope: !1585, file: !47, line: 544, type: !40)
!1593 = !DILocalVariable(name: "__r2l76", scope: !1594, file: !47, line: 547, type: !36)
!1594 = distinct !DILexicalBlock(scope: !1595, file: !47, line: 547, column: 10)
!1595 = distinct !DILexicalBlock(scope: !1585, file: !47, line: 545, column: 20)
!1596 = !DILocalVariable(name: "__r2l77", scope: !1594, file: !47, line: 547, type: !36)
!1597 = !DILocalVariable(name: "__r2l78", scope: !1594, file: !47, line: 547, type: !36)
!1598 = !DILocalVariable(name: "__r2l79", scope: !1594, file: !47, line: 547, type: !42)
!1599 = !DILocalVariable(name: "__r2l80", scope: !1594, file: !47, line: 547, type: !42)
!1600 = !DILocalVariable(name: "__r2l81", scope: !1594, file: !47, line: 547, type: !226)
!1601 = !DILocalVariable(name: "__r2l82", scope: !1594, file: !47, line: 547, type: !42)
!1602 = !DILocalVariable(name: "__r2l83", scope: !1594, file: !47, line: 547, type: !42)
!1603 = !DILocalVariable(name: "__r2l84", scope: !1604, file: !47, line: 550, type: !36)
!1604 = distinct !DILexicalBlock(scope: !1595, file: !47, line: 550, column: 10)
!1605 = !DILocalVariable(name: "__r2l85", scope: !1604, file: !47, line: 550, type: !36)
!1606 = !DILocalVariable(name: "__r2l86", scope: !1604, file: !47, line: 550, type: !36)
!1607 = !DILocalVariable(name: "__r2l87", scope: !1604, file: !47, line: 550, type: !42)
!1608 = !DILocalVariable(name: "__r2l88", scope: !1604, file: !47, line: 550, type: !42)
!1609 = !DILocalVariable(name: "__r2l89", scope: !1604, file: !47, line: 550, type: !226)
!1610 = !DILocalVariable(name: "__r2l90", scope: !1604, file: !47, line: 550, type: !42)
!1611 = !DILocalVariable(name: "__r2l91", scope: !1604, file: !47, line: 550, type: !42)
!1612 = !DILocalVariable(name: "__r2l92", scope: !1613, file: !47, line: 553, type: !36)
!1613 = distinct !DILexicalBlock(scope: !1595, file: !47, line: 553, column: 10)
!1614 = !DILocalVariable(name: "__r2l93", scope: !1613, file: !47, line: 553, type: !36)
!1615 = !DILocalVariable(name: "__r2l94", scope: !1613, file: !47, line: 553, type: !36)
!1616 = !DILocalVariable(name: "__r2l95", scope: !1613, file: !47, line: 553, type: !42)
!1617 = !DILocalVariable(name: "__r2l96", scope: !1613, file: !47, line: 553, type: !42)
!1618 = !DILocalVariable(name: "__r2l97", scope: !1613, file: !47, line: 553, type: !226)
!1619 = !DILocalVariable(name: "__r2l98", scope: !1613, file: !47, line: 553, type: !42)
!1620 = !DILocalVariable(name: "__r2l99", scope: !1613, file: !47, line: 553, type: !42)
!1621 = !DILocalVariable(name: "__r2l100", scope: !1622, file: !47, line: 556, type: !36)
!1622 = distinct !DILexicalBlock(scope: !1595, file: !47, line: 556, column: 10)
!1623 = !DILocalVariable(name: "__r2l101", scope: !1622, file: !47, line: 556, type: !36)
!1624 = !DILocalVariable(name: "__r2l102", scope: !1622, file: !47, line: 556, type: !36)
!1625 = !DILocalVariable(name: "__r2l103", scope: !1622, file: !47, line: 556, type: !42)
!1626 = !DILocalVariable(name: "__r2l104", scope: !1622, file: !47, line: 556, type: !42)
!1627 = !DILocalVariable(name: "__r2l105", scope: !1622, file: !47, line: 556, type: !226)
!1628 = !DILocalVariable(name: "__r2l106", scope: !1622, file: !47, line: 556, type: !42)
!1629 = !DILocalVariable(name: "__r2l107", scope: !1622, file: !47, line: 556, type: !42)
!1630 = !DILocalVariable(name: "__r2l108", scope: !1631, file: !47, line: 559, type: !36)
!1631 = distinct !DILexicalBlock(scope: !1595, file: !47, line: 559, column: 10)
!1632 = !DILocalVariable(name: "__r2l109", scope: !1631, file: !47, line: 559, type: !36)
!1633 = !DILocalVariable(name: "__r2l110", scope: !1631, file: !47, line: 559, type: !36)
!1634 = !DILocalVariable(name: "__r2l111", scope: !1631, file: !47, line: 559, type: !42)
!1635 = !DILocalVariable(name: "__r2l112", scope: !1631, file: !47, line: 559, type: !42)
!1636 = !DILocalVariable(name: "__r2l113", scope: !1631, file: !47, line: 559, type: !226)
!1637 = !DILocalVariable(name: "__r2l114", scope: !1631, file: !47, line: 559, type: !42)
!1638 = !DILocalVariable(name: "__r2l115", scope: !1631, file: !47, line: 559, type: !42)
!1639 = !DILocalVariable(name: "__r2l116", scope: !1640, file: !47, line: 562, type: !36)
!1640 = distinct !DILexicalBlock(scope: !1595, file: !47, line: 562, column: 10)
!1641 = !DILocalVariable(name: "__r2l117", scope: !1640, file: !47, line: 562, type: !36)
!1642 = !DILocalVariable(name: "__r2l118", scope: !1640, file: !47, line: 562, type: !36)
!1643 = !DILocalVariable(name: "__r2l119", scope: !1640, file: !47, line: 562, type: !42)
!1644 = !DILocalVariable(name: "__r2l120", scope: !1640, file: !47, line: 562, type: !42)
!1645 = !DILocalVariable(name: "__r2l121", scope: !1640, file: !47, line: 562, type: !226)
!1646 = !DILocalVariable(name: "__r2l122", scope: !1640, file: !47, line: 562, type: !42)
!1647 = !DILocalVariable(name: "__r2l123", scope: !1640, file: !47, line: 562, type: !42)
!1648 = !DILocation(line: 0, scope: !1585)
!1649 = !DILocation(line: 545, column: 5, scope: !1585, atomGroup: 1, atomRank: 1)
!1650 = !DILocation(line: 0, scope: !1594)
!1651 = !DILocation(line: 547, column: 326, scope: !1594)
!1652 = !DILocation(line: 548, column: 9, scope: !1595, atomGroup: 10, atomRank: 1)
!1653 = !DILocation(line: 0, scope: !1604)
!1654 = !DILocation(line: 550, column: 326, scope: !1604)
!1655 = !DILocation(line: 551, column: 9, scope: !1595, atomGroup: 19, atomRank: 1)
!1656 = !DILocation(line: 0, scope: !1613)
!1657 = !DILocation(line: 553, column: 326, scope: !1613)
!1658 = !DILocation(line: 554, column: 9, scope: !1595, atomGroup: 28, atomRank: 1)
!1659 = !DILocation(line: 0, scope: !1622)
!1660 = !DILocation(line: 556, column: 334, scope: !1622)
!1661 = !DILocation(line: 557, column: 9, scope: !1595, atomGroup: 37, atomRank: 1)
!1662 = !DILocation(line: 0, scope: !1631)
!1663 = !DILocation(line: 559, column: 334, scope: !1631)
!1664 = !DILocation(line: 560, column: 9, scope: !1595, atomGroup: 46, atomRank: 1)
!1665 = !DILocation(line: 0, scope: !1640)
!1666 = !DILocation(line: 562, column: 334, scope: !1640)
!1667 = !DILocation(line: 563, column: 9, scope: !1595, atomGroup: 55, atomRank: 1)
!1668 = !DILocation(line: 565, column: 1, scope: !1585, atomGroup: 56, atomRank: 1)
!1669 = distinct !DISubprogram(name: "Ps_Disc", scope: !47, file: !47, line: 568, type: !1670, scopeLine: 568, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1672, keyInstructions: true)
!1670 = !DISubroutineType(types: !1671)
!1671 = !{null, !42, !42, !42, !36, !36}
!1672 = !{!1673, !1674, !1675, !1676, !1677, !1678, !1679, !1680, !1683, !1684, !1686, !1687, !1688, !1689, !1690, !1691, !1692, !1693, !1694, !1695, !1696}
!1673 = !DILocalVariable(name: "cx", arg: 1, scope: !1669, file: !47, line: 568, type: !42)
!1674 = !DILocalVariable(name: "cy", arg: 2, scope: !1669, file: !47, line: 568, type: !42)
!1675 = !DILocalVariable(name: "r", arg: 3, scope: !1669, file: !47, line: 568, type: !42)
!1676 = !DILocalVariable(name: "mid", arg: 4, scope: !1669, file: !47, line: 568, type: !36)
!1677 = !DILocalVariable(name: "edge", arg: 5, scope: !1669, file: !47, line: 568, type: !36)
!1678 = !DILocalVariable(name: "k", scope: !1669, file: !47, line: 569, type: !40)
!1679 = !DILocalVariable(name: "rx", scope: !1669, file: !47, line: 570, type: !42)
!1680 = !DILocalVariable(name: "a0", scope: !1681, file: !47, line: 573, type: !42)
!1681 = distinct !DILexicalBlock(scope: !1682, file: !47, line: 572, column: 30)
!1682 = distinct !DILexicalBlock(scope: !1669, file: !47, line: 572, column: 5)
!1683 = !DILocalVariable(name: "a1", scope: !1681, file: !47, line: 574, type: !42)
!1684 = !DILocalVariable(name: "__r2l124", scope: !1685, file: !47, line: 576, type: !36)
!1685 = distinct !DILexicalBlock(scope: !1681, file: !47, line: 576, column: 10)
!1686 = !DILocalVariable(name: "__r2l125", scope: !1685, file: !47, line: 576, type: !36)
!1687 = !DILocalVariable(name: "__r2l126", scope: !1685, file: !47, line: 576, type: !36)
!1688 = !DILocalVariable(name: "__r2l127", scope: !1685, file: !47, line: 576, type: !36)
!1689 = !DILocalVariable(name: "__r2l128", scope: !1685, file: !47, line: 576, type: !43)
!1690 = !DILocalVariable(name: "__r2l129", scope: !1685, file: !47, line: 576, type: !43)
!1691 = !DILocalVariable(name: "__r2l130", scope: !1685, file: !47, line: 576, type: !43)
!1692 = !DILocalVariable(name: "__r2l131", scope: !1685, file: !47, line: 576, type: !43)
!1693 = !DILocalVariable(name: "__r2l132", scope: !1685, file: !47, line: 576, type: !42)
!1694 = !DILocalVariable(name: "__r2l133", scope: !1685, file: !47, line: 576, type: !42)
!1695 = !DILocalVariable(name: "__r2l134", scope: !1685, file: !47, line: 576, type: !42)
!1696 = !DILocalVariable(name: "__r2l135", scope: !1685, file: !47, line: 576, type: !42)
!1697 = !DILocation(line: 0, scope: !1669)
!1698 = !DILocation(line: 570, column: 16, scope: !1669, atomGroup: 1, atomRank: 2)
!1699 = !DILocation(line: 572, column: 5, scope: !1669, atomGroup: 89, atomRank: 1)
!1700 = !DILocation(line: 573, column: 18, scope: !1681)
!1701 = !DILocation(line: 573, column: 25, scope: !1681)
!1702 = !DILocation(line: 573, column: 41, scope: !1681, atomGroup: 5, atomRank: 2)
!1703 = !DILocation(line: 0, scope: !1681)
!1704 = !DILocation(line: 574, column: 26, scope: !1681)
!1705 = !DILocation(line: 574, column: 18, scope: !1681)
!1706 = !DILocation(line: 574, column: 31, scope: !1681)
!1707 = !DILocation(line: 574, column: 47, scope: !1681, atomGroup: 6, atomRank: 2)
!1708 = !DILocation(line: 0, scope: !1685)
!1709 = !DILocation(line: 576, column: 163, scope: !1685)
!1710 = !DILocation(line: 576, column: 177, scope: !1685)
!1711 = !DILocation(line: 576, column: 161, scope: !1685, atomGroup: 11, atomRank: 2)
!1712 = !DILocation(line: 576, column: 212, scope: !1685)
!1713 = !DILocation(line: 576, column: 226, scope: !1685)
!1714 = !DILocation(line: 576, column: 210, scope: !1685, atomGroup: 12, atomRank: 2)
!1715 = !DILocation(line: 576, column: 262, scope: !1685)
!1716 = !DILocation(line: 576, column: 276, scope: !1685)
!1717 = !DILocation(line: 576, column: 260, scope: !1685, atomGroup: 13, atomRank: 2)
!1718 = !DILocation(line: 576, column: 311, scope: !1685)
!1719 = !DILocation(line: 576, column: 325, scope: !1685)
!1720 = !DILocation(line: 576, column: 309, scope: !1685, atomGroup: 14, atomRank: 2)
!1721 = !DILocation(line: 576, column: 448, scope: !1685)
!1722 = !DILocation(line: 572, column: 19, scope: !1682, atomGroup: 3, atomRank: 1)
!1723 = !DILocation(line: 572, column: 5, scope: !1669, atomGroup: 4, atomRank: 1)
!1724 = distinct !{!1724, !1725, !1726}
!1725 = !DILocation(line: 572, column: 5, scope: !1669)
!1726 = !DILocation(line: 577, column: 5, scope: !1669)
!1727 = !DILocation(line: 578, column: 1, scope: !1669, atomGroup: 21, atomRank: 1)
!1728 = !DISubprogram(name: "Port_sinf", scope: !47, file: !47, line: 27, type: !1729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1729 = !DISubroutineType(types: !1730)
!1730 = !{!43, !42}
!1731 = !DISubprogram(name: "Port_cosf", scope: !47, file: !47, line: 26, type: !1729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1732 = distinct !DISubprogram(name: "PortScreen_Main", scope: !47, file: !47, line: 582, type: !414, scopeLine: 582, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1733, keyInstructions: true)
!1733 = !{!1734, !1735}
!1734 = !DILocalVariable(name: "screen", scope: !1732, file: !47, line: 583, type: !40)
!1735 = !DILocalVariable(name: "result", scope: !1732, file: !47, line: 584, type: !40)
!1736 = !DILocation(line: 583, column: 18, scope: !1732, atomGroup: 1, atomRank: 2)
!1737 = !DILocation(line: 0, scope: !1732)
!1738 = !DILocation(line: 586, column: 17, scope: !1732, atomGroup: 3, atomRank: 1)
!1739 = !DILocation(line: 587, column: 9, scope: !1740)
!1740 = distinct !DILexicalBlock(scope: !1732, file: !47, line: 587, column: 9)
!1741 = !DILocation(line: 587, column: 19, scope: !1740, atomGroup: 4, atomRank: 2)
!1742 = !DILocation(line: 587, column: 19, scope: !1740, atomGroup: 4, atomRank: 1)
!1743 = !DILocation(line: 588, column: 35, scope: !1744)
!1744 = distinct !DILexicalBlock(scope: !1740, file: !47, line: 587, column: 25)
!1745 = !DILocation(line: 588, column: 46, scope: !1744)
!1746 = !DILocation(line: 588, column: 21, scope: !1744, atomGroup: 5, atomRank: 3)
!1747 = !DILocation(line: 588, column: 21, scope: !1744, atomGroup: 5, atomRank: 2)
!1748 = !DILocation(line: 588, column: 19, scope: !1744, atomGroup: 5, atomRank: 1)
!1749 = !DILocation(line: 589, column: 5, scope: !1744)
!1750 = !DILocation(line: 590, column: 5, scope: !1732, atomGroup: 6, atomRank: 1)
!1751 = !DILocation(line: 592, column: 9, scope: !1752)
!1752 = distinct !DILexicalBlock(scope: !1732, file: !47, line: 590, column: 21)
!1753 = !DILocation(line: 593, column: 18, scope: !1752, atomGroup: 7, atomRank: 2)
!1754 = !DILocation(line: 594, column: 9, scope: !1752)
!1755 = !DILocation(line: 595, column: 27, scope: !1752)
!1756 = !DILocation(line: 595, column: 27, scope: !1752, atomGroup: 8, atomRank: 2)
!1757 = !DILocation(line: 596, column: 9, scope: !1752, atomGroup: 9, atomRank: 1)
!1758 = !DILocation(line: 0, scope: !1752)
!1759 = !DILocation(line: 601, column: 5, scope: !1732, atomGroup: 13, atomRank: 1)
!1760 = !DISubprogram(name: "File_LoadSync", scope: !410, file: !410, line: 89, type: !1761, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1761 = !DISubroutineType(types: !1762)
!1762 = !{!1763, !40, !1763, !40}
!1763 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1764 = !DISubprogram(name: "Bgm_Play", scope: !410, file: !410, line: 163, type: !973, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1765 = !DISubprogram(name: "PortTbo_Run", scope: !47, file: !47, line: 15, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1766 = !DISubprogram(name: "Adx_StopAll", scope: !410, file: !410, line: 164, type: !437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
